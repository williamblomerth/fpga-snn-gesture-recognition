`timescale 1ns / 1ps

// Copy of gesture_csnn_top.sv: 4 classes, 24-bit layer 1 weights (batch norm folded in), csnn4_*.mem.
//
// Convolutional SNN (the snnTorch tutorial 6 network) on a 32 x 32 gray image.
//
//   once per image
//       current 1 = max over 2 x 2 of conv 5 x 5, 12 filters, on the pixels       -> 14 x 14 x 12
//   every time step
//       layer 1: LIF neurons driven by current 1                                  -> 14 x 14 x 12 spikes
//       layer 2: max over 2 x 2 of conv 5 x 5, 64 filters, on those spikes; LIF    -> 5 x 5 x 64 spikes
//       layer 3: 4 LIF neurons driven by the layer 2 spikes; their spikes are counted
//   answer = class whose neuron spiked most
//
// Neuron n of a layer = (row * side + column) * channels + channel.
// One shared lif_neuron (rtl/snn_core/src/lif_neuron.sv, unchanged) with beta = 0.5.
// Weights and potentials are Q4.12, as in gesture_snn_top.
module gesture_csnn4_top #(
    parameter int NUM_STEPS = 20
) (
    input  logic        clk,
    input  logic        rst_n,
    input  logic        i_start,
    output logic        o_busy,
    output logic        o_done,
    output logic [9:0]  o_in_addr,      // pixel to read: {y, x}
    input  logic [7:0]  i_in_pixel,     // that pixel, one clock after o_in_addr
    output logic [1:0]  o_pred_class    // 0 paper, 1 rock, 2 scissors, 3 nothing
);
    // Weights
    logic signed [23:0] w1 [0:299];     // [filter * 25 + tap], tap = 5 * ky + kx
    logic signed [23:0] b1 [0:11];
    logic [191:0]       w2 [0:1599];    // [filter * 25 + tap] = 12 input channels, 16 bits each
    logic signed [15:0] b2 [0:63];
    logic [63:0]        w3 [0:1599];    // [layer 2 neuron] = 4 classes, 16 bits each
    logic signed [15:0] b3 [0:3];
    initial begin
        $readmemh("csnn4_w1.mem", w1);
        $readmemh("csnn4_b1.mem", b1);
        $readmemh("csnn4_w2.mem", w2);
        $readmemh("csnn4_b2.mem", b2);
        $readmemh("csnn4_w3.mem", w3);
        $readmemh("csnn4_b3.mem", b3);
    end

    // Kept from one time step to the next
    logic signed [23:0] cur1 [0:2351];  // layer 1 input currents (the same at every step)
    logic signed [23:0] mem1 [0:2351];  // membrane potentials
    logic signed [23:0] mem2 [0:1599];
    logic signed [23:0] mem3 [0:3];
    logic [11:0]        spk1 [0:195];   // [position] = spikes of its 12 channels
    logic               spk2 [0:1599];
    logic [4:0]         out_spike_counts [0:3];

    typedef enum logic [3:0] {IDLE, CONV, POOLED, L1_READ, L1_LIF, FC_READ, FC_ADD, L3_LIF, DONE} state_t;
    state_t state;

    logic        layer2;                // 0: working on layer 1, 1: on layer 2
    logic [4:0]  step;
    logic [11:0] n;                     // neuron
    logic [3:0]  row, column;           // its position
    logic [5:0]  channel;               // its channel (the class in L3_LIF)
    logic [1:0]  q;                     // which of the 2 x 2 conv outputs under this neuron
    logic [4:0]  tap;                   // 0..24 = 5 * ky + kx

    wire [3:0] side = layer2 ? 5 : 14;
    wire [6:0] channels = layer2 ? 64 : 12;
    wire [7:0] position = row * side + column;
    wire       last_channel = channel == channels - 1;
    wire       last_neuron = last_channel && column == side - 1 && row == side - 1;

    task automatic next_neuron();       // n + 1, back to 0 after the last one
        n <= last_neuron ? 0 : n + 1;
        channel <= last_channel ? 0 : channel + 1;
        if (last_channel) begin
            column <= column == side - 1 ? 0 : column + 1;
            if (column == side - 1) row <= row == side - 1 ? 0 : row + 1;
        end
    endtask

    // Everything is read one clock after its address.
    wire [5:0] src_y = 2 * row + q[1] + tap / 5;        // input row and column under this tap
    wire [5:0] src_x = 2 * column + q[0] + tap % 5;
    assign o_in_addr = {src_y[4:0], src_x[4:0]};

    logic signed [23:0] w1_q;
    logic [191:0]       w2_q;
    logic [63:0]        w3_q;
    logic [11:0]        spk1_q;
    logic               spk2_q;
    logic signed [23:0] cur1_q, mem1_q, mem2_q;
    always_ff @(posedge clk) begin
        w1_q <= w1[channel * 25 + tap];
        w2_q <= w2[channel * 25 + tap];
        w3_q <= w3[n];
        spk1_q <= spk1[src_y * 14 + src_x];
        spk2_q <= spk2[n];
        cur1_q <= cur1[n];
        mem1_q <= mem1[n];
        mem2_q <= mem2[n];
    end

    // One conv tap: layer 1 multiplies a pixel, layer 2 adds the weights of the channels that spiked.
    logic signed [31:0] acc, best, term;
    logic signed [23:0] acc3 [0:3];
    always_comb begin
        term = 0;
        if (!layer2) term = $signed({1'b0, i_in_pixel}) * w1_q;
        else for (int c = 0; c < 12; c++)
            if (spk1_q[c]) term = term + $signed(w2_q[16 * c +: 16]);
    end
    wire signed [31:0] bias = layer2 ? b2[channel] : b1[channel];
    wire signed [31:0] total = acc + term;

    // The shared neuron.
    logic signed [23:0] lif_mem, lif_current;
    wire signed [23:0]  lif_mem_next;
    wire                lif_spike;
    always_comb begin
        case (state)
            L1_LIF:  begin lif_mem = mem1_q;              lif_current = cur1_q; end
            POOLED:  begin lif_mem = mem2_q;              lif_current = best[23:0]; end
            default: begin lif_mem = mem3[channel[1:0]];  lif_current = acc3[channel[1:0]]; end
        endcase
        if (step == 0) lif_mem = 0;     // every image starts from rest
    end
    lif_neuron #(.MEM_W(24), .ACC_W(24), .BETA_Q(2048)) u_lif (
        .i_mem_prev(lif_mem), .i_syn_current(lif_current),
        .o_mem_next(lif_mem_next), .o_spike(lif_spike)
    );

    logic [1:0] winner;                 // the class with the most spikes, the lowest one on a tie
    always_comb begin
        winner = 0;
        for (int c = 1; c < 4; c++)
            if (out_spike_counts[c] > out_spike_counts[winner]) winner = c[1:0];
    end

    logic [11:0] word;                  // layer 1 spikes of one position, being collected
    assign o_busy = state != IDLE;

    always_ff @(posedge clk) begin
        o_done <= 0;
        if (!rst_n) state <= IDLE;
        else case (state)
            IDLE: if (i_start) begin
                layer2 <= 0;
                step <= 0;
                n <= 0;
                row <= 0;
                column <= 0;
                channel <= 0;
                q <= 0;
                tap <= 0;
                for (int c = 0; c < 4; c++) out_spike_counts[c] <= 0;
                state <= CONV;
            end

            // One conv output = bias + 25 taps. What is asked for at tap t arrives at t + 1.
            CONV: begin
                acc <= tap == 0 ? bias : total;
                tap <= tap + 1;
                if (tap == 25) begin
                    if (q == 0 || total > best) best <= total;
                    tap <= 0;
                    q <= q + 1;
                    if (q == 3) state <= POOLED;
                end
            end

            // best = max of the 4 conv outputs under this neuron.
            POOLED: begin
                if (!layer2) cur1[n] <= best >>> 8;
                else begin
                    mem2[n] <= lif_mem_next;
                    spk2[n] <= lif_spike;
                end
                next_neuron();
                if (!last_neuron) state <= CONV;
                else if (!layer2) state <= L1_READ;         // currents done: start the time steps
                else begin
                    for (int c = 0; c < 4; c++) acc3[c] <= b3[c];
                    state <= FC_READ;
                end
            end

            // Layer 1, two clocks per neuron: read its current and potential, then update.
            L1_READ: state <= L1_LIF;
            L1_LIF: begin
                mem1[n] <= lif_mem_next;
                word <= {lif_spike, word[11:1]};
                if (last_channel) spk1[position] <= {lif_spike, word[11:1]};
                next_neuron();
                if (last_neuron) begin
                    layer2 <= 1;
                    state <= CONV;
                end else state <= L1_READ;
            end

            // Layer 3 currents: add the weights of every layer 2 neuron that spiked.
            FC_READ: state <= FC_ADD;
            FC_ADD: begin
                for (int c = 0; c < 4; c++)
                    if (spk2_q) acc3[c] <= acc3[c] + $signed(w3_q[16 * c +: 16]);
                next_neuron();
                state <= last_neuron ? L3_LIF : FC_READ;
            end

            // The 4 output neurons, then the next time step.
            L3_LIF: begin
                mem3[channel[1:0]] <= lif_mem_next;
                if (lif_spike) out_spike_counts[channel[1:0]] <= out_spike_counts[channel[1:0]] + 1;
                channel <= channel + 1;
                if (channel == 3) begin
                    channel <= 0;
                    layer2 <= 0;
                    step <= step + 1;
                    state <= step == NUM_STEPS - 1 ? DONE : L1_READ;
                end
            end

            DONE: begin
                o_pred_class <= winner;
                o_done <= 1;
                state <= IDLE;
            end
            default: state <= IDLE;
        endcase
    end
endmodule
