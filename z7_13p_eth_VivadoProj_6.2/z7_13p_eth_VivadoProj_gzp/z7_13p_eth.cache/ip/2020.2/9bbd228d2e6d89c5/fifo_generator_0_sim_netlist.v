// Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2020.2 (win64) Build 3064766 Wed Nov 18 09:12:45 MST 2020
// Date        : Wed Mar 12 11:43:40 2025
// Host        : PC-20240920GGDE running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ fifo_generator_0_sim_netlist.v
// Design      : fifo_generator_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z100ffg900-2
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "fifo_generator_0,fifo_generator_v13_2_5,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "fifo_generator_v13_2_5,Vivado 2020.2" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
   (wr_clk,
    wr_rst,
    rd_clk,
    rd_rst,
    din,
    wr_en,
    rd_en,
    dout,
    full,
    empty);
  (* x_interface_info = "xilinx.com:signal:clock:1.0 write_clk CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME write_clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.000, INSERT_VIP 0" *) input wr_clk;
  input wr_rst;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 read_clk CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME read_clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.000, INSERT_VIP 0" *) input rd_clk;
  input rd_rst;
  (* x_interface_info = "xilinx.com:interface:fifo_write:1.0 FIFO_WRITE WR_DATA" *) input [31:0]din;
  (* x_interface_info = "xilinx.com:interface:fifo_write:1.0 FIFO_WRITE WR_EN" *) input wr_en;
  (* x_interface_info = "xilinx.com:interface:fifo_read:1.0 FIFO_READ RD_EN" *) input rd_en;
  (* x_interface_info = "xilinx.com:interface:fifo_read:1.0 FIFO_READ RD_DATA" *) output [31:0]dout;
  (* x_interface_info = "xilinx.com:interface:fifo_write:1.0 FIFO_WRITE FULL" *) output full;
  (* x_interface_info = "xilinx.com:interface:fifo_read:1.0 FIFO_READ EMPTY" *) output empty;

  wire [31:0]din;
  wire [31:0]dout;
  wire empty;
  wire full;
  wire rd_clk;
  wire rd_en;
  wire rd_rst;
  wire wr_clk;
  wire wr_en;
  wire wr_rst;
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
  wire NLW_U0_rd_rst_busy_UNCONNECTED;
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
  wire NLW_U0_wr_rst_busy_UNCONNECTED;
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
  wire [9:0]NLW_U0_data_count_UNCONNECTED;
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
  wire [9:0]NLW_U0_rd_data_count_UNCONNECTED;
  wire [0:0]NLW_U0_s_axi_bid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_bresp_UNCONNECTED;
  wire [0:0]NLW_U0_s_axi_buser_UNCONNECTED;
  wire [63:0]NLW_U0_s_axi_rdata_UNCONNECTED;
  wire [0:0]NLW_U0_s_axi_rid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_rresp_UNCONNECTED;
  wire [0:0]NLW_U0_s_axi_ruser_UNCONNECTED;
  wire [9:0]NLW_U0_wr_data_count_UNCONNECTED;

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
  (* C_DATA_COUNT_WIDTH = "10" *) 
  (* C_DEFAULT_VALUE = "BlankString" *) 
  (* C_DIN_WIDTH = "32" *) 
  (* C_DIN_WIDTH_AXIS = "1" *) 
  (* C_DIN_WIDTH_RACH = "32" *) 
  (* C_DIN_WIDTH_RDCH = "64" *) 
  (* C_DIN_WIDTH_WACH = "1" *) 
  (* C_DIN_WIDTH_WDCH = "64" *) 
  (* C_DIN_WIDTH_WRCH = "2" *) 
  (* C_DOUT_RST_VAL = "0" *) 
  (* C_DOUT_WIDTH = "32" *) 
  (* C_ENABLE_RLOCS = "0" *) 
  (* C_ENABLE_RST_SYNC = "0" *) 
  (* C_EN_SAFETY_CKT = "0" *) 
  (* C_ERROR_INJECTION_TYPE = "0" *) 
  (* C_ERROR_INJECTION_TYPE_AXIS = "0" *) 
  (* C_ERROR_INJECTION_TYPE_RACH = "0" *) 
  (* C_ERROR_INJECTION_TYPE_RDCH = "0" *) 
  (* C_ERROR_INJECTION_TYPE_WACH = "0" *) 
  (* C_ERROR_INJECTION_TYPE_WDCH = "0" *) 
  (* C_ERROR_INJECTION_TYPE_WRCH = "0" *) 
  (* C_FAMILY = "zynq" *) 
  (* C_FULL_FLAGS_RST_VAL = "0" *) 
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
  (* C_HAS_RD_DATA_COUNT = "0" *) 
  (* C_HAS_RD_RST = "0" *) 
  (* C_HAS_RST = "1" *) 
  (* C_HAS_SLAVE_CE = "0" *) 
  (* C_HAS_SRST = "0" *) 
  (* C_HAS_UNDERFLOW = "0" *) 
  (* C_HAS_VALID = "0" *) 
  (* C_HAS_WR_ACK = "0" *) 
  (* C_HAS_WR_DATA_COUNT = "0" *) 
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
  (* C_PRIM_FIFO_TYPE = "1kx36" *) 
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
  (* C_PROG_FULL_THRESH_ASSERT_VAL = "1021" *) 
  (* C_PROG_FULL_THRESH_ASSERT_VAL_AXIS = "1023" *) 
  (* C_PROG_FULL_THRESH_ASSERT_VAL_RACH = "1023" *) 
  (* C_PROG_FULL_THRESH_ASSERT_VAL_RDCH = "1023" *) 
  (* C_PROG_FULL_THRESH_ASSERT_VAL_WACH = "1023" *) 
  (* C_PROG_FULL_THRESH_ASSERT_VAL_WDCH = "1023" *) 
  (* C_PROG_FULL_THRESH_ASSERT_VAL_WRCH = "1023" *) 
  (* C_PROG_FULL_THRESH_NEGATE_VAL = "1020" *) 
  (* C_PROG_FULL_TYPE = "0" *) 
  (* C_PROG_FULL_TYPE_AXIS = "0" *) 
  (* C_PROG_FULL_TYPE_RACH = "0" *) 
  (* C_PROG_FULL_TYPE_RDCH = "0" *) 
  (* C_PROG_FULL_TYPE_WACH = "0" *) 
  (* C_PROG_FULL_TYPE_WDCH = "0" *) 
  (* C_PROG_FULL_TYPE_WRCH = "0" *) 
  (* C_RACH_TYPE = "0" *) 
  (* C_RDCH_TYPE = "0" *) 
  (* C_RD_DATA_COUNT_WIDTH = "10" *) 
  (* C_RD_DEPTH = "1024" *) 
  (* C_RD_FREQ = "1" *) 
  (* C_RD_PNTR_WIDTH = "10" *) 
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
  (* C_WR_DATA_COUNT_WIDTH = "10" *) 
  (* C_WR_DEPTH = "1024" *) 
  (* C_WR_DEPTH_AXIS = "1024" *) 
  (* C_WR_DEPTH_RACH = "16" *) 
  (* C_WR_DEPTH_RDCH = "1024" *) 
  (* C_WR_DEPTH_WACH = "16" *) 
  (* C_WR_DEPTH_WDCH = "1024" *) 
  (* C_WR_DEPTH_WRCH = "16" *) 
  (* C_WR_FREQ = "1" *) 
  (* C_WR_PNTR_WIDTH = "10" *) 
  (* C_WR_PNTR_WIDTH_AXIS = "10" *) 
  (* C_WR_PNTR_WIDTH_RACH = "4" *) 
  (* C_WR_PNTR_WIDTH_RDCH = "10" *) 
  (* C_WR_PNTR_WIDTH_WACH = "4" *) 
  (* C_WR_PNTR_WIDTH_WDCH = "10" *) 
  (* C_WR_PNTR_WIDTH_WRCH = "4" *) 
  (* C_WR_RESPONSE_LATENCY = "1" *) 
  (* is_du_within_envelope = "true" *) 
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_fifo_generator_v13_2_5 U0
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
        .data_count(NLW_U0_data_count_UNCONNECTED[9:0]),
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
        .prog_empty_thresh({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .prog_empty_thresh_assert({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .prog_empty_thresh_negate({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .prog_full(NLW_U0_prog_full_UNCONNECTED),
        .prog_full_thresh({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .prog_full_thresh_assert({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .prog_full_thresh_negate({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .rd_clk(rd_clk),
        .rd_data_count(NLW_U0_rd_data_count_UNCONNECTED[9:0]),
        .rd_en(rd_en),
        .rd_rst(rd_rst),
        .rd_rst_busy(NLW_U0_rd_rst_busy_UNCONNECTED),
        .rst(1'b0),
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
        .wr_data_count(NLW_U0_wr_data_count_UNCONNECTED[9:0]),
        .wr_en(wr_en),
        .wr_rst(wr_rst),
        .wr_rst_busy(NLW_U0_wr_rst_busy_UNCONNECTED));
endmodule

(* DEST_SYNC_FF = "2" *) (* INIT_SYNC_FF = "0" *) (* REG_OUTPUT = "1" *) 
(* SIM_ASSERT_CHK = "0" *) (* SIM_LOSSLESS_GRAY_CHK = "0" *) (* VERSION = "0" *) 
(* WIDTH = "10" *) (* XPM_MODULE = "TRUE" *) (* is_du_within_envelope = "true" *) 
(* keep_hierarchy = "true" *) (* xpm_cdc = "GRAY" *) 
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_xpm_cdc_gray
   (src_clk,
    src_in_bin,
    dest_clk,
    dest_out_bin);
  input src_clk;
  input [9:0]src_in_bin;
  input dest_clk;
  output [9:0]dest_out_bin;

  wire [9:0]async_path;
  wire [8:0]binval;
  wire dest_clk;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "GRAY" *) wire [9:0]\dest_graysync_ff[0] ;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "GRAY" *) wire [9:0]\dest_graysync_ff[1] ;
  wire [9:0]dest_out_bin;
  wire [8:0]gray_enc;
  wire src_clk;
  wire [9:0]src_in_bin;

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
  FDRE \dest_graysync_ff_reg[0][8] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[8]),
        .Q(\dest_graysync_ff[0] [8]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][9] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[9]),
        .Q(\dest_graysync_ff[0] [9]),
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
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][8] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [8]),
        .Q(\dest_graysync_ff[1] [8]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][9] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [9]),
        .Q(\dest_graysync_ff[1] [9]),
        .R(1'b0));
  LUT5 #(
    .INIT(32'h96696996)) 
    \dest_out_bin_ff[0]_i_1 
       (.I0(\dest_graysync_ff[1] [0]),
        .I1(\dest_graysync_ff[1] [2]),
        .I2(binval[4]),
        .I3(\dest_graysync_ff[1] [3]),
        .I4(\dest_graysync_ff[1] [1]),
        .O(binval[0]));
  LUT4 #(
    .INIT(16'h6996)) 
    \dest_out_bin_ff[1]_i_1 
       (.I0(\dest_graysync_ff[1] [1]),
        .I1(\dest_graysync_ff[1] [3]),
        .I2(binval[4]),
        .I3(\dest_graysync_ff[1] [2]),
        .O(binval[1]));
  LUT3 #(
    .INIT(8'h96)) 
    \dest_out_bin_ff[2]_i_1 
       (.I0(\dest_graysync_ff[1] [2]),
        .I1(binval[4]),
        .I2(\dest_graysync_ff[1] [3]),
        .O(binval[2]));
  LUT2 #(
    .INIT(4'h6)) 
    \dest_out_bin_ff[3]_i_1 
       (.I0(\dest_graysync_ff[1] [3]),
        .I1(binval[4]),
        .O(binval[3]));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \dest_out_bin_ff[4]_i_1 
       (.I0(\dest_graysync_ff[1] [4]),
        .I1(\dest_graysync_ff[1] [6]),
        .I2(\dest_graysync_ff[1] [8]),
        .I3(\dest_graysync_ff[1] [9]),
        .I4(\dest_graysync_ff[1] [7]),
        .I5(\dest_graysync_ff[1] [5]),
        .O(binval[4]));
  LUT5 #(
    .INIT(32'h96696996)) 
    \dest_out_bin_ff[5]_i_1 
       (.I0(\dest_graysync_ff[1] [5]),
        .I1(\dest_graysync_ff[1] [7]),
        .I2(\dest_graysync_ff[1] [9]),
        .I3(\dest_graysync_ff[1] [8]),
        .I4(\dest_graysync_ff[1] [6]),
        .O(binval[5]));
  LUT4 #(
    .INIT(16'h6996)) 
    \dest_out_bin_ff[6]_i_1 
       (.I0(\dest_graysync_ff[1] [6]),
        .I1(\dest_graysync_ff[1] [8]),
        .I2(\dest_graysync_ff[1] [9]),
        .I3(\dest_graysync_ff[1] [7]),
        .O(binval[6]));
  LUT3 #(
    .INIT(8'h96)) 
    \dest_out_bin_ff[7]_i_1 
       (.I0(\dest_graysync_ff[1] [7]),
        .I1(\dest_graysync_ff[1] [9]),
        .I2(\dest_graysync_ff[1] [8]),
        .O(binval[7]));
  LUT2 #(
    .INIT(4'h6)) 
    \dest_out_bin_ff[8]_i_1 
       (.I0(\dest_graysync_ff[1] [8]),
        .I1(\dest_graysync_ff[1] [9]),
        .O(binval[8]));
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
        .D(binval[7]),
        .Q(dest_out_bin[7]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[8] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[8]),
        .Q(dest_out_bin[8]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[9] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[1] [9]),
        .Q(dest_out_bin[9]),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[0]_i_1 
       (.I0(src_in_bin[1]),
        .I1(src_in_bin[0]),
        .O(gray_enc[0]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[1]_i_1 
       (.I0(src_in_bin[2]),
        .I1(src_in_bin[1]),
        .O(gray_enc[1]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[2]_i_1 
       (.I0(src_in_bin[3]),
        .I1(src_in_bin[2]),
        .O(gray_enc[2]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[3]_i_1 
       (.I0(src_in_bin[4]),
        .I1(src_in_bin[3]),
        .O(gray_enc[3]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[4]_i_1 
       (.I0(src_in_bin[5]),
        .I1(src_in_bin[4]),
        .O(gray_enc[4]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[5]_i_1 
       (.I0(src_in_bin[6]),
        .I1(src_in_bin[5]),
        .O(gray_enc[5]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[6]_i_1 
       (.I0(src_in_bin[7]),
        .I1(src_in_bin[6]),
        .O(gray_enc[6]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[7]_i_1 
       (.I0(src_in_bin[8]),
        .I1(src_in_bin[7]),
        .O(gray_enc[7]));
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[8]_i_1 
       (.I0(src_in_bin[9]),
        .I1(src_in_bin[8]),
        .O(gray_enc[8]));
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
        .D(gray_enc[7]),
        .Q(async_path[7]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[8] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[8]),
        .Q(async_path[8]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[9] 
       (.C(src_clk),
        .CE(1'b1),
        .D(src_in_bin[9]),
        .Q(async_path[9]),
        .R(1'b0));
endmodule

(* DEST_SYNC_FF = "2" *) (* INIT_SYNC_FF = "0" *) (* ORIG_REF_NAME = "xpm_cdc_gray" *) 
(* REG_OUTPUT = "1" *) (* SIM_ASSERT_CHK = "0" *) (* SIM_LOSSLESS_GRAY_CHK = "0" *) 
(* VERSION = "0" *) (* WIDTH = "10" *) (* XPM_MODULE = "TRUE" *) 
(* is_du_within_envelope = "true" *) (* keep_hierarchy = "true" *) (* xpm_cdc = "GRAY" *) 
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_xpm_cdc_gray__2
   (src_clk,
    src_in_bin,
    dest_clk,
    dest_out_bin);
  input src_clk;
  input [9:0]src_in_bin;
  input dest_clk;
  output [9:0]dest_out_bin;

  wire [9:0]async_path;
  wire [8:0]binval;
  wire dest_clk;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "GRAY" *) wire [9:0]\dest_graysync_ff[0] ;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "GRAY" *) wire [9:0]\dest_graysync_ff[1] ;
  wire [9:0]dest_out_bin;
  wire [8:0]gray_enc;
  wire src_clk;
  wire [9:0]src_in_bin;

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
  FDRE \dest_graysync_ff_reg[0][8] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[8]),
        .Q(\dest_graysync_ff[0] [8]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[0][9] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[9]),
        .Q(\dest_graysync_ff[0] [9]),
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
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][8] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [8]),
        .Q(\dest_graysync_ff[1] [8]),
        .R(1'b0));
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "GRAY" *) 
  FDRE \dest_graysync_ff_reg[1][9] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [9]),
        .Q(\dest_graysync_ff[1] [9]),
        .R(1'b0));
  LUT5 #(
    .INIT(32'h96696996)) 
    \dest_out_bin_ff[0]_i_1 
       (.I0(\dest_graysync_ff[1] [0]),
        .I1(\dest_graysync_ff[1] [2]),
        .I2(binval[4]),
        .I3(\dest_graysync_ff[1] [3]),
        .I4(\dest_graysync_ff[1] [1]),
        .O(binval[0]));
  LUT4 #(
    .INIT(16'h6996)) 
    \dest_out_bin_ff[1]_i_1 
       (.I0(\dest_graysync_ff[1] [1]),
        .I1(\dest_graysync_ff[1] [3]),
        .I2(binval[4]),
        .I3(\dest_graysync_ff[1] [2]),
        .O(binval[1]));
  LUT3 #(
    .INIT(8'h96)) 
    \dest_out_bin_ff[2]_i_1 
       (.I0(\dest_graysync_ff[1] [2]),
        .I1(binval[4]),
        .I2(\dest_graysync_ff[1] [3]),
        .O(binval[2]));
  LUT2 #(
    .INIT(4'h6)) 
    \dest_out_bin_ff[3]_i_1 
       (.I0(\dest_graysync_ff[1] [3]),
        .I1(binval[4]),
        .O(binval[3]));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \dest_out_bin_ff[4]_i_1 
       (.I0(\dest_graysync_ff[1] [4]),
        .I1(\dest_graysync_ff[1] [6]),
        .I2(\dest_graysync_ff[1] [8]),
        .I3(\dest_graysync_ff[1] [9]),
        .I4(\dest_graysync_ff[1] [7]),
        .I5(\dest_graysync_ff[1] [5]),
        .O(binval[4]));
  LUT5 #(
    .INIT(32'h96696996)) 
    \dest_out_bin_ff[5]_i_1 
       (.I0(\dest_graysync_ff[1] [5]),
        .I1(\dest_graysync_ff[1] [7]),
        .I2(\dest_graysync_ff[1] [9]),
        .I3(\dest_graysync_ff[1] [8]),
        .I4(\dest_graysync_ff[1] [6]),
        .O(binval[5]));
  LUT4 #(
    .INIT(16'h6996)) 
    \dest_out_bin_ff[6]_i_1 
       (.I0(\dest_graysync_ff[1] [6]),
        .I1(\dest_graysync_ff[1] [8]),
        .I2(\dest_graysync_ff[1] [9]),
        .I3(\dest_graysync_ff[1] [7]),
        .O(binval[6]));
  LUT3 #(
    .INIT(8'h96)) 
    \dest_out_bin_ff[7]_i_1 
       (.I0(\dest_graysync_ff[1] [7]),
        .I1(\dest_graysync_ff[1] [9]),
        .I2(\dest_graysync_ff[1] [8]),
        .O(binval[7]));
  LUT2 #(
    .INIT(4'h6)) 
    \dest_out_bin_ff[8]_i_1 
       (.I0(\dest_graysync_ff[1] [8]),
        .I1(\dest_graysync_ff[1] [9]),
        .O(binval[8]));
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
        .D(binval[7]),
        .Q(dest_out_bin[7]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[8] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[8]),
        .Q(dest_out_bin[8]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[9] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[1] [9]),
        .Q(dest_out_bin[9]),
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
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[6]_i_1 
       (.I0(src_in_bin[7]),
        .I1(src_in_bin[6]),
        .O(gray_enc[6]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[7]_i_1 
       (.I0(src_in_bin[8]),
        .I1(src_in_bin[7]),
        .O(gray_enc[7]));
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[8]_i_1 
       (.I0(src_in_bin[9]),
        .I1(src_in_bin[8]),
        .O(gray_enc[8]));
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
        .D(gray_enc[7]),
        .Q(async_path[7]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[8] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[8]),
        .Q(async_path[8]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[9] 
       (.C(src_clk),
        .CE(1'b1),
        .D(src_in_bin[9]),
        .Q(async_path[9]),
        .R(1'b0));
endmodule
`pragma protect begin_protected
`pragma protect version = 1
`pragma protect encrypt_agent = "XILINX"
`pragma protect encrypt_agent_info = "Xilinx Encryption Tool 2020.2"
`pragma protect key_keyowner="Cadence Design Systems.", key_keyname="cds_rsa_key", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=64)
`pragma protect key_block
QGLtnqZzRetDH6gCWT4Js6wuLlZfrNx/VJp3sfR2NF+cxypO5AxN0oDKLJJtmdrtE/ueNDg+Qf7Z
TqBNRojORA==

`pragma protect key_keyowner="Synopsys", key_keyname="SNPS-VCS-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
B6Ger3hRvfjHkaJ+W8639Kl3TzC9TogLuklOXEiMNdc4Im+DjEUzxb3DKlzu0VW3zxZqjJ3+wsW/
LnRmPCESi5Y9eRJaLFXg79EMfoj4X+nTdHAP6yCfltBADKegZ12gpnB/8ey5yn2KA74LUtPC7jna
iyjqSfsWLGnz6UdXzwk=

`pragma protect key_keyowner="Aldec", key_keyname="ALDEC15_001", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
BX+DxgMPRyZbYojCUR9Sk8Lq+3ZigBz4yMFHQkmurfdfDzyTPJCE827eGiPyTenK1QPVhEtf9g06
0BFXq/0COPuU1BWJwdkz1c4dE6/exDwhvEh+hPx3vRY6z8fDEf6aGVIXrHDvrmddehe7yMSIpo+k
aXHR06EEdfHCFY4TggYwhcJVXjkE+ApsVuyfmEfPmYjo8hCWyQyBsUWIOY03q1+MvUjjsmTwgs9g
fh5MY9ToaLfoJxPKdCpsqrBX4LJ+VDGFlAqIcqHTE2jCmPiToZAFXB7fzf1wDjFCBlJyFVDBGi0i
m+CouLSb7X1mvVhdDZgNrZDJMV688Bu3o54vew==

`pragma protect key_keyowner="ATRENTA", key_keyname="ATR-SG-2015-RSA-3", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
DaIU/Ddc8USbZ2mURzujJDWDH1JbHl5tFVOOQ2aVaUPIA71yyE38OXVLEtF8rNmujYH30nEeQ+FV
LVJ16aaHw+iiuaqorTM3K5KLohVlN+WlcEtSXHuPNHjw8ddqtzpaX7pH1zqZH+YmfCL5oaNLqDH4
rkBnUl0/Gm/hzSwKjYhXGQFYQ+gGP99OjXakzrAqZzp/Iq4gt+Z5902/JV9thd/isHQImJ0QyK8M
EKM579iPAfXGes2mbiNYHcvDmSPYmW1zlhOE++N1EKeea7j/msnKeyhlC+hGE4Xfn4TVvqgQexCT
rp/wS/MosY6WH1aKFQlFH2hEppA7KXUaQlvG+w==

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VELOCE-RSA", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=128)
`pragma protect key_block
XmWoAt4X8hrCJ5yTyug4ajJW5UhfkLNibzjihWzZ4Cr9hQSvWZoTc8rjGsLPbz6Le+/9iI5KxecS
eR0wiAO+G2IkwhZgVBeZdKoFnlnTVAyLjk9wMAFXNyJZM6b1NDbfXlPcUsC6JePvPlwwdWknkSsC
r3KvgkWAS+O3xvRmaNw=

`pragma protect key_keyowner="Mentor Graphics Corporation", key_keyname="MGC-VERIF-SIM-RSA-2", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
Hw3Y+rShKrXiUViyNU1/O2qv6TgheLHBnFMj1i9MUGrHYqh9pLfLYUgWR7S2vj4jv4S+Ks0BpP4p
dKEqVAFmTCfQNEUHaVcFPkOHgig6L4mhLY6HUUKJoRgiQepgLi/W3V+ZZPQSQFkB3CU4MsJzhXvR
yLcpDriZy8cnAHD87Zi5DrNGBzj3kigJeM0du6lCQbxtF5aEdoaNP+YTnIFtcqYhoYnswQlYt0sV
HKgFA8VzqzL5WYnpH7+1IKmFkJBHkyqHCa9wPK0qCKnxkuDj70YzPVqQ+cocdKU+/gNdpCOdZlci
F2HTxrgfrXndJru3TiDqu4UavqAe0MNuFp3t0w==

`pragma protect key_keyowner="Real Intent", key_keyname="RI-RSA-KEY-1", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
XPVggoWL6aXz+MpODTOZhEUQDa0vfEnUDaYeEHXm2vGyqKJujN2c/FFAFBeBYdJATLsIsQ+BqoPc
pBbcFYXDBfOtFIW2dH6Y1OoD65KyJ/hAq8coa21kFgq4hFat5vzZ2iIfkCpTUr4vDZO7Xne8cZO9
WsHffoTCt5rS59wWm2b8I5R8Eh2TUbQg3RCyrcnD66cvcEnlXe1CNMQ4/loVJpA4IBinBf820Wjc
vw2fZbGI0jXC+ACSHOviH63Xwmn+aRV5Ppkup7IYoon/ieKapRQeASu3TTY37xSBXiInSdtMTzJ6
+4GfO4eSHVriCk/sWbuTBzfRzoSShrnHjzz5LA==

`pragma protect key_keyowner="Xilinx", key_keyname="xilinxt_2020_08", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
L78XuiswVcgO2gtebzL7SA9BC/jJGAM0v6S9pzmyqL+QYzRneiYeGyDmsW33jEVVSTuNjTXkBLY7
yTOKQruatwe4V0OLi6174saSAmPgerSV1GyLP7KhmusLV/N61avC9TPam+tekhKeE0tds4EnJ3et
4JdLh+SE4Z4pcuqCjB5MFneIYKKWDx7siU6oesAQtoSJOesfMchX63MhOjOHFP/ch+1gHv3T45hg
IGF7V7TrdREVE4f9631tlVJ1o2Dypsmo/76Itz5WCGlTMjAnWXN8IXxKN+PZ3dyt1wjrZm2P/td+
xiGszFnSLrRvw/HferwtSmRx8q0fiHZ88roGTw==

`pragma protect key_keyowner="Metrics Technologies Inc.", key_keyname="DSim", key_method="rsa"
`pragma protect encoding = (enctype="BASE64", line_length=76, bytes=256)
`pragma protect key_block
kDX5kq2QEe25429T6vQqBCFvV1McKTJRYfK99ymVNK2GGvGLXSzgwJHwB2fj9rM0wme3zYYY0vQR
x+9F4L7KLlOVY6qY3LB59uDzyXBI3mMZaS905HXHJkdZHWtQWpfHhl27LqL+8FSluaD6F+KFfYOV
CwIOVuCIp/XjxFXpNBik7YiPt4kHOlDA97IXNLnYUn/g1csGqeNWce4UTne50ggWvLYGbTFGmTjT
N67TpUiGRVRCSv8Tax72GWFIMFZk3Tlp68ZUSQEybZMWX1U9XdMdtxfvNGhf8mi5jQJ2SupSzKu4
T/+53IN9T8aLePAiGBKKG1ZBj4y1ZyYA7XYvjw==

`pragma protect data_method = "AES128-CBC"
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 97440)
`pragma protect data_block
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
S5l3RCBLvsEQ8eOjsFuxyHGR5lYuznOW0CUF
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
