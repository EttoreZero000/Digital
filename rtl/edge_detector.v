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
