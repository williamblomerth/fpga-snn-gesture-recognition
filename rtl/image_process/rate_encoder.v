`timescale 1ns / 1ps

module rate_encoder #(
    parameter T = 20                            // = NUM_STEPS of gesture_snn_top
) (
    // write side: ov5640_to_32x32_gray
    input  wire                 pclk,
    input  wire                 mem_we,
    input  wire [9:0]           mem_addr,       // {y, x}
    input  wire [7:0]           gray_pixel,

    // read side: gesture_snn_top
    input  wire                 clk,
    input  wire [$clog2(T)-1:0] step,           // o_step_idx
    input  wire [9:0]           addr,           // o_in_addr
    output reg                  spike           // i_in_spike, 1 cycle after addr
);

    function [T-1:0] spike_train(input [7:0] pixel, input [9:0] a);
        integer t, n, phi;
        begin
            n   = (pixel * T + 127) / 255;
            phi = (a * 37) % T;
            for (t = 0; t < T; t = t + 1)
                spike_train[t] = (t * n + phi) % T + n >= T;
        end
    endfunction

    (* ram_style = "distributed" *)
    reg [T-1:0] trains [0:1023];                // spike train of each pixel

    always @(posedge pclk)
        if (mem_we) trains[mem_addr] <= spike_train(gray_pixel, mem_addr);

    always @(posedge clk)
        spike <= trains[addr][step];

endmodule
