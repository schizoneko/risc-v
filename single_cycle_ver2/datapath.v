module datapath(
    input               clk,
    input               rst_n,

    input       [31:0]  Instr,

    input               jump,
    input               branch,
    input               RegWrite,
    input               MemWrite,
    input               SelA, SelB,
    input       [2:0]   ImmSrc,
    input       [3:0]   ALUControl,
    input       [1:0]   ResultSrc,

    output  reg [31:0]  WriteData,
    input       [31:0]  ReadData,

    output      [31:0]  ALUResult
    output  reg [31:0]  PC
);
    
    wire [31:0] PCNext; 
    wire [31:0] PCPlus4   = PC + 32'd4;       
    wire [31:0] ImmExt;
    wire [31:0] PCTarget  = PC + ImmExt;      
    wire [31:0] SrcA, SrcB;
    wire [31:0] Rd1, Rd2;
    wire [31:0] Result;
    wire        br_taken;

    always @(posedge clk or posedge rst_n) begin
        if (!rst_n) PC <= 32'd0;
        else       PC <= PCNext;
    end

    assign PCNext = (br_taken | jump) ? PCTarget : PCPlus4;

    regfile rf(
        .clk(clk),
        .rst_n(rst_n),
        .WE3(RegWrite),
        .A1(Instr[19:15]),
        .A2(Instr[24:20]),
        .A3(Instr[11:7]),
        .WD3(Result),
        .Rd1(Rd1),
        .Rd2(Rd2)
    );

    extend ext(
        .instr(Instr[31:7]),
        .ImmSrc(ImmSrc),
        .ImmExt(ImmExt)
    );

    assign SrcA = SelA ? PC     : Rd1;
    assign SrcB = SelB ? ImmExt : Rd2;

    alu alu_u(
        .SrcA(SrcA),
        .SrcB(SrcB),
        .ALUControl(ALUControl),
        .ALUResult(ALUResult)
    );

    assign Result = (ResultSrc == 2'b00) ? ALUResult :
                    (ResultSrc == 2'b01) ? ReadData  :
                                           PCPlus4   ;   

endmodule
