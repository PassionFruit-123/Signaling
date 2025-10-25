----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 2025/04/21 19:51:52
-- Design Name: 
-- Module Name: Frame_Generate - Behavioral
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
use ieee.numeric_std.all;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity Frame_Generate is
Port ( 
    -- inputs
    i_clk           : in std_logic;
    i_rst           : in std_logic;

    iv_package_num  : in std_logic_vector(7 downto 0);
    iv_frame_len    : in std_logic_vector(1 downto 0);
    -- outputs
    o_frame_ena     : out std_logic;
    ov_frame_data   : out std_logic_vector(7 downto 0)
);
end Frame_Generate;

architecture Behavioral of Frame_Generate is

constant start_framehead : std_logic_vector(31 downto 0) := x"1A2B3C4D";
constant body_framehead  : std_logic_vector(31 downto 0) := x"AABBCCDD";
constant end_framehead   : std_logic_vector(31 downto 0) := x"A1B2C3D4";
constant SingleUser_framehead : std_logic_vector(31 downto 0) := x"5CE79F2D";


signal clk_cnt : std_logic_vector(31 downto 0);
signal frame_cnt : std_logic_vector(7 downto 0);

signal frame_head : std_logic_vector(31 downto 0);
signal frame_idx  : std_logic_vector(15 downto 0);

signal user_data : std_logic_vector(7 downto 0);
signal frame_tail : std_logic;

begin

-- count process clocks
process(i_clk)
begin
    if (i_clk'event and i_clk='1') then
        if (i_rst='1') then
            clk_cnt <= (others=>'0');
        elsif (frame_cnt=iv_package_num) then
            clk_cnt <= clk_cnt;
        elsif ((clk_cnt=1061 and iv_frame_len="00") or (clk_cnt=1116 and iv_frame_len="01") or (clk_cnt=1172 and iv_frame_len="10")) then
            clk_cnt <= (others=>'0');
        else
            clk_cnt <= clk_cnt + '1';
        end if;
    end if;
end process;

-- frame count
process(i_clk)
begin
    if (i_clk'event and i_clk='1') then
        if (i_rst='1') then
            frame_cnt <= (others=>'0');
        else
            frame_cnt <= frame_cnt + frame_tail;
        end if;
    end if;
end process;

-- frame head generate
process(i_clk)
begin
    if (i_clk'event and i_clk='1') then
        if (i_rst='1') then
            frame_head <= (others=>'0');
        else
            if (iv_package_num=1) then
                frame_head <= SingleUser_framehead;
            elsif (frame_cnt=0) then
                frame_head <= start_framehead;
            elsif (frame_cnt=iv_package_num-1) then
                frame_head <= end_framehead;
            else
                frame_head <= body_framehead;
            end if;
        end if;
    end if;
end process;

-- count frame index
process(i_clk)
begin
    if (i_clk'event and i_clk='1') then
        if (i_rst='1') then
            frame_idx <= (others=>'0');
        elsif (clk_cnt=1) then
            frame_idx <= frame_idx + '1';
        else
            frame_idx <= frame_idx;
        end if;
    end if;
end process;

-- generate user data
process(i_clk)
begin
    if (i_clk'event and i_clk='1') then
        if (i_rst='1') then
            user_data <= (others=>'0');
        else
            user_data <= user_data + "01011101";
        end if;
    end if;
end process;

-- generate frame data
process(i_clk)
variable frame_num : std_logic_vector(15 downto 0);
begin
    if (i_clk'event and i_clk='1') then
        if (i_rst='1') then
            o_frame_ena <= '0';
            ov_frame_data <= (others=>'0');
            frame_tail <= '0';
        elsif (clk_cnt>10 and clk_cnt<=30) then
            frame_num := frame_idx - 1;
            o_frame_ena <= '1';
            case conv_integer(clk_cnt) is
                when 11 => ov_frame_data <= frame_head(31 downto 24);
                when 12 => ov_frame_data <= frame_head(23 downto 16);
                when 13 => ov_frame_data <= frame_head(15 downto 8);
                when 14 => ov_frame_data <= frame_head(7 downto 0);
                when 15 => ov_frame_data <= frame_num(15 downto 8); -- (others=>'0');
                when 16 => ov_frame_data <= frame_num(7 downto 0);  -- (others=>'0');
                when 25 => ov_frame_data <= iv_frame_len&"000000";
                when others => ov_frame_data <= (others=>'0');
            end case;
        elsif (clk_cnt>30) then
            case iv_frame_len is
            when "00" =>
                if (clk_cnt<=71) then
                    o_frame_ena <= '1';
                    ov_frame_data <= user_data;
                elsif (clk_cnt=72) then
                    o_frame_ena <= '1';
                    ov_frame_data(7 downto 4) <= user_data(7 downto 4);
                    ov_frame_data(3 downto 0) <= "0000";
                    frame_tail <= '1';
                else
                    o_frame_ena <= '0';
                    ov_frame_data <= (others=>'0');
                    frame_tail <= '0';
                end if;
            when "01" =>
                if (clk_cnt<=127) then
                    o_frame_ena <= '1';
                    ov_frame_data <= user_data;
                else
                    o_frame_ena <= '0';
                    ov_frame_data <= (others=>'0');
                end if;
                if (clk_cnt=127) then
                    frame_tail <= '1';
                else
                    frame_tail <= '0';
                end if;
            when "10" =>
                if (clk_cnt<=182) then
                    o_frame_ena <= '1';
                    ov_frame_data <= user_data;
                elsif (clk_cnt=183) then
                    o_frame_ena <= '1';
                    ov_frame_data(7 downto 4) <= user_data(7 downto 4);
                    ov_frame_data(3 downto 0) <= "0000";
                    frame_tail <= '1';
                else
                    o_frame_ena <= '0';
                    ov_frame_data <= (others=>'0');
                    frame_tail <= '0';
                end if;
            when others =>
                o_frame_ena <= '0';
                ov_frame_data <= (others=>'0');
            end case;
        end if;
    end if;
end process;

end Behavioral;

