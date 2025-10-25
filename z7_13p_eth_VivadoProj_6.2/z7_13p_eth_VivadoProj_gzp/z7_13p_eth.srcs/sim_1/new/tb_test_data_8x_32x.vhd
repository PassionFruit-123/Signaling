----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 2025/03/12 16:41:53
-- Design Name: 
-- Module Name: tb_test_data_8x_32x - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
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

entity tb_test_data_8x_32x is
--  Port ( );
end tb_test_data_8x_32x;

architecture Behavioral of tb_test_data_8x_32x is

signal i_clk_100M   : std_logic := '0';
signal i_clk_125M   : std_logic := '0';
signal i_rst_125M   : std_logic := '1';

signal data_in_en   : std_logic;
signal data_in      : std_logic_vector(7 downto 0);
signal cnt_vec      : std_logic_vector(10 downto 0);

component data_8x_32x_v2_gk is
Port (
       i_rst:                   in std_logic; 
       i_clk_out_125M:          in std_logic;
       i_clk_100M:              in std_logic;
       
       iv_data:                 in std_logic_vector(7 downto 0);
       i_data_en:               in std_logic;
         
       ov_data_tx:              out std_logic_vector(31 downto 0);
       ov_data_tx_k:            out std_logic_vector(3 downto 0)
      );
end component;
signal data_tx      : std_logic_vector(31 downto 0);
signal data_tx_k    : std_logic_vector(3 downto 0);

begin

i_rst_125M <= '0' after 80 ns;
i_clk_100M <= not i_clk_100M after 5 ns; 
i_clk_125M <= not i_clk_125M after 4 ns; 

cnt_vec_gen : process(i_rst_125M,i_clk_125M)
begin 
    if (i_rst_125M = '1') then
        cnt_vec <= (others => '0');
    elsif (i_clk_125M'event and i_clk_125M = '1') then
        cnt_vec <= cnt_vec + 1;
    end if;
end process; 

data_gen : process(i_rst_125M,i_clk_100M)
begin 
    if (i_rst_125M = '1') then
        data_in_en  <= '0';
        data_in     <= (others => '0');
    elsif (i_clk_100M'event and i_clk_100M = '1') then
        if (cnt_vec > 128  and cnt_vec < 255) then
            data_in_en  <= '1';
            data_in     <= data_in + 1;
        else
            data_in_en  <= '0';
        end if;
    end if;
end process; 

isnt_data_8x_32x_v2_gk : data_8x_32x_v2_gk
Port map(
       i_rst            =>  i_rst_125M,
       i_clk_out_125M   =>  i_clk_125M,
       i_clk_100M       =>  i_clk_100M,

       iv_data          =>  data_in,
       i_data_en        =>  data_in_en,

       ov_data_tx       =>  data_tx,
       ov_data_tx_k     =>  data_tx_k
);

end Behavioral;
