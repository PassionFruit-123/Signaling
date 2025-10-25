vlib modelsim_lib/work
vlib modelsim_lib/msim

vlib modelsim_lib/msim/xilinx_vip
vlib modelsim_lib/msim/xpm
vlib modelsim_lib/msim/xil_defaultlib

vmap xilinx_vip modelsim_lib/msim/xilinx_vip
vmap xpm modelsim_lib/msim/xpm
vmap xil_defaultlib modelsim_lib/msim/xil_defaultlib

vlog -work xilinx_vip  -incr -sv -L axi_vip_v1_1_8 -L smartconnect_v1_0 -L processing_system7_vip_v1_0_10 -L xilinx_vip "+incdir+E:/Xilinx/Vivado/2020.2/data/xilinx_vip/include" \
"E:/Xilinx/Vivado/2020.2/data/xilinx_vip/hdl/axi4stream_vip_axi4streampc.sv" \
"E:/Xilinx/Vivado/2020.2/data/xilinx_vip/hdl/axi_vip_axi4pc.sv" \
"E:/Xilinx/Vivado/2020.2/data/xilinx_vip/hdl/xil_common_vip_pkg.sv" \
"E:/Xilinx/Vivado/2020.2/data/xilinx_vip/hdl/axi4stream_vip_pkg.sv" \
"E:/Xilinx/Vivado/2020.2/data/xilinx_vip/hdl/axi_vip_pkg.sv" \
"E:/Xilinx/Vivado/2020.2/data/xilinx_vip/hdl/axi4stream_vip_if.sv" \
"E:/Xilinx/Vivado/2020.2/data/xilinx_vip/hdl/axi_vip_if.sv" \
"E:/Xilinx/Vivado/2020.2/data/xilinx_vip/hdl/clk_vip_if.sv" \
"E:/Xilinx/Vivado/2020.2/data/xilinx_vip/hdl/rst_vip_if.sv" \

vlog -work xpm  -incr -sv -L axi_vip_v1_1_8 -L smartconnect_v1_0 -L processing_system7_vip_v1_0_10 -L xilinx_vip "+incdir+E:/Xilinx/Vivado/2020.2/data/xilinx_vip/include" \
"E:/Xilinx/Vivado/2020.2/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
"E:/Xilinx/Vivado/2020.2/data/ip/xpm/xpm_fifo/hdl/xpm_fifo.sv" \
"E:/Xilinx/Vivado/2020.2/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \

vcom -work xpm  -93 \
"E:/Xilinx/Vivado/2020.2/data/ip/xpm/xpm_VCOMP.vhd" \

vlog -work xil_defaultlib  -incr "+incdir+E:/Xilinx/Vivado/2020.2/data/xilinx_vip/include" \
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

vlog -work xil_defaultlib \
"glbl.v"

