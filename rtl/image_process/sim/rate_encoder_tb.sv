`timescale 1ns / 1ps


module rate_encoder_tb;

    localparam T = 20;

    reg  [9:0] addr = 0;
    reg  [7:0] gray_pixel = 0;
    reg  [4:0] step = 0;
    wire       spike;

    spike_encoder #(.NUM_STEPS(T), .METHOD(3)) dut (
        .i_pixel(gray_pixel), .i_pixel_idx(addr), .i_step_idx(step), .o_spike(spike)
    );

    string    classes [3] = '{"paper", "rock", "scissors"};
    reg [7:0] img [0:1023];
    integer   t, p, fd, errors;

    // reference, written like rate_encoder.py: n = round(pixel/255 * T), spike when (t+1)*n+phi crosses a multiple of T
    function ref_spike(input [7:0] pixel, input integer a, input integer t);
        integer n, phi;
        begin
            n         = $rtoi(pixel * T / 255.0 + 0.5);
            phi       = (a * 37) % T;
            ref_spike = ((t + 1) * n + phi) / T > (t * n + phi) / T;
        end
    endfunction

    initial begin
        foreach (classes[c]) begin
            $readmemh({classes[c], "_gray.mem"}, img);
            errors = 0;

            fd = $fopen({"input_spikes_", classes[c], ".mem"}, "w");
            $fdisplay(fd, "// %s = class %0d, rate_encoder phase T=%0d, line = step*1024 + y*32 + x", classes[c], c, T);
            for (t = 0; t < T; t = t + 1)                   // SNN reads one address per clock
                for (p = 0; p < 1024; p = p + 1) begin
                    step = t; addr = p; gray_pixel = img[p];
                    #1 $fdisplay(fd, "%0d", spike);
                    if (spike !== ref_spike(img[p], p, t)) errors = errors + 1;
                end
            $fclose(fd);
            $display("%s: %0d errors in %0d spikes -> %s", classes[c], errors, T * 1024, errors ? "FAIL" : "PASS");
            if (errors) $fatal(1, "Phase encoding mismatch");
        end
        $finish;
    end

endmodule
