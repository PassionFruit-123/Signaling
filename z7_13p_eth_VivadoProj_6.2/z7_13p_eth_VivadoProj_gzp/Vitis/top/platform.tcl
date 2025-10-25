# 
# Usage: To re-create this platform project launch xsct with below options.
# xsct D:\Documents\xc7z100\test_z7_eth_psbram_xd_Z7_13P\z7_13p_eth\Vitis\top\platform.tcl
# 
# OR launch xsct and run below command.
# source D:\Documents\xc7z100\test_z7_eth_psbram_xd_Z7_13P\z7_13p_eth\Vitis\top\platform.tcl
# 
# To create the platform in a different location, modify the -out option of "platform create" command.
# -out option specifies the output directory of the platform project.

platform create -name {top}\
-hw {D:\Documents\xc7z100\test_z7_eth_psbram_xd_Z7_13P\z7_13p_eth\top.xsa}\
-proc {ps7_cortexa9_0} -os {standalone} -fsbl-target {psu_cortexa53_0} -out {D:/Documents/xc7z100/test_z7_eth_psbram_xd_Z7_13P/z7_13p_eth/Vitis}

platform write
platform generate -domains 
platform active {top}
domain active {zynq_fsbl}
platform generate
bsp reload
domain active {standalone_domain}
bsp reload
bsp setlib -name lwip211 -ver 1.3
bsp write
bsp reload
catch {bsp regenerate}
platform generate -domains standalone_domain 
bsp write
platform generate -domains 
platform active {top}
bsp reload
domain active {zynq_fsbl}
bsp reload
platform generate -domains 
platform active {top}
platform clean
platform config -updatehw {D:/Documents/xc7z100/XC7Z100_XCVU13P/z7_13p_eth_new/z7_13p_eth/top.xsa}
platform generate
platform generate -domains 
platform clean
domain active {standalone_domain}
bsp reload
bsp config mem_size "521288"
bsp config memp_n_pbuf "1024"
bsp config memp_n_tcp_seg "1024"
bsp config pbuf_pool_size "8192"
bsp config tcp_snd_buf "65535"
bsp config tcp_wnd "65535"
bsp config n_rx_descriptors "512"
bsp config n_tx_descriptors "512"
bsp write
bsp reload
catch {bsp regenerate}
platform generate
bsp reload
platform active {top}
platform generate -domains 
platform active {top}
platform config -updatehw {D:/Documents/xc7z100/XC7Z100_XCVU13P/z7_13p_eth_new/z7_13p_eth/top_new.xsa}
platform clean
platform generate
platform active {top}
domain create -name {FSBL_standalone_ps7_cortexa9_0} -display-name {FSBL_standalone_ps7_cortexa9_0} -os {standalone} -proc {ps7_cortexa9_0} -runtime {cpp} -arch {32-bit} -support-app {zynq_fsbl}
platform generate -domains 
platform write
domain active {zynq_fsbl}
domain active {standalone_domain}
domain active {FSBL_standalone_ps7_cortexa9_0}
platform generate -quick
domain active {zynq_fsbl}
bsp reload
domain active {standalone_domain}
bsp reload
domain active {FSBL_standalone_ps7_cortexa9_0}
bsp reload
domain active {standalone_domain}
bsp reload
domain active {zynq_fsbl}
bsp reload
platform active {top}
platform clean
platform generate
domain active {standalone_domain}
bsp reload
bsp reload
platform active {top}
platform active {top}
platform config -updatehw {D:/Documents/xc7z100/XC7Z100_XCVU13P/z7_13p_eth_new/z7_13p_eth/top_new.xsa}
platform generate
platform active {top}
platform config -updatehw {D:/Documents/xc7z100/XC7Z100_XCVU13P/z7_13p_eth_new/z7_13p_eth/top_new.xsa}
platform generate
platform config -updatehw {D:/Documents/xc7z100/XC7Z100_XCVU13P/z7_13p_eth_new/z7_13p_eth/top_new.xsa}
platform clean
platform generate
platform active {top}
platform config -updatehw {D:/Documents/xc7z100/XC7Z100_XCVU13P/z7_13p_eth_new/z7_13p_eth/top.xsa}
platform generate -domains 
domain active {standalone_domain}
domain active {zynq_fsbl}
bsp reload
bsp reload
bsp reload
platform config -updatehw {D:/Documents/xc7z100/XC7Z100_XCVU13P/z7_13p_eth_new/z7_13p_eth/top.xsa}
bsp reload
domain active {standalone_domain}
bsp reload
domain active {FSBL_standalone_ps7_cortexa9_0}
bsp reload
catch {bsp regenerate}
platform generate -domains FSBL_standalone_ps7_cortexa9_0 
platform clean
bsp write
catch {bsp regenerate}
bsp reload
platform generate
platform active {top}
platform active {top}
domain create -name {LwIP_standalone_ps7_cortexa9_0} -display-name {LwIP_standalone_ps7_cortexa9_0} -os {standalone} -proc {ps7_cortexa9_0} -runtime {cpp} -arch {32-bit} -support-app {lwip_tcp_perf_server}
platform generate -domains 
platform active {top}
domain active {zynq_fsbl}
domain active {standalone_domain}
domain active {FSBL_standalone_ps7_cortexa9_0}
domain active {LwIP_standalone_ps7_cortexa9_0}
platform generate -quick
platform generate
bsp reload
bsp reload
domain -mss {D:\Documents\xc7z100\XC7Z100_XCVU13P\z7_13p_eth_new\z7_13p_eth\Vitis\system.mss}
bsp write
platform generate -domains 
platform active {top}
platform config -updatehw {D:/Documents/xc7z100/XC7Z100_XCVU13P/z7_13p_eth_new/z7_13p_eth/top.xsa}
platform clean
platform generate
domain active {standalone_domain}
bsp reload
bsp reload
bsp reload
domain -mss {D:\Documents\xc7z100\XC7Z100_XCVU13P\z7_13p_eth_new\z7_13p_eth\Vitis\system.mss}
bsp reload
domain active {zynq_fsbl}
bsp reload
domain active {standalone_domain}
bsp setlib -name xilrsa -ver 1.6
bsp setlib -name xilffs -ver 4.4
bsp reload
domain active {LwIP_standalone_ps7_cortexa9_0}
bsp reload
bsp reload
domain active {FSBL_standalone_ps7_cortexa9_0}
bsp reload
bsp reload
platform generate -domains 
platform active {top}
platform config -updatehw {D:/Documents/xc7z100/XC7Z100_XCVU13P/z7_13p_eth_new/z7_13p_eth/top.xsa}
platform generate -domains 
domain active {standalone_domain}
bsp reload
bsp reload
platform active {top}
platform config -updatehw {D:/Documents/xc7z100/XC7Z100_XCVU13P/z7_13p_eth_new/z7_13p_eth/top.xsa}
platform generate
platform active {top}
platform generate -domains 
platform active {top}
platform config -updatehw {D:/Documents/xc7z100/XC7Z100_XCVU13P/z7_13p_eth_new/z7_13p_eth/top.xsa}
platform generate
platform config -updatehw {D:/Documents/xc7z100/XC7Z100_XCVU13P/z7_13p_eth_new/z7_13p_eth/top.xsa}
platform generate -domains 
platform config -updatehw {D:/Documents/xc7z100/XC7Z100_XCVU13P/z7_13p_eth_new/z7_13p_eth/top.xsa}
platform generate -domains 
platform active {top}
platform config -updatehw {D:/Documents/xc7z100/XC7Z100_XCVU13P/z7_13p_eth_new/z7_13p_eth/top.xsa}
platform generate
platform active {top}
platform config -updatehw {D:/Documents/xc7z100/XC7Z100_XCVU13P/z7_13p_eth_new/z7_13p_eth/top.xsa}
platform generate -domains 
platform active {top}
platform config -updatehw {D:/Documents/xc7z100/XC7Z100_XCVU13P/z7_13p_eth_new/z7_13p_eth/top.xsa}
platform generate -domains 
platform active {top}
platform active {top}
platform generate
platform config -updatehw {D:/z7_13p_eth_VivadoProj_gzp/Boot_Image_v6.0/top.xsa}
platform generate -domains 
platform generate
