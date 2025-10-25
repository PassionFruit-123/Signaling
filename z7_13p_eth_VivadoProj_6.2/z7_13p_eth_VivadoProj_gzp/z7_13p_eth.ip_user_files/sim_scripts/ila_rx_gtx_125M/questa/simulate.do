onbreak {quit -f}
onerror {quit -f}

vsim -lib xil_defaultlib ila_rx_gtx_125M_opt

do {wave.do}

view wave
view structure
view signals

do {ila_rx_gtx_125M.udo}

run -all

quit -force
