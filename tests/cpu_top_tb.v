`timescale 1ns/1ps

module cpu_top_tb;
    reg clk = 0;
    reg rst = 1;
    wire [7:0] result;
    wire [7:0] status_flags;

    cpu_top dut (
        .clk(clk),
        .rst(rst),
        .result(result),
        .status_flags(status_flags)
    );

    initial begin
        $dumpfile("cpu.vcd");
        $dumpvars(0, cpu_top_tb);
    end

    always #5 clk = ~clk;

    initial begin
        @(negedge clk);
        rst = 0;
        repeat (4) @(negedge clk);

        $display("PC=%0d R3=%0d Z=%b",
                 dut.pc, dut.core.dp.rf.registers[3], status_flags[2]);

        if (dut.pc !== 8'd4 ||
            dut.core.dp.rf.registers[3] !== 8'd17 ||
            status_flags[2] !== 1'b1)
            $fatal(1, "CPU smoke test failed");

        $display("PASS: CPU fetched and executed all four ROM instructions.");
        $finish;
    end
endmodule
