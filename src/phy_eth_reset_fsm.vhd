library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity phy_eth_reset_fsm is
  port (
    clk         : in std_logic;
    rst_n       : in std_logic;
    phy_init_n  : in std_logic;
    mmcm_locked : in std_logic;
    link_locked : in std_logic;
    phy_rst_n   : out std_logic;
    eth_reset_n : out std_logic
  );
end entity;

architecture rtl of phy_eth_reset_fsm is
  type state_type is (WAIT_MMCM_LOCK, RESET_WAIT_CLK_STABLE, ETH_INIT_WAIT, WAIT_LINK_RDY, RUN);
  signal state   : state_type            := WAIT_MMCM_LOCK;
  signal counter : unsigned(15 downto 0) := (others => '0');
begin

  process (clk, rst_n)
  begin
    if rst_n = '0' then
      state       <= WAIT_MMCM_LOCK;
      counter     <= (others => '0');
      phy_rst_n   <= '0';
      eth_reset_n <= '0';
    elsif rising_edge(clk) then
      case state is

        when WAIT_MMCM_LOCK =>
          phy_rst_n   <= '0';
          eth_reset_n <= '0';
          if mmcm_locked = '1' then
            state <= RESET_WAIT_CLK_STABLE;
          end if;
        when RESET_WAIT_CLK_STABLE =>
          -- Optional: wait 100 us after power-on if needed
          phy_rst_n   <= '0';
          eth_reset_n <= '0';
          counter     <= counter + 1;
          if counter = 12500 then -- 100 us at 200 MHz
            counter <= (others => '0');
            state   <= ETH_INIT_WAIT;
          end if;

        when ETH_INIT_WAIT =>
          phy_rst_n   <= '1';
          eth_reset_n <= '0';

          if phy_init_n = '1' then
            counter <= counter + 1;
            if counter = 125 then -- 100 ns
              counter <= (others => '0');
              state   <= WAIT_LINK_RDY;
            end if;
          end if;
        when WAIT_LINK_RDY =>
          phy_rst_n   <= '1';
          eth_reset_n <= '0';

          if link_locked = '1' then
            counter <= counter + 1;
            if counter = 125 then -- 100 ns
              counter <= (others => '0');
              state   <= RUN;
            end if;
          end if;

        when RUN =>
          phy_rst_n   <= '1';
          eth_reset_n <= '1';
          -- Normal operation, remain in RUN
          if link_locked = '0' then
            state <= WAIT_LINK_RDY;
          end if;

        when others =>
          state <= WAIT_MMCM_LOCK;

      end case;
    end if;
  end process;

end architecture;
