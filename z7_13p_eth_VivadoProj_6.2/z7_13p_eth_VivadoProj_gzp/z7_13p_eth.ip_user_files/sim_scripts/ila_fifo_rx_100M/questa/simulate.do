onbreak {quit -f}
onerror {quit -f}

vsim -lib xil_defaultlib ila_fifo_rx_100M_opt

do {wave.do}

view wave
view structure
view signals

do {ila_fifo_rx_100M.udo}

run -all

quit -force
