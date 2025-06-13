set display_name {ethernet mac}
set core [ipx::current_core]

global core_path 
global output_path 
global project_name 

set_property DISPLAY_NAME $display_name $core
set_property DESCRIPTION $display_name $core

set_property VENDOR {CCFE} $core
set_property VENDOR_DISPLAY_NAME {CCFE} $core
set_property COMPANY_URL {http://www.ccfe.ac.uk} $core

# Define clocks
ipx::infer_bus_interface core_clk xilinx.com:signal:clock_rtl:1.0 $core

# Associate the bus interface with a clock
ipx::associate_bus_interfaces -busif m_core_rx -clock core_clk $core
ipx::associate_bus_interfaces -busif s_core_tx -clock core_clk $core
ipx::associate_bus_interfaces -busif ctrl_axi -clock core_clk $core


# Infer and rename the differential or gtref (pn) clock interface
# While xilinx.com:signal:gt_outclk:1.0 seems the logical one, it's not the correct one. It seems it a single ended clock.
set inferred_interface [ipx::infer_bus_interface -verbose [list gmiiRxDv gmiiRxEr gmiiTxEn gmiiRxd gmiiTxEr gmiiTxd  ] xilinx.com:interface:gmii_rtl:1.0 [ipx::current_core] ]
set_property name gmii  $inferred_interface

set inferred_interface [ipx::infer_bus_interface -verbose [list xgmiiTxd xgmiiTxc ] xilinx.com:interface:xgmii_rtl:1.0 [ipx::current_core] ]
set_property name rx_xgmii  $inferred_interface
set inferred_interface [ipx::infer_bus_interface -verbose [list xgmiiRxd xgmiiRxc ] xilinx.com:interface:xgmii_rtl:1.0 [ipx::current_core] ]
set_property name tx_xgmii  $inferred_interface
# for SFPs (SGMII, only tx and rx) you need to manually specify mapping
