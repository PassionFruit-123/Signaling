
`timescale 1 ns / 1 ps

	module pl_bram_rd_v1_0 #
	( 
		// Users to add parameters here

		// User parameters ends
		// Do not modify the parameters beyond this line


		// Parameters of Axi Slave Bus Interface S00_AXI
		parameter integer C_S00_AXI_DATA_WIDTH	= 32,
		parameter integer C_S00_AXI_ADDR_WIDTH	= 5
	)
	(
		// Users to add ports here
		input                start_wr     , //add
		input        [31:0]  start_wr_addr,
        input                fifo_empty   , 		
        output  wire         fifo_rd_en   ,			
        input                wr_data_en   , //add
        input        [31:0]  wr_data      , //add	
        output               wr_rdy       , //add	
        output               ram_rd_out   ,
        output               wr_end       ,	
		//
    	input        [15:0]  DelayCntMax,
        //RAM�˿�
        output wire          ram_clk    , //RAMʱ��
        input  wire  [31:0]  ram_rd_data, //RAM�ж���������
        output wire          ram_en     , //RAMʹ���ź�
        output wire  [31:0]  ram_addr   , //RAM��ַ
        output wire  [3:0]   ram_we     , //RAM��д�����ź�
        output wire  [31:0]  ram_wr_data, //RAMд����
        output wire          ram_rst    , //RAM��λ�ź�,�ߵ�ƽ��Ч
		// User ports ends
		// Do not modify the ports beyond this line


		// Ports of Axi Slave Bus Interface S00_AXI
		input wire  s00_axi_aclk,
		input wire  s00_axi_aresetn,
		input wire [C_S00_AXI_ADDR_WIDTH-1 : 0] s00_axi_awaddr,
		input wire [2 : 0] s00_axi_awprot,
		input wire  s00_axi_awvalid,
		output wire  s00_axi_awready,
		input wire [C_S00_AXI_DATA_WIDTH-1 : 0] s00_axi_wdata,
		input wire [(C_S00_AXI_DATA_WIDTH/8)-1 : 0] s00_axi_wstrb,
		input wire  s00_axi_wvalid,
		output wire  s00_axi_wready,
		output wire [1 : 0] s00_axi_bresp,
		output wire  s00_axi_bvalid,
		input wire  s00_axi_bready,
		input wire [C_S00_AXI_ADDR_WIDTH-1 : 0] s00_axi_araddr,
		input wire [2 : 0] s00_axi_arprot,
		input wire  s00_axi_arvalid,
		output wire  s00_axi_arready,
		output wire [C_S00_AXI_DATA_WIDTH-1 : 0] s00_axi_rdata,
		output wire [1 : 0] s00_axi_rresp,
		output wire  s00_axi_rvalid,
		input wire  s00_axi_rready
	);
// Instantiation of Axi Bus Interface S00_AXI
	pl_bram_rd_v1_0_S00_AXI # ( 
		.C_S_AXI_DATA_WIDTH(C_S00_AXI_DATA_WIDTH),
		.C_S_AXI_ADDR_WIDTH(C_S00_AXI_ADDR_WIDTH)
	) pl_bram_rd_v1_0_S00_AXI_inst (
        //RAM�˿�   
        .start_wr      (start_wr)    ,  //add  ,pulse
        .start_wr_addr (start_wr_addr),
        .fifo_empty    (fifo_empty)  ,
        .fifo_rd_en    (fifo_rd_en)  , 
        .wr_data_en    (wr_data_en)  , //add
        .wr_data       (wr_data)    , //add    
        .wr_rdy        (wr_rdy)    , 
        .ram_rd_out    (ram_rd_out), 
        .wr_end        (wr_end),    
                
		.DelayCntMax	(DelayCntMax),

        .ram_clk      (ram_clk    ),
        .ram_rd_data  (ram_rd_data),
        .ram_en       (ram_en     ),
        .ram_addr     (ram_addr   ),
        .ram_we       (ram_we     ),
        .ram_wr_data  (ram_wr_data),
        .ram_rst      (ram_rst    ),        	
		.S_AXI_ACLK(s00_axi_aclk),
		.S_AXI_ARESETN(s00_axi_aresetn),
		.S_AXI_AWADDR(s00_axi_awaddr),
		.S_AXI_AWPROT(s00_axi_awprot),
		.S_AXI_AWVALID(s00_axi_awvalid),
		.S_AXI_AWREADY(s00_axi_awready),
		.S_AXI_WDATA(s00_axi_wdata),
		.S_AXI_WSTRB(s00_axi_wstrb),
		.S_AXI_WVALID(s00_axi_wvalid),
		.S_AXI_WREADY(s00_axi_wready),
		.S_AXI_BRESP(s00_axi_bresp),
		.S_AXI_BVALID(s00_axi_bvalid),
		.S_AXI_BREADY(s00_axi_bready),
		.S_AXI_ARADDR(s00_axi_araddr),
		.S_AXI_ARPROT(s00_axi_arprot),
		.S_AXI_ARVALID(s00_axi_arvalid),
		.S_AXI_ARREADY(s00_axi_arready),
		.S_AXI_RDATA(s00_axi_rdata),
		.S_AXI_RRESP(s00_axi_rresp),
		.S_AXI_RVALID(s00_axi_rvalid),
		.S_AXI_RREADY(s00_axi_rready)
	);

	// Add user logic here

	// User logic ends

	endmodule
