// Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2020.2 (win64) Build 3064766 Wed Nov 18 09:12:45 MST 2020
// Date        : Wed Mar 12 11:35:30 2025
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
    empty,
    valid);
  (* x_interface_info = "xilinx.com:signal:clock:1.0 write_clk CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME write_clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.000, INSERT_VIP 0" *) input wr_clk;
  input wr_rst;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 read_clk CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME read_clk, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.000, INSERT_VIP 0" *) input rd_clk;
  input rd_rst;
  (* x_interface_info = "xilinx.com:interface:fifo_write:1.0 FIFO_WRITE WR_DATA" *) input [31:0]din;
  (* x_interface_info = "xilinx.com:interface:fifo_write:1.0 FIFO_WRITE WR_EN" *) input wr_en;
  (* x_interface_info = "xilinx.com:interface:fifo_read:1.0 FIFO_READ RD_EN" *) input rd_en;
  (* x_interface_info = "xilinx.com:interface:fifo_read:1.0 FIFO_READ RD_DATA" *) output [7:0]dout;
  (* x_interface_info = "xilinx.com:interface:fifo_write:1.0 FIFO_WRITE FULL" *) output full;
  (* x_interface_info = "xilinx.com:interface:fifo_read:1.0 FIFO_READ EMPTY" *) output empty;
  output valid;

  wire [31:0]din;
  wire [7:0]dout;
  wire empty;
  wire full;
  wire rd_clk;
  wire rd_en;
  wire rd_rst;
  wire valid;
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
  wire [11:0]NLW_U0_rd_data_count_UNCONNECTED;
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
        .prog_empty_thresh({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .prog_empty_thresh_assert({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .prog_empty_thresh_negate({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .prog_full(NLW_U0_prog_full_UNCONNECTED),
        .prog_full_thresh({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .prog_full_thresh_assert({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .prog_full_thresh_negate({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .rd_clk(rd_clk),
        .rd_data_count(NLW_U0_rd_data_count_UNCONNECTED[11:0]),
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
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_xpm_cdc_gray__parameterized1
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 99264)
`pragma protect data_block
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
EGYYQkV46uEUjVNPH8xON/bUTImhGmh8CxIz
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
