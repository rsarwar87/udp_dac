


create_debug_core u_ila_0 ila
set_property ALL_PROBE_SAME_MU true [get_debug_cores u_ila_0]
set_property ALL_PROBE_SAME_MU_CNT 1 [get_debug_cores u_ila_0]
set_property C_ADV_TRIGGER false [get_debug_cores u_ila_0]
set_property C_DATA_DEPTH 2048 [get_debug_cores u_ila_0]
set_property C_EN_STRG_QUAL false [get_debug_cores u_ila_0]
set_property C_INPUT_PIPE_STAGES 0 [get_debug_cores u_ila_0]
set_property C_TRIGIN_EN false [get_debug_cores u_ila_0]
set_property C_TRIGOUT_EN false [get_debug_cores u_ila_0]
set_property port_width 1 [get_debug_ports u_ila_0/clk]
connect_debug_port u_ila_0/clk [get_nets [list rgmii_to_gmii_rx_inst/clk_rx]]
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe0]
set_property port_width 128 [get_debug_ports u_ila_0/probe0]
connect_debug_port u_ila_0/probe0 [get_nets [list {m_mac_tx_tdata[0]} {m_mac_tx_tdata[1]} {m_mac_tx_tdata[2]} {m_mac_tx_tdata[3]} {m_mac_tx_tdata[4]} {m_mac_tx_tdata[5]} {m_mac_tx_tdata[6]} {m_mac_tx_tdata[7]} {m_mac_tx_tdata[8]} {m_mac_tx_tdata[9]} {m_mac_tx_tdata[10]} {m_mac_tx_tdata[11]} {m_mac_tx_tdata[12]} {m_mac_tx_tdata[13]} {m_mac_tx_tdata[14]} {m_mac_tx_tdata[15]} {m_mac_tx_tdata[16]} {m_mac_tx_tdata[17]} {m_mac_tx_tdata[18]} {m_mac_tx_tdata[19]} {m_mac_tx_tdata[20]} {m_mac_tx_tdata[21]} {m_mac_tx_tdata[22]} {m_mac_tx_tdata[23]} {m_mac_tx_tdata[24]} {m_mac_tx_tdata[25]} {m_mac_tx_tdata[26]} {m_mac_tx_tdata[27]} {m_mac_tx_tdata[28]} {m_mac_tx_tdata[29]} {m_mac_tx_tdata[30]} {m_mac_tx_tdata[31]} {m_mac_tx_tdata[32]} {m_mac_tx_tdata[33]} {m_mac_tx_tdata[34]} {m_mac_tx_tdata[35]} {m_mac_tx_tdata[36]} {m_mac_tx_tdata[37]} {m_mac_tx_tdata[38]} {m_mac_tx_tdata[39]} {m_mac_tx_tdata[40]} {m_mac_tx_tdata[41]} {m_mac_tx_tdata[42]} {m_mac_tx_tdata[43]} {m_mac_tx_tdata[44]} {m_mac_tx_tdata[45]} {m_mac_tx_tdata[46]} {m_mac_tx_tdata[47]} {m_mac_tx_tdata[48]} {m_mac_tx_tdata[49]} {m_mac_tx_tdata[50]} {m_mac_tx_tdata[51]} {m_mac_tx_tdata[52]} {m_mac_tx_tdata[53]} {m_mac_tx_tdata[54]} {m_mac_tx_tdata[55]} {m_mac_tx_tdata[56]} {m_mac_tx_tdata[57]} {m_mac_tx_tdata[58]} {m_mac_tx_tdata[59]} {m_mac_tx_tdata[60]} {m_mac_tx_tdata[61]} {m_mac_tx_tdata[62]} {m_mac_tx_tdata[63]} {m_mac_tx_tdata[64]} {m_mac_tx_tdata[65]} {m_mac_tx_tdata[66]} {m_mac_tx_tdata[67]} {m_mac_tx_tdata[68]} {m_mac_tx_tdata[69]} {m_mac_tx_tdata[70]} {m_mac_tx_tdata[71]} {m_mac_tx_tdata[72]} {m_mac_tx_tdata[73]} {m_mac_tx_tdata[74]} {m_mac_tx_tdata[75]} {m_mac_tx_tdata[76]} {m_mac_tx_tdata[77]} {m_mac_tx_tdata[78]} {m_mac_tx_tdata[79]} {m_mac_tx_tdata[80]} {m_mac_tx_tdata[81]} {m_mac_tx_tdata[82]} {m_mac_tx_tdata[83]} {m_mac_tx_tdata[84]} {m_mac_tx_tdata[85]} {m_mac_tx_tdata[86]} {m_mac_tx_tdata[87]} {m_mac_tx_tdata[88]} {m_mac_tx_tdata[89]} {m_mac_tx_tdata[90]} {m_mac_tx_tdata[91]} {m_mac_tx_tdata[92]} {m_mac_tx_tdata[93]} {m_mac_tx_tdata[94]} {m_mac_tx_tdata[95]} {m_mac_tx_tdata[96]} {m_mac_tx_tdata[97]} {m_mac_tx_tdata[98]} {m_mac_tx_tdata[99]} {m_mac_tx_tdata[100]} {m_mac_tx_tdata[101]} {m_mac_tx_tdata[102]} {m_mac_tx_tdata[103]} {m_mac_tx_tdata[104]} {m_mac_tx_tdata[105]} {m_mac_tx_tdata[106]} {m_mac_tx_tdata[107]} {m_mac_tx_tdata[108]} {m_mac_tx_tdata[109]} {m_mac_tx_tdata[110]} {m_mac_tx_tdata[111]} {m_mac_tx_tdata[112]} {m_mac_tx_tdata[113]} {m_mac_tx_tdata[114]} {m_mac_tx_tdata[115]} {m_mac_tx_tdata[116]} {m_mac_tx_tdata[117]} {m_mac_tx_tdata[118]} {m_mac_tx_tdata[119]} {m_mac_tx_tdata[120]} {m_mac_tx_tdata[121]} {m_mac_tx_tdata[122]} {m_mac_tx_tdata[123]} {m_mac_tx_tdata[124]} {m_mac_tx_tdata[125]} {m_mac_tx_tdata[126]} {m_mac_tx_tdata[127]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe1]
set_property port_width 80 [get_debug_ports u_ila_0/probe1]
connect_debug_port u_ila_0/probe1 [get_nets [list {s_client_tx_tdata[0]} {s_client_tx_tdata[1]} {s_client_tx_tdata[2]} {s_client_tx_tdata[3]} {s_client_tx_tdata[4]} {s_client_tx_tdata[5]} {s_client_tx_tdata[6]} {s_client_tx_tdata[7]} {s_client_tx_tdata[8]} {s_client_tx_tdata[9]} {s_client_tx_tdata[10]} {s_client_tx_tdata[11]} {s_client_tx_tdata[12]} {s_client_tx_tdata[13]} {s_client_tx_tdata[14]} {s_client_tx_tdata[15]} {s_client_tx_tdata[16]} {s_client_tx_tdata[17]} {s_client_tx_tdata[18]} {s_client_tx_tdata[19]} {s_client_tx_tdata[20]} {s_client_tx_tdata[21]} {s_client_tx_tdata[22]} {s_client_tx_tdata[23]} {s_client_tx_tdata[24]} {s_client_tx_tdata[25]} {s_client_tx_tdata[26]} {s_client_tx_tdata[27]} {s_client_tx_tdata[28]} {s_client_tx_tdata[29]} {s_client_tx_tdata[30]} {s_client_tx_tdata[31]} {s_client_tx_tdata[32]} {s_client_tx_tdata[33]} {s_client_tx_tdata[34]} {s_client_tx_tdata[35]} {s_client_tx_tdata[36]} {s_client_tx_tdata[37]} {s_client_tx_tdata[38]} {s_client_tx_tdata[39]} {s_client_tx_tdata[40]} {s_client_tx_tdata[41]} {s_client_tx_tdata[42]} {s_client_tx_tdata[43]} {s_client_tx_tdata[44]} {s_client_tx_tdata[45]} {s_client_tx_tdata[46]} {s_client_tx_tdata[47]} {s_client_tx_tdata[48]} {s_client_tx_tdata[49]} {s_client_tx_tdata[50]} {s_client_tx_tdata[51]} {s_client_tx_tdata[52]} {s_client_tx_tdata[53]} {s_client_tx_tdata[54]} {s_client_tx_tdata[55]} {s_client_tx_tdata[56]} {s_client_tx_tdata[57]} {s_client_tx_tdata[58]} {s_client_tx_tdata[59]} {s_client_tx_tdata[60]} {s_client_tx_tdata[61]} {s_client_tx_tdata[62]} {s_client_tx_tdata[63]} {s_client_tx_tdata[64]} {s_client_tx_tdata[65]} {s_client_tx_tdata[66]} {s_client_tx_tdata[67]} {s_client_tx_tdata[68]} {s_client_tx_tdata[69]} {s_client_tx_tdata[70]} {s_client_tx_tdata[71]} {s_client_tx_tdata[72]} {s_client_tx_tdata[73]} {s_client_tx_tdata[74]} {s_client_tx_tdata[75]} {s_client_tx_tdata[76]} {s_client_tx_tdata[77]} {s_client_tx_tdata[78]} {s_client_tx_tdata[79]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe2]
set_property port_width 128 [get_debug_ports u_ila_0/probe2]
connect_debug_port u_ila_0/probe2 [get_nets [list {m_client_rx_tdata[0]} {m_client_rx_tdata[1]} {m_client_rx_tdata[2]} {m_client_rx_tdata[3]} {m_client_rx_tdata[4]} {m_client_rx_tdata[5]} {m_client_rx_tdata[6]} {m_client_rx_tdata[7]} {m_client_rx_tdata[8]} {m_client_rx_tdata[9]} {m_client_rx_tdata[10]} {m_client_rx_tdata[11]} {m_client_rx_tdata[12]} {m_client_rx_tdata[13]} {m_client_rx_tdata[14]} {m_client_rx_tdata[15]} {m_client_rx_tdata[16]} {m_client_rx_tdata[17]} {m_client_rx_tdata[18]} {m_client_rx_tdata[19]} {m_client_rx_tdata[20]} {m_client_rx_tdata[21]} {m_client_rx_tdata[22]} {m_client_rx_tdata[23]} {m_client_rx_tdata[24]} {m_client_rx_tdata[25]} {m_client_rx_tdata[26]} {m_client_rx_tdata[27]} {m_client_rx_tdata[28]} {m_client_rx_tdata[29]} {m_client_rx_tdata[30]} {m_client_rx_tdata[31]} {m_client_rx_tdata[32]} {m_client_rx_tdata[33]} {m_client_rx_tdata[34]} {m_client_rx_tdata[35]} {m_client_rx_tdata[36]} {m_client_rx_tdata[37]} {m_client_rx_tdata[38]} {m_client_rx_tdata[39]} {m_client_rx_tdata[40]} {m_client_rx_tdata[41]} {m_client_rx_tdata[42]} {m_client_rx_tdata[43]} {m_client_rx_tdata[44]} {m_client_rx_tdata[45]} {m_client_rx_tdata[46]} {m_client_rx_tdata[47]} {m_client_rx_tdata[48]} {m_client_rx_tdata[49]} {m_client_rx_tdata[50]} {m_client_rx_tdata[51]} {m_client_rx_tdata[52]} {m_client_rx_tdata[53]} {m_client_rx_tdata[54]} {m_client_rx_tdata[55]} {m_client_rx_tdata[56]} {m_client_rx_tdata[57]} {m_client_rx_tdata[58]} {m_client_rx_tdata[59]} {m_client_rx_tdata[60]} {m_client_rx_tdata[61]} {m_client_rx_tdata[62]} {m_client_rx_tdata[63]} {m_client_rx_tdata[64]} {m_client_rx_tdata[65]} {m_client_rx_tdata[66]} {m_client_rx_tdata[67]} {m_client_rx_tdata[68]} {m_client_rx_tdata[69]} {m_client_rx_tdata[70]} {m_client_rx_tdata[71]} {m_client_rx_tdata[72]} {m_client_rx_tdata[73]} {m_client_rx_tdata[74]} {m_client_rx_tdata[75]} {m_client_rx_tdata[76]} {m_client_rx_tdata[77]} {m_client_rx_tdata[78]} {m_client_rx_tdata[79]} {m_client_rx_tdata[80]} {m_client_rx_tdata[81]} {m_client_rx_tdata[82]} {m_client_rx_tdata[83]} {m_client_rx_tdata[84]} {m_client_rx_tdata[85]} {m_client_rx_tdata[86]} {m_client_rx_tdata[87]} {m_client_rx_tdata[88]} {m_client_rx_tdata[89]} {m_client_rx_tdata[90]} {m_client_rx_tdata[91]} {m_client_rx_tdata[92]} {m_client_rx_tdata[93]} {m_client_rx_tdata[94]} {m_client_rx_tdata[95]} {m_client_rx_tdata[96]} {m_client_rx_tdata[97]} {m_client_rx_tdata[98]} {m_client_rx_tdata[99]} {m_client_rx_tdata[100]} {m_client_rx_tdata[101]} {m_client_rx_tdata[102]} {m_client_rx_tdata[103]} {m_client_rx_tdata[104]} {m_client_rx_tdata[105]} {m_client_rx_tdata[106]} {m_client_rx_tdata[107]} {m_client_rx_tdata[108]} {m_client_rx_tdata[109]} {m_client_rx_tdata[110]} {m_client_rx_tdata[111]} {m_client_rx_tdata[112]} {m_client_rx_tdata[113]} {m_client_rx_tdata[114]} {m_client_rx_tdata[115]} {m_client_rx_tdata[116]} {m_client_rx_tdata[117]} {m_client_rx_tdata[118]} {m_client_rx_tdata[119]} {m_client_rx_tdata[120]} {m_client_rx_tdata[121]} {m_client_rx_tdata[122]} {m_client_rx_tdata[123]} {m_client_rx_tdata[124]} {m_client_rx_tdata[125]} {m_client_rx_tdata[126]} {m_client_rx_tdata[127]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe3]
set_property port_width 16 [get_debug_ports u_ila_0/probe3]
connect_debug_port u_ila_0/probe3 [get_nets [list {m_server_rx_tdata[0]} {m_server_rx_tdata[1]} {m_server_rx_tdata[2]} {m_server_rx_tdata[3]} {m_server_rx_tdata[4]} {m_server_rx_tdata[5]} {m_server_rx_tdata[6]} {m_server_rx_tdata[7]} {m_server_rx_tdata[8]} {m_server_rx_tdata[9]} {m_server_rx_tdata[10]} {m_server_rx_tdata[11]} {m_server_rx_tdata[12]} {m_server_rx_tdata[13]} {m_server_rx_tdata[14]} {m_server_rx_tdata[15]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe4]
set_property port_width 128 [get_debug_ports u_ila_0/probe4]
connect_debug_port u_ila_0/probe4 [get_nets [list {s_mac_rx_tdata[0]} {s_mac_rx_tdata[1]} {s_mac_rx_tdata[2]} {s_mac_rx_tdata[3]} {s_mac_rx_tdata[4]} {s_mac_rx_tdata[5]} {s_mac_rx_tdata[6]} {s_mac_rx_tdata[7]} {s_mac_rx_tdata[8]} {s_mac_rx_tdata[9]} {s_mac_rx_tdata[10]} {s_mac_rx_tdata[11]} {s_mac_rx_tdata[12]} {s_mac_rx_tdata[13]} {s_mac_rx_tdata[14]} {s_mac_rx_tdata[15]} {s_mac_rx_tdata[16]} {s_mac_rx_tdata[17]} {s_mac_rx_tdata[18]} {s_mac_rx_tdata[19]} {s_mac_rx_tdata[20]} {s_mac_rx_tdata[21]} {s_mac_rx_tdata[22]} {s_mac_rx_tdata[23]} {s_mac_rx_tdata[24]} {s_mac_rx_tdata[25]} {s_mac_rx_tdata[26]} {s_mac_rx_tdata[27]} {s_mac_rx_tdata[28]} {s_mac_rx_tdata[29]} {s_mac_rx_tdata[30]} {s_mac_rx_tdata[31]} {s_mac_rx_tdata[32]} {s_mac_rx_tdata[33]} {s_mac_rx_tdata[34]} {s_mac_rx_tdata[35]} {s_mac_rx_tdata[36]} {s_mac_rx_tdata[37]} {s_mac_rx_tdata[38]} {s_mac_rx_tdata[39]} {s_mac_rx_tdata[40]} {s_mac_rx_tdata[41]} {s_mac_rx_tdata[42]} {s_mac_rx_tdata[43]} {s_mac_rx_tdata[44]} {s_mac_rx_tdata[45]} {s_mac_rx_tdata[46]} {s_mac_rx_tdata[47]} {s_mac_rx_tdata[48]} {s_mac_rx_tdata[49]} {s_mac_rx_tdata[50]} {s_mac_rx_tdata[51]} {s_mac_rx_tdata[52]} {s_mac_rx_tdata[53]} {s_mac_rx_tdata[54]} {s_mac_rx_tdata[55]} {s_mac_rx_tdata[56]} {s_mac_rx_tdata[57]} {s_mac_rx_tdata[58]} {s_mac_rx_tdata[59]} {s_mac_rx_tdata[60]} {s_mac_rx_tdata[61]} {s_mac_rx_tdata[62]} {s_mac_rx_tdata[63]} {s_mac_rx_tdata[64]} {s_mac_rx_tdata[65]} {s_mac_rx_tdata[66]} {s_mac_rx_tdata[67]} {s_mac_rx_tdata[68]} {s_mac_rx_tdata[69]} {s_mac_rx_tdata[70]} {s_mac_rx_tdata[71]} {s_mac_rx_tdata[72]} {s_mac_rx_tdata[73]} {s_mac_rx_tdata[74]} {s_mac_rx_tdata[75]} {s_mac_rx_tdata[76]} {s_mac_rx_tdata[77]} {s_mac_rx_tdata[78]} {s_mac_rx_tdata[79]} {s_mac_rx_tdata[80]} {s_mac_rx_tdata[81]} {s_mac_rx_tdata[82]} {s_mac_rx_tdata[83]} {s_mac_rx_tdata[84]} {s_mac_rx_tdata[85]} {s_mac_rx_tdata[86]} {s_mac_rx_tdata[87]} {s_mac_rx_tdata[88]} {s_mac_rx_tdata[89]} {s_mac_rx_tdata[90]} {s_mac_rx_tdata[91]} {s_mac_rx_tdata[92]} {s_mac_rx_tdata[93]} {s_mac_rx_tdata[94]} {s_mac_rx_tdata[95]} {s_mac_rx_tdata[96]} {s_mac_rx_tdata[97]} {s_mac_rx_tdata[98]} {s_mac_rx_tdata[99]} {s_mac_rx_tdata[100]} {s_mac_rx_tdata[101]} {s_mac_rx_tdata[102]} {s_mac_rx_tdata[103]} {s_mac_rx_tdata[104]} {s_mac_rx_tdata[105]} {s_mac_rx_tdata[106]} {s_mac_rx_tdata[107]} {s_mac_rx_tdata[108]} {s_mac_rx_tdata[109]} {s_mac_rx_tdata[110]} {s_mac_rx_tdata[111]} {s_mac_rx_tdata[112]} {s_mac_rx_tdata[113]} {s_mac_rx_tdata[114]} {s_mac_rx_tdata[115]} {s_mac_rx_tdata[116]} {s_mac_rx_tdata[117]} {s_mac_rx_tdata[118]} {s_mac_rx_tdata[119]} {s_mac_rx_tdata[120]} {s_mac_rx_tdata[121]} {s_mac_rx_tdata[122]} {s_mac_rx_tdata[123]} {s_mac_rx_tdata[124]} {s_mac_rx_tdata[125]} {s_mac_rx_tdata[126]} {s_mac_rx_tdata[127]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe5]
set_property port_width 16 [get_debug_ports u_ila_0/probe5]
connect_debug_port u_ila_0/probe5 [get_nets [list {decoder/tdata[0]} {decoder/tdata[1]} {decoder/tdata[2]} {decoder/tdata[3]} {decoder/tdata[4]} {decoder/tdata[5]} {decoder/tdata[6]} {decoder/tdata[7]} {decoder/tdata[8]} {decoder/tdata[9]} {decoder/tdata[10]} {decoder/tdata[11]} {decoder/tdata[12]} {decoder/tdata[13]} {decoder/tdata[14]} {decoder/tdata[15]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe6]
set_property port_width 32 [get_debug_ports u_ila_0/probe6]
connect_debug_port u_ila_0/probe6 [get_nets [list {decoder/addr[0]} {decoder/addr[1]} {decoder/addr[2]} {decoder/addr[3]} {decoder/addr[4]} {decoder/addr[5]} {decoder/addr[6]} {decoder/addr[7]} {decoder/addr[8]} {decoder/addr[9]} {decoder/addr[10]} {decoder/addr[11]} {decoder/addr[12]} {decoder/addr[13]} {decoder/addr[14]} {decoder/addr[15]} {decoder/addr[16]} {decoder/addr[17]} {decoder/addr[18]} {decoder/addr[19]} {decoder/addr[20]} {decoder/addr[21]} {decoder/addr[22]} {decoder/addr[23]} {decoder/addr[24]} {decoder/addr[25]} {decoder/addr[26]} {decoder/addr[27]} {decoder/addr[28]} {decoder/addr[29]} {decoder/addr[30]} {decoder/addr[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe7]
set_property port_width 16 [get_debug_ports u_ila_0/probe7]
connect_debug_port u_ila_0/probe7 [get_nets [list {decoder/dac_data_buffer[0][0]} {decoder/dac_data_buffer[0][1]} {decoder/dac_data_buffer[0][2]} {decoder/dac_data_buffer[0][3]} {decoder/dac_data_buffer[0][4]} {decoder/dac_data_buffer[0][5]} {decoder/dac_data_buffer[0][6]} {decoder/dac_data_buffer[0][7]} {decoder/dac_data_buffer[0][8]} {decoder/dac_data_buffer[0][9]} {decoder/dac_data_buffer[0][10]} {decoder/dac_data_buffer[0][11]} {decoder/dac_data_buffer[0][12]} {decoder/dac_data_buffer[0][13]} {decoder/dac_data_buffer[0][14]} {decoder/dac_data_buffer[0][15]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe8]
set_property port_width 16 [get_debug_ports u_ila_0/probe8]
connect_debug_port u_ila_0/probe8 [get_nets [list {decoder/dac_data_buffer[1][0]} {decoder/dac_data_buffer[1][1]} {decoder/dac_data_buffer[1][2]} {decoder/dac_data_buffer[1][3]} {decoder/dac_data_buffer[1][4]} {decoder/dac_data_buffer[1][5]} {decoder/dac_data_buffer[1][6]} {decoder/dac_data_buffer[1][7]} {decoder/dac_data_buffer[1][8]} {decoder/dac_data_buffer[1][9]} {decoder/dac_data_buffer[1][10]} {decoder/dac_data_buffer[1][11]} {decoder/dac_data_buffer[1][12]} {decoder/dac_data_buffer[1][13]} {decoder/dac_data_buffer[1][14]} {decoder/dac_data_buffer[1][15]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe9]
set_property port_width 16 [get_debug_ports u_ila_0/probe9]
connect_debug_port u_ila_0/probe9 [get_nets [list {decoder/dac_data_buffer[2][0]} {decoder/dac_data_buffer[2][1]} {decoder/dac_data_buffer[2][2]} {decoder/dac_data_buffer[2][3]} {decoder/dac_data_buffer[2][4]} {decoder/dac_data_buffer[2][5]} {decoder/dac_data_buffer[2][6]} {decoder/dac_data_buffer[2][7]} {decoder/dac_data_buffer[2][8]} {decoder/dac_data_buffer[2][9]} {decoder/dac_data_buffer[2][10]} {decoder/dac_data_buffer[2][11]} {decoder/dac_data_buffer[2][12]} {decoder/dac_data_buffer[2][13]} {decoder/dac_data_buffer[2][14]} {decoder/dac_data_buffer[2][15]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe10]
set_property port_width 16 [get_debug_ports u_ila_0/probe10]
connect_debug_port u_ila_0/probe10 [get_nets [list {decoder/dac_data_buffer[3][0]} {decoder/dac_data_buffer[3][1]} {decoder/dac_data_buffer[3][2]} {decoder/dac_data_buffer[3][3]} {decoder/dac_data_buffer[3][4]} {decoder/dac_data_buffer[3][5]} {decoder/dac_data_buffer[3][6]} {decoder/dac_data_buffer[3][7]} {decoder/dac_data_buffer[3][8]} {decoder/dac_data_buffer[3][9]} {decoder/dac_data_buffer[3][10]} {decoder/dac_data_buffer[3][11]} {decoder/dac_data_buffer[3][12]} {decoder/dac_data_buffer[3][13]} {decoder/dac_data_buffer[3][14]} {decoder/dac_data_buffer[3][15]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe11]
set_property port_width 32 [get_debug_ports u_ila_0/probe11]
connect_debug_port u_ila_0/probe11 [get_nets [list {decoder/fc[0]} {decoder/fc[1]} {decoder/fc[2]} {decoder/fc[3]} {decoder/fc[4]} {decoder/fc[5]} {decoder/fc[6]} {decoder/fc[7]} {decoder/fc[8]} {decoder/fc[9]} {decoder/fc[10]} {decoder/fc[11]} {decoder/fc[12]} {decoder/fc[13]} {decoder/fc[14]} {decoder/fc[15]} {decoder/fc[16]} {decoder/fc[17]} {decoder/fc[18]} {decoder/fc[19]} {decoder/fc[20]} {decoder/fc[21]} {decoder/fc[22]} {decoder/fc[23]} {decoder/fc[24]} {decoder/fc[25]} {decoder/fc[26]} {decoder/fc[27]} {decoder/fc[28]} {decoder/fc[29]} {decoder/fc[30]} {decoder/fc[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe12]
set_property port_width 1 [get_debug_ports u_ila_0/probe12]
connect_debug_port u_ila_0/probe12 [get_nets [list m_client_rx_tready]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe13]
set_property port_width 1 [get_debug_ports u_ila_0/probe13]
connect_debug_port u_ila_0/probe13 [get_nets [list m_client_rx_tvalid]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe14]
set_property port_width 1 [get_debug_ports u_ila_0/probe14]
connect_debug_port u_ila_0/probe14 [get_nets [list m_mac_tx_tready]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe15]
set_property port_width 1 [get_debug_ports u_ila_0/probe15]
connect_debug_port u_ila_0/probe15 [get_nets [list m_mac_tx_tvalid]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe16]
set_property port_width 1 [get_debug_ports u_ila_0/probe16]
connect_debug_port u_ila_0/probe16 [get_nets [list m_server_rx_tready]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe17]
set_property port_width 1 [get_debug_ports u_ila_0/probe17]
connect_debug_port u_ila_0/probe17 [get_nets [list m_server_rx_tvalid]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe18]
set_property port_width 1 [get_debug_ports u_ila_0/probe18]
connect_debug_port u_ila_0/probe18 [get_nets [list decoder/pos]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe19]
set_property port_width 1 [get_debug_ports u_ila_0/probe19]
connect_debug_port u_ila_0/probe19 [get_nets [list s_client_tx_tready]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe20]
set_property port_width 1 [get_debug_ports u_ila_0/probe20]
connect_debug_port u_ila_0/probe20 [get_nets [list s_client_tx_tvalid]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe21]
set_property port_width 1 [get_debug_ports u_ila_0/probe21]
connect_debug_port u_ila_0/probe21 [get_nets [list s_mac_rx_tready]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe22]
set_property port_width 1 [get_debug_ports u_ila_0/probe22]
connect_debug_port u_ila_0/probe22 [get_nets [list s_mac_rx_tvalid]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe23]
set_property port_width 1 [get_debug_ports u_ila_0/probe23]
connect_debug_port u_ila_0/probe23 [get_nets [list decoder/tlast]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe24]
set_property port_width 1 [get_debug_ports u_ila_0/probe24]
connect_debug_port u_ila_0/probe24 [get_nets [list decoder/tvalid]]
create_debug_core u_ila_1 ila
set_property ALL_PROBE_SAME_MU true [get_debug_cores u_ila_1]
set_property ALL_PROBE_SAME_MU_CNT 1 [get_debug_cores u_ila_1]
set_property C_ADV_TRIGGER false [get_debug_cores u_ila_1]
set_property C_DATA_DEPTH 2048 [get_debug_cores u_ila_1]
set_property C_EN_STRG_QUAL false [get_debug_cores u_ila_1]
set_property C_INPUT_PIPE_STAGES 0 [get_debug_cores u_ila_1]
set_property C_TRIGIN_EN false [get_debug_cores u_ila_1]
set_property C_TRIGOUT_EN false [get_debug_cores u_ila_1]
set_property port_width 1 [get_debug_ports u_ila_1/clk]
connect_debug_port u_ila_1/clk [get_nets [list  rgmii_to_gmii_rx_inst/clk_rx]]
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe0]
set_property port_width 8 [get_debug_ports u_ila_1/probe0]
connect_debug_port u_ila_1/probe0 [get_nets [list {addr_sw[0]} {addr_sw[1]} {addr_sw[2]} {addr_sw[3]} {addr_sw[4]} {addr_sw[5]} {addr_sw[6]} {addr_sw[7]}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe1]
set_property port_width 2 [get_debug_ports u_ila_1/probe1]
connect_debug_port u_ila_1/probe1 [get_nets [list {clock_speed[0]} {clock_speed[1]}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe2]
set_property port_width 8 [get_debug_ports u_ila_1/probe2]
connect_debug_port u_ila_1/probe2 [get_nets [list {gmii_txd[0]} {gmii_txd[1]} {gmii_txd[2]} {gmii_txd[3]} {gmii_txd[4]} {gmii_txd[5]} {gmii_txd[6]} {gmii_txd[7]}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe3]
set_property port_width 8 [get_debug_ports u_ila_1/probe3]
connect_debug_port u_ila_1/probe3 [get_nets [list {gmii_rxd[0]} {gmii_rxd[1]} {gmii_rxd[2]} {gmii_rxd[3]} {gmii_rxd[4]} {gmii_rxd[5]} {gmii_rxd[6]} {gmii_rxd[7]}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe4]
set_property port_width 1 [get_debug_ports u_ila_1/probe4]
connect_debug_port u_ila_1/probe4 [get_nets [list duplex_status]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe5]
set_property port_width 1 [get_debug_ports u_ila_1/probe5]
connect_debug_port u_ila_1/probe5 [get_nets [list Eth_init]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe6]
set_property port_width 1 [get_debug_ports u_ila_1/probe6]
connect_debug_port u_ila_1/probe6 [get_nets [list gmii_rx_dv]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe7]
set_property port_width 1 [get_debug_ports u_ila_1/probe7]
connect_debug_port u_ila_1/probe7 [get_nets [list gmii_rx_er]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe8]
set_property port_width 1 [get_debug_ports u_ila_1/probe8]
connect_debug_port u_ila_1/probe8 [get_nets [list gmii_tx_en]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe9]
set_property port_width 1 [get_debug_ports u_ila_1/probe9]
connect_debug_port u_ila_1/probe9 [get_nets [list gmii_tx_er]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe10]
set_property port_width 1 [get_debug_ports u_ila_1/probe10]
connect_debug_port u_ila_1/probe10 [get_nets [list link_status]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe11]
set_property port_width 1 [get_debug_ports u_ila_1/probe11]
connect_debug_port u_ila_1/probe11 [get_nets [list update]]
create_debug_core u_ila_2 ila
set_property ALL_PROBE_SAME_MU true [get_debug_cores u_ila_2]
set_property ALL_PROBE_SAME_MU_CNT 1 [get_debug_cores u_ila_2]
set_property C_ADV_TRIGGER false [get_debug_cores u_ila_2]
set_property C_DATA_DEPTH 2048 [get_debug_cores u_ila_2]
set_property C_EN_STRG_QUAL false [get_debug_cores u_ila_2]
set_property C_INPUT_PIPE_STAGES 0 [get_debug_cores u_ila_2]
set_property C_TRIGIN_EN false [get_debug_cores u_ila_2]
set_property C_TRIGOUT_EN false [get_debug_cores u_ila_2]
set_property port_width 1 [get_debug_ports u_ila_2/clk]
connect_debug_port u_ila_2/clk [get_nets [list clk25]]
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_2/probe0]
set_property port_width 3 [get_debug_ports u_ila_2/probe0]
connect_debug_port u_ila_2/probe0 [get_nets [list {dac_loop[3].dac_inist/dac_state[0]} {dac_loop[3].dac_inist/dac_state[1]} {dac_loop[3].dac_inist/dac_state[2]}]]
create_debug_port u_ila_2 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_2/probe1]
set_property port_width 24 [get_debug_ports u_ila_2/probe1]
connect_debug_port u_ila_2/probe1 [get_nets [list {dac_loop[3].dac_inist/data[0]} {dac_loop[3].dac_inist/data[1]} {dac_loop[3].dac_inist/data[2]} {dac_loop[3].dac_inist/data[3]} {dac_loop[3].dac_inist/data[4]} {dac_loop[3].dac_inist/data[5]} {dac_loop[3].dac_inist/data[6]} {dac_loop[3].dac_inist/data[7]} {dac_loop[3].dac_inist/data[8]} {dac_loop[3].dac_inist/data[9]} {dac_loop[3].dac_inist/data[10]} {dac_loop[3].dac_inist/data[11]} {dac_loop[3].dac_inist/data[12]} {dac_loop[3].dac_inist/data[13]} {dac_loop[3].dac_inist/data[14]} {dac_loop[3].dac_inist/data[15]} {dac_loop[3].dac_inist/data[16]} {dac_loop[3].dac_inist/data[17]} {dac_loop[3].dac_inist/data[18]} {dac_loop[3].dac_inist/data[19]} {dac_loop[3].dac_inist/data[20]} {dac_loop[3].dac_inist/data[21]} {dac_loop[3].dac_inist/data[22]} {dac_loop[3].dac_inist/data[23]}]]
create_debug_port u_ila_2 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_2/probe2]
set_property port_width 32 [get_debug_ports u_ila_2/probe2]
connect_debug_port u_ila_2/probe2 [get_nets [list {dac_loop[3].dac_inist/cnt[0]} {dac_loop[3].dac_inist/cnt[1]} {dac_loop[3].dac_inist/cnt[2]} {dac_loop[3].dac_inist/cnt[3]} {dac_loop[3].dac_inist/cnt[4]} {dac_loop[3].dac_inist/cnt[5]} {dac_loop[3].dac_inist/cnt[6]} {dac_loop[3].dac_inist/cnt[7]} {dac_loop[3].dac_inist/cnt[8]} {dac_loop[3].dac_inist/cnt[9]} {dac_loop[3].dac_inist/cnt[10]} {dac_loop[3].dac_inist/cnt[11]} {dac_loop[3].dac_inist/cnt[12]} {dac_loop[3].dac_inist/cnt[13]} {dac_loop[3].dac_inist/cnt[14]} {dac_loop[3].dac_inist/cnt[15]} {dac_loop[3].dac_inist/cnt[16]} {dac_loop[3].dac_inist/cnt[17]} {dac_loop[3].dac_inist/cnt[18]} {dac_loop[3].dac_inist/cnt[19]} {dac_loop[3].dac_inist/cnt[20]} {dac_loop[3].dac_inist/cnt[21]} {dac_loop[3].dac_inist/cnt[22]} {dac_loop[3].dac_inist/cnt[23]} {dac_loop[3].dac_inist/cnt[24]} {dac_loop[3].dac_inist/cnt[25]} {dac_loop[3].dac_inist/cnt[26]} {dac_loop[3].dac_inist/cnt[27]} {dac_loop[3].dac_inist/cnt[28]} {dac_loop[3].dac_inist/cnt[29]} {dac_loop[3].dac_inist/cnt[30]} {dac_loop[3].dac_inist/cnt[31]}]]
create_debug_port u_ila_2 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_2/probe3]
set_property port_width 24 [get_debug_ports u_ila_2/probe3]
connect_debug_port u_ila_2/probe3 [get_nets [list {dac_loop[3].dac_inist/dac_ad5760_inst/sig_dac_data_sr[0]} {dac_loop[3].dac_inist/dac_ad5760_inst/sig_dac_data_sr[1]} {dac_loop[3].dac_inist/dac_ad5760_inst/sig_dac_data_sr[2]} {dac_loop[3].dac_inist/dac_ad5760_inst/sig_dac_data_sr[3]} {dac_loop[3].dac_inist/dac_ad5760_inst/sig_dac_data_sr[4]} {dac_loop[3].dac_inist/dac_ad5760_inst/sig_dac_data_sr[5]} {dac_loop[3].dac_inist/dac_ad5760_inst/sig_dac_data_sr[6]} {dac_loop[3].dac_inist/dac_ad5760_inst/sig_dac_data_sr[7]} {dac_loop[3].dac_inist/dac_ad5760_inst/sig_dac_data_sr[8]} {dac_loop[3].dac_inist/dac_ad5760_inst/sig_dac_data_sr[9]} {dac_loop[3].dac_inist/dac_ad5760_inst/sig_dac_data_sr[10]} {dac_loop[3].dac_inist/dac_ad5760_inst/sig_dac_data_sr[11]} {dac_loop[3].dac_inist/dac_ad5760_inst/sig_dac_data_sr[12]} {dac_loop[3].dac_inist/dac_ad5760_inst/sig_dac_data_sr[13]} {dac_loop[3].dac_inist/dac_ad5760_inst/sig_dac_data_sr[14]} {dac_loop[3].dac_inist/dac_ad5760_inst/sig_dac_data_sr[15]} {dac_loop[3].dac_inist/dac_ad5760_inst/sig_dac_data_sr[16]} {dac_loop[3].dac_inist/dac_ad5760_inst/sig_dac_data_sr[17]} {dac_loop[3].dac_inist/dac_ad5760_inst/sig_dac_data_sr[18]} {dac_loop[3].dac_inist/dac_ad5760_inst/sig_dac_data_sr[19]} {dac_loop[3].dac_inist/dac_ad5760_inst/sig_dac_data_sr[20]} {dac_loop[3].dac_inist/dac_ad5760_inst/sig_dac_data_sr[21]} {dac_loop[3].dac_inist/dac_ad5760_inst/sig_dac_data_sr[22]} {dac_loop[3].dac_inist/dac_ad5760_inst/sig_dac_data_sr[23]}]]
create_debug_port u_ila_2 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_2/probe4]
set_property port_width 5 [get_debug_ports u_ila_2/probe4]
connect_debug_port u_ila_2/probe4 [get_nets [list {dac_loop[2].dac_inist/dac_ad5760_inst/sig_bit_count[0]} {dac_loop[2].dac_inist/dac_ad5760_inst/sig_bit_count[1]} {dac_loop[2].dac_inist/dac_ad5760_inst/sig_bit_count[2]} {dac_loop[2].dac_inist/dac_ad5760_inst/sig_bit_count[3]} {dac_loop[2].dac_inist/dac_ad5760_inst/sig_bit_count[4]}]]
create_debug_port u_ila_2 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_2/probe5]
set_property port_width 24 [get_debug_ports u_ila_2/probe5]
connect_debug_port u_ila_2/probe5 [get_nets [list {dac_loop[2].dac_inist/dac_ad5760_inst/sig_dac_data_sr[0]} {dac_loop[2].dac_inist/dac_ad5760_inst/sig_dac_data_sr[1]} {dac_loop[2].dac_inist/dac_ad5760_inst/sig_dac_data_sr[2]} {dac_loop[2].dac_inist/dac_ad5760_inst/sig_dac_data_sr[3]} {dac_loop[2].dac_inist/dac_ad5760_inst/sig_dac_data_sr[4]} {dac_loop[2].dac_inist/dac_ad5760_inst/sig_dac_data_sr[5]} {dac_loop[2].dac_inist/dac_ad5760_inst/sig_dac_data_sr[6]} {dac_loop[2].dac_inist/dac_ad5760_inst/sig_dac_data_sr[7]} {dac_loop[2].dac_inist/dac_ad5760_inst/sig_dac_data_sr[8]} {dac_loop[2].dac_inist/dac_ad5760_inst/sig_dac_data_sr[9]} {dac_loop[2].dac_inist/dac_ad5760_inst/sig_dac_data_sr[10]} {dac_loop[2].dac_inist/dac_ad5760_inst/sig_dac_data_sr[11]} {dac_loop[2].dac_inist/dac_ad5760_inst/sig_dac_data_sr[12]} {dac_loop[2].dac_inist/dac_ad5760_inst/sig_dac_data_sr[13]} {dac_loop[2].dac_inist/dac_ad5760_inst/sig_dac_data_sr[14]} {dac_loop[2].dac_inist/dac_ad5760_inst/sig_dac_data_sr[15]} {dac_loop[2].dac_inist/dac_ad5760_inst/sig_dac_data_sr[16]} {dac_loop[2].dac_inist/dac_ad5760_inst/sig_dac_data_sr[17]} {dac_loop[2].dac_inist/dac_ad5760_inst/sig_dac_data_sr[18]} {dac_loop[2].dac_inist/dac_ad5760_inst/sig_dac_data_sr[19]} {dac_loop[2].dac_inist/dac_ad5760_inst/sig_dac_data_sr[20]} {dac_loop[2].dac_inist/dac_ad5760_inst/sig_dac_data_sr[21]} {dac_loop[2].dac_inist/dac_ad5760_inst/sig_dac_data_sr[22]} {dac_loop[2].dac_inist/dac_ad5760_inst/sig_dac_data_sr[23]}]]
create_debug_port u_ila_2 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_2/probe6]
set_property port_width 24 [get_debug_ports u_ila_2/probe6]
connect_debug_port u_ila_2/probe6 [get_nets [list {dac_loop[1].dac_inist/data[0]} {dac_loop[1].dac_inist/data[1]} {dac_loop[1].dac_inist/data[2]} {dac_loop[1].dac_inist/data[3]} {dac_loop[1].dac_inist/data[4]} {dac_loop[1].dac_inist/data[5]} {dac_loop[1].dac_inist/data[6]} {dac_loop[1].dac_inist/data[7]} {dac_loop[1].dac_inist/data[8]} {dac_loop[1].dac_inist/data[9]} {dac_loop[1].dac_inist/data[10]} {dac_loop[1].dac_inist/data[11]} {dac_loop[1].dac_inist/data[12]} {dac_loop[1].dac_inist/data[13]} {dac_loop[1].dac_inist/data[14]} {dac_loop[1].dac_inist/data[15]} {dac_loop[1].dac_inist/data[16]} {dac_loop[1].dac_inist/data[17]} {dac_loop[1].dac_inist/data[18]} {dac_loop[1].dac_inist/data[19]} {dac_loop[1].dac_inist/data[20]} {dac_loop[1].dac_inist/data[21]} {dac_loop[1].dac_inist/data[22]} {dac_loop[1].dac_inist/data[23]}]]
create_debug_port u_ila_2 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_2/probe7]
set_property port_width 3 [get_debug_ports u_ila_2/probe7]
connect_debug_port u_ila_2/probe7 [get_nets [list {dac_loop[1].dac_inist/dac_state[0]} {dac_loop[1].dac_inist/dac_state[1]} {dac_loop[1].dac_inist/dac_state[2]}]]
create_debug_port u_ila_2 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_2/probe8]
set_property port_width 24 [get_debug_ports u_ila_2/probe8]
connect_debug_port u_ila_2/probe8 [get_nets [list {dac_loop[2].dac_inist/data[0]} {dac_loop[2].dac_inist/data[1]} {dac_loop[2].dac_inist/data[2]} {dac_loop[2].dac_inist/data[3]} {dac_loop[2].dac_inist/data[4]} {dac_loop[2].dac_inist/data[5]} {dac_loop[2].dac_inist/data[6]} {dac_loop[2].dac_inist/data[7]} {dac_loop[2].dac_inist/data[8]} {dac_loop[2].dac_inist/data[9]} {dac_loop[2].dac_inist/data[10]} {dac_loop[2].dac_inist/data[11]} {dac_loop[2].dac_inist/data[12]} {dac_loop[2].dac_inist/data[13]} {dac_loop[2].dac_inist/data[14]} {dac_loop[2].dac_inist/data[15]} {dac_loop[2].dac_inist/data[16]} {dac_loop[2].dac_inist/data[17]} {dac_loop[2].dac_inist/data[18]} {dac_loop[2].dac_inist/data[19]} {dac_loop[2].dac_inist/data[20]} {dac_loop[2].dac_inist/data[21]} {dac_loop[2].dac_inist/data[22]} {dac_loop[2].dac_inist/data[23]}]]
create_debug_port u_ila_2 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_2/probe9]
set_property port_width 3 [get_debug_ports u_ila_2/probe9]
connect_debug_port u_ila_2/probe9 [get_nets [list {dac_loop[2].dac_inist/dac_state[0]} {dac_loop[2].dac_inist/dac_state[1]} {dac_loop[2].dac_inist/dac_state[2]}]]
create_debug_port u_ila_2 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_2/probe10]
set_property port_width 32 [get_debug_ports u_ila_2/probe10]
connect_debug_port u_ila_2/probe10 [get_nets [list {dac_loop[2].dac_inist/cnt[0]} {dac_loop[2].dac_inist/cnt[1]} {dac_loop[2].dac_inist/cnt[2]} {dac_loop[2].dac_inist/cnt[3]} {dac_loop[2].dac_inist/cnt[4]} {dac_loop[2].dac_inist/cnt[5]} {dac_loop[2].dac_inist/cnt[6]} {dac_loop[2].dac_inist/cnt[7]} {dac_loop[2].dac_inist/cnt[8]} {dac_loop[2].dac_inist/cnt[9]} {dac_loop[2].dac_inist/cnt[10]} {dac_loop[2].dac_inist/cnt[11]} {dac_loop[2].dac_inist/cnt[12]} {dac_loop[2].dac_inist/cnt[13]} {dac_loop[2].dac_inist/cnt[14]} {dac_loop[2].dac_inist/cnt[15]} {dac_loop[2].dac_inist/cnt[16]} {dac_loop[2].dac_inist/cnt[17]} {dac_loop[2].dac_inist/cnt[18]} {dac_loop[2].dac_inist/cnt[19]} {dac_loop[2].dac_inist/cnt[20]} {dac_loop[2].dac_inist/cnt[21]} {dac_loop[2].dac_inist/cnt[22]} {dac_loop[2].dac_inist/cnt[23]} {dac_loop[2].dac_inist/cnt[24]} {dac_loop[2].dac_inist/cnt[25]} {dac_loop[2].dac_inist/cnt[26]} {dac_loop[2].dac_inist/cnt[27]} {dac_loop[2].dac_inist/cnt[28]} {dac_loop[2].dac_inist/cnt[29]} {dac_loop[2].dac_inist/cnt[30]} {dac_loop[2].dac_inist/cnt[31]}]]
create_debug_port u_ila_2 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_2/probe11]
set_property port_width 3 [get_debug_ports u_ila_2/probe11]
connect_debug_port u_ila_2/probe11 [get_nets [list {dac_loop[3].dac_inist/dac_ad5760_inst/dac_state[0]} {dac_loop[3].dac_inist/dac_ad5760_inst/dac_state[1]} {dac_loop[3].dac_inist/dac_ad5760_inst/dac_state[2]}]]
create_debug_port u_ila_2 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_2/probe12]
set_property port_width 5 [get_debug_ports u_ila_2/probe12]
connect_debug_port u_ila_2/probe12 [get_nets [list {dac_loop[3].dac_inist/dac_ad5760_inst/sig_bit_count[0]} {dac_loop[3].dac_inist/dac_ad5760_inst/sig_bit_count[1]} {dac_loop[3].dac_inist/dac_ad5760_inst/sig_bit_count[2]} {dac_loop[3].dac_inist/dac_ad5760_inst/sig_bit_count[3]} {dac_loop[3].dac_inist/dac_ad5760_inst/sig_bit_count[4]}]]
create_debug_port u_ila_2 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_2/probe13]
set_property port_width 3 [get_debug_ports u_ila_2/probe13]
connect_debug_port u_ila_2/probe13 [get_nets [list {dac_loop[2].dac_inist/dac_ad5760_inst/dac_state[0]} {dac_loop[2].dac_inist/dac_ad5760_inst/dac_state[1]} {dac_loop[2].dac_inist/dac_ad5760_inst/dac_state[2]}]]
create_debug_port u_ila_2 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_2/probe14]
set_property port_width 5 [get_debug_ports u_ila_2/probe14]
connect_debug_port u_ila_2/probe14 [get_nets [list {dac_loop[0].dac_inist/dac_ad5760_inst/sig_bit_count[0]} {dac_loop[0].dac_inist/dac_ad5760_inst/sig_bit_count[1]} {dac_loop[0].dac_inist/dac_ad5760_inst/sig_bit_count[2]} {dac_loop[0].dac_inist/dac_ad5760_inst/sig_bit_count[3]} {dac_loop[0].dac_inist/dac_ad5760_inst/sig_bit_count[4]}]]
create_debug_port u_ila_2 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_2/probe15]
set_property port_width 24 [get_debug_ports u_ila_2/probe15]
connect_debug_port u_ila_2/probe15 [get_nets [list {dac_loop[0].dac_inist/dac_ad5760_inst/sig_dac_data_sr[0]} {dac_loop[0].dac_inist/dac_ad5760_inst/sig_dac_data_sr[1]} {dac_loop[0].dac_inist/dac_ad5760_inst/sig_dac_data_sr[2]} {dac_loop[0].dac_inist/dac_ad5760_inst/sig_dac_data_sr[3]} {dac_loop[0].dac_inist/dac_ad5760_inst/sig_dac_data_sr[4]} {dac_loop[0].dac_inist/dac_ad5760_inst/sig_dac_data_sr[5]} {dac_loop[0].dac_inist/dac_ad5760_inst/sig_dac_data_sr[6]} {dac_loop[0].dac_inist/dac_ad5760_inst/sig_dac_data_sr[7]} {dac_loop[0].dac_inist/dac_ad5760_inst/sig_dac_data_sr[8]} {dac_loop[0].dac_inist/dac_ad5760_inst/sig_dac_data_sr[9]} {dac_loop[0].dac_inist/dac_ad5760_inst/sig_dac_data_sr[10]} {dac_loop[0].dac_inist/dac_ad5760_inst/sig_dac_data_sr[11]} {dac_loop[0].dac_inist/dac_ad5760_inst/sig_dac_data_sr[12]} {dac_loop[0].dac_inist/dac_ad5760_inst/sig_dac_data_sr[13]} {dac_loop[0].dac_inist/dac_ad5760_inst/sig_dac_data_sr[14]} {dac_loop[0].dac_inist/dac_ad5760_inst/sig_dac_data_sr[15]} {dac_loop[0].dac_inist/dac_ad5760_inst/sig_dac_data_sr[16]} {dac_loop[0].dac_inist/dac_ad5760_inst/sig_dac_data_sr[17]} {dac_loop[0].dac_inist/dac_ad5760_inst/sig_dac_data_sr[18]} {dac_loop[0].dac_inist/dac_ad5760_inst/sig_dac_data_sr[19]} {dac_loop[0].dac_inist/dac_ad5760_inst/sig_dac_data_sr[20]} {dac_loop[0].dac_inist/dac_ad5760_inst/sig_dac_data_sr[21]} {dac_loop[0].dac_inist/dac_ad5760_inst/sig_dac_data_sr[22]} {dac_loop[0].dac_inist/dac_ad5760_inst/sig_dac_data_sr[23]}]]
create_debug_port u_ila_2 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_2/probe16]
set_property port_width 3 [get_debug_ports u_ila_2/probe16]
connect_debug_port u_ila_2/probe16 [get_nets [list {dac_loop[0].dac_inist/dac_ad5760_inst/dac_state[0]} {dac_loop[0].dac_inist/dac_ad5760_inst/dac_state[1]} {dac_loop[0].dac_inist/dac_ad5760_inst/dac_state[2]}]]
create_debug_port u_ila_2 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_2/probe17]
set_property port_width 3 [get_debug_ports u_ila_2/probe17]
connect_debug_port u_ila_2/probe17 [get_nets [list {dac_loop[1].dac_inist/dac_ad5760_inst/dac_state[0]} {dac_loop[1].dac_inist/dac_ad5760_inst/dac_state[1]} {dac_loop[1].dac_inist/dac_ad5760_inst/dac_state[2]}]]
create_debug_port u_ila_2 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_2/probe18]
set_property port_width 24 [get_debug_ports u_ila_2/probe18]
connect_debug_port u_ila_2/probe18 [get_nets [list {dac_loop[0].dac_inist/data[0]} {dac_loop[0].dac_inist/data[1]} {dac_loop[0].dac_inist/data[2]} {dac_loop[0].dac_inist/data[3]} {dac_loop[0].dac_inist/data[4]} {dac_loop[0].dac_inist/data[5]} {dac_loop[0].dac_inist/data[6]} {dac_loop[0].dac_inist/data[7]} {dac_loop[0].dac_inist/data[8]} {dac_loop[0].dac_inist/data[9]} {dac_loop[0].dac_inist/data[10]} {dac_loop[0].dac_inist/data[11]} {dac_loop[0].dac_inist/data[12]} {dac_loop[0].dac_inist/data[13]} {dac_loop[0].dac_inist/data[14]} {dac_loop[0].dac_inist/data[15]} {dac_loop[0].dac_inist/data[16]} {dac_loop[0].dac_inist/data[17]} {dac_loop[0].dac_inist/data[18]} {dac_loop[0].dac_inist/data[19]} {dac_loop[0].dac_inist/data[20]} {dac_loop[0].dac_inist/data[21]} {dac_loop[0].dac_inist/data[22]} {dac_loop[0].dac_inist/data[23]}]]
create_debug_port u_ila_2 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_2/probe19]
set_property port_width 32 [get_debug_ports u_ila_2/probe19]
connect_debug_port u_ila_2/probe19 [get_nets [list {dac_loop[0].dac_inist/cnt[0]} {dac_loop[0].dac_inist/cnt[1]} {dac_loop[0].dac_inist/cnt[2]} {dac_loop[0].dac_inist/cnt[3]} {dac_loop[0].dac_inist/cnt[4]} {dac_loop[0].dac_inist/cnt[5]} {dac_loop[0].dac_inist/cnt[6]} {dac_loop[0].dac_inist/cnt[7]} {dac_loop[0].dac_inist/cnt[8]} {dac_loop[0].dac_inist/cnt[9]} {dac_loop[0].dac_inist/cnt[10]} {dac_loop[0].dac_inist/cnt[11]} {dac_loop[0].dac_inist/cnt[12]} {dac_loop[0].dac_inist/cnt[13]} {dac_loop[0].dac_inist/cnt[14]} {dac_loop[0].dac_inist/cnt[15]} {dac_loop[0].dac_inist/cnt[16]} {dac_loop[0].dac_inist/cnt[17]} {dac_loop[0].dac_inist/cnt[18]} {dac_loop[0].dac_inist/cnt[19]} {dac_loop[0].dac_inist/cnt[20]} {dac_loop[0].dac_inist/cnt[21]} {dac_loop[0].dac_inist/cnt[22]} {dac_loop[0].dac_inist/cnt[23]} {dac_loop[0].dac_inist/cnt[24]} {dac_loop[0].dac_inist/cnt[25]} {dac_loop[0].dac_inist/cnt[26]} {dac_loop[0].dac_inist/cnt[27]} {dac_loop[0].dac_inist/cnt[28]} {dac_loop[0].dac_inist/cnt[29]} {dac_loop[0].dac_inist/cnt[30]} {dac_loop[0].dac_inist/cnt[31]}]]
create_debug_port u_ila_2 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_2/probe20]
set_property port_width 32 [get_debug_ports u_ila_2/probe20]
connect_debug_port u_ila_2/probe20 [get_nets [list {dac_loop[1].dac_inist/cnt[0]} {dac_loop[1].dac_inist/cnt[1]} {dac_loop[1].dac_inist/cnt[2]} {dac_loop[1].dac_inist/cnt[3]} {dac_loop[1].dac_inist/cnt[4]} {dac_loop[1].dac_inist/cnt[5]} {dac_loop[1].dac_inist/cnt[6]} {dac_loop[1].dac_inist/cnt[7]} {dac_loop[1].dac_inist/cnt[8]} {dac_loop[1].dac_inist/cnt[9]} {dac_loop[1].dac_inist/cnt[10]} {dac_loop[1].dac_inist/cnt[11]} {dac_loop[1].dac_inist/cnt[12]} {dac_loop[1].dac_inist/cnt[13]} {dac_loop[1].dac_inist/cnt[14]} {dac_loop[1].dac_inist/cnt[15]} {dac_loop[1].dac_inist/cnt[16]} {dac_loop[1].dac_inist/cnt[17]} {dac_loop[1].dac_inist/cnt[18]} {dac_loop[1].dac_inist/cnt[19]} {dac_loop[1].dac_inist/cnt[20]} {dac_loop[1].dac_inist/cnt[21]} {dac_loop[1].dac_inist/cnt[22]} {dac_loop[1].dac_inist/cnt[23]} {dac_loop[1].dac_inist/cnt[24]} {dac_loop[1].dac_inist/cnt[25]} {dac_loop[1].dac_inist/cnt[26]} {dac_loop[1].dac_inist/cnt[27]} {dac_loop[1].dac_inist/cnt[28]} {dac_loop[1].dac_inist/cnt[29]} {dac_loop[1].dac_inist/cnt[30]} {dac_loop[1].dac_inist/cnt[31]}]]
create_debug_port u_ila_2 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_2/probe21]
set_property port_width 24 [get_debug_ports u_ila_2/probe21]
connect_debug_port u_ila_2/probe21 [get_nets [list {dac_loop[1].dac_inist/dac_ad5760_inst/sig_dac_data_sr[0]} {dac_loop[1].dac_inist/dac_ad5760_inst/sig_dac_data_sr[1]} {dac_loop[1].dac_inist/dac_ad5760_inst/sig_dac_data_sr[2]} {dac_loop[1].dac_inist/dac_ad5760_inst/sig_dac_data_sr[3]} {dac_loop[1].dac_inist/dac_ad5760_inst/sig_dac_data_sr[4]} {dac_loop[1].dac_inist/dac_ad5760_inst/sig_dac_data_sr[5]} {dac_loop[1].dac_inist/dac_ad5760_inst/sig_dac_data_sr[6]} {dac_loop[1].dac_inist/dac_ad5760_inst/sig_dac_data_sr[7]} {dac_loop[1].dac_inist/dac_ad5760_inst/sig_dac_data_sr[8]} {dac_loop[1].dac_inist/dac_ad5760_inst/sig_dac_data_sr[9]} {dac_loop[1].dac_inist/dac_ad5760_inst/sig_dac_data_sr[10]} {dac_loop[1].dac_inist/dac_ad5760_inst/sig_dac_data_sr[11]} {dac_loop[1].dac_inist/dac_ad5760_inst/sig_dac_data_sr[12]} {dac_loop[1].dac_inist/dac_ad5760_inst/sig_dac_data_sr[13]} {dac_loop[1].dac_inist/dac_ad5760_inst/sig_dac_data_sr[14]} {dac_loop[1].dac_inist/dac_ad5760_inst/sig_dac_data_sr[15]} {dac_loop[1].dac_inist/dac_ad5760_inst/sig_dac_data_sr[16]} {dac_loop[1].dac_inist/dac_ad5760_inst/sig_dac_data_sr[17]} {dac_loop[1].dac_inist/dac_ad5760_inst/sig_dac_data_sr[18]} {dac_loop[1].dac_inist/dac_ad5760_inst/sig_dac_data_sr[19]} {dac_loop[1].dac_inist/dac_ad5760_inst/sig_dac_data_sr[20]} {dac_loop[1].dac_inist/dac_ad5760_inst/sig_dac_data_sr[21]} {dac_loop[1].dac_inist/dac_ad5760_inst/sig_dac_data_sr[22]} {dac_loop[1].dac_inist/dac_ad5760_inst/sig_dac_data_sr[23]}]]
create_debug_port u_ila_2 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_2/probe22]
set_property port_width 5 [get_debug_ports u_ila_2/probe22]
connect_debug_port u_ila_2/probe22 [get_nets [list {dac_loop[1].dac_inist/dac_ad5760_inst/sig_bit_count[0]} {dac_loop[1].dac_inist/dac_ad5760_inst/sig_bit_count[1]} {dac_loop[1].dac_inist/dac_ad5760_inst/sig_bit_count[2]} {dac_loop[1].dac_inist/dac_ad5760_inst/sig_bit_count[3]} {dac_loop[1].dac_inist/dac_ad5760_inst/sig_bit_count[4]}]]
create_debug_port u_ila_2 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_2/probe23]
set_property port_width 3 [get_debug_ports u_ila_2/probe23]
connect_debug_port u_ila_2/probe23 [get_nets [list {dac_loop[0].dac_inist/dac_state[0]} {dac_loop[0].dac_inist/dac_state[1]} {dac_loop[0].dac_inist/dac_state[2]}]]
create_debug_port u_ila_2 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_2/probe24]
set_property port_width 16 [get_debug_ports u_ila_2/probe24]
connect_debug_port u_ila_2/probe24 [get_nets [list {decoder/dac_data[0][0]} {decoder/dac_data[0][1]} {decoder/dac_data[0][2]} {decoder/dac_data[0][3]} {decoder/dac_data[0][4]} {decoder/dac_data[0][5]} {decoder/dac_data[0][6]} {decoder/dac_data[0][7]} {decoder/dac_data[0][8]} {decoder/dac_data[0][9]} {decoder/dac_data[0][10]} {decoder/dac_data[0][11]} {decoder/dac_data[0][12]} {decoder/dac_data[0][13]} {decoder/dac_data[0][14]} {decoder/dac_data[0][15]}]]
create_debug_port u_ila_2 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_2/probe25]
set_property port_width 16 [get_debug_ports u_ila_2/probe25]
connect_debug_port u_ila_2/probe25 [get_nets [list {decoder/dac_data[1][0]} {decoder/dac_data[1][1]} {decoder/dac_data[1][2]} {decoder/dac_data[1][3]} {decoder/dac_data[1][4]} {decoder/dac_data[1][5]} {decoder/dac_data[1][6]} {decoder/dac_data[1][7]} {decoder/dac_data[1][8]} {decoder/dac_data[1][9]} {decoder/dac_data[1][10]} {decoder/dac_data[1][11]} {decoder/dac_data[1][12]} {decoder/dac_data[1][13]} {decoder/dac_data[1][14]} {decoder/dac_data[1][15]}]]
create_debug_port u_ila_2 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_2/probe26]
set_property port_width 16 [get_debug_ports u_ila_2/probe26]
connect_debug_port u_ila_2/probe26 [get_nets [list {decoder/dac_data[2][0]} {decoder/dac_data[2][1]} {decoder/dac_data[2][2]} {decoder/dac_data[2][3]} {decoder/dac_data[2][4]} {decoder/dac_data[2][5]} {decoder/dac_data[2][6]} {decoder/dac_data[2][7]} {decoder/dac_data[2][8]} {decoder/dac_data[2][9]} {decoder/dac_data[2][10]} {decoder/dac_data[2][11]} {decoder/dac_data[2][12]} {decoder/dac_data[2][13]} {decoder/dac_data[2][14]} {decoder/dac_data[2][15]}]]
create_debug_port u_ila_2 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_2/probe27]
set_property port_width 16 [get_debug_ports u_ila_2/probe27]
connect_debug_port u_ila_2/probe27 [get_nets [list {decoder/dac_data[3][0]} {decoder/dac_data[3][1]} {decoder/dac_data[3][2]} {decoder/dac_data[3][3]} {decoder/dac_data[3][4]} {decoder/dac_data[3][5]} {decoder/dac_data[3][6]} {decoder/dac_data[3][7]} {decoder/dac_data[3][8]} {decoder/dac_data[3][9]} {decoder/dac_data[3][10]} {decoder/dac_data[3][11]} {decoder/dac_data[3][12]} {decoder/dac_data[3][13]} {decoder/dac_data[3][14]} {decoder/dac_data[3][15]}]]
create_debug_port u_ila_2 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_2/probe28]
set_property port_width 16 [get_debug_ports u_ila_2/probe28]
connect_debug_port u_ila_2/probe28 [get_nets [list {decoder/dac_data_sync[2][0]} {decoder/dac_data_sync[2][1]} {decoder/dac_data_sync[2][2]} {decoder/dac_data_sync[2][3]} {decoder/dac_data_sync[2][4]} {decoder/dac_data_sync[2][5]} {decoder/dac_data_sync[2][6]} {decoder/dac_data_sync[2][7]} {decoder/dac_data_sync[2][8]} {decoder/dac_data_sync[2][9]} {decoder/dac_data_sync[2][10]} {decoder/dac_data_sync[2][11]} {decoder/dac_data_sync[2][12]} {decoder/dac_data_sync[2][13]} {decoder/dac_data_sync[2][14]} {decoder/dac_data_sync[2][15]}]]
create_debug_port u_ila_2 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_2/probe29]
set_property port_width 16 [get_debug_ports u_ila_2/probe29]
connect_debug_port u_ila_2/probe29 [get_nets [list {decoder/dac_data_sync[1][0]} {decoder/dac_data_sync[1][1]} {decoder/dac_data_sync[1][2]} {decoder/dac_data_sync[1][3]} {decoder/dac_data_sync[1][4]} {decoder/dac_data_sync[1][5]} {decoder/dac_data_sync[1][6]} {decoder/dac_data_sync[1][7]} {decoder/dac_data_sync[1][8]} {decoder/dac_data_sync[1][9]} {decoder/dac_data_sync[1][10]} {decoder/dac_data_sync[1][11]} {decoder/dac_data_sync[1][12]} {decoder/dac_data_sync[1][13]} {decoder/dac_data_sync[1][14]} {decoder/dac_data_sync[1][15]}]]
create_debug_port u_ila_2 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_2/probe30]
set_property port_width 16 [get_debug_ports u_ila_2/probe30]
connect_debug_port u_ila_2/probe30 [get_nets [list {decoder/dac_data_sync[3][0]} {decoder/dac_data_sync[3][1]} {decoder/dac_data_sync[3][2]} {decoder/dac_data_sync[3][3]} {decoder/dac_data_sync[3][4]} {decoder/dac_data_sync[3][5]} {decoder/dac_data_sync[3][6]} {decoder/dac_data_sync[3][7]} {decoder/dac_data_sync[3][8]} {decoder/dac_data_sync[3][9]} {decoder/dac_data_sync[3][10]} {decoder/dac_data_sync[3][11]} {decoder/dac_data_sync[3][12]} {decoder/dac_data_sync[3][13]} {decoder/dac_data_sync[3][14]} {decoder/dac_data_sync[3][15]}]]
create_debug_port u_ila_2 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_2/probe31]
set_property port_width 16 [get_debug_ports u_ila_2/probe31]
connect_debug_port u_ila_2/probe31 [get_nets [list {decoder/dac_data_sync[0][0]} {decoder/dac_data_sync[0][1]} {decoder/dac_data_sync[0][2]} {decoder/dac_data_sync[0][3]} {decoder/dac_data_sync[0][4]} {decoder/dac_data_sync[0][5]} {decoder/dac_data_sync[0][6]} {decoder/dac_data_sync[0][7]} {decoder/dac_data_sync[0][8]} {decoder/dac_data_sync[0][9]} {decoder/dac_data_sync[0][10]} {decoder/dac_data_sync[0][11]} {decoder/dac_data_sync[0][12]} {decoder/dac_data_sync[0][13]} {decoder/dac_data_sync[0][14]} {decoder/dac_data_sync[0][15]}]]
create_debug_port u_ila_2 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_2/probe32]
set_property port_width 1 [get_debug_ports u_ila_2/probe32]
connect_debug_port u_ila_2/probe32 [get_nets [list {dac_loop[2].dac_inist/busy}]]
create_debug_port u_ila_2 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_2/probe33]
set_property port_width 1 [get_debug_ports u_ila_2/probe33]
connect_debug_port u_ila_2/probe33 [get_nets [list {dac_loop[1].dac_inist/busy}]]
create_debug_port u_ila_2 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_2/probe34]
set_property port_width 1 [get_debug_ports u_ila_2/probe34]
connect_debug_port u_ila_2/probe34 [get_nets [list {dac_loop[3].dac_inist/busy}]]
create_debug_port u_ila_2 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_2/probe35]
set_property port_width 1 [get_debug_ports u_ila_2/probe35]
connect_debug_port u_ila_2/probe35 [get_nets [list {dac_loop[0].dac_inist/busy}]]
create_debug_port u_ila_2 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_2/probe36]
set_property port_width 1 [get_debug_ports u_ila_2/probe36]
connect_debug_port u_ila_2/probe36 [get_nets [list {dac_loop[1].dac_inist/dac_ad5760_inst/sig_dac_mosi}]]
create_debug_port u_ila_2 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_2/probe37]
set_property port_width 1 [get_debug_ports u_ila_2/probe37]
connect_debug_port u_ila_2/probe37 [get_nets [list {dac_loop[3].dac_inist/dac_ad5760_inst/sig_dac_mosi}]]
create_debug_port u_ila_2 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_2/probe38]
set_property port_width 1 [get_debug_ports u_ila_2/probe38]
connect_debug_port u_ila_2/probe38 [get_nets [list {dac_loop[2].dac_inist/dac_ad5760_inst/sig_dac_mosi}]]
create_debug_port u_ila_2 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_2/probe39]
set_property port_width 1 [get_debug_ports u_ila_2/probe39]
connect_debug_port u_ila_2/probe39 [get_nets [list {dac_loop[0].dac_inist/dac_ad5760_inst/sig_dac_mosi}]]
create_debug_port u_ila_2 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_2/probe40]
set_property port_width 1 [get_debug_ports u_ila_2/probe40]
connect_debug_port u_ila_2/probe40 [get_nets [list {dac_loop[0].dac_inist/dac_ad5760_inst/sig_dac_sclk}]]
create_debug_port u_ila_2 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_2/probe41]
set_property port_width 1 [get_debug_ports u_ila_2/probe41]
connect_debug_port u_ila_2/probe41 [get_nets [list {dac_loop[3].dac_inist/dac_ad5760_inst/sig_dac_sclk}]]
create_debug_port u_ila_2 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_2/probe42]
set_property port_width 1 [get_debug_ports u_ila_2/probe42]
connect_debug_port u_ila_2/probe42 [get_nets [list {dac_loop[2].dac_inist/dac_ad5760_inst/sig_dac_sclk}]]
create_debug_port u_ila_2 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_2/probe43]
set_property port_width 1 [get_debug_ports u_ila_2/probe43]
connect_debug_port u_ila_2/probe43 [get_nets [list {dac_loop[1].dac_inist/dac_ad5760_inst/sig_dac_sclk}]]
create_debug_port u_ila_2 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_2/probe44]
set_property port_width 1 [get_debug_ports u_ila_2/probe44]
connect_debug_port u_ila_2/probe44 [get_nets [list {dac_loop[3].dac_inist/dac_ad5760_inst/sig_dac_syncn}]]
create_debug_port u_ila_2 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_2/probe45]
set_property port_width 1 [get_debug_ports u_ila_2/probe45]
connect_debug_port u_ila_2/probe45 [get_nets [list {dac_loop[2].dac_inist/dac_ad5760_inst/sig_dac_syncn}]]
create_debug_port u_ila_2 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_2/probe46]
set_property port_width 1 [get_debug_ports u_ila_2/probe46]
connect_debug_port u_ila_2/probe46 [get_nets [list {dac_loop[1].dac_inist/dac_ad5760_inst/sig_dac_syncn}]]
create_debug_port u_ila_2 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_2/probe47]
set_property port_width 1 [get_debug_ports u_ila_2/probe47]
connect_debug_port u_ila_2/probe47 [get_nets [list {dac_loop[0].dac_inist/dac_ad5760_inst/sig_dac_syncn}]]
create_debug_port u_ila_2 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_2/probe48]
set_property port_width 1 [get_debug_ports u_ila_2/probe48]
connect_debug_port u_ila_2/probe48 [get_nets [list {dac_loop[0].dac_inist/dac_ad5760_inst/sig_has_trig}]]
create_debug_port u_ila_2 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_2/probe49]
set_property port_width 1 [get_debug_ports u_ila_2/probe49]
connect_debug_port u_ila_2/probe49 [get_nets [list {dac_loop[2].dac_inist/dac_ad5760_inst/sig_has_trig}]]
create_debug_port u_ila_2 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_2/probe50]
set_property port_width 1 [get_debug_ports u_ila_2/probe50]
connect_debug_port u_ila_2/probe50 [get_nets [list {dac_loop[1].dac_inist/dac_ad5760_inst/sig_has_trig}]]
create_debug_port u_ila_2 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_2/probe51]
set_property port_width 1 [get_debug_ports u_ila_2/probe51]
connect_debug_port u_ila_2/probe51 [get_nets [list {dac_loop[3].dac_inist/dac_ad5760_inst/sig_has_trig}]]
create_debug_port u_ila_2 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_2/probe52]
set_property port_width 1 [get_debug_ports u_ila_2/probe52]
connect_debug_port u_ila_2/probe52 [get_nets [list {dac_loop[1].dac_inist/trig}]]
create_debug_port u_ila_2 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_2/probe53]
set_property port_width 1 [get_debug_ports u_ila_2/probe53]
connect_debug_port u_ila_2/probe53 [get_nets [list {dac_loop[2].dac_inist/trig}]]
create_debug_port u_ila_2 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_2/probe54]
set_property port_width 1 [get_debug_ports u_ila_2/probe54]
connect_debug_port u_ila_2/probe54 [get_nets [list {dac_loop[3].dac_inist/trig}]]
create_debug_port u_ila_2 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_2/probe55]
set_property port_width 1 [get_debug_ports u_ila_2/probe55]
connect_debug_port u_ila_2/probe55 [get_nets [list {dac_loop[0].dac_inist/trig}]]
create_debug_core u_ila_3 ila
set_property ALL_PROBE_SAME_MU true [get_debug_cores u_ila_3]
set_property ALL_PROBE_SAME_MU_CNT 1 [get_debug_cores u_ila_3]
set_property C_ADV_TRIGGER false [get_debug_cores u_ila_3]
set_property C_DATA_DEPTH 2048 [get_debug_cores u_ila_3]
set_property C_EN_STRG_QUAL false [get_debug_cores u_ila_3]
set_property C_INPUT_PIPE_STAGES 0 [get_debug_cores u_ila_3]
set_property C_TRIGIN_EN false [get_debug_cores u_ila_3]
set_property C_TRIGOUT_EN false [get_debug_cores u_ila_3]
set_property port_width 1 [get_debug_ports u_ila_3/clk]
connect_debug_port u_ila_3/clk [get_nets [list clk2]]
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_3/probe0]
set_property port_width 16 [get_debug_ports u_ila_3/probe0]
connect_debug_port u_ila_3/probe0 [get_nets [list {mdio_wrapper_inst/mdio_reg_phy2[0]} {mdio_wrapper_inst/mdio_reg_phy2[1]} {mdio_wrapper_inst/mdio_reg_phy2[2]} {mdio_wrapper_inst/mdio_reg_phy2[3]} {mdio_wrapper_inst/mdio_reg_phy2[4]} {mdio_wrapper_inst/mdio_reg_phy2[5]} {mdio_wrapper_inst/mdio_reg_phy2[6]} {mdio_wrapper_inst/mdio_reg_phy2[7]} {mdio_wrapper_inst/mdio_reg_phy2[8]} {mdio_wrapper_inst/mdio_reg_phy2[9]} {mdio_wrapper_inst/mdio_reg_phy2[10]} {mdio_wrapper_inst/mdio_reg_phy2[11]} {mdio_wrapper_inst/mdio_reg_phy2[12]} {mdio_wrapper_inst/mdio_reg_phy2[13]} {mdio_wrapper_inst/mdio_reg_phy2[14]} {mdio_wrapper_inst/mdio_reg_phy2[15]}]]
create_debug_port u_ila_3 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_3/probe1]
set_property port_width 16 [get_debug_ports u_ila_3/probe1]
connect_debug_port u_ila_3/probe1 [get_nets [list {mdio_wrapper_inst/mdio_reg_phy[0]} {mdio_wrapper_inst/mdio_reg_phy[1]} {mdio_wrapper_inst/mdio_reg_phy[2]} {mdio_wrapper_inst/mdio_reg_phy[3]} {mdio_wrapper_inst/mdio_reg_phy[4]} {mdio_wrapper_inst/mdio_reg_phy[5]} {mdio_wrapper_inst/mdio_reg_phy[6]} {mdio_wrapper_inst/mdio_reg_phy[7]} {mdio_wrapper_inst/mdio_reg_phy[8]} {mdio_wrapper_inst/mdio_reg_phy[9]} {mdio_wrapper_inst/mdio_reg_phy[10]} {mdio_wrapper_inst/mdio_reg_phy[11]} {mdio_wrapper_inst/mdio_reg_phy[12]} {mdio_wrapper_inst/mdio_reg_phy[13]} {mdio_wrapper_inst/mdio_reg_phy[14]} {mdio_wrapper_inst/mdio_reg_phy[15]}]]
create_debug_port u_ila_3 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_3/probe2]
set_property port_width 16 [get_debug_ports u_ila_3/probe2]
connect_debug_port u_ila_3/probe2 [get_nets [list {mdio_wrapper_inst/mdio_reg_phy1[0]} {mdio_wrapper_inst/mdio_reg_phy1[1]} {mdio_wrapper_inst/mdio_reg_phy1[2]} {mdio_wrapper_inst/mdio_reg_phy1[3]} {mdio_wrapper_inst/mdio_reg_phy1[4]} {mdio_wrapper_inst/mdio_reg_phy1[5]} {mdio_wrapper_inst/mdio_reg_phy1[6]} {mdio_wrapper_inst/mdio_reg_phy1[7]} {mdio_wrapper_inst/mdio_reg_phy1[8]} {mdio_wrapper_inst/mdio_reg_phy1[9]} {mdio_wrapper_inst/mdio_reg_phy1[10]} {mdio_wrapper_inst/mdio_reg_phy1[11]} {mdio_wrapper_inst/mdio_reg_phy1[12]} {mdio_wrapper_inst/mdio_reg_phy1[13]} {mdio_wrapper_inst/mdio_reg_phy1[14]} {mdio_wrapper_inst/mdio_reg_phy1[15]}]]
create_debug_port u_ila_3 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_3/probe3]
set_property port_width 16 [get_debug_ports u_ila_3/probe3]
connect_debug_port u_ila_3/probe3 [get_nets [list {mdio_wrapper_inst/mdio_reg_pcs[0]} {mdio_wrapper_inst/mdio_reg_pcs[1]} {mdio_wrapper_inst/mdio_reg_pcs[2]} {mdio_wrapper_inst/mdio_reg_pcs[3]} {mdio_wrapper_inst/mdio_reg_pcs[4]} {mdio_wrapper_inst/mdio_reg_pcs[5]} {mdio_wrapper_inst/mdio_reg_pcs[6]} {mdio_wrapper_inst/mdio_reg_pcs[7]} {mdio_wrapper_inst/mdio_reg_pcs[8]} {mdio_wrapper_inst/mdio_reg_pcs[9]} {mdio_wrapper_inst/mdio_reg_pcs[10]} {mdio_wrapper_inst/mdio_reg_pcs[11]} {mdio_wrapper_inst/mdio_reg_pcs[12]} {mdio_wrapper_inst/mdio_reg_pcs[13]} {mdio_wrapper_inst/mdio_reg_pcs[14]} {mdio_wrapper_inst/mdio_reg_pcs[15]}]]
create_debug_port u_ila_3 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_3/probe4]
set_property port_width 16 [get_debug_ports u_ila_3/probe4]
connect_debug_port u_ila_3/probe4 [get_nets [list {mdio_wrapper_inst/mdio_reg_mdi[0]} {mdio_wrapper_inst/mdio_reg_mdi[1]} {mdio_wrapper_inst/mdio_reg_mdi[2]} {mdio_wrapper_inst/mdio_reg_mdi[3]} {mdio_wrapper_inst/mdio_reg_mdi[4]} {mdio_wrapper_inst/mdio_reg_mdi[5]} {mdio_wrapper_inst/mdio_reg_mdi[6]} {mdio_wrapper_inst/mdio_reg_mdi[7]} {mdio_wrapper_inst/mdio_reg_mdi[8]} {mdio_wrapper_inst/mdio_reg_mdi[9]} {mdio_wrapper_inst/mdio_reg_mdi[10]} {mdio_wrapper_inst/mdio_reg_mdi[11]} {mdio_wrapper_inst/mdio_reg_mdi[12]} {mdio_wrapper_inst/mdio_reg_mdi[13]} {mdio_wrapper_inst/mdio_reg_mdi[14]} {mdio_wrapper_inst/mdio_reg_mdi[15]}]]
create_debug_port u_ila_3 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_3/probe5]
set_property port_width 16 [get_debug_ports u_ila_3/probe5]
connect_debug_port u_ila_3/probe5 [get_nets [list {mdio_wrapper_inst/mdio_reg_int[0]} {mdio_wrapper_inst/mdio_reg_int[1]} {mdio_wrapper_inst/mdio_reg_int[2]} {mdio_wrapper_inst/mdio_reg_int[3]} {mdio_wrapper_inst/mdio_reg_int[4]} {mdio_wrapper_inst/mdio_reg_int[5]} {mdio_wrapper_inst/mdio_reg_int[6]} {mdio_wrapper_inst/mdio_reg_int[7]} {mdio_wrapper_inst/mdio_reg_int[8]} {mdio_wrapper_inst/mdio_reg_int[9]} {mdio_wrapper_inst/mdio_reg_int[10]} {mdio_wrapper_inst/mdio_reg_int[11]} {mdio_wrapper_inst/mdio_reg_int[12]} {mdio_wrapper_inst/mdio_reg_int[13]} {mdio_wrapper_inst/mdio_reg_int[14]} {mdio_wrapper_inst/mdio_reg_int[15]}]]
create_debug_port u_ila_3 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_3/probe6]
set_property port_width 16 [get_debug_ports u_ila_3/probe6]
connect_debug_port u_ila_3/probe6 [get_nets [list {mdio_wrapper_inst/mdio_reg_ex[0]} {mdio_wrapper_inst/mdio_reg_ex[1]} {mdio_wrapper_inst/mdio_reg_ex[2]} {mdio_wrapper_inst/mdio_reg_ex[3]} {mdio_wrapper_inst/mdio_reg_ex[4]} {mdio_wrapper_inst/mdio_reg_ex[5]} {mdio_wrapper_inst/mdio_reg_ex[6]} {mdio_wrapper_inst/mdio_reg_ex[7]} {mdio_wrapper_inst/mdio_reg_ex[8]} {mdio_wrapper_inst/mdio_reg_ex[9]} {mdio_wrapper_inst/mdio_reg_ex[10]} {mdio_wrapper_inst/mdio_reg_ex[11]} {mdio_wrapper_inst/mdio_reg_ex[12]} {mdio_wrapper_inst/mdio_reg_ex[13]} {mdio_wrapper_inst/mdio_reg_ex[14]} {mdio_wrapper_inst/mdio_reg_ex[15]}]]
create_debug_port u_ila_3 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_3/probe7]
set_property port_width 16 [get_debug_ports u_ila_3/probe7]
connect_debug_port u_ila_3/probe7 [get_nets [list {mdio_wrapper_inst/mdio_reg_ctrl[0]} {mdio_wrapper_inst/mdio_reg_ctrl[1]} {mdio_wrapper_inst/mdio_reg_ctrl[2]} {mdio_wrapper_inst/mdio_reg_ctrl[3]} {mdio_wrapper_inst/mdio_reg_ctrl[4]} {mdio_wrapper_inst/mdio_reg_ctrl[5]} {mdio_wrapper_inst/mdio_reg_ctrl[6]} {mdio_wrapper_inst/mdio_reg_ctrl[7]} {mdio_wrapper_inst/mdio_reg_ctrl[8]} {mdio_wrapper_inst/mdio_reg_ctrl[9]} {mdio_wrapper_inst/mdio_reg_ctrl[10]} {mdio_wrapper_inst/mdio_reg_ctrl[11]} {mdio_wrapper_inst/mdio_reg_ctrl[12]} {mdio_wrapper_inst/mdio_reg_ctrl[13]} {mdio_wrapper_inst/mdio_reg_ctrl[14]} {mdio_wrapper_inst/mdio_reg_ctrl[15]}]]
create_debug_port u_ila_3 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_3/probe8]
set_property port_width 16 [get_debug_ports u_ila_3/probe8]
connect_debug_port u_ila_3/probe8 [get_nets [list {mdio_wrapper_inst/mdio_reg_cskew[0]} {mdio_wrapper_inst/mdio_reg_cskew[1]} {mdio_wrapper_inst/mdio_reg_cskew[2]} {mdio_wrapper_inst/mdio_reg_cskew[3]} {mdio_wrapper_inst/mdio_reg_cskew[4]} {mdio_wrapper_inst/mdio_reg_cskew[5]} {mdio_wrapper_inst/mdio_reg_cskew[6]} {mdio_wrapper_inst/mdio_reg_cskew[7]} {mdio_wrapper_inst/mdio_reg_cskew[8]} {mdio_wrapper_inst/mdio_reg_cskew[9]} {mdio_wrapper_inst/mdio_reg_cskew[10]} {mdio_wrapper_inst/mdio_reg_cskew[11]} {mdio_wrapper_inst/mdio_reg_cskew[12]} {mdio_wrapper_inst/mdio_reg_cskew[13]} {mdio_wrapper_inst/mdio_reg_cskew[14]} {mdio_wrapper_inst/mdio_reg_cskew[15]}]]
create_debug_port u_ila_3 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_3/probe9]
set_property port_width 16 [get_debug_ports u_ila_3/probe9]
connect_debug_port u_ila_3/probe9 [get_nets [list {mdio_wrapper_inst/mdio_reg_crlskew[0]} {mdio_wrapper_inst/mdio_reg_crlskew[1]} {mdio_wrapper_inst/mdio_reg_crlskew[2]} {mdio_wrapper_inst/mdio_reg_crlskew[3]} {mdio_wrapper_inst/mdio_reg_crlskew[4]} {mdio_wrapper_inst/mdio_reg_crlskew[5]} {mdio_wrapper_inst/mdio_reg_crlskew[6]} {mdio_wrapper_inst/mdio_reg_crlskew[7]} {mdio_wrapper_inst/mdio_reg_crlskew[8]} {mdio_wrapper_inst/mdio_reg_crlskew[9]} {mdio_wrapper_inst/mdio_reg_crlskew[10]} {mdio_wrapper_inst/mdio_reg_crlskew[11]} {mdio_wrapper_inst/mdio_reg_crlskew[12]} {mdio_wrapper_inst/mdio_reg_crlskew[13]} {mdio_wrapper_inst/mdio_reg_crlskew[14]} {mdio_wrapper_inst/mdio_reg_crlskew[15]}]]
create_debug_port u_ila_3 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_3/probe10]
set_property port_width 16 [get_debug_ports u_ila_3/probe10]
connect_debug_port u_ila_3/probe10 [get_nets [list {mdio_wrapper_inst/mdio_reg_tskew[0]} {mdio_wrapper_inst/mdio_reg_tskew[1]} {mdio_wrapper_inst/mdio_reg_tskew[2]} {mdio_wrapper_inst/mdio_reg_tskew[3]} {mdio_wrapper_inst/mdio_reg_tskew[4]} {mdio_wrapper_inst/mdio_reg_tskew[5]} {mdio_wrapper_inst/mdio_reg_tskew[6]} {mdio_wrapper_inst/mdio_reg_tskew[7]} {mdio_wrapper_inst/mdio_reg_tskew[8]} {mdio_wrapper_inst/mdio_reg_tskew[9]} {mdio_wrapper_inst/mdio_reg_tskew[10]} {mdio_wrapper_inst/mdio_reg_tskew[11]} {mdio_wrapper_inst/mdio_reg_tskew[12]} {mdio_wrapper_inst/mdio_reg_tskew[13]} {mdio_wrapper_inst/mdio_reg_tskew[14]} {mdio_wrapper_inst/mdio_reg_tskew[15]}]]
create_debug_port u_ila_3 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_3/probe11]
set_property port_width 16 [get_debug_ports u_ila_3/probe11]
connect_debug_port u_ila_3/probe11 [get_nets [list {mdio_wrapper_inst/mdio_reg_cctrl[0]} {mdio_wrapper_inst/mdio_reg_cctrl[1]} {mdio_wrapper_inst/mdio_reg_cctrl[2]} {mdio_wrapper_inst/mdio_reg_cctrl[3]} {mdio_wrapper_inst/mdio_reg_cctrl[4]} {mdio_wrapper_inst/mdio_reg_cctrl[5]} {mdio_wrapper_inst/mdio_reg_cctrl[6]} {mdio_wrapper_inst/mdio_reg_cctrl[7]} {mdio_wrapper_inst/mdio_reg_cctrl[8]} {mdio_wrapper_inst/mdio_reg_cctrl[9]} {mdio_wrapper_inst/mdio_reg_cctrl[10]} {mdio_wrapper_inst/mdio_reg_cctrl[11]} {mdio_wrapper_inst/mdio_reg_cctrl[12]} {mdio_wrapper_inst/mdio_reg_cctrl[13]} {mdio_wrapper_inst/mdio_reg_cctrl[14]} {mdio_wrapper_inst/mdio_reg_cctrl[15]}]]
create_debug_port u_ila_3 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_3/probe12]
set_property port_width 6 [get_debug_ports u_ila_3/probe12]
connect_debug_port u_ila_3/probe12 [get_nets [list {mdio_wrapper_inst/mdio_state[0]} {mdio_wrapper_inst/mdio_state[1]} {mdio_wrapper_inst/mdio_state[2]} {mdio_wrapper_inst/mdio_state[3]} {mdio_wrapper_inst/mdio_state[4]} {mdio_wrapper_inst/mdio_state[5]}]]
create_debug_port u_ila_3 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_3/probe13]
set_property port_width 16 [get_debug_ports u_ila_3/probe13]
connect_debug_port u_ila_3/probe13 [get_nets [list {mdio_wrapper_inst/mdio_reg_bsts[0]} {mdio_wrapper_inst/mdio_reg_bsts[1]} {mdio_wrapper_inst/mdio_reg_bsts[2]} {mdio_wrapper_inst/mdio_reg_bsts[3]} {mdio_wrapper_inst/mdio_reg_bsts[4]} {mdio_wrapper_inst/mdio_reg_bsts[5]} {mdio_wrapper_inst/mdio_reg_bsts[6]} {mdio_wrapper_inst/mdio_reg_bsts[7]} {mdio_wrapper_inst/mdio_reg_bsts[8]} {mdio_wrapper_inst/mdio_reg_bsts[9]} {mdio_wrapper_inst/mdio_reg_bsts[10]} {mdio_wrapper_inst/mdio_reg_bsts[11]} {mdio_wrapper_inst/mdio_reg_bsts[12]} {mdio_wrapper_inst/mdio_reg_bsts[13]} {mdio_wrapper_inst/mdio_reg_bsts[14]} {mdio_wrapper_inst/mdio_reg_bsts[15]}]]
create_debug_port u_ila_3 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_3/probe14]
set_property port_width 16 [get_debug_ports u_ila_3/probe14]
connect_debug_port u_ila_3/probe14 [get_nets [list {mdio_wrapper_inst/mdio_reg_bctrl[0]} {mdio_wrapper_inst/mdio_reg_bctrl[1]} {mdio_wrapper_inst/mdio_reg_bctrl[2]} {mdio_wrapper_inst/mdio_reg_bctrl[3]} {mdio_wrapper_inst/mdio_reg_bctrl[4]} {mdio_wrapper_inst/mdio_reg_bctrl[5]} {mdio_wrapper_inst/mdio_reg_bctrl[6]} {mdio_wrapper_inst/mdio_reg_bctrl[7]} {mdio_wrapper_inst/mdio_reg_bctrl[8]} {mdio_wrapper_inst/mdio_reg_bctrl[9]} {mdio_wrapper_inst/mdio_reg_bctrl[10]} {mdio_wrapper_inst/mdio_reg_bctrl[11]} {mdio_wrapper_inst/mdio_reg_bctrl[12]} {mdio_wrapper_inst/mdio_reg_bctrl[13]} {mdio_wrapper_inst/mdio_reg_bctrl[14]} {mdio_wrapper_inst/mdio_reg_bctrl[15]}]]
create_debug_port u_ila_3 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_3/probe15]
set_property port_width 16 [get_debug_ports u_ila_3/probe15]
connect_debug_port u_ila_3/probe15 [get_nets [list {mdio_wrapper_inst/mdio_reg_an5[0]} {mdio_wrapper_inst/mdio_reg_an5[1]} {mdio_wrapper_inst/mdio_reg_an5[2]} {mdio_wrapper_inst/mdio_reg_an5[3]} {mdio_wrapper_inst/mdio_reg_an5[4]} {mdio_wrapper_inst/mdio_reg_an5[5]} {mdio_wrapper_inst/mdio_reg_an5[6]} {mdio_wrapper_inst/mdio_reg_an5[7]} {mdio_wrapper_inst/mdio_reg_an5[8]} {mdio_wrapper_inst/mdio_reg_an5[9]} {mdio_wrapper_inst/mdio_reg_an5[10]} {mdio_wrapper_inst/mdio_reg_an5[11]} {mdio_wrapper_inst/mdio_reg_an5[12]} {mdio_wrapper_inst/mdio_reg_an5[13]} {mdio_wrapper_inst/mdio_reg_an5[14]} {mdio_wrapper_inst/mdio_reg_an5[15]}]]
create_debug_port u_ila_3 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_3/probe16]
set_property port_width 16 [get_debug_ports u_ila_3/probe16]
connect_debug_port u_ila_3/probe16 [get_nets [list {mdio_wrapper_inst/mdio_reg_an4[0]} {mdio_wrapper_inst/mdio_reg_an4[1]} {mdio_wrapper_inst/mdio_reg_an4[2]} {mdio_wrapper_inst/mdio_reg_an4[3]} {mdio_wrapper_inst/mdio_reg_an4[4]} {mdio_wrapper_inst/mdio_reg_an4[5]} {mdio_wrapper_inst/mdio_reg_an4[6]} {mdio_wrapper_inst/mdio_reg_an4[7]} {mdio_wrapper_inst/mdio_reg_an4[8]} {mdio_wrapper_inst/mdio_reg_an4[9]} {mdio_wrapper_inst/mdio_reg_an4[10]} {mdio_wrapper_inst/mdio_reg_an4[11]} {mdio_wrapper_inst/mdio_reg_an4[12]} {mdio_wrapper_inst/mdio_reg_an4[13]} {mdio_wrapper_inst/mdio_reg_an4[14]} {mdio_wrapper_inst/mdio_reg_an4[15]}]]
create_debug_port u_ila_3 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_3/probe17]
set_property port_width 16 [get_debug_ports u_ila_3/probe17]
connect_debug_port u_ila_3/probe17 [get_nets [list {mdio_wrapper_inst/mdio_reg_ssts[0]} {mdio_wrapper_inst/mdio_reg_ssts[1]} {mdio_wrapper_inst/mdio_reg_ssts[2]} {mdio_wrapper_inst/mdio_reg_ssts[3]} {mdio_wrapper_inst/mdio_reg_ssts[4]} {mdio_wrapper_inst/mdio_reg_ssts[5]} {mdio_wrapper_inst/mdio_reg_ssts[6]} {mdio_wrapper_inst/mdio_reg_ssts[7]} {mdio_wrapper_inst/mdio_reg_ssts[8]} {mdio_wrapper_inst/mdio_reg_ssts[9]} {mdio_wrapper_inst/mdio_reg_ssts[10]} {mdio_wrapper_inst/mdio_reg_ssts[11]} {mdio_wrapper_inst/mdio_reg_ssts[12]} {mdio_wrapper_inst/mdio_reg_ssts[13]} {mdio_wrapper_inst/mdio_reg_ssts[14]} {mdio_wrapper_inst/mdio_reg_ssts[15]}]]
create_debug_port u_ila_3 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_3/probe18]
set_property port_width 16 [get_debug_ports u_ila_3/probe18]
connect_debug_port u_ila_3/probe18 [get_nets [list {mdio_wrapper_inst/mdio_reg_strapo[0]} {mdio_wrapper_inst/mdio_reg_strapo[1]} {mdio_wrapper_inst/mdio_reg_strapo[2]} {mdio_wrapper_inst/mdio_reg_strapo[3]} {mdio_wrapper_inst/mdio_reg_strapo[4]} {mdio_wrapper_inst/mdio_reg_strapo[5]} {mdio_wrapper_inst/mdio_reg_strapo[6]} {mdio_wrapper_inst/mdio_reg_strapo[7]} {mdio_wrapper_inst/mdio_reg_strapo[8]} {mdio_wrapper_inst/mdio_reg_strapo[9]} {mdio_wrapper_inst/mdio_reg_strapo[10]} {mdio_wrapper_inst/mdio_reg_strapo[11]} {mdio_wrapper_inst/mdio_reg_strapo[12]} {mdio_wrapper_inst/mdio_reg_strapo[13]} {mdio_wrapper_inst/mdio_reg_strapo[14]} {mdio_wrapper_inst/mdio_reg_strapo[15]}]]
create_debug_port u_ila_3 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_3/probe19]
set_property port_width 16 [get_debug_ports u_ila_3/probe19]
connect_debug_port u_ila_3/probe19 [get_nets [list {mdio_wrapper_inst/mdio_reg_straps[0]} {mdio_wrapper_inst/mdio_reg_straps[1]} {mdio_wrapper_inst/mdio_reg_straps[2]} {mdio_wrapper_inst/mdio_reg_straps[3]} {mdio_wrapper_inst/mdio_reg_straps[4]} {mdio_wrapper_inst/mdio_reg_straps[5]} {mdio_wrapper_inst/mdio_reg_straps[6]} {mdio_wrapper_inst/mdio_reg_straps[7]} {mdio_wrapper_inst/mdio_reg_straps[8]} {mdio_wrapper_inst/mdio_reg_straps[9]} {mdio_wrapper_inst/mdio_reg_straps[10]} {mdio_wrapper_inst/mdio_reg_straps[11]} {mdio_wrapper_inst/mdio_reg_straps[12]} {mdio_wrapper_inst/mdio_reg_straps[13]} {mdio_wrapper_inst/mdio_reg_straps[14]} {mdio_wrapper_inst/mdio_reg_straps[15]}]]
create_debug_port u_ila_3 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_3/probe20]
set_property port_width 16 [get_debug_ports u_ila_3/probe20]
connect_debug_port u_ila_3/probe20 [get_nets [list {mdio_wrapper_inst/mdio_reg_sts[0]} {mdio_wrapper_inst/mdio_reg_sts[1]} {mdio_wrapper_inst/mdio_reg_sts[2]} {mdio_wrapper_inst/mdio_reg_sts[3]} {mdio_wrapper_inst/mdio_reg_sts[4]} {mdio_wrapper_inst/mdio_reg_sts[5]} {mdio_wrapper_inst/mdio_reg_sts[6]} {mdio_wrapper_inst/mdio_reg_sts[7]} {mdio_wrapper_inst/mdio_reg_sts[8]} {mdio_wrapper_inst/mdio_reg_sts[9]} {mdio_wrapper_inst/mdio_reg_sts[10]} {mdio_wrapper_inst/mdio_reg_sts[11]} {mdio_wrapper_inst/mdio_reg_sts[12]} {mdio_wrapper_inst/mdio_reg_sts[13]} {mdio_wrapper_inst/mdio_reg_sts[14]} {mdio_wrapper_inst/mdio_reg_sts[15]}]]
create_debug_port u_ila_3 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_3/probe21]
set_property port_width 16 [get_debug_ports u_ila_3/probe21]
connect_debug_port u_ila_3/probe21 [get_nets [list {mdio_wrapper_inst/mdio_reg_an1[0]} {mdio_wrapper_inst/mdio_reg_an1[1]} {mdio_wrapper_inst/mdio_reg_an1[2]} {mdio_wrapper_inst/mdio_reg_an1[3]} {mdio_wrapper_inst/mdio_reg_an1[4]} {mdio_wrapper_inst/mdio_reg_an1[5]} {mdio_wrapper_inst/mdio_reg_an1[6]} {mdio_wrapper_inst/mdio_reg_an1[7]} {mdio_wrapper_inst/mdio_reg_an1[8]} {mdio_wrapper_inst/mdio_reg_an1[9]} {mdio_wrapper_inst/mdio_reg_an1[10]} {mdio_wrapper_inst/mdio_reg_an1[11]} {mdio_wrapper_inst/mdio_reg_an1[12]} {mdio_wrapper_inst/mdio_reg_an1[13]} {mdio_wrapper_inst/mdio_reg_an1[14]} {mdio_wrapper_inst/mdio_reg_an1[15]}]]
create_debug_port u_ila_3 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_3/probe22]
set_property port_width 16 [get_debug_ports u_ila_3/probe22]
connect_debug_port u_ila_3/probe22 [get_nets [list {mdio_wrapper_inst/mdio_reg_an3[0]} {mdio_wrapper_inst/mdio_reg_an3[1]} {mdio_wrapper_inst/mdio_reg_an3[2]} {mdio_wrapper_inst/mdio_reg_an3[3]} {mdio_wrapper_inst/mdio_reg_an3[4]} {mdio_wrapper_inst/mdio_reg_an3[5]} {mdio_wrapper_inst/mdio_reg_an3[6]} {mdio_wrapper_inst/mdio_reg_an3[7]} {mdio_wrapper_inst/mdio_reg_an3[8]} {mdio_wrapper_inst/mdio_reg_an3[9]} {mdio_wrapper_inst/mdio_reg_an3[10]} {mdio_wrapper_inst/mdio_reg_an3[11]} {mdio_wrapper_inst/mdio_reg_an3[12]} {mdio_wrapper_inst/mdio_reg_an3[13]} {mdio_wrapper_inst/mdio_reg_an3[14]} {mdio_wrapper_inst/mdio_reg_an3[15]}]]
create_debug_port u_ila_3 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_3/probe23]
set_property port_width 16 [get_debug_ports u_ila_3/probe23]
connect_debug_port u_ila_3/probe23 [get_nets [list {mdio_wrapper_inst/mdio_reg_rxer[0]} {mdio_wrapper_inst/mdio_reg_rxer[1]} {mdio_wrapper_inst/mdio_reg_rxer[2]} {mdio_wrapper_inst/mdio_reg_rxer[3]} {mdio_wrapper_inst/mdio_reg_rxer[4]} {mdio_wrapper_inst/mdio_reg_rxer[5]} {mdio_wrapper_inst/mdio_reg_rxer[6]} {mdio_wrapper_inst/mdio_reg_rxer[7]} {mdio_wrapper_inst/mdio_reg_rxer[8]} {mdio_wrapper_inst/mdio_reg_rxer[9]} {mdio_wrapper_inst/mdio_reg_rxer[10]} {mdio_wrapper_inst/mdio_reg_rxer[11]} {mdio_wrapper_inst/mdio_reg_rxer[12]} {mdio_wrapper_inst/mdio_reg_rxer[13]} {mdio_wrapper_inst/mdio_reg_rxer[14]} {mdio_wrapper_inst/mdio_reg_rxer[15]}]]
create_debug_port u_ila_3 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_3/probe24]
set_property port_width 16 [get_debug_ports u_ila_3/probe24]
connect_debug_port u_ila_3/probe24 [get_nets [list {mdio_wrapper_inst/mdio_reg_an2[0]} {mdio_wrapper_inst/mdio_reg_an2[1]} {mdio_wrapper_inst/mdio_reg_an2[2]} {mdio_wrapper_inst/mdio_reg_an2[3]} {mdio_wrapper_inst/mdio_reg_an2[4]} {mdio_wrapper_inst/mdio_reg_an2[5]} {mdio_wrapper_inst/mdio_reg_an2[6]} {mdio_wrapper_inst/mdio_reg_an2[7]} {mdio_wrapper_inst/mdio_reg_an2[8]} {mdio_wrapper_inst/mdio_reg_an2[9]} {mdio_wrapper_inst/mdio_reg_an2[10]} {mdio_wrapper_inst/mdio_reg_an2[11]} {mdio_wrapper_inst/mdio_reg_an2[12]} {mdio_wrapper_inst/mdio_reg_an2[13]} {mdio_wrapper_inst/mdio_reg_an2[14]} {mdio_wrapper_inst/mdio_reg_an2[15]}]]
create_debug_port u_ila_3 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_3/probe25]
set_property port_width 16 [get_debug_ports u_ila_3/probe25]
connect_debug_port u_ila_3/probe25 [get_nets [list {mdio_wrapper_inst/mdio_reg_rskew[0]} {mdio_wrapper_inst/mdio_reg_rskew[1]} {mdio_wrapper_inst/mdio_reg_rskew[2]} {mdio_wrapper_inst/mdio_reg_rskew[3]} {mdio_wrapper_inst/mdio_reg_rskew[4]} {mdio_wrapper_inst/mdio_reg_rskew[5]} {mdio_wrapper_inst/mdio_reg_rskew[6]} {mdio_wrapper_inst/mdio_reg_rskew[7]} {mdio_wrapper_inst/mdio_reg_rskew[8]} {mdio_wrapper_inst/mdio_reg_rskew[9]} {mdio_wrapper_inst/mdio_reg_rskew[10]} {mdio_wrapper_inst/mdio_reg_rskew[11]} {mdio_wrapper_inst/mdio_reg_rskew[12]} {mdio_wrapper_inst/mdio_reg_rskew[13]} {mdio_wrapper_inst/mdio_reg_rskew[14]} {mdio_wrapper_inst/mdio_reg_rskew[15]}]]
set_property C_CLK_INPUT_FREQ_HZ 300000000 [get_debug_cores dbg_hub]
set_property C_ENABLE_CLK_DIVIDER false [get_debug_cores dbg_hub]
set_property C_USER_SCAN_CHAIN 1 [get_debug_cores dbg_hub]
connect_debug_port dbg_hub/clk [get_nets clk2]
