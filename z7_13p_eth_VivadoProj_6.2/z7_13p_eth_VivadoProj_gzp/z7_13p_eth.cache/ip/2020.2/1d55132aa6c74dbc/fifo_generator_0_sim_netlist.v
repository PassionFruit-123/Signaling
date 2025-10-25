// Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2020.2 (win64) Build 3064766 Wed Nov 18 09:12:45 MST 2020
// Date        : Wed Mar 12 11:33:26 2025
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
  (* x_interface_info = "xilinx.com:interface:fifo_read:1.0 FIFO_READ RD_DATA" *) output [7:0]dout;
  (* x_interface_info = "xilinx.com:interface:fifo_write:1.0 FIFO_WRITE FULL" *) output full;
  (* x_interface_info = "xilinx.com:interface:fifo_read:1.0 FIFO_READ EMPTY" *) output empty;

  wire [31:0]din;
  wire [7:0]dout;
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 98160)
`pragma protect data_block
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
fX+6poYW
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
