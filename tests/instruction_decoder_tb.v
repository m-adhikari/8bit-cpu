`timescale 1ns/1ps
module instruction_decoder_tb;
    reg [15:0] instruction;
    wire [4:0] op;
    wire [2:0] dst,a,b;
    wire [7:0] imm;
    instruction_decoder dut(instruction,op,dst,a,b,imm);
    initial begin
        instruction=16'b00001_011_001_010_11; #1;
        if ({op,dst,a,b} !== {5'd1,3'd3,3'd1,3'd2}) $fatal(1, "Register fields or reserved bits");
        instruction=16'h6ba5; #1;
        if ({op,dst,a,imm} !== {5'h0d,3'd3,3'd3,8'ha5}) $fatal(1, "SUBI source/destination or immediate");
        instruction=16'h62ff; #1;
        if ({op,dst,a,imm} !== {5'h0c,3'd2,3'd2,8'hff}) $fatal(1, "ADDI source/destination or immediate");
        instruction=16'h590a; #1;
        if ({op,dst,imm} !== {5'h0b,3'd1,8'h0a}) $fatal(1, "MOVI fields");
        $display("PASS: instruction_decoder");
        $finish;
    end
endmodule
