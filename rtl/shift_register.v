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
