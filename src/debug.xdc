

create_debug_core u_ila_0 ila
set_property ALL_PROBE_SAME_MU true [get_debug_cores u_ila_0]
set_property ALL_PROBE_SAME_MU_CNT 1 [get_debug_cores u_ila_0]
set_property C_ADV_TRIGGER false [get_debug_cores u_ila_0]
set_property C_DATA_DEPTH 1024 [get_debug_cores u_ila_0]
set_property C_EN_STRG_QUAL false [get_debug_cores u_ila_0]
set_property C_INPUT_PIPE_STAGES 0 [get_debug_cores u_ila_0]
set_property C_TRIGIN_EN false [get_debug_cores u_ila_0]
set_property C_TRIGOUT_EN false [get_debug_cores u_ila_0]
set_property port_width 1 [get_debug_ports u_ila_0/clk]
connect_debug_port u_ila_0/clk [get_nets [list rgmii_to_gmii_rx_inst/clk_rx]]
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe0]
set_property port_width 2 [get_debug_ports u_ila_0/probe0]
connect_debug_port u_ila_0/probe0 [get_nets [list {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_IbFilter/rin[state][0]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_IbFilter/rin[state][1]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe1]
set_property port_width 8 [get_debug_ports u_ila_0/probe1]
connect_debug_port u_ila_0/probe1 [get_nets [list {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_IbFilter/rin[master][tId][0]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_IbFilter/rin[master][tId][1]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_IbFilter/rin[master][tId][2]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_IbFilter/rin[master][tId][3]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_IbFilter/rin[master][tId][4]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_IbFilter/rin[master][tId][5]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_IbFilter/rin[master][tId][6]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_IbFilter/rin[master][tId][7]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe2]
set_property port_width 4 [get_debug_ports u_ila_0/probe2]
connect_debug_port u_ila_0/probe2 [get_nets [list {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/rin[cnt][0]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/rin[cnt][1]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/rin[cnt][2]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/rin[cnt][3]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe3]
set_property port_width 8 [get_debug_ports u_ila_0/probe3]
connect_debug_port u_ila_0/probe3 [get_nets [list {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_ObFilter/sTLastTUser[0]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_ObFilter/sTLastTUser[1]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_ObFilter/sTLastTUser[2]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_ObFilter/sTLastTUser[3]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_ObFilter/sTLastTUser[4]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_ObFilter/sTLastTUser[5]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_ObFilter/sTLastTUser[6]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_ObFilter/sTLastTUser[7]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe4]
set_property port_width 2 [get_debug_ports u_ila_0/probe4]
connect_debug_port u_ila_0/probe4 [get_nets [list {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_ObFilter/rin[state][0]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_ObFilter/rin[state][1]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe5]
set_property port_width 8 [get_debug_ports u_ila_0/probe5]
connect_debug_port u_ila_0/probe5 [get_nets [list {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_ObFilter/rin[tDest][0]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_ObFilter/rin[tDest][1]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_ObFilter/rin[tDest][2]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_ObFilter/rin[tDest][3]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_ObFilter/rin[tDest][4]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_ObFilter/rin[tDest][5]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_ObFilter/rin[tDest][6]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_ObFilter/rin[tDest][7]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe6]
set_property port_width 32 [get_debug_ports u_ila_0/probe6]
connect_debug_port u_ila_0/probe6 [get_nets [list {decoder/addr[0]} {decoder/addr[1]} {decoder/addr[2]} {decoder/addr[3]} {decoder/addr[4]} {decoder/addr[5]} {decoder/addr[6]} {decoder/addr[7]} {decoder/addr[8]} {decoder/addr[9]} {decoder/addr[10]} {decoder/addr[11]} {decoder/addr[12]} {decoder/addr[13]} {decoder/addr[14]} {decoder/addr[15]} {decoder/addr[16]} {decoder/addr[17]} {decoder/addr[18]} {decoder/addr[19]} {decoder/addr[20]} {decoder/addr[21]} {decoder/addr[22]} {decoder/addr[23]} {decoder/addr[24]} {decoder/addr[25]} {decoder/addr[26]} {decoder/addr[27]} {decoder/addr[28]} {decoder/addr[29]} {decoder/addr[30]} {decoder/addr[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe7]
set_property port_width 32 [get_debug_ports u_ila_0/probe7]
connect_debug_port u_ila_0/probe7 [get_nets [list {udp/u_RTDI_SURF/U_UDP/dhcpIp[0]} {udp/u_RTDI_SURF/U_UDP/dhcpIp[1]} {udp/u_RTDI_SURF/U_UDP/dhcpIp[2]} {udp/u_RTDI_SURF/U_UDP/dhcpIp[3]} {udp/u_RTDI_SURF/U_UDP/dhcpIp[4]} {udp/u_RTDI_SURF/U_UDP/dhcpIp[5]} {udp/u_RTDI_SURF/U_UDP/dhcpIp[6]} {udp/u_RTDI_SURF/U_UDP/dhcpIp[7]} {udp/u_RTDI_SURF/U_UDP/dhcpIp[8]} {udp/u_RTDI_SURF/U_UDP/dhcpIp[9]} {udp/u_RTDI_SURF/U_UDP/dhcpIp[10]} {udp/u_RTDI_SURF/U_UDP/dhcpIp[11]} {udp/u_RTDI_SURF/U_UDP/dhcpIp[12]} {udp/u_RTDI_SURF/U_UDP/dhcpIp[13]} {udp/u_RTDI_SURF/U_UDP/dhcpIp[14]} {udp/u_RTDI_SURF/U_UDP/dhcpIp[15]} {udp/u_RTDI_SURF/U_UDP/dhcpIp[16]} {udp/u_RTDI_SURF/U_UDP/dhcpIp[17]} {udp/u_RTDI_SURF/U_UDP/dhcpIp[18]} {udp/u_RTDI_SURF/U_UDP/dhcpIp[19]} {udp/u_RTDI_SURF/U_UDP/dhcpIp[20]} {udp/u_RTDI_SURF/U_UDP/dhcpIp[21]} {udp/u_RTDI_SURF/U_UDP/dhcpIp[22]} {udp/u_RTDI_SURF/U_UDP/dhcpIp[23]} {udp/u_RTDI_SURF/U_UDP/dhcpIp[24]} {udp/u_RTDI_SURF/U_UDP/dhcpIp[25]} {udp/u_RTDI_SURF/U_UDP/dhcpIp[26]} {udp/u_RTDI_SURF/U_UDP/dhcpIp[27]} {udp/u_RTDI_SURF/U_UDP/dhcpIp[28]} {udp/u_RTDI_SURF/U_UDP/dhcpIp[29]} {udp/u_RTDI_SURF/U_UDP/dhcpIp[30]} {udp/u_RTDI_SURF/U_UDP/dhcpIp[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe8]
set_property port_width 16 [get_debug_ports u_ila_0/probe8]
connect_debug_port u_ila_0/probe8 [get_nets [list {udp/u_RTDI_SURF/U_UDP/serverRemotePort[0]_4[0]} {udp/u_RTDI_SURF/U_UDP/serverRemotePort[0]_4[1]} {udp/u_RTDI_SURF/U_UDP/serverRemotePort[0]_4[2]} {udp/u_RTDI_SURF/U_UDP/serverRemotePort[0]_4[3]} {udp/u_RTDI_SURF/U_UDP/serverRemotePort[0]_4[4]} {udp/u_RTDI_SURF/U_UDP/serverRemotePort[0]_4[5]} {udp/u_RTDI_SURF/U_UDP/serverRemotePort[0]_4[6]} {udp/u_RTDI_SURF/U_UDP/serverRemotePort[0]_4[7]} {udp/u_RTDI_SURF/U_UDP/serverRemotePort[0]_4[8]} {udp/u_RTDI_SURF/U_UDP/serverRemotePort[0]_4[9]} {udp/u_RTDI_SURF/U_UDP/serverRemotePort[0]_4[10]} {udp/u_RTDI_SURF/U_UDP/serverRemotePort[0]_4[11]} {udp/u_RTDI_SURF/U_UDP/serverRemotePort[0]_4[12]} {udp/u_RTDI_SURF/U_UDP/serverRemotePort[0]_4[13]} {udp/u_RTDI_SURF/U_UDP/serverRemotePort[0]_4[14]} {udp/u_RTDI_SURF/U_UDP/serverRemotePort[0]_4[15]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe9]
set_property port_width 32 [get_debug_ports u_ila_0/probe9]
connect_debug_port u_ila_0/probe9 [get_nets [list {udp/u_RTDI_SURF/U_UDP/serverRemoteIp[0]_1[0]} {udp/u_RTDI_SURF/U_UDP/serverRemoteIp[0]_1[1]} {udp/u_RTDI_SURF/U_UDP/serverRemoteIp[0]_1[2]} {udp/u_RTDI_SURF/U_UDP/serverRemoteIp[0]_1[3]} {udp/u_RTDI_SURF/U_UDP/serverRemoteIp[0]_1[4]} {udp/u_RTDI_SURF/U_UDP/serverRemoteIp[0]_1[5]} {udp/u_RTDI_SURF/U_UDP/serverRemoteIp[0]_1[6]} {udp/u_RTDI_SURF/U_UDP/serverRemoteIp[0]_1[7]} {udp/u_RTDI_SURF/U_UDP/serverRemoteIp[0]_1[8]} {udp/u_RTDI_SURF/U_UDP/serverRemoteIp[0]_1[9]} {udp/u_RTDI_SURF/U_UDP/serverRemoteIp[0]_1[10]} {udp/u_RTDI_SURF/U_UDP/serverRemoteIp[0]_1[11]} {udp/u_RTDI_SURF/U_UDP/serverRemoteIp[0]_1[12]} {udp/u_RTDI_SURF/U_UDP/serverRemoteIp[0]_1[13]} {udp/u_RTDI_SURF/U_UDP/serverRemoteIp[0]_1[14]} {udp/u_RTDI_SURF/U_UDP/serverRemoteIp[0]_1[15]} {udp/u_RTDI_SURF/U_UDP/serverRemoteIp[0]_1[16]} {udp/u_RTDI_SURF/U_UDP/serverRemoteIp[0]_1[17]} {udp/u_RTDI_SURF/U_UDP/serverRemoteIp[0]_1[18]} {udp/u_RTDI_SURF/U_UDP/serverRemoteIp[0]_1[19]} {udp/u_RTDI_SURF/U_UDP/serverRemoteIp[0]_1[20]} {udp/u_RTDI_SURF/U_UDP/serverRemoteIp[0]_1[21]} {udp/u_RTDI_SURF/U_UDP/serverRemoteIp[0]_1[22]} {udp/u_RTDI_SURF/U_UDP/serverRemoteIp[0]_1[23]} {udp/u_RTDI_SURF/U_UDP/serverRemoteIp[0]_1[24]} {udp/u_RTDI_SURF/U_UDP/serverRemoteIp[0]_1[25]} {udp/u_RTDI_SURF/U_UDP/serverRemoteIp[0]_1[26]} {udp/u_RTDI_SURF/U_UDP/serverRemoteIp[0]_1[27]} {udp/u_RTDI_SURF/U_UDP/serverRemoteIp[0]_1[28]} {udp/u_RTDI_SURF/U_UDP/serverRemoteIp[0]_1[29]} {udp/u_RTDI_SURF/U_UDP/serverRemoteIp[0]_1[30]} {udp/u_RTDI_SURF/U_UDP/serverRemoteIp[0]_1[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe10]
set_property port_width 32 [get_debug_ports u_ila_0/probe10]
connect_debug_port u_ila_0/probe10 [get_nets [list {udp/u_RTDI_SURF/U_UDP/r[igmpIp][0]_0[0]} {udp/u_RTDI_SURF/U_UDP/r[igmpIp][0]_0[1]} {udp/u_RTDI_SURF/U_UDP/r[igmpIp][0]_0[2]} {udp/u_RTDI_SURF/U_UDP/r[igmpIp][0]_0[3]} {udp/u_RTDI_SURF/U_UDP/r[igmpIp][0]_0[4]} {udp/u_RTDI_SURF/U_UDP/r[igmpIp][0]_0[5]} {udp/u_RTDI_SURF/U_UDP/r[igmpIp][0]_0[6]} {udp/u_RTDI_SURF/U_UDP/r[igmpIp][0]_0[7]} {udp/u_RTDI_SURF/U_UDP/r[igmpIp][0]_0[8]} {udp/u_RTDI_SURF/U_UDP/r[igmpIp][0]_0[9]} {udp/u_RTDI_SURF/U_UDP/r[igmpIp][0]_0[10]} {udp/u_RTDI_SURF/U_UDP/r[igmpIp][0]_0[11]} {udp/u_RTDI_SURF/U_UDP/r[igmpIp][0]_0[12]} {udp/u_RTDI_SURF/U_UDP/r[igmpIp][0]_0[13]} {udp/u_RTDI_SURF/U_UDP/r[igmpIp][0]_0[14]} {udp/u_RTDI_SURF/U_UDP/r[igmpIp][0]_0[15]} {udp/u_RTDI_SURF/U_UDP/r[igmpIp][0]_0[16]} {udp/u_RTDI_SURF/U_UDP/r[igmpIp][0]_0[17]} {udp/u_RTDI_SURF/U_UDP/r[igmpIp][0]_0[18]} {udp/u_RTDI_SURF/U_UDP/r[igmpIp][0]_0[19]} {udp/u_RTDI_SURF/U_UDP/r[igmpIp][0]_0[20]} {udp/u_RTDI_SURF/U_UDP/r[igmpIp][0]_0[21]} {udp/u_RTDI_SURF/U_UDP/r[igmpIp][0]_0[22]} {udp/u_RTDI_SURF/U_UDP/r[igmpIp][0]_0[23]} {udp/u_RTDI_SURF/U_UDP/r[igmpIp][0]_0[24]} {udp/u_RTDI_SURF/U_UDP/r[igmpIp][0]_0[25]} {udp/u_RTDI_SURF/U_UDP/r[igmpIp][0]_0[26]} {udp/u_RTDI_SURF/U_UDP/r[igmpIp][0]_0[27]} {udp/u_RTDI_SURF/U_UDP/r[igmpIp][0]_0[28]} {udp/u_RTDI_SURF/U_UDP/r[igmpIp][0]_0[29]} {udp/u_RTDI_SURF/U_UDP/r[igmpIp][0]_0[30]} {udp/u_RTDI_SURF/U_UDP/r[igmpIp][0]_0[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe11]
set_property port_width 32 [get_debug_ports u_ila_0/probe11]
connect_debug_port u_ila_0/probe11 [get_nets [list {udp/u_RTDI_SURF/U_UDP/r[softIp][0]} {udp/u_RTDI_SURF/U_UDP/r[softIp][1]} {udp/u_RTDI_SURF/U_UDP/r[softIp][2]} {udp/u_RTDI_SURF/U_UDP/r[softIp][3]} {udp/u_RTDI_SURF/U_UDP/r[softIp][4]} {udp/u_RTDI_SURF/U_UDP/r[softIp][5]} {udp/u_RTDI_SURF/U_UDP/r[softIp][6]} {udp/u_RTDI_SURF/U_UDP/r[softIp][7]} {udp/u_RTDI_SURF/U_UDP/r[softIp][8]} {udp/u_RTDI_SURF/U_UDP/r[softIp][9]} {udp/u_RTDI_SURF/U_UDP/r[softIp][10]} {udp/u_RTDI_SURF/U_UDP/r[softIp][11]} {udp/u_RTDI_SURF/U_UDP/r[softIp][12]} {udp/u_RTDI_SURF/U_UDP/r[softIp][13]} {udp/u_RTDI_SURF/U_UDP/r[softIp][14]} {udp/u_RTDI_SURF/U_UDP/r[softIp][15]} {udp/u_RTDI_SURF/U_UDP/r[softIp][16]} {udp/u_RTDI_SURF/U_UDP/r[softIp][17]} {udp/u_RTDI_SURF/U_UDP/r[softIp][18]} {udp/u_RTDI_SURF/U_UDP/r[softIp][19]} {udp/u_RTDI_SURF/U_UDP/r[softIp][20]} {udp/u_RTDI_SURF/U_UDP/r[softIp][21]} {udp/u_RTDI_SURF/U_UDP/r[softIp][22]} {udp/u_RTDI_SURF/U_UDP/r[softIp][23]} {udp/u_RTDI_SURF/U_UDP/r[softIp][24]} {udp/u_RTDI_SURF/U_UDP/r[softIp][25]} {udp/u_RTDI_SURF/U_UDP/r[softIp][26]} {udp/u_RTDI_SURF/U_UDP/r[softIp][27]} {udp/u_RTDI_SURF/U_UDP/r[softIp][28]} {udp/u_RTDI_SURF/U_UDP/r[softIp][29]} {udp/u_RTDI_SURF/U_UDP/r[softIp][30]} {udp/u_RTDI_SURF/U_UDP/r[softIp][31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe12]
set_property port_width 48 [get_debug_ports u_ila_0/probe12]
connect_debug_port u_ila_0/probe12 [get_nets [list {udp/u_RTDI_SURF/U_UDP/r[softMac][0]} {udp/u_RTDI_SURF/U_UDP/r[softMac][1]} {udp/u_RTDI_SURF/U_UDP/r[softMac][2]} {udp/u_RTDI_SURF/U_UDP/r[softMac][3]} {udp/u_RTDI_SURF/U_UDP/r[softMac][4]} {udp/u_RTDI_SURF/U_UDP/r[softMac][5]} {udp/u_RTDI_SURF/U_UDP/r[softMac][6]} {udp/u_RTDI_SURF/U_UDP/r[softMac][7]} {udp/u_RTDI_SURF/U_UDP/r[softMac][8]} {udp/u_RTDI_SURF/U_UDP/r[softMac][9]} {udp/u_RTDI_SURF/U_UDP/r[softMac][10]} {udp/u_RTDI_SURF/U_UDP/r[softMac][11]} {udp/u_RTDI_SURF/U_UDP/r[softMac][12]} {udp/u_RTDI_SURF/U_UDP/r[softMac][13]} {udp/u_RTDI_SURF/U_UDP/r[softMac][14]} {udp/u_RTDI_SURF/U_UDP/r[softMac][15]} {udp/u_RTDI_SURF/U_UDP/r[softMac][16]} {udp/u_RTDI_SURF/U_UDP/r[softMac][17]} {udp/u_RTDI_SURF/U_UDP/r[softMac][18]} {udp/u_RTDI_SURF/U_UDP/r[softMac][19]} {udp/u_RTDI_SURF/U_UDP/r[softMac][20]} {udp/u_RTDI_SURF/U_UDP/r[softMac][21]} {udp/u_RTDI_SURF/U_UDP/r[softMac][22]} {udp/u_RTDI_SURF/U_UDP/r[softMac][23]} {udp/u_RTDI_SURF/U_UDP/r[softMac][24]} {udp/u_RTDI_SURF/U_UDP/r[softMac][25]} {udp/u_RTDI_SURF/U_UDP/r[softMac][26]} {udp/u_RTDI_SURF/U_UDP/r[softMac][27]} {udp/u_RTDI_SURF/U_UDP/r[softMac][28]} {udp/u_RTDI_SURF/U_UDP/r[softMac][29]} {udp/u_RTDI_SURF/U_UDP/r[softMac][30]} {udp/u_RTDI_SURF/U_UDP/r[softMac][31]} {udp/u_RTDI_SURF/U_UDP/r[softMac][32]} {udp/u_RTDI_SURF/U_UDP/r[softMac][33]} {udp/u_RTDI_SURF/U_UDP/r[softMac][34]} {udp/u_RTDI_SURF/U_UDP/r[softMac][35]} {udp/u_RTDI_SURF/U_UDP/r[softMac][36]} {udp/u_RTDI_SURF/U_UDP/r[softMac][37]} {udp/u_RTDI_SURF/U_UDP/r[softMac][38]} {udp/u_RTDI_SURF/U_UDP/r[softMac][39]} {udp/u_RTDI_SURF/U_UDP/r[softMac][40]} {udp/u_RTDI_SURF/U_UDP/r[softMac][41]} {udp/u_RTDI_SURF/U_UDP/r[softMac][42]} {udp/u_RTDI_SURF/U_UDP/r[softMac][43]} {udp/u_RTDI_SURF/U_UDP/r[softMac][44]} {udp/u_RTDI_SURF/U_UDP/r[softMac][45]} {udp/u_RTDI_SURF/U_UDP/r[softMac][46]} {udp/u_RTDI_SURF/U_UDP/r[softMac][47]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe13]
set_property port_width 16 [get_debug_ports u_ila_0/probe13]
connect_debug_port u_ila_0/probe13 [get_nets [list {decoder/dac_data_buffer[0][0]} {decoder/dac_data_buffer[0][1]} {decoder/dac_data_buffer[0][2]} {decoder/dac_data_buffer[0][3]} {decoder/dac_data_buffer[0][4]} {decoder/dac_data_buffer[0][5]} {decoder/dac_data_buffer[0][6]} {decoder/dac_data_buffer[0][7]} {decoder/dac_data_buffer[0][8]} {decoder/dac_data_buffer[0][9]} {decoder/dac_data_buffer[0][10]} {decoder/dac_data_buffer[0][11]} {decoder/dac_data_buffer[0][12]} {decoder/dac_data_buffer[0][13]} {decoder/dac_data_buffer[0][14]} {decoder/dac_data_buffer[0][15]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe14]
set_property port_width 16 [get_debug_ports u_ila_0/probe14]
connect_debug_port u_ila_0/probe14 [get_nets [list {decoder/dac_data_buffer[1][0]} {decoder/dac_data_buffer[1][1]} {decoder/dac_data_buffer[1][2]} {decoder/dac_data_buffer[1][3]} {decoder/dac_data_buffer[1][4]} {decoder/dac_data_buffer[1][5]} {decoder/dac_data_buffer[1][6]} {decoder/dac_data_buffer[1][7]} {decoder/dac_data_buffer[1][8]} {decoder/dac_data_buffer[1][9]} {decoder/dac_data_buffer[1][10]} {decoder/dac_data_buffer[1][11]} {decoder/dac_data_buffer[1][12]} {decoder/dac_data_buffer[1][13]} {decoder/dac_data_buffer[1][14]} {decoder/dac_data_buffer[1][15]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe15]
set_property port_width 16 [get_debug_ports u_ila_0/probe15]
connect_debug_port u_ila_0/probe15 [get_nets [list {decoder/dac_data_buffer[2][0]} {decoder/dac_data_buffer[2][1]} {decoder/dac_data_buffer[2][2]} {decoder/dac_data_buffer[2][3]} {decoder/dac_data_buffer[2][4]} {decoder/dac_data_buffer[2][5]} {decoder/dac_data_buffer[2][6]} {decoder/dac_data_buffer[2][7]} {decoder/dac_data_buffer[2][8]} {decoder/dac_data_buffer[2][9]} {decoder/dac_data_buffer[2][10]} {decoder/dac_data_buffer[2][11]} {decoder/dac_data_buffer[2][12]} {decoder/dac_data_buffer[2][13]} {decoder/dac_data_buffer[2][14]} {decoder/dac_data_buffer[2][15]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe16]
set_property port_width 16 [get_debug_ports u_ila_0/probe16]
connect_debug_port u_ila_0/probe16 [get_nets [list {decoder/dac_data_buffer[3][0]} {decoder/dac_data_buffer[3][1]} {decoder/dac_data_buffer[3][2]} {decoder/dac_data_buffer[3][3]} {decoder/dac_data_buffer[3][4]} {decoder/dac_data_buffer[3][5]} {decoder/dac_data_buffer[3][6]} {decoder/dac_data_buffer[3][7]} {decoder/dac_data_buffer[3][8]} {decoder/dac_data_buffer[3][9]} {decoder/dac_data_buffer[3][10]} {decoder/dac_data_buffer[3][11]} {decoder/dac_data_buffer[3][12]} {decoder/dac_data_buffer[3][13]} {decoder/dac_data_buffer[3][14]} {decoder/dac_data_buffer[3][15]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe17]
set_property port_width 32 [get_debug_ports u_ila_0/probe17]
connect_debug_port u_ila_0/probe17 [get_nets [list {decoder/fc[0]} {decoder/fc[1]} {decoder/fc[2]} {decoder/fc[3]} {decoder/fc[4]} {decoder/fc[5]} {decoder/fc[6]} {decoder/fc[7]} {decoder/fc[8]} {decoder/fc[9]} {decoder/fc[10]} {decoder/fc[11]} {decoder/fc[12]} {decoder/fc[13]} {decoder/fc[14]} {decoder/fc[15]} {decoder/fc[16]} {decoder/fc[17]} {decoder/fc[18]} {decoder/fc[19]} {decoder/fc[20]} {decoder/fc[21]} {decoder/fc[22]} {decoder/fc[23]} {decoder/fc[24]} {decoder/fc[25]} {decoder/fc[26]} {decoder/fc[27]} {decoder/fc[28]} {decoder/fc[29]} {decoder/fc[30]} {decoder/fc[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe18]
set_property port_width 16 [get_debug_ports u_ila_0/probe18]
connect_debug_port u_ila_0/probe18 [get_nets [list {decoder/tdata[0]} {decoder/tdata[1]} {decoder/tdata[2]} {decoder/tdata[3]} {decoder/tdata[4]} {decoder/tdata[5]} {decoder/tdata[6]} {decoder/tdata[7]} {decoder/tdata[8]} {decoder/tdata[9]} {decoder/tdata[10]} {decoder/tdata[11]} {decoder/tdata[12]} {decoder/tdata[13]} {decoder/tdata[14]} {decoder/tdata[15]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe19]
set_property port_width 2 [get_debug_ports u_ila_0/probe19]
connect_debug_port u_ila_0/probe19 [get_nets [list {clock_speed[0]} {clock_speed[1]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe20]
set_property port_width 8 [get_debug_ports u_ila_0/probe20]
connect_debug_port u_ila_0/probe20 [get_nets [list {gmii_rxd[0]} {gmii_rxd[1]} {gmii_rxd[2]} {gmii_rxd[3]} {gmii_rxd[4]} {gmii_rxd[5]} {gmii_rxd[6]} {gmii_rxd[7]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe21]
set_property port_width 8 [get_debug_ports u_ila_0/probe21]
connect_debug_port u_ila_0/probe21 [get_nets [list {gmii_txd[0]} {gmii_txd[1]} {gmii_txd[2]} {gmii_txd[3]} {gmii_txd[4]} {gmii_txd[5]} {gmii_txd[6]} {gmii_txd[7]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe22]
set_property port_width 128 [get_debug_ports u_ila_0/probe22]
connect_debug_port u_ila_0/probe22 [get_nets [list {m_mac_tx_tdata[0]} {m_mac_tx_tdata[1]} {m_mac_tx_tdata[2]} {m_mac_tx_tdata[3]} {m_mac_tx_tdata[4]} {m_mac_tx_tdata[5]} {m_mac_tx_tdata[6]} {m_mac_tx_tdata[7]} {m_mac_tx_tdata[8]} {m_mac_tx_tdata[9]} {m_mac_tx_tdata[10]} {m_mac_tx_tdata[11]} {m_mac_tx_tdata[12]} {m_mac_tx_tdata[13]} {m_mac_tx_tdata[14]} {m_mac_tx_tdata[15]} {m_mac_tx_tdata[16]} {m_mac_tx_tdata[17]} {m_mac_tx_tdata[18]} {m_mac_tx_tdata[19]} {m_mac_tx_tdata[20]} {m_mac_tx_tdata[21]} {m_mac_tx_tdata[22]} {m_mac_tx_tdata[23]} {m_mac_tx_tdata[24]} {m_mac_tx_tdata[25]} {m_mac_tx_tdata[26]} {m_mac_tx_tdata[27]} {m_mac_tx_tdata[28]} {m_mac_tx_tdata[29]} {m_mac_tx_tdata[30]} {m_mac_tx_tdata[31]} {m_mac_tx_tdata[32]} {m_mac_tx_tdata[33]} {m_mac_tx_tdata[34]} {m_mac_tx_tdata[35]} {m_mac_tx_tdata[36]} {m_mac_tx_tdata[37]} {m_mac_tx_tdata[38]} {m_mac_tx_tdata[39]} {m_mac_tx_tdata[40]} {m_mac_tx_tdata[41]} {m_mac_tx_tdata[42]} {m_mac_tx_tdata[43]} {m_mac_tx_tdata[44]} {m_mac_tx_tdata[45]} {m_mac_tx_tdata[46]} {m_mac_tx_tdata[47]} {m_mac_tx_tdata[48]} {m_mac_tx_tdata[49]} {m_mac_tx_tdata[50]} {m_mac_tx_tdata[51]} {m_mac_tx_tdata[52]} {m_mac_tx_tdata[53]} {m_mac_tx_tdata[54]} {m_mac_tx_tdata[55]} {m_mac_tx_tdata[56]} {m_mac_tx_tdata[57]} {m_mac_tx_tdata[58]} {m_mac_tx_tdata[59]} {m_mac_tx_tdata[60]} {m_mac_tx_tdata[61]} {m_mac_tx_tdata[62]} {m_mac_tx_tdata[63]} {m_mac_tx_tdata[64]} {m_mac_tx_tdata[65]} {m_mac_tx_tdata[66]} {m_mac_tx_tdata[67]} {m_mac_tx_tdata[68]} {m_mac_tx_tdata[69]} {m_mac_tx_tdata[70]} {m_mac_tx_tdata[71]} {m_mac_tx_tdata[72]} {m_mac_tx_tdata[73]} {m_mac_tx_tdata[74]} {m_mac_tx_tdata[75]} {m_mac_tx_tdata[76]} {m_mac_tx_tdata[77]} {m_mac_tx_tdata[78]} {m_mac_tx_tdata[79]} {m_mac_tx_tdata[80]} {m_mac_tx_tdata[81]} {m_mac_tx_tdata[82]} {m_mac_tx_tdata[83]} {m_mac_tx_tdata[84]} {m_mac_tx_tdata[85]} {m_mac_tx_tdata[86]} {m_mac_tx_tdata[87]} {m_mac_tx_tdata[88]} {m_mac_tx_tdata[89]} {m_mac_tx_tdata[90]} {m_mac_tx_tdata[91]} {m_mac_tx_tdata[92]} {m_mac_tx_tdata[93]} {m_mac_tx_tdata[94]} {m_mac_tx_tdata[95]} {m_mac_tx_tdata[96]} {m_mac_tx_tdata[97]} {m_mac_tx_tdata[98]} {m_mac_tx_tdata[99]} {m_mac_tx_tdata[100]} {m_mac_tx_tdata[101]} {m_mac_tx_tdata[102]} {m_mac_tx_tdata[103]} {m_mac_tx_tdata[104]} {m_mac_tx_tdata[105]} {m_mac_tx_tdata[106]} {m_mac_tx_tdata[107]} {m_mac_tx_tdata[108]} {m_mac_tx_tdata[109]} {m_mac_tx_tdata[110]} {m_mac_tx_tdata[111]} {m_mac_tx_tdata[112]} {m_mac_tx_tdata[113]} {m_mac_tx_tdata[114]} {m_mac_tx_tdata[115]} {m_mac_tx_tdata[116]} {m_mac_tx_tdata[117]} {m_mac_tx_tdata[118]} {m_mac_tx_tdata[119]} {m_mac_tx_tdata[120]} {m_mac_tx_tdata[121]} {m_mac_tx_tdata[122]} {m_mac_tx_tdata[123]} {m_mac_tx_tdata[124]} {m_mac_tx_tdata[125]} {m_mac_tx_tdata[126]} {m_mac_tx_tdata[127]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe23]
set_property port_width 16 [get_debug_ports u_ila_0/probe23]
connect_debug_port u_ila_0/probe23 [get_nets [list {m_server_rx_tdata[0]} {m_server_rx_tdata[1]} {m_server_rx_tdata[2]} {m_server_rx_tdata[3]} {m_server_rx_tdata[4]} {m_server_rx_tdata[5]} {m_server_rx_tdata[6]} {m_server_rx_tdata[7]} {m_server_rx_tdata[8]} {m_server_rx_tdata[9]} {m_server_rx_tdata[10]} {m_server_rx_tdata[11]} {m_server_rx_tdata[12]} {m_server_rx_tdata[13]} {m_server_rx_tdata[14]} {m_server_rx_tdata[15]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe24]
set_property port_width 80 [get_debug_ports u_ila_0/probe24]
connect_debug_port u_ila_0/probe24 [get_nets [list {s_client_tx_tdata[0]} {s_client_tx_tdata[1]} {s_client_tx_tdata[2]} {s_client_tx_tdata[3]} {s_client_tx_tdata[4]} {s_client_tx_tdata[5]} {s_client_tx_tdata[6]} {s_client_tx_tdata[7]} {s_client_tx_tdata[8]} {s_client_tx_tdata[9]} {s_client_tx_tdata[10]} {s_client_tx_tdata[11]} {s_client_tx_tdata[12]} {s_client_tx_tdata[13]} {s_client_tx_tdata[14]} {s_client_tx_tdata[15]} {s_client_tx_tdata[16]} {s_client_tx_tdata[17]} {s_client_tx_tdata[18]} {s_client_tx_tdata[19]} {s_client_tx_tdata[20]} {s_client_tx_tdata[21]} {s_client_tx_tdata[22]} {s_client_tx_tdata[23]} {s_client_tx_tdata[24]} {s_client_tx_tdata[25]} {s_client_tx_tdata[26]} {s_client_tx_tdata[27]} {s_client_tx_tdata[28]} {s_client_tx_tdata[29]} {s_client_tx_tdata[30]} {s_client_tx_tdata[31]} {s_client_tx_tdata[32]} {s_client_tx_tdata[33]} {s_client_tx_tdata[34]} {s_client_tx_tdata[35]} {s_client_tx_tdata[36]} {s_client_tx_tdata[37]} {s_client_tx_tdata[38]} {s_client_tx_tdata[39]} {s_client_tx_tdata[40]} {s_client_tx_tdata[41]} {s_client_tx_tdata[42]} {s_client_tx_tdata[43]} {s_client_tx_tdata[44]} {s_client_tx_tdata[45]} {s_client_tx_tdata[46]} {s_client_tx_tdata[47]} {s_client_tx_tdata[48]} {s_client_tx_tdata[49]} {s_client_tx_tdata[50]} {s_client_tx_tdata[51]} {s_client_tx_tdata[52]} {s_client_tx_tdata[53]} {s_client_tx_tdata[54]} {s_client_tx_tdata[55]} {s_client_tx_tdata[56]} {s_client_tx_tdata[57]} {s_client_tx_tdata[58]} {s_client_tx_tdata[59]} {s_client_tx_tdata[60]} {s_client_tx_tdata[61]} {s_client_tx_tdata[62]} {s_client_tx_tdata[63]} {s_client_tx_tdata[64]} {s_client_tx_tdata[65]} {s_client_tx_tdata[66]} {s_client_tx_tdata[67]} {s_client_tx_tdata[68]} {s_client_tx_tdata[69]} {s_client_tx_tdata[70]} {s_client_tx_tdata[71]} {s_client_tx_tdata[72]} {s_client_tx_tdata[73]} {s_client_tx_tdata[74]} {s_client_tx_tdata[75]} {s_client_tx_tdata[76]} {s_client_tx_tdata[77]} {s_client_tx_tdata[78]} {s_client_tx_tdata[79]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe25]
set_property port_width 128 [get_debug_ports u_ila_0/probe25]
connect_debug_port u_ila_0/probe25 [get_nets [list {s_mac_rx_tdata[0]} {s_mac_rx_tdata[1]} {s_mac_rx_tdata[2]} {s_mac_rx_tdata[3]} {s_mac_rx_tdata[4]} {s_mac_rx_tdata[5]} {s_mac_rx_tdata[6]} {s_mac_rx_tdata[7]} {s_mac_rx_tdata[8]} {s_mac_rx_tdata[9]} {s_mac_rx_tdata[10]} {s_mac_rx_tdata[11]} {s_mac_rx_tdata[12]} {s_mac_rx_tdata[13]} {s_mac_rx_tdata[14]} {s_mac_rx_tdata[15]} {s_mac_rx_tdata[16]} {s_mac_rx_tdata[17]} {s_mac_rx_tdata[18]} {s_mac_rx_tdata[19]} {s_mac_rx_tdata[20]} {s_mac_rx_tdata[21]} {s_mac_rx_tdata[22]} {s_mac_rx_tdata[23]} {s_mac_rx_tdata[24]} {s_mac_rx_tdata[25]} {s_mac_rx_tdata[26]} {s_mac_rx_tdata[27]} {s_mac_rx_tdata[28]} {s_mac_rx_tdata[29]} {s_mac_rx_tdata[30]} {s_mac_rx_tdata[31]} {s_mac_rx_tdata[32]} {s_mac_rx_tdata[33]} {s_mac_rx_tdata[34]} {s_mac_rx_tdata[35]} {s_mac_rx_tdata[36]} {s_mac_rx_tdata[37]} {s_mac_rx_tdata[38]} {s_mac_rx_tdata[39]} {s_mac_rx_tdata[40]} {s_mac_rx_tdata[41]} {s_mac_rx_tdata[42]} {s_mac_rx_tdata[43]} {s_mac_rx_tdata[44]} {s_mac_rx_tdata[45]} {s_mac_rx_tdata[46]} {s_mac_rx_tdata[47]} {s_mac_rx_tdata[48]} {s_mac_rx_tdata[49]} {s_mac_rx_tdata[50]} {s_mac_rx_tdata[51]} {s_mac_rx_tdata[52]} {s_mac_rx_tdata[53]} {s_mac_rx_tdata[54]} {s_mac_rx_tdata[55]} {s_mac_rx_tdata[56]} {s_mac_rx_tdata[57]} {s_mac_rx_tdata[58]} {s_mac_rx_tdata[59]} {s_mac_rx_tdata[60]} {s_mac_rx_tdata[61]} {s_mac_rx_tdata[62]} {s_mac_rx_tdata[63]} {s_mac_rx_tdata[64]} {s_mac_rx_tdata[65]} {s_mac_rx_tdata[66]} {s_mac_rx_tdata[67]} {s_mac_rx_tdata[68]} {s_mac_rx_tdata[69]} {s_mac_rx_tdata[70]} {s_mac_rx_tdata[71]} {s_mac_rx_tdata[72]} {s_mac_rx_tdata[73]} {s_mac_rx_tdata[74]} {s_mac_rx_tdata[75]} {s_mac_rx_tdata[76]} {s_mac_rx_tdata[77]} {s_mac_rx_tdata[78]} {s_mac_rx_tdata[79]} {s_mac_rx_tdata[80]} {s_mac_rx_tdata[81]} {s_mac_rx_tdata[82]} {s_mac_rx_tdata[83]} {s_mac_rx_tdata[84]} {s_mac_rx_tdata[85]} {s_mac_rx_tdata[86]} {s_mac_rx_tdata[87]} {s_mac_rx_tdata[88]} {s_mac_rx_tdata[89]} {s_mac_rx_tdata[90]} {s_mac_rx_tdata[91]} {s_mac_rx_tdata[92]} {s_mac_rx_tdata[93]} {s_mac_rx_tdata[94]} {s_mac_rx_tdata[95]} {s_mac_rx_tdata[96]} {s_mac_rx_tdata[97]} {s_mac_rx_tdata[98]} {s_mac_rx_tdata[99]} {s_mac_rx_tdata[100]} {s_mac_rx_tdata[101]} {s_mac_rx_tdata[102]} {s_mac_rx_tdata[103]} {s_mac_rx_tdata[104]} {s_mac_rx_tdata[105]} {s_mac_rx_tdata[106]} {s_mac_rx_tdata[107]} {s_mac_rx_tdata[108]} {s_mac_rx_tdata[109]} {s_mac_rx_tdata[110]} {s_mac_rx_tdata[111]} {s_mac_rx_tdata[112]} {s_mac_rx_tdata[113]} {s_mac_rx_tdata[114]} {s_mac_rx_tdata[115]} {s_mac_rx_tdata[116]} {s_mac_rx_tdata[117]} {s_mac_rx_tdata[118]} {s_mac_rx_tdata[119]} {s_mac_rx_tdata[120]} {s_mac_rx_tdata[121]} {s_mac_rx_tdata[122]} {s_mac_rx_tdata[123]} {s_mac_rx_tdata[124]} {s_mac_rx_tdata[125]} {s_mac_rx_tdata[126]} {s_mac_rx_tdata[127]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe26]
set_property port_width 12 [get_debug_ports u_ila_0/probe26]
connect_debug_port u_ila_0/probe26 [get_nets [list {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/fifoWrCount[0]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/fifoWrCount[1]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/fifoWrCount[2]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/fifoWrCount[3]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/fifoWrCount[4]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/fifoWrCount[5]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/fifoWrCount[6]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/fifoWrCount[7]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/fifoWrCount[8]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/fifoWrCount[9]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/fifoWrCount[10]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/fifoWrCount[11]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe27]
set_property port_width 4 [get_debug_ports u_ila_0/probe27]
connect_debug_port u_ila_0/probe27 [get_nets [list {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/fifoReadUser[0]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/fifoReadUser[1]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/fifoReadUser[2]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/fifoReadUser[3]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe28]
set_property port_width 1 [get_debug_ports u_ila_0/probe28]
connect_debug_port u_ila_0/probe28 [get_nets [list {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/fifoPauseThresh[11]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe29]
set_property port_width 4 [get_debug_ports u_ila_0/probe29]
connect_debug_port u_ila_0/probe29 [get_nets [list {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/fifoWriteUser[0]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/fifoWriteUser[1]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/fifoWriteUser[2]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/fifoWriteUser[3]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe30]
set_property port_width 8 [get_debug_ports u_ila_0/probe30]
connect_debug_port u_ila_0/probe30 [get_nets [list {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/sideBand[1][0]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/sideBand[1][1]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/sideBand[1][2]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/sideBand[1][3]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/sideBand[1][4]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/sideBand[1][5]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/sideBand[1][6]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/sideBand[1][7]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe31]
set_property port_width 8 [get_debug_ports u_ila_0/probe31]
connect_debug_port u_ila_0/probe31 [get_nets [list {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/sideBand[0][0]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/sideBand[0][1]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/sideBand[0][2]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/sideBand[0][3]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/sideBand[0][4]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/sideBand[0][5]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/sideBand[0][6]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/sideBand[0][7]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe32]
set_property port_width 12 [get_debug_ports u_ila_0/probe32]
connect_debug_port u_ila_0/probe32 [get_nets [list {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/fifoRdCount[0]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/fifoRdCount[1]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/fifoRdCount[2]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/fifoRdCount[3]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/fifoRdCount[4]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/fifoRdCount[5]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/fifoRdCount[6]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/fifoRdCount[7]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/fifoRdCount[8]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/fifoRdCount[9]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/fifoRdCount[10]} {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/fifoRdCount[11]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe33]
set_property port_width 1 [get_debug_ports u_ila_0/probe33]
connect_debug_port u_ila_0/probe33 [get_nets [list s_mac_rx_tvalid]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe34]
set_property port_width 1 [get_debug_ports u_ila_0/probe34]
connect_debug_port u_ila_0/probe34 [get_nets [list s_mac_rx_tready]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe35]
set_property port_width 1 [get_debug_ports u_ila_0/probe35]
connect_debug_port u_ila_0/probe35 [get_nets [list update]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe36]
set_property port_width 1 [get_debug_ports u_ila_0/probe36]
connect_debug_port u_ila_0/probe36 [get_nets [list {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_ObFilter/rin[wordDropped]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe37]
set_property port_width 1 [get_debug_ports u_ila_0/probe37]
connect_debug_port u_ila_0/probe37 [get_nets [list s_client_tx_tready]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe38]
set_property port_width 1 [get_debug_ports u_ila_0/probe38]
connect_debug_port u_ila_0/probe38 [get_nets [list s_client_tx_tvalid]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe39]
set_property port_width 1 [get_debug_ports u_ila_0/probe39]
connect_debug_port u_ila_0/probe39 [get_nets [list mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/fifoWriteLast]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe40]
set_property port_width 1 [get_debug_ports u_ila_0/probe40]
connect_debug_port u_ila_0/probe40 [get_nets [list {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/fifoWriteMaster[tLast]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe41]
set_property port_width 1 [get_debug_ports u_ila_0/probe41]
connect_debug_port u_ila_0/probe41 [get_nets [list {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/fifoWriteMaster[tValid]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe42]
set_property port_width 1 [get_debug_ports u_ila_0/probe42]
connect_debug_port u_ila_0/probe42 [get_nets [list mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/fifoAFull]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe43]
set_property port_width 1 [get_debug_ports u_ila_0/probe43]
connect_debug_port u_ila_0/probe43 [get_nets [list mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/fifoFull]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe44]
set_property port_width 1 [get_debug_ports u_ila_0/probe44]
connect_debug_port u_ila_0/probe44 [get_nets [list mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/fifoPFull]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe45]
set_property port_width 1 [get_debug_ports u_ila_0/probe45]
connect_debug_port u_ila_0/probe45 [get_nets [list mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/fifoRead]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe46]
set_property port_width 1 [get_debug_ports u_ila_0/probe46]
connect_debug_port u_ila_0/probe46 [get_nets [list mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/fifoReadLast]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe47]
set_property port_width 1 [get_debug_ports u_ila_0/probe47]
connect_debug_port u_ila_0/probe47 [get_nets [list mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/fifoReady]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe48]
set_property port_width 1 [get_debug_ports u_ila_0/probe48]
connect_debug_port u_ila_0/probe48 [get_nets [list mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/fifoValidInt]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe49]
set_property port_width 1 [get_debug_ports u_ila_0/probe49]
connect_debug_port u_ila_0/probe49 [get_nets [list mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/fifoWrite]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe50]
set_property port_width 1 [get_debug_ports u_ila_0/probe50]
connect_debug_port u_ila_0/probe50 [get_nets [list {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_IbFilter/rin[frameDropped]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe51]
set_property port_width 1 [get_debug_ports u_ila_0/probe51]
connect_debug_port u_ila_0/probe51 [get_nets [list mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/sAxisRst]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe52]
set_property port_width 1 [get_debug_ports u_ila_0/probe52]
connect_debug_port u_ila_0/probe52 [get_nets [list decoder/pos]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe53]
set_property port_width 1 [get_debug_ports u_ila_0/probe53]
connect_debug_port u_ila_0/probe53 [get_nets [list {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/rin[fifoRst]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe54]
set_property port_width 1 [get_debug_ports u_ila_0/probe54]
connect_debug_port u_ila_0/probe54 [get_nets [list {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/rin[state]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe55]
set_property port_width 1 [get_debug_ports u_ila_0/probe55]
connect_debug_port u_ila_0/probe55 [get_nets [list mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/fifoRst]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe56]
set_property port_width 1 [get_debug_ports u_ila_0/probe56]
connect_debug_port u_ila_0/probe56 [get_nets [list {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_IbFilter/rin[master][tLast]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe57]
set_property port_width 1 [get_debug_ports u_ila_0/probe57]
connect_debug_port u_ila_0/probe57 [get_nets [list mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/fifoFull]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe58]
set_property port_width 1 [get_debug_ports u_ila_0/probe58]
connect_debug_port u_ila_0/probe58 [get_nets [list decoder/tlast]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe59]
set_property port_width 1 [get_debug_ports u_ila_0/probe59]
connect_debug_port u_ila_0/probe59 [get_nets [list decoder/tvalid]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe60]
set_property port_width 1 [get_debug_ports u_ila_0/probe60]
connect_debug_port u_ila_0/probe60 [get_nets [list {mac/u_GigEthGthUltraScaleCustom/U_MAC/mPrimCtrl[pause]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe61]
set_property port_width 1 [get_debug_ports u_ila_0/probe61]
connect_debug_port u_ila_0/probe61 [get_nets [list {mac/u_GigEthGthUltraScaleCustom/U_MAC/mPrimCtrl[overflow]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe62]
set_property port_width 1 [get_debug_ports u_ila_0/probe62]
connect_debug_port u_ila_0/probe62 [get_nets [list {mac/u_GigEthGthUltraScaleCustom/U_MAC/mPrimCtrl[idle]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe63]
set_property port_width 1 [get_debug_ports u_ila_0/probe63]
connect_debug_port u_ila_0/probe63 [get_nets [list {mac/coreTxAxisMaster[tValid]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe64]
set_property port_width 1 [get_debug_ports u_ila_0/probe64]
connect_debug_port u_ila_0/probe64 [get_nets [list {mac/coreTxAxisSlave[tReady]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe65]
set_property port_width 1 [get_debug_ports u_ila_0/probe65]
connect_debug_port u_ila_0/probe65 [get_nets [list {mac/coreRxAxisMaster[tValid]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe66]
set_property port_width 1 [get_debug_ports u_ila_0/probe66]
connect_debug_port u_ila_0/probe66 [get_nets [list {mac/coreRxAxisMaster[tLast]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe67]
set_property port_width 1 [get_debug_ports u_ila_0/probe67]
connect_debug_port u_ila_0/probe67 [get_nets [list {mac/coreTxAxisMaster[tLast]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe68]
set_property port_width 1 [get_debug_ports u_ila_0/probe68]
connect_debug_port u_ila_0/probe68 [get_nets [list {mac/u_GigEthGthUltraScaleCustom/U_MAC/mPrimMaster[tValid]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe69]
set_property port_width 1 [get_debug_ports u_ila_0/probe69]
connect_debug_port u_ila_0/probe69 [get_nets [list {mac/coreRxAxisSlave[tReady]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe70]
set_property port_width 1 [get_debug_ports u_ila_0/probe70]
connect_debug_port u_ila_0/probe70 [get_nets [list {mac/u_GigEthGthUltraScaleCustom/U_MAC/mPrimMaster[tLast]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe71]
set_property port_width 1 [get_debug_ports u_ila_0/probe71]
connect_debug_port u_ila_0/probe71 [get_nets [list {mac/ethStatus[rxCrcErrorCnt]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe72]
set_property port_width 1 [get_debug_ports u_ila_0/probe72]
connect_debug_port u_ila_0/probe72 [get_nets [list {mac/ethStatus[rxFifoDropCnt]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe73]
set_property port_width 1 [get_debug_ports u_ila_0/probe73]
connect_debug_port u_ila_0/probe73 [get_nets [list {mac/ethStatus[rxCountEn]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe74]
set_property port_width 1 [get_debug_ports u_ila_0/probe74]
connect_debug_port u_ila_0/probe74 [get_nets [list {mac/ethStatus[txCountEn]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe75]
set_property port_width 1 [get_debug_ports u_ila_0/probe75]
connect_debug_port u_ila_0/probe75 [get_nets [list {mac/ethStatus[txNotReadyCnt]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe76]
set_property port_width 1 [get_debug_ports u_ila_0/probe76]
connect_debug_port u_ila_0/probe76 [get_nets [list {mac/ethStatus[rxOverFlow]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe77]
set_property port_width 1 [get_debug_ports u_ila_0/probe77]
connect_debug_port u_ila_0/probe77 [get_nets [list {mac/ethStatus[rxPauseCnt]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe78]
set_property port_width 1 [get_debug_ports u_ila_0/probe78]
connect_debug_port u_ila_0/probe78 [get_nets [list {mac/ethStatus[txPauseCnt]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe79]
set_property port_width 1 [get_debug_ports u_ila_0/probe79]
connect_debug_port u_ila_0/probe79 [get_nets [list {mac/ethStatus[txUnderRunCnt]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe80]
set_property port_width 1 [get_debug_ports u_ila_0/probe80]
connect_debug_port u_ila_0/probe80 [get_nets [list {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/sAxisCtrl[idle]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe81]
set_property port_width 1 [get_debug_ports u_ila_0/probe81]
connect_debug_port u_ila_0/probe81 [get_nets [list {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/sAxisCtrl[overflow]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe82]
set_property port_width 1 [get_debug_ports u_ila_0/probe82]
connect_debug_port u_ila_0/probe82 [get_nets [list {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_Fifo/sAxisCtrl[pause]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe83]
set_property port_width 1 [get_debug_ports u_ila_0/probe83]
connect_debug_port u_ila_0/probe83 [get_nets [list {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_IbFilter/rin[overflow]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe84]
set_property port_width 1 [get_debug_ports u_ila_0/probe84]
connect_debug_port u_ila_0/probe84 [get_nets [list {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_IbFilter/rin[master][tValid]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe85]
set_property port_width 1 [get_debug_ports u_ila_0/probe85]
connect_debug_port u_ila_0/probe85 [get_nets [list {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_IbFilter/rin[tDest]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe86]
set_property port_width 1 [get_debug_ports u_ila_0/probe86]
connect_debug_port u_ila_0/probe86 [get_nets [list {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_IbFilter/rin[wordDropped]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe87]
set_property port_width 1 [get_debug_ports u_ila_0/probe87]
connect_debug_port u_ila_0/probe87 [get_nets [list m_server_rx_tvalid]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe88]
set_property port_width 1 [get_debug_ports u_ila_0/probe88]
connect_debug_port u_ila_0/probe88 [get_nets [list m_server_rx_tready]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe89]
set_property port_width 1 [get_debug_ports u_ila_0/probe89]
connect_debug_port u_ila_0/probe89 [get_nets [list m_mac_tx_tvalid]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe90]
set_property port_width 1 [get_debug_ports u_ila_0/probe90]
connect_debug_port u_ila_0/probe90 [get_nets [list link_status]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe91]
set_property port_width 1 [get_debug_ports u_ila_0/probe91]
connect_debug_port u_ila_0/probe91 [get_nets [list gmii_tx_er]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe92]
set_property port_width 1 [get_debug_ports u_ila_0/probe92]
connect_debug_port u_ila_0/probe92 [get_nets [list gmii_tx_en]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe93]
set_property port_width 1 [get_debug_ports u_ila_0/probe93]
connect_debug_port u_ila_0/probe93 [get_nets [list gmii_rx_er]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe94]
set_property port_width 1 [get_debug_ports u_ila_0/probe94]
connect_debug_port u_ila_0/probe94 [get_nets [list m_mac_tx_tready]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe95]
set_property port_width 1 [get_debug_ports u_ila_0/probe95]
connect_debug_port u_ila_0/probe95 [get_nets [list gmii_rx_dv]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe96]
set_property port_width 1 [get_debug_ports u_ila_0/probe96]
connect_debug_port u_ila_0/probe96 [get_nets [list duplex_status]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe97]
set_property port_width 1 [get_debug_ports u_ila_0/probe97]
connect_debug_port u_ila_0/probe97 [get_nets [list {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_ObFilter/rin[master][tLast]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe98]
set_property port_width 1 [get_debug_ports u_ila_0/probe98]
connect_debug_port u_ila_0/probe98 [get_nets [list {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_ObFilter/rin[eofe]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe99]
set_property port_width 1 [get_debug_ports u_ila_0/probe99]
connect_debug_port u_ila_0/probe99 [get_nets [list {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_ObFilter/rin[frameDropped]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe100]
set_property port_width 1 [get_debug_ports u_ila_0/probe100]
connect_debug_port u_ila_0/probe100 [get_nets [list {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_ObFilter/rin[sof]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe101]
set_property port_width 1 [get_debug_ports u_ila_0/probe101]
connect_debug_port u_ila_0/probe101 [get_nets [list {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_ObFilter/rin[slave][tReady]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe102]
set_property port_width 1 [get_debug_ports u_ila_0/probe102]
connect_debug_port u_ila_0/probe102 [get_nets [list {mac/u_GigEthGthUltraScaleCustom/U_MAC/U_RxFifo/U_Fifo/U_ObFilter/rin[master][tValid]}]]
create_debug_core u_ila_1 ila
set_property ALL_PROBE_SAME_MU true [get_debug_cores u_ila_1]
set_property ALL_PROBE_SAME_MU_CNT 1 [get_debug_cores u_ila_1]
set_property C_ADV_TRIGGER false [get_debug_cores u_ila_1]
set_property C_DATA_DEPTH 1024 [get_debug_cores u_ila_1]
set_property C_EN_STRG_QUAL false [get_debug_cores u_ila_1]
set_property C_INPUT_PIPE_STAGES 0 [get_debug_cores u_ila_1]
set_property C_TRIGIN_EN false [get_debug_cores u_ila_1]
set_property C_TRIGOUT_EN false [get_debug_cores u_ila_1]
set_property port_width 1 [get_debug_ports u_ila_1/clk]
connect_debug_port u_ila_1/clk [get_nets [list clk25]]
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe0]
set_property port_width 24 [get_debug_ports u_ila_1/probe0]
connect_debug_port u_ila_1/probe0 [get_nets [list {dac_loop[1].dac_inist/data[0]} {dac_loop[1].dac_inist/data[1]} {dac_loop[1].dac_inist/data[2]} {dac_loop[1].dac_inist/data[3]} {dac_loop[1].dac_inist/data[4]} {dac_loop[1].dac_inist/data[5]} {dac_loop[1].dac_inist/data[6]} {dac_loop[1].dac_inist/data[7]} {dac_loop[1].dac_inist/data[8]} {dac_loop[1].dac_inist/data[9]} {dac_loop[1].dac_inist/data[10]} {dac_loop[1].dac_inist/data[11]} {dac_loop[1].dac_inist/data[12]} {dac_loop[1].dac_inist/data[13]} {dac_loop[1].dac_inist/data[14]} {dac_loop[1].dac_inist/data[15]} {dac_loop[1].dac_inist/data[16]} {dac_loop[1].dac_inist/data[17]} {dac_loop[1].dac_inist/data[18]} {dac_loop[1].dac_inist/data[19]} {dac_loop[1].dac_inist/data[20]} {dac_loop[1].dac_inist/data[21]} {dac_loop[1].dac_inist/data[22]} {dac_loop[1].dac_inist/data[23]}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe1]
set_property port_width 5 [get_debug_ports u_ila_1/probe1]
connect_debug_port u_ila_1/probe1 [get_nets [list {dac_loop[0].dac_inist/dac_ad5760_inst/sig_bit_count[0]} {dac_loop[0].dac_inist/dac_ad5760_inst/sig_bit_count[1]} {dac_loop[0].dac_inist/dac_ad5760_inst/sig_bit_count[2]} {dac_loop[0].dac_inist/dac_ad5760_inst/sig_bit_count[3]} {dac_loop[0].dac_inist/dac_ad5760_inst/sig_bit_count[4]}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe2]
set_property port_width 3 [get_debug_ports u_ila_1/probe2]
connect_debug_port u_ila_1/probe2 [get_nets [list {dac_loop[0].dac_inist/dac_state[0]} {dac_loop[0].dac_inist/dac_state[1]} {dac_loop[0].dac_inist/dac_state[2]}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe3]
set_property port_width 3 [get_debug_ports u_ila_1/probe3]
connect_debug_port u_ila_1/probe3 [get_nets [list {dac_loop[0].dac_inist/dac_ad5760_inst/dac_state[0]} {dac_loop[0].dac_inist/dac_ad5760_inst/dac_state[1]} {dac_loop[0].dac_inist/dac_ad5760_inst/dac_state[2]}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe4]
set_property port_width 24 [get_debug_ports u_ila_1/probe4]
connect_debug_port u_ila_1/probe4 [get_nets [list {dac_loop[1].dac_inist/dac_ad5760_inst/sig_dac_data_sr[0]} {dac_loop[1].dac_inist/dac_ad5760_inst/sig_dac_data_sr[1]} {dac_loop[1].dac_inist/dac_ad5760_inst/sig_dac_data_sr[2]} {dac_loop[1].dac_inist/dac_ad5760_inst/sig_dac_data_sr[3]} {dac_loop[1].dac_inist/dac_ad5760_inst/sig_dac_data_sr[4]} {dac_loop[1].dac_inist/dac_ad5760_inst/sig_dac_data_sr[5]} {dac_loop[1].dac_inist/dac_ad5760_inst/sig_dac_data_sr[6]} {dac_loop[1].dac_inist/dac_ad5760_inst/sig_dac_data_sr[7]} {dac_loop[1].dac_inist/dac_ad5760_inst/sig_dac_data_sr[8]} {dac_loop[1].dac_inist/dac_ad5760_inst/sig_dac_data_sr[9]} {dac_loop[1].dac_inist/dac_ad5760_inst/sig_dac_data_sr[10]} {dac_loop[1].dac_inist/dac_ad5760_inst/sig_dac_data_sr[11]} {dac_loop[1].dac_inist/dac_ad5760_inst/sig_dac_data_sr[12]} {dac_loop[1].dac_inist/dac_ad5760_inst/sig_dac_data_sr[13]} {dac_loop[1].dac_inist/dac_ad5760_inst/sig_dac_data_sr[14]} {dac_loop[1].dac_inist/dac_ad5760_inst/sig_dac_data_sr[15]} {dac_loop[1].dac_inist/dac_ad5760_inst/sig_dac_data_sr[16]} {dac_loop[1].dac_inist/dac_ad5760_inst/sig_dac_data_sr[17]} {dac_loop[1].dac_inist/dac_ad5760_inst/sig_dac_data_sr[18]} {dac_loop[1].dac_inist/dac_ad5760_inst/sig_dac_data_sr[19]} {dac_loop[1].dac_inist/dac_ad5760_inst/sig_dac_data_sr[20]} {dac_loop[1].dac_inist/dac_ad5760_inst/sig_dac_data_sr[21]} {dac_loop[1].dac_inist/dac_ad5760_inst/sig_dac_data_sr[22]} {dac_loop[1].dac_inist/dac_ad5760_inst/sig_dac_data_sr[23]}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe5]
set_property port_width 32 [get_debug_ports u_ila_1/probe5]
connect_debug_port u_ila_1/probe5 [get_nets [list {dac_loop[0].dac_inist/cnt[0]} {dac_loop[0].dac_inist/cnt[1]} {dac_loop[0].dac_inist/cnt[2]} {dac_loop[0].dac_inist/cnt[3]} {dac_loop[0].dac_inist/cnt[4]} {dac_loop[0].dac_inist/cnt[5]} {dac_loop[0].dac_inist/cnt[6]} {dac_loop[0].dac_inist/cnt[7]} {dac_loop[0].dac_inist/cnt[8]} {dac_loop[0].dac_inist/cnt[9]} {dac_loop[0].dac_inist/cnt[10]} {dac_loop[0].dac_inist/cnt[11]} {dac_loop[0].dac_inist/cnt[12]} {dac_loop[0].dac_inist/cnt[13]} {dac_loop[0].dac_inist/cnt[14]} {dac_loop[0].dac_inist/cnt[15]} {dac_loop[0].dac_inist/cnt[16]} {dac_loop[0].dac_inist/cnt[17]} {dac_loop[0].dac_inist/cnt[18]} {dac_loop[0].dac_inist/cnt[19]} {dac_loop[0].dac_inist/cnt[20]} {dac_loop[0].dac_inist/cnt[21]} {dac_loop[0].dac_inist/cnt[22]} {dac_loop[0].dac_inist/cnt[23]} {dac_loop[0].dac_inist/cnt[24]} {dac_loop[0].dac_inist/cnt[25]} {dac_loop[0].dac_inist/cnt[26]} {dac_loop[0].dac_inist/cnt[27]} {dac_loop[0].dac_inist/cnt[28]} {dac_loop[0].dac_inist/cnt[29]} {dac_loop[0].dac_inist/cnt[30]} {dac_loop[0].dac_inist/cnt[31]}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe6]
set_property port_width 24 [get_debug_ports u_ila_1/probe6]
connect_debug_port u_ila_1/probe6 [get_nets [list {dac_loop[0].dac_inist/dac_ad5760_inst/sig_dac_data_sr[0]} {dac_loop[0].dac_inist/dac_ad5760_inst/sig_dac_data_sr[1]} {dac_loop[0].dac_inist/dac_ad5760_inst/sig_dac_data_sr[2]} {dac_loop[0].dac_inist/dac_ad5760_inst/sig_dac_data_sr[3]} {dac_loop[0].dac_inist/dac_ad5760_inst/sig_dac_data_sr[4]} {dac_loop[0].dac_inist/dac_ad5760_inst/sig_dac_data_sr[5]} {dac_loop[0].dac_inist/dac_ad5760_inst/sig_dac_data_sr[6]} {dac_loop[0].dac_inist/dac_ad5760_inst/sig_dac_data_sr[7]} {dac_loop[0].dac_inist/dac_ad5760_inst/sig_dac_data_sr[8]} {dac_loop[0].dac_inist/dac_ad5760_inst/sig_dac_data_sr[9]} {dac_loop[0].dac_inist/dac_ad5760_inst/sig_dac_data_sr[10]} {dac_loop[0].dac_inist/dac_ad5760_inst/sig_dac_data_sr[11]} {dac_loop[0].dac_inist/dac_ad5760_inst/sig_dac_data_sr[12]} {dac_loop[0].dac_inist/dac_ad5760_inst/sig_dac_data_sr[13]} {dac_loop[0].dac_inist/dac_ad5760_inst/sig_dac_data_sr[14]} {dac_loop[0].dac_inist/dac_ad5760_inst/sig_dac_data_sr[15]} {dac_loop[0].dac_inist/dac_ad5760_inst/sig_dac_data_sr[16]} {dac_loop[0].dac_inist/dac_ad5760_inst/sig_dac_data_sr[17]} {dac_loop[0].dac_inist/dac_ad5760_inst/sig_dac_data_sr[18]} {dac_loop[0].dac_inist/dac_ad5760_inst/sig_dac_data_sr[19]} {dac_loop[0].dac_inist/dac_ad5760_inst/sig_dac_data_sr[20]} {dac_loop[0].dac_inist/dac_ad5760_inst/sig_dac_data_sr[21]} {dac_loop[0].dac_inist/dac_ad5760_inst/sig_dac_data_sr[22]} {dac_loop[0].dac_inist/dac_ad5760_inst/sig_dac_data_sr[23]}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe7]
set_property port_width 24 [get_debug_ports u_ila_1/probe7]
connect_debug_port u_ila_1/probe7 [get_nets [list {dac_loop[2].dac_inist/data[0]} {dac_loop[2].dac_inist/data[1]} {dac_loop[2].dac_inist/data[2]} {dac_loop[2].dac_inist/data[3]} {dac_loop[2].dac_inist/data[4]} {dac_loop[2].dac_inist/data[5]} {dac_loop[2].dac_inist/data[6]} {dac_loop[2].dac_inist/data[7]} {dac_loop[2].dac_inist/data[8]} {dac_loop[2].dac_inist/data[9]} {dac_loop[2].dac_inist/data[10]} {dac_loop[2].dac_inist/data[11]} {dac_loop[2].dac_inist/data[12]} {dac_loop[2].dac_inist/data[13]} {dac_loop[2].dac_inist/data[14]} {dac_loop[2].dac_inist/data[15]} {dac_loop[2].dac_inist/data[16]} {dac_loop[2].dac_inist/data[17]} {dac_loop[2].dac_inist/data[18]} {dac_loop[2].dac_inist/data[19]} {dac_loop[2].dac_inist/data[20]} {dac_loop[2].dac_inist/data[21]} {dac_loop[2].dac_inist/data[22]} {dac_loop[2].dac_inist/data[23]}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe8]
set_property port_width 32 [get_debug_ports u_ila_1/probe8]
connect_debug_port u_ila_1/probe8 [get_nets [list {dac_loop[1].dac_inist/cnt[0]} {dac_loop[1].dac_inist/cnt[1]} {dac_loop[1].dac_inist/cnt[2]} {dac_loop[1].dac_inist/cnt[3]} {dac_loop[1].dac_inist/cnt[4]} {dac_loop[1].dac_inist/cnt[5]} {dac_loop[1].dac_inist/cnt[6]} {dac_loop[1].dac_inist/cnt[7]} {dac_loop[1].dac_inist/cnt[8]} {dac_loop[1].dac_inist/cnt[9]} {dac_loop[1].dac_inist/cnt[10]} {dac_loop[1].dac_inist/cnt[11]} {dac_loop[1].dac_inist/cnt[12]} {dac_loop[1].dac_inist/cnt[13]} {dac_loop[1].dac_inist/cnt[14]} {dac_loop[1].dac_inist/cnt[15]} {dac_loop[1].dac_inist/cnt[16]} {dac_loop[1].dac_inist/cnt[17]} {dac_loop[1].dac_inist/cnt[18]} {dac_loop[1].dac_inist/cnt[19]} {dac_loop[1].dac_inist/cnt[20]} {dac_loop[1].dac_inist/cnt[21]} {dac_loop[1].dac_inist/cnt[22]} {dac_loop[1].dac_inist/cnt[23]} {dac_loop[1].dac_inist/cnt[24]} {dac_loop[1].dac_inist/cnt[25]} {dac_loop[1].dac_inist/cnt[26]} {dac_loop[1].dac_inist/cnt[27]} {dac_loop[1].dac_inist/cnt[28]} {dac_loop[1].dac_inist/cnt[29]} {dac_loop[1].dac_inist/cnt[30]} {dac_loop[1].dac_inist/cnt[31]}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe9]
set_property port_width 32 [get_debug_ports u_ila_1/probe9]
connect_debug_port u_ila_1/probe9 [get_nets [list {dac_loop[2].dac_inist/cnt[0]} {dac_loop[2].dac_inist/cnt[1]} {dac_loop[2].dac_inist/cnt[2]} {dac_loop[2].dac_inist/cnt[3]} {dac_loop[2].dac_inist/cnt[4]} {dac_loop[2].dac_inist/cnt[5]} {dac_loop[2].dac_inist/cnt[6]} {dac_loop[2].dac_inist/cnt[7]} {dac_loop[2].dac_inist/cnt[8]} {dac_loop[2].dac_inist/cnt[9]} {dac_loop[2].dac_inist/cnt[10]} {dac_loop[2].dac_inist/cnt[11]} {dac_loop[2].dac_inist/cnt[12]} {dac_loop[2].dac_inist/cnt[13]} {dac_loop[2].dac_inist/cnt[14]} {dac_loop[2].dac_inist/cnt[15]} {dac_loop[2].dac_inist/cnt[16]} {dac_loop[2].dac_inist/cnt[17]} {dac_loop[2].dac_inist/cnt[18]} {dac_loop[2].dac_inist/cnt[19]} {dac_loop[2].dac_inist/cnt[20]} {dac_loop[2].dac_inist/cnt[21]} {dac_loop[2].dac_inist/cnt[22]} {dac_loop[2].dac_inist/cnt[23]} {dac_loop[2].dac_inist/cnt[24]} {dac_loop[2].dac_inist/cnt[25]} {dac_loop[2].dac_inist/cnt[26]} {dac_loop[2].dac_inist/cnt[27]} {dac_loop[2].dac_inist/cnt[28]} {dac_loop[2].dac_inist/cnt[29]} {dac_loop[2].dac_inist/cnt[30]} {dac_loop[2].dac_inist/cnt[31]}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe10]
set_property port_width 3 [get_debug_ports u_ila_1/probe10]
connect_debug_port u_ila_1/probe10 [get_nets [list {dac_loop[2].dac_inist/dac_state[0]} {dac_loop[2].dac_inist/dac_state[1]} {dac_loop[2].dac_inist/dac_state[2]}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe11]
set_property port_width 3 [get_debug_ports u_ila_1/probe11]
connect_debug_port u_ila_1/probe11 [get_nets [list {dac_loop[2].dac_inist/dac_ad5760_inst/dac_state[0]} {dac_loop[2].dac_inist/dac_ad5760_inst/dac_state[1]} {dac_loop[2].dac_inist/dac_ad5760_inst/dac_state[2]}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe12]
set_property port_width 32 [get_debug_ports u_ila_1/probe12]
connect_debug_port u_ila_1/probe12 [get_nets [list {dac_loop[3].dac_inist/cnt[0]} {dac_loop[3].dac_inist/cnt[1]} {dac_loop[3].dac_inist/cnt[2]} {dac_loop[3].dac_inist/cnt[3]} {dac_loop[3].dac_inist/cnt[4]} {dac_loop[3].dac_inist/cnt[5]} {dac_loop[3].dac_inist/cnt[6]} {dac_loop[3].dac_inist/cnt[7]} {dac_loop[3].dac_inist/cnt[8]} {dac_loop[3].dac_inist/cnt[9]} {dac_loop[3].dac_inist/cnt[10]} {dac_loop[3].dac_inist/cnt[11]} {dac_loop[3].dac_inist/cnt[12]} {dac_loop[3].dac_inist/cnt[13]} {dac_loop[3].dac_inist/cnt[14]} {dac_loop[3].dac_inist/cnt[15]} {dac_loop[3].dac_inist/cnt[16]} {dac_loop[3].dac_inist/cnt[17]} {dac_loop[3].dac_inist/cnt[18]} {dac_loop[3].dac_inist/cnt[19]} {dac_loop[3].dac_inist/cnt[20]} {dac_loop[3].dac_inist/cnt[21]} {dac_loop[3].dac_inist/cnt[22]} {dac_loop[3].dac_inist/cnt[23]} {dac_loop[3].dac_inist/cnt[24]} {dac_loop[3].dac_inist/cnt[25]} {dac_loop[3].dac_inist/cnt[26]} {dac_loop[3].dac_inist/cnt[27]} {dac_loop[3].dac_inist/cnt[28]} {dac_loop[3].dac_inist/cnt[29]} {dac_loop[3].dac_inist/cnt[30]} {dac_loop[3].dac_inist/cnt[31]}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe13]
set_property port_width 5 [get_debug_ports u_ila_1/probe13]
connect_debug_port u_ila_1/probe13 [get_nets [list {dac_loop[1].dac_inist/dac_ad5760_inst/sig_bit_count[0]} {dac_loop[1].dac_inist/dac_ad5760_inst/sig_bit_count[1]} {dac_loop[1].dac_inist/dac_ad5760_inst/sig_bit_count[2]} {dac_loop[1].dac_inist/dac_ad5760_inst/sig_bit_count[3]} {dac_loop[1].dac_inist/dac_ad5760_inst/sig_bit_count[4]}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe14]
set_property port_width 3 [get_debug_ports u_ila_1/probe14]
connect_debug_port u_ila_1/probe14 [get_nets [list {dac_loop[1].dac_inist/dac_ad5760_inst/dac_state[0]} {dac_loop[1].dac_inist/dac_ad5760_inst/dac_state[1]} {dac_loop[1].dac_inist/dac_ad5760_inst/dac_state[2]}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe15]
set_property port_width 24 [get_debug_ports u_ila_1/probe15]
connect_debug_port u_ila_1/probe15 [get_nets [list {dac_loop[2].dac_inist/dac_ad5760_inst/sig_dac_data_sr[0]} {dac_loop[2].dac_inist/dac_ad5760_inst/sig_dac_data_sr[1]} {dac_loop[2].dac_inist/dac_ad5760_inst/sig_dac_data_sr[2]} {dac_loop[2].dac_inist/dac_ad5760_inst/sig_dac_data_sr[3]} {dac_loop[2].dac_inist/dac_ad5760_inst/sig_dac_data_sr[4]} {dac_loop[2].dac_inist/dac_ad5760_inst/sig_dac_data_sr[5]} {dac_loop[2].dac_inist/dac_ad5760_inst/sig_dac_data_sr[6]} {dac_loop[2].dac_inist/dac_ad5760_inst/sig_dac_data_sr[7]} {dac_loop[2].dac_inist/dac_ad5760_inst/sig_dac_data_sr[8]} {dac_loop[2].dac_inist/dac_ad5760_inst/sig_dac_data_sr[9]} {dac_loop[2].dac_inist/dac_ad5760_inst/sig_dac_data_sr[10]} {dac_loop[2].dac_inist/dac_ad5760_inst/sig_dac_data_sr[11]} {dac_loop[2].dac_inist/dac_ad5760_inst/sig_dac_data_sr[12]} {dac_loop[2].dac_inist/dac_ad5760_inst/sig_dac_data_sr[13]} {dac_loop[2].dac_inist/dac_ad5760_inst/sig_dac_data_sr[14]} {dac_loop[2].dac_inist/dac_ad5760_inst/sig_dac_data_sr[15]} {dac_loop[2].dac_inist/dac_ad5760_inst/sig_dac_data_sr[16]} {dac_loop[2].dac_inist/dac_ad5760_inst/sig_dac_data_sr[17]} {dac_loop[2].dac_inist/dac_ad5760_inst/sig_dac_data_sr[18]} {dac_loop[2].dac_inist/dac_ad5760_inst/sig_dac_data_sr[19]} {dac_loop[2].dac_inist/dac_ad5760_inst/sig_dac_data_sr[20]} {dac_loop[2].dac_inist/dac_ad5760_inst/sig_dac_data_sr[21]} {dac_loop[2].dac_inist/dac_ad5760_inst/sig_dac_data_sr[22]} {dac_loop[2].dac_inist/dac_ad5760_inst/sig_dac_data_sr[23]}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe16]
set_property port_width 5 [get_debug_ports u_ila_1/probe16]
connect_debug_port u_ila_1/probe16 [get_nets [list {dac_loop[2].dac_inist/dac_ad5760_inst/sig_bit_count[0]} {dac_loop[2].dac_inist/dac_ad5760_inst/sig_bit_count[1]} {dac_loop[2].dac_inist/dac_ad5760_inst/sig_bit_count[2]} {dac_loop[2].dac_inist/dac_ad5760_inst/sig_bit_count[3]} {dac_loop[2].dac_inist/dac_ad5760_inst/sig_bit_count[4]}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe17]
set_property port_width 16 [get_debug_ports u_ila_1/probe17]
connect_debug_port u_ila_1/probe17 [get_nets [list {decoder/dac_data[0][0]} {decoder/dac_data[0][1]} {decoder/dac_data[0][2]} {decoder/dac_data[0][3]} {decoder/dac_data[0][4]} {decoder/dac_data[0][5]} {decoder/dac_data[0][6]} {decoder/dac_data[0][7]} {decoder/dac_data[0][8]} {decoder/dac_data[0][9]} {decoder/dac_data[0][10]} {decoder/dac_data[0][11]} {decoder/dac_data[0][12]} {decoder/dac_data[0][13]} {decoder/dac_data[0][14]} {decoder/dac_data[0][15]}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe18]
set_property port_width 16 [get_debug_ports u_ila_1/probe18]
connect_debug_port u_ila_1/probe18 [get_nets [list {decoder/dac_data[3][0]} {decoder/dac_data[3][1]} {decoder/dac_data[3][2]} {decoder/dac_data[3][3]} {decoder/dac_data[3][4]} {decoder/dac_data[3][5]} {decoder/dac_data[3][6]} {decoder/dac_data[3][7]} {decoder/dac_data[3][8]} {decoder/dac_data[3][9]} {decoder/dac_data[3][10]} {decoder/dac_data[3][11]} {decoder/dac_data[3][12]} {decoder/dac_data[3][13]} {decoder/dac_data[3][14]} {decoder/dac_data[3][15]}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe19]
set_property port_width 16 [get_debug_ports u_ila_1/probe19]
connect_debug_port u_ila_1/probe19 [get_nets [list {decoder/dac_data[1][0]} {decoder/dac_data[1][1]} {decoder/dac_data[1][2]} {decoder/dac_data[1][3]} {decoder/dac_data[1][4]} {decoder/dac_data[1][5]} {decoder/dac_data[1][6]} {decoder/dac_data[1][7]} {decoder/dac_data[1][8]} {decoder/dac_data[1][9]} {decoder/dac_data[1][10]} {decoder/dac_data[1][11]} {decoder/dac_data[1][12]} {decoder/dac_data[1][13]} {decoder/dac_data[1][14]} {decoder/dac_data[1][15]}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe20]
set_property port_width 16 [get_debug_ports u_ila_1/probe20]
connect_debug_port u_ila_1/probe20 [get_nets [list {decoder/dac_data[2][0]} {decoder/dac_data[2][1]} {decoder/dac_data[2][2]} {decoder/dac_data[2][3]} {decoder/dac_data[2][4]} {decoder/dac_data[2][5]} {decoder/dac_data[2][6]} {decoder/dac_data[2][7]} {decoder/dac_data[2][8]} {decoder/dac_data[2][9]} {decoder/dac_data[2][10]} {decoder/dac_data[2][11]} {decoder/dac_data[2][12]} {decoder/dac_data[2][13]} {decoder/dac_data[2][14]} {decoder/dac_data[2][15]}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe21]
set_property port_width 16 [get_debug_ports u_ila_1/probe21]
connect_debug_port u_ila_1/probe21 [get_nets [list {decoder/dac_data_sync[0][0]} {decoder/dac_data_sync[0][1]} {decoder/dac_data_sync[0][2]} {decoder/dac_data_sync[0][3]} {decoder/dac_data_sync[0][4]} {decoder/dac_data_sync[0][5]} {decoder/dac_data_sync[0][6]} {decoder/dac_data_sync[0][7]} {decoder/dac_data_sync[0][8]} {decoder/dac_data_sync[0][9]} {decoder/dac_data_sync[0][10]} {decoder/dac_data_sync[0][11]} {decoder/dac_data_sync[0][12]} {decoder/dac_data_sync[0][13]} {decoder/dac_data_sync[0][14]} {decoder/dac_data_sync[0][15]}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe22]
set_property port_width 16 [get_debug_ports u_ila_1/probe22]
connect_debug_port u_ila_1/probe22 [get_nets [list {decoder/dac_data_sync[1][0]} {decoder/dac_data_sync[1][1]} {decoder/dac_data_sync[1][2]} {decoder/dac_data_sync[1][3]} {decoder/dac_data_sync[1][4]} {decoder/dac_data_sync[1][5]} {decoder/dac_data_sync[1][6]} {decoder/dac_data_sync[1][7]} {decoder/dac_data_sync[1][8]} {decoder/dac_data_sync[1][9]} {decoder/dac_data_sync[1][10]} {decoder/dac_data_sync[1][11]} {decoder/dac_data_sync[1][12]} {decoder/dac_data_sync[1][13]} {decoder/dac_data_sync[1][14]} {decoder/dac_data_sync[1][15]}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe23]
set_property port_width 16 [get_debug_ports u_ila_1/probe23]
connect_debug_port u_ila_1/probe23 [get_nets [list {decoder/dac_data_sync[2][0]} {decoder/dac_data_sync[2][1]} {decoder/dac_data_sync[2][2]} {decoder/dac_data_sync[2][3]} {decoder/dac_data_sync[2][4]} {decoder/dac_data_sync[2][5]} {decoder/dac_data_sync[2][6]} {decoder/dac_data_sync[2][7]} {decoder/dac_data_sync[2][8]} {decoder/dac_data_sync[2][9]} {decoder/dac_data_sync[2][10]} {decoder/dac_data_sync[2][11]} {decoder/dac_data_sync[2][12]} {decoder/dac_data_sync[2][13]} {decoder/dac_data_sync[2][14]} {decoder/dac_data_sync[2][15]}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe24]
set_property port_width 16 [get_debug_ports u_ila_1/probe24]
connect_debug_port u_ila_1/probe24 [get_nets [list {decoder/dac_data_sync[3][0]} {decoder/dac_data_sync[3][1]} {decoder/dac_data_sync[3][2]} {decoder/dac_data_sync[3][3]} {decoder/dac_data_sync[3][4]} {decoder/dac_data_sync[3][5]} {decoder/dac_data_sync[3][6]} {decoder/dac_data_sync[3][7]} {decoder/dac_data_sync[3][8]} {decoder/dac_data_sync[3][9]} {decoder/dac_data_sync[3][10]} {decoder/dac_data_sync[3][11]} {decoder/dac_data_sync[3][12]} {decoder/dac_data_sync[3][13]} {decoder/dac_data_sync[3][14]} {decoder/dac_data_sync[3][15]}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe25]
set_property port_width 24 [get_debug_ports u_ila_1/probe25]
connect_debug_port u_ila_1/probe25 [get_nets [list {dac_loop[0].dac_inist/data[0]} {dac_loop[0].dac_inist/data[1]} {dac_loop[0].dac_inist/data[2]} {dac_loop[0].dac_inist/data[3]} {dac_loop[0].dac_inist/data[4]} {dac_loop[0].dac_inist/data[5]} {dac_loop[0].dac_inist/data[6]} {dac_loop[0].dac_inist/data[7]} {dac_loop[0].dac_inist/data[8]} {dac_loop[0].dac_inist/data[9]} {dac_loop[0].dac_inist/data[10]} {dac_loop[0].dac_inist/data[11]} {dac_loop[0].dac_inist/data[12]} {dac_loop[0].dac_inist/data[13]} {dac_loop[0].dac_inist/data[14]} {dac_loop[0].dac_inist/data[15]} {dac_loop[0].dac_inist/data[16]} {dac_loop[0].dac_inist/data[17]} {dac_loop[0].dac_inist/data[18]} {dac_loop[0].dac_inist/data[19]} {dac_loop[0].dac_inist/data[20]} {dac_loop[0].dac_inist/data[21]} {dac_loop[0].dac_inist/data[22]} {dac_loop[0].dac_inist/data[23]}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe26]
set_property port_width 3 [get_debug_ports u_ila_1/probe26]
connect_debug_port u_ila_1/probe26 [get_nets [list {dac_loop[1].dac_inist/dac_state[0]} {dac_loop[1].dac_inist/dac_state[1]} {dac_loop[1].dac_inist/dac_state[2]}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe27]
set_property port_width 3 [get_debug_ports u_ila_1/probe27]
connect_debug_port u_ila_1/probe27 [get_nets [list {dac_loop[3].dac_inist/dac_ad5760_inst/dac_state[0]} {dac_loop[3].dac_inist/dac_ad5760_inst/dac_state[1]} {dac_loop[3].dac_inist/dac_ad5760_inst/dac_state[2]}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe28]
set_property port_width 5 [get_debug_ports u_ila_1/probe28]
connect_debug_port u_ila_1/probe28 [get_nets [list {dac_loop[3].dac_inist/dac_ad5760_inst/sig_bit_count[0]} {dac_loop[3].dac_inist/dac_ad5760_inst/sig_bit_count[1]} {dac_loop[3].dac_inist/dac_ad5760_inst/sig_bit_count[2]} {dac_loop[3].dac_inist/dac_ad5760_inst/sig_bit_count[3]} {dac_loop[3].dac_inist/dac_ad5760_inst/sig_bit_count[4]}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe29]
set_property port_width 24 [get_debug_ports u_ila_1/probe29]
connect_debug_port u_ila_1/probe29 [get_nets [list {dac_loop[3].dac_inist/dac_ad5760_inst/sig_dac_data_sr[0]} {dac_loop[3].dac_inist/dac_ad5760_inst/sig_dac_data_sr[1]} {dac_loop[3].dac_inist/dac_ad5760_inst/sig_dac_data_sr[2]} {dac_loop[3].dac_inist/dac_ad5760_inst/sig_dac_data_sr[3]} {dac_loop[3].dac_inist/dac_ad5760_inst/sig_dac_data_sr[4]} {dac_loop[3].dac_inist/dac_ad5760_inst/sig_dac_data_sr[5]} {dac_loop[3].dac_inist/dac_ad5760_inst/sig_dac_data_sr[6]} {dac_loop[3].dac_inist/dac_ad5760_inst/sig_dac_data_sr[7]} {dac_loop[3].dac_inist/dac_ad5760_inst/sig_dac_data_sr[8]} {dac_loop[3].dac_inist/dac_ad5760_inst/sig_dac_data_sr[9]} {dac_loop[3].dac_inist/dac_ad5760_inst/sig_dac_data_sr[10]} {dac_loop[3].dac_inist/dac_ad5760_inst/sig_dac_data_sr[11]} {dac_loop[3].dac_inist/dac_ad5760_inst/sig_dac_data_sr[12]} {dac_loop[3].dac_inist/dac_ad5760_inst/sig_dac_data_sr[13]} {dac_loop[3].dac_inist/dac_ad5760_inst/sig_dac_data_sr[14]} {dac_loop[3].dac_inist/dac_ad5760_inst/sig_dac_data_sr[15]} {dac_loop[3].dac_inist/dac_ad5760_inst/sig_dac_data_sr[16]} {dac_loop[3].dac_inist/dac_ad5760_inst/sig_dac_data_sr[17]} {dac_loop[3].dac_inist/dac_ad5760_inst/sig_dac_data_sr[18]} {dac_loop[3].dac_inist/dac_ad5760_inst/sig_dac_data_sr[19]} {dac_loop[3].dac_inist/dac_ad5760_inst/sig_dac_data_sr[20]} {dac_loop[3].dac_inist/dac_ad5760_inst/sig_dac_data_sr[21]} {dac_loop[3].dac_inist/dac_ad5760_inst/sig_dac_data_sr[22]} {dac_loop[3].dac_inist/dac_ad5760_inst/sig_dac_data_sr[23]}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe30]
set_property port_width 24 [get_debug_ports u_ila_1/probe30]
connect_debug_port u_ila_1/probe30 [get_nets [list {dac_loop[3].dac_inist/data[0]} {dac_loop[3].dac_inist/data[1]} {dac_loop[3].dac_inist/data[2]} {dac_loop[3].dac_inist/data[3]} {dac_loop[3].dac_inist/data[4]} {dac_loop[3].dac_inist/data[5]} {dac_loop[3].dac_inist/data[6]} {dac_loop[3].dac_inist/data[7]} {dac_loop[3].dac_inist/data[8]} {dac_loop[3].dac_inist/data[9]} {dac_loop[3].dac_inist/data[10]} {dac_loop[3].dac_inist/data[11]} {dac_loop[3].dac_inist/data[12]} {dac_loop[3].dac_inist/data[13]} {dac_loop[3].dac_inist/data[14]} {dac_loop[3].dac_inist/data[15]} {dac_loop[3].dac_inist/data[16]} {dac_loop[3].dac_inist/data[17]} {dac_loop[3].dac_inist/data[18]} {dac_loop[3].dac_inist/data[19]} {dac_loop[3].dac_inist/data[20]} {dac_loop[3].dac_inist/data[21]} {dac_loop[3].dac_inist/data[22]} {dac_loop[3].dac_inist/data[23]}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe31]
set_property port_width 3 [get_debug_ports u_ila_1/probe31]
connect_debug_port u_ila_1/probe31 [get_nets [list {dac_loop[3].dac_inist/dac_state[0]} {dac_loop[3].dac_inist/dac_state[1]} {dac_loop[3].dac_inist/dac_state[2]}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe32]
set_property port_width 1 [get_debug_ports u_ila_1/probe32]
connect_debug_port u_ila_1/probe32 [get_nets [list {dac_loop[0].dac_inist/busy}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe33]
set_property port_width 1 [get_debug_ports u_ila_1/probe33]
connect_debug_port u_ila_1/probe33 [get_nets [list {dac_loop[3].dac_inist/dac_ad5760_inst/sig_dac_sclk}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe34]
set_property port_width 1 [get_debug_ports u_ila_1/probe34]
connect_debug_port u_ila_1/probe34 [get_nets [list {dac_loop[3].dac_inist/dac_ad5760_inst/sig_dac_syncn}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe35]
set_property port_width 1 [get_debug_ports u_ila_1/probe35]
connect_debug_port u_ila_1/probe35 [get_nets [list {dac_loop[3].dac_inist/dac_ad5760_inst/sig_dac_mosi}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe36]
set_property port_width 1 [get_debug_ports u_ila_1/probe36]
connect_debug_port u_ila_1/probe36 [get_nets [list {dac_loop[3].dac_inist/trig}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe37]
set_property port_width 1 [get_debug_ports u_ila_1/probe37]
connect_debug_port u_ila_1/probe37 [get_nets [list {dac_loop[3].dac_inist/dac_ad5760_inst/sig_has_trig}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe38]
set_property port_width 1 [get_debug_ports u_ila_1/probe38]
connect_debug_port u_ila_1/probe38 [get_nets [list {dac_loop[0].dac_inist/dac_ad5760_inst/sig_dac_syncn}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe39]
set_property port_width 1 [get_debug_ports u_ila_1/probe39]
connect_debug_port u_ila_1/probe39 [get_nets [list {dac_loop[0].dac_inist/dac_ad5760_inst/sig_dac_sclk}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe40]
set_property port_width 1 [get_debug_ports u_ila_1/probe40]
connect_debug_port u_ila_1/probe40 [get_nets [list {dac_loop[0].dac_inist/dac_ad5760_inst/sig_has_trig}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe41]
set_property port_width 1 [get_debug_ports u_ila_1/probe41]
connect_debug_port u_ila_1/probe41 [get_nets [list {dac_loop[0].dac_inist/dac_ad5760_inst/sig_dac_mosi}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe42]
set_property port_width 1 [get_debug_ports u_ila_1/probe42]
connect_debug_port u_ila_1/probe42 [get_nets [list {dac_loop[2].dac_inist/trig}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe43]
set_property port_width 1 [get_debug_ports u_ila_1/probe43]
connect_debug_port u_ila_1/probe43 [get_nets [list {dac_loop[0].dac_inist/trig}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe44]
set_property port_width 1 [get_debug_ports u_ila_1/probe44]
connect_debug_port u_ila_1/probe44 [get_nets [list {dac_loop[1].dac_inist/busy}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe45]
set_property port_width 1 [get_debug_ports u_ila_1/probe45]
connect_debug_port u_ila_1/probe45 [get_nets [list {dac_loop[2].dac_inist/dac_ad5760_inst/sig_dac_mosi}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe46]
set_property port_width 1 [get_debug_ports u_ila_1/probe46]
connect_debug_port u_ila_1/probe46 [get_nets [list {dac_loop[2].dac_inist/dac_ad5760_inst/sig_dac_syncn}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe47]
set_property port_width 1 [get_debug_ports u_ila_1/probe47]
connect_debug_port u_ila_1/probe47 [get_nets [list {dac_loop[2].dac_inist/dac_ad5760_inst/sig_dac_sclk}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe48]
set_property port_width 1 [get_debug_ports u_ila_1/probe48]
connect_debug_port u_ila_1/probe48 [get_nets [list {dac_loop[2].dac_inist/dac_ad5760_inst/sig_has_trig}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe49]
set_property port_width 1 [get_debug_ports u_ila_1/probe49]
connect_debug_port u_ila_1/probe49 [get_nets [list {dac_loop[3].dac_inist/busy}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe50]
set_property port_width 1 [get_debug_ports u_ila_1/probe50]
connect_debug_port u_ila_1/probe50 [get_nets [list {dac_loop[1].dac_inist/trig}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe51]
set_property port_width 1 [get_debug_ports u_ila_1/probe51]
connect_debug_port u_ila_1/probe51 [get_nets [list {dac_loop[2].dac_inist/busy}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe52]
set_property port_width 1 [get_debug_ports u_ila_1/probe52]
connect_debug_port u_ila_1/probe52 [get_nets [list {dac_loop[1].dac_inist/dac_ad5760_inst/sig_has_trig}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe53]
set_property port_width 1 [get_debug_ports u_ila_1/probe53]
connect_debug_port u_ila_1/probe53 [get_nets [list {dac_loop[1].dac_inist/dac_ad5760_inst/sig_dac_sclk}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe54]
set_property port_width 1 [get_debug_ports u_ila_1/probe54]
connect_debug_port u_ila_1/probe54 [get_nets [list {dac_loop[1].dac_inist/dac_ad5760_inst/sig_dac_syncn}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe55]
set_property port_width 1 [get_debug_ports u_ila_1/probe55]
connect_debug_port u_ila_1/probe55 [get_nets [list {dac_loop[1].dac_inist/dac_ad5760_inst/sig_dac_mosi}]]
set_property C_CLK_INPUT_FREQ_HZ 300000000 [get_debug_cores dbg_hub]
set_property C_ENABLE_CLK_DIVIDER false [get_debug_cores dbg_hub]
set_property C_USER_SCAN_CHAIN 1 [get_debug_cores dbg_hub]
connect_debug_port dbg_hub/clk [get_nets clk25]
