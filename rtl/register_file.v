module register_file(
	input wire clk,
	input wire rst,
	input wire we,

	input wire [2:0] write_addr,
	input wire [7:0] write_data,

	input wire [2:0] read_addr_a,
	output wire [7:0] read_data_a,

	input wire [2:0] read_addr_b,
	output wire [7:0] read_data_b
);

	wire [7:0] registers [0:7];

	wire [7:0] write_en;

	assign write_en = we ? (8'b00000001 << write_addr) : 8'b00000000;

	genvar i;

	generate
		for(i = 0; i < 8; i = i + 1) begin : reg_bank
			register r (clk, rst, write_en[i], write_data, registers[i]);
		end
	endgenerate

	assign read_data_a = registers[read_addr_a];
	assign read_data_b = registers[read_addr_b];

endmodule
