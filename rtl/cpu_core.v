module cpu_core (
	input wire clk,
	input wire rst,
	input wire [15:0] instruction,
	
	output wire [7:0] result,
	output wire [7:0] status_flags
);
	// I/O for ins. dec.
	wire [4:0] opcode;
	wire [2:0] write_addr, read_addr_a, read_addr_b;
	wire [7:0] immediate;
	
	// I/O for control
	wire [2:0] alu_op;
	wire alu_src, reg_we, wb_sel, flags_we;

	instruction_decoder decoder(
		.instruction(instruction),
		.opcode(opcode),
		.write_addr(write_addr),
		.read_addr_a(read_addr_a),
		.read_addr_b(read_addr_b),
		.immediate(immediate)
	);

	control_unit control(
		.opcode(opcode),
		.alu_op(alu_op),
		.alu_src(alu_src),
		.reg_we(reg_we),
		.wb_sel(wb_sel),
		.flags_we(flags_we)
	);

	datapath dp(
		.clk(clk),
		.rst(rst),
		.reg_we(reg_we),
		.read_addr_a(read_addr_a),
		.read_addr_b(read_addr_b),
		.write_addr(write_addr),
		.alu_op(alu_op),
		.alu_src(alu_src),
		.immediate(immediate),
		.wb_sel(wb_sel),
		.flags_we(flags_we),
		.result(result),
		.status_flags(status_flags)
	);

endmodule
