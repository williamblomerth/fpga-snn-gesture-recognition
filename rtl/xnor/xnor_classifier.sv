`timescale 1ns / 1ps

// Layers 2 and 3 of the XNOR network, run once per frame on the layer 1 result
// (one 32-bit word per 16 x 16 square; 50 squares across, 30 down).
//
//   for each square:
//       read the square and its 8 neighbours                  -> 288 bits
//       for each of 64 neurons:
//           score = (ones under its +1 weights) - (ones under its -1 weights)
//           bit   = score >= threshold
//       OR the 64 bits into the square's 5 x 5 block           -> 10 x 6 blocks x 64 bits
//   for each of the 3840 block bits that is 1: add its three class weights
//   answer = class with the largest sum
module xnor_classifier (
    input  logic        clk,
    input  logic        rst,
    input  logic        i_start,
    output logic [10:0] o_addr,     // square to read: {row 0..29, column 0..49}
    input  logic [31:0] i_word,     // that square, one clock after o_addr
    output logic        o_done,     // high for one clock
    output logic [1:0]  o_class     // 0 paper, 1 rock, 2 scissors
);
    logic [287:0]       w2 [0:63];      // [neuron] bit 32 * (3 * ky + kx) + filter: 1 = weight +1, 0 = weight -1
    logic signed [11:0] thr2 [0:63];
    logic [23:0]        wout [0:3839];  // [60 * neuron + block] = 3 class weights, 8 bits each
    logic signed [31:0] bias [0:2];
    initial $readmemh("xnor_w2.mem", w2);
    initial $readmemh("xnor_thr2.mem", thr2);
    initial $readmemh("xnor_wout.mem", wout);
    initial $readmemh("xnor_bias.mem", bias);

    function automatic [8:0] count_ones(input [287:0] bits);
        count_ones = 0;
        for (int i = 0; i < 288; i++) count_ones += bits[i];
    endfunction

    typedef enum logic [2:0] {IDLE, LOAD, LAST, NEURON, POOL, READOUT, FINISH} state_t;
    state_t state;

    logic [4:0]  row;                   // square being worked on
    logic [5:0]  column;
    logic [3:0]  k;                     // neighbour 0..8: ky = k / 3, kx = k % 3
    logic [5:0]  neuron;                // 0..63
    logic [5:0]  block;                 // 0..59 = 10 * block row + block column
    logic [11:0] index;                 // 60 * neuron + block

    // The 9 words around the square, one read per clock. Outside the frame counts as 0.
    wire signed [5:0] near_row = row + k / 3 - 1;
    wire signed [6:0] near_column = column + k % 3 - 1;
    wire in_frame = near_row >= 0 && near_row < 30 && near_column >= 0 && near_column < 50;
    assign o_addr = {near_row[4:0], near_column[5:0]};
    logic         shift, in_frame_q;
    logic [287:0] window;               // neighbour k in bits 32 * k +: 32

    // One neuron per clock.
    wire [287:0]       weights = w2[neuron];
    wire signed [10:0] ones = count_ones(window);
    wire signed [10:0] plus = count_ones(window & weights);
    wire               fire = 2 * plus - ones >= thr2[neuron];
    logic [63:0]       fired;           // the 64 bits of this square

    // 5 x 5 squares share one block.
    logic [63:0] pooled [0:63];         // [block] = 64 bits
    wire         first = row % 5 == 0 && column % 5 == 0;       // first square of its block
    wire [5:0]   pooled_addr = state == READOUT ? block : (row / 5) * 10 + column / 5;
    wire [63:0]  pooled_word = pooled[pooled_addr];

    // Readout, one block bit per clock. Sums are in 1/256 of a weight step.
    logic               add, bit_q;
    logic [23:0]        class_weights;
    logic signed [31:0] sum [0:2];

    always_ff @(posedge clk) begin
        shift <= state == LOAD;         // the word asked for now arrives on the next clock
        in_frame_q <= in_frame;
        if (shift) window <= {in_frame_q ? i_word : 32'd0, window[287:32]};

        add <= state == READOUT;
        bit_q <= pooled_word[neuron];
        class_weights <= wout[index];
        for (int c = 0; c < 3; c++)
            if (add && bit_q) sum[c] <= sum[c] + $signed({class_weights[8 * c +: 8], 8'd0});

        o_done <= 0;
        if (rst) state <= IDLE;
        else case (state)
            IDLE: if (i_start) begin
                row <= 0;
                column <= 0;
                k <= 0;
                for (int c = 0; c < 3; c++) sum[c] <= bias[c];
                state <= LOAD;
            end
            LOAD: begin                 // ask for the 9 words
                k <= k + 1;
                if (k == 8) state <= LAST;
            end
            LAST: begin                 // the ninth word arrives
                neuron <= 0;
                state <= NEURON;
            end
            NEURON: begin
                fired[neuron] <= fire;
                neuron <= neuron + 1;
                if (neuron == 63) state <= POOL;
            end
            POOL: begin
                pooled[pooled_addr] <= first ? fired : pooled_word | fired;
                k <= 0;
                column <= column == 49 ? 0 : column + 1;
                if (column == 49) row <= row + 1;
                if (row == 29 && column == 49) begin
                    neuron <= 0;
                    block <= 0;
                    index <= 0;
                    state <= READOUT;
                end else state <= LOAD;
            end
            READOUT: begin
                index <= index + 1;
                block <= block == 59 ? 0 : block + 1;
                if (block == 59) neuron <= neuron + 1;
                if (index == 3839) state <= FINISH;
            end
            FINISH: if (!add) begin     // the last addition is in
                o_class <= sum[2] > sum[1] && sum[2] > sum[0] ? 2 : sum[1] > sum[0] ? 1 : 0;
                o_done <= 1;
                state <= IDLE;
            end
            default: state <= IDLE;
        endcase
    end
endmodule
