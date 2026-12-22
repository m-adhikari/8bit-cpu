`timescale 1ns/1ps
module add_sub_tb;
    reg [7:0] a,b;
    reg mode;
    wire [7:0] s;
    wire c;
    integer i,j,k;
    reg [8:0] expected;
    add_sub dut(a,b,mode,s,c);
    initial begin
        for (k=0; k<2; k=k+1)
            for (i=0; i<256; i=i+1)
                for (j=0; j<256; j=j+1) begin
                    a=i; b=j; mode=k;
                    expected=mode ? (9'd256 + i - j) : (i + j);
                    #1;
                    if ({c,s} !== expected) $fatal(1, "Arithmetic or carry mismatch");
                end
        $display("PASS: add_sub");
        $finish;
    end
endmodule
