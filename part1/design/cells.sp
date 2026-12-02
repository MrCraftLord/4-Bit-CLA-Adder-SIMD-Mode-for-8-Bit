.subckt carry_gate c_in simd_mode c_out vdd vss
M1000 a_43_50# a_19_14# vdd vdd CMOSP w=2.16u l=0.18u
M1001 a_19_14# simd_mode vdd vdd CMOSP w=1.44u l=0.18u
M1002 c_out a_43_50# vss vss CMOSN w=1.8u l=0.18u
M1003 a_43_50# c_in a_43_14# vss CMOSN w=2.16u l=0.18u
M1004 a_43_14# a_19_14# vss vss CMOSN w=2.16u l=0.18u
M1005 a_19_14# simd_mode vss vss CMOSN w=0.72u l=0.18u
M1006 c_out a_43_50# vdd vdd CMOSP w=3.6u l=0.18u
M1007 vdd c_in a_43_50# vdd CMOSP w=2.16u l=0.18u
.ends carry_gate

.subckt aoi vdd vss y b c a
M1000 a_19_50# c y vdd CMOSP w=3.24u l=0.18u
M1001 a_37_14# b y vss CMOSN w=1.8u l=0.18u
M1002 a_19_50# a vdd vdd CMOSP w=3.24u l=0.18u
M1003 vss c a_37_14# vss CMOSN w=1.8u l=0.18u
M1004 y b a_19_50# vdd CMOSP w=3.24u l=0.18u
M1005 y a vss vss CMOSN w=1.8u l=0.18u
.ends aoi

.subckt carry vdd vss a0 b0 c0 c1_b
M1000 a_55_50# a0 vdd vdd CMOSP w=3.6u l=0.18u
M1001 c1_b b0 a_55_14# vss CMOSN w=1.8u l=0.18u
M1002 vss b0 a_19_14# vss CMOSN w=1.8u l=0.18u
M1003 a_19_50# a0 vdd vdd CMOSP w=3.6u l=0.18u
M1004 a_19_14# c0 c1_b vss CMOSN w=1.8u l=0.18u
M1005 c1_b b0 a_55_50# vdd CMOSP w=3.6u l=0.18u
M1006 a_55_14# a0 vss vss CMOSN w=1.8u l=0.18u
M1007 vdd b0 a_19_50# vdd CMOSP w=3.6u l=0.18u
M1008 a_19_14# a0 vss vss CMOSN w=1.8u l=0.18u
M1009 a_19_50# c0 c1_b vdd CMOSP w=3.6u l=0.18u
.ends carry

.subckt dff_output d clk q vdd vss
M1 n7 n9 n11 vdd CMOSP w=0.72u l=0.18u
M2 n10 n9 n1 vss CMOSN w=0.36u l=0.18u
M3 n1 n9 n2 vss CMOSN w=0.36u l=0.18u
M4 n2 n9 n3 vss CMOSN w=0.36u l=0.18u
M5 n7 n9 n6 vss CMOSN w=1.08u l=0.18u
M6 n11 q vss vss CMOSN w=0.36u l=0.18u
M7 q n7 vss vss CMOSN w=1.26u l=0.18u
M8 n7 n4 n11 vss CMOSN w=0.36u l=0.18u
M9 n0 clk vdd vdd CMOSP w=1.8u l=0.18u
M10 n0 clk vss vss CMOSN w=1.08u l=0.18u
M11 n9 n0 vdd vdd CMOSP w=2.52u l=0.18u
M12 n9 n0 vss vss CMOSN w=1.8u l=0.18u
M13 n8 n9 d vdd CMOSP w=2.16u l=0.18u
M14 n4 n9 vss vss CMOSN w=1.44u l=0.18u
M15 n4 n9 vdd vdd CMOSP w=2.16u l=0.18u
M16 n4 n9 vss vss CMOSN w=1.44u l=0.18u
M17 n6 n8 vdd vdd CMOSP w=1.44u l=0.18u
M18 n8 n4 d vss CMOSN w=1.44u l=0.18u
M19 n3 n6 vdd vdd CMOSP w=0.36u l=0.18u
M20 n6 n8 vss vss CMOSN w=1.44u l=0.18u
M21 n8 n4 n3 vdd CMOSP w=0.36u l=0.18u
M22 n6 n8 vss vss CMOSN w=1.44u l=0.18u
M23 n7 n4 n6 vdd CMOSP w=2.16u l=0.18u
M24 n3 n6 n5 vss CMOSN w=0.36u l=0.18u
M25 q n7 vdd vdd CMOSP w=2.52u l=0.18u
M26 n5 n6 vss vss CMOSN w=0.36u l=0.18u
M27 n11 q vdd vdd CMOSP w=0.72u l=0.18u
M28 n8 n9 n10 vss CMOSN w=0.36u l=0.18u
.ends dff_output

