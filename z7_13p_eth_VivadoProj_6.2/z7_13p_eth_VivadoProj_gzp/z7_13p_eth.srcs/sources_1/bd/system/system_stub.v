// Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2020.2 (win64) Build 3064766 Wed Nov 18 09:12:45 MST 2020
// Date        : Thu Sep 11 11:10:00 2025
// Host        : PC-20240920GGDE running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               D:/2024Projects/signalling/z7_13p_eth_VivadoProj_6.2/z7_13p_eth_VivadoProj_gzp/z7_13p_eth.srcs/sources_1/bd/system/system_stub.v
// Design      : system
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z100ffg900-2
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
module system(DDR_addr, DDR_ba, DDR_cas_n, DDR_ck_n, DDR_ck_p, 
  DDR_cke, DDR_cs_n, DDR_dm, DDR_dq, DDR_dqs_n, DDR_dqs_p, DDR_odt, DDR_ras_n, DDR_reset_n, DDR_we_n, 
  FCLK_CLK, FCLK_RESET0_N, FIXED_IO_ddr_vrn, FIXED_IO_ddr_vrp, FIXED_IO_mio, FIXED_IO_ps_clk, 
  FIXED_IO_ps_porb, FIXED_IO_ps_srstb, GPIO_tri_i, GPIO_tri_o, GPIO_tri_t, dout, fifo_empty, 
  fifo_rd_en, ram_en, ram_rd_out, start_wr, start_wr_addr, wr_data, wr_data_en, wr_end, wr_rdy)
/* synthesis syn_black_box black_box_pad_pin="DDR_addr[14:0],DDR_ba[2:0],DDR_cas_n,DDR_ck_n,DDR_ck_p,DDR_cke,DDR_cs_n,DDR_dm[3:0],DDR_dq[31:0],DDR_dqs_n[3:0],DDR_dqs_p[3:0],DDR_odt,DDR_ras_n,DDR_reset_n,DDR_we_n,FCLK_CLK,FCLK_RESET0_N,FIXED_IO_ddr_vrn,FIXED_IO_ddr_vrp,FIXED_IO_mio[53:0],FIXED_IO_ps_clk,FIXED_IO_ps_porb,FIXED_IO_ps_srstb,GPIO_tri_i[1:0],GPIO_tri_o[1:0],GPIO_tri_t[1:0],dout[31:0],fifo_empty,fifo_rd_en,ram_en[0:0],ram_rd_out,start_wr,start_wr_addr[31:0],wr_data[31:0],wr_data_en,wr_end,wr_rdy" */;
  inout [14:0]DDR_addr;
  inout [2:0]DDR_ba;
  inout DDR_cas_n;
  inout DDR_ck_n;
  inout DDR_ck_p;
  inout DDR_cke;
  inout DDR_cs_n;
  inout [3:0]DDR_dm;
  inout [31:0]DDR_dq;
  inout [3:0]DDR_dqs_n;
  inout [3:0]DDR_dqs_p;
  inout DDR_odt;
  inout DDR_ras_n;
  inout DDR_reset_n;
  inout DDR_we_n;
  output FCLK_CLK;
  output FCLK_RESET0_N;
  inout FIXED_IO_ddr_vrn;
  inout FIXED_IO_ddr_vrp;
  inout [53:0]FIXED_IO_mio;
  inout FIXED_IO_ps_clk;
  inout FIXED_IO_ps_porb;
  inout FIXED_IO_ps_srstb;
  input [1:0]GPIO_tri_i;
  output [1:0]GPIO_tri_o;
  output [1:0]GPIO_tri_t;
  output [31:0]dout;
  input fifo_empty;
  output fifo_rd_en;
  output [0:0]ram_en;
  output ram_rd_out;
  input start_wr;
  input [31:0]start_wr_addr;
  input [31:0]wr_data;
  input wr_data_en;
  output wr_end;
  output wr_rdy;
endmodule
