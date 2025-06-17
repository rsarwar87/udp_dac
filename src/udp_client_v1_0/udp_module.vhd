--------------------------------------------------------------------------------
-- Title       : RTDI UDP stack ieee compatible wrapper
-- Project     : UKAEA
--------------------------------------------------------------------------------
-- File        : RtdnUdpStackApp.vhd
-- Author      : Blaz Kelbl, Cosylab <blaz.kelbl@cosylab.com>
-- Company     : Cosylab
-- Created     : Thu Nov 21 12:13:43 2024
-- Last update : Wed Jan 15 09:54:20 2025
-- Platform    : Xilinx FPGAs
-- Standard    : <VHDL-2002>
--------------------------------------------------------------------------------
-- Description: 
--------------------------------------------------------------------------------
-- Revisions:  Revisions and documentation are controlled by
-- the revision control system (RCS). 
-------------------------------------------------------------------------------

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

library surf;
use surf.StdRtlPkg.all;
use surf.AxiLitePkg.all;
use surf.AxiStreamPkg.all;
use surf.SsiPkg.all;
use surf.EthMacPkg.all;

--! top level udp wrapper, implements resizing of axis stream
--! {reg: [
--!    { "name": "1",   "bits": 8, "attr": "RO" },
--!    {  "name": "len", "bits": 8, "attr": "RO" },
--!     { "name": "DAC0-ch0",   "bits": 16, "attr": "RO", "type": 4 },
--!     { "name": "DAC0-ch1",   "bits": 16, "attr": "RO", "type": 4 },
--!     { "name": "DAC0-ch2",   "bits": 16, "attr": "RO", "type": 4 },
--!     { "name": "DAC0-ch3",   "bits": 16, "attr": "RO", "type": 4 },
--!     { "name": "DAC1-ch0",   "bits": 16, "attr": "RO", "type": 3 },
--!]}
entity udp_module is
  generic (
    SIMULATION_G   : boolean  := false;
    SERVER_EN_G    : boolean  := true; --! enable server
    SERVER_PORTS_G : positive := 32101; --! server port, locked to only supports one port
    -- UDP Client Generics
    CLIENT_EN_G     : boolean  := false; --! client enable
    CLIENT_PORTS_G  : positive := 32100; --! client port, locked to only one port
    CLIENT_ARP_EN_G : boolean  := true; --! legacy generic, unused presently

    CLIENT_TX_WIDTH_BYTES      : positive := 16; --! size of the client TX axis stream 
    CLIENT_RX_WIDTH_BYTES      : positive := 16; --! size of the client TX axis stream
    SERVER_TX_WIDTH_BYTES      : positive := 16; --! size of the client TX axis stream
    SERVER_RX_WIDTH_BYTES      : positive := 16; --! size of the client TX axis stream
    USE_STATIC_REMOTE_CONFIG_G : boolean  := false; --! using static port
    USE_STATIC_LOCAL_CONFIG_G  : boolean  := false --! using static port
  );
  port (
    -- CLIENT AXI-Stream Interface
    --! @virtualbus s_client_tx @dir in
    s_client_tx_tdata  : in std_logic_vector(CLIENT_TX_WIDTH_BYTES * 8 - 1 downto 0);
    s_client_tx_tuser  : in std_logic_vector(1 downto 0);
    s_client_tx_tkeep  : in std_logic_vector(CLIENT_TX_WIDTH_BYTES - 1 downto 0);
    s_client_tx_tlast  : in std_logic;
    s_client_tx_tvalid : in std_logic;
    s_client_tx_tready : out std_logic;
    --! @end

    --! @virtualbus m_client_rx @dir out
    m_client_rx_tdata  : out std_logic_vector(CLIENT_RX_WIDTH_BYTES * 8 - 1 downto 0);
    m_client_rx_tuser  : out std_logic_vector(1 downto 0);
    m_client_rx_tkeep  : out std_logic_vector(CLIENT_RX_WIDTH_BYTES - 1 downto 0);
    m_client_rx_tlast  : out std_logic;
    m_client_rx_tvalid : out std_logic;
    m_client_rx_tready : in std_logic;
    --! @end

    --! @virtualbus s_server_tx @dir in
    s_server_tx_tdata  : in std_logic_vector(SERVER_TX_WIDTH_BYTES * 8 - 1 downto 0);
    s_server_tx_tuser  : in std_logic_vector(1 downto 0);
    s_server_tx_tkeep  : in std_logic_vector(SERVER_TX_WIDTH_BYTES - 1 downto 0);
    s_server_tx_tlast  : in std_logic;
    s_server_tx_tvalid : in std_logic;
    s_server_tx_tready : out std_logic;
    --! @end

    --! @virtualbus m_server_rx @dir out
    m_server_rx_tdata  : out std_logic_vector(SERVER_RX_WIDTH_BYTES * 8 - 1 downto 0);
    m_server_rx_tuser  : out std_logic_vector(1 downto 0);
    m_server_rx_tkeep  : out std_logic_vector(SERVER_RX_WIDTH_BYTES - 1 downto 0);
    m_server_rx_tlast  : out std_logic;
    m_server_rx_tvalid : out std_logic;
    m_server_rx_tready : in std_logic;
    --! @end

    -- MAC AXI tream Interface
    --! @virtualbus m_mac_tx @dir out
    m_intf_tx_tdata  : out std_logic_vector(127 downto 0);
    m_intf_tx_tuser  : out std_logic_vector(1 downto 0);
    m_intf_tx_tkeep  : out std_logic_vector(15 downto 0);
    m_intf_tx_tlast  : out std_logic;
    m_intf_tx_tvalid : out std_logic;
    m_intf_tx_tready : in std_logic;
    --! @end

    --! @virtualbus s_mac_rx @dir in
    s_intf_rx_tdata  : in std_logic_vector(127 downto 0);
    s_intf_rx_tuser  : in std_logic_vector(1 downto 0);
    s_intf_rx_tkeep  : in std_logic_vector(15 downto 0);
    s_intf_rx_tlast  : in std_logic;
    s_intf_rx_tvalid : in std_logic;
    s_intf_rx_tready : out std_logic;
    --! @end
    -- Static configuration (dma clock domain)
    local_mac     : in std_logic_vector(47 downto 0);
    local_ip      : in std_logic_vector(31 downto 0);
    local_mac_out : out std_logic_vector(47 downto 0);
    local_ip_out  : out std_logic_vector(31 downto 0);

    remote_port : in std_logic_vector(15 downto 0);
    remote_ip   : in std_logic_vector(31 downto 0);
    remote_mac  : in std_logic_vector(47 downto 0);

    -- AXI-Lite and AXI-Stream clk
    axi_clk : in std_logic;
    axi_rst : in std_logic

  );