.subckt dff_bit0 d clk q q_b vdd vss
M1 n0 n4 n1 vss CMOSN w=0.36u l=0.18u
M2 n6 clk n7 vdd CMOSP w=0.72u l=0.18u
M3 q n6 vss vss CMOSN w=1.53u l=0.18u
M4 n0 n4 n3 vdd CMOSP w=2.25u l=0.18u
M5 q n6 vss vss CMOSN w=1.44u l=0.18u
M6 n0 n4 n3 vdd CMOSP w=2.25u l=0.18u
M7 n7 q vss vss CMOSN w=0.36u l=0.18u
M8 q_b n0 vdd vdd CMOSP w=3.6u l=0.18u
M9 n6 n4 n7 vss CMOSN w=0.36u l=0.18u
M10 n1 q_b vdd vdd CMOSP w=0.72u l=0.18u
M11 n0 clk n3 vss CMOSN w=1.26u l=0.18u
M12 q_b n0 vdd vdd CMOSP w=3.6u l=0.18u
M13 n0 clk n3 vss CMOSN w=1.26u l=0.18u
M14 n0 clk n1 vdd CMOSP w=0.72u l=0.18u
M15 q_b n0 vss vss CMOSN w=1.53u l=0.18u
M16 q_b n0 vss vss CMOSN w=1.53u l=0.18u
M17 q_b n0 vss vss CMOSN w=1.44u l=0.18u
M18 n1 q_b vss vss CMOSN w=0.36u l=0.18u
M19 n4 clk vdd vdd CMOSP w=2.88u l=0.18u
M20 n4 clk vss vss CMOSN w=1.8u l=0.18u
M21 n2 clk d vdd CMOSP w=2.16u l=0.18u
M22 n2 n4 d vss CMOSN w=1.08u l=0.18u
M23 n3 n5 vdd vdd CMOSP w=2.88u l=0.18u
M24 n5 n2 vss vss CMOSN w=1.08u l=0.18u
M25 n5 n2 vdd vdd CMOSP w=2.88u l=0.18u
M26 n5 n2 vss vss CMOSN w=1.08u l=0.18u
M27 n2 n4 n3 vdd CMOSP w=0.72u l=0.18u
M28 n3 n5 vss vss CMOSN w=1.44u l=0.18u
M29 n6 n4 n5 vdd CMOSP w=2.25u l=0.18u
M30 n3 n5 vss vss CMOSN w=1.44u l=0.18u
M31 n6 n4 n5 vdd CMOSP w=2.25u l=0.18u
M32 n2 clk n3 vss CMOSN w=0.36u l=0.18u
M33 q n6 vdd vdd CMOSP w=3.6u l=0.18u
M34 n6 clk n5 vss CMOSN w=1.26u l=0.18u
M35 q n6 vdd vdd CMOSP w=3.6u l=0.18u
M36 n6 clk n5 vss CMOSN w=1.26u l=0.18u
M37 n7 q vdd vdd CMOSP w=0.72u l=0.18u
M38 q n6 vss vss CMOSN w=1.53u l=0.18u
.ends dff_bit0

