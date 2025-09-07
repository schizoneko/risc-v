vlog -sv ALU.v Branch.v Control_Unit_Top.v Data_Memory.v Decode_Cycle.v Fetch_Cycle.v Hazard_unit.v Instruction_Memory.v Memory_Cycle.v PC.v pipeline_tb.v Pipeline_Top.v Register_File.v Sign_Extend.v Writeback_Cycle.v Execute_Cycle.v LS_Mask.v Load_Extend.v
vsim -voptargs=+acc tb
add wave -r *
run -all
