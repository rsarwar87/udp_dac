-------------------------------------------------------------------------------
-- Company    : SLAC National Accelerator Laboratory
-------------------------------------------------------------------------------
-- Description: Wrapper for UdpEngine
-------------------------------------------------------------------------------
-- This file is part of 'SLAC Firmware Standard Library'.
-- It is subject to the license terms in the LICENSE.txt file found in the
-- top-level directory of this distribution and at:
--    https://confluence.slac.stanford.edu/display/ppareg/LICENSE.html.
-- No part of 'SLAC Firmware Standard Library', including this file,
-- may be copied, modified, propagated, or distributed except according to
-- the terms contained in the LICENSE.txt file.
-------------------------------------------------------------------------------

--! inits surf ip4 and udp stack
library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;
use ieee.std_logic_arith.all;

library surf;
use surf.StdRtlPkg.all;
use surf.AxiLitePkg.all;
use surf.AxiStreamPkg.all;
use surf.EthMacPkg.all;

entity UdpEngineWrapperCustom is
  generic (
    -- Simulation Generics
    TPD_G : time := 1 ns;
    -- UDP Server Generics
    RST_POLARITY_G      : std_logic             := '1';
    SERVER_EN_G    : boolean       := true;
    SERVER_SIZE_G  : positive      := 1;
    SERVER_PORTS_G : PositiveArray := (0 => 8192);
    SERVER_EXT_CONFIG_G : boolean       := false;
    -- UDP Client Generics
    CLIENT_EN_G         : boolean       := true;
    CLIENT_SIZE_G       : positive      := 1;
    CLIENT_PORTS_G      : PositiveArray := (0 => 8193);
    CLIENT_EXT_CONFIG_G : boolean       := false;
    CLIENT_ARP_EN_G     : boolean       := true;
    -- General IPv4/IGMP/ICMP/ARP/DHCP Generics
    TX_FLOW_CTRL_G : boolean               := true; -- True: Blow off the UDP TX data if link down, False: Backpressure until TX link is up
    DHCP_G         : boolean               := false;
    IGMP_G         : boolean               := false;
    IGMP_GRP_SIZE  : positive range 1 to 8 := 1;
    IGMP_INIT_G    : Slv32Array            := (0 => x"0000_0000");
    CLK_FREQ_G     : real                  := 125000000.0; -- In units of Hz
    COMM_TIMEOUT_G : positive              := 30; -- In units of seconds, Client's Communication timeout before re-ARPing or DHCP discover/request
    TTL_G          : slv(7 downto 0)       := x"20"; -- IPv4's Time-To-Live (TTL)
    SYNTH_MODE_G   : string                := "inferred"); -- Synthesis mode for internal RAMs
  port (
    -- Local Configurations
    localMac : in slv(47 downto 0); --! big-Endian configuration
    localIp  : in slv(31 downto 0); --! big-Endian configuration
    softMac  : out slv(47 downto 0); --! big-Endian configuration
    softIp   : out slv(31 downto 0); --! big-Endian configuration
    -- Remote Configurations
    clientRemoteMacE : in Slv48Array(CLIENT_SIZE_G - 1 downto 0) := (others => X"0000_0000_0000"); --! remote config  big-Endian configuration
    clientRemotePort : in Slv16Array(CLIENT_SIZE_G - 1 downto 0) := (others => x"0000"); --! remote config  big-Endian configuration
    clientRemoteIp   : in Slv32Array(CLIENT_SIZE_G - 1 downto 0) := (others => x"00000000"); --! remote config  big-Endian configuration
    -- Interface to Ethernet Media Access Controller (MAC)
    obMacMaster : in AxiStreamMasterType; --! Interface to Ethernet Media Access Controller (MAC)
    obMacSlave  : out AxiStreamSlaveType; --! Interface to Ethernet Media Access Controller (MAC)
    ibMacMaster : out AxiStreamMasterType; --! Interface to Ethernet Media Access Controller (MAC)
    ibMacSlave  : in AxiStreamSlaveType; --! Interface to Ethernet Media Access Controller (MAC)
    -- Interface to UDP Server engine(s)
    obServerMasters : out AxiStreamMasterArray(SERVER_SIZE_G - 1 downto 0); --! UDP server Streams, array of size of number of ports, tData is big-Endian configuration
    obServerSlaves  : in AxiStreamSlaveArray(SERVER_SIZE_G - 1 downto 0)  := (others => AXI_STREAM_SLAVE_FORCE_C);--! UDP server Streams, array of size of number of ports, tData is big-Endian configuration
    ibServerMasters : in AxiStreamMasterArray(SERVER_SIZE_G - 1 downto 0) := (others => AXI_STREAM_MASTER_INIT_C);--! UDP server Streams, array of size of number of ports, tData is big-Endian configuration
    ibServerSlaves  : out AxiStreamSlaveArray(SERVER_SIZE_G - 1 downto 0); --  --! UDP server Streams, array of size of number of ports, tData is big-Endian configurationtData is big-Endian configuration
    -- Interface to UDP Client engine(s)
    obClientMasters : out AxiStreamMasterArray(CLIENT_SIZE_G - 1 downto 0); --! UDP client Streams, array of size of number of ports, tData is big-Endian configuration-  tData is big-Endian configuration
    obClientSlaves  : in AxiStreamSlaveArray(CLIENT_SIZE_G - 1 downto 0)  := (others => AXI_STREAM_SLAVE_FORCE_C);--! UDP client Streams, array of size of number of ports,
    ibClientMasters : in AxiStreamMasterArray(CLIENT_SIZE_G - 1 downto 0) := (others => AXI_STREAM_MASTER_INIT_C);--! UDP client Streams, array of size of number of ports,
    ibClientSlaves  : out AxiStreamSlaveArray(CLIENT_SIZE_G - 1 downto 0); --! UDP client Streams, array of size of number of ports,-  tData is big-Endian configuration
    -- AXI-Lite Interface
    axilReadMaster  : in AxiLiteReadMasterType := AXI_LITE_READ_MASTER_INIT_C; --! AXI-Lite Interface
    axilReadSlave   : out AxiLiteReadSlaveType; --! AXI-Lite Interface
    axilWriteMaster : in AxiLiteWriteMasterType := AXI_LITE_WRITE_MASTER_INIT_C; --! AXI-Lite Interface
    axilWriteSlave  : out AxiLiteWriteSlaveType; --! AXI-Lite Interface
    -- Clock and Reset
    clk : in sl; -- Eth clock
    rst : in sl);
