`timescale 1ns / 1ps

module tb_contador;
    reg clk;
    reg rst;
    reg en;
    reg up_down;
    wire [3:0] q;

    contador #(.WIDTH(4)) uut (
        .clk(clk),
        .rst(rst),
        .en(en),
        .up_down(up_down),
        .q(q)
    );

    always #5 clk = ~clk;

    initial begin
        clk = 0;
        rst = 1;
        en = 0;
        up_down = 1; // Ascendente

        #20;
        rst = 0;
        en = 1;      // Habilitar conteo

        #100;
        up_down = 0; // Cambiar a descendente

        #100;
        en = 0;      // Pausar conteo
        #30;
        en = 1;

        #50;
        $finish;
    end
endmodule
