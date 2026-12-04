`timescale 1ns / 1ps

module tb_template;
    // Entradas como reg
    reg clk;
    reg rst;
    reg [1:0] entrada;

    // Salidas como wire
    wire salida;

    // Instanciar el módulo bajo prueba (UUT)
    mi_modulo uut (
        .clk(clk),
        .rst(rst),
        .a(entrada[0]),
        .b(entrada[1]),
        .y(salida)
    );

    // Generador de Reloj (10ns de periodo -> 100 MHz)
    always #5 clk = ~clk;

    // Secuencia de estímulos
    initial begin
        // Inicializar señales
        clk = 0;
        rst = 1;
        entrada = 2'b00;

        #20;
        rst = 0; // Liberar reset

        #20 entrada = 2'b01;
        #20 entrada = 2'b10;
        #20 entrada = 2'b11;
        
        #50;
        $finish; // Terminar simulación
    end
endmodule
