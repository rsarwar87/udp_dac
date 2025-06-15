
# Entity: UdpSurf 
- **File**: UdpSurf.vhd

## Diagram
![Diagram](UdpSurf.svg "Diagram")
## Description

Surf udp stack, implements static remote configs

## Generics

| Generic name               | Type     | Value      | Description |
| -------------------------- | -------- | ---------- | ----------- |
| TPD_G                      | time     | 1 ns       |             |
| CLK_FREQUENCY_G            | real     | 125.0E + 6 |             |
| SIMULATION_G               | boolean  | false      |             |
| SERVER_EN_G                | boolean  | true       |             |
| SERVER_PORTS_G             | positive | 32101      |             |
| CLIENT_EN_G                | boolean  | false      |             |
| CLIENT_PORTS_G             | positive | 32100      |             |
| CLIENT_ARP_EN_G            | boolean  | true       |             |
| USE_STATIC_REMOTE_CONFIG_G | boolean  | false      |             |
| USE_STATIC_LOCAL_CONFIG_G  | boolean  | false      |             |

## Ports

| Port name          | Direction | Type                   | Description                      |
| ------------------ | --------- | ---------------------- | -------------------------------- |
| serverRxAxisMaster | out       | AxiStreamMasterType    | Server RX data to be transmitted |
| serverRxAxisSlave  | in        | AxiStreamSlaveType     | Server RX AXI-Stream ready       |
| serverTxAxisMaster | in        | AxiStreamMasterType    | Server TX received data          |
| serverTxAxisSlave  | out       | AxiStreamSlaveType     | Server TX AXI-Stream ready       |
| clientRxAxisMaster | out       | AxiStreamMasterType    | client RX data to be transmitted |
| clientRxAxisSlave  | in        | AxiStreamSlaveType     | client RX AXI-Stream ready       |
| clientTxAxisMaster | in        | AxiStreamMasterType    | client TX received data          |
| clientTxAxisSlave  | out       | AxiStreamSlaveType     | client TX AXI-Stream ready       |
| intfTxAxisMaster   | out       | AxiStreamMasterType    | mac TX/RX Axis strem             |
| intfTxAxisSlave    | in        | AxiStreamSlaveType     | mac TX/RX Axis strem             |
| intfRxAxisMaster   | in        | AxiStreamMasterType    | mac TX/RX Axis strem             |
| intfRxAxisSlave    | out       | AxiStreamSlaveType     | mac TX/RX Axis strem             |
| axilReadMaster     | in        | AxiLiteReadMasterType  | AXI-LITE configuration port      |
| axilReadSlave      | out       | AxiLiteReadSlaveType   | AXI-LITE configuration port      |
| axilWriteMaster    | in        | AxiLiteWriteMasterType | AXI-LITE configuration port      |
| axilWriteSlave     | out       | AxiLiteWriteSlaveType  | AXI-LITE configuration port      |
| localMac           | in        | slv(47 downto 0)       | Static configure                 |
| localIp            | in        | slv(31 downto 0)       | Static configure                 |
| localMacOut        | out       | slv(47 downto 0)       | Static configure                 |
| localIpOut         | out       | slv(31 downto 0)       | Static configure                 |
| remotePort         | in        | slv(15 downto 0)       | remote static configs            |
| remoteIp           | in        | slv(31 downto 0)       | remote static configs            |
| remoteMac          | in        | slv(47 downto 0)       | remote static configs            |
| axiClk             | in        | sl                     | eth clock                        |
| axiRst             | in        | sl                     |                                  |

## Signals

| Name             | Type             | Description |
| ---------------- | ---------------- | ----------- |
| internalSoftMac  | slv(47 downto 0) |             |
| internalSoftIp   | slv(31 downto 0) |             |
| selectedLocalMac | slv(47 downto 0) |             |
| selectedLocalIp  | slv(31 downto 0) |             |

## Instantiations

- U_UDP: work.UdpEngineWrapperCustom
  -  IPv4/ARP/UDP/DHCP Ethernet Layers