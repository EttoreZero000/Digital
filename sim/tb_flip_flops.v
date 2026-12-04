`timescale 1ns / 1ps

module tb_flip_flops;
    reg clk;
    reg rst;
    reg d, t, j, k, s, r;
    wire q_d, q_t, q_jk, q_sr;

    flip_flops uut (
        .clk(clk),
        .rst(rst),
        .d(d), .t(t), .j(j), .k(k), .s(s), .r(r),
        .q_d(q_d), .q_t(q_t), .q_jk(q_jk), .q_sr(q_sr)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        rst = 1;
        d = 0; t = 0; j = 0; k = 0; s = 0; r = 0;

        #20;
        rst = 0;

        // Probar Flip-Flop D
        #10 d = 1;
        #10 d = 0;

        // Probar Flip-Flop T (toggle)
        #10 t = 1;
        #20 t = 0;

        // Probar Flip-Flop JK (Set y Toggle)
        #10 j = 1; k = 0; // Set
        #10 j = 0; k = 1; // Reset
        #10 j = 1; k = 1; // Toggle
        #20 j = 0; k = 0; // Mantener

        #50;
        $finish;
    end
endmodule
