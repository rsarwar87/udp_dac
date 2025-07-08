library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use IEEE.STD_LOGIC_UNSIGNED.all;

library UNISIM;
use UNISIM.vcomponents.all;
library xpm;
use xpm.vcomponents.all;
--! udp_dac packet decoder. also handles self tests
--! packet description
--! {reg: [
--!     { "name": "header",   "bits": 1, "attr": "0x1", 'type':1 },
--!     { "name": "size",   "bits": 1, "attr": "0x78", 'type':2 },
--!     { "name": "dac-0 ch0", "bits": 2, "attr": "", 'type':3 },
--!     { "name": "dac-0 ch1", "bits": 2, "attr": "", 'type':3 },
--!     { "name": "dac-0 ch2", "bits": 2, "attr": "", 'type':3 },
--!     { "name": "dac-0 ch3", "bits": 2, "attr": "", 'type':3 },
--!     { "name": "dac-n ch0", "bits": 2, "attr": "", 'type':3 },
--!     { "name": "dac-n ch1", "bits": 2, "attr": "", 'type':3 },
--!     { "name": "dac-n ch2", "bits": 2, "attr": "", 'type':3 },
--!     { "name": "dac-n ch3", "bits": 2, "attr": "", 'type':3 },
--!]}
--! 
entity udp_packect_decoder is
  generic (
    START_ADDRESS : positive := 110 --! first possible address of dac unit
  );
  port (
    clk       : in std_logic; --! clock for SPI core
    eth_clk   : in std_logic; --! ethernet clock, clock at which udp_rx is clocked in
    rst_n     : in std_logic; --! reset to clk
    eth_rst_n : in std_logic; --! reset to eth_clk

    s_udp_rx_tdata  : in std_logic_vector(15 downto 0); --! udp RX axi stream ! clocked to eth_clk
    s_udp_rx_tkeep  : in std_logic_vector(1 downto 0); --! udp RX axi stream
    s_udp_rx_tlast  : in std_logic; --! udp RX axi stream
    s_udp_rx_tvalid : in std_logic; --! udp RX axi stream
    s_udp_rx_tready : out std_logic; --! udp RX axi stream

    update : out std_logic_vector(3 downto 0); --! trigger out to update dac
    ack    : out std_logic; --! led stating data was decoded

    dac_out_0 : out std_logic_vector(15 downto 0); --! dac 0 data
    dac_out_1 : out std_logic_vector(15 downto 0); --! dac 1 data
    dac_out_2 : out std_logic_vector(15 downto 0); --! dac 2 data
    dac_out_3 : out std_logic_vector(15 downto 0); --! dac 3 data

    led : out std_logic_vector(1 downto 0); --! status led

    ADDRESS : in std_logic_vector(7 downto 0) --! device led

  );
end entity udp_packect_decoder;

architecture rtl of udp_packect_decoder is
  type t_vector is array (0 to 3) of std_logic_vector(15 downto 0); --! vector 4 element
  signal dac_data_prev   : t_vector := (others => (others => '0')); --! current dac value issued to device
  signal dac_data        : t_vector := (others => (others => '0')); --! dac data to be updated to
  signal dac_data_sync   : t_vector := (others => (others => '0')); --! dac data recieved, synced to clk
  signal dac_data_buffer : t_vector := (others => (others => '0')); --! dac data recieved

  signal counter      : std_logic_vector(31 downto 0) := (others => '0'); --! counter for self test 
  signal counter_prev : std_logic_vector(31 downto 0) := (others => '0');

  signal send_dac      : std_logic_vector(3 downto 0); --! buffers for trigger to update dac
  signal fc, addr, cnt : integer := 0; -- counters for decoding packets

  signal tdata         : std_logic_vector(15 downto 0) := (others => '0'); --! counter for self test 
  signal tlast, tvalid : std_logic; --! counter for self test 
  type T_DECODER_STATE is (
    SEEKING,
    COLLATING
  );
  signal pos : T_DECODER_STATE := SEEKING;

  attribute MARK_DEBUG                                             : string;
  attribute MARK_DEBUG of dac_data_buffer, dac_data_sync, dac_data : signal is "TRUE";
  attribute MARK_DEBUG of pos, fc, addr, tlast, tvalid, tdata      : signal is "TRUE";
