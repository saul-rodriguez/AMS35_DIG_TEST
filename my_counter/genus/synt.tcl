#----------------------------------------
# Genus scripted synthesys for AMS C35
# Author: Saul Rodriguez
# Date: 2026-02-19
#----------------------------------------

#-------------------------------------
#  Load libraries and design, Lab 1.1
#-------------------------------------
set_db information_level 9

set_db lib_search_path "../liberty/LIBERTY"
set_db library "c35_CORELIBD_WC.lib"
set_db operating_conditions worst

#--------------------------
# Read Design
#--------------------------
read_hdl ../src/counter.v 

set_db hdl_error_on_blackbox 1
set_db hdl_error_on_latch 1

elaborate counter

check_design -unresolved 
check_design -all

#-----------------------
# Constraints, Lab 1.3
#-----------------------

#Clock
create_clock -name "CLK" -add -period 10.0 [get_ports clk]
set_clock_latency 0.8 [get_clocks CLK]
set_clock_uncertainty -setup 1.0 [get_clocks CLK]
set_clock_uncertainty -hold 0.4 [get_clocks CLK]
#set_clock_transition 0.1 [get_clocks CLK]

#Asynchronous input signals (note: they need to be synchronized in RTL!)
#set_false_path -from [get_ports rx]

#Asynchronous reset signals
#set_false_path -from [get_ports rst] 

#Output constraints
#Set output delays
set_output_delay 2.0 -max -network_latency_included \
-clock CLK [all_outputs]
set_output_delay 0.1 -min -network_latency_included \
-clock CLK [all_outputs]

#Set loads
set_load  1.0 -max [all_outputs]
set_load  0.01 -min [all_outputs]

#Input constraints
set_input_delay 2.0 -max -network_latency_included \
-clock CLK [all_inputs]
set_input_delay 0.1 -min -network_latency_included \
-clock CLK [all_inputs]

#Settings for block constraints. For chip constrains use an output pad of an output driver 
set_driving_cell -min -lib_cell BUFX2 -library c35_CORELIBD_WC -pin "Q" [all_inputs]
set_driving_cell -max -lib_cell BUFX24 -library c35_CORELIBD_WC -pin "Q" [all_inputs]

#------------
# Synthesis 
#------------

syn_generic
syn_map
syn_opt

#Insert tiehi or tielo cells to inputs connected to 1 or 0
insert_tiehilo_cells -high TIEUP -low TIEDOWN counter
#or simply
#insert_tiehilo_cells

#--------------------
# Output and Reports 
#--------------------

#write out verilog netlists and constraints
write_hdl > genus_output/counter_synth.v
write_sdc > genus_output/design.sdc
write_script > genus_output/design.genus_const.tcl

# report_timing -lint -verbose

report_timing > genus_output/synth_timing.rpt	
report_area   > genus_output/synth_area.rpt
report_gates  > genus_output/synth_gates.rpt	
report_power  > genus_output/synth_power.rpt
