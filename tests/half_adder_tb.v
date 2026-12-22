`timescale 1ns/1ps
module half_adder_tb;
    reg a, b;
    wire s, c;
    integer i;
    reg [1:0] expected;
    half_adder dut(a,b,s,c);
    initial begin
        for (i=0; i<4; i=i+1) begin
            {a,b} = i;
            expected = {1'b0,a} + {1'b0,b};
            #1;
        if ({c,s} !== expected) $fatal(1, "Truth table mismatch");
        end
        $display("PASS: half_adder");
        $finish;
    end
endmodule
