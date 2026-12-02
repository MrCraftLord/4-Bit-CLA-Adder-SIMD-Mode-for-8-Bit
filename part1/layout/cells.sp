.subckt carry_gate c_in simd_mode c_out vdd vss
M1000 a_43_50# a_19_14# vdd vdd CMOSP w=2.16u l=0.18u ad=1.3608p pd=3.42u as=1.7496p ps=5.94u
M1001 a_19_14# simd_mode vdd vdd CMOSP w=1.44u l=0.18u ad=1.1664p pd=4.5u as=1.1664p ps=4.5u
M1002 c_out a_43_50# vss vss CMOSN w=1.8u l=0.18u ad=1.458p pd=5.22u as=1.458p ps=5.22u
M1003 a_43_50# c_in a_43_14# vss CMOSN w=2.16u l=0.18u ad=1.7496p pd=5.94u as=1.3608p ps=3.42u
M1004 a_43_14# a_19_14# vss vss CMOSN w=2.16u l=0.18u ad=1.3608p pd=3.42u as=1.7496p ps=5.94u
M1005 a_19_14# simd_mode vss vss CMOSN w=0.72u l=0.18u ad=0.5832p pd=3.06u as=0.5832p ps=3.06u
M1006 c_out a_43_50# vdd vdd CMOSP w=3.6u l=0.18u ad=2.916p pd=8.82u as=2.916p ps=8.82u
M1007 vdd c_in a_43_50# vdd CMOSP w=2.16u l=0.18u ad=1.7496p pd=5.94u as=1.3608p ps=3.42u
C0 c_out vss 0.01403f
C1 c_out vdd 0.04421f
C2 a_43_50# c_in 0.08905f
C3 a_43_50# vss 0.12485f
C4 simd_mode vss 0.0207f
C5 a_19_14# simd_mode 0.11773f
C6 a_43_50# vdd 0.22892f
C7 simd_mode vdd 0.0231f
C8 c_in vss 0.01602f
C9 a_19_14# vss 0.16858f
C10 c_in vdd 0.02376f
C11 a_19_14# vdd 0.13556f
C12 a_43_50# c_out 0.02858f
.ends carry_gate

.subckt aoi vdd vss y b c a
M1000 a_19_50# c y vdd CMOSP w=3.24u l=0.18u ad=3.2076p pd=8.46u as=2.3328p ps=4.68u
M1001 a_37_14# b y vss CMOSN w=1.8u l=0.18u ad=1.296p pd=3.24u as=1.296p ps=3.24u
M1002 a_19_50# a vdd vdd CMOSP w=3.24u l=0.18u ad=2.3328p pd=4.68u as=2.6244p ps=8.1u
M1003 vss c a_37_14# vss CMOSN w=1.8u l=0.18u ad=1.782p pd=5.58u as=1.296p ps=3.24u
M1004 y b a_19_50# vdd CMOSP w=3.24u l=0.18u ad=2.3328p pd=4.68u as=2.3328p ps=4.68u
M1005 y a vss vss CMOSN w=1.8u l=0.18u ad=1.296p pd=3.24u as=1.458p ps=5.22u
C0 a_19_50# c 0.10776f
C1 y b 0.16416f
C2 y vss 0.02906f
C3 a_19_50# b 0.1453f
C4 vdd c 0.05352f
C5 a_19_50# a 0.09554f
C6 vdd b 0.05356f
C7 vdd a 0.18009f
C8 a_19_50# y 0.01615f
C9 y c 0.17346f
.ends aoi

.subckt carry vdd vss a0 b0 c0 c1_b
M1000 a_55_50# a0 vdd vdd CMOSP w=3.6u l=0.18u ad=2.592p pd=5.04u as=2.592p ps=5.04u
M1001 c1_b b0 a_55_14# vss CMOSN w=1.8u l=0.18u ad=1.458p pd=3.42u as=1.296p ps=3.24u
M1002 vss b0 a_19_14# vss CMOSN w=1.8u l=0.18u ad=1.296p pd=3.24u as=1.296p ps=3.24u
M1003 a_19_50# a0 vdd vdd CMOSP w=3.6u l=0.18u ad=2.592p pd=5.04u as=2.916p ps=8.82u
M1004 a_19_14# c0 c1_b vss CMOSN w=1.8u l=0.18u ad=1.782p pd=5.58u as=1.458p ps=3.42u
M1005 c1_b b0 a_55_50# vdd CMOSP w=3.6u l=0.18u ad=2.916p pd=5.22u as=2.592p ps=5.04u
M1006 a_55_14# a0 vss vss CMOSN w=1.8u l=0.18u ad=1.296p pd=3.24u as=1.296p ps=3.24u
M1007 vdd b0 a_19_50# vdd CMOSP w=3.6u l=0.18u ad=2.592p pd=5.04u as=2.592p ps=5.04u
M1008 a_19_14# a0 vss vss CMOSN w=1.8u l=0.18u ad=1.296p pd=3.24u as=1.458p ps=5.22u
M1009 a_19_50# c0 c1_b vdd CMOSP w=3.6u l=0.18u ad=3.564p pd=9.18u as=2.916p ps=5.22u
C0 a_19_50# c0 0.10982f
C1 a_19_50# vdd 0.02398f
C2 vdd b0 0.22835f
C3 vss a_19_14# 0.04607f
C4 c0 c1_b 0.16688f
C5 a_19_50# b0 0.2086f
C6 vdd c1_b 0.03365f
C7 vdd a0 0.33998f
C8 a_19_50# c1_b 0.02197f
C9 b0 c1_b 0.16993f
C10 a_19_50# a_55_50# 0.01091f
C11 b0 a_55_50# 0.02749f
C12 a_19_50# a0 0.14733f
C13 a_55_14# a_19_14# 0.01246f
C14 b0 a0 0.02931f
C15 a0 a_55_50# 0.01272f
C16 vss c1_b 0.0139f
C17 c0 vdd 0.04941f
C18 a_19_14# c1_b 0.01936f
.ends carry