end UdpEngineWrapperCustom;

architecture rtl of UdpEngineWrapperCustom is

  type RegType is record
    softMac          : slv(47 downto 0);
    softIp           : slv(31 downto 0);
    broadcastIp      : slv(31 downto 0);
    igmpIp           : Slv32Array(IGMP_GRP_SIZE - 1 downto 0);
    clientRemotePort : Slv16Array(CLIENT_SIZE_G - 1 downto 0);
    clientRemoteIp   : Slv32Array(CLIENT_SIZE_G - 1 downto 0);
    axilReadSlave    : AxiLiteReadSlaveType;
    axilWriteSlave   : AxiLiteWriteSlaveType;
  end record;

  constant REG_INIT_C : RegType := (
  softMac => (others => '0'),
  softIp => (others => '0'),
  broadcastIp => (others => '0'),
  igmpIp         => IGMP_INIT_G,
  clientRemotePort => (others => (others => '0')),
  clientRemoteIp => (others => (others => '0')),
  axilReadSlave  => AXI_LITE_READ_SLAVE_INIT_C,
  axilWriteSlave => AXI_LITE_WRITE_SLAVE_INIT_C);

  signal r   : RegType := REG_INIT_C;
  signal rin : RegType;

  signal arpReqMasters : AxiStreamMasterArray(CLIENT_SIZE_G - 1 downto 0);
  signal arpReqSlaves  : AxiStreamSlaveArray(CLIENT_SIZE_G - 1 downto 0);
  signal arpAckMasters : AxiStreamMasterArray(CLIENT_SIZE_G - 1 downto 0);
  signal arpAckSlaves  : AxiStreamSlaveArray(CLIENT_SIZE_G - 1 downto 0);

  signal ibUdpMaster : AxiStreamMasterType;
  signal ibUdpSlave  : AxiStreamSlaveType;
  signal obUdpMaster : AxiStreamMasterType;
  signal obUdpSlave  : AxiStreamSlaveType;

  signal serverRemotePort : Slv16Array(SERVER_SIZE_G - 1 downto 0);
  signal serverRemoteIp   : Slv32Array(SERVER_SIZE_G - 1 downto 0);
  signal dhcpIp           : slv(31 downto 0);


  attribute mark_debug                  : string;
  attribute MARK_DEBUG of dhcpIp, serverRemotePort, serverRemoteIp, r: signal is "TRUE";
