
# Entity: pulse_train 
- **File**: pulse_train.vhd

## Diagram
![Diagram](pulse_train.svg "Diagram")
## Description

generate a long pulse when the trigger in is toggled

## Generics

| Generic name | Type      | Value | Description                            |
| ------------ | --------- | ----- | -------------------------------------- |
| CYCLES       | positive  | 10    | no of cycles to activate the pulse for |
| INVERTED     | std_logic | '0'   | inverted pulse                         |

## Ports

| Port name   | Direction | Type      | Description |
| ----------- | --------- | --------- | ----------- |
| clk         | in        | std_logic | clock       |
| en          | in        | std_logic | chip enable |
| trigger_in  | in        | std_logic | trigger in  |
| trigger_out | out       | std_logic | pulse out   |

## Signals

| Name           | Type      | Description |
| -------------- | --------- | ----------- |
| trigger_buffer | std_logic |             |
| statem         | state     |             |
| counter        | positive  |             |
| boo            | boolean   |             |

## Enums


### *state*
| Name   | Description |
| ------ | ----------- |
| IDLE   |             |
| ACTIVE |             |


## Processes
- unnamed: ( clk )