.subckt dff_output d clk q vdd vss
M1 n7 n9 n11 vdd CMOSP w=0.72u l=0.18u ad=0.7128p pd=3.42u as=0.5832p ps=3.06u
M2 n10 n9 n1 vss CMOSN w=0.36u l=0.18u ad=0.3564p pd=2.7u as=0.2916p ps=2.34u
C1 n1 vss 0.05509f
C2 n11 vdd 0.0656f
C3 n9 vdd 0.0835f
C4 n9 n9 0.02556f
C5 n9 n7 0.03137f
C6 vss n9 0.01602f
C7 n10 vss 0.05932f
C8 n7 vdd 0.07042f
C9 n9 n11 0.04499f
M3 n1 n9 n2 vss CMOSN w=0.36u l=0.18u ad=0.3564p pd=2.7u as=0.2916p ps=2.34u
C10 n1 vss 0.05932f
C11 n2 vss 0.05509f
C12 n9 vss 0.01602f
M4 n2 n9 n3 vss CMOSN w=0.36u l=0.18u ad=0.3564p pd=2.7u as=0.2916p ps=2.34u
C13 n2 vss 0.05932f
C14 n3 vss 0.05509f
C15 n9 vss 0.01602f
M5 n7 n9 n6 vss CMOSN w=1.08u l=0.18u ad=1.0692p pd=4.14u as=0.8748p ps=3.78u
C16 n7 vss 0.05932f
C17 n6 vss 0.05509f
C18 n9 vss 0.01602f
M6 n11 q vss vss CMOSN w=0.36u l=0.18u ad=0.3564p pd=2.7u as=0.2916p ps=2.34u
C19 n11 vss 0.05932f
C20 vss vss 0.05509f
C21 q vss 0.01602f
M7 q n7 vss vss CMOSN w=1.26u l=0.18u ad=1.2474p pd=4.5u as=1.0206p ps=4.14u
C22 q vss 0.05932f
C23 vss vss 0.05509f
C24 n7 vss 0.01602f
C25 n7 q 0.01591f
C26 n7 vss 0.01615f
M8 n7 n4 n11 vss CMOSN w=0.36u l=0.18u ad=0.3564p pd=2.7u as=0.2916p ps=2.34u
C27 n7 vss 0.05932f
C28 n11 vss 0.05509f
C29 n4 vss 0.01602f
M9 n0 clk vdd vdd CMOSP w=1.8u l=0.18u ad=1.782p pd=5.58u as=1.458p ps=5.22u
M10 n0 clk vss vss CMOSN w=1.08u l=0.18u ad=1.0692p pd=4.14u as=0.8748p ps=3.78u
C30 vss vss 0.05509f
C31 vdd vdd 0.0655f
C32 clk vdd 0.06911f
C33 clk clk 0.02556f
C34 clk n0 0.06714f
C35 vss clk 0.01602f
C36 n0 vss 0.05932f
C37 n0 vdd 0.07044f
C38 clk vdd 0.08675f
M11 n9 n0 vdd vdd CMOSP w=2.52u l=0.18u ad=2.4948p pd=7.02u as=2.0412p ps=6.66u
M12 n9 n0 vss vss CMOSN w=1.8u l=0.18u ad=1.782p pd=5.58u as=1.458p ps=5.22u
C39 n9 n0 0.043f
C40 vss vss 0.05509f
C41 vdd vdd 0.06535f
C42 n0 vdd 0.06164f
C43 vss n0 0.05014f
C44 n0 n0 0.02556f
C45 n0 n9 0.07091f
C46 vss n0 0.01602f
C47 n9 vss 0.05932f
C48 n9 vdd 0.07037f
C49 n0 vdd 0.08989f
M13 n8 n9 d vdd CMOSP w=2.16u l=0.18u ad=2.1384p pd=6.3u as=1.7496p ps=5.94u
M14 n4 n9 vss vss CMOSN w=1.44u l=0.18u ad=1.4256p pd=4.86u as=1.1664p ps=4.5u
C50 n4 n9 0.02612f
C51 vss vss 0.05509f
C52 d vdd 0.06543f
C53 n9 vdd 0.06538f
C54 vss n9 0.02756f
C55 n9 n9 0.02556f
C56 n9 n8 0.06905f
C57 vss n9 0.01602f
C58 n4 vss 0.05932f
C59 n8 vdd 0.07041f
C60 n9 d 0.08833f
M15 n4 n9 vdd vdd CMOSP w=2.16u l=0.18u ad=2.1384p pd=6.3u as=1.7496p ps=5.94u
M16 n4 n9 vss vss CMOSN w=1.44u l=0.18u ad=1.4256p pd=4.86u as=1.1664p ps=4.5u
C61 n4 n9 0.02612f
C62 vss vss 0.05509f
C63 vdd vdd 0.06543f
C64 n9 vdd 0.06538f
C65 vss n9 0.02756f
C66 n9 n9 0.02556f
C67 n9 n4 0.06905f
C68 vss n9 0.01602f
C69 n4 vss 0.05932f
C70 n4 vdd 0.07041f
C71 n9 vdd 0.08833f
M17 n6 n8 vdd vdd CMOSP w=1.44u l=0.18u ad=1.4256p pd=4.86u as=1.1664p ps=4.5u
M18 n8 n4 d vss CMOSN w=1.44u l=0.18u ad=1.4256p pd=4.86u as=1.1664p ps=4.5u
C72 n8 n4 0.02612f
C73 d vss 0.05509f
C74 vdd vdd 0.06553f
C75 n8 vdd 0.07284f
C76 d n4 0.02756f
C77 n8 n4 0.02556f
C78 n8 n6 0.06523f
C79 vss n4 0.01602f
C80 n8 vss 0.05932f
C81 n6 vdd 0.07044f
C82 n8 vdd 0.08516f
M19 n3 n6 vdd vdd CMOSP w=0.36u l=0.18u ad=0.3564p pd=2.7u as=0.2916p ps=2.34u
M20 n6 n8 vss vss CMOSN w=1.44u l=0.18u ad=1.4256p pd=4.86u as=1.1664p ps=4.5u
C83 n6 n8 0.02612f
C84 vss vss 0.05509f
C85 vdd vdd 0.06567f
C86 n6 vdd 0.08846f
C87 vss n8 0.02756f
C88 n6 n8 0.02556f
C89 n6 n3 0.01568f
C90 vss n8 0.01602f
C91 n6 vss 0.05932f
C92 n3 vdd 0.07044f
C93 n6 vdd 0.02249f
M21 n8 n4 n3 vdd CMOSP w=0.36u l=0.18u ad=0.3564p pd=2.7u as=0.2916p ps=2.34u
M22 n6 n8 vss vss CMOSN w=1.44u l=0.18u ad=1.4256p pd=4.86u as=1.1664p ps=4.5u
C94 n6 n8 0.02612f
C95 vss vss 0.05509f
C96 n3 vdd 0.06567f
C97 n4 vdd 0.08846f
C98 vss n8 0.02756f
C99 n4 n8 0.02556f
C100 n4 n8 0.01568f
C101 vss n8 0.01602f
C102 n6 vss 0.05932f
C103 n8 vdd 0.07044f
C104 n4 n3 0.02249f
M23 n7 n4 n6 vdd CMOSP w=2.16u l=0.18u ad=2.1384p pd=6.3u as=1.7496p ps=5.94u
M24 n3 n6 n5 vss CMOSN w=0.36u l=0.18u ad=0.3564p pd=2.7u as=0.2916p ps=2.34u
C105 n5 vss 0.05509f
C106 n6 vdd 0.06543f
C107 n4 vdd 0.06538f
C108 n4 n6 0.02556f
C109 n4 n7 0.06905f
C110 vss n6 0.01602f
C111 n3 vss 0.05932f
C112 n7 vdd 0.07041f
C113 n4 n6 0.08833f
M25 q n7 vdd vdd CMOSP w=2.52u l=0.18u ad=2.4948p pd=7.02u as=2.0412p ps=6.66u
M26 n5 n6 vss vss CMOSN w=0.36u l=0.18u ad=0.3564p pd=2.7u as=0.2916p ps=2.34u
C114 vss vss 0.05509f
C115 vdd vdd 0.06535f
C116 n7 vdd 0.06164f
C117 n7 n6 0.02556f
C118 n7 q 0.07091f
C119 vss n6 0.01602f
C120 n5 vss 0.05932f
C121 q vdd 0.07037f
C122 n7 vdd 0.08989f
M27 n11 q vdd vdd CMOSP w=0.72u l=0.18u ad=0.7128p pd=3.42u as=0.5832p ps=3.06u
M28 n8 n9 n10 vss CMOSN w=0.36u l=0.18u ad=0.3564p pd=2.7u as=0.2916p ps=2.34u
C123 n10 vss 0.05509f
C124 vdd vdd 0.0656f
C125 q vdd 0.0835f
C126 q n9 0.02556f
C127 q n11 0.03137f
C128 vss n9 0.01602f
C129 n8 vss 0.05932f
C130 n11 vdd 0.07042f
C131 q vdd 0.04499f
C132 q vdd 0.15725f
C133 n9 n8 0.05116f
C134 q n4 0.02055f
C135 n3 vdd 0.16346f
C136 n3 n4 0.03087f
C137 clk vss 0.10575f
C138 n7 vss 0.16147f
C139 n7 d 0.03078f
C140 n6 n7 0.06165f
C141 n3 n5 0.01032f
C142 q vss 0.04359f
C143 n11 n9 0.03104f
C144 q d 0.02047f
C145 n9 n10 0.08885f
C146 n6 q 0.86704f
C147 n3 vss 0.1087f
C148 n3 d 0.04085f
C149 n3 n6 1.33913f
C150 n0 n9 1.22841f
C151 n7 n8 0.06199f
C152 n1 n2 0.03698f
C153 q n8 0.84448f
C154 n4 vdd 0.18081f
C155 n3 n8 0.0411f
C156 n7 n11 1.01195f
C157 n2 n8 0.08944f
C158 n11 q 0.64402f
C159 vss vdd 0.11256f
C160 n7 n0 0.02047f
C161 d vdd 0.11378f
C162 n6 vdd 0.17379f
C163 n3 n11 0.46017f
C164 n4 vss 0.06702f
C165 q n0 0.01023f
C166 n4 d 0.03087f
C167 n6 n4 0.0411f
C168 n7 n9 0.07222f
C169 n3 n0 0.03061f
C170 n5 vss 0.01363f
C171 d n5 0.08944f
C172 n6 n5 0.02055f
C173 q n9 0.54902f
C174 n8 vdd 0.18132f
C175 d vss 0.02808f
C176 n6 vss 0.08911f
C177 n4 n8 0.04118f
C178 n3 n9 0.04101f
C179 n6 d 0.05099f
C180 n5 n8 0.10973f
C181 n2 n9 0.0208f
C182 n11 vdd 0.08571f
C183 n8 vss 0.08743f
C184 n11 n4 0.01023f
C185 d n8 0.65083f
C186 n6 n8 0.32306f
C187 n0 vdd 0.13164f
C188 n7 q 0.04093f
C189 n4 n0 1.07755f
C190 n3 n7 0.22179f
C191 n11 vss 0.01891f
C192 n9 vdd 0.20095f
C193 n10 vss 0.04347f
C194 n6 n11 0.03061f
C195 n3 q 0.02038f
C196 n1 n10 0.03689f
C197 n4 n9 0.17698f
C198 n0 vss 0.03848f
C199 n0 d 0.02038f
C200 n6 n0 0.04076f
C201 n2 n3 0.01032f
C202 n11 n8 0.03078f
C203 n10 n8 0.01032f
C204 n9 vss 0.09028f
C205 d n9 0.94798f
C206 n1 n9 0.02072f
C207 n6 n9 0.05116f
C208 clk vdd 0.0317f
C209 n0 n8 0.04085f
C210 n7 vdd 0.71087f
C211 n7 n4 0.04127f
.ends dff_output