begin

  ------------------
  --! IPv4/ICMP/ARP Engine
  ------------------
  IpV4Engine_Inst : entity surf.IpV4Engine
    generic map(
      TPD_G           => TPD_G,
         RST_POLARITY_G  => RST_POLARITY_G,
      PROTOCOL_SIZE_G => 1,
      PROTOCOL_G => (0 => UDP_C),
      CLIENT_SIZE_G   => CLIENT_SIZE_G,
      CLK_FREQ_G      => CLK_FREQ_G,
      IGMP_G          => IGMP_G,
      IGMP_GRP_SIZE   => IGMP_GRP_SIZE)
    port map
    (
      -- Local Configurations
      localMac => localMac,
      localIp  => dhcpIp,
      igmpIp   => r.igmpIp,
      -- Interface to Ethernet Media Access Controller (MAC)
      obMacMaster => obMacMaster,
      obMacSlave  => obMacSlave,
      ibMacMaster => ibMacMaster,
      ibMacSlave  => ibMacSlave,
      -- Interface to Protocol Engine(s)
      obProtocolMasters(0) => obUdpMaster,
      obProtocolSlaves(0)  => obUdpSlave,
      ibProtocolMasters(0) => ibUdpMaster,
      ibProtocolSlaves(0)  => ibUdpSlave,
      -- Interface to Client Engine(s)
      arpReqMasters => arpReqMasters,
      arpReqSlaves  => arpReqSlaves,
      arpAckMasters => arpAckMasters,
      arpAckSlaves  => arpAckSlaves,
      -- Clock and Reset
      clk => clk,
      rst => rst);

  -------------
  --! UDP Engine
  -------------
  UdpEngine_Inst : entity work.UdpEngineCustom
    generic map(
      -- Simulation Generics
      TPD_G         => TPD_G,
         RST_POLARITY_G  => RST_POLARITY_G,
      IGMP_G        => IGMP_G,
      IGMP_GRP_SIZE => IGMP_GRP_SIZE,
      -- UDP Server Generics
      SERVER_EN_G    => SERVER_EN_G,
      SERVER_SIZE_G  => SERVER_SIZE_G,
      SERVER_PORTS_G => SERVER_PORTS_G,
      -- UDP Client Generics
      CLIENT_EN_G     => CLIENT_EN_G,
      CLIENT_SIZE_G   => CLIENT_SIZE_G,
      CLIENT_PORTS_G  => CLIENT_PORTS_G,
      CLIENT_ARP_EN_G => CLIENT_ARP_EN_G,
      -- UDP ARP/DHCP Generics
      TX_FLOW_CTRL_G => TX_FLOW_CTRL_G,
      DHCP_G         => DHCP_G,
      CLK_FREQ_G     => CLK_FREQ_G,
      COMM_TIMEOUT_G => COMM_TIMEOUT_G,
      SYNTH_MODE_G   => SYNTH_MODE_G)
    port map
    (
      -- Local Configurations
      localMac    => localMac,
      broadcastIp => r.broadcastIp,
      igmpIp      => r.igmpIp,
      localIpIn   => localIp,
      dhcpIpOut   => dhcpIp,
      -- Interface to IPV4 Engine
      obUdpMaster => obUdpMaster,
      obUdpSlave  => obUdpSlave,
      ibUdpMaster => ibUdpMaster,
      ibUdpSlave  => ibUdpSlave,
      -- Interface to ARP Engine
      arpReqMasters => arpReqMasters,
      arpReqSlaves  => arpReqSlaves,
      arpAckMasters => arpAckMasters,
      arpAckSlaves  => arpAckSlaves,
      -- Interface to UDP Server engine(s)
      serverRemotePort => serverRemotePort,
      serverRemoteIp   => serverRemoteIp,
      obServerMasters  => obServerMasters,
      obServerSlaves   => obServerSlaves,
      ibServerMasters  => ibServerMasters,
      ibServerSlaves   => ibServerSlaves,
      -- Interface to UDP Client engine(s)
      --clientRemoteMacE => clientRemoteMacE,
      clientRemotePort => r.clientRemotePort,
      clientRemoteIp   => r.clientRemoteIp,
      obClientMasters  => obClientMasters,
      obClientSlaves   => obClientSlaves,
      ibClientMasters  => ibClientMasters,
      ibClientSlaves   => ibClientSlaves,
      -- Clock and Reset
      clk => clk,
      rst => rst);

   --! process to handle axis interface
  comb : process (axilReadMaster, axilWriteMaster, clientRemoteIp,
    clientRemotePort, dhcpIp, localMac, r, rst, serverRemoteIp,
    serverRemotePort) is
    variable v      : RegType;
    variable regCon : AxiLiteEndPointType;
    variable i      : natural;

  begin
    -- Latch the current value
    v := r;

    -- Determine the transaction type
    axiSlaveWaitTxn(regCon, axilWriteMaster, axilReadMaster, v.axilWriteSlave, v.axilReadSlave);

    -- Map the read/write registers
    for i in CLIENT_SIZE_G - 1 downto 0 loop
      axiSlaveRegister(regCon, toSlv((8 * i) + 0, 12), 0, v.clientRemotePort(i)); --  big-Endian configuration
      axiSlaveRegister(regCon, toSlv((8 * i) + 4, 12), 0, v.clientRemoteIp(i)); --  big-Endian configuration
    end loop;
    -- Map the read only registers
    for i in SERVER_SIZE_G - 1 downto 0 loop
      axiSlaveRegisterR(regCon, toSlv((8 * i) + 0 + 2048, 12), 0, serverRemotePort(i)); --  big-Endian configuration
      axiSlaveRegisterR(regCon, toSlv((8 * i) + 4 + 2048, 12), 0, serverRemoteIp(i)); --  big-Endian configuration
    end loop;

    -- igmpIp[7:0] maps to address space = 0xFD0:0xFEF
    for i in IGMP_GRP_SIZE - 1 downto 0 loop
      axiSlaveRegister(regCon, toSlv((4 * i) + 4048, 12), 0, v.igmpIp(i)); --  big-Endian configuration
    end loop;
    axiSlaveRegister (regCon, x"FE4", 0, v.softIp);
    axiSlaveRegister (regCon, x"FE8", 0, v.softMac);
    axiSlaveRegister (regCon, x"FF0", 0, v.broadcastIp);
    axiSlaveRegisterR(regCon, x"FF4", 0, dhcpIp);
    axiSlaveRegisterR(regCon, x"FF8", 0, localMac);

    v.broadcastIp             := dhcpIp;
    v.broadcastIp(31 downto 24) := x"ff";
    -- Closeout the transaction
    axiSlaveDefault(regCon, v.axilWriteSlave, v.axilReadSlave, AXI_RESP_DECERR_C);

    -- Outputs
    axilWriteSlave <= r.axilWriteSlave;
    axilReadSlave  <= r.axilReadSlave;
    softIp         <= r.softIp;
    softMac        <= r.softMac;

    -- Synchronous Reset
      if (rst = RST_POLARITY_G) then
      v := REG_INIT_C;
    end if;

    -- Check for external configuration
    if (CLIENT_EXT_CONFIG_G = true) then
      v.clientRemotePort := clientRemotePort;
      v.clientRemoteIp   := clientRemoteIp;
    end if;

    -- Register the variable for next clock cycle
    rin <= v;

  end process comb;

  seq : process (clk) is
  begin
    if (rising_edge(clk)) then
      r <= rin after TPD_G;
    end if;
  end process seq;

end rtl;
