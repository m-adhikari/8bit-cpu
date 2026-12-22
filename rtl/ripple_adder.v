module ripple_adder #(
	parameter WIDTH = 8
)(
	input 	wire [WIDTH-1:0] a,
	input 	wire [WIDTH-1:0] b,
	input 	wire 		 cin,
	output 	wire [WIDTH-1:0] sum,
	output 	wire 		 cout
);
	wire [WIDTH:0] carry;
	assign carry[0] = cin;
	full_adder rc_adder [WIDTH-1:0] (a, b, carry[WIDTH-1:0], sum, carry[WIDTH:1]);
	assign cout = carry[WIDTH];

endmodule
