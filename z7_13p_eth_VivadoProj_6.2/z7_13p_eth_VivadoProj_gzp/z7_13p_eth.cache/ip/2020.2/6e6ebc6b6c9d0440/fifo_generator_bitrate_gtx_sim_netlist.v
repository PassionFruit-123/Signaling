// Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2020.2 (win64) Build 3064766 Wed Nov 18 09:12:45 MST 2020
// Date        : Wed Mar 12 11:17:48 2025
// Host        : PC-20240920GGDE running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ fifo_generator_bitrate_gtx_sim_netlist.v
// Design      : fifo_generator_bitrate_gtx
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z100ffg900-2
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "fifo_generator_bitrate_gtx,fifo_generator_v13_2_5,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "fifo_generator_v13_2_5,Vivado 2020.2" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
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

(* DEST_SYNC_FF = "2" *) (* INIT_SYNC_FF = "0" *) (* REG_OUTPUT = "1" *) 
(* SIM_ASSERT_CHK = "0" *) (* SIM_LOSSLESS_GRAY_CHK = "0" *) (* VERSION = "0" *) 
(* WIDTH = "4" *) (* XPM_MODULE = "TRUE" *) (* is_du_within_envelope = "true" *) 
(* keep_hierarchy = "true" *) (* xpm_cdc = "GRAY" *) 
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_xpm_cdc_gray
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
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_xpm_cdc_gray__2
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

(* DEST_SYNC_FF = "5" *) (* INIT_SYNC_FF = "0" *) (* SIM_ASSERT_CHK = "0" *) 
(* SRC_INPUT_REG = "0" *) (* VERSION = "0" *) (* XPM_MODULE = "TRUE" *) 
(* is_du_within_envelope = "true" *) (* keep_hierarchy = "true" *) (* xpm_cdc = "SINGLE" *) 
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_xpm_cdc_single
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
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_xpm_cdc_single__2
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
(* INIT_SYNC_FF = "0" *) (* SIM_ASSERT_CHK = "0" *) (* VERSION = "0" *) 
(* XPM_MODULE = "TRUE" *) (* is_du_within_envelope = "true" *) (* keep_hierarchy = "true" *) 
(* xpm_cdc = "SYNC_RST" *) 
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_xpm_cdc_sync_rst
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
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_xpm_cdc_sync_rst__2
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 94368)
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
