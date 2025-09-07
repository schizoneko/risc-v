module LSMask(
    input       [31:0]  A,          // Address
    input       [2:0]   funct3,     // Type of load/store
    output  reg [3:0]   byte_sel,   // onehot
    output  reg         half_sel    // half-word (0=low, 1=high)
);

    always @(*) begin
        // default values
        byte_sel = 4'b0000;
        half_sel = 1'b0;

        case(funct3)
            // LB / SB / LBU
            3'b000, // LB/SB
            3'b100: // SB
            begin
                byte_sel = 4'b0001 << A[1:0]; 
                half_sel = 1'b0;                
            end

            // LH / SH / LHU
            3'b001, // LH / SH
            3'b101: // LHU
            begin
                half_sel = A[1];                // 0 = low half, 1 = high half
                byte_sel = half_sel ? 4'b1100  // high half: byte 2+3
                                    : 4'b0011; // low half: byte 0+1
            end

            // LW / SW
            3'b010: // LW / SW
            begin
                byte_sel = 4'b1111;             // full word
                half_sel = 1'b0;                
            end

            default: begin
                byte_sel = 4'b0000;
                half_sel = 1'b0;
            end
        endcase
    end
endmodule