.subckt dff_bit0 d clk q q_b vdd vss
M1 n0 n4 n1 vss CMOSN w=0.36u l=0.18u ad=0.3564p pd=2.7u as=0.2916p ps=2.34u
C1 vss n1 0.05509f
C2 n0 vss 0.05932f
C3 n4 vss 0.01602f
M2 n6 clk n7 vdd CMOSP w=0.72u l=0.18u ad=0.7128p pd=3.42u as=0.5832p ps=3.06u
M3 q n6 vss vss CMOSN w=1.53u l=0.18u ad=1.5147p pd=5.04u as=1.2393p ps=4.68u
C4 q vss 0.05932f
C5 vdd clk 0.0835f
C6 n6 vss 0.03327f
C7 clk n7 0.04499f
C8 vss vss 0.05509f
C9 clk n6 0.03137f
C10 vdd n7 0.0656f
C11 vdd n6 0.07042f
C12 clk n6 0.02556f
C13 n6 vss 0.01602f
C14 n6 q 0.03123f
M4 n0 n4 n3 vdd CMOSP w=2.25u l=0.18u ad=2.2275p pd=6.48u as=1.8225p ps=6.12u
M5 q n6 vss vss CMOSN w=1.44u l=0.18u ad=1.4256p pd=4.86u as=1.1664p ps=4.5u
C15 q vss 0.05932f
C16 vdd n4 0.06444f
C17 n6 vss 0.02756f
C18 n4 n3 0.08872f
C19 vss vss 0.05509f
C20 n4 n0 0.06951f
C21 vdd n3 0.06541f
C22 vdd n0 0.0704f
C23 n4 n6 0.02556f
C24 n6 vss 0.01602f
C25 n6 q 0.02612f
M6 n0 n4 n3 vdd CMOSP w=2.25u l=0.18u ad=2.2275p pd=6.48u as=1.8225p ps=6.12u
M7 n7 q vss vss CMOSN w=0.36u l=0.18u ad=0.3564p pd=2.7u as=0.2916p ps=2.34u
C26 n7 vss 0.05932f
C27 vdd n4 0.06444f
C28 n4 n3 0.08872f
C29 vss vss 0.05509f
C30 n4 n0 0.06951f
C31 vdd n3 0.06541f
C32 vdd n0 0.0704f
C33 n4 q 0.02556f
C34 q vss 0.01602f
M8 q_b n0 vdd vdd CMOSP w=3.6u l=0.18u ad=3.564p pd=9.18u as=2.916p ps=8.82u
M9 n6 n4 n7 vss CMOSN w=0.36u l=0.18u ad=0.3564p pd=2.7u as=0.2916p ps=2.34u
C35 n6 vss 0.05932f
C36 vdd n0 0.05093f
C37 n0 vdd 0.09459f
C38 vss n7 0.05509f
C39 n0 q_b 0.07652f
C40 vdd vdd 0.06512f
C41 vdd q_b 0.07027f
C42 n0 n4 0.02556f
C43 n4 vss 0.01602f
M10 n1 q_b vdd vdd CMOSP w=0.72u l=0.18u ad=0.7128p pd=3.42u as=0.5832p ps=3.06u
M11 n0 clk n3 vss CMOSN w=1.26u l=0.18u ad=1.2474p pd=4.5u as=1.0206p ps=4.14u
C44 n0 vss 0.05932f
C45 vdd q_b 0.0835f
C46 clk n3 0.01615f
C47 q_b vdd 0.04499f
C48 vss n3 0.05509f
C49 q_b n1 0.03137f
C50 vdd vdd 0.0656f
C51 vdd n1 0.07042f
C52 q_b clk 0.02556f
C53 clk vss 0.01602f
C54 clk n0 0.01591f
M12 q_b n0 vdd vdd CMOSP w=3.6u l=0.18u ad=3.564p pd=9.18u as=2.916p ps=8.82u
M13 n0 clk n3 vss CMOSN w=1.26u l=0.18u ad=1.2474p pd=4.5u as=1.0206p ps=4.14u
C55 n0 vss 0.05932f
C56 vdd n0 0.05093f
C57 clk n3 0.01615f
C58 n0 vdd 0.09459f
C59 vss n3 0.05509f
C60 n0 q_b 0.07652f
C61 vdd vdd 0.06512f
C62 vdd q_b 0.07027f
C63 n0 clk 0.02556f
C64 clk vss 0.01602f
C65 clk n0 0.01591f
M14 n0 clk n1 vdd CMOSP w=0.72u l=0.18u ad=0.7128p pd=3.42u as=0.5832p ps=3.06u
M15 q_b n0 vss vss CMOSN w=1.53u l=0.18u ad=1.5147p pd=5.04u as=1.2393p ps=4.68u
C66 q_b vss 0.05932f
C67 vdd clk 0.0835f
C68 n0 vss 0.03327f
C69 clk n1 0.04499f
C70 vss vss 0.05509f
C71 clk n0 0.03137f
C72 vdd n1 0.0656f
C73 vdd n0 0.07042f
C74 clk n0 0.02556f
C75 n0 vss 0.01602f
C76 n0 q_b 0.03123f
M16 q_b n0 vss vss CMOSN w=1.53u l=0.18u ad=1.5147p pd=5.04u as=1.2393p ps=4.68u
C77 vss vss 0.05509f
C78 q_b vss 0.05932f
C79 n0 vss 0.03327f
C80 n0 q_b 0.03123f
C81 n0 vss 0.01602f
M17 q_b n0 vss vss CMOSN w=1.44u l=0.18u ad=1.4256p pd=4.86u as=1.1664p ps=4.5u
C82 vss vss 0.05509f
C83 q_b vss 0.05932f
C84 n0 vss 0.02756f
C85 n0 q_b 0.02612f
C86 n0 vss 0.01602f
M18 n1 q_b vss vss CMOSN w=0.36u l=0.18u ad=0.3564p pd=2.7u as=0.2916p ps=2.34u
C87 vss vss 0.05509f
C88 n1 vss 0.05932f
C89 q_b vss 0.01602f
M19 n4 clk vdd vdd CMOSP w=2.88u l=0.18u ad=2.8512p pd=7.74u as=2.3328p ps=7.38u
M20 n4 clk vss vss CMOSN w=1.8u l=0.18u ad=1.782p pd=5.58u as=1.458p ps=5.22u
C90 n4 vss 0.05932f
C91 vdd clk 0.05791f
C92 clk vss 0.05014f
C93 clk vdd 0.09146f
C94 vss vss 0.05509f
C95 clk n4 0.07278f
C96 vdd vdd 0.06528f
C97 vdd n4 0.07034f
C98 clk clk 0.02556f
C99 clk vss 0.01602f
C100 clk n4 0.043f
M21 n2 clk d vdd CMOSP w=2.16u l=0.18u ad=2.1384p pd=6.3u as=1.7496p ps=5.94u
M22 n2 n4 d vss CMOSN w=1.08u l=0.18u ad=1.0692p pd=4.14u as=0.8748p ps=3.78u
C101 n2 vss 0.05932f
C102 vdd clk 0.06538f
C103 clk d 0.08833f
C104 vss d 0.05509f
C105 clk n2 0.06905f
C106 vdd d 0.06543f
C107 vdd n2 0.07041f
C108 clk n4 0.02556f
C109 n4 vss 0.01602f
M23 n3 n5 vdd vdd CMOSP w=2.88u l=0.18u ad=2.8512p pd=7.74u as=2.3328p ps=7.38u
M24 n5 n2 vss vss CMOSN w=1.08u l=0.18u ad=1.0692p pd=4.14u as=0.8748p ps=3.78u
C110 n5 vss 0.05932f
C111 vdd n5 0.05791f
C112 n5 vdd 0.09146f
C113 vss vss 0.05509f
C114 n5 n3 0.07278f
C115 vdd vdd 0.06528f
C116 vdd n3 0.07034f
C117 n5 n2 0.02556f
C118 n2 vss 0.01602f
M25 n5 n2 vdd vdd CMOSP w=2.88u l=0.18u ad=2.8512p pd=7.74u as=2.3328p ps=7.38u
M26 n5 n2 vss vss CMOSN w=1.08u l=0.18u ad=1.0692p pd=4.14u as=0.8748p ps=3.78u
C119 n5 vss 0.05932f
C120 vdd n2 0.05791f
C121 n2 vdd 0.09146f
C122 vss vss 0.05509f
C123 n2 n5 0.07278f
C124 vdd vdd 0.06528f
C125 vdd n5 0.07034f
C126 n2 n2 0.02556f
C127 n2 vss 0.01602f
M27 n2 n4 n3 vdd CMOSP w=0.72u l=0.18u ad=0.7128p pd=3.42u as=0.5832p ps=3.06u
M28 n3 n5 vss vss CMOSN w=1.44u l=0.18u ad=1.4256p pd=4.86u as=1.1664p ps=4.5u
C128 n3 vss 0.05932f
C129 vdd n4 0.0835f
C130 n5 vss 0.02756f
C131 n4 n3 0.04499f
C132 vss vss 0.05509f
C133 n4 n2 0.03137f
C134 vdd n3 0.0656f
C135 vdd n2 0.07042f
C136 n4 n5 0.02556f
C137 n5 vss 0.01602f
C138 n5 n3 0.02612f
M29 n6 n4 n5 vdd CMOSP w=2.25u l=0.18u ad=2.2275p pd=6.48u as=1.8225p ps=6.12u
M30 n3 n5 vss vss CMOSN w=1.44u l=0.18u ad=1.4256p pd=4.86u as=1.1664p ps=4.5u
C139 n3 vss 0.05932f
C140 vdd n4 0.06444f
C141 n5 vss 0.02756f
C142 n4 n5 0.08872f
C143 vss vss 0.05509f
C144 n4 n6 0.06951f
C145 vdd n5 0.06541f
C146 vdd n6 0.0704f
C147 n4 n5 0.02556f
C148 n5 vss 0.01602f
C149 n5 n3 0.02612f
M31 n6 n4 n5 vdd CMOSP w=2.25u l=0.18u ad=2.2275p pd=6.48u as=1.8225p ps=6.12u
M32 n2 clk n3 vss CMOSN w=0.36u l=0.18u ad=0.3564p pd=2.7u as=0.2916p ps=2.34u
C150 n2 vss 0.05932f
C151 vdd n4 0.06444f
C152 n4 n5 0.08872f
C153 vss n3 0.05509f
C154 n4 n6 0.06951f
C155 vdd n5 0.06541f
C156 vdd n6 0.0704f
C157 n4 clk 0.02556f
C158 clk vss 0.01602f
M33 q n6 vdd vdd CMOSP w=3.6u l=0.18u ad=3.564p pd=9.18u as=2.916p ps=8.82u
M34 n6 clk n5 vss CMOSN w=1.26u l=0.18u ad=1.2474p pd=4.5u as=1.0206p ps=4.14u
C159 n6 vss 0.05932f
C160 vdd n6 0.05093f
C161 clk n5 0.01615f
C162 n6 vdd 0.09459f
C163 vss n5 0.05509f
C164 n6 q 0.07652f
C165 vdd vdd 0.06512f
C166 vdd q 0.07027f
C167 n6 clk 0.02556f
C168 clk vss 0.01602f
C169 clk n6 0.01591f
M35 q n6 vdd vdd CMOSP w=3.6u l=0.18u ad=3.564p pd=9.18u as=2.916p ps=8.82u
M36 n6 clk n5 vss CMOSN w=1.26u l=0.18u ad=1.2474p pd=4.5u as=1.0206p ps=4.14u
C170 n6 vss 0.05932f
C171 vdd n6 0.05093f
C172 clk n5 0.01615f
C173 n6 vdd 0.09459f
C174 vss n5 0.05509f
C175 n6 q 0.07652f
C176 vdd vdd 0.06512f
C177 vdd q 0.07027f
C178 n6 clk 0.02556f
C179 clk vss 0.01602f
C180 clk n6 0.01591f
M37 n7 q vdd vdd CMOSP w=0.72u l=0.18u ad=0.7128p pd=3.42u as=0.5832p ps=3.06u
M38 q n6 vss vss CMOSN w=1.53u l=0.18u ad=1.5147p pd=5.04u as=1.2393p ps=4.68u
C181 q vss 0.05932f
C182 vdd q 0.0835f
C183 n6 vss 0.03327f
C184 q vdd 0.04499f
C185 vss vss 0.05509f
C186 q n7 0.03137f
C187 vdd vdd 0.0656f
C188 vdd n7 0.07042f
C189 q n6 0.02556f
C190 n6 vss 0.01602f
C191 n6 q 0.03123f
C192 n6 d 0.07163f
C193 n0 n1 0.50249f
C194 q n4 0.5951f
C195 q n5 0.41119f
C196 n4 n5 0.05108f
C197 vdd n2 0.13428f
C198 q n1 0.04085f
C199 n4 n1 0.05133f
C200 vdd vss 0.10362f
C201 n7 q_b 0.01015f
C202 clk n0 0.05159f
C203 n2 d 1.48012f
C204 n6 n0 0.8494f
C205 n3 vdd 0.23756f
C206 q clk 0.05175f
C207 vss d 0.02808f
C208 n4 clk 1.65989f
C209 clk n5 0.07222f
C210 n6 q 0.07171f
C211 n6 n4 0.07171f
C212 n6 n5 0.07188f
C213 clk n1 0.02063f
C214 n3 d 0.04076f
C215 n6 n1 0.43799f
C216 vdd q_b 0.10405f
C217 n7 vdd 0.15322f
C218 q n2 0.60865f
C219 vss n0 0.35687f
C220 n4 n2 0.04085f
C221 n5 n2 0.07205f
C222 n6 clk 0.07222f
C223 n7 d 0.0307f
C224 q vss 0.09785f
C225 n3 n0 0.12364f
C226 n4 vss 0.09742f
C227 vss n5 0.08615f
C228 vss n1 0.01844f
C229 q n3 0.07163f
C230 n3 n4 0.07163f
C231 n3 n5 1.24307f
C232 clk n2 0.0619f
C233 n3 n1 0.51649f
C234 n0 q_b 0.0614f
C235 n6 n2 0.06156f
C236 n7 n0 0.07205f
C237 clk vss 0.10829f
C238 vdd d 0.13424f
C239 q q_b 0.673f
C240 n4 q_b 0.62393f
C241 n6 vss 0.28876f
C242 q n7 0.05142f
C243 n4 n7 0.02047f
C244 n3 clk 0.09285f
C245 n7 n5 0.02047f
C246 q_b n1 0.05108f
C247 n6 n3 0.33933f
C248 n7 n1 0.45122f
C249 vss n2 0.06128f
C250 vdd n0 0.76348f
C251 clk q_b 0.03095f
C252 n7 clk 0.04144f
C253 n6 q_b 0.01015f
C254 n3 n2 0.04101f
C255 q vdd 0.17156f
C256 n4 vdd 0.24385f
C257 vdd n5 0.13425f
C258 n6 n7 0.19134f
C259 n3 vss 0.11218f
C260 vdd n1 0.08571f
C261 q d 0.05099f
C262 n4 d 1.48103f
C263 n5 d 0.06123f
C264 n7 n2 0.02047f
C265 vdd clk 0.44781f
C266 vss q_b 0.05099f
C267 n6 vdd 0.51754f
C268 n7 vss 0.07601f
C269 n3 q_b 0.97164f
C270 q n0 0.0822f
C271 clk d 0.04101f
C272 n4 n0 0.12364f
C273 n3 n7 1.20238f
.ends dff_bit0