.subckt dff_carry d clk q q_b vdd vss
M1 n0 n2 n1 vss CMOSN w=0.36u l=0.18u
M2 n0 n2 n4 vdd CMOSP w=3.6u l=0.18u
M3 q n6 vss vss CMOSN w=1.8u l=0.18u
M4 q_b n0 vdd vdd CMOSP w=3.6u l=0.18u
M5 q n6 vss vss CMOSN w=1.8u l=0.18u
M6 q_b n0 vdd vdd CMOSP w=3.6u l=0.18u
M7 n7 q vss vss CMOSN w=0.36u l=0.18u
M8 n1 q_b vdd vdd CMOSP w=0.72u l=0.18u
M9 n6 n2 n7 vss CMOSN w=0.36u l=0.18u
M10 n0 clk n4 vss CMOSN w=1.26u l=0.18u
M11 n0 clk n1 vdd CMOSP w=0.72u l=0.18u
M12 n0 clk n4 vss CMOSN w=1.26u l=0.18u
M13 q_b n0 vss vss CMOSN w=1.8u l=0.18u
M14 q_b n0 vss vss CMOSN w=1.8u l=0.18u
M15 q_b n0 vss vss CMOSN w=1.8u l=0.18u
M16 n1 q_b vss vss CMOSN w=0.36u l=0.18u
M17 n2 clk vdd vdd CMOSP w=2.88u l=0.18u
M18 n2 clk vss vss CMOSN w=1.8u l=0.18u
M19 n3 clk d vdd CMOSP w=2.16u l=0.18u
M20 n3 n2 d vss CMOSN w=1.08u l=0.18u
M21 n4 n5 vdd vdd CMOSP w=2.88u l=0.18u
M22 n5 n3 vss vss CMOSN w=1.08u l=0.18u
M23 n5 n3 vdd vdd CMOSP w=2.88u l=0.18u
M24 n5 n3 vss vss CMOSN w=1.08u l=0.18u
M25 n3 n2 n4 vdd CMOSP w=0.72u l=0.18u
M26 n4 n5 vss vss CMOSN w=1.44u l=0.18u
M27 n6 n2 n5 vdd CMOSP w=3.6u l=0.18u
M28 n4 n5 vss vss CMOSN w=1.44u l=0.18u
M29 q n6 vdd vdd CMOSP w=3.6u l=0.18u
M30 n3 clk n4 vss CMOSN w=0.36u l=0.18u
M31 q n6 vdd vdd CMOSP w=3.6u l=0.18u
M32 n6 clk n5 vss CMOSN w=1.26u l=0.18u
M33 n7 q vdd vdd CMOSP w=0.72u l=0.18u
M34 n6 clk n5 vss CMOSN w=1.26u l=0.18u
M35 n6 clk n7 vdd CMOSP w=0.72u l=0.18u
M36 q n6 vss vss CMOSN w=1.8u l=0.18u
.ends dff_carry

.subckt dff_input d clk q q_b vdd vss
M1 n0 n2 n4 vdd CMOSP w=3.6u l=0.18u
M2 n7 q vss vss CMOSN w=0.36u l=0.18u
M3 q_b n0 vdd vdd CMOSP w=2.7u l=0.18u
M4 n6 n2 n7 vss CMOSN w=0.36u l=0.18u
M5 q_b n0 vdd vdd CMOSP w=2.7u l=0.18u
M6 n0 clk n4 vss CMOSN w=1.8u l=0.18u
M7 n1 q_b vdd vdd CMOSP w=0.72u l=0.18u
M8 q_b n0 vss vss CMOSN w=1.8u l=0.18u
M9 n1 q_b vss vss CMOSN w=0.36u l=0.18u
M10 n0 clk n1 vdd CMOSP w=0.72u l=0.18u
M11 q_b n0 vss vss CMOSN w=1.8u l=0.18u
M12 n0 n2 n1 vss CMOSN w=0.36u l=0.18u
M13 n2 clk vdd vdd CMOSP w=2.88u l=0.18u
M14 n2 clk vss vss CMOSN w=1.8u l=0.18u
M15 n3 clk d vdd CMOSP w=2.16u l=0.18u
M16 n3 n2 d vss CMOSN w=1.08u l=0.18u
M17 n4 n5 vdd vdd CMOSP w=2.88u l=0.18u
M18 n5 n3 vss vss CMOSN w=1.08u l=0.18u
M19 n5 n3 vdd vdd CMOSP w=2.88u l=0.18u
M20 n5 n3 vss vss CMOSN w=1.08u l=0.18u
M21 n3 n2 n4 vdd CMOSP w=0.72u l=0.18u
M22 n4 n5 vss vss CMOSN w=1.44u l=0.18u
M23 n6 n2 n5 vdd CMOSP w=3.6u l=0.18u
M24 n4 n5 vss vss CMOSN w=1.44u l=0.18u
M25 q n6 vdd vdd CMOSP w=2.7u l=0.18u
M26 n3 clk n4 vss CMOSN w=0.36u l=0.18u
M27 q n6 vdd vdd CMOSP w=2.7u l=0.18u
M28 n6 clk n5 vss CMOSN w=1.8u l=0.18u
M29 n7 q vdd vdd CMOSP w=0.72u l=0.18u
M30 q n6 vss vss CMOSN w=1.8u l=0.18u
M31 n6 clk n7 vdd CMOSP w=0.72u l=0.18u
M32 q n6 vss vss CMOSN w=1.8u l=0.18u
.ends dff_input

.subckt inv vdd vss a y
M1000 y a vdd vdd CMOSP w=1.8u l=0.18u
M1001 vss a y vss CMOSN w=1.08u l=0.18u
M1002 vdd a y vdd CMOSP w=1.8u l=0.18u
M1003 y a vss vss CMOSN w=1.08u l=0.18u
.ends inv

