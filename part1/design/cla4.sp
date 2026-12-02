.include "cells.sp"

.subckt cla4 a0 b0 a1 b1 a2 b2 a3 b3 c0 clk s0 s1 s2 s3 c4 vdd vss
Xn0_t2 vdd vss n0_t2/a n0_t2/b n0_t2/y nor2
Xn0_g20_gate vdd vss n0_c3_gate/a n0_t2/y n0_g10_inv/y n0_g2/y oai
Xdff_s3 dff_s3/d clk s3 vdd vss dff_output
Xn0_t3 vdd vss n0_t3/a n0_t3/b n0_t3/y nor2
Xn0_t_carry vdd vss n0_t1/y n0_t0/y n0_t_carry/y nor2
Xn0_p0 vdd vss n0_t0/a n0_p0/a_b n0_t0/b n0_p0/b_b n0_p0/p n0_p0/pb xor
Xn0_p1 vdd vss n0_t1/a n0_p1/a_b n0_t1/b n0_p1/b_b n0_p1/p n0_p1/pb xor
Xn0_t10_inv vdd vss n0_t_crit/y n0_t10_inv/y inv
Xn0_c3_gate vdd vss n0_c3_inv/a n0_c3_gate/b dff_c0/q n0_c3_gate/a aoi_large
Xn0_p2 vdd vss n0_t2/a n0_p2/a_b n0_t2/b n0_p2/b_b n0_p2/p n0_p2/pb xor
Xn0_p3 vdd vss n0_t3/a n0_p3/a_b n0_t3/b n0_p3/b_b n0_p3/p n0_p3/pb xor
Xn0_c3_inv vdd vss n0_c3_inv/a n0_c3_inv/y inv
Xn0_s1_gate vdd vss n0_p1/p n0_p1/pb n0_c1_inv/a n0_c1_inv/y dff_s1/d sum_select
Xn0_t30_gate vdd vss n0_t_32/y n0_t_carry/y n0_c4_gate/b nand2
Xn0_g0 vdd vss n0_t0/a n0_t0/b n0_g0/y nand2
Xn0_t20_gate vdd vss n0_t2/y n0_t10_inv/y n0_c3_gate/b nor2
Xdff_c0 c0 clk dff_c0/q dff_c0/q_b vdd vss dff_carry
Xn0_g1 vdd vss n0_t1/a n0_t1/b n0_g1/y nand2
Xn0_g_32 vdd vss n0_g_32/y n0_t3/y n0_g2/y n0_g3/y oai
Xdff_b0 b0 clk n0_t0/b n0_p0/b_b vdd vss dff_bit0
Xn0_g2 vdd vss n0_t2/a n0_t2/b n0_g2/y nand2
Xdff_a0 a0 clk n0_t0/a n0_p0/a_b vdd vss dff_bit0
Xdff_b1 b1 clk n0_t1/b n0_p1/b_b vdd vss dff_input
Xn0_g3 vdd vss n0_t3/a n0_t3/b n0_g3/y nand2
Xn0_c2_gate vdd vss n0_c2_inv/a n0_t_carry/y dff_c0/q n0_g_carry/y aoi
Xdff_a1 a1 clk n0_t1/a n0_p1/a_b vdd vss dff_input
Xdff_b2 b2 clk n0_t2/b n0_p2/b_b vdd vss dff_input
Xdff_a2 a2 clk n0_t2/a n0_p2/a_b vdd vss dff_input
Xdff_b3 b3 clk n0_t3/b n0_p3/b_b vdd vss dff_input
Xn0_g_carry vdd vss n0_g_carry/y n0_t1/y n0_g0/y n0_g1/y oai
Xn0_c2_inv vdd vss n0_c2_inv/a n0_c2_inv/y inv_strong
Xn0_s0_gate vdd vss dff_s0/d n0_p0/p n0_p0/pb dff_c0/q dff_c0/q_b sum_xor
Xdff_c4 dff_c4/d clk c4 vdd vss dff_output
Xdff_a3 a3 clk n0_t3/a n0_p3/a_b vdd vss dff_input
Xn0_s3_gate vdd vss n0_p3/p n0_p3/pb n0_c3_inv/a n0_c3_inv/y dff_s3/d sum_select
Xn0_g10_inv vdd vss n0_g_crit/y n0_g10_inv/y inv
Xn0_c1_gate vdd vss n0_t0/a n0_t0/b dff_c0/q n0_c1_inv/a carry
Xn0_t_32 vdd vss n0_t3/y n0_t2/y n0_t_32/y nor2
Xn0_c1_inv vdd vss n0_c1_inv/a n0_c1_inv/y inv
Xn0_c4_gate vdd vss dff_c4/d n0_c4_gate/b dff_c0/q_b n0_c4_gate/a oai
Xn0_s2_gate vdd vss n0_p2/p n0_p2/pb n0_c2_inv/a n0_c2_inv/y dff_s2/d sum_select
Xdff_s0 dff_s0/d clk s0 vdd vss dff_output
Xn0_t0 vdd vss n0_t0/a n0_t0/b n0_t0/y nor2
Xdff_s1 dff_s1/d clk s1 vdd vss dff_output
Xn0_t1 vdd vss n0_t1/a n0_t1/b n0_t1/y nor2
Xn0_g30_gate vdd vss n0_c4_gate/a n0_t_32/y n0_g_carry/y n0_g_32/y aoi
Xn0_t_crit vdd vss n0_t1/y n0_t0/y n0_t_crit/y nor2
Xn0_g_crit vdd vss n0_g_crit/y n0_t1/y n0_g0/y n0_g1/y oai
Xdff_s2 dff_s2/d clk s2 vdd vss dff_output
.ends cla4
