
# Entity: udp_module 
- **File**: udp_module.vhd

## Diagram
![Diagram](udp_module.svg "Diagram")
## Description

top level udp wrapper, implements resizing of axis stream



![alt text](wavedrom_Vz2q0.svg "title")

 


## Generics

| Generic name               | Type     | Value | Description                                   |
| -------------------------- | -------- | ----- | --------------------------------------------- |
| SIMULATION_G               | boolean  | false |                                               |
| SERVER_EN_G                | boolean  | true  | enable server                                 |
| SERVER_PORTS_G             | positive | 32101 | server port, locked to only supports one port |
| CLIENT_EN_G                | boolean  | false | client enable                                 |
| CLIENT_PORTS_G             | positive | 32100 | client port, locked to only one port          |
| CLIENT_ARP_EN_G            | boolean  | true  | legacy generic, unused presently              |
| CLIENT_TX_WIDTH_BYTES      | positive | 16    | size of the client TX axis stream             |
| CLIENT_RX_WIDTH_BYTES      | positive | 16    | size of the client TX axis stream             |
| SERVER_TX_WIDTH_BYTES      | positive | 16    | size of the client TX axis stream             |
| SERVER_RX_WIDTH_BYTES      | positive | 16    | size of the client TX axis stream             |
| USE_STATIC_REMOTE_CONFIG_G | boolean  | false | using static port                             |
| USE_STATIC_LOCAL_CONFIG_G  | boolean  | false | using static port                             |

## Ports

| Port name          | Direction | Type                                                     | Description |
| ------------------ | --------- | -------------------------------------------------------- | ----------- |
| m_client_rx_tdata  | out       | std_logic_vector(CLIENT_RX_WIDTH_BYTES * 8 - 1 downto 0) |             |
| m_client_rx_tuser  | out       | std_logic_vector(1 downto 0)                             |             |
| m_client_rx_tkeep  | out       | std_logic_vector(CLIENT_RX_WIDTH_BYTES - 1 downto 0)     |             |
| m_client_rx_tlast  | out       | std_logic                                                |             |
| m_client_rx_tvalid | out       | std_logic                                                |             |
| m_client_rx_tready | in        | std_logic                                                |             |
| s_server_tx_tdata  | in        | std_logic_vector(SERVER_TX_WIDTH_BYTES * 8 - 1 downto 0) |             |
| s_server_tx_tuser  | in        | std_logic_vector(1 downto 0)                             |             |
| s_server_tx_tkeep  | in        | std_logic_vector(SERVER_TX_WIDTH_BYTES - 1 downto 0)     |             |
| s_server_tx_tlast  | in        | std_logic                                                |             |
| s_server_tx_tvalid | in        | std_logic                                                |             |
| s_server_tx_tready | out       | std_logic                                                |             |
| m_server_rx_tdata  | out       | std_logic_vector(SERVER_RX_WIDTH_BYTES * 8 - 1 downto 0) |             |
| m_server_rx_tuser  | out       | std_logic_vector(1 downto 0)                             |             |
| m_server_rx_tkeep  | out       | std_logic_vector(SERVER_RX_WIDTH_BYTES - 1 downto 0)     |             |
| m_server_rx_tlast  | out       | std_logic                                                |             |
| m_server_rx_tvalid | out       | std_logic                                                |             |
| m_server_rx_tready | in        | std_logic                                                |             |
| m_intf_tx_tdata    | out       | std_logic_vector(127 downto 0)                           |             |
| m_intf_tx_tuser    | out       | std_logic_vector(1 downto 0)                             |             |
| m_intf_tx_tkeep    | out       | std_logic_vector(15 downto 0)                            |             |
| m_intf_tx_tlast    | out       | std_logic                                                |             |
| m_intf_tx_tvalid   | out       | std_logic                                                |             |
| m_intf_tx_tready   | in        | std_logic                                                |             |
| s_intf_rx_tdata    | in        | std_logic_vector(127 downto 0)                           |             |
| s_intf_rx_tuser    | in        | std_logic_vector(1 downto 0)                             |             |
| s_intf_rx_tkeep    | in        | std_logic_vector(15 downto 0)                            |             |
| s_intf_rx_tlast    | in        | std_logic                                                |             |
| s_intf_rx_tvalid   | in        | std_logic                                                |             |
| s_intf_rx_tready   | out       | std_logic                                                |             |
| local_mac          | in        | std_logic_vector(47 downto 0)                            |             |
| local_ip           | in        | std_logic_vector(31 downto 0)                            |             |
| local_mac_out      | out       | std_logic_vector(47 downto 0)                            |             |
| local_ip_out       | out       | std_logic_vector(31 downto 0)                            |             |
| remote_port        | in        | std_logic_vector(15 downto 0)                            |             |
| remote_ip          | in        | std_logic_vector(31 downto 0)                            |             |
| remote_mac         | in        | std_logic_vector(47 downto 0)                            |             |
| axi_clk            | in        | std_logic                                                |             |
| axi_rst            | in        | std_logic                                                |             |
| s_client           | in        | Virtual bus                                              |             |

