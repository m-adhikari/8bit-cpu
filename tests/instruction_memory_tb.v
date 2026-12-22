`timescale 1ns/1ps
module instruction_memory_tb;
    reg [7:0] addr;
    wire [15:0] instruction;
    reg [15:0] expected [0:3];
    integer i;
    instruction_memory dut(addr,instruction);
    initial begin
        expected[0]=16'h590a; expected[1]=16'h5a07;
        expected[2]=16'h0b28; expected[3]=16'h706c;
        for(i=0;i<256;i=i+1) begin
            addr=i; #1;
            if(instruction !== (i<4 ? expected[i] : 16'h0000))
                $fatal(1,"ROM mismatch at %0d",i);
        end
        $display("PASS: instruction_memory");
        $finish;
    end
endmodule
