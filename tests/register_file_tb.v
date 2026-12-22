`timescale 1ns/1ps
module register_file_tb;
    reg clk=0, rst=1;
    always #5 clk=~clk;
    reg we=0;
    reg [2:0] wa=0,ra=0,rb=0;
    reg [7:0] wd=0;
    wire [7:0] qa,qb;
    integer i;
    register_file dut(clk,rst,we,wa,wd,ra,qa,rb,qb);
    initial begin
        @(negedge clk); rst=0;
        for(i=0;i<8;i=i+1) begin
            ra=i; rb=7-i; #1;
            if(qa !== 0 || qb !== 0) $fatal(1,"Reset failed");
        end
        @(negedge clk); we=1;
        for(i=0;i<8;i=i+1) begin
            wa=i; wd=10+i; @(negedge clk);
        end
        we=0; wd=255;
        for(i=0;i<8;i=i+1) begin
            ra=i; rb=7-i; @(negedge clk);
            if(qa !== 10+i || qb !== 17-i) $fatal(1,"Read or write isolation failed");
        end
        $display("PASS: register_file");
        $finish;
    end
endmodule
