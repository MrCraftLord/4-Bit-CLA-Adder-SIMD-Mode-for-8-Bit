.include "../../part1/design/cla4_logic.sp"

.subckt simd8 a0 b0 a1 b1 a2 b2 a3 b3 a4 b4 a5 b5 a6 b6 a7 b7 c0 simd_mode s0 s1 s2 s3 s4 s5 s6 s7 c4_lower c8 vdd vss
Xcarry_gate c4_lower simd_mode cla4_1/c0 vdd vss carry_gate
Xcla4_0 a0 b0 a1 b1 a2 b2 a3 b3 c0 s0 s1 s2 s3 c4_lower vdd vss cla4_logic
Xcla4_1 a4 b4 a5 b5 a6 b6 a7 b7 cla4_1/c0 s4 s5 s6 s7 c8 vdd vss cla4_logic
.ends simd8
