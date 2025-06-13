----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 06/12/2025 11:00:20 PM
-- Design Name: 
-- Module Name: tb_dac - Behavioral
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
use ieee.numeric_std.all;
use IEEE.STD_LOGIC_UNSIGNED.all;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;
library UNISIM;
use UNISIM.vcomponents.all;
library xpm;
use xpm.vcomponents.all;

entity tb_dac is
  --  Port ( );
end tb_dac;

architecture Behavioral of tb_dac is

  signal FMC_DAC_SDO   : std_logic_vector(3 downto 0);
  signal FMC_DAC_SDI   : std_logic_vector(3 downto 0);
  signal FMC_DAC_SCK   : std_logic_vector(3 downto 0);
  signal FMC_DAC_SYNCn : std_logic_vector(3 downto 0);
  signal FMC_DAC_LDn   : std_logic_vector(3 downto 0);
  signal ADDRESS       : std_logic_vector(7 downto 0) := "00000000";


  type t_vector is array (0 to 3) of std_logic_vector(15 downto 0); -- vector 4 element
  signal dac_data, dac_data_prev, dac_data_sync      : t_vector := (others => (others => '0'));
  signal send_dac : STD_LOGIC_VECTOR(3 downto 0) := "0000";
  signal clk, rst_n: std_logic := '0';
  signal counter, counter_prev : STD_LOGIC_VECTOR(31 downto 0):= (others => '0');
  CONSTANT CLK_PERIOD : TIME := 500 ns;
begin

    Clk_process10 : PROCESS
    BEGIN
        clk <= '0';
        --adcin <= std_logic_vector(unsigned(adcin) + 1);
        WAIT FOR CLK_PERIOD/2; --for half of clock period clk stays at '0'.

        clk <= '1';
        WAIT FOR CLK_PERIOD/2; --for next half of clock period clk stays at '1'.
    END PROCESS;

    stim_proc : PROCESS
    BEGIN
        WAIT FOR 2000 ns;
        rst_n <= '1';

        WAIT FOR 10000 ms;
    END PROCESS;

  process (clk, rst_n)
  begin
    if rst_n = '0' then
      counter      <= (others => '0');
      counter_prev <= (others => '0');
      send_dac     <= (others => '0');

      dac_data      <= (others => (others => '0'));
      dac_data_prev <= (others => (others => '0'));
    elsif rising_edge(clk) then
      counter_prev  <= counter;
      counter       <= counter + '1';
      send_dac      <= (others => '0');
      dac_data_prev <= dac_data;
      if address = "00000000" then
        if counter(10) = '1' and counter_prev(10) = '0' then
          lp2 : for i in 0 to 3 loop
            dac_data(i) <= counter(25 downto 10);
          end loop; -- <name>
        end if;
      else
        dac_data <= dac_data_sync;
      end if;

      lp : for i in 0 to 3 loop
        if dac_data(i) /= dac_data_prev(i) then
          send_dac(i) <= '1';
        end if;
      end loop; -- <name>
    end if;

  end process;
  dac_loop : for i in 0 to 3 generate
  dac_inist : entity work.dac_ad5760
    port map
    (
      sys_clk  => clk,
      sys_rstn => rst_n,

      trigger  => send_dac(i),
      dac_data => dac_data(i),

      dac_sclk  => FMC_DAC_SCK(i),
      dac_mosi  => FMC_DAC_SDI(i),
      dac_syncn => FMC_DAC_SYNCn(i),
      dac_ldn   => FMC_DAC_LDn(i)
    );
    end generate;

end Behavioral;
