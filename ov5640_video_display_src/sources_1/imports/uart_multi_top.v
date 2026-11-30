`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company:
// Engineer:
//
// Create Date: 2026/05/27 01:42:35
// Design Name:
// Module Name: uart_multi_top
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


module uart_multi_top #(
    parameter DATA_WIDTH = 32,
    parameter MSB_FIRST = 0

    )(
    input clk,
    input rst,
    input uart_rx,
    output [2:0] led,
    output uart_tx
    );

    wire [DATA_WIDTH -1 :0]data;
    wire rx_done;
    wire [7:0] data_byte;

    uart_data_rx
    #(
        .DATA_WIDTH(DATA_WIDTH),
        .MSB_FIRST(MSB_FIRST)
    )
    uart_data_rx(
        .clk(clk),
        .rst(rst),
        .uart_rx(uart_rx),
        .baud_set(3'd4),
        .data(data),
        .timeout_flag(led[0]),
        .rx_done(rx_done)
    );

    uart_data_tx
    #(
        .DATA_WIDTH(DATA_WIDTH),
        .MSB_FIRST(MSB_FIRST)
    )
    uart_byte_tx(
        .clk(clk),
        .rst(rst),
        .baud_set(3'd4),
        .send_en(rx_done),
        .data(data),
        .Tx_Done(led[1]),
        .uart_state(led[2])
    );

endmodule
