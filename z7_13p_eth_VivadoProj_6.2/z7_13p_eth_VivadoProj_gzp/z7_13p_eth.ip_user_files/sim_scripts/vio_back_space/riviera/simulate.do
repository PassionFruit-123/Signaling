onbreak {quit -force}
onerror {quit -force}

asim +access +r +m+vio_back_space -L xilinx_vip -L xpm -L xil_defaultlib -L xilinx_vip -L unisims_ver -L unimacro_ver -L secureip -O5 xil_defaultlib.vio_back_space xil_defaultlib.glbl

do {wave.do}

view wave
view structure

do {vio_back_space.udo}

run -all

endsim

quit -force
