`timescale 1ns / 1ps

// Copy of gesture_pipeline_tb.sv: a real frame (frame.mem), checked against frame32.mem and frame_class.mem.
module gesture_csnn4_pipeline_tb;
    logic pclk = 0, clk = 0, reset = 1;
    logic frame_active = 0, pixel_valid = 0;
    logic [15:0] pixel = 0;
    wire [1:0] result_class;
    wire result_toggle;
    wire [15:0] pixel_out;
    logic disp_clk = 0, frame_begin = 0;
    always #15 disp_clk = ~disp_clk;
    always #13 pclk = ~pclk;
    always #10 clk = ~clk;

    logic [15:0] frame_mem [0:383999];  // RGB565, address 800 * y + x
    logic [7:0]  image_mem [0:1023];    // gray, address {y, x}
    logic [7:0]  class_mem [0:0];       // class ID
    initial begin
        $readmemh("frame.mem", frame_mem);
        $readmemh("frame32.mem", image_mem);
        $readmemh("frame_class.mem", class_mem);
    end

    gesture_csnn4_pipeline dut (
        .pclk(pclk), .clk_50mhz(clk), .reset(reset),
        .frame_active(frame_active), .pixel_valid(pixel_valid),
        .pixel_rgb565(pixel), .result_class(result_class), .result_toggle(result_toggle)
    );

    gesture_overlay overlay (
        .clk(disp_clk), .reset(reset), .frame_begin(frame_begin),
        .result_class(result_class), .result_toggle(result_toggle),
        .x(12'd24), .y(12'd24), .pixel_in(16'h1234), .pixel_out(pixel_out)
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
                pixel = frame_mem[800 * y + x];
                @(negedge pclk);
            end
            pixel_valid = 0;
            repeat (2) @(negedge pclk);
        end
        frame_active = 0;

        wait (dut.snn_start);
        for (int i = 0; i < 1024; i++)
            if (dut.frame[i] !== image_mem[i])
                $fatal(1, "Unexpected grayscale sample at address %0d", i);

        @(negedge pclk);
        frame_active = 1;
        @(negedge pclk);
        if (dut.capturing !== 0) $fatal(1, "Camera reclaimed the frame during inference");
        frame_active = 0;

        wait (result_toggle === 1'b1);
        if ({6'b0, result_class} !== class_mem[0])
            $fatal(1, "Expected class %0d, got %0d", class_mem[0], result_class);
        if (dut.frame_released !== dut.frame_ready)
            $fatal(1, "Inference did not release the captured frame");
        repeat (6) @(negedge disp_clk);
        if (pixel_out !== 16'h1234) $fatal(1, "Overlay changed before the frame boundary");
        frame_begin = 1;
        @(negedge disp_clk);
        frame_begin = 0;
        if (pixel_out !== 0 || overlay.display_class !== result_class)
            $fatal(1, "Prediction did not reach the overlay");
        $display("PASS: capture, ownership, inference, and display overlay (class %0d)", result_class);
        $finish;
    end

    initial begin
        #200_000_000;
        $fatal(1, "Gesture pipeline timed out");
    end
endmodule
