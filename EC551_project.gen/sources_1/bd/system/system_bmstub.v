// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// -------------------------------------------------------------------------------

`timescale 1 ps / 1 ps

(* BLOCK_STUB = "true" *)
module system (
  pl2ps_axi_0_awaddr,
  pl2ps_axi_0_awlen,
  pl2ps_axi_0_awsize,
  pl2ps_axi_0_awburst,
  pl2ps_axi_0_awlock,
  pl2ps_axi_0_awcache,
  pl2ps_axi_0_awprot,
  pl2ps_axi_0_awqos,
  pl2ps_axi_0_awvalid,
  pl2ps_axi_0_awready,
  pl2ps_axi_0_wdata,
  pl2ps_axi_0_wstrb,
  pl2ps_axi_0_wlast,
  pl2ps_axi_0_wvalid,
  pl2ps_axi_0_wready,
  pl2ps_axi_0_bresp,
  pl2ps_axi_0_bvalid,
  pl2ps_axi_0_bready,
  pl2ps_axi_0_araddr,
  pl2ps_axi_0_arlen,
  pl2ps_axi_0_arsize,
  pl2ps_axi_0_arburst,
  pl2ps_axi_0_arlock,
  pl2ps_axi_0_arcache,
  pl2ps_axi_0_arprot,
  pl2ps_axi_0_arqos,
  pl2ps_axi_0_arvalid,
  pl2ps_axi_0_arready,
  pl2ps_axi_0_rdata,
  pl2ps_axi_0_rresp,
  pl2ps_axi_0_rlast,
  pl2ps_axi_0_rvalid,
  pl2ps_axi_0_rready,
  DDR_cas_n,
  DDR_cke,
  DDR_ck_n,
  DDR_ck_p,
  DDR_cs_n,
  DDR_reset_n,
  DDR_odt,
  DDR_ras_n,
  DDR_we_n,
  DDR_ba,
  DDR_addr,
  DDR_dm,
  DDR_dq,
  DDR_dqs_n,
  DDR_dqs_p,
  FIXED_IO_mio,
  FIXED_IO_ddr_vrn,
  FIXED_IO_ddr_vrp,
  FIXED_IO_ps_srstb,
  FIXED_IO_ps_clk,
  FIXED_IO_ps_porb,
  ps2pl_resetn_0,
  ps2pl_clk50m_0,
  pl2ps_axi_aclk_0,
  pl2ps_axi_reset_n
);

  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 AWADDR" *)
  (* X_INTERFACE_MODE = "slave pl2ps_axi_0" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME pl2ps_axi_0, DATA_WIDTH 64, PROTOCOL AXI4, FREQ_HZ 100000000, ID_WIDTH 0, ADDR_WIDTH 32, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 1, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 256, PHASE 0.0, CLK_DOMAIN system_S_AXI_HP0_ACLK_0, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *)
  input [31:0]pl2ps_axi_0_awaddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 AWLEN" *)
  input [7:0]pl2ps_axi_0_awlen;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 AWSIZE" *)
  input [2:0]pl2ps_axi_0_awsize;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 AWBURST" *)
  input [1:0]pl2ps_axi_0_awburst;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 AWLOCK" *)
  input [0:0]pl2ps_axi_0_awlock;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 AWCACHE" *)
  input [3:0]pl2ps_axi_0_awcache;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 AWPROT" *)
  input [2:0]pl2ps_axi_0_awprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 AWQOS" *)
  input [3:0]pl2ps_axi_0_awqos;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 AWVALID" *)
  input pl2ps_axi_0_awvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 AWREADY" *)
  output pl2ps_axi_0_awready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 WDATA" *)
  input [63:0]pl2ps_axi_0_wdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 WSTRB" *)
  input [7:0]pl2ps_axi_0_wstrb;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 WLAST" *)
  input pl2ps_axi_0_wlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 WVALID" *)
  input pl2ps_axi_0_wvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 WREADY" *)
  output pl2ps_axi_0_wready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 BRESP" *)
  output [1:0]pl2ps_axi_0_bresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 BVALID" *)
  output pl2ps_axi_0_bvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 BREADY" *)
  input pl2ps_axi_0_bready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 ARADDR" *)
  input [31:0]pl2ps_axi_0_araddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 ARLEN" *)
  input [7:0]pl2ps_axi_0_arlen;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 ARSIZE" *)
  input [2:0]pl2ps_axi_0_arsize;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 ARBURST" *)
  input [1:0]pl2ps_axi_0_arburst;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 ARLOCK" *)
  input [0:0]pl2ps_axi_0_arlock;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 ARCACHE" *)
  input [3:0]pl2ps_axi_0_arcache;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 ARPROT" *)
  input [2:0]pl2ps_axi_0_arprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 ARQOS" *)
  input [3:0]pl2ps_axi_0_arqos;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 ARVALID" *)
  input pl2ps_axi_0_arvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 ARREADY" *)
  output pl2ps_axi_0_arready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 RDATA" *)
  output [63:0]pl2ps_axi_0_rdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 RRESP" *)
  output [1:0]pl2ps_axi_0_rresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 RLAST" *)
  output pl2ps_axi_0_rlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 RVALID" *)
  output pl2ps_axi_0_rvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 RREADY" *)
  input pl2ps_axi_0_rready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR CAS_N" *)
  (* X_INTERFACE_MODE = "master DDR" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DDR, CAN_DEBUG false, TIMEPERIOD_PS 1250, MEMORY_TYPE COMPONENTS, DATA_WIDTH 8, CS_ENABLED true, DATA_MASK_ENABLED true, SLOT Single, MEM_ADDR_MAP ROW_COLUMN_BANK, BURST_LENGTH 8, AXI_ARBITRATION_SCHEME TDM, CAS_LATENCY 11, CAS_WRITE_LATENCY 11" *)
  inout DDR_cas_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR CKE" *)
  inout DDR_cke;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR CK_N" *)
  inout DDR_ck_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR CK_P" *)
  inout DDR_ck_p;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR CS_N" *)
  inout DDR_cs_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR RESET_N" *)
  inout DDR_reset_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR ODT" *)
  inout DDR_odt;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR RAS_N" *)
  inout DDR_ras_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR WE_N" *)
  inout DDR_we_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR BA" *)
  inout [2:0]DDR_ba;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR ADDR" *)
  inout [14:0]DDR_addr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR DM" *)
  inout [3:0]DDR_dm;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR DQ" *)
  inout [31:0]DDR_dq;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR DQS_N" *)
  inout [3:0]DDR_dqs_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR DQS_P" *)
  inout [3:0]DDR_dqs_p;
  (* X_INTERFACE_INFO = "xilinx.com:display_processing_system7:fixedio:1.0 FIXED_IO MIO" *)
  (* X_INTERFACE_MODE = "master FIXED_IO" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME FIXED_IO, CAN_DEBUG false" *)
  inout [53:0]FIXED_IO_mio;
  (* X_INTERFACE_INFO = "xilinx.com:display_processing_system7:fixedio:1.0 FIXED_IO DDR_VRN" *)
  inout FIXED_IO_ddr_vrn;
  (* X_INTERFACE_INFO = "xilinx.com:display_processing_system7:fixedio:1.0 FIXED_IO DDR_VRP" *)
  inout FIXED_IO_ddr_vrp;
  (* X_INTERFACE_INFO = "xilinx.com:display_processing_system7:fixedio:1.0 FIXED_IO PS_SRSTB" *)
  inout FIXED_IO_ps_srstb;
  (* X_INTERFACE_INFO = "xilinx.com:display_processing_system7:fixedio:1.0 FIXED_IO PS_CLK" *)
  inout FIXED_IO_ps_clk;
  (* X_INTERFACE_INFO = "xilinx.com:display_processing_system7:fixedio:1.0 FIXED_IO PS_PORB" *)
  inout FIXED_IO_ps_porb;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.PS2PL_RESETN_0 RST" *)
  (* X_INTERFACE_MODE = "master RST.PS2PL_RESETN_0" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.PS2PL_RESETN_0, POLARITY ACTIVE_LOW, INSERT_VIP 0" *)
  output ps2pl_resetn_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.PS2PL_CLK50M_0 CLK" *)
  (* X_INTERFACE_MODE = "master CLK.PS2PL_CLK50M_0" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.PS2PL_CLK50M_0, FREQ_HZ 50000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN system_processing_system7_0_1_FCLK_CLK0, INSERT_VIP 0" *)
  output ps2pl_clk50m_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.PL2PS_AXI_ACLK_0 CLK" *)
  (* X_INTERFACE_MODE = "slave CLK.PL2PS_AXI_ACLK_0" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.PL2PS_AXI_ACLK_0, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN system_S_AXI_HP0_ACLK_0, ASSOCIATED_BUSIF pl2ps_axi_0, INSERT_VIP 0" *)
  input pl2ps_axi_aclk_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.PL2PS_AXI_RESET_N RST" *)
  (* X_INTERFACE_MODE = "slave RST.PL2PS_AXI_RESET_N" *)
  (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.PL2PS_AXI_RESET_N, POLARITY ACTIVE_LOW, INSERT_VIP 0" *)
  input pl2ps_axi_reset_n;

  // stub module has no contents

endmodule
