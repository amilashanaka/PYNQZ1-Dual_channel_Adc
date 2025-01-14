# Definitional proc to organize widgets for parameters.
proc init_gui { IPINST } {
  ipgui::add_param $IPINST -name "Component_Name"
  #Adding Page
  ipgui::add_page $IPINST -name "Page 0"


}

proc update_PARAM_VALUE.DESIM { PARAM_VALUE.DESIM } {
	# Procedure called to update DESIM when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.DESIM { PARAM_VALUE.DESIM } {
	# Procedure called to validate DESIM
	return true
}

proc update_PARAM_VALUE.NUM_TAPS { PARAM_VALUE.NUM_TAPS } {
	# Procedure called to update NUM_TAPS when any of the dependent parameters in the arguments change
}

proc validate_PARAM_VALUE.NUM_TAPS { PARAM_VALUE.NUM_TAPS } {
	# Procedure called to validate NUM_TAPS
	return true
}


proc update_MODELPARAM_VALUE.NUM_TAPS { MODELPARAM_VALUE.NUM_TAPS PARAM_VALUE.NUM_TAPS } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.NUM_TAPS}] ${MODELPARAM_VALUE.NUM_TAPS}
}

proc update_MODELPARAM_VALUE.DESIM { MODELPARAM_VALUE.DESIM PARAM_VALUE.DESIM } {
	# Procedure called to set VHDL generic/Verilog parameter value(s) based on TCL parameter value
	set_property value [get_property value ${PARAM_VALUE.DESIM}] ${MODELPARAM_VALUE.DESIM}
}

