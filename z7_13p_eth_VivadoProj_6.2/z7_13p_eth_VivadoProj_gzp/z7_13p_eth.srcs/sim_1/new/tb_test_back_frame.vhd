----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 2025/04/22 14:39:51
-- Design Name: 
-- Module Name: tb_test_back_frame - Behavioral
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
use ieee.std_logic_textio.all;
USE std.textio.ALL;
use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity tb_test_back_frame is
--  Port ( );
end tb_test_back_frame;

architecture Behavioral of tb_test_back_frame is
-------------------------------------------------------------------------------
signal i_power_rst      : std_logic := '1';
signal rx_clk_98_208M   : std_logic := '0';
signal clk_in_100M      : std_logic := '0';
-------------------------------------------------------------------------------
signal i_13p_back_en    : std_logic_vector(0 downto 0);                  
signal iv_13p_back_data : std_logic_vector(7 downto 0);
signal i_sfp_data_en    : std_logic_vector(0 downto 0);                  
signal iv_sfp_data      : std_logic_vector(7 downto 0);
signal i_ps_net_en      : std_logic_vector(0 downto 0);         
signal iv_ps_net_data   : std_logic_vector(7 downto 0);  
-------------------------------------------------------------------------------
component signalling_z7_reshape_back_data is -- 最好在外部选通一下 使用哪个光口
Port (
    i_power_rst         : in  std_logic;
    -------------------- 
    rx_clk_98_208M      : in  std_logic;                        -- back clock from 13p 96.208MHz
    i_13p_back_en       : in  std_logic;                        -- back data enable from 13p
    iv_13p_back_data    : in  std_logic_vector(7 downto 0);     -- back data from 13p
    -------------------- 
    clk_in_100M         : in  std_logic;                        -- optical port clock 100MHz
    i_sfp_data_en       : in  std_logic;                        -- optical port input data enable
    iv_sfp_data         : in  std_logic_vector(7 downto 0);     -- optical port input data 
    o_sfp_data_en       : out std_logic;                        -- optical port output data enable
    ov_sfp_data         : out std_logic_vector(7 downto 0);     -- optical port output data 
    --------------------
    i_ps_net_en         : in  std_logic;                        -- net data enable from PS
    iv_ps_net_data      : in  std_logic_vector(7 downto 0);     -- net data from PS
    o_ps_net_en         : out std_logic;                        
    ov_ps_net_data      : out std_logic_vector(7 downto 0)      -- The optical port data is sent back to the PS terminal in network port format
);
end component;
signal send_sfp_data_en : std_logic;                       
signal send_sfp_data    : std_logic_vector(7 downto 0); 
signal ps_back_data_en  : std_logic;                       
signal ps_back_data     : std_logic_vector(7 downto 0); 
-------------------------------------------------------------------------------
signal send_flag        : std_logic;
signal send_flag_delay  : std_logic;
signal sfp_start_flag   : std_logic;
signal sfp_start_flag_delay : std_logic;
-------------------------------------------------------------------------------
begin
-------------------------------------------------------------------------------
i_power_rst     <= '0' after 4000 ns;
rx_clk_98_208M  <= not rx_clk_98_208M after 5.02 ns;
clk_in_100M     <= not clk_in_100M after 5 ns;
send_flag_delay <= send_flag after 10000 ns;
sfp_start_flag_delay <= sfp_start_flag after 4400000 ns;
-------------------------------------------------------------------------------
read_input_lvds_data : PROCESS(clk_in_100M,i_power_rst)    
FILE fpin : text IS in "D:\2024Projects\signalling\tb_sfp_in_data.txt";
VARIABLE rdbuf: line;
variable intdata : integer;
BEGIN
IF(clk_in_100M'event AND clk_in_100M= '1') THEN
    IF(i_power_rst = '1') THEN  	
        iv_sfp_data   <= (others => '0');
    ELSE
    -- if (sfp_start_flag_delay = '1') then
        if(not endfile(fpin)) then
            READLINE(fpin, rdbuf);
            READ(rdbuf, intdata);
            iv_sfp_data <= conv_std_logic_vector(intdata,8);
        end if;
    -- else
    --     iv_sfp_data   <= (others => '0');
    -- end if;
    END IF;
END IF;
END PROCESS; 

read_input_lvds_data_en : PROCESS(clk_in_100M,i_power_rst)    
FILE fpin : text IS in "D:\2024Projects\signalling\tb_sfp_in_data_en.txt";
VARIABLE rdbuf: line;
variable intdata : integer;
BEGIN
IF(clk_in_100M'event AND clk_in_100M= '1') THEN
    IF(i_power_rst = '1') THEN  	
        i_sfp_data_en   <= (others => '0');
    ELSE
    -- if (sfp_start_flag_delay = '1') then
        if(not endfile(fpin)) then
            READLINE(fpin, rdbuf);
            READ(rdbuf, intdata);
            i_sfp_data_en <= conv_std_logic_vector(intdata,1);
            send_flag <= '0';
        else
            i_sfp_data_en <= (others => '0');
            send_flag <= '1';
        end if;
    -- else
    --     i_sfp_data_en   <= (others => '0');
    -- end if;
    END IF;
END IF;
END PROCESS; 
-------------------------------------------------------------------------------
read_input_net_data : PROCESS(clk_in_100M,i_power_rst)    
FILE fpin : text IS in "D:\2024Projects\signalling\tb_net_in_data.txt";
VARIABLE rdbuf: line;
variable intdata : integer;
BEGIN
IF(clk_in_100M'event AND clk_in_100M= '1') THEN
    IF(i_power_rst = '1') THEN  	
        iv_ps_net_data  <= (others => '0');
        i_ps_net_en     <= (others => '0');
    ELSE
        if (send_flag_delay = '1') then
            if(not endfile(fpin)) then
                READLINE(fpin, rdbuf);
                READ(rdbuf, intdata);
                iv_ps_net_data <= conv_std_logic_vector(intdata,8);
                i_ps_net_en    <= "1";
                sfp_start_flag <= '1';
            else
                i_ps_net_en    <= "0";
            end if;
        else
            iv_ps_net_data  <= (others => '0');
            i_ps_net_en     <= (others => '0');
        end if;
    END IF;
END IF;
END PROCESS; 
-------------------------------------------------------------------------------
read_input_13p_back_data : PROCESS(clk_in_100M,i_power_rst)    
FILE fpin : text IS in "D:\2024Projects\signalling\tb_13p_back_data.txt";
VARIABLE rdbuf: line;
variable intdata : integer;
BEGIN
IF(clk_in_100M'event AND clk_in_100M= '1') THEN
    IF(i_power_rst = '1') THEN  	
        iv_13p_back_data   <= (others => '0');
    ELSE
    if (sfp_start_flag_delay = '1') then
        if(not endfile(fpin)) then
            READLINE(fpin, rdbuf);
            READ(rdbuf, intdata);
            iv_13p_back_data <= conv_std_logic_vector(intdata,8);
        end if;
    else
        iv_13p_back_data   <= (others => '0');
    end if;
    END IF;
END IF;
END PROCESS; 

read_input_13p_back_data_en : PROCESS(clk_in_100M,i_power_rst)    
FILE fpin : text IS in "D:\2024Projects\signalling\tb_13p_back_data_en.txt";
VARIABLE rdbuf: line;
variable intdata : integer;
BEGIN
IF(clk_in_100M'event AND clk_in_100M= '1') THEN
    IF(i_power_rst = '1') THEN  	
        i_13p_back_en   <= (others => '0');
    ELSE
    if (sfp_start_flag_delay = '1') then
        if(not endfile(fpin)) then
            READLINE(fpin, rdbuf);
            READ(rdbuf, intdata);
            i_13p_back_en <= conv_std_logic_vector(intdata,1);
        else
            i_13p_back_en <= (others => '0');
        end if;
    else
        i_13p_back_en   <= (others => '0');
    end if;
    END IF;
END IF;
END PROCESS; 
-------------------------------------------------------------------------------
inst_signalling_z7_reshape_back_data : signalling_z7_reshape_back_data 
Port map(
    i_power_rst             => i_power_rst      ,
        
    rx_clk_98_208M          => rx_clk_98_208M   ,
    i_13p_back_en           => i_13p_back_en(0) ,
    iv_13p_back_data        => iv_13p_back_data ,
     
    clk_in_100M             => clk_in_100M      ,
    i_sfp_data_en           => i_sfp_data_en(0) ,
    iv_sfp_data             => iv_sfp_data      ,
    o_sfp_data_en           => send_sfp_data_en ,
    ov_sfp_data             => send_sfp_data    ,
        
    i_ps_net_en             => i_ps_net_en(0)   ,
    iv_ps_net_data          => iv_ps_net_data   ,
    o_ps_net_en             => ps_back_data_en  ,
    ov_ps_net_data          => ps_back_data     
);
-------------------------------------------------------------------------------
end Behavioral;
