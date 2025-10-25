onbreak {quit -f}
onerror {quit -f}

vsim -lib xil_defaultlib fifo_generator_lvds_to_net_opt

do {wave.do}

view wave
view structure
view signals

do {fifo_generator_lvds_to_net.udo}

run -all

quit -force
