# Usage with Vitis IDE:
# In Vitis IDE create a Single Application Debug launch configuration,
# change the debug type to 'Attach to running target' and provide this 
# tcl script in 'Execute Script' option.
# Path of this script: K:\XL_Transfer\z7_13p_eth_VivadoProj_6.2\z7_13p_eth_VivadoProj_gzp\Vitis\Eth_system\_ide\scripts\debugger_eth-default.tcl
# 
# 
# Usage with xsct:
# To debug using xsct, launch xsct and run below command
# source K:\XL_Transfer\z7_13p_eth_VivadoProj_6.2\z7_13p_eth_VivadoProj_gzp\Vitis\Eth_system\_ide\scripts\debugger_eth-default.tcl
# 
connect -url tcp:127.0.0.1:3121
targets -set -nocase -filter {name =~"APU*" && jtag_cable_name =~ "Xilinx Z-XZ7A" && jtag_device_ctx=="jsn1-4ba00477-0"}
rst -system
after 3000
targets -set -filter {jtag_cable_name =~ "Xilinx Z-XZ7A" && level==0 && jtag_device_ctx=="jsn1-03736093-0"}
fpga -file K:/XL_Transfer/z7_13p_eth_VivadoProj_6.2/z7_13p_eth_VivadoProj_gzp/Vitis/top/hw/top.bit
targets -set -nocase -filter {name =~"APU*" && jtag_cable_name =~ "Xilinx Z-XZ7A" && jtag_device_ctx=="jsn1-4ba00477-0"}
loadhw -hw K:/XL_Transfer/z7_13p_eth_VivadoProj_6.2/z7_13p_eth_VivadoProj_gzp/Vitis/top/hw/top.xsa -mem-ranges [list {0x40000000 0xbfffffff}] -regs
configparams force-mem-access 1
targets -set -nocase -filter {name =~"APU*" && jtag_cable_name =~ "Xilinx Z-XZ7A" && jtag_device_ctx=="jsn1-4ba00477-0"}
source K:/XL_Transfer/z7_13p_eth_VivadoProj_6.2/z7_13p_eth_VivadoProj_gzp/Vitis/Eth/_ide/psinit/ps7_init.tcl
ps7_init
ps7_post_config
targets -set -nocase -filter {name =~ "*A9*#0" && jtag_cable_name =~ "Xilinx Z-XZ7A" && jtag_device_ctx=="jsn1-4ba00477-0"}
dow K:/XL_Transfer/z7_13p_eth_VivadoProj_6.2/z7_13p_eth_VivadoProj_gzp/Vitis/Eth/Debug/Eth.elf
configparams force-mem-access 0
targets -set -nocase -filter {name =~ "*A9*#0" && jtag_cable_name =~ "Xilinx Z-XZ7A" && jtag_device_ctx=="jsn1-4ba00477-0"}
con
