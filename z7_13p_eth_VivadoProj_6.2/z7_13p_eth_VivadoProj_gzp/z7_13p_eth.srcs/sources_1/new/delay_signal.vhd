----------------------------------------------------------------------------------
-- Company: 
-- Engineer: ZHANG PEI XIN
-- 
-- Create Date: 2021/06/01 10:51:44
-- Design Name: ALL SYSTEM
-- Module Name: delay_signal - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 2017.4 UP
-- Description: 
--              delay (delay_num+1) clk signal which have (Width) width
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

entity delay_signal is
generic(
        Width     : integer; -- delay_signal width   
        delay_num : integer  -- signal's delay num
);
Port(
    i_clk           : in  std_logic;
    i_rst           : in  std_logic;
    iv_data         : in  std_logic_vector(Width-1 downto 0);
    
    ov_data         : out std_logic_vector(Width-1 downto 0)
);
end delay_signal;

architecture Behavioral of delay_signal is

type ARRAY_DELAY is array (0 to delay_num-1) of std_logic_vector(Width-1 downto 0);
signal  ARRAY_DELAY_DATA  : ARRAY_DELAY;

begin

delay_signal :process(i_clk)
begin
if (i_clk'event and i_clk='1') then
    if(i_rst = '1') then    
        ARRAY_DELAY_DATA <= (others=>(others=>'0'));
        ov_data <= (others=>'0');
    else
        ARRAY_DELAY_DATA(delay_num-1) <= iv_data;
        for idx in 0 to (delay_num-2) loop
            ARRAY_DELAY_DATA(idx)     <= ARRAY_DELAY_DATA(idx+1);
        end loop;
        ov_data  <= ARRAY_DELAY_DATA(0);      
    end if;
end if;   
end process;  

end Behavioral;
