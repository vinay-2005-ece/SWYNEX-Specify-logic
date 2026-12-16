vlib work
vlog digital_controller.v
vlog digital_controller_tb.v
vsim tb
add wave -r sim:/tb/*
run -all