.subckt dff_carry d clk q q_b vdd vss
M1 n0 n2 n1 vss CMOSN w=0.36u l=0.18u ad=0.3564p pd=2.7u as=0.2916p ps=2.34u
C1 vss n0 0.05932f
C2 n2 vss 0.01602f
C3 n1 vss 0.05509f
M2 n0 n2 n4 vdd CMOSP w=3.6u l=0.18u ad=3.564p pd=9.18u as=2.916p ps=8.82u
M3 q n6 vss vss CMOSN w=1.8u l=0.18u ad=1.782p pd=5.58u as=1.458p ps=5.22u
C4 n2 n0 0.07652f
C5 vdd n0 0.07027f
C6 n2 n6 0.02556f
C7 n2 vdd 0.05093f
C8 vss n6 0.01602f
C9 n6 vss 0.05014f
C10 vss vss 0.05509f
C11 n4 n2 0.09459f
C12 n6 q 0.043f
C13 n4 vdd 0.06512f
C14 vss q 0.05932f
M4 q_b n0 vdd vdd CMOSP w=3.6u l=0.18u ad=3.564p pd=9.18u as=2.916p ps=8.82u
M5 q n6 vss vss CMOSN w=1.8u l=0.18u ad=1.782p pd=5.58u as=1.458p ps=5.22u
C15 n0 q_b 0.07652f
C16 vdd q_b 0.07027f
C17 n0 n6 0.02556f
C18 n0 vdd 0.05093f
C19 vss n6 0.01602f
C20 n6 vss 0.05014f
C21 vss vss 0.05509f
C22 vdd n0 0.09459f
C23 n6 q 0.043f
C24 vdd vdd 0.06512f
C25 vss q 0.05932f
M6 q_b n0 vdd vdd CMOSP w=3.6u l=0.18u ad=3.564p pd=9.18u as=2.916p ps=8.82u
M7 n7 q vss vss CMOSN w=0.36u l=0.18u ad=0.3564p pd=2.7u as=0.2916p ps=2.34u
C26 n0 q_b 0.07652f
C27 vdd q_b 0.07027f
C28 n0 q 0.02556f
C29 n0 vdd 0.05093f
C30 vss q 0.01602f
C31 vss vss 0.05509f
C32 vdd n0 0.09459f
C33 vdd vdd 0.06512f
C34 vss n7 0.05932f
M8 n1 q_b vdd vdd CMOSP w=0.72u l=0.18u ad=0.7128p pd=3.42u as=0.5832p ps=3.06u
M9 n6 n2 n7 vss CMOSN w=0.36u l=0.18u ad=0.3564p pd=2.7u as=0.2916p ps=2.34u
C35 q_b n1 0.03137f
C36 vdd n1 0.07042f
C37 q_b n2 0.02556f
C38 q_b vdd 0.0835f
C39 vss n2 0.01602f
C40 vss n7 0.05509f
C41 vdd q_b 0.04499f
C42 vdd vdd 0.0656f
C43 vss n6 0.05932f
M10 n0 clk n4 vss CMOSN w=1.26u l=0.18u ad=1.2474p pd=4.5u as=1.0206p ps=4.14u
C44 clk n0 0.01591f
C45 vss n0 0.05932f
C46 clk vss 0.01602f
C47 n4 clk 0.01615f
C48 n4 vss 0.05509f
M11 n0 clk n1 vdd CMOSP w=0.72u l=0.18u ad=0.7128p pd=3.42u as=0.5832p ps=3.06u
M12 n0 clk n4 vss CMOSN w=1.26u l=0.18u ad=1.2474p pd=4.5u as=1.0206p ps=4.14u
C49 clk n0 0.03137f
C50 vdd n0 0.07042f
C51 clk clk 0.02556f
C52 clk vdd 0.0835f
C53 vss clk 0.01602f
C54 clk n4 0.01615f
C55 vss n4 0.05509f
C56 n1 clk 0.04499f
C57 clk n0 0.01591f
C58 n1 vdd 0.0656f
C59 vss n0 0.05932f
M13 q_b n0 vss vss CMOSN w=1.8u l=0.18u ad=1.782p pd=5.58u as=1.458p ps=5.22u
C60 n0 q_b 0.043f
C61 vss q_b 0.05932f
C62 n0 vss 0.01602f
C63 vss n0 0.05014f
C64 vss vss 0.05509f
M14 q_b n0 vss vss CMOSN w=1.8u l=0.18u ad=1.782p pd=5.58u as=1.458p ps=5.22u
C65 n0 q_b 0.043f
C66 vss q_b 0.05932f
C67 n0 vss 0.01602f
C68 vss n0 0.05014f
C69 vss vss 0.05509f
M15 q_b n0 vss vss CMOSN w=1.8u l=0.18u ad=1.782p pd=5.58u as=1.458p ps=5.22u
C70 n0 q_b 0.043f
C71 vss q_b 0.05932f
C72 n0 vss 0.01602f
C73 vss n0 0.05014f
C74 vss vss 0.05509f
M16 n1 q_b vss vss CMOSN w=0.36u l=0.18u ad=0.3564p pd=2.7u as=0.2916p ps=2.34u
C75 vss n1 0.05932f
C76 q_b vss 0.01602f
C77 vss vss 0.05509f
M17 n2 clk vdd vdd CMOSP w=2.88u l=0.18u ad=2.8512p pd=7.74u as=2.3328p ps=7.38u
M18 n2 clk vss vss CMOSN w=1.8u l=0.18u ad=1.782p pd=5.58u as=1.458p ps=5.22u
C78 clk n2 0.07278f
C79 vdd n2 0.07034f
C80 clk clk 0.02556f
C81 clk vdd 0.05791f
C82 vss clk 0.01602f
C83 clk vss 0.05014f
C84 vss vss 0.05509f
C85 vdd clk 0.09146f
C86 clk n2 0.043f
C87 vdd vdd 0.06528f
C88 vss n2 0.05932f
M19 n3 clk d vdd CMOSP w=2.16u l=0.18u ad=2.1384p pd=6.3u as=1.7496p ps=5.94u
M20 n3 n2 d vss CMOSN w=1.08u l=0.18u ad=1.0692p pd=4.14u as=0.8748p ps=3.78u
C89 clk n3 0.06905f
C90 vdd n3 0.07041f
C91 clk n2 0.02556f
C92 clk vdd 0.06538f
C93 vss n2 0.01602f
C94 vss d 0.05509f
C95 d clk 0.08833f
C96 d vdd 0.06543f
C97 vss n3 0.05932f
M21 n4 n5 vdd vdd CMOSP w=2.88u l=0.18u ad=2.8512p pd=7.74u as=2.3328p ps=7.38u
M22 n5 n3 vss vss CMOSN w=1.08u l=0.18u ad=1.0692p pd=4.14u as=0.8748p ps=3.78u
C98 n5 n4 0.07278f
C99 vdd n4 0.07034f
C100 n5 n3 0.02556f
C101 n5 vdd 0.05791f
C102 vss n3 0.01602f
C103 vss vss 0.05509f
C104 vdd n5 0.09146f
C105 vdd vdd 0.06528f
C106 vss n5 0.05932f
M23 n5 n3 vdd vdd CMOSP w=2.88u l=0.18u ad=2.8512p pd=7.74u as=2.3328p ps=7.38u
M24 n5 n3 vss vss CMOSN w=1.08u l=0.18u ad=1.0692p pd=4.14u as=0.8748p ps=3.78u
C107 n3 n5 0.07278f
C108 vdd n5 0.07034f
C109 n3 n3 0.02556f
C110 n3 vdd 0.05791f
C111 vss n3 0.01602f
C112 vss vss 0.05509f
C113 vdd n3 0.09146f
C114 vdd vdd 0.06528f
C115 vss n5 0.05932f
M25 n3 n2 n4 vdd CMOSP w=0.72u l=0.18u ad=0.7128p pd=3.42u as=0.5832p ps=3.06u
M26 n4 n5 vss vss CMOSN w=1.44u l=0.18u ad=1.4256p pd=4.86u as=1.1664p ps=4.5u
C116 n2 n3 0.03137f
C117 vdd n3 0.07042f
C118 n2 n5 0.02556f
C119 n2 vdd 0.0835f
C120 vss n5 0.01602f
C121 n5 vss 0.02756f
C122 vss vss 0.05509f
C123 n4 n2 0.04499f
C124 n5 n4 0.02612f
C125 n4 vdd 0.0656f
C126 vss n4 0.05932f
M27 n6 n2 n5 vdd CMOSP w=3.6u l=0.18u ad=3.564p pd=9.18u as=2.916p ps=8.82u
M28 n4 n5 vss vss CMOSN w=1.44u l=0.18u ad=1.4256p pd=4.86u as=1.1664p ps=4.5u
C127 n2 n6 0.07652f
C128 vdd n6 0.07027f
C129 n2 n5 0.02556f
C130 n2 vdd 0.05093f
C131 vss n5 0.01602f
C132 n5 vss 0.02756f
C133 vss vss 0.05509f
C134 n5 n2 0.09459f
C135 n5 n4 0.02612f
C136 n5 vdd 0.06512f
C137 vss n4 0.05932f
M29 q n6 vdd vdd CMOSP w=3.6u l=0.18u ad=3.564p pd=9.18u as=2.916p ps=8.82u
M30 n3 clk n4 vss CMOSN w=0.36u l=0.18u ad=0.3564p pd=2.7u as=0.2916p ps=2.34u
C138 n6 q 0.07652f
C139 vdd q 0.07027f
C140 n6 clk 0.02556f
C141 n6 vdd 0.05093f
C142 vss clk 0.01602f
C143 vss n4 0.05509f
C144 vdd n6 0.09459f
C145 vdd vdd 0.06512f
C146 vss n3 0.05932f
M31 q n6 vdd vdd CMOSP w=3.6u l=0.18u ad=3.564p pd=9.18u as=2.916p ps=8.82u
M32 n6 clk n5 vss CMOSN w=1.26u l=0.18u ad=1.2474p pd=4.5u as=1.0206p ps=4.14u
C147 n6 q 0.07652f
C148 vdd q 0.07027f
C149 n6 clk 0.02556f
C150 n6 vdd 0.05093f
C151 vss clk 0.01602f
C152 clk n5 0.01615f
C153 vss n5 0.05509f
C154 vdd n6 0.09459f
C155 clk n6 0.01591f
C156 vdd vdd 0.06512f
C157 vss n6 0.05932f
M33 n7 q vdd vdd CMOSP w=0.72u l=0.18u ad=0.7128p pd=3.42u as=0.5832p ps=3.06u
M34 n6 clk n5 vss CMOSN w=1.26u l=0.18u ad=1.2474p pd=4.5u as=1.0206p ps=4.14u
C158 q n7 0.03137f
C159 vdd n7 0.07042f
C160 q clk 0.02556f
C161 q vdd 0.0835f
C162 vss clk 0.01602f
C163 clk n5 0.01615f
C164 vss n5 0.05509f
C165 vdd q 0.04499f
C166 clk n6 0.01591f
C167 vdd vdd 0.0656f
C168 vss n6 0.05932f
M35 n6 clk n7 vdd CMOSP w=0.72u l=0.18u ad=0.7128p pd=3.42u as=0.5832p ps=3.06u
M36 q n6 vss vss CMOSN w=1.8u l=0.18u ad=1.782p pd=5.58u as=1.458p ps=5.22u
C169 clk n6 0.03137f
C170 vdd n6 0.07042f
C171 clk n6 0.02556f
C172 clk vdd 0.0835f
C173 vss n6 0.01602f
C174 n6 vss 0.05014f
C175 vss vss 0.05509f
C176 n7 clk 0.04499f
C177 n6 q 0.043f
C178 n7 vdd 0.0656f
C179 vss q 0.05932f
C180 q n0 0.09243f
C181 q d 0.05099f
C182 q q_b 0.66405f
C183 clk n7 0.04144f
C184 n6 n3 0.05125f
C185 n7 n0 0.08228f
C186 n7 d 0.0307f
C187 n7 q_b 0.01015f
C188 clk vdd 0.45684f
C189 vdd n0 0.85886f
C190 vdd d 0.13424f
C191 n1 q 0.04085f
C192 vdd q_b 0.1043f
C193 clk vss 0.10829f
C194 n2 n4 0.0614f
C195 n0 vss 0.37271f
C196 vss d 0.02808f
C197 q_b vss 0.05099f
C198 n1 n7 0.43333f
C199 n4 n3 0.05125f
C200 q n5 0.47388f
C201 clk n6 0.0619f
C202 n2 n3 0.04085f
C203 n6 n0 1.25408f
C204 vdd n1 0.08571f
C205 n6 d 0.06131f
C206 n7 n5 0.02047f
C207 n6 q_b 0.01015f
C208 n1 vss 0.01844f
C209 q n7 0.05142f
C210 vdd n5 0.1282f
C211 vss n5 0.08615f
C212 n1 n6 0.42009f
C213 vdd q 0.17156f
C214 clk n4 0.07214f
C215 q vss 0.09785f
C216 vdd n7 0.14837f
C217 n0 n4 0.08211f
C218 n4 d 0.05099f
C219 q_b n4 0.39686f
C220 clk n2 1.2493f
C221 n6 n5 0.06156f
C222 n7 vss 0.07601f
C223 n2 n0 0.08245f
C224 n2 d 1.48103f
C225 n2 q_b 0.05159f
C226 clk n3 0.0619f
C227 q n6 0.07171f
C228 n0 n3 0.01023f
C229 d n3 1.48012f
C230 vdd vss 0.10362f
C231 n7 n6 0.25403f
C232 n1 n4 0.0307f
C233 n1 n2 0.03087f
C234 vdd n6 0.18215f
C235 n4 n5 1.25322f
C236 n6 vss 0.28861f
C237 n2 n5 0.04085f
C238 q n4 0.07163f
C239 q n2 0.5951f
C240 clk n0 0.03104f
C241 clk d 0.04101f
C242 n3 n5 0.06173f
C243 n7 n4 1.24717f
C244 clk q_b 0.21025f
C245 n0 d 0.02055f
C246 n0 q_b 0.06156f
C247 n7 n2 0.02047f
C248 q n3 0.67134f
C249 vdd n4 0.19023f
C250 n7 n3 0.02047f
C251 vdd n2 0.20159f
C252 vss n4 0.11218f
C253 clk n1 0.02063f
C254 n1 n0 0.62787f
C255 n2 vss 0.09742f
C256 n1 q_b 0.62561f
C257 vdd n3 0.13428f
C258 clk n5 0.0619f
C259 n6 n4 0.32901f
C260 vss n3 0.06128f
C261 n0 n5 0.01023f
C262 d n5 0.05099f
C263 n6 n2 0.06148f
C264 clk q 0.05175f
.ends dff_carry

