// Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2020.2 (win64) Build 3064766 Wed Nov 18 09:12:45 MST 2020
// Date        : Mon Jul  7 21:21:40 2025
// Host        : PC-20240920GGDE running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               d:/2024Projects/signalling/z7_13p_eth_VivadoProj_gzp/z7_13p_eth.srcs/sources_1/ip/fifo_generator_8_to_32bit/fifo_generator_8_to_32bit_sim_netlist.v
// Design      : fifo_generator_8_to_32bit
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z100ffg900-2
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "fifo_generator_8_to_32bit,fifo_generator_v13_2_5,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "fifo_generator_v13_2_5,Vivado 2020.2" *) 
(* NotValidForBitStream *)
module fifo_generator_8_to_32bit
   (wr_clk,
    rd_clk,
    din,
    wr_en,
    rd_en,
    dout,
    full,
    empty,
    valid,
    rd_data_count,
    wr_data_count);
  (* x_interface_info = "xilinx.com:signal:clock:1.0 write_clk CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME write_clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.000, INSERT_VIP 0" *) input wr_clk;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 read_clk CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME read_clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.000, INSERT_VIP 0" *) input rd_clk;
  (* x_interface_info = "xilinx.com:interface:fifo_write:1.0 FIFO_WRITE WR_DATA" *) input [8:0]din;
  (* x_interface_info = "xilinx.com:interface:fifo_write:1.0 FIFO_WRITE WR_EN" *) input wr_en;
  (* x_interface_info = "xilinx.com:interface:fifo_read:1.0 FIFO_READ RD_EN" *) input rd_en;
  (* x_interface_info = "xilinx.com:interface:fifo_read:1.0 FIFO_READ RD_DATA" *) output [35:0]dout;
  (* x_interface_info = "xilinx.com:interface:fifo_write:1.0 FIFO_WRITE FULL" *) output full;
  (* x_interface_info = "xilinx.com:interface:fifo_read:1.0 FIFO_READ EMPTY" *) output empty;
  output valid;
  output [7:0]rd_data_count;
  output [9:0]wr_data_count;

  wire [8:0]din;
  wire [35:0]dout;
  wire empty;
  wire full;
  wire rd_clk;
  wire [7:0]rd_data_count;
  wire rd_en;
  wire valid;
  wire wr_clk;
  wire [9:0]wr_data_count;
  wire wr_en;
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
  (* C_DATA_COUNT_WIDTH = "10" *) 
  (* C_DEFAULT_VALUE = "BlankString" *) 
  (* C_DIN_WIDTH = "9" *) 
  (* C_DIN_WIDTH_AXIS = "1" *) 
  (* C_DIN_WIDTH_RACH = "32" *) 
  (* C_DIN_WIDTH_RDCH = "64" *) 
  (* C_DIN_WIDTH_WACH = "1" *) 
  (* C_DIN_WIDTH_WDCH = "64" *) 
  (* C_DIN_WIDTH_WRCH = "2" *) 
  (* C_DOUT_RST_VAL = "0" *) 
  (* C_DOUT_WIDTH = "36" *) 
  (* C_ENABLE_RLOCS = "0" *) 
  (* C_ENABLE_RST_SYNC = "1" *) 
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
  (* C_HAS_RD_DATA_COUNT = "1" *) 
  (* C_HAS_RD_RST = "0" *) 
  (* C_HAS_RST = "0" *) 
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
  (* C_PRIM_FIFO_TYPE = "1kx18" *) 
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
  (* C_USE_DOUT_RST = "0" *) 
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
  fifo_generator_8_to_32bit_fifo_generator_v13_2_5 U0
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
        .prog_empty_thresh({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .prog_empty_thresh_assert({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .prog_empty_thresh_negate({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .prog_full(NLW_U0_prog_full_UNCONNECTED),
        .prog_full_thresh({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .prog_full_thresh_assert({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .prog_full_thresh_negate({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .rd_clk(rd_clk),
        .rd_data_count(rd_data_count),
        .rd_en(rd_en),
        .rd_rst(1'b0),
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
        .wr_rst(1'b0),
        .wr_rst_busy(NLW_U0_wr_rst_busy_UNCONNECTED));
endmodule

(* DEST_SYNC_FF = "2" *) (* INIT_SYNC_FF = "0" *) (* ORIG_REF_NAME = "xpm_cdc_gray" *) 
(* REG_OUTPUT = "1" *) (* SIM_ASSERT_CHK = "0" *) (* SIM_LOSSLESS_GRAY_CHK = "0" *) 
(* VERSION = "0" *) (* WIDTH = "10" *) (* XPM_MODULE = "TRUE" *) 
(* is_du_within_envelope = "true" *) (* keep_hierarchy = "true" *) (* xpm_cdc = "GRAY" *) 
module fifo_generator_8_to_32bit_xpm_cdc_gray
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

(* DEST_SYNC_FF = "2" *) (* INIT_SYNC_FF = "0" *) (* ORIG_REF_NAME = "xpm_cdc_gray" *) 
(* REG_OUTPUT = "1" *) (* SIM_ASSERT_CHK = "0" *) (* SIM_LOSSLESS_GRAY_CHK = "0" *) 
(* VERSION = "0" *) (* WIDTH = "8" *) (* XPM_MODULE = "TRUE" *) 
(* is_du_within_envelope = "true" *) (* keep_hierarchy = "true" *) (* xpm_cdc = "GRAY" *) 
module fifo_generator_8_to_32bit_xpm_cdc_gray__parameterized1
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 102736)
`pragma protect data_block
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
FPxDACx/Da5zru19jWO675bGK9ZO8g==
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
