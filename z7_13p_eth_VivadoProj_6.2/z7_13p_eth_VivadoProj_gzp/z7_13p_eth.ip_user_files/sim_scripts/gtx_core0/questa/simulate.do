onbreak {quit -f}
onerror {quit -f}

vsim -lib xil_defaultlib gtx_core0_opt

do {wave.do}

view wave
view structure
view signals

do {gtx_core0.udo}

run -all

quit -force
