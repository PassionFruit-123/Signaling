----------------------------------------------------------------------------------
-- Company: XI DIAN univercity
-- Engineer: Zheng Rui
-- 
-- Create Date:      2022/07/29 11:10:09
-- Design Name: 
-- Module Name:      data_32x_8x - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description:      �Թ�ڽ������ݽ��д�������ڽ��յ�32�������ݺ�4����K�룬���յ�����idleʱΪ"FBFBFBBC"����ӦK��Ϊ1111����sop
--                   Ϊ"FDB55050"����ӦK��Ϊ1000����eopΪ"FDB5AAAA"����ӦK��Ϊ1000�������յ���Ч����ʱ��ӦK��Ϊ0000�������Ч�����ֽ���?
--                   ����4������������eopǰ���һ��?4�ֽ������л�����Ч���ݣ���ʱK���Ӧλ�õı����?1���ٸ����ӣ������?4�ֽ�����ǰ����������Ч��
--                    ��ôK���Ӧ�?0001��
--                   ��ģ�����Ϊ���ֽ����ݺ͵�����ʹ�ܣ������ʹ��Ϊ'1'ʱ��ʾ����ĵ��ֽ�����Ϊ��ڽ��յ�����֡����Ч���ݣ������V7оƬ��
-- 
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

entity data_32x_8x is
Port (
       i_rst:                   in std_logic; 
       i_clk_125M:              in std_logic;
       i_clk_out_100M:          in std_logic;
       
       iv_data_tx:              in std_logic_vector(31 downto 0);
       iv_data_tx_k:            in std_logic_vector(3 downto 0);
       
       frame_cnt:               out std_logic_vector(11 downto 0);
       o_total_bitrate_en:      out std_logic;
       ov_total_bitrate:        out std_logic_vector(31 downto 0);    
       ov_data:                 out std_logic_vector(7 downto 0);
       ov_data_en:              out std_logic
      );
end data_32x_8x;

architecture Behavioral of data_32x_8x is

COMPONENT fifo_generator_32_2_8bit
  PORT (
    wr_clk :           IN STD_LOGIC;
    rd_clk :           IN STD_LOGIC;
    din :              IN STD_LOGIC_VECTOR(35 DOWNTO 0);
    wr_en :            IN STD_LOGIC;
    rd_en :            IN STD_LOGIC;
    dout :             OUT STD_LOGIC_VECTOR(8 DOWNTO 0);
    full :             OUT STD_LOGIC;
    empty :            OUT STD_LOGIC;
    valid :            OUT STD_LOGIC;
    rd_data_count :    OUT STD_LOGIC_VECTOR(11 DOWNTO 0);
    wr_data_count :    OUT STD_LOGIC_VECTOR(9 DOWNTO 0)
  );
END COMPONENT;

COMPONENT ila_rx_gtx_125M

PORT (
	clk : IN STD_LOGIC;



	probe0 : IN STD_LOGIC_VECTOR(0 DOWNTO 0); 
	probe1 : IN STD_LOGIC_VECTOR(31 DOWNTO 0); 
	probe2 : IN STD_LOGIC_VECTOR(35 DOWNTO 0); 
	probe3 : IN STD_LOGIC_VECTOR(3 DOWNTO 0); 
	probe4 : IN STD_LOGIC_VECTOR(31 DOWNTO 0); 
	probe5 : IN STD_LOGIC_VECTOR(63 DOWNTO 0); 
	probe6 : IN STD_LOGIC_VECTOR(31 DOWNTO 0); 
	probe7 : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
	probe8 : IN STD_LOGIC_VECTOR(31 DOWNTO 0)
);
END COMPONENT   ;

