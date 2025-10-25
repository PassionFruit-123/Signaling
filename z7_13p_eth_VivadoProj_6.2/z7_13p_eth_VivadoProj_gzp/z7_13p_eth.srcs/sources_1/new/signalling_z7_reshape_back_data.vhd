----------------------------------------------------------------------------------
-- Company: 
-- Engineer: GUO ZHIPENG
-- 
-- Create Date: 2025/04/21 17:08:16
-- Design Name: 
-- Module Name: signalling_z7_reshape_back_data - Behavioral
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

entity signalling_z7_reshape_back_data is -- �?好在外部选�?�一�? 使用哪个光口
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
    ov_ps_net_data      : out std_logic_vector(7 downto 0);     -- The optical port data is sent back to the PS terminal in network port format
    --------------------
    o_package_num_en    : out std_logic;                        -- start signal for Frame_Generate Module
    ov_package_num      : out std_logic_vector(7 downto 0);     -- control signal for Frame_Generate Module
    --------------------
    o_host_machine_rst  : out std_logic;                        -- host machine reset signal
    o_net_frame_type_en : out std_logic;                        -- net frame type enable
    ov_net_frame_type   : out std_logic_vector(15 downto 0)     -- net frame type
);
end signalling_z7_reshape_back_data;

architecture Behavioral of signalling_z7_reshape_back_data is
-------------------------------------------------------------------------------
signal sfp_data_en_d1       : std_logic;
signal sfp_data_en_d2       : std_logic;
signal sfp_data_en_d3       : std_logic;
signal sfp_data_d1          : std_logic_vector( 7 downto 0);
signal sfp_data_d2          : std_logic_vector( 7 downto 0);
signal sfp_data_d3          : std_logic_vector( 7 downto 0);
signal sfp_data_start_flag  : std_logic;
signal sfp_data_end_flag    : std_logic;
-------------------------------------------------------------------------------
signal net_payload_en       : std_logic;
signal net_payload_data     : std_logic_vector( 7 downto 0);
-------------------------------------------------------------------------------
signal NetFrmLen            : std_logic_vector(31 downto 0);
signal NetFrmType           : std_logic_vector(15 downto 0);
signal NetFrmNum            : std_logic_vector(31 downto 0);
signal PayloadByte1         : std_logic_vector( 7 downto 0);
-------------------------------------------------------------------------------
signal sfp_frm_head         : std_logic_vector(31 downto 0);
signal sfp_frm_seq          : std_logic_vector(15 downto 0);
signal sfp_frm_len          : std_logic_vector( 3 downto 0); -- 1/2/3
signal frm_location         : std_logic;  
constant SFP_BACK_FRM_SPACE : integer := 100000; -- space between sfp back frames
signal tmp_frame_sapce      : std_logic_vector(31 downto 0) := CONV_STD_LOGIC_VECTOR(SFP_BACK_FRM_SPACE,32); -- space between sfp back frames
signal tmp_frame_sapce_d1   : std_logic_vector(31 downto 0);
signal tmp_frame_sapce_d2   : std_logic_vector(31 downto 0);
-------------------------------------------------------------------------------
signal net_byte_cnt         : std_logic_vector(11 downto 0); -- count input net frame bytes
signal sfp_byte_cnt         : std_logic_vector( 7 downto 0); -- count input sfp frame bytes
signal head_shift_reg       : std_logic_vector(31 downto 0);
signal back_byte_cnt        : std_logic_vector( 7 downto 0); -- count output sfp frame bytes
signal frame_space_cnt      : std_logic_vector(31 downto 0); -- count space between sfp back frames
-------------------------------------------------------------------------------
constant RESET_FRMTYPE      : std_logic_vector(15 downto 0) := x"A1E1"; -- system reset
constant SFP_SEND_FRMTYPE   : std_logic_vector(15 downto 0) := x"A2FF"; -- send to optical port
constant SFP_BACK_FRMTYPE   : std_logic_vector(15 downto 0) := x"A1FF"; -- back to host machine
signal Sfp_Back_Frm_All_Len : std_logic_vector(31 downto 0); -- All length of one sfp back frame
signal Sfp_Back_Frm_Len     : std_logic_vector(31 downto 0); -- length of one sfp back frame except sync head
signal Sfp_Back_Frm_Num     : std_logic_vector(31 downto 0);
signal Sfp_Back_Frm_Reserve_Byte    : std_logic_vector(31 downto 0);
signal Fill_Byte_Flag       : std_logic; -- Fill an odd-length frame with one byte to make it an even-length frame
-------------------------------------------------------------------------------
constant STATUS_FRMLEN      : std_logic_vector(31 downto 0) := x"00000546";
constant STATUS_FRMTYPE     : std_logic_vector(15 downto 0) := x"0101";
constant STATUS_FRMNUM      : std_logic_vector(31 downto 0) := x"00000000";
-------------------------------------------------------------------------------
constant SYNC_HEAD          : std_logic_vector(31 downto 0) := x"1AB24CD8";
constant DEST_ID            : std_logic_vector( 7 downto 0) := x"81";
constant SRC_ID             : std_logic_vector( 7 downto 0) := x"02";
constant RESERVED_BYTE_BUSY : std_logic_vector(31 downto 0) := x"FFFFFFFF";
constant RESERVED_BYTE_FREE : std_logic_vector(31 downto 0) := x"00000000";
constant CRC_BYTE           : std_logic_vector(15 downto 0) := x"CCCC";
-------------------------------------------------------------------------------
constant LEN_EXCLUD_PAYLOAD : integer := 4+4+2+4+1+1+4+2; -- length excluding payload
constant LEN_BEFORE_PAYLOAD : integer := 4+4+2+4+1+1+4;   -- length before payload
-------------------------------------------------------------------------------
signal read_flag            : std_logic;
signal read_flag_d1         : std_logic;
signal ready_flag           : std_logic;
-------------------------------------------------------------------------------
signal sfp_back_data_en     : std_logic;
signal sfp_back_data        : std_logic_vector(7 downto 0);
-------------------------------------------------------------------------------
signal reset_cnt            : std_logic_vector(11 downto 0);
-------------------------------------------------------------------------------
COMPONENT fifo_register_sfp_input_data
PORT (
    clk         : IN  STD_LOGIC;
    srst        : IN  STD_LOGIC;
    din         : IN  STD_LOGIC_VECTOR(9 DOWNTO 0);
    wr_en       : IN  STD_LOGIC;
    rd_en       : IN  STD_LOGIC;
    dout        : OUT STD_LOGIC_VECTOR(9 DOWNTO 0);
    full        : OUT STD_LOGIC;
    empty       : OUT STD_LOGIC;
    valid       : OUT STD_LOGIC
);
END COMPONENT;
signal fifo_sfp_wr_en       : std_logic;
signal fifo_sfp_data_in     : std_logic_vector(9 downto 0);
signal fifo_sfp_rd_en       : std_logic;
signal fifo_sfp_data_out    : std_logic_vector(9 downto 0);
signal fifo_sfp_full        : std_logic;
signal fifo_sfp_empty       : std_logic;
signal fifo_sfp_data_out_en : std_logic;
-------------------------------------------------------------------------------
COMPONENT fifo_register_sfp_data_len
PORT (
    clk         : IN  STD_LOGIC;
    srst        : IN  STD_LOGIC;
    din         : IN  STD_LOGIC_VECTOR(20 DOWNTO 0);
    wr_en       : IN  STD_LOGIC;
    rd_en       : IN  STD_LOGIC;
    dout        : OUT STD_LOGIC_VECTOR(20 DOWNTO 0);
    full        : OUT STD_LOGIC;
    empty       : OUT STD_LOGIC;
    valid       : OUT STD_LOGIC
);
END COMPONENT;
signal fifo_len_wr_en           : std_logic;
signal fifo_len_data_in         : std_logic_vector(20 downto 0);
signal fifo_len_rd_en           : std_logic;
signal fifo_len_data_out        : std_logic_vector(20 downto 0);
signal fifo_len_full            : std_logic;
signal fifo_len_empty           : std_logic;
signal fifo_len_data_out_en     : std_logic;
-------------------------------------------------------------------------------
signal back_13p_en_d1           : std_logic;
signal back_13p_en_d2           : std_logic;
signal back_13p_en_d3           : std_logic;
signal back_13p_en_neg          : std_logic;
signal back_13p_en_neg_d1       : std_logic;
signal back_13p_en_neg_d2       : std_logic;
-------------------------------------------------------------------------------
COMPONENT fifo_13p_data_cross_clk
PORT (
    wr_clk          : IN  STD_LOGIC;
    wr_rst          : IN  STD_LOGIC;
    rd_clk          : IN  STD_LOGIC;
    rd_rst          : IN  STD_LOGIC;
    din             : IN  STD_LOGIC_VECTOR(7 DOWNTO 0);
    wr_en           : IN  STD_LOGIC;
    rd_en           : IN  STD_LOGIC;
    dout            : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
    full            : OUT STD_LOGIC;
    empty           : OUT STD_LOGIC;
    valid           : OUT STD_LOGIC;
    wr_data_count   : OUT STD_LOGIC_VECTOR(10 DOWNTO 0)
);
END COMPONENT;
signal fifo_back_rd_en          : std_logic;
signal fifo_back_dout           : std_logic_vector(7 downto 0);
signal fifo_back_full           : std_logic;
signal fifo_back_empty          : std_logic;
signal fifo_back_data_out_en    : std_logic;
signal fifo_back_data_count     : std_logic_vector(10 downto 0);
-------------------------------------------------------------------------------
component delay_signal is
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
end component;
signal fifo_sfp_data_out_delay  : std_logic_vector(7 downto 0);
-------------------------------------------------------------------------------
component z7_heartbeat_response is
  port (
    i_rst                   : in  std_logic;
    i_clk                   : in  std_logic;
    i_net_frame_type_en     : in  std_logic;
    iv_net_frame_type       : in  std_logic_vector(15 downto 0);
    sfp_uplink_data_en      : in  std_logic;
    sfp_downlink_data_en    : in  std_logic;
    
    heartbeat_response_en   : out std_logic;
    heaerbeat_response_data : out std_logic_vector(7 downto 0)
  );
