// Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2020.2 (win64) Build 3064766 Wed Nov 18 09:12:45 MST 2020
// Date        : Wed Mar 12 11:45:43 2025
// Host        : PC-20240920GGDE running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/Administrator/Desktop/signalling/z7_13p_eth/z7_13p_eth/z7_13p_eth.srcs/sources_1/ip/fifo_generator_0/fifo_generator_0_sim_netlist.v
// Design      : fifo_generator_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z100ffg900-2
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "fifo_generator_0,fifo_generator_v13_2_5,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "fifo_generator_v13_2_5,Vivado 2020.2" *) 
(* NotValidForBitStream *)
module fifo_generator_0
   (rst,
    wr_clk,
    rd_clk,
    din,
    wr_en,
    rd_en,
    dout,
    full,
    empty,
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
  fifo_generator_0_fifo_generator_v13_2_5 U0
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
        .wr_data_count(NLW_U0_wr_data_count_UNCONNECTED[9:0]),
        .wr_en(wr_en),
        .wr_rst(1'b0),
        .wr_rst_busy(wr_rst_busy));
endmodule

(* DEST_SYNC_FF = "2" *) (* INIT_SYNC_FF = "0" *) (* ORIG_REF_NAME = "xpm_cdc_gray" *) 
(* REG_OUTPUT = "1" *) (* SIM_ASSERT_CHK = "0" *) (* SIM_LOSSLESS_GRAY_CHK = "0" *) 
(* VERSION = "0" *) (* WIDTH = "10" *) (* XPM_MODULE = "TRUE" *) 
(* is_du_within_envelope = "true" *) (* keep_hierarchy = "true" *) (* xpm_cdc = "GRAY" *) 
module fifo_generator_0_xpm_cdc_gray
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
module fifo_generator_0_xpm_cdc_gray__2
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

(* DEST_SYNC_FF = "5" *) (* INIT_SYNC_FF = "0" *) (* ORIG_REF_NAME = "xpm_cdc_single" *) 
(* SIM_ASSERT_CHK = "0" *) (* SRC_INPUT_REG = "0" *) (* VERSION = "0" *) 
(* XPM_MODULE = "TRUE" *) (* is_du_within_envelope = "true" *) (* keep_hierarchy = "true" *) 
(* xpm_cdc = "SINGLE" *) 
module fifo_generator_0_xpm_cdc_single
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
module fifo_generator_0_xpm_cdc_single__2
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
module fifo_generator_0_xpm_cdc_sync_rst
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
module fifo_generator_0_xpm_cdc_sync_rst__2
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

(* DEF_VAL = "1'b0" *) (* DEST_SYNC_FF = "3" *) (* INIT = "0" *) 
(* INIT_SYNC_FF = "0" *) (* ORIG_REF_NAME = "xpm_cdc_sync_rst" *) (* SIM_ASSERT_CHK = "0" *) 
(* VERSION = "0" *) (* XPM_MODULE = "TRUE" *) (* is_du_within_envelope = "true" *) 
(* keep_hierarchy = "true" *) (* xpm_cdc = "SYNC_RST" *) 
module fifo_generator_0_xpm_cdc_sync_rst__parameterized2
   (src_rst,
    dest_clk,
    dest_rst);
  input src_rst;
  input dest_clk;
  output dest_rst;

  wire dest_clk;
  wire src_rst;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "SYNC_RST" *) wire [2:0]syncstages_ff;

  assign dest_rst = syncstages_ff[2];
  (* ASYNC_REG *) 
  (* KEEP = "true" *) 
  (* XPM_CDC = "SYNC_RST" *) 
  FDRE #(
    .INIT(1'b0)) 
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
    .INIT(1'b0)) 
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
    .INIT(1'b0)) 
    \syncstages_ff_reg[2] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(syncstages_ff[1]),
        .Q(syncstages_ff[2]),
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 115184)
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
