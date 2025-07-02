

library ieee;
use ieee.std_logic_1164.all;
use IEEE.STD_LOGIC_UNSIGNED.all;

library xpm;
use xpm.vcomponents.all;
--! Toggle Ackmnowledgement
--! {reg: [
--!     { "name": "header",   "bits": 2, "attr": "0xAAAA", 'type':1 },
--!     { "name": "seq number", "bits": 8, "attr": "", 'type':2 },
--!     { "name": "padding",   "bits": 6, "attr": "", "type": 4 },
--!     { "name": "header",   "bits": 1, "attr": "0xAA", 'type':3 },
--!     { "name": "addr",   "bits": 1, "attr": "", "type": 2 },
--!     { "name": "dac0",   "bits": 2, "attr": "", "type": 2 },
--!     { "name": "dac1",   "bits": 2, "attr": "", "type": 2 },
--!     { "name": "dac2",   "bits": 2, "attr": "", "type": 2 },
--!     { "name": "dac3",   "bits": 2, "attr": "", "type": 2 },
--!]}
--! Heartbeat
--! {reg: [
--!     { "name": "header",   "bits": 2, "attr": "0xACBB", 'type':1 },
--!     { "name": "seq number", "bits": 8, "attr": "", 'type':2 },
--!     { "name": "padding",   "bits": 6, "attr": "", "type": 4 },
--!     { "name": "header",   "bits": 1, "attr": "0xAC", 'type':3 },
--!     { "name": "addr",   "bits": 1, "attr": "", "type": 2 },
--!     { "name": "dac0",   "bits": 2, "attr": "", "type": 2 },
--!     { "name": "dac1",   "bits": 2, "attr": "", "type": 2 },
--!     { "name": "dac2",   "bits": 2, "attr": "", "type": 2 },
--!     { "name": "dac3",   "bits": 2, "attr": "", "type": 2 },
--!]}

entity ack_module is
  generic (
    HEARTBEAT_RATE : integer := 125000000
  );
  port (
    clk       : in std_logic;
    clk25     : in std_logic;
    reset25_n : in std_logic;
    reset_n   : in std_logic;

    dac0   : in std_logic_vector(15 downto 0);
    dac1   : in std_logic_vector(15 downto 0);
    dac2   : in std_logic_vector(15 downto 0);
    dac3   : in std_logic_vector(15 downto 0);
    addr   : in STD_LOGIC_VECTOR(7 downto 0);
    update : in std_logic;

    s_client_tx_tdata  : out std_logic_vector(79 downto 0) := (others => '0');
    s_client_tx_tuser  : out std_logic_vector(1 downto 0)  := (others => '0');
    s_client_tx_tkeep  : out std_logic_vector(9 downto 0)  := (others => '1');
    s_client_tx_tlast  : out std_logic                     := '0';
    s_client_tx_tvalid : out std_logic                     := '0';
    s_client_tx_tready : in std_logic                      := '0'

  );
end entity ack_module;

architecture rtl of ack_module is

  signal update_sync      : std_logic                     := '0';
  signal update_prev      : std_logic                     := '0';
  signal sequence_counter : std_logic_vector(63 downto 0) := (others => '0');
  signal counter          : integer                       := 0;

  signal sof_tdata : std_logic_vector(79 downto 0) := (others => '0');
  signal eof_tdata : std_logic_vector(79 downto 0) := (others => '0');

  type T_UPDATE_STATE is (
    update_state_idle, --! init state
    update_state_sof, --! write state
    update_state_eof --! write state
  );

  type t_vector is array (0 to 3) of std_logic_vector(15 downto 0); --! vector 4 element
  signal dac_data_sync     : t_vector       := (others => (others => '0')); --! dac data recieved, synced to clk
  signal dac_data_buffer   : t_vector       := (others => (others => '0')); --! dac data recieved
  signal state, next_state : T_UPDATE_STATE := update_state_idle;

  function swap_endianness(
    data_in : std_logic_vector
  ) return std_logic_vector is
    constant BYTE_WIDTH : integer := 8;
    constant DATA_WIDTH : integer := data_in'length;
    constant NUM_BYTES  : integer := DATA_WIDTH / BYTE_WIDTH;
    variable swapped    : std_logic_vector(DATA_WIDTH - 1 downto 0);
  begin
    for i in 0 to NUM_BYTES - 1 loop
      swapped((i + 1) * BYTE_WIDTH - 1 downto i * BYTE_WIDTH) :=
      data_in((NUM_BYTES - i) * BYTE_WIDTH - 1 downto (NUM_BYTES - i - 1) * BYTE_WIDTH);
    end loop;
    return swapped;
  end function;
