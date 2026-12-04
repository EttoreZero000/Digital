`timescale 1ns / 1ps

module tb_clk_divider;
    reg clk_in;
    reg rst;
    wire clk_out;

    // Instanciar el divisor con un parámetro pequeño para que la simulación no tarde horas
    clk_divider #(
        .DIVISOR(28'd5)
    ) uut (
        .clk_in(clk_in),
        .rst(rst),
        .clk_out(clk_out)
    );

    // Generador de reloj de 10ns (100 MHz)
    always #5 clk_in = ~clk_in;

    initial begin
        clk_in = 0;
        rst = 1;
        #20;
        rst = 0;
        
        #200; // Dejar correr la simulación para ver los cambios de clk_out
        $finish;
    end
endmodule
