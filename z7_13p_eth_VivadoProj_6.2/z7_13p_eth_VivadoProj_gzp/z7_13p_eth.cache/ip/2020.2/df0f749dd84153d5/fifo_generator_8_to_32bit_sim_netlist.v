// Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2020.2 (win64) Build 3064766 Wed Nov 18 09:12:45 MST 2020
// Date        : Mon Jul  7 21:21:39 2025
// Host        : PC-20240920GGDE running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ fifo_generator_8_to_32bit_sim_netlist.v
// Design      : fifo_generator_8_to_32bit
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z100ffg900-2
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "fifo_generator_8_to_32bit,fifo_generator_v13_2_5,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "fifo_generator_v13_2_5,Vivado 2020.2" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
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
(* VERSION = "0" *) (* WIDTH = "8" *) (* XPM_MODULE = "TRUE" *) 
(* is_du_within_envelope = "true" *) (* keep_hierarchy = "true" *) (* xpm_cdc = "GRAY" *) 
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_xpm_cdc_gray__parameterized1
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
`pragma protect encoding = (enctype = "BASE64", line_length = 76, bytes = 102576)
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
