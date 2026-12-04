#!/usr/bin/env bash
set -e

echo "==> Generando Testbenches en la carpeta 'sim/'..."

# 1. Testbench para el Divisor de Frecuencia (con un divisor pequeño para simular rápido)
cat << 'EOF' > sim/tb_clk_divider.v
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
EOF

# 2. Testbench para el Contador Parametrizable
cat << 'EOF' > sim/tb_contador.v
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
EOF

# 3. Testbench para el Decodificador de 7 Segmentos
cat << 'EOF' > sim/tb_bin_to_7seg.v
`timescale 1ns / 1ps

module tb_bin_to_7seg;
    reg [3:0] data;
    wire [6:0] seg;

    bin_to_7seg uut (
        .data(data),
        .seg(seg)
    );

    integer i;

    initial begin
        data = 4'h0;
        
        // Probar todos los valores del 0 al 15 automáticamente
        for (i = 0; i < 16; i = i + 1) begin
            data = i;
            #10;
        end

        $finish;
    end
endmodule
EOF

# 4. Testbench para los Flip-Flops (D, T, JK, SR)
cat << 'EOF' > sim/tb_flip_flops.v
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
EOF

echo "==> ¡Todos los Testbenches han sido creados en 'sim/' con éxito!"
ls -R sim/
