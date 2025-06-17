----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 08.05.2025 11:00:18
-- Design Name: 
-- Module Name: dac_ad5760 - Behavioral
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

--! DAC controller to send 16 bit values to dac when trigger is issued
entity dac_ad5760 is
  port (
    sys_clk  : in std_logic; --! 25 mhz
    sys_rstn : in std_logic; --! Active low Reset

    trigger  : in std_logic; --! Initialize sending of data
    dac_data : in std_logic_vector(23 downto 0); --!dac value to send
    busy     : out std_logic;

    dac_sclk  : out std_logic; --! SPI clock
    dac_mosi  : out std_logic; --! FPGA to device data line
    dac_syncn : out std_logic; --! Sync register data to dac
    dac_ldn   : out std_logic --! load register
  );
end dac_ad5760;

architecture Behavioral of dac_ad5760 is

  constant RESET       : std_logic := '0'; --! active low reset
  constant N_BITS      : integer   := dac_data'length; --! nimbuer of bits
  constant SCLK_RISE   : integer   := 0; --! issue commands on rising edge                 
  constant SCLK_FALL   : integer   := 2; --! issue command on falling edge 
  constant SCLK_PERIOD : integer   := 4; --! clock divider

  --! spi clock generator
  signal sig_sclk_timer : integer range 0 to SCLK_PERIOD - 1 := 0;

  -- trigger detection
  signal sig_trig_last : std_logic := '0'; --! previous state of trigger input
  signal sig_has_trig  : std_logic := '0'; --! trigger used to start conversion cycle

  --! output shift register
  signal sig_dac_data_sr : std_logic_vector(N_BITS - 1 downto 0) := (others => '0');
  --! bit count
  signal sig_bit_count : integer range 0 to N_BITS := 0;

  --! output signals
  signal sig_dac_sclk  : std_logic := '0'; --! output buffers  
  signal sig_dac_mosi  : std_logic := '0'; --! output buffers
  signal sig_dac_syncn : std_logic := '0'; --! output buffers

  -- state machine
  type T_DAC_STATE is (
    dac_state_init, --! init state
    dac_state_idle, --! idling state
    dac_state_load, --! load state
    dac_state_wait, --! waiting state
    dac_state_write --! write state
  );

  signal dac_state                                                                : T_DAC_STATE := dac_state_init;
  attribute MARK_DEBUG                                                            : string;
  attribute MARK_DEBUG of sig_dac_sclk, sig_dac_syncn, sig_dac_mosi               : signal is "TRUE";
  attribute MARK_DEBUG of sig_bit_count, sig_has_trig, sig_dac_data_sr, dac_state : signal is "TRUE";

begin

  --! DAC SPI clock generator process
  cgp : process (sys_clk)
  begin
    if rising_edge(sys_clk) then
      if sys_rstn = RESET then
        sig_dac_sclk   <= '0';
        sig_sclk_timer <= 0;
      else
        if sig_sclk_timer = SCLK_PERIOD - 1 then
          sig_sclk_timer <= 0;
        else
          sig_sclk_timer <= sig_sclk_timer + 1;
          if sig_sclk_timer = SCLK_RISE then
            sig_dac_sclk <= '1';
          elsif sig_sclk_timer = SCLK_FALL then
            sig_dac_sclk <= '0';
          end if;
        end if;
      end if;
    end if;
  end process;

  --! trigger capture process (rising edge)
  tcp : process (sys_clk)
  begin
    if rising_edge(sys_clk) then
      if sys_rstn = RESET then
        sig_trig_last <= '0';
      else
        sig_trig_last <= trigger;
      end if;
    end if;
  end process;

  sig_has_trig <= (not sig_trig_last) and trigger;

  --! state machine process
  smp : process (sys_clk)
  begin
    if rising_edge(sys_clk) then
      if sys_rstn = RESET then
        dac_state       <= dac_state_init;
        sig_dac_syncn   <= '1';
        sig_dac_mosi    <= '0';
        sig_dac_data_sr <= (others => '0');
        sig_bit_count   <= 0;
        busy            <= '1';
      else
        busy <= '1';

        case dac_state is

            -- init state, clear the dacs
          when dac_state_init =>
            dac_state <= dac_state_idle;

            -- idle, wait for trigger
          when dac_state_idle =>
            busy            <= '0';
            sig_dac_syncn   <= '1';
            sig_dac_mosi    <= '0';
            sig_dac_data_sr <= (others => '0');
            sig_bit_count   <= 0;

            if sig_has_trig = '1' then
              dac_state <= dac_state_load;
            end if;

            -- load the output shift register
          when dac_state_load =>
            sig_dac_data_sr <= dac_data;

            dac_state <= dac_state_wait;

            -- wait for next rising edge of DAC SCLK
          when dac_state_wait =>
            if sig_sclk_timer = SCLK_RISE then
              dac_state <= dac_state_write;
            end if;

            -- write data out to DAC on falling edge of DAC SCLK
          when dac_state_write =>
            if sig_sclk_timer = SCLK_FALL + 1 and sig_bit_count = N_BITS then
              sig_dac_syncn <= '1';
              dac_state     <= dac_state_idle;
            end if;
            if sig_sclk_timer = SCLK_RISE then
              --if sig_bit_count = N_BITS then
              --  sig_dac_syncn <= '1';
              --  dac_state <= dac_state_idle;
              --else
              sig_dac_syncn   <= '0';
              sig_dac_data_sr <= sig_dac_data_sr(sig_dac_data_sr'left - 1 downto 0) & '1';
              sig_dac_mosi    <= sig_dac_data_sr(sig_dac_data_sr'left);
              sig_bit_count   <= sig_bit_count + 1;
              --end if;
            end if;

          when others =>
            dac_state <= dac_state_idle;
        end case;
      end if;
    end if;
  end process;

  --! align all output signals into one IOB
  rop : process (sys_clk)
  begin
    if rising_edge(sys_clk) then
      dac_sclk  <= sig_dac_sclk;
      dac_syncn <= sig_dac_syncn;
      dac_mosi  <= sig_dac_mosi;
    end if;
  end process;

  dac_ldn <= '0';

end Behavioral;