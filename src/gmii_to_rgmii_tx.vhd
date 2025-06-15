library IEEE;
use IEEE.STD_LOGIC_1164.all;
use IEEE.NUMERIC_STD.all;

library UNISIM;
use UNISIM.vcomponents.all;

entity gmii_to_rgmii_tx is
  port (
    clk125 : in std_logic; --! 125 MHz system clock

    gmii_txd   : in std_logic_vector(7 downto 0); --! GMII input interface
    gmii_tx_en : in std_logic; --! GMII input interface
    gmii_tx_er : in std_logic; --! GMII input interface

    rgmii_txd    : out std_logic_vector(3 downto 0); --! rgmii output interface
    rgmii_tx_ctl : out std_logic; --! rgmii output interface
    rgmii_tx_clk : out std_logic --! rgmii output interface
  );
end gmii_to_rgmii_tx;

architecture Behavioral of gmii_to_rgmii_tx is
  signal txd_r : std_logic_vector(3 downto 0); --! tx data for rising edge
  signal txd_f : std_logic_vector(3 downto 0); --! tx data for falling edge
  signal ctl_r : std_logic; --! ctrl rising data
  signal ctl_f : std_logic; --! ctrl falling data

begin
  --! rearrange data to be clocked out
  rearranhe_data : process (clk125)
  begin
    if rising_edge(clk125) then
      txd_r <= gmii_txd(3 downto 0);
      txd_f <= gmii_txd(7 downto 4);

      ctl_r <= gmii_tx_en;
      ctl_f <= gmii_tx_en xor gmii_tx_er;
    end if;
  end process;

  gen_oddr_txd : for i in 0 to 3 generate
    --! Clock out data
    ODDR_inst : ODDR
    generic map(
      DDR_CLK_EDGE => "SAME_EDGE", INIT => '0', SRTYPE => "SYNC"
    )
    port map
    (
      Q  => rgmii_txd(i),
      C  => clk125,
      CE => '1',
      D1 => txd_r(i),
      D2 => txd_f(i),
      R  => '0',
      S  => '0'
    );
  end generate;

  --! Output ctrl as DDR: TX_CTL => D1 = TX_EN, D2 = TX_EN XOR TX_ER
  ODDR_ctl : ODDR
  generic map(
    DDR_CLK_EDGE => "SAME_EDGE", INIT => '0', SRTYPE => "SYNC"
  )
  port map
  (
    Q  => rgmii_tx_ctl,
    C  => clk125,
    CE => '1',
    D1 => ctl_r,
    D2 => ctl_f,
    R  => '0',
    S  => '0'
  );

  --! Generate RGMII TX clock (DDR 125 MHz clock)
  ODDR_clk : ODDR
  generic map(
    DDR_CLK_EDGE => "SAME_EDGE", INIT => '0', SRTYPE => "SYNC"
  )
  port map
  (
    Q  => rgmii_tx_clk,
    C  => clk125,
    CE => '1',
    D1 => '1',
    D2 => '0',
    R  => '0',
    S  => '0'
  );

end Behavioral;