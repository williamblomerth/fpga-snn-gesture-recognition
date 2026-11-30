`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: William Blomerth
// 
// Create Date: 11/27/2026 10:17:15 AM
// Design Name: 
// Module Name: gesture_snn_top_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

module tb_gesture_snn_top;

    // -------------------------------------------------------------------------
    // Parameters (Match your dataset and gesture_snn.py)
    // -------------------------------------------------------------------------
    localparam int    NUM_INPUTS  = 1024; // 32x32 grayscale
    localparam int    NUM_HIDDEN  = 128;
    localparam int    NUM_OUTPUTS = 3;    // Match len(data.classes)
    localparam int    NUM_STEPS   = 20;
    localparam int    WEIGHT_W    = 16;
    localparam int    MEM_W       = 24;
    localparam int    ACC_W       = 24;

    localparam string W1_INIT     = "fc1_weight.mem";
    localparam string W2_INIT     = "fc2_weight.mem";
    localparam string B1_MEM_FILE     = "fc1_bias.mem";
    localparam string B2_MEM_FILE     = "fc2_bias.mem";    
    localparam string SPIKE_FILE  = "scissors_001.mem";  //change for desired single test

    localparam int    CLK_PERIOD  = 10;   // 100 MHz
    localparam int    TIMEOUT_CYC = 5_000_000;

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
        .B1_MEM_FILE(B1_MEM_FILE),
        .B2_MEM_FILE(B2_MEM_FILE)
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
    // Helper Task: Run One Inference & Report Results
    // -------------------------------------------------------------------------
    task automatic run_inference(input string test_name);
        int cycle_cnt;
        begin
            cycle_cnt = 0;

            // Pulse start for 1 clock cycle
            @(posedge clk);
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
                         $time, test_name, cycle_cnt);
                $finish;
            end

            // Print classification result and per-class spike counts
            $display("--------------------------------------------------");
            $display("Test:            %s", test_name);
            $display("Latency:         %0d clock cycles", cycle_cnt);
            $display("Predicted Class: %0d", o_pred_class);
            $display("Output Spike Counts:");
            for (int c = 0; c < NUM_OUTPUTS; c++) begin
                $display("  Class %0d: %0d spikes", c, dut.out_spike_counts[c]);
            end
            $display("--------------------------------------------------");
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

        // Hold reset for 5 cycles
        repeat (5) @(posedge clk);
        rst_n = 1'b1;
        repeat (2) @(posedge clk);

        // --- Test 1: Load spike train from file ---
        $display("Loading spike train from %s...", SPIKE_FILE);
        $readmemb(SPIKE_FILE, spike_mem);
        run_inference("File Spike Train");

        // --- Test 2: Synthetic random spike train (~25% spike density) ---
        for (int i = 0; i < NUM_STEPS * NUM_INPUTS; i++) begin
            spike_mem[i] = ($urandom_range(0, 3) == 0) ? 1'b1 : 1'b0;
        end
        run_inference("Synthetic Random (25% density)");

        $display("Simulation finished.");
        $finish;
    end
        always @(posedge clk) begin
            if (dut.state == dut.L1_LIF && dut.step_cnt < 2 && dut.hid_idx < 5) begin
                $display("T0 L1 hid=%0d | syn_acc=%0d | mem_next=%0d | spike=%b | w1=%0d",
                         dut.hid_idx, dut.syn_acc, dut.lif_mem_next, dut.lif_spike, dut.w1_rdata);
            end
            if (dut.state == dut.L2_LIF && dut.step_cnt < 2) begin
                $display("T0 L2 out=%0d | hid_spikes=%b | syn_acc=%0d | mem_next=%0d | spike=%b",
                         dut.out_idx, dut.hidden_spikes, dut.syn_acc, dut.lif_mem_next, dut.lif_spike);
            end
        end
endmodule
