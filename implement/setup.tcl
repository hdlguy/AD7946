# This script sets up a Vivado project with all ip references resolved.
close_project -quiet
file delete -force proj.xpr *.os *.jou *.log proj.srcs proj.cache proj.runs
#
create_project -force proj 
set_property part xc7a35ticsg324-1L [current_project]
set_property target_language verilog [current_project]
set_property default_lib work [current_project]
load_features ipintegrator
tclapp::install ultrafast -quiet

source ../source/adc_ila.tcl
source ../source/artix_clock_wiz.tcl

read_verilog -sv [glob ../source/arty_top.sv]
read_verilog -sv [glob ../source/ad7946_controller.sv]
read_verilog -sv [glob ../source/ad7946.sv]
read_xdc ../source/arty_top.xdc

close_project


