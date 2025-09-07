
module Instruction_Memory (
  input rst,
  input [31:0]A,
  output [31:0]RD
);

  

  reg [31:0] mem [256:0];
  
  assign RD = (rst == 1'b0) ? {32{1'b0}} : mem[A[31:2]];

  // initial begin
  //   $readmemh("/media/srnk/01DA620D338F09C0/Verilog_tools/V/verilog/riscv/pipeline_ver1/hdl/memfile.hex",mem);
  // end


endmodule