.subckt dff_input d clk q q_b vdd vss
M1 n0 n2 n4 vdd CMOSP w=3.6u l=0.18u ad=3.564p pd=9.18u as=2.916p ps=8.82u
M2 n7 q vss vss CMOSN w=0.36u l=0.18u ad=0.3564p pd=2.7u as=0.2916p ps=2.34u
C1 n7 vss 0.05932f
C2 vdd n4 0.06512f
C3 vdd n2 0.05093f
C4 vss vss 0.05509f
C5 vdd n0 0.07027f
C6 n4 n2 0.09459f
C7 q vss 0.01602f
C8 q n2 0.02556f
C9 n2 n0 0.07652f
M3 q_b n0 vdd vdd CMOSP w=2.7u l=0.18u ad=2.673p pd=7.38u as=2.187p ps=7.02u
M4 n6 n2 n7 vss CMOSN w=0.36u l=0.18u ad=0.3564p pd=2.7u as=0.2916p ps=2.34u
C10 n6 vss 0.05932f
C11 vdd vdd 0.06531f
C12 vdd n0 0.05978f
C13 n7 vss 0.05509f
C14 vdd q_b 0.07036f
C15 vdd n0 0.09068f
C16 n2 vss 0.01602f
C17 n2 n0 0.02556f
C18 n0 q_b 0.07185f
M5 q_b n0 vdd vdd CMOSP w=2.7u l=0.18u ad=2.673p pd=7.38u as=2.187p ps=7.02u
M6 n0 clk n4 vss CMOSN w=1.8u l=0.18u ad=1.782p pd=5.58u as=1.458p ps=5.22u
C19 n0 clk 0.043f
C20 n0 vss 0.05932f
C21 vdd vdd 0.06531f
C22 vdd n0 0.05978f
C23 clk n4 0.05014f
C24 n4 vss 0.05509f
C25 vdd q_b 0.07036f
C26 vdd n0 0.09068f
C27 clk vss 0.01602f
C28 clk n0 0.02556f
C29 n0 q_b 0.07185f
M7 n1 q_b vdd vdd CMOSP w=0.72u l=0.18u ad=0.7128p pd=3.42u as=0.5832p ps=3.06u
M8 q_b n0 vss vss CMOSN w=1.8u l=0.18u ad=1.782p pd=5.58u as=1.458p ps=5.22u
C30 q_b n0 0.043f
C31 q_b vss 0.05932f
C32 vdd vdd 0.0656f
C33 vdd q_b 0.0835f
C34 n0 vss 0.05014f
C35 vss vss 0.05509f
C36 vdd n1 0.07042f
C37 vdd q_b 0.04499f
C38 n0 vss 0.01602f
C39 n0 q_b 0.02556f
C40 q_b n1 0.03137f
M9 n1 q_b vss vss CMOSN w=0.36u l=0.18u ad=0.3564p pd=2.7u as=0.2916p ps=2.34u
C41 vss vss 0.05509f
C42 vss q_b 0.01602f
C43 vss n1 0.05932f
M10 n0 clk n1 vdd CMOSP w=0.72u l=0.18u ad=0.7128p pd=3.42u as=0.5832p ps=3.06u
M11 q_b n0 vss vss CMOSN w=1.8u l=0.18u ad=1.782p pd=5.58u as=1.458p ps=5.22u
C44 q_b n0 0.043f
C45 q_b vss 0.05932f
C46 vdd n1 0.0656f
C47 vdd clk 0.0835f
C48 n0 vss 0.05014f
C49 vss vss 0.05509f
C50 vdd n0 0.07042f
C51 n1 clk 0.04499f
C52 n0 vss 0.01602f
C53 n0 clk 0.02556f
C54 clk n0 0.03137f
M12 n0 n2 n1 vss CMOSN w=0.36u l=0.18u ad=0.3564p pd=2.7u as=0.2916p ps=2.34u
C55 n1 vss 0.05509f
C56 vss n2 0.01602f
C57 vss n0 0.05932f
M13 n2 clk vdd vdd CMOSP w=2.88u l=0.18u ad=2.8512p pd=7.74u as=2.3328p ps=7.38u
M14 n2 clk vss vss CMOSN w=1.8u l=0.18u ad=1.782p pd=5.58u as=1.458p ps=5.22u
C58 n2 clk 0.043f
C59 n2 vss 0.05932f
C60 vdd vdd 0.06528f
C61 vdd clk 0.05791f
C62 clk vss 0.05014f
C63 vss vss 0.05509f
C64 vdd n2 0.07034f
C65 vdd clk 0.09146f
C66 clk vss 0.01602f
C67 clk clk 0.02556f
C68 clk n2 0.07278f
M15 n3 clk d vdd CMOSP w=2.16u l=0.18u ad=2.1384p pd=6.3u as=1.7496p ps=5.94u
M16 n3 n2 d vss CMOSN w=1.08u l=0.18u ad=1.0692p pd=4.14u as=0.8748p ps=3.78u
C69 n3 vss 0.05932f
C70 vdd d 0.06543f
C71 vdd clk 0.06538f
C72 d vss 0.05509f
C73 vdd n3 0.07041f
C74 d clk 0.08833f
C75 n2 vss 0.01602f
C76 n2 clk 0.02556f
C77 clk n3 0.06905f
M17 n4 n5 vdd vdd CMOSP w=2.88u l=0.18u ad=2.8512p pd=7.74u as=2.3328p ps=7.38u
M18 n5 n3 vss vss CMOSN w=1.08u l=0.18u ad=1.0692p pd=4.14u as=0.8748p ps=3.78u
C78 n5 vss 0.05932f
C79 vdd vdd 0.06528f
C80 vdd n5 0.05791f
C81 vss vss 0.05509f
C82 vdd n4 0.07034f
C83 vdd n5 0.09146f
C84 n3 vss 0.01602f
C85 n3 n5 0.02556f
C86 n5 n4 0.07278f
M19 n5 n3 vdd vdd CMOSP w=2.88u l=0.18u ad=2.8512p pd=7.74u as=2.3328p ps=7.38u
M20 n5 n3 vss vss CMOSN w=1.08u l=0.18u ad=1.0692p pd=4.14u as=0.8748p ps=3.78u
C87 n5 vss 0.05932f
C88 vdd vdd 0.06528f
C89 vdd n3 0.05791f
C90 vss vss 0.05509f
C91 vdd n5 0.07034f
C92 vdd n3 0.09146f
C93 n3 vss 0.01602f
C94 n3 n3 0.02556f
C95 n3 n5 0.07278f
M21 n3 n2 n4 vdd CMOSP w=0.72u l=0.18u ad=0.7128p pd=3.42u as=0.5832p ps=3.06u
M22 n4 n5 vss vss CMOSN w=1.44u l=0.18u ad=1.4256p pd=4.86u as=1.1664p ps=4.5u
C96 n4 n5 0.02612f
C97 n4 vss 0.05932f
C98 vdd n4 0.0656f
C99 vdd n2 0.0835f
C100 n5 vss 0.02756f
C101 vss vss 0.05509f
C102 vdd n3 0.07042f
C103 n4 n2 0.04499f
C104 n5 vss 0.01602f
C105 n5 n2 0.02556f
C106 n2 n3 0.03137f
M23 n6 n2 n5 vdd CMOSP w=3.6u l=0.18u ad=3.564p pd=9.18u as=2.916p ps=8.82u
M24 n4 n5 vss vss CMOSN w=1.44u l=0.18u ad=1.4256p pd=4.86u as=1.1664p ps=4.5u
C107 n4 n5 0.02612f
C108 n4 vss 0.05932f
C109 vdd n5 0.06512f
C110 vdd n2 0.05093f
C111 n5 vss 0.02756f
C112 vss vss 0.05509f
C113 vdd n6 0.07027f
C114 n5 n2 0.09459f
C115 n5 vss 0.01602f
C116 n5 n2 0.02556f
C117 n2 n6 0.07652f
M25 q n6 vdd vdd CMOSP w=2.7u l=0.18u ad=2.673p pd=7.38u as=2.187p ps=7.02u
M26 n3 clk n4 vss CMOSN w=0.36u l=0.18u ad=0.3564p pd=2.7u as=0.2916p ps=2.34u
C118 n3 vss 0.05932f
C119 vdd vdd 0.06531f
C120 vdd n6 0.05978f
C121 n4 vss 0.05509f
C122 vdd q 0.07036f
C123 vdd n6 0.09068f
C124 clk vss 0.01602f
C125 clk n6 0.02556f
C126 n6 q 0.07185f
M27 q n6 vdd vdd CMOSP w=2.7u l=0.18u ad=2.673p pd=7.38u as=2.187p ps=7.02u
M28 n6 clk n5 vss CMOSN w=1.8u l=0.18u ad=1.782p pd=5.58u as=1.458p ps=5.22u
C127 n6 clk 0.043f
C128 n6 vss 0.05932f
C129 vdd vdd 0.06531f
C130 vdd n6 0.05978f
C131 clk n5 0.05014f
C132 n5 vss 0.05509f
C133 vdd q 0.07036f
C134 vdd n6 0.09068f
C135 clk vss 0.01602f
C136 clk n6 0.02556f
C137 n6 q 0.07185f
M29 n7 q vdd vdd CMOSP w=0.72u l=0.18u ad=0.7128p pd=3.42u as=0.5832p ps=3.06u
M30 q n6 vss vss CMOSN w=1.8u l=0.18u ad=1.782p pd=5.58u as=1.458p ps=5.22u
C138 q n6 0.043f
C139 q vss 0.05932f
C140 vdd vdd 0.0656f
C141 vdd q 0.0835f
C142 n6 vss 0.05014f
C143 vss vss 0.05509f
C144 vdd n7 0.07042f
C145 vdd q 0.04499f
C146 n6 vss 0.01602f
C147 n6 q 0.02556f
C148 q n7 0.03137f
M31 n6 clk n7 vdd CMOSP w=0.72u l=0.18u ad=0.7128p pd=3.42u as=0.5832p ps=3.06u
M32 q n6 vss vss CMOSN w=1.8u l=0.18u ad=1.782p pd=5.58u as=1.458p ps=5.22u
C149 q n6 0.043f
C150 q vss 0.05932f
C151 vdd n7 0.0656f
C152 vdd clk 0.0835f
C153 n6 vss 0.05014f
C154 vss vss 0.05509f
C155 vdd n6 0.07042f
C156 n7 clk 0.04499f
C157 n6 vss 0.01602f
C158 n6 clk 0.02556f
C159 clk n6 0.03137f
C160 n4 n0 0.09243f
C161 n4 n2 0.05125f
C162 n1 n0 0.02047f
C163 n3 n5 0.06173f
C164 n4 d 0.04076f
C165 clk vdd 0.39622f
C166 n2 n1 0.05133f
C167 vdd n6 0.43054f
C168 n2 n0 0.09277f
C169 n4 n3 0.04101f
C170 d n2 1.23018f
C171 n7 clk 0.0312f
C172 clk q_b 0.03095f
C173 n7 n6 0.13888f
C174 q_b n6 0.01015f
C175 clk vss 0.3745f
C176 n6 vss 0.13034f
C177 n2 n3 0.0411f
C178 n5 vdd 0.1282f
C179 d n3 1.22935f
C180 n4 vdd 0.23125f
C181 n7 n5 0.01023f
C182 n1 vdd 0.08571f
C183 clk q 0.0208f
C184 n6 q 0.06148f
C185 n5 vss 0.07383f
C186 n0 vdd 0.57244f
C187 n2 vdd 0.24312f
C188 n4 n7 1.58339f
C189 n4 q_b 0.78348f
C190 d vdd 0.13424f
C191 n7 n1 0.82885f
C192 n4 vss 0.09995f
C193 n1 q_b 0.05108f
C194 n7 n0 0.0926f
C195 n1 vss 0.01891f
C196 n0 q_b 0.05116f
C197 n3 vdd 0.13428f
C198 n7 n2 0.02055f
C199 n0 vss 0.21909f
C200 n2 q_b 0.48823f
C201 d n7 0.02047f
C202 n5 q 0.27557f
C203 n2 vss 0.08711f
C204 d vss 0.02808f
C205 n7 n3 0.01023f
C206 n4 q 0.05108f
C207 n1 q 0.04085f
C208 n3 vss 0.06128f
C209 clk n6 0.03112f
C210 n0 q 0.06165f
C211 n2 q 0.46997f
C212 d q 0.05099f
C213 n7 vdd 0.19441f
C214 n3 q 0.48318f
C215 q_b vdd 0.10405f
C216 vdd vss 0.01032f
C217 clk n5 0.02063f
C218 n5 n6 0.0411f
C219 n7 q_b 0.01015f
C220 n4 clk 0.04135f
C221 n4 n6 0.20338f
C222 n7 vss 0.06569f
C223 clk n1 0.02063f
C224 q_b vss 0.03952f
C225 n1 n6 0.80358f
C226 clk n0 0.03095f
C227 vdd q 0.17156f
C228 n0 n6 1.31511f
C229 clk n2 0.85592f
C230 n2 n6 0.06165f
C231 d clk 0.03078f
C232 d n6 0.05116f
C233 n7 q 0.05142f
C234 n4 n5 0.98199f
C235 clk n3 0.02063f
C236 q_b q 0.60007f
C237 n3 n6 0.04101f
C238 q vss 0.07607f
C239 n2 n5 0.0411f
C240 n4 n1 0.05108f
C241 d n5 0.05099f
.ends dff_input

