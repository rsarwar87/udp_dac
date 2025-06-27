# ----------------------------------------------------------------------------------
# Copyright (c) 2022 by Enclustra GmbH, Switzerland.
#
# Permission is hereby granted, free of charge, to any person obtaining a copy of
# this hardware, software, firmware, and associated documentation files (the
# "Product"), to deal in the Product without restriction, including without
# limitation the rights to use, copy, modify, merge, publish, distribute,
# sublicense, and/or sell copies of the Product, and to permit persons to whom the
# Product is furnished to do so, subject to the following conditions:
#
# The above copyright notice and this permission notice shall be included in all
# copies or substantial portions of the Product.
#
# THE PRODUCT IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED,
# INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A
# PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT
# HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION
# OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE
# PRODUCT OR THE USE OR OTHER DEALINGS IN THE PRODUCT.
# ----------------------------------------------------------------------------------

set_property BITSTREAM.GENERAL.COMPRESS TRUE [current_design]
set_property BITSTREAM.CONFIG.SPI_32BIT_ADDR YES [current_design]
set_property BITSTREAM.CONFIG.CONFIGRATE 66 [current_design]
set_property BITSTREAM.CONFIG.SPI_FALL_EDGE YES [current_design]
set_property BITSTREAM.CONFIG.SPI_BUSWIDTH 4 [current_design]
set_property CONFIG_MODE SPIx4 [current_design]
set_property CFGBVS VCCO [current_design]
set_property CONFIG_VOLTAGE 2.5 [current_design]
set_property BITSTREAM.CONFIG.OVERTEMPPOWERDOWN ENABLE [current_design]
 
# ----------------------------------------------------------------------------------
# Important! Do not remove this constraint!
# This property ensures that all unused pins are set to high impedance.
# If the constraint is removed, all unused pins have to be set to HiZ in the top level file.
set_property BITSTREAM.CONFIG.UNUSEDPIN PULLNONE [current_design]
# ----------------------------------------------------------------------------------

#----Clk100 is actually 50MHz for AX3!


 
# 50 MHz Oscillator
set_property -dict {PACKAGE_PIN L16   IOSTANDARD LVCMOS25  } [get_ports {CLK50_R}]
create_clock -period 20.000 -name CLK50_R [get_ports CLK50_R]
set_property -dict {PACKAGE_PIN P17   IOSTANDARD LVCMOS25  } [get_ports {Clk50_DDR}]
create_clock -period 20.000 -name Clk50_DDR [get_ports Clk50_DDR]

set_property -dict {PACKAGE_PIN K2   IOSTANDARD LVCMOS25  } [get_ports {DATA_SENT}]
set_property -dict {PACKAGE_PIN K1   IOSTANDARD LVCMOS25  } [get_ports {DATA_ACK}]

set_property -dict {PACKAGE_PIN N5    IOSTANDARD LVCMOS25  } [get_ports {FMC_EXT_DAC_CLK}]
set_property -dict {PACKAGE_PIN M6    IOSTANDARD LVCMOS25  } [get_ports {FMC_DAC_CLK_DIR}]
set_property -dict {PACKAGE_PIN L6    IOSTANDARD LVCMOS25  } [get_ports {FMC_DAC_RSTn}]
set_property -dict {PACKAGE_PIN P4    IOSTANDARD LVCMOS25  } [get_ports {FMC_DAC_REF_RANGE }]

set_property -dict {PACKAGE_PIN G6    IOSTANDARD LVCMOS25  } [get_ports {ADDRESS[0]}]
set_property -dict {PACKAGE_PIN M1    IOSTANDARD LVCMOS25  } [get_ports {ADDRESS[1]}]
set_property -dict {PACKAGE_PIN C1    IOSTANDARD LVCMOS25  } [get_ports {ADDRESS[2]}]
set_property -dict {PACKAGE_PIN F3    IOSTANDARD LVCMOS25  } [get_ports {ADDRESS[3]}]
set_property -dict {PACKAGE_PIN J4    IOSTANDARD LVCMOS25  } [get_ports {ADDRESS[4]}]
set_property -dict {PACKAGE_PIN M2    IOSTANDARD LVCMOS25  } [get_ports {ADDRESS[5]}]
set_property -dict {PACKAGE_PIN H1    IOSTANDARD LVCMOS25  } [get_ports {ADDRESS[6]}]
set_property -dict {PACKAGE_PIN G1    IOSTANDARD LVCMOS25  } [get_ports {ADDRESS[7]}]

