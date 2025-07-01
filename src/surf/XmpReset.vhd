library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;
use ieee.std_logic_arith.all;
entity fifo_reset_fsm is
  generic (
    RESET_CYCLES   : integer   := 16; -- Number of cycles to hold fifo_rst asserted
    RESET_POLARITY : std_logic := '1' -- true for active-high reset, false for active-low reset
  );
  port (
    clk           : in std_logic;
    rst           : in std_logic;
    fifo_rst      : out std_logic;
    wr_en, rd_en  : in std_logic;
    wr_en_out     : out std_logic;
    rd_en_out     : out std_logic;
    fifo_rst_done : in std_logic;
    fifo_ready    : out std_logic
  );
end fifo_reset_fsm;

architecture Behavioral of fifo_reset_fsm is

  type state_type is (WAIT_STABLE, ASSERT_RST, WAIT_COUNT, WAIT_CHILL, WAIT_DONE, READY);
  signal state, next_state : state_type;

  signal fifo_rst_reg : std_logic                       := '1';
  signal rst_counter  : integer range 0 to RESET_CYCLES := 0;

  -- Determine reset active value based on polarity
  constant RST_ACTIVE   : std_logic := RESET_POLARITY;
  constant RST_INACTIVE : std_logic := not RESET_POLARITY;

  attribute mark_debug                                                                                                  : string;
  attribute MARK_DEBUG of rst_counter, fifo_rst_reg, rst, wr_en, rd_en, wr_en_out, rd_en_out, fifo_ready, fifo_rst_done : signal is "TRUE";

begin

  fifo_rst   <= fifo_rst_reg;
  fifo_ready <= '1' when state = READY else
    '0';

  -- State register
  process (clk)
  begin
    if (rst = RST_ACTIVE) then
      if state = READY then
        state       <= WAIT_STABLE;
        next_state  <= WAIT_STABLE;
        rst_counter <= 0;
        wr_en_out   <= '0';
        rd_en_out   <= '0';
      end if;
    elsif rising_edge(clk) then
      state <= next_state;
      if state = WAIT_COUNT or state = WAIT_CHILL or state = WAIT_STABLE then
        rst_counter <= rst_counter + 1;
      else
        rst_counter <= 0;
      end if;
      wr_en_out    <= '0';
      rd_en_out    <= '0';
      fifo_rst_reg <= '0';
      case state is
        when WAIT_STABLE =>
          fifo_rst_reg <= '1';
          if rst_counter = RESET_CYCLES - 1 then
            next_state <= ASSERT_RST;
          end if;

        when ASSERT_RST =>
          fifo_rst_reg <= '1';
          next_state   <= WAIT_COUNT;

        when WAIT_COUNT =>
          fifo_rst_reg <= '1';
          if rst_counter = RESET_CYCLES - 1 then
            next_state <= WAIT_DONE;
          end if;

        when WAIT_DONE =>
          if fifo_rst_done = '1' then
            next_state <= WAIT_CHILL;
          end if;
        when WAIT_CHILL =>
          if rst_counter = RESET_CYCLES - 1 then
            next_state <= READY;
          end if;

        when READY =>
          wr_en_out  <= wr_en;
          rd_en_out  <= rd_en;
          next_state <= next_state;

        when others =>
          next_state <= WAIT_STABLE;
      end case;
    end if;
  end process;

end Behavioral;
