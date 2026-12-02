`timescale 1ns / 1ps

module tb_cla4_transitions;

    reg        clk;
    reg        rst_n;
    reg  [3:0] a, b;
    reg        c0;
    wire [3:0] s;
    wire       c4;

    cla4 uut (
        .clk(clk),
        .rst_n(rst_n),
        .a(a),
        .b(b),
        .c0(c0),
        .s(s),
        .c4(c4)
    );

    always #1 clk = ~clk;

    integer v1, v2;
    reg [4:0] expected;
    integer total_transitions;
    integer passed;
    integer failed;

    initial begin
        clk               = 1'b0;
        rst_n             = 1'b0;
        a                 = 4'b0;
        b                 = 4'b0;
        c0                = 1'b0;
        total_transitions = 0;
        passed            = 0;
        failed            = 0;

        #5;
        rst_n = 1'b1;

        for (v1 = 0; v1 < 512; v1 = v1 + 1) begin
            for (v2 = 0; v2 < 512; v2 = v2 + 1) begin
                @(negedge clk);
                a  = v1[8:5];
                b  = v1[4:1];
                c0 = v1[0];
                @(posedge clk);

                @(negedge clk);
                a  = v2[8:5];
                b  = v2[4:1];
                c0 = v2[0];
                @(posedge clk);
                @(posedge clk);
                #1;

                expected = a + b + c0;
                total_transitions = total_transitions + 1;

                if ({c4, s} === expected) begin
                    passed = passed + 1;
                end else begin
                    failed = failed + 1;
                    if (failed <= 10) begin
                        $display("FAIL v1=%0d -> v2=%0d: got %b_%b, expected %b",
                                 v1, v2, c4, s, expected);
                    end
                end
            end
        end

        $display("EXHAUSTIVE 262K TRANSITIONS: Total=%0d, Passed=%0d, Failed=%0d",
                 total_transitions, passed, failed);
        if (failed != 0) $fatal(1, "Exhaustive 262k transition check failed");
        $finish;
    end

endmodule