.subckt inv vdd vss a y
M1000 y a vdd vdd CMOSP w=1.8u l=0.18u ad=1.215p pd=3.15u as=1.458p ps=5.22u
M1001 vss a y vss CMOSN w=1.08u l=0.18u ad=0.972p pd=3.96u as=0.729p ps=2.43u
M1002 vdd a y vdd CMOSP w=1.8u l=0.18u ad=1.62p pd=5.4u as=1.215p ps=3.15u
M1003 y a vss vss CMOSN w=1.08u l=0.18u ad=0.729p pd=2.43u as=0.8748p ps=3.78u
C0 vdd y 0.05368f
C1 vdd a 0.04667f
C2 y a 0.10921f
C3 y vss 0.01401f
C4 a vss 0.02454f
.ends inv

.subckt inv_strong vdd vss a y
M1000 y a vdd vdd CMOSP w=1.8u l=0.18u ad=1.215p pd=3.15u as=1.458p ps=5.22u
M1001 vss a y vss CMOSN w=1.44u l=0.18u ad=1.296p pd=4.68u as=0.972p ps=2.79u
M1002 vdd a y vdd CMOSP w=1.8u l=0.18u ad=1.62p pd=5.4u as=1.215p ps=3.15u
M1003 y a vss vss CMOSN w=1.44u l=0.18u ad=0.972p pd=2.79u as=1.1664p ps=4.5u
C0 vss a 0.04768f
C1 vdd a 0.04667f
C2 vss y 0.01403f
C3 vdd y 0.05368f
C4 y a 0.11209f
.ends inv_strong

