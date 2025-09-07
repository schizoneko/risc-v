// 0000 ADD   | 0001 SUB   | 0010 AND   | 0011 OR
// 0100 XOR   | 0101 SLT   | 0110 SLTU  | 0111 SLL
// 1000 SRL   | 1001 SRA   

module ALU(
    input       [31:0]  SrcA,
    input       [31:0]  SrcB,
    input       [3 :0]  ALUControl,
    output              Zero,
    output  reg [31:0]  ALUResult
);

    always @(ALUControl) begin
        case (ALUControl)
            4'b0000: ALUResult = SrcA + SrcB;                                       // ADD
            4'b0001: ALUResult = SrcA - SrcB;                                       // SUB
            4'b0010: ALUResult = SrcA & SrcB;                                       // AND
            4'b0011: ALUResult = SrcA | SrcB;                                       // OR
            4'b0100: ALUResult = SrcA ^ SrcB;                                       // XOR
            4'b0101: ALUResult = ($signed(SrcA) <  $signed(SrcB)) ? 32'd1 : 32'd0;  // SLT  (signed)
            4'b0110: ALUResult = (SrcA < SrcB)                    ? 32'd1 : 32'd0;  // SLTU (unsigned)
            4'b0111: ALUResult = SrcA <<  SrcB[4:0];                                // SLL
            4'b1000: ALUResult = SrcA >>  SrcB[4:0];                                // SRL
            4'b1001: ALUResult = $signed(SrcA) >>> SrcB[4:0];                       // SRA
            default: ALUResult = 32'hxxxx_xxxx;
        endcase
    end

    assign Zero      = (ALUResult == 32'b0);

endmodule
