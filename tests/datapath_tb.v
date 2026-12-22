`timescale 1ns/1ps
module datapath_tb;
    reg clk=0, rst=1;
    always #5 clk=~clk;
    reg we=0,src=0,wb=0,fw=0;
    reg [2:0] a=0,b=0,d=0,op=0;
    reg [7:0] imm=0;
    wire [7:0] result,flags;
    datapath dut(clk,rst,we,a,b,d,op,src,imm,wb,fw,result,flags);
    initial begin
        @(negedge clk); rst=0;
        d=1; imm=8'd10; wb=1; we=1; @(negedge clk);
        a=1; d=2; imm=8'd7; wb=0; src=1; op=1; @(negedge clk);
        a=2; b=2; src=0; op=2; fw=1; we=0; d=2; @(negedge clk);
        if (dut.read_data_a !== 8'd17 || flags !== 8'h05) $fatal(1, "Write-back or flag capture failed");
        fw=0; op=1; @(negedge clk);
        if (flags !== 8'h05) $fatal(1, "Disabled flag write changed stored flags");
        $display("PASS: datapath");
        $finish;
    end
endmodule
