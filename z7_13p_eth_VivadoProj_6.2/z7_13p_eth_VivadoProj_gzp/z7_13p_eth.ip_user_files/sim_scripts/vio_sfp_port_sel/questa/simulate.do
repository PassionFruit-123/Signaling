onbreak {quit -f}
onerror {quit -f}

vsim -lib xil_defaultlib vio_sfp_port_sel_opt

do {wave.do}

view wave
view structure
view signals

do {vio_sfp_port_sel.udo}

run -all

quit -force