### Virtual Buses

#### s_client

| Port name          | Direction | Type                                                     | Description |
| ------------------ | --------- | -------------------------------------------------------- | ----------- |
| s_client_tx_tdata  | in        | std_logic_vector(CLIENT_TX_WIDTH_BYTES * 8 - 1 downto 0) |             |
| s_client_tx_tuser  | in        | std_logic_vector(1 downto 0)                             |             |
| s_client_tx_tkeep  | in        | std_logic_vector(CLIENT_TX_WIDTH_BYTES - 1 downto 0)     |             |
| s_client_tx_tlast  | in        | std_logic                                                |             |
| s_client_tx_tvalid | in        | std_logic                                                |             |
| s_client_tx_tready | out       | std_logic                                                |             |

## Signals

| Name                  | Type                          | Description |
| --------------------- | ----------------------------- | ----------- |
| re_clientRxAxisMaster | AxiStreamMasterType           |             |
| re_clientRxAxisSlave  | AxiStreamSlaveType            |             |
| re_clientTxAxisMaster | AxiStreamMasterType           |             |
| re_clientTxAxisSlave  | AxiStreamSlaveType            |             |
| re_serverRxAxisMaster | AxiStreamMasterType           |             |
| re_serverRxAxisSlave  | AxiStreamSlaveType            |             |
| re_serverTxAxisMaster | AxiStreamMasterType           |             |
| re_serverTxAxisSlave  | AxiStreamSlaveType            |             |
| serverRxAxisMaster    | AxiStreamMasterType           |             |
| serverRxAxisSlave     | AxiStreamSlaveType            |             |
| serverTxAxisMaster    | AxiStreamMasterType           |             |
| serverTxAxisSlave     | AxiStreamSlaveType            |             |
| clientRxAxisMaster    | AxiStreamMasterType           |             |
| clientRxAxisSlave     | AxiStreamSlaveType            |             |
| clientTxAxisMaster    | AxiStreamMasterType           |             |
| clientTxAxisSlave     | AxiStreamSlaveType            |             |
| intfTxAxisMaster      | AxiStreamMasterType           |             |
| intfTxAxisSlave       | AxiStreamSlaveType            |             |
| intfRxAxisMaster      | AxiStreamMasterType           |             |
| intfRxAxisSlave       | AxiStreamSlaveType            |             |
| axilReadMaster        | AxiLiteReadMasterType         |             |
| axilReadSlave         | AxiLiteReadSlaveType          |             |
| axilWriteMaster       | AxiLiteWriteMasterType        |             |
| axilWriteSlave        | AxiLiteWriteSlaveType         |             |
| s_axi_lite_awvalid    | std_logic                     |             |
| s_axi_lite_awready    | std_logic                     |             |
| s_axi_lite_awaddr     | std_logic_vector(31 downto 0) |             |
| s_axi_lite_awprot     | std_logic_vector(2 downto 0)  |             |
| s_axi_lite_wvalid     | std_logic                     |             |
| s_axi_lite_wready     | std_logic                     |             |
| s_axi_lite_wdata      | std_logic_vector(31 downto 0) |             |
| s_axi_lite_wstrb      | std_logic_vector(3 downto 0)  |             |
| s_axi_lite_bvalid     | std_logic                     |             |
| s_axi_lite_bready     | std_logic                     |             |
| s_axi_lite_bresp      | std_logic_vector(1 downto 0)  |             |
| s_axi_lite_arvalid    | std_logic                     |             |
| s_axi_lite_arready    | std_logic                     |             |
| s_axi_lite_araddr     | std_logic_vector(31 downto 0) |             |
| s_axi_lite_arprot     | std_logic_vector(2 downto 0)  |             |
| s_axi_lite_rvalid     | std_logic                     |             |
| s_axi_lite_rready     | std_logic                     |             |
| s_axi_lite_rdata      | std_logic_vector(31 downto 0) |             |
| s_axi_lite_rresp      | std_logic_vector(1 downto 0)  |             |

