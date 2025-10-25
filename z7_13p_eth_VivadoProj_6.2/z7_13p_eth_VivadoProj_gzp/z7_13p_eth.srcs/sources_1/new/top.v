`timescale 1ns / 1ps
`define DLY #1
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/12/24 13:14:12
// Design Name: 
// Module Name: top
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
(* DowngradeIPIdentifiedWarnings="yes" *)
//***********************************Entity Declaration************************
(* CORE_GENERATION_INFO = "gtx_core0,gtwizard_v3_6_8,{protocol_file=Start_from_scratch}" *)

module top#
(
    parameter EXAMPLE_CONFIG_INDEPENDENT_LANES     =   1,//configuration for frame gen and check
    parameter EXAMPLE_LANE_WITH_START_CHAR         =   0,         // specifies lane with unique start frame char
    parameter EXAMPLE_WORDS_IN_BRAM                =   512,       // specifies amount of data in BRAM
    parameter EXAMPLE_SIM_GTRESET_SPEEDUP          =   "TRUE",    // simulation setting for GT SecureIP model
    parameter EXAMPLE_USE_CHIPSCOPE                =   0,         // Set to 1 to use Chipscope to drive resets
    parameter STABLE_CLOCK_PERIOD                  = 10
)
(  

    //  �ο�ʱ��50M
    input           FPGA_CLK_50MHz      ,
    input   [04:00] VPX_GA              ,
    output  [04:01] SOC_PL_LED          ,    
                                            
    //  ��Դ����                            
    output          PWR_EN_CLK          ,

    output          PWR_EN_F_C0V85      ,    
    output          PWR_EN_F_X1V8       ,
    output          PWR_EN_F_M0V9       ,
    output          PWR_EN_F_M1V2       ,
    output          PWR_EN_F_X1V2       ,

    //  XCVU13P�ӿ�
    output          FPGA_CFG_DONE       ,
    output          FPGA_CFG_nINIT      ,
    output          FPGA_CFG_nPROG      ,
    output          SOC_FPGA_ISP_SEL    ,
//--------------sysclk-----------------------------------------------
//    input                               sysclk_p            ,        
//    input                               sysclk_n            ,                   
//---------------system ps-----------------------------------------
    inout   [14:0]  DDR_addr            ,
    inout   [ 2:0]  DDR_ba              ,
    inout           DDR_cas_n           ,
    inout           DDR_ck_n            ,
    inout           DDR_ck_p            ,
    inout           DDR_cke             ,
    inout           DDR_cs_n            ,
    inout   [ 3:0]  DDR_dm              ,
    inout   [31:0]  DDR_dq              ,
    inout   [ 3:0]  DDR_dqs_n           ,
    inout   [ 3:0]  DDR_dqs_p           ,
    inout           DDR_odt             ,
    inout           DDR_ras_n           ,
    inout           DDR_reset_n         ,
    inout           DDR_we_n            ,
    inout           FIXED_IO_ddr_vrn    ,
    inout           FIXED_IO_ddr_vrp    ,
    inout   [53:0]  FIXED_IO_mio        ,
    inout           FIXED_IO_ps_clk     ,
    inout           FIXED_IO_ps_porb    ,
    inout           FIXED_IO_ps_srstb   ,     

    // LVDS �������?
    input           RST_FROM_13P        ,
    inout  [17:0]   TX_LVDS_13P_P       , // Z7 TO 13P
    inout  [17:0]   TX_LVDS_13P_N       ,
    inout  [17:0]   RX_LVDS_13P_P       , // 13P TO Z7
    inout  [17:0]   RX_LVDS_13P_N       ,
    
    inout           TX_LVDS_13P_CLK_P   , // Z7 TO 13P Accompanying Clock
    inout           TX_LVDS_13P_CLK_N   ,
    inout           RX_LVDS_13P_CLK_P   , // 13P TO Z7 Accompanying Clock
    inout           RX_LVDS_13P_CLK_N   ,

    //����������
    input  wire         Q0_CLK1_GTREFCLK_PAD_N_IN,//gth�ο�ʱ��125M
    input  wire         Q0_CLK1_GTREFCLK_PAD_P_IN,
    input  wire [3:0]   RXN_IN          , //��������
    input  wire [3:0]   RXP_IN          , //��������
    output wire [3:0]   TXN_OUT         , //��������
    output wire [3:0]   TXP_OUT           //��������

    //---------------------------------------------------------------
    );



///////////////////////////////////////////////////////////////////////////////  
    ///// CLOCK GENERATE /////
