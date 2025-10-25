----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 2022/07/30 10:28:01
-- Design Name: 
-- Module Name: data_8x_32x - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description:     ��ģ��Ϊ��ڷ��Ͷˣ�������V7оƬ������8�������ݺ�1����ʹ���źţ�ת��Ϊ32�������ݺ�4����K�룬��ͨ����ڷ��͵�IP�ؼ��豸��
--                  ����Ч�����ֽ�����Ϊ4��������ʱ�������ֽ�"XX"�ճ�4���������������ڷ��ͳ�ȥ��������sop"FDB55050"��eop"FDB5AAAA"
--                  ����������Ч���ݰ�ʱ������idleΪ"FBFBFBBC"
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity data_8x_32x_v2_gk is
Port (
       i_rst:                   in std_logic; 
       i_clk_out_125M:          in std_logic;
       i_clk_100M:              in std_logic;
       
--       t_sync_head           : in  std_logic_vector(31 downto 0);  --ͬ��ͷ 
--       iv_t_frm_type         : in  std_logic_vector(7 downto 0);
--       iv_s_frm_type         : in  std_logic_vector(7 downto 0);
--       iv_pkg_type10         : in  std_logic_vector(79 downto 0);
       
       iv_data:                 in std_logic_vector(7 downto 0);
       i_data_en:               in std_logic;
       
--       o_total_bitrate_en:      out std_logic;
--       ov_total_bitrate:        out std_logic_vector(31 downto 0);    
       ov_data_tx:              out std_logic_vector(31 downto 0);
       ov_data_tx_k:            out std_logic_vector(3 downto 0)
      );
end data_8x_32x_v2_gk;

architecture Behavioral of data_8x_32x_v2_gk is
  
COMPONENT fifo_generator_8_to_32bit
  PORT (
    wr_clk : IN STD_LOGIC;
    rd_clk : IN STD_LOGIC;
    din : IN STD_LOGIC_VECTOR(8 DOWNTO 0);
    wr_en : IN STD_LOGIC;
    rd_en : IN STD_LOGIC;
    dout : OUT STD_LOGIC_VECTOR(35 DOWNTO 0);
    full : OUT STD_LOGIC;
    empty : OUT STD_LOGIC;
    valid : OUT STD_LOGIC;
    rd_data_count : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
    wr_data_count : OUT STD_LOGIC_VECTOR(9 DOWNTO 0)
  );
END COMPONENT;

COMPONENT ila_frame_check_gtx_trans

PORT (
	clk : IN STD_LOGIC;

	probe0 : IN STD_LOGIC_VECTOR(63 DOWNTO 0); 
	probe1 : IN STD_LOGIC_VECTOR(31 DOWNTO 0); 
	probe2 : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
	probe3 : IN STD_LOGIC_VECTOR(31 DOWNTO 0)
);
END COMPONENT  ;

COMPONENT fifo_generator_bitrate_gtx
  PORT (
    rst : IN STD_LOGIC;
    wr_clk : IN STD_LOGIC;
    rd_clk : IN STD_LOGIC;
    din : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
    wr_en : IN STD_LOGIC;
    rd_en : IN STD_LOGIC;
    dout : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
    full : OUT STD_LOGIC;
    empty : OUT STD_LOGIC;
    valid : OUT STD_LOGIC;
    wr_rst_busy : OUT STD_LOGIC;
    rd_rst_busy : OUT STD_LOGIC
  );
END COMPONENT;

signal iv_data_d1        : std_logic_vector(7 downto 0);
signal i_data_en_d1      : std_logic;
signal byte_cnt          : std_logic_vector(3 downto 0);                          --����v7оƬ���͹������ֽ����Ƿ�Ϊ4�������������ǵĻ��͵ò����ֽڴյ�4��������
constant idle            : std_logic_vector(31 downto 0):=X"FBFBFBBC";
constant frame_sop       : std_logic_vector(31 downto 0):=x"5050B5FD";
constant frame_eop       : std_logic_vector(31 downto 0):=x"AAAAB5FD";
constant frame_supp      : std_logic_vector(7 downto 0):=x"FB";
constant frame_supp1     : std_logic_vector(7 downto 0):=x"FB";                  
-----------fifo_8x_32x signal--------------
signal fifo_8x_32x_wr_en : std_logic;
signal fifo_8x_32x_rd_en : std_logic;
signal fifo_8x_32x_empty : std_logic;
signal fifo_8x_32x_valid : std_logic;
signal fifo_8x_32x_rd_en_d1 : std_logic;
signal fifo_8x_32x_rd_en_d2 : std_logic;
signal fifo_8x_32x_din   : std_logic_vector(8 downto 0);
signal fifo_8x_32x_dout  : std_logic_vector(35 downto 0);
signal fifo_8x_32x_full  : std_logic_vector(0 downto 0);

