`timescale 1ns / 1ps

// Copy of gesture_pipeline_tb.sv: a real frame (frame.mem), checked against frame32.mem and frame_class.mem.
module gesture_csnn4_pipeline_tb;
    logic pclk = 0, clk = 0, reset = 1;
    logic frame_active = 0, pixel_valid = 0;
    logic [15:0] pixel = 0;
    wire uart_tx;
    always #13 pclk = ~pclk;
    always #10 clk = ~clk;

    logic [15:0] frame_mem [0:383999];  // RGB565, address 800 * y + x
    logic [7:0]  image_mem [0:1023];    // gray, address {y, x}
    logic [7:0]  class_mem [0:0];       // ASCII digit
    initial begin
        $readmemh("frame.mem", frame_mem);
        $readmemh("frame32.mem", image_mem);
        $readmemh("frame_class.mem", class_mem);
    end

    gesture_csnn4_pipeline dut (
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

        receive_byte(class_mem[0]);
        receive_byte(8'h0d);
        receive_byte(8'h0a);
        wait (dut.frame_released == dut.frame_ready);
        $display("PASS: frame capture, ownership, SNN prediction, and UART (class %c)", class_mem[0]);
        $finish;
    end

    initial begin
        #200_000_000;
        $fatal(1, "Gesture pipeline timed out");
    end
endmodule
