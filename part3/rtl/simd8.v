`timescale 1ns / 1ps

module simd8 (
    input  wire       clk,
    input  wire       rst_n,
    input  wire [7:0] a,
    input  wire [7:0] b,
    input  wire       c0,
    input  wire       simd_mode,
    output reg  [7:0] s,
    output reg        c4_lower,
    output reg        cout
);

    reg [7:0] qa;
    reg [7:0] qb;
    reg       qc0;
    reg       qmode;

    reg [7:0] p;
    reg [7:0] g;
    reg [4:0] c_low;
    reg [4:0] c_high;
    reg       cin_upper;
    reg [7:0] comb_s;
    reg       comb_c4_lower;
    reg       comb_cout;

    always @(*) begin
        p = qa ^ qb;
        g = qa & qb;

        c_low[0] = qc0;
        c_low[1] = g[0] | (p[0] & c_low[0]);
        c_low[2] = g[1] | (p[1] & g[0]) | (p[1] & p[0] & c_low[0]);
        c_low[3] = g[2] | (p[2] & g[1]) | (p[2] & p[1] & g[0]) | (p[2] & p[1] & p[0] & c_low[0]);
        c_low[4] = g[3] | (p[3] & g[2]) | (p[3] & p[2] & g[1]) | (p[3] & p[2] & p[1] & g[0]) | (p[3] & p[2] & p[1] & p[0] & c_low[0]);

        cin_upper = qmode ? 1'b0 : c_low[4];

        c_high[0] = cin_upper;
        c_high[1] = g[4] | (p[4] & c_high[0]);
        c_high[2] = g[5] | (p[5] & g[4]) | (p[5] & p[4] & c_high[0]);
        c_high[3] = g[6] | (p[6] & g[5]) | (p[6] & p[5] & g[4]) | (p[6] & p[5] & p[4] & c_high[0]);
        c_high[4] = g[7] | (p[7] & g[6]) | (p[7] & p[6] & g[5]) | (p[7] & p[6] & p[5] & g[4]) | (p[7] & p[6] & p[5] & p[4] & c_high[0]);

        comb_s[3:0]   = p[3:0] ^ c_low[3:0];
        comb_s[7:4]   = p[7:4] ^ c_high[3:0];
        comb_c4_lower = c_low[4];
        comb_cout     = c_high[4];
    end

    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            qa       <= 8'b0;
            qb       <= 8'b0;
            qc0      <= 1'b0;
            qmode    <= 1'b0;
            s        <= 8'b0;
            c4_lower <= 1'b0;
            cout     <= 1'b0;
        end else begin
            qa       <= a;
            qb       <= b;
            qc0      <= c0;
            qmode    <= simd_mode;
            s        <= comb_s;
            c4_lower <= comb_c4_lower;
            cout     <= comb_cout;
        end
    end

endmodule
