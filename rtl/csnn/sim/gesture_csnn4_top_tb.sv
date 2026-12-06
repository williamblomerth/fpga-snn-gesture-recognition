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

// Copy of rtl/snn_core/sim/gesture_snn_top_tb.sv for the conv SNN core; csnn4_image_<n>.mem is a frame of class n.
module tb_gesture_csnn4_top;
    parameter int IMAGES = 4;

    // -------------------------------------------------------------------------
    // Parameters (Match your dataset and gesture_snn.py)
    // -------------------------------------------------------------------------
    localparam int    NUM_INPUTS  = 1024; // 32x32 grayscale
    localparam int    NUM_OUTPUTS = 4;    // Match len(data.classes)
    localparam int    NUM_STEPS   = 20;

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

    logic [$clog2(NUM_INPUTS)-1:0]  o_in_addr;
    logic [7:0]                     i_in_pixel;

    logic [$clog2(NUM_OUTPUTS)-1:0] o_pred_class;

    // -------------------------------------------------------------------------
    // External Input Image Buffer (1-cycle read latency)
    // Layout: [pixel_idx]
    // -------------------------------------------------------------------------
    logic [7:0] image_mem [0:NUM_INPUTS-1];

    always_ff @(posedge clk) begin
        i_in_pixel <= rst_n ? image_mem[o_in_addr] : 8'd0;
    end

    // -------------------------------------------------------------------------
    // DUT Instantiation
    // -------------------------------------------------------------------------
    gesture_csnn4_top #(
        .NUM_STEPS   (NUM_STEPS)
    ) dut (
        .clk          (clk),
        .rst_n        (rst_n),
        .i_start      (i_start),
        .o_busy       (o_busy),
        .o_done       (o_done),
        .o_in_addr    (o_in_addr),
        .i_in_pixel   (i_in_pixel),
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

        // Hold reset for 5 cycles
        repeat (5) @(negedge clk);
        rst_n = 1'b1;
        repeat (2) @(posedge clk);

        // --- Load each image from file ---
        for (int n = 0; n < IMAGES; n++) begin
            $readmemh($sformatf("csnn4_image_%0d.mem", n), image_mem);
            run_inference($sformatf("csnn4_image_%0d", n));
            $display("%s: expected class %0d, predicted %0d", o_pred_class == n ? "PASS" : "FAIL", n, o_pred_class);
        end

        $display("Simulation finished.");
        $finish;
    end
endmodule
