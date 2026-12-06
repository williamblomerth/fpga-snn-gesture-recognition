`timescale 1ns / 1ps

module gesture_overlay (
    input        clk,
    input        reset,
    input        frame_begin,
    input  [1:0] result_class,
    input        result_toggle,
    input [11:0] x,
    input [11:0] y,
    input [15:0] pixel_in,
    output [15:0] pixel_out
);
    (* ASYNC_REG = "TRUE" *) reg [1:0] reset_sync;
    always @(posedge clk or posedge reset)
        if (reset) reset_sync <= 2'b11;
        else       reset_sync <= {reset_sync[0], 1'b0};

    wire display_reset = reset_sync[1];
    (* ASYNC_REG = "TRUE" *) reg [1:0] class_meta, class_sync;
    (* ASYNC_REG = "TRUE" *) reg [2:0] toggle_sync;
    reg seen_toggle, pending_valid, display_valid;
    reg [1:0] pending_class, display_class;

    // The producer holds each class until the next inference. Its toggle
    // arrives a cycle after the synchronized data, and the visible label
    // changes only at a display frame boundary.
    always @(posedge clk or posedge display_reset) begin
        if (display_reset) begin
            class_meta <= 0;
            class_sync <= 0;
            toggle_sync <= 0;
            seen_toggle <= 0;
            pending_valid <= 0;
            pending_class <= 0;
            display_valid <= 0;
            display_class <= 0;
        end else begin
            class_meta <= result_class;
            class_sync <= class_meta;
            toggle_sync <= {toggle_sync[1:0], result_toggle};
            if (toggle_sync[2] != seen_toggle) begin
                seen_toggle <= toggle_sync[2];
                pending_class <= class_sync;
<<<<<<< Updated upstream
                pending_valid <= (class_sync < 3);
=======
                pending_valid <= 1'b1;
>>>>>>> Stashed changes
            end
            if (frame_begin) begin
                display_class <= pending_class;
                display_valid <= pending_valid;
            end
        end
    end

    reg [63:0] label_text;
    always @* begin
        case (display_class)
            2'd0: label_text = "PAPER   ";
            2'd1: label_text = "ROCK    ";
            2'd2: label_text = "SCISSORS";
<<<<<<< Updated upstream
=======
            2'd3: label_text = "NO HAND ";
>>>>>>> Stashed changes
            default: label_text = "        ";
        endcase
    end

    // Eight 16-pixel character cells, with a 5x7 font at 2x scale.
    wire [2:0] character_index = x[6:4] - 3'd2;
    wire [7:0] character = label_text[63 - {character_index, 3'b000} -: 8];
    wire [2:0] glyph_col = x[3:1];
    wire [2:0] glyph_row = y[3:1];
    reg [34:0] glyph;
    always @* begin
        case (character)
            "A": glyph = 35'b01110_10001_10001_11111_10001_10001_10001;
            "C": glyph = 35'b01110_10001_10000_10000_10000_10001_01110;
<<<<<<< Updated upstream
            "E": glyph = 35'b11111_10000_10000_11110_10000_10000_11111;
            "I": glyph = 35'b01110_00100_00100_00100_00100_00100_01110;
            "K": glyph = 35'b10001_10010_10100_11000_10100_10010_10001;
=======
            "D": glyph = 35'b11110_10001_10001_10001_10001_10001_11110;
            "E": glyph = 35'b11111_10000_10000_11110_10000_10000_11111;
            "H": glyph = 35'b10001_10001_10001_11111_10001_10001_10001;
            "I": glyph = 35'b01110_00100_00100_00100_00100_00100_01110;
            "K": glyph = 35'b10001_10010_10100_11000_10100_10010_10001;
            "N": glyph = 35'b10001_11001_10101_10011_10001_10001_10001;
>>>>>>> Stashed changes
            "O": glyph = 35'b01110_10001_10001_10001_10001_10001_01110;
            "P": glyph = 35'b11110_10001_10001_11110_10000_10000_10000;
            "R": glyph = 35'b11110_10001_10001_11110_10100_10010_10001;
            "S": glyph = 35'b01111_10000_10000_01110_00001_00001_11110;
            default: glyph = 35'b0;
        endcase
    end

    wire panel = display_valid && x >= 12'd24 && x < 12'd166 &&
                 y >= 12'd24 && y < 12'd54;
    wire ink = x >= 12'd32 && x < 12'd160 && y >= 12'd32 &&
               y < 12'd46 && glyph_col < 3'd5 &&
               glyph[34 - (5 * glyph_row + glyph_col)];
    assign pixel_out = panel ? (ink ? 16'hffff : 16'h0000) : pixel_in;
endmodule
