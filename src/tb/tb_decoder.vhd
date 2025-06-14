----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 06/14/2025 09:13:10 AM
-- Design Name: 
-- Module Name: tb_decoder - Behavioral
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
use IEEE.STD_LOGIC_1164.all;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
use IEEE.NUMERIC_STD.all;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity tb_decoder is
  --  Port ( );
end tb_decoder;

architecture Behavioral of tb_decoder is
  component udp_packect_decoder is
    generic (
      START_ADDRESS : integer := 110
    );
    port (
      clk       : in std_logic;
      eth_clk   : in std_logic;
      rst_n     : in std_logic;
      eth_rst_n : in std_logic;

      s_udp_rx_tdata  : in std_logic_vector(15 downto 0);
      s_udp_rx_tkeep  : in std_logic_vector(1 downto 0);
      s_udp_rx_tlast  : in std_logic;
      s_udp_rx_tvalid : in std_logic;
      s_udp_rx_tready : out std_logic;

      update : out std_logic_vector(3 downto 0);

      dac_out_0 : out std_logic_vector(15 downto 0);
      dac_out_1 : out std_logic_vector(15 downto 0);
      dac_out_2 : out std_logic_vector(15 downto 0);
      dac_out_3 : out std_logic_vector(15 downto 0);

      led : out std_logic_vector(3 downto 0);

      ADDRESS : out std_logic_vector(7 downto 0)

    );
  end component;
  signal clk       : std_logic;
  signal eth_clk   : std_logic;
  signal rst_n     : std_logic := '0';
  signal eth_rst_n : std_logic := '0';

  signal s_udp_rx_tdata  : std_logic_vector(15 downto 0) := (others => '1');
  signal s_udp_rx_tkeep  : std_logic_vector(1 downto 0)  := (others => '0');
  signal s_udp_rx_tlast  : std_logic                     := '0';
  signal s_udp_rx_tvalid : std_logic                     := '0';
  signal s_udp_rx_tready : std_logic                     := '0';

  signal update : std_logic_vector(3 downto 0);

  signal dac_out_0 : std_logic_vector(15 downto 0);
  signal dac_out_1 : std_logic_vector(15 downto 0);
  signal dac_out_2 : std_logic_vector(15 downto 0);
  signal dac_out_3 : std_logic_vector(15 downto 0);

  signal led : std_logic_vector(3 downto 0);

  signal ADDRESS : std_logic_vector(7 downto 0) := (others => '0');

  constant CLK_PERIOD_125 : time := 8 ns;
  constant CLK_PERIOD_25  : time := 40 ns;
  type memory_array is array (0 to 35) of std_logic_vector(15 downto 0);
  constant rom_data : memory_array := (
  0  => "0000000101111000", -- 0x0178
  1  => "0110001110110001", -- 0x63B1
  2  => "0000000000000101", -- 0x0005
  3  => "0000000000000000", -- 0x0000
  4  => "0000000000000000", -- 0x0000
  5  => "0000000000000000", -- 0x0000
  6  => "0000000000000000", -- 0x0000
  7  => "0000000000000000", -- 0x0000
  8  => "0111010001101110", -- 0x746E
  9  => "0111101100100000", -- 0x7B20
  10 => "0111001001100001", -- 0x7261
  11 => "0110000101110010", -- 0x6172
  12 => "0101111101111001", -- 0x5F79
  13 => "0110000101101110", -- 0x616E
  14 => "0110010101101101", -- 0x656D
  15 => "0010000001111101", -- 0x207D
  16 => "0010000000111010", -- 0x203A
  17 => "0110010101101101", -- 0x656D
  18 => "0110111101101101", -- 0x6F6D
  19 => "0111100101110010", -- 0x7972
  20 => "0110000101011111", -- 0x615F
  21 => "0111001001110010", -- 0x7272
  22 => "0111100101100001", -- 0x7961
  23 => "0011101000100000", -- 0x3A20
  24 => "0010000000111101", -- 0x203D
  25 => "0101110000101000", -- 0x5C28
  26 => "0010001001101110", -- 0x226E
  27 => "0010101100100000", -- 0x2B20
  28 => "1010110000000000", -- 0xAC00
  29 => "0100001100011111", -- 0x431F
  30 => "0111111110100100", -- 0x7FA4
  31 => "0111111110100100",
  32 => "0111111110100100",
  33 => "0111111110100100",
  34 => "0111111110100100",
  35 => "0111111110100100"
  );

  signal start_stream : std_logic := '0';

