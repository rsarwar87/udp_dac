# Definitional proc to organize widgets for parameters.
proc init_gui { IPINST } {
  ipgui::add_param $IPINST -name "Component_Name"
  #Adding Page
  set Page_0 [ipgui::add_page $IPINST -name "Page 0"]
  ipgui::add_param $IPINST -name "AN_ADV_CONFIG_INIT_G" -parent ${Page_0}
  ipgui::add_param $IPINST -name "DEBUG_G" -parent ${Page_0}
  ipgui::add_param $IPINST -name "SIMULATION_G" -parent ${Page_0}
  ipgui::add_param $IPINST -name "SYNTH_MODE_G" -parent ${Page_0}


}

proc update_PARAM_VALUE.AN_ADV_CONFIG_INIT_G { PARAM_VALUE.AN_ADV_CONFIG_INIT_G } {
	# Procedure called to update AN_ADV_CONFIG_INIT_G when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.AN_ADV_CONFIG_INIT_G { PARAM_VALUE.AN_ADV_CONFIG_INIT_G } {
	# Procedure called to validate AN_ADV_CONFIG_INIT_G
	return true
}

proc update_PARAM_VALUE.DEBUG_G { PARAM_VALUE.DEBUG_G } {
	# Procedure called to update DEBUG_G when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.DEBUG_G { PARAM_VALUE.DEBUG_G } {
	# Procedure called to validate DEBUG_G
	return true
}

proc update_PARAM_VALUE.SIMULATION_G { PARAM_VALUE.SIMULATION_G } {
	# Procedure called to update SIMULATION_G when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.SIMULATION_G { PARAM_VALUE.SIMULATION_G } {
	# Procedure called to validate SIMULATION_G
	return true
}

proc update_PARAM_VALUE.SYNTH_MODE_G { PARAM_VALUE.SYNTH_MODE_G } {
	# Procedure called to update SYNTH_MODE_G when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.SYNTH_MODE_G { PARAM_VALUE.SYNTH_MODE_G } {
	# Procedure called to validate SYNTH_MODE_G
	return true
}


proc update_MODELPARAM_VALUE.SIMULATION_G { MODELPARAM_VALUE.SIMULATION_G PARAM_VALUE.SIMULATION_G } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.SIMULATION_G}] ${MODELPARAM_VALUE.SIMULATION_G}
}

proc update_MODELPARAM_VALUE.DEBUG_G { MODELPARAM_VALUE.DEBUG_G PARAM_VALUE.DEBUG_G } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.DEBUG_G}] ${MODELPARAM_VALUE.DEBUG_G}
}

proc update_MODELPARAM_VALUE.SYNTH_MODE_G { MODELPARAM_VALUE.SYNTH_MODE_G PARAM_VALUE.SYNTH_MODE_G } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.SYNTH_MODE_G}] ${MODELPARAM_VALUE.SYNTH_MODE_G}
}

proc update_MODELPARAM_VALUE.AN_ADV_CONFIG_INIT_G { MODELPARAM_VALUE.AN_ADV_CONFIG_INIT_G PARAM_VALUE.AN_ADV_CONFIG_INIT_G } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.AN_ADV_CONFIG_INIT_G}] ${MODELPARAM_VALUE.AN_ADV_CONFIG_INIT_G}
}

