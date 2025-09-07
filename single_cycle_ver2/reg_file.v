module Register_File (
    input               clk, 
    input               rst_n, 
    input               WE3,
    input       [4 :0]  A1, A2, A3,
    input       [31:0]  WD3,
    output  reg [31:0]  Rd1, Rd2
);
    reg [31:0] Register [31:0];

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin

        end else if (WE3) begin
            Register[A3] <= WD3;
        end
    end

    always @(Rd1 or Rd2 or A1 or A2) begin
        if (!rst_n) begin
            Rd1 = 32'd0;
            Rd2 = 32'd0;
        end else begin
            Rd1 = Register[A1];
            Rd2 = Register[A2];
        end
    end
endmodule
