

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
entity mdio_wrapper is
  port (
    clk         : in std_logic; -- System Clock  
    reset_n     : in std_logic; -- System Reset  
    MDIO_Clk    : in std_logic; -- 2.5Mhz clock
    MDIO_PHY_AD : in std_logic_vector(4 downto 0) := "00011";
    -- The physical layer address
    PHY_MDIO_I : in std_logic; -- MDIO Tri-state input from PHY 
    PHY_MDIO_O : out std_logic; -- MDIO Tri-state output to PHY
    PHY_MDIO_T : out std_logic; -- MDIO Tri-state control
    PHY_MDC    : out std_logic -- 2.5Mhz communication clock
  );
end mdio_wrapper;
architecture rtl of mdio_wrapper is

  signal mdio_read    : std_logic                    := '0';
  signal mdio_trigger : std_logic                    := '0';
  signal mdio_done    : std_logic                    := '0';
  signal mdio_addr    : std_logic_vector(3 downto 0) := (others => '0');
  signal addr         : std_logic_vector(4 downto 0) := (others => '0');
  -- The individual register addres
  signal mdio_wr_data : std_logic_vector(15 downto 0);
  -- The data to be written on MDIO
  signal mdio_rd_data        : std_logic_vector(15 downto 0);
  signal mdio_rd_data_buffer : std_logic_vector(15 downto 0);
  -- The data read from MDIO

  type T_MDIO_STATE is (
    mdio_state_winit, --! init state
    mdio_state_wmdd, --! init state
    mdio_state_wadr, --! init state
    mdio_state_wmdd2, --! init state
    mdio_state_wdctrl, --! init state
    mdio_state_wdtx, --! init state
    mdio_state_wdrx, --! init state
    mdio_state_wdclk, --! init state
    mdio_state_busy, --! init state
    mdio_state_init, --! init state
    mdio_state_basic_ctrl, --! idling state
    mdio_state_basic_sts, --! load state
    mdio_state_phy1, --! load state
    mdio_state_phy2, --! load state
    mdio_state_an1, --! load state
    mdio_state_an2, --! load state
    mdio_state_an3, --! load state
    mdio_state_an4, --! load state
    mdio_state_an5, --! load state
    mdio_state_bt_ctrl, --! load state
    mdio_state_bt_sts, --! load state
    mdio_state_ex_status, --! load state
    mdio_state_mdd_ctrl, --! load state
    mdio_state_mdd_status, --! load state
    mdio_state_pcs, --! write state
    mdio_state_rxer, --! write state
    mdio_state_int, --! write state
    mdio_state_phy, --! write state
    mdio_state_mdi, --! write state
    mdio_state_cskew, --! write state
    mdio_state_tskew, --! write state
    mdio_state_rskew, --! write state
    mdio_state_cctrl, --! write state
    mdio_state_ssts, --! write state
    mdio_state_strapo, --! write state
    mdio_state_straps, --! write state
    mdio_state_crlskew, --! write state
    mdio_state_setr, --! write state
    mdio_state_selr, --! write state
    mdio_state_datar --! write state
  );
  signal mdio_state : T_MDIO_STATE := mdio_state_winit;
  signal prev_state : T_MDIO_STATE := mdio_state_winit;
  signal next_state : T_MDIO_STATE := mdio_state_winit;
  signal cnt        : integer      := 0;

  signal mdio_reg_ctrl  : std_logic_vector(15 downto 0) := (others => '0');
  signal mdio_reg_sts   : std_logic_vector(15 downto 0) := (others => '0');
  signal mdio_reg_phy1  : std_logic_vector(15 downto 0) := (others => '0');
  signal mdio_reg_phy2  : std_logic_vector(15 downto 0) := (others => '0');
  signal mdio_reg_an1   : std_logic_vector(15 downto 0) := (others => '0');
  signal mdio_reg_an2   : std_logic_vector(15 downto 0) := (others => '0');
  signal mdio_reg_an3   : std_logic_vector(15 downto 0) := (others => '0');
  signal mdio_reg_an4   : std_logic_vector(15 downto 0) := (others => '0');
  signal mdio_reg_an5   : std_logic_vector(15 downto 0) := (others => '0');
  signal mdio_reg_bsts  : std_logic_vector(15 downto 0) := (others => '0');
  signal mdio_reg_bctrl : std_logic_vector(15 downto 0) := (others => '0');
  signal mdio_reg_ex    : std_logic_vector(15 downto 0) := (others => '0');
  signal mdio_reg_pcs   : std_logic_vector(15 downto 0) := (others => '0');
  signal mdio_reg_rxer  : std_logic_vector(15 downto 0) := (others => '0');
  signal mdio_reg_int   : std_logic_vector(15 downto 0) := (others => '0');
  signal mdio_reg_phy   : std_logic_vector(15 downto 0) := (others => '0');
  signal mdio_reg_mdi   : std_logic_vector(15 downto 0) := (others => '0');

  signal mdio_reg_cskew   : std_logic_vector(15 downto 0) := (others => '0');
  signal mdio_reg_tskew   : std_logic_vector(15 downto 0) := (others => '0');
  signal mdio_reg_rskew   : std_logic_vector(15 downto 0) := (others => '0');
  signal mdio_reg_crlskew : std_logic_vector(15 downto 0) := (others => '0');
  signal mdio_reg_strapo  : std_logic_vector(15 downto 0) := (others => '0');
  signal mdio_reg_straps  : std_logic_vector(15 downto 0) := (others => '0');
  signal mdio_reg_cctrl   : std_logic_vector(15 downto 0) := (others => '0');
  signal mdio_reg_ssts    : std_logic_vector(15 downto 0) := (others => '0');

  attribute MARK_DEBUG                                                       : string;
  attribute MARK_DEBUG of mdio_reg_ctrl, mdio_reg_sts, mdio_reg_phy1         : signal is "TRUE";
  attribute MARK_DEBUG of mdio_reg_phy2, mdio_reg_an1, mdio_reg_an2          : signal is "TRUE";
  attribute MARK_DEBUG of mdio_reg_an3, mdio_reg_an4, mdio_reg_an5           : signal is "TRUE";
  attribute MARK_DEBUG of mdio_reg_bsts, mdio_reg_bctrl, mdio_reg_ex         : signal is "TRUE";
  attribute MARK_DEBUG of mdio_reg_pcs, mdio_reg_rxer, mdio_reg_int          : signal is "TRUE";
  attribute MARK_DEBUG of mdio_reg_phy, mdio_reg_mdi                         : signal is "TRUE";
  attribute MARK_DEBUG of mdio_reg_cskew, mdio_reg_tskew, mdio_reg_rskew     : signal is "TRUE";
  attribute MARK_DEBUG of mdio_reg_crlskew, mdio_reg_strapo, mdio_reg_straps : signal is "TRUE";
  attribute MARK_DEBUG of mdio_reg_cctrl, mdio_reg_ssts                      : signal is "TRUE";
  attribute MARK_DEBUG of mdio_state                                         : signal is "TRUE";
  attribute DONT_TOUCH                                                       : string;
  attribute DONT_TOUCH of mdio_reg_ctrl, mdio_reg_sts, mdio_reg_phy1         : signal is "TRUE";
  attribute DONT_TOUCH of mdio_reg_phy2, mdio_reg_an1, mdio_reg_an2          : signal is "TRUE";
  attribute DONT_TOUCH of mdio_reg_an3, mdio_reg_an4, mdio_reg_an5           : signal is "TRUE";
  attribute DONT_TOUCH of mdio_reg_bsts, mdio_reg_bctrl, mdio_reg_ex         : signal is "TRUE";
  attribute DONT_TOUCH of mdio_reg_pcs, mdio_reg_rxer, mdio_reg_int          : signal is "TRUE";
  attribute DONT_TOUCH of mdio_reg_phy, mdio_reg_mdi                         : signal is "TRUE";
  attribute DONT_TOUCH of mdio_reg_cskew, mdio_reg_tskew, mdio_reg_rskew     : signal is "TRUE";
  attribute DONT_TOUCH of mdio_reg_crlskew, mdio_reg_strapo, mdio_reg_straps : signal is "TRUE";
  attribute DONT_TOUCH of mdio_reg_cctrl, mdio_reg_ssts                      : signal is "TRUE";
  attribute DONT_TOUCH of mdio_state                                         : signal is "TRUE";
