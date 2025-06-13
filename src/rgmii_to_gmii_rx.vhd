----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 06/12/2025 04:15:49 PM
-- Design Name: 
-- Module Name: rgmii_to_gmii_rx - Behavioral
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
library IEEE;
use IEEE.STD_LOGIC_1164.all;
use IEEE.NUMERIC_STD.all;

library UNISIM;
use UNISIM.vcomponents.all;
entity rgmii_to_gmii_rx is
  port (
    rgmii_rx_clk : in std_logic;

    rgmii_rxd    : in std_logic_vector(3 downto 0);
    rgmii_rx_ctl : in std_logic;

    gmii_rxd   : out std_logic_vector(7 downto 0);
    gmii_rx_dv : out std_logic;
    gmii_rx_er : out std_logic
  );
end rgmii_to_gmii_rx;

architecture Behavioral of rgmii_to_gmii_rx is
  signal rxd_r, rxd_f      : std_logic_vector(3 downto 0);
  signal ctl_r, ctl_f, clk : std_logic;
begin
  -----------------------------------------------------------------------------------------------
  -- clock buffers
  -----------------------------------------------------------------------------------------------
  BUFG_inst : BUFIO
  port map
  (
    O => clk, -- 1-bit output: Clock output
    I => rgmii_rx_clk -- 1-bit input: Clock input
  );
  --clk <= rgmii_rx_clk;
  gen_iddr_rxd : for i in 0 to 3 generate
    IDDR_inst : IDDR
    generic map(
      DDR_CLK_EDGE => "SAME_EDGE_PIPELINED", INIT_Q1 => '0', INIT_Q2 => '0', SRTYPE => "SYNC"
    )
    port map
    (
      Q1 => rxd_r(i),
      Q2 => rxd_f(i),
      C  => clk,
      CE => '1',
      D  => rgmii_rxd(i),
      R  => '0',
      S  => '0'
    );
  end generate;

  IDDR_ctl : IDDR
  generic map(
    DDR_CLK_EDGE => "SAME_EDGE_PIPELINED", INIT_Q1 => '0', INIT_Q2 => '0', SRTYPE => "SYNC"
  )
  port map
  (
    Q1 => ctl_r,
    Q2 => ctl_f,
    C  => clk,
    CE => '1',
    D  => rgmii_rx_ctl,
    R  => '0',
    S  => '0'
  );

  -- Combine captured data
  gmii_rxd   <= rxd_f & rxd_r;
  gmii_rx_dv <= ctl_r;
  gmii_rx_er <= ctl_r xor ctl_f;

end Behavioral;