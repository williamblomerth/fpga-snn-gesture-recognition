`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company:
// Engineer:
//
// Create Date: 2026/06/19 06:58:14
// Design Name:
// Module Name: disp_driver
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
`include "disp_parameter_cfg.v"

module disp_driver(
    input ClkDisp,
    input rst_p,
    input [`Red_Bits + `Green_Bits + `Blue_Bits - 1:0] Data,
    output DataReq,
    output reg [11:0] H_Addr,
    output reg [11:0] V_Addr,
    output reg Disp_HS,
    output reg Disp_VS,

    output reg [`Red_Bits - 1 :0]Disp_Red,
    output reg [`Green_Bits - 1 :0]Disp_Green,
    output reg [`Blue_Bits - 1 :0]Disp_Blue,

    output reg Frame_Begin,
    output reg Disp_DE,
    output Disp_PCLK
    );

    wire hcount_ov;
	wire vcount_ov;

    reg [11:0] hcount_r;
    reg [11:0] vcount_r;

    `ifdef HW_VGA
        assign Disp_PCLK = ~ClkDisp;
    `else
        assign Disp_PCLK = ClkDisp;
    `endif

<<<<<<< Updated upstream
    reg pixel_valid;
=======
    reg pixel_active, pixel_hs, pixel_vs;
>>>>>>> Stashed changes

    parameter hdat_begin = `H_Sync_Time + `H_Back_Porch + `H_Left_Border - 1'b1;
    parameter hdat_end = `H_Total_Time - `H_Right_Border - `H_Front_Porch - 1'b1;

    parameter vdat_begin  = `V_Sync_Time + `V_Back_Porch + `V_Top_Border - 1'b1;
    parameter vdat_end = `V_Total_Time - `V_Bottom_Border - `V_Front_Porch - 1'b1;

<<<<<<< Updated upstream
    // The standard FIFO presents the requested pixel after the read edge.
    assign DataReq = !rst_p &&
                     (hcount_r >= hdat_begin) && (hcount_r < hdat_end) &&
                     (vcount_r >= vdat_begin) && (vcount_r < vdat_end);

    // Coordinates identify the FIFO output pixel, including when it passes
    // through the overlay before being registered on the display pins.
    always @(posedge ClkDisp or posedge rst_p) begin
        if (rst_p) begin
            pixel_valid <= 1'b0;
            H_Addr <= 12'd0;
            V_Addr <= 12'd0;
        end else begin
            pixel_valid <= DataReq;
            H_Addr <= DataReq ? hcount_r - hdat_begin : 12'd0;
            V_Addr <= DataReq ? vcount_r - vdat_begin : 12'd0;
        end
    end
=======
    // Request the standard FIFO a cycle before registering RGB.
    assign DataReq = !rst_p &&
                     (hcount_r >= hdat_begin && hcount_r < hdat_end) &&
                     (vcount_r >= vdat_begin && vcount_r < vdat_end);
>>>>>>> Stashed changes

    ////////////////////////////////////////////////////
    assign hcount_ov = (hcount_r >= `H_Total_Time - 1);
    assign vcount_ov = (vcount_r >= `V_Total_Time - 1);

    always@(posedge ClkDisp or posedge rst_p) begin
        if(rst_p)
            hcount_r <= 0;
        else if(hcount_ov)
            hcount_r <= 0;
        else
            hcount_r <= hcount_r + 1'b1;
    end

    always@(posedge ClkDisp or posedge rst_p) begin
        if(rst_p)
            vcount_r <= 0;
        else if(hcount_ov) begin
            if(vcount_ov)
                vcount_r <= 0;
            else
                vcount_r <= vcount_r + 1'd1;
        end
        else
            vcount_r <= vcount_r;
    end

<<<<<<< Updated upstream
    always@(posedge ClkDisp) begin
        Disp_HS <= (hcount_r > `H_Sync_Time - 1);
        Disp_VS <= (vcount_r > `V_Sync_Time - 1);
        Disp_DE <= pixel_valid;
        {Disp_Red,Disp_Green,Disp_Blue} <= pixel_valid ? Data : 0;
=======
    always @(posedge ClkDisp) begin
        pixel_active <= DataReq;
        pixel_hs <= (hcount_r > `H_Sync_Time - 1);
        pixel_vs <= (vcount_r > `V_Sync_Time - 1);
        H_Addr <= DataReq ? (hcount_r - hdat_begin) : 12'd0;
        V_Addr <= DataReq ? (vcount_r - vdat_begin) : 12'd0;

        Disp_DE <= pixel_active;
        Disp_HS <= pixel_hs;
        Disp_VS <= pixel_vs;
        {Disp_Red,Disp_Green,Disp_Blue} <= pixel_active ? Data : 0;
>>>>>>> Stashed changes
    end

    reg Disp_VS_dly1;
    always@(posedge ClkDisp)
    begin
        Disp_VS_dly1 <= Disp_VS;
    end

    always@(posedge ClkDisp or posedge rst_p)
    begin
        if(rst_p)
        Frame_Begin <= 1'b0;
        else if(!Disp_VS_dly1 && Disp_VS)
        Frame_Begin <= 1'b1;
        else
        Frame_Begin <= 1'b0;
    end


endmodule
