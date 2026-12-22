module control_unit (
	input wire [4:0] opcode,

	output reg [2:0] alu_op,
	output reg alu_src,
	output reg reg_we,
	output reg wb_sel,
	output reg flags_we
);
	always @(*) begin
		alu_op = 3'b000;
		alu_src = 1'b0;
		wb_sel = 1'b0;
		reg_we = 1'b0;
		flags_we = 1'b0;

		case (opcode)

			// ADD, SUB, AND, OR, XOR
			5'h01, 5'h02, 5'h03, 5'h04, 5'h05: begin
				alu_op = opcode[2:0];
				reg_we = 1'b1;
				flags_we = 1'b1;
			end
			
			//MOVI
			5'b01011: begin
				wb_sel = 1'b1;
				reg_we = 1'b1;	
			end

			//ADDI
			5'b01100: begin
				alu_op = 3'b001;
				alu_src = 1'b1;
				reg_we = 1'b1;
				flags_we = 1'b1;
			end

			//SUBI
			5'b01101: begin
				alu_op = 3'b010;
				alu_src = 1'b1;
				reg_we = 1'b1;
				flags_we = 1'b1;
			end

			//CMP
			5'b01110: begin
				alu_op = 3'b010;
				flags_we = 1'b1;
			end

			//NOP and unimplemented
			default: begin
			end

		endcase
	end	

endmodule
