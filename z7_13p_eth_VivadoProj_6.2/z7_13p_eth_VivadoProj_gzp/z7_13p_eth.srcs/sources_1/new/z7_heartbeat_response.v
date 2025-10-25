`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/09/08 20:37:04
// Design Name: 
// Module Name: z7_heartbeat_response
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


module z7_heartbeat_response(
    input           i_rst               ,
    input           i_clk               ,
    input           i_net_frame_type_en ,
    input [15:0]    iv_net_frame_type   ,
    input           sfp_uplink_data_en  ,
    input           sfp_downlink_data_en,

    output reg      heartbeat_response_en,
    output reg [7:0]heaerbeat_response_data
    );

    parameter [15:0] WORK_TEMPERATURE   = 16'd0;
    parameter [15:0] Z7_VERSION         = 16'h6300;
    parameter [15:0] HEARTBEAT_FRMTYPE  = 16'h0101; // z7 uplink/downlink heartbeat frametype
    parameter [31:0] SYNC_HEAD          = 32'h1AB24CD8;  
    parameter [31:0] HEARTBEAT_FRMLEN   = 32'h0000002C; // 48B-4B
    parameter [ 7:0] DEST_ID            = 8'h81;
    parameter [ 7:0] SRC_ID             = 8'h01;   
    parameter [31:0] RESERVED_BYTE_BUSY = 32'hFFFFFFFF;
    parameter [31:0] RESERVED_BYTE_FREE = 32'd0;
    parameter [15:0] CRC_BYTE           = 16'd0;     

    reg [31:0] uplink_cnt;
    reg [31:0] downlink_cnt;
    reg [ 7:0] frame_cnt;
    reg [32:0] frame_seq;

    reg sfp_uplink_data_en_d1;
    reg sfp_downlink_data_en_d1;

    always @(posedge i_clk) begin
        sfp_uplink_data_en_d1   <= sfp_uplink_data_en;
        sfp_downlink_data_en_d1 <= sfp_downlink_data_en;
    end

    always @(posedge i_clk or posedge i_rst) begin
    if (i_rst) begin
        uplink_cnt   <= 16'd0;
        downlink_cnt <= 16'd0;
    end
    else begin
        if (sfp_uplink_data_en && (!sfp_uplink_data_en_d1))
            uplink_cnt   <= uplink_cnt + 1;
        if (sfp_downlink_data_en && (!sfp_downlink_data_en_d1))
            downlink_cnt <= downlink_cnt + 1;
    end
    end

    reg [31:0] TMP_Uplink_Cnt;
    reg [31:0] TMP_Downlink_Cnt;
    always @(posedge i_clk or posedge i_rst) begin
    if (i_rst) begin
        TMP_Uplink_Cnt   <= 16'd0;
        TMP_Downlink_Cnt <= 16'd0;
    end
    else begin
        if (i_net_frame_type_en && (iv_net_frame_type == HEARTBEAT_FRMTYPE))
        TMP_Uplink_Cnt   <= uplink_cnt  ;
        TMP_Downlink_Cnt <= downlink_cnt;
    end
    end

    always @(posedge i_clk or posedge i_rst) begin
    if (i_rst) begin
        frame_cnt <= 8'd0;
        frame_seq <= 32'd0;
    end
    else begin
        if (i_net_frame_type_en && (iv_net_frame_type == HEARTBEAT_FRMTYPE))
            frame_cnt <= 8'd1;
        else if (frame_cnt > 0 && frame_cnt <= HEARTBEAT_FRMLEN + 4 )
            frame_cnt <= frame_cnt + 1;
        if (i_net_frame_type_en && (iv_net_frame_type == HEARTBEAT_FRMTYPE))
            frame_seq <= frame_seq + 1;
        end
    end

    always @(posedge i_clk or posedge i_rst) begin
    if (i_rst) begin
        heartbeat_response_en   <= 1'd0;
        heaerbeat_response_data <= 8'd0;
    end
    else begin
        case (frame_cnt) 
            8'd1  : heaerbeat_response_data <= SYNC_HEAD[31:24];
            8'd2  : heaerbeat_response_data <= SYNC_HEAD[23:16];
            8'd3  : heaerbeat_response_data <= SYNC_HEAD[15:8 ];
            8'd4  : heaerbeat_response_data <= SYNC_HEAD[ 7:0 ];
            8'd5  : heaerbeat_response_data <= HEARTBEAT_FRMLEN[31:24];
            8'd6  : heaerbeat_response_data <= HEARTBEAT_FRMLEN[23:16];
            8'd7  : heaerbeat_response_data <= HEARTBEAT_FRMLEN[15:8 ];
            8'd8  : heaerbeat_response_data <= HEARTBEAT_FRMLEN[ 7:0 ];
            8'd9  : heaerbeat_response_data <= HEARTBEAT_FRMTYPE[15:8 ];
            8'd10 : heaerbeat_response_data <= HEARTBEAT_FRMTYPE[ 7:0 ];
            8'd11 : heaerbeat_response_data <= frame_seq[31:24];
            8'd12 : heaerbeat_response_data <= frame_seq[23:16];
            8'd13 : heaerbeat_response_data <= frame_seq[15:8 ];
            8'd14 : heaerbeat_response_data <= frame_seq[ 7:0 ];
            8'd15 : heaerbeat_response_data <= DEST_ID;
            8'd16 : heaerbeat_response_data <= SRC_ID;
            8'd17 : heaerbeat_response_data <= RESERVED_BYTE_FREE[31:24];
            8'd18 : heaerbeat_response_data <= RESERVED_BYTE_FREE[23:16];
            8'd19 : heaerbeat_response_data <= RESERVED_BYTE_FREE[15:8 ];
            8'd20 : heaerbeat_response_data <= RESERVED_BYTE_FREE[ 7:0 ];
            8'd21 : heaerbeat_response_data <= WORK_TEMPERATURE[15:8 ];
            8'd22 : heaerbeat_response_data <= WORK_TEMPERATURE[ 7:0 ];
            8'd23 : heaerbeat_response_data <= Z7_VERSION[15:8 ];
            8'd24 : heaerbeat_response_data <= Z7_VERSION[ 7:0 ];
            8'd25 : heaerbeat_response_data <= TMP_Uplink_Cnt[31:24];
            8'd26 : heaerbeat_response_data <= TMP_Uplink_Cnt[23:16];
            8'd27 : heaerbeat_response_data <= TMP_Uplink_Cnt[15:8 ];
            8'd28 : heaerbeat_response_data <= TMP_Uplink_Cnt[ 7:0 ];
            8'd29 : heaerbeat_response_data <= TMP_Downlink_Cnt[31:24];
            8'd30 : heaerbeat_response_data <= TMP_Downlink_Cnt[23:16];
            8'd31 : heaerbeat_response_data <= TMP_Downlink_Cnt[15:8 ];
            8'd32 : heaerbeat_response_data <= TMP_Downlink_Cnt[ 7:0 ];
            // B33~B46 Reserved
            8'd47 : heaerbeat_response_data <= CRC_BYTE[15:8 ];
            8'd48 : heaerbeat_response_data <= CRC_BYTE[ 7:0 ];
            default : heaerbeat_response_data <= 8'd0;
        endcase
        heartbeat_response_en <= (frame_cnt > 0 && frame_cnt <= 48)? 1'd1:1'd0;
    end
    end

endmodule