begin

  proc : process (clk, reset_n)
  begin
    if (reset_n = '0') then
      mdio_state          <= mdio_state_winit;
      cnt                 <= 0;
      mdio_trigger        <= '0';
      prev_state          <= mdio_state_winit;
      next_state          <= mdio_state_winit;
      mdio_wr_data        <= (others => '0');
      mdio_rd_data_buffer <= (others => '0');
      mdio_addr           <= (others => '0');
      mdio_read           <= '0';
      addr(4)             <= '0';
    elsif rising_edge(clk) then
      addr(4)             <= addr(4);
      next_state          <= next_state;
      mdio_state          <= mdio_state;
      mdio_trigger        <= mdio_trigger;
      mdio_wr_data        <= mdio_wr_data;
      mdio_rd_data_buffer <= mdio_rd_data_buffer;
      cnt                 <= cnt;
      mdio_wr_data        <= mdio_wr_data;
      mdio_addr           <= mdio_addr;
      mdio_read           <= mdio_read;
      prev_state          <= mdio_state;
      case mdio_state is
        when mdio_state_busy =>
          if mdio_done = '1' then
            cnt                 <= 0;
            mdio_state          <= next_state;
            mdio_trigger        <= '0';
            mdio_rd_data_buffer <= mdio_rd_data;
            mdio_wr_data        <= (others => '0');
            mdio_addr           <= (others => '0');
            mdio_read           <= '0';
          end if;
        when mdio_state_init =>
          cnt <= cnt + 1;
          if cnt = 10000 then
            cnt        <= 0;
            mdio_state <= mdio_state_basic_ctrl;
          end if;
        when mdio_state_basic_ctrl =>
          if prev_state = mdio_state_busy then
            mdio_reg_ctrl <= mdio_rd_data;
            mdio_state    <= mdio_state_basic_sts;
          else
            cnt <= cnt + 1;
          end if;
          if cnt = 1000 then
            cnt          <= 999999;
            addr(4)      <= '0';
            mdio_addr    <= x"0";
            mdio_wr_data <= (others => '0');
            mdio_trigger <= '1';
            mdio_read    <= '1';
            mdio_state   <= mdio_state_busy;
            next_state   <= mdio_state_basic_ctrl;
          end if;
        when mdio_state_basic_sts =>
          if prev_state = mdio_state_busy then
            cnt          <= 0;
            mdio_reg_sts <= mdio_rd_data;
            mdio_state   <= mdio_state_phy1;
          else
            cnt <= cnt + 1;
          end if;
          if cnt = 1000 then
            cnt          <= 999999;
            addr(4)      <= '0';
            mdio_addr    <= x"1";
            mdio_wr_data <= (others => '0');
            mdio_trigger <= '1';
            mdio_read    <= '1';
            mdio_state   <= mdio_state_busy;
            next_state   <= mdio_state_basic_sts;
          end if;
        when mdio_state_phy1 =>
          if prev_state = mdio_state_busy then
            cnt           <= 0;
            mdio_reg_phy1 <= mdio_rd_data;
            mdio_state    <= mdio_state_phy2;
          else
            cnt <= cnt + 1;
          end if;
          if cnt = 1000 then
            cnt          <= 999999;
            addr(4)      <= '0';
            mdio_addr    <= x"2";
            mdio_wr_data <= (others => '0');
            mdio_trigger <= '1';
            mdio_read    <= '1';
            mdio_state   <= mdio_state_busy;
            next_state   <= mdio_state_phy1;
          end if;
        when mdio_state_phy2 =>
          if prev_state = mdio_state_busy then
            cnt           <= 0;
            mdio_reg_phy2 <= mdio_rd_data;
            mdio_state    <= mdio_state_an1;
          else
            cnt <= cnt + 1;
          end if;
          if cnt = 1000 then
            cnt          <= 999999;
            addr(4)      <= '0';
            mdio_addr    <= x"3";
            mdio_wr_data <= (others => '0');
            mdio_trigger <= '1';
            mdio_read    <= '1';
            mdio_state   <= mdio_state_busy;
            next_state   <= mdio_state_phy2;
          end if;
        when mdio_state_an1 =>
          if prev_state = mdio_state_busy then
            cnt          <= 0;
            mdio_reg_an1 <= mdio_rd_data;
            mdio_state   <= mdio_state_an2;
          else
            cnt <= cnt + 1;
          end if;
          if cnt = 1000 then
            cnt          <= 999999;
            addr(4)      <= '0';
            mdio_addr    <= x"4";
            mdio_wr_data <= (others => '0');
            mdio_trigger <= '1';
            mdio_read    <= '1';
            mdio_state   <= mdio_state_busy;
            next_state   <= mdio_state_an1;
          end if;
        when mdio_state_an2 =>
          if prev_state = mdio_state_busy then
            cnt          <= 0;
            mdio_reg_an2 <= mdio_rd_data;
            mdio_state   <= mdio_state_an3;
          else
            cnt <= cnt + 1;
          end if;
          if cnt = 1000 then
            cnt          <= 999999;
            addr(4)      <= '0';
            mdio_addr    <= x"5";
            mdio_wr_data <= (others => '0');
            mdio_trigger <= '1';
            mdio_read    <= '1';
            mdio_state   <= mdio_state_busy;
            next_state   <= mdio_state_an2;
          end if;
        when mdio_state_an3 =>
          if prev_state = mdio_state_busy then
            cnt          <= 0;
            mdio_reg_an3 <= mdio_rd_data;
            mdio_state   <= mdio_state_an4;
          else
            cnt <= cnt + 1;
          end if;
          if cnt = 1000 then
            cnt          <= 999999;
            mdio_addr    <= x"6";
            addr(4)      <= '0';
            mdio_wr_data <= (others => '0');
            mdio_trigger <= '1';
            mdio_read    <= '1';
            mdio_state   <= mdio_state_busy;
            next_state   <= mdio_state_an3;
          end if;
        when mdio_state_an4 =>
          if prev_state = mdio_state_busy then
            cnt          <= 0;
            mdio_reg_an4 <= mdio_rd_data;
            mdio_state   <= mdio_state_an5;
          else
            cnt <= cnt + 1;
          end if;
          if cnt = 1000 then
            cnt          <= 999999;
            mdio_addr    <= x"7";
            mdio_wr_data <= (others => '0');
            mdio_trigger <= '1';
            mdio_read    <= '1';
            mdio_state   <= mdio_state_busy;
            next_state   <= mdio_state_an4;
          end if;
        when mdio_state_an5 =>
          if prev_state = mdio_state_busy then
            cnt          <= 0;
            mdio_reg_an5 <= mdio_rd_data;
            mdio_state   <= mdio_state_bt_ctrl;
          else
            cnt <= cnt + 1;
          end if;
          if cnt = 1000 then
            cnt          <= 999999;
            addr(4)      <= '0';
            mdio_addr    <= x"8";
            mdio_wr_data <= (others => '0');
            mdio_trigger <= '1';
            mdio_read    <= '1';
            mdio_state   <= mdio_state_busy;
            next_state   <= mdio_state_an5;
          end if;
        when mdio_state_bt_ctrl =>
          if prev_state = mdio_state_busy then
            cnt            <= 0;
            mdio_reg_bctrl <= mdio_rd_data;
            mdio_state     <= mdio_state_bt_sts;
          else
            cnt <= cnt + 1;
          end if;
          if cnt = 1000 then
            cnt          <= 999999;
            addr(4)      <= '0';
            mdio_addr    <= x"9";
            mdio_wr_data <= (others => '0');
            mdio_trigger <= '1';
            mdio_read    <= '1';
            mdio_state   <= mdio_state_busy;
            next_state   <= mdio_state_bt_ctrl;
          end if;
        when mdio_state_bt_sts =>
          if prev_state = mdio_state_busy then
            cnt           <= 0;
            mdio_reg_bsts <= mdio_rd_data;
            mdio_state    <= mdio_state_ex_status;
          else
            cnt <= cnt + 1;
          end if;
          if cnt = 1000 then
            cnt          <= 999999;
            addr(4)      <= '0';
            mdio_addr    <= x"A";
            mdio_wr_data <= (others => '0');
            mdio_trigger <= '1';
            mdio_read    <= '1';
            mdio_state   <= mdio_state_busy;
            next_state   <= mdio_state_bt_sts;
          end if;
        when mdio_state_ex_status =>
          if prev_state = mdio_state_busy then
            cnt         <= 0;
            mdio_reg_ex <= mdio_rd_data;
            mdio_state  <= mdio_state_pcs;
          else
            cnt <= cnt + 1;
          end if;
          if cnt = 1000 then
            cnt          <= 999999;
            addr(4)      <= '0';
            mdio_addr    <= x"F";
            mdio_wr_data <= (others => '0');
            mdio_trigger <= '1';
            mdio_read    <= '1';
            mdio_state   <= mdio_state_busy;
            next_state   <= mdio_state_ex_status;
          end if;
        when mdio_state_pcs =>
          if prev_state = mdio_state_busy then
            cnt          <= 0;
            mdio_reg_pcs <= mdio_rd_data;
            mdio_state   <= mdio_state_rxer;
          else
            cnt <= cnt + 1;
          end if;
          if cnt = 1000 then
            cnt          <= 999999;
            addr(4)      <= '1';
            mdio_addr    <= x"3";
            mdio_wr_data <= (others => '0');
            mdio_trigger <= '1';
            mdio_read    <= '1';
            mdio_state   <= mdio_state_busy;
            next_state   <= mdio_state_pcs;
          end if;
        when mdio_state_rxer =>
          if prev_state = mdio_state_busy then
            cnt           <= 0;
            mdio_reg_rxer <= mdio_rd_data;
            mdio_state    <= mdio_state_int;
          else
            cnt <= cnt + 1;
          end if;
          if cnt = 1000 then
            cnt          <= 999999;
            addr(4)      <= '1';
            mdio_addr    <= x"5";
            mdio_wr_data <= (others => '0');
            mdio_trigger <= '1';
            mdio_read    <= '1';
            mdio_state   <= mdio_state_busy;
            next_state   <= mdio_state_rxer;
          end if;
        when mdio_state_int =>
          if prev_state = mdio_state_busy then
            cnt          <= 0;
            mdio_reg_int <= mdio_rd_data;
            mdio_state   <= mdio_state_phy;
          else
            cnt <= cnt + 1;
          end if;
          if cnt = 1000 then
            cnt          <= 999999;
            addr(4)      <= '1';
            mdio_addr    <= x"B";
            mdio_wr_data <= (others => '0');
            mdio_trigger <= '1';
            mdio_read    <= '1';
            mdio_state   <= mdio_state_busy;
            next_state   <= mdio_state_int;
          end if;
        when mdio_state_phy =>
          if prev_state = mdio_state_busy then
            cnt          <= 0;
            mdio_reg_phy <= mdio_rd_data;
            mdio_state   <= mdio_state_mdi;
          else
            cnt <= cnt + 1;
          end if;
          if cnt = 1000 then
            cnt          <= 999999;
            addr(4)      <= '1';
            mdio_addr    <= x"F";
            mdio_wr_data <= (others => '0');
            mdio_trigger <= '1';
            mdio_read    <= '1';
            mdio_state   <= mdio_state_busy;
            next_state   <= mdio_state_phy;
          end if;
        when mdio_state_mdi =>
          if prev_state = mdio_state_busy then
            cnt          <= 0;
            mdio_reg_mdi <= mdio_rd_data;
            mdio_state   <= mdio_state_setr;
          else
            cnt <= cnt + 1;
          end if;
          if cnt = 1000 then
            cnt          <= 999999;
            addr(4)      <= '1';
            mdio_addr    <= x"C";
            mdio_wr_data <= (others => '0');
            mdio_trigger <= '1';
            mdio_read    <= '1';
            mdio_state   <= mdio_state_busy;
            next_state   <= mdio_state_mdi;
          end if;

        when mdio_state_setr =>
          if prev_state = mdio_state_busy then
            cnt        <= 0;
            mdio_state <= mdio_state_selr;
          else
            cnt <= cnt + 1;
          end if;
          if cnt = 1000 then
            cnt          <= 999999;
            addr(4)      <= '0';
            mdio_addr    <= x"D";
            mdio_wr_data <= x"0002";
            mdio_trigger <= '1';
            mdio_read    <= '0';
            mdio_state   <= mdio_state_busy;
            next_state   <= mdio_state_setr;
          end if;
        when mdio_state_selr =>
          if prev_state = mdio_state_busy then
            cnt        <= 0;
            mdio_state <= mdio_state_datar;
          else
            cnt <= cnt + 1;
          end if;
          if cnt = 1000 then
            cnt          <= 999999;
            addr(4)      <= '0';
            mdio_addr    <= x"E";
            mdio_wr_data <= x"0000";
            mdio_trigger <= '1';
            mdio_read    <= '0';
            mdio_state   <= mdio_state_busy;
            next_state   <= mdio_state_selr;
          end if;
        when mdio_state_datar =>
          if prev_state = mdio_state_busy then
            cnt        <= 0;
            mdio_state <= mdio_state_cctrl;
          else
            cnt <= cnt + 1;
          end if;
          if cnt = 1000 then
            cnt          <= 999999;
            addr(4)      <= '0';
            mdio_addr    <= x"D";
            mdio_wr_data <= x"8002";
            mdio_trigger <= '1';
            mdio_read    <= '0';
            mdio_state   <= mdio_state_busy;
            next_state   <= mdio_state_datar;
          end if;

        when mdio_state_cctrl =>
          if prev_state = mdio_state_busy then
            cnt            <= 0;
            mdio_reg_cctrl <= mdio_rd_data;
            mdio_state     <= mdio_state_ssts;
          else
            cnt <= cnt + 1;
          end if;
          if cnt = 1000 then
            cnt          <= 999999;
            addr(4)      <= '0';
            mdio_addr    <= x"E";
            mdio_wr_data <= (others => '0');
            mdio_trigger <= '1';
            mdio_read    <= '1';
            mdio_state   <= mdio_state_busy;
            next_state   <= mdio_state_cctrl;
          end if;
        when mdio_state_ssts =>
          if prev_state = mdio_state_busy then
            cnt           <= 0;
            mdio_reg_ssts <= mdio_rd_data;
            mdio_state    <= mdio_state_strapo;
          else
            cnt <= cnt + 1;
          end if;
          if cnt = 1000 then
            cnt          <= 999999;
            addr(4)      <= '0';
            mdio_addr    <= x"E";
            mdio_wr_data <= (others => '0');
            mdio_trigger <= '1';
            mdio_read    <= '1';
            mdio_state   <= mdio_state_busy;
            next_state   <= mdio_state_ssts;
          end if;
        when mdio_state_strapo =>
          if prev_state = mdio_state_busy then
            cnt             <= 0;
            mdio_reg_strapo <= mdio_rd_data;
            mdio_state      <= mdio_state_straps;
          else
            cnt <= cnt + 1;
          end if;
          if cnt = 1000 then
            cnt          <= 999999;
            addr(4)      <= '0';
            mdio_addr    <= x"E";
            mdio_wr_data <= (others => '0');
            mdio_trigger <= '1';
            mdio_read    <= '1';
            mdio_state   <= mdio_state_busy;
            next_state   <= mdio_state_strapo;
          end if;
        when mdio_state_straps =>
          if prev_state = mdio_state_busy then
            cnt             <= 0;
            mdio_reg_straps <= mdio_rd_data;
            mdio_state      <= mdio_state_crlskew;
          else
            cnt <= cnt + 1;
          end if;
          if cnt = 1000 then
            cnt          <= 999999;
            addr(4)      <= '0';
            mdio_addr    <= x"E";
            mdio_wr_data <= (others => '0');
            mdio_trigger <= '1';
            mdio_read    <= '1';
            mdio_state   <= mdio_state_busy;
            next_state   <= mdio_state_straps;
          end if;
        when mdio_state_crlskew =>
          if prev_state = mdio_state_busy then
            cnt              <= 0;
            mdio_reg_crlskew <= mdio_rd_data;
            mdio_state       <= mdio_state_rskew;
          else
            cnt <= cnt + 1;
          end if;
          if cnt = 1000 then
            cnt          <= 999999;
            addr(4)      <= '0';
            mdio_addr    <= x"E";
            mdio_wr_data <= (others => '0');
            mdio_trigger <= '1';
            mdio_read    <= '1';
            mdio_state   <= mdio_state_busy;
            next_state   <= mdio_state_crlskew;
          end if;
        when mdio_state_rskew =>
          if prev_state = mdio_state_busy then
            cnt            <= 0;
            mdio_reg_rskew <= mdio_rd_data;
            mdio_state     <= mdio_state_tskew;
          else
            cnt <= cnt + 1;
          end if;
          if cnt = 1000 then
            cnt          <= 999999;
            addr(4)      <= '0';
            mdio_addr    <= x"E";
            mdio_wr_data <= (others => '0');
            mdio_trigger <= '1';
            mdio_read    <= '1';
            mdio_state   <= mdio_state_busy;
            next_state   <= mdio_state_rskew;
          end if;
        when mdio_state_tskew =>
          if prev_state = mdio_state_busy then
            cnt            <= 0;
            mdio_reg_tskew <= mdio_rd_data;
            mdio_state     <= mdio_state_cskew;
          else
            cnt <= cnt + 1;
          end if;
          if cnt = 1000 then
            cnt          <= 999999;
            addr(4)      <= '0';
            mdio_addr    <= x"E";
            mdio_wr_data <= (others => '0');
            mdio_trigger <= '1';
            mdio_read    <= '1';
            mdio_state   <= mdio_state_busy;
            next_state   <= mdio_state_tskew;
          end if;
        when mdio_state_cskew =>
          if prev_state = mdio_state_busy then
            cnt            <= 0;
            mdio_reg_cskew <= mdio_rd_data;
            mdio_state     <= mdio_state_init;
          else
            cnt <= cnt + 1;
          end if;
          if cnt = 1000 then
            cnt          <= 999999;
            addr(4)      <= '0';
            mdio_addr    <= x"E";
            mdio_wr_data <= (others => '0');
            mdio_trigger <= '1';
            mdio_read    <= '1';
            mdio_state   <= mdio_state_busy;
            next_state   <= mdio_state_cskew;
          end if;
          
        when mdio_state_winit =>
          cnt <= cnt + 1;
          if cnt = 10000 then
            cnt        <= 0;
            mdio_state <= mdio_state_wmdd;
          end if;
        
        when mdio_state_wmdd =>
          if prev_state = mdio_state_busy then
            cnt        <= 0;
            mdio_state <= mdio_state_wadr;
          else
            cnt <= cnt + 1;
          end if;
          if cnt = 1000 then
            cnt          <= 999999;
            addr(4)      <= '0';
            mdio_addr    <= x"D";
            mdio_wr_data <= x"0002";
            mdio_trigger <= '1';
            mdio_read    <= '0';
            mdio_state   <= mdio_state_busy;
            next_state   <= mdio_state_wmdd;
          end if;
        when mdio_state_wadr =>
          if prev_state = mdio_state_busy then
            cnt        <= 0;
            mdio_state <= mdio_state_wmdd2;
          else
            cnt <= cnt + 1;
          end if;
          if cnt = 1000 then
            cnt          <= 999999;
            addr(4)      <= '0';
            mdio_addr    <= x"E";
            mdio_wr_data <= x"0004";
            mdio_trigger <= '1';
            mdio_read    <= '0';
            mdio_state   <= mdio_state_busy;
            next_state   <= mdio_state_wadr;
          end if;
        when mdio_state_wmdd2 =>
          if prev_state = mdio_state_busy then
            cnt        <= 0;
            mdio_state <= mdio_state_wdctrl;
          else
            cnt <= cnt + 1;
          end if;
          if cnt = 1000 then
            cnt          <= 999999;
            addr(4)      <= '0';
            mdio_addr    <= x"D";
            mdio_wr_data <= x"8002";
            mdio_trigger <= '1';
            mdio_read    <= '0';
            mdio_state   <= mdio_state_busy;
            next_state   <= mdio_state_wmdd2;
          end if;

          
        when mdio_state_wdctrl =>
          if prev_state = mdio_state_busy then
            cnt        <= 0;
            mdio_state <= mdio_state_wdrx;
          else
            cnt <= cnt + 1;
          end if;
          if cnt = 1000 then
            cnt          <= 999999;
            addr(4)      <= '0';
            mdio_addr    <= x"E";
            mdio_wr_data <= x"0077";
            mdio_trigger <= '1';
            mdio_read    <= '0';
            mdio_state   <= mdio_state_busy;
            next_state   <= mdio_state_wdctrl;
          end if;

        when mdio_state_wdrx =>
          if prev_state = mdio_state_busy then
            cnt        <= 0;
            mdio_state <= mdio_state_wdtx;
          else
            cnt <= cnt + 1;
          end if;
          if cnt = 1000 then
            cnt          <= 999999;
            addr(4)      <= '0';
            mdio_addr    <= x"E";
            mdio_wr_data <= x"7777";
            mdio_trigger <= '1';
            mdio_read    <= '0';
            mdio_state   <= mdio_state_busy;
            next_state   <= mdio_state_wdrx;
          end if;

        when mdio_state_wdtx =>
          if prev_state = mdio_state_busy then
            cnt        <= 0;
            mdio_state <= mdio_state_wdclk;
          else
            cnt <= cnt + 1;
          end if;
          if cnt = 1000 then
            cnt          <= 999999;
            addr(4)      <= '0';
            mdio_addr    <= x"E";
            mdio_wr_data <= x"7777";
            mdio_trigger <= '1';
            mdio_read    <= '0';
            mdio_state   <= mdio_state_busy;
            next_state   <= mdio_state_wdtx;
          end if;
        when mdio_state_wdclk =>
          if prev_state = mdio_state_busy then
            cnt        <= 0;
            mdio_state <= mdio_state_init;
          else
            cnt <= cnt + 1;
          end if;
          if cnt = 1000 then
            cnt          <= 999999;
            addr(4)      <= '0';
            mdio_addr    <= x"E";
            mdio_wr_data <= x"01ef";
            mdio_trigger <= '1';
            mdio_read    <= '0';
            mdio_state   <= mdio_state_busy;
            next_state   <= mdio_state_wdclk;
          end if;

        when others =>
          mdio_state <= mdio_state_init;

      end case;
    end if;
  end process;

  addr(3 downto 0) <= mdio_addr;
  mdio_if_inst : entity work.mdio_if
    port map
    (
      Clk          => clk,
      Rst          => not reset_n,
      MDIO_Clk     => MDIO_Clk,
      MDIO_en      => '1',
      MDIO_OP      => mdio_read,
      MDIO_Req     => mdio_trigger,
      MDIO_PHY_AD  => MDIO_PHY_AD,
      MDIO_REG_AD  => addr,
      MDIO_WR_DATA => mdio_wr_data,
      MDIO_RD_DATA => mdio_rd_data,
      PHY_MDIO_I   => PHY_MDIO_I,
      PHY_MDIO_O   => PHY_MDIO_O,
      PHY_MDIO_T   => PHY_MDIO_T,
      PHY_MDC      => PHY_MDC,
      MDIO_done    => mdio_done
    );

end rtl;