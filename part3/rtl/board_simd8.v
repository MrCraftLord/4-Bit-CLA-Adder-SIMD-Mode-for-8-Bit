`timescale 1ns / 1ps

module board_simd8 (
    input  wire        clk,
    input  wire [15:0] sw,
    input  wire [3:0]  btn,
    output wire [9:0]  led,
    output wire [3:0]  servo
);
    reg [19:0] db_cnt0 = 20'd0, db_cnt2 = 20'd0, db_cnt3 = 20'd0;
    reg        b0_sync = 1'b0, b0_prev = 1'b0;
    reg        b2_sync = 1'b0, b2_prev = 1'b0;
    reg        b3_sync = 1'b0, b3_prev = 1'b0;

    reg [1:0]  freq_sel   = 2'd0;
    reg [15:0] div_cnt    = 16'd0;
    reg        clk_div    = 1'b0;
    reg        clk_div_d  = 1'b0;

    reg        cin_manual = 1'b0;
    reg        cin_auto   = 1'b0;
    reg        cin_auto_v = 1'b0;

    wire [15:0] half_period = (freq_sel == 2'd0) ? 16'd49999 :
                              (freq_sel == 2'd1) ? 16'd4999  :
                              (freq_sel == 2'd2) ? 16'd499   :
                                                   16'd49;

    always @(posedge clk) begin
        if (btn[0] == b0_sync) begin
            db_cnt0 <= 20'd0;
        end else begin
            db_cnt0 <= db_cnt0 + 20'd1;
            if (&db_cnt0) b0_sync <= btn[0];
        end
        b0_prev <= b0_sync;

        if (btn[2] == b2_sync) begin
            db_cnt2 <= 20'd0;
        end else begin
            db_cnt2 <= db_cnt2 + 20'd1;
            if (&db_cnt2) b2_sync <= btn[2];
        end
        b2_prev <= b2_sync;

        if (btn[3] == b3_sync) begin
            db_cnt3 <= 20'd0;
        end else begin
            db_cnt3 <= db_cnt3 + 20'd1;
            if (&db_cnt3) b3_sync <= btn[3];
        end
        b3_prev <= b3_sync;

        if (b0_sync & ~b0_prev) cin_manual <= ~cin_manual;
        if (b2_sync & ~b2_prev) cin_auto   <= ~cin_auto;
        if (b3_sync & ~b3_prev) freq_sel   <= freq_sel + 2'd1;

        clk_div_d <= clk_div;
        if (div_cnt >= half_period) begin
            div_cnt <= 16'd0;
            clk_div <= ~clk_div;
        end else begin
            div_cnt <= div_cnt + 16'd1;
        end

        if (~clk_div_d & clk_div) begin
            cin_auto_v <= ~cin_auto_v;
        end
    end

    wire       cin_w = cin_auto ? cin_auto_v : cin_manual;
    wire [7:0] s_w;
    wire       c4_lower_w;
    wire       cout_w;

    simd8 u_dut (
        .clk       (clk_div),
        .rst_n     (1'b1),
        .a         (sw[7:0]),
        .b         (sw[15:8]),
        .c0        (cin_w),
        .simd_mode (btn[1]),
        .s         (s_w),
        .c4_lower  (c4_lower_w),
        .cout      (cout_w)
    );

    assign led[7:0] = s_w;
    assign led[8]   = c4_lower_w;
    assign led[9]   = cout_w;
    assign servo[0] = s_w[3];
    assign servo[1] = cout_w;
    assign servo[2] = clk_div;
    assign servo[3] = cin_w;
endmodule
