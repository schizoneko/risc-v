module ALU(
    input       [31:0]  SrcA, SrcB,
    input       [2 :0]  ALUControl,
    output              Zero,
    output      [31:0]  ALUResult
    );

    wire Cout;
    wire [31:0]Sum;

    assign {Cout,Sum} = (ALUControl[0] == 1'b0) ? A + B :
                                          (A + ((~B)+1)) ;
    assign Result = (ALUControl == 3'b000) ? Sum :
                    (ALUControl == 3'b001) ? Sum :
                    (ALUControl == 3'b010) ? A & B :
                    (ALUControl == 3'b011) ? A | B :
                    (ALUControl == 3'b101) ? {{31{1'b0}},(Sum[31])} : {32{1'b0}};
    
    // assign OverFlow = ((Sum[31] ^ A[31]) & 
    //                   (~(ALUControl[0] ^ B[31] ^ A[31])) &
    //                   (~ALUControl[1]));
    // assign Carry = ((~ALUControl[1]) & Cout);
    // assign Negative = Result[31];
    assign Zero = &(~Result);

endmodule