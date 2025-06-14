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

entity udp_client is
  generic (
    SIMULATION_G   : boolean  := false;
    SERVER_EN_G    : boolean  := true;
    SERVER_PORTS_G : positive := 32101;
    -- UDP Client Generics
    CLIENT_EN_G     : boolean  := false;
    CLIENT_PORTS_G  : positive := 32100;
    CLIENT_ARP_EN_G : boolean  := true;

    RX_WIDTH_BYTES             : positive := 16;
    USE_STATIC_REMOTE_CONFIG_G : boolean  := false;
    USE_STATIC_LOCAL_CONFIG_G  : boolean  := false
  );
  port (
    -- CLIENT AXI-Stream Interface
    s_core_tx_tdata  : in std_logic_vector(127 downto 0);
    s_core_tx_tuser  : in std_logic_vector(1 downto 0);
    s_core_tx_tkeep  : in std_logic_vector(15 downto 0);
    s_core_tx_tlast  : in std_logic;
    s_core_tx_tvalid : in std_logic;
    s_core_tx_tready : out std_logic;

    m_core_rx_tdata  : out std_logic_vector(RX_WIDTH_BYTES * 8 - 1 downto 0);
    m_core_rx_tuser  : out std_logic_vector(1 downto 0);
    m_core_rx_tkeep  : out std_logic_vector(RX_WIDTH_BYTES - 1 downto 0);
    m_core_rx_tlast  : out std_logic;
    m_core_rx_tvalid : out std_logic;
    m_core_rx_tready : in std_logic;

    -- MAC AXI tream Interface
    m_intf_tx_tdata  : out std_logic_vector(127 downto 0);
    m_intf_tx_tuser  : out std_logic_vector(1 downto 0);
    m_intf_tx_tkeep  : out std_logic_vector(15 downto 0);
    m_intf_tx_tlast  : out std_logic;
    m_intf_tx_tvalid : out std_logic;
    m_intf_tx_tready : in std_logic;

    s_intf_rx_tdata  : in std_logic_vector(127 downto 0);
    s_intf_rx_tuser  : in std_logic_vector(1 downto 0);
    s_intf_rx_tkeep  : in std_logic_vector(15 downto 0);
    s_intf_rx_tlast  : in std_logic;
    s_intf_rx_tvalid : in std_logic;
    s_intf_rx_tready : out std_logic;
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
end udp_client;
architecture wrapper of udp_client is

  constant TPD_G : time := 1 ns;

  -- https://adaptivesupport.amd.com/s/article/58038?language=en_US
  -- REAL type Generics are not supported in Vivado IP Packager. 
  -- A request to add support for them has been logged, but it has not yet been scheduled.
  constant CLK_FREQUENCY_G : real := 125000000.0;

  signal recoreRxAxisMaster : AxiStreamMasterType; -- data to be transmitted
  signal recoreRxAxisSlave  : AxiStreamSlaveType; -- AXI-Stream ready
  signal coreRxAxisMaster   : AxiStreamMasterType; -- data to be transmitted
  signal coreRxAxisSlave    : AxiStreamSlaveType; -- AXI-Stream ready
  signal coreTxAxisMaster   : AxiStreamMasterType; -- received data
  signal coreTxAxisSlave    : AxiStreamSlaveType; -- AXI-Stream ready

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

  constant AXI_STREAM_16_INIT_C : AxiStreamConfigType := (
  -- TDEST_INTERLEAVE_C => true,
  TSTRB_EN_C    => false,
  TDATA_BYTES_C => RX_WIDTH_BYTES,
  TDEST_BITS_C  => 4,
  TID_BITS_C    => 0,
  TKEEP_MODE_C  => TKEEP_NORMAL_C,
  TUSER_BITS_C  => 4,
  TUSER_MODE_C  => TUSER_NORMAL_C);
begin

  u_RTDI_SURF : entity work.UdpClientSurf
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
      coreRxAxisMaster => coreRxAxisMaster,
      coreRxAxisSlave  => coreRxAxisSlave,
      coreTxAxisMaster => coreTxAxisMaster,
      coreTxAxisSlave  => coreTxAxisSlave,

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

   AxiStreamResize_inst : entity surf.AxiStreamResize
     generic map(
       MASTER_AXI_CONFIG_G => AXI_STREAM_16_INIT_C ,
       SLAVE_AXI_CONFIG_G  => AXI_STREAM_CONFIG_INIT_C
     )
     port map
     (

       sAxisMaster => coreRxAxisMaster,
       sAxisSlave  => coreRxAxisSlave,

       -- Master Port
       mAxisMaster => recoreRxAxisMaster,
       mAxisSlave  => recoreRxAxisSlave,

       axisClk => axi_clk,
       axisRst => not axi_rst
     );
  -- Wire Surf axi-lite and axi-stream records to individual 
  -- APP <-> RTDI --
  coreTxAxisMaster.tdata(s_core_tx_tdata'range) <= s_core_tx_tdata;
  coreTxAxisMaster.tuser(s_core_tx_tuser'range) <= s_core_tx_tuser;
  coreTxAxisMaster.tkeep(s_core_tx_tkeep'range) <= s_core_tx_tkeep;
  coreTxAxisMaster.tlast                        <= s_core_tx_tlast;
  coreTxAxisMaster.tvalid                       <= s_core_tx_tvalid;
  s_core_tx_tready                              <= coreTxAxisSlave.tready;

  --m_core_rx_tdata        <= coreRxAxisMaster.tdata(m_core_rx_tdata'range);
  --m_core_rx_tuser        <= coreRxAxisMaster.tuser(m_core_rx_tuser'range);
  --m_core_rx_tkeep        <= coreRxAxisMaster.tkeep(m_core_rx_tkeep'range);
  --m_core_rx_tlast        <= coreRxAxisMaster.tlast;
  --m_core_rx_tvalid       <= coreRxAxisMaster.tvalid;
  --coreRxAxisSlave.tready <= m_core_rx_tready;

  m_core_rx_tdata          <= recoreRxAxisMaster.tdata(m_core_rx_tdata'range);
  m_core_rx_tuser          <= recoreRxAxisMaster.tuser(m_core_rx_tuser'range);
  m_core_rx_tkeep          <= recoreRxAxisMaster.tkeep(m_core_rx_tkeep'range);
  m_core_rx_tlast          <= recoreRxAxisMaster.tlast;
  m_core_rx_tvalid         <= recoreRxAxisMaster.tvalid;
  recoreRxAxisSlave.tready <= m_core_rx_tready;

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
