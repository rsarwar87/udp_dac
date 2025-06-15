----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 02/08/2022 11:36:43 AM
-- Design Name: 
-- Module Name: pulse_train - Behavioral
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
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

--! generate a long pulse when the trigger in is toggled 
entity pulse_train is
  generic (
    CYCLES   : positive  := 10; --! no of cycles to activate the pulse for
    INVERTED : std_logic := '0' --! inverted pulse
  );
  port (
    clk         : in std_logic; --! clock
    en          : in std_logic; --! chip enable
    trigger_in  : in std_logic; --! trigger in
    trigger_out : out std_logic --! pulse out
  );
end pulse_train;

architecture Behavioral of pulse_train is
  signal trigger_buffer : std_logic := '0';

  type state is (IDLE, ACTIVE);
  signal statem  : state    := IDLE;
  signal counter : positive := 1;
  signal boo     : boolean  := false;

begin
  process (clk)
  begin
    if rising_edge(clk) then
      trigger_buffer <= trigger_in;
      trigger_out    <= INVERTED;
      boo            <= counter = CYCLES - 1;
      if en = '1' then
        case statem is
          when IDLE =>
            counter <= 1;
            if trigger_buffer = '0' and trigger_in = '1' then
              statem <= ACTIVE;
            end if;
          when others =>
            counter     <= counter + 1;
            trigger_out <= not INVERTED;
            if boo = true then
              statem <= IDLE;
            end if;
        end case;
      end if;
    end if;
  end process;
end Behavioral;

library IEEE;
use IEEE.STD_LOGIC_1164.all;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity pulse_trains is
  generic (
    TOTAL    : positive  := 10;
    CYCLES   : positive  := 10;
    INVERTED : std_logic := '0');
  port (
    clk         : in std_logic;
    en          : in std_logic_vector(TOTAL - 1 downto 0);
    trigger_in  : in std_logic_vector(TOTAL - 1 downto 0);
    trigger_out : out std_logic_vector(TOTAL - 1 downto 0));
end pulse_trains;

architecture Behavioral of pulse_trains is

  component pulse_train is
    generic (
      CYCLES   : positive  := 10;
      INVERTED : std_logic := '0');
    port (
      clk         : in std_logic;
      en          : in std_logic;
      trigger_in  : in std_logic;
      trigger_out : out std_logic);
  end component;
begin
  trigs : for i in 0 to TOTAL - 1 generate
    trig : pulse_train
    generic map(CYCLES => CYCLES, INVERTED => INVERTED)
    port map
    (
      clk         => clk,
      en          => en(i),
      trigger_in  => trigger_in(i),
      trigger_out => trigger_out(i)
    );
  end generate;
end Behavioral;
