onbreak {quit -f}
onerror {quit -f}

vsim -lib xil_defaultlib ila_to_net_data_opt

do {wave.do}

view wave
view structure
view signals

do {ila_to_net_data.udo}

run -all

quit -force
