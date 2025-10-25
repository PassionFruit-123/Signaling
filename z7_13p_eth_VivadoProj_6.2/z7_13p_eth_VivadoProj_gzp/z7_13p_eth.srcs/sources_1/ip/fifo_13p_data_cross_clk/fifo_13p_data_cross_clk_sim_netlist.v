// Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2020.2 (win64) Build 3064766 Wed Nov 18 09:12:45 MST 2020
// Date        : Thu Apr 17 17:33:20 2025
// Host        : PC-20240920GGDE running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               d:/2024Projects/signalling/z7_13p_eth_VivadoProj_5.4/z7_13p_eth.srcs/sources_1/ip/fifo_13p_data_cross_clk/fifo_13p_data_cross_clk_sim_netlist.v
// Design      : fifo_13p_data_cross_clk
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z100ffg900-2
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "fifo_13p_data_cross_clk,fifo_generator_v13_2_5,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "fifo_generator_v13_2_5,Vivado 2020.2" *) 
(* NotValidForBitStream *)
module fifo_13p_data_cross_clk
   (wr_clk,
    wr_rst,
    rd_clk,
    rd_rst,
    din,
    wr_en,
    rd_en,
    dout,
    full,
    empty,
    valid,
    wr_data_count);
  (* x_interface_info = "xilinx.com:signal:clock:1.0 write_clk CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME write_clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.000, INSERT_VIP 0" *) input wr_clk;
  input wr_rst;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 read_clk CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME read_clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.000, INSERT_VIP 0" *) input rd_clk;
  input rd_rst;
  (* x_interface_info = "xilinx.com:interface:fifo_write:1.0 FIFO_WRITE WR_DATA" *) input [7:0]din;
  (* x_interface_info = "xilinx.com:interface:fifo_write:1.0 FIFO_WRITE WR_EN" *) input wr_en;
  (* x_interface_info = "xilinx.com:interface:fifo_read:1.0 FIFO_READ RD_EN" *) input rd_en;
  (* x_interface_info = "xilinx.com:interface:fifo_read:1.0 FIFO_READ RD_DATA" *) output [7:0]dout;
  (* x_interface_info = "xilinx.com:interface:fifo_write:1.0 FIFO_WRITE FULL" *) output full;
  (* x_interface_info = "xilinx.com:interface:fifo_read:1.0 FIFO_READ EMPTY" *) output empty;
  output valid;
  output [10:0]wr_data_count;

  wire [7:0]din;
  wire [7:0]dout;
  wire empty;
  wire full;
  wire rd_clk;
  wire rd_en;
  wire rd_rst;
  wire valid;
  wire wr_clk;
  wire [10:0]wr_data_count;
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
  wire [10:0]NLW_U0_data_count_UNCONNECTED;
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
  wire [10:0]NLW_U0_rd_data_count_UNCONNECTED;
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
  (* C_DATA_COUNT_WIDTH = "11" *) 
  (* C_DEFAULT_VALUE = "BlankString" *) 
  (* C_DIN_WIDTH = "8" *) 
  (* C_DIN_WIDTH_AXIS = "1" *) 
  (* C_DIN_WIDTH_RACH = "32" *) 
  (* C_DIN_WIDTH_RDCH = "64" *) 
  (* C_DIN_WIDTH_WACH = "1" *) 
  (* C_DIN_WIDTH_WDCH = "64" *) 
  (* C_DIN_WIDTH_WRCH = "2" *) 
  (* C_DOUT_RST_VAL = "0" *) 
  (* C_DOUT_WIDTH = "8" *) 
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
  (* C_HAS_RD_DATA_COUNT = "0" *) 
  (* C_HAS_RD_RST = "0" *) 
  (* C_HAS_RST = "1" *) 
  (* C_HAS_SLAVE_CE = "0" *) 
  (* C_HAS_SRST = "0" *) 
  (* C_HAS_UNDERFLOW = "0" *) 
  (* C_HAS_VALID = "1" *) 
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
  (* C_PRIM_FIFO_TYPE = "2kx9" *) 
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
  (* C_PROG_FULL_THRESH_ASSERT_VAL = "2045" *) 
  (* C_PROG_FULL_THRESH_ASSERT_VAL_AXIS = "1023" *) 
  (* C_PROG_FULL_THRESH_ASSERT_VAL_RACH = "1023" *) 
  (* C_PROG_FULL_THRESH_ASSERT_VAL_RDCH = "1023" *) 
  (* C_PROG_FULL_THRESH_ASSERT_VAL_WACH = "1023" *) 
  (* C_PROG_FULL_THRESH_ASSERT_VAL_WDCH = "1023" *) 
  (* C_PROG_FULL_THRESH_ASSERT_VAL_WRCH = "1023" *) 
  (* C_PROG_FULL_THRESH_NEGATE_VAL = "2044" *) 
  (* C_PROG_FULL_TYPE = "0" *) 
  (* C_PROG_FULL_TYPE_AXIS = "0" *) 
  (* C_PROG_FULL_TYPE_RACH = "0" *) 
  (* C_PROG_FULL_TYPE_RDCH = "0" *) 
  (* C_PROG_FULL_TYPE_WACH = "0" *) 
  (* C_PROG_FULL_TYPE_WDCH = "0" *) 
  (* C_PROG_FULL_TYPE_WRCH = "0" *) 
  (* C_RACH_TYPE = "0" *) 
  (* C_RDCH_TYPE = "0" *) 
  (* C_RD_DATA_COUNT_WIDTH = "11" *) 
  (* C_RD_DEPTH = "2048" *) 
  (* C_RD_FREQ = "1" *) 
  (* C_RD_PNTR_WIDTH = "11" *) 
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
  (* C_WR_DATA_COUNT_WIDTH = "11" *) 
  (* C_WR_DEPTH = "2048" *) 
  (* C_WR_DEPTH_AXIS = "1024" *) 
  (* C_WR_DEPTH_RACH = "16" *) 
  (* C_WR_DEPTH_RDCH = "1024" *) 
  (* C_WR_DEPTH_WACH = "16" *) 
  (* C_WR_DEPTH_WDCH = "1024" *) 
  (* C_WR_DEPTH_WRCH = "16" *) 
  (* C_WR_FREQ = "1" *) 
  (* C_WR_PNTR_WIDTH = "11" *) 
  (* C_WR_PNTR_WIDTH_AXIS = "10" *) 
  (* C_WR_PNTR_WIDTH_RACH = "4" *) 
  (* C_WR_PNTR_WIDTH_RDCH = "10" *) 
  (* C_WR_PNTR_WIDTH_WACH = "4" *) 
  (* C_WR_PNTR_WIDTH_WDCH = "10" *) 
  (* C_WR_PNTR_WIDTH_WRCH = "4" *) 
  (* C_WR_RESPONSE_LATENCY = "1" *) 
  (* is_du_within_envelope = "true" *) 
  fifo_13p_data_cross_clk_fifo_generator_v13_2_5 U0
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
        .data_count(NLW_U0_data_count_UNCONNECTED[10:0]),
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
        .prog_empty_thresh({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .prog_empty_thresh_assert({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .prog_empty_thresh_negate({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .prog_full(NLW_U0_prog_full_UNCONNECTED),
        .prog_full_thresh({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .prog_full_thresh_assert({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .prog_full_thresh_negate({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .rd_clk(rd_clk),
        .rd_data_count(NLW_U0_rd_data_count_UNCONNECTED[10:0]),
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
        .valid(valid),
        .wr_ack(NLW_U0_wr_ack_UNCONNECTED),
        .wr_clk(wr_clk),
        .wr_data_count(wr_data_count),
        .wr_en(wr_en),
        .wr_rst(wr_rst),
        .wr_rst_busy(NLW_U0_wr_rst_busy_UNCONNECTED));
endmodule

(* DEST_SYNC_FF = "2" *) (* INIT_SYNC_FF = "0" *) (* ORIG_REF_NAME = "xpm_cdc_gray" *) 
(* REG_OUTPUT = "1" *) (* SIM_ASSERT_CHK = "0" *) (* SIM_LOSSLESS_GRAY_CHK = "0" *) 
(* VERSION = "0" *) (* WIDTH = "11" *) (* XPM_MODULE = "TRUE" *) 
(* is_du_within_envelope = "true" *) (* keep_hierarchy = "true" *) (* xpm_cdc = "GRAY" *) 
module fifo_13p_data_cross_clk_xpm_cdc_gray
   (src_clk,
    src_in_bin,
    dest_clk,
    dest_out_bin);
  input src_clk;
  input [10:0]src_in_bin;
  input dest_clk;
  output [10:0]dest_out_bin;

  wire [10:0]async_path;
  wire [9:0]binval;
  wire dest_clk;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "GRAY" *) wire [10:0]\dest_graysync_ff[0] ;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "GRAY" *) wire [10:0]\dest_graysync_ff[1] ;
  wire [10:0]dest_out_bin;
  wire [9:0]gray_enc;
  wire src_clk;
  wire [10:0]src_in_bin;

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
  FDRE \dest_graysync_ff_reg[0][10] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[10]),
        .Q(\dest_graysync_ff[0] [10]),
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
  FDRE \dest_graysync_ff_reg[1][10] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [10]),
        .Q(\dest_graysync_ff[1] [10]),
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
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \dest_out_bin_ff[0]_i_1 
       (.I0(\dest_graysync_ff[1] [0]),
        .I1(\dest_graysync_ff[1] [2]),
        .I2(\dest_graysync_ff[1] [4]),
        .I3(binval[5]),
        .I4(\dest_graysync_ff[1] [3]),
        .I5(\dest_graysync_ff[1] [1]),
        .O(binval[0]));
  LUT5 #(
    .INIT(32'h96696996)) 
    \dest_out_bin_ff[1]_i_1 
       (.I0(\dest_graysync_ff[1] [1]),
        .I1(\dest_graysync_ff[1] [3]),
        .I2(binval[5]),
        .I3(\dest_graysync_ff[1] [4]),
        .I4(\dest_graysync_ff[1] [2]),
        .O(binval[1]));
  LUT4 #(
    .INIT(16'h6996)) 
    \dest_out_bin_ff[2]_i_1 
       (.I0(\dest_graysync_ff[1] [2]),
        .I1(\dest_graysync_ff[1] [4]),
        .I2(binval[5]),
        .I3(\dest_graysync_ff[1] [3]),
        .O(binval[2]));
  LUT3 #(
    .INIT(8'h96)) 
    \dest_out_bin_ff[3]_i_1 
       (.I0(\dest_graysync_ff[1] [3]),
        .I1(binval[5]),
        .I2(\dest_graysync_ff[1] [4]),
        .O(binval[3]));
  LUT2 #(
    .INIT(4'h6)) 
    \dest_out_bin_ff[4]_i_1 
       (.I0(\dest_graysync_ff[1] [4]),
        .I1(binval[5]),
        .O(binval[4]));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \dest_out_bin_ff[5]_i_1 
       (.I0(\dest_graysync_ff[1] [5]),
        .I1(\dest_graysync_ff[1] [7]),
        .I2(\dest_graysync_ff[1] [9]),
        .I3(\dest_graysync_ff[1] [10]),
        .I4(\dest_graysync_ff[1] [8]),
        .I5(\dest_graysync_ff[1] [6]),
        .O(binval[5]));
  LUT5 #(
    .INIT(32'h96696996)) 
    \dest_out_bin_ff[6]_i_1 
       (.I0(\dest_graysync_ff[1] [6]),
        .I1(\dest_graysync_ff[1] [8]),
        .I2(\dest_graysync_ff[1] [10]),
        .I3(\dest_graysync_ff[1] [9]),
        .I4(\dest_graysync_ff[1] [7]),
        .O(binval[6]));
  LUT4 #(
    .INIT(16'h6996)) 
    \dest_out_bin_ff[7]_i_1 
       (.I0(\dest_graysync_ff[1] [7]),
        .I1(\dest_graysync_ff[1] [9]),
        .I2(\dest_graysync_ff[1] [10]),
        .I3(\dest_graysync_ff[1] [8]),
        .O(binval[7]));
  LUT3 #(
    .INIT(8'h96)) 
    \dest_out_bin_ff[8]_i_1 
       (.I0(\dest_graysync_ff[1] [8]),
        .I1(\dest_graysync_ff[1] [10]),
        .I2(\dest_graysync_ff[1] [9]),
        .O(binval[8]));
  LUT2 #(
    .INIT(4'h6)) 
    \dest_out_bin_ff[9]_i_1 
       (.I0(\dest_graysync_ff[1] [9]),
        .I1(\dest_graysync_ff[1] [10]),
        .O(binval[9]));
  FDRE \dest_out_bin_ff_reg[0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[0]),
        .Q(dest_out_bin[0]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[10] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[1] [10]),
        .Q(dest_out_bin[10]),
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
        .D(binval[9]),
        .Q(dest_out_bin[9]),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[0]_i_1 
       (.I0(src_in_bin[1]),
        .I1(src_in_bin[0]),
        .O(gray_enc[0]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[1]_i_1 
       (.I0(src_in_bin[2]),
        .I1(src_in_bin[1]),
        .O(gray_enc[1]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[2]_i_1 
       (.I0(src_in_bin[3]),
        .I1(src_in_bin[2]),
        .O(gray_enc[2]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[3]_i_1 
       (.I0(src_in_bin[4]),
        .I1(src_in_bin[3]),
        .O(gray_enc[3]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[4]_i_1 
       (.I0(src_in_bin[5]),
        .I1(src_in_bin[4]),
        .O(gray_enc[4]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[5]_i_1 
       (.I0(src_in_bin[6]),
        .I1(src_in_bin[5]),
        .O(gray_enc[5]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[6]_i_1 
       (.I0(src_in_bin[7]),
        .I1(src_in_bin[6]),
        .O(gray_enc[6]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[7]_i_1 
       (.I0(src_in_bin[8]),
        .I1(src_in_bin[7]),
        .O(gray_enc[7]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[8]_i_1 
       (.I0(src_in_bin[9]),
        .I1(src_in_bin[8]),
        .O(gray_enc[8]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[9]_i_1 
       (.I0(src_in_bin[10]),
        .I1(src_in_bin[9]),
        .O(gray_enc[9]));
  FDRE \src_gray_ff_reg[0] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[0]),
        .Q(async_path[0]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[10] 
       (.C(src_clk),
        .CE(1'b1),
        .D(src_in_bin[10]),
        .Q(async_path[10]),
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
        .D(gray_enc[9]),
        .Q(async_path[9]),
        .R(1'b0));
endmodule

(* DEST_SYNC_FF = "2" *) (* INIT_SYNC_FF = "0" *) (* ORIG_REF_NAME = "xpm_cdc_gray" *) 
(* REG_OUTPUT = "1" *) (* SIM_ASSERT_CHK = "0" *) (* SIM_LOSSLESS_GRAY_CHK = "0" *) 
(* VERSION = "0" *) (* WIDTH = "11" *) (* XPM_MODULE = "TRUE" *) 
(* is_du_within_envelope = "true" *) (* keep_hierarchy = "true" *) (* xpm_cdc = "GRAY" *) 
module fifo_13p_data_cross_clk_xpm_cdc_gray__2
   (src_clk,
    src_in_bin,
    dest_clk,
    dest_out_bin);
  input src_clk;
  input [10:0]src_in_bin;
  input dest_clk;
  output [10:0]dest_out_bin;

  wire [10:0]async_path;
  wire [9:0]binval;
  wire dest_clk;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "GRAY" *) wire [10:0]\dest_graysync_ff[0] ;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "GRAY" *) wire [10:0]\dest_graysync_ff[1] ;
  wire [10:0]dest_out_bin;
  wire [9:0]gray_enc;
  wire src_clk;
  wire [10:0]src_in_bin;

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
  FDRE \dest_graysync_ff_reg[0][10] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[10]),
        .Q(\dest_graysync_ff[0] [10]),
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
  FDRE \dest_graysync_ff_reg[1][10] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [10]),
        .Q(\dest_graysync_ff[1] [10]),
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
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \dest_out_bin_ff[0]_i_1 
       (.I0(\dest_graysync_ff[1] [0]),
        .I1(\dest_graysync_ff[1] [2]),
        .I2(\dest_graysync_ff[1] [4]),
        .I3(binval[5]),
        .I4(\dest_graysync_ff[1] [3]),
        .I5(\dest_graysync_ff[1] [1]),
        .O(binval[0]));
  LUT5 #(
    .INIT(32'h96696996)) 
    \dest_out_bin_ff[1]_i_1 
       (.I0(\dest_graysync_ff[1] [1]),
        .I1(\dest_graysync_ff[1] [3]),
        .I2(binval[5]),
        .I3(\dest_graysync_ff[1] [4]),
        .I4(\dest_graysync_ff[1] [2]),
        .O(binval[1]));
  LUT4 #(
    .INIT(16'h6996)) 
    \dest_out_bin_ff[2]_i_1 
       (.I0(\dest_graysync_ff[1] [2]),
        .I1(\dest_graysync_ff[1] [4]),
        .I2(binval[5]),
        .I3(\dest_graysync_ff[1] [3]),
        .O(binval[2]));
  LUT3 #(
    .INIT(8'h96)) 
    \dest_out_bin_ff[3]_i_1 
       (.I0(\dest_graysync_ff[1] [3]),
        .I1(binval[5]),
        .I2(\dest_graysync_ff[1] [4]),
        .O(binval[3]));
  LUT2 #(
    .INIT(4'h6)) 
    \dest_out_bin_ff[4]_i_1 
       (.I0(\dest_graysync_ff[1] [4]),
        .I1(binval[5]),
        .O(binval[4]));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \dest_out_bin_ff[5]_i_1 
       (.I0(\dest_graysync_ff[1] [5]),
        .I1(\dest_graysync_ff[1] [7]),
        .I2(\dest_graysync_ff[1] [9]),
        .I3(\dest_graysync_ff[1] [10]),
        .I4(\dest_graysync_ff[1] [8]),
        .I5(\dest_graysync_ff[1] [6]),
        .O(binval[5]));
  LUT5 #(
    .INIT(32'h96696996)) 
    \dest_out_bin_ff[6]_i_1 
       (.I0(\dest_graysync_ff[1] [6]),
        .I1(\dest_graysync_ff[1] [8]),
        .I2(\dest_graysync_ff[1] [10]),
        .I3(\dest_graysync_ff[1] [9]),
        .I4(\dest_graysync_ff[1] [7]),
        .O(binval[6]));
  LUT4 #(
    .INIT(16'h6996)) 
    \dest_out_bin_ff[7]_i_1 
       (.I0(\dest_graysync_ff[1] [7]),
        .I1(\dest_graysync_ff[1] [9]),
        .I2(\dest_graysync_ff[1] [10]),
        .I3(\dest_graysync_ff[1] [8]),
        .O(binval[7]));
  LUT3 #(
    .INIT(8'h96)) 
    \dest_out_bin_ff[8]_i_1 
       (.I0(\dest_graysync_ff[1] [8]),
        .I1(\dest_graysync_ff[1] [10]),
        .I2(\dest_graysync_ff[1] [9]),
        .O(binval[8]));
  LUT2 #(
    .INIT(4'h6)) 
    \dest_out_bin_ff[9]_i_1 
       (.I0(\dest_graysync_ff[1] [9]),
        .I1(\dest_graysync_ff[1] [10]),
        .O(binval[9]));
  FDRE \dest_out_bin_ff_reg[0] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(binval[0]),
        .Q(dest_out_bin[0]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[10] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[1] [10]),
        .Q(dest_out_bin[10]),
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
        .D(binval[9]),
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
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[8]_i_1 
       (.I0(src_in_bin[9]),
        .I1(src_in_bin[8]),
        .O(gray_enc[8]));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[9]_i_1 
       (.I0(src_in_bin[10]),
        .I1(src_in_bin[9]),
        .O(gray_enc[9]));
  FDRE \src_gray_ff_reg[0] 
       (.C(src_clk),
        .CE(1'b1),
        .D(gray_enc[0]),
        .Q(async_path[0]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[10] 
       (.C(src_clk),
        .CE(1'b1),
        .D(src_in_bin[10]),
        .Q(async_path[10]),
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
        .D(gray_enc[9]),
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 107104)
`pragma protect data_block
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
3w==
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