///////////////////////////////////////////////////////////////////////////////   
    wire    ps_locked;
    wire    ps_clk_50M;  
    wire    rst;
    
    wire    cfg_clk_10;
    wire    clk_in_pll;
    
    wire    locked; 

    reg [31:0] powerOnCnt;
    reg powerOnRst;
    always @(posedge clk_in_pll) begin
        if(powerOnCnt < 150000000) begin
           powerOnCnt <= powerOnCnt +1;
           powerOnRst <= 1'b1;     
           end    
        else                           
           powerOnRst <= 1'b0;                               
    end 
                   
    reg     RST_FROM_13P_d1;
    reg     RST_FROM_13P_d2;
                   
    clk_cfg pl_clk_cfg
    (
        // Clock out ports
        .clk_out1       (clk_in_pll     ),  // output clk_out1 : 100MHz
        .clk_out2       (               ),  // output clk_out2 : 50MHz
        .clk_out3       (               ),  // output clk_out3 : 20MHz
        .clk_out4       (cfg_clk_10     ),  // output clk_out4 : 10MHz
        // Status and control signals       
        .reset          (1'b0           ),  // input reset
        .locked         (locked         ),  // output locked
        // Clock in ports                   
        .clk_in         (FPGA_CLK_50MHz)    // input clk_in 
    );        
    
    clk_wiz_0  clk_wiz_0_inst0(
        .clk_out1(),
        .clk_out2(),
        .clk_out3(),
        .locked(ps_locked),
    //    .clk_in1_p(sysclk_p),
    //    .clk_in1_n(sysclk_n)
        .clk_in1(ps_clk_50M)      // input clk_in1
    );

    vio_test vio_test_inst2(
        .clk        (clk_in_pll),
        .probe_out0 (vio_rst_net)
    );

    wire system_reset;
    wire host_machine_rst;

    always @(posedge clk_in_pll)begin
        RST_FROM_13P_d1 <= vio_rst_net || powerOnRst || system_reset; // || RST_FROM_13P
        RST_FROM_13P_d2 <= RST_FROM_13P_d1;
    end
    
    assign  rst =   ~ps_locked ;

///////////////////////////////////////////////////////////////////////////////  
    ///// SYSTEM PS /////
///////////////////////////////////////////////////////////////////////////////  

    wire [0:0]  GPIO_tri_i_0;
    wire [1:1]  GPIO_tri_i_1;
    wire [0:0]  GPIO_tri_io_0;
    wire [1:1]  GPIO_tri_io_1;
    wire [0:0]  GPIO_tri_o_0;
    wire [1:1]  GPIO_tri_o_1;
    wire [0:0]  GPIO_tri_t_0;
    wire [1:1]  GPIO_tri_t_1;

    wire [31:0] dout;
    wire        ram_rd_out;
    wire        ram_en;
    wire        start_wr;
    wire [31:0] wr_data;
    wire        wr_rdy;  
    
    wire        fifo_rd_en;
    wire        fifo_full;
    wire        fifo_empty;
    wire        fifo100_empty;
    wire [31:0] fifo_dout;
    
    wire        net_to_lvds_en  ;
    wire [7:0]  net_to_lvds_data;
    
    wire        lvds_start_wr;
    
    //  IOBUF GPIO_tri_iobuf_0(
    //        .I          (GPIO_tri_o_0   ),
    //        .IO         (GPIO_tri_io[0] ),
    //        .O          (GPIO_tri_i_0   ),
    //        .T          (GPIO_tri_t_0   )
    //  );
    //  IOBUF GPIO_tri_iobuf_1(
    //        .I          (GPIO_tri_o_1   ),
    //        .IO         (GPIO_tri_io[1] ),
    //        .O          (GPIO_tri_i_1   ),
    //        .T          (GPIO_tri_t_1   )
    //  );   

    system system_inst0(                                     
        .DDR_addr(DDR_addr),
        .DDR_ba(DDR_ba),
        .DDR_cas_n(DDR_cas_n),
        .DDR_ck_n(DDR_ck_n),
        .DDR_ck_p(DDR_ck_p),
        .DDR_cke(DDR_cke),
        .DDR_cs_n(DDR_cs_n),
        .DDR_dm(DDR_dm),
        .DDR_dq(DDR_dq),
        .DDR_dqs_n(DDR_dqs_n),
        .DDR_dqs_p(DDR_dqs_p),
        .DDR_odt(DDR_odt),
        .DDR_ras_n(DDR_ras_n),
        .DDR_reset_n(DDR_reset_n),
        .DDR_we_n(DDR_we_n),
        .FCLK_CLK(ps_clk_50M),
        .FCLK_RESET0_N(),
        .FIXED_IO_ddr_vrn(FIXED_IO_ddr_vrn),
        .FIXED_IO_ddr_vrp(FIXED_IO_ddr_vrp),
        .FIXED_IO_mio(FIXED_IO_mio),
        .FIXED_IO_ps_clk(FIXED_IO_ps_clk),
        .FIXED_IO_ps_porb(FIXED_IO_ps_porb),
        .FIXED_IO_ps_srstb(FIXED_IO_ps_srstb),
        .GPIO_tri_i({GPIO_tri_i_1,GPIO_tri_i_0}),
        .GPIO_tri_o({GPIO_tri_o_1,GPIO_tri_o_0}),
        .GPIO_tri_t({GPIO_tri_t_1,GPIO_tri_t_0}),
        .dout(dout),                // output : ps ram out data for fifo1
        .ram_rd_out(ram_rd_out),    // output : ps ram out data en
        .fifo_empty(fifo_empty),    // input  : fifo2 empty signal, control ram stop reading data 
        .fifo_rd_en(fifo_rd_en),    // output : control ps read fifo2 data
        .ram_en(ram_en),
        .wr_end(wr_end),
        .start_wr(lvds_start_wr),   // input  : start flag, control ps ram start read fifo2 data 
        .start_wr_addr(32'h0), 
        .wr_data({fifo_dout[7:0],fifo_dout[15:8],fifo_dout[23:16],fifo_dout[31:24]}), // input  : ps ram read fifo2 data     
        .wr_data_en(),  
        .wr_rdy(wr_rdy)                    
        ); 

    ///////////////////////////////////////////////////////////////////////////////
                ////// 50M CLK              100M CLK //////
                //////  |PS|  -->  FIFO1  -->  LVDS  //////
                //////  |PS|  <--  FIFO2  <--  LVDS  //////
    ///////////////////////////////////////////////////////////////////////////////

    // catch ps ram inout signals
    ila_0 ila_0_inst0 (
        .clk    (ps_clk_50M), // input wire clk
        .probe0 ({fifo100_empty,wr_end,ram_rd_out,ram_en,lvds_start_wr,wr_rdy,fifo_empty,fifo_rd_en}), // input wire [7:0]  probe0  
        .probe1 (dout),      // ps ram output data
        .probe2 (fifo_dout)  // ps ram input data
    );

    ///////////////////////////////////////////////////////////////////////////////

    // ps net data cross clock domain to lvds
    fifo_generator_lvds_net fifo_generator_net_to_lvds_inst0 ( 
        .wr_clk (ps_clk_50M     ),
        .wr_rst (wr_rst         ),
        .rd_clk (clk_in_pll     ),
        .rd_rst (~locked        ),
        .din    ({dout[7:0],dout[15:8],dout[23:16],dout[31:24]}), // ps output data
        .wr_en  (ram_rd_out     ), // ps output data enable
        .rd_en  (~fifo100_empty ), 
        .valid  (net_to_lvds_en ), 
        .dout   (net_to_lvds_data),
        .empty  (fifo100_empty  ) 
    );  
 
    wire [2:0]  error_flag;
    wire        vio_rst,start;
    reg [31:0]  cnt;

    ///////////////////////////////////////////////////////////////////////////////

    // test net port transmission rate
    z7_net_data_check z7_net_data_check_inst0 ( 
        .i_clk              (clk_in_pll         ),
        .i_rst              (~locked || RST_FROM_13P_d2 ),
        .i_net_data_en      (net_to_lvds_en     ),
        .iv_net_data        (net_to_lvds_data   ),
        .ov_error_flag      (error_flag)
    );
 
    ila_lvds_net_in2 ila_lvds_net_in_i0 (
        .clk    (clk_in_pll         ), // input wire clk
        .probe0 (net_to_lvds_en     ), // input wire [7:0] ?probe0 ?
        .probe1 (net_to_lvds_data   ), // input wire [31:0] ?probe
        .probe2 (error_flag         )  // input wire [31:0] ?probe
    );

    ///////////////////////////////////////////////////////////////////////////////
    

    wire        lvds_clk_out;  // clock from 13p
    wire [17:0] lvds_data_out; // data from 13p

    wire        lvds_to_net_en;
    wire [7:0]  lvds_to_net_data;

    // assign   lvds_to_net_en      = lvds_data_out[8];
    // assign   lvds_to_net_data    = lvds_data_out[7:0];

    reg         lvds_to_net_en_d1; 
    reg         lvds_to_net_en_d2;
    reg         lvds_to_net_en_d3;
    reg         lvds_to_net_en_d4;
    reg         lvds_to_net_en_d5;
    reg         lvds_to_net_en_neg;
    reg         lvds_to_net_en_neg_d1;
    reg         lvds_to_net_en_neg_d2;
    reg         lvds_to_net_en_neg_d3;

    ///////////////////////////////////////////////////////////////////////////////

    // ps start-write signal generate
    always @(posedge clk_in_pll or posedge RST_FROM_13P_d2)begin
        if(RST_FROM_13P_d2)begin
            lvds_to_net_en_d1 <= 0;
            lvds_to_net_en_d2 <= 0;
            lvds_to_net_en_d3 <= 0;
            lvds_to_net_en_d4 <= 0;
            lvds_to_net_en_d5 <= 0;
            lvds_to_net_en_neg <= 0;
        end
        else begin
            lvds_to_net_en_d1 <= lvds_to_net_en;  
            lvds_to_net_en_d2 <= lvds_to_net_en_d1;  
            lvds_to_net_en_d3 <= lvds_to_net_en_d2;  
            lvds_to_net_en_d4 <= lvds_to_net_en_d3;  
            lvds_to_net_en_d5 <= lvds_to_net_en_d4;  
            if(lvds_to_net_en == 0 && lvds_to_net_en_d5 == 1)
                lvds_to_net_en_neg <= 1;
            else
                lvds_to_net_en_neg <= 0;
        end
    end

    always @(posedge ps_clk_50M or posedge RST_FROM_13P_d2)begin
        if(RST_FROM_13P_d2)begin
            lvds_to_net_en_neg_d1 <= 0;
            lvds_to_net_en_neg_d2 <= 0;
            lvds_to_net_en_neg_d3 <= 0;
        end
        else begin
            lvds_to_net_en_neg_d1 <= lvds_to_net_en_neg;
            lvds_to_net_en_neg_d2 <= lvds_to_net_en_neg_d1;
            lvds_to_net_en_neg_d3 <= lvds_to_net_en_neg_d2;
        end
    end

    assign lvds_start_wr = lvds_to_net_en_neg_d2 & (~lvds_to_net_en_neg_d3);

    ///////////////////////////////////////////////////////////////////////////////

    ila_to_net_data inst_ila_to_net_data(
        .clk    (clk_in_pll         ), // input wire clk
        .probe0 (lvds_to_net_en     ), // input wire [0:0]  probe0  
        .probe1 (lvds_to_net_data   )  // input wire [7:0]  probe1  
    );

    // lvds to net data cross clock domain 
    fifo_generator_lvds_to_net fifo_generator_lvds_to_net_inst0 (
        .rst    (RST_FROM_13P_d2    ),  
        .wr_clk (clk_in_pll         ), 
        .rd_clk (ps_clk_50M         ),   
        .din    (lvds_to_net_data   ), // 13p net data
        .wr_en  (lvds_to_net_en     ), // 13p net data en
        .rd_en  (fifo_rd_en         ), // controlled by ps
        .dout   (fifo_dout          ), // controlled by ps
        .full   (fifo_full          ),         
        .empty  (fifo_empty         )    
    );  

    ///////////////////////////////////////////////////////////////////////////////
 




///////////////////////////////////////////////////////////////////////////////  
    ///// OPTICAL PORT PROCESSING /////
/////////////////////////////////////////////////////////////////////////////// 



/******************************************************************************* 
    XC7V690-1/2 �ϵ缰��λ����                                                      
*******************************************************************************/ 
    reg  [27:00] clk_count_reg  = 0         ;
    reg  [6:1]   f_pwr_ctl_reg  = 0         ;
    reg  [4:0]   id_delay_reg   = 0         ;
        
        
    assign  FPGA_CFG_DONE       = 1'bz      ;               
    assign  FPGA_CFG_nINIT      = 1'bz      ;                          
    assign  SOC_FPGA_ISP_SEL    = 1'b0      ;             
    assign  FPGA_CFG_nPROG      = f_pwr_ctl_reg[6] ;    
        
    assign  PWR_EN_CLK          = 1'b1      ; 
                              
    assign  PWR_EN_F_C0V85      = f_pwr_ctl_reg[1] ; 
    assign  PWR_EN_F_X1V8       = f_pwr_ctl_reg[2] ;
    assign  PWR_EN_F_M0V9       = f_pwr_ctl_reg[3] ;
    assign  PWR_EN_F_M1V2       = f_pwr_ctl_reg[4] ;
    assign  PWR_EN_F_X1V2       = f_pwr_ctl_reg[5] ;
    
    reg     optical_port_LED  ;
    reg     net_port_LED      ;
    reg     downlink_data_LED ;
    reg     uplink_data_LED   ;

    assign  SOC_PL_LED[1]       = optical_port_LED ; 
    assign  SOC_PL_LED[2]       = net_port_LED     ; 
    assign  SOC_PL_LED[3]       = downlink_data_LED; 
    assign  SOC_PL_LED[4]       = uplink_data_LED  ; 

    always @(posedge cfg_clk_10) begin
        if(VPX_GA[4:0] == 5'b11111) 
            id_delay_reg[4:0] <= 5'b0;
        else    
            id_delay_reg[4:0] <= VPX_GA[4:0];
    end                   
         
    always @(posedge cfg_clk_10) begin
        if(~locked) begin
            clk_count_reg       <= 27'b0    ;
            f_pwr_ctl_reg      <= 7'b0     ;   
        end
        else begin
            if(~&clk_count_reg)
                clk_count_reg   <= clk_count_reg + 1    ;
            if(clk_count_reg[27:23] == id_delay_reg[4:0]) begin
                if(clk_count_reg[22:16] == 1)
                begin
                    f_pwr_ctl_reg[1] <= 1'b1; 
                    f_pwr_ctl_reg[6] <= 1'b1;  
                end 
                else if(clk_count_reg[22:16] == 2)
                    f_pwr_ctl_reg[2] <= 1'b1;                    
                else if(clk_count_reg[22:16] == 3)
                    f_pwr_ctl_reg[3] <= 1'b1;                   
                else if(clk_count_reg[22:16] == 4)
                    f_pwr_ctl_reg[4] <= 1'b1;    
                else if(clk_count_reg[22:16] == 5)
                begin
                    f_pwr_ctl_reg[5] <= 1'b1;   
                    f_pwr_ctl_reg[6] <= 1'b0;  
                end                    
                else if(clk_count_reg[22:16] == 16)
                    f_pwr_ctl_reg[6] <= 1'b1;                                         
            end
        end
    end
    
    wire io_rst;
    
    ///////////////////////////////////////////////////
    reg [75:0] locked_shift;
    always @(posedge clk_in_pll or negedge locked)begin
        if(~locked) begin
            locked_shift <='d0;
        end
        else begin
            locked_shift <= {locked_shift[74:0],locked};
        end
    end

    assign io_rst = ~locked_shift[75];    

    // reg [31:0] powerOnCnt;
    // reg powerOnRst;
    //     always @(posedge clk_in_pll) begin
    //         if(powerOnCnt < 150000000) begin
    //            powerOnCnt <= powerOnCnt +1;
    //            powerOnRst <= 1'b1;     
    //            end    
    //         else                           
    //            powerOnRst <= 1'b0;                               
    //     end 
    
    wire gtx_bitrate_wire;
    reg [31:0]gtx_bitrate;
    reg gtx_bitrate_en;
    wire [31:0]gtx_bitrate_0;   
    wire [31:0]gtx_bitrate_1;    
    wire [31:0]gtx_bitrate_2;    
    wire [31:0]gtx_bitrate_3;   
    wire gtx_bitrate_0_en; 
    wire gtx_bitrate_1_en; 
    wire gtx_bitrate_2_en; 
    wire gtx_bitrate_3_en;   
    
    
    

//��ڲ���?
    wire soft_reset_i;
    (*mark_debug = "TRUE" *) wire soft_reset_vio_i;

//************************** Register Declarations ****************************

    wire            gt_txfsmresetdone_i;
    wire            gt_rxfsmresetdone_i;
    (* ASYNC_REG = "TRUE" *)reg             gt_txfsmresetdone_r;
    (* ASYNC_REG = "TRUE" *)reg             gt_txfsmresetdone_r2;
    wire            gt0_txfsmresetdone_i;
    wire            gt0_rxfsmresetdone_i;
    (* ASYNC_REG = "TRUE" *)reg             gt0_txfsmresetdone_r;
    (* ASYNC_REG = "TRUE" *)reg             gt0_txfsmresetdone_r2;
    (* ASYNC_REG = "TRUE" *)reg             gt0_rxfsmresetdone_r;
    (* ASYNC_REG = "TRUE" *)reg             gt0_rxfsmresetdone_r2;
    (* ASYNC_REG = "TRUE" *)reg             gt0_rxresetdone_r;
    (* ASYNC_REG = "TRUE" *)reg             gt0_rxresetdone_r2;
    (* ASYNC_REG = "TRUE" *)reg             gt0_rxresetdone_r3;
    (* ASYNC_REG = "TRUE" *)reg             gt0_rxresetdone_vio_r;
    (* ASYNC_REG = "TRUE" *)reg             gt0_rxresetdone_vio_r2;
    (* ASYNC_REG = "TRUE" *)reg             gt0_rxresetdone_vio_r3;

    wire            gt1_txfsmresetdone_i;
    wire            gt1_rxfsmresetdone_i;
    (* ASYNC_REG = "TRUE" *)reg             gt1_txfsmresetdone_r;
    (* ASYNC_REG = "TRUE" *)reg             gt1_txfsmresetdone_r2;
    (* ASYNC_REG = "TRUE" *)reg             gt1_rxfsmresetdone_r;
    (* ASYNC_REG = "TRUE" *)reg             gt1_rxfsmresetdone_r2;
    (* ASYNC_REG = "TRUE" *)reg             gt1_rxresetdone_r;
    (* ASYNC_REG = "TRUE" *)reg             gt1_rxresetdone_r2;
    (* ASYNC_REG = "TRUE" *)reg             gt1_rxresetdone_r3;
    (* ASYNC_REG = "TRUE" *)reg             gt1_rxresetdone_vio_r;
    (* ASYNC_REG = "TRUE" *)reg             gt1_rxresetdone_vio_r2;
    (* ASYNC_REG = "TRUE" *)reg             gt1_rxresetdone_vio_r3;

    wire            gt2_txfsmresetdone_i;
    wire            gt2_rxfsmresetdone_i;
    (* ASYNC_REG = "TRUE" *)reg             gt2_txfsmresetdone_r;
    (* ASYNC_REG = "TRUE" *)reg             gt2_txfsmresetdone_r2;
    (* ASYNC_REG = "TRUE" *)reg             gt2_rxfsmresetdone_r;
    (* ASYNC_REG = "TRUE" *)reg             gt2_rxfsmresetdone_r2;
    (* ASYNC_REG = "TRUE" *)reg             gt2_rxresetdone_r;
    (* ASYNC_REG = "TRUE" *)reg             gt2_rxresetdone_r2;
    (* ASYNC_REG = "TRUE" *)reg             gt2_rxresetdone_r3;
    (* ASYNC_REG = "TRUE" *)reg             gt2_rxresetdone_vio_r;
    (* ASYNC_REG = "TRUE" *)reg             gt2_rxresetdone_vio_r2;
    (* ASYNC_REG = "TRUE" *)reg             gt2_rxresetdone_vio_r3;

    wire            gt3_txfsmresetdone_i;
    wire            gt3_rxfsmresetdone_i;
    (* ASYNC_REG = "TRUE" *)reg             gt3_txfsmresetdone_r;
    (* ASYNC_REG = "TRUE" *)reg             gt3_txfsmresetdone_r2;
    (* ASYNC_REG = "TRUE" *)reg             gt3_rxfsmresetdone_r;
    (* ASYNC_REG = "TRUE" *)reg             gt3_rxfsmresetdone_r2;
    (* ASYNC_REG = "TRUE" *)reg             gt3_rxresetdone_r;
    (* ASYNC_REG = "TRUE" *)reg             gt3_rxresetdone_r2;
    (* ASYNC_REG = "TRUE" *)reg             gt3_rxresetdone_r3;
    (* ASYNC_REG = "TRUE" *)reg             gt3_rxresetdone_vio_r;
    (* ASYNC_REG = "TRUE" *)reg             gt3_rxresetdone_vio_r2;
    (* ASYNC_REG = "TRUE" *)reg             gt3_rxresetdone_vio_r3;

    reg [5:0] reset_counter = 0;
    reg [3:0] reset_pulse;

//**************************** Wire Declarations ******************************//
    //------------------------ GT Wrapper Wires ------------------------------
    //________________________________________________________________________
    //________________________________________________________________________
    //GT0  (X1Y0)
    //-------------------------- Channel - DRP Ports  --------------------------
    wire    [8:0]   gt0_drpaddr_i;
    wire    [15:0]  gt0_drpdi_i;
    wire    [15:0]  gt0_drpdo_i;
    wire            gt0_drpen_i;
    wire            gt0_drprdy_i;
    wire            gt0_drpwe_i;
    //------------------------- Digital Monitor Ports --------------------------
    wire    [7:0]   gt0_dmonitorout_i;
    //----------------------------- Loopback Ports -----------------------------
    wire    [2:0]   gt0_loopback_i;
    //------------------- RX Initialization and Reset Ports --------------------
    wire            gt0_eyescanreset_i;
    wire            gt0_rxuserrdy_i;
    //------------------------ RX Margin Analysis Ports ------------------------
    wire            gt0_eyescandataerror_i;
    wire            gt0_eyescantrigger_i;
    //----------------- Receive Ports - Clock Correction Ports -----------------
    wire    [1:0]   gt0_rxclkcorcnt_i;
    //---------------- Receive Ports - FPGA RX interface Ports -----------------
    wire    [31:0]  gt0_rxdata_i;
    //---------------- Receive Ports - RX 8B/10B Decoder Ports -----------------
    wire    [3:0]   gt0_rxdisperr_i;
    wire    [3:0]   gt0_rxnotintable_i;
    //------------------------- Receive Ports - RX AFE -------------------------
    wire            gt0_gtxrxp_i;
    //---------------------- Receive Ports - RX AFE Ports ----------------------
    wire            gt0_gtxrxn_i;
    //------------ Receive Ports - RX Byte and Word Alignment Ports ------------
    wire            gt0_rxbyteisaligned_i;
    wire            gt0_rxcommadet_i;
    //------------------- Receive Ports - RX Equalizer Ports -------------------
    wire            gt0_rxdfelpmreset_i;
    wire    [6:0]   gt0_rxmonitorout_i;
    wire    [1:0]   gt0_rxmonitorsel_i;
    //------------- Receive Ports - RX Fabric Output Control Ports -------------
    wire            gt0_rxoutclk_i;
    wire            gt0_rxoutclkfabric_i;
    //----------- Receive Ports - RX Initialization and Reset Ports ------------
    wire            gt0_gtrxreset_i;
    wire            gt0_rxpmareset_i;
    //----------------- Receive Ports - RX8B/10B Decoder Ports -----------------
    wire    [3:0]   gt0_rxchariscomma_i;
    wire    [3:0]   gt0_rxcharisk_i;
    //------------ Receive Ports -RX Initialization and Reset Ports ------------
    wire            gt0_rxresetdone_i;
    //------------------- TX Initialization and Reset Ports --------------------
    wire            gt0_gttxreset_i;
    wire            gt0_txuserrdy_i;
    //---------------- Transmit Ports - TX Data Path interface -----------------
    wire    [31:0]  gt0_txdata_i;
    //-------------- Transmit Ports - TX Driver and OOB signaling --------------
    wire            gt0_gtxtxn_i;
    wire            gt0_gtxtxp_i;
    //--------- Transmit Ports - TX Fabric Clock Output Control Ports ----------
    wire            gt0_txoutclk_i;
    wire            gt0_txoutclkfabric_i;
    wire            gt0_txoutclkpcs_i;
    //------------------- Transmit Ports - TX Gearbox Ports --------------------
    wire    [3:0]   gt0_txcharisk_i;
    //----------- Transmit Ports - TX Initialization and Reset Ports -----------
    wire            gt0_txresetdone_i;

    //________________________________________________________________________
    //________________________________________________________________________
    //GT1  (X1Y1)
    //-------------------------- Channel - DRP Ports  --------------------------
    wire    [8:0]   gt1_drpaddr_i;
    wire    [15:0]  gt1_drpdi_i;
    wire    [15:0]  gt1_drpdo_i;
    wire            gt1_drpen_i;
    wire            gt1_drprdy_i;
    wire            gt1_drpwe_i;
    //------------------------- Digital Monitor Ports --------------------------
    wire    [7:0]   gt1_dmonitorout_i;
    //----------------------------- Loopback Ports -----------------------------
    wire    [2:0]   gt1_loopback_i;
    //------------------- RX Initialization and Reset Ports --------------------
    wire            gt1_eyescanreset_i;
    wire            gt1_rxuserrdy_i;
    //------------------------ RX Margin Analysis Ports ------------------------
    wire            gt1_eyescandataerror_i;
    wire            gt1_eyescantrigger_i;
    //----------------- Receive Ports - Clock Correction Ports -----------------
    wire    [1:0]   gt1_rxclkcorcnt_i;
    //---------------- Receive Ports - FPGA RX interface Ports -----------------
    wire    [31:0]  gt1_rxdata_i;
    //---------------- Receive Ports - RX 8B/10B Decoder Ports -----------------
    wire    [3:0]   gt1_rxdisperr_i;
    wire    [3:0]   gt1_rxnotintable_i;
    //------------------------- Receive Ports - RX AFE -------------------------
    wire            gt1_gtxrxp_i;
    //---------------------- Receive Ports - RX AFE Ports ----------------------
    wire            gt1_gtxrxn_i;
    //------------ Receive Ports - RX Byte and Word Alignment Ports ------------
    wire            gt1_rxbyteisaligned_i;
    wire            gt1_rxcommadet_i;
    //------------------- Receive Ports - RX Equalizer Ports -------------------
    wire            gt1_rxdfelpmreset_i;
    wire    [6:0]   gt1_rxmonitorout_i;
    wire    [1:0]   gt1_rxmonitorsel_i;
    //------------- Receive Ports - RX Fabric Output Control Ports -------------
    wire            gt1_rxoutclk_i;
    wire            gt1_rxoutclkfabric_i;
    //----------- Receive Ports - RX Initialization and Reset Ports ------------
    wire            gt1_gtrxreset_i;
    wire            gt1_rxpmareset_i;
    //----------------- Receive Ports - RX8B/10B Decoder Ports -----------------
    wire    [3:0]   gt1_rxchariscomma_i;
    wire    [3:0]   gt1_rxcharisk_i;
    //------------ Receive Ports -RX Initialization and Reset Ports ------------
    wire            gt1_rxresetdone_i;
    //------------------- TX Initialization and Reset Ports --------------------
    wire            gt1_gttxreset_i;
    wire            gt1_txuserrdy_i;
    //---------------- Transmit Ports - TX Data Path interface -----------------
    wire    [31:0]  gt1_txdata_i;
    //-------------- Transmit Ports - TX Driver and OOB signaling --------------
    wire            gt1_gtxtxn_i;
    wire            gt1_gtxtxp_i;
    //--------- Transmit Ports - TX Fabric Clock Output Control Ports ----------
    wire            gt1_txoutclk_i;
    wire            gt1_txoutclkfabric_i;
    wire            gt1_txoutclkpcs_i;
    //------------------- Transmit Ports - TX Gearbox Ports --------------------
    wire    [3:0]   gt1_txcharisk_i;
    //----------- Transmit Ports - TX Initialization and Reset Ports -----------
    wire            gt1_txresetdone_i;

    //________________________________________________________________________
    //________________________________________________________________________
    //GT2  (X1Y2)
    //-------------------------- Channel - DRP Ports  --------------------------
    wire    [8:0]   gt2_drpaddr_i;
    wire    [15:0]  gt2_drpdi_i;
    wire    [15:0]  gt2_drpdo_i;
    wire            gt2_drpen_i;
    wire            gt2_drprdy_i;
    wire            gt2_drpwe_i;
    //------------------------- Digital Monitor Ports --------------------------
    wire    [7:0]   gt2_dmonitorout_i;
    //----------------------------- Loopback Ports -----------------------------
    wire    [2:0]   gt2_loopback_i;
    //------------------- RX Initialization and Reset Ports --------------------
    wire            gt2_eyescanreset_i;
    wire            gt2_rxuserrdy_i;
    //------------------------ RX Margin Analysis Ports ------------------------
    wire            gt2_eyescandataerror_i;
    wire            gt2_eyescantrigger_i;
    //----------------- Receive Ports - Clock Correction Ports -----------------
    wire    [1:0]   gt2_rxclkcorcnt_i;
    //---------------- Receive Ports - FPGA RX interface Ports -----------------
    wire    [31:0]  gt2_rxdata_i;
    //---------------- Receive Ports - RX 8B/10B Decoder Ports -----------------
    wire    [3:0]   gt2_rxdisperr_i;
    wire    [3:0]   gt2_rxnotintable_i;
    //------------------------- Receive Ports - RX AFE -------------------------
    wire            gt2_gtxrxp_i;
    //---------------------- Receive Ports - RX AFE Ports ----------------------
    wire            gt2_gtxrxn_i;
    //------------ Receive Ports - RX Byte and Word Alignment Ports ------------
    wire            gt2_rxbyteisaligned_i;
    wire            gt2_rxcommadet_i;
    //------------------- Receive Ports - RX Equalizer Ports -------------------
    wire            gt2_rxdfelpmreset_i;
    wire    [6:0]   gt2_rxmonitorout_i;
    wire    [1:0]   gt2_rxmonitorsel_i;
    //------------- Receive Ports - RX Fabric Output Control Ports -------------
    wire            gt2_rxoutclk_i;
    wire            gt2_rxoutclkfabric_i;
    //----------- Receive Ports - RX Initialization and Reset Ports ------------
    wire            gt2_gtrxreset_i;
    wire            gt2_rxpmareset_i;
    //----------------- Receive Ports - RX8B/10B Decoder Ports -----------------
    wire    [3:0]   gt2_rxchariscomma_i;
    wire    [3:0]   gt2_rxcharisk_i;
    //------------ Receive Ports -RX Initialization and Reset Ports ------------
    wire            gt2_rxresetdone_i;
    //------------------- TX Initialization and Reset Ports --------------------
    wire            gt2_gttxreset_i;
    wire            gt2_txuserrdy_i;
    //---------------- Transmit Ports - TX Data Path interface -----------------
    wire    [31:0]  gt2_txdata_i;
    //-------------- Transmit Ports - TX Driver and OOB signaling --------------
    wire            gt2_gtxtxn_i;
    wire            gt2_gtxtxp_i;
    //--------- Transmit Ports - TX Fabric Clock Output Control Ports ----------
    wire            gt2_txoutclk_i;
    wire            gt2_txoutclkfabric_i;
    wire            gt2_txoutclkpcs_i;
    //------------------- Transmit Ports - TX Gearbox Ports --------------------
    wire    [3:0]   gt2_txcharisk_i;
    //----------- Transmit Ports - TX Initialization and Reset Ports -----------
    wire            gt2_txresetdone_i;

    //________________________________________________________________________
    //________________________________________________________________________
    //GT3  (X1Y3)
    //-------------------------- Channel - DRP Ports  --------------------------
    wire    [8:0]   gt3_drpaddr_i;
    wire    [15:0]  gt3_drpdi_i;
    wire    [15:0]  gt3_drpdo_i;
    wire            gt3_drpen_i;
    wire            gt3_drprdy_i;
    wire            gt3_drpwe_i;
    //------------------------- Digital Monitor Ports --------------------------
    wire    [7:0]   gt3_dmonitorout_i;
    //----------------------------- Loopback Ports -----------------------------
    wire    [2:0]   gt3_loopback_i;
    //------------------- RX Initialization and Reset Ports --------------------
    wire            gt3_eyescanreset_i;
    wire            gt3_rxuserrdy_i;
    //------------------------ RX Margin Analysis Ports ------------------------
    wire            gt3_eyescandataerror_i;
    wire            gt3_eyescantrigger_i;
    //----------------- Receive Ports - Clock Correction Ports -----------------
    wire    [1:0]   gt3_rxclkcorcnt_i;
    //---------------- Receive Ports - FPGA RX interface Ports -----------------
    wire    [31:0]  gt3_rxdata_i;
    //---------------- Receive Ports - RX 8B/10B Decoder Ports -----------------
    wire    [3:0]   gt3_rxdisperr_i;
    wire    [3:0]   gt3_rxnotintable_i;
    //------------------------- Receive Ports - RX AFE -------------------------
    wire            gt3_gtxrxp_i;
    //---------------------- Receive Ports - RX AFE Ports ----------------------
    wire            gt3_gtxrxn_i;
    //------------ Receive Ports - RX Byte and Word Alignment Ports ------------
    wire            gt3_rxbyteisaligned_i;
    wire            gt3_rxcommadet_i;
    //------------------- Receive Ports - RX Equalizer Ports -------------------
    wire            gt3_rxdfelpmreset_i;
    wire    [6:0]   gt3_rxmonitorout_i;
    wire    [1:0]   gt3_rxmonitorsel_i;
    //------------- Receive Ports - RX Fabric Output Control Ports -------------
    wire            gt3_rxoutclk_i;
    wire            gt3_rxoutclkfabric_i;
    //----------- Receive Ports - RX Initialization and Reset Ports ------------
    wire            gt3_gtrxreset_i;
    wire            gt3_rxpmareset_i;
    //----------------- Receive Ports - RX8B/10B Decoder Ports -----------------
    wire    [3:0]   gt3_rxchariscomma_i;
    wire    [3:0]   gt3_rxcharisk_i;
    //------------ Receive Ports -RX Initialization and Reset Ports ------------
    wire            gt3_rxresetdone_i;
    //------------------- TX Initialization and Reset Ports --------------------
    wire            gt3_gttxreset_i;
    wire            gt3_txuserrdy_i;
    //---------------- Transmit Ports - TX Data Path interface -----------------
    wire    [31:0]  gt3_txdata_i;
    //-------------- Transmit Ports - TX Driver and OOB signaling --------------
    wire            gt3_gtxtxn_i;
    wire            gt3_gtxtxp_i;
    //--------- Transmit Ports - TX Fabric Clock Output Control Ports ----------
    wire            gt3_txoutclk_i;
    wire            gt3_txoutclkfabric_i;
    wire            gt3_txoutclkpcs_i;
    //------------------- Transmit Ports - TX Gearbox Ports --------------------
    wire    [3:0]   gt3_txcharisk_i;
    //----------- Transmit Ports - TX Initialization and Reset Ports -----------
    wire            gt3_txresetdone_i;

    //____________________________COMMON PORTS________________________________
    //-------------------- Common Block  - Ref Clock Ports ---------------------
    wire            gt0_gtrefclk1_common_i;
    //----------------------- Common Block - QPLL Ports ------------------------
    wire            gt0_qplllock_i;
    wire            gt0_qpllrefclklost_i;
    wire            gt0_qpllreset_i;


    //----------------------------- Global Signals -----------------------------

//    wire            drpclk_in_i;
//    wire            DRPCLK_IN;
    wire            gt0_tx_system_reset_c;
    wire            gt0_rx_system_reset_c;
    wire            gt1_tx_system_reset_c;
    wire            gt1_rx_system_reset_c;
    wire            gt2_tx_system_reset_c;
    wire            gt2_rx_system_reset_c;
    wire            gt3_tx_system_reset_c;
    wire            gt3_rx_system_reset_c;
    wire            tied_to_ground_i;
    wire    [63:0]  tied_to_ground_vec_i;
    wire            tied_to_vcc_i;
    wire    [7:0]   tied_to_vcc_vec_i;
    wire            GTTXRESET_IN;
    wire            GTRXRESET_IN;
    wire            QPLLRESET_IN;

     //--------------------------- User Clocks ---------------------------------
     wire            gt0_txusrclk_i; 
     wire            gt0_txusrclk2_i; 
     wire            gt0_rxusrclk_i; 
     wire            gt0_rxusrclk2_i; 
     wire            gt1_txusrclk_i; 
     wire            gt1_txusrclk2_i; 
     wire            gt1_rxusrclk_i; 
     wire            gt1_rxusrclk2_i; 
     wire            gt2_txusrclk_i; 
     wire            gt2_txusrclk2_i; 
     wire            gt2_rxusrclk_i; 
     wire            gt2_rxusrclk2_i; 
     wire            gt3_txusrclk_i; 
     wire            gt3_txusrclk2_i; 
     wire            gt3_rxusrclk_i; 
     wire            gt3_rxusrclk2_i; 
 
    //--------------------------- Reference Clocks ----------------------------
    
    wire            q0_clk1_refclk_i;


    //--------------------- Frame check/gen Module Signals --------------------
    wire            gt0_matchn_i;
    
    wire    [3:0]   gt0_txcharisk_float_i;
   
    wire    [15:0]  gt0_txdata_float16_i;
    wire    [31:0]  gt0_txdata_float_i;
    
    
    wire            gt0_block_sync_i;
    wire            gt0_track_data_i;
    wire    [7:0]   gt0_error_count_i;
    wire            gt0_frame_check_reset_i;
    wire            gt0_inc_in_i;
    wire            gt0_inc_out_i;
    wire    [31:0]  gt0_unscrambled_data_i;

    wire            gt1_matchn_i;
    
    wire    [3:0]   gt1_txcharisk_float_i;
   
    wire    [15:0]  gt1_txdata_float16_i;
    wire    [31:0]  gt1_txdata_float_i;
    
    
    wire            gt1_block_sync_i;
    wire            gt1_track_data_i;
    wire    [7:0]   gt1_error_count_i;
    wire            gt1_frame_check_reset_i;
    wire            gt1_inc_in_i;
    wire            gt1_inc_out_i;
    wire    [31:0]  gt1_unscrambled_data_i;

    wire            gt2_matchn_i;
    
    wire    [3:0]   gt2_txcharisk_float_i;
   
    wire    [15:0]  gt2_txdata_float16_i;
    wire    [31:0]  gt2_txdata_float_i;
    
    
    wire            gt2_block_sync_i;
    wire            gt2_track_data_i;
    wire    [7:0]   gt2_error_count_i;
    wire            gt2_frame_check_reset_i;
    wire            gt2_inc_in_i;
    wire            gt2_inc_out_i;
    wire    [31:0]  gt2_unscrambled_data_i;

    wire            gt3_matchn_i;
    
    wire    [3:0]   gt3_txcharisk_float_i;
   
    wire    [15:0]  gt3_txdata_float16_i;
    wire    [31:0]  gt3_txdata_float_i;
    
    
    wire            gt3_block_sync_i;
    wire            gt3_track_data_i;
    wire    [7:0]   gt3_error_count_i;
    wire            gt3_frame_check_reset_i;
    wire            gt3_inc_in_i;
    wire            gt3_inc_out_i;
    wire    [31:0]  gt3_unscrambled_data_i;

    wire            reset_on_data_error_i;
    wire            track_data_out_i;
  

    //--------------------- Chipscope Signals ---------------------------------
    (*mark_debug = "TRUE" *)wire   rxresetdone_vio_i;
    wire    [35:0]  tx_data_vio_control_i;
    wire    [35:0]  rx_data_vio_control_i;
    wire    [35:0]  shared_vio_control_i;
    wire    [35:0]  ila_control_i;
    wire    [35:0]  channel_drp_vio_control_i;
    wire    [35:0]  common_drp_vio_control_i;
    wire    [31:0]  tx_data_vio_async_in_i;
    wire    [31:0]  tx_data_vio_sync_in_i;
    wire    [31:0]  tx_data_vio_async_out_i;
    wire    [31:0]  tx_data_vio_sync_out_i;
    wire    [31:0]  rx_data_vio_async_in_i;
    wire    [31:0]  rx_data_vio_sync_in_i;
    wire    [31:0]  rx_data_vio_async_out_i;
    wire    [31:0]  rx_data_vio_sync_out_i;
    wire    [31:0]  shared_vio_in_i;
    wire    [31:0]  shared_vio_out_i;
    wire    [163:0] ila_in_i;
    wire    [31:0]  channel_drp_vio_async_in_i;
    wire    [31:0]  channel_drp_vio_sync_in_i;
    wire    [31:0]  channel_drp_vio_async_out_i;
    wire    [31:0]  channel_drp_vio_sync_out_i;
    wire    [31:0]  common_drp_vio_async_in_i;
    wire    [31:0]  common_drp_vio_sync_in_i;
    wire    [31:0]  common_drp_vio_async_out_i;
    wire    [31:0]  common_drp_vio_sync_out_i;

    wire    [31:0]  gt0_tx_data_vio_async_in_i;
    wire    [31:0]  gt0_tx_data_vio_sync_in_i;
    wire    [31:0]  gt0_tx_data_vio_async_out_i;
    wire    [31:0]  gt0_tx_data_vio_sync_out_i;
    wire    [31:0]  gt0_rx_data_vio_async_in_i;
    wire    [31:0]  gt0_rx_data_vio_sync_in_i;
    wire    [31:0]  gt0_rx_data_vio_async_out_i;
    wire    [31:0]  gt0_rx_data_vio_sync_out_i;
    wire    [163:0] gt0_ila_in_i;
    wire    [31:0]  gt0_channel_drp_vio_async_in_i;
    wire    [31:0]  gt0_channel_drp_vio_sync_in_i;
    wire    [31:0]  gt0_channel_drp_vio_async_out_i;
    wire    [31:0]  gt0_channel_drp_vio_sync_out_i;
    wire    [31:0]  gt0_common_drp_vio_async_in_i;
    wire    [31:0]  gt0_common_drp_vio_sync_in_i;
    wire    [31:0]  gt0_common_drp_vio_async_out_i;
    wire    [31:0]  gt0_common_drp_vio_sync_out_i;

    wire    [31:0]  gt1_tx_data_vio_async_in_i;
    wire    [31:0]  gt1_tx_data_vio_sync_in_i;
    wire    [31:0]  gt1_tx_data_vio_async_out_i;
    wire    [31:0]  gt1_tx_data_vio_sync_out_i;
    wire    [31:0]  gt1_rx_data_vio_async_in_i;
    wire    [31:0]  gt1_rx_data_vio_sync_in_i;
    wire    [31:0]  gt1_rx_data_vio_async_out_i;
    wire    [31:0]  gt1_rx_data_vio_sync_out_i;
    wire    [163:0] gt1_ila_in_i;
    wire    [31:0]  gt1_channel_drp_vio_async_in_i;
    wire    [31:0]  gt1_channel_drp_vio_sync_in_i;
    wire    [31:0]  gt1_channel_drp_vio_async_out_i;
    wire    [31:0]  gt1_channel_drp_vio_sync_out_i;
    wire    [31:0]  gt1_common_drp_vio_async_in_i;
    wire    [31:0]  gt1_common_drp_vio_sync_in_i;
    wire    [31:0]  gt1_common_drp_vio_async_out_i;
    wire    [31:0]  gt1_common_drp_vio_sync_out_i;

    wire    [31:0]  gt2_tx_data_vio_async_in_i;
    wire    [31:0]  gt2_tx_data_vio_sync_in_i;
    wire    [31:0]  gt2_tx_data_vio_async_out_i;
    wire    [31:0]  gt2_tx_data_vio_sync_out_i;
    wire    [31:0]  gt2_rx_data_vio_async_in_i;
    wire    [31:0]  gt2_rx_data_vio_sync_in_i;
    wire    [31:0]  gt2_rx_data_vio_async_out_i;
    wire    [31:0]  gt2_rx_data_vio_sync_out_i;
    wire    [163:0] gt2_ila_in_i;
    wire    [31:0]  gt2_channel_drp_vio_async_in_i;
    wire    [31:0]  gt2_channel_drp_vio_sync_in_i;
    wire    [31:0]  gt2_channel_drp_vio_async_out_i;
    wire    [31:0]  gt2_channel_drp_vio_sync_out_i;
    wire    [31:0]  gt2_common_drp_vio_async_in_i;
    wire    [31:0]  gt2_common_drp_vio_sync_in_i;
    wire    [31:0]  gt2_common_drp_vio_async_out_i;
    wire    [31:0]  gt2_common_drp_vio_sync_out_i;

    wire    [31:0]  gt3_tx_data_vio_async_in_i;
    wire    [31:0]  gt3_tx_data_vio_sync_in_i;
    wire    [31:0]  gt3_tx_data_vio_async_out_i;
    wire    [31:0]  gt3_tx_data_vio_sync_out_i;
    wire    [31:0]  gt3_rx_data_vio_async_in_i;
    wire    [31:0]  gt3_rx_data_vio_sync_in_i;
    wire    [31:0]  gt3_rx_data_vio_async_out_i;
    wire    [31:0]  gt3_rx_data_vio_sync_out_i;
    wire    [163:0] gt3_ila_in_i;
    wire    [31:0]  gt3_channel_drp_vio_async_in_i;
    wire    [31:0]  gt3_channel_drp_vio_sync_in_i;
    wire    [31:0]  gt3_channel_drp_vio_async_out_i;
    wire    [31:0]  gt3_channel_drp_vio_sync_out_i;
    wire    [31:0]  gt3_common_drp_vio_async_in_i;
    wire    [31:0]  gt3_common_drp_vio_sync_in_i;
    wire    [31:0]  gt3_common_drp_vio_async_out_i;
    wire    [31:0]  gt3_common_drp_vio_sync_out_i;


    wire            gttxreset_i;
    wire            gtrxreset_i;
    wire    [1:0]   mux_sel_i;

    wire            user_tx_reset_i;
    wire            user_rx_reset_i;
    wire            tx_vio_clk_i;
    wire            tx_vio_clk_mux_out_i;    
    wire            rx_vio_ila_clk_i;
    wire            rx_vio_ila_clk_mux_out_i;

    wire            qpllreset_i;
    


    wire [(80-32)-1:0]  zero_vector_rx_80;
    wire [(8-4)-1:0]    zero_vector_rx_8;
    wire [79:0] gt0_rxdata_ila;
    wire [1:0]  gt0_rxdatavalid_ila; 
    wire [7:0]  gt0_rxcharisk_ila;
    wire        gt0_txmmcm_lock_ila;
    wire        gt0_rxmmcm_lock_ila;
    wire        gt0_rxresetdone_ila;
    wire        gt0_txresetdone_ila;
    wire [79:0] gt1_rxdata_ila;
    wire [1:0]  gt1_rxdatavalid_ila; 
    wire [7:0]  gt1_rxcharisk_ila;
    wire        gt1_txmmcm_lock_ila;
    wire        gt1_rxmmcm_lock_ila;
    wire        gt1_rxresetdone_ila;
    wire        gt1_txresetdone_ila;
    wire [79:0] gt2_rxdata_ila;
    wire [1:0]  gt2_rxdatavalid_ila; 
    wire [7:0]  gt2_rxcharisk_ila;
    wire        gt2_txmmcm_lock_ila;
    wire        gt2_rxmmcm_lock_ila;
    wire        gt2_rxresetdone_ila;
    wire        gt2_txresetdone_ila;
    wire [79:0] gt3_rxdata_ila;
    wire [1:0]  gt3_rxdatavalid_ila; 
    wire [7:0]  gt3_rxcharisk_ila;
    wire        gt3_txmmcm_lock_ila;
    wire        gt3_rxmmcm_lock_ila;
    wire        gt3_rxresetdone_ila;
    wire        gt3_txresetdone_ila;

    wire        gt0_ov_data_en;
    wire        gt1_ov_data_en;
    wire        gt2_ov_data_en;
    wire        gt3_ov_data_en;
    wire [11:0] gt0_frame_cnt;
    wire [11:0] gt1_frame_cnt;
    wire [11:0] gt2_frame_cnt;
    wire [11:0] gt3_frame_cnt;
    wire [7:0]  gt0_ov_data;
    wire [7:0]  gt1_ov_data; 
    wire [7:0]  gt2_ov_data; 
    wire [7:0]  gt3_ov_data;
    
    reg         gt2_i_data_en;
    reg [31:0]  gt2_iv_data; 
    reg         gt3_i_data_en;
    reg [31:0]  gt3_iv_data; 
    
    
    wire        clk_100; 
//**************************** Main Body of Code *******************************

    //  Static signal Assigments    
    assign tied_to_ground_i             = 1'b0;
    assign tied_to_ground_vec_i         = 64'h0000000000000000;
    assign tied_to_vcc_i                = 1'b1;
    assign tied_to_vcc_vec_i            = 8'hff;

    assign zero_vector_rx_80            = 0;
    assign zero_vector_rx_8             = 0;

    assign  q0_clk1_refclk_i            =  1'b0;

    //***********************************************************************//
    //                                                                       //
    //--------------------------- The GT Wrapper ----------------------------//
    //                                                                       //
    //***********************************************************************//
    
    // Use the instantiation template in the example directory to add the GT wrapper to your design.
    // In this example, the wrapper is wired up for basic operation with a frame generator and frame 
    // checker. The GTs will reset, then attempt to align and transmit data. If channel bonding is 
    // enabled, bonding should occur after alignment.
    // While connecting the GT TX/RX Reset ports below, please add a delay of
    // minimum 500ns as mentioned in AR 43482.


    gtx_core0 gtx_core0_support_i 
    (
        .soft_reset_tx_in               (soft_reset_i),
        .soft_reset_rx_in               (soft_reset_i),
        .dont_reset_on_data_error_in    (tied_to_ground_i),
        .q0_clk1_gtrefclk_pad_n_in      (Q0_CLK1_GTREFCLK_PAD_N_IN),
        .q0_clk1_gtrefclk_pad_p_in      (Q0_CLK1_GTREFCLK_PAD_P_IN),
        .gt0_tx_fsm_reset_done_out      (gt0_txfsmresetdone_i),
        .gt0_rx_fsm_reset_done_out      (gt0_rxfsmresetdone_i),
        .gt0_data_valid_in              (1),
        .gt1_tx_fsm_reset_done_out      (gt1_txfsmresetdone_i),
        .gt1_rx_fsm_reset_done_out      (gt1_rxfsmresetdone_i),
        .gt1_data_valid_in              (1),
        .gt2_tx_fsm_reset_done_out      (gt2_txfsmresetdone_i),
        .gt2_rx_fsm_reset_done_out      (gt2_rxfsmresetdone_i),
        .gt2_data_valid_in              (1),
        .gt3_tx_fsm_reset_done_out      (gt3_txfsmresetdone_i),
        .gt3_rx_fsm_reset_done_out      (gt3_rxfsmresetdone_i),
        .gt3_data_valid_in              (1),
 
        .gt0_txusrclk_out   (gt0_txusrclk_i),
        .gt0_txusrclk2_out  (gt0_txusrclk2_i),
        .gt0_rxusrclk_out   (gt0_rxusrclk_i),
        .gt0_rxusrclk2_out  (gt0_rxusrclk2_i),
    
        .gt1_txusrclk_out   (gt1_txusrclk_i),
        .gt1_txusrclk2_out  (gt1_txusrclk2_i),
        .gt1_rxusrclk_out   (gt1_rxusrclk_i),
        .gt1_rxusrclk2_out  (gt1_rxusrclk2_i),
    
        .gt2_txusrclk_out   (gt2_txusrclk_i),
        .gt2_txusrclk2_out  (gt2_txusrclk2_i),
        .gt2_rxusrclk_out   (gt2_rxusrclk_i),
        .gt2_rxusrclk2_out  (gt2_rxusrclk2_i),
    
        .gt3_txusrclk_out   (gt3_txusrclk_i),
        .gt3_txusrclk2_out  (gt3_txusrclk2_i),
        .gt3_rxusrclk_out   (gt3_rxusrclk_i),
        .gt3_rxusrclk2_out  (gt3_rxusrclk2_i),


        //_____________________________________________________________________
        //_____________________________________________________________________
        //GT0  (X1Y0)

        //-------------------------- Channel - DRP Ports  --------------------------
        .gt0_drpaddr_in                 (gt0_drpaddr_i),
        .gt0_drpdi_in                   (gt0_drpdi_i),
        .gt0_drpdo_out                  (gt0_drpdo_i),
        .gt0_drpen_in                   (gt0_drpen_i),
        .gt0_drprdy_out                 (gt0_drprdy_i),
        .gt0_drpwe_in                   (gt0_drpwe_i),
        //------------------------- Digital Monitor Ports --------------------------
        .gt0_dmonitorout_out            (gt0_dmonitorout_i),
        //----------------------------- Loopback Ports -----------------------------
        .gt0_loopback_in                (gt0_loopback_i),
        //------------------- RX Initialization and Reset Ports --------------------
        .gt0_eyescanreset_in            (tied_to_ground_i),
        .gt0_rxuserrdy_in               (tied_to_vcc_i),
        //------------------------ RX Margin Analysis Ports ------------------------
        .gt0_eyescandataerror_out       (gt0_eyescandataerror_i),
        .gt0_eyescantrigger_in          (tied_to_ground_i),
        //----------------- Receive Ports - Clock Correction Ports -----------------
        .gt0_rxclkcorcnt_out            (gt0_rxclkcorcnt_i),
        //---------------- Receive Ports - FPGA RX interface Ports -----------------
        .gt0_rxdata_out                 (gt0_rxdata_i),
        //---------------- Receive Ports - RX 8B/10B Decoder Ports -----------------
        .gt0_rxdisperr_out              (gt0_rxdisperr_i),
        .gt0_rxnotintable_out           (gt0_rxnotintable_i),
        //------------------------- Receive Ports - RX AFE -------------------------
        .gt0_gtxrxp_in                  (RXP_IN[0]),
        //---------------------- Receive Ports - RX AFE Ports ----------------------
        .gt0_gtxrxn_in                  (RXN_IN[0]),
        //------------ Receive Ports - RX Byte and Word Alignment Ports ------------
//        .gt0_rxbyteisaligned_out        (gt0_rxbyteisaligned_i),
        .gt0_rxcommadet_out             (gt0_rxcommadet_i),
        //------------------- Receive Ports - RX Equalizer Ports -------------------
        .gt0_rxdfelpmreset_in           (tied_to_ground_i),
        .gt0_rxmonitorout_out           (gt0_rxmonitorout_i),
        .gt0_rxmonitorsel_in            (2'b00),
        //------------- Receive Ports - RX Fabric Output Control Ports -------------
        .gt0_rxoutclkfabric_out         (gt0_rxoutclkfabric_i),
        //----------- Receive Ports - RX Initialization and Reset Ports ------------
        .gt0_gtrxreset_in               (tied_to_ground_i),
        .gt0_rxpmareset_in              (gt0_rxpmareset_i),
        //----------------- Receive Ports - RX8B/10B Decoder Ports -----------------
        .gt0_rxchariscomma_out          (gt0_rxchariscomma_i),
        .gt0_rxcharisk_out              (gt0_rxcharisk_i),
        //------------ Receive Ports -RX Initialization and Reset Ports ------------
        .gt0_rxresetdone_out            (gt0_rxresetdone_i),
        //------------------- TX Initialization and Reset Ports --------------------
        .gt0_gttxreset_in               (tied_to_ground_i),
        .gt0_txuserrdy_in               (tied_to_vcc_i),
        //---------------- Transmit Ports - TX Data Path interface -----------------
        .gt0_txdata_in                  (gt0_txdata_i),
        //-------------- Transmit Ports - TX Driver and OOB signaling --------------
        .gt0_gtxtxn_out                 (TXN_OUT[0]),
        .gt0_gtxtxp_out                 (TXP_OUT[0]),
        //--------- Transmit Ports - TX Fabric Clock Output Control Ports ----------
        .gt0_txoutclkfabric_out         (gt0_txoutclkfabric_i),
        .gt0_txoutclkpcs_out            (gt0_txoutclkpcs_i),
        //------------------- Transmit Ports - TX Gearbox Ports --------------------
        .gt0_txcharisk_in               (gt0_txcharisk_i),
        //----------- Transmit Ports - TX Initialization and Reset Ports -----------
        .gt0_txresetdone_out            (gt0_txresetdone_i),



        //_____________________________________________________________________
        //_____________________________________________________________________
        //GT1  (X1Y1)

        //-------------------------- Channel - DRP Ports  --------------------------
        .gt1_drpaddr_in                 (gt1_drpaddr_i),
        .gt1_drpdi_in                   (gt1_drpdi_i),
        .gt1_drpdo_out                  (gt1_drpdo_i),
        .gt1_drpen_in                   (gt1_drpen_i),
        .gt1_drprdy_out                 (gt1_drprdy_i),
        .gt1_drpwe_in                   (gt1_drpwe_i),
        //------------------------- Digital Monitor Ports --------------------------
        .gt1_dmonitorout_out            (gt1_dmonitorout_i),
        //----------------------------- Loopback Ports -----------------------------
        .gt1_loopback_in                (gt1_loopback_i),
        //------------------- RX Initialization and Reset Ports --------------------
        .gt1_eyescanreset_in            (tied_to_ground_i),
        .gt1_rxuserrdy_in               (tied_to_vcc_i),
        //------------------------ RX Margin Analysis Ports ------------------------
        .gt1_eyescandataerror_out       (gt1_eyescandataerror_i),
        .gt1_eyescantrigger_in          (tied_to_ground_i),
        //----------------- Receive Ports - Clock Correction Ports -----------------
        .gt1_rxclkcorcnt_out            (gt1_rxclkcorcnt_i),
        //---------------- Receive Ports - FPGA RX interface Ports -----------------
        .gt1_rxdata_out                 (gt1_rxdata_i),
        //---------------- Receive Ports - RX 8B/10B Decoder Ports -----------------
        .gt1_rxdisperr_out              (gt1_rxdisperr_i),
        .gt1_rxnotintable_out           (gt1_rxnotintable_i),
        //------------------------- Receive Ports - RX AFE -------------------------
        .gt1_gtxrxp_in                  (RXP_IN[1]),
        //---------------------- Receive Ports - RX AFE Ports ----------------------
        .gt1_gtxrxn_in                  (RXN_IN[1]),
        //------------ Receive Ports - RX Byte and Word Alignment Ports ------------
//        .gt1_rxbyteisaligned_out        (gt1_rxbyteisaligned_i),
        .gt1_rxcommadet_out             (gt1_rxcommadet_i),
        //------------------- Receive Ports - RX Equalizer Ports -------------------
        .gt1_rxdfelpmreset_in           (tied_to_ground_i),
        .gt1_rxmonitorout_out           (gt1_rxmonitorout_i),
        .gt1_rxmonitorsel_in            (2'b00),
        //------------- Receive Ports - RX Fabric Output Control Ports -------------
        .gt1_rxoutclkfabric_out         (gt1_rxoutclkfabric_i),
        //----------- Receive Ports - RX Initialization and Reset Ports ------------
        .gt1_gtrxreset_in               (tied_to_ground_i),
        .gt1_rxpmareset_in              (gt1_rxpmareset_i),
        //----------------- Receive Ports - RX8B/10B Decoder Ports -----------------
        .gt1_rxchariscomma_out          (gt1_rxchariscomma_i),
        .gt1_rxcharisk_out              (gt1_rxcharisk_i),
        //------------ Receive Ports -RX Initialization and Reset Ports ------------
        .gt1_rxresetdone_out            (gt1_rxresetdone_i),
        //------------------- TX Initialization and Reset Ports --------------------
        .gt1_gttxreset_in               (tied_to_ground_i),
        .gt1_txuserrdy_in               (tied_to_vcc_i),
        //---------------- Transmit Ports - TX Data Path interface -----------------
        .gt1_txdata_in                  (gt1_txdata_i),
        //-------------- Transmit Ports - TX Driver and OOB signaling --------------
        .gt1_gtxtxn_out                 (TXN_OUT[1]),
        .gt1_gtxtxp_out                 (TXP_OUT[1]),
        //--------- Transmit Ports - TX Fabric Clock Output Control Ports ----------
        .gt1_txoutclkfabric_out         (gt1_txoutclkfabric_i),
        .gt1_txoutclkpcs_out            (gt1_txoutclkpcs_i),
        //------------------- Transmit Ports - TX Gearbox Ports --------------------
        .gt1_txcharisk_in               (gt1_txcharisk_i),
        //----------- Transmit Ports - TX Initialization and Reset Ports -----------
        .gt1_txresetdone_out            (gt1_txresetdone_i),

        //_____________________________________________________________________
        //_____________________________________________________________________
        //GT2  (X1Y2)

        //-------------------------- Channel - DRP Ports  --------------------------
        .gt2_drpaddr_in                 (gt2_drpaddr_i),
        .gt2_drpdi_in                   (gt2_drpdi_i),
        .gt2_drpdo_out                  (gt2_drpdo_i),
        .gt2_drpen_in                   (gt2_drpen_i),
        .gt2_drprdy_out                 (gt2_drprdy_i),
        .gt2_drpwe_in                   (gt2_drpwe_i),
        //------------------------- Digital Monitor Ports --------------------------
        .gt2_dmonitorout_out            (gt2_dmonitorout_i),
        //----------------------------- Loopback Ports -----------------------------
        .gt2_loopback_in                (gt2_loopback_i),
        //------------------- RX Initialization and Reset Ports --------------------
        .gt2_eyescanreset_in            (tied_to_ground_i),
        .gt2_rxuserrdy_in               (tied_to_vcc_i),
        //------------------------ RX Margin Analysis Ports ------------------------
        .gt2_eyescandataerror_out       (gt2_eyescandataerror_i),
        .gt2_eyescantrigger_in          (tied_to_ground_i),
        //----------------- Receive Ports - Clock Correction Ports -----------------
        .gt2_rxclkcorcnt_out            (gt2_rxclkcorcnt_i),
        //---------------- Receive Ports - FPGA RX interface Ports -----------------
        .gt2_rxdata_out                 (gt2_rxdata_i),
        //---------------- Receive Ports - RX 8B/10B Decoder Ports -----------------
        .gt2_rxdisperr_out              (gt2_rxdisperr_i),
        .gt2_rxnotintable_out           (gt2_rxnotintable_i),
        //------------------------- Receive Ports - RX AFE -------------------------
        .gt2_gtxrxp_in                  (RXP_IN[2]),
        //---------------------- Receive Ports - RX AFE Ports ----------------------
        .gt2_gtxrxn_in                  (RXN_IN[2]),
        //------------ Receive Ports - RX Byte and Word Alignment Ports ------------
//        .gt2_rxbyteisaligned_out        (gt2_rxbyteisaligned_i),
        .gt2_rxcommadet_out             (gt2_rxcommadet_i),
        //------------------- Receive Ports - RX Equalizer Ports -------------------
        .gt2_rxdfelpmreset_in           (tied_to_ground_i),
        .gt2_rxmonitorout_out           (gt2_rxmonitorout_i),
        .gt2_rxmonitorsel_in            (2'b00),
        //------------- Receive Ports - RX Fabric Output Control Ports -------------
        .gt2_rxoutclkfabric_out         (gt2_rxoutclkfabric_i),
        //----------- Receive Ports - RX Initialization and Reset Ports ------------
        .gt2_gtrxreset_in               (tied_to_ground_i),
        .gt2_rxpmareset_in              (gt2_rxpmareset_i),
        //----------------- Receive Ports - RX8B/10B Decoder Ports -----------------
        .gt2_rxchariscomma_out          (gt2_rxchariscomma_i),
        .gt2_rxcharisk_out              (gt2_rxcharisk_i),
        //------------ Receive Ports -RX Initialization and Reset Ports ------------
        .gt2_rxresetdone_out            (gt2_rxresetdone_i),
        //------------------- TX Initialization and Reset Ports --------------------
        .gt2_gttxreset_in               (tied_to_ground_i),
        .gt2_txuserrdy_in               (tied_to_vcc_i),
        //---------------- Transmit Ports - TX Data Path interface -----------------
        .gt2_txdata_in                  (gt2_txdata_i),
        //-------------- Transmit Ports - TX Driver and OOB signaling --------------
        .gt2_gtxtxn_out                 (TXN_OUT[2]),
        .gt2_gtxtxp_out                 (TXP_OUT[2]),
        //--------- Transmit Ports - TX Fabric Clock Output Control Ports ----------
        .gt2_txoutclkfabric_out         (gt2_txoutclkfabric_i),
        .gt2_txoutclkpcs_out            (gt2_txoutclkpcs_i),
        //------------------- Transmit Ports - TX Gearbox Ports --------------------
        .gt2_txcharisk_in               (gt2_txcharisk_i),
        //----------- Transmit Ports - TX Initialization and Reset Ports -----------
        .gt2_txresetdone_out            (gt2_txresetdone_i),



        //_____________________________________________________________________
        //_____________________________________________________________________
        //GT3  (X1Y3)

        //-------------------------- Channel - DRP Ports  --------------------------
        .gt3_drpaddr_in                 (gt3_drpaddr_i),
        .gt3_drpdi_in                   (gt3_drpdi_i),
        .gt3_drpdo_out                  (gt3_drpdo_i),
        .gt3_drpen_in                   (gt3_drpen_i),
        .gt3_drprdy_out                 (gt3_drprdy_i),
        .gt3_drpwe_in                   (gt3_drpwe_i),
        //------------------------- Digital Monitor Ports --------------------------
        .gt3_dmonitorout_out            (gt3_dmonitorout_i),
        //----------------------------- Loopback Ports -----------------------------
        .gt3_loopback_in                (gt3_loopback_i),
        //------------------- RX Initialization and Reset Ports --------------------
        .gt3_eyescanreset_in            (tied_to_ground_i),
        .gt3_rxuserrdy_in               (tied_to_vcc_i),
        //------------------------ RX Margin Analysis Ports ------------------------
        .gt3_eyescandataerror_out       (gt3_eyescandataerror_i),
        .gt3_eyescantrigger_in          (tied_to_ground_i),
        //----------------- Receive Ports - Clock Correction Ports -----------------
        .gt3_rxclkcorcnt_out            (gt3_rxclkcorcnt_i),
        //---------------- Receive Ports - FPGA RX interface Ports -----------------
        .gt3_rxdata_out                 (gt3_rxdata_i),
        //---------------- Receive Ports - RX 8B/10B Decoder Ports -----------------
        .gt3_rxdisperr_out              (gt3_rxdisperr_i),
        .gt3_rxnotintable_out           (gt3_rxnotintable_i),
        //------------------------- Receive Ports - RX AFE -------------------------
        .gt3_gtxrxp_in                  (RXP_IN[3]),
        //---------------------- Receive Ports - RX AFE Ports ----------------------
        .gt3_gtxrxn_in                  (RXN_IN[3]),
        //------------ Receive Ports - RX Byte and Word Alignment Ports ------------
//        .gt3_rxbyteisaligned_out        (gt3_rxbyteisaligned_i),
        .gt3_rxcommadet_out             (gt3_rxcommadet_i),
        //------------------- Receive Ports - RX Equalizer Ports -------------------
        .gt3_rxdfelpmreset_in           (tied_to_ground_i),
        .gt3_rxmonitorout_out           (gt3_rxmonitorout_i),
        .gt3_rxmonitorsel_in            (2'b00),
        //------------- Receive Ports - RX Fabric Output Control Ports -------------
        .gt3_rxoutclkfabric_out         (gt3_rxoutclkfabric_i),
        //----------- Receive Ports - RX Initialization and Reset Ports ------------
        .gt3_gtrxreset_in               (tied_to_ground_i),
        .gt3_rxpmareset_in              (gt3_rxpmareset_i),
        //----------------- Receive Ports - RX8B/10B Decoder Ports -----------------
        .gt3_rxchariscomma_out          (gt3_rxchariscomma_i),
        .gt3_rxcharisk_out              (gt3_rxcharisk_i),
        //------------ Receive Ports -RX Initialization and Reset Ports ------------
        .gt3_rxresetdone_out            (gt3_rxresetdone_i),
        //------------------- TX Initialization and Reset Ports --------------------
        .gt3_gttxreset_in               (tied_to_ground_i),
        .gt3_txuserrdy_in               (tied_to_vcc_i),
        //---------------- Transmit Ports - TX Data Path interface -----------------
        .gt3_txdata_in                  (gt3_txdata_i),
        //-------------- Transmit Ports - TX Driver and OOB signaling --------------
        .gt3_gtxtxn_out                 (TXN_OUT[3]),
        .gt3_gtxtxp_out                 (TXP_OUT[3]),
        //--------- Transmit Ports - TX Fabric Clock Output Control Ports ----------
        .gt3_txoutclkfabric_out         (gt3_txoutclkfabric_i),
        .gt3_txoutclkpcs_out            (gt3_txoutclkpcs_i),
        //------------------- Transmit Ports - TX Gearbox Ports --------------------
        .gt3_txcharisk_in               (gt3_txcharisk_i),
        //----------- Transmit Ports - TX Initialization and Reset Ports -----------
        .gt3_txresetdone_out            (gt3_txresetdone_i),


        //____________________________COMMON PORTS________________________________
        .gt0_qplllock_out(),
        .gt0_qpllrefclklost_out(),
        .gt0_qplloutclk_out(),
        .gt0_qplloutrefclk_out(),
        .sysclk_in(clk_in_pll)
        );

 
    //***********************************************************************//
    //                                                                       //
    //--------------------------- User Module Resets-------------------------//
    //                                                                       //
    //***********************************************************************//
    // All the User Modules i.e. FRAME_GEN, FRAME_CHECK and the sync modules
    // are held in reset till the RESETDONE goes high. 
    // The RESETDONE is registered a couple of times on *USRCLK2 and connected 
    // to the reset of the modules
    
    always @(posedge gt0_rxusrclk2_i or negedge gt0_rxresetdone_i)
    begin
        if (!gt0_rxresetdone_i)
        begin
            gt0_rxresetdone_r    <=   `DLY 1'b0;
            gt0_rxresetdone_r2   <=   `DLY 1'b0;
            gt0_rxresetdone_r3   <=   `DLY 1'b0;
        end
        else
        begin
            gt0_rxresetdone_r    <=   `DLY gt0_rxresetdone_i;
            gt0_rxresetdone_r2   <=   `DLY gt0_rxresetdone_r;
            gt0_rxresetdone_r3   <=   `DLY gt0_rxresetdone_r2;
        end
    end

    
    
    always @(posedge  gt0_txusrclk2_i or negedge gt0_txfsmresetdone_i)
    begin
        if (!gt0_txfsmresetdone_i)
        begin
            gt0_txfsmresetdone_r    <=   `DLY 1'b0;
            gt0_txfsmresetdone_r2   <=   `DLY 1'b0;
        end
        else
        begin
            gt0_txfsmresetdone_r    <=   `DLY gt0_txfsmresetdone_i;
            gt0_txfsmresetdone_r2   <=   `DLY gt0_txfsmresetdone_r;
        end
    end

    always @(posedge gt1_rxusrclk2_i or negedge gt1_rxresetdone_i)
    begin
        if (!gt1_rxresetdone_i)
        begin
            gt1_rxresetdone_r    <=   `DLY 1'b0;
            gt1_rxresetdone_r2   <=   `DLY 1'b0;
            gt1_rxresetdone_r3   <=   `DLY 1'b0;
        end
        else
        begin
            gt1_rxresetdone_r    <=   `DLY gt1_rxresetdone_i;
            gt1_rxresetdone_r2   <=   `DLY gt1_rxresetdone_r;
            gt1_rxresetdone_r3   <=   `DLY gt1_rxresetdone_r2;
        end
    end

    always @(posedge  gt1_txusrclk2_i or negedge gt1_txfsmresetdone_i)
    begin
        if (!gt1_txfsmresetdone_i)
        begin
            gt1_txfsmresetdone_r    <=   `DLY 1'b0;
            gt1_txfsmresetdone_r2   <=   `DLY 1'b0;
        end
        else
        begin
            gt1_txfsmresetdone_r    <=   `DLY gt1_txfsmresetdone_i;
            gt1_txfsmresetdone_r2   <=   `DLY gt1_txfsmresetdone_r;
        end
    end

    always @(posedge gt2_rxusrclk2_i or negedge gt2_rxresetdone_i)
    begin
        if (!gt2_rxresetdone_i)
        begin
            gt2_rxresetdone_r    <=   `DLY 1'b0;
            gt2_rxresetdone_r2   <=   `DLY 1'b0;
            gt2_rxresetdone_r3   <=   `DLY 1'b0;
        end
        else
        begin
            gt2_rxresetdone_r    <=   `DLY gt2_rxresetdone_i;
            gt2_rxresetdone_r2   <=   `DLY gt2_rxresetdone_r;
            gt2_rxresetdone_r3   <=   `DLY gt2_rxresetdone_r2;
        end
    end

    always @(posedge  gt2_txusrclk2_i or negedge gt2_txfsmresetdone_i)
    begin
        if (!gt2_txfsmresetdone_i)
        begin
            gt2_txfsmresetdone_r    <=   `DLY 1'b0;
            gt2_txfsmresetdone_r2   <=   `DLY 1'b0;
        end
        else
        begin
            gt2_txfsmresetdone_r    <=   `DLY gt2_txfsmresetdone_i;
            gt2_txfsmresetdone_r2   <=   `DLY gt2_txfsmresetdone_r;
        end
    end

    always @(posedge gt3_rxusrclk2_i or negedge gt3_rxresetdone_i)
    begin
        if (!gt3_rxresetdone_i)
        begin
            gt3_rxresetdone_r    <=   `DLY 1'b0;
            gt3_rxresetdone_r2   <=   `DLY 1'b0;
            gt3_rxresetdone_r3   <=   `DLY 1'b0;
        end
        else
        begin
            gt3_rxresetdone_r    <=   `DLY gt3_rxresetdone_i;
            gt3_rxresetdone_r2   <=   `DLY gt3_rxresetdone_r;
            gt3_rxresetdone_r3   <=   `DLY gt3_rxresetdone_r2;
        end
    end

    always @(posedge  gt3_txusrclk2_i or negedge gt3_txfsmresetdone_i)
    begin
        if (!gt3_txfsmresetdone_i)
        begin
            gt3_txfsmresetdone_r    <=   `DLY 1'b0;
            gt3_txfsmresetdone_r2   <=   `DLY 1'b0;
        end
        else
        begin
            gt3_txfsmresetdone_r    <=   `DLY gt3_txfsmresetdone_i;
            gt3_txfsmresetdone_r2   <=   `DLY gt3_txfsmresetdone_r;
        end
    end
    //-------------------------Debug Signals assignment--------------------

    //------------ optional Ports assignments --------------
    assign  gt0_loopback_i                       =  3'b000;//001 Ϊ�Ի�,000Ϊ����
     //------GTH/GTP
    assign  gt0_rxdfelpmreset_i                  =  tied_to_ground_i;
    assign  gt0_rxpmareset_i                     =  tied_to_ground_i;
    assign  gt1_loopback_i                       =  3'b000;
     //------GTH/GTP
    assign  gt1_rxdfelpmreset_i                  =  tied_to_ground_i;
    assign  gt1_rxpmareset_i                     =  tied_to_ground_i;
    assign  gt2_loopback_i                       =  3'b000;
     //------GTH/GTP
    assign  gt2_rxdfelpmreset_i                  =  tied_to_ground_i;
    assign  gt2_rxpmareset_i                     =  tied_to_ground_i;
    assign  gt3_loopback_i                       =  3'b000;
     //------GTH/GTP
    assign  gt3_rxdfelpmreset_i                  =  tied_to_ground_i;
    assign  gt3_rxpmareset_i                     =  tied_to_ground_i;
    //------------------------------------------------------
    // assign resets for frame_gen modules
    assign  gt0_tx_system_reset_c = !gt0_txfsmresetdone_r2;
    assign  gt1_tx_system_reset_c = !gt1_txfsmresetdone_r2;
    assign  gt2_tx_system_reset_c = !gt2_txfsmresetdone_r2;
    assign  gt3_tx_system_reset_c = !gt3_txfsmresetdone_r2;
    
    // assign resets for frame_check modules
    assign  gt0_rx_system_reset_c = !gt0_rxresetdone_r3;
    assign  gt1_rx_system_reset_c = !gt1_rxresetdone_r3;
    assign  gt2_rx_system_reset_c = !gt2_rxresetdone_r3;
    assign  gt3_rx_system_reset_c = !gt3_rxresetdone_r3;

    assign  gt0_drpaddr_i   = 9'd0;
    assign  gt0_drpdi_i     = 16'd0;
    assign  gt0_drpen_i     = 1'b0;
    assign  gt0_drpwe_i     = 1'b0;
    assign  gt1_drpaddr_i   = 9'd0;
    assign  gt1_drpdi_i     = 16'd0;
    assign  gt1_drpen_i     = 1'b0;
    assign  gt1_drpwe_i     = 1'b0;
    assign  gt2_drpaddr_i   = 9'd0;
    assign  gt2_drpdi_i     = 16'd0;
    assign  gt2_drpen_i     = 1'b0;
    assign  gt2_drpwe_i     = 1'b0;
    assign  gt3_drpaddr_i   = 9'd0;
    assign  gt3_drpdi_i     = 16'd0;
    assign  gt3_drpen_i     = 1'b0;
    assign  gt3_drpwe_i     = 1'b0;
    assign  soft_reset_i    = powerOnRst;     



///////////////////////////////////////////////////////////////////////////////  
    ///// OPTICAL PORT INOUT DATA PROCESSING /////
/////////////////////////////////////////////////////////////////////////////// 

    wire        vio_port_sel        ;
    reg         sfp_output_data_en  ; // 32x_to_8x output signal  
    reg [7:0]   sfp_output_data     ; // 32x_to_8x output signal  
    wire        sfp_input_data_en   ; // 8x_to_32x input signal  
    wire [7:0]  sfp_input_data      ; // 8x_to_32x input signal  

    data_32x_8x inst_gt0_data_32x_8x ( 
       .i_clk_out_100M           (clk_in_pll        ),  
       .i_clk_125M               (gt2_rxusrclk2_i   ),
       .i_rst                    (RST_FROM_13P_d2   ),
       .iv_data_tx               (gt2_rxdata_i      ),
       .iv_data_tx_k             (gt2_rxcharisk_i   ),
       .frame_cnt                (gt2_frame_cnt     ),
       .o_total_bitrate_en       (gtx_bitrate_2_en  ),
       .ov_total_bitrate         (gtx_bitrate_2     ),       
       .ov_data                  (gt2_ov_data       ),
       .ov_data_en               (gt2_ov_data_en    )
    );
      
    data_32x_8x inst_gt1_data_32x_8x ( 
       .i_clk_out_100M           (clk_in_pll        ),  
       .i_clk_125M               (gt3_rxusrclk2_i   ),
       .i_rst                    (RST_FROM_13P_d2   ),
       .iv_data_tx               (gt3_rxdata_i      ),
       .iv_data_tx_k             (gt3_rxcharisk_i   ),
       .frame_cnt                (gt3_frame_cnt     ),
       .o_total_bitrate_en       (gtx_bitrate_3_en  ),
       .ov_total_bitrate         (gtx_bitrate_3     ),       
       .ov_data                  (gt3_ov_data       ),
       .ov_data_en               (gt3_ov_data_en    )
    );

    wire [1:0] vio_frame_len;
    vio_sfp_port_sel vio_sfp_port_sel_inst(
        .clk        (clk_in_pll),
        .probe_out0 (vio_port_sel),
        .probe_out1 (vio_frame_len)
    );

    
    always @(posedge clk_in_pll or posedge RST_FROM_13P_d2)
    begin
        if (RST_FROM_13P_d2)
        begin
            sfp_output_data_en <= 1'd0;
            sfp_output_data    <= 8'd0;
        end
        else if (vio_port_sel == 1'd0) 
        begin
            sfp_output_data_en <= gt2_ov_data_en;
            sfp_output_data    <= gt2_ov_data;
        end
        else
        begin
            sfp_output_data_en <= gt3_ov_data_en;
            sfp_output_data    <= gt3_ov_data;
        end
    end
      
    ila_spf ila_spf_i0 (
    	.clk    (clk_in_pll         ), // input wire clk
    	.probe0 (sfp_output_data_en ), // input wire [0:0]  probe0  
    	.probe1 (sfp_output_data    )  // input wire [7:0]  probe1 
    ); 
      
    vio_test vio_test_inst(
        .clk        (clk_in_pll),
        .probe_out0 (vio_rst),
        .probe_out1 (start)
    );

    ila_ttt ila_tttt (
    	.clk    (gt2_txusrclk2_i), // input wire clk
    	.probe0 (gt2_txcharisk_i), // input wire [0:0]  probe0  
    	.probe1 (gt2_txdata_i   ), // input wire [31:0]  probe1 
    	.probe2 (gt3_txcharisk_i), // input wire [0:0]  probe2 
    	.probe3 (gt3_txdata_i   )
    ); 

    //////////////////////////////////////////////////
    wire        lvds_to_gt_en  ;
    wire [7:0]  lvds_to_gt_data;
    assign lvds_to_gt_en    = sfp_input_data_en ;
    assign lvds_to_gt_data  = sfp_input_data    ;

    wire        gen_sfp_en  ; 
    wire [7:0]  gen_sfp_data; 

    data_8x_32x_v2_gk inst_gt0_data_8x_32x_gk
    (
       .i_rst               (RST_FROM_13P_d2),
       .i_clk_out_125M      (gt2_txusrclk2_i),
       .i_clk_100M          (clk_in_pll     ),

       .iv_data             (lvds_to_gt_data),
       .i_data_en           (lvds_to_gt_en  ),

       .ov_data_tx          (gt2_txdata_i   ),
       .ov_data_tx_k        (gt2_txcharisk_i)
    );

    data_8x_32x_v2_gk inst_gt1_data_8x_32x_gk
    (
       .i_rst               (RST_FROM_13P_d2),
       .i_clk_out_125M      (gt3_txusrclk2_i),
       .i_clk_100M          (clk_in_pll     ),

       .iv_data             (gen_sfp_data   ),
       .i_data_en           (gen_sfp_en     ),

       .ov_data_tx          (gt3_txdata_i   ),
       .ov_data_tx_k        (gt3_txcharisk_i)
    );

    wire start_flag;
    wire gen_package_start;
    wire [7:0] gen_package_num;

    assign start_flag = start||gen_package_start;
    
    Frame_Generate
    inst_Frame_Generate( 
        .i_clk              (clk_in_pll     ),
        .i_rst              (RST_FROM_13P_d2||start_flag),
        
        .iv_frame_len       (vio_frame_len  ),
        .iv_package_num     (gen_package_num),
        .o_frame_ena        (gen_sfp_en     ),
        .ov_frame_data      (gen_sfp_data   )
    );

    ila_sfp_frame_gen inst_ila_sfp_frame_gen
    (
        .clk                (clk_in_pll     ),
        .probe0             (gen_sfp_en     ),
        .probe1             (gen_sfp_data   )
    );


///////////////////////////////////////////////////////////////////////////////  
    ///// OPTICAL DATA RESHAPE MODULE /////
/////////////////////////////////////////////////////////////////////////////// 

    wire        net_frame_type_en;
    wire [15:0] net_frame_type;

    // output signal along with clk_in_pll
    signalling_z7_reshape_back_data inst_signalling_z7_reshape_back_data( 
        .i_power_rst         (RST_FROM_13P_d2   ),

        .rx_clk_98_208M      (lvds_clk_out      ),
        .i_13p_back_en       (lvds_data_out[8]  ),
        .iv_13p_back_data    (lvds_data_out[7:0]),

        .clk_in_100M         (clk_in_pll        ),
        .i_sfp_data_en       (sfp_output_data_en), // 32x_to_8x output signal
        .iv_sfp_data         (sfp_output_data   ), // 32x_to_8x output signal
        .o_sfp_data_en       (sfp_input_data_en ), // 8x_to_32x input signal  
        .ov_sfp_data         (sfp_input_data    ), // 8x_to_32x input signal  

        .i_ps_net_en         (net_to_lvds_en    ),
        .iv_ps_net_data      (net_to_lvds_data  ),
        .o_ps_net_en         (lvds_to_net_en    ),
        .ov_ps_net_data      (lvds_to_net_data  ),

        .o_package_num_en    (gen_package_start ),
        .ov_package_num      (gen_package_num   ),
        
        .o_host_machine_rst  (host_machine_rst  ),
        .o_net_frame_type_en (net_frame_type_en ),
        .ov_net_frame_type   (net_frame_type    )
    );

    assign system_reset = host_machine_rst && fifo_empty;

    
///////////////////////////////////////////////////////////////////////////////  
    ///// BOARD LED GENERATE /////
/////////////////////////////////////////////////////////////////////////////// 
    
    reg [31:0] LED1_off_cnt;
    reg [31:0] LED2_off_cnt;
 
    // OPTICAL PORT LED CONTROL 
    always @(posedge clk_in_pll or posedge RST_FROM_13P_d2)
    begin
        if (RST_FROM_13P_d2) begin
            optical_port_LED <= 1'd0;
            LED1_off_cnt <= 32'd0;
        end
        else begin
//        else if (net_frame_type == 16'hA1FF || net_frame_type == 16'hA2FF) begin // optical transmit mode
            if (sfp_output_data_en)
                LED1_off_cnt <= 32'd1;
            else if (LED1_off_cnt < 32'd3000000000)
                LED1_off_cnt <= LED1_off_cnt + 1;

            if (LED1_off_cnt >= 32'd3000000000) // LED turns off without receiving optical port signal after 30s 
                optical_port_LED <= 1'd0;
            else 
                optical_port_LED <= sfp_output_data_en;
//        end
//        else begin
//            optical_port_LED <= 1'd0;
//            LED1_off_cnt <= 32'd0;
        end
    end

    // NET PORT LED CONTROL 
    always @(posedge clk_in_pll or posedge RST_FROM_13P_d2)
    begin
        if (RST_FROM_13P_d2) begin
            net_port_LED <= 1'd0;
            LED2_off_cnt <= 32'd0;
        end
        else begin
            if (net_to_lvds_en)
                LED2_off_cnt <= 32'd0;
            else if (LED1_off_cnt < 32'd3000000000)
                LED2_off_cnt <= LED2_off_cnt + 1;

            if (LED2_off_cnt >= 32'd3000000000) // LED turns off without receiving net port signal after 30s 
                net_port_LED <= 1'd0;
            else 
                net_port_LED <= 1'd1; 
        end
    end
    
    // downlink/uplink data transmit
    always @(posedge clk_in_pll or posedge RST_FROM_13P_d2)
    begin
        if (RST_FROM_13P_d2) begin
            downlink_data_LED   <= 1'd0;
            uplink_data_LED     <= 1'd0;
        end
        else begin
            downlink_data_LED   <= (net_frame_type == 16'hA121) ? 1'd1:1'd0;
            uplink_data_LED     <= (net_frame_type == 16'hA222) ? 1'd1:1'd0;
        end
    end
    
//    ila_LED ila_LED0(
//    	.clk(clk_in_pll), // input wire clk
//    	.probe0(optical_port_LED), 
//    	.probe1(net_port_LED), 
//    	.probe2(downlink_data_LED), 
//    	.probe3(uplink_data_LED), 
//    	.probe4(LED1_off_cnt), 
//    	.probe5(LED2_off_cnt)  
//    );


///////////////////////////////////////////////////////////////////////////////  
    ///// LVDS INOUT DATA GENERATE /////
/////////////////////////////////////////////////////////////////////////////// 

    wire [17:0] lvds_data_in;

    assign   lvds_data_in[8]     = net_to_lvds_en  ;
    assign   lvds_data_in[7:0]   = net_to_lvds_data;
    assign   lvds_data_in[17]    = sfp_output_data_en;
    assign   lvds_data_in[16:9]  = sfp_output_data   ;

    ///////////////////////////////////////////////////////////////////////////////

    // Z7 DATA TO 13P
    OBUFDS OBUFDS_CLK (
      .O(TX_LVDS_13P_CLK_P),   // 1-bit output: Diff_p output (connect directly to top-level port)
      .OB(TX_LVDS_13P_CLK_N), // 1-bit output: Diff_n output (connect directly to top-level port)
      .I(clk_in_pll)    // 1-bit input: Buffer input
    );   

    genvar i;
    generate
    for (i = 0; i < 18; i = i + 1) begin : module_instances
        OBUFDS OBUFDS_IDX (
          .O(TX_LVDS_13P_P[i]),   // 1-bit output: Diff_p output (connect directly to top-level port)
          .OB(TX_LVDS_13P_N[i]), // 1-bit output: Diff_n output (connect directly to top-level port)
          .I(lvds_data_in[i])    // 1-bit input: Buffer input
       );    
    end
    endgenerate
    
    ///////////////////////////////////////////////////////////////////////////////

    // 13P DATA TO Z7
    IBUFDS IBUFDS_CLK (
      .I(RX_LVDS_13P_CLK_P),   // 1-bit output: Diff_p output (connect directly to top-level port)
      .IB(RX_LVDS_13P_CLK_N),  // 1-bit output: Diff_n output (connect directly to top-level port)
      .O(lvds_clk_out)    // 1-bit input: Buffer input
    );   
    genvar idx;
    generate
    for (idx = 0; idx < 18; idx = idx + 1) begin : module_instances2
        IBUFDS IBUFDS_IDX (
          .I(RX_LVDS_13P_P[idx]),   // 1-bit output: Diff_p output (connect directly to top-level port)
          .IB(RX_LVDS_13P_N[idx]), // 1-bit output: Diff_n output (connect directly to top-level port)
          .O(lvds_data_out[idx])    // 1-bit input: Buffer input
       );    
    end
    endgenerate  

    ila_lvds_back ila_lvds_back0 (
    	.clk(lvds_clk_out), // input wire clk
    	.probe0(lvds_data_out) // input wire [17:0]  probe0  
    );

    ///////////////////////////////////////////////////////////////////////////////

endmodule