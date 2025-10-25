onbreak {quit -force}
onerror {quit -force}

asim +access +r +m+fifo_13p_data_cross_clk -L xilinx_vip -L xpm -L fifo_generator_v13_2_5 -L xil_defaultlib -L xilinx_vip -L unisims_ver -L unimacro_ver -L secureip -O5 xil_defaultlib.fifo_13p_data_cross_clk xil_defaultlib.glbl

do {wave.do}

view wave
view structure

do {fifo_13p_data_cross_clk.udo}

run -all

endsim

quit -force
