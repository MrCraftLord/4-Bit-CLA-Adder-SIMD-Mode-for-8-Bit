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
C0 n0_p1/pb n0_t1/y 0.02055f
C1 n0_t10_inv/y n0_t2/y 0.0208f
C2 n0_t_carry/y vss 0.01752f
C3 n0_t0/b n0_t0/y 0.02047f
C4 n0_p3/p n0_g3/y 0.41068f
C5 n0_t2/y n0_p2/pb 0.02063f
C6 n0_t1/y n0_g_carry/y 0.0956f
C7 n0_c2_inv/a vss 0.03412f
C8 a0 vdd 0.01023f
C9 n0_p2/a_b vdd 0.02104f
C10 dff_c0/q n0_p2/a_b 0.01023f
C11 n0_t2/a vdd 0.08937f
C12 dff_c0/q n0_t2/a 0.01023f
C13 n0_p1/a_b vss 0.02055f
C14 b0 a0 0.08733f
C15 n0_p1/pb n0_t0/y 0.01015f
C16 n0_p1/pb n0_p1/b_b 0.01023f
C17 n0_g10_inv/y n0_g0/y 0.62429f
C18 n0_p3/pb dff_c4/d 0.0104f
C19 dff_c0/q_b vss 2.92039f
C20 b2 vdd 0.02055f
C21 dff_c0/q b2 0.01032f
C22 n0_g_crit/y n0_g0/y 0.02021f
C23 n0_c3_inv/a vss 0.0332f
C24 n0_p3/pb n0_t3/a 0.01032f
C25 dff_c4/d vdd 0.16737f
C26 n0_c1_inv/a vss 0.06502f
C27 n0_t2/y n0_p2/p 0.02047f
C28 dff_s2/d n0_c2_inv/y 0.0104f
C29 n0_p3/pb n0_t3/b 0.01023f
C30 n0_c3_gate/a n0_g_carry/y 0.79755f
C31 n0_t3/a vdd 0.07905f
C32 dff_c0/q n0_t3/a 0.01023f
C33 n0_t2/b vss 0.02769f
C34 n0_t3/b vdd 0.84357f
C35 n0_p3/p n0_c4_gate/b 0.02055f
C36 n0_g2/y n0_t2/b 0.02063f
C37 dff_c0/q_b n0_p2/a_b 0.01015f
C38 dff_c0/q_b n0_t2/a 0.01015f
C39 n0_t0/b n0_p0/b_b 1.49021f
C40 n0_p0/p n0_p0/pb 1.37524f
C41 n0_p0/pb vdd 0.31286f
C42 dff_c0/q n0_p0/pb 0.01006f
C43 n0_g3/y n0_p3/a_b 0.0104f
C44 n0_g2/y vss 0.03166f
C45 n0_t0/b n0_g0/y 0.03078f
C46 a2 vdd 0.01023f
C47 dff_c0/q_b b2 0.01023f
C48 n0_p3/pb n0_c3_inv/y 0.0104f
C49 n0_t_32/y n0_p3/p 0.03087f
C50 n0_t0/a n0_p0/pb 0.02047f
C51 n0_p1/pb n0_g0/y 0.01023f
C52 n0_p2/a_b n0_t2/b 0.14052f
C53 n0_t2/b n0_t2/a 0.05167f
C54 dff_c0/q_b dff_c4/d 0.0104f
C55 n0_t1/y n0_t1/a 0.0104f
C56 n0_g_carry/y n0_g0/y 0.02013f
C57 n0_t2/y n0_g3/y 0.01032f
C58 n0_t2/y n0_g_carry/y 0.02021f
C59 n0_c3_inv/y vdd 0.07898f
C60 n0_t10_inv/y n0_g1/y 0.03078f
C61 n0_p3/p n0_p3/pb 1.43263f
C62 n0_p2/a_b vss 0.02055f
C63 n0_t2/a vss 0.03807f
C64 dff_c0/q_b n0_t3/a 0.01015f
C65 n0_p1/b_b n0_t1/a 0.12938f
C66 a3 vdd 0.01023f
C67 n0_p0/b_b n0_p0/a_b 0.01023f
C68 n0_g2/y n0_p2/a_b 0.0104f
C69 n0_g2/y n0_t2/a 0.02072f
C70 n0_p3/p vdd 0.31167f
C71 n0_t1/y vdd 0.01271f
C72 dff_c0/q_b n0_p0/pb 0.02063f
C73 b2 vss 0.01032f
C74 n0_p0/a_b n0_g0/y 0.0104f
C75 n0_p1/p n0_t1/y 0.02038f
C76 b3 vdd 0.01023f
C77 dff_c0/q b3 0.01023f
C78 dff_c4/d vss 0.03182f
C79 n0_g_crit/y n0_g1/y 0.86815f
C80 n0_p0/p n0_t0/y 0.01023f
C81 n0_c1_inv/a n0_p0/pb 0.01032f
C82 n0_t0/y vdd 0.0113f
C83 dff_c0/q n0_t0/y 0.02038f
C84 n0_p1/b_b vdd 0.07783f
C85 n0_p1/p n0_t0/y 0.01015f
C86 n0_p1/p n0_p1/b_b 0.01015f
C87 n0_p2/a_b n0_t2/a 1.88108f
C88 n0_t3/a vss 0.02776f
C89 n0_t0/a n0_t0/y 0.06911f
C90 n0_t3/b vss 0.01737f
C91 n0_p2/b_b vdd 0.07783f
C92 dff_s0/d vdd 0.0104f
C93 n0_c3_inv/y n0_c3_inv/a 0.92134f
C94 n0_p2/a_b b2 0.01032f
C95 dff_c0/q dff_s0/d 0.05895f
C96 b2 n0_t2/a 0.01032f
C97 n0_c3_gate/a vdd 0.14712f
C98 n0_p0/pb vss 0.06333f
C99 n0_c3_gate/b n0_c3_gate/a 0.02072f
C100 n0_t10_inv/y n0_g10_inv/y 0.01032f
C101 n0_t1/b n0_g1/y 0.02063f
C102 n0_t2/y n0_g_32/y 0.01032f
C103 n0_p1/b_b n0_p1/a_b 0.01023f
C104 dff_c0/q_b b3 0.01023f
C105 a1 clk 0.01023f
C106 n0_p3/a_b vdd 0.01072f
C107 dff_c0/q n0_p3/a_b 0.22079f
C108 n0_t10_inv/y n0_g_crit/y 0.01032f
C109 dff_c0/q_b n0_t0/y 0.01032f
C110 dff_s3/d clk 0.0104f
C111 dff_s2/d vdd 0.07922f
C112 n0_t_carry/y n0_c3_gate/a 0.01032f
C113 n0_p1/pb n0_g1/y 0.0203f
C114 n0_c3_inv/y vss 0.01583f
C115 s1 vss 0.0104f
C116 n0_p0/b_b n0_p0/p 0.01015f
C117 n0_p2/p n0_p2/pb 1.41697f
C118 n0_p0/b_b vdd 0.07702f
C119 n0_g_carry/y n0_g1/y 0.07592f
C120 dff_c0/q n0_p0/b_b 0.43641f
C121 n0_g_crit/y n0_g10_inv/y 0.01032f
C122 n0_p0/a_b clk 0.01023f
C123 n0_p0/p n0_g0/y 0.45662f
C124 n0_g0/y vdd 0.08135f
C125 dff_c0/q n0_g0/y 0.02047f
C126 n0_p3/p vss 0.06317f
C127 n0_t2/y vdd 0.09077f
C128 n0_c3_gate/a dff_c0/q_b 0.01032f
C129 n0_p1/p n0_g0/y 0.01032f
C130 n0_p0/b_b n0_t0/a 0.15444f
C131 n0_c3_gate/a n0_c3_inv/a 0.83697f
C132 b3 vss 0.01032f
C133 n0_c2_inv/y n0_p2/pb 0.0104f
C134 n0_p1/b_b vss 0.02692f
C135 n0_g3/y n0_p3/b_b 0.01023f
C136 b2 a2 0.06944f
C137 n0_t0/a n0_g0/y 0.03095f
C138 n0_t3/b n0_t3/a 0.05159f
C139 n0_p2/b_b n0_t2/b 1.36174f
C140 dff_c0/q_b n0_p3/a_b 0.01015f
C141 n0_t10_inv/y n0_p1/pb 0.35691f
C142 n0_g3/y n0_t3/y 0.04127f
C143 s3 vss 0.23732f
C144 n0_p1/pb n0_c1_inv/y 0.0104f
C145 n0_p2/b_b vss 0.02692f
C146 n0_t10_inv/y n0_g_carry/y 0.02063f
C147 n0_g_carry/y n0_p2/pb 0.01032f
C148 n0_c3_gate/a vss 0.03259f
C149 n0_g_crit/y n0_t_crit/y 0.0104f
C150 n0_p2/p n0_c2_inv/y 0.0104f
C151 n0_g2/y n0_p2/b_b 0.01023f
C152 n0_p1/pb n0_g10_inv/y 0.01023f
C153 dff_c0/q_b n0_g0/y 0.01032f
C154 n0_g2/y n0_c3_gate/a 0.83309f
C155 n0_t1/a clk 0.01023f
C156 n0_g10_inv/y n0_g_carry/y 0.50816f
C157 b1 clk 0.02055f
C158 n0_p3/p dff_c4/d 0.0104f
C159 n0_p3/a_b vss 0.01023f
C160 dff_s2/d vss 0.01599f
C161 n0_t1/a n0_g1/y 0.02072f
C162 n0_g_crit/y n0_g_carry/y 0.23571f
C163 n0_p2/b_b n0_p2/a_b 0.01023f
C164 n0_p3/p n0_t3/a 0.01023f
C165 n0_p2/b_b n0_t2/a 0.10432f
C166 n0_t2/y n0_t2/b 0.0104f
C167 n0_p0/b_b vss 0.02676f
C168 clk vdd 10.96234f
C169 dff_c0/q clk 0.01023f
C170 n0_p2/p n0_g_carry/y 0.01032f
C171 b0 clk 0.02055f
C172 n0_p3/p n0_t3/b 0.01015f
C173 b3 n0_t3/a 0.01032f
C174 n0_g0/y vss 0.01583f
C175 n0_t2/y vss 0.01675f
C176 dff_s1/d clk 0.0104f
C177 vdd n0_g1/y 0.08144f
C178 n0_p1/pb n0_c2_inv/y 0.01032f
C179 n0_t0/a clk 0.01023f
C180 n0_g2/y n0_t2/y 0.05167f
C181 vss s2 0.0104f
C182 n0_p1/pb n0_t1/b 0.01023f
C183 n0_p1/p n0_g1/y 0.42978f
C184 n0_p0/pb n0_t0/y 0.10353f
C185 n0_t3/y n0_g_32/y 0.17812f
C186 n0_p3/pb n0_p3/b_b 0.01023f
C187 n0_p1/a_b clk 0.01023f
C188 n0_p3/p n0_c3_inv/y 0.0104f
C189 n0_t2/y n0_t2/a 0.0104f
C190 n0_p1/pb n0_g_carry/y 0.02047f
C191 n0_p3/b_b vdd 0.07783f
C192 dff_c0/q_b clk 0.01023f
C193 n0_p3/pb n0_t3/y 0.02063f
C194 n0_p1/a_b n0_g1/y 0.0104f
C195 n0_t0/b n0_p0/a_b 0.14052f
C196 n0_p3/a_b n0_t3/a 1.87954f
C197 n0_t3/y vdd 0.01155f
C198 a3 b3 0.06049f
C199 n0_t10_inv/y vdd 0.0789f
C200 n0_p2/pb vdd 0.31294f
C201 n0_p3/a_b n0_t3/b 0.14044f
C202 n0_c1_inv/y n0_p0/p 0.0104f
C203 n0_c1_inv/y vdd 0.23456f
C204 n0_t10_inv/y n0_p1/p 0.01006f
C205 dff_c0/q n0_c1_inv/y 0.0104f
C206 n0_t1/y n0_t0/y 0.04161f
C207 n0_c3_gate/b n0_p2/pb 0.10465f
C208 n0_p1/p n0_c1_inv/y 0.0104f
C209 n0_c3_gate/a n0_c3_inv/y 0.01023f
C210 n0_g10_inv/y vdd 0.07898f
C211 clk vss 0.07222f
C212 n0_p0/b_b n0_p0/pb 0.01023f
C213 n0_c1_inv/y dff_s1/d 0.0104f
C214 n0_p1/p n0_g10_inv/y 0.01023f
C215 n0_t10_inv/y n0_t_carry/y 0.12526f
C216 n0_c4_gate/b n0_c4_gate/a 0.0208f
C217 n0_t_carry/y n0_p2/pb 0.01015f
C218 n0_g_crit/y vdd 0.06809f
C219 n0_p0/pb n0_g0/y 0.02038f
C220 vss n0_g1/y 0.01583f
C221 n0_p2/p vdd 0.31077f
C222 n0_t1/b n0_t1/a 0.05167f
C223 n0_t_carry/y n0_g10_inv/y 0.02063f
C224 n0_c3_gate/b n0_p2/p 0.02055f
C225 dff_c0/q_b n0_p2/pb 0.01015f
C226 n0_p2/a_b clk 0.01023f
C227 a0 clk 0.01023f
C228 n0_g3/y n0_g_32/y 0.88312f
C229 n0_t2/a clk 0.01023f
C230 n0_g_carry/y n0_g_32/y 0.0104f
C231 n0_c1_inv/y dff_c0/q_b 0.01023f
C232 n0_p2/pb n0_c3_inv/a 0.01032f
C233 n0_p1/pb n0_t1/a 0.01032f
C234 n0_t_32/y n0_g_carry/y 0.0104f
C235 n0_c2_inv/y vdd 0.15746f
C236 dff_c0/q n0_c2_inv/y 0.01023f
C237 n0_t_carry/y n0_p2/p 0.01023f
C238 n0_c1_inv/a n0_c1_inv/y 1.62608f
C239 n0_p3/b_b vss 0.0166f
C240 n0_t1/b vdd 0.07832f
C241 n0_p3/a_b b3 0.01023f
C242 n0_p1/p n0_c2_inv/y 0.01032f
C243 b2 clk 0.02055f
C244 n0_t0/b n0_p0/p 0.02021f
C245 n0_t0/b vdd 0.08922f
C246 dff_c0/q n0_t0/b 0.93017f
C247 n0_p1/p n0_t1/b 0.01015f
C248 n0_p3/pb n0_g3/y 0.01006f
C249 n0_t2/b n0_p2/pb 0.01023f
C250 n0_c4_gate/a vdd 0.01098f
C251 n0_t1/y n0_g0/y 0.03053f
C252 dff_c4/d clk 0.16439f
C253 a1 b1 0.07838f
C254 n0_p1/pb vdd 0.31222f
C255 dff_c0/q n0_p1/pb 0.01023f
C256 dff_s3/d n0_p3/pb 0.0104f
C257 n0_p2/p dff_c0/q_b 0.01023f
C258 n0_t10_inv/y vss 0.01583f
C259 n0_g3/y vdd 0.08086f
C260 n0_p2/pb vss 0.06333f
C261 n0_g_carry/y vdd 0.0793f
C262 n0_p1/p n0_p1/pb 1.4013f
C263 n0_p2/p n0_c3_inv/a 0.01032f
C264 dff_c0/q n0_g_carry/y 0.0104f
C265 n0_g0/y n0_t0/y 0.02072f
C266 n0_c1_inv/y vss 0.04749f
C267 n0_t0/b n0_t0/a 1.00365f
C268 a1 vdd 0.01023f
C269 n0_t10_inv/y n0_g2/y 0.01032f
C270 n0_c2_inv/y n0_c2_inv/a 0.36739f
C271 n0_p1/p n0_g_carry/y 0.02055f
C272 n0_g2/y n0_p2/pb 0.02038f
C273 dff_s3/d vdd 0.21537f
C274 n0_p1/pb dff_s1/d 0.0104f
C275 n0_g10_inv/y vss 0.01583f
C276 n0_p1/a_b n0_t1/b 0.14052f
C277 n0_t_carry/y n0_c4_gate/a 0.09967f
C278 n0_c4_gate/b n0_g_32/y 0.02072f
C279 n0_t_carry/y n0_p1/pb 0.01023f
C280 n0_g2/y n0_g10_inv/y 0.01015f
C281 n0_p2/p n0_t2/b 0.01015f
C282 dff_c0/q_b n0_c2_inv/y 0.01015f
C283 n0_p0/a_b vdd 0.02104f
C284 n0_t_32/y n0_c4_gate/b 0.94678f
C285 n0_g_crit/y vss 0.0166f
C286 a2 clk 0.01023f
C287 n0_t_carry/y n0_g_carry/y 0.03104f
C288 n0_p1/pb n0_c2_inv/a 0.01032f
C289 n0_t2/y n0_c3_gate/a 0.09973f
C290 b0 n0_p0/a_b 0.01032f
C291 n0_p2/p vss 0.06302f
C292 n0_t2/a n0_p2/pb 0.01032f
C293 dff_c0/q_b n0_c4_gate/a 0.0104f
C294 n0_p3/pb n0_c4_gate/b 0.32239f
C295 n0_t_32/y n0_g_32/y 0.03112f
C296 n0_g2/y n0_p2/p 0.75499f
C297 n0_p1/pb dff_c0/q_b 0.01015f
C298 n0_p0/a_b n0_t0/a 2.00955f
C299 n0_p3/b_b n0_t3/a 0.07927f
C300 n0_c4_gate/b vdd 0.08013f
C301 a3 clk 0.01023f
C302 n0_c2_inv/y vss 0.03182f
C303 n0_p3/b_b n0_t3/b 1.3602f
C304 n0_p0/b_b n0_g0/y 0.01023f
C305 n0_t_32/y n0_p3/pb 0.03078f
C306 n0_t1/b vss 0.02769f
C307 b1 n0_t1/a 0.01032f
C308 n0_t3/y n0_t3/a 0.0104f
C309 n0_p2/p n0_t2/a 0.01023f
C310 n0_g_32/y vdd 0.07979f
C311 n0_t0/b vss 0.02769f
C312 n0_t3/y n0_t3/b 0.0104f
C313 b3 clk 0.01023f
C314 n0_t_32/y vdd 0.07849f
C315 n0_t1/a vdd 0.08937f
C316 n0_p1/pb vss 0.06317f
C317 dff_c0/q n0_t1/a 0.01023f
C318 n0_t1/y n0_g1/y 0.04118f
C319 n0_g3/y vss 0.01583f
C320 n0_p1/p n0_t1/a 0.01023f
C321 n0_g_carry/y vss 0.01568f
C322 b1 vdd 0.02055f
C323 n0_p3/pb vdd 0.3123f
C324 dff_c0/q b1 0.01032f
C325 n0_c1_inv/y n0_p0/pb 0.01032f
C326 n0_g2/y n0_g3/y 0.01023f
C327 dff_s3/d vss 0.01583f
C328 n0_t0/y n0_g1/y 0.02055f
C329 n0_p1/b_b n0_g1/y 0.01023f
C330 n0_g2/y n0_g_carry/y 0.01015f
C331 dff_s0/d clk 0.0104f
C332 n0_t_32/y n0_t_carry/y 0.0104f
C333 dff_c0/q_b n0_c4_gate/b 0.0104f
C334 n0_p0/p vdd 0.37916f
C335 dff_c0/q n0_p0/p 0.92133f
C336 dff_c0/q vdd 1.42036f
C337 b0 vdd 0.02055f
C338 n0_p3/p n0_p3/b_b 0.01015f
C339 n0_p1/p vdd 0.31158f
C340 dff_c0/q n0_p1/p 0.01023f
C341 n0_p0/a_b vss 0.02063f
C342 n0_c3_gate/b vdd 0.01081f
C343 dff_c0/q n0_c3_gate/b 0.0104f
C344 n0_p2/pb n0_c3_inv/y 0.01032f
C345 n0_p1/a_b n0_t1/a 1.94804f
C346 dff_s1/d vdd 0.07922f
C347 n0_t0/a n0_p0/p 0.02038f
C348 n0_t0/a vdd 0.10017f
C349 dff_c0/q n0_t0/a 0.02047f
C350 b1 n0_p1/a_b 0.01032f
C351 n0_p3/p n0_t3/y 0.02047f
C352 b0 n0_t0/a 0.01032f
C353 dff_s2/d clk 0.0104f
C354 dff_c0/q_b n0_t1/a 0.01015f
C355 n0_t_carry/y vdd 0.07913f
C356 dff_c0/q n0_t_carry/y 0.0104f
C357 n0_t10_inv/y n0_t1/y 0.58483f
C358 dff_c4/d n0_c4_gate/a 0.02192f
C359 n0_c2_inv/a vdd 0.1563f
C360 n0_p1/p n0_t_carry/y 0.01032f
C361 dff_c0/q n0_c2_inv/a 0.01023f
C362 n0_c3_gate/b n0_t_carry/y 0.7265f
C363 dff_c0/q_b b1 0.01023f
C364 n0_c4_gate/b vss 0.01568f
C365 n0_p1/a_b vdd 0.02104f
C366 dff_c0/q n0_p1/a_b 0.01023f
C367 n0_p1/p n0_c2_inv/a 0.01032f
C368 n0_t10_inv/y n0_t0/y 0.60522f
C369 n0_p2/p n0_c3_inv/y 0.01032f
C370 dff_c0/q_b n0_p0/p 0.01023f
C371 dff_c0/q_b vdd 3.22356f
C372 dff_c0/q dff_c0/q_b 6.99579f
C373 dff_s3/d dff_c4/d 0.25098f
C374 n0_g_32/y vss 0.01599f
C375 n0_t0/b n0_p0/pb 0.0203f
C376 n0_g3/y n0_t3/a 0.02072f
C377 n0_c3_inv/a vdd 0.14592f
C378 n0_p1/p dff_c0/q_b 0.01015f
C379 n0_t_32/y vss 0.01737f
C380 n0_g_crit/y n0_t1/y 0.13122f
C381 n0_c3_gate/b dff_c0/q_b 0.01023f
C382 n0_g0/y n0_g1/y 0.02047f
C383 n0_c1_inv/a n0_p0/p 0.01032f
C384 n0_g2/y n0_g_32/y 0.03306f
C385 n0_c1_inv/a vdd 0.30222f
C386 dff_c0/q n0_c1_inv/a 0.05909f
C387 n0_t1/a vss 0.03807f
C388 n0_g3/y n0_t3/b 0.02063f
C389 n0_t10_inv/y n0_c3_gate/a 0.01023f
C390 n0_p2/b_b n0_p2/pb 0.01023f
C391 n0_p3/b_b n0_p3/a_b 0.01023f
C392 n0_g_crit/y n0_t0/y 0.01032f
C393 n0_p3/pb vss 0.06317f
C394 b1 vss 0.01032f
C395 n0_t2/b vdd 0.07832f
C396 dff_c0/q_b n0_c2_inv/a 0.01015f
C397 dff_c0/q_b n0_p1/a_b 0.01015f
C398 n0_p0/p vss 0.07993f
C399 vss vdd 2.69564f
C400 dff_c0/q vss 0.09024f
C401 b0 vss 0.0104f
C402 s0 vss 0.0104f
C403 n0_p1/p vss 0.06317f
C404 dff_s2/d n0_p2/pb 0.0104f
C405 n0_t1/y n0_t1/b 0.0104f
C406 n0_g2/y vdd 0.15927f
C407 dff_c4/d n0_c4_gate/b 0.04269f
C408 n0_p2/p n0_p2/b_b 0.01015f
C409 dff_s1/d vss 0.01599f
C410 n0_t0/a vss 0.03816f
C411 dff_s3/d n0_c3_inv/y 0.0104f
C412 n0_t2/y n0_t3/y 0.11748f
C413 n0_p1/b_b n0_t1/b 1.4287f
C414 n0_c1_inv/a dff_c0/q_b 0.01023f
C415 n0_t10_inv/y n0_g0/y 0.02063f
.ends cla4
