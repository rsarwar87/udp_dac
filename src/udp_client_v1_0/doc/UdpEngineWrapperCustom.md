
# Entity: UdpEngineWrapperCustom 
- **File**: UdpEngineWrapperCustom.vhd

## Diagram
![Diagram](UdpEngineWrapperCustom.svg "Diagram")
## Description

inits surf ip4 and udp stack

## Generics

| Generic name        | Type                  | Value               | Description |
| ------------------- | --------------------- | ------------------- | ----------- |
| TPD_G               | time                  | 1 ns                |             |
| SERVER_EN_G         | boolean               | true                |             |
| SERVER_SIZE_G       | positive              | 1                   |             |
| SERVER_PORTS_G      | PositiveArray         | (0 => 8192)         |             |
| CLIENT_EN_G         | boolean               | true                |             |
| CLIENT_SIZE_G       | positive              | 1                   |             |
| CLIENT_PORTS_G      | PositiveArray         | (0 => 8193)         |             |
| CLIENT_EXT_CONFIG_G | boolean               | false               |             |
| CLIENT_ARP_EN_G     | boolean               | true                |             |
| TX_FLOW_CTRL_G      | boolean               | true                |             |
| DHCP_G              | boolean               | false               |             |
| IGMP_G              | boolean               | false               |             |
| IGMP_GRP_SIZE       | positive range 1 to 8 | 1                   |             |
| IGMP_INIT_G         | Slv32Array            | (0 => x"0000_0000") |             |
| CLK_FREQ_G          | real                  | 156.25E + 06        |             |
| COMM_TIMEOUT_G      | positive              | 30                  |             |
| TTL_G               | slv(7 downto 0)       | x"20"               |             |
| SYNTH_MODE_G        | string                | "inferred"          |             |

## Ports

| Port name        | Direction | Type                                             | Description                                                                                                                 |
| ---------------- | --------- | ------------------------------------------------ | --------------------------------------------------------------------------------------------------------------------------- |
| localMac         | in        | slv(47 downto 0)                                 | big-Endian configuration                                                                                                    |
| localIp          | in        | slv(31 downto 0)                                 | big-Endian configuration                                                                                                    |
| softMac          | out       | slv(47 downto 0)                                 | big-Endian configuration                                                                                                    |
| softIp           | out       | slv(31 downto 0)                                 | big-Endian configuration                                                                                                    |
| clientRemoteMacE | in        | Slv48Array(CLIENT_SIZE_G - 1 downto 0)           | remote config  big-Endian configuration                                                                                     |
| clientRemotePort | in        | Slv16Array(CLIENT_SIZE_G - 1 downto 0)           | remote config  big-Endian configuration                                                                                     |
| clientRemoteIp   | in        | Slv32Array(CLIENT_SIZE_G - 1 downto 0)           | remote config  big-Endian configuration                                                                                     |
| obMacMaster      | in        | AxiStreamMasterType                              | Interface to Ethernet Media Access Controller (MAC)                                                                         |
| obMacSlave       | out       | AxiStreamSlaveType                               | Interface to Ethernet Media Access Controller (MAC)                                                                         |
| ibMacMaster      | out       | AxiStreamMasterType                              | Interface to Ethernet Media Access Controller (MAC)                                                                         |
| ibMacSlave       | in        | AxiStreamSlaveType                               | Interface to Ethernet Media Access Controller (MAC)                                                                         |
| obServerMasters  | out       | AxiStreamMasterArray(SERVER_SIZE_G - 1 downto 0) | UDP server Streams, array of size of number of ports, tData is big-Endian configuration                                     |
| obServerSlaves   | in        | AxiStreamSlaveArray(SERVER_SIZE_G - 1 downto 0)  | UDP server Streams, array of size of number of ports, tData is big-Endian configuration                                     |
| ibServerMasters  | in        | AxiStreamMasterArray(SERVER_SIZE_G - 1 downto 0) | UDP server Streams, array of size of number of ports, tData is big-Endian configuration                                     |
| ibServerSlaves   | out       | AxiStreamSlaveArray(SERVER_SIZE_G - 1 downto 0)  |                                                                                                                             |
| obClientMasters  | out       | AxiStreamMasterArray(CLIENT_SIZE_G - 1 downto 0) | UDP client Streams, array of size of number of ports, tData is big-Endian configuration-  tData is big-Endian configuration |
| obClientSlaves   | in        | AxiStreamSlaveArray(CLIENT_SIZE_G - 1 downto 0)  | UDP client Streams, array of size of number of ports,                                                                       |
| ibClientMasters  | in        | AxiStreamMasterArray(CLIENT_SIZE_G - 1 downto 0) | UDP client Streams, array of size of number of ports,                                                                       |
| ibClientSlaves   | out       | AxiStreamSlaveArray(CLIENT_SIZE_G - 1 downto 0)  | UDP client Streams, array of size of number of ports,-  tData is big-Endian configuration                                   |
| axilReadMaster   | in        | AxiLiteReadMasterType                            | AXI-Lite Interface                                                                                                          |
| axilReadSlave    | out       | AxiLiteReadSlaveType                             | AXI-Lite Interface                                                                                                          |
| axilWriteMaster  | in        | AxiLiteWriteMasterType                           | AXI-Lite Interface                                                                                                          |
| axilWriteSlave   | out       | AxiLiteWriteSlaveType                            | AXI-Lite Interface                                                                                                          |
| clk              | in        | sl                                               |                                                                                                                             |
| rst              | in        | sl                                               |                                                                                                                             |

