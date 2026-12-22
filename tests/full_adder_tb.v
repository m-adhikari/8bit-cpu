`timescale 1ns/1ps
module full_adder_tb;
    reg a, b, cin;
    wire s, c;
    integer i;
    reg [1:0] expected;
    full_adder dut(a,b,cin,s,c);
    initial begin
        for (i=0; i<8; i=i+1) begin
            {a,b,cin} = i;
            expected = {1'b0,a} + {1'b0,b} + cin;
            #1;
        if ({c,s} !== expected) $fatal(1, "Truth table mismatch");
        end
        $display("PASS: full_adder");
        $finish;
    end
endmodule
