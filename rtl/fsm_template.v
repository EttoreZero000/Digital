module controlador_moore_ab (
    input wire clk,
    input wire rst,
    input wire a,            // Entrada 1 (ej. botón o sensor de inicio)
    input wire b,            // Entrada 2 (ej. sensor de límite)
    output reg motor_on,     // Salida 1
    output reg alarma        // Salida 2
);

    // 1. Definición de estados
    localparam S_REPOSO     = 2'b00;
    localparam S_OPERANDO   = 2'b01;
    localparam S_EMERGENCIA = 2'b10;

    reg [1:0] estado_actual, estado_siguiente;

    // 2. Bloque 1: Registro de Estado (Síncrono)
    always @(posedge clk or posedge rst) begin
        if (rst)
            estado_actual <= S_REPOSO;
        else
            estado_actual <= estado_siguiente;
    end

    // 3. Bloque 2: Lógica de Siguiente Estado (Evaluando 'a' y 'b')
    always @(*) begin
        estado_siguiente = estado_actual;

        case (estado_actual)
            S_REPOSO: begin
                // Opción 1: Usar operadores lógicos (AND / OR / NOT)
                if (a && !b)
                    estado_siguiente = S_OPERANDO;
                else if (b)
                    estado_siguiente = S_EMERGENCIA;
            end

            S_OPERANDO: begin
                // Opción 2: Concatenar {a, b} para evaluar combinaciones exactas
                case ({a, b})
                    2'b00: estado_siguiente = S_REPOSO;     // a=0, b=0: apagar
                    2'b10: estado_siguiente = S_OPERANDO;   // a=1, b=0: seguir operando
                    2'b01,
                    2'b11: estado_siguiente = S_EMERGENCIA; // Si b=1: emergencia
                endcase
            end

            S_EMERGENCIA: begin
                // Solo sale de emergencia si ambas entradas vuelven a 0
                if (!a && !b)
                    estado_siguiente = S_REPOSO;
            end

            default: estado_siguiente = S_REPOSO;
        endcase
    end

    // 4. Bloque 3: Lógica de Salida (Moore: depende SOLO del estado_actual)
    always @(*) begin
        motor_on = 1'b0;
        alarma   = 1'b0;

        case (estado_actual)
            S_REPOSO: begin
                motor_on = 1'b0;
                alarma   = 1'b0;
            end
            S_OPERANDO: begin
                motor_on = 1'b1;
                alarma   = 1'b0;
            end
            S_EMERGENCIA: begin
                motor_on = 1'b0;
                alarma   = 1'b1;
            end
        endcase
    end

endmodule