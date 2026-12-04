#!/usr/bin/env bash

# Salir inmediatamente si ocurre algún error
set -e

echo "==> Creando estructura de directorios para FPGAs..."
mkdir -p rtl sim constraints

echo "==> Creando archivos en 'rtl/' con sus códigos base..."

# 1. Divisor de frecuencia
cat << 'EOF' > rtl/clk_divider.v
module clk_divider #(
    parameter DIVISOR = 28'd50_000_000
)(
    input wire clk_in,
    input wire rst,
    output reg clk_out
);
    reg [27:0] contador = 0;

    always @(posedge clk_in or posedge rst) begin
        if (rst) begin
            contador <= 0;
            clk_out  <= 0;
        end else if (contador == DIVISOR - 1) begin
            contador <= 0;
            clk_out  <= ~clk_out;
        end else begin
            contador <= contador + 1;
        end
    end
endmodule
EOF

# 2. Antirrebote
cat << 'EOF' > rtl/debouncer.v
module debouncer (
    input wire clk,
    input wire btn_in,
    output reg btn_out
);
    reg [3:0] shift_reg;

    always @(posedge clk) begin
        shift_reg <= {shift_reg[2:0], btn_in};
        if (shift_reg == 4'b1111)
            btn_out <= 1'b1;
        else if (shift_reg == 4'b0000)
            btn_out <= 1'b0;
    end
endmodule
EOF

# 3. Detector de flanco
cat << 'EOF' > rtl/edge_detector.v
module edge_detector (
    input wire clk,
    input wire signal_in,
    output wire pulse_out
);
    reg signal_dly;

    always @(posedge clk) begin
        signal_dly <= signal_in;
    end

    assign pulse_out = signal_in && !signal_dly;
endmodule
EOF

# 4. Decodificador 7 segmentos
cat << 'EOF' > rtl/bin_to_7seg.v
module bin_to_7seg (
    input wire [3:0] data,
    output reg [6:0] seg
);
    always @(*) begin
        case (data)
            4'h0: seg = 7'b1000000;
            4'h1: seg = 7'b1111001;
            4'h2: seg = 7'b0100100;
            4'h3: seg = 7'b0110000;
            4'h4: seg = 7'b0011001;
            4'h5: seg = 7'b0010010;
            4'h6: seg = 7'b0000010;
            4'h7: seg = 7'b1111000;
            4'h8: seg = 7'b0000000;
            4'h9: seg = 7'b0010000;
            default: seg = 7'b1111111;
        endcase
    end
endmodule
EOF

# 5. Flip-Flops (D, T, JK, SR)
cat << 'EOF' > rtl/flip_flops.v
module flip_flops (
    input wire clk,
    input wire rst,
    input wire d, t, j, k, s, r,
    output reg q_d,
    output reg q_t,
    output reg q_jk,
    output reg q_sr
);
    always @(posedge clk or posedge rst) begin
        if (rst) q_d <= 1'b0;
        else     q_d <= d;
    end

    always @(posedge clk or posedge rst) begin
        if (rst) q_t <= 1'b0;
        else if (t) q_t <= ~q_t;
    end

    always @(posedge clk or posedge rst) begin
        if (rst) q_jk <= 1'b0;
        else begin
            case ({j, k})
                2'b00: q_jk <= q_jk;
                2'b01: q_jk <= 1'b0;
                2'b10: q_jk <= 1'b1;
                2'b11: q_jk <= ~q_jk;
            endcase
        end
    end

    always @(posedge clk or posedge rst) begin
        if (rst) q_sr <= 1'b0;
        else begin
            case ({s, r})
                2'b00: q_sr <= q_sr;
                2'b01: q_sr <= 1'b0;
                2'b10: q_sr <= 1'b1;
                2'b11: q_sr <= 1'bx;
            endcase
        end
    end
endmodule
EOF

# 6. Contador parametrizable
cat << 'EOF' > rtl/contador.v
module contador #(
    parameter WIDTH = 4
)(
    input wire clk,
    input wire rst,
    input wire en,
    input wire up_down,
    output reg [WIDTH-1:0] q
);
    always @(posedge clk or posedge rst) begin
        if (rst)
            q <= {WIDTH{1'b0}};
        else if (en) begin
            if (up_down)
                q <= q + 1'b1;
            else
                q <= q - 1'b1;
        end
    end
endmodule
EOF

# 7. Registro de desplazamiento
cat << 'EOF' > rtl/shift_register.v
module shift_register #(
    parameter WIDTH = 8
)(
    input wire clk,
    input wire rst,
    input wire shift_en,
    input wire serial_in,
    output reg [WIDTH-1:0] data_out
);
    always @(posedge clk or posedge rst) begin
        if (rst)
            data_out <= {WIDTH{1'b0}};
        else if (shift_en)
            data_out <= {data_out[WIDTH-2:0], serial_in};
    end
endmodule
EOF

echo "==> Creando archivos base en 'sim/' y 'constraints/'..."

cat << 'EOF' > sim/tb_template.v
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
EOF

touch constraints/basys3_master.xdc

if [ ! -f "README.md" ]; then
    echo "# Proyecto FPGA (Vivado / Verilog)" > README.md
    echo "" >> README.md
    echo "Repositorio estructurado con bloques base para diseño digital." >> README.md
fi

echo "==> ¡Todos los archivos RTL y de simulación han sido generados con éxito!"
ls -R
