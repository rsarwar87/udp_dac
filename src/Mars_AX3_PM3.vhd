---------------------------------------------------------------------------------------------------
-- Copyright (c) 2022 by Enclustra GmbH, Switzerland.
--
-- Permission is hereby granted, free of charge, to any person obtaining a copy of
-- this hardware, software, firmware, and associated documentation files (the
-- "Product"), to deal in the Product without restriction, including without
-- limitation the rights to use, copy, modify, merge, publish, distribute,
-- sublicense, and/or sell copies of the Product, and to permit persons to whom the
-- Product is furnished to do so, subject to the following conditions:
--
-- The above copyright notice and this permission notice shall be included in all
-- copies or substantial portions of the Product.
--
-- THE PRODUCT IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED,
-- INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A
-- PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT
-- HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION
-- OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE
-- PRODUCT OR THE USE OR OTHER DEALINGS IN THE PRODUCT.
---------------------------------------------------------------------------------------------------

---------------------------------------------------------------------------------------------------
-- libraries
---------------------------------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use IEEE.STD_LOGIC_UNSIGNED.all;

library UNISIM;
use UNISIM.vcomponents.all;
library xpm;
use xpm.vcomponents.all;
---------------------------------------------------------------------------------------------------
-- entity declaration
---------------------------------------------------------------------------------------------------
entity Mars_AX3_PM3 is

  port (

    -- 50 MHz Oscillator
    CLK50_R : in std_logic;
    Rst_N   : in std_logic;

    -- PL I2C
    I2C_INT_N : in std_logic;
    I2C_SCL   : inout std_logic;
    I2C_SDA   : inout std_logic;

    -- LED
    LED : out std_logic_vector(3 downto 0);

    PCS_ACK  : out std_logic;
    PCS_SENT : in std_logic;

    ADDRESS : in std_logic_vector(7 downto 0);

    -- DACs
    FMC_EXT_DAC_CLK   : inout std_logic;
    FMC_DAC_CLK_DIR   : out std_logic;
    FMC_DAC_RSTn      : out std_logic;
    FMC_DAC_REF_RANGE : out std_logic;

    FMC_DAC_RANGE : out std_logic_vector(3 downto 0);
    FMC_DAC_SDO   : in std_logic_vector(3 downto 0);
    FMC_DAC_SDI   : out std_logic_vector(3 downto 0);
    FMC_DAC_SCK   : out std_logic_vector(3 downto 0);
    FMC_DAC_SYNCn : out std_logic_vector(3 downto 0);
    FMC_DAC_LDn   : out std_logic_vector(3 downto 0);

    -- Gigabit Ethernet Interface
    ETH_MDIO  : inout std_logic;
    ETH_MDC   : out std_logic;
    ETH_INT_N : in std_logic;
    ETH_RST_N : out std_logic;

    ETH_RXC    : in std_logic;
    ETH_RX_CTL : in std_logic;
    ETH_RXD    : in std_logic_vector(3 downto 0);
    ETH_TXC    : out std_logic;
    ETH_TX_CTL : out std_logic;
    ETH_TXD    : out std_logic_vector(3 downto 0);

    -- UART
    UART_RXD : in std_logic;
    UART_TXD : out std_logic
  );
end Mars_AX3_PM3;

