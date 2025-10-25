//****************************************Copyright (c)***********************************//
//原子哥在线教学平台：www.yuanzige.com
//技术支持：www.openedv.com
//淘宝店铺：http://openedv.taobao.com
//关注微信公众平台微信号："正点原子"，免费获取ZYNQ & FPGA & STM32 & LINUX资料。
//版权所有，盗版必究。
//Copyright(C) 正点原子 2018-2028
//All rights reserved
//----------------------------------------------------------------------------------------
// File name:           bram_rd
// Last modified Date:  2019/10/8 17:25:36
// Last Version:        V1.0
// Descriptions:        读BRAM模块
//----------------------------------------------------------------------------------------
// Created by:          正点原子
// Created date:        2019/10/8 17:25:36
// Version:             V1.0
// Descriptions:        The original version
//
//----------------------------------------------------------------------------------------
//****************************************************************************************//
 
module bram_rd(
    input                clk        , //时钟信号
    input                rst_n      , //复位信号
    input                start_rd   , //读开始信号
    input        [31:0]  start_rd_addr , //读开始地址  
    input        [31:0]  rd_len     , //读数据的长度
    input                start_wr   ,  //add  ,pulse
    input                fifo_empty ,
    output  reg          fifo_rd_en ,
    input        [31:0]  start_wr_addr , //写开始地址 ,add 
    output reg   [31:0]  wr_len     , //写数据的长度 .add
    output reg           wr_end     , //add 
    input                wr_data_en , //add,unused
    input        [31:0]  wr_data    , //add
    //
    input        [15:0]  DelayCntMax,
    //RAM端口
    output               ram_clk    , //RAM时钟
    input        [31:0]  ram_rd_data, //RAM中读出的数据
    output  reg          ram_rd_out ,
    output  reg          ram_en     , //RAM使能信号
    output  reg  [31:0]  ram_addr   , //RAM地址
    output  reg  [3:0]   ram_we     , //RAM读写控制信号
    output  reg  [31:0]  ram_wr_data, //RAM写数据
    output               ram_rst    ,  //RAM复位信号,高电平有效
    output  reg          wr_rdy        //add
);

//reg define
reg          start_rd_d0;
reg          start_rd_d1;
reg          start_wr_d0;
reg          start_wr_d1;

//wire define
wire         pos_start_rd;
wire         pos_start_wr;
reg          ram_rd_out_t;

//*****************************************************
//**                  main code
//*****************************************************

assign  ram_rst = 1'b0;
assign  ram_clk = clk ;
assign pos_start_rd = ~start_rd_d1 & start_rd_d0;
assign pos_start_wr = ~start_wr_d1 & start_wr_d0; 
//延时两拍，采start_rd信号的上升沿
always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
        start_rd_d0 <= 1'b0;   
        start_rd_d1 <= 1'b0; 
        
        start_wr_d0 <= 1'b0; 
        start_wr_d1 <= 1'b0; 
    end
    else begin
        start_rd_d0 <= start_rd;   
        start_rd_d1 <= start_rd_d0;
        
        start_wr_d0 <= start_wr;   
        start_wr_d1 <= start_wr_d0;                
    end
end

//根据读开始信号,从RAM中读出数据
reg [3:0] state;
reg [15:0] delay_cnt;
localparam  s0  = 4'd0 ,
            s1  = 4'd1 ,
            s2  = 4'd2 ,
            s3  = 4'd3 ,
            s4  = 4'd4 ,
            s5  = 4'd5 ,
            s6  = 4'd6 ,
            s7  = 4'd7 ,
            s8  = 4'd8 ,
            s9  = 4'd9 ,
            s10 = 4'd10,
            s11 = 4'd11,
            s12 = 4'd12,
            s13 = 4'd13,
            s14 = 4'd14,
            s15 = 4'd15 ;
always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
        state <= s0;
        ram_en <= 1'b0;
        ram_addr <= 32'd0;
        ram_we <= 4'd0;
        ram_wr_data <= 0;
        wr_len <= 0;
        wr_rdy <= 1;
        fifo_rd_en <= 0;
        ram_rd_out_t <= 0;
        ram_rd_out <= 0;
	    wr_end <= 0;
	    delay_cnt <= 0;
    end
    else begin
        ram_rd_out <= ram_rd_out_t;
        case(state)
            s0 : begin
                if(pos_start_rd) begin   //read
                    ram_en <= 1'b1;
                    ram_rd_out_t <= 1;
                    ram_addr <= start_rd_addr;
                    state <=  s1;
                    wr_rdy <= 0;
                end
                else if(pos_start_wr)begin
                    state <=  s4;    
                    fifo_rd_en <= 1; 
                    wr_end <= 0;                
                end
            end
            s1 : begin
                if(ram_addr - start_rd_addr == rd_len - 4) begin  //数据读完
                    ram_en <= 1'b0;
                    ram_rd_out_t <= 0;
                    state <=  s2;
                end
                else
                    ram_addr <= ram_addr + 32'd4;              //地址累加4
            end
            s2 : begin
                ram_addr <= 32'd0; 
                wr_rdy <= 1;
                state <= s0;
            end
            
            s4:begin
                state <=  s5;
            end
            s5:begin
				state <=  s6;
                ram_en <= 1'b1;
                ram_addr <= start_wr_addr ;
                ram_we <= 4'hf;
                ram_wr_data <= wr_data;					
			end
			s6:begin
                ram_en <= 1'b1;
                ram_addr <= ram_addr + 32'd4;
                ram_we <= 4'hf;
                ram_wr_data <= wr_data;                    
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
                if(delay_cnt == DelayCntMax)begin // 16'd6000  16'd2000 DelayCntMax
                    state <= s0;
                    delay_cnt <= 0;
                    wr_end <= 0;
                end
                else begin
                    delay_cnt <= delay_cnt + 1;
                end
            end
                    
        endcase    
    end
end

endmodule
