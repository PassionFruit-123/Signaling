`timescale 1ns / 1ns
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/02/19 10:41:55
// Design Name: 
// Module Name: test_fifo_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module test_fifo_tb;
reg     ps_clk_50M;
reg     rst;
//reg     [31:0] din0;
reg            din_en0;
reg     [31:0] dout;
reg            ram_rd_out;
reg            fifo_rd_en;
wire            fifo_empty; 
wire            start_wr; 
wire  [31:0] fifo_dout;

initial begin
    #0      ps_clk_50M = 0;
            rst = 1;
            din_en0 = 0;
    #9      rst = 0;  
    #10020  din_en0 = 1;
    #128    din_en0 = 0;    

end


always #1     ps_clk_50M = ~ps_clk_50M;

always @(posedge ps_clk_50M or posedge rst)begin
    if(rst)begin
        dout <= 0;
    end
    else begin
        if(ram_rd_out)begin
            dout <= dout + 1; 
        end
        else begin
            dout <= 0;
        end         
    end
end      
    
fifo_generator_0 fifo_generator_0_inst0 (
  .rst(rst),        // input wire rst
  .wr_clk(ps_clk_50M),  // input wire wr_clk
  .rd_clk(ps_clk_50M),  // input wire rd_clk
  .din(dout),        // input wire [31 : 0] din
  .wr_en(ram_rd_out),    // input wire wr_en
  .rd_en(fifo_rd_en),    // input wire rd_en
  .dout(fifo_dout),      // output wire [31 : 0] dout
  .full(),      // output wire full
  .empty(fifo_empty)    // output wire empty
);  

reg [7:0]  ram_rd_out_t;
always @(posedge ps_clk_50M or posedge rst)begin
    if(rst)begin
        ram_rd_out_t <= 0;
        ram_rd_out <= 0;
    end
    else begin
        ram_rd_out_t <= {ram_rd_out_t[6:0],ram_rd_out};
        ram_rd_out <= din_en0;          
    end
end
 
assign  start_wr = (~ram_rd_out_t[1]) & (ram_rd_out_t[7]);   //negdege  


//*****************************************************
//**                  main code
//*****************************************************
//reg define
reg          start_wr_d0;
reg          start_wr_d1;

//wire define
wire         pos_start_wr;

assign pos_start_wr = ~start_wr_d1 & start_wr_d0; 
//延时两拍，采start_rd信号的上升沿
always @(posedge ps_clk_50M or posedge rst) begin
    if(rst) begin       
        start_wr_d0 <= 1'b0; 
        start_wr_d1 <= 1'b0; 
    end
    else begin        
        start_wr_d0 <= start_wr;   
        start_wr_d1 <= start_wr_d0;                
    end
end

//根据读开始信号,从RAM中读出数据
reg [3:0] state;
reg        wr_end;
reg [31:0] ram_addr;
reg [3:0]  ram_we;
reg        ram_en;
reg [31:0] ram_wr_data;
reg [31:0] wr_len;
localparam start_wr_addr = 0;
localparam  s0 = 4'd0,
            s1 = 4'd1,
            s2 = 4'd2,
            s3 = 4'd3,
            s4 = 4'd4,
            s5 = 4'd5,
            s6 = 4'd6,
            s7 = 4'd7,
            s8 = 4'd8,
            s9 = 4'd9;
always @(posedge ps_clk_50M or posedge rst) begin
    if(rst) begin
        state <= s0;
        fifo_rd_en <= 0;
        wr_len <= 0;
        wr_end <= 0;
    end
    else begin
        case(state)
            s0 : begin
                if(pos_start_wr)begin
                    state <=  s4;
                    fifo_rd_en <= 1;
                    wr_end <= 0;                        
                end
            end
            s4:begin
                state <=  s5;
            end
            s5:begin
				state <=  s6;
                ram_en <= 1'b1;
                ram_addr <= start_wr_addr ;
                ram_we <= 4'hf;
                ram_wr_data <= fifo_dout;					
			end
			s6:begin
                    ram_en <= 1'b1;
                    ram_addr <= ram_addr + 32'd4;
                    ram_we <= 4'hf;
                    ram_wr_data <= fifo_dout;                    
                if(fifo_empty)begin
                    fifo_rd_en <= 0;
                    state <= s7;
                end
                else begin
                    fifo_rd_en <= 1;
                end
            end			
			s7:begin
                    ram_en <= 1'b0;
                    ram_we <= 4'h0;
                    state <= s8;
					wr_end <= 1;
                    wr_len <= ram_addr - start_wr_addr + 4;
            end
            s8:begin
                state <= s0;
            end
                    
        endcase    
    end
end
  
endmodule
