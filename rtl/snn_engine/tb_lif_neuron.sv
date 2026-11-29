`timescale 1ns / 1ps

module tb_lif_neuron;

    // ========================================================
    // Parameters
    // ========================================================

    localparam int MEM_W     = 16;
    localparam int ACC_W     = 20;
    localparam int FRAC_BITS = 8;

    localparam int SCALE     = 1 << FRAC_BITS;
    localparam int BETA_Q    = 205;
    localparam int THRESHOLD = SCALE;

    // ========================================================
    // DUT signals
    // ========================================================

    logic signed [MEM_W-1:0] mem_prev;
    logic signed [ACC_W-1:0] syn_current;

    wire signed [MEM_W-1:0] mem_next;
    wire                    spike;

    // ========================================================
    // Instantiate LIF neuron
    // ========================================================

    lif_neuron #(
        .MEM_W(MEM_W),
        .ACC_W(ACC_W),
        .FRAC_BITS(FRAC_BITS),
        .THRESHOLD(THRESHOLD),
        .BETA_Q(BETA_Q)
    ) dut (
        .i_mem_prev(mem_prev),
        .i_syn_current(syn_current),
        .o_mem_next(mem_next),
        .o_spike(spike)
    );

    // ========================================================
    // Test counters
    // ========================================================

    integer tests_passed = 0;
    integer tests_failed = 0;

    // ========================================================
    // Reference model
    //
    // Mirrors the current RTL's fixed-point arithmetic.
    //
    // This verifies implementation correctness, not yet
    // exact equivalence with snnTorch.
    // ========================================================

    function automatic integer reference_membrane(
        input integer previous_mem,
        input integer current
    );

        longint signed decay;
        longint signed reset_amount;
        longint signed result;

        begin

            decay =
                (longint'(previous_mem) * BETA_Q)
                >>> FRAC_BITS;

            reset_amount =
                (previous_mem > THRESHOLD)
                ? THRESHOLD
                : 0;

            result = decay + current - reset_amount;

            // Match the DUT's MEM_W-bit truncation.
            reference_membrane =
                $signed(result[MEM_W-1:0]);

        end

    endfunction

    // ========================================================
    // Self-checking test task
    // ========================================================

    task automatic run_test(
        input string test_name,
        input integer previous_mem,
        input integer current
    );

        integer expected_mem;
        bit expected_spike;

        longint signed full_result;
        longint signed decay;
        longint signed reset_amount;

        begin

            mem_prev    = previous_mem;
            syn_current = current;

            // Allow combinational logic to settle.
            #1;

            expected_mem =
                reference_membrane(previous_mem, current);

            decay =
                (longint'(previous_mem) * BETA_Q)
                >>> FRAC_BITS;

            reset_amount =
                (previous_mem > THRESHOLD)
                ? THRESHOLD
                : 0;

            full_result =
                decay + current - reset_amount;

            expected_spike =
                (full_result > THRESHOLD);

            if (
                mem_next === expected_mem[MEM_W-1:0] &&
                spike === expected_spike
            ) begin

                tests_passed++;

                $display(
                    "[PASS] %-30s | Prev=%0d Current=%0d Next=%0d Spike=%0b",
                    test_name,
                    previous_mem,
                    current,
                    $signed(mem_next),
                    spike
                );

            end
            else begin

                tests_failed++;

                $display(
                    "[FAIL] %-30s | Expected: Next=%0d Spike=%0b | Actual: Next=%0d Spike=%0b",
                    test_name,
                    expected_mem,
                    expected_spike,
                    $signed(mem_next),
                    spike
                );

            end

        end

    endtask

    // ========================================================
    // Sequential timestep test
    //
    // The DUT is combinational.
    // The testbench feeds each output membrane back as
    // the previous membrane for the next timestep.
    // ========================================================

    task automatic run_sequence;

        integer t;
        integer previous;
        integer current;

        begin

            $display("");
            $display("==========================================");
            $display("MULTI-TIMESTEP TEST");
            $display("==========================================");

            previous = 0;

            for (t = 0; t < 20; t++) begin

                // Constant synaptic current of 0.5
                current = SCALE / 2;

                run_test(
                    $sformatf("Timestep %0d", t),
                    previous,
                    current
                );

                previous = $signed(mem_next);

            end

        end

    endtask

    // ========================================================
    // Main test sequence
    // ========================================================

    initial begin

        mem_prev    = '0;
        syn_current = '0;

        #5;

        $display("");
        $display("==========================================");
        $display("LIF NEURON TESTBENCH");
        $display("==========================================");

        $display("MEM_W     = %0d", MEM_W);
        $display("ACC_W     = %0d", ACC_W);
        $display("FRAC_BITS = %0d", FRAC_BITS);
        $display("BETA_Q    = %0d", BETA_Q);
        $display("THRESHOLD = %0d", THRESHOLD);

        $display("");

        // ----------------------------------------------------
        // Test 1: Zero input
        // ----------------------------------------------------

        run_test(
            "Zero input",
            0,
            0
        );

        // ----------------------------------------------------
        // Test 2: Membrane integration
        //
        // Vprev = 0
        // I     = 0.5
        //
        // Expected Vnext = 0.5
        // ----------------------------------------------------

        run_test(
            "Membrane integration",
            0,
            SCALE / 2
        );

        // ----------------------------------------------------
        // Test 3: Membrane leakage
        //
        // Vprev = 0.5
        // I     = 0
        //
        // Expected Vnext ~= 0.4
        // ----------------------------------------------------

        run_test(
            "Membrane leakage",
            SCALE / 2,
            0
        );

        // ----------------------------------------------------
        // Test 4: Threshold crossing
        //
        // Vprev = 0.5
        // I     = 0.8
        //
        // Expected Vnext ~= 1.2
        // Spike = 1
        // ----------------------------------------------------

        run_test(
            "Threshold crossing",
            SCALE / 2,
            (SCALE * 8) / 10
        );

        // ----------------------------------------------------
        // Test 5: Subtraction reset
        //
        // Vprev = 1.2
        // I     = 0
        //
        // Expected Vnext ~= -0.04
        // ----------------------------------------------------

        run_test(
            "Subtraction reset",
            (SCALE * 12) / 10,
            0
        );

        // ----------------------------------------------------
        // Test 6: Negative synaptic current
        // ----------------------------------------------------

        run_test(
            "Negative current",
            SCALE / 2,
            -(SCALE / 4)
        );

        // ----------------------------------------------------
        // Test 7: Negative membrane
        // ----------------------------------------------------

        run_test(
            "Negative membrane",
            -(SCALE / 2),
            0
        );

        // ----------------------------------------------------
        // Test 8: Exactly at threshold
        //
        // Current RTL uses strict >
        // ----------------------------------------------------

        run_test(
            "Exactly at threshold",
            THRESHOLD,
            0
        );

        // ----------------------------------------------------
        // Test 9: Just above threshold
        // ----------------------------------------------------

        run_test(
            "Above threshold",
            THRESHOLD + 1,
            0
        );

        // ----------------------------------------------------
        // Test 10: Strong positive input
        // ----------------------------------------------------

        run_test(
            "Strong positive current",
            0,
            SCALE * 3
        );

        // ----------------------------------------------------
        // Test 11: Strong negative input
        // ----------------------------------------------------

        run_test(
            "Strong negative current",
            0,
            -(SCALE * 3)
        );

        // ----------------------------------------------------
        // Test 12: Positive membrane limit
        // ----------------------------------------------------

        run_test(
            "Positive membrane limit",
            32767,
            0
        );

        // ----------------------------------------------------
        // Test 13: Negative membrane limit
        // ----------------------------------------------------

        run_test(
            "Negative membrane limit",
            -32768,
            0
        );

        // ----------------------------------------------------
        // Test 14: Multi-timestep operation
        // ----------------------------------------------------

        run_sequence();

        // ----------------------------------------------------
        // Final results
        // ----------------------------------------------------

        $display("");
        $display("==========================================");
        $display("TEST SUMMARY");
        $display("==========================================");

        $display("Tests passed: %0d", tests_passed);
        $display("Tests failed: %0d", tests_failed);

        if (tests_failed == 0) begin

            $display("");
            $display("ALL TESTS PASSED");

        end
        else begin

            $display("");
            $display("TESTBENCH FAILED");

            $fatal(1, "LIF neuron verification failed.");

        end

        $finish;

    end

endmodule