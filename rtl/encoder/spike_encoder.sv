`timescale 1ns / 1ps

module spike_encoder #(
    parameter int PIXEL_W   = 8,
    parameter int NUM_INPUTS = 1024,
    parameter int NUM_STEPS  = 20,

    // 0 = Even
    // 1 = Early
    // 2 = Late
    // 3 = Phase
    parameter int METHOD = 3
)(
    input  logic [PIXEL_W-1:0] i_pixel,

    input  logic [$clog2(NUM_INPUTS)-1:0] i_pixel_idx,
    input  logic [$clog2(NUM_STEPS)-1:0]  i_step_idx,

    output logic o_spike
);

    // ---------------------------------------------------------
    // Parameters
    // ---------------------------------------------------------

    localparam int MAX_PIXEL = (1 << PIXEL_W) - 1;

    // ---------------------------------------------------------
    // Internal signals
    // ---------------------------------------------------------

    int unsigned spike_count;

    int unsigned phase;

    int unsigned current_value;
    int unsigned previous_value;

    int unsigned numerator;

    // ---------------------------------------------------------
    // Combinational spike encoder
    // ---------------------------------------------------------

    always_comb begin

        // Default values
        o_spike        = 1'b0;
        spike_count    = 0;
        phase          = 0;
        current_value  = 0;
        previous_value = 0;
        numerator      = 0;

        // -----------------------------------------------------
        // Calculate spike count
        //
        // N = round((pixel / 255) * NUM_STEPS)
        //
        // For the default 8-bit, T=20 configuration,
        // integer rounding gives the same count as Python.
        // -----------------------------------------------------

        numerator = int'(i_pixel) * NUM_STEPS;

        spike_count = (numerator + MAX_PIXEL / 2)
                      / MAX_PIXEL;

        // -----------------------------------------------------
        // Calculate phase offset
        // -----------------------------------------------------

        if (METHOD == 3) begin

            phase = (int'(i_pixel_idx) * 37)
                    % NUM_STEPS;

        end

        // -----------------------------------------------------
        // Spike generation
        // -----------------------------------------------------

        case (METHOD)

            // -------------------------------------------------
            // Deterministic Even
            // -------------------------------------------------

            0: begin

                current_value =
                    ((int'(i_step_idx) + 1)
                     * spike_count) / NUM_STEPS;

                previous_value =
                    (int'(i_step_idx)
                     * spike_count) / NUM_STEPS;

                o_spike = (current_value > previous_value);

            end

            // -------------------------------------------------
            // Deterministic Early
            // -------------------------------------------------

            1: begin

                o_spike = (int'(i_step_idx) < spike_count);

            end

            // -------------------------------------------------
            // Deterministic Late
            // -------------------------------------------------

            2: begin

                o_spike =
                    (int'(i_step_idx) >= NUM_STEPS - spike_count);

            end

            // -------------------------------------------------
            // Deterministic Phase
            // -------------------------------------------------

            3: begin

                current_value =
                    (((int'(i_step_idx) + 1)
                      * spike_count) + phase)
                    / NUM_STEPS;

                previous_value =
                    ((int'(i_step_idx)
                      * spike_count) + phase)
                    / NUM_STEPS;

                o_spike = (current_value > previous_value);

            end

            default: begin

                o_spike = 1'b0;

            end

        endcase

    end

endmodule