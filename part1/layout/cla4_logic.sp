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
C0 a1 p1/b_b 0.17966f
C1 c4 vss 0.03197f
C2 p1/pb t0/y 0.01023f
C3 t_carry/y c3_gate/a 0.01032f
C4 s3 vdd 0.29659f
C5 s1 c1_inv/y 0.0104f
C6 vdd g0/y 0.08144f
C7 p1/pb c0 0.01023f
C8 g10_inv/y p1/pb 0.01023f
C9 c1_inv/y p0/pb 0.01023f
C10 a2 vdd 0.15705f
C11 t_32/y vss 0.01814f
C12 p3/pb p3/p 1.74582f
C13 p0/a_b vdd 0.07817f
C14 t10_inv/y g_crit/y 0.01032f
C15 c4_gate/b c0_inv/y 0.01006f
C16 p3/p g3/y 0.49122f
C17 c3_gate/a g2/y 0.36436f
C18 p3/b_b vss 0.03243f
C19 p2/p s2 0.02072f
C20 g_carry/y t_32/y 0.0104f
C21 t10_inv/y g1/y 0.03087f
C22 g_carry/y vss 0.01568f
C23 p1/b_b t1/y 0.02047f
C24 c1_inv/y a0 0.02055f
C25 c1_inv/a b0 0.02038f
C26 p1/pb t10_inv/y 0.01015f
C27 p2/p vdd 0.31086f
C28 p3/p a3 0.0203f
C29 p2/b_b vss 0.03243f
C30 p2/pb c0_inv/y 0.01032f
C31 s2 vdd 0.06882f
C32 p1/pb c2_inv/a 0.01032f
C33 c1_inv/a p0/p 0.0104f
C34 c4 p3/p 0.0104f
C35 b2 t2/y 0.02072f
C36 t_32/y p3/p 0.03087f
C37 c3_inv/a c3_gate/a 0.36891f
C38 p1/p g1/y 0.51032f
C39 a2 p2/pb 0.0203f
C40 b0 vss 0.03382f
C41 p3/p vss 0.06317f
C42 p3/a_b b3 0.43003f
C43 g_crit/y g0/y 0.02021f
C44 p2/a_b b2 0.43898f
C45 p1/p p1/pb 1.7145f
C46 p3/b_b p3/p 0.01032f
C47 t10_inv/y t2/y 0.0208f
C48 p1/pb c0_inv/y 0.01023f
C49 c1_inv/y c0 0.21657f
C50 c1_inv/a p0/pb 0.01032f
C51 vss c3_gate/a 0.03259f
C52 g1/y g0/y 0.02047f
C53 p0/p vss 0.07993f
C54 b1 p1/p 0.0203f
C55 c4_gate/b vdd 0.31477f
C56 vss p1/b_b 0.03243f
C57 p1/a_b p1/p 0.02021f
C58 p1/pb g0/y 0.01032f
C59 p2/p p2/pb 1.73017f
C60 g_carry/y c3_gate/a 0.32055f
C61 t_carry/y c0 0.0104f
C62 g10_inv/y t_carry/y 0.02063f
C63 s1 vss 0.01599f
C64 vss p0/pb 0.06333f
C65 p2/pb s2 0.04089f
C66 c1_inv/a a0 0.02038f
C67 g10_inv/y g2/y 0.01015f
C68 t0/y t1/y 0.04161f
C69 vss p0/b_b 0.03212f
C70 p2/pb vdd 0.31311f
C71 vdd g_crit/y 0.06809f
C72 p3/a_b p3/pb 0.02021f
C73 a2 t2/y 0.02055f
C74 b2 g2/y 0.01023f
C75 p3/a_b g3/y 0.01023f
C76 t_carry/y t10_inv/y 0.1164f
C77 b0 p0/p 0.0203f
C78 a0 vss 0.03412f
C79 g1/y vdd 0.08206f
C80 c3_gate/a c3_gate/b 0.02072f
C81 g_32/y vdd 0.09011f
C82 p2/a_b a2 0.54538f
C83 p1/p c1_inv/y 0.0104f
C84 t10_inv/y g2/y 0.01032f
C85 c1_inv/y c0_inv/y 0.89212f
C86 c1_inv/a c0 0.09251f
C87 p1/pb vdd 0.31311f
C88 c2_inv/y vss 0.03182f
C89 a1 p1/p 0.0203f
C90 t10_inv/y t1/y 0.15826f
C91 p3/a_b a3 0.53643f
C92 b0 p0/pb 0.0203f
C93 b1 vdd 0.15551f
C94 c3_inv/y c0_inv/y 0.18682f
C95 c4_gate/b g_32/y 0.02072f
C96 p2/p t2/y 0.02047f
C97 t3/y vdd 0.23515f
C98 p1/a_b vdd 0.07817f
C99 p1/p t_carry/y 0.01032f
C100 s3 c3_inv/y 0.0104f
C101 b0 p0/b_b 0.80685f
C102 g10_inv/y vss 0.01583f
C103 p0/p p0/pb 1.68844f
C104 vss c0 0.09637f
C105 p2/a_b p2/p 0.02021f
C106 p3/a_b vss 0.01568f
C107 vdd t2/y 0.09077f
C108 p1/p t1/y 0.02038f
C109 a0 b0 0.31966f
C110 b2 vss 0.03382f
C111 p0/p p0/b_b 0.01023f
C112 p3/b_b p3/a_b 0.0104f
C113 g10_inv/y g_carry/y 0.49335f
C114 g_carry/y c0 0.0104f
C115 p2/a_b vdd 0.07817f
C116 g1/y g_crit/y 0.46472f
C117 a2 g2/y 0.01032f
C118 p3/pb s3 0.04089f
C119 vdd b3 0.14528f
C120 t1/y g0/y 0.03053f
C121 a0 p0/p 0.0203f
C122 p2/p c3_inv/y 0.01032f
C123 t10_inv/y vss 0.01599f
C124 p0/pb p0/b_b 0.01023f
C125 c4_gate/a c0_inv/y 0.01023f
C126 s2 c3_inv/y 0.02072f
C127 c1_inv/a c0_inv/y 0.0307f
C128 c1_inv/y vdd 0.23221f
C129 p2/p t_carry/y 0.01023f
C130 p2/b_b b2 0.78895f
C131 c2_inv/a vss 0.03412f
C132 p1/pb g1/y 0.02038f
C133 s0 p0/p 0.30477f
C134 t0/y b0 0.02072f
C135 a0 p0/pb 0.0203f
C136 b0 c0 0.256f
C137 g_carry/y t10_inv/y 0.02072f
C138 a1 vdd 0.15705f
C139 c3_inv/a c0_inv/y 0.02063f
C140 c3_inv/y vdd 0.07898f
C141 b1 g1/y 0.01023f
C142 c3_gate/b c0 0.01032f
C143 p2/p g2/y 0.85343f
C144 p3/a_b p3/p 0.02021f
C145 g_32/y t3/y 0.2251f
C146 p1/a_b g1/y 0.01023f
C147 p1/p vss 0.06317f
C148 t0/y p0/p 0.01023f
C149 t_carry/y vdd 0.07913f
C150 s1 c2_inv/y 0.02072f
C151 a0 p0/b_b 0.20472f
C152 b1 p1/pb 0.0203f
C153 p2/pb t2/y 0.02063f
C154 vss c0_inv/y 0.0787f
C155 p0/p c0 0.04118f
C156 c4 s3 0.0104f
C157 p1/a_b p1/pb 0.02021f
C158 p2/a_b p2/pb 0.02021f
C159 vdd g2/y 0.15927f
C160 s3 vss 0.01599f
C161 vss g0/y 0.01583f
C162 b1 p1/a_b 0.44793f
C163 p3/pb vdd 0.31241f
C164 a2 vss 0.03412f
C165 g_32/y t2/y 0.01032f
C166 p1/p g_carry/y 0.02055f
C167 vdd t1/y 0.01271f
C168 p0/a_b vss 0.01568f
C169 t0/y p0/pb 0.01032f
C170 c0 p0/pb 0.0411f
C171 g3/y vdd 0.09126f
C172 t10_inv/y c3_gate/a 0.01023f
C173 p2/p c3_inv/a 0.01032f
C174 t0/y p0/b_b 0.02038f
C175 g_carry/y g0/y 0.02013f
C176 c0 p0/b_b 0.71808f
C177 c4_gate/a vdd 0.01089f
C178 c4_gate/b p3/pb 0.02055f
C179 s2 c3_inv/a 0.02072f
C180 p2/pb c3_inv/y 0.01032f
C181 t3/y t2/y 0.11748f
C182 c1_inv/a vdd 0.30231f
C183 p2/b_b a2 0.1546f
C184 vdd a3 0.14665f
C185 p2/p vss 0.06302f
C186 t0/y a0 0.02055f
C187 a0 c0 0.03061f
C188 b0 c0_inv/y 0.01032f
C189 t_carry/y p2/pb 0.01023f
C190 c3_inv/a vdd 0.14592f
C191 a1 g1/y 0.01032f
C192 s2 vss 0.01599f
C193 t3/y b3 0.02072f
C194 c3_gate/b c0_inv/y 0.01032f
C195 c1_inv/y p1/pb 0.0104f
C196 c4 vdd 0.14737f
C197 c4_gate/a c4_gate/b 0.02072f
C198 s3 p3/p 0.02072f
C199 c3_gate/a c0_inv/y 0.01032f
C200 t_32/y vdd 0.30396f
C201 b0 g0/y 0.01023f
C202 s1 c2_inv/a 0.02072f
C203 p2/p g_carry/y 0.01032f
C204 a1 p1/pb 0.0203f
C205 p2/pb g2/y 0.02038f
C206 c2_inv/y c0 0.01023f
C207 p0/p c0_inv/y 0.02055f
C208 vss vdd 1.54418f
C209 s0 c0 0.03111f
C210 p0/a_b b0 0.45688f
C211 p1/p p1/b_b 0.01032f
C212 a1 b1 0.05175f
C213 g_crit/y t1/y 0.1782f
C214 p2/b_b p2/p 0.01032f
C215 p3/b_b vdd 0.14601f
C216 p1/pb t_carry/y 0.01032f
C217 p0/p g0/y 0.53716f
C218 a1 p1/a_b 0.59658f
C219 g_32/y g2/y 0.03306f
C220 s1 p1/p 0.02072f
C221 c4 c4_gate/b 0.10524f
C222 p0/a_b p0/p 0.02021f
C223 t0/y c0 0.01023f
C224 g1/y t1/y 0.04118f
C225 g_carry/y vdd 0.07883f
C226 c4_gate/b t_32/y 0.48699f
C227 c0_inv/y p0/pb 0.03078f
C228 c4_gate/b vss 0.01583f
C229 g_32/y g3/y 0.43744f
C230 p2/b_b vdd 0.14592f
C231 p1/pb t1/y 0.02055f
C232 p0/pb g0/y 0.02038f
C233 c0_inv/y p0/b_b 0.0104f
C234 p2/p c3_gate/b 0.02055f
C235 p0/a_b p0/pb 0.02021f
C236 b1 t1/y 0.02072f
C237 p2/pb c3_inv/a 0.01032f
C238 p3/pb t3/y 0.02063f
C239 c2_inv/a c2_inv/y 0.38529f
C240 g0/y p0/b_b 0.01023f
C241 t10_inv/y t0/y 0.17873f
C242 g3/y t3/y 0.04127f
C243 a0 c0_inv/y 0.01032f
C244 b0 vdd 0.16641f
C245 p0/a_b p0/b_b 0.0104f
C246 p3/p vdd 0.29129f
C247 g10_inv/y t10_inv/y 0.01032f
C248 p2/pb vss 0.06333f
C249 c3_gate/b vdd 0.01098f
C250 vss g_crit/y 0.0166f
C251 g2/y t2/y 0.05167f
C252 p1/p c2_inv/y 0.01032f
C253 c3_gate/a vdd 0.14673f
C254 a0 g0/y 0.01032f
C255 c2_inv/a c0 0.01023f
C256 c2_inv/y c0_inv/y 0.01023f
C257 p0/p vdd 0.37933f
C258 p0/a_b a0 0.56328f
C259 g_32/y t_32/y 0.03112f
C260 g3/y t2/y 0.01032f
C261 g_32/y vss 0.01599f
C262 g1/y vss 0.01583f
C263 p2/a_b g2/y 0.01023f
C264 t3/y a3 0.02055f
C265 p1/b_b vdd 0.14592f
C266 g_carry/y p2/pb 0.01032f
C267 c4_gate/b p3/p 0.02055f
C268 g_carry/y g_crit/y 0.26256f
C269 p3/pb b3 0.0203f
C270 p1/p t0/y 0.01015f
C271 p1/pb vss 0.06333f
C272 p1/p c0 0.01023f
C273 g10_inv/y p1/p 0.01023f
C274 p2/b_b p2/pb 0.01032f
C275 t0/y c0_inv/y 0.01032f
C276 s1 vdd 0.06882f
C277 g3/y b3 0.01023f
C278 c0_inv/y c0 2.463f
C279 vdd p0/pb 0.31311f
C280 b1 vss 0.03382f
C281 g_32/y g_carry/y 0.0104f
C282 g_carry/y g1/y 0.10506f
C283 p1/a_b vss 0.01568f
C284 t0/y g0/y 0.02072f
C285 p1/pb g_carry/y 0.02055f
C286 c0 g0/y 0.01023f
C287 g10_inv/y g0/y 0.18954f
C288 vdd p0/b_b 0.14438f
C289 p0/a_b c0 0.01023f
C290 p3/b_b t3/y 0.02047f
C291 p3/pb c3_inv/y 0.0104f
C292 a1 t1/y 0.02055f
C293 a3 b3 0.05175f
C294 p2/pb c3_gate/b 0.02055f
C295 p2/p c2_inv/y 0.0104f
C296 p1/p t10_inv/y 0.01006f
C297 a2 b2 0.05175f
C298 vss t2/y 0.01675f
C299 a0 vdd 0.16794f
C300 c2_inv/y s2 0.0104f
C301 c1_inv/a c1_inv/y 1.08471f
C302 p2/a_b vss 0.01568f
C303 p1/p c2_inv/a 0.01032f
C304 t10_inv/y g0/y 0.02072f
C305 vss b3 0.03382f
C306 c2_inv/a c0_inv/y 0.01023f
C307 c2_inv/y vdd 0.15754f
C308 g_carry/y t2/y 0.02021f
C309 g3/y g2/y 0.01023f
C310 c4_gate/a t_carry/y 0.09967f
C311 p3/b_b b3 0.78f
C312 p3/pb g3/y 0.01006f
C313 c3_inv/a c3_inv/y 0.47119f
C314 t_crit/y g_crit/y 0.0104f
C315 g1/y p1/b_b 0.01032f
C316 p2/b_b t2/y 0.02047f
C317 p3/p t3/y 0.02047f
C318 p2/p b2 0.0203f
C319 c1_inv/y vss 0.04703f
C320 p1/p c0_inv/y 0.01023f
C321 t0/y vdd 0.01155f
C322 p1/pb p1/b_b 0.01032f
C323 vdd c0 0.4679f
C324 g10_inv/y vdd 0.07898f
C325 p2/b_b p2/a_b 0.0104f
C326 a1 vss 0.03412f
C327 c3_inv/y vss 0.01583f
C328 p3/a_b vdd 0.08866f
C329 b1 p1/b_b 0.84015f
C330 p1/p g0/y 0.01032f
C331 p3/pb a3 0.0203f
C332 t_32/y t_carry/y 0.0104f
C333 s1 p1/pb 0.04089f
C334 c0_inv/y g0/y 0.01032f
C335 b2 vdd 0.15551f
C336 p1/a_b p1/b_b 0.0104f
C337 t_carry/y vss 0.01752f
C338 g3/y a3 0.01032f
C339 p0/a_b c0_inv/y 0.0104f
C340 c4 p3/pb 0.0104f
C341 c3_gate/a t2/y 0.11539f
C342 vss g2/y 0.03166f
C343 t_32/y p3/pb 0.03087f
C344 p3/p b3 0.0203f
C345 p0/a_b g0/y 0.01023f
C346 t10_inv/y vdd 0.07971f
C347 p3/pb vss 0.06333f
C348 c2_inv/y p2/pb 0.0104f
C349 g_carry/y t_carry/y 0.03104f
C350 vss g3/y 0.01583f
C351 p3/b_b p3/pb 0.01032f
C352 c1_inv/y b0 0.02047f
C353 c2_inv/a vdd 0.15639f
C354 p2/p c0_inv/y 0.01032f
C355 c4 c4_gate/a 0.348f
C356 p3/b_b g3/y 0.01032f
C357 g_carry/y g2/y 0.01015f
C358 g_carry/y t1/y 0.14258f
C359 p3/p c3_inv/y 0.0104f
C360 t0/y g_crit/y 0.01032f
C361 p2/b_b g2/y 0.01032f
C362 g10_inv/y g_crit/y 0.01032f
C363 p1/pb c2_inv/y 0.01032f
C364 p2/p a2 0.0203f
C365 c1_inv/y p0/p 0.0104f
C366 c1_inv/a vss 0.06502f
C367 vss a3 0.03412f
C368 p1/p vdd 0.31167f
C369 c3_inv/y c3_gate/a 0.01023f
C370 vdd c0_inv/y 0.54671f
C371 g1/y t0/y 0.02055f
C372 b2 p2/pb 0.0203f
C373 c3_inv/a vss 0.0332f
C374 p3/b_b a3 0.12955f
C375 t_carry/y c3_gate/b 0.25776f
.ends cla4_logic
