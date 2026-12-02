`timescale 1ns / 1ps

// Layer 1 of the XNOR network, computed while the camera pixels arrive.
//
// The 800 x 480 frame is cut into 16 x 16 squares: 50 across, 30 down.
// For every square and each of the 32 filters:
//     sum = pixel * weight, added over the 256 pixels of the square
//     bit = sum >= threshold
// One 32-bit word per square comes out, at address {square row, square column}.
module xnor_layer1 (
    input  logic        clk,        // camera pixel clock
    input  logic        i_valid,    // a pixel is present
    input  logic [9:0]  i_x,        // 0..799
    input  logic [8:0]  i_y,        // 0..479
    input  logic [7:0]  i_pixel,    // gray
    output logic        o_valid,    // a square is finished
    output logic [10:0] o_addr,     // {row 0..29, column 0..49}
    output logic [31:0] o_word      // bit f = filter f fired
);
    logic [255:0]       w1 [0:255];     // [16 * y + x inside the square] = 32 weights, 8 bits each
    logic signed [23:0] thr1 [0:31];
    initial $readmemh("xnor_w1.mem", w1);
    initial $readmemh("xnor_thr1.mem", thr1);

    // The pixel and where it is, one clock later.
    logic       valid;
    logic [7:0] pixel;
    logic [3:0] x, y;                           // position inside the square
    logic [5:0] column;
    logic [4:0] row;
    always_ff @(posedge clk) begin
        valid <= i_valid;
        pixel <= i_pixel;
        {column, x} <= i_x;
        {row, y} <= i_y;
    end

    // A camera line crosses all 50 squares of a row, so each square's 32 sums wait in
    // `saved` until the next line comes back to it.
    logic signed [23:0] sum [0:31];             // square being crossed now
    logic [767:0]       saved [0:63];           // [column] = its 32 sums so far, 24 bits each
    logic [767:0]       next;

    wire [255:0] weights = w1[{y, x}];
    wire [767:0] so_far = saved[column];

    for (genvar f = 0; f < 32; f++) begin : filter
        wire signed [7:0]  weight = weights[8 * f +: 8];
        wire signed [23:0] start = x != 0 ? sum[f] : y != 0 ? so_far[24 * f +: 24] : 24'd0;
        wire signed [23:0] total = start + $signed({1'b0, pixel}) * weight;
        assign next[24 * f +: 24] = total;
        always_ff @(posedge clk)
            if (valid) begin
                sum[f] <= total;
                o_word[f] <= total >= thr1[f];
            end
    end

    always_ff @(posedge clk) begin
        if (valid && x == 15) saved[column] <= next;
        o_valid <= valid && x == 15 && y == 15;
        o_addr <= {row, column};
    end
endmodule
