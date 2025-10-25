onbreak {quit -f}
onerror {quit -f}

vsim -lib xil_defaultlib ila_sfp_frame_gen_opt

do {wave.do}

view wave
view structure
view signals

do {ila_sfp_frame_gen.udo}

run -all

quit -force
