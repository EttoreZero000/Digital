module edge_detector (
    input wire clk,
    input wire signal_in,
    output wire pulse_out
);
    reg signal_dly;

    always @(posedge clk) begin
        signal_dly <= signal_in;
    end

    // Detecta el flanco de subida (cuando pasa de 0 a 1)
    assign pulse_out = signal_in && !signal_dly;
endmodule