vlib work
vlib activehdl

vlib activehdl/xilinx_vip
vlib activehdl/xpm
vlib activehdl/xil_defaultlib

vmap xilinx_vip activehdl/xilinx_vip
vmap xpm activehdl/xpm
vmap xil_defaultlib activehdl/xil_defaultlib

vlog -work xilinx_vip  -sv2k12 "+incdir+D:/xilinx2020/Vivado/2020.2/data/xilinx_vip/include" \
"D:/xilinx2020/Vivado/2020.2/data/xilinx_vip/hdl/axi4stream_vip_axi4streampc.sv" \
"D:/xilinx2020/Vivado/2020.2/data/xilinx_vip/hdl/axi_vip_axi4pc.sv" \
"D:/xilinx2020/Vivado/2020.2/data/xilinx_vip/hdl/xil_common_vip_pkg.sv" \
"D:/xilinx2020/Vivado/2020.2/data/xilinx_vip/hdl/axi4stream_vip_pkg.sv" \
"D:/xilinx2020/Vivado/2020.2/data/xilinx_vip/hdl/axi_vip_pkg.sv" \
"D:/xilinx2020/Vivado/2020.2/data/xilinx_vip/hdl/axi4stream_vip_if.sv" \
"D:/xilinx2020/Vivado/2020.2/data/xilinx_vip/hdl/axi_vip_if.sv" \
"D:/xilinx2020/Vivado/2020.2/data/xilinx_vip/hdl/clk_vip_if.sv" \
"D:/xilinx2020/Vivado/2020.2/data/xilinx_vip/hdl/rst_vip_if.sv" \

vlog -work xpm  -sv2k12 "+incdir+../../../../z7_13p_eth.srcs/sources_1/ip/vio_back_space/hdl/verilog" "+incdir+../../../../z7_13p_eth.srcs/sources_1/ip/vio_back_space/hdl" "+incdir+D:/xilinx2020/Vivado/2020.2/data/xilinx_vip/include" \
"D:/xilinx2020/Vivado/2020.2/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
"D:/xilinx2020/Vivado/2020.2/data/ip/xpm/xpm_fifo/hdl/xpm_fifo.sv" \
"D:/xilinx2020/Vivado/2020.2/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \

vcom -work xpm -93 \
"D:/xilinx2020/Vivado/2020.2/data/ip/xpm/xpm_VCOMP.vhd" \

vlog -work xil_defaultlib  -v2k5 "+incdir+../../../../z7_13p_eth.srcs/sources_1/ip/vio_back_space/hdl/verilog" "+incdir+../../../../z7_13p_eth.srcs/sources_1/ip/vio_back_space/hdl" "+incdir+D:/xilinx2020/Vivado/2020.2/data/xilinx_vip/include" \
"../../../../z7_13p_eth.srcs/sources_1/ip/vio_back_space/sim/vio_back_space.v" \

vlog -work xil_defaultlib \
"glbl.v"

