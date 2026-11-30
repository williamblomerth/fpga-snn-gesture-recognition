`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company:
// Engineer:
//
// Create Date: 2026/05/26 05:15:33
// Design Name:
// Module Name: uart_data_rx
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


module uart_data_rx#(
    parameter DATA_WIDTH = 16,
    parameter MSB_FIRST = 1
    )
    (
    input clk,
    input rst,
    input uart_rx,
    input [2:0] baud_set,
    output reg rx_done,
    output reg timeout_flag,
    output reg [DATA_WIDTH -1 : 0] data
    );

    reg [DATA_WIDTH - 1 : 0] data_r;
    wire [7:0] data_byte;
    wire byte_rx_done;
    wire [19:0] TIMEOUT;


    uart_byte_rx uart_byte_rx(
        .clk(clk),
        .rst_n(rst),
        .baud_set(baud_set),
        .uart_rx(uart_rx),
        .data_byte(data_byte),
        .rx_done(byte_rx_done)
    );

    assign TIMEOUT = (baud_set == 3'd0) ? 20'd182291:
                     (baud_set == 3'd1) ? 20'd91145:
                     (baud_set == 3'd2) ? 20'd45572:
                     (baud_set == 3'd3) ? 20'd30381:
                                          20'd15190;

    reg [31:0]timeout_cnt;

    always @(posedge clk or negedge rst)begin
        if(!rst)
            timeout_flag <= 1'b0;
        else if(timeout_cnt >= TIMEOUT)
            timeout_flag <= 1'b1;
        else if(state == S0)
            timeout_flag <= 1'b0;
    end

    reg to_state; // state: waiting a byte to be received
	always@(posedge clk or negedge rst) begin
        if(!rst)
            to_state <= 0;
        else if(!uart_rx)
            to_state <= 1;
        else if(byte_rx_done)
            to_state <= 0;
    end

    always@(posedge clk or negedge rst) begin
        if(!rst) begin
            timeout_cnt <= 32'b0;
        end
        else if(to_state) begin
            if(byte_rx_done)
                timeout_cnt <= 32'b0;
            else if(timeout_cnt >= TIMEOUT)
                timeout_cnt <= TIMEOUT;
            else
                timeout_cnt <= timeout_cnt + 1'b1;
        end

    end

    reg [1:0] state;
    reg [1:0] n_state;
    reg [8:0] cnt;

	localparam S0 = 0;
	localparam S1 = 1;
	localparam S2 = 2;

    always @(posedge clk or negedge rst) begin
        if(!rst)
            state <= S0;
        else
            state <= n_state;
    end

    always @(*) begin

        case(state)
            S0:begin
                if(DATA_WIDTH == 8)
                    n_state = S0;
                else if(byte_rx_done)
                    n_state = S1;
            end
            S1:begin
                if(timeout_flag)
                    n_state = S0;
                else if(byte_rx_done)
                    n_state = S2;
            end
            S2:begin
                if(cnt >= DATA_WIDTH)
                    n_state = S0;
                else
                    n_state = S1;
            end
            default: n_state = S0;
        endcase
    end

    always @(posedge clk or negedge rst) begin
        if(!rst) begin
            rx_done <= 0;
            data_r <= 0;
            cnt <= 0;
            data <= 0;
        end
        else begin
            rx_done <= 0;
            case(state)
                S0: begin
                    if(DATA_WIDTH == 8)begin
                        data <= data_byte;
                        rx_done <= byte_rx_done;
                    end
                    else if(byte_rx_done) begin
                        cnt <= cnt + 9'd8;
                        if(MSB_FIRST == 1)
                            data_r <= {data_r[DATA_WIDTH - 1 - 8 : 0], data_byte};
                        else
                            data_r <= {data_byte, data_r[DATA_WIDTH - 1 - 8 : 0]};
                    end
                end

                S1: begin
                    if(timeout_flag == 1) begin
                        cnt <= 0;
                        data_r <= 0;
                    end
                    else if(byte_rx_done) begin
                        cnt <= cnt + 9'd8;
                        if(MSB_FIRST == 1)
                            data_r <= {data_r[DATA_WIDTH - 1 - 8 : 0], data_byte};
                        else
                            data_r <= {data_byte, data_r[DATA_WIDTH - 1 - 8 : 0]};

                    end
                end

                S2: begin
                    if(cnt >= DATA_WIDTH) begin
                        rx_done <= 1'b1;
                        cnt <= 0;
                        data <= data_r;
                    end

                    else begin
                        rx_done <= 0;
                    end
                end
            endcase
        end
    end

endmodule
