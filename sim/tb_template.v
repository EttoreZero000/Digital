`timescale 1ns / 1ps

module tb_template;
    reg clk;
    reg rst;

    initial begin
        clk = 0;
        rst = 1;
        #20;
        rst = 0;
        #200;
        $finish;
    end

    always #5 clk = ~clk;
endmodule
