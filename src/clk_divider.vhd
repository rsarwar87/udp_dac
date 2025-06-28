library IEEE;
use IEEE.STD_LOGIC_1164.all;
use IEEE.NUMERIC_STD.all;
library UNISIM;
use UNISIM.vcomponents.all;
library xpm;
use xpm.vcomponents.all;
---------------------------------------------------------------------------------------------------

entity clock_divider is
  generic (
    BUFGG     : boolean := true;
    DIVIDE_BY : integer := 40 -- Divide input clock by this factor
  );
  port (
    clk_in  : in std_logic;
    reset   : in std_logic;
    clk_out : out std_logic
  );
end entity;

architecture rtl of clock_divider is
  signal counter : integer range 0 to DIVIDE_BY - 1 := 0;
  signal clk_reg : std_logic                        := '0';
begin
  do_buf : if BUFGG = true generate
    BUFG50_inst : BUFG
    port map
    (
      O => clk_out, -- 1-bit output: Clock output
      I => clk_reg -- 1-bit input: Clock input
    );
  end generate;

  process (clk_in)
  begin
    if rising_edge(clk_in) then
      if reset = '1' then
        counter <= 0;
        clk_reg <= '0';
      else
        if counter = (DIVIDE_BY / 2 - 1) then
          clk_reg <= not clk_reg;
          counter <= 0;
        else
          counter <= counter + 1;
        end if;
      end if;
    end if;
  end process;

  bypass : if BUFGG = false generate
    clk_out <= clk_reg;
  end generate;
end rtl;