signal fifo_8x_32x_wr_en_d1 : std_logic; 
signal fifo_8x_32x_wr_en_d2 : std_logic; 
signal fifo_8x_32x_valid_d1 : std_logic;

signal rst_100M          : std_logic; 
signal rst_100M_d1       : std_logic;

-----------------------register signal------------------ 
signal frame_plot_num    : std_logic_vector(31 downto 0);
signal ov_data_tx_temp   : std_logic_vector(31 downto 0);  
signal ov_data_tx_k_temp : std_logic_vector(3 downto 0);

signal num_bitrate       : std_logic_vector(31 downto 0); 
signal count_bitrate     : std_logic_vector(31 downto 0); 
signal fifo_bitrate_din               : std_logic_vector(31 downto 0);
signal fifo_bitrate_wr_en             : std_logic                    ;
signal fifo_bitrate_rd_en             : std_logic                    ;
signal fifo_bitrate_dout              : std_logic_vector(31 downto 0);
signal fifo_bitrate_full              : std_logic                    ;
signal fifo_bitrate_empty             : std_logic                    ;
signal fifo_bitrate_valid             : std_logic                    ;
signal fifo_bitrate_wr_rst_busy       : std_logic                    ;
signal fifo_bitrate_rd_rst_busy       : std_logic                    ;

------------------------------------separate frame-----------------------------per frame
COMPONENT frame_check_tran_and_crc_z7_v2 
Port (
    i_rst                 : in  std_logic;
    i_clk                 : in  std_logic;--100M
    i_data_en             : in  std_logic;
    iv_pkt_din            : in  std_logic_vector(7 downto 0);--descramble data in  
    t_sync_head           : in  std_logic_vector(31 downto 0);  --ͬ��ͷ 
    iv_t_frm_type         : in  std_logic_vector(7 downto 0);
    iv_s_frm_type         : in  std_logic_vector(7 downto 0);
    i_broadcast_en        : in  std_logic;      
    o_frm_trasmitting     : out std_logic;                    --����һ֡�Ƿ��ڴ���1-��ʾ�ڴ���0-��ʾ��·����
    o_frm_first           : out std_logic;                    --֡ͷ��ʶ
    o_frm_last            : out std_logic;                    --֡β��ʶ
    ov_pkt_dout           : out std_logic_vector(7 downto 0);--��Ч֡
    o_en                  : out std_logic;                    --��Ч֡ʹ�� 
    ov_frame_length_add   : out std_logic_vector(15 downto 0);                     
    o_frame_length_add_en : out std_logic
 );
end COMPONENT;

component FRAME_CHECK_CNT1 is
  Port (
   i_rst:in std_logic;
   i_clk:in std_logic;--100M
   i_data_en :in std_logic;
   pkt_din   :in std_logic_vector(7 downto 0);--descramble data in
   clear_flag       : in std_logic;  
   t_sync_head      : in std_logic_vector(31 downto 0);  --ͬ��ͷ 
   b_frm_type       : in std_logic_vector(7 downto 0);   --ҵ��֡
   s_frm_type       : in std_logic_vector(7 downto 0);   --����֡
   ov_frame_cnt:out std_logic_vector(31 downto 0);
   ov_frame_signal_num:out std_logic_vector(31 downto 0);
   ov_frame_bus_num:out std_logic_vector(31 downto 0);
   ov_frames_rignum:out std_logic_vector(31 downto 0);--����֡������
   ov_frameb_rignum:out std_logic_vector(31 downto 0);
   ila_flag     : out std_logic;
   o_crc_error  : out std_logic;
   o_crc_right  : out std_logic
   );
end component;

signal frame_signal_num    : std_logic_vector(31 downto 0);
signal frame_bus_num       : std_logic_vector(31 downto 0);
signal frames_rignum       : std_logic_vector(31 downto 0);
signal frameb_rignum       : std_logic_vector(31 downto 0);
signal crc_error                  : std_logic; 
signal crc_right                  : std_logic; 

