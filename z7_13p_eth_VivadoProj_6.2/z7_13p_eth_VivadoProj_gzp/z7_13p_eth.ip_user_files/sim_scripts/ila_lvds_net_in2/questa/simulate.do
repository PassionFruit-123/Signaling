onbreak {quit -f}
onerror {quit -f}

vsim -lib xil_defaultlib ila_lvds_net_in2_opt

do {wave.do}

view wave
view structure
view signals

do {ila_lvds_net_in2.udo}

run -all

quit -force
