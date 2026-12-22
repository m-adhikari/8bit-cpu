module status_register(
	input wire clk,
	input wire rst,
	input wire flags_we,
	input wire [7:0] alu_flags,
	output wire [7:0] status_flags
);

	register flags_regs (
		.clk(clk),
		.rst(rst),
		.we(flags_we),
		.d(alu_flags),
		.q(status_flags)
	);
endmodule

