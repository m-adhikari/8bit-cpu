`timescale 1ns/1ps
module control_unit_tb;
    reg [4:0] opcode;
    wire [2:0] alu_op;
    wire alu_src,reg_we,wb_sel,flags_we;
    reg [6:0] expected;
    integer i;
    control_unit dut(opcode,alu_op,alu_src,reg_we,wb_sel,flags_we);
    initial begin
        for(i=0;i<32;i=i+1) begin
            opcode=i;
            case (i)
                1,2,3,4,5: expected={i[2:0],4'b0101};
                11: expected={3'b000,4'b0110};
                12: expected={3'b001,4'b1101};
                13: expected={3'b010,4'b1101};
                14: expected={3'b010,4'b0001};
                default: expected=0;
            endcase
            #1;
            if ({alu_op,alu_src,reg_we,wb_sel,flags_we} !== expected)
                $fatal(1,"Control mismatch for opcode %h",opcode);
        end
        $display("PASS: control_unit");
        $finish;
    end
endmodule
