`timescale 1ns/1ps
module ripple_adder_tb;
    reg [7:0] a,b;
    reg mode;
    wire [7:0] s;
    wire c;
    integer i,j,k;
    reg [8:0] expected;
    ripple_adder dut(a,b,mode,s,c);
    initial begin
        for (k=0; k<2; k=k+1)
            for (i=0; i<256; i=i+1)
                for (j=0; j<256; j=j+1) begin
                    a=i; b=j; mode=k;
                    expected=i+j+k;
                    #1;
                    if ({c,s} !== expected) $fatal(1, "Arithmetic or carry mismatch");
                end
        $display("PASS: ripple_adder");
        $finish;
    end
endmodule
