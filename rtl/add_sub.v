module add_sub(
	input wire [7:0] a,
	input wire [7:0] b,
	input wire sub_ctrl,
	output wire [7:0] sum,
	output wire cout
);
	wire [7:0] sub_mask;
	assign sub_mask = {8{sub_ctrl}};
	
	wire [7:0] masked_b;
	assign masked_b = sub_mask ^ b;
	ripple_adder r_adder (a, masked_b, sub_ctrl, sum, cout); 

endmodule