end component;
signal net_frame_type_en        : std_logic;
signal net_frame_type           : std_logic_vector(15 downto 0);
signal sfp_downlink_data_en     : std_logic;
signal sfp_downlink_data        : std_logic_vector(7 downto 0);
signal heartbeat_response_en    : std_logic; 
signal heaerbeat_response_data  : std_logic_vector(7 downto 0);
-------------------------------------------------------------------------------
COMPONENT ila_reshape_back_data
PORT (
    clk     : IN STD_LOGIC;
    probe0  : IN STD_LOGIC_VECTOR( 0 DOWNTO 0);
    probe1  : IN STD_LOGIC_VECTOR( 7 DOWNTO 0);
    probe2  : IN STD_LOGIC_VECTOR( 0 DOWNTO 0);
    probe3  : IN STD_LOGIC_VECTOR( 7 DOWNTO 0);
    probe4  : IN STD_LOGIC_VECTOR( 0 DOWNTO 0);
    probe5  : IN STD_LOGIC_VECTOR( 7 DOWNTO 0);
    probe6  : IN STD_LOGIC_VECTOR( 0 DOWNTO 0);
    probe7  : IN STD_LOGIC_VECTOR( 7 DOWNTO 0);
    probe8  : IN STD_LOGIC_VECTOR( 0 DOWNTO 0);
    probe9  : IN STD_LOGIC_VECTOR( 7 DOWNTO 0);
    probe10 : IN STD_LOGIC_VECTOR(15 DOWNTO 0);
    probe11 : IN STD_LOGIC_VECTOR( 7 DOWNTO 0);
    probe12 : IN STD_LOGIC_VECTOR(31 DOWNTO 0);
    probe13 : IN STD_LOGIC_VECTOR(11 DOWNTO 0);
    probe14 : IN STD_LOGIC_VECTOR( 0 DOWNTO 0);
    probe15 : IN STD_LOGIC_VECTOR(20 DOWNTO 0)
);
END COMPONENT;
-------------------------------------------------------------------------------
COMPONENT vio_back_space
PORT (
    clk         : IN STD_LOGIC;
    probe_out0  : OUT STD_LOGIC_VECTOR(31 DOWNTO 0)
);
END COMPONENT;
-------------------------------------------------------------------------------
begin
-------------------------------------------------------------------------------
inst_vio_back_space : vio_back_space
PORT MAP (
    clk         => clk_in_100M,
    probe_out0  => tmp_frame_sapce
);
-------------------------------------------------------------------------------
delay_vio_output : process(clk_in_100M)
begin
if(clk_in_100M'event and clk_in_100M = '1') then
    tmp_frame_sapce_d1  <= tmp_frame_sapce;
    tmp_frame_sapce_d2  <= tmp_frame_sapce_d1;
end if;
end process;
-------------------------------------------------------------------------------
delay_input : process(i_power_rst,clk_in_100M)
begin
if(clk_in_100M'event and clk_in_100M = '1') then
    if(i_power_rst = '1') then
        sfp_data_en_d1      <= '0';
        sfp_data_en_d2      <= '0';
        sfp_data_en_d3      <= '0';
        sfp_data_d1         <= (others => '0');
        sfp_data_d2         <= (others => '0');
        sfp_data_d3         <= (others => '0');
        sfp_data_start_flag <= '0';
        sfp_data_end_flag   <= '0';
    else
        sfp_data_en_d1      <= i_sfp_data_en;
        sfp_data_en_d2      <= sfp_data_en_d1;
        sfp_data_en_d3      <= sfp_data_en_d2;
        sfp_data_d1         <= iv_sfp_data;
        sfp_data_d2         <= sfp_data_d1;
        sfp_data_d3         <= sfp_data_d2;
        sfp_data_start_flag <= sfp_data_en_d2 and (not sfp_data_en_d3);
        sfp_data_end_flag   <= sfp_data_en_d1 and (not i_sfp_data_en);
    end if;
end if;
end process;
-------------------------------------------------------------------------------
----- Parse out the frame paraments of network port frames -----
-------------------------------------------------------------------------------
shift_register_net_data : process(i_power_rst,clk_in_100M)
begin
if(clk_in_100M'event and clk_in_100M = '1') then
    if(i_power_rst = '1') then
        head_shift_reg <= (others => '0');
    else
        if(i_ps_net_en = '1') then
            head_shift_reg <= head_shift_reg(23 downto 0) & iv_ps_net_data;
        else
            head_shift_reg <= head_shift_reg;
        end if;
    end if;
end if;
end process;

frame_byte_counter : process(i_power_rst,clk_in_100M)
begin
if(clk_in_100M'event and clk_in_100M = '1') then
    if(i_power_rst = '1') then
        net_byte_cnt <= (others => '0');
    else
        if (head_shift_reg = SYNC_HEAD) then
            net_byte_cnt <= x"001";
        elsif (i_ps_net_en = '1' and net_byte_cnt > 0) then
            net_byte_cnt <= net_byte_cnt + i_ps_net_en;
        else
            net_byte_cnt <= (others => '0');
        end if;
    end if;
end if;
end process;

net_frame_type_detect : process(i_power_rst,clk_in_100M)
begin
if(clk_in_100M'event and clk_in_100M = '1') then
    if(i_power_rst = '1') then
        NetFrmLen  <= (others => '0');
        NetFrmType <= (others => '0');
        NetFrmNum  <= (others => '0');
        PayloadByte1 <= (others => '0');
    else
        -- B1-B4 FRAME LENGTH
        if (net_byte_cnt = 0) then -- BYTE 1
            NetFrmLen(31 downto 24) <= iv_ps_net_data;
        elsif (net_byte_cnt = 1) then -- BYTE 2
            NetFrmLen(23 downto 16)  <= iv_ps_net_data;
        elsif (net_byte_cnt = 2) then -- BYTE 3
            NetFrmLen(15 downto  8)  <= iv_ps_net_data;
        elsif (net_byte_cnt = 3) then -- BYTE 4
            NetFrmLen( 7 downto  0)  <= iv_ps_net_data;
        end if;
        -- B5-B6 FRAME TYPE
        if (net_byte_cnt = 4) then -- BYTE 5
            NetFrmType(15 downto 8) <= iv_ps_net_data;
        elsif (net_byte_cnt = 5) then -- BYTE 6
            NetFrmType(7 downto 0)  <= iv_ps_net_data;
        end if;
        -- B7-B10 FRAME NUMBER
        if (net_byte_cnt = 6) then -- BYTE 7
            NetFrmNum(31 downto 24) <= iv_ps_net_data;
        elsif (net_byte_cnt = 7) then -- BYTE 8
            NetFrmNum(23 downto 16) <= iv_ps_net_data;
        elsif (net_byte_cnt = 8) then -- BYTE 9
            NetFrmNum(15 downto  8) <= iv_ps_net_data;
        elsif (net_byte_cnt = 9) then -- BYTE 10
            NetFrmNum( 7 downto  0) <= iv_ps_net_data;
        end if;
        -- B17 FIRST PAYLOAD BYTE, Extract for Frame_Generate module to generate optical packages ("iv_package_num")
        if (net_byte_cnt = 16) then -- BYTE 17
            PayloadByte1 <= iv_ps_net_data;
        end if;
    end if;
end if;
end process;

net_payload_enable_gen : process(i_power_rst,clk_in_100M)
begin
if(clk_in_100M'event and clk_in_100M = '1') then
    if(i_power_rst = '1') then
        net_payload_en   <= '0';
        net_payload_data <= (others => '0');
    else
        if (net_byte_cnt >= 16 and net_byte_cnt <= NetFrmLen - 1 - 2) then -- PAYLOAD
            net_payload_en   <= i_ps_net_en   ;
            net_payload_data <= iv_ps_net_data;
        else
            net_payload_en   <= '0';
            net_payload_data <= (others => '0');
        end if;
    end if;
end if;
end process;
-------------------------------------------------------------------------------
----- Parse out the frame paraments of optical port frames -----
-------------------------------------------------------------------------------
sfp_byte_count_generate : process(i_power_rst,clk_in_100M)
begin
if(clk_in_100M'event and clk_in_100M = '1') then
    if(i_power_rst = '1') then
        sfp_byte_cnt <= (others => '0');
    else
        if (i_sfp_data_en = '1' and sfp_data_en_d1 = '0') then
            sfp_byte_cnt <= x"01";
        else
            sfp_byte_cnt <= sfp_byte_cnt + i_sfp_data_en;
        end if;
    end if;
end if;
end process;

sfp_data_frame_parament_get : process(i_power_rst,clk_in_100M)
begin
if(clk_in_100M'event and clk_in_100M = '1') then
    if(i_power_rst = '1') then
        sfp_frm_head <= (others => '0');
        sfp_frm_seq  <= (others => '0');
        sfp_frm_len  <= (others => '0');
    else
        -- B1-B4 Frame Head
        if (sfp_byte_cnt = 1) then
            sfp_frm_head(31 downto 24) <= sfp_data_d1;
        elsif (sfp_byte_cnt = 2) then
            sfp_frm_head(23 downto 16) <= sfp_data_d1;
        elsif (sfp_byte_cnt = 3) then
            sfp_frm_head(15 downto  8) <= sfp_data_d1;
        elsif (sfp_byte_cnt = 4) then
            sfp_frm_head( 7 downto  0) <= sfp_data_d1;
        else
            sfp_frm_head <= sfp_frm_head;
        end if;
        -- B5-B6 Frame Sequence Number
        if (sfp_byte_cnt = 5) then
            sfp_frm_seq(15 downto  8) <= sfp_data_d1;
        elsif (sfp_byte_cnt = 6) then
            sfp_frm_seq( 7 downto  0) <= sfp_data_d1;
        else
            sfp_frm_seq <= sfp_frm_seq;
        end if;
        -- B14.75-B15.25 Frame Len
        if (sfp_byte_cnt = 14) then
            sfp_frm_len(3 downto 2) <= sfp_data_d1(1 downto 0);
        elsif (sfp_byte_cnt = 15) then
            sfp_frm_len(1 downto 0) <= sfp_data_d1(7 downto 6);
        else
            sfp_frm_len <= sfp_frm_len;
        end if;
    end if;
end if;
end process; 

last_sfp_frame_detect : process(i_power_rst,clk_in_100M)
begin
if(clk_in_100M'event and clk_in_100M = '1') then
    if(i_power_rst = '1') then
        frm_location <= '0';
    else
        if (sfp_frm_head = x"5CE79F2D" or sfp_frm_head = x"A1B2C3D4") then -- single user frame or ending frame of mult users
            frm_location <= '1'; -- '1' means the last frame
        else
            frm_location <= '0';
        end if;
    end if;
end if;
end process;
-------------------------------------------------------------------------------
----- BUFFER 1 --> register input sfp data frame parament -----
-------------------------------------------------------------------------------
inst_fifo_register_sfp_data_len : fifo_register_sfp_data_len
port map (
    clk     => clk_in_100M      ,
    srst    => i_power_rst      ,
    din     => fifo_len_data_in ,
    wr_en   => fifo_len_wr_en   , 
    rd_en   => fifo_len_rd_en   ,
    dout    => fifo_len_data_out,
    full    => fifo_len_full    ,
    empty   => fifo_len_empty   ,
    valid   => fifo_len_data_out_en
);

fifo_frm_len_input_signal_generate : process(i_power_rst,clk_in_100M)
begin
if(clk_in_100M'event and clk_in_100M = '1') then
    if(i_power_rst = '1') then
        fifo_len_wr_en   <= '0';
        fifo_len_data_in <= (others => '0');
    else
        if (sfp_byte_cnt = 16) then -- refresh after afp frame paraments have been gotten
            fifo_len_wr_en   <= '1';
            fifo_len_data_in <= frm_location&sfp_frm_seq&sfp_frm_len;
        else
            fifo_len_wr_en   <= '0';
            fifo_len_data_in <= (others => '0');
        end if;
    end if;
end if;
end process; 
-------------------------------------------------------------------------------
----- BUFFER 2 --> register input optical port frames -----
-------------------------------------------------------------------------------
inst_fifo_register_sfp_input_data : fifo_register_sfp_input_data
port map (
    clk     => clk_in_100M      ,
    srst    => i_power_rst      ,
    din     => fifo_sfp_data_in ,
    wr_en   => fifo_sfp_wr_en   , 
    rd_en   => fifo_sfp_rd_en   ,
    dout    => fifo_sfp_data_out,
    full    => fifo_sfp_full    ,
    empty   => fifo_sfp_empty   ,
    valid   => fifo_sfp_data_out_en
);

fifo_register_sfp_input_signal_generate : process(i_power_rst,clk_in_100M)
begin
if(clk_in_100M'event and clk_in_100M = '1') then
    if(i_power_rst = '1') then
        fifo_sfp_wr_en   <= '0';
        fifo_sfp_data_in <= (others => '0');
    else
        fifo_sfp_wr_en   <= sfp_data_en_d3;
        fifo_sfp_data_in <= sfp_data_start_flag&sfp_data_end_flag&sfp_data_d3;
    end if;
end if;
end process;

fifo_register_sfp_read_en_generate : process(i_power_rst,clk_in_100M)
begin
if(clk_in_100M'event and clk_in_100M = '1') then
    if(i_power_rst = '1') then
        fifo_sfp_rd_en <= '0';
    else
        if (read_flag = '1' and ready_flag = '1' and fifo_len_empty = '0') then -- host machine asks for sfp back data (and) module has finished sending last frame
            fifo_sfp_rd_en <= '1';
        elsif (fifo_sfp_data_out_en = '1' and fifo_sfp_data_out(8) = '1') then -- read_en keep high until the end of one sfp frame
            fifo_sfp_rd_en <= '0';
        end if;
    end if;
end if;
end process;  
-------------------------------------------------------------------------------
read_flag_generate : process(i_power_rst,clk_in_100M)
begin
if(clk_in_100M'event and clk_in_100M = '1') then
    if(i_power_rst = '1') then
        read_flag    <= '0';
        read_flag_d1 <= '0';
    else
        read_flag_d1 <= read_flag;
        if (NetFrmType = SFP_BACK_FRMTYPE) then -- host machine asks for sfp back data
            read_flag <= '1';
        else
            read_flag <= '0';
        end if;
    end if;
end if;
end process;

ready_flag_generate : process(i_power_rst,clk_in_100M)
begin
if(clk_in_100M'event and clk_in_100M = '1') then
    if(i_power_rst = '1') then
        ready_flag <= '0';
    else
        if (frame_space_cnt = tmp_frame_sapce_d2 and fifo_sfp_empty = '0') then -- ready to send next frame
            ready_flag <= '1';
        else
            ready_flag <= '0';
        end if;
    end if;
end if;
end process;
-------------------------------------------------------------------------------
----- Generate the optical port back frames to host machine -----
-------------------------------------------------------------------------------
frame_parament_read_and_generate : process(i_power_rst,clk_in_100M)
begin
if(clk_in_100M'event and clk_in_100M = '1') then
    if(i_power_rst = '1') then
        fifo_len_rd_en   <= '0';
        Sfp_Back_Frm_Len <= conv_std_logic_vector(62+LEN_EXCLUD_PAYLOAD-4,32);
        Sfp_Back_Frm_All_Len <= conv_std_logic_vector(62+LEN_EXCLUD_PAYLOAD,32);
        Sfp_Back_Frm_Num <= (others => '0');
        Sfp_Back_Frm_Reserve_Byte <= (others => '0');
        Fill_Byte_Flag   <= '0';
    else
        if (fifo_sfp_data_out_en = '1' and fifo_sfp_data_out(9) = '1') then -- refresh at start of one sfp back frame
            fifo_len_rd_en <= '1';
        else
            fifo_len_rd_en <= '0';
        end if;
        -- get sfp back frame parament from fifo_len
        if (fifo_len_data_out_en = '1') then
            -- caculate the length of one sfp back frame
            case (fifo_len_data_out(3 downto 0)) is -- block numbers in one user's payload 
                when x"0" => 
                    Sfp_Back_Frm_All_Len <= conv_std_logic_vector(62 + LEN_EXCLUD_PAYLOAD,32);
                    Sfp_Back_Frm_Len     <= conv_std_logic_vector(62 + LEN_EXCLUD_PAYLOAD - 4,32);  -- 62 = 4+2+2+12+42
                    Fill_Byte_Flag <= '0';
                when x"1" => 
                    Sfp_Back_Frm_All_Len <= conv_std_logic_vector(118 + LEN_EXCLUD_PAYLOAD,32);
                    Sfp_Back_Frm_Len     <= conv_std_logic_vector(118 + LEN_EXCLUD_PAYLOAD - 4,32); -- 118 = 4+2+2+12+97 +1
                    Fill_Byte_Flag <= '1';
                when x"2" => 
                    Sfp_Back_Frm_All_Len <= conv_std_logic_vector(174 + LEN_EXCLUD_PAYLOAD,32);
                    Sfp_Back_Frm_Len     <= conv_std_logic_vector(174 + LEN_EXCLUD_PAYLOAD - 4,32); -- 174 = 4+2+2+12+153 +1
                    Fill_Byte_Flag <= '1'; -- Fill an odd-length frame with one byte to make it an even frame
                when others => null;
            end case;
            -- generate the frame number of one sfp back frame
            Sfp_Back_Frm_Num <= NetFrmNum + fifo_len_data_out(19 downto 4);
            -- generate the reserved bytes of one sfp back frame
            if (fifo_len_data_out(20) = '1') then
                Sfp_Back_Frm_Reserve_Byte <= RESERVED_BYTE_FREE; -- End frame
            else
                Sfp_Back_Frm_Reserve_Byte <= RESERVED_BYTE_BUSY; -- Intermediate frame
            end if;
        else
            Sfp_Back_Frm_Len <= Sfp_Back_Frm_Len;
            Sfp_Back_Frm_Num <= Sfp_Back_Frm_Num;
            Sfp_Back_Frm_Reserve_Byte <= Sfp_Back_Frm_Reserve_Byte;
            Fill_Byte_Flag <= Fill_Byte_Flag;
        end if;
    end if;
end if;
end process;

back_byte_cnt_generate : process(i_power_rst,clk_in_100M)
begin
if(clk_in_100M'event and clk_in_100M = '1') then
    if(i_power_rst = '1') then
        back_byte_cnt <= (others => '0');
    else
        if (fifo_sfp_data_out_en = '1' and fifo_sfp_data_out(9) = '1' ) then -- reset at start of one sfp back frame
            back_byte_cnt <= x"01";
        elsif (back_byte_cnt > 0 and back_byte_cnt < Sfp_Back_Frm_All_Len) then
            back_byte_cnt <= back_byte_cnt + 1;
        else
            back_byte_cnt <= (others => '0');
        end if;
    end if;
end if;
end process;

inst_delay_fifo_data_out : delay_signal
generic map(
    Width           => 8,
    delay_num       => LEN_BEFORE_PAYLOAD 
)
Port map(
    i_clk           => clk_in_100M      ,
    i_rst           => i_power_rst      ,
    iv_data         => fifo_sfp_data_out(7 downto 0),
    
    ov_data         => fifo_sfp_data_out_delay
);

sfp_back_frames_gen : process(i_power_rst,clk_in_100M)
begin
if(clk_in_100M'event and clk_in_100M = '1') then
    if(i_power_rst = '1') then
        sfp_back_data_en  <= '0';
        sfp_back_data     <= (others => '0');
    else
        if (back_byte_cnt > 0) then
            sfp_back_data_en <= '1';
        else
            sfp_back_data_en <= '0';
        end if;
        if (back_byte_cnt >= 21 and back_byte_cnt <= Sfp_Back_Frm_All_Len - 2 - Fill_Byte_Flag) then -- payload part
            sfp_back_data <= fifo_sfp_data_out_delay;
        elsif (back_byte_cnt = Sfp_Back_Frm_All_Len - 1 - Fill_Byte_Flag) then -- CRC byte1
            sfp_back_data <= CRC_BYTE(15 downto 8);
        elsif (back_byte_cnt = Sfp_Back_Frm_All_Len - Fill_Byte_Flag) then -- CRC byte2
            sfp_back_data <= CRC_BYTE(7 downto 0);
        else
            case back_byte_cnt is
                when x"00" =>
                    sfp_back_data <= (others => '0');
                -- B1-B4 SYNC HEAD
                when x"01" =>
                    sfp_back_data <= SYNC_HEAD(31 downto 24);
                when x"02" =>
                    sfp_back_data <= SYNC_HEAD(23 downto 16);
                when x"03" =>
                    sfp_back_data <= SYNC_HEAD(15 downto  8);
                when x"04" =>
                    sfp_back_data <= SYNC_HEAD( 7 downto  0);
                -- B5-B8 FRAME LENGTH
                when x"05" =>
                    sfp_back_data <= Sfp_Back_Frm_Len(31 downto 24);
                when x"06" =>
                    sfp_back_data <= Sfp_Back_Frm_Len(23 downto 16);
                when x"07" =>
                    sfp_back_data <= Sfp_Back_Frm_Len(15 downto  8);
                when x"08" =>
                    sfp_back_data <= Sfp_Back_Frm_Len( 7 downto  0);
                -- B9-B10 FRAME TYPE
                when x"09" =>
                    sfp_back_data <= SFP_BACK_FRMTYPE(15 downto 8);
                when x"0A" =>
                    sfp_back_data <= SFP_BACK_FRMTYPE( 7 downto 0);
                -- B11-B14 FRAME NUMBER
                when x"0B" =>
                    sfp_back_data <= Sfp_Back_Frm_Num(31 downto 24);
                when x"0C" =>
                    sfp_back_data <= Sfp_Back_Frm_Num(23 downto 16);
                when x"0D" =>
                    sfp_back_data <= Sfp_Back_Frm_Num(15 downto  8);
                when x"0E" =>
                    sfp_back_data <= Sfp_Back_Frm_Num( 7 downto  0);
                -- B15-B16 DEST ID and SOURCE ID
                when x"0F" =>
                    sfp_back_data <= DEST_ID;
                when x"10" =>
                    sfp_back_data <= SRC_ID;
                -- B17-B20 RESERVED BYTES
                when x"11" =>
                    sfp_back_data <= Sfp_Back_Frm_Reserve_Byte(31 downto 24);
                when x"12" =>
                    sfp_back_data <= Sfp_Back_Frm_Reserve_Byte(23 downto 16);
                when x"13" =>
                    sfp_back_data <= Sfp_Back_Frm_Reserve_Byte(15 downto  8);
                when x"14" =>
                    sfp_back_data <= Sfp_Back_Frm_Reserve_Byte( 7 downto  0);
                when others => 
                    sfp_back_data <= (others => '0');
            end case;
        end if;
    end if;
end if;
end process;

frame_space_cnt_generate : process(i_power_rst,clk_in_100M)
begin
if(clk_in_100M'event and clk_in_100M = '1') then
    if(i_power_rst = '1') then
        frame_space_cnt <= (others => '0');
    else
        if (read_flag = '1' and read_flag_d1 = '0') then -- host machine asks for sfp back data
            frame_space_cnt <= x"00000001";
        elsif (back_byte_cnt = Sfp_Back_Frm_All_Len) then -- finish sending one sfp back frame
            frame_space_cnt <= x"00000001";
        elsif (frame_space_cnt > 0 and frame_space_cnt < tmp_frame_sapce_d2) then -- count to maximum frame space
            frame_space_cnt <= frame_space_cnt + 1;
        elsif (ready_flag = '1') then
            frame_space_cnt <= (others => '0');
        else -- avoid net frame comes early than sfp input frames
            frame_space_cnt <= frame_space_cnt;
        end if;
    end if;
end if;
end process;
-------------------------------------------------------------------------------
----- Output the traffic data returned from 13p by crossing clock domain ------
-------------------------------------------------------------------------------
-- Transform 13p back data into 100MHz clock
inst_fifo_13p_data_cross_clk : fifo_13p_data_cross_clk
port map(
    wr_clk          => rx_clk_98_208M       ,
    wr_rst          => i_power_rst          ,
    rd_clk          => clk_in_100M          ,
    rd_rst          => i_power_rst          ,
    din             => iv_13p_back_data     ,
    wr_en           => i_13p_back_en        ,
    rd_en           => fifo_back_rd_en      ,
    dout            => fifo_back_dout       ,
    full            => fifo_back_full       ,
    empty           => fifo_back_empty      ,
    valid           => fifo_back_data_out_en,
    wr_data_count   => fifo_back_data_count 
);

delay_13p_back_data : process(i_power_rst,rx_clk_98_208M)
begin
if(rx_clk_98_208M'event and rx_clk_98_208M = '1') then
    if(i_power_rst = '1') then
        back_13p_en_d1 <= '0';
        back_13p_en_d2 <= '0';
        back_13p_en_d3 <= '0';
        back_13p_en_neg <= '0';
    else
        back_13p_en_d1 <= i_13p_back_en;
        back_13p_en_d2 <= back_13p_en_d1;
        back_13p_en_d3 <= back_13p_en_d2;
        back_13p_en_neg <= back_13p_en_d3 and (not i_13p_back_en);
    end if;
end if;
end process;

delay_13p_back_data_negative : process(i_power_rst,clk_in_100M)
begin
if(clk_in_100M'event and clk_in_100M = '1') then
    if(i_power_rst = '1') then
        back_13p_en_neg_d1 <= '0';
        back_13p_en_neg_d2 <= '0';
    else
        back_13p_en_neg_d1 <= back_13p_en_neg;
        back_13p_en_neg_d2 <= back_13p_en_neg_d1;
    end if;
end if;
end process;


back_fifo_read_en_gen : process(i_power_rst,clk_in_100M)
begin
if(clk_in_100M'event and clk_in_100M = '1') then
    if(i_power_rst = '1') then
        fifo_back_rd_en <= '0';
    else
        if (back_13p_en_neg_d2 = '1') then 
            fifo_back_rd_en <= '1'; 
        elsif (fifo_back_empty = '1') then
            fifo_back_rd_en <= '0';
        end if;
    end if;
end if;
end process;
-------------------------------------------------------------------------------
----- Choose final output data -----
-------------------------------------------------------------------------------
net_data_back : process(i_power_rst,clk_in_100M)
begin
if(clk_in_100M'event and clk_in_100M = '1') then
    if(i_power_rst = '1') then
        o_ps_net_en    <= '0';
        ov_ps_net_data <= (others => '0');
    else
        if (fifo_back_data_out_en = '1') then -- 13p back data
            o_ps_net_en    <= fifo_back_data_out_en;
            ov_ps_net_data <= fifo_back_dout;
        elsif (sfp_back_data_en = '1') then -- sfp back data
            o_ps_net_en    <= sfp_back_data_en;
            ov_ps_net_data <= sfp_back_data;
        elsif (heartbeat_response_en = '1') then -- heartbeat response data
            o_ps_net_en    <= heartbeat_response_en;
            ov_ps_net_data <= heaerbeat_response_data;
        else
            o_ps_net_en    <= '0';
            ov_ps_net_data <= (others => '0');
        end if; 
    end if;
end if;
end process;

sfp_data_output : process(i_power_rst,clk_in_100M)
begin
if(clk_in_100M'event and clk_in_100M = '1') then
    if(i_power_rst = '1') then
        sfp_downlink_data_en <= '0';
        sfp_downlink_data    <= (others => '0');
    else
        if (NetFrmType = SFP_SEND_FRMTYPE) then
            sfp_downlink_data_en <= net_payload_en  ;
            sfp_downlink_data    <= net_payload_data;
        else
            sfp_downlink_data_en <= '0';
            sfp_downlink_data    <= (others => '0');
        end if;
    end if;
end if;
end process;
o_sfp_data_en <= sfp_downlink_data_en;
ov_sfp_data   <= sfp_downlink_data;
-------------------------------------------------------------------------------
package_number_output : process(i_power_rst,clk_in_100M)
begin
if(clk_in_100M'event and clk_in_100M = '1') then
    if(i_power_rst = '1') then
        o_package_num_en <= '0';
        ov_package_num <= (others => '0');
    else
        if (NetFrmType = SFP_BACK_FRMTYPE and net_byte_cnt = 17) then
            o_package_num_en <= '1';
            ov_package_num <= PayloadByte1;
        else
            o_package_num_en <= '0';
        end if;
    end if;
end if;
end process;
-------------------------------------------------------------------------------
host_machine_rst_output : process(i_power_rst,clk_in_100M)
begin
if(clk_in_100M'event and clk_in_100M = '1') then
    if(i_power_rst = '1') then
        reset_cnt <= (others => '0');
        o_host_machine_rst <= '0';
    else
        if (NetFrmType = RESET_FRMTYPE and net_byte_cnt = 6) then
            reset_cnt <= x"001";
        else
            if (reset_cnt > 0) then
                reset_cnt <= reset_cnt + 1;
                o_host_machine_rst <= '1';
            else
                reset_cnt <= (others => '0');
                o_host_machine_rst <= '0';
            end if;
        end if;
    end if;
end if;
end process;


net_frame_type_output : process(i_power_rst,clk_in_100M)
begin
if(clk_in_100M'event and clk_in_100M = '1') then
    if(i_power_rst = '1') then
        net_frame_type_en <= '0';
        net_frame_type    <= (others => '0');
    elsif (net_byte_cnt = 6) then
        net_frame_type_en <= '1';
        net_frame_type    <= NetFrmType;
    else
        net_frame_type_en <= '0';
    end if;
end if;
end process;
o_net_frame_type_en <= net_frame_type_en;
ov_net_frame_type   <= net_frame_type   ;
-------------------------------------------------------------------------------
----- Optical Port Uplink/Downlink HeartBeat Response ------
-------------------------------------------------------------------------------
inst_z7_heartbeat_response : z7_heartbeat_response
port map (
    i_rst                   => i_power_rst          ,
    i_clk                   => clk_in_100M          ,
    i_net_frame_type_en     => net_frame_type_en    ,
    iv_net_frame_type       => net_frame_type       ,
    sfp_uplink_data_en      => i_sfp_data_en        ,
    sfp_downlink_data_en    => sfp_downlink_data_en ,
    
    heartbeat_response_en   => heartbeat_response_en,  
    heaerbeat_response_data => heaerbeat_response_data
);

-------------------------------------------------------------------------------
inst_ila_reshape_back_data : ila_reshape_back_data
PORT map(
    clk         => clk_in_100M          ,
    probe0(0)   => i_ps_net_en          ,
    probe1      => iv_ps_net_data       ,
    probe2(0)   => i_sfp_data_en        ,
    probe3      => iv_sfp_data          ,
    probe4(0)   => fifo_back_data_out_en,
    probe5      => fifo_back_dout       ,
    probe6(0)   => sfp_back_data_en     ,
    probe7      => sfp_back_data        ,
    probe8(0)   => net_payload_en       ,
    probe9      => net_payload_data     ,
    probe10     => NetFrmType           ,
    probe11     => back_byte_cnt        ,
    probe12     => NetFrmLen            ,
    probe13     => net_byte_cnt         ,
    probe14(0)  => fifo_len_wr_en       ,
    probe15     => fifo_len_data_in     
);
-------------------------------------------------------------------------------
end Behavioral;