end udp_module;
architecture wrapper of udp_module is

  constant TPD_G : time := 1 ns;

  -- https://adaptivesupport.amd.com/s/article/58038?language=en_US
  -- REAL type Generics are not supported in Vivado IP Packager. 
  -- A request to add support for them has been logged, but it has not yet been scheduled.
  constant CLK_FREQUENCY_G : real := 125000000.0;

  signal re_clientRxAxisMaster : AxiStreamMasterType; -- data to be transmitted
  signal re_clientRxAxisSlave  : AxiStreamSlaveType; -- AXI-Stream ready
  signal re_clientTxAxisMaster : AxiStreamMasterType; -- data to be transmitted
  signal re_clientTxAxisSlave  : AxiStreamSlaveType; -- AXI-Stream ready
  signal re_serverRxAxisMaster : AxiStreamMasterType; -- data to be transmitted
  signal re_serverRxAxisSlave  : AxiStreamSlaveType; -- AXI-Stream ready
  signal re_serverTxAxisMaster : AxiStreamMasterType; -- data to be transmitted
  signal re_serverTxAxisSlave  : AxiStreamSlaveType; -- AXI-Stream ready

  signal serverRxAxisMaster : AxiStreamMasterType; -- data to be transmitted
  signal serverRxAxisSlave  : AxiStreamSlaveType; -- AXI-Stream ready
  signal serverTxAxisMaster : AxiStreamMasterType; -- received data
  signal serverTxAxisSlave  : AxiStreamSlaveType; -- AXI-Stream ready
  signal clientRxAxisMaster : AxiStreamMasterType; -- data to be transmitted
  signal clientRxAxisSlave  : AxiStreamSlaveType; -- AXI-Stream ready
  signal clientTxAxisMaster : AxiStreamMasterType; -- received data
  signal clientTxAxisSlave  : AxiStreamSlaveType; -- AXI-Stream ready

  signal intfTxAxisMaster : AxiStreamMasterType; -- IPv4 frames to be transmitted
  signal intfTxAxisSlave  : AxiStreamSlaveType; -- AXI-Stream ready
  signal intfRxAxisMaster : AxiStreamMasterType; -- received IPv4 frames 
  signal intfRxAxisSlave  : AxiStreamSlaveType; -- AXI-Stream ready

  -- AXI-Lite Interface
  signal axilReadMaster  : AxiLiteReadMasterType; -- AXI-LITE configuration port
  signal axilReadSlave   : AxiLiteReadSlaveType; -- AXI-LITE configuration port
  signal axilWriteMaster : AxiLiteWriteMasterType; -- AXI-LITE configuration port
  signal axilWriteSlave  : AxiLiteWriteSlaveType; -- AXI-LITE configuration port

  -- AXI-Lite Interface
  -- Write Address Channel
  signal s_axi_lite_awvalid : std_logic                     := '0'; -- Write address valid
  signal s_axi_lite_awready : std_logic                     := '0'; -- Write address ready
  signal s_axi_lite_awaddr  : std_logic_vector(31 downto 0) := (others => '0'); -- Write address (32-bit example)
  signal s_axi_lite_awprot  : std_logic_vector(2 downto 0)  := (others => '0'); -- Protection type (3-bit)

  -- Write Data Channel
  signal s_axi_lite_wvalid : std_logic                     := '0'; -- Write data valid
  signal s_axi_lite_wready : std_logic                     := '0'; -- Write data ready
  signal s_axi_lite_wdata  : std_logic_vector(31 downto 0) := (others => '0'); -- Write data (32-bit example)
  signal s_axi_lite_wstrb  : std_logic_vector(3 downto 0)  := (others => '0'); -- Write strobes (4-bit for byte enables)

  -- Write Response Channel
  signal s_axi_lite_bvalid : std_logic                    := '0'; -- Write response valid
  signal s_axi_lite_bready : std_logic                    := '0'; -- Write response ready
  signal s_axi_lite_bresp  : std_logic_vector(1 downto 0) := (others => '0'); -- Write response (2-bit)

  -- Read Address Channel
  signal s_axi_lite_arvalid : std_logic                     := '0'; -- Read address valid
  signal s_axi_lite_arready : std_logic                     := '0'; -- Read address ready
  signal s_axi_lite_araddr  : std_logic_vector(31 downto 0) := (others => '0'); -- Read address (32-bit example)
  signal s_axi_lite_arprot  : std_logic_vector(2 downto 0)  := (others => '0'); -- Protection type (3-bit)

  -- Read Data Channel
  signal s_axi_lite_rvalid : std_logic                     := '0'; -- Read data valid
  signal s_axi_lite_rready : std_logic                     := '0'; -- Read data ready
  signal s_axi_lite_rdata  : std_logic_vector(31 downto 0) := (others => '0'); -- Read data (32-bit example)
  signal s_axi_lite_rresp  : std_logic_vector(1 downto 0)  := (others => '0'); -- Read response (2-bit)

  constant AXI_STREAM_SERVER_TX_C : AxiStreamConfigType := (
  -- TDEST_INTERLEAVE_C => true,
  TSTRB_EN_C    => false,
  TDATA_BYTES_C => SERVER_TX_WIDTH_BYTES,
  TDEST_BITS_C  => 4,
  TID_BITS_C    => 0,
  TKEEP_MODE_C  => TKEEP_NORMAL_C,
  TUSER_BITS_C  => 4,
  TUSER_MODE_C  => TUSER_NORMAL_C);
  constant AXI_STREAM_SERVER_RX_C : AxiStreamConfigType := (
  -- TDEST_INTERLEAVE_C => true,
  TSTRB_EN_C    => false,
  TDATA_BYTES_C => SERVER_RX_WIDTH_BYTES,
  TDEST_BITS_C  => 4,
  TID_BITS_C    => 0,
  TKEEP_MODE_C  => TKEEP_NORMAL_C,
  TUSER_BITS_C  => 4,
  TUSER_MODE_C  => TUSER_NORMAL_C);
  constant AXI_STREAM_CLIENT_RX_C : AxiStreamConfigType := (
  -- TDEST_INTERLEAVE_C => true,
  TSTRB_EN_C    => false,
  TDATA_BYTES_C => CLIENT_RX_WIDTH_BYTES,
  TDEST_BITS_C  => 4,
  TID_BITS_C    => 0,
  TKEEP_MODE_C  => TKEEP_NORMAL_C,
  TUSER_BITS_C  => 4,
  TUSER_MODE_C  => TUSER_NORMAL_C);
  constant AXI_STREAM_CLIENT_TX_C : AxiStreamConfigType := (
  -- TDEST_INTERLEAVE_C => true,
  TSTRB_EN_C    => false,
  TDATA_BYTES_C => CLIENT_TX_WIDTH_BYTES,
  TDEST_BITS_C  => 4,
  TID_BITS_C    => 0,
  TKEEP_MODE_C  => TKEEP_NORMAL_C,
  TUSER_BITS_C  => 4,
  TUSER_MODE_C  => TUSER_NORMAL_C);
