onbreak {quit -force}
onerror {quit -force}

asim +access +r +m+vio_test -L xilinx_vip -L xpm -L xil_defaultlib -L xilinx_vip -L unisims_ver -L unimacro_ver -L secureip -O5 xil_defaultlib.vio_test xil_defaultlib.glbl

do {wave.do}

view wave
view structure

do {vio_test.udo}

run -all

endsim

quit -force