.subckt inv_strong vdd vss a y
M1000 y a vdd vdd CMOSP w=1.8u l=0.18u
M1001 vss a y vss CMOSN w=1.44u l=0.18u
M1002 vdd a y vdd CMOSP w=1.8u l=0.18u
M1003 y a vss vss CMOSN w=1.44u l=0.18u
.ends inv_strong

.subckt sum_select vdd vss d0 d1 sel sel_b y
M1000 a_57_50# sel_b y vdd CMOSP w=3.6u l=0.18u
M1001 y sel_b a_29_14# vss CMOSN w=1.8u l=0.18u
M1002 vdd d1 a_57_50# vdd CMOSP w=3.6u l=0.18u
M1003 a_29_50# d0 vdd vdd CMOSP w=3.6u l=0.18u
M1004 y sel a_29_50# vdd CMOSP w=3.6u l=0.18u
M1005 a_57_14# sel y vss CMOSN w=1.8u l=0.18u
M1006 vss d1 a_57_14# vss CMOSN w=1.8u l=0.18u
M1007 a_29_14# d0 vss vss CMOSN w=1.8u l=0.18u
.ends sum_select

.subckt nand2 vdd vss a b y
M1000 y a vdd vdd CMOSP w=2.52u l=0.18u
M1001 y b a_19_14# vss CMOSN w=1.8u l=0.18u
M1002 vdd b y vdd CMOSP w=2.52u l=0.18u
M1003 a_19_14# a vss vss CMOSN w=1.8u l=0.18u
.ends nand2

.subckt nor2 vdd vss a b y
M1000 vdd a a_51_50# vdd CMOSP w=3.6u l=0.18u
M1001 a_19_50# a vdd vdd CMOSP w=3.6u l=0.18u
M1002 y b vss vss CMOSN w=1.08u l=0.18u
M1003 vss b y vss CMOSN w=1.08u l=0.18u
M1004 a_51_50# b y vdd CMOSP w=3.6u l=0.18u
M1005 y b a_19_50# vdd CMOSP w=3.6u l=0.18u
M1006 vss a y vss CMOSN w=1.08u l=0.18u
M1007 y a vss vss CMOSN w=1.08u l=0.18u
.ends nor2

.subckt oai vdd vss y b c a
M1000 y b a_20_14# vss CMOSN w=1.8u l=0.18u
M1001 y a vdd vdd CMOSP w=2.88u l=0.18u
M1002 a_20_14# c y vss CMOSN w=1.8u l=0.18u
M1003 a_40_50# b y vdd CMOSP w=2.88u l=0.18u
M1004 a_20_14# a vss vss CMOSN w=1.8u l=0.18u
M1005 vdd c a_40_50# vdd CMOSP w=2.88u l=0.18u
.ends oai

.subckt aoi_large vdd vss y b c a
M1000 a_19_50# c y vdd CMOSP w=3.6u l=0.18u
M1001 a_73_14# c vss vss CMOSN w=1.8u l=0.18u
M1002 vss a y vss CMOSN w=1.8u l=0.18u
M1003 a_37_14# b y vss CMOSN w=1.8u l=0.18u
M1004 a_19_50# a vdd vdd CMOSP w=3.6u l=0.18u
M1005 a_19_50# b y vdd CMOSP w=3.6u l=0.18u
M1006 y c a_19_50# vdd CMOSP w=3.6u l=0.18u
M1007 vdd a a_19_50# vdd CMOSP w=3.6u l=0.18u
M1008 vss c a_37_14# vss CMOSN w=1.8u l=0.18u
M1009 y b a_19_50# vdd CMOSP w=3.6u l=0.18u
M1010 y a vss vss CMOSN w=1.8u l=0.18u
M1011 y b a_73_14# vss CMOSN w=1.8u l=0.18u
.ends aoi_large

.subckt sum_xor vdd vss s p pb c c_b
M1000 p c_b s vss CMOSN w=2.16u l=0.18u
M1001 s c_b pb vdd CMOSP w=3.24u l=0.18u
M1002 p c s vdd CMOSP w=3.24u l=0.18u
M1003 s c pb vss CMOSN w=2.16u l=0.18u
.ends sum_xor

.subckt xor vdd vss a a_b b b_b p pb
M1000 a b_b p vss CMOSN w=1.8u l=0.18u
M1001 p b_b a_b vdd CMOSP w=3.6u l=0.18u
M1002 pb p vss vss CMOSN w=1.8u l=0.18u
M1003 a b p vdd CMOSP w=3.6u l=0.18u
M1004 pb p vdd vdd CMOSP w=3.6u l=0.18u
M1005 p b a_b vss CMOSN w=1.8u l=0.18u
.ends xor
