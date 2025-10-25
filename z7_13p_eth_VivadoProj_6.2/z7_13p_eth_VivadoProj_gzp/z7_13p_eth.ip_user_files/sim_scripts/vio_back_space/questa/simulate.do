onbreak {quit -f}
onerror {quit -f}

vsim -lib xil_defaultlib vio_back_space_opt

do {wave.do}

view wave
view structure
view signals

do {vio_back_space.udo}

run -all

quit -force
