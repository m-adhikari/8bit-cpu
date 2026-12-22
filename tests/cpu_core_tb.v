`timescale 1ns/1ps
module cpu_core_tb;
    reg clk=0, rst=1;
    always #5 clk=~clk;
    reg [15:0] instruction=0;
    wire [7:0] result,flags;
    cpu_core dut(clk,rst,instruction,result,flags);
    initial begin
        @(negedge clk); rst=0;
        instruction=16'h590a; @(negedge clk);
        instruction=16'h6107; @(negedge clk);
        instruction=16'h6905; @(negedge clk);
        instruction=16'h7024; @(negedge clk);
        if (dut.dp.read_data_a !== 8'd12 || flags !== 8'h05) $fatal(1, "Encoded immediate arithmetic or CMP failed");
        $display("PASS: cpu_core");
        $finish;
    end
endmodule
