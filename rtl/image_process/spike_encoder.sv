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

    // The board configuration uses small combinational ROMs so that the
    // one-cycle BRAM-to-accumulator path has no runtime divide or modulo.
    if (PIXEL_W == 8 && NUM_STEPS == 20 && (METHOD == 1 || METHOD == 2)) begin : packed20
        (* rom_style = "distributed" *) logic [4:0] rates [0:255];
        for (genvar pixel = 0; pixel < 256; pixel++) begin : rate_entry
            assign rates[pixel] = 5'((pixel * 20 + 127) / 255);
        end
        wire [4:0] rate = rates[i_pixel];
        if (METHOD == 1) begin : early
            assign o_spike = i_step_idx < rate;
        end else begin : late
            assign o_spike = i_step_idx < 5'd20 && i_step_idx >= 5'd20 - rate;
        end
    end else if (PIXEL_W == 8 && NUM_INPUTS == 1024 && NUM_STEPS == 20 &&
                 (METHOD == 0 || METHOD == 3)) begin : spread20
        (* rom_style = "distributed" *) logic [4:0] rates [0:255];
        (* rom_style = "distributed" *) logic [4:0] phases [0:1023];
        (* rom_style = "distributed" *) logic [19:0] trains [0:1023];

        function automatic [19:0] make_train(input int rate, input int phase);
            for (int step = 0; step < 20; step++)
                make_train[step] = rate <= 20 && phase < 20 &&
                    ((step * rate + phase) % 20 + rate >= 20);
        endfunction

        for (genvar pixel = 0; pixel < 256; pixel++) begin : rate_entry
            assign rates[pixel] = 5'((pixel * 20 + 127) / 255);
        end
        for (genvar addr = 0; addr < 1024; addr++) begin : phase_entry
            assign phases[addr] = 5'((addr * 37) % 20);
        end
        for (genvar entry = 0; entry < 1024; entry++) begin : train_entry
            localparam logic [19:0] TRAIN = make_train(entry / 32, entry % 32);
            assign trains[entry] = TRAIN;
        end

        wire [4:0] phase_offset = METHOD == 3 ? phases[i_pixel_idx] : 5'd0;
        wire [19:0] train = trains[{rates[i_pixel], phase_offset}];
        assign o_spike = (i_step_idx < 20) ? train[i_step_idx] : 1'b0;
    end else begin : generic_encoder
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
    end

endmodule
