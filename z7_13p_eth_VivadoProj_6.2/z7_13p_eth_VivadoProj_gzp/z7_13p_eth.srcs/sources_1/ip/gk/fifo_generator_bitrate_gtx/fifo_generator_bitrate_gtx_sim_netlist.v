// Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2020.2 (win64) Build 3064766 Wed Nov 18 09:12:45 MST 2020
// Date        : Wed Mar 12 11:17:48 2025
// Host        : PC-20240920GGDE running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/Administrator/Desktop/signalling/z7_13p_eth/z7_13p_eth/z7_13p_eth.srcs/sources_1/ip/gk/fifo_generator_bitrate_gtx/fifo_generator_bitrate_gtx_sim_netlist.v
// Design      : fifo_generator_bitrate_gtx
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z100ffg900-2
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "fifo_generator_bitrate_gtx,fifo_generator_v13_2_5,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "fifo_generator_v13_2_5,Vivado 2020.2" *) 
(* NotValidForBitStream *)
module fifo_generator_bitrate_gtx
   (rst,
    wr_clk,
    rd_clk,
    din,
    wr_en,
    rd_en,
    dout,
    full,
    empty,
    valid,
    wr_rst_busy,
    rd_rst_busy);
  input rst;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 write_clk CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME write_clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.000, INSERT_VIP 0" *) input wr_clk;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 read_clk CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME read_clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.000, INSERT_VIP 0" *) input rd_clk;
  (* x_interface_info = "xilinx.com:interface:fifo_write:1.0 FIFO_WRITE WR_DATA" *) input [31:0]din;
  (* x_interface_info = "xilinx.com:interface:fifo_write:1.0 FIFO_WRITE WR_EN" *) input wr_en;
  (* x_interface_info = "xilinx.com:interface:fifo_read:1.0 FIFO_READ RD_EN" *) input rd_en;
  (* x_interface_info = "xilinx.com:interface:fifo_read:1.0 FIFO_READ RD_DATA" *) output [31:0]dout;
  (* x_interface_info = "xilinx.com:interface:fifo_write:1.0 FIFO_WRITE FULL" *) output full;
  (* x_interface_info = "xilinx.com:interface:fifo_read:1.0 FIFO_READ EMPTY" *) output empty;
  output valid;
  output wr_rst_busy;
  output rd_rst_busy;

  wire [31:0]din;
  wire [31:0]dout;
  wire empty;
  wire full;
  wire rd_clk;
  wire rd_en;
  wire rd_rst_busy;
  wire rst;
  wire valid;
  wire wr_clk;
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
  wire [3:0]NLW_U0_data_count_UNCONNECTED;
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
  wire [3:0]NLW_U0_rd_data_count_UNCONNECTED;
  wire [0:0]NLW_U0_s_axi_bid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_bresp_UNCONNECTED;
  wire [0:0]NLW_U0_s_axi_buser_UNCONNECTED;
  wire [63:0]NLW_U0_s_axi_rdata_UNCONNECTED;
  wire [0:0]NLW_U0_s_axi_rid_UNCONNECTED;
  wire [1:0]NLW_U0_s_axi_rresp_UNCONNECTED;
  wire [0:0]NLW_U0_s_axi_ruser_UNCONNECTED;
  wire [3:0]NLW_U0_wr_data_count_UNCONNECTED;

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
  (* C_DATA_COUNT_WIDTH = "4" *) 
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
  (* C_HAS_RD_DATA_COUNT = "0" *) 
  (* C_HAS_RD_RST = "0" *) 
  (* C_HAS_RST = "1" *) 
  (* C_HAS_SLAVE_CE = "0" *) 
  (* C_HAS_SRST = "0" *) 
  (* C_HAS_UNDERFLOW = "0" *) 
  (* C_HAS_VALID = "1" *) 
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
  (* C_PROG_FULL_THRESH_ASSERT_VAL = "13" *) 
  (* C_PROG_FULL_THRESH_ASSERT_VAL_AXIS = "1023" *) 
  (* C_PROG_FULL_THRESH_ASSERT_VAL_RACH = "1023" *) 
  (* C_PROG_FULL_THRESH_ASSERT_VAL_RDCH = "1023" *) 
  (* C_PROG_FULL_THRESH_ASSERT_VAL_WACH = "1023" *) 
  (* C_PROG_FULL_THRESH_ASSERT_VAL_WDCH = "1023" *) 
  (* C_PROG_FULL_THRESH_ASSERT_VAL_WRCH = "1023" *) 
  (* C_PROG_FULL_THRESH_NEGATE_VAL = "12" *) 
  (* C_PROG_FULL_TYPE = "0" *) 
  (* C_PROG_FULL_TYPE_AXIS = "0" *) 
  (* C_PROG_FULL_TYPE_RACH = "0" *) 
  (* C_PROG_FULL_TYPE_RDCH = "0" *) 
  (* C_PROG_FULL_TYPE_WACH = "0" *) 
  (* C_PROG_FULL_TYPE_WDCH = "0" *) 
  (* C_PROG_FULL_TYPE_WRCH = "0" *) 
  (* C_RACH_TYPE = "0" *) 
  (* C_RDCH_TYPE = "0" *) 
  (* C_RD_DATA_COUNT_WIDTH = "4" *) 
  (* C_RD_DEPTH = "16" *) 
  (* C_RD_FREQ = "1" *) 
  (* C_RD_PNTR_WIDTH = "4" *) 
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
  (* C_WR_DATA_COUNT_WIDTH = "4" *) 
  (* C_WR_DEPTH = "16" *) 
  (* C_WR_DEPTH_AXIS = "1024" *) 
  (* C_WR_DEPTH_RACH = "16" *) 
  (* C_WR_DEPTH_RDCH = "1024" *) 
  (* C_WR_DEPTH_WACH = "16" *) 
  (* C_WR_DEPTH_WDCH = "1024" *) 
  (* C_WR_DEPTH_WRCH = "16" *) 
  (* C_WR_FREQ = "1" *) 
  (* C_WR_PNTR_WIDTH = "4" *) 
  (* C_WR_PNTR_WIDTH_AXIS = "10" *) 
  (* C_WR_PNTR_WIDTH_RACH = "4" *) 
  (* C_WR_PNTR_WIDTH_RDCH = "10" *) 
  (* C_WR_PNTR_WIDTH_WACH = "4" *) 
  (* C_WR_PNTR_WIDTH_WDCH = "10" *) 
  (* C_WR_PNTR_WIDTH_WRCH = "4" *) 
  (* C_WR_RESPONSE_LATENCY = "1" *) 
  (* is_du_within_envelope = "true" *) 
  fifo_generator_bitrate_gtx_fifo_generator_v13_2_5 U0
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
        .data_count(NLW_U0_data_count_UNCONNECTED[3:0]),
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
        .prog_empty_thresh({1'b0,1'b0,1'b0,1'b0}),
        .prog_empty_thresh_assert({1'b0,1'b0,1'b0,1'b0}),
        .prog_empty_thresh_negate({1'b0,1'b0,1'b0,1'b0}),
        .prog_full(NLW_U0_prog_full_UNCONNECTED),
        .prog_full_thresh({1'b0,1'b0,1'b0,1'b0}),
        .prog_full_thresh_assert({1'b0,1'b0,1'b0,1'b0}),
        .prog_full_thresh_negate({1'b0,1'b0,1'b0,1'b0}),
        .rd_clk(rd_clk),
        .rd_data_count(NLW_U0_rd_data_count_UNCONNECTED[3:0]),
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
        .valid(valid),
        .wr_ack(NLW_U0_wr_ack_UNCONNECTED),
        .wr_clk(wr_clk),
        .wr_data_count(NLW_U0_wr_data_count_UNCONNECTED[3:0]),
        .wr_en(wr_en),
        .wr_rst(1'b0),
        .wr_rst_busy(wr_rst_busy));