signal frm_first_trans                  : std_logic;                   
signal frm_last_trans                   : std_logic;                   
signal pkt_dout_trans                   : std_logic_vector(7 downto 0);
signal en_trans                         : std_logic;   
signal frame_length_add                 : std_logic_vector(15 downto 0);
signal frame_length_add_en              : std_logic;  

signal frm_first_trans_0                :std_logic;                   
signal frm_last_trans_0                 :std_logic;                   
signal pkt_dout_trans_0                 :std_logic_vector(7 downto 0);
signal en_trans_0                       :std_logic;   
signal frame_length_add_0               : std_logic_vector(15 downto 0);
signal frame_length_add_en_0            : std_logic;

signal frm_first_trans_1                :std_logic;                   
signal frm_last_trans_1                 :std_logic;                   
signal pkt_dout_trans_1                 :std_logic_vector(7 downto 0);
signal en_trans_1                       :std_logic;   
signal frame_length_add_1               : std_logic_vector(15 downto 0);
signal frame_length_add_en_1            : std_logic;

signal frm_first_trans_2                :std_logic;                   
signal frm_last_trans_2                 :std_logic;                   
signal pkt_dout_trans_2                 :std_logic_vector(7 downto 0);
signal en_trans_2                       :std_logic;   
signal frame_length_add_2               : std_logic_vector(15 downto 0);
signal frame_length_add_en_2            : std_logic;

signal frm_first_trans_3                :std_logic;                   
signal frm_last_trans_3                 :std_logic;                   
signal pkt_dout_trans_3                 :std_logic_vector(7 downto 0);
signal en_trans_3                       :std_logic;   
signal frame_length_add_3               : std_logic_vector(15 downto 0);
signal frame_length_add_en_3            : std_logic;

signal frm_first_trans_4                :std_logic;                   
signal frm_last_trans_4                 :std_logic;                   
signal pkt_dout_trans_4                 :std_logic_vector(7 downto 0);
signal en_trans_4                       :std_logic;   
signal frame_length_add_4               : std_logic_vector(15 downto 0);
signal frame_length_add_en_4            : std_logic;
             
signal final_pkt_dout_trans             : std_logic_vector(7 downto 0);
signal final_en_trans                   : std_logic;   
signal final_frame_length_add           : std_logic_vector(15 downto 0);
signal final_frame_length_add_en        : std_logic;  


COMPONENT fifo_generator_gtx_tran_out_length
  PORT (
    rst           : IN STD_LOGIC;
    wr_clk        : IN STD_LOGIC;
    rd_clk        : IN STD_LOGIC;
    din           : IN STD_LOGIC_VECTOR(15 DOWNTO 0);
    wr_en         : IN STD_LOGIC;
    rd_en         : IN STD_LOGIC;
    dout          : OUT STD_LOGIC_VECTOR(15 DOWNTO 0);
    full          : OUT STD_LOGIC;
    empty         : OUT STD_LOGIC;
    valid         : OUT STD_LOGIC;
    rd_data_count : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
    wr_data_count : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
    wr_rst_busy   : OUT STD_LOGIC;
    rd_rst_busy   : OUT STD_LOGIC
  );
END COMPONENT;

signal fifo_generator_gtx_tran_out_length_din          : STD_LOGIC_VECTOR(15 DOWNTO 0);   
signal fifo_generator_gtx_tran_out_length_wr_en        : STD_LOGIC                     ;                       
signal fifo_generator_gtx_tran_out_length_rd_en        : STD_LOGIC                     ;                       
signal fifo_generator_gtx_tran_out_length_dout         : STD_LOGIC_VECTOR(15 DOWNTO 0);  
signal fifo_generator_gtx_tran_out_length_full         : STD_LOGIC                     ;                      
signal fifo_generator_gtx_tran_out_length_empty        : STD_LOGIC                     ;                      
signal fifo_generator_gtx_tran_out_length_valid        : STD_LOGIC                     ;                      
signal fifo_generator_gtx_tran_out_length_rd_data_count: STD_LOGIC_VECTOR(7 DOWNTO 0) ;    
signal fifo_generator_gtx_tran_out_length_wr_data_count: STD_LOGIC_VECTOR(7 DOWNTO 0) ;    
signal fifo_generator_gtx_tran_out_length_wr_rst_busy  : STD_LOGIC                     ;                      
signal fifo_generator_gtx_tran_out_length_rd_rst_busy  : STD_LOGIC                     ;           

