onbreak {quit -f}
onerror {quit -f}

vsim -lib xil_defaultlib fifo_generator_8_to_32bit_opt

do {wave.do}

view wave
view structure
view signals

do {fifo_generator_8_to_32bit.udo}

run -all

quit -force
