module clk_divider #(
    parameter DIVISOR = 28'd50_000_000 // Para pasar de 100MHz a 1Hz (cambio cada 0.5s)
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