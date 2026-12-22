module program_counter(
	input wire clk,
	input wire rst,
	output reg [7:0] pc
);

	wire [7:0] next_pc;

	assign next_pc = pc + 8'd1;
	
	always @(posedge clk) begin
		if(rst)
			pc <= 8'd0;
		else
			pc <= next_pc;
	end

endmodule
