// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2024.2 (win64) Build 5239630 Fri Nov 08 22:35:27 MST 2024
// Date        : Sun Nov 29 19:44:17 2026
// Host        : LACY running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/10922/OneDrive/Desktop/Workspace/EC551/Project/fpga-snn-gesture-recognition/EC551_project.gen/sources_1/ip/rd_ddr3_fifo/rd_ddr3_fifo_sim_netlist.v
// Design      : rd_ddr3_fifo
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg484-2
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "rd_ddr3_fifo,fifo_generator_v13_2_11,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "fifo_generator_v13_2_11,Vivado 2024.2" *) 
(* NotValidForBitStream *)
module rd_ddr3_fifo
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
  (* x_interface_info = "xilinx.com:interface:fifo_write:1.0 FIFO_WRITE WR_DATA" *) (* x_interface_mode = "slave FIFO_WRITE" *) input [63:0]din;
  (* x_interface_info = "xilinx.com:interface:fifo_write:1.0 FIFO_WRITE WR_EN" *) input wr_en;
  (* x_interface_info = "xilinx.com:interface:fifo_read:1.0 FIFO_READ RD_EN" *) (* x_interface_mode = "slave FIFO_READ" *) input rd_en;
  (* x_interface_info = "xilinx.com:interface:fifo_read:1.0 FIFO_READ RD_DATA" *) output [15:0]dout;
  (* x_interface_info = "xilinx.com:interface:fifo_write:1.0 FIFO_WRITE FULL" *) output full;
  (* x_interface_info = "xilinx.com:interface:fifo_read:1.0 FIFO_READ EMPTY" *) output empty;
  output [7:0]rd_data_count;
  output [5:0]wr_data_count;
  output wr_rst_busy;
  output rd_rst_busy;

  wire [63:0]din;
  wire [15:0]dout;
  wire empty;
  wire full;
  wire rd_clk;
  wire [7:0]rd_data_count;
  wire rd_en;
  wire rd_rst_busy;
  wire rst;
  wire wr_clk;
  wire [5:0]wr_data_count;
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
  wire [5:0]NLW_U0_data_count_UNCONNECTED;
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
  (* C_DATA_COUNT_WIDTH = "6" *) 
  (* C_DEFAULT_VALUE = "BlankString" *) 
  (* C_DIN_WIDTH = "64" *) 
  (* C_DIN_WIDTH_AXIS = "1" *) 
  (* C_DIN_WIDTH_RACH = "32" *) 
  (* C_DIN_WIDTH_RDCH = "64" *) 
  (* C_DIN_WIDTH_WACH = "1" *) 
  (* C_DIN_WIDTH_WDCH = "64" *) 
  (* C_DIN_WIDTH_WRCH = "2" *) 
  (* C_DOUT_RST_VAL = "0" *) 
  (* C_DOUT_WIDTH = "16" *) 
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
  (* C_PRIM_FIFO_TYPE = "512x72" *) 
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
  (* C_PROG_FULL_THRESH_ASSERT_VAL = "61" *) 
  (* C_PROG_FULL_THRESH_ASSERT_VAL_AXIS = "1023" *) 
  (* C_PROG_FULL_THRESH_ASSERT_VAL_RACH = "1023" *) 
  (* C_PROG_FULL_THRESH_ASSERT_VAL_RDCH = "1023" *) 
  (* C_PROG_FULL_THRESH_ASSERT_VAL_WACH = "1023" *) 
  (* C_PROG_FULL_THRESH_ASSERT_VAL_WDCH = "1023" *) 
  (* C_PROG_FULL_THRESH_ASSERT_VAL_WRCH = "1023" *) 
  (* C_PROG_FULL_THRESH_NEGATE_VAL = "60" *) 
  (* C_PROG_FULL_TYPE = "0" *) 
  (* C_PROG_FULL_TYPE_AXIS = "0" *) 
  (* C_PROG_FULL_TYPE_RACH = "0" *) 
  (* C_PROG_FULL_TYPE_RDCH = "0" *) 
  (* C_PROG_FULL_TYPE_WACH = "0" *) 
  (* C_PROG_FULL_TYPE_WDCH = "0" *) 
  (* C_PROG_FULL_TYPE_WRCH = "0" *) 
  (* C_RACH_TYPE = "0" *) 
  (* C_RDCH_TYPE = "0" *) 
  (* C_RD_DATA_COUNT_WIDTH = "8" *) 
  (* C_RD_DEPTH = "256" *) 
  (* C_RD_FREQ = "1" *) 
  (* C_RD_PNTR_WIDTH = "8" *) 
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
  (* C_WR_DATA_COUNT_WIDTH = "6" *) 
  (* C_WR_DEPTH = "64" *) 
  (* C_WR_DEPTH_AXIS = "1024" *) 
  (* C_WR_DEPTH_RACH = "16" *) 
  (* C_WR_DEPTH_RDCH = "1024" *) 
  (* C_WR_DEPTH_WACH = "16" *) 
  (* C_WR_DEPTH_WDCH = "1024" *) 
  (* C_WR_DEPTH_WRCH = "16" *) 
  (* C_WR_FREQ = "1" *) 
  (* C_WR_PNTR_WIDTH = "6" *) 
  (* C_WR_PNTR_WIDTH_AXIS = "10" *) 
  (* C_WR_PNTR_WIDTH_RACH = "4" *) 
  (* C_WR_PNTR_WIDTH_RDCH = "10" *) 
  (* C_WR_PNTR_WIDTH_WACH = "4" *) 
  (* C_WR_PNTR_WIDTH_WDCH = "10" *) 
  (* C_WR_PNTR_WIDTH_WRCH = "4" *) 
  (* C_WR_RESPONSE_LATENCY = "1" *) 
  (* is_du_within_envelope = "true" *) 
  rd_ddr3_fifo_fifo_generator_v13_2_11 U0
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
        .data_count(NLW_U0_data_count_UNCONNECTED[5:0]),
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
        .prog_empty_thresh({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .prog_empty_thresh_assert({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .prog_empty_thresh_negate({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .prog_full(NLW_U0_prog_full_UNCONNECTED),
        .prog_full_thresh({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .prog_full_thresh_assert({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .prog_full_thresh_negate({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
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
(* VERSION = "0" *) (* WIDTH = "6" *) (* XPM_MODULE = "TRUE" *) 
(* is_du_within_envelope = "true" *) (* keep_hierarchy = "true" *) (* xpm_cdc = "GRAY" *) 
module rd_ddr3_fifo_xpm_cdc_gray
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

(* DEST_SYNC_FF = "2" *) (* INIT_SYNC_FF = "0" *) (* ORIG_REF_NAME = "xpm_cdc_gray" *) 
(* REG_OUTPUT = "1" *) (* SIM_ASSERT_CHK = "0" *) (* SIM_LOSSLESS_GRAY_CHK = "0" *) 
(* VERSION = "0" *) (* WIDTH = "8" *) (* XPM_MODULE = "TRUE" *) 
(* is_du_within_envelope = "true" *) (* keep_hierarchy = "true" *) (* xpm_cdc = "GRAY" *) 
module rd_ddr3_fifo_xpm_cdc_gray__parameterized1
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
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[0]_i_1 
       (.I0(src_in_bin[1]),
        .I1(src_in_bin[0]),
        .O(gray_enc[0]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[1]_i_1 
       (.I0(src_in_bin[2]),
        .I1(src_in_bin[1]),
        .O(gray_enc[1]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[2]_i_1 
       (.I0(src_in_bin[3]),
        .I1(src_in_bin[2]),
        .O(gray_enc[2]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[3]_i_1 
       (.I0(src_in_bin[4]),
        .I1(src_in_bin[3]),
        .O(gray_enc[3]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[4]_i_1 
       (.I0(src_in_bin[5]),
        .I1(src_in_bin[4]),
        .O(gray_enc[4]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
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

(* DEST_SYNC_FF = "5" *) (* INIT_SYNC_FF = "0" *) (* ORIG_REF_NAME = "xpm_cdc_single" *) 
(* SIM_ASSERT_CHK = "0" *) (* SRC_INPUT_REG = "0" *) (* VERSION = "0" *) 
(* XPM_MODULE = "TRUE" *) (* is_du_within_envelope = "true" *) (* keep_hierarchy = "true" *) 
(* xpm_cdc = "SINGLE" *) 
module rd_ddr3_fifo_xpm_cdc_single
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
module rd_ddr3_fifo_xpm_cdc_single__2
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
module rd_ddr3_fifo_xpm_cdc_sync_rst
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
module rd_ddr3_fifo_xpm_cdc_sync_rst__2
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 118544)
`pragma protect data_block
cBSvYE5V1JrCVCckiP2vcV6NVWur3wUYCmhfW22Dzeu5MrDFyNAG+9mxKjSEcQoisjNtGua427Ok
8/MmbrBwoeb1UbE9kEnkD36S59Cx6lK8uVXHwqk9fboxYJl1cU7rFKLD/nQitXtgVzpBGulTe/f8
/t6su8Bu9CYIXXUjncCTxAWsB6UR2Ay8gqWxF4B5ljG7Tj7sQ0SSNhKAz6nyJEir/oOHnFldk68W
AX5zwBi8no3FpUSc7RvePTbs4wLvAL6hX9E6WyJJDs2alO+QYFq1ysxrzSCH7VyzDmMHiJU4v+s6
s2p8COuhBF1pVmBgsaX0ROD9XNSKaafsPZmCggMn7TKJL9ZdPY98gTpOcoKpxIKFfRS/+UGf/tCM
nRqmsi+y3O2tvsr610LKEUSZZfEUxkNpT/Jhe8PjpqIe2bjZgYb1ZyYtTTyoGtaVsJuFuKB8yNFR
b7nAJ4bEsS1POS//1NILqSV6pz0btBrrxE5/XMh6ZmZqx8OLionVvcnKW4nYEC4YTx7SOOqOdd8o
RouES5sKKA9UMo5HGaZUHcnt4ale6SJZ3y6KZdPYZLMSx9DM4ZtyR2VBb/LK5er7ERBlfB3HY1mW
gRgM5GvQHk8u4Zp0WJQY09DdxL0hM9aN0eiSiZycVtrueVhq4f6rlHpuxVZ6T0kDANLP/XWdjbCv
QIoG/H+Xnd9jjRQDcoUnDsMWDaLv/GpxaRFLtNlAlyjjYTM+gCwQHtdfM8trvdiPfmIXnLQy9Kvs
5uzs77d8fsBP99oK2uNoka0qDUbLLQPTc4CkHsdYmV/+FSuHzIqlhmcT06P3cPe5huIcKAcjG9KU
OE5w2xo++R+e2a0gP0nU6ovc0HGBUBv3qcRVifh5rjRCPxgSfjK0phk8jq+xc+kwYbBRl3hlZERW
W4kMqPSG1dpTiXBjV/QqNqxTOQNX8L1V888ipBIgvsAZwlJTc6sob9Kbvrs8P8Gu7KO5OVGddWei
9wAhIIS1o2+OffVNjO/Hm9RcLNresqpTIOPIa+tgVr373g1cPin+EJfSvuh1t0GznvP0w3W3xZX0
2u7EJTaKHk+7N9QXSEOSPdc9sxJuE5l2rTgUcBpDD5j2YzMSDHDhry0+t9UdFawpSmvVR9vHXhnV
YjrSvfl0wq7XXb/fV9A9np03+5YRn8e5T73NgAiltcKuEIVqUT1Jow2uLATQRNA+1SazkgsCik0a
mtFDREolTb+LorhfWDEdWhJmtYfui+lrUsra11itEj4VhMwE60tZaNmWG1TWWjIFQtzBmLTMwPro
BNR9bt0xB9eC5Lvw6MYGjI/ZrlFXCMdu5HHmjSHu1OyOCh8UD41FtxUWSbEx0Z5hAONH2Fa2mNLa
9t0Qz7256Ov9cIRduM1hTB8U2G1G7QkWCjq+7RuAjGo1hEkOn0mKDCOduFonLhU0TC54/PKwCaFi
FWOZ7hw2lhNWvI0em+UcHLK6Wq+G7518kXKsaFfDy5bYY2SAqt/RIqEULfnsFTg7RKTXPx3xUiRG
bjvWsOn0H2cJ5F7Y7fZ8OUzbdv03RYa0KSdrCzM7ij9FTpZH16DMitYaEE+dQciKaFDL4FgU6LPW
PzY0BR3f3JiT53tX5hXWNmKHSv4Uzl3NBde3tuJZ6hFY4zgv7KgcK3312+7Kv+iHwYMN2fzLUsDH
Pk7smU9NNsTeYBAwlpa7EXauuf2OcyKPZ9Uox50gXQ9wLH5KOhYdq5bP8m9Teh0gGvte7A7rPEUy
aOJxvEkbjPofHFnCser9ugG9VjGn3mo+XIJqZsR2t0qENhy6R2zAftFORHR7GzdB6OnzVeljzv6A
73wIbfXKb9Ry1LMUz5J4SnVhCk6/zn8eC4/5qTO8DUfw5TRCHFbqRg3kVq1G9j6Ofgeirn/m6aIn
0QN8YeWDOqLv/QxQeAmJJQ9HzG3boI0i19ls96Vk4xB9oTuRywmWqjS+fhjw944f34kZyY2IJxyJ
mrVp3AImCdAgLYCoOkWm5ulFZ9DAATZx5GE6L0X20u1f/vUfaW6WalzWfF6e5krcuTehj1i9EeUh
v3jAkxK5JiCNVt1dUpHQj9ZgYOxM8chnaj8/JwziMVKukaZS99gLn68vlbFSNY+plIGUcYeyfGmA
b3fACwrw9HUo8WtvMrlfpoU9zCgRoj8sTGEASy9+Bj/z8RRemsnaF0P6HqLrKlJlfoYl8/ROHylx
1kL6Gl/S0wyKNpfmQ38nP1tZ2DgufjL34SVWPiUCjlXoWqn+ZYpQHbsmRLHQf+xFk8ICO6CQCN33
/dvI2dxvRRf9tagZRXRlgT942j1MZTSCKa+dk5x03y4F1qPTzUV52qI0+0evWP1KQtZsVdLGLNlc
ziuzCyD3/aWFxnFfnVg0ly+yQHXR3nwBMuBXCYG0srf7RekgWuQrXjMb444TCpPxguYd9/EQbZHS
PlCtnoYygaFkJ9+MbQJJiLin3fu/K4x685usOPWurv7wTft5RW0gKTZpM63MGD8DxUha0d+onNpF
mNcwQ5rqFJSTP7YY+DGkIR49QE4scaNgRLk2e/op2kperi0KNJuAM0ZnLx2ph1U28+QEtL3o4pvJ
YShMrg5Rth29qXWa/F2EMi66v+gHpPqOuLJYY2KaUACen16HxbsNYuBDwDxEQ0iirNmbabRye8u1
Zl7oWF6fQmFfrjNvMcqVmsPtFRn2On+nEEesLvMvdf0+pPzl49lBrUfq3C3H1nfAYeDha7vp9B1k
mjVs/sRpF06gwX6hiwM4uYAEEcP4KCelvvjhdo6DrBmZ0iggGV5/xF6H0ebYeTs7FFnRhwbRKX6n
SCuaR79yVWJLwpXeZY+VxaXVHr7jdQmVD+F6nAGs/2OMZvofiG+Qo9cAOyZyOx7MbGeCH2lEkFvP
hOK17m2ebI+xawvsnoIcXfJrLaQfqOlxfOjfV7DQA+CSIUceQ476QDlONcK0vRgODy9D3ehySOtc
d46zhpLEkSKhHKW6xLQh33KwBfCEDT3BWwwW9ojcObDJpO+S/MmQXtwEKMaMHeXxbBPI2zmnwS8J
MsLI7E/3gYYdx+B97MY4TgptsPqwl7s56KOHiV+Cqv/ZRhiefeckq5IDZfmQmp/8c9ttBONfTI1W
6y4uVjBFa1S4lcoZLwLI5R1IIc/024D9ghMzOsUdd28iPRtTdjbhQePBlVcWBowUQS5UviIytdh0
nu99XXuajNQabVmutoUXQITo1qJj9zgx4L/FC8xuJQ6YB1rc20P0zvQY3mqT1x0ey9b8aXC9TWnO
NhSf8RZihBIZ8HwjdZbcUOEiDQiuZAyHn7IVrYQY4WQaZU2+ythPlrkUhln3qUwqr6uFQZKiJVgk
Yyp16EkPgWLioXN8msspyd40gvGsR302MWs2R4vBZmxZbynoGr/kJf0S64XK1zWVDzGjhl+C1uzN
FuE76xLcjUZ4KuDIymSRWR6o1wxaU7YEhKUO2o9jL3JWvdEhO2SY0hF26afBf7ZMYkDd2rMjzLlC
uFwY7DdhAKpAy3736q7CRyknAkyi+HbkIYFaJD3Tr8FJbBI95tJg2KeRiMWxED4O4XBmQSn/XHUH
Y8LUz8bTog56wXN+FJAdbDM7+KJ4uwtdpGLQgBD9aLqhTnluY830YdSv3cjsvtMJenDOTkLoSt17
/Y/rqPUAFMRWT6Nu5o1tGP9x81rZCpivxl+Px51RPWJZUd20d5SmJ2+2AfZ/drxbKVjlfVLmbiNb
ynHWzcejaFtIYwnCP5rfrWOeEs/DhGm1xrZqQRjWqaxgwfaOct10dXEFAvh/ze5RZLOz0ah4KF+l
fMLT5HLS2SgUn8YXocwv+smHimdcWvgReyedrmzua9OK118s3bp+PYu8IUZJE9TrkS6IxdoLTtJm
k9SX9nr28/ugYkrtu4/0N6kzp3nYEia7pEVH3Vg6s5LgYMPhiVBHdEYtQwPvpDzHT4qBHt9M0axH
+3rKymrMDzgTLnfygVB2FPk4wbxDr8CG+eUP5qibQ2jBd3HAp6Sed4sTN9xWHtaVRXP5lyVbx/L6
SFxgoR2y3ZNPIOFAFk2qjUaCZUDNPGK5ZrhSqFbdT5jCvr+kKd6Xx15gz1rx8df1U7RIrwJbH8ou
mt/2o2ftNyjQBJzUR7a8vKPu5TxGbs3yKXTTKtSUwzvQLuW+gfBrkGYAJk3ka7mS4CcpLojxMiw3
fV6ewRiOHZ5Re/cX2MkBfmtw3AwtObCt0IayNlSQ8pqquV6qbymvNTnaKVtrLUeyupGwfPvaX9nr
/elGuBgIZyjgxfeiHeXWXVEIDVPEMkFrFh8Nlpog/2c4Fc7rs7T0FBsV5C+8mxMhhMqaZnEfDK3B
rfEQQzoqwyCC+RVdo61sAJ+m4oL7wVDcPDjPzBnbm8WrpXnDZYDhKy081ylfRkphPwk5DN0zJSMy
fxmn91r4ZXaWAhPK5pLAYeq3h9YqKSCma6QlssApCr9Gty9a67sH3KO4o3ql9LWabSD5IwjWkzGt
BnWa1vTjamkW+qU53p29egnUz+8AK60zw7wc+oN4sDa4LdEOuM27DsBYaSE/smXRq/JAAyFZXF8l
daZPcdtHiJfZ7ZjwETfbMBS/tnQ8b0NxhNNQyp+TKZuUNHqZqIfTQdK2PFbxRw7/++JAuWC35FeN
qpO3aqW/GbaB1tp03xDD5ljdhFNxfE2nxAQkeFEr+k7VhpfQx34mn9Ig0usyEdhYIABEX4Fi2LpW
i3OehqkqbVVAGEWTaY10wJMwJM0Mmu9eoQsOHVyRyJN1Z65dzrQX25inb+36NSgPOvfnmgd6SJMw
k8goYgHO7V6K3Mnxsxc6tKCVPjxoSLQfNGW6jT0BiLwXYeufQGSkmv8kMFCrfCcfrNI9jMLRRcUF
0qwSCrTUqfxB8vY3G3G81Mmj2l9VP0JA9uPo4D9lmJqxmSb0R0BuF5aPGZx8miR6hbhgVenszbEL
HaWaUUUpQxd7QUlOKpaJM0YcXMHBsqBXNbEPSZveOQl2pvj0Q+FkpjtfuhsM+/aKsYs/Pyfe1gFP
++RcT/nDIF2yjWVmqEfUIROXInUAWFKAJzYeYHq0UIvvzc9hRETrZx8oU2evbl2uEX3I0+YfgRIt
7jEY3IDeyHi3cYgVTQ9XLCvzaQcve5lqpzRkxU6EjjimlfBkjmXPvD0uk9l7j0u7g9PGMzkxwohY
dgf6sMMy1WrlrK2sL9FlEMNHz07nRp9CM6hd/afZdWnmBO7vbKvxGC2l7g1AJ4rDprWX4j+sGE6m
olJrFI/gqBTWtTz3GE7b0/XZwR2BhohV4q8GEVIdWjzWqr87kdT1sQShGQsgk78nzl6FC6o7MV1C
RqImkTjCA2PrtP/o5YVEXYAElZOFj1Meg1frudyVhGwjCrmGpeqADYTW4uRFlE8a6hQsRYcKuVsT
Er7fpGz5iIIsyrdc5vUbZm1sSlOarQf9Z8KFxcCtVUBWI0QS3Y4c6AzULMVS1oP56k+WM1Z6Qy7g
IhEroYm7PfJvMV94HBoRkG+ZURtJrRkKZd7w6QhNypjmLMJLlzK1uhEOkv2ZZcmPkGniI1EaZJL5
hUR/g/zhWrJjvu2Sch8PbG/xWaRrFiCJowJ+RvhqchBfNn/Ca04yuxfuTD/O4aMy0hlk+7SBqnfD
NiKxzmNVhnrhhe17zXesE5CN4reJ8A5Z33AOEQmjUQrhg2tnANLoTGilIvhL9TBQ9XQIziqH0HYM
Bmk58oz0cK5uImEdJ0L8gypCY5R5GKD5DFku+Hg1T+FCynhmEXM3EQIhCONjkyCUQVooka0HYSg0
Iv0iN4oXODRqlYCcBkLS7Udz+7bao8Ln1ZBiFxDOUIEqLAEIvIPfk21mDk3XAD+OwG7+IJw5xtwd
Ltt3rBz9dxO6PRvjqT0G8p9QuFhS5YyB3YZsJl9jVUU69rw44B693/kry+9l3A6I+ao1UBhPmzaw
Tz0f/LOGHew1GZwpv2qwI4+PRYlf00DwVm4OdAoX/xd/uD3ghNjgnAhhIld2QslOuSVI/4y7n3P7
6G01480rQ/8n3pf/KZfgtcrpNzOBfEUcXKNuHXy2Sk5xR+DM5DDf468JTC3L5zABhp0AeriLJGoz
hzOcvuGqd/nObmT3cOcmY3dV5hRArniis2uZtEN0xPt8EObq7+wFS4FtFPAIuU0iyXSty0e8JPsR
MCdIFHruzMICYOau3arPAcWnCrBSXM+UQAspxuqVvp/WqhYm3MgTTi36TMsxM75+w6g8gE+UkcyK
WS/4/6+Kkd1TLah/301O/dfMTnL6mNi51fv8c84CbEsYmcARaEoLRXxXMovRUAY7KgkbhnX/Ie3t
HJCDkW2QCeRJo1+RruwPUS1MMRgrgC4OeCc4ekNSV8JTGMdWbEKY7uEGwayowQP1kyM4ILG0x9UH
s0Rr1wvTwZxM27zKBuOPK2qPQ/xu/vCdUFgTkQ9w3GLXJHr+Ts0Qd/vvGZsyjhZVr6+AS04iFpT7
FLKk6GCn2sSIPqVcge1PX/c/Pf35FsV9HBNSMaqAuRJqg0GbmE9KuWnwQ4MEFrYR49YCjNqgNdB/
78D+xWU3CTqCEVQm0wTSt2FG+S7yaSdDoeRlTbihnHay71XeKb1NdfaiPaONiHgDfXD9tE+GRaZS
SdD3ovoZY6gIwpinF4bG7jGE5bq/jZbZH+t0KCeVjTtvhLMLv4sQKvWSMJtH0IjqQWAkdYgeRijk
OdJcn3Adg7OKlhVLtzdqMS1XkJvbAccHRMB/62hwPGdKPzebItXNyhPyiiDPlmm7vZtB/fo7Df2X
hVVbK6MOyaDK9Boef3UTniloHQ4da2hM9bOG0/vug373QPwbEoLO2PwXjXUdYmf8W6WLF62c2CXc
smjVFbQn/eCGRJVtrexmfn8CLfpZ0YtnFUmvA0QQQLEm4AzbkPy0srKqO0mqDuenTIyBlYkPHJt+
wNu6mH2upVwoIR9Av1an3ujvfZ+gbm8+Qk0mcfrKjkil0zABW7S2MYPZBuWxMrATUUx8zNxXkAqQ
mTYlGv2ttVhtPHnaj7UEuRtP2YKZz5nXFWN3Wxf7/pnQUfE0MMUdF9UDeW7WubgzKURg7ybz3Ud0
DMf9w1PPobkc/OmANjPOAgAzYl2Goa5V9D5mxw8oRkJYSEgJ6PqNvcXgEh0rVLPRzxHs7YljWj6P
4GbBH3Vpk0NMMCVOC8CXpqoMxE8fWSxKIi9TY3fmAKDAL27WBxscaMkiJeYxFSrKm+qHO07NVmDh
0J82RZWne/1CEhLm0N0W+6ox5BuMw0AB2Licqbtf6qMyqd1xXZQa7l9JqVuDBfokp4gCZns4oGi8
farFQHFaoqFkcIhw48R+i12cWaeu9nuFi1/pGKJBQ6jKj8EJEAEaHD6RoRnycBRTakh0kfAIVm7H
2bKo2B20PMZ8apYWLxe7zcEs0haOzQP8LyNghw9yW10VLQq7GuIU0lbEWLxiTDLogd2k9hE7NY8k
1y73gqrMj1QFdyCGU3+6KJshaQu3yadbD6sPNZe5QYnZem5Y5p5rc7TqQxMn0wHvaNBhVJ2k2GyW
XFHFhxI4nkjaviuJKLy034jyjYqNjJ1fJJB6c7MMMxwsBit0RyKDyZ66MrEILHkLwx7mMpFEEHzZ
dU+nNETtDPc4KA2p+1D8D0/Y/BQFz56BNyd835x4N9A5Xwrhv9PedBtab0n4CQHJpSJeN+9oDw45
wawoxfNFe/VIaWvPiiM7eF3tvTjSRYfokKNZ1AY6Ax2W9LHzM6lLnLZqhJQLkwnmh0XY3F2pAAjx
fiK4vsg+1TYxx4yxzU7+eF2doJrgiZ6GyiT+jZr/QrmWG/3LXZaNyqdBe+wMAUi6enMSYOsnuwYv
DwV/ScyMhnYExvwPHWpDasaHDdlik4aefZnqCTJKm2qVr1WzyejWSaYz1ouzbLfP7k1xjsJ09f/o
p38jl9AFoZkBdi6HEgeo36UasJYpb43X8YT3xi7HvI/crG2S8PFJtnq4RH5KaN88E2oeY5uBmCs7
RW6Fzemqw3wJAlaEmpiIz0jMU1E0vWdnMKVTwGjkbMk0+STqzvIr3CEcq8R7PjTxMFWPjpxrqNpT
l0DZ6DLaDstRKGu3tlH3dWUJGyhGH99slDEF0C10ZrgS3xzaahwv5bquADonO8w1Q3Oyaf+bAzQE
h3xJ2D3GIfJ1cpvMOrRynHnkPomZ2Wu9SK6GT4KUHuOv1VrgkimWPxx1VLidQsDMXG0qofNI8Gmk
9K3K+aajEBSL25NTfOgt3p+h5HM0pZG6szgVkGWHemevBFArabRSxmNZf2jCMmE4rrEzQd2Cckql
dxwT1Gx528H34naoZ+TOphxMKhaFEutB14iMiEh80t1K5sVGzGVEmj7IEEUG5r9mOHhR4fnUu3a4
Y0vmG6NhvIvfBBROTMiPD1f7hYYAWJUAWuluzwdZzhzqqnXwBOvBzESNbfuwaewzZxWpGAy978/C
OXHCLw+yg7Mx5gxlmoiQQ5g4UpRKe1HbE8GAqBFY4+zMh8j+Y4uWbwY51W5gkR7SCLb76mt9dljK
FhSoJFAaLgZOFFRSz1Nt07OzPOHxCvR9+57cnaHV4TRH2akKg2MtdKZFX0jkJRtJmofNnQl5LYyh
eLUEpk/a90ovdsUPPhs/PmoxFyUJ7A2Odq8n4X++/KeQJy9S8n96cY/q1xaH/HHTHNVfJqEUo4q8
sU4hjcmQMreMQxJkbip4gC9MTdC+5WAI0MNKtl8hAAw0Eub/ycFk4KGVqIXaaJvxDuHRxoBnrE4o
mfr+KSplQ7i2j7chWmEk32PNPdT8mbYbgXvizivaNVHKB/eK+iJNha1+3D/OXji8hhCpaXY4nqrS
Pxo4/9WCg2pXXIqqQL+jX4WtpzveXN/MMQEjbfEYXFq/KVAL+pfS6Dbxgr7rp4eeRO4owLbQwnmq
2NSUuVzDeotHyC5H673FdV/NVRoPKrY1p8H6TCrIklYA38dh43anJQUpVlsN4kpXXy/gjpGkEsil
0rVydpE/iellAw/lJE+ZHJGz+daMnhGSyXV3hdfLwMGQdfSG5qA8mdOGmfh0gCwtOV8M73vcw1up
K3IUh9h0oUdBKSBx6kn3nUrky6J9mCW4V+wlOqSfocavRF0sRFi/ShmVyv/54uYoSydjTItzKz1k
QcxE+V/wx+HbRSIe3lK6rMqk23CnZITfIZbMfKQl9yuR/IE8TmY20hzEMpbU+a5jZo63L3rvjdlv
04H6buhNRAUs58qreh1AgtVDaMK3xoFdBGTFvowAbpVHhU5ZcJKk+glgK3MIv8IVCw21qseruTxG
MKkDH8m1Ru+zoZXmKHthvauLV9AA2ZX4CoZa3VgXnWTeuVqiPgUTJ86Jx3frf3T+tqfTn0M+hCXS
O+FQEDEi5vFvRAd+QMT+piNIhAOKOS1cQm4tzMv9fzQ4pDXUNcnDex7OOQM8tH2fbkbU7cQiaCE2
EeAw6/QJ8SnYBPmcWqIp2AkhKX38gnfCg7e+kmXvfxhInDBaOc6Uy3h9cotsTRrRHb/oQyt2JKmp
b2GcBlrZ1Zld1tBVRpivANVmEJ9woH/956ENGyYqyDM247KyBZ992fWEr5PC7ItW6PK4hBqmrgN3
U29s5J/hozhMNi7hjzZEwv6qx0Kw7C8JYZyMp12zaWQhSvW2gCaKdTFeAW0h+sWMvGmlfFosPinD
b15zEz5KxDUKZr+5J0LSJMBsfcl6iNuswFVJo01XwZp4a74s8zHrKer1evTRS+lS88l4KlDr2Y5R
vKeXNko61OW0fthaorJ0hGkNC+qVxJ+zF7+UmlyFLuXjsdHBYhTt70td7GT37INjvPDAwahlDCJy
SGd+KSU/JP9+oXC9vJAZdbo4dNENpQrr+dDrbaDmR0ORWC2q+We3HO+PAho6yh1/PchlL6C3+eke
WIYs9oRKIXh/T01SxyE5nqew6ypqHx02F3Af7+MntVBshUMsxmB9p6IFEJ+0BKFbLbMOkVbQETi1
Zx2iU+J7QKe/OTzKecnau1cnTYH2ZuNDSJ9bKaG8ux95ElWHWYco3p53vk1SPFkh54+y+WJcZ4sp
4ueaBD7ZvuSK8ah4CjZ05BPucathwzPU14xqEBbsCfVg7j/YEtE6JWSXO/DlvRcYqKtdFd6e5HH/
+I1bFVMYZ/TkZWB9p9vD1RaPYffA+D38HH4wm6OfSYv3fr2+MnTQr/1g07H/oZHR0I254ZunNP8Y
8iW7acPXsTyf/7TOi3VRt4jFaOpSvF8S7wTXdbTQqfzxG0Hl9fgoYPkLTpkZ7Zl9RZEOG/p6i0XK
SOrJFaIkXSYXo3WB5kh1if0UN2k8qNr1umbUVgz82gzBrMcKN9b6ZqkjqHG4Zhepr0GFAejU8vdS
UWeAYMiZRx/xGtKe16NRjwasly/f/N15yAWcAYIi7mekb4tOcb31iWOXFz4Hkl8BSR8E1mnCwE/v
1A2Ege1+bfG86P7zhzZTC/FgH3MuWGMFktguJtiATz/KcXBIy5Vg+p5c3wSHFtcAIqadFibBJYKk
B8jBUCY9JVIQVW93WI306fnZxC4u4PP/pHI8lPekYp61Bf4ERsuJ9A1iTceoAJcvMUNtwtRGuTE0
zzrowlS2VLBgImRifjS+VS5HyeNgF5ONRlGgvA99PqC5gjLyOMtJ+C9K0PuvfX+MA3g2K0rF1Spd
X/pxGFG0E1k35WxivtnSW5k/cOonFCRLHmUEoPwjxfdFjn4FsitVFUwalu0ulCdgXGHrfHFIR2x1
khemNqAdrb2fHV5VoHLG2WLma7LlNRfNOVdx2C2eMLd4WylRig6xm2obgQn/3hZvUPKbdMRQNcEv
bp5otrP+w3D683Gz5/zzNTPV8CyhGtLWj5AP5mGh+oogbfsovncZGCxzNRVTarLuIWnrPB05OThz
SHnQP9GmxWjlkHOiXKFKcXL/nufdIHPjMNDQv7WY8Aky9Pk0UVvAJqSamM7k4GJRuswTJMaAkVr8
EKZKoUYwe4zduiK7bnHq9UqdC+/0fONYH68eQt0sEynrK1jNhU0jQAMyRnaYEYeQDew2smBfk9Vk
PM4LRSZBP4WH7nmHY2B6TEFI1NTq4bnFem8WZCGdJSH8/ATRJOL8omD3jAQMETKS/pEVJ+zjbXmP
fAs/hYoQqD3GKUqWbyYEvtwb2XmeinhmRwlvc4Bvi+q0TLg6DK+7XYsyfW0nlet6HNDUFV7Wy75b
/sGdHWmYKqvsziqSv3XY1GCKIo+1FhgU/hn5iA7gE1EaTlRbS51h3TtQSwYSEAWqevLezwblXneM
A6v4I4NTGy2mswiekGjvH7dTdk+s/VOmRS/OpTWt0Yp5B0WRvM0fmcnourvb78p4nGxb1ed0h2r3
ut6x6OUsvJxVDvWht9Fnt7TIXmkcid+LaL+3QxaenZrtlk1eaQj/LSDUvpfZmNlZMLtbTCJGF2nF
UTL8OqfVEXCQC8RH76Czy/ICrrPoaq1axbvjcDpgX3pMjaWPORSN0HD9N5ZUJVWLg5BdW3obuuH/
VjcWvmTlMxBHjoeQ4wjRHGTHwVELhCEfn0D9VQahprghtj6Q2CfGC4IfsTNbz9h6FNay6RQhsgs2
OpqYPtDiubcAJBjuYcEm+R4ugWy5xVBQn63NXH5Vx+PETLyHLzjBYEOmAquHnh1aLl1TdjL4I0v8
UXtUqx/NUOA5GAya6jV5s6Tbfi/vZ6dbVmwx9vZbFflxerNmmG4zTdwpaZ/+XkElBhc1WbC1WAHB
Ip3/tfujGM2F11Bsdz6Snu51IkmYOlsTCeVqmsNOO0mNBs3eyNsDgLnlx4N5dCW2cm1OYGev0RZX
IDsNd30hY6CF4RMKyM66oLMi2DNf1Ofy3tOqaR717pVRrJI3O3tiPE09gZCk2C/61Ch3OO1yJKOm
LzVeFK8HYohg7ijc1ftqVZ5cLjFiwXZRc14XNDJ0oBlQb8XEeRpxnr5C7LmcPanYgtOUUZQd78cP
T40ghRbrZXOmPNN67nYK+xozqbHxnaNZSjKrIZ3p8NjmTcBrfNK/mQhfKc0T6ftuAoBNK2bHcYEF
B3hD8u7XjpjKi4xYstOe1u+ELoRufPN4+Y5oehQpOdjbb8C6IO8k21llK+LgH2iG2X8AnhrRZTN1
qbexPGnwCVX90L72KI0ZsGp7YNBtNSY53hfKLP5tbEWH6bdFofzRPZksOC1UUOAq/TRxCfCDyZ3U
pqszg+nS75q2EMF+mk+weXSOQYrHv1kIIs9aECRXa9A6ua7RrWqJ2RHndEkRunGxBmgl5p+ClEvQ
sqORY8bv7+BIwweFrrw3USfPV0JVh3yWAuyUo1xtQid4vaDb1XcHIrzYhkuWox1j6a4VgCLyvlv6
pszOWqLKYvXiX/rzhipbzUD7ph/Yiqho60m/5BlNS7w5zqZV6gUXE5rTJubfZZsM3PgyUmgG8tUP
TjOA2jSekOcrQLF9CdahWWZyTSQuOEQr6pl5Ne5e3OSC61kpxLswHrFRi5s4tw5n/xumj/X6Nzop
8QVLp4mWSmTF95MKPyAPUgl+cFHHqNAVwGyZ5hwMBg3UeOGdi/AdNSWIT4xlq0adGP887mzcGIXD
Riewu+JuBGxPrz1upQFftR9NeIM9kuFLOtHRx+hQgdzqT5mmCsmlx7hZ9bvH8QyLKnLdqRHJJMEC
c1+D2EGR106Q8bYt4f1164QWTj6p+My9hMsCmkSimuePPQMlqeWDMaKMNB9NycOstPasckPK89jn
DnBEB2euogh9bHnAeOX+UebnefWSXrkvfr2yQaNpxhHV7O4ZWeiTfUAhWEaJYqkMJ6TljddKYLs6
hcInaaFHPg2btJ8AVnLkNarbQFyjRxhXSvukW52iusQVrSFFz1KVXsJIPwNu1De0ZYAI3/mkY2Jq
vaUeJywLJXm5cGjiicu3E8a1QSP6OHSYuVBKwCkoLLDxepyM98hyj2LK7B5DLps0nzojYozgVWmS
JUuZbAS/SvLUy/SQH/kg/Mg0XKtnKbdNAodpsSG4CrpTEVVkqRDgaTRNqDqHYsBG1S0XkiNlhPcl
ZoFDV7tYJN4MwrJ00C6eYS1jYYegxEeY3lWMFy+5WWWZiCRv9VzISZNgcJAVzoGgfI+S7ftoriuD
US4bA8NVrB6IoRz/M1Puwk29s9Ltk5lDspREoUe8r9OBt+McqDU6WJw3n89JfRB/3HOUGe7ZnNrg
e/7uURm3it1eWdvVpegJrcluQL90aHjpyhEbYcj/VFGB9x0uDgK1kLyknHVMtBFjA5rFwBiLjtcN
29E2es9ssx9UrEmQPmyC8vGj0IAnwPkhc6I+EKkr7O+ODQzk+8TrRVGADsmG9FFb1Hz2P+K4W489
oi9u/nbfV/MsXM1353a3rnfnQW1XHlSyQAEnFgyM81u5yI6eda9Ncn+ihwrthHmn0A8ZdkhIThxB
4SZc6zobWYUuq3i/1h3UPK2Rszsb5ktK5u/bi04ZP8XFQXFMWGKPniojoWmDhNa+mKXQg9FrdhqF
nV7x9hcj5GD6XeFDIlmSWctsUPTcjIpe0RQRiAqbc6kocPRUcpHvoX73bIf2xLoncl355V2GYNfP
nWVQ5QbASJRawbV1hSwRu45JXXKIIHJ42YrQYqhlz+ksOglgd0+aVwooRL6cKRa7IKOrlKt4X3oG
OAUKEQ4WIL+szpR2QOmAhQ7Lh2EAtAqXc4MPZ5ydQm60bxCCz5EYkZTuefFlSvrfIjwztMg6c27h
AyyCxAlEOk6UP+4yLwysMRpP20K3/oHFLaSVxV0MmQRAIh7Cq73MFvO6eSf9tfba0bYgqE0v4f6f
HSRzG0IvXJnebHKgUBVg5SphhkcI47w6zMdZPeZyZa8mRB/CK0uLrkakY4+OtLDeUX1J2ElD6Hvt
5mYt4a+2c6oDPyH+NkU4cSFJOsvaKpyJwSU8dQvrZ0y11tZNHQeEmgQJpqQT9VlTKpkXdNh1F2xR
SMtzlS66B0mjG9dco18DcKcBJ27RkPJuLQDQkS8IqqXmFdNT3XO3K/sUfYJxg8bekIoLVle49iRA
Fbt+5pZXwfN4pARvk3SD76+/ahrBukbJv2biJnwnXXE946Z2BRSloy7Woy9Yed+8gFDG8YmyNbiA
G9F7UoPEXKYMVUMXU9ZA74Gft7CHbjhQSFGICP9PKEqFOE8BOMiTOjNXB/gv2Hpgquy2GKJDNgg0
coyn6jOmDx36ftZ72XzqfMfhCeMigCULmrI41imnkXL04Z0NXfdrhK8sJ70XPQxTD4NaUSqiJXNo
DyakzQPCh1JYyR65V0iWsu/RB4r13NkyCijmX/t/Mwa8qQiLfVhv5bOrZuq2wlUJ6vzz4rCegFcc
VKy+Gcoe78d/pjo/P76onBMqiox9of+s7ilQgGW/UK9xS2YftLn/5G3uArUDX0Q9GCb9UrhMzJEk
RwxkTfjMHSGwseAg3AcQq0pdfy+bDgQarxJECAIOAd1KiOO79v2OLTAd7/IUokhO7OY/1OPtRJ6v
c6HUO0T9ZvdcXekmllUtwniY7p/7wEKzqd0RFXVGtmr7aYlFFoRnBcmIq8R4spFd4oyagqifRcTb
4oiGXS8HbkeboCTgmedQKRKcz0NbKc8bhmrVSLT0+vIMHuyLxX1Dc7cqLcxZcDWS6JyvydQXs9l9
XEy5k/DIScKB7WMNeFshgBm8XpeY7/7w1EAdV/RU4KFpo2v3YDRQKLmY/UR4goTpc2fRQDTp1K3a
0ActqEDaWdlDyBXRhYre/7gW+GFuaVIFygcysM1OiWLlTz1XqU1Hu0wMKlyS65AsqOmhTQyLgD3a
jfIEAi3LE5YG6SXpJ9tqwjOputT/NstAU6IDM5SHl8ouK7f3zJzRbST7EvCvJ9q4SX0yTa3GG+oI
ykFgGBpjhkUKxaZMMk37MFuxpAQYLNBbjO3+ErN1xKNTgeE4QYeDWBEWE4Bx0jW9yhsaH87T+mcN
SRMAgsv8IUgP4sd2uzXcZZpakjWJX0F1VAYy9cpT47+5mCE+FeoikDIqzo8xWlBiLtRP5dEFmtG/
c95sqB20AY7l5bK0xqi3FXRZ3MmuPdnLf22Xz1lY3lhJgejBzOJ2PBxW0GqZj//5/gLEKk6Q3efl
XiRHlVbpiHgFXVxh0rSQEUaz2K86ILPyA6q81G2Hb6c9QZsEX+RRhgQAUWBMJZtm/kCcLqxfO/Ko
+aiBiPLNRjBF+DMUjF2vK7PyOAPcb1oPV6XD0BqPKudf1Up9pt5pdsOfWSEnaPEUL/n61ZabYU2h
8l6USaHMuZRM6LrLL3Vdeh+XAyjYVdgmFq5ErZkTpkGugIlRJUteNY4PxhEQ90pAATBMhv3rQ9we
4GhYxvo6P2/V69TkEpK7SG+htqLUfRSqD0xJzC7Lze2JWrRN5lbVBe9k6yzm/WwUau5BBmV6P2AO
b9N0tAxH8w5vuU8Y1kCS4MEJ+EY65nJEP6pxprIXXHDtlSI1bZWpy33Dd2hdw3fgCddrwp5xC575
X1yAntAhRLm6aSE9eyXfx2xX2ZvmV+79jTpEsC3E9WHxwOL4SHU/A48KwpsO1dc/bHVhEQbP+9hf
8Q/IZEhZFe51AiUP1Kmy3UOMK0kFkFH6iarVcj7K1yAnIFLCjrtcUqQol8elVtWBXSAIk1cc9GAo
I9g6vn3v4RG4kL9B/PRHujg2jz2TRY6k8zowEsSygT7N2nU+8sfLVyQ2lZUkonr3qYbsyvcfd3/U
136gUShnbG3/+ufftOTgAZwpVYBRA4TeD9GpAde9WB1ivXed1aucl8G/PuYfh+yglqntahBbvRQ+
5HlbsfOdYMx1y24xVKFzbtOw2tGEtYafKAravz0NHUlbU6dSHz0wwfZxHPbyhSN/NU7BrDhNywcw
uvHDtgRbBT9qIqdWfD/uaciJu1c+cQY3nJoOIyG0IMuouGzFuVu6KGg9L+NpPMnrg/VzOBty2Zfr
xFQuZIyX/gMVNf7uvkXixw1RyfbklAK1JcQKT5tel0GDtWdkeIGVOOI1k3ZzEu/BhsF3470hmXfr
59F0LOguGd71rs6fs+WUinjAtVFGgfcQqzP2NXoSnOAPge1BfuRPMnNHQJWrwNCJeP+tKwk+4Ltv
kdnjpRpWnvXxMaVor3mVOpA6oh1nhAe7KiY9KFu/sLmYGifQKMWpXNj56Y2EdKumBhYMinGere2L
0H+kvnKc/XvNhvUG86fuNwgBIXr1gWsSx056XrA33GQxKA5JMBggvMw5Ech2aq7edQD2NhghOwFX
Gvep1OJSbsBveXuGFfv1Jv3fjXDCVCTX+LJhCKB88jDw5Gq8oReqAofyRB0Q4ohCVFht6yn4KtOz
J49A7MXOAcE/ZinjmH0+HV/hkhrDZV5MVsF10Br4ARCbSVQUClXsOeQmpRflv3Fx0/6cpdDGZ/JO
0CXDEsC2XebbprQhCcv+IiJTT8v5/xhSsTX3JuhWb8YquU0OhZUiSBZ1wYnPvhiPJ9IZR46eDGgl
uBFZaygyAF9zGvOkKJSk7hpaMUm3Xz9OG0cR2sLk1AcmmZE7Zg9x3vKClU5d36x0Lx/XXQJBTfWD
X0SvlI+Ddv87LAdSlcMSEZB6RDBU8Hg5ajrn/O8SpLmyf2WRD2lIfAXBZRyTvm8TFE9naW8NFhJD
1w7EcwNc8v7TlTlj1Hoc0ikwch01ec9/8f3qa+FY9me/HLzPkQIw7HCTJ5X7QVnRsQJ8D/nK71Do
2qMUKXTWg2estKEYc40ZbaSQiy+esWObHDOMT4n7OZ9cXSxx3cTj+RKz9gtuEka4ZFXp95wygRP9
Ob46PBrQYIKFc0uOIqziPz4+QjePuv+pRwb9RgI0Hw/BgrgdeYoWhIJtdyjc6bbkj2WXMhvZIhR3
S9XHB45Gcf4jdiKZFcwIImM+2sriS+CHKybqjMO9KuwpvyEsJa+fQmiNP7QvoGxNSkH+jmfL/pe1
pcrTX/lT/gghrBCDFze2yVe9dcThQVXNx1spRgy3p3nhYDAlCfHiMSvGSDYuGbEsrrCQ2Cj2PH8i
a+iI1CCm3mUpnPa7+NNwDi770DPLEiS4uKTjxzt8qQZh8SkkZhbUEJgl/Yq/cSbWPQkDIT3XPnLv
7RZwC0qFd7479KVsF3gpWsvHdKNJP7WigBaxHPXWoETBFIw5B0Iog3eDCHXfdfUPzJ31vPv6iJRc
nTtBNYexAlJRSzAb1FbaEZ32mVSevhebKyKmO/RqUJ00lnzSbqpVa7SBjW897PkwRwoTY8b//OuI
CGUrjxGd3bKvV7W6b4F2zF96kPZG6G5fhuLk8ctbFQ/ghluFKTcJe9fTvb0OwEzCw0rUN1UK2hA8
ys077ChiXzSeMqPM46kWgT0RkotnjZZT3N0AAQG4zsuwVcbakWdhNJjNF0PGIPS5FvT1jQZ7IpzP
yxDklR9y3AUsyU3Er+cxlNbSJ/ElDf7dQbI+ySqjepeHNYEBuxeeum7Q/jOuokuluUX9fNgqwujx
bGSqiPr5KgAmf9Yyko8vVFkDDspt2HKjFmDqX5zoMxVc51atXjjOhVcSHcYrL+MVLWw2yicyGA6c
pXSwvWFzX6rUG8P8Ig4MjhLjYAUpoux3yCN4gZm0TQv6Wn4Dnh5IWdlpIqVrqxruc8HXird91DJX
TI+VhBfivJTOyVmQe55hYX8CJOBA1gHF9YGSFG5I5NJucf+eo7m1cXpTvUJhWTCmrLY7ofyzjgTx
jlNXivKsP9MskAc+oVlAkxri3mfU6j0lQGTlXj5cWIwk2AFsbxcnBPmu6CPybjWHJPJ5ybSeHIhs
o6w+N1xx7F36EYj62OieTPY4JNWGJMMiJY3EAMLYu6UdJ8/HZhlaCLU0P+lyO9D5NxW4quSrVEq4
y0fWL4fO8BnVqXcw7jv8uXz4RDxEmOXQIHX6ruZkNl12pwW46ssdHvRUyjacy24hfmHiw5lAYUWP
DmB1Nw99M4pavYWdiTHDX++7mZ37qyGfBKzqhmyvYKW7xFKTCuoiA9sIPU6+vVPpQ5mkkhR5Cd6c
9pdiUdnZCCXeuSmKb3gS/kIJDBk+48C5tHW9MgOOg/vCq/ciVwBi+Ah6nrD/NrJh66nkXwk/vPMO
NsCvMKXyXmAkLw91rbLtXOX6K7A+pQoDmR0uSCiLr8d6JtcPA0ToD1/4G3IEzHr072QyvyDNFhIq
WrDKCFCXjyenC3e4NI5111Sdr9dl+mmTkF+o3DjxsP/FgR6TdSVv1yxRoAvW3DLIp9JgVnd4XEt8
NhbQbKrsBVfr34k0R2AsZE22lVWVX+nOEXNeSBry+Q4PMBwJ2JNqU5DGW7irMvCAZBwZX5czBcHp
cSV1FXJ9m9iQjvAaghtrkZvSIBjgkNr8PWLs6fdbKep6HHuraMUkLD4R1/tCi1iCXpjogLEALtYi
fUZbf5c5Ye9+3Sk+z6Jp9akDtnoy4sIaLiOHl7BWGniLaxMOSIAoaa/i/88Mb2g0ny/Y1W7cbiLe
fIyBKwUsOY8lc6GWfMC+UQkYtFIeRYEkVxEOqGVFTRVzijo2tTfXU8f+3aj5tqCGFC5/TTsx8zmn
eN4f0iww4H30nfbSayDxKNg7baonlOztYGuAusCNGHZJl5t1Y8d/PhT9plBPqV9TqZzVz4VBPXSb
t55OzZqrbM5x9R9HAsWYklSsqjBqTEROV15/e1RjUJA1Edgn9UEAHKCLsQRtPUGPsBphM83A5YdA
O+Q9AIIdDLGTUGOj/0bwSvXjcqCFnJcpGtt1gcTBcIPeD//Jk1zviHB+TNx6tqn5wbzqVv2eU9Yc
n8389t6BMN0lL75PN1b9FbAMxB4Y2bBARl/EXFUbL/HQNkqbI7FNMLyOcz6xhcG2ccpRuCNnSncY
2UG2Cuw6ieTg/zD3V+FHMh/G3kExASrtXdLfeq4H1zpp/5n6UO0hUZUg/+5NtaWikDrqbXWJ1Bb/
7OJmau8pU0zJTxj8WSbOfm0liE2OT5Vm0UT7oaMmzzaoR42CtReBcGNPxUh2+lCEXoh42GA5D4Gi
r/2cQChuerkJWXn2vKKz0hK3k58ZBoaOPMNHLhrfYElMRR97Qyasl/q0t1aY+b8I92ZxbWz+nF5R
G/IGcMUa9xaAY1sXjo6D9p8ICaRU9LW9bje3EXjzLvb1CM1cWVNcYEiPzSkAvs4k01vQpQx9+ePK
E+rGFTG2ZPiqWGxbMDWwB4HGUQiQ5KfoEcQCouEi/YPlQxyNls/zuYh880i9Wg5zFJJ6IYLEBtpk
iBoP+53KY2FWdWzkmADKrUTOioVfLfoWYZIv110YuwS8FJhGt9p13yrSY0GCR5i3cJIHrdOqTHZl
wktMcj1C9AOJgo3psKZW94iMzBvAsbof94xdtMg5HhQ83eWGapgu2Bhuw20ePcPR8Fy8z07kdz+1
jd6Iilr84+GPjSyrk2bsiC7+2Qak4oVmA9pFPAoI2SxlXiHurGw/S/HI0uq88pz9H2uxl0vsYqYX
GAXnV91zggyb7sYSafZBesReAI7Jmfs0BBwAlv+wrBXOWmnCdq6uADeMZCsLxp+yuuJPfOaK+Mvp
eSjj7c1AMViBD1pigy0fvC3sDPPr20ThnjrDRX4lYtzCsGB+31O461hJFPzHKnwFV50qCkj48gUS
c1gFy3JzI72DpgV3PIbQq/JgmhuSvf5n9NgfJcWPvYGfxntNGvRnefzUSpuLzpzCABR7Be5UnAn+
8am3n6iZ5qu/XXDupOj4iWawZzbTAilRBCSA/K9qqsyrYLgvvfQxVNZqG0WeA12vQOQdBdWQ9yCq
10GobfO1KxR8u66PSazMj4xwWvksU81IIFVRgdbBtjhPkL5xt9i6Dvi9v5aRSHrnYcHvCCQswPWk
0QGn3aTyOmYelTbncjt2DV5eB5oDkR5u7ogsCYK4EJ5LyARmmwGtyI10NKtTWV14EU7viU4NkrWC
iEddCBuVUznKjExBeutcS+UXIERFWvF21NTK1r3BM6BYxJcI11cOa4dM640pkIIl0zr3xCubXYMC
HZ36GKGiAFAlodD98Zc8lKekcBSrngSBQmAz0UHBcO//KYcYgxS7MSZ6cgMX39hMrkb0VTmYafpo
m4UgSXG2PU5YPFkuOg/jxF4civye/glCIXv2gkXpiefXqTlNRz+icWkm5TAK/nHs2237XKJjNyT/
sjslKs52HL8hctmLUYdDRc4LnhGUKojAe74/cjB6Ylbm0ZTOT/xO8V2ejyzYfUgMHtqC+L/I1xRu
VyUtTygZMo9QPzx+pUJW5Zia/MUhQQcoo51fdyxjDq7PE2fvD8ugZmyPlHomS9YLKlJvS0bZWNsc
ar6wIGIQtG5YZRqSkQmPI7ZiRP6hRVo+s8SunrO10+h2Wh8L0YnKg70OPVj7rVQU0gCF4B1BkAF7
Gf7ROKGQSHbToy5jVBK/2KGBOboGfHprtnCWdY4YqSlm3kSQvE7Yb6zc6jDExgdxp/U7Wlz+cIhs
f8e5Mmd8GhjqJRjXzPOdY7s0OxrXptvuVh8IwQHaZl4sDF4PdmmsV6yNAD3V1rMnXXDXSxdvwTrA
434yMoK6ZBncTY4Iov7+aNKbCEnb7+KtEW6hGt2vvP7101VRlJyUb570DDjtd5SK8Sxcs8iA9knR
Dz0VWgUno1hzwW5Rbnqra+YI7vEdanfuE7b9Tlo02rWu1WF/puv0tYYzlNX4YSrFob4r+5mTk0FQ
G2oz7zB0NT4uHu3ouMTYUvrwWKx8wW696R+QIca+RrU0aNSsXfF8W08RuBHwM9Rxqg9ygI4dchoJ
fqlq0e5ciq0MD7cFiusoZSoVrOXdDQg5pAY65F6rhu3Sltzzh5+tI73UKp+zS+65tBfm3E9TJId/
LQ192ftMMNAPzghhSvTfBEAskYzjkWpcAwfyZHa4xnNus/MErA8LQniWdW/wyv0dQekHXXXYsyGw
uokTBM8DTsVzyBjVT5W9ghsMJjAVXjOTqAmZgBrUhFe/egS+2iBwfPCwoz4uAMMN+YDfjEZprM0D
RMdwE0oULC5Rjs3s3zISf1PDM33DCqgWUBMZLyfqBi/j3ygl+WBY5l6A638ZOyR1XDHVe65geKSl
DxArD5oim4UD5rbwu9ipZ+YpNqWKYb7raGDt48ruH5Xo0LhyzZHzeJp7tJp7ycEJCG4vyIjpe1j/
7R0vJ7aTVWu/3CKcINLuaRO7vTT3+SNFlRZHmpqV+xWWtEbtF1RqlSEb7R44O4oF6MiRuRu/iE0B
lvvZnH/m65KIBeI8FYTnwlBZDWZZKgWt43CCA/lN4Nb2jJx/kjmrf8vRZfBT2MmuKLMH6QTgm0w6
uCFsQUakEHD5bC4kidHlg6Lq1dxNHgyivULYFYPJOUtk6EwIZGd1ddbLoBG03AySEnl8gloJnfDM
05zUqFqXV+zmQdLMJ1FrD7sZM0UVC8dt1GFvbjWFP+7ySwwhUkEPOQ7xNoAcNTqFbZoSE89fI6N8
pNaUzG91Q9yROSznorWbdE5VeJBgwx4GikYkqqThC9b5Uee/ezHFKC6Fnuyo0ka2/COfRS4+LOr4
5889aaAJbtaik+4AgoOVizi06nPEl0ZabbiJz1Jon4d+crrK7aoDQc8OU44CqU1osjcZz4ASADaR
sj9MAQrJ7z+q03voMz0ZZL0xSk4oUzRJjD6cevPWOszChQhzWgMKNQ4GEyW5p7kdJpNOffNRPOn9
Wro2GxkEjWuLjqqOKzs21KryIwAIlU4ubb5Bl/v8f/bExTG6jSVxhNY72mMwhRrZteK4Eivj7UX1
tYU8Ifcdwl4a7ZaL2ihh8x63nkzqqMfmeOzOIZmc5qBY2mWc+nciBmUgVO33R16qA1Hx/Q69tger
M/DiNWowfWvh0J3+5oa86eFjKALGni+uRMpeDItfYED1rCeEvJQZ6AigryHD7TiZ58mV8SsjZeaE
0cYeC2QajoW1kWTEf+F5IdIK0T6ztlL7ttvWqmq+L2xIbNSoo2r0N9rqPwcfyXoQEbUzHkitqR87
e7zQmEYeupxtEBTPTCldFx0G2BBSvhwyY7vKNBtOLKRp9YJ+f8KQ0mR3Gg1FIYM2eR0g6SGjlcou
848CdDF9MsNgd9ja5OcPGd9TZ/VtYQG7PfIK/F7lo+ZqTW17GLjvb4MMi/kOC1h32PB/1cwqyeXd
amEUrosO9yMXldeNME7N0Df/ustWUKnI/IfOb7AZTeYJGqXrvNC8kqwymQK4r9hWksL3juVzuv9g
zsatapY82WhGAHf/3D9IpCOUVLEPH3LJzQk1LrKMwGr4HzYNykYE73eTzQOW7lTUiVeXJPTRXOJ+
fuVhYFH/JjR+DFBSZJNSM/85iFzkzQBQywqh6hosCV3f8hQzwiqsFXWKGDauNejUdKx/SL3JqVTP
X8WP25I2yx/aAKaY9l48RUrDAvPv+M9RpSOV5PCvxM5IopPxmahljMZb4+cv/DmELg5Eso4T1Y4I
w7QQwtfBr428yeUNDS+Ty3yBKjn5ShLV+3RBDI+DSVS+Xhk//ZiRYRKvwmt4W3ZRe6p996jt1fID
WTCDU3bJwqHNq9PsUqVfNJK5v2qBF4Lu2m5o1lCwfvtCg5GP0Tny988CPuL5J0Hcx5Vxpst6NATC
1FXswnzFybH85GEmcenXyaH8VvQeGi+qhUIy2Bct5F5ByYFWVKvttarb29iwA1e6EVhWx7Ysk+Nm
JI8hc1HxyYsPbvWB45/lGOaKQ0Es2tRS6fXkhyCYVEJJCW9rbMAHod2l/qPCJo1GbCwGEVeh8fXc
6B+yk9A+Ml6dLiFmsGygW5LBcaidL2hG62n/mVk7aeeMVdj9OBGcmyz+GN9MsJzXPL455+tX/5/2
JaQjks9tywNpkBKRNtFdMrDQ00vH8ccbMqGgvVgriSpS5+uEN7O1ebMMjrAMJlAn4cavoqvCrxp/
9xAzLSBhrhvdqtsQumO3iPXpA8HXafGjPcTKIlZzRxm8jEWaeJCKj20TtavQFtelEDKfTghcrPbO
729HlZcEbi0mDpcFhrg9Xg23EEjiPw8IutXx3auikv304Q3SbhTudt4uOkh4/YfQU5OThokC9I51
403O6YkWHcgIUC7vUiOUmPgmwGXAYtiDkel+wpBr+N3+on4R9cqTjtQQhfDCdq4L7UkBs1tO/YWG
6+o+sCPIhG29lPVEGDype53r+C8+JqqO8FXu7PvjBmGDAQD8zHyHN0y9eqbQ70R+zh9Vn2VbD8CS
xsms3C6LEQDtTNJzCNfyvn8QJm0VjrKwOEDtQR7GYa5CGN05dO94pSAFuEbHnqpibrMqHTQZ3AFx
Alpxya1S/3CkVpbnUcKQLJzCMV8zUsm7SZloMTn51hvZmAOz9ZeR+WyajK8VU3/tvy0TmgpyoYLK
vXDGjtbmkfZsDBiz9pM1dFj1NOhYjh0OqmWMN9q35mi1h+wdP4ZHQDL+qM4XbCo/jGce1dnaL+lQ
7mcwtnBnankG3VP4/iy0RBzsBqcX5yvq5YDvEE9XFAvS0Shge+W+YmXQt/Dw0DTUKJUrmt2OMdBY
C2H/8sJyCmhWaalOJ7nw8o8+5D+ZGRVX5gS334oiJZkV9zR/xfOrb6f4uHPAFGvYtP1+mLInVcQN
Bj5Pbthq0xnMna5ouLfail7bZHXz8Hm70XeZ7j+RSzt3CwsCEOC2kDzl8xTU3BFQJe+4E71l2v3g
j+ghahRPFOAKKYITSypIflGpjjIYnhmi1JB3zA5Il1vNZSRgFn5afDY747ZujFvH50cxbuFPS0XA
2Pe9ZZOQDdaQ1qs3zypx2bGhu/ETxCfogvNzmRUW3HYSEjYeR4RcOxWi9gxBR/if1D8cSVY80LtM
vu38TSvaLozhbM7zu2Wsjbch1PgQwnZsoeF7A4Wred0C3oeGOQWKl1d3V/A/PptvDILnvsN6nKN1
Qqs4minmlU/LlhAx5DF3u2XjHgZG45zK5DruZjnB9JeOnWWebcLSLJvKvTs2lQ8SECRCkZnODyPh
ZtJZ7uHPoqF62BL/Uw97O6tHRVP+w49hYczIHhGfAI5NHLLPp3iJuhybAxPOYcqM6PHrVDqveW73
sCQJGAeG7j2p5hLzoEx122/BBV841F2qPyO12ufWkZMFdOF2qb1lkJTJ7PNly04LjEwXwZHL/Hfp
3BdBIDdk7fLXhG3rWgSxlGTv389fZQrhlTGw36uSoL4SfYeGcRvipaOE7BhB/itdgysSxGZ56oyc
RkeuZSMjAFKZbm5uEJgv2A1f9OqD3lkMELRDUKXArHMw/S8cGxiMBIxv8fGsFaPdZaqT9EilZzdC
ylXFYGb078d/3OgGrnEZhoN9HkfJS0qkXUu4xKhsP5W5I+MMn/lEXy6EVnzwnTARoOaY9YtRRyCu
5FHHTdNMc+lToINY7EXfcY/HPbFj8XJp83E151MIesWjlw1O31FjOGcJfU/Sdc8hNFuUuSgTX+YQ
ue/OWBNFtoSJssgjc8iaWia/a/l0/m57er10pAEiqh9e7nKm+Pmk98bk7WiYIx/UDCsM0jRzRG6m
HFY2QykAKNMWpyhiN5MGGLeOpDeDvsrH3yIzZeqkI/AS8qZH50pehA78ekkz+KKBnWG0gucghxxz
8xKP39uLuxeH0BW5bbzgAo7Ro939FTlGICbw2LcNM5iuNc5Myq5Smqa8PH3ajFB9VPRelpyjw0+/
TAA1SjTTv3ZzGZfT6HapIX0IDZTq/sd9Oe9nkyr/mgCC74BoE+cyX2UsezETY0hgzqWKWybxE5AE
LVvAxRq5EdQStjAkC/qak5Ola+Gyqh2cqy9Td5vJ2JaoNmlPMlkFk0yCZLplFMMFbmUeFDVGO8WW
mv4nVQc93aK0JEYfeG/jRZC45UP8GraDN0ZdpV651S63SBxGBvvVZFvG3TJZksSMpX+hekvvueYW
rNpauMyCnnqQWr2zLqaJCCYxIMtgYm+71R+v4Qie1KTjGJfpDRFw+g6i9m8jZP3Wy7ZkibjfuPAx
aitlzRN1ghooFAwAhJ2cmWIXdf7EcXgqy53HmmWYh66CN+MPZps9SYuI38udjtsQFPXG4cnnd5Og
hSQGciEoJmaFfVSzBo88/sOoNUErt/N802OGdHZ7dWb1jEb1BG8NKw32PzbcXMtJRs5BNEI58Yav
mEDPy35GGDqjJ8uGc5U5uiK9n3iPJASuAMx2Y0QVBULJ9WXIz00umBdRRhiC7s9T/joOnYCVyHkJ
wImCrMyG7Q0h8EPkPcScgUaGveLctQdNmLJwDEwUH4Fz0NBZ8Yf5B41DwAIOAQ/+2uJEsUiua4o9
UcEO/347W/j6Lt4h1CVEQujFgHNbgh5I42skWMujSUNEAi6KLjDNrMoqt9UW0/pssWBYohHCAgkV
pm2Y9KuwwR+R+uR2pbf23rZGfvHFkFTCN5tRYd0UGLSwontKo1p0BIhVi7G3UpPkUgS3z4MUybGH
qlyXywtK4Mb1iHcpWuKYW3JYiWt0plevSmV7OR1EVt9CqOXRzjgafyDR2Iqm55Ui3G4+HrzvnNN8
ilrLc1wWBXhAzrr5Lm68H5xU+AE4iC+c68fFp++/ddm/IDLuzRiQZSlCYQAEgUC0yHX80XrSaJSA
m2fLhueoc/K3QnJX0HxdqYmBgdTvcYORA4K8WZVh9p6xPhUNcMhytz0DptD4Oww6SDVq5TwC6PHA
wYW7kK1xO7Dz9LdvdfYJOKRYhlbavCkqj0wmhCWX1r/dMo8E+KCCLs0xU9PzKE9J9UivZoX9xzwq
0tBcETyv+InsPD8q1cnu1qEB+uUY2AuSfKhFCSm3Oq9yZ1rQ0UoBvd6AQbmKM0SKzD+8u3sj3vEw
PrbWRnpC0EYDw5r1KI6LnIzV9bAPHppjm8dBsw3ElPYTXiCA8LrwrGcDpucECNAxUAhd9LKAXJye
1ZwUCcZ8g3L9PBsqn9GmkBsZHJZbvpboOV3XBZOw7B6tJWMDlbVKBNiD/9Nsv28KwwbqDTn8Uv8R
VQUFexg2dFgCmtLyvy2+whvvyrAAe5WqjpLF5wHni7nJ7VgB2q7mePz2izNFdQzBnfd1ElWK+omZ
xT9BxAwRWzVcUhg8NsJCFyRME9WYa+HWR1WLlkApyV73WWH9RmAumSLtfnx/s0i87Wzr62znwywj
vTR4FgZ1RqOURICr835AoBhnrKyct3T/rzRraqypgnNSurGsiTP/V66ZWaG/iFqkNQyphefRCTUw
vlNuvVxI907S36WzgDANjxRNW4VzLdoLBtmpLA9Va9vB8aOZ0jkxm5dY/f2hK67xHGkyqUJ3xZ1s
Xet9TPEG/c8mY2okth2NnWNnpjPjszvSWQ88fGi1pCJIh4Pukqth+I2b5RVSspDM1osB3pC4KZbm
loGzBTNu1ir+9uQlKp16aSGkWVw2DIHi9HKPxHvMMJkEuN++MvBf78SSVx17q43uwDQlJ+CwMDLu
Y3bCccVPW/iuPN/lUrapFpTFXbZbVBHaFFsNcn+kwWJaFF+Yx/SSQ1Qh02S1Y9a7kmhVSbYwicK2
p9lLm9SzHLLWsfUFVX/LAdh/8qHqXcwy6QtQ5RqNaNwVJD/fUOhRG3+UxbL1QjNE+eCgDRmNcg4z
NqX4hk17b/6dMHZfEk5sdACMX5f8IP3DXzrFh4y/db0u7LTqFhSOlLFOdiSMQfDOv9+NFK0qC2YW
4B1imxppATvNlreOwVMSgGWtJ9E0KlsY/4YQfjLK/yhgXZE5Gw7kd8EubAnZj9ScNPc+5l5+snQc
PYcspW9bce45MTsCg1BnN9NpFq1YxncDIGNZS1nYiIvEDTbaZ/y7xyGmfBTK/Ke0f4enP30+/Y5n
H1IAkMqj1cLSpOyWbhvzIahDt2N9N6O8esoOXMBGMiYakgT+62+Hp+vuciqbwpRsndUcu8EcybDQ
JP08r2cKg4CgEBSSniXqDQnDnv2RFG75moyWRRVz2zQojASkZ9ZZ3H3srkiQDFK7ZROr6VDqf+hY
+U//h+KK9PSQiwBZYvXx56fwZ0qxCWqfCvvR+1E3Oz7NG3nZEn/8qBmuW1hHEWsljp+CxYH0NgYt
ejKvdfX1Kk1IfJ3JXUclrjUQUxiy4z2Kx0vFFst/nZj0RuUMkV7WXrW5fmldfhP3R44a1LcI6c8j
w+FbOC87ZepxCY0QdzPzs4VOG8xol3j9JciSDKVn7CIxV7srs2XpxgzpVXD+jujDVrr8II7E37j/
kQr0KImLKaQnyT+PDLgM2UQNzYmknv/ahdhNzUMceVamiMT6RJCg7tN3E5Jkr5KaZZspg1+C6TeI
5jJipFJV2k/0vK5gF1CXVZGf3Ryy0YbacaiX5i23w6YCM12viSjyteuNedGBtRiP2aMC+4AghvUB
YmtbT1uolehpqS4csR76KWugHD9/sIoa7iRJIK7LjIrYfE/dan5IqjWiNHIBq3+zQo9Dc5NCzjxQ
oyusBi8h+HdTDXo4fWvUeV/pTKLdOveN+nKck0sDn5JEvljE55507UGqJz+uGSBG/eKxMTbCQWJl
esX7yiGJt2hT8W4GKJL/qXrk3wN/OOohfxhAVEPKJGFlRPUu5nWS1ZhZAL+l7AOprvyu8hqufa6F
oraGoEinGFfZWjUql0/g38vk9HcabGR7jH0toFPyI0xsZT/Ex0Qxmnts2q1dfLU1lga9CIfAhiW1
JBtcLwvAARag8IuJvEX2++CV+IhLRLYmlPAQArQrIMbQxjg+E+Gl1MOrTwhzozfeJpKgS0inV3o/
Q/b8nnGkdWPG4XSfC8RF0W1ZEq1TufjMjZMvjfKcG7xnUAJoBbg/068kkv6srCp2MEDkMCR49RZm
kkQai2+JvysLSSrFVbWSzQpI8RC4DZ4fDhr89sZsB7Hige01OwxCdw9iU9me8qYYjZQvMq2C8Nog
gcehJ2Xebtuo6qHuemsnWmMFcy3fnN512cldsK6YbThblsWOMD0pASZSNYNo5G0pFRS5BIb9atVi
KD+owHtXxxDzIex/gcq9vm2K5glFs/q/1v8mwKsNdw3EmjVlEUpjy8l/PWzhVdpEWt2IDpe1eSyg
P+/D6wsao58IH+KhSAcZ/lFS69iIkQu6BMY6ytXYcYkMTxAtcTR0SQHJQ8+gQlu858QO/yzWMTV5
DN4rbuPT8NSVY1/PZLAoNU3d69oaV02cj+swHgnSev1C8t22GQuMDDj4oFbyedDnYx2fkm29cPYE
x/IiZczcys56HKiqoXcTyHCChDhCltt5OFNcFqe85GDSqCg3XilYnEKjg69HF8lsVLWAhDIeM8KN
oT4YOgqb6cK7xOu0hkNAC76ht2epPHTfLuXeHNxXGwDy4U0S5xtHEJfjEfMYgw/iOzhWy6jIr01k
F72Pk7VHjL9033iVRBChcLj8G5SsYUhKdRnl+0qOjLWfU9/qIidzLWditgdgaBGniCoWRi5Wjjlm
hN/rjMj95tiE1Ci5weZ+IcbtenaVl34D5HwlQNvC6xQlZ30GAOjuqqqOIZ2uiMiDK12Vs+HkRN8K
hrTPsbmoxtB2XN/5/iKYHXal6T/XfjiYf33Awal2R0NJLYWVRci8UM6idt0S0Ohli04tikHZ1naZ
bDbHgAa+kBMgmv3zaHocExiCraQIFtWiZby2zC72YeBCQ0ZF6qGyjAH0A8Aughqm1PXk7B4v1b3W
epOhXKMsMGDaNZg0f8ILKWHLY8u8HmZdqvkaR9DwrWPPo6ALgna7s8iBdDKGKUykL0Su+YmQOKgr
R2SvpgcfeWaLNoD5YS5FWDLDeOVJ4g6sGTmhIWp/Ff9DS0K3kVxsLpHhdwwyvPJs3zUEplQ2kr8X
1aTU6nQ5lQN+C1jcrzK+/sV2IvO9ZEvjmFhJ8+ewBWlb8S9jxx9H//ZgdAdC/0Su6peQDKaH/Lcx
FEn0zmVljCxKlJS+gPTRC8NW4rJ34HGhWBaz8KS59RbFjnTnUnsJS5KF/ufV7Lg5SIcVFIFeFzBS
8bfcAdvYTJEiJ9KtcAJCtXUg3tNi8QFyLVdIHMs3HmzbOi0Q/tkJf4Lvi5y2AlnJAe8VYgxRP/BD
vw/Br6qtmXlLnYW0lrhlHf9AHwDPHoGt5RnigTQz6juJd/rnXWHHP9NPolT/Or/mkrBojIWlm5Bn
Xz7VqQIXGcf+QPNCLJ2Yx8fjPaZlzDtoRVsLsMlE3JDiccJ/Z51vgiQ+A0+ibWQhY/gxcdkCCedl
WerAigFtneEaVYrIXjePNnmEsrnAqzvI5canTS/b217HxINJPMBISuGRRdutYWynMOVhujadO4cQ
U3+F9E8aCMiH6BneX04TossfVVsohCiA9e64tkafQgAUoq3rd0Qzqk7EGCj8P0CwM5+8KpPpY3bc
4zu8z/M0csoNHSESzpPGoCARQL59cww7LW7BUVse4KusbOJCloXiuOzs5226upYRtE61GBZyAQjr
qFkiAtLuX3M3CIKIE3HoxlFAzxh7e4gDsgwDuKern4AJmK7qvRp/sPYM5iQ4RRP3vLPFIPH7hef4
Qc+EaoE80/vAXI9rIQK4RCH05rsK5QI4EjrlQefcTeiBxU6EFTsmE3xERPnACXshB/w5I/UFQUjQ
CkI39cQ87cFTrd48O3ciiq4pw5xIrrxmcQJRWqlygTj6Nhvya5cH6SRNIrbatnH98AdxiAfMMae8
57msdveYp/OOSPF5U4h2snkLbAE9TUsPGGbZWnWJWqjKP/sxhucT7RrsUHkBYjHdV9e7N7kZjV2n
LqYx9VVQnVmWbJX5Trzi8TY9+h7lCmby+SSiDZUMTKcvVn8ZaZyokQ6CyAhNbDdpa9Tcj7M3qwWO
JhmJUvgcE5L5P5uo7ljAhLT2jd51FTwACM/zfME1Db9n4KzEhGboKKIPxd5xTLqAXHguQVxlcxhT
frl8wXQyYQZaImZ/dAOcYwqx/vsXwtWs1VAKaNEf4xi2yf+HGuucuMbI4HWTwDuoXO/AR0ZnbaZF
9YdtiKoUkVyzQzy06+zFEJYXYERjM7SBeqqfNgnxrWObb7pkcEm1PqgSCj1FIK1z/OOwv7G1RVPv
+VDKL3fiqh4moBpDzkxUeE0QklTvJyazqvkmchUu9UZXo75cvSByreKnv4GsVtnq7RtzD0/CK6aW
+iXnEhaFOgefF7Wt83C3nklC1VNQW4YLOdFR2ICgwoCmO7pNHet2NE/dY4lvb+vdtuOfGJ2Ax9w6
mFBUwjLyO3sXeQPwEflSSthyaIGq4HtrC2HUHsADwhnflMwsZcAZQNKTIOCoM3fvz4eM4IxZy90m
giDJ5zwW1jQQOgHO/qrsx9VqdMsibpd+Ylvc7TR62WqZq0JIIhZMDLJGQmTEyfb2zTCaHzsLOCaf
XNgPs//kN0Q1xaGQoYOCMRXJTkCA6Mg1qKyyvDvwBZYp50AhdFtS2Xb8M4GpaQPu72jjj14BhFTk
zFSlvKORgfST6dWKJnj9wJKNM0+9SzGwjj+DXYzdgnE55M1EIvzGNOFRGM6MpQs2pceSYZ4Wjy9w
jmBErWGCs5KMElkDmePDbRBS6Wkv5GI/4dNiCgddzL2j2ylL64ufoZA9TwjDBC2MuafwJdR1AFoo
Yjq9UD2JSB3ApEqsTkIN/aXUVuBofUmqknQFWK0vQ9+yQJLz0PAvw9capnVqAHCB8L+Li88YjMJG
xmtSv1zCm/e5jTGpgtf6AMJJCtLGIXcgMzB8jBhVbRZw+XAZj29KZ/qOXMFozih+OIpdLWdTi8qt
K26HIM7eWd/O/eI6nVvfm/q5xki5ZI0wCldvpWiYh5mdEwWUyOLLVsgoRk/Dgmq7r2ULZSRcXaD6
kmFEHia0e9TxYZ5d/8UrqJCRgAhk+PfD0xUYf4C/5tEjOt1JuSW1kbvpq1kJh0ThxcrBsM55JXu6
Xw7Wc9u37yfr9rlhBwXtny5Fu5Khz4aWtaqZAdYVl14m11NBFXIusOzIjfttBwUXpvc1/24tQ8ED
O/2eWd7ZBo8T+uMLY+82HCE7/WS4sCFpfrl5dxHOoADRUcsYSP6PUehyzD3BLSiW2nNIG7DLOFgk
w0MwE4lZhojEIg/oFDL1wxzEe5+xkXqne9KyxpWB4VmHqIfwsrjPHP7pMA1RABc78QkffVBVu7bI
v2hsCVKzwEfhCSGVuyFt3y4BgezYIE4YUcFFKocG6j+2Bfbg3MKYExOTp+IwvaDAp6aoCK65otDP
4x6UHdjeLtgj3GE9Ak/TZvu+svy51ApSIZpOgWXcjUchyTNl4Y3UVKas1QvX3CzVDOR3j+VZKzXf
ZpZJB1Y8B7eMPr83yhgl/wF/WFt73mFZVpjVnBCE7bGs5rtteySTR29RLfX7MrQj+yp06bt9pEe3
ekUDTLnLeBaZrD9zHh+p0ucKTw8n4QGeoMA16vK5VgFN2qTvs06TzwsN95p6UF1DsTHfs5L+c1gF
jdSvm1yKzD38MjAa9unlew90bKvP/VuBlm8+yzWhQDfGz5peFb+Ygjtt+SZmEbA1TyJRMTSMz7c1
af4ZnGYUkZ2MhkkKjdu6hgUBfI3EowX+vxJCXr5O1ZIlvnLUxHJBA4ndtoJ8O/BPEtWiAimEyKsO
U0PABW0nSS2GSe3adpGfkdJ0dhlA8MBeb/OFDwjyD8sBOylr8Y9I8OhkmSWd867xHskH19t26HL3
c03bQGCCFdtxbv9n8FOCBqtAyaorJylyh/RTFJyOXbIrhImsndAy7uNEzDpOJ/YFdw2c36cZgkh2
n3d94iqdYd/w3/MRJ/wGhYPPgsiPVrZplKspun6HrW+LBLxxBhK06fXWjFf1uGpZyNsCTzLan+Af
b6aah3iDBanASgh1nomas4QteDSAz8cNXIRiGzz7oIEdV4rp+Eao6lZ8fLdai7/UkSbjirWNnO/e
CciSNsLkUd/xFsKTrR0J9ZKPS5s19sfm2FlxZ3cAt6IBggPLXyVgMbW6fkmkNVN7sGQBnZNlYM1l
TmJOFNxPzety+GkzoL4z4qulcO+Loz0gJD8pnghMBsl/yKGSr3yfwGDXkMhWWE2mIpwyVr3iMudR
REbP0NUPhBUQIAIs4vbgOpY+6cRFT3yqNV86T2OMC6t1gixj/DGkeM4wf/8iKgC57uJMCXp5TNva
Te1gCz5aQHeYoS8W5O3+N1SiooUeLVjvINwPpuMD+qhXczL90yCrSE3v0ODYNElEbz7OtgLJLIjO
dvjEcl1+tTz/gwH1k/wMlWIoVNxDQk4w2Z6yrHGdQJf+xbS6G2lPDjLqb3ynMfb3Pq2CslVIoQnu
jJfuurB9mFt0yRJHAij8tXKmni8A5RCKCpHU1rlBHvvDf+ApPqZdet9tBsoDinP20Vo1l54+Po0O
ytMZelQpQbA7vE9jLXYVjRPQDp5Y6eq2bbiLRW3uBmo8ErJ2kCoCwIm7owMbB5PckNIrf1Ldug4J
DQZDujdNjq/6ho4w5SyGqe10/FAvvCnIXkc9LmWojbXB0lzVD5x+RLuU/PxfxtyFlxHMzPSatAyC
NUR3Z+ISe3xDagJsWy4USMWcktcwwaR0hL2zxq9D/NX7Qs4ttX5MtyGBK8fa4zif/7OTYaWgCmiA
J2wzbg50cAMXXgoLUpE3FLf9xc9J+7jiE+hlXtBuUVjJgjqM/gIx8oMTriwYtOx2fA/Au4M9+2o2
Yef0tUqxEa8ORoc/IMWPRGUV2ZaZ4cMDhm18xfKrnckhGrV5bx6Dvi/Ur1VwRaHWp1x0O6qikc0a
3oDx3ojQXGjcvPHCJVzzuz/sZdIe7zSZtYMnOxA0tH3MlftZzICgOfxsi6CgAbFXcUQsviYjzzUF
/E1xdATGBJBVU1ErY359zL08AiiDKM0tcRWTne6B+E8qps4Lejc/e8zniTndIgeU9dEcguy75KgE
lAU/23bkCJcSB2b2PeawvC9URRUFvYyej6VUAfw52B7YrrYGfCkgyDCzK36Mx0WHp2mA51KGGgsI
WBQcOErRkZTqAWmP0whvtNrC8gfvAfWaPvZpl1XC5/+oUuHvfrlTpSglkeOHBvYnYo9JR0+4IGTY
w4GzyavUo9GwF7IBX1qHN7A474PPomHTkDLZbXiRx+OqpKJxVLiuDRebV4y3monbCHmfG8IpTjFH
9hKdHL9imwVRQnGEeS+svduSlTpd6VkyH7hzeQ+bsfxL+9iIpg9G+O++g9KkS1cRYGxavhOLqouF
zw1vEpAzQ5DSSZTpbTfuRb/R0gdlFgjCfv9Lp5Jn72r/qQ/vjAIwtiEU+RZO+Omt/C8g0kth+5w7
UVbQoNE9j35xlB+FRvdvLutM4x98gu41/0CEcYLXKQazNCrc8OFC/dKYBko4UP01btoohr3ZAXXZ
LjSUY94DcUxXg6e2GsgDBHSP/TsHTDZDOo5MdtmPb4ppIsuelkorMfvQenq7JLoPfiQnswB7wC9F
dT751khPYQpNxWnUotgVlS2K51GCx44n9HhqMzhgsZmxC5qDU2PIIv4kaZV8NirqIb/awh2qTmzY
CafXD5Ms6TWz/2s+RZW3UXfy0ryeD9sdGdxsjyzdO69dITvRGWuP2ivjG1fZVsLVS/zF0/nWkFLt
YHIGODSDciizxMn/JzCEi9BxE5l1BeSbGD8bO3/yXPnaZsdf0MZPumGnqHR1Suxh7hF/ZgyhYvKx
tOftchpAeEtsHaAw/9xczNxLB6aYUBNSsVMrPbwAlriaPJ8muisUCOnAfVLp//m0pSLtxrHadVwi
O6fbcbE0pkstbPXDOh9akiA7gybcuh550BeKLYGlBTMLufQkzk0aSSOZGLFa65TDiAbQADvSM4gv
Ww3hzn2XG07IVYUogTC9fhwrkTY0Uj4UOwpJkZzu/vOBuOR0wve+AU4Ga2MX/+v8Qngs3ixOW73T
s3faZ+wH8FRENCg8tKk5SFS32p7PhpO610P3BsDowQKlyvfuPbRy6XAnje1TdTchzSJYE4r0LEMJ
npavyBKixzf3OaOuhhRUP9Gi6IRhBTQz6HAgdVGyisR6avwK7pcOsZsmbpgFBjJA1LOsrvoXRndX
oCja5synpLKhu3fUNpkanvaMJldpgVXpd9SHhvBbgc6gVLtWqO8W044QA9PTn5eJMUIEkym+X+lX
FOEsx5yLjnTyIikZFZZaL9orCUdUgt9V6936ncag4yvHQAdzIWiLBgAj31qHIi4/CXrgsYZ9MW/E
FdQoqdZpmC3CmoMZ3GEJBSqdUm6t0b6XqQnkaAgqNC+k51n0VkwzTyHubRp0tZtHJzsuXO6MldcK
2QlVNUFvtIQr4kFnaPz9sQyzAnNa+BvcjCxHTx2+D2fJgjkoRZh9G4Eji/bpwRFTv/clwpBcnyxx
7lEYrtcCMmkwzLBjTc6P6FlK6X4CPU7ZP6Vu7wRApAIGsOVRm/bT4g++WVPz9vpbkCht5ByMoOfj
/R/hJA9yQ6UrYGpbvvLUP0sti7KrCqYShnCrVeSmM0/3FXtGDaVScwdj6lP8lLIWPI5zQt+58dvj
FVrcZEtYq/SQ7YTj6Q8XEHmkBKtGTqX4SFiY8RLexgajlDaz9KQe+rebgjayrV6WmxQ6+H5uxpM3
LuPEB8t0aLHXra0a+gcOPRwlLQzHBo5VidTTG7oP5CErIG3fznuO/3cv+rGoBSdm3bHG4Q5YbTJf
7YmPpHAPFZkbHf9vxzsGDTz8LzrUSqhMu63IIMX2OdQ0XyMdDbnLr8Ndo81nd3+8lk/hXgRpzzKK
6+sOnBKJ3gBzA4BWlBDR6AFEtgsKvXiTo22Pbc36PpzPi8wUB1xuQKaNU9UPeIsBD27lX2fvKwnG
v9/rUPxTk0ezMFmDlx4z8y0tVChJbgZKO06bC1TfhmjVyWvTEFGQyvIptIJ1fxw7vsz0qZaKI6w0
89ntOdhRa4vzHXQDXc5GY8XB1Fvh/E5C9LpvSH8DWdt6P8ukVQBRG3dCmlCcxLWEkmC3i9YvTNnh
+jgQyh2GsTi4o/BKTjElqIlwk0Ob7rOzTfqzAzhe41eAKC/EnWJvLmlkdxhoaHgCPqRLN399UDWd
0/VqOkz1nEB9DW4w12adEEOpkeNondAyLaNwVVVib6MOpwRUHPuxPd+M3L4kQzFYp56L7HM4usWZ
RRDyaM/C4Mv8o1VT+L3PT6Bffu+CVW5kdnsty3o0ZTPUipJjNZB3fWlFlPsO+euzKsUN2Y+gGFlm
CqdrrQmriHXpxLpdZm+iM5GcdnYMdiY4aRjM6kMw3tn1XnJW3LxlbJvi5lgCzGjtG7n363hSJ5RY
WkvgGdun3DtVbLuDl0LI8VSbJ1vNGw+G7II1beHP3EbvQP9JYHc5TqRIBWsgGk80S7aI4ALAaUyY
xDBEyqKQ8LymQyihah+daCMxdMXJCOGnvFMJ989kuCIxhuLStmg5UBffI2/R8atPi9QeXmXgluI1
9xpHO4M5wqtFuHAoP9lDyCxwDF01EFa2c+kkv9UAHoayiMrwebSViLnA9l7US685twfs+rQEVIkM
f/1d/0PyFjg22xhnSKEW+frKxN84qzegMnFi+MPByJC0Rh1lIKjcwrsjxgM14tWIG9gMVmjOrIAP
1ZQy2ouVzDYf2YW5NmOAQ1Gb62QjQV04lPkMBL9qpGwgDzzS1WEHpNsAcjd0EFyx9XZzYh8KHIvU
9ruJZSdB9v9VsPcd/bIZ0blOFxLaPWlwnnEz5Iu5502Dk3LxM6XMoA5V/DC1fllKV2oJSAkMFc0O
LKZoDu2rX1aZ1bKARnHpCu6m8vTScgsJeWHYYCvcZjoM6HoigUJZhs5makdzeZZWYbx1ymuYOWd8
yiPhN5EUotm7uBYs1/Ke5dXnUau+tW1K2uqzsC2Yd+NQ5w3OPQeL+f6jS2VabFa8oxkena0hJSnQ
Tqwg7qNo1FGhSvWzW2uvUpkpGFz/v2r4e1yDdd6c6+JysFPS9bvAOKhNG2/mv7MBdiTs8GLOqUhq
zDBSX4XMkyWOLt+Sds+OLk2I1995MituGP+j3Rkyncvel1C5850mjpP639cyBIDLRhJUAsATpgE1
8tK0pov9qPxTwbSdLi5ZKHYIEaMZCkjnFfqS+V/KDDx79J8zBi53pmvY778NHTDmSkYrChvygsM6
iSeL2edwms3dBRZrD+jH9hJhZbOD6eWRxaC9FyvTYkxgYrESBvNJzQsdg0Mqyssy8oal5Xjq8flF
yIXvc2K0EgBBioGkdRgxZZ125aypM4bK/CfjWOZN44XLyGIUfT6witceDl02Yxys/4AA5FBWeBQn
ZyFaOWQGwRWUK15N4E5gDvyGfD8+pdxX+N6AMX6SqBfwz1JlwH8MAuaPBLn9gXHZqyQHgYgNsgs7
WxOQK6jkrAo8n7gkUn3VxMZqsgnygqZev331Aam5a8cdqOXdAb6shthk5PPlI6uFxG4FKQf9TLvR
XRnVAwcd31u8bn2BVKPqlAmVEuy7TbInK+gYqwwm3wxtvE7cOo13hLz48pIKXZh3X8JKNvnD5yTd
x23yXCtd0QgGV9RmEDL8zuCwJkuv0SnvPlJzxYAa1yAh4rV4diK9r4XF1PMO29ZVrPI70Cky/Lhy
BxjAZqtylcQgyJ75z7grlz/EFyB7jVBW+ovd9ye0Bk2a4+QF3GAJbQ+7hiUK+a1+1QPr4HHjTV8I
tbILdAaHC8olDoEN6zLtZPdZWIugBkb6sl0pz0HaqDwfP4soCnY5dcQdKqrtnh/4hQEiHijRQlX2
nTANIPYO3rQcfFbID83GV01tiFa1adXV2RPWLwn9MUK679gRFO+aTlFWc5NxueyfSUyGZ67Orh0i
jFASdaQTNjZ9/JqxzYrFV7G6qQCK8TnNb3pTJjGMCfmKHntVnfG9wnAxQiAZOSKOLQSiWVE6C2xr
YL8PKuM/UAdWyNsdE/UwhF0uUI8pGBXdWj957hh6+ZagzhuZTCbQdfN0/G7sin529+YYy0aeDX6T
N7WxFm1sXiurFD2LU1nhgeqHYR+ZQjYScZWpB0bbRLXURcRzy0DvLPi712kOb/D7QxsmmHGcyXq0
fbqFRlzpZ3SJxSnQ8+d8ddRxr+AD/55YOPk++uNEew2ZU5dfOUhx3NsoHmbMuHMG6Gf42U1dgcjR
3nGAqSL2VXLV4Aye37fb1OniMIFqHI3Kw1QZzqF054WNdejrcM6BzDpb1NhS9qPco7HzsUUXn2Gx
BHXRkfmZri72RDTsQD2CrVIXWUI7IZOUCM+Wujv5F/Tg/7CizH9CBh8Kl9gJvrBa3VqD4tFIWNK+
c6r0NjXjfTQFRuUBdKFdB06xVJxsk9LUJgRINKEN+MjE1J+9zH/hQNf2Z8uGFQrajDMmkkojYI/h
D2i3GnO3amOn02RJiBzGTyAwF0O/JY9KGTvSGmIytgqyqIbRfMwV2FINGn0uInrpf8cPoU+fJXNx
pNxudWW/eLCtjaZ/SBQ78enZDHsnjpHy0vcV0LfmakBJrRTbKOZ0uspD20S2gNkWlPfVq9debx6+
fOndWbxzVwwZCDxyVDPaDgZ845TdrtmVBH50N7yWJIo6g25JURHZvIH2BQNxHq1Cbzdz3TFBNFSU
SMvRFpqJLAlHUUxuK8NmO8+TQZvOaZcgkGZN4MdkEhFRMHWY03gyZGnf8e253cMsrQ4TheVhhCJX
MqX0Lguv2acvkUqa6I6iUcTOVS3m1CaiGkLuFtUtmFID4O13ByS/6tuuBKgYSWSG8+dlcPRjTXA5
5HN/cncglo3DsVWOsoOt0Dn38r0td0On+2kkCGsPKsbueTDmyyHvovLfUTAKkv5a2sllnKJHXXEA
rfZ9yBEyGPrzbf9vaWgehJrnCgjv6V9auRPAWk7t65/WNVPMTy+PUGVxSE2LrnOKklr80YVQncpI
lmIeZ2nm6qAK/oal7gJDFFmXTpEqycmkahKEtTFfOD/LOw1qnilh3zpv2F2BnA1/Vg765qsjQ33K
MdfBodvLsBSuv2cCaa2L5afTdt6QL3+AToSbVduuOFy/WYLI0r7uWwYzInmoXQ7f1aNpmOmZYSsU
krUrC9sH+84/QFCyW/Nf7hd3pNQLlDiwe/mtV6HhkuOG2XvdBu0WIA+f5cYwhbqqsxuz9tPuiRMh
tlcHI9ASwbvBJ/SmjLOU92gVJLCfRjhLTmcYIliEnsIsU8VKAW9Aw0uE8Nrtky9ndMSZu+lwz8oR
Yvg/cnQmho/J3RPwxOoHYg1UAODRHSXb5JG3OBO8FKADszDLwklVA8S8S3zlBjANDYHZwQaO8KIJ
/H0DdrGfk3UmFtA5l1wpECR91Ph7Casf2puDmtGaiKbn4ZP1LyhxfYBn/w2MtW6eF07GcZX/Hdax
t6CqLDz8BrtRYj3FqKFOe2xHY7uGTrutjlHgqpt9Z4rY136swthp6EQxYLR1fspP0rDSzYo0zfvR
zEpYFU8GPggnkLSsHCXnkNxyZBIEiPhdMHZCdZop5lkqvTqtiQ1Io3S93+zwrNPc5AP68bLQ6xq2
uT/DbOyrtkjXflS5W8it8rk6gCXd8ZlMHnzPD39mOic5vUo9ckKQd4wleTFHxW+baXc1/sCQlKFU
TB5tnEZIByT7IvQBnIYaG+6I5b3ROaBB4JferlB/d6vW9qWkZvFyLDCZ2qJ49gfVmui1XH9vmrmW
/JRy43GLT/81wF1oKFecSBbClEa7QZzDqxuN8/V4i5VqE1jovkyzS0roSAyyP/XD9nZN+uZLkEET
6KnSen4652PuvBcVy5LIMuSr+3ihDbf+l6lYYxGc7Cf6beBWOyANXpA50AWY4LWVK5Lf2uetrBx4
O3bpJziui85wpNoDsXzz9kdlfhfkSsKo0lxOnBrfX+WyNhF29iOp2DC5CWJrcMKJpHVJEbQiv5Qe
Z7qNtsVI/RL+I1mboE/AdXq2Z6BtrNXA3/HjlsEJdBD4zoMMCbHuiZLFGlVobbzM+kKUp4VopkSd
OTYIsFv5ZGO/akUxLQsGGxTnEoaorUsebNiqnlCRjOUqa0m1wCLqP2b0GBitlR3uw0H7r56hlgT+
0SvxgIAZitPfXbj9EfGtqWvEy7QLXGzmi4vbMJg/0TI1oOVAQ2wGm5kQLzOwuxrRHS/IO2+nwTuy
5jI+qK5Pp4yY8wpumVnY1juhZ5HbwOJyntZ6w8F2T5XA2Jdwf9VLGahxmfPXh57iJoHnjk2KKtjm
/1Mnei+NTsQnEN0Iw73xNkID/C+kLKp9NX88VR5SkZ5rkgiRiagWkd8+07fDUMzWx9EcophH4rBM
FiOUGJ//FxHCzpje6akdFEMLZ2px2jtlHuFluJf5wzyoaRPnlv+vYMfiWSUGhv8NTV+Og7L9Ml0g
Ie/FZMvcG5ypg5DCfT9IO1+ReXPcn0xL3UG4JK0qCazYjFEWNCCmcEbaWFHhfsEH4CjHgbIh2DBk
pt1ncLv2L6ylWgTRu6IFx+ESDV64evcnKfRgrvvyixfnvPrRBr6YEiZ7KrAyoOPtKAE3fldjdj5u
SKBsJSnDDWFKMB3kNx5bUsGFxofEHhNIkL/Jcxp+EPrYPBmPMsGjE1GIpYVaz8aLTK78iMoHMuI7
t1kemoJsCercsqEPz+SQNrW+Tjk8H/jft7MRQRCo+Yu5/LyHNBk51+m5EvMYjjD6M0NDWbkM79tT
xF3TyPEx0VZmPcBoX2+Zz66eFp6U0TANx3HTrhBZmXiIL6wgpgEc9f0dtS8pXmutyZqgY332g9K1
yks7V7aFYkYdWXX95fBs1YbftoTY51qmvteIiV4MYdFv87hpoDaeZb3uk82Oyu32sw2IwvrJiTTO
EFYwAwzLtVrdAVUnE2GVabfgbiXBP5jzbGUQyLVPVXJOdBWr2wJxOKXIXKK+5bYueESka/C3i40m
1xVsVBzmzIgVvItzTwJrW8bxqtGqZ9Rw0VQPBKMdFskXJvi0crSuOLfwJ454q/LQtsTmloU09Su3
JoNdKsKycJc4O3xjoXblAsPXCt0PZZxmOtoMPbVgK2Yj9bo6LbgS0W3bY5WglbRCbUsHxMKxbYAO
BSMWjElQX/eJe6wd6VnC7Hx6RE4LVcza7q1FPjw3gjAUaflHmbFf+bOQToRNcS5gaFzmjW0LcppN
IjwHX6g5vyh4dOtSPobM/HjXIhzek8nbusCFd/oGWZ/gF788uCBZ5sSb9dpUOYBC3rCA+SNlxLL8
FdBIFubmFAZjhQQCCBCMKAMwTDb9/5bwsjOaJw2d9mOg9s6H9GmSC7pV4ZNWNyfr61a9tYrXydeg
F38rhw7LEn1kdTnbanYbiWwlq1Q6GAi2PtQaNgYdF+cw///LM2udas5y2xe2rBvYrlWTFnNWQjF+
sUAcIgDAKHypG3rQZLp67ZjXk2uIbRJYDTfcD3UX0o7cmsxi9KP4YDtoXR5S4hc/ApjsW4Sy+sLP
sKEdbhS8MyV0qrMmUfQjXrpAri0p6V0Bp5fA+M1l0t7m6yNQ+HEpsPhxYiX59BmN1uH5ePaL2fuh
7B1+A/yL2kQOq5Ff9fR2IYzE/tzIHb6g9186Qi2rsUEJifisyzPOEuwsBZy3V7zbz9SsysdWLlqY
dQpETswtssLA0jBFH7gAEzExBVf2zeXIGPzqS29W4uvah/Xjy4m1qnipdqSFivra55NOCWVspQLH
Lpk9z0ji4adQRSGZoNtE9F57rMHH8cYqPm+LY0GbRXEDg+7pjS6MUIO1tKMRAMmF0Z+QI+YKd/Tf
zK0AHfl7so2ZLMKnWJDcD0sZOp5h9t3CnEIn/xDqffn5/QPgQFF7DNaujo21FpZV/qKTTa+XqH1z
VoGlIigqwo30FxSt9GpiY3wy0JjwtxGE3v6QztIhJ0mT8OMXij0cPCqyFdGggryX/XXDawyOQ1/1
WADHHnU/9bZm4ldMWtHpIk8T4ku4jD+6eRtbuCTNPd0hF4bEEot7tj1H/88Ywprl87neN/KRjXEj
BCmOMJCQ26cv399ezbcSNUVhbzMh8lip/73l3XQaO/GNmdlh7ryX2QZJM6nrFf0wIJoZueV2g3pM
ydfU3pHA/5jjES8Wx77KT3kCkemhdaIJZSrCmgJSvtMZG37b+BUvcFG/089R+Guq7b5J20wJHAlu
im7k8jOvsSrT+3yIJ/ZN0qvqNMe2xFldidjV4+OWkEzzLbszHxgYfnvNX83nidk7GpSJjq6ogE3j
ax0opHvWTaM96f/5EY+4NRnIIO1P7IrEqYDdpZEk/HwETvvbP1Gwf/DtLZ+SppoPtBGiieYUFthZ
pA0V4DrszJigX7O24EXB0oPsSj72lY1j14rEnXV+DS+Sum3gbke4bVkrFQmNI26e+k8vMrbO+HMC
qQLmKCNcZh3sR++BKEiVRyxYhtNzt+4nR7si3bXBlo5lQzyuV8l19ShChGJ+jP2gZ+RfGdzArR0o
gkvUUZbR/3D1BFby46CDNvodwyoI+Em80om+LvhMfukuCXpF8HI9/DHVoxnk/Xk9hHrUd4OMeeRE
DeB7Lz64DguspZZCOMrWEav/8VRcmdZ8GWlzcrJcpTomkLMewy7598+XhzTJX6DjvwGdS0yHdkFb
Aoq0XRWyyebzIxK5cgCOYnzXmjpa7Az+uJK5NZZsmkEc63gCMHhXHaBB16jPk59joZK8fs4S+bc8
cfJxyH256uT/+ExnFiZYY7je151ilS6VN15Zn0S5LFaC5xdg0EYGJbmRd0RwB+sO4Zvz5J+Vipwy
LFgjtWf2WPCf0Zw5RAWhbiInEoxxenNWnzUQj9lkBVfSgOBZE2lRs6Oz/T3J/viXw85CDAXGL+Kv
zX10OvjofiQg/P5qJ3uA9araKnXwARqpXd0z2SYDELksmUx5qwLPt4f2Rois5mBWOBt3UVsjQrBF
XU5MaA6kU9oEXMmvkx0V4VcmlUMzIAU2xOFvHauRvioTg+AElsjGRDLG3MxNieBZmW43Jm8SzNy+
VWxlOurVrSPgw5bcuQBB8o8yZKZkUHJ0vLkbo3Wkoo210XtWocmjw5vGLhSV+sRUFC3yWbxMA75y
eJUbxoGpEmFyk4FDAew9XipQeURDr903I3adip/c885mPf7mtDM57E1PKM/k4aqWJQxe3+8wngFE
0oS4m7b8b1xKSVK4j+X0rPMc2SE5npihL7pWlurm/Uj4Akkze6UwtY2N8/h293naRG5nG/y78wz4
w11k0XtQMUs79mlCpqQz/gYoSOxNUuFcwsOU1JfKVc9AEQRaxdMqTqHP82etC4dj522CPFCu4/A/
pDuuAaU06Rd6wzLVnI67KuUfh78JtTanDVtmhFv4k6/tgU1h45pT4rGCsG2+RVMU77FBUgi0Lovt
Q0Irg7GXXeaUqGJAEfCv3vktaMpC4QzrQK3PcM7Db163/gOF/BnTOxCmdSJedeeDE/C1Tw++u5VG
2FcDmzM7noommNH0vRENlsj2bTIDwfU2gr4CZEvxIXekgtfmG9x16nu9lEkLl3qOCq7zt5L6q92/
4AxkeDEd9jWSzj7uvRzkBw2vWUvr8ZFldJDr8Fcu+9JW3YCS2JtqIJ7njioaPdLzfpUUDdYoRyLZ
Wyd6wpjspKH4IZlu3MWu7jdkz284SfrviD268uqC0As8vP7+eo/MQths0Ze4D2tM4hyDGxg1Q0MG
XaybYW8k+2JBBU7XTeTzXOIeCoORqqZNmUH5SnJzUBW2UzotkegmmrwBXeggEPi5ZHfIbhNzpq1X
rxOmMyGi3s5AKSQu6XMDLJaQQpkTKajmcGWpHzUFL1CjHKYPnC3BKXrNqrD69gjUQ6GsMrXh7Q3g
wm9yzTv0PuQzaiX1RVLFq2Yzms/lAXici66YqRGzEKcGDwUZEZGZ0od4VfApmsiv5lSUbruZ1UTn
31cUfgtFWhAUIB94HK8Aioay80foCe1VuH5au89z1wP+M6HPb2LuHzGO8be+JRP40uXb7m9obced
NlVNUbZdvLywvf68jT6a4zIKK8GpE7xhMBewtTTFXTeNUDsUpk4rpXpcxGccJqUScNw4Cu62Svsc
Qgyt+C5oqjXSrXNwgyMlMdLQYZ8vhiOfmPg4HSnp7nrh+Bkcsma7u7slvedKg0mH3Y/jsxhOZJV4
/omjWk2BCsczQ2kYnETYReu3NYdsDNlVps6dPfVhjhVTOob2LCV0xNs7qRiqy1dFSgUTdtChuoGD
vp7jhozpOZ1UdvGt2yWz155zonTqnclZn4/gdQyDeHptpQyd91sBTppFhQf9fQO/mShOQpi4npeA
k9uTXniIxZw/rze7ktHLPaOakxS3WKsgBezql9d68bz5f686gwfyG6InOQ3n+V3RMvvGaZg0ti3D
jSc3Sktjftok3ghOOEdyLXmy00Hvt8JmwGhUHUK2gtfqne/udUg2kw/zmSyIOj9NlWYDkTzr2Kfs
51ZRUUsnSs1h9uALYB48c2cYZJj0tySMRvofOV6Ds+wmL/1AbieJr1ihSMmPgjiaJZsyf1lif5Cy
fpf+E4nLiTauoZa0Iaio9SnHT9urjzKCrqtLEKKVBVf54avRGHha+pdhgepXEnqE88eki7yNQllY
vziHTlspIV4KqP5o1W26tbBilKGGj5sgjh9e0nrQYnOtErWRQwZvfVw5H+Q9WutHlFondcI7Bd1X
QLzuNXUbCe9gg4ThJ3snBzq4hRfJDXagl0BSHnyfh5O02i+CZhRQVbrqoW3aBCtFxwyJ83PwepkJ
LBRzNmaKq44Fo318fuL30FRLeawbCSzACpywINSTbi0uWMTx/dSTF7VV3M5JklD4h9YxHlHI6gAI
CESodb+53Knz4bANz9zKNsAGPMWhGJKDfmmr8RtBtrQ5kY7Cs4jdBVATvkKUIFhYFsKkTtEvK852
4VeUGUxctOOrrprzRpGjD0QaarAPPHp97gk3nYM5hmf6k6TgqKCgzGkVfSx62jpeFojIq/CXWHM/
Dmos3Nigy3hEx70qomCbI9dAlQVnBkA3uAyZI+ejalUVOZ2jyx3PwInkfAUsgqUGVHwNDE9E9e9O
fU7DPLXTdXdn/F9isz0gWoLIaHlL02E4NTUdAb0XgO/TqEoCS4vKjZQ/f9RUNotL2XF1EyeaIhYE
/FZNZyXbaUOfVAiyWBwLChhfQUCQPQkOEWoBHiKUui+Wg6r7V3VORrjtKg5DXyercqwBHEHHqL9R
RBsDfk5SWNr5XXv2CssSZtF5U4GSlM4hBr2Kmg0oT/6yeMn2QSplZz7Kb9O12r+Bcoui+Mb6pSDU
VLgjIdJrFU4/OmUyfFmBe6mHmvrmSCbHGia0PNMUTb5tzaqQGZUxgGaXGM3YoOUSoM4enNAGHOEH
lDZLiZcvwad5oMGyaAKSFgTVw1rRMM6/wMHmkU23LfTAoujyVJhIKetVaQY3BbntzKvfvNZMaaIF
78F9Fwv7UMCPkrxMz5LjGYEp7YFBqceA19FFV7vXUD9FMGm0YvE2M0x2QahBGhdgPC6LMb/6D9m3
/TqvOVEm45e+cCrFzunran0oz+/0ezimSMfwAGh+H9KlApgAAz+7n7dBb+4L1fAMZG0FkwsKw2/B
kbaIay80hKr+awMJNiOWndEOpGFJqSxOpID1MzeKX0brYNYItHinqOC7Ey2XJEd1ZVVBnfYC3NDh
JhCVT79G9uGibLB7dosnaX0RcybkY9kwk5AH/HQpC6HYCC8uDGqVO/jjjauG5su3JFvo3a7d/1x7
5SNPHr8VxFPcpL4+9JPf/l27J4tHRgED/wvpFmEaXbopPyx2Fp9t7KIjREOcYHUb45R75Ygu6a60
O562Bd/PMwExRX5hAlAjn+RpMfwe6UysbSGGHHvEEVxtwqJi4T9C3qaIM1JIPYqBB+kAUjKMnjxe
3ffXvGxYzkMA+Wymu0qiZsj55Uy9EiHaEtK2LNkTI6YcFvDaEGP/8Bf5rxkkVTI4V9Yh7KD4TxpL
S57ySM7ylUtpw/ja7IAZ582MdZWA7ZkgZl8isvUgFM7tXlgErQI25mtcVX2zGVrFgKA0k/kKV9Nv
84tHfNPlb9rvmpMuZTCDCwaROlIBzXQ2wAL94j9jsJqC5lkqA4ATT3ZC3zf+RO5JgQp0KT4reiz2
SkTI1HpbIUA6szYZxOzyaK/wVRWXB/NIYPGa2EbCcF9qmW/suZ2typY+RNDpZ2+qr1i9r/tEKUra
rcm20Vm3wcSlCjJXIbfyGjwYWTlsSP15A3nQ+ZGT7Xffmf+g3ss5EASdp7s0hwK8X9WQN/xrQCqf
6dmdm65l63Y+krNTDAWoFJoosZLODHANxVX8YVr9ubvYk2YKP7ZtEmSKD4pKiLpSHpziR30zY/Vz
kqFJRjFvUrdahyMO1oOe0U103/bF1T9Ue8BLTtwzG0tHdQx4H93g4ym1TNpbaVW/0FcbbfSmQTgJ
Z0kOXJKRUWzZdGKFnH0L2o6xoCndll0m4618Db0ZOS6zY7dfi4jYsbqz7JkmNzu+aaZye5k7TwzW
MJ2KfMlzqi04E6w2l8hFkGE2A8/Xma6zajqpq1UiQJjcL6p0OKcOVFWq/9bujnIMn46hOjMcLwZu
9KTSjoW4QbyYBZMkRXBWtZnCKyLaJ22oIoBZ2FRQ1dRWW0WOfWWRkIAYn91M1X8pyKQlGSeAS0jv
aAtDbWhBhxwrPWLHbt4GI2zytSt7HBU0yMY9YQmtkIrElfLK6LGn72Ujt3iJBPhuInJd87iVP9H7
yECSvwbyAJD9LeVm6dKgsBGDKjHVZ3+5qlzZFKvh3kIP9tf9iKKlAHTLSDVQBr7SziKVASS56dph
xBWh2EreVhzsDEXC/TwN+XiInStz+G/W3MrapqkK3F3Mva9MdHrP4kLjvHt5zSyk8fouPq8KzmFD
b4sEXYtFrxDNbX3+jo7HvCfxzumO3XWGTtwcc7Dc3KFbZmn7GDp+tV69Rd1mG71TgDivHVp40Jil
NSVe9po1JeEAVsZtxv0Aum+gkcSKGHF4tWdl/Xp1XfXnv8puaI+L72tSSAVnuljJzzKZnZG24CYb
Qlmc+SQNUx/cv3kFT/IqjbnT7VpSNBuRmldTo92ScKbEn0bxd9k8U4GsUVNfaSbErGtZZ564lHfP
wiINiPclxOp7LLZMl1EjVR3lx5trygMfntvB5zZ7Lz5vVQz99HHBFo0bIiHzNnBfq4nU5ocaBTUV
LBe6ecCvKx2tekqaey6SXS/Du0j2MpDgxK3Dz9TeY4lazEqToZhAVBrVPg5uClNBjLFPye4HZtZN
PL1Vl19kNKjWucEyJSwu+VzYzuNeawDyOhoJ+ZnxQJ8GGgIfva3gmyRqGqdzuXTfonmlN7JlnkPf
Ve2iO3MIu47fKHGjFrR1nVS2TS8kYD5NxE7HLY+EWlGwJp9w9TOPLN7bEJvmZfaAx8+ZjUCwrZPX
/XZ1A5Q5gL9EItKIMuspG+FNYHh14OqdJtMui7uj2wUFiw4d/O78OvewVHNFHnPagkX5ERTWizYN
DBAilWjCAmvfpvT8MJbwXCdYQ6SvG731pSjXgCbRuQPZNY2oSGgwiUE2SgT5Ac16qFzY9dxmWGmK
PY5X6FCeZ57Kz8wPKRS+HR5VHKEMmdoTEYTk3nrXG69uSBgi1QFH5eU9xipKe0Jn0QBBwtGdwjVI
j43RzbnX9UKWfBXn1EZ468r5rmJs3mBkwoBeUYvsD4Mri2KrsUYMXGKkL0rX2j2aK//iTvuX3HP8
C0t8hyvPCWUhbC1bfBoyJqNQqD8PBNC1WxRThCNe7PMaHaFuSV/j8QoucnHW+dwqd55im3mI7EGJ
0oRKPvDyxdd/RVVeQxTm+SmYTpMBFbycBvQ58CBjngAr/yslKQjPOg2fucSMJX+ZnQCxwKk6RZaq
0D3MstMWzyvvdhe1iWG8H6YBp6rK3OyhZYJDi1eQuhQ/P4anAOQurQskDaNBfdTmfbBjCRoZQxxI
0+78E1ARcI1ZXbOnCvVepyTX4P8m4MLg4ySf7XWtKphhz2lsVSu+sVTA8K/m2L3pzYdT79/b8uDA
Ej0aUPpJZ3Qi5NG9kiz/88ZNWdnlw5e9vyBb1aYOsDSBvlUFIV0P/pamDf/EltvUO25Sm8ZpH4hU
hpp735tl5ZyYJqmq3YBBIRwg6+kq67uCJgP/bJVQoBDZVd6soZb/QW+idrnulxqkSJLMtO7Lz4Y3
cPdwLu7nFwdLNAjEsHek1yIYw6fyCM9k1AjeOQswsNkh8c43dAO/Trna274Xg9XWFPK2VijTF7LV
f0DpPlw8VN2C0KvoZIF0E2XUuzR92AGqWXxVVswBqdVnwwF3V8IF5uQ1+XnkQcwpSMvD1cGQP/Pp
ocfM5ID3dEy78eyeAuYjHe6B/lzO++t+d3Z/rWj4SZPKAl81MbxjRAyPEkDG9qRCIDKZF72H1wcB
L2fGrGEgCGYFf+aVFoYRes/ZVHnp8wer/ra7iVyerTw6OITRxwzmaICsQCpnrg1AO2osPNpJKark
KOwhl9HktblftEuZKZGOKghBFG6QFvjMM/D2fdovAXXqL9SRnBbiXyZWZszBWaxfKfyY8qon8ejO
9u9xd9QykBy8TO8GAC5r5jw9ydApHBKRFvDZ0m0KWYGhX5X7HgFI/3KUrQgyTPj8bWhRudGnvBjJ
xCZeb58eqtAAeKd5ZS8bMp5+pFY+cTxscCa6diFCptfatVQIFMWFUkuT/jKkX90vCK36DIOJOOr2
Pb0WQNJGu0vSl9P/cAzre5FjIq3cxH7PWx3tWx5C7fgU1eda/qz8lkQoDQANuIU9pV4Rq1hsois4
g4RW0PibSOabI/l7HDHMWu2xZLeuz7abNk3wIA+2Mvm7LwGGg0AXCSSH8k8BSaz5VS9oeTi+GtAI
p1HSfYCI7RXkJC9XXPZyCTJSrZNbfwSSO+NOm2kylBSG7RdbrgVNOmq6Fz2UYsK/NMbmrVjAHsFm
O0fFz9ZbCerAoCwYtM1miGvz/ocWDE1vjc8f9HD3BHcaNbvw4YGmQNvyUcmKGutjhGDpN5zIHkYT
Kr6OP4FvyqkPq+Xjq7JXqyDWQVWw6UkJ5jK7/m44mokEMzjtNyfT6wWPD/cLZ15EBeMe1nFPDFbz
Kiz3nK82OSKJehdRZSLQJ4h3B2/GpvEgV3bH8deaKQ0z11VLJPPuo8P0V9hWmdGQftUabbmMoGLX
7JnVCwfEGoUuZBAEg7tXPuCkTNX/24BM6xTWZz6tqG0goGBtW+J7Ispo0OIzIFLVMa6gOtp9aPqM
0NZno+ufgvmrFXKvn7MmvIuZY9fosnoFfNckc2awJAwVsFc4PmNFPGEoy1rWEvWwdWYF4NopKTH8
1Y+rJpNIA8YTdNhveUiiFjDdn5ErpWgzxYQsHv/H32bRaGyBpSC3+mi+ic1aOl2pfi4i/mwmyZFP
Rku87L+ZzZI6z8lqPI0z8ZNa+Pa8y4N++fYW0qaA+Aoo7LIeUq9Gs//GvLSrH6v9zyb3+2A4jNkM
KcgVKgMa11Ic0cJ0BBc5fWrFAQlVS6uSl1DSpaUKCRK3ZHSLOwzShbzWbBMAnwGsxruhqqytClC2
1O4FRjCQiy+UeRaITY6Zucda8f55gXlIp6OfvDTewKXjvEYl3jkox3hkyzaYli0wllvoNTjHdw0b
SEZdlqf2lUwRCwIMKYnVGO3sF/iEyXza9o95p0+5y3De+dTPrTfh4vtBFXtDdVoIJUVjxXR/4Ps3
XOAtpwOoYOP0QxZrbL7i/msCFQYXXdM3miPzjXuUOu0IardR7sZZTUaYaZ25fAmkJTl1/VRWi600
02482T8A6N/8kNziTrUH98PPjhUPXIIsbrymL2Nfsmizlexxrjp9nmzvS2Od8A18QVkDELsKfFJ7
CjI94W68wVZq/6fqrs2e35em4iOtYbmdIZBMDk01H41EYiyPYHHRssG5fu1lbSEFSzj7YneX0IOf
USlFuM5+oBu+0P25hiLAOSLL1zOt78C1Dwi5ndDiMkUHt9Y9bSU71Ii1psiPiCL3XY/4DKbDqz5U
etu2u+zSjQecYsKsCL/w4EC9v92lNkHYvk/NiimCrjhfRRv9kHyxjrGxaMO++uaNJAaiBKGCesRr
2di7YjTvQUIeRYLOdQTc0MsZngFpRK8oYHw974TeP2biqwvRinUfRbV+PyVU4TgA/+jPTvVFmywx
2vBbIw95y6AlPTqJ3yahK3RHxpVMrgBK/zzrcDa6yDRWYqR5b2+X4lmXSM5yhQpk+Jumc30zR++n
aq2MwQ63JBdhTxm5WOgAH8ZcAu8Fv1sO7E9qsovrKXvpzLoYRKVS7UNXn7RC8SBCEYkT7pI873cR
qV04OYhcgfK1RlkrDzA9q5VMvS7R27BngmS0eVcuo/lk5xMjj43+jXTk7008IJb82Wz6wEqzrTkT
MiTU3JUoVReAvbFQonI6JUbbU7xtiHndOFs1b2PU9wXMr4ZMCfdYwNq1XTH0ChfFnKG4cxS4ANhO
r4ODyMXHgpsXDaeX8KH3KSIoFNypXiE5yE7fzZPSdAGsW9vLjPFj6LCuOGvRkcIS+I1iZS0RUW3G
CWfDY54c15QR/Cm3NZp3ovcKvvIul7QOv/2LlUwAy5LAgIWlFyiCr66VAyRLVgBHOvayvEApsKmd
HWnJe48N1BMwgxOIeeikGllwTZmfd1tEVDJG4+DF62rwgYvUXGtT+PHMhXzxayZtWZFiGNG51k02
VHqpE1s6VdeiY6Gx4EKLuEWQKndzvomPQXw/+iVZ+lrlCYH/VwSD65Qf4MJYLTFo4znF3mm9dDC8
D++rJ8SYr5SMAfwofqppy2TMSu4VaR6ESOmUY2bxU2S2GHU20fZPH0PO5T26//1DEN6hcp8Gd3zD
nv7JGoUzRltubH+Sllg4SGnSitGRsDZ97uIEE5XK9cB2hRVqbtd+MkYtVwClOmxUxQhg+jOU44+O
c7u26dSt+4LuBVJJhZd2wng7rOXNIFfeJGNuIW/SU5gSwpCdn0wuiWSM2+jI+fTBOq8tQjQBTSY4
l9BbjmLQqalRIVHjl9eElNfvbxLCbYc85Czey1Lr3LB4CzoYFxKwXADUvJOLCvhIzXjI724g1DEz
QYRRaYgjQMRovvW0WGBWGwHr4ufSNXk2txnTOMB3ybJlC9c1/PEI8xsNr6/DMkW2hqSV1tXbUwmn
lbB3Ylb2ZpAkMuRjHA9ZmY/9dUMT2hFlAf61Ut0K73fDVGPlFo3pfX+ISCgu3mxW8NHmCeoD/7V4
u/VzihTl0HZVOEYzBurP6DnJyFvXd7b5Zlp6Sh2WLO67I6X1CElBqUA81c1JoR6reIzFc4/GUq2W
Df4rwma+HORj6Ro85vSmCmVi6ccn1E0N7Mm/VXv/2JWkVI2KTF9CnWWoSwc+5FAsDVgZ6BcRCiga
MIT+gwAXG40LCsuP24lL3Csnoz1//9N6stY/bTP3KOIjPFhwnzXUtM58hdt7EuICheNT8cLgZwtN
GtspdfZJn9bD7/2LxuZFC/k/TwkmZpTRNFLrDXyYf1ZDZWjSSZZ5hdtZk+vkZD/E/wGZtDRyOFyA
arBjE9ziUVjdVxVUP+AEVf36Hzf5gvUlWYVxSyPE5U6oWS87IVp0eaiHSmnLqGKFL/O1hCaD9CgW
dPbw/R0J5LvT+9Ozsj4a8tWQc3NtYXKmVeY9G28BHZunKxcc12JwiSaRkCX1s9N1V2a/OVuXtyw1
6Ca293Cc0/HkLFT/AU3ayIGnLiGlodeuPif9W+SV3wzOU7GUbMa0nQAIGgkKdgflO76/deQpok5v
Otr1jQLhzkNOz4Q/EnIYLVtYy8T4CbgUd3Nnpz9rCZ7mlbU7yqm+5CSFu+BmQXdyFA4Fo4ExVoJL
AZnE5C4w9n9nzmXB0blpp59v9mNhJ8YrDvHXqVkEQ5mhPe8EN/JWDowXMLUoP46jRX+qIL/tT0jX
nHD94tTRFzE3J328HDSAxR+hsCvc+AhSN06NsPKluzAqy0C9OUUsZWWYctjsm4jf5b6tBnn+zV4p
3t5W420LxE3IIQAvsN9VTCOCsH+EiXV8eCh4TLVSHsT3zVjV3EOHPtxOyTHDmhFWArewrw88kxIs
ODAizXnfCRfyVxlhIxPCP/jc+vNXGczoVraW+6UZHegP4CQ/TZCz3I6gxEHBsIBaVB+Xc+i8jAQ5
3WwUp37P1hH/6tT5YcoIPyLYNir10Ldyg6RFHKrQ8TVKXvH40e0rDyxtnp8hvHIT9L6iI/SQw3rL
rg4szVt6vlGVnzyx6h4RGe0TBIQhtUL8P0l9nbt0ckdkcChHWQM7wuI3B8TIwcuLCuWM0Dt1rk9j
nnytGA5ONC9mOl5TFTJkcASbRc21xSDL80gz2obUVjSKcZt6OttsPKzKHKYFL4kapRjuQ8I3qVHX
OULkpJXnLILqmXORxztJu53lERQUeLcrY6QWoZ8G3rS/MP7/og95oZjTq4zF/XvMdOs9S+gua+Wk
wy5Lq2rZuxsvXD0bqKvxNDd6Ke2JH8yvRmhvdeOa2n4lDE5aDWEZ6fgsTQV8YhHUjpwtgnT6XMKT
BC/h//X37j0wQQhk7IY8Go6iSVzMZL9GXIyPnUa2UTdu33cOxwLqQ88eVTpoBVqGmz//ct20cDFt
GGQsasWGRobh1XtLfGn+pvacXuGgXE/4CO6FyL8dmAOJxhbZ2vWIKKSh67OzDev9SK4ldCXJhGBI
KKm+PrEc50swGmsT2BfRIMo3aR1r55Fxy3dtmQy5T9kwv18+h1fOGwhxXjYdHzbQRWspbfHsNiMO
5xlbfmZ3wuS+wB2MqGvG8nisyFnoEK0c2m+vuzoSlZ19EJERqeZlc1THsinUk+dfzwqDkWBcD+bw
XM6LdKMqBGRN9CX0axl+uSE8rJcoXkqyXTnmso/40gVcBWS1wx0+fuTk3HFYFhcTyFveoQnV4p1V
sUlUdbcJsRjg95/uz6ShDc+h/AHCUfG1m0ay37p+74/bOKe84nnsoaN/qHQoFSr063bgrSZZzOVw
vhaVxrDcAwIVvvU2Wev3ktIP9dM4NFFGIZ/C/ksEmadNiLzzlKMHXzqSlXsK5dSIBZdeKRtomdVn
2ktADncFSFjfQVebvpqjL1keMycVswQjYe1xT09GPSWaSKsLMmyaHmJ46KXoTWCUFBigREy8xVdo
P2OsZVWitADEcWOxhqdn3PckSdrvAg5guTQHLx/QN40NMNYNSeBxqQ4gkny6uys9ff+2jauzXIWK
U/ShnDuZd6XSw2VqOlBFodZ6xTZibED7tDJaX8VoKsJOnt3pXL+WhrqBQ+vSGABrRrZgn8VLnIyV
YgFBc20u4L5sVZSCgruJ/rv0M1qBYV0qZou81b/yB0AUUbDUvdrvo0DB+kQi9rd6EslJJXOQoijx
S0Jtnnw/qEqvBlP1PLf0jbKjJ+x1yY4g0iAgpFJRYnh11DnaTikAFJkWPWizZSabmQH/KRa6F/DV
FqhZwazBNSkURx3I40uxpeE2Mrwh99tp5dbAP8608lKXwwarkPdpWddT747DCQN/hmG22LLgK830
NQyEq+yj76vwYKiU8QuzZSw0ks8zYgKzuoVIhp7/allUUQtSmX9fVqtA8fmuIHrOhkoBPPOPF2Bm
RKvaG7hKOdMY/taL0agauj5RHg2MRFfxI9ioKApCH2lbIG4UZxed9c7IOFKDmAmnddXKNg6MC3kg
Obgmv5aA4We/xkAwnwl5UXGEDuUnUMkvJBuAhIy9uQLQilpjKouydEvShQh1pXXrVmCGjvfQsyge
772TQ7xQMrIuB1R/F9e79/DXDmlECdDzPB8EZWsBl2U84/KFr6Z/Nqax4V68BylTrUelm84ZcyoU
t/tHR8OX/lAvd4wcwt6kacdRTx59wb0l+VpgZ0tYS6q3G8aLBd/2w/wEus3Apu82f7ItHdKry+PO
9nN/TO8QvjKwGwnh6rC1ul79tq8fUMz84ZWGkkNp5QmmssNOEte/Kc9hh/Lvc2tv9uyUbHpADzjD
qyYKpTUOBn8+TqD62+M8nA1VppfQ4CWByptjrniayE0xDOyWm4U+z5qvNlXXKW9JW/X3FCA3sZ06
Si9ju5qlqbdBzl3r0Bk9u6OU0tUGx4kybDQmNaXHREBDbiUlUG4pVLf4F7bvB1yKJz7n1o8PAbE5
np3I7+m+XiIHCm5cM3BoknWu8IYsrMNPgYWZ+NLLZECTJTTG4lFcbuuLGzMaHfz9Ln6uLi5BpKGh
qtdFj9gMIpslxphiCVKH5TGlNhth+u3Dhca05nAylqZrvejvSLfvwgt66c4gt8EiRzS6WxYe+aX9
VnJVeQDio0wjPWPdx/EBjQgLewi64pzPDG9SwTavz0vkDwKRhJdmSSCdEXwqjDSTBCgXDHKHfA50
B59DOi0TKUkNwYoSsQvfKGZl+3YAhjQrFh9WcWX7mbiLlPG4hcbkW2ItRkluQxPWrw8ORHS8W+kI
9UovnW0POdjHeL/I1gFu+xi5gzpwC0vpwgtD0Kt1Ja5u2PX9AsMIVHSmi/YTMlOzMQt87vTj3QCS
YdRz74MmJM9/p1Ulm8Kyh07oqqc/0LJsOtYHP/7KaS6ln9s+grZobFavMi/s8f8tcJ5UmpQ8GxT1
xE4HWyKlhFrcpKjjat6yiaW6+wrxhhhcH6qdp/t/rz3MXJyr76yPIP/CTO6+nUcNT8pCGrEuukdH
or40H7Fiy39+s9rhZhFSCIcCvSi0/eQxQgeE2CWduw7wgF6tECv7RdKRriSj5bsOUgg8pYXImsW3
/ryi6Fi0doTGfXTtQ8Z4kr2UdjP/Sdj5Trd9rNbBKS7IDnncatOfmuxtSx8w7bPRU5kgrQpw2J3A
Ext5Gjrb4SmgqnKfZ3Gr2VRgmb5XTslWicisLeNEOVLMbEZsbeZ7z5EWuKF3m/6qtyQZ25PKUwff
IqqSx2ebv/nLFP37KBDlC0eAIyWmUD5WkpelgN1mcJRs6s7ftcbCWWmk4FHkKnyQKsdLQPcu1Xz6
4YMYgd9IHaRzJ8548vrPptc7hgdHsUt9J4xrU6aaeVj98Io0zpK/QDtrEmn4buHnbxwovWwRAQGc
8VeHMDAErGlZaTuXgGeGOC4ZJnCLT1XvLYdfD0QiWROSkE8uZRdL+YSP7ugs9/oj79P1Wi6rgHYB
XJcrJdLldlzkxv0iw09PLLbhKHrLtd9cVyBA1Leyd5jit9955Hkf7Ey42rmXa8SNSnZl+sV0VW4c
Lc3vf7HcAb+wOFhz1mGqFunEf8pF7KBcx7MFLQki3PDSVJT4MkqmmTd6qiV6GVnI/LO727CJH3vh
5GPi8NX6/E/rZNma8s2S5MV8LxwATsxRCKGM4K7aFsZw4gh+kJ4HpyVe66vm96s41tFfUV3ut5Ub
IqMRi8ZdBKkH3rnIuiGeBCN5DT47XHxT8S6KFtTzss7uXPMM5GQtRy+YqrXLg1B1qeJRky7kxJ3x
yPqkUEPH3phVJh4PQIwpT0MS8OA02cDTb/PLhLVlHlKsPmlnjRtwcKfbK5fy98hBCLThHJJ2l3j4
wmj1bZt8ODpQ7r2IG4jiY15NymF5mBvej8/OGc4wpsbbxUnkM7nVA9xdJurdCGw4vnwmBs4n+gl5
ffv1FrIFE/2em+2d0zodkN6THJ36pKpeADpt/KvnCm/ROHLKIBmyZ8DnpmAyghQmDOkcsb/yZh+9
AnnWH3acUXnQ0DDToMia2GP80Ec6wrwCXHvnTCgtyqCWO8R5+h85NKBxWYLFLyw810XS6u3xmLWW
dIk9DOey1yoVdIoHq/imIciw98VkuvT/YZmDbCK3xP7qtStyWHNBUDZYnxqkqJexnoXxJEalJ1k/
ebomlGMyiWFZPHG+t4p1O/gJHa34FDLcGeF0M+iAQeMqAUcG+qt9tJlUPyUOWytpuzxt3Oy1G7Zy
ZjPpZ4r4kGnmeyT89suXvb6hP1UH43oAwPtwqlL/LJzMGkfym5LzvQwBy5KuJBcOstB3N6taK23w
81WNaLNTGp2Vql/b4rLMf9ZYJwVNe/Rf0Zce8JehGEoh2UfXFvh2EfXwig8GnJNWZxerxKVD2R6O
GBvPDfnx4QKVH6Ad7keqsjotbo47ZVV+7YY7MHx3t4BFFvnLzQD/uZFpvnxwzRBpSbc5QBnqODG3
f1PEVtAbELSCFStHjUqRGEHgw8xwtqo/h2yEviSBNeRAKbQd1xe6R+q66QM7Y498HORVmnOqpmyB
LWCcK8f2Uq7GB6GgKkNvBBp2XEH9JHVnPpc6DGKM47JjeWpRBbCtmmTfLPQ9mI5NkPG7Ts8h7wS7
Tcw8LrJ7HzloFlECSOUyfrHZBLJUFwp/OgZdAUDAv2xggYywNJjkt6/3r7HHvSS5Dws2KawS5IVJ
F/RpqlnRZx/0dQCq7aAVhxw2HHmcBqUEAfeWCGv8wo6h/IhE3GtPKj48PUewgeFuwlzX/TS6hKxX
YHyJKV7a8gmeUcGuasbm9zwfT9jurzh3IAPmy3ANkOf8d/WKZ/MnV8uGQoaDsxOJiPspdFG0Df+k
vpMf+Soo1YvvpLfShTRthYbV2zVA+LA/9EyWuZO4Ri/buc2QqPXe28/tdi3wDuapRUpf1lyaPrUv
5mmY1sqE5e1HnfL3M3LeTx4WThPkVfum5iwxws2q0hDhAR9ky9GUQsB+YjeX1t7/xtxUJfYVeS7w
N2CwpliAk/xIQuQ2bU1eaDycP83EPjYxxfggQVZKF2ZyXVLdpmXSIwstCXBsLv1nSCRd2nTgQr/i
auELh3+JFl4HzTGgBPspVFZkumQqDSufTPg33i/6EHQLnotltf+7zcLM+94/wMU33fDY4bSm4Dgk
xElnI3DpQhjX0116O+OFqBRDaNE7Am27zN7TLkLcRpye6ciz1qrnzgF1xxqkqOyvOi2WV3pK5ntl
zx3PVxqfofqG8v6MVvmyBxNhiRIfeqwUtwAHcG1p9dkiZsXI0kA3M8JaeAFVzcZuHcet9ZOT5zbB
N/bgYDWyMXTdsvkBUlQ9c/K5L+1fiVX8nf0QRII2c8nmliqXiMHf4lD95QtFgPaEIm8OjFS+4cNa
bBkITbAr9xClsiYgA021OEaqOrHob2LWJ1aMYZGmL9r2xXXhbU+s/pH0Ld2SgWFBwUX4BhRqPUzh
wcmcAK2v9fVC80URqF1th+t3BBtm8ZdSR2wO0FHd1wFS7DMFFoT7HzcI3MhET8JNY/zyusNOE+Cp
V97l4/I8cKshuKzX0GjHb5YROhhSPDOBu5+Le+yaegZs/A1hXfc2up+baLr1RLWZ61MQLSLgIERX
Y0/7fvS+7G8SB4rksfdBIYBoc2WxlEgun9Juztypwal/l/ZBgM4+I7keEaK9aVp6ROVfceYAWAV4
oHWyxV3Hl+bm28p0PdIkdtjn9GmFErDluQfYhhIGMck4W8pL1/7zmzX45V7IhkYR8wZVrOmXo0t4
5LmFBI9HyBjglAtp1XnBNxV9pUJZffOd5rHnCI2Azi4qOSHxVNQ9tfJQ0FaRZEN+QHEwHNOmW7K2
8hLZiyB7FucSpBpjBkYE8WOIDJ7QnCwSb+RoKf6XADWbJhmAi68p42CKslJH9yHrp2pl055u+3hD
09GQ0iS7gliTyv4ow9h1wMv0nj0qcDuty0nkVy3W1HVoNZoh+pjo/mcHEUtWhZvtvKHaSLtngwim
BR8VGQZD7bM4UosT6Ypqj9hTkLOXe6BT9WPVUJpfPWEv0sUVXw9xi2y6lzfNSOuPjkeTbfmW0DkS
RClvq97sDw8uF/+TQ8/EdI2h3W/yo3/TYH6CM7gZ9A6cgUr18uRH2Q+Ii3IDbnQ0ok6LkGWG3KWf
d3W0JDKpaYv29HJrqkZOsyPT8B1UvRCXUtDm51oXRaUxDuwuYBYnKYFp0yZSSEILy8gX6XCR/Hrb
Q0ySGHfwWBkZPffqrsFN4QBjfUJVr4Ziu3fQM9g2yH99rW+IxOnuGFQi+WGGkPTZuNxT1wIjPp6U
eogLWxAJgMwvOf9qklAg4vgKiugWNnbMHwMVCRfIj2kp9l9vqMCVX2EQSxha0qFxmsERDggTroQA
4WDcJcmsFRrC2QVU6cvcYaRiiwUquA4uKsdBD5VxI5xuCCRi0yiYADBbiTUGQi4S+4jAnAaTTjKM
GQZHVAuu96AOcvFNLiTck8KUndkTPwQmGpE3+T4CzF4tiZ1/OgzItjVf2qZeNZgEUNSFxyb6Jj1G
ncU5AI+O/q+PitVwJFU2K07odDp1biTM5xjPpP5LoALhU0VP51ZapP9fPwuwbLeF0ZQ0FwEOlmbf
ja5uLjxb9MMGGL55TN/4XmfmuD4eoW1DlNQB84jZj5bU6b/uSg1581Ca+QbfD0+G5qYpbyzWfg2m
Ad/gaAsujCjtNlWgartzAnlD1bTgTWkjvL3t7ZgwZUEIZYrHw48Q1nl6qF1XEUroYyto/PGBPOCu
b7zkmqP2xbAGEtJ+Wd6MbTbf2Mi766dogVfZo90reb6v4t4I0FOGeBPis5SJTXtwkTov81Sg3eNN
zPNn/+uNP9fbJrWYG5XUmX6QK9iRxujItVl45g07ujvTMWYTlNLtVI4Q3wTx3gm63rIVOk/fHayU
MxtzcB6miGNgprekT6YMAikAulUiQOOrQmgiMqcRt9nzbiXXlIpG8dZxL2+RH6k7m6NAHb3BhN0p
34hQWDxl1vGDfgsRcl/9hQIOjs1qtLVl+6QWXcOk0PDsSbIFeN3d14nE8aSWe9EYkJHYLvWlXSJj
XnLlIgs+TtF/E62mUM6MCkKlKHmKMElZPLef5Kp2YBsFH2l5N3nXLc0elbEo0TDlNzTxcGmKhYOe
MxcHJdlFGMg4agyd9pI8dO7Evzx7JSTirEkWI22QLRIoUkn5xqolo6FDywXgop3IkJnhfk8BUn0H
1rDSCgtxRheL/1zjcT4W/4E2LydBPrNZRW03QYffladzaDHuMwLIqr2sWZIXY5EbMnBDKcs86GvD
PAMgbsS9t2zaa1BccaKR+MOoRTEj8lr4O5eRhwpJ5vCgOoJBW/hiirTDE9W7ElEOFwuttmqCf+NC
3rLdreJ8oWWjP1CcUikREiDLSF0/qDxezaCLsQvKjZ5mHVQmMnOKXqRJy68M1UeSR5DgQL0Xr8gE
ursDMbmFgGP4lmtTcyib/+sa8PlG0fPHQJtgQ/DTIJuBf6uwcDI6H50f1h3IXLf2pFkKNganXs32
tmBc1Ag3kMySsdM7dNSlEu8nkyi4g+ikWpfJlevSmgIKCE2SCEUU/oGu1KLfBEfgJIob9khdvfrX
azUqXn3vTheSgWQZq8iac+HMUXs+lRf9xO54vCAUPL+YcPcEGr//pY9NCvVkA4VyMh8qGdgb6cLy
TAXux7Cdf4Uq6ZBMHfKyxsUZ6Irhy6PlkkPHcTQ1c3dT9eOfxox+OOglovYeVUPvBwkGIY7VhWyF
bb4v75p/JWzRePLokSqbvvjd6uBrfts3iG9tDFgUTd8fTPcC3rWKGlIMX4W8TsEseJF4892yb2LG
/TRdZhrsmrH/0Pnbj+mwfqYFqhpBl1Oes+8yBbujx62P0IlEjqIoRl7pvNQsNhLwdGGlyZi2D51D
l7DwoAMOyWEEeWH+LDSxKrhqaJahE6f891ppGv4AAj4nXjavYTDmeycP2IMhboP+Zx6rCHPGJsCP
CC+ZCma8ka5kuCom48m2VvqGGly8ux8rqwDkdXOLH/QaEkZRSGyyxusjaVkw0imytzUQz/k58blU
dHSlYAEWJ/cWhM3IcmwRuNfUdGJaLaKMIDkFnDpHdIFPzD65+52eF9rjVA/zNqypqRPbO+YJhcWj
/7zw+B8n0u1oE9zuAsl0Ui0CQ4HNlm5qvtCUQ+Sbp7mkwuRc3n2imaOR4TQMr6uCr+dJ88YgsVBl
lo1l6U+1plX5SRYbhVQiCbARozv2wQopt+EwdriHAxxhpw0mkileIfoPrT5rzGqxzZgOWEVo/l94
ytXqV6C5L57uHlD2+2FIK1N234SNr13OiXBmbEq8mjVq8i8az/He2d5zutW1KoSbF/p6HXVit7nJ
QvCdngJH7+bnzlj8/qVHyVM/1VQdrkQyApq3fJK+Hb7575jJpaDwvsHibNKx/bJI3GMesvVTfI5F
YabHeX3nhdUuVc7xpAL0I7qK9XhR16mlE8G+P6DKe4ZKVYgW9rCbc6BFqmOfZbVaWhLJjwd0vpGn
07fnWzo0tF6gH+3ViWFBbTDE69KmiZZz/dvJWitLM6e1mkSwoojoZG2Psk+QIIoXI2EgYEvA1Qes
NBuqFUUpKGeAzZXuLzfpe5B2iCDqtk33M5giuDeWo1t13/6c479PcSbYOMJln9ylo96p71KOCfkq
4SBJCj4IuIVOD6YVriPY3vu3qMeVCbv/9vEOnm0DzV+IkSEmUY89yBLd2A5I4Wz+xdrOwSKSD6UI
V6D7829U9dhL7d+aBrsw8vZ4cLmse3ELEe6IFSmXZPnHXiWACnXySJ+0z7UWS5jNHmjmwFY+b3c+
J4znHjqjQkOlZEz1Bm9b8VQCn1wmBcW3D25MFv9ippWP8zr6O324B0L80hfDwLk2PgffKC7HUIOJ
PKOnD2QelyZcUK2yAk56px92MTtzCTkVNaC9ZxQEsoblY8EpWNgHmWi1LBqkApJxsBeZv/ISBZ8P
uhjVGWXDhCtDUdx81t64dkpUaTFfl87fqmSSbn1+sZC+n9WncpI4T+lhUwTgBFgnfHbKYdSqwyxR
S+b+QIrTGIz3i+iNAcbYIO/4zmvaFdwwJAq2lxKlK9zFFJQJXJarncbkoTnEPw4b4yjs9xvQx/DS
gyK133D6nHm09QZeN24Vi3HKlpUPspHDZ3LwOiDLL+p4ZtI9wtPuumc2AMkM92pmePCOmmHIJI2L
bzpv2PyS8CUmJUy1/kOpBCAjjw+pWE0FShWxI1xeQW3O0hf7Ff9kr95HgNzTS0Z4Vp09+3V3s28j
LsxqD9wQQ4NfCUkwPM3TnNPVxLZcqYoeOjnGY4fxQhHdmwudXJdZsafphfNQ0SrdK7q2IHza+sjA
OnnkE7zHGOmgD3sB+/PoT0SNTds0PtiyyAxdHZINPliwtZP1kxFEv1ZqNtVBc3TUZHr/y+ttHD0v
Q40vLTeyIM3sPAJBsaYK9rL7Y8fy22qgviFtmUr8zFJm3zT64j6dvj22wp6lBUX2FWYOzCFiPtVX
AwoOduv/oc7Ts8Rxrb0vYBP1DgNWM4RgokN6YmFlFnIjP9hRzSyoXTfcfHAtj/m4/s8YNYhj4ENZ
ntSBPP4sGIU2a59zYixfqDhLMuz9CDj0nYO6Pcs5dPvqKwsw+Rjb0ErNDhmebDtvAwpGGg/zPPB0
fhY4W1RUrVXr1C8cCmH5REYufB3dFMTbmisv9c0cLGOsGUoJ4FgnI4XuLyAWUS3YHSf9ynfva44G
YINFYW0kO3XKsOavIMt5bC68qoL0otnS6dShBe1HyXBSv8c2eoZ3E1jEaIYdAbwhc3vel6Sj27cJ
WunBxvfFD4mikkymf6s4dhv6SV+BCKUgDP3BMbNg7FewVXyygoV0cWk23AdSocqS7QREF3+WknRG
BSDuowfpN22mJ9stu5VyAlxmeQkZQ1scnFjFmCLQ2dHAzWBdmQXoxRZfx8v/l9+qSg7d88zLo+nN
3xfvAzDqoYYFGG7mkmoNBrMz1ruqq9vKaZByZW18Od3Q9Ul64OxPSZYpTeQGj1WZFg0/wzytfeVe
w2e7iQqTwID1Oi2CQujYpYBsOFZq1c4Dzs7hG2ZOv2NdWEKDtIyr/cM3VTo9MxsqVbMN1mn95Mry
GAmH4XsL6YO/deoS8DsF/RIyXDv9D2SRxN05A+HFW7bJtEKvg4h98DzwqsRktZoHs03OZLwgB+AS
ziHfqUYgsrBD2dAzkrKmIZdj2FcuIKB5x6E5qhPnKjFPVhkhbId/W0qWu2SlC4Lgj+MLFBre4w79
FM/P2T9iVqT0Qs9QUzdoTsWwFFjh7GiIFhlokQ9Ip5t5F6wgYecSYslj8tNd9SoIyHpoKKyhx0Ii
YCsV0pPZeWFmDEhjuoZQ7OvKeYvTYvoortDO252roiHDkoX2m33ZPTXFgI/P07Bjt4QvB7IRLqR6
LUkmtYnPUOc66+FQeK2RlwvjzeHZMUHBNPQ3Z0uftW9AS58LsFraXp/joRHoOPEdcsy65Y60Wa7Y
GEy8DU9hER23HApPD9RpPCdpsumXD7vD3jMogC/75rO1ctPw6jpdb0ZbS2dWhoi2HDxDILzS/cHs
ynUiENNhzT6rDu/C+ZLJg8QjpGRQd1oXW/EK2pDMj+JxAWNNXXs1jGXanRv0RZ5JwSxpPX8J36E8
zbH2eJ4+mAZM1BbarzpKYmX4+bcyhWxxrD4YsQc19y9lC6SF9lRq1n5eDDn11q/zFNSz3KEdIXi3
Lxb4omaCrtOIr+u6I/R43VrGDNrH3nHjU8Fm9kUR2phy6R93zy7tLvZeagSSVPjP98EBzzFRUno3
aHWuySRmT2s114wKu2AjQKHN34AvhzI9fof2+AqJAODiMny0EP1rlIH9YAFHayAMPhVELG4skkwX
O7NAOoE3+okSFvd+3P1CsUsjsPhVKlSwOeBpZWC1L+FhgOOLCgUmPG2S5aLf8qKFE/aMURVRUDul
PipCkgSAVBAV90e8M18Lj2/LlIofaq62g0RCU5OgFqIFuIEUoP+8wLo6zZMZSpRqHTlNkp0LtgiH
evXAZLWwnHEnwurYJYYUljwbj2OeqyS+JO/sXRSFCgNO/9Ba86EXcHN0WunDQt2wCubT2yP6ntmi
s36GCABnzWO7J+wQGBC5YzdyHEct6Rku2KWwm+Pjf72SKpFC3gEN6pXbAA/Wbz5MXuHCmePK1Kuz
xdEcFoFMYh1Q5EpNFsCmEPAhss5ggV2f1GNiNegIiawdpVmLKjUfW1jPWdG3CG5T7AzhjJHMwjQR
Boy3v7AQP9i7n2TWM4mohuc807+J5pG5IAcClnJUVLO5xqqz2QaD4PinlG4ljTi0Ze9/YFM50u72
7RsbJudEnwCBVeYR1dRjfS+E5jvdPQfau0ZdygBWnelI/iR/qvi73P2DO0CM6lBEX8W3gFp6hFTc
ZtIXlqg0oAj0pUy7w/9QGyCodZ1eilIc/0nRcvsPSSXz1+0zXVDAjL4hYI3TCzc+AZs9xo46cown
PcXKhMwVQvQxyhXsTrEP0s8j9Zel/Ugo4T7hzXcGiuxjv53J11c390qG8lRF7Y6bLclExlDlTuYz
s0tPoWK2KEmj26SHqIRSH/0oW9nqY0jrLYg4XKDA5Av1xaM5lX58manRM5+70WYDvXO94RlBItKS
L87rNvtLUY4Jxsa96UXarXCiCz0tmSQk2HP19idLhvkKlhX3rMiZJ92n/EBID7VXcg713zUMRIjt
f1xhTjRG1Pp/S/oZHSLVpRy/VhLOTZMZbuCuTfiQbPhKhEyg/s60xjQ61dlzcEVapjas+oQYq3X8
KbVbhR6qj1yLrBmwTlARtoKtWYDbaMetHGCU1THptr4fMWg7akFMZuH7xfljt7JEDf8lFnNuuNyT
D2ig0zt8C0blMU+bT+cpkwX7JjfOjFDqkTtTc9cv97gUtwq9sqnoersB1bOKSXpKjeVtdOmRNUUG
+vPI5agxJr9/jHWeBI9Elaz3ax+RDnJdwjHGzDeJs2KY9HJuofc9krs1OEz+ZMk1lP9J5sbmkdph
I0JjuZr/9ut9UYg3NqbOn3g58igNg6yMdbgH3znnOeYal7yf5ZowJ+ZNqyZMSBvhn8GU3/pbuFcT
2VTOA105YH8mYtVCHsoVrjPKY69C6TJndVmditRKJx1qQ6FBPxuW/KSHpYpFVGJcZRAbplEcnWuJ
iRczvEZupHXteK34WNhlfWVoCG1Wp6ZT/g8WA4PkyZMf8ae/E/zMIrxbsQc8xzwwlVVq5a9HqSiB
JtdE7Fxv7lC5FZb+M7n2+519cFPICUolltNaf7dwEKIm/uzVpCHNaMi0igTLMb5AZHe37sXtCOuc
dDD870Y+kboG9YhMlAZbDV2+6i6QdJyDjHbgYsXr6lTLgGRdJ0x6u90s8jb28fCijxdUzKTZAUsi
5djh+jjDQFkhyWw+1gLEwvbJTxM3Lb+EVRG1V3t6ud18wCLftB32GEN2/mCuS4FBUgW+oBmuUwUQ
twRgQLtKVSypiWcXoLqwCewYhWg5QHK25hyrC4nKk9RZs382FnH9ERvDlaGmP0vijEGr1F4yJ99y
4Q/oLNG57O+ipy/QiIFaG+X/3R3RIWArn+Z/LNS6loTkuCqrhpt1VU2FI7lhltqrl12TYIsPpIXW
kqOZks9s8CBYQEHxiEk0M/vd2HSQJICR0ZLPxwkU/5DNSvdo97wFaGWnOsgjocE0rWX/Z7BsINxX
ZpH7akJBvc1aoibdXb7Qm3X/J8vr7Ih62NRd5Z04JDHdXQHdZqZ3ewZfd9T5QdTNS127eufCQuSi
mKi+Xhgt74oi1QEGnD72nbovH/UbKF/JZ2YxDKh+qB5qdjI7zo5jyaBVdbV6N5qHzeisiuMOVpAc
fJ58cKyhVer8JLKj1paD/HZNQXvS61bpjuUV6D9arjAMFaB7ieJkeDDDgCDTMeChZGolrKaxVd78
9XhJWX7phmcgPYK1vAhFHRI3g47RrdI0TotiUJZ3GAHUP4R14l5ZuRSrX3MM/LLdeurceZ6k9NDI
WjhcPx4//DgB4g6BjjoxWqSlzUIRjZOLfO9kf+oSSylVkjwTzxaDiw1qlLqp1V/JaHoHtjG9PLpz
2tM4hHxpT5mujOSPyhrRals18pAxnb2dtAaNfCo4+0pF/lvcZvIFnoErXmqq94Szyzt8/NwgOg8x
0afEmT/mjCSqRxrYHWDxfwo0NP3abyTCa4Uorx+wNM0CxzmESgJjWV24Ggu/LJgAAUdvi+h+4moh
tCCMyKbkQ+RgxLUqEc8A+XnjaYuElCr02Mraxw5r+VYEI1PE8gCIbEI8S93gwlko9A63Ud5uH+0v
YZwLGNjJ7vPpgjOucQLPwVyzzPglH95oHZ0ssu4yvhBizIeubjVJIoGXnbbiwL8NZk4xw52bgN6y
rXtQD5ZV4vhoKJNVz8sRAO1VYiIoOtDCHQuy6sC1PRuWTqfOFy7bSs6q43y3tDBXU7OxSjelbvwG
xaNgO0O/o10QIr0Po3TR9/d06KC7iu11ICibuMX8ymP0IELBAkupQFFJ+goJsBrmuW13zKRHpC6K
SjHjQOQ5nTy6ZsbtSCIaK8eFWsHsx89s17O34P06HEY3gDs9thZxyWUMSYeRBQRHbnFutMm84d4n
UahlHBT/1tQLDmKTY/DBzuttCdlfFC95Z/jQSjoj45YS9OGybt0u4ts4eCHNEFZWdWY5f36jIxDM
ZF807YLXhh2XoBO3Q8ZFc+SxZvqFCP0Svn7vUfXHVyPPVMeNZ8hkSS2NrspO65QcDigmo2okY2LF
UYmE7GTZLPZzlS9Twr/qRL4H55hed+yAAb8+3sMiUSYnr30RlW7tk9tzEex0nF9yaso2pvXNAkk0
KJwweyyvY6pP4u6Gb89vqBS4rOn1IggtifEkbJ6TMTVAAEh3QjIywQdcg5cBrPBNYKkkTgfJ/lfR
E70z3GFQ2880RajsMh3Gwrfz5T3sUpEkmWgBgdJct7M7tFKHCXUah/950GkiMNAwNKBV7j3WirV7
aBwkkq9e9Z6G4cKGtcCKF0x9uR4uwFBO2Wmzr/3itDpv/oOb2wXG4La/9pRGE3hmUETD5ehuoiIY
Xx9/rP507Wtb11n+PcTehlbKnkBQHq5sjbbO0mGRbKjaWhFFS7RA2Qy6G+vQoWKhHSFD24OwBtWM
3ggkgVKhr3m/itsaAdm/nF5P71Gh2rbNpM1NhkaENzVwrAGX1ldYTzRNkMeztIanEAaJ4YdM5NTh
MsGBfOjNOxb8iV5R5MmN7Ug6/IbV1iF9w+VXobofYpIJhP2UGXTM06M+3nzN68E6Pv5Rwm0q8t9S
iYVrktrkXiqvMcvRPgYPlcRUp5jAL8WCDnKW6HNNzsmCgNuAHrDkl07u3GqSzGWGlAUE7Qc3rmsE
CQaHZnzIZW6JARGaNiszFceVajCpreHM9E9uEcRXEW8X++xdP0pFPfzsoXQcprG4Qqhj3uUP1tN3
3A+91uO0WLPS8W7WDEdCv8xcj8WZw47OfAFHzcMTXzkrM2Efrv4hORwI6pEpeotalIOsAyD+LkTm
6lA1rxSCpzCjPduEgv+rDp47PQ845x7ygvBsfpK1FnPWIAyaAcNcGJeRmA1ROZ9B71Q0UD8MPWyo
B9XjllSbBtMI6XT4H8WYyl1oXfb6cvswHFOJTorsguqC4phMHSgiBG30dKKuCMWK93RelTB28XpV
1tJQhbNQ7PP6tY+azs5B9bBCkogSeudCNikOILHA/XqevpE3AZcwHHl+k8cpcfV0v/Hgon2TtLvf
xKuqzNVEGPKHsCw12UdHVP+OO4VfZ2UvlXS7sEDMwtV/cE9Qgt8Rrp4Powd6TOh8NUgDPktgXNtD
5TR9eib1iiZcPCT3aeDoLfLqm4/MvGQAqAE4F3wB/pWMNNNxRrb1Kmp0HoprBkhlgwpUvFaXcxIU
BWpgMI7e5RXyGWkZ4A5T3G9z9AUt7IK/UhA9w8EgBepSIglueVvjfcbG4Qhwi/W+F5GzpjkmFsBq
k8s7PSV1OU8sRmf6jbD7+KWKgukLsJqVl7bC7BVWEwgM2T7LI8Hj8a16IwyN+qBOr9b+/oWrm6T+
bTl5LZyKIlk6NeBusmcTMLJKgzSMU+PQKdcVxze1js4aHmgoVxAYEXlUU6ujUx10G8r2JfmpQO/N
unSFbWI4bG+80rsmxru35d91zdWq601u79PqlTnsw4Y6XGvzd+ADAujGrGEud9KSOyOfis/Du0qm
Easgwc8lDiOWHbFQfDgYga9ikKGGNFwStS8iWssH2kl5b0qyZMueX3GXvDfpcFdyUstPX+BB+cbn
EcX8EF1AUla7hrJNL37GOBw5M9MTpwgiWp/tQisLtFQfqUIzqHsdxLSaU84rX04PCDKi9LgpcULm
0xAZr86CjpeZsLWgB+o/Iumlf/CC0V2oM7ZNPF4N9K/bloPrnLocpOEhi/l7K14B5d1vgNmDM7en
Ono3hvI6Xn8zIiAMXQ4M6jRuVrZfp1o41duP6PMlHoXGQ3nkExRtMOlRzjxUaTsFYS41j00/kkNL
SRWMVdY5mzEIJlp+kKaAbZ4DEAS3Q1+NKB4iayeSYZZmxszAa3Z6TqL/U4RvfAdey6xQIeEgCdH2
BB7/wuU318I+/K8k9h4kFdXWYWPCogDNKjZZkR0LdgwJKUKAs3IqAyaqPXWr8migoGfqeZSPDnj2
BakXyz5geJ1eeaSn63hQ79dIsICwSDZk5ihEr+Tb3FnPN3TOa1EnNgrNjpDRr/0ZtpZfYE/C59zq
Hz1kSQaGSHtd+/9n0b4PI+fHuaT6QrsNGLw5YHgiudTesiY5RIocRes2KvBAs/lxdQL+GtPCtreP
eA5PLZqEM+Jq84cOa2arPbsDvkbzIEEVrxtVSWg49IpVfzEBhRa70rw1jcutIMl7XADEGMyZLliV
4W/TUSNY5Vee4PIqXZ8SttF6mrGu+fRTgUL76K+ZczqIsNslTCyt6InyHzxOoEwbhrjSFqB2UEmt
vitlz413o3bNYN4LYqcgF/0OZD1ybkQkWf802z+ng1woK7krLWcAPw0YMgPdVJdIqd1/gpN6X0HQ
LWoFc08phnONadQUAh+UozhfYqidkkIxxybRAq5qoM3lsAvS74OQYHLAt/qIkHMdFFTxq5ZQggsc
ul+HwVJdyDMKAV5U+dMH/lzTW+C2gNZLXoT98MEK+6SpQsl5CIOQomVYltvuo8gLGalz4HBAA/Ig
QvuQdSdO6J566epU+VCl5/JucUIURrbKC1rE4wpMLz3waAvLBpObEzdji3IGwITfIi7Vibk3RI3+
bNf1NysQ0Gf6LDH/De4pjykT3SDcp3/ScclZklGwuXKoAR6a8z/sFtVzSOF5K0fmylBSWiZ/I/cS
i+9fJohWtEGoyf40tFpqkQ/2UUfK8HoLNpGHWuThPMjyb5KQqWSWrPX/i31ngpO4rS1bmCOck+2N
SLkly53OBiesg9hQaHSX3z1WBWjtkPr4uSLw/t8EBs9kPJlYIWQX8R4rvA1Swr8rIs/jqcqYRsp6
wBMuukUMA/05u/QMp17zQZmY3376l09aHFAvheii1XzbPEI3XEHmzuLotlZPcFoKvUYBJTKBcXBL
o950e0YlIqwTosZqrANEubniOD0JP0KeaK2sZuykH59Vxd0qdDP/9agf62VLkqDR94OrUsribfA0
xXyZ0mCkx0tOoyfA/yzeMsaW59j/pdZEeo59jIVBVFF4mezsv3Au3KI91JiJzCZRQEQLgtKoSx3X
yEvIV+0kQIsvISBgnpqhIBb1Fj9R1tO+DOJf/6lpV2PYaUnZQMMKymCi1fSmmxBWzz5XwE8Kt4iC
OAwSdGxFCGYVLcXgOloEQ58J6mtnX31IzIJ3ioq5PsHxhMX6FT/PEZlHOmOLf4vfJOAIOh/qgr5d
88WCkjD037pQEOyFNX/zrXs3rnbUNSkYQdcTrjjgYZoYUUjLh8/lyRa1wzjmSkEMivIZy4WmP8Bt
rGKy3vltSQVO442uIjGdlsD74w3nV7edlqJvFnqGeTXRAib1LsqtpsFBXCsWPLI2w6mbwtw2RCCr
fGI1FPWVgMXYuBkUEnALrnqJiTyAI6gR/Ou5mCApou4VDSWxi/NKH8wYT9GI2TACENUxEpLFSOYM
YRDeCTYWUADzfC1+BZMdpPwVuYraDxDbq1SiMFZdbixTITIS5ycUlXTujpwamwSp8iNhN/Uv2t5E
znNZQD8yfSEcAPFY0KV6/SyhlX7kBAr5vCtUNnr3cprZisgyWQggpaUxJsj3JugkSs+L3/RIXiN9
CeeBUOuKNkyfCMcNNsBE9LRIITKvY/PVX9Y3lFYTtYsHDBpIHj3a2fDt5IboUkOpzAMBw1QdtTQx
vzLfUh/VdTbb79Es32HWNSmetGMk+iMxMC8cvyCeCKU89/SvcicHEjEDWeQSKRbqbJLoFR6tV597
0V3YsstduBSekZtdmY656r/9TdP5p0ofhcApAQO4jTOYa/B3jzCuwYKQsQVpixa/oVXZ1UBw7suJ
HFFCY2jVkZeQyl5cA0wt40IZiUwYErl/xdLqZDqyAAE9hqG5SPohjxXF7QvitkSp6rL9buQSXCxx
OWt7wShTxKD0tvS2HsNUWzoQ/kLxUONcHCk4srGw40Xlabo7zirKOLCMncB09mBMgIWtJEnMWSu1
z3YKS7y1ah1AIOHpV4t6EMPpcgQ5P+gnGkjPY/RaQVHmtBhzk71qyq433wpd7IL2PIVD0i/qThjA
jelRS8xkps6TNpZqPFecD4z3m+3c983+M5HXIICc4CD9iHkuZz8ptbiv03LxDL/zKyko74nCrt7n
OF0+ZmpJfdhKu/uqmIAuHc286qgeo8RbPhpwapKb/iLKqzXP7L6WKR5pFqtU97FsD19MmTtNvFsk
gmIVEN6mT5z/A39mM7koaBXEoW5LR8B81XNmciDpXowJRn0mDMxLYLLN6Gd0+ejzH/mDlUiZIW/E
rCsHmwV9ymzoEYMeCp6if5iU5zeFi4qMKfeWKwOHzDJQRnzLTJvh6vk58tI5Ubi9yRFy2D/PA5pb
pMN7HLZDmc6Ks1RGKI7tnlt2zYI31VGoWPhSU78LZh37IqpvejBOvBBEMFuEo4XLXKbAvA2NBtfv
yj2EEVmTyxHQYiYspkRgWi852DvEPw4zdoABFC9BO58GZnWkyAalEylidbXKzQsijT+ZMNnDbJJq
ImEwWdSBh7MVym8Ut5xx1O+Hy3MWqzpRPcZPolDhBExW+9+wkkB7erYGJOSUDjv4ciubw/cjU37J
uuoqmpoxo7facISDvdvksJz3/72jBoaYixaM1t7XS4ZdVbgssg/ZPQjrmGND6GuVVGADULk3u32k
319CP6UkNPPK3MifjqX0+Q6AOI3KzmY9WD8CSna6r1dc/6DNJPo0qWMhuPKPUkDnA2nGuEfGGrG0
YmxnT7ovWA0xYjU18A4vvikyEJ4p1kxZT+3Vt4DWNnAogRdOpQQJ6XLuaGDYMHt1KKY+QJ3PpcAg
kHJjedECy2htFEnMgb1SgHVQjNIvXWD4cmwhJyzj8sg30I1ZgfoJqD8CLDVyWNTnGILtLHO9L/IK
+IJ5m2b3cosnCT4qtXidvSyxplSZaSdutRA2AJfDRRo17jfNQUMxM6pbOzo6TV60I0UKlEw+8Q8U
O3CCl+yU3htKTm+8CTfC2KFrBZTlU9Mr3rWA6+pgDj9gv6rkP3Xk5Mo+ch1vr8yZJtGIuP+ol+gN
o4bYUCXa5zaYgY1v/tmkdaZ17iU+RuozBMi53D2zNiDE/hW8cZ9S8JtklwDxW9KwgMFmnyKibM+E
Q1tN0Iote1xt0LtxJ37DF+efAGjjGnvgNVQ5PqVN0SQrHNv5fqv4TAPIA3QT0jDQhjbuW7V+XY+Q
rh44TGC7BkkZ4pH3PCNYsuqLSz0XdO8QBFQUe2kazJWQ0dHf6+LqkdWRahDpFVOnsIcrI5ALP9mQ
vtUyCU1deyzjtFl/OStZQM+5xLM+pguKhgcC6zuJK5UpJ6V+VlQvvjBqP+OXEs5kjPQAmLvE9xXM
pWngU7pAH97slGSgZAE38Upi3z1nNzbvrmfbVabbK/RryTzSvBj73HL/4+WC2O+jkjaemdvjc15M
YCOi63kXz+EhAmc4WgiN/igFtNodUUBTr2dZOjy8YFz/kvnVi1/qz5j+K4Drshlo+FwArZD5URRY
iiIJDgLh+QbXFX40EJWN3tyIEaceNqWuKInHMmroicJgK64PYBhMB3ywXJ6qiGkHRdMQMjVviq/c
bN9q4j9v8gfWBINZG2F9ghqFMcLl9CZQyI288TAtWHRfUj5wW/fOOU4fUfyna3hXJsn5DFCd+sNh
JR/lQsxGBTCb0pMyDiWr7qdMKUPD3F3LspZICHpk6VLwY7hX444aqr9hyXGb+42r42l64gWmsckj
QJbTqc/axT67K+d5QtHwWcDwgzKvyg5UBCe3JIbkrMCVvz96vnJ9PEGbwbrbC1eV7Io3aqBMEcwH
k9yllZD8gi7IWyNH+H2ASAEZr5udttHl4lFbyJTAdtpe63AskMrfQq+zfQEjdVae/EHLkrb9Ug+a
surQlQm/z2Hv6M5g9TtyO0SAiA6/e/Y2bsPVPydO1JV39050mald39VQdJ04tbQqgQX7tzg8h+JK
DFL8eguumQJviWlIX+8+wr69zKfZKBFP7E1i9ocs20EhS6LFtnphbmg/B0WktKPOXlZqyIOyw6R1
KPzSwPcUfYGyy7Hp6t1J0KBQayx5O2f+JLOIWi3XLHVDQQgrXhucXgawXmNTx3nEs+6tJqQSrIEt
bmkMawPFNOHNuL89EmI+lpCot3Y+DifWZwb+U6iqYhD+Wg8hfKERLwvnyN9NXzOpEogzeyeUOGEM
rh4mNedwyDwDdJp8if+dQhSaMBtzL4fQN2kLjMP8gEU1gIQCxvXbp1r7IEWPM+lRAezjdxXMLRaS
yoS+ZgdIbJvdi+V76BZesf+dO25RUdTGltOgkEXsGXjLlVTy+StWykEeN0RTI0M+aEaScSYTzt1/
kAVjnsNZZxJ3aUrbzV2cN4nUM/KZDlEP8o3whOK5mzRrDI9oWu95DZRCTs+kn5QUjqnqHQTA0P+u
henKG80n3mvuv5aHuFLZimQG/nCQGkPWhGrn/NPWnFVVAph14p1C7dOq5LB8NJerwUWgJHYq4KIQ
HO0YyP26XcHvYRudYWxRHjQTFMnXMmcIBZPcogegNlrRaEJ6HLa62X6BzQ2cMCyu8iRonhw0tx9K
Rm/eSRGUk/bBFZEXbXZvPWls8g8aatmsjpNrfLShjpjFiyNHvDBM+r/qSun5f8qyEIDffXxTtXKv
t2c090JbNRSY3BBr3bCoDkK5CcQKG+tAIdEXIRIxDx/EOGVNd7eIHJ51BYjE29ILZDp0Om5KGnKX
PSBOjDhlIgVQRqJGf2RnvdLbvunpXI7jiF9FBj2ZjaITd9pNGlRhM2n06ObRBGa8zckDAkx3KYEf
VdwLazDz6dAI9N91Dd4TUE+rhH+InBfPMzUedd+jl1o1T7h4FWoN770pWU43YHDvvsKnrZB4GlfI
ln8+QmOhFH8XkNb12DmzVyrkZbEj3if+2tLAEtCHASY1Ll6ULDufAhUDuDmUSGNbateNN+Czdfqp
v6DanpBUToiKT9FbRjMihRci4N4+5lLAY80WEyjmsvZgt1ZgddX9RxQQojQn8xLFMyMx1ISdL4oT
og1aNUjR7ipzLZeJw8HB/CsOmV1kR7dzkc9UYWryKt/CJU5Jpe0mOBmjUungNYhW7xL4ICcKhj6o
B2lmZEP1yJkleYA195O2UdCTH4svGEyuYZ1jXEn2tFhgAMk8opQq5/msVJHsxjkCFIeyqQjpy8sT
aP21ApSgbN06nAWSCyx8bDE2MV1ouSqKvr8xI0IY/aUqz1+UEl0atfb1YnqKgfoRvBOoM8vEoPza
mO9QlJNjwb/11CyxmIg8/xXvY1psHsf3i6o8/9yPy7S0udvYyrbxlieHuR2CBEq39ws0mnnSgJQ5
qhdMYAi7+Ia2feF+yRIzkUPDZJhBDZy1zlLKoYzL4Xu/nQFeSb7EV+90fl5kbu6qSEQN1eRLihBD
5g33DSVDvvdRMwTL8FSPR/EKOzowj+jFXfxWvmwvK1bPUiDTHvRvq7uXQ5pNCCjEmOXvsGa1GnKM
BX/ztbWgFyynKK8/nMx5KoLJ33LwqMvPdfcLyiPe3N0a/OugSNCRCKHfJOPTrtuMl14S2uLseTVm
i74yWQf7q8abQNZFrziOsHx0mJDsl0xY9ICpPiOnPRGAhUi/Ib4ok8BNIHj+178aiRc4DIgybsS0
WSZuk3FlAwpPKYicpOep5c5du+1IPr/IOCPQfbsYLsSk0rAMtWqXTA1rsKA9uzs64HENawPMmZcF
hLFOICKmqNQym+SdSkH3165V2R344EEzpxoTfMh7mBvTPvIl9cAbrUjlzzsz5VZql6YOYGlbe/Fz
P7I8F5PR7DEY1Gc3J4a7HlaZbaB23jenG7XeH9sYlkJbECaSih7IDe+mgUHysG6XBd3waFtOCuRN
3nmuScJjkW7rispwvOCb+TJkQXlBH536/ubAzmyYI6zJvY49K//dfx4PyAyjqREh/oNhoriUmOXm
LkhsddWlWUudjK8aF2n3z4mFNquZpveCBLJ9v178KCYmT/v1gbiasnxybOMzAz0mOCBanzCk8iED
XaKRK/3IHGFytiyqR4AYAyocPcPoHaezxPLDg6Q+kIwevOcJrAT4rDSm2MObZNbFKqKcbAro+1/n
Oq+TFfhge1NKOiQeLHtG8p+X8BZ2GbYMOljpvMZ//+gk+9H/iSZFjI/83SK1Crnc/fQ0m0j0AkKp
GlIX+Cjt1yB3hN0UQ1UB0hqH7DPMlcdBHPGjJfdMv/HEfLy9WKwRDIe7PPstxn4Ah6cMwsW8UaW+
milnOYBIQNyPeLA1a5SSaBicdD45i5IwCF1mxtPWEYqviWu/49/t9bVVjJ+ca9+LSoTO4/xDb2MV
z6iflDF0LLnjIMFZnOBESHy1Cgl4MKhgHI6y5g/MM0PGk7TxQNJGL8h7t14q046uB+dYr8O1Sr7A
xQVK0VrX2SwOXQV6oAl/uyvKIbsRNVkf1qgIaGBCJxmss3/ofammMe9TG0bUdivvMmE5+UgLWK3F
waC7VuLMjxt8EoAYeKNd3IfmdbmckfPOP2yhc917i7peWyWX0MhRWuyllTGSa9cPZdoucyKcV0HA
LMi+qosWeEjlAn41V3esHzHc/bKY+zLqGSBEOkWqZeY+5J/tY1RYpFbZIzPD3xtyC2NvqJKTUAEj
qIEfLvAijzVBF0C4W6EkK/r/tKgSz+6IBPFIcLDRyy59Zc+opsr+z3W35OLucWGNIdSCztylS+P8
hfurPqK751xMj6d6Rt0yh5D0HuywWE38ELQWXspLumwdZXUxLq6+ayT1dGkzOrFP0xwLxRZfmUC3
wX3rVMAz72Qdeema7qMtDt8/5AY2XyW5MfDNywXZQQNVUgi9I0Eysgt13fw6TJbe2txueIn2Mf5y
0YQhVSC0dkyPNpQJqis6n6SMsVg4JGhTSa7uKgIVPB2i6cflFcWWaWRple1w/BsKo1SSVPXVhNM5
Prp/hER6BRiOWIvWjZ4WOT7lZAJJ/BnfuhuP01uXzP3RW3IceAZobq66AbC/19n0Vw4iNT4w2WYA
CyyYWi0HvE0zcb9mBT1CNjkPWrCKGqIY3FQvjq4O1KyBlS9K4/n+eyCNVmkv1uGFEh5lQonhLOMt
Y0gdRYKO7nGiasj17EkHfVKisJhv2RYhT7F/n+14CAvLCvvGRCNvYRuic3wvaR8NJEtIw+x9zg4Z
tSANtMx1XipV8aSLWhZhXG/+B0TErE+yUar8tKleRIsx2bOvTHRipj5ZR1LVbEVVel5xtQ3MEhZr
0kLBMddmlbtpsZrhcLCVCfc/kM9Ir6t62EnR6dBIoOB9cc9XIcbRGDAyivQk17cocTNeD/SuFi/q
rTPwooZfR89TdMYzYU7QdejzbyPzJJC1QQ2S3TlpiAes7wPdOFGCKUgvmwdNS0K8OpxNWmu+ZIjC
6OTskgPlGyJZ0e1tN3o5cEu8m8Rz/fJmT7nqnILYH7fasswYXXRZWIYkuaVRnI4CEoXwMN+Rj4kq
e7r8H6Plw6nQi3Cptf+f52YPboX2qAVXKCasNcI7xA0bEBAqJ8HS60O9pf0S2j3ejvmO2Iusz6V+
oYL52qgQ4bqv5IBPe7GxL4irgSB0oTR2tFXjDCPtCVqgBT90M87hOjapp9tHcFVD00HI+LUe0e/Y
qXm6KyiawDL/aSklP1iYmPyqyqbGzjw70cpt1np3PJyDM7e+Z3s9k2jkadSoT/h1293roD3/4Aj1
URop81TrkRwDocUNzRpVcwu6zNgMwMIxx27cfmqYBztlo1iL3jrya7I1EBpFF4OLa4QO3qciBc37
hG69eKynirfmXax9+ebFjFrXqJtmGvGT7EPOkVWYCaeW68nrDC+BIZ4kV4BYpT00p6EGW4mExDqF
3ep6b4n7zoJY3tFf1qllonVDCLdx/54Gcwap73RIa0ru892Qcp/QjWEXQ0/w1OR5JX5/hGBioqXc
KF5b8BTAMgl2oct0S6rsD/5SbP9X0N2jIw3oI/VZZLLDR4KgVVQZiwM7ExKJyC53c8IDGk4ExhW2
QwSxd3hgKMTKPZEL5tCzPc4x6wxoOwxfRHxmiNHhm8YyRf90K4365wiObz4phzWOOVt9IcrzoA+B
qQMcoUch+gc7/RRRqYfPiD4ovEMbs6zkIB3Iv0dffuthy278fkEKA30teB9b2y+ia6fyvcLOURKS
ZP6VvZREavSQhb5TzxLI70qzvLWXwZW2H2P7g5jfgr9sFrvK0D+6s+K/M+r8SSX4nu0rGbNDnLIb
l6l4TQDzjNQtRz2aCtfHkQqbaVQiEe0y3pjSTZNkZQ7KvFSckqnV1lyM2qsFShlLpEXOG8aj3SoN
5OV6p1p8K8mU5GDptagOMU6H+NVoZKVEISmR9mm1tlS81m/++7IdrX9PlLNjdYsb70JWE6VgZKqW
fCYhxaTqp3WlSOliGOYwbmj3nHpH5HtfyG1Lt6A9pRQwM5fAKtTlJP/7klr8XRmnghA7liZsOhiw
tanr0yoDV3ze/5umVvO8vPXWeW7Dd2+hrrkjpoMJwPM9xWfY+/UQmm3J8f5L1DBQC3q+WmWS5Xkl
QHnTv/Euk8JZ3gYcPDNwnLnhD7b2J5XqAezUEPoJe+R0yWFhLSxFc40JWcoicl0HsyonFnRgl1Bl
xHMkE9WDKb+NWaWMV2LKnTY/fm8eNGpyoK1DhbOK/n/USthA6mqAcNULCTxpdYIVeYkCdMiSM/oC
m88D/6K8PHbtNO7d/nltrhoUryZ19spfa3UQBhUqqeJmZTQKlHXc72OWBbqgIEd67DjLEPj6+MDH
/3M5WfQd+bbfx6gYoTp74uz5bKsZmtIz8JzxweDjiQBuSf/dyB+K3zwOtrpa8jrpbl1g1vxJbPy1
xEt7tc12YKtpZ60XBsG75I9gDvjyWO3KE1MmPlqwLzED/qgp41nPJu7F8By8GhTSh/U7m1KW+Hvi
G6b3f7ISQTGmnEkg+z2oz3IyH8qOK+rc+irUlj2llAeOR69JW9TbZHmPtt19RKTUg57iK0MwTiEo
SKcUN2oLqVBkw0NZrRyATIbMyDso7a3eIaz9qGt88VDBjPXjvE8KONtAp3LAOGxBODkJioSJbrq5
GYbo4loy5rtzyYtPlOP2BQ+eh03tJbBzFwof7gTV9Z+XaFgDKHfENl91lfLqwnXmzyf/+LDMp/it
wCA+hhO86zJj2kaIvh7PaYO4ixhi+xEnehetqWoS1+aoLBlyrUgPGmrTaqP5R5mLLnYUVREDZhXj
rEy9fGwgHt8K0ZAMoTKRrepI5wmnqZyHByPdvVI593VJUMOPtafl5M4uykfXIRBBZcI+/nSxxIsR
CHZQetd/6tnJkFb7KhU0Zf/KZwNELP5qSVUs0v+C/RACURhGUnXodTRisXi3OFovuxsuYoXN7Ayq
xa86ydLLfbOrM8AF/8f9M2KZwWr/gMm9sVVwxWFRnQLe2ZG1s7zCP/as1eM1+7ubH/ludvFh1TWm
nTjyxoH/VRcxJXYO/5cmY6/FNcwwzi7WmDGq4leblst+zdillrF2CPvLfMGiMRujWKZtCHdlfO0X
0nrFqdyQh6ceJq5MeC8URvYoVYfwB3WoBc/gZToUemhl8NYHe3HifCRgiA88nY8CJ926S11pCMKc
jNy4rlXglL7bPajMAveORZQmfnpKPZOheevw/5TldL32Z3NyfpcdPPPK/Mn/vnNVkv8qXxZC4Fu5
5YYFWOYHHPMRdT13Y6780NSibrquk1sjxLVfvZwEggTQUk//zIDhwGm6PvZ1pcculg0tbkFiCvir
jB9umQRQAS+2pCrxAWxud1moXz4JSr4NRSeEaobK114FyA8RhECxP8d2kJrEyYKMCp/AafAtYsK5
qHDCZI43RXfXPBM5HBsde9xBFJa4gh9DqUfJOAsacgDxEXQuEvR8WceLhhYzk9kqlqABguYP1k8h
HAYdoxUEnAsDe/stXndc27HtN0FpkADuqqzanSas4mAoZJXo6pnCMA0tmyRcYMN9W6AclaMkvNTu
R4sx/XjUIPHTXRI/C0RUO0nzjvNmVzYfrszxqDNDEcc0OwNpypb2u+PuIPjyCgv9qLmCh/aSnGAv
RDCVELp8YhdA/tXjUANPJmKqjD9X+ZUzmVD4AC78T1k+WOzNpY1XMSGb0vL9qEyMC7Lxzb3Oqe+F
3/d3Rm1Ud14O2rLRh5qEwtrXmsesw9xYjarELHBOABHS6ElW7mipkgxMvDhG86lHsF244Q3loPq5
L5JGThKCQdmIz7gK6Pcuh6dTPbQRxYH9OIs3tGYsXxapEYU9rAydpxWhZa1ooZOHl8ku1IDcWciV
RDQPF7Qoc6QvVtSjMDLeh7Zt3Yat2hJ83/QB1QeKxsn+Hiey5kGqSkhUreNmmDw+1gbwIu8I2HGW
MGIiyVyIExZ74MQIiZlXnCetBb+5t/9mslt6D5eRYPXysCysknGoqh47K8kZckAyKZcJSa+2XURL
c6QZfb9cI5QB2NwvInFlImN5h1HnN4aRWjU21RaOrMda03YjnO5HP3M7V0ihMiWvc+qxt/GqIorH
8Jeb/kRqop4c6zhtKCvxm7pjZgmsm9wEWxA7JxlviVKs+BSnHegh5Y1iLiGNcaEBQuD++ZlNiFFN
0b4H1cvj/NjIuJlCq8RXbonBtgmrS+VnLFVqzcKN1MRQV3aj+DyNN0vkb+DrxJrHNfabrbIT8vgV
AhVrf28RhR3vucs3QNc//YRJboGKpDge9K00xH3G3cgoNxRhQQQANnGlhAetJSBDhKtfqX/UV42P
zUumdpJBm6+THCmuK3/IryqpqEdCh2uufAqM1c4vlmlqxdg0HgAFmJ/tUllygHrxzlFDVeIHQRGo
Fe+wLEAUihubJIApvhbWvw49jXkEK2CuVXQLcFXWXni3BbpyJnPLYcXGIU9PEbn5THwR7IkccVa/
SY+WPIQ5LAt4ci6FtH/ciQreqlZZqP8RqoTE60O/+XULNEQ3ANpy4x9woaLAudrKqUtv+Tsq/XkL
2S2l9Lqe1nQBfq/qHJ9ssYM/j8sj395ODwKfQTkQJGQAYF6Cyk/UphOAzdha9n2B2nxlgp/AygUg
20XKd/YEir344TBoyBAdn5YEWLg9tgSJxRAHEVZfCR/qn9deMjRklWxvmlaLgivz1w0mz2I0nLFG
iVtJT/P68O41EmyrjU2NlmO5ewiYwAPV9z+BaO5spEAjbdfYlZiw1w//rvx1PppocwmPWlvFGkFJ
jV8I5vm24PnLq3ZlujQ+34shIRQKewQoFr+3FhpMO2FJ411I9wAK/1XSHlvOcBxdmIJgpYq7VTmF
5l/pVY9/vNMAAVZb+wZl8WGaMn7RMJfMKe7X5qHioWJ9kfZV3EKBbZJWcV21uIz9YlevOGVdz9SX
3QjcKJT22+Wd8ZNNudWLTp7h3vSHqli6HecIUY9WzpUxGKTTpbuY5lNIAKs//nxkX9k5bKnBkkuq
rdsBCHiP4nY28iDoxTf1ElxOUz2ta64I35jk9Lgo1UpjF8CD1SUpi6/AHx/8gMfSy98PcDjn49yL
HflDuOd0mqvUCreg66/pSD6Sk+oFdpsEyaUw+YJDtZX/IdryUUWTmHgUB/8dSPkCVcr5ymtTCZju
XicAB0TciiLBBqZ8VjkXUHjhKLAgpbQ1lqd8WU1v2eGorBEZzI2qC8X6zfNMvlrH84X61sHonMTP
HyPq9eHcD6l0jVwy6gQvYJawcrullMWg0pDEEAKcud0Mc7KO+sTxqsydqigrBq/lKM5BxTwsKS2s
DrSMIgEOfYZy9YosDop/dN0XMMf4LF4HG1a0bBUUzQbBrJgVud57o/i9mWnF5JQxiJl+VmAatYnL
SAGej5awtfGtK42+ipiE5kwSnCoD5ze3sBvDn8mlMZXxTy8PmKtXANSSBH62jC5uhaizpcxtvUVn
sGyvNISYEYdC7pw0O3QYfE6pp939hUbj8qFO5VDRr5guX9DRk8c3GAPteh3+pDfGC/WZt0c0z3eL
dxwdyMLNO9Pez2CPv5Us2njrRuVYxskLW0zrBc2x6EzfLT7ae2fkri2MhY9GamCBWpHlmb4/PKij
q87IMAIrB2nU0FkRwdlyqq+rJCdTZhkWxgCHL/HIaf5e1gTnX3vvXziHjXGWb3YJa9AQTZTq+mF5
zgX5tKGPaxOsauBUrOfaZ/Eh8ti84/URJijnIvgiQAtx8r8KaD0BLFlhR7oYgGhZqHDN+cEKUGpy
nSURf2cNwN2nyPHbijQ+8WnTUIPM/hDxUUOdtlbyOMpuHipayBu4m6WigfS3UOblP+rEXJX956cz
pvuw19uYIPZ9NAXcowEfbFKjMhn9C1gkSDFvKDoQyvOjpCXf0nMU//A8WsAArq7S/Mowun25cQwV
mIuxtzP2/cEL0aj9D4zGMwl79uNEj4xH2ZBgaUtuHlJ0/IHOE7gsXyHCQFRyUXZ752ViT0R2FcRY
uLdur1yqThy5P1N92rbaYQNh0MJGZ2OJwL2JGP0qKp0+4EYj48RzLBUBsEqi7yQmFwj/lQiN6U2+
6Fx/NazF2t64DFW/XFRgCakT12wF7t3Vdwrkh39oa6HTdh0p5Ljd/7GC42IQVJdCAhUX/mTEvILO
v3TT6XJfdPQXRklPOU+X3i38zGE0JBJZKxq8k4vnYnaE/cPZHa5dpPwWB1uxyoAg6iUbMez/pOmt
cqbXscEXEJp8lOGDPjVCFpzCxrGvdxx0Z0hb9YpeHN6RpXUzVN4yvn9mIOel9v8jXqOyKRQIRQxW
0Y2oTOKBdfrRuM1y0RP5lW1TiIkNf9uovg+qrFu/W266mpT5Mip2MYlxvDk6KZSsdP9p2OqJ9ymE
paezBHNjIQSKMXBcdIPxDCoxF+SWKf1MQC/Ayd9bZz0p5q0lTPjhFiSXiRhTncaWW1+WJUajw8h6
Au7IccmqPepDESXvw9KXgmiNfuypsztaONWOWKo33tQC39vVi4rBLJyqxLq4KfKbDcHSH1g/9arn
CxPv2c+35VyNlJzDk2LicI/XgD28jR30A6EsMgI6XCnubColB8XutHMo3MlQLEgCAmOJt2kYZyJ8
ESmgdgbYBRZmmt3ppLNLyus8Qt27YLwU5glOiBINE4xJZV/FOl6TqWNiJeeIIyzyLEIUkFI8xDTx
aNNosGffHJBBUdiHvJmo4qUyzF17KhRgOKOc3RPl2Q0P1N/zxB/qN8qbnyj2/kj99JtRRdhNkrhz
Dj3h8SbLrvXlay4Rn5EOA3FdUmooZSjdV6m0iDBp301961k2ijxaFjzvvH4q/wHHZ8TLdsA30uzT
7/P5f9diiPZFDbvbe+AlXBRmulDiOqxdJF3QUzpHP9XB7XT/l25cg9wZz6JN1NuUnaBGMQIQ4VsC
cgSFW35C/7xIxf3rp+hNYAGN3NQSGFbs26ck/A4WL6Iy91Zx4ufxbZilT6BerONDFIZHBnPlGPpO
h3itZ/23ymgVIWTVQsGaJl1xzYWg+DjJBxq3JsKHcLde+Jk90OLGgpPSDSUmsIqERxMQPFJMpuYS
wU4HA2fNt9TBazC5r7qGRIGpB9SIVuD5Aq/kdiyPnGiakZEfq/aclhinNDk6+iFTJCLooF1oFG7n
d3DyiKDjEKUiGuFlnLjy3zVOul17p+HMatUA1fnbUWuTl55f3375Spw+yVCsO4kAQfEXHFa45mFx
vXqbgRgoG3+eB1YwY8XJ1PhIV4G9pg8pFwztgysmipSOZRrHkWTLWtL6QpdEfxSkuH73VuE55+lJ
YCqmXOVtIv65f8nw15t23xeY15UDDqFtUZEphjCP2++5Nf4YJpersAunFee1iiTZ96LUQOCuPUow
HxTVSrslpqqYDocqoBalrAVlGhrQq3xKTsoDuyzQC2O2wvjvcjd7K4M5sJTqAnQVY7vfs9rlGBSP
/W5lgezcbyxhiXiS+drjj08UoUnpnulzd2Rx+gvHHCbU31xaTFhGBmW4sSwMVJvUtZlCUSZx4WKm
Y+Nd0ukTlmGJUPya2WOVNnKQks/dbGhGFw8EPru+VuGDHa+WOErfxv74GzGDA0DVN2MSJVeYAbXU
Cx+ffEWMabVEr/H5Bojtv4Exl9/WQuw45GLVO3d9HbgzQ8R8A8uTQkQEgn05dvgdlhtk/tHZnCuv
AKXHE0WKKH5JFXi9H92f4cKMSp8M91PlxTqvdruZnLoQXcjP0Z+iMhWABtBNMSrxeOYGzetjmdhh
SSJ9cBqLzngDcZAUC3SCfJkHDJotSLx9o4cdXFM7dQPpxwmZ++L2jV1N63PS6vk1Y0+W+a53GUvK
tUNqJuMzdrL4l9Vz+BfKberiW6mB/yEhQpAQA7yPszju3I00k8hNe88AZzAM/3QhoLLHBjC3k2tK
oT8TYx690BwLJ0jW8yQ0RJewWVqGo576uu/SPGlGYU4wmLmcFqZ1kzw2cWv9XsFobbEIAhSIBb6c
U2Ok2N8YsVoPkngHX0m1CcJuddHNdGaeYMcxs3vyskrUvoOSjPjdChvLmEpywYyPiAm61Y5crrsl
zLeAA1Sbm3v9ixAQeYmqG93i3aBbWMR5IQS1VclNFNO3WX0wzgMw5/FEkRFDCEQbRCJfBuz+rwLN
36L7TpJVtPbrNN1Ldiu/Gy1qBu3cy3vr3UvY9melwOjEVnOLpJZdV1QwbDL9keuxOd7syiXZ/dRT
FaBAOfOxHld6s5FIQtqiXMqCHD0xCtdC0hL3AcdcQcgKG4L9BMt9kX7A1ZRt7nRVO2GzHgRNe2kj
t5LjBtdAVw/vow5OjxB+l7bM8KyJ1L9v37N+Kp4k7YmWuLGNVJYHwvMI733KeX0p9W+3TNaCYhyE
eetovawyERdpTXmEfUQhlgDvAI/SokusfxGVgm49zPelIB46iwWkMi5F0qAGN5ootxwKY+pYKGgM
pCcD9ZkDMPKJ07I1vqjbGnEQ+AyCrK8tK+8VDtzIdSr1uPJ75Ex9MbBarZ3ELPc2UNKeeb/2qYY1
ibT3GGqBXseLoHianuQP16hR6U4DVDOYz86qBBR+5xlkhXRCGkwOzmyiTFyOcftoz7rk61qqsSgv
MiU14+MSXUAwp3bBWD51exeOe0Ds8zfaCwd0scJLz966vMbrqSnbDT8YkOdJHW4mMOdMH0CPtsXH
pSdSNf09RIuSlAcXdn/JJoL6B9MmCk22X5GVJ5ExIb/cmWelxBiIu/uhgNF9pKZwSf8d3ZXpxCrr
y5Glt302zouu8jbR7ud4hfMIp7jyaXBPfUH2tnZdNl+n2JSx95K625LFDdrciq0z28ZvHQxip31V
jDcPIVNdaBfCxZQUJCTbbdIePUNsDKYfa6fBJc4oL6uIaXgf5T5o1jmA6Kp8t+1S+A7JUnCTQ0cm
jloPOts3JgosSvi8P0Qx07jg+fOX5spbMQHZUCaIphXASz3KA47k6X1SHvzkHoJXRzXuZAHMg1Ve
ZiDowpKMkrwfkdyCP2AoPXGYBCh5S13fxPH1caJcS9BgSm0hxoKBP1/CBS826ygfa0MDTNyTTj1B
pCrFiJcYLFJpXOaXy2OR/MEcbuHOAl8UKT9grHZ630kkvPaBUzaQbV62K8yv9Gj7upZyBkELP/3w
1o20PntUUgnynaKTtNAIuL7lrF3CKobZJ7sgXt4Md431GEpY9k6Nao4DOfwWbqPocDM7TYITOBGJ
KueBLbTNrszpyysNGehXBzDDsH2gNsu1JIP1rtlnE1wGWSuAeEorAcrcjXH/7MayrGjNb40vJD18
c2CJ3NNt8r8Yly3puX01YwCh0Xu+p8Lz3ulbiY23NdV1bqTbYR5GY8rmP8DoIoBkvOUAilys9OaA
awowqTbFBAa2IjjGxJ1vtmoBwUucxCaQ+cK4Fzzm0iB/ECIuafcAl4Y9sUuy5LaM1M8PuBCN44u6
2RsgFBah7lQwI+dAQn6XKjh5EbvYK7u/cT0tdEMNlezfMyAiihQYBuSbAv7vhD2uu7Z9fFGIBRxq
YigyLWU6lJtMrCj2b/+HWYEHvKhqMikAxtNAPUx+ksHA8XXt2/cS6Ro46e0FAiOmq+1FiyksV4Qu
s12J28pLDGgzATAzZSOGGZFveVNEMHQSeOng9t+dLbVXVjgI93o/G5PFROuT0voz7KIFZx15R/az
7AcY7U7RUvhSj09BJXA7yo0rnkKRWyxe+7h6TTZYy0eSg84xU4McP2l4/fqv2WUGnXRZgIpX58b2
73qgck4pLazMC0UrQnIyfwx8EqJXXy/Baw0iopU8Ngnci+gXl2fsH2CoakKRif9gdgU0KuKtbf13
1dszRreLD9yDE0kToq7OBZjxxPQDZ+6QA7Z0ny9OtBr7VPsXaorq0zLTdL59gOOrLY6FKBEnPrEu
e4dQtLrpF0W06LPw1a6udUbmr+DgumB/SuD8vTnAwsDNow32JA3Z54miVv+sKpePbVuUeit2tpWC
1O7K9fXg4G20RUwHxTn2c3CTDNtYa+HTaklM/gc9174OvOTTNN2wOMTF3fUxANU6FfGrqfYhrftI
eE1QRinfv1/zCAHcqE1en+QXGJV3KX7KpbsmO7Voe40L2s1WX9eWCA0M72kfjwSH6opoEnGHRxHQ
UIXxe4Y4IMGPNCOLw/9PXLfLuPf/94fmDpciA+Egy59s0ukVRtfPa/8OFqFePcvdoDXpkodkoZJX
aX/Br70Z0saXlmmyEhQYRm7IRhXGT87eMhZxtCMtsF8RvOKkPnoAEhSMGESQByH1jjbe73SxHn6f
DSbDn6w4QV3V6i4txcOND0B5KNiC+iuE/eoHFjpKjWDe8djyMbO5INZ10lBNrxiJGVrrc81W8oHR
58Vs6HPEV9HlQx0+qJkUZAcGTWOdHDcnvjBPWmm6lUqaMkZb8AVkrtlxX16r3ke/8JimpGXtR+wP
NvljoeQ66bqTYtwnbLllTod7vg2bTfw7/Sv0MMKbLihP5bSWO407yaC7/Lft9JyWku9kNAPcbNSN
gi5BUQbpZs+JLFUvO+0siHBUQDhUYVqcCRlKQapkmqr3LOMEiHLag9YMCYOCBZbt5r7taORt2uQ9
gscg0yp8UpfBWK4j9y1SHBrWs60EzIiWjyyAit3oz4U1SoPV66UMibaGilpYRoQUP3S9GLJI56YQ
pPwtq0xk2yvbyCPs5Y86ifSMhfIEu9twW41v6PpikZE40G5OMIOIUcATqZ6zVnAYuMoYzpFdysos
Pi3y9Uvn9u1i+nju/1sfpUi8vgw3PSLlNacfgQx3qAT2VUuwYkasmBDiCPSv16PtScIxyqfTZ7nt
psPAzygXj0OkPxEf8XqU8EO12mIdGWhwhKoqSV5e+f2gD1+sW4731CuHGzMAY3gNezvR3Yk30BQT
nrpXD4TAPX5gIxNgMS2VnN2xSsPiA3FT0z0dYo4WsoPnqBXFKE6BGPLUeij7feLGrkgR3o0xCncY
V64sN/AJ7m+ILfIGD4+yVWZMJcXg8j8L82Xe4lXuDqoRPylaOAnzhkMb5xOW5ZivvDaThCqfmYrC
lozw2fuHabdhazKgJzdWkFrUb38D68VBzCVyFdP8I0PjMNzGxDjtUEP0idYmQA1AYA3n9vRAZVIr
pv7M2XUhgbGEYNr8IEvFxUwdR5Cia84R5UYy6mWDRqYtEqinRXA7ipbHteRUrgKCNTkflS5fVLja
1XOZsmMapqSP3GurVmkpZA4uYVMtxk51M8HQrZE+PLaTQk05H4BShRY+9uSUEbzojvW+x5yQLVh9
p8cWkjncxrratl6lgGYBf6PvJm1H8bewgdKvHpxf6KRFrEGOOyiJUdU39oIbPwA3ujklMwdVlV5+
GGVIR0N2mHmda29rhVE/LB90QZPbHkpAs1O8ITRJ9VX8QlNaO8qc5HOK3W8SnNvfeE8AvJ3LwSc2
xc7NSc7zaLuK+kji1APfzbFkG9GqMovZCc4nh4aN7bOOUoyV0qkBhQfk539KE/XpafykjqVKrjCM
BvBajkTKdk0k0jVmEkuVGzrH9PKScK3ek57WGZhcQ5RsLQTM+iD+HjrVSHsICtjq8taidXpYJfEn
FqVpIUZvYd6BDL+qIwZIU0tgLIOHy1hBs00tB+tggnp4i+esccm/l7TA24CfNlfHJxy+Q391jqcx
ILxwoohM6uv9FomZcQNU5yHNjEvzT5PHZZeBzu0cdjP5RdMFQOZRIqolCXk71T8ECCS2ryeepce1
QQQgiXSMTVzk89HPrga0y5gxGyUCXe4UDnu2dxrMERBEzKgB48cCaW4+qf92Aa256F/G2e1hH9Vz
YVHbv7a7jkemOlskKszZsrDzTGDo33S9D9WV8uAAaBSoq2Yd2eiCEbzoc+SBzmBYMh9LHHiBK/u2
RW3eA1EIunTrpGemHV/x+N2iY9IyLHXJe9upe4akuT5cEweAukSuM+3gqcLLfO+KzGE8uTGdU4/f
kVpuauIuzg1QEVSpx3LrqQBWhRZJfTSnrqUAH/WDC87AJOarRFhA3WiU9OvUVyPMjrjzLN5fxmUL
n9+EYpGGK1eDEM9q/N7C8xumEP/QHHlnhK7VUwDjOKFdxBUbszHkkmdZ2/vt7UXpnN48ZbYxp8j8
jYY91PyG+e3rUECjh1n3JE+yYGySCt1El4ALwBGD2Z1MB+Ln+A+sL1/iwX7+5TwTVplt/DxfZ1AK
e6k9XBmt817Ulyf+IOLmti73ONaKKxTqRAo+isRXjMCj6dr7wjme3ZB5yXYVJgnF1a9LCjwaVCkf
+wYznmy0bRpTALmIupKUcTHJrh+OIIie25Rm/IIMoBtC1pzlgJ8GUr53+cMZSWN2GOTDIB/v7adX
0z1P++OqJTqUyYp7auCmdXCItWN+JmylVj14ekE7GmBgLmPq4PTz7/IgU/q5rmXm+TTAz3t9FcXx
tP9DMRYY4+sH2aqOCvHgQGWggRA/RkBsifd9WOTa0WBMGJMtfLJ5ZKW/Piw9Wmoi0tWTCAHmZykd
jSHOtxgMxuxXnEzAFyhhH6fenfrQQeFurBnuOI9kgBUOZvdIfqFwBiCWM9FhSfbqHLmKEq1WPbPR
bNiznap/9q6K8rOyJoXtjmnIcRnO+H/ENRQ3penW5HMe+riqLv+J/ssa3EUQYVytJa6GsJRLNWUO
5gU7l8NpFrG7T0BWwBwzVZcrfQlpozSPkyfcqCTRg/Q5w55VEFMMRF/qQf6CCLOhmv0IbEOhEeQe
Iu44rgLqfCct1f55qD535xzgg6FyTw0QhJPjqGY7U6yfVl6bU7hBwBaIBI0Avu94Fg54eOlhIctp
8uzJjfIDxiwiTn57we7n6fhl9g4WP9ZclYZHSwe7ce9cd8yTDc/9n5rmhVH+1OOeI+jauPhX5iEu
0RkzoDJWvcg6S8Vp+uEf8CowW877Svo1I1ym5ZCEdkRIxOIRGqCXnrswN/PnpbfqX8BG3nimqs/k
O0qP9/0waUF4GvU+c+sUsi9Ab7JBxyMtJmp0F/vbj416Uug/7+sOszQzxuI7VlgPLOc5JHYE5Xxz
JZPnfAjxjS5Z8JFkMNXlbsYTWb1OARpaFcoAcpXrCb0Zac8cSdzHbwoxxJ34QEgce9UvzdfPY0gb
AsYmcbRyfI8S7jb1rf0HfXvtBWr4aWQztNnm9QhlnMWBHuAXqQ2GwS5wK/KAZS0PoXBFcmqHbzbl
d4lHEO379ZUT+vZ5MlYbGk2GjsgvsO3xK2prJVWBPDdFE5tUvUR2E9DB+vySx4q8Z8upMdYrQlyL
oOIGIxKAoNNfXKW4LKrpVTrv92AuixrchfxtBZyVgIzwDz1wo5rhDxkQktfcVoL35LKt1l+f/+5T
ly11Z49UKmEtJ2/KRmpJTJtga3eUnn3tTvWlx1vBLFE3EVdDi+JSVsdOQJUu0d3mRiurflTEFg8s
+4QA8BsOWRnBeJKc8wd6OzDNYOEaa+s9kNHQGxjhONRPl2InY5jrsvqdSKbiyYX4CZ0eIJyl0ejd
ONqs2IBomIWE5E5iuWcGj+f/fGawHrlQbHXRcBFX3wvwFr22PHfaoHFzGyj0bXSat1cgbzCkpF/A
yZTKkI3+bRpBInbPSs9WbYPqdjugCeo5cUwGviE+voH4sWJHwrLQpLZ2OZcW8yVNaUy1mzMkyj/p
DKKKPN9Rjwv9nRFMtMtbYX0GF5K/UIb88m/P7dfNDgJ4ci3N/Za8soKa7mbfoD6heiIJMtqyQOVG
aCrWZYRffb9pqdMG2gYo62pdMm32p0BSPG88GvoneiMGDJTe1eEgbjuBuk9qT7fddj2XAxnkKAJ/
3ArJEFI9ysCw6W/3/0sIVqvm6dOz7To3DSPWfLy1uY42aFOnUpvzqalpj/e1ePC/6X/fBljIQRtT
saCyPWUqo2J7G650v46OCuFkSmu5R8xWPKPYUzp7HPM7n5K3DRaar5mK2zHn3oe2alDsSN/5aQro
II6d/XecgqrRKkbFCvZ5wBoWmPUiw8MVXnafYkVdhoGuXbOQwMv4rO9dzW8WE522ubqkjP95CHaf
NPCifD/pgDRwoqMfq/sKsjbS0lWxEsWOG0L0dQCDReRCXJ2Ri5PFDsiNbGZ9VzZrvMcQqky1kqtV
fLkaTfmCIix9XJUP6U7VWSVfP6PmZ6Dxt2YNNFxFBuvJm7/6Lwl2N8vbik30D0IES58rUMNsp9dZ
EGiy5/GgM84AJ0bXYdm/uZHSENGrPgkS7D25I0nsDIhPhTuKL3dzgo+wdCvHk1+EP5/XVN1u3kzF
852SBwG7nKqu5Y1syMuCAf2GoUdHLxq//fvxXo/fXmUAgLykaYBj5B1TF+mEBEsnImKvMMahxGOB
Tfd9GJERU5J1U6+Yqq0gK+o/lJAVnp7zacjGe3dp4haOgnFIfRPwnN1RWnr0GRlhgm6cM4w/iEXO
8OgaejG7fHItEnyMYkvFyfVFqrPNKN7u9plz9fyPSncx4ndqvIn2mo7dPQ/GX5gz6VOpkipTDv6P
Rhyrlc49ruV/S/DYhsELQV5S0rx8WON/dN44CR6AAviL1jABMOU7cMDXJzLuqhDVhWsFRDHEJXsj
IRS3KNIazT/3gTo9lCZAP5jDlL6+JlxkdrL6soxi2bwhSlLAkc1EGm1wdsYQLZZWVHxE+ZhAdxa9
U0cFNDoJkNJde+32vtfgfsjjqq2gEkl6ziYz6T+Br4KkncSpcK2jUcDraQev5OliTeGI5M1AakmX
hRwrXT7sVmUZOjSjP3+k10ea8ZYCEElJSj9tDIYzEWzH+RzYZKDkkdH/PsOUZaEvoGHVyi6uRuk3
SacKuGr+2L9Q1YhTNBVx0FCqoTldETQRXFpwTHmoqQVD/x6mO+8/F1FZOvaONmRGt8F12cbH64Bm
YLlS2jmAkt7yyy2iPdJFd2A3zw5O5WzJz3ZEJlSLWKueheuV/ziukV4jmUArnV4ArOu+nJorVXEc
ZaTY8RMteGUJyc+jj6xF5DOMKsPeH2QL0C0yiNncgNqDRgpCXs7SHfof2fxdRHIR0ez4DiDgT1/D
i1i7k0frjgWFLRhHMwFEyxB12iWFUlbtZ0RSH6uePT9XhN06z7+rZWjVXo/dSlRStCZodADymF+9
Qv29ipvBt6R8o4R5wMFachAEgbRoYdUAXqhtSg4fx4B8atgHt+MRJ0MO2Dqz/5fdHVgNHPsN2eKU
rsNitePiE4VhwVAOBfNJN1aok8tM0NBh2DGS8YfVLT52smvSmrVrm98Nxz51bqk6w+dljTJNlRg8
uVNl0ciA+9WoU/JHHL6Ro+FyLHOtLXQK6vstFNSaxOrH7Tl3PT1Q0niEvXMBboWFUPs5KVLsZgzn
M8ZHXsyNSNRUQlklRBhEiFJ8tczjj1ePX1iV+oULftweSTllleebzBNzTSJMglk1O35h+Jcn1cuj
EHUoPgt05jIpe/0kRRU3ZL5I3F25g7Q7bmEtpJGWcnNBA1mdMwsUrHVvRfL9cn8tg7hbYzRavbKZ
64iKd0oIh9X40igdfzUcgpnsM6ZA2HnYb/QMHznUqpzceF0DB914k3nyEo9zg0GiEgxQSQiak1JH
bm2Lpzrm5bXM2K3KwDhmyZ0wEZjfYwPHRIYGomCXy59bHyTWbcXqfC8N3+TyFf+PqVR9u4ZXkAOR
hoMLi9fMEf7NVMPbpgrjN4g+kGGAMaUWQuBdHGMT/yuNTW1BxJFtWb/+k+jDKNoLXJh/97gq5kM1
Wsf8eSLU9w/nRk3EJLNXBenm4sfHXn+Yu6OhqOUVUkVZ1nVgxLN13nlo79f7Q3VSOB8IwlTb3WTo
GpkbB/Yi0N35XCZd4uGgX7EhPDOJ7NJZUaHloACWecgdZkN4Z/SIvqDAkyk/mL3dO9EWntMaSjqt
8OFqFFWgogWCTxaOuX3MBDou0VFaPkBLc8NRUVvdgbhvyiSRjPsYZF7hhSUVTGI+U8ESBKCwCyTK
oL3QTxN79jfpgdUNFqlvqcKs5BRaEdOhz1AxdbZeIr/OUOTTsTqa9o+CZh03XnuI4DEDKRkHsI3I
JvcVDy32EzjgQl7xvnhXG4FREjybC16TMMpmLApncRflHBIFsqucnTKBt5OzOk7S9rnb/+mVBVh2
+wQjh+TXx6grE8Py0csuavQB/ZW3nccte1FoU1+hKU02UkDeEz4onSILx4+g8ZvUmxfkNjHv2WOH
qGBogw0VzfPtEvFSSgVzkr8SRkNEcBipSvFQtckY5ktBLgzOfQ43/dKOe4odiwk7VRlGrZPrMy8G
3rwVDpCOoam+1ofguyY4Ek1E5fU3DtXjFfg//b4QVZTAUOM88dB18DzwbYnQfUORL/0u/KTUAUfE
n1tM4daRFe8SlkmTjg54inJgtp8hn9tiG+vFyAZWXfA/Dp3rdpUdv8TdqdMtL5bCPp6NSPlb49xZ
WWeU29WW3gCiyZnnN5L0hxAsjRmAzaWoOLgV1T2Zj1Xf3v6Re1fOfjltSRPZL6aQV67PqdzeQYGT
4WiX90juIY/fn7JsdXR8kbe7uT8rvgzKD+/EpcFZyRLM0+Kxfv8h7xIWpfMGYkdaJZKa0tqXyfe6
bmz9ptSYzuiawENDaVMlreSSk59GapAVA4fX/e3atPjK3aMdmGdPDzA9nqrvyVe9pNTDqYrie4Kf
WFVusnWuPQmP4I/yFLlw12iW6I4F6UWLwLeflL8U3e/tpD1jTq8Z5GkK0kxQKy7YjclG8AyZD6Zr
UDysiNqFIEfbU03lUf0StsjYZjsiHRY0CiPQrEoPR+LLXIz8hyrtssJ5Lv3IDfCp7qWITcIb99v7
Ksxo9raTVsGUx32yt2i81qfwritJbgOrV0FhqSOcDRwup45I9jeZdrg8vbCOnlf3ICIVmSb6DJu4
2tjNr4PKe8bxWlZKKAc3m3EgmEZT/T9lRrd2764Yte86KFHtXufksVmWCARBtzFJHkiqTOOtQ0UQ
OrsGMgCmHkVRO6426RGuY4sI7iJ2JSrau6MkNkJkr5JDl0tCK1NAZCQerGzWjJGPjn8kk99bNoI7
BkMamMBAITt3REM2mARXChwAJsObAkbc+urGj7gL8MygSaqF2wbWRphVa+b0lZw4Rhbg0EO+xPZy
xYukzoE6wmxB8EayCIGuOJjxBhKzK9WyV0TUbBbbwi60n05oALSZXevPF9GFRkVupH6VE7aFSrWC
y8n+Mo6huM8hiNhDcf9+3cj8+mJVGqwA+WXEpa+W01DDrCAnmt4JcmkAAAZ8XsaGqi53wP3m3Yfk
HQOKmFxwlFQg0hcevN2QD5j1LJfE2zTFBCi73+pPM4iHY0qcnxAYFik8/4YDN0U8qzpg8pHpBeo+
wH+7/g/giU7BsfyVUuffbcxNTW2x73zqCB6Gk4yt+uM+jSs4pQrrEq9dKuxUZb3Y+LjkkcQvTv/l
67NceeZ91fk3kCIcAEZICSX0DZrnBX4rHO0HrKp2fL1adFJBOpEeVjSXMmxw/T3p9SMjDU2qseo+
rFzw2xmHiXLixjKwN7bIbuPbrjfDjAgN6/qMQwvWwyb+UqOV9c6lEPZo8FozVpQj4YfiuKhtdT/N
bvQaZgLID6XFyHnIuH9PuJfIgyI5RRAjFexs2oPfXk6OZxCLGHHlA9yjd8FeuAHrXgU9qw5lDzUy
jOgYqFXLOWxTlAnC3A4vd66PmU+ITquj7mw1VbcwifZyZ4cqkhZOgS6pgrohd6Ju140QKk2VB5wq
SSVKOhe20cZG8zcVBrnGd8gwSBjdm1rs2SezkHZyuKHH1Nzw11wBMnyLxa/Mt2h5lYrKzURuo6uR
aqLuvtVcU+zbwLe6DMJZZVD8Ln8WJcxOUbtVR50qiWG/4eOWim602IMHoEQJt/OSxN5TGOBpB6g3
aeJjBgnSx3b5zN/YK8Qy/jfIlvmALtW1skT8ZesLHQCGslhQ/QLKab2i1y6pmVdjQGcajuNT8QUG
fNH7TgXUJL7k9aiXYeHWKNVckIBUvGF849fOXcRRnGI2cd7WIj+YJzqbQEo7Vxh/50qxXXC8nPZH
D03twmwUBIODP71zKVSOVHVqvNuHF4jzn1h9tIeiGdTUys+0GFZuTiS+nRHY2SOCS8zI6z2HDaGl
6PcXw1YT4e7vvK4WJtQ2IHt0fuNcbeQSPspE1fTm6ws0VNOZvHtyx37HeLCLo8kpOCZ/CGUO99ht
Xg+doskl4QlX3mA+eVeSsbeSdLgIPVf7aFSRZf/oOKv+dzBITigXjekhWSL2qVXXy2RpQ3x1rvg8
G0amJ1gasGx/3ScFmj3Y2wBJUBIbIq2hCLif8T4nGqQMQnjXT1SeXPLIEE8FFFtZMmgP2ZAr1Ev5
/Rh/n5rguWYmFICRGMVI0eDxMgALvKeYhy/WWzGef2Fa2rvfatOt0R9BSvI/1oXtTvU2luO6hUnw
3FtxfGdy9AL8o9P3WA9rdSae5IyYBeRHH6+khQKlgRNTFo7jkrlj9e4XPz+dou7BzD+Gwln8Utm2
80wCskw9MxEn0bYQVahNwXsRUjK1TNzAPX1JYkUx49j0hhrnfwdXvRALHb/UuwHygv9cbHfXmHZZ
YnY/uLJQhEu0Z6Oz6E2WXOeaLkSrttK/ur7nahyX0MXYrw+26MYZVrCXutNL1a4vRQrfdHjZiMv0
jSHDTZYX1tl72DdEjU/m80h6v8eV+VpXzzN5TFjEilf/JbEGV3uxhUH7Hsw150LG7jwlfQaN/Ux5
M683CuDIJoz0lVB9QSejwTmnvfj1XMNvGxciICattVstpIJIYkKo/5KmHGshozX1gvyoKy0eTyVs
SmzKd4cC1ibsPbVJv8A2dmzMWdBwuRiEt7AgJcrU+mX1w3gPcsB4rus2RnK4A2At9j5hlEcm35t2
qBSk9rRVtsgfYd/eWlxV1cqcdtkF0/tpkCb1GMCvTjkNzdVlFaysQ5XPAP/p3xeh54M85hl0fWbA
vYOn5YXVxkoBsT82sANx2RSKE4CzCYkaPLwgOLXM5Fq2BTyQiRahtEMP0NkZlClrZymBRlRh78Et
oNLYzT/kmRo/eMRUjRCeULA9djs5vhHv0yQUPLAvSbmrxZkWedN8Ses7efuXEHYvEsddfrJUL5dY
Pk1KJcsfbpDUzPC0TSCi1IrJjTF5LYL0ZhJsGkNmJaEwpaFcXcIYzBi8huzt4QLXOCGvukNPSm75
Phn0DRUs2tq60OHbsitx3ovPx7cmce4H/0nfnpqm1KCBzIgcWpeoBobxoN5TgbXSQt8yWDMi4b0q
KxzUgN399xLzNxBGGufD2YsWH0XF9qy4J5wr0/bpgqMoSAB7P7l9sv2ck65USmv3zVZJca2UpV/C
1djD5cBKWPm6s0yRwF/U/SCOqWc3UMgRtr1wETn7H79uODBf9Uvur9qkl/tc0c+lXsIf2T0qIKgm
ocg5qpaMlZNU+77vtF7WYhly4eiyMAriY4wMAdxPIBedQ6bJTZmzZ5TeYpOxVHpNo+A27oM0AWql
3K9R/ThPRsnPQtqpiZu5WMuWXp15Aie07fn1kcNGvfu7EqHXPcPnPyiaAUwDwUu0+F7airaGcrG0
G+A+2+opGbE0JeDXK7dxliTMJu1NizvGs/elzLhjukcFuF2njjUAKtFl0paEPD4bMmYvj0+1pl2o
nMV/e/cW/RH9Smzv7ZqOa99YqaOg3Bl5478hjLwPpjpHh447oP0XbL+h7pfgFbxmZyRFjlxKnp01
QooZAs8sFlT7aklDNGGu2o/CesCh2rMhIV2EHcYUcI8ZMEI3fX89ve7pRYnMNBZc851nIDObBtZ7
YhCuRldIqyS1OAovmywq5qAMMSL7F1kJU2YNJeorXepxgXb4hSwCKL0/8N2ny3MT8Qda91HpvzG8
zdMerCOLV5yYvYhIImF/ZrMHzOVbVKUKYOBM2phqLzYYw6AQBMg0oyUsEaz1dkh1xMM9CBiVY1Hg
eUgYkfc5JF4d+pojkb3Q6+bt9YuT12nwQZQA0+kpRoqyK0xDFpaazDyXATKNW0KWTviGE3KW/rr0
hAn1hVTKNdYO0g4C81izludX+UJqFuz9gkHd8S51RqaJJMw7guu8htWrG8Y3P/EXTZUkcC67ybQ5
5lD9P1imWhFGSuL+R3BNk+tUaUNFRB2PCDnMPuQnzBh3j5+Mn/1vbNhaqXxcAZAJi59MpcPz0u6/
2KpQmkDxgDOJkKLoL9VWiyTl0Rw62Ynacxyq5GGCHNmPzUp8tSFr2kJKyKfdlV8NNjMA2mJt4BVc
53UykUBG45ZQ7a48QfbzT1tcdbcCvvjZD96yYBs+0Og4rMhGpU77ZB7iI1isosMt8c6GL3EG/Dcq
MeQnVR0TMpN5fAUKRcGP7pweJt+vT6aCgPEnwc0tL7p35owOmdxEUh1ROU6/gbYkMT1J6l7/dC++
5BmB602QOHyCTaGJ7gKZr0yevEsrPMezKGj3qg8K3YCcIKnUSMnl7z8jvHjZJgCyUZcSx6lAQFFn
JZ3aeBG91v7GzVLP1/L2/PAkdM3rlL6YIC6Q/ttbT9ZbSWOAZRaaYu+/ohvpPIUG7ZtXU0YoRc3e
WFOkpqMvvuZiy5pTDkBUJoHFUqOPZMEBNduvS5rN9QzxKhkKx7vqcoE6t/A3c+HDJIwnv8+W+j5W
KTmeblWbfU3/JEcniMaB0Nr4DFxpOEYOIFLSQQWqalfZg3c5lWdeXx8LPqeZO16EPYcAvejJs0qh
UENW97WiFHKslIgCuJ6pLMybLwRqEkzbqcJ08uXsq2QSzNVi7G1tAfbmkqO8qrotz0eaBQQHG4IA
GIuWHWvktEv6pdGs9P5selUt8Q1//r3ZyW9YAbMaPwY6j0OpqlAFRQyegfQe5RN9QaMrlOmzAlig
9ZqIbes1woHIbEEseCFse/twRuDjhPijVpsGkwT5II5x32FAejW8M3ay21CWgz97h8puulbrhwm7
70JlZsiw2xY/Vrh67AbkYigvStXpU6ZP1mSiW6w7jVY1GQB3XGa4bICmK/RyauqfN9dTC4BUM0pv
lyafVHryCsBkY3jtBS5wFWbhdabizr8flGU0mjsBz7wX9OQlGis7f0WvkyviB63O0GP6rmfXWEz2
zbhBzwjR+fuXs7yHOiWIENcwi4A3KPEH+S3XjtbYP8fkM9RuwKsDl267mg/0TUU0wml1W5B44oEv
HyDAQnY2W6+LJeyKdERZkNKH1g9QRzaxSdo7RaEkKOt2WsJNRGXsgDE2FTOH7OODmPSEk7h4uk3m
srt06Y8gWgTkyAd3mWQ92RWTf/OIDmKK5yCvirpiP8DlhOU4gS6wguxG/YbaLyNztB5iuFgtcBDU
koXbIWLL8vX7Cb8Gv169wPYR7R3yyKF9DLTHb+Y31e7YAnupVfVYDQYav3TeM90lcrNdY29Gvd1Z
DiLLU4Sbzt+rGJjdvAocqrJ2I10y88QDXw6DAhiV26PL7yimzflOI1H3c85V602eOEXgFjEv7oaa
+zNRmFExtIqKS7EK/3Y3XQTggOJMAkPcbZTgCZgQoMBltJVUJiUXSKtA33JOGZjmWs/xwzRXFATg
jc+CmE3JJfsdo5m0g2MXrdE52js9Jb3hU+e3+UBUWlIc1w1s1ynWBlJYbSLMTGkMqLgXK0f6i50t
gkPszWJpzBL58NYqjkfoXU5mB5hzd1MAHlPjTP4eg1sgU27bysgJMzMvK8R0N5CXU4YJ8AoGRJtC
9LDwVnRLTkrbRweAs3htSjR2Ixn8cF+rm7YQMciWAyeZSvpZaHyxL6MqIhQZJ9Xf9MkySX7uyOnW
nT3BaMYj4D7JZbULp+dBxcaNrnDDDhCLafX0AOK7LwEdrqJQpHMjcem9Spi39v2GqXiVzTXaxje5
AGL8p3y8TlSk4VNQ4pBSnprER4VIm2CIh1/CB5zUSrU6QGEvUcL4IXe1fAnZUEQ+O2JidA5hc5Yz
sEz9YGZfpYJOusW4DFqLHGARsHqbZf0bbNOPm2ypw52tfC3zms85F8L0qt8h5W4d3lxEg/NLOf/+
6nX0LWT3i+vhKa1n/NJUlQvvi4JHj+Efyp7xJDMHp8D1auYHXX2zHqKTY1rNFqInVSJi9h0R7zuK
JH3e9m8aCPbsppyzBHxsLGl4Q+HMRPq3gdZKUFxV9npe+dQag2Seq7TKmChc6qzjzk0eAF8Bj9zS
x1gXwpAw3Ojc1JhgD6aofHHhJ6B37gwSwAvciWbEZtMqbqn5z7bFyk8Sq88Frf4DNUAW2RxyJAZu
a5pIh0TrX+4zZgD4fQZSceqT6xXC8MZPKCBjcil4D43ljmTRS7vHRCzMPND5zeZUadOc3EGB/lx+
SvN/UqR9m0+vZ/zk0787vPuA+nMGhpZT0R5/YoTeVpbwWhzo1ZbkF/TVCxb7rwXREwONvzDF3kKL
2Cj3XAxlEo4wRa2JI6+Fjf9Zfo/AS1oYbGT8shR0VPJokLZga5nRKgevx7gRKMBYDpFI+flBSfpg
PRG9W06mVKuCoWvQh2Bb5aMjly1wHTVbu3ebM5Po3PoJ+qdmNnpZPZ/xMXXUrvuHZU1VsROmoTYy
HXZXdd2QxiffiMKx9xZb438YUoOre3o3RiIqFAuyFJKnQ8gQv2nfXPeTbNL/FAfFQ4lAFMGbaQNE
rbnJrRKL6Dpmtu8Nt8Snv/zShnDu9Z81ZQBg7fn2RHZgON2Y/QnKven9bCw1oX2vRSAVdWcda1Bj
CFBruO8lbnjE8UV1iLOB7+FmBIka4z5ULb5a/HvuPsODrQxkAP4BXAg9dhChqsxiiPTpBNlIH2JB
n7WCdOwFx/B0ZTdHwfd3McmTdMjR6T0yeeGli0oR7z403sxKGlJxl1fgHHhcdav7Za2SWJzwoIhL
RNXHVgtrqaTuj3XByn3xN7/1qmmPGv34ClY7sJ8v4BT+LO6HkniDwLL8AGEY4MV8fRLy4VPhrQSg
NVxXgZUHV3rH+gbuNzemto8MOheLDdNHEydmi/tj3m7fA3w459jJdF1p6dVvD5mD5ng18uKjumDA
h/uG3XgXgRSBiO/DRNy8336/pblAhQpgeg3MQxtzzcGKGo8EZ2eQ5dZlwG/SENrlzm5YNMm4W3aD
clCtptGtJnOp9YluiKf50feiGdOaM4zJ76gMNueIoH4uULGIeBZxiwH3lL4/zu+wqd5sJszvFj7b
xB+3NeXc3BdJWJnZpbCy3I5e1iDQ9B/T0rheLpDschXcvH5XspTTvuOlV0OXhlSu8NrmoHOBR0Tn
KNWRrAEHcKaNzEl6sAOWEae+Upk1KO1PrfRDwNBm1Hz8bv0njHoEOb4Pv5a2IpeYCl6y+xcZer/X
mr/TK0TXbscAnQi7kkuzidAi7KEw7MQs3BMvFtVqmEHV4ARlbxKThGMJTR4LeqgyH266tqyTN30U
DMnOFgRW8vGDE11fBF2bLQc8IWVv3+FO/FcRh4k8SO2h2a00ATyQ87gGCkrowWHbhqaNF3AtRD4g
4NZaoM+Ew13vC2FduW8g0y8bq+Ad5WjrL9BDpgwnyJTu89ldt/m/4ahK21OVJegUEK8YloxnikuY
Pgtj4NN9cTpWt+X5Bth7SBKrzdqR2+8wRsazbP+Q7D8oDlKmvIuLHdQk+SXYXbmZwM/Zmz5EPpUK
oxJr7LCluLU2Jt3UzagKag2NDlGwuM46W5UPvA7eYFsx/+PXPU79ySeJDldiAqIum/Qf97u1oH1Y
v1JffCIWYd8J2DbelK5FVPuKTi/IOmlOwkDILWeXjYQm3bLEeQXSxlgF5H1ukOI9zjSYNc+N+LOE
F5jYi3kGW5NZHgZF05+tj3YSVDNsNNIZ7quGmOvslFTqkZ/1P8G0dnhvIETuC5gBjPz3s5YQscua
6oRyhrBrTCCt5m++/Be9w72Sh1VnNTpJvH3uN8vrS34zq91OUjWYw0CPkrBNBcUaMQChQCk9az3e
R9Mq4Wd+vgSwgV83bbkGJ7nB5C+DNnNcPGpawM2ut7CUsXTFLj6Tia6D15IYg4Fb8g43YABAlWJm
rbcUyFTUDep9fwc5JIeRHshNCHv5ARNTbiYO15vJgYNxL7/6ygJuVe6CfgOREYzmsj9DR+mqrgon
CFBgAzcqaSdGZP4QuImcRHhwBBpFn1guSgcwtpBQ6cUxlc8RO7kw7h23X3Au0IExmW0K6LvJV9kl
cZMTBV/AfxEWD8YET0o0DHNLK20/tnlaQANtpxujK+ZDiBpjQNv9sosUMci5EbpRC2vdVP4KlEur
g9Y3gL8JKAUjHKILVg67Rr2atNImmsvj/OS4klT6Watvi0DOZCRM0Zmoh9y7bvHf4pjKViBpo8rc
K7Xnayn6/e97FanLbGoMv1dt74hmAMEFJ/Ycv6FildgPzNwGzDC3BG0AegF05FMWtH034PhpipxG
1ADGzunAP+6/optmxsEzOUnSOKChoaFcRXnSdiLH/pURZV/YWOdEPOCxDrxaQaL5Vm0f305F2DpB
6GO+lUAx3NSKoCL+gI/JTs6FEGFZQHUNrXTvROz7wiG48fh8tVohs+UWLb0xLAmdF6idxz6V8JdT
0VELVtMhsAFChUL5wzxi3qDTABn3IKMIExAhTXbd9387412Seg5so7nXKMDk0EMfYe3PFP6QjcFr
DyXBWC0awB7svjpkTH2VsV3oCFn9t4NHdVbPaUA/nu41c5LhMSTiUTKULou3JpPsl/5+vvKmRnCC
r7TJdrR94KSReMnL/KSD1aXSDtYEEUcD5bV7Ruxd4Ki9rYATMMMp8emoDQr0XGEKfPNx86huoOn9
kRPnhccF4mdJDvNOIkItpgDCfZ+uqHLL1AKm42SptJLKvWpqVcLpCecbmj9aRBIUFcSFFmjEnyj0
xFYUFQpkI4aLJfI5I3pqKehQbLhJvijk503AsArww9Z0tCEpSfdgbr2a2c6QLmhRMXY/MYsq3ZsQ
ywWMJmx18D9lOcznUqzYUuTb2dzAI9m1j1t4PczMADX/5nL/0nIM8ckN9zxRwoCwOuz/lKKl2ZvS
vsrtkvFh4HO5fLWpMzzsLhm2PNPrJMRO8LLWk571bsNUrS4PTACmtOffERfNbzICF+KJOyBNW4cS
Tnc8AQ4zieaMQxx/FJ077M7s2Zo/GRkvGIuZL678l524dD80cYk5uqtLdrTPOBzkSFZ7yw5gE3IL
PrxgzX+S1Y1juu5fJ8ThlzvCXudkvB8Up3lQOFyWArLb5Y3aJ8fM6Co8LEj6CXWtubufAwsqSsre
0MaawLgbQ4f8lO2gjMcGbI1u5zOxQFjXZkvM+V6gmnUkjD8dsEbZBCS4JMtMaSE8cvH12uyfGsgp
30XfvMp7qdOLM4qPN2ip8tJvP6zi0JjuW6zBQ0pgpi8GnETq7eRkw+CxmEmFtAe3kZgvEbIWJ674
UcBHpYGH1s9pOI9lhBmioRakRl+VtlLyTg3q4MkAWTS8SDPwr0ePRb7vCtLFACWYYuOAuHDRsA5T
mT2UKbxHyFImqfrIS4n5PGcOOUlcF15ymUh+yu2yx3TiZq7+VctAfaFz0COFVo+PwMWpw0kDBgQc
f8FbxeN8xkzYm22p3qhV0LV+DYMnCJLeFL+ZFBHWLu7LA9PjrHRRlkGikn44n96b535FNt65c0/6
rN799zRfBjwy1p9lDMCUlgz40YGCd7TkA7HyaGCs6Ab1bZQbYRZNsvyl3vBhjzhfkB5dR6bHenOz
Uj/rMDOtkMdVWQblQ5Yc0GDahdk9Tr8Ww3sUJ804ZuqSP0LuV+GltS5SDKki40v6+sH3VttxEZgq
CNgHcJ94CtM5ZmNdziN7JEnAV1zEJcfbfLinc7Hy4GHXj+OTtn1BnE8HbaXIgxpRcV/0sNPEu9ve
VXwLq1LCbSbbxzN2YzHjxcq0s5+m4kwT4jgy+RrqF02N1DZ5YbbHuM3DGKdtwjwldtYof7956hRw
G1w3Ezq3+fyRU7ljcsQJH4PXpblvQBipUWkN+v459O4eAdMWpxDsg0u+hLt3ho4pxvYjCk2WE5Xe
lSVxB0gdjWPAFRlVo1UnI6IHZ0DDEFfHkgIQQFM7Far4lcQeX9z3sGx+YFrCCz4x4NHPdPiuNB46
cOIrtXC4dSBxgPg5QwIZYUG+S/8tS+n6KJYOWld0cUFqoZbo4Rga8pkNJcPP6hYVqJtp+w0Q1N+c
vHR9JO/Yhu0vTXqVTq1+d+zQceec/EgXfgWoDKlriI5VQE0XJkGBF4ccWnTCjfa6fzGopRVvLY11
7EpZ2bzVoV4uvZ5k4e0VV3b24QGQwz61LPAlLHSTQBEnfDkQb0MEh1G72Bmf9vCJsEttahvr3vP5
mNIzx9zxxntJlbyITF8bjg30ZA58PUfKwWUhpanDLZVSP4JqOqy17UwMC/lV9MtpsCo04NP/iEhV
zKGflq+eiSAfk/3T/gWdCfK6dt94Uqv2yGiwZREOIfmWFPQGMWFlpZiEkz5ewc6qmyMZZDAQFXbq
7rRXOWNZ7Z2oK4X59yO9apPjcvkKTCPG0tsVLbs9NXL4iOUfxmbhpCyTvOn5DqZ8cQj7RgAVIOUy
rV294jTQetk6yu+6lVHQEOfl6d/ZvAEmAXffp+U9JmhoYsZmp/sKCpvrqsGQUnxXabFCS0kOv/jZ
F0HEP5hq5owyG8Ff3BtISkZGGNjqFqDMa66JXIvaPQM13oEL9dOxoXTVbmggsHHmqCv6vZs6B1VE
quNw+EoWEUMS7Wav0ORVx60QH6O21p0OJGiBpEqZIctZYBulRPc/NYHNKe7f48XbYzLINc6qB3Na
LVoBOHs6tBJcif9gzOhh3o5fE6fFVqnBHk9F+hr7dOvX7ko6RMkuK+4Xoftgckm6I8RcjKgoigJh
vDU1hS9ctLrtBKrG07AwU1g3ihGC0J7hJR7R4vwAmduKcgO5anacJL7glK50geoxNQOG2ehwWlYo
eu5nwPHGgJ9gHZesTWfdHqjYtr6wxml0LTgXCSllG3Qiznf9Vdg8UM8GLNB2lRE10CgvImR0YLY1
nk+ttOgTWtUF3ffhw7Eu0tHRqFwSw25xYziKd6hEfIjcaX1v6A2kOskh+3dYbkBX+okmLl3bfV+C
mAwh0AtQB2LJMyTj7RbhxxHlcV4TrQ8svz6DF8rmWanoTCzSf9MOT9I2fQCXDQPhCUt8rv5t/WUz
IOHP22cEJuw5yFOfV4kUx6FYvMY4vX2ackqPpyvGJ1avzoHh+775pEDpfM8G283+NQrtmPrcIJrE
dR7IbohY/5U/BtIR0gwBqhOE5cbwIdQTGa+fV1g/9B/B1rdOeGuRVFyOGJ0235VZxi/2M/tf3lg/
GQtZu/5f3rQ/ypbrQKhnGAnhp/tz2YoPJLWN8fCYAKFAO3OOFry4UbgRuZduK+0ajQs/kimGWGGO
2GGmzLy/T91w8MzKLUAHTps9xoayGuD6XrfTHgSeqFC2cy/Qup0VkKT78okXWerSx/7vSWHJCU+g
7Hj7EePgRE3xKTCZlaGfyQdOlrGeBO5UrKFEuJ1d3GxXSBMnfEFDxPqOfzNaOX8YtKsMlTzNn7AZ
5y56n5Wlf0dclkBuFHn4MJ704PTETUtGyHpgPGydTuPa1gDFqwkqdBjvDuW6Xc4yY1rZw1J5qrCB
fyXh5zI9ZG+COt4qrUK4u0czCbWvEL85q8qhtRt5BEYEiqEwSU5c+1LiT4mGEUOdF5fSdnHrbex4
4tCyw4rzjSvf1vnsO0UG1suBCg2NZDgrwlUuIh6rgkbAczaLP/8QndY95yeOyfwCGVRV5QyGLav9
/S7rmVgviQ3TVbkdx6ysrqwnpAJBq5nupI+eIbsbjr6pAiDhpFOmSCjbaHDpKAFwbn22yTZfojeW
dFAZ3hR1bdaahHzGQkb9vnHEfg+R5n+UpMlcmjFwsaAoJPmZaPQXhCm933Wu9e/KcrdQB5KV2AWN
pPjw+9IAcnj/WJiNi9ytlNW/rrjmJ+No58/1eXdJamJ4em1418N+sMYhkveD2/VSTo+y0ZnvUkph
/9PRGDQKROZx+oaimX1kY6SlMZcSt02H55UeZ8CmRlo4OeGEKicU1ncOhuT4lVt6z+1AXy5sCtct
pzvFtimnq50yXwNDwDIn6U8utHS2ur2E2hNTf2sIbYbTzsG7e+nqyttnRSrkqMVmgdtJ/4XjKrq4
xiSsl2xsKtzrSufJjBDiZ3pNk1cRmzBQsJD4xjU2LH5DZ/yWNFVH5IuNw0/Pt1IxfGLzqsfkm7tc
veRv4X39fiZ+HXMB+ckpsTQtgHkJM5WGTq5VUfLUyjRCB/DuB344ury3SS+DtS/k949oJ7VVIk+7
tTwYPvco//8jMEVY10SedSfcWvdwigljFZ4wANH6PVBjegnIeQbLm790EEmWsR9OGqANvRW+iKgq
v1zGAsK3yFjIJTFANxTZQX9+mKQUnDxGlFvsOSL15ZGNwE4rWnBMiemXkNXg6GCdBd7vG3Z3ZmAu
ta+ygC4kVDVqKsMhbInJI+OnnmDfl4juO/GGXqKrfG8tTtl2XyMeLLbMwwAhTFgJvzyswmwj1Jwr
YuzLvnU3Q2unT00hq8FH1/dmoRkfRwlgQJls3Ahhlv8Y0S1NJIFu8lmHCGypVyrurc0w6Yx7+ZPg
2souuCgcFlWHdPA9rR5d3v7MFYp9zr3Io2OEl3g8zdp5VCR80Ng0UksfGn4fYU3XdOWwCuaLnWDY
KxFZ359O8RYhE9E0cnNXlQl608J4sL3QMr5TFMboAO5P0zJpkl/L344z2pdnJZg80MYrNQG22hHb
bHN39Msu6R657UbJN0hays4h9lZQzfWXpk8BcE9MoVdK7cz1lsz7wjcLRuJzaUT49bci4Pix+sE7
IX1A9UVLl4xmwtUMWo1XZ+UQDDY3Uj4mE52ef81sOZYun/uVe2KG39L3AAeQwh6McKyX6jH4LKAl
lABJFH9M0tVQ30pglY/1wCIhot5vhgmHPImR2aTSvcJ+DbtDD1IabRHX9w9dK5dMOKfcphYAWIKE
g3TNQtAvkgZJYO83fMR8FUuQBv7ulFHyC4S+XAPqKeO48L5kptJsMjD5OKf6P1jQ1RqYS8dIZCiJ
kvZbl//X+C3X+z1K4sCNXy5yjY210IYGP3KL5ICYN47uZw5tOMIscJAAWd+J5O0sJ9d9Yt6Eenbv
xTVVTMDx8/YEg/Zih4GNzCaijwTKdMDZb+8QE2G0CEWEbc8pL/qqhkNns4uxOoYN1BNokHQrzkKn
F9YNiexEpurqgfcm9bwkeFs+XbvkfVToiNX6QzDT1drijlyiWBAazDRqUj6UmaimilnCtYk0fOiW
c0FtCm8+dPMsi8c129XfA7vZ1A404xCG1cyo4Raw0e6fLJepgJ/B7KkYveWCR8Vmh+poJQhZ+yfo
OSILhj7JTqjsorVwPnp6muNfQ8ngvWt1eOS4yiOkq++ZkxzaBbcB+aWb/TF9dieoKOT0Zv3jahgR
9ZP6hyWR3cSjxL3W3dKj3emOh3yepBXacrbIni02zUYW6B/G0ooAPGyAb/vL4Y6PliZKsJVb3BwN
ycuOSdrK2L+XB/X+p8FwajxLj/MhQLojitmY+FgznizJb6QC6PNmJSG5dudpv+Vzaa+2pdktKvA0
njkFb95kTN9rIYfVri0VphEf383FbHbJdbhMq98b3BrEuh2x7nyMSN/GKcscnNl4FoJshYpjCWKP
mQy7RGpHijjXH01RLMdGTXtt3BCWCzBGgwCzpOv0NGJJHyC0+MSsdrSSMoT7bPR0ulhhHtlJOCaB
YmpFYk1Xut5Lg/01QNBQMT5n8Fyv+WT3KsYpw1BOV9q+ESUS3pg0I8OyFnDHNg5f1nfYe6PFeWLJ
DayRL/WH/oqXKnlJ9PTCYwpnADZctvU6pf0aMPCNR3uu2JPhchsS+rDrc0fFZnoxEK3gRG5j/uBp
YbqfG9z3G6Fmt2UOtcpvYUcmcRVcQXKttb/9qY3vUfmTj5f7atbOb08rQIChG2MWLorS8sR2tz6P
13TW1dYJtxK44sk02ciCZo2oSwbvf4n/jKqCXvexW5dh7mTD6R/oIncWlmR9+rfYoW0O99agIquS
FK6/UBTl/p8Y1hYfhf8ObTtxthIyEZrPXD5RsICk9T8/4cuRLojRcDuPuq/6QM8tSsR+N34av/GW
js++9Jd6399VtrKl1jq2y/F1aTvPaMtQbOWO+0KhasSIhYc3lkPD0KsjU7qOPLSo08bUMXhCoX7c
tLx7oIeSlp2iQi9E6TmfwcvncXPlJLS39Fjn2tt/ni/BEQzYBJIngXaCMcsIhICqCXe1lMtxBR6l
0jqvJh9/UMF1bCpxKuiWisxWTtak3CGBHWk8FO7h7EirFgwf40HI0d8F3FUZuIR7E5x2dxFVNozN
qyHOsWz44KqZK/Mr6tY7glvEWRZDUWjkX5eBINf6SBzNs+k2idXtyjbpeJnrMdNKol6ykIay1lJt
nbxkJK8eV7a7QKN8tFshCx+RROg3L+Mlqciu3E8Q8mESmOU5Lz4SmCxpRN5SdQwURuyQH2v405VO
if0id3JbSrzQ8WleNy71bHG1M/epd/r0vPAshPiDAub4H4AEFV6EAH5GO4Xb27L8vBv5bX+YnY16
BfgAk0s40F2x6JCw3XJSOxB4j+nKLWHrIeTBjfGvPU1ps48/uFUDuH6K8XuFZAIf+ODCkb80T/1w
IR8yzGjg7BOhzGroAy6D6SX3J5jIrsmnGj5AA0e8bU+hecwWofhq2x705m0kRNET+h8JUvXcwKSL
OzW4TfGJOJ84ajzbQJL7T4A8hJni0LvZ5IqKWNWJPuhR5TEtcTf3A0cZZ04QEyS8Q9RybN2Yyg5+
n9VsRUbAuUqWykCm+KN5frOorfeW5CESK0KKJ4uCzYuhUlu7TCSkOi5zA5rOy5nZdx6MZWuz/2OA
QcdgcouI6x3tUlVSkng3d1FxetAlksdiHY2KwcQEuNFvI9AX1bTFoxMizJMH+P6YPqbmMQkpMprP
rZK57pWOK6aybgxFPCFzEtZgOq/bYTMzTokWktrSakDJi7C499wdgaDvTiJAc5NxvTwlQIPdzVxj
NnZlvAPl3dBftq8eNy1QvMwVnS03huGAZZs0b8rm7ZXuq/Yc022O99LYpyYRaHLj8AlC+vv0PVtz
mHL9hxg9zJmRVINirJuMsbAm43Smd+N1JABZdwhjkVO54CWWOnf/glhqkbtMpW9ugsQG+v54Cl7D
TF5LMD3wu1/uN+De7wSw4VC/om66lTRUe2fH8yy0/I6sV/OJTiJcYqr03gDmC4FRscHnk6OaH9tu
xS5siBrsjIAxDrZrTe+QTjWNpra4J12OtzFbz4O3iF83Qx1eQpdL55T8NX4hFWE5chfeBf5uD/vG
I+t8UfuTUdxLEdylmWBux6m3OPZL9pibIRlZ7WHp0EH3QjTlPtPlCzNiuu7SiKueV3+InQotTRm+
jYKGI/J5yn2h7TWpoeKPjvtP5D9Y7YNojUytKXx+hIJnS9bHndZDt4fYa//VXIP8TxbTxEzNoJnD
PkFmtGKWGJjPgJTL4r4HDH1EVuOmNI1yQApjKetpaoh/khhX9v+AG1vi9B39Ke15+puJlyz7Xm5l
2vwuwxAuaJxKukPByRJS4TSSXhWC7DEEwfe8F9CiE7R0HEEAy0s+Mwyg3iPbJ8DohNfrRYZCNFMO
OgktEupFGTtH7TNr1AgxK91TCiVOMpTrqyEsoH3DYXXnScA3HP7gN0G5SjhZXr5QOzhwl7nz7cJI
/OGA7C6u1ol6wP9sBXKyy0Qa9LSXPEkuFh7P/t+TYxDoHSuwQPB7zic5V9RcbM/316ZP+U4Xa8kM
txWbHlLHbm0KV1RzYWoJNUQFTH5UFYcktkbN0U0TEbvRvRR1qlc6z6ERPEHlsBK2M4md/KwYzP/P
0uBIKX6AUDFOy1N1V40x0NAZ8ogMwJc5cj2cjh27k7ffUrvlW2IafclLrKnaetu//9A44kkQiOet
VpT1mprenj1TxoRh53ikt+m85jgVMYjqq6kprQsUlXRBhJ+2YFBQBCix7PP9YYeeY/O0C6wpHmaB
3g+0vxFCCY3l5YGHzkQDlnj97kzrCs76NZc1ZHVt23SYWYk4WliInsdib/V6stOh1/c3IlsRDrf6
N/IskEi1PywvM3MWT+NTT2q1AK8h68ymZimGS/eUaVrWJZPHvigDv8/ryWIOVEbXKCiUc5Y7GULq
FvUz5k6Sv/nPL7WVK1oW48P7RCAH1cxKiNDj18CdX+25VncPP7VeEJJwftKDYyGiDtdyYNhvi1vu
bvbnrKXTeCgjaQnMesWDhX9Ejx4/yTEG/FgEFiEU5Cv6yjLbdMjBCoUOlh077/CJesq1S/OlPKcA
ygy9ueoyQ/WULEP7tSc6wnBPRk+7IMaDLTt1gg14JI4rghpLjRoAzcgpvQZmqGCCa1H5wgoQJo5g
pMBtNSBxNPz6YLUvYJ0CbgvPZPI8/B2BYlTScb+6rXm/DSbhm3j/bCU2QOS9iv3HxqRCmQqrSEy3
VdUdvOkRSzpoYXXBbNiDmx5s3xVrVg407EZm4pYTaiETd91oUbGeTrNj6HXnef3NJamQgCicG/ak
PNjT1tCJ9TodTrviARlTKRnXzZkAyN6H8EjxVjgo6lmtp6bK52p49h3vipCQKhf26C28FmcQHSMi
9tDldqYWNHdF3S0YF1LiSXI/MwnuAKOU/uKCjQe2bejEa8iVZCpFf4W+87t3qcdq01HYtDzAw7q2
S/N5P/1GQodgIvHxkxIqaTS2KB2YUV/R0E2s1vkY4gJqwKcQESwzxeMuKpI7cAQKfLr/LZxo+1m7
MM4E+RUgk43SKPXVITtfSpDVhn7OslI982T8uKo1SO508pgfH69lq/pEcp9ZOa1Hzbw+3NlutJW0
oNemcXxCuu5+Y35OtW/ZooZUGjC3qQ2M1fPeSBMoeZ1TA6yhhAUnLKlRJGk1KqfadQh9lJ18KlZk
v/WKTCtllTmqDGL9rel8zxbNyRxF6mrDrm40fU5WseTnH5tcW3ekzDb1aSihSEl/BvOy8ThyqBd6
MVquoDvY4h62HW7WbULTaXpmXeX1IgNbIT2IeTiipTr/aEEU9zTF7d75rDblXt/WrxsH8eIJcwq9
F+OJCpNQ2eE75fADR7cu8zDqQYdTtdDrEWkBEQ3RdxHYJfZNGfyIuoYqrraYmbjgkLREkxDqi1hb
raHRfiOhN0YnIOPLkT+NxMPrZ1i0ST2yExQWBHLbtGlYX+3ryqlEG5IrxihN962ZAZI/O/EA2YQp
6W7H5oh2Tbmk/UYmBo25gGq+jjiJfb22Vjk1i64ZsQtPKlK188lh274e31juQwS1hMoNCbEo73ib
TLIeUYvfOoK9RvZj0rcfO3OxOpo9ItKWwnreG3kqwwkHCwxjkdxOddi0i4HQNsPCPqHarBfdYLcB
VwGbts4fPHStlwpQV3+VZsOiIbsCM/Awumpe3XI6nacwdhKZlodH4dwyVuMJcexFfE6xwNqir9MB
U6jRHgz7Wtdl3XrL4lsY002i5PHzpqQdhaRQT/sBExd/jmKZdgdLsqGSUZtF1SOgMboql4QsG7OG
qL8ZcG2e1fUIGyklxR7ye6ydAq7XafWLBUQqa4AU1MBEUHlkBz5W5jM0fGKEFXj8UX8roo+SB7oM
vqDrPnc2UOcDZ3Umb6WzH2hgDAKSESgD0+c5ZZI3nTIBFNxwVmJ5Xj1/IFt+VwZBVraqa3rgYVJa
utfwBhybgFyifEG/7VW+AR7tcY4jD83U9PdXAcDhapC0u+eU4lk2BYc4LONCGaXSmaVxWD50ck/G
A/GREQDgAWKMqMbBKv2+Sk2kYynXq313RgSB1uo6Oh2lmk3zCmKb0kzOmSzs+ApXJswhWVKpYWA3
ZhSihEdhuCFvu8KAkSMw5Ou3VtrHYD/AHjVtu3di/7sNVu+HsRLEbX2s8cNvoM5QEFIszx6OtAgr
Z8jkxkIAk4ZTD+MI413zwx/GAudkgdcr8lU5IOIVRsukmk+9cStQ04aFWPQzq2oEP9dzUmWy+odM
Pcllyy+4Ubq201amULh1G7m2gIKD/nBmmmsLxO5stTZZpf47dGClmqkeZYJT+jfV7ERBXb9N/qn/
zccMzCumBa+9xc5RO101c7vB/GTJpYdyEk6cTUl/XKG1j6+KiPa5jg+axJBaxTLMh0MKh+WWMuTS
xbDY9yEdh+4Dy66eU6GQc9eETIyFETf37I0hjyLHV2ZjRuKl8mXy8HDc9rE3KzcUlEeS9UwcuvQa
e+eyxmEFo0FiJ/Gz6jeTLITI+h0DctPdE/G5Veb/700Uwzv5Ru8NLbfhgLucxPza1gSY6CV59KHq
65Ji429GVSNYUo7j5mLiZ8xMYylkd9a448P+D4uqY6cXS6Br2XzG+NSsz9KhAjik3fH+Sx+NvWew
GNPF0aKtsLNgTobzgfDRT1R9M5+Fb89ZH/gTrEhz2Pw9rrYH50HpCWEdZkbyVrN/6qNSdMcc46ce
rLGllT30PXwrGN6h00WMH0QamcppLsTDcQm5aU1vRepmJwK6/y1jBcRve7Lad0tArNhb/ywZN3PZ
MyTITDyasTV+WPulincvVUoruiWNYEVOBC9UUCRM+FVAxf3/UHmmdkJxoPkEwsArX8eINTDr2Csl
kiVW8H8D7kZZuyuBKLUAH5LiRIiw+OoAEgzN5TZVKFhkJt/RYmFqUU/Pb2O0Dzq3wq2i7GbkCCtC
V93PzwhRYw3B5kyNxPRtUnWa4FLLhG2IluAfweba5Kzaei5CO4KnXf0tPuR1mXWNTjE23LzgKapl
DE9XmzsoNygIvax/pv5Aorp3UquMEQ7eya5R6Cg6axOR1g8HDQ9vmKGOBA9TnjaLPI7Vseyumyp4
m0xahSZkwD02FGc4TKXYnAwKpBzdZLFmhz3wzUkoEKV7jWs/QBSv/uH+DxJpuHxnbKIAsTC0D5MZ
sq+h6yr7U2Vl6HjDGxpLPoEoRny8gRoRDhjUjqSXPbEnzc8EbqG0bNXXuBAMgOJsKqsU1mYlTZ1k
CnWua1BhQg0tYJNXimuYQNvyybUsmv0lxZApzPbdWyBl/I+HK9ascuzV2rAnBF9rB/o1AbmE5ePu
zOruenS6ht+oMYJ0goljErV+HLdpiGNM5WQYaSY64zSHGrv+AKfKJpk04m+ETyAmxUJz4ryuF9A4
Jc2v3aF0huR8qoK+9S1YV6apfB77vAQjbnlvUuK5ElfgxaVx/kEl7JmlQGlr9i/44OquHxq4nnXv
jsvFWFSZ8RSb+k3ueKUDVA4k1hHX92WXYSzl9utsLcrjCb4IbPZ6fGe8VGitm5471Oro3iLynVBz
wERbvJkBoR9WuJ0h8Ms+hqBLyld9fZHLRkZb9Ess6ESEj4dbBV9kcNLsh1/ZQQriD5ilLayCjFlb
WF7Lpq3oPN0TsA/c26jnDRjMv0M5eAEPwlE7tZv4IXSLJHOjp1Q7gso8/C7qfp3I4XJRRWH21oRt
a5jO51t9g8jb2oZYTQMeDLsQpE2lWbcADpLJBsJ/mK82ir1a7hznh60vQOlmdXjpoCJWcr0eNCqW
GUY46XVmLdPNmCxTzAzdpr/iZJ3ojgtRkII0MnKiCYDRkn1zC5XBylWAd5uhFQChg/AezOXluOO0
UgEbA+Q3gtfmQuQzJtlDxuhSui3kkL/yUDrJlAU53jeuiNYg2vEFrAJXA2A9QoWNDnPvLglSTRvX
Zm8oImKlCBsXfK+vr3PqexxfWhav52Y1m537BMPnN9eg2THqqhLjQaKl1vx0r6q5TZekLtRXfnMH
BBypXePZOt5Uv5C4ZRZCUTbfY95UGqrXLeGZNuW+eEcr+B3cXfPdeM9fuoI9/m1IRut8c8iA/ttG
Vy7/6fITM/ZYVXYByKcx2e9fFOKcb+lChhFdatI8o/+d6sxQDxO7Uw2skEvYpK9wTQ8Alc8sQ0NB
MycddBc67KoxJzwksce/eASkObjysqLhto/o8PP5q3qBiT2fkJO4x0DBIY00oCgsI+1Rx+Bosy82
h9nHG2FTsmqYTq/G22b/x7Q5GBSuXoM1SrdGTVl5uSo+Vd2LHFsuuRMY4pg8mbCKTV6I7ccnnAiP
J273c/oFiUjuiIqL9ABs3jGVul2yktjcBrestmz/z/LSz5+mkACgCZbxFX1l6f+m0qldQPXZrUa+
l6P8j/KMBdLciMkRgMxdjfEjWktRLL/sOLOPOrVRX3I8ln4g25ZeoBRLZt6j618gXloUYuLd3teZ
+KuMIaUALfirlpvPhh9AXWPVJEz4dzvrjd/NweLphQF6EfDbM/av3YtPA219lIcK5+OMPHIBRpC0
b2DrkWbifG4KTJGKzZPDsCJ+5lHionm4Z15pO9hEcx6SiOKU5jZAvmUWA7ePyGhqcNWHLvj3SUKk
AA20cXfFQNYe+GocrWTnod0MgnxGCWmBuYQM2x7Q+BKOdzsB6dGI4Io8kqq2hb3qVDN7iPBNxg+5
AyU34xRCk4aQI/m4uIBcAenmQmsxVQ3sFRCzmt6uH3nemEnjPhNdzH1R++EweZpT40hmJJFXkZi9
e5GUVUBMwTTj0dIvMMfyP9v9SEf65DLjZL3ojw6Z2nige7cxnUm9/o/jlI182yT3mV1P0WoBc/65
aHayEKMuFVYqsNZb/dON6U6zSVZZYSBj4/q9R4oA1Nknr8u7WYGlHrFNDSzly0T8BZrZZSzkrnXf
N4Fs5epxqs4ss3qz8lcRAF02IHuAGSdVHn5PQaXZ3En6uMAHh0NcKEqliYaYwW37ZDLbKBe7xL8o
QJuS99O9ylYSh6u4L3Gp80lCR3Z3CrQC8buW8OhC/o8vM8sVhRB4/jEM+J4bXadSY7ijzf7uewY0
NnRTS6wt4rev1DKrogTBgFP3+FH2MsFxha7d0aHYqrkknTNhZB1fLxY9PvGto9B86bSCXNXjMKcB
EiAYpI2ulwOz95Tu+JOfH2GgNI/dqXdaZ8r4EV5LRbXHefjkV+YO6tYGeChEQKL9vBbgRMo7kSJ7
efrc+gWte83hmtN1D0tCX4nOyMpTFMn9/3gFAxCgRqjItb+dz+OeBSgct17vRFz8/NyinoMHD05p
gUKMZx14aGhJVZNXFXwxiPOM7tl+9qxWZvFJJ1SDQf3z4m17aLDaePH4s8oAUnTD47jslupL813I
bBXS9xYwr3XUs32qXXChUkhHb8oNj6eMwaNEzqKoP/beqdOFoKF13I1V5W5dLzHo9PH8glXdczoP
gs2htptoTjXaQy/te6dcBBnGeqXC2+DYgBatprsuKlE0zKZYKD2ZcZYOb6fdubhDbB3vKOsiSyst
fUZ5dzC+CzSoBN9tR/JX6W+AxiwN3spPlPluVBOT5D5QVOuqpokUbmnbwlEA3zIjqd/t0EAcmgFO
LLmKOytF9r2+4brHk+SWXw5hYlHaZXKW2DbVCni1G+FbNHvkQmc1fzmFRAFxt5HmsgQ+4ErIxkax
gtRNBQw6UdO1o1cC773i1E35R8mOBQthKsSViurPZ3ERBeyjlEktlvxXeOB5uexgCXwVr5Up3YBA
Aor/EJvSpBVDjkwE6OOFXkWFhIyuK5Ix4OPYkNEQH7lnjWi2T4p++zgc3Bi1IFpDUkcX+JHNh3Ht
gPAcbKxpX/3edsFts+zEkkkebSveRzVQkcBzXsYU4Yd6X50WDhryM0sZlOgarAaTj2W+vM5P7B+K
C17QM04JAqSxAdSzOfprlktJYPuOvD8AytNUX0sWXuEl8VmVnGGXRg7sLUn92iaP2LYHHMiI2WFE
ScmY2V3UZjrhd/Gi6Cpe/8xopw440q+w8yusjx+3XNUKbgyPvs9zwjr4hNVaRMEixO/g3fWXDpa+
jHFXIQtHZYNZh5KOFEOMVGOQodcbuBsftWVsgrjb2/4esUEw+0Ix1rjyGf8IvL+nyv0RvnS3aUr5
Nu507kB+RV35Nbu4IV9wP3jHzkol/SjeGdxHwAaxJjNHuAY96n6cH15Bz2FteFD41rnRtrNZO8lO
3WTdqmr4gfO1l2SpPpldYZagF5mBrr33wRqZ5o3/zZbGqftOEbs7TZY7HlUxH3Y+4p+JXL8auxUO
WKpmY7KaCoP1ohFxeqZNoa35JJGK0b+BZIRM0qHCIYVVuV+HF+JtAmLJVq8RNF975ol9E/LCZ9S5
3hc3Vev87rgExbdTEVNFT42uWtEyBLP0Aoa2uLxtox/qSAqX7uc+gJoquETUlw7X5swRcovjzPGE
v514yiy4U24Qh8j94YoZDHov9uZqNPoXzy+eG1zuvEE32HtxNDgo6ilcbFvjBbCnvuFEo97NoZMk
PFq7nNeDweFDj4mRhZBLKgwP4irRGVI9lyP8XJzNYpwaLcEflSG7AzxrTtmZsO0bXIVDmr55flbD
A6g/1ZDySHvrmi12yEWjDRGI+7cHU2VJPerlVRGvtUMEUCL5QGnw2z7vW660XZ68py1zc++BUn+R
5kL0GLX/bz9NlHljFWf4Brz79F65LIE0u7AN4qWGfWGeitPaP3WefIpqy6W/4Ljrba6mz3Z7XuuS
CdxzP51bsLyYUW7YBD6JpOgxGB/1kJcZCLcihYkoWy4XYX917Alib9zRBJVuSJ+DJWp4UiMOpqdF
DHTG7PVzF8TpMv6X/L75OQfnV68QmsuWY46BZgg4ZJGnPgw5iEWx1RVXHPexPO7uIQI+kgZ7G4q8
E7d1oPW2ZZSPzluw8g6oVuMYSzNPwTYfr8cOXsZmPYSSfZOXZ03O6PZQaB79efndEGNH4LHZAgyv
cT++U0hmieMadpoWD9euTi0M4MonjezN4NN6nVLsumggIuDTE6YUdLOnTbN9MgwbpqBgKp/oEVi0
O3NBESYnxSIkRTXRXATIzITeX/5tuEZhYGrwlN5vdFcj4tmWpfaeaGkIpBCYMEXkpGCIVZxeZorO
MjVsuweqTtU5QyVFQpBbZQD441U8AJcx3m+2e1MfnjIvhP5vAGa8k8XqD2fpFAzd4Zb9FrYnHuU1
aK7gxZGDSTN4lWa+MALFsXwKwF7OzlU2rvzTbxVbnCDkps00bhpnMZ8dg/u2Nachjl8kV4aSC3dI
/984VeiDXY9pnU3mxv3cgCJqrsjpU9u3tR2ZEdqYekohBow0XZQKgvIVf6ksrrt5HCe7hOWq4s59
BlRuQ3C+IwwbdhXIkxHFDPFUnbZuUUrh/xUv+V1ZrhCrqJCI4tlW+5gRbUcYQ2w9YsPN8KynBmDM
C6x4UQfHvpURd+9xvvbzlpnpukGMq6zCeQRjJCgSS0QhZwnOKIEQsMYtIPnaNxILX1L82FH1ee+D
yjcVU1tnEIL2EYRq6wmlaqdzi82XBaKQboTUIMvaLVUopD21SPr0zH/G93yR4aUfTfTS4C1KiPah
VnLKnLFAt3ZJIWa6dpJ2ZGBhFTACI+eMp6vUn5xwFeOWiymqP4Ezprijt/YvhmpganOihUHy+fN6
FgleMIVhvoViqJSs+LoQ4+B8r5/D8/+e4fVg7EsjsVn//TTbsdwpW8AGZnf32cOluLQY6IiCIt6J
mYbdwNoCLuUasRrTGxVrnT1d//estADS0lys74vwpm3Jq+gcB5YGaI49LkRfzUSf6QDJxTEz65+X
cJOuG/oTYZLNm5XTSWIUuT4pYZs0rsNF6UJPsUo5Jm0c2km+ZDoekUgXWxARIqzN502VB5BTe2Om
pjx/VS/NVSEtlYjEgxzwXKWGDqZu4xrrMzPyrLhRB9hst/LsmmbUnU3YEMMUAJc5iPvP1gGKCclA
m0AP5IA+av2Jg1T+T02Jv5ozMmT5f66pcjdxzngW4B0bFwjtcr8FlG2rcs8cr5M6sCbO6ab1BFDV
E6HKQCIa8pGy2gkksnBt3t9lDEBJMkXJaWgeg8zU1zK48/y8uqicZflTUGZmJHZWhdIBQHBboLBF
muKoj4/z+mmwavIyGmemq1wOhnzR16YBAmMM7Sht/1Iw88aoq5IttJ7y2axYbUOYKQUjREvH8KPv
Rg8gUJ4aQGEVLkHTsFu7Q8FiCrpq47wEUwYxGdxYv5weDlfwPeKkfr7SS7roW3mzL5FUgOJfUGyq
dzJc12DKWoS42JMYVbfi4Mi74caty1dprJyXYoPPlgoUjaSN/zYeXUsD5hfaGAo3Js8lFZHILE2p
GdkVvfRdBfQYYMi6NYaRWD7SZyJyhJAsWDC0ncknLbZT0CntNU93jKgxt23edZWYcU1b3hGq0xAC
NXQKnG2Sq5KO0u2oFJhCdFnI1a8qgTWuGXBTd39h09NAFQL5q3K8o5mTgGv8zHEZyaW8cFi3r4It
IfceJeDB35SpyQmQB9mulYhcdWD7Xz2jvbAp5pnnxM8RGSPUpXGu8+unmNVvHiUEx3RYG2UZglnH
Fd6SkDDVGVIPa49g/UMjeslnc71gWjAkFFyrQ850+HjTYA+3IrOgSl64ONqXkn5bBNifq9GVrnMn
ZHYCxpb6Rnv6OPPuu77KfH2q9DRh6rCRHzz03XAng0xdHmxR0Uqbuvqs5JDL727TTGiRo5JXQ07O
Rfnou2dm852z0sgGvGI94k9YpXuhaxqiKwOQeW83nbph/0d7069frOzo0KBiQyVlKNh/Jko7CBXp
jnComtbOce7PxlJL5DcJn3XQIr1RENxIceV8BrBQg+nFkgsj3W8GbzsyV/r36KUJ9jILz+JtTgTT
JclGV4keMsXsJarCs/vNNGeQmE0/sYlwmpYz8BpepeRHruEFH5q6WM7GUKMIfL9SaAUZx3n67gKt
Na7dhFZFBbgEIrARam+oZQcg1JHtu7r4sLdJmpDiWsAFjELiX2lx4JAEBo9XwOiCDK6ryn+hKgYW
4MUs0bfig75HALi5/O0ZPjmCUFr2dSyS7IJSxkBD5K1jumpcvpDyF3xhWl+JILBRDYVyBovkSq9g
vlzXnzo+PZHrQ6U1/rCZRnBstOirfyAQNN+g2sFpTDCh24kxEVHTDroTPTEDPh0QimXdPQH8XCf5
tYIKVIa/ps/aeoPrThAmX87h9sBW5PwOaX+TAXhl1d+8LMtB4x9DRxh1kqEPhxlXkP1f5Mx2Cl4D
gUHMChbrkpJ+9hHDXb1mc+iq4hN963lAc0MHmwVOKqb8jy0cDDK9fk5ezhuZnB9t4afp2AVwviT+
s+1AWWVADUnfzOsdlaYflLeNxNIT3IjQcnkeVN75GAmqSLabSBS8zF+tQaq8pgHe/7zEABgCEeCt
Mb0VPQguV60QklbY+t7efmPTnaH0dbWeqFZEJd0s1qB8PognQwE+8XEvh1vug46MGEY7EQGSC9Dx
KtBJbsJi8h82+km/+b+rtNHLuqJatvX3HZkSHLsDdGpx18PfWxSVTp+atvlb+215/DNUv2SlwPS6
ND7UwSJ4ZIq9QqUbysr4sBlqGP2hj7BnjhLHpbbUUxBhI+XT8iVTWgaygZ8dusA83+MTbS3olNzf
1dceTn7GPrAoTZHXI0tBvdadTHNWCvnQLVE7ROFcPWR0zEC6EgyWpqEhedDneuyQ4zZaya8fbM5d
7zGda4R7/pgyRqCUBIxLqJMQExLSPAmIlRjsp74DM1gQ/oJjBmZSw8Am5ms/01TYDm2elsCjbsYH
bYEudW879YUpwDJQo/wrhQOCdVgFS63FB1wBm9hkcvsKslNWHsa/NAH5pxOSkMqk7Za9qQ7SF90C
pGMH9Mh1Am78yn2Uxwo5rjXEyD2nyk6lmYjRundnsoRexPw5cZmAiN34LnOjnaY+mhvMr0V3iO4J
plNq24fZcaRs/Kg/bWfUQ9K/aPE2hFrhTbCFsE8RQpmrxIZev8m7PVm6mdS7TkmKmSGB2J7JNbtU
Lkwxu0cQ8C7D5ZcN8QgkYdnAHAW0m8NFPhY4Nvx9VUj8xFa/R7CZ2UC7/c0Iv9DzaVcXVt7tTd2F
agdtZpWrVuqK8R2RSbIaCf4JJ9uoQi6HgsbtX+26eMGL0VapQZ7ORnJJeFKZebXyXzPdURLa04IO
Mmw26Qt4wOz7wW1mIsJXC/jVR5K8JVDKXkNdlVlIeHkDuwsHTxwDXO2ishETqN+34NZLqBnku1gd
UKD8tfZKEgYEahNnDIJtDoDZbxfnBAe8iARS7vbC/UQK60FOOO3X5W392K05dnOcFFRsJndz/wRY
Nex08Po9GydZS3kcF+BjLlGBt3a2g3TRr5ab2PqAEKy4Nxgf6NXN5I+2ePdqkhkKvqans2b7afJv
y8TqrAEPwIgYC0nvpNU4DJzhb+8UUb/SvOdV6hINtJCTW73w93DbKvXyxCin/xiWPMdjlDWvR5Vo
7xggMMjhV5EkQHWCBfkWRTpzL0fr4qBsinD6rZdH6jOV3wDKqxBNvIQY0DlrTa1SC/BqoGlrAPtV
0vF0Cv2xI1mw+/FmgFB4D8PIH+qsZKEb5hxcqh4ZsvIkwLzfNU54zAqYkSd93xR1S3UdRl+u09sP
N7Tn6Xi8PYtOw9KTiS1DYp0LkNCLXcmZtvHgJnP2MpL2SKT4sKOkYEurDP037X9vWG0dYZ6XLxDt
ELqw9wDULbsYH4paPlgMjpoORUZ25MAXMybItQ7xxZBaM69HE61ULVuJETXptPf77TyL4SivWZxh
XSKnzX9nHc6OEpZfNIqaAuxPmXYk0fQBfUHgevogfR81WMC3+pkYYm1L4ZUpK7u2si7BVVsjqOBq
9Se7iFXJ6sLSszDnOxSWc2iRaw0NGWh6wfEf7SIJBICoH2j/PwPmxiL24UcapDQvnRw4fHVI949S
hi54eXtYUi0k5Xb8nMm55LTWvXBY/TRg4PN8sl+I1LwieqZOC3bUV/+G340GCeql1QKIU+xZMdkT
gw7+2Kce961BcKJKmX96lLwd2KbQ30k3xrTYoUEPOH7YgsUC7vProgdqRowzGH26KlQ6SaKdyrle
HHU7evlfwhCB+liZMK7ZykPbSUjBaccbiePK44lczOtm59Iw+BrDsIT8hUqVIotXd0ayr6R6M9Aw
jVA+4Bnd0uiT5H2vlOQKMfYxM1/O+XWhIVeI8CGKKLyoFqs/oKppf/nh1HPB/4zu7yiLK/9psoxX
8Qr/Db5UrGHSqKrweLOZVlSgGwdIUiSG4VWfmVMp/WtLRDxYN0phf7YLGtx3ZBtokX6fBqh03ZuG
RZYHwK0sWPqpu0yfY8bBJ7VpPdzF3C50YE95Q7BGHHPwRLTThnLZaAJPgTn5UIFFthAgnzhd1eAZ
lcRVO9DVOt76lMUZHhNuPjN5VqDX2VYG1REZKTERf2P2rtpXfdxZYQCemAAoFKmkM73tq1IjSZm6
kK/nqSPp2L10+0u77mxazQk2eveKYtQVmysK6ajKP2laFJR2h/67SjO21YiCqjpzLKdE2PBnxSPx
1y6kbu0BFHs2DfHOOrW7uACyPnJHrdt/wOkFw2pU1A18lrTAe/CLYRKapsuPFLqb43ZbhFUV4/v/
M4n3KdJDNuYPiBpfmHwVt3t8G4ASfMoM8DPieP4/JqeLKthl2UN1ogVfzsfhOTcM6qElySRMYSAg
gb2+NEi9YRowRrTBGhawDGN2kye/ZgDlB5tQLHZIPH0EAp+0VBwxAh6mIO5+4K2iLeSnmVaO61TK
B2w+i438Doexg+gRsI50RnLYppTD/3niDewA77sxc2RMB13Mc0bZZYKjogq5B7Vd6Z1MLZTiIBZf
LIQ/WEGQeEK9OiRbbZ5xlp4RF0wbrZiplhSprjvjPjako6BE+1ZYjOTZIFmsUG51lf+vXVC14hux
0eyu1EgvZqy1br0iSchG9Y9V+D3T/r9mxqYOI8kWU66uD7xaUASuX5K3ooNFQ03ak+BusDMSBz6W
yfimmYiA4BpB5LDUW0BAPT29vYAkLbPBNbCFaLinCsj2ImgmXrdJxwsk77EXf+WBtFzDCdeeNlEi
QvmQV1vpJLi/xYSvQOWzX3UgDLuvGgpBbIrEhw23TLNOG6PeWlpaT4MCt0QXRlYj5RQdcdG0GQsT
OGUXqb2PKgXw7IHXMoQdYUDHsxXv7F0Kq3DehBXUbu6LeFjQ1qkB6Z1H6/xH5PzV8MtSgs6nsces
eaEcr8NdhyrkvCOWJBkrHFqsjWwXwRCrke/q5hjPjHixIEm2IAYgHU3gi5DrFplewBOWDLViRIAl
Z1kTGk+q64KlyXtg1L05B6bgddPQvZsKysDcIFprc9ru/EULAGcJQaHF5IGDRONN2XctZizRaIFf
nrji3qm4sFK2/OyzwmBeUCAG9qKLYe430FL/CWopUw3yKt4Z71E/hQ/SnnXi2u+Q5mKopJwZ8qyA
Eshp4+JLLoxaFH1IVbVuLnRarJL60jWakNAnUVxT8JSZ1/2UNG5isQIa6NmPc+FIdj3w34pMjUZI
kEnsGD5NK4f7Q5mgMXyQQ8Gm18gZISuo67B9O7bWXrMH3hFhKChy2SfuhQhFryd4JUW9kQDUQDV7
hCXsH2opubxEnVz/sjNMh2C9lxYb7TM754VtqFCul33yGLWRvcfxEVIqTTnHKrjhJN8KlL3lN2bd
HBXNZkLheOKj11nI724IgCTOKCJyiUwGua+nJB9w36BJW8Fm1Y+gSqpnF9c834MKs7jm+p1p9q4+
ln2VEYVMJQUEpMvGvN8PU+uq+eeuYynLqrm+9liRFNRaAwMTrnXMnmm2u2r1xFm5i5OZNzNMaIBq
OxN8WTUHjLRsROlvGadRQKIVF1T6pkPwLm9PexW9EW/H29auV2+pp8pmH/mXRvCkZId+B2kbE0P4
wWMMXOxvmp5HODeyBIjJAFprrFNIUJa5pbqRjrS/Jk1lSaG4DtBFKB2M8YI/57nshtrsk7Ow8sZh
buXZJPqXqxZ3rJyaGghpB79TLLiBwGftoU0GLAYBxs3Rg2sCX2H6RdvXbqx41LEP5SeybQGSwMJw
ygJKEXMp5dRKjVWSpzc4SjJdr8T3FFLvbp9nuIOIJSjQ4/lUtO143CtwbzqsjNsO7/IXBrm9pr/t
2O3LSm4LFog53NhFDcrsYZoWJVPevh+AMKjUvrg3vqUCKmJaS13Qgn4JxkBYbEIEKBx/kGMb9HSG
fG29B0leixTujV8/x8QP3ITueJGsGKSihhBtFOGIhjQiJhLC12PKQ0uZmz8a+vZhkaVCpNQQWAEu
n3yGCfANxMrDB13AKw7H0SgVqM0Qkp7yqZ5DJ32cE4E3HT0lbAKSjei8dtXMlv7lkeoLl7cRGGve
qWht5PTy6bc9010DzByfQ67o6oxn4uKcKS0ptuWvsdhQoWCJvwRi5OuFmvfXk3UyRf7ULAahWeo1
qYWQnGV/cnN9/Lm+ozklsChyW++xrkfzCsbET3KrDxcx1feiLbvQs7nWWMkuo/zM8iYBqBdTNMOS
OJ8ypaC/kEuUqAdLojj+9MoxAhK2WWc2drBhTRc0z8bb3kkN00Fl9G0GNpvcy0GlYdcNXscRmjgz
GPtFexAjHZyaM3iTGY1uRj/VD/lb080bRsrsv7zPZi69oYPwwZXTrL630ESymI+UpxmO4O6Qo2TO
CaHCtcL+0ZcQNaOh56g3ofZN/mq+5BF+qA1vscVK4f09vxOnWobMi3nWKKs+oNu2mqVExVYof1zh
Lm1Wq5rDh3okIjHoS2WV/Yd3YLFF07wekicw+Pl45OM5Jxbbb/aQhS60e2lOWMymFWinbg6LZ/j6
w1l+TpSwwNLx9+WlPnwTEjQIzgyoqKR/PoQeUZdQ0iDNIUOdzuIG/yNBVBrM+eUUFJjnu2Ia+z4R
4DcZWeYGb+0mCW3PUAkWwJ4L3QFzY0UEwpqtYuz8tA3k+cywtXudz20WXFOZ8ijsVlwyQjtot3jL
NlR8lXhPAWVzbxGekjKkxnEmfthK/351R8vrPeBHYz8mmxvjdSSyNBkWneQj5djoOWpQi7HYK/Ia
YdbagHG0WLWLOIMmo6motTL0bW0jk4O38o53VM0KYDJJ0P6fxwFb2belpWy3x33Ael3jkRCSYqd3
qfRkFoqTehqvHTZCxP3fppp/KU4bcsKCo3b5fq+Iu0TPJr/QTLUUxRM5zD+WvVQzSG7QhE9GGtFX
MDOIsCo2n44UzE4OdgJQHw5vKDX4iVGThNDvcADkzOcNF7tuSK7lQpetjC1AyAv5NARF+l8VSTDJ
q3x2sNI3zx01Ps8uvfujdNoSBJ4gMTD2bHFElLbKppYzu+bfcx5vjgr14lwKR13YTq1i8r4vZXtB
UxLMyQ4ShMhNdu0YA4+XpekttfbyjzoU3LA/QTiOdiHlWhJ8hpizLa0SDy8DrULDxssG5YP+3GTy
F7iAcmfKteXxiTfIRu2wHIbNYYCcKQmL2rAmM02Qy3G7ZVD4hMp9lLO3vc43RApl7y9I8n1iLvJQ
38Nmx4YOHk+5D7PFplM3Z0K9mwi/fMWXWkWZNfh6XAHJxioKQC0KFfxgB5/fimx4X8cVvjt8PSgo
WUG7gR2qAmedKnE4AUYcjTl9mUvqnDussGoC0T80N5EopR5Gz/u9J9GVgxOb+W2+n5qJm8IroHBH
afV3ljRlU0Ssj9TC8L/oDn2JtLLwyijM9thYpq+6a8uSmFkPsi5KGXQ3WjDMhuh7doZBn9MSk2+d
Y2TD71N1m1OEXQ24b6yQchO+vXHr2kzNhPDbobGckucZm1kuj2G0I0iw6y+zvvbshaQIC9+VeDG/
0zZeQMR2gBieO1HxsV8IcJ4OV1yuVbrz/8JQuLeqnO6JUYUaREpwycaa8lW+UhWzffYQM4u7thOO
YOQHVF5hxR304NBJCF514THDHF6vqzVgrbFZS9h4nDXmy8yoikc74TTWHQ2jITlkaAXi188aVJYe
MU8/QzzcRQAo5lr3qwrZRLKBWGvkh7o6Vw1xqm3FkRHkR0a6W9RBYVm4npHid+f87+jQnKSIr114
GSIyGDyaHmhkSMQk6gwvCfk640WiRfhO0EFZPxhizHrOw5t1gppU61LHopb/slfKxX5wTjZBUNB9
jEWFb9M+bh3BPC8kPVniXF61zbys06sTbOtZpXgQE4T8CFUgKcL8gxhS+OYOGWJSbb4Nxby7fnjh
VNeF1LddTdJ1KaOxoFUlW0EqkP2eWrqr6tP3TxF2HwhHK1XTfmaarvfDsHivFGMGJKJ6ovI+oe2p
dZP86jTr1pZhKYqsqk/kxneXjdKZ+/zGQeTxri4ZcGTlQ5rADhPHAO+SQRwK64/2JplvQzfeRHK6
Ju6maOKbpZBqe24xYJ/xhdzynxJDMie7nfE5K1Ate9W7xsPwP0Mcvb1cVPeQB8GZ8NTRUwW36FL+
WfvCMbKUI4lK1AM5dcdEwtPSkMYVLA2XW21lftqHu4+T5gE8Z+A14KzojR24iW74RaiO+bA9wmqj
47qHSy8kfNJDmmJ0nbFlrV2rtIXrz/VFbzACXXK2qdTx/Cbt5niaC8tjC6jQpNF73uJM3+ygotA5
DMhjMCm4htfjgGlO9JUZz8w6N3f5J3zxpEyTgiwFi2rF5ADpSrSykNg2DOmg81iyZ5H6rzcvVaOW
9yHQBHag9R9LSwwvPJG6Z/i9Ci46xQ+lKVKNsBbJZtl5WcbaLB2Wv/bCcpuUxlIZEMi6zYJVS4I+
GGLt19nFr5xzmMGWrFfSKHdDybFtcpm19vZUw2VBiZETZlmTIiazeAldHM6tZ1Ei0S4TrKiW9T5P
F0UdNcw4rnAjtsKsPu6s2HWEgOvXpAH/mk/C/CsjslsqiXzErSBNPIpP29HYQ3OBur76waBlsVEu
g6w41/7Of0ctaVvCS1o4f2+6XButt4XhLSl02caZQqYAaYr7oazrnYmkOLm8x6IJ4lld+K+rLaZ8
wTv1YkBCZsd5Xo5lOlG83zORNBDSAkUuvfUzgmC0o+vqjAh6+HG5rlw8G2M6LBlxMWZ88mBJqmVp
stQ3oOP1Bzjm+KMkCsTEauuksjnjPyGV9e/2GnZ3dPvbOXWzlJDfGlooCrFwjHMPd4Lcz8Ru/1Fa
ajFky6HzFPqNp1YqA1VawCVpa/eLY4EMVdiBnWhy40HLIjksySlFPlzuQVztR9dPBDG7CHFBmoP6
dlh34L4gobZtLX4xnig+kTSuwmKMyJKG52JbE1Yo5dpmb1YRxqONzT/iJ12kzEXiOXOGXfmnC934
qhTG7hApHTbvzd9sn+VMckQpiDHL5Vdf1HvQlq+guH/BuKEhQMI2Hea86II99r28VdDa4LWtIx/Y
sEMHlaEZZ9bxdkkgm2xBVVo+NKq4Lc9eMeveg8sxJBdX6LQz6E110E0v9DeKlIFrik1UBpXLvY2V
SZr0YyY6eTb7rEIUMuuKckAdfH8CgMMVQi+wXjrJexZqwYs51uyTF/XpDHnbOEOjxpyG3KcwCIBr
Gkr8S+WAQLlqyuL6h2Akfk4paprKeC0kaT0V0d1SbFN54b1eLI8uSCCH76DYfTXKlJeInXiFazoP
5waNNHzHWGy6DPJTyFOYn6hbACmloVwtjmfvwhSBAsrf19BK36uzVlssbam4/W2EgSB1fyS3nReG
d/FNFG02paY9lsQzw/0QD7W8HObSqpjZ3vzV7bXKaJT6utLgoQHo3+IIG5cHJibZ377E3/MLafv9
xpXI0a//bIi9QHlV4wKimeA5Aw1b1eAiLYAnOQNRI+fDad4x9JBrZgsCKP0sQ37M1DmXsQT8iAIf
nk+7It5prGW8/e6p0YYoPn8q5yFc17QV1u1jQ7N1bYv7cvf/1BH/woaOgpYX5rasli+WIGcScYTl
9IP8edymcetPC6V9B3344dzcQGzkLKq5njFzSD/RTX48PcmwP/NixQObnHcBH1FeVjExrlYozPH5
M7CPXsWCEBuME3Ij7MKA0HoILtJEA8WTttqPT/E4WHHbGkluUL4mj6OhyM1pi3FVCdQA0l8XbJIp
RvpfeRSLwIwAKwHbpCLQg1Cr2xdrB3qdJiwe8ekLjznmHdcZcHVbizG6TkgvJ4G6ILkyvAYuAlfH
j8hcw8Tw82MAk0+e9vd9mtYOEFli0xfx42Pgubmpv+Ox+yaXuiC7wpO248kz6debaeDhincJHGSu
ikeIOrpiTr6JlPrgZgeJLS9hI7STyv7ngMmZk0rv5HSaBWldSfH8zo9qEgAxDWqGEeYB66Kgldpc
4I2W/v0f3ZhGaPGsOBbMKG/gu++8C4/onva9EcCNuhTOnNcmmcBYyLt4zGcN+FLf1jiBAuVqyMRc
+g0JNvt7eGAEYh3fSNWDzJUiTbmd4WLCDgl0NL9U5O/aZrjADQqubiSprwg5SBUlRyDzZUrwDXRX
L7BOVs6FPd6W6hPhVyO1pWR4i6DOeZgVlWOOPhvH0p5x2yO/WA8/rPody5UhO3CrrRKW8y/drosn
XMcb09dP7Sn0UqF/Vwhf7R1kohZXTVJjNVgFwrWCt8GsStWTYALhGHcYXJf+7+1tXcMNpRkZrP1b
+q7I1SZkF0ubXD+9gzAGMZ8YHfoYf4saV91RpjW7oXHtBdNLOYfTgVW9LglYWtodXuN/4wI9bbFs
qw97WaF3CvaG3veXSV21wdXLKmZviPk25/4CL/17/+0Ni0eoLX8HVD63p7aS+9SZUdj+KDf6ceBg
FyOWWQdkLzOZxIi/Qi0eZELX3XpiSEtXqYamItywj4UDkWomxRErQBblh7LzDGKVT7+nG4zAbOYD
FkbR6BJ3DoAVw61WjRKJ8rm8wVX1j2JEBvnDVXC+qZ0vYAcALT2kkT3Tkq73x6GIck/z5HBBC8V8
2Tp/VqeR3rVHAX9QyTagV08SyICfAvT1ebARXdr9L9VNxi+Gz9rijA+wbQ3sv1z0XW+XnJpaRRyy
6+fV0Xa2WR08YI4dzcSrr0uVmF8A2nPMbSK1qkuvY/dWN3mklYHVsnSmwFkyeo6njsskM9RGd4Kn
5NdIsNaM5gWhMhgUu2pib5JO8BvptQvmCdx6KenBldKzRSjgGV1tVC0yW70c2g/lEwms6Ai2YYAi
EYzOuHIfOsJNdy7oYZ8/lrBuIk1d17R13fpyoIfkG/bCU8dTyBCHyslUFiQgJiMa5Nw4PdI3T5pq
ySE717pJF2UvvhNT7jQaJ8yTRAyEQ+Rwk3ZkR8ZVgciBByzhtDZ+OfcKzbRMm6KYG8ycqVYalgOF
Hb7hG+0dpyiJhYNBd7xnSan8DqVni1YpipNTMTv8SuqBaTKQIPk1amt4+4GV+R4CeNQqXbtPugjr
/F8sDvBaujh2A6pz1hp/U7Tq+epvv0FuxqzkLsjqt1hZBIVYwFJC8itqO9ATHcaT3RaR28600iCS
N3LeqXugdNqdbhU/i5jaM5lC6hgNDSOvCZV0btqYrC/+FVP1h8nPO3ORU8vYGGm+c3mx+P6pPhXV
Q+UMrBcoR9U4JCu01LSbyZMeX2Ag10k9DRWDwOFu6UrSowRf5tiZrkI3nwOmsV3w0C7BMZqyTZvx
nI2kbMSFk5pzXLnMd9gSwxg270pCfStW73RBc17hwxvbXC5RgzQTQMaETSDje9CyCSkEDH3cYYs/
MPeTojgeRbz6TWWW6dVzKmFXbJ+uTpB8oc/z8lHscUjHJN3dxWftv/yM3+nIrVk5LWb70jHs0jUb
j4qLTEWBbvcxrXDWhPrBjMRzP/9u8vb9dnrVpiXLmJY06yTHyN4K65+kOyqyfyUl259L8a8togXJ
WJDtCzY2/RcJx+Su7hfmys6Xul87n+JOmUjsocvuFMO+/sJaU+k4/UWe7cak5SIoqId4VRZgDwj5
pMq2sXWZotHXq781FHT8OxWkZilFO/TMGeaPmWGDHA60g5Cc4/lWnORXGlc7sk5Wb46qWbUrSJCt
WcJWAD3V6stdWCKZINHOystMON/H2vQ2EGkWEroh/Uy2E2T2CCupi5MfHJVRKEDoZuajakY3TIKi
cW3XBWjg60V9zFnvAnz/2gDO++7jn4Ayar3q6YqLwiB9GZvLbJ5otkC1zIo3NY+LiyRUQuue0QdR
IFu1XgxqpQO7fBrm2BMFCKbx3W86hW0NTOnOLfdq5N/HQfgr93gjYUl+YrbzWYqo5bHe2RewSlXz
9jfEZZjJD5XtKzDRaX68hWhgeH2eEf36MMM/5Q/ruKJiIcAXezQrJCBsvqUKP3gruoPGiURCbwMo
TaoaV7U8ZXu8uYaxsqCXSJ6B/+Jt6yzlX/p1b+A103g1q2ugv9kmigl+Q+1ydlfse1ijIp3MU/xG
LUpnhfHVURU+UKad+p78kHqDAqsrRkwFWTjjxkZR9gT0APnTNyvmUTHvi1XZWlhMDrN8HS0SuQGk
V+NDoYoBpWASTjoz7JEhhYXua5fSF8mnoakgBSFQvN/KRxrJX69ObEU/A9bT6XsnBJQi3hboLpPj
1ic+LmrM3YN8lgvqq9jkiPUbxkZMS3ifp+PRNj6smxti+VjGwAxwwPUY1opXkCabUIgXm/m4X+Zw
jfOBL13IAuciLc2yHcDpuoQJkAzIjQt2adH9dWrolJ0VV/IWq/vnAicTfXo5McXiCwsq8S8ULUYZ
8F0Wg5x2Rh1xz0H+i3PiK1cFXshj5Anr4g4jjmCNIcYB3gRBNrFcTCBPPyew9jilmRkvnowTaHxv
Qe4cblZQz+ybPNiJ2Un+0qPJXxzg/KYVOXjCcYq5xObRQMew9Veua5wjbbfHThErpHgMcFjjBWVv
wsDARkpkuxoVzDmT4aDlA4GEHDCyHsc+Bmm8Gk6pdzErJTc8shJ8MrKJGyj/S9Jx821+c5GMQL4W
8omaWXwhNHKoKbbaC6O3XVYOxo5K7cqED5+d4gUokDqIPzx0rMOvwfLYUifKbhTMuJp9QDVbzpPj
b9Ffhd7AgtHlKb0ZVmIobmDhoiephGuImsViiReejF62AkW8LzOf7laJ2ocjJZvHZKl1WWBcccJo
DXqbg66W/SGJfwsAoJXcV8eGiKw4Z2Eg22dPbfyGFBM6wzZe/pmCxCsOdTd3u8iWJW4trzzEV1x5
kL3zhrzlkLrnyGsFuinwLFZbnqXwUDPFMLYGnWf/ZgDOHS0NWByzdUG5RU5k8+atx/t2oX2cBxMi
xE10Y6Voj/aCHcRPxlLp6XC99DXpWELSu8N0kgALdV+AtiUCmtmvIvV8kjQTT4wBMdt0yKtpfH/Z
o+7HT1x6cvnjv03MCyHAOlWeTJzz2jZMv4PUEQn+MfuNULUKF/XQfsmWCY4J4iXZV9/ssaRTdxrz
C2vVM1mbymuOTAkd2/AJV92cN0kCWQiRnESni32q4RCS89xfDk+O5r/xPI7a94mlDBy5hpgpyAlU
5q71cN+m54MfaSrGksIjtTer1WJ46gqf1r7B/uYOChZW/+ZyrSe0GW0K25NqiSvZrC/TlJEzhPXz
EabyTVabVOwtF6brIZ5tJyGdEg/neTKERNDpbol/D1dnAGVJubX5vh2njG4f3S/XCySqsWnLWW61
vdwoOYnTaIYJ4SF4XZeUBswAwaySXN70/LxtzgWC0N7tthBpuLJuhnrVLNUC+9sAOy19OA/F8/Kj
HJQ5JVJKDMRdfFPkpTgb6VVS2a1dWq5Vrkcgm0vQhM1Py2EZSm5UycMU49J3JiJHZ6nUvKpaeBOR
lLPotQuNUAgPVU91N3zijNUtygGickyv/ji9SLRtUF8rKTwTOEx+bGn+Dk3jWNDJQxChL+yIxKCT
ChBbk1SA9n26psNuO1DQqkGJeaYV3Fv2yRRolSehwMQkD2+jZpU11NP08lXnPXNfKpg5QMier5Gr
WtUwyTCFNyIyIjbw5RRcsJuZxer0L9CO7WCBR+c/LPsrs177GkDIXNdsSs0jWtmqdkEqV68so3+j
BNNWMhUkW0RSA+beDZf3Q0gi+WDZJ4UCpJytHWnpJfYaFw5b1s9JxyAqAnwSYZDzS/oKetkMpc5E
Hs2Q1pWwybUgbBd146yQVD1Cu9HAMVtFY6ISG0JoxHp6cRkib+0XSeYvjoUgRC4t7Z+JKmAeL/5Y
xdNlLzAoBewkX22dEwXTrMyXmqkuQbtsGuKSjxEGnG+O24fbklcGnbmwjjwHY6bZZsn/Af1stF1j
ajvihr6bgjVI71yZ25JQ4NIcaa8pK+d9LuecECrVrwmjZpOOht+qx43or7BeySpJbKpO+HUtpynU
CctIYOgBl5bADPjVUhJL0No6eqviwpVrql4RkGQAdIcls2wcj3xzSQwKrSXOeeDidp2UkoCHL/lp
OYPB75prD3k0GQiEdrCCbm9yZ53kmhEVHrEa9xUO0KEwmz8/RNAhfzoS4QcDP8vXTa+W04QZigKm
HGpuKKPi3eqBSzoG48yI4USQZyUAXqyQlhZ/5nJTkCztiknSPcZxuofV5Ph5mztqASFpv8/WIKqx
GhraJ2juEKIuPPmKGhCCDq5ZndZp6Dj9aZDmC+kkqeiV1rcOklf2O5gbIxzMptwsAOoivmhobzzi
i9Wb7dXFaJoPQ4U4IYP5e/F7IFyh4vrpdyX9W152kDX5hL/ezpkz7nixhieRmhXlaxOGmGHz00qp
FlTRmN2/t+2dfOtN+Mzbrj5/kX7wgxy637pIDlc8gidYyZPyeZAaNxWQ1/n29zhNpD40vU6dDURv
RNghxPh5rxq+TRNojl0mF2KLeT67UiSOFn3ZNhS/TXAZGhUsvcCrcAif7RrBYNcs+PPyNs2n5z4p
OdGLh2KhdpmdU2LyjH1XPLhSuaoNJbPwkn2BjTQ/cmSs1PXdCfP/RnCKLkgCXPvxOW0IQs8cZDG9
fqfdmE2MwlQYGd+4FYR29JqHVnX8BHY+Uqh7MPBJgpnvFzhA6We21EKf9HYNRqrTXQShYcCOrtle
DZF8RPL4J+vBJnnA0WH7gWPa7Gnv8CNEBl311Ig9VkpXebel9MaJdLjSfe5rOHoJLQCWdIRC0hqd
GrvoCfDpYMN/QsCjYX6slACg/g1Ik8pd1gHrESncijUtNVhIGgJ7rqJW3MROGsfjZDQXUNtkJv4n
96tA/HwR50QaGKSqxHpCSvmD+OTpLxUJH5JR/966H/nDyKTk0Le3yEQiRDIspDNz/2FbZ5nHyRZV
WevpI56jDpdtUvq/MpUdXh7oO/Ybbsr8VkL1nkbedL8cC0s9xpmpr72qnFfvc8NIyR4YK7Qf/sv0
vJpLgx/ubPgUi0Dm9yHkEl1oYl15oLsQeKbyek7o11x/6VNuNDDYhL6Vnm5JVWtocg4SEn3VWiVb
YhM0ng42S4TMt9sSanauV3J2nyUdXqR3ORVLHmcKELMBGMtwuotRBsY/aSMK5WqZd+x3Ehpy253L
wiGK62fqW2NO6i2MSaxQPjM0UR0DHHQi/TTViYnun88rKtsQewLdC+AifDQCPVLaVADnzvPuwFtT
LGMF5N2S2nYUBr2Wgvsv1uwiqyu9vQQ6TAEvCtp5l5Dsl1AeP9UbNfhGU4suGtPumW3Tu+UF3Bfw
ECDUA0whldvfLgghWUDx2u0D7ziH3wsDiVKuZsLsKgELLSDbD2C1kx9SSu1xpawt6FwwRKMHMHIw
lC4i4yjafKY20IeM/Q0+p48LcQtd0PNQqsMsmmVcCXuM8c0WF6uOLSQ4txGkk+20F9fhe5f5GfYl
6EccD3e+K3HKqpLVwSYAQVodN0wWu+EFURP9+e7FrqoMqggopPshQYO21kOTgE/BEZ/G7HfXEP6u
X24Yt/maGQDKO/GQdVII6QIIF/ddUYdOIj/rXOqdlmqA1YLrt2FYau+kXW4BUu6ty4Bm0YdXfMYN
oNEKGtJ565Rx0Dcd8aVIV8InB4gueOZ5hqZ7MHKl/NLjOYE67y+GqC9BG/DS4/HRIgT4+gFyXUvM
Jjf7Wu58oALLAqBqxd+0bXxHrCxisoppOdnCNYaz7Eu799awOZBnKYKL3JSXzA5G8sjIk9xotpi9
vnvnWXSL1RUYFhVt6vQMRoK8ygNGa18aDbuqXwrFtss5q46nf2yjklzwmQ/FG7slEhKCw2VjEaSf
tAoXaBBaVkxIUztr7h+03QtQi/3sva/Ow7rDGesv+v9UJQTNe7AGu6rJRbL8IaAFH3BorgrIpeOZ
/5sCIEVz0RAvblOIyyM3DmuZGVglzLXwZ0kZ2FtUp3q3xSn9DSlS3Y24s0k5SZr/gpvzbmL2eKdk
O/6ICqyJ/qPsodIGCCEpjAsO9Ym8rJrbORFUfxJRnKjKK10DR3Rpxqjn0lH7fRGK+OqL3Uyqkq9z
ZE3RWuZqIjkJJ59OrXIPKEJksPyVqpnmpYqgcTJp8rH3pChPYtJny9HBUogwnM5jYQcy/UWTrAWC
YCseJUr/STp7J6hfWlpPcBKd5Zg7h4RDyr+6GLGbcF3nAjUN+xJiYuAHh0GTnRdE5TdMXzG14kW3
TasVXKeht1vfU24IQoM2p7QwvANZvFvaSL3ncHebnxF7GnWTDuZQrLU0mou6kikrSsvtg6H6ddf9
Npkps9xIdKhT69tPUuGKwzc7GLf1VOM1JRr/lMTNUj/XmMO7M06U+XcKfQUw5Al8UbhJ/lk5uVs6
Iyu3Pa0RQNUalHUfyUYmFsu8JEfncTiHL50D+heP/HD4IfNTFOlPF8FqkeDU1dIz7PQscf2pzaf9
5jNK025My9i9wJuhNTzvrH4rHhJmUykAcTy1JQ2ikQFH4n/Vb50LrBZbmpVnKNvt1vleuSCXd65Z
MlyuWjxmTjlmvmG3vk25k+AoMWDZtt7n4baFb8eN9x+0NZivDUr95TC1MErtEMcrS2v6yBAAiDGG
vuGEEES8FLA2UJb2j0Xv6F8N9GDlWU5FsvRgc4FRWoqNfNVPULdBqnq8zcs7lKK2FFIpIsucYBal
MKR3FFVX+qvkOc/rBI76c+h3+QwF7WAmPxhjg3RgFjOkmS1nczwB/N1lzUv4P8a/ZQnciiyFg7mX
IK5lewB16vq8WOfBa5t0MzQp63/TANd+kIG00rshsq/P+YA6G29kGEGFkJIwQ+9AeBrFzl0Q5Xmr
sAyvzFoxVwWs74+oErEztixp/rZhWCXLxvamuCSS6lrMb56cf8fDdR5ikYdMuvtssvkBMttIlWmV
19VKJzvkDKyAwV9Z+cFxlEgy8GH1sUmtWXxL5Xv4F9504leC4eeFmlI8nNexYVeVQEHHYXDrxAVy
Pe4r/kU8TsSf7ZJgedcoTg4EniZ7r3lvjCcSiBm9+cYXRjLiIyy0YsxggnMqXARGYpI5kp9jfC/i
sy1dBpSaO9aSQD8Zmtvs7FwE/DFpNkXkFTLzZcNYqS5peUO/zuY4uc8IY3uCkePo/vfwwN7E8H2G
sDbgDiZwhIQ5PI22jlfltvrWw2nBAWqGCTW5RGQ2z8jViF8FR5vJh2v9z/0nkPfKi5kf2l/+SDF1
XOPDo/eDJAriIfIAKQOR2B/4IS+p20HMypoSYAKJi9QmzZz+2XEdhsymvGCNH1tcbVoB9Q/1quPl
odypouM2lYvkkTHRIeP82WUSZU3D1SLMdahRcNRMeRkp9gOZhBcvqsbCcr2qrulGH3y8gltxs4XI
+XT/gzQHaWlpz28HQ1cVN380NUIo5+Lzvy5ZG4O0C11N4IT0w48k6KkOpDLTTkwEHiJmvoo4p0eD
AKFx3dU6ub2gaYpjvEan3EbgS85QW87gV1MbInass6bk73a6sxJmjN0l1Y7zpsimBdd42HqGd0A7
azec2qaZGD1eDwPIcwiiLoV828QTmwzlR7ZH8No9loIvwG/Hl4psUQI4iSniX4uHvVFHIrcu//VP
uoPnoDjy48yn6c7UvuHpDo9rIE1tUxuhCiL5MR8PSDpM0Fga86gveHhKpdt82+BeSgOOd81qllSZ
rFHVbwRvEJ9vND9tvdQ9Etx/3Sjmao+gN8Molp3hL4PAs792DwQrMoeY43eARve8Sy+6S53Ku4zY
bj0TNRQcH6TU/DF/KXGDQAazu3Ukp1nNAI/ciXNcDN8LydRHykI74qtd+x+7o7AFqsnJW0iopVbM
CNTR/NhfmL4SLOBBtmtMrzFJdjiB2ocnx9ogEh9INfuYW5dXjxAw+SYW07EsOUSN9lxHQTS4LciM
X8lfKbrNYZa11UoPVenJrQXD/cA8mjGugGzNftHiJtMFMbBQSbPxZdxp/6xTwtxRcdCPwDiLyVHa
I36xEDb/AgE3qzgeg5vgxfZxMsCKeYvnQp9bMHjHMl1KrqmyXrXeLtsUUJJSCRhxgIxbUacGBrZZ
VgPhbepEcI3abSRq1xNV7jHztn4SroA6YbKe2vpRI4Eu2/E45O3DbmHjOSU1+lgBIpqLwFGPSLLz
mu8cbMeDX04llG+Aq5wRtDnMQzEEQVWDvWVoYosa94/CNVidbFweO0Y9nNXOTUuIADLXWTOQU7JA
lCJoByV6b3ibtnKSxKsZL+l39KQrpZaW6MiiKrHJi7xHRtTErVrBzgdVBb2MxHRR6tTeVdeUMWLD
sfyLorsWFYaVuM0rz00XUrt9gF2eM6joHLDBQVdEjGGUUwjz0mHHv7ljV4hFxq1zhx3j79yoXJ1L
K7yZMmeCdxpS52oGB3omLHK0vYj86L5bUQ6lyRKlxl3UgheLt/oGkH5773R9TZXKTDsfdw155I9k
kBcRGZdYk48iIjJspXR1zV48UVzUAnXhZvcqtQh4lvG/4IQ2EhJE1xo6b2tmWnsjwOL5JdXc6xZP
M9z7/Mp/LkDwPzHczOn3ry1PHh3UUV5c0/9opqig4kwGlFJanx/XDQ+TOjH1LI+7MmwYpkke9y+P
9BdHeeKhiikZTHSScsxjdUjXK+2sseEGWF3c4NseVSHtCve+VOK4qthj77phJQdA8rH1Thi/K7EW
V94XhTg3Dov9t5eXzSrVhHfN1WDdCTaCxXUVNJH+tQt4YxqHq9BhOuJDuAVMgK+8RBSY0+LQVkNJ
JGhvv/+XwVz/GonJu34zOjCFDAVmYXjPIo8pI3CUoOeBZCliKHC6L8xSK/mJqe8vYbHl07HyLb06
rwoYMskI5nVdo6iy+zAgOuA/rUxVlmUvZhVTgYYRU6m36172wXeP0wGqBLm4/L/D9kGtTz5tBQW8
htR5hlIWF56voN2lE+hQfwMTxplTSHokhZ+XXkfSnn1LeHc5IvFagbAsKfTV1+Cyvt7XUUwnHmHo
itiyqmRrdH+7xU5qgmNmP2CYHln63V3nmOVavVelmF5svxq4mQ5bWPzRvJvGDBv6gICYH3chhTSz
TUw1CdtRLrdbt7Gq/3ch5RocVIwieyjFx0RtjHBGDZmLn0AeS01tAftq2Z2UUpUdZpoO0IHztYj2
7V/ulzXyN8X5SWAN+whwh7o7iKa3gfht2dDUcU0aOTRHnRhY7LweTsTwYgbWpQgKc5KtP2kMJLba
xTt5buycCMFN0g9XkU8kVN+Vx++L3C9OFhXDTNwtP1Yizjsg2+W6eDHjNXbJBAv9TUbHwkcKesSH
OrlzYC0m1DqOLYNA9O3qqDaJnwKNTkyxGFhkeSc9jwUNoJIs97t+Imok6sbDTjpaTn/mljJqGtYX
kZnjzLjWOKs6Qw2F+DGP+IMH66vk2DdPeuaZSqwKB9udu1hzib9evDBzhuNW9mk2PyU7zXV1l09O
qtJhsH03tPNE7Rwq4XFDEZlqRmfYhoHJ1ri8KvRT92tP2K4nmj6hylDEpnEAIoRcpFueThKb9nYn
T8hXtwb29jL0KA9VzQwG9Cn/ZJ2sQDWafm6ZbtBLoPt3IdP6KpFjOANSzAHHjAztoLmiyXXa4AYf
DtdyVJEYaFf/C0CSOM8HNZYI1Qq+h8KjOhSDx3HG8acBEEzfyR/s47oDolgF+WucW9cyjOTNtaDJ
NabfLd6X6U92WliBqeQC2V44h1rJJRFqOJb70HCsb9oXvIoByWqJKEfANNG0UrFll5mXHUcNi+0p
iJbcE7AAL0lj5m0i3Mkb2xm4Jdq87QN98XBBnjTzDaFd+lSpsBhi6vm85iXhP5IvfNYNl+d6yVG8
Ez2z6qJ7gBALIzyzkTv3YkEl15N5Bro3+wgPFNQnTmI9LWQPsRhalyswjStM/drmrTqq5/kh5ul1
spBkhaCn14PdFeCB6+todh4YvObenBgZ/KQ6+f8OUtqAjWz1/uMdQ1rpUxJr+ubfoTSCTP5oxut/
MJE7uKBCz0z30iAZ86oj3mB2KW+PXajri4scJ9zajEn7k1Hy+pXICNaUAWvyjLEh7+3suXnbEoub
efg+aH+7AIFccS1amGK5FNTXBdKkNsOgrc4hEz7/CWxiPZVqCCJJvMNZCo/DZQCd5aRYKnlR3rS1
s6MzLGcTSMh7VmvEKYc8lj0yYAVkYa6Ajzwt0aAjIwCJ1f8dS6Or18goiBa+3QEDJvBvY+D/++4M
qM5ObtAIVOobbNoQUU+XUayhJ64UqCumC4Zx3zVfbpYdEPr5IAzYfCppnVjRa9j8E80vNmTe/aQq
eGqD/usrqnIt7QD8z0h7bgUFM0OmMp0kdwOAFjW9qWpf2bVLlXXty3dYsypP5TaaxWsQ/EfvhypQ
+8djVucwUQ7+8aVKH6JnIfCeI/UhPgDLCRRLBo8MB7thcwDoqL5F9QjhpXOKL73bNB/ReXENYtUu
+zsFStymOroq8sN1d9zkleSzXi+FD/Y87Ecra1kVLwiA4up5kut3GMy9vJO/xrcScnWJq+l0GzO1
rOmBbWLqCi9DLePW8fi5v87w0ooa4QO97QeRCdA7x6RBVHtE7XMtrup/k+7kAtB/P87FBjK4jS9y
JZb4y0Fnu5ddWALVWhTVxQwUCfBs2w2hWnaJx69hNpXenf2A+ptkyxMISZ7LDgZqDQ7N9I+3MehA
/w/TOfpHDSFlL8f5BLUvLQlsY0NEzcomGTjeid2IEmr27bJjYv54saUIv/ZLcF3qqqae6Izwgi41
DvIzbsrTgfkwGysS/2F2jDKSt3v/KsUJVq7MTSjVMzD4mm6xMvMRH4XgupQuG6aGxeIeLojbEBh3
LwJJn+r1RlJL2WvgWxXLeJ7X2b2kL5A5L7xLqaFT9h3lXRzM99Uf4NG6DapgCNWsZuvKvcUuiMGv
TRM0AdVyzEqHkj2YfY+YIylag+qWKoSXamD3AZNPX+jS5R3QlvORHN7/V9+mQbgpKrKVbXp2rl7L
I1jST5jRiVzlqzfmTL/mZMmkaVp3WsawXpYkVV6bvWs+Diuq60IaUF8gHXyO29ZTsE034QVde17C
qF+CVh/AzScBWa/zWG41ygnuyIZdAfsN/kkOkPt15IX4ckiGQq5Pez45PGbvpEWTJOQIpBSE1BYk
ZU2S33fNVknwP0CRiJHCTRXsVsUm5p5SKhHsAStSlzoJZvlTnuKOKAxuvnBOtBoNIoy7nszSywHa
r+ohmmlehhY1IE/tNjxsCI+LX6IFJTabMGvXBAwAj/BntkBz/zIQ60RGuIE8lVbeZjjl1RN1GKwB
AUOnn9PRbagWfU8kVfLPaAHafuduhkYZY2Z2vH9eF9ihXnUwIiuVA2a4pPgnyx4Wbry3OilICu32
E6UxkjpDcYDpafOd7CpHOJ+hsnvUfpxEvkngjhQjvPd33VLzxyy4grQVmPLkWOH0hECvyIlibkqa
xCADtCx00TkP7s6Qwf2f7I52DAAl2gR4UwTao2MEbl4t/0Omdq9Gwal3NNjMyh2jLFMMwEaIiH8C
6jiYo27sdCnx8zTP20OX49Acv/P/KJrn4eDotfWFf5pkgpLt6UlZCKQIHfG9gc857cOGpPU7yJ7J
LQamf2sQnQCB1HqyulzmcQwKkDWIWc6LmgnNzPyP4hv1KVS8TsWl9JkANpBo1t2abV1IhK6LjkC0
X3+zal1g/A4HIEl7TKTcHannM1Joc2fY+6A8Yti39yFur0N2Mrz4aFN3okmVh50g9fmmEA+TWTpk
+P2nSGvprAREKMEZkBdwfGw+uEybyiB1UFMJI+FG5JRaAIsLMchTEl+NnNfFTUNTTa5STNBB1hI+
/2Wxg58Aje42m4qJhRXXssyWfmomLz2R7AfpT71nvaa1V3/ezICPh6jRGo83JFRW5wJAZ1Yto5nE
Gddd2NFn4XHaP/V646c/WvSWW3eUVUgdKlRHPEaNmRi4ZyLfeGWawX8n/HcH5Kjqbb91y6UbwejB
S6nSufSVXKCi6aK91KvCS+pBC6pHHG7idcd1azyGw7ppeqCpXlz9GNUYBebbG/BfX7OHEKJW9+Py
+Xq7r2DBoYr45krtVq1Cjp8x+6p9xOUBY1a5MRB0asu3abPydNeyPz/OEpzyAykI1xj47JIZA7c4
CsPgqhSUooH79xlkBGIhEqbLvsSTlaH9WTcGGBMkR4g3Iqsl4xxadDZ0Q0tAeKnJFauiToNU8z58
nokjcfVykmpgOBpSm6UVAvnrRzSw1gLp5XYCD3e1EZOGudSBvG4wAnvrDQ7DjB162hLoY0FsvoA0
F5g1cdAtuK+zNhpkHQ1y/aXQJkkLNRe/17MSh8+A1QCEv5Gq/0VGJMKy+rT0SeZU9k/QcN/p0OzQ
8BDI5PlstiPoap3Kcdq952sKMdmpcX+WX9DtCowo18EZcCQRmhFlRn/17zVVstxlj8MoKCCN/m5j
WFPLGyDlBJBS7VCRD1EG2jAqZI2I/oUBr5BU/YdickDBzCA95wQOFuCgr7QOS3RLhk5O1qyPy5+d
O0J/U7UDZFh/Ayl0bAs5/UzZ9+pLjS6GRtJNIYToIHPKvq/7bjFc659y1qVjwGBL2sIh89CVSub2
TtFtjpCmbHmtdxHFfbwb3hcJUpL1PZlfJauvOa7yVua9OnZkeygFMjPktAcGw/4ZMX8DX5WHN2yB
s9LmOU96PVlJ06p8hvGIwoasaq15FrMZbHkXkdRak6K/1DdVH/JToYsFgn4rs/KQZrhB+urAiITe
3Y+qeM1gc7+dwYgCQfLiQTjons5WPkBmP+/eyd01am6i4Ai6/+DwAGUxU7HfXUtogigPeBZJ4sk7
BDTidQxaOICOCZ3WrA0H8hJYyChN7n3n2KPhOWRBJWz4qIy/aQzmRR0DOhAtItvwuXvYOlfTVOiN
lsKF4fAeb41eXgnhttCVZYBG5PcZ9Ey2x+TiSOyEPj41982KDPcF3GoBGNSFX3ahtezedrtI7Yb4
9LJnQ7wdXmXmo1Ym8pFEqEYJMSe1kHsMMcuRuXUmvKFKMxMIVrt859WEkWM1mUOo5HQINLRwZGC2
so74C+7zptjz/Xk+RKBo6pBj7pW3TgSq4I/WxermZrV6+Z7ZFZU0cMMxj9xVieEezpF+8LgkWUcV
bzWojltK9cDE3CixImGxPP+nBPKuC3gZi/PWbQR18Sf6Qj5WSJGK3W+84i10Yu6qywkcroNgykDi
uoxTZE94IiQ0N73UpFPyjygrSDOhwR3SmQPoeAW0TzLnCwt9dU0hxrMLC+prQZ1aElFwPXiEn2Uq
nFa+rSJOH/ugGCCiKqmCgYFXk4g9jOaQXVjKhgE04X7BwxQqe5r07rPkcJne2yY3Itc35KyEm/9v
UVaSGEOOW7lWcxC+COAvurvweRDPQtiZqhrcxIovYmfppJ1ZaZM4MYuOinlb0COnGb8JS71wvSvp
ho3s7a2KrO+duQtc9Gh1YuY4/pcvIHyjGU0mthIa+r7YXOKidh9zUejSVb3lANFYnIABCOM9ANiq
M89tulCpoR0iDJeb4+hEMLPxhfB26t5mXHa80br5GoCt1ANrcJ1BVmHvhqReQmn+0jCO8dyjEpau
YqEojGgSL12bPYgrOIGmWBRXFFUVbVlTMXDr2G0DhWw+m/W/ROyuGNYrp6pyhop0UZwjoexypEa5
Rl2DvpOEMhDob76cJiTV17wWk6DXSs5yazZucMRECTanqYTUKko0JnzurXO+Q3Hi9S0UNzMOLZFU
dDq0cZjcKbbBf/fhv6X5ZGxbXcZmBVEqOnYX1pE58QSOW+OumJx+5oKF2VflD/AmQTD1I7Idyans
bEgiX1XZGWPICI/o+9/sodNjjYthw26egs9nidMp2sp50a9c6xbBG3kEpAQdAp/xSZu3UpyGNCgS
ss/LPZ3xrYJBgw8u5XHd4fMfpOC58dfv6Ons2pL+UAHR88fYihVhYeFd69ytBpbrVWapTnWaJ57j
pz2kD4N0HUdCPNCr+uikVyp/ETs0D9ZA2nSMQdq9kXmzW6l+2LX70X3UPkmSn0M9PW+W2elOGHOM
lsWo1tCWuYXN3Ad06TxlinQAa6a34BgpF4is16R/j24k5LuonKoAiueV1TPTcWYX59nrF4d2JEfD
IHF0fFmf1YjSnUnYCH7lTG0d6dWMPEoIBsZnldqcebqFF4y9mbIzSGw94aRiDlVlfqoNQxEsasmA
YakjWdz4xoFFbQvFPBukeD4mo4BbA+XeV8n88+Fl1UvM0JEdTHMgyAbXmGANf+4ZsVLLOl0eyg7H
gqE4rJTWDiVuMvOr+aNAyDfTfx1xxssRUMhHsx/5ZUtPE00d9ppRL0GtphDk/Q6SweTW3ImvEm/8
PAjivN+RtVcjf8wpeA2wwrh6wvMrrkCfl+eULDNJIW6bgUFVK+lzWck6mdR9yO7Qmc+hHpey9JBL
iuafIChUPK3gwv71Bt53tONC6jYpeaSySSf5c+rVWXsx5phAymzNccjtYvMq03SSuaFInWakFVUE
6qI9uTg4GjmO5rFhJ8goz847tYAxrRLHj5lu5HSGXhF5TVqsnYhrgUz34NJDCrIDLGJ3pVsUopQQ
KMv9oSyZhtRGkt5AGABquOvrPlzFYTFLE+y8jXs/cc2SaIz9COa/rgm1OmCbpXy7E6pcrBE50gTn
32qEv1HLLyfLCBhn7/M+4zms+u2TeTzg6NZzC1WNtdbYeobKeizOlgL8xBudQfl9SvD5fNXpcvjT
DcSLtVKjYSOv0vHDHRE2avzJvSIYOc7nFPsKzqNT1NrEGA6/pfe33i56F3TxmH1cgVb5SY5bxpha
uwGlguVduRNcy14db32XOKXhnQdvdoi6uDZu4muUEmj0Q1nAjedqG+K9GOjcsZzfyCay4mwgQUpa
8lsUBjPxK6HtWYRxy1iyKVbSWKccHSLOg0owUwabtBEGxNSD74nF79uE0iDJ6o+rZu0oSHtMU0Up
dW/NOcFl2FHlbACqfDX05BMzkt+uqr1gjYSFdYO5E0CFnASsL4JFJxLw5r7vZzLXDhVtl5eVO8w7
QOTCtO1NaXWLGCinBYok5/J7zhuPq1pQp3zItwLtjmUdz4I5ytoaEPuDjclyAYg2cAwHUNEz/Ndw
+o+NHrQlO3CiXDx8Wqf0S7vAq19y0755zaeBCfLXfwZvbaaE0gEVsEpzgDi0IKYJjaB+9VqDpCKe
chuj/Xc8lnAXEiUKyH77cvdutfl2T/rxnt0ySyPJOHeul6fQE+OEnKNaNWrLlctblpVi/EHlAo8+
gOk4zQXX3baECsowx5vyfzNQ8EeMiiny3ECYHYFyXAEEl8w+SYtvXbz1nv42Opr6byUXz1eGfK9t
vRQZ+l2XQOOf3wKP8JsDKDRtj0TrVhMlHTBBdwBTI0Ta+mVv+2QkU0KVmEcx06D6kiAPyFBQhBqG
cADaSqqXeqU3hTx5kgboceFLqSZh5ihxWNDM8eNnE2fgJzOQLmjPa71/tLet2mQdU8V+/8fZXgaA
XSd03azfWAZaoe9AeEyvbEfVOSZ136V7daKnP8XPzKxvZVUdNMNYhUynBjX5x+bZHOeHS1OOcDxs
ynbZKwqOWYHeQJzvvD2otGEl3cicFOxE2OiIE46VMaUFl0U4HoRrfnBziiSZrBeOidZGo74Q2PwC
t/qLLIB4S/TwA3sJmF3JlZTT883TptfnD6+EqemAjs26SQVr4611eSQKPrUS9/89pXTKidieMJDH
3Wirtl+JQ6b0S9Tpj2dSbnmxebDbjJIpKze7X/pFtJrrcUKTN26DcEq5BzAzzk0W4hvCXcnq+UBd
BvT71/Lk411UzCUPvHXYJHPWQVVRmuzax+6HsuqR1aUZXY3gH/75Heuw1jxpM5aUwk4b9U4wPreC
qXSW68JSgSrWACS4qMoctR2iyXTjDhpeZzVjzoJ0ecKa17K3BEvmPXMk2mpOsHNrcpWg6o0HVxcH
sfKtx2zvFM8Z2xxGp4C02QE2rAlvbv2eZbZ/XkLHxJm1Hk97AHwvS1a8S8OoWHlvAZG1QOdKjjFo
adKEobno/22SV7hLU3ODWFZs6FKr4i2mO+Dw6e/NgMyIzKSSAwNTDmoLDttFtP/8cFWohkPHP9C4
zYeIaOLLCFhFSJzAUgjiSrLcQYbCADs2k7kL1DLT2aXtKXlkUlGGPXbUJLekK7M0q+r6e140sSn7
DWnBEUYWPJzEUOlOkUUdTXI6ji8aUD/O6RCPOjDc3/c8y8+yE9NJHIZSJKhoDMfYvd9amqWeZLcv
ZS7F2xa+LBB7bEC26KiX3whSV6CwjQTD0F5Ua3qeVnvnsj2MlTMi0olwZpV330zxlxjXICBBNw9u
WA+KafGma1UmvdiPmEmUn1CkCCB3b5IyJ/c6zl7wDx/PEZ/p0h9w7NfH9dxVX6rpImsAXKbthuNu
7uzT+Vti4kLBdieIEk4qDnqTU3h9el2VfxHuQYZp+JTLUbMoEZ3FdBHLd6ZbnIti+faBu1Gh+UFd
sGoaHoA5Um/o6fy9bP1XBqy44VzLbx0CVUGPHVpGMrsfRKHNR1VM8mPwpfGChsK84mLeLunyOatI
hbaSS+WzdSBJ9gpjSO23yxL+nx06PYbkVQy1QhWma2ktmzo7ew82ZWVj8kuMTFXp9E8c/Sd2PINQ
Wgm0dsXIBNI9TYhoaOAUQqXMqzBc530KrDr/lvDJFoIFdVIUbI6CcJ/q+9dfYUga5Qm59lgpGb7D
JgODd9OAdr4AFrkGo80nZn68Iui927WWRbjYW8TPm2MA7uy5CcQsqR4YayPK7fD7xbTZDZBENIJm
eeTwnEi66sqEOQ8VtfA7eynmdFZCVBNQRJ24dJArmaDjRLhywI6hZs5pR5pNZbl4qXr3lDqox2uw
XmRhibsh0rHg/3gFlRaeelT6cudrzaiJ42D3I8Nx9Eylb0vT+7aXKsLyKdcqLy10Czx+crnnaYMI
rYOSy3l/kN2YnxcBN1O9RDBjEKyyGl3liyy11jznbhz9UtTIy0b5LoXXLah1fc7UQro8MLF6uxMw
dbjGjsKv8d+t7MTVDzMYs+EQx6zPj/I/JRNWSo8f3NZAnlCsQiseVVi36WEJQ8SaU64ROtsH3Pfz
FMVt1z3gAqJeepIhv8TRBGN0T4qwzI8qhBW0XCm24/z7z9DGc74dSSuSoMg1yuEm4WWamdgYJTn4
7kWpbZ2O4AnvwSXIBn2I501ZzuNpMPuLel0a8yaAaYAjsWAI+OC2nnLoANIU6vSUtyCOP/vnWf0S
OgTDVez/W80a9udfkxVb98ky8GSjeF5bNa8HUAcmPjXCUqyw85QzypcT11FZZF30eosCYXnGeJNm
YOE4wbw1NktGGaQKZI8BC+nAg+7z4XbFHmSnf/YHFTRWAh++AjKCJg/xgry6QHkDJtrJHIcnHGCs
H5KPnoLQrNY79qNZAUlbonWlOlaEcDkcryaF/1XkdDFFRyipq9rddQgbKr73XuN4rFJno6FsS7x+
SnRYIp0oO2CrOHr8u3hOg8e/uxiWdsO7UYTDRpibSRWK0FxAyqjNHfDCMxhtZqI3ZdS/4DRvF/iQ
85/+620ZMUMrnFJchLK2pWZ6iWpftGrOxPfYrbaJsEkIDVxEGYEcOjBc/XXFEChVbGT7UMJ0ofiw
qBh1dj+UFjs7TxjKQNt1kgONl70a52naDm7vsDRqrrALCbiH1HBeFogUrANxlMgtLI4YAaFshKeO
3Ev4Ml42QgYzAoEPR0rmWRRUM0hWjRl6rMNoKqw76gueBHDf5Ea6eS7G1MQZqDz3dsnW9804Yq/l
Z9pFQYQkYUdFaYaTO8ksBdlwz/IIytspek0seB2rjvdJm2uNhXYj03me2hUr1RbBPt2RzHA7KkGt
u8Pa4sMuK6iXM6vUpgIQgjbX0KjxOuPOA9tOOgroRUK0aedpwI3LUKRyD/1++g5wvMiQkAVyk2c9
R3JvNIzWSq83ITDdmZ66C6y5qFTWrnSn3x2U8ZvpdhKkUbaIYDcvKbcsacSpZYjp3xmZRg/dmZnU
BAq46bM9LxIibkQhGAm2D1LNnDrGAMmJ0lO6ajM2Rr27CDOBuCxr16GCAsr9iAlAncYulwN9cYsA
zuXuoY1Os2asU+MjQx3aR2BqGGYOKII/aq4vIHIpEwdQCAU9DU3sTkUsstYKXx+upF5ntpjWMvZm
teHxKFp9m1ytqa7sk6BtUqYx7de4QaPtRw8gZe7YhJd5mfySq56s7z8XHjfZhOe4Nb474QjTGMPR
DhIpYe+mzJzfRjrJlaxM8f8wLKFWhNaCCFIquLHVms4NhSnUFzevNHL+RZzXkgDaX4lvUtuXjNmk
fQLnpwxN/BAHfSHmTqK52cUKBj7loBgUQet5cNe7BeqrWgCQEiXvnzMMmO9rreN94LHilWAtKlCw
+284v4yrQruXPjyj+GiArYorCmlMt7H/Los12XZpR0YrIEktojVvuI0v76fz2GfeUQRL382mYjgp
nQ/vmmozo8VV5ORRw1pbzoEW72KWouPP+i0z7ccBfh9LzIGdg06ru5VTTs80faROYGwUduPn2Yyg
3roskZ15INsKJAhRFMlHWwZcvForhf9EFcxPiLmds7mtYxSBnvKdDXSnIiFgGzcEXdrWlFCldKas
HPyYGTfq5U+6JS1kbJs9QnBKDc1EbiziHsstLAASGGxbEiPsLblxSTIdc9Sk/IVsmDXK/DwQcFEg
oY0kBVXxRDV4whFZhXXuaELt0c9MCnpq3k/0DrNweqi0vR2uCuyNTVUERngIo7Z1tzarDT9rF1wo
CMPKF/YKIOh5I58OIfMhrHLoZJtc9BF0NZ/3UItAWZTBEBueSgU4Rln9QpY8kCL6GE6K1XF2LeF8
nGOzQ353TDxR2PL9Nc7jtTrYs3cQBmiI7P/RQNS9MKDga2JXxI2O3H3xO4ViajNhigWvhzGSMcNz
90auQFzkWB6ojmk/Uu9PJD5FcuGAA8tg+885ArvQe/z2pH8JohhKMKNh+MtztQRkRSqIzoojwKRy
g+lT98Ru5KR9+c4YFc4IPSNefHmQJBlg+VWNPf/dG7iZ5G0zjH3J7uqOCiqMyVRpsSaDJ0TIdqYn
JlXKbzIEe3qJ1cCJ1YTsec6BcT/kY2qaHCWg//fQPSvjoDisBQ0Xigr7XcNxo0syCP0q3hdu+NIW
7GgRboaC2hXjbJZ4BlwCtZgEylJvBXdzcmo0QzXiFFmwHY1NLy/73M6egn8NiyKEwRisNTg3JkF8
GwM6Nwo43DA5DGy8DI10Bt1lfyAlmwjPjoFEPltjrjL1rQ7xmqaAi88gdRvhOIXrIJ4PDM0IeO1b
JHBMYO4WW9vJIyVw0JTCIIsPdzuxS42kF+yASTq4G6ikmqa0AEQGCb7iJcqgJyPqHlLU9b63UE/f
NNLyDT+wdTwPjb91k5rHlmv0yyP6g/O0YK2FpkjS85uUDOkkGgdrKW/TNUQvjp4Y7TGL+eL2sLrT
NCkue/QamlRJlYWrFdJLjAKwgJ2I6JXFl+jVb9v7LTc+tRddgxS131kO5XsphduG8V3JC/l+tCm9
XW0ILiDeGhM2HGwyqCzgyQHV/aE1j0ElE6HCXTsYqA6dboZbDWp7k9Q6w15Sw/3GTk+z08ZrNDK8
ENe4H0LlC2fHP6/kZP1IrTCZHw+uSBD5kjZXSV2hv5A29SzF57JZeLUPsJtd4gdJCpiKPHu9S6nc
Ybk74aLWQD2G4TZqP8hpwEp8fJsDYZbsDf6qv7KftyMnTBeXbKOiPuZycMnkRvECvVlChrN8HuPG
RZZUtKltSlHkXSVAXd5lnfpc5RaCzPAMqjsY9/EgG1/WRyIFTVHki/qsGC0BbFvJEZte3XSyeHMc
23nXQcORYCFoe3qsf1Phgf5ofg6JTEG5M6YlMNIq2MyxiKeI8QpE2XMJxEK1VpU9QegPoH0S0MhM
jDT2NzShcW6LKjscMfRLNpCqDJtuyxXOrsJp2XTVGpKalUcYFKG7Z5cSJNobDgq6FQgn8g5B5svV
I/Nv7DGfn7THExbr5HFAWJveRLrymcUUFy7PoeG2TGqXLmyvkSzpLrBboiBIw3AKQ8HM+QaPhaEh
C0pwrdmuKrLsSxe2UKjDiZt/r8NF6D1AB3kZE/oHDgivLfX0HInMuCPR0B9nYLeHRFo7CBw8PdGg
3zH6ZIK90YzNUCQrFB9wTb1LmrgB9HTNHdMNfO/qRPrlVH2djWXFTw+BnG/zJxDQjejcxxWKXHxy
hXXxAURCoz03k/1jpccwKnsnIJnxL0Nv/InRe/t2lrY4cjlJfXSHWZVPBnd8NRKGBvjDpHMHA2SM
QtEjpkWi3IEX5g6zGCWKeqxMD1UB3w/qg+8TNm3Qe+vKP/kGdgUyq1oND0P30446TfzF0t6rKaV1
ArEqQ8/hBrDhJuSksnjzDsNQW3Ny6DGOOqJYza2ZLThczsDDLQaXU+SA8cF9NnAz8DHFDpEOkLiv
YTv1YNsKoJK86qUQ/h+J44Ejp4av6aPT7re01FnvybCEvlW+xR3kgWspRwEy/zaA3iesWVmIH94D
eHj7HRsZHrtC3WGABXLOBk5shXK+tnOwHZqUjpDsXe3pF8TFIr3AC7zsXIitoUxnuyH83AtZLbmu
naZRxyWOgLaPxQ5Ovk8GlQbhMEH/puJMcFByqbdU14u7lnVtbznRQN+qhDIgT5iN9t7IYTI87X5h
3zkyszFR2yG8rW2KmOGqnMPcgusCWThaZH3qqo+15ckutfjYobD8UtjzqNLiQINJXfOHybFTV5Wm
gBJpPIDz6as8y9lch/gVzrG9eZOyR80D6dpMguy3/T3Jp4/wijyfQ2BHMGWlS/e1lYlaHgT1GCTT
iv/f0NtHI8aggSWr7ib9Wf4u4FlFWh+vZAEAr5r4/tEFk8qBXXklIrs+Yl+493n+PLpZbx6Ufzm/
UkLYDsdJAHouffBYIZ4Fbykrd/N0dMuiew0Es92OqemjYXynNbI/FDLkDG6MxBzvNVNa/cS7wblc
tsytSBfVKgRH3KNPXgGT/EPMAGK5rYmDmpoQtVj6De7tbWxZZKMTwgNSritljgBk7tajemV8j+sn
tNnKGCwDUZwBkeG/cwozfsaF7GIZxcf7+F+HlObmsdwxfjqtUXIEp54h0ze2VEPJLGOtQB2d2Cvc
zqao3wfVEX6q0YxCCzxz9zv8tbq40Z0gAItJsTM6xI57sYSbXinTptRueIvVKeHZloLNGyZeghA/
ZdjxQD++Kv1YbS1tAq97JROjQsqbyE0/NN2RNuU9EYRtPk6CC7somhwr5MeB9o1Cx2XfKigxrBhj
PN8RTitiFSXtczc1sof+zAq6N8mEq6sh8rw/zijL7kaJ51/EZTQtLvbjpqlSpJSH6wIap3Ti+bp1
faCTn6RIccAX+gK2SXOyNcN18bJ9jIrtwJE+CAKku5e3MQ9RznD7pKcNE2XeTZi4F9wBXaRdEJ69
eqj9PYN77YZY9Tj430dNZsuPOSg7W5XVpXxsj8edgdlC3TEcKBXhvWkjTfg6j+Bxdl5j1uI2swtJ
uZKakiC6rAoGXizBSPsWdOAko3gkCjT+6wP6/Qxc7G5hrry5uuwMUCtukhIGWpNee6+E+MYJV3Y+
vaMPAGzBGrcGf7+HmIs9BmCb4rHxXZwb/TZ0XPPE1M+ulMdxz3XehahrzW2tgAZAnDmYvjMd1JNq
L0B4QrDKf4Lu/1ooIzA4gP/sRLlsn0mJ52jcA0iFGwBSaxyo7iznJgztBoMOlbnRa6Lr9TLaAfbi
Cv4kDuKoaJxUMvj0OiL6YEqBWP19IQkgKnkh5uHadbvI6/v4pWe+eDlFJKdZsdZrkfRevNK1Pmsi
chbUeEcLMmL+rJbaU62v/d/d1fMqcAxNJj9XokP4w2e3vn+mznn//Wm7jQiDpBza9Zlwv3ZL8k+b
D8nmSsiAMlq8qL7K6wQgoWYAcwNkd61M04EYdRY9RYxKJ0ffOiF1vSf4UKoPRFSzVz2v1hebN4M5
En201q8eLQDs2WRlmg3AjTtC6m/fc4dafvdkciJ/dofr4jlTXP7GdjrbZm2N01F8LqeQhTUb0eQx
YqkgkkSr3TBlFVFMBmmo+tp6hoSPu4ieihedp3eSPW4GuDAiACL6blZBel0eBvjnaROoLHswiknW
YrEqDkFchiQwD4t49gMhoO+sQPRgTPPvhsOjSyZRoO653bvEspxGCPZ1dZqQhWjUbU1yqwnnSJ9o
GkJ8K7ZKTaCVDOvZ7pp/5tlj4LQcxRVrW/uppWXecR6fv9NxMqANof/K+dkSNC0fu/qDv+2RGEUu
teu3eJ3zggd/X/HLZuzOCHvZqFv4gLAMkjUobV/KOxAPCCljFzM1KuA/0Avmle9pTeXpe4wIvgZF
oRguUcpYb4kCbD+Db9wFGDOPnuRCx+JYdaviy7FRDRrzD10kqN6BJBKrs50ZG5GYmt7NmWXA9XsV
pWfXnDF9ru7FCQRoixe9m7yl0FUo8Nr+pvFGtrUjK9oBt+Zr0JfDJrcnysZPmtWM10cl9j7bzDlL
51qrE0rA89iod4WFpmkafRUAJ8R6DinblwWoDhjQESVH8YJi5j8LeFqnZ/DQKNDcP72x731/uWfl
izeJaKaFg/Z3Z1uionGI9U9j98V5QE3YAri/WTqw9zVVvNe2Krq0jKtx8NIJTtWeQ5QG3Xxrm9LS
E8v9H62eRiWt/j0zRiQCuE0So7fCS/PELuL8G56GFkWe4eCC3aLTZyXAHkwNhgnroWsCCvZrEEno
zZu5JQF4wJCnKrmlt14pexUkDLA0donOOipS8TTEN/LmNvypj5JDAMiz6o617HjuFT/z1wlU2Puu
aNQjwi9qgRRKf/ZYAr6vNV+m23DcF5YeXGe9k+2vdNPmcM+/qdSxpwhQszGpkph25ZoxqTGnpoRh
BINLtIKGhvv5rCMiwSqrTLRrVUplANJPZPLj+P7oqHUbCKA2pScN2VccDlxsbLZ5hAT8p4NtdyFF
HMgwG9U6Qskc1YNy4CSUZ8oHib5nmuwjG5+P5bW9uNyKmb32sfDAUOVMzi9teH7f/BVK3u1n6BMH
EUMSxlaVysBPuqSgwrFUx/KOP69wavbJgr5mGlMiYhf/AknrM8shJTdtzx8gTjNxJIuaM3y2cesT
NgpqS4Ux4qlGVePEBKJGNPCWzwLd0hp+/wZ03UgOEXCEoHgsZ7hb4lxzjF6/a5UdwSF6YE3ZqapG
hGXqaMZgCO6tg7jDI3ZUsWHX9U2iKaCj/WGpOUt/3im2a4d8EOQXcOg91Ib1WhArIc62/uj569v1
5ZomrtaA8FU6cA0byjepjfF5KAU61q4OfpB6V4r6ogZglB5T2hu3eDp+h+9AyMLsQS3B+USF/9Pe
yTdyNjgwAzwNmVB6G94VUF2sB6f7mxl4o/lM2rbz08bEBus14DMqBBAey+Jq4jWSV6llzkCAXOQI
LGYrqEJWchwW/MV3DZQqmkJ3e9XmYNK4Q7pPdHVJcl/tntya0IBbQzSp9l+Boc//+ToW/YXjfx0U
xEK9nDjK5ww3yowqCf1wde/vLrIB1U7ZhhjUKIv9UjM8C9DlNdDD2PNLe0FI8sblyYU3UbQPBw07
sH60D9MxtBP/kwouNH+8a/LnP7IM86DDeqHAmmnSYKEYa7Kaf9WoIUa6z1DMqTs+H8kXx4XqMUoW
yzp4b9tFBjk/wzGD8ZeqTz63O9WQfgyNZ7dEHl+FTa/XSla80W8BHOiBTi0GqTFe/9vNpZVi8sIq
JhPpaF80LwlykNzAbDzy9QIjtdb5iIaZmr0RdNYzc3D4ZE5QaKrlf9Z06N4w6EA25vpfOpceXsFQ
+JhoDVtI8TUPjLJaZFD5JmGRJ1/xXyWB5WQ9ocQPAvmWhkmLdz4YCyLLpttrFSMqjfZFK0Fg83IL
+KYgfej7Ym92cJHLRc6emObF6kxOgHD9QOSHgCndTC2WLphtXn5uEg5E1n79DMdEQs/cEQQZ5R2G
zIBf55cpvMHHFUwT/HeAOoR9U7H1b3lLdnIRDa5ukDnHMJbdob63O15eXy2LV/i30FFHnbK6zcW+
fpK5cyaieOeXL4aF4gkApAi4MT99u+KFpH4kG1evgyeV3/cAic53lX+BpziY7OD8KsvXkfkfZoQ+
veETA6mnfuuu10yR+aJMWB5AELv95wHMogfP5nXUJLNvFEMp6Wj1teCcLW32YXms/GugLsbfRyKc
tUpo+yHESdL1o8gj2JmBHPK6ZgvlkB4dw72dQc2ok9s6Ay3yGfqmu7PT2Vj1GolrFSKTo420Habo
aAVMBsInNxoxOn5nClue5w8SFmlJ6YFT09DuMqlTQsiviZZbf9Jic2KOC7+mUkjPJn4eFtMRDGgl
snXi0OKr5eJSaeC3Bq63uwIqJNF9vDuntb2pIFIsyGcsszMf/5qpyVRKgy6PwnZxh6/7Zt+upwzs
muPQy/HJodJ13pgimjDoeHPu1+VFUKer570Q4yJBqayB4J57rHWv5J40RAmntA3WCWMsa/iXQ1CH
KNA/TgbSNvVxf94FHIsRrcQTar6ijNyg1QGm9SwcLL0gSUYdpiP+JpuhieFO6Kq1BVAgwOa1/w8f
JWe5rG/Z1eCiO1E8QMsNmthaBE5LkcJ2HqfGF7leN3Az0moafWhoaX5bq5Erkq4Pj04vo4q8rZ1h
fE2b7eAJpqRwJdEQ3vBAXd6Pogek9UjwUeIpkNRS/5uCIzPPoOiecKjqFw+6xJLbXtqY6z7xjtQd
tucaZ4LZkl+MINMNzF/eHxMxQsCShCvo2yOkuaO6UJ3wUL0c4h7S8DIlMUOauBj9wfuqmmupOdi+
IihOuGRM2JpZ+77EZJa1rY8pUWnV8HuNpEA+uGXGCVFMHd8fRk2OkJrj4mnDftW+o04wMXPEPs9L
z1+8HRiLH9ENDG6ux2LRzpZe3Dx46QVK5DPIaHe/iEOfjXAh7xmHQ/8FZ4cUG7y6falHcStwNR9U
60SOURhRn7OzsXywP+/C9R3a5pgjKc3M0yParNzWcuAGudnVQ22wafFKSvl8lvAoGLDyd57CMMQ+
2GfMjRK7wWDVdAh31aJ3TemugE5h9fnpVYZ2DE32iLXLeKu6DzxcB1HTvRqcNGaYmRBVL4TOOGBb
OKO1FX6WI2cPqG8Dj6tqtO/a7tjyCOfitY2ewqlsrERSebEL4qCXP71iaqvwGQfWUWkIrOeV7gGm
XcGvZMEfvhfnrGVoqENm27h9eXqfmyNecgxNLva9jeJsZTMyg9AIgvruZP0FyyQfVdB9Gobk7iAf
uigS1YSaOPjlG7f2CPHEAw2PqJ4g9J5c5bQp0+BUD/w1NO1usB+Bm7U55Ae0w4tONd/iPL9Mgyos
cXgPr537jWixWIlwi8vDmOFDS1KJHQfejo2hcyvaz0sNmuAIsEZncVd52spYFclhoZVuQ7E3hLsX
lXj736d061sxGzZo1aLVNsErpkj4FR0oZ65FMNSuaEUVWu6WrrQNldAYOgKtVMY3qxqTViqUARQX
LJc+b88SfizlH7xTpsMiEU+GTTmAxDcZ4+lZeWUOuFfAXTd4fJAIOzUI/pmaAEWS4R3yj4aBFcbo
8Ts+u6pmmfBNxcbsmvqxJ0NK8AcFDBMCTWD6YmxM8EEAeiDu84wVSFoc6ooi9yo3+OkjMvdzldiL
eRm0Yl8AAxM3hf/RuQC86Mw1ORawWVyPuOw+PXcgHqnm4OXePAIUzFApYrLYoRO0WVOqGU9O/Fcq
qQwOdE3g/P8Wmz8Gz31kmAfgma9Yt33OlZoZ/7iEro/aSTXOl6aKPi43IvlYLqDr3JdAACwd7y/J
igHrR+BwftFPz4cR9OXqm+kVYKZ7S5dwIbOswoh1XRRite/Ii+hUzR8MCZ34HTIZmfIZtu1u/9Ce
lLg+/rg1wSy+3jU0t2WItA8unWPPi9bxmmU0LKAMDYY3NQzT804Crdlta9PBHxsn2xZW/jsicGNP
KWWo12xacM2O/qAyrKaMPym/8W0UyFT72oHnMf72srgJC8gbWX3DwXHCrDiCBb1knR98pbQKXYxi
X4Ls9sJDwNUfCmrx/TgxNj+t02IqbfRJSpiFomm/G96Qb8Zfsd1tRk46w1dA9KyEohFQBejyhwO2
pSuyvemDTkM3Mv1i6tH6sgd+3K8cr5k2LsdoABdN2fY8bYIRrkNYgaTCvDy+k9DXkZoxfJQ905Wr
/Um2P1Ufe42vcmx810cukH+n2JJGIgxgJrrN91n/AGs1dzf47m3ovzgTTaT49v3+EkRnkuGGzVsa
WgAG/t878P2f1kq6ss1PGJ/EWEVBrSFZkpQ4y6qAG1b8hXfsZu2fESeAlxjE5M9mg+ML+v7UKSu8
u0/f1NoLlj2sRccUKlIYWFbikNV8/sVjFssFAJJSQiLDdW8uf9xcJ2ugmvMAbx5yNCiPhmJ/dPGD
vfj+lT20TNuxkeXpPp8+R09430EEbp70mKRoA2gDXgOWYTyXFfXez1u55oKlESVQ3WR9RN6FlDzA
bpad+adoGZF84mb3ipeQ3/7GwKpL7nTR8sGkVaFuN30x8WLaj2muOwMCWOfZ1TRm+Cv2bbkz9Nd5
x8fD72XLG7YZpsirujvXgPC8ZhBIdq1zHRC0LFP2JyqFLPSK/uVQ7yuwjn7P+6UzRKpxCzT41sw0
26DZ227sTo4382Tgv9bkGOgYGgjkXf2yuLvBjuSj4ANStdNX4z+Lk4IsOKlmmbzH7rSQCnFrU1La
t+3UsXWpHvCkXW7bs8vutMKCmh9UVzqqKZjYU4nh1Snqbu0Bh+Mbl0FiuIc0gP2BJY2dbJYnVxpO
kccSdP5h6SqrDJp3lRw1ykpei11/K2LrHWnhfqnpkJYyUMuD16Hk6oUQdeKiw1L5tCBe876hSAZE
Isd1gWAk9GcJt6LKU3tHLbzGoq670jnjZSAu4fgSS3hKWoQzkAs2IEUt4Fp0OGITuTrjGcQ8S0Nj
7C9eRj8oR4Qhw0W+bwOZribPLiyNGINrF/bTjs4sl9OKCVo0uyObLE+jiWglCg/nxrVUUqmcfpCO
sp/nER2ZbkJ6fjZ1y8wVJ/uL3c3wiE6BmdjIJUa1aGLNZ6lUNxrKv2ZHnk00jJc3R5xPmT1wNt7F
b1vzw2f1YQE99Z97v1SEJArbwSNSB+Y7YGR46oa2ypnf6CbdEkZIykVQ4Zxl9hevuiI/d7yxedpc
NzewZSNBMonS9qyVfj+gkYJAKYcoZoKrhd6d4KbzG6UkFoHTGDqfDRXL5SjFXYaFaUw7ZT5xFV0E
xBAl4grecByv8XOqX7uaNgTYmL2pZ8BWOASwN/lPWxbSCGyKHPXD2/CX6CKFQfPhj7z6xX+DPg0Z
veuLszIdQLg736XX4jQmE439nqMhAuBRnNcUeh6p5ZxucBiEtbQfKh9qn3AX0iDsO+YlsuWXRvHN
I8ITUiF/bm2nZs8Ah7GxtimOnze6vROS6o9XLqMSyXBboqI0xBADael8J/WavZ+PX5X7nC8jOrCO
aGCgWMJ2PH9tDRyQKYwr+YgppuXVu1pQ3gDFdwcY2oyEVpxnSPfIIibrvukrwnlHCG7KMo8DnwEU
oMyGKzP7cva6kzvp5I4cDr2gctQsv2TmhUp7CRbYkQNmZTyFR4zV2OupSDOqyIHY9GBwd39A7ERA
gkWpyyWvlYF/qI424rm5Miv4iXFQSb3SgUhQuQafd13XlxKKPKwH0jmLSABW+sF3BD1EBou+faYt
an/6mcf4wN27VoVnHghe6B+4bcubajkZ0LeRR0FANYcmStaAo0Xaf6jMzlUEgzTSjcEWyJKJtyq0
kD5SFDcYm1LMFWTzZUshRrfiIY8qTVTNrBvFQj2kRyY6CskYdOvGEnsDSTozJOZdGEPBgZNEcBgV
UVR3UTckg4VIFMS9+/sxvpKDa3Hpt/S+A04fE4E2nktGPdvFoNtWpD0qhAv4PJQw6bSrBrFl/X+I
i0JtP9J6l8PE2cUDFXCOgz+ks2/itmG34bxKbE2wSqdOvEU3xOZz4QBI0QnUJc9yjO5d5IkD5Soq
WBE/GsmOAEwla8a25NA5YyiM4sTGdiESFJVeQSWfxAbAFMPAUMEfUpt9K82SRlN44NwAt5wKp372
iweM5K3zGw0fVUUB47VIqHqtE19OKhiG1XF8jX4f+59VIZdBQ8ToQ97Lpwle6VX79PeoB0UBo3xb
65pDDzBdmtWrn4wc4mlj0A10/tcTIqzVlutgzberQ3hgvltE8DeV+1C0iXDZ+zotW1v41j/NqQKB
/84FubZoxFafbKe6pVLzxgHIPZKh4+M3pG/o78Z0kEeY9t8Ajnh+eOYLxGI4C8GLK2LJ3160r+1x
zW5z1ZeobCYO6GwAqNBoia5iAEemlSwsv8lAsOdn8J0OIGl2uIEUZ0IkHt4XFCbRXBkTA80itPjq
hGhlbjRWD2eepi8pnhvyKMA4w5+eZHIESKAB3wt6wmbTyiJJoT1ChebjfbVOSjZNsNN9UsOaKEOs
x3p7SQMSiVP3E+cEFNaBHT5d7JFPV8zqZsqlkBxrN7FP3h+t6p5CMovUumDChGdrNFfDhGOBDvCD
dwzf96dmf0lwyXn/crNyeAOowtp60YYgDBnxvUI+cjXyurIzcVLbEeASuEKrOPCtFk5BTPHdkAgU
GOziYHTzA0eyF79QA/HRnAR4NH8QDpMt/CaEirLzCfdeloR4wzyCXyT/EuvyiIYv7lZ+WaeEMLSW
0OLtyswWQL0Mi4dKLp7/3lObzucuLEf8aH3PKv6h90ax+8o0ac1qka504aVaTQKtsGPNx4VIXzWc
oWRAPoI/m257rGD2CUFKy4hpAxIN8ZFq/9BWtGfOANNB/YUZPOTxAOWbVewFjj21jaXrVDxOXnyw
Tw736FQQIXbu+oLe1ytiwxGElehfl48mYfaoHL9USNP1BguKgC6z83HRKzkcOP+GOeD6O/TVYGRC
QnyEo6m07b9ueYGtNpGp4PYXO5vA5+fvy5t7j3gTMq20+8kk01nMfJ+sPbiM6jApGw7xDmFm0Di0
I8V2GUZOaiIh3Z2i6rPvoItTzwuPWMY1ieM/gR33tGlxDUsabBFbXXTlg95oJ0/ygdfd58t/4al5
OIBU6KlKrTS8vlg9Vy9TkcVosAe3WrnLtyLGJ6hDh6rgMEU0A3iSfPao3omXhglfCHUPVnctNAZH
u21d5lcRW3WCzkcH3oannoTxUnWa+MbCf766I9CTOxxl9K0XlI7sseFMtWULZBGlArcTWd9FphAv
3gCebvSd8SCYthJNdYNCZev2+NiiKzllMENeNPcQ4Qgs4VN0yOpv5k0X6ROT/Z2yLEgrbjgeEhCC
1fBKVVLl7avhiIPwF5saCbdb127nHJirxVnD6PBJWMRDcuDjmNNt0c3jkLpiAbf5Jkm21jTyWQN0
AErQONUPKl1/PfJfN3mJRwiwd77rNRIyGXWDXEMOAcdmxUePF6vC7dipX2bBxouwXzifK4m5vGmD
M5n27Zw7NpZEe1QPF/kZ/JwT9oPrfqPoZ840m8mQ3UTrQ9lwgcxlZ1R8rzoh5atmdn9Y4DYCEdvm
K21JZO/kUpO1YInBNTA4/oVJkMiGNuzrHcF5kV9ve9E8OT4Oo/ODDCFhjSn9nCrlZRdFtxSHQRJ0
2+0f10V1SlRN23x+Am1/KAQOf58hFcJyYstGt/oQnGyuo9RSSj/lE+qkePKnilHi1trUXp7UPaSj
rcR6iBV3ReUiBLN1pggvvTvOz+1dDgyPRlr9ulmgYfpnHXxK5F5LjcO9DJa+uYHanHxshO3mDInO
RX6UDNV1UaiIPD5z6+WdululidLcIEpMWJglahyaN1y6OGxin/iimZWipuMBkU3JnbTLGLV9ayas
FmDfcKDf/CIn95KUdYvlLXA5Yx0nWekz3FtQHg6jHMuaMJZwkZX8QW/L/sYbFPeQJJ9XBzLYxxL4
7mjcS961fCplnGXSxzQ4tvxxjcy2xSxImww/j4iJ1KuQTujB3hlmBroDqwTMdP/hMQqrZatJucRu
CS0gi5hISGC7Ylrx01rbt2aEo6w6H9fE+AjaG+M358+QsC+EST6o3dbgbWkcJRmEAsQ069WlqmWe
2Ub6X48JXmoOS7PCHCDfDYn5KTGVNUMbHbiaGrPfQgLMmYFxrIW1jaIy8cDAcJFALd+8voZYNFcw
lgp40LCKGyxL1JRqkHyj75B2W2Z2q4BJb5gFH+I2qBazW9it9Fh3TQnD6tN320RS8LWW86h2++dN
F42pPh2A9RDbvH6cT3wKBYDpfsE9t2R2VXrStqZNO8aFS/RAiqSOOcoyMNviy3E0kO+cXpLCc0J7
n6JMpKsdU2aZElkeSQc2J8bKj+GjniGe/G294oqpkJ+ETDTKcjdsYr+k0ixHwYcrsk06m5I/umz8
5dvMipYgevwR/j5lxwehSrESZZZ6TRkDBG37I+1pmJshZO9KODEAYD1AfU5KjK3GEel9SJ7iJTRP
7o/8ISszImLQb2QGf/t7YcK6ZaDEXnQ/zcEtZtjPzk9BztMglhJFDHX97GKEpV8NTCSpxA/xZAqQ
SKeaPLIXm2oq7do2ipA6byLnefj2RufueK1G2m2DbjsmoLFLzWrCsIkGnNOrpQOCKX0xS7DRmpQX
T6h5iNuaV7KibbANAwY4LF1H7OzA2ME7/FSwhtsAs7I6nmDHm70KNc0hPgvkc4XzWUo+BBNRRWC6
+m5LoS8vw8rOJkYLTyV+HFOvX4j69WQL703NG8mHP5G/4ZCcySt8n+SGKgeWL+k7llwgKJH6gW4C
v3yGTxbD28jzaN4o46FDm6aA+/pn1e2Pi7ufqelYhpGvaIWuUtbZcRtY3Au53BmSJZU2VniSt/DO
w7VRwR0e2Q7lMpfzCRgjroeXYKzumHwjo7aqAFxUJIXInAfoZymydIDb2dXaL0Ij2p3cWa+4n9EL
tr7LknY1UUXFeNhwzovTgBpV4aquA8h+fO+ijuGE0QTGoaez6vMcGXhGt+7mA7ZUaKZ7yOSKLmkn
i/RbGhbhXguRH8mH7z6RJSf3xq+zrHmiP0+BVHgOEU+tpczcqptfjMX4uOLgVrW3Heexn2klMV70
tnukEqK/WdnxAROGvM4BA1uUqutd3R8eMYJ83E1wEQ/faE8rVSEcf1KWuheLbQQ5niZ0ppidfGuP
gdK/EpCiSJOMtN4pfrEper5CUDA5L9sL8Qclt8LndItB+EQXIztEuC9qa6mbDskHF27QlTvd9Qh2
EC4Z3v4qHwnnfshlz7oONQdUQHI67yeeJlgT7ZEuEAjpbHxeCKJ96RCvxehcVMTmq5SK/665Z5PZ
M4pMgvzqMtZj6dom8tZLQIoZUdO0jlluHukBK9YvUs6KqMw+ZgP5RrGwW1ncJpbEtNDT576uDUHn
O2RVx/Wp0A4hC/kyzAVsmd0UF2xxDG9FB0Xn44/lqXjEHFrEGEb1AbI2tCJUtaYcWd/x1nfNrSpv
l+AYtAWhGUa5RFekVQNA0JxldBZodeGCCyJ2DUs/HH5y+gvUcA6oreJOHt3LAPAJ96M0Xrnq4SqU
V6xqlXBWrN/9B8iU/AODpHwyN/vkk7cm2C9so4nrduu6qNRo7YAFvfBDhav2Igshr1z+KXwRrCRp
pybePSHh46ClrE4kpAFMN9gBwtl6IzGQq8GDwnl73LnlpA7cyCYdhSouwVQWMW60Kckofbg6Zv9S
fe1fds+cTLNFMRCdE4WVpvAmwXc9gMx3kCqcVXBnnD6bjDOT5Op+ODg224mu3rqblW6fZeuUtXxP
iJGyQssoCxpoVZuPBe4cmhbvHjaaRQpfxxJuIsH+bcgBx6POsnEUy8kcFMN7vlyWWvzhuWi3ja5s
XEANfIKKzEvX6X7u01p19AlNClamWwGoQ8n9UNs92nR7Jmtxbn+lMbptjJgjgWePMwtgRCorEwrg
Ym7bt3FtobUYcQdBPvAm/Soh/Ax0QJyGb4Lt2hRPLk+XcMUKd4c8iIM6O/JeEp2rImAXjf25WvBN
ggH1kxBjDMOB/aKYopal3Ob6mozL+OX5BbgzcG4JBIZ0aTlWMsezfdldrAFt+r6nayNNZBl0885y
nMKamXuSQOBYP/C/rtMICLO7zoGb1ryIILcHgTMpxD8I3DqvgjfWItn1kx5yNAPqF76qfNZC5SXJ
6QvCELrlU5Ex2Dnm0+PeIUfyZo0pxDZjnhOgAcsb/Q7BNHn/c4X7h+EOOLNauz1++dUCy9GqgjOC
+ApRf+SWOcJ2sKvVY2bXQ9dJNz2BbGZZjYXGkwPnrKT5fkqc+VqlQPRgLs71vCu3JtLSNa359pjr
IEpH3aF1IRpYVciNdi3HifVNj5ttQUgdkhp0Qiu+H61LZenxTi8SCHYqbipnjNHpxjvdELcq9a9r
BUpc672jmXckWw8VnScqeEJvbIOHqhVIsnSEQnrrTQXKbVJ2PUmiP/a61ghMJxGgz3Xux3kRZeyX
ie1DRfzHSNcZuMr8lemijkWgFNYqKoVD6KZlImkiDvfp4F0A26gLUhD/I7XWspfv/h/wtaLTPuJu
taSi20OtN29iIZSALV9BqHcLh8zOjMAjkY1LvexRkTUI/bSztGKfAMvAZT4eAbIIiJ0ndY+Ocfjt
8T2GAB5gnMZLyA9P+DDbxHyNVSn4h5iBi92XJrdqTeA2fLiwbz59sj+OTzez5NpZptAUWtLYghVE
lKZIZlhqmwUnt6/jT5Xa6j6CSbRZtRNq+M56dO6tbF8IWhnFT3qcu96e2xTgDmgjG+vvNuzRArmN
P4Xa8/YwAel7poZCWELPRx0RsSiKmkGk1dKHFEdxX6RLrbxKlE+YP5zNziVx0+EQKqBWMi6TIP0D
MI29g01uLhDJWUPLdtMR2t0Xs4sncerTV24QRP3nZdzXjv1U8QPYwC5OhqFJENYSKfs5UOO8bpJr
Jf6DpQYd9Pi6h5DVsShtygZ8AXvkyjQ28iKgThd9k8Qjz5jwpgomom2r4xZKRcarEOx8bJdgitne
oI0jeShUZz5juydZNaivMcxPPp+/zyfMH9BWN715H2TfhKmNjSwLHaYOyNW6SOx3LnBbK0sHHjES
LW8Y2DMOYTcZgyj4I6OD+KJwX9Ni8huT1TgAvJinP23imGGE64dFWTB3R8SI39760CRiack5f/is
7Wmj4NHvqv80jd0iutp6KhEOIhdP4S4OwjoGQh4txVWUaeoAOle0hdBk4NKnQ9DEoEMP1M3fnxDI
Q6cK+ZAANeVRzjxhbV0s8UyWK90TJH3X6b0dVfOGRPtJHWiCKXzpF07n2etYr28p6CWn3xr84eRU
GsDKr28r1bLt0VLzskYOWziDKrxtIPej9THF6LrTPbova4WQuM76WO8/IdyiSEWJojbs4F4DI31Y
ih/ILMHQlLBB1uZDzSIDB/6ZKhS0hIuBr1HyPLdmUVZ21LXzw7lyZLk9FhDtBsir1CTIpChST6AX
SxZUWt3tXgpp/l8YGfdNwa+98Mv81jEaA+YOGpxpLid40YAD2Vp+RxPI//WVhSIIq5ongGuSEdEq
JogXyQeq4crgYbnm3kqYT4vxfwyKseqlBgqr9O5HWx+g3XaPdGoDU22JpnILvqstf4NvR2nByiek
Krg2/dN62/85YR9hj7XI/Khed6bv+3YBuzJwzNJLgNydPludGDxzWFq1d2k1E+W6AZAMk+bWqaEj
vGlOL1NUvigd9OkZQEn7jzXeULVWVTZ6l1w/Dy1EL9qUZyMojaZ5F9LgbN5S2ZDgZ7iSd6hHJ4lM
U4BShZZtJA4whDsfrifJhTCFhbjQInnpT/BhMvWbnb6NwBWDxxgqy8ITGh5N2ZK9MMyJzHuhw0oG
ib66PmPjxhtAcip9I8A6exMAi7AvVorHcIq/LFmkIOAGGXGKTKxwPP8Qo5mHl4JX7QlpooU9UN7f
1NNLviw9Ng3TLH8DnN81oRwC5lJAcm2WHM8dJl0VYIUUuFTtB8uvjwU6+C7NMr/xcLEhFQCB5uzp
dowBegtN9Wc1fFOke8jEsIPv+Pmud+48LX5Gx2ZAiT7+CS6rJUO+NftJfQVoPE28ZlJu4p53CBb8
y+sX7G2inkCUsqdDAsFZSrtIbwuJ5mEtsuasLBiby85AXcwoe0mCe6uWkaJxjpx4qCYf6t/y2n0X
BKIP6zAUWsll50cerYuqTZ/EnfH6F9Fqv2+72Z4iu1DC4qEEjbfdcK5aC3fYQ9v39mUyCktaSMvE
03t3b+PuD0XD2qJL8xjbTF/a6kE3FiquLY/hJzLwyKyRuXaPID+ES7AZvHFSZAJPrYgAPJR4tFCL
sWoGXE6OuUBmJH0y1h3sJM5S7UX+PGYbvTZIvLCVssKKhAoFP1HuuZXC2vcm9w8E+YqrBMDzA1Ai
JYzuHPyhgtPk2e/2rsGuqi77R/WdEd0B1YiF+zfXlL6CohpYdXICda90YZGMDYm7g4IgZ7zpUfgr
D7BvN3KQSOyxetT2uCzZ0nFkc1qnJ65p1zh9TQLDOY2SY5AI8ViuS9nW6zaS7CnqXpgl/uOB4Dyc
vItPEG4pAHTda+17sDOfP7hmY/9DShylxnZ4QrzedpmMLeSaAUSxeE/biYOYCMf2aOAcwzaqaD0q
TwCYCwbapkAf24ZtfAOFXrhbJ52vNWVQ2iX8ZDVVVlo5GdwbEvAPtFH7Vy/orgG32ajse9GesR3Q
NKkMrVdnlUjAddN/2+/r9eekTMPDdeQCY2BWmLc6zG3cFzvaAUCLCSVysfiWwInzdTIQGxYabME5
WNo4n2Z8x4Dl25B16RhEXZo3E8IOS/9j4hUuyp3cFTYOk8yNXi8vmDPPDLVBU6ewcGzBMmvoA8Bl
k1XVlbQeulfoY3zDHAgmS3MkvZkLujUvhRzwYIpUnyTCMcSBNcfWoI/ZO/h2i4kSWo3lpSo3vzqT
laeyuhxPdxd98TyQiYCgdVyhQS12ULvTz4OCY/19Yh/7zy3AC/gA369CtpFT9efPxCgIXhok6RoX
WRJkhHfyOI96ZFVbbuJt1Mz4b4Oolg7Cup8nU7qwxKzDIvYzfYCk1txk2hFycgQYbPKtfNSF9f1+
5H78Wzxzso0VpeVJTmekVUq6tB7qUYCRcjkkjX+TVMBXYsFuJNlofRmT2zdOC3QazZLFvauppquE
HepnBbdzRehzTx7pXHmjCP3lgR5rHn96wmqzojYnCp92LLAfR7hT3IcZbjMb6k5ExDbGFYHut4n8
uFMxPLgojSgvBeJK7lWLIpco6GJVoNY8oBq+Ove3xjalJ4d5s4ABuMSuAK5kMc7ES84ZrO5G4fPt
xZFEoyN5SAnrxrxgxdGE89scJANq+rpdKhJGgwURDjIbQgqCswkVGkDQTop98V/n/94/sGAQGmGw
7Yvnu2HUK3jD/j5Rr6Ctb8xhTPwSTdFKPZDX3Y97WRPQxdwqEeoW8/q+wraNRs2gAisnJ617Qawt
RKP4/0scbaOLtLs5xAFAGVDjLD6IVyG+y4mKJA9Gd9ZM2MSI8Ez/PHYx3I1MYJGPjcB7sNTtQHMD
I94Ywc+kJSxaQfp5L0rKjtaDqnVaDA3mVi/RfY5c9EGvohifPkUJReOr/3Gx6PWWJMU3FQMwtFsM
0/l1oth71T+JSVjHfQDI4uZQsrhaXyadUzfivzP2FUHvv1AuHTBFA+Wi8dK3ibR67NheeTNtTC51
uN4/hbscSE6pD0gR1IGgHR9yaSKlBUe6FeEXXOl6lJ/BkQYTkoghyZyDEh9VdhtkVjDTX7tHhEtM
8T6G+5AWEwW2pbDJoN1zYocwp8IaKDyrRZwSM+kDM+s/cKrh9b41uPc43YwVcwJUhtOq4JrGBx4F
F8c9OHFbcYbnawKm81EX/n4gH++sJjF6+3dngBV16cC6TvXi5hZCsPhAlR3FDavGOOjNaVh4usC2
cRHHHkFLwD+zYXXM/miBrWDJxDZc053yqZ5NNZ1X55im/5qF6xxxLBiLSslxaRa3Hi7xuQrxY1NZ
s28LZOb1+k3h5IDVHAg0nZS+bWxKq4vnzPheXbqHOGfhbOU4qUV4C7hTnyHshVFhtpb0WuMMOgJY
KKI2c/IILmBOy0i1wUwqgmXqmQapiKv2Lzwq+SGvr0OugrGU/8LrT91WCxO7srW/TVxsvbUz3tQr
SA+iS3kdo1lkDa3U6mnmB2CW6xX7EDUov6ePREt4FS/9hZ4k3yz91FxAey3kP+C2Y7D/37FWW4uR
Prv4k6PRZfid6IntGQfcewKKoNpa4Ls41NmVPK+pV5zPuch/a1vfDGuLER9debkingxBw1xU9ozj
25wGgMYinJpwSL7MnHipAHl4VU08EXX5mntfMIyLg/BkLiTr9K2JAn6p83Vd82If0LrFOhmt1Hpt
N4jvwGIyF9ujDNhv1pOX/IdJEDgO/ZbNK/e7elM70Ku6OsQ9ozF/arWCi5quxZ5+gTOnuikjPq8F
PIb/5TLl3rdqnKvftOZmqQxdlG2ahCHocJCCeoJNdrnkVfBB33rR/B0xZSeHOR4glJ1tC+H1cS43
D5MG6mrZWhWefV1bbqSgklvUixo/CC+LGCgi1qBjuYI5zqNq7ufdIavRk8pbtVX0pMRAuDR8hJzw
wX7+4eC/7VVvkLIRgerW4DILhuxYRKhBS2NMtYq/5Dpo+v2W3iRSaeAO8DqfOh8KSWauB0zQsH1A
hUlmDSPVYdK+tssYOx440KUCgR9vJGFwwVpYhWD3VLHZPtzRoUwqktdx8eDgazMXS5Cz1b4lmY8Y
mMhQO+guZAkWqVmNhb1CdAQGF5BGQYzmoDlOXmAwX+kqlnvgPhEcp+mV5ItNXxk0qwhbNXViP1Hg
eI9YNzjA+JlFhtY7EZfwflkeC3tWkoSH8bCNWorUp3G+ivuCMF+etPSCk4TxFm+tMKu2oD1XeIVH
HHRBjqasEXBFMlksDQVJI5kIU1fRHya0wgocAh9fymn7+IVlKB2NrG4WQpYNgk1HX9+y5YnwmWhA
l6iA4FB8APhqfErx8xEPAHAZnmViVKhUe4VOViV2UcrTSASYUgjN6Wk2+DpAOShgBtkJk/KrKILQ
lDco9ip4Ri1QFg7F1QpRclqNFbAPlNT1DpFrAJKm8eMPCtPOQqlIH8tS1y6/OPnwWdShaGyGxPG9
5y1IawRpyDFyzeZY3uHVCGfaXPWDXNTulgCvVePdtiYH17wvNPnp6tzyWlwoG98Gypc0VWroIJhN
z4V9GNUZjgvYL7zsMUt++wGqiiyPrV50T1IzIp+5kEup1vYyggr4bU0=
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
