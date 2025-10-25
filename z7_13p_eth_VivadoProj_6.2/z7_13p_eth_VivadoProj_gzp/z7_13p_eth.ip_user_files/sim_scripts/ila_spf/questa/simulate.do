onbreak {quit -f}
onerror {quit -f}

vsim -lib xil_defaultlib ila_spf_opt

do {wave.do}

view wave
view structure
view signals

do {ila_spf.udo}

run -all

quit -force
