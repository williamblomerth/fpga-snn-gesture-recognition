`timescale 1ns / 1ps

module tb_spike_encoder;

    // ========================================================
    // Parameters
    // ========================================================

    localparam int PIXEL_W   = 8;
    localparam int NUM_INPUTS = 1024;
    localparam int NUM_STEPS  = 20;

    // ========================================================
    // DUT inputs
    // ========================================================

    logic [PIXEL_W-1:0] i_pixel;

    logic [$clog2(NUM_INPUTS)-1:0] i_pixel_idx;
    logic [$clog2(NUM_STEPS)-1:0]  i_step_idx;

    // ========================================================
    // DUT outputs
    // ========================================================

    wire spike_even;
    wire spike_early;
    wire spike_late;
    wire spike_phase;

    // ========================================================
    // Instantiate all four encoders
    // ========================================================

    spike_encoder #(
        .PIXEL_W(PIXEL_W),
        .NUM_INPUTS(NUM_INPUTS),
        .NUM_STEPS(NUM_STEPS),
        .METHOD(0)
    ) dut_even (
        .i_pixel(i_pixel),
        .i_pixel_idx(i_pixel_idx),
        .i_step_idx(i_step_idx),
        .o_spike(spike_even)
    );

    spike_encoder #(
        .PIXEL_W(PIXEL_W),
        .NUM_INPUTS(NUM_INPUTS),
        .NUM_STEPS(NUM_STEPS),
        .METHOD(1)
    ) dut_early (
        .i_pixel(i_pixel),
        .i_pixel_idx(i_pixel_idx),
        .i_step_idx(i_step_idx),
        .o_spike(spike_early)
    );

    spike_encoder #(
        .PIXEL_W(PIXEL_W),
        .NUM_INPUTS(NUM_INPUTS),
        .NUM_STEPS(NUM_STEPS),
        .METHOD(2)
    ) dut_late (
        .i_pixel(i_pixel),
        .i_pixel_idx(i_pixel_idx),
        .i_step_idx(i_step_idx),
        .o_spike(spike_late)
    );

    spike_encoder #(
        .PIXEL_W(PIXEL_W),
        .NUM_INPUTS(NUM_INPUTS),
        .NUM_STEPS(NUM_STEPS),
        .METHOD(3)
    ) dut_phase (
        .i_pixel(i_pixel),
        .i_pixel_idx(i_pixel_idx),
        .i_step_idx(i_step_idx),
        .o_spike(spike_phase)
    );

    // ========================================================
    // Independent reference model
    // ========================================================

    function automatic bit reference_spike(
        input int method,
        input int pixel,
        input int pixel_idx,
        input int step
    );

        int count;
        int phase;
        int current_value;
        int previous_value;

        begin

            // Number of spikes:
            // round(pixel / 255 * 20)

            count = (pixel * NUM_STEPS + 127) / 255;

            phase = (pixel_idx * 37) % NUM_STEPS;

            current_value = 0;
            previous_value = 0;

            case (method)

                // Even
                0: begin

                    current_value =
                        ((step + 1) * count) / NUM_STEPS;

                    previous_value =
                        (step * count) / NUM_STEPS;

                    reference_spike =
                        (current_value > previous_value);

                end

                // Early
                1: begin

                    reference_spike = (step < count);

                end

                // Late
                2: begin

                    reference_spike =
                        (step >= NUM_STEPS - count);

                end

                // Phase
                3: begin

                    current_value =
                        ((step + 1) * count + phase)
                        / NUM_STEPS;

                    previous_value =
                        (step * count + phase)
                        / NUM_STEPS;

                    reference_spike =
                        (current_value > previous_value);

                end

                default: begin

                    reference_spike = 0;

                end

            endcase

        end

    endfunction

    // ========================================================
    // Test counters
    // ========================================================

    integer tests_passed = 0;
    integer tests_failed = 0;

    integer failures_even  = 0;
    integer failures_early = 0;
    integer failures_late  = 0;
    integer failures_phase = 0;

    // Limit printed failures
    integer printed_failures = 0;

    // ========================================================
    // Test task
    // ========================================================

    task automatic check_output(
        input string method_name,
        input int method,
        input logic actual,
        input int pixel,
        input int pixel_idx,
        input int step
    );

        bit expected;

        begin

            expected = reference_spike(
                method,
                pixel,
                pixel_idx,
                step
            );

            if (actual === expected) begin

                tests_passed++;

            end
            else begin

                tests_failed++;

                case (method)
                    0: failures_even++;
                    1: failures_early++;
                    2: failures_late++;
                    3: failures_phase++;
                endcase

                if (printed_failures < 20) begin

                    $display(
                        "[FAIL] %s | Pixel=%0d Index=%0d Step=%0d Expected=%0b Actual=%0b",
                        method_name,
                        pixel,
                        pixel_idx,
                        step,
                        expected,
                        actual
                    );

                    printed_failures++;

                end

            end

        end

    endtask

    // ========================================================
    // Main test
    // ========================================================

    initial begin

        i_pixel     = 0;
        i_pixel_idx = 0;
        i_step_idx  = 0;

        $display("");
        $display("==========================================");
        $display("SPIKE ENCODER TESTBENCH");
        $display("==========================================");

        $display("PIXEL_W    = %0d", PIXEL_W);
        $display("NUM_INPUTS = %0d", NUM_INPUTS);
        $display("NUM_STEPS  = %0d", NUM_STEPS);

        $display("");
        $display("Testing all pixel intensities...");
        $display("Testing all pixel indices...");
        $display("Testing all timesteps...");
        $display("");

        // ----------------------------------------------------
        // Exhaustive test
        // ----------------------------------------------------

        for (int pixel = 0; pixel < 256; pixel++) begin

            for (int idx = 0; idx < NUM_INPUTS; idx++) begin

                for (int step = 0; step < NUM_STEPS; step++) begin

                    i_pixel     = pixel;
                    i_pixel_idx = idx;
                    i_step_idx  = step;

                    // Allow combinational logic to settle
                    #1;

                    check_output(
                        "Even",
                        0,
                        spike_even,
                        pixel,
                        idx,
                        step
                    );

                    check_output(
                        "Early",
                        1,
                        spike_early,
                        pixel,
                        idx,
                        step
                    );

                    check_output(
                        "Late",
                        2,
                        spike_late,
                        pixel,
                        idx,
                        step
                    );

                    check_output(
                        "Phase",
                        3,
                        spike_phase,
                        pixel,
                        idx,
                        step
                    );

                end

            end

            // Progress update every 32 intensities
            if ((pixel + 1) % 32 == 0) begin

                $display(
                    "Progress: %0d / 256 pixel intensities",
                    pixel + 1
                );

            end

        end

        // ====================================================
        // Summary
        // ====================================================

        $display("");
        $display("==========================================");
        $display("TEST SUMMARY");
        $display("==========================================");

        $display("Tests passed: %0d", tests_passed);
        $display("Tests failed: %0d", tests_failed);

        $display("");
        $display("Failures by encoding method:");
        $display("Even:  %0d", failures_even);
        $display("Early: %0d", failures_early);
        $display("Late:  %0d", failures_late);
        $display("Phase: %0d", failures_phase);

        $display("");

        if (tests_failed == 0) begin

            $display("ALL TESTS PASSED");

        end
        else begin

            $display("TESTBENCH FAILED");

            $fatal(1, "Spike encoder verification failed.");

        end

        $finish;

    end

endmodule