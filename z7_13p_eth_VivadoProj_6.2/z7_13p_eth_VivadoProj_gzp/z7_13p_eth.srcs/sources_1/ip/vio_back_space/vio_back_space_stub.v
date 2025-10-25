// Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2020.2 (win64) Build 3064766 Wed Nov 18 09:12:45 MST 2020
// Date        : Mon Aug  4 16:43:14 2025
// Host        : herculus15 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               d:/z7_13p_eth_VivadoProj_gzp/z7_13p_eth.srcs/sources_1/ip/vio_back_space/vio_back_space_stub.v
// Design      : vio_back_space
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z100ffg900-2
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* X_CORE_INFO = "vio,Vivado 2020.2" *)
module vio_back_space(clk, probe_out0)
/* synthesis syn_black_box black_box_pad_pin="clk,probe_out0[31:0]" */;
  input clk;
  output [31:0]probe_out0;
endmodule