architecture rtl of Mars_AX3_PM3 is
  signal MDIO_mdio_i : std_logic := '0';
  signal MDIO_mdio_o : std_logic := '0';
  signal MDIO_mdio_t : std_logic := '0';

  signal clk125, clk2, clkfb           : std_logic;
  signal clk125b, clk2b, clkfbb        : std_logic;
  signal rst150_n, rst2_n, Rst, locked : std_logic;

  signal gmii_rxd   : std_logic_vector(7 downto 0);
  signal gmii_rx_dv : std_logic;
  signal gmii_rx_er : std_logic;
  signal gmii_txd   : std_logic_vector(7 downto 0);
  signal gmii_tx_en : std_logic;
  signal gmii_tx_er : std_logic;

  type t_vector is array (0 to 3) of std_logic_vector(15 downto 0); -- vector 4 element
  signal dac_data_prev : t_vector := (others => (others => '0'));
  signal dac_data      : t_vector := (others => (others => '0'));
  signal dac_data_sync : t_vector := (others => (others => '0'));
  signal dac_data_out  : t_vector := (others => (others => '0'));

  signal xgmiiRxd : std_logic_vector(63 downto 0) := (others => '0');
  signal xgmiiRxc : std_logic_vector(7 downto 0)  := (others => '0');
  signal xgmiiTxd : std_logic_vector(63 downto 0);
  signal xgmiiTxc : std_logic_vector(7 downto 0);

  signal gth_status_vector : std_logic_vector(15 downto 0) := (others => '1');
  signal gth_reset_tx_user : std_logic                     := '0';
  signal gth_reset_rx_user : std_logic                     := '1';
  signal gth_resetdone     : std_logic;

  signal an_configuration_vector : std_logic_vector(15 downto 0) := x"0000";
  signal an_adv_config_vector    : std_logic_vector(15 downto 0) := x"0020";
  signal an_restart_config       : std_logic                     := '0';
  signal an_interrupt            : std_logic                     := '0';

  signal s_core_tx_tdata  : std_logic_vector(127 downto 0);
  signal s_core_tx_tuser  : std_logic_vector(1 downto 0);
  signal s_core_tx_tkeep  : std_logic_vector(15 downto 0);
  signal s_core_tx_tlast  : std_logic;
  signal s_core_tx_tvalid : std_logic;
  signal s_core_tx_tready : std_logic;

  signal m_core_rx_tdata  : std_logic_vector(127 downto 0);
  signal m_core_rx_tuser  : std_logic_vector(1 downto 0);
  signal m_core_rx_tkeep  : std_logic_vector(15 downto 0);
  signal m_core_rx_tlast  : std_logic;
  signal m_core_rx_tvalid : std_logic;
  signal m_core_rx_tready : std_logic;

  signal send_dac : std_logic_vector(3 downto 0);

  -- MAC AXI tream Interface
  signal m_mac_tx_tdata  : std_logic_vector(127 downto 0);
  signal m_mac_tx_tuser  : std_logic_vector(1 downto 0);
  signal m_mac_tx_tkeep  : std_logic_vector(15 downto 0);
  signal m_mac_tx_tlast  : std_logic;
  signal m_mac_tx_tvalid : std_logic;
  signal m_mac_tx_tready : std_logic;

  signal s_mac_rx_tdata  : std_logic_vector(127 downto 0);
  signal s_mac_rx_tuser  : std_logic_vector(1 downto 0);
  signal s_mac_rx_tkeep  : std_logic_vector(15 downto 0);
  signal s_mac_rx_tlast  : std_logic;
  signal s_mac_rx_tvalid : std_logic;
  signal s_mac_rx_tready : std_logic;
  -- Static configuration (dma clock domain)
  signal local_mac : std_logic_vector(47 downto 0) := x"ccfeaabbc001";
  signal local_ip  : std_logic_vector(31 downto 0) := x"aabbc001";

  signal remote_port  : std_logic_vector(15 downto 0) := x"cc01";
  signal remote_ip    : std_logic_vector(31 downto 0) := x"abbc0011";
  signal remote_mac   : std_logic_vector(47 downto 0) := x"ccfeaabbc001";
  signal counter      : std_logic_vector(31 downto 0) := (others => '0');
  signal counter_prev : std_logic_vector(31 downto 0) := (others => '0');
