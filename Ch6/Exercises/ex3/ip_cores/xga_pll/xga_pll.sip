set_global_assignment -entity "xga_pll" -library "lib_xga_pll" -name IP_TOOL_NAME "altera_pll"
set_global_assignment -entity "xga_pll" -library "lib_xga_pll" -name IP_TOOL_VERSION "18.1"
set_global_assignment -entity "xga_pll" -library "lib_xga_pll" -name IP_TOOL_ENV "mwpim"
set_global_assignment -library "lib_xga_pll" -name SPD_FILE [file join $::quartus(sip_path) "xga_pll.spd"]

set_global_assignment -library "lib_xga_pll" -name MISC_FILE [file join $::quartus(sip_path) "xga_pll_sim/xga_pll.vho"]
