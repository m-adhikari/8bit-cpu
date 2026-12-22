module datapath (
	//cpu control
	input wire clk,
	input wire rst,

	//register file control
	input wire reg_we,
	input wire [2:0] read_addr_a,
	input wire [2:0] read_addr_b,
	input wire [2:0] write_addr,

	// alu control
	input wire [2:0] alu_op,
	input wire alu_src,

	//immdiate and write-back control
	input wire [7:0] immediate,
	input wire wb_sel,

	//status reg control
	input wire flags_we,

	//datpath output
	output wire [7:0] result,
	output wire [7:0] status_flags
);
	//internal connections
	wire [7:0] read_data_a;
	wire [7:0] read_data_b;
	wire [7:0] operand_b;
	wire [7:0] write_data;
	wire [7:0] alu_flags;

	register_file rf(clk, rst, reg_we, write_addr, write_data, read_addr_a, read_data_a, read_addr_b, read_data_b);
	
	assign operand_b = alu_src ? immediate : read_data_b;

	alu arithmetic (read_data_a, operand_b, alu_op, result, alu_flags);

	assign write_data = wb_sel ? immediate : result;

	status_register sr (clk, rst, flags_we, alu_flags, status_flags);
endmodule
