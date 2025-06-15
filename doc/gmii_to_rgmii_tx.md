
# Entity: gmii_to_rgmii_tx 
- **File**: gmii_to_rgmii_tx.vhd

## Diagram
![Diagram](gmii_to_rgmii_tx.svg "Diagram")
## Ports

| Port name    | Direction | Type                         | Description            |
| ------------ | --------- | ---------------------------- | ---------------------- |
| clk125       | in        | std_logic                    | 125 MHz system clock   |
| gmii_txd     | in        | std_logic_vector(7 downto 0) | GMII input interface   |
| gmii_tx_en   | in        | std_logic                    | GMII input interface   |
| gmii_tx_er   | in        | std_logic                    | GMII input interface   |
| rgmii_txd    | out       | std_logic_vector(3 downto 0) | rgmii output interface |
| rgmii_tx_ctl | out       | std_logic                    | rgmii output interface |
| rgmii_tx_clk | out       | std_logic                    | rgmii output interface |

## Signals

| Name  | Type                         | Description              |
| ----- | ---------------------------- | ------------------------ |
| txd_r | std_logic_vector(3 downto 0) | tx data for rising edge  |
| txd_f | std_logic_vector(3 downto 0) | tx data for falling edge |
| ctl_r | std_logic                    | ctrl rising data         |
| ctl_f | std_logic                    |                          |

## Processes
- rearranhe_data: ( clk125 )
  - **Description**
  rearrange data to be clocked out

## Instantiations

- ODDR_ctl: ODDR
  -  Output ctrl as DDR: TX_CTL => D1 = TX_EN, D2 = TX_EN XOR TX_ER- ODDR_clk: ODDR
  -  Generate RGMII TX clock (DDR 125 MHz clock)