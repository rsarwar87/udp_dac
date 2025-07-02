
# Entity: udp_packect_decoder 
- **File**: udp_packect_decoder.vhd

## Diagram
![Diagram](udp_packect_decoder.svg "Diagram")
## Description

udp_dac packet decoder. also handles self tests
packet description



![alt text](wavedrom_7FIK0.svg "title")

 


## Generics

| Generic name  | Type     | Value | Description                        |
| ------------- | -------- | ----- | ---------------------------------- |
| START_ADDRESS | positive | 110   | first possible address of dac unit |

## Ports

| Port name       | Direction | Type                          | Description                                         |
| --------------- | --------- | ----------------------------- | --------------------------------------------------- |
| clk             | in        | std_logic                     | clock for SPI core                                  |
| eth_clk         | in        | std_logic                     | ethernet clock, clock at which udp_rx is clocked in |
| rst_n           | in        | std_logic                     | reset to clk                                        |
| eth_rst_n       | in        | std_logic                     | reset to eth_clk                                    |
| s_udp_rx_tdata  | in        | std_logic_vector(15 downto 0) | udp RX axi stream ! clocked to eth_clk              |
| s_udp_rx_tkeep  | in        | std_logic_vector(1 downto 0)  | udp RX axi stream                                   |
| s_udp_rx_tlast  | in        | std_logic                     | udp RX axi stream                                   |
| s_udp_rx_tvalid | in        | std_logic                     | udp RX axi stream                                   |
| s_udp_rx_tready | out       | std_logic                     | udp RX axi stream                                   |
| update          | out       | std_logic_vector(3 downto 0)  | trigger out to update dac                           |
| ack             | out       | std_logic                     | led stating data was decoded                        |
| dac_out_0       | out       | std_logic_vector(15 downto 0) | dac 0 data                                          |
| dac_out_1       | out       | std_logic_vector(15 downto 0) | dac 1 data                                          |
| dac_out_2       | out       | std_logic_vector(15 downto 0) | dac 2 data                                          |
| dac_out_3       | out       | std_logic_vector(15 downto 0) | dac 3 data                                          |
| led             | out       | std_logic_vector(1 downto 0)  | status led                                          |
| ADDRESS         | in        | std_logic_vector(7 downto 0)  | device led                                          |

## Signals

| Name            | Type                          | Description                        |
| --------------- | ----------------------------- | ---------------------------------- |
| dac_data_prev   | t_vector                      | current dac value issued to device |
| dac_data        | t_vector                      | dac data to be updated to          |
| dac_data_sync   | t_vector                      | dac data recieved, synced to clk   |
| dac_data_buffer | t_vector                      | dac data recieved                  |
| counter         | std_logic_vector(31 downto 0) | counter for self test              |
| counter_prev    | std_logic_vector(31 downto 0) |                                    |
| send_dac        | std_logic_vector(3 downto 0)  | buffers for trigger to update dac  |
| fc              | integer                       |                                    |
| addr            | integer                       |                                    |
| cnt             | integer                       |                                    |
| tdata           | std_logic_vector(15 downto 0) | counter for self test              |
| tlast           | std_logic                     | counter for self test              |
| tvalid          | std_logic                     | counter for self test              |
| pos             | T_DECODER_STATE               |                                    |

## Types

| Name     | Type | Description      |
| -------- | ---- | ---------------- |
| t_vector |      | vector 4 element |

## Enums


### *T_DECODER_STATE*
| Name      | Description |
| --------- | ----------- |
| SEEKING   |             |
| COLLATING |             |


## Processes
- decoder: ( eth_clk, eth_rst_n )
  - **Description**
  decode data from udp packet. start frame is 0x1 and 0x78 (constant, and packet size), valid packect is only considered if the tlast comes when the frame was meant to come. 
- self_test: ( clk, rst_n )
  - **Description**
  do self test: Addres := 0x00, then ramp output; if address(7 downto 4) 0x1, then  values of address (3 downto 0) is shifted as the dac output else data from udp packet is used
