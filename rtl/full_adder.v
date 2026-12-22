module full_adder(
	input wire a,
	input wire b,
	input wire cin,
	output wire sum,
	output wire cout
);
	wire s, c1, c2; 

	half_adder a1(a, b, s, c1);
	half_adder a2(s, cin, sum, c2);
	assign cout = c1 | c2;

endmodule
