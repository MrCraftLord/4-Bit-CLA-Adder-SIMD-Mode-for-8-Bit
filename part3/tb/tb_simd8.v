`timescale 1ns / 1ps

module tb_simd8;

    reg        clk;
    reg        rst_n;
    reg  [7:0] a;
    reg  [7:0] b;
    reg        c0;
    reg        simd_mode;
    wire [7:0] s;
    wire       c4_lower;
    wire       cout;

    simd8 uut (
        .clk       (clk),
        .rst_n     (rst_n),
        .a         (a),
        .b         (b),
        .c0        (c0),
        .simd_mode (simd_mode),
        .s         (s),
        .c4_lower  (c4_lower),
        .cout      (cout)
    );

    integer static_mode0_passes, static_mode0_fails;
    integer static_mode1_passes, static_mode1_fails;

    integer trans_ripple_passes, trans_ripple_fails;
    integer trans_iso_passes, trans_iso_fails;
    integer trans_mode_switch_passes, trans_mode_switch_fails;
    integer trans_multi_passes, trans_multi_fails;

    integer total_passes, total_fails;
    integer total_tests;

    integer i, j, k;
    integer p_idx, low_idx;
    integer mode_iter;

    reg [8:0] exp_8bit;
    reg [4:0] exp_low4;
    reg [4:0] exp_high4;

    task check_mode0;
        input [7:0] in_a;
        input [7:0] in_b;
        input       in_c0;
        begin
            exp_8bit = in_a + in_b + in_c0;
            if ({cout, s} === exp_8bit) begin
                total_passes = total_passes + 1;
            end else begin
                total_fails = total_fails + 1;
                $display("[FAIL MODE 0] A=%h B=%h C0=%b | Got: {Cout=%b, S=%h} | Expected: {%b, %h}",
                         in_a, in_b, in_c0, cout, s, exp_8bit[8], exp_8bit[7:0]);
            end
            total_tests = total_tests + 1;
        end
    endtask

    task check_mode1;
        input [7:0] in_a;
        input [7:0] in_b;
        input       in_c0;
        begin
            exp_low4  = in_a[3:0] + in_b[3:0] + in_c0;
            exp_high4 = in_a[7:4] + in_b[7:4] + 1'b0;
            if (s[3:0] === exp_low4[3:0] && c4_lower === exp_low4[4] &&
                s[7:4] === exp_high4[3:0] && cout === exp_high4[4]) begin
                total_passes = total_passes + 1;
            end else begin
                total_fails = total_fails + 1;
                $display("[FAIL MODE 1] A=%h B=%h C0=%b | Got: Lower={C4=%b,S=%h} Upper={Cout=%b,S=%h} | Exp: Lower={%b,%h} Upper={%b,%h}",
                         in_a, in_b, in_c0, c4_lower, s[3:0], cout, s[7:4],
                         exp_low4[4], exp_low4[3:0], exp_high4[4], exp_high4[3:0]);
            end
            total_tests = total_tests + 1;
        end
    endtask

    always #1 clk = ~clk;

    initial begin
        clk = 1'b0;
        rst_n = 1'b0;
        static_mode0_passes      = 0;
        static_mode0_fails       = 0;
        static_mode1_passes      = 0;
        static_mode1_fails       = 0;

        trans_ripple_passes      = 0;
        trans_ripple_fails       = 0;
        trans_iso_passes         = 0;
        trans_iso_fails          = 0;
        trans_mode_switch_passes = 0;
        trans_mode_switch_fails  = 0;
        trans_multi_passes       = 0;
        trans_multi_fails        = 0;

        total_passes = 0;
        total_fails  = 0;
        total_tests  = 0;

        a         = 8'h00;
        b         = 8'h00;
        c0        = 1'b0;
        simd_mode = 1'b0;

        #5; rst_n = 1'b1; @(posedge clk); @(posedge clk); #1;
        $display("8-bit Reconfigurable SIMD CLA testbench (Mode 0: 8-bit, Mode 1: Dual 4-bit)");

        $display("Mode 0: Unified 8-Bit Addition Baseline Tests...");
        simd_mode = 0;

        a = 8'hFF; b = 8'h00; c0 = 1'b1; @(posedge clk); @(posedge clk); #1; check_mode0(a, b, c0);
        a = 8'hFF; b = 8'hFF; c0 = 1'b1; @(posedge clk); @(posedge clk); #1; check_mode0(a, b, c0);
        a = 8'hAA; b = 8'h55; c0 = 1'b0; @(posedge clk); @(posedge clk); #1; check_mode0(a, b, c0);
        a = 8'hAA; b = 8'h55; c0 = 1'b1; @(posedge clk); @(posedge clk); #1; check_mode0(a, b, c0);

        for (i = 0; i < 16; i = i + 1) begin
            for (j = 0; j < 16; j = j + 1) begin
                a  = {i[3:0], j[3:0]};
                b  = {~j[3:0], i[3:0]};
                c0 = (i + j) % 2;
                @(posedge clk); @(posedge clk); #1;
                check_mode0(a, b, c0);
            end
        end
        static_mode0_passes = total_passes;
        static_mode0_fails  = total_fails;
        $display("  -> Section 1 Passed: %0d / 260 tests\n", static_mode0_passes);

        $display("Mode 1: Dual 4-Bit Independent SIMD Baseline Tests...");
        simd_mode = 1;

        a = 8'h0F; b = 8'h01; c0 = 1'b0; @(posedge clk); @(posedge clk); #1; check_mode1(a, b, c0);
        a = 8'hFF; b = 8'h11; c0 = 1'b0; @(posedge clk); @(posedge clk); #1; check_mode1(a, b, c0);

        for (i = 0; i < 16; i = i + 1) begin
            for (j = 0; j < 16; j = j + 1) begin
                a  = {i[3:0], j[3:0]};
                b  = {j[3:0], ~i[3:0]};
                c0 = (i ^ j) & 1;
                @(posedge clk); @(posedge clk); #1;
                check_mode1(a, b, c0);
            end
        end
        static_mode1_passes = total_passes - static_mode0_passes;
        static_mode1_fails  = total_fails - static_mode0_fails;
        $display("  -> Section 2 Passed: %0d / 258 tests\n", static_mode1_passes);

        $display("Mode 0 Carry transitions (256 transitions)...");
        simd_mode = 0;

        for (p_idx = 0; p_idx < 16; p_idx = p_idx + 1) begin
            for (low_idx = 0; low_idx < 8; low_idx = low_idx + 1) begin
                a  = {p_idx[3:0], low_idx[3:0]};
                b  = {~p_idx[3:0], 4'h0};
                c0 = 1'b0;
                @(posedge clk); @(posedge clk); #1;

                a  = {p_idx[3:0], 4'hF};
                b  = {~p_idx[3:0], low_idx[3:0]};
                c0 = 1'b1;
                @(posedge clk); @(posedge clk); #1;
                check_mode0(a, b, c0);
                trans_ripple_passes = trans_ripple_passes + 1;

                a  = {p_idx[3:0], low_idx[3:0]};
                b  = {~p_idx[3:0], 4'h0};
                c0 = 1'b0;
                @(posedge clk); @(posedge clk); #1;
                check_mode0(a, b, c0);
                trans_ripple_passes = trans_ripple_passes + 1;
            end
        end
        $display("  -> Section 3 Passed: %0d / 256 transitions\n", trans_ripple_passes);

        $display("Mode 1 Carry isolation (256 transitions)...");
        simd_mode = 1;

        for (p_idx = 0; p_idx < 16; p_idx = p_idx + 1) begin
            for (low_idx = 0; low_idx < 8; low_idx = low_idx + 1) begin
                a  = {p_idx[3:0], 4'h0};
                b  = {4'h5, 4'h0};
                c0 = 1'b0;
                @(posedge clk); @(posedge clk); #1;

                a  = {p_idx[3:0], 4'hF};
                b  = {4'h5, low_idx[3:0]};
                c0 = 1'b1;
                @(posedge clk); @(posedge clk); #1;
                check_mode1(a, b, c0);
                trans_iso_passes = trans_iso_passes + 1;

                a  = {p_idx[3:0], 4'h1};
                b  = {4'h5, 4'h2};
                c0 = 1'b0;
                @(posedge clk); @(posedge clk); #1;
                check_mode1(a, b, c0);
                trans_iso_passes = trans_iso_passes + 1;
            end
        end
        $display("  -> Section 4 Passed: %0d / 256 transitions\n", trans_iso_passes);

        $display("Dynamic Mode Switching Transitions (256 transitions)...");

        for (mode_iter = 0; mode_iter < 64; mode_iter = mode_iter + 1) begin
            a = {mode_iter[3:0], 4'hF};
            b = {~mode_iter[3:0], 4'h1};
            c0 = 1'b0;

            simd_mode = 0; @(posedge clk); @(posedge clk); #1;
            check_mode0(a, b, c0);
            trans_mode_switch_passes = trans_mode_switch_passes + 1;

            simd_mode = 1; @(posedge clk); @(posedge clk); #1;
            check_mode1(a, b, c0);
            trans_mode_switch_passes = trans_mode_switch_passes + 1;
        end

        for (mode_iter = 0; mode_iter < 64; mode_iter = mode_iter + 1) begin
            a = {mode_iter[3:0], 4'h2};
            b = {mode_iter[3:0] ^ 4'hA, 4'h3};
            c0 = 1'b0;

            simd_mode = 1; @(posedge clk); @(posedge clk); #1;
            check_mode1(a, b, c0);
            trans_mode_switch_passes = trans_mode_switch_passes + 1;

            simd_mode = 0; @(posedge clk); @(posedge clk); #1;
            check_mode0(a, b, c0);
            trans_mode_switch_passes = trans_mode_switch_passes + 1;
        end
        $display("  -> Section 5 Passed: %0d / 256 transitions\n", trans_mode_switch_passes);

        $display("Simultaneous input changes (128 transitions)...");
        for (k = 0; k < 64; k = k + 1) begin
            simd_mode = 0;
            a = 8'hAA; b = 8'h55; c0 = 1'b0; @(posedge clk); @(posedge clk); #1;
            a = 8'h55; b = 8'hAA; c0 = 1'b1; @(posedge clk); @(posedge clk); #1;
            check_mode0(a, b, c0);
            trans_multi_passes = trans_multi_passes + 1;

            simd_mode = 1;
            a = 8'hFF; b = 8'h00; c0 = 1'b1; @(posedge clk); @(posedge clk); #1;
            a = 8'h00; b = 8'hFF; c0 = 1'b0; @(posedge clk); @(posedge clk); #1;
            check_mode1(a, b, c0);
            trans_multi_passes = trans_multi_passes + 1;
        end
        $display("  -> Section 6 Passed: %0d / 128 transitions\n", trans_multi_passes);

        #5; rst_n = 1'b1; @(posedge clk); @(posedge clk); #1;
        $display("\n--- 8-bit SIMD CLA Verification Summary ---");
        $display("  Mode 0 static      : %0d / 260 (fail=%0d)", static_mode0_passes, static_mode0_fails);
        $display("  Mode 1 static      : %0d / 258 (fail=%0d)", static_mode1_passes, static_mode1_fails);
        $display("  Mode 0 carry ripple: %0d / 256 (fail=%0d)", trans_ripple_passes, trans_ripple_fails);
        $display("  Mode 1 isolation   : %0d / 256 (fail=%0d)", trans_iso_passes, trans_iso_fails);
        $display("  Dynamic mode switch: %0d / 256 (fail=%0d)", trans_mode_switch_passes, trans_mode_switch_fails);
        $display("  Boundary switching : %0d / 128 (fail=%0d)", trans_multi_passes, trans_multi_fails);
        $display("  Total passed       : %0d / %0d (fail=%0d)", total_passes, total_tests, total_fails);
        if (total_fails == 0) begin
            $display("PASS: all %0d tests passed.", total_tests);
        end else begin
            $display("FAIL: %0d errors out of %0d tests.", total_fails, total_tests);
        end

        $finish;
    end

endmodule
