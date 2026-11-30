`timescale 1ns / 1ps

module lif_neuron #(
    parameter integer MEM_W = 20,
    parameter integer ACC_W = 20,
    parameter integer FRAC_BITS = 12,

    // Threshold = 1.0 in Q8 fixed-point representation
    parameter signed [MEM_W - 1:0] THRESHOLD = (1 <<< FRAC_BITS),

    // Beta = 0.8 approximated as 3277/4096
    parameter integer BETA_Q = 3277
)(
    input wire signed [MEM_W-1:0] i_mem_prev,
    input wire signed [ACC_W-1:0] i_syn_current,

    output wire signed [MEM_W-1:0] o_mem_next,
    output wire                    o_spike
);

    // Extended arithmetic width to avoid intermediate overflow
    localparam integer CALC_W = MEM_W + ACC_W + FRAC_BITS + 2;

    // Sign-extend membrane potential
    wire signed [CALC_W-1:0] mem_extended;

    assign mem_extended = {
        {(CALC_W-MEM_W){i_mem_prev[MEM_W-1]}},
        i_mem_prev
    };

    // Sign-extend synaptic current
    wire signed [CALC_W-1:0] current_extended;

    assign current_extended = {
        {(CALC_W-ACC_W){i_syn_current[ACC_W-1]}},
        i_syn_current
    };

    // Sign-extend threshold
    wire signed [CALC_W-1:0] threshold_extended;

    assign threshold_extended = {
        {(CALC_W-MEM_W){THRESHOLD[MEM_W-1]}},
        THRESHOLD
    };

    // Membrane decay: beta * V_previous
    wire signed [CALC_W-1:0] decay;

    assign decay = (mem_extended * BETA_Q) >>> FRAC_BITS;

    // Subtraction reset based on previous membrane potential
    wire signed [CALC_W-1:0] reset_amount;

    assign reset_amount =
        (i_mem_prev > THRESHOLD)
        ? threshold_extended
        : {CALC_W{1'b0}};

    // Calculate updated membrane potential
    wire signed [CALC_W-1:0] next_full;

    assign next_full =
        decay + current_extended - reset_amount;

    // Return updated membrane potential
    assign o_mem_next = next_full[MEM_W-1:0];

    // Generate output spike
    assign o_spike = (next_full > threshold_extended);

endmodule