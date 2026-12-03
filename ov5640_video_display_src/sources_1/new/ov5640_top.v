`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company:
// Engineer:
//
// Create Date: 2026/07/23 22:10:20
// Design Name:
// Module Name: ov5640_top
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


module ov5640_top(
    input           reset_n          ,
    output          led              ,
    //camera interface
    output          camera_sclk      ,
    inout           camera_sdat      ,
    input           camera_vsync     ,
    input           camera_href      ,
    input           camera_pclk      ,
    output          camera_xclk      ,
    input  [7:0]    camera_data      ,
    //TFT Interface
    output [15:0]   TFT_rgb          ,
    output          TFT_hs           ,
    output          TFT_vs           ,
    output          TFT_clk          ,
    output          TFT_de           ,
    output          TFT_pwm          ,
    //ov5640 init IIC interface
    output           SiI9022_sclk     ,
    inout           SiI9022_sdat     ,
    //DDR3 Interface
    // Inouts
    inout  [31:0]   ddr3_dq          ,
    inout  [3:0]    ddr3_dqs_n       ,
    inout  [3:0]    ddr3_dqs_p       ,
    // Outputs
    output [14:0]   ddr3_addr        ,
    output [2:0]    ddr3_ba          ,
    output          ddr3_ras_n       ,
    output          ddr3_cas_n       ,
    output          ddr3_we_n        ,
    output          ddr3_reset_n     ,
    output [0:0]    ddr3_ck_p        ,
    output [0:0]    ddr3_ck_n        ,
    output [0:0]    ddr3_cke         ,
    output [0:0]    ddr3_cs_n        ,
    output [3:0]    ddr3_dm          ,
    output [0:0]    ddr3_odt         ,
    inout           FIXED_IO_ddr_vrn ,
    inout           FIXED_IO_ddr_vrp ,
    inout [53:0]    FIXED_IO_mio     ,
    inout           FIXED_IO_ps_clk  ,
    inout           FIXED_IO_ps_porb ,
    inout           FIXED_IO_ps_srstb
    );

    parameter IMAGE_WIDTH  = 800;
    parameter IMAGE_HEIGHT = 480;
    parameter GESTURE_ENCODER_METHOD = 3;

    parameter DDR_BASE_ADDR = 32'h1800000;

    //clock
    wire          ps2pl_clk50m_0; //pl fabric clk 50m
    wire          ps2pl_resetn_0; //ps2pl resetn
    wire          pll_locked;
    wire          loc_clk50m;
    wire          loc_clk24m;
    wire          loc_clk100m;
    wire          disp_clk;
    wire          disp_clk5x;
    wire          reset;

    //camera interface
    wire          camera_init_done;
    wire          pclk_bufg_o;
    wire [15:0]   image_data;
    wire          image_data_valid;
    wire          image_data_hs;
    wire          image_data_vs;

    //tft
    wire          frame_begin;
    wire          disp_data_req;
    wire [15:0]   disp_data;

    //VGA
    wire [4:0]Disp_Red;
    wire [5:0]Disp_Green;
    wire [4:0]Disp_Blue;

    //wr_fifo Interface
    wire          wrfifo_clr;
    wire [15:0]   wrfifo_din;
    wire          wrfifo_wren;
    //rd_fifo Interface
    wire          rdfifo_clr;
    wire          rdfifo_rden;
    wire [15 :0]  rdfifo_dout;

    //axi
    wire [3:0]    s_axi_awid;
    wire [31:0]   s_axi_awaddr;
    wire [7:0]    s_axi_awlen;
    wire [2:0]    s_axi_awsize;
    wire [1:0]    s_axi_awburst;
    wire [0:0]    s_axi_awlock;
    wire [3:0]    s_axi_awcache;
    wire [2:0]    s_axi_awprot;
    wire [3:0]    s_axi_awqos;
    wire [3:0]    s_axi_awregion;
    wire          s_axi_awvalid;
    wire          s_axi_awready;
    //
    wire [63:0]   s_axi_wdata;
    wire [7:0]    s_axi_wstrb;
    wire          s_axi_wlast;
    wire          s_axi_wvalid;
    wire          s_axi_wready;
    //
    wire [3:0]    s_axi_bid;
    wire [1:0]    s_axi_bresp;
    wire          s_axi_bvalid;
    wire          s_axi_bready;
    //
    wire [3:0]    s_axi_arid;
    wire [31:0]   s_axi_araddr;
    wire [7:0]    s_axi_arlen;
    wire [2:0]    s_axi_arsize;
    wire [1:0]    s_axi_arburst;
    wire [0:0]    s_axi_arlock;
    wire [3:0]    s_axi_arcache;
    wire [2:0]    s_axi_arprot;
    wire [3:0]    s_axi_arqos;
    wire [3:0]    s_axi_arregion;
    wire          s_axi_arvalid;
    wire          s_axi_arready;
    //
    wire [3:0]    s_axi_rid;
    wire [63:0]   s_axi_rdata;
    wire [1:0]    s_axi_rresp;
    wire          s_axi_rlast;
    wire          s_axi_rvalid;
    wire          s_axi_rready;
    //
    wire          s_axi_aclk;
    wire          s_axi_resetn;

    assign loc_clk50m        = ps2pl_clk50m_0;
    assign s_axi_aclk        = loc_clk100m;
    assign led = {camera_init_done};

    wire          pl_reset_n;
    wire          reset_pre;
    reg  [19:0]   reset_sync;
    assign pl_reset_n = ps2pl_resetn_0 & reset_n;
    assign reset_pre     = ~pll_locked;

    always @(posedge loc_clk100m or posedge reset_pre) begin
        if(reset_pre)
            reset_sync <= {20{1'b1}};
        else
            reset_sync <= reset_sync << 1;
    end

    assign reset = reset_sync[19]; //active high
    assign s_axi_resetn = pll_locked;

    pll pll
    (
        // Clock out ports
    .clk_out1 (loc_clk100m     ), // output clk_out1
    .clk_out2 (disp_clk        ), // output clk_out2
    .clk_out3 (loc_clk24m      ), // output clk_out3
    // Status and control signals
    .resetn   (pl_reset_n  ), // input reset
    .locked   (pll_locked      ), // output locked
    // Clock in ports
    .clk_in1  (ps2pl_clk50m_0  )  // input clk_in1
    );

    assign camera_xclk = loc_clk24m;

    ov5640_init
    #(
    .CAMERA_TYPE    ( "ov5640"     ),//"ov5640" or "ov7725"
    .IMAGE_TYPE     ( 0            ),// 0: RGB; 1: JPEG
    .IMAGE_WIDTH    ( IMAGE_WIDTH  ),
    .IMAGE_HEIGHT   ( IMAGE_HEIGHT ),
    .IMAGE_FLIP_EN  ( 0            ),// 0: not flop，1: upside down
    .IMAGE_MIRROR_EN( 0            ) // 0: not mirror，1: mirror
    )camera_init
    (
    .clk         (loc_clk50m        ),
    .rst_n       (!reset          ),
    .Init_Done   ( camera_init_done ),
    .camera_rst_n(                  ),
    .camera_pwdn (                  ),
    .i2c_sclk    (camera_sclk       ),
    .i2c_sdat    (camera_sdat       )
    );

    BUFG BUFG_inst (
    .O(pclk_bufg_o ), // 1-bit output: Clock output
    .I(camera_pclk )  // 1-bit input: Clock input
    );

    DVP_Capture DVP_Capture(
    .rst_p      (reset            ),//input
    .pclk       (pclk_bufg_o      ),//input
    .Vsync      (camera_vsync     ),//input
    .Href       (camera_href      ),//input
    .Data       (camera_data      ),//input     [7:0]

    .ImageState (                 ),//output reg
    .DataValid  (image_data_valid ),//output
    .DataPixel  (image_data       ),//output    [15:0]
    .DataHs     (image_data_hs    ),//output
    .DataVs     (image_data_vs    ),//output
    .Xaddr      (                 ),//output    [11:0]
    .Yaddr      (                 ) //output    [11:0]
    );

    wire [1:0] gesture_class;
    wire gesture_toggle;
    wire [11:0] display_x, display_y;
    wire [15:0] display_pixel_with_label;

    gesture_pipeline #(
        .IMAGE_WIDTH(IMAGE_WIDTH),
        .IMAGE_HEIGHT(IMAGE_HEIGHT),
        .ENCODER_METHOD(GESTURE_ENCODER_METHOD)
    ) gesture_recognition (
        .pclk(pclk_bufg_o),
        .clk_50mhz(loc_clk50m),
        .reset(reset_pre),
        .frame_active(image_data_vs),
        .pixel_valid(image_data_valid),
        .pixel_rgb565(image_data),
        .result_class(gesture_class),
        .result_toggle(gesture_toggle)
    );

    gesture_overlay overlay (
        .clk(disp_clk), .reset(reset_pre), .frame_begin(frame_begin),
        .result_class(gesture_class), .result_toggle(gesture_toggle),
        .x(display_x), .y(display_y), .pixel_in(disp_data),
        .pixel_out(display_pixel_with_label)
    );

    disp_driver disp_driver(
    .ClkDisp     (disp_clk       ),//input
    .rst_p       (reset          ),//input

    .Data        (display_pixel_with_label),//input
    .DataReq     (disp_data_req  ),//output

    .H_Addr      (display_x      ),//output
    .V_Addr      (display_y      ),//output

    .Disp_HS     (TFT_hs         ),//output
    .Disp_VS     (TFT_vs         ),//output
    .Disp_Red    (Disp_Red ),//output
    .Disp_Green  (Disp_Green  ),//output
    .Disp_Blue   (Disp_Blue   ),//output
    .Frame_Begin (frame_begin    ),//output
    .Disp_DE     (TFT_de         ),//output
    .Disp_PCLK   (TFT_clk        )//output
    );

    assign TFT_rgb = {Disp_Red,Disp_Green,Disp_Blue};
    assign TFT_pwm = 1'b1;

    assign wrfifo_clr  = reset;
    assign wrfifo_wren = image_data_valid;
    assign wrfifo_din  = image_data;

    assign rdfifo_clr  = reset || frame_begin;
    assign rdfifo_rden = disp_data_req;
    assign disp_data   = rdfifo_dout;

    fifo_axi4_adapter #(
    .FIFO_DW                (16                   ),
    .WR_AXI_BYTE_ADDR_BEGIN (DDR_BASE_ADDR + 1'b1 ),
    .WR_AXI_BYTE_ADDR_END   (DDR_BASE_ADDR + IMAGE_WIDTH*IMAGE_HEIGHT*2),
    .RD_AXI_BYTE_ADDR_BEGIN (DDR_BASE_ADDR + 1'b1 ),
    .RD_AXI_BYTE_ADDR_END   (DDR_BASE_ADDR + IMAGE_WIDTH*IMAGE_HEIGHT*2),

    .AXI_DATA_WIDTH         (64                   ),
    .AXI_ADDR_WIDTH         (32                   ),
    .AXI_ID                 (4'b0000              ),
    .AXI_BURST_LEN          (8'd15                )  //axi burst length = 16
    )fifo_axi4_adapter_inst
    (
    //clock reset
    .clk                 (loc_clk100m         ),
    .reset               (reset               ),
    //wr_fifo Interface
    .wrfifo_clr          (wrfifo_clr          ),
    .wrfifo_clk          (pclk_bufg_o         ),
    .wrfifo_wren         (wrfifo_wren         ),
    .wrfifo_din          (wrfifo_din          ),
    .wrfifo_full         (                    ),
    .wrfifo_wr_cnt       (                    ),
    //rd_fifo Interface
    .rdfifo_clr          (rdfifo_clr          ),
    .rdfifo_clk          (disp_clk            ),
    .rdfifo_rden         (rdfifo_rden         ),
    .rdfifo_dout         (rdfifo_dout         ),
    .rdfifo_empty        (                    ),
    .rdfifo_rd_cnt       (                    ),
    // Master Interface Write Address Ports
    .m_axi_awid          (s_axi_awid          ),
    .m_axi_awaddr        (s_axi_awaddr        ),
    .m_axi_awlen         (s_axi_awlen         ),
    .m_axi_awsize        (s_axi_awsize        ),
    .m_axi_awburst       (s_axi_awburst       ),
    .m_axi_awlock        (s_axi_awlock        ),
    .m_axi_awcache       (s_axi_awcache       ),
    .m_axi_awprot        (s_axi_awprot        ),
    .m_axi_awqos         (s_axi_awqos         ),
    .m_axi_awregion      (s_axi_awregion      ),
    .m_axi_awvalid       (s_axi_awvalid       ),
    .m_axi_awready       (s_axi_awready       ),
    // Master Interface Write Data Ports
    .m_axi_wdata         (s_axi_wdata         ),
    .m_axi_wstrb         (s_axi_wstrb         ),
    .m_axi_wlast         (s_axi_wlast         ),
    .m_axi_wvalid        (s_axi_wvalid        ),
    .m_axi_wready        (s_axi_wready        ),
    // Master Interface Write Response Ports
    .m_axi_bid           (4'b0000             ),
    .m_axi_bresp         (s_axi_bresp         ),
    .m_axi_bvalid        (s_axi_bvalid        ),
    .m_axi_bready        (s_axi_bready        ),
    // Master Interface Read Address Ports
    .m_axi_arid          (s_axi_arid          ),
    .m_axi_araddr        (s_axi_araddr        ),
    .m_axi_arlen         (s_axi_arlen         ),
    .m_axi_arsize        (s_axi_arsize        ),
    .m_axi_arburst       (s_axi_arburst       ),
    .m_axi_arlock        (s_axi_arlock        ),
    .m_axi_arcache       (s_axi_arcache       ),
    .m_axi_arprot        (s_axi_arprot        ),
    .m_axi_arqos         (s_axi_arqos         ),
    .m_axi_arregion      (s_axi_arregion      ),
    .m_axi_arvalid       (s_axi_arvalid       ),
    .m_axi_arready       (s_axi_arready       ),
    // Master Interface Read Data Ports
    .m_axi_rid           (4'b0000             ),
    .m_axi_rdata         (s_axi_rdata         ),
    .m_axi_rresp         (s_axi_rresp         ),
    .m_axi_rlast         (s_axi_rlast         ),
    .m_axi_rvalid        (s_axi_rvalid        ),
    .m_axi_rready        (s_axi_rready        )
    );

    system_wrapper system_wrapper
    (
    .DDR_addr            (ddr3_addr           ),
    .DDR_ba              (ddr3_ba             ),
    .DDR_cas_n           (ddr3_cas_n          ),
    .DDR_ck_n            (ddr3_ck_n           ),
    .DDR_ck_p            (ddr3_ck_p           ),
    .DDR_cke             (ddr3_cke            ),

    .DDR_cs_n            (ddr3_cs_n           ),
    .DDR_dm              (ddr3_dm             ),
    .DDR_dq              (ddr3_dq             ),
    .DDR_dqs_n           (ddr3_dqs_n          ),
    .DDR_dqs_p           (ddr3_dqs_p          ),
    .DDR_odt             (ddr3_odt            ),
    .DDR_ras_n           (ddr3_ras_n          ),
    .DDR_reset_n         (ddr3_reset_n        ),
    .DDR_we_n            (ddr3_we_n           ),
    .FIXED_IO_ddr_vrn    (FIXED_IO_ddr_vrn    ),
    .FIXED_IO_ddr_vrp    (FIXED_IO_ddr_vrp    ),
    .FIXED_IO_mio        (FIXED_IO_mio        ),
    .FIXED_IO_ps_clk     (FIXED_IO_ps_clk     ),
    .FIXED_IO_ps_porb    (FIXED_IO_ps_porb    ),
    .FIXED_IO_ps_srstb   (FIXED_IO_ps_srstb   ),
    .ps2pl_clk50m_0      (ps2pl_clk50m_0      ),
    .ps2pl_resetn_0      (ps2pl_resetn_0      ),
    //Slave Interface Read Address Ports
    .pl2ps_axi_0_araddr  (s_axi_araddr        ),
    .pl2ps_axi_0_arburst (s_axi_arburst       ),
    .pl2ps_axi_0_arcache (s_axi_arcache       ),
    .pl2ps_axi_0_arlen   (s_axi_arlen         ),
    .pl2ps_axi_0_arlock  (s_axi_arlock        ),
    .pl2ps_axi_0_arprot  (s_axi_arprot        ),
    .pl2ps_axi_0_arqos   (s_axi_arqos         ),
//    .pl2ps_axi_0_arregion(s_axi_arregion      ),
    .pl2ps_axi_0_arready (s_axi_arready       ),
    .pl2ps_axi_0_arsize  (s_axi_arsize        ),
    .pl2ps_axi_0_arvalid (s_axi_arvalid       ),
    //Slave Interface Write Address Ports
    .pl2ps_axi_0_awaddr  (s_axi_awaddr        ),
    .pl2ps_axi_0_awburst (s_axi_awburst       ),
    .pl2ps_axi_0_awcache (s_axi_awcache       ),
    .pl2ps_axi_0_awlen   (s_axi_awlen         ),
    .pl2ps_axi_0_awlock  (s_axi_awlock        ),
    .pl2ps_axi_0_awprot  (s_axi_awprot        ),
    .pl2ps_axi_0_awqos   (s_axi_awqos         ),
//    .pl2ps_axi_0_awregion(s_axi_awregion      ),
    .pl2ps_axi_0_awready (s_axi_awready       ),
    .pl2ps_axi_0_awsize  (s_axi_awsize        ),
    .pl2ps_axi_0_awvalid (s_axi_awvalid       ),
    //Slave Interface Write Response Ports
    .pl2ps_axi_0_bready  (s_axi_bready        ),
    .pl2ps_axi_0_bresp   (s_axi_bresp         ),
    .pl2ps_axi_0_bvalid  (s_axi_bvalid        ),
    //Slave Interface Read Data Ports
    .pl2ps_axi_0_rdata   (s_axi_rdata         ),
    .pl2ps_axi_0_rlast   (s_axi_rlast         ),
    .pl2ps_axi_0_rready  (s_axi_rready        ),
    .pl2ps_axi_0_rresp   (s_axi_rresp         ),
    .pl2ps_axi_0_rvalid  (s_axi_rvalid        ),
    //Slave Interface Write Data Ports
    .pl2ps_axi_0_wdata   (s_axi_wdata         ),
    .pl2ps_axi_0_wlast   (s_axi_wlast         ),
    .pl2ps_axi_0_wready  (s_axi_wready        ),
    .pl2ps_axi_0_wstrb   (s_axi_wstrb         ),
    .pl2ps_axi_0_wvalid  (s_axi_wvalid        ),
    //Slave Interface ACLK RESET
    .pl2ps_axi_aclk_0    (s_axi_aclk          ),
    .pl2ps_axi_reset_n  (s_axi_resetn        )
    );

    reg [20:0]cnt;
    reg Go;

    always@(posedge ps2pl_clk50m_0 or negedge ps2pl_resetn_0)
    if(!ps2pl_resetn_0)
        cnt <= 0;
    else if(cnt <= 499999)
        cnt <= cnt + 1 ;
    else
        cnt <= 500001;


    always@(posedge ps2pl_clk50m_0 or negedge ps2pl_resetn_0)
    if(!ps2pl_resetn_0)
        Go <= 0;
    else if(cnt == 499999)
        Go <= 1'b1;
    else
        Go <= 0;

    SII9022_init SII9022_init(
        .clk(ps2pl_clk50m_0),
        .rst_n(ps2pl_resetn_0),

        .Go(Go),
        .device_id(8'h72),
        .Init_Done(),

        .i2c_sclk(SiI9022_sclk),
        .i2c_sdat(SiI9022_sdat)
    );

    endmodule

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
                pending_valid <= (class_sync < 3);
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
            2'd0: label_text = "SCISSORS";
            2'd1: label_text = "PAPER   ";
            2'd2: label_text = "ROCK    ";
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
            "E": glyph = 35'b11111_10000_10000_11110_10000_10000_11111;
            "I": glyph = 35'b01110_00100_00100_00100_00100_00100_01110;
            "K": glyph = 35'b10001_10010_10100_11000_10100_10010_10001;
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
