`timescale 1ns / 1ps

module gesture_pipeline #(
    parameter int IMAGE_WIDTH = 800,
    parameter int IMAGE_HEIGHT = 480,
    parameter int ENCODER_METHOD = 3,
    parameter int NUM_STEPS = 20
) (
    input  logic        pclk,
    input  logic        clk_50mhz,
    input  logic        reset,
    input  logic        frame_active,
    input  logic        pixel_valid,
    input  logic [15:0] pixel_rgb565,
    output wire         uart_tx
);
    // Release reset independently in both clock domains.
    (* ASYNC_REG = "TRUE" *) logic [1:0] camera_reset;
    (* ASYNC_REG = "TRUE" *) logic [1:0] inference_reset;
    always_ff @(posedge pclk or posedge reset)
        if (reset) camera_reset <= '1;
        else       camera_reset <= {camera_reset[0], 1'b0};
    always_ff @(posedge clk_50mhz or posedge reset)
        if (reset) inference_reset <= '1;
        else       inference_reset <= {inference_reset[0], 1'b0};

    wire camera_rst = camera_reset[1];
    wire inference_rst = inference_reset[1];
    logic frame_ready, frame_released;
    (* ASYNC_REG = "TRUE" *) logic [1:0] ready_sync, released_sync;
    always_ff @(posedge pclk or posedge camera_rst)
        if (camera_rst) released_sync <= '0;
        else            released_sync <= {released_sync[0], frame_released};
    always_ff @(posedge clk_50mhz or posedge inference_rst)
        if (inference_rst) ready_sync <= '0;
        else               ready_sync <= {ready_sync[0], frame_ready};

    logic frame_active_prev, capturing;
    logic [$clog2(IMAGE_WIDTH)-1:0] x;
    logic [$clog2(IMAGE_HEIGHT+1)-1:0] y;
    logic [5:0] sample_x, sample_y;
    logic extra_pixel;

    // One center sample from each cell of a 32 x 32 grid across the full frame.
    wire sample_position = (sample_x < 32) && (sample_y < 32) &&
        (x == ((2 * int'(sample_x) + 1) * IMAGE_WIDTH) / 64) &&
        (y == ((2 * int'(sample_y) + 1) * IMAGE_HEIGHT) / 64);
    wire write_pixel = capturing && frame_active && pixel_valid && sample_position;
    wire [7:0] red = {pixel_rgb565[15:11], pixel_rgb565[15:13]};
    wire [7:0] green = {pixel_rgb565[10:5], pixel_rgb565[10:9]};
    wire [7:0] blue = {pixel_rgb565[4:0], pixel_rgb565[4:2]};
    wire [15:0] luma = 77 * red + 150 * green + 29 * blue;

    // Transfer ownership only at frame boundaries. If the consumer is busy
    // when a new frame starts, skip that entire frame.
    always_ff @(posedge pclk or posedge camera_rst) begin
        if (camera_rst) begin
            frame_active_prev <= 1'b0;
            capturing <= 1'b0;
            frame_ready <= 1'b0;
            x <= '0;
            y <= '0;
            sample_x <= '0;
            sample_y <= '0;
            extra_pixel <= 1'b0;
        end else begin
            frame_active_prev <= frame_active;
            if (frame_active && !frame_active_prev) begin
                capturing <= frame_ready == released_sync[1];
                // The first pixel can coincide with the frame edge. It is
                // before the first sample row on the supported camera sizes.
                x <= pixel_valid ? 1 : 0;
                y <= '0;
                sample_x <= '0;
                sample_y <= '0;
                extra_pixel <= 1'b0;
            end else if (!frame_active && frame_active_prev) begin
                if (capturing && y == IMAGE_HEIGHT && !extra_pixel &&
                    sample_y == 32)
                    frame_ready <= ~frame_ready;
                capturing <= 1'b0;
            end else if (capturing && pixel_valid) begin
                if (y == IMAGE_HEIGHT) begin
                    extra_pixel <= 1'b1;
                end else if (x == IMAGE_WIDTH - 1) begin
                    x <= '0;
                    y <= y + 1'b1;
                    sample_x <= '0;
                    if (sample_x == 32 || (write_pixel && sample_x == 31))
                        sample_y <= sample_y + 1'b1;
                end else begin
                    x <= x + 1'b1;
                    if (write_pixel)
                        sample_x <= sample_x + 1'b1;
                end
            end
        end
    end

    wire [9:0] pixel_addr;
    wire [$clog2(NUM_STEPS)-1:0] step_idx;
    (* ram_style = "block" *) logic [7:0] frame [0:1023];
    logic [7:0] read_pixel;
    logic [9:0] pixel_addr_d;
    logic [$clog2(NUM_STEPS)-1:0] step_idx_d;
    always_ff @(posedge pclk)
        if (write_pixel && !camera_rst)
            frame[{sample_y[4:0], sample_x[4:0]}] <= luma[15:8];
    always_ff @(posedge clk_50mhz) begin
        read_pixel <= frame[pixel_addr];
        pixel_addr_d <= pixel_addr;
        step_idx_d <= step_idx;
    end

    wire spike;
    spike_encoder #(.NUM_STEPS(NUM_STEPS), .METHOD(ENCODER_METHOD)) encoder (
        .i_pixel(read_pixel), .i_pixel_idx(pixel_addr_d),
        .i_step_idx(step_idx_d), .o_spike(spike)
    );

    typedef enum logic [1:0] {WAIT_FRAME, RUN_SNN, SEND_RESULT} state_t;
    state_t state;
    wire snn_start = (state == WAIT_FRAME) && (ready_sync[1] != frame_released);
    wire snn_done, uart_done;
    wire [1:0] prediction;
    gesture_snn_top #(.NUM_STEPS(NUM_STEPS)) snn (
        .clk(clk_50mhz), .rst_n(!inference_rst), .i_start(snn_start),
        .o_busy(), .o_done(snn_done), .o_step_idx(step_idx),
        .o_in_addr(pixel_addr), .i_in_spike(spike), .o_pred_class(prediction)
    );

    // Send the raw class index as one ASCII digit followed by CR/LF.
    wire [7:0] class_digit = 8'h30 + {6'b0, prediction};
    uart_data_tx #(.DATA_WIDTH(24), .MSB_FIRST(1)) result_tx (
        .clk(clk_50mhz), .rst(!inference_rst), .baud_set(3'd4),
        .send_en((state == RUN_SNN) && snn_done),
        .data({class_digit, 8'h0d, 8'h0a}),
        .uart_tx(uart_tx), .uart_state(), .Tx_Done(uart_done)
    );

    always_ff @(posedge clk_50mhz or posedge inference_rst) begin
        if (inference_rst) begin
            state <= WAIT_FRAME;
            frame_released <= 1'b0;
        end else begin
            case (state)
                WAIT_FRAME: if (snn_start) state <= RUN_SNN;
                RUN_SNN: if (snn_done) state <= SEND_RESULT;
                SEND_RESULT: if (uart_done) begin
                    frame_released <= ready_sync[1];
                    state <= WAIT_FRAME;
                end
                default: state <= WAIT_FRAME;
            endcase
        end
    end
endmodule
