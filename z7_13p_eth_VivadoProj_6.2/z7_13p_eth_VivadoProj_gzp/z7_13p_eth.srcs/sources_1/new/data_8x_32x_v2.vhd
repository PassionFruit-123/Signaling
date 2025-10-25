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
-- Description:     该模块为光口发送端，即接收V7芯片传来的8比特数据和1比特使能信号，转换为32比特数据和4比特K码，并通过光口发送到IP地检设备。
--                  当有效数据字节数不为4的整数倍时，补充字节"XX"凑成4的整数倍，方便光口发送出去，并加上sop"FDB55050"和eop"FDB5AAAA"
--                  当不发送有效数据包时，发送idle为"FBFBFBBC"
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

entity data_8x_32x_v2 is
Port (
       i_rst:                   in std_logic; 
       i_clk_out_125M:          in std_logic;
       
       iv_data:                 in std_logic_vector(31 downto 0);
       i_data_en:               in std_logic;
       
       ov_data_tx:              out std_logic_vector(31 downto 0);
       ov_data_tx_k:            out std_logic_vector(3 downto 0)
      );
end data_8x_32x_v2;

architecture Behavioral of data_8x_32x_v2 is

COMPONENT ila_frame_check_gtx_trans

PORT (
	clk : IN STD_LOGIC;

	probe0 : IN STD_LOGIC_VECTOR(63 DOWNTO 0); 
	probe1 : IN STD_LOGIC_VECTOR(31 DOWNTO 0); 
	probe2 : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
	probe3 : IN STD_LOGIC_VECTOR(31 DOWNTO 0)
);
END COMPONENT  ;

signal iv_data_d1        : std_logic_vector(31 downto 0);
signal i_data_en_d1      : std_logic;
signal i_data_en_d2      : std_logic;
constant idle            : std_logic_vector(31 downto 0):=X"FBFBFBBC";
constant frame_sop       : std_logic_vector(31 downto 0):=x"5050B5FD";
constant frame_eop       : std_logic_vector(31 downto 0):=x"AAAAB5FD";
constant frame_supp      : std_logic_vector(7 downto 0):=x"FB";
constant frame_supp1     : std_logic_vector(7 downto 0):=x"FB";                  

signal rst_100M          : std_logic; 
signal rst_100M_d1       : std_logic;

-----------------------register signal------------------ 
signal ov_data_tx_temp   : std_logic_vector(31 downto 0);  
signal ov_data_tx_k_temp : std_logic_vector(3 downto 0);

-------------------------------------------------------------------------------

begin

valid_data_cut:process(i_clk_out_125M,i_rst)
begin
if(i_clk_out_125M' event and i_clk_out_125M='1')then
    if(i_rst='1') then
       iv_data_d1        <= (others=>'0');
       i_data_en_d1      <= '0';
       i_data_en_d2      <= '0';
    else
       i_data_en_d2      <= i_data_en_d1   ;
       i_data_en_d1      <= i_data_en      ;
       iv_data_d1        <= iv_data;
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
      if(i_data_en='1' and i_data_en_d1 = '0')then        ---有效数据传输前加个sop
          ov_data_tx_temp    <= frame_sop;
          ov_data_tx_k_temp  <= x"1";
      elsif(i_data_en_d1 = '1')then
          ov_data_tx_temp    <= iv_data_d1;  --有效数据
          ov_data_tx_k_temp  <= x"0";
      elsif(i_data_en_d1 = '0' and i_data_en_d2 = '1')then     ---有效数据传输结束加个eop
          ov_data_tx_temp    <= frame_eop;
          ov_data_tx_k_temp  <= x"1";
      else    
          ov_data_tx_temp    <= idle;                                           ---不传有效数据时发送idle
          ov_data_tx_k_temp  <= x"f";
       end if;
    end if;
end if;
end process;
  

end Behavioral;
