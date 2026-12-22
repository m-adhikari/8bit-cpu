`timescale 1ns/1ps
module status_register_tb;
    reg clk=0, rst=1;
    always #5 clk=~clk;
    reg we=1;
    reg [7:0] d=8'ha5;
    wire [7:0] q;
    status_register dut(clk,rst,we,d,q);
    initial begin
        @(negedge clk);
        if (q !== 0) $fatal(1, "Reset failed");
        rst=0; @(negedge clk);
        if (q !== 8'ha5) $fatal(1, "Write failed");
        we=0; d=8'hff; @(negedge clk);
        if (q !== 8'ha5) $fatal(1, "Disabled write changed state");
        $display("PASS: status_register");
        $finish;
    end
endmodule
