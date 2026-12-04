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
