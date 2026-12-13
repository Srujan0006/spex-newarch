set pdk [expr {[info exists ::env(PDK_ROOT)] ? $::env(PDK_ROOT) : "$::env(HOME)/pdk"}]
# OpenROAD: buffer the unplaced netlist (fanout, slew, cap) and time it; no wires
read_lef $pdk/ihp/ihp-sg13cmos5l/libs.ref/sg13cmos5l_stdcell/lef/sg13cmos5l_tech.lef
read_lef $pdk/ihp/ihp-sg13cmos5l/libs.ref/sg13cmos5l_stdcell/lef/sg13cmos5l_stdcell.lef
read_liberty $pdk/ihp/ihp-sg13cmos5l/libs.ref/sg13cmos5l_stdcell/lib/sg13cmos5l_stdcell_slow_1p08V_125C.lib
read_verilog $::env(TAG).v
link_design spex_core
create_clock -name clk -period 20.8 [get_ports clock]
set_input_delay 0 -clock clk [delete_from_list [all_inputs] [get_ports clock]]
set_output_delay 0 -clock clk [all_outputs]
set_max_fanout 10 [current_design]
repair_design
report_checks -path_delay max -group_path_count 5 -format end
report_checks -path_delay max -digits 3
report_wns
