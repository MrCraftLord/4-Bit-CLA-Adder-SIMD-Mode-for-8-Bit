`timescale 1ns / 1ps

module cla4 (
    input  wire       clk,
    input  wire       rst_n,
    input  wire [3:0] a,
    input  wire [3:0] b,
    input  wire       c0,
    output reg  [3:0] s,
    output reg        c4
);

    reg [3:0] qa;
    reg [3:0] qb;
    reg       qc0;

    reg [3:0] p;
    reg [3:0] g;
    reg [4:0] c;
    reg [3:0] comb_s;
    reg       comb_c4;

    always @(*) begin
        p = qa ^ qb;
        g = qa & qb;

        c[0] = qc0;
        c[1] = g[0] | (p[0] & c[0]);
        c[2] = g[1] | (p[1] & g[0]) | (p[1] & p[0] & c[0]);
        c[3] = g[2] | (p[2] & g[1]) | (p[2] & p[1] & g[0]) | (p[2] & p[1] & p[0] & c[0]);
        c[4] = g[3] | (p[3] & g[2]) | (p[3] & p[2] & g[1]) | (p[3] & p[2] & p[1] & g[0]) | (p[3] & p[2] & p[1] & p[0] & c[0]);

        comb_s  = p ^ c[3:0];
        comb_c4 = c[4];
    end

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            qa  <= 4'b0;
            qb  <= 4'b0;
            qc0 <= 1'b0;
            s   <= 4'b0;
            c4  <= 1'b0;
        end else begin
            qa  <= a;
            qb  <= b;
            qc0 <= c0;
            s   <= comb_s;
            c4  <= comb_c4;
        end
    end

endmodule