begin
  process (clk2, rst2_n)
  begin
    if rst2_n = '1' then
      counter      <= (others => '0');
      counter_prev <= (others => '0');
      send_dac     <= (others => '0');

      dac_data      <= (others => (others => '0'));
      dac_data_prev <= (others => (others => '0'));
    elsif rising_edge(clk2) then
      counter_prev  <= counter;
      counter       <= counter + '1';
      led(0)        <= counter(8);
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

  s_core_tx_tdata  <= m_core_rx_tdata;
  s_core_tx_tuser  <= m_core_rx_tuser;
  s_core_tx_tkeep  <= m_core_rx_tkeep;
  s_core_tx_tlast  <= m_core_rx_tlast;
  s_core_tx_tvalid <= m_core_rx_tvalid;
  m_core_rx_tready <= s_core_tx_tready;
  udp : entity work.udp_client
    generic map(
      SIMULATION_G               => False,
      USE_STATIC_REMOTE_CONFIG_G => true,
      USE_STATIC_LOCAL_CONFIG_G  => true,

      SERVER_EN_G    => true,
      SERVER_PORTS_G => 32101,
      -- UDP Client Generics
      CLIENT_EN_G     => true,
      CLIENT_PORTS_G  => 32100,
      CLIENT_ARP_EN_G => true
    )
    port map
    (
      s_core_tx_tdata  => s_core_tx_tdata,
      s_core_tx_tuser  => s_core_tx_tuser,
      s_core_tx_tkeep  => s_core_tx_tkeep,
      s_core_tx_tlast  => s_core_tx_tlast,
      s_core_tx_tvalid => s_core_tx_tvalid,
      s_core_tx_tready => s_core_tx_tready,
      m_core_rx_tdata  => m_core_rx_tdata,
      m_core_rx_tuser  => m_core_rx_tuser,
      m_core_rx_tkeep  => m_core_rx_tkeep,
      m_core_rx_tlast  => m_core_rx_tlast,
      m_core_rx_tvalid => m_core_rx_tvalid,
      m_core_rx_tready => m_core_rx_tready,

      m_intf_tx_tdata  => m_mac_tx_tdata,
      m_intf_tx_tuser  => m_mac_tx_tuser,
      m_intf_tx_tkeep  => m_mac_tx_tkeep,
      m_intf_tx_tlast  => m_mac_tx_tlast,
      m_intf_tx_tvalid => m_mac_tx_tvalid,
      m_intf_tx_tready => m_mac_tx_tready,
      s_intf_rx_tdata  => s_mac_rx_tdata,
      s_intf_rx_tuser  => s_mac_rx_tuser,
      s_intf_rx_tkeep  => s_mac_rx_tkeep,
      s_intf_rx_tlast  => s_mac_rx_tlast,
      s_intf_rx_tvalid => s_mac_rx_tvalid,
      s_intf_rx_tready => s_mac_rx_tready,

      local_mac     => local_mac,
      local_ip      => local_ip,
      local_mac_out => open,
      local_ip_out  => open,
      remote_port   => remote_port,
      remote_ip     => remote_ip,
      remote_mac    => remote_mac,
      axi_clk       => clk125,
      axi_rst       => rst150_n
    );
  mac : entity work.ethernet_mac
    generic map(
      IS_10G        => false,
      SIMULATION_G  => false,
      DEBUG_G       => "false",
      SYNTH_MODE_G  => "xpm",
      PHY_TYPE_G    => "GMII", -- "GMII", "XGMII", or "XLGMII"
      MEMORY_TYPE_G => "block"
    )
    port map
    (
      -- Core clock
      userClk      => clk125,
      core_clk     => clk125,
      core_aresetn => rst150_n,

      -- Static configuration
      local_mac => local_mac,
      --
      -- GT reference clock

      gth_status_vector => gth_status_vector,
      gth_reset_tx_user => gth_reset_tx_user,
      gth_reset_rx_user => gth_reset_rx_user,
      gth_resetdone     => PCS_SENT,

      an_configuration_vector => an_configuration_vector,
      an_adv_config_vector    => an_adv_config_vector,
      an_restart_config       => an_restart_config,
      an_interrupt            => an_interrupt,

      -- GMII PHY Interface
      gmiiRxDv => gmii_rx_dv,
      gmiiRxEr => gmii_rx_er,
      gmiiRxd  => gmii_rxd,
      gmiiTxEn => gmii_tx_en,
      gmiiTxd  => gmii_txd,
      gmiiTxEr => gmii_tx_er,

      --      gmiiRxDv => ETH_RX_CTL,
      --      gmiiRxEr => ETH_RXC,
      --      gmiiRxd  => ETH_RXD,
      --      gmiiTxEn => ETH_TX_CTL,
      --      gmiiTxd  => ETH_TXD,
      --      gmiiTxEr => ETH_TXC,

      -- XGMII PHY Interface
      xgmiiRxd => xgmiiRxd,
      xgmiiRxc => xgmiiRxc,
      xgmiiTxd => xgmiiTxd,
      xgmiiTxc => xgmiiTxc,
      --
      -- AXI-Stream TX Interface
      s_core_tx_tdata  => m_mac_tx_tdata,
      s_core_tx_tuser  => m_mac_tx_tuser,
      s_core_tx_tkeep  => m_mac_tx_tkeep,
      s_core_tx_tlast  => m_mac_tx_tlast,
      s_core_tx_tvalid => m_mac_tx_tvalid,
      s_core_tx_tready => m_mac_tx_tready,
      --
      -- AXI-Stream RX Interface
      m_core_rx_tdata  => s_mac_rx_tdata,
      m_core_rx_tuser  => s_mac_rx_tuser,
      m_core_rx_tkeep  => s_mac_rx_tkeep,
      m_core_rx_tlast  => s_mac_rx_tlast,
      m_core_rx_tvalid => s_mac_rx_tvalid,
      m_core_rx_tready => s_mac_rx_tready

    );

  rgmii_to_gmii_rx_inst : entity work.rgmii_to_gmii_rx
    port map
    (
      gmii_rx_dv => gmii_rx_dv,
      gmii_rx_er => gmii_rx_er,
      gmii_rxd   => gmii_rxd,

      rgmii_rxd    => ETH_RXD,
      rgmii_rx_ctl => ETH_RX_CTL,
      rgmii_rx_clk => ETH_RXC

    );
  gmmi2rgmii_inst : entity work.gmii_to_rgmii_tx
    port map
    (
      clk125 => clk125, -- 125 MHz system clock

      gmii_txd   => gmii_txd,
      gmii_tx_en => gmii_tx_en,
      gmii_tx_er => gmii_tx_er,

      rgmii_txd    => ETH_TXD,
      rgmii_tx_ctl => ETH_TX_CTL,
      rgmii_tx_clk => ETH_TXC

    );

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

      dest_clk   => clk2, -- 1-bit input: Destination clock.
      src_clk    => clk125, -- 1-bit input: Source clock.
      src_in_bin => dac_data_out(0) -- WIDTH-bit input: Binary input bus that will be synchronized to the
      -- destination clock domain.

    );
    dac_inist : entity work.dac_ad5760
      port map
      (
        sys_clk  => clk2,
        sys_rstn => rst2_n,

        trigger  => send_dac(i),
        dac_data => dac_data(i),

        dac_sclk  => FMC_DAC_SCK(i),
        dac_mosi  => FMC_DAC_SDI(i),
        dac_syncn => FMC_DAC_SYNCn(i),
        dac_ldn   => FMC_DAC_LDn(i)
      );

  end generate;

  MMCME2_BASE_inst : MMCME2_BASE
  generic map(
    BANDWIDTH       => "OPTIMIZED", -- Jitter programming (OPTIMIZED, HIGH, LOW)
    CLKFBOUT_MULT_F => 20.0, -- Multiply value for all CLKOUT (2.000-64.000).
    CLKFBOUT_PHASE  => 0.0, -- Phase offset in degrees of CLKFB (-360.000-360.000).
    CLKIN1_PERIOD   => 20.0, -- Input clock period in ns to ps resolution (i.e. 33.333 is 30 MHz).
    -- CLKOUT0_DIVIDE - CLKOUT6_DIVIDE: Divide amount for each CLKOUT (1-128)
    CLKOUT1_DIVIDE   => 8,
    CLKOUT2_DIVIDE   => 40,
    CLKOUT3_DIVIDE   => 1,
    CLKOUT4_DIVIDE   => 1,
    CLKOUT5_DIVIDE   => 1,
    CLKOUT6_DIVIDE   => 1,
    CLKOUT0_DIVIDE_F => 1.0, -- Divide amount for CLKOUT0 (1.000-128.000).
    -- CLKOUT0_DUTY_CYCLE - CLKOUT6_DUTY_CYCLE: Duty cycle for each CLKOUT (0.01-0.99).
    CLKOUT0_DUTY_CYCLE => 0.5,
    CLKOUT1_DUTY_CYCLE => 0.5,
    CLKOUT2_DUTY_CYCLE => 0.5,
    CLKOUT3_DUTY_CYCLE => 0.5,
    CLKOUT4_DUTY_CYCLE => 0.5,
    CLKOUT5_DUTY_CYCLE => 0.5,
    CLKOUT6_DUTY_CYCLE => 0.5,
    -- CLKOUT0_PHASE - CLKOUT6_PHASE: Phase offset for each CLKOUT (-360.000-360.000).
    CLKOUT0_PHASE   => 0.0,
    CLKOUT1_PHASE   => 0.0,
    CLKOUT2_PHASE   => 0.0,
    CLKOUT3_PHASE   => 0.0,
    CLKOUT4_PHASE   => 0.0,
    CLKOUT5_PHASE   => 0.0,
    CLKOUT6_PHASE   => 0.0,
    CLKOUT4_CASCADE => FALSE, -- Cascade CLKOUT4 counter with CLKOUT6 (FALSE, TRUE)
    DIVCLK_DIVIDE   => 1, -- Master division value (1-106)
    REF_JITTER1     => 0.0, -- Reference input jitter in UI (0.000-0.999).
    STARTUP_WAIT    => FALSE -- Delays DONE until MMCM is locked (FALSE, TRUE)
  )
  port map
  (
    -- Clock Outputs: 1-bit (each) output: User configurable clock outputs
    CLKOUT0  => clk125b, -- 1-bit output: CLKOUT0
    CLKOUT0B => open, -- 1-bit output: Inverted CLKOUT0
    CLKOUT1  => clk2b, -- 1-bit output: CLKOUT1
    CLKOUT1B => open, -- 1-bit output: Inverted CLKOUT1
    CLKOUT2  => open, -- 1-bit output: CLKOUT2
    CLKOUT2B => open, -- 1-bit output: Inverted CLKOUT2
    CLKOUT3  => open, -- 1-bit output: CLKOUT3
    CLKOUT3B => open, -- 1-bit output: Inverted CLKOUT3
    CLKOUT4  => open, -- 1-bit output: CLKOUT4
    CLKOUT5  => open, -- 1-bit output: CLKOUT5
    CLKOUT6  => open, -- 1-bit output: CLKOUT6
    -- Feedback Clocks: 1-bit (each) output: Clock feedback ports
    CLKFBOUT  => clkfb, -- 1-bit output: Feedback clock
    CLKFBOUTB => open, -- 1-bit output: Inverted CLKFBOUT
    -- Status Ports: 1-bit (each) output: MMCM status ports
    LOCKED => locked, -- 1-bit output: LOCK
    -- Clock Inputs: 1-bit (each) input: Clock input
    CLKIN1 => CLK50_R, -- 1-bit input: Clock
    -- Control Ports: 1-bit (each) input: MMCM control ports
    PWRDWN => '0', -- 1-bit input: Power-down
    RST    => Rst, -- 1-bit input: Reset
    -- Feedback Clocks: 1-bit (each) input: Clock feedback ports
    CLKFBIN => clkfbb -- 1-bit input: Feedback clock
  );
  Rst <= not Rst_N;

  rst2_inst : xpm_cdc_async_rst
  generic map(
    DEST_SYNC_FF    => 4, -- DECIMAL; range: 2-10
    INIT_SYNC_FF    => 0, -- DECIMAL; 0=disable simulation init values, 1=enable simulation init values
    RST_ACTIVE_HIGH => 0 -- DECIMAL; 0=active low reset, 1=active high reset
  )
  port map
  (
    dest_arst => rst2_n, -- 1-bit output: src_arst asynchronous reset signal synchronized to destination
    -- clock domain. This output is registered. NOTE: Signal asserts asynchronously
    -- but deasserts synchronously to dest_clk. Width of the reset signal is at least
    -- (DEST_SYNC_FF*dest_clk) period.

    dest_clk => clk2, -- 1-bit input: Destination clock.
    src_arst => Rst_N -- 1-bit input: Source asynchronous reset signal.
  );
  rst150_inst : xpm_cdc_async_rst
  generic map(
    DEST_SYNC_FF    => 4, -- DECIMAL; range: 2-10
    INIT_SYNC_FF    => 0, -- DECIMAL; 0=disable simulation init values, 1=enable simulation init values
    RST_ACTIVE_HIGH => 0 -- DECIMAL; 0=active low reset, 1=active high reset
  )
  port map
  (
    dest_arst => rst150_n, -- 1-bit output: src_arst asynchronous reset signal synchronized to destination
    -- clock domain. This output is registered. NOTE: Signal asserts asynchronously
    -- but deasserts synchronously to dest_clk. Width of the reset signal is at least
    -- (DEST_SYNC_FF*dest_clk) period.

    dest_clk => clk125, -- 1-bit input: Destination clock.
    src_arst => Rst_N -- 1-bit input: Source asynchronous reset signal.
  );

  FMC_DAC_RSTn <= locked;
  ETH_RST_N    <= locked;
  ETH_MDC      <= '0';

  clk150_inst : BUFG
  port map
  (
    O => clk125, -- 1-bit output: Clock output
    I => clk125b -- 1-bit input: Clock input
  );
  clk2_inst : BUFG
  port map
  (
    O => clk2, -- 1-bit output: Clock output
    I => clk2b -- 1-bit input: Clock input
  );
  BUFG_inst : BUFG
  port map
  (
    O => clkfbb, -- 1-bit output: Clock output
    I => clkfb -- 1-bit input: Clock input
  );

  mdio_MDIO_iobuf : component IOBUF
    port map
    (
      I  => MDIO_mdio_o,
      IO => ETH_MDIO,
      O  => MDIO_mdio_i,
      T  => MDIO_mdio_t
    );

  end rtl;