begin

  --! init surf ip, wrapper to surf wrapper
  u_RTDI_SURF : entity work.UdpSurf
    generic map(
      TPD_G           => TPD_G,
      CLK_FREQUENCY_G => CLK_FREQUENCY_G,
      SIMULATION_G    => SIMULATION_G,
      SERVER_EN_G     => SERVER_EN_G,
      SERVER_PORTS_G  => SERVER_PORTS_G,
      -- UDP Client Generics
      CLIENT_EN_G     => CLIENT_EN_G,
      CLIENT_PORTS_G  => CLIENT_PORTS_G,
      CLIENT_ARP_EN_G => CLIENT_ARP_EN_G,

      USE_STATIC_REMOTE_CONFIG_G => USE_STATIC_REMOTE_CONFIG_G,
      USE_STATIC_LOCAL_CONFIG_G  => USE_STATIC_LOCAL_CONFIG_G
    )
    port map
    (
      clientRxAxisMaster => clientRxAxisMaster,
      clientRxAxisSlave  => clientRxAxisSlave,
      clientTxAxisMaster => clientTxAxisMaster,
      clientTxAxisSlave  => clientTxAxisSlave,

      serverRxAxisMaster => serverRxAxisMaster,
      serverRxAxisSlave  => serverRxAxisSlave,
      serverTxAxisMaster => serverTxAxisMaster,
      serverTxAxisSlave  => serverTxAxisSlave,

      intfTxAxisMaster => intfTxAxisMaster,
      intfTxAxisSlave  => intfTxAxisSlave,
      intfRxAxisMaster => intfRxAxisMaster,
      intfRxAxisSlave  => intfRxAxisSlave,

      axilReadMaster  => axilReadMaster,
      axilReadSlave   => axilReadSlave,
      axilWriteMaster => axilWriteMaster,
      axilWriteSlave  => axilWriteSlave,

      localMac    => local_mac,
      localIp     => local_ip,
      localMacOut => local_mac_out,
      localIpOut  => local_ip_out,

      remotePort => remote_port,
      remoteIp   => remote_ip,
      remoteMac  => remote_mac,

      axiClk => axi_clk,
      axiRst => not axi_rst
    );

  
  --! Server RX axis stream resize
  SRXResize_inst : entity surf.AxiStreamResize
    generic map(
      MASTER_AXI_CONFIG_G => AXI_STREAM_SERVER_RX_C,
      SLAVE_AXI_CONFIG_G  => AXI_STREAM_CONFIG_INIT_C
    )
    port map
    (

      sAxisMaster => serverRxAxisMaster,
      sAxisSlave  => serverRxAxisSlave,

      -- Master Port
      mAxisMaster => re_serverRxAxisMaster,
      mAxisSlave  => re_serverRxAxisSlave,

      axisClk => axi_clk,
      axisRst => not axi_rst
    );
  --! Server TX axis stream resize
  STXResize_inst : entity surf.AxiStreamResize
    generic map(
      MASTER_AXI_CONFIG_G => AXI_STREAM_CONFIG_INIT_C,
      SLAVE_AXI_CONFIG_G  => AXI_STREAM_SERVER_TX_C
    )
    port map
    (

      sAxisMaster => re_serverTxAxisMaster,
      sAxisSlave  => re_serverTxAxisSlave,

      -- Master Port
      mAxisMaster => serverTxAxisMaster,
      mAxisSlave  => serverTxAxisSlave,

      axisClk => axi_clk,
      axisRst => not axi_rst
    );
  --! Client TX axis stream resize
  CRXResize_inst : entity surf.AxiStreamResize
    generic map(
      MASTER_AXI_CONFIG_G => AXI_STREAM_CLIENT_RX_C,
      SLAVE_AXI_CONFIG_G  => AXI_STREAM_CONFIG_INIT_C
    )
    port map
    (

      sAxisMaster => clientRxAxisMaster,
      sAxisSlave  => clientRxAxisSlave,

      -- Master Port
      mAxisMaster => re_clientRxAxisMaster,
      mAxisSlave  => re_clientRxAxisSlave,

      axisClk => axi_clk,
      axisRst => not axi_rst
    );
  --! Client RX axis stream resize
  CTXResize_inst : entity surf.AxiStreamResize
    generic map(
      MASTER_AXI_CONFIG_G => AXI_STREAM_CONFIG_INIT_C,
      SLAVE_AXI_CONFIG_G  => AXI_STREAM_CLIENT_TX_C
    )
    port map
    (

      sAxisMaster => re_clientTxAxisMaster,
      sAxisSlave  => re_clientTxAxisSlave,

      -- Master Port
      mAxisMaster => clientTxAxisMaster,
      mAxisSlave  => clientTxAxisSlave,

      axisClk => axi_clk,
      axisRst => not axi_rst
    );
  -- Wire Surf axi-lite and axi-stream records to individual 
  -- APP <-> RTDI --
  re_serverTxAxisMaster.tdata(s_server_tx_tdata'range) <= s_server_tx_tdata;
  re_serverTxAxisMaster.tuser(s_server_tx_tuser'range) <= s_server_tx_tuser;
  re_serverTxAxisMaster.tkeep(s_server_tx_tkeep'range) <= s_server_tx_tkeep;
  re_serverTxAxisMaster.tlast                          <= s_server_tx_tlast;
  re_serverTxAxisMaster.tvalid                         <= s_server_tx_tvalid;
  s_server_tx_tready                                   <= re_serverTxAxisSlave.tready;

  m_server_rx_tdata           <= re_serverRxAxisMaster.tdata(m_server_rx_tdata'range);
  m_server_rx_tuser           <= re_serverRxAxisMaster.tuser(m_server_rx_tuser'range);
  m_server_rx_tkeep           <= re_serverRxAxisMaster.tkeep(m_server_rx_tkeep'range);
  m_server_rx_tlast           <= re_serverRxAxisMaster.tlast;
  m_server_rx_tvalid          <= re_serverRxAxisMaster.tvalid;
  re_serverRxAxisSlave.tready <= m_server_rx_tready;

  re_clientTxAxisMaster.tdata(s_client_tx_tdata'range) <= s_client_tx_tdata;
  re_clientTxAxisMaster.tuser(s_client_tx_tuser'range) <= s_client_tx_tuser;
  re_clientTxAxisMaster.tkeep(s_client_tx_tkeep'range) <= s_client_tx_tkeep;
  re_clientTxAxisMaster.tlast                          <= s_client_tx_tlast;
  re_clientTxAxisMaster.tvalid                         <= s_client_tx_tvalid;
  s_client_tx_tready                                   <= re_clientTxAxisSlave.tready;

  m_client_rx_tdata           <= re_clientRxAxisMaster.tdata(m_client_rx_tdata'range);
  m_client_rx_tuser           <= re_clientRxAxisMaster.tuser(m_client_rx_tuser'range);
  m_client_rx_tkeep           <= re_clientRxAxisMaster.tkeep(m_client_rx_tkeep'range);
  m_client_rx_tlast           <= re_clientRxAxisMaster.tlast;
  m_client_rx_tvalid          <= re_clientRxAxisMaster.tvalid;
  re_clientRxAxisSlave.tready <= m_client_rx_tready;

  -- RTDI <-> MAC --
  m_intf_tx_tdata        <= intfTxAxisMaster.tdata(m_intf_tx_tdata'range);
  m_intf_tx_tuser        <= intfTxAxisMaster.tuser(m_intf_tx_tuser'range);
  m_intf_tx_tkeep        <= intfTxAxisMaster.tkeep(m_intf_tx_tkeep'range);
  m_intf_tx_tlast        <= intfTxAxisMaster.tlast;
  m_intf_tx_tvalid       <= intfTxAxisMaster.tvalid;
  intfTxAxisSlave.tready <= m_intf_tx_tready;

  intfRxAxisMaster.tdata(s_intf_rx_tdata'range) <= s_intf_rx_tdata;
  intfRxAxisMaster.tuser(s_intf_rx_tuser'range) <= s_intf_rx_tuser;
  intfRxAxisMaster.tkeep(s_intf_rx_tkeep'range) <= s_intf_rx_tkeep;
  intfRxAxisMaster.tlast                        <= s_intf_rx_tlast;
  intfRxAxisMaster.tvalid                       <= s_intf_rx_tvalid;
  s_intf_rx_tready                              <= intfRxAxisSlave.tready;
  -- control AXI-Lite interface
  axilWriteMaster.awvalid <= s_axi_lite_awvalid;
  axilWriteMaster.awaddr  <= s_axi_lite_awaddr;
  axilWriteMaster.awprot  <= s_axi_lite_awprot;
  s_axi_lite_awready      <= axilWriteSlave.awready;

  -- Write Data Channel
  axilWriteMaster.wvalid <= s_axi_lite_wvalid;
  axilWriteMaster.wdata  <= s_axi_lite_wdata;
  axilWriteMaster.wstrb  <= s_axi_lite_wstrb;
  s_axi_lite_wready      <= axilWriteSlave.wready;

  -- Write Response Channel
  axilWriteMaster.bready <= s_axi_lite_bready;
  s_axi_lite_bvalid      <= axilWriteSlave.bvalid;
  s_axi_lite_bresp       <= axilWriteSlave.bresp;

  -- Read Address Channel
  axilReadMaster.arvalid <= s_axi_lite_arvalid;
  axilReadMaster.araddr  <= s_axi_lite_araddr;
  axilReadMaster.arprot  <= s_axi_lite_arprot;
  s_axi_lite_arready     <= axilReadSlave.arready;

  -- Read Data Channel
  axilReadMaster.rready <= s_axi_lite_rready;
  s_axi_lite_rvalid     <= axilReadSlave.rvalid;
  s_axi_lite_rdata      <= axilReadSlave.rdata;
  s_axi_lite_rresp      <= axilReadSlave.rresp;

end wrapper;