.subckt sum_select vdd vss d0 d1 sel sel_b y
M1000 a_57_50# sel_b y vdd CMOSP w=3.6u l=0.18u ad=1.296p pd=4.32u as=2.592p ps=5.04u
M1001 y sel_b a_29_14# vss CMOSN w=1.8u l=0.18u ad=1.296p pd=3.24u as=0.648p ps=2.52u
M1002 vdd d1 a_57_50# vdd CMOSP w=3.6u l=0.18u ad=3.564p pd=9.18u as=1.296p ps=4.32u
M1003 a_29_50# d0 vdd vdd CMOSP w=3.6u l=0.18u ad=1.296p pd=4.32u as=2.916p ps=8.82u
M1004 y sel a_29_50# vdd CMOSP w=3.6u l=0.18u ad=2.592p pd=5.04u as=1.296p ps=4.32u
M1005 a_57_14# sel y vss CMOSN w=1.8u l=0.18u ad=0.648p pd=2.52u as=1.296p ps=3.24u
M1006 vss d1 a_57_14# vss CMOSN w=1.8u l=0.18u ad=1.782p pd=5.58u as=0.648p ps=2.52u
M1007 a_29_14# d0 vss vss CMOSN w=1.8u l=0.18u ad=0.648p pd=2.52u as=1.458p ps=5.22u
C0 vss y 0.01388f
C1 a_29_50# d0 0.02027f
C2 sel vdd 0.06981f
C3 sel sel_b 0.09086f
C4 sel y 0.26145f
C5 sel a_57_14# 0.0115f
C6 vdd d0 0.23527f
C7 vdd sel_b 0.11625f
C8 a_57_50# sel_b 0.01152f
C9 y vdd 0.03466f
C10 y sel_b 0.17234f
C11 d1 vdd 0.18646f
C12 d1 sel_b 0.07547f
C13 d1 a_57_50# 0.01679f
C14 sel vss 0.04717f
C15 a_29_50# sel 0.01482f
C16 sel d0 0.11034f
C17 vss sel_b 0.01556f
.ends sum_select

