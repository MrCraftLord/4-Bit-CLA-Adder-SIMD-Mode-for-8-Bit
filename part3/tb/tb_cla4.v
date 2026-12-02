`timescale 1ns / 1ps

module tb_cla4;

    reg        clk;
    reg        rst_n;
    reg  [3:0] a;
    reg  [3:0] b;
    reg        c0;
    wire [3:0] s;
    wire       c4;

    integer i_a, i_b, i_cin;
    integer total_tests;
    integer pass_count;
    integer fail_count;

    wire [4:0] expected_sum;
    assign expected_sum = a + b + c0;

    cla4 uut (
        .clk   (clk),
        .rst_n (rst_n),
        .a     (a),
        .b     (b),
        .c0    (c0),
        .s     (s),
        .c4    (c4)
    );

    always #1 clk = ~clk;

    initial begin
        clk         = 1'b0;
        rst_n       = 1'b0;
        total_tests = 0;
        pass_count  = 0;
        fail_count  = 0;
        a           = 4'b0000;
        b           = 4'b0000;
        c0          = 1'b0;

        #5;
        rst_n = 1'b1;

        for (i_cin = 0; i_cin <= 1; i_cin = i_cin + 1) begin
            for (i_a = 0; i_a < 16; i_a = i_a + 1) begin
                for (i_b = 0; i_b < 16; i_b = i_b + 1) begin
                    @(negedge clk);
                    a  = i_a[3:0];
                    b  = i_b[3:0];
                    c0 = i_cin[0];
                    @(posedge clk);
                    @(posedge clk);
                    #1;

                    total_tests = total_tests + 1;
                    if ({c4, s} === expected_sum) begin
                        pass_count = pass_count + 1;
                    end else begin
                        fail_count = fail_count + 1;
                        $display("FAIL: A=%0h B=%0h C0=%0b | Exp={%0b} Got={%0b}", a, b, c0, expected_sum, {c4, s});
                    end
                end
            end
        end

        #4;
        $display("TEST RESULTS: Total=%0d, Passed=%0d, Failed=%0d", total_tests, pass_count, fail_count);
        $finish;
    end

endmodule
