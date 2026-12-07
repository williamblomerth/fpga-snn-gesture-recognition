`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Module Name: accuracy_tb
// Description: Batch accuracy testbench for gesture_snn_top.
//              Runs multiple input spike .mem files through the DUT and logs
//              filename, per-class output spike counts, predicted class, and
//              inference latency to a CSV file for Python analysis.
//////////////////////////////////////////////////////////////////////////////////

module accuracy_tb;

    // -------------------------------------------------------------------------
    // Parameters (Match your trained model and gesture_snn_top)
    // -------------------------------------------------------------------------
    localparam int    NUM_INPUTS    = 1024; // 32x32 grayscale
    localparam int    NUM_HIDDEN    = 128;
    localparam int    NUM_OUTPUTS   = 3;    // Match len(data.classes)
    localparam int    NUM_STEPS     = 20;
    localparam int    WEIGHT_W      = 16;
    localparam int    MEM_W         = 24;   // Widened to prevent 16-bit signed wrap-around
    localparam int    ACC_W         = 24;

    localparam string W1_INIT       = "fc1_weight.mem";
    localparam string W2_INIT       = "fc2_weight.mem";
    localparam string B1_MEM_FILE   = "fc1_bias.mem";
    localparam string B2_MEM_FILE   = "fc2_bias.mem";

    // Output CSV path (defaults to Vivado's xsim run directory; use an absolute path to place elsewhere)
    localparam string CSV_OUT_FILE  = "/home/will/Documents/Boston-University/ec551/project_repo/fpga-snn-gesture-recognition/data/spike_trains/rps-test-set/deterministic_even/accuracy_results.csv";

    // Set USE_MANIFEST = 1 to read .mem filenames (one per line) from MANIFEST_FILE.
    // Set USE_MANIFEST = 0 to use the inline test_files list in load_file_list().
    localparam bit    USE_MANIFEST  = 1'b1;
    localparam string MANIFEST_FILE = "/home/will/Documents/Boston-University/ec551/project_repo/fpga-snn-gesture-recognition/data/spike_trains/rps-test-set/deterministic_even/spike_trains.txt";

    localparam int    CLK_PERIOD    = 10;   // 100 MHz
    localparam int    TIMEOUT_CYC   = 5_000_000;

    // -------------------------------------------------------------------------
    // DUT Signals
    // -------------------------------------------------------------------------
    logic                           clk;
    logic                           rst_n;
    logic                           i_start;
    logic                           o_busy;
    logic                           o_done;

    logic [$clog2(NUM_STEPS)-1:0]   o_step_idx;
    logic [$clog2(NUM_INPUTS)-1:0]  o_in_addr;
    logic                           i_in_spike;

    logic [$clog2(NUM_OUTPUTS)-1:0] o_pred_class;

    // -------------------------------------------------------------------------
    // External Input Spike Buffer (1-cycle read latency)
    // Layout: [step_idx * NUM_INPUTS + pixel_idx]
    // -------------------------------------------------------------------------
    logic spike_mem [0:(NUM_STEPS * NUM_INPUTS)-1];

    always_ff @(posedge clk) begin
        i_in_spike <= spike_mem[(o_step_idx * NUM_INPUTS) + o_in_addr];
    end

    // -------------------------------------------------------------------------
    // DUT Instantiation
    // -------------------------------------------------------------------------
    gesture_snn_top #(
        .NUM_INPUTS  (NUM_INPUTS),
        .NUM_HIDDEN  (NUM_HIDDEN),
        .NUM_OUTPUTS (NUM_OUTPUTS),
        .NUM_STEPS   (NUM_STEPS),
        .WEIGHT_W    (WEIGHT_W),
        .MEM_W       (MEM_W),
        .ACC_W       (ACC_W),
        .W1_INIT     (W1_INIT),
        .W2_INIT     (W2_INIT),
        .B1_MEM_FILE (B1_MEM_FILE),
        .B2_MEM_FILE (B2_MEM_FILE)
    ) dut (
        .clk          (clk),
        .rst_n        (rst_n),
        .i_start      (i_start),
        .o_busy       (o_busy),
        .o_done       (o_done),
        .o_step_idx   (o_step_idx),
        .o_in_addr    (o_in_addr),
        .i_in_spike   (i_in_spike),
        .o_pred_class (o_pred_class)
    );

    // -------------------------------------------------------------------------
    // Clock Generation
    // -------------------------------------------------------------------------
    initial clk = 1'b0;
    always #(CLK_PERIOD / 2) clk = ~clk;

    // -------------------------------------------------------------------------
    // CSV File Handle & Test File Queue
    // -------------------------------------------------------------------------
    int    csv_fd;
    string test_files[$];

    // -------------------------------------------------------------------------
    // Helper Task: Load One .mem File, Run Inference, and Append to CSV
    // -------------------------------------------------------------------------
    task automatic run_file_test(input string spike_filename);
        int cycle_cnt;
        int check_fd;
        begin
            // Verify the input file exists before calling $readmemb
            check_fd = $fopen(spike_filename, "r");
            if (check_fd == 0) begin
                $display("[WARN] Could not open '%s' - skipping.", spike_filename);
                return;
            end
            $fclose(check_fd);

            // Clear buffer so no stale spikes carry over from previous runs
            for (int i = 0; i < NUM_STEPS * NUM_INPUTS; i++) begin
                spike_mem[i] = 1'b0;
            end

            // Load spike train
            $readmemb(spike_filename, spike_mem);

            // Wait 1 cycle to ensure clean idle state
            @(posedge clk);

            // Pulse start for 1 clock cycle
            cycle_cnt = 0;
            i_start <= 1'b1;
            @(posedge clk);
            i_start <= 1'b0;

            // Wait for completion with watchdog timeout
            while (!o_done && cycle_cnt < TIMEOUT_CYC) begin
                @(posedge clk);
                cycle_cnt++;
            end

            if (!o_done) begin
                $display("[%0t] ERROR (%s): Simulation timed out after %0d cycles!",
                         $time, spike_filename, cycle_cnt);
                $fclose(csv_fd);
                $finish;
            end

            // Console summary
            $display("File: %-32s | Pred: %0d | Latency: %0d cyc",
                     spike_filename, o_pred_class, cycle_cnt);
            for (int c = 0; c < NUM_OUTPUTS; c++) begin
                $display("    Class %0d: %0d spikes", c, dut.out_spike_counts[c]);
            end

            // Write CSV row: filename, class_0_spikes, ..., class_{N-1}_spikes, predicted_class, latency_cycles
            $fwrite(csv_fd, "%s", spike_filename);
            for (int c = 0; c < NUM_OUTPUTS; c++) begin
                $fwrite(csv_fd, ",%0d", dut.out_spike_counts[c]);
            end
            $fwrite(csv_fd, ",%0d,%0d\n", o_pred_class, cycle_cnt);

            // Flush after each file so partial results survive if simulation stops early
            $fflush(csv_fd);
        end
    endtask

    // -------------------------------------------------------------------------
    // Helper Task: Populate Test File Queue
    // -------------------------------------------------------------------------
    task automatic load_file_list();
        int    mf_fd;
        string line;
        string parsed_name;
        int    rc;
        begin
            if (USE_MANIFEST) begin
                mf_fd = $fopen(MANIFEST_FILE, "r");
                if (mf_fd == 0) begin
                    $display("[ERROR] Could not open manifest file '%s'.", MANIFEST_FILE);
                    $finish;
                end
                while (!$feof(mf_fd)) begin
                    line = "";
                    rc = $fgets(line, mf_fd);
                    if (rc > 0) begin
                        // %s strips leading/trailing whitespace and newlines; skips blank lines
                        if ($sscanf(line, "%s", parsed_name) == 1) begin
                            if (parsed_name.substr(0, 0) != "#" &&
                                !(parsed_name.len() >= 2 && parsed_name.substr(0, 1) == "//")) begin
                                test_files.push_back(parsed_name);
                            end
                        end
                    end
                end
                $fclose(mf_fd);
                $display("Loaded %0d spike files from manifest '%s'.", test_files.size(), MANIFEST_FILE);
            end else begin
                // Inline list: add or edit your .mem filenames here
                test_files.push_back("input_spikes_paper.mem");
                test_files.push_back("input_spikes_rock.mem");
                test_files.push_back("input_spikes_scissors.mem");
            end
        end
    endtask

    // -------------------------------------------------------------------------
    // Main Test Sequence
    // -------------------------------------------------------------------------
    initial begin
        // Initialize inputs
        rst_n      = 1'b0;
        i_start    = 1'b0;
        i_in_spike = 1'b0;

        // Open output CSV file and write header
        csv_fd = $fopen(CSV_OUT_FILE, "w");
        if (csv_fd == 0) begin
            $display("[ERROR] Could not open '%s' for writing!", CSV_OUT_FILE);
            $finish;
        end

        $fwrite(csv_fd, "filename");
        for (int c = 0; c < NUM_OUTPUTS; c++) begin
            $fwrite(csv_fd, ",class_%0d_spikes", c);
        end
        $fwrite(csv_fd, ",predicted_class,latency_cycles\n");

        // Build list of .mem files to evaluate
        load_file_list();

        // Hold reset for 5 clock cycles
        repeat (5) @(posedge clk);
        rst_n = 1'b1;
        repeat (2) @(posedge clk);

        // Run inference on every file in the queue
        $display("==================================================");
        $display("Starting batch accuracy run (%0d files)...", test_files.size());
        $display("==================================================");

        foreach (test_files[idx]) begin
            run_file_test(test_files[idx]);
            repeat (2) @(posedge clk);
        end

        $fclose(csv_fd);
        $display("==================================================");
        $display("Batch run complete. Results saved to '%s'.", CSV_OUT_FILE);
        $display("==================================================");
        $finish;
    end

endmodule