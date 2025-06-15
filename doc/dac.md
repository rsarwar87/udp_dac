
# Entity: dac_ad5760 
- **File**: dac.vhd

## Diagram
![Diagram](dac_ad5760.svg "Diagram")
## Description

DAC controller to send 16 bit values to dac when trigger is issued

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

| Name            | Type                                  | Description                            |
| --------------- | ------------------------------------- | -------------------------------------- |
| sig_sclk_timer  | integer range 0 to SCLK_PERIOD - 1    | spi clock generator                    |
| sig_trig_last   | std_logic                             | previous state of trigger input        |
| sig_has_trig    | std_logic                             | trigger used to start conversion cycle |
| sig_dac_data_sr | std_logic_vector(N_BITS - 1 downto 0) | output shift register                  |
| sig_bit_count   | integer range 0 to N_BITS             | bit count                              |
| sig_dac_sclk    | std_logic                             | output buffers                         |
| sig_dac_mosi    | std_logic                             | output buffers                         |
| sig_dac_syncn   | std_logic                             | output buffers                         |
| sig_dac_ldn     | std_logic                             | output buffers                         |
| dac_state       | T_DAC_STATE                           |                                        |

## Constants

| Name        | Type      | Value           | Description                   |
| ----------- | --------- | --------------- | ----------------------------- |
| RESET       | std_logic | '0'             | active low reset              |
| N_BITS      | integer   | dac_data'length | nimbuer of bits               |
| SCLK_RISE   | integer   | 0               | issue commands on rising edge |
| SCLK_FALL   | integer   | 2               | issue command on falling edge |
| SCLK_PERIOD | integer   | 4               | clock divider                 |

## Enums


### *T_DAC_STATE*
| Name            | Description   |
| --------------- | ------------- |
| dac_state_init  | init state    |
| dac_state_idle  | idling state  |
| dac_state_load  | load state    |
| dac_state_wait  | waiting state |
| dac_state_write | write state   |


## Processes
- cgp: ( sys_clk )
  - **Description**
  DAC SPI clock generator process
- tcp: ( sys_clk )
  - **Description**
  trigger capture process (rising edge)
- smp: ( sys_clk )
  - **Description**
  state machine process
- rop: ( sys_clk )
  - **Description**
  align all output signals into one IOB

## State machines

- state machine process
![Diagram_state_machine_0]( fsm_dac_ad5760_00.svg "Diagram")