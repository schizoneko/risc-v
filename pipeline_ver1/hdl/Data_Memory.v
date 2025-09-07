
module Data_Memory (    
    input           clk, rst, WE,
    input   [3:0]   byte_sel,
    input   [31:0]  A, WD,
    output  [31:0]  RD
);
    reg [31:0] mem [1023:0];

    wire [31:0] word_r = mem[A[31:2]];

    always @(posedge clk) begin
        if(WE) begin
            case(byte_sel)
                4'b0001: mem[A[31:2]] <= { word_r[31:8], WD[7:0] };       // byte 0
                4'b0010: mem[A[31:2]] <= { word_r[31:16], WD[15:8], word_r[7:0] }; // byte 1
                4'b0100: mem[A[31:2]] <= { word_r[31:24], WD[23:16], word_r[15:0] }; // byte 2
                4'b1000: mem[A[31:2]] <= { WD[31:24], word_r[23:0] };     // byte 3
                4'b0011: mem[A[31:2]] <= { word_r[31:16], WD[15:0] };     // half-word low
                4'b1100: mem[A[31:2]] <= { WD[31:16], word_r[15:0] };     // half-word high
                4'b1111: mem[A[31:2]] <= WD;                          // full word
                default: ;
            endcase
        end
    end

    assign RD = (~rst) ? 32'd0 : mem[A[31:2]];

    // initial begin
    //     // mem[0] = 32'h0;
    //     // mem[1] = 32'hABCD0000;
    //     // mem[2] = 32'hEF000000;
    //     //mem[40] = 32'h00000002;
    // end

endmodule