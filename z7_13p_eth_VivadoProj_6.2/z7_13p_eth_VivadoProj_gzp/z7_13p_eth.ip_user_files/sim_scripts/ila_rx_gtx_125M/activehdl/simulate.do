onbreak {quit -force}
onerror {quit -force}

asim +access +r +m+ila_rx_gtx_125M -L xilinx_vip -L xpm -L xil_defaultlib -L xilinx_vip -L unisims_ver -L unimacro_ver -L secureip -O5 xil_defaultlib.ila_rx_gtx_125M xil_defaultlib.glbl

do {wave.do}

view wave
view structure

do {ila_rx_gtx_125M.udo}

run -all

endsim

quit -force
