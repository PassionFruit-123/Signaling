onbreak {quit -force}
onerror {quit -force}

asim +access +r +m+fifo_register_sfp_input_data -L xilinx_vip -L xpm -L fifo_generator_v13_2_5 -L xil_defaultlib -L xilinx_vip -L unisims_ver -L unimacro_ver -L secureip -O5 xil_defaultlib.fifo_register_sfp_input_data xil_defaultlib.glbl

do {wave.do}

view wave
view structure

do {fifo_register_sfp_input_data.udo}

run -all

endsim

quit -force