begin

  Clk125_process10 : process
  begin
    eth_clk <= '0';
    --adcin <= std_logic_vector(unsigned(adcin) + 1);
    wait for CLK_PERIOD_25/2; --for half of clock period clk stays at '0'.

    eth_clk <= '1';
    wait for CLK_PERIOD_25/2; --for next half of clock period clk stays at '1'.
  end process;
  Clk_process10 : process
  begin
    clk <= '0';
    --adcin <= std_logic_vector(unsigned(adcin) + 1);
    wait for CLK_PERIOD_125/2; --for half of clock period clk stays at '0'.

    clk <= '1';
    wait for CLK_PERIOD_125/2; --for next half of clock period clk stays at '1'.
  end process;

  stim_stream : process (eth_clk)
    variable cnt : integer := 0;
  begin
    if rising_edge(eth_clk) then
      if start_stream = '1' then
        if cnt < 32 then
          if cnt = 31 then
            s_udp_rx_tlast <= '1';
          end if;
          s_udp_rx_tdata  <= rom_data(cnt);
          s_udp_rx_tvalid <= '1';
          cnt := cnt + 1;
        else
          cnt := cnt + 1;

          s_udp_rx_tvalid <= '0';
          s_udp_rx_tlast  <= '0';
          if cnt = 100 then
            cnt := 0;
          end if;
        end if;
      end if;
    end if;
  end process;

  stim_proc : process
  begin
    wait for 2000 ns;
    rst_n     <= '1';
    eth_rst_n <= '1';

    wait for 5 ms;
    ADDRESS <= x"25";
    wait for 5 ms;
    ADDRESS <= x"2A";
    wait for 5 ms;
    ADDRESS <= x"6E";
    wait for 1 ms;
    start_stream <= '1';
    wait for 10000 ns;
    ADDRESS        <= std_logic_vector(unsigned(ADDRESS) + 1);
    wait for 10000 ns;
    ADDRESS        <= std_logic_vector(unsigned(ADDRESS) + 1);
    wait for 10000 ns;
    ADDRESS        <= std_logic_vector(unsigned(ADDRESS) + 1);
    wait for 10000 ns;
    ADDRESS        <= std_logic_vector(unsigned(ADDRESS) + 1);
    wait for 10000 ns;
    ADDRESS        <= std_logic_vector(unsigned(ADDRESS) + 1);
    wait for 10000 ms;
  end process;

  udp_packect_decoder_inst : entity work.udp_packect_decoder
    generic map(
      START_ADDRESS => 110
    )
    port map
    (
      clk             => clk,
      eth_clk         => eth_clk,
      rst_n           => rst_n,
      eth_rst_n       => eth_rst_n,
      s_udp_rx_tdata  => s_udp_rx_tdata,
      s_udp_rx_tkeep  => s_udp_rx_tkeep,
      s_udp_rx_tlast  => s_udp_rx_tlast,
      s_udp_rx_tvalid => s_udp_rx_tvalid,
      s_udp_rx_tready => s_udp_rx_tready,
      update          => update,
      dac_out_0       => dac_out_0,
      dac_out_1       => dac_out_1,
      dac_out_2       => dac_out_2,
      dac_out_3       => dac_out_3,
      led             => led,
      ADDRESS         => ADDRESS
    );
end Behavioral;
