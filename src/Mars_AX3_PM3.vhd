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
    CLK50_R : in std_logic; --! sys clock
    Rst_N   : in std_logic; --! sys reset, active low

    -- PL I2C
    I2C_INT_N : in std_logic; --! i2c init_n
    I2C_SCL   : inout std_logic; --! i2c clock
    I2C_SDA   : inout std_logic; --! i2c data link

    -- LED
    LED : out std_logic_vector(3 downto 0); --! SoM led

    DATA_ACK  : out std_logic; --! optical data ack
    DATA_SENT : in std_logic; --! optical data sent

    ADDRESS : in std_logic_vector(7 downto 0); --! address bits

    -- DACs
    --FMC_EXT_DAC_CLK   : inout std_logic; --! not sure, clock?
    FMC_DAC_CLK_DIR   : out std_logic; --! not sure.
    FMC_DAC_RSTn      : out std_logic; --! active low reset
    FMC_DAC_REF_RANGE : out std_logic; --! dac range, not sure.

    FMC_DAC_RANGE : out std_logic_vector(3 downto 0); --! dac voltage select
    FMC_DAC_SDO   : in std_logic_vector(3 downto 0); --! dac spi miso
    FMC_DAC_SDI   : out std_logic_vector(3 downto 0); --! dac spi mosi
    FMC_DAC_SCK   : out std_logic_vector(3 downto 0); --! dac spi clock
    FMC_DAC_SYNCn : out std_logic_vector(3 downto 0); --! dac active load sync
    FMC_DAC_LDn   : out std_logic_vector(3 downto 0); --! dac load register

    -- Gigabit Ethernet Interface
    ETH_MDIO : inout std_logic; --! ethernet media i/o
    ETH_MDC  : out std_logic; --! ethernet media clock, 2 mhz

    ETH_INIT_N : in std_logic; --! ethernet init complete
    ETH_RST_N  : out std_logic; --! ethernet reset, active low

    ETH_RXC    : in std_logic; --! ethernet rgmii rx clock
    ETH_RX_CTL : in std_logic; --! ethernet rgmii rx control
    ETH_RXD    : in std_logic_vector(3 downto 0); --! ethernet rgmii rx data
    ETH_TXC    : out std_logic; --! ethernet rgmii tx clock
    ETH_TX_CTL : out std_logic; --! ethernet rgmii tx control
    ETH_TXD    : out std_logic_vector(3 downto 0); --! ethernet rgmii tx data

    -- UART
    UART_RXD : in std_logic; --! ethernet uart rx
    UART_TXD : out std_logic --! ethernet uart tx
  );
end Mars_AX3_PM3;

