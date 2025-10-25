onbreak {quit -f}
onerror {quit -f}

vsim -lib xil_defaultlib fifo_register_sfp_data_len_opt

do {wave.do}

view wave
view structure
view signals

do {fifo_register_sfp_data_len.udo}

run -all

quit -force
