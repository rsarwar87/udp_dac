--------------------------------------------------------------------------------
-- Title       : RTDI UDP stack
-- Project     : UKAEA
--------------------------------------------------------------------------------
-- File        : RtdnUdpStackApp.vhd
-- Author      : Blaz Kelbl, Cosylab <blaz.kelbl@cosylab.com>
-- Company     : Cosylab
-- Created     : Thu Nov 21 12:13:43 2024
-- Last update : Tue Jan 14 11:45:07 2025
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
use surf.AxiStreamPkg.all;
use surf.AxiLitePkg.all;
use surf.SsiPkg.all;
use surf.EthMacPkg.all;

entity UdpClientSurf is
   generic (
      TPD_G                      : time     := 1 ns;
      CLK_FREQUENCY_G            : real     := 125.0E+6;
      SIMULATION_G               : boolean  := false;
      
      
      SERVER_EN_G         : boolean               := true;
      SERVER_PORTS_G      : positive              := 32101;
      -- UDP Client Generics
      CLIENT_EN_G         : boolean               := false;
      CLIENT_PORTS_G      : positive              := 32100;
      CLIENT_ARP_EN_G     : boolean               := true;
      
      USE_STATIC_REMOTE_CONFIG_G : boolean  := false;
      USE_STATIC_LOCAL_CONFIG_G  : boolean  := false
   );
   port (

      -- AXI-Stream Interface
      serverRxAxisMaster : out AxiStreamMasterType; -- data to be transmitted
      serverRxAxisSlave  : in  AxiStreamSlaveType;  -- AXI-Stream ready
      serverTxAxisMaster : in  AxiStreamMasterType; -- received data
      serverTxAxisSlave  : out AxiStreamSlaveType;  -- AXI-Stream ready

      clientRxAxisMaster : out AxiStreamMasterType; -- data to be transmitted
      clientRxAxisSlave  : in  AxiStreamSlaveType;  -- AXI-Stream ready
      clientTxAxisMaster : in  AxiStreamMasterType; -- received data
      clientTxAxisSlave  : out AxiStreamSlaveType;  -- AXI-Stream ready

      intfTxAxisMaster : out AxiStreamMasterType;
      intfTxAxisSlave  : in  AxiStreamSlaveType;
      intfRxAxisMaster : in  AxiStreamMasterType;
      intfRxAxisSlave  : out AxiStreamSlaveType;

      -- AXI-Lite Interface
      axilReadMaster  : in  AxiLiteReadMasterType;  -- AXI-LITE configuration port
      axilReadSlave   : out AxiLiteReadSlaveType;   -- AXI-LITE configuration port
      axilWriteMaster : in  AxiLiteWriteMasterType; -- AXI-LITE configuration port
      axilWriteSlave  : out AxiLiteWriteSlaveType;  -- AXI-LITE configuration port

      -- Static configuration
      localMac : in  slv(47 downto 0);
      localIp  : in  slv(31 downto 0);
      localMacOut  : out slv(47 downto 0);
      localIpOut   : out slv(31 downto 0);

      remotePort : in slv(15 downto 0);
      remoteIp   : in slv(31 downto 0);
      remoteMac  : in slv(47 downto 0);

      -- AXI register access clock
      axiClk : in sl;
      axiRst : in sl

   );
end UdpClientSurf;

architecture mapping of UdpClientSurf is

   signal internalSoftMac : slv(47 downto 0);
   signal internalSoftIp  : slv(31 downto 0);
   signal selectedLocalMac : slv(47 downto 0);
   signal selectedLocalIp  : slv(31 downto 0);

begin

   ------------------------------------
   -- IPv4/ARP/UDP/DHCP Ethernet Layers
   ------------------------------------
   U_UDP : entity work.UdpEngineWrapperCustom
      generic map (
         -- Simulation Generics
         TPD_G => TPD_G,

         -- UDP Server Generics
         SERVER_EN_G        => SERVER_EN_G        ,
         SERVER_SIZE_G      => 1      ,
         SERVER_PORTS_G     => (0 => SERVER_PORTS_G)     ,

         -- UDP Client Generics
         CLIENT_EN_G         => CLIENT_EN_G, -- UDP Client only
         CLIENT_SIZE_G       => 1,
         CLIENT_PORTS_G      => (0 => CLIENT_PORTS_G),
         CLIENT_EXT_CONFIG_G => USE_STATIC_REMOTE_CONFIG_G,
         CLIENT_ARP_EN_G     => CLIENT_ARP_EN_G,

         -- General IPv4/ARP/DHCP Generics
         DHCP_G         => false,
         CLK_FREQ_G     => CLK_FREQUENCY_G,
         COMM_TIMEOUT_G => 10 -- Timeout used for ARP and DHCP
      )
      port map (
         -- Local Configurations
         localMac => localMac,
         localIp  => localIp,
         softMac  => internalSoftMac,
         softIp   => internalSoftIp,
         --
         clientRemotePort(0) => remotePort,
         clientRemoteIp(0)   => remoteIp,
         clientRemoteMacE(0) => remoteMac,
         -- Interface to Ethernet Media Access Controller (MAC)
         obMacMaster => intfRxAxisMaster,
         obMacSlave  => intfRxAxisSlave,
         ibMacMaster => intfTxAxisMaster,
         ibMacSlave  => intfTxAxisSlave,
         -- Interface to UDP Client engine(s)
         obServerMasters(0) => serverRxAxisMaster,
         obServerSlaves(0)  => serverRxAxisSlave,
         ibServerMasters(0) => serverTxAxisMaster,
         ibServerSlaves(0)  => serverTxAxisSlave,
         obClientMasters(0) => clientRxAxisMaster,
         obClientSlaves(0)  => clientRxAxisSlave,
         ibClientMasters(0) => clientTxAxisMaster,
         ibClientSlaves(0)  => clientTxAxisSlave,
         -- AXI-Lite Interface
         axilReadMaster  => axilReadMaster,
         axilReadSlave   => axilReadSlave,
         axilWriteMaster => axilWriteMaster,
         axilWriteSlave  => axilWriteSlave,

         -- -- Clock and Reset
         clk => axiClk,
         rst => axiRst
      );

   GEN_USE_STATIC_LOCAL_ADDRESS : if USE_STATIC_LOCAL_CONFIG_G = true generate
      selectedLocalMac <= localMac;
      selectedLocalIp  <= localIp;
   end generate;

   GEN_USE_DYNAMIC_LOCAL_ADDRESS : if USE_STATIC_LOCAL_CONFIG_G = false generate
      selectedLocalMac <= internalSoftMac;
      selectedLocalIp  <= internalSoftIp;
   end generate;

   localMacOut <= selectedLocalMac;
   localIpOut  <= selectedLocalIp;
end mapping;
