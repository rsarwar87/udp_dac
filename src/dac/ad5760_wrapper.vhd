--! Initlize dac and send data
--! 
--! Software control reg
--! {reg: [
--!    { "name": "",   "bits": 1, "attr": "", 'type':1 },
--!    {  "name": "AMP", "bits": 1, "attr": "RW", 'type':1 },
--!     { "name": "OPGND",   "bits": 1, "attr": "RW", "type": 4 },
--!     { "name": "TriState",   "bits": 1, "attr": "RW", "type": 4 },
--!     { "name": "BIN",   "bits": 1, "attr": "RW", "type": 4 },
--!     { "name": "SDO",   "bits": 1, "attr": "RW", "type": 4 },
--!     { "name": "",   "bits": 4, "attr": "", "type": 3 },
--!     { "name": "",   "bits": 10, "attr": "", "type": 3 },
--!     { "name": "ADDR",   "bits": 3, "attr": "010", "type": 2 },
--!     { "name": "R/W",   "bits": 1, "attr": "0", "type": 5 },
--!]}
--! Software control reg
--! {reg: [
--!    { "name": "LDAC",   "bits": 1, "attr": "W", 'type':4 },
--!    {  "name": "CLR", "bits": 1, "attr": "W", 'type':4 },
--!     { "name": "RST",   "bits": 1, "attr": "W", "type": 4 },
--!     { "name": "",   "bits": 17, "attr": "", "type": 3 },
--!     { "name": "ADDR",   "bits": 3, "attr": "100", "type": 2 },
--!     { "name": "R/W",   "bits": 1, "attr": "0", "type": 5 },
--!]}
--! DAC reg
--! {reg: [
--!    { "name": "",   "bits": 4, "attr": "XXXX", 'type':1 },
--!     { "name": "",   "bits": 16, "attr": "W", "type": 3 },
--!     { "name": "ADDR",   "bits": 3, "attr": "001", "type": 2 },
--!     { "name": "R/W",   "bits": 1, "attr": "0", "type": 5 },
--!]}

library IEEE;
use IEEE.STD_LOGIC_1164.all;
entity dac_wrapper is
  port (
    sys_clk  : in std_logic; --! 25 mhz
    sys_rstn : in std_logic; --! Active low Reset

    trigger  : in std_logic; --! Initialize sending of data
    dac_data : in std_logic_vector(15 downto 0); --!dac value to send

    dac_sclk  : out std_logic; --! SPI clock
    dac_mosi  : out std_logic; --! FPGA to device data line
    dac_syncn : out std_logic; --! Sync register data to dac
    dac_ldn   : out std_logic --! load register
  );
end dac_wrapper;

architecture Behavioral of dac_wrapper is
  type T_DAC_STATE is (
    dac_state_busy, --! init state
    dac_state_init, --! init state
    dac_state_ctrl, --! idling state
    dac_state_soft, --! load state
    dac_state_soft2, --! load state
    dac_state_rst,
    dac_state_ready --! write state
  );

  signal dac_state  : T_DAC_STATE := dac_state_init;
  signal next_state : T_DAC_STATE := dac_state_init;
  signal cnt        : integer     := 0;

  signal trig : std_logic                     := '0';
  signal busy : std_logic                     := '0';
  signal data : std_logic_vector(23 downto 0) := (others => '0');

  attribute MARK_DEBUG                          : string;
  attribute MARK_DEBUG of busy, trig, dac_state : signal is "TRUE";
  attribute MARK_DEBUG of cnt, data             : signal is "TRUE";
begin
  --!instance of the dac driver
  dac_ad5760_inst : entity work.dac_ad5760
    port map
    (
      sys_clk   => sys_clk,
      sys_rstn  => sys_rstn,
      trigger   => trig,
      dac_data  => data,
      busy      => busy,
      dac_sclk  => dac_sclk,
      dac_mosi  => dac_mosi,
      dac_syncn => dac_syncn,
      dac_ldn   => dac_ldn
    );
  --! initiliza dac chip
  proc : process (sys_clk, sys_rstn)
  begin
    if (sys_rstn = '0') then
      dac_state  <= dac_state_init;
      cnt        <= 0;
      trig       <= '0';
      next_state <= dac_state_init;
    elsif rising_edge(sys_clk) then
      next_state <= next_state;
      dac_state  <= dac_state;
      trig       <= trig;
      data       <= data;
      cnt        <= cnt;
      case dac_state is

        when dac_state_busy =>
          if busy = '1' then
            trig <= '0';
          end if;
          if busy = '0' and trig = '0' then
            dac_state <= next_state;
            trig      <= '0';
            data      <= (others => '0');
          end if;
        when dac_state_init =>
          dac_state <= dac_state_ctrl;
        when dac_state_ctrl =>
          cnt <= cnt + 1;
          if cnt = 10000 then
            cnt        <= 0;
            data       <= "0" & "010" & x"00000";
            trig       <= '1';
            dac_state  <= dac_state_busy;
            next_state <= dac_state_soft;
          end if;
        when dac_state_soft =>
          cnt <= cnt + 1;
          if cnt = 1000 then
            cnt        <= 0;
            data       <= "0" & "100" & x"00002";
            trig       <= '1';
            dac_state  <= dac_state_busy;
            next_state <= dac_state_soft2;
          end if;
        when dac_state_soft2 =>
          cnt <= cnt + 1;
          if cnt = 1000 then
            cnt        <= 0;
            data       <= "0" & "100" & x"00000";
            trig       <= '1';
            dac_state  <= dac_state_busy;
            next_state <= dac_state_rst;
          end if;
        when dac_state_rst =>
          cnt <= cnt + 1;
          if cnt = 1000 then
            cnt        <= 0;
            data       <= "0" & "001" & x"0001" & "0000";
            trig       <= '1';
            dac_state  <= dac_state_busy;
            next_state <= dac_state_ready;
          end if;
        when dac_state_ready =>
          data <= "0" & "001" & dac_data & "0000";
          trig <= trigger;
      end case;
    end if;
  end process;
end Behavioral;
