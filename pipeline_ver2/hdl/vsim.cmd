vlog -sv alu.v control_unit.v Data_mem.v data_path.v hazard_unit.v instr_mem.v Register_file.v testbench.sv top.v 
vsim -voptargs=+acc testbench
add wave -r *
run -all