## Constants

| Name                   | Type                | Value                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              | Description |
| ---------------------- | ------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | ----------- |
| TPD_G                  | time                | 1 ns                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               |             |
| CLK_FREQUENCY_G        | real                | 125000000.0                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |             |
| AXI_STREAM_SERVER_TX_C | AxiStreamConfigType | (    -- TDEST_INTERLEAVE_C => true,<br><span style="padding-left:20px">    TSTRB_EN_C    => false,<br><span style="padding-left:20px">    TDATA_BYTES_C => SERVER_TX_WIDTH_BYTES,<br><span style="padding-left:20px">    TDEST_BITS_C  => 4,<br><span style="padding-left:20px">    TID_BITS_C    => 0,<br><span style="padding-left:20px">    TKEEP_MODE_C  => TKEEP_NORMAL_C,<br><span style="padding-left:20px">    TUSER_BITS_C  => 4,<br><span style="padding-left:20px">    TUSER_MODE_C  => TUSER_NORMAL_C) |             |
| AXI_STREAM_SERVER_RX_C | AxiStreamConfigType | (    -- TDEST_INTERLEAVE_C => true,<br><span style="padding-left:20px">    TSTRB_EN_C    => false,<br><span style="padding-left:20px">    TDATA_BYTES_C => SERVER_RX_WIDTH_BYTES,<br><span style="padding-left:20px">    TDEST_BITS_C  => 4,<br><span style="padding-left:20px">    TID_BITS_C    => 0,<br><span style="padding-left:20px">    TKEEP_MODE_C  => TKEEP_NORMAL_C,<br><span style="padding-left:20px">    TUSER_BITS_C  => 4,<br><span style="padding-left:20px">    TUSER_MODE_C  => TUSER_NORMAL_C) |             |
| AXI_STREAM_CLIENT_RX_C | AxiStreamConfigType | (    -- TDEST_INTERLEAVE_C => true,<br><span style="padding-left:20px">    TSTRB_EN_C    => false,<br><span style="padding-left:20px">    TDATA_BYTES_C => CLIENT_RX_WIDTH_BYTES,<br><span style="padding-left:20px">    TDEST_BITS_C  => 4,<br><span style="padding-left:20px">    TID_BITS_C    => 0,<br><span style="padding-left:20px">    TKEEP_MODE_C  => TKEEP_NORMAL_C,<br><span style="padding-left:20px">    TUSER_BITS_C  => 4,<br><span style="padding-left:20px">    TUSER_MODE_C  => TUSER_NORMAL_C) |             |
| AXI_STREAM_CLIENT_TX_C | AxiStreamConfigType | (    -- TDEST_INTERLEAVE_C => true,<br><span style="padding-left:20px">    TSTRB_EN_C    => false,<br><span style="padding-left:20px">    TDATA_BYTES_C => CLIENT_TX_WIDTH_BYTES,<br><span style="padding-left:20px">    TDEST_BITS_C  => 4,<br><span style="padding-left:20px">    TID_BITS_C    => 0,<br><span style="padding-left:20px">    TKEEP_MODE_C  => TKEEP_NORMAL_C,<br><span style="padding-left:20px">    TUSER_BITS_C  => 4,<br><span style="padding-left:20px">    TUSER_MODE_C  => TUSER_NORMAL_C) |             |

## Instantiations

- u_RTDI_SURF: work.UdpSurf
  -  init surf ip, wrapper to surf wrapper- SRXResize_inst: surf.AxiStreamResize
  -  Server RX axis stream resize- STXResize_inst: surf.AxiStreamResize
  -  Server TX axis stream resize- CRXResize_inst: surf.AxiStreamResize
  -  Client TX axis stream resize- CTXResize_inst: surf.AxiStreamResize
  -  Client RX axis stream resize