`timescale 1ns/1ps
module program_counter_tb;
    reg clk=0, rst=1;
    always #5 clk=~clk;
    wire [7:0] pc;
    integer i;
    program_counter dut(clk,rst,pc);
    initial begin
        @(negedge clk);
        if (pc !== 0) $fatal(1, "Reset failed");
        rst=0;
        for(i=1;i<=256;i=i+1) begin
            @(negedge clk);
            if(pc !== i[7:0]) $fatal(1,"Increment or wrap failed at %0d",i);
        end
        $display("PASS: program_counter");
        $finish;
    end
endmodule
