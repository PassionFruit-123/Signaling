-makelib xcelium_lib/xilinx_vip -sv \
  "E:/Xilinx/Vivado/2020.2/data/xilinx_vip/hdl/axi4stream_vip_axi4streampc.sv" \
  "E:/Xilinx/Vivado/2020.2/data/xilinx_vip/hdl/axi_vip_axi4pc.sv" \
  "E:/Xilinx/Vivado/2020.2/data/xilinx_vip/hdl/xil_common_vip_pkg.sv" \
  "E:/Xilinx/Vivado/2020.2/data/xilinx_vip/hdl/axi4stream_vip_pkg.sv" \
  "E:/Xilinx/Vivado/2020.2/data/xilinx_vip/hdl/axi_vip_pkg.sv" \
  "E:/Xilinx/Vivado/2020.2/data/xilinx_vip/hdl/axi4stream_vip_if.sv" \
  "E:/Xilinx/Vivado/2020.2/data/xilinx_vip/hdl/axi_vip_if.sv" \
  "E:/Xilinx/Vivado/2020.2/data/xilinx_vip/hdl/clk_vip_if.sv" \
  "E:/Xilinx/Vivado/2020.2/data/xilinx_vip/hdl/rst_vip_if.sv" \
-endlib
-makelib xcelium_lib/xpm -sv \
  "E:/Xilinx/Vivado/2020.2/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
  "E:/Xilinx/Vivado/2020.2/data/ip/xpm/xpm_fifo/hdl/xpm_fifo.sv" \
  "E:/Xilinx/Vivado/2020.2/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \
-endlib
-makelib xcelium_lib/xpm \
  "E:/Xilinx/Vivado/2020.2/data/ip/xpm/xpm_VCOMP.vhd" \
-endlib
-makelib xcelium_lib/xil_defaultlib \
  "../../../../z7_13p_eth.srcs/sources_1/ip/gk/gtx_core0/gtx_core0_common_reset.v" \
  "../../../../z7_13p_eth.srcs/sources_1/ip/gk/gtx_core0/gtx_core0_common.v" \
  "../../../../z7_13p_eth.srcs/sources_1/ip/gk/gtx_core0/gtx_core0_gt_usrclk_source.v" \
  "../../../../z7_13p_eth.srcs/sources_1/ip/gk/gtx_core0/gtx_core0_support.v" \
  "../../../../z7_13p_eth.srcs/sources_1/ip/gk/gtx_core0/gtx_core0/example_design/gtx_core0_tx_startup_fsm.v" \
  "../../../../z7_13p_eth.srcs/sources_1/ip/gk/gtx_core0/gtx_core0/example_design/gtx_core0_rx_startup_fsm.v" \
  "../../../../z7_13p_eth.srcs/sources_1/ip/gk/gtx_core0/gtx_core0_init.v" \
  "../../../../z7_13p_eth.srcs/sources_1/ip/gk/gtx_core0/gtx_core0_gt.v" \
  "../../../../z7_13p_eth.srcs/sources_1/ip/gk/gtx_core0/gtx_core0_multi_gt.v" \
  "../../../../z7_13p_eth.srcs/sources_1/ip/gk/gtx_core0/gtx_core0/example_design/gtx_core0_sync_block.v" \
  "../../../../z7_13p_eth.srcs/sources_1/ip/gk/gtx_core0/gtx_core0.v" \
-endlib
-makelib xcelium_lib/xil_defaultlib \
  glbl.v
-endlib

