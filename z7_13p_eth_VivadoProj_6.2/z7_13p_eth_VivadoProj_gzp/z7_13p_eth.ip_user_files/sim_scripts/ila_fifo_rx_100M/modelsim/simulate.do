onbreak {quit -f}
onerror {quit -f}

vsim -voptargs="+acc" -L xilinx_vip -L xpm -L xil_defaultlib -L xilinx_vip -L unisims_ver -L unimacro_ver -L secureip -lib xil_defaultlib xil_defaultlib.ila_fifo_rx_100M xil_defaultlib.glbl

do {wave.do}

view wave
view structure
view signals

do {ila_fifo_rx_100M.udo}

run -all

quit -force
