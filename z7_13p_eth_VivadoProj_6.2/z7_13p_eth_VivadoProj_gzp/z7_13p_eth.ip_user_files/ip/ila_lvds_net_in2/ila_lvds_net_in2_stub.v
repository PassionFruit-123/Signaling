// Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2020.2 (win64) Build 3064766 Wed Nov 18 09:12:45 MST 2020
// Date        : Sat Mar 29 10:01:13 2025
// Host        : PC-20240909MONT running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               d:/Documents/xc7z100/XC7Z100_XCVU13P/z7_13p_eth_new/z7_13p_eth/z7_13p_eth.srcs/sources_1/ip/ila_lvds_net_in2/ila_lvds_net_in2_stub.v
// Design      : ila_lvds_net_in2
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z100ffg900-2
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "ila,Vivado 2020.2" *)
module ila_lvds_net_in2(clk, probe0, probe1, probe2)
/* synthesis syn_black_box black_box_pad_pin="clk,probe0[0:0],probe1[7:0],probe2[2:0]" */;
  input clk;
  input [0:0]probe0;
  input [7:0]probe1;
  input [2:0]probe2;
endmodule
