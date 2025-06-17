
# Entity: dac_wrapper 
- **File**: ad5760_wrapper.vhd

## Diagram
![Diagram](dac_wrapper.svg "Diagram")
## Description

Initlize dac and send data

Software control reg



![alt text](wavedrom_gKrZ0.svg "title")

 

Software control reg



![alt text](wavedrom_TVpy1.svg "title")

 

DAC reg



![alt text](wavedrom_AfY62.svg "title")

 


## Ports

| Port name | Direction | Type                          | Description                |
| --------- | --------- | ----------------------------- | -------------------------- |
| sys_clk   | in        | std_logic                     | 25 mhz                     |
| sys_rstn  | in        | std_logic                     | Active low Reset           |
| trigger   | in        | std_logic                     | Initialize sending of data |
| dac_data  | in        | std_logic_vector(15 downto 0) | dac value to send          |
| dac_sclk  | out       | std_logic                     | SPI clock                  |
| dac_mosi  | out       | std_logic                     | FPGA to device data line   |
| dac_syncn | out       | std_logic                     | Sync register data to dac  |
| dac_ldn   | out       | std_logic                     | load register              |

## Signals

| Name       | Type                          | Description |
| ---------- | ----------------------------- | ----------- |
| dac_state  | T_DAC_STATE                   |             |
| next_state | T_DAC_STATE                   |             |
| cnt        | integer                       |             |
| trig       | std_logic                     |             |
| busy       | std_logic                     |             |
| data       | std_logic_vector(23 downto 0) |             |

## Enums


### *T_DAC_STATE*
| Name            | Description  |
| --------------- | ------------ |
| dac_state_busy  | init state   |
| dac_state_init  | init state   |
| dac_state_ctrl  | idling state |
| dac_state_soft  | load state   |
| dac_state_soft2 | load state   |
| dac_state_ready | write state  |


## Processes
- proc: ( sys_clk, sys_rstn )
  - **Description**
  initiliza dac chip

## Instantiations

- dac_ad5760_inst: work.dac_ad5760
  - instance of the dac driver
## State machines

- initiliza dac chip
![Diagram_state_machine_0]( fsm_dac_wrapper_00.svg "Diagram")