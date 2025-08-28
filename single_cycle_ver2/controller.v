// controller.v — Single-cycle controller (all-in-one)
module controller (
    input  [6:0] op,
    input  [2:0] funct3,
    input        funct7b5,   
    input        Zero,

    output [1:0] ResultSrc,  // 00: ALU, 01: ReadData, 10: PC+4
    output       MemWrite,
    output       PCSrc,      // (Branch & Zero) | Jump
    output       ALUSrc,     // 0: rs2, 1: imm
    output       RegWrite,
    output       Jump,       // JAL
    output [1:0] ImmSrc,     // 00:I, 01:S, 10:B, 11:J (theo thiết kế extend)
    output [2:0] ALUControl  // 000:add, 001:sub, 010:and, 011:or, 101:slt
);

    // control: {RegWrite, ImmSrc[1:0], ALUSrc, MemWrite, ResultSrc[1:0], Branch, ALUOp[1:0], Jump}
    reg [10:0] controls;
    wire [1:0] ALUOp;
    wire       Branch;

    assign {RegWrite, ImmSrc, ALUSrc, MemWrite, ResultSrc, Branch, ALUOp, Jump} = controls;

    localparam [6:0]
        OP_LW   = 7'b0000011,
        OP_SW   = 7'b0100011,
        OP_R    = 7'b0110011,
        OP_BEQ  = 7'b1100011,
        OP_ALUI = 7'b0010011,
        OP_JAL  = 7'b1101111;

    always @(op) begin
        case (op)
            // RegWrite_ImmSrc_ALUSrc_MemWrite_ResultSrc_Branch_ALUOp_Jump
            OP_LW  : controls = 11'b1_00_1_0_01_0_00_0; // lw
            OP_SW  : controls = 11'b0_01_1_1_00_0_00_0; // sw
            OP_R   : controls = 11'b1_xx_0_0_00_0_10_0; // R-type (ImmSrc don't care)
            OP_BEQ : controls = 11'b0_10_0_0_00_1_01_0; // beq
            OP_ALUI: controls = 11'b1_00_1_0_00_0_10_0; // I-type ALU (addi/andi/ori/slti)
            OP_JAL : controls = 11'b1_11_0_0_10_0_00_1; // jal (ResultSrc=PC+4)
            default: controls = 11'bx_xx_x_x_xx_x_xx_x; // undefined
        endcase
    end

    // RtypeSub true khi R-type và funct7b5=1 (sub)
    wire RtypeSub = funct7b5 & op[5];

    reg [2:0] alu_ctl_r;
    assign ALUControl = alu_ctl_r;

    always @(ALUOp or funct3) begin
        case (ALUOp)
            2'b00: alu_ctl_r = 3'b000; // ADD (addr calc, addi)
            2'b01: alu_ctl_r = 3'b001; // SUB (beq dùng SUB + Zero)
            default: begin             // R/I-type theo funct3
                case (funct3)
                    3'b000: alu_ctl_r = RtypeSub ? 3'b001 : 3'b000; // sub : add/addi
                    3'b010: alu_ctl_r = 3'b101; // slt/slti
                    3'b110: alu_ctl_r = 3'b011; // or/ori
                    3'b111: alu_ctl_r = 3'b010; // and/andi
                    default: alu_ctl_r = 3'bxxx; // undefined
                endcase
            end
        endcase
    end


    assign PCSrc = (Branch & Zero) | Jump;

endmodule
