module datapath(
    input           clk,
    input           reset,
    input    [1:0]  ResultSrc,
    input           PCSrc,
    input           ALUSrc,
    input           RegWrite,
    input    [1:0]  ImmSrc,
    input    [2:0]  ALUControl,
    output          Zero,
    output   [31:0] PC,
    input    [31:0] Instr,
    output   [31:0] ALUResult,
    output   [31:0] WriteData,
    input    [31:0] ReadData
);

    wire [31:0] PCNext, PCPlus4, PCTarget;
    wire [31:0] ImmExt;
    wire [31:0] SrcA, SrcB;
    wire [31:0] Result;

    flopr #(32) pcreg(clk, reset, PCNext, PC);
    // adder (a, b, y
    adder pcadd4(PC, 32'd4, PCPlus4);
    adder pcaddbranch(PC, ImmExt, PCTarget);
    // mux2 #(WIDTH) (d0, d1, s, y)
    mux2  #(32) pcmux(PCPlus4, PCTarget, PCSrc, PCNext);

    // --- register file logic ---
    // regfile (clk, we3, a1, a2, a3, wd3, rd1, rd2)
    regfile rf(clk, RegWrite, Instr[19:15], Instr[24:20],
               Instr[11:7], Result, SrcA, WriteData);

    // extend (instr31_7, ImmSrc, ImmExt) — tùy tên cổng của bạn
    extend ext(Instr[31:7], ImmSrc, ImmExt);

    // --- ALU path ---
    mux2 #(32) srcbmux(WriteData, ImmExt, ALUSrc, SrcB);
    // alu (SrcA, SrcB, ALUControl, ALUResult, Zero)
    alu  alu_u(SrcA, SrcB, ALUControl, ALUResult, Zero);

    // Kết quả ghi về RF: 00=ALUResult, 01=ReadData, 10=PCPlus4
    // mux3 #(WIDTH) (d0, d1, d2, s, y)
    mux3 #(32) resultmux(ALUResult, ReadData, PCPlus4, ResultSrc, Result);

endmodule
