//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2024.2 (win64) Build 5239630 Fri Nov 08 22:35:27 MST 2024
//Date        : Sun Nov 29 19:43:10 2026
//Host        : LACY running 64-bit major release  (build 9200)
//Command     : generate_target system.bd
//Design      : system
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "system,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=system,x_ipVersion=1.00.a,x_ipLanguage=VERILOG,numBlks=3,numReposBlks=3,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=0,numPkgbdBlks=0,bdsource=USER,da_clkrst_cnt=1,da_ps7_cnt=1,synth_mode=Hierarchical}" *) (* HW_HANDOFF = "system.hwdef" *) 
module system
   (DDR_addr,
    DDR_ba,
    DDR_cas_n,
    DDR_ck_n,
    DDR_ck_p,
    DDR_cke,
    DDR_cs_n,
    DDR_dm,
    DDR_dq,
    DDR_dqs_n,
    DDR_dqs_p,
    DDR_odt,
    DDR_ras_n,
    DDR_reset_n,
    DDR_we_n,
    FIXED_IO_ddr_vrn,
    FIXED_IO_ddr_vrp,
    FIXED_IO_mio,
    FIXED_IO_ps_clk,
    FIXED_IO_ps_porb,
    FIXED_IO_ps_srstb,
    pl2ps_axi_0_araddr,
    pl2ps_axi_0_arburst,
    pl2ps_axi_0_arcache,
    pl2ps_axi_0_arlen,
    pl2ps_axi_0_arlock,
    pl2ps_axi_0_arprot,
    pl2ps_axi_0_arqos,
    pl2ps_axi_0_arready,
    pl2ps_axi_0_arsize,
    pl2ps_axi_0_arvalid,
    pl2ps_axi_0_awaddr,
    pl2ps_axi_0_awburst,
    pl2ps_axi_0_awcache,
    pl2ps_axi_0_awlen,
    pl2ps_axi_0_awlock,
    pl2ps_axi_0_awprot,
    pl2ps_axi_0_awqos,
    pl2ps_axi_0_awready,
    pl2ps_axi_0_awsize,
    pl2ps_axi_0_awvalid,
    pl2ps_axi_0_bready,
    pl2ps_axi_0_bresp,
    pl2ps_axi_0_bvalid,
    pl2ps_axi_0_rdata,
    pl2ps_axi_0_rlast,
    pl2ps_axi_0_rready,
    pl2ps_axi_0_rresp,
    pl2ps_axi_0_rvalid,
    pl2ps_axi_0_wdata,
    pl2ps_axi_0_wlast,
    pl2ps_axi_0_wready,
    pl2ps_axi_0_wstrb,
    pl2ps_axi_0_wvalid,
    pl2ps_axi_aclk_0,
    pl2ps_axi_reset_n,
    ps2pl_clk50m_0,
    ps2pl_resetn_0);
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR ADDR" *) (* X_INTERFACE_MODE = "Master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME DDR, AXI_ARBITRATION_SCHEME TDM, BURST_LENGTH 8, CAN_DEBUG false, CAS_LATENCY 11, CAS_WRITE_LATENCY 11, CS_ENABLED true, DATA_MASK_ENABLED true, DATA_WIDTH 8, MEMORY_TYPE COMPONENTS, MEM_ADDR_MAP ROW_COLUMN_BANK, SLOT Single, TIMEPERIOD_PS 1250" *) inout [14:0]DDR_addr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR BA" *) inout [2:0]DDR_ba;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR CAS_N" *) inout DDR_cas_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR CK_N" *) inout DDR_ck_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR CK_P" *) inout DDR_ck_p;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR CKE" *) inout DDR_cke;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR CS_N" *) inout DDR_cs_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR DM" *) inout [3:0]DDR_dm;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR DQ" *) inout [31:0]DDR_dq;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR DQS_N" *) inout [3:0]DDR_dqs_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR DQS_P" *) inout [3:0]DDR_dqs_p;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR ODT" *) inout DDR_odt;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR RAS_N" *) inout DDR_ras_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR RESET_N" *) inout DDR_reset_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:ddrx:1.0 DDR WE_N" *) inout DDR_we_n;
  (* X_INTERFACE_INFO = "xilinx.com:display_processing_system7:fixedio:1.0 FIXED_IO DDR_VRN" *) (* X_INTERFACE_MODE = "Master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME FIXED_IO, CAN_DEBUG false" *) inout FIXED_IO_ddr_vrn;
  (* X_INTERFACE_INFO = "xilinx.com:display_processing_system7:fixedio:1.0 FIXED_IO DDR_VRP" *) inout FIXED_IO_ddr_vrp;
  (* X_INTERFACE_INFO = "xilinx.com:display_processing_system7:fixedio:1.0 FIXED_IO MIO" *) inout [53:0]FIXED_IO_mio;
  (* X_INTERFACE_INFO = "xilinx.com:display_processing_system7:fixedio:1.0 FIXED_IO PS_CLK" *) inout FIXED_IO_ps_clk;
  (* X_INTERFACE_INFO = "xilinx.com:display_processing_system7:fixedio:1.0 FIXED_IO PS_PORB" *) inout FIXED_IO_ps_porb;
  (* X_INTERFACE_INFO = "xilinx.com:display_processing_system7:fixedio:1.0 FIXED_IO PS_SRSTB" *) inout FIXED_IO_ps_srstb;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 ARADDR" *) (* X_INTERFACE_MODE = "Slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME pl2ps_axi_0, ADDR_WIDTH 32, ARUSER_WIDTH 0, AWUSER_WIDTH 0, BUSER_WIDTH 0, CLK_DOMAIN system_S_AXI_HP0_ACLK_0, DATA_WIDTH 64, FREQ_HZ 100000000, HAS_BRESP 1, HAS_BURST 1, HAS_CACHE 1, HAS_LOCK 1, HAS_PROT 1, HAS_QOS 1, HAS_REGION 1, HAS_RRESP 1, HAS_WSTRB 1, ID_WIDTH 0, INSERT_VIP 0, MAX_BURST_LENGTH 256, NUM_READ_OUTSTANDING 1, NUM_READ_THREADS 1, NUM_WRITE_OUTSTANDING 1, NUM_WRITE_THREADS 1, PHASE 0.0, PROTOCOL AXI4, READ_WRITE_MODE READ_WRITE, RUSER_BITS_PER_BYTE 0, RUSER_WIDTH 0, SUPPORTS_NARROW_BURST 1, WUSER_BITS_PER_BYTE 0, WUSER_WIDTH 0" *) input [31:0]pl2ps_axi_0_araddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 ARBURST" *) input [1:0]pl2ps_axi_0_arburst;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 ARCACHE" *) input [3:0]pl2ps_axi_0_arcache;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 ARLEN" *) input [7:0]pl2ps_axi_0_arlen;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 ARLOCK" *) input [0:0]pl2ps_axi_0_arlock;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 ARPROT" *) input [2:0]pl2ps_axi_0_arprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 ARQOS" *) input [3:0]pl2ps_axi_0_arqos;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 ARREADY" *) output pl2ps_axi_0_arready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 ARSIZE" *) input [2:0]pl2ps_axi_0_arsize;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 ARVALID" *) input pl2ps_axi_0_arvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 AWADDR" *) input [31:0]pl2ps_axi_0_awaddr;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 AWBURST" *) input [1:0]pl2ps_axi_0_awburst;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 AWCACHE" *) input [3:0]pl2ps_axi_0_awcache;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 AWLEN" *) input [7:0]pl2ps_axi_0_awlen;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 AWLOCK" *) input [0:0]pl2ps_axi_0_awlock;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 AWPROT" *) input [2:0]pl2ps_axi_0_awprot;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 AWQOS" *) input [3:0]pl2ps_axi_0_awqos;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 AWREADY" *) output pl2ps_axi_0_awready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 AWSIZE" *) input [2:0]pl2ps_axi_0_awsize;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 AWVALID" *) input pl2ps_axi_0_awvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 BREADY" *) input pl2ps_axi_0_bready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 BRESP" *) output [1:0]pl2ps_axi_0_bresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 BVALID" *) output pl2ps_axi_0_bvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 RDATA" *) output [63:0]pl2ps_axi_0_rdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 RLAST" *) output pl2ps_axi_0_rlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 RREADY" *) input pl2ps_axi_0_rready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 RRESP" *) output [1:0]pl2ps_axi_0_rresp;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 RVALID" *) output pl2ps_axi_0_rvalid;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 WDATA" *) input [63:0]pl2ps_axi_0_wdata;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 WLAST" *) input pl2ps_axi_0_wlast;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 WREADY" *) output pl2ps_axi_0_wready;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 WSTRB" *) input [7:0]pl2ps_axi_0_wstrb;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 pl2ps_axi_0 WVALID" *) input pl2ps_axi_0_wvalid;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.PL2PS_AXI_ACLK_0 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.PL2PS_AXI_ACLK_0, ASSOCIATED_BUSIF pl2ps_axi_0, CLK_DOMAIN system_S_AXI_HP0_ACLK_0, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) input pl2ps_axi_aclk_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.PL2PS_AXI_RESET_N RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.PL2PS_AXI_RESET_N, INSERT_VIP 0, POLARITY ACTIVE_LOW" *) input pl2ps_axi_reset_n;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 CLK.PS2PL_CLK50M_0 CLK" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CLK.PS2PL_CLK50M_0, CLK_DOMAIN system_processing_system7_0_1_FCLK_CLK0, FREQ_HZ 50000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0" *) output ps2pl_clk50m_0;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 RST.PS2PL_RESETN_0 RST" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME RST.PS2PL_RESETN_0, INSERT_VIP 0, POLARITY ACTIVE_LOW" *) output ps2pl_resetn_0;

  wire [14:0]DDR_addr;
  wire [2:0]DDR_ba;
  wire DDR_cas_n;
  wire DDR_ck_n;
  wire DDR_ck_p;
  wire DDR_cke;
  wire DDR_cs_n;
  wire [3:0]DDR_dm;
  wire [31:0]DDR_dq;
  wire [3:0]DDR_dqs_n;
  wire [3:0]DDR_dqs_p;
  wire DDR_odt;
  wire DDR_ras_n;
  wire DDR_reset_n;
  wire DDR_we_n;
  wire FIXED_IO_ddr_vrn;
  wire FIXED_IO_ddr_vrp;
  wire [53:0]FIXED_IO_mio;
  wire FIXED_IO_ps_clk;
  wire FIXED_IO_ps_porb;
  wire FIXED_IO_ps_srstb;
  wire [31:0]pl2ps_axi_0_araddr;
  wire [1:0]pl2ps_axi_0_arburst;
  wire [3:0]pl2ps_axi_0_arcache;
  wire [7:0]pl2ps_axi_0_arlen;
  wire [0:0]pl2ps_axi_0_arlock;
  wire [2:0]pl2ps_axi_0_arprot;
  wire [3:0]pl2ps_axi_0_arqos;
  wire pl2ps_axi_0_arready;
  wire [2:0]pl2ps_axi_0_arsize;
  wire pl2ps_axi_0_arvalid;
  wire [31:0]pl2ps_axi_0_awaddr;
  wire [1:0]pl2ps_axi_0_awburst;
  wire [3:0]pl2ps_axi_0_awcache;
  wire [7:0]pl2ps_axi_0_awlen;
  wire [0:0]pl2ps_axi_0_awlock;
  wire [2:0]pl2ps_axi_0_awprot;
  wire [3:0]pl2ps_axi_0_awqos;
  wire pl2ps_axi_0_awready;
  wire [2:0]pl2ps_axi_0_awsize;
  wire pl2ps_axi_0_awvalid;
  wire pl2ps_axi_0_bready;
  wire [1:0]pl2ps_axi_0_bresp;
  wire pl2ps_axi_0_bvalid;
  wire [63:0]pl2ps_axi_0_rdata;
  wire pl2ps_axi_0_rlast;
  wire pl2ps_axi_0_rready;
  wire [1:0]pl2ps_axi_0_rresp;
  wire pl2ps_axi_0_rvalid;
  wire [63:0]pl2ps_axi_0_wdata;
  wire pl2ps_axi_0_wlast;
  wire pl2ps_axi_0_wready;
  wire [7:0]pl2ps_axi_0_wstrb;
  wire pl2ps_axi_0_wvalid;
  wire pl2ps_axi_aclk_0;
  wire pl2ps_axi_reset_n;
  wire [0:0]proc_sys_reset_0_peripheral_aresetn;
  wire ps2pl_clk50m_0;
  wire ps2pl_resetn_0;
  wire [31:0]smartconnect_0_M00_AXI_ARADDR;
  wire [1:0]smartconnect_0_M00_AXI_ARBURST;
  wire [3:0]smartconnect_0_M00_AXI_ARCACHE;
  wire [3:0]smartconnect_0_M00_AXI_ARLEN;
  wire [1:0]smartconnect_0_M00_AXI_ARLOCK;
  wire [2:0]smartconnect_0_M00_AXI_ARPROT;
  wire [3:0]smartconnect_0_M00_AXI_ARQOS;
  wire smartconnect_0_M00_AXI_ARREADY;
  wire [2:0]smartconnect_0_M00_AXI_ARSIZE;
  wire smartconnect_0_M00_AXI_ARVALID;
  wire [31:0]smartconnect_0_M00_AXI_AWADDR;
  wire [1:0]smartconnect_0_M00_AXI_AWBURST;
  wire [3:0]smartconnect_0_M00_AXI_AWCACHE;
  wire [3:0]smartconnect_0_M00_AXI_AWLEN;
  wire [1:0]smartconnect_0_M00_AXI_AWLOCK;
  wire [2:0]smartconnect_0_M00_AXI_AWPROT;
  wire [3:0]smartconnect_0_M00_AXI_AWQOS;
  wire smartconnect_0_M00_AXI_AWREADY;
  wire [2:0]smartconnect_0_M00_AXI_AWSIZE;
  wire smartconnect_0_M00_AXI_AWVALID;
  wire smartconnect_0_M00_AXI_BREADY;
  wire [1:0]smartconnect_0_M00_AXI_BRESP;
  wire smartconnect_0_M00_AXI_BVALID;
  wire [63:0]smartconnect_0_M00_AXI_RDATA;
  wire smartconnect_0_M00_AXI_RLAST;
  wire smartconnect_0_M00_AXI_RREADY;
  wire [1:0]smartconnect_0_M00_AXI_RRESP;
  wire smartconnect_0_M00_AXI_RVALID;
  wire [63:0]smartconnect_0_M00_AXI_WDATA;
  wire smartconnect_0_M00_AXI_WLAST;
  wire smartconnect_0_M00_AXI_WREADY;
  wire [7:0]smartconnect_0_M00_AXI_WSTRB;
  wire smartconnect_0_M00_AXI_WVALID;

  system_proc_sys_reset_0_1 proc_sys_reset_0
       (.aux_reset_in(1'b1),
        .dcm_locked(1'b1),
        .ext_reset_in(pl2ps_axi_reset_n),
        .mb_debug_sys_rst(1'b0),
        .peripheral_aresetn(proc_sys_reset_0_peripheral_aresetn),
        .slowest_sync_clk(ps2pl_clk50m_0));
  system_processing_system7_0_1 processing_system7_0
       (.DDR_Addr(DDR_addr),
        .DDR_BankAddr(DDR_ba),
        .DDR_CAS_n(DDR_cas_n),
        .DDR_CKE(DDR_cke),
        .DDR_CS_n(DDR_cs_n),
        .DDR_Clk(DDR_ck_p),
        .DDR_Clk_n(DDR_ck_n),
        .DDR_DM(DDR_dm),
        .DDR_DQ(DDR_dq),
        .DDR_DQS(DDR_dqs_p),
        .DDR_DQS_n(DDR_dqs_n),
        .DDR_DRSTB(DDR_reset_n),
        .DDR_ODT(DDR_odt),
        .DDR_RAS_n(DDR_ras_n),
        .DDR_VRN(FIXED_IO_ddr_vrn),
        .DDR_VRP(FIXED_IO_ddr_vrp),
        .DDR_WEB(DDR_we_n),
        .FCLK_CLK0(ps2pl_clk50m_0),
        .FCLK_RESET0_N(ps2pl_resetn_0),
        .MIO(FIXED_IO_mio),
        .PS_CLK(FIXED_IO_ps_clk),
        .PS_PORB(FIXED_IO_ps_porb),
        .PS_SRSTB(FIXED_IO_ps_srstb),
        .S_AXI_HP0_ACLK(pl2ps_axi_aclk_0),
        .S_AXI_HP0_ARADDR(smartconnect_0_M00_AXI_ARADDR),
        .S_AXI_HP0_ARBURST(smartconnect_0_M00_AXI_ARBURST),
        .S_AXI_HP0_ARCACHE(smartconnect_0_M00_AXI_ARCACHE),
        .S_AXI_HP0_ARID({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .S_AXI_HP0_ARLEN(smartconnect_0_M00_AXI_ARLEN),
        .S_AXI_HP0_ARLOCK(smartconnect_0_M00_AXI_ARLOCK),
        .S_AXI_HP0_ARPROT(smartconnect_0_M00_AXI_ARPROT),
        .S_AXI_HP0_ARQOS(smartconnect_0_M00_AXI_ARQOS),
        .S_AXI_HP0_ARREADY(smartconnect_0_M00_AXI_ARREADY),
        .S_AXI_HP0_ARSIZE(smartconnect_0_M00_AXI_ARSIZE),
        .S_AXI_HP0_ARVALID(smartconnect_0_M00_AXI_ARVALID),
        .S_AXI_HP0_AWADDR(smartconnect_0_M00_AXI_AWADDR),
        .S_AXI_HP0_AWBURST(smartconnect_0_M00_AXI_AWBURST),
        .S_AXI_HP0_AWCACHE(smartconnect_0_M00_AXI_AWCACHE),
        .S_AXI_HP0_AWID({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .S_AXI_HP0_AWLEN(smartconnect_0_M00_AXI_AWLEN),
        .S_AXI_HP0_AWLOCK(smartconnect_0_M00_AXI_AWLOCK),
        .S_AXI_HP0_AWPROT(smartconnect_0_M00_AXI_AWPROT),
        .S_AXI_HP0_AWQOS(smartconnect_0_M00_AXI_AWQOS),
        .S_AXI_HP0_AWREADY(smartconnect_0_M00_AXI_AWREADY),
        .S_AXI_HP0_AWSIZE(smartconnect_0_M00_AXI_AWSIZE),
        .S_AXI_HP0_AWVALID(smartconnect_0_M00_AXI_AWVALID),
        .S_AXI_HP0_BREADY(smartconnect_0_M00_AXI_BREADY),
        .S_AXI_HP0_BRESP(smartconnect_0_M00_AXI_BRESP),
        .S_AXI_HP0_BVALID(smartconnect_0_M00_AXI_BVALID),
        .S_AXI_HP0_RDATA(smartconnect_0_M00_AXI_RDATA),
        .S_AXI_HP0_RDISSUECAP1_EN(1'b0),
        .S_AXI_HP0_RLAST(smartconnect_0_M00_AXI_RLAST),
        .S_AXI_HP0_RREADY(smartconnect_0_M00_AXI_RREADY),
        .S_AXI_HP0_RRESP(smartconnect_0_M00_AXI_RRESP),
        .S_AXI_HP0_RVALID(smartconnect_0_M00_AXI_RVALID),
        .S_AXI_HP0_WDATA(smartconnect_0_M00_AXI_WDATA),
        .S_AXI_HP0_WID({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .S_AXI_HP0_WLAST(smartconnect_0_M00_AXI_WLAST),
        .S_AXI_HP0_WREADY(smartconnect_0_M00_AXI_WREADY),
        .S_AXI_HP0_WRISSUECAP1_EN(1'b0),
        .S_AXI_HP0_WSTRB(smartconnect_0_M00_AXI_WSTRB),
        .S_AXI_HP0_WVALID(smartconnect_0_M00_AXI_WVALID));
  system_smartconnect_0_1 smartconnect_0
       (.M00_AXI_araddr(smartconnect_0_M00_AXI_ARADDR),
        .M00_AXI_arburst(smartconnect_0_M00_AXI_ARBURST),
        .M00_AXI_arcache(smartconnect_0_M00_AXI_ARCACHE),
        .M00_AXI_arlen(smartconnect_0_M00_AXI_ARLEN),
        .M00_AXI_arlock(smartconnect_0_M00_AXI_ARLOCK),
        .M00_AXI_arprot(smartconnect_0_M00_AXI_ARPROT),
        .M00_AXI_arqos(smartconnect_0_M00_AXI_ARQOS),
        .M00_AXI_arready(smartconnect_0_M00_AXI_ARREADY),
        .M00_AXI_arsize(smartconnect_0_M00_AXI_ARSIZE),
        .M00_AXI_arvalid(smartconnect_0_M00_AXI_ARVALID),
        .M00_AXI_awaddr(smartconnect_0_M00_AXI_AWADDR),
        .M00_AXI_awburst(smartconnect_0_M00_AXI_AWBURST),
        .M00_AXI_awcache(smartconnect_0_M00_AXI_AWCACHE),
        .M00_AXI_awlen(smartconnect_0_M00_AXI_AWLEN),
        .M00_AXI_awlock(smartconnect_0_M00_AXI_AWLOCK),
        .M00_AXI_awprot(smartconnect_0_M00_AXI_AWPROT),
        .M00_AXI_awqos(smartconnect_0_M00_AXI_AWQOS),
        .M00_AXI_awready(smartconnect_0_M00_AXI_AWREADY),
        .M00_AXI_awsize(smartconnect_0_M00_AXI_AWSIZE),
        .M00_AXI_awvalid(smartconnect_0_M00_AXI_AWVALID),
        .M00_AXI_bready(smartconnect_0_M00_AXI_BREADY),
        .M00_AXI_bresp(smartconnect_0_M00_AXI_BRESP),
        .M00_AXI_bvalid(smartconnect_0_M00_AXI_BVALID),
        .M00_AXI_rdata(smartconnect_0_M00_AXI_RDATA),
        .M00_AXI_rlast(smartconnect_0_M00_AXI_RLAST),
        .M00_AXI_rready(smartconnect_0_M00_AXI_RREADY),
        .M00_AXI_rresp(smartconnect_0_M00_AXI_RRESP),
        .M00_AXI_rvalid(smartconnect_0_M00_AXI_RVALID),
        .M00_AXI_wdata(smartconnect_0_M00_AXI_WDATA),
        .M00_AXI_wlast(smartconnect_0_M00_AXI_WLAST),
        .M00_AXI_wready(smartconnect_0_M00_AXI_WREADY),
        .M00_AXI_wstrb(smartconnect_0_M00_AXI_WSTRB),
        .M00_AXI_wvalid(smartconnect_0_M00_AXI_WVALID),
        .S00_AXI_araddr(pl2ps_axi_0_araddr),
        .S00_AXI_arburst(pl2ps_axi_0_arburst),
        .S00_AXI_arcache(pl2ps_axi_0_arcache),
        .S00_AXI_arlen(pl2ps_axi_0_arlen),
        .S00_AXI_arlock(pl2ps_axi_0_arlock),
        .S00_AXI_arprot(pl2ps_axi_0_arprot),
        .S00_AXI_arqos(pl2ps_axi_0_arqos),
        .S00_AXI_arready(pl2ps_axi_0_arready),
        .S00_AXI_arsize(pl2ps_axi_0_arsize),
        .S00_AXI_arvalid(pl2ps_axi_0_arvalid),
        .S00_AXI_awaddr(pl2ps_axi_0_awaddr),
        .S00_AXI_awburst(pl2ps_axi_0_awburst),
        .S00_AXI_awcache(pl2ps_axi_0_awcache),
        .S00_AXI_awlen(pl2ps_axi_0_awlen),
        .S00_AXI_awlock(pl2ps_axi_0_awlock),
        .S00_AXI_awprot(pl2ps_axi_0_awprot),
        .S00_AXI_awqos(pl2ps_axi_0_awqos),
        .S00_AXI_awready(pl2ps_axi_0_awready),
        .S00_AXI_awsize(pl2ps_axi_0_awsize),
        .S00_AXI_awvalid(pl2ps_axi_0_awvalid),
        .S00_AXI_bready(pl2ps_axi_0_bready),
        .S00_AXI_bresp(pl2ps_axi_0_bresp),
        .S00_AXI_bvalid(pl2ps_axi_0_bvalid),
        .S00_AXI_rdata(pl2ps_axi_0_rdata),
        .S00_AXI_rlast(pl2ps_axi_0_rlast),
        .S00_AXI_rready(pl2ps_axi_0_rready),
        .S00_AXI_rresp(pl2ps_axi_0_rresp),
        .S00_AXI_rvalid(pl2ps_axi_0_rvalid),
        .S00_AXI_wdata(pl2ps_axi_0_wdata),
        .S00_AXI_wlast(pl2ps_axi_0_wlast),
        .S00_AXI_wready(pl2ps_axi_0_wready),
        .S00_AXI_wstrb(pl2ps_axi_0_wstrb),
        .S00_AXI_wvalid(pl2ps_axi_0_wvalid),
        .aclk(pl2ps_axi_aclk_0),
        .aresetn(proc_sys_reset_0_peripheral_aresetn));
endmodule