begin
  --! decode data from udp packet. start frame is 0x1 and 0x78 (constant, and packet size),
  --! valid packect is only considered if the tlast comes when the frame was meant to come. 
  decoder : process (eth_clk, eth_rst_n)
    variable dac_data_tmp : t_vector := (others => (others => '0'));
  begin
    if eth_rst_n = '0' then
      dac_data_buffer <= (others => (others => '0'));
      dac_data_tmp := (others => (others => '0'));
      s_udp_rx_tready <= '0';
      pos             <= SEEKING;
      fc              <= 0;
      addr            <= 0;
      cnt             <= 0;
    elsif rising_edge(eth_clk) then
      tlast              <= s_udp_rx_tlast;
      tvalid             <= s_udp_rx_tvalid;
      tdata(7 downto 0)  <= s_udp_rx_tdata(15 downto 8);
      tdata(15 downto 8) <= s_udp_rx_tdata (7 downto 0);
      fc                 <= fc;
      pos                <= pos;
      s_udp_rx_tready    <= '1';
      dac_data_buffer    <= dac_data_buffer;
      dac_data_tmp := dac_data_tmp;
      ack <= '0';
      addr       <= to_integer(unsigned(ADDRESS(4 downto 0))) * 4;
      if ADDRESS /= x"FF" then
        if tvalid = '1' then
          if (pos = SEEKING) then
            fc <= 0;
            if tdata = x"0178" then
              pos <= COLLATING;
            end if;
          elsif (pos = COLLATING) then
            lp : for i in 0 to 3 loop
              if (fc = addr + i) then
                dac_data_tmp(i) := tdata;
              end if;
            end loop; -- <name>

            fc <= fc + 1;
            if fc = 119 and tlast = '1' then
              fc <= 0;
              dac_data_buffer <= dac_data_tmp;
              cnt <= 0;
              dac_data_tmp := (others => (others => '0'));
              pos <= SEEKING;
            elsif tlast = '1' or fc > 120 then
              fc <= 0;
              dac_data_tmp := (others => (others => '0'));
              pos <= SEEKING;
            end if;
          else
            dac_data_tmp := (others => (others => '0'));
          end if;
        else
          cnt <= cnt + 1;
          if cnt > 25000 then
            cnt             <= 0;
            dac_data_buffer <= (others => (others => '0'));
          else
          end if;
        end if;
      end if;
    end if;
  end process;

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
      src_clk    => eth_clk, -- 1-bit input: Source clock.
      src_in_bin => dac_data_buffer(i) -- WIDTH-bit input: Binary input bus that will be synchronized to the
      -- destination clock domain.

    );
  end generate;

  --! do self test: Addres := 0x00, then ramp output; if address(7 downto 4) 0x1, then 
  --! values of address (3 downto 0) is shifted as the dac output
  --! else data from udp packet is used
  self_test : process (clk, rst_n)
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
      led(0)        <= counter(25);
      led(1)        <= '1';
      send_dac      <= (others => '0');
      dac_data_prev <= dac_data;
      if address = x"FF" then
        if counter(10) = '1' and counter_prev(10) = '0' then
          lp2 : for i in 0 to 3 loop
            dac_data(i) <= counter(25 downto 10);
          end loop; -- <name>
        end if;
        --elsif address(7 downto 4) = x"2" then
        --  lp3 : for i in 0 to 3 loop
        --    dac_data(i)(15 downto 0)  <= (others => '0');
        --    dac_data(i)(15 downto 12) <= ADDRESS(3 downto 0);
        --  end loop; -- <name>
      else
        dac_data(0) <= dac_data_sync(3);
        dac_data(1) <= dac_data_sync(2);
        dac_data(2) <= dac_data_sync(1);
        dac_data(3) <= dac_data_sync(0);
      end if;

      lp : for i in 0 to 3 loop
        if dac_data(i) /= dac_data_prev(i) then
          send_dac(i) <= '1';
        end if;
      end loop; -- <name>
      dac_out_0 <= dac_data(0);
      dac_out_1 <= dac_data(1);
      dac_out_2 <= dac_data(2);
      dac_out_3 <= dac_data(3);
      update    <= send_dac;

    end if;
  end process;

end architecture;
