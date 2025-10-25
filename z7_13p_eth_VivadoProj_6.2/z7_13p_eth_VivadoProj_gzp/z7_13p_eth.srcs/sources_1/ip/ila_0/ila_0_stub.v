// Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2020.1 (win64) Build 2902540 Wed May 27 19:54:49 MDT 2020
// Date        : Tue Feb 18 16:21:48 2025
// Host        : PC-20200924AZPZ running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               e:/work/xd_Signal_processor_13p/PRJ/PL_PS_BRAM_ETHERNET/test_z7_eth_psbram_xd/test_z7.srcs/sources_1/ip/ila_0/ila_0_stub.v
// Design      : ila_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z100ffg900-2
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "ila,Vivado 2020.1" *)
module ila_0(clk, probe0, probe1, probe2)
/* synthesis syn_black_box black_box_pad_pin="clk,probe0[7:0],probe1[31:0],probe2[31:0]" */;
  input clk;
  input [7:0]probe0;
  input [31:0]probe1;
  input [31:0]probe2;
endmodule