begin

  process (clk, reset_n)
  begin
    if reset_n = '0' then
      update_prev      <= '0';
      sequence_counter <= (others => '0');
      sof_tdata        <= (others => '0');
      eof_tdata        <= (others => '0');
      next_state       <= update_state_idle;
    elsif rising_edge(clk) then
      update_prev      <= update_sync;
      sof_tdata        <= sof_tdata;
      sof_tdata        <= sof_tdata;
      sequence_counter <= sequence_counter;
      if state = update_state_idle then
        next_state <= update_state_idle;
      else
        next_state <= next_state;
      end if;
      if update_sync = '1' and update_prev = '0' and state = update_state_idle then
        next_state       <= update_state_sof;
        sequence_counter <= sequence_counter + '1';
        sof_tdata        <= x"AAAA" & sequence_counter;
        eof_tdata        <= x"AA" & addr & dac_data_sync(0) & dac_data_sync(1) & dac_data_sync(2) & dac_data_sync(3);
      elsif counter = HEARTBEAT_RATE then
        next_state <= update_state_sof;
        sof_tdata  <= x"ACBB" & sequence_counter;
        eof_tdata  <= x"AC" & addr & dac_data_sync(0) & dac_data_sync(1) & dac_data_sync(2) & dac_data_sync(3);
      end if;

    end if;
  end process;

  process (clk, reset_n)
  begin
    if reset_n = '0' then
      counter            <= 0;
      s_client_tx_tdata  <= (others => '0');
      s_client_tx_tuser  <= (others => '0');
      s_client_tx_tkeep  <= (others => '1');
      s_client_tx_tlast  <= '0';
      s_client_tx_tvalid <= '0';
    elsif rising_edge(clk) then
      state              <= state;
      s_client_tx_tdata  <= (others => '0');
      s_client_tx_tuser  <= (others => '0');
      s_client_tx_tkeep  <= (others => '1');
      s_client_tx_tlast  <= '0';
      s_client_tx_tvalid <= '0';
      case state is
        when update_state_idle =>
          state   <= next_state;
          counter <= counter + 1;

        when update_state_sof =>
          if s_client_tx_tready = '1' then
            state <= update_state_eof;
          end if;
          counter              <= 0;
          s_client_tx_tdata    <= swap_endianness(sof_tdata);
          s_client_tx_tuser(1) <= '1';
          s_client_tx_tvalid   <= '1';
        when update_state_eof =>
          if s_client_tx_tready = '1' then
            state <= update_state_idle;
          end if;
          counter            <= 0;
          s_client_tx_tdata  <= swap_endianness(eof_tdata);
          s_client_tx_tlast  <= '1';
          s_client_tx_tvalid <= '1';

        when others =>
          counter <= 0;
          state   <= update_state_idle;
      end case;
    end if;
  end process;

  xpm_cdc_pulse_inst : xpm_cdc_pulse
  generic map(
    DEST_SYNC_FF   => 4, -- DECIMAL; range: 2-10
    INIT_SYNC_FF   => 0, -- DECIMAL; 0=disable simulation init values, 1=enable simulation init values
    REG_OUTPUT     => 0, -- DECIMAL; 0=disable registered output, 1=enable registered output
    RST_USED       => 0, -- DECIMAL; 0=no reset, 1=implement reset
    SIM_ASSERT_CHK => 0 -- DECIMAL; 0=disable simulation messages, 1=enable simulation messages
  )
  port map
  (
    dest_pulse => update_sync, -- 1-bit output: Outputs a pulse the size of one dest_clk period when a pulse
    -- transfer is correctly initiated on src_pulse input. This output is
    -- combinatorial unless REG_OUTPUT is set to 1.

    dest_clk  => clk, -- 1-bit input: Destination clock.
    src_clk   => clk25, -- 1-bit input: Source clock.
    src_pulse => update, -- 1-bit input: Rising edge of this signal initiates a pulse transfer to the
    -- destination clock domain. The minimum gap between each pulse transfer must
    -- be at the minimum 2*(larger(src_clk period, dest_clk period)). This is
    -- measured between the falling edge of a src_pulse to the rising edge of the
    -- next src_pulse. This minimum gap will guarantee that each rising edge of
    -- src_pulse will generate a pulse the size of one dest_clk period in the
    -- destination clock domain. When RST_USED = 1, pulse transfers will not be
    -- guaranteed while src_rst and/or dest_rst are asserted.
    dest_rst => not reset_n, -- 1-bit input: Destination clock.
    src_rst  => not reset25_n -- 1-bit input: optional; required when RST_USED = 1
  );
  dac_data_buffer(0) <= dac0;
  dac_data_buffer(1) <= dac1;
  dac_data_buffer(2) <= dac2;
  dac_data_buffer(3) <= dac3;
  dac_loop : for i in 0 to 3 generate
    xpm_cdc_gray_inst : xpm_cdc_gray
    generic map(
      DEST_SYNC_FF          => 4, -- DECIMAL; range: 2-10
      INIT_SYNC_FF          => 0, -- DECIMAL; 0=disable simulation init values, 1=enable simulation init values
      REG_OUTPUT            => 0, -- DECIMAL; 0=disable registered output, 1=enable registered output
      SIM_ASSERT_CHK        => 0, -- DECIMAL; 0=disable simulation messages, 1=enable simulation messages
      SIM_LOSSLESS_GRAY_CHK => 0, -- DECIMAL; 0=disable lossless check, 1=enable lossless check
      WIDTH                 => 16 -- DECIMAL; range: 2-32
    )
    port map
    (
      dest_out_bin => dac_data_sync(i), -- WIDTH-bit output: Binary input bus (src_in_bin) synchronized to
      -- destination clock domain. This output is combinatorial unless REG_OUTPUT
      -- is set to 1.

      dest_clk   => clk, -- 1-bit input: Destination clock.
      src_clk    => clk25, -- 1-bit input: Source clock.
      src_in_bin => dac_data_buffer(i) -- WIDTH-bit input: Binary input bus that will be synchronized to the
      -- destination clock domain.

    );
  end generate;

end architecture;