architecture rtl of Mars_AX3_PM3 is
  signal clk1                              : std_logic;
  signal clkrx, clkrxs, clk200, clk200b    : std_logic;
  signal clk125s, clk125sb                 : std_logic;
  signal clk50, clk125, clk25, clkfb, clk2 : std_logic;
  signal clk125b, clk25b, clkfbb, clk2b    : std_logic;
  signal rst150_n, rst25_n, Rst, locked    : std_logic;

  signal gmii_rxd   : std_logic_vector(7 downto 0);
  signal gmii_rx_dv : std_logic;
  signal gmii_rx_er : std_logic;
  signal gmii_txd   : std_logic_vector(7 downto 0);
  signal gmii_tx_en : std_logic;
  signal gmii_tx_er : std_logic;

  type t_vector is array (0 to 3) of std_logic_vector(15 downto 0); -- vector 4 element
  signal dac_data : t_vector := (others => (others => '0'));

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

  signal s_client_tx_tdata  : std_logic_vector(79 downto 0) := (others => '0');
  signal s_client_tx_tuser  : std_logic_vector(1 downto 0)  := (others => '0');
  signal s_client_tx_tkeep  : std_logic_vector(9 downto 0)  := (others => '1');
  signal s_client_tx_tlast  : std_logic                     := '0';
  signal s_client_tx_tvalid : std_logic                     := '0';
  signal s_client_tx_tready : std_logic                     := '0';

  signal m_client_rx_tdata  : std_logic_vector(127 downto 0);
  signal m_client_rx_tuser  : std_logic_vector(1 downto 0);
  signal m_client_rx_tkeep  : std_logic_vector(15 downto 0);
  signal m_client_rx_tlast  : std_logic;
  signal m_client_rx_tvalid : std_logic;
  signal m_client_rx_tready : std_logic;

  signal s_server_tx_tdata  : std_logic_vector(79 downto 0) := (others => '0');
  signal s_server_tx_tuser  : std_logic_vector(1 downto 0)  := (others => '0');
  signal s_server_tx_tkeep  : std_logic_vector(9 downto 0)  := (others => '1');
  signal s_server_tx_tlast  : std_logic                     := '0';
  signal s_server_tx_tvalid : std_logic                     := '0';
  signal s_server_tx_tready : std_logic                     := '0';

  signal m_server_rx_tdata  : std_logic_vector(15 downto 0);
  signal m_server_rx_tuser  : std_logic_vector(1 downto 0);
  signal m_server_rx_tkeep  : std_logic_vector(1 downto 0);
  signal m_server_rx_tlast  : std_logic;
  signal m_server_rx_tvalid : std_logic;
  signal m_server_rx_tready : std_logic;

  signal send_dac   : std_logic_vector(3 downto 0);
  signal send_trig  : std_logic;
  signal send_trig2 : std_logic;
  signal send_trig3 : std_logic;
  signal ack        : std_logic;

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
  signal local_mac     : std_logic_vector(47 downto 0) := x"01c0c5a9fecc";
  signal local_ip      : std_logic_vector(31 downto 0) := x"16e5f00a";
  signal local_mac_out : std_logic_vector(47 downto 0) := x"01c0c5a9fecc";
  signal local_ip_out  : std_logic_vector(31 downto 0) := x"16e5f00a";

  signal remote_port          : std_logic_vector(15 downto 0) := x"cc01";
  signal remote_ip            : std_logic_vector(31 downto 0) := x"fae5f00a";
  signal remote_mac           : std_logic_vector(47 downto 0) := x"ffc0c5a9fecc";
  signal addr_sw              : std_logic_vector(7 downto 0);
  signal Eth_status, Eth_init : std_logic;
  signal conversion_running   : std_logic;
  signal error_code           : std_logic_vector(2 downto 0);

  signal link_status                       : std_logic;
  signal clock_speed                       : std_logic_vector(1 downto 0);
  signal duplex_status                     : std_logic;
  signal update, eth_reset_n, eth_reset_sn : std_logic;

  signal MDIO_mdio_i : std_logic := '0';
  signal MDIO_mdio_o : std_logic := '0';
  signal MDIO_mdio_t : std_logic := '0';

  attribute MARK_DEBUG : string;
  --attribute MARK_DEBUG of error_code, conversion_running, Eth_status : signal is "TRUE";
  attribute MARK_DEBUG of local_ip_out, Eth_init                  : signal is "TRUE";
  attribute MARK_DEBUG of addr_sw, update                         : signal is "TRUE";
  attribute MARK_DEBUG of link_status, clock_speed, duplex_status : signal is "TRUE";
  attribute IODELAY_GROUP                                         : string;
  attribute IODELAY_GROUP of IDELAYCTRL_inst                      : label is "eth_delay";

  attribute MARK_DEBUG of m_mac_tx_tdata  : signal is "TRUE";
  attribute MARK_DEBUG of m_mac_tx_tready : signal is "TRUE";
  attribute MARK_DEBUG of m_mac_tx_tvalid : signal is "TRUE";

  attribute MARK_DEBUG of s_mac_rx_tdata  : signal is "TRUE";
  attribute MARK_DEBUG of s_mac_rx_tready : signal is "TRUE";
  attribute MARK_DEBUG of s_mac_rx_tvalid : signal is "TRUE";

  attribute MARK_DEBUG of s_client_tx_tdata  : signal is "TRUE";
  attribute MARK_DEBUG of s_client_tx_tready : signal is "TRUE";
  attribute MARK_DEBUG of s_client_tx_tvalid : signal is "TRUE";
  attribute MARK_DEBUG of m_client_rx_tdata  : signal is "TRUE";
  attribute MARK_DEBUG of m_client_rx_tready : signal is "TRUE";
  attribute MARK_DEBUG of m_client_rx_tvalid : signal is "TRUE";
  attribute MARK_DEBUG of s_server_tx_tdata  : signal is "TRUE";
  attribute MARK_DEBUG of s_server_tx_tready : signal is "TRUE";
  attribute MARK_DEBUG of s_server_tx_tvalid : signal is "TRUE";
  attribute MARK_DEBUG of m_server_rx_tdata  : signal is "TRUE";
  attribute MARK_DEBUG of m_server_rx_tready : signal is "TRUE";
  attribute MARK_DEBUG of m_server_rx_tvalid : signal is "TRUE";
  attribute MARK_DEBUG of gmii_rxd           : signal is "True"; -- std_logic_vector(7 downto 0);
  attribute MARK_DEBUG of gmii_rx_dv         : signal is "True"; -- std_logic;
  attribute MARK_DEBUG of gmii_rx_er         : signal is "True"; -- std_logic;
  attribute MARK_DEBUG of gmii_txd           : signal is "True"; -- std_logic_vector(7 downto 0);
  attribute MARK_DEBUG of gmii_tx_en         : signal is "True"; -- std_logic;
  attribute MARK_DEBUG of gmii_tx_er         : signal is "True"; -- std_logic;

