.include "cells.sp"

.subckt cla4_logic a0 b0 a1 b1 a2 b2 a3 b3 c0 s0 s1 s2 s3 c4 vdd vss
Xc4_gate vdd vss c4 c4_gate/b c0_inv/y c4_gate/a oai
Xa2_inv vdd vss a2 p2/a_b inv
Xb1_inv vdd vss b1 p1/b_b inv
Xc0_inv vdd vss c0 c0_inv/y inv_strong
Xt0 vdd vss a0 b0 t0/y nor2
Xs2_gate vdd vss p2/p p2/pb c2_inv/a c2_inv/y s2 sum_select
Xt1 vdd vss a1 b1 t1/y nor2
Xc3_inv vdd vss c3_inv/a c3_inv/y inv
Xt2 vdd vss a2 b2 t2/y nor2
Xt3 vdd vss a3 b3 t3/y nor2
Xp0 vdd vss a0 p0/a_b b0 p0/b_b p0/p p0/pb xor
Xg_32 vdd vss g_32/y t3/y g2/y g3/y oai
Xp1 vdd vss a1 p1/a_b b1 p1/b_b p1/p p1/pb xor
Xt_carry vdd vss t1/y t0/y t_carry/y nor2
Xp2 vdd vss a2 p2/a_b b2 p2/b_b p2/p p2/pb xor
Xp3 vdd vss a3 p3/a_b b3 p3/b_b p3/p p3/pb xor
Xt10_inv vdd vss t_crit/y t10_inv/y inv
Xg30_gate vdd vss c4_gate/a t_32/y g_carry/y g_32/y aoi
Xc3_gate vdd vss c3_inv/a c3_gate/b c0 c3_gate/a aoi_large
Xa1_inv vdd vss a1 p1/a_b inv
Xb0_inv vdd vss b0 p0/b_b inv
Xg20_gate vdd vss c3_gate/a t2/y g10_inv/y g2/y oai
Xs1_gate vdd vss p1/p p1/pb c1_inv/a c1_inv/y s1 sum_select
Xb3_inv vdd vss b3 p3/b_b inv
Xc2_inv vdd vss c2_inv/a c2_inv/y inv_strong
Xg0 vdd vss a0 b0 g0/y nand2
Xg1 vdd vss a1 b1 g1/y nand2
Xg3 vdd vss a3 b3 g3/y nand2
Xg2 vdd vss a2 b2 g2/y nand2
Xa0_inv vdd vss a0 p0/a_b inv
Xt_32 vdd vss t3/y t2/y t_32/y nor2
Xc2_gate vdd vss c2_inv/a t_carry/y c0 g_carry/y aoi
Xt30_gate vdd vss t_32/y t_carry/y c4_gate/b nand2
Xg_carry vdd vss g_carry/y t1/y g0/y g1/y oai
Xt20_gate vdd vss t2/y t10_inv/y c3_gate/b nor2
Xs0_gate vdd vss s0 p0/p p0/pb c0 c0_inv/y sum_xor
Xa3_inv vdd vss a3 p3/a_b inv
Xb2_inv vdd vss b2 p2/b_b inv
Xc1_inv vdd vss c1_inv/a c1_inv/y inv
Xs3_gate vdd vss p3/p p3/pb c3_inv/a c3_inv/y s3 sum_select
Xg10_inv vdd vss g_crit/y g10_inv/y inv
Xt_crit vdd vss t1/y t0/y t_crit/y nor2
Xg_crit vdd vss g_crit/y t1/y g0/y g1/y oai
Xc1_gate vdd vss a0 b0 c0 c1_inv/a carry
.ends cla4_logic