set_property -dict {PACKAGE_PIN P5   IOSTANDARD LVCMOS25  } [get_ports {FMC_DAC_RANGE[0]}]
set_property -dict {PACKAGE_PIN R6   IOSTANDARD LVCMOS25  } [get_ports {FMC_DAC_SDO[0]}]
set_property -dict {PACKAGE_PIN L1   IOSTANDARD LVCMOS25  } [get_ports {FMC_DAC_SDI[0]}]
set_property -dict {PACKAGE_PIN D8   IOSTANDARD LVCMOS25  } [get_ports {FMC_DAC_SCK[0]}]
set_property -dict {PACKAGE_PIN K3   IOSTANDARD LVCMOS25  } [get_ports {FMC_DAC_SYNCn[0]}]
set_property -dict {PACKAGE_PIN R7   IOSTANDARD LVCMOS25  } [get_ports {FMC_DAC_LDn[0]}]

set_property -dict {PACKAGE_PIN P3   IOSTANDARD LVCMOS25  } [get_ports {FMC_DAC_RANGE[1]}]
set_property -dict {PACKAGE_PIN P2   IOSTANDARD LVCMOS25  } [get_ports {FMC_DAC_SDO[1]}]
set_property -dict {PACKAGE_PIN M4   IOSTANDARD LVCMOS25  } [get_ports {FMC_DAC_SDI[1]}]
set_property -dict {PACKAGE_PIN C2   IOSTANDARD LVCMOS25  } [get_ports {FMC_DAC_SCK[1]}]
set_property -dict {PACKAGE_PIN F4   IOSTANDARD LVCMOS25  } [get_ports {FMC_DAC_SYNCn[1]}]
set_property -dict {PACKAGE_PIN U4   IOSTANDARD LVCMOS25  } [get_ports {FMC_DAC_LDn[1]}]

set_property -dict {PACKAGE_PIN N6   IOSTANDARD LVCMOS25  } [get_ports {FMC_DAC_RANGE[2]}]
set_property -dict {PACKAGE_PIN R1   IOSTANDARD LVCMOS25  } [get_ports {FMC_DAC_SDO[2]}]
set_property -dict {PACKAGE_PIN N2   IOSTANDARD LVCMOS25  } [get_ports {FMC_DAC_SDI[2]}]
set_property -dict {PACKAGE_PIN E7   IOSTANDARD LVCMOS25  } [get_ports {FMC_DAC_SCK[2]}]
set_property -dict {PACKAGE_PIN E2   IOSTANDARD LVCMOS25  } [get_ports {FMC_DAC_SYNCn[2]}]
set_property -dict {PACKAGE_PIN R8   IOSTANDARD LVCMOS25  } [get_ports {FMC_DAC_LDn[2]}]

set_property -dict {PACKAGE_PIN L5   IOSTANDARD LVCMOS25  } [get_ports {FMC_DAC_RANGE[3]}]
set_property -dict {PACKAGE_PIN U1   IOSTANDARD LVCMOS25  } [get_ports {FMC_DAC_SDO[3]}]
set_property -dict {PACKAGE_PIN M3   IOSTANDARD LVCMOS25  } [get_ports {FMC_DAC_SDI[3]}]
set_property -dict {PACKAGE_PIN F1   IOSTANDARD LVCMOS25  } [get_ports {FMC_DAC_SCK[3]}]
set_property -dict {PACKAGE_PIN G4   IOSTANDARD LVCMOS25  } [get_ports {FMC_DAC_SYNCn[3]}]
set_property -dict {PACKAGE_PIN K5   IOSTANDARD LVCMOS25  } [get_ports {FMC_DAC_LDn[3]}]


# PL I2C
set_property SLEW SLOW [get_ports I2C_SDA]
set_property SLEW SLOW [get_ports I2C_SCL]
set_property SLEW SLOW [get_ports I2C_INT_N]
set_property -dict {PACKAGE_PIN R17   IOSTANDARD LVCMOS25  } [get_ports {I2C_INT_N}]
set_property -dict {PACKAGE_PIN N17   IOSTANDARD LVCMOS25  } [get_ports {I2C_SCL}]
set_property -dict {PACKAGE_PIN P18   IOSTANDARD LVCMOS25  } [get_ports {I2C_SDA}]

