`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: William Blomerth
// 
// Create Date: 11/24/2026 12:55:57 PM
// Design Name: 
// Module Name: gesture_snn_top
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module gesture_snn_top #(
    parameter int NUM_INPUTS   = 1024,  // Flattened image size
    parameter int NUM_HIDDEN   = 128,  // Hidden layer neurons
    parameter int NUM_OUTPUTS  = 3,   // Number of gesture classes
    parameter int NUM_STEPS    = 20,   // Rate-coding timesteps (default in train_snn_rate.py)
    parameter int WEIGHT_W     = 16,    // Signed fixed-point weight width
    parameter int MEM_W        = 24,   // Signed membrane potential width
    parameter int ACC_W        = 24,   // Signed synaptic current accumulator width
    parameter string W1_INIT   = "fc1_weight.mem",
    parameter string W2_INIT   = "fc2_weight.mem",
    parameter string B1_MEM_FILE   = "fc1_bias.mem",
    parameter string B2_MEM_FILE   = "fc2_bias.mem"
) (
    input  logic                            clk,
    input  logic                            rst_n,

    // Control
    input  logic                            i_start,
    output logic                            o_busy,
    output logic                            o_done,

    // Input spike interface (1-cycle read latency assumed from external encoder/BRAM)
    output logic [$clog2(NUM_STEPS)-1:0]    o_step_idx,
    output logic [$clog2(NUM_INPUTS)-1:0]   o_in_addr,
    input  logic                            i_in_spike,

    // Classification result (argmax of output spike counts)
    output logic [$clog2(NUM_OUTPUTS)-1:0]  o_pred_class
);

    localparam int W1_DEPTH   = NUM_INPUTS * NUM_HIDDEN;
    localparam int W2_DEPTH   = NUM_HIDDEN * NUM_OUTPUTS;
    localparam int CNT_W      = $clog2(NUM_STEPS + 1);
    localparam int IN_IDX_W   = $clog2(NUM_INPUTS);
    localparam int HID_IDX_W  = $clog2(NUM_HIDDEN);
    localparam int OUT_IDX_W  = $clog2(NUM_OUTPUTS);
    localparam int STEP_IDX_W = $clog2(NUM_STEPS);

    // -------------------------------------------------------------------------
    // FSM States
    // -------------------------------------------------------------------------
    typedef enum logic [3:0] {
        IDLE,
        L1_INIT,
        L1_ACCUM,
        L1_DRAIN,
        L1_LIF,
        L2_INIT,
        L2_ACCUM,
        L2_DRAIN,
        L2_LIF,
        ARGMAX,
        DONE
    } state_t;

    state_t state;

    // -------------------------------------------------------------------------
    // Loop Counters & Running Weight Addresses
    // -------------------------------------------------------------------------
    logic [STEP_IDX_W-1:0]          step_cnt;
    logic [IN_IDX_W-1:0]            in_idx;
    logic [HID_IDX_W-1:0]           hid_idx;
    logic [OUT_IDX_W-1:0]           out_idx;

    logic [$clog2(W1_DEPTH)-1:0]    w1_addr;
    logic [$clog2(W2_DEPTH)-1:0]    w2_addr;
    logic                           accum_valid; // Tracks 1-cycle BRAM read pipeline

    // -------------------------------------------------------------------------
    // On-Chip Buffers (Small FF Arrays)
    // -------------------------------------------------------------------------
    logic [NUM_HIDDEN-1:0]          hidden_spikes;
    logic [CNT_W-1:0]               out_spike_counts [NUM_OUTPUTS];
    logic                           hid_spike_d1;

    // Argmax tracking
    logic [CNT_W-1:0]               max_count;
    logic [OUT_IDX_W-1:0]           best_class;

    // -------------------------------------------------------------------------
    // BRAM Signals
    // -------------------------------------------------------------------------
    logic signed [WEIGHT_W-1:0]     w1_rdata, w2_rdata;

    logic                           v1_we, v2_we;
    logic [HID_IDX_W-1:0]           v1_addr;
    logic [OUT_IDX_W-1:0]           v2_addr;
    logic signed [MEM_W-1:0]        v1_wdata, v1_rdata;
    logic signed [MEM_W-1:0]        v2_wdata, v2_rdata;

    // -------------------------------------------------------------------------
    // Shared Accumulator & LIF Neuron Signals
    // -------------------------------------------------------------------------
    logic signed [ACC_W-1:0]        syn_acc;
    logic signed [MEM_W-1:0]        lif_mem_prev;
    logic signed [MEM_W-1:0]        lif_mem_next;
    logic                           lif_spike;

    // -------------------------------------------------------------------------
    // BRAM Instantiations
    // -------------------------------------------------------------------------
    // Layer 1 Weights (Input -> Hidden)
    bram_L1 #(
        .DATA_WIDTH (WEIGHT_W),
        .DEPTH      (W1_DEPTH),
        .INIT_FILE  (W1_INIT)
    ) u_bram_w1 (
        .clk   (clk),
        .we    (1'b0),
        .addr  (w1_addr),
        .rdata (w1_rdata)
    );

    // Layer 2 Weights (Hidden -> Output)
    bram_L1 #(
        .DEPTH      (W2_DEPTH),
        .DATA_WIDTH      (WEIGHT_W),
        .INIT_FILE  (W2_INIT)
    ) u_bram_w2 (
        .clk   (clk),
        .we    (1'b0),
        .addr  (w2_addr),
        .rdata (w2_rdata)
    );

    // Layer 1 Membrane Potentials
    bram_L1 #(
        .DEPTH (NUM_HIDDEN),
        .DATA_WIDTH (MEM_W)
    ) u_bram_v1 (
        .clk   (clk),
        .we    (v1_we),
        .addr  (v1_addr),
        .wdata (v1_wdata),
        .rdata (v1_rdata)
    );

    // Layer 2 Membrane Potentials
    bram_L1 #(
        .DEPTH (NUM_OUTPUTS),
        .DATA_WIDTH (MEM_W)
    ) u_bram_v2 (
        .clk   (clk),
        .we    (v2_we),
        .addr  (v2_addr),
        .wdata (v2_wdata),
        .rdata (v2_rdata)
    );
    
    // Layer 1 & Layer 2 Biases (Q4.12 signed, matching WEIGHT_W = 16)
    logic signed [WEIGHT_W-1:0] b1_mem [0:NUM_HIDDEN-1];
    logic signed [WEIGHT_W-1:0] b2_mem [0:NUM_OUTPUTS-1];

    initial begin
        $readmemh(B1_MEM_FILE, b1_mem);
        $readmemh(B2_MEM_FILE, b2_mem);
    end

    // -------------------------------------------------------------------------
    // Single Shared LIF Neuron
    // -------------------------------------------------------------------------
    // Reset membrane potential to 0 on the first timestep (step_cnt == 0)
    always_comb begin
        if (step_cnt == '0) begin
            lif_mem_prev = '0;
        end else if (state == L1_LIF) begin
            lif_mem_prev = v1_rdata;
        end else begin
            lif_mem_prev = v2_rdata;
        end
    end

    lif_neuron #(
        .MEM_W (MEM_W),
        .ACC_W (ACC_W)
    ) u_lif (
        .i_mem_prev    (lif_mem_prev),
        .i_syn_current (syn_acc),
        .o_mem_next    (lif_mem_next),
        .o_spike       (lif_spike)
    );

    // BRAM write-enable & address muxing, store membrane potential with neuron index as address
    assign v1_addr  = hid_idx;
    assign v1_wdata = lif_mem_next;
    assign v1_we    = (state == L1_LIF);

    assign v2_addr  = out_idx;
    assign v2_wdata = lif_mem_next;
    assign v2_we    = (state == L2_LIF);

    // External input spike addressing
    assign o_step_idx = step_cnt;
    assign o_in_addr  = in_idx;
    assign o_busy     = (state != IDLE);

    // -------------------------------------------------------------------------
    // Main Control FSM
    // -------------------------------------------------------------------------
    always_ff @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            state         <= IDLE;
            step_cnt      <= '0;
            in_idx        <= '0;
            hid_idx       <= '0;
            out_idx       <= '0;
            w1_addr       <= '0;
            w2_addr       <= '0;
            accum_valid   <= 1'b0;
            syn_acc       <= '0;
            hidden_spikes <= '0;
            hid_spike_d1  <= 1'b0;
            max_count     <= '0;
            best_class    <= '0;
            o_pred_class  <= '0;
            o_done        <= 1'b0;
            for (int i = 0; i < NUM_OUTPUTS; i++) begin
                out_spike_counts[i] <= '0;
            end
        end else begin
            o_done <= 1'b0;

            case (state)
                // -------------------------------------------------------------
                IDLE: begin
                    if (i_start) begin
                        step_cnt <= '0;
                        hid_idx  <= '0;
                        out_idx  <= '0;
                        w1_addr  <= '0;
                        w2_addr  <= '0;
                        for (int i = 0; i < NUM_OUTPUTS; i++) begin
                            out_spike_counts[i] <= '0;
                        end
                        state <= L1_INIT;
                    end
                end

                // -------------------------------------------------------------
                // Layer 1: Input -> Hidden
                // -------------------------------------------------------------
                L1_INIT: begin
                    syn_acc     <= ACC_W'(signed'(b1_mem[hid_idx]));
                    in_idx      <= '0;
                    accum_valid <= 1'b0;
                    state       <= L1_ACCUM;
                end

                L1_ACCUM: begin
                    // Accumulate previous cycle's fetched weight if input spiked
                    if (accum_valid && i_in_spike) begin
                        syn_acc <= syn_acc + ACC_W'(w1_rdata);
                    end

                    // Current cycle's address (in_idx, w1_addr) is latched by BRAM/TB on this posedge
                    if (in_idx == NUM_INPUTS - 1) begin
                        // Final read has been issued; drain it next cycle
                        state <= L1_DRAIN;
                    end else begin
                        accum_valid <= 1'b1;
                        in_idx      <= in_idx + 1'b1;
                        w1_addr     <= w1_addr + 1'b1;
                    end
                end

                L1_DRAIN: begin
                    // Accumulate the final fetched weight (in_idx == NUM_INPUTS - 1)
                    if (i_in_spike) begin
                        syn_acc <= syn_acc + ACC_W'(w1_rdata);
                    end
                    accum_valid <= 1'b0;
                    state       <= L1_LIF;
                end

                L1_LIF: begin
                    // Capture spike; v1_we writes lif_mem_next to u_bram_v1 this cycle
                    hidden_spikes[hid_idx] <= lif_spike;
                    w1_addr                <= w1_addr + 1'b1;

                    if (hid_idx == NUM_HIDDEN - 1) begin
                        hid_idx <= '0;
                        out_idx <= '0;
                        w2_addr <= '0;
                        state   <= L2_INIT;         // move onto next layer
                    end else begin
                        hid_idx <= hid_idx + 1'b1;  //otherwise step through all hidden neurons
                        state   <= L1_INIT;
                    end
                end

                // -------------------------------------------------------------
                // Layer 2: Hidden -> Output
                // -------------------------------------------------------------
                L2_INIT: begin
                    syn_acc      <= ACC_W'(signed'(b2_mem[out_idx]));
                    hid_idx      <= '0;
                    accum_valid  <= 1'b0;
                    hid_spike_d1 <= 1'b0;
                    state        <= L2_ACCUM;
                end

                L2_ACCUM: begin
                    // Accumulate previous cycle's fetched weight if hidden neuron spiked
                    if (accum_valid && hid_spike_d1) begin
                        syn_acc <= syn_acc + ACC_W'(w2_rdata);
                    end

                    // Align hidden spike with 1-cycle BRAM read latency
                    hid_spike_d1 <= hidden_spikes[hid_idx];

                    if (hid_idx == NUM_HIDDEN - 1) begin
                        // Final read has been issued; drain it next cycle
                        state <= L2_DRAIN;
                    end else begin
                        accum_valid <= 1'b1;
                        hid_idx     <= hid_idx + 1'b1;
                        w2_addr     <= w2_addr + 1'b1;
                    end
                end

                L2_DRAIN: begin
                    // Accumulate the final fetched weight (hid_idx == NUM_HIDDEN - 1)
                    if (hid_spike_d1) begin
                        syn_acc <= syn_acc + ACC_W'(w2_rdata);
                    end
                    accum_valid <= 1'b0;
                    state       <= L2_LIF;
                end

                L2_LIF: begin
                    // Accumulate output spikes over all NUM_STEPS
                    if (lif_spike) begin
                        out_spike_counts[out_idx] <= out_spike_counts[out_idx] + 1'b1;
                    end
                    w2_addr <= w2_addr + 1'b1;

                    if (out_idx == NUM_OUTPUTS - 1) begin
                        if (step_cnt == NUM_STEPS - 1) begin
                            // All timesteps finished -> find argmax
                            out_idx    <= 1;
                            max_count  <= out_spike_counts[0] + ( (out_idx == 0 && lif_spike) ? 1'b1 : 1'b0 );
                            best_class <= '0;
                            state      <= ARGMAX;
                        end else begin
                            // Next timestep
                            step_cnt <= step_cnt + 1'b1;
                            hid_idx  <= '0;
                            w1_addr  <= '0;
                            state    <= L1_INIT;
                        end
                    end else begin
                        out_idx <= out_idx + 1'b1;
                        state   <= L2_INIT;
                    end
                end

                // -------------------------------------------------------------
                // Classification: Argmax over Output Spike Counts
                // -------------------------------------------------------------
                ARGMAX: begin
                    if (out_spike_counts[out_idx] > max_count) begin
                        max_count  <= out_spike_counts[out_idx];
                        best_class <= out_idx;
                    end

                    if (out_idx == NUM_OUTPUTS - 1) begin
                        state <= DONE;
                    end else begin
                        out_idx <= out_idx + 1'b1;
                    end
                end

                DONE: begin
                    o_pred_class <= best_class;
                    o_done       <= 1'b1;
                    state        <= IDLE;
                end

                default: state <= IDLE;
            endcase
        end
    end

endmodule