endmodule

(* DEST_SYNC_FF = "2" *) (* INIT_SYNC_FF = "0" *) (* ORIG_REF_NAME = "xpm_cdc_gray" *) 
(* REG_OUTPUT = "1" *) (* SIM_ASSERT_CHK = "0" *) (* SIM_LOSSLESS_GRAY_CHK = "0" *) 
(* VERSION = "0" *) (* WIDTH = "4" *) (* XPM_MODULE = "TRUE" *) 
(* is_du_within_envelope = "true" *) (* keep_hierarchy = "true" *) (* xpm_cdc = "GRAY" *) 
module fifo_generator_bitrate_gtx_xpm_cdc_gray
   (src_clk,
    src_in_bin,
    dest_clk,
    dest_out_bin);
  input src_clk;
  input [3:0]src_in_bin;
  input dest_clk;
  output [3:0]dest_out_bin;

  wire [3:0]async_path;
  wire [2:0]binval;
  wire dest_clk;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "GRAY" *) wire [3:0]\dest_graysync_ff[0] ;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "GRAY" *) wire [3:0]\dest_graysync_ff[1] ;
  wire [3:0]dest_out_bin;
  wire [2:0]gray_enc;
  wire src_clk;
  wire [3:0]src_in_bin;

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
  LUT4 #(
    .INIT(16'h6996)) 
    \dest_out_bin_ff[0]_i_1 
       (.I0(\dest_graysync_ff[1] [0]),
        .I1(\dest_graysync_ff[1] [2]),
        .I2(\dest_graysync_ff[1] [3]),
        .I3(\dest_graysync_ff[1] [1]),
        .O(binval[0]));
  LUT3 #(
    .INIT(8'h96)) 
    \dest_out_bin_ff[1]_i_1 
       (.I0(\dest_graysync_ff[1] [1]),
        .I1(\dest_graysync_ff[1] [3]),
        .I2(\dest_graysync_ff[1] [2]),
        .O(binval[1]));
  LUT2 #(
    .INIT(4'h6)) 
    \dest_out_bin_ff[2]_i_1 
       (.I0(\dest_graysync_ff[1] [2]),
        .I1(\dest_graysync_ff[1] [3]),
        .O(binval[2]));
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
        .D(\dest_graysync_ff[1] [3]),
        .Q(dest_out_bin[3]),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[0]_i_1 
       (.I0(src_in_bin[1]),
        .I1(src_in_bin[0]),
        .O(gray_enc[0]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[1]_i_1 
       (.I0(src_in_bin[2]),
        .I1(src_in_bin[1]),
        .O(gray_enc[1]));
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[2]_i_1 
       (.I0(src_in_bin[3]),
        .I1(src_in_bin[2]),
        .O(gray_enc[2]));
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
        .D(src_in_bin[3]),
        .Q(async_path[3]),
        .R(1'b0));
endmodule

(* DEST_SYNC_FF = "2" *) (* INIT_SYNC_FF = "0" *) (* ORIG_REF_NAME = "xpm_cdc_gray" *) 
(* REG_OUTPUT = "1" *) (* SIM_ASSERT_CHK = "0" *) (* SIM_LOSSLESS_GRAY_CHK = "0" *) 
(* VERSION = "0" *) (* WIDTH = "4" *) (* XPM_MODULE = "TRUE" *) 
(* is_du_within_envelope = "true" *) (* keep_hierarchy = "true" *) (* xpm_cdc = "GRAY" *) 
module fifo_generator_bitrate_gtx_xpm_cdc_gray__2
   (src_clk,
    src_in_bin,
    dest_clk,
    dest_out_bin);
  input src_clk;
  input [3:0]src_in_bin;
  input dest_clk;
  output [3:0]dest_out_bin;

  wire [3:0]async_path;
  wire [2:0]binval;
  wire dest_clk;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "GRAY" *) wire [3:0]\dest_graysync_ff[0] ;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "GRAY" *) wire [3:0]\dest_graysync_ff[1] ;
  wire [3:0]dest_out_bin;
  wire [2:0]gray_enc;
  wire src_clk;
  wire [3:0]src_in_bin;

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
  LUT4 #(
    .INIT(16'h6996)) 
    \dest_out_bin_ff[0]_i_1 
       (.I0(\dest_graysync_ff[1] [0]),
        .I1(\dest_graysync_ff[1] [2]),
        .I2(\dest_graysync_ff[1] [3]),
        .I3(\dest_graysync_ff[1] [1]),
        .O(binval[0]));
  LUT3 #(
    .INIT(8'h96)) 
    \dest_out_bin_ff[1]_i_1 
       (.I0(\dest_graysync_ff[1] [1]),
        .I1(\dest_graysync_ff[1] [3]),
        .I2(\dest_graysync_ff[1] [2]),
        .O(binval[1]));
  LUT2 #(
    .INIT(4'h6)) 
    \dest_out_bin_ff[2]_i_1 
       (.I0(\dest_graysync_ff[1] [2]),
        .I1(\dest_graysync_ff[1] [3]),
        .O(binval[2]));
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
        .D(\dest_graysync_ff[1] [3]),
        .Q(dest_out_bin[3]),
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
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[2]_i_1 
       (.I0(src_in_bin[3]),
        .I1(src_in_bin[2]),
        .O(gray_enc[2]));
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
        .D(src_in_bin[3]),
        .Q(async_path[3]),
        .R(1'b0));
endmodule

(* DEST_SYNC_FF = "5" *) (* INIT_SYNC_FF = "0" *) (* ORIG_REF_NAME = "xpm_cdc_single" *) 
(* SIM_ASSERT_CHK = "0" *) (* SRC_INPUT_REG = "0" *) (* VERSION = "0" *) 
(* XPM_MODULE = "TRUE" *) (* is_du_within_envelope = "true" *) (* keep_hierarchy = "true" *) 
(* xpm_cdc = "SINGLE" *) 
module fifo_generator_bitrate_gtx_xpm_cdc_single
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
module fifo_generator_bitrate_gtx_xpm_cdc_single__2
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
module fifo_generator_bitrate_gtx_xpm_cdc_sync_rst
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
module fifo_generator_bitrate_gtx_xpm_cdc_sync_rst__2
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 94560)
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
