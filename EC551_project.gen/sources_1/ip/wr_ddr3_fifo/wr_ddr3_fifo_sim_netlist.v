// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2024.2 (win64) Build 5239630 Fri Nov 08 22:35:27 MST 2024
// Date        : Sun Nov 29 19:44:17 2026
// Host        : LACY running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/10922/OneDrive/Desktop/Workspace/EC551/Project/fpga-snn-gesture-recognition/EC551_project.gen/sources_1/ip/wr_ddr3_fifo/wr_ddr3_fifo_sim_netlist.v
// Design      : wr_ddr3_fifo
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg484-2
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "wr_ddr3_fifo,fifo_generator_v13_2_11,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "fifo_generator_v13_2_11,Vivado 2024.2" *) 
(* NotValidForBitStream *)
module wr_ddr3_fifo
   (rst,
    wr_clk,
    rd_clk,
    din,
    wr_en,
    rd_en,
    dout,
    full,
    empty,
    rd_data_count,
    wr_data_count,
    wr_rst_busy,
    rd_rst_busy);
  input rst;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 write_clk CLK" *) (* x_interface_mode = "slave write_clk" *) (* x_interface_parameter = "XIL_INTERFACENAME write_clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, INSERT_VIP 0" *) input wr_clk;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 read_clk CLK" *) (* x_interface_mode = "slave read_clk" *) (* x_interface_parameter = "XIL_INTERFACENAME read_clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, INSERT_VIP 0" *) input rd_clk;
  (* x_interface_info = "xilinx.com:interface:fifo_write:1.0 FIFO_WRITE WR_DATA" *) (* x_interface_mode = "slave FIFO_WRITE" *) input [15:0]din;
  (* x_interface_info = "xilinx.com:interface:fifo_write:1.0 FIFO_WRITE WR_EN" *) input wr_en;
  (* x_interface_info = "xilinx.com:interface:fifo_read:1.0 FIFO_READ RD_EN" *) (* x_interface_mode = "slave FIFO_READ" *) input rd_en;
  (* x_interface_info = "xilinx.com:interface:fifo_read:1.0 FIFO_READ RD_DATA" *) output [63:0]dout;
  (* x_interface_info = "xilinx.com:interface:fifo_write:1.0 FIFO_WRITE FULL" *) output full;
  (* x_interface_info = "xilinx.com:interface:fifo_read:1.0 FIFO_READ EMPTY" *) output empty;
  output [5:0]rd_data_count;
  output [7:0]wr_data_count;
  output wr_rst_busy;
  output rd_rst_busy;

  wire [15:0]din;
  wire [63:0]dout;
  wire empty;
  wire full;
  wire rd_clk;
  wire [5:0]rd_data_count;
  wire rd_en;
  wire rd_rst_busy;
  wire rst;
  wire wr_clk;
  wire [7:0]wr_data_count;
  wire wr_en;
  wire wr_rst_busy;
  wire NLW_U0_almost_empty_UNCONNECTED;
  wire NLW_U0_almost_full_UNCONNECTED;
  wire NLW_U0_axi_ar_dbiterr_UNCONNECTED;
  wire NLW_U0_axi_ar_overflow_UNCONNECTED;
  wire NLW_U0_axi_ar_prog_empty_UNCONNECTED;
  wire NLW_U0_axi_ar_prog_full_UNCONNECTED;
  wire NLW_U0_axi_ar_sbiterr_UNCONNECTED;
  wire NLW_U0_axi_ar_underflow_UNCONNECTED;
  wire NLW_U0_axi_aw_dbiterr_UNCONNECTED;
  wire NLW_U0_axi_aw_overflow_UNCONNECTED;
  wire NLW_U0_axi_aw_prog_empty_UNCONNECTED;
  wire NLW_U0_axi_aw_prog_full_UNCONNECTED;
  wire NLW_U0_axi_aw_sbiterr_UNCONNECTED;
  wire NLW_U0_axi_aw_underflow_UNCONNECTED;
  wire NLW_U0_axi_b_dbiterr_UNCONNECTED;
  wire NLW_U0_axi_b_overflow_UNCONNECTED;
  wire NLW_U0_axi_b_prog_empty_UNCONNECTED;
  wire NLW_U0_axi_b_prog_full_UNCONNECTED;
  wire NLW_U0_axi_b_sbiterr_UNCONNECTED;
  wire NLW_U0_axi_b_underflow_UNCONNECTED;
  wire NLW_U0_axi_r_dbiterr_UNCONNECTED;
  wire NLW_U0_axi_r_overflow_UNCONNECTED;
  wire NLW_U0_axi_r_prog_empty_UNCONNECTED;
  wire NLW_U0_axi_r_prog_full_UNCONNECTED;
  wire NLW_U0_axi_r_sbiterr_UNCONNECTED;
  wire NLW_U0_axi_r_underflow_UNCONNECTED;
  wire NLW_U0_axi_w_dbiterr_UNCONNECTED;
  wire NLW_U0_axi_w_overflow_UNCONNECTED;
  wire NLW_U0_axi_w_prog_empty_UNCONNECTED;
  wire NLW_U0_axi_w_prog_full_UNCONNECTED;
  wire NLW_U0_axi_w_sbiterr_UNCONNECTED;
  wire NLW_U0_axi_w_underflow_UNCONNECTED;
  wire NLW_U0_axis_dbiterr_UNCONNECTED;
  wire NLW_U0_axis_overflow_UNCONNECTED;
  wire NLW_U0_axis_prog_empty_UNCONNECTED;
  wire NLW_U0_axis_prog_full_UNCONNECTED;
  wire NLW_U0_axis_sbiterr_UNCONNECTED;
  wire NLW_U0_axis_underflow_UNCONNECTED;
  wire NLW_U0_dbiterr_UNCONNECTED;
  wire NLW_U0_m_axi_arvalid_UNCONNECTED;
  wire NLW_U0_m_axi_awvalid_UNCONNECTED;
  wire NLW_U0_m_axi_bready_UNCONNECTED;
  wire NLW_U0_m_axi_rready_UNCONNECTED;
  wire NLW_U0_m_axi_wlast_UNCONNECTED;
  wire NLW_U0_m_axi_wvalid_UNCONNECTED;
  wire NLW_U0_m_axis_tlast_UNCONNECTED;
  wire NLW_U0_m_axis_tvalid_UNCONNECTED;
  wire NLW_U0_overflow_UNCONNECTED;
  wire NLW_U0_prog_empty_UNCONNECTED;
  wire NLW_U0_prog_full_UNCONNECTED;
  wire NLW_U0_s_axi_arready_UNCONNECTED;
  wire NLW_U0_s_axi_awready_UNCONNECTED;
  wire NLW_U0_s_axi_bvalid_UNCONNECTED;
  wire NLW_U0_s_axi_rlast_UNCONNECTED;
  wire NLW_U0_s_axi_rvalid_UNCONNECTED;
  wire NLW_U0_s_axi_wready_UNCONNECTED;
  wire NLW_U0_s_axis_tready_UNCONNECTED;
  wire NLW_U0_sbiterr_UNCONNECTED;
  wire NLW_U0_underflow_UNCONNECTED;
  wire NLW_U0_valid_UNCONNECTED;
  wire NLW_U0_wr_ack_UNCONNECTED;
  wire [4:0]NLW_U0_axi_ar_data_count_UNCONNECTED;
  wire [4:0]NLW_U0_axi_ar_rd_data_count_UNCONNECTED;
  wire [4:0]NLW_U0_axi_ar_wr_data_count_UNCONNECTED;
  wire [4:0]NLW_U0_axi_aw_data_count_UNCONNECTED;
  wire [4:0]NLW_U0_axi_aw_rd_data_count_UNCONNECTED;
  wire [4:0]NLW_U0_axi_aw_wr_data_count_UNCONNECTED;
  wire [4:0]NLW_U0_axi_b_data_count_UNCONNECTED;
  wire [4:0]NLW_U0_axi_b_rd_data_count_UNCONNECTED;
  wire [4:0]NLW_U0_axi_b_wr_data_count_UNCONNECTED;
  wire [10:0]NLW_U0_axi_r_data_count_UNCONNECTED;
  wire [10:0]NLW_U0_axi_r_rd_data_count_UNCONNECTED;
  wire [10:0]NLW_U0_axi_r_wr_data_count_UNCONNECTED;
  wire [10:0]NLW_U0_axi_w_data_count_UNCONNECTED;
  wire [10:0]NLW_U0_axi_w_rd_data_count_UNCONNECTED;
  wire [10:0]NLW_U0_axi_w_wr_data_count_UNCONNECTED;
  wire [10:0]NLW_U0_axis_data_count_UNCONNECTED;
  wire [10:0]NLW_U0_axis_rd_data_count_UNCONNECTED;
  wire [10:0]NLW_U0_axis_wr_data_count_UNCONNECTED;
  wire [7:0]NLW_U0_data_count_UNCONNECTED;
  wire [31:0]NLW_U0_m_axi_araddr_UNCONNECTED;
  wire [1:0]NLW_U0_m_axi_arburst_UNCONNECTED;
  wire [3:0]NLW_U0_m_axi_arcache_UNCONNECTED;
  wire [0:0]NLW_U0_m_axi_arid_UNCONNECTED;
  wire [7:0]NLW_U0_m_axi_arlen_UNCONNECTED;
  wire [0:0]NLW_U0_m_axi_arlock_UNCONNECTED;
  wire [2:0]NLW_U0_m_axi_arprot_UNCONNECTED;
  wire [3:0]NLW_U0_m_axi_arqos_UNCONNECTED;
  wire [3:0]NLW_U0_m_axi_arregion_UNCONNECTED;
  wire [2:0]NLW_U0_m_axi_arsize_UNCONNECTED;
  wire [0:0]NLW_U0_m_axi_aruser_UNCONNECTED;
  wire [31:0]NLW_U0_m_axi_awaddr_UNCONNECTED;
  wire [1:0]NLW_U0_m_axi_awburst_UNCONNECTED;
  wire [3:0]NLW_U0_m_axi_awcache_UNCONNECTED;
  wire [0:0]NLW_U0_m_axi_awid_UNCONNECTED;
  wire [7:0]NLW_U0_m_axi_awlen_UNCONNECTED;
  wire [0:0]NLW_U0_m_axi_awlock_UNCONNECTED;
  wire [2:0]NLW_U0_m_axi_awprot_UNCONNECTED;
  wire [3:0]NLW_U0_m_axi_awqos_UNCONNECTED;
  wire [3:0]NLW_U0_m_axi_awregion_UNCONNECTED;
  wire [2:0]NLW_U0_m_axi_awsize_UNCONNECTED;
  wire [0:0]NLW_U0_m_axi_awuser_UNCONNECTED;
  wire [63:0]NLW_U0_m_axi_wdata_UNCONNECTED;
  wire [0:0]NLW_U0_m_axi_wid_UNCONNECTED;
  wire [7:0]NLW_U0_m_axi_wstrb_UNCONNECTED;
  wire [0:0]NLW_U0_m_axi_wuser_UNCONNECTED;
  wire [7:0]NLW_U0_m_axis_tdata_UNCONNECTED;
  wire [0:0]NLW_U0_m_axis_tdest_UNCONNECTED;
  wire [0:0]NLW_U0_m_axis_tid_UNCONNECTED;
  wire [0:0]NLW_U0_m_axis_tkeep_UNCONNECTED;
  wire [0:0]NLW_U0_m_axis_tstrb_UNCONNECTED;
  wire [3:0]NLW_U0_m_axis_tuser_UNCONNECTED;
  wire [0:0]NLW_U0_s_axi_bid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_bresp_UNCONNECTED;
  wire [0:0]NLW_U0_s_axi_buser_UNCONNECTED;
  wire [63:0]NLW_U0_s_axi_rdata_UNCONNECTED;
  wire [0:0]NLW_U0_s_axi_rid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_rresp_UNCONNECTED;
  wire [0:0]NLW_U0_s_axi_ruser_UNCONNECTED;

  (* C_ADD_NGC_CONSTRAINT = "0" *) 
  (* C_APPLICATION_TYPE_AXIS = "0" *) 
  (* C_APPLICATION_TYPE_RACH = "0" *) 
  (* C_APPLICATION_TYPE_RDCH = "0" *) 
  (* C_APPLICATION_TYPE_WACH = "0" *) 
  (* C_APPLICATION_TYPE_WDCH = "0" *) 
  (* C_APPLICATION_TYPE_WRCH = "0" *) 
  (* C_AXIS_TDATA_WIDTH = "8" *) 
  (* C_AXIS_TDEST_WIDTH = "1" *) 
  (* C_AXIS_TID_WIDTH = "1" *) 
  (* C_AXIS_TKEEP_WIDTH = "1" *) 
  (* C_AXIS_TSTRB_WIDTH = "1" *) 
  (* C_AXIS_TUSER_WIDTH = "4" *) 
  (* C_AXIS_TYPE = "0" *) 
  (* C_AXI_ADDR_WIDTH = "32" *) 
  (* C_AXI_ARUSER_WIDTH = "1" *) 
  (* C_AXI_AWUSER_WIDTH = "1" *) 
  (* C_AXI_BUSER_WIDTH = "1" *) 
  (* C_AXI_DATA_WIDTH = "64" *) 
  (* C_AXI_ID_WIDTH = "1" *) 
  (* C_AXI_LEN_WIDTH = "8" *) 
  (* C_AXI_LOCK_WIDTH = "1" *) 
  (* C_AXI_RUSER_WIDTH = "1" *) 
  (* C_AXI_TYPE = "1" *) 
  (* C_AXI_WUSER_WIDTH = "1" *) 
  (* C_COMMON_CLOCK = "0" *) 
  (* C_COUNT_TYPE = "0" *) 
  (* C_DATA_COUNT_WIDTH = "8" *) 
  (* C_DEFAULT_VALUE = "BlankString" *) 
  (* C_DIN_WIDTH = "16" *) 
  (* C_DIN_WIDTH_AXIS = "1" *) 
  (* C_DIN_WIDTH_RACH = "32" *) 
  (* C_DIN_WIDTH_RDCH = "64" *) 
  (* C_DIN_WIDTH_WACH = "1" *) 
  (* C_DIN_WIDTH_WDCH = "64" *) 
  (* C_DIN_WIDTH_WRCH = "2" *) 
  (* C_DOUT_RST_VAL = "0" *) 
  (* C_DOUT_WIDTH = "64" *) 
  (* C_ENABLE_RLOCS = "0" *) 
  (* C_ENABLE_RST_SYNC = "1" *) 
  (* C_EN_SAFETY_CKT = "1" *) 
  (* C_ERROR_INJECTION_TYPE = "0" *) 
  (* C_ERROR_INJECTION_TYPE_AXIS = "0" *) 
  (* C_ERROR_INJECTION_TYPE_RACH = "0" *) 
  (* C_ERROR_INJECTION_TYPE_RDCH = "0" *) 
  (* C_ERROR_INJECTION_TYPE_WACH = "0" *) 
  (* C_ERROR_INJECTION_TYPE_WDCH = "0" *) 
  (* C_ERROR_INJECTION_TYPE_WRCH = "0" *) 
  (* C_FAMILY = "zynq" *) 
  (* C_FULL_FLAGS_RST_VAL = "1" *) 
  (* C_HAS_ALMOST_EMPTY = "0" *) 
  (* C_HAS_ALMOST_FULL = "0" *) 
  (* C_HAS_AXIS_TDATA = "1" *) 
  (* C_HAS_AXIS_TDEST = "0" *) 
  (* C_HAS_AXIS_TID = "0" *) 
  (* C_HAS_AXIS_TKEEP = "0" *) 
  (* C_HAS_AXIS_TLAST = "0" *) 
  (* C_HAS_AXIS_TREADY = "1" *) 
  (* C_HAS_AXIS_TSTRB = "0" *) 
  (* C_HAS_AXIS_TUSER = "1" *) 
  (* C_HAS_AXI_ARUSER = "0" *) 
  (* C_HAS_AXI_AWUSER = "0" *) 
  (* C_HAS_AXI_BUSER = "0" *) 
  (* C_HAS_AXI_ID = "0" *) 
  (* C_HAS_AXI_RD_CHANNEL = "1" *) 
  (* C_HAS_AXI_RUSER = "0" *) 
  (* C_HAS_AXI_WR_CHANNEL = "1" *) 
  (* C_HAS_AXI_WUSER = "0" *) 
  (* C_HAS_BACKUP = "0" *) 
  (* C_HAS_DATA_COUNT = "0" *) 
  (* C_HAS_DATA_COUNTS_AXIS = "0" *) 
  (* C_HAS_DATA_COUNTS_RACH = "0" *) 
  (* C_HAS_DATA_COUNTS_RDCH = "0" *) 
  (* C_HAS_DATA_COUNTS_WACH = "0" *) 
  (* C_HAS_DATA_COUNTS_WDCH = "0" *) 
  (* C_HAS_DATA_COUNTS_WRCH = "0" *) 
  (* C_HAS_INT_CLK = "0" *) 
  (* C_HAS_MASTER_CE = "0" *) 
  (* C_HAS_MEMINIT_FILE = "0" *) 
  (* C_HAS_OVERFLOW = "0" *) 
  (* C_HAS_PROG_FLAGS_AXIS = "0" *) 
  (* C_HAS_PROG_FLAGS_RACH = "0" *) 
  (* C_HAS_PROG_FLAGS_RDCH = "0" *) 
  (* C_HAS_PROG_FLAGS_WACH = "0" *) 
  (* C_HAS_PROG_FLAGS_WDCH = "0" *) 
  (* C_HAS_PROG_FLAGS_WRCH = "0" *) 
  (* C_HAS_RD_DATA_COUNT = "1" *) 
  (* C_HAS_RD_RST = "0" *) 
  (* C_HAS_RST = "1" *) 
  (* C_HAS_SLAVE_CE = "0" *) 
  (* C_HAS_SRST = "0" *) 
  (* C_HAS_UNDERFLOW = "0" *) 
  (* C_HAS_VALID = "0" *) 
  (* C_HAS_WR_ACK = "0" *) 
  (* C_HAS_WR_DATA_COUNT = "1" *) 
  (* C_HAS_WR_RST = "0" *) 
  (* C_IMPLEMENTATION_TYPE = "2" *) 
  (* C_IMPLEMENTATION_TYPE_AXIS = "1" *) 
  (* C_IMPLEMENTATION_TYPE_RACH = "1" *) 
  (* C_IMPLEMENTATION_TYPE_RDCH = "1" *) 
  (* C_IMPLEMENTATION_TYPE_WACH = "1" *) 
  (* C_IMPLEMENTATION_TYPE_WDCH = "1" *) 
  (* C_IMPLEMENTATION_TYPE_WRCH = "1" *) 
  (* C_INIT_WR_PNTR_VAL = "0" *) 
  (* C_INTERFACE_TYPE = "0" *) 
  (* C_MEMORY_TYPE = "1" *) 
  (* C_MIF_FILE_NAME = "BlankString" *) 
  (* C_MSGON_VAL = "1" *) 
  (* C_OPTIMIZATION_MODE = "0" *) 
  (* C_OVERFLOW_LOW = "0" *) 
  (* C_POWER_SAVING_MODE = "0" *) 
  (* C_PRELOAD_LATENCY = "1" *) 
  (* C_PRELOAD_REGS = "0" *) 
  (* C_PRIM_FIFO_TYPE = "512x36" *) 
  (* C_PRIM_FIFO_TYPE_AXIS = "1kx18" *) 
  (* C_PRIM_FIFO_TYPE_RACH = "512x36" *) 
  (* C_PRIM_FIFO_TYPE_RDCH = "1kx36" *) 
  (* C_PRIM_FIFO_TYPE_WACH = "512x36" *) 
  (* C_PRIM_FIFO_TYPE_WDCH = "1kx36" *) 
  (* C_PRIM_FIFO_TYPE_WRCH = "512x36" *) 
  (* C_PROG_EMPTY_THRESH_ASSERT_VAL = "2" *) 
  (* C_PROG_EMPTY_THRESH_ASSERT_VAL_AXIS = "1022" *) 
  (* C_PROG_EMPTY_THRESH_ASSERT_VAL_RACH = "1022" *) 
  (* C_PROG_EMPTY_THRESH_ASSERT_VAL_RDCH = "1022" *) 
  (* C_PROG_EMPTY_THRESH_ASSERT_VAL_WACH = "1022" *) 
  (* C_PROG_EMPTY_THRESH_ASSERT_VAL_WDCH = "1022" *) 
  (* C_PROG_EMPTY_THRESH_ASSERT_VAL_WRCH = "1022" *) 
  (* C_PROG_EMPTY_THRESH_NEGATE_VAL = "3" *) 
  (* C_PROG_EMPTY_TYPE = "0" *) 
  (* C_PROG_EMPTY_TYPE_AXIS = "0" *) 
  (* C_PROG_EMPTY_TYPE_RACH = "0" *) 
  (* C_PROG_EMPTY_TYPE_RDCH = "0" *) 
  (* C_PROG_EMPTY_TYPE_WACH = "0" *) 
  (* C_PROG_EMPTY_TYPE_WDCH = "0" *) 
  (* C_PROG_EMPTY_TYPE_WRCH = "0" *) 
  (* C_PROG_FULL_THRESH_ASSERT_VAL = "253" *) 
  (* C_PROG_FULL_THRESH_ASSERT_VAL_AXIS = "1023" *) 
  (* C_PROG_FULL_THRESH_ASSERT_VAL_RACH = "1023" *) 
  (* C_PROG_FULL_THRESH_ASSERT_VAL_RDCH = "1023" *) 
  (* C_PROG_FULL_THRESH_ASSERT_VAL_WACH = "1023" *) 
  (* C_PROG_FULL_THRESH_ASSERT_VAL_WDCH = "1023" *) 
  (* C_PROG_FULL_THRESH_ASSERT_VAL_WRCH = "1023" *) 
  (* C_PROG_FULL_THRESH_NEGATE_VAL = "252" *) 
  (* C_PROG_FULL_TYPE = "0" *) 
  (* C_PROG_FULL_TYPE_AXIS = "0" *) 
  (* C_PROG_FULL_TYPE_RACH = "0" *) 
  (* C_PROG_FULL_TYPE_RDCH = "0" *) 
  (* C_PROG_FULL_TYPE_WACH = "0" *) 
  (* C_PROG_FULL_TYPE_WDCH = "0" *) 
  (* C_PROG_FULL_TYPE_WRCH = "0" *) 
  (* C_RACH_TYPE = "0" *) 
  (* C_RDCH_TYPE = "0" *) 
  (* C_RD_DATA_COUNT_WIDTH = "6" *) 
  (* C_RD_DEPTH = "64" *) 
  (* C_RD_FREQ = "1" *) 
  (* C_RD_PNTR_WIDTH = "6" *) 
  (* C_REG_SLICE_MODE_AXIS = "0" *) 
  (* C_REG_SLICE_MODE_RACH = "0" *) 
  (* C_REG_SLICE_MODE_RDCH = "0" *) 
  (* C_REG_SLICE_MODE_WACH = "0" *) 
  (* C_REG_SLICE_MODE_WDCH = "0" *) 
  (* C_REG_SLICE_MODE_WRCH = "0" *) 
  (* C_SELECT_XPM = "0" *) 
  (* C_SYNCHRONIZER_STAGE = "2" *) 
  (* C_UNDERFLOW_LOW = "0" *) 
  (* C_USE_COMMON_OVERFLOW = "0" *) 
  (* C_USE_COMMON_UNDERFLOW = "0" *) 
  (* C_USE_DEFAULT_SETTINGS = "0" *) 
  (* C_USE_DOUT_RST = "1" *) 
  (* C_USE_ECC = "0" *) 
  (* C_USE_ECC_AXIS = "0" *) 
  (* C_USE_ECC_RACH = "0" *) 
  (* C_USE_ECC_RDCH = "0" *) 
  (* C_USE_ECC_WACH = "0" *) 
  (* C_USE_ECC_WDCH = "0" *) 
  (* C_USE_ECC_WRCH = "0" *) 
  (* C_USE_EMBEDDED_REG = "0" *) 
  (* C_USE_FIFO16_FLAGS = "0" *) 
  (* C_USE_FWFT_DATA_COUNT = "0" *) 
  (* C_USE_PIPELINE_REG = "0" *) 
  (* C_VALID_LOW = "0" *) 
  (* C_WACH_TYPE = "0" *) 
  (* C_WDCH_TYPE = "0" *) 
  (* C_WRCH_TYPE = "0" *) 
  (* C_WR_ACK_LOW = "0" *) 
  (* C_WR_DATA_COUNT_WIDTH = "8" *) 
  (* C_WR_DEPTH = "256" *) 
  (* C_WR_DEPTH_AXIS = "1024" *) 
  (* C_WR_DEPTH_RACH = "16" *) 
  (* C_WR_DEPTH_RDCH = "1024" *) 
  (* C_WR_DEPTH_WACH = "16" *) 
  (* C_WR_DEPTH_WDCH = "1024" *) 
  (* C_WR_DEPTH_WRCH = "16" *) 
  (* C_WR_FREQ = "1" *) 
  (* C_WR_PNTR_WIDTH = "8" *) 
  (* C_WR_PNTR_WIDTH_AXIS = "10" *) 
  (* C_WR_PNTR_WIDTH_RACH = "4" *) 
  (* C_WR_PNTR_WIDTH_RDCH = "10" *) 
  (* C_WR_PNTR_WIDTH_WACH = "4" *) 
  (* C_WR_PNTR_WIDTH_WDCH = "10" *) 
  (* C_WR_PNTR_WIDTH_WRCH = "4" *) 
  (* C_WR_RESPONSE_LATENCY = "1" *) 
  (* is_du_within_envelope = "true" *) 
  wr_ddr3_fifo_fifo_generator_v13_2_11 U0
       (.almost_empty(NLW_U0_almost_empty_UNCONNECTED),
        .almost_full(NLW_U0_almost_full_UNCONNECTED),
        .axi_ar_data_count(NLW_U0_axi_ar_data_count_UNCONNECTED[4:0]),
        .axi_ar_dbiterr(NLW_U0_axi_ar_dbiterr_UNCONNECTED),
        .axi_ar_injectdbiterr(1'b0),
        .axi_ar_injectsbiterr(1'b0),
        .axi_ar_overflow(NLW_U0_axi_ar_overflow_UNCONNECTED),
        .axi_ar_prog_empty(NLW_U0_axi_ar_prog_empty_UNCONNECTED),
        .axi_ar_prog_empty_thresh({1'b0,1'b0,1'b0,1'b0}),
        .axi_ar_prog_full(NLW_U0_axi_ar_prog_full_UNCONNECTED),
        .axi_ar_prog_full_thresh({1'b0,1'b0,1'b0,1'b0}),
        .axi_ar_rd_data_count(NLW_U0_axi_ar_rd_data_count_UNCONNECTED[4:0]),
        .axi_ar_sbiterr(NLW_U0_axi_ar_sbiterr_UNCONNECTED),
        .axi_ar_underflow(NLW_U0_axi_ar_underflow_UNCONNECTED),
        .axi_ar_wr_data_count(NLW_U0_axi_ar_wr_data_count_UNCONNECTED[4:0]),
        .axi_aw_data_count(NLW_U0_axi_aw_data_count_UNCONNECTED[4:0]),
        .axi_aw_dbiterr(NLW_U0_axi_aw_dbiterr_UNCONNECTED),
        .axi_aw_injectdbiterr(1'b0),
        .axi_aw_injectsbiterr(1'b0),
        .axi_aw_overflow(NLW_U0_axi_aw_overflow_UNCONNECTED),
        .axi_aw_prog_empty(NLW_U0_axi_aw_prog_empty_UNCONNECTED),
        .axi_aw_prog_empty_thresh({1'b0,1'b0,1'b0,1'b0}),
        .axi_aw_prog_full(NLW_U0_axi_aw_prog_full_UNCONNECTED),
        .axi_aw_prog_full_thresh({1'b0,1'b0,1'b0,1'b0}),
        .axi_aw_rd_data_count(NLW_U0_axi_aw_rd_data_count_UNCONNECTED[4:0]),
        .axi_aw_sbiterr(NLW_U0_axi_aw_sbiterr_UNCONNECTED),
        .axi_aw_underflow(NLW_U0_axi_aw_underflow_UNCONNECTED),
        .axi_aw_wr_data_count(NLW_U0_axi_aw_wr_data_count_UNCONNECTED[4:0]),
        .axi_b_data_count(NLW_U0_axi_b_data_count_UNCONNECTED[4:0]),
        .axi_b_dbiterr(NLW_U0_axi_b_dbiterr_UNCONNECTED),
        .axi_b_injectdbiterr(1'b0),
        .axi_b_injectsbiterr(1'b0),
        .axi_b_overflow(NLW_U0_axi_b_overflow_UNCONNECTED),
        .axi_b_prog_empty(NLW_U0_axi_b_prog_empty_UNCONNECTED),
        .axi_b_prog_empty_thresh({1'b0,1'b0,1'b0,1'b0}),
        .axi_b_prog_full(NLW_U0_axi_b_prog_full_UNCONNECTED),
        .axi_b_prog_full_thresh({1'b0,1'b0,1'b0,1'b0}),
        .axi_b_rd_data_count(NLW_U0_axi_b_rd_data_count_UNCONNECTED[4:0]),
        .axi_b_sbiterr(NLW_U0_axi_b_sbiterr_UNCONNECTED),
        .axi_b_underflow(NLW_U0_axi_b_underflow_UNCONNECTED),
        .axi_b_wr_data_count(NLW_U0_axi_b_wr_data_count_UNCONNECTED[4:0]),
        .axi_r_data_count(NLW_U0_axi_r_data_count_UNCONNECTED[10:0]),
        .axi_r_dbiterr(NLW_U0_axi_r_dbiterr_UNCONNECTED),
        .axi_r_injectdbiterr(1'b0),
        .axi_r_injectsbiterr(1'b0),
        .axi_r_overflow(NLW_U0_axi_r_overflow_UNCONNECTED),
        .axi_r_prog_empty(NLW_U0_axi_r_prog_empty_UNCONNECTED),
        .axi_r_prog_empty_thresh({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .axi_r_prog_full(NLW_U0_axi_r_prog_full_UNCONNECTED),
        .axi_r_prog_full_thresh({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .axi_r_rd_data_count(NLW_U0_axi_r_rd_data_count_UNCONNECTED[10:0]),
        .axi_r_sbiterr(NLW_U0_axi_r_sbiterr_UNCONNECTED),
        .axi_r_underflow(NLW_U0_axi_r_underflow_UNCONNECTED),
        .axi_r_wr_data_count(NLW_U0_axi_r_wr_data_count_UNCONNECTED[10:0]),
        .axi_w_data_count(NLW_U0_axi_w_data_count_UNCONNECTED[10:0]),
        .axi_w_dbiterr(NLW_U0_axi_w_dbiterr_UNCONNECTED),
        .axi_w_injectdbiterr(1'b0),
        .axi_w_injectsbiterr(1'b0),
        .axi_w_overflow(NLW_U0_axi_w_overflow_UNCONNECTED),
        .axi_w_prog_empty(NLW_U0_axi_w_prog_empty_UNCONNECTED),
        .axi_w_prog_empty_thresh({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .axi_w_prog_full(NLW_U0_axi_w_prog_full_UNCONNECTED),
        .axi_w_prog_full_thresh({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .axi_w_rd_data_count(NLW_U0_axi_w_rd_data_count_UNCONNECTED[10:0]),
        .axi_w_sbiterr(NLW_U0_axi_w_sbiterr_UNCONNECTED),
        .axi_w_underflow(NLW_U0_axi_w_underflow_UNCONNECTED),
        .axi_w_wr_data_count(NLW_U0_axi_w_wr_data_count_UNCONNECTED[10:0]),
        .axis_data_count(NLW_U0_axis_data_count_UNCONNECTED[10:0]),
        .axis_dbiterr(NLW_U0_axis_dbiterr_UNCONNECTED),
        .axis_injectdbiterr(1'b0),
        .axis_injectsbiterr(1'b0),
        .axis_overflow(NLW_U0_axis_overflow_UNCONNECTED),
        .axis_prog_empty(NLW_U0_axis_prog_empty_UNCONNECTED),
        .axis_prog_empty_thresh({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .axis_prog_full(NLW_U0_axis_prog_full_UNCONNECTED),
        .axis_prog_full_thresh({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .axis_rd_data_count(NLW_U0_axis_rd_data_count_UNCONNECTED[10:0]),
        .axis_sbiterr(NLW_U0_axis_sbiterr_UNCONNECTED),
        .axis_underflow(NLW_U0_axis_underflow_UNCONNECTED),
        .axis_wr_data_count(NLW_U0_axis_wr_data_count_UNCONNECTED[10:0]),
        .backup(1'b0),
        .backup_marker(1'b0),
        .clk(1'b0),
        .data_count(NLW_U0_data_count_UNCONNECTED[7:0]),
        .dbiterr(NLW_U0_dbiterr_UNCONNECTED),
        .din(din),
        .dout(dout),
        .empty(empty),
        .full(full),
        .injectdbiterr(1'b0),
        .injectsbiterr(1'b0),
        .int_clk(1'b0),
        .m_aclk(1'b0),
        .m_aclk_en(1'b0),
        .m_axi_araddr(NLW_U0_m_axi_araddr_UNCONNECTED[31:0]),
        .m_axi_arburst(NLW_U0_m_axi_arburst_UNCONNECTED[1:0]),
        .m_axi_arcache(NLW_U0_m_axi_arcache_UNCONNECTED[3:0]),
        .m_axi_arid(NLW_U0_m_axi_arid_UNCONNECTED[0]),
        .m_axi_arlen(NLW_U0_m_axi_arlen_UNCONNECTED[7:0]),
        .m_axi_arlock(NLW_U0_m_axi_arlock_UNCONNECTED[0]),
        .m_axi_arprot(NLW_U0_m_axi_arprot_UNCONNECTED[2:0]),
        .m_axi_arqos(NLW_U0_m_axi_arqos_UNCONNECTED[3:0]),
        .m_axi_arready(1'b0),
        .m_axi_arregion(NLW_U0_m_axi_arregion_UNCONNECTED[3:0]),
        .m_axi_arsize(NLW_U0_m_axi_arsize_UNCONNECTED[2:0]),
        .m_axi_aruser(NLW_U0_m_axi_aruser_UNCONNECTED[0]),
        .m_axi_arvalid(NLW_U0_m_axi_arvalid_UNCONNECTED),
        .m_axi_awaddr(NLW_U0_m_axi_awaddr_UNCONNECTED[31:0]),
        .m_axi_awburst(NLW_U0_m_axi_awburst_UNCONNECTED[1:0]),
        .m_axi_awcache(NLW_U0_m_axi_awcache_UNCONNECTED[3:0]),
        .m_axi_awid(NLW_U0_m_axi_awid_UNCONNECTED[0]),
        .m_axi_awlen(NLW_U0_m_axi_awlen_UNCONNECTED[7:0]),
        .m_axi_awlock(NLW_U0_m_axi_awlock_UNCONNECTED[0]),
        .m_axi_awprot(NLW_U0_m_axi_awprot_UNCONNECTED[2:0]),
        .m_axi_awqos(NLW_U0_m_axi_awqos_UNCONNECTED[3:0]),
        .m_axi_awready(1'b0),
        .m_axi_awregion(NLW_U0_m_axi_awregion_UNCONNECTED[3:0]),
        .m_axi_awsize(NLW_U0_m_axi_awsize_UNCONNECTED[2:0]),
        .m_axi_awuser(NLW_U0_m_axi_awuser_UNCONNECTED[0]),
        .m_axi_awvalid(NLW_U0_m_axi_awvalid_UNCONNECTED),
        .m_axi_bid(1'b0),
        .m_axi_bready(NLW_U0_m_axi_bready_UNCONNECTED),
        .m_axi_bresp({1'b0,1'b0}),
        .m_axi_buser(1'b0),
        .m_axi_bvalid(1'b0),
        .m_axi_rdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .m_axi_rid(1'b0),
        .m_axi_rlast(1'b0),
        .m_axi_rready(NLW_U0_m_axi_rready_UNCONNECTED),
        .m_axi_rresp({1'b0,1'b0}),
        .m_axi_ruser(1'b0),
        .m_axi_rvalid(1'b0),
        .m_axi_wdata(NLW_U0_m_axi_wdata_UNCONNECTED[63:0]),
        .m_axi_wid(NLW_U0_m_axi_wid_UNCONNECTED[0]),
        .m_axi_wlast(NLW_U0_m_axi_wlast_UNCONNECTED),
        .m_axi_wready(1'b0),
        .m_axi_wstrb(NLW_U0_m_axi_wstrb_UNCONNECTED[7:0]),
        .m_axi_wuser(NLW_U0_m_axi_wuser_UNCONNECTED[0]),
        .m_axi_wvalid(NLW_U0_m_axi_wvalid_UNCONNECTED),
        .m_axis_tdata(NLW_U0_m_axis_tdata_UNCONNECTED[7:0]),
        .m_axis_tdest(NLW_U0_m_axis_tdest_UNCONNECTED[0]),
        .m_axis_tid(NLW_U0_m_axis_tid_UNCONNECTED[0]),
        .m_axis_tkeep(NLW_U0_m_axis_tkeep_UNCONNECTED[0]),
        .m_axis_tlast(NLW_U0_m_axis_tlast_UNCONNECTED),
        .m_axis_tready(1'b0),
        .m_axis_tstrb(NLW_U0_m_axis_tstrb_UNCONNECTED[0]),
        .m_axis_tuser(NLW_U0_m_axis_tuser_UNCONNECTED[3:0]),
        .m_axis_tvalid(NLW_U0_m_axis_tvalid_UNCONNECTED),
        .overflow(NLW_U0_overflow_UNCONNECTED),
        .prog_empty(NLW_U0_prog_empty_UNCONNECTED),
        .prog_empty_thresh({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .prog_empty_thresh_assert({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .prog_empty_thresh_negate({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .prog_full(NLW_U0_prog_full_UNCONNECTED),
        .prog_full_thresh({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .prog_full_thresh_assert({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .prog_full_thresh_negate({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .rd_clk(rd_clk),
        .rd_data_count(rd_data_count),
        .rd_en(rd_en),
        .rd_rst(1'b0),
        .rd_rst_busy(rd_rst_busy),
        .rst(rst),
        .s_aclk(1'b0),
        .s_aclk_en(1'b0),
        .s_aresetn(1'b0),
        .s_axi_araddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arburst({1'b0,1'b0}),
        .s_axi_arcache({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arid(1'b0),
        .s_axi_arlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arlock(1'b0),
        .s_axi_arprot({1'b0,1'b0,1'b0}),
        .s_axi_arqos({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arready(NLW_U0_s_axi_arready_UNCONNECTED),
        .s_axi_arregion({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_arsize({1'b0,1'b0,1'b0}),
        .s_axi_aruser(1'b0),
        .s_axi_arvalid(1'b0),
        .s_axi_awaddr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awburst({1'b0,1'b0}),
        .s_axi_awcache({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awid(1'b0),
        .s_axi_awlen({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awlock(1'b0),
        .s_axi_awprot({1'b0,1'b0,1'b0}),
        .s_axi_awqos({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awready(NLW_U0_s_axi_awready_UNCONNECTED),
        .s_axi_awregion({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_awsize({1'b0,1'b0,1'b0}),
        .s_axi_awuser(1'b0),
        .s_axi_awvalid(1'b0),
        .s_axi_bid(NLW_U0_s_axi_bid_UNCONNECTED[0]),
        .s_axi_bready(1'b0),
        .s_axi_bresp(NLW_U0_s_axi_bresp_UNCONNECTED[1:0]),
        .s_axi_buser(NLW_U0_s_axi_buser_UNCONNECTED[0]),
        .s_axi_bvalid(NLW_U0_s_axi_bvalid_UNCONNECTED),
        .s_axi_rdata(NLW_U0_s_axi_rdata_UNCONNECTED[63:0]),
        .s_axi_rid(NLW_U0_s_axi_rid_UNCONNECTED[0]),
        .s_axi_rlast(NLW_U0_s_axi_rlast_UNCONNECTED),
        .s_axi_rready(1'b0),
        .s_axi_rresp(NLW_U0_s_axi_rresp_UNCONNECTED[1:0]),
        .s_axi_ruser(NLW_U0_s_axi_ruser_UNCONNECTED[0]),
        .s_axi_rvalid(NLW_U0_s_axi_rvalid_UNCONNECTED),
        .s_axi_wdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_wid(1'b0),
        .s_axi_wlast(1'b0),
        .s_axi_wready(NLW_U0_s_axi_wready_UNCONNECTED),
        .s_axi_wstrb({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axi_wuser(1'b0),
        .s_axi_wvalid(1'b0),
        .s_axis_tdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .s_axis_tdest(1'b0),
        .s_axis_tid(1'b0),
        .s_axis_tkeep(1'b0),
        .s_axis_tlast(1'b0),
        .s_axis_tready(NLW_U0_s_axis_tready_UNCONNECTED),
        .s_axis_tstrb(1'b0),
        .s_axis_tuser({1'b0,1'b0,1'b0,1'b0}),
        .s_axis_tvalid(1'b0),
        .sbiterr(NLW_U0_sbiterr_UNCONNECTED),
        .sleep(1'b0),
        .srst(1'b0),
        .underflow(NLW_U0_underflow_UNCONNECTED),
        .valid(NLW_U0_valid_UNCONNECTED),
        .wr_ack(NLW_U0_wr_ack_UNCONNECTED),
        .wr_clk(wr_clk),
        .wr_data_count(wr_data_count),
        .wr_en(wr_en),
        .wr_rst(1'b0),
        .wr_rst_busy(wr_rst_busy));
endmodule

(* DEST_SYNC_FF = "2" *) (* INIT_SYNC_FF = "0" *) (* ORIG_REF_NAME = "xpm_cdc_gray" *) 
(* REG_OUTPUT = "1" *) (* SIM_ASSERT_CHK = "0" *) (* SIM_LOSSLESS_GRAY_CHK = "0" *) 
(* VERSION = "0" *) (* WIDTH = "8" *) (* XPM_MODULE = "TRUE" *) 
(* is_du_within_envelope = "true" *) (* keep_hierarchy = "true" *) (* xpm_cdc = "GRAY" *) 
module wr_ddr3_fifo_xpm_cdc_gray
   (src_clk,
    src_in_bin,
    dest_clk,
    dest_out_bin);
  input src_clk;
  input [7:0]src_in_bin;
  input dest_clk;
  output [7:0]dest_out_bin;

  wire [7:0]async_path;
  wire [6:0]binval;
  wire dest_clk;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "GRAY" *) wire [7:0]\dest_graysync_ff[0] ;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "GRAY" *) wire [7:0]\dest_graysync_ff[1] ;
  wire [7:0]dest_out_bin;
  wire [6:0]gray_enc;
  wire src_clk;
  wire [7:0]src_in_bin;

  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[0]),
        .Q(\dest_graysync_ff[0] [0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[1]),
        .Q(\dest_graysync_ff[0] [1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[2]),
        .Q(\dest_graysync_ff[0] [2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[3]),
        .Q(\dest_graysync_ff[0] [3]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][4] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[4]),
        .Q(\dest_graysync_ff[0] [4]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][5] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[5]),
        .Q(\dest_graysync_ff[0] [5]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][6] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[6]),
        .Q(\dest_graysync_ff[0] [6]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][7] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[7]),
        .Q(\dest_graysync_ff[0] [7]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [0]),
        .Q(\dest_graysync_ff[1] [0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [1]),
        .Q(\dest_graysync_ff[1] [1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [2]),
        .Q(\dest_graysync_ff[1] [2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [3]),
        .Q(\dest_graysync_ff[1] [3]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][4] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [4]),
        .Q(\dest_graysync_ff[1] [4]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][5] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [5]),
        .Q(\dest_graysync_ff[1] [5]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][6] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [6]),
        .Q(\dest_graysync_ff[1] [6]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][7] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [7]),
        .Q(\dest_graysync_ff[1] [7]),
        .R(1'b0));
  LUT3 #(
    .INIT(8'h96)) 
    \dest_out_bin_ff[0]_i_1 
       (.I0(\dest_graysync_ff[1] [0]),
        .I1(binval[2]),
        .I2(\dest_graysync_ff[1] [1]),
        .O(binval[0]));
  LUT2 #(
    .INIT(4'h6)) 
    \dest_out_bin_ff[1]_i_1 
       (.I0(\dest_graysync_ff[1] [1]),
        .I1(binval[2]),
        .O(binval[1]));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \dest_out_bin_ff[2]_i_1 
       (.I0(\dest_graysync_ff[1] [2]),
        .I1(\dest_graysync_ff[1] [4]),
        .I2(\dest_graysync_ff[1] [6]),
        .I3(\dest_graysync_ff[1] [7]),
        .I4(\dest_graysync_ff[1] [5]),
        .I5(\dest_graysync_ff[1] [3]),
        .O(binval[2]));
  LUT5 #(
    .INIT(32'h96696996)) 
    \dest_out_bin_ff[3]_i_1 
       (.I0(\dest_graysync_ff[1] [3]),
        .I1(\dest_graysync_ff[1] [5]),
        .I2(\dest_graysync_ff[1] [7]),
        .I3(\dest_graysync_ff[1] [6]),
        .I4(\dest_graysync_ff[1] [4]),
        .O(binval[3]));
  LUT4 #(
    .INIT(16'h6996)) 
    \dest_out_bin_ff[4]_i_1 
       (.I0(\dest_graysync_ff[1] [4]),
        .I1(\dest_graysync_ff[1] [6]),
        .I2(\dest_graysync_ff[1] [7]),
        .I3(\dest_graysync_ff[1] [5]),
        .O(binval[4]));
  LUT3 #(
    .INIT(8'h96)) 
    \dest_out_bin_ff[5]_i_1 
       (.I0(\dest_graysync_ff[1] [5]),
        .I1(\dest_graysync_ff[1] [7]),
        .I2(\dest_graysync_ff[1] [6]),
        .O(binval[5]));
  LUT2 #(
    .INIT(4'h6)) 
    \dest_out_bin_ff[6]_i_1 
       (.I0(\dest_graysync_ff[1] [6]),
        .I1(\dest_graysync_ff[1] [7]),
        .O(binval[6]));
  FDRE \dest_out_bin_ff_reg[0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[0]),
        .Q(dest_out_bin[0]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[1]),
        .Q(dest_out_bin[1]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[2]),
        .Q(dest_out_bin[2]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[3]),
        .Q(dest_out_bin[3]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[4] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[4]),
        .Q(dest_out_bin[4]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[5] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[5]),
        .Q(dest_out_bin[5]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[6] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[6]),
        .Q(dest_out_bin[6]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[7] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[1] [7]),
        .Q(dest_out_bin[7]),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[0]_i_1 
       (.I0(src_in_bin[1]),
        .I1(src_in_bin[0]),
        .O(gray_enc[0]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[1]_i_1 
       (.I0(src_in_bin[2]),
        .I1(src_in_bin[1]),
        .O(gray_enc[1]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[2]_i_1 
       (.I0(src_in_bin[3]),
        .I1(src_in_bin[2]),
        .O(gray_enc[2]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[3]_i_1 
       (.I0(src_in_bin[4]),
        .I1(src_in_bin[3]),
        .O(gray_enc[3]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[4]_i_1 
       (.I0(src_in_bin[5]),
        .I1(src_in_bin[4]),
        .O(gray_enc[4]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[5]_i_1 
       (.I0(src_in_bin[6]),
        .I1(src_in_bin[5]),
        .O(gray_enc[5]));
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[6]_i_1 
       (.I0(src_in_bin[7]),
        .I1(src_in_bin[6]),
        .O(gray_enc[6]));
  FDRE \src_gray_ff_reg[0] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[0]),
        .Q(async_path[0]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[1] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[1]),
        .Q(async_path[1]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[2] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[2]),
        .Q(async_path[2]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[3] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[3]),
        .Q(async_path[3]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[4] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[4]),
        .Q(async_path[4]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[5] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[5]),
        .Q(async_path[5]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[6] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[6]),
        .Q(async_path[6]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[7] 
       (.C(src_clk),
        .CE(1'b1),
        .D(src_in_bin[7]),
        .Q(async_path[7]),
        .R(1'b0));
endmodule

(* DEST_SYNC_FF = "2" *) (* INIT_SYNC_FF = "0" *) (* ORIG_REF_NAME = "xpm_cdc_gray" *) 
(* REG_OUTPUT = "1" *) (* SIM_ASSERT_CHK = "0" *) (* SIM_LOSSLESS_GRAY_CHK = "0" *) 
(* VERSION = "0" *) (* WIDTH = "6" *) (* XPM_MODULE = "TRUE" *) 
(* is_du_within_envelope = "true" *) (* keep_hierarchy = "true" *) (* xpm_cdc = "GRAY" *) 
module wr_ddr3_fifo_xpm_cdc_gray__parameterized1
   (src_clk,
    src_in_bin,
    dest_clk,
    dest_out_bin);
  input src_clk;
  input [5:0]src_in_bin;
  input dest_clk;
  output [5:0]dest_out_bin;

  wire [5:0]async_path;
  wire [4:0]binval;
  wire dest_clk;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "GRAY" *) wire [5:0]\dest_graysync_ff[0] ;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "GRAY" *) wire [5:0]\dest_graysync_ff[1] ;
  wire [5:0]dest_out_bin;
  wire [4:0]gray_enc;
  wire src_clk;
  wire [5:0]src_in_bin;

  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[0]),
        .Q(\dest_graysync_ff[0] [0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[1]),
        .Q(\dest_graysync_ff[0] [1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[2]),
        .Q(\dest_graysync_ff[0] [2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[3]),
        .Q(\dest_graysync_ff[0] [3]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][4] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[4]),
        .Q(\dest_graysync_ff[0] [4]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][5] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[5]),
        .Q(\dest_graysync_ff[0] [5]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [0]),
        .Q(\dest_graysync_ff[1] [0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [1]),
        .Q(\dest_graysync_ff[1] [1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [2]),
        .Q(\dest_graysync_ff[1] [2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [3]),
        .Q(\dest_graysync_ff[1] [3]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][4] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [4]),
        .Q(\dest_graysync_ff[1] [4]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][5] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [5]),
        .Q(\dest_graysync_ff[1] [5]),
        .R(1'b0));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \dest_out_bin_ff[0]_i_1 
       (.I0(\dest_graysync_ff[1] [0]),
        .I1(\dest_graysync_ff[1] [2]),
        .I2(\dest_graysync_ff[1] [4]),
        .I3(\dest_graysync_ff[1] [5]),
        .I4(\dest_graysync_ff[1] [3]),
        .I5(\dest_graysync_ff[1] [1]),
        .O(binval[0]));
  LUT5 #(
    .INIT(32'h96696996)) 
    \dest_out_bin_ff[1]_i_1 
       (.I0(\dest_graysync_ff[1] [1]),
        .I1(\dest_graysync_ff[1] [3]),
        .I2(\dest_graysync_ff[1] [5]),
        .I3(\dest_graysync_ff[1] [4]),
        .I4(\dest_graysync_ff[1] [2]),
        .O(binval[1]));
  LUT4 #(
    .INIT(16'h6996)) 
    \dest_out_bin_ff[2]_i_1 
       (.I0(\dest_graysync_ff[1] [2]),
        .I1(\dest_graysync_ff[1] [4]),
        .I2(\dest_graysync_ff[1] [5]),
        .I3(\dest_graysync_ff[1] [3]),
        .O(binval[2]));
  LUT3 #(
    .INIT(8'h96)) 
    \dest_out_bin_ff[3]_i_1 
       (.I0(\dest_graysync_ff[1] [3]),
        .I1(\dest_graysync_ff[1] [5]),
        .I2(\dest_graysync_ff[1] [4]),
        .O(binval[3]));
  LUT2 #(
    .INIT(4'h6)) 
    \dest_out_bin_ff[4]_i_1 
       (.I0(\dest_graysync_ff[1] [4]),
        .I1(\dest_graysync_ff[1] [5]),
        .O(binval[4]));
  FDRE \dest_out_bin_ff_reg[0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[0]),
        .Q(dest_out_bin[0]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[1]),
        .Q(dest_out_bin[1]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[2]),
        .Q(dest_out_bin[2]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[3]),
        .Q(dest_out_bin[3]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[4] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[4]),
        .Q(dest_out_bin[4]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[5] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[1] [5]),
        .Q(dest_out_bin[5]),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[0]_i_1 
       (.I0(src_in_bin[1]),
        .I1(src_in_bin[0]),
        .O(gray_enc[0]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[1]_i_1 
       (.I0(src_in_bin[2]),
        .I1(src_in_bin[1]),
        .O(gray_enc[1]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[2]_i_1 
       (.I0(src_in_bin[3]),
        .I1(src_in_bin[2]),
        .O(gray_enc[2]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[3]_i_1 
       (.I0(src_in_bin[4]),
        .I1(src_in_bin[3]),
        .O(gray_enc[3]));
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[4]_i_1 
       (.I0(src_in_bin[5]),
        .I1(src_in_bin[4]),
        .O(gray_enc[4]));
  FDRE \src_gray_ff_reg[0] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[0]),
        .Q(async_path[0]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[1] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[1]),
        .Q(async_path[1]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[2] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[2]),
        .Q(async_path[2]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[3] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[3]),
        .Q(async_path[3]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[4] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[4]),
        .Q(async_path[4]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[5] 
       (.C(src_clk),
        .CE(1'b1),
        .D(src_in_bin[5]),
        .Q(async_path[5]),
        .R(1'b0));
endmodule

(* DEST_SYNC_FF = "5" *) (* INIT_SYNC_FF = "0" *) (* ORIG_REF_NAME = "xpm_cdc_single" *) 
(* SIM_ASSERT_CHK = "0" *) (* SRC_INPUT_REG = "0" *) (* VERSION = "0" *) 
(* XPM_MODULE = "TRUE" *) (* is_du_within_envelope = "true" *) (* keep_hierarchy = "true" *) 
(* xpm_cdc = "SINGLE" *) 
module wr_ddr3_fifo_xpm_cdc_single
   (src_clk,
    src_in,
    dest_clk,
    dest_out);
  input src_clk;
  input src_in;
  input dest_clk;
  output dest_out;

  wire dest_clk;
  wire src_in;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "SINGLE" *) wire [4:0]syncstages_ff;

  assign dest_out = syncstages_ff[4];
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SINGLE" *) 
  FDRE \syncstages_ff_reg[0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(src_in),
        .Q(syncstages_ff[0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SINGLE" *) 
  FDRE \syncstages_ff_reg[1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[0]),
        .Q(syncstages_ff[1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SINGLE" *) 
  FDRE \syncstages_ff_reg[2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[1]),
        .Q(syncstages_ff[2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SINGLE" *) 
  FDRE \syncstages_ff_reg[3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[2]),
        .Q(syncstages_ff[3]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SINGLE" *) 
  FDRE \syncstages_ff_reg[4] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[3]),
        .Q(syncstages_ff[4]),
        .R(1'b0));
endmodule

(* DEST_SYNC_FF = "5" *) (* INIT_SYNC_FF = "0" *) (* ORIG_REF_NAME = "xpm_cdc_single" *) 
(* SIM_ASSERT_CHK = "0" *) (* SRC_INPUT_REG = "0" *) (* VERSION = "0" *) 
(* XPM_MODULE = "TRUE" *) (* is_du_within_envelope = "true" *) (* keep_hierarchy = "true" *) 
(* xpm_cdc = "SINGLE" *) 
module wr_ddr3_fifo_xpm_cdc_single__2
   (src_clk,
    src_in,
    dest_clk,
    dest_out);
  input src_clk;
  input src_in;
  input dest_clk;
  output dest_out;

  wire dest_clk;
  wire src_in;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "SINGLE" *) wire [4:0]syncstages_ff;

  assign dest_out = syncstages_ff[4];
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SINGLE" *) 
  FDRE \syncstages_ff_reg[0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(src_in),
        .Q(syncstages_ff[0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SINGLE" *) 
  FDRE \syncstages_ff_reg[1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[0]),
        .Q(syncstages_ff[1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SINGLE" *) 
  FDRE \syncstages_ff_reg[2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[1]),
        .Q(syncstages_ff[2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SINGLE" *) 
  FDRE \syncstages_ff_reg[3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[2]),
        .Q(syncstages_ff[3]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SINGLE" *) 
  FDRE \syncstages_ff_reg[4] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[3]),
        .Q(syncstages_ff[4]),
        .R(1'b0));
endmodule

(* DEF_VAL = "1'b1" *) (* DEST_SYNC_FF = "5" *) (* INIT = "1" *) 
(* INIT_SYNC_FF = "0" *) (* ORIG_REF_NAME = "xpm_cdc_sync_rst" *) (* SIM_ASSERT_CHK = "0" *) 
(* VERSION = "0" *) (* XPM_MODULE = "TRUE" *) (* is_du_within_envelope = "true" *) 
(* keep_hierarchy = "true" *) (* xpm_cdc = "SYNC_RST" *) 
module wr_ddr3_fifo_xpm_cdc_sync_rst
   (src_rst,
    dest_clk,
    dest_rst);
  input src_rst;
  input dest_clk;
  output dest_rst;

  wire dest_clk;
  wire src_rst;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "SYNC_RST" *) wire [4:0]syncstages_ff;

  assign dest_rst = syncstages_ff[4];
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SYNC_RST" *) 
  FDRE #(
    .INIT(1'b1)) 
    \syncstages_ff_reg[0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(src_rst),
        .Q(syncstages_ff[0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SYNC_RST" *) 
  FDRE #(
    .INIT(1'b1)) 
    \syncstages_ff_reg[1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[0]),
        .Q(syncstages_ff[1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SYNC_RST" *) 
  FDRE #(
    .INIT(1'b1)) 
    \syncstages_ff_reg[2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[1]),
        .Q(syncstages_ff[2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SYNC_RST" *) 
  FDRE #(
    .INIT(1'b1)) 
    \syncstages_ff_reg[3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[2]),
        .Q(syncstages_ff[3]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SYNC_RST" *) 
  FDRE #(
    .INIT(1'b1)) 
    \syncstages_ff_reg[4] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[3]),
        .Q(syncstages_ff[4]),
        .R(1'b0));
endmodule

(* DEF_VAL = "1'b1" *) (* DEST_SYNC_FF = "5" *) (* INIT = "1" *) 
(* INIT_SYNC_FF = "0" *) (* ORIG_REF_NAME = "xpm_cdc_sync_rst" *) (* SIM_ASSERT_CHK = "0" *) 
(* VERSION = "0" *) (* XPM_MODULE = "TRUE" *) (* is_du_within_envelope = "true" *) 
(* keep_hierarchy = "true" *) (* xpm_cdc = "SYNC_RST" *) 
module wr_ddr3_fifo_xpm_cdc_sync_rst__2
   (src_rst,
    dest_clk,
    dest_rst);
  input src_rst;
  input dest_clk;
  output dest_rst;

  wire dest_clk;
  wire src_rst;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "SYNC_RST" *) wire [4:0]syncstages_ff;

  assign dest_rst = syncstages_ff[4];
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SYNC_RST" *) 
  FDRE #(
    .INIT(1'b1)) 
    \syncstages_ff_reg[0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(src_rst),
        .Q(syncstages_ff[0]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SYNC_RST" *) 
  FDRE #(
    .INIT(1'b1)) 
    \syncstages_ff_reg[1] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[0]),
        .Q(syncstages_ff[1]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SYNC_RST" *) 
  FDRE #(
    .INIT(1'b1)) 
    \syncstages_ff_reg[2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[1]),
        .Q(syncstages_ff[2]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SYNC_RST" *) 
  FDRE #(
    .INIT(1'b1)) 
    \syncstages_ff_reg[3] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[2]),
        .Q(syncstages_ff[3]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SYNC_RST" *) 
  FDRE #(
    .INIT(1'b1)) 
    \syncstages_ff_reg[4] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[3]),
        .Q(syncstages_ff[4]),
        .R(1'b0));
endmodule
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2024.2"
`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
FPXllyX2NFs/RMngGqZy2bLYbZr92CdofeZrJOHklWXExpaPgHNYp2Lzm4MnflbnrfSkCmLwwKT5
zfRgEip7FKQ5Zhb73p0MAIADixBZ/ZRt4hQkJL0T9brm0waLHfanjnov2aCX6jN3LbQc3ujmDga6
Dd73k78u4xjRTDv1/P4=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
kr7VKKvChFoiyRCReag+OvU3jnmG9pN0cv+BxhNmMKLthg/ksgNZyU3L+fQ7cmIQELtlUjwjkBAP
Jjq5RsCnHbJxj+Ys1GNhriiBsxLqxWCP8onhAVvgZN2xZFOih0UWpqlU8NVP8Eww1ohvkDgxTstC
3kDmYehxIUJjqCC/mgRZmuezqugrFdubYmBoz16tUvD17iA5qqCIMS9xSIXYp2LBNekmWEwrVqzu
R4koEo4UlXl/CEw0XY3QvMoHnlXgu6N/6sc+nxZtKSwjiMVvGnZE9UVvJPAC3Hn3zKFGlK53mmGO
Tj0dWzhwX0ahSYzkyJC/HLdbGZmriL2UNvDyFw==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
CaLc9FGt3AdRHfNtGAsGFY/QEvHY1Vv4TvvgCDsdDMqiuDeLizFJDJeskBWjeKDoE2cufK8TxiBq
mySRQNJoeOKnxTiDdf+Rx6m0iR6h/YeswegYwgghpM5KVrl6mSwF3+4yEovPM7a+9ArDQ5vl+WT8
SilNGzyW0KnTwe7+szs=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
cEnudSW1X71p0Xuq6jrXOxHnBku87IA0RA3zKqmeZHZM0r+9rEm5MSzX8RecnQ994yiqeyxbIH2l
fGEzUzr0ZzryS3fkf2LnJuB39f2YARW9eVCSiaeWaraZuY1l89T+h3vgdlurS/1LIraYLS1MyOXa
6F1LAcQp3W4OO4ctc3q1FRMZGldRS1biMsKwJ8Lxj8NEOm67UfgFrJNQAxbVXEfbWRWhKtwNxcTB
JbgC8j4EHkIA46mzoHloeBAL6KieplQUBjKXSSTb66rxglbFhWLy+mirROHcocu9J4ZbvTRYZEww
4lso1lqAllVLAoKYqa3WImZuSRoTbGDngBt9Lg==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
rOyI+x4PlmKcVSFoN3oKgSYpVlmYxc194Ej04il/YmBg10xopy4zmtu5sdCP/uGSNYcNGWeAiw01
mNf98KyNgTUFXruHCA38qjhhEIvl4vfWWn3W3mFRxrIuwmnreT6qTvgMaxIkCdVBDP7Iy7O6WmCf
3Va5X5hnCHhtXgX5UYniBHiLjmupv63B8XMAYDH2n6mQ3H0DF7mtb7psBafd0Z6+IWUbmzwMtKrf
ZrRJBGAhNT0i1KrEjEh/rWjN7Z7N32zQ+Pl1kc5gYCQIX5McfdTdqSaRVXZ/HF90ymS7/8d5LDyj
Er+ORdcjnOn6oAyY4PuUUl4OYUHv5k+RglTe5Q==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2023_11", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
bJa7kPSpDipzoJoQu1APEjc8vFLqBfQZK/grZvWijD7/FgMTerFCWLUY6n8DWeGdvjXvTeyrqCHE
2rP/H57wUqPC8tIJlGm6ZYQGjZ3TgYqLrJshDE5zYMTO//q0vuSraWvZP7A7SLuW6y7tFE/nplpx
L8gbYORx6j70okGUwnamCMS9yhFr7Z2QTJne1k4GNFGvy66URk3k5cBPl5j4/1yc4xGV+aWYl6L8
q8RorRU/CltObHKrji/jdiY1WtdGrkpRyCEFc+XNPazL9xSLLu5bz6XlvKwoks+8a5KYT/VFUovM
JbM0bpAXM8Z7rGaPuXjqXtZBg5praTZLu/WNcA==

`pragma protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
PYKBDinOGc/kIVdFzXrz2wA4/QNFxLDrQfTWfR5TjYE6bm49vrZi0bawcr9HXp4OP1+XxPLB3oCP
oV5e/rYeDln531ebt8yEg27XCoSHEX4FU8oG8aBJ8fqgWayOnAMJt025WodOxuZXbhT1zPo7J3uh
6iO9Mv7RtYE2fZ1W+G8oN//FTOEJYPWlKYnt0cDeZrN3I4rHHptZHuu7l8T+df0PYea3x6U3Mvkl
ojZ+TwQtdu0NuYY5j3QNgx3+W2XYq1M773FAnEz/deW54EjE+jf1jjrBk2pl8SYxeKuutS15oPVF
eHdqXYVcJxoUY5JH8z04lITKEnZ4oq6sYS6dog==

`pragma protect key_keyowner="Atrenta", key_keyname="ATR-SG-RSA-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=384)
`pragma protect key_block
tl+2vFCWZ583gQGsVC7oopz2NCKBiJ9uOHYBGzJZheOHJMqI/ehNvo25l710eBx00tztXzM30AH6
ZhAJg+kJwE2jO0MV5fmG5dnwXmLqoGEJMBs7xwWxvYK7w/0z9M0AJKD7HnuC+IiLhNU/fIxyuE+I
+vWqp//RcfY0tMMp2I2J1yEW6GUahS1ve/4JchssZ7Xu7VthoSDWXMQWATbvsUsDzeSo2+Ruz8Kq
Dc05HqEU8NgBxDPPEKLCcdKLp4byglwj7iCAtCjsPy8P18qjgb2sycFjNgmaiNMMB51WqeD+hneG
hLOue9bqVdEojkrb3q4WbsGZKz0bAGsryxslOlYHP1b8vey3yI2ixA80wyERe8d3GRIeZiSxGykH
qWxsE6x/iyi8QRb5mXZPMApA+Fln8tYmn7+1rFCm8gF4gJWhr1PsSJqTi658symGrzT0Ghjvf2QL
SvvoaeNdy0pOsWs7jLBFndd4GiFA+9K6Y33sziLToU9EvvFokENIslod

`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="CDS_RSA_KEY_VER_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
oYiCujFRj1F3wKsGZlHR9niEtR9MLXEVAVfy+f/3xrmpW6Ye5a+fBCvm4TH+iRQefGHNdMPnzTNW
K/pEPAS9uMJjOdFiu+APT+LYrSRnEg4W0dX5buSDGM6LBWAuMseoTMjbJJoYDGLRckJgW43E30mX
ej4823nkbfwc+Ecbrup825qLyv8RTQLNHafvJA5lSapdqXwnlOIYRmcHn+sfAh5pGv9kW9aokcdh
ObR2XYxX99rYloyvz3x0pmjxD5ILW4SQMB1IUEuuyqX6eb5IQ+kZ41hjvsHIuQH29vzpCfV9Jqha
WC5yxxK1R+cleZSKD1H1gVzbTei8uFs/91Bgeg==

`pragma protect key_keyowner="Synplicity", key_keyname="SYNP15_1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
urNc+S8AFPj+GVFdqJE5V7P8O6QI6MA3nkwYb8NKbYbVufnXKg6voJIRYYeYr7EOa8mrqirozWbY
Lln9SLWnkaAy2LvL/N6WahoQdCt++4RH+xe768XvSrVUFPrIwZRixqMLurc/tPov4i5P/ukZKl18
ZPZvXRzUNlvCZnMPcF+5QCQihqPbjcZ0YyGgWgX/ipTGG3sNqmylGN7qLa4Rgqu/mB5a2xVyu5Wc
911+/X3VVFx697WVaP5V0SbOzYN8R8+8B8kdznwixMA+f4lSbBXyRysVOSzYjo8bKEMqyKMVBQn9
xDmEuV0DvVWXdO7VPvWA1LuJFwS07OxeI2GCcQ==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-PREC-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
QcP7fsLZxaDrG29e9HQeXfu2TsKsdyW7Yc1vWct6lbmDEfXkWMU1fFWSPIjPzRc9UOnfEu0bRn+B
D+8MWokqes3WF7txljBmgUPiNGZ8arUU6ENa/IY/Wv7iaB/ZKM5PtdnFAkjDIrYyKFCTz/U6Yzwi
hBGGarK/wYQOLzeeKRewiPTiNUL7tztWuMZ1t1msxD951EeKrwjrjcXIIuf/TzrOGUOlWgjHlnrl
4Q/lfMAnRLBNTSWG+5wWewCE8jK2X/gJ5AV4p3x1WP3+JglbxpP39l3pzedXqciZPbuz2XlFnRPV
KByaUaAShzJ56p8+0HjWebibqQdieGNPiPWW0Q==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 121840)
`pragma protect data_block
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
`pragma protect end_protected
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