.subckt nand2 vdd vss a b y
M1000 y a vdd vdd CMOSP w=2.52u l=0.18u ad=1.5876p pd=3.78u as=2.0412p ps=6.66u
M1001 y b a_19_14# vss CMOSN w=1.8u l=0.18u ad=1.458p pd=5.22u as=1.134p ps=3.06u
M1002 vdd b y vdd CMOSP w=2.52u l=0.18u ad=2.0412p pd=6.66u as=1.5876p ps=3.78u
M1003 a_19_14# a vss vss CMOSN w=1.8u l=0.18u ad=1.134p pd=3.06u as=1.458p ps=5.22u
C0 vdd b 0.02409f
C1 a vss 0.06769f
C2 y b 0.06686f
C3 vdd y 0.17651f
C4 b vss 0.01602f
C5 y vss 0.04129f
C6 a vdd 0.02409f
C7 a a_19_14# 0.01006f
.ends nand2

.subckt nor2 vdd vss a b y
M1000 vdd a a_51_50# vdd CMOSP w=3.6u l=0.18u ad=2.916p pd=8.82u as=2.268p ps=4.86u
M1001 a_19_50# a vdd vdd CMOSP w=3.6u l=0.18u ad=2.268p pd=4.86u as=2.916p ps=8.82u
M1002 y b vss vss CMOSN w=1.08u l=0.18u ad=0.6804p pd=2.34u as=0.6804p ps=2.34u
M1003 vss b y vss CMOSN w=1.08u l=0.18u ad=0.6804p pd=2.34u as=0.6804p ps=2.34u
M1004 a_51_50# b y vdd CMOSP w=3.6u l=0.18u ad=2.268p pd=4.86u as=2.268p ps=4.86u
M1005 y b a_19_50# vdd CMOSP w=3.6u l=0.18u ad=2.268p pd=4.86u as=2.268p ps=4.86u
M1006 vss a y vss CMOSN w=1.08u l=0.18u ad=0.8748p pd=3.78u as=0.6804p ps=2.34u
M1007 y a vss vss CMOSN w=1.08u l=0.18u ad=0.6804p pd=2.34u as=0.8748p ps=3.78u
C0 b y 0.22132f
C1 a_19_50# a 0.02603f
C2 y a 0.02055f
C3 vdd b 0.07181f
C4 b a_51_50# 0.01867f
C5 vdd a 0.21834f
C6 b a 0.01381f
C7 a_51_50# a 0.01432f
C8 vss y 0.08787f
.ends nor2

.subckt oai vdd vss y b c a
M1000 y b a_20_14# vss CMOSN w=1.8u l=0.18u ad=1.458p pd=3.42u as=1.458p ps=3.42u
M1001 y a vdd vdd CMOSP w=2.88u l=0.18u ad=2.3328p pd=4.5u as=2.592p ps=7.56u
M1002 a_20_14# c y vss CMOSN w=1.8u l=0.18u ad=1.944p pd=5.76u as=1.458p ps=3.42u
M1003 a_40_50# b y vdd CMOSP w=2.88u l=0.18u ad=2.3328p pd=4.5u as=2.3328p ps=4.5u
M1004 a_20_14# a vss vss CMOSN w=1.8u l=0.18u ad=1.458p pd=3.42u as=1.62p ps=5.4u
M1005 vdd c a_40_50# vdd CMOSP w=2.88u l=0.18u ad=3.1104p pd=7.92u as=2.3328p ps=4.5u
C0 a_40_50# c 0.01546f
C1 vdd y 0.0414f
C2 y b 0.26044f
C3 y vss 0.0139f
C4 y a_20_14# 0.01947f
C5 y a 0.14182f
C6 a_40_50# b 0.01564f
C7 vdd c 0.1731f
C8 vdd b 0.08136f
C9 a_20_14# vss 0.02774f
C10 vdd a 0.20599f
C11 a_40_50# y 0.03577f
C12 y c 0.10814f
.ends oai

.subckt aoi_large vdd vss y b c a
M1000 a_19_50# c y vdd CMOSP w=3.6u l=0.18u ad=2.592p pd=5.04u as=2.592p ps=5.04u
M1001 a_73_14# c vss vss CMOSN w=1.8u l=0.18u ad=1.296p pd=3.24u as=1.296p ps=3.24u
M1002 vss a y vss CMOSN w=1.8u l=0.18u ad=1.782p pd=5.58u as=1.296p ps=3.24u
M1003 a_37_14# b y vss CMOSN w=1.8u l=0.18u ad=1.296p pd=3.24u as=1.296p ps=3.24u
M1004 a_19_50# a vdd vdd CMOSP w=3.6u l=0.18u ad=2.592p pd=5.04u as=2.916p ps=8.82u
M1005 a_19_50# b y vdd CMOSP w=3.6u l=0.18u ad=2.592p pd=5.04u as=2.592p ps=5.04u
M1006 y c a_19_50# vdd CMOSP w=3.6u l=0.18u ad=2.592p pd=5.04u as=2.592p ps=5.04u
M1007 vdd a a_19_50# vdd CMOSP w=3.6u l=0.18u ad=3.564p pd=9.18u as=2.592p ps=5.04u
M1008 vss c a_37_14# vss CMOSN w=1.8u l=0.18u ad=1.296p pd=3.24u as=1.296p ps=3.24u
M1009 y b a_19_50# vdd CMOSP w=3.6u l=0.18u ad=2.592p pd=5.04u as=2.592p ps=5.04u
M1010 y a vss vss CMOSN w=1.8u l=0.18u ad=1.296p pd=3.24u as=1.458p ps=5.22u
M1011 y b a_73_14# vss CMOSN w=1.8u l=0.18u ad=1.296p pd=3.24u as=1.296p ps=3.24u
C0 a_19_50# b 0.30789f
C1 c y 0.29897f
C2 c vdd 0.09313f
C3 a_19_50# y 0.05011f
C4 b y 0.44205f
C5 b vdd 0.07635f
C6 a_73_14# a 0.01247f
C7 a y 0.17906f
C8 a a_37_14# 0.01247f
C9 vss a 0.14274f
C10 vss y 0.02788f
C11 a vdd 0.04909f
C12 vdd y 0.04397f
C13 a_19_50# c 0.17185f
.ends aoi_large

.subckt sum_xor vdd vss s p pb c c_b
M1000 p c_b s vss CMOSN w=2.16u l=0.18u ad=2.3328p pd=6.48u as=1.7496p ps=3.78u
M1001 s c_b pb vdd CMOSP w=3.24u l=0.18u ad=2.6244p pd=4.86u as=2.916p ps=8.28u
M1002 p c s vdd CMOSP w=3.24u l=0.18u ad=3.4992p pd=8.64u as=2.6244p ps=4.86u
M1003 s c pb vss CMOSN w=2.16u l=0.18u ad=1.7496p pd=3.78u as=1.944p ps=6.12u
C0 c_b pb 0.06962f
C1 vss p 0.0289f
C2 c p 0.11135f
C3 vdd pb 0.04083f
C4 c_b s 0.13046f
C5 c_b vdd 0.11806f
C6 c vss 0.01571f
C7 c_b p 0.09238f
C8 pb vss 0.01381f
C9 c pb 0.11327f
C10 c c_b 0.03494f
C11 s vss 0.02866f
C12 c s 0.26446f
C13 c vdd 0.05885f
.ends sum_xor

.subckt xor vdd vss a a_b b b_b p pb
M1000 a b_b p vss CMOSN w=1.8u l=0.18u ad=1.944p pd=5.76u as=1.458p ps=3.42u
M1001 p b_b a_b vdd CMOSP w=3.6u l=0.18u ad=2.916p pd=5.22u as=3.24p ps=9u
M1002 pb p vss vss CMOSN w=1.8u l=0.18u ad=1.62p pd=5.4u as=1.296p ps=5.04u
M1003 a b p vdd CMOSP w=3.6u l=0.18u ad=3.888p pd=9.36u as=2.916p ps=5.22u
M1004 pb p vdd vdd CMOSP w=3.6u l=0.18u ad=3.24p pd=9u as=2.592p ps=8.64u
M1005 p b a_b vss CMOSN w=1.8u l=0.18u ad=1.458p pd=3.42u as=1.62p ps=5.4u
C0 pb vss 0.01404f
C1 vdd b 0.04753f
C2 pb p 0.24086f
C3 vdd a_b 0.03632f
C4 b a 0.05764f
C5 vdd b_b 0.05714f
C6 a vss 0.02844f
C7 b_b a 0.10349f
C8 vdd p 0.32769f
C9 a p 0.01488f
C10 b a_b 0.14129f
C11 b vss 0.03123f
C12 b b_b 0.08691f
C13 a_b vss 0.01381f
C14 a_b b_b 0.11966f
C15 b_b vss 0.01556f
C16 b p 0.18079f
C17 p vss 0.01704f
C18 b_b p 0.18971f
C19 vdd pb 0.04274f
.ends xor
