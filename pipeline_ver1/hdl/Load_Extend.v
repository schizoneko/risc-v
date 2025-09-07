module LoadExtend(
    input       [31:0]  RD,    
    input       [2:0]   funct3,   
    input               half_sel,  
    input       [31:0]  A,
    output  reg [31:0]  RD_Out     
);
    wire [1:0] byte_off;
    assign byte_off = A[1:0];

     always @(*) begin
        case(funct3)
            3'b000: begin // LB
                case(byte_off)
                    2'd0: RD_Out = {{24{RD[7]}},   RD[7:0]};
                    2'd1: RD_Out = {{24{RD[15]}},  RD[15:8]};
                    2'd2: RD_Out = {{24{RD[23]}},  RD[23:16]};
                    2'd3: RD_Out = {{24{RD[31]}},  RD[31:24]};
                endcase
            end
            3'b001: begin // LH
                RD_Out = half_sel ? {{16{RD[31]}}, RD[31:16]}
                              : {{16{RD[15]}}, RD[15:0]};
            end
            3'b010: begin // LW
                RD_Out = RD;
            end
            3'b100: begin // LBU
                case(byte_off)
                    2'd0: RD_Out = {24'b0, RD[7:0]};
                    2'd1: RD_Out = {24'b0, RD[15:8]};
                    2'd2: RD_Out = {24'b0, RD[23:16]};
                    2'd3: RD_Out = {24'b0, RD[31:24]};
                endcase
            end
            3'b101: begin // LHU
                RD_Out = half_sel ? {16'b0, RD[31:16]}
                              : {16'b0, RD[15:0]};
            end
            default: RD_Out = 32'b0;
        endcase
    end
endmodule