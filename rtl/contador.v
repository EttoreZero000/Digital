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
