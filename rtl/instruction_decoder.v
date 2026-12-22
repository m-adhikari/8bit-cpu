module instruction_decoder(
	input wire [15:0] instruction,

	output wire [4:0] opcode,
	output wire [2:0] write_addr,
	output wire [2:0] read_addr_a,
	output wire [2:0] read_addr_b,
	output wire [7:0] immediate
);

	wire is_imm_arith;

	assign opcode = instruction [15:11];
	assign is_imm_arith = (opcode == 5'h0C) || (opcode == 5'h0D);
	assign write_addr = instruction[10:8];
	assign read_addr_a = is_imm_arith ? instruction [10:8] : instruction[7:5];
	assign read_addr_b = instruction[4:2];
	assign immediate = instruction [7:0];

endmodule
