// Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2020.2 (win64) Build 3064766 Wed Nov 18 09:12:45 MST 2020
// Date        : Tue Jul  8 20:11:07 2025
// Host        : PC-20240920GGDE running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               d:/2024Projects/signalling/z7_13p_eth_VivadoProj_gzp/z7_13p_eth.srcs/sources_1/ip/gk/fifo_generator_32_2_8bit/fifo_generator_32_2_8bit_sim_netlist.v
// Design      : fifo_generator_32_2_8bit
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z100ffg900-2
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "fifo_generator_32_2_8bit,fifo_generator_v13_2_5,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "fifo_generator_v13_2_5,Vivado 2020.2" *) 
(* NotValidForBitStream *)
module fifo_generator_32_2_8bit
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
  (* x_interface_info = "xilinx.com:interface:fifo_write:1.0 FIFO_WRITE WR_DATA" *) input [35:0]din;
  (* x_interface_info = "xilinx.com:interface:fifo_write:1.0 FIFO_WRITE WR_EN" *) input wr_en;
  (* x_interface_info = "xilinx.com:interface:fifo_read:1.0 FIFO_READ RD_EN" *) input rd_en;
  (* x_interface_info = "xilinx.com:interface:fifo_read:1.0 FIFO_READ RD_DATA" *) output [8:0]dout;
  (* x_interface_info = "xilinx.com:interface:fifo_write:1.0 FIFO_WRITE FULL" *) output full;
  (* x_interface_info = "xilinx.com:interface:fifo_read:1.0 FIFO_READ EMPTY" *) output empty;
  output valid;
  output [11:0]rd_data_count;
  output [9:0]wr_data_count;

  wire [35:0]din;
  wire [8:0]dout;
  wire empty;
  wire full;
  wire rd_clk;
  wire [11:0]rd_data_count;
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
  (* C_DIN_WIDTH = "36" *) 
  (* C_DIN_WIDTH_AXIS = "1" *) 
  (* C_DIN_WIDTH_RACH = "32" *) 
  (* C_DIN_WIDTH_RDCH = "64" *) 
  (* C_DIN_WIDTH_WACH = "1" *) 
  (* C_DIN_WIDTH_WDCH = "64" *) 
  (* C_DIN_WIDTH_WRCH = "2" *) 
  (* C_DOUT_RST_VAL = "0" *) 
  (* C_DOUT_WIDTH = "9" *) 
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
  (* C_RD_DATA_COUNT_WIDTH = "12" *) 
  (* C_RD_DEPTH = "4096" *) 
  (* C_RD_FREQ = "1" *) 
  (* C_RD_PNTR_WIDTH = "12" *) 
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
  fifo_generator_32_2_8bit_fifo_generator_v13_2_5 U0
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
        .prog_empty_thresh({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .prog_empty_thresh_assert({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .prog_empty_thresh_negate({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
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
module fifo_generator_32_2_8bit_xpm_cdc_gray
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
(* VERSION = "0" *) (* WIDTH = "12" *) (* XPM_MODULE = "TRUE" *) 
(* is_du_within_envelope = "true" *) (* keep_hierarchy = "true" *) (* xpm_cdc = "GRAY" *) 
module fifo_generator_32_2_8bit_xpm_cdc_gray__parameterized1
   (src_clk,
    src_in_bin,
    dest_clk,
    dest_out_bin);
  input src_clk;
  input [11:0]src_in_bin;
  input dest_clk;
  output [11:0]dest_out_bin;

  wire [11:0]async_path;
  wire [10:0]binval;
  wire dest_clk;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "GRAY" *) wire [11:0]\dest_graysync_ff[0] ;
  (* RTL_KEEP = "true" *) (* async_reg = "true" *) (* xpm_cdc = "GRAY" *) wire [11:0]\dest_graysync_ff[1] ;
  wire [11:0]dest_out_bin;
  wire [10:0]gray_enc;
  wire src_clk;
  wire [11:0]src_in_bin;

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
  FDRE \dest_graysync_ff_reg[0][11] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(async_path[11]),
        .Q(\dest_graysync_ff[0] [11]),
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
  FDRE \dest_graysync_ff_reg[1][11] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[0] [11]),
        .Q(\dest_graysync_ff[1] [11]),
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
  LUT2 #(
    .INIT(4'h6)) 
    \dest_out_bin_ff[0]_i_1 
       (.I0(\dest_graysync_ff[1] [0]),
        .I1(binval[1]),
        .O(binval[0]));
  LUT2 #(
    .INIT(4'h6)) 
    \dest_out_bin_ff[10]_i_1 
       (.I0(\dest_graysync_ff[1] [10]),
        .I1(\dest_graysync_ff[1] [11]),
        .O(binval[10]));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \dest_out_bin_ff[1]_i_1 
       (.I0(\dest_graysync_ff[1] [1]),
        .I1(\dest_graysync_ff[1] [3]),
        .I2(\dest_graysync_ff[1] [5]),
        .I3(binval[6]),
        .I4(\dest_graysync_ff[1] [4]),
        .I5(\dest_graysync_ff[1] [2]),
        .O(binval[1]));
  LUT5 #(
    .INIT(32'h96696996)) 
    \dest_out_bin_ff[2]_i_1 
       (.I0(\dest_graysync_ff[1] [2]),
        .I1(\dest_graysync_ff[1] [4]),
        .I2(binval[6]),
        .I3(\dest_graysync_ff[1] [5]),
        .I4(\dest_graysync_ff[1] [3]),
        .O(binval[2]));
  LUT4 #(
    .INIT(16'h6996)) 
    \dest_out_bin_ff[3]_i_1 
       (.I0(\dest_graysync_ff[1] [3]),
        .I1(\dest_graysync_ff[1] [5]),
        .I2(binval[6]),
        .I3(\dest_graysync_ff[1] [4]),
        .O(binval[3]));
  LUT3 #(
    .INIT(8'h96)) 
    \dest_out_bin_ff[4]_i_1 
       (.I0(\dest_graysync_ff[1] [4]),
        .I1(binval[6]),
        .I2(\dest_graysync_ff[1] [5]),
        .O(binval[4]));
  LUT2 #(
    .INIT(4'h6)) 
    \dest_out_bin_ff[5]_i_1 
       (.I0(\dest_graysync_ff[1] [5]),
        .I1(binval[6]),
        .O(binval[5]));
  LUT6 #(
    .INIT(64'h6996966996696996)) 
    \dest_out_bin_ff[6]_i_1 
       (.I0(\dest_graysync_ff[1] [6]),
        .I1(\dest_graysync_ff[1] [8]),
        .I2(\dest_graysync_ff[1] [10]),
        .I3(\dest_graysync_ff[1] [11]),
        .I4(\dest_graysync_ff[1] [9]),
        .I5(\dest_graysync_ff[1] [7]),
        .O(binval[6]));
  LUT5 #(
    .INIT(32'h96696996)) 
    \dest_out_bin_ff[7]_i_1 
       (.I0(\dest_graysync_ff[1] [7]),
        .I1(\dest_graysync_ff[1] [9]),
        .I2(\dest_graysync_ff[1] [11]),
        .I3(\dest_graysync_ff[1] [10]),
        .I4(\dest_graysync_ff[1] [8]),
        .O(binval[7]));
  LUT4 #(
    .INIT(16'h6996)) 
    \dest_out_bin_ff[8]_i_1 
       (.I0(\dest_graysync_ff[1] [8]),
        .I1(\dest_graysync_ff[1] [10]),
        .I2(\dest_graysync_ff[1] [11]),
        .I3(\dest_graysync_ff[1] [9]),
        .O(binval[8]));
  LUT3 #(
    .INIT(8'h96)) 
    \dest_out_bin_ff[9]_i_1 
       (.I0(\dest_graysync_ff[1] [9]),
        .I1(\dest_graysync_ff[1] [11]),
        .I2(\dest_graysync_ff[1] [10]),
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
        .D(binval[10]),
        .Q(dest_out_bin[10]),
        .R(1'b0));
  FDRE \dest_out_bin_ff_reg[11] 
       (.C(dest_clk),
        .CE(1'b1),
        .D(\dest_graysync_ff[1] [11]),
        .Q(dest_out_bin[11]),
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
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[0]_i_1 
       (.I0(src_in_bin[1]),
        .I1(src_in_bin[0]),
        .O(gray_enc[0]));
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[10]_i_1 
       (.I0(src_in_bin[11]),
        .I1(src_in_bin[10]),
        .O(gray_enc[10]));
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
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \src_gray_ff[8]_i_1 
       (.I0(src_in_bin[9]),
        .I1(src_in_bin[8]),
        .O(gray_enc[8]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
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
        .D(gray_enc[10]),
        .Q(async_path[10]),
        .R(1'b0));
  FDRE \src_gray_ff_reg[11] 
       (.C(src_clk),
        .CE(1'b1),
        .D(src_in_bin[11]),
        .Q(async_path[11]),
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 114768)
`pragma protect data_block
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
yjq6evJYbUVt3K1aVdWe4gCUbfjbKvW1kkOO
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
