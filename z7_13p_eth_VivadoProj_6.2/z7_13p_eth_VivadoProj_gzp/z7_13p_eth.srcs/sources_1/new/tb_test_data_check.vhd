----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 2025/03/27 16:14:07
-- Design Name: 
-- Module Name: tb_test_data_check - Behavioral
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

entity tb_test_data_check is
--  Port ( );
end tb_test_data_check;

architecture Behavioral of tb_test_data_check is

signal i_clk_100M   : std_logic := '0';
signal i_rst_100M   : std_logic := '1';

signal data_in_en   : std_logic;
signal data_in      : std_logic_vector( 7 downto 0);
signal data_cnt_en  : std_logic;
signal data_cnt     : std_logic_vector(10 downto 0);
signal data_cnt_d1  : std_logic_vector(10 downto 0);

signal package_num      : std_logic_vector(31 downto 0);
signal package_num_d1   : std_logic_vector(31 downto 0);
signal space_cnt        : std_logic_vector(10 downto 0);

component z7_net_data_check is
Port ( 
    i_clk               : in  std_logic;
    i_rst               : in  std_logic;

    i_net_data_en       : in  std_logic;
    iv_net_data         : in  std_logic_vector(7 downto 0);
    
    ov_error_flag       : out std_logic_vector(2 downto 0) -- bit0 : package data error; bit1 : package data number error; bit2 : package number error
);
end component;
signal error_flag   : std_logic_vector(2 downto 0);

begin

i_rst_100M <= '0' after 4000 ns;
i_clk_100M <= not i_clk_100M after 5 ns; 


data_gen : process(i_rst_100M,i_clk_100M)
begin 
    if (i_rst_100M = '1') then
        data_cnt_en <= '0';
        data_cnt    <= (others => '0');
        data_cnt_d1 <= (others => '0');
        space_cnt   <= (others => '0');
        package_num <= (others => '0');
        package_num_d1 <= (others => '0');
    elsif (i_clk_100M'event and i_clk_100M = '1') then
        if (space_cnt < 1000) then
            space_cnt <= space_cnt + 1;
        elsif (data_cnt = 1403) then
            space_cnt   <= (others => '0');
        end if;
        if (space_cnt = 1000) then
            data_cnt_en <= '1';
            data_cnt    <= data_cnt + 1;
        else
            data_cnt_en <= '0';
            data_cnt    <= (others => '0');
        end if;
        if (data_cnt = 0 and data_cnt_d1 = 1404) then
            package_num <= package_num + 1;
        else
            package_num <= package_num;
        end if;
        data_cnt_d1 <= data_cnt;
        package_num_d1 <= package_num;
    end if;
end process; 

input_data_generate : process(i_rst_100M,i_clk_100M)
begin
    if (i_rst_100M = '1') then
        data_in_en  <= '0';
        data_in     <= (others => '0');
    elsif (i_clk_100M'event and i_clk_100M = '1') then
        data_in_en  <= data_cnt_en;
        if (data_cnt_en = '1') then
            if (data_cnt_d1 < 1400) then
                data_in <= data_cnt_d1(7 downto 0);
            elsif (data_cnt_d1 = 1400) then
                data_in <= package_num(31 downto 24);
            elsif (data_cnt_d1 = 1401) then
                data_in <= package_num(23 downto 16);
            elsif (data_cnt_d1 = 1402) then
                data_in <= package_num(15 downto 8);
            elsif (data_cnt_d1 = 1403) then
                data_in <= package_num(7 downto 0);
            else
                data_in <= (others => '0');
            end if;
        end if;
    end if;
end process;

inst_z7_net_data_check : z7_net_data_check
Port map( 
    i_clk           => i_clk_100M,
    i_rst           => i_rst_100M,

    i_net_data_en   => data_in_en,
    iv_net_data     => data_in   ,
    
    ov_error_flag   => error_flag
);

end Behavioral;
