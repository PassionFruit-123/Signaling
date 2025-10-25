# Usage with Vitis IDE:
# In Vitis IDE create a Single Application Debug launch configuration,
# change the debug type to 'Attach to running target' and provide this 
# tcl script in 'Execute Script' option.
# Path of this script: D:\z7_13p_eth_VivadoProj_gzp\Vitis\Eth_system\_ide\scripts\systemdebugger_eth_system_standalone.tcl
# 
# 
# Usage with xsct:
# To debug using xsct, launch xsct and run below command
# source D:\z7_13p_eth_VivadoProj_gzp\Vitis\Eth_system\_ide\scripts\systemdebugger_eth_system_standalone.tcl
# 
connect -url tcp:127.0.0.1:3121
targets -set -nocase -filter {name =~"APU*" && jtag_cable_name =~ "Digilent JTAG-SMT4 210408864216A" && jtag_device_ctx=="jsn-JTAG-SMT4-210408864216A-4ba00477-0"}
rst -system
after 3000
targets -set -filter {jtag_cable_name =~ "Digilent JTAG-SMT4 210408864216A" && level==0 && jtag_device_ctx=="jsn-JTAG-SMT4-210408864216A-03736093-0"}
fpga -file F:/--/z7_new_structrue/Boot_image_v6.1/top.bit
targets -set -nocase -filter {name =~"APU*" && jtag_cable_name =~ "Digilent JTAG-SMT4 210408864216A" && jtag_device_ctx=="jsn-JTAG-SMT4-210408864216A-4ba00477-0"}
loadhw -hw D:/z7_13p_eth_VivadoProj_gzp/Vitis/top/export/top/hw/top.xsa -mem-ranges [list {0x40000000 0xbfffffff}] -regs
configparams force-mem-access 1
targets -set -nocase -filter {name =~"APU*" && jtag_cable_name =~ "Digilent JTAG-SMT4 210408864216A" && jtag_device_ctx=="jsn-JTAG-SMT4-210408864216A-4ba00477-0"}
source D:/z7_13p_eth_VivadoProj_gzp/Vitis/Eth/_ide/psinit/ps7_init.tcl
ps7_init
ps7_post_config
targets -set -nocase -filter {name =~ "*A9*#0" && jtag_cable_name =~ "Digilent JTAG-SMT4 210408864216A" && jtag_device_ctx=="jsn-JTAG-SMT4-210408864216A-4ba00477-0"}
dow D:/z7_13p_eth_VivadoProj_gzp/Vitis/Eth/Debug/Eth.elf
configparams force-mem-access 0
targets -set -nocase -filter {name =~ "*A9*#0" && jtag_cable_name =~ "Digilent JTAG-SMT4 210408864216A" && jtag_device_ctx=="jsn-JTAG-SMT4-210408864216A-4ba00477-0"}
con