COMPONENT ila_fifo_rx_100M
PORT (
	clk :    IN STD_LOGIC;
	probe0 : IN STD_LOGIC_VECTOR(0 DOWNTO 0); 
	probe1 : IN STD_LOGIC_VECTOR(8 DOWNTO 0); 
	probe2 : IN STD_LOGIC_VECTOR(0 DOWNTO 0); 
	probe3 : IN STD_LOGIC_VECTOR(0 DOWNTO 0); 
	probe4 : IN STD_LOGIC_VECTOR(0 DOWNTO 0);
	probe5 : IN STD_LOGIC_VECTOR(7 DOWNTO 0)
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

signal iv_data_tx_d1     : std_logic_vector(31 downto 0);
signal iv_data_tx_k_d1   : std_logic_vector(3 downto 0);
signal frame_cnt_p1      : std_logic_vector(11 downto 0);
------------------------fifo 32x 8x signal ------------------------
signal fifo_32x_8x_wr_en : std_logic;
signal fifo_32x_8x_rd_en : std_logic;
signal fifo_32x_8x_empty : std_logic;
signal fifo_32x_8x_valid : std_logic;
signal fifo_32x_8x_full  : std_logic;
signal fifo_32x_8x_din   : std_logic_vector(35 downto 0);
signal fifo_32x_8x_dout  : std_logic_vector(8 downto 0);
signal fifo_32x_8x_wr_data_count  : std_logic_vector(9 downto 0);
signal fifo_32x_8x_din_d1: std_logic_vector(35 downto 0);
signal fifo_32x_8x_din_d2: std_logic_vector(35 downto 0);
signal fifo_32x_8x_wr_en_d1: std_logic;
signal fifo_32x_8x_wr_en_d2: std_logic;

signal rst_100M          : std_logic; 
signal rst_100M_d1       : std_logic; 

----------------------- constant signal-----------------

constant idle            : std_logic_vector(31 downto 0):=X"FBFBFBBC";
constant frame_sop       : std_logic_vector(31 downto 0):=x"5050B5FD";
constant frame_eop       : std_logic_vector(31 downto 0):=x"AAAAB5FD";

signal crc_error : std_logic;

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


--component FRAME_CHECK_CNT_32 
--  Port (
--   i_rst:in std_logic;
--   i_clk:in std_logic;--100M
--   i_data_en :in std_logic;
--   pkt_din   :in std_logic_vector(7 downto 0);--descramble data in
--   clear_flag       : in std_logic;  
--   t_sync_head      : in std_logic_vector(31 downto 0);  --ͬ��ͷ 
--   b_frm_type       : in std_logic_vector(7 downto 0);   --ҵ��֡
--   s_frm_type       : in std_logic_vector(7 downto 0);   --����֡
--   ov_frame_cnt:out std_logic_vector(31 downto 0);
--   ov_frame_signal_num:out std_logic_vector(31 downto 0);
--   ov_frame_bus_num:out std_logic_vector(31 downto 0);
--   ov_frames_rignum:out std_logic_vector(31 downto 0);--����֡������
--   ov_frameb_rignum:out std_logic_vector(31 downto 0);
--   ila_flag     : out std_logic;
--   o_crc_error  : out std_logic;
--   o_crc_right  : out std_logic
--   );
--end component;

begin

--    inst_FRAME_CHECK_CNT12 : FRAME_CHECK_CNT_32 
--      Port map (
--       i_rst                =>    rst_100M,
--       i_clk                =>    i_clk_out_100M,
----       i_data_en            =>    pkg_data_en,
----       pkt_din              =>    pkg_data,
--       i_data_en            =>    fifo_32x_8x_valid    ,
--       pkt_din              =>    fifo_32x_8x_dout(7 downto 0)     ,         
--       clear_flag           =>    '0'  ,
--       t_sync_head          =>    x"1ACFFC1D" ,
--       b_frm_type           =>    X"03"  ,
--       s_frm_type           =>    X"0F"  ,
--       ov_frame_cnt         =>    open,
--       ov_frame_signal_num  =>    open,
--       ov_frame_bus_num     =>    open,
--       ov_frames_rignum     =>    open,
--       ov_frameb_rignum     =>    open,
--       ila_flag             =>    open,
--       o_crc_error          =>    crc_error,
--       o_crc_right          =>    open
--       );                       

rst_100M_gen: process(i_clk_out_100M)  
begin
if(i_clk_out_100M' event and i_clk_out_100M='1')then
    rst_100M_d1 <= i_rst;
    rst_100M    <= rst_100M_d1;
end if;
end process;

delay_fifo_input : process(i_clk_125M)  
begin
if(i_clk_125M' event and i_clk_125M='1')then
    fifo_32x_8x_din_d1 <= fifo_32x_8x_din;
    fifo_32x_8x_din_d2 <= fifo_32x_8x_din_d1;
    fifo_32x_8x_wr_en_d1 <= fifo_32x_8x_wr_en;
    fifo_32x_8x_wr_en_d2 <= fifo_32x_8x_wr_en_d1;
end if;
end process;

inst_data_32x_8x : fifo_generator_32_2_8bit
  PORT MAP (
    wr_clk        => i_clk_125M,
    rd_clk        => i_clk_out_100M,
    din           => fifo_32x_8x_din_d2,
    wr_en         => fifo_32x_8x_wr_en_d2,
    rd_en         => fifo_32x_8x_rd_en,
    dout          => fifo_32x_8x_dout,
    full          => fifo_32x_8x_full,
    empty         => fifo_32x_8x_empty,
    valid         => fifo_32x_8x_valid,
    rd_data_count => open,
    wr_data_count => fifo_32x_8x_wr_data_count
  );

  
inst_ila_125M : ila_rx_gtx_125M
PORT MAP (
	clk => i_clk_125M,
	probe0(0) => fifo_32x_8x_wr_en, 
	probe1(31) => fifo_bitrate_wr_en,
	probe1(30 downto 21 ) => fifo_32x_8x_wr_data_count,
	probe1(20) => crc_error,
	probe1(19 downto 0 ) => (others => '0'),
	probe2(35 downto 32) => (others => '0'),
	probe2(31 downto 0) => count_bitrate,
    probe3 => iv_data_tx_k, 
	probe4 => iv_data_tx, 
	probe5 => x"0000000000000000", 
	probe6 => iv_data_tx         , 
	probe7 => x"00000000"         ,
	probe8 => x"00000000"    
);

--inst_ila_100M : ila_fifo_rx_100M
--PORT MAP (
--	clk => i_clk_out_100M,
--	probe0(0) => fifo_32x_8x_rd_en, 
--	probe1 => fifo_32x_8x_dout, 
--	probe2(0) => fifo_32x_8x_empty, 
--	probe3(0) => fifo_32x_8x_valid, 
--	probe4(0) => crc_error,
--	probe5 => (OTHERS =>'0')
--);

inst_ila_100M : ila_fifo_rx_100M
PORT MAP (
	clk => i_clk_out_100M,
	probe0(0) => fifo_bitrate_valid, 
	probe1 => fifo_32x_8x_dout, 
	probe2(0) => fifo_bitrate_empty, 
	probe3(0) => rst_100M, 
	probe4(0) => crc_error,
	probe5 => (OTHERS =>'0')
);
         
  
valid_data_cut: process(i_clk_125M,i_rst)  
begin
if(i_clk_125M' event and i_clk_125M='1')then
    if(i_rst='1') then
        fifo_32x_8x_wr_en <= '0';
        fifo_32x_8x_din   <= (others => '0');
        iv_data_tx_d1     <= (others => '0');
        frame_cnt         <= (others => '0');
        frame_cnt_p1      <= (others => '0');
        iv_data_tx_k_d1   <= (others => '0');
    else
        frame_cnt         <= frame_cnt_p1;
        iv_data_tx_d1     <= iv_data_tx;
        iv_data_tx_k_d1   <= iv_data_tx_k;
        fifo_32x_8x_din   <= iv_data_tx_k(0)&iv_data_tx(7 downto 0)&iv_data_tx_k(1)&iv_data_tx(15 downto 8)&iv_data_tx_k(2)&iv_data_tx(23 downto 16)&iv_data_tx_k(3)&iv_data_tx(31 downto 24);
        if(iv_data_tx_d1 = frame_sop and iv_data_tx_k_d1 = X"1" )then              --���õ�дʹ��Ϊ��ʱ��fifo����Ϊ֡ͷ���ֽں��һ���������ֽ�?
            fifo_32x_8x_wr_en <= '1';                                                  --ֻ�м��?4�ֽ�����Ϊ"FDB55050"��4����K��Ϊ'1000'ʱ�ű�ʾ��⵽��sop����ʱ��������д��fifo
            frame_cnt_p1      <= frame_cnt_p1+1;
        elsif((iv_data_tx = frame_eop and iv_data_tx_k = X"1") or (iv_data_tx = idle and iv_data_tx_k = X"f"))then                  --��дʹ�����ͺ����������ֽ�Ҳȫ������?
            fifo_32x_8x_wr_en <= '0';                                                  --ֻ�м��?4�ֽ�����Ϊ"FDB5AAAA"��4����K��Ϊ'1000'ʱ�ű�ʾ��⵽��eop����ʱֹͣ��������д��fifo
        end if;
    end if;
end if;
end process;

valid_data_cut_out_fifo_rd: process(i_clk_out_100M,rst_100M)
begin
if(i_clk_out_100M' event and i_clk_out_100M='1')then
    if(rst_100M='1') then
        fifo_32x_8x_rd_en  <= '0';
    else
        if(fifo_32x_8x_empty = '0')then
            fifo_32x_8x_rd_en <= '1';
        else
            fifo_32x_8x_rd_en <= '0';
        end if;
    end if;
end if;
end process; 

valid_data_out: process(i_clk_out_100M,rst_100M)
begin
if(i_clk_out_100M' event and i_clk_out_100M='1')then
    if(rst_100M='1') then
        ov_data        <= (others => '0');  
        ov_data_en     <= '0';
    else
        if(fifo_32x_8x_valid = '1' and fifo_32x_8x_dout(8) = '0')then       ---K���Ӧ�����?'0'�ű�ʾ����ֽ�Ϊ��Ч����?
            ov_data     <= fifo_32x_8x_dout(7 downto 0);
            ov_data_en  <= '1';
        else
            ov_data     <= (others =>'0');
            ov_data_en  <= '0';
        end if;
    end if;
end if;
end process; 

counter_for_bitrate_gtx : process(i_clk_125M)
begin
if(i_clk_125M' event and i_clk_125M='1')then
    if(i_rst = '1')then
        num_bitrate   <= (others => '0');
        count_bitrate <= (others => '0'); 
        fifo_bitrate_din <= (others => '0') ;
        fifo_bitrate_wr_en <= '0';
    elsif(count_bitrate = 156249999)then
        num_bitrate   <= (others => '0');
        count_bitrate <= (others => '0');
        fifo_bitrate_wr_en <= '1';
        fifo_bitrate_din <= num_bitrate;
    else
        fifo_bitrate_din <= (others => '0') ;
        fifo_bitrate_wr_en <= '0';
        count_bitrate <= count_bitrate +1;
        case iv_data_tx_k is
            when "0000" =>
                num_bitrate <= num_bitrate + 32;
            when "1000"=> 
                if(iv_data_tx /= frame_sop or iv_data_tx /= frame_eop)then
                    num_bitrate <= num_bitrate + 24;
                else
                    num_bitrate <= num_bitrate;
                end if;
            when "1100"=> 
                if(iv_data_tx /= frame_sop or iv_data_tx /= frame_eop)then
                    num_bitrate <= num_bitrate + 16;
                else
                    num_bitrate <= num_bitrate;
                end if;     
            when "1110"=> 
                if(iv_data_tx /= frame_sop or iv_data_tx /= frame_eop)then
                    num_bitrate <= num_bitrate + 8;
                else
                    num_bitrate <= num_bitrate;
                end if;                                
            when others => 
                num_bitrate <= num_bitrate;
        end case; 
    end if;
end if;
end process;

inst_fifo_generator_bitrate_gtx : fifo_generator_bitrate_gtx
  PORT MAP (
    rst => i_rst,
    wr_clk => i_clk_125M,
    rd_clk => i_clk_out_100M,
    din         => fifo_bitrate_din             ,
    wr_en       => fifo_bitrate_wr_en           ,
    rd_en       => fifo_bitrate_rd_en           ,
    dout        => fifo_bitrate_dout            ,
    full        => fifo_bitrate_full            ,
    empty       => fifo_bitrate_empty           ,
    valid       => fifo_bitrate_valid           ,
    wr_rst_busy => fifo_bitrate_wr_rst_busy     ,
    rd_rst_busy => fifo_bitrate_rd_rst_busy 
  );

ask_for_bitrate_gtx : process(i_clk_out_100M)
begin
if(i_clk_out_100M' event and i_clk_out_100M='1')then
if(rst_100M = '1')then
    ov_total_bitrate <= (others => '0');
    fifo_bitrate_rd_en <= '0';
else
    o_total_bitrate_en <= fifo_bitrate_valid;
    if(fifo_bitrate_empty = '0')then
        fifo_bitrate_rd_en <= '1';
    else
        fifo_bitrate_rd_en <= '0';
    end if;
    if(fifo_bitrate_valid = '1')then
        ov_total_bitrate <= fifo_bitrate_dout;
    else
        ov_total_bitrate <= (others => '0');
    end if;
end if;
end if;
end process;

end Behavioral;
