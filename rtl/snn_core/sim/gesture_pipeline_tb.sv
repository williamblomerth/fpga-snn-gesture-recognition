`timescale 1ns / 1ps

module gesture_pipeline_tb;
    logic pclk = 0, clk = 0, reset = 1;
    logic frame_active = 0, pixel_valid = 0;
    logic [15:0] pixel = 0;
    wire [1:0] result_class;
    wire result_toggle;
    logic display_clk = 0, display_boundary = 0;
    wire [15:0] display_pixel;
    always #15 display_clk = ~display_clk;
    always #13 pclk = ~pclk;
    always #10 clk = ~clk;

    gesture_pipeline dut (
        .pclk(pclk), .clk_50mhz(clk), .reset(reset),
        .frame_active(frame_active), .pixel_valid(pixel_valid),
        .pixel_rgb565(pixel), .result_class(result_class), .result_toggle(result_toggle)
    );

    gesture_overlay overlay (
        .clk(display_clk), .reset(reset), .frame_begin(display_boundary),
        .result_class(result_class), .result_toggle(result_toggle),
        .x(12'd34), .y(12'd32), .pixel_in(16'h1234), .pixel_out(display_pixel)
    );

    initial begin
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

        frame_active = 1;
        @(negedge pclk);
        for (int y = 0; y < 480; y++) begin
            for (int x = 0; x < 800; x++) begin
                pixel_valid = 1;
                pixel = ((y / 15 + x / 25) % 2) ? 16'hffff : 16'h0000;
                @(negedge pclk);
            end
            pixel_valid = 0;
            repeat (2) @(negedge pclk);
        end
        frame_active = 0;

        wait (dut.snn_start);
        for (int i = 0; i < 1024; i++)
            if (dut.frame[i] !== (((i / 32 + i % 32) % 2) ? 8'hff : 8'h00))
                $fatal(1, "Unexpected grayscale sample at address %0d", i);

        @(negedge pclk);
        frame_active = 1;
        @(negedge pclk);
        if (dut.capturing !== 0) $fatal(1, "Camera reclaimed the frame during inference");
        frame_active = 0;

        wait (result_toggle === 1'b1);
        if (!(result_class inside {2'd0, 2'd1, 2'd2}) || result_class !== dut.prediction)
            $fatal(1, "Incorrect result handoff");
        wait (dut.frame_released == dut.frame_ready);
        repeat (6) @(negedge display_clk);
        if (display_pixel !== 16'h1234) $fatal(1, "Overlay changed before frame boundary");
        display_boundary = 1;
        @(negedge display_clk) display_boundary = 0;
        if (overlay.display_class !== result_class || display_pixel !== 16'hffff)
            $fatal(1, "Prediction did not reach the display");
        $display("PASS: frame capture, ownership, SNN prediction, and display overlay");
        $finish;
    end

    initial begin
        #100_000_000;
        $fatal(1, "Gesture pipeline timed out");
    end
endmodule
