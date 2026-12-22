`timescale 1ns/1ps
module alu_tb;
    reg [7:0] a,b;
    reg [2:0] op;
    wire [7:0] result,flags;
    alu dut(a,b,op,result,flags);
    task check;
        input [2:0] operation;
        input [7:0] lhs,rhs,value,expected_flags,mask;
        begin
            op=operation; a=lhs; b=rhs; #1;
            if (result !== value || (flags & mask) !== expected_flags)
                $fatal(1,"ALU op %0d: result=%h flags=%h",op,result,flags);
        end
    endtask;
    initial begin
        check(1,8'h7f,1,8'h80,8'h0a,8'hff);
        check(1,8'hff,1,0,8'h05,8'hff);
        check(2,17,17,0,8'h05,8'hff);
        check(2,0,1,8'hff,8'h02,8'hff);
        check(2,8'h80,1,8'h7f,8'h09,8'hff);
        check(3,8'ha5,8'h3c,8'h24,0,8'hfe);
        check(4,8'ha5,8'h3c,8'hbd,2,8'hfe);
        check(5,8'ha5,8'ha5,0,4,8'hfe);
        $display("PASS: alu");
        $finish;
    end
endmodule
