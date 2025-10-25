onbreak {quit -f}
onerror {quit -f}

vsim -lib xil_defaultlib fifo_generator_32_2_8bit_opt

do {wave.do}

view wave
view structure
view signals

do {fifo_generator_32_2_8bit.udo}

run -all

quit -force
