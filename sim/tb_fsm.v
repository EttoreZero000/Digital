`timescale 1ns / 1ps

module tb_fsm;
    // Entradas declaradas como reg
    reg clk;
    reg rst;
    reg a;
    reg b;

    // Salidas declaradas como wire
    wire motor_on;
    wire alarma;

    // Instanciar la FSM (Unidad bajo prueba - UUT)
    controlador_moore_ab uut (
        .clk(clk),
        .rst(rst),
        .a(a),
        .b(b),
        .motor_on(motor_on),
        .alarma(alarma)
    );

    // Generador de Reloj: Período de 10ns (100 MHz)
    always #5 clk = ~clk;

    // Secuencia de estímulos de prueba
    initial begin
        // 1. Estado inicial
        clk = 0;
        rst = 1;
        a = 0;
        b = 0;

        // 2. Liberar el reset después de 20ns
        #20;
        rst = 0;

        // 3. Probar transición de REPOSO a OPERANDO (a=1, b=0)
        #20;
        a = 1; 
        b = 0;

        // 4. Mantener operando unos ciclos
        #40;

        // 5. Forzar una entrada de emergencia (b=1)
        b = 1;

        // 6. Quedarse en emergencia un momento y quitar entradas para salir (a=0, b=0)
        #30;
        a = 0;
        b = 0;

        // 7. Volver a operar y probar combinaciones con el case interno
        #40;
        a = 1; 
        b = 0;
        #30;
        a = 0; 
        b = 0; // Debe volver a reposo

        // 8. Terminar la simulación
        #50;
        $finish;
    end

endmodule
