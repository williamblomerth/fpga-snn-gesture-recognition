`timescale 1ns / 1ps

// Copy of rtl/snn_core/sim/gesture_pipeline_tb.sv. Changed: the checkerboard frame is
// replaced by FRAMES camera frames read from files.
//   frame_<n>.mem   384000 RGB565 pixels, row by row
//   expected.mem    one class digit per frame
// Run it in a folder that holds these and the rtl/xnor/mem/*.mem files.
module gesture_xnor_pipeline_tb;
    parameter int FRAMES = 3;
    logic pclk = 0, clk = 0, reset = 1;
    logic frame_active = 0, pixel_valid = 0;
    logic [15:0] pixel = 0;
    wire uart_tx;
    always #13 pclk = ~pclk;
    always #10 clk = ~clk;

    gesture_xnor_pipeline dut (
        .pclk(pclk), .clk_50mhz(clk), .reset(reset),
        .frame_active(frame_active), .pixel_valid(pixel_valid),
        .pixel_rgb565(pixel), .uart_tx(uart_tx)
    );

    task automatic receive_byte(input logic [7:0] expected);
        logic [7:0] received;
        @(negedge uart_tx);
        // The supplied UART driver uses 434 clocks per bit at 50 MHz.
        #(434 * 10);
        if (uart_tx !== 0) $fatal(1, "Invalid UART start bit");
        for (int bit_idx = 0; bit_idx < 8; bit_idx++) begin
            #(434 * 20);
            received[bit_idx] = uart_tx;
        end
        #(434 * 20);
        if (uart_tx !== 1 || received !== expected)
            $fatal(1, "Expected UART byte %h, got %h", expected, received);
    endtask

    logic [15:0] frame [0:383999];
    logic [3:0] expected [0:FRAMES-1];

    initial begin
        $readmemh("expected.mem", expected);
        repeat (6) @(negedge pclk);
        reset = 0;
        repeat (6) @(negedge pclk);
        frame_active = 1;
        pixel_valid = 1;
        repeat (800) @(negedge pclk);
        frame_active = 0;
        pixel_valid = 0;
        repeat (6) @(negedge pclk);
        if (dut.frame_ready !== 0) $fatal(1, "Published an incomplete frame");

        for (int n = 0; n < FRAMES; n++) begin
            $readmemh($sformatf("frame_%0d.mem", n), frame);
            frame_active = 1;
            @(negedge pclk);
            for (int y = 0; y < 480; y++) begin
                for (int x = 0; x < 800; x++) begin
                    pixel_valid = 1;
                    pixel = frame[800 * y + x];
                    @(negedge pclk);
                end
                pixel_valid = 0;
                repeat (2) @(negedge pclk);
            end
            frame_active = 0;

            wait (dut.snn_start);
            @(negedge pclk);
            frame_active = 1;
            @(negedge pclk);
            if (dut.capturing !== 0) $fatal(1, "Camera reclaimed the frame during inference");
            frame_active = 0;

            wait (dut.snn_done);
            $display("frame %0d: class %0d, expected %0d, sums %0d %0d %0d", n, dut.prediction, expected[n],
                     dut.classifier.sum[0], dut.classifier.sum[1], dut.classifier.sum[2]);
            $writememh($sformatf("squares_%0d.mem", n), dut.squares);
            $writememh($sformatf("pooled_%0d.mem", n), dut.classifier.pooled);
            receive_byte(8'h30 + expected[n]);
            receive_byte(8'h0d);
            receive_byte(8'h0a);
            wait (dut.frame_released == dut.frame_ready);
            repeat (6) @(negedge pclk);
        end
        $display("PASS: %0d frames, every class as expected, UART", FRAMES);
        $finish;
    end

    initial begin
        #(FRAMES * 30_000_000);
        $fatal(1, "Gesture pipeline timed out");
    end
endmodule
