onbreak {quit -f}
onerror {quit -f}

vsim -lib xil_defaultlib fifo_generator_bitrate_gtx_opt

do {wave.do}

view wave
view structure
view signals

do {fifo_generator_bitrate_gtx.udo}

run -all

quit -force