# LED
set_property -dict {PACKAGE_PIN M16   IOSTANDARD LVCMOS25  } [get_ports {LED[0]}]
set_property -dict {PACKAGE_PIN M17   IOSTANDARD LVCMOS25  } [get_ports {LED[1]}]
set_property -dict {PACKAGE_PIN L18   IOSTANDARD LVCMOS25  } [get_ports {LED[2]}]
set_property -dict {PACKAGE_PIN M18   IOSTANDARD LVCMOS25  } [get_ports {LED[3]}]
set_property SLEW SLOW [get_ports LED*]


# Gigabit Ethernet Interface
set_property -dict {PACKAGE_PIN P14   IOSTANDARD LVCMOS25  } [get_ports {ETH_MDC}]
set_property -dict {PACKAGE_PIN U16   IOSTANDARD LVCMOS25  } [get_ports {ETH_RXD[0]}]
set_property -dict {PACKAGE_PIN V17   IOSTANDARD LVCMOS25  } [get_ports {ETH_RXD[1]}]
set_property -dict {PACKAGE_PIN V15   IOSTANDARD LVCMOS25  } [get_ports {ETH_RXD[2]}]
set_property -dict {PACKAGE_PIN V16   IOSTANDARD LVCMOS25  } [get_ports {ETH_RXD[3]}]
set_property -dict {PACKAGE_PIN T14   IOSTANDARD LVCMOS25  } [get_ports {ETH_RXC}]
set_property -dict {PACKAGE_PIN R18   IOSTANDARD LVCMOS25  } [get_ports {ETH_TXD[0]}]
set_property -dict {PACKAGE_PIN T18   IOSTANDARD LVCMOS25  } [get_ports {ETH_TXD[1]}]
set_property -dict {PACKAGE_PIN U17   IOSTANDARD LVCMOS25  } [get_ports {ETH_TXD[2]}]
set_property -dict {PACKAGE_PIN U18   IOSTANDARD LVCMOS25  } [get_ports {ETH_TXD[3]}]
set_property -dict {PACKAGE_PIN N16   IOSTANDARD LVCMOS25  } [get_ports {ETH_TXC}]
set_property -dict {PACKAGE_PIN N14   IOSTANDARD LVCMOS25  } [get_ports {ETH_MDIO}]
set_property -dict {PACKAGE_PIN T15   IOSTANDARD LVCMOS25  } [get_ports {ETH_INIT_N}]
set_property -dict {PACKAGE_PIN M13   IOSTANDARD LVCMOS25  } [get_ports {ETH_RST_N}]
set_property -dict {PACKAGE_PIN R16   IOSTANDARD LVCMOS25  } [get_ports {ETH_RX_CTL}]
set_property -dict {PACKAGE_PIN T16   IOSTANDARD LVCMOS25  } [get_ports {ETH_TX_CTL}]
set_property SLEW FAST [get_ports ETH_TXC]
set_property SLEW FAST [get_ports ETH_TX_CTL]
set_property SLEW FAST [get_ports {ETH_TXD[0]}]
set_property SLEW FAST [get_ports {ETH_TXD[1]}]
set_property SLEW FAST [get_ports {ETH_TXD[2]}]
set_property SLEW FAST [get_ports {ETH_TXD[3]}]

create_clock -period 8.000 -name ETH_RXC [get_ports ETH_RXC]
create_clock -period 8.000 -name ETH_TXC [get_ports ETH_TXC]

# Rst_N
set_property -dict {PACKAGE_PIN N15   IOSTANDARD LVCMOS25  } [get_ports {Rst_N}]

# UART
set_property -dict {PACKAGE_PIN B2    IOSTANDARD LVCMOS25  } [get_ports {UART_RXD}]
set_property -dict {PACKAGE_PIN B3    IOSTANDARD LVCMOS25  } [get_ports {UART_TXD}]

set_property CLOCK_DEDICATED_ROUTE FALSE [get_nets CLK50_R_IBUF]