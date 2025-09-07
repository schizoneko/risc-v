module dmem (
    input               clk, WE,
    input       [31:0]  A, WD,
    output      [31:0]  rd
);
    wire [31:0] RAM[63:0];
    assign rd = RAM[A[31:2]]; 
    always @(posedge clk)
        if (WE) begin
            RAM[A[31:2]] <= WD;            
        end
endmodule