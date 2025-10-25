----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 2025/03/27 15:02:31
-- Design Name: 
-- Module Name: z7_net_data_check - Behavioral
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
use IEEE.STD_LOGIC_UNSIGNED.all;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity z7_net_data_check is
Port ( 
    i_clk               : in  std_logic;
    i_rst               : in  std_logic;

    i_net_data_en       : in  std_logic;
    iv_net_data         : in  std_logic_vector(7 downto 0);
    
    ov_error_flag       : out std_logic_vector(2 downto 0) -- bit0 : package data error; bit1 : package data number error; bit2 : package number error
);
end z7_net_data_check;

architecture Behavioral of z7_net_data_check is

signal net_data_en_d1   : std_logic;
signal net_data_en_d2   : std_logic;
signal net_data_en_d3   : std_logic;
signal net_data_en_d4   : std_logic;
signal net_data_d1      : std_logic_vector( 7 downto 0);
signal net_data_d2      : std_logic_vector( 7 downto 0);
signal net_data_d3      : std_logic_vector( 7 downto 0);
signal net_data_d4      : std_logic_vector( 7 downto 0);

signal data_num_cnt     : std_logic_vector(10 downto 0);
signal package_num_cnt  : std_logic_vector(31 downto 0);

component ila_check_package is
Port (
    clk         : in  std_logic;
    probe0      : in  std_logic_vector(10 downto 0);
    probe1      : in  std_logic_vector(31 downto 0);
    probe2      : in  std_logic_vector(7 downto 0);
    probe3      : in  std_logic_vector(7 downto 0);
    probe4      : in  std_logic_vector(7 downto 0);
    probe5      : in  std_logic_vector(7 downto 0);
    probe6      : in  std_logic_vector(0 downto 0)
);
end component;

begin

delay_input_data : process(i_clk,i_rst)
begin
if (i_clk'event and i_clk = '1') then
    if (i_rst = '1') then
        net_data_en_d1 <= '0';
        net_data_en_d2 <= '0';
        net_data_en_d3 <= '0';
        net_data_en_d4 <= '0';
        net_data_d1    <= (others => '0');
        net_data_d2    <= (others => '0');
        net_data_d3    <= (others => '0');
        net_data_d4    <= (others => '0');
    else
        net_data_en_d1 <= i_net_data_en;
        net_data_en_d2 <= net_data_en_d1;
        net_data_en_d3 <= net_data_en_d2;
        net_data_en_d4 <= net_data_en_d3;
        net_data_d1    <= iv_net_data;
        net_data_d2    <= net_data_d1;
        net_data_d3    <= net_data_d2;
        net_data_d4    <= net_data_d3;
    end if;
end if;
end process;    

counter_generate : process(i_clk,i_rst)
begin
if (i_clk'event and i_clk = '1') then
    if (i_rst = '1') then
        data_num_cnt    <= (others => '0');    
        package_num_cnt <= (others => '0');
    else    
        if (net_data_en_d3 = '1' and net_data_en_d4 = '0') then
            data_num_cnt <= (others => '0');
        else
            data_num_cnt <= data_num_cnt + (i_net_data_en and net_data_en_d4);
        end if;
        if (i_net_data_en = '0' and net_data_en_d1 = '1') then
            package_num_cnt <= package_num_cnt + 1;
        else
            package_num_cnt <= package_num_cnt;
        end if;
    end if;
end if;
end process;

data_check : process(i_clk,i_rst)
begin
if (i_clk'event and i_clk = '1') then
    if (i_rst = '1') then
        ov_error_flag <= (others => '0'); 
    else
        -- check data correction
        if (i_net_data_en = '1' and net_data_en_d4 = '1') then
            if (net_data_d4 = data_num_cnt(7 downto 0)) then
                ov_error_flag(0) <= '0';
            else
                ov_error_flag(0) <= '1';
            end if;
        else
            ov_error_flag(0) <= '0';
        end if;
        -- check data number correction
        if (i_net_data_en = '0' and net_data_en_d1 = '1') then
            if (data_num_cnt = 1400) then -- 1400 data number + 1 package number
                ov_error_flag(1) <= '0';
            else
                ov_error_flag(1) <= '1';
            end if;
        else
            ov_error_flag(1) <= '0';
        end if;
        -- check package number correction
        if (i_net_data_en = '0' and net_data_en_d1 = '1') then
            if (package_num_cnt = net_data_d4&net_data_d3&net_data_d2&net_data_d1) then
                ov_error_flag(2) <= '0';
            else
                ov_error_flag(2) <= '1';
            end if;
        else
            ov_error_flag(2) <= '0';
        end if;
    end if;
end if;
end process;

inst_ila_check_package : ila_check_package
Port map(
    clk         => i_clk,
    probe0      => data_num_cnt,
    probe1      => package_num_cnt,
    probe2      => net_data_d1,
    probe3      => net_data_d2,
    probe4      => net_data_d3,
    probe5      => net_data_d4,
    probe6(0)   => net_data_en_d4
);


end Behavioral;
