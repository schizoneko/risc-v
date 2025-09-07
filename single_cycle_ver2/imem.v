module imem (
    input               rst_n,           
    input       [31:0]  A,            
    output  reg [31:0]  Rd
);
    reg [31:0] mem [63:0];

    always @(Rd or A) begin
        if (!rst_n)
            Rd = 32'd0;
        else
            Rd = mem[A[31:2]];   
    end

    // initial begin
    //     $readmemh("memfile.hex", mem);
    // end
endmodule