signal trans_state                      : std_logic_vector(3 downto 0);    
signal trans_cnt                        : std_logic_vector(15 downto 0);    
constant trans_IDLE                     : std_logic_vector := x"0";
constant trans_data                     : std_logic_vector := x"1";
constant trans_over                     : std_logic_vector := x"2";  

COMPONENT ila_GTX_100M_trans
PORT (
	clk : IN STD_LOGIC;
	probe0  : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
	probe1  : IN STD_LOGIC_VECTOR(15 DOWNTO 0);
	probe2  : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
	probe3  : IN STD_LOGIC_VECTOR(15 DOWNTO 0);
	probe4  : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
	probe5  : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
	probe6  : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
	probe7  : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
	probe8  : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
	probe9  : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
	probe10 : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
	probe11 : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
	probe12 : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
	probe13 : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
	probe14 : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
	probe15 : IN STD_LOGIC_VECTOR(8 DOWNTO 0);
	probe16 : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
	probe17 : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
	probe18 : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
	probe19 : IN STD_LOGIC_VECTOR(3 DOWNTO 0)
);
END COMPONENT  ;

COMPONENT ila_GTX_125M_trans
PORT (
	clk : IN STD_LOGIC;
	probe0  : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
	probe1  : IN STD_LOGIC_VECTOR(15 DOWNTO 0);
	probe2  : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
	probe3  : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
	probe4  : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
	probe5  : IN STD_LOGIC_VECTOR(15 DOWNTO 0);
	probe6  : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
	probe7  : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
	probe8  : IN STD_LOGIC_VECTOR(35 DOWNTO 0);
	probe9  : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
	probe10 : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
	probe11 : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
	probe12 : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
	probe13 : IN STD_LOGIC_VECTOR(0 DOWNTO 0)
);
END COMPONENT  ;

-------------------------------------------------------------------------------

begin

