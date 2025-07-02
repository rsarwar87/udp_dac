
# Entity: ack_module 
- **File**: ack_module.vhd

## Diagram
![Diagram](ack_module.svg "Diagram")
## Description

Toggle Ackmnowledgement



![alt text](wavedrom_XE1G0.svg "title")

 

Heartbeat



![alt text](wavedrom_xfYo1.svg "title")

 


## Generics

| Generic name   | Type    | Value     | Description |
| -------------- | ------- | --------- | ----------- |
| HEARTBEAT_RATE | integer | 125000000 |             |

## Ports

| Port name          | Direction | Type                          | Description |
| ------------------ | --------- | ----------------------------- | ----------- |
| clk                | in        | std_logic                     |             |
| clk25              | in        | std_logic                     |             |
| reset25_n          | in        | std_logic                     |             |
| reset_n            | in        | std_logic                     |             |
| dac0               | in        | std_logic_vector(15 downto 0) |             |
| dac1               | in        | std_logic_vector(15 downto 0) |             |
| dac2               | in        | std_logic_vector(15 downto 0) |             |
| dac3               | in        | std_logic_vector(15 downto 0) |             |
| addr               | in        | STD_LOGIC_VECTOR(7 downto 0)  |             |
| update             | in        | std_logic                     |             |
| s_client_tx_tdata  | out       | std_logic_vector(79 downto 0) |             |
| s_client_tx_tuser  | out       | std_logic_vector(1 downto 0)  |             |
| s_client_tx_tkeep  | out       | std_logic_vector(9 downto 0)  |             |
| s_client_tx_tlast  | out       | std_logic                     |             |
| s_client_tx_tvalid | out       | std_logic                     |             |
| s_client_tx_tready | in        | std_logic                     |             |

## Signals

| Name             | Type                          | Description                      |
| ---------------- | ----------------------------- | -------------------------------- |
| update_sync      | std_logic                     |                                  |
| update_prev      | std_logic                     |                                  |
| sequence_counter | std_logic_vector(63 downto 0) |                                  |
| counter          | integer                       |                                  |
| sof_tdata        | std_logic_vector(79 downto 0) |                                  |
| eof_tdata        | std_logic_vector(79 downto 0) |                                  |
| dac_data_sync    | t_vector                      | dac data recieved, synced to clk |
| dac_data_buffer  | t_vector                      | dac data recieved                |
| state            | T_UPDATE_STATE                |                                  |
| next_state       | T_UPDATE_STATE                |                                  |

## Types

| Name     | Type | Description      |
| -------- | ---- | ---------------- |
| t_vector |      | vector 4 element |

## Enums


### *T_UPDATE_STATE*
| Name              | Description |
| ----------------- | ----------- |
| update_state_idle | init state  |
| update_state_sof  | write state |
| update_state_eof  | write state |


## Functions
- swap_endianness <font id="function_arguments">( data_in : std_logic_vector )</font> <font id="function_return">return std_logic_vector</font>

## Processes
- unnamed: ( clk, reset_n )
- unnamed: ( clk, reset_n )

## Instantiations

- xpm_cdc_pulse_inst: xpm_cdc_pulse

## State machines

![Diagram_state_machine_0]( fsm_ack_module_00.svg "Diagram")