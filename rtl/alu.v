module alu (
	input wire [7:0] a, 
	input wire [7:0] b,
	input wire [2:0] op,
	output reg [7:0] result,
	output wire [7:0] flags
);
	wire sub_ctrl;
	assign sub_ctrl = (op == 3'b010);

	wire [7:0] rca_res;
	wire [7:0] and_res;
	wire [7:0] or_res;
	wire [7:0] xor_res;

	add_sub arithmetic (a, b, sub_ctrl, rca_res, flags[0]);

	assign and_res = a & b;
	assign or_res = a | b;
	assign xor_res = a ^ b;

	always @(*) begin
		case (op)
			3'b000: result = 8'b0;
			3'b001: result = rca_res;
			3'b010: result = rca_res;
			3'b011: result = and_res;
			3'b100: result = or_res;
			3'b101: result = xor_res;
			default: result = 8'b0;
		endcase
	end
	
	wire add_overflow;
	assign add_overflow = (~(a[7] ^ b[7])) & (a[7] ^ rca_res[7]);

	wire sub_overflow;
	assign sub_overflow = (a[7] ^ b[7]) & (a[7] ^ rca_res[7]);

	//flags assignment
	// flags[0] :: assigned at arithmetic
	assign flags[1] = result[7]; //negative flag
	assign flags[2] = (result == 8'b0);
	assign flags[3] = (op == 3'b001) ? add_overflow :
			(op == 3'b010) ? sub_overflow : 
			1'b0;
	assign flags[7:4] = 4'b0000;
endmodule