rst_100M_gen: process(i_clk_100M)  
begin
if(i_clk_100M' event and i_clk_100M='1')then
    rst_100M_d1 <= i_rst;
    rst_100M    <= rst_100M_d1;
end if;
end process;



valid_data_cut:process(i_clk_100M,rst_100M)
begin
if(i_clk_100M' event and i_clk_100M='1')then
    if(rst_100M='1') then
       fifo_8x_32x_wr_en <= '0';
       fifo_8x_32x_din   <= (others=>'0');
       byte_cnt          <= (others=>'0');
       iv_data_d1        <= (others=>'0');
       i_data_en_d1      <= '0';
    else
       i_data_en_d1      <= i_data_en      ;
       iv_data_d1        <= iv_data;
       if(i_data_en_d1 = '1')then                  ---V7оƬ�����ֽ�Ϊ��Ч����ʱ
          if(byte_cnt = 4)then
            byte_cnt          <= x"1";
            fifo_8x_32x_wr_en <= '1';
            fifo_8x_32x_din   <= '0' & iv_data_d1;
          else
            byte_cnt          <= byte_cnt + 1;
            fifo_8x_32x_wr_en <= '1';
            fifo_8x_32x_din   <= '0' & iv_data_d1;
          end if;
       elsif(i_data_en_d1 = '0')then               ---V7оƬ��Ч���ݴ�����ж��ֽ����Ƿ�Ϊ4��������
          if(byte_cnt = 4)then
            byte_cnt          <= x"0";
            fifo_8x_32x_wr_en <= '0';
            fifo_8x_32x_din   <= '1' & iv_data_d1;
          elsif(byte_cnt = 3)then
            byte_cnt          <= x"4";
            fifo_8x_32x_wr_en <= '1';
            fifo_8x_32x_din   <= '1' & frame_supp1;   --����1���ֽ�
          elsif(byte_cnt = 2)then
            byte_cnt          <= x"3";
            fifo_8x_32x_wr_en <= '1';
            fifo_8x_32x_din   <= '1' & frame_supp;    --����2���ֽ�
          elsif(byte_cnt = 1)then
            byte_cnt          <= x"2";
            fifo_8x_32x_wr_en <= '1';
            fifo_8x_32x_din   <= '1' & frame_supp;     --����3���ֽ�
          elsif(byte_cnt = 0)then
            byte_cnt          <= x"0";
            fifo_8x_32x_wr_en <= '0';
            fifo_8x_32x_din   <= '1' & iv_data_d1;
          end if;
       end if;
     end if;
end if;
end process;

ov_data_tx   <= ov_data_tx_temp  ;
ov_data_tx_k <= ov_data_tx_k_temp;

inst_32x_data:process(i_clk_out_125M,i_rst)
begin
if(i_clk_out_125M' event and i_clk_out_125M='1')then
    if(i_rst='1') then
       ov_data_tx_temp    <= (others => '0');
       ov_data_tx_k_temp  <= (others => '0');
    else
      if(fifo_8x_32x_rd_en='1' and fifo_8x_32x_rd_en_d1 = '0')then        ---��Ч���ݴ���ǰ�Ӹ�sop
          ov_data_tx_temp    <= frame_sop;
          ov_data_tx_k_temp  <= x"1";
      elsif(fifo_8x_32x_valid = '1')then
          ov_data_tx_temp    <= fifo_8x_32x_dout(7 downto 0) & fifo_8x_32x_dout(16 downto 9) & fifo_8x_32x_dout(25 downto 18) & fifo_8x_32x_dout(34 downto 27) ;  --��Ч����
          ov_data_tx_k_temp  <= fifo_8x_32x_dout(8) & fifo_8x_32x_dout(17) & fifo_8x_32x_dout(26) & fifo_8x_32x_dout(35);
      elsif(fifo_8x_32x_valid = '0' and fifo_8x_32x_valid_d1 = '1')then     ---��Ч���ݴ�������Ӹ�eop
          ov_data_tx_temp    <= frame_eop;
          ov_data_tx_k_temp  <= x"1";
      else    
          ov_data_tx_temp    <= idle;                                           ---������Ч����ʱ����idle
          ov_data_tx_k_temp  <= x"f";
       end if;
    end if;
end if;
end process;

inst_fifo_generator_8_to_32bit: fifo_generator_8_to_32bit
  PORT MAP (
    wr_clk          => i_clk_100M,
    rd_clk          => i_clk_out_125M,
    din             => fifo_8x_32x_din,
    wr_en           => fifo_8x_32x_wr_en,
    rd_en           => fifo_8x_32x_rd_en,
    dout            => fifo_8x_32x_dout,
    full            => fifo_8x_32x_full(0),
    empty           => fifo_8x_32x_empty,
    valid           => fifo_8x_32x_valid,
    rd_data_count   => open,
    wr_data_count   => open
  );
  

fifo_wr_en_delay : process(i_clk_out_125M,i_rst)
begin
if(i_clk_out_125M' event and i_clk_out_125M='1')then
    if(i_rst='1') then
        fifo_8x_32x_wr_en_d1  <= '0';
        fifo_8x_32x_wr_en_d2  <= '0';
    else
        fifo_8x_32x_wr_en_d1  <= fifo_8x_32x_wr_en;
        fifo_8x_32x_wr_en_d2  <= fifo_8x_32x_wr_en_d1;
     end if;
end if;
end process;

inst_rd_en_gen :process(i_clk_out_125M,i_rst)
begin
if(i_clk_out_125M' event and i_clk_out_125M='1')then
    if(i_rst='1') then
        fifo_8x_32x_rd_en     <= '0';
        fifo_8x_32x_rd_en_d1  <= '0';
        fifo_8x_32x_rd_en_d2  <= '0';
        fifo_8x_32x_valid_d1  <= '0';
    else
        fifo_8x_32x_rd_en_d1  <= fifo_8x_32x_rd_en;
        fifo_8x_32x_rd_en_d2  <= fifo_8x_32x_rd_en_d1;
        fifo_8x_32x_valid_d1  <= fifo_8x_32x_valid;
        if (fifo_8x_32x_wr_en_d1 = '0' and fifo_8x_32x_wr_en_d2 = '1') then
            fifo_8x_32x_rd_en  <= '1';
        elsif (fifo_8x_32x_empty = '1') then
            fifo_8x_32x_rd_en  <= '0';
        end if;
    end if;
end if;
end process;
  

end Behavioral;
