#create_clock -period 10.000 -name sysclk -add [get_ports sysclk_p]
#set_property PACKAGE_PIN AD18 [get_ports sysclk_p]
#set_property IOSTANDARD LVDS_25 [get_ports sysclk_p]

set_property -dict {PACKAGE_PIN AA28 IOSTANDARD LVCMOS18} [get_ports {debug_led[0]}]
set_property -dict {PACKAGE_PIN AB25 IOSTANDARD LVCMOS18} [get_ports {debug_led[1]}]
set_property -dict {PACKAGE_PIN AB26 IOSTANDARD LVCMOS18} [get_ports {debug_led[2]}]
set_property -dict {PACKAGE_PIN AC26 IOSTANDARD LVCMOS18} [get_ports {debug_led[3]}]
set_property -dict {PACKAGE_PIN AD26 IOSTANDARD LVCMOS18} [get_ports {debug_led[4]}]
set_property -dict {PACKAGE_PIN AD30 IOSTANDARD LVCMOS18} [get_ports {debug_led[5]}]

################################################################################
set_property BITSTREAM.GENERAL.UNCONSTRAINEDPINS Allow [current_design]
################################################################################

###bit compress spix4 speed up
set_property BITSTREAM.CONFIG.CONFIGFALLBACK ENABLE [current_design]
set_property BITSTREAM.GENERAL.COMPRESS true [current_design]
################################################################################
#set_property C_CLK_INPUT_FREQ_HZ 300000000 [get_debug_cores dbg_hub]
#set_property C_ENABLE_CLK_DIVIDER false [get_debug_cores dbg_hub]
#set_property C_USER_SCAN_CHAIN 1 [get_debug_cores dbg_hub]
#connect_debug_port dbg_hub/clk [get_nets clk50m]
