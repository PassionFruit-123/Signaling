onbreak {quit -f}
onerror {quit -f}

vsim -lib xil_defaultlib fifo_13p_data_cross_clk_opt

do {wave.do}

view wave
view structure
view signals

do {fifo_13p_data_cross_clk.udo}

run -all

quit -force
