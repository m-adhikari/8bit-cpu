module cpu_top (
	input wire clk,
	input wire rst,
	output wire [7:0] result,
	output wire [7:0] status_flags
);
	wire [7:0] pc;
	wire [15:0] instruction;

	program_counter counter (
		.clk(clk),
		.rst(rst),
		.pc(pc)
	);

	instruction_memory rom (
		.address(pc),
		.instruction(instruction)
	);

	cpu_core core (
		.clk(clk),
		.rst(rst),
		.instruction(instruction),
		.result(result),
		.status_flags(status_flags)
	);

endmodule
