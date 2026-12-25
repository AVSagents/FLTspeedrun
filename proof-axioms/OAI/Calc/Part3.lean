/-! Part 3 of the text that `OAI.Calc` reads. -/

namespace ShortFLT.Calc

def part3 : String := "\
B.p3.e4#0#2(4(3,eNH(6(6,WLH(6$G$0$P,uFH(3(6^(6!pE$nz3#7$lB$0$0$E$0$0$0.r5.h6$G$0$P#6(3(6$E$0$0$0.\
r5$E$0$0$0.r5.n7$G$0$P.p7(3(6$G$0$P#6(3(6(4(2!he4(5/
OAI.NumberTheory.Beal.PowerPrice.frozen 2 g7#1.o6(1/C#3.o6(1/
OAI.NumberTheory.Beal.PowerPrice.frozen_eq 2 w7.p9/C.r9/
OAI.NumberTheory.Beal.PowerPrice.frozen_scale 4 ~B.iN/C.kN/jA$inB.~3.f4#1.xG(4/i4&rA.oN#2.wG!sP.j\
D!cR(6/
OAI.NumberTheory.Beal.PowerPrice.payable 10 iC.vG/C.cH/o3$x9$h~1#a1#a1#X1#0(1^(2$dm1#a1#W1#V#Z1(4\
(2/tW1$cB.sj1.Wj1.sj1&np4,of1H,rd1H$G$0$P,We1H(3#0(4^.Wj1&op4,rd1H$G$0$P,We1H(3,of1H#0(4^(4/1!bn1\
/_1$Y1.sf1.fi1!vi1!ap1(4/0&yP.ef1.qf1!Zi1$jA$w2$0$wB$E$0$0$0.e6.rd1$G$0$P.We1(3(6(3(1!bp1(5/jI$bH\
$0$0$0.yp1$g1$g1$x2.br1.t9.lr1.x8(B/vR$tQ/pB&pp4#F$sH.rW3$0$x2.mX3.sX3.rW3$rk9,sh3H,Xa3H$B.hY3.xY\
3#0,yi3H(4(3^(6.re3!yg3$nz3.lZ3$lB$0$0$E$0$0$0.e6.sZ3$G$0$P.Xa3(3(6$E$0$0$0.e6$E$0$0$0.e6.eZ1$G$0\
$P.ba3(3(6$G$0$P.Xa3(3(6(4(2!Xj3(6/
OAI.NumberTheory.Beal.PowerPrice.pen_mono 8 dC&qD.c3$cA$0$g1$e1$v5#2(5.f6$mN$0$4.D.e6(4(4/1&fo6.c\
3.f6!dC.j6!t9.q6(6/i1$aM#4#3#2(3/f2$pE$0$g1$e1$v5$fB#4(6/f1#0/6&ho6.~C.w5!jH.g7(4/6&go6.yC.u5!sD.\
aD.q7!oH$mN$0$4.D.ZD(4$cA$0$g1$e1$v5#4(5(8/t1&do6$G$0$t4$0$l5$0$m5$0$sO$0$_L$0$hH$0.s1(2(2(2(2(2(\
2#4(3$Y1$V$0.~E$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.u1(2(2(2(2(2(3$G$0$t4$0$l5$0$m5$0$d6$0.u1(2(2(2(2\
#4(3(4$V$0.~E$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.u1(2(2(2(2(2(3#4(4$p5$0.u1$e1$oU$0.X2$e1$pU$0.e2.i2\
$4.iI(5(4#4(5#3(4.c3.c4.f4.m4!xH$G$0$P.z4(3$yS$0$_L$0$hH$0.s1(2(2.x4#4(4(9/
OAI.NumberTheory.Beal.PowerPrice.pen_zero 3 m7&J$X1$0$cL$0.r5(2.G(3$_P$0.r5(2(2/s1&YW7.Z3!m7.Z4$G\
$0$P.m4(3(4/5&XW7.Z3.Z4$G$0$P.m4(3!d9(4/
OAI.NumberTheory.Beal.PowerPrice.pf 6 ~N&XI.xJ.~I.bJ!bL.xH!_N(6/z3$tQ/kN$Yj9#b1#Y1#X1#a1#W1#V#U#T\
#0(9/wV&A#A#9$G$0$P.oc1(3$Y1$V$0.bo1$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.zm2(2(2(2(2(2(3$G$0$t4$0$l5$\
0$m5$0$d6$0.zm2(2(2(2(2.oc1(3(4$V$0.bo1$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.zm2(2(2(2(2(2(3.oc1(4$p5$\
0.zm2$e1.pn2.oc1(5&cV#1#0(2(4(4/k1$qj1.lq2!rq2(2/3&Xj7#1#0.rc1!vq2(4/
OAI.NumberTheory.Beal.PowerPrice.pow_le 15 u8&_8$jA.D(1$oP.g4!c8.j4#2!n8(7/v6&~8#6#7!vB#2(4/2&z8.\
g4.j4!u8.t4!pF(5/f5$bo3#1#0#6#3(4/5&X9.pG$a1$0$1$0$_C$0$1$mD$0$kD$0$wN$0$iI(2(2(2(3.cJ#4(6!oK!ZL.\
mG.xI(6/f2&W9.mG.pG.xI!bL.zG.ZP(6/e3$ia2.lG(1/i4$ro1$0$iI$e1#3!gB#0(6/a6$pE$0$g1$e1$v5$fB#5(6/g1$\
oa1#5#2(2/4&Z9#8#6.kS.aT.yV$G$0$P.ZW1(3!aX1.fV.hV!mZ1!sc1$G$0$t4$0$l5$0$m5$0$sO$0$_L$0$hH$0.pA(2(\
2(2(2(2(2#8(3$yS$0$_L$0$hH$0.pA(2(2.XW1#8(4$_5$0.rA#8$mA$0$v4#8.D#6(5(4(E/p5&b9.zc1.wg1.cd1#9#A#5\
#1.ef1.of1.Yd1!tg1.rW1!Zi1$fR$0%2$p2.h3(4(E/e1&a9.kW1.cd1.rW1.sd1#9#0.Yd1#A#5!ki1(A/5&Y9.sP.zR.~R\
!uS.qP#7.kG!rR.qN!zQ.sN!wj1(C/0$x1.tN._G!aP!zj1(4/
OAI.NumberTheory.Beal.PowerPrice.vars._proof_1 1 a1$x9$h~1#4#4#4#0(1^(2$dm1#4#3#1#2(4(2/
OAI.NumberTheory.Beal.PowerPrice.warm 2 f8#4.X7(1/C#6.X7(1/
OAI.NumberTheory.Beal.PowerPrice.warm_le 2 j6#6.c5(1/C.r9/
OAI.NumberTheory.Beal.PrimeEstimate.A_hasSum 2 y8$rY2.Z2(1/N&mc3$c7$1$0$0$Y9$1$0$wI$0$sI$0$~J$0.s\
3(2(2(2(3.Z2.E(6.v3!c9.v2.x4!Z5!W9(7/
OAI.NumberTheory.Beal.PrimeEstimate.D_bound 23 x7.t7/E&~6.Y6.W7!a7.p4!x7(5/c5&we2.q3#1(2/mM&o~4.t\
D(1/h5&p~4.tD(1/n6&r~4$G$0$P.iE(3(1/y6!ys1/z5$o~1/3!_y1/o1&s~4$G$0$P.cE(3(1/h1$bS/c2!aY2/I$fB/s1&\
q~4/5&n~4.u4$G$0$P.p5(3$G$0$P.t5(3!p9$G$0$P.x3(3!qa2(6/X4$xC$0$~9(2/i3&we2.tD#2(2/l1$rw1$0$W5$hE!\
hD.tD.aj2.E(7/4&v~4.tD.~b2!uj2(3/1&u~4$G$0$P.~b2(3$G$0$P.aE(3!wj2.zb2!yd2(5/0&t~4.mb2.zb2$G$0$P.~\
b2(3!_c2$G$0$P.aE(3!xj2(6/tq2&x~4$s8$3$YE.tk2(3$G$0$P.hF(3#1$s8$3$YE.vk2(3$G$0$P.fF(3#0$hk1$0.ij1\
.fF.w3(4.XF$_5$0.mN.fF$mA$0$v4.fF.qf2&we2.XF#3(2(5(4.ko2!gp2#2$Y1$V$0.vf2$m1$0%0$i2$0$u2$0$p6$0$y\
5$0$o6$0.mN(2(2(2(2(2(3$G$0.qN.fF(3(4$V$0.vf2$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.mN(2(2(2(2(2(3.fF(4\
$p5$0.mN$e1.te2.fF(5&we2.XF#3(2(4(D/0&w~4.Xn2!eo2.~m2$G$0$P.hF(3!qY5(5/
OAI.NumberTheory.Beal.PrimeEstimate.D_eq 1 _4&Zb6.P.r2!t4.b1$G$3$yB.x1(3!t3(6/
OAI.NumberTheory.Beal.PrimeEstimate.D_lap 1 i8&io6.g2#1.Z4!_4.P$G$3$yB.W3(3!y3._1!g8(9/
OAI.NumberTheory.Beal.PrimeEstimate.D_strip 11 xM$k6$F$0$Y6$0.ja1$W5.kB(4.kB(3$F$0$Y6$0.ja1$W5.kB\
(4.gH(3.pB$Yi1$0$W5$4.kB(4$F$0$Y6$0.ja1$W5.kB(4.kB(3$k6$F$0$Y6$0,ja1H$W5,mAH(4,mAH(3$F$0$Y6$0,ja1\
H$W5,mAH(4$w2$0,eHH,mAH(3(3,pBH$Yi1$0$W5$4,mAH(4$F$0$Y6$0,ja1H$W5,mAH(4,mAH(3&aW7,nAI,jAI#0,j9I,z\
6I#8#9,lBI#1(9^$F$0$Y6$0,ja1H$W5,mAH(4$w2$0,eHH,mAH(3(3&bW7,nAI,jAI#0,j9I,z6I#8#9,lBI#1(9^(6^$F$0\
$Y6$0.ja1$W5.kB(4.gH(3$k6$F$0$Y6$0,ja1H$W5,mAH(4,mAH(3$F$0$Y6$0,ja1H$W5,mAH(4$w2$0,eHH,mAH(3(3,pB\
H$Yi1$0$W5$4,mAH(4$F$0$Y6$0,ja1H$W5,mAH(4,mAH(3&cW7,nAI,jAI#0,z6I,j9I#9,lBI#1(8^$F$0$Y6$0,ja1H$W5\
,mAH(4$w2$0,eHH,mAH(3(3&dW7,nAI,jAI#0,z6I,j9I#9,lBI#1(8^(6^(6/4&ZW7.X6.l7!o8.y8.~8!a9.z6!xM(8/~8&\
eW7.fP#7.b1,hRF;ZSF;wVF(6/vP&fW7.zQ#7.iW1#6,oW1F#9,vt1F,Yt1F#0,sc1F;qt1F.z1;_u1F;qv1F(E/p7&gW7.dX\
1#9(2/O&hW7#F#0(2/f1&of6.dX1#9(2/fW1&iW7.da2.dX1#4(3/yf1&kW7$G$0$hn1$0$ab1$0.gl3(2(2$G$0$hn1$0$ab\
1$0.gl3(2(2.nh3(3(3#G$lt1$0$ab1$0.gl3(2.nh3(3$G$0$P.nh3(3$zK$0.if1$G$0$P.nh3(3(3$G$0.ah1$E$0$0$0.\
g6.Q$G$0$P.nh3(3(6(3$ZO$0.if1$E$0$0$0.g6.Q$G$0$P.nh3(3(6(3$G$0$P$E$0$0$0.g6.yN$E$0$0$0.g6.Q$G$0$P\
.nh3(3(6(6(3$ZO$0.if1$E$0$0$0.g6.yN$E$0$0$0.g6.Q$G$0$P.nh3(3(6(6(3$yS$0.fl3.Q$G$0$P.nh3(3(4(A/k8&\
ba4#H!bs4(2/V&jW7.oe3#G$G$0$P.wZ2(3#0.Wa3!Yt4;ds4F.dd3.qc3!rd3!ke3.Zc3!lc3!vj4(E/
OAI.NumberTheory.Beal.PrimeEstimate.F_bound 8 u6$zI#1.r4(2/n4$zI.X4.p4(2/aO&nV._D#0(2/l4&oV._D$G$\
0$P.bE(3$_5$0.kN.bE$mA$0$v4.bE.aE&jV._D#0(2(5(4#0$Y1$V$0.fF.eb1$G$0.kP.bE(3(4$V$0.fF.eb1.bE(4$p5$\
0.kN$e1$oU$0.na1$e1$pU$0.sa1.ua1$4$qW1$0$g1$e1$6(4(5(4.bE(5&jV._D#0(2(4(5/0&mV.yD$G$0$iL$0.lN(2.b\
E(3!mZ1!~d1(4/d1&pV.j2$ZU$3$uS$3$qS$3$pS$3$vS$3$xR$3$_S$3$dO(2(2(2(2(2(2#1(3(2/4&lV.W9!lA.Y9.XD.s\
A!gB._8!g9.j2!ff1(A/2&kV.t4.j2._8!u6!lf1(5/
OAI.NumberTheory.Beal.PrimeEstimate.F_eq 2 m6&~w7#1.j2$G$3$yB.q1(3!l6.c4!f6(6/1&_w7.P#1.c4!x4.b2.\
j2!f3!m6(8/
OAI.NumberTheory.Beal.PrimeEstimate.F_lower 12 Y7&we2.Z3#2(2/YB!cH/Y1$iH/C!kJ/w1&~b8.s7$G$0$iL$0.\
q8(2.u7(3$_5$0.p8.u7$mA$0$v4.u7.t2&we2.s7#3(2(5(4#0.q7!kL(6/j5&Wc8.fM.hC!oP.pL#5!aN(6/a5$rw1$0$W5\
$hE!x6.yR.vS.E(7/C&Zc8.yR#2.vS!dW1(4/f2$zI.fS.wM(2/5&ac8.uW1.gS.bS!wY1.yR(5/X1&Yc8.bS.yR#1.gS$ZU$\
3$uS$3$qS$3$pS$3$vS$3$xR$3$_S$3$dO(2(2(2(2(2(2.fS(3(5/0&Xc8.bS.yR.gS!Ya1.vS!mW1!XZ1(7/
OAI.NumberTheory.Beal.PrimeEstimate.Growth.bound_mul 3 zJ&le9.WD#4.rG!kJ.bB!vJ.sF!jH(8/3&Zi1.WC.b\
B#4.p2!_J.t2!rC(7/4&wh8.t2.l5#4.p2!aK(5/
OAI.NumberTheory.Beal.PrimeEstimate.Growth.hasDeriv 18 sA$vF/o9&vi5#A#4#2(3/h4&i~9#5#B#0(3/iD!Xc1\
/vg1&k~9#E#8#2(3/g4&m~9.an2$G$0$P.an2(3$_5$0.ca1.an2$mA$0$v4.an2.k4.br2(5(4$Y1$V$0.tG$m1$0%0$i2$0\
$u2$0.fa1(2(2(3$G$0.gy1.an2(3(4$V$0.tG$m1$0%0$i2$0$u2$0.fa1(2(2(3.an2(4$p5$0.ca1$e1.qA.an2(5.br2(\
4#2#8#E!Xr2(8/2&l~9#2#8#E$G$0$P.an2(3!dr2.jV$qh1.iV(1.qd1!sn2(9/1&j~9#2#8#E.WV.jV!hr2(6/2&pr7.YV#\
2.WV!fX1.jV.eV!jr2(7/g6$Yx1$0$3._D.b2$tU(5/y1$sp8$0$3.x2.m4.kt2$oX4$3$uS$3$qS$3$pS$3$vS$3$xR$3$_S\
$3$dO(2(2(2(2(2(2(2.wy2.hy2(8/J$yU$3.kt2.x7!tu2(4/L$Yx1$0$3._D.kt2$tU(5/j6$zI._Z3.Wa3(2/Z7&o~9#4#\
0#B.rg3#1#H(6/F&n~9#4#0.oa3#G.vg3!ah3.ga3!xi3.od3.ed3!td3!fe3.qa3!Zd3(E/gD&q~9$wQ$E$3$3$3.Xr3.us2\
.bW3(6(1.om3!jv3.fl3.bW3(5/F&p~9.fl3$wQ$E$3$3$3.Xr3.us2.bW3(6(1.bW3.om3!kw3(5/
OAI.NumberTheory.Beal.PrimeEstimate.Growth.integrable 2 l9&gl1#5.z5#1(3/a6$Yx1$0$3.c5.kD$tU(5/
OAI.NumberTheory.Beal.PrimeEstimate.Growth.nonneg 3 s3&Xg1.W2$jA._1(1!o3$oP#1(5/k1$Yd1.k4(1/D&dj2\
.l4#1.W2!n5!b5!s3(6/
OAI.NumberTheory.Beal.PrimeEstimate.Growth.norm_lap 5 XB&gl1#4.s5#0(3/hG&qw2#3$G$0$P.dP(3(2/2&pw2\
#3$G$0$P.m7(3$G$0$P.u5(3!lR(4/2&ow2#3.yH$G$0$P.m7(3$G$0$P.u5(3!oR.kG!_I(7/1&nw2.WH#3.kG!oH.a3!oE$\
G$0$P.u5(3!pR(8/
OAI.NumberTheory.Beal.PrimeEstimate.Growth.sub 1 Y9&nc3$Y6$0$t8$W5.n3(4#5.c4!u8$Y6$0$t8$W5.p3(4#4\
!~8.r3!w7(9/
OAI.NumberTheory.Beal.PrimeEstimate.Large.exp 2 e8&ba4#1!c8(2/5&aa4#1.Y3!j8!e8(4/
OAI.NumberTheory.Beal.PrimeEstimate.Large.height 1 ~B&qp4#1;tBF(2/
OAI.NumberTheory.Beal.PrimeEstimate.Large.pos 1 b2&x4#1!a2(2/
OAI.NumberTheory.Beal.PrimeEstimate.Large.width_le 1 f9&ab6$G$0$P.e3(3$G$0$t4$0$l5$0$m5$0$sO$0$_L\
$0$hH$0.9(2(2(2(2(2(2#1(3$yS$0$_L$0$hH$0.9(2(2.b3#1(4#1$_5$0$z9$0$pA$0.9(2(2#1$mA$0$v4#1.t8&x4#1!\
d9(2(5(4!d9$Y1$V$0$l2$0$W4$0$e1(2(2$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0$z9$0$pA$0.9(2(2(2(2(2(2(2(3$G\
$0$t4$0$l5$0$m5$0$d6$0$z9$0$pA$0.9(2(2(2(2(2(2#1(3(4$V$0$l2$0$W4$0$e1(2(2$m1$0%0$i2$0$u2$0$p6$0$y\
5$0$o6$0$z9$0$pA$0.9(2(2(2(2(2(2(2(3#1(4$p5$0$z9$0$pA$0.9(2(2$e1.e1#1(5&x4#1!d9(2(4(7/
OAI.NumberTheory.Beal.PrimeEstimate.Large.width_pos 3 _5&jo6$G$0$P.i5(3.Y4$yS$0.X2.e3#2(4(3/u2&5.\
a8$Y1.b8.e8$p5$0.l7$e1.z6#2(5#0(4(2/l1&lq3/
OAI.NumberTheory.Beal.PrimeEstimate.W_eq 4 vD&jt5.XA$G$3$yB._8(3$G$3$yB.~C(3!uD.y8!sC(6/Wy1&mt5.u\
J.zD.iI!YP$G$3$yB.iI(3$_5$3$z9$3$pA$3.kP(2(2.iI!ap1(4$G$3$yB.bE(3(7/1&lt5.zD$G$3$yB.bE(3.sK.uJ$G$\
3$yB.iI(3!xf2.xI!eM(8/3&kt5.eE.m9#0.XG.uJ$G$3$yB.iI(3!mK._F.nL$G$3$yB.bE(3!oJ!rI.zD!yf2(E/
OAI.NumberTheory.Beal.PrimeEstimate.W_mul 5 pF$rY2.y8(1/N&mc3$c7$1$0$0$Y9$1$0$wI$0$sI$0$~J$0.lA(2\
(2(2(3.y8.E(6.oA!zF.o9.qB!yB!tF(7/n7&mi8.j6.iL!oN(3/H&~m8.dM#3!kO.lL!YO(5/2&_m8.pJ.nI.vH!XL#3!mO.\
tH!eJ(8/
OAI.NumberTheory.Beal.PrimeEstimate.disk_free 19 iY2&Yy8.xP$G$3$yB.XQ(3.XQ#0.bQ!xS.ZT(7/XF$zI.dg2\
.cm2(2/i5!ws2/f1&lf7.zs2.it2#1(3/1&by8.dg2.cm2.nn2._q2!cu2(5/4&ay8.dg2.cm2.nn2!gu2(4/7&Zy8.yi2.ej\
2.wm2!lu2.dm2.kl2!rm2.yj2!nk2!kn2(A/2&a3#J.se2!su2(3/hI&cy8.rv2#H#9#F(4/r2&lr3#I#G(2/0&dy8#I#G(2/\
zK&~kA$G$0$P.sY3(3$G$0$P#I(3$le4$0.yr3#I.~5(4#H(4/tD&fy8,Xc4F#K#C,bd4F,qc4F;dm4F.aa4!ob4;tl4F(9/a\
4$x1$t5$3.r2.u2$hu8$3$feA$3$uS$3$qS$3$pS$3$vS$3$xR$3$_S$3$dO(2(2(2(2(2(2(2$m1$3%0$i2$3$eG$3$Z8$3$\
a8$3$kP$3$Xa1$3$uS$3$qS$3$pS$3$vS$3$xR$3$_S$3$dO(2(2(2(2(2(2(2(2(2(2(2(2(3#N(4#1(5$V$0$zE$s8$3$eg\
1$3$uS$3$qS$3$pS$3$vS$3$xR$3$_S$3$dO(2(2(2(2(2(2(2#1(3#N(4$YkC$3$uS$3$qS$3$pS$3$vS$3$xR$3$_S$3$dO\
(2(2(2(2(2(2#1#N(4#0(4/_3&nc1#M#K.er4#1(4/~A&jy8#M#K.hw4#N#2(5/0&iy8#M#K#N.hw4$G$0$P.lw4(3$_5$0.m\
b3.lw4$mA$0$v4.lw4.F&gy8#N#L.hw4#2(4(5(4$Y1$V$0.gw2.j_4$G$0.qb3.lw4(3(4$V$0.gw2.j_4.lw4(4$p5$0.mb\
3$e1.bj3.lw4(5&gy8#N#L.hw4#2(4(4!qZ5(8/0&hy8.bw4#M.hw4$G$0$P.lw4(3!zy4!rZ5(6/6&ey8#H$G$0$P#I(3$G$\
0$P.sY3(3!uY4.mh3!yZ5(6/
OAI.NumberTheory.Beal.PrimeEstimate.disk_lower 18 vD&gn1/_F&me9#B#9(2/h8&ne9#5#4(2/b7&oe9.bi1#2.h\
f1(3/~7$qM$3.Wk1.dp1.fp1#0(5/0&pe9#2#A.fp1.Yp1!wp1!gr1(6/z8&qe9#D$a1$0$1$0.x5.p6,bv1F(6#C.ft1;rv1\
F(5/Z1$xC$0$~9(2/J&W8#D#A(2/f3&re9#D#A.aW2#9(4/xC!cm2/Z3&lr3#P#N(2/u3&se9#P#N.~r2!ss2(4/XL&YlA$G$\
0$P.Zq2(3$G$0$P#Q(3$le4$0.g~2#Q.Z9(4#P(4/g2&te9#P$G$0$P.Zq2(3.ae1!mk3$G$0$P#Q(3!ci3(6/f8!ws3/0&fd\
7.do3.dp3$G$0.XQ.zp3(3!kq3!xs3(5/X5&ue9.wn3#S$G$0$P#T(3.wk1!zx3!zs3(6/
OAI.NumberTheory.Beal.PrimeEstimate.error_ii 1 W2$acC#1#0.C$Ym1(4/
OAI.NumberTheory.Beal.PrimeEstimate.eventually_large 1 sA&hl1#2#1(2/
OAI.NumberTheory.Beal.PrimeEstimate.finite_log_le 1 c8$k2$V$0$l2$0$W4$0$e1(2(2$m1$0%0$i2$0$u2$0$z\
D$0$g1(2(2(2(3.W4(4.u4$sU$0$g1$e1$v5$fB.m3(6!b8(4/
OAI.NumberTheory.Beal.PrimeEstimate.growth_A 2 j6$qY2$0$~G$t8$v5.e4(5/o2&~_1.g4$X1$0$cL$0.c6(2.e4\
(3!j6.t4!_8(5/
OAI.NumberTheory.Beal.PrimeEstimate.growth_exp 1 m5&~_1.g1.f1!c3.v1!k5(5/
OAI.NumberTheory.Beal.PrimeEstimate.growth_floorErr 2 nI$k6$F$0$Y6$0.w8$W5.Y3(4.Y3(3$F$0$Y6$0.w8$\
W5.Y3(4$w2$0$jB$0$Z8$0$a8$0$kP$0$W5(2(2(2(2.Y3(3(3.w5$Yi1$0$W5$4.Y3(4$F$0$Y6$0.w8$W5.Y3(4.Y3(3&us\
3,Z3H,~2H,X3H#0,q7H;e8H!eI(7^$F$0$Y6$0.w8$W5.Y3(4$w2$0$jB$0$Z8$0$a8$0$kP$0$W5(2(2(2(2.Y3(3(3&vs3,\
Z3H,~2H,X3H#0,q7H;e8H!eF(7^(6/1&ts3._3$oP.Z3!nI(4/
OAI.NumberTheory.Beal.PrimeEstimate.growth_psi 9 vE$k2$V$0.fo1$m1$0%0$i2$0.jU(2(3.nF(4.zB$sU$0$g1\
$e1$v5$fB#2(6!uE(4/r9&we2#4#3(2/k6!zU/hG&fa4#5#3(2/lM&ha4.gA!ub2#5#3.ml1;lb2F(6/1&ga4.fV.gA.ml1!_\
l1#3#5!wb2(7/3&ea4.gA#3.wO$G$0$P.rO(3!_b2(5/2&da4.jI.bK#2!wI.oG!oJ$G$0$P.b5(3.h5!Yc2(9/2&ca4.z3.y\
3!~5$G$0$P.g4(3.l4!bc2(6/
OAI.NumberTheory.Beal.PrimeEstimate.hasSum_lap 20 i9&jM.y6!a9(2/xA$sU$0$g1$e1$v5$fB#1(6/A$Y1.kF$r\
1.nE.iF(2$pH.iF.nE(2!iK(4/x4$ddB#2!kP(2/_1&lR.YO.gO!pP.~N!bR(5/t1$~s1#2#0(2/b2&J.hO!bV(2/v5$zI.oZ\
1.cX1(2/n1&dD.ba1.kb1!Wc1.nZ1!oc1.~Z1(6/iH$zI.gf1.~D(2/h1&dD.qt1.gu1!wu1.ff1!hv1.yl1(6/2&rp4.gn1.\
qt1.yl1!bu1.pn1.ff1!lt1!nv1(8/w8$gjA$0.b_1.r6!kY2(4/6&Yd1.q_1.e~1!_W2.y_1!rY2(5/o8$vX4$0$3$sg1.ob\
2#1#0.mf2(7/F$vX4$0$0$WI.ob2#1#0.sb2(7/l1$cq5$0$3$sg1.ob2#1#0.mf2(7/V&tp4.of2!fj2.jh2.bg2!_j2(5/7\
&sp4.wd2.fW2#0.Zb2.u_1.xY2!ic2!id2.fZ2!kk2(A/x2&up4$oE$0$3$bR.wW1$WA.xX1$0,Zm2H^(7!dn2.ox1!gl2.xk\
2!~m2.zx1!yl2(8/
OAI.NumberTheory.Beal.PrimeEstimate.integrand_int 1 l8$Yx1$0$3.l7.p5$tU(5/
OAI.NumberTheory.Beal.PrimeEstimate.integrand_norm 1 w6&s8.q4(1/
OAI.NumberTheory.Beal.PrimeEstimate.inversion 53 k3&c9#4#1(2/d4$pu2$3.q7(2/o7&f9$s8$3$YE.o9(3$G$0\
$P.uA(3$_5$0.aD.uA$mA$0$v4.uA.D&d9#9#6.uA!rE(4(5(4#9#6$Y1$V$0.~1$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.\
aD(2(2(2(2(2(3$G$0$t4$0$l5$0$m5$0$d6$0.aD(2(2(2(2.uA(3(4$V$0.~1$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.a\
D(2(2(2(2(2(3.uA(4$p5$0.aD$e1.jf4.uA(5&d9#9#6.uA!rE(4(4!rE.sA!uC(9/0&e9.q9.sA$G$0$P.uA(3!uB!fF(5/\
q5$zg2$0.a5$tU(3/_7$wc4$0.a5$YS$4$vV$mR(6/h6$zI.dP.WX1(2/l2$zI.~O.cP(2/aP&k9#2.vL;v_1F(3/6&j9$s8$\
3.lV$E$3$3$3.iJ.~O.XM(6(3.hc1.rW1!wb1!~d1._O!W~1.qY1!Xa1.Yc1!sc1!jd1(C/0&i9$s8$3.lV$E$3$3$3.iJ$E$\
3$3$3.iJ.~O.XM(6.WX1(6(3$s8$3.lV$E$3$3$3.iJ.~O.XM(6(3.sZ1!gZ1.rW1!c~1(6/z9&m9.vL(1/L&l9.~b2.nJ!jf\
2.yJ(4/c3$rk2$0.a5$W5$kt1(4/0$Wn1$0.a5$rA!ni2$0.a5.mL!Yj2.vL(9/8$si2$0$3.a5.zM.iW2!ej2.D.zJ!xf2(9\
/yQ&p9.nr2.cp2.zp2!rt2$G$3$yB.cp2(3$G$3$yB.as2(3$hk1$3._X3.cp2.Zs2(4$_5$3.c7.cp2#0(4(8/2&o9.dp2.n\
r2$G$3$t4$3$l5$3$m5$3$d6$3.c7(2(2(2(2.as2(3!us2$G$3$yB.cp2(3.zp2!fe3.fp2!hr2.tp2!rq2(B/C&n9.kl2.u\
k2!gm2.ik2!ue3(5/v6&q9.hh3$h8$vb6.~j3!rk3.~f3!nl3(7/~6$zI.lo3.Yr3(2/u1$zI.io3.ko3(2/y1&r9.Zs3.wu3\
$s8$3$YE.ko3(3!iu3!zk2.ho3!rv3.bs3!ft3.nu3!Zv3!tv3(C/t1$Wn1$3.s5$tP!ah2$0.a5$t1$~t1.tJ(9/Z4$zI.jp\
2.bn3(2/f9$vF/ZJ$rB$3.mW1.av4.zx4.ev4.qx4.Yp2!ay4(8/u2$wm1$0$t_1(2/u1$rB$3.cW5.ew4.pW5.kw4.fW5.ow\
4!xW5(8/gS&z9.kc5.tZ5.nc5(3/hI&_9.k_5.te5.bf5!aW6.ic5.mf5(6/3&x9.od5.Zk2.jd5.ic5!Ye5.mf5.uf5!ri5.\
pc5.vc5.h~5.j~5!yh5!_l6(E/h2&w9.rZ5.xZ5.fa5.Zk2.da5!Yc5.Wb5!ho6(8/Z2#1!gq6(1/z1&~9.od5!mm6.ic5.pc\
5.Zk2(5/5&v9.oX5.xX5.Zk2.dy4.gy4!hZ5.iY5!ps6(8/l6&WA.oX5.xX5.Zk2!ht6.iY5;Wz6F(6/6&n9.~p4.xn4!fr4.\
lm3!gz6(5/0&u9.xn4.Zk2.xm4!go4.lm3!hz6(6/0&t9.lm3.Zk2.xm4!iz6.Zg4.nk4!on4(7/0&s9.lm3.Zk2.Zg4.nk4!\
jz6.aj4!jl4(7/dW1&aA.pp4.tJ$z1.Zh4(4/j9&bA.pp4.Zh4.tJ$z1(4/F&ZA.Ya7.m_6.Z_6!ra7.dX7.wc7!tz7!bd8.f\
X7(9/0&YA.dX7.fX7.m_6.Z_6!qd8(5/1&XA.qz6.y~6.rX1!xW7.m_6.Z_6!sd8(7/3&u9.q_6.yz6.c_6!i~6.sz6!wd8(6\
/y6&dA$G$0$t4$0$l5$0$m5$0$d6$0.aD(2(2(2(2.Yk2(3$G$0$t4$0$l5$0$m5$0$sO$0$_L$0$hH$0.YD(2(2(2(2(2(2$\
h8(3$yS$0$_L$0$hH$0.YD(2(2.t1$h8(4$Y1$V$0.~1$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.aD(2(2(2(2(2(3$G$0$t\
4$0$l5$0$m5$0$d6$0.aD(2(2(2(2$h8(3(4$V$0.~1$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.aD(2(2(2(2(2(3$h8(4$p\
5$0.aD$e1.jf4$h8(5$Zd1(4(4/lE&gA.pp4.tZ5(2/XP&hA._r8.gW7.xa5!X_8.mf5$G$3$yB$E$3$3$3.iJ.jf5.mf5(6(\
3$ZO$3.c7$E$3$3$3.iJ.jf5.mf5(6(3$G$3.zg9.mf5(3$_5$3.c7.mf5#0(4.Yj8(A/1&fA.zf8.jp8.Yj8!pp8.lo8!fq8\
.si8.gW7.Zk2.xa5$G$3$t4$3$l5$3$m5$3$d6$3.c7(2(2(2(2$E$3$3$3.iJ.jf5.mf5(6(3.mf5!ur8!hs9(E/3&eA.Xe8\
.si8.m_6.Zk2.tp4.ah8!ks9(7/1&cA.eh8.sh8.m_6.Zk2.tp4.ah8!ni8.Xe8!ns9(9/
OAI.NumberTheory.Beal.PrimeEstimate.kernel_cont 2 d4&c9.t2#1(2/p5$tA$3$bR(2/
OAI.NumberTheory.Beal.PrimeEstimate.kernel_right 7 _9$oi1.w1.w3(2/b2$xC$0$~9(2/w5&Xn8$G$0$t4$0$l5\
$0$m5$0$sO$0$_L$0$hH$0.ZB(2(2(2(2(2(2.s3(3$G$0$P.x3(3$hk1$0$sO$0$_L$0$hH$0.ZB(2(2(2.s3.w3(4(3/j3&\
hb1#0(1/f7&Zn8#4#3(2/B&Yn8#3#2;tSF#0(4/3&Wn8.i5$s8$3$YE.u4(3$G$0$P.y6(3!y7$G$0$P.x3(3$G$0$P.g4(3!\
cT(7/
OAI.NumberTheory.Beal.PrimeEstimate.lap_sub_exp 2 kD$wm1$0$t_1(2/bD$xK$3$tP.n2.f3.e8.kM!h4!YP(8/
OAI.NumberTheory.Beal.PrimeEstimate.line_cont 2 n4$tA$3$bR(2/W1$Wn1$3.U$tP!j5$0.C$t1$~t1$z1(9/
OAI.NumberTheory.Beal.PrimeEstimate.lseries_lap 8 Y6&il1/B!Y6/0$x8.d4.j6#0(3/xK&ml1.tK#3.mK!eL(4/\
tQ&ll1.~G$G$3$yB.WI(3.oJ!iS#9$G$3$t4$3$l5$3$m5$3$d6$3$z9$3$pA$3.WT(2(2(2(2(2(2.tA(3$ZO$3$z9$3$pA$\
3.WT(2(2.tA(3$G$3$t4$3.vd1(2#9(3$_5$3$z9$3$pA$3.WT(2(2#9#2(4.hH!jR(B/0&kl1$u5$3.uG.xG.f3$E$3$3$3.\
Y9.~G$G$3$yB.WI(3(6(5.~G$G$3$t4$3$l5$3$m5$3$d6$3$z9$3$pA$3.WT(2(2(2(2(2(2.WI(3!ZJ#9.jH.hH!hJ!Zs1(\
9/y1&nl1$u5$3.uG.xG.f3$E$3$3$3.Y9.~G$G$3$yB.WI(3(6(5!us1#9.jH!_s1(5/2&jl1.cF$u5$3.w8._8.f3$E$3$3$\
3.Y9.b9$G$3$yB.cG(3(6(5!rH#8.~A!Zu1(6/
OAI.NumberTheory.Beal.PrimeEstimate.lseries_log 11 fJ&W~1#1.cG!eJ(3/2&~_1.eD#1!vE.pD!gJ(5/iN&X~1.\
uY1.jb1!lg1.~e1#D.aZ1!nf1.fW1.ca1!~a1!ad1(B/oC$yU$3.Wt1.Z9!gt1(4/gA&Z~1.o_1#9(2/Y3&a~1.XZ2!vZ2.pD\
!ua2(4/hC&b~1.jb2.Wb2.bb2!xk2(4/3$xK$3.Wn1.bj1.bj1.bn1.kj1!gq1!fn2(8/2&Y~1.bj1.~j1$G$3$t4$3$l5$3$\
m5$3$d6$3$z9$3$pA$3$b2$3$q3(2(2(2(2(2(2(2.ak1(3.nl1!jm1$u5$3._i1.Xj1.pO$E$3$3$3.r4.Wk1$G$3$yB.ak1\
(3(6(5!dl1.mj1.kj1!gl1!gn2(B/Q&c~1$u5$3._i1.Xj1.pO$E$3$3$3.r4.Wk1$G$3$yB.ak1(3(6(5!Wo2.mj1!Zo2(4/\
2&Yd1.nh1$u5$3.eO.iO.pO$E$3$3$3.r4.uW1$G$3$yB.ni1(3(6(5!tj1.bh1!go2(5/
OAI.NumberTheory.Beal.PrimeEstimate.mid 1 vf1$Y7.a2.d2&g9#1#0(2&h9#1#0(2(4/
OAI.NumberTheory.Beal.PrimeEstimate.norm_series_le 13 pH&zs3.XF$Wa1.eC(1!lH$hm5.pE$G$0$P.lG(3(6/B\
&ys3.pE$G$0$P.lG(3.XF!pH(4/r5$pE$0$g1$e1$v5$fB#1(6/e1$oa1#1#0(2/4&Z6.gI.pE!yK$G$0$P.lG(3$Y1$V$0.x\
V$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.~J(2(2(2(2(2(3$G$0$t4$0$l5$0$m5$0$d6$0.~J(2(2(2(2.lG(3(4$V$0.xV\
$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.~J(2(2(2(2(2(3.lG(4$p5$0.~J$e1$oU$0.XH$e1$pU$0.hK.YH$4$qW1$0$g1$\
e1$6(4(5(4.lG(5!XP(4(5/0&bp2$u5$0.jE.mE.eC$E$0$0$0.u4.pE$G$0$P.lG(3(6(5.pE$G$0$P.lG(3!mJ$u5$0.jE.\
mE.eC$E$0$0$0.u4.gI$G$0$P.lG(3(6(5.gI!jJ!ZP(8/T&ZX3$u5$0.jE.mE.eC$E$0$0$0.u4.pE$G$0$P.lG(3(6(5!wP\
$u5$0.jE.mE.eC$E$0$0$0.u4.gI$G$0$P.lG(3(6(5!tP(4/4&xs3.k8$u5$0.zB.XC.eC$E$0$0$0.u4.zD$G$0$P.~D(3(\
6(5!gF.t9$u5$0.zB.XC.eC$E$0$0$0.u4$E$0$0$0.u4._3$G$0$P.xC(3(6.bD(6(5!uD$u5$0.zB.XC.eC$E$0$0$0.u4.\
_3$G$0$P.~D(3(6(5!XI!aQ(9/q1&ws3.W8.w9!yA.Y8!xR.e7.n8!n9!sR(9/z1$zI.Z4.aS(2/b6&ue2.Y4#C(2/x3&~s3.\
XT#3$G$0$P.e5(3!jc1.Y4#B$ZU$3$uS$3$qS$3$pS$3$vS$3$xR$3$_S$3$dO(2(2(2(2(2(2.aS(3.~S.YU!tU!Xa1(B/0&\
_s3.cS.~S.XT!wT#3$G$0$P.e5(3!yd1(7/
OAI.NumberTheory.Beal.PrimeEstimate.norm_sq_mk 1 y4&ia4.q2.V!n3#1#0!q4(6/
OAI.NumberTheory.Beal.PrimeEstimate.pnt 2 q9&y~4/nA&z~4.wF#2!~J(3/
OAI.NumberTheory.Beal.PrimeEstimate.smooth_bound 32 yA$xC$0$~9(2/6&Yj7#1.Y9#0$Y1$V$0.cG$m1$0%0$i2\
$0$u2$0.Wf3(2(2(3,hf3C(4$V$0.cG$m1$0%0$i2$0$u2$0.Wf3(2(2(3.X9(4$p5$0.~9$e1.yA.X9(5!WB(4(4/yg2&sv6\
#9#1(2/G&aj7#8#0.qB;jq2F;Ws2F(5/2&Zj7.jB$G$0$P.vC(3!gD.rB!os2(5/0&tk5.rB.jB!qs2(3/bH&bj7#4,bu2F#0\
;od3F(4/k7&cj7.te1.Yu2$_5$0.~9.te1$mA$0$v4.te1.ZG!zf3(5(4#9#A#6#5#4$Y1$V$0.cG$m1$0%0$i2$0$u2$0.Wf\
3(2(2(3.hf3(4$V$0.cG$m1$0%0$i2$0$u2$0.Wf3(2(2(3.te1(4$p5$0.~9$e1.yA.te1(5!zf3(4;Yl3F(A/k4&dj7#B$G\
$0.yX4#B(3$_5$0.~9#B$mA$0$v4#B.ZG&x4#B#3(2(5(4#3#A#8$Y1$V$0.cG$m1$0%0$i2$0$u2$0.Wf3(2(2(3$G$0.YW3\
#B(3(4$V$0.cG$m1$0%0$i2$0$u2$0.Wf3(2(2(3#B(4$p5$0.~9$e1.yA#B(5&x4#B#3(2(4._l3$G$0$P.Zm3(3!rm3$yS$\
0.uX4.tC#B(4(B/X6&ej7#C#4#B#9;pv3F(5/q6&gj7.ox3$G$0$P.sz3(3$G$0$P.Zx3(3!W~3.f_3$ZnB$ZU$3$uS$3$qS$\
3$pS$3$vS$3$xR$3$_S$3$dO(2(2(2(2(2(2.nx3(3.sy3!t_3(9/o6&hj7$G$0$hn1$0$ab1$0.vX4(2(2$G$0$hn1$0$ab1\
$0.vX4(2(2.rW4(3(3.rW4$lt1$0$ab1$0.vX4(2.rW4(3$G$0$P.uW4(3$hk1$0.vX4.sW4.e2(4._w3!pb4$G$0$P.Zx3(3\
(8/2&fj7.dw3.kx3.ox3!hy3$G$0$P.sz3(3$G$0$P.Zx3(3!mW4._w3!ad4(9/f2!lf4/qC&dA$G$0.YW3.jl4(3$G$0.yX4\
$h8(3$yS$0.uX4.zs2$h8(4$Y1$V$0.cG$m1$0%0$i2$0$u2$0.Wf3(2(2(3$G$0.YW3$h8(3(4$V$0.cG$m1$0%0$i2$0$u2\
$0.Wf3(2(2(3$h8(4$p5$0.~9$e1.yA$h8(5$Zd1(4(4/h3&mj7$G$0.YW3.jl4(3$G$0.yX4$h8(3$yS$0.uX4.zs2$h8(4$\
h8$_5$0.~9$h8$mA$0$v4$h8.ZG&yp4$h8$jw2(2(5(4$jw2$Y1$V$0.cG$m1$0%0$i2$0$u2$0.Wf3(2(2(3$G$0.YW3$h8(\
3(4$V$0.cG$m1$0%0$i2$0$u2$0.Wf3(2(2(3$h8(4$p5$0.~9$e1.yA$h8(5&yp4$h8$jw2(2(4(7/3&lj7._o4!hp4$G$0.\
yX4$E$0$0$0.kZ4.zs2$h8(6(3!nv4.kn4.ll4!pq4!cs4(8/o3$Wm3$0.ly4.tj3$_f2$0.ly4$4$mR(4(4/k4&x4.tw4!sX\
5(2/V&oj7._w3.rY5(2/_B&qj7#E(1/q2&tj7#E#6(2/z2&rj7#E#6(2/t3&uj7.kg5!~t5.rW4;st5F(4/d2&sj7#E#D(2/0\
$Y1.hu5.~u5!gv5!fw5(4/0&np6.fu5.rW4.kg5!uu5.sf4!gw5(6/5&pj7.se5._w3$G$0$P.ZZ5(3!jf5.ob5.ZZ5.n~4!g\
c5.wi5!tk5.kg5!gq5.rW4.sf4!hw5!in5!Xu5(H/1&nj7$s8$3$YE.e_4(3.tw4.n~4!zW5.k_4.y~4!aW5._w3$G$0$P.tw\
4(3!wY5.sf4!ow5(C/2&kj7.om4.pp4._o4!ho4!rv4.sf4!qw5(7/3&jj7.wh4.og4.ld4!pi4.oj4!~j4.sf4!tw5(8/1&i\
j7.sf4.he4.ae4!ig4.ld4!xw5(6/
OAI.NumberTheory.Beal.PrimeEstimate.summable_mu 7 dE!eD/g1$iH/C!uF/s5&L.dH$cA$0$g1$e1$v5#1(5(2/2&\
Yj1$G$0$P.u5(3.u5$zK$0.a8.u5(3!uL(4/2$k6$Q.n4$F$0.Z5.y4(3(2$Q.x6$F$0.Z5.Y5(3(2.b5$Zk1$0.n4.r4.y4.\
Y5(5$Q.n4$F$0.Z5.y4(3(2&ot5$u5$0,n4H,r4H,y4H$E$0$0$0$r4$0$rA(2,W5H$G$0$P,i3H(3(6(5#0<1Q$G$0$P,i3H\
(3!vL(4^$Q.x6$F$0.Z5.Y5(3(2&pt5$u5$0,n4H,r4H,y4H$E$0$0$0$r4$0$rA(2,W5H$G$0$P,i3H(3(6(5,W5H$G$0$P,\
i3H(3#0<1Q!vL!aG(6^(6/0&nt5.Y4$u5$0.n4.r4.y4$E$0$0$0$r4$0$rA(2.W5$G$0$P.i3(3(6(5!W6$G$0$P.i3(3!yL\
(5/
OAI.NumberTheory.Beal.PrimeEstimate.term_re 4 mA$pE$0$g1$e1$v5$fB#1(6/i1$oa1#1#0(2/o4$br2.ZC#0(2/\
eS!ui1/
OAI.NumberTheory.Beal.PrimeEstimate.th_mono 1 u2&dm1.F.N!i1.H.o1!X2!s2(7/
OAI.NumberTheory.Beal.PrimeEstimate.three_four_one 8 sD$tA$0$W7(2/xK$pE$0$g1$e1$v5$fB#1(6/e1$oa1#\
1#0(2/Y5&up9.iN;je1F.kK$G$0$P.pK(3!Wa1.uR!oU(7/1&tp9$u5$0.WP.ZP.k6$E$0$0$0._6.kK$G$0$P.pK(3(6(5.k\
K$G$0$P.pK(3!vQ$u5$0.WP.ZP.k6$E$0$0$0._6$E$0$0$0._6.kK$G$0$P.pK(3(6.iN(6(5.xT!WR$u5$0.WP.ZP.k6$E$\
0$0$0._6$E$0$0$0._6.kK$G$0$P.pK(3(6.nO(6(5.nO!bR!~e1(B/s4&sp9$u5$0.WP.ZP.k6$E$0$0$0._6.kK$G$0$P.p\
K(3(6(5!Xg1$u5$0.WP.ZP.k6$E$0$0$0._6$E$0$0$0._6.kK$G$0$P.pK(3(6.iN(6(5!dg1$u5$0.WP.ZP.k6$E$0$0$0.\
_6$E$0$0$0._6.kK$G$0$P.pK(3(6.nO(6(5!ig1(6/2&rp9.wA$u5$0.gG.kG.k6$E$0$0$0._6$E$0$0$0._6.a1$G$0$P.\
tM(3(6.yM(6(5!YN.pA$u5$0.gG.kG.k6$E$0$0$0._6$E$0$0$0._6.a1$G$0$P.gJ(3(6.mJ(6(5!uJ.YB$u5$0.gG.kG.k\
6$E$0$0$0._6$E$0$0$0._6.a1$G$0$P.xN(3(6.WO(6(5!cO$u5$0.gG.kG.k6$E$0$0$0._6.a1$G$0$P.jH(3(6(5!gM!v\
j1(C/2&qp9.cB.w7.i8.~8!zE!yj1(6/
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.Ceil.of_le 1 d4#0/
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.Ceil.pull 2 q7$x8$r1.c5.c5(2$WH.c5(1(2/j7&em1#8#6$ZL#1\
$m1$D%0$i2$D$eG$D$Z8$D$a8$D$r9$D$q9$D$X6.~8.e9$0|.o9(3(2(2(2(2(2(2(3(2!vE._D!_E(6/
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.Stable.pull 1 ZL$gB.qF.d6.lH.sH.uH.bI#0(7/
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.additive_down 1 oG&iA.w7.bC#1.aB.nA!zB.hE.j6!ZF.z5!mB!\
kG(C/
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.additive_fiberwise 1 uO&oU.YN.vH!aO._J!sO.gI!pM(7/
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.cap_bot 1 sB$bH$0$0.~4$0$g1$g1.d5$x2.j5.n5.x4(B/
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.cap_eq_zero 1 d7$Y1.g3$r1.f3.u1(2$pH.u1.f3(2$jz4$0$e1.\
j1.t1!_6(5(4/
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.cap_finset_sup_le 1 m8&r~9$rZ1#9#8#7#6#5#4#3.j2,o3F(9.\
o4!t6.r3.d4!l8!j6.z4!X8(9/
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.cap_le_zero 2 _5&lf1.~4#0.X5!w5(4/u1&hQ.X5!w5(2/
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.cap_modular 2 wA$rE.j3._5.i7.q9.k7.WA!sA!vA(8/a1$rE.j3\
._5.hB.o6.jB.r6!xB!_B(8/
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.cap_mono 1 i6!h6/
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.cap_nonneg 1 y4&rw2.~2!d4.u1!x4(4/
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.cap_tap 1 ZA!y9/
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.cap_tuple 4 yC!xC/c6$bH$0$0$0.e9$g1$g1$x2.qA.uA.yA.gA(\
B/tC$x8$r1.XR.XR(2$WH.XR(1(2/aB!~g1/
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.ceil_bot 1 c5&em1#3#2$ZL#1$m1$D%0$i2$D$eG$D$Z8$D$a8$D$\
r9$D$q9$D$X6.l2.u2$0|.Y3(3(2(2(2(2(2(2(3(2!z4.Y4!Y5(6/
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.ceil_finset_sup 1 zC!yC/
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.cool 1 ~5$zgC.o1.W2$hl9#8#7#6#4#5#3#2.p2$w2$D$jB$D$Z8$\
D$a8$D$r9$D$q9$D$X6.r3._3$0|.e4(3(2(2(2(2(2.~4(3(9$il9#8#7#6#4#5#3#2$m1$D%0$i2$D$eG$D$Z8$D$a8$D$r\
9$D$q9$D$X6.r3._3$0|.e4(3(2(2(2(2(2(2(3(8(4/
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.cool_bot 1 a3$dp2.Y1.l1.d2.h2!Z3(5/
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.cost_read_eq_of_le 1 sF$bH$0$0$0.v4$g1$g1$x2.f7.l4.j7.\
W4(B/
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.cost_read_id 1 y1$xf1#8#4#2#0(4/
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.cost_read_le 1 nB$Y1$F.p1.Y5.v3(3$F.p1.X5$m1.p1%0$i2.p\
1$eG.p1$Z8.p1$a8.p1$kP.p1.w2(2(2(2(2(2(3(3$wn3.p1.w2.v3.X5(4!gB(4/
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.cost_read_sub 1 mD$Y1.h6.a7!c8!lD(4/
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.defect_bot 2 o6$n_2.q1.w5.k2#0(4/R&vr1.i4!z6.g4.x2!p6(\
5/
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.defect_finset_sup 3 s9&ej2$pz3#A#9#8#7#6#5#4$Xq3.j1$y_\
3.j1$qe1.j1$n_1.j1$ie3#A#9#8#7#6#5#4(7(2(2.~4(3(2(8!c9$rZ1#A#9#8#7#6#5#4.p7$Xq3.j1$y_3.j1$qe1.j1$\
n_1.j1$ie3#A#9#8#7#6#5#4(7(2(2.~4(3(2(9!y8.g5!o8(6/qC&j5.~K.wE#0.uK.tE!kL(6/2&fj2.cE.tE.wE!XH.qD!\
jM(6/
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.defect_inf 1 z8&sw2.l3._2.e2.n3!q8.r1!i5(7/
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.defect_mono 1 r7!q7/
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.defect_of_ge 1 d7$cc2.m3.X6#2#1#0(5/
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.defect_pull_le 1 n7!m7/
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.defect_sup 1 l5&oa4.e3.l3!X5.h3.o3!j5.y2!~3(8/
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.defect_sup_right 1 n6!m6/
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.defect_triangle 1 d6!c6/
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.defect_up 1 xF$x6.s1.a5.pC!qF(4/
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.eq_of_cap_le 1 eB$Y1.v8.kA!ZB#0(4/
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.eq_semantic 2 n7$x8$r1.a6.a6(2$WH.a6(1(2/v1$x8$r1.Y9.Y\
9(2$WH.Y9(1(2/
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.instLattice 1 y3$~WC$Zq1#8#7#6#5#4#3#2(7$qe1$Zq1#8#7#6\
#5#4#3#2(7$n_1$Zq1#8#7#6#5#4#3#2(7$ke3#8#7#6#4#5#3#2(7(2(2$bm2#8#7#6#5#4#3#2#0(8$bm2#8#7#6#5#4#3#\
2#1(8(4/
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.instMax._proof_2 1 s5$ld6.m1.W5.m4.a5.c4!l5(6/
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.le_iff 1 x1$x8$r1$xs2$Zq1#8#7#6#5#4#3#2(7$qe1$Zq1#8#7#\
6#5#4#3#2(7$n_1$Zq1#8#7#6#5#4#3#2(7$ke3#8#7#6#4#5#3#2(7(2(2.u1.w1(4$xs2$Zq1#8#7#6#5#4#3#2(7$qe1$Z\
q1#8#7#6#5#4#3#2(7$n_1$Zq1#8#7#6#5#4#3#2(7$ke3#8#7#6#4#5#3#2(7(2(2.u1.w1(4(2$WH$xs2$Zq1#8#7#6#5#4\
#3#2(7$qe1$Zq1#8#7#6#5#4#3#2(7$n_1$Zq1#8#7#6#5#4#3#2(7$ke3#8#7#6#4#5#3#2(7(2(2.u1.w1(4(1(2/
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.len_up 1 qB$x6.K$q2.o2$0.u2.b3.g3.v9(6$q2.o2$0.u2.b3.u\
7$E$0$0$0.p3.n8.v9(6(6$vk9#7#6#4.v9(4(4/
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.pull_congr 1 ~M$WU.cC.qE.gA!zM(4/
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.pull_id 2 XB$aZ1.j8.m7#0(3/8$i3.x6.~6!YB(3/
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.pull_inj 1 _B$i3.~9.c5!uB(3/
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.pull_le_iff 2 ~F$so1.wC.YF.cD.yA#0(5/B&gj2.zA.r8!oC.d9\
.p8!rA!fG(7/
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.pull_loss_mono 1 dE&tw2.wA.x4.c4!vB.ZC!YE.~4.u4!mD(9/
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.pull_pull 1 bR$WU._I.WL.ZC!_Q(4/
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.pull_zero 2 s9$x8$r1.p4.p4(2$WH.p4(1(2/y6$dp2.n1._1.m4\
.Y4!oG(5/
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.raw_cool_le 1 WC&bb6#4#2$ZL#1$m1$D%0$i2$D$eG$D$Z8$D$a8\
$D$r9$D$q9$D$X6.v3.Y4$0|.i4(3(2(2(2(2(2(2(3(2!iB.uA!cB$ZL#1$w2$D$jB$D$Z8$D$a8$D$r9$D$q9$D$X6.v3.Y\
4$0|.i4(3(2(2(2(2(2.a9(3(2!_A(8/
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.raw_finset_sup 1 t7$~k7.e1#3.p1.g2.b3#2#1#0$sn4.o6.e1.\
e1,p1H^.z6.p7(5!o7(A/
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.read_bot 2 fD!YD/1!gD/
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.read_pull 3 xQ$X~5#K#J#I#4#G#H.~8.dH#D#C(A/m1$aZ1.rR.w\
P!gS(3/a1$WU.XR.~K.eG!gT(4/
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.scale_defect 3 fC$bH$0$0$0.i1$g1$g1$x2.c2.g2.k2.x1(B/o\
7$x6.i1.e4.dI!rJ(4/0!yJ/
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.tap._proof_1 1 l5&kA$ZL#0$m1$D%0$i2$D$eG$D$Z8$D$a8$D$r\
9$D$q9$D$X6.i1.r1$0|.~1(3(2(2(2(2(2(2(3(2!d4.v2.t2!i4$eM$0$4#1.s2(4(6/
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.tap_map 1 s6$vf5#E#D#C#4#A#9#8#7#6#5#B#2#3#1#0(F/
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.through_sup 1 k5$Wl7#A#B#9#8#7#6#5#1#0$~n4.Y4#A#A#A^.o\
4.h5(5#3#2(C/
OAI.NumberTheory.Beal.ProbeCalculus.Ctx.Assigns.slices_exists 7 YY1#1/0!YY1/m4#0/c9!wl1/dG#1/m8$_\
xB.uX1.Ya1#1.sZ1.~d1.fe1(6/0!qe2/
OAI.NumberTheory.Beal.ProbeCalculus.Ctx.Free.mono 1 jB$mh2.W9.v9.~9.ZA$qe1.W9.eA(2!qA!iB.f9(8/
OAI.NumberTheory.Beal.ProbeCalculus.Ctx.Slices.price 1 kQ$xd3.XO.aC!zB.cO.vO!eQ.xO.YP!jQ(9/
OAI.NumberTheory.Beal.ProbeCalculus.Ctx.assigns_base 1 XA$bg1.Y6.s6.X7.e8.e8.e8!_9$bj2.Y6.e8(2(8/
OAI.NumberTheory.Beal.ProbeCalculus.Ctx.at_body 1 vc1$rb2.kT.ga1.WX1.xY1.rT!gc1!pc1#1(8/
OAI.NumberTheory.Beal.ProbeCalculus.Ctx.at_pi 3 k7$vl9#5#1.h3.a3.j3#5#4#0#1(2^.l3.H(8/q3$Wi1.q8.q\
8,f4H^$x8.q8$km1#5#1#0(3(2(3/A$i3.j5.g4!cB(3/
OAI.NumberTheory.Beal.ProbeCalculus.Ctx.at_shift 1 v7$yk9#B#A#9#7#6#5#4#2#0(9/
OAI.NumberTheory.Beal.ProbeCalculus.Ctx.at_shift_up 3 oM&mA#D#1.tG.gG.ZH!nM(6/0$c6$~1$0.yK.tH.gG(\
4.nL$lq2$0.yK$uj1$dn2!tL.tG.ZH.gG(8!oM(4/0&lA#D#1.vI.ZH!nJ.iG.gG!sJ.tI.tG!kJ$ZL#0$d1$D$D$D$aI$D$y\
J$D$eD$D$cE$D$X6.qD.zD$0|.dE(3(2(2(2(2.nI.pI(6(2!WJ!pM(E/
OAI.NumberTheory.Beal.ProbeCalculus.Ctx.att_A 1 W4$aP#D#C#B#A#6#5#3#0(8/
OAI.NumberTheory.Beal.ProbeCalculus.Ctx.att_b 1 c4$aP#D#C#B#A#6#5#3#0(8/
OAI.NumberTheory.Beal.ProbeCalculus.Ctx.charge_le_add 5 W8$aP#F#E#D.y5!Z6.g6.n6#0(8/dJ$aP#G#F#E.u\
O!zO.~O.YP#0(8/_3!cV/0!dV/L$yL.kC.yG#4.yD.aH!sU#0.WE(8/
OAI.NumberTheory.Beal.ProbeCalculus.Ctx.eval_bot 1 bA!aA/
OAI.NumberTheory.Beal.ProbeCalculus.Ctx.eval_decouple' 3 _i1#0/fA!dt1/0!et1/
OAI.NumberTheory.Beal.ProbeCalculus.Ctx.eval_left 1 qG!pG/
OAI.NumberTheory.Beal.ProbeCalculus.Ctx.eval_unlock 2 xk2$x_2.xs1.zY2(2/a1!~l2/
OAI.NumberTheory.Beal.ProbeCalculus.Ctx.exists_at 1 kp2!jp2/
OAI.NumberTheory.Beal.ProbeCalculus.Ctx.free_sum 3 i7$qI.v4.v4,w6H^$_d2#3#0(2(3/~6#2/Z2$rk3#6,eAF\
#3#2.jG(5/
OAI.NumberTheory.Beal.ProbeCalculus.Ctx.free_zero 1 dA!_9/
OAI.NumberTheory.Beal.ProbeCalculus.Ctx.inc_le_port 1 rC$qq2.x2$cE.x2.iA(2(2/
OAI.NumberTheory.Beal.ProbeCalculus.Ctx.inc_ofBody 6 k3$cm2#D#9#8#0(4/R$rp2.f2.z2!q3$ci1.z2$fk1(2\
(4/z3$ci1.a7$fk1(2/lH$cm2#E#A#9#0(4/E$rp2.x4.mP!y1$ci1.mP$fk1(2(4/xE!ye1/
OAI.NumberTheory.Beal.ProbeCalculus.Ctx.inc_prod_right 1 cN$Y1.bJ$F.b2.XJ.Y9(3$Xh6.b2.u4.X8.XJ.Y9\
(5!~M(4/
OAI.NumberTheory.Beal.ProbeCalculus.Ctx.inc_prod_shift_le 2 mA!dA/eD$aP#N#M#L#K#D#C#9#0(8/
OAI.NumberTheory.Beal.ProbeCalculus.Ctx.inc_shift 4 c4$aP#E#D#C#B#7#6#4#0(8/b3$aP#D#C#B#A#6#5#3#0\
(8/wB$aP#E#D#C#B#7#6.cA#0(8/lN!mg1/
OAI.NumberTheory.Beal.ProbeCalculus.Ctx.inc_tap 2 k9$qt3.m3.o3.E(3/I!u9/
OAI.NumberTheory.Beal.ProbeCalculus.Ctx.inc_zero 2 pD$lg4.q1.u3.j7.o7.l9!fD(6/8$st1.q1.o4.p7.t8!p\
D(5/
OAI.NumberTheory.Beal.ProbeCalculus.Ctx.more_ext 1 b8$bg1.q3.Y6.h6.f6.C.C!Y8$bj2.q3.C(2(8/
OAI.NumberTheory.Beal.ProbeCalculus.Ctx.occurs_shift 1 dB$i3.Y7.a8!~A(3/
OAI.NumberTheory.Beal.ProbeCalculus.Ctx.pi_b 2 g2$je3#A#7#6#5#4#0(6/8$qz3#A#7#5#3#0(5/
OAI.NumberTheory.Beal.ProbeCalculus.Ctx.port_reciprocity 4 j5$aP#A#9#8#7#6#5#4#0(8/_6$aP#A#9#8#7#\
6#5#3#0(8/vB$rE.XA.tA.hG.tL.hD.hD!ZO$_6.XA.hD(2(8/n3$rE.XA.tA.XD.tL.hD.hD!nR$_6.XA.hD(2(8/
OAI.NumberTheory.Beal.ProbeCalculus.Ctx.price_congr 1 r8&P$kh1.t6.v6.x6.y7.W8(5.W7!i8(3/
OAI.NumberTheory.Beal.ProbeCalculus.Ctx.price_le_on 1 oI$sWC#J.jH.iI#8#3(5/
OAI.NumberTheory.Beal.ProbeCalculus.Ctx.price_mid 2 rk1$Y7.ce1.fe1&sB&tB(4/v8&vp4.jl1.Zm1.dm1#0(4/
OAI.NumberTheory.Beal.ProbeCalculus.Ctx.price_pi 3 a2$je3#9#6#5#4#3#0(6/7$qz3#9#6#4#2#0(5/W4$je3#\
9#6#5#4#3#0(6/
OAI.NumberTheory.Beal.ProbeCalculus.Ctx.price_shift_mix 2 gG$rE.q4.w5.dE.jA.iE.oA!bG!fG(8/n1$rE.q\
4.w5.q7.zA.w7.XB!gH!xH(8/
OAI.NumberTheory.Beal.ProbeCalculus.Ctx.request.eq_1 1 _3$aP#A#9#8.x1!Y2.f2.m2#0(8/
OAI.NumberTheory.Beal.ProbeCalculus.Ctx.shift_att 2 q3$aP#D#C#B#A#6#5#3#0(8/yI$bg1.lD.nD.vJ.hA.hK\
.kB!fM!mM(8/
OAI.NumberTheory.Beal.ProbeCalculus.Ctx.shift_zero 1 v7!m7/
OAI.NumberTheory.Beal.ProbeCalculus.Ctx.supplies_tap 2 o7$qt3.i1.o2._2(3/D$i3.c2.X3!u7(3/
OAI.NumberTheory.Beal.ProbeCalculus.FLE.add 2 z7&W8#1#0(2/vA&h6#4(1/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.add_defect_le 3 vW1$qf5#I#H#G#F#E#D#B#A.iM#9.ta1(B/g2$f\
l9#I#H#G#F#E#D#B#A#9#3.ta1(B/S$so1.mT.~T.WX1.yJ#1(5/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.cap_modO 1 rM$bH$0$0$0.U$g1$g1$x2.g3.k3.o3.~2(B/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.defect_eq_mk 3 f6$xf1#9#6#4#0(4/H$aP#9#8#7#6#5#4#1#0(8/\
u8$kl9#9#8#7#6#5#4#2#1#0(9/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.defect_eq_sub_inf 2 eA!XA/0$Y1.b4.m7!a8!eA(4/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.defect_le_zero 2 z6$kf5#8#7#6#5#4#3#2#1#0(9/V$jz4.j1.X2\
.k2.f3;q7F(5/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.defect_local 2 kV$pf5#O#N#M#L#C#B#2#I#H#5;mU2#1(C/2$pf5\
#O#N#M#L#C#B#2#I#H#4;mU2#1(C/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.defect_mk 4 r3$xf1#9#6#4#0(4/H$aP#9#8#7#6#5#4#1#0(8/sI$\
lg4.g1.i5.cG.bH.y4!rL(6/3!XN/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.defect_mk_tap 4 y7$cm2#9#6#5#0(4/N$rp2.j2.h7!u2$ci1.h7$\
fk1(2(4/W3$cm2#9#6#5#0(4/E$rp2.j2.jB!u2$ci1.jB$fk1(2(4/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.defect_of_ge 1 w7$cc2.z3.h4#2#1#0(5/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.defect_pull_interval 2 jG$Y1.cB.aC!fD!iG(4/uO$vm3.WH.oZ\
1#7#6#A#3(6/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.defect_pull_le 1 yJ$x1.oG.YE!mH!xJ(4/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.defect_res_le 2 gC$xf1#B#8#4#0(4/H$aP#B#A#9#8#5#4.W9#0(\
8/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.defect_sup_right 1 XF$so1.x2.f3#0.m3!WF(5/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.defect_tapSeq 2 _m1&e~1$Ym2#6$mI$D.mQ$ZJ$D$D$D$v8,cRI,l\
RI$0|,lRI$0|,lRJ$0|$m8,lRK,mRK,uRK,xRK#1#0(6^^#1#0(5^^(2.v4.vX1(5(2.re1$Ym2#6$mI$D.mQ$ZJ$D$D$D$v8\
,cRI,lRI$0|,lRI$0|,lRJ$0|$m8,lRK,mRK,uRK,xRK#1#0(6^^#1#0(5^^(2$d1$D$D$D$aI$D$yJ$D$eD$D$cE$D$X6.cR\
.lR$0|.Zi1(3(2(2(2(2.v4.y4(6$jT$D.mQ.iS$m1$D%0$i2$D$eG$D$Z8$D$a8$D$r9$D$q9$D$X6.cR.lR$0|.Zi1(3(2(\
2(2(2(2(2(3(4(5(2!xj1$je5#6$0$f8$0$yD$ZL#0$d1$D$D$D$aI$D$yJ$D$eD$D$cE$D$X6,cRH,lRH$0|,Zi1H(3(2(2(\
2(2,v4H,y4H(6(2$ZL#0$m1$D%0$i2$D$eG$D$Z8$D$a8$D$r9$D$q9$D$X6,cRH,lRH$0|,Zi1H(3(2(2(2(2(2(2(3(2(4^\
(2.mU!mm1!tk1.qU(9/3&d~1.ld1.re1.qU!ff1.aU!ke1$kh1.aT.cT.eT$zu2.cT.cT.aT.eT$mI$D.mQ$ZJ$D$D$D$v8,c\
RI,lRI$0|,lRI$0|,lRJ$0|$m8,lRK,mRK,uRK,xRK#1#0(6^^#1#0(5^^(2.v4.vX1(5.vT(6.WU(5$Ym2#6$mI$D.mQ$ZJ$\
D$D$D$v8,cRI,lRI$0|,lRI$0|,lRJ$0|$m8,lRK,mRK,uRK,xRK#1#0(6^^#1#0(5^^(2.v4.vX1(5(2!dd1.mU!_m1(B/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.defect_triangle 1 aG$c6$~1.p1.m2$d1.p1.p1.p1.m4.d3.z3(6\
.w3(4$~1.p1.m2.d3._3(4$lq2.p1.m2.t3.l4$Xi4.p1.w1.m2!y2(4.d3.z3.w3(8!XG(4/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.defect_two_stage 2 cF$cc2.s5.a6#3#4#2(5/W3$cc2.s5.a6.r6\
.l6!cI(5/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.eq_shiftSeq 1 qA!jA/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.exists_limit 7 np1$sf5#K#J#I#H#F#E#A,ePE(1#0(8/W8$sf5#O\
#N#M#L#J#I.uy1#1(8/s9&W8#1#0(2/o4&lW7.sd2#5#0(3/zO&mW7$vC$0$ZN#A(3#C#6.b~2!uY3(5/N&mW7$vC$0$ZN#A(\
3#C#6.q~2!mZ3(5/9$k2.sp2.tr2!gs2!xZ3(4/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.exists_pull_interval 2 mG$wd4.dB.eE#7.kE#1(5/6!mG/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.focus_mono 2 Z9$Y1.l6.m8!_8#0(4/1$x1.Z5.t3!Y6!a9(4/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.focus_raise 1 aI$so1.hA.eC.~D.~B!ZI(5/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.focus_sup 1 kG!eG/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.le_of_res 2 rA$Y1.Y8.YA!mA#1(4/1$x1.h6.~4!g7!sA(4/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.le_push_iff 1 oD$x8$r1.fC.fC(2$WH.fC(1(2/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.le_split 1 cD$i3.d6.w3!_C(3/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.le_transfer_iff 3 _H$vb4#I#H#G#E#D#9#8#4.nF(9/0!_H/kQ$x\
1.nh1.qh1!gi1#0(4/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.len_ask_add_tr 1 XA$rE.c3.y3.k5.l7.m5.o7!v9!WA(8/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.len_ofBody 3 tF$cm2#9#6#5#0(4/M$ci1.lB$fk1(2/0$rp2.o4.l\
B!rE$ci1.lB$fk1(2(4/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.len_pi 1 rb1$YoB#6.l4.Z6.uZ1.WW1.~W1(6/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.len_shift 3 lH$Y1$F.c1.tE.p2(3$F.c1.sE$m1.c1%0$i2.c1$eG\
.c1$Z8.c1$a8.c1$kP.c1.WB(2(2(2(2(2(3(3$wn3.c1.WB.p2.sE(4!eH(4/9!mH/1$x1.eB.xB!hC!wH(4/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.len_split 4 vP$x1.nJ.sJ!~J!uP(4/3$Y1._B.oC!pD!yP(4/eF$r\
E.cQ.jS.gU.he1.pW1.ke1!~e1!bf1(8/G$st1.cQ.qR.WS.ZT!sf1(5/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.len_strictMono 1 Yg1$qq2.uN.XW1(2/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.len_tap_zero 3 q9&pA$lj1#3$m1$D%0$i2$D$eG$D$Z8$D$a8$D$r\
9$D$q9$D$X6.m2.v2$0|.a3(3(2(2(2(2(2(2(3(2!n9.Z8(3/5&oA$lj1#3$m1$D%0$i2$D$eG$D$Z8$D$a8$D$r9$D$q9$D\
$X6.m2.v2$0|.a3(3(2(2(2(2(2(2(3(2.Z8!q9(3/n3$bH$0$0.o4.R$g1$g1.x4.~4.g5.k5.m4(B/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.len_transfer 2 eb1!Xb1/2$zY6._L.aN.sO.vV.yT!fb1(6/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.mask_upgrade 3 ie1$bl9#R#Q#P#E#O#B#I#M#L#D#C#A#8.ba1.ha\
1(F/f6$x8$r1.~e1.~e1(2$WH.~e1(1(2/pJ$uf5#W1#V#U#J#T#G#N#4#3#1#F#D(C/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.mk_le_mk 1 _9!z9/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.mk_pack 3 YJ$bH$0$0.y8.~5$g1$g1.f9.i9.z9.WA.u8(B/5$x1.c\
7.w5!a8!dJ(4/k3$x1.oJ.YK!jK!sM(4/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.mk_res 2 z7$Yt1#B#A#9#1#8#6#0#5#4#3(A/c1$Yt1#B#A#9#1#8#\
7#0#5#4#3(A/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.mk_shift 3 eC$Yt1#D#C#B.u7#A#9#0#8#7.e8(A/o1$Yt1#D#C#B#\
2#A#9#0#8#7#6(A/o2$kg1.~A.lC.gB.pC!aF!cG(6/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.pack_ask 1 yF!qF/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.pack_focus 4 jB$cl9#C#A.q3.s3#6#7!Z1.w3.y3#2#1(B/B!mB/_\
8$dl9#F#D.tD.vD#9#A#3!q3.zD.c1#5#4#2#1(E/N!eL/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.pack_mono 2 cI$bH$0$0.X8.Z5$g1$g1.k8.n8.Y9.b9.z7(B/d4$x\
1.g6._4!f7!jM(4/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.pack_res 1 hA!ZA/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.pack_shift 1 ZB!xA/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.pull_focus 1 ~E!vE/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.pull_le_iff_le_push 1 bJ!aJ/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.pull_mono 2 mA$so1.z6.b7#2#1#0(5/8$x1.n5.a6!q6!uA(4/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.pull_push_exact 6 ji1$xf1#U#P#J#1(4/s4$xf1#T#O#I#0(4/kA\
$st1.ee1.yp1.or1.qr1!ox1(5/_9$zY6.kd1.kT.tx1.Xy1.WZ2$x1$F.kd1.WZ2._Z2(3$F.kd1$M.kd1.kd1.kd1$p8.kd\
1$pk1.kd1.xu1(2(2.WZ2.tx1(6.Xy1(3$wY6.kd1.tu1.WZ2.Xy1.tx1(5!ra2(4(6/0!ob2/0!pb2/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.pull_push_of_kernel 4 xC$x8$r1._A._A(2$WH._A(1(2/XV$st1\
.jQ.ZV.~c1.Xd1!yh1(5/1!_h1/0!~h1/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.pull_sup 1 hJ!ZJ/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.push_eq_of_exact 1 bJ$YuC.wB.aD.kD.YE.qC#0(6/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.raise_read 1 jM$Zv2#I#H#G.gB#F#C#9#8#1(9/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.read_congr 4 kI$wz1#N#M#3#2#K#J#I#H#E#D#G#F#1#C#B#0(G/X\
1$aZ1.rE.mD#0(3/S$wz1#N#M#3#2#K#J#I#H#E#D#G#F#1#A#7#0(G/H$aZ1.rE.rD#0(3/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.read_mk 2 bB$Yt1#G#F#E#2#C#A.a7#7#6#5(A/a6$WU.XA.xC.j6!\
ZH(4/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.read_mono 1 lA$Y1.q4.z5!v6!kA(4/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.read_sup 1 oD$wz1#L#K#3#2#I#H#G#F#C#B#E#D#1#A#9#0(G/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.read_tap 1 iB$wz1#K#J#3#2#H#G#F#E#B#A#D#C#1#9#8#0(G/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.read_ub_bot 1 y8$al9#D#C#B#A#9#8#7#6#5#4#3#2#1.b5(E/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.res_focus 1 qA.f9/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.res_focus_apart 1 hB.ZA/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.res_mono 2 d6$x8$r1.p3.p3(2$WH.p3(1(2/1!e6/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.res_ofBody 1 k7!d7/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.res_patch 1 dJ$ul9#8#7#6#5#4#I#H#3#2#1#0#C(C/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.res_patch_bisect 2 qN$lf5#F#E#D#C#B#8#7#5#2#1#0(B/w5$ic\
2.sR.XS(2/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.res_pull 2 jA$sz3#E#D#C#B#A#9#8#7#6#5#4.~5#3#1#0(F/Y4$g\
l9#E#D#C#B#9#8#7#6#2#0(A/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.res_shiftSeq 1 wA!pA/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.separator 2 xT&v~1$ZL#1$m1.hR%0$i2.hR$Xg2#M.mR#M$eG$D$Z\
8$D$a8$D$r9$D$q9$D$X6,tPH,WQH$0|,gQH(3(2(2(2(2(2^(3(2#2(4(2!pS.eR!wT(4/aF&Wt3.ii1.yf1!xi1.ga1.ea1\
!yh1$ZL#0$M$D$D$D$p8$D$yF$D$zF$D$dH$D$sD$D$X6.tP.WQ$0|.gQ(3(2(2(2(2(2.di1._f1(6(2.~f1!qi1(9/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.shiftSeq_le_shiftSeq_iff 1 j8!c8/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.shiftSeq_ofBody 3 ~8$wl9#9#8#7,c7F,l7F,v7F.x4.b5#0(9/d3\
$zk1.t1$Zl9#9#8#7#6#5#4#2,jBF(8.f2$mf5#9#8#7#6#2#5#4#3#1(9(4/c2$zk1.t1.YD.w2$mf5#9#8#7#6#2#5#4.v2\
!e8(9(4/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.shiftSeq_shiftSeq 1 kB!dB/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.shift_focus 1 zD!tD/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.shift_pull 1 tK$Y1.gI$r1.e8.eI(2$pH.eI.e8(2!mK(4/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.splice 2 rJ$wd4.X5.jF.vD.tG!qJ(5/_2$wd4.o5.wK.q5._K!pM(\
5/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.surgery 3 eT#5/w4!zX1/m2!ma1/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.tapSeq_mono 4 t5$vb4#9#8#7#6#5#4#3.X3.Z3(9/0!t5/W2$y_5#\
B#A#9#1#8#7#3#0#6#5(A/j1$y_5#B#A#9#1#8#7#4#0#6#5(A/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.tap_le_pull 1 b6$x8$r1.~3.~3(2$WH.~3(1(2/
OAI.NumberTheory.Beal.ProbeCalculus.Probe.tap_le_push 1 jA$x1.b7.d6!i8!iA(4/
OAI.NumberTheory.Beal.ProbeCalculus.Raw.ask._proof_5 1 jG$uq2.x9.Z9.vB.WD.nD.oE.wE(7/
OAI.NumberTheory.Beal.ProbeCalculus.Raw.len._proof_1 1 w1$aP#7#6#5#4#3#2#1#0(8/
OAI.NumberTheory.Beal.ProbeCalculus.Raw.naked_iso 3 z1$xf1#9#6#4#0(4/e1$cm2#9#6#5#0(4/N$rp2.o1.q2\
!z1$ci1.q2$fk1(2(4/
OAI.NumberTheory.Beal.ProbeCalculus.Raw.pi._proof_2 1 T$je3#5#4#3#2#1#0(6/
OAI.NumberTheory.Beal.ProbeCalculus.Raw.port_A 2 X3$xf1#9#6#4#0(4/H$aP#9#8#7#6#5#4#3#0(8/
OAI.NumberTheory.Beal.ProbeCalculus.Raw.port_b 1 v3$aP#9#8#7#6#5#4#3#0(8/
OAI.NumberTheory.Beal.ProbeCalculus.Raw.seed._proof_2 1 d9$th9.r4.u4.Z3!d5.m5!c5#0.o6$k_9.v2.Z3.y\
3(3(9/
OAI.NumberTheory.Beal.ProbeCalculus.Raw.seed_A 1 r2$aP#8#7#6#5#4#3#2#0(8/
OAI.NumberTheory.Beal.ProbeCalculus.Raw.seed_ask 2 lc1$Xp3.xB.YC.iX1.tX1.ZY1(5/3$wh2.bC.jC.sZ1#0.\
XF#0!mc1$_6.jC#0(2(8/
OAI.NumberTheory.Beal.ProbeCalculus.Raw.seed_b 1 x2$aP#8#7#6#5#4#3#2#0(8/
OAI.NumberTheory.Beal.ProbeCalculus.Raw.seed_shift 2 Z3$aP#8#7#6#5#4#3.k2#0(8/U$aP#8#7#6#5#4#3#2#\
0(8/
OAI.NumberTheory.Beal.ProbeCalculus.Raw.seed_tr 1 ge1$wh2.YC.dC.ad1.XF._E.XF!de1$_6.dC.XF(2(8/
OAI.NumberTheory.Beal.ProbeCalculus.Raw.shift_shift 1 vD!mD/
OAI.NumberTheory.Beal.ProbeCalculus.Raw.shift_zero 1 pB!gB/
OAI.NumberTheory.Beal.ProbeCalculus.Raw.tr._proof_1 2 lM$uq2.fC.mB.fE.bE.dH.pK.tK(7/W4!gQ/
OAI.NumberTheory.Beal.ProbeCalculus.Raw.trEquiv._proof_1 5 ~D$rd7.h3.r3.x3.nC(4/4!~D/0$zZ1.f3.z3.\
hC.oC!gD!aE(6/4!bE/8!gE/
OAI.NumberTheory.Beal.ProbeCalculus.Raw.trEquiv._proof_2 3 sE!nE/5!tE/8!yE/
OAI.NumberTheory.Beal.ProbeCalculus.Raw.typed_port 1 h3$aP#9#8#7#6#5#4#3#0(8/
OAI.NumberTheory.Beal.ProbeCalculus.Read.Blend.eval 5 tF$rE.f4.a6.h8.oA.m8.pB!xE!sF(8/h7$aP#J#I#H\
.WH!dH.kH.rH#0(8/g2$aP#J#I#H.vO!xO.zO.~O#0(8/h7$xk9#I#H#G#F#E#D#C#B#A#9#8#3#0.j9(E/_1$rE.f4.a6.oA\
.yV.pB.~V!pX1!uY1(8/
OAI.NumberTheory.Beal.ProbeCalculus.Read.Blend.sup 9 fh2$aP#J#I#H.bm1!mm1.sm1.ym1#0(8/s1$aP#J#I#H\
.hi2!ji2.li2.ni2#0(8/v2$aP#J#I#H.bl2!dl2.fl2.hl2#0(8/o1$aP#J#I#H.um2!wm2.ym2._m2#0(8/t2$xf1#J.up2\
$le3#J#I#H.bm1!mm1.sm1.tp2(7#0(4/e1$xf1#J.Xr2$le3#J#I#H.bl2!dl2.fl2.Wr2(7#0(4/X2$jl9#J#I#H#G.am1.\
al2#0(7/s4$xf1#J.wx2$le3#J#I#H.bm1!mm1.sm1.qw2(7#0(4/U$xf1#J.vy2$le3#J#I#H.bl2!dl2.fl2.tw2(7#0(4/
OAI.NumberTheory.Beal.ProbeCalculus.Read.Bound.cost 2 x6$n_2.b3.m3.f4#3(4/P$n_2.b3.m3.f4#2(4/
OAI.NumberTheory.Beal.ProbeCalculus.Read.Bound.trans 1 lB$~T.y2.jA.f9.f5.o3!eB!C#4(8/
OAI.NumberTheory.Beal.ProbeCalculus.Read.Bound.weaken 1 n6$yL.b3#4#3.f5$YK.b3.o3(2!a6#1.k5(8/
OAI.NumberTheory.Beal.ProbeCalculus.Read.Interp.eval 4 uB&W8#1#0(2/_J&gh1#D!sV(2/jD$~T.pN.ZY1.la1\
.qX1.ib1!db1!~i1.XZ1(8/W6&h6#9(1/
OAI.NumberTheory.Beal.ProbeCalculus.Read.Interp.le_sup 1 zD$rE.f7.Y9.zB.~C.WC.XD!uD!yD(8/
OAI.NumberTheory.Beal.ProbeCalculus.Read.Interp.sup 2 i7&W8#1#0(2/lR&tz3#F(1/
OAI.NumberTheory.Beal.ProbeCalculus.Read.Realizes.le 1 uC$bH$0$0.q6.y4$g1$g1.z6.X7.i7.m7.o6(B/
OAI.NumberTheory.Beal.ProbeCalculus.Read.Realizes.ub 1 gM$z_5#K#J.sJ#7(4/
OAI.NumberTheory.Beal.ProbeCalculus.Read.UB.trans 1 mB$~T.r3.YA.~8.m5.h4!ZB!gB#9(8/
OAI.NumberTheory.Beal.ProbeCalculus.Read.UB.weaken 1 z6$yL._3#9#8.m5$YK._3.h4(2!m6#6.q5(8/
OAI.NumberTheory.Beal.ProbeCalculus.Read.blend_pack 2 xv1$Ws1$0.~X1.kM$g1.hY1.uP.yY1.iR.sZ1.cS.Wj\
1(B/_1$Ws1$0.~X1.kM$g1.hY1.uP.yY1.iR.sZ1#4.fp1(B/
OAI.NumberTheory.Beal.ProbeCalculus.Read.blend_refl 1 rC$aP#9#8#7.xB!zB.~B.XC#0(8/
OAI.NumberTheory.Beal.ProbeCalculus.Read.bound_finset_sup 2 sN$al1#A.rD#4#3(4/m2$ui1#C.WP#5#1#6#0\
(6/
OAI.NumberTheory.Beal.ProbeCalculus.Read.bound_fresh 2 uf1$Xo3.qc1.wc1#7.gd1!of1.Wf1(6/Z6$Y1.aT.y\
T!vU!xl1(4/
OAI.NumberTheory.Beal.ProbeCalculus.Read.comap_bot 1 eD$jZ2#J#I#3#2#F#G#D#E#A#9#C#B#1#8#7#0(G/
OAI.NumberTheory.Beal.ProbeCalculus.Read.comap_comap 3 hK$jZ2#R#Q#3#2#M#N#J#K#C#B#G#F#1#A#9#0(G/~\
2$jZ2#R#Q#3#2#N#O#K#L#G#F#I#H#1#E#D#0(G/a3$jZ2#R#Q#3#2#M#O#J#L#C#B#I#H#1.jP#7#0(G/
OAI.NumberTheory.Beal.ProbeCalculus.Read.comap_mk 1 uC$jZ2#K#J#3#2#G#H#E#F#B#A#D#C#1#9#8#0(G/
OAI.NumberTheory.Beal.ProbeCalculus.Read.comap_mono 1 Y9$so1.k5.q5#6#5#0(5/
OAI.NumberTheory.Beal.ProbeCalculus.Read.comap_read 3 eL$jZ2#R#Q#3#2#N#O#K#L#G#F#I#H#1#E#D#0(G/l3\
$wz1#R#Q#3#2#O#M#L#J#I#H#C#B#1#A#9#0(G/d3$wz1#R#Q#3#2#N#M#K#J#G#F#C#B#1.yQ#7#0(G/
OAI.NumberTheory.Beal.ProbeCalculus.Read.comap_sup 1 uC$jZ2#L#K#3#2#H#I#F#G#C#B#E#D#1#A#9#0(G/
OAI.NumberTheory.Beal.ProbeCalculus.Read.comap_tap 1 rB$jZ2#M#L#3#2#I#J#F#G#C#B#E#D#1#A#9#0(G/
OAI.NumberTheory.Beal.ProbeCalculus.Read.comap_tapMod 1 jL$WU.bB.aB.a7$cJ.rA.aB;bLD(3(4/
OAI.NumberTheory.Beal.ProbeCalculus.Read.cost_raise 2 yM$ji4$D$XR$D$vr5$D.uC(2(2.zA(3/m9&bb6#8#7$\
ZL#0$m1.oS%0$i2.oS$Xg2#G.sS#G$eG$D$Z8$D$a8$D$r9$D$q9$D$X6,XCH,gCH$0|,qCH(3(2(2(2(2(2^(3(2#1(4(2!v\
V.bV!pV$ZL#0$w2$D$jB$D$Z8$D$a8$D$r9$D$q9$D$X6.XC.gC$0|.qC(3(2(2(2(2(2#5#1(1(3(2!hV(8/
OAI.NumberTheory.Beal.ProbeCalculus.Read.cost_right 1 vM#0/
OAI.NumberTheory.Beal.ProbeCalculus.Read.cost_tap_drift 7 q8$x8$r1.h5.h5(2$WH.h5(1(2/u7$dp2.s1.t4\
.Y5.Z4!iG(5/qH$z_5#A#9.zU.sJ(4/vK$XnC$D.oj1.qJ(3/f3$ji4$D$XR$D$vr5$D.t3(2(2.qJ(3/M&vj7$kh1.dS.cH.\
gS$cT.lS.lS.lS.uS$vc1.cH.cH.dS.gS$m1$D%0$i2$D$eG$D$Z8$D$a8$D$r9$D$q9$D$X6.W3.f3$0|.p3(3(2(2(2(2(2\
(2(3.dH(6.ZT(6.W4(5$kh1.dS.cH.gS$cT.lS.lS.lS.bj1.ZT$vc1.cH.cH.dS.gS$m1$D%0$i2$D$eG$D$Z8$D$a8$D$r9\
$D$q9$D$X6.W3.f3$0|.p3(3(2(2(2(2(2(2(3.dH(6(6.W4(5!wk1$kh1.dS.cH.gS$cT.lS.lS.lS.uS$vc1.cH.cH.dS.g\
S$m1$D%0$i2$D$eG$D$Z8$D$a8$D$r9$D$q9$D$X6.W3.f3$0|.p3(3(2(2(2(2(2(2(3.dH(6$vc1.cH.cH.dS.gS$w2$D$j\
B$D$Z8$D$a8$D$r9$D$q9$D$X6.W3.f3$0|.p3(3(2(2(2(2(2.qJ(3.dH(6(6.W4(5$kh1.dS.cH.gS$cT.lS.lS.lS.bj1$\
vc1.cH.cH.dS.gS$w2$D$jB$D$Z8$D$a8$D$r9$D$q9$D$X6.W3.f3$0|.p3(3(2(2(2(2(2.qJ(3.dH(6$vc1.cH.cH.dS.g\
S$m1$D%0$i2$D$eG$D$Z8$D$a8$D$r9$D$q9$D$X6.W3.f3$0|.p3(3(2(2(2(2(2(2(3.dH(6(6.W4(5!Xm1.rJ$kh1.dS.c\
H.gS$pn1.dS.cH$cT.lS.lS.lS.uS$vc1.cH.cH.dS.gS$w2$D$jB$D$Z8$D$a8$D$r9$D$q9$D$X6.W3.f3$0|.p3(3(2(2(\
2(2(2.qJ(3.dH(6$vc1.cH.cH.dS.gS$m1$D%0$i2$D$eG$D$Z8$D$a8$D$r9$D$q9$D$X6.W3.f3$0|.p3(3(2(2(2(2(2(2\
(3.dH(6(6.qJ(4.W4(5!wp1!rw1(A/4$yx1.vI.wH.oG.hJ.lJ.dT.WX1!~w1(8/
OAI.NumberTheory.Beal.ProbeCalculus.Read.cost_tap_id_atom_up 1 XB!uA/
OAI.NumberTheory.Beal.ProbeCalculus.Read.eval_move_tap_le 4 oU$dnB#K#J.dR.fC(4/yd1$jf5#O#N#M#H#G#\
F#E.Y~1#3(9/b2$jf5#O#N#M#H#G#F#E.p~1#3(9/wF$rb2.nq2.Xr2.mr2.tq2$qe1.nq2.pt2(2!au2!gu2.er2(8/
OAI.NumberTheory.Beal.ProbeCalculus.Read.interp_finset_sup 2 rI$al1#A.lC#4#3(4/Z2$ui1#C.oJ#5#1#6#\
0(6/
OAI.NumberTheory.Beal.ProbeCalculus.Read.interp_ofBody 6 aF$ci1.nE$fk1(2/d4$ci1.w8$fk1(2/o1$ci1.o\
K$fk1(2/d1$ci1.wL$fk1(2/R$ci1.vM$fk1(2/L$ci1.lN$fk1(2/
OAI.NumberTheory.Beal.ProbeCalculus.Read.interp_of_approx 2 sE&W8#1#0(2/od1&tz3#K(1/
OAI.NumberTheory.Beal.ProbeCalculus.Read.interp_read_focus_shift 7 WB$tA$0$W7(2/h7$dr2$0$gg2._6$m\
R.eI.hI(6/rG&pl1$ZL#1$c7$0$D$D$Y9$0$D$WE.v3$0.Y4$0|.d5(4(3#P#A(6(2#P.cV!_Y1.qW1#5!ZY1$ZL#1$c7$0$D\
$D$Y9$0$D$WE.v3$0.Y4$0|.d5(4(3.WV#B(6(2.YV!wY1$ZL#1$M$D$D$D$p8$D$yF$D$zF$D$dH$D$sD$D$X6.v3.Y4$0|.\
i4(3(2(2(2(2(2$c7$0$D$D$Y9$0$D$WE.v3$0.Y4$0|.d5(4(3.WV#B(6$c7$0$D$D$Y9$0$D$WE.v3$0.Y4$0|.d5(4(3#P\
#A(6(6(2!kY1$ZL#1$M$D$D$D$p8$D$yF$D$zF$D$dH$D$sD$D$X6.v3.Y4$0|.i4(3(2(2(2(2(2.cT$M$D$D$D$p8$D$yF$\
D$zF$D$dH$D$sD$D$X6.v3.Y4$0|.i4(3(2(2(2(2(2$c7$0$D$D$Y9$0$D$WE.v3$0.Y4$0|.d5(4(3.WV#B(6$c7$0$D$D$\
Y9$0$D$WE.v3$0.Y4$0|.d5(4(3#P#A(6(6(6(2!pX1$ZL#1$M$D$D$D$p8$D$yF$D$zF$D$dH$D$sD$D$X6.v3.Y4$0|.i4(\
3(2(2(2(2(2.cT#9(6(2!kX1(G/f5&ql1$ZL#1$c7$0$D$D$Y9$0$D$WE.v3$0.Y4$0|.d5(4(3#T#E(6(2#T.ya1!ge1$ZL#\
1$c7$0$D$D$Y9$0$D$WE.v3$0.Y4$0|.d5(4(3.Xb1#F(6(2.ua1!ce1$ZL#1$M$D$D$D$p8$D$yF$D$zF$D$dH$D$sD$D$X6\
.v3.Y4$0|.i4(3(2(2(2(2(2$c7$0$D$D$Y9$0$D$WE.v3$0.Y4$0|.d5(4(3.Xb1#F(6$c7$0$D$D$Y9$0$D$WE.v3$0.Y4$\
0|.d5(4(3#T#E(6(6(2!xd1.ia1!ud1(B/D$c6.qb1.jb1.re1#5#1#0(6/Z3&rl1.qW1#5!ZY1$ZL#1$M$D$D$D$p8$D$yF$\
D$zF$D$dH$D$sD$D$X6.v3.Y4$0|.i4(3(2(2(2(2(2.cT#A(6(2.cV!th1(6/e3&rl1.qW1#5!ZY1$ZL#1$M$D$D$D$p8$D$\
yF$D$zF$D$dH$D$sD$D$X6.v3.Y4$0|.i4(3(2(2(2(2(2.cT#B(6(2.YV!al1(6/
OAI.NumberTheory.Beal.ProbeCalculus.Read.interp_read_shift 3 rB$rz3#I#H#G#F#E#D#C#8#7#5#4.i8#3#2(\
E/2$rz3#I#H#G#F#E#D#C#8#7#5#4.o8#3#2(E/2$rz3#I#H#G#F#E#D#C#8#7#5#4.u8#3#2(E/
OAI.NumberTheory.Beal.ProbeCalculus.Read.interp_tapMod 1 f9$rE$D.p4.X7.m5.Z7.q5!k8!X9(8/
OAI.NumberTheory.Beal.ProbeCalculus.Read.interp_ticket_shift 7 bK$aP#D#C#B.kJ!mJ.oJ.qJ#0(8/f3$aP#\
D#C#B.rE!vE.xE.zE#0(8/q1$aP#D#C#B.lO!nO.pO.rO#0(8/o1$aP#D#C#B.r6!Y7.f7.hQ#0(8/P$aP#D#C#B.r6!Y7.f7\
.bR#0(8/N$aP#D#C#B.r6!Y7.f7.zR#0(8/Q$aP#D#C#B.r6!Y7.f7.m7#0(8/
OAI.NumberTheory.Beal.ProbeCalculus.Read.le_of_eval 1 fD!eD/
OAI.NumberTheory.Beal.ProbeCalculus.Read.mask_le_tapMod_exact 1 rw1$Y1.xC.YI!wI!qw1(4/
OAI.NumberTheory.Beal.ProbeCalculus.Read.mk_le_iff 1 qC!pC/
OAI.NumberTheory.Beal.ProbeCalculus.Read.mk_pack_mono 2 fG$bH$0$0.o8.b6$g1$g1.~8.Y9.p9.s9.k8(B/o3\
$Y1.s5.~6!x7!xJ(4/
OAI.NumberTheory.Beal.ProbeCalculus.Read.pack_sup 3 yD!vD/2$ml9#A#9#7#6#5#4#3#2#8.i4.W6!_D(C/q4!j\
I/
OAI.NumberTheory.Beal.ProbeCalculus.Read.pi._proof_1 1 T$ll9#5#4#3#2#1#0(6/
OAI.NumberTheory.Beal.ProbeCalculus.Read.pi._proof_2 1 M$qz3#4#3#2#1#0(5/
OAI.NumberTheory.Beal.ProbeCalculus.Read.pi.eq_1 2 j2$nl9#A#7#6#5#4#0(6/7$ol9#A#7#5#3#0(5/
OAI.NumberTheory.Beal.ProbeCalculus.Read.raise_bot 1 uB$Zv2#B#A#9.t8#8#5#7#6#1(9/
OAI.NumberTheory.Beal.ProbeCalculus.Read.raise_tap 1 cL$Zv2#E#D#C.cA#B#8#A#9#1(9/
OAI.NumberTheory.Beal.ProbeCalculus.Read.realizes_bot 1 xB$st1.~1.d4.X6.Z6!oB(5/
OAI.NumberTheory.Beal.ProbeCalculus.Read.realizes_finset_sup 3 iJ$We2#A.gF#4#5.jF.~F.uF#3(8/e2$al\
1#9.pD#4#3(4/Y2$ui1#B.nM#5#1#6#0(6/
OAI.NumberTheory.Beal.ProbeCalculus.Read.realizes_tap 1 u2$rf5#A#7#4#0(4/
OAI.NumberTheory.Beal.ProbeCalculus.Read.seed_pack 1 s5$aP.j3.o3.u3.l4!r4.x4.X5#0(8/
OAI.NumberTheory.Beal.ProbeCalculus.Read.sup_pi 2 ua1!ra1/W3!od1/
OAI.NumberTheory.Beal.ProbeCalculus.Read.tapMod_dvd 1 i6$x8$r1.s3.s3(2$WH.s3(1(2/
OAI.NumberTheory.Beal.ProbeCalculus.Read.tapMod_grow 1 zf1$bH$0$0$0.mB$g1$g1$x2.sL.cB.wL.wA(B/
OAI.NumberTheory.Beal.ProbeCalculus.Read.tapMod_le_tap 1 g6$x8$r1.p3.p3(2$WH.p3(1(2/
OAI.NumberTheory.Beal.ProbeCalculus.Read.tapMod_mono 1 j6$x8$r1.t3.t3(2$WH.t3(1(2/
OAI.NumberTheory.Beal.ProbeCalculus.Read.tapMod_ne_zero 1 tG!mG/
OAI.NumberTheory.Beal.ProbeCalculus.Read.tapMod_upgrade 1 hJ$bH$0$0$0.l5$g1$g1$x2.u5.y5.W6.g5(B/
OAI.NumberTheory.Beal.ProbeCalculus.Read.tap_ub 5 XD$sG/O&s~9.s6#1$G$0$iL$0.yP(2.s6(3!mD.r4$G$0$P\
.u4(3!s9(7/o5$k2$V$0$l2$0.eP(2$m1$0%0$i2$0.gR(2(3$X1$0.n6.xG(3(4.ZH$sU$0$g1$e1$v5$fB.xG(6!iJ(4/pA\
&u~9.YM.ZM$_5$0.xP.YM$mA$0$v4.YM.pG&d5.pF#0.YM!oN(4(5(4$Y1$V$0$l2$0.eP(2$m1$0%0$i2$0$u2$0$p6$0$y5\
$0$o6$0.xP(2(2(2(2(2(3$G$0$t4$0$l5$0$m5$0$d6$0.xP(2(2(2(2.YM(3(4$V$0$l2$0.eP(2$m1$0%0$i2$0$u2$0$p\
6$0$y5$0$o6$0.xP(2(2(2(2(2(3.YM(4$p5$0.xP$e1.qR.YM(5&d5.pF#0.YM!oN(4(4.aL.pF!zT.sF!vM!oN(A/1&t~9.\
XK.fK!~K.aL.sF!vL!XU(7/
OAI.NumberTheory.Beal.ProbeCalculus.Read.tile_ub 2 ~R&f~1._O.fQ!sR.cP.xO!XQ!YR(7/uv1&g~1.Xc2#M.cc\
2.nc2._o2.Ze2#H$G$0$P.Ze2(3#4.ai2!nr2.ji2!yq2.We2!jo2.Zd2!ln2(H/
OAI.NumberTheory.Beal.ProbeCalculus.Read.ub_finset_sup 2 hN$al1#A.rD#4#3(4/Y2$ui1#C.dO#5#1#6#0(6/
OAI.NumberTheory.Beal.ProbeCalculus.Read.ub_fresh 2 gi1$Xo3.ke1.te1#C.df1!ai1.oh1(6/r6$Y1.gT.YU!~\
U!~o1(4/
OAI.NumberTheory.Beal.ProbeCalculus.Saturation.Edge.transport._proof_1 1 _7$rl9#8#7#6#5#4#2#1#0(8/
OAI.NumberTheory.Beal.ProbeCalculus.Saturation.Edge.transport._proof_2 1 q5$Y1$if5#6#5#4.j1.X2!Z2\
!b2!a4.g4.j2.m4#6$aq1#7#6#5#3#0(5$pl9#8#7#6#5#3#1$q2$XY3$aq1#8#7#6#4#1(5$aq1#8#7#6#5#1(5(2$aq1#8#\
7#6#4#1(5$aq1#8#7#6#4#1(5$aq1#9#8#7#6#2(5^$mX2$XY3$aq1#8#7#6#4#1(5$aq1#8#7#6#5#1(5(2$aq1#8#7#6#4#\
1(5$aq1#8#7#6#5#1(5$Xd7$aq1#8#7#6#4#1(5$aq1#8#7#6#5#1(5(2(4$ql9#8#7#6#5#4#2#1(7#0(6(7^^(C$if5#6#5\
#4.j1.p1!v1!~1!a4.g4.h2.m4._3(C$wk9#6#5#4.j1.p1!v1!~1.X2!Z2!b2.h2.j2.g5._3!a4.g4.m4!o5(I!t4(4/
OAI.NumberTheory.Beal.ProbeCalculus.Saturation.Projection.exists_address 1 ZY1$Ys9.XF.sH.qF!YY1(4/
OAI.NumberTheory.Beal.ProbeCalculus.Saturation.exists_att 1 aA$aP#D#C#B#A#8#7#6#0(8/
OAI.NumberTheory.Beal.ProbeCalculus.SectorTap.Box.exists_flip 2 fE$p4.q9#0(2/y3!pH/
OAI.NumberTheory.Beal.ProbeCalculus.SectorTap.Box.val_bound 1 bJ&p8.mE.uB!tF.s5!aJ(5/
OAI.NumberTheory.Beal.ProbeCalculus.SectorTap.Box.val_injective 1 v8$Wx2$2.c4.f4.h4!u8(5/
OAI.NumberTheory.Beal.ProbeCalculus.SectorTap.Extension.fresh_tap 5 ZK&hu7$ZL#0$m1$D%0$i2$D$eG$D$\
Z8$D$a8$D$r9$D$q9$D$X6.lD.uD$0|.YE(3(2(2(2(2(2(2(3(2!sJ.rF(3/xD$bH$0$0$0.iB$g1$g1$x2.XN.YB.bN.mA(\
B/cL$x8$r1.Wo1.Wo1(2$WH.Wo1(1(2/YF!ec2/c9$yL.Wh2.hj2.kj2.oh2$YK.Wh2.wk2(2!Zl2#5#1(8/
OAI.NumberTheory.Beal.ProbeCalculus.SectorTap.Extension.ub_of_le 1 qF$x8$r1.tC.tC(2$WH.tC(1(2/
OAI.NumberTheory.Beal.ProbeCalculus.SectorTap.Residual.literal_bound 7 Xf1&pc3._c1.Wd1#H.bd1#G(5/\
c6&qc3$c7$1$0$0$Y9$1$0$wI$0$sI$0$~J$0.yY1(2(2(2(3.aX1#C(6.~Y1#C!_j1$c7$1$0$0$Y9$1$0$wI$0$sI$0$~J$\
0.yY1(2(2(2(3.aX1.tA(6!lk1.jg1.iY1.Yh1!wg1.ka1.hW1#D!bg1.bh1.si1!_i1.eh1.ak1!dk1!jh1!uj1!jk1.fW1(\
O/9&oc3$w1.cM$0.ZY1.sM.cM$E$0$0$0,zX1H,fW1H$E$0$0$0,yZ1H,jW1H$M$0$0$0,ca1H#N#0#2(2.ga1(6(6(6^(5.f\
W1.zf1!qf1.dW1!if1.hW1#D.nW1.bX1#C!el1(C/3&x5.hR.zS.WU!hV.fR!rl1(6/fC$bH$0$0$0.dL$g1$g1$x2.mt1.oH\
.qt1.ZH(B/s7$x8$r1.k_1.k_1(2$WH.k_1(1(2/xS$x8$r1.o_2.o_2(2$WH.o_2(1(2/
OAI.NumberTheory.Beal.ProbeCalculus.SectorTap.Residual.recover 1 nC&Xc4._A.i5!cC.eB!mC.gB!fC(7/
OAI.NumberTheory.Beal.ProbeCalculus.SectorTap.Residual.value_eq_sum 4 yL$kF.c8#D.o8.Y5(4/n2$r~1.e\
K#F.oM.yM.gO._K.WL(7/Z4$kF#D$3.Y5.i1(4/x1$gB#F$3.zM.i1#5.hU.jU(7/
OAI.NumberTheory.Beal.ProbeCalculus.SectorTap.eventually_injOn_modO 12 WJ$su2#9#8#7(3/iQ$xr3.oN.g\
M.YN.di1.uP(5/5!oj1/~E$kF.tN.kr1.XW1.gt1(4/m6!xY2/3&jt1#3.vt1.fq1!_u1!dZ2(5/0$x1.uq1.up1!cr1!eZ2(\
4/e7$lk6.Yb2.tN.oa2.ef2$pO.tN$~J.tN$lA.tN.rU(2(2(2$mu4.jO$2$pO$2$ZY8(2(3$odA.Yb2$2$2$dB$dB.dC.dC!\
iC!iC.tN.oa2.XO.ua2.eO.Xb2.tb2!lg2(H(7/6$uP.oa2.jO.kS.cd2.ed2._d2!sg2#0(8/O&~t2.mV#3!nh2.hc2!ih2(\
5/4&st5#D#C#B.ji1!Xp1.hi1!sh2(7/1&rt5#D#C#7#5!uh2(5/
OAI.NumberTheory.Beal.ProbeCalculus.SectorTap.exists_bound 1 aI&Wx7.pF#3!tF.~F!cG.rE!XI(7/
OAI.NumberTheory.Beal.ProbeCalculus.SectorTap.exists_site 7 t9&5.v7.t9(2/wB&xh1.aI.cI#D#A!lL(5/s5\
&bc8.w5#I$ZL#0$M$D$D$D$p8$D$yF$D$zF$D$dH$D$sD$D$X6.iM.sM$0|.vN(3(2(2(2(2(2.YO$c7$0$D$D$Y9$0$D$WE.\
iM$0.sM$0|.YN(4(3#H#A(6(6(2!uP#H.iO!~Q(7/pD&ec8#I#C#H#G!we1(5/e8&fc8#M.lh1#0.hh1.el1(5/m3&gc8#Q#K\
#P.mo1!rq1(5/z2$Y7.zS.bT&cc8.pW1.Zd1#I#H#G!rd1!Xf1.uS!zc1(9&dc8#I.ff1.YT!nt1.uS.WT!Zr1(7(4/
OAI.NumberTheory.Beal.ProbeCalculus.SectorTap.fee_tendsto 1 _4&lW3/
OAI.NumberTheory.Beal.ProbeCalculus.SectorTap.instNeZeroNatSeq 2 u5$~w1$1.B$hv1!n5.f3!m4(6/m2.Y7$\
j8,m5H&i~1,g6H#0(2(2^/
OAI.NumberTheory.Beal.ProbeCalculus.SectorTap.instNonemptyBox 1 r5&Zf2.f2!q5(2/
OAI.NumberTheory.Beal.ProbeCalculus.SectorTap.log_card_Box_le 8 ~J$Y1$~1$2$qA.gD.iF(4$~1$0.aE.mE.\
hF(4$~X8$0$~G$4$uV.hF(5$zs2$0$v4.L.hF._J(5(4/J&xw2.jF!WK(2/Z5$ig2#8#7(2/b4&ww2.jF.hF!iM.vF.wK.yK!\
sL!vM;tPF;uTF(A/0$Y1.YG.wF!qK!zT(4/4&b3.bB.gA!~B.y4!YU(5/1&vw2.v8.e6#4!WA.y4!aU(6/1&uw2.q1.y4!W6.\
Z2#4!cU(6/
OAI.NumberTheory.Beal.ProbeCalculus.SectorTap.log_le_log_add 2 vG&sc3#5#4#3#0(4/4&rc3$l4$E$0$0$0.\
f1#5$G$0$P#4(3(6(1.o1.q1!W6#5$G$0$t4$0$l5$0$m5$0$d6$0.p6(2(2(2(2#4(3!l8#3!wG(9/
OAI.NumberTheory.Beal.ProbeCalculus.SectorTap.log_range_le 5 nD$Wx2#D.t7#2#1!mD(5/k7$sG/K$Y1$V$0.\
cO.yJ.lH(4.eI$zY9$0.iH$e1!mK$oH$hl2$0.iH!WL(3.pF(7!qL(4/jD&Xt3.wV$n8$0.i4.cW1(3!xY1$n8$0.i4.ZW1(3\
.uV!qY1.aV!oX1(8/4&_6.xS.wT!gV.pQ!dZ1(5/
OAI.NumberTheory.Beal.ProbeCalculus.SectorTap.log_range_sub 7 ab1&qJ.yR$n8$0.tS$d1$2$2$2$aI$2$kx4\
(2.nU.tU(6(3!za1.oU.uU.Zb1(6/h4&oa4$Y6$0$t8$W5$n8$0$wH.nU(3(4.WS!Yf1$Y6$0$t8$W5$n8$0$wH.tU(3(4.aS\
!kf1.kd1!ge1(8/oD&na4.n9(1/C&ma4$l4$M$0$0$0.yD$E$0$0$0.qI.lg1$M$0$0$0.yD$jA.kq1(1.nq1(6(6.YI(6(1.\
tq1.wq1!lt1.hq1!at1(6/4&la4.ln1.qm1!eo1.so1.ah1!hp1.cI!pt1(8/1&ka4.Zl1.yi1.pJ!gm1.cI.ah1!st1(7/2&\
ja4.hI.ah1!qi1.cI.tI.pJ!ut1.yG!xf1(9/
OAI.NumberTheory.Beal.ProbeCalculus.SectorTap.seq_tendsto 4 u1$unB#3#2#0(3/~3$p4.b5#2(2/1#1/z2!e8/
OAI.NumberTheory.Beal.ProbeCalculus.SectorTap.sweep_entropy 11 jl1&dv4#7#5(2/p7&cb6#e1#W1._r1!ys1\
(4/p8&yo3#f1#I#D.p_1!n~1(5/2&db6.Zt1#I!s~1(3/l4&eb6#J#4(2/f_1&fb6.qq3#v1(2/rB&gb6#t1#r1(2/kD&L$X1\
$0._k1.mw4(3$cA$0$g1$e1$v5.mw4(5(2/Y1&hb6#b1.nv4!uy4.nw4#w1!ux4.zv4(7/C&f8.ko4!bz4.xp4.nq4!zy4(5/\
c6&L$X1$0._k1.rq4(3$cA$0$g1$e1$v5.rq4(5(2/
OAI.NumberTheory.Beal.ProbeCalculus.SectorTap.tap_floor_bound 5 ci1&mo6.ee1.yf1#0.he1(4/y9&oo6.ml\
1$oP#5(3/1&no6#5.Zk1!as1.yf1.he1!yk1(6/6&lo6$sH#C$0.uR.xR.pH.XU(6$w1#C$0$x2.pH.XU(5$G$0$P.lQ(3!lT\
.hb1#5!sd1$sH#C$0$x2.r2.pH.de1(6.he1.ve1!qf1.vb1!ac1.yf1!ci1!wa1!bs1(H/U&ko6#7#6#4.YC!ys1(5/
OAI.NumberTheory.Beal.ProbeCalculus.SectorTap.with_cast 4 oV&nW7#K#C.lA#L!q3(5/bD&oW7.sh1.fi1#P#I\
.lh1#8(6/a3&pW7.fE#P!ul1#O(4/iH&po4.Y~1(1/
OAI.NumberTheory.Beal.ProbeCalculus.Weak.add 3 mU$bg1.jQ.oQ.zQ.hS.xR.mS!iU!lU(8/A$bg1.jQ.oQ.zQ.hS\
.XS.tS!iU!wU(8/o8$qvB.bY1.bY1$S^,qY1F#5#4#3(6/
OAI.NumberTheory.Beal.ProbeCalculus.Weak.comap 1 eU#2#1.zP.YQ(3/
OAI.NumberTheory.Beal.ProbeCalculus.Weak.idem 2 wR$bg1.eN.kN.tN.qN.xO.qN!nQ!vR(8/G$bg1.eN.kN.tN.q\
N.~O.aS!nQ#0(8/
OAI.NumberTheory.Beal.ProbeCalculus.World.Has.add 3 y7$x1.h7.k7!u7#1(4/N$x1.Z8.c8!m8#0(4/O$Y1.d4.\
c5!Z6!i9(4/
OAI.NumberTheory.Beal.ProbeCalculus.World.Has.change_focus 1 hE$Y1.Y8.y8!XA!gE(4/
OAI.NumberTheory.Beal.ProbeCalculus.World.Has.neg 2 f7$x1.u6.x6!b7#0(4/J$Y1.p3.o4!l5!y7(4/
OAI.NumberTheory.Beal.ProbeCalculus.World.Has.post_push 1 ~E!_E/
OAI.NumberTheory.Beal.ProbeCalculus.World.HasResidue.smul 1 gC$gB.g7.q6.r7.u7.g8#2.l8(7/
OAI.NumberTheory.Beal.ProbeCalculus.World.HasResidue.sub 1 bD$kF.v7.y6.c8.j8(4/
OAI.NumberTheory.Beal.ProbeCalculus.World.HasTapMod.add 1 cK$l~2.xD.zD.iE.uE.WB.pH.tH(7/
OAI.NumberTheory.Beal.ProbeCalculus.World.HasTapMod.at_exact 3 jA$WD$1$t9$1$YD(2(2/YB&yM/~3$bN.fN\
!lP(2/
OAI.NumberTheory.Beal.ProbeCalculus.World.HasTapMod.congr 1 _I!rI/
OAI.NumberTheory.Beal.ProbeCalculus.World.HasTapMod.dvd 1 WL!vK/
OAI.NumberTheory.Beal.ProbeCalculus.World.HasTapMod.map 3 qM$Wp3.sF.h5.aG.u6.bH#C#0(7/K!YN/1!gN/
OAI.NumberTheory.Beal.ProbeCalculus.World.HasTapMod.natCast_mul 1 vQ!oQ/
OAI.NumberTheory.Beal.ProbeCalculus.World.HasTapMod.of_mul 5 eU$xf1#J#6#4#0(4/1$kdB.oJ.u1$fY9.nJ!\
eU!tG(3(3/E$tW4.XH.dH$Wz3#F#E#A(3.iB!uU(5/eh1$Wp3.hu1.hy1.af2._a2.hb2.iy1#3(7/V!yg2/
OAI.NumberTheory.Beal.ProbeCalculus.World.HasTapMod.send_exact 2 n9$Xp3.b4.X4.r4.X5.k5(5/8$p4.u6!\
o9(2/
OAI.NumberTheory.Beal.ProbeCalculus.World.HasTapMod.send_mod 2 kD$kF.a3.h2.o3.v3(4/Y3$gB.a3.h2.o3\
.v3._3.hE#0(7/
OAI.NumberTheory.Beal.ProbeCalculus.World.assigns_atom 1 w6$ek1.b4.n1.w3!p6(4/
OAI.NumberTheory.Beal.ProbeCalculus.World.assigns_iff 1 YC!wB/
OAI.NumberTheory.Beal.ProbeCalculus.World.assigns_pi 1 oB$Y1.u9$r1.v5.s9(2$pH.s9.v5(2!hB(4/
OAI.NumberTheory.Beal.ProbeCalculus.World.assigns_shift 2 t6$mnB#7#6#5#4#3.h1#0(7/p3$fnB#7#6#5#4#\
2.n8#1#0(8/
OAI.NumberTheory.Beal.ProbeCalculus.World.free_sum 1 hF$Wi1.mA.mA,a9H^$x8.mA$km1#4#3#0(3(2(3/
OAI.NumberTheory.Beal.ProbeCalculus.World.hasResidue_mulVec 1 yC$cN.y9.zA.kA#2.oA(5/
OAI.NumberTheory.Beal.ProbeCalculus.World.hasResidue_pointwise_sum 2 rB$kF.l8.X6.t8.w8(4/oA!~L/
OAI.NumberTheory.Beal.ProbeCalculus.World.hasTapMod_iff_mod 1 nd1!gd1/
OAI.NumberTheory.Beal.ProbeCalculus.World.hasTapMod_of_at 1 sW1$Y1.eM.jP!mQ!rW1(4/
OAI.NumberTheory.Beal.ProbeCalculus.World.hasTapMod_sum 2 ~G$al1#8.bB#4#3(4/a2$ui1#A.zH#5#1#6#0(6/
OAI.NumberTheory.Beal.ProbeCalculus.World.has_focus_pull_of 2 mR$x8$r1.gN.gN(2$WH.gN(1(2/m7$Y1.eE\
.YF!tG!WZ1(4/
OAI.NumberTheory.Beal.ProbeCalculus.World.has_mask_of_injective 6 ft1$nf5#M#L#K#I#G#F#B#A#E#D#7(B\
/f4$sz3#M#L#K#I#H#G#F#B#A#9#8#2._o1#6#7(F/p1$nf5#M#L#K#H#G#F#9#8#E#D#7(B/g5$of5#P#O#N#L#J#I#2#E#D\
#H#G#A#1#0(E/v2$sz3#P#O#N#L#K#J#2#E#D#C#B#5.p~1#9#1(F/o1$of5#P#O#N#K#J#I#2#C#B#H#G#A#1#0(E/
OAI.NumberTheory.Beal.ProbeCalculus.World.has_mask_pi 1 bK$x6._6.kJ.dC!_J(4/
OAI.NumberTheory.Beal.ProbeCalculus.World.has_of_approx 2 WY2$hfC._n1.Zs1.y~1._s1.cX2.hp1$bY2._n1\
.lr1.hp1$yg9#R#Q(2(4$df9._n1.jX2.hp1(3#0(9/i1$Y1.k6.h7!e8!iZ2(4/
OAI.NumberTheory.Beal.ProbeCalculus.World.has_push 3 di1$eO.YP._O.jP.uP.k6.oX1.tH(7/T$x1$F._O.hh1\
.nX1(3$F._O$M._O._O._O$p8._O$pk1._O.vP(2(2.hh1.mX1(6.kX1(3$wY6._O.rP.hh1.kX1.mX1(5!xi1(4/9!cj1/
OAI.NumberTheory.Beal.ProbeCalculus.World.has_res 1 Z7$Yt1#B#A#9#8#7#5#4#3#2.r3(A/
OAI.NumberTheory.Beal.ProbeCalculus.World.has_shiftSeq 1 y6$Yt1#A#9#8._1#6#5#3#2#1.h3(A/
OAI.NumberTheory.Beal.ProbeCalculus.World.has_sup' 1 ZJ$Y1.hF$r1.mB.fF(2$pH.fF.mB(2$Wm7#8#3#4#2.x\
I(5(4/
OAI.NumberTheory.Beal.ProbeCalculus.World.has_tapSeq 2 m6$Yt1#9#8#7#6#5#4#2#1#0.X3(A/Z1$WU.n5.k2.\
b2!j7(4/
OAI.NumberTheory.Beal.ProbeCalculus.World.lift_adm 1 g7!f7/
OAI.NumberTheory.Beal.ProbeCalculus.World.lift_supplies 1 YM!xL/
OAI.NumberTheory.Beal.ProbeCalculus.World.sees_comap 4 pA$xf5#F#E#D#C#B#9#7#6.c5#3(A/v9!gK/x2$xf5\
#G#F#E#D#B#9#6#5.kB.Y7(A/b1$Y1.iL$r1.hL.~C(2$pH.~C.hL(2!eO(4/
OAI.NumberTheory.Beal.ProbeCalculus.World.sees_empty 1 e7!X7/
OAI.NumberTheory.Beal.ProbeCalculus.World.sees_finset_sup 1 YB$qI.m6.m6,mAH^$_d2#3#0(2(3/
OAI.NumberTheory.Beal.ProbeCalculus.World.sees_raise 3 bF!YF/r9&em1#5#4$ZL#0$m1$D%0$i2$D$eG$D$Z8$\
D$a8$D$r9$D$q9$D$X6.z3.c4$0|.m4(3(2(2(2(2(2(2(3(2!oO.yN!tO(6/qF$ly2._H.vT.yW1(3/
OAI.NumberTheory.Beal.ProbeCalculus.World.sees_tap 1 ZC$rf5#D#9#5#0(4/
OAI.NumberTheory.Beal.ProbeCalculus.World.sees_tapMod_ne_zero 1 XO$Y1.nI$r1.tB.lI(2$pH.lI.tB(2!wN\
(4/
OAI.NumberTheory.Beal.ProbeCalculus.World.sees_tapMod_of 1 pI!oI/
OAI.NumberTheory.Beal.ProbeCalculus.World.send._proof_1 1 t8$Xp3.f2.a2.s2.Y3.l3(5/
OAI.NumberTheory.Beal.ProbeCalculus.World.send._proof_2 1 wA$uq2.s2.n2._2.g3.y3.~6.b7(7/
OAI.NumberTheory.Beal.ProbeCalculus.World.shiftSeq_surjective 1 x7!o7/
OAI.NumberTheory.Beal.ProbeCalculus.World.supplies_bot 1 yA!xA/
OAI.NumberTheory.Beal.ProbeCalculus.World.supplies_finset_sup 2 _B$qI.o7.o7,iBH^$_d2#4#0(2(3/pB$Y\
1.vL$r1.eH.tL(2$pH.tL.eH(2!hN(4/
OAI.NumberTheory.Beal.ProbeCalculus.World.supplies_iff 1 _o1!zo1/
OAI.NumberTheory.Beal.ProbeCalculus.World.supplies_prod 1 hE$~jB.z4.f8._8.r7(4/
OAI.NumberTheory.Beal.ProbeCalculus.World.supplies_sup 1 dB$_k9#A#9#8#5.X3.c2#4#3.s3.z5.u5$hi9#7(\
1(C/
OAI.NumberTheory.Beal.ProbeCalculus.World.transition 1 vZ1!oZ1/
OAI.NumberTheory.Beal.ProbeCalculus.drift_atom 2 YM&xj7.d5!xL.Y1.i1(4/A&wj7.d5.Y1.i1!YM(4/
OAI.NumberTheory.Beal.ProbeCalculus.drift_prod 1 wC&sA.k5.n8!j9.z5.e7!g8.n5!uC(8/
OAI.NumberTheory.Beal.ProbeCalculus.fle_eq 1 nA&pc2#9#8.u9(3/
OAI.NumberTheory.Beal.ProbeCalculus.isIso_shearEquiv 1 vC$cd7.v2.v2$pd7.v2.v2.v8.v8!yA!yA(6.dC!mB\
!mB(6/
OAI.NumberTheory.Beal.ProbeCalculus.ray_bound 4 nd2&wp9.q~1.s~1.y~1#6!cd2(5/U&xp9#4#3.Wx1(3/e4&yp\
9.q~1.cf2#6!li2.s~1(5/9&vp9.qx1.tx1#4!Xj2(4/
OAI.NumberTheory.Beal.ProbeCalculus.slide_mid_shift 4 sB$x6$D.W7.x3$zwC$0$D$g1.q3.h6#0(6(4/i8$qv8\
$0$D$g1.q3.h6.mD(6/q5&j~1/C$rE$D.t3.oD.oC.rD#0!ZK!aQ(8/
OAI.NumberTheory.Beal.ProbeCalculus.taps_const 1 w8$i3.j5._5!i8(3/
OAI.NumberTheory.Beal.ProbeCalculus.valid_sep 1 q3&8/
OAI.NumberTheory.Beal.ProbeCalculus.valid_shift 2 cL$bg1.dH.lH.wH.cJ.uI.gJ!YL!bL(8/6$bg1.dH.lH.wH\
.cJ.zI.lJ!YL!iL(8/
OAI.NumberTheory.Beal.ProbeCalculus.valid_tap 2 r6$xh9.q1.q1.n1!s1.g5._2.u4$rX2$D._2(2(8/lK&pc2#9\
#8.iQ(3/
OAI.NumberTheory.Beal.ProbeCalculus.weak 1 ~4&8/
OAI.NumberTheory.Beal.ProbeCalculus.weak_sum 1 i4$zk1.u3.X4.b2$cr7#9.q3#3.y3#2#1(6(4/
OAI.NumberTheory.Beal.Profile.Covers.finite_tail 11 r2&c9#4#1(2/YK$xC$0$~9(2/b1&ic8#4#0(2/1&hc8#D\
#A.fK!~N#6!kL(6/p7$x1.eU.hU!mV#E(4/Z2&iJ#F#6#0(3/4&ae1#S#O.~V.ZW1!vX1(5/_5&um7#S$a1$0$2$0.XH#Y1.Y\
d1(6#D#3.fd1!vd1(6/2$x1$~1$0.oF#S$E$0$0$0.uT$G$0$t4$0$l5$0$m5$0$d6$0.zL(2(2(2(2.ZW1(3#D(6(4$~1$0.\
oF$E$0$0$0.uT.ZW1#S(6#D(4$bd6$0.zL$e1!uM#S#D.ZW1!oZ1(8!zd1(4/9&jc8#D#G!de1.~V#S.Xb1!zX1!~d1(8/O$m\
cC$0.ca1.le1#C(4/
OAI.NumberTheory.Beal.Profile.EnergyLe.add 1 ZB&ky8#5.g4#7.Y6#6.q6!_A.c4.~5.n6!kA(B/
OAI.NumberTheory.Beal.Profile.EnergyLe.const 2 h5&ve9#7#6#5#1#E(5/0&Wk6#5#E#7#6!h5(5/
OAI.NumberTheory.Beal.Profile.EnergyLe.dilate 3 nD&_p9#F#7#6#5!mD(5/m4&~p9#F#7#D#6#B#5#9!_H(8/4&z\
p9#F#5#H$E$0$0$0.k2#F#5(6(1#7#J$E$0$0$0.k2#F#7(6(1#6#I$E$0$0$0.k2#F#6(6(1!ZI(8/
OAI.NumberTheory.Beal.Profile.IsBand.dilate 3 a6$et2$0$WA$rA!_5#9(5/l2$xC$0$~9(2/4&A#5#3$G$0$P#9(\
3$Y1$V$0$l2$0.f9(2$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.r7(2(2(2(2(2(3$G$0$t4$0$l5$0$m5$0$d6$0.r7(2(2(\
2(2#9(3(4$V$0$l2$0.f9(2$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.r7(2(2(2(2(2(3#9(4$p5$0.r7$e1.q8#9(5#6(4(\
4/
OAI.NumberTheory.Beal.Profile.IsBand.mass_lt_top 1 s7$dw3$0$WA$pv1.h5!r7#9#0(7/
OAI.NumberTheory.Beal.Profile.IsBand.window 2 z5&dc3.h3#4!q5.f4$f8$0$fY2$0$4(2#B#4(4!f5.x5(7/k1&e\
k2.h3#B!m3.f4!Z7(5/
OAI.NumberTheory.Beal.Profile.Radial.dilate 2 o3$et2$0$WA$rA!i3#3(5/_5$si2$0$0.f2.f2.u6$xc4$0.f2$\
rA!h3#3(5.J.g8!~8(9/
OAI.NumberTheory.Beal.Profile.Radial.hinge 3 b7$aj1$0$WA.i1!~6#3(5/z3&ZX2#5#2$G$0$P#1(3$Y1$V$0$l2\
$0$W4$0$e1(2(2$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.X6(2(2(2(2(2(3$G$0$t4$0$l5$0$m5$0$d6$0.X6(2(2(2(2#\
1(3(4$V$0$l2$0$W4$0$e1(2(2$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.X6(2(2(2(2(2(3#1(4$p5$0.X6$e1.sA#1(5#0\
(4(4/v9&es5#4#5#6$G$0$P#1(3#0(5/
OAI.NumberTheory.Beal.Profile.Radial.integrable_of_support 2 iM&tt5.rI#5!eM.qF#E!jK(6/o2&ut5.rI#E\
!wN.qF!ZN(5/
OAI.NumberTheory.Beal.Profile.Radial.logIntegrable_sub 3 bG$ft2$0$0$WA.l9$pv1.q4.iA.p9!aG!xC(A/YG\
$av2._S.M$tm5#G(1(3/u1$vX4$0$0$WI.vM#2;rX1B.zM(7/
OAI.NumberTheory.Beal.Profile.Radial.shift 1 a3$tA$0$W7(2/
OAI.NumberTheory.Beal.Profile.Shape.coord_zero 3 ~6$_n6.G.G.W2.W2.e3(5/W2$bo3#3.k7.c5;t8C(4/I&an8\
#3#2.W4$a1#3$1#3$_C#3$1$mD#3$kD#3$wN#3.k7(2(2(2(3.p7.c5(6.g5!o9!Y7!Z9(8/
OAI.NumberTheory.Beal.Profile.Shape.map_scale 2 WG$gB#8#7.Z9.l4#3.vD.aC(7/h1$cM#8#7.Y9.k4#3#2.jB(\
7/
OAI.NumberTheory.Beal.Profile.Shape.mul._proof_1 1 r2$fW2#3#4.b1.G(4/
OAI.NumberTheory.Beal.Profile.Shape.scale_one_apply 2 p9&yj7#4#3.a5$a1#4$1#4$_C#4$1$mD#4$kD#4.k8(\
2(2(3.p8.s7(6.d5!Y8!c9(7/7$p4.e5!p9(2/
OAI.NumberTheory.Beal.Profile.Window.map₂ 1 v2$xl9#8#7#6#5!f2!j2#2#1#0(9/
OAI.NumberTheory.Beal.Profile.integral_rise 3 h5&yw2.x2.Z2!i4.d3#6!Z5(6/c3&zw2.x2#6!_5.d3!_6(5/n7\
&_w2.rF.~9.n1#5!zF.cB!ZF.bA!rC(9/
OAI.NumberTheory.Beal.Profile.logHaar_Icc 4 X6$yz5$0$0$jA.s4#0(5/Y1$gk3$0$v4#4#3.Y5(5/X1$gk3$0$v4\
.f3.z1#0(5/Y3!YB/
OAI.NumberTheory.Beal.Profile.logHaar_ae_pos 1 f6$Y1.v1$yf7$0$0$V$0$zE,GH$jA#0(1(4^$ks8$0$eq8$0.l\
1(2$tq8$0.l1(2$xq8$0.l1(2.s1(5(3$vo8$0$0.l1$WA$jA$zf5.H.s1(8!e6(4/
OAI.NumberTheory.Beal.Profile.logHaar_integrableOn_Ici_inv 1 Z5$k2.Y2.m2!e3!Y5(4/
OAI.NumberTheory.Beal.Profile.logHaar_integrableOn_Ioi_inv 4 c9$yz5$0$0$jA.i4#0(5/m2$Y1.eA$r1.dA.\
m9(2$pH.m9.dA(2!mB(4/y1$Y1.X5.Z6!v6!pD(4/2$k2.Y2.m2!e3!sD(4/
OAI.NumberTheory.Beal.Profile.logHaar_integral_Ioi_inv 1 fA$Y1.w8$r1.v8.Y8(2$pH.Y8.v8(2!YA(4/
OAI.NumberTheory.Beal.Profile.logHaar_mul 4 X3$tA$0$W7(2/t2$et2$0$WA$rA!p5#2(5/c3$vXA/Y3&qV.YB.aB\
.gA!hB#3!xB(6/
OAI.NumberTheory.Beal.Profile.radial_rise 4 o5&y6.c4#6!Z5(3/q2&~2.c4.a4!X6#6$mN$0$4#6#5(4(5/m1&_6\
.c4#6!Z5.a4$mN$0$4#6#5(4(5/I&mS.c4.a4!X6(3/
OAI.NumberTheory.Beal.Profile.weight_mono 2 X5&we9#3#0.X2.a2(4/Q&f8#3#0.X2.a2!q5(5/
OAI.NumberTheory.Beal.Rate.Ladder.Fits.lit 3 z5$rB$Wm9.q4.t4.c5.f5$Xm9.X5!i5(8/l5$sG/jD&qW7.iO#0.\
mO!wO(4/
OAI.NumberTheory.Beal.Rate.Ladder.Fits.lt 1 w6&zj7#6#5!v6(3/
OAI.NumberTheory.Beal.Rate.Ladder.Fits.mul 1 j3&iV#5#4(2/
OAI.NumberTheory.Beal.Rate.Ladder.Fits.nn 1 n2&a7#1#0(2/
OAI.NumberTheory.Beal.Rate.Ladder.Fits.sq 1 W5&Zd1#2(1/
OAI.NumberTheory.Beal.Rate.Ladder.Fits.zero 1 ~1&sl1/
OAI.NumberTheory.Beal.Rate.Ladder.Helper.nToLe 1 d2$sG/
OAI.NumberTheory.Beal.Rate.Ladder.L_add 1 k5$ws1.h3.j3.l1(3/
OAI.NumberTheory.Beal.Rate.Ladder.L_gap 2 iA&xp4.u1!gA.v2!x9(4/a1&wp4.h2.v2.u1!r3.j2!mB!iA(7/
OAI.NumberTheory.Beal.Rate.Ladder.L_neg 1 f5&_~4.a3.c1.j2!X5(4/
OAI.NumberTheory.Beal.Rate.Ladder.L_one_big 4 _Z1&tg5.pB#1(2/b3&sg5.pB#1(2/5&rg5.o4#0;ad1F.s6;Wa1\
F(5/3&qg5.Z2.v2!j3!jd1(4/
OAI.NumberTheory.Beal.Rate.Ladder.L_rate 3 jE.vC$ZF$0$v4,rAH&ro6#0(1(4^/B&qo6.t1.h3.u6!l7.w1.r3$G\
$0$P.z4(3!o5$_5$0$z9$0$pA$0.g9(2(2.z4!mE(4(9/1&po6.c1.h3.r3!h4.z1.X7.w1!c3!vE(9/
OAI.NumberTheory.Beal.Rate.Ladder.L_strictMono 2 m4$sG/a6&rW7.X1.f1!s4.b1!pA(5/
OAI.NumberTheory.Beal.Rate.Ladder.L_zero 3 X4&pA.W2._3.Z2(3/5&oA.W2.Z2!X4(3/3&X3$jA$m1$0%0$i2$0$W\
I(2(3(1$oP.b2!e4(4/
OAI.NumberTheory.Beal.Rate.Ladder.U.B.add 3 j6&rV.Y5(1/y4&sV.pA.X8#0.o8!_9(5/~E&tV#B#A.eP!fQ.Z5!_\
P(6/
OAI.NumberTheory.Beal.Rate.Ladder.U.addMixed_B 2 kB&tc3.e4!hB.c4(3/p3&uc3#2(1/
OAI.NumberTheory.Beal.Rate.Ladder.U.inv_B 1 qF&sW7$G$0.~A$w2$0.qC#B(3(3.w2.XD.w8!nF(5/
OAI.NumberTheory.Beal.Rate.Ladder.U.mulNN_B 7 vJ&v~9#C#B.oH!uJ(4/r4&lL.sM#3#H#C(4/1&w~9#H#G.sM#4!\
lO(5/s3!aS/b1&ae1.sM#3.cR#H!iT(5/k4&pA#9!wX1#8(3/J&pw7#9#8!zX1(3/
OAI.NumberTheory.Beal.Rate.Ladder.U.mul_B 2 _3&tl1#A#9(2/q1&Yb1#A#0(2/
OAI.NumberTheory.Beal.Rate.Ladder.step_big 4 j6&~~4/B!p6/q8&YW5.9$G$0$P.9(3$_5$0.nA.9$mA$0$v4.9$m\
1$0%0$i2$0$WI(2(3&WW5.9#0(2(5(4.Y8!hF$Y1$V$0$l2$0.t9(2$m1$0%0$i2$0$u2$0.qA(2(2(3$G$0$t4$0$l5$0$m5\
$0$d6$0.nA(2(2(2(2.9(3(4$V$0$l2$0.t9(2$m1$0%0$i2$0$u2$0.qA(2(2(3.9(4$p5$0.nA$e1$oU$0.xB$e1$pU$0.W\
C.aC$4.WD(5(4.9(5&WW5.9#0(2(4#0(7/0&XW5.e7.Y8$G$0$P.9(3!s8!kF(5/
OAI.NumberTheory.Beal.Rate.base_pos 1 R$bh2.L!Q(2/
OAI.NumberTheory.Beal.Rate.big_r 1 v2&nn5/
OAI.NumberTheory.Beal.Rate.exists_lt_base 1 Z5$WD$1$t9$1$YD(2(2/
OAI.NumberTheory.Beal.Rate.exp_le_r 2 c8&kc8#1.v6#0(3/4&q~5.W3.S.t3.e1.m1!c2!f8(7/
OAI.NumberTheory.Beal.Rate.log_r 1 m4&hI.Z3.R.m1!f4(4/
OAI.NumberTheory.Beal.Rate.n_add 1 e4&hj2.Z3.e2.g2!l3.L!e3.W1.Y1!X4(9/
OAI.NumberTheory.Beal.Rate.n_one 1 s2&vc3.F.I!z1(3/
OAI.NumberTheory.Beal.Rate.n_pos 1 o2$sW1.d1#0!m2(3/
OAI.NumberTheory.Beal.Rate.n_strictMono 1 a3&qj1.I.g1!Z2.K.e2!t2!Y3(7/
OAI.NumberTheory.Beal.Rate.one_lt_cast_base 2 w3$sG/8$k2$V$0$l2$0$W4$0$e1(2(2.o2$X1$0.g2.H(3(4.I$\
ql1$0.f2$e1!e3$oH!w3.H(7!Y4(4/
OAI.NumberTheory.Beal.Rate.r_add 2 c5$q_2$0.y1.x2;~4E#1#0(6/O&ib6.M.W4!b4.e3.g3!c5.X1.Z1!u5(9/
OAI.NumberTheory.Beal.Rate.r_le_exp 3 pA!oA/1&kg6.b1#1!~2.Z1.n3.u3!e4!pA(8/0$x1.c1.W1!c2!rA(4/
OAI.NumberTheory.Beal.Rate.r_mul 1 j4&uA.M.f3!k3.l2!r3.g1!c4(7/
OAI.NumberTheory.Beal.Rate.r_neg 1 e4&uA.F.j3!o3$G$0$t4$0$l5$0$m5$0$d6$0$z9$0$pA$0.i1(2(2(2(2(2(2\
.t2(3!u3.M!X4(7/
OAI.NumberTheory.Beal.Rate.r_one 1 z2&_2.G.i1!a2.O!r2(5/
OAI.NumberTheory.Beal.Rate.r_pos 1 y3&XC.M.n1!b2!x3(4/
OAI.NumberTheory.Beal.Rate.r_strictMono 1 z4&WY5.O.r1!k2.Q.p2!Z3!x4(7/
OAI.NumberTheory.Beal.Rate.small 1 i4&pX4/
OAI.NumberTheory.Beal.Rate.tendsto_zero 1 y6&ul1#1#0(2/
OAI.NumberTheory.Beal.ScaledModel.Feeds.sum 3 xK$We2#B#2#6#7#1#0,pKD#5(8/g2$al1#8.ZG#4#3(4/a2$ui1\
#A.aO#5#1#6#0(6/
OAI.NumberTheory.Beal.ScaledModel.LeafPack._proof_1 1 Z4&W8#1#0(2/
OAI.NumberTheory.Beal.ScaledModel.RealizesProfile.add 2 oE!nE/uA$XO.nF.vF.ZG.wH.qI.ZM.dM(7/
OAI.NumberTheory.Beal.ScaledModel.RealizesProfile.congr 1 uG!tG/
OAI.NumberTheory.Beal.ScaledModel.RealizesProfile.const 1 b9!a9/
OAI.NumberTheory.Beal.ScaledModel.RealizesProfile.linearCombination 14 gS$me2.mK.uK#Q,nt1A.rM$ql2\
#Q#P#O(3,Wj3D#3#2(9/lK!vm1/Q&gx2#W1#V#U#T#S#R#1$yt4#L.eY1,yc1H|$Xw2.eY1.eY1,yc1H^.eY1$rs1,kb1H,qm\
1H,kb1H,Zr1I^(3^(3#K.og1#1#0(7$yt4#L.yc1$rs1.kb1.qm1.kb1,Zr1H^(3#K.pi1#0(6!cj1.cr1!wm1(C/u7#F#1#0\
(2/n5&Zt3#Y1#X1#W1.fx1.yw1.Zx1!jz1.bx1(8/5&Yt3#W1#V#U.Xo1._o1.Wp1!_q1$_H#W1#V.cr1(3.hr1!sr1.Xv1.m\
u1!tv1!lv1.aq1!ms1!Z~1(H/hN$qM#h1.tr2.rq2.tq2#0(5/d1$ty5#h1#g1.Yq2(3/~B$xM#i1$0.kw2$g1$e1.~w2.~x2\
.~~2(8/q1$um1#i1$0.kw2$g1$e1.~w2.~x2#H(8/5$um1#i1$0.kw2$g1$e1.~w2.~~2#1(8/Y2&bt3.vx2.Zw2#e1.Wa3$G\
$0$P#4(3!lc3.oY3.Xy2!sb3(9/5&at3.Yu2$u5$0.ev2.gv2$M$0$0$0.eA.dv2$E$0$0$0._A.mv2$G$0$P#3(3(6(6.g8(\
5!nx2.bu2#d1._u2$G$0$P#3(3!zd3(8/h3!fh3/
OAI.NumberTheory.Beal.ScaledModel.RealizesProfile.mono 1 YD!XD/
OAI.NumberTheory.Beal.ScaledModel.RealizesProfile.neg 2 gD!fD/WA$kF.fE.nE.zE.qG(4/
OAI.NumberTheory.Beal.ScaledModel.RealizesProfile.of_cover 5 m9&8/k6$mn7#A#2(2/w9$sa4#F#6#7#5.tP(\
5/v3$sa4#E#5#6#4.mT(5/b1$sa4#E#5#6#4.tU(5/
OAI.NumberTheory.Beal.ScaledModel.RealizesProfile.of_exact 2 mI!lI/_I$tl9.v6.W7.d7#9#F#E#8.w4#7.b\
S.dS.lS#0.kT(E/
OAI.NumberTheory.Beal.ScaledModel.RealizesProfile.smul 2 jD!iD/Z9$gB.i7.YF.cF.zG.uH#2.dK(7/
OAI.NumberTheory.Beal.ScaledModel.RealizesProfile.smul_boost 4 sL!rL/tD&uo6#H.aX1#3$G$0$P#2(3$Y1$\
V$0$l2$0$W4$0$e1(2(2$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.fY1(2(2(2(2(2(3$G$0$t4$0$l5$0$m5$0$d6$0.fY1(\
2(2(2(2#2(3(4$V$0$l2$0$W4$0$e1(2(2$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.fY1(2(2(2(2(2(3#2(4$p5$0.fY1$e\
1.ZZ1#2(5#1(4(5/1&to6.~V#0.YW1!zX1#H.aX1$G$0$P#2(3!kZ1(8/6&so6.zR.bT#G._S$G$0$P#1(3!sZ1(6/
OAI.NumberTheory.Beal.ScaledModel.RealizesProfile.smul_iff 4 vd1!ud1/wI!pw1/n7$gB.jV.Zf1.if1.Zh1.\
yh1#A.~h1(7/8$Y1.rv1.fx1$ek1.du1.dx1.qv1!bz1(4!kY2(4/
OAI.NumberTheory.Beal.ScaledModel.RealizesProfile.sup 1 x8!w8/
OAI.NumberTheory.Beal.ScaledModel.RealizesProfile.up_of_exact 2 q7&mS.j6.l6!h7(3/T&o8.j6!f8.l6.n8\
(4/
OAI.NumberTheory.Beal.ScaledModel.RealizesProfile.zero 1 l6$si3#9$vW4#9.p4(2.k6(3/
OAI.NumberTheory.Beal.ScaledModel.Val.mul 10 ZY3$ug2.fY2.dl2.ZW3.bW3.dW3!xX3!YY3(7/t2!wa3/a4!~e3/\
p5!pk3/ry1&_j7#X1#W1#V#U#T#S#9#4.cg5.Wg5#2.ag5._f5#3(E/m3$tA$0$W7(2/_B$xM.fY2$0.wj2$g1$e1.st5.bW3\
.dW3(8/l1$um1.fY2$0.wj2$g1$e1.st5.bW3!sY3(8/5$um1.fY2$0.wj2$g1$e1.st5.dW3!wY3(8/c3&~j7.hu5.vt5._t\
5!ny5.pt5(5/
OAI.NumberTheory.Beal.ScaledModel.Val.nonneg 1 rd1&vA.uX1!ka1.tZ1!pd1(4/
OAI.NumberTheory.Beal.ScaledModel.Val.pow 3 cD&pA.r8$_P$0.rB(2#2(3/5&oA.r8#2!cD(3/j8&uV.ZH#4.gI!w\
K(4/
OAI.NumberTheory.Beal.ScaledModel.Zooming.assign 3 cC!bC/X2$sZ1#G#F#E#D#C#B#9#0(8/j1!rF/
OAI.NumberTheory.Beal.ScaledModel.Zooming.has_view_bilin_mixed 6 YG$sZ1#X1#W1#V#U#T#S#I#0(8/pQ$sZ\
1#X1#W1#V#U#T#S#P#0(8/W3$Y1.mh1.Yj1!oj1#1(4/7$sZ1#X1#W1#V#U#T#S#J#0(8/o2$Y1.ok1.zl1!jm1#0(4/3$x1.\
eQ.jP!gR!rm1(4/
OAI.NumberTheory.Beal.ScaledModel.Zooming.map 1 rK!qK/
OAI.NumberTheory.Beal.ScaledModel.Zooming.pack_bend_le 18 ~9$gR.i7.q7!y7.Y8.Z9#D.e9(7/t2$gR.aB.hB\
!oB.tB.~B#E#0(7/gD$ft2$0$0$WA.eO$pv1.e4.rN.dM!XQ!yP(A/w7&l~1.dU$Y6$0.dT.iT.eW1(4!jX1!vX1.nU.qU.uU\
(7/5&k~1.dU.nU.qU.uU!zX1(5/w8$gR.hf1.of1!vf1._f1.cg1#L#0(7/qK$bH$0$0$0.gr1$g1$g1$x2.mr1.eq1.qr1.e\
l1(B/e2$bH$0$0.gr1.ai1$g1$g1.mr1.zl1.qr1.nm1.el1(B/9!~X2/yd1$gR.rs2.ys2!Zt2.et2.rf3#Q#0(7/eG!hw3/\
rG$k6$F$0$f8$0.ba4.w_3.d2(4.w_3(3$F$0$f8$0.ba4.w_3.d2(4.d2(3.h~3$fi1$0$4.w_3.d2(4$F$0$f8$0.ba4.w_\
3.d2(4.w_3(3$k6$F$0.ea4#T(3$F$0.ea4,o_3H(3,h~3H$fi1$0$4#T,o_3H(4$F$0.ea4#T(3&m~1$f8$0,ba4I#U$d1$0\
$0$0,WRI,j_3I$E$0$0$0,oQI,l_3I,f~3I(6(6(4#U#0$f8$0$yD$d1$0$0$0,WRI$f8$0$yD#U$d1$0$0$0,WRI,j_3I$E$\
0$0$0,oQI,l_3I,f~3I(6(6(4$f8$0$yD#U$d1$0$0$0,WRI,j_3I$E$0$0$0,oQI,r_3I,f~3I(6(6(4(6,d2I(4$f8$0$yD\
#U$d1$0$0$0,WRI,j_3I$E$0$0$0,oQI,r_3I,f~3I(6(6(4#1$mN$0$4#U$d1$0$0$0,WRI,j_3I$E$0$0$0,oQI,r_3I,f~\
3I(6(6(4,f~3I$Y1$V$0$l2$0$W4$0$e1(2(2$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0,kY4I(2(2(2(2(2(3$G$0$t4$0$l\
5$0$m5$0$d6$0,kY4I(2(2(2(2#4(3(4$V$0$l2$0$W4$0$e1(2(2$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0,kY4I(2(2(2(\
2(2(3#4(4$p5$0,kY4I$e1,dZ4I#4(5#3(4,r_3I,l_3I,W~3I$YU$0$t8$W5,~_3I(4$zV$0$W5$4,uX1I,~_3I(5(E^$F$0\
.ea4,o_3H(3&n~1$f8$0,ba4I#U$d1$0$0$0,WRI,j_3I$E$0$0$0,oQI,l_3I,f~3I(6(6(4,j_3I,l_3I,f~3I#0$f8$0$y\
D$d1$0$0$0,WRI$f8$0$yD#U$d1$0$0$0,WRI,j_3I$E$0$0$0,oQI,l_3I,f~3I(6(6(4$f8$0$yD#U$d1$0$0$0,WRI,j_3\
I$E$0$0$0,oQI,r_3I,f~3I(6(6(4(6,d2I(4$f8$0$yD#U$d1$0$0$0,WRI,j_3I$E$0$0$0,oQI,r_3I,f~3I(6(6(4#1,r\
_3I$eM$0$4#U$d1$0$0$0,WRI,j_3I$E$0$0$0,oQI,r_3I,f~3I(6(6(4$Y1$V$0$l2$0$W4$0$e1(2(2$m1$0%0$i2$0$u2\
$0$p6$0$y5$0$o6$0,kY4I(2(2(2(2(2(3$G$0$t4$0$l5$0$m5$0$d6$0,kY4I(2(2(2(2#4(3(4$V$0$l2$0$W4$0$e1(2(\
2$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0,kY4I(2(2(2(2(2(3#4(4$p5$0,kY4I$e1,dZ4I#4(5#3(4,W~3I$YU$0$t8$W5,\
~_3I(4(D^(6^$F$0$f8$0.ba4.w_3.d2(4.d2(3&o~1$f8$0$yD$d1$0$0$0,WRH$f8$0$yD#T$d1$0$0$0,WRH,j_3H$E$0$\
0$0,oQH,l_3H,f~3H(6(6(4$f8$0$yD#T$d1$0$0$0,WRH,j_3H$E$0$0$0,oQH,r_3H,f~3H(6(6(4(6,d2H(4#0,f~3H$Y1\
$V$0$l2$0$W4$0$e1(2(2$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0,kY4H(2(2(2(2(2(3$G$0$t4$0$l5$0$m5$0$d6$0,kY\
4H(2(2(2(2#3(3(4$V$0$l2$0$W4$0$e1(2(2$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0,kY4H(2(2(2(2(2(3#3(4$p5$0,k\
Y4H$e1,dZ4H#3(5#2(4,W~3H,qZ4H(6^(6/0&mp1$f8$0$yD$d1$0$0$0.WR$f8$0$yD#S$d1$0$0$0.WR.j_3$E$0$0$0.oQ\
.l_3.f~3(6(6(4$f8$0$yD#S$d1$0$0$0.WR.j_3$E$0$0$0.oQ.r_3.f~3(6(6(4(6.d2(4.W~3$G$0$iL$0.zk4(2#2(3!Y\
h4.b~3!pW4(6/Z5&a6.l_3#7.f~3$Y1$V$0$l2$0$W4$0$e1(2(2$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.kY4(2(2(2(2(\
2(3$G$0$t4$0$l5$0$m5$0$d6$0.kY4(2(2(2(2#2(3(4$V$0$l2$0$W4$0$e1(2(2$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$\
0.kY4(2(2(2(2(2(3#2(4$p5$0.kY4$e1.dZ4#2(5#1(4(4/Y1&rt1#S$f8$0$yD#S$d1$0$0$0.WR#S$E$0$0$0.oQ.r_3.f\
~3(6(6(4$mN$0$4#S$d1$0$0$0.WR#S$E$0$0$0.oQ.r_3.f~3(6(6(4(3/6&p~1$f8$0$yD$d1$0$0$0.WR$f8$0$yD#S$d1\
$0$0$0.WR.j_3$E$0$0$0.oQ.l_3.f~3(6(6(4$f8$0$yD#S$d1$0$0$0.WR.j_3$E$0$0$0.oQ.r_3.f~3(6(6(4(6.d2(4!\
ln4.b~3!sh4.W~3(5/9$Y1.vh3.uk3!cl3!wn4(4/F$x1.vj1.~h1!sk1!go4(4/
OAI.NumberTheory.Beal.ScaledModel.Zooming.pull 4 r7$sZ1#C#B#A#9#8#7#2#0(8/L$sZ1#C#B#A#9#8#7#5#0(8\
/x3$nnB#D#C#B#A#9#8#3.uB.zB(9/YC$sZ1#C#B#A#9#8#7#2.nN(8/
OAI.NumberTheory.Beal.ScaledModel.Zooming.read_sat 11 WF$iH/R$nd3$1$Xu2$g5$yp1(4/H$k2$V$0$l2$0.kr\
3(2.uD$X1$0.mD.qB(3(4.eC$ql1$0.lD$e1!kE$oH!WF.qB(7!jG(4/s7!aO/xF&pa4.fc1.lc1(2/uI$bH$0$0$0.xl1$g1\
$g1$x2.Xm1.yj1.bm1.sg1(B/e2$bH$0$0.xl1.fg1$g1$g1.Xm1.rh1.bm1.fi1.sg1(B/9!cz1/tR!av2/sN$xC$0$~9(2/\
4&A#A#8$G$0$P.ck3(3$Y1$V$0$l2$0.kr3(2$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.dm3(2(2(2(2(2(3$G$0$t4$0$l5\
$0$m5$0$d6$0.dm3(2(2(2(2.ck3(3(4$V$0$l2$0.kr3(2$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.dm3(2(2(2(2(2(3.c\
k3(4$p5$0.dm3$e1.ym3.ck3(5!zl3(4(4/
OAI.NumberTheory.Beal.ScaledModel.Zooming.read_view 1 r7$sZ1#G#F#E#D#C#B#A#0(8/
OAI.NumberTheory.Beal.ScaledModel.Zooming.tendsto_ν 2 rU$tA$0$W7(2/f7$k2$V$0$l2$0$W4$0$e1(2(2.XZ1\
$X1$0$cL$0$yM$0$_U$0$W6$0.zY1(2(2(2(2.yU(3(4.wX1$sU$0.zY1$e1$v5$fB.yU(6!_b1(4/
OAI.NumberTheory.Beal.ScaledModel.Zooming.view 4 k4$sZ1#A#9#8#7#6#5#4#0(8/p3$gR.d6.k6!r6.w6.Y7#5#\
0(7/ZC$gR.o2.w2!Y3.e3._3#4.Z4(7/n1!nL/
OAI.NumberTheory.Beal.ScaledModel.Zooming.win_const 4 i4$sZ1#A#9#8#7#6#5#3#0(8/a3$gR.m2.u2!W3.c3.\
y3#3.X4(7/w2$gR.v8.W9!d9.i9.q9#4#0(7/e4!iE/
OAI.NumberTheory.Beal.ScaledModel.Zooming.win_mono_ae 2 q5$sZ1#H#G#F#E#D#C#A#0(8/f4$gR.Z8.g8!n8.s\
8._8#B#0(7/
OAI.NumberTheory.Beal.ScaledModel.Zooming.win_pull_bilin_le 2 f5$sZ1#G#F#E#D#C#B#5#0(8/b1$sZ1#G#F\
#E#D#C#B#4#0(8/
OAI.NumberTheory.Beal.ScaledModel.Zooming.win_pull_scale 2 jD$sZ1#H#G#F#E#D#C#A#0(8/jr4$WU.WZ4.cd\
4.e~3;vY5F(4/
OAI.NumberTheory.Beal.ScaledModel.cp_mem_O 2 WB&aB.m6.e8!b9!~A(4/L$cm9#9#8#7#6#5#4#3#2#1(9/
OAI.NumberTheory.Beal.ScaledModel.cp_one 3 uA$iK#7.a2.m3.v3.o4(5/s3!vA/d1$iK#7.e1.m3.z5.p6(5/
OAI.NumberTheory.Beal.ScaledModel.cp_zero 2 k9$gH#7.a2.m3.v3.o4(5/T$gH#7.e1.m3.s5.i6(5/
OAI.NumberTheory.Beal.ScaledModel.dvd_red 3 tE$sA.y8.d9(2/q1&e9.~B.~C$G$0$P.XD(3!yE!hG(5/gU&bn8#G\
#F#E#D#C#B#A#2.ph1.wg1.zf1!xi1.Wg1!sk1(E/
OAI.NumberTheory.Beal.ScaledModel.eventually_fst 2 Z7$dm9#7#6#5#4#3#2#0(7/n1$i3.i2.X3!j8(3/
OAI.NumberTheory.Beal.ScaledModel.has_view_ghost 5 oH&yM/O$sW1#6#4#0(3/Z3$sl2.mJ#8.cJ!kL(4/P!kL/b\
E&ZW5.fV$G$0$P.bG(3!sZ1#0(4/
OAI.NumberTheory.Beal.ScaledModel.has_view_scalar_kernel 1 yI!xI/
OAI.NumberTheory.Beal.ScaledModel.has_view_witt_kernel 1 ~N$sl2.XK.ZF#8!_N(4/
OAI.NumberTheory.Beal.ScaledModel.make_mem 4 mC,Wd1E/pB$kF.WA#9.gA.f9(4/mI$ns3.lH#B.Wb1.Yd1.rc1#1\
#0(7/X3$de3#B#A#9.jQ.yQ.yW1$yh2.vG#B.jR.eH.oW1.yV.rR.pZ1#2!rj1(A(7/
OAI.NumberTheory.Beal.ScaledModel.ofPrices._proof_1 1 yA&qM.b7.r9!aA!xA(4/
OAI.NumberTheory.Beal.ScaledModel.rate 1 wn1&vl1.ud1.fj1.ZN#4#0.hj1!al1(7/
OAI.NumberTheory.Beal.ScaledModel.realizes_hinge 2 sD!rD/s6!iK/
OAI.NumberTheory.Beal.ScaledModel.scale._proof_3 1 k3&A.Y3!i3$G$0$P#2(3$Y1$V$0$l2$0$W4$0$e1(2(2$m\
1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.v1(2(2(2(2(2(3$G$0$t4$0$l5$0$m5$0$d6$0.v1(2(2(2(2#2(3(4$V$0$l2$0$W\
4$0$e1(2(2$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.v1(2(2(2(2(2(3#2(4$p5$0.v1$e1.u2#2(5#1(4(4/
OAI.NumberTheory.Beal.ScaledModel.scale._proof_8 1 bL&tW7#2$G$0$P#2(3$_5$0$z9$0$pA$0.v3(2(2#2!fK(\
4.Y2.h2(5/
OAI.NumberTheory.Beal.ScaledModel.scale._proof_9 1 vL&Wk7#2$G$0$P#2(3$_5$0$z9$0$pA$0.v3(2(2#2!xE(\
4.Z2.v2(5/
OAI.NumberTheory.Beal.ScaledModel.sec_add 1 a~3$aZ4.eo1.so1.~_3.ho2.x~1#2#1(7/
OAI.NumberTheory.Beal.ScaledModel.sec_mul 4 sO$wq1.xG.YN#6#5(4/h2&aW3.oN#3.eQ.WR(4/2&km6.qN#2.cN.\
oN!sO!YR(6/gw2$ug2.rm1.Zn1.hr3.hj2.pz1#2#1(7/
OAI.NumberTheory.Beal.ScaledModel.tap_le_view 1 w4$sZ1#C#B#A#9#8#7#4#0(8/
OAI.NumberTheory.Beal.ScaledModel.testPrice_le 1 z8!y8/
OAI.NumberTheory.Beal.ScaledModel.testPrice_le_of_ub 1 q9!p9/
OAI.NumberTheory.Beal.ScaledModel.val_glob 3 j5$me2.r2.W3#7$c3#7#6(2.W4$ql2#7#6#5(3$tu2#7#6(2#1$a\
_2.r2$eo1.r2.Y3(2#1$kf1.r2.Y3!p4(3#0(5(9/yU$sA.zB.aC(2/z8&vV.wc1.Xc1.YI!wf1.WQ(5/
OAI.NumberTheory.Beal.ScaledModel.val_one 4 jB$iK.g1.p1.W2.X4.y4(5/~4$iK.f7#5.nE.qE.iG(5/H$sA#5#4\
(2/n1$kg5#5#4#3(3/
OAI.NumberTheory.Beal.ScaledModel.val_p 1 qE&wA.eB.u8!nD.Y8!kD#1(6/
OAI.NumberTheory.Beal.ScaledModel.val_sec 1 jY1&vV.xO.XO.sE!iU.zJ(5/
OAI.NumberTheory.Beal.ScaledModel.view.eq_1 1 j4$sZ1#A#9#8#7#6#5#3#0(8/
OAI.NumberTheory.Beal.ScaledModel.view_cap_up 2 w4!v4/dD!xH/
OAI.NumberTheory.Beal.ScaledModel.view_cap_zero 2 c5$sZ1#B#A#9#8#7#6#3#0(8/aH!aM/
OAI.NumberTheory.Beal.ScaledModel.view_const 2 q4$sZ1#A#9#8#7#6#5#2#0(8/t9!bE/
OAI.NumberTheory.Beal.ScaledModel.view_defect 3 z7&wl1.~4.m3.p2!e6.i3!y7(6/y3$sZ1#G#F#E#D#C#B#8#0\
(8/vG!kS/
OAI.NumberTheory.Beal.ScaledModel.view_le_tap 1 o5$sZ1#E#D#C#B#A#9#6#0(8/
OAI.NumberTheory.Beal.ScaledModel.view_pull_final 5 W7$sl2.i5#5.p6!Y5(4/y2!Y5/q6&Zs3.uB$G$0$P.wB(\
3.qD!fG#0(5/r1$sW1#4#2#0(3/F&yM/
OAI.NumberTheory.Beal.ScaledModel.view_pull_trunc_le 2 yF&X~4.uB$G$0$P.uB(3$_5$0$z9$0$pA$0.oF(2(2\
.uB$mA$0$v4.uB$m1$0%0$i2$0$WI(2(3&vb1.uB.WF(2(5(4#0(4/z1&yM/
OAI.NumberTheory.Beal.ScaledModel.view_push_trunc_succ 13 k7$sl2.u4#5.j4!j7(4/cB$pE$0$g1$e1$v5$fB\
#5(6/3$tN$0$iI$e1.hE!uF$oH!tI#3(8/0&5$G$0$t4$0$l5$0$m5$0$d6$0.xE(2(2(2(2.jE(3$Y1$V$0.oG$m1$0%0$i2\
$0$u2$0$p6$0$y5$0$o6$0.xE(2(2(2(2(2(3$G$0$t4$0$l5$0$m5$0$d6$0.xE(2(2(2(2.jE(3(4$V$0.oG$m1$0%0$i2$\
0$u2$0$p6$0$y5$0$o6$0.xE(2(2(2(2(2(3.jE(4$p5$0.xE$e1.wF.jE(5&5.jE!vI(2(4(2/tJ.zN/c3!ZM/_8$gh1.sM(\
1/t1&Yk7$X1$0.iH.sM(3.uk1.wn1!~o1.dZ1!vo1!ep1.iZ1.ea1(9/4&Xk7.dZ1.iZ1.ea1.uk1!mq1(5/t1$gh1#4(1/6&\
r_5._b1.al1!ks1.iZ1.ea1(5/c1$yf5/A&Zk7.Yf1.wn1!yt1.ep1.iZ1.ea1(6/
OAI.NumberTheory.Beal.ScaledModel.view_sup 1 z4$sZ1#E#D#C#B#A#9#6#0(8/
OAI.NumberTheory.Beal.ScaledModel.win_def 1 bG!_F/
OAI.NumberTheory.Beal.ScaledModel.win_seed 6 sO&jj2.vL#4.zL!eC$G$0$P#4(3$_5$0.bS#4!jO(4(6/aM&kj2.\
vR$G$0$P#6(3.uT!n2$G$0$P.vR(3$_5$0.bS.vR$mA$0$v4.vR.m1!qV(5(4#9(7/n3$bH$0$0.bD.n7$g1$g1.hD._8.lD.\
o9._7(B/q7!Xw1/g8!iY2/XP!jr1/
OAI.NumberTheory.Beal.Seed.instNeZeroNatQ 2 ~1&nQ.D!_1(2/0$nQ.D!~1(2/
OAI.NumberTheory.Beal.Seed.root._proof_1 1 x2$nQ.v1!w2(2/
OAI.NumberTheory.Beal.Seed.root_isPrimitiveRoot 1 j3$bN.h2!i3(2/
OAI.NumberTheory.Beal.Seed.slot_ne_zero 1 t1$sA#4#3(2/
OAI.NumberTheory.Beal.Seed.teich_injective 5 r5$~s1.Y4!q5(2/g1$~s1.w5!~6(2/c2$Wd3.k7.i7._3#1!c9(5\
/D$Wd3.o7.i7._3#0!q9(5/o9&qa4#8#7#6.iG.hG!rI!cJ(7/
OAI.NumberTheory.Beal.Seed.teich_pow 2 iE&bW5#5#4#3.sA!YD.Z5(6/0&aW5#5#4#3.sA.Z5!iE.X8.gB(8/
OAI.NumberTheory.Beal.Seed.tends_div_q 2 e8$fe3#1(1/Z5$xC$0$~9(2/
OAI.NumberTheory.Beal.Seed.tends_log_card 6 c8$xC$0$~9(2/v3$_o2.e8(1/t4$sU$0$g1$e1$v5$fB.~E(6/v2!\
nJ/a4&vW7.pM#1.mM!pN(4/l3&uW7.pM#4#0.mM!tN(5/
OAI.NumberTheory.Beal.Seed.tends_q 1 X4$aj7.N(1/
OAI.NumberTheory.Beal.Seed.value_eq 1 s8$es3.l1.t5.x1$dZ3.l1#0.t5(3$dZ3.l1.s5.x1(3(5/
OAI.NumberTheory.Beal.Segre.Mesh.Fits.energy 10 fE&tb1/u1&aX1#6#3.bA!XG(4/y9&ye9#A.dI#9.iI#2#8.XI\
#1.YH#0(A/m7&f8#F#C#T.vW1!iX1(5/Z1&ze9.hW1#F#T#0.pW1!iY1.rW1!lY1.vW1!mX1(A/h1&_e9.dS.jS.lS#0#B.pS\
#4(7/qK&Wf9.dS#D.ra1#C.va1.Wb1.gi1#B.pS!ou1#7(B/oq1&~e9.Yb1.gi1.dS!_i1#B$G$0$P#B(3!ai1#D.ra1#C.va\
1.Wb1.pS!ru1(E/B$k2$~1$0$YK$0$W4$0$kX4$0.x6(2(2(2.k9.j6(4$Q$~1$0$YK$0$W4$0$kX4$0.x6(2(2(2.i9.j6(4\
$~1$0$YK$0$W4$0$kX4$0.x6(2(2(2.g7.j6(4(2$ivC$0.x6.i9.g7.j6(5!pj3(4/1&xe9#5._5.h7!W9#7.c6#6.g6!rj3\
(9/
OAI.NumberTheory.Beal.Segre.Mesh.exists_gain_gt 10 pB&ct3.W6#1(2/h5&mc1.sB#1$G$0$P._B(3$Y1$V$0$l2\
$0.j6(2.~S$G$0$t4$0$l5$0$m5$0$d6$0.m7(2(2(2(2._B(3(4$V$0$l2$0.j6(2.~S._B(4$p5$0.m7$e1.k8._B(5&W8.\
yB#2(2(4(4/~4$tA$0$W7(2/Z1$yW3$0$0$hw2.l5!aL._4.l5.F!yM.cD(A/v3&et3$G$0$P.YP(3.sN$zK$0.m7.YP(3$G$\
0$P.aP(3$zK$0.m7.aP(3$ZO$0.m7.aP(3$ZO$0.m7.YP(3.v5(8/f1&ft3$G$0$P.sN(3.sN$zK$0.m7.sN(3$G$0$P$t2$0\
$0$0.aO.sN.w2(6(3$zK$0.m7$t2$0$0$0.aO.sN.w2(6(3$ZO$0.m7$t2$0$0$0.aO.sN.w2(6(3$ZO$0.m7.sN(3.v5(8/a\
2&dt3$l4$E$0$0$0.V.~O$G$0$P.aP(3(6(1$l4$E$0$0$0.V.v5$G$0$P.sN(3(6(1!fS#5$G$0$P.sN(3(5/8!iU/W2$vF/\
Y2&gt3.qX1.jY1#6#0#5#3(6/
OAI.NumberTheory.Beal.Segre.Mesh.gain_ge 9 v8$jM/_D&aC.hL.mF#4!nM(4/f5$ft2$0$0$WA.fH$pv1.WO.ZP.iH\
!XS!aJ(A/P$tA$0$W7(2/vG&kb6#B.~b1.me1!pj1.gc1$u5$0$F$0._d1$d1$0$0$0.a1.We1$E$0$0$0.f2.Ye1.me1(6(6\
(3$nq1._d1$d1$0$0$0.a1.We1$E$0$0$0.f2.Ye1.me1(6(6(2.me1.cC(5!df1!xf1(8/0&lp1.cb1#B!od1.~b1.gc1!sj\
1(6/i3&o8.kl1!em1.ol1!Zn1(4/e5&P.xn1.ep1!as1(3/1&jb6.jH.oK!bL.mI!bJ.mF#4!vM.co1.bG!ks1!in1(C/
OAI.NumberTheory.Beal.Segre.Mesh.gap_nonneg 5 YA&ak7.j3;x9F#2#0.d3.g3(6/n4$xC$0$~9(2/7!xE/x3&ck7.\
g3.j3$G$0$P#2(3.d3!sI#2!hI(7/1&bk7#2.g3.j3.d3!vI(5/
OAI.NumberTheory.Beal.Segre.Mesh.radial_G2 1 ~4&tb1/
OAI.NumberTheory.Beal.Segre.Mesh.radial_residual 1 z4&tb1/
OAI.NumberTheory.Beal.Segre.Mesh.residual_mid 2 vE!uE/H&x~9.C.y2.Z3!dF(4/
OAI.NumberTheory.Beal.Segre.Mesh.sopos 1 _8&wc3._1.v1!v8!j7.N!p2(6/
OAI.NumberTheory.Beal.Segre.base_map 1 XA$vf5#D#C#B#4#9#A#5.w5#7,i7E#3.h4#2#1#0(F/
OAI.NumberTheory.Beal.Segre.compare 7 _8$Xi1#E#D#C#B#A#9#7#0(8/u2$Zt1#E#D#C#B#A#9#7#0(8/mK$vF/d3&\
st1#3#2.hX1(3/_U&y~9#7.fX2#0.pX2!jY2(5/rK$bH$0$0$0.yY2$g1$g1$x2.oZ2.e3.sZ2.s2(B/a2$c6.fi2.sh2$lq2\
.yY2.hZ2.gb2.Zi2$Xi4.yY2.Xi2.hZ2!uj2(4.~a2.qh2.oh2(8!fv2(4/
OAI.NumberTheory.Beal.Segre.exposure 14 k4&mc1._3#1$G$0$P.Z4(3$Y1$V$0.ot1.~a2$G$0.ca2.Z4(3(4$V$0.\
ot1.~a2.Z4(4$p5$0.z2$e1.y3.Z4(5#2(4(4/b5$jM/rD&~w2._I#2(2/l7&zt1#C.eR!iU#8(4/F&rj2.hR.jR!XV(3/u1$\
yU$0.v4.l9$ca1(4/dS&Wx2.~m1#C#8$G$0$P#8(3$_5$0.z2#8$mA$0$v4#8.X1#7(5(4.fn1#1#0$Y1$V$0.ot1.~a2$G$0\
.ca2#8(3(4$V$0.ot1.~a2#8(4$p5$0.z2$e1.y3#8(5#7(4!cu1(A/Q&_2.hm1$f8$0$yD.rm1$d1$0$0$0.oA.~m1$E$0$0\
$0.gg1.hn1$G$0$P#8(3(6(6(4!ko1.rm1!W_1(5/b4&Xx2.mW2!eX2.l~1.o~1!hY2.f~1!ZX2(7/~2&5.ea2.ib2(2/c4&Y\
x2._j1.xh1.ea2!kf2.oY2!jb2(6/4&lp1.Xg1,qb2F!gi1.og1.tg1!tf2(6/e2$ft2$0$0$WA.nI$pv1.v4.gg2.uI!Wi2!\
xh2(A/a1$jM/
OAI.NumberTheory.Beal.Segre.has_coeff 1 ln1$lf5#F#E#D#9.jd1#7.md1#5#C.Zg1!kn1(B/
OAI.NumberTheory.Beal.Segre.has_coeff_diff 1 pr1$~k9#J#I#H#D.zj1#B.Wk1#8#G.pn1(A/
OAI.NumberTheory.Beal.Segre.inputs.eq_1 2 f2$yc1#9#5#4#2#0(5/S$ob1#9#5#4#3#0(5/
OAI.NumberTheory.Beal.Segre.inputs_tap_zero 4 ~1$yc1#8#1#5#3#0(5/S$ob1#8#1#5#4#0(5/rC$Zv2#A#9#8#2\
.n8.s8.a9.x9#1(9/Y4$xe1.sG.cC$x1.cC.sG!zI#0(4(3/
OAI.NumberTheory.Beal.Segre.labels 16 hi2$~~2.pe2#R.Wi2.ue2$ui3.pe2#R$id3#R.oe2(2.ue2!Yg2(5(5/dU&\
xA#R#6#5.Yb3!ig3(5/y9&yA#U#9#8$q2.xo3.Y4._o3.bp3$yv9$2.xu2$lH.cn3.wo3$q2$iJ.wl3.xu2,ak3F.wp3(4.wl\
3.hn3$pJ.wl3.xu2,ak3F.wp3(4#3#6(6(6.ko3(6.cq3!hA.mo3!kq3(8/ki1$zl2#S.Xc2(2/p6$kF.w~4.lX5.uX5.oY5(\
4/l4$gW1.w~4.lX5.uX5.oY5(4/~3$cM#N.lX5.od2.nY5#4#1.cX5(7/Y4$st1.lX5.cp5.jm5.ui5$lw2#N.lX5.pd2.oY5\
#4.im5#1!po5(8(5/1&_A#S#R#Q#P#O.Yk5.wi5!Zm5.ui5!dq5(A/2&zA#S#R#Q#P#O.Yf5.ge5!di5.cZ5.ua5!td5!fq5(\
C/aC$kF#O.xY5.mk5.Zg5(4/Z2$gB#O.xY5.mk5.Zg5#5.Ws5.Xs5(7/s4$iK#O.xY5.mk5.Zg5#5(5/5&WB#T#S#R#Q#P.nZ\
6!hd6(7/6&~A#T#S#R#Q#P.cX6.i~5.r_5!qY6!od6.os5.zg5.Yt5!vx5.zk5!yE.lz5!_E!qW6.qs5!d~5(L/wQ&XB#R#Q#\
P#O#N#4.aX7.y_6!hA(9/
OAI.NumberTheory.Beal.Segre.load_nonneg 1 q5&3.d4$Y1$V$0$l2$0._2(2.u3.d4(4$V$0$l2$0._2(2.u3#1(4$p\
5$0.o3$e1.f5#1(5#0(4(2/
OAI.NumberTheory.Beal.Segre.mainTerm_nonneg 8 n5&J$X1$0.yA.T(3$_P$0.h4(2(2/6&Yf9.Y3$_P$0.h4(2(2/J\
&Xf9$ad1.F(1$wm5.Y3!n5.c3!Y6(6/s8&cC.~7$cA$0$g1$e1$v5._7(5(2/y4&cf9.~7$X1$0.yA#0(3.YJ$ds1$0.h4#0.\
z7(4.iJ$cA$0$g1$e1$v5#0(5(6/1&bf9.~7!WK(2/0&af9.~7!YK(2/1&Zf9.Y8.~7!aK(3/
OAI.NumberTheory.Beal.Segre.map_coeff 2 sI$~k3#E#C.hF.qF.tF.iG.sG(7/i5$tp2#C.qF.qF.tF.tF.bN.vH!ZJ\
(8/
OAI.NumberTheory.Beal.Segre.measurable_load 2 k4$fb6$0.Z3$WA$mW3$0.Z3$WA$Yo1(4$tU$j~1$0.Z3!e4(3(6\
/i4$aj1$0$WA.Z2!r8.b5(5/
OAI.NumberTheory.Beal.Segre.measurable_roof 1 oA$aj1$0$WA.p2!iA.s2(5/
OAI.NumberTheory.Beal.Segre.outputs.eq_1 2 q2$yc1#9#5#4#2#0(5/R$ob1#9#5#4#3#0(5/
OAI.NumberTheory.Beal.Segre.outputs_le 4 b4$yc1#B#7#6#4#0(5/R$ob1#B#7#6#5#0(5/o7$so1.y7.f8#2#1#0(\
5/8$x1.k6.X6!f7!yC(4/
OAI.NumberTheory.Beal.Segre.outputs_le_inputs 3 d7$yc1#B#7#6#4#0(5/M$ob1#B#7#6#5#0(5/w5$x8$r1.f9.\
f9(2$WH.f9(1(2/
OAI.NumberTheory.Beal.Segre.outputs_sup 2 Y3$yc1#A#6#5#3#0(5/R$ob1#A#6#5#4#0(5/
OAI.NumberTheory.Beal.Segre.periods 36 u4&wW7#5#2(2/H&c9#6#0(2/fC&xW7/l2&yW7.sI!eJ(2/V&zW7#2#0(2/\
J$xC$0$~9(2/k1&_W7.xL!bN(2/f1&~W7.wN!kO(2/g2&WX7/e1&YX7#5#3#2#D#A(5/0&XX7#4#0#5#D!bS(5/j1&A#E#B$G\
$0$P.qS(3$Y1$V$0.yW1.cT$G$0.YB.qS(3(4$V$0.yW1.cT.qS(4$p5$0.s7$e1.uL.qS(5&vB#D#A(2(4(4/p1&A#F#C$G$\
0$P.iU(3$Y1$V$0.yW1.cT$G$0.YB.iU(3(4$V$0.yW1.cT.iU(4$p5$0.s7$e1.uL.iU(5&vB#E#B(2(4(4/I&9$G$0$P#G(\
3$Y1$V$0.yW1.cT$G$0.YB#G(3(4$V$0.yW1.cT#G(4$p5$0.s7$e1.uL#G(5&yp4#G#D(2(4#7#1!fV(5/R&A.jW1!rW1$G$\
0$P#9(3$Y1$V$0.yW1.cT$G$0.YB#9(3(4$V$0.yW1.cT#9(4$p5$0.s7$e1.uL#9(5#6(4(4/k4&ZX7#8#2#9#H!ab1(5/jG\
&bX7#I$G$0$P$E$0$0$0.hN#9$G$0$P#A(3(6(3#A$G$0.YB#9(3!ir1#3$G$0$P.Xo1(3!sp1(8/3&aX7#3$G$0$P$E$0$0$\
0.hN$E$0$0$0.hN.bZ1$G$0$P#I(3(6$G$0$P#A(3(6(3#A$G$0.YB$E$0$0$0.hN.bZ1$G$0$P#I(3(6(3!am1#I$G$0.YB.\
bZ1(3!xm1$G$0$P$E$0$0$0.hN#9$G$0$P#A(3(6(3!rr1(A/a2&A#A#7$G$0$P#B(3$Y1$V$0.yW1.cT$G$0.YB#B(3(4$V$\
0.yW1.cT#B(4$p5$0.s7$e1.uL#B(5#8(4(4/e2&eX7$G$0$P.ku1(3.se1$zK$0.s7.ku1(3$G$0$P.av1(3$zK$0.s7.av1\
(3$ZO$0.s7.av1(3$ZO$0.s7.ku1(3(7/x3&fX7$l4$E$0$0$0.hN.au1$G$0$P.ku1(3(6(1.se1.pe1!_z1(4/3&dX7$l4$\
E$0$0$0.hN#J$G$0$P$E$0$0$0.hN#A$G$0$P#B(3(6(3(6(1.pe1$l4$E$0$0$0.hN#A$G$0$P#B(3(6(1!~t1.se1!Z_1(6\
/1&cX7.xc1$l4$E$0$0$0.hN.wi1$G$0$P.yi1(3(6(1!gs1.se1.pe1!d_1(6/W6&vB#J#G(2/K&hX7#2#1#J#K!wa2.kW2.\
uW2!jX2!dY2(9/f1$Yz3#3.j1#J#2#0(5/E&yZ6#K#H#2.kW2!fc2(5/2&gX7#1.lg1#J!vc2(4/mB&kX7#R#7#9!go2.sm2!\
Wo2(6/d5&eb6#Y1#V(2/l4&mX7#8#5#S#Q(4/H&lX7#Y1#V#S#8#A!hy2!Zy2#5.hp2.tp2!pq2!bs2.op2.uq2!kr2!qt2(G\
/o3&nX7#9#0.hz2(3/O&aX1#9#0.hz2!WX3(4/3&eo6#8.bf2!ZX3._e2!qz2#6(6/3&iX7#5.Ze2#7.ge2!dX3#6(6/
OAI.NumberTheory.Beal.Segre.roof_nonneg 1 ~2&wH$f8$0$yD.U$d1$0$0$0.k1.q1$E$0$0$0$r4$0$rA(2.Y2$G$0\
$P#0(3(6(6(4.l2!_2$mN$0$4.U$d1$0$0$0.k1.q1$E$0$0$0$r4$0$rA(2.Y2$G$0$P#0(3(6(6(4(4/
OAI.NumberTheory.Beal.Segre.saturated 4 q3$sA#4#3(2/mo1&8/l4!qw1/s4$Y1.zk1.fo1!xo1!h~1(4/
OAI.NumberTheory.Beal.Segre.sees_inputs 3 t2$yc1#B#6#5#3#0(5/S$ob1#B#6#5#4#0(5/sO.lR/
OAI.NumberTheory.Beal.Segre.sees_outputs 3 Z3$yc1#B#6#5#3#0(5/R$ob1#B#6#5#4#0(5/nR.pU/
OAI.NumberTheory.Beal.Segre.thermal 20 w5$iH/R$sA#7#6(2/2$aM._3.r3!u6(3/r3$k2$V$0$l2$0.d4(2.o9$X1\
$0.n4.j7(3(4.g8$ql1$0.m4$e1!e5$oH!w5.j7(7!kA(4/sZ1$yXB.Yh1$Xg2.Xh1.hh1.Xh1$u2#K$zD#K$_1#K$v2#K$b2\
#K#J(2(2(2(2(2^(3(2/o3$Xi1#T#S#R#Q#P#O#L#0(8/h2$Zt1#T#S#R#Q#P#O#L#0(8/vA$mo3.hf1.Yz1.py1!z_1(4/s6\
$_o2#J(1/c1&a6#M#E.Xc2!xc2(4/g4!Xh2/1&xc3.Wd2#N.Yd2.fd2#1!eh2(6/b4!hl2/2&yc3#O.hh2.je2.ge2#2!ml2(\
6/zJ&_c3.jZ3.mZ3.vl2(3/Z5&~c3.fi2!oe3(2/L&Wd3.fi2!oe3(2/f1&cC.vl2$cA$0$g1$e1$v5#Q(5(2/I&zc3#3#2.v\
l2.Wm2.fi2.jm2!tg3.bi2.Zk2#P#0#1(C/U$Y1.hW2._Z2!ma2!ci3(4/
OAI.NumberTheory.Beal.Sensor.Curve.Valid.line_nonneg 1 u4&a6.Z2!m4$G$0$P#2(3$Y1$V$0$l2$0$W4$0$e1(\
2(2$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.f3(2(2(2(2(2(3$G$0$t4$0$l5$0$m5$0$d6$0.f3(2(2(2(2#2(3(4$V$0$l\
2$0$W4$0$e1(2(2$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.f3(2(2(2(2(2(3#2(4$p5$0.f3$e1.e4#2(5#1(4(4/
OAI.NumberTheory.Beal.Sensor.Curve.Valid.radial_resid 2 p3&X6.u2.p2!o3(3/P&~r5.u2!i4.p2(3/
OAI.NumberTheory.Beal.Sensor.Curve.max_pay_comp 2 w5&b7$f8$0$fY2$0$4(2.m2.i3(4.i3!v5.o3!f5(5/e1&b\
7$f8$0$fY2$0$4(2.i3.m2(4.i3!Y7.o3!t6(5/
OAI.NumberTheory.Beal.Sensor.Curve.measurable_lid 1 Y4.q1/
OAI.NumberTheory.Beal.Sensor.Curve.measurable_line 1 e3$tA$0$W7(2/
OAI.NumberTheory.Beal.Sensor.Curve.measurable_pivot 1 q5$fb6$0.f4$WA$mW3$0.f4$WA$Yo1(4$tU$j~1$0.f\
4!k5(3(6/
OAI.NumberTheory.Beal.Sensor.Curve.pay_le_comp 4 ~5$rB$0.Y4.m4.c4.p4.h4.Z3!m5(8/f1$uQ.h6#3;z6C#2#\
1#0(6/g1$p4.r7#0(2/5$rB$0.r7$Y5.t7$kd1.Z3.h4!q8(8/
OAI.NumberTheory.Beal.Sensor.Curve.pay_le_full 2 h4&W7.m2!g4.w2!X4(4/R&mS.w2.m2!y4(3/
OAI.NumberTheory.Beal.Sensor.Port.Valid.line_nonneg 1 d4&a6.q1!~3$G$0$P#2(3$Y1$V$0$l2$0$W4$0$e1(2\
(2$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.u2(2(2(2(2(2(3$G$0$t4$0$l5$0$m5$0$d6$0.u2(2(2(2(2#2(3(4$V$0$l2\
$0$W4$0$e1(2(2$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.u2(2(2(2(2(2(3#2(4$p5$0.u2$e1.t3#2(5#0(4(4/
OAI.NumberTheory.Beal.Sensor.Port.channel_le 1 l8&mS$u5$0.f3$xw1.u2.j3.n3.u2$gz1#9,g5H,z1H$xw1$i7\
,z1I#0#6(3$i7,z1I#0#6(3$~1$0$hE,y4J$Yg5#B#A#1#6(4(4^$fF$F,z1I#0#6(3$qL#A#0#6(3(2$i7,z1I#0#6(3$Ww1\
,y4J$Yg5#B#A#1#6(4(2^(4^(3^(4.y4.S(5.y4!a8(3/
OAI.NumberTheory.Beal.Sensor.Port.channel_upper 1 f6$qI.d2.d2,v5H^$fl4(3/
OAI.NumberTheory.Beal.Sensor.Port.radial_channel 1 hC$tA$0$W7(2/
OAI.NumberTheory.Beal.Sensor.Trajectory.cap_zero 3 dD&iY7.x4!bC#3(3/0&_~9.x4#3!dD.q4$G$0$P#4(3!lB\
(6/2&z~9.u2$f8$0$yD.n1$E$0$0$0.q3$d1$0$0$0.z3.a4$E$0$0$0.q3.q4$G$0$P#4(3(6(6.p5(6(4!k6.j2!_2!fD(6/
OAI.NumberTheory.Beal.Sensor.Trajectory.curve_line 1 oH&q~1.Y2.W4.q2#2.y2.f4.g3$G$0$P#0(3(8/
OAI.NumberTheory.Beal.Sensor.Trajectory.eventually_cap 3 eC&lj2.mA.rA!cC.eA(4/~B&nj2#3$G$0$P#3(3$\
_5$0.pL#3$mA$0$v4#3.ZF&yh2.xH!zN#3!aO(4(5(4.xH!aO$Y1$V$0.cL$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.pL(2(\
2(2(2(2(3$G$0$t4$0$l5$0$m5$0$d6$0.pL(2(2(2(2#3(3(4$V$0.cL$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.pL(2(2(\
2(2(2(3#3(4$p5$0.pL$e1.oN#3(5&yh2.xH!zN#3!aO(4(4(6/0&mj2.xH$G$0$P#3(3!eO(3/
OAI.NumberTheory.Beal.Sensor.Trajectory.eventually_curve 6 t9&Zx2.W9!i9.t7.z7.Y8#1(6/z2&kI#1#0.Y8\
!oC(4/0&ax2.z7.t7!aC.Y8#1!rC(6/w5$bO/C&bx2,z7F.aE!yI.qE!vI(5/kE$vu2.~M.hW1!fX1(3/
OAI.NumberTheory.Beal.Sensor.Trajectory.eventually_exterior 2 l9&kD.Z6#1#0(3/zJ&Xd3.lH.rH$G$0$P.v\
H(3#8.~H.ZI#6#3.fP.eO.nH.pH$G$0$t4$0$l5$0$m5$0$d6$0$z9$0$pA$0$b2$0$7(2(2(2(2(2(2(2#2(3!WS._N!mP!c\
T(H/
OAI.NumberTheory.Beal.Sensor.Trajectory.eventually_other 1 dF&lj2.oD.tD!bF.gD(4/
OAI.NumberTheory.Beal.Sensor.Trajectory.eventually_port 3 XG$aM.d6#8!WG(3/T&kI#3#2.h6!yG(4/0&ra4.\
dG#6#5.h6#3!~G.aG!iG.xB!XG(A/
OAI.NumberTheory.Beal.Sensor.Trajectory.line_gap 2 WN&ZB.t3.W7.y3#2.r2.Z3$G$0$P#0(3#3.b3(9/2&YB.e\
2#3.W7.y3#2.b3$G$0$P#0(3!m8.w1.t3.l4.r2.Z3!t6!XN(F/
OAI.NumberTheory.Beal.Sensor.Trajectory.line_shift 2 sE&yV.i6!~8.r3.W4.b4#2.j4._2$G$0$P#1(3(9/1&x\
V.t1.r3.W4.b4#2.j4._2$G$0$P#1(3!d6.l2.i6!x7!sE(D/
OAI.NumberTheory.Beal.Sensor.Trajectory.port_line 1 ZG&cn8#3.b3.~1#2.i3.m2$G$0$P#0(3(7/
OAI.NumberTheory.Beal.Sensor.Trajectory.tends_reduction 6 wS&t~1.eO.oK$G$0$P.cG(3!tP.sC(5/1&s~1.p\
O.sC.iP!_O.mK!iM.oK$G$0$P.cG(3!wS(9/4&r~1.e9$G$0$P.g9(3$w1.Y4$0.~H.~8.Y4$E$0$0$0,~2H$E$0$0$0,~2H$\
zc1#4,b3H#0(3#2#0(1(6$G$0$P,g9H(3(6^(5!sJ.mA.eB!kH!~S(8/tP&u~1.hp1.vg1$G$0$iL$0.dI(2#2(3!ss1.up1!\
nq1(6/h8$Y1$~1$0$hE$s8$0$sf9$0$wy3$0$W7(2(2.yx1(3.wm1(4$F$0.yx1$m1$0%0$i2$0$eG$0$Z8$0$a8$0$kP$0$r\
f9$0$wy3$0$W7(2(2(2(2(2(2(2(3(3$xoC$0$wy3$0$W7(2.yx1(3!uz1(4/3&v~1.bt1!~t1.bq1!e~1(4/
OAI.NumberTheory.Beal.Sensor.Trajectory.tends_sent 7 xV$~z5$0$YS$4$vV._L.rR.xR(7/0!xV/u1&oj2.gE.x\
R!pX1.rR!yW1._L!jX1(7/M&pj2._L!aY1.rR.xR.hY1(5/3&_6.uR.tR!pT.xR!kY1(5/XA&rj2.Zh1.xf1#0(3/E&qj2$Y6\
$0$t8$W5.vg1(4!vi1.ch1!pi1(4/
OAI.NumberTheory.Beal.Sensor.bandAt_hi 1 Z4&I.f1.i1(2/
OAI.NumberTheory.Beal.Sensor.bandAt_lo 1 Z4&I.f1.i1(2/
OAI.NumberTheory.Beal.Sensor.bandAt_zero 1 b5&8/
OAI.NumberTheory.Beal.Sensor.has_auto_apart 1 a9!Z9/
OAI.NumberTheory.Beal.Sensor.has_full_iff 1 c7!b7/
OAI.NumberTheory.Beal.Sensor.integral_region_inv 4 oO&ny8.yF.o6.m6.aK$G$0$P.x6(3(5/1&my8$G$0.vC$E\
$0$0$0.Y3.x6$G$0$P.o6(3(6(3.o6$G$0$P.x6(3!cI$G$0.vC$E$0$0$0.Y3.x6$G$0$P.yF(3(6(3.yF!WJ.m6!oO(9/3&\
ly8.eS$G$0$P.rB(3.o6.m6$G$0$P.x6(3!sO(6/f6&oy8$G$0$P$E$0$0$0.Y3.x6$G$0$P.o6(3(6(3.o6$G$0$P.x6(3!c\
I(4/
OAI.NumberTheory.Beal.Sensor.lead_succ 3 Y8&zV.Y4!X8(2/wB&~~9.v8.cB$G$0$P.g9(3!wB.d9.z8!XB.f9$_5$\
0.n1.g9!lJ(4#1(A/pA&WWA.uK.YM!qR.mK.z9.XA#0$G$0$P#3(3(8/
OAI.NumberTheory.Beal.Sensor.len_win 1 Z5!Y5/
OAI.NumberTheory.Beal.Sensor.listen_eq_zero 1 h5$o~5$0$W5.g2!s4.V.v1(6/
OAI.NumberTheory.Beal.Sensor.lo_mono 1 W2&ht3.f1.K!_1.D!r1(5/
OAI.NumberTheory.Beal.Sensor.lo_succ 1 iB&sa4.n1$G$0$P$E$0$0$0$r4$0$rA(2.n1$G$0$P.b3(3(6(3.b3$G$0\
$t4$0$l5$0$m5$0.~5(2(2(2.n1(3!b9!aB(6/
OAI.NumberTheory.Beal.Sensor.mem_region 4 f7$p4.x5#0(2/t3$qI.n3.n3,p2H^$qF.x5#0(2(3/z1!tC/j1$Wi1.\
gD.gD,p2H^#0(3/
OAI.NumberTheory.Beal.Sensor.prob_pos 2 s9&ug5.v4!q9.x4!u5(4/o1&vb1.x4!bA(2/
OAI.NumberTheory.Beal.Sensor.radial_listen 3 Y6$tA$0$W7(2/w6&a6#6#3$G$0$P#1(3$Y1$V$0$l2$0$W4$0$e1\
(2(2$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.Y8(2(2(2(2(2(3$G$0$t4$0$l5$0$m5$0$d6$0.Y8(2(2(2(2#1(3(4$V$0$\
l2$0$W4$0$e1(2(2$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.Y8(2(2(2(2(2(3#1(4$p5$0.Y8$e1.oC#1(5#0(4(4/1&oX7\
#7#4#6$G$0$P#1(3!zC.t9(6/
OAI.NumberTheory.Beal.Sensor.rate_pos 1 t6&A.r1!l2$G$0$P.i2(3$Y1$V$0.v2$m1$0%0$i2$0$u2$0$p6$0$y5$\
0$o6$0.E(2(2(2(2(2(3$G$0$t4$0$l5$0$m5$0$d6$0.E(2(2(2(2.i2(3(4$V$0.v2$m1$0%0$i2$0$u2$0$p6$0$y5$0$o\
6$0.E(2(2(2(2(2(3.i2(4$p5$0.E$e1.j1.i2(5&zV.h2!r6(2(4(4/
OAI.NumberTheory.Beal.Sensor.ratio_scale 1 m3$we6$0.W2#1.h1.k1;d3C(6/
OAI.NumberTheory.Beal.Sensor.region_unique 2 Y6$uj7#8.j4#7!X6(4/n3&xl1#6.t4#0._8!m9(5/
OAI.NumberTheory.Beal.Sensor.slot_defect 4 Z6&w~1.t2.v2(2/x6!_C/jH$Yd1.XH(1/I$Y1.nO.XQ!pQ!~U(4/
OAI.NumberTheory.Beal.Sensor.sum_prob 2 yB&sj2.s7.Z8.x5!oA(4/W8&tj2$zc1._C#3$m1$v6$M$1$1$1.F#1$m1\
$1%2$q8%2(1(3(6(1%0$ks4$M$1$1$1.F#1$m1$1%2$q8%2(1(3(6$kb6#1$m1$1%2$q8%2(1(3$zp1.P(1(3%0(3(3(3.jA!\
ZG.mD.hF!pF$w1._E$0.~G.aF._E$E$0$0$0,wGH,jAH$zc1#2#4#0(3(6^(5$w1._E$0$x2.aF.bH(5!zI!eJ!rI(B/
OAI.NumberTheory.Beal.Sensor.toll_savings 3 qC$lm9#E#D#C#B#A#9.s8.y8#8#5.xd1#2#1(1(C/YU&wV.tZ1$w1\
.gA$0$x2.tA.la1(5!We1.yL!sg1(5/4$yx1.mJ.zI.X5.zJ.WK._M.zL!vg1(8/
OAI.NumberTheory.Beal.Spectral.Flag.Fits.abv_cross 1 sB$sA#6#5(2/
OAI.NumberTheory.Beal.Spectral.Flag.Fits.abv_slope 2 y8$x6$0.h5.n2$Zo9#6#5#4#2.m2(5(4/e4&_6.n2.h5\
!y8.x2!aD(5/
OAI.NumberTheory.Beal.Spectral.Flag.Fits.delta_eq 1 nC&a7.v8!mC(2/
OAI.NumberTheory.Beal.Spectral.Flag.Fits.smul 1 f8!e8/
OAI.NumberTheory.Beal.Spectral.Flag.Null.psi_eq_zero 2 mA&YWA.b5!cA$G$0$P#0(3(3/E&XWA.v3!p7.b5$G$\
0$P#0(3!mA(5/
OAI.NumberTheory.Beal.Spectral.Flag.abv_cross_le 1 vJ&yl1.h3.Y9!nB.f8.pC!yC!tJ(7/
OAI.NumberTheory.Beal.Spectral.Flag.coords 3 ~G&Zd3#4#3.kE.oE.e8.x9.k8!kG.h8(9/f1&ad3#4#3.iH.s9.e\
8.vE.k8!xH.b8(9/8&Yd3#3#2.M.~3,rEF.f4,yEF.j2,oEF,vEF.v2!mI.~1!w6.q2!z8(G/
OAI.NumberTheory.Beal.Spectral.Flag.det_cast 1 WA&vo6#2#1.c4!r8$Ya3#2.w5$E$2$2$2$r4$2$ts2(2.~3.X4\
(6(3.X6.Z6!k8$Ya3#2.w5$E$2$2$2$r4$2$ts2(2.s3.y3(6(3.y5._5!g8.i7!u7!~9(F/
OAI.NumberTheory.Beal.Spectral.Flag.fits_iff 3 wG$zy3#5#4.c4.q4.r8(5/2$paB#5.c4.mE.tD.g5.rE!cG.r8\
!wG.v8(A/i4$i3.Z1.oH!aL(3/
OAI.NumberTheory.Beal.Spectral.Flag.map_cross 2 tA$xj1#5#4.o1.t1#1.y7.c4(7/Z1$xj1#5#4.o1.t1#1.W8.\
j4(7/
OAI.NumberTheory.Beal.Spectral.Flag.map_pivot 2 sA$xj1#5#4.o1.t1#1.t3.z7(7/S$xj1#5#4.o1.t1#1.g4.X\
8(7/
OAI.NumberTheory.Beal.Spectral.Flag.α_ne_zero 3 mA&dW5#5#4.c7!jA.g7(5/K&dW5#5#4.k7!YB.n7(5/9&cW5#\
5#4.c7.g7!mA.k7.n7!bB(8/
OAI.NumberTheory.Beal.Spectral.Flag.α_sq_pos 3 u9&Zd1.k7(1/k1$cS$0$WV(2/4&Zd1.q7(1/
OAI.NumberTheory.Beal.Spectral.band._proof_1 1 X5&xb2/
OAI.NumberTheory.Beal.Spectral.band._proof_2 1 d1&dn8/
OAI.NumberTheory.Beal.Spectral.band_simple 4 p3$sG/C$k2.l2.t1!s3!~3(4/w3&qg8/f1&py8.u4#0.p4!Z9(4/
OAI.NumberTheory.Beal.Spectral.delta_smul 4 p8$zS#7#6.X5#1.X6(5/2$zS#7#6.X5#1.f6(5/x5$um1#7$0.l3$\
g1$e1.X5#1#0(8/P&ZWA.u9.a5.o6!XF(4/
OAI.NumberTheory.Beal.Spectral.inequality 1 f4$jn9#4#0#2#1#3,r38#9#8#7(9/
OAI.NumberTheory.Beal.SpectralBound.Afford.one 1 oK&vt5.xI.uJ!ZK.cG.fG!sG#5!lK.oF#9!hI(B/
OAI.NumberTheory.Beal.SpectralBound.Afford.read 1 dD$x8$r1.lB.lB(2$WH.lB(1(2/
OAI.NumberTheory.Beal.SpectralBound.Afford.sum 2 m6!l6/i5$bH$0$0$0.g4$g1$g1$x2.o4.s4.w4.b4(B/
OAI.NumberTheory.Beal.SpectralBound.Cell.Plan.bound 2 rW3&vj2.~~1.fz2.lg1.mn1.eX2.Wp1#7.fW2!mW3.n\
s2!uw2.ru2.xx2!fv2.cr2!lt2.zz2!xy2!s_2(J/2&uj2.lr2.~~1.cr2!Ws2.pl2!sq2.fW2#7.eX2!rW3(A/
OAI.NumberTheory.Beal.SpectralBound.Cell.shallow_le 9 i5$tZ1#7#6(2/c2$ge1#C#B#A#9#8#7#6#5(8/H$tl1\
#C#B#A#9#8#7#5(7/XN$tZ1#6#5(2/yW1$ge1#F#E#D#C#B#A#9#8(8/lB$eO.xH.xH.nI.nI.WK.sa1.kf1(7/tH$jp2$0.s\
y2.wv2#7;dz2E(5/tb1$Wi1.uX4.uX4,oy1H^$x8.uX4$km1.it1._t1#0(3(2(3/s8$Wi1.og4.og4,hZ2H^$x8.og4$km1.\
Wk1.oY2#0(3(2(3/
OAI.NumberTheory.Beal.SpectralBound.Cell.win._proof_1 1 j1$tZ1#1#0(2/
OAI.NumberTheory.Beal.SpectralBound.Cell.win._proof_2 1 i4$ge1#7#6#5#4#3#2#1#0(8/
OAI.NumberTheory.Beal.SpectralBound.Cell.win._proof_3 1 u2$tl1#6#5#4#3#2#1#0(7/
OAI.NumberTheory.Beal.SpectralBound.Cell.win.eq_1 3 a5$tZ1#A#9(2/b2$ge1#F#E#D#C#B#A#9#8(8/H$tl1#F\
#E#D#C#B#A#8(7/
OAI.NumberTheory.Beal.SpectralBound.Cell.win_save 1 aa1&lc8.vU#C.bW1!uZ1.xV!Ya1.sV(7/
OAI.NumberTheory.Beal.SpectralBound.Eval.archive_of_mix 3 bF$uY1#9#8(2/i1$uf1#E#D#C#B#A#9#8#7(8/E\
$mv1#E#D#C#B#A#9#7(7/
OAI.NumberTheory.Beal.SpectralBound.Eval.archive_unswap 8 gM$uY1#B#A(2/i1$uf1#G#F#E#D#C#B#A#9(8/E\
$mv1#G#F#E#D#C#B#9(7/v4!~S/q8$uY1#B#A(2/q9$uf1#G#F#E#D#C#B#A#9(8/lg1$x1.Zv2.ar2!sv2#5(4/j3$x1.yy2\
.ly2!az2#4(4/
OAI.NumberTheory.Beal.SpectralBound.Eval.feeds_scaled 5 eV$uY1#F#E(2/c8$uY1#F#E(2/WN$uf1#K#J#I#H#\
G#F#E#D(8/E$mv1#K#J#I#H#G#F#D(7/xc1$uf1#M#L#K#J#I#H#G#F(8/
OAI.NumberTheory.Beal.SpectralBound.Eval.flag_unswap 3 rQ$uY1#H#G(2/_1$uf1#M#L#K#J#I#H#G#F(8/E$mv\
1#M#L#K#J#I#H#F(7/
OAI.NumberTheory.Beal.SpectralBound.Eval.new_unswap 5 tH$uY1#A#9(2/i1$uf1#F#E#D#C#B#A#9#8(8/E$mv1\
#F#E#D#C#B#A#8(7/bV$uY1#A#9(2/gH$uf1#H#G#F#E#D#C#B#A(8/
OAI.NumberTheory.Beal.SpectralBound.Eval.peek._proof_1 1 k1$uY1#1#0(2/
OAI.NumberTheory.Beal.SpectralBound.Eval.reserveReading._proof_1 1 i4$uf1#7#6#5#4#3#2#1#0(8/
OAI.NumberTheory.Beal.SpectralBound.Eval.reserveReading._proof_2 1 u2$mv1#6#5#4#3#2#1#0(7/
OAI.NumberTheory.Beal.SpectralBound.Eval.reserveReading_unswap 4 cO.dS/i1$ge1#M#L#K#J#I#H#G#F(8/E\
$tl1#M#L#K#J#I#H#F(7/mW2&Xx7.qe2.sl2.ju2!ow2(4/
OAI.NumberTheory.Beal.SpectralBound.Eval.upgrade 1 ue3&zl1.kX3.wa3!qe3.XX3!nd3.iq2.pq2(7/
OAI.NumberTheory.Beal.SpectralBound.Flagged.basal 1 vB&v6.WA!uB#3(3/
OAI.NumberTheory.Beal.SpectralBound.Flagged.flagOverlap 9 tc2&cx2#O#N#M#K#J#I#1$cT.Zg1.Zg1.Zg1$_e\
1.Zg1$Xg1.bS.bS,qd1H,mOI|^.bS$Yg1,qd1H,qd1H,mOI^,qd1H,cPI^(3^(3(2#B#A#1#0.~~1(9$w1.tD.dR$sD.dR.~Y\
3(2.fm1.tD$c7,dRH,dRH,dRH$Y9,dRH,dRH$dh3,dRH,dRH$xm1,dRH$lW1,dRH$pO,dRH$XR,dRH$eD,dRH$cE,dRH,~Y3H\
(2(2(2(2(2(2$mX3,dRH,dRH$pO,dRH$XR,dRH$eD,dRH$cE,dRH,~Y3H(2(2(2(2$lX3,dRH,dRH.nX2$XR,dRH$eD,dRH$c\
E,dRH,~Y3H(2(2(2$ow3,dRH,dRH,yj1H$sD,dRH,~Y3H(2,zj1H(5(5(4(4(3$nj1#P#O#N#M#3#0(6$cT,Zg1H,Zg1H,Zg1\
H$_e1,Zg1H$Xg1,bSH,bSH,qd1I,mOJ|^,bSH$Yg1,qd1I,qd1I,mOJ^,qd1I,cPJ^(3^(3(2#C#B#2#1$YZ1$pa1,tDH#0(3\
(9(6^(5(9/w3&ex2#O#N#M#K#J#I#H#1$uu1.tD.bS,ds1H|$Xw2.bS.bS,ds1H^.bS$rs1,qd1H,zg2H,qd1H,zj2I^(3^(3\
.fm1.tD$el1,dRH,Ws1H,Ws1H,qs1H$nj1#P#O#N#M#3#0(6,bSH,qd1I$cT,Zg1J,Zg1J,Zg1J$_e1,Zg1J$Xg1,bSJ,bSJ,\
qd1K,mOL|^,bSJ$Yg1,qd1K,qd1K,mOL^,qd1K,cPL^(3^(3(2#E#D#1#0$YZ1,il1J,tDJ#2(3(9^^(6^#1(6$uu1.tD.ds1\
$rs1.qd1.zg2.qd1,zj2H^(3.fm1.tD$el1,dRH,ds1H,ds1H.ud2$nj1#P#O#N#M#3#0(6,qd1H$cT,Zg1I,Zg1I,Zg1I$_e\
1,Zg1I$Xg1,bSI,bSI,qd1J,mOK|^,bSI$Yg1,qd1J,qd1J,mOK^,qd1J,cPK^(3^(3(2#D#C#3#0$YZ1,il1I,tDI#1(3(9^\
(6^(5!hf2(B/p1&dx2#O#N$uu1.tD.ds1$rs1.qd1.zg2.qd1,zj2H^(3.fm1.tD$el1,dRH,ds1H,ds1H.ud2$nj1#P#O#N#\
M#3#0(6,qd1H$cT,Zg1I,Zg1I,Zg1I$_e1,Zg1I$Xg1,bSI,bSI,qd1J,mOK|^,bSI$Yg1,qd1J,qd1J,mOK^,qd1J,cPK^(3\
^(3(2#D#C#3#0$YZ1,il1I,tDI#1(3(9^(6^#0(6$w1.tD.dR.zj2.fm1.tD$c7,dRH,dRH,dRH.pY2$nj1#P#O#N#M#3#0(6\
$cT,Zg1H,Zg1H,Zg1H$_e1,Zg1H$Xg1,bSH,bSH,qd1I,mOJ|^,bSH$Yg1,qd1I,qd1I,mOJ^,qd1I,cPJ^(3^(3(2#C#B#2#\
1$YZ1,il1H,tDH#0(3(9(6^(5!nh2$cT.Zg1.Zg1.Zg1$_e1.Zg1$Xg1.bS.bS,qd1H,mOI|^.bS$Yg1,qd1H,qd1H,mOI^,q\
d1H,cPI^(3^(3(2#B#A#1#0.ll1(9$uu1.tD.Ws1$Xw2.bS.bS,ds1H^.bS$rs1,qd1H,zg2H,qd1H,zj2I^(3^(3.fm1.tD$\
el1,dRH,Ws1H,Ws1H,qs1H$nj1#P#O#N#M#3#0(6,bSH,qd1I$cT,Zg1J,Zg1J,Zg1J$_e1,Zg1J$Xg1,bSJ,bSJ,qd1K,mOL\
|^,bSJ$Yg1,qd1K,qd1K,mOL^,qd1K,cPL^(3^(3(2#E#D#1#0$YZ1,il1J,tDJ#2(3(9^^(6^#1#0(7!rg2(8/_9&fx2#N#M\
#L#J#I#H#1$w1.tD.dN$sD.dN,~Y3F(2.fm1.tD$c7$2,dNH,dNH$Y9$2,dNH$ia4,dNH$qY4,dNH$eD,dNH$cE,dNH.~Y3(2\
(2(2(2(3$lZ2,mm2H,ej2H#0(3$cT,~c1H,~c1H,~c1H$_e1,~c1H$Xg1,hOH,hOH,~RI,eRJ|^,hOH$Yg1,~RI,~RI,eRJ^,\
~RI,zj3J^(3^(3(2#B#A#2#1$YZ1$pa1,tDH#0(3(9(6^(5(8/o3!tv2/N&gx2#N#M#L#J#I#H#1$uu1.tD.hO,sm1H|$Xw2.\
hO.hO,sm1H^.hO$rs1,~RH,ov2H,~RH,zj2H^(3^(3.fm1.tD$el1$2,jm1H,jm1H$mz2$2,jm1H$rj3,jm1H$ci3,jm1H$_f\
3,hOH,hOH,sm1I^,hOH,st2H^(3(2(2(3$cv2,mm2H#0(2,hOH,~RI$cT,~c1J,~c1J,~c1J$_e1,~c1J$Xg1,hOJ,hOJ,~RK\
,eRL|^,hOJ$Yg1,~RK,~RK,eRL^,~RK,zj3L^(3^(3(2#D#C#1#0$YZ1,il1I,tDJ#2(3(9^^(6^#1#0(7$uu1.tD.sm1$rs1\
.~R.ov2.~R.zj2^(3.fm1.tD$el1$2,jm1H,jm1H$mz2$2,jm1H$rj3,jm1H$ci3,jm1H$_f3,hOH,hOH,sm1I^,hOH,st2H^\
(3(2(2(3$cv2,mm2H#0(2,hOH,~RI$cT,~c1J,~c1J,~c1J$_e1,~c1J$Xg1,hOJ,hOJ,~RK,eRL|^,hOJ$Yg1,~RK,~RK,eR\
L^,~RK,zj3L^(3^(3(2#D#C#1#0$YZ1,il1I,tDJ#2(3(9^^#2(7^#0(6!it2$w1.tD.dN,zj2F.fm1.tD$c7$2,dNH,dNH._\
p2$cv2,mm2H#0(2$cT,~c1H,~c1H,~c1H$_e1,~c1H$Xg1,hOH,hOH,~RI,eRJ|^,hOH$Yg1,~RI,~RI,eRJ^,~RI,zj3J^(3\
^(3(2#B#A#2#1$YZ1.il1,tDH#0(3(9(6^(5!uv2(C/_2&fx2#N#M#L#J#I#H#1$w1.tD.dN$sD.dN,~Y3F(2.fm1.tD$c7$2\
,dNH,dNH$Y9$2,dNH$ia4,dNH$qY4,dNH$eD,dNH$cE,dNH.~Y3(2(2(2(2(3$lZ2,mm2H,~w2H#0(3$cT,~c1H,~c1H,~c1H\
$_e1,~c1H$Xg1,hOH,hOH,~RI,eRJ|^,hOH$Yg1,~RI,~RI,eRJ^,~RI,zj3J^(3^(3(2#B#A#2#1$YZ1$pa1,tDH#0(3(9(6\
^(5(8/m1!~_2/B&gx2#N#M#L#J#I#H#1$uu1.tD.hO,sm1H|$Xw2.hO.hO,sm1H^.hO$rs1,~RH,ov2H,~RH,zj2H^(3^(3.f\
m1.tD$el1$2,jm1H,jm1H$mz2$2,jm1H$rj3,jm1H$ci3,jm1H$_f3,hOH,hOH,sm1I^,hOH,st2H^(3(2(2(3$dv2,mm2H#0\
(2,hOH,~RI$cT,~c1J,~c1J,~c1J$_e1,~c1J$Xg1,hOJ,hOJ,~RK,eRL|^,hOJ$Yg1,~RK,~RK,eRL^,~RK,zj3L^(3^(3(2\
#D#C#1#0$YZ1,il1I,tDJ#2(3(9^^(6^#1#0(7$uu1.tD.sm1$rs1.~R.ov2.~R.zj2^(3.fm1.tD$el1$2,jm1H,jm1H$mz2\
$2,jm1H$rj3,jm1H$ci3,jm1H$_f3,hOH,hOH,sm1I^,hOH,st2H^(3(2(2(3$dv2,mm2H#0(2,hOH,~RI$cT,~c1J,~c1J,~\
c1J$_e1,~c1J$Xg1,hOJ,hOJ,~RK,eRL|^,hOJ$Yg1,~RK,~RK,eRL^,~RK,zj3L^(3^(3(2#D#C#1#0$YZ1,il1I,tDJ#2(3\
(9^^#2(7^#0(6!W_2$w1.tD.dN,zj2F.fm1.tD$c7$2,dNH,dNH._p2$dv2,mm2H#0(2$cT,~c1H,~c1H,~c1H$_e1,~c1H$X\
g1,hOH,hOH,~RI,eRJ|^,hOH$Yg1,~RI,~RI,eRJ^,~RI,zj3J^(3^(3(2#B#A#2#1$YZ1.il1,tDH#0(3(9(6^(5!W~2(C/
OAI.NumberTheory.Beal.SpectralBound.Scene.flagH_mem 1 g5&lb6.i3.b1!e5(3/
OAI.NumberTheory.Beal.SpectralBound.Scene.sum_charge 4 XB&pA.t6!_A._6(3/C&df9.p5!p8.t6._6!XB.g6.o\
6!n9(8/bB&ef9.zI.YJ.fJ.pJ(4/h8&ff9.~Q.bR!eT.iR.mS!vU(6/
OAI.NumberTheory.Beal.SpectralBound.Settled.bound 2 YU&hx2.aH#9.aK#1.uK!kN.WJ!WU(8/hO&ix2.vW1#A.X\
N#0$w1.gL$0$x2.dW1.gL$d1$0$0$0,j3H$E$0$0$0,q4H$WN#L#K#J$mQ#L#K#0(3(4$pm9#L#K#J#I#0(5(6$E$0$0$0,q4\
H$M$0$0$0,X6H$E$0$0$0,q4H,rDH$WN#L#K#J$mQ#L#K#0(3(4(6,_DH(6#B(6(6^(5.Wb1#1.ye1.cU!bg1.jh1.uI.ai1$\
q2.al1.ck1.dl1.jl1$dK#K#J#I.yi1.bk1$X8.oi1.km1.ak1.oi1$X8$y1$y1$w6#M#L#I$c4#M#L#I,oi1I,xi1I#1(6(4\
^$bD$y1$x9$w6#M#L#I$c4#M#L#I,oi1I,xi1I#1(6(4$ZB#M#L#I$c4#M#L#I,oi1I,xi1I#1(6(4(2^(4^(4(6.Wo1(6$G$\
0$P.io1(3.hU.ZZ1.dZ1!iq1!xp1.ca1.ub1!ne1!Wh1(O/
OAI.NumberTheory.Beal.SpectralBound.Settled.far_lower 1 zN&bd3.w3.v4.Y5$G$0$iL$0$pW1$0$z9$0$pA$0$\
b2$0$7(2(2(2(2(2.v5(3.X7.tA!yN(7/
OAI.NumberTheory.Beal.SpectralBound.Settled.near_lower 2 WW1&va4.t4#0.Y9.i9#7.n7.vJ!sV.sH.gJ!lU.X\
8.fD.gH.j8!YV.zG.cJ!_T(J/w3&ta4.tL$q2.nM.rF.qM.wM$dK#H#G#F.hE.qF$X8.XE.yN.pF.XE$X8$y1$y1$w6#J#I#F\
$c4#J#I#F,XEI,gEI#1(6(4^$bD$y1$x9$w6#J#I#F$c4#J#I#F,XEI,gEI#1(6(4$ZB#J#I#F$c4#J#I#F,XEI,gEI#1(6(4\
(2^(4^(4(6.jG(6$G$0$P.oP(3#7!pR.t4.dD.fD!rQ.j8.Y9.i9.cJ.gJ.vJ.sH.n7.X8.zG.gH!uZ1!WW1(M/
OAI.NumberTheory.Beal.SpectralBound.bound 4 uA&_V.Y5.x8(2/Z1$tA$0$W7(2/_1&~V/Yc2$Y1.o4.Z5!w5!zp2(\
4/
OAI.NumberTheory.Beal.SpectralBound.bound_iff 6 iB$hX1$0$x2$v4$wT(4/I!jB/2$~qB$0.n3.l6$uj1$hE!t9!\
~B.j4(8/z5$ai1$h1#3$c5#2.Y3(5/7$sA#3#2(2/2$bi3$0$0$4$v4.mD$m_2$0$iI$e1.lD!vE!gI(6.m3.k6(8/
OAI.NumberTheory.Beal.SpectralBound.exchange_lab 19 v4$bN#6!u4(2/qP$xC$0$~9(2/K!YV/h6!kb1/Z6$qv1#\
J#I#H#B.x5#A#5.jJ!tJ!WK.hK.aB(C/2$qv1#J#I#H#B.x5#A#5.jJ!tJ!WK.hK.nB(C/0$rE._X1.~b1.be1.Xd1.de1.ad\
1!ph1!sh1(8/g1$qv1#J#I#H#B.x5#A#5.jJ!tJ!WK.hK.wC(C/2$qv1#J#I#H#B.x5#A#5.jJ!tJ!WK.hK.bD(C/0$rE._X1\
.~b1.oi1.ed1.qi1.hd1!Yj1!bj1(8/3$rE._X1.~b1.yh1.id1.kd1.kd1!dj1$_6._X1.kd1(2(8/o1$tZ1#F#E(2/Z2$ge\
1#K#J#I#H#G#F#E#D(8/H$tl1#K#J#I#H#G#F#D(7/w4$yL._X1.tp1.nq1.~b1.oY1!ar1!js1.Xd1(8/x6$~T._X1.Zt1.i\
d1.~s1.oY1!fr1!dz1.mq1(8/5&sy8.tK.~K.ZL$G$0$P.tK(3!fX1.jK.wK.ZC.iC!kz1(A/2&ry8.jK.wK$G$0$P.tK(3.~\
K.ZL.ZC.iC!nz1(8/2&qy8.bB.oB.xC.cD.ZC.iC!qz1(7/
OAI.NumberTheory.Beal.SpectralBound.exists_covers 1 tA$Y1$i7#4.f3.j9(3.l4$ge2#4.Y3!dA.e3(4!sA(4/
OAI.NumberTheory.Beal.SpectralBound.exists_prepared 3 f7$sl1/z4&Wq9.y9#6!nB(3/mU&Xq9#M#O#8#3.Wg1!\
qg1(6/
OAI.NumberTheory.Beal.SpectralBound.far_lab 1 wI&aWA.z5.n6.qD!vI(4/
OAI.NumberTheory.Beal.SpectralBound.flagged_of_at 1 lI&x~1#A.qF#6#4.ZG!tG.zF!gI(8/
OAI.NumberTheory.Beal.SpectralBound.near_lab 6 lC$tZ1#J#I(2/c1$ge1#O#N#M#L#K#J#I#H(8/H$tl1#O#N#M#\
L#K#J#H(7/g4&cd3.fG.yG(2/mF$iH/~6&dd3.eb1!ld1.~S.gT.~T.tZ1!Xf1!ed1(8/
OAI.NumberTheory.Beal.SpectralBound.residue._proof_1 1 b6$gH.K.D.Y1.j1.X2(5/
OAI.NumberTheory.Beal.SpectralBound.residue._proof_2 1 f7$XO.T.N.h1.s1.f2.o4.s4(7/
OAI.NumberTheory.Beal.SpectralBound.shallow.eq_1 1 Y3$tZ1#3#2(2/
OAI.NumberTheory.Beal.SpectralBound.source 1 l8$znB#I#H#G#B#7#6#5#3#9#2#1#F#E#D#4#C#8#0#A(J/
OAI.NumberTheory.Beal.VBound.div 2 y8!x8/0$cg5.h2#6.e1.g3.~1#9!y8!g4(8/
OAI.NumberTheory.Beal.VBound.mul 5 w5$uc1#6#5#4#3(4/s5&L$X1$0$cL$0.~A(2#9(3$cA$0$g1$e1$v5#9(5(2/3\
&pT.b7.c8.e8!_8.r4.t4!qB(7/1&i9.w2.r4$W9#6$rq1#6.nA(2#3(3!w5.n3!sB(6/0$k2.n2.o3!d4!tB(4/
OAI.NumberTheory.Beal.VBound.neg 1 p5$k2.w1.x2!m3!o5(4/
OAI.NumberTheory.Beal.VBound.sub 1 d5$cg5#7#6.q1$d3#6#6#6$h3#6$kX3#6$XJ#6$e3#6$n6#6$h5#6.g2(2(2(2\
(2(2(2#4.p3(6.q2#8!c5!o4(8/
OAI.NumberTheory.Beal.VBound.zero 3 k6&L$X1$0$cL$0.w5(2#3(3$cA$0$g1$e1$v5#3(5(2/2&o8.r1!i5.i2!m6(\
4/0$k2.i1.j2!Y3!n6(4/
OAI.NumberTheory.Beal.VExact.cancel_left 1 b6$ukC#6,b5E.X3;p5E#3#4;W6E(7/
OAI.NumberTheory.Beal.VExact.div 1 w7!v7/
OAI.NumberTheory.Beal.VExact.log_eq 1 r9&y~1.j2#5.x1!n4$G$0$P.x1(3$_5$0$z9$0$pA$0$b2$0$7(2(2(2.x1\
!g9(4(6/
OAI.NumberTheory.Beal.VExact.mul 1 t5$uc1#6#5#4#3(4/
OAI.NumberTheory.Beal.VExact.natCast 6 v7$usB.m1.O.e4.t4.q5#1(6/w2$g~3#3#2.X6(3/Z4$Y1$i7.m1.tH.zD\
(3$i7$1#1.F(3$eT.m1.YD!mE#1(4#0(4/n4&1.kH(1/4&jx2.ZF.lB!oF.Z6.c8!qA!vE.X3!iJ(9/1$k2.d2.Y3!s3!mJ(4/
OAI.NumberTheory.Beal.VExact.ne 1 W6$x1.x2.u3!d4!~5(4/
OAI.NumberTheory.Beal.VExact.neg 1 m5$k2.w1.v2!j3!l5(4/
OAI.NumberTheory.Beal.VExact.of_pow 2 sF$tQ/7$Y1$i7$0$X1$0.ZE#4(3.qE(3$i7$1#4.Y2(3$eT$0.YE!sF#4(4\
#2(4/
OAI.NumberTheory.Beal.VExact.one 1 X5&fw2$a1$0$0$0.q1.x1.f2(6!v4.g1!r3.h2!s4(6/
OAI.NumberTheory.Beal.VExact.pow 1 iE&uV.ZA#8.dB!hD(4/
OAI.NumberTheory.Beal.VExact.two_le 2 b9$k6$Q.X3$F$0.k3.r2(3(2$Q.~5$F$0.k3.j3(3(2.m3$Zk1$0.X3.b3.\
r2.j3(5$Q.X3$F$0.k3.r2(3(2&bB,k3H#0<1Q(2^$Q.~5$F$0.k3.j3(3(2&cB,k3H#0<1Q(2^(6/0&aB#1.k3!e5!b9(4/
OAI.NumberTheory.Beal.Weighted.Total.add 2 w7$wb1.y5.n1.p1(3/S&wt5.j4#2!W5.y2#3!d4.u2!r8(8/
OAI.NumberTheory.Beal.Weighted.Total.eq_sum 1 a9&v8$hv2#A#9#8$ao9#A#9#2(3(4.f8!r8(3/
OAI.NumberTheory.Beal.Weighted.Total.neg 2 p4&eb1.r1(1/I&eb1#1(1/
OAI.NumberTheory.Beal.Weighted.Total.sub 1 Z5!Y5/
OAI.NumberTheory.Beal.Weighted.Total.sum 2 dB$ys3#A$0#4#5$x2.c8._7#3(8/X1$ys3#9$0#3#4$x2#6.~6#2(8/
OAI.NumberTheory.Beal.Weighted.mem_overPrimes._simp_1 1 W2$ynB#4#3#2#1#0(5/
OAI.NumberTheory.Beal.Weighted.sum_overPrimes 1 vC&mb6._A.t7#0.uA!~B.W8!tC.m7!pA(9/
OAI.NumberTheory.Beal.Weighted.total_log 2 kY1&eu1._P.oX1(2/o1&wo6$jd4$0.nJ$x2.nJ$E$0$0$0,Z9H$hv2\
#7#6#5#0(4$l4$dF,gCH#7,jCH,pCH$qf2#7#6#5#0(4#4(6(1(6^(4#0._P$jd4$0.yE$x2.yE$E$0$0$0,Z9H$hv2#7#6#5\
$tT#7#6#0(3(4$l4$dF,gCH#7,jCH,pCH$qf2#7#6#5$tT#7#6#0(3(4#4(6(1(6^(4!_Z1(5/
OAI.NumberTheory.Beal.Width.Low.clip_shift_zero 6 WI$oj1/l5$c~A.i1.fG.bI.XI.vI.j4#0(7/WA$nu3/Y6$Y\
1.pa1$r1.oa1.WZ1(2$pH.WZ1.oa1(2!jd1(4/0!qd1/9!_d1/
OAI.NumberTheory.Beal.Width.Low.dvd_delta_pow 1 e5$WD$1$t9$1$YD(2(2/
OAI.NumberTheory.Beal.Width.Low.dvd_iff 2 _L$rZ6.v2.rL.nC.bD$x8.nC$km1.y6.kC#0(3(2(5/O$i3.gD.oI!l\
M(3/
OAI.NumberTheory.Beal.Width.Low.exists_uniformizer 1 bJ&kx2/
OAI.NumberTheory.Beal.Width.Low.instFinitePrefix 1 u5$tW4.S.W1$Wz3#6#5#4(3.z3!t5(5/
OAI.NumberTheory.Beal.Width.Low.log_sum 4 kJ$pE$0$g1$e1$v5$fB.rA(6/N$sA.bA._J(2/4$tN$0$iI$e1.tD!t\
G$oH!fK._A(8/Y3&wa4.wK.~K#0$l4$a1$0$1$0$_C$0$1$mD$0$kD$0$d7(2(2(3.wC.e7(6(1.f7.i7!WE!eN.uC.ZD!yD.\
l6!mB.fL!WN!lK(G/
OAI.NumberTheory.Beal.Width.Low.prod_card 2 eX1&uE$q2.uK.~4.xK.WL.qL.dW1(6.XM#0.lU!bX1(5/7&pX7.XM\
.lI!wN._8.fC!mH!YK.bA!iX1(9/
OAI.NumberTheory.Beal.Width.Low.red_rep 1 W4$vm9#6#5#4#3#2#1#0(7/
OAI.NumberTheory.Beal.Width.Low.signal_lead 1 wD$wm9#8#7#6#5#4,oDE(6/
OAI.NumberTheory.Beal.Width.Low.val_delta_pow 3 l2$oj1/q8$h~A.b1.T.t2$sXB(4/p4&ZR.W5(1/
OAI.NumberTheory.Beal.Width.Res.instFintype._proof_1 1 X2$tW4.G.K$Wz3#3#2#1(3.x1!W2(5/
OAI.NumberTheory.Beal.Width.Run.step 6 eF$nb2#C#B#A#9#8#7#6#5#4(9/G$ob2#C#B#A#9#8#7#6#5#4(9/lD$tf\
5.W3.d3.m5.f6.r6!Y7!l7.cH.qB.yA.dJ!mM$py2(D/b4$hh2#E#D#C#B#A#9#8#7#6(9/E$ih2#E#D#C#B#A#9#8#7#6(9/\
mg1$bH$0$0$0.jT$g1$g1$x2.cU.db1.hb1._a1(B/
OAI.NumberTheory.Beal.Width.Setup.D_pos 1 ~3&yp4.o2!_3(2/
OAI.NumberTheory.Beal.Width.Setup.D_two 1 z2$iH/
OAI.NumberTheory.Beal.Width.Setup.carry 7 eo1&kgA#9#8#7#6#5#4$w1.sB.r8.Xd1.kW1.sB$w1,sBH,r8H,Xd1H\
,kW1H,sBH$u5,r8I$F$1$M$1$1$1,mFI$y6,XBI#1(2$y6,XBI#0(2(6#3(3$yI$M$1$1$1,mFI$y6,XBI#1(2$y6,XBI#0(2\
(6#3(2$E,r8I,r8I,r8I.uZ1#4$nB$y1,sBI$lB$y1,sBI$aD#1(4(3#6$a9$y1,sBI$lB$y1,sBI$aD#1(4(3(3#4$nB$y1,\
sBI$lB$y1,sBI$f7#0(4(3#6$a9$y1,sBI$lB$y1,sBI$f7#0(4(3(3(6.ga1(5^(5^(5(7/gX1&Wm1#F#E#D#C#B#A#7.Xi2\
!np2._i2!ok2(B/zA&Wm1#E#D#C#B#A#9#6.Wv2!l_2.tv2!dx2(B/xD&Xm1#E#D#C#B#A#9#6.wc3!gi3.ed3!~e3(B/d1&Y\
m1#E#D#C#B#A#9#6.ed3.wc3!_i3(A/~6&Zm1#D#C#B#A#9#8#5.zY3.rp3!iq3.vY3!jk3.ab3!Xo3(E/B&_l1#9#8#7#6#5\
#4#1.jC.cK.iJ!~q3(B/
OAI.NumberTheory.Beal.Width.Setup.gate_mix 2 yb1&aX3#A#9.YN.~E!vR.yI!mR(7/z8&aX3#A#9.oj1.yc1!Wk1.\
dj1!yj1(7/
OAI.NumberTheory.Beal.Width.Setup.instNeZeroNatQ 1 o1$bN.T!n1(2/
OAI.NumberTheory.Beal.Width.Setup.launch_red 6 _7&qX7.g4.n4#0(3/ao1&qgA#D#C#B#A#9.ql1!Yu1.gk1.bm1\
(9/N&rX7#B#A#9#8#7$w1.pC.WI.ya1.aX1.pC,vr1H^(5!nw1.Ze1!hw1(9/X6&tX7#C#B#A#9#8.xz1!sW2.ry1.gz1(9/A\
&sX7#C#B#A#9#8.ry1.gz1.xz1!zW2(9/v2,Wh2F$j8,x6H&uX7,bY2H,dY2H,gY2H,lBH#0,YCH#6#1(8(2^/
OAI.NumberTheory.Beal.Width.Setup.width 4 pA&jt3.w3.d8.u3.z3(4/0&it3.m4.u3!n6.w3.z3!pA(6/iB&lt3.W\
C.ZF.bG.XH.aI._B.ZC(7/1&kt3.gE._B.ZF.ZC#0.mC!_E.WC!XM(9/
OAI.NumberTheory.Beal.Width.Setup.width_expand 11 i9&ya4.c7.a2!a9.e7.~3!m8(6/l4$ai1$h1#7$c5#6.gB(\
5/7$sA#7#6(2/xF$iH/2$pE$0$g1$e1$v5$fB.rI(6/e1$tN$0$iI$e1.tP!WV$oH#1.bH(8/1$tN$0$iI$e1.vP!WV$oH!iV\
.lE(8/~8$bN.lE!je1(2/P&~a4.iG.cH.dF$G$0$P.dH(3!~e1.rV!vX1.wQ(8/1&_a4.tI.iG.iX1$G$0$P.dH(3.dF!ef1.\
zP.eW1!mV!tW1(A/5&za4.ZF.tI$G$0$P.dH(3!xK.uE.ZG!jI.dF!kf1(9/
OAI.NumberTheory.Beal.Width.Shape.leaf._proof_1 1 X2$sA.e1.v1(2/
OAI.NumberTheory.Beal.Width.Shape.width 7 t2&mc8#4#0.j1!r2(4/s3$ai1$h1#8$c5#7.y3(5/7$sA#8#7(2/eF$\
iH/iF$pE$0$g1$e1$v5$fB.j8(6/n9&oc8$G$0$P.mJ(3$G$0$t4$0.Wd1(2.kJ(3$G$0$t4$0.Wd1(2.iA(3$yS$0.Zc1.kJ\
.iA(4$G$0$P._H(3$yS$0.Zc1.yH.iA(4.kG$_5$0$z9$0$pA$0.aN(2(2.kJ$mA$0$v4.kJ.wZ1&x8.kG!kb1(2(5(4.mG(9\
/2&nc8.l7.oH$G$0$P._H(3!zI$X1$0.hF.j8(3$G$0$P.jA(3!~k1.mF!iH(9/
OAI.NumberTheory.Beal.Width.cap_nonneg 2 z5&cC#4#2(2/C&gf9.W1!~1.l3.R!e6!X6(6/
OAI.NumberTheory.Beal.Width.center_nonneg 1 q4&am1#2#1.v1$cA$0$g1$e1$v5#0(5(4/
OAI.NumberTheory.Beal.Width.coeff_rev 4 eA&z~1.k4#6!dA.m4.o6!z9(6/n9&_~1.jC.nC#8#1.xB.YC.zB.bC#0(\
9/n3$cB.~J.aK.~J&~~1,ZFH,bFH,zDH#0,gFH,jFH,XEH#1(8^.aK&WW2,gFH,jFH,XEH#0,ZFH,bFH,zDH#1(8^(4/w9$xK\
#7.wS._V.~S.aW1.ZT!xW1!cX1(8/
OAI.NumberTheory.Beal.Width.correction_le 4 a6&xj2.s4.Y6.o4.f3(4/_1&yj2.o4.f3.e7!v7.g6.s4$ds1$0.r\
5.X4.u2(4(7/a1$iH/mF&zj2#9.tB.XD.cE#0#8#6.gB!xE.eB!WE.XB!wC(D/
OAI.NumberTheory.Beal.Width.exists_setup 9 kC&nQ#8#7(2/q8$WD$1$t9$1$YD(2(2/i4$gh2#L#K#J(3/~i1&fd3\
/2&ed3.ka2.pZ2.tZ2!fb2#J!~Z2.kZ2!nc2(8/c1&gd3/~9$aM.sg2.fm2#1(3/h5&id3/R&hd3.yk2.sr2!fs2.os2.cr2!\
Wu2!dt2(7/
OAI.NumberTheory.Beal.Width.exists_shapes 13 d8&mt3$f8$0$yD.x2$E$0$0$0.t8.q3$G$0$P.j7(3(6(4#1#0$m\
N$0$4.x2$E$0$0$0.t8.q3$G$0$P.j7(3(6(4(4/hF&rt3$f8$0$yD.x2$E$0$0$0.t8.q3$G$0$P.ZN(3(6(4#2#1$G$0$P.\
ZN(3$eM$0$4.x2$E$0$0$0.t8.q3$G$0$P.ZN(3(6(4(5/0&qt3.Z9$G$0$iL$0.lF(2.ZN(3$_5$0.~E.ZN$mA$0$v4.ZN.X\
1&we2.Z9#3(2(5(4#3#2!pN(6/2&pt3.Z9#3#2._8$_5$0.~E#2$mA$0$v4#2.X1&nt3#2#0(2(5(4$Y1$V$0.b2$m1$0%0$i\
2$0$u2$0.YF(2(2(3$G$0$t4$0$l5$0$m5$0$d6$0.~E(2(2(2(2#2(3(4$V$0.b2$m1$0%0$i2$0$u2$0.YF(2(2(3#2(4$p\
5$0.~E$e1.vU#2(5&nt3#2#0(2(4!qN(7/2&ot3._8.Z9!tN(3/f6&st3#3#1(2/O&W8#7#5(2/lS&tt3#A#7$f8$0$jK$0$t\
9$0.rk4(2(2#1.xu1(4$eM$0$4#1.xu1(4(4/j2&nY1#5#3(2/Y3&ut3#I#G(2/~j2&wt3.hi4.qi4(2/l5&xt3.qn4._i4!h\
o4.po4.lj4.um4!bp4!gq4.cl4.hi4.qi4!jm4!jn4(D/1&vt3.Xi4.Zi4.hi4.qi4#5.lj4!~k4._i4!kq4(9/
OAI.NumberTheory.Beal.Width.exists_sphere_block 18 W5$ai1$h1#6$c5#5.k2(5/7$sA#6#5(2/ZA$WD$1$t9$1$\
YD(2(2/rN&Wb4.~Y1.sY1!vb1.yY1#4!pa1(6/n2$wY2#5.YK#3#7(4/9&Xb4.kd1#5.YK#0!qf1(5/zG&y8/n1$pE$0$g1$e\
1$v5$fB.du1(6/A$wY2#7.qg1#5#9(4/m_1&_2.dr3.rr3!cw3.tr3!fx3(5/c2&1.zc3(1/v7$pE$0$g1$e1$v5$fB.jW3(6\
/A&nY1#L#J(2/7$pE$0$g1$e1$v5$fB.fX4(6/n9&P.wi4.gj4!ll4(3/p6&cC.Xm4$cA$0$g1$e1$v5.lc4(5(2/e3&ab4.m\
c4.tW3.Zm4!qn4.sW4.gX4.ys4!_u4$X1$0.ws4.lc4(3!cu4!bs4#D(C/2&Zb4.w_3.qW4$G$0$P.hX4(3!fY4#D.tW3!lv4\
(7/
OAI.NumberTheory.Beal.Width.gain_eq 1 aE&vg5.Y3.b2#1.y6.Q#0!xB.W5!x9.j2.Y7!vD(C/
OAI.NumberTheory.Beal.Width.gain_le_seg 6 e6&cC.w3$cA$0$g1$e1$v5#5(5(2/hF&L$X1$0.c5#7(3$cA$0$g1$e\
1$v5#7(5(2/T&ob6.Z7!cM._6#0.r6!qL(6/3&nb6.w6._6.r6.Z7!q9!oM(6/g9&lL.aP#0#5#3(4/A&pb6.WN.hN#3.w3#4\
.rN!lO.cN.cU,Z7E!bV!bW1(C/
OAI.NumberTheory.Beal.Width.ig_high 1 W9&dB.s5.s7#3(3/
OAI.NumberTheory.Beal.Width.ig_lb 3 v7$iH/c1$k2$~1$0$YK$0.Z3(2.p6$X1$0.a4.i2(3(4._4$yY2$0.y3$e1!d\
7$oH!v7.i2(7!~8(4/0&WW1#2#1.j2!W9(4/
OAI.NumberTheory.Beal.Width.ig_nonneg 1 v4&am1#3#2._1$cA$0$g1$e1$v5.z1(5(4/
OAI.NumberTheory.Beal.Width.ig_rev 5 oB$el2.n1#2#2!uA(4/5&Yx7.N.T.v1!o2.d3!u3.x6!g7#2!qB(A/hC&bx7\
.vI.WK.zL.qK.WD#2!oM!uL(8/1&ax7#2.jH.WD!bO.mD.vE.pI(7/2&Zx7.cC#2.mD!pE.hC.vE!pF.WD!cO(9/
OAI.NumberTheory.Beal.Width.ig_zero 1 j3&pc8.o2(1/
OAI.NumberTheory.Beal.Width.le_cap 1 f3&v6#4#2.z1(3/
OAI.NumberTheory.Beal.Width.le_widen 1 r6&ty8#2#0.Z2!n6(4/
OAI.NumberTheory.Beal.Width.leading_eq 3 zJ&jf9.vC.fE.f4._E.aG#4#3(7/1&if9#4.f4#3.gB!_J.y5.d7.oC(\
8/4&hf9.p3#4.y5!X7.t3.d7!W8.c3.f4#3!r5!~J(C/
OAI.NumberTheory.Beal.Width.low_exists 3 o7&nQ#2#1(2/0$bN#2!o7(2/sG!ZO/
OAI.NumberTheory.Beal.Width.of_saturated 6 uN$eO.qD.eD.cE.qE.oH.pA.tA(7/M$eO.qD.eD.cE.qE.oH.g7.oA\
(7/i8$eO.rR.vJ.bS.pS.nU.jV.nV(7/C$eO.rR.vJ.bS.pS.nU.YV.iV(7/lE&zp4/_A&_p4/
OAI.NumberTheory.Beal.Width.og_rev 6 x4&qb6.i2.n2.g2!u4(4/W7&sb6.g2#4!nB.~4.Z5!yA(6/2&rb6.W5.Z5!a\
6.a5.g6!W7#4!zB(8/WH&vb6.WL.mM.pO.cN.kD#3!jP!kO#2(9/1&ub6#3.mJ#2.kD!XT._D.eF.wK(8/3&tb6.jC#3._D#2\
!ZF.lC.eF!bG.kD!YT(A/
OAI.NumberTheory.Beal.Width.og_zero 1 n4&xo6.q2#1(2/
OAI.NumberTheory.Beal.Width.widen_compensates 2 xP&xg5.m1!vP!tH(3/7&wg5.r1.m1#2!j3#0!xP(6/
OAI.NumberTheory.Beal.Width.widen_mono 1 l6&wb6#2#1#0.y1!w2(5/
OAI.NumberTheory.Beal.WindowPrice.Frame.ok_limit 5 wN&8/e9&en8.kP#8.yP!YX1(4/oB&fn8.pa1#2#9.va1!r\
i1(5/u4&gn8.mj1#A.uj1!kn1(4/_R&hn8.cX2.qx1!aZ2.ty1#C.kt1#5.kz1!ij2(9/
OAI.NumberTheory.Beal.WindowPrice.Frame.reduce 8 uY1$pq2.yT$1.iU.k3(4/k3$fy2#0(1/~2$p4.Ze1#1(2/U$\
on1/J$jn1$1$e8$lQ$bf2(4/h3&uy8.Xd1#L#3.gX1.vd1!nd1.rW1.kZ1!yY1.YX1!gf1!mc1(C/xN$pq2.tw1$1.dx1.k3(\
4/l5$ar1$1$pl1(2/
OAI.NumberTheory.Beal.WindowPrice.Mux.Match.discount_le 6 cQ&8/zD!Ze1/3!ae1/rY1$xC$0$~9(2/~1&kd3#\
5#4.zw1$G$0$P.ex1(3$G$0$P#1(3!si2._v1!gY2.pv1(9/4&jd3.pv1._v1$G$0$P#1(3#5.zw1$G$0$P.ex1(3!_i2.mw1\
(8/
OAI.NumberTheory.Beal.WindowPrice.Mux.Match.limit_gridFee 7 w8$tA$0$W7(2/wH&db4.hJ$G$0$P.hJ(3$_5$\
0.ZP.hJ!jQ(4$G$0$P.pJ(3(4/0&cb4$G$0$P.hJ(3$G$0$P.pJ(3.hJ!rQ(4/2&bb4.cJ$G$0$P.hJ(3$G$0$t4$0.cP(2.p\
J(3!dK#1!tQ(6/r8&eb4.fY1#2$G$0$P.XK(3#0.XK$G$0$P.tL(3!cZ1.qW1$vZ1$E$0$0$0.l9.XK$G$0$P.tL(3(6(1.ZU\
(A/n5&fb4.qW1.XK$G$0$P.tL(3$G$0$P.XK(3$vZ1$E$0$0$0.l9.XK$G$0$P.tL(3(6(1.ZU(6/c5$hq2$0$r9$0$q9$0$Y\
S(2(2.mE.eH$cW2$0$v4.mE.eH!ck1(5(5/
OAI.NumberTheory.Beal.WindowPrice.Mux.Match.scaled 7 s7$vi1.k2.k2.c3.c3.e4(5/8!s7/d6&wQ#0._A(2/9!\
fE/r4$eO.nF.nF.oG.oG.eH#3#2(7/O!uJ/d7&8/
OAI.NumberTheory.Beal.WindowPrice.Mux.Schedule.Run.auto_cap 1 gG!fG/
OAI.NumberTheory.Beal.WindowPrice.Mux.Schedule.Run.av_phase 2 vS&yt3$jA$w2$0$wB$E$0$0$0$r4$0$rA(2\
.XH$G$0$P.b7(3(6(3(1$G$0$P.qD(3$jA$w2$0$wB$E$0$0$0$r4$0$rA(2.y6$G$0$P.b7(3(6(3(1!uS.oD!wI(6/0&q_1\
.W9.oD$G$0$P.qD(3!gF$jA$w2$0$wB$E$0$0$0$r4$0$rA(2.y6$G$0$P.b7(3(6(3(1!vS(6/
OAI.NumberTheory.Beal.WindowPrice.Mux.Schedule.Run.base._proof_4 1 h5$ne3.z3(1/
OAI.NumberTheory.Beal.WindowPrice.Mux.Schedule.Run.channel_iff 1 _A!zA/
OAI.NumberTheory.Beal.WindowPrice.Mux.Schedule.Run.ear_iff 1 yG!xG/
OAI.NumberTheory.Beal.WindowPrice.Mux.Schedule.Run.final_bound 3 yK!xK/t8$bH$0$0$0.WC$g1$g1$x2.aE\
.eE.iE.yD(B/q1$Y1.XU.uU!aV#0(4/
OAI.NumberTheory.Beal.WindowPrice.Mux.Schedule.Run.has_add_right 1 wM!pM/
OAI.NumberTheory.Beal.WindowPrice.Mux.Schedule.Run.mix_typed 1 oW2&in8#M#L#K#D#C#B#4.rL.uT.zT!gZ1\
.pL.iP.pR!oT!zb1!kW2(H/
OAI.NumberTheory.Beal.WindowPrice.Mux.Schedule.Run.noiseBase.eq_1 3 b8$pj1#G#F#D#C#B#A#9#8#1(9/h1\
$wz3.s5(1/A$ne3.s5(1/
OAI.NumberTheory.Beal.WindowPrice.Mux.Schedule.Run.padded_lower 4 XB$ul1#K#J#I#H#G#F#E#D#C#B#A#9#\
8#7#6#4#0(H/9$_z1#K#J#I#H#G#F#E#D#C#B#A#9#8#7#6#0(G/s4$em2#K#J#I#H#G#F#E#D#C#B#A#9#8#7#6#3#4#5#0(\
J/6$fm2#K#J#I#H#G#F#E#D#C#B#A#9#8#7#6#2#0(H/
OAI.NumberTheory.Beal.WindowPrice.Mux.Schedule.Run.pageRead._proof_1 1 i3!h3/
OAI.NumberTheory.Beal.WindowPrice.Mux.Schedule.Run.pages_lower 7 u9$pj1#K#J#H#G#F#E#D#C#4(9/j1$ul\
1#K#J#I#H#G#F#E#D#C#B#A#9#8#7#6#4#0(H/0$em2#K#J#I#H#G#F#E#D#C#B#A#9#8#7#6#3#4#5#0(J/I$_z1#K#J#I#H\
#G#F#E#D#C#B#A#9#8#7#6#0(G/0$fm2#K#J#I#H#G#F#E#D#C#B#A#9#8#7#6#2#0(H/jN$x8$r1.kG.kG(2$WH.kG(1(2/m\
j2!ld3/
OAI.NumberTheory.Beal.WindowPrice.Mux.Schedule.Run.phase_O 5 ZE$xC$0$~9(2/w5&kD.tG.gG!zJ(3/A&rM.m\
7$G$0$P.v7(3!eK(3/0$Y1._7.l9!_9!fK(4/0&qM.X6$jA$w2$0$wB$E$0$0$0$r4$0$rA(2.m7$G$0$P.v7(3(6(3(1!Y9!\
gK(4/
OAI.NumberTheory.Beal.WindowPrice.Mux.Schedule.Run.raise_nonneg 1 g6$qj1.z3!f6(2/
OAI.NumberTheory.Beal.WindowPrice.Mux.Schedule.Run.raw._proof_1 1 j6$pj1#I#H#F#E#D#C#B#A#5(9/
OAI.NumberTheory.Beal.WindowPrice.Mux.Schedule.Run.recover 8 u9$pj1#K#J#H#G#F#E#D#C#4(9/j1$ul1#K#\
J#I#H#G#F#E#D#C#B#A#9#8#7#6#4#0(H/0$em2#K#J#I#H#G#F#E#D#C#B#A#9#8#7#6#3#4#5#0(J/I$_z1#K#J#I#H#G#F\
#E#D#C#B#A#9#8#7#6#0(G/0$fm2#K#J#I#H#G#F#E#D#C#B#A#9#8#7#6#2#0(H/lT$x8$r1.yI.yI(2$WH.yI(1(2/z_1$e\
m2#R#Q#P#O#N#M#L#K#J#I#H#G#F#E#D#A#B#C#0(J/V$fm2#R#Q#P#O#N#M#L#K#J#I#H#G#F#E#D#9#0(H/
OAI.NumberTheory.Beal.WindowPrice.Mux.Schedule.Run.sIn_tap 1 ve1$x1.sd1.Ye1!re1#0(4/
OAI.NumberTheory.Beal.WindowPrice.Mux.Schedule.Run.seedEnv._proof_1 1 b3$pj1#8#7#6#5#4#3#2#1#0(9/
OAI.NumberTheory.Beal.WindowPrice.Mux.Schedule.Run.sees_noiseBase 6 bA$pj1#I#H#F#E#D#C#B#A#1(9/h1\
$wz3.s7(1/A$ne3.s7(1/sN$pj1#I#H#F#E#D#C#B#A#1(9/O$wz3.s7(1/M$xE.k6.u7.k6$ne3.s7(1^(3/
OAI.NumberTheory.Beal.WindowPrice.Mux.Schedule.Run.sees_noises 4 rC$ul1#L#K#J#I#H#G#F#E#D#C#B#A#9\
#8#7#4#0(H/tH$pj1#N#M#K#J#I#H#G#F#6(9/j1$ul1#N#M#L#K#J#I#H#G#F#E#D#C#B#A#9#6#0(H/ob1!jb2/
OAI.NumberTheory.Beal.WindowPrice.Mux.Schedule.Run.transcript.eq_1 2 dB$em2#K#J#I#H#G#F#E#D#C#B#A\
#9#8#7#6#5#3#2#0(J/J$fm2#K#J#I#H#G#F#E#D#C#B#A#9#8#7#6#4#0(H/
OAI.NumberTheory.Beal.WindowPrice.Mux.Schedule.Run.val_phase 1 nU&cx7$l4$jA$w2$0$wB$E$0$0$0.jA._C\
$G$0$P.WJ(3(6(3(1(1._C$G$0$iL$0$pW1$0$z9$0$pA$0.WT(2(2(2(2.WJ(3!qQ.WJ$_5$0$z9$0$pA$0.WT(2(2.WJ!dU\
(4(6/
OAI.NumberTheory.Beal.WindowPrice.Mux.Schedule.eventually_ok 2 qc1&f2.rY1(1/z2&pY1/
OAI.NumberTheory.Beal.WindowPrice.Mux.Schedule.tends_adjustment 4 s9$tA$0$W7(2/w9$wb1.bF.pF.cI(3/\
i2&fB.sK!xL.~F(3/L&eB.pK$w1.oE$0$x2.uE.rK(5.~F!XL$w1.oE$0$x2.uE.oE$M$0$0$0,cHH$E$0$0$0,c5H$zc1#8,\
sCH#0(3$~m9#F#E#C#B#A#9#8#7#6#5#4#2#0(D(6$E$0$0$0,c5H$zc1#8,sCH#0(3,~FH(6(6^(5.sF!yJ!_L.oG!qJ(A/
OAI.NumberTheory.Beal.WindowPrice.Mux.Schedule.tends_error 4 _5$tA$0$W7(2/o7&XW1.xC.fC.rB(3/tD$~f\
5.cQ.aO$hg5#L#K#I#H#G#F#E#D#4(9(3/yE&b7$mj7#E.mU.m2._U.wd1(5.yV!bg1.xd1!_f1(5/
OAI.NumberTheory.Beal.WindowPrice.Mux.bid._proof_1 1 d5$pj1#G#F#D#C#B#A#9#5#7(9/
OAI.NumberTheory.Beal.WindowPrice.Mux.bid_scale 3 ~C&5.wB.~C(2/kz1&gb4.r~1.Y~1!gg2$G$0$P.hz1(3(4/\
m3&hb4$G$0$P.iz1(3#7.hz1$zK$0.bB.iz1(3$G$0$P.hz1(3$zK$0.bB.hz1(3$ZO$0.bB.hz1(3$G$0$t4$0$l5$0$m5$0\
.zg2(2(2(2#7(3.bg2$ZO$0.bB.iz1(3.Y~1(B/
OAI.NumberTheory.Beal.WindowPrice.Mux.bounded 1 tL$bH$0$0$0.e2$g1$g1$x2.X5.b5.f5.s4(B/
OAI.NumberTheory.Beal.WindowPrice.Mux.core 1 t2$ii9.h2(1/
OAI.NumberTheory.Beal.WindowPrice.Mux.cost_grid 1 au3$_J.bC.qC.YD.gG.yH!Yu3(6/
OAI.NumberTheory.Beal.WindowPrice.Mux.fee_grid 9 gj1$cS$0$WV(2/_C$s~5.lj1$0.sM.wj1.ip1.iv1(6/~N&Z\
q4$G$0$hn1$0._n2(2$G$0$hn1$0._n2(2.t~1(3(3.t~1.Wo2.mY2.x_1$yS$0.q_1.w_1.kY2(4.e_1(7/c3&Yq4.yo1._o\
1.bp1.e_1.~~1!gr2.iv1(7/V&Xq4.iv1.yo1._o1.bp1.e_1.~~1!mr2.gm1.om1.Zn1!np2(B/1&Wq4.gm1.om1.Zn1.iv1\
.mv1.yo1._o1.bp1$G$0$P.jp1(3!ns2(A/9&~p4.qa1.bR.dR.kR$G$0$P.ZS(3$w1.uO$0.tM.rP.uO$E$0$0$0,WNH$w1,\
k3H$0$x2,sRH,k3H$B$0,f6I$kO#F#E#D#C#B#A#4#8#7$q2,ySH,gSI,XTH,gTH,XZ1I$lB,k3I,uOI#0#1(4(6(A(3^(5$E\
$0$0$0,Z5H,mRH$G$0$P,ZSH(3(6(6^(5!ac1.aQ!vs2.sT.~Q!ZZ1!cb1(D/4&fk1.v6$w1#7$0$x2.bC#7$E$0$0$0,Z5H$\
E$0$0$0,Z5H$ue3#C#B#A#9$s7#8,PH#7#0(9$M$0$0$0,n8H$vZ1$pe3$te3#C#B#A#9$s7#8,PH#7#0(9(1(1$ks1#C#B#3\
#A#9#2$ve3#C#B#A#9$s7#8,PH#7#0(9(7(6(6$G$0$P$w1.l5$0$x2.oG.l5$a1$0$1$0,YHI$pe3$te3#D#C#B#A$s7#9,P\
I#8#1(9(1$y6,h2I#0(2(6^(5(3(6^(5$w1#7$0.tM.bC#7$E$0$0$0,WNH,v6H$E$0$0$0,Z5H$E$0$0$0,Z5H$ue3#C#B#A\
#9$s7#8,PH#7#0(9$M$0$0$0,n8H$vZ1$pe3$te3#C#B#A#9$s7#8,PH#7#0(9(1(1$ks1#C#B#3#A#9#2$ve3#C#B#A#9$s7\
#8,PH#7#0(9(7(6(6$G$0$P$w1.l5$0$x2.oG.l5$a1$0$1$0,YHI$pe3$te3#D#C#B#A$s7#9,PI#8#1(9(1$y6,h2I#0(2(\
6^(5(3(6(6^(5!vN.lE!~s2.b7!ZM(8/1&ss3.w4.t9!yB.lE!cF.v6.b7!Xt2(8/
OAI.NumberTheory.Beal.WindowPrice.Mux.floorScore_pos 1 r2$vu2.W2.k1!n2(3/
OAI.NumberTheory.Beal.WindowPrice.Mux.frozen._proof_2 1 i4$pj1#B#7#A#3#9#8#2#1#4(9/
OAI.NumberTheory.Beal.WindowPrice.Mux.frozen_scale 1 s6&8/
OAI.NumberTheory.Beal.WindowPrice.Mux.grid._proof_1 1 h6&yj5.X2$cA$0$g1$e1$v5.W2(5$X1$0.j1#0(3$X1\
$0.j1.~1(3$ds1$0.X1#0.~1(4$cA$0$g1$e1$v5#0(5$mc3$0.X1(2(7/
OAI.NumberTheory.Beal.WindowPrice.Mux.gridOffset_line 1 qP&bm1.i4.X4.n6(3/
OAI.NumberTheory.Beal.WindowPrice.Mux.level_scale 6 oN&zt3.kL.mL#B#8#7(5/n3&_t3.mL.pK#B#8#7!rP(6/\
b4&~t3.mL.oT#8#7!cV(5/wA&zt3.We1.ae1#C#9#8(5/i1&zt3.pg1.ae1#C#9#8(5/c4$wb1#C.ee1._e1(3/
OAI.NumberTheory.Beal.WindowPrice.Mux.lt_gridOffset 3 ~8$aM.c7.X7!_8(3/0&X6.d7.Y7!~8(3/3&aq4.~1!Z\
9.Z2(3/
OAI.NumberTheory.Beal.WindowPrice.Mux.mk.congr_simp 5 qA#M/x6#9/e2#5/2!vJ/2!yJ/
OAI.NumberTheory.Beal.WindowPrice.Mux.payable 8 z5$tQ/iA&YX9/s7&kf9#2#5.t8.i9(4/Q$tA$0$W7(2/Y3$sl\
1/_5$tQ/gN$wb1.vu1.xu1.ev1(3/i1&lf9$sH.cb1$0$x2.~5.ub1.cb1$d1$0$0$0,r6H,uTH$an9#L#K#J#I#H#G#F#E#D\
#C#B#8#2#0(E(6^(6.Ym1#0.ct1.Xq1#7.tT!nv1.ar1.Wf1!as1$w1.~d1$0$x2#9.~d1$M$0$0$0,yd1H$E$0$0$0,v2H$W\
N#L#H#G$mQ#L#H#0(3(4#6#0(1(6$E$0$0$0,v2H$WN#L#H#G$mQ#L#H#0(3(4$gg5#L#K#J#I#H#G#F#E#D#C#8#0(C(6(6^\
(5.le1!zs1.~o1#4!rp1.od1!mq1!iv1.xl1!_n1!ro1.Wi1.sU.wU._U!Xl1!tl1(T/
OAI.NumberTheory.Beal.WindowPrice.Mux.rigTap_scale 4 mX1$cx1.i3.i3.z3.z3.u4.aW1.lW1(7/j1$cx1.i3.i\
3.z3.z3.u4.gW1.kW1(7/YQ&dk7.fw1#B#8#7(4/w2$tX2.uM.uM.mQ.mQ.XR(5/
OAI.NumberTheory.Beal.WindowPrice.Mux.rig_scale 2 mJ$ok9#D.t3#C#G.a4$cf5#D.t3#C#G.a4.zA.XC.bB.sB!\
lE!oH(B$cf5#D.t3#C#G.a4.zA.n9.bB.sB.XH$XW1.hJ.sB.hJ#H$Wn9#N#M#L#K#J#I#H,r3I#0(9,t3J$in1$2#H$xD$a3\
#H$s2#H#G(2(2$XV#H$a3#H$s2#H#G(2(2(2#3#2#1#0(3(6|||^!oH.sB!jJ(6(B!_H!WH!dI!jJ(B/9!nJ/
OAI.NumberTheory.Beal.WindowPrice.Mux.rms_rig 2 Xc1&dW2.nY1!pa1.pY1(3/1&xt5.ea1.pY1._Y1!wZ1!Xc1.q\
U!mX1(7/
OAI.NumberTheory.Beal.WindowPrice.Mux.score_scale 3 XG&1.bC(1/tC&jA#9#8.zF(3/v9&vy8#8#7.eA.fb1!pb\
1.a9.hI!xS!dc1.u5.d6.s7$G$0$P.Y8(3#5#4.g8(G/
OAI.NumberTheory.Beal.WindowPrice.Mux.shift 3 wI&sgA.uD.yH(2/v6&Yq9.zK!XO.iM#5._L!yO#4.lL.~L!oO.p\
J.jK(C/d2&Zq9.zK!kQ.iM!aR#5#4.lL.~L!yQ.pJ.jK(B/
OAI.NumberTheory.Beal.WindowPrice.Mux.solo._proof_1 1 Y3&y8/
OAI.NumberTheory.Beal.WindowPrice.Mux.solo._proof_2 1 e3&lx2.c1$mc3$0.a2(2(2/
OAI.NumberTheory.Beal.WindowPrice.Mux.solo._proof_3 1 c6&ld3.~1$X1$0$cL$0.w3(2.S(3!p4$_P$0.w3(2(4/
OAI.NumberTheory.Beal.WindowPrice.Mux.solo_cost 1 vD$rj2$0$s7$jq1$x2$~v2.o9(6/
OAI.NumberTheory.Beal.WindowPrice.Mux.solo_scale_comm 10 r6$lc2.l1.l1.l1.a2.a2.a2.r2.t2(8/A$lc2.l\
1.l1.l1.a2.a2.a2.t2.r2(8/eA$mc2._7._7._7.zD.zD.zD.iE.kE#3#2(A/Y1$mc2._7._7._7.zD.zD.zD.kE.iE#3#2(\
A/d2&8/l6&8/e1!mM/W1!dO/d3!xO/jB&5#3#2(2/
OAI.NumberTheory.Beal.WindowPrice.Mux.solo_scale_empty 3 a9&8/r3&8/p4$Z_B.ZA$iv5.ZA$Xv9#6#0.oC(3(\
2.g5.cA(4/
OAI.NumberTheory.Beal.WindowPrice.Mux.solo_scale_one 7 m5$tX2.U.U.m1.m1.i2(5/8!m5/h3!z8/~3$cx1.m6\
.m6.sA.sA.cB#3#2(7/O!sD/y1&8/k6&8/
OAI.NumberTheory.Beal.WindowPrice.Mux.tends_log_card 11 l8&XK.q3$X1$0.c7.y7(3!e8.e7.g7.k8(6/y1$tQ\
/D$bN.t8!vA(2/F$bN.w8!fB(2/rA$dY9.k3.XH!zE(3/7&_2.s4$X1$0.c7.xJ(3!XM.cJ.dM(5/9&ex7$l4$a1$0$1$0$_C\
$0$1$mD$0$kD$0$d7(2(2(3.ZH._G(6(1.~G.aH!jM.t4!fM.p4$G$0$P#0(3(8/J&dx7.p4.t4$G$0$P#0(3.~G.aH!oM(6/\
y3&fx7.pP(1/Z1$tA$0$W7(2/c1$kY3$0$0$7$4$6.q2$mR.vO._N!jT.YT(B/
OAI.NumberTheory.Beal.WindowPrice.Mux.tendsto_coeffScore 1 t9&b5$G$0$P.i4(3$Y1$V$0.W6$m1$0%0$i2$0\
$u2$0$p6$0$y5$0$o6$0.s4(2(2(2(2(2(3$G$0$t4$0$l5$0$m5$0$d6$0.s4(2(2(2(2.i4(3(4$V$0.W6$m1$0%0$i2$0$\
u2$0$p6$0$y5$0$o6$0.s4(2(2(2(2(2(3.i4(4$p5$0.s4$e1.p5.i4(5&zV.h4!r9(2(4.u3!u5(4/
OAI.NumberTheory.Beal.WindowPrice.System.C_add_scale_zero 2 aD$ig5#B#A#9.~4#8#7#6#5#0#4#1(B/O!sD/
OAI.NumberTheory.Beal.WindowPrice.System.C_scale_nonneg 3 lH$ig5#E#D#C.XC#B#A#9#8#0#6#3(B/v1$zk1.\
zC.oD.qE!YJ(4/I&ib4.tA!wJ.w8!iJ.z8(5/
OAI.NumberTheory.Beal.WindowPrice.System.pf_pure 1 wE&ek7.c4.vA.xA#9.W6!uE!jD(7/
OAI.NumberTheory.Beal.WindowPrice.System.pf_single 3 fH&hB.~C#9.q5!dH._5.s2.a3!qG(8/0$Y1.bA.r9!qB\
!fH(4/0&gB.s2.a3#9.q5$G$0$P._5(3!gH(6/
OAI.NumberTheory.Beal.WindowPrice.System.recession 13 sH$tA$0$W7(2/k2$Wn1$0.mE$rA!aJ$0.mE.XD!aK.n\
D(9/k5&aW1.qF.WG.ZG(3/8!qP/i2$vF/l1$xg4$0$0.mE#1.d1.YR.YT!pT(8/y2&8/_U$fn9#R#Q#P.hv1.d1#M#L#K#J.s\
s1!tv1#I#B.fu1#5.u7$py2#1(I/_A&x8.qY2$Y1$V$0$l2$0.yf2(2$m1$0%0$i2$0$u2$0.Xj2(2(2(3$G$0.yy1#8(3(4$\
V$0$l2$0.yf2(2$m1$0%0$i2$0$u2$0.Xj2(2(2(3#8(4$p5$0.uy1$e1.eS#8(5#1(4(2/8&dW1.jW2.mY2.ze2#0#8#1.qY\
2.sY2!tg2(9/n5&cW1#8.qY2.sY2!Zk2.fW2.mY2(6/2&bW1.bW2#8.fW2.jW2!YY2.mY2$G$0.yy1#8(3.sY2.nW2!nm2!_g\
2(B/E&ZW1.rK.qF.WG!zP.kK!Xn2(6/
OAI.NumberTheory.Beal.WindowPrice.System.recession_add 6 X9&yt5#4(1/dF$bn9#I#H#G#F#E#0#D#C#B#A#4#\
9#3(D/O!xO/xB&~t5#6(1/4&_t5.hQ#6.oQ.vU!Yb1.tQ!vV(7/5&zt5.dA.nB.YC!sD.bC!cP#5.eC.jC;Zb1F(A/
OAI.NumberTheory.Beal.WindowPrice.System.recession_scale 3 kA&gh1#2#1(2/b4&yt5#2(1/3&gx7.f6#2.s5!\
mA.p2.r4!tE(7/
OAI.NumberTheory.Beal.WindowPrice.System.taps 2 iA&rc8.m6!YA#9$G$0$P.w6(3(4/v1&qc8.w2.k2#9.m6$G$0\
$t4$0$l5$0$m5$0$d6$0.t8(2(2(2(2.f9(3!bC!iA(7/
OAI.NumberTheory.Beal.WindowPrice.TapList.scale_pull 4 x7$lc2.A.h3.h3.W1.u3.u3.b4.q4(8/T$lc2.A.A.\
h3.W1.W1.u3.q4.Z5(8/xB$mc2.fB.r9.r9.aG.hA.hA.tF.oG#3#2(A/r1$mc2.fB.fB.r9.aG.aG.hA.oG.nH#3#2(A/
OAI.NumberTheory.Beal.WindowPrice.TapList.scale_raise 1 w4$cx1.8.8.S.S.k1.r3.v3(7/
OAI.NumberTheory.Beal.WindowPrice.TapList.scale_shift 5 y5$lc2.8.8.8.y2.y2.y2.f3.i3(8/C$lc2.8.8.8\
.y2.y2.y2.z3.f3(8/j4$wb1#3#0#4(3/e6$mc2.d7.d7.d7.lD.lD.lD._D.XE#3#2(A/Z1$mc2.d7.d7.d7.lD.lD.lD.qE\
._D#3#2(A/
OAI.NumberTheory.Beal.WindowPrice.TapList.view_scale 2 z7$tX2.8.8.i4.i4.y4(5/iC$cx1._9._9.qG.qG.a\
H#3#2(7/
OAI.NumberTheory.Beal.WindowPrice.Test.Mix.pad_left 1 m7&mf9/
OAI.NumberTheory.Beal.WindowPrice.Test.Mix.refl 1 n7&aq9#0(1/
OAI.NumberTheory.Beal.WindowPrice.Test.Mix.scale 8 u7$vi1.v1.v1.w4.w4.j5(5/2$vi1.v1.v1.w4.w4.x5(5\
/2$vi1.v1.v1.w4.w4.~5(5/y4$uP.Z9.f3.h9.m9.bA.ZC!uC._9(8/x4&bWA#8#5#7#4#0(5/W6$eO.YJ.YJ.lK.lK.bL#3\
#2(7/4$eO.YJ.YJ.lK.lK.pL#3#2(7/4$eO.YJ.YJ.lK.lK.tL#3#2(7/
OAI.NumberTheory.Beal.WindowPrice.Test.Mix.sum 5 pD$oy1#A.u9#3#4.YA#8.~8#2(8/2$oy1#A.u9#3#4.YA#7.\
~8#2(8/2$oy1#A.u9#3#4.YA#6.~8#2(8/a2$giB#A#4#3(3/Z2$ui1#C.xG#5#1#6#0(6/
OAI.NumberTheory.Beal.WindowPrice.Test.Pure.covered 2 bB$iK.~6#D.X9.a9.aB(5/I$sA#D#C(2/
OAI.NumberTheory.Beal.WindowPrice.Test.Pure.discount 12 u6$vi1.W4.W4.l4.l4.Y5(5/8!u6/w5&cu1#1#3.~\
A!iC(4/9!_C/o9&pA.xI!sM$G$0$P._I(3(3/5&oA.xI$G$0$P._I(3!vM(3/6&mx2#4.rG!WN#1(4/9!eN/_3$l~2.uE.uE.\
_O._O.pP#4#3(7/r2#2!aU(1/6#1!hU(1/9!kU/
OAI.NumberTheory.Beal.WindowPrice.Test.Taps.fee 6 b7$vi1.j4$0.x4$x2.l5(5/8&J.t5!b7(2/bA$l~2.sE$0.\
dF.p2.uF#4#3(7/w1#2!kJ(1/6#1!rJ(1/D&bq4.uG!lJ.wG!sJ.ZG!qH(6/
OAI.NumberTheory.Beal.WindowPrice.Test.all_scale 3 p6$vi1.X1.X1.x3.x3.k4(5/G$i3.x4.z4!q6(3/iC$eO.\
lC.lC.jG.jG.ZH#3#2(7/
OAI.NumberTheory.Beal.WindowPrice.Test.all_sum 3 W7$qI.o4.o4,k6H^$_d2#3#0(2(3/_6#1/~1$rk3#6.z9#3#\
2.yF(5/
OAI.NumberTheory.Beal.WindowPrice.Test.all_tap 1 d7$qI.k2.k2,y3H^$kA.k2!w6(2(3/
OAI.NumberTheory.Beal.WindowPrice.Test.all_zero 1 Y4$qI.Y2.Y2,m3H^$_k2.Z1.X2(2(3/
OAI.NumberTheory.Beal.WindowPrice.Test.exists_ub 3 jL$bH$0$0$0.bF$g1$g1$x2.hF.m5.lF._4(B/~L&vr1$Z\
L#0$m1$D%0$i2$D$eG$D$Z8$D$a8$D$r9$D$q9$D$X6.fb1.ob1$0|.yb1(3(2(2(2(2(2(2(3(2!Wh1.wd1#4!yg1(5/li1$\
yn3.ci2.oi2.~i2(3/
OAI.NumberTheory.Beal.WindowPrice.Test.pull_scale 4 sA$tq2.Z1.Z1.W5.o5.o5.W6.o6.Z7(8/V$tq2.Z1.W5.\
W5.o5.W6.W6.X8.o6(8/gI$k~2.mM.mM.vL.bO.bO.pO.gP.zP#3#2(A/q1$k~2.mM.vL.vL.bO.pO.pO.zQ.gP#3#2(A/
OAI.NumberTheory.Beal.WindowPrice.Test.read_pull 5 kC$vi1.u1.z7.g8.u8.j9(5/u5$zk1.l7.fF.oD!WI(4/h\
C!jU/tA$eO.gY1.fW1.wY1.eZ1.Wa1#3#2(7/x7$zk1.zX1.zk1.uj1!Xn1(4/
OAI.NumberTheory.Beal.WindowPrice.Test.read_scale_zero_of 9 fE$vi1.iA.iA.wA.wA.jB(5/M!tE/W9!vN/hA\
!bY1/p6$eO.bR.bR.Zb1.Zb1.vb1#4#3(7/g3#2!hi1(1/5#1!ni1(1/M$yn3.ea1.oc1.~c1(3/9!hj1/
OAI.NumberTheory.Beal.WindowPrice.Test.read_sum 1 cK#1/
OAI.NumberTheory.Beal.WindowPrice.Test.scale_one 5 y5$vi1.N.N.m3.m3.Z4(5/8!y5/r3!p9/s4$eO.yA.yA.z\
B.zB.pC#3#2(7/O!ZF/
OAI.NumberTheory.Beal.WindowPrice.TestPrice.Aff.sub 2 k6&cm1.c1.e1(2/J!X7/
OAI.NumberTheory.Beal.WindowPrice.TestPrice.Aff.sum 3 iA$oy1#9$0#4#5$x2.e5.k7#3(8/X2$al1#8.l6#4#3\
(4/a2$ui1#A.iD#5#1#6#0(6/
OAI.NumberTheory.Beal.WindowPrice.TestPrice.At.continuous_cost 2 iC$Y7.vA.yA&L#5#3(2&qK#5#1(2(4/f\
2&zW1#4#3#0(3/
OAI.NumberTheory.Beal.WindowPrice.TestPrice.At.cost_interp 1 _C!zC/
OAI.NumberTheory.Beal.WindowPrice.TestPrice.At.cost_iso 1 hD!gD/
OAI.NumberTheory.Beal.WindowPrice.TestPrice.At.cost_pi 4 mH!lH/p4$qv1#F#E#D#C#B#0#8.Y2!h2!m2.s2.g\
7(C/Z9$bH$0$0$0.iE$g1$g1$x2.ZF.dF.hF.vE(B/W2$qv1#H#G#F#E#D#2#A.cI!qC!sC.uC.wC(C/
OAI.NumberTheory.Beal.WindowPrice.TestPrice.At.cost_zero 2 kE$qv1#C#B#A#9#8#0#1#7#5#4#6.h2(C/w5$x\
1$F.d5.k7.jB(3.n4$sd3._4.c5.l4(3!uG(4/
OAI.NumberTheory.Beal.WindowPrice.Win.interp_read 1 WF&XW2#4#5#8#6#2#7$G$0$P#1(3(7/
OAI.NumberTheory.Beal.WindowPrice.Win.interp_read_top 11 dF$oz1#C.Y2#6#5#2#0(6/H$oz1#C.Y2#B#A#2#0\
(6/7$oz1#C.Y2#9#8#2#0(6/_1&gh1#7!~H(2/p3&eX2#9#1$f8$0$yD.Y2$M$0$0$0.Y3#D$E$0$0$0.y3#C$G$0$P#4(3(6\
(6(4$mN$0$4.Y2$M$0$0$0.Y3#D$E$0$0$0.y3#C$G$0$P#4(3(6(6(4(4/8&qD#9#0$f8$0$yD.Y2$M$0$0$0.Y3#B$E$0$0\
$0.y3#A$G$0$P#4(3(6(6(4$mN$0$4.Y2$M$0$0$0.Y3#B$E$0$0$0.y3#A$G$0$P#4(3(6(6(4(4/s1&_j2#7#6$G$0$P#3(\
3#8#C#B#A#9!iM#0$f8$0$yD.Y2$M$0$0$0.Y3#C$E$0$0$0.y3#B$G$0$P#3(3(6(6(4$eM$0$4.Y2$M$0$0$0.Y3#C$E$0$\
0$0.y3#B$G$0$P#3(3(6(6(4!XJ$f8$0$yD.Y2$M$0$0$0.Y3#A$E$0$0$0.y3#9$G$0$P#3(3(6(6(4$eM$0$4.Y2$M$0$0$\
0.Y3#A$E$0$0$0.y3#9$G$0$P#3(3(6(6(4(F/j1$pz1#C.Y2#6#5#2#0(6/K$pz1#C.Y2#B#A#2#0(6/G$pz1#C.Y2#9#8#2\
#0(6/M&~j2.sC!YP#7.YD!fQ.yC!uP(7/
OAI.NumberTheory.Beal.WindowPrice.Win.read._proof_1 1 i3!h3/
OAI.NumberTheory.Beal.WindowPrice.Win.read_bot 2 wC$szB.g4.w4.w5.q7.i5!vC!ZC(7/1!wC/
OAI.NumberTheory.Beal.WindowPrice.Win.read_bot_of_nonpos 1 w5&xk5#4#2$G$0$P#1(3$Y1$V$0$l2$0$W4$0$\
e1(2(2$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.i4(2(2(2(2(2(3$G$0$t4$0$l5$0$m5$0$d6$0.i4(2(2(2(2#1(3(4$V$\
0$l2$0$W4$0$e1(2(2$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.i4(2(2(2(2(2(3#1(4$p5$0.i4$e1$oU$0.r4$e1$pU$0.\
y4.W5$4$qW1$0$g1$e1$6(4(5(4#1(5!u5(4(4/
OAI.NumberTheory.Beal.WindowPrice.Win.read_le_exact 3 ~A$x8$r1.f6.f6(2$WH.f6(1(2/lD&_6.zM$f8$0$yD\
.cJ$M$0$0$0.a2#B$E$0$0$0$r4$0$rA(2#A$G$0$P#2(3(6(6(4!XO.~M!kO(5/Q&o8.zM!XP.~M.fP(4/
OAI.NumberTheory.Beal.WindowPrice.Win.read_le_tap 1 u5&xk5#3#2$G$0$P#1(3$Y1$V$0$l2$0$W4$0$e1(2(2$\
m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.g4(2(2(2(2(2(3$G$0$t4$0$l5$0$m5$0$d6$0.g4(2(2(2(2#1(3(4$V$0$l2$0$\
W4$0$e1(2(2$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.g4(2(2(2(2(2(3#1(4$p5$0.g4$e1$oU$0.p4$e1$pU$0.w4._4$4\
$qW1$0$g1$e1$6(4(5(4#1(5!s5(4(4/
OAI.NumberTheory.Beal.WindowPrice.Win.read_mono 1 b6&Z6#6#4#2$G$0$P#1(3$Y1$V$0$l2$0$W4$0$e1(2(2$m\
1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.j4(2(2(2(2(2(3$G$0$t4$0$l5$0$m5$0$d6$0.j4(2(2(2(2#1(3(4$V$0$l2$0$W\
4$0$e1(2(2$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.j4(2(2(2(2(2(3#1(4$p5$0.j4$e1$oU$0.s4$e1$pU$0.z4.X5$4$\
qW1$0$g1$e1$6(4(5(4#1(5!Z6(4(5/
OAI.NumberTheory.Beal.WindowPrice.Win.read_mono_band 5 xH$oz1#A.gC#8#7#2#0(6/L$oz1#9.gC#6#5#2;aIA\
(6/Y6&dm1.sE$f8$0$yD.gC$M$0$0$0.l2#8$E$0$0$0$r4$0$rA(2#7$G$0$P#2(3(6(6(4!xH.wE$f8$0$yD.gC$M$0$0$0\
.l2#6$E$0$0$0$r4$0$rA(2#5$G$0$P#2(3(6(6(4!nI!oO(7/X1$pz1#A.gC#8#7#2#0(6/H&W7.wE!dQ.sE!sP(4/
OAI.NumberTheory.Beal.WindowPrice.Win.read_ub 2 k4&X6#1#3#0(3/q4&nx2#5#4$G$0$P#1(3#3(4/
OAI.NumberTheory.Beal.WindowPrice.Win.read_ub_bot 2 mG&a6#4#2$G$0$P#1(3$Y1$V$0$l2$0$W4$0$e1(2(2.i\
J$G$0$t4$0$l5$0$m5$0$d6$0.ZF(2(2(2(2#1(3(4$V$0$l2$0$W4$0$e1(2(2.iJ#1(4$p5$0.ZF$e1.XG#1(5!kG(4(4/s\
3&md3$G$0$P#0(3#4#3(3/
OAI.NumberTheory.Beal.WindowPrice.Win.read_ub_excess 14 nZ1!mZ1/kH$oz1#F.b2#E#D#1#0(6/3$oz1#F.b2#\
C#B#1#0(6/J$oz1#F.b2#A#9#1#0(6/5&Xu3.po1$f8$0$yD.b2$M$0$0$0.k2#A$E$0$0$0.qF#9$G$0$P#1(3(6(6(4!ur1\
(3/l2&ff1$f8$0$yD.b2$M$0$0$0.k2#A$E$0$0$0.qF#9$G$0$P#1(3(6(6(4!ju1$f8$0$yD.b2$M$0$0$0.k2#C$E$0$0$\
0.qF#B$G$0$P#1(3(6(6(4$mN$0$4.b2$M$0$0$0.k2#C$E$0$0$0.qF#B$G$0$P#1(3(6(6(4(4/b1&cl1$f8$0$yD.b2$M$\
0$0$0.k2#E$E$0$0$0.qF#D$G$0$P#1(3(6(6(4$f8$0$yD.b2$M$0$0$0.k2#C$E$0$0$0.qF#B$G$0$P#1(3(6(6(4$f8$0\
$yD.b2$M$0$0$0.k2#A$E$0$0$0.qF#9$G$0$P#1(3(6(6(4!pv1(4/Z2$pz1#F.b2#E#D#1#0(6/3$pz1#F.b2#C#B#1#0(6\
/6&Yu3.eo1!ux1.go1!yx1(4/H$pz1#F.b2#A#9#1#0(6/4&Zu3.po1!ry1(2/G&Wu3.mj1.XX1#8#7.cX1!rk1.nY1!gz1(8\
/F$Y1.jg1.wh1!ii1!wz1(4/
OAI.NumberTheory.Beal.WindowPrice.Win.read_ub_top 1 kI&V#3$G$0$P#0(3(2/
OAI.NumberTheory.Beal.WindowPrice.Win.slope_zero 1 v6&Wj2.m5(1/
OAI.NumberTheory.Beal.WindowPrice.continuous_of_convex 17 qQ&cV#5#2(2/k4&3.lR$Y1$V$0._A.zT.lR(4$V\
$0._A.zT.dC(4$p5$0.fR$e1.vU.dC(5#0(4(2/9&a6#6#3,_x2A$Y1$V$0._A.zT.lR(4$V$0._A.zT.dC(4$p5$0.fR$e1.\
vU.dC(5#0(4(4/gI&wy8#6.lR$_5$0.fR.dC$mA$0$v4.dC.v1&cV#6#3(2(5(4(3/_~2&Wz8#C._x2$_5$0.fR.eu1$mA$0$\
v4.eu1.v1&cV#C#9(2(5(4#D#B(5/5&~y8#C#6.cu1$G$0$iL$0.XS(2.eu1(3.ku1.pu1!xn4$_5$0.fR.eu1$mA$0$v4.eu\
1.v1#6(5(4(8/5$tk3.su1._u1!_n4!Yo4(4/4$tk3.Zw2.fv1!Zo4!do4(4/D&_y8.fr1#B.dr1.sr1.vr1.or1;eo4F(7/~\
P&zy8#C#D#B(3/O$k6$F$0$Y6$0.fs1$W5.gr1(4.gr1(3$F$0$Y6$0.fs1$W5.gr1(4$w2$0.ob6.gr1(3(3.yr1$Yi1$0$W\
5$4.gr1(4$F$0$Y6$0.fs1$W5.gr1(4.gr1(3&xy8#C,lr1H,fr1H,or1H#4,vr1H#1,hr1H,dr1H#0!wi5(B^$F$0$Y6$0.f\
s1$W5.gr1(4$w2$0.ob6.gr1(3(3&yy8,hr1H,dr1H,fr1H#0#C,or1H,vr1H;so4H(8^(6/v6&8/p4$Yd1.kt5(1/k1$x1.x\
v5.ev5!ew5#1(4/0!iw5/mG&Xz8.ow5.vw5.er5.qX6!yg6(5/t5$si2$0$0.ck5.ck5.Zk6#0#1.m6!gm6(9/
OAI.NumberTheory.Beal.WindowPrice.factorMean_le 2 dJ&cq9.xI.rI#7!bJ$w1#5$0.pE._C.oF(5!gI$w1#5$0.z\
E._C#5$d1$0$0$0,wDH$E$0$0$0,lEH$B$0,u1H$E$ie1$ie1$ie1,c2H#1#3#0(1(6(3#8(6$E$0$0$0,lEH$B$0,u1H$E$i\
e1$ie1$ie1,c2H#1#3#0(1(6(3#9$E$ie1$ie1$ie1,c2H#1#3#0(1(6(1(6(6^(5!tH$w1#5$0$x2._C#5$E$0$0$0,b1H$B\
$0,u1H$E$ie1$ie1$ie1,c2H#1#3#0(1(6(3$d1$0$0$0,t6H#8#9$E$ie1$ie1$ie1,c2H#1#3#0(1(6(1(6(6^(5!lH(A/9\
&bq9.u5#6!m6.e3!lJ(5/
OAI.NumberTheory.Beal.WindowPrice.from_inputs 2 p5$iW6$h1#2$c5#1.z1!k5(6/6!p5/
OAI.NumberTheory.Beal.WindowPrice.grow_mask 8 lC!eC/k5&em1#7#6$ZL#1$m1$D%0$i2$D$eG$D$Z8$D$a8$D$r9\
$D$q9$D$X6.f4.o4$0|.y4(3(2(2(2(2(2(2(3(2!oH.vG!tH(6/uD&Xj1.hU.WU.aV!iV(4/YB$bH$0$0$0.tI$g1$g1$x2.\
_J.YK.cK.pJ(B/l1$ws1.aV.WU#8(3/S$ws1.wa1.dW1.sL(3/s1$yx1.dK$0.tI.wK._K.oi1.fW1!tk1(8/tO$Yl9#R#Q#P\
.zI#E.WJ.YJ(7/
OAI.NumberTheory.Beal.WindowPrice.psi_le_of_len 1 oA&Xk2$G$0$t4$0$l5$0$m5$0.Z7(2(2(2$E$0$0$0$r4$0\
$eR$0$aC$0$jE$0$Xj2$0.a7(2(2(2(2(2.a6$G$0$P.Y6(3(6(3.Y6$G$0$P.a6(3!u9$G$0$t4$0$l5$0$m5$0.Z7(2(2(2\
$E$0$0$0$r4$0$eR$0$aC$0$jE$0$Xj2$0.a7(2(2(2(2(2.y5$G$0$P.w5(3(6(3.w5$G$0$P.y5(3!X9$G$0$iL$0.g4(2.\
n6(3$G$0$iL$0.g4(2.r6(3!nA!o9!r8(D/
OAI.NumberTheory.Beal.WindowPrice.psi_mono_Ioo 5 bC&zV#2!aC(2/mY2;sj2C/gU$Yn2$0.ui3$rA.aA.rm3(5/Y\
6&px2$G$0$t4$0$l5$0$m5$0$sO$0$_L$0$hH$0.Wm3(2(2(2(2(2(2.ym3(3$G$0$P._m3(3$hk1$0$sO$0$_L$0$hH$0.Wm\
3(2(2(2.ym3.y6(4.vm3!Xo3(5/s1&ox2.vm3$G$0$P._m3(3!ap3(3/
OAI.NumberTheory.Beal.boseCost_nonneg 4 fA&gv1#2#0(2/G&gh1$jA$E$0$0$0$r4$0$rA(2.k2$G$0$P.i1(3(6(1\
!vA(2/C&dq4$jA$E$0$0$0$r4$0$rA(2.k2$G$0$P.i1(3(6(1$qh1$E$0$0$0$r4$0$rA(2.k2$G$0$P.i1(3(6(1(2/1&cq\
4$l4$d1$0$0$0.t1.~1$jA$E$0$0$0$r4$0$rA(2.k2$G$0$P.i1(3(6(1(6(1!eB.i1$eM$0$4#1.D(4(4/
OAI.NumberTheory.Beal.boseCost_of_nonpos 2 e8&zg5.i2!d5$l4$d1$0$0$0.t2.~2$jA$E$0$0$0.X2.k3$G$0$P.\
i2(3(6(1(6(1(3/5&yg5.i2$l4$d1$0$0$0.t2.~2$jA$E$0$0$0.X2.k3$G$0$P.i2(3(6(1(6(1!e8(3/
OAI.NumberTheory.Beal.boseCost_sub_nat 9 rE&zo6#6#0$l4$w1$1$0$x2.Y3$1$jA$E$0$0$0,j2H$w2$0$wB$E$0$\
0$0,j2H$X1$0$p2#0(3#6(6(3$G$0$P#7(3(6(1^(5(1.i8(4/C&yo6.o6!d7.i7!n7.a2!a7.t2!l7#6$l4$w1$1$0$x2.Y3\
$1$jA$E$0$0$0,j2H$w2$0$wB$E$0$0$0,j2H$X1$0$p2#0(3#6(6(3$G$0$P#7(3(6(1^(5(1.i8!rE(C/r2$k2$V$0.m1.j\
5.h8(4.dF$sU$0$g1$e1$v5$fB#2(6#1(4/g5&b7$jA$E$0$0$0.j2.r3$E$0$0$0.j2.lI$G$0$P#8(3(6(6(1$a1$0$1$0.\
jI$jA$E$0$0$0.j2.lI$G$0$P#8(3(6(1#0(6!pJ$jA$E$0$0$0.j2.wH$G$0$P#8(3(6(1!YN(5/~H$hq2$0.iU.u9.na1$c\
W2$0$v4.u9.na1!Xf1(5(5/B$hq2$0.iU.u9.oI$cW2$0$v4.u9.oI!dS(5(5/k4&Wp6$l4$E$0$0$0.j2$d1$0$0$0.lU.nQ\
$jA$E$0$0$0.j2.vW1$G$0$P#8(3(6(1(6$G$0$P$d1$0$0$0.lU.nQ$jA$E$0$0$0.j2.lI$G$0$P#8(3(6(1(6(3(6(1$l4\
$d1$0$0$0.~1.u9$jA$E$0$0$0.j2.vW1$G$0$P#8(3(6(1(6(1$l4$d1$0$0$0.~1.u9$jA$E$0$0$0.j2.lI$G$0$P#8(3(\
6(1(6(1!mf1#8(5/1&~o6.cN#8$l4$d1$0$0$0.~1.u9$jA$E$0$0$0.j2.lI$G$0$P#8(3(6(1(6(1!WZ1.iN$l4$d1$0$0$\
0.~1.u9$jA$E$0$0$0.j2.vW1$G$0$P#8(3(6(1(6(1!_Z1$l4$E$0$0$0.j2$d1$0$0$0.lU.nQ$jA$E$0$0$0.j2.vW1$G$\
0$P#8(3(6(1(6$G$0$P$d1$0$0$0.lU.nQ$jA$E$0$0$0.j2.lI$G$0$P#8(3(6(1(6(3(6(1!_j1(9/5&_o6#8$l4$w1$1$0\
$x2.mN$1$jA$E$0$0$0,j2H$w2$0$wB$E$0$0$0,j2H$X1$0$p2#0(3#8(6(3$G$0$P#9(3(6(1^(5(1$l4$w1$1$0$x2.mN$\
1$a1$0$1$0,jIH$jA$E$0$0$0,j2H,lIH$G$0$P#9(3(6(1#0(6^(5(1!eP.cN.iN!bk1(7/
OAI.NumberTheory.Beal.boseCost_sub_nat_le 6 t6$cS$0$WV(2/i1$vx5#1$bN#1#0(2(2/e8&lL#6#4.oA.bG(4/0&\
xX7.oA#6!jG(3/6&wX7$c7$1$0$0$Y9$1$0$wI$0$sI$0$~J$0.w9(2(2(2(3#1.jA(6.oA!XD.lA.kB!sB!xC$w1$1$0$x2.\
o2$1$jA$E$0$0$0,w1H$w2$0,c9H$E$0$0$0,k9H$X1$0,x9H#0(3#5(6(3$G$0$P#6(3(6(1^(5!qG(9/3&vX7.n1.Z2#5$l\
4$w1$1$0$x2.o2$1$jA$E$0$0$0,w1H$w2$0$wB$E$0$0$0,w1H$X1$0$p2#0(3#5(6(3$G$0$P#6(3(6(1^(5(1!m4.e2!uG\
(7/
OAI.NumberTheory.Beal.boseCost_tendsto_atTop 1 XA$F$0.~5.P(3$ZF$0$v4,PH&WX2#0(1(4^/
OAI.NumberTheory.Beal.expect_log_le 2 fH&jr1._A!WH(2/s9&Wu5.zM.YN#0.X4.WK!ZQ.gI!XM.kI.bK!pM!yQ(C/
OAI.NumberTheory.Beal.expect_pi_eval 1 m2$sG/
OAI.NumberTheory.Beal.flt_of_noCrossing 1 vH$mi9#F,~GC#A#9#8#1#0#2!tH#B(A/
OAI.NumberTheory.Beal.frob_spec 5 vZ1$pY1#A#9(2/WP$YiB.pD._K.pq1.du1!xs1(5/o1!c_1/l9$ik7.rO$lr6$h\
1#8$c5#7.aJ!xd2(6(2/wD$y_1.rU.eW2.dY2.hq2.Yo2#0.ul2(7/
OAI.NumberTheory.Beal.geom_le_boseCost 3 d6&nf9.d3!c6#5$l4$w1$1$0$x2.b4$1$jA$E$0$0$0,r1H$w2$0$wB$\
E$0$0$0,r1H$X1$0$p2#0(3#5(6(3$G$0$P#6(3(6(1^(5(1!s5(5/w4$pE$0$g1$e1$v5$fB#1(6/6&of9.d3.W7#5$l4$w1\
$1$0$x2.W2$1$jA$E$0$0$0,r1H$w2$0$wB$E$0$0$0,r1H$X1$0$p2#0(3#5(6(3$G$0$P#6(3(6(1^(5(1!v7!dB(6/
OAI.NumberTheory.Beal.soft_scale 2 eD$uQ.cC.aD#0.7.X6.yB(6/y8$uQ.rD.uD;nL8.7.y6.fB(6/
OAI.NumberTheory.Beal.tendsto_boseCost 2 WA$yU$0.N.s8$ca1(4/e8$hq2$0$r9$0$q9$0$YS(2(2.h6.z6$cW2$0\
$v4.h6.z6!dI(5(5/
OAI.NumberTheory.ExtendedRiemannHypothesis.ColdPrice.ProductFormulaAt.query 1 dL$ns3#9.e8.~H.ZI#7\
#0$x8$t5#9,mIF,rIF.ZI#0(5$km1#9#8#0(3(2(7/
OAI.NumberTheory.ExtendedRiemannHypothesis.ColdPrice.ProductFormulaAt.query_above 3 qr2&gW1.en2$s\
a1$D#L#R#K$W_1#S#O#N#L#K#J#I#A$go1.yd2.li2$fY1.yd2.li2$B.yd2.yd2$F,oEH$cq1#U#R#T#P#H#0(6$B,oEH,kH\
H$aK,Yq1H,xq1H$hP,Yq1H,xq1H#4#6#4(1(4(3(3(3^$eW1.Yq1.xq1$hP.Yq1.xq1#3#5#3(1(4(3(3#7$hP.Yq1.xq1#3#\
5#3(1(4(1(4(3$ho1.yd2.li2$fY1.yd2.li2$B.yd2.yd2$F,oEH$cq1#U#R#T#P#H#0(6$B,oEH,kHH$aK,Yq1H,xq1H$hP\
,Yq1H,xq1H#4#6#4(1(4(3(3(3^$eW1.Yq1.xq1$hP.Yq1.xq1#3#5#3(1(4(3(3#7$hP.Yq1.xq1#3#5#3(1(4(1(4(3(A$y\
e3$D#L#K$lM$W_1#S#O#N#L#K#J#I#A$go1.yd2.li2$fY1.yd2.li2$B.yd2.yd2$F,oEH$cq1#U#R#T#P#H#0(6$B,oEH,k\
HH$aK,Yq1H,xq1H$hP,Yq1H,xq1H#4#6#4(1(4(3(3(3^$eW1.Yq1.xq1$hP.Yq1.xq1#3#5#3(1(4(3(3#7$hP.Yq1.xq1#3\
#5#3(1(4(1(4(3$ho1.yd2.li2$fY1.yd2.li2$B.yd2.yd2$F,oEH$cq1#U#R#T#P#H#0(6$B,oEH,kHH$aK,Yq1H,xq1H$h\
P,Yq1H,xq1H#4#6#4(1(4(3(3(3^$eW1.Yq1.xq1$hP.Yq1.xq1#3#5#3(1(4(3(3#7$hP.Yq1.xq1#3#5#3(1(4(1(4(3(A$\
we3#S#O#N#L#K#J#I#A$go1.yd2.li2$fY1.yd2.li2$B.yd2.yd2$F,oEH$cq1#U#R#T#P#H#0(6$B,oEH,kHH$aK,Yq1H,x\
q1H$hP,Yq1H,xq1H#4#6#4(1(4(3(3(3^$eW1.Yq1.xq1$hP.Yq1.xq1#3#5#3(1(4(3(3#7$hP.Yq1.xq1#3#5#3(1(4(1(4\
(3$ho1.yd2.li2$fY1.yd2.li2$B.yd2.yd2$F,oEH$cq1#U#R#T#P#H#0(6$B,oEH,kHH$aK,Yq1H,xq1H$hP,Yq1H,xq1H#\
4#6#4(1(4(3(3(3^$eW1.Yq1.xq1$hP.Yq1.xq1#3#5#3(1(4(3(3#7$hP.Yq1.xq1#3#5#3(1(4(1(4(3(A(6#M#F.mh2(9!\
wq2.xm2!or2._h2(6/4&fW1._c2$sa1$D#J#P#I$W_1#Q#M#L#J#I#H#G#8$go1.kG.zl1$fY1.kG.zl1.bw1.dw1(4(3$ho1\
.kG.zl1$fY1.kG.zl1.bw1.dw1(4(3(A$ye3$D#J#I$lM$W_1#Q#M#L#J#I#H#G#8$go1.kG.zl1$fY1.kG.zl1.bw1.dw1(4\
(3$ho1.kG.zl1$fY1.kG.zl1.bw1.dw1(4(3(A$we3#Q#M#L#J#I#H#G#8$go1.kG.zl1$fY1.kG.zl1.bw1.dw1(4(3$ho1.\
kG.zl1$fY1.kG.zl1.bw1.dw1(4(3(A(6#K#D.wn1(9.eo1$w1.rZ2$0.rk2.Ya2.rZ2$E$0$0$0,_k2H$WN#R#N#M$mQ#R#N\
$B,kGH,vx1H#0(3(3(4$d1$0$0$0,vOH$sa1$D#K#Q#J$W_1#R#N#M#K#J#I#H#9$go1,kGH,zl1H$fY1,kGH,zl1H,bw1H,d\
w1H(4(3$ho1,kGH,zl1H$fY1,kGH,zl1H,bw1H,dw1H(4(3(A$ye3$D#K#J$lM$W_1#R#N#M#K#J#I#H#9$go1,kGH,zl1H$f\
Y1,kGH,zl1H,bw1H,dw1H(4(3$ho1,kGH,zl1H$fY1,kGH,zl1H,bw1H,dw1H(4(3(A$we3#R#N#M#K#J#I#H#9$go1,kGH,z\
l1H$fY1,kGH,zl1H,bw1H,dw1H(4(3$ho1,kGH,zl1H$fY1,kGH,zl1H,bw1H,dw1H(4(3(A(6#L#E,wn1H(9,eo1H(6(6^(5\
!tl2.Zc2!tr2.cc2!Wk2(9/6&eW1.nX2#6.sv1#2.fW2!cY2$w1.gB$0$x2.mt1.gB$E$0$0$0,oNH$WN#Q#N#M$mQ#Q#N$B,\
_9H,dBH#0(3(3(4$d1$0$0$0,vOH$sa1$D#I#O#H$W_1#P#L#K#I#H#G#F#7$go1,fDH,dUH$fY1,fDH,dUH$B,fDH,fDH$F,\
_9I$cq1#R#O#Q#M#E#0(6$B,_9I,dBI$aK,gBI,ZCI$hP,gBI,ZCI#1#3#1(1(4(3(3(3^$eW1,gBH,ZCH$hP,gBH,ZCH#0#2\
#0(1(4(3(3#4$hP,gBH,ZCH#0#2#0(1(4(1(4(3$ho1,fDH,dUH$fY1,fDH,dUH$B,fDH,fDH$F,_9I$cq1#R#O#Q#M#E#0(6\
$B,_9I,dBI$aK,gBI,ZCI$hP,gBI,ZCI#1#3#1(1(4(3(3(3^$eW1,gBH,ZCH$hP,gBH,ZCH#0#2#0(1(4(3(3#4$hP,gBH,Z\
CH#0#2#0(1(4(1(4(3(A$ye3$D#I#H$lM$W_1#P#L#K#I#H#G#F#7$go1,fDH,dUH$fY1,fDH,dUH$B,fDH,fDH$F,_9I$cq1\
#R#O#Q#M#E#0(6$B,_9I,dBI$aK,gBI,ZCI$hP,gBI,ZCI#1#3#1(1(4(3(3(3^$eW1,gBH,ZCH$hP,gBH,ZCH#0#2#0(1(4(\
3(3#4$hP,gBH,ZCH#0#2#0(1(4(1(4(3$ho1,fDH,dUH$fY1,fDH,dUH$B,fDH,fDH$F,_9I$cq1#R#O#Q#M#E#0(6$B,_9I,\
dBI$aK,gBI,ZCI$hP,gBI,ZCI#1#3#1(1(4(3(3(3^$eW1,gBH,ZCH$hP,gBH,ZCH#0#2#0(1(4(3(3#4$hP,gBH,ZCH#0#2#\
0(1(4(1(4(3(A$we3#P#L#K#I#H#G#F#7$go1,fDH,dUH$fY1,fDH,dUH$B,fDH,fDH$F,_9I$cq1#R#O#Q#M#E#0(6$B,_9I\
,dBI$aK,gBI,ZCI$hP,gBI,ZCI#1#3#1(1(4(3(3(3^$eW1,gBH,ZCH$hP,gBH,ZCH#0#2#0(1(4(3(3#4$hP,gBH,ZCH#0#2\
#0(1(4(1(4(3$ho1,fDH,dUH$fY1,fDH,dUH$B,fDH,fDH$F,_9I$cq1#R#O#Q#M#E#0(6$B,_9I,dBI$aK,gBI,ZCI$hP,gB\
I,ZCI#1#3#1(1(4(3(3(3^$eW1,gBH,ZCH$hP,gBH,ZCH#0#2#0(1(4(3(3#4$hP,gBH,ZCH#0#2#0(1(4(1(4(3(A(6#J#C.\
lf1(9.hv1(6(6^(5!yr2(8/
OAI.NumberTheory.ExtendedRiemannHypothesis.ColdPrice.height._proof_1 1 K$_T#2#1#0(3/
OAI.NumberTheory.ExtendedRiemannHypothesis.Envelope.OrbitCone.bound 2 a8&bu3.z2#1.z4!Z8#3(5/0&au3\
.z2#1!a8(3/
OAI.NumberTheory.ExtendedRiemannHypothesis.Envelope.OrbitCone.extract 7 ph2$Y1$Q.jg2._g2(2._g2$cJ\
.jg2._g2$ln9#a1#Z1#T#E#7#A#3(7(3#2(4/bC&jr2.es2.dq2.gs2!ut2.zr2!at2!lt2(7/q1&eq4.tn2.Yu2#1.hT(4/0\
&dh1.yt2.Yu2.hT!pA.tn2!kv2(6/jC$foB#N#M#G#5#H.xZ3#1#C.ia3(9/0&jr2.ka3.xZ3.na3!zb3.vZ3!bb3!lb3(7/r\
8$WD$1$t9$1$YD(2(2/
OAI.NumberTheory.ExtendedRiemannHypothesis.Envelope.OrbitCone.le 1 v5&~i1.r1.t1!u5(3/
OAI.NumberTheory.ExtendedRiemannHypothesis.Envelope.OrbitCone.le_mul 1 i6&_g5.W2#3.Y2!h6(4/
OAI.NumberTheory.ExtendedRiemannHypothesis.Envelope.OrbitCone.le_sum 1 o9&xb6.k3.p3!r5.e3!n9(5/
OAI.NumberTheory.ExtendedRiemannHypothesis.Envelope.OrbitCone.nonneg 2 h7&Yp6.l5!f7(2/3&Xp6.U!j7(\
2/
OAI.NumberTheory.ExtendedRiemannHypothesis.Envelope.Setting.av._proof_1 1 o9$wmB#6#5.q3.i4#1#0(6/
OAI.NumberTheory.ExtendedRiemannHypothesis.Envelope.Setting.av._proof_3 4 yA$nx5.s3.y3$qy2#5$c3#5\
#4(2.q3#0(4(3/g1$sA#5#4(2/b1$p4.nC!eD(2/D$i3.j4.w4!pD(3/
OAI.NumberTheory.ExtendedRiemannHypothesis.Envelope.Setting.av._proof_4 1 f5$xmB#6#5,v3F$Yo9#6#5#\
4,u3F(4,X4F$mn9#6#5#4#3(4#1#0(8/
OAI.NumberTheory.ExtendedRiemannHypothesis.Envelope.Setting.continuous_score 1 _1$tA$0$W7(2/
OAI.NumberTheory.ExtendedRiemannHypothesis.Envelope.Setting.exists_wire_tight 3 wj1&XN._h1!vj1.og\
1!hj1(4/4!_j1/N$Y1.YU.uV!fW1!sk1(4/
OAI.NumberTheory.ExtendedRiemannHypothesis.Envelope.Setting.score_tmul 5 aJ&fk7.mA.~A.kB!xG.t9.vA\
.eB!wF(8/aB.hE/G&fe3.aS.fT.nT.uT!gU(5/B&XI$w1.hL$0$x2.qL.hL$M$0$0$0,sKH$E$0$0$0,zLH$WN#G#F#E$mQ#G\
#F$B,h5H,gLH#0(3(3(4$pg5#G#F#E#D#C#A#8#6#0#2(A(6$E$0$0$0,zLH$WN#G#F#E$mQ#G#F$B,h5H,gLH#0(3(3(4$pg\
5#G#F#E#D#B#9#7#5#0#2(A(6(6^(5.gN.qN!bV.bQ!zU(6/S&fe3.xN.oP.YO.cO!_V(5/
OAI.NumberTheory.ExtendedRiemannHypothesis.Envelope.Setting.scores._proof_4 1 qh1&Xu5.zR.rd1(2/
OAI.NumberTheory.ExtendedRiemannHypothesis.Envelope.Setting.ultra_aux 1 uB$qj1.uA!tB(2/
OAI.NumberTheory.ExtendedRiemannHypothesis.Envelope.Setting.win 10 kr1&az8.tj1$G$0$P.tj1(3$_5$0$z\
9$0$pA$0._p1(2(2.tj1!dr1(4.kj1.nj1(5/2&Zz8.kj1.nj1.tj1$G$0$P.tj1(3!kr1(5/A&Yz8.vW1.Zb1.jf1!bg1.ua\
1!rr1.dZ1(7/Y3$tA$0$W7(2/w7$vF/r3$WD$1$t9$1$YD(2(2/_8$_T#O#M#1(3/iP$_T#O#M#2(3/WG&aX1.tj1!cr1.~a1\
!ys3(4/e2$pn9#I#H.sK.zK#C#A$on9#I#H#G#F#0(5#8#6#4(A/
OAI.NumberTheory.ExtendedRiemannHypothesis.Envelope.add_logSup_le 1 hC$yL.R.uA.X9.p1.e1!nB!gC#6(8/
OAI.NumberTheory.ExtendedRiemannHypothesis.Envelope.admissible_of_crude 4 u5$a_1#2#1#9(3/lC&_K.vF\
!wH.lF!tG(4/X2$sA#I#H(2/F&mr5$q2.uD#I.xD.XE#G$m1#I%1$uA#I$zL#I$yM#I$_U#I$W6#I.rD(2(2(2(2(2(3(6!hK\
.lF!zI(4/
OAI.NumberTheory.ExtendedRiemannHypothesis.Envelope.cold_shared 3 y2$a_1#3#2#5(3/i7$sg5$D#8.h2#7$\
lM.u1.s2.b2.c8#0.Z3#3!dA#1(E/t1!uB/
OAI.NumberTheory.ExtendedRiemannHypothesis.Envelope.cost._proof_2 1 X9$rZ2#B#C#A.b7#8#3#2#1#0(9/
OAI.NumberTheory.ExtendedRiemannHypothesis.Envelope.cost._proof_3 1 WA!v9/
OAI.NumberTheory.ExtendedRiemannHypothesis.Envelope.cost._proof_4 3 zC$Y1$F.j1.f8.XA(3$F$0.e8$m1$\
0%0$i2$0$WI(2(3(3$gm2.e8(1!vC(4/R$Y1$F.j1.w6.XA(3$F$0.v6$m1$0%0$i2$0$WI(2(3(3$gm2.v6(1!sD(4/a7!tK/
OAI.NumberTheory.ExtendedRiemannHypothesis.Envelope.cost._proof_5 2 rF$zS#J#H#G.zB.ZC(5/a2&o6.jE!\
vH.hE!YH(4/
OAI.NumberTheory.ExtendedRiemannHypothesis.Envelope.exists_approx 7 v~1&xU#1#0.Xy1(3/0$Y1._z1.oz1\
!g_1!v~1(4/0$xh2.tA.ay1.ey1.ux1.qM!w~1$x6.tA.ux1.ey1!iz1(4(7/a2$_T#R#Q#4(3/u1$_T#O#N#1(3/rJ$_T#R#\
Q#5(3/tX1$k2.vs3$F$0.ss3.eq3(3$Ya4$0.ss3.eq3(3!cv3(4/
OAI.NumberTheory.ExtendedRiemannHypothesis.Envelope.exists_minorant 6 xR$_T#K#E#4(3/m6$_T#L#F#4(3\
/t7$bi3.ZD$0.ve1$v4.ef1;zf1E#1#0(8/c7$goB#F#E#4#2.sb1(5/t7!Yv1/sr1!vk3/
OAI.NumberTheory.ExtendedRiemannHypothesis.Envelope.hull_map_le 1 _8&~i1.z3.Z4!z8(3/
OAI.NumberTheory.ExtendedRiemannHypothesis.Envelope.hull_map_le_mul 3 k6$xC$0$~9(2/bR&kB#I.tP.iT!\
dV.xQ.oV!yV!oX1(8/E&jB#H#B#D#8,bQF.oN;rX1F#0(8/
OAI.NumberTheory.ExtendedRiemannHypothesis.Envelope.hull_zero 3 zA$av7$ga7#3.g6#2$ha7.t7(6/8!zA/~\
2&hC.l8!~D(2/
OAI.NumberTheory.ExtendedRiemannHypothesis.Envelope.instCompactSpacePoints 2 r6#3/a4#5/
OAI.NumberTheory.ExtendedRiemannHypothesis.Envelope.le_shared 4 gC&_K.iB!yB.t9!qB(4/w1$sA#M#L(2/F\
&mr5$q2.f9#M.i9.p9#I$m1#M%1$uA#M$zL#M$yM#M$_U#M$W6#M.c9(2(2(2(2(2(3(6!cE.t9!qD(4/b6!qK/
OAI.NumberTheory.ExtendedRiemannHypothesis.Envelope.logBot_sum_le 1 m9$Y1$F.Z2.W5.o5(3$F$0.~4$m1$\
0%0$i2$0$WI(2(3(3$gm2.~4(1!i9(4/
OAI.NumberTheory.ExtendedRiemannHypothesis.Envelope.logSup_eq_bot 5 Z7!Y7/f3$_y2.W1.y7.g8.b7!iA(5\
/0$x1.d7.i7!q7!jA(4/c3$Y1$F.W1.WC.k1(3$F$0.~B.h7(3$gm2.~B(1!nD(4/L$_y2.W1.y7.g8.YB!gE(5/
OAI.NumberTheory.ExtendedRiemannHypothesis.Envelope.logSup_smul 4 aB$zS#7#5#4#2.c6(5/f2$yL.V.fB.y\
5.u2.a4!qC!jD.s5(8/2!mD/0!nD/
OAI.NumberTheory.ExtendedRiemannHypothesis.Envelope.logSup_tmul 2 f9$zS#9#6#5.n5.t5(5/y8$zS#A#7#6\
.pE.lE(5/
OAI.NumberTheory.ExtendedRiemannHypothesis.Envelope.single_mem_offers 2 m5!f5/a1&S$w1$s7$0$x2.f3$\
s7,VH^(5.V!k6(3/
OAI.NumberTheory.ExtendedRiemannHypothesis.Envelope.split 4 sF$hX1$0$x2$v4$wT(4/L!tF/m2$~T.n3.WE.\
kH.f4.v3!dI!tI.uA(8/jA$yL.n3.tJ.xM.f4.v3!XI#0.xN(8/
OAI.NumberTheory.ExtendedRiemannHypothesis.FlexPrice.Crude.fold_of_shared 2 ~J$_T#7#5#0(3/qe1$yL.\
Y2.vt1.Zo1.z8.g2!~x1!py1.un1(8/
OAI.NumberTheory.ExtendedRiemannHypothesis.FlexPrice.continuous_val 1 v3$twB.e1.m1.p2.i2(4/
OAI.NumberTheory.ExtendedRiemannHypothesis.FlexPrice.extract_pull 13 ho1$rB#V.pn1.em1.wn1.gm1.vm1\
.we1!Wo1(8/8&g6#V#U$u5#V.pn1.wn1.vm1.we1(5.xm1!ho1(5/z4&_K.er1!at1.Wr1!bs1(4/X2$sA#Q#P(2/F&mr5$q2\
.dq1#Q.gq1.mq1#O$m1#Q%1$uA#Q$zL#Q$yM#Q$_U#Q$W6#Q.zQ(2(2(2(2(2(3(6!rv1.Wr1!du1(4/jP&qf9#V#U.rm2.an\
2!mo2(5/m4&rf9#V#U.rm2!zt2.an2!bq2(6/3&pf9#U#T.mi2.ij2!el2.rj2.Zk2!bu2(8/ZB$wh2#Y1.fg1#4#3#4.fv2$\
_6#Y1#4(2!fZ3(8/0$_J.zy2.zy2#Z1^#B.ie2.gv2!hZ3(6/b9&uf9#W1#V.xa3.ib3!we3.zd3!mi3(7/i5&vf9#W1#V.xa\
3.ib3!bj3.zd3!un3(7/4&tf9#V#U.rZ3.xb3!wc3.rm2.an2!Yo3(8/
OAI.NumberTheory.ExtendedRiemannHypothesis.FlexPrice.isClosedEmbedding_pointwise 2 sB$k2.cA,ZAF$h\
z5.r8#2#1,ZAF(4$vZ6#8,WAF(2(4/o1$k2.oC,lCF$hz5.r8#2#1,lCF(4$vZ6#8,iCF(2(4/
OAI.NumberTheory.ExtendedRiemannHypothesis.FlexPrice.isEmbedding_pointwise 1 q2$lyA.U.c1.X2.d2(4/
OAI.NumberTheory.ExtendedRiemannHypothesis.FlexPrice.le_block_of_shared 2 yG,wQD/hL$yL.z1.bV.ya1.\
wA.b2!pb1!dc1.iU(8/
OAI.NumberTheory.ExtendedRiemannHypothesis.FlexPrice.onSites._proof_1 1 Z8!y7/
OAI.NumberTheory.ExtendedRiemannHypothesis.FlexPrice.real_tmul 2 m6!l6/w7!aE/
OAI.NumberTheory.ExtendedRiemannHypothesis.FlexPrice.sum_pull 2 sg1&wo7#K#J.yX1.uc1!Yd1.uQ.hf1!qg\
1.iY1!le1!eg1(B/2$yz3#K#J#I#H#G#G!sW1#M#F#C#C!~W1.vQ.oJ!ug1(F/
OAI.NumberTheory.ExtendedRiemannHypothesis.FlexPrice.val_const 2 i7&YW2#9#7#2(3/a4!gB/
OAI.NumberTheory.ExtendedRiemannHypothesis.FlexPrice.val_contract_le 2 jG&yC#E#B.ZC.jD!~F.zC!iG(7\
/B&Yk2#C#9.o5.b7!Z8.y8!j9.p3!mG(9/
OAI.NumberTheory.ExtendedRiemannHypothesis.FlexPrice.val_delta 5 eE$sA#A#8(2/U&qx2.~A$q2.X9#A.a9.\
g9#7$m1#A%1$uA#A$zL#A$yM#A$_U#A$W6#A._8(2(2(2(2(2(3(6!uE.qA!tD(5/z1&rx2$q2.X9#A.a9.g9#7$m1#A%0$i2\
#A$u2#A$zD#A._8(2(2(2(3(6!tG$q2.X9#A.a9.g9#7$m1#A%1$uA#A$zL#A$yM#A$_U#A$W6#A._8(2(2(2(2(2(3(6!fE.\
~A!uE.qA!lG(8/c4$sG/K&0$l4$m1$0%1$uA$0$Yw1(2(3(1$yW1.oI!_L(4/
OAI.NumberTheory.ExtendedRiemannHypothesis.FlexPrice.val_le_of_pull 1 e8$sA#E#B(2/
OAI.NumberTheory.ExtendedRiemannHypothesis.FlexPrice.val_le_of_pull_mul 1 eO$uX1#L,tNF.kL.iK.oL(5/
OAI.NumberTheory.ExtendedRiemannHypothesis.FlexPrice.val_le_of_push 4 ZD&_K$q2.e8#H.h8.o8#D.ZI(6!\
rC.WA!oB(4/Y2$sA#H#E(2/G&mr5$q2.e8#H.h8.o8#D$m1#H%1$uA#H$zL#H$yM#H$_U#H$W6#H.b8(2(2(2(2(2(3(6!dF.\
WA!uD(4/g8$uX1#I,oNF.nK.~K.iK(5/
OAI.NumberTheory.ExtendedRiemannHypothesis.FlexPrice.val_one 5 o5$sA#8#6(2/g5&YW2#A#8.lA(3/h5!eG/\
y3&yX7._C!bK(2/A!eK/
OAI.NumberTheory.ExtendedRiemannHypothesis.FlexPrice.val_pure 5 ZB&lB#D#B.k7!tA(4/aB$xM#D$0.l6$g1\
$e1#A.fI.k7(8/Y1$sA#D#B(2/X3&nB.l9.~K$_5$0.vK.l9$mA$0$v4.l9.v7!pP(5(4.l7!p2$Y1$V$0$l2$0.r8(2$m1$0\
%0$i2$0$u2$0.ZO(2(2(3.~K(4$V$0$l2$0.r8(2$m1$0%0$i2$0$u2$0.ZO(2(2(3.l9(4$p5$0.vK$e1.cP.l9(5!pP(4(6\
/0&mB.vJ$q2.Y7#D.b7.h7#A$G#D$t4#D$l5#D$m5#D$d6#D.vM(2(2(2(2.k9(3(6.l7!eM.~K!oN!jQ(7/
OAI.NumberTheory.ExtendedRiemannHypothesis.FlexPrice.val_tpow 1 q7!h7/
OAI.NumberTheory.ExtendedRiemannHypothesis.FlexPrice.wire_triangle 8 j5!i5/q6$x6.a4.g8.i4$_z3#9#B\
.q1#A#8#7!W2.d2.e3;yBE(A(4/N$x6.a4.fC.w5$_z3#9#B.q1#A#8#7!W2.s3.e3;yBE(A(4/2$x6.a4.iC.y5$_z3#9#B.\
q1#A#8#7!W2.y3.e3;yBE(A(4/0$rE.a4.t5.w5.fC.y5.iC!wC!zC(8/e3$x6.a4.e9.jC$rg5#9#B#A#8#7.q1.q1!W2!W2\
.s3.y3.e3.e3(D(4/jB$sA#B#A(2/yF$uX1#E.wh1.mc1.ge1.nd1(5/
OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Converges.real 2 xG&ZW2.pB!aE.jF!pG.rE!hG(6/~2!w\
J/
OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Height.exists_of_heightObstruction 20 ~D&yi2.vC.\
nA!hD!_D(4/s1$po9#C$D#B#9#0(5/0&kk1.hE.ZE!YF!sF(4/di1$lh2/Z5!YX2/y8$qj2.i~1.l~1$0.s~1.x~1.wX2.nf2\
(7/t1&bk2._g2.ah2#7(3/2&ak2$G$0$P._V(3$Y1$V$0.Zd2$m1$0%0$i2$0$u2$0.sa4(2(2(3$G$0$t4$0$l5$0$m5$0$d\
6$0.nX2(2(2(2(2._V(3(4$V$0.Zd2$m1$0%0$i2$0$u2$0.sa4(2(2(3._V(4$p5$0.nX2$e1.vc2._V(5#2(4.kY2!vh2(4\
/0&Zk2$w1.n_1$0.wX2.z~1.n_1$E$0$0$0,gUH$E$0$0$0,fY2H$WN#V#U#T$sZ2#V#U#T#7#0(5(4#2#0(1(6$G$0$P,_VH\
(3(6^(5.of2$G$0$P._V(3!tb2.iW2!lb2!xh2(7/R#3/0&A#B#A$G$0$P._V(3$Y1$V$0.Zd2$m1$0%0$i2$0$u2$0.sa4(2\
(2(3$G$0$t4$0$l5$0$m5$0$d6$0.nX2(2(2(2(2._V(3(4$V$0.Zd2$m1$0%0$i2$0$u2$0.sa4(2(2(3._V(4$p5$0.nX2$\
e1.vc2._V(5!ui2(4(4/fA&y8/o2$bW2$0.ev2._V.xr2;nv2E(5/9&P.tt2.zr2!uv2(3/1&_2.vr2.Zs2!bt2.zr2!Xw2(5\
/vS!xs3/XH!zd4/z1&dk2.h_3._V.j_3.ic4#N!wf4.t_3#G$G$0$P._V(3$_5$0.nX2._V!sb4(4(A/1&ck2.h_3._V.j_3.\
t_3#N$G$0$P._V(3!yf4(7/o8&ek2.dl4.zl4!om4.fl4!bo4(5/
OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Joint.Splits.joint 27 WA$lp1#N#0(2/m1$lp1#O#0(2/\
s6&~g5.tB#M(2/s5&gh1#Q!_N(2/c3$jn1$0$x2$e1$wT(4/h7&Wh5.wU.yU.~U.XV.cV#3!mY1(7/sC&v8#i1.vf1!Zl1(3/\
h1$qM$0.aP.Wg1.vf1!Yl1(5/q2$uj2#k1.~e1.cf1#1#U#0#2#P(8/2$uj2#k1.~e1.cf1#1#U#0#2#O(8/2$uj2#k1.~e1.\
cf1#1#U#0#2#N(8/q7$uj2#l1.pq1.wq1#2#V#0#3#Q(8/2$uj2#l1.pq1.wq1#2#V#0#3#O(8/8$uj2#l1.pq1.wq1#2#V#0\
#3#P(8/e2$q6.vy1$Wx1.ry1.uy1#0#1(4(2/4$kA.fy1!xz1(2/mP&Zh5#M#L#q1!ps2(4/9&Yh5#q1.Yh2.gh2!qs2#M!mt\
2.kg2.qg2!nj2.og2(A/5&Xh5.Xd2.ud2#8#2#p1.bd2.fd2#L!yt2(9/l5&hu4#s1!lz2(2/zA&bh5#u1#T.pW3.kx2#H(5/\
t7&dh5.te3.gW3.kx2.YX3.xy2#Q#2.Zm3(8/J&ch5#Q#P#u1!vm3.wW3.gW3.kx2.YX3!cm3(9/7&ah5#Q#P#u1.pW3.kx2!\
ke3.aW3.wW3!eZ3.gW3.YX3!wm3(C/_7&eh5.pW3.kx2#H.Wt3.gW3#Q!qu3(7/w9&fh5.qt3._u2.Za3#R#0.Yv3.hg3!qw3\
.ox2.Yb1!sY4(B/L&Xh5.Xd2.ud2#8#2#p1.bd2.fd2#L!lZ4(9/
OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Joint.anticommutator 1 Zl1$uU#9.fj1.rj1.ij1.Yi1.\
ei1.ji1!jk1(8/
OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Joint.cut 1 l~2$rB#O.zz2.Xx2.m_2.wx2.my2.qy2!s_2\
(8/
OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Joint.exists_level 12 o9$k2.c7.l7!q7$hj1#4(1(4/h\
E&hW1#8.vC#7.a4.zC.YD!tN(7/Y5&iW1$Y6$0$t8$W5#A(4#B.iR#9#A$YU$0$t8$W5#A(4(6/t3&lW1.cT.iR!cV.nQ.ym1\
!jW1$yW1#B(8/z1&kW1.hT.hW1.qQ$_P$0.rV(2#A(5/H&jW1#B.cT.nQ#A.hT.qQ!eZ1!tY1.iR!vW1(A/P$c6.rZ1.uZ1$b\
t1.cN#5(2#3(4/g6&mW1$Y6$0$t8$W5#D(4#E.qd1#C#D$zV$0$W5$4.wS#D(5(6/bC&oW1#E.qd1.no1#D.Wq1.sj1!ps1.~\
o1!sp1(9/7&nW1#E.qd1#D.pd1!ss1(5/rJ&pW1#I.Xd2.cd2#H.kf2!mg2(6/r4&qW1#I.eh2.cd2#H.xi2!Zl2(6/
OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Joint.move_wire 4 gH$xe3#L#K.Z6.o5#I!mB!XA#H#G#F\
.qB.x6#1(D/L$xe3#L#K.Z6.o5#I!mB!XA#H#G#F.yC.x6#1(D/f3&hx7.lK.zA.XB!dL.kC._C!sK.dA.jA!YI(A/jF&ix7.\
nZ1.fY1.nP.xP#0.yW1.YP.aQ!qa1.xO!ha1!gZ1(C/
OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Model.av_of_tendsto 4 tF$zS.sC.yC.jD.mD.pD(5/g9$\
sA.yC.XM(2/d6$iH/qF$tA$0$W7(2/
OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Model.flexPriceOfTendsto._proof_1 1 aH&fP.sF.xF!\
ZH$q2.wE.kE.zE.ZF.bF.oG(6!sG(5/
OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Model.flexPriceOfTendsto._proof_2 2 eL$sA#M#L(2/\
D!oL/
OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Model.flexPriceOfTendsto._proof_3 1 fY1!YY1/
OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Model.flexPriceOfTendsto._proof_4 1 bf1$x6.x4.mY\
1.kc1$rE.x4.w9.iY1.ic1.lY1.lY1!_e1$_6.x4.lY1(2(8(4/
OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Model.kernel 2 zC$utB#J.zA#3(3/ZJ$yL.b4.YL.cM.kK\
.j4!mV#0.qK(8/
OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Model.price_limit 1 X7$sh6$0.t5#D.l6.j5.g5!u6(7/
OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Model.price_limit_of_tendsto 1 pB&fW2.k8(1/
OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Model.track_of_stable 1 v8$sh6$0.c8#B.e8#8.x7!7(\
7/
OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Model.transfer 3 l7!k7/pP$dt3#C.yS#9.zT.nV.tU#0(\
7/9!aX1/
OAI.NumberTheory.ExtendedRiemannHypothesis.Price.archEu_neg 2 q9$st2#5.k1.Z5.b5(4/2&r5$q2.i6#5.c3\
.o6#2$w2#5.q1.b5(3(6.c5!q9(3/
OAI.NumberTheory.ExtendedRiemannHypothesis.Price.archEu_pos 3 mA$cS$0$WV(2/Y2&Zd1.oC(1/_2$sW4.p7!\
nF(2/
OAI.NumberTheory.ExtendedRiemannHypothesis.Price.archEu_sum_le 1 t8$kF#9$3.l3.p1(4/
OAI.NumberTheory.ExtendedRiemannHypothesis.Price.archEu_tpow 1 i5&w7.f1._3!g4.m4!u4.~1!X5(7/
OAI.NumberTheory.ExtendedRiemannHypothesis.Price.arch_map 1 iB&_2.x2.j6!g7.X3!hB(5/
OAI.NumberTheory.ExtendedRiemannHypothesis.Price.arch_tmul 2 oF&zX7.aB.tA.zA!gE.jA(5/4&XI.~6.Y6.g\
6!i9.w5!sF(6/
OAI.NumberTheory.ExtendedRiemannHypothesis.Price.continuous_real_map 6 oB&L.W8.oB(2/d6$tA$0$W7(2/\
c6&pA.kN!_N.aG(3/5&oA.kN.aG!XO(3/9&0$w1#A$0$x2.q8#A,kMH^(5!mO.zL!gO(4/B$si2.x5$0.qL.u2.jL#0#1.kM!\
nO(9/
OAI.NumberTheory.ExtendedRiemannHypothesis.Price.convexOn_real 10 od1!nd1/k4!Wi1/kO&sW1.XX1#7(2/b\
1&uW1.xX1!iv1#7(3/p1&vW1.qZ1$n8$0.qc2$m1$2%1$ld1%1(1(3(3!Yd2.du1#7(5/i3&tW1#7.xX1!sb2.qZ1!gd2(5/o\
5&wW1#7.xX1(2/c1&yW1.qZ1$n8$0.qc2$m1$2%1$ld1%1(1(3(3!Yd2.du1#7(5/i3&xW1.xX1!du1#7!sb2.qZ1!nn2(6/j\
6&zW1#4#3#0(3/
OAI.NumberTheory.ExtendedRiemannHypothesis.Price.direct_tags 5 kP$uX1#T,yOF.bK.uM.kK(5/n3$uX1#T,y\
OF.vQ.jR.zQ(5/X5$rg5#M#L#H#F.u8#K#J#E#D#A#5.j6.Z8(D/t1$zz3#M#L#J#H#F.u8#D#8#5.vZ1(A/Q!ia1/
OAI.NumberTheory.ExtendedRiemannHypothesis.Price.exists_term_real 2 kK$Y1$F.p8.uG.ZI(3$F.sF.tG.aJ\
(3$rZ2#J#I#F#D.nF#H#C#9.tG(9#0(4/W6!kQ/
OAI.NumberTheory.ExtendedRiemannHypothesis.Price.move_leg_left 3 zH&oD.kE!oG.v7.z7!yH(5/a6!XO/m8&\
m5.eK.lK.~K.ZL!oW1(5/
OAI.NumberTheory.ExtendedRiemannHypothesis.Price.move_on 3 YD$lp1#I#1(2/e4&X7.YE!dG.rA!YH(4/mL&cW\
A.nY1.wY1!~Y1.ZQ$Y6$0$t8$W5$d1$0$0$0.q4.zP.dV(6(4!uV.gR.cS.kS.oS!ZU!hY1!uc1(D/
OAI.NumberTheory.ExtendedRiemannHypothesis.Price.move_one 3 iH&oD.zD!XG.d5.s5!hH(5/Xn1$xe3#a1#Y1.\
gv1#X1#W1!jw1#V#U#T#S.vw1#6#P(D/v1$xe3#a1#Y1.gv1#X1#W1!jw1#V#U#T#S.xx1#6#P(D/
OAI.NumberTheory.ExtendedRiemannHypothesis.Price.real_between 8 vE&aW2.lA!uB.j8!kB#3.s8!~D.n8!XD(\
9/XH&8/a3&bW2.xF(1/pH$rX2#N.vb1(2/1$bm7#N#J.lj1.bj1$k2$t5#N.df1.Wq1.lj1.bj1(5.pu1$kgB#N.vb1.bj1(3\
!lp1(4(5/n1&v8#8.ir1!bs1(3/g1$qM$0.Y9.~j1.jk1!as1(5/s3$Y1.tu1.su1$cJ.pu1.su1!nw1(3!Xx1(4/
OAI.NumberTheory.ExtendedRiemannHypothesis.Price.real_on_comap 1 b8&wz1.d4.m3!Z8.j2!o7(5/
OAI.NumberTheory.ExtendedRiemannHypothesis.Price.val_add_le 3 iE&du3#C#B#A.r7.yB.kC!hE(7/x6&eu3$m\
c1$v6$M$1$1$1.iB$M$1$1$1.iB.a6._5(6._5(6(1$kS$M$1$1$1.iB$M$1$1$1.iB.a6._5(6._5(6(1(2!dL(2/XB$mN.i\
2.yT.lU.sU(4/
OAI.NumberTheory.ExtendedRiemannHypothesis.Price.val_label_soft 2 zG$zz3#H#G#F#D#B.p7#A#5#7.yG(A/\
B!WH/
OAI.NumberTheory.ExtendedRiemannHypothesis.Price.val_le_of_entry_le 1 ZJ$uX1#I,qIF.eH.gH._C(5/
OAI.NumberTheory.ExtendedRiemannHypothesis.Price.val_shared_soft 2 pI$sA#E#C(2/6!sI/
OAI.NumberTheory.ExtendedRiemannHypothesis.Price.val_sum_le_soft 2 tg1$uX1#K,dg1F.md1.xe1.rd1(5/e\
5$yz3#H#G#D#B.c9.c9!jV#F#A#7#7!sV.WP.bA!~l1(F/
OAI.NumberTheory.ExtendedRiemannHypothesis.Price.val_translation 3 X9$Y1$F.g1._5.i6(3$F.Z7#2.t7(3\
$rZ2$D#9#7#5.q5#8#6.y5#2(9#0(4/F$Y1$F.g1.X6.i6(3$F.Z7#2.t7(3$rZ2$D#9#7#5.q5#8#6#3#2(9#0(4/f4$k2.w\
B$F$0.gA.uB(3$Ya4$0.gA.uB(3!rD(4/
OAI.NumberTheory.ExtendedRiemannHypothesis.Price.val_wire_soft 5 WK$rB#E.aH.oH.dH.wH._B.jC!uI(8/z\
1$rB#C.XF.z8.ZF.vC.z9.cA!rL(8/dD$p4.kW1$ya2#B#4.hW1(3(2/zA$wV.mb1.mb1,z8H^$_6#D#6(2(3/u3$wV.Zn1.Z\
n1,z8H^$_6#D#5(2(3/
OAI.NumberTheory.ExtendedRiemannHypothesis.View.comap._proof_1 1 r2$pr4#3#4,HE$un9#5#4#2#0(4#1(5/
OAI.NumberTheory.ExtendedRiemannHypothesis.View.comap_encode 1 W5$i3.i2.n2!u4(3/
OAI.NumberTheory.ExtendedRiemannHypothesis.View.copies_empty 2 l5$qI.z3.z3,z4H^$lp1#6#2(2(3/E$i3.\
Z2.t2!m5(3/
OAI.NumberTheory.ExtendedRiemannHypothesis.View.copy_const 1 a5$i3.w1.k2!s4(3/
OAI.NumberTheory.ExtendedRiemannHypothesis.View.instOrderBot._proof_2 1 L$yh6#1(1/
OAI.NumberTheory.ExtendedRiemannHypothesis.View.join_eq_sup 1 c6$wV.k4.k4,_2H^$x8.k4$gqB#6#5#0(3(\
2(3/
OAI.NumberTheory.ExtendedRiemannHypothesis.View.layout._proof_1 1 i2$ZnA.C,g1F.C#0#1(1^(3/
OAI.NumberTheory.ExtendedRiemannHypothesis.View.map_bot 2 k7$pb4#6#6$F#6#4#0(1#3(3^(2/D$i3.r2.f3!\
l7(3/
OAI.NumberTheory.ExtendedRiemannHypothesis.View.map_id 1 o3$i3.b1.g1!g3(3/
OAI.NumberTheory.ExtendedRiemannHypothesis.View.pure_const 1 YB!XB/
OAI.NumberTheory.ExtendedRiemannHypothesis.View.pure_eq 4 ~L$rB#F.mK.mJ.tK.oJ.j4.w4!zK(8/8!~L/u8!\
WV/L$rB#C.zP._R.qT.XS.sB.vC!kV(8/
OAI.NumberTheory.ExtendedRiemannHypothesis.View.rel_finset_sup 4 x6!p6/g1$qI.s3.s3,q7H^$mt4#6#0(2\
(3/y6!vE/u1$zkB#9.rA#3#2.vG(5/
OAI.NumberTheory.ExtendedRiemannHypothesis.continuous_logBot 1 Z2$Yd1#0(1/
OAI.NumberTheory.ExtendedRiemannHypothesis.continuous_soft 2 ZC$uQ.q9.t9;lB8.k1.v9.dA(6/X2$tA$0$W\
7(2/
OAI.NumberTheory.ExtendedRiemannHypothesis.expBot_soft 1 t7!Y5/
OAI.NumberTheory.ExtendedRiemannHypothesis.expBot_strictMono 2 s2$qI.k1.k1,v1H^$aa4$0.L.a1(3(3/b3\
$qI.y4.y4,e5H^$aa4$0.L.W3(3(3/
OAI.NumberTheory.ExtendedRiemannHypothesis.instContinuousAddWithBotReal_oAI 2 j5$wW3.3.3$0.I.I.F$\
vg5$ug5(8/E$xW3.3.3$0.I.I.F$vg5$ug5(8/
OAI.NumberTheory.ExtendedRiemannHypothesis.le_soft 4 n8&5.Z6.n8(2/_3&~2.y8.WA!YB.w8!lC(5/0$x1.z8.\
e6!h9!mC(4/0$x1.e6.Z2!o8!nC(4/
OAI.NumberTheory.ExtendedRiemannHypothesis.logBot_eq_bot 1 n3!j3/
OAI.NumberTheory.ExtendedRiemannHypothesis.logBot_mul 4 l4$Y1$F.4.z1.i2(3,l8F$gm2.y1(1!h4(4/o2$Y1\
$F.4.w5.i2(3.l8$gm2.v5(1!~6(4/m4$q6.o9$rf4$0.i9.e3!lA#3#2#1#0(8(2/c1$rE.4.V.y5._7.~1.X8$yg5#3#1(2\
$yg5#2#0(2(8/
OAI.NumberTheory.ExtendedRiemannHypothesis.logBot_one 1 s3$sG/
OAI.NumberTheory.ExtendedRiemannHypothesis.logBot_prod 1 w9#1/
OAI.NumberTheory.ExtendedRiemannHypothesis.scaleBot_add 1 _6$wb1#4#1#0(3/
OAI.NumberTheory.ExtendedRiemannHypothesis.scaleBot_injective 1 o1$qw4$0$~6$nW4#1#0(5/
OAI.NumberTheory.ExtendedRiemannHypothesis.scaleBot_mono 1 ~6$qI.n5.n5,_5H^$_~A$0.j5#0(3(3/
OAI.NumberTheory.ExtendedRiemannHypothesis.scaleBot_sum 1 _8#1/
OAI.NumberTheory.ExtendedRiemannHypothesis.soft_add_const 4 s9$x6.7.~6.e7$Xl7.7.7#5.i6.w6.f4#2.u3\
.b4.b7!b9$t~A$0$uj1#1(3(C(4/yA&fk2.yE.cE.yJ!gK.vF!rI.rB!tH.aE!lF(A/0&un1.yC.bF.cE!qE.rB!pK(6/1&_2\
.aB.rB!pC.cB!rK(5/
OAI.NumberTheory.ExtendedRiemannHypothesis.soft_const 1 ~P&tx2.vE.qN.iG!kO.yH.bJ!pJ!vM(8/
OAI.NumberTheory.ExtendedRiemannHypothesis.soft_eq_bot 2 l7$wV.c4.c4,X3H^$x8.c4$zy2#5#4#0(3(2(3/A\
$i3.w1.~1!o7(3/
OAI.NumberTheory.ExtendedRiemannHypothesis.soft_equiv 1 qE&zb1.lB.fD!cE.~B!oE.jB!xC(7/
OAI.NumberTheory.ExtendedRiemannHypothesis.soft_fiberwise 1 i8!Z8/
OAI.NumberTheory.ExtendedRiemannHypothesis.soft_mono 5 dA&5.v7.dA(2/b5&jS.zE#7$zK$0.p7#7(3#6(4/9&\
us1.oA.XD!wD.mA.sB!uC!rF(7/0$x1.pA._7!XB!tF(4/0$x1._7.g2!eA!uF(4/
OAI.NumberTheory.ExtendedRiemannHypothesis.soft_sigma 4 zC$wg5.t2.y2#2#0#1(5/T$zn9#6#5#2#0.n3(5/v\
1$xg5.fF.hF#4#2.qF(5/F&sn3$up7.t2$0$x2$bt7.t2$tnA#6.s2#3#5(4(2.aB(5.uB!aG.oA!zC.qA.fD!xD!uF(9/
OAI.NumberTheory.ExtendedRiemannHypothesis.sum_soft 4 aP$vs7.K.qM.Y4.l4#0.yM.wM(7/8!aP/o8$xg5.s6.\
u6#4#2.x6(5/b1$wg5.a3.g3#2#0.u3(5/
OAI.NumberTheory.ExtendedRiemannHypothesis.tpi_ne_zero 1 i8$sA#8#7(2/
OAI.NumberTheory.ExtendedRiemannHypothesis.trivAV_le_one 2 b5&bB.k3!p4(2/V&cB.k3!s5(2/
OAI.NumberTheory.ExtendedRiemannHypothesis.trivAV_ultra 3 r7&dq9#4#3#2#0#1(5/z2&_6.z4.X5!s7.Y5$eM\
$0$4.~4.X5(4(5/m1&eq9.~4!wB.z4!eB.Y5!YC(6/
OAI.NumberTheory.Transcendence.Arith.Emb.card_fiber_comp 2 yK$nsB#C#B#9#8#5#4(6/J&lY1.~G.~I!iJ.xG\
!dL.iG!ZI(7/
OAI.NumberTheory.Transcendence.Arith.Emb.card_place_fiber 1 w8&ZK.Y7.e6!v8.Z6.Y8!d8!k8(7/
OAI.NumberTheory.Transcendence.Arith.Emb.exists_comp_eq 2 cB$lsB#E#D#B#A#2(5/r1$msB#E#C#B#9#1(5/
OAI.NumberTheory.Transcendence.Arith.Emb.expect_comp 8 WC$sG/W4$pE$0$g1$e1$v5$fB.wA(6/jD#2#1(1/ZA\
$~p2#D#A(2/W3$re6$h1#D$c5.oc1.uX1(5/n2$se6#D#C#A.uc1#1(5/s3&od3.rb1.xX1.rU.Yk1.XW1(5/7&nd3.aM.jM!\
aN.xA.gC!wJ.rU.iW1.dV!pV!zT.aD!Xn1(D/
OAI.NumberTheory.Transcendence.Arith.Emb.expect_place 8 W3$iH/iT&Zy1.iL!ZV.XM(3/cB&iu3.ch1.jf1#0.\
jg1!mh1.ne1!Zh1(7/y2&ju3.qY1.ej1.zO!ck1.lf1.sY1!Xj1(7/2&hu3.pe1.zO.qY1.sY1!ok1.mb1.xb1!xd1!bf1(9/\
A&gu3.eF.yD.XI!ZJ.n5!zk1.n6!~G(8/0&fu3.n6$G$0$P.jC(3.n5!~k1(4/2&q_1.w3.n6$G$0$P.a7(3!_8.n5!Yl1(6/
OAI.NumberTheory.Transcendence.Arith.Emb.place_comap 1 _O&eW5.ZI.rN!eO.zN!rO.cH!uM(7/
OAI.NumberTheory.Transcendence.Arith.FinPlace.aboveEquiv._proof_3 1 X4$Xo9#6#5#4#3#2#1#0(7/
OAI.NumberTheory.Transcendence.Arith.FinPlace.abv._proof_1 2 l6$go3#5$0.f1$g1$e1._1#1#0(8/d1&hI.X\
4.p3.t3!m7(4/
OAI.NumberTheory.Transcendence.Arith.FinPlace.abv_comap 3 s3$_y1#7#4(2/nB$WX4#B#A.n8.q8#5#1#0(7/r\
4!zJ/
OAI.NumberTheory.Transcendence.Arith.FinPlace.abv_eq_of_equiv 3 kF$Y1$o8#A.pB.eE(3$i7$1.oB.mC(3$Y\
l2#A.hB!~E.oB(4!jF(4/a3&fq9.uG.aI#4.rF!lI.uB!lG.sB!WI(9/v5!aO/
OAI.NumberTheory.Transcendence.Arith.FinPlace.abv_eq_one_iff 1 m8$cB.e2.x3.e2&dWA,z1H#0(2^.x3$~e1\
$0$e1,z1H,d2H&zK,z1H;d8H(2&kx7,z1H#0(2(6^(4/
OAI.NumberTheory.Transcendence.Arith.FinPlace.abv_eq_step 2 v4$oj1/y8$Y1$i7.m3$xn4.Y5#5.b5.h5.c6#\
1(6$m1.m3%0$i2.m3$u2.m3$p6.m3$y5.m3$vU.m3$gj8.m3.w4(2(2(2(2(2(2(3(3$o8#5#1$Y3#5%0$u3#5$a6#5$i9#5$\
A#5.X5(2(2(2(2(3(3$g~A#5.W5.m3.w4!WD.c6#1(7#0(4/
OAI.NumberTheory.Transcendence.Arith.FinPlace.abv_eq_step_zpow_iff 2 Y4$ka1/W7$ae2.s2$0.z5!uA.n5.\
r5.m2!k9(8/
OAI.NumberTheory.Transcendence.Arith.FinPlace.abv_eq_val 4 d4$ka1/l3$nQ.l2!s7(2/YH$bo3$0$iI.mA;nO\
C(4/yD.gJ/
OAI.NumberTheory.Transcendence.Arith.FinPlace.abv_le_iff 2 v3$ka1/o7!bB/
OAI.NumberTheory.Transcendence.Arith.FinPlace.abv_le_one 1 c4$ka1/
OAI.NumberTheory.Transcendence.Arith.FinPlace.abv_le_one_iff 3 l4$ka1/w3$pY1#4#3(2/f2$vv5#4.u2.h2\
.m4.s5(5/
OAI.NumberTheory.Transcendence.Arith.FinPlace.abv_le_step_zpow_iff 2 l4$oj1/f7!oB/
OAI.NumberTheory.Transcendence.Arith.FinPlace.abv_lt_one_iff 2 s8$nQ.W5!r8(2/i4$fv2#4#3#2(3/
OAI.NumberTheory.Transcendence.Arith.FinPlace.abv_of_span_eq_pow 5 m9$d_2.r3.~3.q5.k4#0!e9(6/u8$k\
a1/b2!kK/ZA!oU/1&b7.rF.nC!qG.yA!qU(5/
OAI.NumberTheory.Transcendence.Arith.FinPlace.abv_of_span_eq_pow_ne 2 cC$x1.m7.v5$XH.l7.u5!a8(3!b\
C(4/0$Y1.q4.v5!m6!cC(4/
OAI.NumberTheory.Transcendence.Arith.FinPlace.abv_pow_deg 1 t2$nQ.v1!s2(2/
OAI.NumberTheory.Transcendence.Arith.FinPlace.abv_resPrime 1 s4$ka1/
OAI.NumberTheory.Transcendence.Arith.FinPlace.abv_resPrime_lt_one 2 c9$sG/D$Y1$V$0.c6.X8$X1$0.v7.\
q2(3(4.~5$zc3$0.u7$e1!s8$oH!c9.q2(7!p9(4/
OAI.NumberTheory.Transcendence.Arith.FinPlace.e_pos 3 yD$Y1$o8.H.w2.tC(3$i7$1.v2.kB(3$Yl2.H.g2!jD\
.v2(4!xD(4/1!zD/0!_D/
OAI.NumberTheory.Transcendence.Arith.FinPlace.eq_of_equiv 1 Z7$pY1#6#5(2/
OAI.NumberTheory.Transcendence.Arith.FinPlace.exists_common_principal_pow 10 o5$Y_3#6#5#4(3/v4$Y_\
3#5#4#3(3/i1$rX5$2.V$dB$bU.V.gB(2$xj6.V.gB(2$td5#4#3#2(3(6/x~1&pd3.xe2.ra2._Z2!sg2#K!ph2(6/v1$Y1$\
i7$1.ra2.b7(3$gk7$kw4.~o1.dp1$v~7.~o1.ap1(2.qa2(4(1$o~7.~o1.ap1!hZ2!xZ2.qa2(5$bZA.~o1.ap1$ig9#N#M\
#L(3.qa2#8(5(4/aA&rd3#C.bt2#B.kq2.jr2!Zs2!kt2(7/w3&qd3.kq2.jr2!Zs2.hs2!vt2.oq2!st2(7/af1#3/v2&td3\
.ZW4.XW4.yc4#M$eN.c~3#8(2(5/g7$jL.Yz3.dk4.tf4!pk4(4/
OAI.NumberTheory.Transcendence.Arith.FinPlace.exists_norm_le 6 bx2&ku3$s8$3$YE$n8$3$zo1.jo2(3(3.x\
t2!zw2.yu2!gv2.~p2!Yv2.mo2!ww2(9/3&b7.qf2.te2!Xh2.ac2!ex2(5/pJ&rD.nf3!yk3.kf3.ix2!ik3(5/1&mu3.cb2\
$a1$0$1$0$_C$0$1$mD$0$kD$0$_j1$0$g1(2(2(2(3$X1$0.vi3#4(3.md3(6.ix2!zk3.nd3.bg3(6/4&lu3.eg2.jz2#0.\
~X3.xb3!jc3!ab3.cb2.ix2!Xl3(A/r2&iS.Y_2.wl3!on3.x~2.vn3(5/
OAI.NumberTheory.Transcendence.Arith.FinPlace.exists_small 17 W9&eo1.Z6.g5!z6#0!u8(5/f5$vu7#2$Xv8\
$2,jFE$dB,tFE,_FE,YGE$rX5$2,jFE$dB,lv18,_FE$td5#6#5#4(3(6(7$Yv8$2,jFE$dB,tFE,_FE,YGE$qg9#6#5(2(7(\
3/tN&jb4.kO#1!ab1(3/aD$Y_3#E#D#C(3/f3$sG/2&vB#2#0(2/l4&pR.eu1.xv1!hw1.gp1!Xv1.zt1!zw1(7/~J&kb4._i\
2#2#1(3/gZ2!ko4/X8&jG.yg5._g5#0(3/w9$st5.Yr3#R.tZ5.zs3(4/l4$ZuA#R$3.zs3.uE(4/X9$kW6.zc4#T.te4.cW4\
.vg5.ri5.Xh5(7/~1$kaA#T$3.dW4.uE#2.bm5.dm5(7/e4$zI.fs5.io5(2/sA!iY6/S&lb4.it5!wZ6.dv5.dh5!tZ6.gt5\
!vv5(7/
OAI.NumberTheory.Transcendence.Arith.FinPlace.f_pos 1 w3$fv2#4#3#2(3/
OAI.NumberTheory.Transcendence.Arith.FinPlace.finite_resPrime 1 l8$Y1$eu2#4.a5.i7(3$i7$1#1.k5(3$v\
Y9#4.X5!a8#1(4!k8(4/
OAI.NumberTheory.Transcendence.Arith.FinPlace.isEquiv_iff 6 t8$pY1#7#6(2/cC$ka1/XJ$go3#E$0.qX1$g1\
$e1.bY1#7.~a1(8/k2&jx7._c1#6.Wd1!af1(4/0&os2.Xb1$xn4$ac1#E$0.qX1.xA.cA(5#E.wX1$bc1#E$0.qX1.xA.cA(\
5.bY1#7(6.Wd1!We1!lg1(5/1$x1.iY1.gX1!cZ1!ng1(4/
OAI.NumberTheory.Transcendence.Arith.FinPlace.isIntegral_iff 1 o6$oj1/
OAI.NumberTheory.Transcendence.Arith.FinPlace.isNontrivial 1 e8$Y1$o8#3.Z4.X7(3$i7$1.Y4.w5(3$Yl2#\
3.p3!v7.Y4(4!d8(4/
OAI.NumberTheory.Transcendence.Arith.FinPlace.mem_pow_iff 2 b7$oj1/t9!yG/
OAI.NumberTheory.Transcendence.Arith.FinPlace.natCast_mem 1 g7!Z7/
OAI.NumberTheory.Transcendence.Arith.FinPlace.one_lt_step 3 z4$sG/D$Y1$V$0.p5.r3$X1$0.j3.V(3(4.x1\
$zc3$0.i3$e1!h4$oH!z4.V(7!g5(4/l4$k2$V$0.p5$m1$0%0$i2$0.s7(2(3$X1$0$cL$0$yM$0$_U$0$W6$0$g1(2(2(2(\
2.g1(3(4.e8$sU$0$g1$e1$v5$fB.g1(6!w9(4/
OAI.NumberTheory.Transcendence.Arith.FinPlace.prime_mem_iff 1 c5!~4/
OAI.NumberTheory.Transcendence.Arith.FinPlace.step_pos 1 r2&c9.h1!q2(2/
OAI.NumberTheory.Transcendence.Arith.FinPlace.step_pow_deg 1 _C&S.oA.e9.tC(3/
OAI.NumberTheory.Transcendence.Arith.FinPlace.step_pow_e 1 p2$nQ.c1!o2(2/
OAI.NumberTheory.Transcendence.Arith.FinPlace.strong_approx 8 dJ$c6$vE#A$lD#A$oY1#A,ga28(2(2.kE(3\
$o8#A.kE$Y3#A%0$u3#A$a6#A$rD#A$qD#A$oY1#A,ga28(2(2(2(2(2(3(3$ZeC#A,ga28.kE(3$_c8.pD.~F,eEF#A.vE.s\
G$jg9#A#9#8(3#1(8(4/b8$jc4.cK#D.nO.WK.hR(5/P&jn8#D#C#B.eL.gL!wR.uO!jR(8/jQ&kn8.iq1#1(2/bC&ln8#I#H\
#G.~X2.yj1!pY2.c~1.rz1!_W2(9/l2$pY1#I#H(2/s2!Xe2/c2&i9.W_1.wZ2$G$0$P.fg1(3!mb2.fe1!eg2(6/
OAI.NumberTheory.Transcendence.Arith.FinPlace.valToReal._proof_2 1 _1$Z_3#3#2#1#0(4/
OAI.NumberTheory.Transcendence.Arith.FinPlace.valToReal_exp 2 r1$Z_3#4#3#2#1(4/Z1$bo9#4#3#2#1(4/
OAI.NumberTheory.Transcendence.Arith.FinPlace.valToReal_strictMono 1 g2$Z_3#6#5#4#3(4/
OAI.NumberTheory.Transcendence.Arith.FinPlace.valuation_resPrime 2 W3$ka1/gE$Y1$o8.t3.nH.eG(3$i7$\
1.~4.Z1(3$Yl2.t3.jF!ZH.~4(4#0(4/
OAI.NumberTheory.Transcendence.Arith.Gauge.HasMean.add 1 X6$wb1.s3.n1.p1(3/
OAI.NumberTheory.Transcendence.Arith.Gauge.HasMean.sub 1 j4&bn2.p2#2!b4.l2!j3(5/
OAI.NumberTheory.Transcendence.Arith.Gauge.Light.neg 1 W3&_W1.k2#0(2/
OAI.NumberTheory.Transcendence.Arith.Gauge.fieldLoss._proof_1 1 Z1$fv2#2#1#0(3/
OAI.NumberTheory.Transcendence.Arith.Gauge.finrank_mul_mean 1 eE&hm1.i3.~2$G$0$P.u4(3!eA.u4$_5$0$\
z9$0$pA$0.hC(2(2.u4!_D(4.X3(7/
OAI.NumberTheory.Transcendence.Arith.Gauge.finrank_pos 2 Z6$hc4$h1#2$c5#1.t2(5/7$pY1#2#1(2/
OAI.NumberTheory.Transcendence.Arith.Gauge.grid 33 rC$co9#8#7#6(3/bc2&jk2$Y6$0$t8$W5$vC$0$ZN$dF.~\
y1.yy1.sb2.wb2$b4.gc2#H.fd2,Wj49.Ye2#6(6#1(6(3(4.ig2!mn2.kg2!vo2.xj2!wm2(7/0&ik2.dh2.xj2.kg2!vl2.\
ig2!xo2(6/T&hk2.tX2.hv1#0.fv1!up2(5/1&gk2.fv1.tX2.zY2!ff2.hv1!wp2.Y_1$kZ1.gm1$0$jJ$0$g1(2.iw1.gm1\
$dF,bW2H#G,jl1H$bc1#G$0,rm1H$g1$e1(5,lX2H$m3$h1#G#G.dx1$dF.hx1,gm1H.kx1.ox1.xz1#0(6$b4,an1H,gm1H,\
en1H,ln1H#A#0(6(6(6^(5!oX2!Wp2(A/1&ye1.yu1.fv1.hv1!Xw1.ru1!zp2(6/w4&y8/v2&kk2.wr2!mx2.at2!qt2.Yr2\
.wt2!~t2$X1$0.zv2$tc1$0$g1.h~2.rq2.wr2(5(3!ix2._q2!it2!xu2(C/a4&lk2.b_2!z_2.t_2!s~2(4/dB$bN.md3!~\
g3(2/1&mk2.uc3.ke3!se3.xc3.lf3!rf3.nd3!cf3$a1$1$1$1$_C$1$1$WW2$1$~~1(2(3.vz2.md3(6!Xh3!~f3(B/zO&q\
a2.kZ4.nY4!wZ4(3/J&qa2.ga4.pY4!na4(3/b4&nk2#P#O#N.hv3.kv3#1(6/2$ly1.iz3.pz3.rz3!ye4(4/g9$nk6.oi4#\
O.lh4.~i4$o1#O$oc2#O$vo1#O.uu3(2(2(2$nu4.ih4$h1$pO$h1$q~9(2(3$pdA.oi4$h1$h1$gG$gG.pH.pH!uH!uH#O.l\
h4.xh4.~h4.gi4.ni4$dg8$h1$h1#O.lh4$gG$gG.xh4.~h4.gi4.ni4.pH.pH!uH!uH(E!bo4(H(7/_8&ok2$vC$0.bv4$X1\
$h1$lq1.gt4(3(3.ju4!Yx4$vC$0.bv4$X1$h1$lq1.lt4(3(3.lu4!bx4.pt4$wl5$0$u_1.lw4.it4.nt4(5(8/m1$aM.px\
4#D!ty4(3/r2$Y7.pz4.uz4&pk2.ez4.sx4!~_4.iz4$cA$0$g1$e1$v5.hz4(5(5&pk2.iz4.sx4!i~4.ez4$cA$0$g1$e1$\
v5.dz4(5(5(4/5&_6.is4.nu4!ex4.mj4!o~4(5/iB&rL$vC$0.bv4$d1$h1$h1$h1.mh5.bc5.eg5(6(3.vf5.fg5.Xh5(4/\
A&rL$vC$0.bv4$d1$h1$h1$h1.mh5.Xc5.ac5(6(3.we5.ye5.ih5(4/Z1&qk2$vC$0.bv4$n8$h1$mg3.ow3(3(3.af5!fi5\
$vC$0.bv4$n8$h1$mg3.sw3(3(3.cf5!ii5$vC$0.bv4$d1$h1$h1$h1.mh5.Xc5.ac5(6(3.we5.ye5!ih5$vC$0.bv4$d1$\
h1$h1$h1.mh5.bc5.eg5(6(3.qh5!Xh5.cd5!_g5.zh5(G/W2&lL.Yk5!lk5.Wk5!ik5(4/Y3&rk2$X1$2$u1$tc1$0$g1$e1\
.rq2.fl5(5(3.~m5#0.Zm5!um5.wl5!mn5(7/tA&tk2._u5.no5.Yu5!ov5!gy5.to5!vu5(7/0&xL.to5.uo5$_5$0.wr5.t\
o5$mA$0$v4.to5.W1!rt5(5(4.no5$Zi1$0$t8$W5.wf2.Xx2.mo5(6$Y1$V$0$l2$0.vx4(2$m1$0%0$i2$0$u2$0.zr5(2(\
2(3$G$0$t4$0$l5$0$m5$0$d6$0.wr5(2(2(2(2.to5(3(4$V$0$l2$0.vx4(2$m1$0%0$i2$0$u2$0.zr5(2(2(3.to5(4$p\
5$0.wr5$e1$oU$0.Zn2$e1$pU$0.ct5.an2$4$qW1$0$g1$e1$6(4(5(4.to5(5!rt5(4!iy5(7/1&sk2.yo5.uo5!vp5.no5\
!jy5(5/5&_6.dd5,no5C!ni5.dW5!qy5(5/dA&kC.YZ6!sc6.gZ6.xc6(4/v8&Yb1#2#1(2/~2$Yd1.so6(1/3&uk2$dF.j~5\
#6.yY6.~Y6#0$Y3#6%1$xL#6.pj6(2(3(6!ek6.qe6!dj6.ja6!wo6(6/
OAI.NumberTheory.Transcendence.Arith.Gauge.hasMean_arch 5 dC$p4.~9#0(2/Q&vx2.q9.t9#2!fC.bA!yC(6/z\
1&pA.bA!zE#2(3/A&wx2.q9.t9!eE.bA#2!WF(6/h1&ux2.r3.l4!c5.l6#0.o7!W9!fG!lF(9/
OAI.NumberTheory.Transcendence.Arith.Gauge.scaled 18 gY2&Zp6.kv1.rW2.uW2#1!cY2!aY2!xX2.tv1$oP(9/v\
I&ap6.zm2!Wr2.zg2!sq2!_q2.ug2.sm2#0.pm2#4(A/xk1&cp6.tv1$oP.qW4!ZX4.nW4!zZ4(6/fc4&fp6.Yk7.gu7.qq7!\
lr7.Zp7.eu7.~p7!jq7.lc7!cs7!nu7(B/2&ep6.lc7.on7.Yk7!hg8.lm7.wc7!an7.zd7!vo7(9/0&dp6.lc7.zd7.wc7.Y\
k7!jg8(5/wL&hp6.bx8.jx8.ny8.wy8!w~8(5/ub1&kp6$l4.t6(1$yW1.dz9!~~9.zs9.rt9.zt9.cu9.pr9.os9!iv9!WcA\
(C/z6&jp6.xcA.ldA.tdA.hdA!p2._cA.ZdA.ddA!jfA(9/5&ip6.ci9.ji9!yi9.ma9!ph9.Yj9!ZjA.ds8!fcA(9/4&gp6.\
uj8.yl8.fr8.ds8!Yt8!jW9.ak8!ejA(8/_E&cY2/Q&mp6.htA!XwA$a1$0$2$0.xy2.tuA.fd3(6.tuA!nyA.WvA!hyA(7/X\
2&lp6.koA.rmA.WuA!~Y5$G$0$P.koA(3$Y1$V$0.vw2$m1$0%0$i2$0$u2$0.nqA(2(2(3$G$0$t4$0$l5$0$m5$0$d6$0.u\
c3(2(2(2(2.koA(3(4$V$0.vw2$m1$0%0$i2$0$u2$0.nqA(2(2(3.koA(4$p5$0.uc3$e1.qe3.koA(5!fsA(4.ioA!a~A$_\
5$0.uc3.koA$mA$0$v4.koA.Yx2!fsA(5(4$qh1.qmA(1(A/0&i9.omA.ioA$G$0$iL$0.vc3(2.koA(3!ZqA.rmA!d~A(6/b\
z1&op6.w_B.o_B.g_B.vxB#6.d_B#0(7/wg1&pp6.~XD,XcEF#2._YC.ZXC.WXC#0.yzC.teD!ifD$l4$E$0$0$0.x4.Z_C$G\
$0$P.YXC(3(6(1!zYD;rcEF(D/2&i9.uzC.Z_C$G$0$iL$0.vc3(2.b_C(3!o~C.~zC!hdE(6/
OAI.NumberTheory.Transcendence.Arith.Gauge.spanLoss._proof_1 1 c1$rl2#2#1#0(3/
OAI.NumberTheory.Transcendence.Arith.Local.instIsAdicCompleteSubtypeMemValuationSubringIntegersSp\
anSingletonSetCastOfCompleteSpace 6 x8$anB#5.a5.x6#0.d4(5/qH$shB.gE.oE.gE.tE.wF.uI#1#0(8/dC!tc1/k\
E$WD$1.ab2(2/n9&p8.sv1.ws1!ox1.mq1!t_1(5/WI&_6.vd2.~f2!th2.te2!vm2(5/
OAI.NumberTheory.Transcendence.Arith.Local.norm_p 1 n6$lW6.o2#2.Z3.q3.h4#4(6/
OAI.NumberTheory.Transcendence.Arith.Local.norm_p_lt_one 1 n6$lW6.p2#2.a3.r3.i4#4(6/
OAI.NumberTheory.Transcendence.Arith.PPlace.abv_ofHom 1 WB$Zn1.h3#A.k3.r3.r8.o6!vA#0(8/
OAI.NumberTheory.Transcendence.Arith.PPlace.card_fiber 20 a6$tg9.t2.k5#4,gR9.v4(5/nM&b7.eS.XM!kS.\
bO!jR(5/r2$fv2#I#H#G(3/uD&P.ug1.Zd1.Wj1(3/1&_2.gb1.ff1!og1.Zd1!cj1(5/b3&vk2$ml2#E.wk1$iu3#E.~k1.o\
l1(3(3.Wk1!bm1.hk1!Wm1(5/kB&5.yw1.yx1(2/1&XC.ft1.bv1!pv1!yx1(4/a2&ss1.xw1$G$0.uw1._u1(3$_5$0.mu1.\
_u1$mA$0$v4._u1$m1$0%0$i2$0$WI(2(3&c9._u1!Y_1(2(5(4!Y_1$Y1$V$0.rt1.su1$G$0.uw1._u1(3(4.~u1$p5$0.m\
u1$e1.iw1._u1(5&c9._u1!Y_1(2(4(5/0&qM.ft1.bv1!pv1!Z_1(4/iJ&W_1.ck2.wj2!~k2!mn2(4/zB&wk2.mp2$po7.r\
q2$0$ao1.Wr2.rq2,Yy2H^(5!ry2.er2!xx2.pq2!xv2(7/oB&v7.gW3.yZ3!ya3.aZ2!Xf3(5/g7$fv2#K#J#I(3/~1$dv8$\
2.kf3$dB$s1.kf3._n3(2$wj6.kf3._n3(2$lg9#K#J#I(3(6/fG&xk2.Zy3.Zz3!rY4.cw3.yy3.xw3.sz3(7/2&_2.cu3.x\
u3!pv3.sX2!vY4(5/4&_2.zi3.kk3!yk3.sX2!_Y4(5/2&wG.s_1.kZ2!ka2.qd2.qX2!Zf3!oz2.sX2!XZ4(9/1&c1.un1.w\
p1!oq1.go1!ZZ4(5/
OAI.NumberTheory.Transcendence.Arith.PPlace.exists_abv_eq 4 fB$sG/9$Y1$V$0.f8.aA$X1$0.y9#4(3(4.Y8\
$zc3$0.x9$e1!vA$oH!fB#4(7!oB(4/Y1$pY1#8#7(2/YM!uY1/
OAI.NumberTheory.Transcendence.Arith.PPlace.exists_place 1 gB$XaA#B#6.q6.~6#2#1#0(7/
OAI.NumberTheory.Transcendence.Arith.PPlace.ofHom_eq_iff 1 vD$p4.jC$x6$0.iC.~A!pD(4(2/
OAI.NumberTheory.Transcendence.Arith.Place.abvMax_pos 1 W7&_3$dF.n5#9.q5.x5.X6.Z6(6.h6!~6!r6(4/
OAI.NumberTheory.Transcendence.Arith.Place.base_surjective 1 k7$iH/
OAI.NumberTheory.Transcendence.Arith.Place.comap_surjective 1 r8&ud3$_~B$0.o3$x2.o3,~4H^(4!z7.l4.\
v2!p8!u7(6/
OAI.NumberTheory.Transcendence.Arith.Place.eventually_abvMax 1 hH&qd1.pG#0.eG!gH(4/
OAI.NumberTheory.Transcendence.Arith.Place.eventually_log 1 Y8$p4.e4!w7(2/
OAI.NumberTheory.Transcendence.Arith.Place.eventually_one 7 g4!f4/nR$jc4.ZP#D.hP.YM.XQ(5/Z1#0!bW1\
(1/rL$pY1#F#E(2/e3&W3/c9$nQ.pW2!bZ2(2/r3&gk7.wa2#0.oZ2!qb2.tW2!tc2(6/
OAI.NumberTheory.Transcendence.Arith.Place.finprod_abv_pow_deg 8 jt1$jc4.mo1#H.uo1.mn1.jp1(5/b1#1\
!st1(1/u5$pY1#G#F(2/yB$re6$h1#G$c5.lW2.dX2(5/z3$dw8#G$h1.pW2.vC.eX2.yv1.Yi1(7/i1$kr1.rW2#G$h1.zW2\
.eX2.uh2.wv1!kl2(8/Z5$iH/tQ$Y1$i7$0.rf3.kh3(3.xh3$cc4$0.qr2$4!ei3.qf3$bY2$0$x2$v4$vV(4(6!kl3(4/
OAI.NumberTheory.Transcendence.Arith.Place.finprod_split 1 sI$jn2#5.p7.gF.a8.XE.g8!kI!rH(8/
OAI.NumberTheory.Transcendence.Arith.Place.finsum_split 1 sI$YV#5.p7.gF.a8.XE.g8!kI!rH(8/
OAI.NumberTheory.Transcendence.Arith.Place.instNonemptyAbove 1 X4$lw6.s1.d2!~2(3/
OAI.NumberTheory.Transcendence.Arith.Place.product_formula 3 e9&0$jd4$0.u3$x2.u3,q5H^(4!_8.~4!v8(\
4/WE&tc8.kL.~C!fL.rA#0$yW1.dE(7/0&sc8.rC.~F!tI.nJ$G$0$t4$0$l5$0$m5$0$d6$0$z9$0$pA$0$b2$0$7(2(2(2(\
2(2(2(2.cE(3!lI!fN(7/
OAI.NumberTheory.Transcendence.Arith.Place.sum_weight_base 3 w4$iH/y3$yu7.u3$0.e5$x2.y4!p8.Z2(7/E\
&bz8.i5.l2!a9!t8.o5!v7(6/
OAI.NumberTheory.Transcendence.Arith.Place.sum_weight_comap 3 hC$uX1$0.wB.m8.p8.d8(5/j5&v8.iF.rF!\
jH(3/6&wf9.v8.wD#0.x8.a9!ZD.q9!kC!yH(9/
OAI.NumberTheory.Transcendence.Arith.Place.weight_pos 2 X8$hc4$h1#3$c5#2.e3(5/7$pY1#3#2(2/
OAI.NumberTheory.Transcendence.Arith.Place.weighted_base 3 _F&dW2.t6!mE.~1(3/0&cW2.t6.~1.bB!zB.u3\
.e7!wA!_F!eD(9/2&wV.w3.v1!w5.X2!XG(5/
OAI.NumberTheory.Transcendence.Arith.Place.weighted_comap 2 pO&yk2.kH._8!rJ.nE.w5!ZG.lK!eL!mO(9/3\
&ve2.W9.r3!bB.y5.a3!g8!rO(7/
OAI.NumberTheory.Transcendence.Arith.finsum_fiber 1 tF!kF/
OAI.NumberTheory.Transcendence.Batcher.length_phases 2 q4&xx2/z8&yx2.q7#2!eC.s7!c9.l6!c8(7/
OAI.NumberTheory.Transcendence.Batcher.length_strides 3 s1&z3/y2#2!y3!~3(2/2&wy1.X4#3!p4(3/
OAI.NumberTheory.Transcendence.Batcher.partner_cross 2 _8&zE/Z1&zb6.e9#3!n9.u4!k9.n4.Y3.Z6!Z9(9/
OAI.NumberTheory.Transcendence.Batcher.partner_hi 1 n3&Y1.v1#1!g3(3/
OAI.NumberTheory.Transcendence.Batcher.partner_lo 1 h5&_X7.q1#1(2/
OAI.NumberTheory.Transcendence.Batcher.partner_local 1 h2$kv2#3#4#0(3/
OAI.NumberTheory.Transcendence.Batcher.partner_lt 1 k2$kv2#3#4#0(3/
OAI.NumberTheory.Transcendence.Batcher.sort_monotone 4 wK$ry2.nH#4.rI(3/g2&_X7.nH.rI(2/v1$cq2$1$y\
I.gE(3/5$r3.iN!~O(2/
OAI.NumberTheory.Transcendence.PeriodRelations.Score.sum_piece 1 oN$uX1#6,qMF.dJ.uJ.aK(5/
OAI.NumberTheory.Transcendence.Schanuel.CAT.chord_halfTime_symm 2 ~E&_x2.u4$~e3.g5.l6!qB.x4!v8.g8\
!sA.X5!~9(B/0&zx2.c1.u4.x4.X5.g5!a6!~E(7/
OAI.NumberTheory.Transcendence.Schanuel.CAT.chord_same 1 x5&hgA.q3.u3!~4.a1!v5(5/
OAI.NumberTheory.Transcendence.Schanuel.CAT.cn_joint 2 WP&ob4.oG.vF.YO.WN.pH#2#1.wH!vO.WI!~N(B/Z1\
&nb4.vF.hG.eH.jH.pH!uM.oG.wH.WI!WP.XH(B/
OAI.NumberTheory.Transcendence.Schanuel.CAT.cross_le 2 a7&pA.d3!X7.g3(3/nD&gh5.dJ.YD.z8.nE.pG!pK.\
gE!pH.kD!jG(A/
OAI.NumberTheory.Transcendence.Schanuel.CAT.dist_chord_tip 1 Y6&~X7.g1.~2.Z3.e3!X6!Z5(6/
OAI.NumberTheory.Transcendence.Schanuel.CAT.halfTime._proof_1 1 r8$Y7.~1.Y2&sB&tB(4/
OAI.NumberTheory.Transcendence.Schanuel.CAT.midpoint_mem 4 Zf1$x1.ne1.qe1!~e1#3(4/K$x1.ff1.if1!qf\
1#2(4/5&Yu5,vCF#3;uf1F,qCF;Zf1F.k6;_d1F(7/1$Y1.a2.p2!h3!~f1(4/
OAI.NumberTheory.Transcendence.Schanuel.Cube.Axis.fine 1 w8&mn8$X1$0$cL$0.x4(2.W1(3.v3!o5.j2.W4!v\
8(6/
OAI.NumberTheory.Transcendence.Schanuel.Cube.Batch.cube_le 1 r2&eW2.A!m1!i1(3/
OAI.NumberTheory.Transcendence.Schanuel.Cube.Batch.of._proof_1 2 w4$m~1#0(1/1&_b6.Z2!x4.l1.x2(4/
OAI.NumberTheory.Transcendence.Schanuel.Cube.Batch.one_le 2 w3$bO/3$yY2$0.f2$e1!e3$oH!w3.H(7/
OAI.NumberTheory.Transcendence.Schanuel.Cube.Batch.pos 1 v1&hk7.K!u1(2/
OAI.NumberTheory.Transcendence.Schanuel.Cube.Batch.sq_le 1 r2&g4.A!m1!i1(3/
OAI.NumberTheory.Transcendence.Schanuel.Cube.Challenge.Near.close 2 _F$mo9#B#9(2/g6&vd3.pJ.jB.YC.\
iC!WM.wA.iD!bL.wB!~G(A/
OAI.NumberTheory.Transcendence.Schanuel.Cube.Challenge.Near.pins_bound 4 bK&iW5.hD!dJ(2/1&hW5.fD.\
hD.uD!bI$Y6$0$t8$W5.dG(4!hH!bK.XB$YU$0$t8$W5.dG(4(9/f8&gW5.kM.t5.e5.g6!rO(5/3&fW5.n2.i4!r7.v8.fL!\
eM.e5.t5.g6!oS!gK(B/
OAI.NumberTheory.Transcendence.Schanuel.Cube.Challenge.allowance_nonneg 3 X9$pE$0$g1$e1$v5$fB.g4(\
6/r1&vB.p4#1(2/3&uB.p5#0.h4.p4!uA(5/
OAI.NumberTheory.Transcendence.Schanuel.Cube.Challenge.nhds 2 pV&uc8.zJ!nV.iC.tR.zK!zT(6/hD&vc8/
OAI.NumberTheory.Transcendence.Schanuel.Cube.Challenge.ref_remote 1 tK&wd3.sC.b5!oK$jo2.d4.k4$Zf3\
#7#6$D#5.u9#6$c7$0$D$D$Y9$0$D$WE,c8H$0,m8H$0|,y8H(4(3,c9H$ho9#8#7#6#4#0(5(6^(6#1(4.c9!kE.Y4!cI(8/
OAI.NumberTheory.Transcendence.Schanuel.Cube.Frame.billBound_zero 7 z4&pb4.t2.m3(2/x8&rb4.W7.sC(2\
/D&qb4.g7.W7!yD(3/n4&J.hH$wm5(2/bB&ub4.dP!wT.aP!tT.lO(5/d1&tb4.uP!wU.xP!zU.lO.aP.dP!~T(8/H&sb4.wM\
!qM.fK!kM.yK!pV(6/
OAI.NumberTheory.Transcendence.Schanuel.Cube.Frame.bill_avg 2 dF&fq4.YB.m5!mC.bB.XD!bD.~A!mB.g9!a\
F(A/t4&gq4.m5.tF!jH.g9.aG!_J(6/
OAI.NumberTheory.Transcendence.Schanuel.Cube.Frame.continuous_billBound 3 wG$tA$0$W7(2/u6$wwB$0.I\
$rA!jN.zA(5/wC$xX6$0.I$uj1!fM#0(5/
OAI.NumberTheory.Transcendence.Schanuel.Cube.Frame.loss_avg 1 kj1&lx7.uH.nH._H#0$Y6$0$t8$W5,nTF(4\
.~G;xUF,lTF.nF;Yj1D,kf1D,uRF;yg1D.gH!ZL!yN#7.yF!_P$zV$0$W5$4$Xj1$0$x2$v4$vV(4,nTF(5(K/
OAI.NumberTheory.Transcendence.Schanuel.Cube.Frame.loss_le_bill 2 m9&iq4.f9.k9(2/6&v6.Y5!s9.y1(3/
OAI.NumberTheory.Transcendence.Schanuel.Cube.Frame.loss_nonneg 1 w5&pD.l4!v5.l2$cA$0$g1$e1$v5.k2(\
5(4/
OAI.NumberTheory.Transcendence.Schanuel.Cube.Frame.loss_step 6 s8&pD.W5!r8.g3$cA$0$g1$e1$v5.f3(5(\
4/s7&pD.oE#0.kE$cA$0$g1$e1$v5.jE(5(4/f2&cz8.sG.oF.xF#1.kE.oE!pI(7/~3&wt3.cJ.xJ(2/hD&ez8.zQ.lS.XX1\
.aS.~R!~Z1.kO(7/f2&dz8.kO.lS.~R.bO#1.XX1#0.xN#C!Xb1.zQ.aS!Za1(D/
OAI.NumberTheory.Transcendence.Schanuel.Cube.Frame.m_pos 1 u2&eWA.x1!h2.k1!s2(4/
OAI.NumberTheory.Transcendence.Schanuel.Cube.Frame.mean_progress 4 t2$bO/zZ1$bO/H$Y1$i7$0$X1$0.xZ\
1.uH(3._b1(3$i7$1.uH.v4(3$eT$0.dZ1!rc1.uH(4!cd1(4/u4&im1$iO$0$eK.WM$M$eK$eK$eK$p8$eK$yF$eK$zF$eK$\
dH$eK$sD$eK$X6.eK.y5$0|.gN(3(2(2(2(2(2.dM$c7$0$eK$eK$Y9$0$eK$WE.eK$0.y5$0|.bL(4(3$E$0$0$0.Y4.gR$G\
$0$P.vH(3(6.mH(6(6.oH(5.fM$iO$0$eK.v6$c7$0$eK$eK._X1$E$0$0$0.Y4.gR$G$0$P.vH(3(6.mH(6.oH(5!tV.zZ1$\
G$0$P.vH(3.pH!uY1.vH$_5$0.rd1.vH!dd1(4!la1.bI.XJ.nJ$s8$eK.lK$c7$0$eK$eK$Y9$0$eK$WE.eK$0.y5$0|.bL(\
4(3.hL.oH(6(3(F/
OAI.NumberTheory.Transcendence.Schanuel.Cube.Frame.n_mul_time 2 p4$bO/H$Y1$i7$0$X1$0.W3.K(3.n3(3$\
i7$1.K.c1(3$eT$0.~2!p4.K(4!a5(4/
OAI.NumberTheory.Transcendence.Schanuel.Cube.Frame.pair_avg 7 qK&nu3.m6.i8._5.k8#2#A;nFF#3!i9;eIF\
(A/c1$bO/b3$bO/xH&qu3$sH.~R$0$x2.zL.lS.~R$M$0$0$0,r4H$a1$0$1$0,b5H$d1$0$0$0,k5H$jo9#G#F#E#D#C#B#A\
#9#8#5#0#7#6(D#3(6,s2H(6$ko9#G#F#E#D#C#B#A#9#8#7#6#0(C(6^(6.xf1#0.bY1.eT!sg1#2#A.kY1.rb1!wc1.~c1!\
_e1!mf1.qV.sV!kb1(H/b2&pu3#A#3.qU.YW1!zh1.x8!_i1(7/B&pu3#A#3.wU.dW1!ij1.x8!_i1(7/L&ou3.x8.cU.fU.e\
T!gh1#A.qU.YW1!Zj1.wU.dW1!lj1.vS!zg1(E/
OAI.NumberTheory.Transcendence.Schanuel.Cube.Frame.pair_le 2 gB&L$X1$0$cL$0.zA(2.b5(3$cA$0$g1$e1$\
v5.b5(5(2/2&vb4.r1.c5.w5.v2!iB.X2!v7(7/
OAI.NumberTheory.Transcendence.Schanuel.Cube.Frame.pair_le_bill 3 zB&iq4.tB.xB(2/s2&iq4.jE.oE(2/A\
&hq4.i5!p8.l2.~3$w1#C$0$x2.x4.iA(5!cC.k6!zE(8/
OAI.NumberTheory.Transcendence.Schanuel.Cube.Frame.pair_nonneg 1 s4&pD.h3!r4.n2$cA$0$g1$e1$v5.m2(\
5(4/
OAI.NumberTheory.Transcendence.Schanuel.Cube.Frame.reach_and_pot 18 iG$pm5.qE(1/c3&WY7#7.oE$s8$eK\
.qZ2$c7$0$eK$eK$Y9$0$eK$WE.x2$0.Z3$0|.d4(4(3.rE.dE(6(3!nJ._E.eE!_I.rE!iG(9/q1&pg5.nF.xJ#1#G#4.qJ!\
_K.aL(8/c1&YY7.hL#4#9.lL.oL.rL#1(7/Z8&ZY7.hL.lL#H.~L#0.oL!tR.rL(8/3&XY7.hL#9.lL.oL.rL!lM#H.~L!pU(\
9/u1&aY7.rF#G.xJ(3/k1&bY7.hL#4.qX1#H#3#8#9!xX1(8/M&cY7#H#5.hL!oY1(4/s3&dY7.wO#9#A#I#0(5/n9&aX1.wO\
#5#9!_l1(4/B&aX1.wO#5#A!gm1(4/b1&gY7.pj1#I#4.rj1$Zi1$0$t8$W5.jU.wc1.rh1(6.wO#9.ba1#0#6#A#1!km1(D/\
0&fY7.th1$Y6$0$t8$W5.nh1(4.rj1!hk1#I.ba1!nn1(7/XD&hY7$lY1$eK.l3#B$c7$0$eK$eK$Y9$0$eK$WE.x2$0.Z3$0\
|.d4(4(3.dm1.bN(6(4$s8$eK.dq1$d1$eK$eK$eK.sq1#B$c7$0$eK$eK$Y9$0$eK$WE.x2$0.Z3$0|.d4(4(3.dm1.bN(6(\
6(3!us1.yO.cx1$s8$eK.s9$c7$0$eK$eK$Y9$0$eK$WE.x2$0.Z3$0|.d4(4(3.dm1.bN(6(3!ou1.dm1._p1!Xy1.wO!xz1\
(C/Z4&iY7.mr1#6.js1(3/b1&kY7.sZ2.d~1#4.xZ2(4/4&jY7#J#7.js1.d~1!_Z2.mr1!hZ2(7/
OAI.NumberTheory.Transcendence.Schanuel.Cube.Frame.skew_avg 1 yk1&wB.rE.xH.vI.zI!uJ,xNF;cj1B.aM;Z\
i1B,iSD;kk1B.k5.h9!mN.n5.n9;vOF.t9;cRE.z9;oTD(L/
OAI.NumberTheory.Transcendence.Schanuel.Cube.Frame.skew_le 9 kM&lL.nG#0.bG$cA$0$g1$e1$v5.aG(5(4/i\
4$x6$0.~P._T$hW4.bG._O.YP(3(4/5$x6$0.iP.XQ$hW4.bG.ZP.gP(3(4/p1&ZX1.kG.kR.gP!wR.bG$cA$0$g1$e1$v5.a\
G(5._O.YP!mS(9/P&aX1.nG#0.~G!kT(4/Z1&pD._O!oU.bG$cA$0$g1$e1$v5.aG(5(4/7&pD.YP!wU.bG$cA$0$g1$e1$v5\
.aG(5(4/8&pD.gP!ZV.bG$cA$0$g1$e1$v5.aG(5(4/4&WX1.~F.bG.nG.aK#2.kG.~G!lM.lH._H.XI.eJ#C!eV(E/
OAI.NumberTheory.Transcendence.Schanuel.Cube.Frame.time._proof_1 3 y3$bO/3$yY2$0.h2$e1!g3$oH!y3.O\
(7/n5$Y7.e5.h5&ZX2.Y5!~6$G$0$P.c5(3$Y1$V$0$l2$0.c7(2$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.u5(2(2(2(2(2\
(3$G$0$t4$0$l5$0$m5$0$d6$0.u5(2(2(2(2.c5(3(4$V$0$l2$0.c7(2$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.u5(2(2\
(2(2(2(3.c5(4$p5$0.u5$e1.r6.c5(5&x4.c5#0(2(4(4&wc8.c5$G$0$P.c5(3$_5$0.u5.c5$mA$0$v4.c5.o4&x4.c5#0\
(2(5(4#0$Y1$V$0$l2$0.c7(2$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.u5(2(2(2(2(2(3$G$0$t4$0$l5$0$m5$0$d6$0.\
u5(2(2(2(2.c5(3(4$V$0$l2$0.c7(2$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.u5(2(2(2(2(2(3.c5(4$p5$0.u5$e1.r6\
.c5(5&x4.c5#0(2(4.Y5!j9(7(4/
OAI.NumberTheory.Transcendence.Schanuel.Cube.Geodesic.joint 6 iE$Xf3#F#D#C#B.bB.eB.mB(7/6$Xf3#F#D\
#C#B.bB.eB.sB(7/C$Xf3#F#D#C#B.bB.mB.sB(7/sE&fWA.XT#6.YR.ZQ#0.WJ.hG!oT.kJ!yS.tJ!zQ(C/2&ce8.WJ.hG#6\
.kJ.tJ!tT(6/X2$lh2/
OAI.NumberTheory.Transcendence.Schanuel.Cube.Geodesic.proper 1 ~E&fW2._7(1/
OAI.NumberTheory.Transcendence.Schanuel.Cube.Geodesic.space_of_segments 1 _N&wb4.XH.cG.tI.xJ.uG!x\
N.lG!tK.YG!oI.fG!rJ(C/
OAI.NumberTheory.Transcendence.Schanuel.Cube.Geodesic.stretch 8 gQ&jq4.lM.vL!bO.lL#8.~L!fQ(7/_3&w\
V.eS.xR!dT._R!eU(5/Z3.gY1/j1$wm1$0$t_1(2/o6&kq4.qc1!qd1.nV#B.hZ1!gf1.wV#1(8/s3&lq4.wV.hZ1#1.sV#B.\
ah1!Xj1!ph1(8/I&mq4.wV.hZ1#1.sV#B!Yj1.nV!hf1(8/b4&nq4.wV.nV.sV#0#B(5/
OAI.NumberTheory.Transcendence.Schanuel.Cube.J_pos 1 p1$sW1.F.o1!Q(3/
OAI.NumberTheory.Transcendence.Schanuel.Cube.L_div_N 3 hC$bO/H$Y1$i7$0$X1$0.vA.u1(3.gB(3$i7$1.u1.\
f9(3$eT$0.uA!hC.u1(4!yC(4/g1$x6$0.X2$t2$0$0$0.u5$m1$0%1$uA$0$wE$0.l6(2(2(3.d4(6$k_B$0.r5.d4.X2$go\
9#2(1(5(4/
OAI.NumberTheory.Transcendence.Schanuel.Cube.L_pow 1 _6&gWA.W3.i4.X5.r6.i3#2.k3#0(8/
OAI.NumberTheory.Transcendence.Schanuel.Cube.Net.bound 1 l8&ru3$Y6$0$t8$W5.n7(4.n4!i8.e2.z3$YU$0$\
t8$W5.n7(4(6/
OAI.NumberTheory.Transcendence.Schanuel.Cube.Net.lower 3 x7&xb4.w4._4.h2!q7.u6(5/m1&yb4.z7!h9.n8$\
G$0$P.p8(3!c9(5/a5&zb4.xA.dB#5!iE(4/
OAI.NumberTheory.Transcendence.Schanuel.Cube.Net.upper 2 v5&ms2.X2(1/aC&oq4.cC.uB$G$0$P.yB(3#3.WC\
!zH(6/
OAI.NumberTheory.Transcendence.Schanuel.Cube.Smooth.sum 5 dF$ar1$1$pl1(2/WG&iWA#G#H#F#B.aT!nU.cT!\
bV(8/X1&hWA.m8.~8!qF.e7!xJ.q8!fW1(7/eD&kWA.dg1.ma1#0.ue1#1.qZ1$~e3(7/3&jWA.qZ1$w1.n6$0$x2.mM.cg1(\
5.og1!dh1$w1.n6$0$x2.mM.te1(5.af1!~f1.lc1!td1.bY1!gb1.ma1!pj1(D/
OAI.NumberTheory.Transcendence.Schanuel.Cube.baseline_nonneg 1 j5&pD.o2!i5.X1$cA$0$g1$e1$v5.W1(5(\
4/
OAI.NumberTheory.Transcendence.Schanuel.Cube.cell_add 1 pA$_c3.q9.t9.i3!oA(4/
OAI.NumberTheory.Transcendence.Schanuel.Cube.cell_dist 5 jE$vkC$0.c6,aNF.W9.Y9;aEC(6/u5&fz8#9.eI.\
iI.m5!~J(5/n7$pE$0$g1$e1$v5$fB#A(6/n3&hz8.tN.dQ$G$0$P.gS(3.uM!eV$G$0$P.fS(3$G$0$P.iO(3!~S$_5$0.c6\
.dQ!xR(4(9/0&gz8.tN.sO.uM!gV(4/
OAI.NumberTheory.Transcendence.Schanuel.Cube.cell_step 3 x7$~X9.d5#2#6#5(4/k2&xO.k9!~9._8(3/J&xO.\
nA!wA.W9(3/
OAI.NumberTheory.Transcendence.Schanuel.Cube.continuous_baseline 1 x4$tA$0$W7(2/
OAI.NumberTheory.Transcendence.Schanuel.Cube.core_L 1 k2&su3.A.6!j2(3/
OAI.NumberTheory.Transcendence.Schanuel.Cube.core_div_N 5 kC$bO/H$Y1$i7$0._7.jB(3$i7$1.V._9(3$eT$\
0.b6!kC.V(4!~C(4/7&uQ._7$G$0$P.W1(3!XD(3/1&~b4.o6$G$0$P.W1(3!fD.R.o2.u7(6/2&_b4.o2$G$0$P.W1(3.k1!\
v3.R!gD(6/
OAI.NumberTheory.Transcendence.Schanuel.Cube.core_twice 1 t6&jW5.i4.e1#0.i1!c5(5/
OAI.NumberTheory.Transcendence.Schanuel.Cube.expect_derivative_bound 10 xQ&xB.tO!hP.pO#2!bP.nP!jQ\
.gR.iR!mO.gN!gQ(C/x2&yB.iR!ZT.gR.WR!vS.gN!oT(7/rH&~B.bh1.Wj1!ak1#F!hl1(5/XG&bC$Y6$0$t8$W5.ul1(4#6\
!j~1$Y6$0$t8$W5.rl1(4!b~1.xw1!q_1(7/1&L$Y6$0$t8$W5.vl1(4.n~1(2/q1&cC.dx1$cA$0$g1$e1$v5#C(5(2/5&ZC\
.yq1.xw1.bs1#6!dX2(5/3&YC.yq1.xw1$G$0$P.go1(3#6!kX2.er1!Ws1.eo1!oq1(9/0&WC$Y6$0.aC.jC$E$0$0$0.z6.\
rm1$G$0$P.re1(3(6(4.~p1$G$0$P.go1(3!Zp1#6!mX2(6/3&zB$Y6$0.aC.jC$E$0$0$0.vU.xU$E$0$0$0.z6.oX1$G$0$\
P.fZ1(3(6(6(4$Y6$0.aC.jC$E$0$0$0.vU.xU$E$0$0$0.z6.sa1$G$0$P.fZ1(3(6(6(4!id1#5!qX2(5/
OAI.NumberTheory.Transcendence.Schanuel.Cube.expect_reset 6 ~1$bO/p8!jA/7$p4._5!pA(2/kI$is3.t5$1$\
0$x2.X2.rD.tD.bS(8/n5$pk7#G!xY1(2/F$Xt4$1$0$x2.X2.pW1;yY19.WX1(7/
OAI.NumberTheory.Transcendence.Schanuel.Cube.expense 1 ZX1&Zu5$w1.y2$0._M.i3.y2$E$0$0$0,WMH,wMH$s\
o9#7,W1H$lo9#6#4#3#2#0(5#5#1$hk7.z3$tB.a4.a4$F,b3I$Wh5#7.h4$B,b3I.b5#0(3(3$B,b3I.k5#1(3(3^(2.a6$l\
Z4.a4.j6.a4$F,b3I$Wh5#7.h4$B,b3I.b5#0(3(3$B,b3I.k5#1(3(3^(3(4$no9#6#4#3#2#0(5(7(6^(5.s2.o2.w6!jU.\
fL!bU(7/
OAI.NumberTheory.Transcendence.Schanuel.Cube.expense_le 1 vI&m7.pA.wC!eI.n7$cA$0$g1$e1$v5.m7(5(5/
OAI.NumberTheory.Transcendence.Schanuel.Cube.le_tol 1 d9&xd3.m1!p3#4#3.~2#0(6/
OAI.NumberTheory.Transcendence.Schanuel.Cube.mem_box 1 x4$Xt1.Z1#2(2/
OAI.NumberTheory.Transcendence.Schanuel.Cube.norm_pos 2 oF$xC$0$~9(2/g3$aM.vA#6!yI(3/
OAI.NumberTheory.Transcendence.Schanuel.Cube.norm_pos_self 3 _9$pE$0$g1$e1$v5$fB#4(6/A!ZA/R&qp6._\
2.v3$G$0$P.v3(3.W4!aB!jA(6/
OAI.NumberTheory.Transcendence.Schanuel.Cube.pins_le 1 dI&_6.w2.x5!i9.k5!cI(5/
OAI.NumberTheory.Transcendence.Schanuel.Cube.pos_step 4 sC$bO/5&an1._6.jB!_B$_P$0.rA(2$G$0$P.W7(3\
(5/5&oA._6$G$0$P.W7(3!yC(3/s1!mE/
OAI.NumberTheory.Transcendence.Schanuel.Cube.ref_pins 1 jF&yd3.o9$X1$0$cL$0.XE(2.k7(3.tA.t4!hF.m4\
!ZC!mE(8/
OAI.NumberTheory.Transcendence.Schanuel.Cube.ref_unit 1 bK$zc4$eK.Y8.Z7(3/
OAI.NumberTheory.Transcendence.Schanuel.Cube.rough 2 Wo1&_6.rU.fV!~W1.l8!_n1(5/bK&Wc4.h~1.Y_1.bp1\
.eX2.t6.l8(6/
OAI.NumberTheory.Transcendence.Schanuel.Cube.smooth 2 uP$~T.aM#6#D.jM$YK.aM.tO(2!nP#5#1(8/nA!fa1/
OAI.NumberTheory.Transcendence.Schanuel.Cube.sparse 2 aK$vfA.lH.pH.rK(3/y7&dC.mM.pM!tM.kI.sL!tR.r\
H!sK.mP.zP!bQ!rP!eR.fH!dK(F/
OAI.NumberTheory.Transcendence.Schanuel.Cube.step_add 1 l5$p4.h4#0(2/
OAI.NumberTheory.Transcendence.Schanuel.Cube.step_le 2 l3&dP.j1!o2#2(3/X1&pF.j1#2!W4(3/
OAI.NumberTheory.Transcendence.Schanuel.Cube.support 1 zM$sA#A#8(2/
OAI.NumberTheory.Transcendence.Schanuel.Cube.twice_L_le 1 y4&gW2.b1.d1!w4.f2!o3(5/
OAI.NumberTheory.Transcendence.Schanuel.Cube.val_clip 1 l5!c5/
OAI.NumberTheory.Transcendence.Schanuel.Cube.width_gap 8 g7,yKF/y9$xC$0$~9(2/x1!YJ/k8&X6.rQ.~P!nR\
(3/P&eN._7.r8.YL!xR.v9$cA$0$g1$e1$v5.u9(5(6/y7$bi3$0$0$4$v4.WZ1$m_2$0$iI$e1.~Y1!bH!ea1(6.wV.aZ1(8\
/1!ga1/c2&~x2.XW1.v9.tU!mX1.qU#2!kc1.YL!aU(9/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.AtMost.pi 2 h2$_T#8!m1#3(3/f5#0/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.AtMost.sum 3 uF$Wt1#G.oF(2/Y9&Wc6.kO#E!vO.qN\
!ZO!sO.iM!zN(8/9&~b6.zJ.YK.gK.iK#0#D!YP(7/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.Batch.allpowers 3 kH$aM.d5#4!jH(3/K&sp6#5.m4\
!rH.jA.yH!YI.k4!kH(8/1&rp6.jA#5.k4.m4!ZI.nA(6/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.Batch.pow 3 v6&pA.Z3.s6#2(3/5&oA.Z3#2!v6(3/q\
6&uV.f9#4.oA!pC(4/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.Batch.uniformly 1 fy1$ZZ4#X1.gx1._x1#1!cy1.e\
y1(6/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.BoundaryBound.all 1 bF&iz8.rA#3.zA(3/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.BoundaryBound.unscale 3 nW1&xf9#8.vU.yU#H#2#\
C.xR!_V._R!gW1(A/t1&yf9#8.yU#H.jX1#1#C._R!gW1.fS!bY1(A/z9&zf9#5.kb1#9.vb1.zb1!bi1(6/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.Finance.buy 2 bm2&mWA.vZ1!Zm2.kj2.el2!ol2.qh\
2!xl2.Wi2!ek2(9/F&lWA.im2.dh2#0.vZ1.qh2!lm2.We2.Wi2!Xj2!bm2(A/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.Finance.credit 4 cr1&jm1.dD#D#B(3/v2&jm1.qd1\
.lm1.jm1(3/i6&lm1.qd1$Yf3#N#M#L._h1#I(5.Zw1.fu1!g_1.bv1!yw1(7/1&km1.du1.qd1.bv1!zv1.ak1.fu1!Wv1$Y\
f3#N#M#L._h1#I(5!j_1(9/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.Finance.pow 6 tp1$pE$0$g1$e1$v5$fB#D(6/B&iW2\
.iY1$G$0$P.iY1(3$_5$0$z9$0$pA$0.~l1(2(2.iY1!wp1(4.c9#B(5/0&hW2.c9.iY1#B$G$0$P.iY1(3!Zq1(5/j2&kW2.\
sq1.bV.aj1!js1.v8(5/1&jW2.v8.bV.aj1.sq1!os1(5/Z4&mW2.sh1$X1$0$cL$0$yM$0$_U$0$W6$0$g1(2(2(2(2#E(3.\
au1!xu1.v8.Xt1!jw1!qw1.ys1!~t1(A/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.Finance.spectator 2 e6&zk2.f3.h3.s3!z5(4/N&z\
k2.m3.h3.v3!w6(4/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.FiniteObstruction._proof_1 1 M$_T#2;KF#0(3/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.HasSpanBound.one 1 XG&nk4$X1$0$cL$0.yD(2.zE(\
3!lF.W4!qF._A!hF(6/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.IntegralEntries.fits 2 f9&gn1/W7&fO/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.LocalBound.arch_iff 4 qB&r5.uA.bB!nB(3/c4&y8\
/2$qj1.v6!zF(2/8$vm5.o6.v6!_F(3/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.LocalBound.entry 1 lE&y8/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.LocalBound.neg 1 jC$st2#C.gB.f9.eA(4/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.LocalBound.pi 5 yF$sA#G#F(2/h5&y8/s1&us1.XB.\
yG!hL.jB.hE!YG!zM(7/_5&Xc4.zO.YQ!wQ$nE#A$0$cq3$0$jW4(2.oO.WR(5!yS.~O!vR(7/0$k2.sO.WP!pP!_S(4/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.LocalBound.prod 7 aG$zS#J#I.sA.XC.dC(5/W5&y8\
/2$qj1.yG!dL(2/0&lW5.aF._G!zI.yG!eL.YF!xI!cJ(8/1&kW5.oB.yG._G!wH.fC.YF.aF!aG!fL(9/h6&kW5.aO._G.aQ\
!zQ.YO.~O.ZP!_P!rR(9/0$k2.xN.bO!uO!tR(4/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.LocalBound.sum 5 YG&v6.m7!XG#6(3/yC&y8/2$qj1\
.oK!XT(2/3&ih5.eI.fO.hO!WP.mL$X1$0$p2.kL(3!XO!ZT(8/3&hh5.uH.ZI!rI.wI.pK!dL!pJ.eI!dT(9/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.LocalBound.unit 3 bB$sA#9#8(2/e5&Xc6.zC!sF.~\
8!gB(4/0$k2.sC.~C!qD!kG(4/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.LocalExpansion.exit 29 eX1$bO/W1$aM._U.ZV!eY\
1(3/mZ1&fC#Z1#W1#V$w1#X1#Z1.lI.oI#X1$w1,u_1H#a1,lIH,__1H,u_1H$E#b1#b1#b1.jX2#6#1(1#C#2#0#1(3(6^(5\
^(5.WW2!vb2.s_1!hb2(8/YC!yn2/4!_n2/1!Zo2/8&gC.qg2!io2._f2(3/c8$qM#f1.ct2.xs2._s2!jw2(5/I&iC#d1#a1\
#Z1$w1#b1#d1.Yp2.bp2#b1,qq2H^(5!zw2.yp2!tw2(7/qB&jC.ca3#R#F#Q#O.bb3#J.fa3!Wc3.Ya3!za3(B/iC&y8/3&k\
C.kl3!xn3.cl3!hp3(4/s2$zS#f1#c1.km3.zz2.uk3(5/f3&lC.jq3!cv3.eu3!jv3(4/a1&mC#U#P#S#O.Zl3!Xw3._k3(7\
/l9$kF#d1$3.dy3.hz1(4/oA$gH#g1$3.hf4.hz1.vf4(5/b2&rC.ej4!_l4._g4.Wh4.Zh4!wm4(6/~B$gB#i1$3.yq4.hz1\
.gr4.yW2.pw4(7/V$zI.cx4.ex4(2/v2&uC.Zz4.xw4!iW5.Xz4.uw4!~~4$ZU$3$uS$3$qS$3$pS$3$vS$3$xR$3$_S$3$dO\
(2(2(2(2(2(2.cx4(3!nW5(8/0&tC.gx4.Xz4$s8$3$YE.ex4(3!yz4.uw4.xw4!sW5(7/6&sC.pu4.Wv4!hv4.Xq4.Wh4.Zh\
4!fu4.dn4.tv4!_v4!xW5(B/G&vC.up4._g4!hX5.Wh4.Zh4!vm4(6/g3&pC.jZ5.xa4!da5.za4.~a4.Yb4!ua5(7/0&oC.u\
Y5$X1$0$p2.sY5(3.za4.~a4.Yb4!yZ5.xa4!wa5(8/k6&qC.vb5.xa4.~a4!Yd5.bb5.za4!hc5.Yb4(8/1&nC.qx3.Zb5.b\
b5!qb5.s~3.Wd4!ed4.yb4.xa4.za4.~a4!za5!gh5!sX5(E/2&p8.vy3.Wy3!oz3.qx3!kh5(5/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.LocalExpansion.prod 2 Ym1&_W4.Zh1.Yi1!wj1.Xh\
1.Wi1!uj1$cA$0$g1$e1$v5.Yf1(5!gk1(8/1&nx7.Zb1.Wi1.Yi1!yi1$X1$0$p2.Yf1(3$X1$0$p2.bf1(3!Ym1.df1.uh1\
(9/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.LocalExpansion.trivial 2 eL&nk4$X1$0$cL$0.aJ\
(2.bK(3!tK.v4!yK.~F!pK(6/YC&mW8$n8$0$wH.k2(3.WX1#6(3/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.PowerBound.binary 16 hb1&m7.ZZ1#7#3._B$cA$0$\
g1$e1$v5#0(5(5/0&x7.xU._B.ZZ1!zZ1#7!hb1(6/ik1$kA.xo2!qp2(2/I&iq9.Zo2!eq2.ym2!wp2(4/h1&hq9.kk2.Xj2\
.Zr2.hr2.pr2(5/0&gq9.Xr2.Xj2!ur2._b2$X1$0.ik2$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3.dx1.ij2(6(3!mq2.\
sq2(7/9&hq9.tg2.Xj2.Zr2.hr2.pr2(5/C&~2.Xc2.vg2!Yi2._b2!ls2(5/WJ&jq9#X1#U#O._p1.ld3!sb3$w1#3#X1.eq\
1.i~2#3$w1$tB,rs2H,rs2H$F,oe3I$pm2$y1#D#0(3#1(3^(2,ac2H,ot2H$w9$tB,rs2H,rs2H$F,oe3I$pm2$y1#D#0(3#\
1(3^(2$XvA,rs2H,rs2H$F,oe3I$pm2$y1#D#0(3#1(3^,rs2H$m8$y1,oh2I,zt2H$uc2$pm2$y1#D#0(3#1(6^,fu2H(4(2\
$tB,rs2H,rs2H$F,oe3I$pm2$y1#D#0(3#1(3^(2#3$B,rs2I,rs2I$F,oe3J$pm2$y1#E#0(3#2(3^#0(3(1^#1(6^(5.we3\
!cd3!mf3(A/d5&wV.Wh3.Zg3!Yi3.cg3!uk3(5/~9&kq9.gs3.wp3!a4$c7$1$0$0$Y9$1$0$wI$0$sI$0$~J$0.hk2(2(2(2\
(3#F.tp3(6.tr3.rp3!pu3.ds3.pt3!xt3!ju3.as3!qs3(D/_A&lq9.tx3.XZ2#1.rp3.wp3(5/J$_T#b1!bw3#H(3/r1&mq\
9.p~1.ua4.ya4.Wb4.Zb4(5/q7&nq9$c7$1$0$0$Y9$1$0$wI$0$sI$0$~J$0.hk2(2(2(2(3#H.ua4(6.ve4.ua4!Yi4.lg4\
.fh4!mh4$c7$1$0$0$Y9$1$0$wI$0$sI$0$~J$0.hk2(2(2(2(3#H.ya4(6.ya4!pi4.og4.ei4!hi4.ig4!tg4!~h4!ni4.Y\
j4.Wb4$w1.qo3$0$x2.fd4.aj4(5!lj4.Zb4!qj4.mf4!Wg4(P/ZG&oq9.rt4.yt4.hd4.wd4.Ye4.ut4.Zu4#0!gz4(9/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.PowerBound.crude 1 Xn1$Wc6#P#2,gm1F#1#G#E#0(\
7/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.PowerBound.liquid 9 sD&yM/vA&fB.sC.jO#9(3/F&\
mm1.sC#9!mO.lF.pK(5/L&fB.sC.jO.yI(3/2&wU.sC.yI!sP(3/m7$WD$1$t9$1$YD(2(2/c2&W8#6#5(2/bD&nm1.uf1#C.\
xf1#0.rf1!~l1(6/b4&om1.Yh1.bh1#D.fh1#0#H(6/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.PowerBound.mono 2 tM&m7#F#E#A._5,wPC(5/Z3&m7\
.vC.cF!d8.lP.wP(5/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.PowerBound.mul 6 aN$x9.XJ.YN(2/bH$wb1.y6#L#K\
(3/c2$_T.zI$qY3#E#7.ih1.qh1(4#0(3/o8!zo1/tI&~k2.WW2.eW2$n8$0$wH#6(3$n8$0$wH#4(3.eX2.gX2._H!xb2.tW\
2.db2(A/1&_k2.WW2.eW2.tW2.eX2.gX2._H!yb2(7/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.PowerBound.of_fits 2 ye1&y7.sc1.n6.nd1!pe1(4\
/4&Wy2.iW1.n6.nd1!ze1.WX1!rZ1.qW1(7/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.PowerBound.prod 3 gF$~o7#A.fA#3#4.jA#8.m9#2(\
8/O$oy1#A$0#3#4$x2#7.m9#2(8/a1$oy1#B$0#4#5$x2.hB.aB#3(8/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.SpanBound.exit 5 gF&nn8#G#F#D.w9#8(5/cc1$_h2\
#Z1,ar1D.kr1,dr1D.mr1(5/yA&qn8#X1#U#T.js1!i~1.hm1(6/1&pn8#X1#U#T$w1#V#X1.fs1.zN#V$E#Y1#Y1#Y1,bs1H\
,hm1H$E#Y1#Y1#Y1.jp1#5#0(1#B#2#0(2(6(6^(5.hm1.js1!Wt1.lo1!qr1!kW2(A/5&on8#V#S#R.zm1.pm1!in1.kS.sh\
1!uj1!~l1!pW2(B/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.SpanBound.mono 1 fK&ew7#H#F#A.qI(4/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.SpanBound.prod 3 mW1&_W4.jR.iS#4.hR.gS#B$cA$\
0$g1$e1$v5.iP(5!uU(8/1&nx7.eM.gS.iS!aT$X1$0$p2.iP(3$X1$0$p2.lP(3!mW1.nP.YS(9/kM&pq9#d1#Z1#Y1$w1.t\
I#d1.bb1.lb1.tI$E#e1#e1#e1,bX1H$E#e1#e1#e1,bX1H#C$nB#F#8#0(3(1#5$a9#F#8#0(3(1(6$mf3#c1#b1#e1,aX1H\
#B$nB#F#8#0(3(1#4$a9#F#8#0(3(1#1(7(6^(5$w1#E#d1.bb1.gf1#E$w1#8#e1,bb1H,pg1H#8$E#f1#f1#f1,bX1I$E#f\
1#f1#f1,bX1I#D$nB#G#9$lB#G#9#1#0(4(3(1#6$a9#G#9$lB#G#9#1#0(4(3(1(6$mf3#d1#c1#f1,aX1I#C$nB#G#9$lB#\
G#9#1#0(4(3(1#5$a9#G#9$lB#G#9#1#0(4(3(1#2(7(6^(5^(5!wm1.rf1.xg1.qj1!ik1.ln1!yp1!ss1.xd1!gg1.We1!w\
h1(H/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.SpanBound.zero 2 nG&y8/3&nWA.c9.hD!uD!oE.e9!\
qG(6/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.UniformBound.pow 6 W9&pA.q4.z8#3(3/5&oA.q4#3\
!W9(3/C&pA.q4.z8.u4(3/2&oA.q4.u4!p9(3/Y8&uV.gC#5.iE!uG(4/c1&uV.mC.oC.oE!qI(4/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.WeightedPrices.add_bills 1 fB&Yc4.b8.c5.e5#3\
#1.d8.g5#2#0.~4!X9(B/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.WeightedPrices.bank._proof_1 6 ct1&mW5.zj1.b\
k1$n8$0$wH$q2.a4.Z1.d4.k4.m4$cW4.vc1.Z1.wg1(3(6(3$n8$0$wH$q2.a4.Z1.d4.k4.m4$cW4.vc1.Z1.~g1(3(6(3$\
X1$0$p2,tz1F(3.Xd1$X1$0$p2,dX2F(3!at1.lk1!gp1.ah1!~p1(C/~8!zy1/0$c6,f_1F,oz1F,e~1F#4!cW2(5/j2!wW2\
/0$c6,oX2F,ZX2F,XY2F#1!rY2(5/c2$p4.vi1!ra2(2/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.WeightedPrices.bank._proof_2 1 sG&jh5.e8!kC.\
m8.w8!nD.a4.c4!YG(8/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.benign_power 11 gr3&wC.ob3.ZM.sj3!_j3.fb3!ck\
3.aq3!er3._b3$lk1$1$hA.Zb3.xb3.eb3(5(A/eF$ry1#U#M.X_3#K.a_3.xz3.~Z4(7/x6&zC#W1#V.cd4.eh4(4/eH&XD#\
Z1#Y1.cv4.lw4.nw4.qy4.pu4.mv4(8/h1&WD#Z1#Y1.pu4.cv4.mv4$n8#Z1.kw2#C$nB#R.gi4.pv4(3$a9#R.gi4.pv4(3\
(2(3.nw4!uy4.uv4!vz4(A/5&~C#X1#W1.mr4.sh4.ps4!gt4$w1.xu3#X1.vW3._h4.xu3$E#Y1#Y1#Y1,Xe3H$E#Y1#Y1#Y\
1,Xe3H#K$nB#Q,xu3H$lB#Q,xu3H#3#0(4(3(1$n8#Y1,ie3H#B$nB#Q,xu3H$lB#Q,xu3H#3#0(4(3$a9#Q,xu3H$lB#Q,xu\
3H#3#0(4(3(2(3(6$n8#Y1,ie3H#6$lB#Q,xu3H#3#0(4.~i4(2(3(6^(5!d_4.kn4.np4!fq4.bY2!hs4(D/1&_C#X1#W1.b\
Y2.sh4$w1.xu3#X1.vW3._h4.xu3$E#Y1#Y1#Y1,Xe3H$E#Y1#Y1#Y1,Xe3H#K$nB#Q,xu3H$lB#Q,xu3H#3#0(4(3(1$n8#Y\
1,ie3H#B$nB#Q,xu3H$lB#Q,xu3H#3#0(4(3$a9#Q,xu3H$lB#Q,xu3H#3#0(4(3(2(3(6$n8#Y1,ie3H#6$lB#Q,xu3H#3#0\
(4.~i4(2(3(6^(5!h_4(6/pC&ZD.yW4.XX4.gd5.zd5!gg5(5/t6#6#5#3#1(3/6&r5.ul5.hm5!yn5(3/kT&bD.Wy3.sy3,p\
u5F;rv5F.ep5,cs5F;ot5F.Wp5.ii5;lt5F!gr5.mh5!bo5;gl6F(E/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.charge_add 1 v7&px7.p1.Y3.Z4.j6.X2(5/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.charge_nonneg 1 x1&pD.c1!w1.E.t1(4/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.clear 3 gD$Y1.WA$i7.Y2.e4.eB(3$~y3#7#6.e4(3$\
_f6.Y2._C!YD#1(4(4/sE!WS/0!XS/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.coupons 24 _4&8/6&vb1.j3#5(2/XL$tA$0$W7(2/zK\
&d5.hk1#J.ck1!Xl1(4/Y5&_2.pn1.wn1!no1.rn1!dq1(5/sM$tv1#e1#d1#c1#a1.ne2#5(6/C$tv1#e1#d1#c1#a1#M#5(\
6/E$tv1#e1#d1#c1#a1.qb2#7(6/E$tv1#e1#d1#c1#a1#Q#7(6/o3&jz8.sh2.mf2#3.kf2.pf2#K.qh2!gi2.mg2!ih2.ue\
2!xh2.se2!~g2(E/hH&rf1/v3$tv1#m1#l1#k1#7._X3#F(6/7$tv1#m1#l1#k1#7#Y1#F(6/T$tv1#m1#l1#k1#7.bY3#D(6\
/7$tv1#m1#l1#k1#7#W1#F(6/j3&kz8.oZ3.vZ3#c1#2.qZ3.zZ3!xf3.Zc3!nc3.ra3!hb3.eY3!fc3.XY3!Zb3(F/c1$tv1\
#m1#l1#k1#7.qY3#D(6/7$tv1#m1#l1#k1#7#U#D(6/s2&lz8.vZ3#c1.ag3#1.qZ3.zZ3!xf3.Wh3!kh3.Zc3!nc3.tY3!ch\
3.eY3!fc3(F/i8&mz8.ur3.bq2.iq3!ks3.ip3!cs3(6/L&nz8.ss3.dq2.iq3!at3.op3.pq3!ys3(7/H&oz8.ss3.dq2.iq\
3!at3.op3.pq3!ys3#X1._p3(9/L&mz8._t3.kq2.pq3!iu3.cq3!au3(6/WA$Y7.rq3._q3&pz8.bq2.dq2.pq3.iq3#1(5&\
qz8.dq2#X1._p3.kq2.pq3.iq3#0(7(4/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.cut._proof_1 1 tF$ww8#B.9.jB.T#9#7#6(7/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.cut._proof_2 1 Z5$dY5#2.9.g2.U#0(5/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.engine 5 bj3&W8#O#N(2/XO&Wl2#S#U#W1.yW4!bb4(\
5/sp1&m7.Wr5.ir5#1.b7$cA$0$g1$e1$v5#9(5(5/1&Xl2.lq5.b7.Wr5#0.nq5.ir5!Xs5!_u5(8/e1$rr5.qv5$m_2$1$j\
U$lQ#Y1$wa3$1$jz1(2#W1(6(2/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.eventually_charge_le 1 f9&gn1/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.exit_zero 12 ~C&v8.yB.XC!vC(3/8!~C/cD$qj2.tH\
.wH$0.zH.XI$x2.fP(7/p5$ZWC.xE$0$x2.bJ#1.yR$op7.xE.mR.hF$ufA.xE,zTF#1(3(4(7/k7&vu3.tZ1!db1.qa1!nd1\
(4/4&~2.yX1.XY1#0.oX1!sd1(5/4&uu3.cJ._R!ZW1.lO!vd1.qJ(6/1&tu3.tM#0.qJ.cJ!uN.iI!zd1(7/w3$lh2/a2&wu\
3$w1.cK$0$x2.gL.bj1(5.pe1#0.Yj1!xj1(5/X7&y8/9&xu3.ap1.gp1#0.fn1!er1.hn1.pe1!Yr1(8/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.fence_of_no_discount 21 mE&mc1#7#6$G$0$P.bE(\
3$Y1$V$0$l2$0.lQ(2$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.ZD(2(2(2(2(2(3$G$0$t4$0$l5$0$m5$0$d6$0.ZD(2(2(\
2(2.bE(3(4$V$0$l2$0.lQ(2$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.ZD(2(2(2(2(2(3.bE(4$p5$0.ZD$e1.WE.bE(5#2\
(4(4/x2$WD$1$t9$1$YD(2(2/q9&uJ.WP#C(2/E&W8#B#A(2/aB$_T#Q!zZ1#6(3/e6$Y1.pd1$i7$vl1#Y1#X1#W1.bd1(4#\
Z1|$jv2#Y1#X1#W1.bd1(4$m1$vl1#Y1#X1#W1.bd1(4#Z1|%0$i2$vl1#Y1#X1#W1.bd1(4#Z1|$Xg2$vl1#Y1#X1#W1.bd1\
(4$vl1#Y1#X1#W1.bd1(4#Z1^$vl1#Y1#X1#W1.bd1(4.Zi1^(3(2(3(3$to9#Y1#X1#W1.bd1(4$~n9#Y1#Q#W1#N#M#6(6(\
4/z9&Zc4.fj1.aj1.tm1#4.bk1!ln1.jk1!om1.qj1!hl1(A/_L.gl3/cE$kA.fw2!zw2(2/d2&ac4#g1#e1#Y1#E.gy2#3!x\
y2.kv2.hW2!~x2.nv2!oy2.zt2!Zx2(E/d7&bc4$n8$0$wH$u5$2.ay2.dy2.jq2.mq2(5(3$n8$0.jZ3.mq2(3!Xa3.sX3.c\
a3.vb2(6/l1&cc4$n8$0$wH$u5$2.ay2.dy2.jq2.mq2(5(3$n8$0.jZ3.mq2(3!Xa3.sX3.ca3#L(6/~7&dc4.nc3.pc3.zc\
3(3/u5&ec4#T#S.zd3.wp3.ul3(5/~D&fc4.ar3.jr3#N#J.tq3.xq3!zr3(7/i4&gc4$n8$0$wH$u5$2.mu2.pu2.jq2.mq2\
(5(3$n8$0.xa4.jq2(3!lb4.fZ4.hZ4.rb4.vb2(7/N&hc4$n8$0$wH$u5$2.mu2.pu2.jq2.mq2(5(3$n8$0.xa4.jq2(3!l\
b4.fZ4.hZ4.rb4#L(7/u6&ic4.nc3,wp3F.af4$cA$0$g1$e1$v5#P(5.pc3(5/o4&jc4.zc3!Zo4.nc3.pc3.af4(5/rD&lc\
4.Ye2.nc3#S#B#L.hZ4#J.bp4(8/1&kc4.Zq4.nc3.bp4!es4#S.Ye2#L.hZ4!YW5(9/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.fence_plane 2 qW1!hW1/WN$_T#T!lo1#8(3/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.fg_cut 1 Xi2$ZZ4#I.zk1.yg2.Wh2!hh2.Wi2(6/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.finite_sum 3 oA&y8/2$qj1._4!qA(2/0&o8.v5!s8.\
_4!rA(4/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.mask_pow 12 ~W1&oB#D#C._R.aN!vW1.fV(6/5&ik7#\
D#C.mD.iN!ZP.uP.xR._R!lS!fR.xM.aN!YX1(D/R$_T#H;~X1F#9(3/XL&jk7#S#O#N.Zq1.qo1!pq1.to1.oo1!zp1!Xt1(\
A/0$Wx2.on1.yn1#4#3!Zt1(5/oN&mk7#L#K.w~1.wh2.eg2!ek2(6/a4&lk7#I#H.sd2.hn2!so2.wo2.nz1.fm2(8/J&kk7\
#I#H.aY2.nz1.eb2!u1.sd2!yo2$w1#4#I.eY2.jY2#4$E#J#J#J,Xz1H$E#J#J#J,Xz1H,nz1H$nE#N#J,uz1H,xz1H#N$B,\
sZ1I,~n2I#1#0(4^(5(6$n8#J,od2H#2#0#1(2(3(6^(5!xk2(A/~7$rB$2.tw2.zv2._w2.~v2.m8.h8!cx2(8/7&o1.rv2.\
Yw2!mx2(3/w6&nk7.ut2.p_2!vW3.sO!oY3(5/i6$Y1,kZ3F$Z2,jZ3F,hZ3F(2$kqC,hZ3F,jZ3F(2$veC$2.WZ3.aa3.m8.\
h8(5(4/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.penalty 17 rF$YgB.s3.s3$~1$0$hE#2#0(1$d1$0$0\
$0,w5H$Yf3#C#B#A#0,l8H(5$Yf3#C#B#A#0,l8H(5(6(4^(2/lk1&fD.az1.ny1#3.Yz1.ly1#C._w1!_z1.yw1!kz1(A/p2\
&gD.h_1.d~1!rW2.j_1.f~1!qD.Yx1!Y~1.cx1!x~1(A/Y6&iD.ua2.dY2!vc2.gX2.bY2.qa2!eb2(7/T&jD.qa2.bY2!td2\
.gX2.dY2.ua2!ad2(7/4&hD.xx1.zW2.~W2!uX2.zx1.o~1.q~1!lY2.sx1!yd2(A/uD$Zh5#M#L#K#A.np2.br2(6/I$rf2#\
M#L#K#A#6#2(6/3$rf2#M#L#K#A#8#2(6/e7&kD.dq2.gq2#3(3/4$x1._v2.mw2!vz2#1(4/K&lD.gr2.xt2.gq2!ls2.op2\
.dq2!hs2.ap2.hr2!ur2.Xp2!zz2$eM$0$4.op2.gr2(4(D/pA$rf2#N#M#L#K#7#3(6/R$Zh5#N#M#L#K.wb3.mf3(6/B$rf\
2#N#M#L#K#9#3(6/o1&nD.ke3.dW1#5.qg3.Wi3(5/2&mD.kd3.fe3.dW1!cf3.cf1.sf3!Yg3.vg3!Yi3!lg3(A/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.redeem 11 c9&au5#3#1(2/Ws2&bu5#C.mu2.Z3#N#1(\
5/W1&cu5#1.ym2.wv2#O#0!bW3(6/Z4&du5#2.iW3#P#0(4/_A&eu5#S.pb3(2/kB&fu5#K.vs3#V#A(4/N&aX1#W1#U.ss3.\
nx3(4/YC&hu5#9.ly3#W1#6#d1#X1.Y_3#0(8/3&gu5.vs3#c1#V#K#W1.Zy3!td4(7/W6&ju5#8.vs3#V#6.ft3#7(6/1&iu\
5.vs3#V#K.ft3!xj4(5/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.stock 7 pY2$pE$0$g1$e1$v5$fB#7(6/iJ&xc8.bn2#\
P!_r2#5(4/dD&zc8.ZW3.g~1.g_2.Wd3#U(5/3&yc8.g~1.g_2#U.ZW3!eZ3#T(6/r1&zc8.gW3.pw1.f~2$lc3$0._~2#8#K\
(4.h~2(5/0&i~4.pw1.f~2.h~2.gW3!Yb3(5/h5&_c8.lb3.g~1.g_2.Wd3#T(5/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.tax_add 3 wA$wb1.rA.tA.vA(3/E&_f9$w1.d1$0$x2\
.x3.d1$M$0$0$0,q7H$E$0$0$0,a4H$WN#6#5#4$sZ2#6#5#4#3#0(5(4#2#0(1(6$E$0$0$0,a4H$WN#6#5#4$sZ2#6#5#4#\
3#0(5(4#1#0(1(6(6^(5.q4.y4!bB$w1.d1$0$x2.x3.d1$E$0$0$0,a4H$WN#6#5#4$sZ2#6#5#4#3#0(5(4$M$0$0$0,l1H\
#2#0(1#1#0(1(6(6^(5!zA$G$0$P.t4(3(7/7&zu3$w1.d1$0$x2.x3.d1$E$0$0$0,a4H$WN#6#5#4$sZ2#6#5#4#3#0(5(4\
$M$0$0$0,l1H#2#0(1#1#0(1(6(6^(5$G$0$P.t4(3.q4.y4!fB(5/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.tax_const 2 xB&qq9.v5#0._3!k8$G$0$P.X4(3$_5$\
0$z9$0$pA$0$b2$0$7(2(2(2.X4!nB(4(6/0&q_1.U._3$G$0$P.X4(3!w4#0!xB(6/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.tax_neg_iff 2 vA$lx5$0.i8$e1!kA.h1.Z4.s4!tA(\
8/Y1$cB.r8.b4.r8&oWA,Z4H,s4H#0(3^.b4&pWA,Z4H#0,s4H(3^(4/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.tax_scale 3 kA$_h2$0$lm5.hA#3.jA(5/E&qA$w1.Y\
1$0.m5.s3.Y1$E$0$0$0,g7H#2$E$0$0$0,w5H$WN#6#5#4$sZ2#6#5#4#3#0(5(4#1#0(1(6(6^(5#1.~5!vA$w1.Y1$0$x2\
.s3.Y1$E$0$0$0,g1H$WN#6#5#4$sZ2#6#5#4#3#0(5(4$E$0$0$0,g1H#2#1#0(1(6(6^(5!nA$G$0$P.f4(3(7/7&rK$w1.\
Y1$0$x2.s3.Y1$E$0$0$0,g1H$WN#6#5#4$sZ2#6#5#4#3#0(5(4$E$0$0$0,g1H#2#1#0(1(6(6^(5$G$0$P.f4(3#1.~5!z\
A(5/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.tint_subsingleton 9 mF&zd3/9$p4.u7!oF(2/c8&~\
d3$n8$3$zo1.c2(3.uM!sN(3/U&eD$s8$3$YE$w1#A$3$qO._3#A$E$3$3$3,b4H$n8$3$zo1,c2H(3#5#2#0(2(6^(5(3$s8\
$3$eg1$3.xO(2$m1$3%0$i2$3$eG$3$Z8$3$a8$3$kP$3$Xa1$3.xO(2(2(2(2(2(2(3(3!bO!yO(4/h1&_d3$s8$3$YE$w1#\
A$3$qO._3#A$E$3$3$3,b4H$n8$3$zo1,c2H(3#5#2#0(2(6^(5(3!WP(2/o2&qx2.b7.xQ!mS$w1#4$0$x2.f6#4$a1$0$1$\
0,p3H$s8$3$YE$w1#9$3$qO,l8H#9$E$3$3$3,b4I$n8$3$zo1,c2I(3#4#1#0(2(6^(5(3,v4H(6^(5!lQ(5/q5&~d3$n8$3\
$zo1.c2(3.aY1!nY1(3/u1$rj2$0#B#A$x2#2.oZ1(6/7&qx2.d5.oU!ma1$w1#5$0$x2.Z3#5$a1$0$1$0,p3H$s8$3$YE$w\
1#A$3$qO,l6H#A$E$3$3$3,b4I$n8$3$zo1,c2I(3#5#1#0(2(6^(5(3,v4H(6^(5!cZ1(5/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.two_add 1 a3&y8/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.two_charge 2 q7&tb1/e2&_2.r4.i5!t7.j2!y9(5/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.two_mono 1 ~2&fO/
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.withdraw 5 rw1$bO/4!vw1/2!xw1/1!_w1/6&nW5.em\
1.hn1.rn1.yn1._n1!bx1!Yx1(7/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.AsymptoticOrder.mul_left 1 uX2$WlA.Yo1.pq1.aw\
1.u_1.rx1!pX2(6/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.AsymptoticOrder.of_iterates 15 zX1&yM/zA$sU$0\
$g1$e1$v5$fB#1(6/a5$x1.in1.mn1!yn1#0(4/0$x1.bl1.ul1$WU.al1.tl1.Xg1!~m1(4!Wo1(4/rr1$pE$0$g1$e1$v5$\
fB#2(6/J#1/dk2&sn8.Wj5.wr5.wq5.Zs5.rq5.tq5.ks5#t1(8/Q&sn8.cq5.xs5.wq5.Xt5._q5.rq5.ft5#n1(8/X6&tn8\
#t1.pu5#n1.Wu5#i1.Zu5$cA$0$g1$e1$v5#h1(5(7/7&L$X1$0.Wh1#R(3$cA$0$g1$e1$v5#R(5(2/c2&rn8#t1.Wj5.rq5\
.pu5.wq5!ps5#n1.aj5.Wu5!kt5!vz5(B/uE&pq4.pf6.pY6.pf1.oj6#K(5/o1&kW2.pf6.pY6.pf1.oj6#I(5/0&Yq6#I.p\
Y6.pf1.pf6!hm6(5/c1$Y1.sV.dW1!xW1!on6(4/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.AsymptoticOrder.retract 2 qY2$wk2.pL.WH.yL.ZM\
.yy1#8#A(7/fe2$wk2.Zs3.vm3.~W4.kv3.lX4.ud4.rc4(7/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.AsymptoticOrder.run 1 u9$miA.t2#8(2/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.AsymptoticSpan.padded 4 gB$pE$0$g1$e1$v5$fB#8\
(6/kV&pq4.xc1.nc1.qc1.ff1#9(5/v2&kW2.xc1.nc1.qc1.ff1#7(5/1&qq4#7.nc1.qc1.xc1!pj1(5/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.AsymptoticSpan.res 2 pA&yM/3$Y1.q1.p2!h3!sA(4/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.AsymptoticSpan.substitute 1 g6&yM/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.DualBound.mono 1 hK&fO/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.DualBound.mul 8 ye1&y8/l2&_W4.ab1.Zc1#2.Yb1.X\
c1#6$cA$0$g1$e1$v5.YZ1(5!fg1(8/1&nx7.tY1.Xc1.Zc1!~e1$X1$0$p2.YZ1(3$X1$0$p2.bZ1(3!ih1.dZ1.vb1(9/pS\
&sz8#f1#d1.oc2.lb2.rb2(5/q5$ZZ3.oh2.qh2#E#A#3#1#2#0(8/lD&sz8#i1#g1.dw2.wp2.kv2(5/z2&yK#e1#c1.im2.\
Xo2!Zp2!a_2(6/5&rz8#b1#Z1.~z1.Z~1!aW2.ZX2!ee2!f_2(8/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.DualBound.refl 2 _F&nk4$X1$0$cL$0.xD(2.yE(3!i\
F.q3!nF.o9!eF(6/~3$rX2.f5#4(2/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.DualBound.word_unmap 2 aT$aM.rL.hR!ZT(3/bC$qM\
#T.yd1.od1.qd1!Zf1(5/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Elastic.empty 1 nT&aX1#7#6.zJ$cA$0$g1$e1$v5#5\
(5(4/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Elastic.union 9 sF&W8#1#0(2/nx1&Xe3#G#E#N#A(4\
/9&Ye3#H#F#O#B(4/y4$ws1#f1#j1.~i2(3/Z1$ws1#f1#X1.~i2(3/p1$aM#G#P#0(3/Z1$aM#K#R#3(3/tN&ae3.pj2.Zj2\
.ij2.vg3#n1#d1.~i2(7/2&Ze3#n1.Zj2.ij2#d1.~i2.pj2!Zi3(7/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Live.complete 1 rB$sA#E#C(2/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Menu.achieve 1 vi1&tz8.qi1.mf1#0.ff1#I#7(1#4!\
fi1(7/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Menu.map._proof_1 1 j4$hm2#4#3#2#1#0.n3(6/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Menu.map._proof_5 1 _1$hm2#4#3#2#1#0.q1(6/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Menu.map._proof_6 1 f4$oo9#4#3#2#1#0(5/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Menu.map._proof_8 1 e2$hm2#6#5#4#3#2.~1(6/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Menu.map._proof_9 3 p4$hm2#6#5#4#3#2.t3(6/T$h\
m2#6#5#4#3#2#1(6/D$hm2#6#5#4#3#2#0(6/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Obj.Light.one 1 _8$sA#2#0(2/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Obj.Light.pow 1 ~C&Yc6#4.c9.jA!~B(4/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Obj.Res.pure 2 wC&~c8#C#A.n9.eA.hA!pC(6/s5$Y1\
.w6.u7!m8!mI(4/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Obj.exists_light 6 eG$me2.q6.y6#9.yB.mC!rF!XG\
.oD!cG(9/b7$gh2#A#8#4(3/a5&gn1/f2&ff1.uT!yU.nT$cA$0$g1$e1$v5#1(5(4/~R&rq9#6.iu1#3.je1!ot1.We1!pw1\
(7/r6$sA#6#4(2/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Obj.leftInverse_map 1 h7!a7/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Obj.light_obj 1 mP$qM#E._M#6.sN!fP(5/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Obj.map._proof_1 1 s6.d6$Y7,r5H,c6H&yu3#B#A#9\
#8#7#3,s4H#0<0Q(8&yu3#B#A#9#8#7#2,w5H#0<1Q(8(4^/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Obj.map._proof_2 1 Z5.q4$Y7,Y4H,p4H&yu3#8#7#6\
#5#4#3,Z3H#0<0Q(8&yu3#8#7#6#5#4#2,d4H#0<1Q(8(4^/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Obj.map_congr 2 X7$k2$xk1.~1.n4.Z5(3$xk1.i3#4\
.W6(3$Wf3#8#7#6#5#3#4(6#0(4/A$k2$xk1.~1.r4.Z5(3$xk1.i3#4.W6(3$Wf3#8#7#6#5#2#4(6#0(4/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Obj.map_eq_zero 1 hE$Y1.WB$r1.x7._A(2$pH._A.x\
7(2!aE(4/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Obj.supp_obj 1 qG$x6.YB.mE.lC!jG(4/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Price.add_le 2 YS&rWA.jO.uO.jN.c5#1!xR.zM!mR(\
8/b1&qWA.xA.s9._9.c5#0!kF.g9!rE.eA!bT(A/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Price.asPrice._proof_2 1 _K$wZ2/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Price.bound 3 bP$fk3#A.eN(2/h9$kb4#D#8#5(3/8&\
be3.XS!fT.lP.tP.hI!dV.bI!vY1(8/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Price.closed 4 n2$alB.D.R.c1(3/0!n2/x5#0.j8(1\
/y6$tA$0$W7(2/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Price.compact_of 2 x6!w6/~1$dr2$0$gg2.e4$mR.Y\
8.a8(6/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Price.cost 2 x8&oD.f5!u7.t4.z4!w8(5/x5&n5.oC.\
uB._B!WE.mB!sE(6/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Price.crude 8 sI&Y7.wA.lH!xH$_P$0.xG(2(4/4&eX\
1.xA$l4.S(1!tI$Zw1.sA(5/5&v8.sA.xA!xI(3/YV!Zo1/q2$wZ2/1&fX1.oh1.Xk1.Xp1.Zp1#0.bi1!vq1(7/_6$wZ2/o3\
&gX1.zl1.bi1.Wr1.Zs1.Yz1#0.Xy1!lz1.gj1$G$0$P.bi1(3!~y1$_5$0.rs1.bi1!xx1(4(C/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Price.flex._proof_4 3 b8$rB.N.m6.j3.t6.m3.q1.\
z4!_6(8/a4$ZR.eA.XA$v~A$0.X8(2#0(4/i2$nT.r9.XA!XD#0(4/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Price.flex._proof_6 7 rF$p4.uC!jF(2/W3$p4.yH!\
nI(2/h4$p4.hM!zM(2/k4$q6.bQ$cf6.i8.~P.tE!qQ.vK.X9#1#0(8(2/Y3#1/C#0/0$qo9#D#C#B#A.vK.X9!qU!XV(8/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Price.flex._proof_7 1 mY1$Wc6#D#2,vX1F#1#6#4#\
0(7/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Price.instZero._proof_1 1 d3&ki5/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Price.label 23 _6$hg2.w5!z6(2/k6&pD.hC!iD.fC.\
fD(4/Z9$_T.vG$x9.vG$kS.uG(1(2#2(3/l1$_T#D#A#4(3/l2$b_3.vG#2!lQ(3/m2$gh1#2(1/p1$gh1#4(1/B&pk7.fC.o\
F.XR#1.wQ.vT!WU.uQ.tR.vR!WS!wU!dT(D/7&ok7.sK.oF.jG!zL.tJ.fC._G!kK!dV.lF!tI(B/oC$gh1.qV(1/K&sk7.hh\
1!ji1,dW2E.~e1!ai1.rg1!_h1.vR$bh5(9/C&rk7.mH.fe1.lD#1.Ze1.nf1!uf1.be1.rg1.vR!yg1!lg1!oi1(D/6&qk7.\
aN.mH.hI!oY1.vY1.rV.XW1!zZ1!aj1(9/u4$qY2$0$~G$t8$v5#6(5/u1$x1.io1.em1!qp1#5(4/0&hw5.nj1.Wk1.cm1!u\
p1#7.gm1!~n1(7/0&gt3.ek1.gm1.cm1!fl1.nj1!vp1(6/b6$~z5$0$YS$4$vV.Xr1.tt1.nj1(7/0!Ww1/b4&wo5.oF.nj1\
(2/i2&iI.u~1.Y~1.hh1.jW2.ji1.yk1(6/V&tk7.v_1.hn1.u~1.yk1#1.mH.kn1!nX2!qW2(9/P&uk7.mH.yk1.v_1.hn1#\
2.kn1!gY2(7/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Price.logVal_res 5 d7$p4._5#0(2/j1$rB.U.k3.k3\
.m3.m3.z2.o7!w7(8/_7$wZ2/1&Z6.g6.r4!cF.b5!qG(5/0$Y1.zD.nD!fE!sG(4/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Price.mul_le 4 X7$WlC.~2.n5#2#0#1(5/v1&~f9.v3\
!w8.t3.y7!Y8.r3!Y7(7/Y3$XlC.p6.zA#3#2#0(5/g1&Wg9._9!eD.WA.nC!tC.y9!~B(7/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Price.of_tropical 6 cG#1/J#0/f3$cf6.zB.cC.lF!\
aJ#3#2#1#0(8/y1$a5,uLE#5.gC!aK(4/k2$a5,uLE#5#3!cG(4/3$a5,uLE#5#2!wG(4/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Price.one 1 k9&pm1.j4!i9(2/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Price.pay_achieve 1 uO&mc4.hN!_N.iM!tO.kJ!lO(\
6/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Price.pay_le 1 u8$Wi1.W6.W6,p7H^$x8.W6$dqB.k5\
.z5#0(3(2(3/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Price.pay_mul 3 h5!g5/nG&tp6.YK.aK.cK!uK.lK!x\
L.jK!tL(8/qE&up6.WX1.tY1#6.YX1.vY1#0.YY1!vZ1.pX1!na1(A/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Price.pow 8 t8&pA.X4$_P$0.d7(2.Z4(3/C&we8$jo2\
.x2.X3#2$fr9.w2%1$rr9.w2$uo9#5#4#3(3(2(3(4!q6.~3!k6.X4.Z4!t8(7/q7.YF$j8,z3H&i~1#3#0(2(2^/1$k2$xk1\
.oB.oC.pD(3$xk1.oB#4.pD(3$frC.oB.fC#4.nC.fN!vG(6#0(4/p2&Yg9.tC.cJ!iJ!YH.rC.tH(6/9&Xg9.cJ!YH.rC.tC\
.tH!lJ.pC!yG(8/X8&~e8.rC.pN.mI.uI.WJ.tC(6/1&_e8._L.pN.tC#1.nK!kN.rC!xR(8/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Price.prod 1 wN&n~6.yC.cG.fG!wH.eN!nN.uD!yM(8/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Price.pull._proof_2 1 g7$wk2.m2.X2.y2.Z3.t3#3\
#2(7/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Price.real_map 2 vK$x6$0$E$0$0$0.aK.YG.v5(6.x\
J$cN$0.uJ.YG$ro9#7#5#6#4#3#1(6.v5(5(4/c1!~L/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Price.scale._proof_2 1 m6&zX7.Z3.l3.o3!f5#4(5/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Price.ship 6 fE$lh2/oU&nu5$l4.dB(1$Zw1.hf1!xi\
1._e1!ni1(6/~2$aM.ye1.ff1!xl1(3/C&mu5.zd1!dm1.vd1.Xe1!~l1.qd1!tf1(7/7&lu5.Wb1.uY1.dX1#1.XH.~B!xa1\
.pG!nc1.nH.jR.XV!pV!im1.qH.yP!yQ$G$0$iL$0.ZT(2.lR(3$_5$0.wS.lR$mA$0$v4.lR.dB&5.lR#0(2(5(4!_R(K/3&\
ku5.pG.~B.XH.nH.qH!nm1(6/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Price.sum_hit 1 u~1$XhC.so1.p_1.xz1.rw1#5(5/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Price.width_star 2 gR&nc4.sL.gQ.wG.bD#0!bR$bh\
5(7/0&au3.sL.wG!gR(3/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Price.wirelaws 1 n3$Xf3#5#4#3#2.a1#1#0(7/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Rate.elastic 19 fO&wp6#B#D.nL#0.cO(5/0&vp6#B#\
D!fO(3/f3$x1.yP.iQ!mR#1(4/0&xp6#A.rO#C!qR(4/W6$pE$0$g1$e1$v5$fB#2(6/c8$WD$1$t9$1$YD(2(2/zV&L,up29\
$cA$0$g1$e1$v5#A(5(2/0&zp6.kx1!xf2#X1.kd2#Z1!nf2(6/x2&hs3.Xd2.kd2.kx1.eh2#Z1(5/O$aM.Wd2#G#0(3/5&f\
8#Z1#Y1.Xd2.bY2!nj2(5/N&qD#i1#c1.fY2$cA$0$g1$e1$v5.XY2(5(4/1&yp6#i1.fY2!lk2#Z1.tg2.bY2!tj2.ee2.kx\
1!ui2#X1!yf2(C/Z6$aM#H.uo2!qq2(3/8&~p6#c1#b1.vo2.wg2.Zm2!jp2.hm2!rq2(8/0&_p6#c1.hm2.wg2.Zm2!_q2(5\
/W2$aM.ll2#H#5(3/3&f8#a1#Z1.Zm2.hm2!Wt2(5/1&Wq6#a1.Zm2.hm2!at2#j1(5/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Rate.mono 1 WH&lY7#G#D#A.hE$cA$0$g1$e1$v5.dE(\
5#7(6/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Rate.substitute 2 fI&yM/~8&vk7#6.WM(2/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Raw.Rel.symm 1 k3.W3$Y7,~2H,k2H&qm1#6#5#4#2,p\
2H#0<1Q(6&qm1#6#5#4#3,l1H#0<0Q(6(4^/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Raw.Rel.zero 1 k4._3&qm1#7#6#5#4,s2H#0<0Q(6^/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Raw.edge_equiv 1 hL$rB#A.tG.nE._G.qE.hF.mF!ZK\
(8/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Raw.edge_label 3 aJ$aZ1.tG.oE$_6#5.qD(2(3/c2$\
rB#7.iG.oE.pG.rE.iF.nF!ZK(8/q1$rB#7.rL.oE.yL.rE.iF.nF!zM(8/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Raw.edge_ne 2 s3!r3/j6$sA#9#7(2/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Raw.edge_pow 4 j2$_T#5#1#0(3/m3!z5/wN$rB#8.hR\
.fM.sR.oM.lN.uN!lT(8/~2$rB#8.bU.fM.iU.oM.hO.kO!zV(8/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Raw.exists_ne 1 h7$Wt1.l3.b7(2/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Raw.format 1 j7$Xh5#B#A#8(3/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Raw.label_drop 4 k8$fz5#9#1.W8(3/wE!eN/kM$uX1\
#N,ui1F.Zh1.bh1.Wh1(5/d1&uz8#L#H$w1.xA#L.zQ.sc1.xA$u5#M$F,xAH#0#1(3$m8#H,WOH,eOH#4#0#1(6$cr9#H#J#\
M,hQH,od1H#0(6,ef1H(5^(5.ff1!ak1.fd1$w1#I#L$__2#L.nX1(2.dV#I$u5#M$F,xAH#H#1^#1(3$m8#H,WOH,eOH#4#H\
#1^#1(6$m1#M%1$uA#M,od1H(2(3$m1#M%0$i2#M$xm1#M$lW1#M$pO#M$~J#M,oX1H(2(2(2(2(2(3(5^(5!zk1.qT!aX1.u\
Q!mk1!xj1(D/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Raw.label_le_bits 5 W5$bO/4!a5/q2$x1.g7.n6!s7\
#3(4/aH$rB#I.bM.lK.iM.oK.vK.~K!uN(8/9$_J.~8#I|.~8#I|$S^.wD._D.fF!eP(6/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Raw.label_ne 2 w3!v3/i7$sA#A#7(2/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Raw.label_pow 4 n2$_T#5#3#0(3/n3!Y6/nL$rB#9.a\
P.mK.lP.vK.sL.~L!hR(8/x1$rB#9.aS.dM.hS.fM.iM.lM!bT(8/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Raw.map_edge 1 XA$p4.g4$ft1.b4.u1.n2!n9(4(2/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Raw.map_label 1 WA$p4.w6$ft1.h4.y1.v6!m9(4(2/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Raw.map_one 1 z4$nT.h3.p3$kf3#5$s7.d3#2#1(5$k\
f3#5$s7.l3#2#1(5(4/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Raw.obj_zero 1 ~7!_7/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Raw.power_obj 1 w4!n4/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Raw.select 3 s7$fk3#H.o5(2/XD$Zu4#G.kA#E.yA.X\
B#4(6/j3$Y1.sC.uF!hG!bO(4/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.ShortEntry.mono 1 v7&fO/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.ShortEntry.mul 5 q8$gB#9$3.b3.m2#0#7#6(7/e1$z\
I.s5.Y6(2/i4&y8/v3&rx7.Z6!XH.t5.rA!_F.tA!gG$ZU$3$uS$3$qS$3$pS$3$vS$3$xR$3$_S$3$dO(2(2(2(2(2(2.s5(\
3(8/1&qx7.u6.t5.Z6!z9.a5.v5.b6!jE!aI(9/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.ShortEntry.one 1 h8$iK#3$3.t2.X2#0(5/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.ShortEntry.sum 4 kD$kF#8$3.Z3.k2(4/g4&y8/aB&y\
8/5&un8.fK.YO!vO.r8.oK!wK.Z5.pE.rE!yH.rJ!YT!dN!hR(E/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.ShortEntry.zero 3 W7$gH#4$3.r2.W2#0(5/~2&y8/3\
&nu5$s8$3$eg1$3.t7(2$m1$3%0$i2$3$eG$3$Z8$3$a8$3$kP$3$Xa1$3.t7(2(2(2(2(2(2(3(3!u7.b4!ZA.j3!X7(6/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Single.powers 5 XV$YzA$0.vT.qR(3/x1&w8.rR$_P$\
0.qV(2#H(3/4&v8#H.rR!zW1(3/k9&Yl2#J.he1(2/b4!sk1/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Single.rate 2 nJ&Zy2#6#5.XC$cA$0$g1$e1$v5.zB(\
5.f8.~C.xG#C(8/0&Yy2#C.f8.~C#6.XC!nJ(6/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Supplied.mul 2 mX1&rq4.oV#K#B.qV#J#3.dS!pW1(8\
/xH&sq4#T#R.~e1.mh1.bl1!nn1$w1.bM#T.oP.yP.bM$mf3,kZ1H,mZ1H#U,sZ1H#E$nB#I#A#0(3(1#6$a9#I#A#0(3(1,Z\
d1H(7^(5$w1#H#T.oP.we1#H$w1#A#U,oPH,hh1H#A$mf3,kZ1I,mZ1I#V,sZ1I#F$nB#J#B$lB#J#B#1#0(4(3(1#7$a9#J#\
B$lB#J#B#1#0(4(3(1,Zd1I(7^(5^(5!vj1!ep1.ke1!Yh1.ne1!gi1(E/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Supplied.overhead 4 mC$kf7.mA.sB!aC(3/sU$uX1#\
C,vg1F.se1.ue1.oe1(5/P&Yc2#A#8$w1.hC#A.gX1.mX1.hC$u5#B$F,hCH#1#0(3$s4$F,hCH#1#0(3(1$jv2#B#A#9#6#0\
(5,Yd1H(5^(5.Zd1!ph1.~W1!Wi1$w1.hC#A.gX1.mX1.hC$E#B#B#B.hV$jv2#B#A#9#6#0(5$u5#B$F,hCH#1#0(3$s4$F,\
hCH#1#0(3(1.hW1.qW1(5(6^(5!gh1(9/W3$Xh5#A#9#8(3/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Supplied.pow 1 ZJ&Yc6#4.~D.xF!ZI(4/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Supplied.res 2 sF$x1.bF.WE!oF#2(4/~X1&Xq6#R#P\
.xa1.Zh1!dh1.um1.tf1!ln1!mk1(9/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Supplied.single 1 iH&mY7.v8#A#3(3/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Tests.of_family 1 qK$aM.iE.wI!pK(3/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Tests.of_sum 3 zP&rN#L#I.gM!_O.XG(5/1&pu5#L#I\
.XG.rO._M!~N.dI!oL!zP(9/4&ou5#J#G.sG.gG!bH.r9!rF!YQ(8/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Tests.ticket 2 by1&tx7#Y1#V.Zu1!Zy1.ts1.lr1!v\
t1!yx1(8/5&sx7#W1#T.vl1.~i1!sm1.ui1!vk1.~m1!fp1!ey1(A/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Tests.trans 4 cS&y8/X2$aM.aM.zS!dU(3/~9&tb1/7\
&Wd8$c7$1$0$0$Y9$1$0$wI$0$sI$0$~J$0.xU(2(2(2(3.pb1.yB(6.ld1.yB!Yd1.dV.WV!sV.sW1!yc1.fM.dP!fS!he1.\
bM!eU!Yb1(G/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Tests.zero 5 WF&J$X1$0.nG.gE(3.eG(2/z1&tb1/a2\
$qI.d9.d9,oIH^$lp1.d1#0(2(3/z7&dX1#9#6$w1#7#9.jM.mM#7,ePH^(5!WR.gN!wQ(6/7$p4.rN!XR(2/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.balance 4 kV&ag9.gR#G!ZV.kR.oR(5/e1&Zg9.vH.hM\
.qM!~N.qH.yI.sJ!sL#A!qW1!fW1!pV(C/Z7!wd1/eB&bg9,li1F.bc1#D#5,bn1F#1$c7$1$0$0$Y9$1$0$wI$0$sI$0$~J$\
0.Za1(2(2(2(3#G#C(6#C;ho1F,en1F,Wo1F;Zo1F;fo1F$c7$1$0$0$Y9$1$0$wI$0$sI$0$~J$0.Za1(2(2(2(3#G.Wc1(6\
.Wc1;wm1F.ng1,tl1F;~l1F,Yn1F;on1F;qm1F!sh1(N/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.bits_two 4 m3$gh1.D(1/b2&gn1/1&p5.a2$en2.y1.p\
2(2!o3!t5(4/D!W6/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.buy_iff 2 iG&x4.wE.hG(2/kA&~M.eP$cA$0$g1$e1$v\
5#1(5#8.cP.hQ(5/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.coin_large 4 jM$_T.ZK$x9.ZK$kS.YK(1(2#1(3/f2$\
b_3.ZK#1!rO(3/v2$gh1#1(1/Q&ce3.zB.dS#0.yO.yP._P!bQ!sR(8/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.coin_unit 1 q5$WD$1$t9$1$YD(2(2/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.elastic_of 1 ol1$odB.mY1#I.Xh1.uY1;jl1E(5/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.instCommMonoidObj._proof_8 1 u8!t8/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.instMulObj._proof_1 1 rh1$Y1.g2.n2!f3!qh1(4/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.instNoZeroDivisorsObj 1 zI!yI/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.instNontrivialObj 1 t3$sA#3#1(2/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.mask_basis 1 yX1$uX1#E,lX1F.gT.iT.lW1(5/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.masked_word 1 rN&de3#8#6$n8#8.~I.wD(3.eN(4/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.rate_mask 12 kM$WD$1$t9$1$YD(2(2/c4$bO/2$pE$0\
$g1$e1$v5$fB#E(6/gX2#4#1#2(2/aD&kh5#g1#e1$nE.oh2#g1,qp2F.Ym2.nn2(5.Wq2!rq2.dm2!gp2.m~2.c~2!aW3.nr\
2!_t2.ul2.oX3!xe3.av2!dy2!i_2!wd3(J/x3$_T.rt2;Yj3F#O(3/tK&ff5#i1#g1.kw3.zv3!sX4(5/j5$wY2#c1#N#b1#\
L(4/m6$pE$0$g1$e1$v5$fB#N(6/4&nh5.wf4!wi4#P.uh4.xh4!_j4(6/x2&mh5.zb4#O.jf4.lf4!wm4#N.~Z4!ag4(8/0&\
lh5.zb4#O.~Z4!ym4(4/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.rate_multiples 15 ZL&Zc6#3#2#7#5(4/T&W8#1#0(2\
/WM$WD$1$t9$1$YD(2(2/q2&W8#F#E(2/dm1&ac6#1#s1#X1#E!__2(5/y7$bO/d1$aM#E.z~2#0(3/5&bc6#h1._i1._~2!c\
e3#d1.m~2!gd3(7/mN$aM#F#a1!w~3(3/Z1$aM.aW4#4#0(3/B&hn3#c1#b1.bW4.nW3!~W4(5/1&cc6#q1.~~3#c1.bW4#5.\
Z~3!z~3.nW3!hX4(9/L$aM.rk3#5#2(3/7&hn3#d1#c1.nX4.qX4!ZY4(5/b4&dc6#e1.nY4.WZ4#0#s1._r1#1(7/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.rate_of_exact 2 qU&kW2.aO.cH.wO!hU#A(5/0&Yq6#\
A.cH.wO.aO!qU(5/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.rate_splice 3 hA&nY7#1#0(2/pW1&W8#C#B(2/xX1&o\
Y7#K.ca2(2/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.some_le_average 2 f9&tD.b6#3.k2(3/v1&sD.q7.k2\
.s6!d7.k3!YB!f9(7/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.splice 2 q9&yM/lG$Y1.e7.w7!o8!ZQ(4/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.stretch_bound 7 rn1&vx7.th1.yk1#0.eb1$cA$0$g1\
$e1$v5#7(5#D!Xl1(7/L&ux7#8!eo1.bh1.eb1.th1!ni1#D!rn1(8/i7$ow8.wD.kR.ls1.us1.ft1#A#2(7/tA#0/xY1&xx\
7.jZ3.rq2.pq2.Xb3#L(5/0&bl5.hY3.jZ3#L!aa3.pq2.rq2!id3(7/3&wx7.ms2.jx2#2.ps2.nW3!fX3.gw2.hv2!ax2!r\
~2!t_2.pq2.rq2#L!ld3(F/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.stretch_finite 9 uC$hw8.o5._8.uA.~A.kB(5/WV&X\
d8.WY1.XV!uh1$w1#S$0._b1.xY1#S$E$0$0$0,wb1H#L#0(1,WY1H(6^(5$w1#S$0$x2.xY1.Xc1(5!hg1!zg1.oX1!Zg1(9\
/pH$xw8.pt1.ns1.zt1.cu1.vu1#8#3(7/yL$wk2.md2.Xg2.ij2.pj2.jm2#9#5(7/n1&Zd8.se1.dn2.qm2.um2!xq2$jo2\
.xi2.Xj2#S$sn4.qj2.md2.vj2._j2.jm2$aw4.md2.md2.md2.ud2#9#5(6(6(4!ip2(7/R&Yd8.ke2#D!pr2.me2#C!sr2.\
ei2!jl2#I$aw4.pa1.pa1.pa1.bc2#7#3(6(1!~q2(A/bc1$k2$xk1.ge1.vv3.hw3(3$xk1.Wf1#3.zw3(3$Wf3#Y1#W1#X1\
#U.sv3#3(6#2(4/Z1&ad8.Yu3!mu3$w1#T$0$x2.dd1#T,jt3H^(5!ry3._s3!gu3.at3!ly3(8/k1&p8.jz3._s3!d_3.at3\
!m_3(5/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.tx_of_exact 7 rW1&yM/oA&A#1#0$G$0$P.kd1(3$Y1$\
V$0.lw2$m1$0%0$i2$0$u2$0.ls2(2(2(3$G$0$t4$0$l5$0$m5$0$d6$0.yd1(2(2(2(2.kd1(3(4$V$0.lw2$m1$0%0$i2$\
0$u2$0.ls2(2(2(3.kd1(4$p5$0.yd1$e1.we1.kd1(5&vB.id1$cA$0$g1$e1$v5#8(5(2(4(4/_i1&L$X1$0.yw2#E(3$cA\
$0$g1$e1$v5#E(5(2/i1&wn8#7#6.jy1$G$0$P.ly1(3$_5$0.yd1.ly1$mA$0$v4.ly1.Z1&vB.jy1!du2(2(5(4$Y1$V$0.\
lw2$m1$0%0$i2$0$u2$0.ls2(2(2(3$G$0$t4$0$l5$0$m5$0$d6$0.yd1(2(2(2(2.ly1(3(4$V$0.lw2$m1$0%0$i2$0$u2\
$0.ls2(2(2(3.ly1(4$p5$0.yd1$e1.we1.ly1(5&vB.jy1!du2(2(4(6/d2$pE$0$g1$e1$v5$fB#6(6/5&vn8.oy1;_x2F#\
7.jy1$G$0$P.ly1(3!qv2(6/F$Y1.oO.sS!fT!ny2(4/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.word_singleton 3 v8&nW2#1(1/jA&oW2#6(1/gS&pW2\
#L#E#6(3/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.word_unmap 3 jd1$wk2.oQ.YP.qZ1.xZ1.ja1#5#3(7/\
u1$ZzB.oQ.~d1#5#3._e1#0(6/W1$XzB.oQ.nf1#5#3._e1#0(6/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.words_light 6 mC$bO/2&w8.YA$_P$0.kB(2#4(3/5&v\
8#4.YA!pC(3/z7$yY2$0.kB$e1!mK$oH!mC#3(7/4&ee3#A#8!iH#C$bW4$1.gE.eF(3(1!cH.bE!xK(7/f3&fe3#A.gM.wM.\
zM!sN(5/
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.words_pad 2 l6!k6/v7$wc3#9#5#3(3/
OAI.NumberTheory.Transcendence.Schanuel.ThermalPrice.ScoreSystem.add 4 iA&W8#1#0(2/Yn2&qh5.vr2#U.\
wv2(3/6&ph5.zn2.xm2.Zn2!wp2.tn2!rx2(6/7&oh5.rY2.sW2!_a2.nY2.jW2!iZ2.uX2.dj2!ek2.We2.pg2!ii2.yk2.l\
e2!hm2!qf2!Xg2!vx2(I/
OAI.NumberTheory.Transcendence.Schanuel.ThermalPrice.ScoreSystem.penalties._proof_1 2 a7$tA$0$W7(\
2/g2$tk3.i5.u5!X9!k9(4/
OAI.NumberTheory.Transcendence.Schanuel.ThermalPrice.ScoreSystem.pick 3 xT&hX1.cD#0(2/hD$cS$0$WV(\
2/w7&iX1.qi1#H.oi1#0(4/
OAI.NumberTheory.Transcendence.Schanuel.ThermalPrice.ScoreSystem.saturate 7 k8$tA$0$W7(2/wG&qu5.n\
G.lH.uP#0;ZPF(5/p2&ru5.nG.lH.uP#0;tRF(5/gH$cS$0$WV(2/b1$xnC$0$W5.dI!hj1.pe1!jk1(6/4$x1.kg1.ng1!lk\
1#1(4/s2&su5.Wd1$os2$1.~l1.~l1$ae4$1.~l1$iX9.~l1$Zm6.~l1$Xu9#I.cm1#I$jm5^(3(2(2(3#2#5#8(7#0.uf1.p\
e1!yl1(6/
OAI.NumberTheory.Transcendence.Schanuel.ThermalPrice.ScoreSystem.score_approx 1 mO&bd8#2#1$c7$1$0\
$0$Y9$1$0$sa2$1$0$dh1$1$hA(2$kY2$1$0$hA.aM(4(4(3$m1$1%1$uA$1$wE$1$aC$1$jE$1$hA(2(2(2(2(3#2(6!fM$c\
7$1$0$0$Y9$1$0$sa2$1$0$dh1$1$hA(2$kY2$1$0$hA.aM(4(4(3$m1$1%1$uA$1$wE$1$aC$1$jE$1$hA(2(2(2(2(3.nD(\
6.nD!cM.XH.vG!gJ$c7$1$0$0.fK.mK.gF(6!nL!eL$w1$s7$0$x2.W8$s7$M$0$0$0,Y4H#5$wo9#9#8#7#6,_AH#1(6(1#3\
(6^(5!ZJ(F/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.Factors.rowMap_entry 3 jI&tq4.i2.sG.p\
7!YI.xG.b8!hI(7/B&pn1$kZ1#C$2$XC.W2#C$M$2$2$2,v6H$_t4#B$2,X4H,k3H#B$E$2$2$2,d7I#6#5#1(2$E$2$2$2,f\
2I$zo9#E#D#C#B#7#1#3#0(8$_o9#E#D#C#B#7#4#2#0(8(6(6^(5$~t4#A$2,X4H,m5H#A$E$2$2$2,d7I#6#5#1(2$E$2$2\
$2,f2I$xo9#E#D#C#B#7#1#2#0(8$yo9#E#D#C#B#7#4#3#0(8(6(6^(5(6^(5.r7.d8!uI.y2!mI(6/a6&mf3.g6.d8!uO.e\
5.r7!~M(6/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.Matching.eventually_clear_term 27 ZS&\
cd8#D.tM.vM#C#6!xP(6/iT&ed8.Zb1.zt1!qu1.ut1!uu1!Xv1.ta1.xo1(8/3$uP.p3$2.s3.x3.~o1.hs1!nv1#C(8/v1&\
ed8.Zb1.zt1!qu1.ut1!uu1!Xv1.ta1.ip1(8/3$uP.p3$2.s3.x3.mp1.rw1!lx1#C(8/u2$p4.tb1$k2.tb1.nu2.tu2#5(\
4(2/N$p4.Zc1#0(2/9&dd8$q2.p3$2.s3.x3$wo3$2$2$dB$E.m2.m2.m2.h4.ta1$~o9$d_3.m2.W7$d_3$d_3$Wp9#5#1#0\
(3^^#L#K#J(7(6(4#C(6._b1.cj1#2.tw1.mw1#1.mr1!hw1.pr1!Zy1!uy1.Wc1.fc1!b~1.Xp1!qv1.op1!ox1(J/c3$qM.\
m2.qt1.xo1.Zb1!jY2(5/3$qM.m2.qt1.ta1.zo1!qY2(5/N$qM.m2.qt1.ip1.Zb1!jY2(5/2$qM.m2.qt1.ta1.kp1!mZ2(\
5/O&gd8.fc1!ha2.Wc1._b1(4/9&fd8.Wc1.fc1._b1!ia2.Xp1$q2.p3$2.s3.x3.yW2#C(6!yY2.op1!tZ2(9/_7&hd8.bg\
2.me2.pg2!zg2.qe2!oi2.yd2(7/w2$tiB.zd2(1/W3&id8.vn2#0#7.YO.tM#5#E#D(8/l4&kd8#I#B#2#1(4/B&jd8.ta1$\
a1.m2$1.m2.Z5.p6$M$1$1$1.J#2#B(6(6!Yt2.cq2.eq2.ft2.ya1.Zb1(8/3$uP.p3$2.s3.x3.cb1.iq2!kt2#C(8/A&jd\
8.ta1$a1.m2$1.m2.Z5.p6$M$1$1$1.J#2#B(6(6!Yt2.cq2.eq2.ft2.ib1.Zb1(8/3$uP.p3$2.s3.x3.mb1.nq2!zt2#C(\
8/U&mZ1.Wc1!yu2.fc1(3/tL&ld8._f3.bl1._z2#0.xf3.dX3#1.Yg3!ok3!zi3(A/6&X2.dc3!uk3(2/yH&vD.pu3#0.ft3\
!wW4(4/1&nd8.or3.yq3.Zr3!ls3!yW4(5/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.Matching.residual_sign 7 p8&sm1#6#5.f\
6.x5!W8(5/YC&tm1#A#9.qI.wF.dJ(5/v1&vm1#A#9.pE.kG!qL.rE(6/Q&um1#A#9.pE.rE.kG!mM(6/q3&lX1#A#9.wF.kG\
.rE!_Q(6/_F&xm1#C#B.xV.Ya1!xd1.wa1.~Z1.vc1(8/1&wm1#C#B.bW1.~Z1.Ya1!pa1.vV.xV!~g1(9/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.Matching.weightPoleApprox 18 nA$_b1$1\
$1.X7(3/i4&ge3.a7.W9.z7!fD.e6.d7!lE(7/t3&he3.eG$n8.o3$kc2.o3.xG(2.dF(3!nI.rI(4/yF&ie3#3.wU._U.xP#\
1.oU(6/hH&je3.aj1.uj1(2/y8&ke3#5.ir1.lr1.nu1#3.Wr1.mq1#1.kl1(9/iA&le3.lY2.nY2.wY2._Y2(4/b1&me3.wa\
2.za2.gb2.lb2(4/m5&ne3.a~1.c~1.xe2._Y2(4/h2$gB$2.o3.lF.uF.cG.ef2.gf2(7/l1$cM$2.o3$dB.rg2.cG.y_1.v\
a2(7/Z1$kF$2.o3.lF.uF(4/Z1$iK$2.o3.lF.uF.cG(5/C$cM$2.o3$dB.rg2.cG.y_1.ya2(7/F&pe3.if2.dl2.fl2!im2\
.kq2.oh2!pq2.wm2!yn2!nq2.mh2!fq2.Zg2.lb2(E/C&oe3.if2.Zg2.lb2.mh2.oh2!Xr2(6/r3$zZ1$y1$1.ws2.lv1!_u\
2$_6$1.mv1(2(6/m2$zZ1$y1$1.pv2#H!mx2$_6$1.hs1(2(6/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.PoleApprox.coeff 3 Ym1&eE#9(1/v1&sh5.\
XW1#9(2/k5&rh5.rq1#C.bW1#0.hb1(5/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.PoleApprox.constant 1 WP$qs2$2.f9$lH.\
XI.aC(5/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.PoleApprox.mul 4 rE&Zq6._B.YC.ZD!iE.p\
A!s4.k8!d2(8/iP&cq6#I.YG#H.pG.ba1.fa1!We1.zZ1!mc1.xZ1!tb1(B/4&bq6#G#F.zW1.tY1!hZ1.tP!be1.vV!uX1(9\
/0&aq6.tP#G#F.yT!de1(5/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.ann_mul_normal 14 Wu1$Y~1#F.WY1.bY1._\
g1.Yh1(5/x1$g~5#F.yn1.bY1.ac1.Xc1(5/h4$btC#G#F.a_1.gZ1!sz1.~b1.Xc1(7/H$ve6#F.yn1.ac1.bY1.Xc1(5/N$\
Y~1#F.WY1.ac1.z_1.cc1(5/Z2$g~5#F.yn1.bY1.Xc1.kc1(5/V$Z~1#F.WY1.z_1.cc1.kc1(5/o3$YV#F.yY1.mt1.do1.\
ot1.cr1!mW2!ec2(8/W3&vi6#G#E.hc1(3/G$Z~1#F.WY1._g1.Yh1.bY1(5/9$ve6#F.yn1.ac1.Xc1.bY1(5/M$YV#F.yY1\
.lf2.ls1.of2.ss1!bg2!xg2(8/Q$YV#F.po1.nd2.ns1.pd2.us1!ph2!sh2(8/M!ji2/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.ann_mul_normal._proof_1 1 c1&n2.L.J$e\
N.J#0(2(3/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.annihilation_apply 5 bO$q6.rJ$qt4$1$y\
I.xE.oF(4(2/b1$p4.yJ!aP(2/a2$fh5.xE.oF.xE#1(4/n5!yW1/n3$jk1.pF.sF$tmC$1.V.c1.mF.oF.xE;ja1F#1(8#7.\
YG.jF(6/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.annihilation_mul_apply 1 kE$rP#8.qA.d\
A!bE.gA(5/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.annihilation_mul_creation 19 sV&pp1#7\
#6.XU.lV(4/1&re3#7#6.jS.lI!rT!tV(6/WB$q6.gg1$qF.fg1$_6$1._X1(2(2(2/x3$fh5.Wi1.ki1.Wi1#2(4/U&_m1.l\
j1!nl1.li1(3/D&ue3.sj1.lj1.li1!rk1.ii1!Xk1!ql1(7/l2&se3#A#9.WZ1.pc1.lc1!Zn1.vZ1.sZ1!fc1.iZ1!Xc1.j\
a1!wn1!wm1(E/x5$Xp9.Wi1.ki1.Wi1#2(4/2&ue3$bf3.Wi1,cZ3D(2.lj1.li1!ku1.nt1!au1!ql1(7/S&ve3#A#9.WZ1.\
pc1.lc1!Zn1.vZ1!Xv1.iZ1.gZ1!vp1.ja1!wn1!tu1(E/cN$p4.em2#4(2/Z7&xe3#D#C.xq2.qq2.uq2!ps2!~s2.nq2!ds\
2(9/I&ye3#D#C.xq2!Zu2.nq2!ds2(6/fD&_e3#E#D.wz2.hy2.jy2!eY3.tz2.Wx2.Yx2!fX3!qb3(B/Z2&ye3#E#D.wz2!c\
d3.tz2!Xd3(6/2&ze3#D#C.qq2.tq2.ox2!Wy2.Zq2.jq2.tv2!hw2.vu2!qy2.ru2!hx2.xq2.uq2!ps2!yx2.nq2.lq2!pv\
2!Zw2!yd3(N/Q&~e3#D#C.xq2!Zu2.nq2.Zq2.lq2!pv2!fe3(9/5&we3#B#A.u_1!cZ2.gy1.zZ2!gj2.~y1.da2!mo2!ye3\
(B/9&qe3#6#5.r9.cH!bJ.o9.nE!lG.n7!mC.e9!bf3(C/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.card_channel 2 z6&qc4.o5#2!b6.s4.x2!p\
6.p4!x5(8/b5&pc4.u1.p4.s4!_4#2.x2!z6(7/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.card_label 1 f4&o2.m3._1!~3.e1!s3(5/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.card_le_weight 2 v3$x6$1.A.a1$ys4$1#0\
(2(4/e1&v3.a1.A!v3.X2!X5(5/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.coeff_clear_pow_multiplier 11 wN&th5.\
t3(1/q5&vh5.uJ!cT.fS.aL!_S.wO!mS.tO.YK(9/e2$gB$2.4.fK.mK._K.eU.gU(7/j1$cM$2.4$dB.X2._K.cU#1(7/b1$\
kF$2.4.fK.mK(4/Z1$iK$2.4.fK.mK._K(5/o2&uh5.tO.wO.uJ.YK.aL!lT.XL!da1(8/n9&eE#3(1/D&xh5$q2.J$2.M.R$\
wo3$2$2$dB$E.rF.rF.rF.hj1.rg1#5(6(4#3(6.Xi1!xl1.uj1!sl1.eN(6/M&wh5.xg1.eN.uj1!ak1.vc1.Xi1!pm1!Zm1\
(8/7&WE.fF.XH!_H.x5!Xn1(5/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.coeff_field_pair 14 dM$~g4$2.y6$jh1$2\
$hf2$2$Zk2(2$Yk2(3.c3#0(5/t1$mr9$2.hN$hx4%2!zN(5/I$rB$2.tF.qI.xF.tI.c8.u2!dO(8/k1$rB$2.~O.yI.YP._\
I.c8.pI!wP(8/9&WE.dE._F!oG.g8!gQ(5/kI$ik1$2.ph1.sh1.de1.u2!hi1(6/9$rB$2.ge1.~f1.je1.Yg1.fd1.u2!zi\
1(8/~4&hc6._m1.bm1.Wm1!~n1(4/O&mZ1._m1!wo1.bm1(3/H&ic6.Wm1.bm1!kp1._m1!zo1(5/2&gc6.dC.sj1.lf1!al1\
.ak1!el1!np1(7/k2&jc6.dC.sj1!gq1.ak1!kq1(5/4&fc6.c8.hd1.tR._R!bs1.vb1!We1(7/5&ec6.tT.c8.kV!rW1.tR\
._R!hs1(7/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.coefficientIdentity_of_truncated 11 e\
B&eq6.Z7.c7#C#0(4/V&zE/2&dq6$t2$1$1$1.t6$E$1$1$1.lK.g9#C(6.g9(6#C!fC.s7.m7!y7!fB(7/YQ&_D.~W1.lX1!\
vY1.aW1!ic1(5/gW1&oX1.db2$_E.cb2.c9!hc2(3.Yb2(3/5&nX1.Yb2.db2!vc2(3/z6&fq6.vf2.fb1#I#4#3#0.YV.nf2\
$_K.XV#S#1(3(9/~3&gq6.k1.w6$_K#5#D#3(3#M(4/fH&iq6.e_2#N.gA.e2.j_2.pV.WY1!bZ3(8/7&hq6.op2.lr2!cy2.\
Xq2.is2!eZ3.ho2.up2(8/A&l1.tv1.aw1!~x1.lq1!tZ3(5/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.creation_mul_creation 12 XZ1$q6.oY1$q\
F.nY1#3(2(2/F$ea1#E.YR.WQ.ZW1!gZ1(5/f1&vz8#D#C.YV!~Z1.sT!vZ1(6/nC$aZ1.gl1.wj1!Xn1(3/c8$aZ1.Xu1.dt\
1#1(3/dD&ye3#C#B.ea2!vb2.ba2!rb2(6/g5&_e3#C#B.ea2.uY2.wY2!vd2.ba2.aX2.cX2!rd2!ci2(B/2&xz8#B#A.oz1\
.rz1.zX2!jY2.Wz1.gz1.r~1!lW2.Y_1!lX2.c_1!XZ2.wz1.tz1!vX2.lz1.iz1!n~1!fY2!cW2!fi2(N/Y2&~e3#B#A.wz1\
!vj2.lz1.Wz1.iz1!n~1!kj2(9/Z1&yz8#B#A.wz1.oz1.tz1!vX2.lz1!uk2!al2(9/A&zz8#B#A.lz1!uk2.wz1!vj2(6/4\
&wz8#9#8.tf1.og1!ax1.te1.dg1!is1!Wm2(9/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.differentiated_kernel 4 xQ&pr4#6#5#3(\
3/Y6&cg9.n4.xC.kE!iF.m7.XD!dE$X1$2$u1.mN(3$_E.WD.mN!cP(3.xB$X1$2$u1.aR(3.q7$_E.fR.cR!rW1(3$_E.aR.\
iR!aS(3(E/3&as2.e5.i5.m5$dh5.r5$d1$2$2$2.W2$M$2$2$2$p8$2$uL(2.p3.Y2(6.p3(6(2!XX1(5/g6&dg9.e3$_E.d\
3.iY1!mZ1(3.s3!ia1.a3.i3(6/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.empty_mem_states_nat 2 u3&qE/H$ru3#0(\
1/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.eq_or_weight_lt_of_pascalMinor_ne_zer\
o 10 xK$mo1.bB.eB#0$2.wF.pD(6/jC$dp7.xP$2.dS.aU.uS$ou3$jh1$2$hf2$2$Zk2(2$Yk2(3(7/a2$Yi2$2.jY1.fY1\
.rY1#2(5/t2&xm2.kb1.zZ1#1(3/D&X2.~Z1$_E$gj1.kb1.zZ1(2.Xb1!dc1(3(2/R#0!qc1(1/_G$on1/a4&tWA.~V.Yx1!\
tx1!vx1(4/5&sWA.cn1.np1!Yq1.un1.mq1!ir1.bs1!us1!ty1(9/w1$q6.h_1$qF.g_1$_6$2.I(2(2(2/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.exists_integral_factors 10 zO$toB#E#D\
#C#B#A#9#8#1#4#3#2(B/hD&Wn1.pa1!Zb1(2/g2$p4.wZ1#2(2/N$p4.Ya1#1(2/F&~m1.lN!jZ1.sY1!xf1(4/y1#1!lh1(\
1/Y1&Yn1.pa1!wc1(2/2&Xn1.lN!mg1.sY1!_i1(4/X6&Zn1.vW1.bJ!xj1.zH;zo1F(5/8&ym1.iR.nR.yR!gS.fJ!gQ.eF.\
yG!kI!XP.YG!cp1(C/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.exists_scaled_dimensions 18 Y7$ro1$0$\
iI$e1#1!v6#0(6/z4&Zd1#1(1/1!XC/h5$xC$0$~9(2/8$ro1$0$iI$e1#C!v6#9(6/5$ro1$0$iI$e1$f~5!v6#0(6/4&Zd1\
#B(1/u1$tA$0$W7(2/e7&qW2#E#D#C#9(4/Q&rW2#D#F#E#9(4/qN$_J.sm1.sm1$S^,cl1F#5#4#3(6/s8&tW2.tu1.ns1.p\
s1!rv1.gx1.qt1.st1!sx1.Ws1.kw1!Xv1$n8$0.pu1.cV(3!dx1!ww1$G$0$P.i7(3(F/r4&sW2.bh1$G$0$P.i7(3.qh1.y\
h1.li1.ui1!hy1(7/k7&uW2#G#F#E$G$0$P.q7(3(4/f9&vW2._Z1(1/m3&xW2.tu1.ns1.ps1!rv1.gx1.qt1.st1!sx1.zp\
2.kw1!_q2$n8$0.pu1.cV(3!dx1!ww1$G$0$P.i7(3(F/u1&wW2.ko2$G$0$P.i7(3.qh1.yh1.li1.ui1!hr2(7/m2&yW2#G\
#F#E$G$0$P.q7(3(4/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.fullContractions_cons 3 vh1$tp2#9.lg1\
.eZ1.tg1.oZ1.oc1.bd1!iZ1(8/n5$dlC#9.Yd1.eZ1.oZ1.Wj1.oc1(6/F&wk7#5#4$us3.ZA#5.l1.wB.ZA,nPH^(5!wR.k\
D.bK!XM._A.sC!vI!qR.dN!ld1.z9!on1(F/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.fullContractions_cons._proof_2 1 c1&n\
2.L.J$eN.J#0(2(3/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.fullContractions_eq_det 3 iC&zE/b8&jX\
1#7#6.m6!mK(4/yZ1&kX1#9#8.aN.ZW1.lb1!ec1.eS!ju1.nO!ea1(A/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.fullContractions_kernelNumerator 4 qd\
1&zo1.qX1.vW1!kd1.zT!nb1(5/p4&zm1.bN.fg1.XP(3/1&uu5.bN.re1.XP.vd1!fi1.be1!ag1(7/5&tu5.xI.mM.oM.~T\
!ji1.dO.yR!kS!mT.xN!wU(B/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.kernel_unit 5 ~D&xn8$qk5$2$1$X1$2$u1$\
gj1$M$1$1$1,Z9H%0#0(6%0(2(3^(2.o8!cB.w6!_D(5/L&yn8.o8$qk5$2$1$X1$2$u1$gj1$M$1$1$1,Z9H%0#0(6%0(2(3\
^(2!lE.w6!_D(5/xJ$cB.fO.fP.fO&zn8#2#0(2^.fP&_n8#2#0(2^(4/w6&~n8.qb1!cd1.nb1!~c1(4/b3&Wo8.qb1!ig1.\
nb1!cg1(4/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.kernel_zero_equal 5 g9$rB$2.d2.s2.g2.\
w2.X1.N!~8(8/u1&ku2.hA!_A(2/s6&qg7#0(1/M$rB$2._F.kC.XG.mC.X1.N!hI(8/g1&_z8.dG.aG!zH.yC!nI$dh5.B$d\
1$2$2$2.pE.rE.N(6(2!xH(7/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.label_nonempty 1 o2$Yo7$1.s1!n2(3/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.label_weight_le 1 W4$c6.k3.r2$vw1.h2#\
1(2!~3(4/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.laurentCrossingIdentity 5 m7&vWA.u4(1\
/M&uWA.W2.o1!h3.b2.r1!_3.s1!b8(8/mn1&xWA.pN$w1.ze1.fF.ar1.bf1.js1(5.gs1!ev1.qr1!tv1.hg1!Wv1(8/M&g\
E$q2.gq1$2.yE.kq1$w1.ze1.gq1$vI$2$2$XC(3.bf1.vp1(5#8(6.pq1!kw1.lg1!bw1(5/S&wWA.lg1.Yi1.tP!hx1.jP!\
nk1(6/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.mixedNormal_coeff 34 jD$rB$2.b8.o6.e8\
.r6.e7.n6!YD(8/q6&wD.sF.s5$_E.rF.r5!hH(3.n4!oJ(5/q1$~g4$2.J$jh1$2$hf2$2$Zk2(2$Yk2(3.e3#1(5/c1.jh3\
/b1$p4.kN#0(2/A&uD.r8.h8!oC.g7!jD.p5!fC.c6!fO(9/kN&xD.Wh1.hk1!dk1.lk1.~e1!sl1.sk1(7/e3&yD.Yn1!jo1\
.bn1!no1.~m1!Yo1(6/d1&zD.bn1#1!dq1.Yn1#2!Zq1.~m1!wp1(8/p2&_D.Wr1.wr1!bs1.xq1!zs1(5/f9$rE.b9.xV.yt\
1.hw1.iu1.xw1!n_1!iW2(8/3$uP.L$2.O.T.ku1.zw1!kW2#2(8/n9$uP.L$2.O.T.zw1._c2!Wg2#2(8/x5&cE.hz1#4(2/\
A#7.h_1#5.ri2(3/X2&eE#2(1/0$bX3.L$2$2.T.ym2.rn2._m2#2!Yo2!io2(A/X3&cE.j~1#4(2/4#7#6.cW2.ep2(3/9&d\
E.~m2$q2.ug2$2.O.yg2$w1$1.ug2.~g2#3.qn2(5#2(6!jo2.mn2.eZ2!yr2!no2.~t1(8/1&bE.jg2.fh2!ph2.og2.~t1.\
~m2!cn2.hY2!om2.eZ2!_r2(B/v4#1.xu1._u1.ls2.vs2(4/R#0.xu1._u1#4.ks2(4/p2#0.xu1._u1#3.ts2(4/pC&fE.e\
e3!rg3#8(3/2$~g4$2.J$jh1$2$hf2$2$Zk2(2$Yk2(3.e3#8(5/o5$ik1$2.kl3.nl3#5.v3!cm3(6/k1$ik1$2.kl3.nl3#\
4.v3!cm3(6/e3&hE.wj3#4!ao3#8(4/zF&jE.ex3.ox3.fy3$_E.b_3.ey3#0(3.gx3.qx3.kx3(7/Y8&kE.ke4.ox3.gx3$_\
E.hg4.sw3#0(3.fy3.qx3.kx3(7/B&ZE.qY3$w1$1$2$XC#4$1$E$2$2$2,lZ2H$eh5#0#9(2$E$2$2$2,lZ2H$bf3#0#5(2$\
u5$2$F$2$im2#E$d1$2$2$2,b2H,pZ2H$M$2$2$2,db1H$M$2$2$2,db1H$E$2$2$2,W3H,e3H,Xw1H(6,j7H(6,jX2H(6(6(\
2,yZ2H(3$gl1$im2#E$d1$2$2$2,b2H,pZ2H$M$2$2$2,db1H$M$2$2$2,db1H$E$2$2$2,W3H,e3H,Xw1H(6,j7H(6,jX2H(\
6(6(2,yZ2H(2$e_3#8#6$lc1$1$yI#5#0(4(3,n6H(5(6(6^(5!uj4.du2(4/0&XE.xX3$w1$1$2$XC#5$1$E$2$2$2,lZ2H$\
X1$2$u1$gj1#0#9(2(3$E$2$2$2,lZ2H$bf3#0#6(2$u5$2$F$2$im2#E$d1$2$2$2,b2H,pZ2H$M$2$2$2,db1H$M$2$2$2,\
db1H$E$2$2$2,W3H,e3H,Xw1H(6,j7H(6,jX2H(6(6(2,yZ2H(3$gl1$im2#E$d1$2$2$2,b2H,pZ2H$M$2$2$2,db1H$M$2$\
2$2,db1H$E$2$2$2,W3H,e3H,Xw1H(6,j7H(6,jX2H(6(6(2,yZ2H(2$e_3#8$lc1$1$yI#6#0(4#5(3,n6H(5(6(6^(5!tb4\
.du2.qY3$w1$1$2$XC#4$1$E$2$2$2,lZ2H$eh5#0#9(2$E$2$2$2,lZ2H$bf3#0#5(2$u5$2$F$2$im2#E$d1$2$2$2,b2H,\
pZ2H$M$2$2$2,db1H$M$2$2$2,db1H$E$2$2$2,W3H,e3H,Xw1H(6,j7H(6,jX2H(6(6(2,yZ2H(3$gl1$im2#E$d1$2$2$2,\
b2H,pZ2H$M$2$2$2,db1H$M$2$2$2,db1H$E$2$2$2,W3H,e3H,Xw1H(6,j7H(6,jX2H(6(6(2,yZ2H(2$e_3#8#6$lc1$1$y\
I#5#0(4(3,n6H(5(6(6^(5!vj4(7/3&~D.ns2.ex2!sx2.oz2.~t1.X_2!yz2.Yt2!ww2.da2!iz2.na2!k~2.wv1!jw2.mu1\
.~w1!nW2.hY2.eZ2!Xs2!yj4(M/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.mode_lt_weight 1 X6&mX1#2(1/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.normal_matrix_apply 6 mF$rB.F.uE.YD.d\
2.qB.oD.XE!bF(8/xb1$zh2.F.rC.xj1._j1.ud1.gk1(6/l5$zh2.F.rC.Wt1.Yt1.ch1.ht1(6/w1$zh2.F.rC.Wt1.Yt1.\
sx1.nt1(6/tF&_W2.gg2.ng2!xh2.rg2.ow1.av1(6/E&zW2._z1.dT!mW2._W2.fU!wX2.WP!de2.nR!si2(A/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.normal_mul_normal 3 hk1$Z~1#E.vK.dM.s\
O.jL(5/u6$Y~1#E.vK.cM.to1.Zp1(5/mK!jf2/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.pascal_gram_entry 4 m7&zw4.e3!d6.h3(3\
/ZC&yk7.vG.xA!cI.zA(4/4&uq6.jC.YE!mE$w1$1$1$e8.YC.kF(5!yF.aC!tJ(7/2&xk7$X1$2$u1.y7(3$X1$2$u1.aC(3\
$_E.y7.aC#0(3.w8!eB.y8$_E.aC.X8!wJ(3(7/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.pascal_gram_minor 17 pN$Wb3.e4.v7.v7.\
y7$2$xD.sA.v8!oN(9/mf1$Wb3.za1.fg1.fg1.jf1$2$xD.Zn1.rs1!ZX2(9/g1$Wb3.za1.fg1.fg1.jf1$2$xD._m1.ju1\
!kY2(9/2&pE.bq1.ss1!_t1.an1!aX2.eq1.ku1!hx1.fn1!lY2(A/3&oE.an1.fn1.ag1!qY2.Wn1!go1(6/1&nE.ck1.ul1\
.wl1!pm1.ag1!tY2(6/2&q1.ah1.zf1!ai1.ag1!wY2(5/XK&rE$cZ1$2.rq2.tq2.rq2$hY2,za1H,fg1H,jf1H$2$xD$q2,\
lq1H,jq1H,rq1H,yq1H,Wr1H,za1H,za1I$X1$2$u1$gj1$q2,er1H,za1J,hr1H,mr1H,jk2H#1(6$q2,er1H,za1J,hr1H,\
mr1H$aZ3$1$g5#3,ya1J#2(5#0(6(2(3^^(6(6^.ir2(5(1/R&rE$cZ1$2.ol2.ql2.ol2$hY2,xa1H.fg1.jf1$2$xD$q2.l\
q1.jq1.rq1.yq1.Wr1,xa1H,xa1I$X1$2$u1$gj1$q2.er1,xa1J.hr1.mr1.jk2#1(6$q2.er1,xa1J.hr1.mr1$aZ3$1$g5\
#3,wa1J#2(5#0(6(2(3^^(6(6^.nr2(5(1/e3!uk2/a1&vD.il2!~x2.uh2!hw2(4/9&lE.sN.cC#0.eS!aT.YO!ly2(7/w8&\
rE$cZ1$2.zX3.~X3.zX3$hY2,r9H,qb3H,pRH$2$xD$q2,gHH,bHH,mHH,tHH,xHH,r9H,r9I$X1$2$u1$gj1$q2,w9J,r9J,\
z9J,YAJ,ae3I#1(6$q2,w9J,r9J,z9J,YAJ$aZ3$1$g5#6,q9J#2(5#0(6(2(3^^(6(6^.ca3(5(1/h1&vE.jX3.lX3.da3!l\
c3(4/d4&rE$cZ1$2.XX3.kd3.XX3$hY2,e4H,v7H,y7H$2$xD$q2,X9H,~8H,d9H,k9H,o9H,e4H,e4I$X1$2$u1$gj1$q2,~\
4J,e4J,Y5J,e5J,e_2I#1(6$q2,~4J,e4J,Y5J,e5J$aZ3$1$g5#5,d4J#2(5#0(6(2(3^^(6(6^.af3(5(1/n1&wE.zc3.~c\
3.bf3!Xh3(4/7&tE.vy2.x_2!p~2!dW3.Zz2!ti3(6/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.poleApprox_contractionPolynomial 49 X\
R$kF.r4.x4.bP.rK(4/k8&X2.pV$_E.ae1.qY1!ZZ1(3(2/M&rX1.qV.gY1!nZ1$n8.x4$kc2.x4.jW1(2.x2(3!_Z1.Za1.z\
V(7/5&sX1.qV.zV!da1(3/b1&rX1.yT.Zb1!hb1$n8.x4$kc2.x4.jW1(2.x2(3!jb1.Za1.XU(7/9&qX1.yT.XU!pb1.qT.u\
T!ka1(6/p5$ei1$2.~f1.Yg1.bf1.x2$nd1(6/D&uX1.Ye1.df1!ph1(3/t1$ik1$2.li1.oi1.bi1.x2!dj1(6/o1$fW2.x4\
$2$dB.kU(4/b3&vX1$X1$2$u1.qn1(3.hg1$_E.qn1#C!jo1(3.wm1$_E.ln1.qn1!eo1(3.c2(6/n2$ux4#B#2;vq1C(3/7&\
tX1.Ye1.ce1.~c1.zc1!xl1.qT.uT!wj1.yT.XU!br1(B/8&pX1.hG.yI!fJ.sJ!aK.iG!mH.pG!mr1(9/rD$Zm1.lO.yL.yL\
.fM.fM.yO$tc2.lO$2.yL.yL$lH.WO.WO.jO.jO$mX2.lO.yL.yL.xY2(4!cZ2(B(7/w1$gW3$2.yL$lH.WO.jO.WP.vZ2.yZ\
2(8/S&yX1.by1$q2.lO.yL.oO.yO.WP$w1$1.yL.yH._E.Y_1(5(6!c~1._z1.lz1!~b2!jZ2.yw1(8/8&xX1.yw1$w1$1.yL\
.iw1._E.kz1(5.wy1!fc2.by1!Xc2(6/k4&X2.qf2$_E.rr2.qY1!sg2(3(2/7&rX1.rf2.gY1!wg2$n8.x4$kc2.x4.jW1(2\
.x2(3!_Z1.Za1.wf2(7/2&sX1.rf2.wf2!Xh2(3/9&zX1.rd2.ud2!bh2(3/m7&WY1.hg1.wV(2/y1&~X1.Ze2.cq2!iq2$n8\
.yL._j2.x2(3!oq2!kq2.Xe2.ce2$ah1$2.xL$M$2$2$2.Zm2.km2$M$2$2$2.Zm2$w2$2.dm2.wV(3$w2$2.dm2.hg1(3(6(\
6(3(9/4&_X1.Xe2.Ze2.ce2$ah1$2.xL$M$2$2$2.Zm2.km2$M$2$2$2.Zm2$w2$2.dm2.wV(3$w2$2.dm2.hg1(3(6(6(3!y\
q2(5/3$qM.yL.se2.zd2.ee2!Xr2(5/m2$ik1$2.li1.oi1.ts2.x2!dj1(6/f1$ei1$2.~f1.Yg1.yt2.x2$nd1(6/4&uX1.\
tr2._t2!Yv2(3/d1$ux4#5#2;aw2C(3/l3$gB$2.x4.a9.rK.ZL.kr2.sr2(7/_2$kF$2.x4.a9.rK(4/ZB$gB$2.yL.cM.fM\
.pM.yd2.xT(7/s3&vX1$X1$2$u1.Wl3(3.Yh1$_E.Wl3#D!ql3(3.wm1$_E.xk3.Wl3!ll3(3.c2(6/o1&bY1$X1$2$u1.rm3\
(3.hg1$_E.rm3#C!bn3(3.mw3$_E.om3.rm3!Yn3(3.wV.uV(7/X4&aE.or2$ah1$2.xL$M$2$2$2.ee3$w2$2$WG$M$2$2$2\
.jn2$M$2$2$2.jn2.hg1.wV(6.jm2(6(3$w2$2$WG$d1$2$2$2.hd1.uV.hg1(6(3(6(3!hr3.li3(4/3&aY1.ob3.or2.zd2\
.Ze2$ah1$2.xL$M$2$2$2.ee3$w2$2$WG$M$2$2$2.jn2$M$2$2$2.jn2.hg1.wV(6.jm2(6(3$w2$2$WG$d1$2$2$2.hd1.u\
V.mw3(6(3(6(3!lr3(6/1&ZY1.ob3.or2.zd2.Ze2$ah1$2.xL$w2$2$WG$M$2$2$2.jn2$M$2$2$2.jn2.hg1.wV(6.jm2(6\
(3(3$ah1$2.xL$w2$2$WG$d1$2$2$2.hd1.uV.mw3(6(3(3!nr3(7/6&YY1.u~2.or2.zd2$ah1$2.xL$w2$2$WG$M$2$2$2.\
jn2$M$2$2$2.jn2.hg1.wV(6.jm2(6(3(3.Ze2$ah1$2.xL$w2$2$WG$d1$2$2$2.hd1.uV.mw3(6(3(3!sr3._y2.lr2.tr2\
!zz2!~W3(C/0&XY1.lr2.tr2.or2.zd2$ah1$2.xL$w2$2$WG$M$2$2$2.jn2$M$2$2$2.jn2.hg1.wV(6.jm2(6(3(3.Ze2$\
ah1$2.xL$w2$2$WG$d1$2$2$2.hd1.uV.mw3(6(3(3!vr3(8/7&wX1.gv1.ou1!_v1.qs1!Xs3(5/sA$uP.c7$1.f7.k7.u_3\
.t~3!sW4#6(8/X2&eY1.lX4#7#0#A#4!rY4(6/s1&fY1.aZ4.vZ4!Xa4!ha4(4/X3$ciB#2#5(2/b1&dY1.mw3.uV(2/2$bX3\
.t9$2.r4.dA.ny3.hb4.py3.Wb4!rd4!ye4(A/3$uP.c7$1.f7.k7.ry3.kb4!_e4#2(8/F&cY1$q2.c7$1.f7.k7$kw9$2$d\
B$q2.t9$2.w9.dA.hb4.st3(6(3#2(6.v7.rt3!df4.gx3.rx3!gy3.ty3!Xf4!va4(A/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.tendsto_label_log_of_states 21 v5$Wm3\
$0.~2.j4$_f2$0.~2$4$mR(4(4/ZA$oL.ZE.m1&bn1.ZE#1(2&cn1.ZE#0(2(4/k2.ou1/7&an1.eG$en2.v1.F(2!jI!mI$G\
$0$P.mA(3(5/n3$la1$0$g1$e1$6(4/X2$bO/W3$uh6$0.fB!cM.~2!kQ(5/u7$aM.i3._X1#0(3/n6&fn1.dZ1#1(2/f3&gn\
1/l1$pE$0$g1$e1$v5$fB.dZ1(6/k1&hn1.dZ1#1(2/C$Wg5.eZ1!_l1(2/i4&in1.eZ1#0(2/z3$F$0.v1.F(3$ZF$0$v4,F\
H&kO#0(1(4^/4$tXA.v1._c1.v1;Zu1E!ru1(5/M&gn1/J&jn1.as1.yq1#0.Wt1!ov1.~c1!wu1(7/C&en1.fZ1$G$0$P.hZ\
1(3.vZ1!nw1(4/W4$k2$V$0.vj1$m1$0%0$i2$0.Zh1(2(3$X1$0$cL$0$yM$0$_U$0$W6$0$g1(2(2(2(2.ly1(3(4.hz1$s\
U$0$g1$e1$v5$fB.ly1(6!o_1(4/L$aM.ly1._X1!e~1(3/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.truncatedIdentity_of_laurent 1 jU&~W2\
.kR!gU.cR!yS.zQ(5/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.truncatedRhs_eq_zero_of_weight_ne 5 W\
E&Wf3.eA.kA.pA#3#5.~7(6/q3$x1.jG.WG$slC$2.g7$jh1$2$hf2$2$Zk2(2$Yk2(3.mF.wF(5#0(4/y4&Xf3#5.Z2#4.b2\
#3.zH.jI!ZJ.XI!dK(A/e5&Yf3.YO!YQ.fO.oO!vR(5/3$jZ8.i8.x8!_R(3/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.two_mul_order_add 5 w5$x6$1.t1.g4$ys4\
$1#0(2(4/YA!sF/5&_u3.v7.g7#2.j7.s7!l8.l7.Z7!j9#0!zF(B/y6&zE/j7&~u3.iI.kI$X1$2$u1#2(3$_E.cJ.jK#1(3\
.oL$_E.ZT#2!ZU(3(6/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.wedgeSign_erase 5 x8&wq4.i4!r8.Z4(3/q\
1&vq4.i4.Z4!x8(3/X1&yq4.i4!iB.Z4(3/x2&xq4.i4.Z4!oB(3/3&uq4.~2.e3!mE.g3!p5(5/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.wedgeSign_insert 6 tA$kA.Z9!oA(2/j1&o\
W5.W7.d5!WB.~5!wA(5/V&qW5.~2!YD.d5(3/H&pW5.~2.d5!bD(3/s1&_m1.~2!hF.d5(3/1&qn1.~2.d5!kF(3/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.wedgeSign_mul_self 1 W7&jQ/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.weight_eq_of_blockMode_ne_zero 1 jB&j\
q6.m1.e1.s2#2#0(5/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.weighted_mixed_modes 1 ZT$Xb2#C#B.h6.\
l6(4/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.weighted_same_modes 1 rJ!iJ/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.wickSum_reverse 9 gN&gY1#C#A.vD!aN(4/\
qr1$Y~1#E.pT.bV.de2.gs1(5/N!sj2/Y9$Z~1#E.pT.sq2.rr1.ak1(5/c3!yv2/B!iw2/wS&hY1#J#H.uo3.bf3.lb2.xs3\
.je3.ze3(8/I$YV#E.xw2.dk1.er1.wl1.ur1!i_2!wt3(8/_5$YV#E.xw2.~w2.vr1.hk1.is1!xt3!vz3(8/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.SectorBusemann.fraction_unique 1 x7&lgA.k2#3.\
k4.p4!v7!z6!i6(7/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.ShiftedCrossingCost.parallelogram 17 WB$bM#8.\
q3#3.t9#2.t9!xA!~A(8/P&eD.v3$W9#8$rq1#8.rB(2$Y3#8%0$u3#8$iM#8$kJ#8$lJ#8$rL#8$~_1#8.rB(2(2(2(2(2(2\
(3(3!jB!sB(4/r2&eD.t4$W9#8$rq1#8.rB(2$Y3#8%0$u3#8$iM#8$kJ#8$lJ#8$rL#8$~_1#8.rB(2(2(2(2(2(2(3(3!hE\
!sB(4/q1&eD.y5$W9#8$rq1#8.rB(2$Y3#8%0$u3#8$iM#8$kJ#8$lJ#8$rL#8$~_1#8.rB(2(2(2(2(2(2(3(3!WG!sB(4/N\
&eD.W6$W9#8$rq1#8.rB(2$Y3#8%0$u3#8$iM#8$kJ#8$lJ#8$rL#8$~_1#8.rB(2(2(2(2(2(2(3(3!uG!sB(4/I&kn1.y5!\
bG.W6!zG.v3!wB.t4!mE(8/qG$tA$0$W7(2/g1$gp2$0.yJ$d7!eZ1.X4(5/Q$lo1#A#A.Za1.WN(4/G$v~1#A#A.WN.Za1(4\
/x1$XW5#A.Za1.bM!zb1(4/Y7!qj1/h7$gW6#C.lR#7#6#6(5/vE$iY1$0#D$z6.kT#B.w5#7(7/u1$iY1$0#D$z6.kT#B.w5\
#8(7/s1&mn1.jr1.nr1.ba2.zY2!kd2.wX2!tX2.sr1!wb2.wr1!Xa2(B/5&ln1.jr1.nr1.sr1.wr1!nd2(5/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.convex_chord_dist_le 16 fH$q_7$0$yq3$0$iW4(2#\
J#H#G(5/x6$F$0.nL.W2(3$ZF$0$v4,W2H&WX2#0(1(4^/Z6&YX2.vR$_5$0.nm1.nL$mA$0$v4.nL.W2&XX2(5(4(2/t1$Y1\
$i1#K.zR#C(3$i1#K.yR$e2#K%0$f2#K$oV#K$wS#K$xS#K$no3#K.uH(2(2(2(2(2(3(3$buC#K.uH#C.yR(4!wV(4/u4$vF\
/_1&8/pC!dp1/A$vg6$0#T.nm1$jX7$0#T$wN$0.om1(2.yk1.li1(5.ri1!jp1._j1(7/2$te1#T.ih1.ui1._j1.xi1.xi1\
!up1$vP#T.xi1(2(8/F!Yq1/_2$Y7.Xr1.ar1&ZX2#8#4$G$0$P#E(3$Y1$V$0$l2$0.ur1(2.kn1$G$0$t4$0$l5$0$m5$0$\
d6$0.nm1(2(2(2(2#E(3(4$V$0$l2$0.ur1(2.kn1#E(4$p5$0.nm1$e1.ua1#E(5#D(4(4&aX2#E$G$0$P#E(3$_5$0.nm1#\
E,r_1F(4#8#1$Y1$V$0$l2$0.ur1(2.kn1$G$0$t4$0$l5$0$m5$0$d6$0.nm1(2(2(2(2#E(3(4$V$0$l2$0.ur1(2.kn1#E\
(4$p5$0.nm1$e1.ua1#E(5#D(4(6(4/fF$sB#W1$gf1#W1#W1#W1.sa2$gf1#W1#W1#W1.sa2.l~1.fW2(6.oW2(6$gf1#W1#\
W1#W1.sa2.l~1.n~1(6$sqB#W1.cw1.l~1.n~1.fW2(5(4/x7$x1$i1#W1$pc1#W1#W1#W1.mx1#O.v~1(6$pc1#W1#W1#W1.\
mx1.ah2.ye2(6(3$i1#W1$gf1#W1#W1#W1.sa2#O.ye2(6$gf1#W1#W1#W1.sa2.ah2.v~1(6(3$cuC#W1.cw1#O.v~1.ah2.\
ye2(6$sB#W1$pc1#W1#W1#W1.mx1.ah2.xj2(6$pc1#W1#W1#W1.mx1#O.v~1(6$uuC#W1.dw1#O.v~1.~f2(5(4(4/p6!Zr2\
/n7&cX2$jX3#Z1.im2.km2#T$gf1#Y1#Y1#Y1.ts2$os2$0#Y1#Y1.yt2$d1$0$0$0.p5.e2$E$0$0$0.d6#C$G$0$P#I(3(6\
(6#Q(6$os2$0#Y1#Y1.yt2$E$0$0$0.d6#C$G$0$P#I(3(6#P(6(6(1(4#C$G$0$P#I(3.nm2!bv2.tm2!qy2(7/2&bX2#C.n\
m2.tm2#I!ty2(5/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.convex_sectorDomain 1 qE&Zl2#4.i6#3.d7.w6.k7(\
6/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.convex_seminorm_of_affine 22 fS$x1$n3#D.yL._L\
.YM#3(5.xO$ckC#D.WK#3#9(4#2(4/jF$tkC$0$hw2#3.vd1.iF(5/0&ay2#3.jb1.vd1$G$0$P.iF(3!th1(5/p9#0/j1$xC\
$0$~9(2/z8!t~1/P&5$G$0.m_1$E$0$0$0.d6#5$G$0$P._v1(3(6(3$Y1$V$0.rr1.xr1$G$0.m_1$E$0$0$0.d6#5$G$0$P\
._v1(3(6(3(4$V$0.rr1.xr1$E$0$0$0.d6#5$G$0$P._v1(3(6(4$p5$0.tn1$e1.ws1$E$0$0$0.d6#5$G$0$P._v1(3(6(\
5#0(4(2/gV!y~2/d9&Xt2.nZ3!xe3.fZ3.jm2(4/C&cy2.ja3!hd3.fZ3.nZ3.jm2!bf3.kZ3!cd3(8/Z6$htC$0#M$d7.qk3\
.em2#3#2(7/9&by2.zc2.uc2.zb2.~b2!zl3$G$0$P.uc2(3$_5$0.tn1.uc2!jg2(4(7/~1$vF/_C$auC#S.Yy1.vv3.rv3.\
qw3!d_3(6/c2!zW4/k2$csB#S.Yy1#I.vv3(4/6&dy2.gX4.c~3.yv3#0#6.ht3!dX4.ft3!sZ4.jt3!X~3(B/o4&8/uS$lw3\
#W1#U#T(3/u9&zV#3!Wl5(2/~1&zV#2!Wn5(2/q3$vlB$0#V.on4.eo4.in5#A#8(7/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.innerOfLaw._proof_1 2 WH$iY1$0#3$z6.g1#1.XE#0\
(7/nR&kc6.wF(1/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.innerOfLaw._proof_3 1 mC$gp2$0.o5$d7!iC.r2(5/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.innerOfLaw._proof_4 1 w6$Zo6#6$0.b5.j5.t6#2#1\
(7/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.innerOfLaw._proof_5 1 m8$jM/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.polar._proof_1 1 dq4$j1$qd3#0(1$qd5$0#1$z6$p1\
#1#0(2(4#2#3$F$0$M$0$0$0,QL$a1$0$1$0,h1L$W9#4$cC#4#3(2$d3#4#4#4$h3#4$g6#4$h6#4$e6#4$s1#4$O#4#3(2(\
2(2(2(2(2#1#0(6(3,r2L(6$a1$0$1$0,h1L$W9#4$cC#4#3(2$y4#4#4#4$Z5#4$i6#4$W1#4$Z1#4$O#4#3(2(2(2(2(2#1\
#0(6(3,r2L(6(6$E$0$0$0,t3L,k4L$M$0$0$0,QL$a1$0$1$0,h1L$W9#4$cC#4#3(2#1(3,r2L(6$a1$0$1$0,h1L$W9#4$\
cC#4#3(2#0(3,r2L(6(6(6(3||#3#4#5$F$0$M$0$0$0,QN$a1$0$1$0,h1N$W9#6$cC#6#5(2$d3#6#6#6$h3#6$g6#6$h6#\
6$e6#6$s1#6$O#6#5(2(2(2(2(2(2$d3#6#6#6$h3#6$g6#6$h6#6$e6#6$s1#6$O#6#5(2(2(2(2(2(2$m3$0#6#6$t3$0#6\
$z3$0#6$o3#6$y2#6$o1#6$c1#6$W1#6$Z1#6$O#6#5(2(2(2(2(2(2(2$y3$0#6$o1#6$c1#6$W1#6$Z1#6$O#6#5(2(2(2(\
2(2$x3$0#6$d7$c1#6$W1#6$Z1#6$O#6#5(2(2(2(2$w3$0#6$g1$s1#6$O#6#5(2(2$v3$0#6$z6$p1#6#5(2#4(5(5(5(4(\
4(3,k7N$d3#6#6#6$h3#6$g6#6$h6#6$e6#6$s1#6$O#6#5(2(2(2(2(2(2#1#0(6(6#2(6$m3$0#6#6$t3$0#6$z3$0#6$o3\
#6$y2#6$o1#6$c1#6$W1#6$Z1#6$O#6#5(2(2(2(2(2(2(2$y3$0#6$o1#6$c1#6$W1#6$Z1#6$O#6#5(2(2(2(2(2$x3$0#6\
$d7$c1#6$W1#6$Z1#6$O#6#5(2(2(2(2$w3$0#6$g1$s1#6$O#6#5(2(2$v3$0#6$z6$p1#6#5(2#4(5(5(5(4(4(3,k7N$y4\
#6#6#6$Z5#6$i6#6$W1#6$Z1#6$O#6#5(2(2(2(2(2#1#0(6(6(6(3,r2N(6$a1$0$1$0,h1N$W9#6$cC#6#5(2$y4#6#6#6$\
Z5#6$i6#6$W1#6$Z1#6$O#6#5(2(2(2(2(2$d3#6#6#6$h3#6$g6#6$h6#6$e6#6$s1#6$O#6#5(2(2(2(2(2(2$m3$0#6#6$\
t3$0#6$z3$0#6$o3#6$y2#6$o1#6$c1#6$W1#6$Z1#6$O#6#5(2(2(2(2(2(2(2$y3$0#6$o1#6$c1#6$W1#6$Z1#6$O#6#5(\
2(2(2(2(2$x3$0#6$d7$c1#6$W1#6$Z1#6$O#6#5(2(2(2(2$w3$0#6$g1$s1#6$O#6#5(2(2$v3$0#6$z6$p1#6#5(2#4(5(\
5(5(4(4(3,k7N$d3#6#6#6$h3#6$g6#6$h6#6$e6#6$s1#6$O#6#5(2(2(2(2(2(2#1#0(6(6#2(6$m3$0#6#6$t3$0#6$z3$\
0#6$o3#6$y2#6$o1#6$c1#6$W1#6$Z1#6$O#6#5(2(2(2(2(2(2(2$y3$0#6$o1#6$c1#6$W1#6$Z1#6$O#6#5(2(2(2(2(2$\
x3$0#6$d7$c1#6$W1#6$Z1#6$O#6#5(2(2(2(2$w3$0#6$g1$s1#6$O#6#5(2(2$v3$0#6$z6$p1#6#5(2#4(5(5(5(4(4(3,\
k7N$y4#6#6#6$Z5#6$i6#6$W1#6$Z1#6$O#6#5(2(2(2(2(2#1#0(6(6(6(3,r2N(6(6$E$0$0$0,t3N,k4N$M$0$0$0,QN$a\
1$0$1$0,h1N$W9#6$cC#6#5(2$d3#6#6#6$h3#6$g6#6$h6#6$e6#6$s1#6$O#6#5(2(2(2(2(2(2$m3$0#6#6$t3$0#6$z3$\
0#6$o3#6$y2#6$o1#6$c1#6$W1#6$Z1#6$O#6#5(2(2(2(2(2(2(2$y3$0#6$o1#6$c1#6$W1#6$Z1#6$O#6#5(2(2(2(2(2$\
x3$0#6$d7$c1#6$W1#6$Z1#6$O#6#5(2(2(2(2$w3$0#6$g1$s1#6$O#6#5(2(2$v3$0#6$z6$p1#6#5(2#4(5(5(5(4(4(3,\
k7N$d3#6#6#6$h3#6$g6#6$h6#6$e6#6$s1#6$O#6#5(2(2(2(2(2(2#1#0(6(6#2(6(3,r2N(6$a1$0$1$0,h1N$W9#6$cC#\
6#5(2$m3$0#6#6$t3$0#6$z3$0#6$o3#6$y2#6$o1#6$c1#6$W1#6$Z1#6$O#6#5(2(2(2(2(2(2(2$y3$0#6$o1#6$c1#6$W\
1#6$Z1#6$O#6#5(2(2(2(2(2$x3$0#6$d7$c1#6$W1#6$Z1#6$O#6#5(2(2(2(2$w3$0#6$g1$s1#6$O#6#5(2(2$v3$0#6$z\
6$p1#6#5(2#4(5(5(5(4(4(3,k7N$y4#6#6#6$Z5#6$i6#6$W1#6$Z1#6$O#6#5(2(2(2(2(2#1#0(6(6(3,r2N(6(6(6(3#3\
$d3#6#6#6$h3#6$g6#6$h6#6$e6#6$s1#6$O#6#5(2(2(2(2(2(2$m3$0#6#6$t3$0#6$z3$0#6$o3#6$y2#6$o1#6$c1#6$W\
1#6$Z1#6$O#6#5(2(2(2(2(2(2(2$y3$0#6$o1#6$c1#6$W1#6$Z1#6$O#6#5(2(2(2(2(2$x3$0#6$d7$c1#6$W1#6$Z1#6$\
O#6#5(2(2(2(2$w3$0#6$g1$s1#6$O#6#5(2(2$v3$0#6$z6$p1#6#5(2#4(5(5(5(4(4(3,k7N$d3#6#6#6$h3#6$g6#6$h6\
#6$e6#6$s1#6$O#6#5(2(2(2(2(2(2#1#0(6(6#2(6$m3$0#6#6$t3$0#6$z3$0#6$o3#6$y2#6$o1#6$c1#6$W1#6$Z1#6$O\
#6#5(2(2(2(2(2(2(2$y3$0#6$o1#6$c1#6$W1#6$Z1#6$O#6#5(2(2(2(2(2$x3$0#6$d7$c1#6$W1#6$Z1#6$O#6#5(2(2(\
2(2$w3$0#6$g1$s1#6$O#6#5(2(2$v3$0#6$z6$p1#6#5(2#4(5(5(5(4(4(3,k7N$y4#6#6#6$Z5#6$i6#6$W1#6$Z1#6$O#\
6#5(2(2(2(2(2#1#0(6(6(2$F$0$M$0$0$0,QO$a1$0$1$0,h1O$W9#7$cC#7#6(2$d3#7#7#7$h3#7$g6#7$h6#7$e6#7$s1\
#7$O#7#6(2(2(2(2(2(2$y4#7#7#7$Z5#7$i6#7$W1#7$Z1#7$O#7#6(2(2(2(2(2$m3$0#7#7$t3$0#7$z3$0#7$o3#7$y2#\
7$o1#7$c1#7$W1#7$Z1#7$O#7#6(2(2(2(2(2(2(2$y3$0#7$o1#7$c1#7$W1#7$Z1#7$O#7#6(2(2(2(2(2$x3$0#7$d7$c1\
#7$W1#7$Z1#7$O#7#6(2(2(2(2$w3$0#7$g1$s1#7$O#7#6(2(2$v3$0#7$z6$p1#7#6(2#5(5(5(5(4(4(3,k7O$d3#7#7#7\
$h3#7$g6#7$h6#7$e6#7$s1#7$O#7#6(2(2(2(2(2(2#2#1(6(6#3(6$m3$0#7#7$t3$0#7$z3$0#7$o3#7$y2#7$o1#7$c1#\
7$W1#7$Z1#7$O#7#6(2(2(2(2(2(2(2$y3$0#7$o1#7$c1#7$W1#7$Z1#7$O#7#6(2(2(2(2(2$x3$0#7$d7$c1#7$W1#7$Z1\
#7$O#7#6(2(2(2(2$w3$0#7$g1$s1#7$O#7#6(2(2$v3$0#7$z6$p1#7#6(2#5(5(5(5(4(4(3,k7O$y4#7#7#7$Z5#7$i6#7\
$W1#7$Z1#7$O#7#6(2(2(2(2(2#2#1(6(6(6(3,r2O(6$a1$0$1$0,h1O$W9#7$cC#7#6(2$y4#7#7#7$Z5#7$i6#7$W1#7$Z\
1#7$O#7#6(2(2(2(2(2$y4#7#7#7$Z5#7$i6#7$W1#7$Z1#7$O#7#6(2(2(2(2(2$m3$0#7#7$t3$0#7$z3$0#7$o3#7$y2#7\
$o1#7$c1#7$W1#7$Z1#7$O#7#6(2(2(2(2(2(2(2$y3$0#7$o1#7$c1#7$W1#7$Z1#7$O#7#6(2(2(2(2(2$x3$0#7$d7$c1#\
7$W1#7$Z1#7$O#7#6(2(2(2(2$w3$0#7$g1$s1#7$O#7#6(2(2$v3$0#7$z6$p1#7#6(2#5(5(5(5(4(4(3,k7O$d3#7#7#7$\
h3#7$g6#7$h6#7$e6#7$s1#7$O#7#6(2(2(2(2(2(2#2#1(6(6#3(6$m3$0#7#7$t3$0#7$z3$0#7$o3#7$y2#7$o1#7$c1#7\
$W1#7$Z1#7$O#7#6(2(2(2(2(2(2(2$y3$0#7$o1#7$c1#7$W1#7$Z1#7$O#7#6(2(2(2(2(2$x3$0#7$d7$c1#7$W1#7$Z1#\
7$O#7#6(2(2(2(2$w3$0#7$g1$s1#7$O#7#6(2(2$v3$0#7$z6$p1#7#6(2#5(5(5(5(4(4(3,k7O$y4#7#7#7$Z5#7$i6#7$\
W1#7$Z1#7$O#7#6(2(2(2(2(2#2#1(6(6(6(3,r2O(6(6$E$0$0$0,t3O,k4O$M$0$0$0,QO$a1$0$1$0,h1O$W9#7$cC#7#6\
(2$y4#7#7#7$Z5#7$i6#7$W1#7$Z1#7$O#7#6(2(2(2(2(2$m3$0#7#7$t3$0#7$z3$0#7$o3#7$y2#7$o1#7$c1#7$W1#7$Z\
1#7$O#7#6(2(2(2(2(2(2(2$y3$0#7$o1#7$c1#7$W1#7$Z1#7$O#7#6(2(2(2(2(2$x3$0#7$d7$c1#7$W1#7$Z1#7$O#7#6\
(2(2(2(2$w3$0#7$g1$s1#7$O#7#6(2(2$v3$0#7$z6$p1#7#6(2#5(5(5(5(4(4(3,k7O$d3#7#7#7$h3#7$g6#7$h6#7$e6\
#7$s1#7$O#7#6(2(2(2(2(2(2#2#1(6(6#3(6(3,r2O(6$a1$0$1$0,h1O$W9#7$cC#7#6(2$m3$0#7#7$t3$0#7$z3$0#7$o\
3#7$y2#7$o1#7$c1#7$W1#7$Z1#7$O#7#6(2(2(2(2(2(2(2$y3$0#7$o1#7$c1#7$W1#7$Z1#7$O#7#6(2(2(2(2(2$x3$0#\
7$d7$c1#7$W1#7$Z1#7$O#7#6(2(2(2(2$w3$0#7$g1$s1#7$O#7#6(2(2$v3$0#7$z6$p1#7#6(2#5(5(5(5(4(4(3,k7O$y\
4#7#7#7$Z5#7$i6#7$W1#7$Z1#7$O#7#6(2(2(2(2(2#2#1(6(6(3,r2O(6(6(6(3#4$y4#7#7#7$Z5#7$i6#7$W1#7$Z1#7$\
O#7#6(2(2(2(2(2$m3$0#7#7$t3$0#7$z3$0#7$o3#7$y2#7$o1#7$c1#7$W1#7$Z1#7$O#7#6(2(2(2(2(2(2(2$y3$0#7$o\
1#7$c1#7$W1#7$Z1#7$O#7#6(2(2(2(2(2$x3$0#7$d7$c1#7$W1#7$Z1#7$O#7#6(2(2(2(2$w3$0#7$g1$s1#7$O#7#6(2(\
2$v3$0#7$z6$p1#7#6(2#5(5(5(5(4(4(3,k7O$d3#7#7#7$h3#7$g6#7$h6#7$e6#7$s1#7$O#7#6(2(2(2(2(2(2#2#1(6(\
6#3(6$m3$0#7#7$t3$0#7$z3$0#7$o3#7$y2#7$o1#7$c1#7$W1#7$Z1#7$O#7#6(2(2(2(2(2(2(2$y3$0#7$o1#7$c1#7$W\
1#7$Z1#7$O#7#6(2(2(2(2(2$x3$0#7$d7$c1#7$W1#7$Z1#7$O#7#6(2(2(2(2$w3$0#7$g1$s1#7$O#7#6(2(2$v3$0#7$z\
6$p1#7#6(2#5(5(5(5(4(4(3,k7O$y4#7#7#7$Z5#7$i6#7$W1#7$Z1#7$O#7#6(2(2(2(2(2#2#1(6(6(2$K#8$d3#8#8#8$\
h3#8$g6#8$h6#8$e6#8$s1#8$O#8#7(2(2(2(2(2(2$m3$0#8#8$t3$0#8$z3$0#8$o3#8$y2#8$o1#8$c1#8$W1#8$Z1#8$O\
#8#7(2(2(2(2(2(2(2$y3$0#8$o1#8$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2(2$x3$0#8$d7$c1#8$W1#8$Z1#8$O#8#7(2(2(\
2(2$w3$0#8$g1$s1#8$O#8#7(2(2$v3$0#8$z6$p1#8#7(2#6(5(5(5(4(4(3,k7P$d3#8#8#8$h3#8$g6#8$h6#8$e6#8$s1\
#8$O#8#7(2(2(2(2(2(2#3#2(6(6$m3$0#8#8$t3$0#8$z3$0#8$o3#8$y2#8$o1#8$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2(2\
(2(2$y3$0#8$o1#8$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2(2$x3$0#8$d7$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2$w3$0#8$g1$\
s1#8$O#8#7(2(2$v3$0#8$z6$p1#8#7(2#6(5(5(5(4(4(3,k7P$y4#8#8#8$Z5#8$i6#8$W1#8$Z1#8$O#8#7(2(2(2(2(2#\
3#2(6(6(6#3(3$k2$K#8$d3#8#8#8$h3#8$g6#8$h6#8$e6#8$s1#8$O#8#7(2(2(2(2(2(2$m3$0#8#8$t3$0#8$z3$0#8$o\
3#8$y2#8$o1#8$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2(2(2(2$y3$0#8$o1#8$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2(2$x3$0#\
8$d7$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2$w3$0#8$g1$s1#8$O#8#7(2(2$v3$0#8$z6$p1#8#7(2#6(5(5(5(4(4(3,k7P$d\
3#8#8#8$h3#8$g6#8$h6#8$e6#8$s1#8$O#8#7(2(2(2(2(2(2#3#2(6(6$m3$0#8#8$t3$0#8$z3$0#8$o3#8$y2#8$o1#8$\
c1#8$W1#8$Z1#8$O#8#7(2(2(2(2(2(2(2$y3$0#8$o1#8$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2(2$x3$0#8$d7$c1#8$W1#8\
$Z1#8$O#8#7(2(2(2(2$w3$0#8$g1$s1#8$O#8#7(2(2$v3$0#8$z6$p1#8#7(2#6(5(5(5(4(4(3,k7P$y4#8#8#8$Z5#8$i\
6#8$W1#8$Z1#8$O#8#7(2(2(2(2(2#3#2(6(6(6#3(3$K#8$m3$0#8#8$t3$0#8$z3$0#8$o3#8$y2#8$o1#8$c1#8$W1#8$Z\
1#8$O#8#7(2(2(2(2(2(2(2$y3$0#8$o1#8$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2(2$x3$0#8$d7$c1#8$W1#8$Z1#8$O#8#7\
(2(2(2(2$w3$0#8$g1$s1#8$O#8#7(2(2$v3$0#8$z6$p1#8#7(2#6(5(5(5(4(4(3,k7P$d3#8#8#8$h3#8$XF#8$y2#8$o1\
#8$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2(2(2(2(2$d3#8#8#8$h3#8$g6#8$h6#8$e6#8$s1#8$O#8#7(2(2(2(2(2(2#3#2(6\
$y4#8#8#8$Z5#8$i6#8$W1#8$Z1#8$O#8#7(2(2(2(2(2#3#2(6(6(6#3(3$a5$F$S$K#8$d3#8#8#8$h3#8$g6#8$h6#8$e6\
#8$s1#8$O#8#7(2(2(2(2(2(2$m3$0#8#8$t3$0#8$z3$0#8$o3#8$y2#8$o1#8$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2(2(2(\
2$y3$0#8$o1#8$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2(2$x3$0#8$d7$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2$w3$0#8$g1$s1#\
8$O#8#7(2(2$v3$0#8$z6$p1#8#7(2#6(5(5(5(4(4(3,k7P$d3#8#8#8$h3#8$g6#8$h6#8$e6#8$s1#8$O#8#7(2(2(2(2(\
2(2#3#2(6(6$m3$0#8#8$t3$0#8$z3$0#8$o3#8$y2#8$o1#8$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2(2(2(2$y3$0#8$o1#8$\
c1#8$W1#8$Z1#8$O#8#7(2(2(2(2(2$x3$0#8$d7$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2$w3$0#8$g1$s1#8$O#8#7(2(2$v3\
$0#8$z6$p1#8#7(2#6(5(5(5(4(4(3,k7P$y4#8#8#8$Z5#8$i6#8$W1#8$Z1#8$O#8#7(2(2(2(2(2#3#2(6(6(6#3(3$K#8\
$m3$0#8#8$t3$0#8$z3$0#8$o3#8$y2#8$o1#8$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2(2(2(2$y3$0#8$o1#8$c1#8$W1#8$Z\
1#8$O#8#7(2(2(2(2(2$x3$0#8$d7$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2$w3$0#8$g1$s1#8$O#8#7(2(2$v3$0#8$z6$p1#\
8#7(2#6(5(5(5(4(4(3,k7P$d3#8#8#8$h3#8$XF#8$y2#8$o1#8$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2(2(2(2(2$d3#8#8#\
8$h3#8$g6#8$h6#8$e6#8$s1#8$O#8#7(2(2(2(2(2(2#3#2(6$y4#8#8#8$Z5#8$i6#8$W1#8$Z1#8$O#8#7(2(2(2(2(2#3\
#2(6(6(6#3(3(3$sE#8$S$d3#8#8#8$h3#8$XF#8$y2#8$o1#8$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2(2(2(2(2$m3$0#8#8$\
t3$0#8$z3$0#8$o3#8$y2#8$o1#8$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2(2(2(2$y3$0#8$o1#8$c1#8$W1#8$Z1#8$O#8#7(\
2(2(2(2(2$x3$0#8$d7$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2$w3$0#8$g1$s1#8$O#8#7(2(2$v3$0#8$z6$p1#8#7(2#6(5(\
5(5(4(4(3,k7P$d3#8#8#8$h3#8$g6#8$h6#8$e6#8$s1#8$O#8#7(2(2(2(2(2(2#3#2(6(6$m3$0#8#8$t3$0#8$z3$0#8$\
o3#8$y2#8$o1#8$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2(2(2(2$y3$0#8$o1#8$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2(2$x3$0\
#8$d7$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2$w3$0#8$g1$s1#8$O#8#7(2(2$v3$0#8$z6$p1#8#7(2#6(5(5(5(4(4(3,k7P$\
y4#8#8#8$Z5#8$i6#8$W1#8$Z1#8$O#8#7(2(2(2(2(2#3#2(6(6(6$m3$0#8#8$t3$0#8$z3$0#8$o3#8$y2#8$o1#8$c1#8\
$W1#8$Z1#8$O#8#7(2(2(2(2(2(2(2$y3$0#8$o1#8$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2(2$x3$0#8$d7$c1#8$W1#8$Z1#\
8$O#8#7(2(2(2(2$w3$0#8$g1$s1#8$O#8#7(2(2$v3$0#8$z6$p1#8#7(2#6(5(5(5(4(4(3,k7P$d3#8#8#8$h3#8$XF#8$\
y2#8$o1#8$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2(2(2(2(2$d3#8#8#8$h3#8$g6#8$h6#8$e6#8$s1#8$O#8#7(2(2(2(2(2(\
2#3#2(6$y4#8#8#8$Z5#8$i6#8$W1#8$Z1#8$O#8#7(2(2(2(2(2#3#2(6(6(6#8$K#9#0#4(3^$h7#8$m3$0#8#8$t3$0#8$\
z3$0#8$o3#8$y2#8$o1#8$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2(2(2(2$y3$0#8$o1#8$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2\
(2$x3$0#8$d7$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2$w3$0#8$g1$s1#8$O#8#7(2(2$v3$0#8$z6$p1#8#7(2#6(5(5(5(4(4\
(3,k7P$d3#8#8#8$h3#8$XF#8$y2#8$o1#8$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2(2(2(2(2$d3#8#8#8$h3#8$g6#8$h6#8$\
e6#8$s1#8$O#8#7(2(2(2(2(2(2#3#2(6$y4#8#8#8$Z5#8$i6#8$W1#8$Z1#8$O#8#7(2(2(2(2(2#3#2(6(6(6$d3#8#8#8\
$h3#8$XF#8$y2#8$o1#8$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2(2(2(2(2$m3$0#8#8$t3$0#8$z3$0#8$o3#8$y2#8$o1#8$c\
1#8$W1#8$Z1#8$O#8#7(2(2(2(2(2(2(2$y3$0#8$o1#8$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2(2$x3$0#8$d7$c1#8$W1#8$\
Z1#8$O#8#7(2(2(2(2$w3$0#8$g1$s1#8$O#8#7(2(2$v3$0#8$z6$p1#8#7(2#6(5(5(5(4(4(3,k7P$d3#8#8#8$h3#8$g6\
#8$h6#8$e6#8$s1#8$O#8#7(2(2(2(2(2(2#3#2(6(6$m3$0#8#8$t3$0#8$z3$0#8$o3#8$y2#8$o1#8$c1#8$W1#8$Z1#8$\
O#8#7(2(2(2(2(2(2(2$y3$0#8$o1#8$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2(2$x3$0#8$d7$c1#8$W1#8$Z1#8$O#8#7(2(2\
(2(2$w3$0#8$g1$s1#8$O#8#7(2(2$v3$0#8$z6$p1#8#7(2#6(5(5(5(4(4(3,k7P$y4#8#8#8$Z5#8$i6#8$W1#8$Z1#8$O\
#8#7(2(2(2(2(2#3#2(6(6(6$ysC$0#8$o1#8$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2(2$x3$0#8$d7$c1#8$W1#8$Z1#8$O#8\
#7(2(2(2(2$w3$0#8$g1$s1#8$O#8#7(2(2$v3$0#8$z6$p1#8#7(2#6(5(5(5,k7P$d3#8#8#8$h3#8$g6#8$h6#8$e6#8$s\
1#8$O#8#7(2(2(2(2(2(2#3#2(6$y4#8#8#8$Z5#8$i6#8$W1#8$Z1#8$O#8#7(2(2(2(2(2#3#2(6(7(4(6(2$k2$K#8$m3$\
0#8#8$t3$0#8$z3$0#8$o3#8$y2#8$o1#8$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2(2(2(2$y3$0#8$o1#8$c1#8$W1#8$Z1#8$\
O#8#7(2(2(2(2(2$x3$0#8$d7$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2$w3$0#8$g1$s1#8$O#8#7(2(2$v3$0#8$z6$p1#8#7(\
2#6(5(5(5(4(4(3,k7P$d3#8#8#8$h3#8$XF#8$y2#8$o1#8$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2(2(2(2(2$d3#8#8#8$h3\
#8$g6#8$h6#8$e6#8$s1#8$O#8#7(2(2(2(2(2(2#3#2(6$y4#8#8#8$Z5#8$i6#8$W1#8$Z1#8$O#8#7(2(2(2(2(2#3#2(6\
(6(6#3(3$K#8$m3$0#8#8$t3$0#8$z3$0#8$o3#8$y2#8$o1#8$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2(2(2(2$y3$0#8$o1#8\
$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2(2$x3$0#8$d7$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2$w3$0#8$g1$s1#8$O#8#7(2(2$v\
3$0#8$z6$p1#8#7(2#6(5(5(5(4(4(3,k7P$d3#8#8#8$h3#8$XF#8$y2#8$o1#8$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2(2(2\
(2(2#3#3(6(6#3(3$a5$F$S$K#8$m3$0#8#8$t3$0#8$z3$0#8$o3#8$y2#8$o1#8$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2(2(\
2(2$y3$0#8$o1#8$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2(2$x3$0#8$d7$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2$w3$0#8$g1$s\
1#8$O#8#7(2(2$v3$0#8$z6$p1#8#7(2#6(5(5(5(4(4(3,k7P$d3#8#8#8$h3#8$XF#8$y2#8$o1#8$c1#8$W1#8$Z1#8$O#\
8#7(2(2(2(2(2(2(2(2$d3#8#8#8$h3#8$g6#8$h6#8$e6#8$s1#8$O#8#7(2(2(2(2(2(2#3#2(6$y4#8#8#8$Z5#8$i6#8$\
W1#8$Z1#8$O#8#7(2(2(2(2(2#3#2(6(6(6#3(3$K#8$m3$0#8#8$t3$0#8$z3$0#8$o3#8$y2#8$o1#8$c1#8$W1#8$Z1#8$\
O#8#7(2(2(2(2(2(2(2$y3$0#8$o1#8$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2(2$x3$0#8$d7$c1#8$W1#8$Z1#8$O#8#7(2(2\
(2(2$w3$0#8$g1$s1#8$O#8#7(2(2$v3$0#8$z6$p1#8#7(2#6(5(5(5(4(4(3,k7P$d3#8#8#8$h3#8$XF#8$y2#8$o1#8$c\
1#8$W1#8$Z1#8$O#8#7(2(2(2(2(2(2(2(2#3#3(6(6#3(3(3$sE#8$S$d3#8#8#8$h3#8$XF#8$y2#8$o1#8$c1#8$W1#8$Z\
1#8$O#8#7(2(2(2(2(2(2(2(2$d3#8#8#8$h3#8$XF#8$y2#8$o1#8$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2(2(2(2(2#3#2(6\
$y4#8#8#8$Z5#8$i6#8$W1#8$Z1#8$O#8#7(2(2(2(2(2#3#2(6(6$d3#8#8#8$h3#8$XF#8$y2#8$o1#8$c1#8$W1#8$Z1#8\
$O#8#7(2(2(2(2(2(2(2(2#3#3(6#8$K#9$m3$0#9#9$t3$0#9$z3$0#9$o3#9$y2#9$o1#9$c1#9$W1#9$Z1#9$O#9#8(2(2\
(2(2(2(2(2$y3$0#9$o1#9$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2(2$x3$0#9$d7$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2$w3$0\
#9$g1$s1#9$O#9#8(2(2$v3$0#9$z6$p1#9#8(2#7(5(5(5(4(4(3,k7Q#0(6#4(3^$w~5#8$O#8#7(2#3#3#2(5(6(2$k2$K\
#8$m3$0#8#8$t3$0#8$z3$0#8$o3#8$y2#8$o1#8$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2(2(2(2$y3$0#8$o1#8$c1#8$W1#8\
$Z1#8$O#8#7(2(2(2(2(2$x3$0#8$d7$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2$w3$0#8$g1$s1#8$O#8#7(2(2$v3$0#8$z6$p\
1#8#7(2#6(5(5(5(4(4(3,k7P$d3#8#8#8$h3#8$XF#8$y2#8$o1#8$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2(2(2(2(2#3#3(6\
(6#3(3$K#8$m3$0#8#8$t3$0#8$z3$0#8$o3#8$y2#8$o1#8$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2(2(2(2$y3$0#8$o1#8$c\
1#8$W1#8$Z1#8$O#8#7(2(2(2(2(2$x3$0#8$d7$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2$w3$0#8$g1$s1#8$O#8#7(2(2$v3$\
0#8$z6$p1#8#7(2#6(5(5(5(4(4(3,k7P$m3$0#8#8$t3$0#8$z3$0#8$o3#8$y2#8$o1#8$kI#8$s1#8$O#8#7(2(2(2(2(2\
(2$y3$0#8$o1#8$kI#8$s1#8$O#8#7(2(2(2(2$x3$0#8,iZ1P$kI#8$s1#8$O#8#7(2(2(2$w3$0#8$g1$s1#8$O#8#7(2(2\
$v3$0#8$z6$p1#8#7(2#6(5(5(5(4(4(3$m1$0%2$no1$0%2,Yn1P,i4P(4(3#3(6(6#3(3$a5$F$S$K#8$m3$0#8#8$t3$0#\
8$z3$0#8$o3#8$y2#8$o1#8$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2(2(2(2$y3$0#8$o1#8$c1#8$W1#8$Z1#8$O#8#7(2(2(2\
(2(2$x3$0#8$d7$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2$w3$0#8$g1$s1#8$O#8#7(2(2$v3$0#8$z6$p1#8#7(2#6(5(5(5(4\
(4(3,k7P$d3#8#8#8$h3#8$XF#8$y2#8$o1#8$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2(2(2(2(2#3#3(6(6#3(3$K#8$m3$0#8\
#8$t3$0#8$z3$0#8$o3#8$y2#8$o1#8$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2(2(2(2$y3$0#8$o1#8$c1#8$W1#8$Z1#8$O#8\
#7(2(2(2(2(2$x3$0#8$d7$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2$w3$0#8$g1$s1#8$O#8#7(2(2$v3$0#8$z6$p1#8#7(2#6\
(5(5(5(4(4(3,k7P$m3$0#8#8$t3$0#8$z3$0#8$o3#8$y2#8$o1#8$kI#8$s1#8$O#8#7(2(2(2(2(2(2$y3$0#8$o1#8$kI\
#8$s1#8$O#8#7(2(2(2(2$x3$0#8,iZ1P$kI#8$s1#8$O#8#7(2(2(2$w3$0#8$g1$s1#8$O#8#7(2(2$v3$0#8$z6$p1#8#7\
(2#6(5(5(5(4(4(3$m1$0%2$no1$0%2,Yn1P,i4P(4(3#3(6(6#3(3(3$sE#8$S$d3#8#8#8$h3#8$g6#8$h6#8$e6#8$s1#8\
$O#8#7(2(2(2(2(2(2#3#3(6$m3$0#8#8$t3$0#8$z3$0#8$o3#8$y2#8$o1#8$kI#8$s1#8$O#8#7(2(2(2(2(2(2$y3$0#8\
$o1#8$kI#8$s1#8$O#8#7(2(2(2(2$x3$0#8,iZ1P$kI#8$s1#8$O#8#7(2(2(2$w3$0#8$g1$s1#8$O#8#7(2(2$v3$0#8$z\
6$p1#8#7(2#6(5(5(5(4(4(3$m1$0%2$no1$0%2,Yn1P,i4P(4(3#3(6#8$K#9$m3$0#9#9$t3$0#9$z3$0#9$o3#9$y2#9$o\
1#9$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2(2(2(2$y3$0#9$o1#9$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2(2$x3$0#9$d7$c1#9$\
W1#9$Z1#9$O#9#8(2(2(2(2$w3$0#9$g1$s1#9$O#9#8(2(2$v3$0#9$z6$p1#9#8(2#7(5(5(5(4(4(3,k7Q#0(6#4(3^$h7\
#8$m3$0#8#8$t3$0#8$z3$0#8$o3#8$y2#8$o1#8$kI#8$s1#8$O#8#7(2(2(2(2(2(2$y3$0#8$o1#8$kI#8$s1#8$O#8#7(\
2(2(2(2$x3$0#8,iZ1P$kI#8$s1#8$O#8#7(2(2(2$w3$0#8$g1$s1#8$O#8#7(2(2$v3$0#8$z6$p1#8#7(2#6(5(5(5(4(4\
(3$m1$0%2$no1$0%2,Yn1P,i4P(4(3#3(6$d3#8#8#8$h3#8$g6#8$h6#8$e6#8$s1#8$O#8#7(2(2(2(2(2(2#3#3(6$Zi6$\
0#8$g1$s1#8$O#8#7(2(2$v3$0#8$z6$p1#8#7(2#6(5#3(6(4(6(2$k2$K#8$m3$0#8#8$t3$0#8$z3$0#8$o3#8$y2#8$o1\
#8$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2(2(2(2$y3$0#8$o1#8$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2(2$x3$0#8$d7$c1#8$W\
1#8$Z1#8$O#8#7(2(2(2(2$w3$0#8$g1$s1#8$O#8#7(2(2$v3$0#8$z6$p1#8#7(2#6(5(5(5(4(4(3,k7P$m3$0#8#8$t3$\
0#8$z3$0#8$o3#8$y2#8$o1#8$kI#8$s1#8$O#8#7(2(2(2(2(2(2$y3$0#8$o1#8$kI#8$s1#8$O#8#7(2(2(2(2$x3$0#8,\
iZ1P$kI#8$s1#8$O#8#7(2(2(2$w3$0#8$g1$s1#8$O#8#7(2(2$v3$0#8$z6$p1#8#7(2#6(5(5(5(4(4(3$m1$0%2$no1$0\
%2,Yn1P,i4P(4(3#3(6(6#3(3$K#8#3#3(3$a5$F$S$K#8$m3$0#8#8$t3$0#8$z3$0#8$o3#8$y2#8$o1#8$c1#8$W1#8$Z1\
#8$O#8#7(2(2(2(2(2(2(2$y3$0#8$o1#8$c1#8$W1#8$Z1#8$O#8#7(2(2(2(2(2$x3$0#8$d7$c1#8$W1#8$Z1#8$O#8#7(\
2(2(2(2$w3$0#8$g1$s1#8$O#8#7(2(2$v3$0#8$z6$p1#8#7(2#6(5(5(5(4(4(3,k7P$m3$0#8#8$t3$0#8$z3$0#8$o3#8\
$y2#8$o1#8$kI#8$s1#8$O#8#7(2(2(2(2(2(2$y3$0#8$o1#8$kI#8$s1#8$O#8#7(2(2(2(2$x3$0#8,iZ1P$kI#8$s1#8$\
O#8#7(2(2(2$w3$0#8$g1$s1#8$O#8#7(2(2$v3$0#8$z6$p1#8#7(2#6(5(5(5(4(4(3$m1$0%2$no1$0%2,Yn1P,i4P(4(3\
#3(6(6#3(3$K#8#3#3(3(3$sE#8$S$m3$0#8#8$t3$0#8$ta2$0#8$dh1$0$wN$0$o6$0,tu1P(2(2(2$lY2$0#8$wN$0$o6$\
0,tu1P(2(2$Xp1$0#8$wN$0$o6$0,tu1P(2(2$kI#8$s1#8$O#8#7(2(2(2$w3$0#8$g1$s1#8$O#8#7(2(2$v3$0#8$z6$p1\
#8#7(2#6(5(5(5(4(4(3$G$0,xu1P,k4P(3$m3$0#8#8$t3$0#8$ta2$0#8$dh1$0$wN$0$o6$0,tu1P(2(2(2$lY2$0#8$wN\
$0$o6$0,tu1P(2(2$Xp1$0#8$wN$0$o6$0,tu1P(2(2$kI#8$s1#8$O#8#7(2(2(2$w3$0#8$g1$s1#8$O#8#7(2(2$v3$0#8\
$z6$p1#8#7(2#6(5(5(5(4(4(3,k4P#3(6(6#3#8$K#9#0#4(3^$uz2$0#8,tu1P$Xp1$0#8$wN$0$o6$0,tu1P(2(2$kI#8$\
s1#8$O#8#7(2(2(2$w3$0#8$g1$s1#8$O#8#7(2(2$v3$0#8$z6$p1#8#7(2#6(5(5(5,k4P$Yo3$0$u2$0$p6$0$y5$0$o6$\
0,tu1P(2(2(2(2,j4P$lw5$0,bm1P$e1$oH$hl2$0,bm1P$ft3$0,pi1P$e1,hv1P(4(3,zHP(6(4#3(7(6(2$xA#8#3(2(4(\
4(4(4$K#9$y4#9#9#9$Z5#9$i6#9$W1#9$Z1#9$O#9#8(2(2(2(2(2$m3$0#9#9$t3$0#9$z3$0#9$o3#9$y2#9$o1#9$c1#9\
$W1#9$Z1#9$O#9#8(2(2(2(2(2(2(2$y3$0#9$o1#9$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2(2$x3$0#9$d7$c1#9$W1#9$Z1#\
9$O#9#8(2(2(2(2$w3$0#9$g1$s1#9$O#9#8(2(2$v3$0#9$z6$p1#9#8(2#7(5(5(5(4(4(3,k7Q$d3#9#9#9$h3#9$g6#9$\
h6#9$e6#9$s1#9$O#9#8(2(2(2(2(2(2#4#3(6(6$m3$0#9#9$t3$0#9$z3$0#9$o3#9$y2#9$o1#9$c1#9$W1#9$Z1#9$O#9\
#8(2(2(2(2(2(2(2$y3$0#9$o1#9$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2(2$x3$0#9$d7$c1#9$W1#9$Z1#9$O#9#8(2(2(2(\
2$w3$0#9$g1$s1#9$O#9#8(2(2$v3$0#9$z6$p1#9#8(2#7(5(5(5(4(4(3,k7Q$y4#9#9#9$Z5#9$i6#9$W1#9$Z1#9$O#9#\
8(2(2(2(2(2#4#3(6(6(6#3(3$k2$K#9$y4#9#9#9$Z5#9$i6#9$W1#9$Z1#9$O#9#8(2(2(2(2(2$m3$0#9#9$t3$0#9$z3$\
0#9$o3#9$y2#9$o1#9$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2(2(2(2$y3$0#9$o1#9$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2(2$\
x3$0#9$d7$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2$w3$0#9$g1$s1#9$O#9#8(2(2$v3$0#9$z6$p1#9#8(2#7(5(5(5(4(4(3,\
k7Q$d3#9#9#9$h3#9$g6#9$h6#9$e6#9$s1#9$O#9#8(2(2(2(2(2(2#4#3(6(6$m3$0#9#9$t3$0#9$z3$0#9$o3#9$y2#9$\
o1#9$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2(2(2(2$y3$0#9$o1#9$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2(2$x3$0#9$d7$c1#9\
$W1#9$Z1#9$O#9#8(2(2(2(2$w3$0#9$g1$s1#9$O#9#8(2(2$v3$0#9$z6$p1#9#8(2#7(5(5(5(4(4(3,k7Q$y4#9#9#9$Z\
5#9$i6#9$W1#9$Z1#9$O#9#8(2(2(2(2(2#4#3(6(6(6#3(3$K#9$m3$0#9#9$t3$0#9$z3$0#9$o3#9$y2#9$o1#9$c1#9$W\
1#9$Z1#9$O#9#8(2(2(2(2(2(2(2$y3$0#9$o1#9$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2(2$x3$0#9$d7$c1#9$W1#9$Z1#9$\
O#9#8(2(2(2(2$w3$0#9$g1$s1#9$O#9#8(2(2$v3$0#9$z6$p1#9#8(2#7(5(5(5(4(4(3,k7Q$y4#9#9#9$Z5#9$i6#9$W1\
#9$Z1#9$O#9#8(2(2(2(2(2$d3#9#9#9$h3#9$g6#9$h6#9$e6#9$s1#9$O#9#8(2(2(2(2(2(2#4#3(6$y4#9#9#9$Z5#9$i\
6#9$W1#9$Z1#9$O#9#8(2(2(2(2(2#4#3(6(6(6#3(3$a5$F$S$K#9$y4#9#9#9$Z5#9$i6#9$W1#9$Z1#9$O#9#8(2(2(2(2\
(2$m3$0#9#9$t3$0#9$z3$0#9$o3#9$y2#9$o1#9$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2(2(2(2$y3$0#9$o1#9$c1#9$W1#9\
$Z1#9$O#9#8(2(2(2(2(2$x3$0#9$d7$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2$w3$0#9$g1$s1#9$O#9#8(2(2$v3$0#9$z6$p\
1#9#8(2#7(5(5(5(4(4(3,k7Q$d3#9#9#9$h3#9$g6#9$h6#9$e6#9$s1#9$O#9#8(2(2(2(2(2(2#4#3(6(6$m3$0#9#9$t3\
$0#9$z3$0#9$o3#9$y2#9$o1#9$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2(2(2(2$y3$0#9$o1#9$c1#9$W1#9$Z1#9$O#9#8(2(\
2(2(2(2$x3$0#9$d7$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2$w3$0#9$g1$s1#9$O#9#8(2(2$v3$0#9$z6$p1#9#8(2#7(5(5(\
5(4(4(3,k7Q$y4#9#9#9$Z5#9$i6#9$W1#9$Z1#9$O#9#8(2(2(2(2(2#4#3(6(6(6#3(3$K#9$m3$0#9#9$t3$0#9$z3$0#9\
$o3#9$y2#9$o1#9$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2(2(2(2$y3$0#9$o1#9$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2(2$x3$\
0#9$d7$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2$w3$0#9$g1$s1#9$O#9#8(2(2$v3$0#9$z6$p1#9#8(2#7(5(5(5(4(4(3,k7Q\
$y4#9#9#9$Z5#9$i6#9$W1#9$Z1#9$O#9#8(2(2(2(2(2$d3#9#9#9$h3#9$g6#9$h6#9$e6#9$s1#9$O#9#8(2(2(2(2(2(2\
#4#3(6$y4#9#9#9$Z5#9$i6#9$W1#9$Z1#9$O#9#8(2(2(2(2(2#4#3(6(6(6#3(3(3$sE#9$S$y4#9#9#9$Z5#9$i6#9$W1#\
9$Z1#9$O#9#8(2(2(2(2(2$m3$0#9#9$t3$0#9$z3$0#9$o3#9$y2#9$o1#9$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2(2(2(2$y\
3$0#9$o1#9$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2(2$x3$0#9$d7$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2$w3$0#9$g1$s1#9$O\
#9#8(2(2$v3$0#9$z6$p1#9#8(2#7(5(5(5(4(4(3,k7Q$d3#9#9#9$h3#9$g6#9$h6#9$e6#9$s1#9$O#9#8(2(2(2(2(2(2\
#4#3(6(6$m3$0#9#9$t3$0#9$z3$0#9$o3#9$y2#9$o1#9$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2(2(2(2$y3$0#9$o1#9$c1#\
9$W1#9$Z1#9$O#9#8(2(2(2(2(2$x3$0#9$d7$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2$w3$0#9$g1$s1#9$O#9#8(2(2$v3$0#\
9$z6$p1#9#8(2#7(5(5(5(4(4(3,k7Q$y4#9#9#9$Z5#9$i6#9$W1#9$Z1#9$O#9#8(2(2(2(2(2#4#3(6(6(6$m3$0#9#9$t\
3$0#9$z3$0#9$o3#9$y2#9$o1#9$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2(2(2(2$y3$0#9$o1#9$c1#9$W1#9$Z1#9$O#9#8(2\
(2(2(2(2$x3$0#9$d7$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2$w3$0#9$g1$s1#9$O#9#8(2(2$v3$0#9$z6$p1#9#8(2#7(5(5\
(5(4(4(3,k7Q$y4#9#9#9$Z5#9$i6#9$W1#9$Z1#9$O#9#8(2(2(2(2(2$d3#9#9#9$h3#9$g6#9$h6#9$e6#9$s1#9$O#9#8\
(2(2(2(2(2(2#4#3(6$y4#9#9#9$Z5#9$i6#9$W1#9$Z1#9$O#9#8(2(2(2(2(2#4#3(6(6(6#9$K#A#0#4(3^$h7#9$m3$0#\
9#9$t3$0#9$z3$0#9$o3#9$y2#9$o1#9$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2(2(2(2$y3$0#9$o1#9$c1#9$W1#9$Z1#9$O#\
9#8(2(2(2(2(2$x3$0#9$d7$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2$w3$0#9$g1$s1#9$O#9#8(2(2$v3$0#9$z6$p1#9#8(2#\
7(5(5(5(4(4(3,k7Q$y4#9#9#9$Z5#9$i6#9$W1#9$Z1#9$O#9#8(2(2(2(2(2$d3#9#9#9$h3#9$g6#9$h6#9$e6#9$s1#9$\
O#9#8(2(2(2(2(2(2#4#3(6$y4#9#9#9$Z5#9$i6#9$W1#9$Z1#9$O#9#8(2(2(2(2(2#4#3(6(6(6$y4#9#9#9$Z5#9$i6#9\
$W1#9$Z1#9$O#9#8(2(2(2(2(2$m3$0#9#9$t3$0#9$z3$0#9$o3#9$y2#9$o1#9$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2(2(2\
(2$y3$0#9$o1#9$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2(2$x3$0#9$d7$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2$w3$0#9$g1$s1\
#9$O#9#8(2(2$v3$0#9$z6$p1#9#8(2#7(5(5(5(4(4(3,k7Q$d3#9#9#9$h3#9$g6#9$h6#9$e6#9$s1#9$O#9#8(2(2(2(2\
(2(2#4#3(6(6$m3$0#9#9$t3$0#9$z3$0#9$o3#9$y2#9$o1#9$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2(2(2(2$y3$0#9$o1#9\
$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2(2$x3$0#9$d7$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2$w3$0#9$g1$s1#9$O#9#8(2(2$v\
3$0#9$z6$p1#9#8(2#7(5(5(5(4(4(3,k7Q$y4#9#9#9$Z5#9$i6#9$W1#9$Z1#9$O#9#8(2(2(2(2(2#4#3(6(6(6$ltC$0#\
9$Z1#9$O#9#8(2(2$x3$0#9$d7$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2$w3$0#9$g1$s1#9$O#9#8(2(2$v3$0#9$z6$p1#9#8\
(2#7(5(5(5,k7Q$d3#9#9#9$h3#9$g6#9$h6#9$e6#9$s1#9$O#9#8(2(2(2(2(2(2#4#3(6$y4#9#9#9$Z5#9$i6#9$W1#9$\
Z1#9$O#9#8(2(2(2(2(2#4#3(6(7(4(6(2$k2$K#9$m3$0#9#9$t3$0#9$z3$0#9$o3#9$y2#9$o1#9$c1#9$W1#9$Z1#9$O#\
9#8(2(2(2(2(2(2(2$y3$0#9$o1#9$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2(2$x3$0#9$d7$c1#9$W1#9$Z1#9$O#9#8(2(2(2\
(2$w3$0#9$g1$s1#9$O#9#8(2(2$v3$0#9$z6$p1#9#8(2#7(5(5(5(4(4(3,k7Q$y4#9#9#9$Z5#9$i6#9$W1#9$Z1#9$O#9\
#8(2(2(2(2(2$d3#9#9#9$h3#9$g6#9$h6#9$e6#9$s1#9$O#9#8(2(2(2(2(2(2#4#3(6$y4#9#9#9$Z5#9$i6#9$W1#9$Z1\
#9$O#9#8(2(2(2(2(2#4#3(6(6(6#3(3$K#9$m3$0#9#9$t3$0#9$z3$0#9$o3#9$y2#9$o1#9$c1#9$W1#9$Z1#9$O#9#8(2\
(2(2(2(2(2(2$y3$0#9$o1#9$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2(2$x3$0#9$d7$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2$w3\
$0#9$g1$s1#9$O#9#8(2(2$v3$0#9$z6$p1#9#8(2#7(5(5(5(4(4(3,k7Q$d3#9#9#9$h3#9$XF#9$y2#9$o1#9$c1#9$W1#\
9$Z1#9$O#9#8(2(2(2(2(2(2(2(2#3#3(6(6#3(3$a5$F$S$K#9$m3$0#9#9$t3$0#9$z3$0#9$o3#9$y2#9$o1#9$c1#9$W1\
#9$Z1#9$O#9#8(2(2(2(2(2(2(2$y3$0#9$o1#9$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2(2$x3$0#9$d7$c1#9$W1#9$Z1#9$O\
#9#8(2(2(2(2$w3$0#9$g1$s1#9$O#9#8(2(2$v3$0#9$z6$p1#9#8(2#7(5(5(5(4(4(3,k7Q$y4#9#9#9$Z5#9$i6#9$W1#\
9$Z1#9$O#9#8(2(2(2(2(2$d3#9#9#9$h3#9$g6#9$h6#9$e6#9$s1#9$O#9#8(2(2(2(2(2(2#4#3(6$y4#9#9#9$Z5#9$i6\
#9$W1#9$Z1#9$O#9#8(2(2(2(2(2#4#3(6(6(6#3(3$K#9$m3$0#9#9$t3$0#9$z3$0#9$o3#9$y2#9$o1#9$c1#9$W1#9$Z1\
#9$O#9#8(2(2(2(2(2(2(2$y3$0#9$o1#9$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2(2$x3$0#9$d7$c1#9$W1#9$Z1#9$O#9#8(\
2(2(2(2$w3$0#9$g1$s1#9$O#9#8(2(2$v3$0#9$z6$p1#9#8(2#7(5(5(5(4(4(3,k7Q$d3#9#9#9$h3#9$XF#9$y2#9$o1#\
9$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2(2(2(2(2#3#3(6(6#3(3(3$sE#9$S$y4#9#9#9$Z5#9$i6#9$W1#9$Z1#9$O#9#8(2(\
2(2(2(2$d3#9#9#9$h3#9$XF#9$y2#9$o1#9$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2(2(2(2(2#4#3(6$y4#9#9#9$Z5#9$i6#\
9$W1#9$Z1#9$O#9#8(2(2(2(2(2#4#3(6(6$d3#9#9#9$h3#9$XF#9$y2#9$o1#9$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2(2(2\
(2(2#3#3(6#9$K#A$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$\
o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2\
(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R#0(6#4(3^$gW6#9$O#9#8(2#4#3#3(5(6(2$k2$K#9$m3$0#9#9$t3$0#9\
$z3$0#9$o3#9$y2#9$o1#9$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2(2(2(2$y3$0#9$o1#9$c1#9$W1#9$Z1#9$O#9#8(2(2(2(\
2(2$x3$0#9$d7$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2$w3$0#9$g1$s1#9$O#9#8(2(2$v3$0#9$z6$p1#9#8(2#7(5(5(5(4(\
4(3,k7Q$d3#9#9#9$h3#9$XF#9$y2#9$o1#9$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2(2(2(2(2#3#3(6(6#3(3$K#9$m3$0#9#\
9$t3$0#9$z3$0#9$o3#9$y2#9$o1#9$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2(2(2(2$y3$0#9$o1#9$c1#9$W1#9$Z1#9$O#9#\
8(2(2(2(2(2$x3$0#9$d7$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2$w3$0#9$g1$s1#9$O#9#8(2(2$v3$0#9$z6$p1#9#8(2#7(\
5(5(5(4(4(3,k7Q$m3$0#9#9$t3$0#9$z3$0#9$o3#9$y2#9$o1#9$kI#9$s1#9$O#9#8(2(2(2(2(2(2$y3$0#9$o1#9$kI#\
9$s1#9$O#9#8(2(2(2(2$x3$0#9,iZ1Q$kI#9$s1#9$O#9#8(2(2(2$w3$0#9$g1$s1#9$O#9#8(2(2$v3$0#9$z6$p1#9#8(\
2#7(5(5(5(4(4(3$m1$0%2$no1$0%2,Yn1Q,i4Q(4(3#3(6(6#3(3$a5$F$S$K#9$m3$0#9#9$t3$0#9$z3$0#9$o3#9$y2#9\
$o1#9$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2(2(2(2$y3$0#9$o1#9$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2(2$x3$0#9$d7$c1#\
9$W1#9$Z1#9$O#9#8(2(2(2(2$w3$0#9$g1$s1#9$O#9#8(2(2$v3$0#9$z6$p1#9#8(2#7(5(5(5(4(4(3,k7Q$d3#9#9#9$\
h3#9$XF#9$y2#9$o1#9$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2(2(2(2(2#3#3(6(6#3(3$K#9$m3$0#9#9$t3$0#9$z3$0#9$o\
3#9$y2#9$o1#9$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2(2(2(2$y3$0#9$o1#9$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2(2$x3$0#\
9$d7$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2$w3$0#9$g1$s1#9$O#9#8(2(2$v3$0#9$z6$p1#9#8(2#7(5(5(5(4(4(3,k7Q$m\
3$0#9#9$t3$0#9$z3$0#9$o3#9$y2#9$o1#9$kI#9$s1#9$O#9#8(2(2(2(2(2(2$y3$0#9$o1#9$kI#9$s1#9$O#9#8(2(2(\
2(2$x3$0#9,iZ1Q$kI#9$s1#9$O#9#8(2(2(2$w3$0#9$g1$s1#9$O#9#8(2(2$v3$0#9$z6$p1#9#8(2#7(5(5(5(4(4(3$m\
1$0%2$no1$0%2,Yn1Q,i4Q(4(3#3(6(6#3(3(3$sE#9$S$d3#9#9#9$h3#9$g6#9$h6#9$e6#9$s1#9$O#9#8(2(2(2(2(2(2\
#3#3(6$m3$0#9#9$t3$0#9$z3$0#9$o3#9$y2#9$o1#9$kI#9$s1#9$O#9#8(2(2(2(2(2(2$y3$0#9$o1#9$kI#9$s1#9$O#\
9#8(2(2(2(2$x3$0#9,iZ1Q$kI#9$s1#9$O#9#8(2(2(2$w3$0#9$g1$s1#9$O#9#8(2(2$v3$0#9$z6$p1#9#8(2#7(5(5(5\
(4(4(3$m1$0%2$no1$0%2,Yn1Q,i4Q(4(3#3(6#9$K#A$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A\
$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(\
2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R#0(6#4(3^$h7#9$m3$0#9#9$t3$0#9\
$z3$0#9$o3#9$y2#9$o1#9$kI#9$s1#9$O#9#8(2(2(2(2(2(2$y3$0#9$o1#9$kI#9$s1#9$O#9#8(2(2(2(2$x3$0#9,iZ1\
Q$kI#9$s1#9$O#9#8(2(2(2$w3$0#9$g1$s1#9$O#9#8(2(2$v3$0#9$z6$p1#9#8(2#7(5(5(5(4(4(3$m1$0%2$no1$0%2,\
Yn1Q,i4Q(4(3#3(6$d3#9#9#9$h3#9$g6#9$h6#9$e6#9$s1#9$O#9#8(2(2(2(2(2(2#3#3(6$Zi6$0#9$g1$s1#9$O#9#8(\
2(2$v3$0#9$z6$p1#9#8(2#7(5#3(6(4(6(2$k2$K#9$m3$0#9#9$t3$0#9$z3$0#9$o3#9$y2#9$o1#9$c1#9$W1#9$Z1#9$\
O#9#8(2(2(2(2(2(2(2$y3$0#9$o1#9$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2(2$x3$0#9$d7$c1#9$W1#9$Z1#9$O#9#8(2(2\
(2(2$w3$0#9$g1$s1#9$O#9#8(2(2$v3$0#9$z6$p1#9#8(2#7(5(5(5(4(4(3,k7Q$m3$0#9#9$t3$0#9$z3$0#9$o3#9$y2\
#9$o1#9$kI#9$s1#9$O#9#8(2(2(2(2(2(2$y3$0#9$o1#9$kI#9$s1#9$O#9#8(2(2(2(2$x3$0#9,iZ1Q$kI#9$s1#9$O#9\
#8(2(2(2$w3$0#9$g1$s1#9$O#9#8(2(2$v3$0#9$z6$p1#9#8(2#7(5(5(5(4(4(3$m1$0%2$no1$0%2,Yn1Q,i4Q(4(3#3(\
6(6#3(3$K#9#3#3(3$a5$F$S$K#9$m3$0#9#9$t3$0#9$z3$0#9$o3#9$y2#9$o1#9$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2(2\
(2(2$y3$0#9$o1#9$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2(2$x3$0#9$d7$c1#9$W1#9$Z1#9$O#9#8(2(2(2(2$w3$0#9$g1$\
s1#9$O#9#8(2(2$v3$0#9$z6$p1#9#8(2#7(5(5(5(4(4(3,k7Q$m3$0#9#9$t3$0#9$z3$0#9$o3#9$y2#9$o1#9$kI#9$s1\
#9$O#9#8(2(2(2(2(2(2$y3$0#9$o1#9$kI#9$s1#9$O#9#8(2(2(2(2$x3$0#9,iZ1Q$kI#9$s1#9$O#9#8(2(2(2$w3$0#9\
$g1$s1#9$O#9#8(2(2$v3$0#9$z6$p1#9#8(2#7(5(5(5(4(4(3$m1$0%2$no1$0%2,Yn1Q,i4Q(4(3#3(6(6#3(3$K#9#3#3\
(3(3$sE#9$S$m3$0#9#9$t3$0#9$ta2$0#9$dh1$0$wN$0$o6$0,tu1Q(2(2(2$lY2$0#9$wN$0$o6$0,tu1Q(2(2$Xp1$0#9\
$wN$0$o6$0,tu1Q(2(2$kI#9$s1#9$O#9#8(2(2(2$w3$0#9$g1$s1#9$O#9#8(2(2$v3$0#9$z6$p1#9#8(2#7(5(5(5(4(4\
(3$G$0,xu1Q,k4Q(3$m3$0#9#9$t3$0#9$ta2$0#9$dh1$0$wN$0$o6$0,tu1Q(2(2(2$lY2$0#9$wN$0$o6$0,tu1Q(2(2$X\
p1$0#9$wN$0$o6$0,tu1Q(2(2$kI#9$s1#9$O#9#8(2(2(2$w3$0#9$g1$s1#9$O#9#8(2(2$v3$0#9$z6$p1#9#8(2#7(5(5\
(5(4(4(3,k4Q#3(6(6#3#9$K#A#0#4(3^$uz2$0#9,tu1Q$Xp1$0#9$wN$0$o6$0,tu1Q(2(2$kI#9$s1#9$O#9#8(2(2(2$w\
3$0#9$g1$s1#9$O#9#8(2(2$v3$0#9$z6$p1#9#8(2#7(5(5(5,k4Q$Yo3$0$u2$0$p6$0$y5$0$o6$0,tu1Q(2(2(2(2,j4Q\
$lw5$0,bm1Q$e1$oH$hl2$0,bm1Q$ft3$0,pi1Q$e1,hv1Q(4(3,zHQ(6(4#3(7(6(2$xA#9#3(2(4(4(4(4&ZkA$W9#A$cC#\
A#9(2$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2#5#6(6(3$W9#A$cC#A#9(2$d3#A#A#A$h3#A$g6#\
A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2#4#6(6(3$W9#A$cC#A#9(2$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(\
2(2(2(2(2(2$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$\
c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3\
$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2#5#4(6(6#6(\
6(3$W9#A$cC#A#9(2$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A\
$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(\
2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2#5#4(6(6(3$c\
6$F$0$M$0$0$0,QR$a1$0$1$0,h1R$W9#A$cC#A#9(2$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2#5\
#6(6(3,r2R(6$a1$0$1$0,h1R$W9#A$cC#A#9(2$d3#A#A#A$h3#A$XF#A$y2#A$o1#A$c1#A$xH#A$_F#A$tE#A$O#A#9(2(\
2(2(2(2(2(2(2(2$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#\
A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1\
#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$d3#A#A#A$h3#A\
$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2#5#4(6(6$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1\
#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(\
2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#\
A$O#A#9(2(2(2(2(2#5#4(6(6(6#6(6(3,r2R(6(6$E$0$0$0,t3R,k4R$M$0$0$0,QR$a1$0$1$0,h1R$W9#A$cC#A#9(2$d\
3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#\
A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#\
A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$d3#A#A#A$h3#A$g6#A$h6#A\
$e6#A$s1#A$O#A#9(2(2(2(2(2(2#5#4(6(6#6(6(3,r2R(6$a1$0$1$0,h1R$W9#A$cC#A#9(2$m3$0#A#A$t3$0#A$z3$0#\
A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3\
$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7\
R$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2#5#4(6(6(3,r2R(6(6(6(3$F$0$M$0$0$0,QR$a1$0$1$0,h1R$\
W9#A$cC#A#9(2$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2#5#6(6(3,r2R(6$a1$0$1$0,h1R$W9#A\
$cC#A#9(2$d3#A#A#A$h3#A$XF#A$y2#A$o1#A$c1#A$xH#A$_F#A$tE#A$O#A#9(2(2(2(2(2(2(2(2(2#4#6(6(3,r2R(6(\
6$E$0$0$0,t3R,k4R$M$0$0$0,QR$a1$0$1$0,h1R$W9#A$cC#A#9(2$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2\
(2(2(2(2(2$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c\
1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$\
0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2#5#4(6(6#6(6\
(3,r2R(6$a1$0$1$0,h1R$W9#A$cC#A#9(2$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(\
2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$\
0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2\
(2(2(2#5#4(6(6(3,r2R(6(6(6(3$sE#A$S$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$m3$0#A#A$t3$0#A$\
z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2\
(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4\
(3,k7R$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2#5#4(6(6$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2\
#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c\
1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$y4#A#A#\
A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2#5#4(6(6(6#4#A$F$0$M$0$0$0,QS$a1$0$1$0,h1S$W9#B$cC#B#A(2$d3#\
B#B#B$h3#B$g6#B$h6#B$e6#B$s1#B$O#B#A(2(2(2(2(2(2#6#7(6(3,r2S(6$a1$0$1$0,h1S$W9#B$cC#B#A(2$d3#B#B#\
B$h3#B$XF#B$y2#B$o1#B$c1#B$xH#B$_F#B$tE#B$O#B#A(2(2(2(2(2(2(2(2(2#0#7(6(3,r2S(6(6$E$0$0$0,t3S,k4S\
$M$0$0$0,QS$a1$0$1$0,h1S$W9#B$cC#B#A(2$d3#B#B#B$h3#B$g6#B$h6#B$e6#B$s1#B$O#B#A(2(2(2(2(2(2$m3$0#B\
#B$t3$0#B$z3$0#B$o3#B$y2#B$o1#B$c1#B$W1#B$Z1#B$O#B#A(2(2(2(2(2(2(2$y3$0#B$o1#B$c1#B$W1#B$Z1#B$O#B\
#A(2(2(2(2(2$x3$0#B$d7$c1#B$W1#B$Z1#B$O#B#A(2(2(2(2$w3$0#B$g1$s1#B$O#B#A(2(2$v3$0#B$z6$p1#B#A(2#9\
(5(5(5(4(4(3,k7S$d3#B#B#B$h3#B$g6#B$h6#B$e6#B$s1#B$O#B#A(2(2(2(2(2(2#6#5(6(6#7(6(3,r2S(6$a1$0$1$0\
,h1S$W9#B$cC#B#A(2$m3$0#B#B$t3$0#B$z3$0#B$o3#B$y2#B$o1#B$c1#B$W1#B$Z1#B$O#B#A(2(2(2(2(2(2(2$y3$0#\
B$o1#B$c1#B$W1#B$Z1#B$O#B#A(2(2(2(2(2$x3$0#B$d7$c1#B$W1#B$Z1#B$O#B#A(2(2(2(2$w3$0#B$g1$s1#B$O#B#A\
(2(2$v3$0#B$z6$p1#B#A(2#9(5(5(5(4(4(3,k7S$y4#B#B#B$Z5#B$i6#B$W1#B$Z1#B$O#B#A(2(2(2(2(2#6#5(6(6(3,\
r2S(6(6(6(3^#0(6$c6$F$0$M$0$0$0,QR$a1$0$1$0,h1R$W9#A$cC#A#9(2$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O\
#A#9(2(2(2(2(2(2#5#6(6(3,r2R(6$a1$0$1$0,h1R$W9#A$cC#A#9(2$y4#A#A#A$Z5#A$i6#A$xH#A$_F#A$tE#A$O#A#9\
(2(2(2(2(2(2$d3#A#A#A$h3#A$XF#A$y2#A$o1#A$c1#A$xH#A$_F#A$tE#A$O#A#9(2(2(2(2(2(2(2(2(2$m3$0#A#A$t3\
$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(\
2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(\
5(4(4(3,k7R$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2#5#4(6(6#6(6$m3$0#A#A$t3$0#A$z3$0#\
A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3\
$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7\
R$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2#5#4(6(6(6(3,r2R(6(6$E$0$0$0,t3R,k4R$M$0$0$0,QR$a1$\
0$1$0,h1R$W9#A$cC#A#9(2$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2$m3$0#A#A$t3$0#A$z3$0#\
A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3\
$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7\
R$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2#5#4(6(6#6(6(3,r2R(6$a1$0$1$0,h1R$W9#A$cC#A#\
9(2$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#\
A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$\
p1#A#9(2#8(5(5(5(4(4(3,k7R$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2#5#4(6(6(3,r2R(6(6(6(3$F$0\
$M$0$0$0,QR$a1$0$1$0,h1R$W9#A$cC#A#9(2$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2#5#6(6(\
3,r2R(6$a1$0$1$0,h1R$W9#A$cC#A#9(2$d3#A#A#A$h3#A$XF#A$y2#A$o1#A$c1#A$xH#A$_F#A$tE#A$O#A#9(2(2(2(2\
(2(2(2(2(2$y4#A#A#A$Z5#A$i6#A$xH#A$_F#A$tE#A$O#A#9(2(2(2(2(2(2$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o\
1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$\
W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$d3#A#A#A$h3\
#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2#5#4(6(6$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$\
Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#\
9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$y4#A#A#A$Z5#A$i6#A$W1#A$Z\
1#A$O#A#9(2(2(2(2(2#5#4(6(6(6#6(6(3,r2R(6(6$E$0$0$0,t3R,k4R$M$0$0$0,QR$a1$0$1$0,h1R$W9#A$cC#A#9(2\
$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W\
1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$\
O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$d3#A#A#A$h3#A$g6#A$h6\
#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2#5#4(6(6#6(6(3,r2R(6$a1$0$1$0,h1R$W9#A$cC#A#9(2$m3$0#A#A$t3$0#A$z3$\
0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$\
x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,\
k7R$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2#5#4(6(6(3,r2R(6(6(6(3$sE#A$S$y4#A#A#A$Z5#A$i6#A$\
xH#A$_F#A$tE#A$O#A#9(2(2(2(2(2(2$d3#A#A#A$h3#A$XF#A$y2#A$o1#A$c1#A$xH#A$_F#A$tE#A$O#A#9(2(2(2(2(2\
(2(2(2(2$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#\
A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#\
A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2#5#4(6(6#6(6$m\
3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#\
A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#\
9(2#8(5(5(5(4(4(3,k7R$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2#5#4(6(6(6$d3#A#A#A$h3#A$XF#A$y\
2#A$o1#A$c1#A$xH#A$_F#A$tE#A$O#A#9(2(2(2(2(2(2(2(2(2$y4#A#A#A$Z5#A$i6#A$xH#A$_F#A$tE#A$O#A#9(2(2(\
2(2(2(2$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A\
$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A\
$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2#5#4(6(6$m3$0#A\
#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A\
#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8\
(5(5(5(4(4(3,k7R$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2#5#4(6(6(6#6(6#A$F$0$M$0$0$0,QS$a1$0\
$1$0,h1S$W9#B$cC#B#A(2$d3#B#B#B$h3#B$g6#B$h6#B$e6#B$s1#B$O#B#A(2(2(2(2(2(2#6#7(6(3,r2S(6$a1$0$1$0\
,h1S$W9#B$cC#B#A(2#0(3,r2S(6(6$E$0$0$0,t3S,k4S$M$0$0$0,QS$a1$0$1$0,h1S$W9#B$cC#B#A(2$d3#B#B#B$h3#\
B$g6#B$h6#B$e6#B$s1#B$O#B#A(2(2(2(2(2(2$m3$0#B#B$t3$0#B$z3$0#B$o3#B$y2#B$o1#B$c1#B$W1#B$Z1#B$O#B#\
A(2(2(2(2(2(2(2$y3$0#B$o1#B$c1#B$W1#B$Z1#B$O#B#A(2(2(2(2(2$x3$0#B$d7$c1#B$W1#B$Z1#B$O#B#A(2(2(2(2\
$w3$0#B$g1$s1#B$O#B#A(2(2$v3$0#B$z6$p1#B#A(2#9(5(5(5(4(4(3,k7S$d3#B#B#B$h3#B$g6#B$h6#B$e6#B$s1#B$\
O#B#A(2(2(2(2(2(2#6#5(6(6#7(6(3,r2S(6$a1$0$1$0,h1S$W9#B$cC#B#A(2$m3$0#B#B$t3$0#B$z3$0#B$o3#B$y2#B\
$o1#B$c1#B$W1#B$Z1#B$O#B#A(2(2(2(2(2(2(2$y3$0#B$o1#B$c1#B$W1#B$Z1#B$O#B#A(2(2(2(2(2$x3$0#B$d7$c1#\
B$W1#B$Z1#B$O#B#A(2(2(2(2$w3$0#B$g1$s1#B$O#B#A(2(2$v3$0#B$z6$p1#B#A(2#9(5(5(5(4(4(3,k7S$y4#B#B#B$\
Z5#B$i6#B$W1#B$Z1#B$O#B#A(2(2(2(2(2#6#5(6(6(3,r2S(6(6(6(3^$dsB#A$tE#A$O#A#9(2(2$m3$0#A#A$t3$0#A$z\
3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(\
2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(\
3,k7R$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2#5#4(6(6#6$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y\
2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$\
c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$y4#A#A\
#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2#5#4(6(6(5(6$c6$F$0$M$0$0$0,QR$a1$0$1$0,h1R$W9#A$cC#A#9(2$d\
3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(\
2(2(2$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W\
1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z\
6$p1#A#9(2#8(5(5(5(4(4(3,k7R$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2#5#4(6(6$m3$0#A#A\
$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9\
(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5\
(5(5(4(4(3,k7R$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2#5#4(6(6(6#6(6(3,r2R(6$a1$0$1$0,h1R$W9\
#A$cC#A#9(2$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(\
2(2(2(2(2(2$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$\
c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3\
$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2#5#4(6(6#6(\
6$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$\
Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1\
#A#9(2#8(5(5(5(4(4(3,k7R$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2#5#4(6(6(6(3,r2R(6(6$E$0$0$0\
,t3R,k4R$M$0$0$0,QR$a1$0$1$0,h1R$W9#A$cC#A#9(2$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(\
2$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$\
Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1\
#A#9(2#8(5(5(5(4(4(3,k7R$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2#5#4(6(6#6(6(3,r2R(6$\
a1$0$1$0,h1R$W9#A$cC#A#9(2$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2\
(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1\
#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2#5#\
4(6(6(3,r2R(6(6(6(3$F$0$M$0$0$0,QR$a1$0$1$0,h1R$W9#A$cC#A#9(2$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O\
#A#9(2(2(2(2(2(2#5#6(6(3,r2R(6$a1$0$1$0,h1R$W9#A$cC#A#9(2$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(\
2(2(2$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c\
1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$\
Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$d3#A#A#A$h3#A$g6\
#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2#5#4(6(6#6(6$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z\
1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9\
(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$y4#A#A#A$Z5#A$i6#A$W1#A$Z1\
#A$O#A#9(2(2(2(2(2#5#4(6(6(6(3,r2R(6(6$E$0$0$0,t3R,k4R$M$0$0$0,QR$a1$0$1$0,h1R$W9#A$cC#A#9(2$d3#A\
#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z\
1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9\
(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$d3#A#A#A$h3#A$g6#A$h6#A$e6\
#A$s1#A$O#A#9(2(2(2(2(2(2#5#4(6(6#6(6(3,r2R(6$a1$0$1$0,h1R$W9#A$cC#A#9(2$m3$0#A#A$t3$0#A$z3$0#A$o\
3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#\
A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$y\
4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2#5#4(6(6(3,r2R(6(6(6(3$sE#A$S$d3#A#A#A$h3#A$g6#A$h6#A$\
e6#A$s1#A$O#A#9(2(2(2(2(2(2$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(\
2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s\
1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(\
2(2(2#5#4(6(6$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#\
A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$\
v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2#5#4(6(6(6#5#A$F\
$0$M$0$0$0,QS$a1$0$1$0,h1S$W9#B$cC#B#A(2$d3#B#B#B$h3#B$g6#B$h6#B$e6#B$s1#B$O#B#A(2(2(2(2(2(2#0#7(\
6(3,r2S(6$a1$0$1$0,h1S$W9#B$cC#B#A(2$y4#B#B#B$Z5#B$i6#B$W1#B$Z1#B$O#B#A(2(2(2(2(2$d3#B#B#B$h3#B$g\
6#B$h6#B$e6#B$s1#B$O#B#A(2(2(2(2(2(2$m3$0#B#B$t3$0#B$z3$0#B$o3#B$y2#B$o1#B$c1#B$W1#B$Z1#B$O#B#A(2\
(2(2(2(2(2(2$y3$0#B$o1#B$c1#B$W1#B$Z1#B$O#B#A(2(2(2(2(2$x3$0#B$d7$c1#B$W1#B$Z1#B$O#B#A(2(2(2(2$w3\
$0#B$g1$s1#B$O#B#A(2(2$v3$0#B$z6$p1#B#A(2#9(5(5(5(4(4(3,k7S$d3#B#B#B$h3#B$g6#B$h6#B$e6#B$s1#B$O#B\
#A(2(2(2(2(2(2#6#5(6(6#7(6$m3$0#B#B$t3$0#B$z3$0#B$o3#B$y2#B$o1#B$c1#B$W1#B$Z1#B$O#B#A(2(2(2(2(2(2\
(2$y3$0#B$o1#B$c1#B$W1#B$Z1#B$O#B#A(2(2(2(2(2$x3$0#B$d7$c1#B$W1#B$Z1#B$O#B#A(2(2(2(2$w3$0#B$g1$s1\
#B$O#B#A(2(2$v3$0#B$z6$p1#B#A(2#9(5(5(5(4(4(3,k7S$y4#B#B#B$Z5#B$i6#B$W1#B$Z1#B$O#B#A(2(2(2(2(2#6#\
5(6(6(6(3,r2S(6(6$E$0$0$0,t3S,k4S$M$0$0$0,QS$a1$0$1$0,h1S$W9#B$cC#B#A(2$d3#B#B#B$h3#B$g6#B$h6#B$e\
6#B$s1#B$O#B#A(2(2(2(2(2(2$m3$0#B#B$t3$0#B$z3$0#B$o3#B$y2#B$o1#B$c1#B$W1#B$Z1#B$O#B#A(2(2(2(2(2(2\
(2$y3$0#B$o1#B$c1#B$W1#B$Z1#B$O#B#A(2(2(2(2(2$x3$0#B$d7$c1#B$W1#B$Z1#B$O#B#A(2(2(2(2$w3$0#B$g1$s1\
#B$O#B#A(2(2$v3$0#B$z6$p1#B#A(2#9(5(5(5(4(4(3,k7S$d3#B#B#B$h3#B$g6#B$h6#B$e6#B$s1#B$O#B#A(2(2(2(2\
(2(2#6#5(6(6#7(6(3,r2S(6$a1$0$1$0,h1S$W9#B$cC#B#A(2$m3$0#B#B$t3$0#B$z3$0#B$o3#B$y2#B$o1#B$c1#B$W1\
#B$Z1#B$O#B#A(2(2(2(2(2(2(2$y3$0#B$o1#B$c1#B$W1#B$Z1#B$O#B#A(2(2(2(2(2$x3$0#B$d7$c1#B$W1#B$Z1#B$O\
#B#A(2(2(2(2$w3$0#B$g1$s1#B$O#B#A(2(2$v3$0#B$z6$p1#B#A(2#9(5(5(5(4(4(3,k7S$y4#B#B#B$Z5#B$i6#B$W1#\
B$Z1#B$O#B#A(2(2(2(2(2#6#5(6(6(3,r2S(6(6(6(3^#1(6$c6$F$0$M$0$0$0,QR$a1$0$1$0,h1R$W9#A$cC#A#9(2$d3\
#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2\
(2(2$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1\
#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6\
$p1#A#9(2#8(5(5(5(4(4(3,k7R$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2#5#4(6(6#6(6$m3$0#\
A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#\
A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#\
8(5(5(5(4(4(3,k7R$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2#5#4(6(6(6(3,r2R(6$a1$0$1$0,h1R$W9#\
A$cC#A#9(2$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2\
(2(2(2(2(2$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c\
1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$\
0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2#5#4(6(6#6(6\
$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z\
1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#\
A#9(2#8(5(5(5(4(4(3,k7R$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2#5#4(6(6(6(3,r2R(6(6$E$0$0$0,\
t3R,k4R$M$0$0$0,QR$a1$0$1$0,h1R$W9#A$cC#A#9(2$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2\
$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z\
1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#\
A#9(2#8(5(5(5(4(4(3,k7R$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2#5#4(6(6#6(6(3,r2R(6$a\
1$0$1$0,h1R$W9#A$cC#A#9(2$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(\
2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#\
A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2#5#4\
(6(6(3,r2R(6(6(6(3$F$0$M$0$0$0,QR$a1$0$1$0,h1R$W9#A$cC#A#9(2$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#\
A#9(2(2(2(2(2(2$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y\
2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$\
c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$d3#A#A\
#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2#5#4(6(6$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$\
W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A\
$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$y4#A#A#A$Z5#A$i6#A$W\
1#A$Z1#A$O#A#9(2(2(2(2(2#5#4(6(6(6#6(6(3,r2R(6$a1$0$1$0,h1R$W9#A$cC#A#9(2$y4#A#A#A$Z5#A$i6#A$W1#A\
$Z1#A$O#A#9(2(2(2(2(2$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2$m3$0#A#A$t3$0#A$z3$0#A$\
o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0\
#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$\
d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2#5#4(6(6#6(6$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$\
o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A\
$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$y4#A#A#A$Z\
5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2#5#4(6(6(6(3,r2R(6(6$E$0$0$0,t3R,k4R$M$0$0$0,QR$a1$0$1$0,h1R$W9\
#A$cC#A#9(2$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$\
o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A\
$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$d3#A#A#A$h\
3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2#5#4(6(6#6(6(3,r2R(6$a1$0$1$0,h1R$W9#A$cC#A#9(2$m3$0#A#A\
$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9\
(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5\
(5(5(4(4(3,k7R$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2#5#4(6(6(3,r2R(6(6(6(3$sE#A$S$d3#A#A#A\
$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2$m\
3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#\
A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#\
9(2#8(5(5(5(4(4(3,k7R$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2#5#4(6(6#6(6$m3$0#A#A$t3\
$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(\
2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(\
5(4(4(3,k7R$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2#5#4(6(6(6$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s\
1#A$O#A#9(2(2(2(2(2(2$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2$m3$0#A#A$t3$0#A$z3$0#A$\
o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0\
#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$\
d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2#5#4(6(6$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A\
$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#\
A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$y4#A#A#A$Z5#A$\
i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2#5#4(6(6(6#6(6#A$F$0$M$0$0$0,QS$a1$0$1$0,h1S$W9#B$cC#B#A(2#0(3,r2S(\
6$a1$0$1$0,h1S$W9#B$cC#B#A(2$y4#B#B#B$Z5#B$i6#B$W1#B$Z1#B$O#B#A(2(2(2(2(2$d3#B#B#B$h3#B$g6#B$h6#B\
$e6#B$s1#B$O#B#A(2(2(2(2(2(2$m3$0#B#B$t3$0#B$z3$0#B$o3#B$y2#B$o1#B$c1#B$W1#B$Z1#B$O#B#A(2(2(2(2(2\
(2(2$y3$0#B$o1#B$c1#B$W1#B$Z1#B$O#B#A(2(2(2(2(2$x3$0#B$d7$c1#B$W1#B$Z1#B$O#B#A(2(2(2(2$w3$0#B$g1$\
s1#B$O#B#A(2(2$v3$0#B$z6$p1#B#A(2#9(5(5(5(4(4(3,k7S$d3#B#B#B$h3#B$g6#B$h6#B$e6#B$s1#B$O#B#A(2(2(2\
(2(2(2#6#5(6(6#7(6$m3$0#B#B$t3$0#B$z3$0#B$o3#B$y2#B$o1#B$c1#B$W1#B$Z1#B$O#B#A(2(2(2(2(2(2(2$y3$0#\
B$o1#B$c1#B$W1#B$Z1#B$O#B#A(2(2(2(2(2$x3$0#B$d7$c1#B$W1#B$Z1#B$O#B#A(2(2(2(2$w3$0#B$g1$s1#B$O#B#A\
(2(2$v3$0#B$z6$p1#B#A(2#9(5(5(5(4(4(3,k7S$y4#B#B#B$Z5#B$i6#B$W1#B$Z1#B$O#B#A(2(2(2(2(2#6#5(6(6(6(\
3,r2S(6(6$E$0$0$0,t3S,k4S$M$0$0$0,QS$a1$0$1$0,h1S$W9#B$cC#B#A(2$d3#B#B#B$h3#B$g6#B$h6#B$e6#B$s1#B\
$O#B#A(2(2(2(2(2(2$m3$0#B#B$t3$0#B$z3$0#B$o3#B$y2#B$o1#B$c1#B$W1#B$Z1#B$O#B#A(2(2(2(2(2(2(2$y3$0#\
B$o1#B$c1#B$W1#B$Z1#B$O#B#A(2(2(2(2(2$x3$0#B$d7$c1#B$W1#B$Z1#B$O#B#A(2(2(2(2$w3$0#B$g1$s1#B$O#B#A\
(2(2$v3$0#B$z6$p1#B#A(2#9(5(5(5(4(4(3,k7S$d3#B#B#B$h3#B$g6#B$h6#B$e6#B$s1#B$O#B#A(2(2(2(2(2(2#6#5\
(6(6#7(6(3,r2S(6$a1$0$1$0,h1S$W9#B$cC#B#A(2$m3$0#B#B$t3$0#B$z3$0#B$o3#B$y2#B$o1#B$c1#B$W1#B$Z1#B$\
O#B#A(2(2(2(2(2(2(2$y3$0#B$o1#B$c1#B$W1#B$Z1#B$O#B#A(2(2(2(2(2$x3$0#B$d7$c1#B$W1#B$Z1#B$O#B#A(2(2\
(2(2$w3$0#B$g1$s1#B$O#B#A(2(2$v3$0#B$z6$p1#B#A(2#9(5(5(5(4(4(3,k7S$y4#B#B#B$Z5#B$i6#B$W1#B$Z1#B$O\
#B#A(2(2(2(2(2#6#5(6(6(3,r2S(6(6(6(3^$zrB#A$e6#A$s1#A$O#A#9(2(2(2$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#\
A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1\
#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$d3#A#A#A\
$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2#5#4(6(6#6$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$\
W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A\
$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$y4#A#A#A$Z5#A$i6#A$W\
1#A$Z1#A$O#A#9(2(2(2(2(2#5#4(6(6(5(6#3(4(4(4(4$W9#A$cC#A#9(2$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2\
(2(2(2(2#5#6(6(3$W9#A$cC#A#9(2$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2#4#6(6(3$W9#A$cC#A#9(2\
$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#\
A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2\
(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$d3#A#A#A$h3#A$g6#A$h6#A$e6#A\
$s1#A$O#A#9(2(2(2(2(2(2#5#4(6(6#6(6(3$c6$F$0$M$0$0$0,QR$a1$0$1$0,h1R$W9#A$cC#A#9(2$y4#A#A#A$Z5#A$\
i6#A$xH#A$_F#A$tE#A$O#A#9(2(2(2(2(2(2#5#6(6(3,r2R(6$a1$0$1$0,h1R$W9#A$cC#A#9(2$y4#A#A#A$Z5#A$i6#A\
$xH#A$_F#A$tE#A$O#A#9(2(2(2(2(2(2$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$m3$0#A#A$t3$0#A$z3\
$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2\
$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3\
,k7R$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2#5#4(6(6$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A\
$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#\
A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$y4#A#A#A$\
Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2#5#4(6(6(6#6(6(3,r2R(6(6$E$0$0$0,t3R,k4R$M$0$0$0,QR$a1$0$1$0,h\
1R$W9#A$cC#A#9(2$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1\
#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W\
1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$d3#A#A#A$h3#\
A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2#5#4(6(6#6(6(3,r2R(6$a1$0$1$0,h1R$W9#A$cC#A#9(2$m3$0#A#A$t\
3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2\
(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5\
(5(4(4(3,k7R$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2#5#4(6(6(3,r2R(6(6(6(3$F$0$M$0$0$0,QR$a1\
$0$1$0,h1R$W9#A$cC#A#9(2$y4#A#A#A$Z5#A$i6#A$xH#A$_F#A$tE#A$O#A#9(2(2(2(2(2(2#5#6(6(3,r2R(6$a1$0$1\
$0,h1R$W9#A$cC#A#9(2$y4#A#A#A$Z5#A$i6#A$xH#A$_F#A$tE#A$O#A#9(2(2(2(2(2(2#4#6(6(3,r2R(6(6$E$0$0$0,\
t3R,k4R$M$0$0$0,QR$a1$0$1$0,h1R$W9#A$cC#A#9(2$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$m3$0#A\
#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A\
#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8\
(5(5(5(4(4(3,k7R$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2#5#4(6(6#6(6(3,r2R(6$a1$0$1$0\
,h1R$W9#A$cC#A#9(2$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#\
A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9\
(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2#5#4(6(6(3,\
r2R(6(6(6(3$sE#A$S$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$\
o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A\
$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$d3#A#A#A$h\
3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2#5#4(6(6$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A\
$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A\
#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$y4#A#A#A$Z5#A$i6#A$W1#A$\
Z1#A$O#A#9(2(2(2(2(2#5#4(6(6(6#4#A$F$0$M$0$0$0,QS$a1$0$1$0,h1S$W9#B$cC#B#A(2$y4#B#B#B$Z5#B$i6#B$x\
H#B$_F#B$tE#B$O#B#A(2(2(2(2(2(2#6#7(6(3,r2S(6$a1$0$1$0,h1S$W9#B$cC#B#A(2$y4#B#B#B$Z5#B$i6#B$xH#B$\
_F#B$tE#B$O#B#A(2(2(2(2(2(2#0#7(6(3,r2S(6(6$E$0$0$0,t3S,k4S$M$0$0$0,QS$a1$0$1$0,h1S$W9#B$cC#B#A(2\
$y4#B#B#B$Z5#B$i6#B$W1#B$Z1#B$O#B#A(2(2(2(2(2$m3$0#B#B$t3$0#B$z3$0#B$o3#B$y2#B$o1#B$c1#B$W1#B$Z1#\
B$O#B#A(2(2(2(2(2(2(2$y3$0#B$o1#B$c1#B$W1#B$Z1#B$O#B#A(2(2(2(2(2$x3$0#B$d7$c1#B$W1#B$Z1#B$O#B#A(2\
(2(2(2$w3$0#B$g1$s1#B$O#B#A(2(2$v3$0#B$z6$p1#B#A(2#9(5(5(5(4(4(3,k7S$d3#B#B#B$h3#B$g6#B$h6#B$e6#B\
$s1#B$O#B#A(2(2(2(2(2(2#6#5(6(6#7(6(3,r2S(6$a1$0$1$0,h1S$W9#B$cC#B#A(2$m3$0#B#B$t3$0#B$z3$0#B$o3#\
B$y2#B$o1#B$c1#B$W1#B$Z1#B$O#B#A(2(2(2(2(2(2(2$y3$0#B$o1#B$c1#B$W1#B$Z1#B$O#B#A(2(2(2(2(2$x3$0#B$\
d7$c1#B$W1#B$Z1#B$O#B#A(2(2(2(2$w3$0#B$g1$s1#B$O#B#A(2(2$v3$0#B$z6$p1#B#A(2#9(5(5(5(4(4(3,k7S$y4#\
B#B#B$Z5#B$i6#B$W1#B$Z1#B$O#B#A(2(2(2(2(2#6#5(6(6(3,r2S(6(6(6(3^#0(6$c6$F$0$M$0$0$0,QR$a1$0$1$0,h\
1R$W9#A$cC#A#9(2$y4#A#A#A$Z5#A$i6#A$xH#A$_F#A$tE#A$O#A#9(2(2(2(2(2(2#5#6(6(3,r2R(6$a1$0$1$0,h1R$W\
9#A$cC#A#9(2$y4#A#A#A$Z5#A$i6#A$xH#A$_F#A$tE#A$O#A#9(2(2(2(2(2(2$y4#A#A#A$Z5#A$i6#A$xH#A$_F#A$tE#\
A$O#A#9(2(2(2(2(2(2$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0\
#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#\
9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2#5#\
4(6(6#6(6$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1\
#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0\
#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2#5#4(6(6(6(3,r2R(6(6\
$E$0$0$0,t3R,k4R$M$0$0$0,QR$a1$0$1$0,h1R$W9#A$cC#A#9(2$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2\
(2$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A\
$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p\
1#A#9(2#8(5(5(5(4(4(3,k7R$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2#5#4(6(6#6(6(3,r2R(6\
$a1$0$1$0,h1R$W9#A$cC#A#9(2$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(\
2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s\
1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2#5\
#4(6(6(3,r2R(6(6(6(3$F$0$M$0$0$0,QR$a1$0$1$0,h1R$W9#A$cC#A#9(2$y4#A#A#A$Z5#A$i6#A$xH#A$_F#A$tE#A$\
O#A#9(2(2(2(2(2(2#5#6(6(3,r2R(6$a1$0$1$0,h1R$W9#A$cC#A#9(2$y4#A#A#A$Z5#A$i6#A$xH#A$_F#A$tE#A$O#A#\
9(2(2(2(2(2(2$y4#A#A#A$Z5#A$i6#A$xH#A$_F#A$tE#A$O#A#9(2(2(2(2(2(2$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#\
A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1\
#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$d3#A#A#A\
$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2#5#4(6(6$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1\
#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O\
#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$y4#A#A#A$Z5#A$i6#A$W1#\
A$Z1#A$O#A#9(2(2(2(2(2#5#4(6(6(6#6(6(3,r2R(6(6$E$0$0$0,t3R,k4R$M$0$0$0,QR$a1$0$1$0,h1R$W9#A$cC#A#\
9(2$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$\
Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#\
9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$d3#A#A#A$h3#A$g6#A$h6#A$e\
6#A$s1#A$O#A#9(2(2(2(2(2(2#5#4(6(6#6(6(3,r2R(6$a1$0$1$0,h1R$W9#A$cC#A#9(2$m3$0#A#A$t3$0#A$z3$0#A$\
o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0\
#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$\
y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2#5#4(6(6(3,r2R(6(6(6(3$sE#A$S$y4#A#A#A$Z5#A$i6#A$xH#A\
$_F#A$tE#A$O#A#9(2(2(2(2(2(2$y4#A#A#A$Z5#A$i6#A$xH#A$_F#A$tE#A$O#A#9(2(2(2(2(2(2$m3$0#A#A$t3$0#A$\
z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2\
(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4\
(3,k7R$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2#5#4(6(6#6(6$m3$0#A#A$t3$0#A$z3$0#A$o3#\
A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$\
d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$y4#\
A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2#5#4(6(6(6$y4#A#A#A$Z5#A$i6#A$xH#A$_F#A$tE#A$O#A#9(2(2(2\
(2(2(2$y4#A#A#A$Z5#A$i6#A$xH#A$_F#A$tE#A$O#A#9(2(2(2(2(2(2$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$\
c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A\
$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$d3#A#A#A$h3#A$g\
6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2#5#4(6(6$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A\
$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(\
2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$\
O#A#9(2(2(2(2(2#5#4(6(6(6#6(6#A$F$0$M$0$0$0,QS$a1$0$1$0,h1S$W9#B$cC#B#A(2$y4#B#B#B$Z5#B$i6#B$xH#B\
$_F#B$tE#B$O#B#A(2(2(2(2(2(2#6#7(6(3,r2S(6$a1$0$1$0,h1S$W9#B$cC#B#A(2#0(3,r2S(6(6$E$0$0$0,t3S,k4S\
$M$0$0$0,QS$a1$0$1$0,h1S$W9#B$cC#B#A(2$y4#B#B#B$Z5#B$i6#B$W1#B$Z1#B$O#B#A(2(2(2(2(2$m3$0#B#B$t3$0\
#B$z3$0#B$o3#B$y2#B$o1#B$c1#B$W1#B$Z1#B$O#B#A(2(2(2(2(2(2(2$y3$0#B$o1#B$c1#B$W1#B$Z1#B$O#B#A(2(2(\
2(2(2$x3$0#B$d7$c1#B$W1#B$Z1#B$O#B#A(2(2(2(2$w3$0#B$g1$s1#B$O#B#A(2(2$v3$0#B$z6$p1#B#A(2#9(5(5(5(\
4(4(3,k7S$d3#B#B#B$h3#B$g6#B$h6#B$e6#B$s1#B$O#B#A(2(2(2(2(2(2#6#5(6(6#7(6(3,r2S(6$a1$0$1$0,h1S$W9\
#B$cC#B#A(2$m3$0#B#B$t3$0#B$z3$0#B$o3#B$y2#B$o1#B$c1#B$W1#B$Z1#B$O#B#A(2(2(2(2(2(2(2$y3$0#B$o1#B$\
c1#B$W1#B$Z1#B$O#B#A(2(2(2(2(2$x3$0#B$d7$c1#B$W1#B$Z1#B$O#B#A(2(2(2(2$w3$0#B$g1$s1#B$O#B#A(2(2$v3\
$0#B$z6$p1#B#A(2#9(5(5(5(4(4(3,k7S$y4#B#B#B$Z5#B$i6#B$W1#B$Z1#B$O#B#A(2(2(2(2(2#6#5(6(6(3,r2S(6(6\
(6(3^$dh6#A$tE#A$O#A#9(2(2$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2\
(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1\
#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2\
(2(2#5#4(6(6#6$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1\
#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2\
$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2#5#4(6(6(5(6$c6\
$F$0$M$0$0$0,QR$a1$0$1$0,h1R$W9#A$cC#A#9(2$y4#A#A#A$Z5#A$i6#A$xH#A$_F#A$tE#A$O#A#9(2(2(2(2(2(2$d3\
#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A\
$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A\
#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$d3#A#A#A$h3#A$g6#A$h6#A$\
e6#A$s1#A$O#A#9(2(2(2(2(2(2#5#4(6(6$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(\
2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$\
0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2\
(2(2(2#5#4(6(6(6#6(6(3,r2R(6$a1$0$1$0,h1R$W9#A$cC#A#9(2$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(\
2(2$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$\
Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#\
9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$d3#A#A#A$h3#A$g6#A$h6#A$e\
6#A$s1#A$O#A#9(2(2(2(2(2(2#5#4(6(6#6(6$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9\
(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$\
w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(\
2(2(2(2(2#5#4(6(6(6(3,r2R(6(6$E$0$0$0,t3R,k4R$M$0$0$0,QR$a1$0$1$0,h1R$W9#A$cC#A#9(2$y4#A#A#A$Z5#A\
$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(\
2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$\
g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(\
2(2(2(2(2#5#4(6(6#6(6(3,r2R(6$a1$0$1$0,h1R$W9#A$cC#A#9(2$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1\
#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z\
1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$y4#A#A#A$Z5#A$i6#\
A$W1#A$Z1#A$O#A#9(2(2(2(2(2#5#4(6(6(3,r2R(6(6(6(3$F$0$M$0$0$0,QR$a1$0$1$0,h1R$W9#A$cC#A#9(2$y4#A#\
A#A$Z5#A$i6#A$xH#A$_F#A$tE#A$O#A#9(2(2(2(2(2(2#5#6(6(3,r2R(6$a1$0$1$0,h1R$W9#A$cC#A#9(2$y4#A#A#A$\
Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$m3$0#A#A$t3$0#A$\
z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2\
(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4\
(3,k7R$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2#5#4(6(6#6(6$m3$0#A#A$t3$0#A$z3$0#A$o3#\
A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$\
d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$y4#\
A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2#5#4(6(6(6(3,r2R(6(6$E$0$0$0,t3R,k4R$M$0$0$0,QR$a1$0$1$0\
,h1R$W9#A$cC#A#9(2$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$\
o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A\
$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$d3#A#A#A$h\
3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2#5#4(6(6#6(6(3,r2R(6$a1$0$1$0,h1R$W9#A$cC#A#9(2$m3$0#A#A\
$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9\
(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5\
(5(5(4(4(3,k7R$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2#5#4(6(6(3,r2R(6(6(6(3$sE#A$S$d3#A#A#A\
$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$\
O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2\
(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s\
1#A$O#A#9(2(2(2(2(2(2#5#4(6(6$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(\
2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1\
$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2\
#5#4(6(6(6#5#A$F$0$M$0$0$0,QS$a1$0$1$0,h1S$W9#B$cC#B#A(2$y4#B#B#B$Z5#B$i6#B$xH#B$_F#B$tE#B$O#B#A(\
2(2(2(2(2(2#0#7(6(3,r2S(6$a1$0$1$0,h1S$W9#B$cC#B#A(2$y4#B#B#B$Z5#B$i6#B$W1#B$Z1#B$O#B#A(2(2(2(2(2\
$y4#B#B#B$Z5#B$i6#B$W1#B$Z1#B$O#B#A(2(2(2(2(2$m3$0#B#B$t3$0#B$z3$0#B$o3#B$y2#B$o1#B$c1#B$W1#B$Z1#\
B$O#B#A(2(2(2(2(2(2(2$y3$0#B$o1#B$c1#B$W1#B$Z1#B$O#B#A(2(2(2(2(2$x3$0#B$d7$c1#B$W1#B$Z1#B$O#B#A(2\
(2(2(2$w3$0#B$g1$s1#B$O#B#A(2(2$v3$0#B$z6$p1#B#A(2#9(5(5(5(4(4(3,k7S$d3#B#B#B$h3#B$g6#B$h6#B$e6#B\
$s1#B$O#B#A(2(2(2(2(2(2#6#5(6(6#7(6$m3$0#B#B$t3$0#B$z3$0#B$o3#B$y2#B$o1#B$c1#B$W1#B$Z1#B$O#B#A(2(\
2(2(2(2(2(2$y3$0#B$o1#B$c1#B$W1#B$Z1#B$O#B#A(2(2(2(2(2$x3$0#B$d7$c1#B$W1#B$Z1#B$O#B#A(2(2(2(2$w3$\
0#B$g1$s1#B$O#B#A(2(2$v3$0#B$z6$p1#B#A(2#9(5(5(5(4(4(3,k7S$y4#B#B#B$Z5#B$i6#B$W1#B$Z1#B$O#B#A(2(2\
(2(2(2#6#5(6(6(6(3,r2S(6(6$E$0$0$0,t3S,k4S$M$0$0$0,QS$a1$0$1$0,h1S$W9#B$cC#B#A(2$y4#B#B#B$Z5#B$i6\
#B$W1#B$Z1#B$O#B#A(2(2(2(2(2$m3$0#B#B$t3$0#B$z3$0#B$o3#B$y2#B$o1#B$c1#B$W1#B$Z1#B$O#B#A(2(2(2(2(2\
(2(2$y3$0#B$o1#B$c1#B$W1#B$Z1#B$O#B#A(2(2(2(2(2$x3$0#B$d7$c1#B$W1#B$Z1#B$O#B#A(2(2(2(2$w3$0#B$g1$\
s1#B$O#B#A(2(2$v3$0#B$z6$p1#B#A(2#9(5(5(5(4(4(3,k7S$d3#B#B#B$h3#B$g6#B$h6#B$e6#B$s1#B$O#B#A(2(2(2\
(2(2(2#6#5(6(6#7(6(3,r2S(6$a1$0$1$0,h1S$W9#B$cC#B#A(2$m3$0#B#B$t3$0#B$z3$0#B$o3#B$y2#B$o1#B$c1#B$\
W1#B$Z1#B$O#B#A(2(2(2(2(2(2(2$y3$0#B$o1#B$c1#B$W1#B$Z1#B$O#B#A(2(2(2(2(2$x3$0#B$d7$c1#B$W1#B$Z1#B\
$O#B#A(2(2(2(2$w3$0#B$g1$s1#B$O#B#A(2(2$v3$0#B$z6$p1#B#A(2#9(5(5(5(4(4(3,k7S$y4#B#B#B$Z5#B$i6#B$W\
1#B$Z1#B$O#B#A(2(2(2(2(2#6#5(6(6(3,r2S(6(6(6(3^#1(6$c6$F$0$M$0$0$0,QR$a1$0$1$0,h1R$W9#A$cC#A#9(2$\
d3#A#A#A$h3#A$XF#A$y2#A$o1#A$c1#A$xH#A$_F#A$tE#A$O#A#9(2(2(2(2(2(2(2(2(2$y4#A#A#A$Z5#A$i6#A$xH#A$\
_F#A$tE#A$O#A#9(2(2(2(2(2(2$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(\
2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s\
1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(\
2(2(2#5#4(6(6#6(6$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A\
$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(\
2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2#5#4(6(6(6(3\
,r2R(6$a1$0$1$0,h1R$W9#A$cC#A#9(2$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$y4#A#A#A$Z5#A$i6#A\
$W1#A$Z1#A$O#A#9(2(2(2(2(2$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2\
(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1\
#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2\
(2(2#5#4(6(6#6(6$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$\
o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2\
(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2#5#4(6(6(6(3,\
r2R(6(6$E$0$0$0,t3R,k4R$M$0$0$0,QR$a1$0$1$0,h1R$W9#A$cC#A#9(2$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(\
2(2(2(2(2$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1\
#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0\
#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2#5#4(6(6#6(6(\
3,r2R(6$a1$0$1$0,h1R$W9#A$cC#A#9(2$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2\
(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0\
#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(\
2(2(2#5#4(6(6(3,r2R(6(6(6(3$F$0$M$0$0$0,QR$a1$0$1$0,h1R$W9#A$cC#A#9(2$y4#A#A#A$Z5#A$i6#A$xH#A$_F#\
A$tE#A$O#A#9(2(2(2(2(2(2$d3#A#A#A$h3#A$XF#A$y2#A$o1#A$c1#A$xH#A$_F#A$tE#A$O#A#9(2(2(2(2(2(2(2(2(2\
$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z\
1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#\
A#9(2#8(5(5(5(4(4(3,k7R$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2#5#4(6(6$m3$0#A#A$t3$0\
#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(\
2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(\
4(4(3,k7R$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2#5#4(6(6(6#6(6(3,r2R(6$a1$0$1$0,h1R$W9#A$cC\
#A#9(2$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$\
m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1\
#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A\
#9(2#8(5(5(5(4(4(3,k7R$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2#5#4(6(6#6(6$m3$0#A#A$t\
3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2\
(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5\
(5(4(4(3,k7R$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2#5#4(6(6(6(3,r2R(6(6$E$0$0$0,t3R,k4R$M$0\
$0$0,QR$a1$0$1$0,h1R$W9#A$cC#A#9(2$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$m3$0#A#A$t3$0#A$z\
3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(\
2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(\
3,k7R$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2#5#4(6(6#6(6(3,r2R(6$a1$0$1$0,h1R$W9#A$c\
C#A#9(2$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A\
$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A\
$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2#5#4(6(6(3,r2R(6(6(6(3\
$sE#A$S$d3#A#A#A$h3#A$XF#A$y2#A$o1#A$c1#A$xH#A$_F#A$tE#A$O#A#9(2(2(2(2(2(2(2(2(2$y4#A#A#A$Z5#A$i6\
#A$xH#A$_F#A$tE#A$O#A#9(2(2(2(2(2(2$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(\
2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$\
0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#\
9(2(2(2(2(2(2#5#4(6(6#6(6$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(\
2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#\
A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2#5#4\
(6(6(6$y4#A#A#A$Z5#A$i6#A$xH#A$_F#A$tE#A$O#A#9(2(2(2(2(2(2$d3#A#A#A$h3#A$XF#A$y2#A$o1#A$c1#A$xH#A\
$_F#A$tE#A$O#A#9(2(2(2(2(2(2(2(2(2$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2\
(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0\
#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9\
(2(2(2(2(2(2#5#4(6(6$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$\
0#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A\
#9(2(2$v3$0#A$z6$p1#A#9(2#8(5(5(5(4(4(3,k7R$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2#5#4(6(6(\
6#6(6#A$F$0$M$0$0$0,QS$a1$0$1$0,h1S$W9#B$cC#B#A(2#0(3,r2S(6$a1$0$1$0,h1S$W9#B$cC#B#A(2$y4#B#B#B$Z\
5#B$i6#B$W1#B$Z1#B$O#B#A(2(2(2(2(2$y4#B#B#B$Z5#B$i6#B$W1#B$Z1#B$O#B#A(2(2(2(2(2$m3$0#B#B$t3$0#B$z\
3$0#B$o3#B$y2#B$o1#B$c1#B$W1#B$Z1#B$O#B#A(2(2(2(2(2(2(2$y3$0#B$o1#B$c1#B$W1#B$Z1#B$O#B#A(2(2(2(2(\
2$x3$0#B$d7$c1#B$W1#B$Z1#B$O#B#A(2(2(2(2$w3$0#B$g1$s1#B$O#B#A(2(2$v3$0#B$z6$p1#B#A(2#9(5(5(5(4(4(\
3,k7S$d3#B#B#B$h3#B$g6#B$h6#B$e6#B$s1#B$O#B#A(2(2(2(2(2(2#6#5(6(6#7(6$m3$0#B#B$t3$0#B$z3$0#B$o3#B\
$y2#B$o1#B$c1#B$W1#B$Z1#B$O#B#A(2(2(2(2(2(2(2$y3$0#B$o1#B$c1#B$W1#B$Z1#B$O#B#A(2(2(2(2(2$x3$0#B$d\
7$c1#B$W1#B$Z1#B$O#B#A(2(2(2(2$w3$0#B$g1$s1#B$O#B#A(2(2$v3$0#B$z6$p1#B#A(2#9(5(5(5(4(4(3,k7S$y4#B\
#B#B$Z5#B$i6#B$W1#B$Z1#B$O#B#A(2(2(2(2(2#6#5(6(6(6(3,r2S(6(6$E$0$0$0,t3S,k4S$M$0$0$0,QS$a1$0$1$0,\
h1S$W9#B$cC#B#A(2$y4#B#B#B$Z5#B$i6#B$W1#B$Z1#B$O#B#A(2(2(2(2(2$m3$0#B#B$t3$0#B$z3$0#B$o3#B$y2#B$o\
1#B$c1#B$W1#B$Z1#B$O#B#A(2(2(2(2(2(2(2$y3$0#B$o1#B$c1#B$W1#B$Z1#B$O#B#A(2(2(2(2(2$x3$0#B$d7$c1#B$\
W1#B$Z1#B$O#B#A(2(2(2(2$w3$0#B$g1$s1#B$O#B#A(2(2$v3$0#B$z6$p1#B#A(2#9(5(5(5(4(4(3,k7S$d3#B#B#B$h3\
#B$g6#B$h6#B$e6#B$s1#B$O#B#A(2(2(2(2(2(2#6#5(6(6#7(6(3,r2S(6$a1$0$1$0,h1S$W9#B$cC#B#A(2$m3$0#B#B$\
t3$0#B$z3$0#B$o3#B$y2#B$o1#B$c1#B$W1#B$Z1#B$O#B#A(2(2(2(2(2(2(2$y3$0#B$o1#B$c1#B$W1#B$Z1#B$O#B#A(\
2(2(2(2(2$x3$0#B$d7$c1#B$W1#B$Z1#B$O#B#A(2(2(2(2$w3$0#B$g1$s1#B$O#B#A(2(2$v3$0#B$z6$p1#B#A(2#9(5(\
5(5(4(4(3,k7S$y4#B#B#B$Z5#B$i6#B$W1#B$Z1#B$O#B#A(2(2(2(2(2#6#5(6(6(3,r2S(6(6(6(3^$jg4#A$tE#A$O#A#\
9(2(2$m3$0#A#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W\
1#A$Z1#A$O#A#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z\
6$p1#A#9(2#8(5(5(5(4(4(3,k7R$d3#A#A#A$h3#A$g6#A$h6#A$e6#A$s1#A$O#A#9(2(2(2(2(2(2#5#4(6(6#6$m3$0#A\
#A$t3$0#A$z3$0#A$o3#A$y2#A$o1#A$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2(2(2(2$y3$0#A$o1#A$c1#A$W1#A$Z1#A$O#A\
#9(2(2(2(2(2$x3$0#A$d7$c1#A$W1#A$Z1#A$O#A#9(2(2(2(2$w3$0#A$g1$s1#A$O#A#9(2(2$v3$0#A$z6$p1#A#9(2#8\
(5(5(5(4(4(3,k7R$y4#A#A#A$Z5#A$i6#A$W1#A$Z1#A$O#A#9(2(2(2(2(2#5#4(6(6(5(6#2(4(4(4(4(9====^^^^^^^/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.polar._proof_2 2 sa1&Yo8.pG.bH.bX1.dT.jT!qa1(\
6/Xu2&Xo8.ZK.fK.mK.sK.lI.rI#1.qJ.wJ!ta1(A/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.sectorDomain_Icc_interior_nonempty 3 nC$Y7.k9\
.n9&yWA.b8#3.f8#1(4&zWA.f8#B#0.b8#2(5(4/m3$vF/C&W8#4#3(2/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.sectorMap_affine 12 uF&dX2.X9#6.e9.s8#0.~8.c9\
.j9#1(9/v1&gh1#7!nH(2/ZL.id1/a1$wm1$0$t_1(2/l5&hX2.mR#H.ae1.fe1#B#P(6/o3&gX2.wk1#P.ae1!tl1.fa1#H.\
wj1!ym1.fe1!nk1(A/0&fX2.fa1#H#P.ae1.fe1!_m1.mR!hj1(8/X4&hX2.kR#H.qk1.lj1#C#P(6/z1&gX2.ol1#P.qk1!c\
s1.na1#H.ik1!zs1.lj1!or1(A/0&fX2.na1#H#P.qk1.lj1!~s1.kR!Xr1(8/I&iX2.na1#H#P.qk1.lj1!~s1.fa1.ae1.f\
e1!_m1.mR!hj1.kR!Xr1(E/Y2&jX2.Xv1.fa1.na1#2#P.kR.mR!nv1(8/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.sectorMap_axes 1 aF$p4.W9!_E(2/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.sectorMap_boundary_dist 9 dO&ey2.fK#0.dK#1(4/\
K&v8#E.fK!sO(3/g1&v8#E.dK!bQ(3/c3&gy2.fK#0$G$0$P.gK(3#E.dK(5/2&fy2.fK$G$0$P.gK(3#E.dK!kT(5/n1&hy2\
.fK#0.dK#1$G$0$P.gK(3#E(6/q5&jy2.kG.aG$G$0$P.bG(3.Xa1#2.YG$_5$0.yR.bG$mA$0$v4.bG.o2&iy2.YG.aG#0(3\
(5(4#C!pa1(9/q6&ly2.sG.aG$G$0$P.bG(3#C.YG!gh1(6/2&ky2.sG#C.YG.aG!kh1(5/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.sectorMap_triangle_seminorm 1 gJ&Zf3#1.lG!XI.\
bG.rG!fJ(6/
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.sectorSegment_fraction 3 aF&uc4#2!ZF(2/A&tc4.\
_B#2!bF.d3(4/8&sc4.~A.bD.d3!sF.i3!vB#2!lF(8/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Bal.count_eq 1 p8&qy4.q3.l2!_4.b5.o2!m6!n8(7/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Bit.const 1 x2$mM.x1.b2$_w2.G$y1.Y2#0(4(3/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Bit.eq 1 q4$r3.b3$vW6$y1.w1$de4.y1._1(5(2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Bit.ite 1 f6$r3.d4!X6(2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Bit.map 2 W3&nn1.x1.~2(2/e2$Y1.u3.k4$hs4.Z3,k4H^(1\
$okA.Q#2(2(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Bit.map₂ 1 d4&kX2.Y3.c4(2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Bit.map₃ 2 z4&al2.u3.y4(2/wF$r3.bF!nK(2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Bit.sumElim 2 hA&fl2.f6#A(2/jF&rW5#A#9(2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Bit.test 1 b2$x6$y1$lG$F$y1.g1$f7(3.b1(2.g1!_1(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.BoundCore.L_T 1 _2&ko2.9.v2!y2.p1!i2(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.BoundCore.L_pow 1 e5$Yd3.c2(1/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.BoundCore.L_two 1 g3&bl2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.BoundCore.R_two 1 Z3&zE/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.BoundCore.le_of_zeros 1 s2&jY1.M!w1.R(3/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.BoundCore.lt_of_dom 1 hG&vu5.iD#1.oD.tD.zD(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.BoundCore.two_lt 1 j1&eG/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.BoundCore.v_B 2 c5&ao8.n2!~4(2/N&Zo8.T.w1.n2.9._2!\
a3!p5(7/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.BoundCore.v_N 3 X5&ao8.l2!w4(2/6!c5/K&~z8.R.u1.l2$\
le1#0.N(2.y2!Y3.7!l5(8/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.BoundCore.v_T 1 _5&eg9.R.u1.j2$le1#0.I(2.y2!Y3.7!q\
5(8/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.BoundCore.v_add 2 y5&tq9.y3.~3.Z4#1#0!q5.s2(7/5&sq\
9.v3.y3.d2.k2.s2!j4#1#0!y5(9/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.BoundCore.v_lit 1 s5&on1.M#0.g2$le1#1.H(2.v2!~2!i5\
(7/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.BoundCore.v_pow 1 m8&cl2.q6.v7.a3$Xc2$1$vY2.m6.h2#\
0(5.x2.W3$Xc2$1$vY2.p1._2#0(5.g3(8/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.BoundCore.v_zero 2 w4&ny2.c2.y2.Y3!q4.n3(5/3&my2.w\
1.c2.y2.Y3.f3!l3!w4(7/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Bus.Run.neat 1 bc1$~n1#7(1/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Bus.Snapshot.deal_records 2 g4$~n1#4(1/c7$~n1#4(1/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Bus.Snapshot.pair 1 yi1$Yp9#I#H#G#F#E#B(6/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Bus.Snapshot.rooted 2 wC!vC/m6.Y9/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Bus.accepted_iff 1 kB$yl3$2$qA.f2.X2(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Bus.correct 2 pD$~n1#D(1/o7$~n1#D(1/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Bus.loom._proof_1 1 q1$~n1#1(1/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Bus.loom_val 5 Zb1$r3.uY1$ix2.p6.s6.mU._V#0(5(2/bJ\
!eu1/e2!fu1/wA$yu4.kK.XV$0.oM.yV$x2.Ya2(7/lA$es3.fc2.rc2.of2$dZ3.fc2.nf2.rc2(3$dZ3.Wf2.qc2.of2(3(\
5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Bus.marks 2 g3$~n1#5(1/w8$~n1#5(1/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Bus.records_inj 3 cO$k2$F.gD.mJ.ZL(3$F.pL.lJ.yL(3$\
~_8.tE.fD.lJ.uF(4!yN(4/k5!jT/tB$_k2.gb1.Yc1(2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Bus.sum_bonus 5 dA$rB#4.d4.d4.g4.g4.l4.z4!W8(8/i6$\
~n1#8(1/Z2$~n1#8(1/o5$_b1.s5#4.fM(3/V!aP/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Bus.sum_exp 2 lH&X_8.nE.rF!dG.x9.x7!kH(6/5&W_8.k1.\
uB!eD.hA.x9!cB.mD!_D.e1.x7!w8!mH(C/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Clip.high_bound 12 a6&_WA.q2$YI.f2#A#2(3.t2$YI.f2#\
9#1(3(4/x8&~WA.b9.d9.x8!zE.Y9!mA(6/c3&WXA.h7.k7#1.nG.q2$_K.mG#A#5(3(6/qG&ZXA.eR$aJ#G(1.ZP$YI.f2#F\
#7(3(4/B&YXA.eR.ZP!yY1.b9$YI.f2#E#6(3(5/0&XXA.eR.ZP.b9!eZ1.iW1$aJ.~V(1(6/kB&aXA.eR.ZP.b9#D#2.fk1#\
6#0.xZ1#1(A/w7&bXA.aW1#5.YO.ZP.b9.d9#0#C#1!gs1(A/qO&eXA.eR.ZP.mV.Yu1(4/g3&fXA.eR.ZP.b9(3/S&dXA.eR\
$YI.f2#G#8(3.ZP$YI.f2#F#7(3(4/3$enA.bt1#E&cXA.mV.Yu1.b9!op2(4(3/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Codec.Easy.eq 1 o7$r3.i5!g7(2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Codec.Easy.get 1 m3$r3.i2$x6.f2.b2.n1!g3(4(2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Codec.Easy.optionMap 2 t8&fl2.w4#6(2/XA&gl2#6(1/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Codec.Emissions.apply 1 Y8&WE.Z1.n3!n5._2!X8(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Codec.Emissions.mono._proof_1 1 d1&zE/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Codec.Emits.add 1 ~8&bo8.p7#D#5.s7#9#1.k7!o8(8/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Codec.Emits.bound 4 nF$ap9#F#G#E#C#D#B#A#6#5#3#2#8\
(C/_5$Yd3#8(1/F&w3.zF#8#1(3/3&Y_8.g5.Y8!e8.g3!k7.j8#8.j3!XM!tF(A/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Codec.Emits.bound_two 1 h5&fg9.c2.a5!t3.X1#5!p4!f5\
(7/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Codec.Emits.by_cases 4 _E&uq9.tD#C#B!wE#D(5/zE&fH.\
pS.XT!sT(3/f2&fH.XV.kV!XW1(3/l5$ef2#E.iZ1$Zu2#E.hX1(2(3/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Codec.Emits.congr 1 k2$iZ6#9#9#9^#9.b2^#3#1#0(6/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Codec.Emits.dense 1 fB&fH.e7.i6!YB(3/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Codec.Emits.embed 3 fN$xX2#R#L.mM;YNE#1#0(6/P$rB$2\
._L.YM.gM.iM.bM.d3!kN(8/p4&be2.YP!yQ.hQ!rS(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Codec.Emits.eval 1 Z8.qE/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Codec.Emits.finset_sum 2 vC$oy1#C#2#6#7#1#0,nCD#5(\
8/g1$oy1#A.y8#4#5.Y9.q9.j9#3(8/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Codec.Emits.inl 1 dE$r3.b7$qZ4#B#0#5#1(4(2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Codec.Emits.optionElim 2 y8&fl2.m5#5(2/oB&gl2#5(1/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Codec.Emits.padLE 1 u6&zk7.v3#6!t4.k5.n3!W6.m3!l6.\
y3!s5(A/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Codec.Emits.support_bound 1 YA&od8.d9#9#3.Z4!x9.X4\
!z8(7/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Codec.Emits.tag 1 h7$r3.p5!a7(2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Codec.Emits.test_zero 2 s3#4/~7&~E.uA#8#2.n6!mB(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Codec.Fast.digits_extend 3 gD$xX2#M#L#G;ZDE#1#0(6/\
y1$av4#J#I$2#D;ZDB#7.cA#1(8/t4$bi1.d7$x1,nJF,qJF,uJF#1#0(5(2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Codec.Fast.env 1 x6&el2.e1!g6#1(3/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Codec.Fast.option 2 i5&vc4.W2.c2!W3#2!b4(5/if1&wc4\
#7.kB!qk1(3/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Codec.Fast.pi 1 ~6$ef2.l6#7!x6(3/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Codec.Fast.prod 1 Y4&sW5.x1.W2.Z2!X3#5!s3#4!y3(8/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Codec.Fast.restrict 1 g3&yh5.r2#6!_2#5(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Codec.Fast.slab 8 o8&lc6#8(1/9$eb5#8.Y8#0!o8!x8(5/\
2&zq4#8#0!y8(3/d2$ef2.bA#1!aB(3/1&mc6#9#A#1!dB(4/jB&oc6#C#D(2/w4&nc6#4#C#D!uM(4/f2&pc6#5#D#E!wT(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Codec.Fast.sum 6 jM$q6.YL$d_1#D#0(2(2/v2$q6.aO$d_1\
#C#0(2(2/t6$q6.vU$d_1#E#0(2(2/~2$r3.aS$_w2.mC#C.~D#0(4(2/~5$r3.dc1$_w2.mC#D.uD#0(4(2/pD&pY7#5#4(2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Codec.easy_encNat_iff 1 yA$i5.p2.c3.w2!g4!xA(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Codec.fast_fin 2 c4&kY1.t1.c1!q2(3/W4&eG/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Codec.fast_port 2 ~1&wu5.K$h_3(2/v1&xu5.K$h_3.r2$m\
N$1$g5.p2#0(4(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Codec.fast_short 1 nC&yx7.r4.k6(2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Codec.fast_signed 2 m4&pd8.q1#0!r2(3/s4&qd8,gBE$a1\
$1$1$1.dB.y1#2(6$lk1$1$hA.y1#2.y1(5(3/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Codec.fin._proof_1 1 o6$x6$y1.h3$aD!h6(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Codec.len_fin 1 j2&o2.x1.M!Z2.S!W2(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Codec.len_signed 1 W3&qY7.e2#0!m2.b1!j2(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Codec.option._proof_1 1 o9!l9/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Codec.patch_injective 1 h5!a5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Codec.signed._proof_1 1 vG$r3._E!oG(2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Codec.sum._proof_1 4 g8$q6.c7$d_1#5#2(2(2/V$q6.Y7$\
qZ4#5#2#4#0(4(2/k2$q6.rA$d_1#4#2(2(2/B$q6.jA$iu5#4#2#5#0(4(2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.CompressionImpliesPhaseA.assemblyStep 1 t9$ja5.b9.\
r9!m9(3/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.CrossingImpliesPatch.assemblyStep 19 j8&yM/f2&zE/d\
H&xc4#G#E#N#O(4/hc1&zc4#i1(1/~A&_c4.ub2!dj2.kb2.db2.gb2!pe2(6/t8&~c4.ub2.db2.kj2.Zc2.gb2$YI.tb2.p\
Z2;zr2F(3.kb2!pe2(8/tL&Wd4.Wg3$k1$1$1$1$bE$1$fE(2#j1.n2(6#j1$iB#j1.n2(2(4/X5&Xd4#p1#k1.~h3!vm3(4/\
k4&zE/w2&Zd4#l1#j1(2/1&Yd4#q1#l1.ji3#0.hn3#p1#o1.up3#2.sn3!js3.jp3!tq3!mr3.~n3!eu3(G/iQ&dh1.Yk4.y\
n4.gk4!gn4.kk4!ro4(6/g7&ad4.YY4.ad4.pd4!jg4.ha4.db4.ib4.mb4.pb4!Ww4(A/u5&y8/gD&g5.rh5$a1$0$1$0.dg\
5.gg5.dm2(6.mi5.lg5(4/w2&cd4.bi5$a1$0$1$0.dg5.gg5.dm2(6!mi5.uk5.pl5!il5$a1$0$1$0.dg5.gg5.Xv4(6!ul\
5.ah5(9/g2&bd4$n8$0.xa4.Yf5(3.YX5!lk5.hj5.cX5!bk5.ye5.bi5.rW5!_h5.sk5.cl5.iX5!_k5.fj5!rj5.jW5.kk4\
!Xd5!bj5!bo5.fX5!Wm5(N/s9&v8.ow5$n8$0$wH$vh5#a1.mw5#4(3(3!yx5(3/G&dd4$n8$0.yg5.~p5(3!fv5.mw3!bv5$\
w1.ha3$0$x2.tw3.ha3,ou5H^(5!hy5$w1.ha3$0$x2.tw3.ha3$E$0$0$0,hVH$a1$0$2$0,vVH,aW1H$Zq9#Z1#6$q2,ja3\
H,ha3H,ma3H,ta3H#4#0(6(1(2(6$n8$0$wH$vh5#Z1#6$q2,ja3H,ha3H,ma3H,ta3H#4#0(6(1#3(3(3(6^(5!by5(8/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Deck.full._proof_1 1 uI&yu5.XI#2.qF.aG!kH!oI(6/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Digits.lt 3 ~7&Z_8.f3.q3!_3.h3!W4.m2!n3.X3!t5(9/z7\
$qq2$2$wO(2/W1$i3.zA.cA!sG(3/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Digits.neg 1 j5&gXA#1#4(2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Digits.of_small 2 s4&lX2#6#2#1(3/W3$x6$y1.X5.r5!m7\
(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Digits.optionElim 2 w7&fl2.k4#5(2/y9&gl2#5(1/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Digits.prod_sign 2 zA&oy2.o8.y8!XA!yA(4/3!WB/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Env.card 2 a6&uW5.K.q3!Z6._2!h4(5/1&tW5.x1.K._2!h3\
.9!v2!a6(7/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Budgeted.on_deck 2 nF&cT.cC.jC!gD#B!mF(5/p\
2!aI/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.CutDeck.Catalog.back_expand 1 b8!_7/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.CutDeck.Catalog.bal_after 4 gQ$~pB.YQ(1/f7\
$wJ.jU.sQ!jX1(3/2$i5.kM.sQ.dK!nR!sX1(5/0!tX1/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.CutDeck.Catalog.cost 6 aQ.WW1/c7$r_3#E$km2\
#E#D#C#B#9$aK.~K.gL$aK.uS.zT.iU(3(3(6$lv2#E#D#C#B#9#8#7$aK.uS.zT.iU(3(8(3/e3!fa1/d5$r_3#F$km2#F#E\
#D#C#A$aK.aT.lT$aK.uX1.cf1.ff1(3(3(6$lv2#F#E#D#C#A#9#8$aK.uX1.cf1.ff1(3(8(3/Y2!uh1/D!ii1/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.CutDeck.Catalog.expand._proof_1 1 t6$Y1.b3\
.w3!s4!s6(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.CutDeck.Catalog.mass 1 xO$gf3#D.iO.kO(3/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.CutDeck.Catalog.output 1 p8$r_3#7$km2#7#6#\
5#4#3$aK.t2.Z3$aK.k5.k5$q_3#8$km2#8#7#6#5#4$aK,t2H,Z3H#0(3(6$lv2#8#7#6#5#4#3#2#0(8(3^#0(3(3(6$lv2\
#7#6#5#4#3#2#1$aK.k5.k5$q_3#8$km2#8#7#6#5#4$aK,t2H,Z3H#0(3(6$lv2#8#7#6#5#4#3#2#0(8(3^#0(3(8(3/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.CutDeck.Catalog.roots_after 1 XS$gf3#8.h5.\
uR(3/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.CutDeck.Catalog.size 1 vM$gf3#C.kM.mM(3/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.CutDeck.Catalog.sound 1 ~U&qc6.rQ.cP!pR!_U\
(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.CutDeck.Catalog.valid_after 1 vK$gf3#A.gK.\
iK(3/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.CutDeck.Desc.k_le 1 f7&py2.m4.U!u4.d3!r4.W\
5.Y5.a5!g5!d7.t1!g6(C/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.CutDeck.Desc.terms_zero 1 bE$qh5#6#5#4#3#2\
.a4#0(7/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.CutDeck.Exhibit.bound 3 ie1$gh1.yd1(1/C&iX\
A.Zc1.xb1!mc1.qZ1.tZ1!_a1!ob1.lZ1!le1(9/Y4&hXA#8,eg1F.nL#7#0.tJ!aM.lI!ye1(9/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.CutDeck.Exhibit.cost 1 wB$x6.i1$qZ5.i1.X2$\
y~8.u1.i1!h4.Y3(4(3.Z3$u~8.u1.i1.j2.X2.Y3(5(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.CutDeck.Exhibit.mass 2 lB&t2.WA.z2!eB(3/1&\
2.z7.X9!r9.z2!mB(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.CutDeck.Exhibit.parts 1 t9&rc6.u3.v2!f5.y5\
.Z2!r7!r9(7/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.CutDeck.Exhibit.tab_unique 1 zK!yK/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.CutDeck.Exhibit.terms 2 kB&t2.~9.w2!dB(3/1\
&2.z7.X9!q9.w2!lB(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.CutDeck.cover 1 fK$Zu5._F.wI.WJ#1(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.CutDeck.outer_iff 2 aE!ZE/0!aE/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.CutDeck.realize 5 nm1!gm1/7$zZ1.he1$vT.ni1\
.cg1!nm1!um1(6/8!vm1/1!Zn1/uM!sd2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.GateOK.nonpos 2 y5&_m1.W4!v5#2(3/Q&_k7.s1.\
W4#2.e4!q6.U!l2!n6!y5(9/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Init.canonical 4 eI&vq9.lH#7.tG!ZI.wE!_G.Z\
E!iG(8/a2!iK/u4$ma5.mO$ci1.mO$X_A.mO.ZP(2(2$iv5.mO.ZP(2(3/6&ri1.wM#0.ZN!dP(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Init.canonical_of 2 Y9$nQ.Y7!X9(2/q7&yu5.W\
G#0.gE.rE!oF!nG(6/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Init.size 1 m6&~E.u5#4!l6.r4!c6(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Init.value 2 YL$r3.uI$ix2.uB.lI.oI#1#0(5(2\
/cX1&~k7.j2.a7!_8.dF.WG!pG.f9!v9!vE.a4!bs1(B/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Init.well 2 _6&yE.y4!g6.p4$aJ#8(1(4/f5&zE/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Params.Correct.charge_bound 12 rH&af3.dA.h\
A.XI.ZI$_K.eE.sG#1(3.k8$_K.sG#A#0(3.h8!qH(9/t2&bf3.XI.ZI.hA.k8$_K.sG#A#0(3.h8!nI(7/d7$_w4.XL.fL.i\
L(3/e1&hO.XL$aJ.v5(1.iL,~VE(4/c2&cf3.k8,~VF.fN(3/Y2&df3.fC!~V(2/N&ef3.jX1.fX1#2#0(4/_E&ff3.aZ1.YZ\
1#1$X1$2$u1.Yd1(3.Ya1$_K,pm1F#E#0(3.wZ1$X1$2$u1.uf1(3$_E.yd1.uf1!dg1(3$_K.Zd1,pm1F;tm1F(3.ac1!xc1\
$_K.uf1.Zd1!ql1(3(D/i1&gf3.YZ1.aZ1#3.bn1!fo1.Xn1!rn1(7/N&hO.Ya1$aJ.Xa1(1.ua1$aJ.ta1(1(4/l3&hf3.aZ\
1.YZ1#1$X1$2$u1.Yd1(3.Ya1$_K,pm1F#E#0(3$_K.Xa1,pm1F;is1F(3.ua1$_K.hp1.fq1!qq1(3.ko1!bp1(B/r1&if3.\
Zu1.aZ1#5#2.bn1.YZ1!fo1.et1!st1(9/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Params.Correct.desc_cost 2 mR&fd4$X1$2$u1.\
~N(3.y3.w3$_K.YP.bP!jR(3$X1$2$u1.~M(3$_E.~M.~N!oO(3$X1$2$u1.jK(3$_E.jK.~M!qN(3(8/A&ed4.h3.w3.y3!w\
R(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Params.Correct.factor_count 3 t6&zE/S&_h5/\
T&zh5.o2.e5!s5.q2!z4.z3!m8(7/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Params.Correct.factor_old 1 c7&sc6.j4.i5!t\
5.j2!~5(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Params.Correct.records 3 xB&zE/tC&sY7.wD#8\
!qH#1(4/2&rY7.fF.qD.yD!rG.iD!zE.dE!qO(8/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Params.Correct.size 1 iM&Wl7$w1.hA$1$e8.xA\
.kK(5.lJ!dL.nD.~C!bF#9!fM.iK!vK.t9!uE!mI(D/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Params.Correct.tiles 5 a6&_E.m2.j4!r4$a1$1\
$1$1.W3$M$1$1$1.r3.b4.b3(6.j2(6.d3!Y6!i5(7/u7&WF.v9#9#3.XB!vD.XC!gD.vB!wC(9/e7&zE/g5&YF.pF#9!aM(3\
/2&XF.mJ.WG!oQ.tH.XB.YK.rF.eJ(8/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Params.LH 1 Y2&nY1.M!X2(2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Params.Plan.advance 7 r6&jXA.f6.Z5#0!n6(4/\
R&kXA.z6#0(2/zC&lXA.uH._H!XJ.xH!kK(5/WZ1&mXA.ip1._m1.wp1.aq1!iq1.Wq1!kt1(7/Y1&jf3._t1!lu1.Xu1!ou1\
(4/2&nXA._t1.Xu1.wt1.rr1#0!qu1(6/iC&oXA.YW2.r~1#0(3/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Params.Plan.compress 2 XE&il2/2&hl2.kB.i9!\
sB.pA!pB.jA.l9!YD!vC.bA!ZE(B/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Params.Plan.finish 1 dH$x6$1.oE.pA,vZ1D(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Params.Plan.quota_drop 1 h8&kq6.o4.v6!f8(3/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Params.Plan.start 10 e4$ma5$s7$ci1$s7$fk1(\
2$obC(3/w1&aF/b3$ct1$2.Z9$md1$2.x7(2.~7$_r1$zy1(6/y4&bF$X1$2$u1.wB(3$aJ.wB(1(2/l4&cF.aG(1/R&dF.XF\
(1/n8$hp9.tR#6#5.yN#2#1.zR.~R.XS.ZS#0(B/d9&gF.ka1.mY1.tU!Wb1.tR!hb1(6/3&fF.qT.tR.mY1.tU!jb1.oX1!~\
Y1.oW1.gY1(9/3&eF.rL.rU.qT.tU!kV.lT.tR!zT!nb1(9/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Params.accept_sum 3 sq1&rn1.fL#3(2/O&aJ.uL\
.wL.fK(3/j3&sn1.uL.wL.fK(3/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Params.bpos 2 k1&zE/Y2&_q4.~1!i3.Z2!m3(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Params.catalog 1 rP$_oB#A#9#8#7#6#5#4#3#2#\
0(A/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Params.gate_ok 8 k3&a_8.n1.q1#5(3/U&b_8#7#\
2.u3!c4(4/W4&_o1.f6!t7(2/k2&c_8.m8.g9!n9!jA(4/I&bX5.g9!jA(2/z2&kl4.zB.tB$_K#7#6#0(3.uC!xD(5/t2&d_\
8.dC.gC.zB.tB$_K.tE#6#1(3.mE!wG(7/K&yE.f6!t7.tB$aJ#6(1(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Params.low_le_one 2 ~4&tn1.x2!Y4(2/X1&xE.x\
2!m5(2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Params.lpos 1 f1&mX2.U.Y1!e1(3/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Params.plan 13 oX1&jl2/h2&kl2#Y1(1/~2&jl2/\
w2&ll2#c1(1/W3&ml2.he1.~f1.Xg1!lg1#3!fi1#4.rd1!ni1!ui1(A/m4&zE/_2&nl2.zk1._j1!eq1.Zk1.xj1.~l1.uj1\
!sk1(8/f6&pl2#a1(1/H&ol2.gr1.kr1.nr1.qr1.sr1.Wr1.gv1!uv1.dr1!Zx1.wr1!st1(C/hE&rl2#a1.mv1#M(3/q8&q\
l2.sx1.bW2!WY2.vx1.hc1.mz1.x_1.dW2.ov1!ao2(A/hd1&tl2.lj1.wa1#4.pj1#3(5/O&sl2#Y1(1/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Params.qpos 1 b2&jf3.M!W2.Q!a2(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Params.quota_step 2 k7&q_2.e4.t2!i7(3/m2&v\
W5.j5.f4.Z1$kW1$1$hA.Z1.e4(4.y2.W3(6/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Params.rate_pos 1 o1&tc6.D!n1(2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Params.wide 1 ~4&zx7.u1(1/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Ready.count 8 d8&wq9$a1$1$1$1.c6.a7#I(6.j6\
!b8.j5!v7.l6$dI.j6.h6(2(7/mF&xq9.tJ#A#4.bK.oJ!XM!qN(7/k4&zq9.vR.XR#1.wQ.wN!sR!ZS(7/T&zE/_5&~q9.eO\
#B#0(3/0$wx3.fO.fW1#J!aZ1(4/2&_q9#J#B.eO!bZ1(4/1&yq9.wN.sO!eS.hO.nO!fZ1.jP(7/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Reset.footprint 16 oG&Wy7.a6(1/5&~x7.nD#9!\
sG.tB!pG(5/4&_x7.e7.q8!W9.f6!r7.u5!X7#9!wG(9/uA&Xy7.lN#F!~N.XM#C._J!rR.dN!sN.~L!hN(B/b2&wW5#F#9#3\
(3/2$zb9.lK.vJ.WK!yT(4/W3&Yy7#F#9#3(3/1$cu2.lU.ZK!WX1.f4(4/2$vx3.pK.rK.bK.fK!ZX1#2(6/0$vx3.nK.sK.\
XK.gK!~T!bX1(6/3&w3.iH#1!eX1(3/cA&ay7.cf1#3#1(3/1$cu2.ef1.ee1!nh1.de1(4/0$vx3.cf1.gf1#3.ge1#1!ph1\
(6/2&Zy7.~d1.nf1#0.cf1!rg1#3!qh1(7/1$cu2.Xe1.je1!th1#E(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Reset.ready 2 qe1&zE/g1&ms2#B(1/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Reset.refines._proof_1 1 ns1$kq9.YW1.iq1$1\
#D.vq1.mr1,cs1C#B#A(9/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Reset.rule 1 e3$lZ4.s1$yp9#A#9.r1(3.w2(3/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Reset.sound 2 pb1&qc6.lZ1.ZY1!Ya1!ob1(4/0$\
x1.bY1.eY1!wY1!pb1(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Step.accept_next 1 dL$i5.YB.YH.r9!~H!cL(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Step.arity 1 hE&xW5.jC.z5!eE.k2.r7.cA!yA!x\
D.d5!m9(A/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Step.bounds 6 uW3&c1.my2.g_2!l~2.vy2!tW3(5\
/sA&uc6.eX3.WZ3#P!bf3.fZ3!jh3(6/x7&vc6.ew2.xi3#Q#3.Zi3.gw2.li3#I.Xi3#9.~i3.gd3.Xg3#0(E/sF&xc6.qW4\
.Xs3!kX4$w1.qk3$1.aq3.cl3.qk3$E$1$1$1,fs3H,dz2H$km2#a1$aK#b1,ec3H#0(3(1#c1,dz2H,fz2H#Z1$aK#b1,ec3\
H#0(3(1$mv2#d1#c1#b1#a1#Z1#X1#W1#H#0(9(6(6^(5.dz2.Yt3!eY4.pX4.ip3.fz2$w1.qk3$1$e8.cl3.rX4(5!xX4.n\
W4!yW4.lY4.hk3$w1.qk3$1.aq3.cl3.qk3$M$1$1$1,ht3H$rj1#d1#V$oh5#a1$aK#b1,ec3H#0(3(1#c1,dz2H,fz2H#Z1\
$aK#b1,ec3H#0(3(1$mv2#d1#c1#b1#a1#Z1#X1#W1#H#0(9$ph5#a1$aK#b1,ec3H#0(3(1#c1,dz2H,fz2H#Z1$aK#b1,ec\
3H#0(3(1.iq3#Y1$aK#b1,ec3H#0(3(1$mv2#d1#c1#b1#a1#Z1#X1#W1#H#0(9#G#0(1(9(7(3$jp9#d1#V$oh5#a1$aK#b1\
,ec3H#0(3(1#c1,dz2H,fz2H#Z1$aK#b1,ec3H#0(3(1$mv2#d1#c1#b1#a1#Z1#X1#W1#H#0(9$ph5#a1$aK#b1,ec3H#0(3\
(1#c1,dz2H,fz2H#Z1$aK#b1,ec3H#0(3(1.iq3#Y1$aK#b1,ec3H#0(3(1$mv2#d1#c1#b1#a1#Z1#X1#W1#H#0(9#G#0(1(\
9(7(3(6^(5!tY4.ss3!XY4.w~3!bW4.mt3.qt3!~Y4.x_3!h~3(R/t4&wc6.Xs3.ip3.fz2.ss3.dz2$w1.qk3$1$e8.cl3.X\
t3(5.hk3.vm3.~m3#R#0.up3!bZ4(D/e7&yc6.jh2.nh2.zo2.il2.vl2#1(6/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Step.budgeted 1 cV&lq6.hU.uQ#0.~K$_K.gU#H#\
6(3(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Step.data_count 3 qK&zE/p7&kg1$w1.ZS$1$e8$\
w9.ZS.~O(2.aS(5#4#0.hR!bS(5/6&tY7.rH.iH!~H$mc1.j3$pe1#A.a4.j4#2#A$pe1$mU$zA#A#0(1#C,p2H,r2H#8#0(1\
#9#0(1#7#0(1#6#0(1(8$hK#A#0(1#C,p2H,r2H#9#0(1$zA#A#0(1#C,p2H,r2H#8#0(1#9#0(1#7#0(1#6#0(1(8$gK#A#0\
(1#C,p2H,r2H#8#0(1#9#0(1#7#0(1#6#0(1(8(7(2$mU$zA#A#0(1#C,p2H,r2H#8#0(1#9#0(1#7#0(1#6#0(1(8$hK#A#0\
(1#C,p2H,r2H#9#0(1$zA#A#0(1#C,p2H,r2H#8#0(1#9#0(1#7#0(1#6#0(1(8$gK#A#0(1#C,p2H,r2H#8#0(1#9#0(1#7#\
0(1#6#0(1(8(7(2.g6^$mU$zA#A#0(1#C,p2H,r2H#8#0(1#9#0(1#7#0(1#6#0(1(8$hK#A#0(1#C,p2H,r2H#9#0(1$zA#A\
#0(1#C,p2H,r2H#8#0(1#9#0(1#7#0(1#6#0(1(8$gK#A#0(1#C,p2H,r2H#8#0(1#9#0(1#7#0(1#6#0(1(8(7(2$mU$zA#B\
#1(1#D,p2I,r2I#9#1(1#A#1(1#8#1(1#7#1(1(8$hK#B#1(1#D,p2I,r2I#A#1(1$zA#B#1(1#D,p2I,r2I#9#1(1#A#1(1#\
8#1(1#7#1(1(8$gK#B#1(1#D,p2I,r2I#9#1(1#A#1(1#8#1(1#7#1(1(8(7(2$sg2$zA#C#2(1#E,p2J,r2J#A#2(1#B#2(1\
#9#2(1#8#2(1(8$zA#C#2(1#E,p2J,r2J#A#2(1#B#2(1#9#2(1#8#2(1(8$v6$hK#D#3(1#F,p2K,r2K#C#3(1$zA#D#3(1#\
F,p2K,r2K#B#3(1#C#3(1#A#3(1#9#3(1(8$gK#D#3(1#F,p2K,r2K#B#3(1#C#3(1#A#3(1#9#3(1(8#0(8(1^$zA#C#2(1#\
E,p2J,r2J#A#2(1#B#2(1#9#2(1#8#2(1(8$zA#D#3(1#F,p2K,r2K#B#3(1#C#3(1#A#3(1#9#3(1(8$s4$F$zA#E#4(1#G,\
p2L,r2L#C#4(1#D#4(1#B#4(1#A#4(1(8#1#0(3(1^^$zA#C#2(1#E,p2J,r2J#A#2(1#B#2(1#9#2(1#8#2(1(8$qL$hK#D#\
3(1#F,p2K,r2K#C#3(1$zA#D#3(1#F,p2K,r2K#B#3(1#C#3(1#A#3(1#9#3(1(8$gK#D#3(1#F,p2K,r2K#B#3(1#C#3(1#A\
#3(1#9#3(1(8#0(8(1^#1#0(6^^$dm1$zA#A#0(1#C,p2H,r2H#8#0(1#9#0(1#7#0(1#6#0(1(8$zA#A#0(1#C,p2H,r2H#8\
#0(1#9#0(1#7#0(1#6#0(1(8$v6$hK#B#1(1#D,p2I,r2I#A#1(1$zA#B#1(1#D,p2I,r2I#9#1(1#A#1(1#8#1(1#7#1(1(8\
$gK#B#1(1#D,p2I,r2I#9#1(1#A#1(1#8#1(1#7#1(1(8#0(8(1^$zA#A#0(1#C,p2H,r2H#8#0(1#9#0(1#7#0(1#6#0(1(8\
$kS$hK#B#1(1#D,p2I,r2I#A#1(1$zA#B#1(1#D,p2I,r2I#9#1(1#A#1(1#8#1(1#7#1(1(8$gK#B#1(1#D,p2I,r2I#9#1(\
1#A#1(1#8#1(1#7#1(1(8#0(8(1^$lm2#A#0(1#C,p2H,r2H#8#0(1#9#0(1#7#0(1#6#0(1(8(4$mU$zA#A#0(1#C,p2H,r2\
H#8#0(1#9#0(1#7#0(1#6#0(1(8$hK#A#0(1#C,p2H,r2H#9#0(1$zA#A#0(1#C,p2H,r2H#8#0(1#9#0(1#7#0(1#6#0(1(8\
$gK#A#0(1#C,p2H,r2H#8#0(1#9#0(1#7#0(1#6#0(1(8(7(2.YC^(5^(5(2$nE#A$1$vY2.WD#A$mc1$j_3#A#0(1#C,p2H,\
r2H#8#0(1#9#0(1#7#0(1#6#0(1,pCH(9$pe1$mU$zA#A#0(1#C,p2H,r2H#8#0(1#9#0(1#7#0(1#6#0(1(8$hK#A#0(1#C,\
p2H,r2H#9#0(1$zA#A#0(1#C,p2H,r2H#8#0(1#9#0(1#7#0(1#6#0(1(8$gK#A#0(1#C,p2H,r2H#8#0(1#9#0(1#7#0(1#6\
#0(1(8(7(2$mU$zA#A#0(1#C,p2H,r2H#8#0(1#9#0(1#7#0(1#6#0(1(8$hK#A#0(1#C,p2H,r2H#9#0(1$zA#A#0(1#C,p2\
H,r2H#8#0(1#9#0(1#7#0(1#6#0(1(8$gK#A#0(1#C,p2H,r2H#8#0(1#9#0(1#7#0(1#6#0(1(8(7(2.g6^$mU$zA#A#0(1#\
C,p2H,r2H#8#0(1#9#0(1#7#0(1#6#0(1(8$hK#A#0(1#C,p2H,r2H#9#0(1$zA#A#0(1#C,p2H,r2H#8#0(1#9#0(1#7#0(1\
#6#0(1(8$gK#A#0(1#C,p2H,r2H#8#0(1#9#0(1#7#0(1#6#0(1(8(7(2$mU$zA#B#1(1#D,p2I,r2I#9#1(1#A#1(1#8#1(1\
#7#1(1(8$hK#B#1(1#D,p2I,r2I#A#1(1$zA#B#1(1#D,p2I,r2I#9#1(1#A#1(1#8#1(1#7#1(1(8$gK#B#1(1#D,p2I,r2I\
#9#1(1#A#1(1#8#1(1#7#1(1(8(7(2$sg2$zA#C#2(1#E,p2J,r2J#A#2(1#B#2(1#9#2(1#8#2(1(8$zA#C#2(1#E,p2J,r2\
J#A#2(1#B#2(1#9#2(1#8#2(1(8$v6$hK#D#3(1#F,p2K,r2K#C#3(1$zA#D#3(1#F,p2K,r2K#B#3(1#C#3(1#A#3(1#9#3(\
1(8$gK#D#3(1#F,p2K,r2K#B#3(1#C#3(1#A#3(1#9#3(1(8#0(8(1^$zA#C#2(1#E,p2J,r2J#A#2(1#B#2(1#9#2(1#8#2(\
1(8$zA#D#3(1#F,p2K,r2K#B#3(1#C#3(1#A#3(1#9#3(1(8$s4$F$zA#E#4(1#G,p2L,r2L#C#4(1#D#4(1#B#4(1#A#4(1(\
8#1#0(3(1^^$zA#C#2(1#E,p2J,r2J#A#2(1#B#2(1#9#2(1#8#2(1(8$qL$hK#D#3(1#F,p2K,r2K#C#3(1$zA#D#3(1#F,p\
2K,r2K#B#3(1#C#3(1#A#3(1#9#3(1(8$gK#D#3(1#F,p2K,r2K#B#3(1#C#3(1#A#3(1#9#3(1(8#0(8(1^#1#0(6^^$dm1$\
zA#A#0(1#C,p2H,r2H#8#0(1#9#0(1#7#0(1#6#0(1(8$zA#A#0(1#C,p2H,r2H#8#0(1#9#0(1#7#0(1#6#0(1(8$v6$hK#B\
#1(1#D,p2I,r2I#A#1(1$zA#B#1(1#D,p2I,r2I#9#1(1#A#1(1#8#1(1#7#1(1(8$gK#B#1(1#D,p2I,r2I#9#1(1#A#1(1#\
8#1(1#7#1(1(8#0(8(1^$zA#A#0(1#C,p2H,r2H#8#0(1#9#0(1#7#0(1#6#0(1(8$kS$hK#B#1(1#D,p2I,r2I#A#1(1$zA#\
B#1(1#D,p2I,r2I#9#1(1#A#1(1#8#1(1#7#1(1(8$gK#B#1(1#D,p2I,r2I#9#1(1#A#1(1#8#1(1#7#1(1(8#0(8(1^$lm2\
#A#0(1#C,p2H,r2H#8#0(1#9#0(1#7#0(1#6#0(1(8(4$mU$zA#A#0(1#C,p2H,r2H#8#0(1#9#0(1#7#0(1#6#0(1(8$hK#A\
#0(1#C,p2H,r2H#9#0(1$zA#A#0(1#C,p2H,r2H#8#0(1#9#0(1#7#0(1#6#0(1(8$gK#A#0(1#C,p2H,r2H#8#0(1#9#0(1#\
7#0(1#6#0(1(8(7(2.YC^(5(2^(5!ZE!tG.sC!iS(9/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Step.fiber 13 la1$kp9#O#N#M#L#K#J#I#H#G#F#\
E#D#A#8#7#1(G/za2&nY1#F#5(2/sA!vm3/O$ky3$0$_~1$0$g1(2$fB(3/WZ1&oY1.ar4.ms4.~r4!Xt4.vr4!wt4(6/mF&m\
T.qx4._Z5!ba5.qZ5!jd5.Xv4(6/jC&u8.ge5.oh5!~k5.yd5(4/eG&o1.cx5.sw5!jz5(3/F&qY1.ow5.ew5!qa6.hv5$n8$\
0.ny4.sw5(3!da6!ga6.gw5(8/YA&c1$mc1.rb2$pe1#K.Xc2.rA#6#K$pe1$mU$zA#K#0(1#M,a5H,c5H#H#0(1#J#0(1#G#\
0(1#F#0(1(8$hK#K#0(1#M,a5H,c5H#J#0(1$zA#K#0(1#M,a5H,c5H#H#0(1#J#0(1#G#0(1#F#0(1(8$gK#K#0(1#M,a5H,\
c5H#H#0(1#J#0(1#G#0(1#F#0(1(8(7(2$mU$zA#K#0(1#M,a5H,c5H#H#0(1#J#0(1#G#0(1#F#0(1(8$hK#K#0(1#M,a5H,\
c5H#J#0(1$zA#K#0(1#M,a5H,c5H#H#0(1#J#0(1#G#0(1#F#0(1(8$gK#K#0(1#M,a5H,c5H#H#0(1#J#0(1#G#0(1#F#0(1\
(8(7(2.tz1^$mU$zA#K#0(1#M,a5H,c5H#H#0(1#J#0(1#G#0(1#F#0(1(8$hK#K#0(1#M,a5H,c5H#J#0(1$zA#K#0(1#M,a\
5H,c5H#H#0(1#J#0(1#G#0(1#F#0(1(8$gK#K#0(1#M,a5H,c5H#H#0(1#J#0(1#G#0(1#F#0(1(8(7(2$mU$zA#L#1(1#N,a\
5I,c5I#I#1(1#K#1(1#H#1(1#G#1(1(8$hK#L#1(1#N,a5I,c5I#K#1(1$zA#L#1(1#N,a5I,c5I#I#1(1#K#1(1#H#1(1#G#\
1(1(8$gK#L#1(1#N,a5I,c5I#I#1(1#K#1(1#H#1(1#G#1(1(8(7(2$sg2$zA#M#2(1#O,a5J,c5J#J#2(1#L#2(1#I#2(1#H\
#2(1(8$zA#M#2(1#O,a5J,c5J#J#2(1#L#2(1#I#2(1#H#2(1(8$v6$hK#N#3(1#P,a5K,c5K#M#3(1$zA#N#3(1#P,a5K,c5\
K#K#3(1#M#3(1#J#3(1#I#3(1(8$gK#N#3(1#P,a5K,c5K#K#3(1#M#3(1#J#3(1#I#3(1(8#0(8(1^$zA#M#2(1#O,a5J,c5\
J#J#2(1#L#2(1#I#2(1#H#2(1(8$zA#N#3(1#P,a5K,c5K#K#3(1#M#3(1#J#3(1#I#3(1(8$s4$F$zA#O#4(1#Q,a5L,c5L#\
L#4(1#N#4(1#K#4(1#J#4(1(8#1#0(3(1^^$zA#M#2(1#O,a5J,c5J#J#2(1#L#2(1#I#2(1#H#2(1(8$qL$hK#N#3(1#P,a5\
K,c5K#M#3(1$zA#N#3(1#P,a5K,c5K#K#3(1#M#3(1#J#3(1#I#3(1(8$gK#N#3(1#P,a5K,c5K#K#3(1#M#3(1#J#3(1#I#3\
(1(8#0(8(1^#1#0(6^^$dm1$zA#K#0(1#M,a5H,c5H#H#0(1#J#0(1#G#0(1#F#0(1(8$zA#K#0(1#M,a5H,c5H#H#0(1#J#0\
(1#G#0(1#F#0(1(8$v6$hK#L#1(1#N,a5I,c5I#K#1(1$zA#L#1(1#N,a5I,c5I#I#1(1#K#1(1#H#1(1#G#1(1(8$gK#L#1(\
1#N,a5I,c5I#I#1(1#K#1(1#H#1(1#G#1(1(8#0(8(1^$zA#K#0(1#M,a5H,c5H#H#0(1#J#0(1#G#0(1#F#0(1(8$kS$hK#L\
#1(1#N,a5I,c5I#K#1(1$zA#L#1(1#N,a5I,c5I#I#1(1#K#1(1#H#1(1#G#1(1(8$gK#L#1(1#N,a5I,c5I#I#1(1#K#1(1#\
H#1(1#G#1(1(8#0(8(1^$lm2#K#0(1#M,a5H,c5H#H#0(1#J#0(1#G#0(1#F#0(1(8(4$mU$zA#K#0(1#M,a5H,c5H#H#0(1#\
J#0(1#G#0(1#F#0(1(8$hK#K#0(1#M,a5H,c5H#J#0(1$zA#K#0(1#M,a5H,c5H#H#0(1#J#0(1#G#0(1#F#0(1(8$gK#K#0(\
1#M,a5H,c5H#H#0(1#J#0(1#G#0(1#F#0(1(8(7(2.yW2^(5^(5(2$nE#K$1$vY2.u7#K$mc1$j_3#K#0(1#M,a5H,c5H#H#0\
(1#J#0(1#G#0(1#F#0(1,uw2H(9$pe1$mU$zA#K#0(1#M,a5H,c5H#H#0(1#J#0(1#G#0(1#F#0(1(8$hK#K#0(1#M,a5H,c5\
H#J#0(1$zA#K#0(1#M,a5H,c5H#H#0(1#J#0(1#G#0(1#F#0(1(8$gK#K#0(1#M,a5H,c5H#H#0(1#J#0(1#G#0(1#F#0(1(8\
(7(2$mU$zA#K#0(1#M,a5H,c5H#H#0(1#J#0(1#G#0(1#F#0(1(8$hK#K#0(1#M,a5H,c5H#J#0(1$zA#K#0(1#M,a5H,c5H#\
H#0(1#J#0(1#G#0(1#F#0(1(8$gK#K#0(1#M,a5H,c5H#H#0(1#J#0(1#G#0(1#F#0(1(8(7(2.tz1^$mU$zA#K#0(1#M,a5H\
,c5H#H#0(1#J#0(1#G#0(1#F#0(1(8$hK#K#0(1#M,a5H,c5H#J#0(1$zA#K#0(1#M,a5H,c5H#H#0(1#J#0(1#G#0(1#F#0(\
1(8$gK#K#0(1#M,a5H,c5H#H#0(1#J#0(1#G#0(1#F#0(1(8(7(2$mU$zA#L#1(1#N,a5I,c5I#I#1(1#K#1(1#H#1(1#G#1(\
1(8$hK#L#1(1#N,a5I,c5I#K#1(1$zA#L#1(1#N,a5I,c5I#I#1(1#K#1(1#H#1(1#G#1(1(8$gK#L#1(1#N,a5I,c5I#I#1(\
1#K#1(1#H#1(1#G#1(1(8(7(2$sg2$zA#M#2(1#O,a5J,c5J#J#2(1#L#2(1#I#2(1#H#2(1(8$zA#M#2(1#O,a5J,c5J#J#2\
(1#L#2(1#I#2(1#H#2(1(8$v6$hK#N#3(1#P,a5K,c5K#M#3(1$zA#N#3(1#P,a5K,c5K#K#3(1#M#3(1#J#3(1#I#3(1(8$g\
K#N#3(1#P,a5K,c5K#K#3(1#M#3(1#J#3(1#I#3(1(8#0(8(1^$zA#M#2(1#O,a5J,c5J#J#2(1#L#2(1#I#2(1#H#2(1(8$z\
A#N#3(1#P,a5K,c5K#K#3(1#M#3(1#J#3(1#I#3(1(8$s4$F$zA#O#4(1#Q,a5L,c5L#L#4(1#N#4(1#K#4(1#J#4(1(8#1#0\
(3(1^^$zA#M#2(1#O,a5J,c5J#J#2(1#L#2(1#I#2(1#H#2(1(8$qL$hK#N#3(1#P,a5K,c5K#M#3(1$zA#N#3(1#P,a5K,c5\
K#K#3(1#M#3(1#J#3(1#I#3(1(8$gK#N#3(1#P,a5K,c5K#K#3(1#M#3(1#J#3(1#I#3(1(8#0(8(1^#1#0(6^^$dm1$zA#K#\
0(1#M,a5H,c5H#H#0(1#J#0(1#G#0(1#F#0(1(8$zA#K#0(1#M,a5H,c5H#H#0(1#J#0(1#G#0(1#F#0(1(8$v6$hK#L#1(1#\
N,a5I,c5I#K#1(1$zA#L#1(1#N,a5I,c5I#I#1(1#K#1(1#H#1(1#G#1(1(8$gK#L#1(1#N,a5I,c5I#I#1(1#K#1(1#H#1(1\
#G#1(1(8#0(8(1^$zA#K#0(1#M,a5H,c5H#H#0(1#J#0(1#G#0(1#F#0(1(8$kS$hK#L#1(1#N,a5I,c5I#K#1(1$zA#L#1(1\
#N,a5I,c5I#I#1(1#K#1(1#H#1(1#G#1(1(8$gK#L#1(1#N,a5I,c5I#I#1(1#K#1(1#H#1(1#G#1(1(8#0(8(1^$lm2#K#0(\
1#M,a5H,c5H#H#0(1#J#0(1#G#0(1#F#0(1(8(4$mU$zA#K#0(1#M,a5H,c5H#H#0(1#J#0(1#G#0(1#F#0(1(8$hK#K#0(1#\
M,a5H,c5H#J#0(1$zA#K#0(1#M,a5H,c5H#H#0(1#J#0(1#G#0(1#F#0(1(8$gK#K#0(1#M,a5H,c5H#H#0(1#J#0(1#G#0(1\
#F#0(1(8(7(2.yW2^(5(2^(5!le6.qd6!uk6(5/i1&rY1$mc1.el6$pe1#K.Xc2.rA#6#K$pe1$mU$zA#K#0(1#M,a5H,c5H#\
H#0(1#J#0(1#G#0(1#F#0(1(8$hK#K#0(1#M,a5H,c5H#J#0(1$zA#K#0(1#M,a5H,c5H#H#0(1#J#0(1#G#0(1#F#0(1(8$g\
K#K#0(1#M,a5H,c5H#H#0(1#J#0(1#G#0(1#F#0(1(8(7(2$mU$zA#K#0(1#M,a5H,c5H#H#0(1#J#0(1#G#0(1#F#0(1(8$h\
K#K#0(1#M,a5H,c5H#J#0(1$zA#K#0(1#M,a5H,c5H#H#0(1#J#0(1#G#0(1#F#0(1(8$gK#K#0(1#M,a5H,c5H#H#0(1#J#0\
(1#G#0(1#F#0(1(8(7(2.tz1^$mU$zA#K#0(1#M,a5H,c5H#H#0(1#J#0(1#G#0(1#F#0(1(8$hK#K#0(1#M,a5H,c5H#J#0(\
1$zA#K#0(1#M,a5H,c5H#H#0(1#J#0(1#G#0(1#F#0(1(8$gK#K#0(1#M,a5H,c5H#H#0(1#J#0(1#G#0(1#F#0(1(8(7(2$m\
U$zA#L#1(1#N,a5I,c5I#I#1(1#K#1(1#H#1(1#G#1(1(8$hK#L#1(1#N,a5I,c5I#K#1(1$zA#L#1(1#N,a5I,c5I#I#1(1#\
K#1(1#H#1(1#G#1(1(8$gK#L#1(1#N,a5I,c5I#I#1(1#K#1(1#H#1(1#G#1(1(8(7(2$sg2$zA#M#2(1#O,a5J,c5J#J#2(1\
#L#2(1#I#2(1#H#2(1(8$zA#M#2(1#O,a5J,c5J#J#2(1#L#2(1#I#2(1#H#2(1(8$v6$hK#N#3(1#P,a5K,c5K#M#3(1$zA#\
N#3(1#P,a5K,c5K#K#3(1#M#3(1#J#3(1#I#3(1(8$gK#N#3(1#P,a5K,c5K#K#3(1#M#3(1#J#3(1#I#3(1(8#0(8(1^$zA#\
M#2(1#O,a5J,c5J#J#2(1#L#2(1#I#2(1#H#2(1(8$zA#N#3(1#P,a5K,c5K#K#3(1#M#3(1#J#3(1#I#3(1(8$s4$F$zA#O#\
4(1#Q,a5L,c5L#L#4(1#N#4(1#K#4(1#J#4(1(8#1#0(3(1^^$zA#M#2(1#O,a5J,c5J#J#2(1#L#2(1#I#2(1#H#2(1(8$qL\
$hK#N#3(1#P,a5K,c5K#M#3(1$zA#N#3(1#P,a5K,c5K#K#3(1#M#3(1#J#3(1#I#3(1(8$gK#N#3(1#P,a5K,c5K#K#3(1#M\
#3(1#J#3(1#I#3(1(8#0(8(1^#1#0(6^^$dm1$zA#K#0(1#M,a5H,c5H#H#0(1#J#0(1#G#0(1#F#0(1(8$zA#K#0(1#M,a5H\
,c5H#H#0(1#J#0(1#G#0(1#F#0(1(8$v6$hK#L#1(1#N,a5I,c5I#K#1(1$zA#L#1(1#N,a5I,c5I#I#1(1#K#1(1#H#1(1#G\
#1(1(8$gK#L#1(1#N,a5I,c5I#I#1(1#K#1(1#H#1(1#G#1(1(8#0(8(1^$zA#K#0(1#M,a5H,c5H#H#0(1#J#0(1#G#0(1#F\
#0(1(8$kS$hK#L#1(1#N,a5I,c5I#K#1(1$zA#L#1(1#N,a5I,c5I#I#1(1#K#1(1#H#1(1#G#1(1(8$gK#L#1(1#N,a5I,c5\
I#I#1(1#K#1(1#H#1(1#G#1(1(8#0(8(1^$lm2#K#0(1#M,a5H,c5H#H#0(1#J#0(1#G#0(1#F#0(1(8(4$mU$zA#K#0(1#M,\
a5H,c5H#H#0(1#J#0(1#G#0(1#F#0(1(8$hK#K#0(1#M,a5H,c5H#J#0(1$zA#K#0(1#M,a5H,c5H#H#0(1#J#0(1#G#0(1#F\
#0(1(8$gK#K#0(1#M,a5H,c5H#H#0(1#J#0(1#G#0(1#F#0(1(8(7(2.yW2^(5^(5(2.wc6!bm6$nE#K$1$vY2.u7#K$mc1$j\
_3#K#0(1#M,a5H,c5H#H#0(1#J#0(1#G#0(1#F#0(1,uw2H(9$pe1$mU$zA#K#0(1#M,a5H,c5H#H#0(1#J#0(1#G#0(1#F#0\
(1(8$hK#K#0(1#M,a5H,c5H#J#0(1$zA#K#0(1#M,a5H,c5H#H#0(1#J#0(1#G#0(1#F#0(1(8$gK#K#0(1#M,a5H,c5H#H#0\
(1#J#0(1#G#0(1#F#0(1(8(7(2$mU$zA#K#0(1#M,a5H,c5H#H#0(1#J#0(1#G#0(1#F#0(1(8$hK#K#0(1#M,a5H,c5H#J#0\
(1$zA#K#0(1#M,a5H,c5H#H#0(1#J#0(1#G#0(1#F#0(1(8$gK#K#0(1#M,a5H,c5H#H#0(1#J#0(1#G#0(1#F#0(1(8(7(2.\
tz1^$mU$zA#K#0(1#M,a5H,c5H#H#0(1#J#0(1#G#0(1#F#0(1(8$hK#K#0(1#M,a5H,c5H#J#0(1$zA#K#0(1#M,a5H,c5H#\
H#0(1#J#0(1#G#0(1#F#0(1(8$gK#K#0(1#M,a5H,c5H#H#0(1#J#0(1#G#0(1#F#0(1(8(7(2$mU$zA#L#1(1#N,a5I,c5I#\
I#1(1#K#1(1#H#1(1#G#1(1(8$hK#L#1(1#N,a5I,c5I#K#1(1$zA#L#1(1#N,a5I,c5I#I#1(1#K#1(1#H#1(1#G#1(1(8$g\
K#L#1(1#N,a5I,c5I#I#1(1#K#1(1#H#1(1#G#1(1(8(7(2$sg2$zA#M#2(1#O,a5J,c5J#J#2(1#L#2(1#I#2(1#H#2(1(8$\
zA#M#2(1#O,a5J,c5J#J#2(1#L#2(1#I#2(1#H#2(1(8$v6$hK#N#3(1#P,a5K,c5K#M#3(1$zA#N#3(1#P,a5K,c5K#K#3(1\
#M#3(1#J#3(1#I#3(1(8$gK#N#3(1#P,a5K,c5K#K#3(1#M#3(1#J#3(1#I#3(1(8#0(8(1^$zA#M#2(1#O,a5J,c5J#J#2(1\
#L#2(1#I#2(1#H#2(1(8$zA#N#3(1#P,a5K,c5K#K#3(1#M#3(1#J#3(1#I#3(1(8$s4$F$zA#O#4(1#Q,a5L,c5L#L#4(1#N\
#4(1#K#4(1#J#4(1(8#1#0(3(1^^$zA#M#2(1#O,a5J,c5J#J#2(1#L#2(1#I#2(1#H#2(1(8$qL$hK#N#3(1#P,a5K,c5K#M\
#3(1$zA#N#3(1#P,a5K,c5K#K#3(1#M#3(1#J#3(1#I#3(1(8$gK#N#3(1#P,a5K,c5K#K#3(1#M#3(1#J#3(1#I#3(1(8#0(\
8(1^#1#0(6^^$dm1$zA#K#0(1#M,a5H,c5H#H#0(1#J#0(1#G#0(1#F#0(1(8$zA#K#0(1#M,a5H,c5H#H#0(1#J#0(1#G#0(\
1#F#0(1(8$v6$hK#L#1(1#N,a5I,c5I#K#1(1$zA#L#1(1#N,a5I,c5I#I#1(1#K#1(1#H#1(1#G#1(1(8$gK#L#1(1#N,a5I\
,c5I#I#1(1#K#1(1#H#1(1#G#1(1(8#0(8(1^$zA#K#0(1#M,a5H,c5H#H#0(1#J#0(1#G#0(1#F#0(1(8$kS$hK#L#1(1#N,\
a5I,c5I#K#1(1$zA#L#1(1#N,a5I,c5I#I#1(1#K#1(1#H#1(1#G#1(1(8$gK#L#1(1#N,a5I,c5I#I#1(1#K#1(1#H#1(1#G\
#1(1(8#0(8(1^$lm2#K#0(1#M,a5H,c5H#H#0(1#J#0(1#G#0(1#F#0(1(8(4$mU$zA#K#0(1#M,a5H,c5H#H#0(1#J#0(1#G\
#0(1#F#0(1(8$hK#K#0(1#M,a5H,c5H#J#0(1$zA#K#0(1#M,a5H,c5H#H#0(1#J#0(1#G#0(1#F#0(1(8$gK#K#0(1#M,a5H\
,c5H#H#0(1#J#0(1#G#0(1#F#0(1(8(7(2.yW2^(5(2^(5!le6.qd6!uk6(7/Z4&sY1.lm6.a6#A.c5(4/9!pq6/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Step.near 10 bU$ig1.YP.zS.XS.gS#0(5/7$i3.k\
P.eQ!bU(3/rM&aY4.nm1.tp1.~l1(3/q7&l5.cu1(1/dc1&l5$n8$0$wH$nE#T$2$YY2.gv2#T$df3#T#0(1,qX2H$~Q#T#0(\
1#V,lw1H,nw1H#S#0(1,qX2H#R#0(1(7#Q#0(1$B$uT#T#0(1,qX2H$_N#T#0(1,qX2H$~Q#T#0(1#V,lw1H,nw1H#S#0(1,q\
X2H#R#0(1(7(3#Q#0(1(4$uT#T#0(1,qX2H$_N#T#0(1,qX2H$~Q#T#0(1#V,lw1H,nw1H#S#0(1,qX2H#R#0(1(7(3#Q#0(1\
(4$F$uT#U#1(1#W1$_N#U#1(1#W1$vv1#U#1(1#W1,lw1I,nw1I#T#1(1(5(3#R#1(1(4$uv1#U#1(1#W1,lw1I,nw1I#R#1(\
1#T#1(1,qX2I#S#1(1#0(9#8#1(1(3^$q2,sf2H,hf2H,Xg2H,gg2H,rg2H#3#0(7(3(5^(5(3(1/1&zu5$u5$0$cf3.qX2.Y\
t2#I$w1#T.Xv2.dv2.gv2#T$sf2#T#0(1,qX2H$_N#T#0(1,qX2H$~Q#T#0(1#V,lw1H,nw1H#S#0(1,qX2H#R#0(1(7(3$uZ\
2#T#0(1,qX2H$_N#T#0(1,qX2H$~Q#T#0(1#V,lw1H,nw1H#S#0(1,qX2H#R#0(1(7(3#Q#0(1$B$uT#T#0(1,qX2H$_N#T#0\
(1,qX2H$~Q#T#0(1#V,lw1H,nw1H#S#0(1,qX2H#R#0(1(7(3#Q#0(1(4$uT#T#0(1,qX2H$_N#T#0(1,qX2H$~Q#T#0(1#V,\
lw1H,nw1H#S#0(1,qX2H#R#0(1(7(3#Q#0(1(4$F$uT#U#1(1#W1$_N#U#1(1#W1$vv1#U#1(1#W1,lw1I,nw1I#T#1(1(5(3\
#R#1(1(4$uv1#U#1(1#W1,lw1I,nw1I#R#1(1#T#1(1,qX2I#S#1(1#0(9#8#1(1(3^$q2,sf2H,hf2H,Xg2H,gg2H,rg2H#3\
#0(7(3(5(4^(5(4$s4$cf3.qX2.Yt2#I$w1#T.Xv2.dv2.gv2#T$sf2#T#0(1,qX2H$_N#T#0(1,qX2H$~Q#T#0(1#V,lw1H,\
nw1H#S#0(1,qX2H#R#0(1(7(3$uZ2#T#0(1,qX2H$_N#T#0(1,qX2H$~Q#T#0(1#V,lw1H,nw1H#S#0(1,qX2H#R#0(1(7(3#\
Q#0(1$B$uT#T#0(1,qX2H$_N#T#0(1,qX2H$~Q#T#0(1#V,lw1H,nw1H#S#0(1,qX2H#R#0(1(7(3#Q#0(1(4$uT#T#0(1,qX\
2H$_N#T#0(1,qX2H$~Q#T#0(1#V,lw1H,nw1H#S#0(1,qX2H#R#0(1(7(3#Q#0(1(4$F$uT#U#1(1#W1$_N#U#1(1#W1$vv1#\
U#1(1#W1,lw1I,nw1I#T#1(1(5(3#R#1(1(4$uv1#U#1(1#W1,lw1I,nw1I#R#1(1#T#1(1,qX2I#S#1(1#0(9#8#1(1(3^$q\
2,sf2H,hf2H,Xg2H,gg2H,rg2H#3#0(7(3(5(4^(5(4(1$a1$0$2$0.Wv1.gv1$lh5.qX2.Yt2#I$w1#T.Xv2.dv2.gv2#T$s\
f2#T#0(1,qX2H$_N#T#0(1,qX2H$~Q#T#0(1#V,lw1H,nw1H#S#0(1,qX2H#R#0(1(7(3$uZ2#T#0(1,qX2H$_N#T#0(1,qX2\
H$~Q#T#0(1#V,lw1H,nw1H#S#0(1,qX2H#R#0(1(7(3#Q#0(1$B$uT#T#0(1,qX2H$_N#T#0(1,qX2H$~Q#T#0(1#V,lw1H,n\
w1H#S#0(1,qX2H#R#0(1(7(3#Q#0(1(4$uT#T#0(1,qX2H$_N#T#0(1,qX2H$~Q#T#0(1#V,lw1H,nw1H#S#0(1,qX2H#R#0(\
1(7(3#Q#0(1(4$F$uT#U#1(1#W1$_N#U#1(1#W1$vv1#U#1(1#W1,lw1I,nw1I#T#1(1(5(3#R#1(1(4$uv1#U#1(1#W1,lw1\
I,nw1I#R#1(1#T#1(1,qX2I#S#1(1#0(9#8#1(1(3^$q2,sf2H,hf2H,Xg2H,gg2H,rg2H#3#0(7(3(5(4^(5(4(6.rv1(5$n\
8$0$wH$nE#T$2$YY2.gv2#T$df3#T#0(1,qX2H$~Q#T#0(1#V,lw1H,nw1H#S#0(1,qX2H#R#0(1(7#Q#0(1$B$uT#T#0(1,q\
X2H$_N#T#0(1,qX2H$~Q#T#0(1#V,lw1H,nw1H#S#0(1,qX2H#R#0(1(7(3#Q#0(1(4$uT#T#0(1,qX2H$_N#T#0(1,qX2H$~\
Q#T#0(1#V,lw1H,nw1H#S#0(1,qX2H#R#0(1(7(3#Q#0(1(4$F$uT#U#1(1#W1$_N#U#1(1#W1$vv1#U#1(1#W1,lw1I,nw1I\
#T#1(1(5(3#R#1(1(4$uv1#U#1(1#W1,lw1I,nw1I#R#1(1#T#1(1,qX2I#S#1(1#0(9#8#1(1(3^$q2,sf2H,hf2H,Xg2H,g\
g2H,rg2H#3#0(7(3(5^(5(3!XZ3$i_3.qX2.Yt2#I$w1#T.Xv2.dv2.gv2#T$sf2#T#0(1,qX2H$_N#T#0(1,qX2H$~Q#T#0(\
1#V,lw1H,nw1H#S#0(1,qX2H#R#0(1(7(3$uZ2#T#0(1,qX2H$_N#T#0(1,qX2H$~Q#T#0(1#V,lw1H,nw1H#S#0(1,qX2H#R\
#0(1(7(3#Q#0(1$B$uT#T#0(1,qX2H$_N#T#0(1,qX2H$~Q#T#0(1#V,lw1H,nw1H#S#0(1,qX2H#R#0(1(7(3#Q#0(1(4$uT\
#T#0(1,qX2H$_N#T#0(1,qX2H$~Q#T#0(1#V,lw1H,nw1H#S#0(1,qX2H#R#0(1(7(3#Q#0(1(4$F$uT#U#1(1#W1$_N#U#1(\
1#W1$vv1#U#1(1#W1,lw1I,nw1I#T#1(1(5(3#R#1(1(4$uv1#U#1(1#W1,lw1I,nw1I#R#1(1#T#1(1,qX2I#S#1(1#0(9#8\
#1(1(3^$q2,sf2H,hf2H,Xg2H,gg2H,rg2H#3#0(7(3(5(4^(5(4!sX3(5/4&kk1$w1.aa2$0$x2.~e2.aa2$E$0$0$0,Z8H$\
i_3,iY1H,lc3H#G$w1#R,oc3H,uc3H,gl1H#R$sf2#R#0(1,iY1I$_N#R#0(1,iY1I$~Q#R#0(1#T,pY1I,rY1I#Q#0(1,iY1\
I#P#0(1(7(3$uZ2#R#0(1,iY1I$_N#R#0(1,iY1I$~Q#R#0(1#T,pY1I,rY1I#Q#0(1,iY1I#P#0(1(7(3#O#0(1$B$uT#R#0\
(1,iY1I$_N#R#0(1,iY1I$~Q#R#0(1#T,pY1I,rY1I#Q#0(1,iY1I#P#0(1(7(3#O#0(1(4$uT#R#0(1,iY1I$_N#R#0(1,iY\
1I$~Q#R#0(1#T,pY1I,rY1I#Q#0(1,iY1I#P#0(1(7(3#O#0(1(4$F$uT#S#1(1#U$_N#S#1(1#U$vv1#S#1(1#U,pY1J,rY1\
J#R#1(1(5(3#P#1(1(4$uv1#S#1(1#U,pY1J,rY1J#P#1(1#R#1(1,iY1J#Q#1(1#0(9#6#1(1(3^$q2,sf2F,aa2I,Xg2F,g\
g2F,qi2I#1#0(7(3(5(4^(5(4$n8$0$wH$nE#R$2$YY2,gl1H#R$df3#R#0(1,iY1I$~Q#R#0(1#T,pY1I,rY1I#Q#0(1,iY1\
I#P#0(1(7#O#0(1$B$uT#R#0(1,iY1I$_N#R#0(1,iY1I$~Q#R#0(1#T,pY1I,rY1I#Q#0(1,iY1I#P#0(1(7(3#O#0(1(4$u\
T#R#0(1,iY1I$_N#R#0(1,iY1I$~Q#R#0(1#T,pY1I,rY1I#Q#0(1,iY1I#P#0(1(7(3#O#0(1(4$F$uT#S#1(1#U$_N#S#1(\
1#U$vv1#S#1(1#U,pY1J,rY1J#R#1(1(5(3#P#1(1(4$uv1#S#1(1#U,pY1J,rY1J#P#1(1#R#1(1,iY1J#Q#1(1#0(9#6#1(\
1(3^$q2,sf2F,aa2I,Xg2F,gg2F,qi2I#1#0(7(3(5^(5(3(6^(5$w1.s~1$0$x2.oW2.s~1$E$0$0$0,Z8H$i_3,iY1H,lc3\
H#G$w1#R,oc3H,uc3H,gl1H#R$sf2#R#0(1,iY1I$_N#R#0(1,iY1I$~Q#R#0(1#T,pY1I,rY1I#Q#0(1,iY1I#P#0(1(7(3$\
uZ2#R#0(1,iY1I$_N#R#0(1,iY1I$~Q#R#0(1#T,pY1I,rY1I#Q#0(1,iY1I#P#0(1(7(3#O#0(1$B$uT#R#0(1,iY1I$_N#R\
#0(1,iY1I$~Q#R#0(1#T,pY1I,rY1I#Q#0(1,iY1I#P#0(1(7(3#O#0(1(4$uT#R#0(1,iY1I$_N#R#0(1,iY1I$~Q#R#0(1#\
T,pY1I,rY1I#Q#0(1,iY1I#P#0(1(7(3#O#0(1(4$F$uT#S#1(1#U$_N#S#1(1#U$vv1#S#1(1#U,pY1J,rY1J#R#1(1(5(3#\
P#1(1(4$uv1#S#1(1#U,pY1J,rY1J#P#1(1#R#1(1,iY1J#Q#1(1#0(9#6#1(1(3^#1#0(1(3(5(4^(5(4$n8$0$wH$nE#R$2\
$YY2,gl1H#R$df3#R#0(1,iY1I$~Q#R#0(1#T,pY1I,rY1I#Q#0(1,iY1I#P#0(1(7#O#0(1$B$uT#R#0(1,iY1I$_N#R#0(1\
,iY1I$~Q#R#0(1#T,pY1I,rY1I#Q#0(1,iY1I#P#0(1(7(3#O#0(1(4$uT#R#0(1,iY1I$_N#R#0(1,iY1I$~Q#R#0(1#T,pY\
1I,rY1I#Q#0(1,iY1I#P#0(1(7(3#O#0(1(4$F$uT#S#1(1#U$_N#S#1(1#U$vv1#S#1(1#U,pY1J,rY1J#R#1(1(5(3#P#1(\
1(4$uv1#S#1(1#U,pY1J,rY1J#P#1(1#R#1(1,iY1J#Q#1(1#0(9#6#1(1(3^#1#0(1(3(5^(5(3(6^(5!si2!cZ3(4/vE&Wv\
5#H#5(2/2&~u5#H#E!Yo3.xZ3!nk3(5/0&_u5#H#E.xZ3!ao3(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Step.parts_le 1 y8&rd8.x6.Y4!w8.j3.n4!a6!j\
8(7/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Well.tiny 2 y4&zE/o4&kf3._5$X1$2$u1.Y7(3$_\
K#A.Y7#2(3.o6!q8.u5!_6(7/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Zipper.balanced 1 zT!yT/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Zipper.external_injective 1 p9!o9/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Zipper.injective_present 1 nE$Wi3#G.ZA.cA.\
iD$_6#G.jD(2!lE(6/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Zipper.injective_sock 1 sR$k2.WD.qE!cF!rR(\
4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Zipper.matches_glue 1 uB$Y1._3.z6!u7!tB(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Zipper.socket_unique 1 wM$Yl5.l4$vT#3#2.a5\
.i5!vM(7/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.card_lists 3 wH$ka4#J.sH#6#5(4/z6&mq6.hM.t\
L!eO(3/pB&nq6.zP#5!XI.jV.mV!wV$bt2$1.mQ$xm1$1.lQ(2.yS(4!dV.nP.hS!oS.ZN!ZX1!WV(E/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.card_semidirect 2 Y7&Zz2.~5#3#4!X7.W5!u6(6\
/2&uY7.b1.Z2!~2.o3!v4#4#3!Z7(8/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.card_soups 2 lG&~E.tD#4!J.mD!fG(5/3&oS.sA.\
XA!ZC.t8!nG(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.extended_card 1 b3&hF.b1!z2.C.N!g2(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.finite_card_list 2 Z8$x6.u3.a5.f5!y7(4/c4$\
gh1#3(1/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.finite_card_soup 2 z2!q2/c2&~E.e4#3!Z5$uv3\
#8$_~8#8.d4(2(2!z4(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.four_bound 1 m5$r3.s4#4(2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.reset 4 cR&zE/a2&qXA#M#F#N(3/4&pXA.xL.zL!v\
C.pM!aN.iP.hM!iT.lQ(9/h6&rXA.jU.YV!pV.xT!xU.bX1.nU!uZ1.sX1(9/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.HasSeparator.assemblyStep 1 w7&iF/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.Cargo.pass_iff 4 _K&Wr9.y5.Y6!e7.v8!zA.~C!mD.\
_3!oK(9/mZ1!ku1/E!zu1/2!_u1/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.Cargo.running._proof_3 2 eM$m~1.iE(1/C$pw5.~C\
.rD(2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.Cargo.steps_iff 5 f6!e6/jG&hd4.ZE!nM.xD!dM.pD\
(5/4&gd4.ZA.nB.xB!fD.h8.WA!gB!vM(8/nE&id4.cY1.uX1!_Y1.xX1!jb1(5/b3&jd4.bc1!pe1.Zc1!je1(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.Cargo.test 2 io1$hh5.~Z1.YO.tm1!ho1!ho1(5/yR$\
hh5.d1.YO.tm1$yc3.tm1(1!ho1(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.Cargo.test_step 2 ab1&zE/_2&~h5.aV.yR!YY1$a1$\
1$1$1$_C$1$1$WW2$1$~~1(2(3.tE.ba1(6!jb1.iV!ia1.WV.kV!qV!~d1(B/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.Letter.addr_middle 2 m5$xk5.b3.s4.v4$xb2.r4(1\
.i5.k5#2(7/W2$xk5.b3.s4.v4$xb2.r4(1.k5.l7#1(7/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.Net.trace_check 2 zB!sB/w4$lp9.s3#6#4.xD#1.WD\
(6/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.Sim.Session.admissible_plans 5 rf1&sXA.zb1.ec\
1#1(3/~6&tXA.pj1.tj1#6(3/O&uXA.yi1.dj1#1.wm1#0(5/M&vXA.yi1.dj1#1.Zo1(4/oE$Y7.dw1.ow1&wXA.~v1.Zw1$\
_K._v1.Yw1#3(3(3$Y7.kw1.nw1&xXA.zb1.ec1#4(3&yXA.zb1.ec1#4(3(4(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.Sim.Session.allowed_none 1 oE$i5.W1.v2.s1!b4!\
nE(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.Sim.Session.allowed_some 1 pA$i5.Z1.p2.l1!v3!\
oA(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.Sim.Session.box_plans 1 zL$~o3.u8$2.jG$XC#0.t\
F(6/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.Sim.Session.ord_injective 2 m9&~q4.k8.o6#0!n7\
.d6!i9(6/b7!pG/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.Sim.Session.score_eq 1 ~i1&Xl7.bg1.cf1!_i1(3/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.Sim.easy_notes 1 YQ$jh5#4.z1.W2#3.f4.j4.l2.o2\
.r5.X6!lN!WQ(C/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.Sim.extEm._proof_3 1 YA$_n1#0$f7.s1.z1.v8.x8!\
r9!WA(8/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.Sim.notes._proof_1 1 d1&zE/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.Sim.public_len 1 x8&by7.m1$le1#2.j4(2!z3._2!v\
8(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.Sim.test_legal 3 YJ$id4.u4(1/nY1$jh5.p5.~4.X5\
.ng1.dd1.xe1.gg1.ig1.p5,c5H^._7!ai1!or1(C/xH$_n1#A$f7.bW2.jX1.jo1.~b2!tc2!kd2(8/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.allot._proof_1 2 gH&mF.iB.o9!WC.o2!_B.n6.y7.~\
7.z1.X2!WB!eH(C/3&lF.~2.r4.k8!k5.g2!c4.o2!iH(8/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.assemblyStep 1 sL$rB$2.oH.gJ.sH.lJ.yH.WI!iL(8/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.balance_box 4 pN$q6.tL$Ym3.p8.r8#2.rL(4(2/s6$\
rB$2.uS.sQ.wS.hR.qR.qF!lT(8/f2$q6.cV$Ym3.nP.pP#5.aV(4(2/J&gg9$w1.hI$2$XC.~P.hI,WSH^(5!_W1.eQ!uW1.\
uP.uR!jU(7/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.balance_pid 9 cR$rB$2.gP.qN.jP.WO.xO.Y3!YQ(8/\
d5$r3.aF#0(2/I!vW1/v1$q6.aF#0(2/8!zY1/kI$q6.up1$baC.vm1.xm1#5.sp1(4(2/o1$rB$2.hs1.wn1.js1.co1.rZ1\
.Y3!~s1(8/B&Yr9$w1._a1$2$XC.Xm1._a1,kNH^(5!zr1.mn1.ho1!ft1.Wn1!tr1(7/a3&Xr9.tZ1.m3!md1$w1.R$2$XC.\
i4.R$u5$2$F,RH#1#0(3$m8,~3H,X4H.xN,d4H#1#0(6$B$2,ZJH$u5,cJH$F$y1#4#0(1$f7(3$ZX1$nB$y1,hJH$a9,RH,n\
JH$op9#5#4#3#0(4(3(3$f7(2,zJH,WKH(5(3,kNH(5^(5.lN!pR.Z3$u5$2.m1.q1$w2$2$WG$a1$2$1$2.nK.nL.u2(6(3.\
Y3(5!zS.YK!WS.b8.lE.oE!ZG!fR!dZ1!qw1(I/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.bitEquiv._proof_1 1 q4&q3.a1.Y1!y2.t1!j4(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.bit_slot 6 w8&ul2.q3.Z5.e4.g4!Z8(5/M$ad9.Z5.g\
4#9;f9D#1(5/k3$da1.cA.fA#1$y1.lA.hB(6/k1$uQ.cA.fA#1$y1.lA.hB(6/m2$qp9#C.rF.wF#1(4/c1$rp9.uA.sF.wF\
;YIE(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.checkSorted_iff 1 pK$iqB.t7.lK.qF.W9(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.digits_weight 2 yG$_n1#6$f7.Z2.i7.zF.~F!bG!wG\
(8/D&co8.yA.rC!eD.x6!uB.qA!dH(7/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.easy_letters 2 zE$av4.YB.r9.WA.lB;lEB.uB.dD#2\
(8/eT$Y1.WT.wT!jU!bi1(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.fast_plan 1 eA&Yl7.w4.W6!l6.N!v5.X2.~3!bA(8/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.fast_site 1 j9&nF.d8.k5!v8._7!k8.c2!Z8(7/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.fast_state 1 jH&tY1.q3.a7!c9.b2.t2.W4.k4.u6!h\
H(9/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.index._proof_1 1 d1&zE/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.index._proof_2 1 X3&oX2.K.w1!~2.s1$eN.K.r1(2(\
5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.normal_count 1 g6$pp9#4(1/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.pair_index 2 m9&n2.y8.t4#0(3/j3$ll3$y1.W7.z6.\
Y7.v9$lj7.f2.w6(2(6/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.pair_rev 5 X8&zW5.k2.b2#0.c3#1.j3$dI.b2.i3(2(\
7/1&yW5.f2.j3!i4.k2!X8(5/x5&bX1.rC.a4#0.wC!wD(5/2&n2.rC.a4#0(3/n2$gj2.b2.aF#2!pG(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.pair_rev_index 1 d3!W3/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.partnerIndex._proof_1 1 d2$sj7.j1#2#1!X2(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.permitted_iff 14 o9$r3.W6#0(2/E$rB$2.W6$Y5.Z6\
$kd1.e6.e1!o9(8/WE&pF.tE.fL!qN(3/r6&oF.dF.dM.wE!oF.o6!aE.c6!sU(8/h5&rF.YV.u9$_K.XV.t9#0(3(3/n3$q6\
.W6#0(2/B&sF.g6!td1.lc1(3/o5!nj1/X4$ro2.T.xk1.sn1(3/S$ro2.l1.xC.po1(3/x6$ro2.l1.sC.lv1(3/S$ro2.W5\
.wI.iw1(3/9$ro2.T.xk1.sw1(3/K$ro2.l1.xC.hx1(3/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.planCodec._proof_1 1 c1$rh5.5(1/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.pos_ext 1 g5$x6$y1.o3$aD!Z5(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.prev._proof_1 4 r3&pX2.V#2!p3.v1.u1!W3.l3(7/V\
$fl2.V#2!p3(3/G&yM/1&jN.v1.r1!c4#2!d5(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.requests_le 1 i7&Zl7.9.s1!k2._2$le1#0.c4(2!p3\
.g1!f7(8/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.seat_card 1 Z6&nF.z3.r2!m5.d4!a5.i1!W5(7/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.site_neighbor 2 XC$r3.v9!vB(2/y3$q6.v9$ns4.Z3\
.y7#3!wF(4(2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.slot_val 1 z7&ul2.x2.z3.x3.X4!y7(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.sorter_quick 5 qT$rB#M.fP.uQ.qP._Q.bP.dP!gT(8\
/g4$x6#N.fV.eM$da1.bV.qM#0#N.eM.cM(6(4/M$Yn3#N#H.eM.cM#0(5/R$x6#N.fV.cM$uQ.bV.qM#0#N.eM.cM(6(4/t2\
$rB#M.ca1.eP.ja1.pP.bP.dP!bc1(8/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.sum_letters 2 pN$cv7.n2$2.i3$XC.qL(5/s1&cy7.r\
L.nK.ZL!pN.e4.o5!eP.Y2!~J(9/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.testBit_hi 2 W3&zE/4$as2.c1.v1!a3#2(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.test_pass 1 ke1$_n1#6$f7.~O.cI.mc1.oc1!kd1!ie\
1(8/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.test_slot_zero 2 nA$gj2.Z5.b6.t6!mA(4/e1!hA/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.transport 1 x6&lf3.i2.Z4!r4.a2.u2!u3!u6(7/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.val_eq_one_add 9 lK&Yr4.yJ.hG!jK.qF.vF$ss2$0.\
sA.pF.uF(4.mF(7/1&Xr4.zE.mF.rJ.tJ!gI.hG!lK(7/b9$rB$2._F.jP.XG.nP.u2.y2!jT(8/y1&cr4.nS.gS.jQ!XU.kU\
.gQ!kV.hG!xT.mF.mR!tR!tU.WP!XS(F/c3&br4.yW1!rY1(2/K&ar4.zW1!yY1(2/C&Zr4.WP.oQ.fW1!pW1!uZ1.mF.hG.j\
Q!qV(9/v3&dD.vc1.dd1!hd1.zc1!od1.sd1(6/D&Wr4.X4.t8!gA.j3._6!u7.ta1.qb1!~b1.xC!bD!hc1$w1.r1$0$x2.X\
8.r1$M$0$0$0,hFH$u5$0$F,r1H#0,fb1H(3$qL,q1H#0,fb1H(3,sLH,jOH(5$E$0$0$0,~4H$G$0,yLH$a1$0$1$0,gMH,w\
5H$y6,q1H#0(2(6(3$n8$0,tAH$_q9#5#3#2$y6,q1H#0(2(4(3(6(6^(5.pM!ea1!wd1.cB!qK!Wa1(J/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.verifier_count 3 jW1$r3.vS#1(2/~1$r3.b6$k2.b6\
.sg1.yg1#0(4(2/y7$nQ.Zc1$m~1.~3(1(2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.verifier_fast 17 ~L$ct1$2.vL$md1$2.sK(2.wK$_r\
1$zy1(6/F&iG$Y6$2.vL$md1$2.sK(2.wK(4!~L.fJ!YK(4/f2&hG$Y6$2$xV$wO.yN(4!hO.fJ!bN(4/2&fm4$Y6$2$xV$wO\
$u5$2.hB.kB.jD$cZ1$2.mD.oD.oF.qF,i5H^(5(5(4._F!_G!xO(4/v5&Yo1.uT!rU.qT!jU(4/N&hG$Y6$2$xV$wO.yN(4!\
hO.qT!eV(4/2&fm4$Y6$2$xV$wO$cZ1$2.xP.zP.zR.~R,i5H^(5(4.eS!_S!mV(4/f1&hG$Y6$2$xV$wO.yN(4!hO$Y6$2$x\
V$wO$cZ1$2.xP.zP.zR.~R,i5H^(5(4!cW1(4/2&fm4$Y6$2$xV$wO$u5$2.hB.kB.jD$cZ1$2.mD.oD.oF.qF,i5H^(5(5(4\
$Y6$2$xV$wO$cZ1$2.mD.oD.oF.qF,i5H^(5(4!nP!zW1(4/pM&oq6.bk1$jm2.hk1.nk1.bl1.dl1.hl1(7/s3$_n1#5$f7.\
b2.zb1.ev1.zv1!ow1!dx1(8/s4&pq6.bk1$jm2.a~1.mA#0.cq1!~_1(7/W1$_n1#5$f7.cq1.zb1.gy1.zv1!~W2!dx1(8/\
d1$_n1#5$f7.iq1.zb1.bX2.zv1!dY2!dx1(8/J!xY2/W3$_n1#5$f7.Zr1.zb1.~a2.zv1!yb2!dx1(8/N!rc2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.weight_abs 1 gD&al7$X1$2$u1.r3(3$_E.r3.uA!fB(\
3.jA._8!qC$_K.Z9.r3!eD(3(6/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.width_le 2 k3&eG/s3$Y1.k1.X2!n3!a7(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.InBal.filter 2 f4!e4/v2$k2.e1.s1!d2!Y7(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.InBal.map 1 t8$k2.~2.h3!z3!s8(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Jobs.Faithful.read 1 eD!XD/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Jobs.Faithful.read_miss 3 b8$fpB#B#A#9#8#7#6#5#4#3\
#2#1(B/t1$bi1.y6#1#0(1(2/K!fA/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Jobs.fiber._proof_1 2 n7$oZ5#3#0(2/P$oZ5#3#0(2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Jobs.fiber._proof_2 1 _9;a9F/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Jobs.total._proof_2 1 f5$r3.n2!X5(2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.JointPairs.count_eq 1 q5&vl2.c5#0!k5.v3.f2.j4!z4!h\
5(8/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.JointPairs.realize 1 ep1&Wv3$f8$1$rc3.U#M(4#K#G.bp\
1(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Kit.Refines.value 2 Xd1&bl7.pD$n8$0.bF.cY1(3!pb1.w\
S.iI!uX1.YY1!sb1.vH!~c1(A/9&Xd2.p8.tF!dO.tD!ad1(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Knit.Proj.bal_of 1 mE$Y1.hB.fD!yD!lE(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Knit.Proj.bijective_cfg 1 y5!x5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Knit.Proj.cost_map 1 e5$up9#7#6#5#4#3#1(6/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Knit.Proj.equiv_fiber 3 zI$i5.n4.~A.c4!nB!yI(5/4$i\
5.r3.x4.c4!i6!XJ(5/c9#4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Knit.Proj.mass_map 1 Y6$vp9#8#7#6#5#4#1(6/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Knit.Proj.valid_iff 1 p6$wp9#8#7#6#5#4#1(6/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Knit.Valid.inj 1 x5!o5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Knit.Valid.nonempty 1 l9&zXA.k5.v3!b6!i9(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Knit.Valid.terms 2 kP$Y1.gE.eF!tF!jP(4/0&ZF.nC.eE!\
zE!kP(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Knit.card_le_mass 3 m3&Wu2/w6&Yv3.g5.n8#0$a1$1$1$1\
$_C$1$1$WW2$1$~~1(2(3#5.~6(6!dA.a7!X9(7/1&Xv3.m4.g5!v6._4!iA(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Knit.existsUnique_valid 1 eO!dO/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Knit.terms_bind 1 dJ&Y1.i9.bA!XJ(3/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.LocalRule.Small.mono 1 e2&zE/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.LocalRule.card_states 2 p8&oS.o6.x5!i7.r2!o8(5/3&c\
l7.W1.r2!q3.c2.x3!v4!r8(7/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Loom.CutParams.lift_neat 3 lc1$Y1.~W1.wZ1!na1!kc1(\
4/WT!eZ2/3$z~8#a1.ov1#V#H#N!pZ2(6/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Loom.CutParams.soup._proof_2 1 u1$~n1#2(1/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Loom.CutParams.soup_valid_iff 2 bL$_b1$2$S.X8(3/Y4\
$i3.Z8.Y6!WP(3/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Loom.CutParams.sparse_result 1 fm2$s_8#N.us1#L.fk2\
.jk2#D(6/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Loom.CutParams.sparsity_le 9 tF$~n1#H(1/vI&qy2.uM.\
yV!XW1.oW1!vW1.YO!iY1.WM(8/qL$qpB.Ym1.ir1.lr1#1#D(5/kN&uy2.Xc2.c_1!Zi2.ge2.ac2(5/2&ty2.cZ2.Xc2.~x\
1!yd2._X2.ZZ2!xb2.c_1.zx1!sl2(A/J&sy2.km1!yn1.qm1.tm1.vm1.xm1!hm2(7/s8$_p9#M#L#J(3/V&vy2.km1!Xn2$\
Wi5.co2$m1.go2%0$i2.go2$Xg2.co2.co2$2^.co2$u2$2$zD$2$dB(2(2^(3(2(3(2!av2.qm1!Zt2.tm1.vm1.xm1(9/N&\
ry2.zZ1.qa1.WP#0.pZ1.wd1!_e1.bg1.Xa1.ba1!si1.~i1!lj1.wa1!vw2.Zf1!of1!fw2(I/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Loom.money_le_iff 11 j3.mE/Z3.mE/j1&fH.e6.h2!u7(3/\
WU._u1/r1.mv1/N&nf3.iU.rQ.kU.yQ#1!Xc1!td1(7/f4.yq1/p1&of3.iU.uR.kU.~R#0!vi1!Xk1(7/g7&qf3.~R!qr1.q\
n1(3/9&pf3.zn1.uR!zq1.~R!tr1(5/W4&rf3.zn1.rQ!~u1.yQ!nv1(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Loom.money_sparse 7 gH$~n1#7(1/J&bv3$Wi5.g8$m1.aA%\
0$i2.aA$Xg2.g8.kJ.g8,qCH^(3(2(3(2!kH.c9.n9!dB!mG.w6(7/d3&XY2.oK!XL.wK!aL.vJ!iK(6/4&w3.~5.x5!gL(3/\
f3!iO/r7&av3.mR.hU!mU.sS!WW1(5/3&Zv3.ZP.Y3!~P.lM!rO.k3!jW1.X2!kL(9/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Loom.sum_key_load_le 1 yC&ld4.q7.e7!x8.~2.f5!lC.a2\
.o2!q4!n8!_B(B/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Loom.sum_money 2 bJ$q6.bB$fO.ZB#0(2(2/s4$r3.bB#0(2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Loom.sum_ticket 10 iA$_k2.J#0(2/9&mZ1.l6$_E.k6.Y9!\
jA(3.v6(3/b4&_W5.l6.v6!sA(3/hT$rB$2.wg1.ZZ1.Xh1.cZ1.pZ1.rd1!Wi1(8/k2&YX5.hd1#7!sk1$X1$2$u1.fZ1(3.\
_i1!yj1(6/x2&XX5.Zl1.~k1!bn1$u5$2.ZZ1.cZ1$m1$2%1$ld1%1(1(3.rd1(5#7.ll1!vl1.ud1!nn1!mm1$X1$2$u1.fZ\
1(3.hd1!tk1(D/k3$rB$2.xp1.ZZ1.Yq1.cZ1#7.rd1!zq1(8/~1&f3.vo1#7!Xt1$X1$2$u1.fZ1(3._i1!yj1(6/b1&WX5.\
YO$X1$2$u1.iR(3.yI!au1.tP(5/2&~W5.aO.tP.yI#0.YO.oI!fu1(7/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Low.add_carry 1 uI$sh5#S#3#Q.sD.wD.dD.bE!aI#D!tI(A/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Low.const 1 e5$mM._3.d4$_w2.z2$y1.a4.X5(4(3/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Low.mul 2 kM&Wi5#B(1/D$sh5#L#3#J.eD.gD._C.nD!lM#9!\
xM(A/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Low.prod 3 xD$zo7#D$2#4#5$YY2.u9.m9#3(8/b5$xd2#C.d\
8#4#3(4/Z2$ps3#E._J#5#1#6#0(6/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Low.sum 3 qD$xs3#D$2#4#5$XC.m9.e9#3(8/Z5$xd2#C.X8#\
4#3(4/Z2$ps3#E.rJ#5#1#6#0(6/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.Disk.closed 5 r9.oA/m1.q9/q1$ue2.f7#4(2/I$Y1._\
2.w3!m4!jD(4/o2$ue2.Z5#1(2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.Euler.Net.A._proof_1 1 l8&Xi5.q7.s5!W8.m7.p5!z\
7(6/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.Euler.Net.A._proof_2 1 Y4$rY6$h1.f3.r2.y1$r~9.\
r2(1(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.Euler.Net.B._proof_2 2 pG!oG/6&tF.vB.r6!pG(3/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.Euler.Net.B_surjective 3 mL$bH$h1$h1.f8.a7$gG$\
gG.m8.s8.y8.Z9.w2(B/uC$uX1$h1.xX1.gV.iV.~F(5/a1&uY1$w1#8$h1$~Z1.xD#8$u5$h1$F#9#1#0(3$s4$F#9#1#0(3\
(1#2#0(1,aVH(5^(5.bV!rY1.mM.hM!qT.s5!YZ1!iY1.cG.rI!sL!hT(D/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.Euler.Net.C._proof_1 1 a8&dy7.k7.c6!w7.g7.a6!t\
7(6/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.Euler.Net.C._proof_2 1 _7!r7/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.Euler.Net.D_injective 5 bP$bH$h1$h1.f2.z5$gG$g\
G.w6.d8.f8.u8.n5(B/3!eP/dX1$zh5.ei1(1/r7&xy2.WX2.~_1!~X2.Yy1!s~1.y~1!nX2.jy1!hW2(9/6&wy2.xo1#4.kn\
1.zq1!sr1._r1!os1!hY2(8/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.Euler.Net.boundarySum 3 t8.m9/i1.s8/T&dr4$bt2$\
h1$pk1$h1$lW1$h1$pO$h1$Zf1$h1$~Z1(2(2(2(2$xm1$h1$lW1$h1$pO$h1$Zf1$h1$~Z1(2(2(2(2.v4(4.j3!m5.i2!g5\
!XB(6/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.Euler.Net.criterion 2 gm1$cB.fQ.uh1.fQ&Yi5,mFH\
,hW1H#0,oFH,ph1H;rj1H(6^.uh1&Zi5,vPH,oFH,ph1H,cQH#0;rj1H(6^(4/4$i5.eP.fQ.xF#0!km1(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.Euler.Net.cross 1 p6&uX2.v4.x4!o6.Y5!Y6(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.Euler.Net.finrank_A 12 xI$zh5.hH(1/jF&uF.bV.hQ\
!cX1!dY1(4/l1&wF.lY1!pZ1.iY1!YZ1(4/b5!_e1/z1&xF.xc1.~O!jd1.Xc1.yO!rc1!wg1(7/8$x1$F.r9.zF.~F(3$F,w\
CF#3#2(3$Zu5.r9.uA#3#2(4!bh1(4/o4#0/bI&zF.u_1.Wy1!uX2.xx1!yW2.b_1!dW2(7/Z4&~F.s_1!_a2.iZ2!ta2(4/l\
1&WG.s_1.ey1!zc2.iZ2!tc2(5/2&_F.u_1.ky1!pZ2.YY2!rd2(5/W2&Y1.l5.q5!nf2(3/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.Euler.Net.finrank_C 1 vI&vY1.~E.WC!xF.ZC.zB!vE\
!tI(7/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.Euler.Net.finrank_restrict 1 XJ&gp3.qD.uG!uI.e\
H!tH.nD!vF(7/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.Euler.Net.flow_deriv 2 lB&do8._7.m8$w1$vT$h1$~\
Z1.k4.o8(5!m9!kB(5/x5&eo8.fE.oE.mE!aH(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.Euler.Net.follows_iff 8 hC!gC/l7$rB$h1.mI.wG.u\
I.eH.xD.WE!mJ(8/7$r3.iH!xJ(2/7$Y1.XF.jF!~F!gK(4/p9$r3.ZT#0(2/c2!YW1/3$Wc4.yR(1/cA&tF.qd1.kc1!ig1(\
3/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.Euler.Net.integrate 6 ZZ1&vn1$m_3$f~4.dN$ov2.d\
N$lB$h1$h1#D#0(1$B,eNH,ZX1H#3#0(4(4^.tX1(4(1.sU!WZ1.dX1.ZU!zX1!qY1(7/ZJ$th5#O#N#M#I#H#2#1(7/P&wn1\
.Wl1.xn1.ao1!fr1.jo1!ds1.tl1.Zl1.ql1!rr1#G.ml1(C/ZB&xn1.vu1.cz1.pu1.yu1#0#G.ml1(7/j8&yn1.ue2.ml1#\
G!_e2(4/mB&zn1.Zo2.uV.dm2!gg1.fm2#H.gx1!mB.yk2!cn2.zh2!xo2(C/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.Euler.Net.integrated_area 10 XC&qX2.rA.z6!yA.c\
9!qB.~6(6/dH&rX2#1#0(2/v7$th5#F#E#D#8#7#3#2(7/Z1&tX2.jb1.XV!Zc1.ZV.sV(5/u3&sX2.ZV.jb1.sV.XV!dc1.r\
T!pb1.pT.~W1.YX1!ca1!ab1(C/p2.gj1/X1.pi1/Y7&vX2.so1.zp1#0.sl1!rq1(5/3&uX2.mm1$w1.nk1$h1$~Z1.tk1.n\
k1#3$k_3#E#D#C#0(4(1^(5!kn1.sl1!xq1(5/4&Xa1.gC.sF!~G.sC!Xr1(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.Euler.Net.mem_C 3 dB$q6.x8$qF.XC#0(2(2/5$kA.~7\
!eB(2/Y6&qa2.YG.jD!fH(3/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.Euler.Net.nodup 1 d1$wv3.B#1.J!c1(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.Euler.Net.totalFormula 1 q7$ry1$h1#8$vT#7.g2$~\
Z1.s6(7/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.Euler.Runs.Ordered.each 10 g9&Y1.n4.Z8!f9(3/Z2\
$ig1#C#3.Y6.f6#0(5/9$wJ.p4.Y4$i3.p4.Y4!oB(3(3/~D&fo8.uG!iP._F!lM.qG.wG!~N(7/gC$jW1.mU.sU.eV.ta1#1\
$d_1.rQ#3(2(6/N&go8.~R.qT!iZ1.cR.XT!bW1.xR!bY1.XS!lc1(A/d2!Yf1/b5$Ye7#J#J#2#A#A#1.uR#0(8/j1!sl1/E\
&ho8$w1#G$1$e8._g1#G$M$1$1$1,eDH#7,Xe1H#0(2#7,Xe1H$l_3#H#G#F#D$q2,gf1H#H,jf1H,qf1H,vf1H#0(6(5(2(6\
^(5$w1#G$1$e8._g1#G$M$1$1$1,eDH#7#5#0(2#7,Xe1H$l_3#H#G#F#D#0(5(2(6^(5#0.wk1$w1#G$1$e8._g1.ff1(5!W\
l1!vl1$w1#G$1$e8._g1#G#7,Xe1H$l_3#H#G#F#D$q2$XY3#H#H(2#H,jf1H$mX2$XY3#H#H(2#H#H,pf1H(4,vf1H#0(6(5\
(2^(5!lk1.zh1!lj1(B/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.Euler.Runs.invariant 3 X7$r3.a6#0(2/K#0/0#3#1!\
s7(2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.Euler.Runs.next_le 3 pS$r3.qR#8(2/J!bT/r3!sW1/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.Euler.Runs.root_next 1 e4$r3.d3#0(2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.Euler.Runs.unique 4 _N&~k4.tN#1.qN#3(4/p4&kb4.\
iS.dS#0(3/X6$jW1.ZM.eT.uX1.iX1!mY1#4(6/o4&e_8.tN.wa1#0.qN.nZ1#3!bd1(7/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.Euler.Runs.valid 3 YG$r3.ZB#0(2/F&hg9.fC.YE!mG\
.qD!aG(5/l5$Y1.eJ.dJ$cJ.yI.dJ!tK(3!rL(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.Euler.area_formula 2 hG&ar9.XF.ZF.cF!gG.fF!YG(\
6/3&Zr9.tB.xB.~B!nD.Z9.j9!jG(7/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.Euler.linear_potential 3 fM&wl2.YF.cF.hF!uL(4/\
u7&xl2.cO#2.ZO._O$w1.~C$h1$~Z1.WO.WP(5!sQ!WU(7/b8&yl2.ib1.iQ#0.oV.ZW1!cb1.pW1.wV._V!Yc1!jY1(B/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.Flow.boundary_sum 1 k9!b9/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.Minor.contraction 12 dK.YO/lj2&Wj6.kW3!f1.x~2!\
nX3(4/xI.kr3/i1.oq3/bC&ig9.s~3.YW4!~X4.q~3.wW4!WX4.~~3!bY4!tX4(9/n7$jW1#i1.ge4.ne4.je4!kf4!tf4(6/\
s1&~F.rb4!jg4.pb4!vf4(4/Xe1#E#9#2#0(3/4#E#8#2#0(3/0$zZ1$h1$h1$lB$h1$h1.zo5.Xp5(4.go5!np5!sp5(6/F&\
kg9.gd5.~f5!cq5.~c5.xl5!pm5!Xq5(7/5&jg9.lX5.dZ5!pZ5!rY5.ua5!pb5.dW5!gq5(8/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.Minor.length_bound 3 w7!n7/WU&cr9$w1#A$1$e8#8#\
A$E$1$1$1,z2H,lFH$uv3#B#8#0(1(2(6^(5.~N#1.fJ.sJ!YK.fC.lF!bJ.uF!_O.iK.jP!sL.XQ#3!oQ._L!vM!rN!xR(L/\
P&br9,uFE.q2!_7.o3#1!qc1(6/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.Panel.flip_root 1 x3$r3.v2$d_1.b1#0(2(2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.Panel.rename 2 dC$x1$F#9.~9.f7(3.h7$Zb4#9#8#6#\
1.f7(5!fB(4/d5$zZ1#7$vT$lB#7$vT.sF.yF(4.wD!dH!kH(6/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.Panel.sparse 1 ZF$r3.oB!xE(2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.abs_partition_le 2 bE&hG$Y6$2.o7.x7._C(4!jD._A\
!aC(4/t9&er4$X1$2$u1.cG(3$X1$2$u1.cK(3$_E.cG.cK!vK(3$X1$2$u1._K(3$_E.cK._K!hL(3$X1$2$u1.cM(3$_K._\
K.cM!sN(3.X7.eG!wG!tI.k3!WN.d5.d8!o8!iF(H/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.add_wedge 2 o4$tl5.~1.d2.a2(3/4$tl5.i2.n2.k2(3/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.area_append 2 o4&XG.f2.Y1.l2!b4(4/dC&YG.a1.h5.\
v5.z5.~5(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.area_append_closed 1 k7&wY1.a2.i2.k2.j3!p3.u4!\
o6$ef3$w2$ov2$b_9$h1$h1$fW4$fW4(4.b1(3.b1(2!a6!W6(A/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.area_cons_closed 2 X7&ey7.y5!l6.s4!Y6.z1(5/9&q\
a2.x1.z1!Y7(3/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.area_cons_zero 1 j3&yw1.o2!Y3.Z1(3/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.area_map_ite_filter 6 XF$iP.c8.e8#0(3/8!XF/s3$\
YX1.c8.e8#0(3/A$fO.zD!XJ(2/7&jo8.sG!hH.cB!eH.y5.jA!lJ(7/4&io8.p6.w7#0.y4.X7!p7.k4!tJ(8/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.area_map_neg 2 l9&f_8.o6.g3#0.b7.m5!i8$ef3.z5$\
w2$ov2.J.l5(3(2!_7.u6!w7(A/7&nf4.~2.g3.a4!m9(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.area_reverse 2 oG&er9.fC.f8!wD.g6(4/5&dr9.t4.g\
6#0.v4!X8._2.f8!z8.m3.r5!b6!qG(C/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.area_singleton 1 c3&sO.m2!y2(2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.card_range_le_cross_add_one 1 q8&_n1.x2!Y5.o1!\
h3.X2(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.exists_routing 47 fA$ydB.u1.d4.n8(3/z5$jq7$vT$\
h1.tD.gD(4/_Y1$wv3.tk1.Wo1.oo1!bp1(4/~4$i3.mp1.op1!_t1(3/v6$uP.Zy1.ox1.cy1.my1.jz1.iz1!z_1#1(8/a1\
$uP.Zy1.ox1.cy1.my1.jz1.zy1!YW2#1(8/bA&md4$bt2$h1$_l5.wA$f~4.nx1$h1#1#6(4(4#0.Xd2!dg2$bt2$h1.zs6.\
tP.he2(4.dd2!_e2!ue2.WZ2!lb2(A/~B$uP.yn2.hn2.~n2.fo2.np2.Zq2!es2#2(8/F$uP.yn2.hn2.~n2.fo2.sp2.f2!\
us2#2(8/B&nd4.bq2.eq2.zp2!ct2.up2!xs2.pp2!hs2(8/X6$uP.Zu2.ot2.cu2.mu2.cx2.Yv2!cz2#2(8/D$uP.Zu2.ot\
2.cu2.mu2.hx2.l3!qz2#2(8/C$uP.Zu2.ot2.cu2.mu2.mx2.gv2!X_2#2(8/5&od4.ex2.jx2.ox2!f_2.dv2!tz2.iv2!a\
_2.av2!fz2(A/a7$uP.zY3.XX3.WZ3.fZ3.va3.sZ3!ib3#2(8/gA$uP.xh3.gh3._h3.ei3.lk3.xi3!tl3#4(8/a1&pd4.v\
j3.Yt2!fk3.nk3.Xj3.tk3!zm3.cm3!km3!tm3.zi3!wl3(C/z4$uP.qn3.Xe3.tn3.Xo3.cr3.br3!wr3#3(8/tA$uP.ky3.\
tw3.ny3.wy3.Z_3.k~3!oW4#1(8/9&qd4.m~3.Yz3.yx3!_W4.b_3!rW4(6/j1$uQ.ZX4.bX4#4$h1.dX4.bB(6/d1$uP.ky3\
.tw3.ny3.wy3.l_3.wY4!oZ4#1(8/5&qd4.yY4._y3.Zy3!wZ4.n_3!rZ4(6/n1$uQ.~Z4.Xa4#3$h1.Za4.bB(6/m5&rd4.z\
e4.vf4!Zg4.ud4.yd4!kf4!sg4(7/iB$Y7.kn4.ap4&sd4.gn4.xi4!ar4.~i4(4&sd4.Wp4.~i4!_r4.xi4(4(4/t7&td4$w\
1$vT$h1.bv4.tD$vT$d1$h1$h1$h1,Xv4H$q2,xh3H,gh3H,_h3H,ei3H#A$q2,gi3H,~e3H,li3H,si3H,ui3H$lB#Y1$vT#\
1#0(4(6(1#3(6$q2,xh3H,gh3H,_h3H,ei3H#A$lB#Y1$vT#1#0(4(1#3(6(6^(5.jw4$w1$vT$h1$~Z1.tD.ow4(5!xy4!Y_\
4.vu4!py4(7/X4&ud4.mW5!jX5.oW5!wX5(4/a2&vd4.mW5.yY5.WZ5!pZ5.oW5!zZ5(6/_8&rX2#1#0(2/l6$qM$h1.vA.~o\
5.Yp5!op5(5/V$qM$h1.vA.fq5.hp5!rq5(5/2&is2.nm5!wq5(2/i2&wd4._o5.bq5.do5!vs5.Yp5.dr5.fr5!et5(8/V&w\
d4.eq5.do5.bq5!_t5.hp5.fr5.dr5!eu5(8/v4&xd4.do5.bq5.dr5.fr5(4/g6$ry1$h1#b1$vT#V.sD$~Z1.YZ6(7/w1.~\
b6/X1.eb6/f6$zZ1$h1$h1.~g6.eh6!mi6!qi6(6/e1$zZ1$h1$h1.~g6.Wj6!vj6!zj6(6/bN&_d4$u5$h1.dY7.fY7.qb7.\
hc2(5.mx6.iY7.mY7!zY7.zx6.Wy6!oZ7.rx6.ux6!~a7(B/y1&We4.ux6.sa7!va7!~c7.mx6.rx6(6/7&~d4$u5$h1.dY7.\
fY7.qb7.hc2(5!vb7.mx6.rx6.ux6!Xd7(6/X1&Xa1.Zq6$w1._k6$h1$~Z1.ns6._k6$u5$h1#Z1$q2,Wl6H,_k6H,Zl6H,g\
l6H#T#0(6(1$s4#Z1$q2,Wl6H,_k6H,Zl6H,gl6H#T#0(6(1(1#3$q2,Wl6H,_k6H,Zl6H,gl6H#T#0(6(1,hc2H(5^(5!kt6\
.jr6!ge7(5/4&zd4.ll6.jk6!pm6.Xn6.Z~5!to6!ke7(7/3&yd4.mz5.o_5!~~5.uZ6!kZ6.uz5!oe7(7/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.join_inner 1 tE$~p9#E#D#C#B#A#9#8#7#6#5#1#0(C/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.mem_arcs._simp_1 1 h3$WqB#5#4#3#2#1#0(6/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.sum_boundary_eq 1 ZF$x6#9$w1.p1#9.n3.Z9#5(5$bt\
2#9.c8.eE.c4(4$km8.p1#9.X9.n3#5#6#2(7(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.sum_map_ite_filter 4 nD$iP.YA.aA#0(3/8!nD/n3$Y\
X1.YA.aA#0(3/A$fO.jC!iH(2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.wedge_add 2 i4$ng3.z1.Y2.b2(3/4$ng3.f2.h2.k2(3/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.wedge_flip 1 p7&zl2.G.p1.n1.k1.f1!j3.9!k2(8/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.wedge_self 1 a4&tf3.o2.t2(2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.NDigits.le 1 o5$cZ8.p3.s3(2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.NDigits.lt 1 m5$dZ8.k3.n3(2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Near.diag 4 mG!aG/R$ky3$0$_~1$0$g1(2$fB(3/6!nH/1!q\
H/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Near.of_abs 1 y5&qq6.n2.c5#2#1(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Near.omit_pos 2 wB$F$0.e3.u1(3$ZF$0$v4,u1H&kO#0(1(\
4^/sD$k6$F$0$Y6$0$nK$0$~K$0$4(2(2$W5.x6(4.x6(3$F$0$Y6$0$nK$0$~K$0$4(2(2$W5.x6(4$w2$0$jB$0.bO(2.x6\
(3(3._6$Yi1$0$W5$4.x6(4$F$0$Y6$0$nK$0$~K$0$4(2(2$W5.x6(4.x6(3&vY7,y6H,r6H,c6H,h6H#0,xGH;lGH,~GH;c\
HH,_CH;oDH;yBH(C^$F$0$Y6$0$nK$0$~K$0$4(2(2$W5.x6(4$w2$0$jB$0.bO(2.x6(3(3&wY7,y6H,r6H,c6H,h6H#0,xG\
H;lGH,~GH;cHH,_CH;oDH;yBH(C^(6/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Near.refl 1 d4&ZG$Y6$0$t8$W5.w1(4!u3.b1!g3(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Near.sum_budget 1 f7&Xv5.W3.j6!r6$X1$0$p2.y4(3.~4.\
S!e7!x6(8/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Near.trans 2 t7&zs1.k5.m5(2/X6&oa4$Y6$0$t8$W5$d1$0\
$0$0.S$d1$0$0$0.S#8#7(6$E$0$0$0.f1.s1$n8$0$wH#3(3(6(6(4#A#2$Y6$0$t8$W5$d1$0$0$0.S$d1$0$0$0.S#7#6(\
6$E$0$0$0.f1.s1$n8$0$wH#1(3(6(6(4#9#0.mC!cD(8/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Near.trans_budget 1 u7&sd8.u4.a1!r7.W1!Y7(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.Allowed.split 2 y5&Z1$lc9.k5(1#7!x5#2!g5(5/b\
6$Y7.v7.Y8.u7$j8,q5H&Xe4#9#F#1#4#0<0Q#0<1Q<0Q(6(2^.X8$j8,q5H&Ye4#9#F#1#3#0<1Q<1Q#0<1Q<0Q(6(2^(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.Decoder.finish 12 yF&zE/7&cT.zD.mD!uE.~D!ZG(\
5/x2$so2$pv2#1.lG(3/v3$Y1$F.xK.qL$Xv1.xK.xK.xK.gL.vL.tK(6(3$F.xK.oL.vL(3$se2.jJ.oL.vL.tK(4!tM(4/n\
1&rq6.kK.pN#6#M!~N.uK!fN.wJ!ZN(9/t4&sq6.pO.vR#6.nO!cQ#N!eS.jO!eP(9/kc1&tq6.ok1.nl1!Wm1.pn1!Xo1!nZ\
2(6/k7&uq6.rf2.ng2#F#V!wg2.nf2!eg2(7/y9&Xd6/k1&vq6.fi2.zi2.xi2!js2.ui2!sm2(6/3&WE.gc2.he2!ah2.fg1\
!ns2(5/2&WE.nj1.na2!Yb2.fg1!qs2(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.Decoder.fork 16 pZ1&zE/x3&yY7#c1#e1(2/4&xY7.\
ZY1.zS.rW1!mY1.YU!md1.bU!kW1.dU!qV!yX1(B/0&bg1.WU.bU.dU!_U.YU!qd1(6/e4$so2$pv2#2.if1(3/u8$Y1$F.sm\
1.cp1$Xv1.sm1.sm1.sm1.~n1.up1.do1(6(3$F.sm1.ap1.up1(3$se2.rm1.ap1.up1.do1(4!qq1(4/da2&zY7.au3.lq3\
#A.st3.qq3#M.ir2!pu3.er3!zt3.sr3!gu3.xr3!dt3._q2!Yt3(G/l8&_Y7.cv3.qq3#L.Zw3.lq3#9.ir2!pu3.Xw3!Xy3\
.av3!yw3.lr2!yv3(E/c7&2.yd4.We4#O.vd4!le4(5/mD&2.jr4.nr4#E.gr4!Ws4(5/t5&~Y7/N&vq6.mt4.Zu4.Xu4!sy4\
.zt4!jv4(6/3&WE.Yo4.dq4!fs4.xh4!wy4(5/6&eZ1.Zk4.xh4!zy4._h4(4/1&vq6.bh4._h4.xh4!Zz4.mh4!xj4(6/3&W\
E.ra4.jc4!ue4$w1.ue1$2$XC.~a4.uf4(5!dz4(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.Decoder.leaf 10 sC.mC/Y2.pE/Yh1&zE/Y4&fl7#7#\
5(2/5&el7.hu1.zs1.ic1!wu1.kp1!W_1.np1.jq1!Zr1.bc1!Zu1!_r1.pp1!ss1(E/k2$so2$pv2#1.q_1(3/a2&gl7#B#9\
(2/u4$ub9.mQ.on1(2/I&hl7.bX1.mc2!rc2!xc2.on1!od2(6/J&_h5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.Fits.mono 1 g2&zE/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.Local.pair 1 t6!m6/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.Local.post 1 l4!e4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.Local.separable 3 u6&gr4.y3.j4.z2.x2!W6(5/Z1\
&as2.y3.j4.x2.z2!p7(5/3&fr4.W2.g3.i1.k1!_7.b1!a3.f1!a4(9/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.Network.Joint.disk 4 XS&aG.jJ.~K!hM.aK.lO!rP\
.vJ.wM!WO!_R(A/zD.yg1/g1._f1/Y1&bG.dS.YT.gT#0.iW1!WY1$m_3$nk2$ov2#8$Yq9#K#J#D(3(1.vY1(3(1!eb1.zU!\
WW1$m_3$Xv1.bY1.bY1.bY1.hY1.jY1$nk2$ov2#8$Xq9#K#J#E(3(1.oY1(3(6(1!za1.uS.XZ1!We1!fi1(G/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.Network.Joint.eval_graft 3 mt1&zY1.vl1!bs1.Y\
l1(3/nH&yY1.vw1.dx1.bX2!wZ2.Yc1.hw1!W_1.qf1.Wg1!xW2!~e2.Wf1!qt1(D/7&xY1$w1#E$2$XC.l6#E$w1,cKH$2$X\
C,vSH,cKH$E$2$2$2,kBI$u5$2$ff3#S#Q,h7H$nB,YKI,bKI#0(3$Xv1,b2I,m7I,b2I,W6I#B$nk2,l7I$el5$1$1#E#1(1\
(3#7(3(6(5$s4$ff3#S#Q,h7H$nB,YKI,bKI#0(3$Xv1,b2I,m7I,b2I,W6I#B$nk2,l7I$el5$1$1#E#1(1(3#7(3(6(5(1$\
uh5#S#Q$nB,YKI,bKI#0(3(3,hAI(5$u5$2$ff3#R#P,c8H$a9,YKI,bKI#0(3$nk2$pv2#E#1(1#A(3(5$s4$ff3#R#P,c8H\
$a9,YKI,bKI#0(3$nk2$pv2#E#1(1#A(3(5(1$uh5#R#P$a9,YKI,bKI#0(3(3,hAI(5(6^(5^(5.XU!pU.jD!lO.kA!df2(7/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.Network.Joint.good 2 zN$Y1.d7.x7!o8!yN(4/c2!\
ZQ/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.Network.Joint.graft._proof_5 18 hF#0/5!hF/7$\
r3.X8!nF(2/s1!lH/_2!kK/X1!mK/h2!yN/m3$r3.tP$ok2.XE#5#6(3(2/j1!xS/Y4#0/1!~W1/4$r3.YV!XX1(2/P!uF/j2\
!ja1/X1!la1/X2!nd1/Z2$ok2.j4#4#3(3/b1!xg1/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.Network.Joint.left_mem 5 j5$q6.p3$iu5#A.Y2#B\
.m2(4(2/C$kA.t2!r5(2/g2$__4.z5.l6#5!Z8(4/x7.vF/i3$bi1.vH#2#0(1(2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.Network.Joint.legal_iff 2 cP&2.YO.dO#2.WO!zO\
(5/U&2.gP.lP#1.eP!_P(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.Network.Joint.matches_iff 4 lC$r3.qA$ok2.i3#\
7#8(3(2/R$ok2.i3#7#6(3/yN$r3.xY1#1(2/O$kA.lY1!yb1(2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.Network.Joint.preconn 4 kD$r3.nB$ok2.g7#8#9(\
3(2/r3$uQ.mF.yG#0.dF.YH.hF(6/p7$ok2.g7#8#7(3/m1$uQ.mF.yG#0.zP.dQ.XQ(6/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.Network.Joint.right_mem 5 k5$q6.p3$qZ4#B.Y2#\
A.m2(4(2/C$kA.t2!s5(2/o1$__4.X1#3#4!i7(4/d7$bi1.~C#2#0(1(2/v3.eI/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.Network.eval_ofFn 1 ~E$dX1.rB.tA!ZC$k2.uA.iA\
!eB!_E(4(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.Network.to_piece 1 rA$qj8.f5#9$Wq9#E#D#9#8(4\
(3/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.Node.good 8 lN&o2.jD.s7!oL.o8!jL(5/jA.wY1/k1\
.yX1/r2$on1/I$jn1$1$e8$lQ$bf2(4/J$kA.Xa1!ad1(2/tE&hr4.gi1!fo1.kh1.ei1.wi1!fj1$ef3.so1.g8(2!Zr1.y5\
._j1!wr1!bo1!Wr1(D/Z1!at1/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.Node.mem_legs 2 xB$db9#0#2.Z1(3/g1$i3.~1.d1!\
_C(3/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.Polygon.Small.interval_span 12 ~B$rB.Z7.g8._\
9.u8.gA.w8.y8!mB(8/~2$rB.Z7.e9._9.i9.gA.w8.y8!yE(8/aU$rB$2.tg1.ah1.lh1.oh1.gh1.hN!ki1(8/U&_Y1.nW1\
.WW1!fa1$w1.sW1$2$XC.sY1.sW1$u5$2$F,sW1H,xa1H#0(3$m8,fUH,lX1H.je1,mY1H,xa1H#0(6,WW1H,ed1H(5^(5.fd\
1!nj1!yj1.jZ1!dj1(9/Y2&~Y1.nW1!vk1$w1.sW1$2$XC.sY1.sW1,ed1H^(5!Wm1.jZ1!wl1(6/5&l1.oO.YR!aS.kN!hm1\
(5/m4&WZ1.Zo1.do1.vn1.xn1!yq1.on1.sn1!up1(8/m2&zE/f6&XZ1#E#6#D#5.lu1!qw1.iu1!ow1.Zu1!Wv1(A/1&cT.a\
r1.Xs1!ss1.ir1!vz1(5/b3&ZZ1#E(1/9&YZ1.W~1.f_1.ks1!ZW2.j_1!eX2#B#E.b_1!r_1(A/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.Polygon.Small.sum_bound 3 _C&jl4/jD&gy7$X1$2\
$u1.WI(3$X1$2$u1.kO(3$_K.WI.kO!eQ(3.dF!hP$aJ.WI(1(6/7&fy7.v5.eF!zF.r3.v3!i5$X1$2$u1.ZF(3$a1$2$1$2\
$_C$2$1$mD$2$kD$2$_j1$2$dB(2(2(2(3.k4.cF(6!vH!gE.Y5!mQ(C/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.Polygon.Spot.child 20 uW1&ce4.sO.vO.jT!gV.WT\
.cU.fU!mU!~U!YV(A/4&be4.eW1.ZU!lW1.jT!uW1._V$lk1$1$hA.nN.jR.jR(5(7/A&ae4.jT.lT.dS!bX1.jP.ZU.oV!gT\
.sO.vO!gV.cU.fU!mU!YV!~U._V!WX1.eW1!xV!zW1.oQ(M/e1&zE/u7&de4#B#D#6.kO.oO!Yg1#7(7/3&Ze4.bP.gP.zS!d\
Q.oQ!YR.dS!eX1.pR.rN!hg1$lk1$1$hA.nN.nQ.nR(5(C/v5$r_2$2$~r1$WB$he2.ni1.aj1(6/t2&mG.Wn1!~o1.ni1._m\
1$YU$2$xV$wO.ni1(4$zV$2$wO$WB$_r1.ni1(5(6/u1&qG/B&ee4._m1.Zp1!jp1.cj1.Wn1!em1.vh1!Yr1!Wp1(9/qC&he\
4.ew1.Xx1.pw1.hx1(4/9&ge4.ew1.Xx1.pw1.hx1.sx1.yx1.cy1.iy1!ZY2(9/Z9&je4.oZ2.wZ2.gb2#E!ah2._Z2#0.sZ\
2#1.lZ2(A/1&ie4.oY2.lZ2.oZ2.sZ2.wZ2._Z2!Yb2._Y2#E.gb2!dd2!eh2(C/X5$bq9#E#D#C#A#B#9.fi2(7/j1&ke4.g\
i2.ij2.kO.tj2.oO.zj2!jl2.si2#B.ek2!im2!tn2(C/tQ$_b1$2$S.gc3(3/r8&xY1.in3.~m3!bq3.lg3!yp3.lf3!dr3(\
7/5&sv1.vy2.p~2.ja3!Xb3.sy2!ir3.xy2!jZ3(8/3&WE.Xr2.zt2!uu2.hM!nr3(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.Polygon.Spot.new_web 3 ly2&fr9.mv2.qr2.Zp1.s\
r2!ow2.Zz1.Wt2.dp1.~r2!nt2.iu2.vr2!_v2.yr2!wu2(F/V$wc3.Zp1.sr2.vr2(3/4$wc3.dp1.yr2.~r2(3/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.Polygon.Spot.weight_bound 3 k4$r_2$2$~r1$WB$\
he2#3#2(6/l2&mG.d5#0#3.b5$YU$2$xV$wO#3(4$zV$2$wO$WB$_r1#3(5(6/2&le4.b5#1._1.d5!k4!_6(6/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.Polygon.part_rect 5 sC$zZ1.Y9.Y9#1,W1F(1#0$w\
h5.X9#8$nB.Y9.Y9#0(3$a9.Y9.Y9#0(3(4$wh5.X9#8$a9.Y9.Y9#0(3$nB.Y9.Y9#0(3(4(6/fD$ry1$2.Y9.Y9.eE.eE.g\
H.hO(7/d2$ry1$2.Y9.Y9.eE.eE.gH.uQ(7/YE&xq6.zN.fO.YW1!iW1.oW1.~U!uZ1.wT.aU.Xa1!fa1.la1.iV!ie1!lZ1!\
be1!gg1(H/6&wq6.fF.rF.yI!uK.cG.qG.gL!ZN.iO!WQ.vQ!eS!jg1(D/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.Polygon.spot 5 pg1&fG#g1.~e1#D.xe1!lg1(5/xU$\
kg1.ic2.wY2._d2.cZ2$i3.ic2.wY2$_6$S.wY2(2(3!ef2(6/2$i5.mY2.jZ2.dZ2!bc2!nf2(5/W9&jl7.oi2#u1.qi2._g\
2(4/3&il7.yg2.~f2#u1.qi2!ij2.wf2._g2!ii2.sg2!ro2(A/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.Polygon.straighten 3 YA&zE/jD&dG#D#7(2/u1&cG\
.mH!dP#9#7#B!uO.qI#D!cK!nN(A/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.Quad.drop 9 e6&zy2.v1.s1$YI#2#1#0(3(3/~1&_y2\
.p6.j6$YI.o6#6!b8(3.u6!t7(5/rJ$qu3.aO.dO!yR#1(4/8&~y2.iB.vA.WB.dB.zA;_RF(6/1$g~1.m8.r8&eo2.v8.x8!\
eS(3(3/z8$qu3.zZ1.~Z1!~a1!cb1(4/8&Wz2.lN.bN.jN.ZN;db1F.eN(6/1$g~1.kS.oS&eo2.rS.tS!nb1(3(3/wC&Xz2#\
6,jc1F,yc1F;in1D#5,pc1F;nn1D#8#4;wn1D(A/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.Quad.e12._proof_2 1 Z1$cq9#1#0(2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.Separable.mul 2 W7&mg9.e2.g2.W5.Y5!x5.Z2.b2.\
v3.b1!x4(A/0&lg9.Z2.b2.e2.g2.v3.W5.b1.Y5!W7(9/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.Space.atom._proof_1 4 g3$uQ.N.R#0#5.V.Y1(6/G\
!p3/L$da1.N.R#0#5.V.Y1(6/D!v4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.Space.family._proof_1 4 y4$uQ.e2.h2#0.Y2.m2.\
p2(6/F!a5/L$da1.e2.h2#0.Y2.m2.p2(6/D!g6/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.Space.prod._proof_1 3 u3$zZ1.H.B.z1.v2!n3!t3\
(6/5!u3/8!_3/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.Strand.split 1 X7&ko8.W3.k2!_3.Z3.u4.x4!Z5.n\
5!u6.q2.t2!c6$lk1$1$hA.i2.i1#1(5(D/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.Thin.expand 3 tp1#4#1#7(2/iG$q_2$0.wv1.r9!zZ\
2#I.xW2(6/h4$dq9#8,Xe2F#7.hF(1(3/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.Thin.fork 6 bc2&le3.ta2.va2.az1.iv1(4/S&ir9.\
YZ2.fn1._Y2!bb2.px1.jY2!xc2!ec2.Y_1.mZ2!sX2.et1.tZ2!xZ2!_a2(F/7&hr9.go1.xg1.Zp1!gq1.zv1.mt1!hw1.j\
l1!Wt1!dd2.ol1!xo1(C/5&gr9.sd1.vf1!fg1.fb1.Xh1!Yk1!kd2(7/1&l1.Ya1.nj1!jd1.ZZ1!nd2(5/X1#2,We2E(1/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.Thin.leaf 1 qI$r3.dG$k2.dG.cK$so2._7#1#9(3#0\
(4(2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.Web.card_tag 3 sH$r3.jF$ix2.i1.p1.y8.z5#0(5(\
2/A&uE.wC.t4!lE.d7!~H(5/2&uf3$nE.Z1$1$vY2.X5.Z1$a1$1$1$1,~6H,w3H$xh5#4#3#2$B,NH,Y1H#0(3(4(6^(5.e7\
!p9.W4.c5!r6!h9.u4!YI(9/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.Web.rect 1 kL$k2.f3.W4!q4!jL(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.card_bdy 3 d6&cZ1.n5.p2!a6(3/v1&bZ1#1#0(2/V&\
aZ1.i7.d7!f8.z1.s4!_4.i2!Y8.d3!v8!i6(B/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.div_lower 1 s7&g_8#3.q1#2!Y7!m7(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.energy_le 1 Z6&jr9.a4!w5.k4(3/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.eventually_exp 5 x1&Zl4#2#1(2/zA&_XA#3#1#5!r\
C(4/q7&zE/g3&WYA.sK#2!mL$k1$1$1$1$bE$1$fE(2.mD.T(6.mD$iB.mD.T(2(6/2&~XA.xI.hI!wJ#A#4#6#2!sE#9!oI.\
nD!wN(C/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.exists_digits 5 k6&~n1.j5#1(2/f4&qn1.g9#3!hA\
(3/Z2&Xo1#1(1/h4&oG/oO&Zo1.uZ1.af1#0.ZS#6!uf1.sS.mY1.cT.WZ1!mZ1$w1.hT$2.Zb1.vY1.hT$E$2$2$2,hIH,b1\
H$E$2$2$2,gb1H$a1$2$1$2,TH,b1H$y6,YPH#0(2(6#4#0(1(6(6^(5!ue1!wa1!me1(F/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.mem_interval 2 qE$Y7.ZC.cC&ir4#7#3.YC#0(4&jr\
4#3#7.dE#1.YC#0#6.mE(8(4/l2&kr4.iF#3.gF!nG.Y2!ZH(6/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.pack._proof_1 1 b6&ai5.m1.X4.a4!i4.b5.g1.j1!\
z5!z4.X2!x5(B/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.signed_family 20 yH&eG/2!_H/WF&~E.bW1.zQ#3.~\
V!wW1(5/oL$ct1$2.js1.ur2.qq1$_r1$zy1(6/F&gG$Y6$2$xV$wO$w2$2$jB$2.pu1(2.f9(3(4.cr1!sr1!ps1.yp1!mr1\
(6/u2&hG$Y6$2$xV$wO.su1(4!kv1.~t1!dv1(4/J&iG$Y6$2.js1.ur2.qq1(4!ps1.~t1!ew1(4/qA!ab2/ZF$x1.r~1.t_\
1!aW2!eq2(4/b2$r_2$2$~r1$WB$he2.qa2.ta2(6/~1&mG.ct2!ku2.qa2.at2$YU$2$xV$wO.qa2(4$zV$2$wO$WB$_r1.q\
a2(5(6/4&lG.at2.jr2!ou2.hr2.ct2!ls2!lu2(7/l7&oG/1$tN$2.~_2$hl1.m1!d~2$ak2!aW3#M(8/2&nG$X1$2$u1.zx\
2(3$X1$2$u1.gz2(3$_K.zx2.gz2#7(3.oq2!dW3.mq2!X_2$X1$2$u1.jv2(3$_E.jv2.zx2!oy2(3(9/2&kG.wq2.lv2!aw\
2$X1$2$u1.jv2(3.oq2!tx2.kq2!tu2.mq2!fW3(A/m8&qG/p3&rG/C&pG$w1.Wx1$2$XC.yf2.Wx1$Y6$2$xV$wO$E$2$2$2\
,WAH#P#B#0(1#2(2#7$B,jp1H,xt1H#0(3(1(6(4^(5.oq2.uq2#0.hY3!cZ3.wc3!sd3,Yh3F;qh3F.zX3$a1$2$1$2.ea3.\
m1.wa3(6!eb3.qY3!sZ3$Y6$2.js1.pW3$d1$2$2$2.tW3.vW3$w1.Wx1$2$XC.gx1.oY3(5(6(4!bY3!Yf3;ri3F(J/2&jG.\
cy1.iZ2!Wj3(3/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.spanned_of_decomp 13 qd1$mo1.wY1.mc1#0.zX1.z\
c1.pd1(6/i9.nl1/l4&cX1.te1.gi1!tp1.we1.me1!mr1(6/1&fZ1.te1.we1.be1.ee1!vf1.ie1.me1!nr1(8/_9&jZ1.b\
y1.fy1.zx1.vw1!q_1.xP(6/0&iZ1.zx1.vw1.xP.by1.fy1!o~1(6/5&hZ1.mu1.me1.hv1!zv1.vs1.ee1.bw1!Yx1!s~1.\
at1!Xv1(B/0&gZ1.fs1.ee1.at1.me1!cu1.vs1!v~1(7/0$yX8.ee1.fs1.vs1#1!w~1(5/x5&mZ1.Za2!qb2.ba2(3/5&lZ\
1.Za2.ba2!tb2(3/F&kZ1$w1#G$2$XC.fW2#G,fX2H^(5!cc2.ZW2!~Y2.rW2!Wc2(6/6&dZ1.mL.wO!zQ.mU.bU!aV.fO!uT\
!oc2(9/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.spanned_of_small_family 2 pU&hG$Y6$2$xV$wO.o\
R(4!xT.yQ!qT(4/e4&nX1.mW1.oW1!jY1(3/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.splice._proof_1 1 j1$cb6.4.9(2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.splice_append 1 j4,v6F/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.splice_comm 1 v3,w5F/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.thin_cut_bound 10 q6&YYA.b4!i6.Z4.d5.g5#5(6/\
bG!sM/Q!oN/l1!YP/Q!zP/f1&iJ#A.tG#0(3/h1&xm2.lG#B#0(3/Z2&ZYA.b4.Z4!b7.d5.g5#5!vU(7/2&XYA.z1.q1.r2.\
v2#4!yU(6/ZA&aYA.mY1.pb1!qc1.nb1#4!md1.ha1.xZ1._Z1!xa1.xY1!rZ1.sV!tX1.eW1.gW1#6!ye1(I/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.thin_wide 7 t4$lg1.r1(1/f2$lg1,i6F(1/fD$r3.k\
J#0(2/T$ct1$2.ZL$md1$2.jI(2.nI$_r1$zy1(6/F&iG$Y6$2.ZL$md1$2.jI(2.nI(4!fL$Y6$2$xV$wO$u5$2.kJ.nJ.uA\
.fE(5(4!jK(4/~1&hG$Y6$2$xV$wO.jM(4!hN$Y6$2$xV$wO$u5$2.kJ.nJ.uA.fE(5(4!aN(4/b6&Wo1$w1.bA$2$XC.iG.b\
A$u5$2$F,bAH#0#2(3$m8,jDH,mDH,~DH,XEH#0#2(6#7$yh5#9#8,qFH#0#1(5(1,lPH(5^(5.mP!jT.uF!uT$w1.bA$2$XC\
.iG.bA$E$2$2$2,jCH#7$yh5#9#8,qFH$ez2,bAH#0(2#1(5(1$u5$2$F,bAH#0#2(3$m8,jDH,mDH,~DH,XEH#0#2(6,uAH,\
fEH(5(6^(5!ZT(7/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.PatchImpliesCompression.assemblyStep 1 xD$m~1.yC(1/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Recut.Capsule.profile_bound 4 yk4$y_8#6.eh4.gg4$jZ\
5#6.eh4(2$jZ5#6.gg4(2(5/bE&jy7._x4#D!oy4.mx4.Wy4!cy4.lv4!vy4.hv4(9/3&iy7.dw4.hv4.mx4!sx4#D.lv4!Yz\
4(7/S&hy7.ju4.lu4!zv4.hw4!X_4.sv4!fz4(7/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Recut.Sparse.Sorted.unique 3 w5!u5/1!w5/iA&mY1.nC.\
eC!uD.~D.gC!rE!dG(7/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Recut.Sparse.exists_sorted 2 bL&_l2$fq9#G#F#E#6.ZQ\
(5$B$2$2$~1$1$l6$aW1#0(1,wQH(4^$a9#G.WQ.YQ(3(3!aL.bI!vK.ZI!rK(7/Y6&r1.qL!lM.oL!dR(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Recut.Stage.aggregate_exponent 1 w9&ZX5.c4.h5.w5!i\
6.Z6!u9(6/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Recut.Stage.anchor_sum 3 lO!cO/x1$r3.gL#0(2/L!wQ/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Recut.Stage.bal_iff 2 qy1$i5.cC.cF.nD!py1!Yo1(5/4!\
uy1/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Recut.Stage.bundle_eq 1 pW1&1$w1.l6$0$x2$w9.l6$pe1\
.t1.t1$uT$fq1#5$~c1.r4.v4.y4$B,MH,s1H#0(3(4(2._5$nv2$fq1#5$~c1.r4.v4.y4$B,MH,s1H#0(3(4(2._5$mm2#5\
#4#3$~c1.r4.v4.y4$B,MH,s1H#0(3(4(4(3$qv2#5#4$B,MH,s1H#0(3(3(4^.p8.t8.t1$zp9$fq1#5$~c1.r4.v4.y4$B,\
MH,s1H#0(3(4(2._5$nv2$fq1#5$~c1.r4.v4.y4$B,MH,s1H#0(3(4(2._5$mm2#5#4#3$~c1.r4.v4.y4$B,MH,s1H#0(3(\
4(4(3$qv2#5#4$B,MH,s1H#0(3(3(4^(5(2.l6.o9$w1,t1H.o9.w9.~9,t1H$sf2$fq1#6$~c1,r4H,v4H,y4H$B,MI,s1I#\
0(3(4(2,_5H$nv2$fq1#6$~c1,r4H,v4H,y4H$B,MI,s1I#0(3(4(2,_5H$mm2#6#5#4$~c1,r4H,v4H,y4H$B,MI,s1I#0(3\
(4(4(3$uZ2$fq1#6$~c1,r4H,v4H,y4H$B,MI,s1I#0(3(4(2,_5H$nv2$fq1#6$~c1,r4H,v4H,y4H$B,MI,s1I#0(3(4(2,\
_5H$mm2#6#5#4$~c1,r4H,v4H,y4H$B,MI,s1I#0(3(4(4(3$qv2#6#5$B,MI,s1I#0(3(3#1#0(1(5(4^(5$u5$0$cf3,_5H\
,f9H,k9H#0(4$s4$cf3,_5H,f9H,k9H#0(4(1$E$0$0$0,hBI$a1$0$2$0,xBI,dCI$lh5,_5H,f9H,k9H#0(4(6$n8$0$wH$\
nE,t1I$2$YY2,~9H,t1I$tp9$fq1#7$~c1,r4I,v4I,y4I$B,MJ,s1J#0(3(4(2,_5I$mm2#7#6#5$~c1,r4I,v4I,y4I$B,M\
J,s1J#0(3(4(4$uZ2$fq1#7$~c1,r4I,v4I,y4I$B,MJ,s1J#0(3(4(2,_5I$nv2$fq1#7$~c1,r4I,v4I,y4I$B,MJ,s1J#0\
(3(4(2,_5I$mm2#7#6#5$~c1,r4I,v4I,y4I$B,MJ,s1J#0(3(4(4(3$qv2#7#6$B,MJ,s1J#0(3(3#2#0(1(5(4^(5(3(6,g\
DI(5=^(5(1/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Recut.Stage.decode 3 ya1&bYA.ba1#7.YX1!va1(4/0$c6.\
qX1.jX1$vw1.XX1.iX1(2!ya1(4/pg1$xpB#T#S#R#J#2#H!XU#4#1#0,kl2F(B/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Recut.Stage.emit_ne 1 sE$_k2.x6.m8(2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Recut.Stage.fast 3 nB,uIE/mL$_n1#6$f7.bJ.eJ.bT.eV!\
rW1!WX1(8/YB!ai1/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Recut.Stage.good_iff 2 uG!tG/0$i5.o3.h6.a1!W7!uG(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Recut.Stage.key_checks 3 pI&sG$w1.x4$2$XC.cA.x4$u5\
$2$F,nPH#1$_h5,nPH,qPH,sPH$B,e4H,w4H#0(3(4(3$s4$F,nPH#1$_h5,nPH,qPH,sPH$B,e4H,w4H#0(3(4(3(1,k3H$m\
1$2%0$i2$2$xm1$2,c2H(2(2(3(5^(5.aE!ZG.tG!~G$X1$2$u1.eA(3!aI.WC.iD!~D!wF(B/Z5$ig1.lJ.ZK.yJ.~J#1(5/\
W1$ig1.lJ.ZK.yJ.~J#0(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Recut.Stage.obtain_stage 1 o4&h_8/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Recut.Stage.root_nonneg 2 m8&yO.t6!u7(2/S&ax3.t6!~\
8(2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Recut.Stage.tokens_iff 4 _W1&WZ7.yT!_V.dU!hW1.ZS.g\
U!rU!aV(8/tB&XZ7.lh1#1.hY1!oi1.iQ!xe1(6/cE&cu2.vv1.yv1!qw1(3/b1&YZ7.Xr1.rs1!Wt1$w1.wC$2$XC.wr1.wC\
,WSH^(5!ox1!ix1(6/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Recut.Stage.total_post 1 gI&q1.r4.Z3!r5.f3!eI(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Recut.Stage.total_worker 3 mB&rE.nA(1/r2$rB$2.sC.v\
C.~C.qD.eB.W6!vD(8/A&l1.b6.w8!gE.c5!sB(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Recut.Stage.value_near 4 sB$rh3$0.l5.a7$xa2$0.l5(2\
$xa2$0.a7(2(5/o2&uw4/B!lE/kH$x6$2$zq9$fq1#8$~c1,hUF,kUF,mUF.ZW1(4(2$gq9#8#7#6$~c1,hUF,kUF,mUF.ZW1\
(4(4$qv2#8#7.ZW1(3(3$jq9#8#7.ZW1(3$iq9#8#7#6.ZW1(4(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Recut.Starter.aggregate_valid 1 zV&rY1.cV.aO#1.YO!\
vV.yO!rU(7/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Recut.Starter.emit_ne 1 dC&n3.t5!d7.X5!bC(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Recut.Starter.grouped_bound 5 iQ&_q6.hM(1/4&zq6.aJ\
.hM!pM.XK!zL.oK!jQ(7/Y7&Wr6.vU!kX1.XS(3/2&~q6.aJ.oK!sX1.XK(4/8&yq6.n6.g9!rB.j6.YC!dE.iE!YF.uF!jG!\
yX1(B/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Recut.Starter.load_publicSum 1 w9&Yv5.v5.k8!l7.n4.\
f3!y6!s9(7/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Recut.Starter.localize 2 jN&yM/dM&fG.xi1.nd1#B.~i1\
!nj1(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Recut.Starter.slabs 3 hL$~h5#4.g8(2/o8$ry1$2.mP.pP\
#1#0$XC.oT(7/rO&lr4.pT.XT!_T.~O!sQ.lV.ZP!ns1!yl1(9/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Recut.Starter.sorted_unique 2 i5&Y1.Z4.g2!b5(3/1&e\
o1.r2.e2!y3.g2!j5(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Recut.Starter.sum_mask 1 o9$r3.d7$ix2#7.f2#2#5#0(5\
(2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Recut.Starter.val_eq 1 r_1&td8.XM.aQ!~U.aM.kV.dU!p\
Y1.zc1!n_1.tM!hY1!lz1(C/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Recut.Starter.weights_sum 1 o6&o1.y2.m2!h6(3/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Recut.contents_inj_aux 10 x7$ic2$2$wO(2/o7&yO.WE!s\
E(2/S&ax3.WE!zF(2/2&yE.jA!xC.rA!jG(4/d1$We6.p9#B.YA.aH#4(5/k1&_o1.fI!~I(2/W1&bX5.fI!rJ(2/2&aX5.rA\
!zH.jA!eK(4/n4&cX5.gL!pM.jL!qN(4/w1&dX5$kZ1#D$2$XC.k8.mP(5.iP#0!pQ(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Recut.emits_extra 3 e3&bi5#6(1/X6&zE/v2&~E.lB.eA!Z\
C.qA!~B(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Recut.exists_contents_eq 1 fE#1/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Recut.sum_eq_of_contents_eq 1 ~F!sF/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Recut.terminal._proof_1 2 Y6&wf3.c1.H._1!W6.k2!b5.\
h2!i4(8/0&vf3.q1.z3.k2!k3._1!Y6(6/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.B_far_lt_N 5 o3&eG/r1&pZ1.c4.l4!c5.r1!_4(5/a\
3&oZ1/1&nZ1.y6.c4!l7.t2!k8(5/0$eb9.s1.e4.t2!i6!l8(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.B_mul 2 b7&o2.y3.w2!n4.u1!a7(5/1&c1.L.u1!o2.\
f1!c7(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.B_pos 1 y2$yp3.g1(1/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.B_strictMono 3 l4&eG/G$xx3#2#1.w1#0!z4(5/2&q\
j1.I.y1!r2.K.y2!i3!X5(7/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.N_pos 1 l1$yp3.D(1/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.T_pos 1 Q$oa1.J$xc3.G.J!P(3(2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.ask_cable 1 gC!fC/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.ask_early 1 q7$hj7.x1.i2.w2.W1.u4#0(6/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.cables_len 2 Y5$gh1.u1(1/Y1!y5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.exists_large 4 s5&kl7#4#0!r5(3/w8&ml7#5#7!oB\
.YD!hC.xC#1!jE$lk1$1$hA.w1#5#5(5(9/0$kv2.y7#1!nE(3/2&ll7.z7,YDC!oE.e7$qo1$1$hA.w1.b7#1(5.W7$qo1$1\
$hA.w1.j7#7(5(7/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.fast_cablesCodec 1 o5&Zv5.S.6!b5.f1.d1!k5(6/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.fast_pidCodec 1 a2$np9#0.6(2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.fast_pinCodec 1 qA&i_8.s9.Z6#0.e8$jm2.f7.b2!\
a8!m9(9/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.header_len 1 d8&Yz2.k4$jm2.n4.h1!j7.i3!_6.l3\
!f5.E!e4(B/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.joinCables._proof_2 2 x4!r4/6!y4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.joinCables_limited 15 z9&xa4.z4.f7.i7!q7.t5.\
t3!p9(7/mE&nf4$w1.ZF$h1$~Z1.fF.ZF$M$h1$h1$h1$p8$h1$_l5(2#3#5.zG#0(2(1#2#5.zG#0(2(1(6^(5.uH.zH!bO(\
4/y8!gX1/4&tF.tT.gQ!hX1(3/nR$pq9#J#I#H#G#F#E#2#1#0(9/o1$ue2.gw1.~p1(2/x3.iZ2/e1.mY2/g1$ue2.YX2.la\
2(2/f9$on1/K$jn1$1$e8$lQ$bf2(4/o4!lp2/qC$ue2.ym2.c_2(2/iD&uF.gg3.le3!ph3!tj3(4/6&ZZ7.iY3.iZ3!~Z3.\
la3.jc3!~c3!_b3!yj3(8/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.neighbor_induct 3 WL$rB$y1.jD.wD.oD.yD.qD.sD\
!sK(8/6!WL/f4$r3.vJ#0(2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.neighbor_neighbor 1 e4$r3.z2#0(2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.pid_len 1 w1$gh1.F(1/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.pin_len 2 m8&eG/i4&eX5.i3$jm2.f3.e5!w5.E!c4.\
h1!uC(9/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.shift_nonpos 1 j3&Zf2._1$aJ.z1(1(2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.Block.Valid.solution 1 cc1&~k4.nZ1!~b1.f\
Z1!xb1(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.Block.chk 2 f9$Yv9.t5#3.a9#1(4/g4&uG.oC#\
F!vC.WC!sC.pA!oD(7/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.Block.fiberRoot 1 b5;Y5F#0(1/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.Block.masked 1 YE$dp9#6$ep9#6.z8.iA(3.h8\
!mB!XE(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.Block.total 2 yD$r3.oB$ix2#E.W4.o9#8#0(5\
(2/B&ud8.d8.y4!kA.X3.b4!v7!bE(7/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.Parent.Prefix.numbering 4 iA&r3.c7.i7!y7\
.a7.h8!gA!w9(7/W5&o2.lE.fD!ZF.cD!WF(5/sB&dP.ZQ#3.xA(3/a2&fX5.eR.vA#2.xA!dT.ZQ(6/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.Parent.Prefix.unique 2 h6&si1.e2!b5.g2!Z\
6(4/_4&ci5.q4.w5#0.v6._6!a9.x6!lA(8/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.Parent.Prefix.window 4 vB&zc6#8.d9.gB#1.\
iA!rB(6/l7&_c6.yE.kF.rI#1.sH!aJ!iI(7/l9&~c6.iM.YP!yP.zL.WM!kO#F!sS(8/X3&Wd6.iM.YP!yP.zL.WM!kO#F.z\
S!tV(9/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.Parent.Totals.bound 1 rB&qZ1.xA.s7#1.p9.\
i7#0.oA!mB.l8!YA.e7!m9(C/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.Parent.Totals.root_val 8 lN$q6.jK$qF.qK!\
tM(2(2/X1&uo4$w1$vT$1$e8.h2$vT,qIH^(5!WO.~H!iO.rH!wN(6/r6$r3.vU#2(2/t1&bv5.kR.jR!wW1$w1$vT$1$e8.h\
2$vT$u5$1$F$vT#0,XSH(3$qL,f2H#0,XSH(3,jRH,qIH(5^(5.hS!bW1!mW1.bR!xV(9/7&av5.d7.i4!n7.ZA.r9!xA!i8.\
i3!bX1(9/tD&dv5.ri1.mi1!Wk1.oi1!yj1(5/r1&ev5.ri1!xl1.oi1.mi1!tl1(5/8&cv5.ib1.jZ1#1.wZ1$w1#E$1$e8.\
rY1#E$M$1$1$1,oX1H#9#0(1$w1$vT$1$e8,h2H$vT$sq9#G#F#E#C#B#1#0(7^(5(6^(5#0.kf1.zf1!cg1.bh1!sh1.mZ1!\
oc1.zY1!lg1!wm1(G/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.Parent.Valid.child_eq 1 o4&vd8.z1.g2!n4.\
k2!X4(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.Parent.Valid.depth_le 2 v3&dP._1!p3.X2(3\
/YE&lo8.jC.g5#0.cC!cE(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.Parent.Valid.le 1 hF&l2.o9.cA!tB.XA!gF(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.Parent.Valid.root_iff 3 ~A$qw1.s8(1/W3$k\
2.f7$s5$nd1!~D(4/P#0/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.Parent.Valid.send_eq 1 fD$~p3.z9!eD(2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.Parent.Valid.topDown 2 Z8!Y8/e2&wX2.u9$r\
q9#D#A#4(1(2!gA(3/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.Parent.child_flip 1 z3!y3/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.Parent.exists_valid 6 _J$q6.XJ$fO.~I#9(2\
(2/jA$hp1$1$1$qq9#Y1#W1#V,uSH#0(5^#B#0(4/d7&kb4.cb1.ab1#0(3/H&di5.cb1.ab1#0#9#3(5/t3&ei5.ef1.bf1#\
0#L#H.xa1!vf1(7/i8!go1/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.Parent.nameScheme._proof_1 1 b3&aZ7#0(1/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.Parent.nameScheme._proof_2 1 sD&nl7.fA#H\
#C.oA!ZB.o9.oB!mD!XD(9/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.Parent.nameScheme._proof_3 1 vI&uG.aI#C!\
hI.pH!eI.yF!tI(7/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.Parent.prefix_exists 7 ~C&wX2.YB.fC!zC(3\
/8&ky7.j7.W7.h7!v8.o7.l7!y8!WD(8/Q&si1.j7!xD.o7!_D(4/k8!iM/F!vM/b3$q6.rO#1(2/_1&ly7.kN.nN!_N.zO.p\
N!XR.ZP.xN!sR!fQ(A/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.Parent.row_card 4 m6&mo8.W5#7!n5.h4.w5.y\
5!X6#5!j6.Y5!q5.f4!d5#6!g6(F/s9&hn1#5#4(2/G&oo8/1&no8#5!vG#8#7#6!g9(6/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.Parent.sumScheme._proof_1 4 y1&~l2#1#0(2\
/M&Wm2#2#1(2/C&Xm2#2#3(2/a3&Ym2#4#3(2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.Parent.sumScheme._proof_2 2 m6&Zz2.j5#A#\
B!l6.f4!c6(6/1$eb5.y1.x2.g2!X4!n6(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.Parent.totals 4 pB&si1.x9!gB.~9!kB(4/~3&\
wX2.zE.XF#1(3/1&ne4.zE.XF#1#E#0(5/D&ig1.w6.W7!YG.i6(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.Parent.window 5 nH&mr4$w1.e8$1$e8.k8.e8,\
b5H^(5!aG.XC!_F.cC(5/q5$fc5.oL#3._L#0!bN(5/WC&nr4.bT.vV.aW1!fW1.uT!zW1.nU!bZ1(8/F&or4.bT.vV.aW1!f\
W1.uT!zW1.nU!bZ1.gT(9/m2$ga5.nU#7.uT#4#1(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.Round.card 7 e5$Zc4/fG&uZ1#0(1/B&tZ1#0!l\
L$a1$1$1$1.Q.j1$m1$1%YW1$q8%YW1(1(3(6.sG!cH$a1$1$1$1.Q.j1$m1$1%ZW1$q8%ZW1(1(3(6!lG.x9!vL!uL(A/2&s\
Z1.q7#0$a1$1$1$1.Q.j1$m1$1%ZW1$q8%ZW1(1(3(6!wF._1.WB.YB!dB$a1$1$1$1$_C$1$1$WW2$1$~~1(2(3#0.~4(6!x\
D!_L(B/l4&wZ1#0(1/4&vZ1.r3.oM!uM.i8.YO!kO!pQ(7/8&rZ1$tq9$uq9.A._1.j2!i3.m1!_Q(8/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.Round.solution_iff 3 ~Z2!_Z2/X4$k2.Wb2$r\
1.gX2.fX2(2$jb2.fX2.gX2(2$cJ.z_1.fX2#0(3(4/3$i5.py1.hW2.n_1!ae2!zW2(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.Round.solved 1 z5&oe4.i4#8!p4.w3!m4.b1.t\
1!m2!w5(9/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.Round.stat_card 1 j6&qr4.h4!f5.k4!p5.s3!\
y4.Z3!Y4.d2!g3.6!~2(C/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.Round.system._proof_1 5 s2&Xd6/x5!h8/D&Y\
d6.Y4.k7!s7!o8(4/f8&tn1.fF!vG(2/W1&xE.fF!xH(2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.Rule.step 4 pE#0/nD$q6.tO$qF.iP#2(2(2/e2\
&wd8#8.lI!zS.xI(4/v9$Wn3.~c1._d1#8#7#0#4(6/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.Step.centers 9 d8&dP.p6!~7#7(3/vI&uS#6#9\
.XO(1#1!_Q(4/f4!bV/y1&po8#7#A.eT(1#2#H.cU!bX1(6/gA$ig1#T#O.pc1.tc1#A(5/W1$ig1#T#O.pc1.tc1#9(5/x2&\
qo8#C#F.Xd1(1#7#M.ij1.bd1!ll1!tk1(8/U&ro8#C#F.Xd1(1#7#M.ij1!tk1.rl1!im1(8/eC&so8$c7$1$1$1$Y9$1$1$\
wI$1$sI$1$~J$1.hw1(2(2(2(3#7#5(6#7#5!mx1.yr1.nr1!as1._u1.Ww1!tw1#A.iE.lE!Wr1.xu1!ev1!gx1.cu1!pu1.\
ap1!ry1(L/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.Step.cross_le 8 wR$q6.sN$qF.wN!YR(2(2/M$\
r3.jO#0(2/p1&l_8.pO.eO!oS.gO!xR(5/z3&dP.gV!fX1.eV(3/P&pF.gV.eV!qY1(3/3&m_8.pO!tV.gO.eO!~Y1(5/6&k_\
8.WK.ZK!jK.zH!rK.oF.WI!dZ1(8/6&j_8.k2.b3!q4.q1._2!k4.uC.h2.eC!wG.t6.r9!ZB!o8!lG!hZ1(G/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.Step.led 1 bB$fl2.zA.WB#0(3/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.Step.load_le 6 q9&zX2.m7!i9.v7#5.a8(5/j4\
&~X2.eC.tA!xD#6.hC(5/h2&WY2.tA#6.dE!dG.hC!dF.eC(7/5&_X2.m7.k7!bA.v7#5.a8!pG(7/cD&yX2.q4#2.XQ!vT.X\
J!WR(6/5&xX2.z1.X5!k5.eM.zL!bN#2.hQ.jJ!_K.q4!fO.yH!hI!xT!vG(G/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.Step.progress 17 yJ&bm2.s5.z5.gI!pI.rH.f\
6.nH!eJ!XJ._E!xJ(B/aA$r3.oQ#1(2/H$r3.sQ#0(2/h1&cm2.bR#E.iQ!vU.gR.mR(6/X2&dm2.mR#E.iQ!sX1.bR.gR(6/\
j4&em2.WP#D.ZO;ZZ1F.xO.yP(6/B&am2#8.lB.s5.z5.f6!wc1.s4!aD(8/0&Zm2.z5.f6!xA#8.s4.s5!xc1(7/d6$r3.hi\
1#2(2/n1&gm2$w1#J$1$e8.j9#J,Xh1H^(5!kj1.qg1!ej1#C.wg1(6/v1$uQ.wl1#3#6#2#1#0(6/i2&hm2$w1#J$1.jD.j9\
#J$E$1$1$1,uDH#D$yq9#L#K#J#I#H#G#3#0(8(6^(5#C.Wl1!Zn1.qg1!xm1.wg1!yo1(8/6&fm2#9.dd1.ve1!gf1.iC!Yp\
1(6/h7&jm2.pt1.av1!jv1(3/i3$vq9#I#H#G#F#E#D#C#B#A#9#8#7#6#5#4(F/1&im2.bx1#A.qp1.up1#7#5!zz1.ep1.q\
r1!_t1.nx1!bz1!tw1(D/u2&km2#C.d~1.t~1.X~1#0(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.below_lt 2 p7&dP.z5!h7.g6(3/_1&Xr6.z5.x5\
!a8.g6!l9(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.below_plus 8 yF$rd2#5#2#3#0(4/n2&cZ7.yB.\
wB!zE.dC!WG.rC!cH(7/u3$r3.zD#0(2/h1$pj7#6#4(2/8&dZ7.bE.ZE!eM.YJ!lL.pE!rN(7/u2$jp1#6#4#3#0(4/W2&eZ\
7.bE!vQ.YJ!xP.pE!yR(6/9&bZ7.N.t2!g4.w6.p7!z7.~8!u9.P!f8.a2!zS(C/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.card 3 cB&Zw1.X7.v7$a1$1$1$1$_C$1$1$WW2$\
1$~~1(2(3.l1.s1(6.z8!bB.b2.n9(7/4&ol7.~3.b5.b2!fB.p2!~5.j2!y4(8/0&bg1.C.j2.p2!s3.b2!hB(6/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.dart_of_pos 1 qF$ig1.bA.qA.~C.jD#0(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.degree_coarsen 6 sR$ig1#9#6.wK.yK.pB(5/h\
2&~k4.YP!_T.zS!wT(4/m9&o2.Xa1.sX1!fd1.wW1!cc1(5/4&r3.YP.WP!vU.zS.hS!rU!td1(7/3&cD.iM.XO!kP.qP!oS.\
YN!wd1(7/7&xd8.W1.oC!fE.lF.kJ!WK.eG!qH.Z3!eB!~d1(B/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.degree_eq 1 hI&Wg2.wC.nD!gI.Y4!dF.n4!xH(\
7/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.degree_le 5 YE&de2.hB!nC.kB(3/h7&Y1.hF.q\
I!jL(3/Z1$_b1$1$S._L(3/D&o_8.kB!yE.uI.YG!qG.hB!sE.zL!zM!rL(A/7&n_8.t1.m5!o7.U.c4!e5.e8!x8!bN(9/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.heavy_quantile 8 W9&dP.s7!u8.q7(3/Q&pF.s\
7.q7!n9(3/M&kr9#3.ZA#2(3/F$ja5.uA.WB#0(3/c2&lr9#5#2(2/j8&mr9.~K#5#C#0#A$dI.mJ.aC(2(6/m2#0/2&nr9#D\
.gM#C.zL#6!eO(6/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.hist 10 sH&Y1._B.mA!pC(3/fL$r3.cL#0(2/t4\
$lb2.uY1.dZ1(2/e2$ig1#D#A.XW1#5._T(5/t1$lb2.nd1.pd1(2/J&dYA.Wl1.ke1!cm1$w1#D$1$e8.cW1#D$u5$1$F#E,\
_TH#0(3#D,_TH#0(2$u5$1$i7#E#8#0(3$fF$F#E#8#0(3#D#8#0(2(2,b4H,x1H(5,aJH(5^(5.hf1!ri1.Xe1!~l1!ok1.l\
d1!hi1(B/3&r3.tS.rS!Xd1._U.fV!Zc1!mm1(7/x2&uo4.Yn1!_o1.tS!ep1._U!vo1(6/2&c1.hP.sR!YT.eQ!lp1(5/5&c\
YA.jI.dJ!tK.mM!YN._1!_H.j4!pp1(9/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.hit 2 f8$wV.x3.x3,e3H^#1(3/Y3$q6.c4$qF.x\
3#1(2(2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.iterates 11 hI$x6$1.kF$w1#L$1$e8.iF#L$u5\
$1$F#L#G#0(1#1(3#K#G#0(1#1(2,y2H,TH(5^(5$cl7#L.bF.fF.iF(4(4/e5!pN/vG&iF/7&lm2$a1$1$1$1.j4.r4.xN(6\
#A#7#4.cc1.dd1!_c1!pe1(8/n3&v3.tg1.ng1!ih1#7!di1(5/w6$vj3.fm1.hm1.jm1(3/s1$wq9#S#R#Q#P#N.ul1#O#3#\
H#1!jq1#E!nq1#7#6(F/i9&nm2.rt1.rr1.kv1!dw1!Xx1#C(6/7&mm2.Ys1.vr1#C.ds1!qs1.rr1!j_1.wv1!ev1!d_1(A/\
Y3$na9.hW2.fk1.ck1#1(4/Q&om2#C.Z~1#E#0.ck1#B#4!oX2(8/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.load_coarsen_le 7 jI&dP.~G!bI.zG(3/Q&pF.\
~G.zG!_I(3/A&qe4#1.sC.j8!nJ.k3.hB!mC!cD(8/z2&4$w1#9$1$e8.h9#9$u5$1$F#9#3#4#0(1(1#1(3#8#3#4#0(1(1#\
1(2,YKH,i2H(5^(5(1/u8$ig1#A#7.gS.iS.WM(5/Q&re4.tK.ZN!bQ$w1#9$1$e8.h9#9$u5$1$F#9#3#4#0(1(1#1(3#8#3\
#4#0(1(1#1(2,YKH,i2H(5^(5!sV(5/4&pe4#1.j8.v8!aA.j7.Z7!u7.l4!q6.k3!pJ.t3!cW1(D/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.pick 6 p3!o3/_G$bi1.z1$c6,cKF,YKF,hKF#2#\
0(5(2/9$r3.vH;jKE(2/h2$bi1.Z2$c6.cK.YK.hK#3#0(5(2/A$lg1.uM(1/Y1$id4$xq9(1/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.scheme._proof_3 1 e5$Zc4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.sum_load 1 cF&fv5.c2.t9!tE.a4.h8!j9!kE#0\
.Y2(9/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.targeted 1 s9&my7#4.~4.x4!q9(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Socket.recode 1 jW1&eYA._P.tF#0.xP!cV(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Soup.val_by_pin 2 mM$Y1.YM$~1$2$qA.oL.xL(4$vx4.oL.\
YK(2#0(4/I$xX8.sM.nL#1(3/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.SparseGenus.assemblyStep 6 wH$q6.iH$qF.hH$_6#C#0(2\
(2(2/i2$kA.lA!YK(2/oS$ig1#G#B.yj1.ok1#0(5/Y2&Y1.ti1.gg1!bo1(3/1&c1.dg1.Wh1!ji1.gg1!_o1(5/H&yd8.xU\
._U#F!mp1.XZ1.bY1!nZ1.ed1!Xe1.hU!ub1!Yp1(C/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Test.and 1 g1$p_3#8#7#6#5#4#3#2#1#0$Q(A/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Test.iff 1 g1$p_3#8#7#6#5#4#3#2#1#0$r1(A/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Test.map₂ 1 ~6$r3.e4$i3.k2.Y4!u6(3(2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Test.not 1 z4$r3.w2$i3.s1.q2!s4(3(2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Test.or 1 g1$p_3#8#7#6#5#4#3#2#1#0$Z2(A/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Window.Boundary.card 1 iA&p_8.~3.p4!bA.m6.i6!d8.d3\
._5!c6!W8!x9(B/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Window.Subs.unique 1 gH$lg1.kG(1/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Window.embedStub_injective 1 bF$Wi3#D.l6.o6.jB$_6#\
D$aK#D.l6.jB(3(2$ft1$v6#B$aK#D.l6.o6(3(1(1$eW1#D.l6.o6(3$eW1#D.l6.jB(3!aF(4(6/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Window.glue_subs 3 nW1$Wi3#U.jR$hP#U.jR#I#3(4,eOF$\
_6#U$aK#U.jR,eOF(3(2$ft1$q_3#V#T$aK#U.jR$hP#U.jR#I#3(4(3(1#O$aK#U.jR$hP#U.jR#I#3(4(3(1(3$eW1#U.jR\
$hP#U.jR#I#3(4(3$eW1#U.jR,eOF(3!mW1(4(6/tM#1.wE(1/6.8/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Window.match_glue_iff 1 oI$~q9#B#C#A#9#8#7#2#1#0(9/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.abs_sum_le_two_zpow 5 rE$F$0.k2.sD(3$ZF$0$v4,sDH&k\
O#0(1(4^/z4&tb1/3&gZ7.o8!rJ.rA$a1$0$1$0$_C$0$1$mD$0$kD$0$_j1$0$g1(2(2(2(3$X1$0.pA.j3(3#3(6!ZI.XC!\
~F(7/h1&fO/2&fZ7.m5$w1#8$0.f5#7#8$Y6$0,y4H,X5H#7#0(1(4^(5!c7.n6.p8!m9.rA.o8!kB!s7.gC.oF!uE.f6!bL!\
tJ(G/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.bal_tab 1 hB$i5.a4.v5.m1!g6!gB(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.clip_prod 31 XA&Y2.j8.l8$_K.i8#D#4(3(3/~B&q_8.zF(1\
/z7$F$0.h5.fC(3$ZF$0$v4,fCH&kO#0(1(4^/6$q_2$0.aP.h5!~T#I.eL(6/e3&s_8.XV.oQ!gX1.gO.sQ!yW1.YO(7/6&r\
_8.YO.gO.oQ.WQ!lX1.gL.oL!lU(8/mU&hO.pw1$aJ#P(1.tY1,bh2F(4/S&t_8.Yy1.eY1#8.pw1.tY1!dW2(6/XA&w_8.bd\
1!bh2.pw1$YI.c1#P#I(3.pX2(5/3&v_8.pX2.pw1.bd1!ch2(4/1&u_8.nX2.pX2.pw1.bd1#1#0!hh2(7/v3&x_8.bX2.gi\
2.li2$YI#Q.qi2!al2(3(4/i2&z_8.ea2$YI.c1#S#L(3.gi2$aJ#U(1(4/2&y_8.pX2.ll2.nl2#0.gi2.ea2!pn2(7/Y9&_\
_8#R#K.ll2.oh2.ea2.~n2.ao2#0(8/a1&~_8#U#L(2/x4&W~8.ll2.oh2.ea2.gi2$_K._y2.Yz2!vW3(3(5/s1&oO.XX3$Y\
I.c1#X1#O(3.~n2!kY3(4/9&Y~8.gi2$YI.c1#U#N(3.XX3.~n2!nY3(5/1&X~8.~W3$aJ._W3(1.XX3.~n2.gi2!xY3(6/t3\
&Z~8#T.~n2.ll2.gi2#4(5/a3&a~8#7.XX3.~n2.ll2#2.wc3.yc3.~c3#1#U#0(B/~B&b~8.ag3.oh2.pX2.bX2#2#1.li2.\
gi2#P#0(A/J&~2.yX1.iq1!nr1.Wp1!js3(5/2&_6.oj1.ll1!am1.yX1!ms3(5/0&_6.lh1.oj1!tk1.yX1!ns3(5/0&_6.x\
f1.lh1!oi1.yX1!os3(5/0&_6.kb1.xf1!rg1.yX1!ps3(5/0&_6.za1.kb1!se1.yX1!qs3(5/p5$_b1.hG$S.Zv3(3/Y5$_\
b1$0$S.W~3(3/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.diagonal_impossible 1 bP$ZF$0$v4$m1$0%0$i2$0$WI(2(\
3&fYA#0(1(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.emits_socketCharge 1 w7&zE/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.err_anti 3 h5&y8/1$tN$0$iI$e1.b3!r1$oH!h5#2(8/s1&f\
O/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.err_nonneg 3 g5&y8/1$tN$0$iI$e1.x1!d3$oH!g5#0(8/0&\
5$G$0$t4$0$l5$0$m5$0$d6$0.h2(2(2(2(2.z1(3$Y1$V$0$l2$0.R(2$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.h2(2(2(\
2(2(2(3$G$0$t4$0$l5$0$m5$0$d6$0.h2(2(2(2(2.z1(3(4$V$0$l2$0.R(2$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.h2\
(2(2(2(2(2(3.z1(4$p5$0.h2$e1.f3.z1(5&5.z1!i5(2(4(2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.finBit_hi 2 ~2&eG/6$as2#3.m1!b3#1(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.inBal_count 2 eA$i3.a6.b3!WA(3/1$i5.W2.X4.l1!w4!fA\
(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.inBal_map 1 e8$c6.s7.w7!b8#1(4/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.load_add_le 6 hH&sF.rD#0.ZE(3/b3&_d8$u5$1$i7$2.oG.\
W3(3$fF$F$2.oG.W3(3$gl1.oG.W3(2(2.p3.t3(5.lE!uH.XE(4/n3&We8$u5$1$i7$2$M$2$2$2.lG#6#3(1.YM(6.W3(3$\
fF$F$2$M$2$2$2.lG#6#3(1.YM(6.W3(3$gl1$M$2$2$2.lG#6#3(1.YM(6.W3(2(2.p3.t3(5!xN.kM(3/O&Xe8$u5$1$i7$\
2$M$2$2$2.lG#6#3(1.YM(6.W3(3$fF$F$2$M$2$2$2.lG#6#3(1.YM(6.W3(3$gl1$M$2$2$2.lG#6#3(1.YM(6.W3(2(2.p\
3.t3(5!pO.kM(3/2&~d8.XE!vM$u5$1$i7$2.oG.W3(3$fF$F$2.oG.W3(3$gl1.oG.W3(2(2.p3.t3(5.lE!_O(5/8&zd8.r\
1.g5!W7.t1.p7!o8.g1$kZ1#4$1$e8.Z2#4$u5$1$i7$2$M$2$2$2,lGH#3#0(1#2#0(1(6,W3H(3$fF$F$2$M$2$2$2,lGH#\
3#0(1#2#0(1(6,W3H(3$gl1$M$2$2$2,lGH#3#0(1#2#0(1(6,W3H(2(2,p3H,t3H(5^(5!t4.e9!XA!aP(C/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.load_pos_iff 1 b6$i5.n1.v2.f1!i3!a6(5/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.load_postAt_le 5 x8$q6.h8$qF.g8$_6$2._1(2(2(2/9&y3\
.v5!z8(2/i2&tn1.z9!uA(2/Y1&xE.z9!aC(2/3&co1.Q.o2!g3.x3!tC!f9(6/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.load_pulse 1 n3&XY2.c2!i3.b3!l3.z1!x2(6/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.mul_err_budget 2 l9&tb1/M&cv3.z9.q3.t3!aA.a2.e2!o9\
(7/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.prod_two_zpow 5 t5&br4$a1$0$2$0.Z1.~1.t4(6!n5(2/rA\
$F$0.~1.iF(3$ZF$0$v4,iFH&kO#0(1(4^/7&aC.vB.q8.jA!mG(4/1&dv3.q8.jA.b8!sG.t8#0(6/0&q_1.z7.q8.t8!cA.\
b8!tG(6/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.pulse_swap 6 iD&yZ1.YB!mC.tA!~B(4/x1&zZ1.YB!rE.tA!\
dE(4/2&xZ1.d7!c9.~7!u9.m7.u7!gF(7/x2&~Z1.YB!mC.tA!~B(4/a1&Wa1.YB!rE.tA!dE(4/2&_Z1.d7!aG.~7!pG.m7.\
u7!kJ(7/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.socketCharge_sparse 12 v5!o5/aD$ry1.k7#F$vT#5.f9.u\
7.iH(7/b6$r3.pL#0(2/e2$r3.dQ#2(2/u4!bW1/d9$r3.xc1#0(2/Y2$afC.lK.Xg1.Zg1.~c1.dL(5/W3$r3.md1!jk1(2/\
b1$uQ.xg2._g2$qF._k1#1(2.lK.qd1.dL(6/d8$da1.xg2._g2#1.lK.qd1.dL(6/zK&m3.kh2!yi2.Yh2!fi2.dh2(5/r7&\
Ye8.zk2.cl2!tl2.mm2!~m2.vw1.io2!lp2.km2!wn2!dq2.u_1.mW2!uX2.jx1!t~1._v1!c_1!lk2(J/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.sockets_count 2 oG!fG/q4&r3.i8.XC!YD.h9.WB!rB!bL(7/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.sum_filter_post 1 mE#0/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.sum_pulse 9 o8$_k2.D#0(2/d1$_k2.s4.z4(2/H&YY2.p4$_\
E.o4.e7!p8(3.W5$_E.~4.e7!x9(3(4/dS$rB$2._b1.rO.bc1.uO.Wa1.tZ1!ic1(8/w3$bZ1$2$2.~Z1.rO.uO.la1.n6(7\
/I&bY2$X1$2$u1.oN(3.na1!xd1$X1$2$u1.xO(3$u5$2.rO.uO.qZ1.tZ1(5!xe1.xf1!lg1.Wb1!~g1(A/b1&dY2.uZ1.na\
1!_h1.Ya1(4/5&aY2.hK$X1$2$u1.oN(3$X1$2$u1.xO(3!fi1.wL.zL(6/4&ZY2.YI.rJ.uJ#0._C$X1$2$u1.iL(3$_E.zC\
.jL!iM(3.WI.hD!mi1(A/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.testBit_hi 2 a3&eG/X6$iP.~6.Y7$rx4#4(1(3/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.testBit_ofBits_fin 1 _1!r1/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.test_bit_iff 1 h3$r3.W2!Z3(2/
OAI.NumberTheory.Transcendence.Tensor.Diagonal.two_pow_mul_err_add 3 pC$F$0.t1.oB(3$ZF$0$v4$m1$0%\
0$i2$0$WI(2(3&kO#0(1(4^/d1&ev3$G$0$t4$0$l5$0$m5$0$d6$0.q8(2(2(2(2.a4(3.a4$zK$0.q8.a4(3.i2!uD.c4.w\
1$zK$0.q8.b4(3$ZO$0.q8.a4(3$G$0$t4$0$l5$0$m5$0$d6$0.q8(2(2(2(2.Y4(3$ZO$0.q8.Y4(3$ZO$0.q8.b4(3!rC(\
D/1&dv3.w1$G$0$t4$0$l5$0$m5$0$d6$0.q8(2(2(2(2.t2(3.i2!yD.f2!o3(6/
OAI.NumberTheory.Transcendence.Tensor.Flat.Cap.Code.bits_group 5 pA&gn1/x1$pE$0$g1$e1$v5$fB.w4(6/\
j8$qa9.h4.s3$WpB.o3(1(3/1$aM.mD.tD!_K(3/3&us1.R.m6!b8.M.y4!s5!XL(7/
OAI.NumberTheory.Transcendence.Tensor.Flat.Cap.Code.bits_terms 26 W4$la1$0.s3$e1$6(4/3$yY2$0.l2$e\
1!k3$oH!W4#1(7/L$~s1#1!v4(2/p1&x4.e5#0(2/ZF&ad6.eJ.h9$X1$0.m2.Z9(3.dL$fR$0%2.m2.i7(4(5/jA&ed6/1$t\
N$0$iI$e1.v8!uU$oH!WW1#4(8/l1&dd6.x8!YW1.h9$cA$0$g1$e1$v5#4(5(4/B$tN$0$iI$e1.p9!uU$oH!yX1.dJ(8/V&\
gn1/M&ld6/R&md6.~N#1(2/0&gd6.~N#1(2/1$tN$0$iI$e1.XO!uU$oH!oa1#4(8/Z1&hd6.bO!lX1.~N(3/E&fd6$a1$0$1\
$0.cN$E$0$0$0.~M.nN$E$0$0$0.~M.xN.~N(6(6#4(6!qa1.bO.~N!ub1(5/z5$tN$0$iI$e1.nN!uU$oH!rZ1#5(8/D$tN$\
0$iI$e1.hT!uU$oH!ni1#5(8/s4&nd6/D$x6$0.xk1.oC$fg2.xk1.oC$qW4$mq1.xk1(1$mq1.oC(1!jn1(3(3(4/Zh1&kd6\
$a1$0$1$0._d1$E$0$0$0.~M.xN.bO(6#5(6.Yj1.ue1$Xc2$0$ao1.xN.bO#5(5$a1$0$1$0._d1.nN#5(6.mT.bO(7/4&jd\
6,Yl1F$a1$0$1$0._d1$E$0$0$0.~M.xN.~N(6#4(6.bO.~N,bl1F.tc1;yy2F$a1$0$1$0.cN$E$0$0$0.~M.nN$E$0$0$0.\
~M.xN.~N(6(6#4(6$Xc2$0$ao1.nN$E$0$0$0.~M.xN.~N(6#4(5!jg1;qi1F,xk1F;ol1F.x8;un1F(F/2&ZW1.YT.l9.vL!\
WY1$en2.k7$E$0$0$0.~M$a1$0$1$0.cN$E$0$0$0.~M.nN$E$0$0$0.~M.xN.~N(6(6#4(6$E$0$0$0.~M.nN.hO(6(6(2!Z\
z2(6/0&cd6.jI$en2.k7$E$0$0$0.~M$a1$0$1$0.cN$E$0$0$0.~M.nN$E$0$0$0.~M.xN.~N(6(6#4(6$E$0$0$0.~M.nN.\
hO(6(6(2!vS.l9.vL!az2(6/0&bd6.vL.eJ.q9!jM.jI.l9!bz2(7/6&Zd6.s6.YC!dD.l9.h9.q9!iz2(7/
OAI.NumberTheory.Transcendence.Tensor.Flat.Cap.Code.diag 16 _d1$zX8.WZ1.aX1!oK!rc1(4/X4&Yr6.ae1.i\
e1.ne1.se1!ih1(5/m2$nd3$2$lH$WB$he2(4/a4$mpB$2$lu3$WB$mu3.oi1.dl1(6/0!so1/d9&Zr6.Zm1$X1$2$u1.uq1(\
3.dl1!tx1(4/K$nu3/W1$p4$V$2$l2$2.yf1(2.es1.ps1(4$zy1(2/y5$xq7.dr1$2.hX2$hl1.vX2.or1$mu3!nZ2(8/1!p\
Z2/wI&ar6,dl1E(1/u9&br6.tW1.~W1(2/fB&cr6,dl1E$X1$2$u1.nd2(3(2/XF&dr6.nv2.ny2(2/m2$ex4.ox3(1/h2&er\
6$X1$2$u1.gk2(3,dl1E,dl1D!k~3(4/
OAI.NumberTheory.Transcendence.Tensor.Flat.Cap.Code.efficient 11 wA&am1#7#5.m7#2(4/1&hZ7$G$0$P#6(\
3$Y1$V$0.p1$m1$0%0$i2$0$u2$0.sF(2(2(3$G$0$t4$0$l5$0$m5$0$d6$0.X8(2(2(2(2#6(3(4$V$0.p1$m1$0%0$i2$0\
$u2$0.sF(2(2(3#6(4$p5$0.X8$e1.v8#6(5#4(4#7.m7!wA(5/y5&iZ7#8.lB.l5#7!uG(5/o5$sW1.yL.hM!eM(3/Z7&me4\
#9#7#4(3/s7&jZ7$a1$1$1$1.ZL.bV.cO(6.fV!_X1.wU.qW1!yW1.ZX1!hX1.fZ1.bZ1!ta1.zU.vY1!WZ1!_a1!tX1!na1(\
H/y3&iI.Yd1.Xc1.me1.ue1.~e1.hc1(6/F&kZ7$en2.W3$a1$0$1$0.gH.gc1.aO(6(2.ke1.lc1!Xe1.jK.yQ!kf1.ib1!y\
d1!af1(A/y4&nZ7.Yk1._i1.me1!ek1.YQ.Yj1!xj1!~e1#G.zP#F(B/t5&mZ7.Wg1#F#G.zP#7.ag1.zI;yp1F.YQ!nk1(A/\
1&lZ7#G.vf1#6.Wg1.eg1!yg1.zP#F.YQ!gq1(A/
OAI.NumberTheory.Transcendence.Tensor.Flat.Cap.Code.exists_mask 3 uE$i3.YC.hC!mE(3/wR$yz3$D#L#K.j\
R.rR.rR$bj2$qn9$D#L#K.jR(4.rR(2#I#H#F#F$_6$om2$D#I(2#F(2.vV.lX1!ng1(F/w3&vG.fW1$wZ2._g1.Yh1#N#M(6/
OAI.NumberTheory.Transcendence.Tensor.Flat.Cap.Code.triangle 7 eN$Y1.qL.yC$cJ.oL.yC$_6.rC#3(2(3$_\
6.rC#2(2(4/0$Y1.cI.qL!YM!eN(4/_A$Y1.ZX1.YX1$cJ.~W1.YX1$_6.lP#A(2(3$_6.lP#9(2(4/0$Y1.aW1.ZX1!mX1!e\
Y1(4/YD$Y1.fk1.ek1$cJ.le1.ek1$_6.mZ1#J(2(3$_6.mZ1#I(2(4/0$Y1.lh1.fk1!qk1!il1(4/5$Y1$Q,mb1F,We1E(2\
,We1E$cJ,mb1F,We1E$wh2.mZ1.mZ1#J#I#J#E$_6.mZ1#J(2!ml1(8(3;be1E(4/
OAI.NumberTheory.Transcendence.Tensor.Flat.Cap.Frame.closed_win 3 uA$aZ1.o7.b9#1(3/j5$q6.y7$kk1.o\
7.x7#1(3(2/a1$ZdC$0.G(2/
OAI.NumberTheory.Transcendence.Tensor.Flat.Cap.Frame.increment 26 YJ&xf3.ZD!bG._C#0!YF#6#4#2(8/y2\
$Z_1#I#7.bJ#8(4/3$Z_1#I#7.hJ#8(4/e1$Z_1.qJ$vY3$D.m7#C.pJ(4.hJ#8(4/Q$Z_1.pJ$cZ3$D.bJ(2#C#8(4/L$Z_1\
.vJ$cZ3$D#C(2.hJ#8(4/W5&zf3.iQ#7#H#3!sR.mQ#G!XS!sT.qQ$mN$0$4.mQ.pQ(4(B/Y5&~f3#7#0.iU#H#F(5/H&_f3.\
iQ#7#H#3!gV.lU.iU!XW1.pQ!nZ1!XZ1$f8$0$jK$0$t9$0.Wj1(2(2.mQ.pQ(4$eM$0$4.mQ.pQ(4(D/y3&Wg3#9#0#J#I#G\
(5/bB&Yg3.ao1#M#K#C#3.Xk1!io1.ck1#0#A#8(B/2&Xg3.vh1#C.Xk1#A.ck1#8!zk1.Wi1#M!wj1!so1$f8$0$jK$0$t9$\
0.Wj1(2(2.Wi1.Zi1(4$mN$0$4.Wi1.Zi1(4(D/aL$xC$0$~9(2/a1&Zg3.Yq1#2.zp1#F#1#B!tr1.sp1._r1#D.gq1!Wt1#\
3.cq1.bt1!gu1#6!te2(I/t3!wi2/e2&cg3.gq1#3.cq1.wf2#0(5/1&bg3.sf2.wf2.Yq1.cq1.gq1!ek2!al2(7/2&ag3.s\
f2.wf2!dl2$f8$0$jK$0$t9$0.Wj1(2(2.wf2.cq1(4$mN$0$4.wf2.cq1(4(5/p2!yn2/Z1&eg3.kr1.Xm2#8.gr1.or1#0(\
6/2&dg3.fj2.Xm2.kr1!Zp2(4/i1!mq2/a1&fg3.lj2.kr1#1.or1.gr1#0(6/2&dg3.fj2.lj2.kr1!ur2(4/D&rc1.ud1.a\
f1!yf1.bg1!sg1.zd1!bs2(7/4&yf3$rb1$mI$D.2$ZJ$D$D$D$v8,y6I,x3I$0|,x3I$0|,x3J$0|$m8,x3K,z3K,b7K,Y4K\
#1#0(6^^#1#0(5^^(2.bJ#I(5#8(2.gK!~L$rb1$mI$D.2$ZJ$D$D$D$v8,y6I,x3I$0|,x3I$0|,x3J$0|$m8,x3K,z3K,b7\
K,Y4K#1#0(6^^#1#0(5^^(2.hJ#I(5#8(2.lK!ZM$rb1$mI$D.2$ZJ$D$D$D$v8,y6I,x3I$0|,x3I$0|,x3J$0|$m8,x3K,z\
3K,b7K,Y4K#1#0(6^^#1#0(5^^(2.hJ.vJ(5#8(2.uO!zO$rb1$mI$D.2$ZJ$D$D$D$v8,y6I,x3I$0|,x3I$0|,x3J$0|$m8\
,x3K,z3K,b7K,Y4K#1#0(6^^#1#0(5^^(2.hJ$mI$D.2$ZJ$D$D$D$v8,y6I,x3I$0|,x3I$0|,x3J$0|$m8,x3K,z3K,b7K,\
Y4K#1#0(6^^#1#0(5^^(2#C.pJ(5(5#8(2$f8$0$yD.jK$rb1$mI$D.2$ZJ$D$D$D$v8,y6I,x3I$0|,x3I$0|,x3J$0|$m8,\
x3K,z3K,b7K,Y4K#1#0(6^^#1#0(5^^(2#C.pJ(5#8(2(4!iN.uK!aP.sK!nO!hs2(H/
OAI.NumberTheory.Transcendence.Tensor.Flat.Cap.Frame.max_diff 7 l6&__1.r5#6#0#8.j6(5/A&__1.r5#6#0\
#7.u6(5/r1$aW2$0$4.d7#7#1(5/h2$fn2.ZA.Z7!wA#2(4/8&fv3.b7#7!m8.V!s9.~6.d7!yA(8/R$fn2.a2.hB!uB!WC(4\
/u3&hv3.V.~6#0.b7.d7!~E(6/
OAI.NumberTheory.Transcendence.Tensor.Flat.Cap.Frame.step 3 fF$x6$0.WC$d1$0$0$0.sB.gD.kD(6$hw3$D$\
0$W7.xA.cB$wL,vBF,yBF$hf3._1(1$hf3.y1(1(A(4/P$x6$0.iC$d1$0$0$0.sB.lF.pF(6$hw3$D$0$W7.xA.cB$wL,ZCF\
,eCF$hf3.v6(1$hf3.j8(1(A(4/t2&fr6$lM$mI$D.2$ZJ$D$D$D$v8,z2I,c3I$0|,c3I$0|,c3J$0|$m8,c3K,d3K,l3K,o\
3K#1#0(6^^#1#0(5^^(2.Z2.i8(5(1.a6!d9$lM$mI$D.2$ZJ$D$D$D$v8,z2I,c3I$0|,c3I$0|,c3J$0|$m8,c3K,d3K,l3\
K,o3K#1#0(6^^#1#0(5^^(2.Z2$mI$D.2$ZJ$D$D$D$v8,z2I,c3I$0|,c3I$0|,c3J$0|$m8,c3K,d3K,l3K,o3K#1#0(6^^\
#1#0(5^^(2#3.t6(5(5(1._5!c8.f5.h5!vI(9/
OAI.NumberTheory.Transcendence.Tensor.Flat.Cap.Pays.insert_le 4 e5$vF/y1$jn1$0$x2$e1$wT(4/qC!vJ/a\
3&or9.kF.yF.hG.rF.iF!bM.fF.YG#6!qL(A/
OAI.NumberTheory.Transcendence.Tensor.Flat.Cap.Pays.lower 6 r4$vF/y1$jn1$0$x2$e1$wT(4/d4&A#3#2$G$\
0$P.c9(3$Y1$V$0.iU$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.~8(2(2(2(2(2(3$G$0$t4$0$l5$0$m5$0$d6$0.~8(2(2(\
2(2.c9(3(4$V$0.iU$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.~8(2(2(2(2(2(3.c9(4$p5$0.~8$e1.p4.c9(5&cV.b9#1(\
2(4(4/S$F$0.XB.n7(3$ZF$0$v4,n7H&hV,WBH#0#3(3(4^/uF$xd2$D.gD.~J#4(4/~C&gYA#H$mI$D.2$ZJ$D$D$D$v8,X2\
I,kVI,sVI#1#0(5^^(2$w2$D$jB$D$Z8$D$a8$D$r9$D$q9$D.pW1(2(2(2(2(2#7(3#3(5(1$lM$mI$D.2$ZJ$D$D$D$v8,X\
2I,kVI,sVI#1#0(5^^(2$w2$D$jB$D$Z8$D$a8$D$r9$D$q9$D.pW1(2(2(2(2(2#7(3$mI$D.2$ZJ$D$D$D$v8,X2I,kVI,s\
VI#1#0(5^^(2#7#L(5(5(1,oPF,da1D,ma1E#0#A#9,rPF,mPF#1#D#8$lY1$D.s2$w2$D$jB$D$Z8$D$a8$D$r9$D$q9$D.p\
W1(2(2(2(2(2#7(3#7(4;nTF#4#B(H/
OAI.NumberTheory.Transcendence.Tensor.Flat.Cap.Step.attach 2 r~1$x1.xz1._z1!p_1!q~1(4/t8$Y1.sc2.l\
d2!Ye2!ie2(4/
OAI.NumberTheory.Transcendence.Tensor.Flat.Cap.abs_inner 5 vA&rr4.e2$s8$0$zW1.m4(3.c9!e7.k3!ZA(6/\
vO&rA.WZ1.eU.WW1!uY1.xV!oZ1(6/Z3&g5.ka1.eU!mc1.ma1(4/1&rc4.wa1.Yc1$Y6$0$t8$W5$iO$0.G.iL.e3#1(5(4!\
jb1.eU!tc1.yV!qZ1(8/5&sr4$oE$D$0.vR.bS$oM.d1.F$0|.vJ(3$wL.pS(7.cL$oE$D$0$W7.lJ$oM.d1.F$0|.vJ(3$wL\
.nL(7!sT$oE$D$0$W7.lJ$oM.d1.F$0|.vJ(3$wL$D$Y6$0$t8$W5$iO$0$D,yKH#5$q2$g_4$0$0$g1$g1,wLH,wLH,zLH,z\
LH$D$D,j4H,j4H$id1,d1H$0,FH$0|$g1$Ya2,FH,g1H,FH,y8I^(3,_MH(6$id1,d1H$0,FH$0|$g1$Ya2,FH,g1H,FH,y8I\
^(3,_MH(6(E$D,bIH$mX2$g_4$0$0$g1$g1,wLH,wLH,zLH,zLH$D$D,j4H,j4H$id1,d1H$0,FH$0|$g1$Ya2,FH,g1H,FH,\
y8I^(3,_MH(6$id1,d1H$0,FH$0|$g1$Ya2,FH,g1H,FH,y8I^(3,_MH(6(E$D$D$ug8$0$0$D$D$g1$g1,wLH,wLH,zLH,zL\
H,j4H,j4H$id1,d1H$0,FH$0|$g1$Ya2,FH,g1H,FH,y8I^(3,_MH(6$id1,d1H$0,FH$0|$g1$Ya2,FH,g1H,FH,y8I^(3,_\
MH(6(E(4#2#0(6(5(4^(7$oE$D$0$W7.lJ$oM.d1.F$0|.vJ(3$wL.YL(7!eR!zc1(8/
OAI.NumberTheory.Transcendence.Tensor.Flat.Cap.abs_projection 1 _D&gX5$oE$D$0$W7.X1$oM.s1.~1$0|.g\
2(3$wL.d4(7.~4$oE$D$0$W7.X1$oM.s1.~1$0|.g2(3$wL.d6(7!X7$zl1$G$0$P$oE$D$0$W7.X1$oM.s1.~1$0|.g2(3$w\
L.l9(7(3$Xr9!jC(8/
OAI.NumberTheory.Transcendence.Tensor.Flat.Cap.bound_zero_sum 5 s9$k2.u6.b7!i7$ya2$D#D.i4(3(4/x2$\
p4.aB$ya2$D#C.h4(3(2/wo1$_T.zk1;h~1F#T(3/h9&fi5#a1#Z1#Y1.ne2(4/sI&gi5#a1#Z1#Y1.hs2$w1.xu2#a1.us2.\
Xw2.xu2$E#b1#b1#b1$r4#b1$q7#b1$pG#b1,ae2H(2(2(2$E#b1#b1#b1$r4#b1$q7#b1$pG#b1,ae2H(2(2(2#C#0,gq2H(\
2#A#0,gn2H(2(6#8#0,jn2H(2(6^(5!lx2.bw2!fx2(8/
OAI.NumberTheory.Transcendence.Tensor.Flat.Cap.chain 3 Z6&mS#5$mI$D.2$ZJ$D$D$D$v8,m1I,v1I$0|,v1I$\
0|,v1J$0|$m8,v1K,x1K,j3K,_1K#1#0(6^^#1#0(5^^(2#4#6(5(1.n4!q5(3/v6&od6.p9#B$mI$D.2$ZJ$D$D$D$v8,m1I\
,v1I$0|,v1I$0|,v1J$0|$m8,v1K,x1K,j3K,_1K#1#0(6^^#1#0(5^^(2#A#C(5(1#1.nA!~B(5/YL$vF/
OAI.NumberTheory.Transcendence.Tensor.Flat.Cap.exists_mask 1 aB&gr6.v6!m9.z6!q9.s6!j9(6/
OAI.NumberTheory.Transcendence.Tensor.Flat.Cap.far 6 fU&oZ7.wN.lK!vO.wP.nK!rQ.uB!dU(8/vB&_6.zb1$f\
8$0.rN.Ze1.xb1(4!ce1.ya1!Xg1(5/gF&hC.sp1!fv1(2/qF&qZ7.v3.te2!yZ2.pY2.bc2.gd2!Wc2!Wf2(8/f7&sZ7$zl1\
$oE$D$0$W7.zU$oM.x1.a2$0|.dV(3$wL$D#8#4#0(2^(7#C#1$oE$D$0$W7.zU$oM.x1.a2$0|.dV(3$wL$D$rb1$mI$D,2H\
$ZJ$D$D$D$v8,x1J,a2J$0|,a2J$0|,a2K$0|$m8,a2L,b2L,o4L,o3L#1#0(6^^#1#0(5^^(2$w2$D$jB$D$Z8$D$a8$D$r9\
$D$q9$D$X6,x1H,a2H$0|,k2H(3(2(2(2(2(2,lY2H(3$mI$D,2H$ZJ$D$D$D$v8,x1J,a2J$0|,a2J$0|,a2K$0|$m8,a2L,\
b2L,o4L,o3L#1#0(6^^#1#0(5^^(2,lY2H#F(5(5#0(2^(7$oE$D$0$W7.zU$oM.x1.a2$0|.dV(3$wL$D$rb1$mI$D,2H$ZJ\
$D$D$D$v8,x1J,a2J$0|,a2J$0|,a2K$0|$m8,a2L,b2L,o4L,o3L#1#0(6^^#1#0(5^^(2$w2$D$jB$D$Z8$D$a8$D$r9$D$\
q9$D$X6,x1H,a2H$0|,k2H(3(2(2(2(2(2,lY2H(3,ef2H(5#0(2^(7!em2(7/4&rZ7$lM$mI$D.2$ZJ$D$D$D$v8,x1I,a2I\
$0|,a2I$0|,a2J$0|$m8,a2K,b2K,o4K,o3K#1#0(6^^#1#0(5^^(2$w2$D$jB$D$Z8$D$a8$D$r9$D$q9$D$X6.x1.a2$0|.\
k2(3(2(2(2(2(2.lY2(3.ef2(5(1$lY1$D.Z6$w2$D$jB$D$Z8$D$a8$D$r9$D$q9$D$X6.x1.a2$0|.k2(3(2(2(2(2(2.lY\
2(3.lY2(4!bg2$lM$mI$D.2$ZJ$D$D$D$v8,x1I,a2I$0|,a2I$0|,a2J$0|$m8,a2K,b2K,o4K,o3K#1#0(6^^#1#0(5^^(2\
$w2$D$jB$D$Z8$D$a8$D$r9$D$q9$D$X6.x1.a2$0|.k2(3(2(2(2(2(2.lY2(3$mI$D.2$ZJ$D$D$D$v8,x1I,a2I$0|,a2I\
$0|,a2J$0|$m8,a2K,b2K,o4K,o3K#1#0(6^^#1#0(5^^(2.lY2#E(5(5(1$zl1$oE$D$0$W7.zU$oM.x1.a2$0|.dV(3$wL$\
D$rb1$mI$D,2H$ZJ$D$D$D$v8,x1J,a2J$0|,a2J$0|,a2K$0|$m8,a2L,b2L,o4L,o3L#1#0(6^^#1#0(5^^(2$w2$D$jB$D\
$Z8$D$a8$D$r9$D$q9$D$X6,x1H,a2H$0|,k2H(3(2(2(2(2(2,lY2H(3$mI$D,2H$ZJ$D$D$D$v8,x1J,a2J$0|,a2J$0|,a\
2K$0|$m8,a2L,b2L,o4L,o3L#1#0(6^^#1#0(5^^(2,lY2H#F(5(5#0(2^(7!Xh2$oE$D$0$W7.zU$oM.x1.a2$0|.dV(3$wL\
$D$rb1$mI$D,2H$ZJ$D$D$D$v8,x1J,a2J$0|,a2J$0|,a2K$0|$m8,a2L,b2L,o4L,o3L#1#0(6^^#1#0(5^^(2$w2$D$jB$\
D$Z8$D$a8$D$r9$D$q9$D$X6,x1H,a2H$0|,k2H(3(2(2(2(2(2,lY2H(3,ef2H(5#0(2^(7!Yi2#C!jm2(B/
OAI.NumberTheory.Transcendence.Tensor.Flat.Cap.frame 22 vA$ro1$0$iI$e1.v8!i9!tA(6/X8$wm1$0$t_1(2/\
A$cB.fG.iG.fG&ql7,XDH,sEH#0(3^.iG&rl7,XDH,sEH#0(3^(4/a3$cB.cK.fK.cK&sl7,XDH,sEH#0(3^.fK&tl7,XDH,s\
EH#0(3^(4/z1$nuC$0$W5$zE!ZJ.jN.rM(6/0!fO/m5&ul7.cN.gN!qT(3/aI$Y1$F$D.vk1#0(3$F$D#L.u7(3$wn3$D.x4#\
0#L(4#1(4/B&0$iO$0$D._C#0$m1$D%0$i2$D$eG$D$Z8$D$a8$D$r9$D$q9$D.qD(2(2(2(2(2(2(3(5!hm1$iO$0$D.X4$d\
1$D$D$D$aI$D$yJ$D$eD$D$cE$D$X6.q1.z1$0|.v4(3(2(2(2(2#0#L(6#L(5!Zm1(4/_6&vl7#0$G$0$iL$0.la1(2.Wp1(\
3.Wp1!gt1$iO$0$D.X4$c7$0$D$D$Y9$0$D$WE.q1$0.z1$0|.ao1(4(3$E$0$0$0.pJ#0$G$0$P.Wp1(3(6$d1$D$D$D$aI$\
D$yJ$D$eD$D$cE$D$X6.q1.z1$0|.v4(3(2(2(2(2#8#M(6(6#M(5!~s1(6/u5$Y1$F$D$M$D$D$D$p8$D$pk1$D$lW1$D$pO\
$D$Zf1$D.in1(2(2(2(2(2.cu1#M(6#M(3$F$D.cu1$m1$D%0$i2$D$xm1$D$lW1$D$pO$D$Zf1$D.in1(2(2(2(2(2(3(3$y\
~5$D$Zf1$D.in1(2$wm1$D$t~2$D$w_2$D$Y~2$D.x4(2(2(2(2.cu1#M(5!pw1(4/8!az1/vG!ck2/iD&xl7.oZ2.lW2.uW2\
$iO$0$D.X4$d1$D$D$D$aI$D$yJ$D$eD$D$cE$D$X6.q1.z1$0|.v4(3(2(2(2(2#1#Q(6#Q(5.qW2$iO$0$D.X4$d1$D$D$D\
$aI$D$yJ$D$eD$D$cE$D$X6.q1.z1$0|.v4(3(2(2(2(2#1#Q(6.oW2(5!dm2#F(8/9&wl7.oZ2.lW2#F.qW2$iO$0$D.X4$d\
1$D$D$D$aI$D$yJ$D$eD$D$cE$D$X6.q1.z1$0|.v4(3(2(2(2(2#1#Q(6#Q(5$iO$0$D.X4$d1$D$D$D$aI$D$yJ$D$eD$D$\
cE$D$X6.q1.z1$0|.v4(3(2(2(2(2#1#Q(6.oW2(5$G$0$P.wW2(3!rx2(8/_8&_l7$iO$0$D.X4$c7$0$D$D$Y9$0$D$WE.q\
1$0.z1$0|.ao1(4(3$E$0$0$0.pJ#0$G$0$P.jy2(3(6$d1$D$D$D$aI$D$yJ$D$eD$D$cE$D$X6.q1.z1$0|.v4(3(2(2(2(\
2#A#O(6(6#O(5#0$G$0$P.jy2(3$iO$0$D.X4$d1$D$D$D$aI$D$yJ$D$eD$D$cE$D$X6.q1.z1$0|.v4(3(2(2(2(2#A#O(6\
#O(5!zX3$iO$0$D.X4$d1$D$D$D$aI$D$yJ$D$eD$D$cE$D$X6.q1.z1$0|.v4(3(2(2(2(2#A#O(6.z_1(5#D(7/0&zl7$iO\
$0$D.X4$c7$0$D$D$Y9$0$D$WE.q1$0.z1$0|.ao1(4(3$E$0$0$0.pJ#0$G$0$P.jy2(3(6$d1$D$D$D$aI$D$yJ$D$eD$D$\
cE$D$X6.q1.z1$0|.v4(3(2(2(2(2#A#O(6(6.z_1(5#0$G$0$P$iO$0$D.X4$d1$D$D$D$aI$D$yJ$D$eD$D$cE$D$X6.q1.\
z1$0|.v4(3(2(2(2(2#A#O(6#O(5(3$iO$0$D.X4$d1$D$D$D$aI$D$yJ$D$eD$D$cE$D$X6.q1.z1$0|.v4(3(2(2(2(2#A#\
O(6.z_1(5!WX3#D$iO$0$D.X4$c7$0$D$D$Y9$0$D$WE.q1$0.z1$0|.ao1(4(3$E$0$0$0.pJ#0$G$0$P.jy2(3(6$d1$D$D\
$D$aI$D$yJ$D$eD$D$cE$D$X6.q1.z1$0|.v4(3(2(2(2(2#A#O(6(6#O(5$iO$0$D.X4$d1$D$D$D$aI$D$yJ$D$eD$D$cE$\
D$X6.q1.z1$0|.v4(3(2(2(2(2#A#O(6#O(5!za3(9/3&yl7.qy2#D.sy2#0$G$0$P.jy2(3.xy2.jy2!Wb3(8/g2&Wm7.fb3\
#6#1$G$0$P.nW3(3(4/0&~l7.ab3#1$G$0$P.nW3(3.fb3#0!jd3(6/w2!Zg3/e4&uJ.zh3!nk3(2/
OAI.NumberTheory.Transcendence.Tensor.Flat.Cap.integ 2 a4$nm2/m7$if3/
OAI.NumberTheory.Transcendence.Tensor.Flat.Cap.le_shared 8 t4$a_1#6#5#B(3/lA$Xi5#A#9#8#7#6#5#4#3#\
2#1(A/s6!zL/G!kM/I$a_1#C#B#5(3/W3$a_1#C#B#5(3/c3&vG.j7$wZ2.W3.t8.n6!eT(6/0$Y1.xB.lB!dC!gT(4/
OAI.NumberTheory.Transcendence.Tensor.Flat.Cap.moment_pos 8 g8$to1.j2$~G$4$6.X5(5/g2$to1.j2$~G$4$\
6.k9(5/k5$sG/b3$ri6$0$~G$4$6.iI(5/g3&8/r2$x1.kB.cO!dP#0(4/0$x1.cO.mO!wO!hP(4/0$x1.eN.iN!vN!iP(4/
OAI.NumberTheory.Transcendence.Tensor.Flat.Cap.pays 1 yX3&pr9.rj2._j2.kk2.uj2.wj2.nk2#F!tX3(8/
OAI.NumberTheory.Transcendence.Tensor.Flat.Cap.preserving 3 Z9$if3/X1$nm2/j3$nm2/
OAI.NumberTheory.Transcendence.Tensor.Flat.Cap.projection 3 jF&cz2.t5.o9.s9!hF.W3.cD!iE.Y9.b9.h9.\
j9!nE(C/u1&bz2.aG.o9.b9.s9.j9!lG.o4.vG!YH.Y9.h9!aH.m4!jG(E/X7&az2.XB.b9.bB.j9.Y9.h9.s9.xA!_N.m4.o\
4!cH.W3.t5!jF.u4.w4!sJ(I/
OAI.NumberTheory.Transcendence.Tensor.Flat.Cap.projection_ae 3 bB$if3/X1$nm2/u3$Y_4$0$D.XA.t6.b8.\
l8#0#2(8/
OAI.NumberTheory.Transcendence.Tensor.Flat.Cap.range_three 15 a7&X6#3#4#1(3/z1&X6#2#4#0(3/y4&X6#4\
#3#0(3/p7&jv3.Z2.hC!ZD.r4#4!aC#3!WE#5(9/c1&X6#3#4#0(3/a2&kv3.r4#3!cM.Z2#4!xM#5(7/4&iv3.i2.h7!f8.Z\
2#4#3!b7#2!Z9.Z1.d2!XP(C/d6&lv3#6.qR.wR.jB.~R!gV.mR!gT.rR!YV(A/y4&YW1#5.hQ#1#4!kX1(5/~1&nv3.pX1.e\
Y1!~Y1#4.Z2.z4.jB!ga1(8/1&mv3.hQ#4!kX1.mQ.jB.Z2.z4!gc1(8/_1&YW1#5.hQ#1#3!vc1(5/w1&ov3#3._c1.z4.jB\
.Z2!ie1(6/1&mv3.hQ#3!vc1.mQ.jB.Z2.z4!cg1(8/2&mv3.sP.rP!eW1.uP.Z2.d2.i2!fg1(8/
OAI.NumberTheory.Transcendence.Tensor.Flat.Cap.width_pair 2 h5$rX2$D#0(2/a5&hi5.f6!n8.i6.h3!Z9(5/
OAI.NumberTheory.Transcendence.Tensor.Flat.Cap.width_triangle 10 WE$Z_1.WD$vY3$D.z1#3.~C(4#4#0(4/\
P$Z_1.~C$cZ3$D#2(2#3#0(4/L$Z_1.WD$vY3$D.z1#3.~C(4#4.t3(4/P$Z_1.~C$cZ3$D#2(2#3.t3(4/M&_2$rb1$mI$D.\
2$ZJ$D$D$D$v8,RI,a1I$0|,a1I$0|,a1J$0|$m8,a1K,c1K,l1K,o1K#1#0(6^^#1#0(5^^(2#3.~C(5$w2$D$jB$D$Z8$D$\
a8$D$r9$D$q9$D$X6.R.a1$0|.l3(3(2(2(2(2(2#0(3(2$f8$0$yD$iO$0$D.~5#3$w2$D$jB$D$Z8$D$a8$D$r9$D$q9$D$\
X6.R.a1$0|.l3(3(2(2(2(2(2#0(3(5$rb1.~C$w2$D$jB$D$Z8$D$a8$D$r9$D$q9$D$X6.R.a1$0|.l3(3(2(2(2(2(2#0(\
3(2(4!gG.kC!WH(5/h2&pd6.uB$f8$0$yD$w2$0$wB.X8(3$f8$0$yD$w2$0$wB.a8(3$w2$0$wB.g8(3(4(4.c8.i8.n8!fH\
.v2$f8$0$yD.X8$rb1$mI$D.2$ZJ$D$D$D$v8,RI,a1I$0|,a1I$0|,a1J$0|$m8,a1K,c1K,l1K,o1K#1#0(6^^#1#0(5^^(\
2#3.~C(5#0(2(4!WE$rb1#1$w2$D$jB$D$Z8$D$a8$D$r9$D$q9$D$X6.R.a1$0|.l3(3(2(2(2(2(2#0(3(2$f8$0$yD$iO$\
0$D.~5#4$w2$D$jB$D$Z8$D$a8$D$r9$D$q9$D$X6.R.a1$0|.l3(3(2(2(2(2(2#0(3(5$rb1$mI$D.2$ZJ$D$D$D$v8,RI,\
a1I$0|,a1I$0|,a1J$0|$m8,a1K,c1K,l1K,o1K#1#0(6^^#1#0(5^^(2#3.~C(5$w2$D$jB$D$Z8$D$a8$D$r9$D$q9$D$X6\
.R.a1$0|.l3(3(2(2(2(2(2#0(3(2(4!mF!aF$Y6$0$t8$W5$iO$0$D.~5$d1$D$D$D$aI$D$yJ$D$eD$D$cE$D$X6.R.a1$0\
|.l3(3(2(2(2(2#4#3(6#0(5(4!lI$Y6$0$t8$W5$iO$0$D.~5$d1$D$D$D$aI$D$yJ$D$eD$D$cE$D$X6.R.a1$0|.l3(3(2\
(2(2(2#2#4(6#0(5(4!YJ$Y6$0$t8$W5$iO$0$D.~5$d1$D$D$D$aI$D$yJ$D$eD$D$cE$D$X6.R.a1$0|.l3(3(2(2(2(2#3\
#2(6#0(5(4!uI!YH(K/h5$nm2/q4$tA$0$W7(2/w9&qd6$oE$D$0$W7.XN$oM.R.a1$0|.wJ(3$wL$D$rb1#7$w2$D$jB$D$Z\
8$D$a8$D$r9$D$q9$D$X6,RH,a1H$0|,l3H(3(2(2(2(2(2#0(3(2^(7$oE$D$0$W7.XN$oM.R.a1$0|.wJ(3$wL.iV(7#2$o\
E$D$0$W7.XN$oM.R.a1$0|.wJ(3$wL$D$M$0$0$0,r2H$rb1#7#0(2$rb1#7$w2$D$jB$D$Z8$D$a8$D$r9$D$q9$D$X6,RH,\
a1H$0|,l3H(3(2(2(2(2(2#0(3(2(6^(7!Xd1$oE$D$0$W7.XN$oM.R.a1$0|.wJ(3$wL$D$M$0$0$0,eVH$Y6$0$t8,qTH$i\
O$0$D,~5H$d1$D$D$D$aI$D$yJ$D$eD$D$cE$D$X6,RH,a1H$0|,l3H(3(2(2(2(2#A#9(6#0(5(4$Y6$0$t8,qTH$iO$0$D,\
~5H$d1$D$D$D$aI$D$yJ$D$eD$D$cE$D$X6,RH,a1H$0|,l3H(3(2(2(2(2#9#8(6#0(5(4(6^(7$oE$D$0$W7.XN$oM.R.a1\
$0|.wJ(3$wL$D$Y6$0$t8,qTH$iO$0$D,~5H$d1$D$D$D$aI$D$yJ$D$eD$D$cE$D$X6,RH,a1H$0|,l3H(3(2(2(2(2#A#9(\
6#0(5(4^(7$oE$D$0$W7.XN$oM.R.a1$0|.wJ(3$wL$D$Y6$0$t8,qTH$iO$0$D,~5H$d1$D$D$D$aI$D$yJ$D$eD$D$cE$D$\
X6,RH,a1H$0|,l3H(3(2(2(2(2#9#8(6#0(5(4^(7!eY1$oE$D$0.xZ1.ea1$oM.R.a1$0|.wJ(3$wL$D$M$0$0$0,r2H$M$0\
$0$0,r2H$Y6$0$t8$W5$iO$0$D,~5H$d1$D$D$D$aI$D$yJ$D$eD$D$cE$D$X6,RH,a1H$0|,l3H(3(2(2(2(2#A#9(6#0(5(\
4$Y6$0$t8$W5$iO$0$D,~5H$d1$D$D$D$aI$D$yJ$D$eD$D$cE$D$X6,RH,a1H$0|,l3H(3(2(2(2(2#9#8(6#0(5(4(6$Y6$\
0$t8$W5$iO$0$D,~5H$d1$D$D$D$aI$D$yJ$D$eD$D$cE$D$X6,RH,a1H$0|,l3H(3(2(2(2(2#8#A(6#0(5(4(6^(7$oE$D$\
0$W7.XN$oM.R.a1$0|.wJ(3$wL$D$Y6$0$t8,qTH$iO$0$D,~5H$d1$D$D$D$aI$D$yJ$D$eD$D$cE$D$X6,RH,a1H$0|,l3H\
(3(2(2(2(2#8#A(6#0(5(4^(7!jZ1$oE$D$0$W7.XN$oM.R.a1$0|.wJ(3$wL$D$t2$0$0$0,b4H$M$0$0$0,r2H$M$0$0$0,\
r2H$Y6$0$t8$W5$iO$0$D,~5H$d1$D$D$D$aI$D$yJ$D$eD$D$cE$D$X6,RH,a1H$0|,l3H(3(2(2(2(2#A#9(6#0(5(4$Y6$\
0$t8$W5$iO$0$D,~5H$d1$D$D$D$aI$D$yJ$D$eD$D$cE$D$X6,RH,a1H$0|,l3H(3(2(2(2(2#9#8(6#0(5(4(6$Y6$0$t8$\
W5$iO$0$D,~5H$d1$D$D$D$aI$D$yJ$D$eD$D$cE$D$X6,RH,a1H$0|,l3H(3(2(2(2(2#8#A(6#0(5(4(6,l7H(6^(7#1!db\
1$zl1(G/wL&rd6$zl1$oE$D$0$W7.XN$oM.R.a1$0|.wJ(3$wL.dX1(7$oE$D$0$W7.XN$oM.R.a1$0|.wJ(3$wL$D$Y6$0$t\
8,qTH$iO$0$D,~5H$d1$D$D$D$aI$D$yJ$D$eD$D$cE$D$X6,RH,a1H$0|,l3H(3(2(2(2(2#B#A(6#0(5(4^(7$oE$D$0$W7\
.XN$oM.R.a1$0|.wJ(3$wL$D$Y6$0$t8,qTH$iO$0$D,~5H$d1$D$D$D$aI$D$yJ$D$eD$D$cE$D$X6,RH,a1H$0|,l3H(3(2\
(2(2(2#A#9(6#0(5(4^(7$oE$D$0$W7.XN$oM.R.a1$0|.wJ(3$wL$D$Y6$0$t8,qTH$iO$0$D,~5H$d1$D$D$D$aI$D$yJ$D\
$eD$D$cE$D$X6,RH,a1H$0|,l3H(3(2(2(2(2#9#B(6#0(5(4^(7#0$lM$mI$D.2$ZJ$D$D$D$v8,RI,a1I$0|,a1I$0|,a1J\
$0|$m8,a1K,c1K,l1K,o1K#1#0(6^^#1#0(5^^(2#A$mI$D.2$ZJ$D$D$D$v8,RI,a1I$0|,a1I$0|,a1J$0|$m8,a1K,c1K,\
l1K,o1K#1#0(6^^#1#0(5^^(2#9.kd1(5(5(1!ye1.Ye1.bf1.ef1.if1!eg1.yg1!~h1.ci1!Yj1.fj1!~j1!oq1!cs1!gt1\
(M/
OAI.NumberTheory.Transcendence.Tensor.Flat.Push.formula 2 dH$uX1#I,sGF.cF.fF.YF(5/q4$uX1#I,sGF.oK\
.rK.lK(5/
OAI.NumberTheory.Transcendence.Tensor.Flat.Push.sh_drop 1 jH$x6#A.sC.eG!cH(4/
OAI.NumberTheory.Transcendence.Tensor.Flat.Push.sh_wire 1 oH$x6#A.uB.iG!hH(4/
OAI.NumberTheory.Transcendence.Tensor.Flat.Push.wire_mul 2 bF!aF/P!sF/
OAI.NumberTheory.Transcendence.Tensor.Flat.Tight.overhead 12 sJ.aF/W7$Wr9#4#A#9.~N.bO$y1$uc2!tK#8\
#2#1#3(C/t7$rX2$D#4(2/M&qr9$lM$mI$D.M$ZJ$D$D$D$v8,r7I,_7I$0|,_7I$0|,_7J$0|$m8,_7K,W8K,g9K,Z8K#1#0\
(6^^#1#0(5^^(2#4.~W1(5(1.dX1!bZ1!WZ1.WX1!nY1(6/i3&rr9.mb1#0.ja1!nc1#H$mI$D.M$ZJ$D$D$D$v8,r7I,_7I$\
0|,_7I$0|,_7J$0|$m8,_7K,W8K,g9K,Z8K#1#0(6^^#1#0(5^^(2#5.hW1(5(1!ib1$lM$mI$D.M$ZJ$D$D$D$v8,r7I,_7I\
$0|,_7I$0|,_7J$0|$m8,_7K,W8K,g9K,Z8K#1#0(6^^#1#0(5^^(2#5.hW1(5(1!qb1(8/f2$Xi5#J#I.cd1.kd1$y1$uc2!\
tK#H#B#A(A/_7&tr9$Yi5#K#J.kc1$y1$uc2.xk1$mI$D.M$ZJ$D$D$D$v8,r7I,_7I$0|,_7I$0|,_7J$0|$m8,_7K,W8K,g\
9K,Z8K#1#0(6^^#1#0(5^^(2#5$lc1$D$D$D$v8,r7I,_7I$0|,_7I$0|,_7J$0|$m8,_7K,W8K,g9K,Z8K#1#0(6^^#1#0(5\
^^#8#5(4(5(7$lM$mI$D.M$ZJ$D$D$D$v8,r7I,_7I$0|,_7I$0|,_7J$0|$m8,_7K,W8K,g9K,Z8K#1#0(6^^#1#0(5^^(2#\
5$lc1$D$D$D$v8,r7I,_7I$0|,_7I$0|,_7J$0|$m8,_7K,W8K,g9K,Z8K#1#0(6^^#1#0(5^^#8#5(4(5(1.qd1$Yi5#K#J.\
kc1$y1$uc2.xk1$lc1$D$D$D$v8,r7I,_7I$0|,_7I$0|,_7J$0|$m8,_7K,W8K,g9K,Z8K#1#0(6^^#1#0(5^^#8#5(4(7$l\
M$lc1$D$D$D$v8,r7I,_7I$0|,_7I$0|,_7J$0|$m8,_7K,W8K,g9K,Z8K#1#0(6^^#1#0(5^^#8#5(4(1#0#H$lc1$D$D$D$\
v8,r7I,_7I$0|,_7I$0|,_7J$0|$m8,_7K,W8K,g9K,Z8K#1#0(6^^#1#0(5^^#8#5(4(1!ll1#H$mI$D.M$ZJ$D$D$D$v8,r\
7I,_7I$0|,_7I$0|,_7J$0|$m8,_7K,W8K,g9K,Z8K#1#0(6^^#1#0(5^^(2#5$lc1$D$D$D$v8,r7I,_7I$0|,_7I$0|,_7J\
$0|$m8,_7K,W8K,g9K,Z8K#1#0(6^^#1#0(5^^#8#5(4(5(1!tm1$ci5(B/U&sr9#H$lc1$D$D$D$v8,r7I,_7I$0|,_7I$0|\
,_7J$0|$m8,_7K,W8K,g9K,Z8K#1#0(6^^#1#0(5^^#8#5(4(1$lM$lc1$D$D$D$v8,r7I,_7I$0|,_7I$0|,_7J$0|$m8,_7\
K,W8K,g9K,Z8K#1#0(6^^#1#0(5^^#8#5(4(1!un1#H$mI$D.M$ZJ$D$D$D$v8,r7I,_7I$0|,_7I$0|,_7J$0|$m8,_7K,W8\
K,g9K,Z8K#1#0(6^^#1#0(5^^(2#5$lc1$D$D$D$v8,r7I,_7I$0|,_7I$0|,_7J$0|$m8,_7K,W8K,g9K,Z8K#1#0(6^^#1#\
0(5^^#8#5(4(5(1$lM$mI$D.M$ZJ$D$D$D$v8,r7I,_7I$0|,_7I$0|,_7J$0|$m8,_7K,W8K,g9K,Z8K#1#0(6^^#1#0(5^^\
(2#5$lc1$D$D$D$v8,r7I,_7I$0|,_7I$0|,_7J$0|$m8,_7K,W8K,g9K,Z8K#1#0(6^^#1#0(5^^#8#5(4(5(1!ym1(6/X2!\
yp1/Q!tq1/_2$a_1$y1$uc2#5(3/W1!tu1/
OAI.NumberTheory.Transcendence.Tensor.Flat.Tight.triangle 8 b6$xd2$D.j2#3.p3(4/eG$vF/y1$jn1$0$x2$\
e1$wT(4/p7&gr6.~S!iU.ZT!mU.yS!fU(6/pD&gr6.ri1!ij1.vi1!mj1.oi1!fj1(6/4&hYA.Zg1.th1.tQ#F.fg1#2.wf1.\
_f1._g1!oh1!rj1(B/p2!hm1/n6&iYA.xj1.km1.ik1#G!ys1(5/
OAI.NumberTheory.Transcendence.Tensor.Flat.log_two 1 a3&gn1/
OAI.NumberTheory.Transcendence.Tensor.Flat.val_sh 2 gA$sg5$D#9.k2#8#7.~1.v2#6.l8#0.k6#3#2#1(E/c1!\
eB/
OAI.NumberTheory.Transcendence.Tensor.Flat.width_scale 9 qC#1/4!qC/k5#2/3!eI/l5$mo1.bC.~G.oC$0.pI\
.nH(6/b2$mo1.rO.vP#1$0._P.XQ(6/W2&ir6$zl1$oE$D$0.g8.x8$oM.u1.Y2$0|.c4(3$wL.cB(7$oE$D$0.g8.x8$oM.u\
1.Y2$0|.c4(3$wL.xF(7!yR$oE$D$0$W7.y3$oM.u1.Y2$0|.c4(3$wL$D$rb1$kH$D$D#5$D$c7$0$D$D$Y9$0$D$WE,u1I$\
0,Y2I$0|,l2I(4(3#4#0(6^#4(5#0(2^(7!XO(6/l4&jr6$zl1$oE$D$0$W7.y3$oM.u1.Y2$0|.c4(3$wL$D$rb1$kH$D$D#\
5$D$c7$0$D$D$Y9$0$D$WE,u1I$0,Y2I$0|,l2I(4(3#4#0(6^#4(5#0(2^(7!sU$oE$D$0.g8.x8$oM.u1.Y2$0|.c4(3$wL\
.cB(7!iW1(5/4&hr6$zl1$oE$D$0$W7.y3$oM.u1.Y2$0|.c4(3$wL$D$rb1$kH$D$D#4$D$c7$0$D$D$Y9$0$D$WE,u1I$0,\
Y2I$0|,l2I(4(3#3#0(6^#3(5#0(2^(7$oE$D$0.g8.x8$oM.u1.Y2$0|.c4(3$wL.r9(7!rW1.b3$oE$D$0$W7.y3$oM.u1.\
Y2$0|.c4(3$wL.r5(7!n6#1!oA(9/
OAI.NumberTheory.Transcendence.Tensor.Layout.At.pure 2 lF!kF/K$p4.iD$rX2#8#2(2(2/
OAI.NumberTheory.Transcendence.Tensor.Layout.Pure.contract 4 ub1!lb1/u2$k2._d1.be1!ke1#0(4/p4!zi1\
/uB!zu1/
OAI.NumberTheory.Transcendence.Tensor.Layout.Pure.factor 2 tX1$en7#P.dQ#4#I#G!qX1#2(7/o7$x6#J$E#J\
#J#J.jH#A.zc1(6.gZ1$xK#J.iH#A#A.zc1.fZ1$_6#J#A(2!af1(8(4/
OAI.NumberTheory.Transcendence.Tensor.Layout.Pure.hom 1 YN!qL/
OAI.NumberTheory.Transcendence.Tensor.Layout.Pure.mul 1 bn1$xK#N.lT.Zj1.rd1.Zk1.bf1!om1!an1(8/
OAI.NumberTheory.Transcendence.Tensor.Layout.Res.tmul 3 Z8!Y8/w4$x1.gC.i9!wC#4(4/bA$x1.lM.kJ!WN#7\
(4/
OAI.NumberTheory.Transcendence.Tensor.Layout.comap._proof_2 1 W5$pr4#3#4,JE$Yr9#5#4#2#0(4,W2F(5/
OAI.NumberTheory.Transcendence.Tensor.Layout.local_equiv_iff 1 k7$p4.b5$Zr9#6#4#5#2#1(5(2/
OAI.NumberTheory.Transcendence.Tensor.Layout.map_congr 2 h6$~Z6.t4.Z5.d2$ap1#A.r4.X5#4!b6(5(4/o1$\
p4.d2$ar9#B#9#8#1#0#3#2(7(2/
OAI.NumberTheory.Transcendence.Tensor.Layout.map_id 1 o3$i3.b1.g1!g3(3/
OAI.NumberTheory.Transcendence.Tensor.Layout.pure_const 1 vB!uB/
OAI.NumberTheory.Transcendence.Tensor.Layout.pure_eq 2 WZ1!~Y1/N$rB#C.rW1.iU.XX1.lU.xA.~C!lZ1(8/
OAI.NumberTheory.Transcendence.Tensor.Layout.pure_prod 2 pA$_o7#9#C#4#5#A.X8.v7#3(8/Z2$al1#8.x6#4\
#3(4/
OAI.NumberTheory.Transcendence.Tensor.Layout.res_pull_contract 3 l7!k7/ZT!oa1/dA$uX1#L,ek1F.wh1.b\
i1.th1(5/
OAI.NumberTheory.Transcendence.Tensor.Layout.res_pull_mul 1 bA$rj2#B$s7$jq1.x2$~v2.W4(6/
OAI.NumberTheory.Transcendence.Tensor.Layout.subsingle._proof_1 1 M$yh6#1(1/
OAI.NumberTheory.Transcendence.Tensor.Layout.sum_shared_kernel 7 Yu1$k2.er1.pr1!yr1!Xu1(4/lL#5#3.\
ri2(2/w6$fz5.mW2;aq2F.zp2(3/X1$kF#R#S.jY2.YY2(4/eB$rj2#S.nX2.nt2.bd2.qv2.ju2(6/m1!ZY3/zd1!cg4/
OAI.NumberTheory.Transcendence.Tensor.Tropical.Compatible.catalytic_comparison 3 YI&ii5.eG#1.fH.Z\
E#0.dD.kD!~E.aF.fD!bG!yH(C/n2&m7.kD.fD!iK.dD.pK(5/c1&ji5.dD.kD.fD!qK(4/
OAI.NumberTheory.Transcendence.Tensor.Tropical.Compatible.extend 4 cZ1&Yt1.lW1#0#F(3/tF&lr6.ik1#O\
.of1#7!uo1.ki1#9.ii1!gl1(9/2&kr6.ig1.of1.qf1!gh1.th1._k1.ki1!zi1!Zi1#7#O!_o1(C/iC&mr6.hy1.ik1.kx1\
!ez1.kz1.of1.qt1!q_1!c~1#P#A.ii1!gl1(D/
OAI.NumberTheory.Transcendence.Tensor.Tropical.Compatible.iterates 2 pA&Xm7#2(1/Y9&Ym7#2(1/
OAI.NumberTheory.Transcendence.Tensor.Tropical.Compatible.total_consistent 2 wP&pm2#E#G#9#7(4/Q&l\
j2#5#7#0#G(4/
OAI.NumberTheory.Transcendence.Tensor.Tropical.Constraints.pow 3 h6&pA.~2.e6#3(3/5&oA.~2#3!h6(3/l\
6&oT.WA#5(2/
OAI.NumberTheory.Transcendence.Tensor.Tropical.Constraints.pow_upper 3 h6&pA.~2.e6#3(3/5&oA.~2#3!\
h6(3/y6&oT.jA#5(2/
OAI.NumberTheory.Transcendence.Tensor.Tropical.IsPrice.one 1 h5&Ze8.d2.s1!f5!r3(4/
OAI.NumberTheory.Transcendence.Tensor.Tropical.IsPrice.pow 3 k7&we8.~4!q5._2!i5.W3.Y3!X7(7/~8&~e8\
.n8.kB$X1$0.lC.i8(3$ds1$0.d6#1.i8(4$mc3$0.d6(2.p8(6/1&_e8.nA.kB.p8#0.f9!fB.n8!kG(8/
OAI.NumberTheory.Transcendence.Tensor.Tropical.IsPrice.scale 2 u6&zX7.y3.e4.h4!o5#3(5/d3&dv3#3.m7\
.i7!w9.a7!d8(6/
OAI.NumberTheory.Transcendence.Tensor.Tropical.TotalOrder.normalize 4 WG&qm2.dD.nC!rD.u9.w9!nB.XA\
!yF(8/iH&rm2.nS.pP.fQ.hQ!hX1.cQ!xW1(7/XA&sm2.dD.nC!rD.~b1.pb1!dc1.he1!bf1.pP.hQ!jb1.fQ!wa1.cQ!dh1\
(F/y9&tm2$X1$0.lC.y5(3.Wp1!kq1!hr1.hq1(5/
OAI.NumberTheory.Transcendence.Tensor.Tropical.TotalOrder.pow_reflect 2 p5&xm2#2#3#0(3/l4$rn3#B.i\
6#7#3(4/
OAI.NumberTheory.Transcendence.Tensor.Tropical.isPrice_zero 1 g2&ki5/
OAI.NumberTheory.Transcendence.Tensor.Tropical.le_of_amortized 2 Z8$sU$0$g1$e1$v5$fB#1(6/z6&tZ7#6\
#7#3(3/
OAI.NumberTheory.Transcendence.Tensor.WireGeometry.Family.plane 12 ~q1&ur9$f8$0$yD,aBF,yn1F(4.z6,\
eBF#1,WBF,kBF;uq1F,mBF;np1F,ZBF;vp1F$mN$0$4,aBF,yn1F(4(C/rG$Y7.ms1.ps1&vr9.xK,uu1F;zY2F.gs1.tP;hY\
2F(6&wr9.tP.xK.gs1;kb2F(4(4/r1&lL$G$0$P.hu1(3$Y1$V$0.z7$m1$0%0$i2$0$u2$0.lp2(2(2(3$G$0.r_1.hu1(3(\
4$V$0.z7$m1$0%0$i2$0$u2$0.lp2(2(2(3.hu1(4$p5$0.n_1$e1.wc2.hu1(5#2(4#1!Zd2(4/~C&yr9.kn2.gn2!yo2$G$\
0$P.gn2(3$_5$0.n_1.gn2!aq2(4#B(6/1&xr9.cm2.hm2!Wn2#B$G$0$iL$0.nd2(2.gn2(3.kn2!Zo2!hq2(8/i6&_r9.zq\
2.po2!js2$G$0$P.po2(3$_5$0.n_1.po2!nw2(4#C(6/0&zr9.pq2#C$G$0$iL$0.nd2(2.po2(3.zq2!rr2.po2!ww2(7/e\
D&~r9#I.gZ3.jZ3#0(4/g1&Ws9.fe3#I.gZ3.da3#0.jZ3#1(7/Y9&Xs9#J.lg3.pg3#0.sn3.rm3#3.lj3!do3.ve3!pn3.f\
j3.ij3!km3(E/I&Ys9.ve3.vj3#J#1.fj3.ij3#2(7/Z2&Zs9.ij3#J.lg3.vg3#0.sn3.rm3#3.lj3!do3.ve3!pn3.vj3!X\
r3(E/
OAI.NumberTheory.Transcendence.Tensor.WireGeometry.price_laws 8 l4$rX2#4#0(2/I&0.l2!X5.Y2!n4(4/b6\
&rr2$Y6$0$t8$W5$d1$0$0$0.fE.i8.p8(6(4.i9.s9!cB.i8.p8$YU$0$t8$W5$d1$0$0$0.fE.i8.p8(6(4(7/hE&be8.bO\
.eN._D.s9#0.YE.uF!_N.nD!kP.iL$ci5!jM(D/2&ae8.nD.uF.YE._D!qP(5/d9!tY1/nI&de8.Wo1.zf1.uF!qo1.mm1.ag\
1!vn1#6.gl1!kr1.hg1!fm1(C/2&ce8.zf1.uF#6.ag1.hg1!nr1(6/
OAI.NumberTheory.Transcendence.Tensor.bits_bool 2 s4&gn1/G&jr1.6!u4(2/
OAI.NumberTheory.Transcendence.Tensor.bits_le_iff 2 x6&gn1/q1!f8/
OAI.NumberTheory.Transcendence.Tensor.bits_nonneg 1 X7&gn1/
OAI.NumberTheory.Transcendence.Tensor.bits_prod 3 f8$bO/D$bN._2!s8(2/G$bN.W3!d9(2/
OAI.NumberTheory.Transcendence.Tensor.card_le_rpow_bits 3 o6&y8/3&W7.b2!r6.k2.x4(4/S&y6.b2.S!g7(3/
OAI.NumberTheory.Transcendence.Tensor.eventually_bits_types 2 q9!p9/t3&fP$a1$0$1$0.t1$X1$0$p2.b4(\
3.p2(6.j8#0.dB.eD(5/
OAI.NumberTheory.Transcendence.Tensor.eventually_poly_le 7 Y4&gn1/P&c9#1#0(2/j5#0/0&vu1$G$0$P#2(3\
$Y1$V$0$l2$0.g4(2$m1$0%0$i2$0$u2$0.vF(2(2(3$G$0$t4$0$l5$0$m5$0$d6$0.d8(2(2(2(2#2(3(4$V$0$l2$0.g4(\
2$m1$0%0$i2$0$u2$0.vF(2(2(3#2(4$p5$0.d8$e1.Z9#2(5&5#2!gA(2(4(2/f9&tb1/l6&hX5.WI$G$0$P#6(3$a1$0$1$\
0.aG#6.zH(6#0#6.yJ!~P$_5$0.d8#6!~M(4(8/2&sk2.gI.yJ!uJ.WI!bQ(5/
OAI.NumberTheory.Transcendence.Tensor.perm_of_wordType_eq 1 o4$gj2.t3.~3.Y4!n4(4/
OAI.NumberTheory.Transcendence.Tensor.rpow_bits 3 a6&y8/N$F$0.l1.m6(3$ZF$0$v4,_4H&uZ7#0(1(4^/l1&P\
.Y2.y1!d8(3/
OAI.NumberTheory.Transcendence.Tensor.wordType._proof_1 1 t1$gh1#2(1/
OAI.SetTheory.not_countableInterFilter_iff_exists_tendsto_atTop 1 l8$Zk3.y5.f8(2/
Odd.mul 5 zC$un2#9#8.cB.y7.Z8(5/b1$uw2#9#8.aB.Z8.y7(5/_6$un2#9#8.w7.yI#1(5/U$un2#9#8.w7.ZK#4(5/f6\
!gS/
Odd.pow_add_pow_eq_zero 11 XC!WC/A!hC/0$te1#9.t7.l8#7.o8#6!XC!iC(8/b6$un2#B#A#9#9#8(5/z1$b_2#B.YF\
#9.rH#4(5/q1$uw2#B#A#8#9#8(5/i2$sB#B$YY1#B#B#B.~J.iL#8(6.bF$_w1#B.YF.iL$mb8#B,uZ1F$WbC#B.qM(2#9#8\
#4(6#8(5(4/e5$uw2#C#B.qQ.XQ.ZQ(5/t2!kW1/o5!Xc1/4$te1#C.mG.uQ.eH.~Q.aQ$_w1#C.bH.sQ#1.ZQ(5!ec1(8/
Odd.pow_nonpos_iff 2 nA$oe4#7.z8$Zv3#7#6#5#4#1(5(3/l1$rt1.z3.~5.Y4.Y6!n8!vB(6/
Odd.strictMono_pow 3 v5$qh2.s4$kc5.g4(1(2/kI!tM/gA!iY1/
OpenAddSubgroup.instSetLike._proof_1 1 y1$bp6#5#4.u1.w1#0(5/
Option.eq_none_iff_forall_ne_some 1 w6$q6.u5$me1#3#1(2(2/
Option.eq_none_iff_forall_some_ne 2 g4$r3.X3$me1#3#0(2(2/j2$q6.t5$me1#3#1(2(2/
Option.guard_eq_some_iff 2 g4$p4.y1#0(2/g2$q6.y1#0(2/
Option.instDecidableEq._proof_4 1 b1$Y1$K.U.X1$wC#3#1(2(3$K#3#2#1(3$cs9#3#2#1(3#0(4/
Option.instDecidableEq._proof_5 1 y1#2!w1(1/
Option.instLawfulBEq 1 X4$v_3#8#2#1!w3(4/
Option.ite_none_right_eq_some 1 W7$k2.f5$r1.b1.a1(2$jb2.a1.b1(2$cJ#3.a1#0(3(4/
Option.map_injective 3 l4!j4/W5$q6.d9$gi5#A.a9(2(2/h2$v_3#C#5#2!xB(4/
Option.map₂_assoc 5 jB$nf3#D#9.j7(3/hF$nf3#E#A.WP(3/bD$nf3#E#A.kc1(3/w8$nf3#F#B.Wl1(3/o6#6#5#3#1(\
3/
Option.mem_map₂_iff 13 kA!eA/_2!iD/h1!uE/q5!fK/p2!XN/M!uN/y5!qT/k1!aV/V!aW1/j5!kb1/l2!Ye1/L!ue1/m\
6$d~B#A#A$f9#A#9#1#0(2#6(3^#2(3/
Option.mem_some 2 ~1!_1/7$i3.I.N!~1(3/
Option.ne_none_iff_exists 4 u4$q6.a2$me1#3#0(2(2/C$ZR.z1.c2$qF.Z3$xA.A.l1(2(2$kA.c2!~4(2(4/g2$r3.\
_6$me1#3#1(2(2/W1$Z~B#3.H.X2#1(4/
Option.ne_none_iff_isSome 1 X7$Y1$r1$R.f1(1,W1E(2$r1$R,W1E(1.f1(2$Wg4.f1,W1E(2$as9#1#0(2(4/
Option.not_isSome_iff_eq_none 1 g6$q6.x4$me1#3#1(2(2/
Option.some_inj 1 t1$i3.F.J!l1(3/
Order.Frame.ofMinimalAxioms._proof_1 1 u4$dgB#4.g2#1#3#2(5/
Order.Ico_succ_right_of_not_isMax 1 d6!W6/
Order.add_one_le_iff_of_not_isMax 1 ~4!u4/
Order.lt_add_one_iff_of_not_isMax 1 h6!a6/
Order.lt_two_iff 1 j7!c7/
Order.not_isMax_zero 1 r3$Zg6#5.g1.p1.h3!p3(5/
Order.one_le_iff_ne_zero 2 g6!Z6/0$i5.x2.u3.k3!j5!g6(5/
Order.one_le_iff_pos 1 c8$i5._2.e4.r3!b8!~5(5/
Order.pred_lt_iff_not_isMin 1 l2$j1$rN#0(1$rk5#1#0(2#2$fs9$vA#3(1$oX1#3#2(2$sb6#3#2#1(3#0(4^^^^/
Order.pred_lt_of_not_isMin 1 i1$j1$rN#0(1$rk5#1#0(2#2$R$Wv3#3$_3#3#2(2#0(3(1$li5$vA#4(1$oX1#4#3(2\
$sb6#4#3#2(3#1#0(5^^^^^/
Order.succ_lt_succ 1 j2$hs9#6#5#4#3#2#0(6/
OrderDual.instSMulPosStrictMono 4 hA$~h4#C.Z7(2/y1$rq2#C.Z7(2/l7$Xn3.d6.m8.oD.k8.k6!tJ!gG(7/0$x1.\
n8.y7!oC!uJ(4/
OrderDual.mulLeftMono 1 n2$ZC$hf8#0(1$_x8#1(1$oy8#2#0#1(3$ps9$~j4#3(1$abC#3#2(2$oq6#3#1(2#0(4^^^^/
OrderEmbedding.range_inj_of_wellFoundedLT 2 w6!p6/0$i5.q3.~3.v3!y5!w6(5/
OrderHom.ext 1 y1$Zt9#6#5#4#3#2#1#0(7/
OrderHomClass.toLatticeHomClass 8 q7$oh6#A.v4#2#1#0(5/b2$jL#9.g5.f5$pvC#9.a5.d5.f5!o9(5(4/L$mh6#A\
.v4#2#1#0(5/X1$jL#9.g5.d5$ovC#9.a5.d5.f5!iB(5(4/k2$oe6#A#7#2#1#0(5/T$jL#9.xC.d5$lZC#9.f9.d5.f5!o9\
(5(4/K$qe6#A#7#2#1#0(5/P$jL#9.xC.f5$mZC#9.f9.d5.f5!iB(5(4/
OrderIso._proof_2 1 u3!t3/
OrderIso.comap_atBot 2 l7$sB.c4.j4$oZ6.c4#3.g4.k7(4$lv4.c4#4#3.g4.n1;~6B.k7(7(4/l3!sA/
OrderIso.comap_atTop 2 l7$sB.c4.j4$oZ6.c4#3.g4.k7(4$lv4.c4#4#3.g4.n1;~6B.k7(7(4/l3!sA/
OrderIso.continuous 1 e7!d7/
OrderIso.ext_iff 1 ~5$wJ.l1.T$h~6.Q#5.a1.g1#1#0(6(3/
OrderIso.isGLB_image 4 c7$wf3#9#8.z3.t3#5#1#0(7/7$p4.q4!c7(2/j5$zi5#8#9.t3.z3.lA#1#0(7/6$p4.uA!yC\
(2/
OrderIso.isLUB_image 2 x6$r3.q4$wf3#9#8.z3.t3#5#0#1(7(2/Y5$r3.bA$zi5#8#9.t3.z3.y9#0#1(7(2/
OrderIso.isLUB_preimage 1 g8!Z8/
OrderIso.isLUB_preimage' 1 Z5$i5.o2.y2.u2!W4!Y5(5/
OrderIso.limsup_apply 1 vK$x1$xO#A.v5$w_6.c8#9.f8.l8.s8.s7(6.p6(4.b9$et9#A#9.v5.o3#4.p6.s7(7!sK(4/
OrderIso.map_atBot 1 Z5!y4/
OrderIso.map_atTop 1 Z5!y4/
OrderIso.map_bot' 1 r5$x1.u4.Y2$dt9#8#7#6.a1#4#3#2(7!p5(4/
OrderIso.map_ciSup' 6 w9$luB#8#6#5#1#2(5/b1$muB#7#6#4#1.X6(5/bE;YPF/WB;Za1F/~4#1/l1#0/
OrderIso.map_iInf 2 aB$_b2#7#5#4.v4#0(5/P$_fC#6#5#3.b6.h6(5/
OrderIso.map_sup 1 u8$~n3#6#4#1#0.k5(5/
OrderIso.preimage_Ici 2 g6$hb4#6#5.o3.s3#0(5/t2$wf3#8#7.u7.o7#4#0#1(7/
OrderIso.preimage_Iic 1 u8$wf3#8#7.j7.d7#4#1#0(7/
OrderIso.preimage_Iio 1 _8$_i5#8#7#6#5#4#1#0(7/
OrderIso.preimage_Ioi 2 j6$vz5#6#5.o3.s3#0(5/w2$_i5#8#7#6#5#4#0#1(7/
OrderIso.subsingleton_of_wellFoundedGT 2 b8!Z8/1!b8/
OrderIso.subsingleton_of_wellFoundedLT 4 ZD$sB.b9.YB.rB!yC(4/3$x1.j9.j8!YA!cD(4/0$Y1.c7.j8!z8!dD(\
4/2$ct9#6#5.w2.z2#1#0!gD(7/
OrderIso.tendsto_atBot_iff 1 g6$glB#5#7#6#1.W3#2._1(7/
OrderRingHom.instFunLike._proof_1 1 W6$vZA#8#7#6#4.y5._5#0(7/
OrderTop.bddAbove 1 z1$j1$rN#0(1$iq1#1$_3#1#0(2(2$I#2(1$js9$vA#3(1$oX1#3#2(2$hq1#3$_3#3#2(2#1(3#0\
(4^^^^/
OrderTopology.to_orderClosedTopology 1 WS$gy4.k1.q1.x2!~R(4/
OreLocalization.add_assoc 3 vh2$w_1.tz1.Z_1.jd2.dX2.qd2.df2!eh2!uh2(8/_E$w_1.tz1.Z_1.bf2.gX2.pd2.\
ZX2!ju2!tw2(8/0$w_1.tz1.Z_1.dX2.dX2.df2.iX2!kk2!uw2(8/
OreLocalization.add_comm 2 wq1$dy8.jV#E.gW1#3#9(5/0$te1#E.bf1.uW1.uW1.kW1.gZ1!lo1!wq1(8/
OreLocalization.add_oreDiv 4 rB$YY5#J.~8.jA.lA(4/K$kt9#9#8#7#6#5#4#3#2#1#0#0.e7.p6;rB6(E/~1$te1#5\
.j3.r6#2.g7#1!YE!fE(8/J!rE/
OreLocalization.add_smul 1 uY4#1/
OreLocalization.add_zero 1 gC!XC/
OreLocalization.div_eq_one' 2 kA!jA/f6$Y1$Q.eE.eE(2.eE$mc4.eE(1!bG(4/
OreLocalization.expand 2 aG$itC#9#5#8#4.m5#1#3(7/g1!eH/
OreLocalization.instAlgebra._proof_2 2 wI$iiB#4#8#8.p1#6#5.v1$gh3#4#8.l2$sb3#4#8.k2$~q3#4#8.k2$kI\
#8.Z3(2$uX5#4#8.j2.Z3.i4(5(5(4(4$gh3#4#8.l2$sb3#4#8.k2$~q3#4#8.k2$kI#8.Z3(2$uX5#4#8.j2.Z3.i4(5(5(\
4(4!q4!q4#1#0(D/0!wI/
OreLocalization.instDistribMulActionOfIsScalarTower._proof_1 1 mE!fE/
OreLocalization.instDistribMulActionOfIsScalarTower._proof_3 1 nF$w_1.d5.~6.c7.eC.e7.gC!jF!mF(8/
OreLocalization.instIsScalarTower 1 rQ$atC#K#I.h9#B#A#2.mH(7/
OreLocalization.instModuleOfIsScalarTower._proof_3 2 sP$jt9#F#E#D#C.aH.iI(6/Z1$w_1.g8.bC.fC.kJ.iC\
.rJ!rQ!vQ(8/
OreLocalization.instModuleOfIsScalarTower._proof_4 2 hP$it9#D#C#B#A(4/Y3!dS/
OreLocalization.instMonoidWithZero._proof_2 1 lE$h7.n4.a7.w5!eE(4/
OreLocalization.instMulActionOfIsScalarTower._proof_1 2 xA!qA/0!xA/
OreLocalization.instMulActionOfIsScalarTower._proof_2 1 fH!YH/
OreLocalization.inv._proof_4 9 nF$p4.y9#0(2/a1$p4.fC!nG(2/x6$rP#A.qA#4#0.vB(5/7!oN/J#1/X2$q6.aP$e\
n3#A.rO.rA#6#4#5#0#1(8(2/C!pQ/h2$nl3.dA.mH.oH.kI.vJ!eO(6/g3$nl3.dA.zJ.~J.XK.jL!mQ(6/
OreLocalization.liftExpand._proof_7 4 wD!vD/x2#1/l5$zmA.YE#H.dE#F.uK(5/Z7!XT/
OreLocalization.liftExpand.match_3 1 i8#0$ua1#7.b5#2(3$_Z1#7.b5#2(3#1(3/
OreLocalization.liftExpand.match_5 1 Y8#0$ua1#6.z4#2(3$_Z1#6.z4#2(3#1(3/
OreLocalization.mul_div_one 1 u7!m7/
OreLocalization.mul_inv 2 Y8$YY5#5.d4.z6.j3(4/r1!m9/
OreLocalization.mul_inv_cancel 1 fN#0!iM(1/
OreLocalization.mul_one 1 iD!aD/
OreLocalization.mul_smul 4 _q2!tq2/p9!j_2/4!s_2/0!t_2/
OreLocalization.neg._proof_1 1 ~B!tB/
OreLocalization.nontrivial_iff 1 d5$XH.k2.f2!W5(3/
OreLocalization.one_smul 2 sE$io5#9.bD.hD._9._9$ycA#9.X8.hD(3(6/g1!uF/
OreLocalization.oreDiv_mul_oreDiv_comm 1 r9!i9/
OreLocalization.oreDiv_one_smul 1 kN!jN/
OreLocalization.oreEqv._proof_2 2 rH$Y1.cE.bE$cJ.kD.bE$vP#2.jD(2(3$xA#6.aE(2(4/at1!pe2/
OreLocalization.oreSetComm._proof_1 1 v7#0/
OreLocalization.oreSetComm._proof_2 1 b5!_4/
OreLocalization.smul._proof_3 1 ww1$ab4#P.yo1#3#B.mo1(5/
OreLocalization.smul_cancel' 2 Y9!v8/P!p9/
OreLocalization.smul_div_one 1 w9!n9/
OreLocalization.smul_one_oreDiv_one_smul 1 vA!oA/
OreLocalization.smul_zero 1 _G$gX2._4.Y8.m6!tG(4/
OreLocalization.subsingleton_iff 2 kP$p4.XJ;cPF(2/Y3$i3.cF.e2!fS(3/
OreLocalization.zero_add 1 hC!YC/
OreLocalization.zero_oreDiv 1 YB!XB/
OreLocalization.zero_oreDiv' 1 uA!tA/
Orthonormal.inner_left_sum 1 iN$uU#B.x8$Y5.f9$kd1.o6.~9!pM(8/
Orthonormal.inner_right_finsupp 2 jO$YqB#9.r6.j6(3/s1$uU#9.pC.WN.XD.aN.r6.h7!kO(8/
OrthonormalBasis.addHaar_eq_volume 1 Y8!X8/
OrthonormalBasis.coe_mk 1 pB!iB/
OrthonormalBasis.coe_ofRepr 1 XO$pX6.Y8.xA.bE.nE.WD!WO(6/
OrthonormalBasis.equiv_apply_basis 2 da1;gZ1F/0$u~6.wB._8#7.oC.YE.hI.oO!da1(8/
OrthonormalBasis.instFunLike._proof_1 5 rL$ue7$bg8#8#8.lA.lA.rA.rA!lD!lD.lF.~G.vF.hH.ZG.rH(E.lF.~\
G$fg8#8#8.lF.~G.lA.lA.vF.hH.ZG.rH.rA.rA!lD!lD(E.eJ(5/3!uL/n5&li5#A#9._O#0!_P(5/ae1$t_4#C.Zd1#A.pS\
.xf1.~d1.hg1.qe1.jZ2#2.xx1(B/6$t_4#C.Zd1#A.pS.xf1.~d1.hg1.qe1.qZ2#2.xx1(B/
OrthonormalBasis.measurePreserving_measurableEquiv 4 d9$b~3#8#2(2/uW1$xvB#6#6,bf1E^,gf1D#2#1#0(6/\
n7$b~3#9#3(2/_J!mb2/
OrthonormalBasis.measurePreserving_repr_symm 1 c9$b~3#8#2(2/
OrthonormalBasis.mkOfOrthogonalEqBot._proof_1 1 iH$x1.YG.iG!eH#2(4/
OrthonormalBasis.orthonormal 4 k6!j6/dO$taA#8#8.l9.l9.kO(5/h1&kYA#8#7.mO!sU.i5(5/1&jYA#8#7.dM.mO$\
aw5.l7#9#9|.cM#1(4!hQ.i5!ZW1(8/
OrthonormalBasis.reindex_apply 3 eg1$q~6.sN.q4#7.kO.~O.aY1.YT!Xg1(8/1!fg1/1!hg1/
OrthonormalBasis.repr_self 1 jI!cI/
OrthonormalBasis.repr_symm_single 1 oK$pX6.l2.p6.aA.X9.lB!nK(6/
OrthonormalBasis.volume_parallelepiped 7 w7&c1.f5.u4!c6.j5!o7(5/pJ;WQF/s8$ve7.xS#D#D.lT#3(5/nT&8/\
e9!~g2/0!Wh2/mI$Y1.aj2$f9.~Z2.ai2.gj2(3$nlA#J#J.Wf2$oe7.fe2#J#J.ze2#9(5.ai2.Zj2(6!mz2(4/
OrzechProperty.injective_of_surjective_of_injective 2 YD$vsC.kC(1/yD$co5#M#L(2/
PEquiv.toMatrix_mul_apply 10 fE!eE/9$ze6#A.s6.hC!gE.kC(5/I!zE/p8$ZqB#D#1#3(3/_1!uP/8$ze6#C.hJ.lJ!\
wP.oJ(5/6$p4.XK!YQ(2/v4$c6$wr2#9$fc6#9._Q$hs3#B#7#1.X5(4.iS.gG(5.iS(3.vR$seC#9._Q$hs3#B#7#1.X5(4.\
iS.gG(5$ueC#9._Q$hs3#B#7#1.X5(4.iS.gG!xS(6(4/q1!tW1/K!bX1/
PEquiv.toMatrix_refl 2 p5!o5/t1.l6/
PEquiv.toMatrix_toPEquiv_mulVec 1 aJ!ZJ/
PEquiv.toMatrix_trans 3 fI!eI/9!gI/p5!nN/
PEquiv.trans._proof_3 2 r9$ot9#8#7#5#1#0(5/s1$nt9#9#8#6#1#0(5/
PEquiv.vecMul_toMatrix_toPEquiv 2 vM$gcB#C#B#6#0#1(5/1!wM/
PProd.forall 1 q1#1$Xj5#4#3#0(3$Yj5#4#3#0(3(2/
PSigma.forall 1 z1#1$d~3#4.O#0(3$e~3#4.O#0(3(2/
PUnit.ext 1 v1!o1/
Padic.complete 3 xD$w~9#1$0$7$4$6#0(6/mN!Yb1/l6$k2.mh1.ih1!vh1#0(4/
Padic.complete' 4 cC&qo1#1#0(2/lF.pS/g1.rR/m3&wZ7._M.gN.iN!uN#7!mW1(6/
Padic.complete'' 1 cG&Zm7$q2.b7.o6.e7.k7.n7$d1.o6.o6.o6.t8#7.XA(6(6#5!cB.yA!YG(5/
Padic.const_equiv 1 f6$cw6$h1$h1$c5$q5$r5.L.P!f1#1#0(A/
Padic.denseRange_ratCast 1 t4!s4/
Padic.exi_rat_seq_conv 5 ZC$st9#8#7#6#1(4/X8$na5$h1.qH$cY1$bn2$eg2$hl2$h1.qH$Zg1(3#2(7/k4$k2.bO.W\
O!nO#1(4/1&oy7#6$G$h1$re1#6(3$_5$h1.WM#6$mA$h1$fw2#6.d2#5(5(4.oN#3#5.nB!qO(8/a1&ny7#6#5.nB!sO(4/
Padic.exi_rat_seq_conv_cauchy 6 z6&ee8#1#0(2/lP#4#1!iW1(2/w2#4.cL!dZ1(2/2&fe8$q2.pJ.cJ.sJ.yJ.~J$d\
1.cJ.cJ.cJ.zT.yR.dL(6(6#8!~W1$q2.pJ.cJ.sJ.yJ.~J$M.cJ.cJ.cJ,dc1F.zR.WS(6(6.jS!qS.lL.ZM.bM!nM.XU!lV\
!jW1!eZ1;mY1F(F/_O&vZ7#C#B.gO.kO.qO(5/7&ge8.qb1#9#0.qZ1.kZ1!ea1.ka1!jb1!hy1(9/
Padic.instCompleteSpace 1 WM$WD$1.x3(2/
Padic.instNontriviallyNormedField._proof_1 4 X9$sG/D$Y1$V$0$l2$0$W4$0$e1(2(2.v7$X1$0.n7#1(3(4.n6$\
zc3$0.m7$e1!l8$oH!X9#1(7!k9(4/0&do1.k4.i4.Z6!l9(4/1&do1.l2$G$0$t4$0$l5$0$m5$0$d6$0$z9$0$pA$0.q5(2\
(2(2(2(2(2.y2(3!a4!n9(4/
Padic.isAbsoluteValue 1 _9$sg9.G$qu2.G.x1(2(2/
Padic.metricSpace._proof_1 1 X7$p4.Z1!v6(2/
Padic.metricSpace._proof_2 1 q7&P.R.q2!h7(3/
Padic.metricSpace._proof_3 1 p5$sG/
Padic.metricSpace._proof_7 5 wA&S.k9.v8$vl5$0$u_1.y7(3(3/H$sG/B!nB/Q!uB/3&am7#4#3#2#1!sC(5/
Padic.norm_eq_zpow_neg_valuation 1 bE$tQ/
Padic.norm_intCast_lt_one_iff 8 iD&S.dC.vB$vl5$0$u_1.XA(3(3/J$iH/6!bE/1!eE/H&py7.h7.y6!s8.g3!h8!u\
E(6/i9&d3.wM!WO.sK.dO(4/b5$iH/J&qy7.sK.uP!aQ.dL$s8.qG.tG$n8.qG.~G#1(3(3!oL!eO.YH!eK!zT(A/
Padic.norm_int_le_one 1 l3$q6.w2$fa5#2!i3(2(2/
Padic.norm_p_lt_one 2 o7$iH/D$k2$V$0.r4.j6$X1$0.b6#1(3(4.k4$ql1$0.a6$e1!Y7$oH!o7#1(7!~7(4/
Padic.normedField._proof_1 6 uO&lYA#3#2#0#1(4/y3$xM.x3$h1.tC$gG$cY1.rP.lR.WQ(8/u3$iaC#4#3(2/4&nYA\
.mR$q2.dP.x3.gP.nP.rP$m1.x3%1$uA.x3$zL.x3.oD(2(2(3(6!xV!lW1.XQ(5/C&mYA.xR.mR.XQ!rS.tQ!ZS!pW1(7/7&\
S.cQ.YQ!XX1(3/
Padic.normedField._proof_2 2 o6$xM.K$h1.m2$gG$cY1.Z3#1#0(8/U$p4.h3!f7(2/
Padic.padicNormE.mul 1 o5$xM.K$h1.a2$gG$cY1.t2#1#0(8/
Padic.rat_dense' 3 rP$ll3$h1.lL.nL.pL.lM!WP(6/x8$ml3._O.nL#0$h1.pL.lM(6/d5&dz2#8#7.xa1!pd1(4/
Padic.valuation._proof_2 1 eA$Y1.g4.d9!z9!dA(4/
Padic.valuation_natCast 1 w4&gE.m3.g1!o4.~1!Y4(5/
Padic.valuation_ratCast 9 h5&tr4.z2!a5$tt9#3#2.xE(3!~4.x2!x4(6/s3$xC$0$~9(2/b4$s_5#3#2(2/w6$Y1$i7\
.c1.p1.l4(3.pE$u~9.c1.l1!tJ#1(4#0(4/v3$tQ/c1$Y1.kO.dO!xO!ZP(4/0&b7.XN.qL!WO.oK!aP(5/2&ps1.dE.oK!e\
L.gE!cP.~D!aK(7/1&ur4.q1.u1!fP(3/
Padic.valuation_zero 1 p3$dnA.Q.f1.c2(3/
PadicAlgCl.charZero 1 s3$ud5.B.R.c1$qu2.c1$iF#1#0(2(2.k2(5/
PadicAlgCl.instUniformContinuousConstSMulPadic 2 b6$wZ4.A.E.j2.W3.j3(5/1!b6/
PadicComplex.norm_extends' 1 X7$g~3#2#1#0(3/
PadicSeq.norm_const 1 c9$q6$jw4.a6$ya6.a6.Z4(2.t1.f6(4$ut9#3#2#1#0(4(2/
PadicSeq.norm_eq_zpow_neg_valuation 1 zH&Ya1#3#2.zG!dH.YF.hF!bG!aH(8/
PadicSeq.norm_equiv 1 pA&gv5.a9.g9!oA.n8!~9.s8!dA(7/
PadicSeq.norm_mul 8 wA$ll3$h1.Z7.b7.d7.o8!aA(6/r2$xK$h1$ew2.c5.q5.hB.hB$Y1$F$h1.c5.q5(3.zB$dj5#5#\
4#3(3#1(4$_6$h1.hB(2(8/m4$ll3$h1.g9.oF.qF.nG!vH(6/h2$xK$h1$ew2.mI.mI.ZF.q5$_6$h1.mI(2$Y1$F$h1.ZF.\
q5(3.yI$dj5#6#5#3(3#1(4(8/_4#1/c2$Wd4$h1.jC.bI.dI.lI!lN(6/T$Wd4$h1.yI._I.WJ.eJ!vN(6/0$xK$h1$ew2.m\
I.qN.fJ._N!pR!nS(8/
PadicSeq.norm_nonarchimedean 4 uF$Y1.kD$tl4$h1$h1$c5$q5$r5.e1.c5.t6(8$wl4$h1$h1$c5$q5$r5.e1.c5!_5\
#4.t6#1(B$yl4$h1$h1$c5$q5$r5.e1.c5!_5(8(4/l5&he8.bJ.aI#2.fJ#0(5/W3$Y1.rM$tl4$h1$h1$c5$q5$r5.e1.o5\
.YH(8$wl4$h1$h1$c5$q5$r5.e1.o5!tG#4.YH#1(B$yl4$h1$h1$c5$q5$r5.e1.o5!tG(8(4/Z4&he8.cK.~P#2.pQ#0(5/
PadicSeq.norm_zero_iff 1 cD&c~8#4#3.n9.j9#0.c8!zA!uC(8/
PadicSeq.stationary 6 qC&eC$f8$1$rc3#7#5(4#3#1#5$eM$1$g5#7#5(4(5/E&eC$f8$1$rc3#7#5(4#2#0#5$eM$1$g\
5#7#5(4(5/b1&eC$f8$1$rc3#8#6(4#4#2#8$mN$1$g5#8#6(4(5/s1&oYA.tE.yE#0.iF$mN$h1$q5.yE._E(4(5/b3$jW1$\
h1.nH.yH.pH!YJ#0(6/i5&pYA.nM$f8$h1$cWA.sI.qM(4#2.dN!sN.dK!kO(7/
PadicSeq.val_eq_iff_norm_eq 3 pD!oD/q2$Y1$i7$h1$X1$h1.jC#5(3.kF(3$i7$1#5.aE(3$qa5$h1.iC$Zg1#5(4!d\
G(4/7$Y1.b7$r1.h5.Z7(2$pH.Z7.h5(2!fG(4/
Perfection.coeffMonoidHom_pow_p 1 e6$ot2.Z1#4.l1.V.v2#1#2(7/
Perfection.coeffMonoidHom_pow_p_pow' 2 u6$ot2.j1#5.v1.Z1.y2#2.n3(7/R!j7/
Perfection.coeffMonoidHom_zero_liftMonoidHom 1 fB$xt9#6#4(2/
Perfection.instCommSemiring._aux_1 1 h4$duA.U$pu9$1.i1$1$f3#5$e3#5#4(2(2^(3.g4(3/
Perfection.instPerfectRing 4 oA$ot2.u2.u2.a3.a3.u7#1#2(7/D$ot2.u2#4.a3.q2.W7.p9#2(7/H!fB/V!iC/
Perfection.instRing._aux_5 1 b4$ntA.l1.W1.j1.s1$qi3.W1.k1(2(5/
Perfection.liftMonoidHom._proof_1 2 uB$siB#7#4.g6.o6.Y6.~1!pB#2.c8#8(A/v8!nK/
Perfection.liftMonoidHom._proof_3 3 YD$jy8#6#6.z8.z8.jA(5/N$jY2#6#3._8.n2#1(5/O$eY5.W2#3.i2.n2.X3\
(5/
Perfection.liftMonoidHom._proof_4 2 iC$ky8#9#9.w5.u5.u5.e6!gC(7/T$vk2#9#6._4.b5#4.s8.~8(7/
Perfection.liftMonoidHom._proof_5 1 sV$wt9#6#5(2/
Perfection.liftMonoidHom._proof_6 1 uf1$fY5#7.zJ.fA.rK#2.Wb1.tB(7/
Perfection.mapMonoidHom._proof_3 1 bJ$Zw8.YB#8#7.jB.hA.mA#4.yB#3#2(A/
Perfection.pthRootMonoidHom_eq_powMulEquiv_symm 2 yB$ot2.f4#4.u6.b4.l7.Z9#2(7/H!bC/
Perfection.quotientMulEquiv._proof_1 1 a3$ot5#2.X1.b1.p1(4/
Perfection.quotientMulEquiv._proof_3 1 dD$xf3#4#3#2(3/
Perfection.quotientMulEquiv._proof_4 4 iE$xf3#4#3#2(3/XG!sT/2$YX2.u5.Z5.YF.eF.WO.XP!kU#0(8/6&xZ7#\
5#4$b4$Yx8.z9#5.dI.zM(4.z9.hS$dx8.z9#5.dI.zM(4.kQ$b4$ZY1.YA$r7.n9$n4.n9$m4.n9.mM(2(2#7(3.uA$dA$r7\
.n9$n4.n9$m4.n9.mM(2(2#7(3$XB$r7.n9$n4.n9$m4.n9.mM(2(2#7(3$l3$r7.n9$n4.n9$m4.n9.mM(2(2#7(3.kA(2(2\
(2(4.YA.YA$r7,n9H$n4,n9H$m4,n9H,mMH(2(2#8(3^$gb1.YA$r7.n9$n4.n9$m4.n9.mM(2(2#7(3.uA$dA$r7.n9$n4.n\
9$m4.n9.mM(2(2#7(3$XB$r7.n9$n4.n9$m4.n9.mM(2(2#7(3$l3$r7.n9$n4.n9$m4.n9.mM(2(2#7(3.kA(2(2(2(4.uN#\
0(6(6.ZP!dT.YO!nU.dS!zS.yN!jR(B/
Perfection.quotientMulEquiv._proof_5 3 uB$ot5#4.w9._9.iA(4/sK!nV/2$YX2.s6._5.bF.hF.vN.gQ!lW1#0(8/
Perfection.quotientMulEquiv._proof_6 1 o9$xf3#4#3#2(3/
Perfection.submonoid._proof_1 1 Y6$WR#7.t3.Y4.n5.b4.r5!~5!X2(8/
Perfection.subring._proof_2 1 p7$io1#7#7.Z3.Z3(4/
Perfection.subsemiring._proof_2 1 f8$ma2#9#9.w3.w3.s4._5.W6(7/
Perfection.teichmuller._proof_1 2 ZE$x_1#4.Z2.h2.v2.s3(5/l1$x_1.c5.p4.o5.r5.m6(5/
Perfection.teichmullerFun_sModEq 1 sP#0/
Perfection.teichmullerFun_spec' 2 Wn1&s_1#5(1/N!tn1/
Perfection.teichmuller₀_mapMonoidHom_idealQuotientMk 1 b9$xf3#5#4#3(3/
PerfectlyNormalSpace.toCompletelyNormalSpace 1 c8$_eA#6#5#3#2!b8(5/
Pi.algebra._proof_1 1 W9$wj1.W1.Z7.Z8.j7.K.K!z8$vP.W1.K(2(8/
Pi.algebra._proof_2 1 eA$wj1.X1.f8.q9.o8.K.K!bA$vP.X1.K(2(8/
Pi.apply_single 1 g5$uWC#A#8.a5.c4#3(5/
Pi.apply_single₂ 3 dC$tu9#E#D#A#7#4#1#0#3(8/P$uu9#E#C#9#7#4#1#0#2(8/U$vu9#E#B#8#7#4#1#0.n9(8/
Pi.complete 1 Z8!Y8/
Pi.distrib._proof_1 1 i2$cX7.N.G.D.A.6(5/
Pi.distrib._proof_2 1 k2$dX7.N.G.D.A.6(5/
Pi.hasSum 1 r9$ezA.f6$S.X8(3/
Pi.instBornology._proof_1 1 i2$Xu6.N.C.6.T(4/
Pi.instCharP 2 e7$iw6#2#1#6#0#4(5/N$i3.c2.l2!u7(3/
Pi.instGeneralizedCoheytingAlgebra._proof_1 1 h6!g6/
Pi.instGeneralizedHeytingAlgebra._proof_2 1 w6!v6/
Pi.instNormSMulClass 1 t9&z5.Z9.n3(2/
Pi.nonUnitalSeminormedRing._proof_7 1 u7$Ya5.f2.g4.X3!n5!t7(5/
Pi.normedSpace._proof_4 2 gG$hoC#8.a1.Y6.d5$zu9#6#5#8#6$oV#6#0(1$wS#6#0(1$xS#6#0(1$hW1#6#0(1$_V#6\
#0(1$oQ#6#0(1#4#0(1(2(2(2(2(2(2^#6$bp4#9#6#0(1$x5#6#0(1$fW1#6#0(1$eQ#6#0(1$Yf1#6#0(1$oQ#6#0(1#4#0\
(1(2(2(2(2(2$~o4#9#6#0(1,i2H$fW1#6#0(1$eQ#6#0(1$Yf1#6#0(1$oQ#6#0(1#4#0(1(2(2(2(2$wX5#9#6#0(1,h2H$\
aU#6#0(1$oQ#6#0(1#4#0(1(2(2$bW1#9#6#0(1#8#4#0(1#3#0(1(5(5(5(4^(5$ju9#6#4#8#5$heA#8.Y6(2#6$geA#6#0\
(1,c5H#0(1(2^$hd3#8$~a2#8$Yb2#8$jW2#8$wo5#8.Y6(2(2(2(2(2#6$j4#6#0(1$f4#6#0(1#7$x5#7#0(1#8$fW1#8#0\
(1#9$eQ#9#0(1#A$nX4#A#0(1,c5L#0(1(2^#0(1(2^#0(1(2^#0(1(2^#0(1(2(2^#6$tcA#9#6#0(1#7$oV#7#0(1$wS#7#\
0(1$xS#7#0(1$hW1#7#0(1$_V#7#0(1$oQ#7#0(1#5#0(1(2(2(2(2(2(2^#0(1#7$bp4#A#7#0(1$x5#7#0(1$fW1#7#0(1$\
eQ#7#0(1$Yf1#7#0(1$oQ#7#0(1#5#0(1(2(2(2(2(2$~o4#A#7#0(1,i2I$fW1#7#0(1$eQ#7#0(1$Yf1#7#0(1$oQ#7#0(1\
#5#0(1(2(2(2(2$wX5#A#7#0(1,h2I$aU#7#0(1$oQ#7#0(1#5#0(1(2(2$bW1#A#7#0(1#9#5#0(1#4#0(1(5(5(5(4^#0(1\
(4^#6$dg9#9#6#0(1#8#4#0(1#3#0(1(5^(A#1#0(8/0$k2.~6.h7!r7!gG(4/
Pi.single_comm 1 Y4$jc6#4.l2.f1.o2.i1#1.s1!o3(8/
Pi.single_eq_zero_iff 1 h5!g5/
Pi.support_single_of_ne 1 x6$Y1.q3._3!s4!w6(4/
PiLp.borelSpace 2 r7!q7/1!s7/
PiLp.edist_comm 3 k9.m7/mB$k~3#7#6#5.wC#8#0#3#2(8/E$k~3#7#6#5.wC#8#0#2#3(8/
PiLp.edist_self 5 yB$q6.d7$qF$F$d2.b7.W1(3!ZB(2(2/3$Xq5#6(1/i1!cD/n8$k~3#6#5#4.y4#7#0#2#2(8/W7!wS/
PiLp.innerProductSpace._proof_2 1 bC&vr4.i3.m7!f8.v6.t9!gA!zB(7/
PiLp.innerProductSpace._proof_3 1 tB$st5#8#8.Y3.Y3(4/
PiLp.innerProductSpace._proof_4 1 gA!XA/
PiLp.instEMetricSpace._proof_1 1 g2$bY7.H.7(2/
PiLp.instIsBoundedSMul 3 bY1&x4.tW1#0(2/YQ&we1.ji1#4(2/B$Y1.gl1._k1!sl1!py1(4/
PiLp.instMetricSpace._proof_1 1 q2$mX5.H.7(2/
PiLp.instNormSMulClass 4 WP!vO/h2&x4.zP#0(2/rN!vo1/7$Y1.jc1.Xc1!Wd1!fp1(4/
PiLp.nnnorm_ofLp 1 a7!z6/
PiLp.nnnorm_single 7 ZG#0/_6$x6$d2.hM.dL$Zr3.wK(1(4/W3$x6$0.kP.WO$~w3.wK(1(4/WE!~d1/2!ce1/X7$cX9.\
zV#0.eA(3/1!gl1/
PiLp.norm_eq_of_L2 1 v7$ur2.k1.o6$er3.k1(1$er3.o6(1(4/
PiLp.norm_sq_eq_of_L2 1 l7!e7/
PiLp.pseudoEmetricAux._proof_2 8 sG;lGE/j5&x4.~K#A(2/M$j~3#8#7#4.Z3#9;aM6#3#1(8/9$j~3#8#7#4.Z3#9;\
aM6#3#2(8/3$j~3#8#7#4.Z3#9;aM6#2#1(8/0$rE$d2$fH.p3.fJ.s3.oJ!bN!fN(8/l4&we1.XQ#2(2/s1&um2$G$0$P.zI\
(3$Y1$V$0$l2$0.sK(2$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.iS(2(2(2(2(2(3$G$0$t4$0$l5$0$m5$0$d6$0.iS(2(2\
(2(2.zI(3(4$V$0$l2$0.sK(2$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.iS(2(2(2(2(2(3.zI(4$p5$0.iS$e1.eT.zI(5&\
x4.zI#0(2(4(2/
PiLp.pseudoMetricAux._proof_2 2 za1$k6$Q.ZB$F$0.aD.fC(3(2$Q.bX1$F$0.aD.ZD(3(2.bD$Zk1$0.ZB.cB.fC.Z\
D(5$Q.ZB$F$0.aD.fC(3(2&nk3$u5$0,ZBH,cBH$X1$0$p2$w8#8$_n2#8$dD#8#8$i7$0$bu1#8#0(1$~v1#8#0(1#6#0(1(\
2$~b1#A,pBH#4#0(4$~b1#A,pBH#3#0(4(4,h2I(3^(2,cCH(3(2(3$u5$0,hCH,jCH$lm1$0#8$Xm1#8$bu1#8#0(1$~v1#8\
#0(1#6#0(1(2$~b1#A,pBH#4#0(4$~b1#A,pBH#3#0(4(4^(4$a1$0$0$0,f8H$kZ1#8$0$x2,uCH#8$a1$0$0$0,f8I$bu1#\
8#0(1$~v1#8#0(1#6#0(1(2$~b1#A,pBH#4#0(4$~b1#A,pBH#3#0(4(4,WDI(6^(5$E$0$0$0$r4$0$rA(2,y1H$G$0$P,WD\
H(3(6(6(5(5$X1$0$p2$w8#8$_n2#8$dD#8#8$i7$0$bu1#8#0(1$~v1#8#0(1#6#0(1(2$~b1#A,pBH#4#0(4$~b1#A,pBH#\
3#0(4(4,h2I(3^(2,cCH(3(2(3#0<1Q$cA$0$g1$e1$v5$w8#8$_n2#8$dD#8#8$i7$0$bu1#8#0(1$~v1#8#0(1#6#0(1(2$\
~b1#A,pBH#4#0(4$~b1#A,pBH#3#0(4(4,h2I(3^(2,cCH(3(2(5(4^$Q.bX1$F$0.aD.ZD(3(2&nk3$u5$0,ZBH,cBH$X1$0\
$p2$w8#8$_n2#8$dD#8#8$i7$0$bu1#8#0(1$~v1#8#0(1#6#0(1(2$~b1#A,pBH#4#0(4$~b1#A,pBH#3#0(4(4,h2I(3^(2\
,cCH(3(2(3$u5$0,hCH,jCH$lm1$0#8$Xm1#8$bu1#8#0(1$~v1#8#0(1#6#0(1(2$~b1#A,pBH#4#0(4$~b1#A,pBH#3#0(4\
(4^(4$a1$0$0$0,f8H$kZ1#8$0$x2,uCH#8$a1$0$0$0,f8I$bu1#8#0(1$~v1#8#0(1#6#0(1(2$~b1#A,pBH#4#0(4$~b1#\
A,pBH#3#0(4(4,WDI(6^(5$E$0$0$0$r4$0$rA(2,y1H$G$0$P,WDH(3(6(6(5(5$u5$0,hCH,jCH$lm1$0#8$Xm1#8$bu1#8\
#0(1$~v1#8#0(1#6#0(1(2$~b1#A,pBH#4#0(4$~b1#A,pBH#3#0(4(4^(4$a1$0$0$0,f8H$kZ1#8$0$x2,uCH#8$a1$0$0$\
0,f8I$bu1#8#0(1$~v1#8#0(1#6#0(1(2$~b1#A,pBH#4#0(4$~b1#A,pBH#3#0(4(4,WDI(6^(5$E$0$0$0$r4$0$rA(2,y1\
H$G$0$P,WDH(3(6(6(5#0<1Q!wa1(4^(6/2&L,Y3F;_a1F(2/
PiLp.pseudoMetricAux._proof_6 3 _I!pI/aG&x4.dV#0(2/uF$lbB.qc1.Yc1!Wm1!wo1(4/
PiLp.seminormedAddCommGroup._proof_1 1 oT$ZF$0$v4.zG&vZ4.nS$bq4!iT(3(4/
PiLp.single_apply 2 o6!g6/0!o6/
PiLp.single_eq_of_ne 1 f4!Y4/
PiLp.single_eq_of_ne' 1 f4!Y4/
PiLp.single_eq_same 1 o3!h3/
PointedCone._proof_1 1 S$Zf9#3#2#1#0(4/
PolishSpace.instENNReal 1 k4$lX5$tB$0.j1(2$cvA$0.j1$wXA(3(2/
Polynomial.C._proof_2 1 o8!o7/
Polynomial.C._proof_3 1 c5!z4/
Polynomial.C_0 1 a4!x3/
Polynomial.C_dvd_iff_dvd_coeff 6 mY1$oo1#B$t5$1.zE.aF,_W1F#1(5.kT$kc1$1$yI#1,_W1F(4.rT.tT.jT$jiB#\
B#1#A#8(4(8/e4$oo1#9.yZ1.gM._Z1.nM.rM.cN!vb1(8/y2$se4._b1.ac1#0#A.ec1.sc1(6/r1!nS/L$sc6._b1.ac1#0\
#A.ec1.sc1(6/k1!mj1/
Polynomial.C_eq_intCast 1 Z4!w3/
Polynomial.C_eq_zero 1 h3$~f3#2#0(2/
Polynomial.C_mul' 1 fC!eC/
Polynomial.C_neg 1 Z2$fZ4#2.D.K.Q(4/
Polynomial.C_sub 1 a2$fZ4#3.E.L.R(4/
Polynomial.Monic.add_of_left 1 g6$k2.u1.r2!e3!f6(4/
Polynomial.Monic.as_sum 4 aA!ZA/C!mA/4!nA/jA$aw1.i2.hC.qF.qC.WF.WF!_K$_X1.i2.WF(2(8/
Polynomial.Monic.degree_le_zero_iff_eq_one 1 l4$Y1.p2$r1.o2.n1(2$pH.n1.o2(2!e4(4/
Polynomial.Monic.degree_map 2 n8$nw2#7#6.b2.e2#0(5/Z1$p4.y8$eg6#6.c3.b5!m9(4(2/
Polynomial.Monic.degree_mul 3 W6$dV.x2.u4#3#0#2(5/Z7$Y1.kA$ih1.x2#3.a5(3$aa2#5#4#3(3#0(4/0!aD/
Polynomial.Monic.degree_mul_comm 3 i5$~a1.q2.m4#3#1#0(5/V$dV.q2.m4#1#0#3(5/b7$Y1.oB.yC!jD#0(4/
Polynomial.Monic.eq_X_pow_iff_natDegree_le_natTrailingDegree 6 j4&dP.o2!v3.s2(3/z3$ey9#5#4.e5.o2$\
yw9#5#4.o2(3(5/0&jY3.h5.o2!l7.f5!h8(5/Z9!fH/i4$oo1#7.lK$Y5.oK$kd1.lI.tG!pL(8/d2!~N/
Polynomial.Monic.eq_one_of_isUnit 3 fC&rv3.aA!wA.k6.z7!dC(5/0$jx3.k6.z7!fC(3/1$~j5#8#7#6#5!hC(5/
Polynomial.Monic.mem_nonZeroDivisors 1 ~5$zsA#3.z3.s4.p5$Y1$sk2#3._3,i3E$hl4._3$ysA#3.z3(2(2.p5(5\
$uG#3.p5$wv1#3%1$rm2#3.c4(2(3(3$~sA#3.z3.p5(3!z5(4(5/
Polynomial.Monic.mul 5 s6$ag2#6#5#4#2(4/9$ag2#6#5#3#1(4/f1$tf4#6.o4.x3.x4!g7!Z8(6/x6!~E/3$Y1.w8.l\
9!WA!fF(4/
Polynomial.Monic.mul_left_ne_zero 5 aE!ZE/R$Y1.kE.eE$XH.jE.dE!xE(3#0(4/5$Y1.d9.~9!hA!bF(4/1$jW1.k\
6.p6.b8.v6!x8!dF(6/1!fF/
Polynomial.Monic.natDegree_eq_zero 1 b4&y3.X3!y3(2/
Polynomial.Monic.natDegree_map 2 eB$rn5#7#6.n3.q3#0#3(6/3$by9#6.s1#4.m1!_1!gB(6/
Polynomial.Monic.natDegree_mul 2 Z5&Za1.p2!n4.n2!j4.l2!v3(6/z4$e_2#6.j6.Y7!w9.X6!_8(6/
Polynomial.Monic.ne_zero_of_C 1 u7$~f3#6#5(2/
Polynomial.Monic.not_dvd_of_natDegree_lt 1 s8&d~8$ss1#B#A$ja1.X7.X7.X7$ua6.X7$lo5.X7$edA.X7$ze9.X\
7$xeA.X7.j8(2(2(2(2(2#9#3(6(3.b5#0.x6!p8(5/
Polynomial.Monic.of_mul_monic_left 2 _5$tf4#6.n2.b4.c3!h5!z5(6/0$Y1.g2.e3$XH.f2.d3!~3(3!_5(4/
Polynomial.Separable.eval₂_derivative_ne_zero 3 sK$Xq2#C.aG.uJ.wJ#5(5/T$Xq2#C.aG._K.WL#4(5/w5$rvB\
.YB.YB#D^.uC.dF.sF#0(6/
Polynomial.Separable.map 1 hS!aS/
Polynomial.Splits.X_sub_C 1 v4$q~3#2#0#1(3/
Polynomial.Splits.degree_eq_one_of_irreducible 1 _4$rX9.Z2(1/
Polynomial.Splits.eq_prod_roots 5 rB$Y1$K.h2.g6.eB(3.s9$qj5#5.f6.r9.g2(4#0(4/Z1$Zg2#5.g2(2/q3&f~8\
#5#4.g6.eB!rB!vC.d8(7/I&e~8#5#4#3!~9.g6.d8!kG(7/w6!sN/
Polynomial.Splits.exists_eval_eq_zero 3 _B$p4.W9!sB(2/ka1&bs9#E#D._f1.kk1.qi1!wi1$Wk5#E.Yk1#5$oC#\
E.Yk1(2(4$Wk5#E.Yk1#5$b4$ZE#E.bk1$f3#E.Yk1(2$f3.bk1$~5#E.Yk1(2(2(4#E#E,bk1H^$aE#E.bk1$f3#E.Yk1(2$\
f3.bk1$~5#E.Yk1(2(2(4$wF#E.Yk1(2#5(6(4!al1#5!rl1!wl1.if1._b1(E/E&as9#E#D.Zg1.if1.mi1!ph1.ud1!ih1.\
_b1!jm1(A/
Polynomial.Splits.mem_range_of_isRoot 2 W9!~8/Z3$Y1.zA.vA!~B#0(4/
Polynomial.Splits.natDegree_le_one_of_irreducible 4 s3&tn1.X2!Y3(2/eE&gq1.YH!uH.WG!pH(4/aJ!Wb1/wJ\
&se4.dt1!au1.gt1!_t1.jr1!Zt1.wp1.lr1!vr1!ut1(A/
Polynomial.Splits.of_dvd 4 qC$rd6.o6.hA#9#3#0(5/5!qC/B$eg4.o6.hA#9#3#0(5/4!cD/
Polynomial.Splits.of_natDegree_le_one 3 ~F$k2$K.l9.bC._D(3$K#9#5.nE(3$oa4#9#5.a8(3#0(4/8$rP.l9.bD\
.bC!~F.eC(5/v6$oy9#9.a8.bC.eC.aL(5/
Polynomial.Splits.of_splits_map_of_injective 1 he1&bm7#8#7.v6.xM.qK!iN.tS.aS.WV!WU.pI!xP.vG!tT!Ye\
1(F/
Polynomial.Splits.zero 1 l3$Zg2#1#0(2/
Polynomial.X_dvd_iff 2 i9!b9/d8$iV.u2.dH#1!kH(4/
Polynomial.X_dvd_sub_C 2 x7$u~3#2.o3.G(3/H$k2.r3.e4!l4!Z8(4/
Polynomial.X_mul 4 o5!h5/E!z5/xE!qK/z4!pP/
Polynomial.X_mul_divX_add 4 vD$dV#3.i6.gB!hC.kB(5/Z1$u~3#3.e8#2(3/S!nF/t3!gJ/
Polynomial.X_ne_zero 1 u5$rj5#2#1#0.G$zx9#2#1(2(5/
Polynomial.X_pow_add_C_ne_zero 1 v5$jW1.o3.t3.s4.z3!l5!u5(6/
Polynomial.X_pow_mul 2 iB!dB/h6$kw2.p6.zB#3#3.jC.z7$_X1.p6#3(2!pH(8/
Polynomial.X_pow_sub_C_ne_zero 2 s9$Wg3#5#0#4(3/C!YA/
Polynomial.X_sub_C_ne_zero 1 v5$rj5#3.E#1$uy1.F.F.F,W3E.f1,Z4E(6$bk5#3#2#0(3(5/
Polynomial.adjoin_X 1 xM!wM/
Polynomial.aevalEquiv._proof_2 1 Y2$zv9#4#3#2#1#0(5/
Polynomial.aeval_C 1 b2$Zg3#6#5#4#3#2(5/
Polynomial.aeval_X 1 Z2$Zg3#5#4#3#2#1(5/
Polynomial.aeval_X_pow 1 b2$Zg3#6#5#4#3#2(5/
Polynomial.aeval_algebraMap_eq_zero_iff 1 rH$XtC#D#C.y4.gD.rE.h7.cC#3!rF!yG(A/
Polynomial.aeval_modByMonic_eq_self_of_root 3 pD$aw9#8#7.r3.~3#4#2.i7#1(8/O$qm1#7.W9.fA#0.hA(5/T!\
XF/
Polynomial.aeval_monomial 1 c2$Zg3#7#6#5#4#3(5/
Polynomial.aeval_neg 1 g7$_n5.~1.b1#5.p4.W5.f2$rk4.~1#6.b1#5.Z1.m1.p1.z1#1.f2!d7(B(7/
Polynomial.aeval_primPart_eq_zero 4 e9$tv9#B.p5#3,WGF#1(5/l7!tG/0$WjC.gA#C#9$mh3#C.l9(2.fB.oA$ka3\
#C.l9#0(3!uE.uA!oD.zA$ff4#C$mh3#C.l9(2.zA$zu3#C.l9#0(3!uG(5(C/y7$bw2#B#8.o5.c5#5.YI.z7#2(8/
Polynomial.aeval_sub 1 n7$_n5.c2.i1#6.w4.d5.m2$rk4.c2#7.i1#6.g1.t1.w1.a2#1.m2!k7(B(7/
Polynomial.aeval_zero 1 s3$xoA#5.M#4#3.X1.i1#2#1(8/
Polynomial.algEquivAevalNegX._proof_1 2 Z4&ie8#1#0.c2.f2!n2.V!~2(7/8!Z4/
Polynomial.algEquivOfCompEqX._proof_1 1 Y3$jw9#4#3#1#2#0(5/
Polynomial.algHom_ext' 1 b7$jx9#B._4#9#8.Z5#6.g5#4(8/
Polynomial.algebraOfAlgebra._proof_1 1 dL!cL/
Polynomial.algebraOfAlgebra._proof_2 2 vF!uF/0!vF/
Polynomial.as_sum_range 1 v2&u1.Q(1/
Polynomial.as_sum_range_C_mul_X_pow 1 v2&u1.Q(1/
Polynomial.associated_content_C_mul 2 w9$Zg2#5.g2(2/e1$rP#5.k6#2#0.X6(5/
Polynomial.card_nthRoots 3 qH$p4.Y9#0(2/d8$pv9#6.iM#2.c7(4/s3!oT/
Polynomial.card_roots 1 i8.n6/
Polynomial.card_support_eq_zero 1 Z3$i3.T.k1!x2(3/
Polynomial.card_support_eraseLead_add_one 2 tB&eY2.w7.c9!XA#2!rB(5/G!dC/
Polynomial.coe_add 1 t9$bM#4.h5.u7.d6.w7.h6!o9!s9(8/
Polynomial.coe_lt_degree 1 w9$i3.x2.X3!p9(3/
Polynomial.coe_monomial 1 zB$uU#4.iA.v7.lA.z7#1.j8!fB(8/
Polynomial.coe_mul 1 eF$WR#6.YC.vD.jE.qE.uE!ZF!dF(8/
Polynomial.coeff_C 3 qE$iXC,uDD,~DD,qCC$XX2#7#6#5#4#3#2#1#0(8(4/~1$wb2$1#1.q2(3/I$oo1#3.r2._4.v2.\
X5#2.Y3!qG(8/
Polynomial.coeff_C_mul 2 m8$XX2.U$1.Y1.d1.a6.p6!j8#3(8/g2!wA/
Polynomial.coeff_C_mul_X_pow 1 WA$oo1#4.u7.p3.w7.t3#2.X4$wb2$1#1#0(3(8/
Polynomial.coeff_C_of_ne_zero 1 c5!~4/
Polynomial.coeff_C_succ 2 b6$qw1#0(1/A!d6/
Polynomial.coeff_X_add_C_pow 6 jI$mi3#4#4.c1#4#3#3.l5.cC.mC.lC.WC(B/zH$dV#7.jU.lV!Ya1.XW1(5/5$dV#\
7.jU.YW1!ha1.mW1(5/8!na1/l8$~a1#5.n9.wA.Wg1!bi1(5/_1$kw2#4.v3.ue1.r4.c5.c5!nf1$_X1#4.c5(2(8/
Polynomial.coeff_X_add_one_pow 1 gC!ZC/
Polynomial.coeff_X_mul 2 j4$xv9#3#2#1(3/T!a5/
Polynomial.coeff_X_mul_zero 2 v4$dV#2.L.n3!m4.r3(5/9!w4/
Polynomial.coeff_X_of_ne_one 1 y4!r4/
Polynomial.coeff_X_pow_self 1 ~4!s4/
Polynomial.coeff_add 1 v8!u8/
Polynomial.coeff_comp_degree_mul_degree 5 oM$oa1.uE#3(2/0$xx3#2.sE.uE!sL!oM(5/3&_G.yG#2.uE!pK.wG!\
zI.sE!pM.lG!aH(A/x9$~f3#5#4(2/W1$dV.bR$gb6.bR.jR(2.cS!qW1.sS(5/
Polynomial.coeff_derivative 9 wT$dV#7.pO.kP$~a1#7.pO.XP.jP!yR(5.bQ(5/k6$fn3$1$1$XG#5#3!ea1(6/Z1$~\
a1#8.nK.iX1.~X1!ja1(5/p5$dV#4.o9.mA#0.bc1(5/u2$dV#4.o9.cc1!Xh1.lc1(5/7$p4._c1!wj1(2/Z2$p4.iI$x6$1\
.hI#0,zY1D(4(2/F$teC#3.iI.lI.i5.rI!cm1(6/Y2$kw2#3.n3.e4.e4.bI.j5$_X1#3.e4(2$~o5#3#2#0(3(8/
Polynomial.coeff_eq_zero_of_natDegree_lt 2 q8$Y1.j6.o5!l8#1(4/2$~z2.T.a1.p1,p4F.g1;q8F$ag3#4#3#2(\
3(7/
Polynomial.coeff_expand 6 WU$x6$1.jS#3$gZ9#8#5#3#7!dT(5(4/B!cU/g4$bfC#7.sU.vU.ZH(4/Z2$se4.bO.eO!_\
Z1#6.eN.qJ(6/b3!zd1/7!ae1/
Polynomial.coeff_map 2 oQ$lw9#7#4.gL#1#2(5/a4$kg2#7#6.W6.Z6#2(5/
Polynomial.coeff_monomial 1 _6!r6/
Polynomial.coeff_mul 1 ~9!_9/
Polynomial.coeff_mul_C 2 e8$XX2.T$1.X1.c1.b6.p6!b8#2(8/g2!oA/
Polynomial.coeff_mul_X_pow 2 kJ$~a1#9.iC.zC.gF!hI(5/h4!qN/
Polynomial.coeff_mul_degree_add_degree 5 eJ$dV#9.gC.yC!bI.XD(5/X5!fO/3&iX5.gL#5#0#4.iL!iO(6/_3&jX\
5#5.gL#0#4.iL!iO(6/~5$~a1#B.yS.hT.lT!gX1(5/
Polynomial.coeff_natCast_ite 1 b6$XX2.K$1.O.T.i1.f5!Y6#1(8/
Polynomial.coeff_ofFinsupp 1 n2!g2/
Polynomial.coeff_one 1 d5$oo1#2.W2.X3.a2.a3.s2.y2!d4(8/
Polynomial.coeff_one_zero 1 n4!e4/
Polynomial.coeff_pow_mul_natDegree 2 yS!rS/n9&iv5.bV#4.gQ#0.pZ1!zZ1(6/
Polynomial.coeff_reverse 1 Z5!y4/
Polynomial.coeff_scaleRoots 1 fN$p4.i6$h7#5$n5#5#5#5$a7#5$nY2#5.c5(2(2.r5.g6(6.kB$rP#5.c5.r5#0.g6\
(5(4(2/
Polynomial.coeff_scaleRoots_natDegree 1 uA!nA/
Polynomial.coeff_sub 1 uB$im6#4$1.V$gm6#4$1.V.m9(4(4/
Polynomial.coeff_toSubring 2 cI$uU.r2.mD.sG.tD.wG.q6.d6!kH(8/k4!kM/
Polynomial.coeff_zero_eq_eval_zero 3 ZG$oxC#5.eF#2#0(4/6$~a1#5.zA.uD.~E!ZG(5/7!gG/
Polynomial.coeff_zero_reverse 3 r5&~S.i2(1/b2$qw9#2#1#0(3/0!x7/
Polynomial.content_C 1 kB$k2$K.r1.r6.j9(3$K#4#1.XA(3$oa4#4#1.q1(3#0(4/
Polynomial.content_dvd_coeff 1 k8$x1.s7.W7$ky9#5#1.y3#2(4#0(4/
Polynomial.content_eq_zero_iff 2 rD$c6,xBF,gAF,lDF#1#0(5/s4$c6$K#5.m8$k8#5.dE$kc1$1$yI#0.bE(4.y6.\
m8(5(3.lF$YsC#5.dE$kc1$1$yI#0.bE(4.y6.m8(5$h7#5$k8#5.dE$kc1$1$yI#0.bE(4.y6.m8(5.m8$wz2#5.dE$kc1$1\
$yI#0.bE(4.y6.m8!cH(6(4(4/
Polynomial.continuous_eval₂ 1 y5$av3#7#4.r5#3(4/
Polynomial.count_map_roots 2 q8!p8/fS&fY2#A#8$_~3#B#A.uW1.uF#4$oC#B.uW1(2(6.oY1!pa1$_~3#B#A.uW1.u\
F#4$b4$ZE#B.yW1.gZ1$f3.yW1$~5#B.uW1(2(2(4#B#B,yW1H^$aE#B.yW1.gZ1$f3.yW1$~5#B.uW1(2(2(4$wF#B.uW1(2\
#1(6(6.rZ1!ya1.bY1!~Z1(A/
Polynomial.count_roots_le_one 1 m3&oy2.n1.Z2!z2!l3(4/
Polynomial.degree_C 1 rA!v9/
Polynomial.degree_C_mul 1 d7!W7/
Polynomial.degree_C_mul_X_pow 1 a7!z6/
Polynomial.degree_X_add_C 2 n5&yM/m3!x8/
Polynomial.degree_X_pow 1 p6!i6/
Polynomial.degree_X_pow_add_C 3 q7$kf1$1$ZM$iz1(3/y1!m9/q3!~C/
Polynomial.degree_X_pow_sub_C 3 u9$Wg3#5#0#4(3/f1!xA/1!ZB/
Polynomial.degree_X_sub_C 3 d8$Wg3#3#0#2(3/d1!e9/1!m9/
Polynomial.degree_add_divByMonic 8 v4$rE.Q.w1.u2.i3._2.i3!q4!u4(8/e4$aq2.Q.X1.u2.X3#1(5/1!Z9/y3$a\
g2#7.o9#4#3(4/y2$Y1.dD$ih1.XF.~9.gF(3$aa2#7.o9.~9(3#0(4/0!_F/h9$zc6.Q._I.aK$_v5$1$pO$1$uY2(2(2.Y1\
$zv5$1$pk1$1$lW1$1$pO$1$uY2(2(2(2$YK$1$WP(2!aO(4$wY9.Q.YL.XN!bO!vO.ZK(6(7/3$zd6.Q.X1.fG.cH.uG!lH!\
kP(7/
Polynomial.degree_add_eq_right_of_degree_lt 1 k4!d4/
Polynomial.degree_add_le 1 b6!i5/
Polynomial.degree_derivative 4 _H$ec5#1.gG!yH.h4(4/u3$lb1.c4.h4!sL(3/j3!aP/n2$Y1.yI.gJ!_J!sR(4/
Polynomial.degree_divByMonic_lt 1 lK$kf1$1$ZM$iz1(3/
Polynomial.degree_divX_lt 5 zS$Zk5#6#5(2/sD#1/0!qg1/6$~T.l1.kX1.WZ1.dX1.y5!xa1!sg1.hU(8/2$zd6.l1.\
w1.zT.hU.YU!mW1!_g1(7/
Polynomial.degree_eq_one_of_irreducible_of_root 2 cJ$g_2.n4.jF.X5$hl2.n4$s~A$1$lx3(2$u~A$1$lx3$ba\
9(3(3(4/z6!_P/
Polynomial.degree_integralNormalization 2 uD#0/V$e_2#4.ZB.iC!oE.pB!vD(6/
Polynomial.degree_le_degree 1 c7$ZW2.x1.Y2.g2,j6F.e2;Z7F$ag3#4#3#2(3(7/
Polynomial.degree_le_mul_left 1 e6$Xw5$1.WA.u4(3/
Polynomial.degree_lt_degree_mul_X 3 f5$Zk5#4#3(2/v8$uo2.m6.rB.f9.yB(4/m2!pG/
Polynomial.degree_lt_iff_coeff_zero 2 ~7$Xt7.D#2.g4.c5#1#0.t6;u7D(8/q3$rw5#1#0(2/
Polynomial.degree_lt_wf 1 d1!c1/
Polynomial.degree_map_eq_iff 9 qA$kg2#6#5.q2.t2#2(5/Q$q6.t3$qF$td1#5.e3.s3(3!rA(2(2/O$p4.a4#0(2/n\
3$ay9#6#7#4.WE#5#2#0(7/y3$Y1$i7.v1.bI.i5(3$ih1.wI#3.ZJ(3$x~3#8#6#3(3#2(4/0$jW1.v1.bH.bI.i5#1!tJ(6\
/0$x1$i7.v1.bH.i5(3.jG$bx9#7#5.aG(3!uJ(4/0!vJ/j9$c6$t5$1$~A$1(1$e9$~A$1(1$1$uI$1(1(3$sy9#8#6.jO(3\
.qP(5.tP$kiB#8.qP#6.jO(4$hy9#8#6.jO#0(4(4/
Polynomial.degree_map_eq_of_leadingCoeff_ne_zero 1 gC$ZW2.e2$hj3$1$WP(2.x7.g8.n7!fC$ag3#7#5#3(3(7/
Polynomial.degree_map_le 3 l9$yj5#7#1#5#2#0(5/b1$kg2#7#6.Y5.b5#3(5/A!tA/
Polynomial.degree_modByMonic_lt._unary 1 aP#0/
Polynomial.degree_monomial 1 W7!c6/
Polynomial.degree_monomial_le 1 hA$cg3#4#3#2(3/
Polynomial.degree_mul 2 g6$dV.d3.Y5#2#0#1(5/k3$~a1.y5.~8#3#2#0(5/
Polynomial.degree_mul' 2 y7$x1$ih1#4.q2.X3(3.W2$aa2#4#3#2(3$af4#4._2.q2.s2#0(5(4/y3$x1$ih1#5.r3.W\
4(3.~7$aa2#5#4#2(3$dg4#5.z3.p3.r3#1(5(4/
Polynomial.degree_mul_C 1 c7!~6/
Polynomial.degree_mul_le 1 bA!k9/
Polynomial.degree_mul_leadingCoeff_inv 1 h8!a8/
Polynomial.degree_of_subsingleton 1 h3$Y1.S$uG.W1#1.g1(3$zw9#3#2#1(3!j2(4/
Polynomial.degree_pos_induction_on 3 Z9$aa4$1.i8.e1(3/dL$k2$uG.xB.aR.dS(3$uG#D.ZR.zS(3$ah2#D.ZR#C\
(3#0(4/8$dV.xB.xR.aR!hU.zO(5/
Polynomial.degree_pos_of_irreducible 1 Z8$x1$V$1$o4.b5$ss1#3.c2#1(3(4$V.d1$l2.d1$hj3$1$WP(2(2.y1.\
e2(4$iy9#3.c2#1(3$Yy4#3$eh3#3.a2(2#1#0(4(4/
Polynomial.degree_pos_of_root 2 r9$c6.a9.o8!o9#2(4/d1$Y1$uG.c3.d6.m6(3.r7$iv9#7.c6#5(3!t9(4/
Polynomial.degree_pow 1 b3$pw8.X1.c1.l2.s2.Y3#1#0(7/
Polynomial.degree_pow'._f 1 zJ$dV#8.zC.uG#0.XG(5/
Polynomial.degree_smul_le 2 z8$yj5#7#1#6#2#0(5/I!d9/
Polynomial.degree_sub_lt_left 6 o9$Zy9#8#8.l6#6.l6#5#4(7/jH!eQ/8!aR/i4$nt1.J.~D.YV._A.lT!kV!rV(7/\
1$he6.J.iT._A.yD.~D!WV!sV(7/0$~z2.J.aC._A.sT.ZD!uV!ZT(7/
Polynomial.degree_sum_le 3 v4$Xw5$1$YK$1$WP(2.j3(3/b7$Wo3.L$t9.L$nK.L$~K.L.qB(2(2(2.o7.sA#0.k7(6/\
1$ij3$1$WP.b7.p7._7!mA!WC(7/
Polynomial.derivative._proof_2 9 rG$Y1$K.g6._B.qE(3$K#4.zB.oB(3$o~3#4.zB#3(3!lF(4/7$rP.g6.vD._B!r\
G.oC(5/7$p4.cD!zG(2/s4$kR#6#5#1#0.XI(5/n1$gv9#6.vI._I#5(4/F$py9#6#5.wI.~I.dI(5/7$p4.ZJ!~N(2/D$uYC\
#5(1/L!ZP/
Polynomial.derivative._proof_4 6 ~J$Y1$K.b9.rF._H(3$K#4.qF.fF(3$o~3#4.qF#3(3!vI(4/7$rP.b9.aH.rF!~\
J.fG(5/7$p4.nG!dK(2/Y9$za1#5.v2.g3.l3.W4#3.vR(7/7$za1#5.v2.g3.l3.W4.xP.x4(7/x2$za1#5.v2.g3.l3.W4.\
xP.x4(7/
Polynomial.derivative_C 6 hC$YX4#4.q4.Y5.d5.s5#0.n6(7/f5$~a1.A.p3.sD.t8!kH(5/x1$dV.A.p3.uD!rH.i9(\
5/8!nJ/O$~a1.A.p3.x2.t8!kH(5/4$dV.A.p3.u8!pK.i9(5/
Polynomial.derivative_C_mul_X_pow 1 mD!fD/
Polynomial.derivative_X 2 XB$_m2#1#0(2/9!YB/
Polynomial.derivative_X_pow 4 nB$Wz2#9#9$S^.Z7#5#4#3(6/l7$_m2#2#1(2/L$ao4.k1.B.B.X2.b2.z2.n5!rJ(8\
/d4$nZA#2.B.N.m3._3.i4.X6!zN(8/
Polynomial.derivative_map 6 vR$dV._4.uQ.kN$k2$uG._4.kN.yP(3$uG#7.jN.hN(3$ah2#7.jN#5(3!pP(4.jM(5/r\
2&db1.fS#0!wS(3/r9$qm1.x2.ad1.wZ1$k2$td1.x2.wZ1.ec1(3$td1#6.vZ1.tZ1(3$uaB#6.vZ1#4(3!~b1(4.tX1(5/C\
&db1.oS#0!me1(3/l7$jv9#7.Yj1.~7#5(4/h4$p~3#8.Xj1.gE#6(4/
Polynomial.derivative_monomial 4 cH$k2$uG.C.jD.bF(3$uG#3.iD.gD(3$ah2#3.iD#2(3!WG(4/7$dV.C.fE.jD!c\
H.fC(5/8!kH/P!gI/
Polynomial.derivative_mul 18 hE$ts1#7#6#3#2#4(5/Z4$ts1#7#6.oB.sB#4(5/3$ts1#7#6#3#2.xA(5/vC$Xn2#9#\
8._R#3#2(5/e3$Xn2#9#8.jS#3#2(5/G$Xn2#9#8._R.~S.cT(5/kP$~a1#8.yv1#1.qs1!ly1(5/3$~a1#8.yv1#3.rs1!sy\
1(5/W3$mi3#8#8#8.l9#7#7.~N.oM.wM.xM.hM(B/3$Y1$uG.l9.ts1.av1(3$uG#8.ss1.~v1(3$de6#8.l9.ZO.zv1.Yv1.\
mO!y~1.wr1$ck5#8#7.vr1(3.ss1(A!wy1(4/w1$~a1#8.yv1#1.qs1!ly1(5/2$~a1#8.yv1#3.kt1!wX2(5/2$cg3#8#7.Y\
t1(3/WE&4.wi2(1/y4$Y1$uG.gQ.bj2.vk2(3$uG#A.aj2.nm2(3$de6#A.gQ.ka2.lm2.tk2.Wb2!xq2.xi2$ck5#A#9.wi2\
(3.aj2(A!Yo2(4/Z2$~a1#A.km2#3.Yj2!un2(5/2$~a1#A.km2#5.rj2!Yt2(5/2$cg3#A#9.oj2(3/
Polynomial.derivative_of_natDegree_zero 1 Y8!x7/
Polynomial.derivative_pow 3 oE$k2$uG.s5.w8.p9(3$uG#3.v8$wv1#3%0$tj3#3$cz8#3$gb6#3.r5(2(2(2(3(3$ah\
2#3.v8.r5(3!iD(4/u1$dV.s5.v9.w8!oE._8(5/8$dV.s5.v9.~8!hG.X9(5/
Polynomial.derivative_pow_succ 16 dC!cC/z4,pg1E/dJ$ts1#5.y1.lX1.nX1.gT(5/Y1$ts1#5.y1.aZ1.dZ1#3(5/\
u9$pj5#5.y1#1(3/F$ts1#5.y1.oi1.vg1.jM(5/_3$~o5#5.y1#1(3/f1$fv9#5.go1.cM.y1(4/K._Y1/_1$ts1#5.y1.gn\
1.cf1.gT(5/M$vrB.z1.aS.eh1!fa1.ki1.gT(6/A$ts1#5.y1.sm1.gT#3(5/9$ts1#5.y1.zi1.gT#3(5/A$ts1#5.y1.Ym\
1.yd1.jM(5/9$ts1#5.y1.~i1.yd1.jM(5/I!fw1/
Polynomial.derivative_sub 1 Y5$mi3#3#3.L.L.K.K.h1.h1.s1.s1.Y1(B/
Polynomial.derivative_zero 1 i1$cx9#1#0$wv1.A%0$tj3.A$vj4.A$ZW3.A$sq2.A$Wk6.A.K(2(2(2(2(2(3$jy9#1\
#0(2(4/
Polynomial.divByMonic_eq_zero_iff 1 iA$x1.c4.j4!W5!hA(4/
Polynomial.divByMonic_zero 1 bJ$ex9#3#2.Z2#1#0(5/
Polynomial.divModByMonicAux._unary.eq_def 1 oW3!nW3/
Polynomial.divModByMonicAux.eq_1 1 _K!vK/
Polynomial.divX_C 1 Z6!w5/
Polynomial.divX_X_pow 4 qF$oo1#5.uD._B.xD.WC.oC.tC!qE(8/k2$qw1#2(1/z1$fz1#2.w2(2/5$XX2.sA$1.wA.~A\
.tB.xF!aK#0(8/
Polynomial.divX_eq_zero_iff 2 y7$dV.p1.q6._3#0.Y4(5/Y3!uA/
Polynomial.divX_mul_X_add 4 vD$~a1#3.i6.gB.kB!oD(5/Z1$u~3#3.e8#2(3/S!nF/t3!gJ/
Polynomial.div_modByMonic_unique 13 WI$uZ4.x3.x3.v7(3/Z1$Xn2#8.w3.v6#4.bI(5/0!aJ/l1$tf6.x3.WF.WH#\
5.W4(5/6!uK/e3!XO/L$~mC.x3.h7.i9.d4(4/c3!vR/n4$he6.f2.lU.wS.xT.zT!gW1!oW1(7/i9$zc6.f2.oY1.mZ1$_v5\
$1$pO$1$uY2(2(2.aT$zv5$1$pk1$1$lW1$1$pO$1$uY2(2(2(2$YK$1$WP(2!we1(4$Y1$~1.f2.aT$m1.f2%0$i2.f2$WWB\
$1$u2$1$sC(2(2(2(3.mZ1(4$ih1.XY1.lZ1.vi1(3$wy9#C._X1.lZ1(3#0(4(7/_4$ag2#C._X1#9#6(4/f1$x6.f2.mg1.\
nZ1!Zm1(4/h2$~a1.XY1.xn1.on1.lZ1#0(5/
Polynomial.div_wf_lemma 2 cB$dy9#7#7.g5#4.g5#5!ZB(7/dD$iV#8.iM.yC$qx9#8.W9.yC.WE(4(4/
Polynomial.dvd_content_iff_C_dvd 1 lC!kC/
Polynomial.dvd_iff_isRoot 2 X6!W6/w5$Y1.ZB.~A!tB#0(4/
Polynomial.dvd_term_of_dvd_eval_of_dvd_terms 1 fS$ezB#8.a2#5.tL.l8!eS$k2$aY7#8.b2.tL.l8(4.kP$cxC#\
8.Z2.l8(3!XS(4(7/
Polynomial.eq_C_content_mul_primPart 1 n9$Zg2#4.Y2(2/
Polynomial.eq_C_of_degree_le_zero 2 s7$iV#4.x6.W6!l7(4/g6!wD/
Polynomial.eq_X_add_C_of_degree_eq_one 1 yA#0/
Polynomial.eq_X_add_C_of_degree_le_one 3 kD$pw9#4#3.X9(3/t4$av5#5$S.XH(3/Y1!eJ/
Polynomial.eq_mul_leadingCoeff_of_monic_of_dvd_of_natDegree_le 2 lG$k2$uG.f6.WD.XC(3$uG#B.~C.yE(3\
$ah2#B.~C#A(3$k2$uG#B.~C.yE(3$uG.f6.YC.XC(3$dx5#B#A.YC(3!cE(4(4/l4!lK/
Polynomial.eq_of_monic_of_associated 1 h8$iV.e4$ja1.e4.e4.e4.v4#7$wv1.e4%1$rm2.e4$sy8.e4.t4(2(2(3\
(6#7$zv8.e4.r4#7(3(4/
Polynomial.eq_of_monic_of_dvd_of_natDegree_le 2 j8$_m2#7#6(2/K!v8/
Polynomial.eraseLead_add_C_mul_X_pow 1 Z7!y6/
Polynomial.eraseLead_natDegree_lt 1 Z2$ux9#3#2#1.g1!X2(5/
Polynomial.eraseLead_ne_zero 3 r7&to8.z6#0.~6.Z4!p7$dI.z6.w6(2(6/1$nQ.Z4!r7(2/2!v7/
Polynomial.erase_zero 1 Y4!v3/
Polynomial.eval_eq_sum 1 h6!a6/
Polynomial.eval_map_algebraMap 1 x5!q5/
Polynomial.eval_natCast 1 z3!q3/
Polynomial.eval_prod 1 n2$cZ4.N#5.i1.l1(4/
Polynomial.eval₂AlgHom._proof_2 1 W3$hx9#A#9#8#7#6#5#4#3(8/
Polynomial.eval₂_C 3 zB$qm1#5.w8.y7!gB.a7(5/8!zB/M!sC/
Polynomial.eval₂_X 4 vA$qm1#4.h8.j7!iA.t6(5/8!vA/z1$fv8#4#5#2#3(4/O!oD/
Polynomial.eval₂_X_pow 2 nE$nw2#6#5.X3.f7#2(5/K$fl3#5#5$S^.a5.r2.u7!bF(6/
Polynomial.eval₂_add 5 tC$qm1#7.dA.g8!kC.w8(5/7$r3.o9!tC(2/b7$go2#A#9.tD.wD(4/J$lh3#9#5.fH.jH.aF(\
5/7$r3.WG!wK(2/
Polynomial.eval₂_at_apply 3 dI$_tA#6#3.e1.h1(4/e3$eaA#8#5.X3.a3#3.jK.j7(7/I$zaA#8#5#7#4#3#2#1(7/
Polynomial.eval₂_eq_sum 1 i6!b6/
Polynomial.eval₂_eq_sum_range 1 sA!jA/
Polynomial.eval₂_eq_sum_range' 2 ZD$qm1#8.XC.b9!wB.n4(5/9!dD/
Polynomial.eval₂_hom 1 d5$ox9#6#4#3#5#2#1#0(7/
Polynomial.eval₂_monomial 4 mB$kg2#7#6.j1.v3#3(5/8$qm1#6.n9.p8!mB.x4(5/8!vB/8!aC/
Polynomial.eval₂_mul_C' 2 ~E$mw9#A#8#1#7#0(5/b1$kg2#A#9.n9.q9#4(5/
Polynomial.eval₂_mul_X 3 oB$nw2#8#7.b4.e4#3(5/f2$nw9#8#6#1#0(4/I$kg2#8#7.b4.e4#3(5/
Polynomial.eval₂_mul_noncomm 2 pA$go2#B#A.W5.Z5(4/n4!aF/
Polynomial.eval₂_neg 2 aB!zA/2$ad4#3.i2.w1.n2!cB(5/
Polynomial.eval₂_ofFinsupp 1 i4$go2#6#5.d3.g2(4/
Polynomial.eval₂_one 1 e7!X7/
Polynomial.eval₂_pow' 1 YI$oq1#8.mF.pF.lD.hA.hA#0$yr2#8.hA(2(8/
Polynomial.eval₂_reflect_eq_zero_iff 3 hA!eA/r4$_w1#8.n9.pB#0.ZC(5/i9$_w1#8.n9.xL#0.lK(5/
Polynomial.eval₂_sub 2 _B$spB#3.t2.x2.z2(4/2!WC/
Polynomial.eval₂_sum 1 tJ!sJ/
Polynomial.eval₂_zero 1 e6!~5/
Polynomial.exists_forall_norm_le 2 X6$zh4#5.y5(2/lB$gx9#6._A.W2.fC(4/
Polynomial.exists_multiset_roots._unary 11 bV$c6.nR.xR._T.~U!vQ(5/jE$WW4#H#H.YP.YP.ee1#8#1#0(8/X8\
#5/_4!pw1/0$k2$F.z1$X1.z1.Wg1.~s1(3$X1.z1.Wg1.cw1(3(3.gw1$jb4.z1.~f1.ai1.~s1.cw1(5!qw1(4/Y7$yL.z1\
.ou1.ey1.x~1.b2!cX2#3.~V(8/dE&sYA.ij2.kj2!~k2(3/1&rYA.rh2!Zj2.~c2.ci2!Xm2(5/u2&tYA.~c2.ci2!pn2.rh\
2!tm2(5/5&qYA.ah2.gc2!_h2.Zf2.xe2!~g2.qt1.lZ2!vb2!ce2.jt1!zo2(C/m5&si1.nq2!ct2.ZI!iu2(4/
Polynomial.expand_aeval 6 nM$fs6#B.zC.zC#A.gE.pE.gE.pE(8/c5$bM#9.cN.fN.fO.hN.hO#1#0(8/kE$r~3#A#8#\
9#7#6.xU.hY1#3(8/g3$tj5#A#8#9#7#6#3#5(7/J$r~3#A#8#9#7#6.xU.~V._D(8/V$tj5#A#8#9#7#6._D._V(7/
Polynomial.expand_eq_zero 1 q4$xr5#4.V.V#3.g1.r1.g1.r1(8/
Polynomial.expand_injective 1 _8!t8/
Polynomial.ext_iff 1 z6$mt7$1#5.c1.w5.y5(5/
Polynomial.finiteMultiplicity_of_degree_pos_of_monic 4 cJ!zI/cC$nt1.E.eS.iU.gS.yR#B!eV(7/Y6&nr6.~\
X1#1.bX1!yZ1.eY1(5/f4&or6.bX1$ss1#H#G$ja1.wd1.wd1.wd1$ua6.wd1$lo5.wd1$~v8.wd1.be1(2(2(2.he1#8(6(3\
#0.ie1.~X1!we1.eY1!qf1(8/
Polynomial.finsetSum_coeff 1 s4$mi3#5#5.J#5#4#4.R.U.u1.t1.g1(B/
Polynomial.funext 2 dA&dm7#7#6.m9.f9!_9.l5!b8(7/2&cm7#6#5#2#1!fA(5/
Polynomial.instCharP 2 q7$pj5#5#4#0(3/g4!uB/
Polynomial.instEuclideanDomain._proof_5 2 x9$Zg2#2.Q(2/Y1&te4#2#1.i6.i8!t8!x9.t6(7/
Polynomial.instIsLeftCancelMulZeroOfIsCancelAdd 2 k7$on1/Z2$ar1$1$pl1(2/
Polynomial.instIsRightCancelMulZeroOfIsCancelAdd 2 k7$on1/Z2$ar1$1$pl1(2/
Polynomial.instIsTorsionFree 1 tD$Y1$uG.~4.v6.eD(3$uG.Y9#3#1(3$fk5#C#B#3#1(4!sD(4/
Polynomial.instNoZeroDivisors 2 b7$on1/Z2$ar1$1$pl1(2/
Polynomial.integralNormalization_aeval_eq_zero 1 b8$ns6#A#9#8#7#6#1$s_6.~5#A#A#A^.y6.a8#0(6(7/
Polynomial.integralNormalization_coeff 3 rW1#0/0$bi1.Z8#1!rW1(1(2/P$dV#5.Y9.n9#0.hA(5/
Polynomial.integralNormalization_coeff_degree 1 g7!Z7/
Polynomial.integralNormalization_coeff_mul_leadingCoeff_pow 5 vG$lb1#2.J!uG(3/hC&mj1#3.lG!ZT.lM$d\
I.lG.J(2(5/0$lb1.lM#3!bT(3/p2$dV#6.iL.xL!nV.qM(5/F$dV#6.iL.xL!nV._M(5/
Polynomial.integralNormalization_eval₂_eq_zero_of_commute 5 yI$k2$uG.nA.zB.sF(3.sL$ah2#C.yB#B(3#0\
(4/Z1$ZbA#C#A.d9.g9#7(5/9$rP#A.dA.~B!XK#6(5/Y1!aL/j6$ea1#9.i7.pO.sO#4(5/
Polynomial.integralNormalization_eval₂_leadingCoeff_mul_of_commute 1 zW1!sW1/
Polynomial.integralNormalization_zero 1 eF$ry9#1#0.9.k1.a8(5/
Polynomial.irreducible_mul_leadingCoeff_inv 3 kB$k2$K.~1.e6.Y8(3$K#3.d6.s9(3$oa4#3.d6._1(3!eA(4/6\
$ea1.~1.l7#1.e6!kB(5/Q$ZR.g6.i6$kA.g6!_B(2$kA.i6!gC(2(4/
Polynomial.irreducible_of_monic 4 jJ.lR/5$k2.dC.wC!jD!oJ(4/s2$k2.rJ.vJ!XK!fM(4/o7!tI/
Polynomial.isCoprime_X_sub_C_of_isUnit_sub 2 na1$Y1.qO$K#4.fN.oO(3$qj5#4.fN.oO.q1(4!ka1(4/6&yZ7#4\
#3._7.WD.bD!qa1._C(7/
Polynomial.isCoprime_map 1 jE!cE/
Polynomial.isRoot_of_eval₂_map_eq_zero 1 l9$vd1#7.p8.a8!e9(4/
Polynomial.isScalarTower 1 ~8!s8/
Polynomial.isUnit_C 2 q5$cZ4.Y1#3._2.v2(4/X1$cZ4#3.Y1.v2._2(4/
Polynomial.isUnit_iff_degree_eq_zero 5 l4$x1$F$1$ss1#3.c3#1(3.t5(3.g3$cy9#3.c3#1(3$cw2#3.c3#1.t5#\
0(5(4/u5$~f3#5.s6(2/h8&vYA#5#4#3.yA!WD.vG(6/l4&wYA#5#4._K!~M(4/2&uYA#5#4.dJ.yA.vG!XK#3!qI!bN(9/
Polynomial.isUnit_map 1 i7$i3.y3.Z4!a7(3/
Polynomial.isUnit_of_self_mul_dvd_separable 9 iC$Xn2#8.k6#5.r9.u9(5/K$Xn2#8.k6#5.p9.p9(5/C$aw1.l6\
.u7.xC.nA.xC.nA!hD!hD(8/4$aw1.l6.u7.vB.pA.xB.rA!lD!oD(8/nF!aT/Q!~T/o3!oX1/q6!de1/W6$Wz2.l6.l6$S^.\
kA.sA.zD!ek1(6/
Polynomial.le_degree_of_ne_zero 1 g3$yl3.r1.z1.h2.c2(4/
Polynomial.le_natDegree_of_ne_zero 2 j5!i5/z4$ij3$1$WP.s2.q5.u2!gA$ag3#4#2#1(3(7/
Polynomial.le_natTrailingDegree 1 v7&jY3.q2.u3!l4#4!u7(5/
Polynomial.leadingCoeffHom._proof_1 1 q3!h3/
Polynomial.leadingCoeff_C_mul_X_pow 1 c6!~5/
Polynomial.leadingCoeff_X_add_C 1 y7$sv9#2#1._1$_x9#2#1#0(3(4/
Polynomial.leadingCoeff_X_pow_add_C 2 dI$nQ#3#2(2/s1$ag2#4#3.X3$~x9#4#0#3#2;dIF(5(4/
Polynomial.leadingCoeff_X_sub_C 3 m8$ov9#2#0#1(3/k1!u9/1!WA/
Polynomial.leadingCoeff_expand 2 v6$ow9#4#3#2#0#1.y3(6/8!v6/
Polynomial.leadingCoeff_map_of_injective 1 X6$gy9#6#5#4#3#2#1#0(7/
Polynomial.leadingCoeff_monic_mul 4 i5$Y1.w3$uG.p1.i3.p2(3$z~3#5#4.i3(3!Y5(4/k6$Y1.a9$ih1.p1#2.p2\
(3$aa2#5#4#2(3#0(4/0!xB/X1!dA/
Polynomial.leadingCoeff_monomial 2 l8$cg3#4#3#1(3/f8!oG/
Polynomial.leadingCoeff_mul 4 r6$dV.e3.m5#2#0#1(5/T$dV#5.k4.~3$k2,_DF,YEF$dx5#5#4#2(3#0(4.X4(5/u3\
$~a1.d6.pA#3#2#0(5/s3!yE/
Polynomial.leadingCoeff_mul_monic 2 y7$Y1.W3$uG.d2.n2.k4(3$z~3#5#4.n2(3$dV.d2.Z6#3!v5#2(5(4/c5!WC/
Polynomial.leadingCoeff_ne_zero 2 z3$XH.r1.X3!s3(3/0!z3/
Polynomial.leadingCoeff_scaleRoots 1 _4!t4/
Polynomial.lifts_and_natDegree_eq_and_monic 1 sB&~k4.n9!lB.j9!gB(4/
Polynomial.lt_natDegree_of_mem_eraseLead_support 1 s3$x1.b2.f2!x2!r3(4/
Polynomial.map_dvd 1 e3$yi6.Z1.V.j1.w1(4/
Polynomial.map_dvd_map 1 oE$vx9#8#7.e3.l4.m2#4#3(7/
Polynomial.map_id 1 Z4$p4.k2!x3(2/
Polynomial.map_mod_divByMonic 1 yL$rn5#9#8.qG.tG#3#1(6/
Polynomial.map_monomial 1 mE!eE/
Polynomial.map_mul 1 h9!a9/
Polynomial.map_natDegree_eq_sub 1 iA$r3.l8!aA(2/
Polynomial.map_prod 1 o3$dZ4.j1.p1.f2.l2(4/
Polynomial.map_roots_le 1 jA&fG.p6$my9#8.r7#0$_~3#9#8.v5$v_1#8.r7(2#2#3(6(4!iA.~6!_9(5/
Polynomial.map_sum 1 o2$go2.Z1.d1.w1.z1(4/
Polynomial.map_toSubring 1 b9!y8/
Polynomial.mem_aroots 1 XC$ek1.u6.r3.v5!wB(4/
Polynomial.mem_aroots' 1 g9$wx9#7#0#4#3.w2(5/
Polynomial.mem_coeffs_iff 2 Y7$yhB$1#3.c4.e4.i4#0(6/g1$XqB#4.q2.d3(3/
Polynomial.mem_degreeLT 1 nB$_b8.b1$1$ls5#3.F#2.Q.a1(5.gA.j9$ddC.b1$1$ls5#3.F#2.Q.a1(5.gA(4(6/
Polynomial.mem_rootSet 1 WC$ek1.t6.r3.u5!vB(4/
Polynomial.mem_rootSet' 2 ~C!uC/1!WD/
Polynomial.mem_roots' 1 v6!o6/
Polynomial.mem_roots_iff_aeval_eq_zero 1 oA!nA/
Polynomial.mem_roots_map 2 o9$wa7#7.u7.y3.g4!i9(5/1$i5.n3.~4.h4!k7!p9(5/
Polynomial.mem_roots_map_of_injective 1 k9$pr3#9.x7._3.i4!e9(5/
Polynomial.mem_support_derivative 2 fA$WtC$1#4$ZM.x7.b9.u2.v2!bA$Yu2(9/t1$i3.a8.u3!vB(3/
Polynomial.mem_support_iff 1 t6$XX2.n1$1.r1.w1.z2.q3!q6#3(8/
Polynomial.modByMonic_X_sub_C_eq_C_eval 3 tK&ba1#4#3.u9.qE.bG!ZE#1!aF!rG.m8.w9(B/1&aa1#4#3.iA.zB.\
w9!fB.r6._4!d9!tK(A/b6$nt1._K.lL$ww9#5.g7.uD(3.yL.cL!tQ!_Q(7/
Polynomial.modByMonic_eq_zero_iff_dvd 3 lJ$Y1$uG.oC$uy1.oC.oC.oC$be4.oC$ur5.oC$Yi4.oC$oo3.oC$zg3.\
oC.xF(2(2(2(2(2#7.tD(6$uy1.oC.oC.oC$be4.oC$ur5.oC$Yi4.oC$oo3.oC$zg3.oC.xF(2(2(2(2(2.mG.tD(6(3$uG.\
oC#7.mG(3$pg4.oC$oo3.oC$zg3.oC.xF(2(2.tD#7.mG(5#1(4/f9$Y1.rO$uG.fN.oO.oN(3$z~3#C.yK.oO(3$~a1.fN.Z\
R#9.nO!wQ(5(4/_2$ag2#C.yK#9#8(4/
Polynomial.modByMonic_zero 1 bJ$xx9#3#2.Z2#1#0(5/
Polynomial.monic_X_pow_add 1 cD!~C/
Polynomial.monic_X_pow_add_C 2 r5$kf1$1$ZM$iz1(3/Y3$r3.p6$k2.p6.w7!_7#0(4(2/
Polynomial.monic_X_pow_sub_C 2 q6$q~3#4#2#3(3/7!r6/
Polynomial.monic_X_sub_C 1 X6!W6/
Polynomial.monic_expand_iff 1 k5$rx9#4#3#2#1#0(5/
Polynomial.monic_mul_leadingCoeff_inv 2 dB!WB/2$k2.w3.m4!Z5!fB(4/
Polynomial.monic_multiset_prod_of_monic 1 t5$lg1.c5(1/
Polynomial.monic_of_natDegree_le_of_coeff_eq_one 2 g5!X5/a2$e_2#6.r5.v3!j7.e6#1(6/
Polynomial.monic_toSubring 2 jC$h7#4.Z9.X7$uw9#4#3#2#1#0.W7(6(4/x4!eH/
Polynomial.mono_map_natDegree_eq 7 _C&~S#5(1/0#3.Y3!_C(2/g9&Y1.vK.nG!ZM(3/j9&wm2.fT.vQ#1.~T.aU#2!\
sV(7/H&o2.fT.vQ#1.bT!vV(5/Z7&xm2.gV#D#1(3/i7&qF.Y9(1/
Polynomial.monomial._proof_2 1 Y5!q4/
Polynomial.monomial_add_erase 1 i7!h7/
Polynomial.monomial_mul_monomial 1 l7!k7/
Polynomial.monomial_one_right_eq_X_pow 1 _9$_m2#2#1(2/
Polynomial.mul_coeff_zero 1 z9!q9/
Polynomial.mul_divByMonic_eq_iff_isRoot 5 lI&jv5#4#2.t8.zD.yF!jD#3!yE!hG.v8(A/0&px1#4#2.W7.XB.v8!\
q9!lI(7/i7!yP/~3&lv5#4#2.eP.XQ!ZR.r5.q6._6.dR!rR!jS(B/6&kv5#4#2#1.r5.q6._6!_T(7/
Polynomial.natCast_inj 2 mE$dt1.b2.b2,t1H^.Z2.h2.t2#0(6/3$Yd2.t1$1.w1.~1.i2.u2!nE.q2(8/
Polynomial.natDegree_C_mul 1 y4$xw9#5#4#3#2#1#0(6/
Polynomial.natDegree_X_pow_add_C 1 g4&o2.p3#1!W4.u2!w3(5/
Polynomial.natDegree_X_pow_sub_C 1 ~8$Wg3#4#0#3(3/
Polynomial.natDegree_X_sub_C 1 Z4&l3.p2!x3.e2!g3(4/
Polynomial.natDegree_add_C 5 e7&i1.W6!_6.~4!v6(4/~7&~k4.cA!WF.sC!oE(4/n3$kf1$1$ZM$iz1(3/Y2!yK/q1&\
kX5.yF!hG.a9!nM(4/
Polynomial.natDegree_add_le 2 z5&XH.m2.s2!p5.Z4$mN$1$g5.s2.u2(4(5/K&XH.m2.u2!g6.Z4$eM$1$g5.s2.u2(\
4(5/
Polynomial.natDegree_derivative_lt 1 qA$WW4#4#4#3#3.b5#2#0!pA(8/
Polynomial.natDegree_divX_eq_natDegree_tsub_one 2 bA$lb5.k2(1/mG!fQ/
Polynomial.natDegree_eq_zero 1 g7&y3.b6!X7(2/
Polynomial.natDegree_eq_zero_iff_degree_le_zero 2 w3$ya4.H(1/s2!y4/
Polynomial.natDegree_eq_zero_of_isUnit 3 c3&y3.W2!z2(2/k9&rv3.nA!cB.n7.Z8!pC(5/0$jx3.n7.Z8!rC(3/
Polynomial.natDegree_expand 6 rK$xr5#5.f2.f2#4.i4.r4.i4.r4(8/uK!df1/M!~f1/r3$rw9#6.eN.z4#3$~w9#6.\
z4#3#1(4(5/2$Wx9#6.gN.z4.bN!hg1!yj1(6/1$cw2#6.z4.bN.gN!_j1(5/
Polynomial.natDegree_le_of_dvd 3 s9$af4.~4.d8#6#2#0(5/4$dg4.~4.d8#6#2#0(5/7&ez2.r6.X6.Y7!y9(4/
Polynomial.natDegree_lt_natDegree 3 f8!e8/t1$xh2.Z1.q8.X4.m8.h1#1!_9(7/0$nt1.Z1.m8.q8.t8.h1!XA!g9\
(7/
Polynomial.natDegree_lt_natDegree_iff 1 y7$WW4#6#6#5#5#4#3#2#1(8/
Polynomial.natDegree_mem_support_of_nonzero 1 l3!k3/
Polynomial.natDegree_modByMonic_lt 1 Y7$oa1.j3!X7(2/
Polynomial.natDegree_monomial 3 y8&~k4.Y6!v6.l5!x8(4/c4$cw2#5#4.k5#2$Yx9#5#1#4#2#0(5(5/0&2.Y6#2!j\
9.l5!ZD(5/
Polynomial.natDegree_mul 2 ~A!uA/4$cw2#6#5.n2.W3!YB(5/
Polynomial.natDegree_mul' 2 p6$x1$ih1#4.g2.q2(3.W2$aa2#4#3#2(3$af4#4.n2.g2,n3F#0(5(4/i3$x1$ih1#5.\
n3.y3(3.~6$aa2#5#4#2(3$dg4#5.v3.l3.n3#1(5(4/
Polynomial.natDegree_multiset_prod' 1 gO&ry7.kC.gC.WG!aH.jH!YO.iE!kN(8/
Polynomial.natDegree_multiset_prod_X_sub_C_eq_card 2 gD$Yy9#5.h5#3#1(4/X1&Y1.f8.j3!ZE(3/
Polynomial.natDegree_multiset_prod_of_monic 2 YE#3#1#0(2/_1$e_2#4.b9.jB!wF.v8!xE(6/
Polynomial.natDegree_of_subsingleton 1 f3&y3.g1!Y3(2/
Polynomial.natDegree_pos_of_eval₂_root 1 hD$k2$uG.l5.b8.k8(3$uG#B.a8.~8(3$ah2#B.a8#9(3!bC(4/
Polynomial.natDegree_pos_of_monic_of_aeval_eq_zero 1 l9$go2#A#9.w4._4(4/
Polynomial.natDegree_pow 3 u9&gg3$ss1#6#5$wv1.w3%1$rm2.w3$y~3#6#5(2(2(3(3!g9.Z7!c9.l5(5/~1#0/Z5$m\
rC#5$ap5#5#4(2.bD$ydC#5$ap5#5#4(2#3(3#1$Y1$ih1#5.bD.nD(3$ih1.~1#2.q3(3$aa2#5#4#2(3#0(4(6/
Polynomial.natDegree_pow' 5 y9&tv3#3#0.w5(3/C&sv3$ss1#6#5$wv1.b5%1$rm2.b5$y~3#6#5(2(2(3(3!Z9#3.w5\
!y9.t5!~8(7/o8$c6.YH.XG.mH.sI!xG(5/v6!fP/4$cw2#6#5.s5.x5!uP(5/
Polynomial.natDegree_pow_le 2 v5&ue4$ss1#3#2$wv1.Y2%1$rm2.Y2$y~3#3#2(2(2(3(3!b5.x2!X5._2(5/g6&ve4\
.nA#1.Z7#0.v7!yA(6/
Polynomial.natTrailingDegree_X_pow 1 d6&Y1.z3#0!W6(3/
Polynomial.nnqsmul_eq_C_mul 1 wB$iV.J.zA.Z2!pB(4/
Polynomial.nonempty_support_iff 2 o5$ty9#2#1#0(3/0!o5/
Polynomial.notMem_nonZeroDivisors_iff 1 aM$vw9#6#5#1#4(4/
Polynomial.notMem_support_iff 1 w3$i3.W1.e2!o3(3/
Polynomial.not_irreducible_C 2 g9$md9#4.j8#2#1(4/0$yZA#4.o3.n3.z4.x5#2!g9(7/
Polynomial.not_isUnit_X_add_C 2 YJ$ZhC.gD.vI!_I#5#6#3(6/Z6&em7.ZM!vN.vK!uL.xK!aP(6/
Polynomial.not_isUnit_X_sub_C 1 dF!WF/
Polynomial.ofFinsupp_eq_zero 2 t4!m4/0!t4/
Polynomial.ofFinsupp_pow 3 _5!r5/_3!s9/P!lA/
Polynomial.of_mem_support_derivative 1 sD$dV#5.Z7.t8#0.w9(5/
Polynomial.powAddExpansion._proof_3 2 o9$rP#3.t3.t2!w7.e3(5/8$rP#3.t3.f3!o9#0(5/
Polynomial.powAddExpansion._proof_5 1 eb1$j_2#4.R.l1.r2(4/
Polynomial.powAddExpansion._proof_7 15 X9$jh3#5.O#1(3/U$rY2#1(1/1$WR#5.Q.Y3.o5.l3.x4!X9!XA(8/o8!q\
I/Q!lJ/z3!jN/S$Xf2.wL.aM(2/W4!hS/s2!sT/w2!zX1/W6!_d1/c2!bg1/V!ig1/xC$Xf2.wL.de1(2/a1!cv1/
Polynomial.pow_rootMultiplicity_not_dvd 1 b6$x1.z4.s4!w5!a6(4/
Polynomial.prod_multiset_X_sub_C_dvd 1 t8!s8/
Polynomial.qsmul_eq_C_mul 1 jC$iV.O.mB.b2!cC(4/
Polynomial.recOnHorner._proof_1 3 kA$rP.k5.o8.Y6#0.b6(5/r1$Y1$K.k5.p7.y7(3$K#5.o7.sA(3$o~3#5.o7#4\
(3#1(4/W1#2!tC(1/
Polynomial.reflect_add 1 u6$bM#5.n3.w5.c4._5.g4!p6!t6(8/
Polynomial.revAtFun_invol 2 f5&o2.q2#1!X5.s2!m4(5/V&Y1.X2#1!y5(3/
Polynomial.ringHom_ext 5 yS$rtA.nB#9.tB.wB(4/qD!mg1/0!ng1/Y9!qp1/0!rp1/
Polynomial.rootMultiplicity_C 5 i5&y3.i3!b5(2/q5&y3.ZA!xA(2/z3&uo8.vD!bE.XC!qD.ZC!WE(6/m2&y3.jG!g\
H(2/4&qR.i2.c7!q7!qH(4/
Polynomial.rootMultiplicity_X_sub_C 2 y8&tR.p5!g6.f5!x8(4/o2&~k4.p5!j9.f5!kB(4/
Polynomial.rootMultiplicity_X_sub_C_pow 3 iF$_m2#5.z1(2/~1&og9.yC$ik5#5.e5#2.vC(4#1#0!fH(5/2&ng9.\
a7#1!kH(3/
Polynomial.rootMultiplicity_eq_multiplicity 3 kI!iI/i4&r3._G.zG!ZI.WF.j8!wH!wM(7/V&~k4._G!tN.WF!k\
N(4/
Polynomial.rootMultiplicity_eq_zero_iff 3 b6$r3.i3!z5(2/p2$r3.a7!n8(2/M$r3.a2#0(2/
Polynomial.rootMultiplicity_le_iff 1 t8$cB.l1.a5.l1&ym2,j1H#1#0(3^.a5&zm2,j1H#1#0(3^(4/
Polynomial.rootMultiplicity_le_one_of_separable 5 i5&gq1$ik5#6.x2#1.W6(4!t4._2!o4(4/~6$~Z7.h8.l1(\
2/1!jC/Z4$ZW2$_I$qz2.wC$jzB.X4$veA.X4$Wo1#6.W4(2(2.f8#3(4.~A!nG$fmC.u5.u6.f8#3(4(7/3&fz2._2.i8!Y9\
.h8!z9!qG(6/
Polynomial.rootMultiplicity_mul 1 aK&hg3.Y5.pE!bF.W5.wA!hD.r4.g8!h9.vA!cE.oE!~F.cI!tJ!jA(G/
Polynomial.rootMultiplicity_pos' 3 q4$Zh2.c1(1/f3!t7/2!W8/
Polynomial.rootSet_def 2 eI$Y1$K.k1.l2.s2(3$K.z1.k2.r2(3$zs4#4.k2.r2(3!cI(4/6$Y1.u2$K.z1.r2.k2(3$\
zs4#4.r2.k2(3$h7.z1.k2.r2$fm7#4.k2.r2!eI(4(4(4/
Polynomial.rootSet_maps_to' 5 ZB!YB/lA$x1.zK.WL!lL#0(4/0$Xw9#B#E#D#C#9#8#7#1#0(9/g2$_oA#E#B#A.j6.\
o6#7.t6#4(8/U$Y1.WI.~H$cJ.d8.~H!uO(3!ZO(4/
Polynomial.root_X_sub_C 2 YB!xA/4$i5.b2.X3.g2!~3!cB(5/
Polynomial.roots_C 2 r8!k8/m5$ny9#5.aA#2#0(4/
Polynomial.roots_C_mul 2 zC$qlC.~2.w4.n6!~A.v5#2$Y1$ih1.~2.v5.p6(3$ih1#6#5.XC(3$lv9#6#5._2(3#1(4#\
0(8/v1!mE/
Polynomial.roots_X_sub_C 1 w9&gp3.m5.w7!n9.f8!t8.e5!X7(7/
Polynomial.roots_map_of_injective_of_card_eq_natDegree 1 b7&fo1.m6.z5#0.s5!a7.u5!t6(7/
Polynomial.roots_mul 1 hB&iY2.~7.z8.u9!WB.y5!dA.w5!p9.~4!p7.n4!u8(C/
Polynomial.roots_multiset_prod_X_sub_C 2 s6$adB#3.X1.h3.b5#0(5/qA!aH/
Polynomial.scaleRoots_eval₂_eq_zero 1 b9$ea1#8.u3.s4.v4#0(5/
Polynomial.scaleRoots_eval₂_mul_of_commute 9 _J$Yh3#B#A.rC.uC#6.pG.tH(7/c1$bh3#B#A#9#8#6#4.yG(7/s\
C$wn5#D#C.uR.xR#8(5/9$pt1#C.iV.wT!zX1.jU(5/7!cY1/i2$Yh3#B#A.rC.uC#6.pG.tH(7/h1$bh3#B#A#9#8#6#4.yG\
(7/c9$bh3#B#A#9#8#6#4.dZ1(7/s4$lb1.wG#1!aq1(3/
Polynomial.separable_X_add_C 1 q4!p4/
Polynomial.separable_X_pow_sub_C_unit 5 xn1$p~3#8.kW1.rC.sA(4/W1$p~3#8#1.xk1.sA(4/um1$_m2#8.sA(2/\
b3&xe4#8#7$Yn1.zB#8.dC.iC.lC$wv1#8%1$rm2#8$aj4#8.kf1(2(2(3(6!rZ3$Yn1.zB#8.dC.iC.lC$ja1#8#8#8.no1.\
kW1.rC(6(6.lW1.sC!xn1!cZ3.eZ1.of1.Yg1.bg1!wg1.ro1.fX1!yo1.bb3.kJ!~b3!ka3!Zi1.oB!ib3(O/0&we4#8#7.l\
W1.kJ.sC.fX1.oB.eZ1!xc3(9/
Polynomial.separable_X_sub_C 1 b7!a7/
Polynomial.separable_iff_derivative_ne_zero 1 sZ1$nQ.sW1$Yy4#E$eh3#E.pN(2#C#B(4(2/
Polynomial.separable_map 2 bB!aB/_5$x1.pF.tD!_F!ZH(4/
Polynomial.smul_X_eq_monomial 1 tC!sC/
Polynomial.smul_eq_C_mul 1 l9$iV.D.h3.W2$kv9#3#2#0#1(4(4/
Polynomial.splits_X_sub_C_mul_iff 2 rU&g~8#7#6.w5.v6#5.qB.lD!qU(8/a9$p4.gd1#3(2/
Polynomial.splits_iff_exists_multiset 4 qK$q~3#7#1.aC(3/7&qg9#7#6.iI._I!qK.fC(6/9&pg9#5#4#3.Z9$vR\
.e4.gM$kZ5#5.e4.oM#1(4(3#0.lE!YL(8/Z4&pg9#5#4#3.Z9$vR.e4.f9$kZ5#5.e4.vA#1(4(3#0.oN!cP(8/
Polynomial.splits_mul 2 ic2&xYA$kC#O._g1$n5.rn1.rn1.rn1.mp1.yc2.pp1(6(3#L#1.y_1!y~1.qp1!cc2(7/mH&\
yYA#L#K.sb1.rc1#4#F#C#1(8/
Polynomial.sum_C_mul_X_pow_eq 1 Y9!v8/
Polynomial.sum_add' 1 X9!W9/
Polynomial.sum_add_index 1 gB$bu7$1#8#6.b8#5.u8.w8#2#1#0(A/
Polynomial.support_ofFinsupp 1 p2!i2/
Polynomial.support_smul 3 f9!W9/J$x1.l9.o9!v9#0(4/1$Y1.h2.n3!e4!_9(4/
Polynomial.support_toSubring 2 cG!ZG/h5!nL/
Polynomial.toFinsupp_eq_zero 2 m4!f4/0!m4/
Polynomial.toFinsupp_erase 2 g2$ek5#3#2.Q$uy9#3#2.Y2(3!f2(5/8!g2/
Polynomial.toFinsupp_sub 1 z4$iV.P.g2.j1$ek5#3.O.g2.j1$Y1$uG.W1$dk5#3.O.g2(3$dk5#3.O.j1(3(3$uG.P.\
g2.j1(3$fk5#3.O.g2.j1(4!s4(4(5(4/
Polynomial.toLaurent_X 3 _8$wv9#1#0(2/u8$x_1#2.X9.aC.p9.oC(5/Y1!oI/
Polynomial.toLaurent_one 1 X3$x_1.8.C.M.X1.W3(5/
Polynomial.zero_le_degree_iff 2 b4$fdB.D.i2.h1.b1(4/X2$x~3#2#1#0(3/
Polynomial.zero_scaleRoots 2 ~7$zeA#3#2.~4(3/9!W8/
PosMulReflectLT.toPosMulStrictMono 1 t6!n6/
PosSMulMono.toPosSMulReflectLE 1 hB!bB/
PosSMulMono.toSMulPosMono 1 eF$x1.l9.n8!nA!dF(4/
PowerBasis.aeval_minpolyGen 10 hJ$rbA.~1.g1#5.vG.cH.j2.~Z1(7/3$gw9#3#5#2.a5.WD#4#1.x2(8/lD$cw9#5#\
7.u6.mO#3.gW1._W1.YS(8/~2$ZpA#3.g1#5.e1.m1.z1.p1#1(8/1$ZcA.~1.g1#5.j2.vG.cH!~Z1(7/wQ$buA#4#6.w5.u\
8.c9.xw1(6/7$p4.Xy1!y_1(2/o3$Wz9#5#7#4#6#3#2#1(7/B!xY2/3$og4#5.sk1.mh1.rh1!cZ2(5/
PowerBasis.constr_pow_aeval 7 hW1$WrA#B#B#D#8.f5.f5.x5.X6.e6.l6.n5(B/e1$cj2#8.aH.qS!jX1(4/e8$hw9#\
C#E.iA.wA#A.bP(6/w4$iw9#C#9.iA.X8#7#5(6/xf1$fi8#F#H#C.cX2.qX2.a~1.xX2.XY2._q2.Wr2.Yr2(B/_F!je3/1!\
qe3/
PowerBasis.constr_pow_algebraMap 4 ZN$uX6#9#9$S^.vI#5#4#3(6/b7$sB#B.XH.pS!ZU(4/1$do4.r5#B#6.b6.yC\
.uD.XH!fU(8/s1$cj2#6.WI.rE!zV(4/
PowerBasis.constr_pow_gen 4 uK$uX6#9#9$S^.iG#5#4#3(6/j6$sB#A.rE.YD!WR(4/1$do4.q5#A#5.a6.xC.YD.rE!\
cR(8/V$cj2#5.qF#1!YS(4/
PowerBasis.degree_minpolyGen 1 bP!qK/
PowerBasis.finrank 1 m4&o2.l2.c2!e4._1!v3(5/
PowerBasis.lift._proof_1 5 wM$cO#9#9$S^.kI#5#4#3(6/rz1$xtA#8#A.s5.~D(4/8$sB#A.ko2.bE$bjC#8#A.tF.v\
G.ZE.WG!nq2.dG(8(4/0$sc4#A.YF.kD.bE.yG!vq2(6/X3$h7#5$gS.aH#8.dH.jH.qH$cD#8%1$ei5#8$no6#8$oq2#8$lu\
2#8.s5(2(2(2(2(3(6$Y3#5%1$xL#5$fV#5$rI#5$xI#5.sE(2(2(2(2(3$pn5#8#5.s5.sE.qH(5(4/
PowerBasis.lift._proof_2 4 _M$cO#9#9$S^.oI#5#4#3(6/qz1$sB#A.lo2.gE$fjC#8#A.XG.zG.eE.gG!hq2.nG(8(4\
/0$sc4#A.iF.kD.gE.WH!pq2(6/x2$h7#5$ls6#8#5.k5.Z5#3.~G(6.Xr2$oW6#8#5.k5.Z5#3(5(4/
PowerBasis.liftEquiv'._proof_1 1 vF$qr3#7.b4.mB.q4$h7#7$b4$nk4#7.v9#7.t9.~9.o2.gA.fA(8.v9.lA$ok4#\
7.v9#7.t9.~9.o2.gA.fA(8$sj5#7#7.t9.o2.fA#0(6.lB(6.b4$Yw9#8#7#7.Z2.t9.o2#4.fA#4!jF#0.a4(C(4(5/
PowerBasis.mem_span_pow 1 fL$oa1#7#6(2/
PowerBasis.mem_span_pow' 5 hF!gF/te1$wc7.Ws1.is1#0.wt1(4/f2$Yd2.rQ$1.vO.vQ._n1#1!gw1#0(8/q2$Yd2._\
P$1.uL.YQ.Xm1#2!~y1#1(8/3$wj1#A.oq1.tx1.wx1.pE.pE!Zz1$vP#A.pE(2(8/
PowerBasis.minpolyGen_eq 1 lD$nt1.j4.mB.bC.eB.r4#2!kD(7/
PowerBasis.natDegree_minpoly 1 z4&Y1.i2.Y2!s4(3/
PowerSeries.coeff_C 1 ~8!u8/
PowerSeries.coeff_monomial 2 u7$uU#4.d4.d5.o4.g5#0.Y5!a7(8/8!u7/
PowerSeries.coeff_succ_X_mul 2 oG$cO#9#9$S^.aC#5#4#3(6/u7$jr2.n1.P#3.Y2.w4.i3.rA!fO(8/
PowerSeries.invOneSubPow._proof_3 1 fC&mv5#2#1.e9.i5.n4!YA!dC.j2!i8(9/
PowerSeries.invOneSubPow._proof_4 1 oD&sy7#2#1.d9.u3.i5!XA!mD.n4!h8(9/
PowerSeries.invOneSubPow_eq_inv_one_sub_pow 2 vP$Zj3.vB.YC.dK.mK!uP(5/2!xP/
PowerSeries.mk_one_mul_one_sub_eq_one 9 w9!v9/sC$za1.dF#3.yJ.aF.gK.tH.eI(7/Z3&io1#3#2.yN!hP(4/F&h\
o1#3#2.dL!sP(4/sA&ko1#4#3.aD.wD(4/n2$ss5#4#4.mA#4.eA.eA.sA.rA.~A._A.kA(B/c4$fy2#1(1/7&jo1#4#3.hW1\
.Yg1!dg1.xe1.ze1!cf1.te1!Zf1.gY1!ke1!sh1$b4.XB.mA.bB.nB.dW1$y4.mA.mA.mA.vC.wD.wY1(6(6!od1.fW1!za1\
(H/F&go1#1#0.Z3.y1!ii1(5/
PowerSeries.mk_one_pow_eq_mk_choose_add 3 uB$cZ9.c5(1/L&jY2#2#1.h5.u4;XCF(5/XU&kY2#5#4.Yc1.kd1!sd\
1.wH.hE!rY1.rP.rR!oS.YZ1!Zb1!hg1!lY1(F/
PowerSeries.monomial_zero_eq_C_apply 1 q4!h4/
PowerSeries.one_sub_pow_mul_invOneSubPow_val_add_eq_invOneSubPow_val 1 oA&ye4#3#2.x3.u5$o_A.9.m1.\
t5(3!t9.Y3.t3!t7(9/
PreInnerProductSpace.toCore._proof_1 1 z6&he6.a4.g3!e5(3/
PreTilt.coeff_frobeniusEquiv_symm 1 e6$iw5#6#5#4#3#2(5/
PreTilt.coeff_iterate_frobeniusEquiv_symm 1 h6$iw5#7#6#5#4#3(5/
PreTilt.untilt_iterate_frobeniusEquiv_symm_pow 3 l7$vXB#7#6#5#4#3(5/uE&je8#7#6#5#4#3.a9#1!~L(8/2$\
jr2.s4.v3#7.W5.e5.a9#1!eM(8/
PredOrder.nhdsLE 1 _7!t7/
PredOrder.nhdsLT 1 i5!Z5/
Preorder.topology._proof_3 1 u3!l3/
Prime.isPrimePow 2 v4&yM/a1!r5/
Prime.left_dvd_or_dvd_right_of_dvd_mul 4 u9$rp4#9.t4#6.s9#3#0(6/0$uk5#9#8#6#5#4#1!u9(7/y6!rG/d1$r\
p4#D.wB#8#7#2!zH(6/
PrincipalIdealRing.to_uniqueFactorizationMonoid 1 Y3!a2/
Prod.Lex.instLinearOrder._proof_7 4 dG$xy5#8#6.yB.ZD(4/a1$egB#7#5.rC.cD(4/wK$xy5#9#7.XY1._Y1(4/vQ\
!WX2/
Prod.SubtractionCommMonoid._proof_3 2 x9$dw2#7#6.n3.x1!s7!p9(6/0!x9/
Prod.continuousAdd 2 e4$qwB.T.T.Z1.Z1(4/D$YxB.T.T.Z1.Z1(4/
Prod.ext 1 _C$k2,o5C$Q$uG#9#6#3(3$td1#8#5#2(3(2$g_9#9#8#6#5#3#2(6$Y1$Q$uG#9#6#3(3$td1#8#5#2(3(2$u\
G#9#6#3(3$xe1$td1#8#5#2(3$uG#9#6#3(3#0(3#1(4(4/
Prod.ext_iff 1 k5$e_9#4#3.r5.z5.t5.~5#0(7/
Prod.forall 1 q1#1$ua1#4#3#0(3$_Z1#4#3#0(3(2/
Prod.fst_add_snd 1 Y3$YA$WF$iq6#1(1$jq6#1(1$p_1#3#2(2$vz9$bz1#4(1$gv1#3(1$yz8#4#2(2$zz8#3#1(2#0(5\
^^^^^/
Prod.instAddCommGroup._proof_1 3 iB$dw2#7#6.n3.W6!h9!aB(6/0!iB/0!jB/
Prod.instAddCommMonoid._proof_1 3 cA$dw2#7#6.~2.g5!g8!_9(6/0!cA/0!dA/
Prod.instAddMonoid._proof_1 1 w3$r3.e2!o3(2/
Prod.instAddMonoid._proof_2 1 w3$r3.e2!o3(2/
Prod.instAntisymmLexOfIsStrictOrder 1 q6$XaC#E#D#4#3#4#2$xA#E#4(2!p6(8/
Prod.instCommMonoid._proof_1 1 mA$j1$q4$mi1#1(1$bX1#1(1#3#3#5#5$wz9$uC#7(1$jH#6(1$pW2#7#5(2$jY1#6\
#4(2#3#2#1#0(8^^^^^^^^/
Prod.instCommMonoid._proof_2 1 s3$j1$q4$mi1#1(1$bX1#1(1$pB#3#2(2$pB#4#3(2$xz9$uC#5(1$jH#4(1$pW2#5\
#3(2$jY1#4#2(2#1#0(6^^^^^^/
Prod.instDivInvMonoid._proof_1 1 l3$j1$q4$mr1#1(1$nX3#1(1$pB#3#2(2$pB#4#3(2$m_9$uC#5(1$jH#4(1$cr1\
#5#3(2$fW3#4#2(2#1#0(6^^^^^^/
Prod.instDivInvMonoid._proof_2 1 x3$j1$q4$mr1#1(1$nX3#1(1$pB#3#2(2$n_9$uC#4(1$jH#3(1$cr1#4#2(2$fW\
3#3#1(2#0(5^^^^^/
Prod.instDivInvMonoid._proof_3 1 a4$j1$q4$mr1#1(1$nX3#1(1$1$pB#4#3(2$o_9$uC#5(1$jH#4(1$cr1#5#3(2$\
fW3#4#2(2#1#0(6^^^^^^/
Prod.instDivInvMonoid._proof_4 1 y3$j1$q4$mr1#1(1$nX3#1(1$1$pB#4#3(2$p_9$uC#5(1$jH#4(1$cr1#5#3(2$\
fW3#4#2(2#1#0(6^^^^^^/
Prod.instDivisionCommMonoid.match_1 1 a1#0$ua1#4#3#1(3$_Z1#4#3#1(3(2/
Prod.instGroup._proof_1 1 u2$j1$q4$nc1#1(1$tZ3#1(1$pB#3#2(2$yz9$uC#4(1$jH#3(1$cc1#4#2(2$cW3#3#1(2\
#0(5^^^^^/
Prod.instLawfulBEq 2 kD!tC/s1!nE/
Prod.instMonoid._proof_1 1 b4$j1$q4$cj1#1(1$dj1#1(1$pB#3#2(2$zz9$uC#4(1$jH#3(1$ki1#4#2(2$li1#3#1(\
2#0(5^^^^^/
Prod.instMonoid._proof_2 1 b4$j1$q4$cj1#1(1$dj1#1(1$pB#3#2(2$_z9$uC#4(1$jH#3(1$ki1#4#2(2$li1#3#1(\
2#0(5^^^^^/
Prod.instMonoid._proof_4 1 a4$j1$q4$cj1#1(1$dj1#1(1$pB#3#2(2$~z9$uC#4(1$jH#3(1$ki1#4#2(2$li1#3#1(\
2#0(5^^^^^/
Prod.instMonoid._proof_5 1 s4$j1$q4$cj1#1(1$dj1#1(1$1$pB#4#3(2$W_9$uC#5(1$jH#4(1$ki1#5#3(2$li1#4#\
2(2#1#0(6^^^^^^/
Prod.instMulOneClass._proof_1 1 v2$j1$q4$hb1#1(1$mY2#1(1$pB#3#2(2$Z_9$uC#4(1$jH#3(1$Xb1#4#2(2$qW2\
#3#1(2#0(5^^^^^/
Prod.instMulOneClass._proof_2 1 v2$j1$q4$hb1#1(1$mY2#1(1$pB#3#2(2$a_9$uC#4(1$jH#3(1$Xb1#4#2(2$qW2\
#3#1(2#0(5^^^^^/
Prod.instNormSMulClass 2 ~B$foC#D#C#B#A#9#8#3#1(8/g1$goC#D#7#B#6#5#4#3#0(8/
Prod.instPreorder.match_5 1 n4#0$ua1#9#8#2(3$_Z1#9#8#2(3#1(3/
Prod.instPreorder.match_7 1 i6#0$ua1#B#A#3(3$_Z1#B#A#3(3#2#1(4/
Prod.instPreorder.match_9 1 d4#0$ua1#8#7#2(3$_Z1#8#7#2(3#1(3/
Prod.instReflBEq 1 w5!n5/
Prod.instSemigroup._proof_1 1 r2$j1$q4$fh3#1(1$ko5#1(1$pB#3#2(2$pB#4#3(2$pB#5#4(2$X_9$uC#6(1$jH#5\
(1$dW3#6#4(2$Yk4#5#3(2#2#1#0(7^^^^^^^/
Prod.instSubtractionMonoid._proof_1 1 ~2$r3.d1!t2(2/
Prod.lex_def 2 xA$WQ.n9.u9#5(3/x5$mM.~E.gF$Y1.gF.aF$xe1.fF.aF#5(3$_X1#F.ZF(2(4(3/
Prod.metricSpaceMax._proof_1 1 g2!p1/
Prod.mk.eta 1 u1$dw2#2#1$WO#2#1$ua1#2#1#0(3$_Z1#2#1#0(3(4#0$xA#2$ua1#2#1#0(3(2$vP#1$_Z1#2#1#0(3(2\
(6/
Prod.mk_inj 1 f2$i3.N.Z1!X2(3/
Prod.mk_mul_mk 1 n1$Yr1$Zr1$~x8#1(1$Wy8#1(1#3#4#4#5$i_9$mq6#7(1$ip3#6(1$pq6#7#5(2$qq6#6#4(2#3#2#1\
#0(8^^^^^^^^/
Prod.normedSpace._proof_2 1 XA&y7.l4.W5.Z6!s9(4/
Prod.pseudoEMetricSpaceMax._proof_1 1 p4!g4/
Prod.pseudoEMetricSpaceMax._proof_4 2 tF!kE/w5!oK/
Prod.separatelyContinuousAdd 2 _3$rwB#8#7#6#3(4/W1$ZxB#8#7#6#3(4/
Prod.swap_eq_iff_eq_swap 2 j4!b4/9$yw7.P.F.J$q_9#3#2(2#1.V#0;j4F(8/
Prop.fintype._proof_1 1 c3$zh6$s5(1/
ProperSpace.of_locallyCompactSpace 3 bH$aq2#4#3.hG.cG.wG(5/i7$_sC#D#B.WD#A#9.nK#0.ZL#7(9/t5$WD$1$\
t9$1$YD(2(2/
PseudoEMetricSpace.toPseudoMetricSpaceOfDist._proof_1 2 d5$x6$d2.u3.q2$n~A#5.h1.l1#0(4(4/1$x1.t2.\
Z3!m3!e5(4/
PseudoEMetricSpace.toPseudoMetricSpaceOfDist._proof_2 2 d4.t1/5#3#0#1(2/
PseudoEMetricSpace.toPseudoMetricSpaceOfDist._proof_4 3 r5#4#2#1(2/5,a3F/o1&ff1.d3!x5.a3!r5(4/
PseudoEMetricSpace.toPseudoMetricSpaceOfDist._proof_5 1 X3!u2/
PseudoEMetricSpace.toPseudoMetricSpaceOfDist._proof_6 3 z9$hi7.X2.z4.s5$xA$I,h7E(1$Xj7.X2.s5(2(2(\
4/w3$hr3.q4(1/b2#4.t3.y3(2/
PseudoMetricSpace.ext 2 yz1!xz1/0!yz1/
PseudoMetricSpace.replaceBornology._proof_1 1 a9$i5.G.w3.y2!b6!Z9(5/
PseudoMetricSpace.replaceTopology_eq 1 r2&fm7#3.k1(2/
PseudoMetricSpace.toPseudoEMetricSpace._proof_1 1 l3$r3.P!d3(2/
PseudoMetricSpace.toPseudoEMetricSpace._proof_4 2 m7&xQ.t1!h7.w1!k7(4/B$Y1.z1.x4!n7!x7(4/
Quot.lift.congr_simp 1 z3#5/
Quotient.decidableEq._proof_2 1 m1#1!k1(1/
Quotient.subsingleton_iff 2 W5!w4/j3$i3.b6.a7!c8(3/
QuotientAddGroup.Quotient.addCommGroup._proof_2 1 l3$vs1#6#5#4(3/
QuotientAddGroup.addSubgroup_eq_top_of_subsingleton 1 p9$x1$kuA,y4E(1$uG.O#1$Wj3.O$cp6#3#2(2(2(3$\
Z~9#3#2#1(3#0(4/
QuotientAddGroup.con._proof_1 2 ~C$ZW6#9#8#4.n6#2(5/k1$Y1.c2$H#9.m5.w5#7.W7(5$Y~9#9#8#7.Y2.b2(5!j\
E(4/
QuotientAddGroup.con_addSubgroup 3 pE$i5.W9.ZA.W3!pA!oE(5/0$i5.u6.W9.W3!n9!pE(5/0!qE/
QuotientAddGroup.con_ker_eq_addConKer 4 eI$Y1.bF$r1.aF.XE(2$pH.XE.aF(2!XI(4/1$i5.YC.XE.x5!oE!fI(5\
/0$i5.YB.YC.x5!oC!gI(5/0!hI/
QuotientAddGroup.eq 2 x5!q5/0$i5.b1.h1.a3!g3!x5(5/
QuotientAddGroup.eq_class_eq_leftCoset 1 xB!qA/
QuotientAddGroup.eq_zero_iff 1 y5!r5/
QuotientAddGroup.instNormalAddSubgroup 2 i6$Y1$K#5._4.d4(3$K#5.y4#0(3$qrB#5#4.y4#0(4!Z6(4/P$Y1.h3\
.e4!t4!b7(4/
QuotientAddGroup.kerLift_injective 3 cJ$__9#9#8#7#6#5.WA$x1$td1#7.WD.jE(3.XA$Zn6#9#8#7.w6#5#1#2(7\
!iG(4(7/0$Y1.XA.zB!jC!cJ(4/0$Y1.k8.XA!vA!dJ(4/
QuotientAddGroup.leftRel_apply 3 rG!qG/~A$hd4#4.x5.u6(3/8$i3.l5.v6!tR(3/
QuotientAddGroup.leftRel_eq_top 3 tN!rN/j7$bnA#2.m8.w4!wP!nA(5/k7$nT.tZ1._Z1!pc1!oa1(4/
QuotientAddGroup.map_mk'_self 2 dF$Y1.dE.rE!WF#1(4/u3$ij4#5#4#3(3/
QuotientAddGroup.mk_add_of_mem 2 y7$bp3#5#4#3#2#0(5/2$Y1.e2.b3!z3!_7(4/
QuotientAddGroup.nontrivial_iff 1 X3$i3.M.Z1!v2(3/
QuotientAddGroup.quotientKerEquivOfRightInverse._proof_1 1 sA!lA/
QuotientAddGroup.subsingleton_iff 1 _3$i3.M.X1!s3(3/
QuotientAddGroup.subsingleton_quotient_top 1 o1$Y1.O.X1!h1$_X1.B.M(2(4/
QuotientGroup.eq 1 x5!q5/
QuotientGroup.eq_class_eq_leftCoset 1 xB!qA/
QuotientGroup.leftRel_apply 3 eE!dE/eC$hd4#4.x5.u6(3/8$i3.l5.v6!pQ(3/
RCLike.I_im' 1 g6&ig3.r2.p2!Y6(3/
RCLike.I_mul_re 2 d7&pA.Z5!a7.b5(3/S&ze4.e5.j3!p7.Z3.Z5.b5!o5!d7(8/
RCLike.abs_re_le_norm 3 t6$to1$0$~G$4$6.l2(5/7!_6/h5&C.t4.eA!YC.l2!fC.m2!Y9(7/
RCLike.add_conj 1 aH&sd6#2#1.j4.~4.Z5#0!~B.n2!rC(9/
RCLike.conj_eq_re_sub_im 4 bC$ma2#2#2.W1.W1.q1.~3.s4(7/p2$za1#2#2.W1.W1.q1.n4.r4(7/p7&uy7#2#1.k6.\
~3!lH.iC.r4!eG.gC.n4!cI(B/2&ty7#2#1.m6.gC.iC!vE.s1.u4!c6.k6!bC.~3.n4.r4!jM(F/
RCLike.conj_mul 1 W7&rg9#2#1#0.b2.c3!u6(6/
RCLike.conj_ofReal 2 y4!x4/h4$Y7.w3.Z4&P.t3.v3!e6(3&cs9.Y4!r8.W4!e8(4(4/
RCLike.copy_of_normedField._proof_2 1 X5!v4/
RCLike.ext_iff 1 nH&ca1#6#5.~C.YD.XA#3!iH.m9.z9#4!mH!cH(C/
RCLike.im_eq_conj_sub 4 dI$za1#2#2.s4.s4.g5.t3#0(7/pA&me8#2#1.cG.t3!bJ#0.i5(7/1&le8#2#1.dE.t3#0.n\
F!XG.cG.i5!dI!xS(B/2&ke8#2#1.y8.h2!xD.t3.i5#0!_S(9/
RCLike.im_eq_zero_of_le 1 o7$cS$0$WV(2/
RCLike.im_ofReal_mul 2 i7&pA.z4!f7.~4(3/M&aH.b3.v4.n3.z4.~4!e5#1!s6!i7(9/
RCLike.innerProductSpace._proof_1 1 ~B$kg3#2#1.mA._1(4/
RCLike.innerProductSpace._proof_2 2 y7$za1#3#3.Y1.Y1.s1#1.p3(7/W2&zYA#3#2.e6#0!q8.t3(6/
RCLike.innerProductSpace._proof_3 2 zB$ma2#4#4.m4.m4.X5#2#1(7/Y1&lo1#4#3.Z5.c5.f5!zB#0(7/
RCLike.innerProductSpace._proof_4 1 _C$za1#4#4.X5.X5.o5#0#2(7/
RCLike.instCStarRing 1 u5$uc1#2.q1.x4#0(4/
RCLike.instNormSMulClassInt 3 k7$uc1#3.W2.x4#0(4/h3&g5.y7.i3!t9.k3(4/1&dh1._4.m6.k3!k7.i3!xA(6/
RCLike.is_real_TFAE 6 p7!o7/uC&vv3#4#3.r6!XK.jA#2#0._8(8/0&uv3#4#3.p6._8.jA#2!eC.r6!iK(9/gC&wv3#5\
#4.yL.pQ.zD#3!dR.XC!YU!uU(A/d6!~c1/i2$x1.we1.Wf1!ff1#0(4/
RCLike.mul_conj 14 cJ$~W4$0#2._B.m1.ZD.t6.y7(7/m1$kn5$0#2._B.m1.ZD.r6.r6(7/3$kn5$0#2._B.m1.ZD.o7.\
o7(7/0$bM#2.vD.cF.dD.eF.iD!tK!xK(8/R$wX1#2$0.n4.v4.d5.dD.iD(7/y1&ea1.ZM.r6!oN(3/N&fa1.dM!gO(2/t1&\
ea1.YP.o7!YQ(3/F&fa1.cP!oQ(2/F&lX5.f5.r6.x8.o7._8!d9!kA!~A.eD$dF.w4#2.z4.Z5.d5$q_1#2#1.r6(3(6$dF.\
w4#2.z4.Z5.m7$q_1#2#1.r6(3(6!kM.jD$dF.w4#2.z4.Z5.d5$q_1#2#1.o7(3(6$dF.w4#2.z4.Z5.m7$q_1#2#1.o7(3(\
6!jP!rN!bQ!rQ!jO._D!uL.h5!~K(O/z3$wX1#2$0.n4.v4.m7.dD.iD(7/j1&nX5.dM!gO.ZM.r6(4/z1&nX5.cP!oQ.YP.o\
7(4/V&mX5.dR.r6._8.o7.x8!lS.rU$dF.w4#2.z4.Z5.d5$q_1#2#1.r6(3(6$dF.w4#2.z4.Z5.m7$q_1#2#1.r6(3(6!wV\
!fU.tU$dF.w4#2.z4.Z5.d5$q_1#2#1.o7(3(6$dF.w4#2.z4.Z5.m7$q_1#2#1.o7(3(6!vX1!sT!nW1!lY1.xU!ZV.fR!~U\
(M/
RCLike.mul_self_norm 1 i5&YH.g2.V!d4(3/
RCLike.nonneg_iff 1 W7$dg2#2#1(2/
RCLike.normSq._proof_1 5 Z7$Yp3#1$0.W2.e2.s2(5/2&fa1.o3!Z7(2/I$Yp3#1$0.W2.e2.u3(5/2&fa1.w3!v7(2/H\
&vy7.w3!y7.o3!c7(4/
RCLike.normSq._proof_2 3 ~6&oe8.r3!y6(2/S&fa1.z3!v7(2/L&ne8.r3!~6.z3!y7(4/
RCLike.normSq._proof_3 1 bu1&~x1.X4.r4.Y5.v4._4!W8.v3!l7(8/
RCLike.normSq_conj 3 r7&ea1.u6.w4!o7(3/g1&i~8._6.Y5!z8(3/W1&h~8.u6.w4!r7._6.Y5!W9(6/
RCLike.norm_le_re_iff_eq_norm 3 ~4$fn2.e3.j4#0!y4(4/k3&mo1#4#3.t6#2!d8(5/w5&_YA.x8.e3!yD$s8$0$zW1\
.cA(3!rD.v8!mD(7/
RCLike.ofReal_pow 1 Y4$sn5$0#3$g1.k2._3#1#0(7/
RCLike.one_im 1 r6&J.q3!k6(2/
RCLike.one_re 1 k6&jr1.j3!d6(2/
RCLike.pos_iff 1 W7$dg2#2#1(2/
RCLike.re_eq_add_conj 1 XC&gm7#2#1#0.o4.h2!i9(6/
RCLike.re_eq_self_of_le 3 e8&J.o6!X8(2/0$Y1.i5.z6!f7!e8(4/0$x1.i5.Z4!c6!f8(4/
RCLike.re_ofReal_mul 2 i7&pA.z4!f7.~4(3/W1&ZH.b3.r4.n3.z4.~4!e5#1!s6!i7(9/
RCLike.re_sq_le_normSq 1 l4&jx4.l2.t2(2/
RCLike.smul_im 1 e8&hI.c5#1.b4!X8(4/
RCLike.smul_re 1 e8&hI.c5#1.b4!X8(4/
RCLike.span_one_I 1 yE&~YA#2#1.qC.XD.pB#0!oE.qB!iE.lB!yD(B/
RCLike.toInnerProductSpaceReal._proof_1 6 oC$ma2#4#4.y8.y8.j9#2#1(7/s1$wX1#4$0.n1.v1.d2.l9.n9(7/H\
&~e4.iD.r6!rE.kD.t6!uE.p9!fE.p6(9/E$wX1#4$0.n1.v1.z6.l9.n9(7/H&Wf4.YF.b7!sF.aF.e7!vF.s9!gF.~6(9/y\
V&_e4.y9.p6.p9.~6.s9!wC.r6.t6!xE.b7.e7!yF.i5!qC.v5.z5!cI(H/
RCLike.toInnerProductSpaceReal._proof_2 1 nh1&wr4.w8#0.z8.b9.h9(5/
RCLike.toIsOrderedAddMonoid 3 z3!x3/1!z3/u3;~3E/
RCLike.toIsStrictOrderedRing 8 l1$ol2#1.I(2/y6!h8/y3$dg2#5#4(2/X5$x1.~G.mG!dH#1(4/j1$x1.jI._H!rI#\
0(4/5&qr6.m7.rE!xI!mH.pE(5/N&pr6.dE.jD.lD.pE.rE!_E!~I(7/c4&rr6.sL.jD.rE.pE.lD!hM!WN!mN(8/
RCLike.toPosMulReflectLT 9 tO$dg2#7#6(2/J$x1.wO.fO!dP#3(4/2$x1.WL.YL$WU.~K.iF.uK!sM(4!jP(4/~9$f~9\
#D#C#1#0(4/~6&ZH.dc1.sd1.mW1.wd1.uW1!ae1#3!Zf1!sf1(9/c1&ZH.fc1.sd1.oW1.wd1.wW1!ug1#3!ch1!jh1(9/b2\
&aH.ic1.sd1.uW1.wd1.mW1!xi1#3!fj1!mj1(9/c1&aH.kc1.sd1.wW1.wd1.oW1!bk1#3!pk1!wk1(9/c2$p4.Wm1!pf1(2/
RCLike.toStarOrderedRing 20 W6!~5/q2$wX1#5$0.X4.f4.t4#0#3(7/2$wX1#5$0.X4.f4.t4#0#2(7/Y1$hX1$0$x2$\
v4$wT(4/0$cS$0$WV(2/C!x9/P$wX1#5$0.X4.f4.Y5#0#3(7/2$wX1#5$0.X4.f4.Y5#0#2(7/S$x1.sB.j6!~B#1(4/rB$d\
~9#5#4#1#0(4/u3&ea1.uP.fL!lR(3/V&fa1.yP!lS(2/N&da1.aP.uP.yP!cQ.fL.eL!yR!oR!oS(9/e2&ha1.yP!lS.uP.f\
L(4/D&ga1.bU.uP.yP!nU.fL!pV(6/~A&ia1$dF.g4#5.j4.p4.t4$n5#5#5#5$a7#5$gJ#5$XJ#5.xc1(2(2(2#1.kd1(6(6\
.cN.ld1.gN.pd1!we1!~f1!mg1.ka1!re1(A/r1&ja1.cN(1/6&ja1.gN(1/l3&ka1$dF.g4#5.j4.p4.Y5$n5#5#5#5$a7#5\
$gJ#5$XJ#5.xc1(2(2(2#1.kd1(6(6.cN.pd1.gN.ld1!hk1!cm1!pl1.na1!ck1(A/5$p4.pa1!km1(2/
RCLike.toZeroLEOneClass 1 v9$dg2#1#0(2/
RCLike.zero_re 1 X3$Yp3#1$0.j1.r1.W3(5/
Rat.add.aux 6 l7&lY2#3#8#7#9!k7(5/n6$Y1.yC.mD!yD#0(4/0$x1.yC._C!hD!XE(4/i4$i5.kH.~H.cG!gI#0(5/3$i\
5.kE.sF.pE!oI!YG(5/c7&t2.y7.p7!rP(3/
Rat.addCommGroup._proof_1 1 z6!y6/
Rat.addCommGroup._proof_2 1 l5!c5/
Rat.add_assoc 6 h7$kA.h6!c7(2/O$kA.k7!W8(2/u1$kA.l8!v9(2/O$kA.WA!oA(2/~1$kA.oB!oC(2/e9&_Z7#8.r2.w\
2#5.n2#2(6/
Rat.add_comm 2 s3$dW4#1#0(2/Y1!n2/
Rat.add_def 9 p9$pg3.b9.z8(2/l5!_9/h2$Zm5.b9.e9.i9!p9!u9!WA!cA!p9!u9(9/k6$ua5.z8.b3.eH(3/X1.zQ/D&\
dH.~3.~8.rH.g8!WO.j8.Z9.y3!YP(9/q1&cH.Y9.z8.i3!zQ.b3(5/0&bH.Y9.z8.b3.i3!ZR(5/1$ha2.sH.m8!kP.vH.k3\
!aR!_H(7/
Rat.add_def' 1 f4!Y4/
Rat.add_le_add_left 2 xD!sD/B$ae1.m1.q2!cE(3/
Rat.add_le_add_right 1 q3!j3/
Rat.add_left_comm 1 f3!Y3/
Rat.add_mul 8 y7$kA.y6!t7(2/O$kA.~7!n8(2/f3$kA.bA!xB(2/c1$kA.YC!YD(2/x8&vo8#8.e3#2.j3#5.a3(6/h1&w\
o8.a3.e3.j3(3/N&xo8#8#2.e3.j3#5.a3(6/Y1&yo8.a3.j3.e3(3/
Rat.add_neg_cancel 1 h2!a2/
Rat.add_nonneg 6 g3$k2.x2.t2!a3!f3(4/C$k2.k3.i3!o3!s3(4/X5$q6.~7$su3.y3.l2#1(3(2/4$kA.~7!v8(2/K$q\
6.X9$su3.w5.l2#0(3(2/3$kA.X9!p9(2/
Rat.add_num_den 2 f1$jm1.A$r_1#1(1(2/i7&ds9.f5#2!x5.m4#3!Z5.Z3!i6.x2!r8(A/
Rat.add_zero 1 i5!Z5/
Rat.cast_add_of_ne_zero 1 iN!ZN/
Rat.cast_divInt_of_ne_zero 4 x5$r3.i3!p5(2/uJ!pP/jH$Wf6#C.yT.ba1#8.Za1(5/4$Y1$i1#C.gS$zv4#C#C#C.m\
U.wP.YQ(6(3$i1#C$YY1#C#C#C.XU.gS.YQ(6.wP(3$~zB#C.yT.gS.wP.YQ#1(6!ch1(4/
Rat.cast_injective 12 iB$eX8#G.uA#E.f9.i9(5/0!iB/l2$Xx4#G.~B#A.Z8(4/Z3$Xx4#G.~B#6.Z7(4/g2!hJ/Y1!k\
K/Y1!nL/o3$sa5#G._K.iN#5(4/_5$Y1$o8#G.zE$Y3#G%0$u3#G$iM#G$kJ#G$lJ#G$rL#G$sL#G.uA(2(2(2(2(2(2(3(3$\
i7$2.Z8$m1$2%0$ld1%0(1(3(3$Yx4#G.uA#E.Z8(4$jm1#5#4(2(4/v1$Y1$o8#G._H$Y3#G%0$u3#G$iM#G$kJ#G$lJ#G$r\
L#G$sL#G.uA(2(2(2(2(2(2(3(3$i7$2.Z7$m1$2%0$ld1%0(1(3(3$Yx4#G.uA#E.Z7(4$jm1#9#8(2(4/W1$x1.wQ.YQ!bR\
!_X1(4/D$Y1.r9.j9!gA!iY1(4/
Rat.cast_intCast 1 f6!Y6/
Rat.cast_le_natCast 1 c6$i5.q2.a3.W3!b6!d5(5/
Rat.cast_mul_of_ne_zero 1 XI!uH/
Rat.cast_natCast 2 j5!c5/1!k5/
Rat.cast_pos 3 b8$nd4$h1$~l5#4.X3(4/u2$lWA#3#2#1#0.u4#4(6/N!YB/
Rat.cast_pos_of_pos 1 oB$qr4#4#3(2/
Rat.cast_strictMono 3 i8$yh4$h1$eP.e7$bn2(4/a2&nv5#5#4#3#2.~5.a6.Y6.nA(8/n3$rq2#5.q9(2/
Rat.cast_sub_of_ne_zero 2 q9#1/I#0/
Rat.coe_int_num_of_den_eq_one 1 y4&es9.t2#1!c3.P.c4!s4!t3(7/
Rat.commGroupWithZero._proof_2 1 j5!c5/
Rat.commRing._proof_2 2 p5$WWA.t1.x2.x2.x2$vu3$vu3(6/c1&mi5.t1(1/
Rat.den_divInt 2 gG&zo8$Xo1$yl5.x1#5.u7.g4.w4(5(1.o7!u8$u5$1.w7.z7.Z1$t2$1$1$1.i1$aW1.u7(1.X8(6(5\
.Z8!s9;tCF(7/_3&_o8.XH.nI!tI.XI!hJ.lH!ZK(7/
Rat.den_dvd 3 Z5$ex4.X2(1/o9$Y1.l9.eA!oA!rE(4/0$x1.l9.o8!XA!sE(4/
Rat.den_inv 3 j7&o2.v6.W6!Z7.c6!W7(5/U&tR._3!b8.o4!Y8(4/3&pR.t1.f3!a4.C!q2.h1!k8(7/
Rat.den_mkRat 1 Z7&mY2.d4.f6!l6.c3!u6.d3!l5.W4!c5(9/
Rat.den_mul 1 f4&Y1.h2.y1!Y4(3/
Rat.den_normalize 1 z3&Y1.V.m1!q3(3/
Rat.denseRange_cast 1 l3$pY1#6#5(2/
Rat.divInt.match_1 1 x2$c6$F$1.Y1.K(3$s5$po2#2(1#0(4/
Rat.divInt_add_divInt 11 pB!jB/V!kC/r3!aG/a2&la1#D.o7#C.l7(4/g1&ma1#D.o7#C.l7(4/j5!YP/I&na1#D.o7#\
C.l7(4/y1&oa1#D.o7#C.l7(4/i2&pa1#D.o7#C.l7(4/N&qa1#D.o7#C.l7(4/K&ra1.l7.o7(2/
Rat.divInt_eq_div 1 fA!eA/
Rat.divInt_eq_divInt_iff 5 WA!w9/V!xA/F$ae1.i6.n6!YB(3/W3!iE/g6!tK/
Rat.divInt_eq_zero 3 z5!s5/0$i5.t3.q4.X1!Y5!z5(5/1$i5.c1.v2.X1!n3!~5(5/
Rat.divInt_mul_divInt 2 vI&ra1#9#8(2/V&ra1.o4.Z3(2/
Rat.divInt_mul_left 3 l3$qM$2$zD$2$dB(2#2#3#0(5/i3&j~8#2#4#3(3/8$Y1.w1.o4$zl5.r1#3.p1#4;o5C#0(6!y\
6(4/
Rat.divInt_mul_right 1 q2$x6$h1.z1.c1$XWA#3#2#1#0(4(4/
Rat.divInt_nonneg_iff_of_pos_right 4 o7$dX1.a7.~6!k7#2(4/P$x1.b6.f6!p7!h8(4/b1$k2.c9.Z9!i9!n9(4/7\
!p9/
Rat.divInt_num_den 1 YD$r3.fA!wC(2/
Rat.divInt_one 12 h4!_2/P$jZ9.c2(1/0$F$1.c2.u1(3$j8,u1H&rI#0(1(2^/R$Y1._8$mW1$1$kb1.c2.v3(4$aZ8.c\
2#0(2$cl2.v3(1(4/n1$nc3$kx3.fA$t2$1$1$1.i3%1.c2(6(2$mWA.eA$t2$1$1$1.i3%1.c2(6(2(2/7!g4/f1!Y6/F$cl\
2%1(1/4!s9/9!h4/G!q7/2!sA/
Rat.divInt_self' 1 s2$Y1.i1$F$2$E$2$2$2.P#1.U(6.X1(3$zl5#1.U#1.U#0$vu3(6$iY8#1.U(2(4/
Rat.div_nonneg 1 b1$jWA#3.Q#1!a1(4/
Rat.floor_intCast 1 h2&o1.C#0!Y2(3/
Rat.floor_le 3 w7$Zx7$1$2.X1$rY9$2$lA$2$u9$2$~r1(2(2$hx4(3.Z1%0!v7(7/2&ov5.b1.a1.S!x7(4/2$Y1.e1.s\
2!c3!~7(4/
Rat.floor_monotone 7 z7$x1.j7.m7!v7#0(4/XC&yy7.Y2.b2.c2!yJ(4/0$nY8.Y2.eG.d1!~J!m5(5/3&xy7.V.b2.Y2\
.d1!z7.c2!WK(7/0$hY8.b2.V.t3!aK$aJ.a2(1(5/0$Y1.d2.u3!n5!bK(4/1&wy7.I.c2!u2.G.e1!z1!cK(7/
Rat.instAddLeftMono 1 p1$Xj1$h1$~Z1$fw2$aWA(4/
Rat.instCharZero 1 a2$la1$h1$qU$h1.A(2$cY1$r5(4/
Rat.instDistribSMul._proof_1 1 b5!_4/
Rat.instDistribSMul._proof_2 2 j7$W~1#4.i2.t2#1#0(5/6!j7/
Rat.instEncodable._proof_2 1 R$nQ#1#0(2/
Rat.instEncodable._proof_3 1 x1$nQ#2#1(2/
Rat.instEncodable._proof_4 1 Z3$nQ#2#1(2/
Rat.instField._proof_1 1 w5!v5/
Rat.instMetricSpace._proof_7 1 X1$sG/
Rat.instNormedAddCommGroup._proof_1 1 lH$h1$h1&P$lY1$h1,DI#1#0(4$s8$0$zW1$vC$0$ZN$M$h1$h1$h1,l1I$\
w2$h1,r1I#1(3#0(6(3(3$k2$F$0$Y6$0$t8$W5$d1$0$0$0,h2I$vC$0$ZN#1(3$vC$0$ZN#0(3(6(4$s8$0$zW1$vC$0$ZN\
$M$h1$h1$h1,l1I$w2$h1,r1I#1(3#0(6(3(3(3$F$0$Y6$0$t8$W5$d1$0$0$0,h2I$vC$0$ZN#1(3$vC$0$ZN#0(3(6(4$s\
8$0$zW1$M$0$0$0,a3I$vC$0,y3I$w2$h1,r1I#1(3(3$vC$0,y3I#0(3(6(3(3$a5$F$S$F$0$Y6$0$t8$W5$d1$0$0$0,h2\
I$vC$0$ZN#1(3$vC$0$ZN#0(3(6(4$s8$0$zW1$vC$0$ZN$M$h1$h1$h1,l1I$w2$h1,r1I#1(3#0(6(3(3(3$F$0$Y6$0$t8\
$W5$d1$0$0$0,h2I$vC$0$ZN#1(3$vC$0$ZN#0(3(6(4$s8$0$zW1$M$0$0$0,a3I$vC$0,y3I$w2$h1,r1I#1(3(3$vC$0,y\
3I#0(3(6(3(3(3$w5$0$S$vC$0,y3I$M$h1$h1$h1,v4I$w2$h1,r1I#1(3#0(6(3$M$0$0$0,a3I$vC$0,y3I$w2$h1,r1I#\
1(3(3$vC$0,y3I#0(3(6$0$F$0$Y6$0$t8$W5$d1$0$0$0,h2J$vC$0$ZN#2(3$vC$0$ZN#1(3(6(4$s8$0$zW1#0(3(3^$ul\
5$0$u_1,q5I$w2$h1,r1I#1(3#0(5(6(2$k2$F$0$Y6$0$t8$W5$d1$0$0$0,h2I$vC$0$ZN#1(3$vC$0$ZN#0(3(6(4$s8$0\
$zW1$M$0$0$0,a3I$vC$0,y3I$w2$h1,r1I#1(3(3$vC$0,y3I#0(3(6(3(3$F$0$Y6$0$t8$W5$d1$0$0$0,h2I$vC$0$ZN#\
1(3$vC$0$ZN#0(3(6(4$s8$0$zW1$M$0$0$0,a3I$w2$0,u3I$vC$0,y3I#1(3(3$vC$0,y3I#0(3(6(3(3$a5$F$S$F$0$Y6\
$0$t8$W5$d1$0$0$0,h2I$vC$0$ZN#1(3$vC$0$ZN#0(3(6(4$s8$0$zW1$M$0$0$0,a3I$vC$0,y3I$w2$h1,r1I#1(3(3$v\
C$0,y3I#0(3(6(3(3$F$0$Y6$0$t8$W5$d1$0$0$0,h2I$vC$0$ZN#1(3$vC$0$ZN#0(3(6(4$s8$0$zW1$M$0$0$0,a3I$w2\
$0,u3I$vC$0,y3I#1(3(3$vC$0,y3I#0(3(6(3(3(3$w5$0$S$vC$0,y3I$w2$h1$fW4#1(3(3$w2$0,u3I$vC$0,y3I#1(3(\
3$0$F$0$Y6$0$t8$W5$d1$0$0$0,h2J$vC$0$ZN#2(3$vC$0$ZN#1(3(6(4$s8$0$zW1$M$0$0$0,a3J#0$vC$0,y3J#1(3(6\
(3(3^$v~9$0$u_1#1(3(6(2$k2$F$0$Y6$0$t8$W5$d1$0$0$0,h2I$vC$0$ZN#1(3$vC$0$ZN#0(3(6(4$s8$0$zW1$M$0$0\
$0,a3I$w2$0,u3I$vC$0,y3I#1(3(3$vC$0,y3I#0(3(6(3(3$F$0$Y6$0$t8$W5$d1$0$0$0,h2I$vC$0$ZN#1(3$vC$0$ZN\
#0(3(6(4$s8$0$zW1$d1$0$0$0,Y8I$vC$0,y3I#0(3$vC$0,y3I#1(3(6(3(3$a5$F$S$F$0$Y6$0$t8$W5$d1$0$0$0,h2I\
$vC$0$ZN#1(3$vC$0$ZN#0(3(6(4$s8$0$zW1$M$0$0$0,a3I$w2$0,u3I$vC$0,y3I#1(3(3$vC$0,y3I#0(3(6(3(3$F$0$\
Y6$0$t8$W5$d1$0$0$0,h2I$vC$0$ZN#1(3$vC$0$ZN#0(3(6(4$s8$0$zW1$d1$0$0$0,Y8I$vC$0,y3I#0(3$vC$0,y3I#1\
(3(6(3(3(3$w5$0$S$M$0$0$0$p8$0$pk1$0$lW1$0$pO$0$XR$0,W8I(2(2(2(2(2$w2$0$jB$0,mDI(2$vC$0,y3I#1(3(3\
$vC$0,y3I#0(3(6$d1$0$0$0,Y8I$vC$0,y3I#0(3$vC$0,y3I#1(3(6$0$F$0$Y6$0$t8$W5$d1$0$0$0,h2J$vC$0$ZN#2(\
3$vC$0$ZN#1(3(6(4$s8$0$zW1#0(3(3^$dnC$0,_7I$vC$0,y3I#1(3$vC$0,y3I#0(3(4(6(2&P$Y6$0$t8$W5$d1$0$0$0\
,h2I$vC$0$ZN#1(3$vC$0$ZN#0(3(6(4$s8$0$zW1$d1$0$0$0,Y8I$vC$0,y3I#0(3$vC$0,y3I#1(3(6(3$u~5$0$t8$W5$\
vC$0$ZN#1(3$vC$0$ZN#0(3(5(3(4(4(4(3^^/
Rat.instPosMulMono 1 Z6$_y9$h1.A$cY1$qW1$h1$gG$cY1$r5(4(4/
Rat.intCast_add 6 x5$aX1/4$qg3.L.q4!x5(3/6$rg3.L.q4!x5(3/m1!W7/0$F$1.q4.p5(3$j8,p5H&rI#0(1(2^/o1!\
~6/
Rat.intCast_div 1 XB&im7.y6.w1$G$h1$re1.w1(3!f8.r3.w6.Z9(7/
Rat.intCast_div_self 3 g5$Xm5._1.x4$Wm5._1(1(3/C&gH.w1.y1!n4$t2$h1$h1$h1$f6$h1$Yp1$h1$pW1$h1.j3(2\
(2(2.W3.p3(6!l5$G$h1$re1.y1(3!g5$lX8$h1$u9$h1$a3$h1$fG(2(2(2(8/X4&hH.m7$G$h1$re1.m7(3$_5$h1$z9$h1\
$pA$h1$b2$h1$c5(2(2(2.m7#0(4.k7$n8$h1$kc2$h1.v2(2._8(3!e9$hX8$h1$u9$h1$a3$h1$fG(2(2(2(7/
Rat.intCast_inj 1 n6$cX8$h1$u9$h1$a3$h1$fG(2(2$Zg1#1#0(5/
Rat.intCast_le_intCast 1 i3$i3.H.N!a3(3/
Rat.inv_def 3 X9&jg3.c2#0(2/B&kg3.c2#1(2/r7!_G/
Rat.inv_divInt 1 vD$YWA.qC#E#8#6(4/
Rat.inv_inv 1 X3&qa2.A#0$lt1$h1$ab1$h1$sO$h1$_L$h1$eW4(2(2(2#0(3(3/
Rat.inv_pos 1 w3&hf4.K$Y1$V$h1$l2$h1$W4$h1$cY1(2(2$m1$h1%0$i2$h1$u2$h1$p6$h1$y5$h1$o6$h1$z9$h1$pA\
$h1$b2$h1$c5(2(2(2(2(2(2(2(2(3$G$h1$t4$h1$l5$h1$m5$h1$d6$h1$z9$h1$pA$h1$b2$h1$c5(2(2(2(2(2(2(2#1(\
3(4$V$h1$l2$h1$W4$h1$cY1(2(2$m1$h1%0$i2$h1$u2$h1$p6$h1$y5$h1$o6$h1$z9$h1$pA$h1$b2$h1$c5(2(2(2(2(2\
(2(2(2(3#1(4$p5$h1$z9$h1$pA$h1$b2$h1$c5(2(2(2$cY1$oU$h1$zD$h1$gG(2$cY1$pU$h1$aY1$h1$zD$h1$gG(2(2$\
u2$h1$zD$h1$gG(2(2$q5$qW1$h1$gG$cY1$r5(4(5(4#1(5#0(4(2/
Rat.isDomain 1 H$YbC$h1$b2$h1$c5(2(2/
Rat.isFractionRing 5 b7!a7/x2$kf1$2$dB$ix4(3/6$koC$2$eo1$2$dB(2#1$ou3#0(5/g3!oD/g4$dX8$h1.p7$Zg1#\
1#0(5/
Rat.isUniformEmbedding_coe_real 1 c1$sG/
Rat.le_floor_iff 1 _1$Y1.c1.Z1!v1#0(4/
Rat.le_iff_sub_nonneg 5 X8$qg3.d5.n5!w5(3/6$rg3.d5.n5!w5(3/h6$k2.oD.XE!bE$oa1.wC!pE(2(4/4$wJ.gC.W\
C;rEF(3/2$i5.t3.Y9.g8!xE!q9(5/
Rat.le_of_mul_le_mul_left 1 q2$aq2$h1$fw2.~1.z1#1(5/
Rat.le_refl 5 q1!p1/W1$ww5.S(1/0!r2/f4$k2$F$h1.g4.G(3$F$2.s3.W2(3$oWA.X4.s3!f4(3!s6(4/K$qr5$2$qA$\
ob6$2$ie2(2.W2(4/
Rat.le_trans 1 x7!w7/
Rat.lt_iff 5 eA$k2.s9.y9!YA!dA(4/j4&mg3#6!dE.WD$aJ#9(1(4/V&hO#A!dF.aD$aJ#5(1(4/f4$cN$2$zD$2$dB(2#\
8#0.W6(5/Y2&ng3#4.a6!~L(3/
Rat.lt_iff_sub_pos 1 v7$cB.A.V.A&Xf4#2#1#0(3^.V&Yf4#1#2#0(3^(4/
Rat.lt_of_le_of_ne 1 e1$zz2$h1$cY1#3#2#1#0(6/
Rat.lt_of_mul_lt_mul_left 1 Z5$_d6$h1$ew2$u2$h1$zD$h1$gG(2(2$fw2#3#5#4$oU$h1$zD$h1$gG(2$cY1$pU$h1\
$aY1$h1$zD$h1$gG(2(2$u2$h1$zD$h1$gG(2(2$q5$qW1$h1$gG$cY1$r5(4(5(4#2#1(A/
Rat.maybeNormalize_eq 2 lB.jA/N.pA/
Rat.maybeNormalize_eq_normalize 2 n6#2/v8$ha2.l9#9!oC.v9#8!eF!~9(7/
Rat.mk'.injEq 1 u4$gWA#A#A$_6$2#A(2#9#5#0#8#7(8/
Rat.mkRat_add_mkRat 1 p6!i6/
Rat.mkRat_eq_iff 1 Z5!y4/
Rat.mkRat_eq_zero 1 z3$ae1.T.c1!r3(3/
Rat.mkRat_self 1 b2!_1/
Rat.mk_eq_mkRat 1 r2!i2/
Rat.mk_eq_normalize 2 d3#1/c2!X3/
Rat.mul_assoc 1 a8&YE#8#5#2(3/
Rat.mul_comm 1 p4$dW4#1#0(2/
Rat.mul_def 7 ZK$iWA#2#3(2/r1.~2/8&Yn2.YL.XG.v2!wL.~I.~F.h2!aK(8/2&Xn2.~I.~F.YL.XG.h2.v2!YM(7/v4&\
Wn2.q6.v4.c2!uQ.n6.W5.a3!lP(8/2&~m2.n6.W5.q6.v4.a3.c2!~Q(7/1$ha2.~B.n5!bM.YC.q5!YR!hC(7/
Rat.mul_den_eq_num 1 g4$jm1.N!f4(2/
Rat.mul_eq_zero 5 e5$x1.p4.t4!a5#0(4/E&xv3#4#3._2#1!h5(5/5$tD.j4.l4.e5!t5(4/x1&bt2#3#2!j7(3/I&_v1\
#3#2!Y8(3/
Rat.mul_inv_cancel 3 ~7#1/O$kA._4!q8(2/B!x8/
Rat.mul_lt_mul_of_pos_left 2 Y6&yr4#4#3#1#2#0(5/3&xr4#2#3#4!Y6(4/
Rat.mul_lt_mul_of_pos_right 1 z2&oX5#2#4#3!x2(4/
Rat.mul_neg 1 m3&yy2#1#0(2/
Rat.mul_nonneg 2 g3$k2.x2.t2!a3!f3(4/C$k2.k3.i3!o3!s3(4/
Rat.mul_one 2 v3!o2/Q!h4/
Rat.mul_pos 1 b4&~Z7#2#0#3#1(4/
Rat.mul_zero 2 _3!o2/R!n4/
Rat.natCast_div 1 Y1$oa5$2$dB#1#2#0(5/
Rat.natCast_inj 1 c7$pY9$h1$lA$h1$u9$h1$a3$h1$fG(2(2(2$Zg1#1#0(5/
Rat.natCast_le_cast 1 f5$s~9._2#0#5#4#3#2(6/
Rat.natCast_lt_cast 1 e6$mhC#5$h1#3$q5.p2.h2#0._2$t~9#5#4#3#2#0#1(6(9/
Rat.neg_add_cancel 2 g5&Zn2.f2.n2.q2!X5(4/G!o5/
Rat.neg_divInt_neg 3 s3$hj1#0(1/R!f4/l1$x6$h1$og3.B.a2!k1(3.i5!z5(4/
Rat.neg_sub 1 a7$x6$h1.b6.o1!z6(4/
Rat.nonneg_antisymm 1 m3$fb1.p1.d1$WZ8.p1#0(2#1(4/
Rat.nontrivial 1 X2$z~9/
Rat.normalize.dvd_num 2 h3$Y1.v1.u2!Z3!g3(4/0$x1.v1.X1!j2!h3(4/
Rat.normalize_add_normalize 3 WY1&WZA#T.g9#E.jJ.rM._B(6/j4&Zf4#S#D#N#8(4/1$ha2.YP.YN!WY1.bP.bN!kc\
1!kP(7/
Rat.normalize_eq 1 x4!g4/
Rat.normalize_eq_iff 3 q2$pg3#4#6(2/fE&oY2.Y8.iC!xC.Y9.a4#7!oG.YD#8!pD.~8!yF.o3!hE(E/r4$ha2.mH.cK\
#0.wH.wH$_6$1.wH(2!WI(7/
Rat.normalize_eq_mkRat 1 q1#0/
Rat.normalize_eq_zero 2 h6$cB.z2.q2.z2&gz2#3,x2H#0(3^.q2&hz2#3#0,x2H(3^(4/0$i5.n2.z2.q2!t4!h6(5/
Rat.normalize_mul_left 6 r3$qg3.c1.n1!u1(3/z1$wb9#2#4.p2;g5C(4/1$qg3#3#4#1(3/d1$rg3.c1.n1!u1(3/x1\
$kY8.Z1#3.q2;m8C(4/1$rg3#3#4#1(3/
Rat.normalize_mul_normalize 3 tS&af4#T#E.rK.wA(4/j4&Zf4#S#D#N#8(4/1$ha2.vM.uK!tS.yM.~K!bX1!bN(7/
Rat.normalize_mul_right 1 x6$ha2.c1.X2!p6.n1.a2!v6!u1(7/
Rat.normalize_num_den' 1 w7$uX8#2.y2$pg3#2#1(2(3/
Rat.normalize_zero 9 ~3$dx4,Y7F(1/z1$F$1.A.I(3$j8,IH&rI#0(1(2^/V$cm5.U(1/E!~3/F$qZ9#1(1/4!y7/9!u4\
/H!h5/2!z8/
Rat.num_den_mk 7 u6&nX1#0.i3!o6(3/y1&sf3.n3!l8#0(3/B&ng3#0.n3!r8(3/Y2$jm1.YA!ZB(2/Q&gt2#5.hA#1.eA\
!xB(5/l2&mg7.mD.i3#6!eE(4/k1$jf6$2$eo1$2$dB(2.i3#6#2#0(6/
Rat.num_divInt 3 XH&kZ1.nE!wG.Y9!yD.i9!tG(6/3&WE$gW4$yl5.n1#5.m7.y3.p4(5(1.k7!h8.u7!ZH(5/_3&dl2.y\
H.gJ!mJ.uI!eK.bI!_K(7/
Rat.num_divInt_den 1 Y2!x1/
Rat.num_div_den 2 g4!Z4/1!h4/
Rat.num_eq_zero 1 h4!a4/
Rat.num_mkRat 1 o7&bf4.l4.o6!u6.k3!d7.l3!t5.e4!k5(9/
Rat.num_mul 1 l4&o1.m2.X2!e4(3/
Rat.num_nonneg 1 v8$r3$~1$2$qA.E.E(4$mx4.E(1(2/
Rat.num_nonpos 1 ec1!cc1/
Rat.num_normalize 1 z3&o1.V.r1!q3(3/
Rat.ofScientific._proof_1 1 d1&pv5/
Rat.one_mul 2 v3!q2/Q!h4/
Rat.pow._proof_1 1 d3$qWA#1#0(2/
Rat.pow._proof_2 1 p2$rWA#1#0(2/
Rat.pow_def._proof_1 1 d3$kA.X1!Y3(2/
Rat.pow_pos 1 k4$tN$h1$eo1$h1$gG(2$cY1#2$qW1$h1$gG$cY1$r5(4$eg2#0#1(8/
Rat.smul_one_eq_cast 1 q4!j4/
Rat.sub_def 9 p9$pg3.b9.z8(2/l5!_9/h2$Zm5.b9.e9.i9!p9!u9!WA!cA!p9!u9(9/k6$ua5.z8.b3.eH(3/X1.zQ/D&\
sg9.~3.~8.rH.g8!WO.j8.Z9.y3!YP(9/q1&cH.Y9.z8.i3!zQ.b3(5/0&bH.Y9.z8.b3.i3!ZR(5/1$ha2.sH.m8!kP.vH.k\
3!aR!_H(7/
Rat.sub_eq_add_neg 1 k4$dW4#1#0(2/
Rat.zero_add 1 i5!Z5/
Rat.zero_iff_num_zero 1 f2$i3.D.P$xYB#0(1(3/
Rat.zero_mul 2 _3!q2/R!n4/
Rat.zero_ne_one 2 f3$Y1.w1.s2!a3$za4(4/1$hu2$h1.F.A!g3(4/
Rat.zpow_neg 1 r4$uxC$h1$sO$h1$_L$h1$eW4(2(2#1#0(4/
Rat.zpow_nonneg 1 _A$vxC$h1$z9$h1$pA$h1$b2$h1$c5(2(2(2$cY1$oU$h1$zD$h1$gG(2$cY1$pU$h1$aY1$h1$zD$h\
1$gG(2(2$u2$h1$zD$h1$gG(2(2$q5$qW1$h1$gG$cY1$r5(4(5(4#2$eg2#0#1(8/
Rat.zpow_pos 1 o2$dm5#4#1#2(3/
Real.HolderConjugate.conjugate_eq 9 lA&z5#2$G$0$P.h1(3(2/t5!cG/v4&1.t1(1/e1&rv5/t1!yN/T&1.r1(1/z1\
$fB/kC&nR$G$0$P.u6(3(1/v1&qv5$G$0$t4$0$l5$0$m5$0$d6$0$z9$0$pA$0.w5(2(2(2(2(2(2.fe1(3#1.bf1$G$0$t4\
$0$l5$0$m5$0$d6$0$z9$0$pA$0.w5(2(2(2(2(2(2.s1(3!_e1#2$G$0$P.h1(3!kd1(8/
Real.HolderConjugate.inv_add_inv_ennreal 2 p4$tg3#2#1.m1#0(4/i1$ch2.r2.s3!v5!_5(4/
Real.HolderConjugate.inv_add_inv_eq_one 1 s2&pe8,X2F,X2E!m2(3/
Real.HolderConjugate.mul_eq_add 1 r5&~o8#2#1!q5(3/
Real.HolderConjugate.sub_one_mul_conj 1 n4&k~8#1#2!d4(3/
Real.HolderConjugate.sub_one_pos 1 _4&we2#2!z4(2/
Real.HolderTriple.inv_lt_inv 1 y4&og3.V$G$0$t4$0$l5$0$m5$0$d6$0$z9$0$pA$0$b2$0$7(2(2(2(2(2(2(2#2(\
3.k1!x4!o4(5/
Real.HolderTriple.one_div_pos 1 ~3&vu1$G$0$P#3(3$Y1$V$0.H.m1$G$0$t4$0.k2(2#3(3(4.t2$p5$0.g1$e1.s3\
#3(5!_3(4(2/
Real.HolderTriple.pos' 1 h6&sa1$G$0.~1#3(3!t5$G$0.~1#2(3.a6!g6!X6(6/
Real.HolderTriple.symm 1 Y2&jX7.Y1.a1,a1F!u1(4/
Real.abs_exp_sub_one_sub_id_le 4 q7&pH.s4#0.o4!e7(4/h3&m~8.i9.xA._7.z7(4/t2&n~8._7.cC!rC.i9.xB!mD\
.z7.oB!tD(9/f3&l~8.f8.h8!XH.pB.a9!xD.m8!hE.v3!dF.m9!XB!vD(D/
Real.abs_le_sqrt 1 s2&p8.p1.h1!j2.k1!r2(5/
Real.abs_rpow_le_abs_rpow 5 n3&mS.z1.X2!e3(3/s5&uJ#2#0(2/m4&fs9.WB.r5!tC.YB!tD$Zi1$0$t8$W5.W5$bY2\
$0$x2$v4$vV(4.r5(6(6/0&i9.z5.WB$Y6$0$t8$W5.x5(4!vB.r5!vD(6/1&~2.b4.v6!g9.z5!xD(5/
Real.abs_rpow_le_exp_log_mul 6 h7&Zp8#2#0.Y3(3/L&XZA$jA.e2(1$oP.t4!W6.b3!o7.W3!z5(8/l1#0/U&WU$a1$\
0$0$0.J.e2#2(6!o9.W3!u8.b3$qh1.a3(1(6/c2$hg2#2#0(2/W1&_6.o2.aB!vC.t2!tD(5/
Real.abs_rpow_of_nonneg 2 i4$dc4$0.g2.l2#3$Xj1$0$x2$v4$vV(4#1(6/Q$dc4$0.g2.l2.l1$Xj1$0$x2$v4$vV(4\
#0(6/
Real.add_one_le_exp 1 w3&jz2.f2$oP(2/
Real.add_one_lt_exp 4 gP&qg3#3#0.g3;aPF(4/g4&rg3#3#0(2/j4&sg3#4(1/s4&uJ#4#2(2/
Real.arcsin._proof_2 1 l1&jH/
Real.arcsin_eq_of_sin_eq 1 Y3$xWA#3#0(2/
Real.arcsin_neg 5 m7&Xa7#1#0(2/9&Wa7.k1$h8!x3.i1!n7(5/l2&Ya7.b8$h8!z8.p3!aA(5/o1&r7.nA.rA!ZB#2!tB\
(5/a1$Y7.ZC.cC&Za7.b8$h8!hC(3&aa7$h8.b8!WD(3(4/
Real.arcsin_neg_one 2 o3&jm7.Y2$yg3._1!u2(4/z1&sv5$h8$gn2(2/
Real.arcsin_of_le_neg_one 2 v4&jH/g4&kH.q6$h8$vWA(3/
Real.arcsin_of_one_le 2 r4&jH/z3&u5.h6$h8$wWA(3/
Real.arcsin_one 1 t3&sv5$h8$gn2(2/
Real.arcsin_projIcc 2 Z3&jH/j8&1.b8(1/
Real.arcsin_sin' 1 s3&P.m2.b2!l3(3/
Real.arctan_inv_of_pos 3 vC&ZZA$h8$Zd1.k2!YA(4/e3&aZA.k2!XG$h8(3/m1&YZA.R.q2!oH$h8.k2!ZG(6/
Real.arctan_le_self 1 d3&hQ.X2$yWA(2/
Real.arctan_neg 2 a8&zv3#0(1/T&yv3.D$ZQ$E$0$0$0$r4$0$rA(2#0$G$0$P.x3(3(6(1!w8.B$ZQ$E$0$0$0$r4$0$r\
A(2.A$G$0$P.t4(3(6(1!z4$ZQ$w2$0$wB$E$0$0$0$r4$0$rA(2#0$G$0$P.f3(3(6(3(1!o8!l8(9/
Real.arctan_zero 1 c7&l5$G$0$P.Z3(3(1/
Real.cauSeq_converges 6 cI&W8#5#3(2/x8&h6#7(1/9&lH.bJ.nI#7!oL.uI.eJ!pK!eR(8/Y1&Y8#5#3.jD(3/r8&mH.\
jX1#7.nI!uX1.eW1.eJ!zW1!Wb1(8/k2&nH#5#3.jD(3/
Real.closedBall_eq_Icc 5 W9$gk3$0$v4.w1.z1#0(5/d3$cB.y6.Y8.y6$Y7,_7H,X8H&mI#3#1#2#0<0Q(4&bl1#1#3#\
2#0<1Q(4(4^.Y8$Y7,s6H,x6H&mI#3#2#1#0<0Q(4&cl1#1#3#2#0<1Q(4(4^(4/1$i5.X5.y6.W2!r7!fC(5/0!gC/1$i5.t\
1.m2.W2!r3!iC(5/
Real.comap_exp_nhdsGT_zero 1 f3!Y3/
Real.comap_exp_nhds_zero 1 u3!l3/
Real.commRing._proof_1 1 d6&_r4.p5.W3.Y3!_5.f4._2!Z5.t1!m4.v1!t5(B/
Real.commRing._proof_12 2 f5&ud6.x1$gw2.l4(3/F&td6.x1$gw2.v1.l4!r4!f5(6/
Real.commRing._proof_13 1 m5&sr6.x1$gw2.v1.k4!r4!W5(6/
Real.commRing._proof_14 1 W7&ba7.X6.e3.g3!q6.Z6.j3!t6.X2.b4!h4.Z2!e6!w4(D/
Real.commRing._proof_15 1 j7&km7.k6.g3.i3!W7.m6.l3!a7.Z2.e4!l4.b2!r6!d5(D/
Real.commRing._proof_17 1 l6$zm5.V.u3#0(3/
Real.commRing._proof_2 1 m5&qe8.a3$gw2.v1.x1!h3(5/
Real.commRing._proof_24 1 g8$zm5.V.e4#0(3/
Real.commRing._proof_3 1 f5&pY2.b3$gw2.v1.x1!h3(5/
Real.commRing._proof_6 1 _4&tg3.r1.j2.h2!m4.p1!c4(6/
Real.commRing._proof_7 1 h6&_v3.t1.j4.c3!q4.v1.Y3.t5!x5.a3!Z6!g5(B/
Real.commRing._proof_8 2 h4&df4.a3$zWA.x1(3/d1&cf4.v1.a3.x1!h3!h4(5/
Real.commRing._proof_9 1 i5&~r4.v1.x1.b3!h3!a4(5/
Real.continuousAt_const_rpow 1 p8$Y1.z3$i7$0#2.D(3$cr2#2(1#0(4/
Real.continuousAt_rpow_of_ne 7 f4$jI$0$4.b1.K#0(5/Y5$gl3$0$0.~2.~2#3(5/0$kn4$0.~2$rA!Y7.3.X3.b8.n\
3#3$jn4$0$0$0.~2.~2.~2$l4#3!r8(9!i9(B/y1$gl3$0$0.~2.~2#3(5/4$Y1.t3.g5!Y6!kB(4/M!bC/C$kn4$0.~2$rA!\
Y7.3.X3.b8.n3#3$jn4$0$0$0.~2.~2.~2$l4#3!lC(9!i9(B/
Real.continuousAt_rpow_of_pos 3 gC$xaB$0.3.g8.uA.w9(5/0!gC/c1$Y1.v8.y9!lA!nD(4/
Real.continuousOn_log 1 k6$hg2.Z2!j6(2/
Real.continuousOn_tan_Ioo 14 oA!nA/l7&W8$h8$Zd1(2/d2$mo3$0$W5.gE!lJ(4/X2&y8/T&p~8$h8$Zd1.sA!fN(4/\
2&o~8#6.sA$h8#1!gN(5/I!~N/n3!nR/k3&r~8#2#0(2/g5$iH/s8&t~8.li1.vf1(2/y2&u~8#3#0.bi1!yl1(4/4&s~8.jC\
!Xm1(2/5&q~8#6.sA$h8#1!dm1(5/
Real.continuous_arctan 1 ~5$ly6$0.t1$0.W2.b2.W2.d3.h3!m3$bt9$0.t1$v4$oZ4$0$v4.s1(3.W2.b2$mR$sqC$0\
.W2$4$mR.o1$flA$0.s5.m1.l1(4(6.c3(9(A/
Real.continuous_mul_log 7 W2!~1/k2$gwB$0.B#1(3/g1!v5/qI&8/y8&an2.e5(1/0$_J$0$0,x7H^.a5.c6.tO!iX1(\
6/1$_J.x7.x7$S^.iJ.d6.uO!kX1(6/
Real.continuous_negMulLog 1 p2$yU$0.B.h2$ca1(4/
Real.cos_add 3 _5$xK$3$tP.f5.k2.h5.n2!w5!z5(8/P$xK$3$tP.Z6.r2.b6.t2!q6!t6(8/9&pX5.q4.f5.h5!n5.W4.\
k2.n2.r2.t2!k4.s4.Z6.b6!g6.r1.m3!q3.t1!y4!g4!u6!_5(M/
Real.cos_antiperiodic 2 r7&vd6.I.O.m3.q3.s3!z3!z6!t5(8/7$r3.Q!r7(2/
Real.cos_arcsin 13 z9&Zd1.s3(1/f1&ur6.f4!cB(2/s1&ef4.f4.s3#0(3/0$Y1._7.w7!eB!_C(4/Z1&tr6.p5.s3!e6\
.j4.x3!YE!WD(7/a3&vr6#2#0(2/ha1&xr6#3#2#1(3/5&wr6#2;qr1F(2/6&uH.oF$s_1.jE!xr1(4/g1&yr6#1#0(2/oP&_\
r6#2#1(2/5&zr6#1#0;~m2F(3/6&tH.oF$s_1.gs1!zt1.o2!cn2(6/
Real.cos_arcsin_nonneg 1 f2$ZXA.4$uWA#0(1(2/
Real.cos_bound 2 YD&pH.l3#0.v6!yC(4/2&oH.l3.v6!yA.gB!ZD.a3.z7!X8.lB!cC!ZA(B/
Real.cos_eq_zero_iff 7 kC&ua1._8$fR$3%2$cX1.m2(4.Y9.fC.u2.a3(6/_1!rD/dD&va1._8.u2.nG!aI.Y9.tF!jJ.\
a3.ZF!nR$G$3$yB._8(3(B/r1&wa1.j8$h8(2/Z3&ya1.kU!dW1.n8$fR$0%2$p2.m2(4.y4$h8$G$0$P.n8(3(7/g3&za1.n\
8.y4.jX1!oY1.kU.WU!pZ1$h8$G$0$P.n8(3(9/Z1&wa1.WU$h8(2/
Real.cos_lt_cos_of_nonneg_of_le_pi 4 rh1&tv5#3$h8#1(3/m9&uv5#4#2$h8(3/~6&vv5#4#3#0$h8(4/2&ni5.v3.\
X1!d4.s2.U!o3!dy1(7/
Real.cos_neg_of_pi_div_two_lt_of_lt 2 hs1$Y7.z5.W6&re8#2$h8#0(3&se8$h8#2#1(3(4/7&pa7.b5.y2!ns1!is\
1(4/
Real.cos_nonneg_of_mem_Icc 3 tc1&Xp8$h8#1;kc1F(3/_8&Wp8#1$h8;jl1F(3/1$lYA.l2!tc1!sl1(3/
Real.cos_one_le 3 yA&bB.u2!kA(2/xC$k6$F$0$Y6$0.t7$W5.U(4.U(3$F$0$Y6$0.t7$W5.U(4$w2$0$jB$0$Z8$0$a8\
$0$kP$0$W5(2(2(2(2.U(3(3$~1$0.x7.t5.g6(4$Yi1$0$W5$4.U(4$F$0$Y6$0.t7$W5.U(4.U(3&w~8,u2H#0(2^$F$0$Y\
6$0.t7$W5.U(4$w2$0$jB$0$Z8$0$a8$0$kP$0$W5(2(2(2(2.U(3(3&x~8,u2H#0(2^(6/0&v~8.V$Y6$0.t7.xI.t9(4!~A\
!uN(4/
Real.cos_pi 3 f5&Yw5$h8(1/k9&hs9.u7$s_1(2/0&gs9.W6.a9!j8!uE(4/
Real.cos_pi_div_three 10 jI&ge1$h8(1/e2$hsC/bt2&jZA.Y4$gm5(2/zJ&bZA.Y4$gm5.W4#0.z2!rk3(6/wK&cZA.z\
2;wl4F(2/a9&dZA$h8$Zd1(2/g7&eZA$h8$Zd1(2/c4&hZA.z2.Y4(2/Y2&iZA.Y4.z2#1#2(4/x5$~e1$0$e1.z2.eW4&fZA\
.z2#1(2&gZA.z2!rh5(2(6/
Real.cos_pi_div_two 1 y6&no1.e3(1/
Real.cos_pos_of_le_one 3 vB$to1$0$~G$4$6#1(5/yE&mz2$Y6$0$t8$W5$d1$0$0$0.pP.r5.sP(6(4.f4!qQ.r5#1$z\
V$0$W5$4.r8$d1$0$0$0.pP.r5.sP(6(5(6/1&lz2.f4!xB#1!uH.r5!sQ(6/
Real.cos_pos_of_mem_Ioo 3 tc1&vg3$h8#1;kc1F(3/_8&ug3#1$h8;jl1F(3/1$oYA.l2!tc1!sl1(3/
Real.cos_sq 4 u7&po1.m6.b7!r7(3/z1&Ww3.~2(1/r1&Xw3.hA.yA!~A.z4!eB(5/9&~v3.b7.z4!x7.f3.m6!t6!u7.W9\
$t1$G$0$P.n2(3(1.w8!x9.h3!t9!kB(E/
Real.cos_sq' 1 X5&ef4.r1.N!d3(3/
Real.cos_sq_arctan 1 e6&Ws4$G$0$iL$0$pW1$0$z9$0$pA$0$b2$0$7(2(2(2(2(2.a4(3.P!i5.o5!c6(5/
Real.cos_sq_le_one 1 _4&qX5.u1.P!u2(3/
Real.cos_sub_pi_div_two 2 b9&vW1.o3.u8!z8$yg3._1(5/y1&wd6.x1.X3.k7._1.s8!z4!u7!b9(8/
Real.cos_three_mul 2 cA&~r6$gq3$E$3$3$3.o4.t5.j5(6(1.k5!j7.W3.u6!y6!g7.Y3.p7.r7!x7!z9!k9(D/0$x1.Z\
3.x2!x3!cA(4/
Real.cos_two_mul 1 m8&ca7$gq3$E$3$3$3.l3.u3.g4(6(1.h4!c6.w2.n5!r5!Z6.y2!f8(9/
Real.cos_two_neg 3 W7&mm7/z1&nm7.h5$aXA$bXA(3/wA&lm7.v5.h5!a7.r1!X7!_8(6/
Real.cosh_abs 2 t4&b7$dXA$w2$0$wB#2(3(1._1!j4.y1!g4(5/N&P.y1._1!f5(3/
Real.cosh_eq 4 ~F&ve8.h5.Z7(2/L&eI.XE.i5.a7!kG(4/3&ue8.nB.x8!ZC.i5.a7!tG(6/5&te8.G.d4!b5.S.i5!Y6.\
Z1.f6!v6!xG(A/
Real.cosh_le_cosh 2 W3$Yd1#1(1/1$Yd1#0(1/
Real.cosh_pos 1 m6&is9.d6.Q.X1!k6!W6!Y6(6/
Real.denselyNormedField._proof_3 1 h4!g4/
Real.deriv_tan_sub_id 3 l4$jM/w1&nz2$G$0$P.~2(3(1/o3&oz2$G$0$P.~2(3(1/
Real.div_rpow 3 q7&jS.p5#5$zK$0.f4#5(3#3(4/4$zXA#4.l4#0#2;q7E(5/P&uo1.p1$a1$0$0$0.S$G$0$P#3(3#0(6\
.i2!d8$a1$0$0$0.S$E$0$0$0.b2#4$G$0$P#3(3(6#0(6!v7(6/
Real.enorm_abs 1 k2!b2/
Real.enorm_eq_ofReal_abs 2 m2$to1$0$~G$4$6#0(5/M$x6$d2.Z1.M!W3(4/
Real.enorm_of_nonneg 1 Y4$fXA#1#0(2/
Real.eq_one_of_pos_of_log_eq_zero 2 h3&8/G&se1.p3$yW1.m3#0(4/
Real.eulerMascheroniConstant_lt_eulerMascheroniSeq' 1 v1$WD$1$t9$1$YD(2(2/
Real.eulerMascheroniSeq_lt_eulerMascheroniConstant 1 W2$WD$1$t9$1$YD(2(2/
Real.eulerMascheroniSeq_lt_eulerMascheroniSeq' 6 t8&xg3.X5.YW1(2/A&wg3.o4.h5!y8(3/d4$ei1$0.jB.mB.\
l3._A!nC(6/y3$pE$0$g1$e1$v5$fB#1(6/YG&fW2.tA(1/2&yg3.zA.wA!hX1.rA(4/
Real.exists_cos_eq_zero 1 d5&fO/
Real.exists_isLUB 9 zD&ff4.dA#3.gA#0.lD!xD.r8.bC(8/bN&gf4#2.xM.aV#0.vU$_5$0.fM.j6$mA$0$v4.j6$m1$0\
%0$i2$0$WI(2(3&5.j6!fP(2(5(4(6/X9&if4$G$h1$re1#7(3.ph1#1.Zk1(4/I&if4$G$h1$re1#8(3.dk1#1.sk1(4/nD&\
jf4.us1#3#0$G$0.vh2.zs1(3.ws1!by1.sn1$G$0.vh2.Yr1(3!bs1!gs1.qn1.zp1(C/W9&kf4$n8$h1$mg3#8.~d1(1(3$\
G$h1$re1$X1$h1$lq1.~d1(3(3$n8$h1$mg3#8#1(1(3$G$h1$re1.oe1(3#4!fb2(6/_4&kD#5#7#4(3/Y2&_3$G$0$P$d1$\
0$0$0.~P#9#7(6(3.hh2#0.hi2(4/u2&lf4#A.vU.ti2!al2#8!tk2(6/
Real.exists_natCast_add_one_lt_pow_of_one_lt 31 XG$iH/2$pE$0$g1$e1$v5$fB.k8(6/g8$iH/H&i5.sM.~M.XN\
$wl5$0$u_1.lO.YL.XL(5(4/0&Zs4.XN.l8!bO.q8.~M!oO.sM!XP!dO(9/R!jP/e4&bs4.ZT.eQ.kT$jX8$h1.fK.dQ.xR(4\
(4/d1!eU/S!hW1/D!iW1/j1!dY1/g3!ob1/x1!dd1/2&ds4.eQ$G$h1$re1.XL(3#1!fc1!nd1(5/4&as4#1.XL.eQ!wQ!sd1\
(5/3&Ys4.q8#0.sN$G$0$P.l8(3$_5$0.dC.l8$mA$0$v4.l8.Xx1&5.l8!cG(2(5(4$Y1$V$0.bE.~n1$G$0$t4$0$l5$0$m\
5$0$d6$0.dC(2(2(2(2.l8(3(4$V$0.bE.~n1.l8(4$p5$0.dC$e1.Xy1.l8(5&5.l8!cG(2(4!ud1(7/1&Xs4#4$G$0$P.l8\
(3!v8.q8!xd1(5/y5&fs4.pL.iM.ig1(3/l5$Y1$i7$0.io1.wE(3$i7$1#3.T(3$eT$0.qE!XG#3(4!Zp1(4/4&js4$G$0$P\
.mg1(3.mg1!hp1(3/f1&tb1/b1&ks4/o2.Ys1$j8,TH&fk4#4#0#2(3(2^/u1&ls4/l2$pE$0$g1$e1$v5$fB#3(6/2$bc9$0\
.bC$4$6#3$bN#3#1(2(6/4&is4$G$0$P.mg1(3.mg1!Wz1(3/Y1&Yj1$G$0$P.mg1(3.mg1$zK$0.dC.mg1(3$cA$0$g1$e1$\
v5#3(5(4/o4&gs4$G$0$P.mg1(3!_y1(2/Z2$F$1.zf1.ts1(3$j8,TH&hs4#4#0#2(3(2^/1&es4$a1$0$1$0.v2$M$0$0$0\
.e1$E$0$0$0.ph1.D$G$0$P.mg1(3(6.D(6.n_1(6$a1$0$1$0.v2$M$0$0$0.e1$E$0$0$0.ph1.D$G$0$P.mg1(3(6.D(6.\
zf1(6!bY2.ig1$a1$0$1$0$_C$0$1$mD$0$kD$0$_j1$0$g1(2(2(2(3$X1$0.ek1.jf1(3.ah1(6!rl1.tg1!_a2$a1$0$1$\
0.v2$M$0$0$0.e1$E$0$0$0.ph1$E$0$0$0.ph1.D$G$0$P.mg1(3(6.mg1(6.D(6.ah1(6$a1$0$1$0.v2$a1$0$1$0.v2$M\
$0$0$0.e1$E$0$0$0.ph1.D$G$0$P.mg1(3(6.D(6#3(6.ah1(6!g_1!iw1$qo1$0$d7$M$0$0$0.e1$E$0$0$0.ph1.D$G$0\
$P.mg1(3(6.D(6#3.ah1(5(D/
Real.expOrderIso._proof_2 1 d5!c5/
Real.expOrderIso._proof_3 1 u1$im5#0(1/
Real.expOrderIso._proof_5 1 m4$im5#0(1/
Real.exp_add 2 w5&Zp8.n2!v5.l2(3/N&Yp8.W3.Y1.c1.l2.n2!d4!w5.Y2!Z4(9/
Real.exp_bound 4 w4&pH.n1#2.j1!j4(4/vP&S.g9.Z7!lU(3/f2&qt5.b7.i9!tU.f7.p9(5/8&y~8.e9.i9.f7.p9!cX1\
$s8$3$YE$t1$d1$0$0$0.Z5.d5$w1$1$0$x2.l5$1$E$0$0$0,X7H$a1$0$1$0,h6H#5#0(6$G$0$P$X1$0$p2$YM#0(1(3(3\
(6^(5(6(1(3$Y6$0$t8$W5$d1$0$0$0.Z5.d5$w1$1$0$x2.l5$1$E$0$0$0,X7H$a1$0$1$0,h6H#5#0(6$G$0$P$X1$0$p2\
$YM#0(1(3(3(6^(5(6(4!oK!mK.b7!_W1(B/
Real.exp_bound' 6 k3$dc4$0$t8$W5#4.bC#3(6/N&pH#5#3.m3#0(4/p6&tg9$Y6$0$t8$W5$d1$0$0$0.k4.p7$w1$1$0\
$x2.r7$1$E$0$0$0,m6H$a1$0$1$0,s5H#8#0(6$G$0$P$X1$0$p2$YM#0(1(3(3(6^(5(6(4.W8.Z8$G$0$P.f8(3!uA.p7$\
w1$1$0$x2.r7$1$E$0$0$0,m6H$a1$0$1$0,s5H#8#0(6$G$0$P$X1$0$p2$YM#0(1(3(3(6^(5$YU$0$t8$W5$d1$0$0$0.k\
4.p7$w1$1$0$x2.r7$1$E$0$0$0,m6H$a1$0$1$0,s5H#8#0(6$G$0$P$X1$0$p2$YM#0(1(3(3(6^(5(6(4(8/m1&ug9.u9$\
w1$1$0$x2.w9$1$E$0$0$0,m6H$a1$0$1$0,s5H#9#0(6$G$0$P$X1$0$p2$YM#0(1(3(3(6^(5.nB.gA$G$0$P.mA(3#0(6/\
v5&wg9.ZF.WG.mH!uH!~H.xC$G$0$P.bD(3(7/4&vg9.iC$w1$1$0$x2.nC$1$E$0$0$0,m6H$a1$0$1$0,s5H#A#0(6$G$0$\
P$X1$0$p2$YM#0(1(3(3(6^(5.xC.ZF$G$0$P.bD(3#0.zC!bI(8/
Real.exp_bound_div_one_sub_of_interval' 6 g5&eg4/w3&zV#3#1(2/eA&ks9#4$G$0$P.pG(3!ZJ!gJ(4/d4$of4$0\
$rA$WI$v4.nA.e9.zF!lG!nN!rN(A/gy2&js9#4!YV.e9!sN(4/0$Y1$V$0.s9.e9$t2$0$0$0.ZB.P.l9(6(4$V$0.s9$E$0\
$0$0.kA.e9.l9(6.P(4$bf4$0.fA$e1!hC.e9.P.l9#0(8!Xq3(4/
Real.exp_half 4 q9&h6#0(1/7&oo1.Z6.l1!t6.o1!x9(5/1$Y1.t1$F$0.o1.j6(3$qYA.o1.l1!Z4!d4(4!y9(4/0&S.p\
1.l1!_9(3/
Real.exp_log 1 n2&b7.Y1#1!m2.O!~1(5/
Real.exp_log_eq_abs 1 n4$hg2#1#0(2/
Real.exp_lt_one_iff 1 W3!v2/
Real.exp_mul 1 z2&v7.W1.d1!Y2.I!y2(5/
Real.exp_ne_zero 2 r3$Y1.g1.i2!_2!q3(4/2!s3/
Real.exp_one_rpow 2 t3$Y1.j1$F$0.g1#0(3$Zo1.g1#0(2!m3(4/0&wV.h1.R!c2.T!t3(5/
Real.exp_pos 3 b3&8/f7&Yb1#1#0(2/3&XC.p4.s5!c6$Y1.t7.v7.v8&x4.r5!mA(2(4(4/
Real.exp_strictMono 3 nR$sWA.u1(1/1&yg9#2#1#0.F!g6.e3!nR(7/0&xg9.x1.e3.F!z3!pR(5/
Real.exp_sub 1 m5&k_1.I.W1$jA$w2$0$wB#0(3(1!v4.u1!X5(6/
Real.ext_cauchy_iff 1 W3$ae1.t1.y1!w2(3/
Real.finiteSpanningSetsInIooRat._proof_2 1 b8&Yw3#0.Y3!y7.i3!Z8(5/
Real.finiteSpanningSetsInIooRat._proof_3 4 xD&mf4.bB!qB.q7.o8!jB!vD(6/t5&pf4.bB!qB.q7.aA.jB(5/i2&\
of4.dM!eL.bM.lG!yL.kL!qL.tK!WL$vC$0.eI$M$h1$h1$h1.m8.qI.tI(6(3!fK.~D!qJ(D/N&qf4.dM!eL.bM.lG!yL.ZM\
.iM(7/
Real.geom_mean_le_arith_mean_weighted 4 ~E&W7.gA!_E.XA!bD(4/aP&tX5.j8#0.cV(3/K&sX5.cV.j8!ae1.Wd1!\
ne1(5/l3&rX5.Xg1.bg1#0$jA$rp7#8$0$x2#7.ng1(5(1.jK!sh1!nh1.q6!vf1.h6!mc1(B/
Real.hasDerivAt_arctan' 1 ~4$jM/
Real.hasDerivAt_sqrt 2 pJ$F$0$m1$0%2.iI(3$m1$0%0$i2$0.rH(2(3(3$ZF$0$v4,DH&kO#0(1(4^/e7&wv5.lM$G$0\
$P.nM(3!fQ(3/
Real.hasDerivAt_tan 1 mK$lw4$0.N$0$W7$Wh1$0$0$~9$xy3$0$W7(2$Wm1$0$~9(2(5$ka2.~5#1$jXA#1#0(2(9/
Real.hasMeasurablePow 2 s2$Y_2$0$0$WA$WA(4/B$Z_2$0$0$WA$WA(4/
Real.hasStrictDerivAt_arctan 3 b3$jM/p4$jM/r9$bS/
Real.hasStrictDerivAt_log 3 vk3&zg9.W7.u3$me4$0.uy2$YG$0$n7$0$m7$0$g7$0$~6(2(2(2(2#2(4(3/2$u_7$0.\
i1$0$YS.Y2.g2!l3$l4.l6!zw2.u3.y7!vk3#2#2$_6$0#2(2(G/g2&uJ#2#0(2/
Real.holderConjugate_iff 4 o4&c9#4#1(2/y1&qY2.d9.hE#1(3/u7&ss1#5.o9$_5$0.W7#5$mA$0$v4#5.b3#0(5(4#\
2$Y1$V$0.z2.c7.o9(4$V$0.z2.c7#5(4$p5$0.W7$e1.m8#5(5#0(4(5/E&rY2.d9.hE#1!eE(4/
Real.holderConjugate_iff_eq_conjExponent 2 qQ$F$0#3.XP(3$ZF$0$v4,XPH&en2#4#0#2(3(4^/z1$Y7.~1.p2&c\
n2#3#1(2&dn2$G$0$t4$0$l5$0$m5$0$d6$0$z9$0$pA$0.t3(2(2(2(2(2(2$E$0$0$0$r4$0$rA(2#3$G$0$P.o4(3(6(3#\
3.k2!x5.m2!r5$_5$0$z9$0$pA$0.t3(2(2#3!qQ(4(7(4/
Real.instCompleteSpace 1 uC$WD$1.x1(2/
Real.instConditionallyCompleteLinearOrder._proof_1 3 m3$iw2#2#0(2/o1$iw2.Y1#0(2/l1&uH.S!g4.Z1!i6(\
4/
Real.instConditionallyCompleteLinearOrder._proof_2 4 _4$iw2.k4#0(2/o3&_W1.a3!h8(2/X1$iw2.Y1#0(2/c\
1&zg3.r8!uA(2/
Real.instDistribLattice._proof_1 1 l4$Y1.v3.l3!Z4!k4(4/
Real.instDistribLattice._proof_2 1 k4$Y1.u3.k3!Y4!j4(4/
Real.instDistribLattice._proof_5 1 n4$Y1.x3.n3!b4!m4(4/
Real.instDistribLattice._proof_6 1 l4$Y1.v3.l3!Z4!k4(4/
Real.instField._proof_6 1 o5$fg2.v4.h3!n5(3/
Real.instField._proof_7 2 o9!g7/1!p9/
Real.instField._proof_8 2 y9!d7/1!z9/
Real.instIsDomain 1 W1$pf7$0$7(2/
Real.instIsOrderedAddMonoid 1 tI$c6$V$0$zE.tB.fB(4.lE!rI#1(4/
Real.instRCLike._proof_1 2 s3$fn2.e2.d2$xg3.e2(1$xg3.d2(1(4/8&J.e2!s3(2/
Real.instRCLike._proof_10 1 l4!c4/
Real.instRCLike._proof_2 1 n7&_V.f4.e5(2/
Real.instRCLike._proof_3 1 ~5&om7#1#0.n3!e5(4/
Real.instRCLike._proof_4 1 s5&qH._2.i3.n3!f5(4/
Real.instRCLike._proof_6 1 a4$rY6$0.h3.t2.L$~WA.t2(1(5/
Real.instRCLike._proof_7 1 _4&zy7.s1!o4(2/
Real.instRCLike._proof_9 1 a9&ap8.Y7.q3!p7.W1!i7.b4!t8(7/
Real.instStarOrderedRing 1 e6&sY2#3.v4#0(3/
Real.inv_rpow 1 f3&wV.n1.b1!l2.f1!X3(5/
Real.inv_sqrt_one_add_tan_sq 1 s5&ve2.n2.i2!t3._3.g2!o4!q5(7/
Real.isGLB_sInf 2 n6$x1.z2.c3!b4!m6(4/0!n6/
Real.isLUB_sSup 2 l1$iw2#2!e1(2/v3$mo1.Z2.h4!e1$0.y4.e5(6/
Real.isLittleO_pow_log_id_atTop 3 f8!e8/x3&rH$G$0$P.l9(3#0$zK$0$z9$0$pA$0$b2$0$7(2(2(2.l9(3$G$0$P\
#0(3$zK$0$z9$0$pA$0$b2$0$7(2(2(2#0(3$ZO$0$z9$0$pA$0$b2$0$7(2(2(2.l9(3$ZO$0$z9$0$pA$0$b2$0$7(2(2(2\
#0(3.a1(8/b1$iH/
Real.isPiSystem_Ioo_rat 1 hE$_J.N.N$S^.3.l1.z2!gE(6/
Real.isTopologicalBasis_Ioo_rat 2 _I$klB.D$h1,OF.pH$h1$V$h1$~l5#1#0(4$jT,DI,UI,X1I$ys1$0$v4,~2I$v\
C$0$ZN#1(3(4(4^^(5/q1$x1$V$0$zE.lG.i1(4.sJ$gYA#5#2(2!oK(4/
Real.le_exp_log 1 o6&kC#1#0.a1$qh1.Z1(1(4/
Real.le_log_iff_exp_le 1 b3$Y1$r1$~1$0$YK$0$W4$0$Z6$0$4(2(2(2#2.R(4$~1$0$YK$0$W4$0$Z6$0$4(2(2(2.V\
#1(4(2$r1$V$0$l2$0$W4$0$Z6$0$4(2(2(2.R#2(4$V$0$l2$0$W4$0$Z6$0$4(2(2(2#1.V(4(2$wp2$0$0$4$4#2.R.V#1\
(8$oXA#1#2#0(3(4/
Real.le_mk_of_forall_le 2 wF&qo1#3#1(2/tE&ro1#8.uS.YQ._J#0.uD!iS(7/
Real.le_sInf 1 c3&v~1.y2$kYA#4#2(4/
Real.le_sqrt_of_sq_le 1 i4&pz2#2#1#0(3/
Real.le_toNNReal_iff_coe_le 1 k2$_z5#2.X1(2/
Real.locallyFinite_volume 1 cA$et8$0.6.I.E$vbC$0.E$chC$0$sm5$nbC(3(3$hq8$0$cE$0$pf9$0$W7(2(2.E.6.\
I$_aC$0$W7$Wm1$0$~9(2$ts4$0$~9(2$WA$Yo1(6(6(6/
Real.log_abs 4 Z4&v7.d1.s3!w3.b1!l3(5/y3$Y1$i7$0.h6.m2(3.s7$cc4$0$W5$4!i3#1.v8(6#0(4/Z1&zb1.j4.a1\
!z5.i8!x8.h4!X8(7/0$x1.k4.e1!a5!a9(4/
Real.log_eq_zero 7 u6&uJ#2#0(2/S&0.x6#1.W7!n7(4/1&da7#2!s7(2/s1$WQ.Y8.d8&J#3#0(2(3/p1&J.t8$Zw1(2/\
a1&J.rB$yW1(2/X1&0.rB$yW1.nC!XD(4/
Real.log_finprod 2 jB!hB/2$c6.mA$og2#5.vA(2$hw7#5$0$Yw1#4(4#0(4/
Real.log_inv 4 c5&xv5.p4$Zw1.g1!t4.e1!b4(6/X6&P.y6.n8!XB(3/2&sH.m5.y7!h8.k5.pA!s7!fB(7/0$x1.n5.i1\
!d6!hB(4/
Real.log_le_log_iff 1 z3$Y1$r1$~1$0$YK$0$W4$0$Z6$0$4(2(2(2.P.S(4$~1$0$YK$0$W4$0$Z6$0$4(2(2(2#3#2(\
4(2$r1$V$0$l2$0$W4$0$Z6$0$4(2(2(2.S.P(4$V$0$l2$0$W4$0$Z6$0$4(2(2(2#2#3(4(2$wp2$0$0$4$4.P.S#3#2(8$\
pXA#2#3#0#1(4(4/
Real.log_le_self 2 d3&hQ.X2$Zw1(2/YJ&z~8.g1#2!f4(3/
Real.log_le_sub_one_of_pos 1 ~8&_g9.O.W4!z8#1!o8(5/
Real.log_list_prod 4 c8$ka4$0.Y8#3#2(4/v7$jl8$0#6#1#5#0(5/4$p4.q6#3#1!WG(2(2/b1&ls9.j8.l8.t8!bB.o\
8!ZH(6/
Real.log_lt_log 2 n3&so1#3#2#0.T!n2.V!i3(7/0$x1.W1.Q!w1!n3(4/
Real.log_lt_sub_one_of_pos 3 y4&8/3!~4/aO&fn2,p7F#3;~SF.q1;qSF(5/
Real.log_mul 1 s7&rz2.z1.k4.Z5!j7.t3!p5.r3!_4(8/
Real.log_neg_eq_log 1 t3&ve2.N.D!n1.u1.B!f2!r3(7/
Real.log_neg_iff 1 k3&8/
Real.log_nonneg 1 m2&x4#1#0(2/
Real.log_nonneg_iff 1 w4$Y1$r1.f2.X4(2$r1.r1.f4(2$wp2$0$0$4$4.D.Q.Z1#1(8!w3(4/
Real.log_nonpos_iff 1 v8$Y1$r1,z5F,_7F(2$r1,j5F,c8F(2$wp2$0$0$4$4.b2.D#1.s1(8$rXA#1#0(2(4/
Real.log_one 2 s2&8/N&_a1.S$oP.Q!t2(4/
Real.log_pos 1 t2&ue2#1#0(2/
Real.log_pos_iff 1 u7&8/
Real.log_pow 7 h6&pA.z1$_P$0.x4(2.~1(3/C&we8$l4$m1$0%1$uA$0$Yw1(2(3(1$yW1.x1!c4.z1.~1!h6(7/o5&ze8\
$a1$0$1$0.oG.bA.e9(6$a1$0$1$0.K.bA#3(6$kW1$0$d7.bA#3(4(3/X2&ye8.a9$Zw1.i9.ZD(4/9&xe8.a9$Zw1.i9.ZD\
!jE.g9!iC(7/r7&~e8.w7.Y9.vD,XEF.eE.y7(6/1&_e8.qI.Y9.y7#1.kF!cI.w7!jM(8/
Real.log_prod 1 ~D$p4.n6#2#1#0(2(2/
Real.log_sqrt 2 bA!aA/1&~g9.O.c1!bA(3/
Real.log_zpow 1 jG&kZA.c8.vA!wC.m1(4/
Real.logb_div 1 n5&gn2$l4$E$0$0$0$r4$0$rA(2#3$G$0$P#2(3(6(1$G$0$P.w1(3.z1.X2!l3(5/
Real.logb_le_logb 1 t7$Y1$r1$~1$0$YK$0$W4$0$Z6$0$4(2(2(2.a1.d1(4$~1$0$YK$0$W4$0$Z6$0$4(2(2(2#4#3(\
4(2$r1$V$0$l2$0$W4$0$Z6$0$4(2(2(2.d1.a1(4$V$0$l2$0$W4$0$Z6$0$4(2(2(2#3#4(4(2$wp2$0$0$4$4.a1.d1#4#\
3(8$uXA#5#3#4#2#0#1(6(4/
Real.logb_le_logb_of_le 1 wJ&Wk2#4#1#3#0(4/
Real.logb_mul 1 z5&zu3.X2$G$0$P.Z2(3.c2.g2!u3(5/
Real.logb_neg_iff 1 t3&8/
Real.logb_nonneg 1 x2&x4#2#0(2/
Real.logb_nonneg_iff 1 W5$Y1$r1.j2.d4(2$r1.v1.l4(2$wp2$0$0$4$4.N.b1.D#2(8!W4(4/
Real.logb_pow 1 Z6&ea7._1.h1.X3!o4.j1$G$0$P.W2(3!t3(7/
Real.lt_log_iff_exp_lt 1 X3$mt1$0$0$4$4.N#2#1.R$oW4#1#2#0(3(9/
Real.lt_sInf_add_pos 1 s3&xU#1#0.q3(3/
Real.lt_sqrt 1 u5$mt1$0$0$4$4.Q#2#1.r1$vm5#1#2#0(3(9/
Real.lt_tan 11 Z4$vF/a2&W8$h8$Zd1(2/a3&bp8$h8#2(2/w1&cp8$h8$Zd1(2/mF$jW1$0.jH.sN.mG!aO!uQ(6/Y7&ep\
8.xQ#0$G$0.fX1.xQ(3._Q$hk1$0._W1.xQ.iH(4$_5$0.v4.xQ!iW1(4(6/1!zX1/0&dp8.dG,vRF!nI!_X1(4/e2$Yn2$0.\
t3$rA.X9.~3(5/X1$Y1.wa1.qa1!ab1#6(4/u2&fp8.sc1$zYA.dc1#D!Ye1(5/
Real.map_exp_atBot 1 _9!s9/
Real.map_exp_atTop 1 r7!k7/
Real.map_linearMap_volume_pi_eq_smul_volume_pi 1 tE&S.hC.yB!mE(3/
Real.map_sqrt_atTop 1 i5!Z5/
Real.map_toNNReal_atTop 1 x2!q2/
Real.map_volume_mul_left 4 g8!f8/r1$to1$0$~G$4$6.b3(5/p6!pG/3!qG/
Real.measurable_arcsin 1 R$Wd2$0$0.A.A$ZQ$XXA(6/
Real.measurable_exp 1 R$Wd2$0$0.A.A$jA$YXA(6/
Real.mk_le 1 t4$i3.Z1.j1!l4(3/
Real.mk_le_of_forall_le 2 g9&~~8.Y9#5!d9.e7!q8(5/5&_~8.p5.v2!f6#3!k9(5/
Real.mk_pos 1 z6$i5.f2.q3.n1!e4!y6(5/
Real.mul_add_one_le_add_one_pow 5 y7&Zw3$a1$0$1$0.y2.w4#2(6!k7.e4!f7.W4(5/b3&aw3#1.r8!jA(3/qA&cw3\
/K&dw3#1#0(2/Z2&bw3#1.m3.u3!tM.eC!sN._B!XG.pC!mI!qM(B/
Real.mul_rpow 19 pB&Yk3.g9.bA!eB!lB.e8(5/s1&wX5.hC!qC.e8!nC.g9!pB(6/Q&bx4.bA.f9!XE.g9!eB.e8(6/k1&\
v8.c9#5!kF(3/a3&yX5$jA.D(1$oP.f9!rF.e8.yF!rI!tI(8/6&xX5.g9.e8.f9!bE!vI(5/2&vX5.z7.t6!YJ.r6!l8(5/0\
&uX5.n6!h7.r6.t6!ZJ(5/j2#0/U&rf4.n6!rJ.r6.t6!mM(5/2&XK.d5.X5!X6.e3.g3!pM(6/j3#0/1$yz2$0.s3#5#4!YQ\
(5/4$Yi2$0.s3#5#4!YQ(5/c1$ws1.rN.tN#3(3/n2&zX5.e3.rR!cT.g3.tR!yT(6/0&gQ.rQ.rR.tR!cS.e3.g3!YU(7/2&\
XK.d5.c5!bN.e3.g3!bU(6/2&XK.i1.r2!g4.l1.o1!eU(6/
Real.negMulLog_nonneg 1 y3&fa7#2.i1!x3.U!a3(5/
Real.negMulLog_one 1 v2&pm7.e2$yW1(2/
Real.negMulLog_zero 1 o3&m9.X2(1/
Real.nnabs._proof_3 1 w4&Wh9$Y6$0.y3.Z4$E$0$0$0.q3#1#0(6(4.b4.d4!v4!i2(5/
Real.nnnorm_abs 1 g4!X4/
Real.norm_natCast 1 X1$qY2$0$~G$t8$v5#0(5/
Real.ofCauchy_div 2 _4$fg2.v1.d3!z4(3/e2!_6/
Real.one_half_lt_eulerMascheroniSeq_six 31 gK!dK/7$fcC$h1$sO$h1$_L$h1$eW4(2(2.qG.aB$kWA.qG(1(5/A&\
ia7.rG!oK(2/Y1$sz2$h1$or2$h1$fG(2.sF(3/f4$sz2$h1$or2$h1$fG(2.qE(3/n3$sz2$h1$or2$h1$fG(2.jD(3/a4$s\
z2$h1$or2$h1$fG(2.YC(3/X4$sz2$h1$or2$h1$fG(2.kA(3/u2&ha7.y9.bA.lA!qA.mE.oE.rE!vE.WC.ZC!dC.kD!oD.q\
F$G$h1.XI.sF(3!xF!WM!Zc1!XY1!yT!gQ!_K(M/M$tQ/3&rA$vC$0.Z8$t2$h1$h1$h1$f6$h1$ZWA(2.g8.l8(6(3.h8$G$\
0$P.m8(3!sf1.d3!ze1(6/d2$tQ/n2&ja7.r3$fR$0%6$p2$Wu2.t2$zp1.xB(1(2(4(2/W2!pk1/c2!om1/0&ga7.C.d3.~3\
!r4.y2!vo1(6/y7&na7/fF$vt4/t5!tl2/4!yl2/d2!ao2/o6&4$dl2%d1%4(2(1/H&4$dl2%K%4(2(1/f2&4$dl2%d1%5(2(\
1/9&4$dl2%K%5(2(1/k2&4$dl2%d1%6(2(1/C&4$dl2%K%6(2(1/y2&ma7/2&la7$w1$1$0$x2.nX2$1$E$0$0$0$r4$0$rA(\
2$a1$0$1$0,vx1H,zt1H#0(6$G$0$P$X1$0$p2$YM#0(1(3(3(6^(5$w1$1$0$x2.rX2$1$E$0$0$0$r4$0$rA(2$a1$0$1$0\
,vx1H,zt1H#0(6$G$0$P$X1$0$p2$YM#0(1(3(3(6^(5$G$0$P.Zz1(3!yX2$w1$1$0$x2.ry1$1$E$0$0$0$r4$0$rA(2$a1\
$0$1$0,vx1H,zt1H#0(6$G$0$P$X1$0$p2$YM#0(1(3(3(6^(5$G$0$P.yy1(3!ZY2$w1$1$0$x2.f~1$1$E$0$0$0$r4$0$r\
A(2$a1$0$1$0,vx1H,zt1H#0(6$G$0$P$X1$0$p2$YM#0(1(3(3(6^(5$w1$1$0$x2.j~1$1$E$0$0$0$r4$0$rA(2$a1$0$1\
$0,vx1H,zt1H#0(6$G$0$P$X1$0$p2$YM#0(1(3(3(6^(5$G$0$P.~z1(3!q~1$w1$1$0$x2.jW2$1$E$0$0$0$r4$0$rA(2$\
a1$0$1$0,vx1H,zt1H#0(6$G$0$P$X1$0$p2$YM#0(1(3(3(6^(5$w1$1$0$x2.nW2$1$E$0$0$0$r4$0$rA(2$a1$0$1$0,v\
x1H,zt1H#0(6$G$0$P$X1$0$p2$YM#0(1(3(3(6^(5$G$0$P.nz1(3!uW2$G$0$P.uz1(3!cW2$G$0$P.gz1(3!gX2$w1$1$0\
$x2.p_1$1$E$0$0$0$r4$0$rA(2$a1$0$1$0,vx1H,zt1H#0(6$G$0$P$X1$0$p2$YM#0(1(3(3(6^(5$G$0$P.c_1(3!Y~1.\
sv1!wX3!dW3(P/0$Y1._t1.tv1!uw1!xX3(4/2&ka7.C.y2#0!yX3(4/
Real.one_le_exp 1 fM&qm7#1#0.V;ZMF(4/
Real.one_le_pi_div_two 1 _7&yv5$h8.h3$rm5!y7(4/
Real.one_le_rpow 2 b4&rf1/3&qd1.i1!f2.e1!e4(4/
Real.one_le_sqrt 1 t3&8/
Real.one_lt_cosh 1 r4$i3.r1.u1!j4(3/
Real.one_lt_exp_iff 1 W3!v2/
Real.one_lt_rpow 1 z2&Xh9.i1!f2.e1!y2(4/
Real.one_sub_inv_le_log_of_pos 1 Z9&lZA$l4.i1(1.m1!j6.i1!X9(5/
Real.one_sub_sq_div_two_le_cos 1 a9&to1.f4$hm5(2/
Real.one_sub_sq_div_two_lt_cos 3 x5&y8/vk2&ub1#3(1/lI&tY2,of2F#2#0.k6;sq2F(5/
Real.partialOrder._proof_1 1 d2!c2/
Real.pi_div_two_le_two 1 Z8&xd6$h8.h3$rm5!X8(4/
Real.pi_div_two_pos 1 h1&W8$h8$Zd1(2/
Real.pi_le_four 1 tA&oa7$h8$dYA(2/
Real.pi_pos 1 _2&yp4$h8$jw2(2/
Real.pow_rpow_inv_natCast 1 t2$sG/
Real.pseudoMetricSpace._proof_1 2 _3&0$Y6$0$t8$W5.W2(4!z3.M!l3(4/7$r3.X1!_3(2/
Real.pseudoMetricSpace._proof_2 1 x1&L.M$Zi1$0$t8$W5$Xj1$0$x2$v4$vV(4$bY2$0$x2$v4$vV(4.L(6(2/
Real.pseudoMetricSpace._proof_5 1 s1&L.O$Zi1$0$t8$W5$Xj1$0$x2$v4$vV(4$bY2$0$x2$v4$vV(4.N(6(2/
Real.quadratic_le_exp_of_nonneg 2 hl1$~e1$0$e1.Xc1.rG&wY2.W6$G$0$P.d6(3$_5$0.fG.d6$mA$0$v4.d6.D&v\
B.W6$cA$0$g1$e1$v5.d3(5(2(5(4$G$0$P.l6(3$_5$0.fG.l6$mA$0$v4.l6.D&vY2.W6$cA$0$g1$e1$v5.d3(5(2(5(4$\
_P$0.s5(2#1(7&xY2.W6$G$0$P.d6(3$_5$0.fG.d6$mA$0$v4.d6.D&vB.W6$cA$0$g1$e1$v5.d3(5(2(5(4$G$0$P.l6(3\
$_5$0.fG.l6$mA$0$v4.l6.D&vY2.W6$cA$0$g1$e1$v5.d3(5(2(5(4$_P$0.s5(2#1(7(6/D&uY2$w1$1$0$x2.v3$1$E$0\
$0$0$r4$0$rA(2$a1$0$1$0,k2H#2#0(6$G$0$P$X1$0$p2$YM#0(1(3(3(6^(5.g4!ul1$w1$1$0$x2.j8$1$E$0$0$0$r4$\
0$rA(2$a1$0$1$0,k2H#2#0(6$G$0$P$X1$0$p2$YM#0(1(3(3(6^(5$w1$1$0$x2.n8$1$E$0$0$0$r4$0$rA(2$a1$0$1$0\
,k2H#2#0(6$G$0$P$X1$0$p2$YM#0(1(3(3(6^(5#1$G$0$P.u8(3!z8$G$0$P.q7(3!z7$G$0$P.l6(3!sD$G$0$P.d6(3!s\
B!hl1(F/
Real.range_exp 1 l6!e6/
Real.ratCast_lt 1 e5$i5.~2.e4.N!y4!d5(5/
Real.rpow_add' 3 e9&ey2#7#0#8#1(4/L$Y1.u5.f5!q6!z9(4/0&rf4.u3!s4.w3.y3!_9(5/
Real.rpow_add_intCast 1 pD&yo1.XB.g2.X4!eC(4/
Real.rpow_def_of_neg 5 hU&oi5.YD.a8.d2!uD.x7!qD.z7$z1.c8!bE.t4!sC(C/tS&ri5._2.Y3._k1.Wi1(4/2&qi5.\
WX1.Y3.uh1.Wi1._2!ax1.wh1$sx6._h1!sk1(A/2&pi5.wf1.WX1.Y3!gh1.ji1.uh1.wh1._h1.Wi1!vi1.te1!jg1._2!c\
x1(E/C&XK.W1.f2!f3.m1.s1!rx1(6/
Real.rpow_def_of_nonneg 4 aC$x6$0$u5$0.W5.Z5.q7.D(5.q7$da1.W5.Z5$c6.e4.W5;vBF#1(4$0.q7.D(6(4/_4$x\
6$0$u5$0.W5.Z5.t1.mD(5.mD$uQ.W5.Z5$x1$i7$3.c4.w2(3$i7$0#3.D(3$cr2#3(1#1(4$0.t1.mD(6(4/W4#2!wK(1/e\
3$~m4.j7#2(2/
Real.rpow_def_of_pos 1 m4&_2.W1.i2!k3.m1!e4(5/
Real.rpow_eq_nhds_of_neg 1 m6&hI.y4.X5.b5!e6(4/
Real.rpow_eq_nhds_of_pos 1 ~5&P.r4.w4!t5(3/
Real.rpow_eq_zero 2 h3$r3.x2#0(2/D$i3.e1.h1!n3(3/
Real.rpow_eq_zero_iff_of_nonneg 4 Z9$sG/X1$r3.k6#1(2/U$q6.n6$qF.j4#0(2(2/h2$r3.YD#0(2/
Real.rpow_inv_log 3 uJ.a6$ZF$0$v4,DH&gp8#3#0#2(3(4^/9$Y1.c2$F$0.Z2.R(3$Zo1.Z2.R(2!yJ(4/0&_2.p1.a2\
!w2.s1!YK(5/
Real.rpow_inv_natCast_pow 1 t2$sG/
Real.rpow_le_one 1 t2&ev7.l1!h2.g1!s2(4/
Real.rpow_le_rpow 1 v5&mZA.e4!j5.c4!g5(4/
Real.rpow_le_rpow_left_iff 2 d2&c9#3#0(2/r6$bi3$0$0$4$v4.v2$yYA#4#1(2#3#2(8/
Real.rpow_le_rpow_of_exponent_ge 3 l8&hn2#3#4#0.~1!k8(5/0$Y1.a3.v3!f4!l8(4/1&dm1.l1.Y2!z2.n1.Z3!p\
3!m8(7/
Real.rpow_le_rpow_of_exponent_le 3 X4&x4#4#1(2/d2$Y1.g4.~4!l5!e6(4/1&dm1.Y1.r1!Z4.a1.f4!v4!f6(7/
Real.rpow_logb 1 j3&b7.x1#3!i3.n1!x2(5/
Real.rpow_logb_eq_abs 5 x2$k2.W2.d2!q2!w2(4/e3$k2.c3.h3!l3$hg2#3#0(2(4/YD!XJ/d8&ew3.f6.y7!e9.k1$G\
$0$P.s6(3!p8.s6$_5$0$z9$0$pA$0._9(2(2.s6!dJ(4(8/0&q_1.d6.k1.s6!h7.f6!lR(6/
Real.rpow_lt_one 1 y2&sf4.q1!m2.l1!x2(4/
Real.rpow_lt_rpow 5 W3$sY6$0$e1.D#5#2(5/c2&~X5#6#5#2#0(4/2&_X5.b3!t4.~1!f5(4/k3$Y1.n6.n7!z7!u8(4/\
1&WY5.y1.y5!e6.~1.m6!h7!v8(7/
Real.rpow_lt_rpow_left_iff 1 Y5$mt1$0$0$4$4.Y1.V#1#2!z3(9/
Real.rpow_max 2 v4&S.Z2.Y2!o4(3/h1&S.Z2.~1!W6(3/
Real.rpow_mul 3 o9$~m4.c8#1(2/o1$cS$0$WV(2/n2$x1.v1.n1!n2!sD(4/
Real.rpow_mul_natCast 1 x3&_2.o1.c2!Z3.Y2!p3(5/
Real.rpow_neg 11 iA&_v5.e8!w8(2/g2&~v5.e8.nA!XB!sC(4/2&zv5.Z7!z7.d7!vC(4/e2&_W1#3#0(2/B#1!ZF(1/1&\
Ww5.e8!w8!mF(3/k1&qj2$G$0$iL$0$pW1$0.hG(2(2.nG(3!wG.e8!XB(4/2&W~4.Z7!hD.d7!YH(4/2&xG.d5.X5!i6.r5$\
G$0$t4$0$l5$0$m5$0$d6$0.hG(2(2(2(2.m5(3!q6!bH(7/Y3&Xw5$jA$w2$0$wB.uI(3(1$G$0$iL$0$pW1$0.hG(2(2.p5\
(3!WK.d5.c5!rH!zJ.r5!yH(9/2&xG.b1.t2!Y4.i1$G$0$t4$0$l5$0$m5$0$d6$0.hG(2(2(2(2.a3(3!g4!hK(7/
Real.rpow_neg_eq_inv_rpow 1 vA$nl5$3$~m1.i9(3/
Real.rpow_nonneg 3 o5&mv2.q4!a5(2/X1&jM.q4!Z6(2/f1&Wf8.x3.w3!c7$qh1.v3(1(4/
Real.rpow_pos_of_pos 1 g2&XC.U.l1!a2.f2(4/
Real.rpow_sub 2 x5$hYA#3#2#1.e4(4/X1&k_1.i1.w1.f4!x5.o2!k6(6/
Real.rpow_sub' 2 e7#0/S&uo1.X2$a1$0$0$0.i1#4$w2$0$wB#1(3(6.W5!r7.p1!f7(6/
Real.sInf_empty 2 Y3&zg3.o2!z2(2/8!Y3/
Real.sSup_empty 1 p3$Wd4$0.J.S.d3.o3!p2(6/
Real.sSup_smul_of_nonneg 3 vB&hC.lA!oB(2/s9&uH.~I!lL.qI!_K(4/b8&vH.lQ!rT.iQ!kS(4/
Real.self_le_sinh_iff 1 t4$cB.K.k1.K&~a1#1,JH#0,e1H$um5(5^.k1&Wb1,e1H,JH#1#0$um5(5^(4/
Real.sin_add 1 n6&Yh9.a4.u4.w4!W5.m3.b2.f2.i2.k2!_3.c4.p5.r5!w5.i1.d3!h3.k1!h4!w3!d6!k5(M/
Real.sin_add_pi_div_two 1 n6&nZA.x1.X3.Z3._1.d3!k3!m5!v4(8/
Real.sin_antiperiodic 2 c7&vo1.I.O.e3.h3.j3!q3!q6!k5(8/7$r3.Q!c7(2/
Real.sin_arcsin' 1 h7$yfA$0.f5$4.Q.P$tWA#1.l3#0(9/
Real.sin_bound 2 XC&pH.e3#0.w5!xB(4/2&_g3.e3.w5!x9.fA!YC.c3._6!Y7.kA!bB!Y9(B/
Real.sin_gt_sub_cube 2 nr1&fw3$yc4$0.c3$0$YS.y3.a4$vj1#0(8.q4!zD.XH.aH!nH.aJ!xF.aE!dF.e4!dD#0!hK(\
E/Y8$ZmA$0$v4.D(3/
Real.sin_le 1 d3&hQ.X2$rW4(2/
Real.sin_lt 5 i3$ct1$0$t8$W5#2!a3#1(6/u4&pH#3#1.f6#0(4/l3&ZY5.g8#4.r9#0#1(5/ZA&YY5/x4&XY5#4!lQ!wL\
.g8!rB(5/
Real.sin_lt_sin_of_lt_of_le_pi_div_two 5 td1&vi5#4#3#0(3/aM&wi5#3$h8#1#4#2#0(6/YK$Y7.g_1.j_1&ti5$\
h8#5#3#4#1(5&ui5#4$h8#2#5#1(5(4/j1&si5.c2.a2.r7.W8!o8;Wo2F!zz1(7/0&~y1.c2.a2!jp2(3/
Real.sin_neg_of_neg_of_neg_pi_lt 3 e4&uJ#2#1(2/f2&qa7$h8#2#0(3/7&pa7.m3.n1!u6!p6(4/
Real.sin_nonpos_of_nonpos_of_neg_pi_le 3 Y3&Yb1#2#1(2/M&Zb1$h8#2#0(3/7&Xb1.g2.n1!~3!w3(4/
Real.sin_pi 3 a5&Yw5$h8(1/Z8&aw5.Y9$s_1.~8(3/0&Zw5.X8.~8.kA!v9!eD(5/
Real.sin_pi_div_six 2 jT&~y7$h8(1/2&_y7.b4$cXA.v2.l1!o3!kT(6/
Real.sin_pi_div_two 5 y7&Zz4.X3$s_1(2/J&Xf8.X3!y7.l1(3/p4&Yf8/k1&zt2$h8$Zd1(2/3&Zf8.l1#0!qE(3/
Real.sin_pi_div_two_sub 2 k9&ip8.w3$s_1.y3.s8(4/r1&hp8.x1.g3$Wa1$w2$0$wB#0(3(1.w3$vj1$w2$0$wB#0(3\
(1!X5._1!X7.s8!k9(A/
Real.sin_pi_sub 1 i3&nz1.d2.b1!a3,_1E!~2(5/
Real.sin_pos_of_pos_of_le_one 3 g9$ct1$0$t8$W5#2!_5#1(6/3&pH#2#0.i4!g9(4/4&ms9#2.i4!g5.b5!n9(5/
Real.sin_pos_of_pos_of_le_two 7 c7&oZA#2#0(2/b2&W8#3#2(2/q2$ct1$0$t8$W5.hA!aB!i9(6/3&qZA#3#0.v9!X\
C(4/1&zZ4.z7!k9.X8!cC(4/e4&h6#3(1/9&pZA.jC.z7.X8!XD.a8!uG!dC(7/
Real.sin_pos_of_pos_of_lt_pi 2 z6&kD#3$h8#1(3/XO&wo1#3#0$h8$eYA(4/
Real.sin_sq 1 Z3&yY2.N.x1!Y3(3/
Real.sin_sq_add_cos_sq 3 l5&po1.v4.X4!i5(3/L&po1.q5.c4!Y6(3/F&in2.X4.c4!g6.b3.v4!W5.d3.q5!w5.z1!j\
3!l5!b6(D/
Real.sin_sq_eq_half_sub 1 _9&sz2.f3.Y3!b5.N!c4(5/
Real.sin_sq_le_one 1 v4&~g3.P.v1!u2(3/
Real.sin_sq_lt_sq 7 gS&hw3#3#0$h8$jw2(4/Z1&gw3#3#1.a3!i4!hS(5/Y2&iw3#3#0#1(3/a2&kw3._V.n1!pX1(3/g\
3$cS$0$WV(2/M&_q2#2#0(2/3&jw3$vj1$w2$0$wB#2(3(1.n1!sX1#2!xb1(5/
Real.sin_sub 1 z6&tf4.I.T$Wa1$w2$0$wB#0(3(1.Z1$vj1$w2$0$wB#0(3(1!d5.W1!v5.b1!e6(A/
Real.sinh_sub_id_strictMono 6 _4&Wz7.q1.P!d4#0(4/mH!kM/m1$vF/H$Y1.tK.kK!_K!nO(4/0&we2._E!oO(2/2&X\
z7.oB.tC.xC!uE!rO(5/
Real.smul_map_diagonal_volume_pi 3 rU$tA$0$W7(2/dY1!uW2/zC!oj2/
Real.smul_map_volume_mul_left 14 t9$uP.J.d4.f4.j4.e5.b8!q9.x4(8/k5$nW5$0$0$WA$WA.O.b5;~DA.tB$je6$\
0.vC$WA!iE$4.u4.w4!uE(8(9/U$klA$0$7$4$6.u4.w4#4#0(8/b3&Zh9#6#2(2/5$x6$d2.vG.rG$Yq4.Y8.wA;hJE(3(4/\
~3$bW2$0.oM#4.u4;iNE(5/F$bW2$0.oM#4.w4;iNE(5/A&ah9#4.u4$G$0$P#4(3!nN.w4!XO(6/n1$uP.J.d4.f4.j4.e5.\
aP!xP.x4(8/e2$llA$0.oM$e1!wR#4.u4.w4#0(8/V$x6$d2.rS.nS$Yq4#4.kQ;XTE(3(4/Z1$bW2$0.oM#4.w4;cUE(5/2$\
bW2$0.oM#4.u4;cUE(5/1&bh9#4.w4$G$0$P#4(3!hU.u4!kU(6/
Real.sq_sqrt 1 v3&xo1.d1#1!n3(3/
Real.sq_sqrt' 2 i4&zY2.t1#1!f3.c2!a4(5/r3&_Y2.c2!p5.t1!W5(4/
Real.sqrt_eq_iff_eq_sq 1 o4!h4/
Real.sqrt_eq_iff_mul_self_eq 2 b3&ns4.m1#4!z2#3#0(5/f1&P.h3#3!g4(3/
Real.sqrt_eq_rpow 6 a6!Z6/s8&lv4/F&aY5$a1$0$0$0.s1#1.h2(6#1!~E.i1!Y7.~9.Z9!kA.b3!t9!yE(B/XD&bY5$h\
8(1/g4&dY5.lU$s_1.sT(3/2&cY5.kS!iT.w6.sT.vT!gU!vW1(7/
Real.sqrt_eq_zero' 3 Y5!x4/0$i5.Y3.y3.P!f4!Y5(5/0$i5.y1.Y3.P!r3!Z5(5/
Real.sqrt_eq_zero_of_nonpos 1 a4$Y1.O.m3$sYA#1(1#0(4/
Real.sqrt_le_iff 1 u4$zk3.~1.Y2.r1!t4(4/
Real.sqrt_le_left 1 _A&ja1#1(1/
Real.sqrt_le_sqrt_iff 3 ~5!u5/0$i5.x3.s4.S!a5!~5(5/0$i5.X3.x3.S!l4!W6(5/
Real.sqrt_le_sqrt_iff' 2 y2&af8.m1!m2.j1!w2(4/B&bf8#3#1#2#0(4/
Real.sqrt_mul' 1 m4&yo1._1.c1.a1!r3(4/
Real.sqrt_mul_self 1 W4&ja1#1(1/
Real.sqrt_mul_self_eq_abs 1 a4$to1$0$~G$4$6#0(5/
Real.sqrt_pos 1 g3$cB.b1.g1.b1$~e1$0$e1,9H,JH&sv2,9H#0(2&L,9H$vYA#1(1(2(6^.g1&hQ,9H#0(2^(4/
Real.sqrt_prod 3 iF#2#1#0(2/u1$x6$0.zG.uG$pYA.bD(1(4/n1&eY5.fB.kA!lD$Zx3$q2.d2$g3.g2.m2$ba5.iA(6(\
1$Zx3$oo7#3$g3.u2#2#3$q2,d2H$g3,g2H,m2H$ba5$XZA#2#0(1(1(6^(5(1!sI.r1!oF!iD.v1!kH(B/
Real.strictAnti_eulerMascheroniSeq' 21 y6!x6/b4$Xm5.c9.nA$Wm5.c9(1(3/D&sa7.c9!YB(2/Z1&jr1.c5!pC(2\
/L&ra7$l4.fg1(1$yW1$vC$0.cR$m1$h1%1$ga2%1(1(3(3!sB.d5!rC.f5.W5!z6!oB(A/q1$tQ/b3$rB$0.YG$s5.bG$jt1\
.p3.jG!pH(8/f1$fy2#1(1/A$rB$0.pF$s5.sF$jt1.p3._F!lJ(8/d8$tQ/~A&yj5.ja1$cA$0$g1$e1$v5.r1(5.dd1.yj1\
.ak1$cA$0$g1$e1$v5#1(5.pC(7/0$F$0.yF.c7(3$ZF$0$v4,c7H&va7,yFH#0,dd1H,yj1H,ak1H$cA$0$g1$e1$v5#2(5,\
pCH(7(4^/8$pE$0$g1$e1$v5$fB#1(6/f4$xC$0$~9(2/B&5$G$0$t4$0$l5$0$m5$0$d6$0.wg1(2(2(2(2$E$0$0$0$r4$0\
$rA(2.yF$G$0$P.hG(3(6(3$Y1$V$0._Z1$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.wg1(2(2(2(2(2(3$G$0$t4$0$l5$0$\
m5$0$d6$0.wg1(2(2(2(2$E$0$0$0$r4$0$rA(2.yF$G$0$P.hG(3(6(3(4$V$0._Z1$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6\
$0.wg1(2(2(2(2(2(3$E$0$0$0$r4$0$rA(2.yF$G$0$P.hG(3(6(4$p5$0.wg1$e1.sh1$E$0$0$0$r4$0$rA(2.yF$G$0$P\
.hG(3(6(5!Xi1(4(2/XK$F$0.ef1.fg1(3$ZF$0$v4,c7H&wa7$G$0$hn1$0$ab1$0,oi1H(2(2$G$0$hn1$0$ab1$0,oi1H(\
2(2,hGH(3(3,hGH$lt1$0$ab1$0,oi1H(2,hGH(3,yFH,yj1H,ak1H,pCH$G$0$P$E$0$0$0$r4$0$rA(2,yFH$G$0$P,hGH(\
3(6(3#0$cA$0$g1$e1$v5,r1H(5$G$0,Wf2H,yFH(3$_5$0,wg1H,yFH$mA$0$v4,yFH,c7H&yj5,yFH$cA$0$g1$e1$v5,r1\
H(5,dd1H,yj1H,ak1H$cA$0$g1$e1$v5#2(5,pCH(7(5(4$yS$0,ni1H,yFH$G$0$P,hGH(3(4$cA$0$g1$e1$v5#2(5(E(4^\
/Y5&qf4$vC$0.cR$m1$h1%1$ga2%1(1(3(3!sB$vC$0.cR$X1$h1$lq1#1(3(3.sX2!Zb2.ka2.ta2(7/W8$lF.xX2.XX2$cB\
.xX2.XX2.xX2&xa7,hGH(1^.XX2&ya7,hGH$G$0$P,Xj1H(3$_5$0,wg1H,uX2H$mA$0$v4,uX2H,c7H&vB,sX2H$cA$0$g1$\
e1$v5#2(5(2(5(4(3^(4(3/O$p4.XX2!wj2(2/E&ua7$l4$G$0$P$E$0$0$0$r4$0$rA(2.yF$G$0$P.hG(3(6(3(1$l4$E$0\
$0$0$r4$0$rA(2.yF$G$0$P.hG(3(6(1!zf1.zF.iG!md1$G$0$P$E$0$0$0$r4$0$rA(2.yF$G$0$P.hG(3(6(3!bW2.gR!Z\
k2.WQ.fG.bS(D/5&ta7.rG.fG.iG!rK.gI.wF.zF!oK.kG!bI.~F!wJ!nk2(D/
Real.strictMonoOn_tan 6 j7$xC$0$~9(2/~7&kD#4#2#0(3/xj1&dw5#2$h8;Wz1F#4;ux1F(5/3&cw5.zD.q3.u2.s3.r\
2!sE!gz1(7/0$Y1.e6.s5!v7!jz1(4/1&bw5.n2.q3$G$0$P.s3(3!e4.k2.r2$G$0$P.u2(3!l3!kz1(9/
Real.strictMono_eulerMascheroniSeq 10 qM$F$0.o3.aH(3$ZF$0$v4,aHH&zj5,m3H#0$cA$0$g1$e1$v5,Z1H(5(3(\
4^/J$F$0.j2.aH(3$ZF$0$v4,aHH&zj5,a2H#0$cA$0$g1$e1$v5#1(5(3(4^/f7$F$0.qR.aH(3$ZF$0$v4,aHH&zj5,kRH#\
0$cA$0$g1$e1$v5#1(5(3(4^/v7&a4.oV$Y1$V$0.nH$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.XO(2(2(2(2(2(3$G$0$t4\
$0.YT(2.j2(3(4$V$0.nH$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.XO(2(2(2(2(2(3.j2(4$p5$0.XO$e1.ec1.j2(5&vB.\
a2$cA$0$g1$e1$v5#0(5(2(4(2/S$F$0.ya1.i2(3$ZF$0$v4,aHH&cz7,oVH#0,a2H$_5$0,XOH,j2H$mA$0$v4,j2H,aHH&\
vB,a2H$cA$0$g1$e1$v5#1(5(2(5(4(4(4^/j1&bz7.za1.zZ1!gd1(3/3&az7.eQ.dX1!wX1.qV!we1(5/1&kD$l4$M$0$0$\
0.xN.bT$E$0$0$0$r4$0$rA(2.i2$G$0$P.j2(3(6(6(1.eQ!ye1(3/7&Zz7$l4$E$0$0$0$r4$0$rA(2.o3$G$0$P.j2(3(6\
(1.p3.k2!fN.iD!Xf1.sA.s1$ul5$0$u_1.pE.r1.qA(5(9/4&Yz7.G.s1.k2!e3.a1.k3.p3!e4!cf1(9/
Real.strictMono_rpow_of_base_gt_one 2 d4&c9#3#2(2/l1$m_2$0$iI$e1.v4!k5!s5(6/
Real.sum_le_exp_of_nonneg 3 hJ$kY6$0.XF$e1!bG.dF.gF!_G$cA$0$g1$e1$v5.fF(5(8/4&~2.kA$w1$1$0$x2.g9$\
1$E$0$0$0$r4$0$rA(2$a1$0$1$0,Y2H#5#0(6$G$0$P$X1$0$p2$YM#0(1(3(3(6^(5!vD$w1$1$0$x2.l8$1$E$0$0$0$r4\
$0$rA(2$a1$0$1$0,Y2H#5#0(6$G$0$P$X1$0$p2$YM#0(1(3(3(6^(5!lJ(5/~3&vn6.~4.zJ!oK.y4!kN$w1$1$0$x2.c1$\
1$E$0$0$0$r4$0$rA(2$a1$0$1$0,Y2H#3#0(6$G$0$P$X1$0$p2$YM#0(1(3(3(6^(5!sJ(7/
Real.surjOn_sin 1 q8&sv5$h8$gn2(2/
Real.surjOn_tan 4 v3&dz7$h8$gn2(2/p1$vF/z5$Y1$Zs2$zn2$0$ys1$0.y8.Z6.X2(4(2$0$zn2$0$ys1$0.y8.Z6.X2\
(4(2$ka2$B$0$0$t5$0,w7I,z7I$ys1$0,y8I,Z6I,X2I(4#0(5^#0(3(1^$~h7$zn2$0$ys1$0.y8.Z6.X2(4(2$oZ4$0.y8\
$0$t5$0,w7H,z7H$ys1$0,y8H,Z6H,X2H(4#0(5^(3(2.z8(5$Zs2$0$0$ka2$yf6$0.Y4.Z6$mp5$0.y8.Z6(3(4.z8(5$sv\
C$0$4.Y4$mR.Z6.X2$0.z8$ka2#0!aB(B$~YA(4/q1$Y1$Zs2$zn2$0$ys1$0.y8.Z6.X2(4(2$0$zn2$0$ys1$0.y8.Z6.X2\
(4(2$ka2$B$0$0$t5$0,w7I,z7I$ys1$0,y8I,Z6I,X2I(4#0(5^#0(3(1^$Wi7$zn2$0$ys1$0.y8.Z6.X2(4(2$oZ4$0.y8\
$0$t5$0,w7H,z7H$ys1$0,y8H,Z6H,X2H(4#0(5^(3(2.oB(5.yB$tvC$0$4.Y4$mR.Z6.X2$0.oB$ka2#0!vC(B$WZA(4/
Real.tan_div_sqrt_one_add_tan_sq 2 y6&u8.r4.Z3!d5.a1(4/0&lT.a1.Z3.s2!h4.r4!y6(6/
Real.tan_mul_cos 1 m4&yd6.V.b1$G$0$P.X1(3!m2.X1$_5$0.i3.X1#0(4(6/
Real.tendsto_comp_exp_atBot 1 c4$qjB$0$0#2#0$jA.L#1(7/
Real.tendsto_comp_exp_atTop 2 _3$ab7.l2.~2.G$xx7$0$0#2#0$jA(5(4/i2$i3.m4.R!Z6(3/
Real.tendsto_cos_neg_pi_div_two 4 vE&qj2.hE$s_1.z2!lE(4/0$_J$0$0,gAH^.v2.K.z2!vE(6/1$_J.gA.gA$S^.\
s2.w2._2!xE(6/g4&dz7$h8$gn2(2/
Real.tendsto_cos_pi_div_two 4 kE&hC.x2$s_1(2/0$_J$0$0,eAH^.t2.K.x2!kE(6/1$_J.eA.eA$S^.q2.u2.y2!mE\
(6/w4&dz7$h8$gn2(2/
Real.tendsto_div_pow_mul_exp_add_atTop 5 XB&aC$G$0$P$E$0$0$0.h2.p2$G$0$P.v1(3(6(3.v1$G$0$P.p2(3!w\
A(4/a8$_J.fG.fG$S^,_EF#5#4#3(6/qY1&jp8$G$0$P.uD(3#6.m2#5$zK$0$z9$0$pA$0.Z4(2(2.uD(3$G$0$P.vC(3$zK\
$0$z9$0$pA$0.Z4(2(2.vC(3$ZO$0$z9$0$pA$0.Z4(2(2.vC(3$ZO$0$z9$0$pA$0.Z4(2(2.uD(3.qC(A/u1$yU$0.a3.vp\
1$ca1(4/b2&uJ#5#0(2/
Real.tendsto_eulerMascheroniSeq 3 _4&W1.c4#3#0.l3!v4(5/y1$YvC$0$Xm1(2/e1$WD$1$t9$1$YD(2(2/
Real.tendsto_eulerMascheroniSeq' 1 iE$tA$0$W7(2/
Real.tendsto_exp_div_pow_atTop 12 q6&8/1&x4#1#0(2/i3&5.q8$Y1.r8.t8.s9&WV.a7#2!YA(3(4(2/y2$WD$1$t9\
$1$YD(2(2/i4!iH/_M&XZ2.a7.WA#8#7(4/1&ae1,jX1F$Y1$V$0.i7.b8$G$0.o8.jN(3(4$V$0.i7.b8.jN(4$p5$0.~7$e\
1.q9.jN(5&WV.a7#8!ie1(3(4.YO.hN!dd1(5/j3&WZ2.~e1.a7.oH!pg1,jX1F$G$0$t4$0$l5$0$m5$0.jQ(2(2(2.a7(3$\
G$0$P#8(3$yS$0.iQ.a7#8(4$_5$0.~7.a7!qh1(4(9/1&~Y2.rH$a1$0$1$0$_C$0$1$mD$0$kD$0$_j1$0$g1(2(2(2(3$X\
1$0.dG.WO(3#9(6!mP.hN$G$0$t4$0$l5$0$m5$0.jQ(2(2(2$E$0$0$0$r4$0$eR$0$aC$0$jE$0$Xj2$0.kQ(2(2(2(2(2.\
a7#8(6(3.oH$G$0$P#8(3!zh1.YO!ke1!xb1(B/0$x1.iL.wL!iM!_h1(4/0$Y1$~1$0.oI#8$t2$0$0$0.kJ.oH.rH(6(4$~\
1$0.oI$E$0$0$0.rI#8.rH(6.oH(4$sm3$0.~7$e1!hK#8.oH.rH!uK(8!~h1(4/0$Y1.tH.xH!iI!Wi1(4/
Real.tendsto_log_comp_add_sub_log 8 Z3$tA$0$W7(2/r6&Wh3/cQ&Yh3#4#2#0(3/y2&5#2#1(2/a4$x1$i7$3$t1#2\
(1$m1$3%0$i2$3$sg1(2(3(3$i7$0#2.~1(3$cr2#2(1$br2$t1#2(1#1(2(4/5&Zh3#2$G$0$P#2(3$_5$0.jd1#2!Yh1(4#\
4(4/3&Xh3.dH.XI$G$0$P.ZI(3!lI#4$G$0$P#2(3!gh1(7/A$Y1.v6.s7!h8!sh1(4/
Real.tendsto_mul_exp_add_div_pow_atTop 1 rC&os4#5.h2#4$G$0$P.Z3(3(4/
Real.tendsto_one_add_div_pow_exp 5 ~K&8/ZS&fY5.ZP$G$0$P.ZP(3$_5$0.jB.ZP!mY1(4#7$G$0$P$M$0$0$0.x7.\
Z8$E$0$0$0.rP#7$G$0$P.ZP(3(6(6(3(5/wE&gY5#7$G$0$P.ZP(3$G$0.Wp1$M$0$0$0.x7.Z8$E$0$0$0.rP#7$G$0$P.Z\
P(3(6(6(3$_5$0.jB.bP.p~1(4$G$0$P$G$0.Wp1$G$0.Wp1$M$0$0$0.x7.Z8$E$0$0$0.rP#7$G$0$P.ZP(3(6(6(3(3(3$\
lt1$0.~o1$G$0.Wp1$M$0$0$0.x7.Z8$E$0$0$0.rP#7$G$0$P.ZP(3(6(6(3(3(6/vZ1&iY5#6$G$0$P.pN(3$jA$E$0$0$0\
.rP#6$G$0$P.pN(3(6(1;nZ3F(4/l2&hY5$jA$E$0$0$0.rP.pN$E$0$0$0.rP#6$G$0$P.pN(3(6(6(1$a1$0$1$0.mG$jA$\
E$0$0$0.rP#6$G$0$P.pN(3(6(1#2(6!ma3.nZ2!cc3$a1$0$1$0.cZ2$M$0$0$0.x7.Z8$E$0$0$0.rP#6$G$0$P.pN(3(6(\
6#2(6!wZ3(7/
Real.tendsto_pow_log_div_mul_add_atTop 1 lA&t8.k8$G$0$P.m9(3$G$0$P.p8(3!cA(4/
Real.tendsto_pow_logb_div_mul_add_atTop 8 sH&z5.hB$G$0$P.rB(3(2/b3&_5#6.kB#0(3/g7!cS/R&z5#5.kB(2/\
v2!yV/_5&_5.vC$G$0$P.yC(3.g8(3/s1&z5#6#0(2/s3$fB/
Real.tendsto_pow_mul_exp_neg_atTop_nhds_zero 1 ~A&Ws6$G$0.W1$E$0$0$0.p2.p1$G$0$P.d2(3(6(3.d2.XA!t\
7.x2!wA(6/
Real.tendsto_sin_neg_pi_div_two 3 tE&za7.ZE$yg3.r2!eE(4/0$_J$0$0,YAH^.g2.n2.r2!tE(6/1$_J.YA.YA$S^\
.d2.o2.s2!vE(6/
Real.tendsto_sin_pi_div_two 3 YE&eR.l2$yg3(2/0$_J$0$0,y9H^.b2.h2.l2!YE(6/1$_J.y9.y9$S^.Y2.i2.m2!a\
E(6/
Real.tendsto_tan_neg_pi_div_two 3 kB&ab1.d4.tA.q9!jB(4/8&d7$0$E$0$0$0,Z3H$G$0$P$Wa1#0(1(3$vj1#0(1\
(6^$ka2!mB(3/p4&vN/
Real.tendsto_tan_pi_div_two 3 fB&ab1.Y4.oA.l9!eB(4/8&d7$0$E$0$0$0,_2H$G$0$P$Wa1#0(1(3$vj1#0(1(6^$\
ka2!hB(3/W2&8/
Real.toNNReal_add 1 d4&ff1#2#0#3#1(4/
Real.toNNReal_eq_toNNReal_iff 1 d3$i3.S.W1!~2(3/
Real.toNNReal_eq_zero 1 i4$XH.S.f1!h4(3/
Real.toNNReal_inv 2 p4!i4/c5!r9/
Real.toNNReal_le_toNNReal_iff 1 t4$i3.Z1.c1!l4(3/
Real.toNNReal_lt_iff_lt_coe 1 n3$mt1$g3$0$Xx3$4#1.W1.f1#2$nXA#1#2#0(3(9/
Real.toNNReal_natCast 1 v3&v7.a1.9!o3.Y1!k3(5/
Real.toNNReal_pos 1 f4$i3.R.d1!X4(3/
Real.toNNReal_prod_of_nonneg 3 k7&S.s6.p6!d7(3/4&sH.e2.g3!b4.c2.m4!v5!n7(7/0$~Z5.s1.X2!p7(3/
Real.toNNReal_rpow_of_nonneg 1 i4!b4/
Real.toNNReal_sum_of_nonneg 3 X7&S.f6.c6!w6(3/4&sH.e2.g3!b4.c2.r1!i5!a7(7/0$~Z5.s1.X2!c7(3/
Real.two_le_pi 1 a7&kp8$h8$bYA(2/
Real.two_pi_pos 1 uN&x8$h8$Zd1(2/
Real.volume_Icc 2 p4$vF/~2!g7/
Real.volume_Ioo 2 p4$vF/~2!g7/
Real.volume_eq_stieltjes_id 9 e2$vF/w8$tA$0$W7(2/j1$nW5$0$0$WA$WA.f2.y4;eBA.b7$je6$0.H$WA!rB$4.p4\
.r4!ZC(8(9/lB&tz2.rL.tL!gN(3/B!cO/q2&uz2.mO.oO!pQ(3/9!cR/W4!iV/F!vV/
Real.volume_real_Icc_of_le 1 ~4&X6#2#1#0(3/
Real.volume_real_Ioc_of_le 1 ~4&X6#2#1#0(3/
Real.volume_singleton 2 p7$id5$0$yq3$0$iW4(2.o7(3/T!e8/
Real.young_inequality_of_nonneg 3 m9!g9/r1!XB/g1&ns9.l5.p5.k5.b2.o5.g2!lC#6#5!jB(A/
Real.zero_lt_one 3 qB$fg2.mA.fB!pB(3/j1$fg2.jC.vC!XD(3/a1&nj5/
Real.zero_rpow 1 p3$Y1$i7$3.b2.j2(3$i7$0#1.D(3$cr2#1(1#0(4/
RelEmbedding.not_acc 2 x4$Y1.s2.q3!W4!w4(4/0$Y1.n1.s2$XH.m1.r2!j3(3!x4(4/
RelEmbedding.not_wellFounded 2 s2$Y1.b1.Y2!k2!r2(4/0$Y1.U.b1$XH.T.a1!x1(3!s2(4/
RelEmbedding.orderEmbeddingOfLTEmbedding._proof_2 2 Z9$YZA#8#7.b7.m7#4#1#0(7/j1$sw7#8#7.x7;gAE#1#\
0(6/
RelEmbedding.trans._proof_1 1 m8$p4.Y2$i3._1.X2!f8(3(2/
RelIso.range_eq 1 q2!h2/
RelIso.wellQuasiOrdered_iff 4 fE$Y1.xA$r1.y3.Z1(2$pH.Z1.y3(2$i3.y3.Z1!ZE(3(4/1$_J$S$S$S^.V.Z1.y3!\
gE(6/3$_J$1$S|$1$S|$S^.N.b1._3!kE(6/3$_J$1$S|$1$S|$S^.N.d1.W4!oE(6/
Right.inv_pos 2 r5$pt1#6.i2.u3!m5#1(5/Y2!o7/
Right.neg_nonpos_iff 1 s6$i3.x2.X2!k6(3/
Right.nonneg_neg_iff 1 r6$i3.x2.X2!j6(3/
Ring.HasFiniteQuotients.finite_cardQuot_le 7 nR$kc7.xB.ZO._P#1#0(5/~7$x1.YZ1.iY1!jZ1#2(4/0$x1.iY1\
.tW1$ek1.gY1.rW1.iW1!uY1(4!nZ1(4/f1&Xs6.cS#8#5.ZS.yU!gV.eU!kU!qZ1(9/XW1$kuC#K$_F#K$tE#K.rv1(2(2#9\
#5#1(5/0$Y1.p~1.eZ2!rZ2!_a2(4/Z2$k2.uG.dH$llB.xB#9,uEF#1#9$H#A,pd2H.sE#3#0(5$dD,xBI,xBI$H#C,xBJ,w\
CI#0#2(5^(2^^(5!Yd2(4/
Ring.HasFiniteQuotients.instIsNoetherianRing 1 cU$gz2.sB.ZS#5.rA!bU(5/
Ring.ne_bot_of_isMaximal_of_not_isField 1 g9$x1.n4$s5$_a1.n4#2(2$Y1.n4$Y~7#7.h2,u3F(3$cZA#7#6#5(3\
#0(4(4/
Ring.not_isField_iff_exists_ideal_bot_lt_and_lt_top 2 m9$nc5.r5.X6.W9#3#1(5/R$od9.r5.X6.w9#3!hA(5/
Ring.toGrindRing._proof_1 1 v3$r3.p1!n3(2/
RingAut.coe_pow 2 yB$YX2.m8#7.q8.~8.s9.bB!vB#0(8/H!cC/
RingEquivClass.toNonUnitalRingHomClass 1 e6!a6/
RingEquivClass.toRingHomClass 2 f6!b6/y2!a9/
RingFilterBasis.isTopologicalRing 3 qF!pF/sS!gi1/j1!uj1/
RingHom.IsIntegral.isLocalHom 5 ad1$xw7#C#B.pY1#6.dX1.~Z1.kZ1$bbA#C#B.~N.eY1#8(5(8/2!cd1/~3$Y1.ng\
1.pf1!Yh1#0(4/9&vf4#C#A.YQ.oN!mQ.hM.vJ.xF!fN!zO.WU!sV.dW1!XX1!gh1#5!uL(H/0&uf4#C#A#5.xF!nh1(5/
RingHom.IsIntegralElem.map 2 jI$xn5#C#B.hB.kB#4(5/9!kI/
RingHom.IsIntegralElem.of_map 1 vI$xn5#D#C.wE.~E#7(5/
RingHom.charZero_iff 2 d4!c4/i1!p5/
RingHom.codRestrict 2 ZA$xr9#B.n7.o8$xY5.n7$xb3.n7$et5#A$_b3#A$ld3#A#8(2(2#7#6$hZ4#7#A#8#6#5(5#3(\
6(2(2$yw8#B.n7.a8$xb3.n7$et5#A$_b3#A$ld3#A#8(2(2#7#6$hZ4#7#A#8#6#5(5#3(6(2$Yw8#B#A.Z8$_b3#A$ld3#A\
#8(2(2#7#6$hZ4#7#A#8#6#5(5$_w8#B#A,e9F.a8$xb3#A$_b3#A$ld3#A#8(2(2(2,m9F$dZ4#B#A#9#8(4#4(8#3#2(A(5\
(5/P$aYB#B.n7$vj4#B$ZW3#B$sq2#B$q~2#B$~_2#B$jd3#B#9(2(2(2(2(2(2$hq6.n7$gp3.n7$pj4#A$g~2#A$s~2#A$W\
~2#A$kd3#A#8(2(2(2(2#7#6$gZ4#7#A#8#6#5(5#3(6(2(2$co6#B.n7$ZW3#B$sq2#B$q~2#B$~_2#B$jd3#B#9(2(2(2(2\
(2$gp3.n7$pj4#A$g~2#A$s~2#A$W~2#A$kd3#A#8(2(2(2(2#7#6$gZ4#7#A#8#6#5(5#3(6(2$_m6#B#A$sq2#B$q~2#B$~\
_2#B$jd3#B#9(2(2(2(2$g~2#A$s~2#A$W~2#A$kd3#A#8(2(2(2(2#7#6$gZ4#7#A#8#6#5(5$go6#B#A,e9F$ZW3#B$sq2#\
B$q~2#B$~_2#B$jd3#B#9(2(2(2(2(2$gp3#A$g~2#A$s~2#A$W~2#A$kd3#A#8(2(2(2(2(2,m9F$go2#B#A#9#8(4#4(8#3\
#2(A(5(5/
RingHom.codomain_trivial_iff_map_one_eq_zero 2 e6$oa2#4#3#2#1#0(5/Y1!a7/
RingHom.coe_addMonoidHom_injective 1 w5$gx2#7#6#5#4(4/
RingHom.coe_monoidHom_injective 1 e3$eZ4#4#3#2#1(4/
RingHom.comp 1 f5$se9#8#6$ny3#8#5(2$wc5#6#3(2$re9#8#7#6$ny3#8#5(2$he9#7#4(2$wc5#6#3(2$kbA#7#6#4#3\
#2(5$jbA#8#7#5#4#1(5(8(5/
RingHom.comp._proof_1 3 n6$vbA.o1#7#6#4#3.x1!l6(7/d1$dX4.X1#6#5#3#2.g1!t7(7/C!z7/
RingHom.domain_nontrivial 2 s8$wn5#6#5#4#3#2(5/6!s8/
RingHom.ext_iff 1 j6$mW7.Q#5,f1F,l1F#1#0(6/
RingHom.ext_int 1 X3$ztA$2#4.C#3(4/
RingHom.involutiveStar._proof_1 1 p4!g4/
RingHom.isIntegralElem_map 1 YB!vA/
RingHom.isUnit_map 1 h2$dZ4#5#4.R.U(4/
RingHom.ker_eq_bot_iff_eq_zero 1 Z9$Y1.Z4$r1.Y4.b2(2$pH.b2.Y4(2!y8(4/
RingHom.liftOfRightInverse._proof_1 3 n9$zZA#9#8#6.l4#3#1#0(7/b1$cbA#8#7.m4.y3#2(5/9!uA/
RingHom.liftOfRightInverse._proof_3 1 vN!mN/
RingHom.liftOfRightInverseAux 1 vE$uj3#A#9$j4#A.p9(2$ep3#9.s9(2$Xj4#A#9.p9.s9$p_6$zq4$ho2$ok1#B#9\
$y2#B$o1#B$c1#B$W1#B.l7(2(2(2(2.s9(4$ok1#B#9$y2#B$o1#B$c1#B$W1#B.l7(2(2(2(2.s9(4$b3,m7H,u7H,t8H$n\
c2#C,l7H#A,c9H#0(5(4^(2.t9(2$ho2$ok1#B#9$y2#B$o1#B$c1#B$W1#B.l7(2(2(2(2.s9(4$ok1#B#9$y2#B$o1#B$c1\
#B$W1#B.l7(2(2(2(2.s9(4$b3,m7H,u7H,t8H$nc2#C,l7H#A,c9H#0(5(4^(2$ho2$ok1#B#9$y2#B$o1#B$c1#B$W1#B.l\
7(2(2(2(2.s9(4$ok1#B#9$y2#B$o1#B$c1#B$W1#B.l7(2(2(2(2.s9(4$b3,m7H,u7H,t8H$nc2#C,l7H#A,c9H#0(5(4^(\
2,t9H^$Yf7$zq4$ho2$ok1#B#9$y2#B$o1#B$c1#B$W1#B.l7(2(2(2(2.s9(4$ok1#B#9$y2#B$o1#B$c1#B$W1#B.l7(2(2\
(2(2.s9(4$b3,m7H,u7H,t8H$nc2#C,l7H#A,c9H#0(5(4^(2.t9(2$ho2$ok1#B#9$y2#B$o1#B$c1#B$W1#B.l7(2(2(2(2\
.s9(4$ok1#B#9$y2#B$o1#B$c1#B$W1#B.l7(2(2(2(2.s9(4$b3,m7H,u7H,t8H$nc2#C,l7H#A,c9H#0(5(4^(2.t9$Yd7$\
ho2$ok1#B#9$y2#B$o1#B$c1#B$W1#B.l7(2(2(2(2.s9(4$ok1#B#9$y2#B$o1#B$c1#B$W1#B.l7(2(2(2(2.s9(4$b3,m7\
H,u7H,t8H$nc2#C,l7H#A,c9H#0(5(4^(2.t9(2(4$en6#B#A#9.l7.a8.Z9.s8#4#3(9$evA$ok1#B#9$y2#B$o1#B$c1#B$\
W1#B.l7(2(2(2(2.s9(4$ok1#B#9$y2#B$o1#B$c1#B$W1#B.l7(2(2(2(2.s9(4$b3,m7H,u7H,t8H$nc2#C,l7H#A,c9H#0\
(5(4^$hbA#B#9.l8.oB#2(5#1(4(6(5(5/
RingHom.liftOfRightInverseAux._proof_1 8 kB$ow2#A#8.k5.p5#1(5/e2!sD/z2$tn5#A#8$ym5#A#7(2$xs1#8#5(\
2#1.t6.d8(7/x6$gx2#A#9.k5.m6(4/r3$oa2#A#9.k5.m6#4(5/D$xn3#9.dO.dM.fM!qR(5/1$Y1.xK.rK!gL!sR(4/1$cn\
5#A#8#7.o5#1.mE!uR(7/
RingHom.liftOfRightInverseAux._proof_2 9 cC$h7#A$t6.r5#C.v5._5#3.o8(6$n5#A#A#A.f9.p7.s7(6$bo1#C#A\
.l5.q5#3.o7.r7(7(4/f2!lE/z2$tn5#C#A$ym5#C#9(2$xs1#A#7(2#3.x6.o8(7/_6$gx2#C#B.l5.o6(4/_3$Yh3#C#B.l\
5.o6#6.o7.r7(7/q1$jn2#B.nQ.qQ#1.sQ#0!zT!WU(8/8$xn3#B.ZP.YN.aN!fU(5/1$Y1.sL.mL!bM!hU(4/1$cn5#C#A#9\
.p5#3.fF!jU(7/
RingHom.lift_injective_of_ker_le_ideal 3 yB!xB/gD$Y1.qL.ZL!~L!cP(4/B$Y1.u7.c7!e8!oP(4/
RingHom.mapMatrix._proof_1 3 m8!d8/z1$raA#6#5#2#1#0(5/6!kA/
RingHom.map_det 3 yF$auA#9#7.bF.eF(4/b7$naA#7#5.s8.z8#3.yI.uJ(7/w2$ytA#B#9.rO.yO(4/
RingHom.map_geom_sum₂ 5 _8$Xb2#B#A.d8.g8(4/c5$xj1#9#8.gA.jA#2.nB.uB(7/k1$z_1#9#8#7#6#2#5#1(7/3$z_\
1#9#8#7#6#2#4.tB(7/E!_F/
RingHom.map_neg 1 i2$gx2#5#4.T.W1(4/
RingHom.map_one 1 p2$eZ4#4#3#2#1(4/
RingHom.map_one_ne_zero 1 q3$mf6#4.d2.u2!o3.t1$oa2#5#4#3#2#1(5(6/
RingHom.map_pow 1 h2$eZ4#5#4.T.W1(4/
RingHom.map_rat_algebraMap 1 i4$pZA$h1#6.j1.m1.a2.h2!g4#0(8/
RingHom.map_sub 1 j2$gx2#6#5.U.X1(4/
RingHom.mem_ker._simp_1 1 g3$mz5#8#7#6#5#4#3#2#1#0(9/
RingHom.quotientKerEquivOfRightInverse._proof_1 1 m6$_W4#8#7#6#5#4(5/
RingHom.quotientKerEquivOfRightInverse._proof_2 1 u2$_W4#4#3#2#1#0(5/
RingHom.quotientKerEquivOfRightInverse._proof_3 1 o2$_W4#4#3#2#1#0(5/
RingHom.toIntAlgHom._proof_1 1 t9!z8/
RingHom.toOpposite._proof_1 1 c1$Xb2#3#2.F.K(4/
RingHomClass.toLinearMapClassNNRat 1 pH!oH/
RingHomClass.toRingHom 1 c4$uj3#8#7$j4#8$f4#8$x5#8$Zp3#8$nq2#8$ku2#8#5(2(2(2(2(2(2$ep3#7$nW2#7$bx\
1#7$r~2#7$oq2#7$lu2#7#4(2(2(2(2(2(2$Xj4#8#7$f4#8$x5#8$Zp3#8$nq2#8$ku2#8#5(2(2(2(2(2$nW2#7$bx1#7$r\
~2#7$oq2#7$lu2#7#4(2(2(2(2(2$ho6#8#7#9$f4#8$x5#8$Zp3#8$nq2#8$ku2#8#5(2(2(2(2(2$nW2#7$bx1#7$r~2#7$\
oq2#7$lu2#7#4(2(2(2(2(2#6$nbA#9#8#7#5#4#6#3(7#2(8(5(5/
RingHomClass.toRingHom._proof_1 1 k1$ubA#6#5#4#2#1#3#0(7/
RingHomCompTriple.ids 1 z2!q2/
RingHomCompTriple.right_ids 1 z2!q2/
RingHomInvPair.comp_apply_eq₂ 1 u6!t6/
RingHomInvPair.triples₂ 1 o3!f3/
RingHomSurjective.ids 1 Z1!X1/
RingNorm.funLike._proof_1 1 w4$jcA#4#3.s4.u4#0(5/
RingSeminorm.exists_index_pow_le 1 eO&Yj1$G$0$P.vE(3.vE$zK$0.xL.vE(3$cA$0$g1$e1$v5#4(5(4/
RingSeminorm.funLike._proof_1 1 m4$a~2#4.Z1.i4.k4#0(5/
RingSeminorm.instZero._proof_1 1 b2&os9.z1(1/
RingSeminorm.ne_zero_iff 1 y3$i3.W1.a2!q3(3/
RingSeminorm.toRingNorm._proof_1 2 dP&mw3.zL#3.~L(3/2&lw3.vG.cN.eI!qJ!dP(5/
RingSubgroupsBasis.toRingFilterBasis._proof_3 1 h5$ap6#7.p2.Y4#3#0(5/
RingSubgroupsBasis.toRingFilterBasis._proof_6 1 xF$oqB#6,pDD.X3#2#1#0(6/
SModEq.mul 3 Z9$ZX4#8.Z4.u4.c5.Z6#5#4(7/3$ZX4#8.Z4.u4.c5.Z6#3#2(7/w4&Ys6#8#7#6.b6.g6!~C.d6.i6!wD(\
9/
SModEq.pow_mul_of_le 7 qI$x1.YI.dI!mI#2(4/d5&rm7#A#9#8$b4.iK#A.sK.xK.WL$rW1#A$nR#A$rI#A$xI#A.uM(2\
(2(2#6(3(6.aM!ZN!xN(7/f8$io1#B.rK.vT.bU(4/u5$za1#D.wR.hX1.tX1.oY1.iZ1.pZ1(7/x1$y_1#D.wR.zc1.~Z1.o\
Y1#6#1(7/G$y_1#D.wR.zc1.~Z1.oY1#7.oZ1(7/o7&sm7#B#A#9$m3$1.rK.rK$t3$1.rK$ax3.rK$uo3.rK$oc2.rK.lj1(\
2(2(2(3#7.mi1(6.oj1.mi1!nk1.rf1.ni1!vi1!hk1.sS!kg1!jl1(E/
SModEq.sub_mem 1 u6!n6/
SMulCommClass.continuousConstSMul 1 r5$sr3#7.Y3.Z2$ZmC#8#7.m2#5#4#1#0(7(4/
SMulCommClass.op_right 1 j6!c6/
SMulWithZero.compHom._proof_1 1 v7!o7/
SemiconjBy.add_left 2 i3$xo4#7#6#5#4#3(5/f1$vo4#7#6#2#5#4(5/
SemiconjBy.add_right 2 l3$vo4#8#7#6#5#3(5/e1$xo4#8#7#4#2#6(5/
SemiconjBy.inv_inv_symm_iff 1 z5$Yd4#4.g2.d2(3/
SemiconjBy.inv_symm_left_iff₀ 1 f5$Y1$K#5.u2.W4(3$K#5#3.W4(3$hcC#5#4#3(3#0(4/
SemiconjBy.mul_left 1 Z6!y5/
SemiconjBy.mul_right 1 c6!~5/
SemiconjBy.neg_one_left 1 f2$k2.m1.u1!Y2$xcA#3#2#0(3(4/
SemiconjBy.one_right 2 f4$sB#2.j1#0!Y4(4/1$k2.T.k1!Z2!g4(4/
SemiconjBy.units_inv_right 2 z4!y4/o3$Y1.e5$K#5.a5$n5#5#5#5.y1.t2.Y5(6(3$Wa4#5#4#2.a5.t2(5$WoB#5.\
k6.k2#3.Y5(5(4/
Semigroup.to_isAssociative 1 U$j1$fh3#0(1$Xp6$uC#1(1$dW3#1#0(2(2^^/
Semigroup.to_isLawfulIdentity 1 n2$WF$ty8#0(1$Yp6$fQ#1(1$xq6#1#0(2(2^^/
SemilatticeInf.instIsCodirectedOrder 1 j2$j1$cw1#0(1$gdA$vA#1(1$yv1#1#0(2(2^^/
SemilatticeSup.ofIsLUB._proof_3 1 W5$j1$m_1#0(1#1#2#3||#2#3$ZY2#4$_3#4$r2#4#3(2(2$j3#4$I#4(1$fJ#4\
(1#1$Y8#4$I#4(1$kN#4(1#0(4(5#2#1#0(2(4||#3#4#5$b3#6$_3#6$r2#6#5(2(2#2#0(4$b3#7$_3#7$r2#7#6(2(2#2#\
1(4$fdA$vA#8(1$wv2#8#7(2#6#5#4#3#2#1#0(9^^^^^^^^^/
SemilinearIsometryEquivClass.toSemilinearIsometryClass 1 uA$mdA#G#F#E#D#C#B#A.g4.l4#3#2#9#8#7#6#1\
!s6(H/
SemilinearMapClass.distribMulActionSemiHomClass 2 vE;gED/W1!uF/
SemilinearMapClass.instAddMonoidHomClass 1 oG!fG/
Seminorm.ball_add_ball_subset 3 lP.eQ/d1$hX1$0$x2$v4$wT(4/F$Y1.aH.mI!iJ!cR(4/
Seminorm.ball_eq_emptyset 4 hG$sn2#9#8#7#6#5#4.Y8(7/1&xH#2#1.Z8!hG(4/1$ZR.b8.z6!jG$clA#8#0(2(4/0$\
i5.t6.b8.z6!l9!lG(5/
Seminorm.ball_finset_sup_eq_iInter 2 vO$sn2#F#E#C#B#A.eM.pM(7/j7$Yt7$g3#2$Xx3$~W9#1#0#6;WW1D(8/
Seminorm.ball_smul_closedBall 2 eX1$sn2#C#B#A#9#8#7#1(7/6&cf8.YC.gA#5#6!jX1(5/
Seminorm.ball_zero' 2 _A$r3.~5$k2.~5.Z7$ckB#7#0.y5(3#1(4(2/8$qhA#6.Z2!cB(3/
Seminorm.ball_zero_absorbs_ball_zero 1 yR&ae1#A#8#7.nL#2(5/
Seminorm.ball_zero_eq_preimage_ball 1 aC$sr3.r2.Z6.d8!zB(4/
Seminorm.bound_of_continuous_normedSpace 6 rI$Xz6#5$0.~8.x3.s8#0.t9.nH!qI(9/x8&8/tD&YZ2$G$0$P#5(3\
$Y1$V$0$l2$0.~d1(2$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.yc1(2(2(2(2(2(3$G$0$t4$0$l5$0$m5$0$d6$0.yc1(2(\
2(2(2#5(3(4$V$0$l2$0.~d1(2$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.yc1(2(2(2(2(2(3#5(4$p5$0.yc1$e1.vd1#5(\
5#3(4.jc1#0(4/jB&ZZ2.sl1!qq1.Wm1#0.yl1$G$0$P#8(3(6/kD&aZ2#B$G$0$P.Wx1(3.gx1#1$G$0$P$E$0$0$0.tN.Wx\
1$G$0$P#B(3(6(3!YY2(6/0$x1.ny1.dz1!xz1!cY2(4/
Seminorm.comp._proof_1 1 jH$oi8#F#E#D#C.o7.m6.v7.u6#5#4#9#2#1#0(E/
Seminorm.finset_sup_apply 1 pR&Zs6.fE!cL.nM.zF!iP.jN!kP.wN(8/
Seminorm.instFunLike._proof_1 1 p4$a~2#6#4.l4.n4#0(5/
Seminorm.instZero._proof_1 1 p1&an2.V(1/
Seminorm.map_eq_zero_of_norm_eq_zero 1 eK&iQ.~9!dK.xF!pI(4/
Seminorm.mem_ball_zero 1 t6$i5.c2.t3.Y3!j5!s6(5/
Seminorm.mem_closedBall_zero 1 t6$i5.c2.t3.Y3!j5!s6(5/
Seminorm.neg_ball 2 ZK$i5.v7.YC.q7!tC!YK(5/0$i5.i7.v7.q7!tA!ZK(5/
Seminorm.of._proof_2 2 YC&bs6.k9.r9.l3!WA!WC.Y7!d9(7/0&as6.o5.x8.l3!r7!YC(5/
Seminorm.ofSMulLE._proof_1 5 zD&an1.d9$W9#A$rq1#A.uD(2$Y3#A%0$u3#A$iM#A$kJ#A$lJ#A$rL#A$~_1#A.uD(2\
(2(2(2(2(2(3(3!fD!vD.f9(5/_2&tm7.sE#4.d9.f9!zD.xA!jG(7/iN#0/_2&fm1.rR.jI.xA!dh1.f9!qe1(6/1$x1$~1$\
0.v7.f9$E$0$0$0.~M$G$0.wH.d9(3.xA(6(4$~1$0.v7$E$0$0$0.~M.d9.f9(6.xA(4$bd6$0.sH$e1!gL.f9.xA.d9!kM(\
8!eh1(4/
Seminorm.preimage_metric_ball 1 hH$WYA.~6$sn2#7#6#5#4#3#2#0(7(2/
Seminorm.rescale_to_shell_zpow 11 sC$sn2#B#A.a7#8#7#6#1(7/zD&c9.aL#7(2/WS&hw5.je1.zq1#8!qs1#7.yn1\
!tr1(7/1&gw5#8#7.yn1.Wk1$_5$0.i9.~j1$mA$0$v4.~j1.Y4&5.~j1#0(2(5(4$Y1$V$0.hn1.ex1$G$0.bi2.~j1(3(4$\
V$0.hn1.ex1.~j1(4$p5$0.i9$e1.hA.~j1(5&5.~j1#0(2(4.je1!rs1(8/1&fw5.je1.Wk1#8!ts1.ui1!Zl1(6/1&ew5.u\
d1.rg1.je1!qh1#8!ws1(6/xE&iw5#8#7.fs1.sY2$_5$0.i9.fs1$mA$0$v4.fs1.ex1!Za2(5(4$Y1$V$0.hn1.ex1$G$0.\
bi2.fs1(3(4$V$0.hn1.ex1.fs1(4$p5$0.i9$e1.hA.fs1(5!Za2(4.je1!jb2._x1.Xe1!my1.nw1$G$0.rm1.lw1(3$yS$\
0.nl1.fs1.lw1(4$_5$0.i9.lw1$mA$0$v4.lw1.Y4&d5.Xe1#1.lw1!my1(4(5(4(F/4$ol3$0.i9$e1!cp1#8.Xe1.Yt1$z\
oC#G$YeA#G$ye9#G$ve9#G$jeA#G.zb1(2(2(2(2#A(3$sn2#G#F._b1#D#C#B.Xt1(7!xb2(A/sH&pb1.fe1.Xe1.je1(3/t\
B&kw5.Yy1.Wa1.yZ1!zY3.qZ1#A.b~2!oW3(8/2&jw5.by2.Zy2.Z_2.g_2!W~2.Yy1.cW3!u~2.yZ1.qZ1.Wa1!hZ3(C/
Seminorm.smul_ball_preimage 2 wT$i5.nC.ZG.jC!uG!vT(5/0$i5.mB.nC.jC!uE!wT(5/
Seminorm.smul_ball_zero 3 XW1$ncC$0.lQ$e1$oU$0.dS$e1$pU$0.iS.mS$4$qW1$0$g1$e1$6(4(5(4#2.zH.hA!fU(\
8/3$i5.jC.ZH.mA!tH!aW1(5/0$i5.bA.jC.mA!bG!bW1(5/
SeminormFamily.basisSets_add 2 qS&W8#3#1(2/~7&h6#3(1/
SeminormFamily.basisSets_intersect 1 ie1$whC$0$4._2#9#3#7#1(7/
SeminormFamily.basisSets_neg 1 mY1!lY1/
SeminormFamily.basisSets_nonempty 1 y2$blA.b1.l1.n2!w2(4/
SeminormFamily.basisSets_smul_right 6 sb1$ydA#I#H#F#E.oX1.eY1#1#0(8/YI&A#4#2$G$0$P.qc1(3$Y1$V$0.z\
g1$m1$0%0$i2$0$u2$0.wi1(2(2(3$G$0$t4$0$l5$0$m5$0$d6$0.ph1(2(2(2(2.qc1(3(4$V$0.zg1$m1$0%0$i2$0$u2$\
0.wi1(2(2(3.qc1(4$p5$0.ph1$e1.qt1.qc1(5#0(4(4/x1&_q2.lg1#1(2/b1$xdA#H#G#E#D#C.jg1#A(7/w2$wy4#G.WT\
.gT.jx1$rdC#G.WT,hx1F(3$k2$H#G.Xf1$q1#G(1.jx1.gT(5,hx1F$wo2#G.gT.ix1(3#2(4(6/6$Y1.cP.XU!pU!yz1(4/
SeminormFamily.basisSets_univ_mem 3 ~D&8/w3$cj2.b1.XG.t1!pH(4/0!wH/
SeminormFamily.basisSets_zero 2 eO&un4#3#1.sL!aO(4/0$Y1.~J.uL!lM!eO(4/
SeminormFamily.filter_eq_iInf 3 mH!lH/uB!eT/zV!cz1/
SeminormFamily.withSeminorms_of_nhds 1 t9$me8#8.~4#3.Y6!f6$jl6#8.~4.W8(3!s9(7/
SeminormedAddGroup.disjoint_nhds 2 jE$_b1$S$S.a2(3/G$_f7#4.pE#1(3/
SeminormedAddGroup.disjoint_nhds_zero 2 g5$_b1$S$S.v2(3/r4!~9/
Semiring.toGrindSemiring._proof_12 1 y6!q6/
Semiring.toGrindSemiring._proof_5 1 u5$r3.~3!m5(2/
Semiring.toGrindSemiring._proof_6 1 l5$r3.y3!d5(2/
Semiring.toGrindSemiring._proof_7 1 m5$r3.y3!e5(2/
Semiring.toGrindSemiring._proof_8 1 ~5!s5/
Semiring.toGrindSemiring._proof_9 1 h4!Y4/
Semiring.toOppositeModule._proof_2 1 o1$kR#4#3#1#0.n1(5/
Semiring.toOppositeModule._proof_3 1 w1$fg1#4#3#0.t1.v1(5/
SeparatedNhds.of_isCompact_isCompact_isClosed 3 hE$mr2#D#A#9#5#4#3(6/0$x1.kD.YE.dE#5#4#3!pC(7/7$Y\
1.d3.y4$za8#8#7#5.c3#3(5!pE(4/
SeparatingDual.eq_zero_iff_forall_dual_eq_zero 1 wC$p4.b6!oC(2/
SeparationQuotient.instDist._proof_1 1 hA&sH.i1.z2!n3.f1.u1!s2!fA(7/
SeparationQuotient.instNormedSpace._proof_2 1 d4$xZ4#4#3#2#1#0(5/
SeparationQuotient.instNormedSpace._proof_3 1 j4$xZ4#4#3#2#1#0(5/
SeparationQuotient.instNormedSpace._proof_4 1 p5$yZ4#4#3#2#1#0(5/
SeparationQuotient.instUniformSpace._proof_6 3 q4!p4/C!W5/X1!_5/
SeparationQuotient.isInducing_mk 1 ~1$vy6#1.9#0.E.I!_1(6/
Set.Countable.ae_notMem 1 Y5$x1$F$d2$dF.f1.x1.z1.j1#1#3(6.l2(3.q1$ut8#5.f1.j1!n1#1#3(6!X5(4/
Set.Countable.biUnion_iff 1 q6$ymA#5#3.b2$YfA#5#3$zi3#6.n2#0(3$jvA#6.n2#0(3(2(2^(3/
Set.Countable.exists_eq_range 1 m4$iV.Y1.Z4#4!f4(4/
Set.Countable.measure_zero 2 j7$p4.f6!b7(2/C$Y1.o2.e4!d5!v7(4/
Set.EqOn.eventuallyEq_of_mem 1 m2$bi7#7#6#4#3#2#5#0#1(8/
Set.Finite.bddBelow 1 r2$ZC$bg2#0(1$wa8#1$WS#1#0(2(2$~e9#2(1$xn2#3(1$dfA#4#0(2$ffA$tS#5(1$zf2#5#4\
(2$~s9#5$WS#5#4(2#3(3$ts9#5#2(2#1#0(6^^^^^^/
Set.Finite.card_lt_card 1 n4&wm2._2.d3!c4.x2.a3!Y4!m4(7/
Set.Finite.cast_ncard_eq 3 b5$gn3$_I$qz2.O.Y2$hfA#2#1#0(3(5/0!b5/0$Wa7.O!c5(2/
Set.Finite.closure_biUnion 2 t5$wp5#5#3,b1F#3$H#4.W1.Z1#3#0(5#2#1(1^^(4/O$pfA#5#4#3#2#1.l6(6/
Set.Finite.coeSort_toFinset 1 n3!m3/
Set.Finite.encard_lt_top 2 q2$zp2$_I.g1.w1.S$em3!j2$Ya7(7/s4$zp2$_I.s3.i4.S$em3!X5!g7(7/
Set.Finite.exists_maximalFor 1 v2$vw2#7#2#1(3/
Set.Finite.fin_embedding 1 a8;W8F/
Set.Finite.iSup_biInf_of_monotone 3 zD$pZ6#A#C.e6#C#4#0#1(2^(4/Y2$pZ6#9#B.r1,WPB(4/tA!tQ/
Set.Finite.induction_on 2 i3$fp5#5#3#2(3/h2$uhA#9(1/
Set.Finite.isClosed_biUnion 1 q4$wp5#6#5.O#5$H#6,JH,MH#4#0(5#4#1(1^^(4/
Set.Finite.isCompact_biUnion 1 a8!Z8/
Set.Finite.measurableSet 1 a2$bfA#4#3#2#1$gfA#4#1#0(3(5/
Set.Finite.of_finite_image 1 b2$pjA#6#5#3#4(4/
Set.Finite.of_injOn 1 h2$lgA#7#6#4#3#5#2(6/
Set.Finite.toFinset_ofPred 2 a3#0/S!u3/
Set.Finite.union 2 q1$c6.V.b1!n1#1(4/C$c6.s1.v1!_1#0(4/
Set.Icc_inter_Icc 6 h5$h7.C.c2.W1$sX4#5.T#3#1(4(4/3$h7.C.h2.Z1$sX4#5.T#2#0(4(4/D$h7.C.v5.w1$sX4#5\
.T.m1.v1(4(4/n1$h7.C.s2$~fA#5.n2.m1(3$XgA#5.i1#3#2(4(4/g1$h7.C.v2.u5$ip5#5.R#1#0(4(4/Z6$bjA#5.p2.\
r2.v2(4/
Set.Icc_sdiff_Ioo_same 3 i7$r3.y4$Y1.y4.b6$mjA#4.W1#2#1(4#0(4(2/a1$r3.m7$Y1.m7.b6$wlA#4.W1#1#2(4#\
0(4(2/D!u8/
Set.Icc_sdiff_both 1 y5!r5/
Set.Ici_inter_Ici 1 u6$j1$iX4#0(1#1#2$ip5$vA#3(1$X~3#3#2(2#1#0(4^^^^/
Set.Ici_sdiff_Ioi_same 1 k4!d4/
Set.Ici_top 1 b1$j1$m_1#0(1$iq1#1$_3#1$r2#1#0(2(2(2$agA$vA#2(1$wv2#2#1(2$hq1#2$_3#2$r2#2#1(2(2#0(\
3(3^^^/
Set.Ico._proof_2 1 w2!n2/
Set.Ico_disjoint_Ico 1 _7$i3.b6._2!s7(3/
Set.Ico_eq_empty 1 x2$k2.Y1$R$e5#4,i2E#2#1(4(1$khB#4#3#2#1(4#0(4/
Set.Ico_insert_right 1 f4!Y4/
Set.Ico_subset_Icc_union_Ioo._to_dual_1 2 yN$tv2.gK.yK$k2.gK$Q.sM.uM(2$wo2#7#2.YF(3!xN(4(3/R$mM.g\
K.yK$k2.yK$Q.lO.yM(2$wo2#7#2.lF(3!tO(4(3/
Set.Ico_union_right 1 Y6!x5/
Set.Iic_sdiff_Iio 1 j5!c5/
Set.Iic_top 1 W1$j1$rN#0(1$iq1#1$_3#1#0(2(2$WgA$vA#2(1$oX1#2#1(2$hq1#2$_3#2#1(2#0(3(3^^^/
Set.Iio_subset_Iic_iff 1 g5$~d6#6#5#4#3#0(5/
Set.Iio_subset_Iio 1 k1$j1$rN#0(1#1#2$b3#3$_3#3#2(2#1#0(4$kgA$vA#4(1$oX1#4#3(2#2#1#0(5^^^^^/
Set.Infinite.encard_eq 1 q2!j2/
Set.Infinite.meas_eq_top 3 eG$Y1$wk1._A.xD.eE.nE.mF(5$o8#D.mE.lF(3$xp5#D.mE.lF(3$Y1$o8#D.mE.lF(3$\
gd9.aD#2#1(3$xuA#D.ZD#2#1(4#0(4(4/4$WM.w6.v8.t7!XA!iG(5/Z2!eI/
Set.InjOn.encard_image 1 n3$x6$_I.U.c2!g3(4/
Set.InjOn.injective_iff 3 u3$Yo2#A#B#8#2(4/I$Yo2#A#B#8#1(4/a1!d5/
Set.Ioc_subset_Ioc_iff 1 h7$_J$S$S$S^.r4#5#4#3(6/
Set.Ioc_union_Ioc_union_Ioc_cycle 1 dV;ZVF/
Set.Ioc_union_left 1 Y6!x5/
Set.Ioi_sdiff_Ioi 1 g5!Z5/
Set.Ioo_union_left 1 a6$YmA#4.o1.h1!x5(4/
Set.MapsTo.countable_of_injOn 1 k3$fgA#8#7#6#4#2(5/
Set.MapsTo.nonempty 1 t1$np5#6#5#4#3#2#1(6/
Set.MapsTo.restrict_inj 2 w5$wJ.h1.z3!p5(3/0$i5.n2.z3.h1!r4!w5(5/
Set.Nonempty.csSup_mem 1 m2$kfA#4#2#0(3/
Set.Subsingleton.measurableSet 1 W1$rfA#4#3#2#1$_gA#4#1#0(3(5/
Set.abs_sub_le_of_uIcc_subset_uIcc 3 c6$qh6#8.Y2#7!z5#2#1(6/f1$qh6#8.Y2#7!z5#4#3(6/w1$x1.n8.r8!d9\
#0(4/
Set.addActionSet._proof_3 1 h5!Y5/
Set.addCommSemigroup._proof_1 1 m1$j1$ak6#0(1$I#1(1$I#2(1$khA$vL#3(1$qz8#3#2(2#1#0(4^^^^/
Set.add_eq_zero_iff 1 yY1!xY1/
Set.biInter_and' 3 n6$WiA#5#4#3.m6(4/S$~hA#6#5.B.j7(4/C!o7/
Set.biInter_iUnion 1 p5$XiA#3#2#4.o5(4/
Set.biUnion_and' 3 n6$ciA#5#4#3.m6(4/S$biA#6#5.B.j7(4/C!o7/
Set.biUnion_insert 1 Y5!v4/
Set.biUnion_of_singleton 1 r6$r3.W2$i3._1.L!k6(3(2/
Set.card_image_of_inj_on 3 z8$r3.a5$zhA#7#6.k4#5#3#4#0(7(2/q3$x6$1.y2.Y3$rmA#6#4#3(3(4/1&gp3.Y3.y\
2!oC.p3!XC.q2!c9(7/
Set.compl_compl_image 1 v3!o3/
Set.compl_iInter₂ 1 w3!n3/
Set.compl_iUnion₂ 1 w3!n3/
Set.compl_ordConnectedSection_ordSeparatingSet_mem_nhds 1 W8$Y1.t4.l6!Y7!~7(4/
Set.compl_ordConnectedSection_ordSeparatingSet_mem_nhdsGE 4 d8$mr2#8#3.s5#1#4#0(6/1$x1.o4.d4!j5!e\
8(4/uU$mr2#O#J.db1#0#K#G(6/2$xd6#O.ha1#7#K#3!Zd1(6/
Set.compl_union_self 1 k2!d2/
Set.countable_ofPred_finite_subset 1 nD$fp5.dB#3!mD(3/
Set.countable_union 1 _6$i3.J.P!s6(3/
Set.disjoint_ordT5Nhd 6 q3!p3/xp1$Xx5#S#R#1#N(4/b1$Xx5#S#R#K#1(4/Y7$Y1.zp1.Zr1!or1!u~1(4/w3$x1.fY\
2.kY2!vY2!pZ2(4/n1$x1.Ya2.da2!ma2!bb2(4/
Set.disjoint_singleton 1 j3$i3.i1.p1!b3(3/
Set.disjoint_singleton_left 2 q6!m6/N$i3.i1.t1!a7(3/
Set.dual_ordConnectedSection 7 yB$Y1$dY1.c6.y8(2$dY1#5.x8(2$lt3.c6#5.z6$~r2.c6#5.y6(3.x8(5$Y1$dY1\
#5.x8(2.sC$WY4#5#4#3#1(4#0(4(4/a1#0/kA!mM/a8$Y1$dY1.kO.zS(2$dY1#7.yS(2$lt3.kO#7.xP$~r2.kO#7.wP(3.\
yS(5$Y1$dY1#7.yS(2.Yd1$WY4#7#6#5#2(4#0(4(4/t4#0/y2#0/W7$Y1$dY1.eX1.qj1(2$dY1#9.Ya1(2$lt3.eX1#9.tX\
1$~r2.eX1#9.sX1(3.Ya1(5$Y1$dY1#9.Ya1(2.ba1$WY4#9#8#7#4(4#0(4(4/
Set.dual_ordSeparatingSet 4 bC$h7.E.j8.t8$mv4.D#3.D,n7F$~r2#3.D,m7F(3.s8(6(4/r2$h7.E.vD.YE$mv4.D#\
3.D,n7F$~r2#3.D,m7F(3.XE(6(4/p2$zq5.D#3#3,n2F.j1#3$H#4.i2.l2#2#0(5$yq5#5#4.o3#1(4^^(6/L$zq5.D#3#3\
,x3F.j1#3$H#4.i2.l2#1#0(5$yq5#5#4._3#1(4^^(6/
Set.elim_preimage_pi 2 Z5$i3.g2.k2!s4(3/n7$ok8#8#7#5#6#4#3#0(7/
Set.embeddingOfSubset._proof_5 1 j6$cu5#8.x1#4#2!h6#3(6/
Set.embeddingOfSubset.match_1 1 o7#0$xB#9.w5#2(3$gm1#9.w5#2(3#1(3/
Set.embeddingOfSubset.match_3 1 w6#0$xB#8.Z5#2(3$gm1#8.Z5#2(3#1(3/
Set.empty_inter 1 p1$ejA#1.H#0$qh3#1#0(2(4/
Set.empty_union 1 n1$br5#1.H#0$qh3#1#0(2(4/
Set.encard_coe_eq_coe_finsetCard 1 m4!d4/
Set.encard_empty 1 x1$Y1.Q.V!p1!w1(4/
Set.encard_eq_top_iff 1 t4!m4/
Set.encard_eq_zero 1 k5$ljA#1#0(2/
Set.encard_image_le 3 Z3$umA#4#0#1(3/_1$Y1$F$_I.p1.q3(3$i1.i4.o1.m4(3$nhA#3.o1(2!z4(4/s2!o7/
Set.encard_singleton 1 W5$Y1$F$_I$X1$_I.X4.c2(3.f4(3$F$1.c2.z2(3$mY9$_I$~l3$wZC.c2(4!m3(4/
Set.encard_univ 1 a2!z1/
Set.eqOn_univ 1 g3$wV.b2.b2,Z1H^$xkA#4#0(2(3/
Set.eval_image_pi 1 z2$xw2.Z1.g2.i2!q2!y2(5/
Set.exists_mem_image 1 w4$i3.b1.t1!o4(3/
Set.exists_range_iff 1 w3$i3.X1.e1!o3(3/
Set.exists_seq_iSup_eq_top_iff_countable 1 aW1$ZfA#B#6#0#4(4/
Set.finite_neg 1 u3!n3/
Set.finite_subset_iUnion 1 h8$Y1.~5.b7!u7!g8(4/
Set.fintypeCard_eq_ncard 1 o2&zo1.W1.J!g2.N!w1(5/
Set.fintypeLTNat._proof_1 1 d2$r3.S$qs3#1#0(2(2/
Set.fintypeSep._proof_1 1 z3$r3.w1$x1$F$S.j1.v1(3.w1$eV.j1.v1(2!s3(4(2/
Set.forall_mem_image 1 n5$i3.W1.k1!f5(3/
Set.forall_mem_range 1 v3$i3.S.W1!n3(3/
Set.iInter_iInter_eq_or_left 1 s5!j5/
Set.iUnion_eq_range_psigma 1 cB!bB/
Set.iUnion_eq_univ_iff 1 h3$i3.L.c1!Z3(3/
Set.iUnion_iUnion_eq_or_left 1 s5!j5/
Set.iUnion_singleton_eq_range 1 n4$ql3#3#1.j1(3/
Set.iUnion₂_eq_univ_iff 1 k4$i3.Z1.w1!c4(3/
Set.iUnion₂_inter 1 y3!p3/
Set.iUnion₂_subset_iff 1 j3$i3.a1.l1!b3(3/
Set.image2_assoc 1 hC#4#2#1#0(3/
Set.image2_comm 1 p4!g4/
Set.image2_image_left 1 W8$tlB#8#6#1#4._7(5/
Set.image2_image_right 1 m8$ulB#8#7#2#4.k8(5/
Set.image2_left_identity 1 d4!W4/
Set.image2_range 1 h9!Y9/
Set.image2_right_identity 1 b4!_3/
Set.image2_singleton 1 j3!a3/
Set.image2_smul 1 i1$j1$q4$mcA#1#0(2$I#2(1$k3#2(1$kiA$uC#4(1#3$br6#4#3#2(3#1#0(5^^^^^/
Set.image2_union_left 1 w6!n6/
Set.image_add_left 2 o5!f5/P!c6/
Set.image_add_left' 2 r5;n5F/C!v5/
Set.image_compl_subset 2 X6$sB.X1.o4.f4$aq5#4#3#2#1.P#0(6(4/f1$c6$i1.X1.f4.k3(3$to4.X1$jN.X1$mf1.\
X1$tg1.X1$dq5#3(1(2(2(2$cu6.X1$vM.X1$~R.X1$jN.X1$mf1.X1$tg1.X1$dq5#3(1(2(2(2(2(2$YjA#3(1(3.S.Q(5$\
ijB#3.S.Q(3!y6(4/
Set.image_congr 3 w8#7#4#2(2/l3#6#3#1(2/8!gC/
Set.image_eq_iUnion 1 Y7$ql3#5#2.n2(3/
Set.image_iUnion 1 m7$b~B#7#1#0(3/
Set.image_id 1 q2!h2/
Set.image_id' 2 Z9$h~B#2.X1#0(3/8$i3.V.Y1!a9(3/
Set.image_image2_distrib 1 ~7!s7/
Set.image_injective 1 l2!k2/
Set.image_inter_mulSupport_eq 1 v4$j1$q4$YA$_l1#0(1#3#2|$k3#3(1#4#6|$niA#6#5$dN#4(1$pm1#4#3(2#2#1\
#0(7^^^^^^^/
Set.image_inter_support_eq 1 n4$h7.H.Z2.b1!g4(4/
Set.image_mul_left_Icc 1 _B$pp5#A#A.p8;sBD.W6(5/
Set.image_neg_eq_neg 1 r1$q4$aa8#0(1$k3#1(1$oiA$of1#2(1$tz8#2#1(2#0(3^^^/
Set.image_op_vadd 2 o8!n8/0!o8/
Set.image_pow_of_ne_zero._f 3 uH$ykA#D#B.xE#0(4/p2.zI$j8,r1H&i~1#5#0(2(2^/Q$zkA#C#A.xE.r7(4/
Set.image_sdiff_preimage 1 r3!i3/
Set.image_subset_iff._simp_1 1 l1$_y5#4#3#2#1#0(5/
Set.indicator_add_eq_left 3 h7$mr2#7.y5.t4#2#1#0(6/y3!XB/1!fB/
Set.indicator_add_eq_right 2 fB!YB/1!gB/
Set.indicator_apply_le' 1 t5#0/
Set.indicator_comp_of_zero 1 _9#0/
Set.indicator_compl_add_self_apply 6 g6$q6.n5$qF.m5#0(2(2/5$kA.W5!h6(2/R!Z7/S$zX4#6#3#1#0(4/7#0/E\
!w8/
Set.indicator_congr 1 e5$jeC#7.a3.a3$_6$S.a3(2.n3.n3.p3.y3!d5.v3.v3.d6(C/
Set.indicator_eq_self 1 y3$r~5#4.u3.M#0(4/
Set.indicator_eq_zero 1 w4$r~5#4.s4.M.W1(4/
Set.indicator_iUnion_apply 2 e8!d8/XC$kA.w6!bK(2/
Set.indicator_indicator 1 cL$j1$YA$pw1#0(1$I#2(1$I#3(1#4#4|$~kA#5$bz1#4(1$lb6#4#3(2#2#1#0(6^^^^^^/
Set.indicator_inter_support 1 q3$j1$YA$pw1#0(1$I#2(1#3#3|$_kA#4$bz1#3(1$lb6#3#2(2#1#0(5^^^^^/
Set.indicator_mul_right 1 Y8$_pB#5#4.d2.r2.r1.t2(6/
Set.indicator_preimage_of_notMem 2 n4$mlA#6#5,g4E#1#0(5/G!v4/
Set.indicator_self_add_compl_apply 6 q6$q6.x5$qF.w5#0(2(2/5$kA.g5!r6(2/H!Z7/P#0/A$zX4#6#3#1#0(4/E\
!w8/
Set.infinite_range_of_injective 1 Z3$Y1.U.X2!x2!Y3(4/
Set.infinite_univ_iff 1 y2!r2/
Set.injOn_iff_map_eq_zero 3 pE$dy5#G#I#A#6#4(5/K$dy5#G#I#A#6#2(5/X5!XK/
Set.injective_piecewise_iff 1 gG$i5.l5.X8.s2!v8!fG(5/
Set.insert_Ico_right_eq_Ico_succ_of_not_isMax 1 t5!l5/
Set.insert_sdiff_self_of_notMem 2 p4$pkA#4#2(2/w2$i3.c2.f2!c7(3/
Set.instMembership.hcongr_1 1 d1$svB$ZC$ZC$fu8#0$xn2#0(1(2^$ajA#2#1#0(6/
Set.inter_empty 1 p1$xX4#1#0.I$qh3#1#0(2(4/
Set.inter_iUnion₂ 1 y3!p3/
Set.inter_sdiff_right_comm 1 f4!Y4/
Set.inter_self 1 U$xX4#1#0#0$wgA#1#0(2(4/
Set.inv_Iio₀ 2 z8$bd5#5.X3#3#2(4/c1$Y1.h5.z4!t5!ZA(4/
Set.inv_Ioi₀ 1 b8$Y1._4.m4!g5!a8(4/
Set.inv_subset 1 X4$q4$Wy4#0(1$k3#1(1$k3#2(1$YlA$jH#3(1$Zk4#3#2(2#1#0(4^^^^/
Set.inv_subset_inv 1 k1$q4$Wy4#0(1$k3#1(1$k3#2(1$ZlA$jH#3(1$Zk4#3#2(2#1#0(4^^^^/
Set.involutiveNeg._proof_2 1 v3$j1$Za8#0(1$I#1(1$kjA$vL#2(1$sz8#2#1(2#0(3^^^/
Set.left_mem_Icc 1 d3$i3.N.W1!~2(3/
Set.left_mem_Ico 1 k3$i3.N.W1!c3(3/
Set.mem_accumulate 1 ~4$i3.p2.p1!t4(3/
Set.mem_add 1 d1$q4$dj6#0(1$k3#1(1$k3#2(1#3$ekA$of1#4(1$uz8#4#3(2#2#1#0(5^^^^^/
Set.mem_finsetProd 3 WM$cZB#9.fL.sG.vG#0(5/X3$Wp7#C#B#5#6#A#1.aF#4(8/ti1$wj1#N.no1.sZ2#C.wZ2.rs1!\
ob2!ua2(8/
Set.mem_iInter₂ 1 l3$i3.c1.n1!d3(3/
Set.mem_iUnion₂ 1 _3$i3.c1.t1!s3(3/
Set.mem_inv 1 U$q4$Wa8#0(1$k3#1(1#2$fkA$jH#3(1$Xr6#3#2(2#1#0(4^^^^/
Set.mem_inv_smul_set_iff 1 l7$i3.n2.x2!d7(3/
Set.mem_ordConnectedComponent_comm 1 b5$i5.P.n1.T!v2!a5(5/
Set.mem_ordConnectedComponent_trans 1 o3$oh3#7.s2.X3#5!f3!n3(6/
Set.mem_pow_iff_prod 1 s8$wu7.i1.t7.b4(3/
Set.mem_toFinset 1 a9!Z9/
Set.mem_uIcc 1 g5$i3.U.z1!Y5(3/
Set.mem_univ_pi 1 t4$i3.X1.i1!l4(3/
Set.mk_preimage_tprod._f 2 dO$mjB#A#9.mF#3#1(5/n6$WU.vO.rS.oO#0(4/
Set.monoid._proof_1 1 t1$j1$cj1#0(1$I#1(1$ZhA$uC#2(1$ki1#2#1(2#0(3^^^/
Set.monoid._proof_2 1 a2$j1$cj1#0(1$1$I#2(1$ahA$uC#3(1$ki1#3#2(2#1#0(4^^^^/
Set.mulActionSet._proof_2 1 r5$q4$j1$dj1#1(1$rb3#2#1#0(3#3#4$I#4(1$XhA$jH#6(1#5$li1#6#4(2$bW3#6#5\
#4#3(4#2#1#0(7^^^^^^^/
Set.mulActionSet._proof_3 1 m5$q4$j1$dj1#1(1$rb3#2#1#0(3$I#2(1$YhA$jH#4(1#3$li1#4#2(2$bW3#4#3#2#1\
(4#0(5^^^^^/
Set.mulIndicator_apply_eq_one 1 t1$j1$YA$_l1#0(1$I#2(1#3#3|#4$wiA#5$dN#4(1$pm1#4#3(2#2#1#0(6^^^^^\
^/
Set.mulIndicator_apply_eq_self 1 i4$j1$YA$_l1#0(1$I#2(1#3#3|#4$viA#5$dN#4(1$pm1#4#3(2#2#1#0(6^^^^\
^^/
Set.mulIndicator_eq_self 1 a6$j1$YA$_l1#0(1$I#2(1#3#3|$xiA#4$dN#3(1$pm1#3#2(2#1#0(5^^^^^/
Set.mulIndicator_mulIndicator 5 jE$jL#7.e8.n7$nm3#7.w7.b8.n7.t7;ZEF(6(4/t1$q6.zC$Zc2.wC.yC#1(3(2/\
K$jL#7.e8.t7$uc6#7.w7.b8.n7.t7;cGF(6(4/w2$q6.uI$kk1.j9.Y7#1(3(2/T$jL#6.u5.b5$uc6#6.g5.r5.~4.b5;sJ\
F(6(4/
Set.mulIndicator_mulSupport 1 p1$j1$YA$_l1#0(1#2#2|$WjA#3$dN#2(1$pm1#2#1(2#0(4^^^^/
Set.mulOneClass._proof_1 1 m1$j1$hb1#0(1$I#1(1$chA$uC#2(1$Xb1#2#1(2#0(3^^^/
Set.mulOneClass._proof_2 1 m1$j1$hb1#0(1$I#1(1$dhA$uC#2(1$Xb1#2#1(2#0(3^^^/
Set.mulSupport_mulIndicator 1 Y6$j1$YA$_l1#0(1$I#2(1#3#3|$omA#4$dN#3(1$pm1#3#2(2#1#0(5^^^^^/
Set.ncard_eq_zero 2 y2$~x2.G.O(2/d3!z5/
Set.ncard_image_le 1 i6$c6$~1$_I$ab6.l5.l4(4.U$nz5.P.T(2!h6(4/
Set.ncard_le_ncard 1 z5$c6$~1$_I$ab6.Y5.e4(4.V$nz5.S.U(2!y5(4/
Set.ncard_pos 3 x2$Zh2.Q(1/W3$i3.W4.V$ngB#2#1(2(3/1!z5/
Set.ne_univ_iff_exists_notMem 2 e2$ukB#1.c2(2/Z1$XH.n2.X1!a3(3/
Set.neg_singleton 1 h3!a3/
Set.nonempty_Ioo._simp_1 1 c1$nfB#4#3#2#1#0(5/
Set.nonempty_iInter_Iic_iff 2 Y8$YjB#5#4#2.W8(4/l1$i3.p8.r8!h9(3/
Set.nonempty_iff_ne_empty._simp_1 1 U$mgB#1#0(2/
Set.nonempty_iff_univ_nonempty 1 h1$cr5#1#0(2/
Set.nontrivial_coe_sort 1 ZD$i3.B.m1!xC(3/
Set.not_injOn_infinite_finite_image 3 e1$wfA#4.S#0(3/E$cgA#6#3#2(3/Z9$dX1.z6,_8F;oAF$x1$R.t6(1$R,\
_8F(1$XH.t6,_8F;s9F(3#0(4(4/
Set.not_subset 1 o3$mi2.W1.Z1(2/
Set.not_subset_iff_exists_mem_notMem 1 m3$elA#2#1#0(3/
Set.ofPred_forall 1 Z2$sB,Y1F.S.G$YiA#2#1#0(3(4/
Set.ordConnectedProj_eq 3 n7$gkA#5#4#3#1(4/2$x1.X3.v2!z3!p7(4/b1.X8/
Set.ordConnected_of_uIcc_subset_left 1 j7$oh3#8.t2.n4#6!W7!i7(6/
Set.ordT5Nhd_mem_nhdsSet 2 k9$mr2#8#4.z6#2#1#0(6/1$x1.v5.k5!q6!l9(4/
Set.pairwise_insert_of_symm 2 i5$boA#8#2#1#5#0(5/P!a6/
Set.piMap_image_pi_subset 1 o3$mgA.W1.O.j1.y1.d1!n3(6/
Set.piMap_image_univ_pi 1 h3$lg1.i2(1/
Set.pi_if 3 tJ$p4.uE$c6,nHD,zGD,gJD#4#2#1#0(7(2/f3#0/0$p4._J$c6,ZLD,wKD,ZMD#3#2#1!XN(7(2/
Set.pi_univ_Icc 1 p8!_7/
Set.piecewise_insert 4 u5$neC.p1.p4.y2.r4.a3.c3.e3!g5(8/z9$r3.pD$Y1.pD.oD$Xx1.mD.oD#1(3#0(4(2/W1#\
1/j1$q6.pD$Wx1.mD.oD#1#0(4(2/
Set.piecewise_preimage 3 mA$q6.w6$wq5#8.t3#6#1#0(5(2/m1$p4.Y9#0(2/0#0/
Set.piecewise_same 3 o3!f3/d1#0/6!x4/
Set.preimage_add_const_Ioi 1 d5$iW2#6.j1(2/
Set.preimage_add_left_singleton 1 f5!Y5/
Set.preimage_const_add_Iio 1 d4$vm1#6.j1(2/
Set.preimage_const_add_Ioi 1 d4$vm1#6.j1(2/
Set.preimage_eq_iff_eq_image 1 f4$fq4.V.g1#1.c1!Z4(5/
Set.preimage_iUnion₂ 1 Z4!w3/
Set.preimage_image_preimage 1 d3!W3/
Set.preimage_inl_image_inr 1 x6$q6.y4$Ze4#4#3#0#1(4(2/
Set.preimage_inr_image_inl 1 x6$q6.y4$Ye4#4#3#0#1(4(2/
Set.preimage_inter_range 1 X2$xe1.j1.m1$Yo2#3#4#2#0(4(3/
Set.preimage_mul_const_Ioc_of_neg 1 W8!t7/
Set.preimage_range_inter 1 Z3!y2/
Set.preimage_sUnion 1 u4!n4/
Set.preimage_singleton_false 1 w3$i3.l1.R!o3(3/
Set.preimage_singleton_true 1 s3$i3.j1.P!k3(3/
Set.preimage_vadd 1 j2$q4$YA$wh4#1(1$hj6#2#1$fW1#2$eQ#2#0(2(2(3#3$yn2#3(1$slA$of1#5(1#4$rz8#5#3(2\
$xz8#5#4$fW1#5$eQ#5#3(2(2#2(4#1#0(6^^^^^^/
Set.prodMap_image_prod 1 Xj1$Y1.yh1.xh1$cJ.vh1.xh1#3(3#1(4/
Set.prod_eq_empty_iff 3 e4.a4/x1.W6/S.z6/
Set.prod_image_image_eq 1 oF.iF/
Set.prod_subset_prod_iff 4 s7$Y7.y6.W7$ngA#6#5#4#2#0(5$rgA#6#5#4#2#0(5(4/i7$oh3#9#7.uD#6!YF$_hA#9\
#8#6#4(4(6/t2$ww2#8#5.XG#4!wH$cmA#9#8#6#4(4(6/Z2$q6.fA$Wx1.XA.eA!kJ!vJ(4(2/
Set.projIcc_of_le_left 2 b7$o_2#6.o4#4.z4$ca6#6._1#3#1#4#0(6(5/0.Y4/
Set.projIcc_of_mem 1 y6#0/
Set.projIcc_of_right_le 1 _6.Y4/
Set.range_eq_empty_iff 2 y3$wJ.l2.M!r3(3/1$i5.M.V.P!z3!b2(5/
Set.range_eq_singleton_iff 1 kA$Yd4#6#2#0(3/
Set.range_id 1 U$tx7#0#0.B!T(4/
Set.range_injOn_strictMono_of_wellFoundedLT 3 iO!hO/R$_z2#I.zM.q9.nN.kN#0#5(7/0$~m3#I.xD.zM.nN.kN\
#1!eP(7/
Set.range_list_get 1 j5!c5/
Set.range_piecewise 6 WB$Y1.a9._8$xe1.Z9._8$sB#9.s7.X9!qA(4(3#0(4/q2#0/8$Y1._B.vB$xe1.zB.vB$sB#9.\
s7.xB!sD(4(3$k2.vB.hC!nC!rD(4(4/c5!zI/b3!cM/7!iM/
Set.range_subset_singleton 1 z4$ZjB#3#2#1.x4(4/
Set.range_unique 1 i3$p4.m1!a3(2/
Set.right_mem_Icc 1 l3$i3.N.W1!d3(3/
Set.sUnion_eq_univ_iff 1 j3$i3.H.j1!b3(3/
Set.sdiff_singleton_eq_self 1 e4$k2.W3.i3!p3#0(4/
Set.self_mem_Ici 1 x1$Y1.K.X1!i1!u1(4/
Set.self_mem_Iic 1 t1$j1$rN#0(1#1$Xr5#2#1#0(3^^^/
Set.self_mem_ordConnectedComponent 2 p4!i4/1$i5.O.l1.R!p2!q4(5/
Set.self_notMem_Iio 1 X2$kA.L!y1(2/
Set.self_notMem_Ioi 1 h2$j1$rN#0(1#1$amA#2#1#0(3^^^/
Set.semigroup._proof_1 1 p1$j1$fh3#0(1$I#1(1$I#2(1$I#3(1$bhA$uC#4(1$dW3#4#3(2#2#1#0(5^^^^^/
Set.singleton_one 1 Q$q4$pr9#0(1$bmA$jH#1(1$zbC#1#0(2(2^^/
Set.singleton_prod 1 pH$WZ6#5.v4#0(3/
Set.smulZeroClassSet._proof_1 1 ~3!_3/
Set.subset_eq_empty 1 Z2$zp5#4#2!Y2(3/
Set.subset_eval_image_pi 1 kB#0/
Set.subset_iInter₂_iff 1 j3$i3.c1.m1!b3(3/
Set.subset_image_sdiff 1 Z5$Y1.g1.q1!h2!Y5(4/
Set.subset_range_iff_exists_image_eq 1 n2$qiA#4#3#2#1#0(5/
Set.subsingleton_singleton 1 d2!c2/
Set.toFinset_ofPred 1 n4$Xk3#5#4#3#2#0(5/
Set.uIcc_of_ge 2 w4$gz2#4.f1#2#1#0(5/Z1$o_2#4.W2#2#1#0(5/
Set.uIcc_of_le 2 w4$kZC#4.f1#2#1#0(5/Z1$wg4#4.W2#2#1#0(5/
Set.uIcc_self 2 z3$_l3#2.v1#0(3/K$zn3#2.i2#0(3/
Set.uIoc_eq_union 2 p7$smA#5.t2.w2$lp5#5.q2#3#2#2#3#1#1(8(4/s2$dY4#5.t2.w2$lp5#5.q2#2#3#3#2#1#1(8\
(4/
Set.union_sdiff_cancel_left 1 Y3$ggB.T$Xu1.T$vW2.T$d9.T$y8.T$_8#3(1(2(2(2(2$wa2#3(1#2#1#0(6/
Set.univ_set_of_isEmpty 1 f4$zgA.7.Q$mmA.7$jv5.7$tmA#1#0(2(2(2.c1$wkA.7.c1(2(5/
Set.zero_smul_set 2 y5$pp5#5#5#1#0.p4(5/9!z5/
SetCoe.ext_iff 1 ~2$ZvA#3.R#1#0(4/
SetLike.coe_eq_coe 1 b2$au5#4.m1#1#0(4/
SetLike.coe_eq_coe._simp_1 1 c2$joB#4.o1#1#0(4/
SetLike.coe_ssubset_coe 2 f8$kg1.k2.d4.p2.i4!d7!X8(6/1$i5.u1.q2.Z2!x3!g8(5/
SetLike.ext_iff 1 y1$_mA#4#3#2#1#0(5/
SetLike.isCoatom_iff 2 rA$lb2.k4.c7(2/j8$x1$F$S.eE.nE(3.oE$eV.eE.nE(2!xI(4/
SetLike.le_def 1 W5$i3.P.m1!u4(3/
SetLike.lt_iff_le_and_exists 1 Z5$WU.f2.Z2.j1!y4(4/
SetRel.left_subset_comp 1 k2!d2/
Setoid.completeLattice._proof_7 1 M$mwC#0(1/
Setoid.completeLattice._proof_8 1 m1$X_B#0(1/
Setoid.mk_eq_top 1 l3$i3.q1.j2!d3(3/
ShortFLT.Library.D 57 gF&wf4#F#E#1#5#3!tE(6/a4&xf4#3#G#1#F#0(5/W3&yf4#3#H#1#G#0(5/x1&zf4#E#D#3#2(\
4/p1&_f4#F#E#4#3(4/W4&~f4#D#C#B#6(4/u1&Wg4#G#H#3#2(4/s2$o~1/qM&Yg4#L#0#K(3/0&Xg4#L#K#J#E!cv1(5/_3\
$k6$V$2$l2$2$W4$2$Z6$2$WB(2(2(2#S.f1(4$V$2$l2$2$W4$2$Z6$2$WB(2(2(2.f1#S(4$s5$jI$2$WB#S.f1#O(5$V$2\
$l2$2$W4$2$Z6$2$WB(2(2(2#S.f1(4$hC,f1H&Zg4#T#0#L#K#J#F#1(7(2^$V$2$l2$2$W4$2$Z6$2$WB(2(2(2.f1#S(4$\
hC,f1H&ag4#T#0#L#K#J#F#1(7(2^(6/W3$x1.Z~1.e~1!p~1!cW2(4/W5&bg4#R#5#3(3/a6$pX8.ge2.jf2(2/2$x1.ke2.\
~d2!~e2!lh2(4/~4$k6$V$2$l2$2$W4$2$Z6$2$WB(2(2(2#c1.f1(4$V$2$l2$2$W4$2$Z6$2$WB(2(2(2.f1#c1(4$s5$jI\
$2$WB#c1.f1#Y1(5$V$2$l2$2$W4$2$Z6$2$WB(2(2(2#c1.f1(4$hC,f1H&cg4#d1#0#V#U#T#P#B#3#2#1(A(2^$V$2$l2$\
2$W4$2$Z6$2$WB(2(2(2.f1#c1(4$hC,f1H&dg4#d1#0#V#U#T#P#B#3#2#1(A(2^(6/X5$nd3$1$Xu2$g5$yp1(4/D&rm1.x\
h2#f1#a1.qh2!~r2(5/u1&eg4/Z3&fg4#V#9#7#U#D#C#F#E(8/x3$o~1/c3$x1.nX3.qX3!yX3#0(4/2$Y1.z_2.n~2!y~2!\
YY3(4/0$x1.z_2.Y~2!f~2!ZY3(4/f7&gg4#F#B#D#5#0(5/k9&hg4#3#F#D#1#0(5/t2$Y1.dr3.br3!mr3#0(4/1$x1.dq3\
.lp3!pq3!sr3(4/yD&ig4#3#C#1#U#0(5/Z2&jg4#D#V#I#6(4/r1$db8$2$lH.Zs3#E.zX4#1(6/q9&kg4#F(1/e1&lg4#F#\
X1#h1#C(4/g2&mg4#I#a1#k1#2(4/Z2&ng4#K#c1#P#D(4/8$waB.Wr4.kr4!ys4(3/w3&og4#3#P#1#h1#0(5/lI&qg4#l1#\
T#A#9#C#B(6/0&pg4#T#l1#v1#D#C#A!lj5(7/k7&rg4#U#D#C(3/o5&ug4#3#E#G#1!bw5(5/WX1&tg4#Y1#A#C#6#3#1(6/\
w6&sg4#_1#3#F#0(4/M&yw3#C(1/3&yw3#B(1/A#u1#A#C#3#F.Zs3!ww5;Xv6F!px6!kY7!pZ7(A/u6&vg4#3#O#1#M#0(5/\
o1&wg4#P#N#A#9(4/i1&xg4#R#P#Z1#H(4/W2&yg4#U#S#c1#2(4/j4&_g4#f1#d1#A#9#C#B(6/0&zg4#f1#d1#n1#D#C#A!\
yp7(7/o4&Xh4#3#C#A#1!Zu7(5/c5&Wh4#g1#8#6#4#D#C(6/j8&~g4#o1#D#B#0(4/8&yw3#7(1/9#i1#8$E$2$2$2.r6.Zs\
3#6(6.Xq7#B.aq7!vu7!Yy7!tz7!bc8;sc8F(A/
ShortFLT.Library.D._proof_1_1 1 pF&ps4,W7F#0.X2#2#1$nL.h1.W1(2(6/
ShortFLT.Library.D._proof_1_10 1 m9&jY5#1#0(2/
ShortFLT.Library.D._proof_1_11 1 eH&xi5#2#3#1#0(4/
ShortFLT.Library.D._proof_1_12 1 WF&_d6#1#2#0#3#4(5/
ShortFLT.Library.D._proof_1_13 1 aA&cs6#1#0#3#2(4/
ShortFLT.Library.D._proof_1_14 1 n4&_a7#1#0#3#2(4/
ShortFLT.Library.D._proof_1_15 1 yM$2$V$2$sF,BH#0(4$x1$V$2$sF$X1$2$u1,OI(3$X1$2$u1$aW1#1(1(3(4$V$\
1$o4,OI$aW1#1(1(4$uu3,OI$aW1#1(1(2$hv3$2$ie2,BI#1$X1$2$u1$aW1#1(1(3#0$lx4#1(1(7(4^^/
ShortFLT.Library.D._proof_1_16 1 _d1$2$2$F$2$k1$2$2$2,AI$M$2$2$2,JI#1#0(6,W1I(6,c1I(3$R$Q$F$2$k1$\
2$2$2,AJ#2,W1J(6,n1J(3$F$2$k1$2$2$2,AJ#1,W1J(6,n1J(3(2(1$F$2$k1$2$2$2,AK#3,W1K(6,c1K(3$pf3$F$2$k1\
$2$2$2,AK#3,W1K(6,c1K(3$F$2$k1$2$2$2,AK#3,W1K(6,n1K(3$Wj1#3(1$F$2$k1$2$2$2,AK#3,W1K(6,n1K(3#1$Y7$\
F$2$k1$2$2$2,AL#4,W1L(6,n1L(3$F$2$k1$2$2$2,AL#3,W1L(6,n1L(3&eH$k1$2$2$2,AL#4,W1L(6#0(2$k6$F$2$k1$\
2$2$2,AL#3,W1L(6,c1L(3$F$2$k1$2$2$2,AL#3,W1L(6,n1L(3$F$2$k1$2$2$2,AL#3,W1L(6,n1L(3$Wj1#3(1$F$2$k1\
$2$2$2,AL#3,W1L(6,c1L(3$k6$V$2$sF$t2$2$2$2,l2M$M$2$2$2,JM#5#4(6,W1M(6$M$2$2$2,JM$M$2$2$2,JM$t2$2$\
2$2,l2M#5,W1M(6$t2$2$2$2,l2M#4,W1M(6(6,n1M(6(4$~1$2$qA$M$2$2$2,JM$M$2$2$2,JM$t2$2$2$2,l2M#5,W1M(6\
$t2$2$2$2,l2M#4,W1M(6(6,n1M(6$t2$2$2$2,l2M$M$2$2$2,JM#5#4(6,W1M(6(4$F$2$k1$2$2$2,AM#4,W1M(6,n1M(3\
$xy1$t2$2$2$2,l2M$M$2$2$2,JM#5#4(6,W1M(6$M$2$2$2,JM$M$2$2$2,JM$t2$2$2$2,l2M#5,W1M(6$t2$2$2$2,l2M#\
4,W1M(6(6,n1M(6(2$V$2$sF$t2$2$2$2,l2M$M$2$2$2,JM#5#4(6,W1M(6$M$2$2$2,JM$M$2$2$2,JM$t2$2$2$2,l2M#5\
,W1M(6$t2$2$2$2,l2M#4,W1M(6(6,n1M(6(4$fb1$k1$2$2$2,AN#5,W1N(6,n1N&_o1$k1$2$2$2,AN#5,W1N(6#1(2&tgA\
$t2$2$2$2,l2N$M$2$2$2,JN#6#5(6,W1N(6$t2$2$2$2,l2N#6,W1N(6$t2$2$2$2,l2N#5,W1N(6#0$k1$2$2$2,AN#6,W1\
N(6#2$k1$2$2$2,AN$M$2$2$2,JN#6#5(6,W1N(6#4$k1$2$2$2,AN#5,W1N(6#1#5$nL#5,W1N(2#6$nL$M$2$2$2,JN#6#5\
(6,W1N(2$nL#6,W1N(2(F(4^$~1$2$qA$M$2$2$2,JM$M$2$2$2,JM$t2$2$2$2,l2M#5,W1M(6$t2$2$2$2,l2M#4,W1M(6(\
6,n1M(6$t2$2$2$2,l2M$M$2$2$2,JM#5#4(6,W1M(6(4$fb1$k1$2$2$2,AN#5,W1N(6,n1N&_o1$k1$2$2$2,AN#5,W1N(6\
#1(2&ugA$t2$2$2$2,l2N#6,W1N(6$t2$2$2$2,l2N#5,W1N(6$t2$2$2$2,l2N$M$2$2$2,JN#6#5(6,W1N(6#0$k1$2$2$2\
,AN#6,W1N(6#2$k1$2$2$2,AN$M$2$2$2,JN#6#5(6,W1N(6#4$k1$2$2$2,AN#5,W1N(6#1#5$nL#5,W1N(2#6$nL#6,W1N(\
2$nL$M$2$2$2,JN#6#5(6,W1N(2(F(4^(6^$F$2$k1$2$2$2,AL#3,W1L(6,n1L(3&eH$k1$2$2$2,AM#4,W1M(6#0(2^(6(4\
(1^(4&yH$k1$2$2$2,AL#4,W1L(6#0$t2$2$2$2,l2L#4,W1L(6#4$nL#4,W1L(2(5=^^^^/
ShortFLT.Library.D._proof_1_17 1 fM$2$2$F$2$k1$2$2$2,AI$M$2$2$2,JI$E$2$2$2,SI,a1I#0(6#1(6,a1I(6,n\
1I(3&zgA$k1$2$2$2,AJ$M$2$2$2,JJ$E$2$2$2,SJ,a1J#1(6#2(6,a1J(6#0$k1$2$2$2,AJ#2,a1J(6$pu3,a1J#1#2(3$\
t2$2$2$2,z1J#2,a1J(6#2$nL#2,a1J(2(7^^^/
ShortFLT.Library.D._proof_1_18 1 nD&lw5#4#2#3#1(4/
ShortFLT.Library.D._proof_1_19 1 XC$k6$V$2$sF.j4$M$2$2$2.a3$E$2$2$2.Z1#4#2(6$E$2$2$2.Z1#3#1(6(6(4\
$~1$2$qA$M$2$2$2.a3$E$2$2$2.Z1#4#2(6$E$2$2$2.Z1#3#1(6(6.j4(4$s5$xy1.j4$M$2$2$2.a3$E$2$2$2.Z1#4#2(\
6$E$2$2$2.Z1#3#1(6(6(2$V$2$sF.j4$M$2$2$2.a3$E$2$2$2.Z1#4#2(6$E$2$2$2.Z1#3#1(6(6(4$hC,j4H&ez7#5#3#\
4#2#0#1(6(2^$~1$2$qA$M$2$2$2.a3$E$2$2$2.Z1#4#2(6$E$2$2$2.Z1#3#1(6(6.j4(4$hC,j4H&fz7#5#3#4#2#0#1(6\
(2^(6/
ShortFLT.Library.D._proof_1_2 1 jI&df8#0#2#1#3#4(5/
ShortFLT.Library.D._proof_1_20 1 na1$2$2$Q$F$2$k1$2$2$2,BI#1,LI(6,RI(3$F$2$k1$2$2$2,BI#0,LI(6,RI(\
3(2$k6$F$2$k1$2$2$2,BJ$M$2$2$2,k1J#2#1(6,LJ(6,k3J(3$F$2$k1$2$2$2,BJ$M$2$2$2,k1J#2#1(6,LJ(6,RJ(3$F\
$2#2$M$2$2$2,k1J$t2$2$2$2,t1J$M$2$2$2,k1J#2#1(6,LJ(6$t2$2$2$2,t1J$d1$2$2$2,b2J#2#1(6,LJ(6(6(3$Wj1\
$M$2$2$2,k1J#2#1(6(1$F$2$k1$2$2$2,BJ$M$2$2$2,k1J#2#1(6,LJ(6,k3J(3$k6$F$2$k1$2$2$2,BK$d1$2$2$2,b2K\
#3#2(6,LK(6,k3K(3$F$2$k1$2$2$2,BK$d1$2$2$2,b2K#3#2(6,LK(6,RK(3$F$2#3$M$2$2$2,k1K$t2$2$2$2,t1K$M$2\
$2$2,k1K#3#2(6,LK(6$t2$2$2$2,t1K$d1$2$2$2,b2K#3#2(6,LK(6(6(3$Wj1$d1$2$2$2,b2K#3#2(6(1$F$2$k1$2$2$\
2,BK$d1$2$2$2,b2K#3#2(6,LK(6,k3K(3&lp8$k1$2$2$2,BL$d1$2$2$2,b2L#4#3(6,LL(6#0$k1$2$2$2,BL$M$2$2$2,\
k1L#4#3(6,LL(6#1$t2$2$2$2,t1L$M$2$2$2,k1L#4#3(6,LL(6#4#3$nL$M$2$2$2,k1L#4#3(6,LL(2$t2$2$2$2,t1L$d\
1$2$2$2,b2L#4#3(6,LL(6$nL$d1$2$2$2,b2L#4#3(6,LL(2(A^$F$2$k1$2$2$2,BK$d1$2$2$2,b2K#3#2(6,LK(6,RK(3\
$fb1#4$M$2$2$2,k1L$t2$2$2$2,t1L$M$2$2$2,k1L#4#3(6,LL(6$t2$2$2$2,t1L$d1$2$2$2,b2L#4#3(6,LL(6(6&mp8\
$k1$2$2$2,BL$M$2$2$2,k1L#4#3(6,LL(6#1$k1$2$2$2,BL$d1$2$2$2,b2L#4#3(6,LL(6#0$t2$2$2$2,t1L$M$2$2$2,\
k1L#4#3(6,LL(6#4#3$nL$M$2$2$2,k1L#4#3(6,LL(2$t2$2$2$2,t1L$d1$2$2$2,b2L#4#3(6,LL(6$nL$d1$2$2$2,b2L\
#4#3(6,LL(2(A&np8$k1$2$2$2,BL$M$2$2$2,k1L#4#3(6,LL(6#1$k1$2$2$2,BL$d1$2$2$2,b2L#4#3(6,LL(6#0$t2$2\
$2$2,t1L$M$2$2$2,k1L#4#3(6,LL(6#4#3$nL$M$2$2$2,k1L#4#3(6,LL(2$t2$2$2$2,t1L$d1$2$2$2,b2L#4#3(6,LL(\
6$nL$d1$2$2$2,b2L#4#3(6,LL(2(A(4^(6^$F$2$k1$2$2$2,BJ$M$2$2$2,k1J#2#1(6,LJ(6,RJ(3$k6$V$2$sF$M$2$2$\
2,k1K$t2$2$2$2,t1K#3,LK(6$t2$2$2$2,t1K#2,LK(6(6$t2$2$2$2,t1K$M$2$2$2,k1K#3#2(6,LK(6(4$~1$2$qA$t2$\
2$2$2,t1K$M$2$2$2,k1K#3#2(6,LK(6$M$2$2$2,k1K$t2$2$2$2,t1K#3,LK(6$t2$2$2$2,t1K#2,LK(6(6(4$F$2#3$M$\
2$2$2,k1K$t2$2$2$2,t1K$M$2$2$2,k1K#3#2(6,LK(6$t2$2$2$2,t1K$d1$2$2$2,b2K#3#2(6,LK(6(6(3$xy1$M$2$2$\
2,k1K$t2$2$2$2,t1K#3,LK(6$t2$2$2$2,t1K#2,LK(6(6$t2$2$2$2,t1K$M$2$2$2,k1K#3#2(6,LK(6(2$V$2$sF$M$2$\
2$2,k1K$t2$2$2$2,t1K#3,LK(6$t2$2$2$2,t1K#2,LK(6(6$t2$2$2$2,t1K$M$2$2$2,k1K#3#2(6,LK(6(4$dL$F$2#4$\
M$2$2$2,k1L$t2$2$2$2,t1L$M$2$2$2,k1L#4#3(6,LL(6$t2$2$2$2,t1L$d1$2$2$2,b2L#4#3(6,LL(6(6(3$hC,k3L&a\
iA$k1$2$2$2,BL$M$2$2$2,k1L#4#3(6,LL(6#1$t2$2$2$2,t1L#4,LL(6$t2$2$2$2,t1L#3,LL(6$t2$2$2$2,t1L$M$2$\
2$2,k1L#4#3(6,LL(6#0$k1$2$2$2,BL#4,LL(6#2<0Q$k1$2$2$2,BL#3,LL(6#2<1Q#4#3$nL$M$2$2$2,k1L#4#3(6,LL(\
2$nL#4,LL(2$nL#3,LL(2(F(2(2^$~1$2$qA$t2$2$2$2,t1K$M$2$2$2,k1K#3#2(6,LK(6$M$2$2$2,k1K$t2$2$2$2,t1K\
#3,LK(6$t2$2$2$2,t1K#2,LK(6(6(4$dL$F$2#4$M$2$2$2,k1L$t2$2$2$2,t1L$M$2$2$2,k1L#4#3(6,LL(6$t2$2$2$2\
,t1L$d1$2$2$2,b2L#4#3(6,LL(6(6(3$hC,k3L&biA$k1$2$2$2,BL$M$2$2$2,k1L#4#3(6,LL(6#1$t2$2$2$2,t1L$M$2\
$2$2,k1L#4#3(6,LL(6$t2$2$2$2,t1L#4,LL(6$t2$2$2$2,t1L#3,LL(6#0$k1$2$2$2,BL#4,LL(6#2<0Q$k1$2$2$2,BL\
#3,LL(6#2<1Q#4#3$nL$M$2$2$2,k1L#4#3(6,LL(2$nL#4,LL(2$nL#3,LL(2(F(2(2^(6^(6^^^/
ShortFLT.Library.D._proof_1_21 1 ia1$k6$F$2,uAF.k3(3$F$2,uAF.R(3.i2$Wj1.Z2(1$F$2,uAF.k3(3$k6$F$2$\
k1$2$2$2,BH,e2H,LH(6,k3H(3$F$2$k1$2$2$2,BH,e2H,LH(6,RH(3,i2H$Wj1,e2H(1$F$2$k1$2$2$2,BH,e2H,LH(6,k\
3H(3&WW9$k1$2$2$2,BI,e2I,LI(6#0,uAH#1,b2I#4#3$nL,Z2I,LI(2,g2I$nL,e2I,LI(2(A^$F$2$k1$2$2$2,BH,e2H,\
LH(6,RH(3$fb1#3,h2I&XW9$k1$2$2$2,BI,e2I,LI(6#0,uAH#1,b2I#4#3$nL,Z2I,LI(2,g2I$nL,e2I,LI(2(A&YW9$k1\
$2$2$2,BI,e2I,LI(6#0,uAH#1,b2I#4#3$nL,Z2I,LI(2,g2I$nL,e2I,LI(2(A(4^(6^$F$2,uAF.R(3$k6$F$2$k1$2$2$\
2,BH,e2H,LH(6,k3H(3$F$2$k1$2$2$2,BH,e2H,LH(6,RH(3,i2H$Wj1,e2H(1$F$2$k1$2$2$2,BH,e2H,LH(6,k3H(3$fb\
1#3,h2I&ZW9$k1$2$2$2,BI,e2I,LI(6#0,uAH#1,b2I#4#3$nL,Z2I,LI(2,g2I$nL,e2I,LI(2(A&aW9$k1$2$2$2,BI,e2\
I,LI(6#0,uAH#1,b2I#4#3$nL,Z2I,LI(2,g2I$nL,e2I,LI(2(A(4^$F$2$k1$2$2$2,BH,e2H,LH(6,RH(3&bW9$k1$2$2$\
2,BI,e2I,LI(6#0,uAH#1,b2I#4#3$nL,Z2I,LI(2,g2I$nL,e2I,LI(2(A^(6^(6/
ShortFLT.Library.D._proof_1_22 1 hE&ch9#1#0#3#2(4/
ShortFLT.Library.D._proof_1_23 1 mP$2$2$Q$F$2$k1$2$2$2,BI$M$2$2$2,KI#1#0(6,X1I(6,d1I(3$F$2$k1$2$2\
$2,BI$d1$2$2$2,n1I#1#0(6,X1I(6,d1I(3(2&ps9$k1$2$2$2,BJ$M$2$2$2,KJ#2#1(6,X1J(6#0<0Q$t2$2$2$2,k2J$M\
$2$2$2,KJ#2#1(6,X1J(6#2#1$nL$M$2$2$2,KJ#2#1(6,X1J(2(6^^^/
ShortFLT.Library.D._proof_1_24 1 qF&rZA#0#1(2/
ShortFLT.Library.D._proof_1_25 1 nj1$2$2$Q$F$2$k1$2$2$2,BI$M$2$2$2,KI#1#0(6,X1I(6,d1I(3$F$2$k1$2$\
2$2,BI$d1$2$2$2,n1I#1#0(6,X1I(6,d1I(3(2$2$F$2#3$d1$2$2$2,n1K$M$2$2$2,KK$E$2$2$2,Z2K,X1K#0(6,d1K(6\
#2(6(3$F$2$M$2$2$2,KL$a1$2$1$2,y2L#4,a3L(6$E$2$2$2,Z2L,g3L$a1$2$1$2,y2L#3,a3L(6(6(6$M$2$2$2,KL$E$\
2$2$2,Z2L,X1L$M$2$2$2,KL$d1$2$2$2,n1L$d1$2$2$2,n1L$M$2$2$2,KL$E$2$2$2,Z2L,X1L$a1$2$1$2,y2L#1,a3L(\
6(6$E$2$2$2,Z2L,X1L#1(6(6$E$2$2$2,Z2L$E$2$2$2,Z2L,X1L#1(6#3(6(6#3(6$E$2$2$2,Z2L,X1L$a1$2$1$2,y2L#\
3,a3L(6(6(6(6,d1L(6(3$x8$F$2$k1$2$2$2,BM$M$2$2$2,KM$a1$2$1$2,y2M#5,a3M(6$E$2$2$2,Z2M,g3M$a1$2$1$2\
,y2M#4,a3M(6(6(6,X1M(6,d1M(3$d8$S$F$2$k1$2$2$2,BM$M$2$2$2,KM$a1$2$1$2,y2M#5,a3M(6$E$2$2$2,Z2M,g3M\
$a1$2$1$2,y2M#4,a3M(6(6(6,X1M(6,d1M(3$F$2,d1M,d1M(3$Y5$bQ$2$S$F$2$k1$2$2$2,BM$M$2$2$2,KM$a1$2$1$2\
,y2M#5,a3M(6$E$2$2$2,Z2M,g3M$a1$2$1$2,y2M#4,a3M(6(6(6,X1M(6(2$F$2,d1M(2$w5$2,_QM$k1$2$2$2,BM$M$2$\
2$2,KM$a1$2$1$2,y2M#5,a3M(6$E$2$2$2,Z2M,g3M$a1$2$1$2,y2M#4,a3M(6(6(6,X1M(6,d1M,3M$d8$2$k1$2$2$2,B\
M$M$2$2$2,KM$a1$2$1$2,y2M#5,a3M(6$E$2$2$2,Z2M,g3M$a1$2$1$2,y2M#4,a3M(6(6(6,X1M(6$k1$2$2$2,BM$M$2$\
2$2,KM$E$2$2$2,Z2M,X1M$M$2$2$2,KM$d1$2$2$2,n1M$d1$2$2$2,n1M$M$2$2$2,KM$E$2$2$2,Z2M,X1M$a1$2$1$2,y\
2M#2,a3M(6(6$E$2$2$2,Z2M,X1M#2(6(6$E$2$2$2,Z2M$E$2$2$2,Z2M,X1M#2(6#4(6(6#4(6$E$2$2$2,Z2M,X1M$a1$2\
$1$2,y2M#4,a3M(6(6(6(6,d1M(6,X1M(6$k1$2$2$2,BM,d1M,X1M(6$bQ$2$2$k1$2$2$2,BM$M$2$2$2,KM$a1$2$1$2,y\
2M#5,a3M(6$E$2$2$2,Z2M,g3M$a1$2$1$2,y2M#4,a3M(6(6(6(5$k1$2$2$2,BM$M$2$2$2,KM$E$2$2$2,Z2M,X1M$M$2$\
2$2,KM$d1$2$2$2,n1M$d1$2$2$2,n1M$M$2$2$2,KM$E$2$2$2,Z2M,X1M$a1$2$1$2,y2M#2,a3M(6(6$E$2$2$2,Z2M,X1\
M#2(6(6$E$2$2$2,Z2M$E$2$2$2,Z2M,X1M#2(6#4(6(6#4(6$E$2$2$2,Z2M,X1M$a1$2$1$2,y2M#4,a3M(6(6(6(6,d1M(\
6(5$w5$2,cRM$M$2$2$2,KM$a1$2$1$2,y2M#5,a3M(6$E$2$2$2,Z2M,g3M$a1$2$1$2,y2M#4,a3M(6(6(6$M$2$2$2,KM$\
E$2$2$2,Z2M,X1M$M$2$2$2,KM$d1$2$2$2,n1M$d1$2$2$2,n1M$M$2$2$2,KM$E$2$2$2,Z2M,X1M$a1$2$1$2,y2M#2,a3\
M(6(6$E$2$2$2,Z2M,X1M#2(6(6$E$2$2$2,Z2M$E$2$2$2,Z2M,X1M#2(6#4(6(6#4(6$E$2$2$2,Z2M,X1M$a1$2$1$2,y2\
M#4,a3M(6(6(6(6,d1M(6,CM&~iA#5#4#2#0(4(6,X1M(6$pu3,X1M$M$2$2$2,KM$d1$2$2$2,n1M$d1$2$2$2,n1M$M$2$2\
$2,KM$E$2$2$2,Z2M,X1M$a1$2$1$2,y2M#2,a3M(6(6$E$2$2$2,Z2M,X1M#2(6(6$E$2$2$2,Z2M$E$2$2$2,Z2M,X1M#2(\
6#4(6(6#4(6$E$2$2$2,Z2M,X1M$a1$2$1$2,y2M#4,a3M(6(6(6,d1M(3(6(6,d1M(6$Yc1$2,d1M(2(6(2^^^^^^/
ShortFLT.Library.D._proof_1_26 1 uL&bZ2$k1$2$2$2.A.t2.f2(6#0.a3#2#1$nL.t2.f2(2(6/
ShortFLT.Library.D._proof_1_27 1 yE&jn2#1#0#2#3(4/
ShortFLT.Library.D._proof_1_28 1 ~E&vz2#1#2#0(3/
ShortFLT.Library.D._proof_1_29 1 eE&ah3#0#1#2(3/
ShortFLT.Library.D._proof_1_3 1 _C&nw3#1#0#3#2(4/
ShortFLT.Library.D._proof_1_30 1 nC&Yh4#2#0#1(3/
ShortFLT.Library.D._proof_1_31 1 t9&qs4#0#3#1#2(4/
ShortFLT.Library.D._proof_1_32 1 kO&kY5#4#3#6#2(4/
ShortFLT.Library.D._proof_1_33 1 dI&yi5#1#3#2#0(4/
ShortFLT.Library.D._proof_1_34 1 _J$2$2$R$F$2$k1$2$2$2,BI$M$2$2$2,KI#0#1(6,X1I(6,d1I(3(1$lr2$F$2#\
1$d1$2$2$2,q1J$E$2$2$2,z1J,X1J$t2$2$2$2,d2J$M$2$2$2,KJ#1#2(6,X1J(6(6#2(6(3$gl1#1$d1$2$2$2,q1J$E$2\
$2$2,z1J,X1J$t2$2$2$2,d2J$M$2$2$2,KJ#1#2(6,X1J(6(6#2(6(2$R$F$2#1$d1$2$2$2,q1J$E$2$2$2,z1J,X1J$t2$\
2$2$2,d2J$M$2$2$2,KJ#1#2(6,X1J(6(6#2(6(3(1$2$2$R$F$2$k1$2$2$2,BM$M$2$2$2,KM#0#1(6,X1M(6,d1M(3(1$R\
$F$2#1$d1$2$2$2,q1N$E$2$2$2,z1N,X1N$t2$2$2$2,d2N$M$2$2$2,KN#1#2(6,X1N(6(6#2(6(3(1$k6$F$2$k1$2$2$2\
,BO$M$2$2$2,KO#2#3(6,X1O(6,d3O(3$F$2$k1$2$2$2,BO$M$2$2$2,KO#2#3(6,X1O(6,d1O(3$s5$Wj1$M$2$2$2,KO#2\
#3(6(1$F$2$k1$2$2$2,BO$M$2$2$2,KO#2#3(6,X1O(6,d3O(3$k6$V$2$sF#3$d1$2$2$2,q1P$E$2$2$2,z1P,X1P$t2$2\
$2$2,d2P$M$2$2$2,KP#3#4(6,X1P(6(6#4(6(4$V$2$sF$d1$2$2$2,q1P$E$2$2$2,z1P,X1P$t2$2$2$2,d2P$M$2$2$2,\
KP#3#4(6,X1P(6(6#4(6#3(4$s5$ox4#3$d1$2$2$2,q1P$E$2$2$2,z1P,X1P$t2$2$2$2,d2P$M$2$2$2,KP#3#4(6,X1P(\
6(6#4(6#1(3$V$2$sF#3$d1$2$2$2,q1P$E$2$2$2,z1P,X1P$t2$2$2$2,d2P$M$2$2$2,KP#3#4(6,X1P(6(6#4(6(4$hC,\
d3Q&ojA$k1$2$2$2,BQ$M$2$2$2,KQ#4#5(6,X1Q(6#1#4$t2$2$2$2,d2Q$M$2$2$2,KQ#4#5(6,X1Q(6#5#0$fx4$M$2$2$\
2,KQ#4#5(6,X1Q(2(7(2^$V$2$sF$d1$2$2$2,q1P$E$2$2$2,z1P,X1P$t2$2$2$2,d2P$M$2$2$2,KP#3#4(6,X1P(6(6#4\
(6#3(4$hC,d3Q&pjA$k1$2$2$2,BQ$M$2$2$2,KQ#4#5(6,X1Q(6#1$t2$2$2$2,d2Q$M$2$2$2,KQ#4#5(6,X1Q(6#5#4#0$\
fx4$M$2$2$2,KQ#4#5(6,X1Q(2(7(2^(6^$F$2$k1$2$2$2,BO$M$2$2$2,KO#2#3(6,X1O(6,d1O(3$k6$V$2$sF$k1$2$2$\
2,BP$M$2$2$2,KP#3#4(6,X1P(6,d1P(4$V$2$sF,d1P$k1$2$2$2,BP$M$2$2$2,KP#3#4(6,X1P(6(4$s5$ox4$k1$2$2$2\
,BP$M$2$2$2,KP#3#4(6,X1P(6,d1P#2(3$V$2$sF$k1$2$2$2,BP$M$2$2$2,KP#3#4(6,X1P(6,d1P(4$hC,d3Q&Xq1$k1$\
2$2$2,BQ$M$2$2$2,KQ#4#5(6,X1Q(6#1#0(3(2^$V$2$sF,d1P$k1$2$2$2,BP$M$2$2$2,KP#3#4(6,X1P(6(4$hC,d3Q&Y\
q1$k1$2$2$2,BQ$M$2$2$2,KQ#4#5(6,X1Q(6#1#0(3(2^(6^(6^^^^#3#2#1#0(4^(3^^^/
ShortFLT.Library.D._proof_1_35 1 uC&ds6#1#0(2/
ShortFLT.Library.D._proof_1_36 1 XR$k6$V$2$sF$M$2$2$2.Z1$E$2$2$2.c2$E$2$2$2.c2.K#1(6#1(6.o4(6$M$2\
$2$2.Z1$E$2$2$2.c2$E$2$2$2.c2.K#4(6#1(6$E$2$2$2.c2$E$2$2$2.c2.K#3(6#3(6(6(4$~1$2$qA$M$2$2$2.Z1$E$\
2$2$2.c2$E$2$2$2.c2.K#4(6#1(6$E$2$2$2.c2$E$2$2$2.c2.K#3(6#3(6(6$M$2$2$2.Z1$E$2$2$2.c2$E$2$2$2.c2.\
K#1(6#1(6.o4(6(4$s5$xy1$M$2$2$2.Z1$E$2$2$2.c2$E$2$2$2.c2.K#1(6#1(6.o4(6$M$2$2$2.Z1$E$2$2$2.c2$E$2\
$2$2.c2.K#4(6#1(6$E$2$2$2.c2$E$2$2$2.c2.K#3(6#3(6(6(2$V$2$sF$M$2$2$2.Z1$E$2$2$2.c2$E$2$2$2.c2.K#1\
(6#1(6.o4(6$M$2$2$2.Z1$E$2$2$2.c2$E$2$2$2.c2.K#4(6#1(6$E$2$2$2.c2$E$2$2$2.c2.K#3(6#3(6(6(4$hC,e8H\
&~a7#2,o4H#5#4#0,Z4H#6#7#3#1$nL#7,KH(2(B(2^$~1$2$qA$M$2$2$2.Z1$E$2$2$2.c2$E$2$2$2.c2.K#4(6#1(6$E$\
2$2$2.c2$E$2$2$2.c2.K#3(6#3(6(6$M$2$2$2.Z1$E$2$2$2.c2$E$2$2$2.c2.K#1(6#1(6.o4(6(4$hC,e8H&Wb7#5#2#\
4,o4H#0,Z4H#6#7#3#1$nL#7,KH(2(B(2^(6/
ShortFLT.Library.D._proof_1_37 1 qG&vm7#1#2#0#3(4/
ShortFLT.Library.D._proof_1_38 1 yE&_H#1#0#3#2(4/
ShortFLT.Library.D._proof_1_39 1 _A&bb1#0#2#1(3/
ShortFLT.Library.D._proof_1_4 1 ~D&mw5#1#0#3#2(4/
ShortFLT.Library.D._proof_1_40 1 zC&gz7#1#0#2(3/
ShortFLT.Library.D._proof_1_41 1 eI&ef8#1#0#3#2(4/
ShortFLT.Library.D._proof_1_42 1 sM&op8#3#2#5#1(4/
ShortFLT.Library.D._proof_1_43 1 ~H&cW9#1#3#2#0(4/
ShortFLT.Library.D._proof_1_44 1 ZH$2$2$R$F$2$k1$2$2$2,BI$M$2$2$2,KI#1$E$2$2$2,VI,d1I#0(6(6,m1I(6\
,s1I(3(1$yY6$2$wO#2$E$2$2$2,VJ,m1J$t2$2$2$2,j2J$M$2$2$2,KJ#2$E$2$2$2,VJ,d1J#1(6(6,m1J(6(6$E$2$2$2\
,VJ,d1J#1(6$x6$2$E$2$2$2,VJ,m1J$t2$2$2$2,j2J$M$2$2$2,KJ#2$E$2$2$2,VJ,d1J#1(6(6,m1J(6(6$M$2$2$2,KJ\
#2$E$2$2$2,VJ,d1J#1(6(6$jY8,m1J$M$2$2$2,KJ#2$E$2$2$2,VJ,d1J#1(6(6$tX8,m1J$M$2$2$2,KJ#2$E$2$2$2,VJ\
,d1J#1(6(6$pf3$F$2$k1$2$2$2,BJ$M$2$2$2,KJ#2$E$2$2$2,VJ,d1J#1(6(6,m1J(6,f3J(3$F$2$k1$2$2$2,BJ$M$2$\
2$2,KJ#2$E$2$2$2,VJ,d1J#1(6(6,m1J(6,s1J(3$Wj1$M$2$2$2,KJ#2$E$2$2$2,VJ,d1J#1(6(6(1#0(4(3(3(4(6^^^/
ShortFLT.Library.D._proof_1_45 1 _C&qs9#0#1(2/
ShortFLT.Library.D._proof_1_46 1 dK$k6$V$2$sF$M$2$2$2.l1$E$2$2$2.b1$E$2$2$2.b1.K#1(6#1(6$E$2$2$2.\
b1$E$2$2$2.b1.t2#2(6#2(6(6$M$2$2$2.l1$M$2$2$2.l1.m5.c4(6.Q(6(4$~1$2$qA$M$2$2$2.l1$M$2$2$2.l1.m5.c\
4(6.Q(6$M$2$2$2.l1$E$2$2$2.b1$E$2$2$2.b1.K#1(6#1(6$E$2$2$2.b1$E$2$2$2.b1.t2#2(6#2(6(6(4$s5$xy1$M$\
2$2$2.l1$E$2$2$2.b1$E$2$2$2.b1.K#1(6#1(6$E$2$2$2.b1$E$2$2$2.b1.t2#2(6#2(6(6$M$2$2$2.l1$M$2$2$2.l1\
.m5.c4(6.Q(6(2$V$2$sF$M$2$2$2.l1$E$2$2$2.b1$E$2$2$2.b1.K#1(6#1(6$E$2$2$2.b1$E$2$2$2.b1.t2#2(6#2(6\
(6$M$2$2$2.l1$M$2$2$2.l1.m5.c4(6.Q(6(4$hC,n7H&sZA#2#3,c4H#0,s3H#4#5#1$nL#5,KH(2(9(2^$~1$2$qA$M$2$\
2$2.l1$M$2$2$2.l1.m5.c4(6.Q(6$M$2$2$2.l1$E$2$2$2.b1$E$2$2$2.b1.K#1(6#1(6$E$2$2$2.b1$E$2$2$2.b1.t2\
#2(6#2(6(6(4$hC,n7H&tZA#2#3,c4H#0,s3H#4#5#1$nL#5,KH(2(9(2^(6/
ShortFLT.Library.D._proof_1_5 1 aB&~o1#2#0#1(3/
ShortFLT.Library.D._proof_1_6 1 vA&cZ2#0#1#2(3/
ShortFLT.Library.D._proof_1_7 1 eB$k6$F$2.X1.R(3.d1.d1$Wj1#1(1$F$2.X1.R(3$k6$V$2$l2$2$W4$2$Z6$2$W\
B(2(2(2,X1H,RH(4$V$2$l2$2$W4$2$Z6$2$WB(2(2(2,RH,X1H(4,d1H$jI$2$WB,X1H,RH#1(5$V$2$l2$2$W4$2$Z6$2$W\
B(2(2(2,X1H,RH(4$fb1,X1I,c1I&_o1,X1I#1(2&kn2,X1I#0#1(3(4^$V$2$l2$2$W4$2$Z6$2$WB(2(2(2,RH,X1H(4$fb\
1,X1I,c1I&_o1,X1I#1(2&ln2,X1I#0#1(3(4^(6^.d1&eH,X1H#0(2^(6/
ShortFLT.Library.D._proof_1_8 1 qG$2$2$F$2$k1$2$2$2,AI$M$2$2$2,JI#1#0(6,W1I(6,c1I(3$F$2$k1$2$2$2,\
AJ$E$2$2$2,l1J,W1J#2(6,W1J(6,c1J(3$dL$s5$c6$F$2$k1$2$2$2,AK$E$2$2$2,l1K,W1K#3(6,W1K(6,c1K(3$s5$d8\
$S$F$2$k1$2$2$2,AK$E$2$2$2,l1K,W1K#3(6,W1K(6,c1K(3$F$2,z4K,c1K(3$s5$bQ$2$S$F$2$k1$2$2$2,AK$E$2$2$\
2,l1K,W1K#3(6,W1K(6(2$F$2,z4K(2$w5$2$2$S|$k1$2$2$2,AK$E$2$2$2,l1K,W1K#3(6,W1K(6,z4K,2K$px4,W1K#3(\
2(6,c1K(6$hi6$2$u2$2$zD$2$dB(2(2$zL$2$lA$2$u9$2$~r1(2(2(2$jx4%1$zp1,w5K(1(2(4(6#0(4(2^^^^/
ShortFLT.Library.D._proof_1_9 1 cB&yH,W5F#0.p1#1$nL#1.K(2(5/
ShortFLT.Library.K 18 tB$hC.d3&ow3#7#6#5#4#0(5(2/p9&pw3#3#9#1#A#8!wK(6/k4&qw3#3#A#9#8#1!hP(6/b3&r\
w3#C#5#A#1#0(5/f7&sw3#K#J#I#H(4/e1&tw3#K#D#J#B#I!ab1(6/qM&uw3#R#J#P#H#X1#c1#T#9(8/Yb1&vw3#R#P#Y2#\
1(4/T&ww3#R#P#t1#r1#z1#Y2#N#0(8/V&xw3#t1#R#r1#P#z1#Y2#v1#9(8/em1&yw3#V(1/3&yw3#U(1/u1$bS/lN$lY8._\
h5.Yi5(2/P&_w3#h1#1(2/O$WQ.fi5.hi5&~w3#i1#0(2(3/K$mM.fi5.hi5&zw3#i1#0(2(3/Zc1$Y7.vp6.hq6&~H#l3#j3\
(2$Y7.aq6.gq6&cb1#l3#j3(2&Yx3#l3#j3#w3#h3(4(4(4/
ShortFLT.Library.K._proof_1_1 1 oE$2$F$2$k1$2$2$2,AH#0,KH(6,QH(3$R$V$2$sF,a1I#1(4(1$zz2$2$hl1#2,g\
2J&jg3#2#0(2$F$2#2,g2J(3$fd2$2$k1$2$2$2,AK,g2K,KK(6$2$F$2$k1$2$2$2,AL,g2L,KL(6#0(3$F$2,QM#1(3$YL$\
F$2$k1$2$2$2,AN,g2N,KN(6,QN(3$c6$F$2$k1$2$2$2,AN#6,KN(6,QN(3$F$2$k1$2$2$2,AN,g2N,KN(6,QN(3$w5$2$S\
#6,g2N$2$F$2$k1$2$2$2,AO#0,KO(6,QO(3^#3(6#5(4$F$2$k1$2$2$2,AN,g2N,KN(6#2(3#1(4$s5||^^,QK$c6$F$2$k\
1$2$2$2,AK#3,KK(6,QK(3$F$2$k1$2$2$2,AK,g2K,KK(6,QK(3$w5$2$S#3,g2K$2$F$2$k1$2$2$2,AL#0,KL(6,QL(3^#\
0(6#2(4$F$2,QK$k1$2$2$2,AK,g2K,KK(6(3$us2$YL$F$2$k1$2$2$2,AL,g2L,KL(6,QL(3$c6$F$2$k1$2$2$2,AL#4,K\
L(6,QL(3$F$2$k1$2$2$2,AL,g2L,KL(6,QL(3$w5$2$S#4,g2L$2$F$2$k1$2$2$2,AM#0,KM(6,QM(3^#1(6#3(4$F$2$k1\
$2$2$2,AL,g2L,KL(6$k1$2$2$2,AL,g2L,KL(6(3$_6$2$k1$2$2$2,AL,g2L,KL(6(2(4$s5|%1$k1$1$1$1$bE$1$fE(2%\
0$aW1,KL(1(6#0$F$1%1$k1$1$1$1$bE$1$fE(2%0$aW1,KL(1(6(3$dL$YL$F$2$k1$2$2$2,AM,g2M,KM(6,QM(3$c6$F$2\
$k1$2$2$2,AM#5,KM(6,QM(3$F$2$k1$2$2$2,AM,g2M,KM(6,QM(3$w5$2$S#5,g2M$2$F$2$k1$2$2$2,AN#0,KN(6,QN(3\
^#2(6#4(4$F$2$k1$2$2$2,AM,g2M,KM(6$k1$2$2$2,AM,g2M,KM(6(3$_6$2$k1$2$2$2,AM,g2M,KM(6(2(4$s5|$~h2$1\
$Yf2%1%0#0(5(2^(5^$_6$2,QK(2$fn1$F$2$k1$2$2$2,AK,g2K,KK(6,QK(3$c6$F$2$k1$2$2$2,AK#3,KK(6,QK(3$F$2\
$k1$2$2$2,AK,g2K,KK(6,QK(3$w5$2$S#3,g2K$2$F$2$k1$2$2$2,AL#0,KL(6,QL(3^#0(6#2(4(2(8^(6^^^/
ShortFLT.Library.K._proof_1_10 1 iF&rs4#3#1#2#0#5#6#4(7/
ShortFLT.Library.K._proof_1_11 1 eE$fb1.X4.h4&lY5#4#3#2(3&yw3#3(1(4/
ShortFLT.Library.K._proof_1_12 1 mE&zi5#0(1/
ShortFLT.Library.K._proof_1_13 1 Y5&~d6#0(1/
ShortFLT.Library.K._proof_1_14 1 d5&es6#0(1/
ShortFLT.Library.K._proof_1_15 1 yG&Wx3#1#0(2/
ShortFLT.Library.K._proof_1_16 1 nF&Xx3#1#0(2/
ShortFLT.Library.K._proof_1_17 1 wI&~H#1#0(2/
ShortFLT.Library.K._proof_1_18 1 ~H&cb1#1#0(2/
ShortFLT.Library.K._proof_1_19 1 gE&nw5#1#0#2(3/
ShortFLT.Library.K._proof_1_2 1 XG&hz7#1#0#3#2#4(5/
ShortFLT.Library.K._proof_1_3 1 hM&ff8#4#1#2#3#0(5/
ShortFLT.Library.K._proof_1_4 1 cC&pp8#3#1#2#0(4/
ShortFLT.Library.K._proof_1_5 1 i9&dW9#2#1#0(3/
ShortFLT.Library.K._proof_1_6 1 iF&dh9#4#3#1#2#0(5/
ShortFLT.Library.K._proof_1_7 1 xC&rs9#3#1#2#0#5#6#4(7/
ShortFLT.Library.K._proof_1_8 1 q8&uZA#1#0#2(3/
ShortFLT.Library.K._proof_1_9 1 hC&Wp1#2#1#4#3#5#6#0(7/
ShortFLT.Library.Scales._proof_2 1 y1$Yb3$0$_G#0(3/
ShortFLT.Library.SquareGraph.sUnion.match_1_3 3 cA#6/i2#8/h2#A/
ShortFLT.Library.annMax 4 _G!zG/Xu1!~e2/vs1$s~7#S.nu1#M$Y3#S%1$xL#S$nf1#S,vj4F(2(2(3#0$deC#S.rz3(\
2(6/W5&kb4.ca4#5#4(3/
ShortFLT.Library.antiI 1 hO$sp2$0.b1$WA.l6$Ym1(5/
ShortFLT.Library.arrAux._proof_1_1 1 _G$j8.i9&qp8.t3#3#2#1#0(5(2/
ShortFLT.Library.bdry_eq_zero 37 lH$tA$3$bR(2/s7&vZA#D#C(2/H&~ZA#A(1/0&vZA#B#A(2/jb1&wZA$G$0$P.kW\
1(3.cW1$zK$0.vo1.kW1(3$G$0$P.cW1(3$zK$0.vo1.cW1(3$ZO$0.vo1.kW1(3$ZO$0.vo1.cW1(3#1#0(9/pB$ar5$0$t8\
.dg2.ng2.kg2!wg2(6/y6$bM#R._h2.di2.bj2.ji2.hj2!um2!tn2(8/J$bM#R._h2.ki2.ij2.pi2.mj2!un2!ho2(8/E$b\
M#R._h2.qi2.nj2.ti2.qj2!io2!wo2(8/n6$ar5$0$t8.yu2.cv2.Zv2!iv2(6/ZS$nxB/ng1&xZA$W9#U.pp3$wh1#U#T#S\
#Q#E$E$0$0$0.hA#O$G$0$P.xb2(3(6#D$E$0$0$0.hA#M$G$0$P.xb2(3(6(8(3$W9#U.pp3$wh1#U#T#S#Q#E$E$0$0$0.h\
A#O$G$0$P.~a2(3(6#D$E$0$0$0.hA#M$G$0$P.~a2(3(6(8(3$W9#U.pp3$wh1#U#T#S#Q$M$0$0$0.t3#E$E$0$0$0.hA#O\
$G$0$P.xb2(3(6(6$E$0$0$0.hA#O$G$0$P.xb2(3(6#D$E$0$0$0.hA#M$G$0$P.xb2(3(6(8(3$W9#U.pp3$wh1#U#T#S#Q\
#E$E$0$0$0.hA#O$G$0$P.xb2(3(6$M$0$0$0.t3#D$E$0$0$0.hA#M$G$0$P.xb2(3(6(6$E$0$0$0.hA#M$G$0$P.xb2(3(\
6(8(3$W9#U.pp3$wh1#U#T#S#Q$M$0$0$0.t3#E$E$0$0$0.hA#O$G$0$P.xb2(3(6(6$E$0$0$0.hA#O$G$0$P.xb2(3(6$M\
$0$0$0.t3#D$E$0$0$0.hA#M$G$0$P.xb2(3(6(6$E$0$0$0.hA#M$G$0$P.xb2(3(6(8(3(5/p7&yZA$W9#U.pp3$wh1#U#T\
#S#Q#E$E$0$0$0.hA#O$G$0$P.xb2(3(6#D$E$0$0$0.hA#M$G$0$P.xb2(3(6(8(3$W9#U.pp3$wh1#U#T#S#Q#E$E$0$0$0\
.hA#O$G$0$P.~a2(3(6#D$E$0$0$0.hA#M$G$0$P.~a2(3(6(8(3!da5$W9#U.pp3$wh1#U#T#S#Q#E$E$0$0$0.hA#O$G$0$\
P.xb2(3(6$M$0$0$0.t3#D$E$0$0$0.hA#M$G$0$P.xb2(3(6(6$E$0$0$0.hA#M$G$0$P.xb2(3(6(8(3!mc5$W9#U.pp3$w\
h1#U#T#S#Q$M$0$0$0.t3#E$E$0$0$0.hA#O$G$0$P.xb2(3(6(6$E$0$0$0.hA#O$G$0$P.xb2(3(6#D$E$0$0$0.hA#M$G$\
0$P.xb2(3(6(8(3!hb5$W9#U.pp3$wh1#U#T#S#Q$M$0$0$0.t3#E$E$0$0$0.hA#O$G$0$P.xb2(3(6(6$E$0$0$0.hA#O$G\
$0$P.xb2(3(6$M$0$0$0.t3#D$E$0$0$0.hA#M$G$0$P.xb2(3(6(6$E$0$0$0.hA#M$G$0$P.xb2(3(6(8(3!rd5(9/b3&zZ\
A$W9#U.pp3$wh1#U#T#S#Q#E$E$0$0$0.hA#O$G$0$P.~a2(3(6#D$E$0$0$0.hA#M$G$0$P.~a2(3(6(8(3$W9#U._r3$wh1\
#U#T#S#Q#E$E$0$0$0.hA#O$G$0$P.xb2(3(6#D$E$0$0$0.hA#M$G$0$P.xb2(3(6(8(3$W9#U._r3$wh1#U#T#S#Q$M$0$0\
$0.t3#E$E$0$0$0.hA#O$G$0$P.xb2(3(6(6$E$0$0$0.hA#O$G$0$P.xb2(3(6#D$E$0$0$0.hA#M$G$0$P.xb2(3(6(8(3$\
W9#U._r3$wh1#U#T#S#Q#E$E$0$0$0.hA#O$G$0$P.xb2(3(6$M$0$0$0.t3#D$E$0$0$0.hA#M$G$0$P.xb2(3(6(6$E$0$0\
$0.hA#M$G$0$P.xb2(3(6(8(3$W9#U._r3$wh1#U#T#S#Q$M$0$0$0.t3#E$E$0$0$0.hA#O$G$0$P.xb2(3(6(6$E$0$0$0.\
hA#O$G$0$P.xb2(3(6$M$0$0$0.t3#D$E$0$0$0.hA#M$G$0$P.xb2(3(6(6$E$0$0$0.hA#M$G$0$P.xb2(3(6(8(3!cg5(6\
/w7&~ZA#8(1/K&_ZA.om5._k5!wo5(3/Y7&lW3/1$tN$0$iI$e1.yA!wv5$oH!mw5#1(8/3&WaA.~p5!ow5.eq5.sq5!dv5.h\
q5!fs5(7/wA!mb6/nK&XaA.~o6$Y6$0.uX6.hi6$d1$0$0$0.li6$M$0$0$0.t3.mp6$E$0$0$0.hA#M$G$0$P.po6(3(6(6.\
mp6(6(4#1.bp6$Y6$0.uX6.hi6$d1$0$0$0.li6$M$0$0$0.t3.up6$E$0$0$0.hA#K$G$0$P.po6(3(6(6.up6(6(4#0.go6\
!to6#6$G$0$P.po6(3!Xw6(B/n2$vF/o1&y8/v1&A#1#0$G$0$P.az6(3$Y1$V$0.Yo3$m1$0%0$i2$0$u2$0$p6$0$y5$0$o\
6$0.vo1(2(2(2(2(2(3$G$0.zo1.az6(3(4$V$0.Yo3$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.vo1(2(2(2(2(2(3.az6(4\
$p5$0.vo1$e1.py6.az6(5&YaA#4(1(4(4/qK$Xs3$1$WP$WD$1$t9$1$YD(2(2.sq7(4/Z3&gn1/uO&aaA#G$G$0$P$a1$0$\
1$0.Wr6.Zr6#6(6(3#A#5.jm8!wh5(6/jE$ttC#d1.qz8._p8.kq8.ns8(5/1!Z~8/o3&baA.tX9#I$G$0$P.hW9(3!XY9#F$\
G$0$P.tk8(3!rY9(7/v3&ZaA#B$G$0$P.zb8(3#E$G$0$P.po6(3.uZ9.yZ9!hc9$Y6$0.uX6._o3$E$0$0$0.hA#U$G$0$P.\
po6(3(6(4$Y6$0.uX6._o3$E$0$0$0.hA#S$G$0$P.po6(3(6(4!bc9$W9#a1.gc8$wh1#a1#Z1#Y1.xf8.mc8$E$0$0$0.hA\
#U$G$0$P.po6(3(6.rc8$E$0$0$0.hA#S$G$0$P.po6(3(6(8(3!_Y9(C/U$tN$0$iI$e1.yA!wv5$oH!mw5#5(8/t2&qu9/D\
$x6$0.ge9._c9$fg2.ge9._c9$qW4$mq1.ge9(1$mq1._c9(1!hg9(3(3(4/0&caA._c9.ge9!sg9.wg8.Yf9(5/qT$tN$0$i\
I$e1.e6!wv5$oH!e_6#6(8/kY1&daA#D#C$G$0$P.zg9(3$Y1$V$0.Yo3$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.vo1(2(2\
(2(2(2(3$G$0.zo1.zg9(3(4$V$0.Yo3$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.vo1(2(2(2(2(2(3.zg9(4$p5$0.vo1$e\
1.py6.zg9(5&YaA#G(1(4.yL$G$0$P.yL(3$_5$0.vo1.yL!jeA(4#G$_5$0.vo1.zg9$mA$0$v4.zg9.~n3&YaA#G(1(5(4.\
se9#0(B/
ShortFLT.Library.bdry_eq_zero._simp_1_1 1 e2$pg6#3#2#1#0(4/
ShortFLT.Library.bdry_exact 12 ZY1$ft1$S,tSC,ySC$j_7#D#C#B#A#9#8#7#6#5#4#3#2#1#0#0$_6#D#0(2(G(4/Z\
7&mn2.sE.zN#1#7!lc1(5/A$h7#D.bO.YK$bM#D.xI.tN#9.aO.XK!ra1!gf1(8(4/kH$nv5$3#H.~2.uw1.vt1.su1(6/n7$\
tA$3$bR(2/kF$k2.zh2.fi2!aj2!Xo2(4/c4$Wn1$3.~_1$tP!bs2$0.n_1$t1$~t1$z1(9/u7#1#7.cv2#5(3/2#1#7.cv2.\
sv2(3/B#0#5.sv2.cv2(3/0$bM#E.eL._x2.Ww2.sy2.Yw2!c_2!n_2(8/2#0#5.sv2#7(3/
ShortFLT.Library.bdry_exact._abel_1_2 3 nH&Yp1/~3&ap1/b1&Zp1/
ShortFLT.Library.bdry_int 5 n8$tA$3$bR(2/u7&sh1.hC._D.WE.ZE.bE!iE!wF#2(8/_1&YZ3.xG#8.bE.ZE.WE!jH!\
_H(7/r4&sh1.rL.~L.WE.ZM.bE!gM!vM#8(8/s1&YZ3.kN#2.bE.ZM.WE!~N!lO(7/
ShortFLT.Library.bdry_le 8 gC&sh1.z8._9.WA.ZA.bA!iA!wB#1(8/m2&YZ3.jD#3.bA.ZA.WA!~D!mE(7/c5$iY1$3#\
C$t7.lH#A$z1.gI(7/M&fB.lJ$px1.sI(3/d4&sh1.tN.XO.WA.bO.bA!iO!xO#3(8/s1&YZ3.mP#1.bA.bO.WA!XQ!nQ(7/N\
&Zh4#4.eL.lI!vL.lJ.sI!vK.iI!YK!kR(A/de1&ah4.ub1#7.xb1.Wc1!xd1(5/
ShortFLT.Library.bdry_split 29 uX1&mY5#9#8(2/F$bM#D.qB.~Q.uM.iR.bN!oV!dY1(8/e4&mY5#6#5(2/4$bM#D.q\
B.xY1.tN.XZ1._N!qb1!rc1(8/x2$bM#D.qB.pd1.hO.ud1.mO!Wf1!nf1(8/gP!yY2/A!dZ2/Y2!gb2/A!rb2/W5!sg2/A!X\
h2/j4!ll2/A!wl2/l5!gr2/d1!os2/u4!dZ2/A!sx2/U!sg2/r3!gb2/j1!vX3/a1!wl2/Y2!rb2/S!Xh2/xD&qh1.fu1(1/d\
5&qh1.cv1(1/w4&g2$z1.dw1(2/~1&nY5$z1.dw1(2/q3&oY5.cv1.fu1!as3(3/c2&pY5$z1.dw1(2/
ShortFLT.Library.bdry_sub 18 qd2!pd2/A!_d2/q4!pi2/e3!yl2/o3!lp2/A!wp2/e1!Zr2/l1!ps2/gK&qh1.cz1(1/\
Y5&qh1.X_1(1/v1&~i5.W~1!wg3$z1(3/b3&g2$z1.W~1(2/~1&nY5$z1.W~1(2/Z1&O.X_1.cz1!Xj3(3/p3&O._W2.X_1!W\
w3(3/H&Wj5.X_1$n8$3.pi3$m1$2%1$ld1%1(1(3(3!Xj3!af3$z1(5/w2&_i5$z1.W~1!yn3.X_1!iy3(5/W2&Xj5$z1.W~1\
!yn3.X_1!iy3(5/
ShortFLT.Library.bernR 5 f3&We6#3#1#2.b2.i2!X3(6/N&Xe6#4#2.m3.s3!z3(5/xO.WB$ZF$0$v4,DH&ae6#5#0#3(\
3(4^/f5&Ze6#4#2#5$G$0$t4$0$l5$0$m5$0$d6$0._6(2(2(2(2#5(3.nW1.u4!wX1(7/gU&Ye6#4#5.u4!dY1.f6!xU(6/
ShortFLT.Library.boolF.match_1_1 1 xE$j8.J&fs6#1#0(2(2/
ShortFLT.Library.cardPrime 5 ZZ1$bu3#F.eR#2#C!YZ1(5/~6!yf1/sA$kg8#F#F.fR.zW1.kS#1#0.jp1(8/z9$Wu3#\
G.as1.lr1(3/i8&2.fa2.Za2!_a2.gX2!ad2(5/
ShortFLT.Library.cauchyA 37 XG$tA$3$bR(2/_2$wW3$0$0$3.u8.u8.s1$t1$~t1(8/X1.th2/0$xW3$0$0$3.u8.u8.\
s1#4#2(8/n4$xK$3$tP.rM.oN.vM.vM!oO$_6$3.vM(2(8/aT&wm7.rM#F#G.iE!rO.yM(6/l2&ti2.Xt1.ys1!mt1#F!Wu1.\
Zs1!it1(7/o5$zI.dw1.gw1(2/W1$zI.jw1.nw1(2/~3&ym7.z~1.wy1.wW2#G.nu1!xY2.Y_1!nX2.uy1!rW2.a_1#0(C/2&\
xm7.gy1.aX2.h~1!__1.ey1.eW2.ZY2!zz1.cy1!py1.nu1!_Y2(C/1&_6.lu1.bv1!Xw1.nu1!YZ2(5/z9$pu2$3.lD(2/v3\
$wW3$0$0$0.u8.u8.u8#0!vm2(8/p1&rf1/n3&gh1.wo2#0(2/uU&_m7.Yu2#1.cu2#J!hq3(5/5&zm7.wo2.gp2#I;wq3F(4\
/b7;Yy3F/w6&zV#1!WZ4(2/gI&Wn7#2!gr4.gp2#I!yq4(5/5&~m7#1.k~3#H;ir4F(4/k3$vF/xA$tA$0$W7(2/z1$Wn1$0.\
u8$rA!va5$0.u8.ja5!wb5.ya5(9/9$wc4$0.u8$YS$4$vV$mR(6/0$Wn1$0.u8$rA!va5$0.u8.aL!bc5#P(9/n3$xy6$0$0\
.u8.u8#0(5/qJ&ww5.mx5.ex5.gx5!zx5#Z1!vy5.tw5!vx5(8/W3$iY1$3#i1$t7.i~5#g1.zz5.Y_5(7/m1&Xn7#a1#V.Z_\
5#C!vX6._z5#0(7/0&tC.rz5._z5$W9#i1$rq1#i1$uo5#i1.i~5(2(2.Y_5(3!kW6#a1#C!~X6(7/yA$ew4$0.Z9$3$bR.ib\
6.Xc6.wa6#1#a1!yi6(A/ja1&Yn7#f1.wl7.yl7!Xn7(4/gA$ew4$3._2$3$bR.kt7.~t7.zs7#1#a1!rx7(A/WD$i_7$3._2\
#k1#j1#i1.Wb8$m3$3#k1#k1.jx6.ra8$m3$3#k1#k1$t3$3#k1$z3$3#k1.Yw6$y3$3#k1.Ww6$x3$3#k1.~k6.~v6$w3$3#\
k1._k6.iw6.kb8(5(5(4(4(3.fX8.cb8(6(6.cb8#4#0!qe8(B/rM&Yn7#K.wl7.zv8!g~8(4/
ShortFLT.Library.chain 6 sD!rD/h1&WI,c1E.kE#0.qE!WF(5/a4&W7.eH!cJ.rH!YJ(4/s1$Yn3$0$4.kJ.nJ!zK(5/c\
5&XI.lN.pM.ZN!wO.gM!aQ(6/lc1&YI.zQ,gUF#2.uQ#0.gQ!jS(7/
ShortFLT.Library.chain._proof_1_2 1 WV&db1$d1$1$1$1.L#0$hz1.b4$1$Ww1$E$0$0$0,a1H,~1H$w1$1$0$x2$fN\
#0(1.z3(5(6.Z4(2^#0(3(6#0$zY2#0$hz1.b4$1$Ww1$E$0$0$0,a1H,~1H$w1$1$0$x2$fN#0(1.z3(5(6.Z4(2^#0(3(2(\
3/
ShortFLT.Library.chain._proof_1_3 1 nQ$k6$F$1$M$1$1$1.l2.l4.X4(6#1(3$F$1.l4.s1(3.o4$pQ#1.X4(2$F$1\
$M$1$1$1.l2.l4.X4(6#1(3&ow5$d1$1$1$1,i4H#2$hz1,_4H$1$Ww1$E$0$0$0,VI,w1I$w1$1$0$x2$fN#0(1,r2H(5(6,\
y4H(2^#2(3(6$hz1,_4H$1$Ww1$E$0$0$0,VI,w1I$w1$1$0$x2$fN#0(1,r2H(5(6,y4H(2^#2(3#2#0(4^$F$1.l4.s1(3$\
oL,m4H,y2H&pw5$d1$1$1$1,i4H#2$hz1,_4H$1$Ww1$E$0$0$0,VI,w1I$w1$1$0$x2$fN#0(1,r2H(5(6,y4H(2^#2(3(6#\
0$hz1,_4H$1$Ww1$E$0$0$0,VI,w1I$w1$1$0$x2$fN#0(1,r2H(5(6,y4H(2^#2(3#2#1(5&qw5#2$d1$1$1$1,i4H#2$hz1\
,_4H$1$Ww1$E$0$0$0,VI,w1I$w1$1$0$x2$fN#0(1,r2H(5(6,y4H(2^#2(3(6$hz1,_4H$1$Ww1$E$0$0$0,VI,w1I$w1$1\
$0$x2$fN#0(1,r2H(5(6,y4H(2^#2(3$dI#2$hz1,_4H$1$Ww1$E$0$0$0,VI,w1I$w1$1$0$x2$fN#0(1,r2H(5(6,y4H(2^\
#2(3(2(4(4^(6/
ShortFLT.Library.coeffLe 5 nR&gf8.pO#I#E(3/bH&hf8.xc1.ch1.eh1!jh1.kc1!hd1#H.sd1!qi1.rc1$kW1$0$d7#\
H#1(4(B/rN&if8#5.dZ1#0(3/k9&jf8#2.XX2#0.zi2!pj2(5/~2&kf8.Zl2#N.bk2!~l2#I(5/
ShortFLT.Library.coeffLe._proof_1_1 1 Y8&rp8#1#2.h1#0(4/
ShortFLT.Library.coeffLe._proof_1_2 1 t9&eW9#1.l1#0(3/
ShortFLT.Library.coeffLe._proof_1_3 1 _8&eh9#2#1.l1#0(4/
ShortFLT.Library.colMul 20 hI&haA.rE.mG.~G!WI(4/g1&iaA.mG.rE!rJ.~G!dJ(5/2&gaA.YF.p8!cG.rE.iF!uJ(6\
/u1&kaA.mG.rE!nL.~G!WI(5/K&laA.rE.mG.~G!dJ(4/2&jaA.YF!jK.rE.p8.iF!fM(6/2&faA.vC.u6.p8.rC!jE.rB!bE\
.i8!iM(9/m2&fB.yN!xO.p8(3/q1&oaA.mP.rE!eQ(3/W1&paA.rE!pR.mP!cR(4/2&naA.yN.p8!_O.YF!sR(5/O&pA.yN!j\
S.p8(3/S&raA.rE!iT.mP!eQ(4/E&saA.mP!cR.rE(3/2&qaA.yN.p8!mS.YF!_T(5/2&maA.vC!lN.rB.u6.qB!fN.i8!XU(\
8/4&eaA.l7.j5.f6.c7!cU.h5!l9(7/w7$rB$0.ja1$Y5.pa1$kd1.pU.Wa1!tb1(8/m1$rB$0.nc1$Y5.qc1$kd1.tU.Wa1!\
hd1(8/6&taA.Za1.sa1!Wb1.db1.pU!ec1.lc1.tc1!yc1.Wd1.rU.u6.Y7!sd1!Yc1$kZ1#7$0.eV.YW1#7$M$0$0$0,jVH$\
u5$0$K#8#0#2(3#6#0#2(2#3#0(1,e6H(5$u5$0$K#8#0#5(3#6#0#5(2$E$0$0$0,p4H#3#0(1,Z7H(6,e6H(5(6^(5!nZ1!\
pd1$kZ1#7$0.eV.YW1#7$E$0$0$0,gW1H$ao8#8#8$0#6,c5H#5#4#2#0(9#3#0(1(6^(5!fZ1(K/
ShortFLT.Library.colMul._proof_1_1 1 z4&Xp1.K.M(2/
ShortFLT.Library.colMul._proof_1_2 1 s3#0!i3(1/
ShortFLT.Library.colMul._proof_1_3 1 z3#1!p3(1/
ShortFLT.Library.colMul._proof_1_4 1 w4&wz2.K.M(2/
ShortFLT.Library.colMul._proof_1_5 1 e5&bh3.R(1/
ShortFLT.Library.colMul._proof_1_6 1 X3#0!t2(1/
ShortFLT.Library.colMul._proof_1_7 1 w2#1!m2(1/
ShortFLT.Library.colMul._proof_1_8 1 g5&ss4.R(1/
ShortFLT.Library.colScale 5 d8&gm1.Z2.s2!~3$sy7#6.s7#4.a8#3.b2#3(7.b2!b8!m7(7/eX1&aj5.ba1.ca1$_5$\
0.tC.ba1#3(4.Za1(4/0&Zj5.Za1.ca1.ba1!mf1(4/Y8&bj5.aR.ZR!Zl1.wP!dn1.tR!jl1(7/4&Yj5.kK.~O!eQ.oL.jM.\
lM!jO!tn1(8/
ShortFLT.Library.desc4 15 y7&gs6#5#4#7#0(4/T$bS/H$sW1#4.H#1(3/c6!jF/c2$qh2.tE$kk1.pE.sE!sG(3(2/q3\
$fa5.H$pc9(2/1$k2.dK.gK.tK.lL!bK(5/p1&zE/rk1&hs6.iZ2#0.nZ2(3/X2&is6.yc2#0.tc2(3/n6$bS/G&ks6.tc2.y\
c2#D.me2!nk2!pk2#3(7/2&js6#m2.tc2.yc2#8.me2!Wl2(6/j3&ls6.vl2.xl2.nl2#5(4/x7&ms6.vl2.xl2.nl2#5(4/
ShortFLT.Library.desc4._proof_1_1 1 mI$wp1.a1#2$k6$F$1$k1$1$1$1.A#2.a1(6.W6(3$F$1$k1$1$1$1.A#2.a1\
(6.u1(3$F$1$k1$1$1$1.A#2.a1(6.W6(3$wR#2(1$F$1$k1$1$1$1.A#2.a1(6.W6(3&y3$k1$1$1$1,AH#3,a1H(6#0(2^$\
F$1$k1$1$1$1.A#2.a1(6.u1(3$k6$V$1$l2$1$W4$1$Z6$1$g5(2(2(2$k1$1$1$1,AH#3,a1H(6,u1H(4$V$1$l2$1$W4$1\
$Z6$1$g5(2(2(2,u1H$k1$1$1$1,AH#3,a1H(6(4$F$1$k1$1$1$1,AH#3,a1H(6,W6H(3$jI$1$g5$k1$1$1$1,AH#3,a1H(\
6,u1H#1(5$V$1$l2$1$W4$1$Z6$1$g5(2(2(2$k1$1$1$1,AH#3,a1H(6,u1H(4$oL$k1$1$1$1,AI#4,a1I(6,W6I&Xb7$k1\
$1$1$1,AI#4,a1I(6#0#1(3&~S$k1$1$1$1,AI#4,a1I(6(1(4^$V$1$l2$1$W4$1$Z6$1$g5(2(2(2,u1H$k1$1$1$1,AH#3\
,a1H(6(4$oL$k1$1$1$1,AI#4,a1I(6,W6I&Yb7$k1$1$1$1,AI#4,a1I(6#0#1(3&~S$k1$1$1$1,AI#4,a1I(6(1(4^(6^(\
6(3/
ShortFLT.Library.desc4._proof_1_2 1 fY2$wp1.X1#6$k6$F$1,c3F.vD(3,i3F$F$1,c3F.vD(3$wR#6(1$F$1,c3F.\
vD(3&y3.c3#0(2^,i3F$k6$F$1,c3H,vDH(3,i3H$F$1.c3,vDH(3$wR#8(1$F$1,c3H,vDH(3$k6$V$1$o4$M$1$1$1,AI$t\
2$1$1$1$f6$1$r6(2$a1$1$1$1,h1I#8,X1I(6,i2I(6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,h1I#A,X1I(6,i2I(6(6$t2$1\
$1$1$f6$1$r6(2$a1$1$1$1,h1I#9,X1I(6,i2I(6(4$vO$1$l6$M$1$1$1,AI$t2$1$1$1$f6$1$r6(2$a1$1$1$1,h1I#8,\
X1I(6,i2I(6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,h1I#A,X1I(6,i2I(6(6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,h1I#9,X1I\
(6,i2I(6(4$F$1,c3H,vDI(3$hh1$M$1$1$1,AI$t2$1$1$1$f6$1$r6(2$a1$1$1$1,h1I#8,X1I(6,i2I(6$t2$1$1$1$f6\
$1$r6(2$a1$1$1$1,h1I#A,X1I(6,i2I(6(6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,h1I#9,X1I(6,i2I(6(2$V$1$o4$M$1$1\
$1,AI$t2$1$1$1$f6$1$r6(2$a1$1$1$1,h1I#8,X1I(6,i2I(6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,h1I#A,X1I(6,i2I(6\
(6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,h1I#9,X1I(6,i2I(6(4$oL,c3I,vDJ&Zn7$t2$1$1$1$f6$1$r6(2$a1$1$1$1,h1J\
#9,X1J(6,i2J(6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,h1J#B,X1J(6,i2J(6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,h1J#A,X1\
J(6,i2J(6#0$k1$1$1$1,a2J$a1$1$1$1,h1J#9,X1J(6,i2J(6,c3I#5$k1$1$1$1,a2J$a1$1$1$1,h1J#B,X1J(6,i2J(6\
$k1$1$1$1,a2J#B,X1J(6#6#3#B#9#A#8#2$iB$a1$1$1$1,h1J#9,X1J(6,i2J(2$iB$a1$1$1$1,h1J#B,X1J(6,i2J(2$k\
1$1$1$1,a2J$a1$1$1$1,h1J#A,X1J(6,i2J(6$iB$a1$1$1$1,h1J#A,X1J(6,i2J(2(K&~S,c3I(1(4^$vO$1$l6$M$1$1$\
1,AI$t2$1$1$1$f6$1$r6(2$a1$1$1$1,h1I#8,X1I(6,i2I(6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,h1I#A,X1I(6,i2I(6(\
6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,h1I#9,X1I(6,i2I(6(4$oL,c3I,vDJ&an7$t2$1$1$1$f6$1$r6(2$a1$1$1$1,h1J#\
A,X1J(6,i2J(6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,h1J#9,X1J(6,i2J(6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,h1J#B,X1J\
(6,i2J(6#0$k1$1$1$1,a2J$a1$1$1$1,h1J#9,X1J(6,i2J(6,c3I#5$k1$1$1$1,a2J$a1$1$1$1,h1J#B,X1J(6,i2J(6$\
k1$1$1$1,a2J#B,X1J(6#6#3#B#9#A#8$k1$1$1$1,a2J$a1$1$1$1,h1J#A,X1J(6,i2J(6,c3J#4#2#1$iB$a1$1$1$1,h1\
J#A,X1J(6,i2J(2$iB$a1$1$1$1,h1J#9,X1J(6,i2J(2$iB$a1$1$1$1,h1J#B,X1J(6,i2J(2(N&~S,c3I(1(4^(6^,i3H$\
k6$V$1$o4$M$1$1$1,AI$t2$1$1$1$f6$1$r6(2$a1$1$1$1,h1I#8,X1I(6,i2I(6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,h1\
I#A,X1I(6,i2I(6(6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,h1I#9,X1I(6,i2I(6(4$vO$1$l6$M$1$1$1,AI$t2$1$1$1$f6$\
1$r6(2$a1$1$1$1,h1I#8,X1I(6,i2I(6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,h1I#A,X1I(6,i2I(6(6$t2$1$1$1$f6$1$r\
6(2$a1$1$1$1,h1I#9,X1I(6,i2I(6(4$F$1,c3H,vDI(3$hh1$M$1$1$1,AI$t2$1$1$1$f6$1$r6(2$a1$1$1$1,h1I#8,X\
1I(6,i2I(6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,h1I#A,X1I(6,i2I(6(6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,h1I#9,X1I(\
6,i2I(6(2$V$1$o4$M$1$1$1,AI$t2$1$1$1$f6$1$r6(2$a1$1$1$1,h1I#8,X1I(6,i2I(6$t2$1$1$1$f6$1$r6(2$a1$1\
$1$1,h1I#A,X1I(6,i2I(6(6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,h1I#9,X1I(6,i2I(6(4$oL,c3I,vDJ&bn7$t2$1$1$1$\
f6$1$r6(2$a1$1$1$1,h1J#9,X1J(6,i2J(6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,h1J#B,X1J(6,i2J(6$t2$1$1$1$f6$1$\
r6(2$a1$1$1$1,h1J#A,X1J(6,i2J(6#0$k1$1$1$1,a2J$a1$1$1$1,h1J#9,X1J(6,i2J(6,c3I#5$k1$1$1$1,a2J$a1$1\
$1$1,h1J#B,X1J(6,i2J(6$k1$1$1$1,a2J#B,X1J(6#6#3#B#9#A#8$k1$1$1$1,a2J$a1$1$1$1,h1J#A,X1J(6,i2J(6,c\
3J#4#2#1$iB$a1$1$1$1,h1J#9,X1J(6,i2J(2$iB$a1$1$1$1,h1J#B,X1J(6,i2J(2$iB$a1$1$1$1,h1J#A,X1J(6,i2J(\
2(N&~S,c3I(1(4^$vO$1$l6$M$1$1$1,AI$t2$1$1$1$f6$1$r6(2$a1$1$1$1,h1I#8,X1I(6,i2I(6$t2$1$1$1$f6$1$r6\
(2$a1$1$1$1,h1I#A,X1I(6,i2I(6(6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,h1I#9,X1I(6,i2I(6(4$oL,c3I,vDJ&cn7$t2\
$1$1$1$f6$1$r6(2$a1$1$1$1,h1J#A,X1J(6,i2J(6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,h1J#9,X1J(6,i2J(6$t2$1$1$\
1$f6$1$r6(2$a1$1$1$1,h1J#B,X1J(6,i2J(6#0$k1$1$1$1,a2J$a1$1$1$1,h1J#9,X1J(6,i2J(6,c3I#5$k1$1$1$1,a\
2J$a1$1$1$1,h1J#B,X1J(6,i2J(6$k1$1$1$1,a2J#B,X1J(6#6#3#B#9#A#8$k1$1$1$1,a2J$a1$1$1$1,h1J#A,X1J(6,\
i2J(6,c3J#4#2#1$iB$a1$1$1$1,h1J#A,X1J(6,i2J(2$iB$a1$1$1$1,h1J#9,X1J(6,i2J(2$iB$a1$1$1$1,h1J#B,X1J\
(6,i2J(2(N&~S,c3I(1(4^(6^(6^(6(3/
ShortFLT.Library.desc4._proof_1_3 1 fL&ZI#1#3#2#0(4/
ShortFLT.Library.desc4._proof_1_4 1 fa3$1$1$1$F$1$M$1$1$1,AJ$a1$1$1$1,QJ#1,l1J(6$a1$1$1$1,QJ#0,l1\
J(6(6$a1$1$1$1,QJ#2,j1J(6(3$R$mW1$1$kb1,j1K#1(4(1$F$1$k1$1$1$1,g2L$a1$1$1$1,QL#4,j1L(6,p2L(6$k1$1\
$1$1,g2L#4,j1L(6(3$F$1$k1$1$1$1,g2M$a1$1$1$1,QM$a1$1$1$1,QM#4,j1M(6,j1M(6,p2M(6$k1$1$1$1,g2M$a1$1\
$1$1,QM#4,j1M(6,j1M(6(3$F$1$k1$1$1$1,g2N$a1$1$1$1,QN$a1$1$1$1,QN#4,j1N(6,j1N(6,p2N(6$k1$1$1$1,g2N\
$a1$1$1$1,QN#4,j1N(6,j1N(6(3$F$1$k1$1$1$1,g2O$a1$1$1$1,QO#6,j1O(6,p2O(6$k1$1$1$1,g2O#6,j1O(6(3$F$\
1$k1$1$1$1,g2P$a1$1$1$1,QP#6,j1P(6,p2P(6$k1$1$1$1,g2P#6,j1P(6(3$F$1$k1$1$1$1,g2Q$a1$1$1$1,QQ$a1$1\
$1$1,QQ#8,j1Q(6,j1Q(6,p2Q(6$k1$1$1$1,g2Q#8,j1Q(6(3$k6$F$1$k1$1$1$1,g2Q#8,j1Q(6,uFQ(3$F$1$k1$1$1$1\
,g2Q#8,j1Q(6,yIQ(3$F$1$k1$1$1$1,g2Q$a1$1$1$1,QQ$a1$1$1$1,QQ#8,j1Q(6,j1Q(6,p2Q(6$k1$1$1$1,g2Q#8,j1\
Q(6(3$wR#8(1$F$1$k1$1$1$1,g2Q#8,j1Q(6,uFQ(3$k6$F$1$k1$1$1$1,g2R$a1$1$1$1,QR#9,j1R(6,j1R(6,uFR(3$F\
$1$k1$1$1$1,g2R$a1$1$1$1,QR#9,j1R(6,j1R(6,yIR(3$F$1$k1$1$1$1,g2R$a1$1$1$1,QR$a1$1$1$1,QR#9,j1R(6,\
j1R(6,p2R(6$k1$1$1$1,g2R#9,j1R(6(3$wR$a1$1$1$1,QR#9,j1R(6(1$F$1$k1$1$1$1,g2R$a1$1$1$1,QR#9,j1R(6,\
j1R(6,uFR(3&lo2$k1$1$1$1,g2S$a1$1$1$1,QS#A,j1S(6,j1S(6#0$k1$1$1$1,g2S$a1$1$1$1,QS$a1$1$1$1,QS#A,j\
1S(6,j1S(6,p2S(6#5$k1$1$1$1,g2S#A,j1S(6#1(6^$F$1$k1$1$1$1,g2R$a1$1$1$1,QR#9,j1R(6,j1R(6,yIR(3$k6$\
V$1$o4$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QS#A,j1S(6,j1S(6$E$1$1$1,b1S,j1S$t2$1$1$1$f6$1$r6(2$a1$1$1$1,Q\
S#A,j1S(6,p2S(6(6(4$vO$1$l6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QS#A,j1S(6,j1S(6$E$1$1$1,b1S,j1S$t2$1$1$1\
$f6$1$r6(2$a1$1$1$1,QS#A,j1S(6,p2S(6(6(4$F$1$k1$1$1$1,g2S$a1$1$1$1,QS$a1$1$1$1,QS#A,j1S(6,j1S(6,p\
2S(6$k1$1$1$1,g2S#A,j1S(6(3$hh1$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QS#A,j1S(6,j1S(6$E$1$1$1,b1S,j1S$t2$1\
$1$1$f6$1$r6(2$a1$1$1$1,QS#A,j1S(6,p2S(6(6(2$V$1$o4$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QS#A,j1S(6,j1S(6$\
E$1$1$1,b1S,j1S$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QS#A,j1S(6,p2S(6(6(4$oL$k1$1$1$1,g2T$a1$1$1$1,QT$a1$1\
$1$1,QT#B,j1T(6,j1T(6,p2T(6$k1$1$1$1,g2T#B,j1T(6&WjA$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QT#B,j1T(6,j1T(6\
$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QT#B,j1T(6,p2T(6#0$k1$1$1$1,g2T$a1$1$1$1,QT$a1$1$1$1,QT#B,j1T(6,j1T(\
6,p2T(6$k1$1$1$1,g2T$a1$1$1$1,QT#B,j1T(6,j1T(6#6#1#B$iB$a1$1$1$1,QT#B,j1T(6,j1T(2$k1$1$1$1,g2T$a1\
$1$1$1,QT#B,j1T(6,p2T(6$iB$a1$1$1$1,QT#B,j1T(6,p2T(2$k1$1$1$1,g2T#B,j1T(6(C&dP$k1$1$1$1,g2T#B,j1T\
(6#2$k1$1$1$1,g2T$a1$1$1$1,QT$a1$1$1$1,QT#B,j1T(6,j1T(6,p2T(6(3(4^$vO$1$l6$t2$1$1$1$f6$1$r6(2$a1$\
1$1$1,QS#A,j1S(6,j1S(6$E$1$1$1,b1S,j1S$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QS#A,j1S(6,p2S(6(6(4$oL$k1$1$1\
$1,g2T$a1$1$1$1,QT$a1$1$1$1,QT#B,j1T(6,j1T(6,p2T(6$k1$1$1$1,g2T#B,j1T(6&XjA$t2$1$1$1$f6$1$r6(2$a1\
$1$1$1,QT#B,j1T(6,p2T(6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QT#B,j1T(6,j1T(6#0$k1$1$1$1,g2T$a1$1$1$1,QT$a\
1$1$1$1,QT#B,j1T(6,j1T(6,p2T(6$k1$1$1$1,g2T$a1$1$1$1,QT#B,j1T(6,j1T(6#6$k1$1$1$1,g2T$a1$1$1$1,QT#\
B,j1T(6,p2T(6$k1$1$1$1,g2T#B,j1T(6#4#1#B$iB$a1$1$1$1,QT#B,j1T(6,p2T(2$iB$a1$1$1$1,QT#B,j1T(6,j1T(\
2(D&dP$k1$1$1$1,g2T#B,j1T(6#2$k1$1$1$1,g2T$a1$1$1$1,QT$a1$1$1$1,QT#B,j1T(6,j1T(6,p2T(6(3(4^(6^(6^\
$F$1$k1$1$1$1,g2Q#8,j1Q(6,yIQ(3$k6$F$1$k1$1$1$1,g2R$a1$1$1$1,QR#9,j1R(6,j1R(6,uFR(3$F$1$k1$1$1$1,\
g2R$a1$1$1$1,QR#9,j1R(6,j1R(6,yIR(3$F$1$k1$1$1$1,g2R$a1$1$1$1,QR$a1$1$1$1,QR#9,j1R(6,j1R(6,p2R(6$\
k1$1$1$1,g2R#9,j1R(6(3$wR$a1$1$1$1,QR#9,j1R(6(1$F$1$k1$1$1$1,g2R$a1$1$1$1,QR#9,j1R(6,j1R(6,uFR(3$\
k6$V$1$o4$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QS#A,j1S(6,j1S(6$M$1$1$1,AS$E$1$1$1,b1S,j1S$t2$1$1$1$f6$1$r\
6(2$a1$1$1$1,QS#A,j1S(6,p2S(6(6,yIS(6(4$vO$1$l6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QS#A,j1S(6,j1S(6$M$1$\
1$1,AS$E$1$1$1,b1S,j1S$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QS#A,j1S(6,p2S(6(6,yIS(6(4$F$1$k1$1$1$1,g2S$a1\
$1$1$1,QS$a1$1$1$1,QS#A,j1S(6,j1S(6,p2S(6$k1$1$1$1,g2S#A,j1S(6(3$hh1$t2$1$1$1$f6$1$r6(2$a1$1$1$1,\
QS#A,j1S(6,j1S(6$M$1$1$1,AS$E$1$1$1,b1S,j1S$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QS#A,j1S(6,p2S(6(6,yIS(6(\
2$V$1$o4$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QS#A,j1S(6,j1S(6$M$1$1$1,AS$E$1$1$1,b1S,j1S$t2$1$1$1$f6$1$r6\
(2$a1$1$1$1,QS#A,j1S(6,p2S(6(6,yIS(6(4$oL$k1$1$1$1,g2T$a1$1$1$1,QT$a1$1$1$1,QT#B,j1T(6,j1T(6,p2T(\
6$k1$1$1$1,g2T#B,j1T(6&YjA$k1$1$1$1,g2T$a1$1$1$1,QT$a1$1$1$1,QT#B,j1T(6,j1T(6,p2T(6$k1$1$1$1,g2T$\
a1$1$1$1,QT#B,j1T(6,j1T(6#6#1$k1$1$1$1,g2T#B,j1T(6(5&ZjA$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QT#B,j1T(6,j\
1T(6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QT#B,j1T(6,p2T(6#0$k1$1$1$1,g2T$a1$1$1$1,QT$a1$1$1$1,QT#B,j1T(6,\
j1T(6,p2T(6$k1$1$1$1,g2T$a1$1$1$1,QT#B,j1T(6,j1T(6#6$k1$1$1$1,g2T$a1$1$1$1,QT#B,j1T(6,p2T(6$k1$1$\
1$1,g2T#B,j1T(6#4#2#B$iB$a1$1$1$1,QT#B,j1T(6,j1T(2$iB$a1$1$1$1,QT#B,j1T(6,p2T(2(D(4^$vO$1$l6$t2$1\
$1$1$f6$1$r6(2$a1$1$1$1,QS#A,j1S(6,j1S(6$M$1$1$1,AS$E$1$1$1,b1S,j1S$t2$1$1$1$f6$1$r6(2$a1$1$1$1,Q\
S#A,j1S(6,p2S(6(6,yIS(6(4$oL$k1$1$1$1,g2T$a1$1$1$1,QT$a1$1$1$1,QT#B,j1T(6,j1T(6,p2T(6$k1$1$1$1,g2\
T#B,j1T(6&YjA$k1$1$1$1,g2T$a1$1$1$1,QT$a1$1$1$1,QT#B,j1T(6,j1T(6,p2T(6$k1$1$1$1,g2T$a1$1$1$1,QT#B\
,j1T(6,j1T(6#6#1$k1$1$1$1,g2T#B,j1T(6(5&ajA$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QT#B,j1T(6,p2T(6$t2$1$1$1\
$f6$1$r6(2$a1$1$1$1,QT#B,j1T(6,j1T(6#0$k1$1$1$1,g2T$a1$1$1$1,QT#B,j1T(6,p2T(6$k1$1$1$1,g2T#B,j1T(\
6#4#2#B$iB$a1$1$1$1,QT#B,j1T(6,p2T(2$k1$1$1$1,g2T$a1$1$1$1,QT#B,j1T(6,j1T(6$iB$a1$1$1$1,QT#B,j1T(\
6,j1T(2$k1$1$1$1,g2T$a1$1$1$1,QT$a1$1$1$1,QT#B,j1T(6,j1T(6,p2T(6(C(4^(6^$F$1$k1$1$1$1,g2R$a1$1$1$\
1,QR#9,j1R(6,j1R(6,yIR(3&bjA$k1$1$1$1,g2S$a1$1$1$1,QS#A,j1S(6,j1S(6#0$k1$1$1$1,g2S$a1$1$1$1,QS$a1\
$1$1$1,QS#A,j1S(6,j1S(6,p2S(6#5$k1$1$1$1,g2S#A,j1S(6#1(6^(6^(6$F$1$k1$1$1$1,g2R$a1$1$1$1,QR$a1$1$\
1$1,QR#8,j1R(6,j1R(6,p2R(6$k1$1$1$1,g2R#8,j1R(6(3$k6$F$1$k1$1$1$1,g2R#8,j1R(6,uFR(3$F$1$k1$1$1$1,\
g2R#8,j1R(6,yIR(3$F$1$k1$1$1$1,g2R$a1$1$1$1,QR$a1$1$1$1,QR#8,j1R(6,j1R(6,p2R(6$k1$1$1$1,g2R#8,j1R\
(6(3$wR#8(1$F$1$k1$1$1$1,g2R#8,j1R(6,uFR(3$k6$F$1$k1$1$1$1,g2S$a1$1$1$1,QS#9,j1S(6,j1S(6,uFS(3$F$\
1$k1$1$1$1,g2S$a1$1$1$1,QS#9,j1S(6,j1S(6,yIS(3$F$1$k1$1$1$1,g2S$a1$1$1$1,QS$a1$1$1$1,QS#9,j1S(6,j\
1S(6,p2S(6$k1$1$1$1,g2S#9,j1S(6(3$wR$a1$1$1$1,QS#9,j1S(6(1$F$1$k1$1$1$1,g2S$a1$1$1$1,QS#9,j1S(6,j\
1S(6,uFS(3&lo2$k1$1$1$1,g2T$a1$1$1$1,QT#A,j1T(6,j1T(6#0$k1$1$1$1,g2T$a1$1$1$1,QT$a1$1$1$1,QT#A,j1\
T(6,j1T(6,p2T(6#5$k1$1$1$1,g2T#A,j1T(6#1(6^$F$1$k1$1$1$1,g2S$a1$1$1$1,QS#9,j1S(6,j1S(6,yIS(3$k6$V\
$1$o4$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QT#A,j1T(6,j1T(6$E$1$1$1,b1T,j1T$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QT\
#A,j1T(6,p2T(6(6(4$vO$1$l6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QT#A,j1T(6,j1T(6$E$1$1$1,b1T,j1T$t2$1$1$1$\
f6$1$r6(2$a1$1$1$1,QT#A,j1T(6,p2T(6(6(4$F$1$k1$1$1$1,g2T$a1$1$1$1,QT$a1$1$1$1,QT#A,j1T(6,j1T(6,p2\
T(6$k1$1$1$1,g2T#A,j1T(6(3$hh1$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QT#A,j1T(6,j1T(6$E$1$1$1,b1T,j1T$t2$1$\
1$1$f6$1$r6(2$a1$1$1$1,QT#A,j1T(6,p2T(6(6(2$V$1$o4$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QT#A,j1T(6,j1T(6$E\
$1$1$1,b1T,j1T$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QT#A,j1T(6,p2T(6(6(4$oL$k1$1$1$1,g2U$a1$1$1$1,QU$a1$1$\
1$1,QU#B,j1U(6,j1U(6,p2U(6$k1$1$1$1,g2U#B,j1U(6&WjA$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QU#B,j1U(6,j1U(6$\
t2$1$1$1$f6$1$r6(2$a1$1$1$1,QU#B,j1U(6,p2U(6#0$k1$1$1$1,g2U$a1$1$1$1,QU$a1$1$1$1,QU#B,j1U(6,j1U(6\
,p2U(6$k1$1$1$1,g2U$a1$1$1$1,QU#B,j1U(6,j1U(6#6#1#B$iB$a1$1$1$1,QU#B,j1U(6,j1U(2$k1$1$1$1,g2U$a1$\
1$1$1,QU#B,j1U(6,p2U(6$iB$a1$1$1$1,QU#B,j1U(6,p2U(2$k1$1$1$1,g2U#B,j1U(6(C&dP$k1$1$1$1,g2U#B,j1U(\
6#2$k1$1$1$1,g2U$a1$1$1$1,QU$a1$1$1$1,QU#B,j1U(6,j1U(6,p2U(6(3(4^$vO$1$l6$t2$1$1$1$f6$1$r6(2$a1$1\
$1$1,QT#A,j1T(6,j1T(6$E$1$1$1,b1T,j1T$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QT#A,j1T(6,p2T(6(6(4$oL$k1$1$1$\
1,g2U$a1$1$1$1,QU$a1$1$1$1,QU#B,j1U(6,j1U(6,p2U(6$k1$1$1$1,g2U#B,j1U(6&XjA$t2$1$1$1$f6$1$r6(2$a1$\
1$1$1,QU#B,j1U(6,p2U(6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QU#B,j1U(6,j1U(6#0$k1$1$1$1,g2U$a1$1$1$1,QU$a1\
$1$1$1,QU#B,j1U(6,j1U(6,p2U(6$k1$1$1$1,g2U$a1$1$1$1,QU#B,j1U(6,j1U(6#6$k1$1$1$1,g2U$a1$1$1$1,QU#B\
,j1U(6,p2U(6$k1$1$1$1,g2U#B,j1U(6#4#1#B$iB$a1$1$1$1,QU#B,j1U(6,p2U(2$iB$a1$1$1$1,QU#B,j1U(6,j1U(2\
(D&dP$k1$1$1$1,g2U#B,j1U(6#2$k1$1$1$1,g2U$a1$1$1$1,QU$a1$1$1$1,QU#B,j1U(6,j1U(6,p2U(6(3(4^(6^(6^$\
F$1$k1$1$1$1,g2R#8,j1R(6,yIR(3$k6$F$1$k1$1$1$1,g2S$a1$1$1$1,QS#9,j1S(6,j1S(6,uFS(3$F$1$k1$1$1$1,g\
2S$a1$1$1$1,QS#9,j1S(6,j1S(6,yIS(3$F$1$k1$1$1$1,g2S$a1$1$1$1,QS$a1$1$1$1,QS#9,j1S(6,j1S(6,p2S(6$k\
1$1$1$1,g2S#9,j1S(6(3$wR$a1$1$1$1,QS#9,j1S(6(1$F$1$k1$1$1$1,g2S$a1$1$1$1,QS#9,j1S(6,j1S(6,uFS(3$k\
6$V$1$o4$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QT#A,j1T(6,j1T(6$M$1$1$1,AT$E$1$1$1,b1T,j1T$t2$1$1$1$f6$1$r6\
(2$a1$1$1$1,QT#A,j1T(6,p2T(6(6,yIT(6(4$vO$1$l6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QT#A,j1T(6,j1T(6$M$1$1\
$1,AT$E$1$1$1,b1T,j1T$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QT#A,j1T(6,p2T(6(6,yIT(6(4$F$1$k1$1$1$1,g2T$a1$\
1$1$1,QT$a1$1$1$1,QT#A,j1T(6,j1T(6,p2T(6$k1$1$1$1,g2T#A,j1T(6(3$hh1$t2$1$1$1$f6$1$r6(2$a1$1$1$1,Q\
T#A,j1T(6,j1T(6$M$1$1$1,AT$E$1$1$1,b1T,j1T$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QT#A,j1T(6,p2T(6(6,yIT(6(2\
$V$1$o4$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QT#A,j1T(6,j1T(6$M$1$1$1,AT$E$1$1$1,b1T,j1T$t2$1$1$1$f6$1$r6(\
2$a1$1$1$1,QT#A,j1T(6,p2T(6(6,yIT(6(4$oL$k1$1$1$1,g2U$a1$1$1$1,QU$a1$1$1$1,QU#B,j1U(6,j1U(6,p2U(6\
$k1$1$1$1,g2U#B,j1U(6&YjA$k1$1$1$1,g2U$a1$1$1$1,QU$a1$1$1$1,QU#B,j1U(6,j1U(6,p2U(6$k1$1$1$1,g2U$a\
1$1$1$1,QU#B,j1U(6,j1U(6#6#1$k1$1$1$1,g2U#B,j1U(6(5&ZjA$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QU#B,j1U(6,j1\
U(6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QU#B,j1U(6,p2U(6#0$k1$1$1$1,g2U$a1$1$1$1,QU$a1$1$1$1,QU#B,j1U(6,j\
1U(6,p2U(6$k1$1$1$1,g2U$a1$1$1$1,QU#B,j1U(6,j1U(6#6$k1$1$1$1,g2U$a1$1$1$1,QU#B,j1U(6,p2U(6$k1$1$1\
$1,g2U#B,j1U(6#4#2#B$iB$a1$1$1$1,QU#B,j1U(6,j1U(2$iB$a1$1$1$1,QU#B,j1U(6,p2U(2(D(4^$vO$1$l6$t2$1$\
1$1$f6$1$r6(2$a1$1$1$1,QT#A,j1T(6,j1T(6$M$1$1$1,AT$E$1$1$1,b1T,j1T$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QT\
#A,j1T(6,p2T(6(6,yIT(6(4$oL$k1$1$1$1,g2U$a1$1$1$1,QU$a1$1$1$1,QU#B,j1U(6,j1U(6,p2U(6$k1$1$1$1,g2U\
#B,j1U(6&YjA$k1$1$1$1,g2U$a1$1$1$1,QU$a1$1$1$1,QU#B,j1U(6,j1U(6,p2U(6$k1$1$1$1,g2U$a1$1$1$1,QU#B,\
j1U(6,j1U(6#6#1$k1$1$1$1,g2U#B,j1U(6(5&ajA$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QU#B,j1U(6,p2U(6$t2$1$1$1$\
f6$1$r6(2$a1$1$1$1,QU#B,j1U(6,j1U(6#0$k1$1$1$1,g2U$a1$1$1$1,QU#B,j1U(6,p2U(6$k1$1$1$1,g2U#B,j1U(6\
#4#2#B$iB$a1$1$1$1,QU#B,j1U(6,p2U(2$k1$1$1$1,g2U$a1$1$1$1,QU#B,j1U(6,j1U(6$iB$a1$1$1$1,QU#B,j1U(6\
,j1U(2$k1$1$1$1,g2U$a1$1$1$1,QU$a1$1$1$1,QU#B,j1U(6,j1U(6,p2U(6(C(4^(6^$F$1$k1$1$1$1,g2S$a1$1$1$1\
,QS#9,j1S(6,j1S(6,yIS(3&bjA$k1$1$1$1,g2T$a1$1$1$1,QT#A,j1T(6,j1T(6#0$k1$1$1$1,g2T$a1$1$1$1,QT$a1$\
1$1$1,QT#A,j1T(6,j1T(6,p2T(6#5$k1$1$1$1,g2T#A,j1T(6#1(6^(6^(6$F$1$k1$1$1$1,g2S#9,j1S(6,yIS(3$e_1$\
F$1$k1$1$1$1,g2S#9,j1S(6,uFS(3$F$1$k1$1$1$1,g2S#9,j1S(6,yIS(3$wR#9(1$F$1$k1$1$1$1,g2S#9,j1S(6,uFS\
(3#8$wp1,j1T#A#0(3(1^(4$wp1,j1T#B$k6$F$1$k1$1$1$1,g2T#B,j1T(6,uFT(3$F$1$k1$1$1$1,g2T#B,j1T(6,yIT(\
3$F$1$k1$1$1$1,g2T#B,j1T(6,uFT(3$wR#B(1$F$1$k1$1$1$1,g2T#B,j1T(6,uFT(3&y3$k1$1$1$1,g2U#C,j1U(6#0(\
2^$F$1$k1$1$1$1,g2T#B,j1T(6,yIT(3$k6$F$1$k1$1$1$1,g2U#D,j1U(6,uFU(3$F$1$k1$1$1$1,g2U#D,j1U(6,yIU(\
3$F$1$k1$1$1$1,g2U#C,j1U(6,uFU(3$wR#D(1$F$1$k1$1$1$1,g2U#D,j1U(6,uFU(3$k6$V$1$o4$t2$1$1$1$f6$1$r6\
(2$a1$1$1$1,QV#E,j1V(6,p2V(6$M$1$1$1,AV$M$1$1$1,AV$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QV$a1$1$1$1,QV#D,j\
1V(6,j1V(6,p2V(6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QV$a1$1$1$1,QV#C,j1V(6,j1V(6,p2V(6(6,yIV(6(4$vO$1$l6\
$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QV#E,j1V(6,p2V(6$M$1$1$1,AV$M$1$1$1,AV$t2$1$1$1$f6$1$r6(2$a1$1$1$1,Q\
V$a1$1$1$1,QV#D,j1V(6,j1V(6,p2V(6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QV$a1$1$1$1,QV#C,j1V(6,j1V(6,p2V(6(\
6,yIV(6(4$F$1$k1$1$1$1,g2V#D,j1V(6,uFV(3$hh1$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QV#E,j1V(6,p2V(6$M$1$1$1\
,AV$M$1$1$1,AV$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QV$a1$1$1$1,QV#D,j1V(6,j1V(6,p2V(6$t2$1$1$1$f6$1$r6(2$\
a1$1$1$1,QV$a1$1$1$1,QV#C,j1V(6,j1V(6,p2V(6(6,yIV(6(2$V$1$o4$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QV#E,j1V\
(6,p2V(6$M$1$1$1,AV$M$1$1$1,AV$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QV$a1$1$1$1,QV#D,j1V(6,j1V(6,p2V(6$t2$\
1$1$1$f6$1$r6(2$a1$1$1$1,QV$a1$1$1$1,QV#C,j1V(6,j1V(6,p2V(6(6,yIV(6(4$oL$k1$1$1$1,g2W1#E,j1W1(6,u\
FW1&cjA$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QW1#F,j1W1(6,p2W1(6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QW1$a1$1$1$1,\
QW1#E,j1W1(6,j1W1(6,p2W1(6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QW1$a1$1$1$1,QW1#D,j1W1(6,j1W1(6,p2W1(6#0$\
a1$1$1$1,QW1#E,l1W1(6$a1$1$1$1,QW1#D,l1W1(6#F#C$k1$1$1$1,g2W1$a1$1$1$1,QW1#F,j1W1(6,p2W1(6$k1$1$1\
$1,g2W1#F,j1W1(6#A$k1$1$1$1,g2W1$a1$1$1$1,QW1$a1$1$1$1,QW1#E,j1W1(6,j1W1(6,p2W1(6$k1$1$1$1,g2W1#E\
,j1W1(6#5$k1$1$1$1,g2W1#D,j1W1(6#3$k1$1$1$1,g2W1$a1$1$1$1,QW1$a1$1$1$1,QW1#D,j1W1(6,j1W1(6,p2W1(6\
#4#2#1$iB$a1$1$1$1,QW1#F,j1W1(6,p2W1(2#E$iB$a1$1$1$1,QW1$a1$1$1$1,QW1#E,j1W1(6,j1W1(6,p2W1(2#D$iB\
$a1$1$1$1,QW1$a1$1$1$1,QW1#D,j1W1(6,j1W1(6,p2W1(2$qo1$1$hA#E,j1W1,j1W1(5$qo1$1$hA#D,j1W1,j1W1(5(R\
&~S$k1$1$1$1,g2W1#E,j1W1(6(1(4^$vO$1$l6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QV#E,j1V(6,p2V(6$M$1$1$1,AV$M\
$1$1$1,AV$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QV$a1$1$1$1,QV#D,j1V(6,j1V(6,p2V(6$t2$1$1$1$f6$1$r6(2$a1$1$\
1$1,QV$a1$1$1$1,QV#C,j1V(6,j1V(6,p2V(6(6,yIV(6(4$oL$k1$1$1$1,g2W1#E,j1W1(6,uFW1&djA$t2$1$1$1$f6$1\
$r6(2$a1$1$1$1,QW1$a1$1$1$1,QW1#E,j1W1(6,j1W1(6,p2W1(6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QW1$a1$1$1$1,Q\
W1#D,j1W1(6,j1W1(6,p2W1(6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QW1#F,j1W1(6,p2W1(6#0$a1$1$1$1,QW1#E,l1W1(6\
$a1$1$1$1,QW1#D,l1W1(6#F#C$k1$1$1$1,g2W1$a1$1$1$1,QW1$a1$1$1$1,QW1#E,j1W1(6,j1W1(6,p2W1(6$k1$1$1$\
1,g2W1#E,j1W1(6#5$k1$1$1$1,g2W1#D,j1W1(6#3$k1$1$1$1,g2W1$a1$1$1$1,QW1$a1$1$1$1,QW1#D,j1W1(6,j1W1(\
6,p2W1(6#4#2#E$iB$a1$1$1$1,QW1$a1$1$1$1,QW1#E,j1W1(6,j1W1(6,p2W1(2#D$iB$a1$1$1$1,QW1$a1$1$1$1,QW1\
#D,j1W1(6,j1W1(6,p2W1(2$k1$1$1$1,g2W1$a1$1$1$1,QW1#F,j1W1(6,p2W1(6$iB$a1$1$1$1,QW1#F,j1W1(6,p2W1(\
2$qo1$1$hA#E,j1W1,j1W1(5$qo1$1$hA#D,j1W1,j1W1(5(O&~S$k1$1$1$1,g2W1#E,j1W1(6(1(4^(6^$F$1$k1$1$1$1,\
g2U#D,j1U(6,yIU(3$k6$V$1$o4$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QV#E,j1V(6,p2V(6$M$1$1$1,AV$M$1$1$1,AV$t2\
$1$1$1$f6$1$r6(2$a1$1$1$1,QV$a1$1$1$1,QV#D,j1V(6,j1V(6,p2V(6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QV$a1$1$\
1$1,QV#C,j1V(6,j1V(6,p2V(6(6,yIV(6(4$vO$1$l6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QV#E,j1V(6,p2V(6$M$1$1$1\
,AV$M$1$1$1,AV$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QV$a1$1$1$1,QV#D,j1V(6,j1V(6,p2V(6$t2$1$1$1$f6$1$r6(2$\
a1$1$1$1,QV$a1$1$1$1,QV#C,j1V(6,j1V(6,p2V(6(6,yIV(6(4$F$1$k1$1$1$1,g2V#D,j1V(6,uFV(3$hh1$t2$1$1$1\
$f6$1$r6(2$a1$1$1$1,QV#E,j1V(6,p2V(6$M$1$1$1,AV$M$1$1$1,AV$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QV$a1$1$1$\
1,QV#D,j1V(6,j1V(6,p2V(6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QV$a1$1$1$1,QV#C,j1V(6,j1V(6,p2V(6(6,yIV(6(2\
$V$1$o4$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QV#E,j1V(6,p2V(6$M$1$1$1,AV$M$1$1$1,AV$t2$1$1$1$f6$1$r6(2$a1$\
1$1$1,QV$a1$1$1$1,QV#D,j1V(6,j1V(6,p2V(6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QV$a1$1$1$1,QV#C,j1V(6,j1V(6\
,p2V(6(6,yIV(6(4$oL$k1$1$1$1,g2W1#E,j1W1(6,uFW1&ejA$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QW1#F,j1W1(6,p2W1\
(6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QW1$a1$1$1$1,QW1#E,j1W1(6,j1W1(6,p2W1(6$t2$1$1$1$f6$1$r6(2$a1$1$1$\
1,QW1$a1$1$1$1,QW1#D,j1W1(6,j1W1(6,p2W1(6#0$a1$1$1$1,QW1#E,l1W1(6$a1$1$1$1,QW1#D,l1W1(6#F#C$k1$1$\
1$1,g2W1$a1$1$1$1,QW1#F,j1W1(6,p2W1(6$k1$1$1$1,g2W1#F,j1W1(6#A$k1$1$1$1,g2W1$a1$1$1$1,QW1$a1$1$1$\
1,QW1#E,j1W1(6,j1W1(6,p2W1(6$k1$1$1$1,g2W1#E,j1W1(6#5$k1$1$1$1,g2W1#D,j1W1(6#3$k1$1$1$1,g2W1$a1$1\
$1$1,QW1$a1$1$1$1,QW1#D,j1W1(6,j1W1(6,p2W1(6#4#2#1$iB$a1$1$1$1,QW1#F,j1W1(6,p2W1(2#E$iB$a1$1$1$1,\
QW1$a1$1$1$1,QW1#E,j1W1(6,j1W1(6,p2W1(2#D$iB$a1$1$1$1,QW1$a1$1$1$1,QW1#D,j1W1(6,j1W1(6,p2W1(2$qo1\
$1$hA#E,j1W1,j1W1(5$qo1$1$hA#D,j1W1,j1W1(5(R&~S$k1$1$1$1,g2W1#E,j1W1(6(1(4^$vO$1$l6$t2$1$1$1$f6$1\
$r6(2$a1$1$1$1,QV#E,j1V(6,p2V(6$M$1$1$1,AV$M$1$1$1,AV$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QV$a1$1$1$1,QV#\
D,j1V(6,j1V(6,p2V(6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QV$a1$1$1$1,QV#C,j1V(6,j1V(6,p2V(6(6,yIV(6(4$oL$k\
1$1$1$1,g2W1#E,j1W1(6,uFW1&fjA$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QW1$a1$1$1$1,QW1#E,j1W1(6,j1W1(6,p2W1(\
6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QW1$a1$1$1$1,QW1#D,j1W1(6,j1W1(6,p2W1(6$t2$1$1$1$f6$1$r6(2$a1$1$1$1\
,QW1#F,j1W1(6,p2W1(6#0$a1$1$1$1,QW1#E,l1W1(6$a1$1$1$1,QW1#D,l1W1(6#F#C$k1$1$1$1,g2W1$a1$1$1$1,QW1\
#F,j1W1(6,p2W1(6$k1$1$1$1,g2W1#F,j1W1(6#A$k1$1$1$1,g2W1$a1$1$1$1,QW1$a1$1$1$1,QW1#E,j1W1(6,j1W1(6\
,p2W1(6$k1$1$1$1,g2W1#E,j1W1(6#5$k1$1$1$1,g2W1#D,j1W1(6#3$k1$1$1$1,g2W1$a1$1$1$1,QW1$a1$1$1$1,QW1\
#D,j1W1(6,j1W1(6,p2W1(6#4#2#1#E$iB$a1$1$1$1,QW1$a1$1$1$1,QW1#E,j1W1(6,j1W1(6,p2W1(2#D$iB$a1$1$1$1\
,QW1$a1$1$1$1,QW1#D,j1W1(6,j1W1(6,p2W1(2$iB$a1$1$1$1,QW1#F,j1W1(6,p2W1(2$qo1$1$hA#E,j1W1,j1W1(5$q\
o1$1$hA#D,j1W1,j1W1(5(R&~S$k1$1$1$1,g2W1#E,j1W1(6(1(4^(6^(6^(6(3===^^^^^^^^^^/
ShortFLT.Library.diagScale 2 eC$Yb3$0$_G#4(3/ZC$to1$0$~G$4$6.Z2(5/
ShortFLT.Library.diffInv._abel_1_1 2 sD&Yp1/Y2&iz7/
ShortFLT.Library.embDiag 5 t7$se6#B#A#8.X5#6(5/B$~p2#B#8(2/ao1!dw1/pf1$x1.rn1.ci1!oo1!xZ3(4/jX1$q\
bA.uC#E#D.zl3.ea1.vc1$Ws6.uC#F#E#D.dC.kC.rC#A#8.vc1!bn3(B(7/
ShortFLT.Library.erasePerm 4 s8$dX1.w7.~7!o8#0(4/t5$dX1.tD.xD!gE#0(4/k3$dX1.cH.gH!vH#0(4/z3$dX1.h\
L.kL!tL#0(4/
ShortFLT.Library.eraseU._simp_1_1 1 k1$qx5#4#3#2#1#0(5/
ShortFLT.Library.eraseU._simp_1_2 1 m1$zd2#4#3#2#1#0(5/
ShortFLT.Library.expI 4 t9&uaA.j4(1/U$yU$0.ZA.q7$ca1(4/6$rk2$0.ZA$W5$kt1(4/z4&bj9.nB(1/
ShortFLT.Library.extZ._abel_1_1 4 iI&Yp1/X3&ap1/Y1&Zp1/F$x1$K#A.~7$y4#A#A#A.X4.hB.i7(6(3$K#A$d3#A\
#A#A$h3#A$XF#A.t4(2(2.i7.~7(6.hB(3$t_B#A#7.~7.hB.i7(5$Y1$K#A$y4#A#A#A.X4.z7.i7(6$y4#A#A#A.X4.hB.i\
7(6(3$K#A.z7.hB(3$Yh6#A._3.i7.z7.hB(5!gF(4(4/
ShortFLT.Library.flt3._proof_1_1 1 xC&xz2$X1$2$u1#1(3#3#2#0(4/
ShortFLT.Library.flt3._proof_1_2 1 _G&ch3#1#2#0#3#4(5/
ShortFLT.Library.flt3._proof_1_3 1 d7$2$2$2$r1$r1$F$2$k1$2$2$2,BJ#2,LJ(6,RJ(3$F$2$k1$2$2$2,BJ#1,L\
J(6,RJ(3(2$F$2$k1$2$2$2,BJ#0,LJ(6,RJ(3(2$lr2$Z2$F$2$k1$2$2$2,BK#3,LK(6,RK(3$Z2$F$2$k1$2$2$2,BK#2,\
LK(6,RK(3$F$2$k1$2$2$2,BK#1,LK(6,RK(3(2(2$nm1$F$2$k1$2$2$2,BK#3,LK(6,RK(3$Z2$F$2$k1$2$2$2,BK#2,LK\
(6,RK(3$F$2$k1$2$2$2,BK#1,LK(6,RK(3(2$gl1$k1$2$2$2,BK#3,LK(6,RK(2$nm1$F$2$k1$2$2$2,BK#2,LK(6,RK(3\
$F$2$k1$2$2$2,BK#1,LK(6,RK(3$gl1$k1$2$2$2,BK#2,LK(6,RK(2$gl1$k1$2$2$2,BK#1,LK(6,RK(2(4(4$R$Z2$F$2\
$k1$2$2$2,BK#3,LK(6,RK(3$Z2$F$2$k1$2$2$2,BK#2,LK(6,RK(3$F$2$k1$2$2$2,BK#1,LK(6,RK(3(2(2(1$yE$R$F$\
2$k1$2$2$2,BL#3,LL(6,RL(3(1$R$F$2$k1$2$2$2,BL#2,LL(6,RL(3(1$yE$R$F$2$k1$2$2$2,BL#4,LL(6,RL(3(1$Q$\
R$F$2$k1$2$2$2,BL#3,LL(6,RL(3(1$R$F$2$k1$2$2$2,BL#2,LL(6,RL(3(1(2$c6$R$Z2$F$2$k1$2$2$2,BL#4,LL(6,\
RL(3$Z2$F$2$k1$2$2$2,BL#3,LL(6,RL(3$F$2$k1$2$2$2,BL#2,LL(6,RL(3(2(2(1$Q$R$F$2$k1$2$2$2,BL#4,LL(6,\
RL(3(1$Q$R$F$2$k1$2$2$2,BL#3,LL(6,RL(3(1$R$F$2$k1$2$2$2,BL#2,LL(6,RL(3(1(2(2$d8$S$R$Z2$F$2$k1$2$2\
$2,BL#4,LL(6,RL(3$Z2$F$2$k1$2$2$2,BL#3,LL(6,RL(3$F$2$k1$2$2$2,BL#2,LL(6,RL(3(2(2(1$Q$R$F$2$k1$2$2\
$2,BL#4,LL(6,RL(3(1$R$Z2$F$2$k1$2$2$2,BL#3,LL(6,RL(3$F$2$k1$2$2$2,BL#2,LL(6,RL(3(2(1(2$Q$R$F$2$k1\
$2$2$2,BL#4,LL(6,RL(3(1$Q$R$F$2$k1$2$2$2,BL#3,LL(6,RL(3(1$R$F$2$k1$2$2$2,BL#2,LL(6,RL(3(1(2(2$S$S\
$lF$R$Z2#1#0(2(1$Q$R#1(1$R#0(1(2$bq2#1#0(2(3^^$F$2$k1$2$2$2,BL#4,LL(6,RL(3$Z2$F$2$k1$2$2$2,BL#3,L\
L(6,RL(3$F$2$k1$2$2$2,BL#2,LL(6,RL(3(2(2$w5$S$S$R$Z2$F$2$k1$2$2$2,BL#3,LL(6,RL(3$F$2$k1$2$2$2,BL#\
2,LL(6,RL(3(2(1$Q$R$F$2$k1$2$2$2,BL#3,LL(6,RL(3(1$R$F$2$k1$2$2$2,BL#2,LL(6,RL(3(1(2$Q$R$F$2$k1$2$\
2$2,BL#4,LL(6,RL(3(1(1$S$S$lF$R$Z2#1#0(2(1$Q$R#1(1$R#0(1(2$bq2#1#0(2(3^^$F$2$k1$2$2$2,BL#3,LL(6,R\
L(3$F$2$k1$2$2$2,BL#2,LL(6,RL(3(2(6(6#0(4(3$x1$r1$F$2$k1$2$2$2,BL#4,LL(6,RL(3$F$2$k1$2$2$2,BL#3,L\
L(6,RL(3(2$F$2$k1$2$2$2,BL#2,LL(6,RL(3#1$gt1$F$2$k1$2$2$2,BL#4,LL(6,RL(3$F$2$k1$2$2$2,BL#3,LL(6,R\
L(3$tD$R$F$2$k1$2$2$2,BL#4,LL(6,RL(3(1$Q$R$F$2$k1$2$2$2,BL#3,LL(6,RL(3(1$R$F$2$k1$2$2$2,BL#2,LL(6\
,RL(3(1(2$c6$R$Z2$F$2$k1$2$2$2,BL#4,LL(6,RL(3$Z2$F$2$k1$2$2$2,BL#3,LL(6,RL(3$F$2$k1$2$2$2,BL#2,LL\
(6,RL(3(2(2(1$Q$R$F$2$k1$2$2$2,BL#4,LL(6,RL(3(1$Q$R$F$2$k1$2$2$2,BL#3,LL(6,RL(3(1$R$F$2$k1$2$2$2,\
BL#2,LL(6,RL(3(1(2(2$d8$S$R$Z2$F$2$k1$2$2$2,BL#4,LL(6,RL(3$Z2$F$2$k1$2$2$2,BL#3,LL(6,RL(3$F$2$k1$\
2$2$2,BL#2,LL(6,RL(3(2(2(1$Q$R$F$2$k1$2$2$2,BL#4,LL(6,RL(3(1$R$Z2$F$2$k1$2$2$2,BL#3,LL(6,RL(3$F$2\
$k1$2$2$2,BL#2,LL(6,RL(3(2(1(2$Q$R$F$2$k1$2$2$2,BL#4,LL(6,RL(3(1$Q$R$F$2$k1$2$2$2,BL#3,LL(6,RL(3(\
1$R$F$2$k1$2$2$2,BL#2,LL(6,RL(3(1(2(2$S$S$lF$R$Z2#1#0(2(1$Q$R#1(1$R#0(1(2$bq2#1#0(2(3^^$F$2$k1$2$\
2$2,BL#4,LL(6,RL(3$Z2$F$2$k1$2$2$2,BL#3,LL(6,RL(3$F$2$k1$2$2$2,BL#2,LL(6,RL(3(2(2$w5$S$S$R$Z2$F$2\
$k1$2$2$2,BL#3,LL(6,RL(3$F$2$k1$2$2$2,BL#2,LL(6,RL(3(2(1$Q$R$F$2$k1$2$2$2,BL#3,LL(6,RL(3(1$R$F$2$\
k1$2$2$2,BL#2,LL(6,RL(3(1(2$Q$R$F$2$k1$2$2$2,BL#4,LL(6,RL(3(1(1$S$S$lF$R$Z2#1#0(2(1$Q$R#1(1$R#0(1\
(2$bq2#1#0(2(3^^$F$2$k1$2$2$2,BL#3,LL(6,RL(3$F$2$k1$2$2$2,BL#2,LL(6,RL(3(2(6(6#0(4(3$tD$R$F$2$k1$\
2$2$2,BL#3,LL(6,RL(3(1$R$F$2$k1$2$2$2,BL#2,LL(6,RL(3(1$yE$R$F$2$k1$2$2$2,BL#4,LL(6,RL(3(1$Q$R$F$2\
$k1$2$2$2,BL#3,LL(6,RL(3(1$R$F$2$k1$2$2$2,BL#2,LL(6,RL(3(1(2$c6$R$Z2$F$2$k1$2$2$2,BL#4,LL(6,RL(3$\
Z2$F$2$k1$2$2$2,BL#3,LL(6,RL(3$F$2$k1$2$2$2,BL#2,LL(6,RL(3(2(2(1$Q$R$F$2$k1$2$2$2,BL#4,LL(6,RL(3(\
1$Q$R$F$2$k1$2$2$2,BL#3,LL(6,RL(3(1$R$F$2$k1$2$2$2,BL#2,LL(6,RL(3(1(2(2$d8$S$R$Z2$F$2$k1$2$2$2,BL\
#4,LL(6,RL(3$Z2$F$2$k1$2$2$2,BL#3,LL(6,RL(3$F$2$k1$2$2$2,BL#2,LL(6,RL(3(2(2(1$Q$R$F$2$k1$2$2$2,BL\
#4,LL(6,RL(3(1$R$Z2$F$2$k1$2$2$2,BL#3,LL(6,RL(3$F$2$k1$2$2$2,BL#2,LL(6,RL(3(2(1(2$Q$R$F$2$k1$2$2$\
2,BL#4,LL(6,RL(3(1$Q$R$F$2$k1$2$2$2,BL#3,LL(6,RL(3(1$R$F$2$k1$2$2$2,BL#2,LL(6,RL(3(1(2(2$S$S$lF$R\
$Z2#1#0(2(1$Q$R#1(1$R#0(1(2$bq2#1#0(2(3^^$F$2$k1$2$2$2,BL#4,LL(6,RL(3$Z2$F$2$k1$2$2$2,BL#3,LL(6,R\
L(3$F$2$k1$2$2$2,BL#2,LL(6,RL(3(2(2$w5$S$S$R$Z2$F$2$k1$2$2$2,BL#3,LL(6,RL(3$F$2$k1$2$2$2,BL#2,LL(\
6,RL(3(2(1$Q$R$F$2$k1$2$2$2,BL#3,LL(6,RL(3(1$R$F$2$k1$2$2$2,BL#2,LL(6,RL(3(1(2$Q$R$F$2$k1$2$2$2,B\
L#4,LL(6,RL(3(1(1$S$S$lF$R$Z2#1#0(2(1$Q$R#1(1$R#0(1(2$bq2#1#0(2(3^^$F$2$k1$2$2$2,BL#3,LL(6,RL(3$F\
$2$k1$2$2$2,BL#2,LL(6,RL(3(2(6(6#0(4(3(3(4(4(4^(3^^^^/
ShortFLT.Library.flt3._proof_1_4 1 oB&bh4#0#1#2(3/
ShortFLT.Library.flt3._proof_1_5 1 x6&ts4#1#2#0(3/
ShortFLT.Library.flt3._proof_1_6 1 qB&qY5#0#2#1(3/
ShortFLT.Library.flt4._proof_1_1 1 fm3$1$1$1$F$1$M$1$1$1,AJ$a1$1$1$1,QJ#2,a1J(6$a1$1$1$1,QJ#1,a1J\
(6(6$a1$1$1$1,QJ$a1$1$1$1,QJ#0,n1J(6,n1J(6(3$R$mW1$1$kb1,n1K#2(4(1$F$1$k1$1$1$1,b2L$a1$1$1$1,QL$a\
1$1$1$1,QL#2,n1L(6,n1L(6,a1L(6$k1$1$1$1,b2L$a1$1$1$1,QL#2,n1L(6,n1L(6(3$F$1$k1$1$1$1,b2M$a1$1$1$1\
,QM#3,n1M(6,a1M(6$k1$1$1$1,b2M#3,n1M(6(3$F$1$k1$1$1$1,b2N$a1$1$1$1,QN$a1$1$1$1,QN#6,n1N(6,n1N(6,a\
1N(6$k1$1$1$1,b2N$a1$1$1$1,QN#6,n1N(6,n1N(6(3$F$1$k1$1$1$1,b2O$a1$1$1$1,QO$a1$1$1$1,QO#6,n1O(6,n1\
O(6,a1O(6$k1$1$1$1,b2O$a1$1$1$1,QO#6,n1O(6,n1O(6(3$F$1$k1$1$1$1,b2P$a1$1$1$1,QP#8,n1P(6,a1P(6$k1$\
1$1$1,b2P#8,n1P(6(3$F$1$k1$1$1$1,b2Q$a1$1$1$1,QQ#8,n1Q(6,a1Q(6$k1$1$1$1,b2Q#8,n1Q(6(3$F$1$M$1$1$1\
,AR$a1$1$1$1,QR$a1$1$1$1,QR#A,n1R(6,n1R(6$a1$1$1$1,QR$a1$1$1$1,QR#9,n1R(6,n1R(6(6$a1$1$1$1,QR$a1$\
1$1$1,QR#8,n1R(6,n1R(6(3&akA#A#9#8#7(4$F$1$k1$1$1$1,b2S$a1$1$1$1,QS$a1$1$1$1,QS#B,n1S(6,n1S(6,a1S\
(6$k1$1$1$1,b2S#B,n1S(6(3$k6$F$1$k1$1$1$1,b2S#B,n1S(6,~JS(3$F$1$k1$1$1$1,b2S#B,n1S(6,vIS(3$F$1$k1\
$1$1$1,b2S$a1$1$1$1,QS$a1$1$1$1,QS#B,n1S(6,n1S(6,a1S(6$k1$1$1$1,b2S#B,n1S(6(3$wR#B(1$F$1$k1$1$1$1\
,b2S#B,n1S(6,~JS(3$k6$F$1$k1$1$1$1,b2T$a1$1$1$1,QT#C,n1T(6,n1T(6,~JT(3$F$1$k1$1$1$1,b2T$a1$1$1$1,\
QT#C,n1T(6,n1T(6,vIT(3$F$1$k1$1$1$1,b2T$a1$1$1$1,QT$a1$1$1$1,QT#C,n1T(6,n1T(6,a1T(6$k1$1$1$1,b2T#\
C,n1T(6(3$wR$a1$1$1$1,QT#C,n1T(6(1$F$1$k1$1$1$1,b2T$a1$1$1$1,QT#C,n1T(6,n1T(6,~JT(3&lo2$k1$1$1$1,\
b2U$a1$1$1$1,QU#D,n1U(6,n1U(6#0$k1$1$1$1,b2U$a1$1$1$1,QU$a1$1$1$1,QU#D,n1U(6,n1U(6,a1U(6#6$k1$1$1\
$1,b2U#D,n1U(6#1(6^$F$1$k1$1$1$1,b2T$a1$1$1$1,QT#C,n1T(6,n1T(6,vIT(3$k6$V$1$o4$t2$1$1$1$f6$1$r6(2\
$a1$1$1$1,QU#D,n1U(6,n1U(6$E$1$1$1$r4$1$cV(2,n1U$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QU#D,n1U(6,a1U(6(6(4\
$vO$1$l6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QU#D,n1U(6,n1U(6$E$1$1$1$r4$1$cV(2,n1U$t2$1$1$1$f6$1$r6(2$a1\
$1$1$1,QU#D,n1U(6,a1U(6(6(4$F$1$k1$1$1$1,b2U$a1$1$1$1,QU$a1$1$1$1,QU#D,n1U(6,n1U(6,a1U(6$k1$1$1$1\
,b2U#D,n1U(6(3$hh1$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QU#D,n1U(6,n1U(6$E$1$1$1$r4$1$cV(2,n1U$t2$1$1$1$f6\
$1$r6(2$a1$1$1$1,QU#D,n1U(6,a1U(6(6(2$V$1$o4$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QU#D,n1U(6,n1U(6$E$1$1$1\
$r4$1$cV(2,n1U$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QU#D,n1U(6,a1U(6(6(4$oL$k1$1$1$1,b2V$a1$1$1$1,QV$a1$1$\
1$1,QV#E,n1V(6,n1V(6,a1V(6$k1$1$1$1,b2V#E,n1V(6&WjA$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QV#E,n1V(6,n1V(6$\
t2$1$1$1$f6$1$r6(2$a1$1$1$1,QV#E,n1V(6,a1V(6#0$k1$1$1$1,b2V$a1$1$1$1,QV$a1$1$1$1,QV#E,n1V(6,n1V(6\
,a1V(6$k1$1$1$1,b2V$a1$1$1$1,QV#E,n1V(6,n1V(6#7#1#E$iB$a1$1$1$1,QV#E,n1V(6,n1V(2$k1$1$1$1,b2V$a1$\
1$1$1,QV#E,n1V(6,a1V(6$iB$a1$1$1$1,QV#E,n1V(6,a1V(2$k1$1$1$1,b2V#E,n1V(6(C&dP$k1$1$1$1,b2V#E,n1V(\
6#2$k1$1$1$1,b2V$a1$1$1$1,QV$a1$1$1$1,QV#E,n1V(6,n1V(6,a1V(6(3(4^$vO$1$l6$t2$1$1$1$f6$1$r6(2$a1$1\
$1$1,QU#D,n1U(6,n1U(6$E$1$1$1$r4$1$cV(2,n1U$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QU#D,n1U(6,a1U(6(6(4$oL$k\
1$1$1$1,b2V$a1$1$1$1,QV$a1$1$1$1,QV#E,n1V(6,n1V(6,a1V(6$k1$1$1$1,b2V#E,n1V(6&XjA$t2$1$1$1$f6$1$r6\
(2$a1$1$1$1,QV#E,n1V(6,a1V(6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QV#E,n1V(6,n1V(6#0$k1$1$1$1,b2V$a1$1$1$1\
,QV$a1$1$1$1,QV#E,n1V(6,n1V(6,a1V(6$k1$1$1$1,b2V$a1$1$1$1,QV#E,n1V(6,n1V(6#7$k1$1$1$1,b2V$a1$1$1$\
1,QV#E,n1V(6,a1V(6$k1$1$1$1,b2V#E,n1V(6#5#1#E$iB$a1$1$1$1,QV#E,n1V(6,a1V(2$iB$a1$1$1$1,QV#E,n1V(6\
,n1V(2(D&dP$k1$1$1$1,b2V#E,n1V(6#2$k1$1$1$1,b2V$a1$1$1$1,QV$a1$1$1$1,QV#E,n1V(6,n1V(6,a1V(6(3(4^(\
6^(6^$F$1$k1$1$1$1,b2S#B,n1S(6,vIS(3$k6$F$1$k1$1$1$1,b2T$a1$1$1$1,QT#C,n1T(6,n1T(6,~JT(3$F$1$k1$1\
$1$1,b2T$a1$1$1$1,QT#C,n1T(6,n1T(6,vIT(3$F$1$k1$1$1$1,b2T$a1$1$1$1,QT$a1$1$1$1,QT#C,n1T(6,n1T(6,a\
1T(6$k1$1$1$1,b2T#C,n1T(6(3$wR$a1$1$1$1,QT#C,n1T(6(1$F$1$k1$1$1$1,b2T$a1$1$1$1,QT#C,n1T(6,n1T(6,~\
JT(3$k6$V$1$o4$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QU#D,n1U(6,n1U(6$M$1$1$1,AU$E$1$1$1$r4$1$cV(2,n1U$t2$1\
$1$1$f6$1$r6(2$a1$1$1$1,QU#D,n1U(6,a1U(6(6,vIU(6(4$vO$1$l6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QU#D,n1U(6\
,n1U(6$M$1$1$1,AU$E$1$1$1$r4$1$cV(2,n1U$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QU#D,n1U(6,a1U(6(6,vIU(6(4$F$\
1$k1$1$1$1,b2U$a1$1$1$1,QU$a1$1$1$1,QU#D,n1U(6,n1U(6,a1U(6$k1$1$1$1,b2U#D,n1U(6(3$hh1$t2$1$1$1$f6\
$1$r6(2$a1$1$1$1,QU#D,n1U(6,n1U(6$M$1$1$1,AU$E$1$1$1$r4$1$cV(2,n1U$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QU\
#D,n1U(6,a1U(6(6,vIU(6(2$V$1$o4$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QU#D,n1U(6,n1U(6$M$1$1$1,AU$E$1$1$1$r\
4$1$cV(2,n1U$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QU#D,n1U(6,a1U(6(6,vIU(6(4$oL$k1$1$1$1,b2V$a1$1$1$1,QV$a\
1$1$1$1,QV#E,n1V(6,n1V(6,a1V(6$k1$1$1$1,b2V#E,n1V(6&YjA$k1$1$1$1,b2V$a1$1$1$1,QV$a1$1$1$1,QV#E,n1\
V(6,n1V(6,a1V(6$k1$1$1$1,b2V$a1$1$1$1,QV#E,n1V(6,n1V(6#7#1$k1$1$1$1,b2V#E,n1V(6(5&ZjA$t2$1$1$1$f6\
$1$r6(2$a1$1$1$1,QV#E,n1V(6,n1V(6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QV#E,n1V(6,a1V(6#0$k1$1$1$1,b2V$a1$\
1$1$1,QV$a1$1$1$1,QV#E,n1V(6,n1V(6,a1V(6$k1$1$1$1,b2V$a1$1$1$1,QV#E,n1V(6,n1V(6#7$k1$1$1$1,b2V$a1\
$1$1$1,QV#E,n1V(6,a1V(6$k1$1$1$1,b2V#E,n1V(6#5#2#E$iB$a1$1$1$1,QV#E,n1V(6,n1V(2$iB$a1$1$1$1,QV#E,\
n1V(6,a1V(2(D(4^$vO$1$l6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QU#D,n1U(6,n1U(6$M$1$1$1,AU$E$1$1$1$r4$1$cV(\
2,n1U$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QU#D,n1U(6,a1U(6(6,vIU(6(4$oL$k1$1$1$1,b2V$a1$1$1$1,QV$a1$1$1$1\
,QV#E,n1V(6,n1V(6,a1V(6$k1$1$1$1,b2V#E,n1V(6&YjA$k1$1$1$1,b2V$a1$1$1$1,QV$a1$1$1$1,QV#E,n1V(6,n1V\
(6,a1V(6$k1$1$1$1,b2V$a1$1$1$1,QV#E,n1V(6,n1V(6#7#1$k1$1$1$1,b2V#E,n1V(6(5&ajA$t2$1$1$1$f6$1$r6(2\
$a1$1$1$1,QV#E,n1V(6,a1V(6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QV#E,n1V(6,n1V(6#0$k1$1$1$1,b2V$a1$1$1$1,Q\
V#E,n1V(6,a1V(6$k1$1$1$1,b2V#E,n1V(6#5#2#E$iB$a1$1$1$1,QV#E,n1V(6,a1V(2$k1$1$1$1,b2V$a1$1$1$1,QV#\
E,n1V(6,n1V(6$iB$a1$1$1$1,QV#E,n1V(6,n1V(2$k1$1$1$1,b2V$a1$1$1$1,QV$a1$1$1$1,QV#E,n1V(6,n1V(6,a1V\
(6(C(4^(6^$F$1$k1$1$1$1,b2T$a1$1$1$1,QT#C,n1T(6,n1T(6,vIT(3&bjA$k1$1$1$1,b2U$a1$1$1$1,QU#D,n1U(6,\
n1U(6#0$k1$1$1$1,b2U$a1$1$1$1,QU$a1$1$1$1,QU#D,n1U(6,n1U(6,a1U(6#6$k1$1$1$1,b2U#D,n1U(6#1(6^(6^(6\
$F$1$k1$1$1$1,b2T$a1$1$1$1,QT$a1$1$1$1,QT#B,n1T(6,n1T(6,a1T(6$k1$1$1$1,b2T#B,n1T(6(3$k6$F$1$k1$1$\
1$1,b2T#B,n1T(6,~JT(3$F$1$k1$1$1$1,b2T#B,n1T(6,vIT(3$F$1$k1$1$1$1,b2T$a1$1$1$1,QT$a1$1$1$1,QT#B,n\
1T(6,n1T(6,a1T(6$k1$1$1$1,b2T#B,n1T(6(3$wR#B(1$F$1$k1$1$1$1,b2T#B,n1T(6,~JT(3$k6$F$1$k1$1$1$1,b2U\
$a1$1$1$1,QU#C,n1U(6,n1U(6,~JU(3$F$1$k1$1$1$1,b2U$a1$1$1$1,QU#C,n1U(6,n1U(6,vIU(3$F$1$k1$1$1$1,b2\
U$a1$1$1$1,QU$a1$1$1$1,QU#C,n1U(6,n1U(6,a1U(6$k1$1$1$1,b2U#C,n1U(6(3$wR$a1$1$1$1,QU#C,n1U(6(1$F$1\
$k1$1$1$1,b2U$a1$1$1$1,QU#C,n1U(6,n1U(6,~JU(3&lo2$k1$1$1$1,b2V$a1$1$1$1,QV#D,n1V(6,n1V(6#0$k1$1$1\
$1,b2V$a1$1$1$1,QV$a1$1$1$1,QV#D,n1V(6,n1V(6,a1V(6#6$k1$1$1$1,b2V#D,n1V(6#1(6^$F$1$k1$1$1$1,b2U$a\
1$1$1$1,QU#C,n1U(6,n1U(6,vIU(3$k6$V$1$o4$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QV#D,n1V(6,n1V(6$E$1$1$1$r4$\
1$cV(2,n1V$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QV#D,n1V(6,a1V(6(6(4$vO$1$l6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,Q\
V#D,n1V(6,n1V(6$E$1$1$1$r4$1$cV(2,n1V$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QV#D,n1V(6,a1V(6(6(4$F$1$k1$1$1\
$1,b2V$a1$1$1$1,QV$a1$1$1$1,QV#D,n1V(6,n1V(6,a1V(6$k1$1$1$1,b2V#D,n1V(6(3$hh1$t2$1$1$1$f6$1$r6(2$\
a1$1$1$1,QV#D,n1V(6,n1V(6$E$1$1$1$r4$1$cV(2,n1V$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QV#D,n1V(6,a1V(6(6(2$\
V$1$o4$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QV#D,n1V(6,n1V(6$E$1$1$1$r4$1$cV(2,n1V$t2$1$1$1$f6$1$r6(2$a1$1\
$1$1,QV#D,n1V(6,a1V(6(6(4$oL$k1$1$1$1,b2W1$a1$1$1$1,QW1$a1$1$1$1,QW1#E,n1W1(6,n1W1(6,a1W1(6$k1$1$\
1$1,b2W1#E,n1W1(6&WjA$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QW1#E,n1W1(6,n1W1(6$t2$1$1$1$f6$1$r6(2$a1$1$1$1\
,QW1#E,n1W1(6,a1W1(6#0$k1$1$1$1,b2W1$a1$1$1$1,QW1$a1$1$1$1,QW1#E,n1W1(6,n1W1(6,a1W1(6$k1$1$1$1,b2\
W1$a1$1$1$1,QW1#E,n1W1(6,n1W1(6#7#1#E$iB$a1$1$1$1,QW1#E,n1W1(6,n1W1(2$k1$1$1$1,b2W1$a1$1$1$1,QW1#\
E,n1W1(6,a1W1(6$iB$a1$1$1$1,QW1#E,n1W1(6,a1W1(2$k1$1$1$1,b2W1#E,n1W1(6(C&dP$k1$1$1$1,b2W1#E,n1W1(\
6#2$k1$1$1$1,b2W1$a1$1$1$1,QW1$a1$1$1$1,QW1#E,n1W1(6,n1W1(6,a1W1(6(3(4^$vO$1$l6$t2$1$1$1$f6$1$r6(\
2$a1$1$1$1,QV#D,n1V(6,n1V(6$E$1$1$1$r4$1$cV(2,n1V$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QV#D,n1V(6,a1V(6(6(\
4$oL$k1$1$1$1,b2W1$a1$1$1$1,QW1$a1$1$1$1,QW1#E,n1W1(6,n1W1(6,a1W1(6$k1$1$1$1,b2W1#E,n1W1(6&XjA$t2\
$1$1$1$f6$1$r6(2$a1$1$1$1,QW1#E,n1W1(6,a1W1(6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QW1#E,n1W1(6,n1W1(6#0$k\
1$1$1$1,b2W1$a1$1$1$1,QW1$a1$1$1$1,QW1#E,n1W1(6,n1W1(6,a1W1(6$k1$1$1$1,b2W1$a1$1$1$1,QW1#E,n1W1(6\
,n1W1(6#7$k1$1$1$1,b2W1$a1$1$1$1,QW1#E,n1W1(6,a1W1(6$k1$1$1$1,b2W1#E,n1W1(6#5#1#E$iB$a1$1$1$1,QW1\
#E,n1W1(6,a1W1(2$iB$a1$1$1$1,QW1#E,n1W1(6,n1W1(2(D&dP$k1$1$1$1,b2W1#E,n1W1(6#2$k1$1$1$1,b2W1$a1$1\
$1$1,QW1$a1$1$1$1,QW1#E,n1W1(6,n1W1(6,a1W1(6(3(4^(6^(6^$F$1$k1$1$1$1,b2T#B,n1T(6,vIT(3$k6$F$1$k1$\
1$1$1,b2U$a1$1$1$1,QU#C,n1U(6,n1U(6,~JU(3$F$1$k1$1$1$1,b2U$a1$1$1$1,QU#C,n1U(6,n1U(6,vIU(3$F$1$k1\
$1$1$1,b2U$a1$1$1$1,QU$a1$1$1$1,QU#C,n1U(6,n1U(6,a1U(6$k1$1$1$1,b2U#C,n1U(6(3$wR$a1$1$1$1,QU#C,n1\
U(6(1$F$1$k1$1$1$1,b2U$a1$1$1$1,QU#C,n1U(6,n1U(6,~JU(3$k6$V$1$o4$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QV#D\
,n1V(6,n1V(6$M$1$1$1,AV$E$1$1$1$r4$1$cV(2,n1V$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QV#D,n1V(6,a1V(6(6,vIV(\
6(4$vO$1$l6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QV#D,n1V(6,n1V(6$M$1$1$1,AV$E$1$1$1$r4$1$cV(2,n1V$t2$1$1$\
1$f6$1$r6(2$a1$1$1$1,QV#D,n1V(6,a1V(6(6,vIV(6(4$F$1$k1$1$1$1,b2V$a1$1$1$1,QV$a1$1$1$1,QV#D,n1V(6,\
n1V(6,a1V(6$k1$1$1$1,b2V#D,n1V(6(3$hh1$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QV#D,n1V(6,n1V(6$M$1$1$1,AV$E$\
1$1$1$r4$1$cV(2,n1V$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QV#D,n1V(6,a1V(6(6,vIV(6(2$V$1$o4$t2$1$1$1$f6$1$r\
6(2$a1$1$1$1,QV#D,n1V(6,n1V(6$M$1$1$1,AV$E$1$1$1$r4$1$cV(2,n1V$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QV#D,n\
1V(6,a1V(6(6,vIV(6(4$oL$k1$1$1$1,b2W1$a1$1$1$1,QW1$a1$1$1$1,QW1#E,n1W1(6,n1W1(6,a1W1(6$k1$1$1$1,b\
2W1#E,n1W1(6&YjA$k1$1$1$1,b2W1$a1$1$1$1,QW1$a1$1$1$1,QW1#E,n1W1(6,n1W1(6,a1W1(6$k1$1$1$1,b2W1$a1$\
1$1$1,QW1#E,n1W1(6,n1W1(6#7#1$k1$1$1$1,b2W1#E,n1W1(6(5&ZjA$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QW1#E,n1W1\
(6,n1W1(6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QW1#E,n1W1(6,a1W1(6#0$k1$1$1$1,b2W1$a1$1$1$1,QW1$a1$1$1$1,Q\
W1#E,n1W1(6,n1W1(6,a1W1(6$k1$1$1$1,b2W1$a1$1$1$1,QW1#E,n1W1(6,n1W1(6#7$k1$1$1$1,b2W1$a1$1$1$1,QW1\
#E,n1W1(6,a1W1(6$k1$1$1$1,b2W1#E,n1W1(6#5#2#E$iB$a1$1$1$1,QW1#E,n1W1(6,n1W1(2$iB$a1$1$1$1,QW1#E,n\
1W1(6,a1W1(2(D(4^$vO$1$l6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QV#D,n1V(6,n1V(6$M$1$1$1,AV$E$1$1$1$r4$1$cV\
(2,n1V$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QV#D,n1V(6,a1V(6(6,vIV(6(4$oL$k1$1$1$1,b2W1$a1$1$1$1,QW1$a1$1$\
1$1,QW1#E,n1W1(6,n1W1(6,a1W1(6$k1$1$1$1,b2W1#E,n1W1(6&YjA$k1$1$1$1,b2W1$a1$1$1$1,QW1$a1$1$1$1,QW1\
#E,n1W1(6,n1W1(6,a1W1(6$k1$1$1$1,b2W1$a1$1$1$1,QW1#E,n1W1(6,n1W1(6#7#1$k1$1$1$1,b2W1#E,n1W1(6(5&a\
jA$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QW1#E,n1W1(6,a1W1(6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QW1#E,n1W1(6,n1W1(\
6#0$k1$1$1$1,b2W1$a1$1$1$1,QW1#E,n1W1(6,a1W1(6$k1$1$1$1,b2W1#E,n1W1(6#5#2#E$iB$a1$1$1$1,QW1#E,n1W\
1(6,a1W1(2$k1$1$1$1,b2W1$a1$1$1$1,QW1#E,n1W1(6,n1W1(6$iB$a1$1$1$1,QW1#E,n1W1(6,n1W1(2$k1$1$1$1,b2\
W1$a1$1$1$1,QW1$a1$1$1$1,QW1#E,n1W1(6,n1W1(6,a1W1(6(C(4^(6^$F$1$k1$1$1$1,b2U$a1$1$1$1,QU#C,n1U(6,\
n1U(6,vIU(3&bjA$k1$1$1$1,b2V$a1$1$1$1,QV#D,n1V(6,n1V(6#0$k1$1$1$1,b2V$a1$1$1$1,QV$a1$1$1$1,QV#D,n\
1V(6,n1V(6,a1V(6#6$k1$1$1$1,b2V#D,n1V(6#1(6^(6^(6$F$1$k1$1$1$1,b2U#C,n1U(6,vIU(3$e_1$F$1$k1$1$1$1\
,b2U#C,n1U(6,~JU(3$F$1$k1$1$1$1,b2U#C,n1U(6,vIU(3$wR#C(1$F$1$k1$1$1$1,b2U#C,n1U(6,~JU(3#A$wp1,n1V\
#D#0(3(1^(4$wp1,n1V#E$k6$F$1$k1$1$1$1,b2V#E,n1V(6,~JV(3$F$1$k1$1$1$1,b2V#E,n1V(6,vIV(3$F$1$k1$1$1\
$1,b2V#E,n1V(6,~JV(3$wR#E(1$F$1$k1$1$1$1,b2V#E,n1V(6,~JV(3&y3$k1$1$1$1,b2W1#F,n1W1(6#0(2^$F$1$k1$\
1$1$1,b2V#E,n1V(6,vIV(3$k6$F$1$k1$1$1$1,b2W1$a1$1$1$1,QW1#D,n1W1(6,n1W1(6,~JW1(3$F$1$k1$1$1$1,b2W\
1$a1$1$1$1,QW1#D,n1W1(6,n1W1(6,vIW1(3$F$1$k1$1$1$1,b2W1#F,n1W1(6,~JW1(3$wR$a1$1$1$1,QW1#D,n1W1(6(\
1$F$1$k1$1$1$1,b2W1$a1$1$1$1,QW1#D,n1W1(6,n1W1(6,~JW1(3$k6$V$1$o4$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QX1\
$a1$1$1$1,QX1#E,n1X1(6,n1X1(6,a1X1(6$M$1$1$1,AX1$M$1$1$1,AX1$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QX1$a1$1\
$1$1,QX1#G,n1X1(6,n1X1(6,a1X1(6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QX1$a1$1$1$1,QX1#F,n1X1(6,n1X1(6,a1X1\
(6(6,vIX1(6(4$vO$1$l6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QX1$a1$1$1$1,QX1#E,n1X1(6,n1X1(6,a1X1(6$M$1$1$1\
,AX1$M$1$1$1,AX1$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QX1$a1$1$1$1,QX1#G,n1X1(6,n1X1(6,a1X1(6$t2$1$1$1$f6$\
1$r6(2$a1$1$1$1,QX1$a1$1$1$1,QX1#F,n1X1(6,n1X1(6,a1X1(6(6,vIX1(6(4$F$1$k1$1$1$1,b2X1#G,n1X1(6,~JX\
1(3$hh1$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QX1$a1$1$1$1,QX1#E,n1X1(6,n1X1(6,a1X1(6$M$1$1$1,AX1$M$1$1$1,A\
X1$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QX1$a1$1$1$1,QX1#G,n1X1(6,n1X1(6,a1X1(6$t2$1$1$1$f6$1$r6(2$a1$1$1$\
1,QX1$a1$1$1$1,QX1#F,n1X1(6,n1X1(6,a1X1(6(6,vIX1(6(2$V$1$o4$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QX1$a1$1$\
1$1,QX1#E,n1X1(6,n1X1(6,a1X1(6$M$1$1$1,AX1$M$1$1$1,AX1$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QX1$a1$1$1$1,Q\
X1#G,n1X1(6,n1X1(6,a1X1(6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QX1$a1$1$1$1,QX1#F,n1X1(6,n1X1(6,a1X1(6(6,v\
IX1(6(4$oL$k1$1$1$1,b2Y1#H,n1Y1(6,~JY1&bkA$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QY1$a1$1$1$1,QY1#F,n1Y1(6,\
n1Y1(6,a1Y1(6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QY1$a1$1$1$1,QY1#H,n1Y1(6,n1Y1(6,a1Y1(6$t2$1$1$1$f6$1$r\
6(2$a1$1$1$1,QY1$a1$1$1$1,QY1#G,n1Y1(6,n1Y1(6,a1Y1(6#0$k1$1$1$1,b2Y1$a1$1$1$1,QY1$a1$1$1$1,QY1#F,\
n1Y1(6,n1Y1(6,a1Y1(6$k1$1$1$1,b2Y1$a1$1$1$1,QY1#F,n1Y1(6,n1Y1(6#C#H#G#F#6$k1$1$1$1,b2Y1$a1$1$1$1,\
QY1$a1$1$1$1,QY1#H,n1Y1(6,n1Y1(6,a1Y1(6$k1$1$1$1,b2Y1#H,n1Y1(6#5$k1$1$1$1,b2Y1#G,n1Y1(6#3$k1$1$1$\
1,b2Y1$a1$1$1$1,QY1$a1$1$1$1,QY1#G,n1Y1(6,n1Y1(6,a1Y1(6#4#2#1$iB$a1$1$1$1,QY1$a1$1$1$1,QY1#F,n1Y1\
(6,n1Y1(6,a1Y1(2$iB$a1$1$1$1,QY1$a1$1$1$1,QY1#H,n1Y1(6,n1Y1(6,a1Y1(2$iB$a1$1$1$1,QY1$a1$1$1$1,QY1\
#G,n1Y1(6,n1Y1(6,a1Y1(2(N&~S$k1$1$1$1,b2Y1#H,n1Y1(6(1(4^$vO$1$l6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QX1$\
a1$1$1$1,QX1#E,n1X1(6,n1X1(6,a1X1(6$M$1$1$1,AX1$M$1$1$1,AX1$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QX1$a1$1$\
1$1,QX1#G,n1X1(6,n1X1(6,a1X1(6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QX1$a1$1$1$1,QX1#F,n1X1(6,n1X1(6,a1X1(\
6(6,vIX1(6(4$oL$k1$1$1$1,b2Y1#H,n1Y1(6,~JY1&ckA$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QY1$a1$1$1$1,QY1#H,n1\
Y1(6,n1Y1(6,a1Y1(6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QY1$a1$1$1$1,QY1#G,n1Y1(6,n1Y1(6,a1Y1(6$t2$1$1$1$f\
6$1$r6(2$a1$1$1$1,QY1$a1$1$1$1,QY1#F,n1Y1(6,n1Y1(6,a1Y1(6#0#H#G#F#6$k1$1$1$1,b2Y1$a1$1$1$1,QY1$a1\
$1$1$1,QY1#H,n1Y1(6,n1Y1(6,a1Y1(6$k1$1$1$1,b2Y1#H,n1Y1(6#5$k1$1$1$1,b2Y1#G,n1Y1(6#3$k1$1$1$1,b2Y1\
$a1$1$1$1,QY1$a1$1$1$1,QY1#G,n1Y1(6,n1Y1(6,a1Y1(6#4#2$iB$a1$1$1$1,QY1$a1$1$1$1,QY1#H,n1Y1(6,n1Y1(\
6,a1Y1(2$iB$a1$1$1$1,QY1$a1$1$1$1,QY1#G,n1Y1(6,n1Y1(6,a1Y1(2$k1$1$1$1,b2Y1$a1$1$1$1,QY1$a1$1$1$1,\
QY1#F,n1Y1(6,n1Y1(6,a1Y1(6$iB$a1$1$1$1,QY1$a1$1$1$1,QY1#F,n1Y1(6,n1Y1(6,a1Y1(2(K&~S$k1$1$1$1,b2Y1\
#H,n1Y1(6(1(4^(6^$F$1$k1$1$1$1,b2W1$a1$1$1$1,QW1#D,n1W1(6,n1W1(6,vIW1(3$k6$V$1$o4$t2$1$1$1$f6$1$r\
6(2$a1$1$1$1,QX1$a1$1$1$1,QX1#E,n1X1(6,n1X1(6,a1X1(6$M$1$1$1,AX1$M$1$1$1,AX1$t2$1$1$1$f6$1$r6(2$a\
1$1$1$1,QX1$a1$1$1$1,QX1#G,n1X1(6,n1X1(6,a1X1(6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QX1$a1$1$1$1,QX1#F,n1\
X1(6,n1X1(6,a1X1(6(6,vIX1(6(4$vO$1$l6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QX1$a1$1$1$1,QX1#E,n1X1(6,n1X1(\
6,a1X1(6$M$1$1$1,AX1$M$1$1$1,AX1$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QX1$a1$1$1$1,QX1#G,n1X1(6,n1X1(6,a1X\
1(6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QX1$a1$1$1$1,QX1#F,n1X1(6,n1X1(6,a1X1(6(6,vIX1(6(4$F$1$k1$1$1$1,b\
2X1#G,n1X1(6,~JX1(3$hh1$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QX1$a1$1$1$1,QX1#E,n1X1(6,n1X1(6,a1X1(6$M$1$1\
$1,AX1$M$1$1$1,AX1$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QX1$a1$1$1$1,QX1#G,n1X1(6,n1X1(6,a1X1(6$t2$1$1$1$f\
6$1$r6(2$a1$1$1$1,QX1$a1$1$1$1,QX1#F,n1X1(6,n1X1(6,a1X1(6(6,vIX1(6(2$V$1$o4$t2$1$1$1$f6$1$r6(2$a1\
$1$1$1,QX1$a1$1$1$1,QX1#E,n1X1(6,n1X1(6,a1X1(6$M$1$1$1,AX1$M$1$1$1,AX1$t2$1$1$1$f6$1$r6(2$a1$1$1$\
1,QX1$a1$1$1$1,QX1#G,n1X1(6,n1X1(6,a1X1(6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QX1$a1$1$1$1,QX1#F,n1X1(6,n\
1X1(6,a1X1(6(6,vIX1(6(4$oL$k1$1$1$1,b2Y1#H,n1Y1(6,~JY1&dkA$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QY1$a1$1$1\
$1,QY1#F,n1Y1(6,n1Y1(6,a1Y1(6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QY1$a1$1$1$1,QY1#H,n1Y1(6,n1Y1(6,a1Y1(6\
$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QY1$a1$1$1$1,QY1#G,n1Y1(6,n1Y1(6,a1Y1(6#0$k1$1$1$1,b2Y1$a1$1$1$1,QY1\
$a1$1$1$1,QY1#F,n1Y1(6,n1Y1(6,a1Y1(6$k1$1$1$1,b2Y1$a1$1$1$1,QY1#F,n1Y1(6,n1Y1(6#C#H#G#F#6$k1$1$1$\
1,b2Y1$a1$1$1$1,QY1$a1$1$1$1,QY1#H,n1Y1(6,n1Y1(6,a1Y1(6$k1$1$1$1,b2Y1#H,n1Y1(6#5$k1$1$1$1,b2Y1#G,\
n1Y1(6#3$k1$1$1$1,b2Y1$a1$1$1$1,QY1$a1$1$1$1,QY1#G,n1Y1(6,n1Y1(6,a1Y1(6#4#2#1$iB$a1$1$1$1,QY1$a1$\
1$1$1,QY1#F,n1Y1(6,n1Y1(6,a1Y1(2$iB$a1$1$1$1,QY1$a1$1$1$1,QY1#H,n1Y1(6,n1Y1(6,a1Y1(2$iB$a1$1$1$1,\
QY1$a1$1$1$1,QY1#G,n1Y1(6,n1Y1(6,a1Y1(2(N&~S$k1$1$1$1,b2Y1#H,n1Y1(6(1(4^$vO$1$l6$t2$1$1$1$f6$1$r6\
(2$a1$1$1$1,QX1$a1$1$1$1,QX1#E,n1X1(6,n1X1(6,a1X1(6$M$1$1$1,AX1$M$1$1$1,AX1$t2$1$1$1$f6$1$r6(2$a1\
$1$1$1,QX1$a1$1$1$1,QX1#G,n1X1(6,n1X1(6,a1X1(6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QX1$a1$1$1$1,QX1#F,n1X\
1(6,n1X1(6,a1X1(6(6,vIX1(6(4$oL$k1$1$1$1,b2Y1#H,n1Y1(6,~JY1&ekA$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QY1$a\
1$1$1$1,QY1#H,n1Y1(6,n1Y1(6,a1Y1(6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QY1$a1$1$1$1,QY1#G,n1Y1(6,n1Y1(6,a\
1Y1(6$t2$1$1$1$f6$1$r6(2$a1$1$1$1,QY1$a1$1$1$1,QY1#F,n1Y1(6,n1Y1(6,a1Y1(6#0$k1$1$1$1,b2Y1$a1$1$1$\
1,QY1$a1$1$1$1,QY1#F,n1Y1(6,n1Y1(6,a1Y1(6$k1$1$1$1,b2Y1$a1$1$1$1,QY1#F,n1Y1(6,n1Y1(6#C#H#G#F#6$k1\
$1$1$1,b2Y1$a1$1$1$1,QY1$a1$1$1$1,QY1#H,n1Y1(6,n1Y1(6,a1Y1(6$k1$1$1$1,b2Y1#H,n1Y1(6#5$k1$1$1$1,b2\
Y1#G,n1Y1(6#3$k1$1$1$1,b2Y1$a1$1$1$1,QY1$a1$1$1$1,QY1#G,n1Y1(6,n1Y1(6,a1Y1(6#4#2#1$iB$a1$1$1$1,QY\
1$a1$1$1$1,QY1#H,n1Y1(6,n1Y1(6,a1Y1(2$iB$a1$1$1$1,QY1$a1$1$1$1,QY1#G,n1Y1(6,n1Y1(6,a1Y1(2$iB$a1$1\
$1$1,QY1$a1$1$1$1,QY1#F,n1Y1(6,n1Y1(6,a1Y1(2(N&~S$k1$1$1$1,b2Y1#H,n1Y1(6(1(4^(6^(6^(6(3====^^^^^^\
^^^^^/
ShortFLT.Library.fracInv 1 pq1$rv7#8#7#6#5#4#3#2#1#0(9/
ShortFLT.Library.freeOfInj 14 _h1$n_4#H#H#A#H.aW1.aW1.dW1.yW1#8.WX1.bX1#5#3(D/F$h7#H.Yi1.tf1$n_4#\
H#H#A#H.aW1.aW1.dW1.yW1#8.WX1.bX1#5#2(D(4/L$x1$i1#9.iX1.kX1(3$i1,et26#2#1(3$au5#9.gX1#2#1(4!Zj1(4\
/me1&Zb7#S#R#1.zk2#0.ml2!ir2(7/nH$cx2#R#R#K#R.q~1.q~1.t~1.ze2#I.Xf2.te2(B/l7$kv3#R#K#R.q~1.t~1.ze\
2#I.Xf2#F#4#7(B/s1&bb7#R#Q$kY1.Yf2#K.cf2.of2#F.dl3(6.ge3#0.rg3!Wi3.fj3.pg3!tk3!fm3(B/2&ab7#R#Q.ge\
3!gd3.sY3!lm3(6/0$ly3#R.Xe2.he2!ZY3#4#A!nm3(7/s6!et3/u4$kv3#P#I#P.hy1.az1.ky1#G.ny1#D.lr3#5(B/_4$\
lb8#P,~d3E$~aC#P.ky1(2.dy3.rz3$x1$K#P.dy3$sT#P$~p1#P$kJ#P$lJ#P$rL#P._W4(2(2(2(2.rz3(3(3$K#P$d3#P#\
P#P$h3#P$XF#P$y2#P$o1#P$c1#P$W1#P._W4(2(2(2(2(2(2.dy3.rz3(6$Y3#P%0$u3#P$iM#P$kJ#P$lJ#P$rL#P._W4(2\
(2(2(2(2(3(3$d_B#P._W4.dy3.rz3(4!qW4(4(6/0&db7#P#O#1#8.wt3#0.dy3!XX4(8/2&cb7#P#O.yt3.iw3!Yy3.sr3.\
_z3!yv3!ZX4(9/
ShortFLT.Library.ftcPos 15 w8$vF/k1$jn1$0$x2$e1$wT(4/lI$ch2.eP#8!mS!tS(4/Y4$ms8$0._5.v6.wV.tV!xW1\
(6/rC$Yc6$0.J$v4!iS(4/0$sz6$0.gb1.J$qbC$0$0.J.J(4.mi1.pi1.Zj1#0!ij1!oj1(A/y1$rw1$0$W5$hE!hl1.ha1.\
va1.ja1(7/e2&dn7.yl1!mn1.pd1(3/ja1$ps8$0$WA.v6.ko2!~r2(5/_6&en7.xj2#6#L.Yj2!ok2.zk2!jm2.hj2!az2(9\
/y3&fn7.yz2.uk2#2#M#7!WX3(6/b3&gn7#8#N.aY3.gY3#0.bY3.wY3!oZ3!aa3(9/am1&hn7#A#P,pq2F,jf3F#3,of3F.g\
w2,vf3F#0.ee3#1.Ze3#2(D/d7&jn7#D#C.rs4!ox4(4/u1&in7.ls4.tt4!ou4.yu4!vv4.Xw4!_w4.gs4.ja1!it4.rs4#D\
!hz4(D/
ShortFLT.Library.gamI 13 rF&aI.aA#0(2/r1$yU$0.f1.W4$ca1(4/_1&bI$jA.d6(1$oP.jI!uI.j7!bJ(6/sE&dI.uS\
.mV.aX1!iX1.ZT.qV!zX1!aJ.aA(9/~c1&cI.uS.ZT.v4.bP.dS!XY1.eT(7/w1&fI.df2(1/k6&jI.tj2$a1$0$1$0.f5.d6\
#7(6$kW1$0$d7.d6#7(4.jI(4/m1&iI.~n2._i2.aX1.ro2.aJ.cj2(6/6&gI.df2.pj2.oi2!vk2.rN!_o2.tj2.jI!hn2(9\
/Z6$rk2$0.f1$W5$kt1(4/B$gp2$0.f1$d7!gu2#7(5/s1&kI.cw2!fx2.Yg1.tw2(4/Z3!e_2/
ShortFLT.Library.gauI 31 X3$yU$0.d2.v2$ca1(4/x9$rB$d2.wB.f9.bC.j9.a6.p9!iC(8/k3$cS$0$WV(2/o1&fb1#\
1(1/w4$F$0.vJ.pL(3$ZF$0$v4,u5H&gb1#0(1(4^/gB$x6$d2.lU.fV$XX5$0.a5.h5.wX1.eV#1(6(4/e2$x6$d2$E$d2$d\
2$d2.oZ1.xZ1.qN(6$M$d2$d2$d2.dZ1.qN.qN(6$Xi6$d2.ZZ1.qN(3(4/g4&hb1#0(1/fn1&jb1.nj1#0!xv2.cj1$fR$0%\
2.aj1.o7(4(5/0&ib1#2.zf1$_5$0.dc3.ye1$mA$0$v4.ye1.u5&hb1#2(1(5(4.cj1.nj1#0!Zw2.pi1(8/r2$gp2$0.d2$\
d7!m4.Y1(5/f1&a6#1!xz2.gz2.Y_2(4/r3&kb1#1(1/F$bS/Y3&lb1#3#0(2/k2&mb1/e1&y8/v3&ob1#2(1/M&nb1.zf1.v\
f3!aj3(3/W9$_o8$0$0.a5$WA.Zs3$zl9#2#0(2(6/_W1&qb1#3#0(2/o4&u8.mx3.x_3!tt4#3(4/m6&rb1#0#3(2/8&u8.n\
m3.x_3!xY5#3(4/h3$dv1$0.a5.h5.d2$tU$Ym1(6/a2$zv3.hw2$0.Xd5$WA.hw2$nB$0$0#0(3^.rd5$Y_2$0$0$WA.a5(4\
(7/k1$tA$0$W7(2/N$zv3.hw2$0.Xd5$WA.hw2$a9$0$0#0(3^.rd5$Z_2$0$0.a5$WA(4(7/q4&sb1.sb1$Y1$V$0.je3.jc\
3$G$0.qc3.rb1(3(4$V$0.je3.jc3.rb1(4$p5$0.dc3$e1.md3.rb1(5&hb1#0(1(4(2/bA&tb1/b1&ub1$h8(1/
ShortFLT.Library.gauI._simp_1_3 1 e2$Zg8#4#3#2#1#0(5/
ShortFLT.Library.half_mem 4 Xa1&sp8#1#0#2(3/i6&tp8#1#0#2(3/b5&up8#1#0#2(3/p2&vp8#1#0#2(3/
ShortFLT.Library.iccU._simp_1_2 1 j1$iq5#4#3#2#1#0(5/
ShortFLT.Library.iccU._simp_1_4 1 i1$tm3#4#3#2#1#0(5/
ShortFLT.Library.icoSub._simp_1_1 1 b2$ey2#5#4#3#2#1#0(6/
ShortFLT.Library.icoSub._simp_1_2 1 z1$ck3#5#4#3#2#1#0(6/
ShortFLT.Library.im2Congr.match_1_1 1 iC#5/
ShortFLT.Library.im2Swap.match_1_1 1 iC#5/
ShortFLT.Library.im2Swap.match_1_3 1 wD#5/
ShortFLT.Library.imgErase._simp_1_1 1 b2$ey2#5#4#3#2#1#0(6/
ShortFLT.Library.imgErase._simp_1_2 1 k1$sy2#4#3#2#1#0(5/
ShortFLT.Library.imgIns._simp_1_1 1 b2$xj3#5#4#3#2#1#0(6/
ShortFLT.Library.imgIns._simp_1_2 1 o1$by2#4#3#2#1#0(5/
ShortFLT.Library.imgInterPre.match_1_3 1 k7$Y1$Q.r6.u6(2.r6$xe1.u6.r6#3(3#4(4/
ShortFLT.Library.infSub 4 yI$x1.mE._E!hG!xI(4/u9&nI#3#7#5#1.iS!oS(6/9&mI,iSA#1$gu3$0$mW4$ZY4$0$0#\
B#3#0(2^(2(3!_S(4/3&lI,iS8$gu3$0$mW4$ZY4$0$0#9#1#0(2^(2(3$gu3$0$mW4$ZY4$0$0#9#2#0(2^(2(3!YT(4/
ShortFLT.Library.invO 2 bS&fW9#A#8.v4.m6#4(5/ik1&gW9#B#9#5.lU$Xr1#B$fc1#B$zj1#B.fF(2(2#5#4(4.m6.X\
V(7/
ShortFLT.Library.iocCyc._simp_1_2 1 p1$ry5#4#3#2#1#0(5/
ShortFLT.Library.iocCyc._simp_1_4 1 i1$tm3#4#3#2#1#0(5/
ShortFLT.Library.iocInter._simp_1_3 1 k1$X_2#4#3#2#1#0(5/
ShortFLT.Library.j10._proof_1_1 1 pK&dx3.X3.c6.b2$YM.y3(1#3.l3.d3,c6F#1.a3.f3#2.q3#0(E/
ShortFLT.Library.k10._simp_1_2 1 j1$jq5#4#3#2#1#0(5/
ShortFLT.Library.k10._simp_1_3 1 k1$X_2#4#3#2#1#0(5/
ShortFLT.Library.k10._simp_1_4 1 i1$wd6#4#3#2#1#0(5/
ShortFLT.Library.k11._simp_1_3 1 k1$k~5#4#3#2#1#0(5/
ShortFLT.Library.k11._simp_1_4 1 i1$wd6#4#3#2#1#0(5/
ShortFLT.Library.k13._simp_1_1 1 i2$dt4#5#4#3#2#1#0(6/
ShortFLT.Library.k13._simp_1_3 1 b2$xj3#5#4#3#2#1#0(6/
ShortFLT.Library.k15._simp_1_2 1 i2$xw5#5#4#3#2#1#0(6/
ShortFLT.Library.k16._simp_1_1 1 k1$ba1#4#3#2#1#0(5/
ShortFLT.Library.k16._simp_1_2 1 m1$ix5#4#3#2#1#0(5/
ShortFLT.Library.k19._simp_1_1 1 Y2$lq5#4#3#2#1#0(5/
ShortFLT.Library.k21._simp_1_1 1 k1$sy2#4#3#2#1#0(5/
ShortFLT.Library.k21._simp_1_2 1 o1$vk3#4#3#2#1#0(5/
ShortFLT.Library.k4._simp_1_2 1 o1$ua4#4#3#2#1#0(5/
ShortFLT.Library.k7.match_1_1 1 iC#5/
ShortFLT.Library.k9._simp_1_1 1 b2$ey2#5#4#3#2#1#0(6/
ShortFLT.Library.kronFin 6 eB&rw5#6#4.~7!z9.p8(5/pn1$yv3.wI#D.in1.rn1._n1.xv1._v1(7/8$yv3.iJ#D._Q\
.rn1._n1.Xw1.lJ(7/X1$xm8.yE.fR.fR.qR#9#7.oS.jc1!c_1(9/1&tw5#9#7.kc1.nQ.aa1!dd1.pS!d_1.yU#1(A/1&sw\
5#9#7.pS.zP!iU.nQ.yU!f_1.pQ$i_2#9.dQ.nQ#2(4(A/
ShortFLT.Library.kronOne 4 cN$yn8#9#A#5.vH.YI.fI.hI(7/s1$yv3.q5#A.u5.vH.YI.zJ.WK(7/u5$uU#A.kN.xK.\
nN._K.aL.hL!tT(8/C$ym8.U.j1.j1.p1#8#5.Y4.WC!YV(9/
ShortFLT.Library.lat 13 hB&lf8#6#0(2/U&mf8#5(1/d7$gx4#9#A#7(3/d5$Y7.XL.jL&nf8.hH#A.YI#9#3(5$Y7.cL\
.iL&X2.aL!cO(2$Y7.eL.hL&of8.hH#2#A!kO(4&eb7.hH#A#1#7(4(4(4(4/X9&pf8#C#J#A#1#0(5/x5&qf8#C#J#1#0(4/\
w1&rf8#M#F#7#6(4/Q$gY8#N#5#N!cg1!jg1(5/~5&sf8#D#Z1#5#1(4/i4&tf8#F#M#4#3(4/d6&uf8#7#5#N#C#1#0(6/~4\
&vf8#X1#F#4#8#Q!q~1(6/0$XY2#F.rz1#X1!wz1!ZW2(5/
ShortFLT.Library.lat._proof_1_1 1 YO&wp8.b2#1#6#4(4/
ShortFLT.Library.lat._proof_1_10 1 ZI&hW9#2#4#0(3/
ShortFLT.Library.lat._proof_1_11 1 aJ&fh9#4#2#0(3/
ShortFLT.Library.lat._proof_1_12 1 ~f1$2$V$2$sF,BH#0(4$F$2$k1$2$2$2,OI#1,VI(6,b1I(3$R$F$2#2,b1J(3\
(1$2$2$F$2$M$2$2$2,p1M$a1$2$1$2,a2M#1,h2M(6,n2M(6$E$2$2$2,x2M#5#0(6(3$~1$2,c3N,o3N$E$2$2$2,t3N$d1\
$2$2$2,W4N$d1$2$2$2,W4N#6,b1N(6#2(6$M$2$2$2,p1N$d1$2$2$2,W4N#6,b1N(6#2(6(6(4$i7$2#7,VO(3$F$2#7,VO\
(3$fd2$2$k1$2$2$2,OP,VP,VP(6$2$F$2$k1$2$2$2,OQ,VQ,VQ(6#0(3$F$2,b1R#1(3$YL$F$2$k1$2$2$2,OS,VS,VS(6\
,b1S(3$c6$F$2$k1$2$2$2,OS#B,VS(6,b1S(3$F$2$k1$2$2$2,OS,VS,VS(6,b1S(3$w5$2$S#B,VS$2$F$2$k1$2$2$2,O\
T#0,VT(6,b1T(3^#3(6#9(4$F$2$k1$2$2$2,OS,VS,VS(6#2(3#1(4$s5||^^,b1P$c6$F$2$k1$2$2$2,OP#8,VP(6,b1P(\
3$F$2$k1$2$2$2,OP,VP,VP(6,b1P(3$w5$2$S#8,VP$2$F$2$k1$2$2$2,OQ#0,VQ(6,b1Q(3^#0(6#6(4$F$2,b1P$k1$2$\
2$2,OP,VP,VP(6(3$us2$YL$F$2$k1$2$2$2,OQ,VQ,VQ(6,b1Q(3$c6$F$2$k1$2$2$2,OQ#9,VQ(6,b1Q(3$F$2$k1$2$2$\
2,OQ,VQ,VQ(6,b1Q(3$w5$2$S#9,VQ$2$F$2$k1$2$2$2,OR#0,VR(6,b1R(3^#1(6#7(4$F$2$k1$2$2$2,OQ,VQ,VQ(6$k1\
$2$2$2,OQ,VQ,VQ(6(3$_6$2$k1$2$2$2,OQ,VQ,VQ(6(2(4$s5|%1$k1$1$1$1$bE$1$fE(2%2$aW1,VQ(1(6#0$F$1%1$k1\
$1$1$1$bE$1$fE(2%2$aW1,VQ(1(6(3$dL$YL$F$2$k1$2$2$2,OR,VR,VR(6,b1R(3$c6$F$2$k1$2$2$2,OR#A,VR(6,b1R\
(3$F$2$k1$2$2$2,OR,VR,VR(6,b1R(3$w5$2$S#A,VR$2$F$2$k1$2$2$2,OS#0,VS(6,b1S(3^#2(6#8(4$F$2$k1$2$2$2\
,OR,VR,VR(6$k1$2$2$2,OR,VR,VR(6(3$_6$2$k1$2$2$2,OR,VR,VR(6(2(4$s5|$~h2$1$Yf2%1%0#0(5(2^(5^$_6$2,b\
1P(2$fn1$F$2$k1$2$2$2,OP,VP,VP(6,b1P(3$c6$F$2$k1$2$2$2,OP#8,VP(6,b1P(3$F$2$k1$2$2$2,OP,VP,VP(6,b1\
P(3$w5$2$S#8,VP$2$F$2$k1$2$2$2,OQ#0,VQ(6,b1Q(3^#0(6#6(4(2(8^$~1$2$qA,n2P#8(4$k6$V$2$l2$2$W4$2$Z6$\
2$WB(2(2(2#8,b1P(4$V$2$l2$2$W4$2$Z6$2$WB(2(2(2,b1P#8(4$~1$2$qA,n2P#8(4$jI$2$WB#8,b1P#5(5$V$2$l2$2\
$W4$2$Z6$2$WB(2(2(2#8,b1P(4&nkA#9#0#8(3^$V$2$l2$2$W4$2$Z6$2$WB(2(2(2,b1P#8(4$k6$V$2$l2$2$W4$2$Z6$\
2$WB(2(2(2#9,VQ(4$V$2$l2$2$W4$2$Z6$2$WB(2(2(2,VQ#9(4$~1$2$qA,n2Q#9(4$jI$2$WB#9,VQ#1(5$V$2$l2$2$W4\
$2$Z6$2$WB(2(2(2#9,VQ(4&okA#A#0#1(3^$V$2$l2$2$W4$2$Z6$2$WB(2(2(2,VQ#9(4&pkA#A#0#9(3^(6^(6&qkA#5#9\
#4#3#2#0(6==^^^^^^^^/
ShortFLT.Library.lat._proof_1_13 1 oA&yH,_4F#0.p1#1$nL#1.K(2(5/
ShortFLT.Library.lat._proof_1_14 1 nD$2$R$F$2$k1$2$2$2,BH#0,LH(6,RH(3(1&yH$k1$2$2$2,BI#1,LI(6$pf3\
$F$2$k1$2$2$2,BI#1,LI(6,o2I(3$F$2$k1$2$2$2,BI#1,LI(6,RI(3$Wj1#1(1#0(4$t2$2$2$2,o1I#1,LI(6#1$nL#1,\
LI(2(5^^/
ShortFLT.Library.lat._proof_1_15 1 bD&dZ2#2#3#1(3/
ShortFLT.Library.lat._proof_1_16 1 pB$k6$V$2$sF.u3$M$2$2$2.A$E$2$2$2.a1.s2#2(6.i1(6(4$~1$2$qA$M$2\
$2$2.A$E$2$2$2.a1.s2#2(6.i1(6.u3(4$s5$xy1.u3$M$2$2$2.A$E$2$2$2.a1.s2#2(6.i1(6(2$V$2$sF.u3$M$2$2$2\
.A$E$2$2$2.a1.s2#2(6.i1(6(4$hC,b4H&nn2#4#2#3#0#1(5(2^$~1$2$qA$M$2$2$2.A$E$2$2$2.a1.s2#2(6.i1(6.u3\
(4$hC,b4H&on2#3#4#2#0#1(5(2^(6/
ShortFLT.Library.lat._proof_1_17 1 ~h1$1$2$F$1$aW1#0(1#1(3$V$2$sF,KJ#1(4$F$2$k1$2$2$2,VK#2,c1K(6,\
i1K(3$R$F$2#3,i1L(3(1$2$V$2$sF,KN#0(4$V$2$sF#1#6(4$F$2$k1$2$2$2,VP#2,c1P(6,i1P(3$yk1$1$aW1#8(1$1$\
F$1$aW1#9(1#0(3$V$1$o4$aW1#5(1#1(4^^$sY8#3#8$zs2$2$ie2,KQ#3#2(5#1(4#9#7(6^^^^^^^^^^/
ShortFLT.Library.lat._proof_1_18 1 oC&dh3#1#2#0(3/
ShortFLT.Library.lat._proof_1_19 1 YB&ex3#3#0#1#4#2(5/
ShortFLT.Library.lat._proof_1_2 1 zK&eo2.o1#4#1(3/
ShortFLT.Library.lat._proof_1_20 1 x9&us4#2#3#0#1#4(5/
ShortFLT.Library.lat._proof_1_21 1 pJ&rY5#2#3#0#1#4(5/
ShortFLT.Library.lat._proof_1_3 1 m9&cj5#0.f1#1.~1(4/
ShortFLT.Library.lat._proof_1_4 1 XR$k6.w1$F$2.u1.Q(3.w1$Wj1.s1(1.w1&X2,u1H#0(2^$F$2.u1.Q(3$k6$V$\
2$l2$2$W4$2$Z6$2$WB(2(2(2.k7,b1H(4$V$2$l2$2$W4$2$Z6$2$WB(2(2(2,b1H.k7(4,w1H$jI$2$WB.k7,b1H#1(5$V$\
2$l2$2$W4$2$Z6$2$WB(2(2(2.k7,b1H(4$k6$F$2,k7H,b1I(3$F$2,k7H,QI(3,w1I$Wj1,q1I(1$F$2,k7H,b1I(3$fb1,\
u1J,b1J&Zx3,k7I#0,u1J#2#1(5&ax3,u1J#2(2(4^$F$2,k7H,QI(3$fb1,u1J,b1J&bx3,k7I#0,u1J#2#1(5&ax3,u1J#2\
(2(4^(6^$V$2$l2$2$W4$2$Z6$2$WB(2(2(2,b1H.k7(4$k6$F$2,k7H,b1I(3$F$2,k7H,QI(3,w1I$Wj1,q1I(1$F$2,k7H\
,b1I(3$fb1,u1J,b1J&cx3,k7I#0,u1J#2#1(5&ax3,u1J#2(2(4^$F$2,k7H,QI(3$k6$V$2$sF$M$2$2$2,c2J,q6I$t2$2\
$2$2,n6J,s1J,KJ(6(6,q7I(4$~1$2$qA,q7I$M$2$2$2,c2J,q6I$t2$2$2$2,n6J,s1J,KJ(6(6(4,w1J$xy1$M$2$2$2,c\
2J,q6I$t2$2$2$2,n6J,s1J,KJ(6(6,q7I(2$V$2$sF$M$2$2$2,c2J,q6I$t2$2$2$2,n6J,s1J,KJ(6(6,q7I(4$fb1,u1K\
,b1K&be6,q6J$t2$2$2$2,n6K,s1K,KK(6,q7J#0,a6J#5,u1K#3,k7J#2,q1K#7$nL,s1K,KK(2$nL#7,KK(2$nL,q1K,KK(\
2(F&ax3,u1K#3(2(4^$~1$2$qA,q7I$M$2$2$2,c2J,q6I$t2$2$2$2,n6J,s1J,KJ(6(6(4$fb1,u1K,b1K&ce6,q7J,q6J$\
t2$2$2$2,n6K,s1K,KK(6#0,a6J#5,u1K#3,k7J#1,q1K#7$nL,s1K,KK(2$nL,q1K,KK(2$nL#7,KK(2(F&ax3,u1K#3(2(4\
^(6^(6^(6^(6/
ShortFLT.Library.lat._proof_1_5 1 ~H$2$2$~1$2$qA,BI$k1$2$2$2,KI#0#1(6(4$R$F$2$k1$2$2$2,KJ$k1$2$2$\
2,KJ#1#2(6,b1J(6,BJ(3(1$i7$2$k1$2$2$2,KK#2#3(6,BK(3$F$2$k1$2$2$2,KK#2#3(6,BK(3#1$k2$F$2$k1$2$2$2,\
KL$k1$2$2$2,KL#3#4(6,b1L(6,BL(3$F$2$k1$2$2$2,KL,BL,b1L(6,BL(3$a5$F$S$F$2$k1$2$2$2,KL$k1$2$2$2,KL#\
3#4(6,b1L(6,BL(3$F$2$k1$2$2$2,KL,BL,b1L(6,BL(3(3$w5$2$S$k1$2$2$2,KL#3#4(6,BL$2$F$2$k1$2$2$2,KM#0,\
b1M(6,BM(3^#0(6(2$_6$2$k1$2$2$2,KL,BL,b1L(6(2(4(1^$k6$V$2$l2$2$W4$2$Z6$2$WB(2(2(2$k1$2$2$2,KL#3#4\
(6,BL(4$V$2$l2$2$W4$2$Z6$2$WB(2(2(2,BL$k1$2$2$2,KL#3#4(6(4$V$2$sF$w2$2$WG#4(3$d1$2$2$2,z1L$k1$2$2\
$2,KL#3#4(6#4(6(4$jI$2$WB$k1$2$2$2,KL#3#4(6,BL#0(5$V$2$l2$2$W4$2$Z6$2$WB(2(2(2$k1$2$2$2,KL#3#4(6,\
BL(4&mhA$k1$2$2$2,KM#4#5(6#0#3#5(4^$V$2$l2$2$W4$2$Z6$2$WB(2(2(2,BL$k1$2$2$2,KL#3#4(6(4&nhA$k1$2$2\
$2,KM#4#5(6#0#3#5(4^(6=^^^^/
ShortFLT.Library.lat._proof_1_6 1 dR&eb7.b2#6#1#4(4/
ShortFLT.Library.lat._proof_1_7 1 rD&kn7#2#3#0#1(4/
ShortFLT.Library.lat._proof_1_8 1 jF$k6$V$2$l2$2$W4$2$Z6$2$WB(2(2(2#3.b1(4$V$2$l2$2$W4$2$Z6$2$WB(\
2(2(2.b1#3(4.l1$jI$2$WB#3.b1#0(5$V$2$l2$2$W4$2$Z6$2$WB(2(2(2#3.b1(4&oI#4#0#3(3^$V$2$l2$2$W4$2$Z6$\
2$WB(2(2(2.b1#3(4&pI#4#0#3(3^(6/
ShortFLT.Library.lat._proof_1_9 1 aE$2$F$2$k1$2$2$2,AH#0,KH(6,QH(3$V$2$sF,QI#1(4$zz2$2$hl1,KJ#2#0\
$F$2,KJ#2(3$fd2$2$k1$2$2$2,AK,KK,KK(6$2$F$2$k1$2$2$2,AL,KL,KL(6#0(3$F$2,QM#1(3$YL$F$2$k1$2$2$2,AN\
,KN,KN(6,QN(3$c6$F$2$k1$2$2$2,AN#6,KN(6,QN(3$F$2$k1$2$2$2,AN,KN,KN(6,QN(3$w5$2$S#6,KN$2$F$2$k1$2$\
2$2,AO#0,KO(6,QO(3^$x6$2,KN#6#3(4(6#5(4$F$2$k1$2$2$2,AN,KN,KN(6#2(3#1(4$s5||^^,QK$c6$F$2$k1$2$2$2\
,AK#3,KK(6,QK(3$F$2$k1$2$2$2,AK,KK,KK(6,QK(3$w5$2$S#3,KK$2$F$2$k1$2$2$2,AL#0,KL(6,QL(3^$x6$2,KK#3\
#0(4(6#2(4$F$2,QK$k1$2$2$2,AK,KK,KK(6(3$us2$YL$F$2$k1$2$2$2,AL,KL,KL(6,QL(3$c6$F$2$k1$2$2$2,AL#4,\
KL(6,QL(3$F$2$k1$2$2$2,AL,KL,KL(6,QL(3$w5$2$S#4,KL$2$F$2$k1$2$2$2,AM#0,KM(6,QM(3^$x6$2,KL#4#1(4(6\
#3(4$F$2$k1$2$2$2,AL,KL,KL(6$k1$2$2$2,AL,KL,KL(6(3$_6$2$k1$2$2$2,AL,KL,KL(6(2(4$s5|%1$k1$1$1$1$bE\
$1$fE(2%2$aW1,KL(1(6#0$F$1%1$k1$1$1$1$bE$1$fE(2%2$aW1,KL(1(6(3$dL$YL$F$2$k1$2$2$2,AM,KM,KM(6,QM(3\
$c6$F$2$k1$2$2$2,AM#5,KM(6,QM(3$F$2$k1$2$2$2,AM,KM,KM(6,QM(3$w5$2$S#5,KM$2$F$2$k1$2$2$2,AN#0,KN(6\
,QN(3^$x6$2,KM#5#2(4(6#4(4$F$2$k1$2$2$2,AM,KM,KM(6$k1$2$2$2,AM,KM,KM(6(3$_6$2$k1$2$2$2,AM,KM,KM(6\
(2(4$s5|$~h2$1$Yf2%1%0#0(5(2^(5^$_6$2,QK(2$fn1$F$2$k1$2$2$2,AK,KK,KK(6,QK(3$c6$F$2$k1$2$2$2,AK#3,\
KK(6,QK(3$F$2$k1$2$2$2,AK,KK,KK(6,QK(3$w5$2$S#3,KK$2$F$2$k1$2$2$2,AL#0,KL(6,QL(3^$x6$2,KK#3#0(4(6\
#2(4(2(8^(6^^^/
ShortFLT.Library.latvol._simp_1_4 1 i1$sk3#4#3#2#1#0(5/
ShortFLT.Library.linBelow 22 XD&gh9.g7!WD(2/s7&hh9.tI!xI.l6.gH!sK(5/lG&ih9.oY1#5#0.aa1!ab1.Xa1!xa\
1(7/zW1&5.Yb2.cc2(2/j3$x1.oc2.tc2!hd2!pf2(4/XI&5.lx2.sx2(2/n3$x1.Wy2.by2!ly2!d~2(4/f6&8/2$Y7.ja3.\
ma3&8&gP.oZ3.iu1(2(4/vD&jh9.bm3#4.il3!go3.vg3.fl3!jp3(7/YS&iP.fd4.ob4.xb4!kl4#9#4.mW4(7/b1$Y7.tl4\
.wl4&jP#3#1#8#6(4&kP.wc4#8#3.p_3(4(4/YD&lP.au4#8.wp4!yv4#3.ir3(6/x2$Y7.ja3.pW5&8&gP.v~4.md3(2(4/u\
2&kh9.zW5.md3;gZ5F.v~4.gi2!tX5.s5!vW5(8/_1$Y7.ja3.hb5&8&gP.yZ5.md3(2(4/g4&lh9#N#7.pb5.sb5.ze3!vf5\
(6/b3&Ze8.fh5.sg5!~i5!ni5(4/g3&mh9.ck5#2.ww2.rj5!dm5(5/yA&uJ#2#0(2/W2&nh9.Wu5.hv5!wv5#2.ur5!gx5(6\
/g4&oh9.v_5#5.ts5(3/
ShortFLT.Library.matScale 8 ~L$Zk3#C.vL(2/k1$Zn1.oI.e9.fM.sM.WI.WJ#0.vM(8/aC$gu2$0.xY1.~Y1#1(4/k9\
&bp6$p~4#F#D#E$0$~6,bk1F(6.tf1#0.df1.jg1!_i1.he1!yh1(8/vN$Wx1.bZ2.ev1#0#1(4/0$Y1.WZ2.eZ2$XH.~Y2.d\
Z2!yZ2(3!ya2(4/w1&vaA#L.ob2.kb2#0.jY2!tc2(6/fA$to1$0$~G$4$6.ok2(5/
ShortFLT.Library.maxDisk 14 _9$x1.e9.s5!w9#0(4/0&kD.m5#7!_9(3/o9#2/d9$oi1.ZN#4(2/d2$xC$0$~9(2/t1&\
dp1.yV#D#0.hN.jP!vW1(6/d2&cp1.jN$Y1$V$0$l2$0.u6(2.YY1.jY1(4$V$0$l2$0.u6(2.YY1.iN(4$p5$0.eU$e1.YV.\
iN(5&bp1#D.hN#5(3(4.iR.mN!kX1!vX1.kP!xW1.rN!XR.tN!wS(C/0&tC.dN.lQ.WS!XP.jN.mN!YZ1(7/r6$zI.ZG.dG(2\
/m2$zI.eG$z1(2/I$oi1.eZ1#2(2/y1&gp1.Zj1.~h1.li1!qj1$h8#B.nZ1.rZ1!ok1.Zh1$px1.td1.nc1!Ze1.mb1!zi1.\
_e1.af1!vf1!gi1!xe1(L/1&fp1$h8.mb1#B.nZ1.rZ1!xk1(6/3&ep1.hZ1#B.nZ1.rZ1!~k1(5/
ShortFLT.Library.mod4 4 n4$wp1.b1.h1$_6$1.Z5(2(3/V&pn2/k3$oL.s7.q6&qn2.s7#2(2&rn2.s7#0(2(4/X3&c1.\
i1.y1!v2.l1!XC(5/
ShortFLT.Library.msMem._simp_1_2 1 u1$ft4#4#3#2#1#0(5/
ShortFLT.Library.nearProj 11 ~M&mZ6$W9#F$rq1#F.vL(2$Y3#F%0$u3#F$iM#F$kJ#F$lJ#F$rL#F$~_1#F.vL(2(2(\
2(2(2(2(3(3!wL#6.YJ!iM.xI!aL(7/nM$kg3#I#G.jZ1.e7(4/p1&id6.tj1#1.jZ1!_k1(4/v3$_f4#J#I.fb1.vm1.~m1.\
we1#7(7/i1$uc1#J.fb1.ue1#3(4/WG&os6.ap1.tq1!or1#2!sv1.nn1!WZ2.gc1(8/1&ns6.ap1.gc1.nn1#2!ja2.fn1.l\
n1!~o1!iq1(9/ho2&qs6,he4F$G$0$P.gf2(3.ob2#0,sg4F#1,tk4F,lk2F;sl4F#B;zn4F(B/0$x1$~1$0.xe2$t2$0$0$0\
.cf2.pc2.Zy1(6.wc2(4$~1$0.xe2.pc2$E$0$0$0.xX2.wc2.Zy1(6(4$ip2$0.es1$e1!sg2.wc2.pc2.Zy1!~g2(8!xs4(\
4/0&ps6.ob2#B.up1!ys4(4/K&lL.up1#5#B#A(4/
ShortFLT.Library.negInv 4 ~J$bv8$0#7$u_1.g3.p3(5/p2&Yt1._F!hL.yF(3/0&Xt1.zB.j7$dF.n4.r3.q4.w4.X5.\
uK(6!YK!pM(5/o6$F$0.WS.cS(3$ZF$0$v4,wQH&gb1#0(1(4^/
ShortFLT.Library.permScale 8 dF$kbB#B#B#2#1#0(5/kC&wb1.tO!nR(2/I&X3$Y6$0$nK$0$~K$0$4(2(2.WV.tP(4!\
~R.uO!tR(4/o4&yb1$G$0.mU$w2$0.aU.tP(3(3!rW1.lS!lW1(4/F&xb1$Y6$0$nK$0$~K$0$4(2(2.WV.tP(4!~R$Y6$0$t\
8$W5$w2$0$jB$0$Z8$0$a8$0$kP$0$W5(2(2(2(2.~Q(3(4!ZX1.mS!zW1(6/f6$dv1$0$WA.jc1.fc1$tU$Ym1(6/xg1$Yb3\
$0$_G#G(3/p8&zb1.es2.Y3!hu2#3.qw2(1!zw2.uq2!mw2(7/
ShortFLT.Library.poleD 27 zN$xC$0$~9(2/Y4$Wg5.YO!~R(2/iK!im1/z4!gr1/n7$la1$0$g1$e1$6(4/y2$F$0$X1$\
0.~W1%2(3$m1$0%0$i2$0$u2$0$zD$0.bW1(2(2(2(3(3$ZF$0$v4,x2H&lZ2$X1$0,~W1H%2(3#0$fR$0%2,~W1H,qMH(4(3\
(4^/g4$F$0$X1$0$cL$0$lA$0$u9$0.q_1(2(2(2%2(3$m1$0%0$i2$0$u2$0$zD$0.Wf2(2(2(2(3(3$ZF$0$v4,x2H&lZ2$\
X1$0$cL$0$lA$0$u9$0,q_1H(2(2(2%2(3#0$fR$0%2$cL$0$lA$0$u9$0,q_1H(2(2(2,qMH(4(3(4^/O!x~1/vB&vw5.ce1\
.Ye1.ne1.df1(4/g7&uw5,tZ1E,vZ1E,zZ1E.sV#2#J#1#7#0.uT!jV;vm2E(C/bA$pu2$3.~8(2/rK&ww5.gq3.Yq3.aq3!v\
q3#L!fs3.dp3!rq3(8/n3$iY1$3#S$t7.bu3#Q.ku3.qu3(7/g1$iY1$3#S$t7.bu3#Q.tw3.Yx3(7/V$iY1$3#S$t7.bu3#Q\
.~w3.Xx3(7/W3$oi1.zw3.nu3(2/o4&jS$G$0.qy1.cW4(3.cW4$zK$0.kW1.cW4(3.la4(4/c2&5$G$0.qy1#A(3$Y1$V$0.\
hO$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.kW1(2(2(2(2(2(3$G$0.qy1#A(3(4$V$0.hO$m1$0%0$i2$0$u2$0$p6$0$y5$\
0$o6$0.kW1(2(2(2(2(2(3#A(4$p5$0.kW1$e1.zN#A(5#9(4(2/1$pn3$0$iI$e1.xu3!xN!tc4#J(7/pN$gtC$3#S.XF.st\
4.tw3.~w3.Xx3(7/p8$_P$3.kb5(2/b3&_w5.bZ5!Xd5.ny3$a1$3$1$3.lj4$G$3$yB.uZ5(3.eZ5(6$G$3$yB.wZ5(3(5/l\
1&zw5.~Z5$_P$3.kb5(2.ny3.mz3(4/8&yw5.bZ5.ny3.mz3!th5$a1$3$1$3.lj4$G$3$yB.uZ5(3.eZ5(6$G$3$yB.wZ5(3\
!dg5(7/l4&Wx5.xj5$G$3$yB.kY5(3$hk1$3.mj5.iY5.wl4(4$a1$3$1$3.lj4$G$3$yB.iY5(3.qi5(6.cj5!~k5.yX5.ni\
5(8/dW1&Xx5.~i5.xY5.xj5$kW1$3.XF.tY5.wY5(4.cj5$kW1$3.XF.tY5#1(4.yX5.ni5(8/0&~w5.yX5.ni5$a1$3$1$3.\
lj4$G$3$yB.iY5(3.qi5(6$G$3$yB.kY5(3.cj5$G$3$t4$3$l5$3$m5$3$d6$3$z9$3$pA$3.jj5(2(2(2(2(2(2.iY5(3!m\
m5.~i5!um6(9/
ShortFLT.Library.posLip 5 hJ&aW3.qG#0.sG$Zi1$0$t8$W5.XJ.dJ.YC(6(4/1&wf8.YH$Y6$0$t8$W5.tA(4.fC!nH.\
tA.YC!mF!hJ(8/~i1&aW3.m~1#0.o~1$Zi1$0$t8$W5.XJ.dJ.a_1(6(4/4&yf8.y~1$Y6$0$t8$W5.qt1(4$Y6$0$t8$W5$d\
1$0$0$0$aI$0$dn2(2.lw1.nw1(6(4!ZW2.qt1.wt1.Wu1!h~1!jW2(9/K&xf8.nO._P!nR$Yy1$WX5#8#7#6#8$Za7$0,wRH\
$kp8#9$0#8#7,e2H$xB,c7H,g8H,zPH(3#0(7(3^(4(1!aU.XV.tN!jW1.bN!aX2(A/
ShortFLT.Library.powComp 4 h3&xp8#4#5#0#2(4/w4&yp8#7#5#6#0(4/h5&5.cB.oD(2/f1&zp8#7$G$0$P#7(3$_5$0\
.v9#7$mA$0$v4#7.D#1(5(4#6#2$Y1$V$0.~B.kC.gG(4$V$0.~B.kC#7(4$p5$0.v9$e1.kD#7(5#1(4(6/
ShortFLT.Library.powIns._simp_1_2 1 m1$_x5#4#3#2#1#0(5/
ShortFLT.Library.powIns._simp_1_3 1 b2$ey2#5#4#3#2#1#0(6/
ShortFLT.Library.powSum 13 n2&x4#3#0(2/m8&y8/J&xaA.x5!mB.u5!aB._5!qB(6/0&waA.W7!W9.u5.x5._5!sB(6/\
qD&zaA#A#7.uH!hP(4/3&yaA.xH!pI#A.uH!iP$G$0$P.lH(3(6/o9$F$0.vX1.D(3$ZF$0$v4,DH&kO#0(1(4^/o1&tb1/I&\
y8/~p1&XbA.Xa1$G$0$P.mb1(3$_5$0.xC.mb1#0(4.fY1#9(5/2&WbA.aW1.xX1#8.YF!hv2.cW1!bZ1(7/X7&~aA#8#A$G$\
0$P.vE(3.YF#9.bX1.dX1#0!~w2(9/5&_aA.cW1#8.YF.bX1.dX1!pW3.aW1!iv2(8/
ShortFLT.Library.prodI 4 nK$dv1$0$WA.u2.dJ$tU$Ym1(6/yG$dv1$0.r2.u2.dJ$tU$Ym1(6/c4$dsC$d2.k2.uZ1#1\
(4/3!uf1/
ShortFLT.Library.psiTheta._proof_1_2 1 tR$k6$F$1$M$1$1$1.r3.s2.r2(6.m2(3$F$1.s2.C(3.x2$pQ.m2.r2(2\
$F$1$M$1$1$1.r3.s2.r2(6.m2(3&sn2,s2H,m2H#0,w2H#1(5^$F$1.s2.C(3&tn2,s2H#0,m2H,w2H#1#2(6^(6/
ShortFLT.Library.psiTheta._proof_1_3 1 aO$1$1$V$1$o4,BI$a1$1$1$1,OI#1#0(6(4$lb1$a1$1$1$1,x1J#2#1(\
6,a2J#0(3^^^/
ShortFLT.Library.pytN 8 n9$sW1.y7.a1#2(3/3&eh3#D#6#B#4!n9(5/dH&fh3#7(1/ZC&zE/o3$bS/c2&ih3#8#O#H#3\
.xa1#1.uZ1#0(8/0&hh3.xa1.uZ1#H!xi1(4/X2&gh3.xa1.uZ1#H!zi1(4/
ShortFLT.Library.pytN._proof_1_1 1 Yf2$k6$F$1$k1$1$1$1.Y2.m3.a1(6.XD(3$F$1$k1$1$1$1.Y2.m3.a1(6.nD\
(3.r3$wR.m3(1$F$1$k1$1$1$1.Y2.m3.a1(6.XD(3$k6$F$1$M$1$1$1,AH,m3H#7(6#6(3$F$1,m3H,XDH(3,r3H$pQ#6#7\
(2$F$1$M$1$1$1,AH,m3H#7(6#6(3&fx3,m3I#8#7#0$k1$1$1$1,Y2I,m3I,a1I(6#1,o3I$iB,m3I,a1I(2(8^$F$1,m3H,\
XDH(3$oL#7,q3I&gx3,m3I#0#7#8$dI#7#8(2,o3I(6&hx3,m3I#0#8#7#2,o3I$k1$1$1$1,Y2I,m3I,a1I(6$iB,m3I,a1I\
(2(8(4^(6^$F$1$k1$1$1$1.Y2.m3.a1(6.nD(3$k6$F$1$M$1$1$1,AH,m3H#7(6#6(3$F$1,m3H,XDH(3,r3H$pQ#6#7(2$\
F$1$M$1$1$1,AH,m3H#7(6#6(3$k6$V$1$o4$M$1$1$1,AI$M$1$1$1,AI$E$1$1$1,k1I$E$1$1$1,k1I,a1I#6(6#6(6$E$\
1$1$1,k1I,a1I$t2$1$1$1,a3I$a1$1$1$1,QI#8,a1I(6,h2I(6(6(6$t2$1$1$1,a3I#7,a1I(6(6$M$1$1$1,AI$M$1$1$\
1,AI$M$1$1$1,AI$t2$1$1$1,a3I#8,a1I(6$E$1$1$1,k1I,a1I$t2$1$1$1,a3I$a1$1$1$1,QI#7,a1I(6,h2I(6(6(6,o\
3I(6,nDI(6(4$vO$1$l6$M$1$1$1,AI$M$1$1$1,AI$E$1$1$1,k1I$E$1$1$1,k1I,a1I#6(6#6(6$E$1$1$1,k1I,a1I$t2\
$1$1$1,a3I$a1$1$1$1,QI#8,a1I(6,h2I(6(6(6$t2$1$1$1,a3I#7,a1I(6(6$M$1$1$1,AI$M$1$1$1,AI$M$1$1$1,AI$\
t2$1$1$1,a3I#8,a1I(6$E$1$1$1,k1I,a1I$t2$1$1$1,a3I$a1$1$1$1,QI#7,a1I(6,h2I(6(6(6,o3I(6,nDI(6(4,r3I\
$hh1$M$1$1$1,AI$M$1$1$1,AI$E$1$1$1,k1I$E$1$1$1,k1I,a1I#6(6#6(6$E$1$1$1,k1I,a1I$t2$1$1$1,a3I$a1$1$\
1$1,QI#8,a1I(6,h2I(6(6(6$t2$1$1$1,a3I#7,a1I(6(6$M$1$1$1,AI$M$1$1$1,AI$M$1$1$1,AI$t2$1$1$1,a3I#8,a\
1I(6$E$1$1$1,k1I,a1I$t2$1$1$1,a3I$a1$1$1$1,QI#7,a1I(6,h2I(6(6(6,o3I(6,nDI(6(2$V$1$o4$M$1$1$1,AI$M\
$1$1$1,AI$E$1$1$1,k1I$E$1$1$1,k1I,a1I#6(6#6(6$E$1$1$1,k1I,a1I$t2$1$1$1,a3I$a1$1$1$1,QI#8,a1I(6,h2\
I(6(6(6$t2$1$1$1,a3I#7,a1I(6(6$M$1$1$1,AI$M$1$1$1,AI$M$1$1$1,AI$t2$1$1$1,a3I#8,a1I(6$E$1$1$1,k1I,\
a1I$t2$1$1$1,a3I$a1$1$1$1,QI#7,a1I(6,h2I(6(6(6,o3I(6,nDI(6(4$oL#8,q3J&ix3#7$t2$1$1$1,a3J$a1$1$1$1\
,QJ#9,a1J(6,h2J(6$t2$1$1$1,a3J#8,a1J(6$t2$1$1$1,a3J#9,a1J(6$t2$1$1$1,a3J$a1$1$1$1,QJ#8,a1J(6,h2J(\
6,o3J#0#9#8#6$k1$1$1$1,Y2J$a1$1$1$1,QJ#9,a1J(6,h2J(6$k1$1$1$1,Y2J#9,a1J(6#5$k1$1$1$1,Y2J$a1$1$1$1\
,QJ#8,a1J(6,h2J(6$k1$1$1$1,Y2J#8,a1J(6#4$k1$1$1$1,Y2J,m3J,a1J(6#2,m3J#1$iB,m3J,a1J(2$iB$a1$1$1$1,\
QJ#9,a1J(6,h2J(2$iB#8,a1J(2$iB#9,a1J(2$iB$a1$1$1$1,QJ#8,a1J(6,h2J(2(P&jx3,m3J#9#8#1,o3J$k1$1$1$1,\
Y2J,m3J,a1J(6$iB,m3J,a1J(2(7(4^$vO$1$l6$M$1$1$1,AI$M$1$1$1,AI$E$1$1$1,k1I$E$1$1$1,k1I,a1I#6(6#6(6\
$E$1$1$1,k1I,a1I$t2$1$1$1,a3I$a1$1$1$1,QI#8,a1I(6,h2I(6(6(6$t2$1$1$1,a3I#7,a1I(6(6$M$1$1$1,AI$M$1\
$1$1,AI$M$1$1$1,AI$t2$1$1$1,a3I#8,a1I(6$E$1$1$1,k1I,a1I$t2$1$1$1,a3I$a1$1$1$1,QI#7,a1I(6,h2I(6(6(\
6,o3I(6,nDI(6(4$oL#8,q3J&kx3$t2$1$1$1,a3J#9,a1J(6$t2$1$1$1,a3J$a1$1$1$1,QJ#8,a1J(6,h2J(6,o3J#7$t2\
$1$1$1,a3J$a1$1$1$1,QJ#9,a1J(6,h2J(6$t2$1$1$1,a3J#8,a1J(6#0#9#8#6$k1$1$1$1,Y2J$a1$1$1$1,QJ#9,a1J(\
6,h2J(6$k1$1$1$1,Y2J#9,a1J(6#5$k1$1$1$1,Y2J$a1$1$1$1,QJ#8,a1J(6,h2J(6$k1$1$1$1,Y2J#8,a1J(6#4$k1$1\
$1$1,Y2J,m3J,a1J(6#2,m3J#1$iB,m3J,a1J(2$iB#9,a1J(2$iB$a1$1$1$1,QJ#8,a1J(6,h2J(2$iB$a1$1$1$1,QJ#9,\
a1J(6,h2J(2$iB#8,a1J(2(P&jx3,m3J#9#8#1,o3J$k1$1$1$1,Y2J,m3J,a1J(6$iB,m3J,a1J(2(7(4^(6^$F$1,m3H,XD\
H(3$oL#7,q3I&gx3,m3I#0#7#8$dI#7#8(2,o3I(6&hx3,m3I#0#8#7#2,o3I$k1$1$1$1,Y2I,m3I,a1I(6$iB,m3I,a1I(2\
(8(4^(6^(6/
ShortFLT.Library.pytN._proof_1_2 1 XI&ch4#3#2#1#0(4/
ShortFLT.Library.pytN._proof_1_3 1 zH&jh3#5#4#1#0#3#2(6/
ShortFLT.Library.riesz._abel_1_1 1 cG$h7#6$d3#6#6#6$h3#6$XF#6$y2#6.d8(2(2(2$d3#6#6#6$h3#6$XF#6$y2\
#6.d8(2(2(2.a5#2(6.b7(6$d3#6#6#6$h3#6$XF#6$y2#6.d8(2(2(2.a5.c5(6$w~5#6#5.a5.c5#2(5(4/
ShortFLT.Library.root._proof_1_1 1 oA&jz7.m1.o2.s2.W3.W4(5/
ShortFLT.Library.root._proof_1_2 1 v7&~z6._1#0(2/
ShortFLT.Library.root._proof_1_3 1 nE&_p8.s4.c6.p5#0(4/
ShortFLT.Library.schwarzAux 13 x5&wH,tZ1B#6!w5.t5(4/s9&ph9.fE#8.lC.nC!lF(5/e3$xC$0$~9(2/a1&qh9#B$\
G$0$P#C(3.jH#0#4$Y1$V$0.ZN.gH$G$0$t4$0$l5$0$m5$0$d6$0.aH(2(2(2(2#C(3(4$V$0.ZN.gH#C(4$p5$0.aH$e1.x\
I#C(5#5(4(6/n1$vF/v4&nM.dQ#5#1.gQ(4/a2&a6#J#C$G$0$P#6(3$Y1$V$0.ZN.gH$G$0$t4$0$l5$0$m5$0$d6$0.aH(2\
(2(2(2#6(3(4$V$0.ZN.gH#6(4$p5$0.aH$e1.xI#6(5#0(4(4/r4$zI#2.oE(2/i1&sh9.cW1.cV.jT!dX1#M!oY1#9#0(8/\
0&rh9#9$G$0$P#9(3$_5$0.aH#9$mA$0$v4#9.u3#3(5(4.jT$ZU$3.i5.oE(3$Y1$V$0.ZN.gH$G$0$t4$0$l5$0$m5$0$d6\
$0.aH(2(2(2(2#9(3(4$V$0.ZN.gH#9(4$p5$0.aH$e1.xI#9(5#3(4#M!qY1(8/t2$zI#7.iH(2/z1&zg2.jH#B$G$0$P#C(\
3#0.wZ1.gd1(6/1&th9.Xa1.wZ1.jH!jb1#B$G$0$P#C(3!hd1(7/
ShortFLT.Library.sexp._proof_1_2 1 WA&YbA.y1.d2.a2.x1.e3(5/
ShortFLT.Library.sexp._proof_1_3 1 h8&hp1.q1.q2.a3(3/
ShortFLT.Library.shear 26 z9$Yb3$0$_G#A(3/XY1&eZ2.kE;xe1F(2/bP&hZ2#C#5#4.bZ2#2(5/t5!yg2/2&gZ2#C.y\
w1.h~1.ez1!n_1.~m1!~g2(7/2&fZ2#C.yo1.uv1!rw1.~m1!Xh2(6/a7&iZ2.ul2#3.ql2!xm2(4/i2&jZ2#8.wk2#4(3/eE\
$mz6$0.lv2$rA$re8$0.lv2.yz1.yY3(4(4/m2$tA$0$W7(2/n1$dv1$0.vb3.~b3.lv2$tU$Ym1(6/fe1$F$0.~h4.Xg4(3$\
k6$Q,vh4H$F$0,~h4H,NH(3(2$Q,jk4H$F$0,~h4H,_3H(3(2$s5$Zk1$0,vh4H,yh4H,NH,_3H(5$Q,vh4H$F$0,~h4H,NH(\
3(2$ZF$0$v4,oFI&kZ2,~h4I#1#0<1Q(3(4^$Q,jk4H$F$0,~h4H,_3H(3(2$ZF$0$v4,oFI&lZ2,~h4I#1#0<1Q(3(4^(6^/\
aS$rB$0.fg5$Y5.ig5$kd1.N._3!eh5(8/we1&iZ2.ip6#3.ep6!Yq6(4/u1&jZ2#P.oo6#L(3/yD&pZ2.yy6#A.vy6(3/M&o\
Z2.bl5.rg4!lo5.el5.xh4.hl5!xn5.xb5!gp5!ta7(A/mE&qZ2.bl5.rg4!uc7.el5.xh4.hl5!fc7.xb5!zc7(9/2&nZ2.i\
a5.eb5.ie4$c7$0$0$0.je1.fY5$d1$0$0$0.ic2.ib5.be5(6(6!td5.fY5.ib5.kb5!qe5$nn8#K#K$0.qv1#J.oW5#1#0(\
8$c7$0$0$0.je1.zb5$d1$0$0$0.ic2.ib5.be5(6(6$c7$0$0$0.je1.cc5$d1$0$0$0.ic2.ib5.be5(6(6.xb5!sk5$m3$\
0.tq4.tq4.dY5.la5.zY5#0(7$m3$0.tq4.tq4.dY5$M$0$0$0.vH.la5$m3$0.tq4.tq4.dY5.la5.zY5#H(7(6.zY5#0(7!\
rj5!hp7(I/3&mZ2#J.gv4.vZ5.hX5!bZ5.e~4!lp7(7/ZF$hg2.WX8!pY8(2/g3!_b8/o6$Zn1.qe8.se8.ue8.xe8.of8.vh\
8!li8.Zg8(8/u1$Zn1.qe8.se8.ue8.xe8.fg8.zj8!ek8.Zg8(8/v1$xK$d2.ql3#B#B#B.bf3!Zm8$x1$F$d2.xY8#B(3.u\
Y8$dZ7#B#B#8#7(4!~k8(4(8/0$x1._Y8.uY8!qZ8!bm8(4/
ShortFLT.Library.shear._proof_1_2 1 oB&un2.N.Y1.c3.f3(4/
ShortFLT.Library.smGrow 7 fV$tN$0$iI$e1#B!WU$oH#9#1(8/0&lL$G$0$P.jT(3$Y1$V$0$l2$0.uQ(2$m1$0%0$i2$\
0$u2$0.lc1(2(2(3$G$0$t4$0$l5$0$m5$0$d6$0.dT(2(2(2(2.jT(3(4$V$0$l2$0.uQ(2$m1$0%0$i2$0$u2$0.lc1(2(2\
(3.jT(4$p5$0.dT$e1.YU.jT(5&5.jT!fV(2(4.hT!tU(4/3&cV$w1$1$0$x2.oP$1$E$0$0$0,o7H$dF,sHH#E,vHH,_HH#C\
$r8#E$1#E,mIH#B#0(6(6$G$0$P$a1$0$1$0,~7H#A#0(6(3(6^(5!jV(2/~B&lL$G$0$P.eg1(3$Y1$V$0$l2$0.uQ(2$m1$\
0%0$i2$0$u2$0.lc1(2(2(3$G$0$t4$0$l5$0$m5$0$d6$0.dT(2(2(2(2.eg1(3(4$V$0$l2$0.uQ(2$m1$0%0$i2$0$u2$0\
.lc1(2(2(3.eg1(4$p5$0.dT$e1.YU.eg1(5&5.eg1!ih1(2(4.bg1!zg1(4/h1&kh3.Wb1$G$0$P.Yb1(3$w1$1$0$x2.nY1\
$1$E$0$0$0,o7H$dF,nX1H#I,qX1H,vX1H#G$r8#I$1#I,hY1H#F#0(6(6$G$0$P$a1$0$1$0,~7H#E#0(6(3(6^(5!~h1(4/\
0$x1$~1$0.lb1$t2$0$0$0.rb1.Wb1.Yb1(6.Wa1(4$~1$0.lb1.Wb1$E$0$0$0.nc1.Wa1.Yb1(6(4$ip2$0.dT$e1!qd1.W\
a1.Wb1.Yb1!We1(8!wi1(4/bE&lh3.pq1._t1.Wu1!wu1.wp1.vr1.xr1.Wt1#8!hw1$w1$1$0$x2.Yp1$1$E$0$0$0,o7H$d\
F,Yo1H#M,bo1H,go1H#K$r8#M$1#M,yo1H#J#0(6(6$G$0$P$a1$0$1$0,~7H#I#0(6(3(6^(5!uv1!qw1(D/
ShortFLT.Library.smOfGrow 1 m9&vs4#5#3.i5#6(4/
ShortFLT.Library.specSup._proof_1_1 1 _N$j1$tY1#0(1$q4$oW1#0(1$Ys6#3#1$n6#3$h5#3$tC#3#2(2(2(2$sP#\
1$am1#1$Yl1#1#0(2(2(2(4#2$1$V$1,j1N#0$kC#6$e3#6$p7#6$~F#6$tC#6#5(2(2(2(2$hf4#6#4$~F#6$tC#6#5(2(2$\
Zj2#4$ej2#4#3(2(2#2#1(6(3(4$ka5$kC#7$e3#7$p7#7$~F#7$tC#7#6(2(2(2(2$hf4#7#5$~F#7$tC#7#6(2(2$Zj2#5$\
ej2#5#4(2(2#3#2(6(3#1$zs2$1$WP#1$kC#7$e3#7$p7#7$~F#7$tC#7#6(2(2(2(2$hf4#7#5$~F#7$tC#7#6(2(2$Zj2#5\
$ej2#5#4(2(2#3#2(6(3#0(5(3^^^^^^^^/
ShortFLT.Library.splitAll 4 mL$vs2#2#1(2/rw3&dj5#G#E.el4.eh4#1.pd4!Wm4$rt4.sd4.Xk3.yd4.We4.sd4$uy\
1,Xk3H,Xk3H,Xk3H,ly3H,ny3H$Yn1,vy3H#H,zy3H,Xz3H,Zz3H$aY6#H$uG,oY3H$vq1,oY3H,ia3H$xh1,oY3H,ia3H#7#\
0(4(3#7(3$s4$uG,oY3H$vq1,oY3H,ia3H$xh1,oY3H,ia3H#7#0(4(3#7(3(1$uG,oY3H$vq1,oY3H,ia3H$xh1,oY3H,ia3\
H#7#0(4(3#7(3#4$lq4,oY3I$vq1,oY3I,ia3I$xh1,oY3I,ia3I#8#1(4(3,oY3I$uG,oY3J$vq1,oY3J,ia3J$xh1,oY3J,\
ia3J#9#2(4(3#0(3$v6$ss1#b1,g~2K$zi3,lc3K,qc3K#1(3(3(1^^$lr5,oY3I,ia3I$xh1,oY3I,ia3I#8#1(4(3#8#0(6\
(1^$R$uG,oY3H$vq1,oY3H,ia3H$xh1,oY3H,ia3H#7#0(4(3#7(3(1$Yn1,sr4I#S,vr4I,_r4I#C#K$xh1,oY3I,ia3I#8#\
1(4(1(6^(5(6(6^(5!wk4(9/uK&fj5#F#D$bg3#P#F.ZX5.i_4#9$Yg3#P.ZX5(2(6.rY5!qa5$bg3#P#F.ZX5.i_4#9$Yn1$\
kn2#P.dX5.hZ5$xb1.dX5$Wo1#P.ZX5(2(2(4#P#P,dX5H^$nn2#P.dX5.hZ5$xb1.dX5$Wo1#P.ZX5(2(2(4$zm2#P.ZX5(2\
._v4(6(6.sZ5!za5.eY5!Wa5(A/7&ej5#D#B._x4.hz4#0.eq4!_~4.kW5!vW5$rt4._b4.fl3.rl3.lq4._b4$uy1,fl3H,f\
l3H,fl3H,Xq3H,aq3H$Yn1,iq3H#E,lq3H,qq3H,tq3H$aY6#E$uG,sz2H$vq1,sz2H,zq3H$xh1,sz2H,zq3H#4#0(4(3#S(\
3$s4$uG,sz2H$vq1,sz2H,zq3H$xh1,sz2H,zq3H#4#0(4(3#S(3(1$uG,sz2H$vq1,sz2H,zq3H$xh1,sz2H,zq3H#4#0(4(\
3#S(3#7$lq4,sz2I$vq1,sz2I,zq3I$xh1,sz2I,zq3I#5#1(4(3,sz2I$uG,sz2J$vq1,sz2J,zq3J$xh1,sz2J,zq3J#6#2\
(4(3#0(3$v6$ss1#Y1,cw2K$zi3,fw2K,rw2K#1(3(3(1^^$lr5,sz2I,zq3I$xh1,sz2I,zq3I#5#1(4(3#T#0(6(1^$R$uG\
,sz2H$vq1,sz2H,zq3H$xh1,sz2H,zq3H#4#0(4(3#S(3(1$Yn1,fw3H#P,iw3H,nw3H#9#H$xh1,sz2I,zq3I#5#1(4(1(6^\
(5(6(6^(5.rs4!nx4!Yb5(D/
ShortFLT.Library.splitOne 11 qK$~j5#5.k3#2#1#0(5/v8$x1.yS.WT!gT#0(4/0$rv9#6.q4#3#2!kT(5/r1$_j3#8(\
1/fV&de6._u1#D#6.sz1.tw1#0.at1!tt1!c_1.Zq1!tu1(B/om1&fj5#9#7$bg3.iv2#9.vh3.wg3#3$Yg3.iv2.vh3(2(6.\
Yh3!tk3$bg3.iv2#9.vh3.wg3#3$Yn1$kn2.iv2.hj3.wh3$xb1.hj3$Wo1.iv2.vh3(2(2(4.iv2.iv2,hj3H^$nn2.iv2.h\
j3.wh3$xb1.hj3$Wo1.iv2.vh3(2(2(4$zm2.iv2.vh3(2.gz2(6(6.bi3!Wl3.qj3!Zk3(A/2$kw2.vf2.ab3.db3.ci3.pc\
3.pc3!Yl3$_X1.vf2.pc3(2(8/k2$kw2.vf2.xe3.hf3.hi3.qf3.pc3!Wm3!pn3(8/7&ge6#9#7.o~2.ej2.gf3.qf3!pg3.\
gi3.pc3!qn3.db3!bl3.fb3#0(E/0&fe6#9#7.ca3.db3.fb3!Yc3.o~2!yn3(8/1&ee6#9#7.~~2.rz2!bY3.o~2!_n3(7/
ShortFLT.Library.sqN 3 s7&ts6.e5!m6#4(3/0&ss6.l4#4.e5!u5!s7(5/2&rs6.a2.q1!X3#4!v7(5/
ShortFLT.Library.step 9 x9&fb7#D#A#9#B#C#F#E#6#7#8!Z9(B/i2&gb7#A#E#D#C#G#9!pB#B#F#8!hB(B/nA&hb7#E\
#H#B#A#G#9#F#C!bM#D#8!~L(C/0$XY2#H#C.gI#7!wM(5/e2&ib7#E#C#F#B#H#G#9#D#A#8!lO!gO(C/0$XY2#H#B.nI#7!\
aP(5/O$yy1#H#H#7#7(4/_2&jb7#H#G#9#F#B#D#A#E#8#C!XS!gS!ZS(D/0$XY2.fP.wI#G!_P!zS(5/
ShortFLT.Library.step._proof_1_1 1 jL&ln7#9#8#1#7#3#5#2#6#0#4(A/
ShortFLT.Library.step._proof_1_2 1 ZF&qI#8#2#1#7#0#5#6#4#3(9/
ShortFLT.Library.step._proof_1_3 1 tE&_b1#7#1#6#3#4#2#5#0(8/
ShortFLT.Library.step._proof_1_4 1 YP&Yx5#9#4#7#8#1#3#5#2#6#0(A/
ShortFLT.Library.step._proof_1_5 1 fO&kz7#9#3#7#2#8#1#6#5#0#4(A/
ShortFLT.Library.step._proof_1_6 1 tN&zf8#7#1#0#3#5#2#4#6(8/
ShortFLT.Library.triBasis 5 cf5&~p8#1.pZ5#0.aa5!ze5(5/ab1&Wq8.zZ6!dd6.nZ6!fk6(4/jW6&Yq8.pWC.mgC.f\
XC!skC.WYC!oiC.YYC.dcC!YfC!_cC(A/0&Xq8.WYC._ZC.nWC#4.pWC.fXC!vkC(7/hz1&Zq8$a1$2$1$2$_C$2$1$mD$2$k\
D$2$_j1$2$_1$2$c8$2$xD(2(2(2(2(2(3$w2$2$jB$2$Z8$2$a8$2$r9$2$q9$2$rh1$2.oK(2(2(2(2(2(2.tK(3.kyD(6$\
hY2.isB.ZYE.bYE$2$xD$Wo8.isB.tXE.tXE.isB$2$q2.cxE.axE.gxE.nxE.pxE.qXE(6.mYE.iyD(8(6(2/
ShortFLT.Library.triDet 1 jc2&mY1._Z2.sZ2#0.gb2.pZ2!cc2!zb2(7/
ShortFLT.Library.vc 1 ct2$onB#5#4#3#2#1#0(6/
ShortFLT.Library.wfPoly 2 _Y1$ad3#D.xW1.XV!zY1(4/m1!ka1/
Sigma.eta 1 Y2$onA#2#1$mY4#2#1$Zx2#2.G#0(3$Zi3#2.G#0(3(4#0$xA#2$Zx2#2#1#0(3(2$sz7#1$Zx2#2#1$mY4#2\
#1$Zx2#2.G#0(3$Zi3#2.G#0(3(4(3(1$Zi3#2#1$mY4#2#1$Zx2#2.G#0(3$Zi3#2.G#0(3(4(3(2(6/
Sigma.ext 1 hH$k2,d6C$Q$uG#9#6#3(3$ut3,r8F#5#8#3(1#2(4(2$unA#9#8#6#5#3#2(6$Y1$Q$uG#9#6#3(3$ut3,r8\
F#5#8#3(1#2(4(2$uG#9#6#3(3$xe1$ut3,r8F#5#8#3(1#2(4$uG#9#6#3(3#0(3#1(4(4/
Sigma.mk.inj_iff 1 l2$i3.Q.f1!d2(3/
SignType.instCommGroupWithZero._proof_2 1 t2!s2/
SignType.instCommGroupWithZero._proof_7 1 t2!n1/
SignType.instHasDistribNeg._proof_2 1 t1!k1/
SignType.instHasDistribNeg._proof_3 1 t1!i1/
Span.finsupp_linearCombination_repr 1 lC.i9/
Specializes.map_of_continuousWithinAt 3 Z6!Y6/v1$x1.W7.k7!v7#2(4/Z1$Y1.l1.f2!X3!W9(4/
Specializes.not_disjoint 2 Y4$kA.W2!z3(2/0$x8.n2.X4!j2(3/
Squarefree.dvd_of_squarefree_of_mul_dvd_mul_right 4 m5$ec6#9.j3#0#4(4/aG#1/b5!wQ/t2!jT/
Squarefree.isRadical 1 ~4&eG/
StarConvex.affine_preimage 1 hI$Y1.rD.WE!uE!gI(4/
StarOrderedRing.nonneg_iff 1 d9$i3.o1.x3!~8(3/
StarOrderedRing.toIsOrderedRing 2 u7$YtC#9#9#4#2#1.W4.Z4.Z4.f4$wd8#9#9.W4.Z4.Z4.f4.y4$Yb6#9#9.z3#\
7#6#5.v4#6#7#5.h5!x5$na3#9#9#8.z3$rW2#9#8(2(5$yk4#9#9#8.z3$rW2#9#8(2(5(E(8#0#3(C/X1$ZtC#9#9#2#1#4\
.W4.Z4.Z4.f4$yd8#9#9.W4.Z4.Z4.f4.f4$Yb6#9#9.z3#7#6#5.v4#6#7#5.h5!x5$na3#9#9#8.z3$rW2#9#8(2(5$yk4#\
9#9#8.z3$rW2#9#8(2(5(E(8#0#3(C/
Std.LawfulBEqCmp.equivBEq 1 k4$uw5#9#8#7#6#1#0(6/
Std.LawfulBEqCmp.lawfulBEq 1 c4$uw5#9#8#7#6#1#0(6/
Std.LawfulBEqCmp.lawfulEqCmp 1 h3$r3.x1!Z3(2/
Std.LawfulLTCmp.eq_compareOfLessAndEq 1 o9#0/
Std.TransOrd.compareOfLessAndEq_of_lt_trans_of_lt_iff 6 k6$bZ1$os1$y1$ym2.X4.r3$_v2.p5(7/P$bZ1$os\
1$y1$ym2.e4.h4$zv2$xm2(7/s8$bZ1$os1$y1$ym2.dB.tB$_v2.pF(7/E$bZ1$os1$y1$ym2.fB.xB$zv2$xm2(7/g5$bZ1\
$os1$y1$ym2.vG.kH$_v2.jL(7/E$bZ1$os1$y1$ym2.yG.tB$zv2$xm2(7/
Std.instTrichotomousOfTotal 1 n2$am3.a1.X1#0#1$kwC#6#5#4#2#3(5(5/
Std.lt_of_le_of_lt 1 r4$yE.t3.v3.g4!q4(4/
Std.lt_of_lt_of_le 1 p4$yE.r3.t3.e4!o4(4/
StieltjesFunction.borel_le_measurable 2 ~7$XjB.~1#5.k2.z7(4/N$p4.g5$coA#6#5#4#3#0(5(2/
StieltjesFunction.length_Ioc 5 yE&rt1.cB.eB!xE(3/i6&rZ2.jJ.eJ!dL.cJ(4/2!gL/0$Ya5.qJ.gJ.lJ!gK!iL(5\
/5$aX2.l9.o9!oL(3/
StieltjesFunction.length_empty 4 _2!r2/vB$kA.ZE!pE(2/Q$mhB#4.c1(2/r1$yXC$d2.k8.mC(3/
StieltjesFunction.length_mono 1 jA$wh3#9#5#4.Y5#3(5/
StieltjesFunction.length_subadditive_Icc_Ioo 10 lG&rt1.eC._9!kG(3/0$jZ7.wD!lG(2/f5!vL/ZO!uj1/6#2/\
3;dk1F/8$yL$d2.nV.uV.wS.el1!jW1!nk1.jV(8/_3!jo1/WC!f_1/s4$WM.t_1.wW2.W~1!wY2$pZ7$1.__1.~x1(3(5/
StieltjesFunction.measurableSet_Ioi 6 sL$rfB#9#8#7#6.gB(5/u3$sh3#9.rJ.wM.gA#0(5/C$wh3#9.rJ.wM.gA#\
0(5/xF&X6._b1.eT!rf1(3/L&X6.gT._b1!hg1(3/q2$ppC#B.gF#3.rV$igC#B#A#3#4#7#0(6(5/
StieltjesFunction.measure_Icc 7 iI$jw3#D#7.sB.bE.hE#0;dIE(7/X6$pY5#G$0#F$gg2.q5$mR.iN;cOE#2#1#0(B\
/L.rF/U&X6.tI.iC!WQ(3/P!qQ/b2$zfA#C.o4#2#1#0(5/t1$rw1$0$W5$hE!aM.e5.WU.t5(7/
StieltjesFunction.measure_Ico 7 x8$k2.a8.j8!r8#0(4/n2$rw1$0$W5$hE!eB.r5.WA.t5(7/sD$jw3#D#7.uI.~K.\
bL#0;~OE(7/m4$pY5#G$0#F$gg2.j5$mR.rS;jTE#2#1#0(B/L.oM/b1&X6.eP.pJ!kV(3/O!XW1/
StieltjesFunction.measure_Iic 2 c9$h7.t5.f8.u6!~8(4/cE$p4.zL!bN(2/
StieltjesFunction.measure_Ioo 6 x8$k2.a8.j8!r8#0(4/n2$rw1$0$W5$hE!eB.r5.WA.t5(7/nC.vN/Y7&X6.~M.mL\
!~U(3/x4$ta8#H.oY1#F#B!ZZ1$adC#H#F$dwA#H#F!sZ1(3#6(4(6/4$jw3#F#9.dM.sM.cW1#2;_Z1E(7/
StieltjesFunction.measure_singleton 9 YD&Zx5.uA.nA#0(3/eA$k2.bI$F$d2.ZI.vD(3$~c6$d2$WW1$ed2.ZI(4!\
rM(4/3$_y2$d2$WW1$ed2.hA!kN(5/WK$p4.xf1.oX1(2/7$tw5#N#N#O$b3#P,~f1I#1#0(4^^$nz4#N#M(2(3/d3$WD$1$t\
9$1$YD(2(2/x7$ip1$1$W4$1$dg1$1$nS$1$nK$1$~K$1$g5(2(2(2(2(2$og1(3/r3$jW1$d2.av1.mv1.yu1!gw1!nw1(6/\
_6$lY3$0$1.n4$dn2!XX2.hx1._~1.bX2.zR#0(A/
StieltjesFunction.outer_Ioc 12 XB$o~5$0$W5$hE!iA.t7.v7(6/WC$p4.sM$Xq4%2!rI(2(2/vB$c6$V$d2.vG$uX3.\
qG(1.dY1(4.oX1$mx5.qG#6(2#5(4/1&iW9.xR!zY1.tR(3/rM!pv1/3!qv1/dD$p4.sa2!yc2(2/lZ1$hq5#S.de3.xd3.ab\
3#H(5/rA$rE$d2$fH.dj3._i3.gi3.gi3!Xr3$_6$d2.gi3(2(8/Q$yL$d2.zi3.gi3$fH.f4!ym3!Ws3.ei3(8/2$~T$d2._\
i3.hi3$fH.f4!Xn3!Xs3.gi3(8/o2!ku3/
StieltjesFunction.outer_trim 13 fL$yL$d2.WK.aK$fH.jL!vK!eL.xJ(8/wR!Zn1/3!an1/hD!p_1/H$~T$d2.tz1.g\
z1$fH.jL!~K!Z~1.xy1(8/0$WM.uv1.vz1.iz1!q_1!c~1(5/r2$_lA#S.Yv1(2/H!XY2/Q!zY2/R!xZ2/c1!ab2/L$vY7.xy\
1(1/x1#0/
StrictMono.id_le 2 m6#3/q5$Y1.g2.p2!h3!aC(4/
StrictMono.induced_topology_eq_preorder 2 u9$gd6#C#A.e8#3#0(5/Y8$gd6#C#A#3.e8#0(5/
StrictMonoOn.Iic_union_Ici 1 d6$x1.s2.j2!o3!c6(4/
StrongNormalizationMonoid._proof_1 3 WA#0/O$kf6#7.r4.e5#2#0$f_A#7.s4#2#1(4(6/0#4#2.e5!WA!vA(4/
SubMulAction.isScalarTower' 1 _8$x1$td1#F$hu5#F.u6.s7(3$hu5#F.u6.j8(3(3$td1.v6.s7.j8(3$bu5#F.u6.s\
7.j8(4!z8(4/
Subalgebra.add_mem 1 s3$ei3#9#8#7#6#5(5/
Subalgebra.algebra'._proof_1 1 hC$Ys5#A#9#8#7#6#5.o4$zr9.X2#9.m4.h2!WC#5(6.l8(9/
Subalgebra.coe_eq_zero 1 x2$ei3#6#5#4#3#2(5/
Subalgebra.coe_iSup_of_directed 2 ~F!qF/o4!fK/
Subalgebra.coe_one 1 e3$huA#4.X2.o2.e2!c3(5/
Subalgebra.copy 2 r3$btA#7.s2$cuA#7.j2$ut5#7.j2$as5#8#7#6#5#4#3(6#2#1(5(3(3/K$euA#7.j2$ut5#7.j2$a\
s5#8#7#6#5#4#3(6#2#1(5(3/
Subalgebra.fg_of_fg_map 2 mO$x1.fJ.oH!ZK!lO(4/J#0/
Subalgebra.fg_of_submodule_fg 3 kK$Y1.XI.nJ!YK!jK(4/1$jwC.x7.hD.yG.YC!lK(5/1$ipA#7#6#5#4#3.pA.jB!\
nK(8/
Subalgebra.instIsScalarTowerSubtypeMem 1 j5$ei3#9#8#7#6#5(5/
Subalgebra.instUnique._proof_4 1 q7$k2.e4.q5!_5$kkA#4#4.n5#1(4(4/
Subalgebra.isAlgebraic_iff 5 j8$diB#5.g2#3.p2.~2(5/eK!rS/n5$fpA#8.iD#7.g7.pK.kI.j7#4(8/7!jY1/r3$W\
U.sB.dE.s9!bc1(4/
Subalgebra.isIdempotentElem_toSubmodule 2 j8$toA#5#4#3#2#1.W5#0!c8(8/y9$vt5.WA#6.hH.~G!cI#2(6/
Subalgebra.map._proof_2 1 o7$hi3#C#B#A#9#8#7#6#5(8/
Subalgebra.map_injective 1 f9$wr5#C#B#9#8#7#2#1!d9(8/
Subalgebra.mul_toSubmodule 3 gP$wt5.oG#A.hO.~N!cP#5(6/R$wt5.oG#A.hO.~N!cP#6(6/a7$soA#9#8#7._9#5#3\
#0(7/
Subalgebra.range_val 1 h7$wr5#5#4#3#2#1.r2#0!f7(8/
Subalgebra.toIntermediateField'._proof_1 3 XJ$di3#A#9.z8.a9#6(5/oC$x1$kr3.WR.fT.rT(3.tT!mV#0(4/4$\
pY6#B$tO#B$gO#B$qP#B.bE(2(2(2#5.~K!tV(5/
Subalgebra.toSubmodule._proof_1 1 k8$k2$H#7,q4E,s4E,c5E.~7(5$H#7.n5$b1.n5#7.v5(3#3.~7(5$XeB.n5#7.\
v5#3.~7(5$Ys5#8#7#6#5#4#3#1#0#2(9(4/
Subalgebra.toSubmodule._proof_3 1 yd1$XXC.m1.z1.dc1.bc1(4/
Subalgebra.zero_mem 1 i2$ei3#5#4#3#2#1(5/
SubalgebraClass.toAlgebra._proof_1 2 p7$pn5#8#7.g2.j2._2(5/8!p7/
SubalgebraClass.toAlgebra._proof_10 1 u4$fm1#9#B.q2#5#4(5/
SubalgebraClass.toAlgebra._proof_13 1 g2$fm1#9#B.~1#5#4(5/
SubalgebraClass.toAlgebra._proof_14 1 _4$fm1#9#B.q2#5#4(5/
SubalgebraClass.toAlgebra._proof_15 5 a7$fm1#A#C.t5#6#5(5/q2$es5#B#A#9#8#7#6#5#4#3#2(A/g4$bs5#D#C\
#B#A#9#8#7#6#5#4#1#0(C/Y2$cs5#B#A#9#8#7#6#5#4#3#2(A/Y2$ds5#D#C#B#A#9#8#7#6#5#4#1#0(C/
SubalgebraClass.toAlgebra._proof_16 5 ZA$fm1#A#C.u8#6#5(5/k2$es5#B#A#9#8#7#6#5#4#3#2(A/g4$bs5#D#C\
#B#A#9#8#7#6#5#4#1#0(C/x1$cs5#B#A#9#8#7#6#5#4#3#2(A/Y2$ds5#D#C#B#A#9#8#7#6#5#4#1#0(C/
SubalgebraClass.toAlgebra._proof_2 2 Y8$rsB#A#9#8#7#6#1#0(7/8!Y8/
SubalgebraClass.toAlgebra._proof_3 2 s7$oW6#8#7#6#5#4(5/8!s7/
SubalgebraClass.toAlgebra._proof_4 2 g8$baA#A#9.i2.l2.W3#1#0(7/8!g8/
SubalgebraClass.toAlgebra._proof_6 1 f2$fm1#8#A._1#4#3(5/
SubalgebraClass.toAlgebra._proof_9 1 g2$fm1#9#B.~1#5#4(5/
SubalgebraClass.toNormedAlgebra._proof_2 1 ~4$rd5#8#7#6.Z2.Z4#1._4(7/
Subfield.closure_induction 2 vT$ltA#B._5.r6.Z6!k7(5/mH$jpA#F#E.lI#3#1(5/
SubfieldClass.toDivisionRing._proof_1 1 w4$bV#5#3.W3#2!d3(5/
SubfieldClass.toDivisionRing._proof_10 1 v5$bV#5#3.t2#2!_2(5/
SubfieldClass.toDivisionRing._proof_11 1 v5$bV#5#3.t2#2!_2(5/
SubfieldClass.toDivisionRing._proof_2 1 w4$bV#5#3.W3#2!d3(5/
SubfieldClass.toDivisionRing._proof_3 1 w4$bV#5#3.W3#2!d3(5/
SubfieldClass.toDivisionRing._proof_4 1 w4$bV#5#3.W3#2!d3(5/
SubfieldClass.toDivisionRing._proof_5 1 w4$bV#5#3.W3#2!d3(5/
SubfieldClass.toDivisionRing._proof_6 1 w4$bV#5#3.W3#2!d3(5/
SubfieldClass.toDivisionRing._proof_7 1 w4$bV#5#3.W3#2!d3(5/
SubfieldClass.toDivisionRing._proof_8 1 p4$bV#5#3.v2#2!W3(5/
SubfieldClass.toDivisionRing._proof_9 1 p4$bV#5#3.v2#2!W3(5/
SubfieldClass.toField._proof_1 1 i6$bV#4#5.g3#2!n3(5/
SubfieldClass.toField._proof_10 1 i6$bV#4#5.g3#2!n3(5/
SubfieldClass.toField._proof_11 1 i6$bV#4#5.g3#2!n3(5/
SubfieldClass.toField._proof_2 1 i6$bV#4#5.g3#2!n3(5/
SubfieldClass.toField._proof_3 1 i6$bV#4#5.g3#2!n3(5/
SubfieldClass.toField._proof_4 1 i6$bV#4#5.g3#2!n3(5/
SubfieldClass.toField._proof_5 1 ZP$kpA#4.h2#5#2#1#0(6/
SubfieldClass.toField._proof_6 1 i6$bV#4#5.g3#2!n3(5/
SubfieldClass.toField._proof_7 1 i6$bV#4#5.g3#2!n3(5/
SubfieldClass.toField._proof_8 1 i6$bV#4#5.g3#2!n3(5/
SubfieldClass.toField._proof_9 1 i6$bV#4#5.g3#2!n3(5/
Subgroup.card_eq_iff_eq_top 1 c5;Y5F/
Subgroup.closure_induction 3 XJ$opA#H#G.yF#7#6#3#1(7/f2$gs5#9#8.y7(3/y2$mpA#D#C.XB#3#1(5/
Subgroup.closure_toSubmonoid 3 X6$WtA#6.b4.Y5#1$ukA#6#1#4.X5#0(5(5/oB$x1._D.vD!vE!pH(4/f3$eY4#2#0\
.~1.dJ$ppA#2#1#0(3$npA#2#1#0(3(6/
Subgroup.copy._proof_1 2 u3!m3/c1!y4/
Subgroup.copy._proof_3 1 k3$xsA#4.W3.b3#1#0(5/
Subgroup.eq_top_of_card_eq 1 W4$nQ.i2!~3(2/
Subgroup.eq_top_of_le_card 1 e4&~E.s2,m3E#0.x3!c4(5/
Subgroup.instBot._proof_1 4 o6!n6/0!o6/P!i7/0!j7/
Subgroup.instInfSet._proof_1 1 Y6!i5/
Subgroup.instTop._proof_1 1 d2$j1$nc1#0(1#1$H#2$I#2(1$q1#2(1$qtA#2$eL#2$dA#2$XB#2$cR#2$oc1#2#1(2(\
2(2(2(2$ctA#2$XB#2$cR#2$oc1#2#1(2(2(2$pI$bd1#2$XB#2$cR#2$oc1#2#1(2(2(2(2$_sA#2$XB#2$cR#2$oc1#2#1(\
2(2(2(2(2(3(3#0(5$dp6$uC#3(1$cc1#3#2(2#1#0(4^^^^/
Subgroup.inv_subset_closure 2 ~4$x1.k3.b2!W4!_4(4/0!~4/
Subgroup.leftCosetEquivSubgroup._proof_4 1 hH$hY4#4.X3,hAF,XCF#0(1(1#0$ZlC#4#3#1$xB#4,d6E#0(3(4(5/
Subgroup.leftCosetEquivSubgroup._proof_5 1 lC!cC/
Subgroup.leftCosetEquivSubgroup._proof_6 1 oB!fB/
Subgroup.leftCosetEquivSubgroup._proof_8 1 uF$x1$K#4$xB#4.m1,t7F,qAF#0(1(1(3$xB#4.m1#0(3(3$K.n1,t\
7F,qAF#0(1(1#0(3$xg2#4.m1,t7F,qAF#0(1(1#0(4$jcC#4#3#1$xB#4.m1#0(3(4(4/
Submodule.HasOrthogonalProjection.ofCompleteSpace 16 WL&he6.yK#5#0(3/wA&bn3/1$tN$0$iI$e1.YS!qS$oH\
!xV#0(8/Yd1&ie6$nu2#M.na2$pc1#M#M#M.yY2#G#7(6(3.zb2.ja2#3.ac2!zc2(6/g5&cn3/W8,zx4D/2&ke6.qp2#0.bi\
1!iq2(4/m6&le6#G#E.ht2.ws2._s2!gv2.qr2!~w2(8/_2&me6$W9#H.ti1.fy2(3.ca1.qy2!vz2$W9#H.ti1.my2(3.ty2\
!zz2.oy2!dz2(9/nB&pe6.sb3.Xa3!oc3.~d1.WW3.r_2!kf3.xY3.m_2!jZ3!pa3(B/1&oe6.m_2.~d1.WW3.r_2!nf3(5/o\
o1&ne6.~d1;zx4F.r_2!mg3.m_2!rf3(6/6&je6.bj2.ij2!ak2.aS!iy4(5/l9&sB/K&cn3/t3$WD$1$t9$1$YD(2(2/
Submodule.IsCompl.isTopCompl_iff_projectionOnto 2 _E$uwB.eC#6#6.jC.v6#5#5(7/7$i5.t2.y7.w6!oB!bF(5/
Submodule.IsPrincipal.eq_bot_iff_generator_eq_zero 1 v5$fq4.c1#1.a3.n1$vd1.c1.a3#1!p5(4(5/
Submodule.IsPrincipal.fg 1 W5!t4/
Submodule.IsPrincipal.mem_iff_eq_smul_generator 1 f5$mY6#7#1.r3(3/
Submodule.IsPrincipal.mem_iff_generator_dvd 1 X8$Y1.o6$r1.X6.m6(2$pH.m6.X6(2$x1$F$S.X6.m6(3$r1.X6\
.m6(2$eV.X6.m6(2!x7(4(4/
Submodule.Quotient.addMonoid._aux_1 1 t4$vs1#B#9.c4(3/
Submodule.Quotient.addMonoid._proof_3 1 _1$vs1#4#2.j1(3/
Submodule.Quotient.addMonoid._proof_4 1 _1$vs1#4#2.j1(3/
Submodule.Quotient.addMonoid._proof_5 1 _1$vs1#4#2.j1(3/
Submodule.Quotient.addMonoid._proof_6 1 _1$vs1#4#2.j1(3/
Submodule.Quotient.addMonoid._proof_7 1 _1$vs1#4#2.j1(3/
Submodule.Quotient.instSMul'._proof_1 3 bE$gg4#C#8#D.m9#7.XE#6#5#3#2(A/G$gg4#C#8#D.m9#7.XE#6#5#3#\
1(A/Z1!vF/
Submodule.Quotient.nontrivial_iff 1 r4$i3.Z2.d3!j4(3/
Submodule.add._proof_1 1 g4$vl6#6.u1.o2.W2!c3#2#1#0(8/
Submodule.bot_eq_top_of_rank_eq_zero 1 q3!p3/
Submodule.bot_smul 2 sI$k2$H#9.p9.y9$YH.p9$cqA#E#9#D#8#7(5(2.aG(5$K#9.aG.jG(3$YaB#E#9#D#8#7.aG(6!\
~H(4/D$wW6.a5.l5.b7.v6!ZJ(5/
Submodule.cardQuot_eq_one_iff 1 ZB$esA#5#4#3#2#1#0(6/
Submodule.codisjoint_iff_exists_add_eq 1 q9$obB#6#5#4#3#2.k4(6/
Submodule.coe_eq_univ 1 i5!f4/
Submodule.coe_eq_zero 1 y2$bu5#5.i2#0.x2(4/
Submodule.coe_iInf 3 j9$fhA.O#5#1.q1.e1(5/8!j9/0!s9/
Submodule.comap 1 g7$_p6#B.l4$pp6#B#A.l4$to3#A$hc2#A#6(2(2.e5.t5$crA#D#C#B#A#9#8#7#6#5#4#3(B#2$oi\
3#C#A#8#6#4#1(6(9(3/
Submodule.comap._proof_1 2 mE$hy8.o4#F#E.hA#D#C.W7.p9.X5!iE#4#2#1(D/8!nE/
Submodule.comap_liftQ 1 lT$Y1.oM.jN!lO!kT(4/
Submodule.copy._proof_1 1 y4$nj4#6.d2$hsA#7#6#5#4#3#2(6#1#0(5/
Submodule.copy._proof_2 2 ~7!t7/8!b8/
Submodule.disjoint_span_singleton 3 mG$wj3.k9.y4,WEF(3/q9$xrA#7#G#F#6.jL.mL#C#5#4#3#B#2#1#0(E/z1#\
0/
Submodule.disjoint_span_singleton' 2 Z7!~6/8$i3.n3.a4!a7(3/
Submodule.disjoint_span_singleton'' 2 XB$ZlB.j1.q1.x1#1.j2(5/n6$i3.k7.g7!hH(3/
Submodule.eq_factor_of_eq_factor_succ 5 iK&ip1.zJ#0#3#4#1(5/cC.bX1/D&jp1.iU#8!pW1#6(4/r5!lc1/c1&k\
p1.zJ#6#0#3#4#1(6/
Submodule.eq_starProjection_of_mem_of_inner_eq_zero 4 jF$csA#A#9.XA.l4.z4#5.r9#2$asA#A#9#8#7#6#5#\
4#3(8#1(A/qA&tZ2#B#9.ZI!hO.cI!rN.cH!vJ(8/i1!kR/W1!lS/
Submodule.eq_top_of_finrank_eq 4 _c1&mh3.ec1.va1#6.qU.YV!XZ1!ma1.mU!sb1(9/xO#0/n2$vd1.wV.kW2#9!bY\
2(4/8!qY2/
Submodule.eq_top_of_nonempty_interior' 4 gR$x1.pQ.sQ!cR#2(4/ZI!jj1/t3$x1.nm1.hk1!Yn1#1(4/0!cn1/
Submodule.exists_mem_ne_zero_of_ne_bot 1 Z8!f5/
Submodule.factor_comp 1 wE$lr1.iA#9.YB.lB.kD.bE!tE#0(8/
Submodule.factor_comp_mk 2 lF!eF/0!lF/
Submodule.fg_bot 1 s4!l4/
Submodule.fg_iff_compact 5 gE!fE/f7$sB.r2.tI#3!jL(4/a5!uQ/pN!io1/X7!kv1/
Submodule.fg_iff_exists_fin_generating_family 1 XJ$i5.V._2.Z2!p4!WJ(5/
Submodule.fg_iff_exists_fin_linearMap 1 wW1$xc7.bK.jQ#3,ePF(4/
Submodule.fg_of_fg_map_injective 3 uR$Wi8#H#C#G#B#F#A#E#9#D#8#7#6#5#3(E/1$x1.uM.ZL!oN!vR(4/J#0/
Submodule.fg_of_fg_map_of_fg_inf_ker 1 dj2$zh4#G.Yj2(2/
Submodule.fg_pi 3 iJ$ZsA#B#B.j5.o5#A.n1.d1#A.h7.y5.Z6.C!rD.s8(E/v3!zM/p2$c6$vpA#9.n1#8.U.J.C(6$df\
7.p4.aO(2$_hB#9.n1#8.U.J.C(6.N(4/
Submodule.finiteQuotientOfFreeOfRankEq 1 u6$ws5$2$lH(2/
Submodule.finrank_eq_rank 1 y7!r7/
Submodule.finrank_eq_zero 2 uC$Y1.vA$r1.uA.d5(2$pH.d5.uA(2!nC(4/0!uC/
Submodule.finrank_lt 2 hD$Y1.oC.lC!cD#0(4/3&Zm4.t5.b4.g4!x8!iD(5/
Submodule.finrank_quotient_add_finrank 1 y6!x6/
Submodule.gc_map_comap 1 e6$jrA#E#D#C#B#A#9#8#7#6#5#4#3#2#1#0(F/
Submodule.gciMapComap._proof_3 1 nG!mG/
Submodule.giMapComap._proof_2 1 pH$nrA#J#I#H#G#F#E#D#C#B#A#9#8#7.kB#2$k2$nb3#H,hEF,sEF.kB#2(5.dH$\
mrA#J#I#H#G#F#E#D#C#B#A#9#2#7#5(E#0(4(G/
Submodule.inf_orthogonal_eq_bot 2 t5!s5/b7$neB#6#5.g6.l6.y6#1.t7#0(8/
Submodule.inner_left_of_mem_orthogonal 1 b8$Y1.s6.x6!r7!a8(4/
Submodule.instBot._proof_1 1 _8$r3.s5!s8(2/
Submodule.instDiv._proof_1 1 h9$kR#A.h5#5#4#1(5/
Submodule.instInfSet._proof_2 5 p9!l8/d2!dB/b5#3#1#0(2/C#2#1#0(2/1!lH/
Submodule.instInfSet._proof_3 1 i7!h7/
Submodule.instInfSet._proof_5 3 _9!w8/Z6#2#1#0(2/1!ZG/
Submodule.instMin._proof_1 4 z7!Y7/p1!_8/a2!rB/H!dC/
Submodule.instMin._proof_2 2 X5!W5/B!i5/
Submodule.isComplEquivProj._proof_5 1 fI!WI/
Submodule.isIdempotentElemEquiv._proof_1 1 vF$x1$K#5$xB#5.Y5$b4,z6F#5,w7F,d8F,nAF$xB#5.Y5#0(3(6(3\
$xB#5.Y5#0(3(3$K.Z5$b4,z6F#5,w7F,d8F,nAF$xB#5.Y5#0(3(6#0(3$xg2#5.Y5$b4,z6F#5,w7F,d8F,nAF$xB#5.Y5#\
0(3(6#0(4$wY4#7#6#5#4#3#2#1$xB#5.Y5#0(3$gm1#5.Y5#0(3(9(4/
Submodule.isIdempotentElemEquiv._proof_6 1 zZ1$x1$K#6$xB#6.w7$b4.u8#6.r9.YA,nW1F.eA(6(3.eA(3$K.x7\
$b4.u8#6.r9.YA,nW1F.eA(6#0(3$xg2#6.w7$b4.u8#6.r9.YA,nW1F.eA(6#0(4$wY4#8#7#6#5#4#3#1.eA$gm1#6.w7#0\
(3(9(4/
Submodule.isIdempotentElemEquiv._proof_7 1 fO$x1$K#6$xB#6.m6$b4.a9#6.XA.jA,bJF.oA(6(3.oA(3$K.n6$b\
4.a9#6.XA.jA,bJF.oA(6#0(3$xg2#6.m6$b4.a9#6.XA.jA,bJF.oA(6#0(4$wY4#8#7#6#5#4#3#1.oA$gm1#6.m6#0(3(9\
(4/
Submodule.isTopCompl_orthogonal 2 u7$yY4#6#6#5#5.g4.g4.t4.t4.m3.m3.o4(B/o6&sP.WC.j9!hC(3/
Submodule.ker_liftQ_eq_bot 1 rG!kG/
Submodule.ker_mkQ 1 p9$i3.h5.k5!h9(3/
Submodule.le_comap_single_pi 3 e7!d7/p3!xA/ZD#0/
Submodule.le_div_iff_mul_le 1 tD$Y1.g8$r1.s4.e8(2$pH.e8.s4(2!mD(4/
Submodule.le_one_toAddSubmonoid 1 kG!dG/
Submodule.liftQ._proof_1 1 q7$vs1#F#D.p6(3/
Submodule.liftQ._proof_2 1 w1$vs1#4#2.v1(3/
Submodule.liftQ._proof_3 1 x5$vs1#C#A.y4(3/
Submodule.lt_sup_iff_notMem 1 m5$i3.s2.f3!e5(3/
Submodule.map._proof_1 1 dV$v_4#M#L#K#J#I#H#G#F#E#D#C#A#1#5(E/
Submodule.map._proof_2 1 v4$hh8#A#9#8#7#6#5#4#3#2#1#0(B/
Submodule.map_comap_eq_self 1 n8$nZC.n3.h7.f5#1#0(5/
Submodule.map_subtype_top 1 z5!q5/
Submodule.map₂_span_span 15 ZN!YN/oJ$zY4#F#F#D#C.e6.e6#9#8#6#5.k6(B/P$c6$nb3#C$kj4#C.sd1(2$WnA$kj\
4#C.sd1(2#C$vp6#C.sd1(2(3$XZ4#F#C.e6#8#5.lc1(6.bd1(5.cd1$prA#F#C.e6#8#5.lc1.bd1(7$qp6#D#C.Wd1.sd1\
.r6.b7!sg1.cA$XZ4#F#C.e6#8#5.lc1(6(9(4/pK$s_4#J#H#G.vD#D#C#A#9.jT#3#2(B/u5$_qA#F#F#E.r6.e6.e6#A.x\
7#7.W9.k6(B/5$gX3.r6#D.u6.b7.cY2.dZ2!Wc2#1(8/h7$gX3.uP#J.xP.dQ.eg2.~h2!ij2#1(8/i6#3#1#0(2/I#2#1#0\
(2/~4$ci8#J#I.cE.vD#E.gF#B.lG#8#5#4(B/2$gX3.cE#H.fE.rE.hs2.Xu2!lv2#1(8/F#2#1#0(2/h3$_gB#C#B#A.gA#\
1#0.Yx2(7/0!kz2/j1$ud1.m4.kA.t5$WsA#D#A.j4#6#3.t5.jA!x_2!jw2(9(4/
Submodule.mem_iInf 2 Z7!y6/1!a7/
Submodule.mem_iSup_of_directed 2 t8!m8/1!u8/
Submodule.mem_orthogonal_singleton_iff_inner_left 1 m7!f7/
Submodule.mem_orthogonal_singleton_iff_inner_right 2 vC!uC/k8&nh3#B#9.qG.~J.YK!kK!uK(7/
Submodule.mem_right_iff_eq_zero_of_disjoint 1 m8$x1$f9#8.v4$rvA#8.t4.y5(3(3.z5$avA#8.t4#1.y5(4!l8\
(4/
Submodule.mem_sSup_of_directed 2 YD!XD/C$i3.x3._4!dD(3/
Submodule.mem_span_insert 1 gE$ql3#8#4.Z5(3/
Submodule.mem_span_insert' 2 gA$teB#7#6.Z1.c1#3#2#0#1(8/kU$te1#9.zB._c1.zd1.uc1.uc1!se1$vP#9.uc1(\
2(8/
Submodule.mem_span_singleton 4 oF!fF/r4!WK/lK!me1/s6$sq6#E#D.k8.bk1#6#2#8(7/
Submodule.mem_sup 4 pE!gE/_1!iG/_5$Y1.xK.wK$cJ.eK.wK$Wt5#8#7#6#5#4#1(6(3!aM(4/wl1$v~5#V.~s1#I#8#E\
#4(6/
Submodule.mem_sup' 2 zB!yB/w1!tD/
Submodule.mkQ_map_self 1 XA$nc4.e2.W4.j4.e3!WA(5/
Submodule.mul_eq_bot 1 yG$Ze9#D$gX7#D$daC#D#C(2(2.WC#9#2#4!xG(7/
Submodule.mul_one 2 gB!bB/f7!hI/
Submodule.mul_one_div_le_one 2 k9!j9/g5!uE/
Submodule.natAbs_det_equiv 1 xC$ws5$2$lH(2/
Submodule.ne_bot_iff 2 j6$db4.a2._2(2/B$i3.g1.Y3!n6(3/
Submodule.norm_projection_orthogonal_le 5 vJ$rtC$0$iI$4!yI.ZI#1!gJ$ln3#4#3#2(3#0(9/fG&lz7.g7.iM.k\
L!Ya1(4/X1$hX1$0$x2$v4$wT(4/E!bb1/T&~2.q5.fK!aF.o5!nc1(5/
Submodule.normedSpace._proof_1 1 a6$rd5#A#6#8#5#4#1.Z6(7/
Submodule.one_eq_range 1 f8!d8/
Submodule.one_le 1 u5$i3.Z2.b3!m5(3/
Submodule.one_le_finrank_iff 1 t9!m9/
Submodule.orthogonal._proof_1 1 qF&ws4#B#9.n9!uD.l9!ZD.z8!tB(8/
Submodule.orthogonal._proof_2 2 pC&uY5#A#8.Z8!pB#4(5/0&tY5#A#8.m7#4.Z8!qA!pC(7/
Submodule.orthogonalProjectionOnto_eq_zero_iff 2 wJ!vJ/a1$Wt5#8#7.z2.Y3.l3#3(6/
Submodule.orthogonal_disjoint 1 t6$k2.c4.a5!j5!j6(4/
Submodule.orthogonal_eq_bot_iff 1 iF!bF/
Submodule.pow_one 1 b9!_8/
Submodule.pow_succ' 1 cA$oq1.p3.Z5.y7#2.d5.d5!~9$yr2.p3.d5(2(8/
Submodule.prod 1 c6$~p6.v2$Y_9#9#4$br1#9$ax1#9#7(2(2$ni4#4$gh4#4#3(2(2(4$xp6#4$ni4#4$gh4#4#3(2(2#\
9$br1#9$ax1#9#7(2(2$XZ4#A#9#8#7#6#5(6$gsA#A#4#8#3#2#1(6(6(3/
Submodule.prodEquivOfIsCompl._proof_2 4 nO!gO/3$x1.c8.W9!u9!qO(4/r4!bT/1$x1.kP.r6!dQ!iT(4/
Submodule.prodEquivOfIsCompl_symm_apply_fst_eq_zero 2 tN!qN/w8$Y1._T$r1.zT.t8(2$pH.t8.zT(2!hW1(4/
Submodule.prod_span 1 fL!YL/
Submodule.projection_eq_self_sub_projection 2 y8!r8/0$v_B#6.c5.u4#0.m5!y8(6/
Submodule.quotEquivOfEq 2 l7$kd7.b6.e6$hl5#7#7.a6.d6$ir4#7(1#7#8$zs5#A#9#8#7#6#5#4#3#1#0(A^^(6(3/\
9$xd7.b6.e6$hl5#7#7.a6.d6$ir4#7(1#7#8$zs5#A#9#8#7#6#5#4#3#1#0(A^^(6(3/
Submodule.quotientEquivOfIsCompl._proof_3 2 d6$fy5#7#6(2/_C!zI/
Submodule.quotientEquivOfIsCompl._proof_8 1 l6$fy5#7#6(2/
Submodule.quotientRel_def 1 aE$i5.Y4.d8.i3!~8!ZE(5/
Submodule.rank_eq_zero 2 pE$gqA#A#9.q8._5#6#3#4(7/u4!bJ/
Submodule.reflection._proof_2 3 pR$cO#9#9$0^.wC.tE._G!oR(6/b1$cO#9#9$0^.wC#3.pH!uS(6/D&m_5.~G.qH!\
cT.wE!wS.uE!qR(7/
Submodule.reflectionLinearEquiv._proof_1 3 lR$Y1$K#6.oF.hB(3$H#6.pQ.yQ#2.hB(5$bsA#7#6#5#4#3#2#1.h\
B(8$zpA#7#6.x2.g3.u3#2.fB.fB!gR!gR(A(4/9$~g6#6.f3.oF.fB.fB!lR(6/N!eS/
Submodule.reflection_eq_self_iff 2 tG$naB#6.h5.uC#0#0(5/mA$ad2#7#6.sQ.i5.x3(5/
Submodule.reflection_sub 7 lP$Y1.~O.YO!gP#2(4/0$Y1.bN.tM!qN!lP(4/l7$Yz2#9#9$S^.pS#5#4#3(6/n7$YV#8\
.yP.gR.YZ1.iR.hZ1!fc1!ne1(8/u1$YV#8.yP.gR.fR.iR.yR#0#1(8/y3.yi1$ZF$0$v4,_OH&kO#0(1(4^/o2!wm1/
Submodule.restrictScalars.origModule._aux_1 1 a7$dr5.r3#B#A.~5.~3$urA#B#A#9#8#5(5#2#1#0(9/
Submodule.singleton_span_isCompactElement 2 x7!w7/b3$x8$r1.b9.b9(2$WH.b9(1(2/
Submodule.smul_starProjection_singleton 8 qF$wrA#6#5.i1.e2.u2.Z4#1.pA$x8$n3#5.dB.mB.Z4#1(5$orA#6#\
5.i1.e2.u2#1(6(2(9/fF$y_1#6#6.i1.i1.uS.w9.YA(7/L&kW9#6#4.tT.w9!jV.wS!_U.fQ(8/n1$WR#6.oQ.aW1.fQ.cW\
1.zQ!yW1!bX1(8/H&jW9#6#4.YW1.aW1.cW1!iW1.WS.wS.fQ!dT.nL!hP.xQ!cX1!qV(F/0$Y1.pK.yL!iM!uX1(4/1$WqA#\
6#5#4#3#2.Z4!f7.bA.rA!qF!vX1(B/p8$l~9#7#5.pY1.YA(4/
Submodule.span_eq_closure 1 pH$oj4#6.tF.oH(3/
Submodule.span_eq_span 1 w4$_s5#8#7#6#5#4.c3#3#1!v4(9/
Submodule.span_insert 1 r5!k5/
Submodule.span_range_natDegree_eq_adjoin 7 dF$b_B.l7!ZF.XA.fC(4/z8$dpA#C._G#B.yG.ZH.iH#9#8(8/1$cc\
A.kH._G#B.wH.pM.iL!bO(7/M$q6.zK$ymC#B.hI.lL!xO.xK!gO(6(2/wC#0/XN#0/hi1$~pA#F#E.Zd1.cd1.id1.WY2.Wd\
2.bl2!cf3$psA#F#E.Zd1.cd1.id1.WY2(6(A/
Submodule.span_singleton_eq_bot 1 i6$i3.r1.j2!a6(3/
Submodule.span_singleton_le_iff_mem 1 c6!e5/
Submodule.span_smul_of_span_eq_top 3 ZV$lsA#E#C#B#9#6.YV(6/~H$mqA#H#F#E#C#9.oj1.jk1$k2$gu8#F.vh1.\
Yi1$bu6.vh1$eqA#H#F#E#C#9(5(2.jk1(5$fX2#F.jk1.sk1(3$aaB#H#F#E#C#9.jk1(6!lm1(4(8/xG$qg8#H#G#E.xZ1#\
B.uX2#6#2(8/
Submodule.span_smul_span 5 cW1$lqA#F#E#D#C#B.gE.qR$k2$kt2#E.mC.vC$au6.mC$dqA#F#E#D#C#B(5(2.qR(5$t\
d1#E.qR.zR(3$ZaB#F#E#D#C#B.qR(6!lV(4(8/qA$js5#L#K#J#I#H.kb1.xc1._c1#1#0(A/hB$ksA#D#C#B#A#9.mo1(6/\
0$vrA#D#C#B#A#9.mo1._o1#1!ds1(9/W3$js5#J#I#H#G#F.WZ1.ut1.wt1!bv1!ev1(A/
Submodule.span_span_of_tower 1 ~6$YsA#8#9#3#6#1.t4.q4!i6!_6(9/
Submodule.span_univ 2 X5$x8$r1.Y2.Y2(2$WH.Y2(1(2/E$wh6.N.m1.v1.X1!l5(5/
Submodule.span_zero 2 a5$~s5#4#3#2#1#0(5/0!a5/
Submodule.span_zero_singleton 1 _9$_s5#4#3#2#1#0.f2.u1$x8$xO.V$jw1#3(1.u1.u1(4$xgB#3.u1(2(2$buB.X\
2$vM.X2$~R.X2$nqA#4#3#2#1#0(5(2(2$iqA#4#3#2#1#0(5.v1(4(9/
Submodule.starProjection_bot 1 ZI!yH/
Submodule.starProjection_eq_self_iff 1 nI$p4.yF!fI(2/
Submodule.starProjection_inner_eq_zero 1 fA$dsA#9.j6#8.k4.y4#4.k5!_7#2(9/
Submodule.starProjection_singleton 15 wW1$~s5#7#6.X5.c5.p5(5/O$lr1._C#6.XD.lD.mK.uT!mX1#1(8/O!pX1\
/u8$mtC#7#6.iJ.uH.xK(5/g7$_rA#8#7#6#5#4#3#2(7/XD$ko1#9#9$S^.gx1#5#4#3(6/z4!la2/r8&Wc1#9#7.ZY2!vh2\
.lv1.wf2!~i2.kw1.zf2!Wj2(A/vE$Y1$o8#9$q_1#9#7.iv1(3$Y3#9%0$u3#9$a6#9$i9#9.qN(2(2(2(3(3$i7$0.iv1.t\
b1(3$i~9#9#7.iv1(3#1(4/R&Xc1#9#7.wf2$cG#9.iw1.wf2(3$Xr1#9$fc1#9$zj1#9.oN(2(2.wf2!Wy2(4.zf2$fnA#9$\
fc1#9$zj1#9.oN(2(2.yf2(3(7/0&~b1#9#7.ZY2!vh2.kw1.lv1.zf2.wf2!cj2!yy2(A/w1!t_2/~1&Zc1#9#7.mv1.v~2!\
rW3.ZY2!vh2(7/Q&ac1#9#7.ZY2!vh2.kw1.zf2!Wj2.av1(8/~7&Yc1#9#7.mv1.av1.kw1$cQ#9.tu1.av1.lv1(4.v~2!r\
W3.zf2!mX3.ZY2!uW3!pX3(D/
Submodule.sub_starProjection_mem_orthogonal 1 p9$Y1.a8.f8!Z9!o9(4/
Submodule.subsingleton_iff 1 ~B$i3.r2.~4!W9(3/
Submodule.sup_eq_range 2 lN!kN/v1!eP/
Submodule.sup_orthogonal_inf_of_hasOrthogonalProjection 1 pw1$i5.YA.tE.bA!uF!ow1(5/
Submodule.sup_orthogonal_of_hasOrthogonalProjection 1 zE$cb8.g3.z3$px6.g3.x3(2#1.e4$oqA#6#5#4#3#2\
#1#0(7(6/
Submodule.sup_toAddSubgroup 3 kB$Yb4#7#6.e4.h4#3#0#2#1(8/i4$Y1.xA$r1.q5.vA(2$pH.vA.q5(2!qF(4/1!yF/
Submodule.sup_toAddSubmonoid 3 tA$Yb4#7#6#5#4#3#0#2#1(8/X4$Y1.aA$r1.Z5.YA(2$pH.YA.Z5(2!oE(4/1!wE/
Submodule.toAddSubgroup_eq_top 1 i3$_w7.Z2.e1.m1$fsA#5#4#3#2#1(5#0.j2.u1$xr2.e1.u1(2(8/
Submodule.toAddSubgroup_injective 1 W6$YqA#A#9.g3.j3#6#2#1!~5(8/
Submodule.top_orthogonal_eq_bot 3 z8$baB#5#4.o3.t3.a4#0(6/_C$p4.oK!qL(2/M$i5.W5.nA.a6!tB!oM(5/
Submodule.zero._proof_1 1 W2$nsA#5#4#3#2#1#0(6/
SubmoduleClass.module'._proof_1 1 zA!qA/
SubmoduleClass.module'._proof_2 1 q9!h9/
SubmoduleClass.module'._proof_3 1 _9!r9/
SubmoduleClass.module'._proof_4 1 dB!_A/
SubmoduleClass.module'._proof_5 1 uB!lB/
SubmoduleClass.module'._proof_6 1 WB!tA/
Submonoid.FG.map 1 tA$jL.c7.z7.k9!mA(4/
Submonoid.IsLocalizationMap.map_one 1 q6!p6/
Submonoid.LocalizationMap.epic_of_localizationMap 1 oR!hR/
Submonoid.LocalizationMap.eq_mk'_iff_mul_eq 2 t9!m9/n5$Y1.oE.zD!aF#0(4/
Submonoid.LocalizationMap.eq_of_eq 2 sP!lP/0$Y1.cO.xN!uO!sP(4/
Submonoid.LocalizationMap.isCancelMulZero 2 WM!~L/k3$Zt5#B#A#9#8#7#6(6/
Submonoid.LocalizationMap.lift._proof_1 2 aG!zF/3$Y1.c8.j8!g9!dG(4/
Submonoid.LocalizationMap.lift_surjective_iff 3 tb1$x1$f9#A.YN.gS(3.cN$usA#F#E#D#A#9#7#6.iK.oK.YN\
(A!YT(4/fB!xm1/1$Y1.fi1.hj1!ak1!Yn1(4/
Submonoid.LocalizationMap.lift₀._proof_1 3 kB!jB/yA$sB#6.xJ.w6$ssA#9#8#7#6#5#2(6(4/2!jM/
Submonoid.LocalizationMap.map_eq_zero_iff 1 iB$i3.~8.g5!aB(3/
Submonoid.LocalizationMap.map_isRegular 4 lF!kF/wL$dn3#G.oZ1.xV#A._V(5/2$dn3#G.oZ1.xV#A.ZW1(5/l6!\
yh1/
Submonoid.LocalizationMap.map_zero 1 wH$b_2#4.n8.nC.vE!WH(5/
Submonoid.LocalizationMap.mk'_eq_iff_eq 4 mH!fH/N!dI/kB$hg4#A#9.g6#4(4/o3$Y1$i1#7.tC$YY1#7#7#7.d7\
.~S.pV(6(3$i1#7.WV.~S(3$tsA#A#9#8#7#6.lK!vK#1.~S.tC(A$eiB#A#7.W5.fR.c7.f5!kA#5#4.g6(A(4/
Submonoid.LocalizationMap.mk'_eq_iff_eq_mul 1 p8!i8/
Submonoid.LocalizationMap.mk'_sec 2 eF!XF/0$Y1.qC._B!cD!eF(4/
Submonoid.LocalizationMap.mk'_spec 2 dF!WF/0$Y1.aC.jB!sC!dF(4/
Submonoid.LocalizationMap.mk'_spec' 1 w6!p6/
Submonoid.LocalizationMap.mk'_zero 3 h4!g4/z2!e7/c3$sB#3.p6.l3!fA(4/
Submonoid.LocalizationMap.mul_inv_right 1 YE!xD/
Submonoid.LocalizationMap.nontrivial 2 X5$Y1.l2.g4$XH.k2.f4!y4(3#0(4/0$x1.l2.h2!d3!X5(4/
Submonoid.LocalizationMap.sec_spec' 1 g7$sB#3.u6.r2!Z7(4/
Submonoid.LocalizationMap.sec_zero_fst 1 Z7!y6/
Submonoid.LocalizationMap.subsingleton 1 lC$Y1.o5.t8!m9!kC(4/
Submonoid.LocalizationMap.toMonoidHom_injective 1 q_1;pz1C/
Submonoid.closure_induction 2 bF$YZ4#G#F.tC#7#6#3#1(7/s1$ct5#8#7.v3(3/
Submonoid.closure_inv 7 o7$x1.c5.i5!w5!n7(4/0!o7/t2$x1.r9.x9!aA!gA(4/0!hA/0$Y1.x7.m8!x8!iA(4/0$Y1\
.t7.x7!f8!jA(4/0$at5#2.J.m1.v1!p7!kA(6/
Submonoid.coe_iSup_of_directed 2 ~6!_6/e1!n7/
Submonoid.exists_list_of_mem_closure 3 z4$Y_5.g1#4.x1.q2#1(5/0!z4/X2#0/
Submonoid.fg_eqLocusM 3 xD$hY5#D#C.v4.c5#4#2#0(7/J$hY5#D#C.v4.c5#3#2#0(7/n2$p4.o6$k2.o6.uF!XG#0(4\
(2/
Submonoid.fg_iff 1 r7!i7/
Submonoid.fg_of_divisive 5 wI$p4.WI$atA#B.z7.vH(3(2/Yg1$qmC#V.bn1#7.si1!xy1(5/~2$Y1.fz1.jz1$XH.ez\
1.iz1!f~1(3!y~1(4/d9$p~A#8.ke2#5._8!fe2(5/2$Y1.s5.h6!X7!df2(4/
Submonoid.instBot._proof_1 1 Z7$j1$hb1#0(1#1#2$H#3$I#3(1$q1#3(1$Y8#3$I#3(1$kN#3(1$Y3#3%1$xL#3$nf1\
#3$dA#3#2(2(2(2(3(4#1(5$H#4$I#4(1$q1#4(1$Y8#4$I#4(1$kN#4(1$Y3#4%1$xL#4$nf1#4$dA#4#3(2(2(2(3(4#1(5\
$rp6$uC#5(1$Xb1#5#4(2#3#2#1#0(6^^^^^^/
Submonoid.instMonoidWithZeroHomClassLocalizationMap 1 dJ$Zt5#5#4#3#2#1#0(6/
Submonoid.instTop._proof_1 1 r1$j1$hb1#0(1#1#2$H#3$I#3(1$q1#3(1$fY4#3(1#1(5$H#4$I#4(1$q1#4(1$fY4#\
4(1#1(5$wp6$uC#5(1$Xb1#5#4(2#3#2#1#0(6^^^^^^/
Submonoid.inv._proof_1 1 j8$Y1.t4.z4!q5!i8(4/
Submonoid.map._proof_1 1 mJ!fJ/
Submonoid.mem_closure_finset 2 vV#0/F$p4.XP!XW1(2/
Submonoid.mem_closure_iff_exists_finset_subset 13 yD$p4.oA$Y1.oA.qC$kp7#6#3#1(3#0(4(2/b2.eF$j8,xF\
H&rI#0(1(2^/T$Yz5#6.xC(2/r6$p4.pB!nN(2/n7$sz5#4._S(2/u1$so7#4#4.WS#3(4/6$p4.iS!XX1(2/_~1#0/D$p4.e\
x2!kX3(2/i4#0/8$p4.~Y3!cc3(2/G$WR#S.ob2.fr2.vb2.hr2.qn2!fY3!xc3(8/o8$ZZ4#E.ve1.Yl3#1!il3.kl3(6/
Submonoid.mem_iSup_of_directed 4 b8!j7/Y2$p4.b9$ct5#8#7.t3(3(2/wB$YZ4#L#K.wL#D#C!~L!YM(7/Z3$wsA#8\
#7.t3(3/
Submonoid.mem_sup 3 gH!fH/v1!ZJ/D$i3.y1.~3!gJ(3/
Submonoid.mem_sup_left 3 z3$x8$r1.v2.v2(2$WH.v2(1(2/1!_3/0!~3/
Submonoid.mem_sup_right 3 z3$x8$r1.v2.v2(2$WH.v2(1(2/1!_3/0!~3/
Submonoid.mk_eq_one 1 w3$i3.X2.m2!o3(3/
Submonoid.mrange_inl_sup_mrange_inr 1 z7$r3.p3!r7(2/
Submonoid.prod_bot_sup_bot_prod 1 qI$XtA.a6.qC.cF.o7.Z8!wH!pI(7/
Subring.comap._proof_2 1 q1$dx2#3#2.F.K(4/
Subring.comap._proof_3 1 c1$Xb2#3#2.F.K(4/
Subring.instInfSet._proof_1 2 i6!s5/C!m6/
Subring.instInfSet._proof_3 2 e6!o5/C!i6/
Subring.mem_sSup_of_directedOn 2 zA!yA/C$i3.q2.n3!YB(3/
SubringClass.subtype._proof_5 1 g2$lt5#5#4#3#2#1(5/
SubringClass.subtype._proof_6 1 e2$lt5#5#4#3#2#1(5/
SubringClass.toCommRing._proof_1 1 h3$bV#3#5.X2#1#0(5/
SubringClass.toRing._proof_1 1 y3$bV#3#5.u2#1#0(5/
SubringClass.toRing._proof_2 1 y3$bV#3#5.u2#1#0(5/
SubringClass.toRing._proof_3 1 y3$bV#3#5.u2#1#0(5/
SubringClass.toRing._proof_4 1 y3$bV#3#5.u2#1#0(5/
SubringClass.toRing._proof_5 1 y3$bV#3#5.u2#1#0(5/
SubringClass.toRing._proof_6 1 y3$bV#3#5.u2#1#0(5/
SubringClass.toRing._proof_7 1 y3$bV#3#5.u2#1#0(5/
Subsemiring.coe_iSup_of_directed 2 ~6!_6/e1!n7/
Subsemiring.instInfSet._proof_1 2 X6!h5/C!b6/
Subsemiring.instInfSet._proof_3 2 l6!v5/C!p6/
Subsemiring.mem_closure_iff_exists_list 2 br1#0/fS$x1.im2.xm2!hn2#0(4/
Subsemiring.mem_iSup_of_directed 2 k8$_jA#A#8.p7#1#2#0(6/c6!zD/
Subsemiring.ofClass._proof_2 1 q1$fm1#4#5#3#2#1(5/
SubsemiringClass.toSemiring._proof_1 1 ~3$fm1#3#5.v1#1#0(5/
SubsemiringClass.toSemiring._proof_2 1 ~3$fm1#3#5.v1#1#0(5/
SubsemiringClass.toSemiring._proof_3 1 ~3$fm1#3#5.v1#1#0(5/
SubsemiringClass.toSemiring._proof_4 1 ~3$fm1#3#5.v1#1#0(5/
SubsemiringClass.toSemiring._proof_5 1 X4$fm1#3#5.x1#1#0(5/
SubsemiringClass.toSemiring._proof_6 1 X4$fm1#3#5.x1#1#0(5/
Subsingleton.measurableSingletonClass 1 fA$nuA#3#2#1.O(4/
Subsingleton.to_countable 1 i1$X_6#1$lk7#1$jk7#1#0(2(2(2/
Subtype.coe_le_coe._simp_1 1 i1$lp2#4#3.O.M(4/
Subtype.eta 1 b4!a4/
Subtype.fintype._proof_1 1 p3$r3.d1$i3.a1.c1!i3(3(2/
Subtype.forall 1 y1#1$pvA#4.N#0(3$ivA#4.N#0(3(2/
Subtype.instDecidableEq._proof_1 1 t2#2!r2(1/
Subtype.instDecidableEq._proof_3 1 v1$kZ4#6#5,o1F$ck1#6,i1F#2#1(4#0(5/
Subtype.instMeasurableSingletonClass 1 Y5!x4/
Subtype.mk.hcongr_4 1 a5!y4/
Subtype.mk.injEq 1 h2$~uA#6#5,b2F$dvA#6#5#2#1(4#0(5/
Subtype.mk_eq_mk 1 a2$i3.Q.V!y1(3/
Subtype.mk_le_mk._simp_1 1 m1$lp2.H.N.W1.T(4/
Subtype.mk_lt_mk._simp_1 1 m1$jZ6.H.N.W1.T(4/
Subtype.preconnectedSpace 1 _2!z2/
Subtype.preimage_coe_eq_preimage_coe_iff 1 X6$wJ.y1.c1$it3.Q.e1.v1!s5.Z1.b1.o1!k4(8(3/
Subtype.semilatticeInf._proof_1 1 v1$j1$cw1#0(1#1$S|#2#3#2#1(1#3#1(1#4$oN#6$fP#6#5(2#3#2(4(1||||$\
aN#3#3#2#0(1^(2$aN#4#4#3#0(1^(2$kvA$vA#5(1$yv1#5#4(2#3#2#1#0(6^^^^^^/
Subtype.semilatticeInf._proof_2 1 Z1$j1$cw1#0(1#1$S|$aN#2#2#1#0(1^(2$aN#3#3#2#0(1^(2$lvA$vA#4(1$y\
v1#4#3(2#2#1#0(5^^^^^/
Subtype.semilatticeInf._proof_3 1 Z1$j1$cw1#0(1#1$S|$aN#2#2#1#0(1^(2$aN#3#3#2#0(1^(2$mvA$vA#4(1$y\
v1#4#3(2#2#1#0(5^^^^^/
Subtype.semilatticeInf._proof_4 1 u2$j1$cw1#0(1#1$S|$aN#2#2#1#0(1^(2$aN#3#3#2#0(1^(2$aN#4#4#3#0(1\
^(2$b3$aN#5#5#4#0(1^(2$_3$aN#5#5#4#0(1^(2$r2$aN#5#5#4#0(1^(2$eu5#5$d5#5#4(2#5#4#0(1^(3(2(2#0#2(4$\
b3$aN#6#6#5#0(1^(2$_3$aN#6#6#5#0(1^(2$r2$aN#6#6#5#0(1^(2$eu5#6$d5#6#5(2#6#5#0(1^(3(2(2#1#2(4$nvA$\
vA#7(1$yv1#7#6(2#5#4#3#2#1#0(8^^^^^^^^/
SuccOrder.nhdsGT 1 i5!Z5/
SuccOrder.ofCore._proof_1 1 Y5$~d6#5#4#1.t2$tvA#5#4#3#2#1#0(6(5/
SuccOrder.ofCore._proof_2 2 z4$r3.o3$zm3#5.m1#1(3(2/G$Xg4#5.m1#1.p2!j5(5/
SuccOrder.ofCore._proof_5 1 W6$xp2#8.t5#3#2,~4E!_5!r5(7/
SuccOrder.ofLinearWellFoundedLT._proof_1 1 g1#0/
SuccOrder.ofLinearWellFoundedLT._proof_3 2 X4$Y1.a3.v3._3#0#1(5/S#3/
Sum.getLeft?_eq_some_iff 1 q6$q6.~4$~vA#3#1#5#4(4(2/
Sum.getRight?_eq_some_iff 1 x4$q6.x2$zvA#3#1#5#4(4(2/
Sum.isLeft_eq_false 2 w3$Wu6/A$nd1/
Summable.hasSum 2 _j1$fjA#6._A.z2!zj1(4/_A$r3.~q1!ru1(2/
Summable.mul_of_nonneg 1 tA$YwA#7$0.c5.e7.H!m7#5!jA;mAE.p7#3(B/
Summable.of_nonneg_of_le 2 XA$x1.p9.s9!z9#4(4/1$Y1.l7.x7!n8!YA(4/
Summable.of_norm_bounded 1 m4$Y1.k2.g3!Z4!l4(4/
Summable.sigma 1 k2$hm1#8#5(2/
Summable.summable_of_eq_zero_or_self 1 ~G$cqB#H.vF.yF#4#2(5/
Summable.tsum_eq_zero_iff 1 n6$Y1.x3$r1.w3._2(2$pH._2.w3(2!g6(4/
SummationFilter.comap_unconditional 2 aK$r3.jI$ca7.yH#8#7.YI!vJ#6#1#0(8(2/ZI.da1/
SummationFilter.eventually_mem_or_not_mem 1 s2!r2/
SummationFilter.support_eq_univ_iff 2 _G!zG/w6$Wg7.t1,gMF.w3.z3!rN$~f7.t1.z3.k5#1,gMF!mJ(6(6/
SupBotHom.instFunLike._proof_1 1 d4$awA#8#7#6#4.Z4.b4#0(7/
T25Space.t2Space 1 t3$cwA#5#4#3#2#1#0(6/
TensorProduct.AlgebraTensorModule.congr._proof_2 2 lC$mu5#M#L#I#H#G#F#E#7#6#5#4#3#2(D/i2$ou5#L#F(\
2/
TensorProduct.AlgebraTensorModule.congr._proof_3 2 mC$mu5#M#L#K#J#G#F#E#D#C#B#A#9#8(D/h2$ou5#L#F(\
2/
TensorProduct.AlgebraTensorModule.curry._proof_2 1 cC$nwA#H#G#F#E#C#B#A#9#8#7#6#5#4(D/
TensorProduct.AlgebraTensorModule.curry._proof_4 1 wI$ewA#K#J#I#H#G#F#E#D#C#B#A#9#8#7#6#5#4#3(I/
TensorProduct.AlgebraTensorModule.lift._proof_10 6 ge1$fwA#J#I#H#G#F#E#D#C#B#A#9#8#7#6#5#4#3#2(I/\
e2$gwA#J#H#G#E#B#A#7#6(8/0$tZ4#J#E.p9.iW1.sW1(5/g2$kwA#J#I#H#G#E#D#C#B#A#9#8#7#6(D/S$pwA#J#I#H#G#\
E#D#C#B#A#9#8#7#6(D/X2$oxA#J#E#F#5#4(5/
TensorProduct.AlgebraTensorModule.lift._proof_2 2 fM$pxA#L#G.bA.mA.xA(5/ZE$ii8#K#J.dD#F#D.sD#B.xF\
#3#2#1(B/
TensorProduct.AlgebraTensorModule.lift._proof_4 1 y3$tZ4#7#4.p1.z1.d2(5/
TensorProduct.AlgebraTensorModule.lift._proof_8 1 v1$su5#4#2#3#1#0(5/
TensorProduct.AlgebraTensorModule.lift.equiv._proof_1 1 L$nj5#1#0(2/
TensorProduct.AlgebraTensorModule.map._proof_1 1 n5$uwA#C#8#B#A#9#7#5#4#3!l5#1#0(C/
TensorProduct.AlgebraTensorModule.map._proof_2 1 g7$vwA#C#8#B#A#9#7#5#4#3!l5#1#0(C/
TensorProduct.AlgebraTensorModule.map._proof_4 1 eA$wwA#I#D#H#F#E#C#8#7#6!d9#4#3(C/
TensorProduct.AlgebraTensorModule.mk._proof_3 1 j6$rwA#C#B#9#8#6#5#3#2(8/
TensorProduct.AlgebraTensorModule.mk_apply 1 l8$swA#C#B#A#9#8#7#6#5#4#3#2#1(C/
TensorProduct.AlgebraTensorModule.rid._proof_1 1 m8$ywA#9#8#7#6#5#4#3#2#1#0(A/
TensorProduct.AlgebraTensorModule.rid._proof_2 1 g5$twA#9#6#8#7#9#5#3#2#1!e5.W4.h4(C/
TensorProduct.AlgebraTensorModule.rid._proof_3 2 p6$dxA#8#5(2/h9$_wA#9#8#7#6#5#4#3#2#1#0(A/
TensorProduct.AlgebraTensorModule.rid._proof_4 3 g7$mwA#9#8#7#9#6#5#4#3#2#1#0.X4.c4(D/a1$exA#8#5(\
2/f4$zwA#9#8#7#6#5#4#3#2#1#0(A/
TensorProduct.CompatibleSMul.isScalarTower 2 bG!WG/X9!aP/
TensorProduct.Neg.aux._proof_2 1 x2$lx2#7#6#5#4.l1#2#1#0(8/
TensorProduct.addCommGroup._proof_2 1 W8$p4.Z5!u7(2/
TensorProduct.addCommGroup._proof_3 1 yB&zQ.c5(1/
TensorProduct.addCommGroup._proof_4 1 cM$~W8.y4.y4(2/
TensorProduct.addMonoid._proof_1 1 d6$p4.m4!~5(2/
TensorProduct.addMonoid._proof_3 2 Y9$p4.X5!w8(2/I$Ya6.h1(1/
TensorProduct.add_smul 7 uC#2.mA#1#0(3/P#2#5#1#0(3/4#2#4#1#0(3/0$~g3.b4.~A.ZB.oB.cB.tB!oD!tD(8/d3\
!tG/a7$~g3.qJ.eL.mL.~L.pL.aM!~N!aO(8/g5!fT/
TensorProduct.comm._proof_3 1 O$nj5#1.A(2/
TensorProduct.directSum._proof_11 11 x8$YxA#G#F#E#D#C#B#7#5#3#1#0(B/c1$owA#G#E.W5.c5#F#D#C.m5.z5.\
p6!W7.r5.b6(D/j3$cxA#E#D(2/s6$ZxA#G#F#E#D#C#B#A#7#6#5#4#3#2#1#0(F/Y2$axA#G#F#E#D#C#B#A#7#6#5#4#3#\
2#1#0(F/m7$bxA#H#G#F#E#D#C#B#8#7#6#5#4#3#2#1(F/YB$xwA#G#F#E.W5.c5#D.m5.z5.p6!x8.r5.b6(C/gm3$wq3.n\
o3.av1.sp3.Zq3.ug4.vp4!cv4#0(8/~M$WW7.yZ5.zq3.Yi5.hi5.oj5.el5!cm5#2(8/d2$wq3.gc5.av1.jc5.sc5.mn5.\
zg5!ko5#0(8/i1$wq3.no3.av1.sp3.Zq3.dh4.kp5!xp5#0(8/
TensorProduct.directSum._proof_4 1 ~8$iwA#F#D.X5.d5#E#C#B.f5.j5.r6!Z7.h5.l5(D/
TensorProduct.directSum._proof_5 1 ~9$jwA#F#D.b5.h5#E#C#B.j5.n5.t6!b7.l5.p5(D/
TensorProduct.directSum._proof_6 1 zB$lwA#F#D.Y5.e5#E#C#B.g5.k5.v8!d9.i5.m5(D/
TensorProduct.directSum._proof_8 1 L$qwA#1#0(2/
TensorProduct.directSum._proof_9 7 sT#1.c5(1/kS.o_1/fL.lW2/Zd1.uY3/_b2.lY6/nP$XW7.gb6.hy2.jb6.wb6\
.vk6.Yr6!Ys6.in6(8/W6$YW7._s6.oq5.oq5,~a2H^$oh8#J#J.oq5.~a2#I#I.rq5.cb2.Yk6.hc2.md2(B.ov6.qx6!Zy6\
#1(8/
TensorProduct.directSum_lof_tmul_lof 4 cA$XxA#K#J#I#H#G#F#B#9#7#5#4(B/yL.kb1/iX1$hW7.ho1.cE._y1.d\
z1.k_1.lW2!jX2#2(8/e2$iW7._s1._F.Xt1.kt1.tY2.vx1!sZ2#0(8/
TensorProduct.ext 1 mJ!fJ/
TensorProduct.ext' 1 uO$gZA#E.~H.YI.bM.aI.dM#1#0(8/
TensorProduct.isScalarTower_left 1 fd1$~g3.mO.hR.wS.wZ1.yS.yZ1#1#0(8/
TensorProduct.leftDistribMulAction._proof_1 4 iA#4.o7#1#0(3/I#4#2#1#0(3/4#4#3.f9#0(3/s2!oD/
TensorProduct.leftDistribMulAction._proof_2 1 fF$w_1.n7.X9.k9.q9.m9.t9#1#0(8/
TensorProduct.leftHasSMul._proof_1 1 z2$kh4.a1.m1._1.g2(4/
TensorProduct.leftHasSMul._proof_2 1 n6$kh4.l3.~4.e5.q5(4/
TensorProduct.leftHasSMul._proof_3 2 i7$zi4.W2.u1.m2.y2.u4(5/i3!mA/
TensorProduct.leftHasSMul._proof_4 2 u7$zi4.W2.u1.m2.y2.u4(5/a2!q9/
TensorProduct.leftHasSMul._proof_5 1 p8$n~2.X2.v1.n2.z2.w4.o5.s5(7/
TensorProduct.leftHasSMul._proof_6 2 n8$n~2.X2.v1.n2.z2.w4.n5.r5(7/Z2$gX2.v1.p9.n9!kA(4/
TensorProduct.leftHasSMul._proof_7 1 yL!rL/
TensorProduct.leftHasSMul._proof_8 3 z7$n~2.b2.~1.r2.X3.~4#1#0(7/3$n~2.b2.~1.r2.X3.~4#0#1(7/m1$Wx\
A#D#B#9#8#7#6#4#3.e6.g6(A/
TensorProduct.leftHasSMul.match_1 6 sR!fR/r5!XX1/sA!uh1/k6!do1/kF!sX2/y4!pc2/
TensorProduct.lid._proof_6 1 O$pu5#1.A(2/
TensorProduct.lift.equiv._proof_1 1 ~D$zu5#E#D#C#B#A#8#7#5#4#2#1(B/
TensorProduct.lift.equiv._proof_2 1 xA$zu5#E#D#C#B#A#8#7#5#4#2#1(B/
TensorProduct.lift.unique 1 dR$mb7#B.~F.kJ!WR(4/
TensorProduct.liftAddHom._proof_1 1 x1$ek6.E#1.U.e1(4/
TensorProduct.liftAddHom._proof_3 4 rA$_i4.j2#5.~3.a3.z7(5/s3$vt7#7.ZB#4.sB#1(5/2$dX3.ZB#6.cB.hB.\
bC.sC!iE#0(8/D!lE/
TensorProduct.liftAddHom._proof_4 3 rA$_i4.j2#5.~3.a3.z7(5/~2$ut7#6#5#3#2.cC(5/8!rD/
TensorProduct.liftAddHom._proof_5 2 vB$o~2.l2#7.X4.c3.~7.s8.w8(7/w4$h7#7$gS.fC#8.iC.nC$u_6.cD#9.f\
D.kD#3$gf1#9#9#9$op2#9$vq2#9.wC(2(2#2#1(6(6#0(6$d3#7#7#7$h3#7$XF#7.c3(2(2.pD.tD(6$an6#9#8#7.vC.cC\
#4#3#0#2#1(A(4/
TensorProduct.liftAddHom._proof_6 2 tB$o~2.l2#7.X4.c3.~7.s8.v8(7/t3$zw5#8#7.eC.h9.ZA.mC$Yj4.eC#8#\
7.cC.c3.mC!ZF(7.mD#1#0(A/
TensorProduct.liftAddHom._proof_7 1 tQ!mQ/
TensorProduct.liftAddHom._proof_8 3 ZB$o~2.q2#6.c4.h3.a8#1#0(7/3$o~2.q2#6.c4.h3.a8#0#1(7/T$h7#6.q\
9.n9!_B(4/
TensorProduct.liftAddHom.match_1 6 sR!fR/r5!XX1/sA!uh1/k6!do1/kF!sX2/y4!pc2/
TensorProduct.liftAux._proof_1 1 aT$h7#A$kY1.a8#B.o5.lE.oI.xD(6$b_7#G#A#A.bH.xH$kY1.a8#B.o5.lE.oI\
#0(6(6$pi8#H#G#B#A.v7.y7#8#7#5#4#D.oI#2#0(E(4/
TensorProduct.liftAux.smulₛₗ 2 uJ$wb7.sA.hG$W_7#I.sA.sA$saC#I.sA$fxA#I#I#G.xF#D#C#A#9.tH#7#6!WI(C\
(3#3._C(6$sxA#I#G#D#C#A#9#7#6#3#1#0(B(4/r8!bS/
TensorProduct.lift_mk_compr₂ₛₗ 1 iF!hF/
TensorProduct.map 1 _6$ixA#H#F.W4.j4.w4(5/
TensorProduct.mapBilinear._proof_2 1 s2$jxA#7#6#5#4#3#2#1#0(8/
TensorProduct.map_smul_left 2 fB$ru5#I#G#C#B#8#7#4#3(8/_Z1$rxA#K#I#E#D#A#9#6#5#4.mf1.ge1(B/
TensorProduct.map_smul_right 2 zB$ru5#I#G#C#B#8#7#4#3(8/gX1$txA#K#I#E#D#A#9#6#5#4.te1.if1(B/
TensorProduct.mk._proof_1 1 XC$wu5#A#9#8#7#6#5#4#3#2#1#0(B/
TensorProduct.neg_add_cancel 2 xC$YwB#9#9$S^.k8#5#4#3(6/mH!cU/
TensorProduct.rid._proof_1 3 p6$pu5#4.R(2/w3$vu5#4#3#2#4#1.k1#0.p1(8/0!kA/
TensorProduct.rid._proof_3 2 o4$yu5#4#3#2#1#0(5/0!o4/
TensorProduct.rid._proof_4 1 l2$vu5#4#3#2#4#1.Y1#0.k1(8/
TensorProduct.rid._proof_5 3 b3$hxA#4#3(2/_5$uxA#4#3#2#1#0(5/0!a9/
TensorProduct.rid._proof_6 3 e3$gxA#4#3(2/m4$yu5#4#3#2#1#0(5/0!v7/
TensorProduct.smulCommClass_left 2 XH!uG/WB$~g3.aJ.yK.fL.mL.iL.pL#1#0(8/
TensorProduct.smul_add 1 g7$hk6.h5.q5.z5.f6(4/
TensorProduct.uncurry._proof_2 1 uA$th8#F#D#E#9#8#C#6#5#3#2#B(B/
TensorProduct.uncurry._proof_3 1 l3$l_4#A#8#9#5#4#7#3#2#1#0#6(B/
TensorProduct.zero_smul 2 gF!ZF/YA!dP/
TopologicalSpace.Compacts.ext 1 e1$wxA#4#3#2#1#0(5/
TopologicalSpace.DiscreteTopology.metrizableSpace 1 y3$yxA#2#1$xxA#2#1#0(3(3/
TopologicalSpace.IsCompletelyMetrizableSpace.discrete 1 ~a2&8/
TopologicalSpace.IsSeparable.image 1 n7$Y1.r4.g5!Y6!m7(4/
TopologicalSpace.IsSeparable.separableSpace 1 cG$Y1.bC$xO.q8.s8#C$ruB#F#E$jiA.ZB#F.cE#4(4(3(4$yuA\
#F#E#C#4(4#0(4/
TopologicalSpace.IsTopologicalBasis.dense_iff 1 Z5$zxA#7#6#5#4#1#0(6/
TopologicalSpace.IsTopologicalBasis.isOpen_iff 2 r6$_xA#7#6#1#0#4#3(6/G$i3.L.Z2!_6(3/
TopologicalSpace.IsTopologicalBasis.mem_nhds_iff 3 xN$nY3#H#3#B!wN(4/G$nY3#H#3#7!hO(4/X7!jV/
TopologicalSpace.IsTopologicalBasis.sdiff_empty 1 gA$qp5#A#2$tq5#A#2#6!bA(4(3/
TopologicalSpace.Opens.coe_iSup 1 n6$ihA.9#3#1.i1.M(5/
TopologicalSpace.Opens.comap._proof_2 3 y9$olA#5#4._1,d6F.w1._1$n3,_1H.Y6.b6#1#0(5$f~1,_1I#6,Z2I#\
1(4^^(6/B!y9/j3!uC/
TopologicalSpace.Opens.comap._proof_3 1 m2$Wv5#6#5#4#3#2.f2(6/
TopologicalSpace.Opens.comap._proof_4 1 c3$XyA#6#5#4#3#2.i2(6/
TopologicalSpace.Opens.comap._proof_5 1 v2$Wv5#4#3#2#1#0.o2(6/
TopologicalSpace.Opens.comap._proof_6 1 l3$YyA#4#3#2#1#0(5/
TopologicalSpace.Opens.ext 1 e1$ayA#4#3#2#1#0(5/
TopologicalSpace.Opens.gi._proof_3 1 m3$ZyA#3#2#1#0(4/
TopologicalSpace.Opens.instFrame._proof_1 1 a8!l7/
TopologicalSpace.PositiveCompacts.piIcc01._proof_4 3 i4$yhA#1#0(2/Y2$vF/_2$p4$V$0$l2$0$W4$0$e1(2(\
2.i1.q1(4$hn2(2/
TopologicalSpace.complete_completelyMetrizableMetric 3 iC$u_9#2.K.r1$id2$ZX7#2(1$w_9#2.r1(2(2(4/0\
$tc4.s5.s5,X2H^.D.K.r1!iC(6/1$Yz2.X2.X2$S^.B.L.s1!kC(6/
TopologicalSpace.complete_completelyPseudoMetrizableMetric 2 y8$tc4.N.N,x1H^.D.H.l1!x8(6/1$Yz2.x1\
.x1$S^.B.I.m1!z8(6/
TopologicalSpace.countable_cover_nhds 1 aD$rhA#9.dC.rB!ZD#0(5/
TopologicalSpace.ext_iff_nhds 2 r5.l5/y2$i3.p3.w3!g8(3/
TopologicalSpace.gciGenerateFrom._proof_3 1 W5$cyA#2#1#0(3/
TopologicalSpace.instSecondCountableTopologyOfLindelofSpaceOfPseudoMetrizableSpace 3 sD!rD/iA$Y1.\
W9.wA!gB!YO(4/1$bg7#C#B#0.a7!aO(5/
TopologicalSpace.isSeparable_closure 1 h3.Z3/
TopologicalSpace.isSeparable_union 1 a7$i3.N.T!y6(3/
TopologicalSpace.isTopologicalBasis_of_subbasis 1 pZ1!oZ1/
TopologicalSpace.secondCountableTopology_induced 1 y6!r6/
Topology.IsClosedEmbedding.map_tsum 5 aH$fzA.YF$S.xE(3/e9$gyA#O#N#3.cP#J#I#2#1#0#B(A/X5!fV/Z2$twC\
#E#F#B#9#5#0#6(7/Q$uwC#D#F#A#8#5#0.k4(7/
Topology.IsClosedEmbedding.polishSpace 2 p5!o5/s2$mX5#A#2(2/
Topology.IsCoinducing.of_comp 1 l5!e5/
Topology.IsEmbedding.id 1 T$iyA#1#1#0#0.B!F$Yy7#1(1(7/
Topology.IsInducing.closure_eq_preimage_closure_image 1 y3$vz5#7#6#5.b2#0(5/
Topology.IsInducing.comp 1 Y5!x4/
Topology.IsInducing.continuousNeg 1 v3$xWC#9.m3.p3.z2#0(5/
Topology.IsInducing.continuousSMul 1 b6$Xv5#2#G#H#1#A#D#0#E#5(9/
Topology.IsInducing.continuousVAdd 1 b6$Xv5#2#G#H#1#A#D#0#E#5(9/
Topology.IsInducing.continuous_iff 2 ~5$jyA#3#C#B#2#9#8#1#6#5#0(A/I$i3.u1.c2!g6(3/
Topology.IsInducing.frechetUrysohnSpace 3 b6$c6.v4.t3$tjB#9#8#4.q3#1(5!a6(4/0$x1.t3.v2!g4!b6(4/p6\
$qyA#J#I#3#E#H#G#2#1#0#D(A/
Topology.IsInducing.inseparable_iff 1 z3$pyA#9#8#7#6#1#0#3#2(8/
Topology.IsInducing.isClosed_iff 1 m4!f4/
Topology.IsInducing.isCompact_preimage 1 f3!e3/
Topology.IsInducing.isPreconnected_image 1 mJ!lJ/
Topology.IsInducing.isTopologicalBasis 2 _M$Y1.iL.hL$cJ.ZL.hL#2(3!tM(4/a5$Y1.pQ.oQ$cJ.lQ.oQ!YS(3$\
k2.oQ.ZR$ujB#G#F#C#5#8(5#0(4(4/
Topology.IsInducing.mapClusterPt_iff 1 l6!e6/
Topology.IsInducing.map_nhdsWithin_eq 1 tG$wj3.tA.X3.hC(3/
Topology.IsInducing.of_comp_iff 2 e6!X6/2$oyA#9#8#3#4#6!g6(6/
Topology.IsInducing.prodMap 1 ~F!sF/
Topology.IsInducing.pseudoMetrizableSpace 1 ~3!_3/
Topology.IsInducing.tendsto_nhds_iff 1 s4!l4/
Topology.IsOpenEmbedding.comp 1 c3$ryA#9#7.g1#4#2!a2!a3(7/
Topology.IsOpenEmbedding.image_mem_nhds 1 n6$i5.d2.f4._1!X5!m6(5/
Topology.IsQuotientMap.id 1 b1$syA#1#1#0#0.B!F$ry7#1(1(7/
Topology.isCoinducing_iff' 1 W2$hyA#5#4#3#2#1#0(6/
TotallyBounded.exists_subset 1 a6$Y1.l5.g5!~5#2(4/
TotallyBounded.isBounded 1 t5&8/
TrivSqZeroExt.addMonoidWithOne._proof_2 3 o6$nn1#4#2#0(3/r2!v8/0$tyA#4#3.r1.~2!z6!e9(6/
TrivSqZeroExt.algebra'._proof_1 2 eV$h7#B$X_7.f9#B#B.hU$Z_7#D.f9.f9._K#1.qU(6.c9(6.cQ$gg4#B#D.f9.\
u9.zK.eU.xO#2#1.c9(A(4/2!gV/
TrivSqZeroExt.algebra'._proof_2 1 zF$ctB#C#9#B#8#6#A#7#4#5#2#1.l5(C/
TrivSqZeroExt.commMonoid._proof_1 1 fB!YB/
TrivSqZeroExt.commMonoid._proof_3 1 i5$Yv5#8#7#6#5#4#3#2(7/
TrivSqZeroExt.commRing._proof_1 1 l7$Yv5#6#5$zw6#6#4(2.m4.n5.z6#0(7/
TrivSqZeroExt.inl_mul 1 p9$vd1#6.m5.l4!i9(4/
TrivSqZeroExt.invertibleFstOfInvertible._proof_1 1 XD!wC/
TrivSqZeroExt.invertibleFstOfInvertible._proof_2 1 XD!wC/
TrivSqZeroExt.invertibleOfInvertibleFst._proof_2 1 yH$wvB#6#6#6^,dHD#2#1#0(6/
TrivSqZeroExt.monoid._proof_3 1 oE$g~4$1#5.g7(3/
TrivSqZeroExt.monoid._proof_4 9 dV!cV/v7$g~4$1#8.WN(3/A$bM#8.kK.rM.eB.bN.ZY1!vZ1!hd1(8/dD$bM#9.oj\
1.zj1.Ym1.kk1.jm1!yo1!pq1(8/u5$h7#A.as1.fm1$ch3#B.tC#A.uE.nD#5.cm1.ak1.XF(9(4/W1$h7#A.cx1.nm1$ch3\
#B.tC#A.uE.nD#5.cm1.bE.XF(9(4/3$h7#A.js1.dx1$ch3#B.tC#A.uE.nD#5.cm1.Xi1.hs1(9(4/s6$bM#9.oj1.Ym1.Z\
~1.es1.w~1!_W2!eY2(8/7$bM#9.iC.Ym1.Z~1.fz1.fz1!_W2$xA#9.fz1(2(8/
TrivSqZeroExt.mulOneClass._proof_1 1 x9!q9/
TrivSqZeroExt.mulOneClass._proof_2 2 YB!xA/0!YB/
TrivSqZeroExt.mul_right_eq_one 2 jD#0/sE$Y1$td1#7$tt3#7#7#7.oK.WP.c8(6$di5#7%0$ZYB#7$_d9#7.jL(2(2\
(3(3$td1#7.~O.c8(3$enC#7.~3.~O.c8(4!XR(4/
TrivSqZeroExt.nonAssocSemiring._proof_1 1 tA$Yp2#7.o1.j5.q5.o8.r8(6/
TrivSqZeroExt.nonAssocSemiring._proof_2 1 q9$Yp2#7.o1.k5.q5.m5.s5(6/
TrivSqZeroExt.nonAssocSemiring._proof_3 1 sA!lA/
TrivSqZeroExt.nonAssocSemiring._proof_4 1 YB!xA/
TrivSqZeroExt.nonAssocSemiring._proof_6 1 k4$fg1#8#6.f4.h4.j4(5/
TrivSqZeroExt.nonAssocSemiring._proof_7 1 m4$kR#8#6.h4.j4.l4(5/
Trunc.lift.congr_simp 1 g3#5/
TruncatedWittVector.mk_coeff 1 q2!j2/
Tuple.graph.card 1 k8&o2.y3#3!j8.w2!e8(5/
Tuple.monotone_proj 1 ge2$id6#U.wp1#O(3/
Tuple.self_comp_sort 1 eA!~9/
TwoSidedIdeal.instCompleteLattice._proof_1 1 c3!b3/
TwoSidedIdeal.instCompleteLattice._proof_2 1 c3!b3/
TwoSidedIdeal.instNontrivial 2 n7$xyA#8#7#4#2#0(5/9!o7/
TwoSidedIdeal.instSemilatticeInf._proof_1 1 r3$Y1.g2.q2!h3!q3(4/
TwoSidedIdeal.instSemilatticeInf._proof_2 1 r3$Y1.g2.q2!h3!q3(4/
TwoSidedIdeal.instSemilatticeInf._proof_3 3 Y5$x1.r4.t4!_4#1(4/E$x1.a5.c5!j5#0(4/1$Y1.d3.o3!f4!o5\
(4/
TwoSidedIdeal.instSemilatticeSup._proof_1 1 r3$Y1.g2.q2!h3!q3(4/
TwoSidedIdeal.instSemilatticeSup._proof_2 1 r3$Y1.g2.q2!h3!q3(4/
TwoSidedIdeal.instSemilatticeSup._proof_3 3 b5$x1.s4.v4!X5#1(4/H$x1.e5.h5!p5#0(4/1$Y1.d3.o3!f4!u5\
(4/
TwoSidedIdeal.ker._proof_4 1 W5$anA#4#3,d1F(3/
TwoSidedIdeal.ker_eq_bot 1 w7!o6/
TwoSidedIdeal.mem_ker 2 y8$i5.b4.v5.p2!l6!x8(5/0$i5.u1.b4.p2!o5!y8(5/
TwoSidedIdeal.orderIsoRingCon._proof_3 2 j7!i7/P$x1.t7.w7!Z8#0(4/
TwoSidedIdeal.orderIsoRingCon._proof_4 4 c8#0/0$x1.c7.h7!p7!c8(4/1$Y1.e4.l6!z6!e8(4/0!f8/
TwoUniqueSums.of_addOpposite 8 eB&vZ2.nA.r9#1.x8!jA.v8!ZB(7/0&uZ2.v8.x8!eB(3/rS$WZ3#J#J#G#F#0(5/S\
$WZ3#K#K#H#G#0(5/v4$WZ3.ah1.ah1.hi1.mh1#B(5/f2$WZ3.ah1.ah1.hi1.mh1#7(5/l3$Zl5#J#J.sg1.ug1.so1.wo1\
#0(7/A$mz9.th1.th1#C#8!op1!vp1(6/
TwoUniqueSums.of_covariant_right 4 rC$x1._B.YC!nC#5(4/F$x1.uC.wC!XD#3(4/kv2!pc3/x6$Zl5#a1#a1#O#K#\
G#C#7(7/
ULift.distrib._proof_1 1 h5$wo4#4#3.a3.c3.f3(5/
ULift.distrib._proof_2 1 k5$yo4#4#3.c3.h3.e3(5/
ULift.down_inj 1 e2$rw7.I#2.B,PF#1#0(6/
ULift.mulZeroClass._proof_1 1 r4$bo4.F.D#2.S.V._1.y1$Zv5#2._1.y1!g4(4(8/
ULift.mulZeroClass._proof_2 1 r4$bo4.F.D#2.S.V._1.z1$Zv5#2._1.z1!g4(4(8/
Ultrafilter.bind._proof_3 2 x5!q4/m2!s7/
Ultrafilter.compl_mem_iff_notMem 1 q3$rs2.P.S$WzA#2#1#0(3(3/
Ultrafilter.compl_notMem_iff 1 h5$x1$sk2.X3.e3$Ys3#4(1.~2.b3(5.s3$Zs4#4.~2.b3(3$x1.x3$sk2.X3.e3$Y\
s3#4(1.~2.b3(5$li7#4.~2#2(3#0(4(4/
Ultrafilter.disjoint_iff_not_le 3 w7!p7/0$rs2.a1.n4$XH.a1.m4!w7(3(3/0!x7/
Ultrafilter.finite_biUnion_mem_iff 1 d6$i3.o1.Z2!~5(3/
Ultrafilter.finite_sUnion_mem_iff 1 eK$f~B.k7.x7#4(3/
Ultrafilter.union_mem_iff 3 h4!g4/H!y4/A!d5/
UniformContinuous.prodMk 1 ~3!_3/
UniformContinuousOn.continuousOn 2 f4$x1.n3.u3!b4#0(4/1$Y1.a1.Z2!y2!g4(4/
UniformConvergenceCLM.instUniformSpace._proof_2 1 iC!hC/
UniformFun.comap_eq 1 b5$Y1$we8#3#4#0#2#1(5$f9$dv5#3(1$wzA#3#4#1#2(4#0(3$~dC#3#4#0#2#1(5$id2$dv5#\
3(1#0(2(4/
UniformFun.gc 1 oD!hD/
UniformOnFun.postcomp_uniformContinuous 1 i8$Y1.t3.i4!a5!h8(4/
UniformOnFun.uniformEquivProdArrow._proof_1 1 uh1$ib7$wf7.wL(1.XN.tM$gi7.wL.XN.tM$x1$ma7.jZ1.WN.s\
M(3$rX4.iA(1$r1$fX5$rX4,iAH(1,jAH$Xs4,iAH(1$ai6,~4H,WNH(2#0(5$fX5$rX4,iAH(1,jAH$Xs4,iAH(1$ai6,~4H\
,sMH(2#0(5(2|$xzA.~4.WN.sM(3#0(4(4(4/
UniformOnFun.uniformity_eq_of_basis 1 zE$sg7.YB#5$_wC.~4.e7(2#4,cCE$XzA.z4#8#7#5#4#3#2(7(6/
UniformSpace.Completion.algebra._proof_2 1 n6$hm1.t1.w4(2/
UniformSpace.Completion.coe_mul 1 p2$uzA#5#3(2/
UniformSpace.Completion.commRing._proof_2 2 ~4$v~1.h1.h1.u1.u1(4/9$lo1.h1.h1.u1.u1(4/
UniformSpace.Completion.commRing._proof_4 1 g5$hm1.q1.g3(2/
UniformSpace.Completion.dist_comm 2 j5$ne4$0.y1.a2.m2$j~1$0.a2$cd2$0.s3(2(3.h4.l4!d5!i5(9/o3&zb1.\
v5.k7!X8.Y6!t8.s5!e7(7/
UniformSpace.Completion.dist_eq 1 o1$pW4/
UniformSpace.Completion.dist_self 2 c4$ne4$0.I.w1.X2$j~1$0.w1$cd2$0.d3(2(3.k3.m3!_3!b4(9/X2&0.u4!\
W6.k4!l5(4/
UniformSpace.Completion.dist_triangle 5 l5$zX6.W1.u2.r3.v3(4/H$lzA#4.P(2/Y1$tA$0$W7(2/F$kzA#4.P(2\
/f4&vY5.e8.cA!yA.h8.YB!oB.b8.r8!XA!xB(A/
UniformSpace.Completion.extensionHom._proof_1 2 eB!XB/1!fB/
UniformSpace.Completion.extensionHom._proof_10 3 ~A$bM#7.f6.i6.u8.k6.w8!xA!_A(8/x1$on2#C#7.m3.r3#\
4#1#0(7/8!xC/
UniformSpace.Completion.extensionHom._proof_11 1 w8$zZ4#9#8(2/
UniformSpace.Completion.extensionHom._proof_12 1 c9$zZ4#9#8(2/
UniformSpace.Completion.extensionHom._proof_3 1 dA!_9/
UniformSpace.Completion.extensionHom._proof_5 2 f8$cn4.t1.t1#5.e2.e2.m2,t3F!w7(8/E$gn4.t1.t1#5.e2\
.e2.m2,t3F!w7(8/
UniformSpace.Completion.extensionHom._proof_6 3 fA$WR#7.z5.W6.Y8.Y6.a8!bA!eA(8/x1$bo1#C#7.m3.r3#4\
#1#0(7/8!bC/
UniformSpace.Completion.extensionHom._proof_7 1 y7$jzA#9#7$ag1#9#8(2#5(4/
UniformSpace.Completion.extensionHom._proof_8 2 u8$cn4.t1.t1#5.e2.e2.m2,t3F!f8(8/E$gn4.t1.t1#5.e2\
.e2.m2,t3F!f8(8/
UniformSpace.Completion.extensionHom._proof_9 1 c6$Xb2#9#5.e5.j5(4/
UniformSpace.Completion.induction_on₂ 1 z5#1.X4.c4(2/
UniformSpace.Completion.induction_on₃ 1 o9#1.k6.x6.Y7(3/
UniformSpace.Completion.instAddCommGroup._proof_2 3 u4$v~1.K.K.Y1.Y1(4/9$lo1.K.K.Y1.Y1(4/1$sx2#3#\
2#3#2#3#2.M.a1#3#4$d3#5#5#5$h3#5$nF#5$mF#5$c1#5$W1#5,c3I(2(2(2(2(2#1#0(6^^.M$ZG,KH,KH$hI,KH,KH$eC\
,KH,KH#0(3$ZG,KH,KH#0(3(4(3^.M$eC,KH,KH$hI,KH,KH$eC,KH,KH#0(3$ZG,KH,KH#0(3(4(3^!u4!Y5(D/
UniformSpace.Completion.instAddMonoid._proof_1 1 o1$fn4.9.B.9.O.S.O$ZG.9.9(2$lo1.9.9.O.O(4(8/
UniformSpace.Completion.instAddMonoid._proof_2 1 l1$fn4.9.B.9.O.S.O$eC.9.9(2$v~1.9.9.O.O(4(8/
UniformSpace.Completion.instAddMonoid._proof_4 1 ~6!_6/
UniformSpace.Completion.instAddMonoid._proof_5 1 _6!z6/
UniformSpace.Completion.instAddMonoid._proof_6 1 ~8!_8/
UniformSpace.Completion.instDistribMulActionOfUniformContinuousConstSMul._proof_1 1 xA!wA/
UniformSpace.Completion.instDistribMulActionOfUniformContinuousConstSMul._proof_2 1 oB$iwB.l2.i5.\
eA!zA(4/
UniformSpace.Completion.instField._proof_5 2 mA$jk1.n6.iA#0.~2.gA.z5(6/K!yA/
UniformSpace.Completion.instField._proof_6 1 h7$uU.d1.i4$Y5.l4$kd1.r3.s4!i5(8/
UniformSpace.Completion.instIsBoundedSMul 9 g9$zX6.j2.j2.d8.z5(4/E$~wB.j2.j2.z5.d8(4/j1$yX6.j2.w7\
(2/p7&mp1.pG.o4.pH!wI.ZC!hI(6/0&lp1.lF.pG!jH.o4.ZC!xI(6/c2$ln4#8.j2.z5.i8!u8#2(6/1$ln4#8.j2.z5.i8\
!u8#1(6/c7&mp1.lP.lJ.iR!hS.kQ!yR(6/1&lp1.pO.lP!ZQ.lJ.jM!iS(6/
UniformSpace.Completion.instModule._proof_1 1 zH$bM.s2.qD.tD.c6.vD.f6!sG!rH(8/
UniformSpace.Completion.instMulActionWithZeroOfUniformContinuousConstSMul._proof_1 1 t8!s8/
UniformSpace.Completion.instMulActionWithZeroOfUniformContinuousConstSMul._proof_2 1 l8!k8/
UniformSpace.Completion.instNormedAlgebra._proof_1 1 q3$nzA#4#3#2#1#0(5/
UniformSpace.Completion.instNormedAlgebra._proof_2 1 y4$xZ4#4#3#2.e4.l4(5/
UniformSpace.Completion.instNormedAlgebra._proof_3 1 v6$yZ4#4#3#2.Z3.x4(5/
UniformSpace.Completion.instNormedFieldOfCompletableTopField._proof_1 1 k5$hzA#1$~F#1.n4(2.N$pzA#\
1.K(2$qzA#1.K(2(5/
UniformSpace.Completion.instNormedFieldOfCompletableTopField._proof_2 2 s6$lo1.O.O.k6.g1(4/D$v~1.\
O.O.g1.k6(4/
UniformSpace.Completion.instNormedFieldOfCompletableTopField._proof_3 2 n6$rzA#3.Q(2/K$uc1#3#2#1#\
0(4/
UniformSpace.Completion.instNormedRing._proof_2 2 uB$lo1.W1.W1._7.Z5(4/D$v~1.W1.W1.Z5._7(4/
UniformSpace.Completion.instNormedSpace._proof_2 1 y5$yZ4#4#3#2#1#0(5/
UniformSpace.Completion.instSubNegMonoid._proof_1 1 a8!Z8/
UniformSpace.Completion.isUniformEmbedding_coe 2 a1$tzA#2#1(2/5$_e8#2.G#1.L#0.P!a1(7/
UniformSpace.Completion.map_smul_eq_mul_coe 2 a9$zZ4.a2.i7(2/_5!wE/
UniformSpace.Completion.mem_uniformity_dist 4 YV$av5.YO$S.iS(3/q8&ss9.gb1#9#0(3/c2&~b3.re1#7#1(3/\
eZ1&ts9.Xh2!vi2.eh2.ld2!Wj2(5/
UniformSpace.Completion.mul_hatInv_cancel 5 b5$hm1.m2.r2(2/YW1!db1/W5!eg1/4$Y1.kW1.oW1!aX1!jg1(4/\
c2!qi1/
UniformSpace.Completion.norm_coe 1 r1$pW4/
UniformSpace.Completion.ring._proof_11 1 X8!W8/
UniformSpace.Completion.ring._proof_13 1 z8!y8/
UniformSpace.Completion.ring._proof_15 1 y8!x8/
UniformSpace.Completion.ring._proof_16 4 s5$lo1.b1.d1.p1.t1(4/f2$Yj3#4#2(2/6$tx2#4#2(2/1$sx2#4#2#\
4#2#4#2.e1.u1#4#5$d3#6#6#6$h3#6$nF#6$mF#6$c1#6$W1#6,h6I(2(2(2(2(2#1#0(6^^.e1$ZG,b1H,b1H$hI,b1H,b1\
H$ZG,b1H,b1H$eC,b1H,d1H#0(3(3$eC,b1H,b1H$eC,b1H,d1H#0(3(3(4(3^.e1$eC,b1H,b1H$hI,b1H,b1H$ZG,b1H,b1\
H$eC,b1H,d1H#0(3(3$eC,b1H,b1H$eC,b1H,d1H#0(3(3(4(3^!W8!d8(D/
UniformSpace.Completion.ring._proof_17 4 l7$lo1.b1.d1.p1.t1(4/H$Yj3#4#2(2/G$tx2#4#2(2/3$sx2#4#2#4\
#2#4#2.e1.u1#4#5$d3#6#6#6$h3#6$nF#6$mF#6$c1#6$W1#6,u4I(2(2(2(2(2#1#0(6^^.e1$ZG,b1H,b1H$hI,b1H,b1H\
$n5,b1H,b1H,b1H.n2$ZG,b1H,d1H#0(3$ZG,b1H,b1H$eC,b1H,d1H#0(3(3(6$n5,b1H,b1H,b1H.n2$ZG,b1H,d1H#0(3$\
eC,b1H,b1H$eC,b1H,d1H#0(3(3(6(4(3^.e1$eC,b1H,b1H$hI,b1H,b1H$n5,b1H,b1H,b1H.n2$ZG,b1H,d1H#0(3$ZG,b\
1H,b1H$eC,b1H,d1H#0(3(3(6$n5,b1H,b1H,b1H.n2$ZG,b1H,d1H#0(3$eC,b1H,b1H$eC,b1H,d1H#0(3(3(6(4(3^!Z8!\
q8(D/
UniformSpace.Completion.ring._proof_18 1 tC$fg1#7.f7#2#1#0(5/
UniformSpace.Completion.ring._proof_19 4 k7$lo1.b1.d1.p1.t1(4/H$Yj3#4#2(2/1$sx2#4#2#4#2#4#2.e1.u1\
#4#5$d3#6#6#6$h3#6$nF#6$mF#6$c1#6$W1#6,y5I(2(2(2(2(2#1#0(6^^.e1$ZG,b1H,b1H$hI,b1H,b1H$ZG,b1H,d1H#\
0(3$ZG,b1H,b1H$eC,b1H,d1H#0(3(3(4(3^.e1$eC,b1H,b1H$hI,b1H,b1H$ZG,b1H,d1H#0(3$ZG,b1H,b1H$eC,b1H,d1\
H#0(3(3(4(3^!k7!W8(D/6$tx2#4#2(2/
UniformSpace.Completion.ring._proof_20 5 m7$lo1.b1.d1.p1.t1(4/G$v~1.b1.d1.p1.t1(4/0$tx2#4#2(2/J!X\
8/2$sx2#4#2#4#2#4#2.e1.u1#4#5$d3#6#6#6$h3#6$nF#6$mF#6$c1#6$W1#6,v4I(2(2(2(2(2#1#0(6^^.e1$ZG,b1H,b\
1H$hI,b1H,b1H$n5,b1H,b1H,b1H.n2$ZG,b1H,d1H#0(3$eC,b1H,b1H$eC,b1H,d1H#0(3(3(6$n5,b1H,b1H,b1H.n2$ZG\
,b1H,b1H$eC,b1H,d1H#0(3(3$eC,b1H,b1H$eC,b1H,d1H#0(3(3(6(4(3^.e1$eC,b1H,b1H$hI,b1H,b1H$n5,b1H,b1H,\
b1H.n2$ZG,b1H,d1H#0(3$eC,b1H,b1H$eC,b1H,d1H#0(3(3(6$n5,b1H,b1H,b1H.n2$ZG,b1H,b1H$eC,b1H,d1H#0(3(3\
$eC,b1H,b1H$eC,b1H,d1H#0(3(3(6(4(3^!a8!t8(D/
UniformSpace.Completion.ring._proof_21 1 aD$kR#7.k7#2#1#0(5/
UniformSpace.Completion.ring._proof_23 1 w4$hm1.p1.g3(2/
UniformSpace.Completion.ring._proof_24 1 n4$hm1.f1.f3(2/
UniformSpace.Completion.ring._proof_25 1 n4$hm1.f1.f3(2/
UniformSpace.Completion.ring._proof_26 2 i3$hm1.o1.y1(2/g8$hv5#8#7#6#5#4#2#1#0(8/
UniformSpace.Completion.ring._proof_27 2 i3$hm1.o1.y1(2/l8$hv5#9#8#7#6#5#2#1#0(8/
UniformSpace.Completion.ring._proof_28 1 q4$hm1.f1.i3(2/
UniformSpace.Completion.ring._proof_29 1 q4$hm1.f1.i3(2/
UniformSpace.Completion.ring._proof_30 1 w5$hm1.p1.g4(2/
UniformSpace.Completion.ring._proof_31 1 y5$hm1.p1.i4(2/
UniformSpace.Completion.ring._proof_5 3 X5$lo1.b1.d1.p1.t1(4/H$Yj3#4#2(2/8$tx2#4#2(2/
UniformSpace.Completion.ring._proof_6 3 t4$lo1.b1.d1.p1.t1(4/Q$v~1.b1.d1.p1.t1(4/8!o5/
UniformSpace.Completion.ring._proof_9 1 Y8!X8/
UniformSpace.Completion.topologicalRing 2 b3!Z3/J!t3/
UniformSpace.Completion.uniformity_dist 2 s8!~7/6!y8/
UniformSpace.Completion.uniformity_dist' 4 hH!aH/m3!uK/u5!qP/s4!hV/
UniformSpace.ball_mem_nhds 1 i4$Y1.n1.r2!i3!h4(4/
UniformSpace.completelyNormalSpace_of_hasAntitoneBasis 7 vF$Y1.iE.bF!qF#0(4/0$x1.iE.lE!~E!vF(4/ZN\
$sp5.la1.pY1.cb1#B!yc1#2(6/3$sp5#P.qY1.da1.vY1!Wd1#8(6/Z5!bi1/wB!Wu1/d9$Y1.qk1.fm1!sm1!eX2(4/
UniformSpace.mem_comp_comp 2 bI!aI/s8$x1.eQ.jQ!uQ#0(4/
UniformSpace.mem_comp_of_mem_ball 1 X4$x1.c3.h3!z3#1(4/
UniformSpace.mem_nhds_iff_symm 1 rD$i5.S.i2.d2!c4!qD(5/
UniformSpace.metrizable_uniformity 29 qh1&jM.uf1!rg1(2/x3&xb2/1$tN$0$iI$e1.ed1!aj1$oH!ml1.zh1(8/1\
&Wf8.uf1._h1!hi1!ol1(4/u1&xb2/P&dn8/wH#0/W3!wc2/ut1&ZbA#5,ds3F#0.sg2;Xt3F.eg2.eh2(7/zJ&abA,xb4F#4\
#3;no4F.Yf2!_a4(6/r4&bbA.sp4!lt4$Y6$0$t8$W5.qr4(4!dt4.dr4!ws4(6/e5$tm5.eu4(1/R&0$_XC$0#3._u7.~x4(\
4!jz4.mx4!yy4(4/r1&S.zz4.bx4!c~4(3/xB$kXA#4.ax4#4$fYA$zJ,yt4H,Zu4H#0#2(4$zJ,yt4H,Zu4H#0#1(4(2^(3/\
aD$Y1.ir5.hr5$cJ.cr5.hr5!vs5(3!Wu5(4/gB$q6.kX6$ac9.fy5(1(2/A$Y1.yz5.xz5$cJ.sz5.xz5!aW6(3!uZ6(4/eC\
$we4#a1.Wk6.Zk6.Wj6#5!bl6(6/h1$we4#a1.lm6.om6.Yj6#5!hn6(6/7!un6/i3&cbA.ga6.ia6!xa6.nc6.yc6!qd6.oa\
6!Wr6.la6!Zo6(A/4&lI.n8.zu5.he1!mr6(4/~3$qq7$1$0.hu6$x2(4/s6&dbA.hy6.my6!dW7(3/dO$k6$F$0$Y6$0.xW5\
$W5.eX7(4.eX7(3$F$0$Y6$0.xW5$W5.eX7(4$w2$0.qm8.eX7(3(3.jX7$Yi1$0$W5$4.eX7(4$F$0$Y6$0.xW5$W5.eX7(4\
.eX7(3&ebA,fX7H,dGH,aGH#0.rk7!lt7,iX7H;__3H(8^$F$0$Y6$0.xW5$W5.eX7(4$w2$0.qm8.eX7(3(3&fbA,fX7H,dG\
H,aGH#0,iX7H!ak7(6^(6/qr1&gbA.rk8,yl8F#2,pl8F#3,Zm8F.yk8#0;zj9F(9/YN&hbA.hs9.rs9._s9(3/r5&ibA._s9\
.hgA#0.pbA.rs9#1!sgA.hs9(8/
UniformSpace.ofCoreEq._proof_1 1 n3!g3/
UniformSpace.ofDist_aux 2 d5&W8#1#0(2/v5&dh4#1#5#0#3#2(5/
UniformSpace.ofFun._proof_8 1 x4$Y1.X3.e3!_3!w4(4/
UniformSpace.ofFun.match_3 1 f6#0$ZG#8#8#2(3$eC#8#8#2(3#1(3/
UniformSpace.replaceTopology._proof_1 1 n3!g3/
UniformSpace.subset_countable_closure_of_almost_dense_set 3 WM!~L/qB!qX1/dE#0/
UniformSpace.toTopologicalSpace_iInf 1 e7$eoC#4.l2#1(3/
Unique.subtypeEq._proof_3 1 m2$kZ4#3.h2$ck1#3.h2#1#0(4$ck1#3.h2#2$xX3#3#1.h2#0#2#0(6(4#0(5/
UniqueAdd.of_addHom_image 3 r8$b~2#G#F#E#D#7#4#3(7/A$b~2#G#F#E#D#7#A#9(7/b1!z9/
UniqueAdd.of_card_le_one 2 d9!c9/R!YA/
UniqueAdd.of_image_filter 4 sD$b~2#K#J#I#H#F#C#B(7/e1$b~2#K#J#I#H#F#4#3(7/U$Y1.~6.t7!l8!zF(4/e1$Y\
1.eG.jG!wG!cH(4/
UniqueDiffWithinAt.mono_nhds 3 sB$x1.vA.xA$WU.uA.oA.lA!gB(4!rB(4/0$Y_A#B#A#8#9#7#6#4#2#1(9/E$Z_A#\
B#A#8#9#7#6#3#2!uB$Y1.r5.n6!e9!ZC(4(A/
UniqueFactorizationMonoid.count_normalizedFactors_eq 4 uE$_J#9#9$S^.jA#5#4#3(6/pA$k_8#C#8#8#7.h9!\
fP.r5.r5$vP$ib1#C(1.r5(2(9/1$k2$F$_I$X1$_I$zZ7.s5(3.k9(3$F$1.s5.j9(3$~x2.s5.j9(2!iP(4/d1$x6$_I.q9\
.qP$lzB#C.j6#7#6#3#2#1(7(4/
UniqueFactorizationMonoid.count_normalizedFactors_eq' 2 ~H$n_8#I#E.hE.YH!_H(5/B&~k4#7#0,XCF;~HE(4/
UniqueFactorizationMonoid.dvd_iff_normalizedFactors_le_normalizedFactors 3 xA#5/M!jB/T$p4.Z9$~~8#\
B.Y9(2(2/
UniqueFactorizationMonoid.emultiplicity_eq_count_normalizedFactors 8 a8$uo2$_I$~l3.b3.y4(4/y7&h~5\
.b3(1/0$x1.gB.bA$XH.fB.aA!yB(3!XG(4/0$Y1.s8.bA$XH.r8.aA!~A(3!YG(4/0$Yn3$_I$eb6.m2.a7!ZG(5/t1$x1.c\
H.nG!oH!xH(4/0$Y1.tG.nG!~G!yH(4/0$ee4.m2.c3!dG!zH(4/
UniqueFactorizationMonoid.exists_reduced_factors 1 hD$Y1.w9.v9$cJ.r9.v9!gC(3!~C(4/
UniqueFactorizationMonoid.fintypeSubtypeDvd._proof_1 3 YQ!XQ/A$Y1.gM.gN$x_A#B.zJ.YK#7.uJ(5!hQ(4/s\
2$kf6#7.w2#1#3#2#0(6/
UniqueFactorizationMonoid.fintypeSubtypeDvd._simp_1 1 b2$ey2#5#4#3#2#1#0(6/
UniqueFactorizationMonoid.fintypeSubtypeDvd._simp_2 1 s2$gn7#4#3#2#1#0(5/
UniqueFactorizationMonoid.le_emultiplicity_iff_replicate_le_normalizedFactors 8 sF$p4$xO.x4.X5$e2\
.x4%0$f2.x4.XF(2(3.fC(4$WW9#9.fC(2(2/mI#0/4$gz9#G#F#C$fa8#G#F$e_A#G#F#E(3#C#9(5(4/4$ZsC#G.cN#C.gS\
!fY1(5/Z5!qd1/B$yyB#G.aS.rQ#2(4/1$i_8#G.xY1.nT.cP!Ye1(5/n4!qi1/
UniqueFactorizationMonoid.normalize_normalized_factor 1 nF$qI.jE.jE,rCH^$xt2#6#0(2(3/
UniqueFactorizationMonoid.normalizedFactors_irreducible 3 bJ$Y1.bF.mI$apC#A.Z8#8#6#4(5#2(4/1$dt1#\
A#A,d7H^.W8.c8#4!cJ(6/1$cO.d7.d7$S^.y7.d8.h8!eJ(6/
UniqueFactorizationMonoid.normalizedFactors_mul 2 q5$h7#8.x3.d3!j5(4/jC!XI/
UniqueFactorizationMonoid.normalizedFactors_one 3 g8$p4.a3!Y8(2/P$k2.c6$K.T.Z6.a2(3$W~8#4#4.Z6.q2\
(4!h8(4/v2$x1.p9.b2!iA!zB(4/
UniqueFactorizationMonoid.prime_of_normalized_factor 2 kF$qI.gE.gE,oCH^$xt2#6#0(2(3/fC$Y1.YP.aP!z\
P!tR(4/
UniqueFactorizationMonoid.prod_normalizedFactors 2 zJ!tJ/D$x1.g9._8!XA!gK(4/
UniqueFactorizationMonoid.strongNormalizationMonoid._proof_1 1 gA$dz4#3.Y3.i8$kv5$lv5#3.Y3(2$tbC#\
3.Y3#0(3(2$ec6#3.Y3#0.i8(4(5/
UniqueFactorizationMonoid.strongNormalizationMonoid._proof_2 12 hD$rP.r3.~B#2#0#1(5/7$p4.u7!hD(2/\
h1$p4.eA#0(2/x3$rP#5.o7.mA!WF.xA(5/i4$ea1.n8.eM#3#2#0(5/6$p4.aK!eN(2/V$p4.cL#0(2/4$ea1#6.cG.ZL.hL\
!mO(5/d4$q6.aR$en3.n8._Q.fM!uR#3#2#1#0(8(2/a2#1/C#0/x3$WR#6.tK.ZL.YL.hL.mI!YZ1!fZ1(8/
UniqueFactorizationMonoid.strongNormalizationMonoid._proof_3 2 mB$p4.l9#0(2/eG!uR/
UniqueFactorizationMonoid.toGCDMonoid._proof_1 2 h7!g7/G$c6.p2.a3$ik3#4.W2.u1#1(4!x7(4/
UniqueFactorizationMonoid.toGCDMonoid._proof_2 2 h7!g7/G$c6.p2.a3$ik3#4.W2.u1#0(4!x7(4/
UniqueFactorizationMonoid.toGCDMonoid._proof_3 4 b8!a8/c4$Y1.y9.hB$WU.y8.gB.w9!YC(4!hC(4/1$Y1.f9.\
z8!q9!jC(4/2$c6.k3.~3$ik3#7.x2#4.q2(4!mC(4/
UniqueFactorizationMonoid.toGCDMonoid._proof_4 3 v7!u7/a6$Zl4.o1.v6.iC.s2!sD(5/6$x1.t2.m2!o3!aE(4/
UniqueFactorizationMonoid.toGCDMonoid._proof_5 1 w4!n4/
UniqueFactorizationMonoid.toGCDMonoid._proof_6 1 w4!n4/
UniqueFactorizationMonoid.toNormalizedGCDMonoid._proof_1 3 W9$Y1.~5.x7$WU.t4.w7.z5!s8(4!~8(4/1$Y1\
.Z5.u4!k5!X9(4/0$Y1.s2.c3!_3!Y9(4/
UniqueFactorizationMonoid.toNormalizedGCDMonoid._proof_3 1 Y5!v4/
UniqueFactorizationMonoid.toNormalizedGCDMonoid._proof_4 1 Y5!v4/
UniqueSums.instForall 11 yI$x1$Z2.cI.pI(2.XH$rt1.cI._G.pI.WH!jI!tI(6$x1$R$Q.bI.oI(2(1$Z2.cI.pI(2$\
mn3.bI.oI(2#0(4(4/dO$kz5._Y1.ob1.Ye1.ae1#K#A(6/0!ah1/2$Y1.nf1.df1!Yg1!dh1(4/h1$kz5._Y1.ob1.Ye1.ae\
1#G#6(6/0!qi1/2$Y1.uh1.mh1!Zi1!ti1(4/~G$n~5.rv1.Xz1.az1#R#7(5/0!uz1/k1$n~5.rv1.p_1.s_1#N#3(5/0!e~\
1/
Units.coe_dvd 1 i3$h7#3$n5#3#3#3.q1.k2.Z2(6#1!b3(4/
Units.commute_coe_inv 3 ~5!u5/1$k2.i1.q2!X3!W6(4/0$k2.b1.i1!W2!X6(4/
Units.copy._proof_1 1 a4$h_A#6#5.y2#1#0#3#2(7/
Units.dvd_mul_right 2 q8$Y1$K#7#4$n5#7#7#7.u4.s5.c5(6(3$K#7._6.s5(3$mv5#7#6#3#4.s5(5#0(4/g2$oh2#5\
.x1#3#2#0.k2(6/
Units.eq_inv_mul_iff_mul_eq 2 w4!p4/v1$x1$uG#5$ja1#5#5#5.a2$__A#5#4$wu3.l2.o2.q2(3(3#2(6#1(3.~4$s\
_A#5#4.q2#2#1(5#0(4/
Units.eq_mul_inv_iff_mul_eq 2 x4!q4/u1$iV#5.Z5#2!l6(4/
Units.instDiv._proof_1 1 x5$l_A#3#2#0#1(4/
Units.instDiv._proof_2 1 v5!o5/
Units.instDivInvMonoid._proof_4 1 g5!X5/
Units.instDivInvMonoid._proof_5 1 s5!j5/
Units.instMonoid._proof_1 1 Z6!w5/
Units.instMonoid._proof_2 1 Z6!w5/
Units.instMonoid._proof_4 5 f7!_6/7!f7/I!X8/2!a8/q1!p9/
Units.instMonoid._proof_5 9 w7!l7/7!w7/I!o8/2!r8/Y1!p9/7!x9/G!nA/2!qA/v1!eC/
Units.instMul._proof_1 1 f7!Y7/
Units.instMul._proof_2 1 f7!Y7/
Units.instNeg._proof_1 3 o4$Y1$K#3.f3.r3(3$K#3.r1$n5#3#3#3.b1.r3.q1(6(3$Wa4#3#2#0.r1.r3(5$qf6#3.Y\
1#1.q1(4(4/6$Y1$K#3.g3.k2(3$K#3.f3.r3(3$pf6#3.k1.f3.k2(4!o4(4/9!w4/
Units.instNeg._proof_2 3 o4$x1$K#3._1$n5#3#3#3.b1.r3.z1(6(3$K#3.f3.r3(3$mv5#3#2#0._1.r3(5$qf6#3.Y\
1#1.z1(4(4/6$Y1$K#3.g3.k2(3$K#3.f3.r3(3$pf6#3.k1.f3.k2(4!o4(4/9!w4/
Units.inv_mul_cancel_left 1 f5!Y5/
Units.inv_mul_eq_iff_eq_mul 2 y4$iV#5.u2#2!r4(4/s1!k6/
Units.isUnit_mul_units 1 _7!z7/
Units.isUnit_units_mul 1 x7!w7/
Units.leftOfMul._proof_2 1 y9$g_A#7#6#5.w2#2.j4$xA#7.j4(2(7/
Units.liftRight._proof_2 2 h6$vk2#8#7.s2.a4#4#1#0(7/M$WR#7.b4.o6.s4.s6.u4!_6!X7(8/
Units.liftRight_inv_mul 2 g8$vd1#6.Z5.o4!Z8(4/1$Y1.W5.c5!_5!h8(4/
Units.map._proof_2 2 ~6$jY2#5#4.u1.j1#1(5/A!X7/
Units.map._proof_3 2 ~6$jY2#5#4.u1.j1#1(5/A!X7/
Units.map._proof_4 2 X6$vk2#6#5.o1.t1#2.X4.a4(7/8!X6/
Units.max_val 1 b6$dj8.N#4#2.K#1#0(6/
Units.min_val 1 Y6$ej8.N#4#2.K#1#0(6/
Units.mk0_mul 2 u3$YhC#4.W2#2#1#0(5/6$asC#4.W2#2#1#0(5/
Units.mul_eq_one_iff_inv_eq 1 o5!W4/
Units.mul_inv_cancel_left 1 f5!Y5/
Units.mul_inv_cancel_right 1 Z5!y4/
Units.mul_liftRight_inv 2 g8$vd1#6.a5.f3!Z8(4/1$Y1.W5.c5!_5!h8(4/
Units.mul_right_dvd 1 _9$pv5#5#4#3#1(4/
Units.neg_smul 3 vB!vA/0!vB/0!wB/
Units.ofPow._proof_1 1 s4$rn3#6#5#3.W3(4/
Units.val_eq_one 2 b4!_3/0!b4/
Units.val_le_val._simp_2 1 n1$cz2#4.K.R.P(4/
Units.val_lt_val._simp_2 1 n1$cXC#4.K.R.P(4/
Valuation.Integer.not_isUnit_iff_valuation_lt_one 3 c4$juA.d1#5.n3.k1$otA.d1#5.c1.k1!a4(5(5/a6$tk\
B#4.~4.x5.s6(4/c6$XH.g4.b7!nG(3/
Valuation.Integers.dvd_of_le 5 tK&sI#C#A.gK!rK.uC!vJ(6/uD$qf4#B.kU.aW1.fU.~E!ZY1#1.iU(8/4!mY1/_D&\
uI#F#D.ye1.ui1.Ym1!im1.lm1#0(8/Q&tI#F#D.Yn1.ye1.lm1!jn1.Ym1!qm1(8/
Valuation.Integers.isIntegral_iff_v_le_one 9 hQ!gQ/dV$_qC#H.kP.yO.eO.at1!ev1#0(7/6$orC#H.op1.zp1!\
ut1.vm1!qv1(6/ZB$d~A#J#I.an1.YW2#F.no1.Xp1(7/pJ$qn5#C#H.rp2.up2.mm2(5/Q&mz7#H#F.pm2#1.xo2!bp2.bk1\
.sq2.hf2!Wr2!su2(B/1$n~6.wg1#H#G.Yh1#D.bk1.if2!jv2(8/yJ$Wy9#A.rW3#2(3/h4&nz7#F#D$Yk5#A#F.lZ3.~I.b\
J.pY3$vv9#A.lZ3(2(7.pY3!_m3$Yk5#A#F.lZ3.~I.bJ.pY3$b~6$lZA#A.sk3._a3$cp5.sk3$kk5#A.lZ3(2(2(4#A#A,s\
k3H^$tZA#A.sk3._a3$cp5.sk3$kk5#A.lZ3(2(2(4$dv9#A.lZ3(2#2(6(7!dn3.rY3!wl3(9/
Valuation.Integers.isUnit_of_one 8 zT$tv5#E#D.gG#B#A(5/fC$ic4#E#J.nZ1._b1#C#3#1(7/~2$qn5#E#J.ub1.\
~b1.lc1(5/l3&bq8#J#H.mj1.wk1!km1.cd1#2.ed1#0(9/1&aq8#J#H.nc1.vj1.Yl1!dg1.pc1!dj1!tm1(9/N$ic4#E#J.\
nZ1._b1#C#1#3(7/c2&cq8#J#H.wk1.mj1!op1.cd1#2.ed1#0(9/1&aq8#J#H.Wn1.Yl1.vj1!nn1.pc1!dj1!up1(9/
Valuation.Integers.isUnit_of_one' 1 bE$p4.bD$eg6#9.z8.gC!WE(4(2/
Valuation.Integers.le_of_dvd 3 cI$ic4#8#D.aB.iB#6#4#1(7/s3$qf4#C.xI.jK.sI.jA!bL!yL.vI(8/4!zL/
Valuation.Integers.nontrivial_iff 2 aB$k~A#9#8#7.u6#5(5/n7$tv5#B#A.aE#8#7(5/
Valuation.Integers.one_of_isUnit' 2 sR$qf4#B.kP._A.fP.dB!eR!rR.iP(8/4!sR/
Valuation.extendToLocalization 1 bD$yr9#6#B.sB.YC$zw8#6#B.rB.XC$qsA#D$jm4#D.r7(2#8#6.oB#B._B$~c8#\
D.r7#8#6.nB#4#3(7$jx8#D#B$yV#D$A#D$W2#D#C(2(2(2.qA$l~A#D#B.~9$W2#D#C(2#9(5(5$Z~A#D#C#B#A#9#8#7(7(\
A(5(5/
Valuation.extendToLocalization._proof_1 1 Xf2$rsA#A$Zx6#A.n5(2#5#3$Yx6#3.g4(2#8.~4.W6.w6.rB(A/
Valuation.extendToLocalization._proof_2 14 yD$a~A#E#D#C#B#A#9#8#0(8/gm1&fh4#K#J.ka1#7.WZ1(5/~2&gh\
4#K#J.lg1.ng1#7(5/8&eh4#D#C.Xf1.xi1!e_1.cf1!eX2(7/0$Y1.ud1.df1!ag1!mX2(4/l8&fh4#K#J.WZ1#3.ka1(5/i\
2&hh4#K#J.lg1.ng1#3(5/6&eh4#D#C.sX2.cZ2!Yg2.vX2!li2(7/0$Y1.zd1.wX2!dY2!ri2(4/_c1$cO#A#A$S^,ol3F#5\
#4#3(6/o8$XX4#K#D.wl1._r3.ks3#7#5(7/i5&ih4#D#C.ue3.ns3.e~3!y~3.rY3.W_3!Z~3.qs3!ey3(B/iC$flC#I.Zh4\
.oh4.gY4.pf3!ui4!yj4.va4(8/3!Yk4/
Valuation.extendToLocalization_mk' 1 ZH!wG/
Valuation.instIsPrimeSuppOfNontrivial 2 r9$ng8#6#6.s5.X6.a6.i6#0.s4(8/0$x1.k6.k5!h7!r9(4/
Valuation.integer._proof_1 1 z9$uv5#8#7#6.w3#4#3#2(7/
Valuation.inversion_estimate 3 YZ1$_cC#E#D#9#8#0#6(6/vJ$wj1#D.Zn1.rb1.rb1.qq1.bb1$vP#D.rb1(2$uZB#\
D._a1.kK.kK(4(8/9!Xt1/
Valuation.ltAddSubgroup._proof_1 2 g6$f~A#5#4#3.q1#1(5/9$cf4#4.h3.k4.u3.x1!g6$qv5#4#2#0(3(7/
Valuation.ltAddSubgroup._proof_2 1 b8$Y1.x5.~5!r6!a8(4/
Valuation.map_add' 1 r4$x1.d3.s3!d4!q4(4/
Valuation.map_add_of_distinct_val 2 ZN$YiC#8.jJ.dP.wI.XI#1$jjC#8.xH.iH.kH(4(7/a3$n_B#7.X4.lO.uO!d\
Q(5/
Valuation.map_eq_of_sub_lt 1 YB$mjC#7.n8.q8.f7#1(5/
Valuation.map_sum_lt 2 m9$YrC#A#3.r2.Y8!j9#2(6/pB!ZL/
Valuation.pos_iff 2 e5$zjB#4.x2.i1.a2!c5(5/T!~5/
Valuation.restrict._proof_7 20 yP#0/Z4!tT/q1#0/W4#0/eC$p4.vb1#0(2/m2!jo1/a3!lq1/t9$p4.au1#0(2/r4!\
Wa2/l2!lb2/e1!qd2/f6!Xk2/a3$p4.mk2#0(2/n1!wo2/l1!Wq2/t5#0/q5$Y1.l_2.r_2$dtB.h_2.k_2(2#0(4/b2!nX3/\
x4$p4.qa3#0(2/8!zc3/
Valuation.restrict_lt_iff_lt_embedding 2 ~3$xv5#6#5#4#3(4/w9$i3.ZB.jB!oD(3/
Valuation.subgroups_basis 20 ka2!ja2/0!ka2/y2!hd2/0!id2/u6$gz7.t9.Yi2(2/db2!jp4/L!Zq4/G$gw5.hd4.X\
k4.kn4(3/1$gw5.hd4.Xk4.mn4(3/d1#A/kF#0/~3!bf5/Z1$di6#7.pS#1(3/yF$di6#9.Xc1#3(3/lC$pXB.Yr2.Wx5(2/W\
1!~d6/wC$gcC#C.no6.xo6.mp6$r_A#C.rY3#6(3(5/W4$hx8.ef3#C.dj3.sZ3.gk3.dp6.kr6(7/r1$dXC#C._h6._v6.Yl\
6(4/r3$Xq2#8.vY5.fx4.kz6#3(5/
Valuation.supp._proof_3 1 c6$uv5#7#6.d1#4#3#2#1(7/
Valuation.val_le_one_or_val_inv_le_one 2 WB$wv5#6#4.l5.X5#2(5/a2$wv5#6#4.l5.X5#2(5/
ValuationRing.isLocalRing 2 xC&np1#7#6#3#2#0(5/X2&op1#7#6#3#2#0(5/
ValuationSubring.instValuationRingSubtypeMem 2 ra1&kb7#7#6.xM.uM$wu3#7$fp4#7.oM(2.wM(3$fY6#7.oM.u\
M.wM(4.wM$cn3#7$kp4#7$eh3#7.zO(2(2.wM#2(4(8/Y7&kb7#7#6.ya1.wM$wu3#7$fp4#7.oM(2.uM(3$fY6#7.oM.wM.u\
M(4.uM$cn3#7$kp4#7$eh3#7.zO(2(2.uM#1(4(8/
ValuationSubring.isLocalRing 1 Y3$mv7.U.j2.g3(3/
Valued.cauchy_iff 4 W3$aj3#5#3#4#2(4/eg1$aj3#5#4#3#2(4/t9.rs1/us1$WU.td1.tG.Z1!vj3(4/
Valued.completable 8 c9$i~A#9#7.i8#6(4/za3!Zk3/U$x1.rk3.uk3!~k3#8(4/ub1$ki7#L#L#F.ez3.Xo4!qq4(6/b\
h2$wdB.Xv6.gy6.u_6.dz6$qv5.Xv6$bx8#d1#b1.uu6#a1.Wv6(5#T(3(5/jK!hq7/0!mq7/0!nq7/
Valued.isTopologicalDivisionRing 4 ~6,nY1E/fR$ejB#B.wB#9#8#7.cO#5(7/0!fY1/_S$Y1.~N.dO!~O!e~1(4/
Valued.mem_nhds 2 h3$aj3#6#4#5#3(4/Xa1$i3.j1.dG!bd1(3/
Valued.mem_nhds_zero 3 u3$aj3#5#3#4#2(4/bH$djB#5#4#3#2#1#0(6/7$i3.z1._F!_K(3/
Valued.toUniformSpace_eq 1 ZZ1$mX6.zV.zV$S^,jUF#8#7#6(6/
WellFoundedGT.finite_of_sSupIndep 6 YO!sN/k7$eY4#G.vS.XT#D#8$k2.vT.WV$Z_5#G#5#D(3#3(4(6/p2$c6$xO.\
hS.lT.XT.YT(4.rV$Z_5#G#5.YT(3$jmA#G.vS.XT(3(4/s5$qkA#H#6(2/g1#1/Z4$sB#H.ma1#6$ea6#H.mY1#6.la1!fj1\
(5(4/
WellFoundedGT.isSupFiniteCompact 3 c7#2/j5$r3.w9!iC(2/hP$ed4#F.mU(2/
WellFoundedLT.conditionallyCompleteLinearOrderBot._proof_2 3 d5#2/~4$vb2._4.z5#0#5.Y8.j7(6/0!dA/
WellFoundedLT.conditionallyCompleteLinearOrderBot._proof_3 4 x9#3/h2#3/l1#2/M$x8.vC!lD(2/
WellFoundedLT.conditionallyCompleteLinearOrderBot._proof_4 3 z8#0/9$x8.c8!w8(2/w1#1/
WellQuasiOrdered.pi 2 WP!~O/_2$Wi1.sQ.sQ,aRH^$x8.sQ$q~5#D#7#0(3(2(3/
WellQuasiOrdered.wellFounded 1 v2!u2/
WellQuasiOrderedLE.to_wellFoundedLT 2 w2!v2/c8!WB/
WfDvdMonoid.max_power_factor' 2 fD!YD/tR!xe1/
WfDvdMonoid.of_setOfPred_isPrincipal_wellFoundedOn_gt 1 nI$cO.o8.o8$S^.h3.sB.x7!mI(6/
WithBot.addLeftMono 3 ~F$dy2#A#8#2(3/C$r3.lF$y~A#A#8.x7(3(2/~B$dy2#B#9#2(3/
WithBot.addRightMono 4 cH$dy2#A#8#2(3/v7$c6$r1$Z2.iO.iO(2.iO(2.pO$ii1.iO.iO(2$eq2.iO(1(4/h4$dy2#B\
#9#2(3/9$dy2#B#9.xS(3/
WithBot.add_eq_bot 2 q6$nT.W4.b4!n5$Y1.b4.Z4$eq2.Z4(1$_X1.L.f1(2(4(4/i6$r3.xB!yC(2/
WithBot.bot_lt_iff_ne_bot 2 W4$ZR.Z2.d2$Yw5#3#2.q1(3$qF.g3$xA.D.q1(2(2(4/o2$nT.b5.e5$Ww5#4#3#1(3$\
~v5#4#1(2(4/
WithBot.bot_mul 1 m4$j1$uE#0(1$up1#1(1$x4#2(1$o8$x4#3(1#0$Y3$x4#3(1%0$u3$x4#3(1$Zw5#3$a6#3#1(2(2(\
2(3(3$iXB$vA#4(1$vA#4(1$vA#5(1$Wg1#6#5#1#0(4^^$xv1#4#2(2#1#0(5^^^^^/
WithBot.bot_mul' 1 o4$j1$uE#0(1$up1#1(1$x4#2(1$jXB$vA#3(1$vA#3(1$vA#4(1$Wg1#5#4#1#0(4^^$xv1#3#1(2\
#0(4^^^^/
WithBot.bot_ne_coe 1 a1$j1#0$lXB#1#0(2^^/
WithBot.canLift 1 n1$j1$gWB#0(1^/
WithBot.coe_le_coe 1 a7$i3.M.R!y6(3/
WithBot.coe_le_iff 1 z4$i3.M.g1!r4(3/
WithBot.coe_lt_coe 1 x8$i3.M.R!p8(3/
WithBot.coe_mul 1 Z1$j1$uE#0(1$up1#1(1#2#3$iWB#4#3#2#1#0(5^^^^^/
WithBot.coe_mul_eq_bind 1 j6$j1$uE#0(1$up1#1(1#2$o8#3#0$Y3#3%0$u3#3$a6#3#1(2(2(3(3$x4#4(1$jWB$vA#\
5(1$vA#5(1$vA#6(1$Wg1#7#6#1#0(4^^$xv1#5#3(2#2#1#0(6^^^^^^/
WithBot.coe_ne_bot 1 a1$j1#0$kWB#1#0(2^^/
WithBot.coe_one 1 M$ZC$nr9#0(1$w~A$~j4#1(1$xbC#1#0(2(2^^/
WithBot.coe_unbot 1 z1$j1$x4#0(1$o8$x4#1(1#0$YH$x4#1(1$fI#1(1(2(3$mWB$vA#2(1#1#0(3^^^/
WithBot.decidableLE._proof_3 2 w1$xq1#2#1#0(3/4$kA.P!w1(2/
WithBot.decidableLT._proof_3 1 n1$kA.N!i1(2/
WithBot.instMonoidWithZero._proof_4 1 lC$j1$uE#0(1$jY5#1(1$kl2#2(1$x4#3(1$nWB$vA#4(1$vA#4(1$vA#5(\
1$Wg1#6#5#1#0(4^^$si5#4#2(2$tf3#4#1(2#0(5^^^^^/
WithBot.instMonoidWithZero._proof_5 1 kW1$j1$uE#0(1$jY5#1(1$kl2#2(1$1$x4#4(1$oWB$vA#5(1$vA#5(1$vA\
#6(1$Wg1#7#6#1#0(4^^$si5#5#3(2$tf3#5#2(2#1#0(6^^^^^^/
WithBot.instMulPosMono 1 mN$jj3#J,hPF#4(3/
WithBot.instMulZeroClass._proof_1 1 i5$j1$uE#0(1$up1#1(1$x4#2(1$pWB$vA#3(1$vA#3(1$vA#4(1$Wg1#5#4#\
1#0(4^^$xv1#3#1(2#0(4^^^^/
WithBot.instMulZeroClass._proof_2 1 i5$j1$uE#0(1$up1#1(1$x4#2(1$qWB$vA#3(1$vA#3(1$vA#4(1$Wg1#5#4#\
1#0(4^^$xv1#3#1(2#0(4^^^^/
WithBot.instMulZeroOneClass._proof_1 1 i4$j1$uE#0(1$zb3#1(1$kl2#2(1$x4#3(1$rWB$vA#4(1$vA#4(1$vA#5\
(1$Wg1#6#5#1#0(4^^$ti5#4#2(2$tf3#4#1(2#0(5^^^^^/
WithBot.instMulZeroOneClass._proof_2 1 i4$j1$uE#0(1$zb3#1(1$kl2#2(1$x4#3(1$sWB$vA#4(1$vA#4(1$vA#5\
(1$Wg1#6#5#1#0(4^^$ti5#4#2(2$tf3#4#1(2#0(5^^^^^/
WithBot.instMulZeroOneClass._proof_3 1 X6$j1$uE#0(1$zb3#1(1#2$tWB#3#2#1#0(4^^^^/
WithBot.instMulZeroOneClass._proof_4 1 W6$j1$uE#0(1$zb3#1(1#2$uWB#3#2#1#0(4^^^^/
WithBot.instNoZeroDivisors 1 pP$j1$uE#0(1$up1#1(1$tc5#2$nY2#2#0(2$a6#2#0(2(3$vWB#3#2#1#0(4^^^^/
WithBot.instNonAssocSemiring._proof_3 1 K$j1$uc5#0(1$wWB#1#0(2^^/
WithBot.instNonAssocSemiring._proof_4 1 K$j1$uc5#0(1$1$xWB#2#1#0(3^^^/
WithBot.instNonUnitalNonAssocSemiring._proof_1 1 xn1$j1$uE#0(1$xc5#1(1$vi3$WW3#2$kI#2$py3#2#0(2(2\
(2(1$x4#3(1$x4#4(1$x4#5(1$yWB$vA#6(1$vA#6(1$vA#7(1$Wg1#8#7#1#0(4^^$ui5#6#4(2#3#2#1#0(7^^^^^^^/
WithBot.instNonUnitalNonAssocSemiring._proof_2 1 Zo1$j1$uE#0(1$xc5#1(1$vi3$WW3#2$kI#2$py3#2#0(2(2\
(2(1$x4#3(1$x4#4(1$x4#5(1$zWB$vA#6(1$vA#6(1$vA#7(1$Wg1#8#7#1#0(4^^$ui5#6#4(2#3#2#1#0(7^^^^^^^/
WithBot.instPartialOrder._proof_1 5 tD$xq1#6.f7#1(3/Y6$xq1#6.f7#2(3/J!gK/p6$hb2#7#3#1.o7(4/i3$hb2\
#7#1#3.o7(4/
WithBot.instPosMulMono 1 cN$jj3#J,~OF#4(3/
WithBot.instPreorder._proof_2 12 z6$ze1.h5(1/o2$ze1.y8(1/r7$xq1#8.n1#2(3/x6$hb2#9#3#1.X3(4/g6$xq1\
#8.n1#3(3/G!wU/_6$hb2#9#4#1.X3(4/I$lg1.bW1(1/i4$hb2#9#4#2.X3(4/X3$xq1#9.X3#2(3/r9$hb2#A#3#1.g4(4/\
Z2$hb2#A#5#1.g4(4/
WithBot.instPreorder._proof_4 3 s6$Xz5.i4(1/_3$r3.p8$jj3#6.d3#1(3(2/W4$xq1#6.d3#2(3/
WithBot.instSemigroupWithZero._proof_1 1 fo1$j1$uE#0(1$ddA#1(1$tc5#2$nY2#2$hX4#2#0(2(2$a6#2$hX4#2\
#0(2(2(3$x4#3(1$x4#4(1$x4#5(1$XXB$vA#6(1$vA#6(1$vA#7(1$Wg1#8#7#1#0(4^^$_s9#6#4(2$ss9#6$ra2#6$__1#\
6#4(2(2$a6#6$hX4#6#4(2(2#3(4#2#1#0(7^^^^^^^/
WithBot.instSemiring._proof_5 1 k1$j1$uE#0(1$tn2#1(1$vi3$WW3#2$oc2#2$rI#2$xI#2$f3#2#0(2(2(2(2(2(1\
$kl2#3(1$YXB#4#3#2#1#0(5^^^^^/
WithBot.instSemiring._proof_6 1 k1$j1$uE#0(1$tn2#1(1$vi3$WW3#2$oc2#2$rI#2$xI#2$f3#2#0(2(2(2(2(2(1\
$kl2#3(1$1$ZXB#5#4#3#2#1#0(6^^^^^^/
WithBot.instWellFoundedLT 1 g4$~h1.a2.a2,t3H^$Yw5#5#4#0(3(3/
WithBot.isGLB_sInf' 1 dH!bH/
WithBot.isLUB_sSup' 3 n6$q6.s3$qF.r3#0(2(2/aH$Y1.iL.mL!_L!rN(4/XD!ta1/
WithBot.le_bot_iff 2 r2$ZR.f1.i1$jj3#3#2#0(3$~v5#3#0(2(4/d1$nT.w2.z2$mw1#3#2.P(3$xA.E.P(2(4/
WithBot.le_iff_forall 6 hA$r3.x4$mw1#5#4.g4(3(2/Z8$r3.bE$mw1#6#5.dD(3(2/~1$lg1.eJ(1/n6$xq1#6#5#2(\
3/_1!yS/k6$hb2#7#3#1#6(4/
WithBot.le_of_add_le_add_right 2 h9$c6$r1$Z2.e8.e8(2.e8(2.n8$ii1.e8.e8(2$eq2.e8(1(4/Y6$qI.YE.YE,m\
EH^$~~A#D#8.~D(3(3/
WithBot.lt_coe_bot 1 m4$nT.Z3.c3$Ww5#4.Z4.X3(3$xA.K.e2(2(4/
WithBot.map₂_bot_right 1 o4$j1$q4$YA#2#2#2||$x4#3(1$bXB$vA#4(1#3#2#1#0(5^^^^^/
WithBot.map₂_coe_right 1 q4$j1$q4$YA#2#2#2||$x4#3(1#3$aXB$vA#5(1#4#3#2#1#0(6^^^^^^/
WithBot.mul_bot 1 m4$j1$uE#0(1$up1#1(1$x4#2(1$o8$x4#3(1#0$Y3$x4#3(1%0$u3$x4#3(1$Zw5#3$a6#3#1(2(2(\
2(3(3$eXB$vA#4(1$vA#4(1$vA#5(1$Wg1#6#5#1#0(4^^$xv1#4#2(2#1#0(5^^^^^/
WithBot.mul_bot' 1 p4$j1$uE#0(1$up1#1(1$x4#2(1$fXB$vA#3(1$vA#3(1$vA#4(1$Wg1#5#4#1#0(4^^$xv1#3#1(2\
#0(4^^^^/
WithBot.mul_coe_eq_bind 1 l6$j1$uE#0(1$up1#1(1#2$o8#3#0$Y3#3%0$u3#3$a6#3#1(2(2(3(3$x4#4(1$cXB$vA#\
5(1$vA#5(1$vA#6(1$Wg1#7#6#1#0(4^^$xv1#5#3(2#2#1#0(6^^^^^^/
WithBot.mul_def 1 Xl1$j1$uE#0(1$up1#1(1$x4#2(1$x4#3(1$dXB$vA#4(1$vA#4(1$vA#5(1$Wg1#6#5#1#0(4^^$xv\
1#4#2(2#1#0(5^^^^^/
WithBot.not_coe_le_bot 1 n6$kA.P!i6(2/
WithBot.not_lt_bot 1 b7$kA.N!W7(2/
WithBot.sSup_empty 1 x5$sz5.D.a1(2/
WithBot.semilatticeInf._proof_3 6 t9$r3.Y9$mw1#7,wCF.X9(3(2/s4$r3.qD$mw1#8.wC.pD(3(2/n3$r3.lH$mw1\
#8.wC.kH(3(2/_3$r3.bL$mw1#9.WC.aL(3(2/a4$xq1#8.wC#3(3/g4!hU/
WithBot.semilatticeSup._proof_3 3 o8$mw1#4,t7E,l4E(3/_1$Za4#6.s7.bA(3/x2$k2.qC.zC!bD$um3#7#6#3#1(\
4(4/
WithBot.semilatticeSup._proof_4 2 q5$Za4#5.l5.u4(3/d2$Za4#6.t7.Z6(3/
WithBot.semilatticeSup._proof_5 8 bA$ze1.v8(1/b4$ze1.tC(1/X4$ze1.aH(1/W4$ze1.iL(1/h4$xq1#8.oC#3(3\
/G!dR/k6$xq1#9._C#2(3/9$xq1#9._C.iX1(3/
WithBot.tendsto_unbotD 2 n8$wz5#9.v3#9.h5.z5.h6.a6(7/0!n8/
WithBot.total_le 2 W8$tv2,z2E,W3E$mw1#5#4#1(3(3/k2$mM.j9.l9$mw1#7#6.h9(3(3/
WithBot.unbotD_eq_iff 1 i7$j1#0#1$x4#2(1$mXB$vA#3(1#2#1#0(4^^^^/
WithBot.unbotD_le_iff 1 v4$r3.h3#2#1(1(2/
WithBot.unbotD_zero_mul 1 Zc1$j1$uE#0(1$up1#1(1$x4#2(1$x4#3(1$nXB$vA#4(1$vA#4(1$vA#5(1$Wg1#6#5#1#\
0(4^^$xv1#4#2(2#1#0(5^^^^^/
WithSeminorms.toPolynormableSpace 3 ~E!_E/i9$rfC.sB.~8.WH.~D.oC!hO(6/t1$x1.kP.mP!WQ#2(4/
WithTop.addLECancellable_iff_ne_top 1 g5$cw5#8$WS#8#4(2.W4(3/
WithTop.addLeftMono 4 hC$q6.kB$pj3#A#8#1(3(2/T$r3.wB$cw5#A#8.x7(3(2/Y3$r3.yF$k2.yF$uG.W2.x7._4(3$\
hXB#A#8.x7(3!_C(4(2/_8$q6.~N$pj3#B#9#1(3(2/
WithTop.addMonoid._proof_5 2 zE$h7.P$d3.P.P.P$h3.P$eWB#4,eEE(2(2,u8E.a6(6.a6$fWB#4,eEE,u8E(3(4/d5\
!aK/
WithTop.addMonoidWithOne._proof_1 1 k3!b3/
WithTop.addMonoidWithOne._proof_2 1 y4$nn1#2#1#0(3/
WithTop.addRightReflectLT 1 tN$ze1.k8(1/
WithTop.add_eq_top 2 q6$nT.W4.b4!n5$k2.b4.Z4$nqC.Z4(1$_X1.L.f1(2(4(4/i6$r3.xB!yC(2/
WithTop.add_lt_top 1 f4$i3.t1._1!X4(3/
WithTop.add_ne_top 7 i6$q6.z5$qF.y5$_X1.M.g1(2(2(2/0$q6.Z4$qF$uG.M.X4.g1(3!r5(2(2/g4$p4.gA$ux2#6#\
1(2(2/u3$q6.hD$qF$uG.r2.fD.X3(3!iE(2(2/Q$p4.YF$ux2#6#2(2(2/X3$p4.ZI$ux2#7.~H(2(2/e1$p4.jJ$ux2#7#1\
(2(2/
WithTop.coe_le_coe 1 k8$i3.M.R!c8(3/
WithTop.coe_le_iff 2 o5$gd4#4.l5#3(3/C$i3.M.c1!t5(3/
WithTop.coe_lt_coe 1 hA$i3.M.R!ZA(3/
WithTop.coe_zero 1 M$ZC$xXB#0(1$lWB$lz8#1(1$jbC#1#0(2(2^^/
WithTop.decidableLE._proof_3 2 X2$q6.P$im1#2#1#0(3(2/4$kA.P!X2(2/
WithTop.decidableLT._proof_3 1 q1!k1/
WithTop.distribLattice._proof_1 7 qB$nZ1.r3._3.Y8.Y8(4/p6$rc1.W6.f6.f7.yD(4/X4$nZ1.W6.f6.hK.f7(4/\
i5!wQ/m5$nZ1.W6.f6.lV.lV(4/f3$rc1.eC.nC.zU.xX1(4/n3$nZ1.eC.nC.dc1.zU(4/
WithTop.image_coe_Iic 1 l6!e6/
WithTop.instIsBotZeroClass 1 f3!d3/
WithTop.instMonoidWithZero._proof_4 1 vB!nB/
WithTop.instNonUnitalNonAssocSemiring._proof_1 8 X9$ea1.b1.r1.n5#3#0(5/yG$gf6#D.qF.jI#4.rM#2(6/W4\
#0/S#1/q3$rP.i7.oR.vW1!eY1.cS(5/O$rP.i7.oR.vW1!eY1#4(5/9$rP.i7.oR.vW1!eY1#3(5/iC$zc5#D#B#6#3#1(5/
WithTop.instNonUnitalNonAssocSemiring._proof_2 8 f9$rP.b1.r1#4#0.q5(5/yG$gf6#D.yF.rI#4.zM#2(6/Y4#\
0/S#1/j3$ea1.w6.wR.jS.XX1!jY1(5/P$ea1.w6.wR#5.XX1!jY1(5/A$ea1.w6.wR#4.XX1!jY1(5/lC$jl2#D#B#3#1#6(\
5/
WithTop.instOrderBot._proof_1 1 y2!w2/
WithTop.instOrderedSub 1 Y8$r3.y5$nw1#A#8.w5(3(2/
WithTop.instPartialOrder._proof_1 5 mE$q6.m8$im1#6.o7#1(3(2/l6$q6.ZH$im1#6.o7#2(3(2/O!oL/w7$ca4#7\
#3#1.w7(4/n4$ca4#7#1#3.w7(4/
WithTop.instPreorder._proof_1 1 j2!h2/
WithTop.instPreorder._proof_2 8 Y7$ze1.g5(1/v2$ze1.a9(1/d8$q6.gC$im1#8.n1#2(3(2/sE$q6.fT$im1#8.n1\
#3(3(2/J!eX1/l8$uh2.sY1$Y5!zf1(3/F$lg1.sY1(1/o8$q6.ii1$im1#9._2#2(3(2/
WithTop.instPreorder._proof_4 4 e7$ZR.f4.l4!l5$ftB.i4(1(4/e4$r3.W9$im1#6.c3#1(3(2/c4$q6.cE$im1#6.\
c3#2(3(2/E$q6.gE$qF.fE!ZG(2(2/
WithTop.instSemigroupWithZero._proof_1 10 fK#3/L#2/Z2$en3.eF.qF.tG!YM#6#5#3#2(8/nI#5/0!rf1/n1#2/0\
!eh1/A$en3.sW1.YX1.cY1!zc1.cX1.eX1!sf1!fh1(8/8!rh1/Y4!ul1/
WithTop.instSuccOrder._proof_4 3 oC!nC/K$gs9#9.h7#7#3!cD(5/0$Y1.a9.oA!dB!dD(4/
WithTop.instWellFoundedLT 4 s9!r9/Y2$wy5.p5.p5,vAH^!XB(3/z4$wy5.tE.tE,aGH^!gG(3/b1$wV.xE.xE,lEH^!\
iH(3/
WithTop.isGLB_sInf 1 h3;f3F/
WithTop.isGLB_sInf' 6 n6$q6.s3$qF.r3#0(2(2/a1$km3.a1.t3.j3.Z4.z3.h3.q4!s6(8/_F$WXB#C.jM#1.fL!XC$_\
WB#C.uM#1(3(6/0$Y1.iL.mL!_L!rN(4/Y7$iwC.~F.aU.iU#1!XC(5/y5!ra1/
WithTop.isLUB_sSup 2 t7$ZvC#3.b2(2/s1$r3.s8$YdC.W1.q8.~8(3(2/
WithTop.isLUB_sSup' 1 cH!aH/
WithTop.le_coe_iff 1 y5$i3.M.g1!q5(3/
WithTop.le_iff_forall 8 uA$r3.x4$nw1#5#4.f4(3(2/o8$r3.uE$nw1#6#5.vD(3(2/x1$gd4#7.aL#2(3/G$lg1.bK(\
1/w6$q6.gO$im1#6#5#2(3(2/a2!nU/z7$ca4#7#3#1#6(4/t1$gd4#8.rb1#2(3/
WithTop.le_of_add_le_add_left 1 sD$q6.bC$pj3#D#8#1(3(2/
WithTop.le_of_add_le_add_right 2 h9$c6$r1$Z2.e8.e8(2.e8(2.n8$ii1.e8.e8(2$eq2.e8(1(4/X3$qI.YB.YB,k\
BH^$pj3#D#8.WB(3(3/
WithTop.lt_iff_exists_coe 1 b6$ZR.u2.e3!e4$kA.e3!~5(2(4/
WithTop.lt_iff_exists_coe_btwn 1 z4$i5.Z1.W2.w1!m3!y4(5/
WithTop.lt_top_iff_ne_top 2 a4$ZR.a2.e2!e3$qF.k3$xA.D.q1(2(2(4/u2$nT.g5.j5!X6!p6(4/
WithTop.mul_eq_top_iff 4 s9$r3.s6!n9(2/R$r3.Y7!kA(2/u8$w_3.~6.y6;iFE(3/m5!qO/
WithTop.mul_left_strictMono 1 iG!bG/
WithTop.mul_lt_top 3 x3$x1.j3.m3!t3#1(4/G$x1._3.X4!e4#0(4/1$Y1.b2.g2!W3!j4(4/
WithTop.mul_right_strictMono 1 hG!aG/
WithTop.mul_top 1 g4!Z4/
WithTop.not_top_le_coe 1 X7$kA.P!y6(2/
WithTop.not_top_lt 1 o7$kA.N!j7(2/
WithTop.semilatticeInf._proof_3 2 p8$nw1#4,v7E,k4E(3/~1$da4#6.u7.dA(3/
WithTop.semilatticeInf._proof_4 2 r5$da4#5.m5.v4(3/d2$da4#6.u7.a6(3/
WithTop.semilatticeInf._proof_5 8 XA$ze1.s8(1/x4$ze1.pD(1/a3$q6.hH$im1#8.kD#2(3(2/G!lI/g4$q6.mL$i\
m1#9.iC#1(3(2/9$q6.pM$im1#9.iC.nM(3(2/g4$ze1.tQ(1/o2$ze1.aT(1/
WithTop.semilatticeSup._proof_1 1 h5$gXB#5#4.x3.x3(4/
WithTop.semilatticeSup._proof_2 2 h5$Y1$b3.L$bw5#5,z7F(2.w3.a4(4$K.L.a4.w3(3$dw5#5,z7F.a4(3!w4(4/\
f5$Y1$b3.p2$bw5#6.z7(2.k3.x9(4$K.p2.x9.k3(3$dw5#6.z7.x9(3!fA(4/
WithTop.semilatticeSup._proof_3 7 bA$r3.e9$nw1#7,lCF.c9(3(2/z3$q6.qC$im1#8.lC#1(3(2/m5$r3.uI$nw1#\
8.lC.sI(3(2/p3$q6.mL$im1#9.xC#1(3(2/n1!sO/t4$r3.XT$nw1#8.lC.~S(3(2/d6$r3.XZ1$nw1#9.xC.~Y1(3(2/
WithTop.sub_eq_top_iff 1 Y6$Xz5.v2(1/
WithTop.succ_coe_of_not_isMax 1 f2$pmC#5.i1.l1#1$li5#5.i1#3#1#0(5(5/
WithTop.sum_ne_top 1 r4$i3.Z1.~1!j4(3/
WithTop.top_le_iff 2 v2$ZR.e1.h1!h2!o2(4/l1$nT.z2.W3!_3$xA.E.O(2(4/
WithTop.top_mul 1 g4!Z4/
WithTop.total_le 2 X8$mM,z2E,W3E$nw1#5#4#1(3(3/j2$WQ.k9.m9$nw1#7#6.i9(3(3/
WithTop.untopD_eq_self_iff 1 d3$i3.F.W1!~2(3/
WithTop.untopD_zero_mul 6 s9$h7#5.g8.y2!l9(4/1!t9/v5$h7#6.fE.X5!iF(4/1!pF/iF$h7#B.vT.ZP!xU(4/u5!v\
a1/
WithZero.coe_lt_coe 1 W9$i3.M.R!u8(3/
WithZero.decidableLE._proof_4 2 g2$vdB.A.G.W1.L$rXB#2#1#0(3(5/4$kA.X1!g2(2/
WithZero.decidableLT._proof_3 1 X2$kA.V!y1(2/
WithZero.exp_lt_exp 1 x3$ym3.D#3.M#2.T.R#0#1$hw5#3#2#0#1(4$hw5#3#2#1#0(4(A/
WithZero.exp_ne_zero 1 f2$oXB.8.Z1(2/
WithZero.instInvolutiveInv._proof_1 1 X3$ccC#2#1(2/
WithZero.instLinearOrderedCommMonoidWithZero._proof_2 1 e2;a2F/
WithZero.lift'._proof_2 1 _6$qb3#8#7._1.Z2#4#1#0(7/
WithZero.lift'._proof_3 1 p4$jY2#4#3.r1.w1#0(5/
WithZero.lift'._proof_4 1 tB$qb3#9#8.w6.~6#4#1#0(7/
WithZero.lift'._proof_5 1 vA$qb3#9#8.x5.W6#4#1#0(7/
WithZero.map'_strictMono 1 yE$qI.YA.YA,mCH^$fa4#8#6#0(3(3/
WithZero.semilatticeInf._proof_3 7 kA$p4.v9$ea4#7.Y9.u9(3(2/f4$p4.uD$ea4#8.iD.tD(3(2/n3$p4.vH$ea4\
#8.iD.uH(3(2/y3$exC.m4.v4._4!ZL.iL(5/a5$qI.iP.iP,wPH^$vx2#8.iD#3(3(3/t3$qI.xO.xO,WTH^$vx2#9.XL#4(\
3(3/Z3$qI.xO.xO,mX1H^$vx2#9.XL#4(3(3/
WithZero.semilatticeSup._proof_5 6 ~A$ze1.p9(1/j3$ze1.dD(1/Y4$ze1.cH(1/k4$ze1.wL(1/b5$qI.qQ.qQ,WR\
H^$vx2#8.~D#3(3(3/w6$qI.~Q.~Q,_W1H^$vx2#9.rL#4(3(3/
WithZero.withZeroUnitsEquiv_strictMono 3 qF$qI.yB.yB,XEH^$fa4.h2.g3.oB(3(3/p9$qI.kN.kN,xNH^$fa4.k\
4.b8.iN(3(3/s5!tU/
WithZeroMulInt.toNNReal._proof_1 1 s9!l9/
WithZeroMulInt.toNNReal._proof_2 7 _8$ju2.J.x5.g6!v8#2#1#0(7/_3$x6$g3$E$g3$g3$g3.fC.v7.e8(6.XC$cN\
$g3._B.v7!sB.e8(5(4/j1$x6$g3$E$g3$g3$g3.fC.v7.e8(6.XC$qM$g3._B.v7.e8!rD(5(4/b8$q_2$g3.XK#6#5.uH.b\
8(6/eF!vb1/w2!le1/6$yx1.Z3.I$2.l3.o3.WG._M!ve1(8/
WithZeroMulInt.toNNReal_le_one_iff 2 r2$le2#2#0(2/k1$le2#2#0(2/
WithZeroMulInt.toNNReal_lt_one_iff 2 l2$le2#2#0(2/k1$le2#2#0(2/
WithZeroMulInt.toNNReal_strictMono 1 h7$qI.b4.b4,h5H^$qXB.Q.g1#2(3(3/
WittVector.IsPoly.comp 4 oF#3#2#1._7(3/W1#7#3#2#1(3/3$jo4.X4.z1.a4.k4.bF.qD!qG.sD(8/V&oh3#2#1.~E.\
eF!oF.XH.uD!mH!vG(9/
WittVector.IsPoly.comp₂ 3 ZJ#4#3#2.wA(3/a1#8#4#3#2#1(4/3$jo4.yE.c6.~E.cF.pI.ZH!fK.bH(8/
WittVector.IsPoly.ext 3 fa1$Wz2#9#9$S^.~V#5#4#3(6/q5#9.cM.wT.wU(3/z3#6.cM.wT.wU(3/
WittVector.IsPoly₂.diag 1 mH#4#3#2#1#1(4/
WittVector.IsPoly₂.ext 3 qc1$Wz2#9#9$S^.gY1#5#4#3(6/g6#A.rN.gV.xW1.bX1(4/nd1#7.rN.gV.xW1.bX1(4/
WittVector.add_coeff_zero 2 nC$tp3$2.x4#4$lH.p5.X2.W6.d6.Z7.v7.X8(B/x4&mn7#4#2.o1.d2.g2!aH(6/
WittVector.coeff_add_of_disjoint 2 oX1&rgA#B#A.uT(3/g2&dq8#B#A.xT.wT!bY1.uT!YZ1(7/
WittVector.dvd_sub_sum_teichmuller_iterateFrobeniusEquiv_coeff 4 zL!yL/jv1$nZ4$1.Zi2#5#2!gl2!si2(\
6/dE!oz2/m6&gj5#8#7.dW3.rM!mY3$vu1$1#8.yt2.ou2$1,k_2H^(5!gZ3.kW3!cY3.hu2!zX3.su2!uz2(D/
WittVector.eq_iterate_verschiebung 1 aI$au2#1#4.lF#0(4/
WittVector.eq_of_apply_teichmuller_eq 15 bs1$xj1.fV#C.Yp1.fp1#A.al1.rm1(7/t1$z_1.fV#C.wh1.ep1#A.p\
m1#1(7/n9$xj1._C#A.gS.nS#8.o~1#1(7/S$xj1._C#A.gS.nS#8.m~1.hI(7/Y2$z_1._C#A.YE.mS#8.hI#4(7/f1&ws6#\
A#9.p~1.WY2$~W2.oS._C.rS.wS#8$rW1._C$nR._C$rI._C$xI._C.gS(2(2(2#G(3(6!iY2.nZ2!la2$zj2#A$1#A.kZ2,d\
b1F#4(6!fb2#3.r~1(C/u1&xs6#A#9$~W2.oS._C.rS.wS#8.w~1(6.p~1.r~1!lX2.xw1!oW2.df1.bo1!po1!vb2.vb1!gv\
1.qb1.mz1!jd2!xu1(I/o4$xj1._C#A.gS.nS#7.o~1#1(7/K$xj1._C#A.gS.nS#7.m~1.hI(7/I$z_1._C#A.YE.mS#7.hI\
#4(7/P&ws6#A#9.th2.oi2$~W2.oS._C.rS.wS#7$rW1._C$nR._C$rI._C$xI._C.gS(2(2(2#G(3(6!wi2.ej2!jj2$zj2#\
A$1#A.kZ2,db1F#4(6!xj2#3.vh2(C/c1$xj1.fV#C.Yp1.fp1#9.al1.rm1(7/D$z_1.fV#C.wh1.ep1#9.pm1#1(7/P&vs6\
#A#9$~W2.oS._C.rS.wS#7.w~1(6.th2.vh2!bi2._f2!Xi2.wn2.nk2!yk2!dk2._Y1!uk2.ib1._d2!pf2!jm2(I/g2&us6\
#A#9$~W2.oS._C.rS.wS#8$y4._C._C._C$Z5._C$i6._C$W1._C.en1(2(2(2#2.cf1(6(6.zS.df1!xn1$~W2.oS._C.rS.\
wS#7$y4._C._C._C$Z5._C$i6._C$W1._C.en1(2(2(2#2.cf1(6(6.XZ1.wn2!co2._Y1!uk2.vb1!gv1.ib1._d2!pf2.qb\
1!~e2.yY1!Yo2.tb1!xm1!tm2!pd2(P/
WittVector.ext 1 l7$k2.~4.e5!m5$ld4$1.y5#5#2#0(5(4/
WittVector.factorPowSucc_comp_fontaineThetaModPPow 7 u7$au3#6#5.u6(3/7$au3#6#5.f6(3/_H$xaA#7.tA.X\
A.bO.dK.mA.rA(7/q7$au3#7#6.eX1(3/bF.mg1/y1$ln2.sS.ac1.be1.sj1.cn1.sn1!qo1.Zl1(8/Y3$ln2.sS.ac1.be1\
.sj1.cn1.sn1!qo1#0(8/
WittVector.fontaineThetaModPPow._proof_1 1 Z3$qj3.o1.W2(2/
WittVector.fontaineThetaModPPow_teichmuller 2 bP.dK/s1$ln2.u5.uF.wH.~L.nP.gM!vQ#0(8/
WittVector.fontaineTheta_teichmuller 1 jG!iG/
WittVector.frobenius._proof_3 2 XB$x_1.s2#3.c3.j3._3(5/x3$p4.y6!rE(2/
WittVector.frobenius._proof_5 2 bA$qn2.s2#3.c3.j3._3(5/y3$p4.s6!wD(2/
WittVector.frobeniusEquiv._proof_1 1 u4$qj3#6#4(2/
WittVector.frobeniusEquiv._proof_5 1 q4$qj3#5#3(2/
WittVector.frobeniusEquiv._proof_6 1 w4$qj3#5#3(2/
WittVector.frobeniusPolyAux._proof_1 1 Y1$axC#1#0(2/
WittVector.frobeniusPolyAux.eq_1 1 lA!gA/
WittVector.frobeniusPolyAux.eq_def 2 WG&uh9.g3.j3$w1$1,8H,w2H,vDH$1$E,8I,8I,8I,b5I$E,8I,8I,8I,b5I\
$a1,8I$1,8I,u5I,zDH$d1$1$1$1,f4I,uDI$M$1$1$1,Y2I#0,h2I(6(6(6$a1,8I$1,8I,u5I,aEH$M$1$1$1,Y2I#0,h2I\
(6(6(6$q2,X7I$2,a7I,g7I,l7I$X1$2$u1$E$1$1$1,w7I$t2$1$1$1,Z8I$gj1,uDI$M$1$1$1,Y2I#0,h2I(6(2$a1$1$1\
$1,W4I,qDI$d1$1$1$1,f4I,tDI$Yq2$1$hA,qDI$M$1$1$1,Y2I#0,h2I(6(4(6(6(6$a1$1$1$1,W4I,qDI$d1$1$1$1,f4\
I#0$Yq2$1$hA,qDI$M$1$1$1,Y2I#0,h2I(6(4(6(6(6(3(6(6^(5=.g3.j3$w1$1,8H,w2H,vDH$1$E,8I,8I,8I,b5I$E,8\
I,8I,8I,b5I$a1,8I$1,8I,u5I,~EH$d1$1$1$1,f4I,uDI$M$1$1$1,Y2I#0,h2I(6(6(6$a1,8I$1,8I,u5I,aEH$M$1$1$\
1,Y2I#0,h2I(6(6(6$q2,X7I$2,a7I,g7I,l7I$X1$2$u1$E$1$1$1,w7I$t2$1$1$1,Z8I$gj1,uDI$M$1$1$1,Y2I#0,h2I\
(6(2$a1$1$1$1,W4I,qDI$d1$1$1$1,f4I,tDI$Yq2$1$hA,qDI$M$1$1$1,Y2I#0,h2I(6(4(6(6(6$a1$1$1$1,W4I,qDI$\
d1$1$1$1,f4I#0$Yq2$1$hA,qDI$M$1$1$1,Y2I#0,h2I(6(4(6(6(6(3(6(6^(5=!_F(3/g6&vh9.W9(1/
WittVector.frobeniusPolyAux_eq 1 hG&us9.E.j2.iA!gC.Y8!YG(6/
WittVector.frobeniusPolyRat._proof_1 1 R$rm1#1#0(2/
WittVector.frobeniusPoly_zmod 6 uC$XO.V.O.v1.W2.d3.s5.e7(7/d2$cM.V.O.~4.Z4.d3.q5#2(7/a2$gB.V.O.v1\
.W2.d3.Z7.d7(7/w7&zn2#2#1$X1.C$cL.C$lA.C$u9.C$nJ.C.Z3(2(2(2(2#2(3!_O.rJ!xO(6/b1&yn2#2#1.lF.sJ!nK$\
q2.xI.C._I.ZJ.dJ$m1.C%0$i2.C$u2.C$zD.C._1(2(2(2(3(6!XP!cP.l4.nF(A/3&xn2#2#1.lA.~C!WF.nA.lF.nF!bH.\
g7!uC.l4!dQ(D/
WittVector.ghostComponentModPPow_teichmuller_coeff 2 mG$uXB#7#6#5#4#3(5/bA$ln2.nC.zJ.aG.YK.hP.sK!\
pQ#0(8/
WittVector.ghostComponent_verschiebungFun 3 fV&yh9#6#5.aR.gR.XD.jR.pR!uU(8/D&xh9#4#3.~G!bL.t3.p7.\
fO!ZP.eA!iV(A/2&wh9#4#3.c7.eA.t3.aB!wD.p7!vV(9/
WittVector.ghostComponent_zero_verschiebungFun 1 cM&jbA#3#2(2/
WittVector.init_add 4 o3!n3/cZ1$ve2#L.~Z1.ib1#0(4/i3$po1#K.id1.md1.lY1.~d1!pf1(6/f2$po1#L.jg1.mg1\
.~Z1.xX1!Xi1(6/
WittVector.init_mul 4 o3!n3/cZ1$ve2#L.~Z1.ib1#0(4/i3$po1#K.id1.md1.lY1.~d1!pf1(6/f2$po1#L.jg1.mg1\
.~Z1.xX1!Xi1(6/
WittVector.init_neg 3 W3!~2/jU$ve2#J.oU._V.qV(4/Y3$po1#J.vX1.zX1.oU.iY1!_Z1(6/
WittVector.init_nsmul 3 i3!h3/~U$ve2#K.mV.yW1.oW1(4/Y3$po1#K.tY1.xY1.mV.gZ1!ya1(6/
WittVector.init_pow 3 m3!l3/ZV$ve2#K.uV.aX1.wW1(4/Y3$po1#K.~Y1.ZZ1.uV.oZ1!ab1(6/
WittVector.init_sub 4 o3!n3/cZ1$ve2#L.~Z1.ib1#0(4/i3$po1#K.id1.md1.lY1.~d1!pf1(6/f2$po1#L.jg1.mg1\
.~Z1.xX1!Xi1(6/
WittVector.init_zsmul 3 j3!i3/_U$ve2#K.mV.yW1.oW1(4/Y3$po1#K.tY1.xY1.mV.gZ1!ya1(6/
WittVector.isAdicCompleteIdealSpanP 1 WP$Wi1.hK.hK,aIH^$bZ6#1(1(3/
WittVector.iterate_frobenius_coeff 18 c7&vs9#6#4.f5.i4!v6(5/tD!zK/u1!sM/Q!nN/g3!yQ/B!eR/i1!fR/b2!\
xU/r2!bW1/q1!cZ1/U!iZ1/Y5$WR#8.jF.gG.YE.tG.Xb1!Zf1!ef1(8/o2$Xf2.jL.xN(2/c1!_i1/3!Zj1/T!Yk1/8&vI#8\
#6.r9.YE!ek1.wC!hg1(7/1&yG#8#6.y9.yB!oC.r9!lk1(7/
WittVector.iterate_verschiebung_coeff_eq_zero 1 sN&rp1#2#6#0(3/
WittVector.iterate_verschiebung_iterate_frobenius 2 kD&wZ2#6#5#4#3#1.x4(6/qD&xZ2#8#7#6#5.lN#3.nM.\
XH!hP.ZH.fN(B/
WittVector.iterate_verschiebung_mul 1 wE&_n2#8#7#6#5.n3.q3._5!e6.d5.k5!nD.q5!zC.v5!eA!~B.h5!vE(I/
WittVector.iterate_verschiebung_mul_coeff 4 dQ&~z2#1#0(2/0$lX6$1$1#8^.~7.a4.fC!dQ(6/k2$WR#7.s4.~5\
.k7.a6.q7!nS!sS(8/9&_z2#7#5.w7.~5.a6!YR.gC!uQ.k7.q7!tS.b4.W8!aC!fQ(F/
WittVector.iterate_verschiebung_mul_left 1 pF&ph3#9#8#7#6.dC.j8#0!_C.e8!nF.e7!~B(C/
WittVector.ker_map_le_ker_mk_comp_ghostComponent 1 mc1$k2$YY7#8,ya1F,sX1F$ga4#6#8#3#1(4(4$uG,vX1F\
$Yn1,jb1F#8,lZ1F,ob1F,yZ1F$ga4#6#8#3#1(4(6,Yc1F(3$_mB#8#7,sX1F$ga4#6#8#3#1(4(4#2#1(1(4/
WittVector.le_coeff_eq_iff_le_sub_coeff_eq_zero 2 ZB#1.p9!YB(2/y9$io1.x1.s1.i2.v2(4/
WittVector.mapFun.one 4 kE$na2#7#6.s8.z8#2(5/YB&pz7#1(1/Y1$bX4#8#7.W6.d6#3(5/F&oz7#7#5$~W2.e6#8.h\
6.m6#3.fJ(6!qQ.yH!_Q.wH!pP(8/
WittVector.mapFun.zero 1 y8$bX4#6#5.W4.d4#1(5/
WittVector.map_frobeniusPoly 56 q9$kF.K.D.k1.r1(4/4$XO.K.D.k1.r1.n2.l4.X6(7/a2$gB.K.D.k1.r1.n2.y5\
.W6(7/h2$cM.K.D.o3.h7.n2.j4#2(7/jP$Zm1.pL._K._K.dT.dT.WM$tc2.pL$h1._K._K.zK.aL.aL.nL.nL.WM!ua1(B(\
7/k8$cjC._K._K.pL.WM.nU.nU$lx8.pL._K._K.gw4.gw4.WM$xbA.pL._K._K.dT.dT.WM$tc2.pL$h1._K._K.zK.aL.aL\
.nL.nL.WM.ua1(B(7(7.sf1.bg1.gg1(A/X2!hR/b4$WdC$h1$cn2.cn1.go1#1(5/xD$jc3#2._M(2/du1$c6.Zy3.cy3$bt\
1#4#1(2#0(4/rQ$gB.K.D.k1.r1.n2.sq4.Zr4(7/c1$gB.K.D.k1.r1.n2.pq4.rq4(7/d2$gW1$h1._K.aT.dT(4/Z1$yt2\
$h1$1.zK.jq4#6(5/W1$cM.K.D.o3.h7.n2.sw3.~p4(7/V$cM.K.D.o3.h7.n2.qw3#9(7/V$cM.K.D.o3.h7.n2.Xx3.yp4\
(7/lL$gW1$h1.D.oE.r1(4/j9&ra2$n8$h1.aI$E$2$2$2.uy5$X1$2$u1.yq4(3$X1$2$u1.Wr4(3(6(3.xu5.zu5!ez5.Y~\
4!oy5.pZ5(7/f2$c6.t~5.v~5$bt1.xw3#1(2#0(4/s5$pgC$1$WP#3#6.xb6(5/fG$di1$h1.dr6$kf1$h1$gG$eWA(3(3/u\
1$Xc6$h1.jN$Zg1#9$jy3$1#9.V$WP.Yo1$hv1$bx3#9#8(2(7(5/zQ$Xc6$h1.jN$Zg1#9$jy3$1#9.V$WP.Yo1$hv1$bx3#\
9#8(2(7(5/Xp1&xa2.jo5$a1$h1$1$h1.wp2.pZ5#1(6.pZ5$kW1$h1$cn2.pZ5#1(4._Y6$a1$h1$1$h1.wp2.pZ5.xY6(6.\
mY6$lk1$h1$cn2.pZ5.xY6.wq4(5.mo5$lk1$h1$cn2.pZ5#3#1(5(A/eB&wa2.tY6.wW6.hu5$lk1$h1$cn2.pZ5.~q4#6(5\
(4/X3&va2.jY6.wW6.tY6!en9.jo5.mo5.tW6.pZ5._Y6!~b9.iu5$_5$h1.wt5.hu5!Yp7(4$G$h1$re1.mY6(3$_5$h1.wt\
5.mY6!au6(4.Yn5(F/1&ua2.pZ5.iu5$G$h1$re1.tW6(3.Yn5.tY6._Y6!Yc6.jo5.mo5.wW6!hq9(B/0&ta2.Yn5$G$h1$r\
e1.f_5(3.zu5.pZ5$G$h1$re1.tW6(3.wW6!XY6.jo5.mo5.iu5!iq9(B/0&sa2.jo5.Yn5.mo5.iu5$G$h1$re1.f_5(3.zu\
5.pZ5!jq9.xu5!dW6(A/1$lw2$h1._K.oE.r1.WF.qo5.uo5!lq9(8/1&pa2.cc5.Zn5.sZ5.Zx4.Z~4.qZ5!nq9.aq4!co5(\
9/6&oa2.Wq4.oX5.lX5.aq4.tu4.Zx4.Z~4.ow3!qq9(9/0&na2.tu4.cc5.Z_4.Wq4.aq4.Zx4.ow3.Z~4!vq9.zp4$a1.D$\
1.D.kC.dZ4#1(6.cZ4$kW1.D.hC.dZ4#1(4$a1.D$1.D.kC.qZ5#1(6$a1.D$1.D.kC.cZ4#1(6$Xc2.D$yX1.D.YX5(2.ow3\
.cZ4#1(5$kW1.D.hC.qZ5#1(4$kW1.D.hC.cZ4#1(4(I/6&ma2.sZ5.zp4.Wq4.aq4.mq4.ow3.kt4.mt4.hr4!Wr9.vp4!fr\
5(C/1&la2.vp4.zp4.Wq4.aq4.mq4.ow3.kt4.mt4.hr4!Xr9.br4.fr4!ft4!mu4(E/5&ka2.vt3.bX4.bu3.tu3!er9.ka4\
(6/2&ja2.vt3.bX4.bu3.ka4.ri4.tu3!hr9(7/1&ia2.vt3.bX4.bu3.ka4.hu3.tu3!jr9(7/0&ha2.vt3.bX4.ka4.bu3.\
hu3.tu3!kr9(7/0&ga2.vt3.bX4.ka4.bu3.hu3.tu3!lr9(7/0!mr9/0&fa2.vt3.bX4.ka4.wb4.bu3.hu3.tu3!nr9(8/1\
&ea2.vt3.bX4.iX4.mX4.bu3.hu3.tu3!pr9(8/0&da2.vt3.bX4.iX4.mX4.bu3.hu3.tu3!qr9.yn3.zu3(A/7&ca2.tP$w\
1$1.D.pn3.jf1.lq3(5.hq3!_s3$w1$1.D.xm3.jf1.vo3(5$w1$1.D.xm3.jf1.yo3(5.kn3!_p3.~s1.ct1.oz1!sp3.Zo3\
!it3.tb3!ss3!yr9(H/7&ba2.~s1.ct1.oz1.tP.tb3!zr9.rc3(7/1&aa2.tP.qy1.tb3.oz1.ct1.~s1!bs9.rb3!ne3.ja\
3!mc3(B/5&Za2.tP.tW1.oz1.ct1.qy1.~s1!es9.qW1(8/7&Ya2.qW1.tP.tW1.oz1.ct1.rz1.oy1.qy1.~s1!qs9(A/4&X\
a2.qW1.tP.tW1.oz1.ct1.rz1.oy1.qy1.~s1!rs9(A/7&Wa2.qW1.tP.tW1.Xw1.~s1.ct1!Xt9(7/9&~Z2.tG.lF.gA.z2!\
gt9(5/1&_Z2.oC.lF.gA.z2!jt9.eA!jG(7/0&zZ2.m7.oC!gE.eA.gA.z2!kt9(7/1&yZ2.o7.eA.gA!_B.Z6.m7!v9.z2!l\
t9(9/
WittVector.map_frobeniusPoly.key₂ 9 m4&zS.k3#2!g4(3/~1&ao1.t5#3#0.z2!j6(5/w3$hX1$1$e8$WP$bf2(4/e2\
$WY9#6.s6!oC#4(4/X2$xc9#6#5.s6(3/h2$ga5.s6#6#5#3#1(5/0&X_2#5.s6#6!YH.mB$dI#6.s6(2(6/0$lb1.mB#5!ZH\
(3/A&W_2.X7._D!sE.t6#6.n7!jA#4.mB!qC#5!aH(C/
WittVector.mem_span_p_iff_coeff_zero_eq_zero 3 YP$qa4#0(1/d1$p4.xN#0(2/o6!yW1/
WittVector.mk_fontaineTheta 2 xV$ao4.yH.yG._G.pI.jM.pR.ZO#0(8/dB!mg1/
WittVector.mul_coeff_zero 1 gH&zG#4#2.o1.d2.g2!XH(6/
WittVector.mul_pow_charP_coeff_succ 3 q9&Wo2#8#7#6#5#3.o5(6/t1&~n2#7#5.t6.p6!~A.~5!~9(7/lG&yG#9#7\
.xH.zL!vM.qD!wR(7/
WittVector.mul_pow_charP_coeff_zero 3 oT&rp1#2#6#0(3/r1&hY2#E#C.~P!XV(4/1&qp1#E#C.bO.vO!vP!fV(6/
WittVector.oneIsPoly 4 vD$ik1.h1.XC.bC.pB.nC!dD(6/p2$tY4$2.h1#4$lH.z2.m3.t8.z8(8/1$eX4._8.h1#4.e9\
.uE.bF!jG(7/c6$ei1.h1.mL.pL.pB.nC!fM(6/
WittVector.one_coeff_eq_of_pos 2 j8$gi3$2.d1#4$lH.~1.p2.d2.w2(8/D&qp1#4#2.g4.~5!j6!n8(6/
WittVector.one_coeff_zero 2 _8$gi3$2.W1#2$lH.u1.i2.W2.p2(8/1$Yo5.q2.W1#2.Y3.f7.s7!_8(7/
WittVector.poly_eq_of_wittPolynomial_bind_eq 1 mA!lA/
WittVector.poly_eq_of_wittPolynomial_bind_eq' 3 uE$rm1#7#5(2/g1$ld4$1.xF.vA.ZC#1(5/iF&bc1#6.vH.YI\
#0$eH.yC.z5.XD.eD.dK$qf1$h1$1$qE#1(4(6.iI!ZT$eH.yC.z5.XD.eD.iT$qf1$h1$1$qE#1(4(6.lI!hV$eH.yC.z5.X\
D.eD$tZ5$1.f7$h1$qE$1$eH,yCH,z5H,XDH,eDH,iTH$ei6#8$h1$sN#0(4(6^(5.xE(6.kT!_U$eH.yC.z5.XD.eD$tZ5$1\
.f7$h1$qE$1$eH,yCH,z5H,XDH,eDH,dKH$ei6#8$h1$sN#0(4(6^(5.xE(6.hL!_R!eV!xS!xU!qR(K/
WittVector.pow_dvd_ghostComponent_of_dvd_coeff 2 oS$sn5$2#7$dB.iI.YR._K#1(7/aG$cu2.jh1#9!si1.fY1(\
4/
WittVector.select_add_select_not 21 ~A$ma2.z5#3.j6.q6.b7.r7.x7(7/cH$yt2$2$1.rK.lQ#1(5/D&xs9.WE$w1\
$1.sK.vK.aF$1$E,sKH,sKH,sKH,YLH$q2,uLH$2,xLH,~LH,XMH$a1$2$1$2,zOH$X1$2$u1#B(3#0(6(6$a1,sKH$1,sKH,\
nLH$qf1$2$1,rKH#0(4$a1$1$1$1,oJH#B$d1$1$1$1,yJH#1#0(6(6(6(6^(5!iP$w1$1.sK.vK.aF$1$E,sKH,sKH,sKH,Y\
LH$a1,sKH$1,sKH,nLH$q2,uLH$2,xLH,~LH,XMH$X1$2$u1#B(3(6#0(6$a1,sKH$1,sKH,nLH$qf1$2$1,rKH#0(4$a1$1$\
1$1,oJH#B$d1$1$1$1,yJH#1#0(6(6(6(6^(5!pS(5/m3$Zm1.ZD.gB.gB.xG.xG.mD.wZ1(7/q3$Wb2$2.gB.gB$lH.gC.XD\
.gC.XD(8/1$pa2.ZD.gB.gB.mD.xG.xG!wZ1(7/e6&ws9$w1$1.gB.nE.aF$1$E,gBH,gBH,gBH,uFH$a1,gBH$1,gBH,gGH$\
q2,yGH$2,~GH,bHH,gHH$X1$2$u1#B(3(6#0(6$a1,gBH$1,gBH,gGH$u5,gBH#8#0(1$s4#8#0(1(1$qf1$2$1$lH#0(4,bJ\
H(5$a1$1$1$1,oJH#B$d1$1$1$1,yJH#1#0(6(6(6(6^(5$w1$1.gB.nE.aF$1$E,gBH,gBH,gBH,uFH$a1,gBH$1,gBH,gGH\
$q2,yGH$2,~GH,bHH,gHH$X1$2$u1#B(3(6#0(6$a1,gBH$1,gBH,gGH$u5,gBH$R#8#0(1(1$s4$R#8#0(1(1(1$qf1$2$1$\
lH#0(4,bJH(5$a1$1$1$1,oJH#B$d1$1$1$1,yJH#1#0(6(6(6(6^(5$w1$1.gB.nE.aF$1$M,gBH,gBH,gBH,iIH$E,gBH,g\
BH,gBH,uFH$a1,gBH$1,gBH,gGH$q2,yGH$2,~GH,bHH,gHH$X1$2$u1#B(3(6#0(6$a1,gBH$1,gBH,gGH$u5,gBH#8#0(1$\
s4#8#0(1(1$qf1$2$1$lH#0(4,bJH(5$a1$1$1$1,oJH#B$d1$1$1$1,yJH#1#0(6(6(6(6$E,gBH,gBH,gBH,uFH$a1,gBH$\
1,gBH,gGH$q2,yGH$2,~GH,bHH,gHH$X1$2$u1#B(3(6#0(6$a1,gBH$1,gBH,gGH$u5,gBH$R#8#0(1(1$s4$R#8#0(1(1(1\
$qf1$2$1$lH#0(4,bJH(5$a1$1$1$1,oJH#B$d1$1$1$1,yJH#1#0(6(6(6(6(6^(5!nf1$w1$1.gB.nE.aF$1$E,gBH,gBH,\
gBH,uFH$a1,gBH$1,gBH,gGH$q2,yGH$2,~GH,bHH,gHH$X1$2$u1#B(3(6#0(6$M,gBH,gBH,gBH,iIH$a1,gBH$1,gBH,gG\
H$u5,gBH#8#0(1$s4#8#0(1(1$qf1$2$1$lH#0(4,bJH(5$a1$1$1$1,oJH#B$d1$1$1$1,yJH#1#0(6(6(6$a1,gBH$1,gBH\
,gGH$u5,gBH$R#8#0(1(1$s4$R#8#0(1(1(1$qf1$2$1$lH#0(4,bJH(5$a1$1$1$1,oJH#B$d1$1$1$1,yJH#1#0(6(6(6(6\
(6^(5!ag1$q2.ZD.gB.cD.mD.vD$w1$1.gB.vK.aF$1$E,sKH,sKH,sKH,YLH$a1,sKH$1,sKH,nLH$q2,uLH$2,xLH,~LH,X\
MH$X1$2$u1#B(3(6#0(6$a1,sKH$1,sKH,nLH$qf1$2$1,rKH#0(4$a1$1$1$1,oJH#B$d1$1$1$1,yJH#1#0(6(6(6(6^(5(\
6$w1$1.gB.nE.aF$1$q2,ZDH,gBH,cDH,mDH,vDH$E,sKH,sKH,sKH,YLH$a1,sKH$1,sKH,nLH$q2,uLH$2,xLH,~LH,XMH$\
X1$2$u1#B(3(6#0(6$a1,sKH$1,sKH,nLH$qf1$2$1,rKH#0(4$a1$1$1$1,oJH#B$d1$1$1$1,yJH#1#0(6(6(6(6(6^(5!f\
W1$q2.ZD.gB.cD.mD.aE$w1$1.gB.vK.aF$1$E,sKH,sKH,sKH,YLH$a1,sKH$1,sKH,nLH$q2,uLH$2,xLH,~LH,XMH$X1$2\
$u1#B(3(6#0(6$a1,sKH$1,sKH,nLH$qf1$2$1,rKH#0(4$a1$1$1$1,oJH#B$d1$1$1$1,yJH#1#0(6(6(6(6^(5(6$w1$1.\
gB.nE.aF$1$q2,ZDH,gBH,cDH,mDH,aEH$E,sKH,sKH,sKH,YLH$a1,sKH$1,sKH,nLH$q2,uLH$2,xLH,~LH,XMH$X1$2$u1\
#B(3(6#0(6$a1,sKH$1,sKH,nLH$qf1$2$1,rKH#0(4$a1$1$1$1,oJH#B$d1$1$1$1,yJH#1#0(6(6(6(6(6^(5!jc1.XE!r\
S.cE!fc1!ub1!df1(I/XB$gq2$1$jU#C$di1$1$jU$ne2$1$ZM$g5$yp1$tg2$1$df2$lQ$lz1$kz1(5(5(3.jS!cr1(6/r4$\
rm1#D#9(2/3$Wr1.bn1!_v1(2/0$bN.bn1!Xw1(2/h1&_s9.ct1!Zw1.fp1(3/1&zs9.mr1.hn1!Xt1$a1.gB$1.gB.gG$u5.\
gB.rm1$s4.rm1(1.zm1.bJ(5.bn1(6!lx1(5/y1&Wt9.fp1(1/1&~s9.mr1!Xy1$a1.gB$1.gB.gG$u5.gB.rm1$s4.rm1(1.\
zm1.bJ(5.bn1(6.hn1!kz1(5/5&ys9.jX1.dm1!tn1$a1.gB$1.gB.gG$u5.gB.Wd1$s4.Wd1(1.fX1.bJ(5.kS(6.lS!oz1$\
a1.gB$1.gB.gG$q2.yG$2.~G.bH.gH$X1$2$u1#C(3(6#1(6(7/b7$tp3$2.gB#4$lH.gC.c_1.XD.k_1.f~1.l~1.n~1(B/r\
3$Yd2.l_1.gB.o_1.y_1.fd2.tW2!ke2.k~1(8/e1$Yd2.l_1.gB.o_1.y_1.Zf2.WX2!tf2.k~1(8/m4$p~6.l_1.gB#4.y_\
1.f~1.o~1.k~1#0(8/0&Xt9#4#3.rX2.mc2!zc2.tX2.xe2!~e2.vW2!ne2.YX2!wf2.pX2!xa2.x~1!hk2(G/
WittVector.teichmuller._proof_4 3 ~J$eo3#8.s9$tm6$2.x9.h1$pt7#8$1$uY2(3(4.dA(4/t1$WR.qD.~E.YF.XL.\
aF.ZL!pL!sL(8/S$eo3.qD.iF.XG.xE(4/
WittVector.teichmuller_mul_pow_coeff_of_ne 1 hJ$bN.tC$Wr1.tC$ga9#A#3$jy3$1#A$_XB$1.kG(2$WP$Xs1$1$\
jz1(2$hv1$bx3#A#9(2(7(3(2(2/
WittVector.truncateFun_add 1 x7!q7/
WittVector.truncateFun_mul 1 x7!q7/
WittVector.truncateFun_neg 1 f6!Y6/
WittVector.truncateFun_nsmul 1 w6!p6/
WittVector.truncateFun_pow 1 Z7!y6/
WittVector.truncateFun_sub 1 x7!q7/
WittVector.truncateFun_zsmul 1 x6!q6/
WittVector.verschiebung._proof_3 2 yD&wY5#4#3.YC!ZD.WC!WD.k9!WB.q9!jC(A/q5&xY5#5#4.lI.xF.zF!bJ.nI\
.WG!fJ.lE$b4.k5.t4.n5.t5._5$d3.t4.t4.t4.fI#3#2(6(6!~G.nE!tI!oH(F/
WittVector.verschiebung_mul_frobenius 2 cP&zh9#4#3.cL!tM.hL.tN.vN!aO!uO(9/k6&_h9#5#4.vP.sQ.eT!uS.\
xP.gU.XR!nU.~Q!cV!YU(D/
WittVector.verschiebung_nonzero 1 e7$Wt1$1.Y7(2/
WittVector.verschiebung_shift 1 tG&kbA#3#0(2/
WittVector.wittAdd_zero 4 pJ$XO.i8.m9.t9.x9.fA.Y9.a9(7/z3$pk4$h1.mC.W6.~5.sC.h6.zC.xB.WE.sG.vG(B/\
a1$bX3.yB.yA.W6.fC.aE.pF.uE.tF!kO!rO(A/k3$XO.Y2.e4.v4.W5.o5.x3.Y4(7/
WittVector.wittMul_zero 3 tI$gB._7._8.b9.f9.t9.m8.o8(7/x4$bX3.pB.gA.w5.WC._D.jF.oE.nF!hN!oN(A/_2$\
gB.Y2.b4.p4.w4.i5.u3.~3(7/
WittVector.wittOne_pos_eq_zero 14 dG$iK.j9.dA.kA.oA.WB(5/_1$Wb2$h1.nB.a5.X5.wB.XC.r5.d6(8/1$pa2.Z\
C.nB.a5.kC.tG.WH!cI(7/i1$gH.b2.g3.x3.Y4.q4(5/YF$yt2$h1$1.X5.dX1#1(5/P$yt2$h1$1.X5.WR#2(5/v5$Zm1.e\
6.Y5.a5.qN.WH.r6.vi1(7/i3$Wb2$h1.Y5.a5.X5.n5.X6.r5.d6(8/1$pa2.e6.Y5.a5.r6.qN.WH!vi1(7/wE&rz7.er1!\
lw1.aq1(3/f5&tz7.~o1.lU!tW2(3/8!WX2/0&sz7.lU.~o1!fX2.qo1(4/2&qz7.lU.gU!hX2(3/
WittVector.wittOne_zero_eq_one 4 zF$iK.Y6.x6.Y7.c7.q7(5/_1$Wb2$h1.aA.s4.r4.jA.qA.z8.l9(8/1$pa2.sA\
.aA.s4.XB.jG.sG!yH(7/d2$iK.z1.z2.l3.s3.e4(5/
WittVector.wittZero_eq_zero 4 WI$gH.l6.i7.p7.t7.b8(5/m1$Wb2$h1.iA.x4.w4.oA.vA.b5.t9(8/k2$ap2$h1.x\
4.w4.iD.t9(5/Y1$gH._1.Z3.q3.x3.j4(5/
ZMod.algebra'._proof_1 1 mA!fA/
ZMod.card 1 n7&cc1.j3#2!m7.a3!g7(5/
ZMod.cast_add 1 oF!nF/
ZMod.cast_mul 1 lG!kG/
ZMod.cast_one 3 m8$fw6#9.k8#0(3/Y1$x6$1#6.i3$nc3#6#0(2(4/g2$ac5#2(1/
ZMod.cast_zero 1 sA!jA/
ZMod.instIsDomain 1 c1!T/
ZMod.intCast_zmod_eq_zero_iff_dvd 1 v5$jw6.7.K#0$jw5#0(1#1(5/
ZMod.ker_intCastAddHom 1 z9!s9/
ZMod.ker_intCastRingHom 3 e9$aiB$2.c3.n3$dB.t3.x3!~3.Y4#0(9/z2!~B/0!cC/
ZMod.mul_inv_eq_gcd 1 hG&ogA#1#0.l8.jA(4/
ZMod.natCast_eq_zero_iff 1 q5$hw6.6.M#0$jw5#0(1#1(5/
ZMod.nontrivial 1 ~5&za2.o4!g5.l4!_5!v5(5/
ZMod.pow_card 1 d2$rm1#2#1(2/
ZMod.pow_card_sub_one_eq_one 1 j3$rm1#3#2(2/
ZMod.val_one 1 x2&ZF.j1.x1!l2!w2(4/
ZeroMemClass.coe_eq_zero 1 n2$bvA#5.j1#0.~1(4/
_private.Batteries.Data.List.Basic.0.List.forall₂_cons.match_1_1 1 lG!YG/
_private.Batteries.Data.List.Basic.0.List.isChain_cons_cons.match_1_1 1 hG!_F/
_private.Batteries.Data.List.Count.0.List.count_singleton'._proof_1_1 2 h4!g4/T&Y1.h1.s1!r4(3/
_private.Batteries.Data.List.Perm.0.List.Nodup.perm_iff_eq_of_sublist.match_1_2 2 dD!wC/i7!fK/
_private.Batteries.Data.List.Perm.0.List.Nodup.perm_iff_eq_of_sublist.match_1_4 2 lD!YD/m7!rK/
_private.Batteries.Data.List.Perm.0.List.subperm_cons.match_1_5 2 mD!ZD/m7!sK/
_private.Batteries.Logic.0.heq_of_cast_eq.match_1_1 2 g8!z7/W1!g9/
_private.Factor.0.on_line 23 pK&zs6#I#G.sI.dE!iJ.mG.sB!kI!nK(9/0$Y1$F.n8$t2.n8.n8.n8.pE.sB.vB(6.b\
F(3$F.n8.sB.vB(3$hyB.n8.uD.sB.vB!dG(5!pK(4/0&ys6#I#G.jA.wB!fD!qK(6/ef1!zz1/d1&~s6#V#T.ly1.b_1.qx1\
#7.h_1!Y~1(8/h1&_s6#V#T.Wu1.ly1.st1!cv1.sv1.qx1.jv1!yw1!d~1.jp1.ms1(D/0$x1.yp1.Wp1!gq1!oW2(4/t6$x\
1._W2.vW2$XH.zW2.uW2!jX2(3!gd2(4/q9$yW8.ti2.hl2.Zk2!~m2(4/2$qfC$2.ff2.id2.Xg2#Y1!Yn2(6/1$brC$2$ba\
3.id2.qd2#Y1!an2(6/y7&Yt6.hp2#O.fp2.hq2.js2#4.jq2!yt2!tt2(9/4&Xt6.hp2#O.to2.fp2!cq2.vo2.hq2.jq2!Z\
r2.yo2.mr2!ds2.ro2!Wp2!Zv2(F/1&Wt6#D#R#C#Q!ev2(5/aA&bt6.p_2.pv2.mv2.WW3.yv2(5/3&at6.pz2.yv2.mv2.p\
v2!lZ3.Xx2.i_2._v2#N(9/0&Zt6.jv2.sv2.ix2!yw2.mv2.pv2!oZ3(7/z4$di1$2.tc3$jh1$2$hf2$2$Zk2(2$Yk2(3(3\
/Y2$XY2.gd3.cc3.jc3!qe3!pg3(5/y3&ct6#d1.zh3.sh3.hk3(4/_1$oX8.uk3.t3#Z1!lm3(4/~2$XY2#L#Z1#Y1#0!lp3\
(5/4&dt6.dn3.an3!pp3(3/
_private.Factor.0.small_aux 11 c9&_I$X1$2$u1.r5(3$X1$2$u1.u5(3$X1$2$u1.y5(3$_E.v5.y5#9(3.h5!j8.n5\
!v8.c5!f8(A/v2$bN#M!~B(2/v5&~I.tG.pG.mG#3(4/t1$F$2.pF.xD(3$hC,xDH&WJ,pFH#0$YI,BH#O#I(3(3(2^/D$k2.\
tJ.qJ!zJ#0(4/b3&XJ.nL.qL.kL#4(4/E$k2.jN.fN!oN#0(4/b8&YJ.jR$a1$2$1$2.y4.XE#M(6.vM#5.mR!WU(6/A$F$2.\
pF.xD(3$hC,xDH&ZJ,pFH#0,bEH$YI#Q#O#I(3$YI,BH#Q#K(3(5(2^/D$k2.iW1.fW1!nW1#1(4/z1$Y1.tW1.WX1$XH.sW1\
.~W1!xX1(3!nY1(4/
_private.Height.0.OAI.NumberTheory.Beal.Cyclic.Fiber.le_log_two 6 rG&tlA.r1$zO$0.b8$dP$gA$~O$gA$_\
O(2%vP$f7%4(5(3(2/m4&ulA.r1$zO$0.b8$dP$gA$~O$gA$_O(2%vP$f7%4(5(3(2/X3&xb2/W1&vlA.r1$zO$0.b8$dP$gA\
$~O$gA$_O(2%vP$f7%4(5(3(2/uo1&uz7._G.kH#2.gH.r1!zh2$fR$0%8$p2.cy1(4(7/jB&wlA.dN.lM#0.r1$zO$0.b8$d\
P$gA$~O$gA$_O(2%vP$f7%4(5(3.nP$zO$0.b8$dP$gA$~O$gA$_O(2%Y2$f7%2(5(3.pP!rl2;Yi2F(A/
_private.Height.0.OAI.NumberTheory.Beal.Cyclic.Fiber.power_jet 2 kG&_f8.vB#0(2/kG&~f8.s1.vB#0$fR$\
0%4$p2.wC(4(4/
_private.Height.0.OAI.NumberTheory.Beal.Cyclic.Fiber.power_jet._proof_1_3 1 wA&eq8.g2(1/
_private.Height.0.OAI.NumberTheory.Beal.Cyclic.Fiber.ν_min 2 XB&Y7.q5$X1$0$cL$0.f6(2.Z7(3!_9$_P$0\
.f6(2(4/1&kk1.k3.t2!z4!YB(4/
_private.Height.0.OAI.NumberTheory.Beal.Cyclic.Fiber.ν_order 3 dA$tQ/A$p4.z6!gA(2/u2$aM#2.w6!gD(3/
_private.Init.Core.0.Decidable.not_and_iff_or_not.match_1_1 1 a2#1#0#4(2/
_private.Init.Core.0.Subtype.ext.match_1_1 1 x9!k9/
_private.Init.Core.0.beq_of_eq.match_1_1 1 g3!z2/
_private.Init.Core.0.cast_heq.match_1_1 1 d3!w2/
_private.Init.Core.0.eqRec_heq.match_1_1 1 q3!d3/
_private.Init.Data.AC.0.Lean.Data.AC.evalList.match_1.eq_3 1 z8!s8/
_private.Init.Data.AC.0.Lean.Data.AC.removeNeutrals.match_1.eq_2 1 a7!z6/
_private.Init.Data.Fin.Basic.0.Fin.mlt 1 u2$bu2#2#3$fl2#1#3#0(3(3/
_private.Init.Data.Fin.Fold.0.Fin.foldr_loop 4 v5&sc5#7(1/0&lb7#7(1/h1!b7/r4&mb7#3#9#0(3/
_private.Init.Data.Fin.Fold.0.Fin.foldr_loop_succ 1 p3!i3/
_private.Init.Data.Fin.Lemmas.0.Fin.castSucc_castLE._proof_1 1 lC$1$1$~1$1$l6#1#0(4$R$~1$1$l6#2$M\
$1$1$1,JJ#1,SJ(6(4(1#0$ox3#3#2#1(3(1^^^^/
_private.Init.Data.Fin.Lemmas.0.Fin.forall_fin_zero.match_1_1 1 d1#0$y6.8#1(2$jZ1.8#1(2(2/
_private.Init.Data.Fin.Lemmas.0.Fin.forall_iff.match_1_1 1 a1#0$y6#3#1(2$jZ1#3#1(2(2/
_private.Init.Data.Fin.Lemmas.0.Fin.mul_one.match_1_1 1 l5;j5F/
_private.Init.Data.Fin.Lemmas.0.Fin.reverseInduction._proof_10 1 vC$j8.a9&hj5#2.f3#0$eN.d3#1(2(4(\
2/
_private.Init.Data.Fin.Lemmas.0.Fin.reverseInduction._proof_2 1 fE$k6$V$1$l2$1$W4$1$Z6$1$g5(2(2(2\
.w1.a1(4$V$1$l2$1$W4$1$Z6$1$g5(2(2(2.a1.w1(4$s5$jI$1$g5.w1.a1#0(5$V$1$l2$1$W4$1$Z6$1$g5(2(2(2.w1.\
a1(4$j8,a1H&Y3,w1H#0(2(2^$V$1$l2$1$W4$1$Z6$1$g5(2(2(2.a1.w1(4$j8,a1H&qe6,w1H#0#2(3(2^(6/
_private.Init.Data.Fin.Lemmas.0.Fin.reverseInduction._proof_4 1 vD$j8.y7&et6#2#4#1#0(4(2/
_private.Init.Data.Fin.Lemmas.0.Fin.reverseInduction._proof_6 1 yI$k6$V$1$l2$1$W4$1$Z6$1$g5(2(2(2\
.X2.e1(4$V$1$l2$1$W4$1$Z6$1$g5(2(2(2.e1.X2(4$s5$jI$1$g5.X2.e1#1(5$V$1$l2$1$W4$1$Z6$1$g5(2(2(2.X2.\
e1(4$j8$m1$1%0$q8%0(1(3&nb7,X2H#4#0#1(4(2^$V$1$l2$1$W4$1$Z6$1$g5(2(2(2.e1.X2(4$j8$m1$1%0$q8%0(1(3\
&f_2#4,X2H#0#3(4(2^(6/
_private.Init.Data.Fin.Lemmas.0.Fin.reverseInduction._proof_8 1 wD$j8.f6&nn7#2#4#1#0(4(2/
_private.Init.Data.Fin.Lemmas.0.Fin.reverseInduction_castSucc_aux 2 kY1$Yc1$1.ZQ(2/m4!_c1/
_private.Init.Data.Fin.Lemmas.0.Fin.reverseInduction_castSucc_aux._proof_1_1 1 c9$j8.J&Y3.w2#0(2(\
2/
_private.Init.Data.Fin.Lemmas.0.Fin.reverseInduction_castSucc_aux._proof_1_4 1 fH$k6$V$1$l2$1$W4$\
1$Z6$1$g5(2(2(2.p1#4(4$V$1$l2$1$W4$1$Z6$1$g5(2(2(2#4.p1(4$s5$jI$1$g5.p1#4#1(5$V$1$l2$1$W4$1$Z6$1$\
g5(2(2(2.p1#4(4$j8$m1$1%0$q8%0(1(3&zp1,p1H#5#0#1(4(2^$V$1$l2$1$W4$1$Z6$1$g5(2(2(2#4.p1(4$j8$m1$1%\
0$q8%0(1(3&ux3#5,p1H#0#3(4(2^(6/
_private.Init.Data.Fin.Lemmas.0.Fin.reverseInduction_castSucc_aux._proof_1_5 1 kG$k6$V$1$l2$1$W4$\
1$Z6$1$g5(2(2(2.l1#3(4$V$1$l2$1$W4$1$Z6$1$g5(2(2(2#3.l1(4$s5$jI$1$g5.l1#3#1(5$V$1$l2$1$W4$1$Z6$1$\
g5(2(2(2.l1#3(4$j8$m1$1%0$q8%0(1(3&Wg8,l1H#4#0#1(4(2^$V$1$l2$1$W4$1$Z6$1$g5(2(2(2#3.l1(4$j8$m1$1%\
0$q8%0(1(3&Xg8#4,l1H#0#1(4(2^(6/
_private.Init.Data.Fin.Lemmas.0.Fin.subsingleton_iff_le_one.match_1_5 1 f9$j8.J&~h9#1#0(2(2/
_private.Init.Data.Fin.Lemmas.0.Fin.succ_ne_zero.match_1_1 1 q4#0$y6#4#2(2$jZ1#4#2(2#1(3/
_private.Init.Data.Int.DivMod.Bootstrap.0.Int.add_mul_ediv_right.match_1_3 1 d8!w7/
_private.Init.Data.Int.DivMod.Bootstrap.0.Int.dvd_trans.match_1_1 2 cB!vA/S!uB/
_private.Init.Data.Int.DivMod.Bootstrap.0.Int.emod_emod_of_dvd.match_1_1 1 l5!Y5/
_private.Init.Data.Int.DivMod.Bootstrap.0.Int.emod_eq_zero_of_dvd.match_1_1 1 v5!i5/
_private.Init.Data.Int.DivMod.Bootstrap.0.Int.emod_lt_of_pos.match_1_1 2 y7!l7/~1!v9/
_private.Init.Data.Int.DivMod.Bootstrap.0.Int.mul_ediv_assoc.match_1_1 1 t5!g5/
_private.Init.Data.Int.DivMod.Bootstrap.0.Int.neg_ediv_of_dvd.match_1_1 1 t5!g5/
_private.Init.Data.Int.DivMod.Bootstrap.0.Int.ofNat_dvd.match_1_7 1 ~6!o6/
_private.Init.Data.Int.DivMod.Lemmas.0.Int.dvd_add.match_1_1 2 eA!x9/T!xA/
_private.Init.Data.Int.DivMod.Lemmas.0.Int.dvd_sub.match_1_1 2 eA!x9/T!xA/
_private.Init.Data.Int.DivMod.Lemmas.0.Int.ediv_eq_neg_one_of_neg_of_le._proof_1_3 1 iA$j8.D&ax5#\
1#0(2(2/
_private.Init.Data.Int.DivMod.Lemmas.0.Int.ediv_eq_neg_one_of_neg_of_le._proof_1_4 1 eB$j8$m1$1%0\
$q8%0(1(3&vz7#3#2#1#0(4(2/
_private.Init.Data.Int.DivMod.Lemmas.0.Int.ediv_eq_neg_one_of_neg_of_le.match_1_1 1 u6;l6E/
_private.Init.Data.Int.DivMod.Lemmas.0.Int.ediv_eq_one_of_neg_of_le._proof_1_3 1 zD$hC.G&fq8.g1.f\
3#0.uD$aJ#3(1(5(2/
_private.Init.Data.Int.DivMod.Lemmas.0.Int.ediv_eq_one_of_neg_of_le._proof_1_4 1 v9$j8.D&ax5#1#0(\
2(2/
_private.Init.Data.Int.DivMod.Lemmas.0.Int.ediv_eq_one_of_neg_of_le._proof_1_5 1 eB$j8$m1$1%0$q8%\
0(1(3&vz7#3#2#1#0(4(2/
_private.Init.Data.Int.DivMod.Lemmas.0.Int.ediv_eq_one_of_neg_of_le.match_1_1 1 f6;~5E/
_private.Init.Data.Int.DivMod.Lemmas.0.Int.ediv_le_iff_le_mul._proof_1_1 1 mM$2$2$2$R$r1$V$2$sF#1\
$M$2$2$2,GJ$E$2$2$2,PJ#0#2(6$E$2$2$2,PJ,c1J#2(6(6(4$V$2$sF#1$M$2$2$2,GJ$E$2$2$2,PJ#0#2(6#2(6(4(2(\
1#0$cB$V$2$sF#2$M$2$2$2,GK$E$2$2$2,PK#1#3(6$E$2$2$2,PK,c1K#3(6(6(4$V$2$sF#2$M$2$2$2,GK$E$2$2$2,PK\
#1#3(6#3(6(4$V$2$sF#2$M$2$2$2,GK$E$2$2$2,PK#1#3(6$E$2$2$2,PK,c1K#3(6(6(4&gjA#3#2#4#0(4^$V$2$sF#2$\
M$2$2$2,GK$E$2$2$2,PK#1#3(6#3(6(4&hjA#3#2#4#0(4^(4(1^^^^/
_private.Init.Data.Int.DivMod.Lemmas.0.Int.ediv_nonneg.match_1_1 2 p9!c9/M!dA/
_private.Init.Data.Int.DivMod.Lemmas.0.Int.emod_lt_of_neg._proof_1_3 1 wB$hC.G&Xo2.X3#0$aJ#2(1(3(\
2/
_private.Init.Data.Int.DivMod.Lemmas.0.Int.emod_two_eq._proof_1_1 1 cT$2$R$Z2$F$2$k1$2$2$2,CH#0,M\
H(6,SH(3$F$2$k1$2$2$2,CH#0,MH(6,Y1H(3(2(1$~1$2$qA,SI$k1$2$2$2,CI#1,MI(6(4$vX8#1,MI,a8I,r8I#0=(3$V\
$2$sF$k1$2$2$2,CJ#2,MJ(6,MJ(4$gx4#2,MJ,fMJ&oG#0=(3$~w4$2$R$Z2$F$2#0,SL(3$F$2#0,Y1L(3(2(1$~1$2$qA,\
SM#1(4$V$2$sF#2,MN(4$s5|||^$k1$2$2$2,CK#3,MK(6$1$R$Z2$F$2$yP#0(1,SL(3$F$2$yP#0(1,Y1L(3(2(1$~1$2$q\
A,SM$yP#1(1(4$V$2$sF$yP#2(1,MN(4$kc3$1$R$Z2$F$2$yP#0(1,SP(3$F$2$yP#0(1,Y1P(3(2(1$~1$2$qA,SQ$yP#1(\
1(4$V$2$sF$yP#2(1,MR(4$s5|||^#3$R$Z2$F$2$yP,Y9O(1,SO(3$F$2$yP,Y9O(1,Y1O(3(2(1$~1$2$qA,SP$yP,Y9P(1\
(4$V$2$sF$yP,Y9Q(1,MQ(4#2$WQ$F$2$yP,Y9R(1,SR(3$F$2$yP,Y9R(1,Y1R(3$eW2$2$yP,Y9R(1(2(3(1^^^$1$R$Z2$\
F$2$yP$M$1$1$1$p8$1$hB(2#0,dAP(6(1,SP(3$F$2$yP$M$1$1$1$p8$1$hB(2#0,dAP(6(1,Y1P(3(2(1$~1$2$qA,SQ$y\
P$M$1$1$1$p8$1$hB(2#1,dAQ(6(1(4$V$2$sF$yP$M$1$1$1$p8$1$hB(2#2,dAR(6(1,MR(4$kc3$1$R$Z2$F$2$yP$M$1$\
1$1$p8$1$hB(2#0,dAT(6(1,ST(3$F$2$yP$M$1$1$1$p8$1$hB(2#0,dAT(6(1,Y1T(3(2(1$~1$2$qA,SU$yP$M$1$1$1$p\
8$1$hB(2#1,dAU(6(1(4$V$2$sF$yP$M$1$1$1$p8$1$hB(2#2,dAV(6(1,MV(4$s5|||^#3$R$Z2$F$2$yP$M$1$1$1$p8$1\
$hB(2,Y9S,dAS(6(1,SS(3$F$2$yP$M$1$1$1$p8$1$hB(2,Y9S,dAS(6(1,Y1S(3(2(1$~1$2$qA,ST$yP$M$1$1$1$p8$1$\
hB(2,Y9T,dAT(6(1(4$V$2$sF$yP$M$1$1$1$p8$1$hB(2,Y9U,dAU(6(1,MU(4#2$mM$F$2$yP$M$1$1$1$p8$1$hB(2,Y9V\
,dAV(6(1,SV(3$F$2$yP$M$1$1$1$p8$1$hB(2,Y9V,dAV(6(1,Y1V(3&yp1(3(1^^^$1$R$Z2$F$2$yP$M$1$1$1$p8$1$hB\
(2$M$1$1$1$p8$1$hB(2#0,dAT(6,dAT(6(1,ST(3$F$2$yP$M$1$1$1$p8$1$hB(2$M$1$1$1$p8$1$hB(2#0,dAT(6,dAT(\
6(1,Y1T(3(2(1$~1$2$qA,SU$yP$M$1$1$1$p8$1$hB(2$M$1$1$1$p8$1$hB(2#1,dAU(6,dAU(6(1(4$V$2$sF$yP$M$1$1\
$1$p8$1$hB(2$M$1$1$1$p8$1$hB(2#2,dAV(6,dAV(6(1,MV(4$xk3$V$1$o4$M$1$1$1$p8$1$hB(2$M$1$1$1$p8$1$hB(\
2#3,dAW1(6,dAW1(6%2(4$s5$x1$V$2$sF$X1$2$u1$M$1$1$1$p8$1$hB(2$M$1$1$1$p8$1$hB(2#3,dAW1(6,dAW1(6(3$\
X1$2$u1%2(3(4$V$1$o4$M$1$1$1$p8$1$hB(2$M$1$1$1$p8$1$hB(2#3,dAW1(6,dAW1(6%2(4$uu3$M$1$1$1$p8$1$hB(\
2$M$1$1$1$p8$1$hB(2#3,dAW1(6,dAW1(6%2(2#0(4$Y1$R$V$1$o4$M$1$1$1$p8$1$hB(2$M$1$1$1$p8$1$hB(2#3,dAW\
1(6,dAW1(6%2(4(1$~1$1$l6%2$M$1$1$1$p8$1$hB(2$M$1$1$1$p8$1$hB(2#3,dAW1(6,dAW1(6(4$yx3$M$1$1$1$p8$1\
$hB(2$M$1$1$1$p8$1$hB(2#3,dAW1(6,dAW1(6%2(2$Zu2$m1$1%2$q8%2(1(3#3(2(4(4^^^^#2#1#0(7^^^^#2#1#0(7^^\
^^$1$R$Z2$F$2$gX1#0(1,SL(3$F$2$gX1#0(1,Y1L(3(2(1$~1$2$qA,SM$gX1#1(1(4$V$2$sF$gX1#2(1,MN(4$xk3$~1$\
2$qA,SO$gX1#3(1(4$s5#1$x1$~1$2$qA,SO$gX1#3(1(4$s5$wY8#3(1(3(4^^^^#2#1#0(7==^^/
_private.Init.Data.Int.DivMod.Lemmas.0.Int.le_of_dvd.match_1_1 2 k9!X9/n2!zB/
_private.Init.Data.Int.DivMod.Lemmas.0.Int.mul_ediv_mul_of_pos.match_1_3 3 nE!aE/g3!nH/T!lI/
_private.Init.Data.Int.DivMod.Lemmas.0.Int.natAbs_ediv._proof_1_3 1 a8$hC.C&ij5.y2#0._3(3(2/
_private.Init.Data.Int.DivMod.Lemmas.0.Int.natAbs_ediv._proof_1_4 1 eQ$k6$V$2$l2$2$W4$2$Z6$2$WB(2\
(2(2.l2.I(4$V$2$l2$2$W4$2$Z6$2$WB(2(2(2.I.l2(4$s5$jI$2$WB.l2.I#4(5$V$2$l2$2$W4$2$Z6$2$WB(2(2(2.l2\
.I(4$hC,IH&cJ,l2H#0,aFE(3(2^$V$2$l2$2$W4$2$Z6$2$WB(2(2(2.I.l2(4$hC,IH&m_2,l2H#0#1(3(2^(6/
_private.Init.Data.Int.DivMod.Lemmas.0.Int.natAbs_tdiv.match_1_1 7 cA$wX8.X7(1/c4!WE/e3!hH/L!fI/x\
3!bM/Y1!eN/H!wN/
_private.Init.Data.Int.DivMod.Lemmas.0.Int.natCast_dvd_natCast.match_1_1 1 o5$c6.l5$s5$ja4#2(1#1(\
4/
_private.Init.Data.Int.DivMod.Lemmas.0.Int.natCast_eq_zero._proof_1_1 1 dH$1$R$r1$F$2$X1$2$u1#0(3\
,JH(3$F$1#0,SH(3(2(1#0$bZ8#1%0(2(1^^/
_private.Init.Data.Int.DivMod.Lemmas.0.Int.neg_ediv._proof_1_1 1 cD$k6$V$2$l2$2$W4$2$Z6$2$WB(2(2(\
2.W2.Z2(4$V$2$l2$2$W4$2$Z6$2$WB(2(2(2.Z2.W2(4$s5$jI$2$WB.W2.Z2#0(5$V$2$l2$2$W4$2$Z6$2$WB(2(2(2.W2\
.Z2(4$hC,v2H&gq8,_1H#0(2(2^$V$2$l2$2$W4$2$Z6$2$WB(2(2(2.Z2.W2(4$hC,v2H&hq8,_1H#0(2(2^(6/
_private.Init.Data.Int.DivMod.Lemmas.0.Int.neg_ediv._proof_1_2 1 q8$hC.B&lW9.z2#1#0(3(2/
_private.Init.Data.Int.DivMod.Lemmas.0.Int.neg_ediv._proof_1_3 1 WD$hC._3&Wi9.~2#2#1#0(4(2/
_private.Init.Data.Int.DivMod.Lemmas.0.Int.neg_ediv._proof_1_4 1 ~H$k6$V$2$l2$2$W4$2$Z6$2$WB(2(2(\
2#4.C(4$V$2$l2$2$W4$2$Z6$2$WB(2(2(2.C#4(4$s5$jI$2$WB#4.C#3(5$V$2$l2$2$W4$2$Z6$2$WB(2(2(2#4.C(4$hC\
,CH&l_2#5#0#1(3(2^$V$2$l2$2$W4$2$Z6$2$WB(2(2(2.C#4(4$hC,CH&m_2#5#0#2(3(2^(6/
_private.Init.Data.Int.DivMod.Lemmas.0.Int.neg_ediv._proof_1_5 1 lD$k6.b2.e2$s5.l2.b2$hC,w2H&lbA,\
~1H#0(2(2^.e2$hC,w2H&mbA,~1H#0(2(2^(6/
_private.Init.Data.Int.DivMod.Lemmas.0.Int.neg_ediv._proof_1_6 1 ZD$hC.t3&sp1._2#2#1#0(4(2/
_private.Init.Data.Int.DivMod.Lemmas.0.Int.neg_emod._proof_1_1 1 WP$k6$V$2$l2$2$W4$2$Z6$2$WB(2(2(\
2.k2.p2(4$V$2$l2$2$W4$2$Z6$2$WB(2(2(2.p2.k2(4$s5$jI$2$WB.k2.p2#0(5$V$2$l2$2$W4$2$Z6$2$WB(2(2(2.k2\
.p2(4$hC,m3H&_a2#3#2,d2H,i2H#0(5(2^$V$2$l2$2$W4$2$Z6$2$WB(2(2(2.p2.k2(4$hC,m3H&~a2,i2H#3#2,d2H#0(\
5(2^(6/
_private.Init.Data.Int.DivMod.Lemmas.0.Int.tdiv_eq_ediv_of_nonneg.match_1_1 1 y8$c6.v8$s5$ja4#2(1\
#0(4/
_private.Init.Data.Int.DivMod.Lemmas.0.Int.tmod_add_mul_tdiv.match_1_1 1 h3;f3F/
_private.Init.Data.Int.DivMod.Lemmas.0.Int.tmod_eq_zero_of_dvd.match_1_1 1 v5!i5/
_private.Init.Data.Int.Gcd.0.Int.pow_dvd_pow_iff._simp_1_1 1 U$ib4#1#0(2/
_private.Init.Data.Int.LemmasAux.0.Int.ble'_eq_true._proof_1_2 1 ~A$hC.T&xs4.p2.e5#0!wA.G!i4!o7(7\
(2/
_private.Init.Data.Int.LemmasAux.0.Int.ble'_eq_true._proof_1_3 1 cC$hC.T&yY5.u2.j5#0!XC.s2!n4!a8(\
7(2/
_private.Init.Data.Int.LemmasAux.0.Int.ble'_eq_true._proof_1_4 1 rM$1$1$R$r1$~1$1$l6#0#1(4$~1$2$q\
A$gX1#1(1$gX1#0(1(4(2(1#0$i5$~1$1$l6#1#2(4$~1$1$l6$XG#1(1$XG#2(1(4$~1$2$qA$gX1#2(1$gX1#1(1(4$wJ$~\
1$1$l6$XG#1(1$XG#2(1(4$~1$1$l6#1#2(4$_c9#1#2(2(3$i5$~1$1$l6$XG#1(1$XG#2(1(4$~1$2$qA$X1$2$u1$XG#1(\
1(3$X1$2$u1$XG#2(1(3(4$~1$2$qA$gX1#2(1$gX1#1(1(4$wJ$~1$2$qA$X1$2$u1$XG#1(1(3$X1$2$u1$XG#2(1(3(4$~\
1$1$l6$XG#1(1$XG#2(1(4$tu3$XG#1(1$XG#2(1(2(3$wJ$~1$2$qA$w2$2$WG$X1$2$u1$XG#2(1(3(3$w2$2$WG$X1$2$u\
1$XG#1(1(3(3(4$~1$2$qA$X1$2$u1$XG#1(1(3$X1$2$u1$XG#2(1(3(4$yY8$X1$2$u1$XG#2(1(3$X1$2$u1$XG#1(1(3(\
2(3(5(5(1^^^/
_private.Init.Data.Int.LemmasAux.0.Int.blt'_eq_true._proof_1_2 1 bC$hC.T&yY5.t2.i5#0!WC.G!m4!Z8(7\
(2/
_private.Init.Data.Int.LemmasAux.0.Int.blt'_eq_true._proof_1_3 1 WB$hC.T&xs4.q2.f5#0!xA.o2!j4!p7(\
7(2/
_private.Init.Data.Int.LemmasAux.0.Int.blt'_eq_true._proof_1_4 1 rM$1$1$R$r1$V$1$o4#0#1(4$V$2$sF$\
gX1#1(1$gX1#0(1(4(2(1#0$i5$V$1$o4#1#2(4$V$1$o4$XG#1(1$XG#2(1(4$V$2$sF$gX1#2(1$gX1#1(1(4$wJ$V$1$o4\
$XG#1(1$XG#2(1(4$V$1$o4#1#2(4$~c9#1#2(2(3$i5$V$1$o4$XG#1(1$XG#2(1(4$V$2$sF$X1$2$u1$XG#1(1(3$X1$2$\
u1$XG#2(1(3(4$V$2$sF$gX1#2(1$gX1#1(1(4$wJ$V$2$sF$X1$2$u1$XG#1(1(3$X1$2$u1$XG#2(1(3(4$V$1$o4$XG#1(\
1$XG#2(1(4$uu3$XG#1(1$XG#2(1(2(3$wJ$V$2$sF$w2$2$WG$X1$2$u1$XG#2(1(3(3$w2$2$WG$X1$2$u1$XG#1(1(3(3(\
4$V$2$sF$X1$2$u1$XG#1(1(3$X1$2$u1$XG#2(1(3(4$_Y8$X1$2$u1$XG#2(1(3$X1$2$u1$XG#1(1(3(2(3(5(5(1^^^/
_private.Init.Data.Int.LemmasAux.0.Int.natCast_le_zero._proof_1_1 1 oI$1$R$r1$~1$2$qA$X1$2$u1#0(3\
,LH(4$F$1#0,VH(3(2(1#0$i5$~1$2$qA$X1$2$u1#1(3$X1$2$u1%0(3(4$~1$1$l6#1%0(4$F$1#1,VI(3$tu3#1%0(2$_a\
9#1(1(5(1^^/
_private.Init.Data.Int.LemmasAux.0.Int.natCast_ne_zero_iff_pos._proof_1_1 1 pH$1$R$r1$i7$2$X1$2$u\
1#0(3,JH(3$V$1$o4,UH#0(4(2(1#0$cB$i7$2$X1$2$u1#1(3,JI(3$V$1$o4,UI#1(4$i7$2$X1$2$u1#1(3,JI(3$k6$V$\
2$l2$2$W4$2$Z6$2$WB(2(2(2$X1$2$u1#2(3,JJ(4$V$2$l2$2$W4$2$Z6$2$WB(2(2(2,JJ$X1$2$u1#2(3(4$V$1$o4,UJ\
#2(4$jI$2$WB$X1$2$u1#2(3,JJ#0(5$V$2$l2$2$W4$2$Z6$2$WB(2(2(2$X1$2$u1#2(3,JJ(4$g~1,UK#3&o_2$X1$2$u1\
#3(3#0$aJ#3(1(3(3^$V$2$l2$2$W4$2$Z6$2$WB(2(2(2,JJ$X1$2$u1#2(3(4$g~1,UK#3&p_2$X1$2$u1#3(3#0(2(3^(6\
^$V$1$o4,UI#1(4$F$2$X1$2$u1#2(3,JJ(3$hC,JK&WJ$X1$2$u1#3(3#0$YI,UK#3#1(3(3(2^^(4(1^^/
_private.Init.Data.Int.LemmasAux.0.Int.neg_nonpos_iff._proof_1_1 1 tD$2$R$r1$~1$2$qA$w2$2$WG#0(3,\
KH(4$~1$2$qA,KH#0(4(2(1#0$cB$~1$2$qA$w2$2$WG#1(3,KI(4$~1$2$qA,KI#1(4$~1$2$qA$w2$2$WG#1(3,KI(4&zt7\
#2#0(2^$~1$2$qA,KI#1(4&Zf2#2#0(2^(4(1^^/
_private.Init.Data.Int.LemmasAux.0.Int.toNat_le._proof_1_1 1 vR$2$1$R$r1$~1$1$l6$c9#1(1#0(4$~1$2$\
qA#1$X1$2$u1#0(3(4(2(1$~w4$2$R$r1$~1$1$l6$c9#0(1#2(4$~1$2$qA#0$X1$2$u1#2(3(4(2(1$s5|^#2$1$R$r1$~1\
$1$l6$c9$yP#0(1(1#2(4$~1$2$qA$yP#0(1$X1$2$u1#2(3(4(2(1#0$wJ$~1$2$qA$X1$2$u1$c9$yP#1(1(1(3$X1$2$u1\
#3(3(4$~1$1$l6$c9$yP#1(1(1#3(4$tu3$c9$yP#1(1(1#3(2(3(1^^$1$R$r1$~1$1$l6$c9$gX1#0(1(1#2(4$~1$2$qA$\
gX1#0(1$X1$2$u1#2(3(4(2(1#0$ht1$~1$1$l6$c9$gX1#1(1(1#3(4$~1$2$qA$gX1#1(1$X1$2$u1#3(3(4$_p1#3(1$fY\
8$gX1#1(1,W2L$X1$2$u1#3(3$dY8$gX1#1(1,W2L$rx4#1(1(3$aJ#3(1(5(4(1^^#0(5^^^/
_private.Init.Data.Int.LemmasAux.0.Int.toNat_sub_of_le._proof_1_1 1 kM$2$2$~1$2$qA#0#1(4$R$F$2$X1\
$2$u1$c9$d1$2$2$2,OJ#2#1(6(1(3$d1$2$2$2,OJ#2#1(6(3(1$dL$s5$c6$R$F$2$X1$2$u1$c9$d1$2$2$2,OK#3#2(6(\
1(3$d1$2$2$2,OK#3#2(6(3(1$s5$d8$S$R$F$2$X1$2$u1$c9$d1$2$2$2,OK#3#2(6(1(3$d1$2$2$2,OK#3#2(6(3(1$R$\
Y5(1$s5$w5$S$S$F$2$X1$2$u1$c9$d1$2$2$2,OK#3#2(6(1(3$d1$2$2$2,OK#3#2(6(3$Y5$R$d8$S$F$2$X1$2$u1$c9$\
d1$2$2$2,OK#3#2(6(1(3$d1$2$2$2,OK#3#2(6(3$F$2$d1$2$2$2,OK#3#2(6$d1$2$2$2,OK#3#2(6(3$Y5$bQ$2$S$F$2\
$X1$2$u1$c9$d1$2$2$2,OK#3#2(6(1(3(2$F$2$d1$2$2$2,OK#3#2(6(2$w5$2$2$S|$X1$2$u1$c9$d1$2$2$2,OK#3#2(\
6(1(3$d1$2$2$2,OK#3#2(6,BK$d8$2$X1$2$u1$c9$d1$2$2$2,OK#3#2(6(1(3$f8$2$aY8$d1$2$2$2,OK#3#2(6,a2K(4\
$d1$2$2$2,OK#3#2(6$eZ8$d1$2$2$2,OK#3#2(6(1$kq2$2$t9$2$xV(2$d1$2$2$2,OK#3#2(6,a2K&xp1#2#3#1(3(5(6(\
6$d1$2$2$2,OK#3#2(6(6$Yc1$2$d1$2$2$2,OK#3#2(6(2(6(6$dW2(6#0(4(2^^^^/
_private.Init.Data.Int.Linear.0.Int.Internal.Linear.Poly.isUnsatEq.match_1.eq_2 1 h7!a7/
_private.Init.Data.Int.Linear.0.Int.Internal.Linear.contra 4 z3&qh3#6#4#5#0(4/W1&rh3#6#7#5#0#3(5/\
t3&th3#C#A#2(3/h1&uh3/
_private.Init.Data.Int.Linear.0.Int.Internal.Linear.mul_add_cmod_le_iff 3 h3&ft6#5#4.v2#0(4/g1&gt\
6.c4#6#0(3/~2&sh3#7#6#0(3/
_private.Init.Data.Int.Linear.0.Int.Internal.Linear.mul_eq_zero_iff 1 x3$ae2$2$2.T$qw4$2$xD$ix4#1\
!v3(5#2.D.D!e3(8/
_private.Init.Data.Int.Linear.0.Int.Internal.Linear.poly_eq_zero_eq_false 2 _5&on7/0$Yg4.X5.t5.z5\
!n5(4/
_private.Init.Data.Int.OfNat.0.Int.Nonneg.toPoly._proof_1_1 1 y9$hC.D&dJ#2#1#0(3(2/
_private.Init.Data.Int.OfNat.0.Nat.ToInt.of_not_le._proof_1_1 1 nC$hC.o1&bx5.c1.l3#1#0(4(2/
_private.Init.Data.Int.Order.0.Int.natAbs_lt_natAbs_of_nonneg_of_lt.match_1_1 2 XB!qA/V!sB/
_private.Init.Data.Int.Order.0.Int.natAbs_of_nonneg.match_1_1 1 u5!h5/
_private.Init.Data.Int.Order.0.Int.negSucc_lt_zero.match_1_1 1 x2$ax4#3#2#0(3/
_private.Init.Data.Int.Order.0.Int.sign_eq_neg_one_of_neg.match_1_1 1 u5!h5/
_private.Init.Data.Int.Order.0.Int.sign_eq_one_of_pos.match_1_1 1 v6!i6/
_private.Init.Data.Int.Order.0.Int.sign_natCast_of_ne_zero.match_1_1 1 n5!a5/
_private.Init.Data.List.Attach.0.List.mem_pmap._simp_1_1 1 u1$ml8#4#3#2#1#0(5/
_private.Init.Data.List.Basic.0.List.pairwise_cons.match_1_1 1 rA!eA/
_private.Init.Data.List.Basic.0.List.zipWith.match_1.splitter 1 ~5;y5E/
_private.Init.Data.List.Count.0.List.count_pos_iff._simp_1_2 1 Z1$cp2#4#3#2#1#0(5/
_private.Init.Data.List.Count.0.List.filter_beq._simp_1_4 1 Z1$cp2#4#3#2#1#0(5/
_private.Init.Data.List.Erase.0.List.eraseP_append_left.match_1_3 1 m6!Z6/
_private.Init.Data.List.Erase.0.List.eraseP_sublist.match_1_1 4 aN#8/Y5#A/l5#C/f5#E/
_private.Init.Data.List.Erase.0.List.erase_comm.match_1_1 4 oE#8/n3#A/yJ!qb1/P!mc1/
_private.Init.Data.List.Erase.0.List.erase_of_not_mem._simp_1_3 1 Z1$cp2#4#3#2#1#0(5/
_private.Init.Data.List.Erase.0.List.exists_erase_eq.match_1_1 4 tK#6/_3#8/l5#A/f5#C/
_private.Init.Data.List.Erase.0.List.exists_of_eraseP.match_1_3 4 iJ#6/x3#8/f5#A/Z5#C/
_private.Init.Data.List.Erase.0.List.exists_of_eraseP.match_1_5 2 t9!g9/z4!gE/
_private.Init.Data.List.Erase.0.List.length_eraseP_of_mem.match_1_1 4 lJ#6/x3#8/f5#A/Z5#C/
_private.Init.Data.List.Erase.0.List.mem_eraseP_of_neg.match_1_1 4 aN#8/Y5#A/l5#C/f5#E/
_private.Init.Data.List.Find.0.List.getElem_idxOf._proof_1_1 1 fF$j8$m1$1%0$q8%0(1(3&nn7.k4.h4#1#\
0(4(2/
_private.Init.Data.List.Lemmas.0.List.append_inj.match_1_1 2 nG;XGD/q6;oMD/
_private.Init.Data.List.Lemmas.0.List.append_of_mem.match_1_9 4 eD!xC/B!pD/h7!rK/B!hL/
_private.Init.Data.List.Lemmas.0.List.eq_nil_of_length_eq_zero.match_1_1 1 u4$~~9,e4F#0(2/
_private.Init.Data.List.Lemmas.0.List.eq_replicate_of_mem.match_1_3 1 kA!XA/
_private.Init.Data.List.Lemmas.0.List.exists_mem_of_length_pos.match_1_1 1 _4$yv5$er9$1%0(2.C.E#0\
(4/
_private.Init.Data.List.Lemmas.0.List.getElem?_eq_some_iff.match_1_3 1 d2#0!b2(1/
_private.Init.Data.List.Lemmas.0.List.getElem_of_mem.match_1_3 2 sD!fD/h5!tI/
_private.Init.Data.List.Lemmas.0.List.mem_cons.match_1_1 1 k6!X6/
_private.Init.Data.List.Lemmas.0.List.mem_flatMap.match_1_1 3 XA#6/g2#8/~7!~J/
_private.Init.Data.List.Nat.Erase.0.List.getElem_eraseIdx._proof_1 1 fE$j8.k7&zY5.y3#3#0.r3#2#1(6\
(2/
_private.Init.Data.List.Nat.Erase.0.List.getElem_eraseIdx._proof_3 1 fP$k6$F$1$M$1$1$1.l1.j2.a1(6\
.Y2(3$F$1.j2.s9(3$s5$pQ.Y2.a1(2$F$1$M$1$1$1.l1.j2.a1(6.Y2(3$j8,s9H&jj5,j2H,Y2H#0#4#2#1(6(2^$F$1.j\
2.s9(3$j8,s9H&bo2,j2H#0#4#2(4(2^(6/
_private.Init.Data.List.Nat.Erase.0.List.getElem_eraseIdx._proof_4 1 lG$j8.~A&re6#5#4#3.y3#2#1(6(\
2/
_private.Init.Data.List.Nat.Erase.0.List.getElem_eraseIdx_of_ge._proof_1 1 lG$j8.YB&ht6#5#4#3.~3#\
2#1(6(2/
_private.Init.Data.List.Nat.Erase.0.List.getElem_eraseIdx_of_ge._proof_1_1 1 WB$j8$m1$1%0$q8%0(1(\
3&ob7#3#2#1#0(4(2/
_private.Init.Data.List.Nat.Erase.0.List.getElem_eraseIdx_of_lt._proof_1_3 1 WB$j8$m1$1%0$q8%0(1(\
3&ao2#2#3#1#0(4(2/
_private.Init.Data.List.Nat.Range.0.List.pairwise_lt_range'._proof_1_4 1 xL$1$1$1$1$V,BK$o4,JK#0(\
4$1$bC$1$1$Q$V$1$o4#0#4(4$F$1#1$M$1$1$1,h1N$M$1$1$1,h1N#5#3(6$E$1$1$1,v1N#3#0(6(6(3(2^(2$R$V$1$o4\
#5#1(4(1$lu1$1$1$Q$V$1$o4#0#6(4$F$1#3$M$1$1$1,h1P$M$1$1$1,h1P#7#5(6$E$1$1$1,v1P#5#0(6(6(3(2^$bC$1\
$1$Q$V$1$o4#0#6(4$F$1#3$M$1$1$1,h1P$M$1$1$1,h1P#7#5(6$E$1$1$1,v1P#5#0(6(6(3(2^(2$s5^#1$1$Q$V$1$o4\
#0#6(4$F$1#3$M$1$1$1,h1P$M$1$1$1,h1P#7#5(6$E$1$1$1,v1P#5#0(6(6(3(2$fM$V$1$o4#1#7(4$F$1#4$M$1$1$1,\
h1Q$M$1$1$1,h1Q#8#6(6$E$1$1$1,v1Q#6#1(6(6(3$Q$V$1$o4#1#7(4$F$1#4$M$1$1$1,h1Q$M$1$1$1,h1Q#8#6(6$E$\
1$1$1,v1Q#6#1(6(6(3(2$s5^#0$V$1$o4#1#7(4$F$1#5$M$1$1$1,h1R$M$1$1$1,h1R#9#7(6$E$1$1$1,v1R#7#2(6(6(\
3#4&vgA#6#A#8#3#0$ab9#8#A#7(3(6(1^^(5^^(5^^^^^^^^/
_private.Init.Data.List.Nat.TakeDrop.0.List.mem_drop_iff_getElem._proof_1 1 gE$j8.x6&vh3#2#4.h3#1\
#0(5(2/
_private.Init.Data.List.Nat.TakeDrop.0.List.mem_drop_iff_getElem._proof_1_1 1 uK$k6$F$1$M$1$1$1.a\
1.Y2#4(6.t1(3$F$1.Y2$m1$1%0$q8%0(1(3(3$s5$pQ.t1#4(2$F$1$M$1$1$1.a1.Y2#4(6.t1(3$j8$m1$1%0$q8%0(1(3\
&lx3,Y2H#5,t1H#0#3#2#1(7(2^$F$1.Y2$m1$1%0$q8%0(1(3(3$j8$m1$1%0$q8%0(1(3&bo2,Y2H#0#3#2(4(2^(6/
_private.Init.Data.List.Nat.TakeDrop.0.List.mem_drop_iff_getElem._proof_1_2 1 uN$j8.kB&jh4#2#4.t1\
#1.Y2#0$dI.t1#4(2(7(2/
_private.Init.Data.List.Nat.TakeDrop.0.List.mem_take_iff_getElem._proof_1 1 fK$j8.~A&ys4#2,aDF#1.\
j1#0$ot1$1$g5#4.j1(4(6(2/
_private.Init.Data.List.Pairwise.0.List.Pairwise.imp.match_1_7 4 zA!mA/B!eB/w7!vI/B!lJ/
_private.Init.Data.List.Pairwise.0.List.Pairwise.sublist.match_1_7 8 wK!jK/B!bL/ZP!~j1/q1!ql1/B!g\
m1/rI!sY2/l1!ca2/B!ya2/
_private.Init.Data.List.Pairwise.0.List.nodup_iff_count_of_mem._simp_1_4 1 o1$kYB#4#3#2#1#0(5/
_private.Init.Data.List.Pairwise.0.List.pairwise_iff_forall_sublist.match_1_1 2 bD!uC/y8!tL/
_private.Init.Data.List.Perm.0.List.Sublist.exists_perm_append.match_1_9 6 iG!~F/B!tG/pA!XR/B!tR/\
p7!XZ1/B!tZ1/
_private.Init.Data.List.Perm.0.List.exists_perm_sublist.match_1_1 2 XC!qB/x5!oH/
_private.Init.Data.List.Perm.0.List.exists_perm_sublist.match_1_5 6 iP!~O/e6!gV/t1!YX1/kD!nk1/c6!\
uq1/s1!ls1/
_private.Init.Data.List.Perm.0.List.perm_cons_erase.match_1_1 2 wD#6/r3#8/
_private.Init.Data.List.Sort.Basic.0.List.MergeSort.Internal.splitInTwo._proof_1 1 ig1$k6$V$1$l2$\
1$W4$1$Z6$1$g5(2(2(2.d2.b2(4$V$1$l2$1$W4$1$Z6$1$g5(2(2(2.b2.d2(4$s5$jI$1$g5.d2.b2#0(5$V$1$l2$1$W4\
$1$Z6$1$g5(2(2(2.d2.b2(4$k6$F$1$vN$1$sh1$1$nS$1$nK$1$~K$1$g5(2(2(2(2,b2H#3(4,b2H(3$F$1$vN$1$sh1$1\
$nS$1$nK$1$~K$1$g5(2(2(2(2,b2H#3(4#3(3$s5$zw1$1$g5,b2H#3(4$F$1$vN$1$sh1$1$nS$1$nK$1$~K$1$g5(2(2(2\
(2,b2H#3(4,b2H(3$j8,sVI&Yo2$vN$1$sh1$1$nS$1$nK$1$~K$1$g5(2(2(2(2,b2I#4(4,b2I#0#1(4(2^$F$1$vN$1$sh\
1$1$nS$1$nK$1$~K$1$g5(2(2(2(2,b2H#3(4#3(3$j8,sVI&Zo2$vN$1$sh1$1$nS$1$nK$1$~K$1$g5(2(2(2(2,b2I#4(4\
#4#0,b2I#1$k1$1$1$1$bE$1$fE(2,Z2I,s1I(6$iB,Z2I,s1I(2(7(2^(6^$V$1$l2$1$W4$1$Z6$1$g5(2(2(2.b2.d2(4$\
j8,sVH&ao2,b2H,d2H#0$Wf1$1$g5,b2H#3(4(4(2^(6/
_private.Init.Data.List.Sort.Basic.0.List.MergeSort.Internal.splitInTwo._proof_2 1 Wz1$k6$V$1$l2$\
1$W4$1$Z6$1$g5(2(2(2.k2.n2(4$V$1$l2$1$W4$1$Z6$1$g5(2(2(2.n2.k2(4$s5$jI$1$g5.k2.n2#0(5$V$1$l2$1$W4\
$1$Z6$1$g5(2(2(2.k2.n2(4$j8,le1H&Y_2,k2H,n2H#0#3,j2H$dI#3,j2H(2$k1$1$1$1$bE$1$fE(2#3,y1H(6$iB#3,y\
1H(2$k1$1$1$1$bE$1$fE(2,h2H,y1H(6$iB,h2H,y1H(2(A(2^$V$1$l2$1$W4$1$Z6$1$g5(2(2(2.n2.k2(4$k6$F$1$k1\
$1$1$1$bE$1$fE(2#3,y1H(6,le1H(3$F$1$k1$1$1$1$bE$1$fE(2#3,y1H(6,s1H(3$s5$wR#3(1$F$1$k1$1$1$1$bE$1$\
fE(2#3,y1H(6,le1H(3$k6$F$1$M$1$1$1,j1I,k2I,j2I(6#4(3$F$1,k2I,le1I(3$s5$pQ#4,j2I(2$F$1$M$1$1$1,j1I\
,k2I,j2I(6#4(3$k6$F$1$k1$1$1$1$bE$1$fE(2,h2J,y1J(6,le1J(3$F$1$k1$1$1$1$bE$1$fE(2,h2J,y1J(6,s1J(3$\
s5$wR,h2J(1$F$1$k1$1$1$1$bE$1$fE(2,h2J,y1J(6,le1J(3$j8,le1K&Z_2$k1$1$1$1$bE$1$fE(2,h2K,y1K(6#0,n2\
K,k2K#3$k1$1$1$1$bE$1$fE(2#6,y1K(6#2,j2K#6#1$iB,h2K,y1K(2$iB#6,y1K(2(C(2^$F$1$k1$1$1$1$bE$1$fE(2,\
h2J,y1J(6,s1J(3$j8,le1K&a_2$k1$1$1$1$bE$1$fE(2,h2K,y1K(6#0,n2K,k2K#3$k1$1$1$1$bE$1$fE(2#6,y1K(6#2\
,j2K#6#1$iB,h2K,y1K(2$iB#6,y1K(2(C(2^(6^$F$1,k2I,le1I(3$j8,le1J&bo2,k2J#0,n2J#2(4(2^(6^$F$1$k1$1$\
1$1$bE$1$fE(2#3,y1H(6,s1H(3$k6$F$1$M$1$1$1,j1I,k2I,j2I(6#4(3$F$1,k2I,le1I(3$s5$pQ#4,j2I(2$F$1$M$1\
$1$1,j1I,k2I,j2I(6#4(3$k6$F$1$k1$1$1$1$bE$1$fE(2,h2J,y1J(6,le1J(3$F$1$k1$1$1$1$bE$1$fE(2,h2J,y1J(\
6,s1J(3$s5$wR,h2J(1$F$1$k1$1$1$1$bE$1$fE(2,h2J,y1J(6,le1J(3$j8,le1K&b_2$k1$1$1$1$bE$1$fE(2,h2K,y1\
K(6#0,n2K,k2K#3$k1$1$1$1$bE$1$fE(2#6,y1K(6#2,j2K#6#1$iB,h2K,y1K(2$iB#6,y1K(2(C(2^$F$1$k1$1$1$1$bE\
$1$fE(2,h2J,y1J(6,s1J(3$j8,le1K&c_2$k1$1$1$1$bE$1$fE(2,h2K,y1K(6#0,n2K,k2K#3$k1$1$1$1$bE$1$fE(2#6\
,y1K(6#2,j2K#6#1$iB,h2K,y1K(2$iB#6,y1K(2(C(2^(6^$F$1,k2I,le1I(3$j8,le1J&bo2,k2J#0,n2J#2(4(2^(6^(6\
^(6/
_private.Init.Data.List.Sort.Basic.0.List.merge._unary._proof_2 1 e5&tp1.k3$oY4#4.u1#3(3.i3!z4(4/
_private.Init.Data.List.Sort.Basic.0.List.merge._unary._proof_3 1 c5&tp1.i3$oY4#4.u1#1(3.g3!x4(4/
_private.Init.Data.List.Sort.Basic.0.List.merge._unary.eq_def 3 _c1$qYB#2,g1E.T.U.J,nc1E$Zj5.B.Q#\
0(3$cj5.B.Q#0(3,bVE,jVE,zW1E(B/0!_c1/8!~c1/
_private.Init.Data.List.Sort.Basic.0.List.merge.eq_1 1 r2!m2/
_private.Init.Data.List.Sort.Basic.0.List.merge.eq_2 1 b4!y3/
_private.Init.Data.List.Sort.Basic.0.List.mergeSort._unary._proof_4 1 ya1&ec1.a8.y1#0$k1$1$1$1$bE\
$1$fE(2.s1.x1(6.f1$iB.s1.x1(2(6/
_private.Init.Data.List.Sort.Basic.0.List.mergeSort._unary._proof_5 1 sY1&cx5.Y8.w1#0$k1$1$1$1$bE\
$1$fE(2.q1.v1(6.f1$iB.q1.v1(2(6/
_private.Init.Data.List.Sort.Basic.0.List.mergeSort._unary.eq_def 3 _Z2$sYB#1,h1E.yA._A.I,nZ2E$Zj\
5.F.Q#0(3$cj5.F.Q#0(3,pq1E,~q1E,Wv1E(B/0!_Z2/8!~Z2/
_private.Init.Data.List.Sort.Lemmas.0.List.MergeSort.Internal.splitInTwo_fst._proof_1 1 ig1$k6$V$\
1$l2$1$W4$1$Z6$1$g5(2(2(2.d2.b2(4$V$1$l2$1$W4$1$Z6$1$g5(2(2(2.b2.d2(4$s5$jI$1$g5.d2.b2#0(5$V$1$l2\
$1$W4$1$Z6$1$g5(2(2(2.d2.b2(4$k6$F$1$vN$1$sh1$1$nS$1$nK$1$~K$1$g5(2(2(2(2,b2H#3(4,b2H(3$F$1$vN$1$\
sh1$1$nS$1$nK$1$~K$1$g5(2(2(2(2,b2H#3(4#3(3$s5$zw1$1$g5,b2H#3(4$F$1$vN$1$sh1$1$nS$1$nK$1$~K$1$g5(\
2(2(2(2,b2H#3(4,b2H(3$j8,sVI&Yo2$vN$1$sh1$1$nS$1$nK$1$~K$1$g5(2(2(2(2,b2I#4(4,b2I#0#1(4(2^$F$1$vN\
$1$sh1$1$nS$1$nK$1$~K$1$g5(2(2(2(2,b2H#3(4#3(3$j8,sVI&Zo2$vN$1$sh1$1$nS$1$nK$1$~K$1$g5(2(2(2(2,b2\
I#4(4#4#0,b2I#1$k1$1$1$1$bE$1$fE(2,Z2I,s1I(6$iB,Z2I,s1I(2(7(2^(6^$V$1$l2$1$W4$1$Z6$1$g5(2(2(2.b2.\
d2(4$j8,sVH&ao2,b2H,d2H#0$Wf1$1$g5,b2H#3(4(4(2^(6/
_private.Init.Data.List.Sort.Lemmas.0.List.MergeSort.Internal.splitInTwo_snd._proof_1 1 Wz1$k6$V$\
1$l2$1$W4$1$Z6$1$g5(2(2(2.k2.n2(4$V$1$l2$1$W4$1$Z6$1$g5(2(2(2.n2.k2(4$s5$jI$1$g5.k2.n2#0(5$V$1$l2\
$1$W4$1$Z6$1$g5(2(2(2.k2.n2(4$j8,le1H&Y_2,k2H,n2H#0#3,j2H$dI#3,j2H(2$k1$1$1$1$bE$1$fE(2#3,y1H(6$i\
B#3,y1H(2$k1$1$1$1$bE$1$fE(2,h2H,y1H(6$iB,h2H,y1H(2(A(2^$V$1$l2$1$W4$1$Z6$1$g5(2(2(2.n2.k2(4$k6$F\
$1$k1$1$1$1$bE$1$fE(2#3,y1H(6,le1H(3$F$1$k1$1$1$1$bE$1$fE(2#3,y1H(6,s1H(3$s5$wR#3(1$F$1$k1$1$1$1$\
bE$1$fE(2#3,y1H(6,le1H(3$k6$F$1$M$1$1$1,j1I,k2I,j2I(6#4(3$F$1,k2I,le1I(3$s5$pQ#4,j2I(2$F$1$M$1$1$\
1,j1I,k2I,j2I(6#4(3$k6$F$1$k1$1$1$1$bE$1$fE(2,h2J,y1J(6,le1J(3$F$1$k1$1$1$1$bE$1$fE(2,h2J,y1J(6,s\
1J(3$s5$wR,h2J(1$F$1$k1$1$1$1$bE$1$fE(2,h2J,y1J(6,le1J(3$j8,le1K&Z_2$k1$1$1$1$bE$1$fE(2,h2K,y1K(6\
#0,n2K,k2K#3$k1$1$1$1$bE$1$fE(2#6,y1K(6#2,j2K#6#1$iB,h2K,y1K(2$iB#6,y1K(2(C(2^$F$1$k1$1$1$1$bE$1$\
fE(2,h2J,y1J(6,s1J(3$j8,le1K&a_2$k1$1$1$1$bE$1$fE(2,h2K,y1K(6#0,n2K,k2K#3$k1$1$1$1$bE$1$fE(2#6,y1\
K(6#2,j2K#6#1$iB,h2K,y1K(2$iB#6,y1K(2(C(2^(6^$F$1,k2I,le1I(3$j8,le1J&bo2,k2J#0,n2J#2(4(2^(6^$F$1$\
k1$1$1$1$bE$1$fE(2#3,y1H(6,s1H(3$k6$F$1$M$1$1$1,j1I,k2I,j2I(6#4(3$F$1,k2I,le1I(3$s5$pQ#4,j2I(2$F$\
1$M$1$1$1,j1I,k2I,j2I(6#4(3$k6$F$1$k1$1$1$1$bE$1$fE(2,h2J,y1J(6,le1J(3$F$1$k1$1$1$1$bE$1$fE(2,h2J\
,y1J(6,s1J(3$s5$wR,h2J(1$F$1$k1$1$1$1$bE$1$fE(2,h2J,y1J(6,le1J(3$j8,le1K&b_2$k1$1$1$1$bE$1$fE(2,h\
2K,y1K(6#0,n2K,k2K#3$k1$1$1$1$bE$1$fE(2#6,y1K(6#2,j2K#6#1$iB,h2K,y1K(2$iB#6,y1K(2(C(2^$F$1$k1$1$1\
$1$bE$1$fE(2,h2J,y1J(6,s1J(3$j8,le1K&c_2$k1$1$1$1$bE$1$fE(2,h2K,y1K(6#0,n2K,k2K#3$k1$1$1$1$bE$1$f\
E(2#6,y1K(6#2,j2K#6#1$iB,h2K,y1K(2$iB#6,y1K(2(C(2^(6^$F$1,k2I,le1I(3$j8,le1J&bo2,k2J#0,n2J#2(4(2^\
(6^(6^(6/
_private.Init.Data.List.Sort.Lemmas.0.List.merge.eq_1 1 r2!m2/
_private.Init.Data.List.Sort.Lemmas.0.List.merge.eq_2 1 c4$i~4#3#1#2(3/
_private.Init.Data.List.Sort.Lemmas.0.List.merge.eq_3 1 k3!f3/
_private.Init.Data.List.Sort.Lemmas.0.List.merge.match_1.eq_2 1 m9$rYB#6#5#4#3#2#1#0(7/
_private.Init.Data.List.Sort.Lemmas.0.List.mergeSort.eq_1 1 x9!s9/
_private.Init.Data.List.Sort.Lemmas.0.List.mergeSort.eq_2 1 ~9!w9/
_private.Init.Data.List.Sort.Lemmas.0.List.mergeSort.eq_3 1 xB!sB/
_private.Init.Data.List.Sort.Lemmas.0.List.mergeSort_perm._proof_1_8 1 WZ1$j8.kG&dx5.f2,~HF#0.n2$\
Wf1$1$g5.n2.j2(4$k1$1$1$1$bE$1$fE(2.l2.r1(6$iB.l2.r1(2(7(2/
_private.Init.Data.List.Sort.Lemmas.0.List.mergeSort_perm._proof_1_9 1 te1$k6$F$1$M$1$1$1.d1._4.p\
4(6.l4(3$F$1._4.yG(3$s5$pQ.l4.p4(2$F$1$M$1$1$1.d1._4.p4(6.l4(3$k6$F$1$k1$1$1$1$bE$1$fE(2,n4H,z1H(\
6,yGH(3$F$1$k1$1$1$1$bE$1$fE(2,n4H,z1H(6,t1H(3$s5$wR,n4H(1$F$1$k1$1$1$1$bE$1$fE(2,n4H,z1H(6,yGH(3\
$j8,yGI&wz7$k1$1$1$1$bE$1$fE(2,n4I,z1I(6#0,h4I,_4I#2,p4I#1$iB,n4I,z1I(2(8(2^$F$1$k1$1$1$1$bE$1$fE\
(2,n4H,z1H(6,t1H(3$j8,yGI&xz7$k1$1$1$1$bE$1$fE(2,n4I,z1I(6#0,h4I,_4I#2,p4I#1$iB,n4I,z1I(2(8(2^(6^\
$F$1._4.yG(3$j8,yGH&yz7,_4H#0,h4H#1(4(2^(6/
_private.Init.Data.List.Sublist.0.List.Sublist.append_right.match_1_7 6 sH!fH/B!XI/cB!_S/B!qT/y7!\
db1/B!zb1/
_private.Init.Data.List.Sublist.0.List.Sublist.reverse.match_1_7 6 _F!nF/B!fG/pA!pQ/B!fR/p7!pY1/B\
!fZ1/
_private.Init.Data.List.Sublist.0.List.Sublist.subset.match_1_7 8 ~O!oO/B!gP/zC!_b1/B!qc1/vG!at1/\
m8!r~1/j1!ZX2/B!vX2/
_private.Init.Data.List.Sublist.0.List.Sublist.trans.match_1_1 3 i8!~7/a5!cD/r3!yG/
_private.Init.Data.List.Sublist.0.List.cons_sublist_cons.match_1_1 2 _A!nA/Y7!sH/
_private.Init.Data.List.Sublist.0.List.sublist_or_mem_of_sublist.match_1_1 2 bG!uF/m6!hM/
_private.Init.Data.List.Sublist.0.List.sublist_or_mem_of_sublist.match_1_3 2 ~H!oH/p6!eO/
_private.Init.Data.List.Sublist.0.List.subset_nil.match_1_5 1 p3!c3/
_private.Init.Data.Nat.Basic.0.Nat.exists_eq_succ_of_ne_zero.match_1_1 1 c2#0!a2(1/
_private.Init.Data.Nat.Basic.0.Nat.le_iff_lt_or_eq.match_1_1 1 e5!x4/
_private.Init.Data.Nat.Basic.0.Nat.le_of_sub_le_sub_right.match_1_1 1 m9$_x3#4#1(2/
_private.Init.Data.Nat.Basic.0.Nat.le_zero.match_1_1 1 Y3!r2/
_private.Init.Data.Nat.Basic.0.Nat.sub_le_sub_left.match_1_1 1 k6!X6/
_private.Init.Data.Nat.Bitwise.Basic.0.Nat.bitwise._unary.eq_def 2 sN&Y1$1.p9$1.p9$S.u9$S.u9$1$la\
5,q8K$bj5$1,6K#3#2(4(2$u5$1$F$y1$dQ,2L#8$lG#2,fAH(2$lG#1.fA(2(4$f7(3$ZX1$dQ,2L#8$lG#2,fAH(2$lG#1.\
fA(2(4$f7(2$M$1$1$1,n4L$M$1$1$1,n4L#0#0(6,d3L(6$M$1$1$1,n4L#0#0(6(5=====$1.p9$1.p9$S.u9$S.u9$1$la\
5,q8K$bj5$1,6K#3#2(4(2$cZ1$1$F$y1$dQ,2L#8$lG#2,fAH(2$lG#1.fA(2(4$f7(3$ZX1$dQ,2L#8$lG#2,fAH(2$lG#1\
.fA(2(4$f7(2$F$y1$dQ,2L#8$lG#2,fAH(2$lG#1.fA(2(4$f7(3$M$1$1$1,n4M$M$1$1$1,n4M#1#1(6,d3M(6^$R$F$y1\
$dQ,2L#8$lG#2,fAH(2$lG#1.fA(2(4$f7(3(1$M$1$1$1,n4M#1#1(6^(5=====!qN(3/qB&4$qt9$1.6.XP#0.rT.bW1(6(\
1/
_private.Init.Data.Nat.Bitwise.Lemmas.0.Nat.bitwise.eq_1 1 z4!u4/
_private.Init.Data.Nat.Bitwise.Lemmas.0.Nat.div2Induction._proof_1 1 ~1!u1/
_private.Init.Data.Nat.Bitwise.Lemmas.0.Nat.div2Induction._proof_2 1 W1$aY9#1$nQ#1#0(2(2/
_private.Init.Data.Nat.Bitwise.Lemmas.0.Nat.eq_0_of_lt_one 1 g3$cB.F.O.F$oL#1,NH&yz2#1#0(2&~S#1(1\
(4^.O&zz2#1#0(2^(4/
_private.Init.Data.Nat.Bitwise.Lemmas.0.Nat.testBit_two_pow._proof_1_2 1 u4$j8$m1$1%0$q8%0(1(3&mW\
9#0(1(2/
_private.Init.Data.Nat.Bitwise.Lemmas.0.Nat.testBit_two_pow._proof_1_3 1 jB$j8.Z7&Xi9#2#3#1#0(4(2/
_private.Init.Data.Nat.Bitwise.Lemmas.0.Nat.testBit_two_pow_mul_add._proof_1_1 1 wO$k6$V$1$l2$1$W\
4$1$Z6$1$g5(2(2(2#3.i1(4$V$1$l2$1$W4$1$Z6$1$g5(2(2(2.i1#3(4$s5$jI$1$g5#3.i1#0(5$V$1$l2$1$W4$1$Z6$\
1$g5(2(2(2#3.i1(4$k6$F$1$M$1$1$1,LH,h1H#3(6#4(3$F$1,h1H$m1$1%0$q8%0(1(3(3$s5$pQ#4#3(2$F$1$M$1$1$1\
,LH,h1H#3(6#4(3$j8$m1$1%0$q8%0(1(3&up1,h1I#4#5#0#1(5(2^$F$1,h1H$m1$1%0$q8%0(1(3(3$j8$m1$1%0$q8%0(\
1(3&vp1,h1I#0#4#5#3#1(6(2^(6^$V$1$l2$1$W4$1$Z6$1$g5(2(2(2.i1#3(4$j8$m1$1%0$q8%0(1(3&wp1#3,h1H#4#0\
$dI#4#3(2(5(2^(6/
_private.Init.Data.Nat.Bitwise.Lemmas.0.Nat.testBit_two_pow_mul_add._proof_1_2 1 uL$hC.j2&Wb2.X2.\
~1$YI#2#3#1(3.s1$_K.r1.J;_9F(3$_K#3$M$1$1$1$p8$1$hB(2.r1#2(6$dI#3#2(2(3(6(2/
_private.Init.Data.Nat.Bitwise.Lemmas.0.Nat.zero_lt_pow 1 z2$Yd3#0(1/
_private.Init.Data.Nat.Div.Basic.0.Nat.mul_div_le.match_1_1 1 W5!p4/
_private.Init.Data.Nat.Div.Lemmas.0.Nat.add_div._proof_1_1 1 WU$j8.B&nW9.x2,pFF,sFF#0#4#2#1$dI.m2\
.e2(2(8(2/
_private.Init.Data.Nat.Div.Lemmas.0.Nat.add_div._proof_1_2 1 ~O$j8.B&Yi9,uCF,xCF#3#1.t2#0$dI#3.c2\
(2(7(2/
_private.Init.Data.Nat.Div.Lemmas.0.Nat.add_mod_eq_sub._proof_1_1 1 fV$1$1$1$R$F$1$k1$1$1$1,BJ$M$\
1$1$1,KJ#2#1(6#0(6$d1$1$1$1,b1J$M$1$1$1,KJ$k1$1$1$1,BJ$M$1$1$1,KJ#2#1(6#0(6$u5$1$V$1$o4$M$1$1$1,K\
J$k1$1$1$1,BJ#2#0(6$k1$1$1$1,BJ#1#0(6(6#0(4$oZ1$M$1$1$1,KJ$k1$1$1$1,BJ#2#0(6$k1$1$1$1,BJ#1#0(6(6#\
0(2,X2J#0(5(6$u5$1$V$1$o4$M$1$1$1,KJ$k1$1$1$1,BJ#2#0(6$k1$1$1$1,BJ#1#0(6(6#0(4$oZ1$M$1$1$1,KJ$k1$\
1$1$1,BJ#2#0(6$k1$1$1$1,BJ#1#0(6(6#0(2,X2J#0(5(6(3(1$dL$s5$c6$R$F$1$k1$1$1$1,BK$M$1$1$1,KK#3#2(6#\
1(6$d1$1$1$1,b1K$M$1$1$1,KK$k1$1$1$1,BK$M$1$1$1,KK#3#2(6#1(6$u5$1$V$1$o4$M$1$1$1,KK$k1$1$1$1,BK#3\
#1(6$k1$1$1$1,BK#2#1(6(6#1(4$oZ1$M$1$1$1,KK$k1$1$1$1,BK#3#1(6$k1$1$1$1,BK#2#1(6(6#1(2,X2K#1(5(6$u\
5$1$V$1$o4$M$1$1$1,KK$k1$1$1$1,BK#3#1(6$k1$1$1$1,BK#2#1(6(6#1(4$oZ1$M$1$1$1,KK$k1$1$1$1,BK#3#1(6$\
k1$1$1$1,BK#2#1(6(6#1(2,X2K#1(5(6(3(1$s5$d8$S$R$F$1$k1$1$1$1,BK$M$1$1$1,KK#3#2(6#1(6$d1$1$1$1,b1K\
$M$1$1$1,KK$k1$1$1$1,BK$M$1$1$1,KK#3#2(6#1(6$u5$1$V$1$o4$M$1$1$1,KK$k1$1$1$1,BK#3#1(6$k1$1$1$1,BK\
#2#1(6(6#1(4$oZ1$M$1$1$1,KK$k1$1$1$1,BK#3#1(6$k1$1$1$1,BK#2#1(6(6#1(2,X2K#1(5(6$u5$1$V$1$o4$M$1$1\
$1,KK$k1$1$1$1,BK#3#1(6$k1$1$1$1,BK#2#1(6(6#1(4$oZ1$M$1$1$1,KK$k1$1$1$1,BK#3#1(6$k1$1$1$1,BK#2#1(\
6(6#1(2,X2K#1(5(6(3(1$R$Y5(1$s5$w5$S$S$F$1$k1$1$1$1,BK$M$1$1$1,KK#3#2(6#1(6$d1$1$1$1,b1K$M$1$1$1,\
KK$k1$1$1$1,BK$M$1$1$1,KK#3#2(6#1(6$u5$1$V$1$o4$M$1$1$1,KK$k1$1$1$1,BK#3#1(6$k1$1$1$1,BK#2#1(6(6#\
1(4$oZ1$M$1$1$1,KK$k1$1$1$1,BK#3#1(6$k1$1$1$1,BK#2#1(6(6#1(2,X2K#1(5(6$u5$1$V$1$o4$M$1$1$1,KK$k1$\
1$1$1,BK#3#1(6$k1$1$1$1,BK#2#1(6(6#1(4$oZ1$M$1$1$1,KK$k1$1$1$1,BK#3#1(6$k1$1$1$1,BK#2#1(6(6#1(2,X\
2K#1(5(6(3$Y5$R$d8$S$F$1$k1$1$1$1,BK$M$1$1$1,KK#3#2(6#1(6$d1$1$1$1,b1K$M$1$1$1,KK$k1$1$1$1,BK$M$1\
$1$1,KK#3#2(6#1(6$u5$1$V$1$o4$M$1$1$1,KK$k1$1$1$1,BK#3#1(6$k1$1$1$1,BK#2#1(6(6#1(4$oZ1$M$1$1$1,KK\
$k1$1$1$1,BK#3#1(6$k1$1$1$1,BK#2#1(6(6#1(2,X2K#1(5(6$u5$1$V$1$o4$M$1$1$1,KK$k1$1$1$1,BK#3#1(6$k1$\
1$1$1,BK#2#1(6(6#1(4$oZ1$M$1$1$1,KK$k1$1$1$1,BK#3#1(6$k1$1$1$1,BK#2#1(6(6#1(2,X2K#1(5(6(3$F$1$k1$\
1$1$1,BK$M$1$1$1,KK#3#2(6#1(6$k1$1$1$1,BK$M$1$1$1,KK#3#2(6#1(6(3$Y5$w5$1$S$d1$1$1$1,b1K$M$1$1$1,K\
K$k1$1$1$1,BK$M$1$1$1,KK#3#2(6#1(6$u5$1$V$1$o4$M$1$1$1,KK$k1$1$1$1,BK#3#1(6$k1$1$1$1,BK#2#1(6(6#1\
(4$oZ1$M$1$1$1,KK$k1$1$1$1,BK#3#1(6$k1$1$1$1,BK#2#1(6(6#1(2,X2K#1(5(6$u5$1$V$1$o4$M$1$1$1,KK$k1$1\
$1$1,BK#3#1(6$k1$1$1$1,BK#2#1(6(6#1(4$oZ1$M$1$1$1,KK$k1$1$1$1,BK#3#1(6$k1$1$1$1,BK#2#1(6(6#1(2,X2\
K#1(5(6$k1$1$1$1,BK$M$1$1$1,KK#3#2(6#1(6$F$1$k1$1$1$1,BK$M$1$1$1,KK#3#2(6#1(6(2$hW6$1$lQ$tY2$XW2$\
sc3$ek2$1$yF$1$zF$1$tY2(2(2$cS$1$d~2$1$v_2$1$pl1(2(2(2$lQ$il3$1$1$1$M$1$1$1$p8$1$yF$1$zF$1$tY2(2(\
2(2#1#0(6^^$g5$Xj1$1$e8$WP$Zb5(4(4(5$k1$1$1$1,BK$M$1$1$1,KK#3#2(6#1(6$u5$1$V$1$o4$M$1$1$1,KK$k1$1\
$1$1,BK#3#1(6$k1$1$1$1,BK#2#1(6(6#1(4$oZ1$M$1$1$1,KK$k1$1$1$1,BK#3#1(6$k1$1$1$1,BK#2#1(6(6#1(2,X2\
K#1(5(8(6$Yc1$1$k1$1$1$1,BK$M$1$1$1,KK#3#2(6#1(6(2(6(6$dW2(6#0(4(2^^^^/
_private.Init.Data.Nat.Div.Lemmas.0.Nat.lt_of_div_eq_zero._proof_1_1 1 kO$1$1$V$1$o4,BI#1(4$Q$~1$\
1$l6$E$1$1$1,RJ,BJ#2(6#1(4$~1$1$l6#1$d1$1$1$1,h1J$M$1$1$1,q1J$E$1$1$1,RJ,BJ#2(6#2(6,y1J(6(4(2$R$V\
$1$o4#2#3(4(1$k6$F$1$M$1$1$1,q1L$d1$1$1$1,h1L$M$1$1$1,q1L$E$1$1$1,RL,BL#4(6#4(6,y1L(6,y1L(6$M$1$1\
$1,q1L$E$1$1$1,RL,BL#4(6#4(6(3$F$1$d1$1$1$1,h1L$M$1$1$1,q1L$E$1$1$1,RL,BL#4(6#4(6,y1L(6,BL(3$s5$p\
Q$M$1$1$1,q1L$E$1$1$1,RL,BL#4(6#4(6,y1L(2$F$1$M$1$1$1,q1L$d1$1$1$1,h1L$M$1$1$1,q1L$E$1$1$1,RL,BL#\
4(6#4(6,y1L(6,y1L(6$M$1$1$1,q1L$E$1$1$1,RL,BL#4(6#4(6(3$j8,BM&_gA$d1$1$1$1,h1M$M$1$1$1,q1M$E$1$1$\
1,RM,BM#5(6#5(6,y1M(6#5#0#4#1#2<1Q(6(2^$F$1$d1$1$1$1,h1L$M$1$1$1,q1L$E$1$1$1,RL,BL#4(6#4(6,y1L(6,\
BL(3$j8,BM&~gA$d1$1$1$1,h1M$M$1$1$1,q1M$E$1$1$1,RM,BM#5(6#5(6,y1M(6#0#5#4#1#3#2<1Q(7(2^(6^^^^^/
_private.Init.Data.Nat.Gcd.0.Nat.dvdProdDvdOfDvdProd._proof_1 1 u1$k2$mW1$1$kb1.F#1(4$F$1#1.F(3$e\
d9#1(1!p1(4/
_private.Init.Data.Nat.Gcd.0.Nat.dvdProdDvdOfDvdProd._proof_2 1 y5&pb7#5!w5#3(3/
_private.Init.Data.Nat.Internal.Linear.0.Nat.Internal.Linear.Poly.denote_append.match_1_1 1 v1#2$\
nB$1$pY2#1(3$a9$1$pY2#1(3#0(3/
_private.Init.Data.Nat.Internal.Linear.0.Nat.Internal.Linear.Poly.denote_insert.match_1_1 1 v1#2$\
nB$1$pY2#1(3$a9$1$pY2#1(3#0(3/
_private.Init.Data.Nat.Internal.Linear.0.Nat.Internal.Linear.Poly.denote_norm_go.match_1_1 1 v1#2\
$nB$1$pY2#1(3$a9$1$pY2#1(3#0(3/
_private.Init.Data.Nat.Internal.Linear.0.Nat.Internal.Linear.Poly.isZero.match_1.eq_2 1 i7!b7/
_private.Init.Data.Nat.Internal.Linear.0.Nat.Internal.Linear.Poly.of_isNonZero.match_1_1 1 d3#3$n\
B$1$pY2#2(3$a9$1$pY2#2(3#1#0(4/
_private.Init.Data.Nat.Lemmas.0.Nat.add_eq_left._proof_1_1 1 ~O$1$1$R$r1$F$1$M$1$1$1,CI#1#0(6#1(3\
$F$1#0,SI(3(2(1#0$cB$F$1$M$1$1$1,CJ#2#1(6#2(3$F$1#1,SJ(3$F$1$M$1$1$1,CJ#2#1(6#2(3&ohA#3#2#0(3^$F$\
1#1,SJ(3&xO#2#0#3(3^(4(1^^^/
_private.Init.Data.Nat.Lemmas.0.Nat.add_eq_right._proof_1_1 1 eN$1$1$R$r1$F$1$M$1$1$1,CI#1#0(6#0(\
3$F$1#1,SI(3(2(1#0$cB$F$1$M$1$1$1,CJ#2#1(6#1(3$F$1#2,SJ(3$F$1$M$1$1$1,CJ#2#1(6#1(3&ciA#3#2#0(3^$F\
$1#2,SJ(3&op3#3#0#2(3^(4(1^^^/
_private.Init.Data.Nat.Lemmas.0.Nat.eq_sub_of_add_eq._proof_1_1 1 kP$1$1$1$F$1$M$1$1$1,AJ#0#1(6#2\
(3$R$F$1#1$d1$1$1$1,SK#3#2(6(3(1$XW1$1$M$1$1$1,AL#2#3(6$1$R$F$1#3$d1$1$1$1,SM#0#4(6(3(1$s5|^$R$F$\
1#2$d1$1$1$1,SL$M$1$1$1,AL#2#3(6#3(6(3(1#0&t2$d1$1$1$1,SM$M$1$1$1,AM#3#4(6#4(6#3$hW6$1$lQ$tY2$XW2\
$sc3$ek2$1$yF$1$zF$1$tY2(2(2$cS$1$d~2$1$v_2$1$pl1(2(2(2$lQ$il3$1$1$1$M$1$1$1$p8$1$yF$1$zF$1$tY2(2\
(2(2#1#0(6^^$g5$Xj1$1$e8$WP$Zb5(4(4(5#3#4(8(3(1^#4#1#0(7^^^^^/
_private.Init.Data.Nat.Lemmas.0.Nat.le_pow._proof_1_1 1 eM$k6$V$1$l2$1$W4$1$Z6$1$g5(2(2(2#2.s1(4$\
V$1$l2$1$W4$1$Z6$1$g5(2(2(2.s1#2(4$s5$jI$1$g5#2.s1#0(5$V$1$l2$1$W4$1$Z6$1$g5(2(2(2#2.s1(4$k6$F$1,\
s1H#3(3$F$1,q1H,BH(3$s5$pQ#3,g1H(2$F$1,s1H#3(3$j8,BI&d_2,q1I#4#0#1(4(2^$F$1,q1H,BH(3$j8,BI&e_2,q1\
I#0#4#3#1(5(2^(6^$V$1$l2$1$W4$1$Z6$1$g5(2(2(2.s1#2(4$j8,BH&f_2,q1H#3#0$dI#3,g1H(2(4(2^(6/
_private.Init.Data.Nat.Lemmas.0.Nat.left_eq_add._proof_1_1 1 WP$1$1$R$r1$F$1#1$M$1$1$1,EI#1#0(6(3\
$F$1#0,SI(3(2(1#0$cB$F$1#2$M$1$1$1,EJ#2#1(6(3$F$1#1,SJ(3$F$1#2$M$1$1$1,EJ#2#1(6(3&ijA#3#2#0(3^$F$\
1#1,SJ(3&pZ6#2#0#3(3^(4(1^^^/
_private.Init.Data.Nat.Lemmas.0.Nat.lt_sub_iff_add_lt'._proof_1_1 1 kX1$1$1$1$R$r1$V$1$o4#2$d1$1$\
1$1,GJ#0#1(6(4$V$1$o4$M$1$1$1,VJ#1#2(6#0(4(2(1#0$i5$V$1$o4#3$d1$1$1$1,GK#1#2(6(4$V$1$o4$M$1$1$1,V\
K#3#2(6#1(4$V$1$o4$M$1$1$1,VK#2#3(6#1(4$gb9#3#2#1(3$k2$r1$V$1$o4$M$1$1$1,VK#3#2(6#1(4$V$1$o4$M$1$\
1$1,VK#2#3(6#1(4(2$r1$V$1$o4$M$1$1$1,VK#2#3(6#1(4$V$1$o4$M$1$1$1,VK#2#3(6#1(4(2$a5$F$S$r1$V$1$o4$\
M$1$1$1,VK#3#2(6#1(4$V$1$o4$M$1$1$1,VK#2#3(6#1(4(2$r1$V$1$o4$M$1$1$1,VK#2#3(6#1(4$V$1$o4$M$1$1$1,\
VK#2#3(6#1(4(2(3$w5$1$S$M$1$1$1,VK#3#2(6$M$1$1$1,VK#2#3(6$1$r1$V$1$o4#0#2(4$V$1$o4$M$1$1$1,VL#3#4\
(6#2(4(2^$Xf2#3#2(2(6(2$Zv1$V$1$o4$M$1$1$1,VK#2#3(6#1(4(1(4(5(1^^^^/
_private.Init.Data.Nat.Lemmas.0.Nat.mod_two_eq_zero_or_one.match_1_1 1 yE.H$1$V$1$o4#0,DI(4,NJ#3,\
LK#0(2|,X1K#4,VL#0(2|$kc3$1$V$1$o4#0,DM(4#6#1#0(2|^#3,NL#2#0(1^$1$V$1$o4$M$1$1$1,d4M#0,VM(6,DM(4$\
kc3$1$V$1$o4$M$1$1$1,d4O#0,VO(6,DO(4#8$M$1$1$1,d4P#1,VP(6#0(2|^#1$V$1$o4,v5N,DN(4#3#0(1^$1$V$1$o4\
$M$1$1$1,d4O$M$1$1$1,d4O#0,VO(6,VO(6,DO(4$xk3$V$1$o4$M$1$1$1,d4P$M$1$1$1,d4P#1,VP(6,VP(6,DP(4#8$M\
$1$1$1,d4P$M$1$1$1,d4P#1,VP(6,VP(6#0(2#0$zx3,DP$M$1$1$1,d4P$M$1$1$1,d4P#1,VP(6,VP(6$Zu2,DP#1(2(3(\
4^^#0(5^^#2(5^^^^^/
_private.Init.Data.Nat.Lemmas.0.Nat.mul_eq_zero.match_1_1 1 a4$c6$F$1,t3F.e1(3$s5$po2,s3F(1#0(4/
_private.Init.Data.Nat.Lemmas.0.Nat.mul_eq_zero.match_1_3 2 w3$c6$F$1$XG#3(1.R(3$s5$po2#3(1#0(4/k\
1$c6$F$1$XG#4(1.R(3$s5$po2#4(1#0(4/
_private.Init.Data.Nat.Lemmas.0.Nat.mul_left_cancel_iff.match_1_1 1 Y3!r2/
_private.Init.Data.Nat.Lemmas.0.Nat.mul_lt_mul''._proof_1_1 1 rC$j8.G&Yg8#4#2#1#0(4(2/
_private.Init.Data.Nat.Lemmas.0.Nat.mul_self_lt_mul_self_iff._simp_1_1 1 T$qz5$1$g5#1#0(4/
_private.Init.Data.Nat.Lemmas.0.Nat.not_dvd_of_lt_of_lt_mul_succ._proof_1_1 1 oD$j8$m1$1%0$q8%0(1\
(3&ux3#3#2#1#0(4(2/
_private.Init.Data.Nat.Lemmas.0.Nat.one_lt_iff_ne_zero_and_ne_one._proof_1_3 1 bK$1$R$r1$V$1$o4,D\
H$M$1$1$1,MH#0,TH(6(4$Q$i7$1$M$1$1$1,MH#0,TH(6,e1H(3$i7$1$M$1$1$1,MH#0,TH(6,DH(3(2(2(1#0$cB$V$1$o\
4,DI$M$1$1$1,MI#1,TI(6(4$Q$i7$1$M$1$1$1,MI#1,TI(6,e1I(3$i7$1$M$1$1$1,MI#1,TI(6,DI(3(2$V$1$o4,DI$M\
$1$1$1,MI#1,TI(6(4$Y7$i7$1$M$1$1$1,MJ#2,TJ(6,e1J(3$i7$1$M$1$1$1,MJ#2,TJ(6,DJ(3$F$1$M$1$1$1,MJ#2,T\
J(6,e1J(3$j8,e1K&u_6#3#0(2(2^$F$1$M$1$1$1,MJ#2,TJ(6,DJ(3$j8,e1K&fh2#3#0(2(2^(4^$Q$i7$1$M$1$1$1,MI\
#1,TI(6,e1I(3$i7$1$M$1$1$1,MI#1,TI(6,DI(3(2&zn3#2(1^(4(1^^/
_private.Init.Data.Nat.Lemmas.0.Nat.one_lt_two_pow.match_1_1 1 c2#0!a2(1/
_private.Init.Data.Nat.Lemmas.0.Nat.pow_eq_zero._proof_1_3 1 oY1$1$1$R$r1$Z2$Q$F$1#1,FI(3$i7$1#0,\
FI(3(2$F$1#1,FI(3(2$Q$F$1#1,FI(3$i7$1$M$1$1$1,Y1I#0,e1I(6,FI(3(2(2(1$dL$s5$c6$R$r1$Z2$Q$F$1#2,FJ(\
3$i7$1#1,FJ(3(2$F$1#2,FJ(3(2$Q$F$1#2,FJ(3$i7$1$M$1$1$1,Y1J#1,e1J(6,FJ(3(2(2(1$s5$d8$S$R$r1$Z2$Q$F\
$1#2,FJ(3$i7$1#1,FJ(3(2$F$1#2,FJ(3(2$Q$F$1#2,FJ(3$i7$1$M$1$1$1,Y1J#1,e1J(6,FJ(3(2(2(1$R$Y5(1$s5$w\
5$S$S$r1$Z2$Q$F$1#2,FJ(3$i7$1#1,FJ(3(2$F$1#2,FJ(3(2$Q$F$1#2,FJ(3$i7$1$M$1$1$1,Y1J#1,e1J(6,FJ(3(2(\
2$Y5$R$d8$S$r1$Z2$Q$F$1#2,FJ(3$R$F$1#1,FJ(3(1(2$F$1#2,FJ(3(2$Q$F$1#2,FJ(3$i7$1$M$1$1$1,Y1J#1,e1J(\
6,FJ(3(2(2$Q$F$1#2,FJ(3$R$F$1#1,FJ(3(1(2$F$1#3,FK(3|$Y5$d8$S$r1$Z2$Q$F$1#2,FJ(3$R$F$1#1,FJ(3(1(2$\
F$1#2,FJ(3(2$Q$F$1#2,FJ(3$i7$1$M$1$1$1,Y1J#1,e1J(6,FJ(3(2(2$r1$Z2$Q$F$1#2,FJ(3$R$F$1#1,FJ(3(1(2$F\
$1#2,FJ(3(2$F$1#2,FJ(3(2$Q$F$1#2,FJ(3$R$F$1#1,FJ(3(1(2$F$1#3,FK(3|$w5$S$S$Q$F$1#2,FJ(3$i7$1$M$1$1\
$1,Y1J#1,e1J(6,FJ(3(2$F$1#2,FJ(3$r1$Z2$Q$F$1#2,FJ(3$R$F$1#1,FJ(3(1(2$F$1#2,FJ(3(2(1$d8$S$Q$F$1#2,\
FJ(3$i7$1$M$1$1$1,Y1J#1,e1J(6,FJ(3(2$Q$F$1#2,FJ(3$Y5(2$F$1#2,FJ(3$w5$S$S$i7$1$M$1$1$1,Y1J#1,e1J(6\
,FJ(3$Y5$Q$F$1#2,FJ(3(1$d8$S$R$F$1$M$1$1$1,Y1J#1,e1J(6,FJ(3(1$R$s5(1$Y5$w5$S$S$F$1$M$1$1$1,Y1J#1,\
e1J(6,FJ(3$s5$R$d8$S$F$1$M$1$1$1,Y1J#1,e1J(6,FJ(3$Q$F$1#1,FJ(3$F$1,e1J,FJ(3(2$s5$tX9#1,e1J(2$d8$S\
$Q$F$1#1,FJ(3$F$1,e1J,FJ(3(2$Q$F$1#1,FJ(3$s5(2$s5$w5$S$S$F$1,e1J,FJ(3$s5$Q$F$1#1,FJ(3(1$fqC$1$u2$\
1$sC(2$hv1$zp1,FJ(1(4(6$qW6$F$1#1,FJ(3(1(6(6(6$ac2(6(6$sW6$F$1#2,FJ(3(1(6(6$ii1$Q$F$1#2,FJ(3$R$F$\
1#1,FJ(3(1(2$F$1#2,FJ(3(2(6$d8$S$Q$F$1#2,FJ(3$R$F$1#1,FJ(3(1(2$F$1#3,FK(3|$Q$F$1#2,FJ(3$R$F$1#1,F\
J(3(1(2$Y5|$Y5$it1$Q$F$1#2,FJ(3$R$F$1#1,FJ(3(1(2$Q$F$1#2,FJ(3$R$F$1#1,FJ(3(1(2$F$1#2,FJ(3$Y5$_6$S\
$Q$F$1#2,FJ(3$R$F$1#1,FJ(3(1(2(2$Q$F$1#2,FJ(3$R$F$1#1,FJ(3(1(2$d8$S$F$1#3,FK(3$F$1,FK,FK(3$Y5$bQ$\
1$S$F$1#3(2$F$1,FK(2$w5$1$1$S|#3,FK,6K#0<0Q(6,FK(6$Yc1$1,FK(2(6^(6$Wa6$Q$F$1#2,FJ(3$R$F$1#1,FJ(3(\
1(2(1(6(6(6$dW2(6#0(4(2^^^/
_private.Init.Data.Nat.Lemmas.0.Nat.pow_le_pow_iff_left._simp_1_1 1 T$rw5#1#0(2/
_private.Init.Data.Nat.Lemmas.0.Nat.right_eq_add._proof_1_1 1 WP$1$1$R$r1$F$1#0$M$1$1$1,EI#1#0(6(\
3$F$1#1,SI(3(2(1#0$cB$F$1#1$M$1$1$1,EJ#2#1(6(3$F$1#2,SJ(3$F$1#1$M$1$1$1,EJ#2#1(6(3&WhA#2#3#0(3^$F\
$1#2,SJ(3&XhA#3#0#2(3^(4(1^^^/
_private.Init.Data.Nat.Lemmas.0.Nat.sub_lt_iff_lt_add'._proof_1_1 1 kW1$1$1$1$~1$1$l6#1#2(4$R$r1$\
V$1$o4$d1$1$1$1,MK#3#2(6#1(4$V$1$o4#3$M$1$1$1,c1K#2#1(6(4(2(1$c6$R$r1$V$1$o4$d1$1$1$1,ML#4#3(6#2(\
4$V$1$o4#4$M$1$1$1,c1L#3#2(6(4(2(1$R$r1$V$1$o4$d1$1$1$1,ML#4#3(6#2(4$V$1$o4#4$M$1$1$1,c1L#2#3(6(4\
(2(1$w5$1$S$M$1$1$1,c1L#3#2(6$M$1$1$1,c1L#2#3(6$1$R$r1$V$1$o4$d1$1$1$1,MM#5#4(6#3(4$V$1$o4#5#0(4(\
2(1^$Xf2#3#2(2(6#0$cB$V$1$o4$d1$1$1$1,ML#4#3(6#2(4$V$1$o4#4$M$1$1$1,c1L#2#3(6(4$V$1$o4$d1$1$1$1,M\
L#4#3(6#2(4&phA$d1$1$1$1,MM#5#4(6#3#0#4#5$lb1#5#4#2(3(6^$V$1$o4#4$M$1$1$1,c1L#2#3(6(4&qhA#5#3#4#0\
$d1$1$1$1,MM#5#4(6$lb1#5#4#2(3(6^(4(5^^^^^/
_private.Init.Data.Nat.Lemmas.0.Nat.sub_lt_iff_lt_add._proof_1_1 1 kW1$1$1$1$~1$1$l6#1#2(4$R$r1$V\
$1$o4$d1$1$1$1,MK#3#2(6#1(4$V$1$o4#3$M$1$1$1,c1K#1#2(6(4(2(1#0$cB$V$1$o4$d1$1$1$1,ML#4#3(6#2(4$V$\
1$o4#4$M$1$1$1,c1L#2#3(6(4$V$1$o4$d1$1$1$1,ML#4#3(6#2(4&phA$d1$1$1$1,MM#5#4(6#3#0#4#5$lb1#5#4#2(3\
(6^$V$1$o4#4$M$1$1$1,c1L#2#3(6(4&qhA#5#3#4#0$d1$1$1$1,MM#5#4(6$lb1#5#4#2(3(6^(4(1^^^^^/
_private.Init.Data.Nat.Log2.0.Nat.log2_rec_irrel 2 xF&ao1#9#B#7.vD#0(5/7&ao1#9#5#3.vD#0(5/
_private.Init.Data.Nat.Log2.0.Nat.log2_terminates.match_1_1 2 t5$~b5.~4.D$gc9(3/0$Yg4.X5.l5.s5#0(\
4/
_private.Init.Data.Nat.Mod.0.Nat.mul_lt_mul_left._proof_1_1 1 ee1$1$1$1$r1$V$1$o4$M$1$1$1,DJ$E$1$\
1$1,MJ#0#2(6#2(6$M$1$1$1,DJ$E$1$1$1,MJ#0#1(6#1(6(4$V$1$o4#2#1(4(2$R$r1$V$1$o4$M$1$1$1,DK$M$1$1$1,\
DK$E$1$1$1,MK#1#3(6#3(6#3(6$M$1$1$1,DK$M$1$1$1,DK$E$1$1$1,MK#1#2(6#2(6#2(6(4$V$1$o4#3#2(4(2(1$wZ1\
$V$1$o4#4#3(4$vO$1$l6#4#3(4$Z2$V$1$o4#4#3(4$vO$1$l6#4#3(4(2$s5^$hh1#4#3(2$V$1$o4#4#3(4#1$ht1$V$1$\
o4$M$1$1$1,DM$M$1$1$1,DM$E$1$1$1,MM#3#5(6#5(6#5(6$M$1$1$1,DM$M$1$1$1,DM$E$1$1$1,MM#3#4(6#4(6#4(6(\
4$V$1$o4#5#4(4&kiA#5#4#0#3$Y1$V$1$o4$M$1$1$1,DM$E$1$1$1,MM#3#5(6#5(6$M$1$1$1,DM$E$1$1$1,MM#3#4(6#\
4(6(4$V$1$o4#5#4(4#2#0(4(5#0(4(1^$vO$1$l6#4#3(4#1$gt1$V$1$o4$M$1$1$1,DM$M$1$1$1,DM$E$1$1$1,MM#3#5\
(6#5(6#5(6$M$1$1$1,DM$M$1$1$1,DM$E$1$1$1,MM#3#4(6#4(6#4(6(4$V$1$o4#5#4(4&liA#4#5#0#3$x1$R$V$1$o4$\
M$1$1$1,DM$E$1$1$1,MM#3#5(6#5(6$M$1$1$1,DM$E$1$1$1,MM#3#4(6#4(6(4(1$~1$1$l6$M$1$1$1,DM$E$1$1$1,MM\
#3#4(6#4(6$M$1$1$1,DM$E$1$1$1,MM#3#5(6#5(6(4$yx3$M$1$1$1,DM$E$1$1$1,MM#3#5(6#5(6$M$1$1$1,DM$E$1$1\
$1,MM#3#4(6#4(6(2$V$1$o4$M$1$1$1,DM$E$1$1$1,MM#3#5(6#5(6$M$1$1$1,DM$E$1$1$1,MM#3#4(6#4(6(4$Y1$R$V\
$1$o4#6#5(4(1$~1$1$l6#5#6(4$yx3#6#5(2#1$x1$V$1$o4$M$1$1$1,DN$E$1$1$1,MN#4#6(6#6(6$M$1$1$1,DN$E$1$\
1$1,MN#4#5(6#5(6(4$V$1$o4#6#5(4#3#0(4(5^(4(5&kd5#4#5#0(3(4(1^(6^^^^^/
_private.Init.Data.Nat.Sqrt.Lemmas.0.Nat.AM_GM._f 5 b4&wh3#1(1/S&xh3#1(1/zM&yh3#2#1(2/WL&zh3#2#1(\
2/s9&_h3#2#1!rw1(3/
_private.Init.Data.Nat.Sqrt.Lemmas.0.Nat.sqrt.iter_sq_le 6 v4&cZ1.u1.l3!s4(3/w3$mo1.t7#3#4#2#1#0(\
6/O&cZ1.j6.q6!g9(3/B&_Y5.e3#4!u9.j6!j9(5/p2&~Y5#4.a9#0.uA!qB.wA.X9!xB$k1$1$1$1$bE$1$fE(2.Y9.x2(6$\
iB.Y9.x2(2(A/d1&WZ5.uA.b9!WD.nC!qD.wA!bD(7/
_private.Init.Data.Nat.Sqrt.Lemmas.0.Nat.sqrt.iter_sq_le._proof_1_1 1 yC$1$1$R$V$1$o4$t2$1$1$1,DI\
$M$1$1$1,MI#0$t2$1$1$1,DI#1#0(6(6,b1I(6#0(4(1$V$1$o4$t2$1$1$1,DJ$M$1$1$1,MJ#1$t2$1$1$1,DJ#2#1(6(6\
,b1J(6#1(4$dL$s5#1#0(1(2^^^^/
_private.Init.Data.Nat.Sqrt.Lemmas.0.Nat.sqrt.iter_sq_le._proof_1_2 1 qO$j8.j7&se6.x3#2#0.~5#1$k1\
$1$1$1$bE$1$fE(2.y3.b1(6$iB.y3.b1(2(7(2/
_private.Init.Data.Nat.Sqrt.Lemmas.0.Nat.sqrt.lt_iter_succ_sq._proof_1_1 1 mL$k6$F$1$k1$1$1$1$bE$\
1$fE(2.e5.N(6$m1$1%0$q8%0(1(3(3$F$1$k1$1$1$1$bE$1$fE(2.e5.N(6.l1(3$s5$wR.e5(1$F$1$k1$1$1$1$bE$1$f\
E(2.e5.N(6$m1$1%0$q8%0(1(3(3$j8$m1$1%0$q8%0(1(3&qb7$k1$1$1$1$bE$1$fE(2,e5H,NH(6#0,~HH#2#1$iB,e5H,\
NH(2(6(2^$F$1$k1$1$1$1$bE$1$fE(2.e5.N(6.l1(3$j8$m1$1%0$q8%0(1(3&rb7$k1$1$1$1$bE$1$fE(2,e5H,NH(6#0\
,~HH#2#1$iB,e5H,NH(2(6(2^(6/
_private.Init.Data.Nat.Sqrt.Lemmas.0.Nat.sqrt.lt_iter_succ_sq._unary 8 v8&pn7._5.f7!p8(3/i3&pn7.q\
A#4!WC(3/3&qn7#7#4#3.qA!cC(5/Y1&pn7.qA.jC!dD(3/t5&zE/~5&sn7#8#5.hA!vO.tM!aP(6/1!cP/8&rn7#4#7.sH!d\
P#1#0!cJ(7/
_private.Init.Data.Nat.Sqrt.Lemmas.0.Nat.sqrt_isSqrt 9 r7$Y1.W2.~1$cJ.d1.~1$k2.d1$F$1.b1.Y1(3$ya4\
.b1(1!b5(4(3$x8$V$1$o4.Y1$XG$Wl2$ub5.y1.Z1(2.Z1(2(1(4$tYB$Wl2$ub5.y1.Z1(2.Z1(2(1(2(4/y1$qx3.x1(1/\
5!s9/Z1&eJ.u7!vA(2/q1&a1#0(1/t4&fJ.tC.YD!cH(3/v8&hJ.XD.xO!zP(3/k2&zE/Q&gJ#1.sQ!wQ.bR.xO!vR!YT.XD!\
ZQ(9/
_private.Init.Data.Nat.Sqrt.Lemmas.0.Nat.sqrt_isSqrt._proof_1_6 1 _M$k6$V$1$l2$1$W4$1$Z6$1$g5(2(2\
(2.i2.a2(4$V$1$l2$1$W4$1$Z6$1$g5(2(2(2.a2.i2(4$s5$jI$1$g5.i2.a2#0(5$V$1$l2$1$W4$1$Z6$1$g5(2(2(2.i\
2.a2(4$j8,u9H&fc1,c2H,h2H#2#0$iB,a2H,d1H(2(5(2^$V$1$l2$1$W4$1$Z6$1$g5(2(2(2.a2.i2(4$j8,u9H&gc1#2,\
c2H,h2H#0$iB,a2H,d1H(2(5(2^(6/
_private.Init.Data.Nat.Sqrt.Lemmas.0.Nat.sqrt_isSqrt._proof_1_7 1 XL$k6$F$1$k1$1$1$1$bE$1$fE(2._3\
.O(6$m1$1%0$q8%0(1(3(3$F$1$k1$1$1$1$bE$1$fE(2._3.O(6.V(3$s5$wR._3(1$F$1$k1$1$1$1$bE$1$fE(2._3.O(6\
$m1$1%0$q8%0(1(3(3$j8$m1$1%0$q8%0(1(3&ex5$k1$1$1$1$bE$1$fE(2,_3H,OH(6#0,_EH,_3H#1$iB,_3H,OH(2(6(2\
^$F$1$k1$1$1$1$bE$1$fE(2._3.O(6.V(3$j8$m1$1%0$q8%0(1(3&fx5$k1$1$1$1$bE$1$fE(2,_3H,OH(6#0,_EH,_3H#\
1$iB,_3H,OH(2(6(2^(6/
_private.Init.Data.NeZero.0.instNeZeroNatHMul.match_3 2 j3;h3F/M#0!e3(1/
_private.Init.Data.Order.Ord.0.Std.LawfulBEqCmp.lawfulEqCmp._simp_2 1 Z1$cp2#4#3#2#1#0(5/
_private.Init.Data.Prod.0.Prod.exists.match_1_1 1 W3#2$_4#7#6#1(3$W8#7#6#1(3#0(3/
_private.Init.Data.Prod.0.Prod.forall.match_1_1 1 a1#0$ua1#4#3#1(3$_Z1#4#3#1(3(2/
_private.Init.Data.Rat.Lemmas.0.Rat.floor_monotone._proof_1_1 1 vE$h1$h1$i7$1$Xo1#1(1,EI(3$R$V$2$\
sF,QJ$X1$2$u1$Xo1#2(1(3(4(1#0&p_2$X1$2$u1$Xo1#3(1(3$YI,EK$Xo1#3(1$Wy3$Xo1#3(1#1(2(3(2(1^^^^/
_private.Init.Data.Rat.Lemmas.0.Rat.floor_monotone._proof_1_2 1 wE$h1$h1$i7$1$Xo1#0(1,EI(3$R$V$2$\
sF,QJ$X1$2$u1$Xo1#1(1(3(4(1#0&p_2$X1$2$u1$Xo1#2(1(3$YI,EK$Xo1#2(1$Wy3$Xo1#2(1#1(2(3(2(1^^^^/
_private.Init.Data.Rat.Lemmas.0.Rat.le_of_mul_le_mul_left._simp_1_1 1 T$kaB$h1$q5#1#0(4/
_private.Init.Data.Rat.Lemmas.0.Rat.lt_iff._proof_1_2 1 yB$2$1$2$1$R$Z2$Q$V$2$sF#3,HK(4$~1$2$qA,H\
K#1(4(2$Z2$~1$2$qA#3,HK(4$V$2$sF,HK#1(4(2(2(1$R$~1$2$qA#2,HL(4(1#1$mM$Q$V$2$sF#5,HM(4$~1$2$qA,HM#\
3(4(2$Z2$~1$2$qA#5,HM(4$V$2$sF,HM#3(4(2$mM$~1$2$qA#5,HM(4$V$2$sF,HM#3(4&dl7#3#0(2(3(3(1^^^^^^/
_private.Init.Data.Rat.Lemmas.0.Rat.lt_iff._proof_1_3 1 mA$hC.D&oW9.i3#0.~4(3(2/
_private.Init.Data.Rat.Lemmas.0.Rat.lt_iff._proof_1_4 1 aD$2$1$2$1$R$Z2$Q$V$2$sF#3,HK(4$~1$2$qA,H\
K#1(4(2$Z2$~1$2$qA#3,HK(4$V$2$sF,HK#1(4(2(2(1$R$~1$2$qA,HL#4(4(1#1$mM$Q$V$2$sF#5,HM(4$~1$2$qA,HM#\
3(4(2$Z2$~1$2$qA#5,HM(4$V$2$sF,HM#3(4(2$WQ$~1$2$qA#5,HM(4$V$2$sF,HM#3(4&dq1#5#0(2(3(3(1^^^^^^/
_private.Init.Data.Rat.Lemmas.0.Rat.lt_iff._proof_1_5 1 mA$hC.D&oW9.n3#0.W5(3(2/
_private.Init.Data.Rat.Lemmas.0.Rat.lt_iff_sub_pos._simp_1_1 1 T$WgB$h1$q5#1#0(4/
_private.Init.Data.Rat.Lemmas.0.Rat.nonneg_antisymm._proof_1_3 1 sC$k6$V$2$l2$2$W4$2$Z6$2$WB(2(2(\
2.e1.C(4$V$2$l2$2$W4$2$Z6$2$WB(2(2(2.C.e1(4$s5$jI$2$WB.e1.C#0(5$V$2$l2$2$W4$2$Z6$2$WB(2(2(2.e1.C(\
4$hC,CH&cJ,e1H#0#3(3(2^$V$2$l2$2$W4$2$Z6$2$WB(2(2(2.C.e1(4$hC,CH&kj5,e1H#0#2(3(2^(6/
_private.Init.Data.Rat.Lemmas.0.Rat.nonneg_antisymm._simp_1_1 1 d1$ww5#0(1/
_private.Init.Data.Subtype.Basic.0.Subtype.forall.match_1_1 1 i1#0$ed1#4.X1#1(3$fu5#4.X1#1(3(2/
_private.Init.Grind.FieldNormNum.0.Lean.Grind.Field.NormNum.nonzero_helper 1 jD$am3.wB.zB!zC!bD#0\
(5/
_private.Init.Grind.Module.Basic.0.Lean.Grind.IntModule.mul_zsmul_aux 1 cF!bF/
_private.Init.Grind.Order.0.Lean.Grind.Order.int_lt._proof_1_1 1 oE$hC.x1&g_2#4#3#2#1#0(5(2/
_private.Init.Grind.Order.0.Lean.Grind.Order.le_eq_true_of_le_k._proof_1_1 1 gA$hC.G&~h3#3#2#1#0(\
4(2/
_private.Init.Grind.Order.0.Lean.Grind.Order.le_unsat_k._proof_1_1 1 k8$hC.D&cJ#2#1#0(3(2/
_private.Init.Grind.Order.0.Lean.Grind.Order.lt_eq_true_of_lt_k._proof_1_1 1 gA$hC.G&~h3#3#2#1#0(\
4(2/
_private.Init.Grind.Order.0.Lean.Grind.Order.lt_unsat_k._proof_1_1 1 c8$hC.D&it6#2#1#0(3(2/
_private.Init.Grind.Ordered.Int.0.Lean.Grind.instLawfulOrderLTInt._proof_1 1 lL$~ZC.T.a1#0$hhB$2$\
ie2#2#1(4(4/
_private.Init.Grind.Ordered.Int.0.Lean.Grind.instOrderedAddInt._proof_1 1 wK$2$2$2$R$r1$~1$2$qA#2\
#1(4$~1$2$qA$M$2$2$2,JJ#2#0(6$M$2$2$2,JJ#1#0(6(4(2(1#0$cB$~1$2$qA#3#2(4$~1$2$qA$M$2$2$2,JK#3#1(6$\
M$2$2$2,JK#2#1(6(4$~1$2$qA#3#2(4&rhA#4#3#0#2(4^$~1$2$qA$M$2$2$2,JK#3#1(6$M$2$2$2,JK#2#1(6(4&shA#4\
#2#3#0(4^(4(1^^^^/
_private.Init.Grind.Ordered.Int.0.Lean.Grind.instOrderedRingInt._proof_1 1 p4$c6.c1$s5$q6.c1#0(2$\
zy1(4/
_private.Init.Grind.Ordered.Linarith.0.Lean.Grind.Linarith.Poly.denote'.go.match_1.eq_3 1 h9$hp2.\
n1.o3.x4,h4F,n4F$bi1.o3#0(2(6/
_private.Init.Grind.Ordered.Linarith.0.Lean.Grind.Linarith.Poly.denote'.go.match_1.splitter 1 x2,\
m2D/
_private.Init.Grind.Ordered.Linarith.0.Lean.Grind.Linarith.instBEqPoly.beq.match_1.eq_3 2 cG!~F/l\
A!mQ/
_private.Init.Grind.Ordered.Linarith.0.Lean.Grind.Linarith.instBEqPoly.beq.match_1.splitter 1 e8;\
a8D/
_private.Init.Grind.Ordered.Module.0.Lean.Grind.OrderedAdd.zsmul_pos_iff._proof_1_4 1 s9$hC.Y1&zs\
4.w2#0.~3(3(2/
_private.Init.Grind.Ordered.Ring.0.Lean.Grind.OrderedRing.le_of_intCast_le_intCast._proof_1_1 1 _\
9$hC.B&h_2#2#3#1#0(4(2/
_private.Init.Grind.Ordered.Ring.0.Lean.Grind.OrderedRing.le_of_intCast_le_intCast._proof_1_2 1 g\
9$1$~1$1$l6$M$1$1$1,CH#0,MH(6,SH(4$_x3#1#0(2^^/
_private.Init.Grind.Ordered.Ring.0.Lean.Grind.OrderedRing.lt_of_intCast_lt_intCast._proof_1_1 1 w\
9$hC.B&mx3#2#3#1#0(4(2/
_private.Init.Grind.Ordered.Ring.0.Lean.Grind.OrderedRing.lt_of_intCast_lt_intCast._proof_1_2 1 r\
A$j8.S&kh4#1#0(2(2/
_private.Init.Grind.Ordered.Ring.0.Lean.Grind.OrderedRing.nonneg_intCast_of_nonneg._proof_1_1 1 q\
7$hC.C&_s4.f4#0.i2!g5!m3(5(2/
_private.Init.Grind.Ordered.Ring.0.Lean.Grind.OrderedRing.nonpos_intCast_of_nonpos._proof_1_1 1 X\
A$hC.D&XZ5#2#1#0(3(2/
_private.Init.Grind.Ordered.Ring.0.Lean.Grind.OrderedRing.pos_intCast_of_pos._proof_1_1 1 w9$hC.C\
&te6.u4#0.m2!~6!r3(5(2/
_private.Init.Grind.Ring.Basic.0.Lean.Grind.IsCharP.intCast_eq_zero_iff._proof_1_7 1 x7$hC.W1&jt6\
.k3#0.r7(3(2/
_private.Init.Grind.Ring.Basic.0.Lean.Grind.IsCharP.intCast_eq_zero_iff._proof_1_8 1 YE$k6$V$1$l2\
$1$W4$1$Z6$1$g5(2(2(2#3.C(4$V$1$l2$1$W4$1$Z6$1$g5(2(2(2.C#3(4$s5$jI$1$g5#3.C#1(5$V$1$l2$1$W4$1$Z6\
$1$g5(2(2(2#3.C(4$j8,CH&Y3#4#0(2(2^$V$1$l2$1$W4$1$Z6$1$g5(2(2(2.C#3(4$j8,CH&YZ5#4#0#1(3(2^(6/
_private.Init.Grind.Ring.Basic.0.Lean.Grind.IsCharP.intCast_eq_zero_iff._proof_1_9 1 tB$1$1$V$1$o\
4$k1$1$1$1,CI$M$1$1$1,LI#0,VI(6#1(6#1(4$F$2$d1$2$2$2,m1J$X1$2$u1#2(3$X1$2$u1$k1$1$1$1,CJ$M$1$1$1,\
LJ#1,VJ(6#2(6(3(6,b2J(3$hC,b2K&tn7$X1$2$u1#3(3$X1$2$u1$k1$1$1$1,CK$M$1$1$1,LK#2,VK(6#3(6(3#0$YI$k\
1$1$1$1,CK$M$1$1$1,LK#2,VK(6#3(6#3#1(3(4(2^^^^/
_private.Init.Grind.Ring.Basic.0.Lean.Grind.IsCharP.mk'._proof_1 1 jB$j8.W7&iq8#3#2#1#0(4(2/
_private.Init.Grind.Ring.Basic.0.Lean.Grind.IsCharP.mk'_aux 3 ~7$r3.Y5#0(2/z6$oa1#2#0(2/y6&Zi9#8#\
7#6#1!vL(5/
_private.Init.Grind.Ring.Basic.0.Lean.Grind.IsCharP.mk'_aux._proof_1_1 1 xX1$1$1$1$~1$1$l6#1#2(4$\
R$r1$F$1$d1$1$1$1,KK#3#2(6,W1K(3$F$1#3#2(3(2(1$1$1$~1$1$l6#0#1(4$R$r1$F$1$d1$1$1$1,KO#2#1(6,W1O(3\
$F$1#2#1(3(2(1$k6$Q$F$1$d1$1$1$1,KP#3#2(6,W1P(3$R$F$1#3#2(3(1(2$Q$R$F$1$d1$1$1$1,KP#3#2(6,W1P(3(1\
$F$1#3#2(3(2$s5$~f8$F$1$d1$1$1$1,KP#3#2(6,W1P(3$F$1#3#2(3$s4$F$1$d1$1$1$1,KP#3#2(6,W1P(3(1$s4$F$1\
#3#2(3(1#0(5$Q$F$1$d1$1$1$1,KP#3#2(6,W1P(3$R$F$1#3#2(3(1(2$k6$Q$~1$1$l6#3#4(4$F$2$X1$2$u1$d1$1$1$\
1,KQ#4#3(6(3$d1$2$2$2,u2Q$X1$2$u1#4(3$X1$2$u1#3(3(6(3(2$Q$V$1$o4#4#3(4$F$2$X1$2$u1$d1$1$1$1,KQ#4#\
3(6(3,i3Q(3(2$s5$Wg8#4#3(2$Q$~1$1$l6#3#4(4$F$2$X1$2$u1$d1$1$1$1,KQ#4#3(6(3$d1$2$2$2,u2Q$X1$2$u1#4\
(3$X1$2$u1#3(3(6(3(2$k6$V$1$o4#5#4(4$vj2$1$o4#5#4(4$s5$sx3#5#4$yE$F$1$d1$1$1$1,KR#5#4(6,W1R(3$R$F\
$1#5#4(3(1#1(3(3$V$1$o4#5#4(4$hC,i3S&fo2$X1$2$u1#5(3$X1$2$u1#6(3$_K#5#6#4(3$YI#6#5#0(3(4(2^$vj2$1\
$o4#5#4(4$hC,i3S&qjA$X1$2$u1#5(3$X1$2$u1#6(3$YI#5#6#0(3$X1$2$u1$d1$1$1$1,KS#6#5(6(3#1<1Q$_E$d1$1$\
1$1,KS#6#5(6,W1S$tD$F$1$d1$1$1$1,KS#6#5(6,W1S(3$R$F$1#6#5(3(1#2(3(3(6(2^(6^$Q$V$1$o4#4#3(4$F$2$X1\
$2$u1$d1$1$1$1,KQ#4#3(6(3,i3Q(3(2$hC,i3R&fo2$X1$2$u1#4(3$X1$2$u1#5(3$_K#4#5#3(3$YI#5#4#0<0Q(3(4(2\
^(6^$Q$R$F$1$d1$1$1$1,KP#3#2(6,W1P(3(1$F$1#3#2(3(2$k6$F$1$M$1$1$1$p8$1$hB(2$d1$1$1$1,KQ#4#3(6#3(6\
#4(3$F$1$d1$1$1$1,KQ#4#3(6,W1Q(3$s5$pQ#4#3(2$F$1$M$1$1$1$p8$1$hB(2$d1$1$1$1,KQ#4#3(6#3(6#4(3$k6$V\
$1$o4$d1$1$1$1,KR#5#4(6,W1R(4$vj2$1$o4$d1$1$1$1,KR#5#4(6,W1R(4$s5$sx3$d1$1$1$1,KR#5#4(6,W1R$tD$R$\
F$1$d1$1$1$1,KR#5#4(6,W1R(3(1$F$1#5#4(3#1(3(3$V$1$o4$d1$1$1$1,KR#5#4(6,W1R(4$hC,i3S&cJ$X1$2$u1$d1\
$1$1$1,KS#6#5(6(3$YI$d1$1$1$1,KS#6#5(6,W1S#0(3$aJ$d1$1$1$1,KS#6#5(6(1(3(2^$vj2$1$o4$d1$1$1$1,KR#5\
#4(6,W1R(4$hC,i3S&Yt9$X1$2$u1$d1$1$1$1,KS#6#5(6(3$X1$2$u1#5(3$X1$2$u1#6(3$_E$M$1$1$1$p8$1$hB(2$d1\
$1$1$1,KS#6#5(6#5(6#6#1(3$YI,W1S$d1$1$1$1,KS#6#5(6#0(3$_E#6#5$yE$R$F$1$d1$1$1$1,KS#6#5(6,W1S(3(1$\
F$1#6#5(3#2(3(3(6(2^(6^$F$1$d1$1$1$1,KQ#4#3(6,W1Q(3$k6$V$1$o4$d1$1$1$1,KR#5#4(6,W1R(4$vj2$1$o4$d1\
$1$1$1,KR#5#4(6,W1R(4$s5$sx3$d1$1$1$1,KR#5#4(6,W1R$tD$R$F$1$d1$1$1$1,KR#5#4(6,W1R(3(1$F$1#5#4(3#1\
(3(3$V$1$o4$d1$1$1$1,KR#5#4(6,W1R(4$hC,i3S&bJ$X1$2$u1$d1$1$1$1,KS#6#5(6(3$_E$d1$1$1$1,KS#6#5(6,W1\
S#1(3$YI$d1$1$1$1,KS#6#5(6,W1S#0(3(3(2^$vj2$1$o4$d1$1$1$1,KR#5#4(6,W1R(4$hC,i3S&WJ$X1$2$u1$d1$1$1\
$1,KS#6#5(6(3$_E$d1$1$1$1,KS#6#5(6,W1S#1(3$YI,W1S$d1$1$1$1,KS#6#5(6#0(3(3(2^(6^(6^(6^^^^#4#3#1#0(\
4^^^^^/
_private.Init.Grind.Ring.Basic.0.Lean.Grind.IsCharP.mk'_aux._proof_1_2 1 tD$k6$V$1$l2$1$W4$1$Z6$1\
$g5(2(2(2#2.C(4$V$1$l2$1$W4$1$Z6$1$g5(2(2(2.C#2(4$s5$jI$1$g5#2.C#1(5$V$1$l2$1$W4$1$Z6$1$g5(2(2(2#\
2.C(4$j8,CH&Y3#3#0(2(2^$V$1$l2$1$W4$1$Z6$1$g5(2(2(2.C#2(4$j8,CH&YZ5#3#0#1(3(2^(6/
_private.Init.Grind.Ring.Basic.0.Lean.Grind.IsCharP.mk'_aux._proof_1_3 1 iP$c6$F$1#6.Y2(3$s5$q6$F\
$1#6.Y2(3#0(2$x1$F$1,_2F.X2(3$F$1#6.Y2(3$sc9#5#6.X2#3(4#1(4(4/
_private.Init.Grind.Ring.Basic.0.Lean.Grind.IsCharP.mk'_aux._proof_1_4 1 sI$j8.zD&Xb2#6#7#4#2#5#3\
#0#1(8(2/
_private.Init.Grind.Ring.Basic.0.Lean.Grind.IsCharP.mk'_aux._proof_1_5 1 g~1$1$1$1$~1$1$l6#1#2(4$\
1$1$F$1$M$1$1$1,IM#5$E$1$1$1,TM#1#3(6(6$M$1$1$1,IM#4$E$1$1$1,TM#0#3(6(6(3$R$F$1$d1$1$1$1,p1N#6#5(\
6$d1$1$1$1,p1N$E$1$1$1,TN#1#4(6$E$1$1$1,TN#2#4(6(6(3(1$k6$V$1$l2$1$W4$1$Z6$1$g5(2(2(2$d1$1$1$1,p1\
O#7#6(6$d1$1$1$1,p1O$E$1$1$1,TO#2#5(6$E$1$1$1,TO#3#5(6(6(4$V$1$l2$1$W4$1$Z6$1$g5(2(2(2$d1$1$1$1,p\
1O$E$1$1$1,TO#2#5(6$E$1$1$1,TO#3#5(6(6$d1$1$1$1,p1O#7#6(6(4$s5$jI$1$g5$d1$1$1$1,p1O#7#6(6$d1$1$1$\
1,p1O$E$1$1$1,TO#2#5(6$E$1$1$1,TO#3#5(6(6#0(5$V$1$l2$1$W4$1$Z6$1$g5(2(2(2$d1$1$1$1,p1O#7#6(6$d1$1\
$1$1,p1O$E$1$1$1,TO#2#5(6$E$1$1$1,TO#3#5(6(6(4$k6$F$1$M$1$1$1,IP$d1$1$1$1,p1P$E$1$1$1,TP#3#6(6$E$\
1$1$1,TP#4#6(6(6$E$1$1$1,TP#4#6(6(6$E$1$1$1,TP#3#6(6(3$F$1$d1$1$1$1,p1P$E$1$1$1,TP#3#6(6$E$1$1$1,\
TP#4#6(6(6,yCP(3$s5$pQ$E$1$1$1,TP#3#6(6$E$1$1$1,TP#4#6(6(2$F$1$M$1$1$1,IP$d1$1$1$1,p1P$E$1$1$1,TP\
#3#6(6$E$1$1$1,TP#4#6(6(6$E$1$1$1,TP#4#6(6(6$E$1$1$1,TP#3#6(6(3$j8,yCQ&co2$d1$1$1$1,p1Q$E$1$1$1,T\
Q#4#7(6$E$1$1$1,TQ#5#7(6(6#5#7#4#0#9#8#3$d1$1$1$1,p1Q#9#8(6#1$dI#9#8(2(B(2^$F$1$d1$1$1$1,p1P$E$1$\
1$1,TP#3#6(6$E$1$1$1,TP#4#6(6(6,yCP(3$j8,yCQ&bo2$d1$1$1$1,p1Q$E$1$1$1,TQ#4#7(6$E$1$1$1,TQ#5#7(6(6\
#0$d1$1$1$1,p1Q#9#8(6#1(4(2^(6^$V$1$l2$1$W4$1$Z6$1$g5(2(2(2$d1$1$1$1,p1O$E$1$1$1,TO#2#5(6$E$1$1$1\
,TO#3#5(6(6$d1$1$1$1,p1O#7#6(6(4$k6$F$1$M$1$1$1,IP$d1$1$1$1,p1P#8#7(6#7(6#8(3$F$1$d1$1$1$1,p1P#8#\
7(6,yCP(3$s5$pQ#8#7(2$F$1$M$1$1$1,IP$d1$1$1$1,p1P#8#7(6#7(6#8(3$j8,yCQ&do2$d1$1$1$1,p1Q#9#8(6#8#9\
#0#5#7#4#3$d1$1$1$1,p1Q$E$1$1$1,TQ#4#7(6$E$1$1$1,TQ#5#7(6(6#1$dI$E$1$1$1,TQ#4#7(6$E$1$1$1,TQ#5#7(\
6(2(B(2^$F$1$d1$1$1$1,p1P#8#7(6,yCP(3$j8,yCQ&bo2$d1$1$1$1,p1Q#9#8(6#0$d1$1$1$1,p1Q$E$1$1$1,TQ#4#7\
(6$E$1$1$1,TQ#5#7(6(6#1(4(2^(6^(6^^^^^^^^/
_private.Init.Grind.Ring.Basic.0.Lean.Grind.Ring.intCast_add._proof_1_3 1 cP$1$1$vO$1$l6#1$M$1$1$\
1,EI#0,OI(6(4$R$F$2$M$2$2$2,a1J$X1$2$u1#2(3$w2$2$WG$X1$2$u1$M$1$1$1,EJ#1,OJ(6(3(3(6$X1$2$u1$d1$1$\
1$1,_1J#2$M$1$1$1,EJ#1,OJ(6(6(3(3(1$k6$V$2$l2$2$W4$2$Z6$2$WB(2(2(2$M$2$2$2,a1K$X1$2$u1#3(3$w2$2$W\
G$X1$2$u1$M$1$1$1,EK#2,OK(6(3(3(6$X1$2$u1$d1$1$1$1,_1K#3$M$1$1$1,EK#2,OK(6(6(3(4$V$2$l2$2$W4$2$Z6\
$2$WB(2(2(2$X1$2$u1$d1$1$1$1,_1K#3$M$1$1$1,EK#2,OK(6(6(3$M$2$2$2,a1K$X1$2$u1#3(3$w2$2$WG$X1$2$u1$\
M$1$1$1,EK#2,OK(6(3(3(6(4$s5$jI$2$WB$M$2$2$2,a1K$X1$2$u1#3(3$w2$2$WG$X1$2$u1$M$1$1$1,EK#2,OK(6(3(\
3(6$X1$2$u1$d1$1$1$1,_1K#3$M$1$1$1,EK#2,OK(6(6(3#0(5$V$2$l2$2$W4$2$Z6$2$WB(2(2(2$M$2$2$2,a1K$X1$2\
$u1#3(3$w2$2$WG$X1$2$u1$M$1$1$1,EK#2,OK(6(3(3(6$X1$2$u1$d1$1$1$1,_1K#3$M$1$1$1,EK#2,OK(6(6(3(4$k6\
$F$1$M$1$1$1,EL$d1$1$1$1,_1L#4$M$1$1$1,EL#3,OL(6(6$M$1$1$1,EL#3,OL(6(6#4(3$F$1$d1$1$1$1,_1L#4$M$1\
$1$1,EL#3,OL(6(6,q9L(3$s5$pQ#4$M$1$1$1,EL#3,OL(6(2$F$1$M$1$1$1,EL$d1$1$1$1,_1L#4$M$1$1$1,EL#3,OL(\
6(6$M$1$1$1,EL#3,OL(6(6#4(3$hC,f4M&i_2$X1$2$u1#5(3$X1$2$u1#4(3$X1$2$u1$d1$1$1$1,_1M#5$M$1$1$1,EM#\
4,OM(6(6(3#1$_E$M$1$1$1,EM$d1$1$1$1,_1M#5$M$1$1$1,EM#4,OM(6(6$M$1$1$1,EM#4,OM(6(6#5#0(3(5(2^$F$1$\
d1$1$1$1,_1L#4$M$1$1$1,EL#3,OL(6(6,q9L(3$hC,f4M&ghA$X1$2$u1#5(3$X1$2$u1#4(3$X1$2$u1$d1$1$1$1,_1M#\
5$M$1$1$1,EM#4,OM(6(6(3#1$_K$M$1$1$1,EM#4,OM(6#5#3(3$_E$d1$1$1$1,_1M#5$M$1$1$1,EM#4,OM(6(6,q9M#0(\
3(6(2^(6^$V$2$l2$2$W4$2$Z6$2$WB(2(2(2$X1$2$u1$d1$1$1$1,_1K#3$M$1$1$1,EK#2,OK(6(6(3$M$2$2$2,a1K$X1\
$2$u1#3(3$w2$2$WG$X1$2$u1$M$1$1$1,EK#2,OK(6(3(3(6(4$hC,f4L&j_2$X1$2$u1$d1$1$1$1,_1L#4$M$1$1$1,EL#\
3,OL(6(6(3$X1$2$u1#4(3$X1$2$u1#3(3#0$_K#4$M$1$1$1,EL$d1$1$1$1,_1L#4$M$1$1$1,EL#3,OL(6(6$M$1$1$1,E\
L#3,OL(6(6$dI#4$M$1$1$1,EL#3,OL(6(2(3(5(2^(6^^^^/
_private.Init.Grind.Ring.Basic.0.Lean.Grind.Ring.intCast_add._proof_1_4 1 pS$1$1$R$vO$1$l6#1$M$1$\
1$1,FI#0,PI(6(4(1$R$F$2$M$2$2$2,b1J$X1$2$u1#2(3$w2$2$WG$X1$2$u1$M$1$1$1,FJ#1,PJ(6(3(3(6$w2$2$WG$X\
1$2$u1$d1$1$1$1,~1J$M$1$1$1,FJ#1,PJ(6#2(6(3(3(3(1$k6$V$2$l2$2$W4$2$Z6$2$WB(2(2(2$M$2$2$2,b1K$X1$2\
$u1#3(3$w2$2$WG$X1$2$u1$M$1$1$1,FK#2,PK(6(3(3(6$w2$2$WG$X1$2$u1$d1$1$1$1,~1K$M$1$1$1,FK#2,PK(6#3(\
6(3(3(4$V$2$l2$2$W4$2$Z6$2$WB(2(2(2$w2$2$WG$X1$2$u1$d1$1$1$1,~1K$M$1$1$1,FK#2,PK(6#3(6(3(3$M$2$2$\
2,b1K$X1$2$u1#3(3$w2$2$WG$X1$2$u1$M$1$1$1,FK#2,PK(6(3(3(6(4$s5$jI$2$WB$M$2$2$2,b1K$X1$2$u1#3(3$w2\
$2$WG$X1$2$u1$M$1$1$1,FK#2,PK(6(3(3(6$w2$2$WG$X1$2$u1$d1$1$1$1,~1K$M$1$1$1,FK#2,PK(6#3(6(3(3#0(5$\
V$2$l2$2$W4$2$Z6$2$WB(2(2(2$M$2$2$2,b1K$X1$2$u1#3(3$w2$2$WG$X1$2$u1$M$1$1$1,FK#2,PK(6(3(3(6$w2$2$\
WG$X1$2$u1$d1$1$1$1,~1K$M$1$1$1,FK#2,PK(6#3(6(3(3(4$hC,i4L&Wi3$X1$2$u1#4(3$X1$2$u1#3(3$X1$2$u1$d1\
$1$1$1,~1L$M$1$1$1,FL#3,PL(6#4(6(3#0$_K$M$1$1$1,FL#3,PL(6$M$1$1$1,FL$d1$1$1$1,~1L$M$1$1$1,FL#3,PL\
(6#4(6#4(6$dI$M$1$1$1,FL#3,PL(6#4(2(3(5(2^$V$2$l2$2$W4$2$Z6$2$WB(2(2(2$w2$2$WG$X1$2$u1$d1$1$1$1,~\
1K$M$1$1$1,FK#2,PK(6#3(6(3(3$M$2$2$2,b1K$X1$2$u1#3(3$w2$2$WG$X1$2$u1$M$1$1$1,FK#2,PK(6(3(3(6(4$k6\
$F$1$M$1$1$1,FL$d1$1$1$1,~1L$M$1$1$1,FL#3,PL(6#4(6#4(6$M$1$1$1,FL#3,PL(6(3$F$1$d1$1$1$1,~1L$M$1$1\
$1,FL#3,PL(6#4(6,vAL(3$s5$pQ$M$1$1$1,FL#3,PL(6#4(2$F$1$M$1$1$1,FL$d1$1$1$1,~1L$M$1$1$1,FL#3,PL(6#\
4(6#4(6$M$1$1$1,FL#3,PL(6(3$hC,i4M&Xi3$X1$2$u1$d1$1$1$1,~1M$M$1$1$1,FM#4,PM(6#5(6(3$X1$2$u1#5(3$X\
1$2$u1#4(3#1$_E$M$1$1$1,FM$d1$1$1$1,~1M$M$1$1$1,FM#4,PM(6#5(6#5(6$M$1$1$1,FM#4,PM(6#0(3(5(2^$F$1$\
d1$1$1$1,~1L$M$1$1$1,FL#3,PL(6#4(6,vAL(3$j8,vAM&Yi3$d1$1$1$1,~1M$M$1$1$1,FM#4,PM(6#5(6#0#5#4#3$dI\
$M$1$1$1,FM#4,PM(6#5(2(6(2^(6^(6^^^^/
_private.Init.Grind.Ring.Basic.0.Lean.Grind.Ring.intCast_add._proof_1_5 1 qJ$j8.WA&nx3#4#3#2#0(4(\
2/
_private.Init.Grind.Ring.Basic.0.Lean.Grind.Ring.intCast_add._proof_1_6 1 kP$1$1$vO$1$l6#0$M$1$1$\
1,EI#1,OI(6(4$R$F$2$M$2$2$2,a1J$w2$2$WG$X1$2$u1$M$1$1$1,EJ#2,OJ(6(3(3$X1$2$u1#1(3(6$X1$2$u1$d1$1$\
1$1,_1J#1$M$1$1$1,EJ#2,OJ(6(6(3(3(1$k6$V$2$l2$2$W4$2$Z6$2$WB(2(2(2$M$2$2$2,a1K$w2$2$WG$X1$2$u1$M$\
1$1$1,EK#3,OK(6(3(3$X1$2$u1#2(3(6$X1$2$u1$d1$1$1$1,_1K#2$M$1$1$1,EK#3,OK(6(6(3(4$V$2$l2$2$W4$2$Z6\
$2$WB(2(2(2$X1$2$u1$d1$1$1$1,_1K#2$M$1$1$1,EK#3,OK(6(6(3$M$2$2$2,a1K$w2$2$WG$X1$2$u1$M$1$1$1,EK#3\
,OK(6(3(3$X1$2$u1#2(3(6(4$s5$jI$2$WB$M$2$2$2,a1K$w2$2$WG$X1$2$u1$M$1$1$1,EK#3,OK(6(3(3$X1$2$u1#2(\
3(6$X1$2$u1$d1$1$1$1,_1K#2$M$1$1$1,EK#3,OK(6(6(3#0(5$V$2$l2$2$W4$2$Z6$2$WB(2(2(2$M$2$2$2,a1K$w2$2\
$WG$X1$2$u1$M$1$1$1,EK#3,OK(6(3(3$X1$2$u1#2(3(6$X1$2$u1$d1$1$1$1,_1K#2$M$1$1$1,EK#3,OK(6(6(3(4$k6\
$F$1$M$1$1$1,EL$d1$1$1$1,_1L#3$M$1$1$1,EL#4,OL(6(6$M$1$1$1,EL#4,OL(6(6#3(3$F$1$d1$1$1$1,_1L#3$M$1\
$1$1,EL#4,OL(6(6,r9L(3$s5$pQ#3$M$1$1$1,EL#4,OL(6(2$F$1$M$1$1$1,EL$d1$1$1$1,_1L#3$M$1$1$1,EL#4,OL(\
6(6$M$1$1$1,EL#4,OL(6(6#3(3$hC,f4M&lh4$X1$2$u1#5(3$X1$2$u1#4(3$X1$2$u1$d1$1$1$1,_1M#4$M$1$1$1,EM#\
5,OM(6(6(3#1$_E$M$1$1$1,EM$d1$1$1$1,_1M#4$M$1$1$1,EM#5,OM(6(6$M$1$1$1,EM#5,OM(6(6#4#0(3(5(2^$F$1$\
d1$1$1$1,_1L#3$M$1$1$1,EL#4,OL(6(6,r9L(3$hC,f4M&thA$X1$2$u1#5(3$X1$2$u1#4(3$X1$2$u1$d1$1$1$1,_1M#\
4$M$1$1$1,EM#5,OM(6(6(3#1$_K$M$1$1$1,EM#5,OM(6#4#3(3$_E$d1$1$1$1,_1M#4$M$1$1$1,EM#5,OM(6(6,r9M#0(\
3(6(2^(6^$V$2$l2$2$W4$2$Z6$2$WB(2(2(2$X1$2$u1$d1$1$1$1,_1K#2$M$1$1$1,EK#3,OK(6(6(3$M$2$2$2,a1K$w2\
$2$WG$X1$2$u1$M$1$1$1,EK#3,OK(6(3(3$X1$2$u1#2(3(6(4$hC,f4L&mh4$X1$2$u1$d1$1$1$1,_1L#3$M$1$1$1,EL#\
4,OL(6(6(3$X1$2$u1#4(3$X1$2$u1#3(3#0$_K#3$M$1$1$1,EL$d1$1$1$1,_1L#3$M$1$1$1,EL#4,OL(6(6$M$1$1$1,E\
L#4,OL(6(6$dI#3$M$1$1$1,EL#4,OL(6(2(3(5(2^(6^^^^/
_private.Init.Grind.Ring.Basic.0.Lean.Grind.Ring.intCast_add._proof_1_7 1 xS$1$1$R$vO$1$l6#0$M$1$\
1$1,FI#1,PI(6(4(1$R$F$2$M$2$2$2,b1J$w2$2$WG$X1$2$u1$M$1$1$1,FJ#2,PJ(6(3(3$X1$2$u1#1(3(6$w2$2$WG$X\
1$2$u1$d1$1$1$1,~1J$M$1$1$1,FJ#2,PJ(6#1(6(3(3(3(1$k6$V$2$l2$2$W4$2$Z6$2$WB(2(2(2$M$2$2$2,b1K$w2$2\
$WG$X1$2$u1$M$1$1$1,FK#3,PK(6(3(3$X1$2$u1#2(3(6$w2$2$WG$X1$2$u1$d1$1$1$1,~1K$M$1$1$1,FK#3,PK(6#2(\
6(3(3(4$V$2$l2$2$W4$2$Z6$2$WB(2(2(2$w2$2$WG$X1$2$u1$d1$1$1$1,~1K$M$1$1$1,FK#3,PK(6#2(6(3(3$M$2$2$\
2,b1K$w2$2$WG$X1$2$u1$M$1$1$1,FK#3,PK(6(3(3$X1$2$u1#2(3(6(4$s5$jI$2$WB$M$2$2$2,b1K$w2$2$WG$X1$2$u\
1$M$1$1$1,FK#3,PK(6(3(3$X1$2$u1#2(3(6$w2$2$WG$X1$2$u1$d1$1$1$1,~1K$M$1$1$1,FK#3,PK(6#2(6(3(3#0(5$\
V$2$l2$2$W4$2$Z6$2$WB(2(2(2$M$2$2$2,b1K$w2$2$WG$X1$2$u1$M$1$1$1,FK#3,PK(6(3(3$X1$2$u1#2(3(6$w2$2$\
WG$X1$2$u1$d1$1$1$1,~1K$M$1$1$1,FK#3,PK(6#2(6(3(3(4$hC,i4L&~s4$X1$2$u1#4(3$X1$2$u1#3(3$X1$2$u1$d1\
$1$1$1,~1L$M$1$1$1,FL#4,PL(6#3(6(3#0$_K$M$1$1$1,FL#4,PL(6$M$1$1$1,FL$d1$1$1$1,~1L$M$1$1$1,FL#4,PL\
(6#3(6#3(6$dI$M$1$1$1,FL#4,PL(6#3(2(3(5(2^$V$2$l2$2$W4$2$Z6$2$WB(2(2(2$w2$2$WG$X1$2$u1$d1$1$1$1,~\
1K$M$1$1$1,FK#3,PK(6#2(6(3(3$M$2$2$2,b1K$w2$2$WG$X1$2$u1$M$1$1$1,FK#3,PK(6(3(3$X1$2$u1#2(3(6(4$k6\
$F$1$M$1$1$1,FL$d1$1$1$1,~1L$M$1$1$1,FL#4,PL(6#3(6#3(6$M$1$1$1,FL#4,PL(6(3$F$1$d1$1$1$1,~1L$M$1$1\
$1,FL#4,PL(6#3(6,wAL(3$s5$pQ$M$1$1$1,FL#4,PL(6#3(2$F$1$M$1$1$1,FL$d1$1$1$1,~1L$M$1$1$1,FL#4,PL(6#\
3(6#3(6$M$1$1$1,FL#4,PL(6(3$hC,i4M&Wt4$X1$2$u1$d1$1$1$1,~1M$M$1$1$1,FM#5,PM(6#4(6(3$X1$2$u1#5(3$X\
1$2$u1#4(3#1$_E$M$1$1$1,FM$d1$1$1$1,~1M$M$1$1$1,FM#5,PM(6#4(6#4(6$M$1$1$1,FM#5,PM(6#0(3(5(2^$F$1$\
d1$1$1$1,~1L$M$1$1$1,FL#4,PL(6#3(6,wAL(3$j8,wAM&Yi3$d1$1$1$1,~1M$M$1$1$1,FM#5,PM(6#4(6#0#4#5#3$dI\
$M$1$1$1,FM#5,PM(6#4(2(6(2^(6^(6^^^^/
_private.Init.Grind.Ring.Basic.0.Lean.Grind.Ring.intCast_add._proof_1_8 1 xJ$j8.u9&nx3#3#4#2#0(4(\
2/
_private.Init.Grind.Ring.Basic.0.Lean.Grind.Ring.intCast_mul_aux 1 f5!Y5/
_private.Init.Grind.Ring.Basic.0.Lean.Grind.Ring.intCast_nat_sub._proof_1_1 1 YD$k6$V$1$l2$1$W4$1\
$Z6$1$g5(2(2(2#2.B(4$V$1$l2$1$W4$1$Z6$1$g5(2(2(2.B#2(4$s5$jI$1$g5#2.B#0(5$V$1$l2$1$W4$1$Z6$1$g5(2\
(2(2#2.B(4$j8,BH&Y3#3#0(2(2^$V$1$l2$1$W4$1$Z6$1$g5(2(2(2.B#2(4$j8,BH&qe6#3#0#2(3(2^(6/
_private.Init.Grind.Ring.Basic.0.Lean.Grind.Ring.intCast_nat_sub._proof_1_2 1 Z_1$1$1$vO$1$l6$M$1\
$1$1,CI#0,MI(6#1(4$R$F$1$M$1$1$1,CJ#1,MJ(6#2(3(1$R$F$2$X1$2$u1$d1$1$1$1,n1K$M$1$1$1,CK#2,MK(6#3(6\
(3$M$2$2$2,~1K$X1$2$u1$d1$1$1$1,n1K#2#3(6(3,f2K(6(3(1$k6$V$1$l2$1$W4$1$Z6$1$g5(2(2(2$M$1$1$1,CL#3\
,ML(6#4(4$V$1$l2$1$W4$1$Z6$1$g5(2(2(2#4$M$1$1$1,CL#3,ML(6(4$s5$jI$1$g5$M$1$1$1,CL#3,ML(6#4#1(5$V$\
1$l2$1$W4$1$Z6$1$g5(2(2(2$M$1$1$1,CL#3,ML(6#4(4$j8,gCM&f_2#4#5#0#3(4(2^$V$1$l2$1$W4$1$Z6$1$g5(2(2\
(2#4$M$1$1$1,CL#3,ML(6(4$k6$V$2$l2$2$W4$2$Z6$2$WB(2(2(2$X1$2$u1$d1$1$1$1,n1M$M$1$1$1,CM#4,MM(6#5(\
6(3$M$2$2$2,~1M$X1$2$u1$d1$1$1$1,n1M#4#5(6(3,f2M(6(4$V$2$l2$2$W4$2$Z6$2$WB(2(2(2$M$2$2$2,~1M$X1$2\
$u1$d1$1$1$1,n1M#4#5(6(3,f2M(6$X1$2$u1$d1$1$1$1,n1M$M$1$1$1,CM#4,MM(6#5(6(3(4$s5$jI$2$WB$X1$2$u1$\
d1$1$1$1,n1M$M$1$1$1,CM#4,MM(6#5(6(3$M$2$2$2,~1M$X1$2$u1$d1$1$1$1,n1M#4#5(6(3,f2M(6#1(5$V$2$l2$2$\
W4$2$Z6$2$WB(2(2(2$X1$2$u1$d1$1$1$1,n1M$M$1$1$1,CM#4,MM(6#5(6(3$M$2$2$2,~1M$X1$2$u1$d1$1$1$1,n1M#\
4#5(6(3,f2M(6(4$k6$F$1$M$1$1$1,CN$d1$1$1$1,n1N#5#6(6#6(6#5(3$F$1$d1$1$1$1,n1N#5#6(6,gCN(3$s5$pQ#5\
#6(2$F$1$M$1$1$1,CN$d1$1$1$1,n1N#5#6(6#6(6#5(3$hC,l4O&un7$X1$2$u1$d1$1$1$1,n1O$M$1$1$1,CO#6,MO(6#\
7(6(3$X1$2$u1$d1$1$1$1,n1O#6#7(6(3#1$X1$2$u1#7(3$X1$2$u1#6(3$_E$M$1$1$1,CO$d1$1$1$1,n1O#6#7(6#7(6\
#6#0(3$_K$M$1$1$1,CO#6,MO(6$M$1$1$1,CO$d1$1$1$1,n1O$M$1$1$1,CO#6,MO(6#7(6#7(6$dI$M$1$1$1,CO#6,MO(\
6#7(2(3(7(2^$F$1$d1$1$1$1,n1N#5#6(6,gCN(3$hC,l4O&uiA$X1$2$u1$d1$1$1$1,n1O$M$1$1$1,CO#6,MO(6#7(6(3\
$X1$2$u1$d1$1$1$1,n1O#6#7(6(3#1$_E$d1$1$1$1,n1O#6#7(6,gCO#0(3$X1$2$u1#7(3$X1$2$u1#6(3$YI#7$M$1$1$\
1,CO#6,MO(6#2(3$_K$M$1$1$1,CO#6,MO(6$M$1$1$1,CO$d1$1$1$1,n1O$M$1$1$1,CO#6,MO(6#7(6#7(6$dI$M$1$1$1\
,CO#6,MO(6#7(2(3(8(2^(6^$V$2$l2$2$W4$2$Z6$2$WB(2(2(2$M$2$2$2,~1M$X1$2$u1$d1$1$1$1,n1M#4#5(6(3,f2M\
(6$X1$2$u1$d1$1$1$1,n1M$M$1$1$1,CM#4,MM(6#5(6(3(4$k6$F$1$M$1$1$1,CN$d1$1$1$1,n1N$M$1$1$1,CN#5,MN(\
6#6(6#6(6$M$1$1$1,CN#5,MN(6(3$F$1$d1$1$1$1,n1N$M$1$1$1,CN#5,MN(6#6(6,gCN(3$s5$pQ$M$1$1$1,CN#5,MN(\
6#6(2$F$1$M$1$1$1,CN$d1$1$1$1,n1N$M$1$1$1,CN#5,MN(6#6(6#6(6$M$1$1$1,CN#5,MN(6(3$hC,l4O&vn7$X1$2$u\
1$d1$1$1$1,n1O#6#7(6(3$X1$2$u1$d1$1$1$1,n1O$M$1$1$1,CO#6,MO(6#7(6(3#1$X1$2$u1#7(3$X1$2$u1#6(3$_E$\
M$1$1$1,CO$d1$1$1$1,n1O$M$1$1$1,CO#6,MO(6#7(6#7(6$M$1$1$1,CO#6,MO(6#0(3$_K#6$M$1$1$1,CO$d1$1$1$1,\
n1O#6#7(6#7(6$dI#6#7(2(3(7(2^$F$1$d1$1$1$1,n1N$M$1$1$1,CN#5,MN(6#6(6,gCN(3$j8,gCO&viA$d1$1$1$1,n1\
O$M$1$1$1,CO#6,MO(6#7(6#0#7#6#2$dI$M$1$1$1,CO#6,MO(6#7(2(6(2^(6^(6^(6^^^^^/
_private.Init.Grind.Ring.Basic.0.Lean.Grind.Ring.intCast_nat_sub._proof_1_3 1 iV$1$1$vO$1$l6$M$1$\
1$1,CI#0,MI(6#1(4$F$2$X1$2$u1$d1$1$1$1,f1J$M$1$1$1,CJ#1,MJ(6#2(6(3$M$2$2$2,t1J$X1$2$u1$d1$1$1$1,f\
1J#1#2(6(3,X2J(6(3$R$vO$1$l6#2#3(4(1$hC,k3L&jjA$X1$2$u1$d1$1$1$1,f1L$M$1$1$1,CL#3,ML(6#4(6(3$X1$2\
$u1$d1$1$1$1,f1L#3#4(6(3#1$X1$2$u1#3(3$X1$2$u1#4(3$ex3$2$u9$2$~r1(2#4$M$1$1$1,CL#3,ML(6&zS#4#3#2(\
3(5$YI#3#4&xm2#3#4#0(3(3$aJ$d1$1$1$1,f1L#3#4(6(1(8(2^^^^^/
_private.Init.Grind.Ring.CommSolver.0.Lean.Grind.CommRing.Mon.grevlex_k_eq_grevlex._proof_1_1 1 r\
A$uz4$uz4$V$1$o4$bh1#1(1$bh1#0(1(4$F$1$bh1#2(1$bh1#1(1(3$dL$s5$c6$V$1$o4$bh1#3(1$bh1#2(1(4$s5$d8$\
S$V$1$o4$bh1#3(1$bh1#2(1(4$V$1$o4$bh1#2(1$bh1#2(1(4$s5$bQ$1$S$V$1$o4$bh1#3(1(3$V$1$o4$bh1#2(1(3$w\
5$1$1$S|$bh1#3(1$bh1#2(1,5K#0(6$bh1#2(1(6$Xe6$1$WP$bh1#2(1(3(6#1(4(2^^^^/
_private.Init.Grind.Ring.CommSolver.0.Lean.Grind.CommRing.Mon.revlex_k_eq_revlex._simp_1_7 1 Z1$c\
p2#4#3#2#1#0(5/
_private.Init.Grind.Ring.CommSolver.0.Lean.Grind.CommRing.Poly.denote'.go.match_1.eq_2 1 b8$hp2.i\
1.c3.W4,q3F,u3F$bi1.c3#0(2(6/
_private.Init.Grind.Ring.CommSolver.0.Lean.Grind.CommRing.Poly.denote'.go.match_1.splitter 1 k2,r\
2E/
_private.Init.Grind.Ring.CommSolver.0.Lean.Grind.CommRing.Poly.pow.match_1.eq_3 1 z7$hp2.b1.x2.r3\
,f3F,j3F$bi1.x2#0(2(6/
_private.Init.Grind.Ring.CommSolver.0.Lean.Grind.CommRing.Poly.pow.match_1.splitter 1 f2,W2F/
_private.Init.Grind.Ring.CommSolver.0.Lean.Grind.CommRing.Power.denote.match_1.eq_3 1 p9$hp2.v1.p\
3.r3.w3._3$bi1.p3#1(2(6/
_private.Init.Grind.Ring.CommSolver.0.Lean.Grind.CommRing.Power.denote.match_1.splitter 2 t2#2#0(\
1/7,d1D/
_private.Init.Grind.Ring.CommSolver.0.Lean.Grind.CommRing.instBEqMon.beq.match_1.eq_3 2 yE!rE/n9!\
eO/
_private.Init.Grind.Ring.CommSolver.0.Lean.Grind.CommRing.instBEqMon.beq.match_1.splitter 1 r7;o7\
E/
_private.Init.Grind.Ring.CommSolver.0.Lean.Grind.CommRing.instBEqPoly.beq.match_1.eq_3 2 zF!sF/gB\
!YR/
_private.Init.Grind.Ring.CommSolver.0.Lean.Grind.CommRing.instBEqPoly.beq.match_1.splitter 2 W5;_\
4F/W4;z8D/
_private.Init.Grind.Ring.CommSolver.0.Lean.Grind.CommRing.le_of_blt_false 2 e3$fO.Z1#0(2/0$dX1.V.\
c1!z1!e3(4/
_private.Init.Grind.Ring.Envelope.0.Lean.Grind.Ring.OfSemiring.intCast_neg._proof_1_2 1 l9$hC.B&h\
q1#2#1#0(3(2/
_private.Init.Grind.Ring.Envelope.0.Lean.Grind.Ring.OfSemiring.neg_zsmul._proof_1_3 1 l9$hC.B&hq1\
#2#1#0(3(2/
_private.Init.Grind.Ring.Envelope.0.Lean.Grind.Ring.OfSemiring.neg_zsmul._proof_1_4 1 oC$k6$V$2$l\
2$2$W4$2$Z6$2$WB(2(2(2#3.C(4$V$2$l2$2$W4$2$Z6$2$WB(2(2(2.C#3(4$s5$jI$2$WB#3.C#0(5$V$2$l2$2$W4$2$Z\
6$2$WB(2(2(2#3.C(4$hC,CH&l_2#4#0#2(3(2^$V$2$l2$2$W4$2$Z6$2$WB(2(2(2.C#3(4$hC,CH&m_2#4#0#3(3(2^(6/
_private.Init.Grind.Ring.Envelope.0.Lean.Grind.Ring.OfSemiring.sub.match_3 1 Y1#0$ZG#3#3#1(3$eC#3\
#3#1(3(2/
_private.Init.Grind.Ring.Field.0.Lean.Grind.Field.natCast_div_of_dvd._proof_1_1 1 ZD$k6$V$1$l2$1$\
W4$1$Z6$1$g5(2(2(2#2.C(4$V$1$l2$1$W4$1$Z6$1$g5(2(2(2.C#2(4$s5$jI$1$g5#2.C#1(5$V$1$l2$1$W4$1$Z6$1$\
g5(2(2(2#2.C(4$j8,CH&Y3#3#0(2(2^$V$1$l2$1$W4$1$Z6$1$g5(2(2(2.C#2(4$j8,CH&YZ5#3#0#1(3(2^(6/
_private.Init.GrindInstances.Ring.Nat.0.Lean.Grind.instIsPreorderNat._proof_1 1 z7$1$R$~1$1$l6#0#\
0(4(1#0$bb5#1(1(1^^/
_private.Init.GrindInstances.Ring.Nat.0.Lean.Grind.instIsPreorderNat._proof_2 1 ~C$j8.s5&kt6#3#5#\
0#4#2#1(6(2/
_private.Init.Omega.IntList.0.List.map_id 2 a2!x1/c2!Z4/
_private.Init.Prelude.0.Fin.eq_of_val_eq.match_1_1 1 z7!m7/
_private.Init.WF.0.Prod.lex_def.match_1_1 1 ~C#3$ua1#C#B#7(3$_Z1#C#B#7(3,g8F,k8E#1#0(6/
_private.Mathlib.Algebra.Algebra.Subalgebra.Basic.0.Subalgebra.instIsTorsionFree'._simp_1 1 n1$ca\
B#4#3#2#1#0(5/
_private.Mathlib.Algebra.Algebra.Tower.0.Submodule.span_smul_of_span_eq_top.match_1_1 1 _P#5/
_private.Mathlib.Algebra.BigOperators.Associated.0.Prime.exists_mem_multiset_map_dvd._simp_1_2 1 \
u1$xa4#4#3#2#1#0(5/
_private.Mathlib.Algebra.BigOperators.Associated.0.Prime.exists_mem_multiset_map_dvd._simp_1_3 1 \
l1$az2#4#3#2#1#0(5/
_private.Mathlib.Algebra.BigOperators.Finprod.0.finprod_cond_ne._proof_1_1 1 d6$j1$q4$bX1#0(1#2#2\
|#3#4$oS#4#2#0(1$e2#4%1$c_1#4$_e2#4$bs1#4$as1#4$yt1#4#3(2(2(2(2(2(3(3$wJ$Q$R$K#6#1#2(3(1$R$i1#5#3\
#1(1$e2#5%1$c_1#5$_e2#5$bs1#5$as1#5$yt1#5#4(2(2(2(2(2(3(3(1(2$R$K#6#1#2(3(1$rW6$R$K#6#1#2(3(1$R$i\
1#5#3#1(1$e2#5%1$c_1#5$_e2#5$bs1#5$as1#5$yt1#5#4(2(2(2(2(2(3(3(1$R$K#6#1#2(3(1#1^(3(3^^^^^^^/
_private.Mathlib.Algebra.BigOperators.Finprod.0.finprod_mul_distrib._simp_1_3 1 l1$ov4#4#3#2#1#0(\
5/
_private.Mathlib.Algebra.BigOperators.Finprod.0.finsum_le_finsum._proof_1_1 1 _C$j1$q4$mk1#0(1#2#\
2|#3#3|$wi1$nO#4$yC$I#4(1$dM#4(1$tL#4#3$j4#3$f4#3$x5#3$b6#3#2(2(2(2(2#1(4$tL#4#3$j4#3$f4#3$x5#3$b\
6#3#2(2(2(2(2#0(4(4(2(1$x8$b3$I#5(1$gD#5(1$tL#5#4$j4#4$f4#4$x5#4$b6#4#3(2(2(2(2#2(4$oB$9#5(1#5$T#\
5(1$vh1#5$yC$I#5(1$dM#5(1$tL#5#4$j4#4$f4#4$x5#4$b6#4#3(2(2(2(2#2(4$tL#5#4$j4#4$f4#4$x5#4$b6#4#3(2\
(2(2(2#1(4(4#0(3(4(4$d8$S$b3$I#5(1$gD#5(1$tL#5#4$j4#4$f4#4$x5#4$b6#4#3(2(2(2(2#2(4$oB$9#5(1#5$T#5\
(1$vh1#5$yC$I#5(1$dM#5(1$tL#5#4$j4#4$f4#4$x5#4$b6#4#3(2(2(2(2#2(4$tL#5#4$j4#4$f4#4$x5#4$b6#4#3(2(\
2(2(2#1(4(4#0(3(4(4$b3$I#5(1$gD#5(1$tL#5#4$j4#4$f4#4$x5#4$b6#4#3(2(2(2(2#2(4$yC$I#5(1$dM#5(1$tL#5\
#4$j4#4$f4#4$x5#4$b6#4#3(2(2(2(2#2(4$tL#5#4$j4#4$f4#4$x5#4$b6#4#3(2(2(2(2#1(4(4(4$Y5$sE$I#5(1$S$o\
B$9#5(1#5$T#5(1$vh1#5$yC$I#5(1$dM#5(1$tL#5#4$j4#4$f4#4$x5#4$b6#4#3(2(2(2(2#2(4$tL#5#4$j4#4$f4#4$x\
5#4$b6#4#3(2(2(2(2#1(4(4#0(3(4$yC$I#5(1$dM#5(1$tL#5#4$j4#4$f4#4$x5#4$b6#4#3(2(2(2(2#2(4$tL#5#4$j4\
#4$f4#4$x5#4$b6#4#3(2(2(2(2#1(4(4$b3$I#5(1$gD#5(1$tL#5#4$j4#4$f4#4$x5#4$b6#4#3(2(2(2(2#2(4(3$vp5#\
5$yC$I#5(1$dM#5(1$tL#5#4$j4#4$f4#4$x5#4$b6#4#3(2(2(2(2#2(4$tL#5#4$j4#4$f4#4$x5#4$b6#4#3(2(2(2(2#1\
(4(4#0(3(6$hmA#5$tL#5#4$j4#4$f4#4$x5#4$b6#4#3(2(2(2(2#2(4$tL#5#4$j4#4$f4#4$x5#4$b6#4#3(2(2(2(2#1(\
4(3(6(2^^^^^^/
_private.Mathlib.Algebra.BigOperators.Finprod.0.finsum_le_finsum._proof_1_2 1 dC$j1$q4$mk1#0(1#2#\
2|#3#3|$wi1$nO#4$yC$I#4(1$dM#4(1$tL#4#3$j4#3$f4#3$x5#3$b6#3#2(2(2(2(2#1(4$tL#4#3$j4#3$f4#3$x5#3$b\
6#3#2(2(2(2(2#0(4(4(2(1$x8$b3$I#5(1$gD#5(1$tL#5#4$j4#4$f4#4$x5#4$b6#4#3(2(2(2(2#1(4$oB$9#5(1#5$T#\
5(1$vh1#5$yC$I#5(1$dM#5(1$tL#5#4$j4#4$f4#4$x5#4$b6#4#3(2(2(2(2#2(4$tL#5#4$j4#4$f4#4$x5#4$b6#4#3(2\
(2(2(2#1(4(4#0(3(4(4$d8$S$b3$I#5(1$gD#5(1$tL#5#4$j4#4$f4#4$x5#4$b6#4#3(2(2(2(2#1(4$oB$9#5(1#5$T#5\
(1$vh1#5$yC$I#5(1$dM#5(1$tL#5#4$j4#4$f4#4$x5#4$b6#4#3(2(2(2(2#2(4$tL#5#4$j4#4$f4#4$x5#4$b6#4#3(2(\
2(2(2#1(4(4#0(3(4(4$b3$I#5(1$gD#5(1$tL#5#4$j4#4$f4#4$x5#4$b6#4#3(2(2(2(2#1(4$yC$I#5(1$dM#5(1$tL#5\
#4$j4#4$f4#4$x5#4$b6#4#3(2(2(2(2#2(4$tL#5#4$j4#4$f4#4$x5#4$b6#4#3(2(2(2(2#1(4(4(4$Y5$sE$I#5(1$S$o\
B$9#5(1#5$T#5(1$vh1#5$yC$I#5(1$dM#5(1$tL#5#4$j4#4$f4#4$x5#4$b6#4#3(2(2(2(2#2(4$tL#5#4$j4#4$f4#4$x\
5#4$b6#4#3(2(2(2(2#1(4(4#0(3(4$yC$I#5(1$dM#5(1$tL#5#4$j4#4$f4#4$x5#4$b6#4#3(2(2(2(2#2(4$tL#5#4$j4\
#4$f4#4$x5#4$b6#4#3(2(2(2(2#1(4(4$b3$I#5(1$gD#5(1$tL#5#4$j4#4$f4#4$x5#4$b6#4#3(2(2(2(2#1(4(3$vp5#\
5$yC$I#5(1$dM#5(1$tL#5#4$j4#4$f4#4$x5#4$b6#4#3(2(2(2(2#2(4$tL#5#4$j4#4$f4#4$x5#4$b6#4#3(2(2(2(2#1\
(4(4#0(3(6$kmA#5$tL#5#4$j4#4$f4#4$x5#4$b6#4#3(2(2(2(2#2(4$tL#5#4$j4#4$f4#4$x5#4$b6#4#3(2(2(2(2#1(\
4(3(6(2^^^^^^/
_private.Mathlib.Algebra.BigOperators.Finprod.0.mul_finprod_cond_ne._proof_1_1 1 d6$j1$q4$bX1#0(1\
#2#2|#3#4$oS#4#2#0(1$e2#4%1$c_1#4$_e2#4$bs1#4$as1#4$yt1#4#3(2(2(2(2(2(3(3$wJ$Q$oS#5#3#1(1$e2#5%1$\
c_1#5$_e2#5$bs1#5$as1#5$yt1#5#4(2(2(2(2(2(3(3$R$K#6#1#2(3(1(2$R$K#6#1#2(3(1$cJ$oS#5#3#1(1$e2#5%1$\
c_1#5$_e2#5$bs1#5$as1#5$yt1#5#4(2(2(2(2(2(3(3$R$K#6#1#2(3(1#0(3(3^^^^^^^/
_private.Mathlib.Algebra.BigOperators.Finsupp.Basic.0.Finsupp.prod_eq_single._simp_1_1 1 c2$~a4#4\
#3#2#1#0(5/
_private.Mathlib.Algebra.BigOperators.Finsupp.Basic.0.Finsupp.support_sum._simp_1_4 1 a2$to2#4#3#\
2#1#0(5/
_private.Mathlib.Algebra.BigOperators.Finsupp.Basic.0.Finsupp.support_sum._simp_1_5 1 i2$dt4#5#4#\
3#2#1#0(6/
_private.Mathlib.Algebra.BigOperators.Group.Finset.Basic.0.Finset.card_biUnion_le._proof_1_1 1 dJ\
$q4$j1$uE#0(1#2$9#2(1|$vk1#3(1#4$j2#5(1$R$n3#6$j2#6(1$X7$j2#6(1#6$s6#6(1(3#0#1(5(1$~1$1$l6$w8#6$k\
j2#7#6#5#1#4(5(2$gs2#7$1$e8#1#7$w8#7#5#0(1(2^(5(4&nbA$w8#7$kj2#8#7#6#2#5(5(2$gs2#8$1$e8#2#8$w8#8#\
6#0(1(2^(5#0$gs2#8$1$e8$hf1#8$j2#8(1$ef1#8#4(2#3#2(5#8$w8#8#6#0(1(2^(5$w8#7#5#3(1(2$ys3#8$1#2#3$e\
8#8$w8#8#6#0(1(2^#4$x8$R$n3#8$j2#8(1$X7$j2#8(1#8$s6#8(1(3#2#3(5(1$d8$S$R$n3#8$j2#8(1$X7$j2#8(1#8$\
s6#8(1(3#2#3(5(1$R$s5(1$Y5$w5$S$S$n3#8$j2#8(1$X7$j2#8(1#8$s6#8(1(3#2#3(5$s5$R$q6$n3#8$j2#8(1$X7$j\
2#8(1#8$s6#8(1(3#2#3(5#1(2(6$ac2(6(2(8(6^^^^^^^^^/
_private.Mathlib.Algebra.BigOperators.Group.Finset.Basic.0.Finset.prod_erase._proof_1_1 1 v9$q4$j\
1$mi1#0(1$vk1#2(1$j2#3(1#4#4|#5$K#5#1#0(1$Y3#5%1$xL#5$nf1#5$dA#5$XB#5$l3#5#4(2(2(2(2(2(3(3#7$n3#8\
$j2#8(1$X7$j2#8(1#8$s6#8(1(3#4#0(5$R$n3#9$j2#9(1$X7$j2#9(1#9$s6#9(1(3$fX4$j2#9(1$js3#9#6(2#5$gY1#\
9$j2#9(1$nY1#9(1#3(4(4#1(5(1$i1#A#2#4(3$nh2$i1#A#2#4(3$R$i1#A#2#4(3(1#1$Y1$n3#B$j2#B(1$X7$j2#B(1#\
B$s6#B(1(3$fX4$j2#B(1$js3#B#8(2#7$gY1#B$j2#B(1$nY1#B(1#5(4(4#3(5$Q$n3#B$j2#B(1$X7$j2#B(1#B$s6#B(1\
(3#7#3(5$R$n3#B$j2#B(1$X7$j2#B(1#B$s6#B(1(3$gY1#B$j2#B(1$nY1#B(1#5(4#3(5(1(2$jn7#B#8#7$gY1#B$j2#B\
(1$nY1#B(1#5(4#3(5$Y7$n3#B$j2#B(1$X7$j2#B(1#B$s6#B(1(3#7#3(5$R$n3#B$j2#B(1$X7$j2#B(1#B$s6#B(1(3$g\
Y1#B$j2#B(1$nY1#B(1#5(4#3(5(1#2$n3#B$j2#B(1$X7$j2#B(1#B$s6#B(1(3$gY1#B$j2#B(1$nY1#B(1#5(4#3(5#1$x\
1$n3#C$j2#C(1$X7$j2#C(1#C$s6#C(1(3$gY1#C$j2#C(1$nY1#C(1#6(4#4(5$i1#C#4#6(3$jt4#C#6#4(3#0(4(1^(4(4\
(1^(2$gZ1#A#6#3(1#6#5(1$Y3#A%1$xL#A$nf1#A$dA#A$XB#A$l3#A#9(2(2(2(2(2(3$rc4#B#A#3#5#6#0(6#4(6=^^^^\
^^^^^^^/
_private.Mathlib.Algebra.BigOperators.Group.Finset.Basic.0.Finset.prod_fiberwise_of_maps_to._simp\
_1_2 1 k1$ba1#4#3#2#1#0(5/
_private.Mathlib.Algebra.BigOperators.Group.Finset.Basic.0.Finset.prod_list_map_count._proof_1_1 \
1 yl1$q4$j1$mi1#0(1$vk1#2(1#3#3|#4$z_4#5(1$R$n3#6$j2#6(1$X7$j2#6(1#6$s6#6(1(3$Xz1#6#3#0(3#1(5(1$a\
Q#6#6$bT#7#6#5$Xz1#7#4#1(3#7$r8#7$1#7$ZA#7$1$n4#7$m4#7$l3#7#6(2(2(2(3#4#0(1$ch1#8$ng1#8#5(2#0#2(4\
(6^(5$bT#7#6#5$Xz1#7#4#1(3#7$r8#7$1#7$ZA#7$1$n4#7$m4#7$l3#7#6(2(2(2(3#4#0(1$ch1#8$ng1#8#5(2#0$at2\
#8#3#2(3(4(6^(5$n5#6#6#6$a7#6$eL#6$dA#6$XB#6$l3#6#5(2(2(2(2(2#3#2(1(5$ro7#7#6$Xz1#7#4#1(3$Xz1#7#4\
#1(3#5#7$r8#7$1#7$ZA#7$1$n4#7$m4#7$l3#7#6(2(2(2(3#4#0(1$ch1#8$ng1#8#5(2#0#2(4(6^#7$r8#7$1#7$ZA#7$\
1$n4#7$m4#7$l3#7#6(2(2(2(3#4#0(1$ch1#8$ng1#8#5(2#0$at2#8#3#2(3(4(6^$k_2$j2#7(1$Xz1#7#4#1(3(2#7$n3\
#8$j2#8(1$X7$j2#8(1#8$s6#8(1(3$Xz1#8#5#2(3#0(5$k2$K#8$r8#8$1#8$ZA#8$1$n4#8$m4#8$l3#8#7(2(2(2(3#5#\
1(1$ch1#9$ng1#9#6(2#1#3(4(6$r8#8$1#8$ZA#8$1$n4#8$m4#8$l3#8#7(2(2(2(3#5#1(1$ch1#9$ng1#9#6(2#1$at2#\
9#4#3(3(4(6(3$K#8$r8#8$1#8$ZA#8$1$n4#8$m4#8$l3#8#7(2(2(2(3#5#1(1$ch1#9$ng1#9#6(2#1#3(4(6$r8#8$1#8\
$ZA#8$1$n4#8$m4#8$l3#8#7(2(2(2(3#5#1(1$ch1#9$ng1#9#6(2#1#3(4(6(3$a5$F$S$K#8$r8#8$1#8$ZA#8$1$n4#8$\
m4#8$l3#8#7(2(2(2(3#5#1(1$ch1#9$ng1#9#6(2#1#3(4(6$r8#8$1#8$ZA#8$1$n4#8$m4#8$l3#8#7(2(2(2(3#5#1(1$\
ch1#9$ng1#9#6(2#1$at2#9#4#3(3(4(6(3$K#8$r8#8$1#8$ZA#8$1$n4#8$m4#8$l3#8#7(2(2(2(3#5#1(1$ch1#9$ng1#\
9#6(2#1#3(4(6$r8#8$1#8$ZA#8$1$n4#8$m4#8$l3#8#7(2(2(2(3#5#1(1$ch1#9$ng1#9#6(2#1#3(4(6(3(3$w5$1$S$c\
h1#9$ng1#9#6(2#1$at2#9#4#3(3(4$ch1#9$ng1#9#6(2#1#3(4$1$K#9$r8#9$1#9$ZA#9$1$n4#9$m4#9$l3#9#8(2(2(2\
(3#6#2(1$ch1#A$ng1#A#7(2#2#4(4(6$r8#9$1#9$ZA#9$1$n4#9$m4#9$l3#9#8(2(2(2(3#6#2(1#0(6(3^$yk8#9$ng1#\
9#6(2$cbC#9#6(2#4#1$iy3#9#1#4$hf6#9$j2#9(1$X7$j2#9(1#9$s6#9(1(3$Xz1#9#6#3(3#1#4#0#2(8(4#3(7(6(2$x\
A#8$r8#8$1#8$ZA#8$1$n4#8$m4#8$l3#8#7(2(2(2(3#5#1(1$ch1#9$ng1#9#6(2#1#3(4(6(2(4^^(9(6^^^^^^^^/
_private.Mathlib.Algebra.BigOperators.Group.Finset.Basic.0.Finset.sum_bij_ne_zero._proof_1_4 1 yJ\
$j1$YA$q4$mk1#0(1$9#3(1$iE#3(1#5#4|#5#5|#7$H#8$9#8(1$b1$9#8(1#8$T#8(1(3#4#0(5$oS#7#3#1(1$e2#7%0$f\
2#7$j4#7$f4#7$x5#7$b6#7#6(2(2(2(2(2(3(3#9|||#8$H#9$9#9(1$b1$9#9(1#9$T#9(1(3#5#0(5$oS#8#4#1(1$e2#8\
%0$f2#8$j4#8$f4#8$x5#8$b6#8#7(2(2(2(2(2(3(3$yQ#A$iE#A(1$yT$iE#A(1#A$fU#A(1(3#6#3#2#1#0(3(5|||#9$H\
#A$9#A(1$b1$9#A(1#A$T#A(1(3#6#0(5$oS#9#5#1(1$e2#9%0$f2#9$j4#9$f4#9$x5#9$b6#9#8(2(2(2(2(2(3(3$i1#A\
#6#2(1#5#4#2#1#0(3(1(3|||#A$H#B$9#B(1$b1$9#B(1#B$T#B(1(3$Z9#B#B$R$i1#A#6#0(1$e2#A%0$f2#A$j4#A$f4#\
A$x5#A$b6#A#9(2(2(2(2(2(3(3(1^#B$fF$i1#A#6#0(1$e2#A%0$f2#A$j4#A$f4#A$x5#A$b6#A#9(2(2(2(2(2(3(3$s4\
$i1#A#6#0(1$e2#A%0$f2#A$j4#A$f4#A$x5#A$b6#A#9(2(2(2(2(2(3(3(1(2^#7(4#0(5$Y1$yQ#B$iE#B(1$yT$iE#B(1\
#B$fU#B(1(3$wl7#B#B$R$i1#B#6#0(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(2(3(3(1^#B$fF$i1#B#6#0\
(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(2(3(3$s4$i1#B#6#0(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#\
A(2(2(2(2(2(3(3(1(2^#7(4#4#1$tD$H#C$9#C(1$b1$9#C(1#C$T#C(1(3#8#1(5$R$i1#A#6#1(1$e2#A%0$f2#A$j4#A$\
f4#A$x5#A$b6#A#9(2(2(2(2(2(3(3(1$x1$H#C$9#C(1$b1$9#C(1#C$T#C(1(3$Z9#C#C$R$i1#B#7#0(1$e2#B%0$f2#B$\
j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(2(3(3(1^#C$fF$i1#B#7#0(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(\
2(3(3$s4$i1#B#7#0(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(2(3(3(1(2^#8(4#1(5$Q$H#C$9#C(1$b1$9\
#C(1#C$T#C(1(3#8#1(5$R$i1#A#6#1(1$e2#A%0$f2#A$j4#A$f4#A$x5#A$b6#A#9(2(2(2(2(2(3(3(1(2$gU#C#C$R$i1\
#B#7#0(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(2(3(3(1^#C$fF$i1#B#7#0(1$e2#B%0$f2#B$j4#B$f4#B\
$x5#B$b6#B#A(2(2(2(2(2(3(3$s4$i1#B#7#0(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(2(3(3(1(2^#8#1\
(5#0(4(3$a5$R$i1#A#6#1(1$e2#A%0$f2#A$j4#A$f4#A$x5#A$b6#A#9(2(2(2(2(2(3(3(1$yE$H#C$9#C(1$b1$9#C(1#\
C$T#C(1(3#8#1(5$R$i1#A#6#1(1$e2#A%0$f2#A$j4#A$f4#A$x5#A$b6#A#9(2(2(2(2(2(3(3(1$x1$H#C$9#C(1$b1$9#\
C(1#C$T#C(1(3$Z9#C#C$R$i1#B#7#0(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(2(3(3(1^#C$fF$i1#B#7#\
0(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(2(3(3$s4$i1#B#7#0(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B\
#A(2(2(2(2(2(3(3(1(2^#8(4#1(5$Q$H#C$9#C(1$b1$9#C(1#C$T#C(1(3#8#1(5$R$i1#A#6#1(1$e2#A%0$f2#A$j4#A$\
f4#A$x5#A$b6#A#9(2(2(2(2(2(3(3(1(2$gU#C#C$R$i1#B#7#0(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(\
2(3(3(1^#C$fF$i1#B#7#0(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(2(3(3$s4$i1#B#7#0(1$e2#B%0$f2#\
B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(2(3(3(1(2^#8#1(5#0(4(3(2(3(5$Q$yQ#B$iE#B(1$yT$iE#B(1#B$fU#B(1(3#7\
#4#1$tD$H#C$9#C(1$b1$9#C(1#C$T#C(1(3#8#1(5$R$i1#A#6#1(1$e2#A%0$f2#A$j4#A$f4#A$x5#A$b6#A#9(2(2(2(2\
(2(3(3(1$x1$H#C$9#C(1$b1$9#C(1#C$T#C(1(3$Z9#C#C$R$i1#B#7#0(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#A(2(\
2(2(2(2(3(3(1^#C$fF$i1#B#7#0(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(2(3(3$s4$i1#B#7#0(1$e2#B\
%0$f2#B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(2(3(3(1(2^#8(4#1(5$Q$H#C$9#C(1$b1$9#C(1#C$T#C(1(3#8#1(5$R$i\
1#A#6#1(1$e2#A%0$f2#A$j4#A$f4#A$x5#A$b6#A#9(2(2(2(2(2(3(3(1(2$gU#C#C$R$i1#B#7#0(1$e2#B%0$f2#B$j4#\
B$f4#B$x5#B$b6#B#A(2(2(2(2(2(3(3(1^#C$fF$i1#B#7#0(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(2(3\
(3$s4$i1#B#7#0(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(2(3(3(1(2^#8#1(5#0(4(3$a5$R$i1#A#6#1(1\
$e2#A%0$f2#A$j4#A$f4#A$x5#A$b6#A#9(2(2(2(2(2(3(3(1$yE$H#C$9#C(1$b1$9#C(1#C$T#C(1(3#8#1(5$R$i1#A#6\
#1(1$e2#A%0$f2#A$j4#A$f4#A$x5#A$b6#A#9(2(2(2(2(2(3(3(1$x1$H#C$9#C(1$b1$9#C(1#C$T#C(1(3$Z9#C#C$R$i\
1#B#7#0(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(2(3(3(1^#C$fF$i1#B#7#0(1$e2#B%0$f2#B$j4#B$f4#\
B$x5#B$b6#B#A(2(2(2(2(2(3(3$s4$i1#B#7#0(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(2(3(3(1(2^#8(\
4#1(5$Q$H#C$9#C(1$b1$9#C(1#C$T#C(1(3#8#1(5$R$i1#A#6#1(1$e2#A%0$f2#A$j4#A$f4#A$x5#A$b6#A#9(2(2(2(2\
(2(3(3(1(2$gU#C#C$R$i1#B#7#0(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(2(3(3(1^#C$fF$i1#B#7#0(1\
$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(2(3(3$s4$i1#B#7#0(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#A(\
2(2(2(2(2(3(3(1(2^#8#1(5#0(4(3(2(3(5$R$i1#A#5#4#1$tD$H#C$9#C(1$b1$9#C(1#C$T#C(1(3#8#1(5$R$i1#A#6#\
1(1$e2#A%0$f2#A$j4#A$f4#A$x5#A$b6#A#9(2(2(2(2(2(3(3(1$x1$H#C$9#C(1$b1$9#C(1#C$T#C(1(3$Z9#C#C$R$i1\
#B#7#0(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(2(3(3(1^#C$fF$i1#B#7#0(1$e2#B%0$f2#B$j4#B$f4#B\
$x5#B$b6#B#A(2(2(2(2(2(3(3$s4$i1#B#7#0(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(2(3(3(1(2^#8(4\
#1(5$Q$H#C$9#C(1$b1$9#C(1#C$T#C(1(3#8#1(5$R$i1#A#6#1(1$e2#A%0$f2#A$j4#A$f4#A$x5#A$b6#A#9(2(2(2(2(\
2(3(3(1(2$gU#C#C$R$i1#B#7#0(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(2(3(3(1^#C$fF$i1#B#7#0(1$\
e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(2(3(3$s4$i1#B#7#0(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#A(2\
(2(2(2(2(3(3(1(2^#8#1(5#0(4(3$a5$R$i1#A#6#1(1$e2#A%0$f2#A$j4#A$f4#A$x5#A$b6#A#9(2(2(2(2(2(3(3(1$y\
E$H#C$9#C(1$b1$9#C(1#C$T#C(1(3#8#1(5$R$i1#A#6#1(1$e2#A%0$f2#A$j4#A$f4#A$x5#A$b6#A#9(2(2(2(2(2(3(3\
(1$x1$H#C$9#C(1$b1$9#C(1#C$T#C(1(3$Z9#C#C$R$i1#B#7#0(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(\
2(3(3(1^#C$fF$i1#B#7#0(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(2(3(3$s4$i1#B#7#0(1$e2#B%0$f2#\
B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(2(3(3(1(2^#8(4#1(5$Q$H#C$9#C(1$b1$9#C(1#C$T#C(1(3#8#1(5$R$i1#A#6#\
1(1$e2#A%0$f2#A$j4#A$f4#A$x5#A$b6#A#9(2(2(2(2(2(3(3(1(2$gU#C#C$R$i1#B#7#0(1$e2#B%0$f2#B$j4#B$f4#B\
$x5#B$b6#B#A(2(2(2(2(2(3(3(1^#C$fF$i1#B#7#0(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(2(3(3$s4$\
i1#B#7#0(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(2(3(3(1(2^#8#1(5#0(4(3(2(3(1$e2#A%0$f2#A$j4#\
A$f4#A$x5#A$b6#A#9(2(2(2(2(2(3(3(1(2$_m7#B#B$R$i1#B#6#0(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#A(2(2(2\
(2(2(3(3(1^#B$fF$i1#B#6#0(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(2(3(3$s4$i1#B#6#0(1$e2#B%0$\
f2#B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(2(3(3(1(2^#7#4#1$tD$H#C$9#C(1$b1$9#C(1#C$T#C(1(3#8#1(5$R$i1#A#\
6#1(1$e2#A%0$f2#A$j4#A$f4#A$x5#A$b6#A#9(2(2(2(2(2(3(3(1$x1$H#C$9#C(1$b1$9#C(1#C$T#C(1(3$Z9#C#C$R$\
i1#B#7#0(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(2(3(3(1^#C$fF$i1#B#7#0(1$e2#B%0$f2#B$j4#B$f4\
#B$x5#B$b6#B#A(2(2(2(2(2(3(3$s4$i1#B#7#0(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(2(3(3(1(2^#8\
(4#1(5$Q$H#C$9#C(1$b1$9#C(1#C$T#C(1(3#8#1(5$R$i1#A#6#1(1$e2#A%0$f2#A$j4#A$f4#A$x5#A$b6#A#9(2(2(2(\
2(2(3(3(1(2$gU#C#C$R$i1#B#7#0(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(2(3(3(1^#C$fF$i1#B#7#0(\
1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(2(3(3$s4$i1#B#7#0(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#A\
(2(2(2(2(2(3(3(1(2^#8#1(5#0(4(3$a5$R$i1#A#6#1(1$e2#A%0$f2#A$j4#A$f4#A$x5#A$b6#A#9(2(2(2(2(2(3(3(1\
$yE$H#C$9#C(1$b1$9#C(1#C$T#C(1(3#8#1(5$R$i1#A#6#1(1$e2#A%0$f2#A$j4#A$f4#A$x5#A$b6#A#9(2(2(2(2(2(3\
(3(1$x1$H#C$9#C(1$b1$9#C(1#C$T#C(1(3$Z9#C#C$R$i1#B#7#0(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(\
2(2(3(3(1^#C$fF$i1#B#7#0(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(2(3(3$s4$i1#B#7#0(1$e2#B%0$f\
2#B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(2(3(3(1(2^#8(4#1(5$Q$H#C$9#C(1$b1$9#C(1#C$T#C(1(3#8#1(5$R$i1#A#\
6#1(1$e2#A%0$f2#A$j4#A$f4#A$x5#A$b6#A#9(2(2(2(2(2(3(3(1(2$gU#C#C$R$i1#B#7#0(1$e2#B%0$f2#B$j4#B$f4\
#B$x5#B$b6#B#A(2(2(2(2(2(3(3(1^#C$fF$i1#B#7#0(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(2(3(3$s\
4$i1#B#7#0(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(2(3(3(1(2^#8#1(5#0(4(3(2(3(5$Y7$yQ#B$iE#B(\
1$yT$iE#B(1#B$fU#B(1(3#7#4#1$tD$H#C$9#C(1$b1$9#C(1#C$T#C(1(3#8#1(5$R$i1#A#6#1(1$e2#A%0$f2#A$j4#A$\
f4#A$x5#A$b6#A#9(2(2(2(2(2(3(3(1$x1$H#C$9#C(1$b1$9#C(1#C$T#C(1(3$Z9#C#C$R$i1#B#7#0(1$e2#B%0$f2#B$\
j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(2(3(3(1^#C$fF$i1#B#7#0(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(\
2(3(3$s4$i1#B#7#0(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(2(3(3(1(2^#8(4#1(5$Q$H#C$9#C(1$b1$9\
#C(1#C$T#C(1(3#8#1(5$R$i1#A#6#1(1$e2#A%0$f2#A$j4#A$f4#A$x5#A$b6#A#9(2(2(2(2(2(3(3(1(2$gU#C#C$R$i1\
#B#7#0(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(2(3(3(1^#C$fF$i1#B#7#0(1$e2#B%0$f2#B$j4#B$f4#B\
$x5#B$b6#B#A(2(2(2(2(2(3(3$s4$i1#B#7#0(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(2(3(3(1(2^#8#1\
(5#0(4(3$a5$R$i1#A#6#1(1$e2#A%0$f2#A$j4#A$f4#A$x5#A$b6#A#9(2(2(2(2(2(3(3(1$yE$H#C$9#C(1$b1$9#C(1#\
C$T#C(1(3#8#1(5$R$i1#A#6#1(1$e2#A%0$f2#A$j4#A$f4#A$x5#A$b6#A#9(2(2(2(2(2(3(3(1$x1$H#C$9#C(1$b1$9#\
C(1#C$T#C(1(3$Z9#C#C$R$i1#B#7#0(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(2(3(3(1^#C$fF$i1#B#7#\
0(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(2(3(3$s4$i1#B#7#0(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B\
#A(2(2(2(2(2(3(3(1(2^#8(4#1(5$Q$H#C$9#C(1$b1$9#C(1#C$T#C(1(3#8#1(5$R$i1#A#6#1(1$e2#A%0$f2#A$j4#A$\
f4#A$x5#A$b6#A#9(2(2(2(2(2(3(3(1(2$gU#C#C$R$i1#B#7#0(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(\
2(3(3(1^#C$fF$i1#B#7#0(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(2(3(3$s4$i1#B#7#0(1$e2#B%0$f2#\
B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(2(3(3(1(2^#8#1(5#0(4(3(2(3(5$R$i1#A#5#4#1$tD$H#C$9#C(1$b1$9#C(1#C\
$T#C(1(3#8#1(5$R$i1#A#6#1(1$e2#A%0$f2#A$j4#A$f4#A$x5#A$b6#A#9(2(2(2(2(2(3(3(1$x1$H#C$9#C(1$b1$9#C\
(1#C$T#C(1(3$Z9#C#C$R$i1#B#7#0(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(2(3(3(1^#C$fF$i1#B#7#0\
(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(2(3(3$s4$i1#B#7#0(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#\
A(2(2(2(2(2(3(3(1(2^#8(4#1(5$Q$H#C$9#C(1$b1$9#C(1#C$T#C(1(3#8#1(5$R$i1#A#6#1(1$e2#A%0$f2#A$j4#A$f\
4#A$x5#A$b6#A#9(2(2(2(2(2(3(3(1(2$gU#C#C$R$i1#B#7#0(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(2\
(3(3(1^#C$fF$i1#B#7#0(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(2(3(3$s4$i1#B#7#0(1$e2#B%0$f2#B\
$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(2(3(3(1(2^#8#1(5#0(4(3$a5$R$i1#A#6#1(1$e2#A%0$f2#A$j4#A$f4#A$x5#A$\
b6#A#9(2(2(2(2(2(3(3(1$yE$H#C$9#C(1$b1$9#C(1#C$T#C(1(3#8#1(5$R$i1#A#6#1(1$e2#A%0$f2#A$j4#A$f4#A$x\
5#A$b6#A#9(2(2(2(2(2(3(3(1$x1$H#C$9#C(1$b1$9#C(1#C$T#C(1(3$Z9#C#C$R$i1#B#7#0(1$e2#B%0$f2#B$j4#B$f\
4#B$x5#B$b6#B#A(2(2(2(2(2(3(3(1^#C$fF$i1#B#7#0(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(2(3(3$\
s4$i1#B#7#0(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(2(3(3(1(2^#8(4#1(5$Q$H#C$9#C(1$b1$9#C(1#C\
$T#C(1(3#8#1(5$R$i1#A#6#1(1$e2#A%0$f2#A$j4#A$f4#A$x5#A$b6#A#9(2(2(2(2(2(3(3(1(2$gU#C#C$R$i1#B#7#0\
(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(2(3(3(1^#C$fF$i1#B#7#0(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$\
b6#B#A(2(2(2(2(2(3(3$s4$i1#B#7#0(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(2(3(3(1(2^#8#1(5#0(4\
(3(2(3(1$e2#A%0$f2#A$j4#A$f4#A$x5#A$b6#A#9(2(2(2(2(2(3(3(1#3#1$tD$H#C$9#C(1$b1$9#C(1#C$T#C(1(3#8#\
1(5$R$i1#A#6#1(1$e2#A%0$f2#A$j4#A$f4#A$x5#A$b6#A#9(2(2(2(2(2(3(3(1$x1$H#C$9#C(1$b1$9#C(1#C$T#C(1(\
3$Z9#C#C$R$i1#B#7#0(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(2(3(3(1^#C$fF$i1#B#7#0(1$e2#B%0$f\
2#B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(2(3(3$s4$i1#B#7#0(1$e2#B%0$f2#B$j4#B$f4#B$x5#B$b6#B#A(2(2(2(2(2\
(3(3(1(2^#8(4#1(5$Q$H#C$9#C(1$b1$9#C(1#C$T#C(1(3#8#1(5$R$i1#A#6#1(1$e2#A%0$f2#A$j4#A$f4#A$x5#A$b6"

end ShortFLT.Calc
