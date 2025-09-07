module Register_file (
	input clk,    // Clock
	input rst_n,  // Asynchronous reset active low
	input flushE,
	input [4:0] A1,
	input [4:0] A2,
	input [4:0] A3,
	input [31:0] WD3,
	input WE3,
	input [2:0] imm_srcD,
	input [2:0] slw_typeW,
	input [31:0] PCD,
	input [4:0] RdD,
	input [31:0] imm,
	input [31:0] PC_plus4D,
	input [1:0] forwardAE,
	input [1:0] forwardBE,
	input wire n_for1_4A,
	input wire n_for1_4B,

	output reg [31:0] RD2E,
	output reg [31:0] RD1E,
	output reg [4:0]  Rs1E,
	output reg [4:0]  Rs2E,
	output reg [31:0] PCE,
	output reg [4:0]  RdE,
	output reg [31:0] immExtE,
	output reg [31:0] PC_plus4E
);

wire [31:0] RD1;
wire [31:0] RD2;
reg [31:0] immExtD;


reg [31:0] register_file [0:255];

integer i;

always @(posedge clk or negedge rst_n) begin 
	if(~rst_n) begin
		for (i = 0; i < 256; i = i + 1) begin
			register_file[i] <= 0;
		end

	end else begin
		if (WE3) begin
			if (slw_typeW == 3'b001) begin
				register_file[A3][7:0] <= WD3[7:0];   //load byte
			end

			else if (slw_typeW == 3'b010) begin
				register_file[A3][15:0] <= WD3[15:0]; //load half
			end

			else if (slw_typeW == 3'b011) begin
				register_file[A3][7:0] <= WD3[7:0];   //load byte unsigned
				register_file[A3][31:8] <= 24'b0;
			end

			else if (slw_typeW == 3'b011) begin
				register_file[A3][15:0] <= WD3[15:0];  //load half unsigned
				register_file[A3][31:16] <= 16'b0;
			end

			else begin
				register_file[A3] <= WD3;
			end

		end
	end
end

assign RD1 = (n_for1_4A) ? WD3 : register_file[A1];
assign RD2 = (n_for1_4B) ? WD3 : register_file[A2];

always @(imm_srcD, imm) begin
	case (imm_srcD)
		// I−type
        3'b000: immExtD = {{20{imm[31]}}, imm[31:20]};
        // S−type (stores)
        3'b001: immExtD = {{20{imm[31]}}, imm[31:25], imm[11:7]};
        // B−type (branches)
        3'b010: immExtD = {{20{imm[31]}}, imm[7], imm[30:25], imm[11:8], 1'b0};
        // J−type (jal)
        3'b011: immExtD = {{12{imm[31]}}, imm[19:12], imm[20], imm[30:21], 1'b0};
        // U-type
        3'b100: immExtD = {imm[31:12], 12'b000000000000};   //J
		default : immExtD = 0;
	endcase
end

always @(posedge clk or negedge rst_n) begin
	if(~rst_n) begin
		RD1E <= 0;
		RD2E <= 0;
		PCE <= 0;
		RdE <= 0;
		immExtE <= 0;
		PC_plus4E <= 0;
		Rs1E <= 0;
		Rs2E <= 0;
	end else begin
		if(flushE) begin
			RD1E <= 0;
			RD2E <= 0;
			PCE <= 0;
			RdE <= 0;
			immExtE <= 0;
			PC_plus4E <= 0;
			Rs1E <= 0;
			Rs2E <= 0;	
		end
		else begin
			RD1E <= RD1;
			RD2E <= RD2;
			PCE <= PCD;
			RdE <= RdD;
			immExtE <= immExtD;
			PC_plus4E <= PC_plus4D;
			Rs1E <= A1;
			Rs2E <= A2;
		end
	end
end
endmodule