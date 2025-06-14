create_debug_core u_ila_0 ila
set_property ALL_PROBE_SAME_MU true [get_debug_cores u_ila_0]
set_property ALL_PROBE_SAME_MU_CNT 1 [get_debug_cores u_ila_0]
set_property C_ADV_TRIGGER false [get_debug_cores u_ila_0]
set_property C_DATA_DEPTH 4096 [get_debug_cores u_ila_0]
set_property C_EN_STRG_QUAL false [get_debug_cores u_ila_0]
set_property C_INPUT_PIPE_STAGES 0 [get_debug_cores u_ila_0]
set_property C_TRIGIN_EN false [get_debug_cores u_ila_0]
set_property C_TRIGOUT_EN false [get_debug_cores u_ila_0]
set_property port_width 1 [get_debug_ports u_ila_0/clk]
connect_debug_port u_ila_0/clk [get_nets [list clk125]]
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe0]
set_property port_width 32 [get_debug_ports u_ila_0/probe0]
connect_debug_port u_ila_0/probe0 [get_nets [list {decoder/fc[0]} {decoder/fc[1]} {decoder/fc[2]} {decoder/fc[3]} {decoder/fc[4]} {decoder/fc[5]} {decoder/fc[6]} {decoder/fc[7]} {decoder/fc[8]} {decoder/fc[9]} {decoder/fc[10]} {decoder/fc[11]} {decoder/fc[12]} {decoder/fc[13]} {decoder/fc[14]} {decoder/fc[15]} {decoder/fc[16]} {decoder/fc[17]} {decoder/fc[18]} {decoder/fc[19]} {decoder/fc[20]} {decoder/fc[21]} {decoder/fc[22]} {decoder/fc[23]} {decoder/fc[24]} {decoder/fc[25]} {decoder/fc[26]} {decoder/fc[27]} {decoder/fc[28]} {decoder/fc[29]} {decoder/fc[30]} {decoder/fc[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe1]
set_property port_width 16 [get_debug_ports u_ila_0/probe1]
connect_debug_port u_ila_0/probe1 [get_nets [list {decoder/dac_data_buffer[3]_11[0]} {decoder/dac_data_buffer[3]_11[1]} {decoder/dac_data_buffer[3]_11[2]} {decoder/dac_data_buffer[3]_11[3]} {decoder/dac_data_buffer[3]_11[4]} {decoder/dac_data_buffer[3]_11[5]} {decoder/dac_data_buffer[3]_11[6]} {decoder/dac_data_buffer[3]_11[7]} {decoder/dac_data_buffer[3]_11[8]} {decoder/dac_data_buffer[3]_11[9]} {decoder/dac_data_buffer[3]_11[10]} {decoder/dac_data_buffer[3]_11[11]} {decoder/dac_data_buffer[3]_11[12]} {decoder/dac_data_buffer[3]_11[13]} {decoder/dac_data_buffer[3]_11[14]} {decoder/dac_data_buffer[3]_11[15]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe2]
set_property port_width 16 [get_debug_ports u_ila_0/probe2]
connect_debug_port u_ila_0/probe2 [get_nets [list {decoder/dac_data_buffer[2]_10[0]} {decoder/dac_data_buffer[2]_10[1]} {decoder/dac_data_buffer[2]_10[2]} {decoder/dac_data_buffer[2]_10[3]} {decoder/dac_data_buffer[2]_10[4]} {decoder/dac_data_buffer[2]_10[5]} {decoder/dac_data_buffer[2]_10[6]} {decoder/dac_data_buffer[2]_10[7]} {decoder/dac_data_buffer[2]_10[8]} {decoder/dac_data_buffer[2]_10[9]} {decoder/dac_data_buffer[2]_10[10]} {decoder/dac_data_buffer[2]_10[11]} {decoder/dac_data_buffer[2]_10[12]} {decoder/dac_data_buffer[2]_10[13]} {decoder/dac_data_buffer[2]_10[14]} {decoder/dac_data_buffer[2]_10[15]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe3]
set_property port_width 16 [get_debug_ports u_ila_0/probe3]
connect_debug_port u_ila_0/probe3 [get_nets [list {decoder/dac_data_buffer[1]_9[0]} {decoder/dac_data_buffer[1]_9[1]} {decoder/dac_data_buffer[1]_9[2]} {decoder/dac_data_buffer[1]_9[3]} {decoder/dac_data_buffer[1]_9[4]} {decoder/dac_data_buffer[1]_9[5]} {decoder/dac_data_buffer[1]_9[6]} {decoder/dac_data_buffer[1]_9[7]} {decoder/dac_data_buffer[1]_9[8]} {decoder/dac_data_buffer[1]_9[9]} {decoder/dac_data_buffer[1]_9[10]} {decoder/dac_data_buffer[1]_9[11]} {decoder/dac_data_buffer[1]_9[12]} {decoder/dac_data_buffer[1]_9[13]} {decoder/dac_data_buffer[1]_9[14]} {decoder/dac_data_buffer[1]_9[15]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe4]
set_property port_width 16 [get_debug_ports u_ila_0/probe4]
connect_debug_port u_ila_0/probe4 [get_nets [list {decoder/dac_data_buffer[0]_8[0]} {decoder/dac_data_buffer[0]_8[1]} {decoder/dac_data_buffer[0]_8[2]} {decoder/dac_data_buffer[0]_8[3]} {decoder/dac_data_buffer[0]_8[4]} {decoder/dac_data_buffer[0]_8[5]} {decoder/dac_data_buffer[0]_8[6]} {decoder/dac_data_buffer[0]_8[7]} {decoder/dac_data_buffer[0]_8[8]} {decoder/dac_data_buffer[0]_8[9]} {decoder/dac_data_buffer[0]_8[10]} {decoder/dac_data_buffer[0]_8[11]} {decoder/dac_data_buffer[0]_8[12]} {decoder/dac_data_buffer[0]_8[13]} {decoder/dac_data_buffer[0]_8[14]} {decoder/dac_data_buffer[0]_8[15]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe5]
set_property port_width 32 [get_debug_ports u_ila_0/probe5]
connect_debug_port u_ila_0/probe5 [get_nets [list {decoder/addr[0]} {decoder/addr[1]} {decoder/addr[2]} {decoder/addr[3]} {decoder/addr[4]} {decoder/addr[5]} {decoder/addr[6]} {decoder/addr[7]} {decoder/addr[8]} {decoder/addr[9]} {decoder/addr[10]} {decoder/addr[11]} {decoder/addr[12]} {decoder/addr[13]} {decoder/addr[14]} {decoder/addr[15]} {decoder/addr[16]} {decoder/addr[17]} {decoder/addr[18]} {decoder/addr[19]} {decoder/addr[20]} {decoder/addr[21]} {decoder/addr[22]} {decoder/addr[23]} {decoder/addr[24]} {decoder/addr[25]} {decoder/addr[26]} {decoder/addr[27]} {decoder/addr[28]} {decoder/addr[29]} {decoder/addr[30]} {decoder/addr[31]}]]
create_debug_port u_ila_0 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_0/probe6]
set_property port_width 1 [get_debug_ports u_ila_0/probe6]
connect_debug_port u_ila_0/probe6 [get_nets [list decoder/pos]]
create_debug_core u_ila_1 ila
set_property ALL_PROBE_SAME_MU true [get_debug_cores u_ila_1]
set_property ALL_PROBE_SAME_MU_CNT 1 [get_debug_cores u_ila_1]
set_property C_ADV_TRIGGER false [get_debug_cores u_ila_1]
set_property C_DATA_DEPTH 4096 [get_debug_cores u_ila_1]
set_property C_EN_STRG_QUAL false [get_debug_cores u_ila_1]
set_property C_INPUT_PIPE_STAGES 0 [get_debug_cores u_ila_1]
set_property C_TRIGIN_EN false [get_debug_cores u_ila_1]
set_property C_TRIGOUT_EN false [get_debug_cores u_ila_1]
set_property port_width 1 [get_debug_ports u_ila_1/clk]
connect_debug_port u_ila_1/clk [get_nets [list clk25]]
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe0]
set_property port_width 16 [get_debug_ports u_ila_1/probe0]
connect_debug_port u_ila_1/probe0 [get_nets [list {decoder/dac_data_sync[3]_6[0]} {decoder/dac_data_sync[3]_6[1]} {decoder/dac_data_sync[3]_6[2]} {decoder/dac_data_sync[3]_6[3]} {decoder/dac_data_sync[3]_6[4]} {decoder/dac_data_sync[3]_6[5]} {decoder/dac_data_sync[3]_6[6]} {decoder/dac_data_sync[3]_6[7]} {decoder/dac_data_sync[3]_6[8]} {decoder/dac_data_sync[3]_6[9]} {decoder/dac_data_sync[3]_6[10]} {decoder/dac_data_sync[3]_6[11]} {decoder/dac_data_sync[3]_6[12]} {decoder/dac_data_sync[3]_6[13]} {decoder/dac_data_sync[3]_6[14]} {decoder/dac_data_sync[3]_6[15]}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe1]
set_property port_width 16 [get_debug_ports u_ila_1/probe1]
connect_debug_port u_ila_1/probe1 [get_nets [list {decoder/dac_data_sync[2]_4[0]} {decoder/dac_data_sync[2]_4[1]} {decoder/dac_data_sync[2]_4[2]} {decoder/dac_data_sync[2]_4[3]} {decoder/dac_data_sync[2]_4[4]} {decoder/dac_data_sync[2]_4[5]} {decoder/dac_data_sync[2]_4[6]} {decoder/dac_data_sync[2]_4[7]} {decoder/dac_data_sync[2]_4[8]} {decoder/dac_data_sync[2]_4[9]} {decoder/dac_data_sync[2]_4[10]} {decoder/dac_data_sync[2]_4[11]} {decoder/dac_data_sync[2]_4[12]} {decoder/dac_data_sync[2]_4[13]} {decoder/dac_data_sync[2]_4[14]} {decoder/dac_data_sync[2]_4[15]}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe2]
set_property port_width 16 [get_debug_ports u_ila_1/probe2]
connect_debug_port u_ila_1/probe2 [get_nets [list {decoder/dac_data_sync[1]_2[0]} {decoder/dac_data_sync[1]_2[1]} {decoder/dac_data_sync[1]_2[2]} {decoder/dac_data_sync[1]_2[3]} {decoder/dac_data_sync[1]_2[4]} {decoder/dac_data_sync[1]_2[5]} {decoder/dac_data_sync[1]_2[6]} {decoder/dac_data_sync[1]_2[7]} {decoder/dac_data_sync[1]_2[8]} {decoder/dac_data_sync[1]_2[9]} {decoder/dac_data_sync[1]_2[10]} {decoder/dac_data_sync[1]_2[11]} {decoder/dac_data_sync[1]_2[12]} {decoder/dac_data_sync[1]_2[13]} {decoder/dac_data_sync[1]_2[14]} {decoder/dac_data_sync[1]_2[15]}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe3]
set_property port_width 16 [get_debug_ports u_ila_1/probe3]
connect_debug_port u_ila_1/probe3 [get_nets [list {decoder/dac_data_sync[0]_0[0]} {decoder/dac_data_sync[0]_0[1]} {decoder/dac_data_sync[0]_0[2]} {decoder/dac_data_sync[0]_0[3]} {decoder/dac_data_sync[0]_0[4]} {decoder/dac_data_sync[0]_0[5]} {decoder/dac_data_sync[0]_0[6]} {decoder/dac_data_sync[0]_0[7]} {decoder/dac_data_sync[0]_0[8]} {decoder/dac_data_sync[0]_0[9]} {decoder/dac_data_sync[0]_0[10]} {decoder/dac_data_sync[0]_0[11]} {decoder/dac_data_sync[0]_0[12]} {decoder/dac_data_sync[0]_0[13]} {decoder/dac_data_sync[0]_0[14]} {decoder/dac_data_sync[0]_0[15]}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe4]
set_property port_width 16 [get_debug_ports u_ila_1/probe4]
connect_debug_port u_ila_1/probe4 [get_nets [list {decoder/dac_data[3]_7[0]} {decoder/dac_data[3]_7[1]} {decoder/dac_data[3]_7[2]} {decoder/dac_data[3]_7[3]} {decoder/dac_data[3]_7[4]} {decoder/dac_data[3]_7[5]} {decoder/dac_data[3]_7[6]} {decoder/dac_data[3]_7[7]} {decoder/dac_data[3]_7[8]} {decoder/dac_data[3]_7[9]} {decoder/dac_data[3]_7[10]} {decoder/dac_data[3]_7[11]} {decoder/dac_data[3]_7[12]} {decoder/dac_data[3]_7[13]} {decoder/dac_data[3]_7[14]} {decoder/dac_data[3]_7[15]}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe5]
set_property port_width 16 [get_debug_ports u_ila_1/probe5]
connect_debug_port u_ila_1/probe5 [get_nets [list {decoder/dac_data[2]_5[0]} {decoder/dac_data[2]_5[1]} {decoder/dac_data[2]_5[2]} {decoder/dac_data[2]_5[3]} {decoder/dac_data[2]_5[4]} {decoder/dac_data[2]_5[5]} {decoder/dac_data[2]_5[6]} {decoder/dac_data[2]_5[7]} {decoder/dac_data[2]_5[8]} {decoder/dac_data[2]_5[9]} {decoder/dac_data[2]_5[10]} {decoder/dac_data[2]_5[11]} {decoder/dac_data[2]_5[12]} {decoder/dac_data[2]_5[13]} {decoder/dac_data[2]_5[14]} {decoder/dac_data[2]_5[15]}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe6]
set_property port_width 16 [get_debug_ports u_ila_1/probe6]
connect_debug_port u_ila_1/probe6 [get_nets [list {decoder/dac_data[0]_1[0]} {decoder/dac_data[0]_1[1]} {decoder/dac_data[0]_1[2]} {decoder/dac_data[0]_1[3]} {decoder/dac_data[0]_1[4]} {decoder/dac_data[0]_1[5]} {decoder/dac_data[0]_1[6]} {decoder/dac_data[0]_1[7]} {decoder/dac_data[0]_1[8]} {decoder/dac_data[0]_1[9]} {decoder/dac_data[0]_1[10]} {decoder/dac_data[0]_1[11]} {decoder/dac_data[0]_1[12]} {decoder/dac_data[0]_1[13]} {decoder/dac_data[0]_1[14]} {decoder/dac_data[0]_1[15]}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe7]
set_property port_width 16 [get_debug_ports u_ila_1/probe7]
connect_debug_port u_ila_1/probe7 [get_nets [list {decoder/dac_data[1]_3[0]} {decoder/dac_data[1]_3[1]} {decoder/dac_data[1]_3[2]} {decoder/dac_data[1]_3[3]} {decoder/dac_data[1]_3[4]} {decoder/dac_data[1]_3[5]} {decoder/dac_data[1]_3[6]} {decoder/dac_data[1]_3[7]} {decoder/dac_data[1]_3[8]} {decoder/dac_data[1]_3[9]} {decoder/dac_data[1]_3[10]} {decoder/dac_data[1]_3[11]} {decoder/dac_data[1]_3[12]} {decoder/dac_data[1]_3[13]} {decoder/dac_data[1]_3[14]} {decoder/dac_data[1]_3[15]}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe8]
set_property port_width 3 [get_debug_ports u_ila_1/probe8]
connect_debug_port u_ila_1/probe8 [get_nets [list {dac_loop[0].dac_inist/dac_state[0]} {dac_loop[0].dac_inist/dac_state[1]} {dac_loop[0].dac_inist/dac_state[2]}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe9]
set_property port_width 5 [get_debug_ports u_ila_1/probe9]
connect_debug_port u_ila_1/probe9 [get_nets [list {dac_loop[0].dac_inist/sig_bit_count[0]} {dac_loop[0].dac_inist/sig_bit_count[1]} {dac_loop[0].dac_inist/sig_bit_count[2]} {dac_loop[0].dac_inist/sig_bit_count[3]} {dac_loop[0].dac_inist/sig_bit_count[4]}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe10]
set_property port_width 16 [get_debug_ports u_ila_1/probe10]
connect_debug_port u_ila_1/probe10 [get_nets [list {dac_loop[0].dac_inist/sig_dac_data_sr[0]} {dac_loop[0].dac_inist/sig_dac_data_sr[1]} {dac_loop[0].dac_inist/sig_dac_data_sr[2]} {dac_loop[0].dac_inist/sig_dac_data_sr[3]} {dac_loop[0].dac_inist/sig_dac_data_sr[4]} {dac_loop[0].dac_inist/sig_dac_data_sr[5]} {dac_loop[0].dac_inist/sig_dac_data_sr[6]} {dac_loop[0].dac_inist/sig_dac_data_sr[7]} {dac_loop[0].dac_inist/sig_dac_data_sr[8]} {dac_loop[0].dac_inist/sig_dac_data_sr[9]} {dac_loop[0].dac_inist/sig_dac_data_sr[10]} {dac_loop[0].dac_inist/sig_dac_data_sr[11]} {dac_loop[0].dac_inist/sig_dac_data_sr[12]} {dac_loop[0].dac_inist/sig_dac_data_sr[13]} {dac_loop[0].dac_inist/sig_dac_data_sr[14]} {dac_loop[0].dac_inist/sig_dac_data_sr[15]}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe11]
set_property port_width 3 [get_debug_ports u_ila_1/probe11]
connect_debug_port u_ila_1/probe11 [get_nets [list {dac_loop[1].dac_inist/dac_state[0]} {dac_loop[1].dac_inist/dac_state[1]} {dac_loop[1].dac_inist/dac_state[2]}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe12]
set_property port_width 5 [get_debug_ports u_ila_1/probe12]
connect_debug_port u_ila_1/probe12 [get_nets [list {dac_loop[1].dac_inist/sig_bit_count[0]} {dac_loop[1].dac_inist/sig_bit_count[1]} {dac_loop[1].dac_inist/sig_bit_count[2]} {dac_loop[1].dac_inist/sig_bit_count[3]} {dac_loop[1].dac_inist/sig_bit_count[4]}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe13]
set_property port_width 16 [get_debug_ports u_ila_1/probe13]
connect_debug_port u_ila_1/probe13 [get_nets [list {dac_loop[1].dac_inist/sig_dac_data_sr[0]} {dac_loop[1].dac_inist/sig_dac_data_sr[1]} {dac_loop[1].dac_inist/sig_dac_data_sr[2]} {dac_loop[1].dac_inist/sig_dac_data_sr[3]} {dac_loop[1].dac_inist/sig_dac_data_sr[4]} {dac_loop[1].dac_inist/sig_dac_data_sr[5]} {dac_loop[1].dac_inist/sig_dac_data_sr[6]} {dac_loop[1].dac_inist/sig_dac_data_sr[7]} {dac_loop[1].dac_inist/sig_dac_data_sr[8]} {dac_loop[1].dac_inist/sig_dac_data_sr[9]} {dac_loop[1].dac_inist/sig_dac_data_sr[10]} {dac_loop[1].dac_inist/sig_dac_data_sr[11]} {dac_loop[1].dac_inist/sig_dac_data_sr[12]} {dac_loop[1].dac_inist/sig_dac_data_sr[13]} {dac_loop[1].dac_inist/sig_dac_data_sr[14]} {dac_loop[1].dac_inist/sig_dac_data_sr[15]}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe14]
set_property port_width 3 [get_debug_ports u_ila_1/probe14]
connect_debug_port u_ila_1/probe14 [get_nets [list {dac_loop[2].dac_inist/dac_state[0]} {dac_loop[2].dac_inist/dac_state[1]} {dac_loop[2].dac_inist/dac_state[2]}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe15]
set_property port_width 5 [get_debug_ports u_ila_1/probe15]
connect_debug_port u_ila_1/probe15 [get_nets [list {dac_loop[2].dac_inist/sig_bit_count[0]} {dac_loop[2].dac_inist/sig_bit_count[1]} {dac_loop[2].dac_inist/sig_bit_count[2]} {dac_loop[2].dac_inist/sig_bit_count[3]} {dac_loop[2].dac_inist/sig_bit_count[4]}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe16]
set_property port_width 16 [get_debug_ports u_ila_1/probe16]
connect_debug_port u_ila_1/probe16 [get_nets [list {dac_loop[2].dac_inist/sig_dac_data_sr[0]} {dac_loop[2].dac_inist/sig_dac_data_sr[1]} {dac_loop[2].dac_inist/sig_dac_data_sr[2]} {dac_loop[2].dac_inist/sig_dac_data_sr[3]} {dac_loop[2].dac_inist/sig_dac_data_sr[4]} {dac_loop[2].dac_inist/sig_dac_data_sr[5]} {dac_loop[2].dac_inist/sig_dac_data_sr[6]} {dac_loop[2].dac_inist/sig_dac_data_sr[7]} {dac_loop[2].dac_inist/sig_dac_data_sr[8]} {dac_loop[2].dac_inist/sig_dac_data_sr[9]} {dac_loop[2].dac_inist/sig_dac_data_sr[10]} {dac_loop[2].dac_inist/sig_dac_data_sr[11]} {dac_loop[2].dac_inist/sig_dac_data_sr[12]} {dac_loop[2].dac_inist/sig_dac_data_sr[13]} {dac_loop[2].dac_inist/sig_dac_data_sr[14]} {dac_loop[2].dac_inist/sig_dac_data_sr[15]}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe17]
set_property port_width 3 [get_debug_ports u_ila_1/probe17]
connect_debug_port u_ila_1/probe17 [get_nets [list {dac_loop[3].dac_inist/dac_state[0]} {dac_loop[3].dac_inist/dac_state[1]} {dac_loop[3].dac_inist/dac_state[2]}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe18]
set_property port_width 5 [get_debug_ports u_ila_1/probe18]
connect_debug_port u_ila_1/probe18 [get_nets [list {dac_loop[3].dac_inist/sig_bit_count[0]} {dac_loop[3].dac_inist/sig_bit_count[1]} {dac_loop[3].dac_inist/sig_bit_count[2]} {dac_loop[3].dac_inist/sig_bit_count[3]} {dac_loop[3].dac_inist/sig_bit_count[4]}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe19]
set_property port_width 16 [get_debug_ports u_ila_1/probe19]
connect_debug_port u_ila_1/probe19 [get_nets [list {dac_loop[3].dac_inist/sig_dac_data_sr[0]} {dac_loop[3].dac_inist/sig_dac_data_sr[1]} {dac_loop[3].dac_inist/sig_dac_data_sr[2]} {dac_loop[3].dac_inist/sig_dac_data_sr[3]} {dac_loop[3].dac_inist/sig_dac_data_sr[4]} {dac_loop[3].dac_inist/sig_dac_data_sr[5]} {dac_loop[3].dac_inist/sig_dac_data_sr[6]} {dac_loop[3].dac_inist/sig_dac_data_sr[7]} {dac_loop[3].dac_inist/sig_dac_data_sr[8]} {dac_loop[3].dac_inist/sig_dac_data_sr[9]} {dac_loop[3].dac_inist/sig_dac_data_sr[10]} {dac_loop[3].dac_inist/sig_dac_data_sr[11]} {dac_loop[3].dac_inist/sig_dac_data_sr[12]} {dac_loop[3].dac_inist/sig_dac_data_sr[13]} {dac_loop[3].dac_inist/sig_dac_data_sr[14]} {dac_loop[3].dac_inist/sig_dac_data_sr[15]}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe20]
set_property port_width 1 [get_debug_ports u_ila_1/probe20]
connect_debug_port u_ila_1/probe20 [get_nets [list {dac_loop[3].dac_inist/sig_dac_mosi}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe21]
set_property port_width 1 [get_debug_ports u_ila_1/probe21]
connect_debug_port u_ila_1/probe21 [get_nets [list {dac_loop[2].dac_inist/sig_dac_mosi}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe22]
set_property port_width 1 [get_debug_ports u_ila_1/probe22]
connect_debug_port u_ila_1/probe22 [get_nets [list {dac_loop[1].dac_inist/sig_dac_mosi}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe23]
set_property port_width 1 [get_debug_ports u_ila_1/probe23]
connect_debug_port u_ila_1/probe23 [get_nets [list {dac_loop[0].dac_inist/sig_dac_mosi}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe24]
set_property port_width 1 [get_debug_ports u_ila_1/probe24]
connect_debug_port u_ila_1/probe24 [get_nets [list {dac_loop[0].dac_inist/sig_dac_sclk}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe25]
set_property port_width 1 [get_debug_ports u_ila_1/probe25]
connect_debug_port u_ila_1/probe25 [get_nets [list {dac_loop[3].dac_inist/sig_dac_sclk}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe26]
set_property port_width 1 [get_debug_ports u_ila_1/probe26]
connect_debug_port u_ila_1/probe26 [get_nets [list {dac_loop[1].dac_inist/sig_dac_sclk}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe27]
set_property port_width 1 [get_debug_ports u_ila_1/probe27]
connect_debug_port u_ila_1/probe27 [get_nets [list {dac_loop[2].dac_inist/sig_dac_sclk}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe28]
set_property port_width 1 [get_debug_ports u_ila_1/probe28]
connect_debug_port u_ila_1/probe28 [get_nets [list {dac_loop[2].dac_inist/sig_dac_syncn}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe29]
set_property port_width 1 [get_debug_ports u_ila_1/probe29]
connect_debug_port u_ila_1/probe29 [get_nets [list {dac_loop[3].dac_inist/sig_dac_syncn}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe30]
set_property port_width 1 [get_debug_ports u_ila_1/probe30]
connect_debug_port u_ila_1/probe30 [get_nets [list {dac_loop[1].dac_inist/sig_dac_syncn}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe31]
set_property port_width 1 [get_debug_ports u_ila_1/probe31]
connect_debug_port u_ila_1/probe31 [get_nets [list {dac_loop[0].dac_inist/sig_dac_syncn}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe32]
set_property port_width 1 [get_debug_ports u_ila_1/probe32]
connect_debug_port u_ila_1/probe32 [get_nets [list {dac_loop[1].dac_inist/sig_has_trig}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe33]
set_property port_width 1 [get_debug_ports u_ila_1/probe33]
connect_debug_port u_ila_1/probe33 [get_nets [list {dac_loop[0].dac_inist/sig_has_trig}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe34]
set_property port_width 1 [get_debug_ports u_ila_1/probe34]
connect_debug_port u_ila_1/probe34 [get_nets [list {dac_loop[2].dac_inist/sig_has_trig}]]
create_debug_port u_ila_1 probe
set_property PROBE_TYPE DATA_AND_TRIGGER [get_debug_ports u_ila_1/probe35]
set_property port_width 1 [get_debug_ports u_ila_1/probe35]
connect_debug_port u_ila_1/probe35 [get_nets [list {dac_loop[3].dac_inist/sig_has_trig}]]
set_property C_CLK_INPUT_FREQ_HZ 300000000 [get_debug_cores dbg_hub]
set_property C_ENABLE_CLK_DIVIDER false [get_debug_cores dbg_hub]
set_property C_USER_SCAN_CHAIN 1 [get_debug_cores dbg_hub]
connect_debug_port dbg_hub/clk [get_nets clk25]
