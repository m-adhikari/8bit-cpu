module instruction_memory (
	input wire [7:0] address,
	output reg [15:0] instruction
);

	always @(*) begin
		case (address)
			8'd0: instruction = 16'b01011_001_00001010;   // MOVI R1, #10
			8'd1: instruction = 16'b01011_010_00000111;   // MOVI R2, #7
			8'd2: instruction = 16'b00001_011_001_010_00; // ADD R3, R1, R2
			8'd3: instruction = 16'b01110_000_011_011_00; // CMP R3, R3
			default: instruction = 16'b0;                // NOP
		endcase
	end

endmodule