## Signals

| Name             | Type                                             | Description |
| ---------------- | ------------------------------------------------ | ----------- |
| r                | RegType                                          |             |
| rin              | RegType                                          |             |
| arpReqMasters    | AxiStreamMasterArray(CLIENT_SIZE_G - 1 downto 0) |             |
| arpReqSlaves     | AxiStreamSlaveArray(CLIENT_SIZE_G - 1 downto 0)  |             |
| arpAckMasters    | AxiStreamMasterArray(CLIENT_SIZE_G - 1 downto 0) |             |
| arpAckSlaves     | AxiStreamSlaveArray(CLIENT_SIZE_G - 1 downto 0)  |             |
| ibUdpMaster      | AxiStreamMasterType                              |             |
| ibUdpSlave       | AxiStreamSlaveType                               |             |
| obUdpMaster      | AxiStreamMasterType                              |             |
| obUdpSlave       | AxiStreamSlaveType                               |             |
| serverRemotePort | Slv16Array(SERVER_SIZE_G - 1 downto 0)           |             |
| serverRemoteIp   | Slv32Array(SERVER_SIZE_G - 1 downto 0)           |             |
| dhcpIp           | slv(31 downto 0)                                 |             |

## Constants

| Name       | Type    | Value                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            | Description |
| ---------- | ------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ----------- |
| REG_INIT_C | RegType | (   softMac => (others => '0'),<br><span style="padding-left:20px">   softIp => (others => '0'),<br><span style="padding-left:20px">   broadcastIp => (others => '0'),<br><span style="padding-left:20px">   igmpIp         => IGMP_INIT_G,<br><span style="padding-left:20px">   clientRemotePort => (others => (others => '0')),<br><span style="padding-left:20px">   clientRemoteIp => (others => (others => '0')),<br><span style="padding-left:20px">   axilReadSlave  => AXI_LITE_READ_SLAVE_INIT_C,<br><span style="padding-left:20px">   axilWriteSlave => AXI_LITE_WRITE_SLAVE_INIT_C) |             |

## Records


### *RegType*
| Name             | Type                                   | Description |
| ---------------- | -------------------------------------- | ----------- |
| softMac          | slv(47 downto 0)                       |             |
| softIp           | slv(31 downto 0)                       |             |
| broadcastIp      | slv(31 downto 0)                       |             |
| igmpIp           | Slv32Array(IGMP_GRP_SIZE - 1 downto 0) |             |
| clientRemotePort | Slv16Array(CLIENT_SIZE_G - 1 downto 0) |             |
| clientRemoteIp   | Slv32Array(CLIENT_SIZE_G - 1 downto 0) |             |
| axilReadSlave    | AxiLiteReadSlaveType                   |             |
| axilWriteSlave   | AxiLiteWriteSlaveType                  |             |


## Processes
- comb: ( axilReadMaster, axilWriteMaster, clientRemoteIp,
    clientRemotePort, dhcpIp, localMac, r, rst, serverRemoteIp,
    serverRemotePort )
  - **Description**
  process to handle axis interface
- seq: ( clk )

## Instantiations

- IpV4Engine_Inst: surf.IpV4Engine
  -  IPv4/ICMP/ARP Engine- UdpEngine_Inst: work.UdpEngineCustom
  -  UDP Engine