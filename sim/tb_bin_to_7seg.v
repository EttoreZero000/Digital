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