begin
  mdio_MDIO_iobuf : component IOBUF
    port map
    (
      I  => MDIO_mdio_o,
      IO => ETH_MDIO,
      O  => MDIO_mdio_i,
      T  => MDIO_mdio_t
    );
    process (clk125) begin
      if rising_edge(clk125) then
        Eth_init <= ETH_INIT_N;
        addr_sw  <= ADDRESS;
      end if;
    end process;
    clock_divider_inst : entity work.clock_divider
      generic map(
        BUFGG     => true,
        DIVIDE_BY => 10
      )
      port map
      (
        clk_in  => clk2,
        reset   => not locked,
        clk_out => clk1
      );

    mdio_wrapper_inst : entity work.mdio_wrapper
      port map
      (
        clk         => clk2,
        reset_n     => locked,
        MDIO_Clk    => clk1,
        MDIO_PHY_AD => "00011",
        PHY_MDIO_I  => MDIO_mdio_i,
        PHY_MDIO_O  => MDIO_mdio_o,
        PHY_MDIO_T  => MDIO_mdio_t,
        PHY_MDC     => ETH_MDC
      );

    -- Ethernet_MDIO_Interface_inst : entity work.Ethernet_MDIO_Interface
    --   port map
    --   (
    --     clk_2MHz           => clk1,
    --     MDIO               => ETH_MDIO,
    --     Eth_status         => eth_status,
    --     conversion_running => conversion_running,
    --     error_code         => error_code
    --   );
    --ETH_MDC         <= clk2;
    FMC_DAC_CLK_DIR <= locked;
    --FMC_EXT_DAC_CLK <= '0';
    --local_mac(15 downto 8) <= ADDRESS;
    --local_mac(7 downto 0)  <= ADDRESS;
    --local_ip(7 downto 0)   <= ADDRESS;

    FMC_DAC_RANGE <= (others => '1');
    --s_core_tx_tdata  <= m_core_rx_tdata;
    --s_core_tx_tuser  <= m_core_rx_tuser;
    --s_core_tx_tkeep  <= m_core_rx_tkeep;
    --s_core_tx_tlast  <= m_core_rx_tlast;
    --s_core_tx_tvalid <= m_core_rx_tvalid;
    --m_core_rx_tready <= s_core_tx_tready;
    decoder : entity work.udp_packect_decoder
      generic map(
        START_ADDRESS => 110
      )
      port map
      (
        clk             => clk25,
        eth_clk         => clkrx,
        rst_n           => rst25_n,
        eth_rst_n       => rst150_n,
        s_udp_rx_tdata  => m_server_rx_tdata(15 downto 0),
        s_udp_rx_tkeep  => m_server_rx_tkeep(1 downto 0),
        s_udp_rx_tlast  => m_server_rx_tlast,
        s_udp_rx_tvalid => m_server_rx_tvalid,
        s_udp_rx_tready => m_server_rx_tready,
        update          => send_dac,
        dac_out_0       => dac_data(0),
        dac_out_1       => dac_data(1),
        dac_out_2       => dac_data(2),
        dac_out_3       => dac_data(3),
        ack             => ack,
        led             => led(1 downto 0),
        ADDRESS         => ADDRESS
      );

    udp : entity work.udp_module
      generic map(
        SIMULATION_G               => False,
        RST_POLARITY_G             => '0',
        USE_STATIC_REMOTE_CONFIG_G => true,
        USE_STATIC_LOCAL_CONFIG_G  => true,

        SERVER_EN_G    => true,
        SERVER_PORTS_G => 32101,
        -- UDP Client Generics
        SERVER_RX_WIDTH_BYTES => 2,
        SERVER_TX_WIDTH_BYTES => 10,
        CLIENT_TX_WIDTH_BYTES => 10,
        CLIENT_EN_G           => true,
        CLIENT_PORTS_G        => 32100,
        CLIENT_ARP_EN_G       => true
      )
      port map
      (
        s_client_tx_tdata  => s_client_tx_tdata,
        s_client_tx_tuser  => s_client_tx_tuser,
        s_client_tx_tkeep  => s_client_tx_tkeep,
        s_client_tx_tlast  => s_client_tx_tlast,
        s_client_tx_tvalid => s_client_tx_tvalid,
        s_client_tx_tready => s_client_tx_tready,
        m_client_rx_tdata  => m_client_rx_tdata,
        m_client_rx_tuser  => m_client_rx_tuser,
        m_client_rx_tkeep  => m_client_rx_tkeep,
        m_client_rx_tlast  => m_client_rx_tlast,
        m_client_rx_tvalid => m_client_rx_tvalid,
        m_client_rx_tready => m_client_rx_tready,

        s_server_tx_tdata  => s_server_tx_tdata,
        s_server_tx_tuser  => s_server_tx_tuser,
        s_server_tx_tkeep  => s_server_tx_tkeep,
        s_server_tx_tlast  => s_server_tx_tlast,
        s_server_tx_tvalid => s_server_tx_tvalid,
        s_server_tx_tready => s_server_tx_tready,
        m_server_rx_tdata  => m_server_rx_tdata,
        m_server_rx_tuser  => m_server_rx_tuser,
        m_server_rx_tkeep  => m_server_rx_tkeep,
        m_server_rx_tlast  => m_server_rx_tlast,
        m_server_rx_tvalid => m_server_rx_tvalid,
        m_server_rx_tready => m_server_rx_tready,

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
        local_mac_out => local_mac_out,
        local_ip_out  => local_ip_out,
        remote_port   => remote_port,
        remote_ip     => remote_ip,
        remote_mac    => remote_mac,
        axi_clk       => clkrx,
        axi_rst       => eth_reset_sn
      );
    gth_resetdone        <= locked;
    gth_status_vector(1) <= link_status;
    mac : entity work.ethernet_mac
      generic map(
        RST_POLARITY_G => '0',
        IS_10G         => false,
        SIMULATION_G   => false,
        DEBUG_G        => "false",
        SYNTH_MODE_G   => "xpm",
        PHY_TYPE_G     => "GMII", -- "GMII", "XGMII", or "XLGMII"
        MEMORY_TYPE_G  => "block"
      )
      port map
      (
        -- Core clock
        userClk  => clkrx,
        core_clk => clkrx,
        core_rst => eth_reset_sn,

        -- Static configuration
        local_mac => local_mac,
        --
        -- GT reference clock

        gth_status_vector => gth_status_vector,
        gth_reset_tx_user => gth_reset_tx_user,
        gth_reset_rx_user => gth_reset_rx_user,
        gth_resetdone     => gth_resetdone,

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
        link_status   => link_status,
        clock_speed   => clock_speed,
        duplex_status => duplex_status,
        update        => update,

        gmii_rx_dv => gmii_rx_dv,
        gmii_rx_er => gmii_rx_er,
        gmii_rxd   => gmii_rxd,

        locked       => open,
        clk_rx       => clkrx,
        clk_tx       => clkrxs,
        rst          => '0',
        rgmii_rxd    => ETH_RXD,
        rgmii_rx_ctl => ETH_RX_CTL,
        rgmii_rx_clk => ETH_RXC
      );
    gmmi2rgmii_inst : entity work.gmii_to_rgmii_tx
      port map
      (
        clk125  => clkrx, -- 125 MHz system clock
        clk125s => clkrxs, -- 125 MHz system clock

        gmii_txd   => gmii_txd,
        gmii_tx_en => gmii_tx_en,
        gmii_tx_er => gmii_tx_er,

        rgmii_txd    => ETH_TXD,
        rgmii_tx_ctl => ETH_TX_CTL,
        rgmii_tx_clk => ETH_TXC
      );

    dac_loop : for i in 0 to 3 generate
      dac_inist : entity work.dac_wrapper
        port map
        (
          sys_clk  => clk25,
          sys_rstn => rst25_n,

          trigger  => send_dac(i),
          dac_data => dac_data(i),

          dac_sclk  => FMC_DAC_SCK(i),
          dac_mosi  => FMC_DAC_SDI(i),
          dac_syncn => FMC_DAC_SYNCn(i),
          dac_ldn   => FMC_DAC_LDn(i)
        );
    end generate;
    -- <-----Cut code below this line and paste into the architecture body---->

    -- IDELAYCTRL: IDELAYE2/ODELAYE2 Tap Delay Value Control
    --             Artix-7
    -- Xilinx HDL Language Template, version 2022.2

    IDELAYCTRL_inst : IDELAYCTRL
    port map
    (
      RDY    => open, -- 1-bit output: Ready output
      REFCLK => clk200, -- 1-bit input: Reference clock input
      RST    => not locked -- 1-bit input: Active high reset input
    );
    MMCME2_BASE_inst : MMCME2_BASE
    generic map(
      BANDWIDTH       => "OPTIMIZED", -- Jitter programming (OPTIMIZED, HIGH, LOW)
      CLKFBOUT_MULT_F => 20.0, -- Multiply value for all CLKOUT (2.000-64.000).
      CLKFBOUT_PHASE  => 0.0, -- Phase offset in degrees of CLKFB (-360.000-360.000).
      CLKIN1_PERIOD   => 20.0, -- Input clock period in ns to ps resolution (i.e. 33.333 is 30 MHz).
      -- CLKOUT0_DIVIDE - CLKOUT6_DIVIDE: Divide amount for each CLKOUT (1-128)
      CLKOUT1_DIVIDE   => 20,
      CLKOUT2_DIVIDE   => 100,
      CLKOUT3_DIVIDE   => 5,
      CLKOUT4_DIVIDE   => 8,
      CLKOUT5_DIVIDE   => 1,
      CLKOUT6_DIVIDE   => 1,
      CLKOUT0_DIVIDE_F => 8.0, -- Divide amount for CLKOUT0 (1.000-128.000).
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
      CLKOUT4_PHASE   => 90.0,
      CLKOUT5_PHASE   => 0.0,
      CLKOUT6_PHASE   => 0.0,
      CLKOUT4_CASCADE => FALSE, -- Cascade CLKOUT4 counter with CLKOUT6 (FALSE, TRUE)
      DIVCLK_DIVIDE   => 1, -- Master division value (1-106)
      REF_JITTER1     => 0.0, -- Reference input jitter in UI (0.000-0.999).
      STARTUP_WAIT    => TRUE -- Delays DONE until MMCM is locked (FALSE, TRUE)
    )
    port map
    (
      -- Clock Outputs: 1-bit (each) output: User configurable clock outputs
      CLKOUT0  => clk125b, -- 1-bit output: CLKOUT0
      CLKOUT0B => open, -- 1-bit output: Inverted CLKOUT0
      CLKOUT1  => clk25b, -- 1-bit output: CLKOUT1
      CLKOUT1B => open, -- 1-bit output: Inverted CLKOUT1
      CLKOUT2  => clk2b, -- 1-bit output: CLKOUT2
      CLKOUT2B => open, -- 1-bit output: Inverted CLKOUT2
      CLKOUT3  => clk200b, -- 1-bit output: CLKOUT3
      CLKOUT3B => open, -- 1-bit output: Inverted CLKOUT3
      CLKOUT4  => clk125sb, -- 1-bit output: CLKOUT4
      CLKOUT5  => open, -- 1-bit output: CLKOUT5
      CLKOUT6  => open, -- 1-bit output: CLKOUT6
      -- Feedback Clocks: 1-bit (each) output: Clock feedback ports
      CLKFBOUT  => clkfb, -- 1-bit output: Feedback clock
      CLKFBOUTB => open, -- 1-bit output: Inverted CLKFBOUT
      -- Status Ports: 1-bit (each) output: MMCM status ports
      LOCKED => locked, -- 1-bit output: LOCK
      -- Clock Inputs: 1-bit (each) input: Clock input
      CLKIN1 => clk50, -- 1-bit input: Clock
      -- Control Ports: 1-bit (each) input: MMCM control ports
      PWRDWN => '0', -- 1-bit input: Power-down
      RST    => Rst, -- 1-bit input: Reset
      -- Feedback Clocks: 1-bit (each) input: Clock feedback ports
      CLKFBIN => clkfbb -- 1-bit input: Feedback clock
    );
    Rst       <= not Rst_N;
    send_trig <= send_dac(0) or send_dac(1) or send_dac(2) or send_dac(3);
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
      dest_pulse => send_trig2, -- 1-bit output: Outputs a pulse the size of one dest_clk period when a pulse
      -- transfer is correctly initiated on src_pulse input. This output is
      -- combinatorial unless REG_OUTPUT is set to 1.

      dest_clk  => clkrx, -- 1-bit input: Destination clock.
      src_clk   => clk25, -- 1-bit input: Source clock.
      src_pulse => send_trig, -- 1-bit input: Rising edge of this signal initiates a pulse transfer to the
      -- destination clock domain. The minimum gap between each pulse transfer must
      -- be at the minimum 2*(larger(src_clk period, dest_clk period)). This is
      -- measured between the falling edge of a src_pulse to the rising edge of the
      -- next src_pulse. This minimum gap will guarantee that each rising edge of
      -- src_pulse will generate a pulse the size of one dest_clk period in the
      -- destination clock domain. When RST_USED = 1, pulse transfers will not be
      -- guaranteed while src_rst and/or dest_rst are asserted.
      dest_rst => not rst150_n, -- 1-bit input: Destination clock.
      src_rst  => not rst25_n -- 1-bit input: optional; required when RST_USED = 1
    );

    pulse_train2_inst : entity work.pulse_train
      generic map(
        CYCLES   => 1250000,
        INVERTED => '1'
      )
      port map
      (
        clk         => clkrx,
        en          => '1',
        trigger_in  => ack,
        trigger_out => led(3)
      );
    pulse_train3_inst : entity work.pulse_train
      generic map(
        CYCLES   => 1250000,
        INVERTED => '1'
      )
      port map
      (
        clk         => clk25,
        en          => '1',
        trigger_in  => send_trig,
        trigger_out => led(2)
      );
    pulse_train_inst : entity work.pulse_train
      generic map(
        CYCLES   => 1250000,
        INVERTED => '1'
      )
      port map
      (
        clk         => clk25,
        en          => '1',
        trigger_in  => send_trig,
        trigger_out => DATA_ACK
      );

    process (clkrx)
    begin
      if rising_edge(clkrx) then
        send_trig3 <= send_trig2;
        if send_trig2 = '1' or send_trig3 = '1' then
          s_client_tx_tdata  <= x"AA" & ADDRESS & dac_data(0) & dac_data(1) & dac_data(2) & dac_data(3);
          s_client_tx_tuser  <= (others => '0');
          s_client_tx_tuser(1)  <= not send_trig3;
          s_client_tx_tkeep  <= (others => '1');
          s_client_tx_tlast  <= send_trig3;
          s_client_tx_tvalid <= '1';
        else
          s_client_tx_tdata  <= (others => '0');
          s_client_tx_tuser  <= (others => '0');
          s_client_tx_tkeep  <= (others => '1');
          s_client_tx_tlast  <= '0';
          s_client_tx_tvalid <= '0';
        end if;
      end if;
    end process;

    rst_fsm : entity work.phy_eth_reset_fsm
      port map
      (
        clk         => clk125,
        rst_n       => rst25_n,
        phy_init_n  => Eth_init,
        mmcm_locked => locked,
        link_locked => link_status,
        phy_rst_n   => ETH_RST_N,
        eth_reset_n => eth_reset_n
      );
    ethrst2_inst : xpm_cdc_async_rst
    generic map(
      DEST_SYNC_FF    => 4, -- DECIMAL; range: 2-10
      INIT_SYNC_FF    => 0, -- DECIMAL; 0=disable simulation init values, 1=enable simulation init values
      RST_ACTIVE_HIGH => 0 -- DECIMAL; 0=active low reset, 1=active high reset
    )
    port map
    (
      dest_arst => eth_reset_sn, -- 1-bit output: src_arst asynchronous reset signal synchronized to destination
      -- clock domain. This output is registered. NOTE: Signal asserts asynchronously
      -- but deasserts synchronously to dest_clk. Width of the reset signal is at least
      -- (DEST_SYNC_FF*dest_clk) period.

      dest_clk => clkrx, -- 1-bit input: Destination clock.
      src_arst => eth_reset_n -- 1-bit input: Source asynchronous reset signal.
    );
    rst2_inst : xpm_cdc_async_rst
    generic map(
      DEST_SYNC_FF    => 4, -- DECIMAL; range: 2-10
      INIT_SYNC_FF    => 0, -- DECIMAL; 0=disable simulation init values, 1=enable simulation init values
      RST_ACTIVE_HIGH => 0 -- DECIMAL; 0=active low reset, 1=active high reset
    )
    port map
    (
      dest_arst => rst25_n, -- 1-bit output: src_arst asynchronous reset signal synchronized to destination
      -- clock domain. This output is registered. NOTE: Signal asserts asynchronously
      -- but deasserts synchronously to dest_clk. Width of the reset signal is at least
      -- (DEST_SYNC_FF*dest_clk) period.

      dest_clk => clk25, -- 1-bit input: Destination clock.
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
    --ETH_RST_N    <= locked;

    clk2_inst : BUFG
    port map
    (
      O => clk2, -- 1-bit output: Clock output
      I => clk2b -- 1-bit input: Clock input
    );
    clk125_inst : BUFG
    port map
    (
      O => clk125, -- 1-bit output: Clock output
      I => clk125b -- 1-bit input: Clock input
    );
    BUFG200s_inst : BUFG
    port map
    (
      O => clk125s, -- 1-bit output: Clock output
      I => clk125sb -- 1-bit input: Clock input
    );
    clk24_inst : BUFG
    port map
    (
      O => clk25, -- 1-bit output: Clock output
      I => clk25b -- 1-bit input: Clock input
    );
    BUFG200_inst : BUFG
    port map
    (
      O => clk200, -- 1-bit output: Clock output
      I => clk200b -- 1-bit input: Clock input
    );
    BUFG_inst : BUFG
    port map
    (
      O => clkfbb, -- 1-bit output: Clock output
      I => clkfb -- 1-bit input: Clock input
    );
    BUFG50_inst : BUFG
    port map
    (
      O => clk50, -- 1-bit output: Clock output
      I => CLK50_R -- 1-bit input: Clock input
    );

    --  mdio_MDIO_iobuf : component IOBUF
    --    port map
    --    (
    --      I  => MDIO_mdio_o,
    --      IO => ETH_MDIO,
    --      O  => MDIO_mdio_i,
    --      T  => MDIO_mdio_t
    --    );

  end rtl;
