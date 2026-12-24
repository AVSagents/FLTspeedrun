/-! Part 6 of the text that `OAI.Calc` reads. -/

namespace ShortFLT.Calc

def part6 : String := "\
#2(4$Zl1$XG$y6#B$nX1#D#C#B$mC$Y2#D#C#B(3$Y2#D#C#B(3$dG$Y2#E#D#C(3$k5$Y2#E#D#C(3(1$iG$k5$Y2#E#D#C(\
3(1$Y2#E#D#C(3$bG$Y2#E#D#C(3(1(3$mC$k5$Y2#E#D#C(3(1$k5$Y2#E#D#C(3(1#C#0(1^#9(3#0(5^$qQ$Y2#D#C#B(3\
$Y2#D#C#B(3$dG$Y2#E#D#C(3$k5$Y2#E#D#C(3(1$iG$k5$Y2#E#D#C(3(1$Y2#E#D#C(3$bG$Y2#E#D#C(3(1(3$mC$k5$Y\
2#E#D#C(3(1$k5$Y2#E#D#C(3(1#C#0(1^#9(3#0(5^$~P#D#C#B#7#6#4(6#3(4(3(4(2(1#B&n2$y6#B$nX1#D#C#B$mC$Y\
2#D#C#B(3$Y2#D#C#B(3$dG$Y2#E#D#C(3$k5$Y2#E#D#C(3(1$iG$k5$Y2#E#D#C(3(1$Y2#E#D#C(3$bG$Y2#E#D#C(3(1(\
3$mC$k5$Y2#E#D#C(3(1$k5$Y2#E#D#C(3(1#C#0(1^#9(3#0(5^$qQ$Y2#D#C#B(3$Y2#D#C#B(3$dG$Y2#E#D#C(3$k5$Y2\
#E#D#C(3(1$iG$k5$Y2#E#D#C(3(1$Y2#E#D#C(3$bG$Y2#E#D#C(3(1(3$mC$k5$Y2#E#D#C(3(1$k5$Y2#E#D#C(3(1#C#0\
(1^#9(3#0(5^$~P#D#C#B#7#6#4(6#3(4(3(4(2#B$eN#B$nX1#D#C#B$mC$Y2#D#C#B(3$Y2#D#C#B(3$dG$Y2#E#D#C(3$k\
5$Y2#E#D#C(3(1$iG$k5$Y2#E#D#C(3(1$Y2#E#D#C(3$bG$Y2#E#D#C(3(1(3$mC$k5$Y2#E#D#C(3(1$k5$Y2#E#D#C(3(1\
#C#0(1^#9(3#0(5^$qQ$Y2#D#C#B(3$Y2#D#C#B(3$dG$Y2#E#D#C(3$k5$Y2#E#D#C(3(1$iG$k5$Y2#E#D#C(3(1$Y2#E#D\
#C(3$bG$Y2#E#D#C(3(1(3$mC$k5$Y2#E#D#C(3(1$k5$Y2#E#D#C(3(1#C#0(1^#9(3#0(5^$~P#D#C#B#7#6#4(6#3(4(3(\
4(2(3#1(4(3$K#C#5#2(1$vZ2#D#C#B$mC$Y2#D#C#B(3$Y2#D#C#B(3$dG$Y2#E#D#C(3$k5$Y2#E#D#C(3(1$iG$k5$Y2#E\
#D#C(3(1$Y2#E#D#C(3$bG$Y2#E#D#C(3(1(3$mC$k5$Y2#E#D#C(3(1$k5$Y2#E#D#C(3(1#C#0(1^#9(3#0(5^$qQ$Y2#D#\
C#B(3$Y2#D#C#B(3$dG$Y2#E#D#C(3$k5$Y2#E#D#C(3(1$iG$k5$Y2#E#D#C(3(1$Y2#E#D#C(3$bG$Y2#E#D#C(3(1(3$mC\
$k5$Y2#E#D#C(3(1$k5$Y2#E#D#C(3(1#C#0(1^#9(3#0(5^$~P#D#C#B#7#6#4(6#3(4(3#1(5(3$yE$F$v6#B(1#6$nX1#D\
#C#B$mC$Y2#D#C#B(3$Y2#D#C#B(3$dG$Y2#E#D#C(3$k5$Y2#E#D#C(3(1$iG$k5$Y2#E#D#C(3(1$Y2#E#D#C(3$bG$Y2#E\
#D#C(3(1(3$mC$k5$Y2#E#D#C(3(1$k5$Y2#E#D#C(3(1#C#0(1^#9(3#0(5^$qQ$Y2#D#C#B(3$Y2#D#C#B(3$dG$Y2#E#D#\
C(3$k5$Y2#E#D#C(3(1$iG$k5$Y2#E#D#C(3(1$Y2#E#D#C(3$bG$Y2#E#D#C(3(1(3$mC$k5$Y2#E#D#C(3(1$k5$Y2#E#D#\
C(3(1#C#0(1^#9(3#0(5^$~P#D#C#B#7#6#4(6#3(4(3(4(3$Q$F$v6#B(1$Zl1$XG$y6#B#6(2(1#B$jZ1#B#6(2#2(4$Zl1\
$XG$y6#B$nX1#D#C#B$mC$Y2#D#C#B(3$Y2#D#C#B(3$dG$Y2#E#D#C(3$k5$Y2#E#D#C(3(1$iG$k5$Y2#E#D#C(3(1$Y2#E\
#D#C(3$bG$Y2#E#D#C(3(1(3$mC$k5$Y2#E#D#C(3(1$k5$Y2#E#D#C(3(1#C#0(1^#9(3#0(5^$qQ$Y2#D#C#B(3$Y2#D#C#\
B(3$dG$Y2#E#D#C(3$k5$Y2#E#D#C(3(1$iG$k5$Y2#E#D#C(3(1$Y2#E#D#C(3$bG$Y2#E#D#C(3(1(3$mC$k5$Y2#E#D#C(\
3(1$k5$Y2#E#D#C(3(1#C#0(1^#9(3#0(5^$~P#D#C#B#7#6#4(6#3(4(3(4(2(1#B&n2$y6#B$nX1#D#C#B$mC$Y2#D#C#B(\
3$Y2#D#C#B(3$dG$Y2#E#D#C(3$k5$Y2#E#D#C(3(1$iG$k5$Y2#E#D#C(3(1$Y2#E#D#C(3$bG$Y2#E#D#C(3(1(3$mC$k5$\
Y2#E#D#C(3(1$k5$Y2#E#D#C(3(1#C#0(1^#9(3#0(5^$qQ$Y2#D#C#B(3$Y2#D#C#B(3$dG$Y2#E#D#C(3$k5$Y2#E#D#C(3\
(1$iG$k5$Y2#E#D#C(3(1$Y2#E#D#C(3$bG$Y2#E#D#C(3(1(3$mC$k5$Y2#E#D#C(3(1$k5$Y2#E#D#C(3(1#C#0(1^#9(3#\
0(5^$~P#D#C#B#7#6#4(6#3(4(3(4(2#B$eN#B$nX1#D#C#B$mC$Y2#D#C#B(3$Y2#D#C#B(3$dG$Y2#E#D#C(3$k5$Y2#E#D\
#C(3(1$iG$k5$Y2#E#D#C(3(1$Y2#E#D#C(3$bG$Y2#E#D#C(3(1(3$mC$k5$Y2#E#D#C(3(1$k5$Y2#E#D#C(3(1#C#0(1^#\
9(3#0(5^$qQ$Y2#D#C#B(3$Y2#D#C#B(3$dG$Y2#E#D#C(3$k5$Y2#E#D#C(3(1$iG$k5$Y2#E#D#C(3(1$Y2#E#D#C(3$bG$\
Y2#E#D#C(3(1(3$mC$k5$Y2#E#D#C(3(1$k5$Y2#E#D#C(3(1#C#0(1^#9(3#0(5^$~P#D#C#B#7#6#4(6#3(4(3(4(2(3#1(\
4(3$K#C#5#2(1$vZ2#D#C#B$mC$Y2#D#C#B(3$Y2#D#C#B(3$dG$Y2#E#D#C(3$k5$Y2#E#D#C(3(1$iG$k5$Y2#E#D#C(3(1\
$Y2#E#D#C(3$bG$Y2#E#D#C(3(1(3$mC$k5$Y2#E#D#C(3(1$k5$Y2#E#D#C(3(1#C#0(1^#9(3#0(5^$qQ$Y2#D#C#B(3$Y2\
#D#C#B(3$dG$Y2#E#D#C(3$k5$Y2#E#D#C(3(1$iG$k5$Y2#E#D#C(3(1$Y2#E#D#C(3$bG$Y2#E#D#C(3(1(3$mC$k5$Y2#E\
#D#C(3(1$k5$Y2#E#D#C(3(1#C#0(1^#9(3#0(5^$~P#D#C#B#7#6#4(6#3(4(3#1(5(3(2$yE$i1#D#7$n_3#D#C#B$mC$Y2\
#D#C#B(3$Y2#D#C#B(3$dG$Y2#E#D#C(3$k5$Y2#E#D#C(3(1$iG$k5$Y2#E#D#C(3(1$Y2#E#D#C(3$bG$Y2#E#D#C(3(1(3\
$mC$k5$Y2#E#D#C(3(1$k5$Y2#E#D#C(3(1#C#0(1^#9(3#0(5^$qQ$Y2#D#C#B(3$Y2#D#C#B(3$dG$Y2#E#D#C(3$k5$Y2#\
E#D#C(3(1$iG$k5$Y2#E#D#C(3(1$Y2#E#D#C(3$bG$Y2#E#D#C(3(1(3$mC$k5$Y2#E#D#C(3(1$k5$Y2#E#D#C(3(1#C#0(\
1^#9(3#0(5^$~P#D#C#B#7#6#4(6#3(4(3(4(3$Q$F$v6#B(1#6$nX1#D#C#B$mC$Y2#D#C#B(3$Y2#D#C#B(3$dG$Y2#E#D#\
C(3$k5$Y2#E#D#C(3(1$iG$k5$Y2#E#D#C(3(1$Y2#E#D#C(3$bG$Y2#E#D#C(3(1(3$mC$k5$Y2#E#D#C(3(1$k5$Y2#E#D#\
C(3(1#C#0(1^#9(3#0(5^$qQ$Y2#D#C#B(3$Y2#D#C#B(3$dG$Y2#E#D#C(3$k5$Y2#E#D#C(3(1$iG$k5$Y2#E#D#C(3(1$Y\
2#E#D#C(3$bG$Y2#E#D#C(3(1(3$mC$k5$Y2#E#D#C(3(1$k5$Y2#E#D#C(3(1#C#0(1^#9(3#0(5^$~P#D#C#B#7#6#4(6#3\
(4(3(4(3$Q$F$v6#B(1$Zl1$XG$y6#B#6(2(1#B$jZ1#B#6(2#2(4$Zl1$XG$y6#B$nX1#D#C#B$mC$Y2#D#C#B(3$Y2#D#C#\
B(3$dG$Y2#E#D#C(3$k5$Y2#E#D#C(3(1$iG$k5$Y2#E#D#C(3(1$Y2#E#D#C(3$bG$Y2#E#D#C(3(1(3$mC$k5$Y2#E#D#C(\
3(1$k5$Y2#E#D#C(3(1#C#0(1^#9(3#0(5^$qQ$Y2#D#C#B(3$Y2#D#C#B(3$dG$Y2#E#D#C(3$k5$Y2#E#D#C(3(1$iG$k5$\
Y2#E#D#C(3(1$Y2#E#D#C(3$bG$Y2#E#D#C(3(1(3$mC$k5$Y2#E#D#C(3(1$k5$Y2#E#D#C(3(1#C#0(1^#9(3#0(5^$~P#D\
#C#B#7#6#4(6#3(4(3(4(2(1#B&n2$y6#B$nX1#D#C#B$mC$Y2#D#C#B(3$Y2#D#C#B(3$dG$Y2#E#D#C(3$k5$Y2#E#D#C(3\
(1$iG$k5$Y2#E#D#C(3(1$Y2#E#D#C(3$bG$Y2#E#D#C(3(1(3$mC$k5$Y2#E#D#C(3(1$k5$Y2#E#D#C(3(1#C#0(1^#9(3#\
0(5^$qQ$Y2#D#C#B(3$Y2#D#C#B(3$dG$Y2#E#D#C(3$k5$Y2#E#D#C(3(1$iG$k5$Y2#E#D#C(3(1$Y2#E#D#C(3$bG$Y2#E\
#D#C(3(1(3$mC$k5$Y2#E#D#C(3(1$k5$Y2#E#D#C(3(1#C#0(1^#9(3#0(5^$~P#D#C#B#7#6#4(6#3(4(3(4(2#B$eN#B$n\
X1#D#C#B$mC$Y2#D#C#B(3$Y2#D#C#B(3$dG$Y2#E#D#C(3$k5$Y2#E#D#C(3(1$iG$k5$Y2#E#D#C(3(1$Y2#E#D#C(3$bG$\
Y2#E#D#C(3(1(3$mC$k5$Y2#E#D#C(3(1$k5$Y2#E#D#C(3(1#C#0(1^#9(3#0(5^$qQ$Y2#D#C#B(3$Y2#D#C#B(3$dG$Y2#\
E#D#C(3$k5$Y2#E#D#C(3(1$iG$k5$Y2#E#D#C(3(1$Y2#E#D#C(3$bG$Y2#E#D#C(3(1(3$mC$k5$Y2#E#D#C(3(1$k5$Y2#\
E#D#C(3(1#C#0(1^#9(3#0(5^$~P#D#C#B#7#6#4(6#3(4(3(4(2(3#1(4(3$K#C#5#2(1$vZ2#D#C#B$mC$Y2#D#C#B(3$Y2\
#D#C#B(3$dG$Y2#E#D#C(3$k5$Y2#E#D#C(3(1$iG$k5$Y2#E#D#C(3(1$Y2#E#D#C(3$bG$Y2#E#D#C(3(1(3$mC$k5$Y2#E\
#D#C(3(1$k5$Y2#E#D#C(3(1#C#0(1^#9(3#0(5^$qQ$Y2#D#C#B(3$Y2#D#C#B(3$dG$Y2#E#D#C(3$k5$Y2#E#D#C(3(1$i\
G$k5$Y2#E#D#C(3(1$Y2#E#D#C(3$bG$Y2#E#D#C(3(1(3$mC$k5$Y2#E#D#C(3(1$k5$Y2#E#D#C(3(1#C#0(1^#9(3#0(5^\
$~P#D#C#B#7#6#4(6#3(4(3#1(5(3(2(2#0(3(3(3(6(4(6(6^^^^^^^^^^^^^^/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Jobs.0.OAI.NumberTheory.Transcendence.Ten\
sor.Diagonal.Recut.mem_contents._simp_1_1 1 c2$gpB#4#3#2#1#0(5/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.MesoSpec.0.OAI.NumberTheory.Transcendence\
.Tensor.Diagonal.Codec.Fast.env._proof_1_1 1 _M$j8.eA&dc5#1#0(2(2/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.MesoSpec.0.OAI.NumberTheory.Transcendence\
.Tensor.Diagonal.Codec.fast_port._proof_1_1 1 aH$j8.f9&sn5,hBF#0$mN$1$g5.L#1(4(3(2/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PatchDecoder.0.OAI.NumberTheory.Transcend\
ence.Tensor.Diagonal.Patch.Decoder.diag_width 1 r2&Zj6#0#1(2/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PatchDecoder.0.OAI.NumberTheory.Transcend\
ence.Tensor.Diagonal.Patch.Decoder.fork._simp_1_5 1 u1$zx5#4#3#2#1#0(5/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PatchDecoder.0.OAI.NumberTheory.Transcend\
ence.Tensor.Diagonal.Patch.Network.Joint.area_subst 3 WM&eX8.l7.c8.s8.xC.r5(5/4&dX8.YB.r5.c8.zB.W\
A.l7.cB.s8.u7!qC!qB!ZM(C/3&cX8.n7.c8.s8.c5.l7.u7.h5.r5.n5!u9!l8!g7!cM(D/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PatchDecoder.0.OAI.NumberTheory.Transcend\
ence.Tensor.Diagonal.Patch.Network.Joint.legal_parts 1 l7&fl9.d6.X5.D.m5.x4.v4#0#1!Y7!k6(A/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PatchFinish.0.OAI.NumberTheory.Transcende\
nce.Tensor.Diagonal.Patch.Polygon.Spans.with_digits 23 pr1&gn1/z6&iw4#Q#V#K(3/u3&hw4#R#Q#V#T#S#J!\
oy1(7/3&gw4.qo1.an1.yo1$a1$0$1$0.jf1.Yg1.vc1(6$a1$0$1$0.jf1.Yg1.pd1(6$a1$0$1$0.jf1.Yg1.ed1(6!dp1!\
hW2!io1!ym1(A/1&fw4.rd1.gd1$a1$0$1$0.jf1.fr2.pd1(6$a1$0$1$0.jf1.fr2.ed1(6$a1$0$1$0.jf1.fr2.vc1(6.\
xc1!ai1!kW2.di1(9/4&ew4.nb1.Wc1.bc1!nW2(4/YC&zE/w3&lw4.lg2#T#X1#R!lm2(5/5&kw4.yX2,Zo2F$X1$2$u1.~g\
2(3$X1$2$u1.mg2(3$X1$2$u1.pd2(3$X1$2$u1.uc2(3$X1$2$u1.aa2(3.ea2!pf2$_E.~g2.lh2!yh2(3$_K.qd2.og2!u\
g2(3$_K$a1$1$1$1$_C$1$1$WW2$1$~~1(2(3.t1._g2(6$a1$1$1$1$_C$1$1$WW2$1$~~1(2(3.t1#4(6!rm2(3$_E.aa2.\
uc2!jd2(3!ef2(E/2&jw4.dY2.fa2$X1$2$u1.aa2(3$a1$2$1$2.is2.~6.da2(6.wX2.yX2!_a2!oc2!dZ2!vm2(A/s6&1.\
~o2(1/k5&qG/f6&zE/Q&fO/hA&mw4.zi3.Wi3.bi3!jj3!nk3(5/hK&nw4.Y_3.o_3.dW4.i_3.a_3!zW4!sY4!bB(8/h9&oG\
/3&qw4.oa4.~e4.cd4.ma4.ad4!Zf4!gg4!aB!vg4!ji4(A/0&pw4.ma4.oa4$a1$2$1$2.v6.~6#I(6.cd4.ac4!li4.sd4(\
7/1&ow4.nZ4$Y6$2$xV$wO.xY1(4.ye4.vZ4!vb4!ni4(6/b9&rw4.Xk4.je3.km4$w1#U$0$__2$0$yj6$0.qo2(2(2.qj4.\
cp4(5.ym4.bj4.jj4.wm4.im4._j4.am4!or4!iq4!Wp4!qq4!dq4!tr4(H/f1&1.ul4(1/bA&sw4.dy4.ij4.qk4.xy4.l7(\
5/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PatchFinish.0.OAI.NumberTheory.Transcende\
nce.Tensor.Diagonal.Patch.Web.link 2 k6.e6/vT&ec5.qX1._U#G.bJ.ZV!da1(6/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PatchFinish.0.OAI.NumberTheory.Transcende\
nce.Tensor.Diagonal.Patch.Web.links 8 zF&tn5.gA#F._A!pF(4/eW1$kg1.Ya1.Ya1.qk1.gj1$x8$r1.Ya1.Ya1(2\
$WH.Ya1(1(2!~l1(6/3$i5.fg1.Xh1.db1!W2!fm1(5/q7&vn5.pc1.pm1.tm1.vn1#R.pb1!aq1(7/1&un5.lm1.pb1#R.vn\
1.lg1.pm1.tm1.pc1!tC!pn1!~t1(B/bE&yn5.z_1.w_1!cc2!Xc2(4/3&xn5#K.w_1.z_1.Y_1.dK!ec2!v~1(7/0&wn5.wz\
1.dK#K.Y_1!pn1!hc2(6/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PatchFinish.0.OAI.NumberTheory.Transcende\
nce.Tensor.Diagonal.Patch.edge_expansion 12 qT&bj6#C#H#A(3/5&aj6#C#D#H!rT(4/X6&cj6.dX1.mX1.oX1$YI\
.cX1.~U$eN.~U#1(2(3(4/a1&hO.mX1.zZ1$aJ#J(1$aJ#H(1(4/8&hO.mX1.Yb1$aJ#J(1$aJ#I(1(4/k6&yc4.Zc1.mX1(2\
/l2&ej6.Zc1.~c1#E.yc1#1#0#2(7/H&dj6.pc1.fc1#D.Zc1.mX1#3!bd1!hk1(8/v2&gj6#E.yc1.~c1.Zc1#0#1#2(7/9&\
fj6.pc1.yc1.mX1.fc1#D.~c1#2!bd1!xn1(9/kC&hj6.wt1.~x1.nu1.ju1#1(5/E&ij6.ju1.~x1.nu1.wt1#9(5/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PatchFinish.0.OAI.NumberTheory.Transcende\
nce.Tensor.Diagonal.Patch.few_hits 2 vD&Y1.n8.wB!uD(3/e2&wx6$mc1.gA.tE(2.pE.xE.n8.a8!mF!iF!XA!~F!\
WE(A/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PatchFinish.0.OAI.NumberTheory.Transcende\
nce.Tensor.Diagonal.Patch.initial 11 e7&yq7.c5#A.l2.s4#9!z5!y4(7/pT$as2#O.YP!xa1#0(4/aJ$ig1.ji1.a\
k1.Zj1._j1#0(5/e1$wV.Ze1.Ze1,bq1H^$un7.sd1.We1#0(3(3/i2$i5.ld1.~e1.hd1!Zi1!sx1(5/k8&zq7.XX2.az1.c\
z1.Z~1.zy1.Xz1!YY2!uW2!Za2(9/v4&zE/o2&_q7#W1.ae2#S!nh2(4/z3&qG/sA&~q7.xo2.am2.qm2#X1!jt2!to2!ds2(\
7/k5$rB$2.kz2.xz2.Y_2.a_2.zz2.ax2!f~2(8/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PatchFinish.0.OAI.NumberTheory.Transcende\
nce.Tensor.Diagonal.Patch.initial._simp_1_1 1 k1$Xc4#4#3#2#1#0(5/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PatchFinish.0.OAI.NumberTheory.Transcende\
nce.Tensor.Diagonal.Patch.ker_expand 8 wI&yt8.XG$kh2$E$0$0$0.C.yA#5(6(1.fI.iI.fG.cG.wE!pH!sI!ZI!m\
I(B/0&xt8.gB.wE.gH.cG.fG!XH!wI(7/x6$Zm1.fD$3$3$W6$3$o7(2$W6$3$o7(2.oD!qP(7/6&~t8.dL.yC.YM.jL.q3!d\
M!xP(7/V&_t8.xJ$q2.fD$3.iD.oD.uD.xJ(6.zJ.oK.N!yQ!vQ(7/0&zt8$w1$1$3.uJ.X1.uK(5.N.oK.zJ.XE!cQ!_Q!YQ\
(8/e3&s8.sS(1/T&wt8.mS.O.c6.sS.uS.s8.e8.f2.YE.I.v3!~S!iC!fU!fC!YJ!WR!f5!p6(J/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PatchFinish.0.OAI.NumberTheory.Transcende\
nce.Tensor.Diagonal.Patch.ker_le 6 c8$zI.y3.W2(2/cA$oi1.u3#2(2/2&Yw1.aD$s8$3.qB.XD(3.kC.~H#0!jI(6\
/4&Xw1.vF.kC.aD!fG!rF!nI$ZU$3$uS$3$qS$3$pS$3$vS$3$xR$3$_S$3$dO(2(2(2(2(2(2.ZD(3(7/d3&Ww1.aD!rI(2/\
4&~v1.a7.K.z3.X2!~L!_4!c8(7/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PatchFinish.0.OAI.NumberTheory.Transcende\
nce.Tensor.Diagonal.Patch.leg_bound 2 t5&ge2.Y5.b5#5.t2.r4#0!o5!_4!i4(9/7&fe2.t2#4#5#3!t5(5/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PatchFinish.0.OAI.NumberTheory.Transcende\
nce.Tensor.Diagonal.Patch.ortho 15 wC$Y1$i7$0$n8$0.kN#5(3.fB(3.p6$ge2$0.q9!jC#5(4#3(4/e1$pE$0$g1$\
e1$v5$fB#7(6/q4$qY2$0$~G$t8$v5#8(5/t2&ps2.~H$G$0$P.sF(3$Y6$0$t8$W5.qE(4.uE.qF$_5$0.b5.sF$mA$0$v4.\
sF.s4&d5.uE.sF!tI!uI(4(5(4#5$Y1$V$0.dD$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.b5(2(2(2(2(2(3$G$0$t4$0$l5\
$0$m5$0$d6$0.b5(2(2(2(2.sF(3(4$V$0.dD$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.b5(2(2(2(2(2(3.sF(4$p5$0.b5\
$e1.bL.sF(5&d5.uE.sF!tI!uI(4(4!pH!uI(A/0&os2$Y6$0$t8$W5$E$0$0$0.ji1.rE$G$0$P.uE(3(6(4.qF$G$0$P.sF\
(3!lG!mL(5/s3!hO/R!_P/H!aQ/o2!eT/o2&qs2#4.YM!xV(3/v5$Y1$F$0$n8$0.kN.vU(3.fB(3$F$2.vU.m1(3$bX8$0.q\
9!jC.vU(4!rb1(4/jN&ts2.li1$G$0$P.li1(3.mj1$_5$0.b5.li1!sv1(4(4/Z7&us2.oj1!da2(2/2&ss2.oi1.yi1.rd1\
.e4!gj1!Zi1!fa2(7/3&rs2.cd1.rh1!he1!ka2(4/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PatchFinish.0.OAI.NumberTheory.Transcende\
nce.Tensor.Diagonal.Patch.pha_add 1 k4$tW3.W1.u1.q1(3/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PatchFinish.0.OAI.NumberTheory.Transcende\
nce.Tensor.Diagonal.Patch.pha_near 25 b7&L.m6.b7(2/X5&a~3$vj1.XB(1.YA$rW4!qB(4/b3&dd2$h8.x8!eE(3/\
Xp1&y8/Z7&c~3.xI$h8#5#4(4/5&b~3.pF$h8#5;pf2F(4/_A&d~3$h8.lh2(2/gt3&f~3$h8.fi2(2/kP&e~3$h8.lh2._q2\
#1#3#2;Zi6F(7/p_1&g~3$h8.fi2.sb7#1#3#4(6/xL&h~3$h8.fX3.yz3.fc7#1#0#5(7/yi1&j~3.Yf9$h8#B#9(4/7&i~3\
$h8.sh7.dc9.wt7#6#0;~cBF(7/a7&k~3$z1.geB.XfB.seB.gfB!yhB(6/k3&l~3.kfB.xkB$G$3$t4$3$l5$3$m5$3$d6$3\
$z9$3$pA$3.xmB(2(2(2(2(2(2.zkB(3.wdB!hlB!wnB(6/X8&x8$h8$Zd1(2/i5&r~3$h8.duB$Zd1!m_B(4/1&q~3$h8.du\
B!g~B(3/2&p~3$h8.a_B$G$0$P.ftB(3.dtB.buB!j~B!zuB!_vB(8/0&i9.nsB.puB$G$0$P.ftB(3$h8!WuB!l~B(6/c2&o\
~3$h8#2._nB(3/n1&g5.yXC$h8.duB!aZC(4/0&dh1.aXC.xYC.WoB$h8!lYC!fZC(6/7&n~3.WoB.osB.vqB!nZC!n~B(5/3\
&m~3.ooB.ppB.tqB.vqB.WoB!XqB!irB!pZC(8/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PatchFinish.0.OAI.NumberTheory.Transcende\
nce.Tensor.Diagonal.Patch.pha_near._proof_1_1 1 l7&Xl4$z1.l1.y1.h2(4/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PatchFinish.0.OAI.NumberTheory.Transcende\
nce.Tensor.Diagonal.Patch.pha_neg 1 sA&tw4.s6.v2.h9.i3$q2.Q$3.T.Z1.f1.Y4(6.q8$z1.o8.u6!k8!cA!ZA$x\
x6!m9!v8(F/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PatchFinish.0.OAI.NumberTheory.Transcende\
nce.Tensor.Diagonal.Patch.pha_norm 3 b9&s8.~5(1/i2&_n5.a6.o7.v7.q7!bA!wA(6/f2&l5.o4(1/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PatchFinish.0.OAI.NumberTheory.Transcende\
nce.Tensor.Diagonal.Patch.quantize 62 sV&ar7.zM$w1#S$0$x2.nP#S$E$0$0$0,_2H$E$0$0$0,_2H$X1$0$p2$y6\
#B#3#0(1(2(3,~u1F(6$n8$0$wH#Q#0#2(2(3(6^(5$w1#S$0.oM.nP#S$E$0$0$0,xMH,zMH$E$0$0$0,_2H$E$0$0$0,_2H\
$X1$0$p2$y6#B#3#0(1(2(3,~u1F(6$n8$0$wH#Q#0#2(2(3(6(6^(5.wJ.hT$G$0$P.kT(3!qV(7/Z3&Yr7.tJ.uX1.rJ$w1\
#R$0.oM.YJ.aX1(5.kW1,rw4F!WY1!sY1!jY1(9/l6&cr7.yZ1.vc1$w1#T$0.zN.da1#T$E$0$0$0,_2H$w2$0,jb1H$E$0$\
0$0,sOH$n8$0,WPH#7#0(1(3$n8$0,WPH#Q#2#0(2(3(6(3,~u1F(6^(5$w1#T$0.zN.da1#T$w2$0,lQH$E$0$0$0,_2H$E$\
0$0$0,sOH$n8$0,WPH#7#0(1(3$n8$0,WPH#Q#2#0(2(3(6,~u1F(6(3^(5$w1#T$0.eL.da1.cc1(5.vb1,~u1E.qP!~c1!e\
f1!fe1!qe1!We1(D/7&br7.qP$w1#T$0.oM.da1#T$w2$0,lQH$E$0$0$0,_2H$E$0$0$0,sOH$n8$0,WPH#7#0(1(3$n8$0,\
WPH#Q#2#0(2(3(6,~u1F(6(3^(5$w1#T$0.oM.da1#T$E$0$0$0,xMH,qPH$w2$0,lQH$E$0$0$0,_2H$E$0$0$0,sOH$n8$0\
,WPH#7#0(1(3$n8$0,WPH#Q#2#0(2(3(6,~u1F(6(3(6^(5.yZ1,~u1E!nf1!gf1(7/r5&Xr7$w1#R$0.eL.YJ#R$w1#R$0,o\
MH,YKH#R$E$0$0$0,xMI$n8$0$wH#6#1(1(3$E$0$0$0,_2I$E$0$0$0,_2I$X1$0$p2$y6#A#2#0(1(2(3,~u1E(6$n8$0$w\
H#P#0#1(2(3(6(6^(5^(5$w1#R$0.eL.YJ#R$w2$0,jb1H$w1#R$0,oMH,YKH#R$E$0$0$0,xMI$n8$0$wH#6#1(1(3$E$0$0\
$0,_2I$E$0$0$0,_2I$X1$0$p2$y6#A#2#0(1(2(3,~u1E(6$n8$0$wH#P#0#1(2(3(6(6^(5(3^(5$w1#R$0.eL.YJ#R$w1#\
R$0,eLH,YKH#R$w2$0,jb1I$E$0$0$0,xMI$n8$0$wH#6#1(1(3$E$0$0$0,_2I$E$0$0$0,_2I$X1$0$p2$y6#A#2#0(1(2(\
3,~u1E(6$n8$0$wH#P#0#1(2(3(6(6(3^(5^(5!wk1!dl1(5/n6&Zr7.zM.wJ.hT$G$0$P.kT(3(4/z7&dr7.is1.vm1.~u1.\
ns1(4/9&Wr7.kW1,rw4F$w1#R$0.zN.YJ#R$E$0$0$0,_2H$E$0$0$0,xMH,rJH$E$0$0$0,sOH$n8$0,WPH#5#0(1(3$n8$0\
,WPH#N#0(1(3(6(6.rw4(6^(5$w1#R$0.eL.YJ#R$d1$0$0$0,aLH$E$0$0$0,_2H$E$0$0$0,tLH$n8$0$wH#5#0(1(3$E$0\
$0$0,_2H,rJH$n8$0$wH#N#0(1(3(6(6.rw4(6$w1#R$0,oMH,YKH#R$E$0$0$0,xMI$n8$0$wH#6#1(1(3$E$0$0$0,_2I$E\
$0$0$0,_2I$X1$0$p2$y6#A#2#0(1(2(3,~u1E(6$n8$0$wH#P#0#1(2(3(6(6^(5(6^(5$w1#R$0.eL.YJ#R$E$0$0$0,_2H\
$E$0$0$0,tLH$n8$0$wH#5#0(1(3$E$0$0$0,_2H,rJH$n8$0$wH#N#0(1(3(6(6.rw4(6^(5$w1#R$0.eL.YJ#R$w1#R$0,o\
MH,YKH#R$E$0$0$0,xMI$n8$0$wH#6#1(1(3$E$0$0$0,_2I$E$0$0$0,_2I$X1$0$p2$y6#A#2#0(1(2(3,~u1E(6$n8$0$w\
H#P#0#1(2(3(6(6^(5^(5$w1#Q$0$x2.YK#Q$w1#S$0$x2,YJH#S$E$0$0$0,xMI$X1$0$p2$y6#A#2#1(1(2(3$w2$0,lQI$\
E$0$0$0,_2I$E$0$0$0,sOI$n8$0,WPI#6#0(1(3$n8$0,WPI#P#1#0(2(3(6,~u1E(6(3(6^(5^(5$w1#R$0$x2.YJ#R$w1#\
R$0$x2,YKH#R$E$0$0$0,xMI$X1$0$p2$y6#A#2#0(1(2(3$w2$0,lQI$E$0$0$0,_2I$E$0$0$0,sOI$n8$0,WPI#6#1(1(3\
$n8$0,WPI#P#0#1(2(3(6,~u1E(6(3(6^(5^(5$w1#R$0.eL.YJ#R$w1#R$0,eLH,YKH#R$w2$0,jb1I$E$0$0$0,xMI$n8$0\
$wH#6#1(1(3$E$0$0$0,_2I$E$0$0$0,_2I$X1$0$p2$y6#A#2#0(1(2(3,~u1E(6$n8$0$wH#P#0#1(2(3(6(6(3^(5^(5.r\
J.tJ$w1#R$0$x2.YJ#R$w1#R$0$x2,YKH#R$w2$0,Zj1I$E$0$0$0,xMI$X1$0$p2$y6#A#2#0(1(2(3$E$0$0$0,_2I$E$0$\
0$0,sOI$n8$0,WPI#6#1(1(3$n8$0,WPI#P#0#1(2(3(6,~u1E(6(6(3^(5^(5.iJ$w1#Q$0$x2.YK#Q$E$0$0$0,_2H$X1$0\
$p2$y6#9#1#0(1(2(3$E$0$0$0,_2H$w2$0$wB$n8$0$wH#3#0(1(3(3,~u1D(6(6^(5!YZ1!XW1!bi1!el1!wY1!gn1!zr1!\
vV!rf1!_z1(O/lB&fr7.hX2.je2.~~1!mf2(4/0&tu1.ge2.~~1.bf2.hX2!te2!of2(6/o7&ir7.ta2$n8$0.pX3.h6(3.wJ\
$G$0$P.kT(3!tm2!xm2(6/5&XW7.wJ.ta2$G$0$P.kT(3!cn2(4/9$cN$3.zj2.aj2!jn2.qj2(5/3&pu2$wQ.gk2(1.sj2$y\
o1!tn2(4/W6&lr7.is1$n8$0.pX3.h6(3,bFC!mt2!xm2(5/2&kr7.is1,bFC!xt2(3/5$cN$3.zj2._r2!~t2.qj2(5/2&pu\
2$wQ.gk2(1.Xs2$yo1!bu2(4/a2&jr7$c7$1$3$3$Y9$1$3$wI$3$sI$3$~J$3.ii2(2(2(2(3#C.bq2(6.eq2.hq2.cq2.cp\
2!_v2!wu2!uv2!pu2(9/O&gr7.xa2.Xh2.li2!~w2(4/m8$la1$0$g1$e1$6(4/5&mr7.YY3.sX3.dX3.fX3!mY3!eY3!xZ3(\
7/t4&er7$w1.i_1$0$x2.~_1.i_1$o2$E$3$3$3,zX2H$kh2$E$0$0$0,_2H,uJH.rw4(6(1$nE#R$3,gY2H,YKH#R$a1$3$1\
$3,YX2I$kh2$E$0$0$0,_2I$w2$0$wB$n8$0$wH#4#0(1(3(3,~u1E(6(1$y6#A#1#0(1(2(6^(5(6(1^(5$o2$w1.i_1$3$q\
O.~_1.i_1$E$3$3$3,zX2H$kh2$E$0$0$0,_2H,uJH.rw4(6(1$nE#R$3,gY2H,YKH#R$a1$3$1$3,YX2I$kh2$E$0$0$0,_2\
I$w2$0$wB$n8$0$wH#4#0(1(3(3,~u1E(6(1$y6#A#1#0(1(2(6^(5(6^(5(1$o2$E$3$3$3.z~1$kh2$E$0$0$0._2.uJ,rw\
4F(6(1$nE#Q$3.dW2.YK#Q$w1,wIH$3,mW2H.pW2,wIH$a1$3$1$3,YX2I$kh2$E$0$0$0,_2I$w2$0$wB$n8$0$wH#4#1(1(\
3(3,~u1E(6(1$y6#A#0(2(6^(5^(5(6(1.g~1!zd2!qf2!ud2!pe3(8/r1&L$X1$0.aX3.if3(3$cA$0$g1$e1$v5.if3(5(2\
/h4$kY6$0.aO$e1!Yg3.jf3.u4!gg3$x8$~1$0.zk3.il2$X1$0.Wr4#7(3(4$yY9$0$g1$e1$v5#7(5(2(8/l1$pE$0$g1$e\
1$v5$fB#8(6/Z1&ZT.Xn3(1/Y1$k2.qn3.mn3!Xo3!io3(4/t4$pE$0$g1$e1$v5$fB#M(6/2&L._L,zf4F(2/v1.nD/b2&o6\
.~5._L!b5,zf4F(4/1&Zj4.yv3.hv3.~5!bw3!ex3(5/1&kl4.vp3.aq3.fr3!hx3!bv3(5/v5&or7.Z_3.d_3.h_3!id2$YU\
$0$t8$W5.d_3(4$zV$0$W5$4.bZ3.d_3(5(6/0&nr7.f_3$Y6$0$t8$W5.Z_3(4.h_3.Z_3!m~3!cX4!~~3(7/6&gZ6$w1#R$\
0$x2.YJ.qz3(5#J.Xz3.bz3!iX4!lz3!gX4(7/o2$qY2$0$~G$t8$v5#N(5/m4$qY2$0$~G.mX3$v5#L(5/X1$k2.if4.ef4!\
nf4#J(4/6$to1$0$~G$4$6.hT(5/3&qr7.~c4#K.kT$X1$0.Wr4#L(3.zc4!X6!zf4!xf4!qf4!oe4(A/1&pr7.YY4.zc4$Y6\
$0$t8$W5.hT(4.kT#K!pd4!~f4(7/0$ol3$0.aO$e1!nb4.YY4.kT#K!zf4$jg2.Zl2.~c4#K!xf4!X6(5!Xg4(A/1&i9$Y6$\
0$t8$W5$E$0$0$0._2.iT$G$0$P.kT(3(6(4.fd4$G$0.Xo4.aY4(3#K!xY4!Zg4(6/x1&ka3$Y6$0.mX3.vy3$d1$0$0$0.k\
g4$E$0$0$0._2.hZ4$G$0$P.Yr1(3(6$w1#T$0$x2.da1#T$E$0$0$0,_2H$E$0$0$0,_2H$X1$0$p2$y6#C#8#0(1(2(3.~u\
1(6$n8$0$wH#R#0#3(2(3(6^(5(6(4$Y6$0$t8$W5$E$0$0$0._2.hZ4$G$0$P.Yr1(3(6(4$Y6$0.mX3.vy3$w1#T$0$x2.d\
a1#T$E$0$0$0,_2H$E$0$0$0,_2H$X1$0$p2$y6#C#8#0(1(2(3.~u1(6$n8$0$wH#R#0#3(2(3(6^(5(4#L!oh4!~h4(6/eE\
&rr7.jl4#O.ak4._j4#2#L#1!hl4(8/Z1&sr7.bx4.rw4._L.ow4!jY2!dt3!fx4(7/u3&nZ4.Y_4.zZ3.eJ!b~4(4/9$to1$\
0$~G$4$6.ns1(5/N&ur7.zZ3.eJ.Y_4.cz4.az4!dW5!d~4(7/0&tr7.~y4.az4.Xz4!uz4!eW5(5/6&gZ6$w1#S$0$x2.nP.\
iy4(5#K.xx4.~x4!kW5!ey4!iW5(7/b2&vr7#L#I(2/z4$qY2$0$~G$t8$v5#P(5/WB&XU.zZ3$G$0$P.zZ3(3.kT.xY5.mx5\
(5/7&zr7.zZ3.kT.xY5$G$0$P.zZ3(3$w1#U$0$x2.sd1#U$E$0$0$0,_2H$E$0$0$0,_2H$X1$0$p2$y6#D#9#0(1(2(3,~u\
1H(6$n8$0$wH#S#0#4(2(3(6^(5$n8$0$wH$qg6$0$~G$4$uV$d1$0$0$0.oC$E$0$0$0._2.yY5$G$0$P.zZ3(3(6$w1#U$0\
$x2.sd1#U$E$0$0$0,_2H$E$0$0$0,_2H$X1$0$p2$y6#D#9#0(1(2(3,~u1H(6$n8$0$wH#S#0#4(2(3(6^(5(6(5(3!ro5(\
7/v2&~r7.ia5.vd1.qp5.bm5.Ya3.tk5,bFC$n8$0$wH$fX1$0$~G$4$uV$E$0$0$0._2.Ya3$E$0$0$0._2.tk5,bFC(6(6(\
5(3!Yr5(9/Q&_r7$w1#U$0.ti5.sd1#U$E$0$0$0,qi5H,zZ3H$E$0$0$0,sw1H$E$0$0$0,_2H$X1$0$p2$y6#D#9#0(1(2(\
3,~u1H(6$n8$0$wH#S#0#4(2(3(6(6^(5.zZ3$w1#U$0.ti5.sd1#U$E$0$0$0,sw1H$E$0$0$0,_2H$X1$0$p2$y6#D#9#0(\
1(2(3,~u1H(6$n8$0$wH#S#0#4(2(3(6^(5$w1#U$0.eL.sd1#U$d1$0$0$0,aLH$E$0$0$0,sw1H,zZ3H$E$0$0$0,sw1H$E\
$0$0$0,_2H$X1$0$p2$y6#D#9#0(1(2(3,~u1H(6$n8$0$wH#S#0#4(2(3(6(6$E$0$0$0,xMH$n8$0$wH$fX1$0$~G$4$uV$\
E$0$0$0,_2H,zZ3H$E$0$0$0,_2H$X1$0$p2$y6#D#9#0(1(2(3,~u1H(6(6(5(3$n8$0$wH#S#0#4(2(3(6(6^(5$w1#U$0.\
eL.sd1#U$E$0$0$0,xMH$n8$0$wH$fX1$0$~G$4$uV$E$0$0$0,_2H,zZ3H$E$0$0$0,_2H$X1$0$p2$y6#D#9#0(1(2(3,~u\
1H(6(6(5(3$n8$0$wH#S#0#4(2(3(6^(5.hb5!ks5!Xs5!wr5(9/a3&yr7.kT.xY5$w1#U$0$x2.sd1#U$E$0$0$0,_2H$n8$\
0$wH$fX1$0$~G$4$uV$E$0$0$0,_2H,va5H#7#0(1(6(5(3$n8$0$wH#S#0#4(2(3(6^(5.va5.oZ5$w1#U$0.eL.sd1#U$E$\
0$0$0,xMH$n8$0$wH$fX1$0$~G$4$uV$E$0$0$0,_2H,zZ3H$E$0$0$0,_2H$X1$0$p2$y6#D#9#0(1(2(3,~u1H(6(6(5(3$\
n8$0$wH#S#0#4(2(3(6^(5.zZ3$n8$0$wH$qg6$0$~G$4$uV$d1$0$0$0.oC$E$0$0$0._2.yY5$G$0$P.zZ3(3(6$w1#U$0$\
x2.sd1#U$E$0$0$0,_2H$E$0$0$0,_2H$X1$0$p2$y6#D#9#0(1(2(3,~u1H(6$n8$0$wH#S#0#4(2(3(6^(5(6(5(3.ci4.h\
b5$w1#U$0.ti5.sd1#U$E$0$0$0,sw1H$E$0$0$0,_2H$X1$0$p2$y6#D#9#0(1(2(3,~u1H(6$n8$0$wH#S#0#4(2(3(6^(5\
!rm5!ps5(D/B&xr7.yd5.va5.vZ5.of5.ib5$Y6$0$t8$W5$d1$0$0$0.oC$d1$0$0$0.oC.yY5$w1#U$0$x2.sd1#U$E$0$0\
$0,_2H$n8$0$wH$fX1$0$~G$4$uV$E$0$0$0,_2H,va5H#7#0(1(6(5(3$n8$0$wH#S#0#4(2(3(6^(5(6.xa5(6(4!gf5!Xw\
5!uv5(9/q1&wr7.ba5#M.zZ3.vZ5$G$0$P.zZ3(3$Y6$0$t8$W5$d1$0$0$0.oC$d1$0$0$0.oC.yY5$w1#U$0$x2.sd1#U$E\
$0$0$0,_2H$n8$0$wH$fX1$0$~G$4$uV$E$0$0$0,_2H,zZ3H#7#0(1(6(5(3$n8$0$wH#S#0#4(2(3(6^(5(6.pZ5(6(4#1#\
0#2.mx5!aw5(B/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PatchFinish.0.OAI.NumberTheory.Transcende\
nce.Tensor.Diagonal.Patch.quantize._simp_1_6 1 e2$~Y9#3#2#1#0(4/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PatchFinish.0.OAI.NumberTheory.Transcende\
nce.Tensor.Diagonal.Patch.simultaneous 53 aL&P.kE.iF!~K(3/fR&rL.jl1.ql1.xf1.yl1(4/D&au8.wh1.Xi1.X\
k1.ok1.xi1.zh1!fk1!sm1!xk1(9/v1&Zu8.xi1.zh1.qn1.Zj1.wh1.Xi1!_n1!po1!ym1(9/q2$rB$0.up1$Y5._p1$kd1.\
we1.hp1!Xr1(8/9&Yu8.kp1.Xq1.pq1.re1.yZ1.ve1$w1#R$0$x2.xG#R$M$0$0$0,wY1H$E$0$0$0,b1H$n8$0,YZ1H#A#0\
(1(3#N#6#0(2(6$u5$0$F#S#0#C(3$s4$F#S#0#C(3(1$E$0$0$0,b1H,te1H#N#6#0(2(6,fg1H(5(6^(5.pe1.he1!iq1!n\
r1!Xp1!hr1!vo1(E/J&Xu8.wQ.kW1.Xb1.iY1.aQ.pP.tQ.pO!gb1!rc1!_r1!_S!hX1(D/6&Wu8.kF.WM.dC.sB!oN!dL!js\
1(7/ZD$rB$2.qX2$Y5.sX2$kd1.xj1.s7!iZ2(8/F&cu8.nX2.~Y2.r3.wj1.vX2!uY2!vZ2!qZ2(8/t2&du8.~A.zA.va2!s\
b2$YI#2#P!vc2(3(5/x4$Y7.Zd2.cd2&eu8.hl1.fl1.~_1!mh2(4&fu8.fl1.hl1.~_1!th2(4(4/W2&Wp5.Wj2.h6!oj2(3\
/7&kl4.gi2.e~1.ci2!Wk2!wj2(5/e2&gu8.h6.Wj2!cl2!cm2(4/7!gm2/v3&hu8$u5$2.lo2.no2.Zp2.Zp2(5.so2.iI!d\
q2!Xq2(5/6!iq2/S&xd1._m2.Zn2.xm2!lr2!tq2(5/5&p8.qx1.dw1.mw1!ry1!rr2(5/2&bu8.us1.Yt1.ou1.ns1.qs1#0\
!zv1!tr2(8/l7&qv3.Yu2.et2!ez2!Yz2(4/x2&pD.n_2.Zv1!aW3.g~2(4/6&iu8.Zv1.n_2.r_2!hW3!bW3(5/dD&oh1.pi\
3.ti3!nj3(3/4&nh1.pi3.ti3!qj3(3/C&ku8._f3$w1#K$3$qO.mC#K,mh3H^(5.fa3$z1!yj3!Yk3(6/2&hr7._f3.fa3$z\
1!ck3(4/3&pu2$wQ$m1$3%0$i2$3$sg1(2(3(1.Xg3$yo1!gk3(4/7&cx4.cf3.Yg3!lk3(3/4&mT.dY3$w1#H$0$x2.lt2.x\
e3(5._W3.vW3!vd3!uk3(6/X1&cx4.nl3.Yg3!vl3(3/d2$ru3#D(1/Z2&ju8.vW3.dY3.uY3$w1#H$0$x2.lt2.gl3(5.nX3\
._W3!dq3!cl3!~l3!wk3(A/j2&L$X1$0.wZ1.qq3(3$cA$0$g1$e1$v5.qq3(5(2/f2&lu8.rq3.uq3.jq3#7!ss3(5/X2&yp\
3.uw3._v3!~w3(3/v1&ys8.ns1.cy3.ky3!xy3!uy3(5/e9&Zd1.ac4(1/~2$pE$0$g1$e1$v5$fB#G(6/B&mu8.oX4.ed4#1\
$Y1$V$0.nt3$m1$0%0$i2$0$u2$0.kg4(2(2(3$G$0.~g4.ns1(3(4$V$0.nt3$m1$0%0$i2$0$u2$0.kg4(2(2(3.ns1(4$p\
5$0.me4$e1.ze4.ns1(5&5.ns1!df4(2(4(4/A&Zd1.xf4(1/i3$tN$0$iI$e1.ht1!dt3$oH!dj4.v1(8/d1&nu8.og4$G$0\
$P.ht1(3.wj4#0.kk4(5/0$x1.vh4._h4!gj4!nk4(4/h3&pu8.zk4.dl4.ht1!qn4(4/0&ou8.og4.zk4.rk4.ht1.dl4!gm\
4!vm4!_n4(8/c1&f8.j9.eo4.mo4#3!Xp4(5/X3$_n7#L$0.wX1.tE.er4.rW4(6/v5$cm7#P.aI.XG#3!Wy4(5/k2$q6.ky4\
$qt4#N.oM#1.uH(4(2/4$kA.ky4!n_4(2/n5&qu8.rW4.hp4$w1#K$0$x2.mC#K$E$0$0$0,b1H,XW4H$w1#M$0$x2,tEH#M#\
C$lc1#N,mBI,tEI#0(4#1(2^(5(6^(5.gt4.fr4.Yr4.iv4.mp4.j9#0!Wu4!es4;uX5F!zu4!x_4(F/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PatchPolygon.0.OAI.NumberTheory.Transcend\
ence.Tensor.Diagonal.Patch.Web.change_effect 4 i8$wV.u6.u6,y4H^$_6.e5#A(2(3/lB&xO.aI.gI!nJ(3/f7&X\
s7.hO.iC.~P.pO.zN.XO!fQ!ZR!fP(9/c2&Ws7._R.rS$w1.u4$1$e8.qK.u4$M$1$1$1,nLH$E$1$1$1,_3H$xh5#C#B#9#0\
(4#2#0(1(6$u5$1$F,u4H#0#A(3$s4$F,u4H#0#A(3(1$E$1$1$1,_3H#6#2#0(1(6,pMH(5(6^(5.wK#5.zK.aM!WT!nR!gT\
!fR(B/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PatchPolygon.0.OAI.NumberTheory.Transcend\
ence.Tensor.Diagonal.Patch.dissociated_size 1 W9&fX8.b2.v1.~3.z1!Y3!k4!_8(7/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PatchPolygon.0.OAI.NumberTheory.Transcend\
ence.Tensor.Diagonal.Patch.thin_cut_bound._simp_1_2 1 Z1$XuB#4#3#2#1#0(5/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PatchStraighten.0.OAI.NumberTheory.Transc\
endence.Tensor.Diagonal.Patch.Polygon.depth_lemma 34 WG&Yl4#5(1/w1$WD$1$t9$1$YD(2(2/_2&zE/1&Zl4#2\
#1(2/yi1&al4.zW2#G#0(3/n2&zE/4&bl4#P#H.nY2.iY2#D!la2(6/XF$yc3.dZ2(1/0&cl4.wh2.eZ2!lo2!op2(4/G$aq9\
#Y1#J#E#B#R#A#8#4#D#C#1#5(C/n2&qG/Xp1&fl4.pb4._y3.zb4.os3#0!sc4!qf4(7/5&el4#D.ui3.uZ4.qv3.kY4.vW4\
!Wa4!xf4!nZ4!XZ4(A/3&dl4.nv3.dy3.Xz3.xW4.vW4.ui3.qv3!uy3!jX4!eY4!WW4!_f4(C/W6$vj3#d1.j3.kj3(3/Y2&\
Y2$Y6$2$xV$wO#3.dg4.Xo4#0(3(4.vw3!bo4(3/aB&gE._t4.vr4.yp4!pv4!gv4(5/Z9$r_2$2$~r1$WB$he2.Zv4.bv4(6\
/_5&jl4/4&_O.cf5$Y6$2.za5.ab5.lg5(4.xb5!bg5!oi5(5/Y1&kl4$Y6$2$xV$wO.Zf5(4.xb5.cf5!rj5!ej5(5/W2&oG\
/3&il4.cb5.ba5.eb5.fa5!qd5!dk5!vj5$Zi1$2$xV$wO$_r1.bk5.Zv4(6(8/0&hl4.Ya5$Y6$2$xV$wO.Zv4(4.eb5.ba5\
.fa5!lc5!xl5(7/YA$tN$2.Zr2$hl1.mN!tk5$ak2!tl5.tm3(8/1$tN$2.Zr2$hl1.mN!tk5$ak2!tl5.kZ5(8/0$qu3.um3\
.lZ5!~v5!Xw5(4/1&ml4$X1$2$u1.ks5(3$X1$2$u1.xq5(3$X1$2$u1$a1$1$1$1.eY2._2.rs5(6(3$X1$2$u1.jt5(3.um\
3.lZ5.ss5$_K$E$1$1$1.R$a1$1$1$1.eY2._2.js5(6.xq5(6$E$1$1$1.R$a1$1$1$1.eY2._2.rs5(6.jt5(6#0(3!Yw5!\
zu5!wu5(B/cA&nl4#n1#g1#f1#Y1#m1.pp4!ga6(7/4&ll4.yw5._w5.lw5$a1$2$1$2$_C$2$1$mD$2$kD$2$_j1$2$dB(2(\
2(2(3.mN.rs5(6.lZ5.um3$X1$2$u1.ks5(3$X1$2$u1.xq5(3.Wn5!sx5!px5!aw5!ka6(D/6&gl4.oZ5.sm5$X1$2$u1.mm\
5(3.Yq3$a1$2$1$2$_C$2$1$mD$2$kD$2$_j1$2$dB(2(2(2(3.mN.pm5(6.gZ5.rZ5!en5!lo5!~l5!qa6(B/kC&ol4._g6.\
kf6.ig6#0!tg6!Wn6(6/4&fY1.l_4.X~4!qW5!gn6(4/g8&pl4.as6#Z1.jy2.Ws6#F!xu6(6/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PatchStraighten.0.OAI.NumberTheory.Transc\
endence.Tensor.Diagonal.Patch.Quad.drop._proof_1_12 1 gQ&fc5$X1$2$u1.Z5(3$X1$2$u1.e5(3$X1$2$u1#1(\
3$X1$2$u1.p5(3$X1$2$u1.u5(3(5/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PatchStraighten.0.OAI.NumberTheory.Transc\
endence.Tensor.Diagonal.Patch.Quad.drop._proof_1_8 1 oQ&~n5$X1$2$u1.Z5(3$X1$2$u1.e5(3$X1$2$u1#1(3\
$X1$2$u1.p5(3$X1$2$u1.u5(3(5/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PatchStraighten.0.OAI.NumberTheory.Transc\
endence.Tensor.Diagonal.Patch.Quad.potential_cast 2 s8&kj6$X1$2$u1.a2(3.d1.i1$X1$2$u1.d2(3.l1!k8!\
i7(7/1&jj6.G$X1$2$u1.a2(3$X1$2$u1.d2(3.d1.i1.l1$_E.F.e2!j3(3!s8(8/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseA.0.OAI.NumberTheory.Transcendence.T\
ensor.Diagonal.Bus.Small.fast 6 W7!p5/t9$_n1#5$f7._C.ZA.pF.rF!XG!sG(8/J&x_5.z9._C.Y8!uD!gH(5/tV!o\
m1/nC&y_5.jr1.jx1!qz1(3/oG&ly1.ng2.lg2.rh2!yj2!ak2(5/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseA.0.OAI.NumberTheory.Transcendence.T\
ensor.Diagonal.Bus.Small.link 5 YN&ek8.qI.xH.qJ.dE$le1#C%eV(2.iG$h_3!xI!aI!uM.XN(B/y3!aN/xM$_n1#E\
$f7.uZ1.XS.kl1.zK!~m1!vn1(8/e2!Zq1/Z1$_n1#E$f7.ha1.XS.Ym1.zK!cr1!vn1(8/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseA.0.OAI.NumberTheory.Transcendence.T\
ensor.Diagonal.Bus.Small.offset_bound 1 o6&kl4.Z5.l1.j1!m6!i5(5/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseA.0.OAI.NumberTheory.Transcendence.T\
ensor.Diagonal.Bus.Small.preamble 3 YO$ih5#9$f7.jI.~5._M%1%1!WO!WO(9/0$ih5#9$f7.hI.lI._M%1%2!WO!Y\
O(9/H&mx9._B.yB.pG.bC!bI!oO(6/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseA.0.OAI.NumberTheory.Transcendence.T\
ensor.Diagonal.Bus.Small.step_bound 1 i9&Yo1.i8._5!h9!r8(4/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseA.0.OAI.NumberTheory.Transcendence.T\
ensor.Diagonal.Bus.Small.test 1 lE&vs2.n3.a3.q3.a9!sA!jE(6/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseA.0.OAI.NumberTheory.Transcendence.T\
ensor.Diagonal.Bus.Small.tile_len 3 v4&eG/B$Y1.W2.i3!y4!a5(4/0&cT.e1._1.p1!t2!b5(5/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseA.0.OAI.NumberTheory.Transcendence.T\
ensor.Diagonal.Loom.exists_soup 1 _2&zE/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseA.0.OAI.NumberTheory.Transcendence.T\
ensor.Diagonal.Loom.fastA 8 lA&fl2.l8.q8(2/kA$opB#E#D#C#B#A#9(6/n1&eG/x8&gX8.kQ.aQ.eL!yS!gV(5/cG&\
hX8.gh1.XK.ch1!ml1(4/i3&zE/zB&lj6.dz1.Zz1.sY1!vz1!y_1(5/u5&g3/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseA.0.OAI.NumberTheory.Transcendence.T\
ensor.Diagonal.Loom.row_fast 1 kf1&fk8.jU.lU.bY1.~U.mV!if1(6/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseA.0.OAI.NumberTheory.Transcendence.T\
ensor.Diagonal.Loom.ticket_easy 2 y6$yc3.j5(1/Z4&~E.aA.XA.z9!x8!wA(5/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseA.0.OAI.NumberTheory.Transcendence.T\
ensor.Diagonal.Loom.tiny_fast 3 k4&eG/T$Y1.v1.b3!n4!h5(4/0&cT.W1.t1.h1!m2!i5(5/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseA.0.OAI.NumberTheory.Transcendence.T\
ensor.Diagonal.PhaseA.ask_easy 2 X8$oq9#8#0#2(3/j6$nq9#A#0#4#2(4/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseA.0.OAI.NumberTheory.Transcendence.T\
ensor.Diagonal.PhaseA.calls 1 zH&zE/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseA.0.OAI.NumberTheory.Transcendence.T\
ensor.Diagonal.PhaseA.host_slab 2 WU$xX2.fT.XT.ZT;vTE#1#0(6/H$rB$2.oL.uO.yL.yR.WM.Z5!bU(8/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseA.0.OAI.NumberTheory.Transcendence.T\
ensor.Diagonal.PhaseA.near 3 ~M$_b1$0$S._G(3/g2&uw4/B!mP/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseA.0.OAI.NumberTheory.Transcendence.T\
ensor.Diagonal.PhaseA.sum_host 1 mC$ry1$0.c1.f1.f2.w4$x2._B(7/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseABus.0.OAI.NumberTheory.Transcendenc\
e.Tensor.Diagonal.Bus.accepted_iff._simp_1_5 1 o2$p~5#5#4#3#2#1#0(6/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseABus.0.OAI.NumberTheory.Transcendenc\
e.Tensor.Diagonal.Scale.area_rev_neg 2 YL&yF.uJ.uG!xK(3/2&gl9.yI.pG.uG!nJ!ZL(5/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseABus.0.OAI.NumberTheory.Transcendenc\
e.Tensor.Diagonal.Scale.blocks 2 ~m1&qa2.yk1.jL!um1(3/4&nx9.fW1.Yb1.jL.fQ!xY1!Wn1!kk1(7/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseABus.0.OAI.NumberTheory.Transcendenc\
e.Tensor.Diagonal.Scale.blocks_aux 6 z6$ka4.2.v6#3#2(4/X7&lfA.nB.lB#1!sD(4/8$r3.n7!WE(2/d4&ct2.lB\
.mH!sD(3/S&nfA.pH.nB.lB.mH!WJ!mI(6/4&mfA.fF.iE.hF.mF.lE!sF!kJ(7/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseALoom.0.OAI.NumberTheory.Transcenden\
ce.Tensor.Diagonal.Loom.CutParams.sparsity_le._simp_1_3 1 g1$a~8#4#3#2#1#0(5/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseBOutput.0.OAI.NumberTheory.Transcend\
ence.Tensor.Diagonal.Recut.Stage.aggregate_charges._simp_1_5 1 o2$p~5#5#4#3#2#1#0(6/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseBOutput.0.OAI.NumberTheory.Transcend\
ence.Tensor.Diagonal.Recut.Stage.aggregate_charges.match_1_7 2 bl1#6/l8#8/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseBOutput.0.OAI.NumberTheory.Transcend\
ence.Tensor.Diagonal.Recut.Stage.ballot_emits 2 fL&ru8.bF.iB.YF._E$jm2!~F!cL(7/tU&zE/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseBOutput.0.OAI.NumberTheory.Transcend\
ence.Tensor.Diagonal.Recut.Stage.coord_fast 6 g5$hq9#2#1#0(3/tA&ox9.u6.e3.w6.v7.x7!~F!n8!aB!i9(9/\
1&oF.i2.u6.w6.g2.e3!q7!Z6!YG(8/i3&cv7.tG.fG$a1$1$1$1.y2.X3$tZ2#3$f_3$m1$1%0$q8%0(1(3$m1$1%0$q8%0(\
1(3.XT.tH(4(2(6.k7!jH!gI!lJ(7/b3&px9$le1#4%2(2$a1$1$1$1.y2.X3$tZ2#4$f_3$m1$1%0$q8%0(1(3$m1$1%0$q8\
%0(1(3.XT%2(4(2(6.yK.fH!mL!hL!sM(7/x3&qx9.~N.YP$a1$1$1$1.y2.X3$tZ2#5$f_3$m1$1%0$q8%0(1(3$m1$1%0$q\
8%0(1(3.XT.tO(4(2(6.oN.rN!cP!hP!mO!nQ(9/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseBOutput.0.OAI.NumberTheory.Transcend\
ence.Tensor.Diagonal.Recut.Stage.ext_emits 2 cX1$c6.eV.WV$vw1.zU.~U(2!bX1(4/XG$bp9.vd1.xK.tf1.ug1\
.xg1.gh1.Ym1.oe1!~m1.mg1(A/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseBOutput.0.OAI.NumberTheory.Transcend\
ence.Tensor.Diagonal.Recut.Stage.key_checks._simp_1_4 1 k1$zbB#4#3#2#1#0(5/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseBOutput.0.OAI.NumberTheory.Transcend\
ence.Tensor.Diagonal.Recut.Stage.key_job 4 cK$sp9.dA$2$XC.pO(4/v8#3#1(1/C&gE$qZ5$2$XC.rO(3.lE.fF!\
iT!sN(5/U$r3.~B#0(2/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseBOutput.0.OAI.NumberTheory.Transcend\
ence.Tensor.Diagonal.Recut.Stage.mix_fast 1 jM$c6.qG.kG$vw1.gG.jG(2!iM(4/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseBOutput.0.OAI.NumberTheory.Transcend\
ence.Tensor.Diagonal.Recut.Stage.once_emits 3 ~6&lj6.e4.a4.~2!Y5!z6(5/iA$_n1#8$f7.a7.r8.eG.gG!sG!\
gH(8/d1&mj6.zC$le1#8%WomU(2.l8.v3.uC!sE!~D!nI(8/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseBOutput.0.OAI.NumberTheory.Transcend\
ence.Tensor.Diagonal.Recut.Stage.query_card 2 l7&Ys7.F.w1.g2.d2!i7$tu7!X4(7/0&bg1.P.d2.g2.w1!h3!l\
7(6/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseBOutput.0.OAI.NumberTheory.Transcend\
ence.Tensor.Diagonal.Recut.Stage.roots_fiber 5 kD&yO.nC!cD(2/N&zO.lC.nC!bE!zD(4/2&yE._9.pA!jB!eE(\
4/k2&~O.sF.y9!iG(3/3&_O._9.y9.pA!vE!xG(5/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseBOutput.0.OAI.NumberTheory.Transcend\
ence.Tensor.Diagonal.Recut.Stage.short 1 d3&eG/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseBOutput.0.OAI.NumberTheory.Transcend\
ence.Tensor.Diagonal.Recut.Stage.small_card 1 q8&z_5.a5.e4.v4._1.c2!y5!~4!v3!m8(9/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseBOutput.0.OAI.NumberTheory.Transcend\
ence.Tensor.Diagonal.Recut.Stage.tax_emits 1 gO&lj6.gM.bM.e4!_M!eO(5/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseBOutput.0.OAI.NumberTheory.Transcend\
ence.Tensor.Diagonal.Recut.Stage.tile_card 1 pH&gk8.K.m3._5.r9.r1!r4!dA!q8!mH(9/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseBProfile.0.OAI.NumberTheory.Transcen\
dence.Tensor.Diagonal.Recut.Sparse.Sorted.index._proof_3 1 eD&vw4.j4.b4!h5!dD(4/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseBProfile.0.OAI.NumberTheory.Transcen\
dence.Tensor.Diagonal.Recut.Starter.card_le 2 y4&zE/A&Wo5.z2.a3.d2.W3#0!s3!c5(7/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseBProfile.0.OAI.NumberTheory.Transcen\
dence.Tensor.Diagonal.Recut.Starter.valid_iff.match_1_7 1 wH#6/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseBRows.0.OAI.NumberTheory.Transcenden\
ce.Tensor.Diagonal.Recut.Stage.decode._simp_1_1 1 k1$XpB#1#0(2/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseBRows.0.OAI.NumberTheory.Transcenden\
ce.Tensor.Diagonal.Recut.Stage.token_jobs 3 Yu1$r3.cp1#0(2/j2$r3.fv1#1(2/a6$r3.az1#0(2/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseBRows.0.OAI.NumberTheory.Transcenden\
ce.Tensor.Diagonal.Recut.Stage.tokens_iff._simp_1_1 1 n1$da7#7#6#5#4#3#2#1#0(8/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseBRows.0.OAI.NumberTheory.Transcenden\
ce.Tensor.Diagonal.Recut.Starter.codec_fast 1 vG&su8.m3.T.t1.Z2.a3.r7!n9!tG(8/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseBRows.0.OAI.NumberTheory.Transcenden\
ce.Tensor.Diagonal.Recut.Starter.emissions_guessed 1 wT&fa9.xI.tI.oJ.mO.gJ!pP!tT(7/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseBRows.0.OAI.NumberTheory.Transcenden\
ce.Tensor.Diagonal.Recut.Starter.emissions_summary 1 ~C&hl9.y8.l2.r8.i2!zC!y9(6/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseBRows.0.OAI.NumberTheory.Transcenden\
ce.Tensor.Diagonal.Recut.Starter.slots_card 1 g2&ws2.W1.I.F!f2!Z2(5/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseBRows.0.OAI.NumberTheory.Transcenden\
ce.Tensor.Diagonal.Recut.Starter.test_ordered 1 fN&lY3.e1.c1.aE.oC.p2!zD!cN!pF(8/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseBRows.0.OAI.NumberTheory.Transcenden\
ce.Tensor.Diagonal.Recut.Starter.test_pure 1 cI&s~3.W5._4.b6.dE._5.p6.hE!_F!vG(9/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseBRows.0.OAI.NumberTheory.Transcenden\
ce.Tensor.Diagonal.Recut.Starter.test_sorted 1 Z6$~h5#3#1(2/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseBRows.0.OAI.NumberTheory.Transcenden\
ce.Tensor.Diagonal.Recut.Starter.wt_bound 3 bD&hc5.eB.gB!aD.~C(4/2&gc5.z8.eB.gB!sA!dD(5/x4&hG$Y6$\
2$xV$wO.eH(4.xF!sH!_G(4/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseBRows.0.OAI.NumberTheory.Transcenden\
ce.Tensor.Diagonal.Recut.Starter.wt_easy 1 qX1&Xo5.gN.h8.n8.~7.d9.w1.k9!wP!aP!mX1(A/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseBRows.0.OAI.NumberTheory.Transcenden\
ce.Tensor.Diagonal.Recut.Starter.wt_easy._simp_1_2 1 X1$vpB#1#0(2/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.0.OAI.NumberTheory.Transcendence.Te\
nsor.Diagonal.Scale.exists_large._proof_1_1 1 tC$j8$m1$1%0$q8%0(1(3&xx6#1#0(2(2/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.0.OAI.NumberTheory.Transcendence.Te\
nsor.Diagonal.Scale.exists_large._proof_1_2 1 ZN$j8.tH&Zf7#5#4.ZC#2#1#0(6(2/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SeparatorConstruction.0.OAI.NumberTheory.\
Transcendence.Tensor.Diagonal.Separator.Round.card._proof_1_2 1 n6&__5#0(1/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SeparatorConstruction.0.OAI.NumberTheory.\
Transcendence.Tensor.Diagonal.Separator.Round.card._proof_1_3 1 h5&iX8#0(1/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SeparatorConstruction.0.OAI.NumberTheory.\
Transcendence.Tensor.Diagonal.Separator.Round.solved.match_1_2 1 oJ#6/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SeparatorMeso.0.OAI.NumberTheory.Transcen\
dence.Tensor.Diagonal.Graded.Access.fst 1 d3&ic5.l2.o1.~1#4!x2!b3(6/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SeparatorMeso.0.OAI.NumberTheory.Transcen\
dence.Tensor.Diagonal.Graded.Access.prod 1 c4&Zs7.g2.l2.o2#6#7!j3!a4!z3(8/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SeparatorMeso.0.OAI.NumberTheory.Transcen\
dence.Tensor.Diagonal.Graded.Access.snd 1 d3&WP.l2._1.o1#4!x2!b3(6/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SeparatorMeso.0.OAI.NumberTheory.Transcen\
dence.Tensor.Diagonal.Graded.Access.val 2 y4&eG/R$x1.Z3.k3!~4!t5(4/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SeparatorMeso.0.OAI.NumberTheory.Transcen\
dence.Tensor.Diagonal.Graded.Amount.add 2 Z7&~_5.e2._2.b1.Z1!x3!W7!q6(7/X2&zE/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SeparatorMeso.0.OAI.NumberTheory.Transcen\
dence.Tensor.Diagonal.Graded.Amount.ite 2 x5&cT.w2.v2.t3!x4!w5(5/Z1&cT.w2.t2.t3!i6!_6(5/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SeparatorMeso.0.OAI.NumberTheory.Transcen\
dence.Tensor.Diagonal.Graded.Amount.mono 1 d3&zE/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SeparatorMeso.0.OAI.NumberTheory.Transcen\
dence.Tensor.Diagonal.Graded.Amount.scale 3 a4&Zw1#2.u1.u2.w2.e2!Z4.m3(7/x1&aw1#6#5(2/v1&zE/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SeparatorMeso.0.OAI.NumberTheory.Transcen\
dence.Tensor.Diagonal.Graded.branch_cost 1 Z1&ql4#2#0#1(3/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SeparatorMeso.0.OAI.NumberTheory.Transcen\
dence.Tensor.Diagonal.Separator.Fast.hit 1 jF&s_4/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SeparatorMeso.0.OAI.NumberTheory.Transcen\
dence.Tensor.Diagonal.Separator.Fast.load 1 g4&ofA#5.W3#0(3/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SeparatorMeso.0.OAI.NumberTheory.Transcen\
dence.Tensor.Diagonal.Separator.Fast.meso 2 Ya1&he2#C.wY1#5(3/Z1&eG/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SeparatorMeso.0.OAI.NumberTheory.Transcen\
dence.Tensor.Diagonal.Separator.Fast.parentTest 3 Z8&z6/m8&s_4/_n1&igA.p9.ek1.gl1.il1.hr1!Wt1!yt1\
!nY2(8/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SeparatorMeso.0.OAI.NumberTheory.Transcen\
dence.Tensor.Diagonal.Separator.Fast.recognize 5 r6&eG/Z3&t~3#5.p2#2(3/X2&u~3#7.vA#4(3/ZQ&w~3.gL.\
YT#C.cG.zS$o_3!hZ1!za1(8/p8&v~3.gL.wS.zS#C.YT.cG.oW1$o_3!XZ1!~b1!nk1(B/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SeparatorMeso.0.OAI.NumberTheory.Transcen\
dence.Tensor.Diagonal.Separator.Fast.roundTest 2 yp1$Zc4/hO&Yo5.dm1.xx1.WZ1.nt1.Wy1.lY2$o_3!eb2!p\
a2!ci2(A/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SeparatorMeso.0.OAI.NumberTheory.Transcen\
dence.Tensor.Diagonal.Separator.Fast.sumTest 2 uF&s_4/sj1&mgA.yb1.ke1.dg1.gg1.kg1.nl1!mn1!jz1(8/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SeparatorMeso.0.OAI.NumberTheory.Transcen\
dence.Tensor.Diagonal.Separator.Fast.test 1 sk1&af7.fY1.uS.wS#9.Xd1!se1!qk1(7/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SeparatorProgress.0.OAI.NumberTheory.Tran\
scendence.Tensor.Diagonal.Separator.Step.centers._simp_1_3 1 k1$aqB#4#3#2#1#0(5/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SeparatorProgress.0.OAI.NumberTheory.Tran\
scendence.Tensor.Diagonal.Separator.decay 16 Y8&bw1.e3.a3!r4(3/n1&cw1#6.o4#0(3/v7$_c3.iG#9.hD#1(4\
/2&ew1.sF.kC.mB.kB!bG!lH(6/b7&fw1.kB#9#0(3/v1&dP.vO.lI!hQ(3/8&dw1.aA.ZC.eA.YB.XD!wC!yB!wD!sQ(9/e4\
&gw1.hS(1/h1&hw1.xV.vV#0(3/v3&iw1.aZ1.pW1#4.vW1#1!pZ1!ca1(7/z3&jw1.Wc1(1/D$ry2.dc1#8.Zc1(3/~1$pa9\
.dc1#8(2/~4&lw1#2#9#0(3/~1&mw1.vl1.yl1#0(3/A&kw1.gh1.kk1.Yh1.~g1.yg1!yn1!tn1.Zi1(8/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SeparatorProgress.0.OAI.NumberTheory.Tran\
scendence.Tensor.Diagonal.Separator.degree_coarsen._simp_1_3 1 k1$Xc4#4#3#2#1#0(5/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SeparatorProgress.0.OAI.NumberTheory.Tran\
scendence.Tensor.Diagonal.Separator.layer 3 nC&t2.d8.z4!hC(3/1&o2.j7.Z7.z4!W8!oC(5/4&jc5.x2.e5.W2\
.W1!_5!s4!sC(7/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SeparatorProgress.0.OAI.NumberTheory.Tran\
scendence.Tensor.Diagonal.Separator.progress_aux 5 a6&yx6#8#A#5#4#1(5/w2&zx6#8#7#3(3/Y1&_x6#C#A#9\
#5(4/c2&~x6#D#B#A#8#7#9#0#2#1(9/X6&Wy6#F#A#9#B#E#1#0(7/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SocketCharge.0.OAI.NumberTheory.Transcend\
ence.Tensor.Diagonal.sum_zero_of_flip 1 y9&rx9.t8!x9(2/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Soup.0.OAI.NumberTheory.Transcendence.Ten\
sor.Diagonal.Host.val_eq_one_add._simp_1_3 1 x1$aX8#3#2#1#0(4/
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SoupFast.0.OAI.NumberTheory.Transcendence\
.Tensor.Diagonal.Bit.sumElim._proof_1_1 1 Z5$~2$~2$tB$aa1#1#0(2$aa1#1#0(2$R$F$y1$dk1#2#1#0(3$f7(3\
(1^(2$uuA$aa1#2#1(2$aa1#2#1(2$R$F$y1$dk1#3#2#0(3$f7(3(1^$tB$aa1#2#1(2$aa1#2#1(2$R$F$y1$dk1#3#2#0(\
3$f7(3(1^(2$F$y1$_i3#3#2$B$aa1#3#2(2$aa1#3#2(2$R$F$y1$dk1#4#3#0(3$f7(3(1^#0(3(3$f7(3^#0$aa1#2#1(2\
$R$F$y1$dk1#3#2#0(3$f7(3(1$wvA#4#3$aa1#4#3(2$R$F$y1$dk1#5#4#0(3$f7(3(1$F$y1$_i3#6#5$B$aa1#6#5(2$a\
a1#6#5(2$R$F$y1$dk1#7#6#0(3$f7(3(1^$yi3$aa1#6#5(2$aa1#6#5(2$R$F$y1$dk1#7#6#0(3$f7(3(1^#1#0(4(3(3$\
f7(3|^#1#4$R$F$y1$dk1#5#4$fd1#5#4#0(3(3$f7(3(1$dL$F$y1$_i3#6#5$B$aa1#6#5(2$aa1#6#5(2$R$F$y1$dk1#7\
#6#0(3$f7(3(1^$yi3$aa1#6#5(2$aa1#6#5(2$R$F$y1$dk1#7#6#0(3$f7(3(1^$fd1#6#5#1(3#0(4(3(3$f7(3#0$eW2$\
y1$dk1#6#5$fd1#6#5#1(3(3(2(1(2^^#3$R$F$y1$dk1#5#4$YZ1#5#4#0(3(3$f7(3(1$_6$y1$_i3#6#5$B$aa1#6#5(2$\
aa1#6#5(2$R$F$y1$dk1#7#6#0(3$f7(3(1^$yi3$aa1#6#5(2$aa1#6#5(2$R$F$y1$dk1#7#6#0(3$f7(3(1^$YZ1#6#5#1\
(3#0(4(3(3(2^^#0(7^^(5^^^/
_private.OAI.NumberTheory.Transcendence.Tensor.Flat.Geometry.0.OAI.NumberTheory.Transcendence.Ten\
sor.Flat.Cap.projection._proof_1_2 1 gC&bf7.j3.n3.t3.v3.~3.Z4(6/
_private.OAI.NumberTheory.Transcendence.Tensor.Flat.Upgrade.0.OAI.NumberTheory.Transcendence.Tens\
or.Flat.Cap.Pays.insert_le._proof_1_2 1 lG&XP.w1.c2.g2.o2.f4#0.p4.n5(8/
_private.OAI.NumberTheory.Transcendence.Tensor.Flat.Upgrade.0.OAI.NumberTheory.Transcendence.Tens\
or.Flat.Cap.Pays.lower._proof_1_1 1 eP&lg1.w1#1.f2.j2.q4.s4#2$mI.p3.r3.m4.y5$mI$D.2$ZJ$D$D$D$v8,e\
3I,o3I,g4I#1#0(5^^(2#0#4(5(5(1$lM$mI.p3.r3.m4.y5$mI$D.2$ZJ$D$D$D$v8,e3I,o3I,g4I#1#0(5^^(2#0#4(5(5\
(1.d8.ZD(A/
_private.OAI.NumberTheory.Transcendence.Tensor.Flat.Upgrade.0.OAI.NumberTheory.Transcendence.Tens\
or.Flat.Cap.cyclic 6 li1&jk8#G#F#E._T.xg1._g1.cg1(7/l5$rE.zB.oj1.em1#4.gm1#3$ha4#B#A#4(3$ha4#B#A#\
3(3(8/C$rE.zB.oj1.ml1.sj1.ol1#2!Wo1$ha4#B#A#2(3(8/C$rB#E.vi1.wj1.yi1.zj1.rD.aE!mo1(8/y1&ik8#G#F#E\
.Xp1.sp1.cg1.xg1._g1._T!Wq1.lq1(B/B&hk8#E#D#C.dj1.~i1.ak1$w1.fE#E.kE.pE.fE$E#F#F#F,yTH$E#F#F#F,yT\
H$E#F#F#F,yTH#7#0(1$a1#F$1#F,YY1H#A#0(1,el1H(6(6$a1#F$1#F,YY1H#A#0(1,gl1H(6(6$a1#F$1#F,YY1H#A#0(1\
,kW1H(6(6^(5.ab1#0!vq1!oi1!vo1(C/
_private.OAI.NumberTheory.Transcendence.Tensor.Flat.Upgrade.0.OAI.NumberTheory.Transcendence.Tens\
or.Flat.Cap.cyclic._proof_1_1 1 qO$j8.yE&tu8.v4#7.p4.s4#1#0#3#2(8(2/
_private.OAI.NumberTheory.Transcendence.Tensor.Flat.Upgrade.0.OAI.NumberTheory.Transcendence.Tens\
or.Flat.Cap.decompose 16 jy2$p4.rx2#0(2/G$rB#L.oq2.it2.rq2.pt2.rj2._j2!py2(8/z4$Wi1.~_2.WW3$x8.~_\
2$km1.~n1.eo1#0(3(2(3/8$rB#L.x~2.it2.dW3.pt2.ku2.ru2!_X3(8/L$p4._s2#0(2/1&ha9#L#K#J.cs2.gW3.su2.a\
t2!pW3!bY3!yY3(A/F&ga9#L#K#J.uq2.su2.cs2.at2!_y2!zY3(9/X1$q6.bw2$Zc2.~v2.aw2#0(3(2/E&ja9#L#K#J.at\
2.cs2.su2!za3(7/A&ia9#L#K#J.uq2.cs2.at2.su2!na3!_a3(9/uA#C.g~2.j~2.n~2(3/cA$ry1#L.hk2.kk2.vk2.xk2\
.ck2.zt3(7/nD&na9#P#O#N$nE.dY2#P._X4.yd2.dY2$E#Q#Q#Q,ua4H#K#4#0(1$nB,gf2H,if2H#8#0(4(2#I#4#0(1$nB\
,gf2H,if2H#7#0(4(2(6^(5.xa4._a4.zY4.Yb4.WZ4.ZZ4.dZ4!qd4!id4(D/e4&ma9#P#O#N.zY4.WZ4.ZZ4.dZ4.nZ4.xZ\
4.ba4!xd4(B/C&la9#L#K#J.Yh3.kt3.en3.ie3.Yr3.cs2.sn3.at2!fw3!_r3!hi4!bm3!xp3!vf3(H/0&ka9#L#K#J.uq2\
.cs2.at2.Yh3#0!ni4(9/
_private.OAI.NumberTheory.Transcendence.Tensor.Flat.Upgrade.0.OAI.NumberTheory.Transcendence.Tens\
or.Flat.Cap.decompose._proof_1_3 1 XN&il9#E#D.k7.r7.z7.u8.y8.X9(8/
_private.OAI.NumberTheory.Transcendence.Tensor.Flat.Upgrade.0.OAI.NumberTheory.Transcendence.Tens\
or.Flat.Cap.label_pow 6 Y3$a_1.d3$pe1.c3,s2F$qL#0(1.u4.c3#5^(5#1(3/W2$a_1#6#5#2(3/uE$rB#9.mG.wB.t\
G.pC.yC.ZD!qI(8/W9$rB#A.WP.xD.YP.lE.cJ.vJ!tR(8/p2$rB#9.mM.yD.dN.nE.fF.mF!qU(8/iE$k2.vh1$F$0.zf1.t\
h1(3$Ya4$0.zf1.th1(3$x6$0$E$0$0$0.dY1$E$0$0$0.dY1.xf1.mY1(6.mZ1(6$E$0$0$0.dY1.xf1.~c1(6$WXA.xf1.m\
Y1.mZ1(3(4(4/
_private.OAI.NumberTheory.Transcendence.Tensor.Flat.Upgrade.0.OAI.NumberTheory.Transcendence.Tens\
or.Flat.Cap.price_val 2 p2.d6/dF$sA#7#6(2/
_private.OAI.NumberTheory.Transcendence.Tensor.Flat.Upgrade.0.OAI.NumberTheory.Transcendence.Tens\
or.Flat.Cap.push_le 1 yJ$uX1#J,hJF.ZH.bH._G(5/
_private.OAI.NumberTheory.Transcendence.Tensor.Layout.Restrictions.0.OAI.NumberTheory.Transcenden\
ce.Tensor.Layout.At.pure._proof_1_2 1 uE$~2$~2$~2$om2#2#1(2#2#2|$dm4#2(1#5$s_3#6#5#4#3#0#2(6#7#7#\
8$gL#A#9#7#2#1#0(6$_i2$F#B#3#5(3$bI$F#B#3#5(3(1$F#A$u5#A$F#C#4#6(3$s4$F#C#4#6(3(1#8#3(1$m1#A%1$uA\
#A$wE#A$aC#A$jE#A$bK#A#7(2(2(2(2(2(3(5$u5#A$F#C#4#6(3$s4$F#C#4#6(3(1#8#2(1$m1#A%1$uA#A$wE#A$aC#A$\
jE#A$bK#A#7(2(2(2(2(2(3(5(3^$s4$F#B#3#5(3(1$R$F#B#3#5(3(1$k2$F#A$u5#A$F#C#4#6(3$s4$F#C#4#6(3(1#8#\
3(1$m1#A%1$uA#A$wE#A$aC#A$jE#A$bK#A#7(2(2(2(2(2(3(5$u5#A$F#C#4#6(3$s4$F#C#4#6(3(1#8#2(1$m1#A%1$uA\
#A$wE#A$aC#A$jE#A$bK#A#7(2(2(2(2(2(3(5(3$F#A$m1#A%1$uA#A$wE#A$aC#A$jE#A$bK#A#7(2(2(2(2(2(3$m1#A%1\
$uA#A$wE#A$aC#A$jE#A$bK#A#7(2(2(2(2(2(3(3$a5$F$S$F#A$u5#A$F#C#4#6(3$s4$F#C#4#6(3(1#8#3(1$m1#A%1$u\
A#A$wE#A$aC#A$jE#A$bK#A#7(2(2(2(2(2(3(5$u5#A$F#C#4#6(3$s4$F#C#4#6(3(1#8#2(1$m1#A%1$uA#A$wE#A$aC#A\
$jE#A$bK#A#7(2(2(2(2(2(3(5(3$F#A$m1#A%1$uA#A$wE#A$aC#A$jE#A$bK#A#7(2(2(2(2(2(3$m1#A%1$uA#A$wE#A$a\
C#A$jE#A$bK#A#7(2(2(2(2(2(3(3(3$pM#A$S$F#A$u5#A$F#C#4#6(3$s4$F#C#4#6(3(1#8#3(1$m1#A%1$uA#A$wE#A$a\
C#A$jE#A$bK#A#7(2(2(2(2(2(3(5(2$F#A$m1#A%1$uA#A$wE#A$aC#A$jE#A$bK#A#7(2(2(2(2(2(3(2$u5#A$F#C#4#6(\
3$s4$F#C#4#6(3(1#8#2(1$m1#A%1$uA#A$wE#A$aC#A$jE#A$bK#A#7(2(2(2(2(2(3(5$m1#A%1$uA#A$wE#A$aC#A$jE#A\
$bK#A#7(2(2(2(2(2(3$w5#A#A$S|$u5#A$F#C#4#6(3$s4$F#C#4#6(3(1#8#3(1$m1#A%1$uA#A$wE#A$aC#A$jE#A$bK#A\
#7(2(2(2(2(2(3(5$m1#A%1$uA#A$wE#A$aC#A$jE#A$bK#A#7(2(2(2(2(2(3$F#A(1$uQ$F#C#4#6(3$s4$F#C#4#6(3(1#\
0#A#8#3(1$m1#A%1$uA#A$wE#A$aC#A$jE#A$bK#A#7(2(2(2(2(2(3(6(6$uQ$F#C#4#6(3$s4$F#C#4#6(3(1#0#A#8#2(1\
$m1#A%1$uA#A$wE#A$aC#A$jE#A$bK#A#7(2(2(2(2(2(3(6(8(2$_6#A$m1#A%1$uA#A$wE#A$aC#A$jE#A$bK#A#7(2(2(2\
(2(2(3(2(4^$F#B#3#5(3$k2$F#A$u5#A$F#C#4#6(3$s4$F#C#4#6(3(1#8#3(1$m1#A%1$uA#A$wE#A$aC#A$jE#A$bK#A#\
7(2(2(2(2(2(3(5$u5#A$F#C#4#6(3$s4$F#C#4#6(3(1#8#2(1$m1#A%1$uA#A$wE#A$aC#A$jE#A$bK#A#7(2(2(2(2(2(3\
(5(3$F#A#8#3(1#8#2(1(3$a5$F$S$F#A$u5#A$F#C#4#6(3$s4$F#C#4#6(3(1#8#3(1$m1#A%1$uA#A$wE#A$aC#A$jE#A$\
bK#A#7(2(2(2(2(2(3(5$u5#A$F#C#4#6(3$s4$F#C#4#6(3(1#8#2(1$m1#A%1$uA#A$wE#A$aC#A$jE#A$bK#A#7(2(2(2(\
2(2(3(5(3$F#A#8#3(1#8#2(1(3(3$pM#A$S$F#A$u5#A$F#C#4#6(3$s4$F#C#4#6(3(1#8#3(1$m1#A%1$uA#A$wE#A$aC#\
A$jE#A$bK#A#7(2(2(2(2(2(3(5(2$F#A#8#3(1(2$u5#A$F#C#4#6(3$s4$F#C#4#6(3(1#8#2(1$m1#A%1$uA#A$wE#A$aC\
#A$jE#A$bK#A#7(2(2(2(2(2(3(5#8#2(1$w5#A#A$S|$u5#A$F#C#4#6(3$s4$F#C#4#6(3(1#8#3(1$m1#A%1$uA#A$wE#A\
$aC#A$jE#A$bK#A#7(2(2(2(2(2(3(5#8#3(1$F#A(1$da1$F#C#4#6(3$s4$F#C#4#6(3(1#0#A#8#3(1$m1#A%1$uA#A$wE\
#A$aC#A$jE#A$bK#A#7(2(2(2(2(2(3(6(6$da1$F#C#4#6(3$s4$F#C#4#6(3(1#0#A#8#2(1$m1#A%1$uA#A$wE#A$aC#A$\
jE#A$bK#A#7(2(2(2(2(2(3(6(8(2$XW1#C#4#C$s_3#D#C#B#A#0#9(6$F#C#A#5(1#A#4(1(3|^$s_3#C#B#A#9#4#8(6#0\
#4#3#2(3^#6#0#5(7(4^(5^^^^^^^^^^^^/
_private.OAI.NumberTheory.Transcendence.Tensor.Layout.Restrictions.0.OAI.NumberTheory.Transcenden\
ce.Tensor.Layout.Local.rel_iff._proof_1_1 1 u8$~2$~2$~2$om2#2#1(2#2#2|$iw7#3#2#0(3#5#5#6#7$gL#9#8\
#6#3#0#2(6$F#8#6#1(1#6#2(1(3$yk1#A#2#A$F#B#3#0(3$gL#D#C#A#7#6#1(6^^$br9#B#A#8#5#2#4#1(7#3#6#2#3#0\
(3(6^^^^^^^^^^^^/
_private.OAI.NumberTheory.Transcendence.Tensor.Layout.Restrictions.0.OAI.NumberTheory.Transcenden\
ce.Tensor.Layout.pure_eq._proof_1_1 1 l4;Y4F/
_private.OAI.NumberTheory.Transcendence.Tensor.Layout.Restrictions.0.OAI.NumberTheory.Transcenden\
ce.Tensor.Layout.sum_shared_kernel._simp_1_2 1 X2$qb2#5#4#3#2#1#0(6/
_private.OAI.NumberTheory.Transcendence.Tensor.Layout.Restrictions.0.OAI.NumberTheory.Transcenden\
ce.Tensor.Layout.supp_map._proof_1_5 1 kU$~2$~2$~2$om2#2#0(2#3#3|#3$cB$bC#3#3$bC#4#4$bC#7#7$sR$F#\
7#4#0(1#3(3$F#7#4#0(1#3(3$R$gL#9#7#6#1#3#2(6(1^(2^(2^(2^(2$bC#5#5$Q$bC#4#4$bC#5#5$R$gL#8#6#5#2#1#\
0(6(1^(2^(2$F#5#2#0(1#1(3(2^(2$bC#3#3$bC#4#4$bC#7#7$sR$F#7#4#0(1#3(3$F#7#4#0(1#3(3$R$gL#9#7#6#1#3\
#2(6(1^(2^(2^(2^(2$lu1#4#4$bC#5#5$bC#8#8$sR$F#8#5#0(1#4(3$F#8#5#0(1#4(3$R$gL#A#8#7#1#3#2(6(1^(2^(\
2^(2^$bC#4#4$bC#5#5$bC#8#8$sR$F#8#5#0(1#4(3$F#8#5#0(1#4(3$R$gL#A#8#7#1#3#2(6(1^(2^(2^(2^(2$bC#7#7\
$Q$bC#6#6$bC#7#7$R$gL#A#8#7#2#1#0(6(1^(2^(2$F#7#4#0(1#3(3(2^(2^#0#4$bC#5#5$bC#8#8$sR$F#8#5#0(1#4(\
3$F#8#5#0(1#4(3$R$gL#A#8#7#1#3#2(6(1^(2^(2^(2$lu1#6#6$bC#9#9$sR$F#9#6#0(1#5(3$F#9#6#0(1#5(3$R$gL#\
B#9#8#1#4#2(6(1^(2^(2^$bC#6#6$bC#9#9$sR$F#9#6#0(1#5(3$F#9#6#0(1#5(3$R$gL#B#9#8#1#4#2(6(1^(2^(2^(2\
$bC#9#9$Q$bC#8#8$bC#9#9$R$gL#C#A#9#2#1#0(6(1^(2^(2$F#9#6#0(1#5(3(2^(2^#0#6$bC#9#9$sR$F#9#6#0(1#5(\
3$F#9#6#0(1#5(3$R$gL#B#9#8#1#4#2(6(1^(2^(2$lu1#A#A$sR$F#A#7#0(1#6(3$F#A#7#0(1#6(3$R$gL#C#A#9#1#5#\
3(6(1^(2^$bC#A#A$sR$F#A#7#0(1#6(3$F#A#7#0(1#6(3$R$gL#C#A#9#1#5#3(6(1^(2^(2$bC#B#B$Q$bC#A#A$bC#B#B\
$R$gL#E#C#B#2#1#0(6(1^(2^(2$F#B#8#0(1#7(3(2^(2^#0#A$sR$F#A#7#0(1#6(3$F#A#7#0(1#6(3$R$gL#C#A#9#1#5\
#3(6(1^(2$ef7$F#B#8#1(1#7(3$F#B#8#1(1#7(3$R$gL#D#B#A#2#6#4(6(1^$sR$F#B#8#1(1#7(3$F#B#8#1(1#7(3$R$\
gL#D#B#A#2#6#4(6(1^(2$bC#D#D$Q$bC#C#C$bC#D#D$R$gL#G#E#D#2#1#0(6(1^(2^(2$F#D#A#0(1#9(3(2^(2^#0$F#B\
#8#1(1#7(3$R$gL#D#B#A#2#6#4(6(1$hp1#E#E$Q$bC#D#D$bC#E#E$R$gL#H#F#E#2#1#0(6(1^(2^(2$F#E#B#0(1#A(3(\
2^#3$Y7$bC#C#C$bC#D#D$R$gL#G#E#D#5#1#0(6(1^(2^(2$F#D#A#3(1#9(3$hp1#C#C$bC#D#D$R$gL#G#E#D#5#1#0(6(\
1^(2^#7$hp1#C#C$R$gL#F#D#C#4#8#0(6(1^#5#0(4(4#1(4(4^^(5^^(5^^(5^^(5^$bC#5#5$Q$bC#4#4$bC#5#5$R$gL#\
8#6#5#2#1#0(6(1^(2^(2$F#5#2#0(1#1(3(2^(2$lu1#6#6$Q$bC#5#5$bC#6#6$R$gL#9#7#6#2#1#0(6(1^(2^(2$F#6#3\
#0(1#2(3(2^$bC#6#6$Q$bC#5#5$bC#6#6$R$gL#9#7#6#2#1#0(6(1^(2^(2$F#6#3#0(1#2(3(2^(2$bC#5#5$bC#6#6$bC\
#9#9$sR$F#9#6#0(1#5(3$F#9#6#0(1#5(3$R$gL#B#9#8#1#3#2(6(1^(2^(2^(2^(2^#0#6$Q$bC#5#5$bC#6#6$R$gL#9#\
7#6#2#1#0(6(1^(2^(2$F#6#3#0(1#2(3(2$fM$bC#6#6$bC#7#7$R$gL#A#8#7#3#1#0(6(1^(2^(2$F#7#4#1(1#3(3$Q$b\
C#6#6$bC#7#7$R$gL#A#8#7#3#1#0(6(1^(2^(2$F#7#4#1(1#3(3(2$bC#7#7$bC#8#8$bC#B#B$sR$F#B#8#0(1#7(3$F#B\
#8#0(1#7(3$R$gL#D#B#A#1#3#2(6(1^(2^(2^(2^(2^#0$bC#6#6$bC#7#7$R$gL#A#8#7#3#1#0(6(1^(2^(2$F#8#5#2(1\
#4(3$lu1#8#8$bC#9#9$R$gL#C#A#9#5#1#0(6(1^(2^$bC#8#8$bC#9#9$R$gL#C#A#9#5#1#0(6(1^(2^(2$bC#9#9$bC#A\
#A$bC#D#D$sR$F#D#A#0(1#9(3$F#D#A#0(1#9(3$R$gL#F#D#C#1#3#2(6(1^(2^(2^(2^(2^#1#8$bC#9#9$R$gL#C#A#9#\
5#1#0(6(1^(2$lu1#A#A$R$gL#D#B#A#6#2#0(6(1^$bC#A#A$R$gL#D#B#A#6#2#0(6(1^(2$bC#B#B$bC#C#C$bC#F#F$sR\
$F#F#C#0(1#B(3$F#F#C#0(1#B(3$R$gL#H#F#E#1#3#2(6(1^(2^(2^(2^(2^#0#A$R$gL#D#B#A#6#2#0(6(1$hp1#C#C$b\
C#D#D$bC#G#G$sR$F#G#D#0(1#C(3$F#G#D#0(1#C(3$R$gL#I#G#F#1#3#2(6(1^(2^(2^(2^#3$hp1#C#C$bC#F#F$sR$F#\
F#C#0(1#B(3$F#F#C#0(1#B(3$R$gL#H#F#E#1#6#2(6(1^(2^(2^#1$hp1#E#E$sR$F#E#B#0(1#A(3$F#E#B#0(1#A(3$R$\
gL#G#E#D#1#5#3(6(1^(2^#7$zr3$F#D#A#7(1#9(3$F#D#A#7(1#9(3$R$gL#F#D#C#8#4#2(6(1^#4#0(4(4(4(4^^(5^^(\
5^^(5^^(5^(4^^^^^^/
_private.OAI.NumberTheory.Transcendence.Tensor.Layout.Restrictions.0.OAI.NumberTheory.Transcenden\
ce.Tensor.Layout.supp_map._simp_1_4 1 u1$yo2#4#3#2#1#0(5/
_private.OAI.NumberTheory.Transcendence.Tensor.Price.Width.0.OAI.NumberTheory.Transcendence.Tenso\
r.Flat.Cap.Code.bits_group._proof_1_1 1 yE$j8.e5&kk8#1#0(2(2/
_private.OAI.NumberTheory.Transcendence.Tensor.Price.Width.0.OAI.NumberTheory.Transcendence.Tenso\
r.Flat.Cap.Code.bits_group._proof_1_2 1 mF$j8.k5&uu8#2#1#0(3(2/
_private.OAI.NumberTheory.Transcendence.Tensor.Price.Width.0.OAI.NumberTheory.Transcendence.Tenso\
r.Flat.Cap.Code.diag._proof_1_10 1 xT$1$1$yl1#1#0(2$yl1#2#1(2$v6#3(1$R$Q$~1$2,Z1L$w2$2,s1L$X1$2$u\
1#3(3(3$d1$2$2$2,c2L$X1$2$u1$y6#3#1#0(1(2(3$X1$2$u1$y6#3#2#0(1(2(3(6(4$~1$2,Z1L$d1$2$2$2,c2L$X1$2\
$u1$y6#3#1#0(1(2(3$X1$2$u1$y6#3#2#0(1(2(3(6$X1$2$u1#3(3(4(2(1$k6$R$~1$2,Z1M$w2$2,s1M$X1$2$u1#4(3(\
3$d1$2$2$2,c2M$X1$2$u1$y6#4#2#1(1(2(3$X1$2$u1$y6#4#3#1(1(2(3(6(4(1$R$~1$2,Z1M$d1$2$2$2,c2M$X1$2$u\
1$y6#4#2#1(1(2(3$X1$2$u1$y6#4#3#1(1(2(3(6$X1$2$u1#4(3(4(1$s5$_h3$~1$2,Z1M$w2$2,s1M$X1$2$u1#4(3(3$\
d1$2$2$2,c2M$X1$2$u1$y6#4#2#1(1(2(3$X1$2$u1$y6#4#3#1(1(2(3(6(4$~1$2,Z1M$d1$2$2$2,c2M$X1$2$u1$y6#4\
#2#1(1(2(3$X1$2$u1$y6#4#3#1(1(2(3(6$X1$2$u1#4(3(4#0(3$R$~1$2,Z1M$w2$2,s1M$X1$2$u1#4(3(3$d1$2$2$2,\
c2M$X1$2$u1$y6#4#2#1(1(2(3$X1$2$u1$y6#4#3#1(1(2(3(6(4(1$hC,i5N&oa9$X1$2$u1$y6#5#3#2(1(2(3$X1$2$u1\
$y6#5#4#2(1(2(3$X1$2$u1#5(3#0$aJ$y6#5#3#2(1(2(1$YI$y6#5#4#2(1(2#5$eN#5#4#2(1(2(3(6(2^$R$~1$2,Z1M$\
d1$2$2$2,c2M$X1$2$u1$y6#4#2#1(1(2(3$X1$2$u1$y6#4#3#1(1(2(3(6$X1$2$u1#4(3(4(1$hC,i5N&pa9$X1$2$u1#5\
(3$X1$2$u1$y6#5#3#2(1(2(3$X1$2$u1$y6#5#4#2(1(2(3#0$YI$y6#5#3#2(1(2#5$eN#5#3#2(1(2(3$aJ$y6#5#4#2(1\
(2(1(6(2^(6^^^^^^/
_private.OAI.NumberTheory.Transcendence.Tensor.Price.Width.0.OAI.NumberTheory.Transcendence.Tenso\
r.Flat.Cap.Code.diag._proof_1_11 1 oJ$1$1$yl1#1#0(2$yl1#2#1(2$yl1#3#2(2$yl1#4#3(2$v6#5(1$F$2$d1$2\
$2$2,SN$X1$2$u1$y6#5#1#0(1(2(3$X1$2$u1$y6#5#4#0(1(2(3(6,X2N(3$R$F$v6#6(1#2#1(1#5#1(1(3(1#0$ly1#7#\
3#2(1#6#2(1$kY4$y6#7#3#2(1(2$y6#7#6#2(1(2&jG$X1$2$u1$y6#7#3#2(1(2(3$X1$2$u1$y6#7#6#2(1(2(3#1(3(3(\
4(1^^^^^^^^^/
_private.OAI.NumberTheory.Transcendence.Tensor.Price.Width.0.OAI.NumberTheory.Transcendence.Tenso\
r.Flat.Cap.Code.diag._proof_1_12 1 vQ$1$1$yl1#1#0(2$yl1#2#1(2$yl1#3#2(2$yl1#4#3(2$v6#5(1$F$2$d1$2\
$2$2,SN$X1$2$u1$y6#5#1#0(1(2(3$X1$2$u1$y6#5#4#0(1(2(3(6,X2N(3$F$2$M$2$2$2,g2O$M$2$2$2,g2O$d1$2$2$\
2,SO$w2$2$WG$X1$2$u1$y6#6#5#1(1(2(3(3$X1$2$u1$y6#6#4#1(1(2(3(6$X1$2$u1$y6#6#3#1(1(2(3(6$X1$2$u1$y\
6#6#2#1(1(2(3(6,e3O(3$R$F$v6#7(1#5#2(1#4#2(1(3(1#0$ly1#8#6#3(1#5#3(1$kY4$y6#8#6#3(1(2$y6#8#5#3(1(\
2&jiA$X1$2$u1$y6#8#7#3(1(2(3$X1$2$u1$y6#8#6#3(1(2(3$X1$2$u1$y6#8#5#3(1(2(3$X1$2$u1$y6#8#4#3(1(2(3\
#1#2(6(3(4(1^^^^^^^^^^/
_private.OAI.NumberTheory.Transcendence.Tensor.Price.Width.0.OAI.NumberTheory.Transcendence.Tenso\
r.Flat.Cap.Code.diag._proof_1_8 1 Zs1$1$1$yl1#1#0(2$yl1#2#1(2$yl1#3#2(2$yl1#4#3(2$v6#5(1$R$Q$V$2,\
f1N$w2$2,v1N$X1$2$u1$E$1$1$1,c2N,k2N#5(6(3(3$M$2$2$2,x2N$M$2$2$2,x2N$d1$2$2$2,a3N$w2$2$WG$X1$2$u1\
$y6#5#4#0(1(2(3(3$X1$2$u1$y6#5#3#0(1(2(3(6$X1$2$u1$y6#5#2#0(1(2(3(6$X1$2$u1$y6#5#1#0(1(2(3(6(4$V$\
2,f1N$M$2$2$2,x2N$M$2$2$2,x2N$d1$2$2$2,a3N$w2$2$WG$X1$2$u1$y6#5#4#0(1(2(3(3$X1$2$u1$y6#5#3#0(1(2(\
3(6$X1$2$u1$y6#5#2#0(1(2(3(6$X1$2$u1$y6#5#1#0(1(2(3(6$X1$2$u1$E$1$1$1,c2N,k2N#5(6(3(4(2(1$k6$R$V$\
2,f1O$w2$2,v1O$X1$2$u1$E$1$1$1,c2O,k2O#6(6(3(3$M$2$2$2,x2O$M$2$2$2,x2O$d1$2$2$2,a3O$w2$2$WG$X1$2$\
u1$y6#6#5#1(1(2(3(3$X1$2$u1$y6#6#4#1(1(2(3(6$X1$2$u1$y6#6#3#1(1(2(3(6$X1$2$u1$y6#6#2#1(1(2(3(6(4(\
1$R$V$2,f1O$M$2$2$2,x2O$M$2$2$2,x2O$d1$2$2$2,a3O$w2$2$WG$X1$2$u1$y6#6#5#1(1(2(3(3$X1$2$u1$y6#6#4#\
1(1(2(3(6$X1$2$u1$y6#6#3#1(1(2(3(6$X1$2$u1$y6#6#2#1(1(2(3(6$X1$2$u1$E$1$1$1,c2O,k2O#6(6(3(4(1$s5$\
_h3$V$2,f1O$w2$2,v1O$X1$2$u1$E$1$1$1,c2O,k2O#6(6(3(3$M$2$2$2,x2O$M$2$2$2,x2O$d1$2$2$2,a3O$w2$2$WG\
$X1$2$u1$y6#6#5#1(1(2(3(3$X1$2$u1$y6#6#4#1(1(2(3(6$X1$2$u1$y6#6#3#1(1(2(3(6$X1$2$u1$y6#6#2#1(1(2(\
3(6(4$V$2,f1O$M$2$2$2,x2O$M$2$2$2,x2O$d1$2$2$2,a3O$w2$2$WG$X1$2$u1$y6#6#5#1(1(2(3(3$X1$2$u1$y6#6#\
4#1(1(2(3(6$X1$2$u1$y6#6#3#1(1(2(3(6$X1$2$u1$y6#6#2#1(1(2(3(6$X1$2$u1$E$1$1$1,c2O,k2O#6(6(3(4#0(3\
$R$V$2,f1O$w2$2,v1O$X1$2$u1$E$1$1$1,c2O,k2O#6(6(3(3$M$2$2$2,x2O$M$2$2$2,x2O$d1$2$2$2,a3O$w2$2$WG$\
X1$2$u1$y6#6#5#1(1(2(3(3$X1$2$u1$y6#6#4#1(1(2(3(6$X1$2$u1$y6#6#3#1(1(2(3(6$X1$2$u1$y6#6#2#1(1(2(3\
(6(4(1$hC,W7P&siA$X1$2$u1$y6#7#6#2(1(2(3$X1$2$u1$y6#7#5#2(1(2(3$X1$2$u1$y6#7#4#2(1(2(3$X1$2$u1$y6\
#7#3#2(1(2(3$X1$2$u1#7(3#0$aJ$y6#7#6#2(1(2(1$YI$y6#7#6#2(1(2#7$eN#7#6#2(1(2(3$YI$y6#7#5#2(1(2#7$e\
N#7#5#2(1(2(3$aJ$y6#7#4#2(1(2(1$aJ$y6#7#3#2(1(2(1(B(2^$R$V$2,f1O$M$2$2$2,x2O$M$2$2$2,x2O$d1$2$2$2\
,a3O$w2$2$WG$X1$2$u1$y6#6#5#1(1(2(3(3$X1$2$u1$y6#6#4#1(1(2(3(6$X1$2$u1$y6#6#3#1(1(2(3(6$X1$2$u1$y\
6#6#2#1(1(2(3(6$X1$2$u1$E$1$1$1,c2O,k2O#6(6(3(4(1$hC,W7P&tiA$X1$2$u1#7(3$X1$2$u1$y6#7#6#2(1(2(3$X\
1$2$u1$y6#7#5#2(1(2(3$X1$2$u1$y6#7#4#2(1(2(3$X1$2$u1$y6#7#3#2(1(2(3#0$aJ$y6#7#6#2(1(2(1$YI$y6#7#6\
#2(1(2#7$eN#7#6#2(1(2(3$aJ$y6#7#5#2(1(2(1$YI$y6#7#4#2(1(2#7$eN#7#4#2(1(2(3$YI$y6#7#3#2(1(2#7$eN#7\
#3#2(1(2(3(B(2^(6^^^^^^^^/
_private.OAI.NumberTheory.Transcendence.Tensor.Price.Width.0.OAI.NumberTheory.Transcendence.Tenso\
r.Flat.Cap.Code.diag._proof_1_9 1 wH&nw1.g2.e3.j3.o3(4/
_private.OAI.NumberTheory.Transcendence.Tensor.Price.Width.0.OAI.NumberTheory.Transcendence.Tenso\
r.Flat.Cap.Code.efficient._proof_1_4 1 oE&x~3#3.w1#2$X1$0.z2#0(3$X1$0.r3#1(3.n6(6/
_private.OAI.NumberTheory.Transcendence.Tensor.Price.Width.0.OAI.NumberTheory.Transcendence.Tenso\
r.Flat.Tight.triangle._simp_1_2 1 o1$vk3#4#3#2#1#0(5/
_private.OAI.NumberTheory.Transcendence.Tensor.Price.Width.0.OAI.NumberTheory.Transcendence.Tenso\
r.Flat.charge 11 ~F$_T.pH;yFF#9(3/h4$_T,dIF;fKF#8(3/uP$p4.vW1!_j1(2/dO$rB#F.qP.oQ.tP.nS._P.aQ!Wc2\
(8/_P$b_3.rF#A;fW3F(3/z1$elC$0$rA$WI$v4.qW3.nW3._W3!vX3!bY3$lh2(A/0!fY3/Y9!ih3/aJ&bo5.bk2.yf3.fn2\
.se3.kn2.pn2.tW3.qW3.mW3!m_3!sf3!og3(C/5&ao5.bk2.mW3.qW3.fn2.tW3.kn2.pn2!o_3(8/7&Zo5.wc2.zc2.jf2.\
ie2.mf2.qf2;w_3F(7/
_private.OAI.NumberTheory.Transcendence.Tensor.Price.Width.0.OAI.NumberTheory.Transcendence.Tenso\
r.Flat.charge._proof_1_5 1 XM&nj6.y5.X6.c6.W8.b8.r8(6/
_private.OAI.NumberTheory.Transcendence.Tensor.Tropical.Separation.0.OAI.NumberTheory.Transcenden\
ce.Tensor.Tropical.Compatible.iterates._proof_1_1 1 fE$j8.C&mg1#1#0(2(2/
_private.OAI.NumberTheory.Transcendence.Tensor.Tropical.Separation.0.OAI.NumberTheory.Transcenden\
ce.Tensor.Tropical.Compatible.iterates._proof_1_2 1 uE$j8.Z8&W~5#1#0(2(2/
_private.OAI.NumberTheory.Transcendence.Tensor.Tropical.Separation.0.OAI.NumberTheory.Transcenden\
ce.Tensor.Tropical.Compatible.relax 1 qg1.he1/
_private.OAI.NumberTheory.Transcendence.Tensor.Tropical.Separation.0.OAI.NumberTheory.Transcenden\
ce.Tensor.Tropical.TotalOrder.normalize._proof_1_2 1 ca1$j1$mi1#0(1#1#2$S||#2#3$0|#4$1$V$1$o4,ON#\
0(4$1$Q#6$r8#8$1#8$ZA#8$1$n4#8$m4#8$l3#8#7(2(2(2(3#5#0(6$r8#8$1#8$ZA#8$1$n4#8$m4#8$l3#8#7(2(2(2(3\
#3#2(6(2$~1$0$hE$X1$0$p2#1(3$E$0$0$0,f2Q$X1$0$p2#3(3#5#4(1(6(4|#6$r8#8$1#8$ZA#8$1$n4#8$m4#8$l3#8#\
7(2(2(2(3#3#2(6$r8#8$1#8$ZA#8$1$n4#8$m4#8$l3#8#7(2(2(2(3#5#0(6(2$~1$0$hE$E$0$0$0,f2Q$X1$0$p2#3(3#\
5#4(1(6$X1$0$p2#1(3(4|(2||||#5#6$1$V$1$o4,OP#0(4$1#8$r8#A$1#A$ZA#A$1$n4#A$m4#A$l3#A#9(2(2(2(3#7#0\
(6$r8#A$1#A$ZA#A$1$n4#A$m4#A$l3#A#9(2(2(2(3#4#2(6(2$1#A$r8#C$1#C$ZA#C$1$n4#C$m4#C$l3#C#B(2(2(2(3#\
9#0(6$r8#C$1#C$ZA#C$1$n4#C$m4#C$l3#C#B(2(2(2(3#5#4(6(2$~1$0$hE$X1$0$p2#3(3$E$0$0$0,f2U$X1$0$p2#5(\
3#9#7(1(6(4$tD#B$r8#D$1#D$ZA#D$1$n4#D$m4#D$l3#D#C(2(2(2(3#A#3(6$r8#D$1#D$ZA#D$1$n4#D$m4#D$l3#D#C(\
2(2(2(3#7#5(6(2$~1$0$hE$X1$0$p2#4(3$E$0$0$0,f2V$X1$0$p2#6(3#A#8(1(6(4|#B$r8#D$1#D$ZA#D$1$n4#D$m4#\
D$l3#D#C(2(2(2(3#7#5(6$r8#D$1#D$ZA#D$1$n4#D$m4#D$l3#D#C(2(2(2(3#A#3(6(2$~1$0$hE$E$0$0$0,f2V$X1$0$\
p2#6(3#A#8(1(6$X1$0$p2#4(3(4|#8#7#5#4#3(4#2(4$~1$0$hE$X1$0$p2#2(3$E$0$0$0,f2V$X1$0$p2#6(3#A#7(1(6\
(4$tD#C$r8#E$1#E$ZA#E$1$n4#E$m4#E$l3#E#D(2(2(2(3#B#2(6$r8#E$1#E$ZA#E$1$n4#E$m4#E$l3#E#D(2(2(2(3#7\
#6(6(2$~1$0$hE$X1$0$p2#3(3$E$0$0$0,f2W1$X1$0$p2#7(3#B#8(1(6(4|#C$r8#E$1#E$ZA#E$1$n4#E$m4#E$l3#E#D\
(2(2(2(3#7#6(6$r8#E$1#E$ZA#E$1$n4#E$m4#E$l3#E#D(2(2(2(3#B#2(6(2$~1$0$hE$E$0$0$0,f2W1$X1$0$p2#7(3#\
B#8(1(6$X1$0$p2#3(3(4|#9#7#6#5#2(4#1(4&YkA$X1$0$p2#5(3$X1$0$p2#7(3#B#9(1$X1$0$p2#3(3#B#8(1$X1$0$c\
L$0$lA$0$u9$0$~G(2(2(2,y4W1(3$X1$0$cL$0$lA$0$u9$0$~G(2(2(2$M$1$1$1,s4W1#3,y4W1(6(3$X1$0$cL$0$lA$0\
$u9$0$~G(2(2(2$M$1$1$1,s4W1#5,y4W1(6(3$X1$0$p2$M$1$1$1,s4W1$M$1$1$1,s4W1#5,y4W1(6$M$1$1$1,s4W1#3,\
y4W1(6(6(3#1#0$mc3$0$lA$0$u9$0$~G(2(2(2$ds1$0$lA$0$u9$0$~G(2(2#3,y4W1(4$ds1$0$lA$0$u9$0$~G(2(2#5,\
y4W1(4$ds1$0$lA$0$u9$0$~G(2(2$M$1$1$1,s4W1#5,y4W1(6$M$1$1$1,s4W1#3,y4W1(6(4(F==^^^^^^^^^^^^^^/
_private.OAI.NumberTheory.Transcendence.Tensor.Tropical.Separation.0.OAI.NumberTheory.Transcenden\
ce.Tensor.Tropical.le_of_amortized._proof_1_1 1 nC$0$0$0$1$V$1$o4,CK#0(4$~1$0$hE$E$0$0$0,RL$X1$0$\
p2#1(3#4(6$M$0$0$0,k1L$E$0$0$0,RL$X1$0$p2#1(3#3(6#2(6(4||$1$V$1$o4,CL#0(4$V$0$zE#3$E$0$0$0,RM$X1$\
0$p2#1(3$d1$0$0$0,Z2M#5#4(6(6(4$ev3$0$v4$E$0$0$0,RN$X1$0$p2#2(3#6(6$M$0$0$0,k1N$E$0$0$0,RN$X1$0$p\
2#2(3#5(6#4(6#3#2#1(2&mkA#4$X1$0$p2#2(3#6#5#0(5(6^^^^^^^/
_private.OAI.NumberTheory.Transcendence.Tensor.WireGeometry.Comparison.0.OAI.NumberTheory.Transce\
ndence.Tensor.WireGeometry.Family.plane._proof_1_3 1 uD&jl9.X3.b3.f3.m4(4/
_private.OAI.NumberTheory.Transcendence.Tensor.WireGeometry.Comparison.0.OAI.NumberTheory.Transce\
ndence.Tensor.WireGeometry.Family.plane._proof_1_4 1 zB&sx9.X3.p3.t3(3/
_private.OAI.NumberTheory.Transcendence.Tensor.WireGeometry.Comparison.0.OAI.NumberTheory.Transce\
ndence.Tensor.WireGeometry.Family.plane._proof_1_5 1 yE&pfA.L.j1.m1(3/
_private.OAI.NumberTheory.Transcendence.Tensor.WireGeometry.Comparison.0.OAI.NumberTheory.Transce\
ndence.Tensor.WireGeometry.Family.plane._proof_1_6 1 gE&ow1.u1.x1._1.X2.j2.m2.a3(7/
_private.OAI.NumberTheory.Transcendence.Tensor.WireGeometry.Comparison.0.OAI.NumberTheory.Transce\
ndence.Tensor.WireGeometry.Family.plane._proof_1_7 1 cE&je2.u1.x1._1.X2.j2.m2.c3(7/
_private.OAI.NumberTheory.Transcendence.Tensor.WireGeometry.Comparison.0.OAI.NumberTheory.Transce\
ndence.Tensor.WireGeometry.Local.acute 7 fM&mY3.f6.q6.u6.qA.ZD.p8#1!yC!wD!jA(A/K&L.lJ._M(2/Z1$bS/\
uC&nY3.bR.dS#0(3/y8&oY3.~j1.~e1.Yf1.dS.bR.sb1#1!zg1!yh1!xe1!kj1(B/2!wj1/d7&pY3.bR.dS.Yf1.~e1.~j1#\
0!zg1!yh1!kj1(9/
_private.OAI.NumberTheory.Transcendence.Tensor.WireGeometry.Comparison.0.OAI.NumberTheory.Transce\
ndence.Tensor.WireGeometry.Local.line 3 uB&wl3.m5$uR$0.n6$g1$sD.n6$X6.c7.m6$0|.n7(3(2$id1.c7$0.m6\
$0|$g1.n7.c8(6(5#0!vA(4/n3$if3/~A$_J.hI.hI$S^.xF.iG.YI!fQ(6/
_private.OAI.NumberTheory.Transcendence.Tensor.WireGeometry.Comparison.0.OAI.NumberTheory.Transce\
ndence.Tensor.WireGeometry.Local.shifted 17 hE$~f6$0#H$z6.d4#F.ZC#0(7/W1&iY1.mD.oD!bF(3/0&z~3.cC$\
s8$0$zW1._5(3.a6!hE!iF(5/2&y~3.X5.a7.a6!Y8!lF(5/t9&tb1/o5&~~3#A.pK#9.uK.yK.aL(6/M&~~3#A.fL#9.xL.~\
L.ZM(6/b6&WW4#A.ZX1#9.fX1.aL.yK(6/f1&WW4#A.qX1#9.wX1.ZM.~L(6/q4&XW4.pd1.ZX1#A!jh1(4/P&XW4.vd1.fX1\
#9!gi1(4/e1&XW4.Xe1.qX1#A!pj1(4/P&XW4.de1.wX1#9!jk1(4/f4&wz1.dn1.de1.hn1!zo1!eo1(5/_8&ZW4#A.cx1#9\
.kw1.wv1.~s1.bu1#0!Zx1!vx1(A/3&YW4#A.bu1#9.~s1.it1!~x1#C#B(8/Z1&_~3.cM.wN.eT.ZY1.ke1#A#9!fP!pV!Zd\
1!vk1!by1(C/
_private.OAI.NumberTheory.Transcendence.Tensor.WireGeometry.Comparison.0.OAI.NumberTheory.Transce\
ndence.Tensor.WireGeometry.Tight.scaling 5 WA&oj6.n4#7.f7.e5.~4!_9!s6!u8(8/b4&pj6.wA#7.zA!aE#0(5/\
p6&ggA#A.lJ.tI!cK!uK(5/m5&wd3.YN.WL.tL#B.aL!uO!~N$_5$0.vF#B!WQ(4(8/_D&qj6.YT.aT.uS,~VF._S,id1F,vb\
1F,fb1F,tc1F,tZ1F,ja1F#C#G#0#1;fc1F;ed1F;ga1F;sb1F;bb1F;~d1F(L/
_private.OAI.NumberTheory.Transcendence.Tensor.WireGeometry.Comparison.0.OAI.NumberTheory.Transce\
ndence.Tensor.WireGeometry.Tight.scaling._proof_1_2 1 YA&Xy6.a2#1.g3.i3.d4(5/
_private.OAI.NumberTheory.Transcendence.Tensor.WireGeometry.Comparison.0.OAI.NumberTheory.Transce\
ndence.Tensor.WireGeometry.comparisons 4 cV&cf7.YN.gO.dN#E.fN#2#0!YQ(8/kQ&df7.ur1#1.Xs1.xr1!pv1!z\
s1(6/o9&ef7.sX2.xx1.lY2.l_1.q_1#J!yY2!cZ2(8/cB&ff7.dh2.~b2#X1!ij2!jk2(5/
_private.OAI.NumberTheory.Transcendence.Tensor.WireGeometry.Comparison.0.OAI.NumberTheory.Transce\
ndence.Tensor.WireGeometry.geodesic_of_fraction 17 ~4$Wi1.y2.y2,g3H^#1(3/Z8$ci6/4!cD/i2&fi6.t9(1/\
f1$bi6/4!YH/k4$xC$0$~9(2/Z2&aX2#4$G$0$P#4(3#5$_5$0.xK#4,~SC(4#1$Y1$V$0.cW1$m1$0%0$i2$0$u2$0.pR(2(\
2(3$G$0$t4$0$l5$0$m5$0$d6$0.xK(2(2(2(2#4(3(4$V$0.cW1$m1$0%0$i2$0$u2$0.pR(2(2(3#4(4$p5$0.xK$e1.pL#\
4(5#0(4(6/k7&as7.sQ#9$G$0$P#8(3.ZU#8.vQ#1$_5$0.xK#8!~S(4!XV(9/qF&ds7.vd1#A$G$0$P#9(3.xb1#9.mS#1!s\
c1$_5$0.xK#9!~a1(4(9/M$~e1$0$e1._Q.YR&bs7,vd1F#9$G$0$P#8(3.ZU.sQ._Q.vU#8.vQ#0#1;hl1F!XV;Zl1F!cV(F\
&cs7.vQ.sQ._Q#9;hd1F!cV(6(6/m7&kD#4#2#0(3/b1&es7.Yo1#2#4.fo1.co1.to1!Xu1!op1!at1(9/W3&an1.nv1$Y6$\
0$t8$W5.Wr1(4.pv1!Wx1!cx1(5/9&fs7.jv1.nv1.pv1!gw1!gx1(5/b1&kD#3#5#0(3/q1&gs7.Xz1#5#3.~J.cp1.ru1!e\
_1!rz1!xy1(9/
_private.OAI.NumberTheory.Transcendence.Tensor.WireGeometry.Comparison.0.OAI.NumberTheory.Transce\
ndence.Tensor.WireGeometry.geodesic_of_fraction._proof_1_1 1 p8&YP.w1#1.s2.~2(4/
_private.OAI.NumberTheory.Transcendence.Tensor.WireGeometry.Comparison.0.OAI.NumberTheory.Transce\
ndence.Tensor.WireGeometry.geodesic_of_fraction._proof_1_2 1 wA&ng1#2.r2.v2.Z3#1.d4(6/
_private.OAI.NumberTheory.Transcendence.Tensor.WireGeometry.Comparison.0.OAI.NumberTheory.Transce\
ndence.Tensor.WireGeometry.glue 11 YA$zd4$0.s7.p8$_f2$0.s7$4$mR(4(4/a1&8/d8&X~5#F.mD.rD#E!kI!vH(6\
/f6&Y~5#G#F#2#D#E#C!fP(7/q5$Wm3$0.s7$v4$_f2$0.s7$4$mR(4(4/T$vF/N&Z~5#D#F#C#B#E!YX1(6/z8&b~5#J#I#0\
(3/Y2&a~5#G#J#I#H#2!Yg1(6/a8&c~5#H#G#F#I!Zq1(5/l3$tk3.ar1.hr1!dt1!vt1(4/
_private.OAI.NumberTheory.Transcendence.Tensor.WireGeometry.Comparison.0.OAI.NumberTheory.Transce\
ndence.Tensor.WireGeometry.glue._proof_1_1 1 WE&jX8#4#3.f4.i4(4/
_private.OAI.NumberTheory.Transcendence.Tensor.WireGeometry.Comparison.0.OAI.NumberTheory.Transce\
ndence.Tensor.WireGeometry.glue._proof_1_2 1 bE&lk8#0#3#5#4#2#1(6/
_private.OAI.NumberTheory.Transcendence.Tensor.WireGeometry.Comparison.0.OAI.NumberTheory.Transce\
ndence.Tensor.WireGeometry.glue._proof_1_3 1 ~9&vu8#2#4#1#0#3(5/
_private.OAI.NumberTheory.Transcendence.Tensor.WireGeometry.Comparison.0.OAI.NumberTheory.Transce\
ndence.Tensor.WireGeometry.patch 5 m9$tA$0$W7(2/k1$jM/w7$vF/eL&kl9._Y1.lb1.cU#6.hT!Wb1!Zc1$_5$0.u\
c1#6!vd1(4(8/8$_J.vL.vL$S^.iL.qL._M!he1(6/
_private.OAI.NumberTheory.Transcendence.Tensor.WireGeometry.Comparison.0.OAI.NumberTheory.Transce\
ndence.Tensor.WireGeometry.sector 7 a9&8/iC&P.oF.kC!gL(3/s6$bi6/T$ci6/iJ$zZ1$0$0$lB$0$0.tl1.xl1(4\
.hk1!cm1!om1(6/V$zZ1$0$0$lB$0$0._m1.Zn1(4.pj1!jn1!on1(6/y2$zZ1$0$0$lB$0$0.Zq1.eq1(4.pj1!jn1!on1(6/
_private.OAI.NumberTheory.Transcendence.Tensor.WireGeometry.Comparison.0.OAI.NumberTheory.Transce\
ndence.Tensor.WireGeometry.sector_E 3 bM$~f6$0#B$z6.qA#9#1#5(7/u1&rfA.WL#1.oE.zF.hD.vF!lN!bM(8/3&\
qfA.xJ#1.vF.WB.r8.oE.p9.g7.h9!uK!qF!_N!YD!pI(E/
_private.OAI.NumberTheory.Transcendence.Tensor.WireGeometry.Comparison.0.OAI.NumberTheory.Transce\
ndence.Tensor.WireGeometry.sector_E._proof_1_2 1 iC&pw1.b3#0.l5.q5(4/
_private.OAI.NumberTheory.Transcendence.Tensor.WireGeometry.Comparison.0.OAI.NumberTheory.Transce\
ndence.Tensor.WireGeometry.sector_N 5 hG$wZ4$0#B$z6#1#0(5/pM$bH$0$0#F.wO$g1$g1.WO.iP#D.wQ.YD(B/xT\
$_J.wk1.wk1$S^.yh1.ki1.hk1!wa2(6/yG$wZ4$0#H$z6#7#6(5/_1$Ws1$0#H._X1$g1.xc2.ed2#F.Wf2#5#1#A(B/
_private.OAI.NumberTheory.Transcendence.Tensor.WireGeometry.Comparison.0.OAI.NumberTheory.Transce\
ndence.Tensor.WireGeometry.tighten 4 a6$yZC#8.e3.Z4.s3#8;Z6H^(5/w2$kwB#8#8#8,e1H^#8,s5H^#2#1(6/~B\
$tA$0$W7(2/aY1$cS$0$WV(2/
_private.OAI.NumberTheory.Transcendence.Tensor.WireGeometry.Crossing.0.OAI.NumberTheory.Transcend\
ence.Tensor.WireGeometry.crossing 19 kB$tA$0$W7(2/ZD$WD$1$t9$1$YD(2(2/iD&rW2#I#K#J#E(4/0$sW4.vY1!\
~b1(2/W4&qW2#K#J#I#F(4/0$sW4.re1!Xg1(2/ha1$k2.ke2$t5#t1.eb2,sd3E#0#p1(5$liB#t1#p1#0(3$xd2#t1#s1#p\
1.jg2(4(4/x2$p4.cl2$ya2#t1#o1.df2(3(2/_3$p4.yp2$ya2#t1#n1.cf2(3(2/qL$sn9#v1#x1.ny2#w1#t1.oX3!bY3#\
s1.oY3#2$vY3#v1#u1#r1.ce3(4#1.lZ3.fX3(E/nF!lw3/pC!Zd4/5&js7.fl3.jb3.Zu3.ek3.ft3.mk3.is3.hl3.gk3.r\
a3!iv3!dd4!xt3!at3(E/3&is7.ek3.gk3.jb3.mk3.ra3.fl3.hl3!gd4(8/u1$pE$0$g1$e1$v5$fB#U(6/XI&ls7.pn4.v\
o4._o4.rn4.ap4.ep4#0.lp4.vn4(9/fE&ms7.pi4.ai4.~i4.xi4.si4.t_4.tm4!kf5(8/5&ks7.bh4$G$0$P.dh4(3.jf4\
.lf4._f4.Xg4.cg4.Wh4!_l4!tf5(A/i1&hs7#K.ZG#J.iG.mH!bh5(6/
_private.OAI.NumberTheory.Transcendence.Tensor.WireGeometry.Crossing.0.OAI.NumberTheory.Transcend\
ence.Tensor.WireGeometry.cut 6 tD$Y1$F.f1.p9.XB(3$F.o8#L|.o9$m1.o8#L|%0$i2.o8#L|$Xg2.o8.o8#L^.o8,\
x6H^(3(2(3(3$rZ2#F#K#J.c8.j8.o8!z8.g9.o9(9#0(4/ve1&ZP#N#M.fk1.ql1.Xl1.Zl1!Zs1!ms1(8/sj1&bP$sa1#J#\
O.wy1#N.vc2.Wd2.vX3$t_3#J.nJ._J.g~2$bi5#J#A#9#M(4(5.qW2(9._Y3.xh2.yW3.Y_2.p~2.j~2#1!qY3!aa3(A/s1!\
_b3/m3&aP.we2.wx2.di2.hi2.ee2.u5.p~2.xh2.Wi2.ce2.pi2.ge2!m_2!ga3!xe3(F/1$Y1.yg2.mg2!eh2!nf3(4/
_private.OAI.NumberTheory.Transcendence.Tensor.WireGeometry.Crossing.0.OAI.NumberTheory.Transcend\
ence.Tensor.WireGeometry.log_pos 1 b3$wZ2/
_private.OAI.NumberTheory.Transcendence.Tensor.WireGeometry.Crossing.0.OAI.NumberTheory.Transcend\
ence.Tensor.WireGeometry.nonempty_of_bits_eq 1 k6$k2$V$0$l2$0$W4$0$e1(2(2.f2$X1$0$cL$0$yM$0$_U$0$\
W6$0$g1(2(2(2(2#4(3(4.a3$sU$0$g1$e1$v5$fB#4(6#3(4/
_private.OAI.NumberTheory.Transcendence.Tensor.WireGeometry.Crossing.0.OAI.NumberTheory.Transcend\
ence.Tensor.WireGeometry.shifted 16 c~1&nX1.kw1.xw1!W~1(3/wC$pE$0$g1$e1$v5$fB#6(6/B&qa9.mc2.cW2$G\
$0$P.eW2(3.eW2!_d2!bi2(6/s2&ra9.li2.ui2.mW2$G$0$P.eW2(3.eW2!ij2!Yl2!ck2(8/r4&sa9.cl2.ll2.ZX2$G$0$\
P.eW2(3.eW2!mm2!~n2!up2(8/y3&sa9.yp2.bq2.jX2$G$0$P.eW2(3.eW2!zq2!Ys2!rt2(8/kV$wh2._f3._f3#4#3#3#3\
#0$_6._f3#3(2(8/2$wh2.Wg3.Zg3.rg3.wg3.zr3.wg3!ct3$_6.Zg3.wg3(2(8/pA&rB#Z1#Y1$w1.~h3#Z1.ko3.oo3.l~\
3(5(3/t6$aZ1.hY4.Yn3#0(3/7$rB$2.jY4.Yn3.wY4.dn3.Xt1.bt1!re4(8/v9&ta9#Z1#Y1.tc4.~Z4.em4.im4.jn4.nn\
4._Y4._b4.ec4.hZ4.yg3.qg4.gs4$kqB#Z1#Y1._f3.lb3.fl3.ul3.qm3$lqB._f3.lb3.xg3(3(8!vf4!qm4!tn4!df4!f\
n4!ao4!ro4!gx3!pl4!XY4.vl4(R/l3&oc4#Z1#Y1.pp4.zp4!~q4(5/b1&rB#Z1#Y1$w1.~h3#Z1.ko3.oo3.Zt4(5(3/n1$\
q6.jY4$kk1.hY4.Yn3#0(3(2/Y2&ua9#Z1#Y1.xv4.~v4.lw4.pw4.fv4.vt4.~t4!Yw4!sw4!ov4!hw4!~w4(E/
_private.OAI.NumberTheory.Transcendence.Tensor.WireGeometry.Crossing.0.OAI.NumberTheory.Transcend\
ence.Tensor.WireGeometry.shifted.match_1_3 1 d6#0$nB.Y2.Y2#1<0bY1(3$a9.Y2.Y2#1<0bY1(3$nB.z3.z3#1<\
1bY1(3$a9.z3.z3#1<1bY1(3(4/
_private.OAI.SetTheory.CountableIncompleteness.0.OAI.SetTheory.not_countableInterFilter_iff_exist\
s_tendsto_atTop._proof_1_2 1 fR$j1$I$I#0(1(1$XfA$I#1(1#0(2#2$R$H#3$I#3(1$q1#3(1$sq1#3#2(2#0(5(1$l\
7$nO$I#4(1#3(2$nO$I#4(1#3(2$R$H#5$I#5(1$q1#5(1$xB$I#5(1$I#5(1$H$I#6(1$I$I#6(1(1$q1$I#6(1(1#5#0(5^\
#0(3#2(5(1^(2||$1#4$nO$I#5(1#4(2$V$1$o4$dX2$nO$I#6(1#5(2$va2$I#6(1#5#4(3#0(3#2(4$H#7$I#7(1$q1#7(1\
$xB$I#7(1$I#7(1$H$I#8(1$I$I#8(1(1$q1$I#8(1(1#7#0(5^#1(3#2(5||$R$H#6$I#6(1$q1#6(1$sq1#6#5(2#1(5(1&\
jY3$cZ1$1$R$H#7$I#7(1$q1#7(1$sq1#7#6(2#2(5(1$fF$H#7$I#7(1$q1#7(1$sq1#7#6(2#2(5$s4$H#7$I#7(1$q1#7(\
1$sq1#7#6(2#2(5(1(2$R$H#7$I#7(1$q1#7(1$sq1#7#6(2#2(5(1$dX2$nO$I#8(1#7(2$va2$I#8(1#7#6(3$oX2$nO$I#\
8(1#7(2$nO$I#8(1#7(2$R$H#9$I#9(1$q1#9(1$xB$I#9(1$I#9(1$H$I#A(1$I$I#A(1(1$q1$I#A(1(1#9#0(5^#0(3#4(\
5(1^#5#3#0(2(3(3^$R$R$H#7$I#7(1$q1#7(1$sq1#7#6(2#2(5(1(1,w5P^(5$dX2$nO$I#7(1#6(2$va2$I#7(1#6#5(3$\
oX2$nO$I#7(1#6(2$nO$I#7(1#6(2$R$H#8$I#8(1$q1#8(1$xB$I#8(1$I#8(1$H$I#9(1$I$I#9(1(1$q1$I#9(1(1#8#0(\
5^#0(3#3(5(1^#4#2#0(2(3(3#3$lxB$R$H#7$I#7(1$q1#7(1$sq1#7#6(2#2(5(1$fF$H#7$I#7(1$q1#7(1$sq1#7#6(2#\
2(5$s4$H#7$I#7(1$q1#7(1$sq1#7#6(2#2(5(1(2#0$1$R$H#7$I#7(1$q1#7(1$sq1#7#6(2#2(5(1$dX2$nO$I#8(1#7(2\
$va2$I#8(1#7#6(3$oX2$nO$I#8(1#7(2$nO$I#8(1#7(2$R$H#9$I#9(1$q1#9(1$xB$I#9(1$I#9(1$H$I#A(1$I$I#A(1(\
1$q1$I#A(1(1#9#0(5^#0(3#4(5(1^#5#3#0(2(3(3^$R$R$H#7$I#7(1$q1#7(1$sq1#7#6(2#2(5(1(1,w5P^(6$lr2$~1$\
1$l6#3$dX2$nO$I#7(1#6(2$va2$I#7(1#6#5(3$oX2$nO$I#7(1#6(2$nO$I#7(1#6(2$R$H#8$I#8(1$q1#8(1$xB$I#8(1\
$I#8(1$H$I#9(1$I$I#9(1(1$q1$I#9(1(1#8#0(5^#0(3#3(5(1^#4#2#0(2(3(3(4$nV#3$dX2$nO$I#7(1#6(2$va2$I#7\
(1#6#5(3$oX2$nO$I#7(1#6(2$nO$I#7(1#6(2$R$H#8$I#8(1$q1#8(1$xB$I#8(1$I#8(1$H$I#9(1$I$I#9(1(1$q1$I#9\
(1(1#8#0(5^#0(3#3(5(1^#4#2#0(2(3(3(2$R$~1$1$l6#3$dX2$nO$I#7(1#6(2$va2$I#7(1#6#5(3$oX2$nO$I#7(1#6(\
2$nO$I#7(1#6(2$R$H#8$I#8(1$q1#8(1$xB$I#8(1$I#8(1$H$I#9(1$I$I#9(1(1$q1$I#9(1(1#8#0(5^#0(3#3(5(1^#4\
#2#0(2(3(3(4(1$hf7$nO$I#8(1#7(2$nO$I#8(1#7(2$R$H#9$I#9(1$q1#9(1$xB$I#9(1$I#9(1$H$I#A(1$I$I#A(1(1$\
q1$I#A(1(1#9#0(5^#0(3#4(5(1^#5#3#1(2#2$oX2$nO$I#8(1#7(2$nO$I#8(1#7(2$R$H#9$I#9(1$q1#9(1$xB$I#9(1$\
I#9(1$H$I#A(1$I$I#A(1(1$q1$I#A(1(1#9#0(5^#0(3#4(5(1^#5#3#1(2(3&xm2$dX2$nO$I#8(1#7(2$va2$I#8(1#7#6\
(3$oX2$nO$I#8(1#7(2$nO$I#8(1#7(2$R$H#9$I#9(1$q1#9(1$xB$I#9(1$I#9(1$H$I#A(1$I$I#A(1(1$q1$I#A(1(1#9\
#0(5^#0(3#4(5(1^#5#3#1(2(3(3#4#0(3(2(4^(3(5^^^^^^^^/
abs_add_le 1 j8$xp2#5.v2.x5.Y3.W5!v7!i8(7/
abs_dist_sub_le 1 j5$Y7.f2.k2&zy5.z1.a2.W2!s4(4&zy5.W2.a2.z1!h5(4(4/
abs_eq 2 d9!_8/k2!kB/
abs_eq_neg_self 1 t7!m7/
abs_eq_self 1 o7!h7/
abs_le 3 j7$kg1.a3.p2.s2.s2!c7$WXC#5.n1#0#1(4(6/0$i5.b3.g5.t2!u5!j7(5/0$i5.y1.b3.t2!Z5!k7(5/
abs_le_abs_of_nonneg 1 W6$Zf4#7.X3#4#3.g3#0$up2#7#6#5#3(4(7/
abs_le_iff_mul_self_le 2 j7$s_2#5#4#3#2#1(5/1$s_2#5#4#3#2#0(5/
abs_le_of_sq_le_sq 2 s6$ij1#7.e6._3!q6(4/u1$x1.m7.n4!f8#1(4/
abs_lt 3 X8$vm1#6#5(2/I$iW2#6#5(2/A$kg1.t3.d4.q3.g4!u8$bXC#6.r2#1#2(4(6/
abs_max_sub_max_le_abs 1 q6$nqB#6.j1#5!n5#2#1#0(7/
abs_mul_self 1 t3!k3/
abs_nonneg 1 gE$Xf4#5.o4.vB.b8.h3$xz2#5.o4.sA.h3(4(6/
abs_norm_sub_norm_le 1 z3&b3$uy3#3.u2$nz7#3#3#3$naC#3$bq6#3$oW2#3$br1#3$hoA#3.e3(2(2(2(2(2$pc5#3$\
sc5#3$rY4#3$iZ4#3$puA#3$vj6#3.c3(2(2(2(2(2#1(3#0(6(3.k3.c1!y3!s3(5/
abs_norm_sub_norm_le_norm_neg_add 2 r5$ZY6#3#2#1(3/O$ZY6#3#2#0(3/
abs_pos 4 c7$vm1#5#4(2/l1$r3.W8!n8(2/d5$ZR.yB.~B$kA.yB!bD(2$qF.gD$xA#6.WA(2(2(4/a2$r3.oF!~F(2/
abs_sub_le_iff 2 YB$i5.w7.j9.z7!ZA!XB(5/2$i5.j2.m3.t2!o5!aB(5/
abs_sub_lt_iff 1 i8$vm1#6.v1(2/
abs_sub_nonpos 1 l9$xp2#6.g7.k8.v6.s5!d9!k9(7/
abs_sub_round 10 iL$Yf9#9._K.sC!gL(4/c1&sj6#9#8#7#6.wG#4#3(7/~2$ke8#9._K.sC#6(4/c2&rj6#9#8#7#6.zF\
#4.wG.yG.rG#0#1!qM!cI(D/t2&sj6#9#8#7#6#4.~R!nU(7/v4&uj6#9#8#7#6.xY1.wG.gZ1(7/m1&vj6#9#8#7#6$Wx4#9\
.oD.kW1(3.xY1.wG.mZ1!oa1!gZ1!ya1(B/Q!sb1/1!vb1/gi1&tj6#9#8#7#6.zF#4.wG.XS.ZT.~R.rG#1#0!pT!pU!wS!Y\
c1(H/
abs_sub_sup_add_abs_sub_inf 3 tN!oN/w8$ZsB#7.m2.f4.h4#1(5/O!cX1/
absorbent_iff_inv_smul 1 w7$i3.w1.t3!o7(3/
accPt_principal_iff_clusterPt 1 j6$i5.I.x1.e1!e3!i6(5/
accPt_principal_iff_nhdsWithin 1 i5$i5.I.o1.g1!~2!h5(5/
addConj_eq_zero_iff 1 a5!z4/
addOrderOf_dvd_card 1 c9&gf7.n7.o2.Z4.s2._2!Y8!x8!y5(8/
addOrderOf_dvd_iff_nsmul_eq_zero 1 W7$j1$af1#0(1#1$1$ig6$vL#3(1$pf1#3#2(2#1#0(4^^^^/
addOrderOf_dvd_natCard 1 _3$Zx1$xh4#0(1#1$pqC$~Y5#2(1$ZZ5#2#1(2#0(3^^^/
addOrderOf_dvd_of_nsmul_eq_zero 1 q3$j1$af1#0(1#1$1$K#3$m3$1#3#3$t3$1#3$ax3#3$uo3#3#2(2(2(3#0#1(6\
$Y3#3%0$u3#3$o3#3$y2#3$o1#3#2(2(2(2(2(3(3$qqC$vL#4(1$pf1#4#3(2#2#1#0(5^^^^^/
addOrderOf_eq_zero 1 h7$j1$af1#0(1#1$R$fk2#2#1#0(3(1$kg6$vL#3(1$pf1#3#2(2#1#0(4^^^^/
addOrderOf_eq_zero_iff 1 _1$j1$af1#0(1#1$rqC$vL#2(1$pf1#2#1(2#0(3^^^/
addOrderOf_nsmul_eq_zero 1 e6$j1$af1#0(1#1$qrC$vL#2(1$pf1#2#1(2#0(3^^^/
add_add_add_comm 1 ~3$x~5#5.p1#3#2.U(5/
add_add_neg_add_cancel 1 d7$YV#4.X2#2#2.c2#0$id2#4#2(2$lrB#4#3#1#0(4(8/
add_div 2 l5$lg2#4.e1#2#1.r2(5/8!l5/
add_dotProduct 1 _6$me9#7#5.v6.x6.z6(5/
add_eq_add_iff_eq_and_eq 1 f8!Y8/
add_eq_zero_iff_eq_neg 1 m6!f6/
add_eq_zero_iff_neg_eq 1 ~4$Y1.g2$r1.Z2.e2(2$pH.e2.Z2(2!u4(4/
add_eq_zero_iff_of_nonneg 3 y5$ye4#9#8#7#6.v3#4#1(7/o2$yc6#B#9#A#8.e5#5#4(7/v4!YD/
add_halves 1 n5!g5/
add_le_add 2 _2!x2/0$Zf4#A#4.x1.s1.u1!e2!_2(7/
add_le_of_le_tsub_left_of_le 2 t4$~~5#B#3.m3.b3._4#7#0#4(8/i1$wm3#B.w2#2.n3.q3!Z6!t4(7/
add_left_inj 1 Z1$dW6#5#4#3#2#1#0(6/
add_left_inj._simp_1 1 e1$lZB#5#4#3#2#1#0(6/
add_left_iterate 1 d2$WF$ro3#0(1#1$1$klC$gv1#3(1$vw3#3#2(2#1#0(4^^^^/
add_left_iterate_apply_zero 1 v4$WF$ro3#0(1$1#2$llC$gv1#3(1$vw3#3#2(2#1#0(4^^^^/
add_lt_add_iff_left 1 p1$WsC#7#7,X1E,f1E#2#1#0#6#5(9/
add_mul_self_eq 5 o5$meA#3.M.d1#1#0(5/Z1$tw2#3.M#1#0#1(5/Q$tw2#3.M#1#0#0(5/6!n7/d2$tw2#3.M#1#1#0(\
5/
add_neg_add_add_cancel 1 d7$Y1$f9#4.d2.l6(3$f9#4.c2#0(3$erB#4.X2$di4#4$ci4#4$ch4#4$_h4#4#3(2(2(2(\
2#2.c2#0(6$bnC#4#3#1#0(4(4/
add_neg_cancel_comm 1 v3$Y1$K#3$d3#3#3#3.Y1.b1$sT#3$~p1#3$kJ#3$lJ#3$rL#3.S(2(2(2(2#1(3(6#0(3$K#3.\
b1$d3#3#3#3.Y1#0#1(6(3$bW6#3.S.b1#1#0(5$yt5#3$tE#3#2(2#1#0(4(4/
add_neg_cancel_comm_assoc 1 v3$x1$K#3.j1$d3#3#3#3.Y1$sT#3$~p1#3$kJ#3$lJ#3$rL#3.S(2(2(2(2#1(3#0(6(\
3.m1$Zd4#3.S.j1#1#0(5$yt5#3$tE#3#2(2#0.i1(4(4/
add_neg_le_iff_le_add 1 a3$k_1#6#5#4#3#1.c2#0(7/
add_neg_le_neg_add_iff 2 g5$wm2#8#7#6#5#1.t2.x2(7/d1$WrB#8.c3.e3.Z2#6#0!l6#3(8/
add_nsmul._f 3 w7$sB#7.k6.a3!p7(4/1!x7/_4!YC/
add_one_pow_unbounded_of_pos 5 Y4$mu2#7#6#5!W4(4/cA$yy4#A.dD.y7!~D(4/K$giC#A.y7.tA.sA#4!zE!_B(7/v\
2$diC#A.y7#4.tA.n9!_E!tH(7/u2$_z2#A#4.n9.s9.z7!uH!mK(7/
add_one_zsmul 1 _A$jqC#4.O#2(3/
add_pos_iff 4 h4$ra4#5.e2#3.v1!f4(5/c1$z~5#5.s1!Y5!k5#1#0(6/R$ra4#5#1#3.v1!f4(5/A$ra4#5#0#3.v1!f4\
(5/
add_pow_expChar_of_commute 4 nJ$rP#F.eH.oG!eJ#D(5/5$rP#F.eH.qG!nJ#C(5/5$rP#F.eH.sG!tJ#1(5/F!bK/
add_pow_expChar_pow_of_commute 5 vA$bM#B.h3.s7#9.u7#8!jA!uA(8/ZB$rP#G.qJ._I!qL#E(5/5$rP#G.qJ.WJ!z\
L#D(5/5$rP#G.qJ.YJ!ZM#1(5/F!nM/
add_right_comm 1 z4$jL#4.h4.Z4!s4(4/
add_right_inj 1 Z1$YW6#5#4#3#2#1#0(6/
add_rotate 1 z2$x~5#4$bk6#4#3(2#2#1#0(5/
add_self_div_two 1 j8!c8/
add_sq_le 10 vA$YV#6.j3.z3.Y7.W4.d7!dA!uA(8/q2$YV#6.j3.Y7.jB.d7.mB!YD!jD(8/Z2$YV#6.j3.jB.uD.mB.wD\
!gF!nF(8/Z1$Z~1#6#5#2#1.n3(5/f1$Y~1#6#5#2#2#1(5/4$Y~1#6#5#1#2#1(5/0$YV#6.j3.wF._G.yF.YH!WI!bI(8/a\
3$rqB#6.sI.uD.zG.wD.c6(6/R$mu2#6#5.Z2!bM(4/e5$yy4#8.~P.yN!sQ(4/
add_sub 1 a4$ppB#4#3#2#1#0(5/
add_sub_add_comm 1 d5$uf4#5#4#1#0(4/
add_sub_add_left_eq_sub 2 c7$Y1$f9#4$yi1#4#4#4.k1.Y4$fd3#4$gd3#4$~a2#4$Yb2#4$jW2#4.N(2(2(2(2.b4(3\
(6.t2(3$f9#4.Y4$yi1#4#4#4.k1.t2.b4(6(3$cW6#4.N.Y4.b4.t2(5$jL#4$yi1#4#4#4.k1$yi1#4#4#4.k1#2$fd3#4$\
gd3#4$~a2#4$Yb2#4$jW2#4.N(2(2(2(2#1(3(6$yi1#4#4#4.k1#1#0(6(6$yi1#4#4#4.k1#2#0(6$jrB#4.N#2#1#0(5(4\
(4/B$th2#4.N.q1#2#1$x1$f9#4.q1$yi1#4#4#4.k1#2$fd3#4$gd3#4$~a2#4$Yb2#4$jW2#4.N(2(2(2(2#1(3(6(3$f9#\
4$yi1#4#4#4.k1.q1#1(6#2(3$Xd4#4.N.q1#2#1(5!d7(4(6/
add_sub_add_right_eq_sub 1 g5!X5/
add_sub_assoc 1 x5!q5/
add_sub_cancel 1 o3$x1$f9#3.n1$yi1#3#3#3.Y1$fd3#3$gd3#3$~a2#3$Yb2#3$jW2#3.S(2(2(2(2#1(3#0(6(3.q1$\
qY6#3.S.n1#1#0(5$XuC#3$ai2#3#2(2#0#1(4(4/
add_sub_cancel_left 1 p4$jL#3#0.o1$th2#3.M#0.m1#1$ouA#3.y1#0#1(4(6(4/
add_sub_right_comm 1 W6$j1$xt5#0(1#1#2#3$wkC$vL#4(1$XZ5#4#3(2#2#1#0(5^^^^^/
add_thirds 2 lG$ij1#4.a1#2!jG(4/9!oG/
add_tsub_cancel_of_le 2 y8$~~5#C.n7#2.Z7.j5#8!x8#5(8/3!y8/
add_zsmul 1 s6$qxC#4.p2#2(3/
aeSeq.aeSeq_eq_fun_of_mem_aeSeqSet 1 p4!g4/
aeSeq.aeSeq_eq_mk_of_mem_aeSeqSet 1 c6$nm3#9.y3.~3.o2.h4!X5(6/
aeSeq.mk_eq_fun_of_mem_aeSeqSet 1 l9$Y1.a4$xO.f2.i2.e8.X4(4$mhA#A.X4.j3(3!j9(4/
aeSeq.prop_of_mem_aeSeqSet 2 f6$nm3#9.v3.y3.p2.e4!a5(6/y7$Y1._B.rB!fC!bE(4/
aemeasurable_indicator_iff 1 o2$qi6#9#8#7#6.y1#4#0#2(8/
aemeasurable_of_tendsto_metrizable_ae 3 nE$WD$1$t9$1$YD(2(2/k1$ip1$1$W4$1$dg1$1$nS$1$nK$1$~K$1$g5\
(2(2(2(2(2$og1(3/w6$tp2#M.eJ.eJ.gJ.gJ.gL._J!yL(8/
aemeasurable_one 1 p1$q4$YA$y~4#1(1$Yw3#1(1$cw3#3#1(2$_l1#3(1$gsB#5$dN#4(1#3#2#1$pm1#4#0(2(6^^^^^\
^/
aemeasurable_restrict_iff_comap_subtype 1 W7!v6/
aestronglyMeasurable_add_measure_iff 1 p5$cpB.n5(1/
aestronglyMeasurable_of_tendsto_ae 1 bQ$WD$1$t9$1$YD(2(2/
aestronglyMeasurable_withDensity_iff 9 sF$iy4$g3.mD$mn1$ez1$mW3$g3$mn1$ez1$zZ5(4$j~1$g3$mn1!jF(3$\
Zc6$g3$mn1.zC(3(7/iC!YS/z4!WX1/2$x1.oV.zV!lW1!ZX1(4/~6$Y1.kd1$i7$g3.hd1.zC(3$bX2.hd1(1#0(4/mK!qy1\
/b1!wz1/s9$x1.dd2$i7$g3.rW2.zC(3$bX2.rW2(1#0(4/W1$ud1#D$cw4$0#D#D$xa6$0#D$mo5$0#D$dh1$0$wN$0.la2(\
2(2$sY5$0#D$wN$0.la2(2$_q3$0#D$wN$0.la2(2.jY2.zH(5(4(4(3$G$0$t4$0$l5$0$m5$0$d6$0.zw1(2(2(2(2.sW2(\
3$cw4$0#D#D$xa6$0#D$mo5$0#D$dh1$0$wN$0.la2(2(2$sY5$0#D$wN$0.la2(2$_q3$0#D$wN$0.la2(2.jY2.zH(5(4(4\
(3.sW2.pW2(6(6.pW2$ycC$0#D.zw1$_q3$0#D$wN$0.la2(2.jY2.zH(5.sW2!pd2.pW2(7(4/
aeval_wittPolynomial 2 jI$~n5.p2.e1#4$sm6#6.r1.v1$mu4$1$1$pO$1$uY2(2(3(4.dG.W3$_r6.p2#6.e1#4.d1.W\
2.b2.n2#2.W3!gI(B(7/wA$xsB#8#6.nA.~J#4.qN#1(7/
algNormFromConst._proof_3 9 eI$nbB$m1$1%1$uA$1$zL$1$lx3(2(2(3(1/X7$_q2.vI#B.nI#A.tI#7.YJ!bP#5#2.n\
L(B/~1&Yt1.yN.wN#0(3/0&Xt1.pL.nK.yP!gP!gR(5/v6$_q2.kM#C.cM#B.iM#8.tM!WY1#6#3#0(B/W1&eq4.cT.aQ.wM#\
1(4/0&dh1.wT.WN.wM.cT!bY1!cZ1(6/w5&bx4.cT.WN.fd1.rb1#1!ze1(6/G&hf7.dd1.fd1.rb1.fc1.aQ.hb1.fb1!td1\
!wc1!if1!Yf1!nc1(C/
algebraMap.coe_mul 1 y2$xj1#6#5.T.X1.v2#1#0(7/
algebraMap.coe_pow 1 t2$z_1#6#5.T#3.q2#1#0(7/
algebraMap.coe_sum 1 f2$Xb2#7#6.m1.q1(4/
algebraMap.coe_zero 1 u2$bX4#4#3.R.V.t2(5/
algebra_compatible_smul 1 WI$tq6#9#6.n5.m7.x6.b8#0(7/
algebraicClosure._proof_1 1 c4$pY1#4#2(2/
algebraicClosure.isAlgebraic 1 h9$pY1#5#3(2/
all_mem_nhds 2 s5$fgB.t1.y1(2/K$i3.~1.h2!Z6(3/
and_and_and_comm 2 y1$ly2.7#1#0(3/q1!g3/
and_congr_left 1 b1$k2$r1.B.H(2#3,5H|$kc4#2#3#1(3#0(4/
and_congr_left_iff 1 o3!g3/
and_rotate 1 i2$i5.A.I.E!k1!h2(5/
and_self_left 2 m1$Wy2#1#1#0(3/P$ek1.C#1#0$mc4#1(1(4/
and_true 1 Q$rW6#0$Y5$x8#0$Y5|$Wa6#0(1(2(3/
antitone_dual_iff 1 ~4!u4/
archimedean_iff_int_le 1 fD&kc5#7#6#5#4#2.t8.v8$YX8#7.i6.m8(3#0$ZX8#7.h6#1.m8(4$iX8#7.h6(2(B/
archimedean_iff_int_lt 1 jC$bf9#7.zB#5#4(4/
archimedean_iff_nat_lt 2 bF$x1.aD.sD!XF#0(4/1&wj6#9#8#7#6.g9.ZD#3#4!XC!bF(A/
archimedean_iff_rat_le 1 nA&Yy6#1(1/
associated_eq_eq 1 t2!m2/
associated_of_dvd_dvd 2 r9$rP#C.Y8#9#0#5(5/f7$h7#D.nG#A!uG(4/
associated_one_iff_isUnit 1 i8!Z8/
asymm_of_isTrans_of_irrefl 1 k1$XdC#7#6#4#3!d1(5/
balancedCoreAux_balanced 5 eW1!dW1/y8&sl4$W9#H,gh1E#A(3.mZ1.eY1.cY1$_5$0.tb1.mc1$mA$0$v4.mc1.Xe1!\
~e1(5(4#0$Y1$V$0$l2$0.Zb1(2$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.tb1(2(2(2(2(2(3$G$0.Xc1.lZ1(3(4$V$0$l\
2$0.Zb1(2$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.tb1(2(2(2(2(2(3.lZ1(4$p5$0.tb1$e1.rd1.lZ1(5&5.lZ1!~e1(2\
(4#9!da1(9/0&rl4.wX1.cY1$W9#H,gh1E#1(3!cZ1!bf1(5/o4!uj1/g6$x1.en1.on1!Xo1!Zq1(4/
balancedCoreAux_maximal 1 ~E&x4.lC#0(2/
balancedCore_eq_iInter 1 o6$xw2#5.m4.t4!~4!n6(5/
balancedCore_mem_nhds_zero 3 qt2$ou2#U#S#7#C(4/b4&ay6.xs2#K.vs2#A#6.sw2(6/1&Zy6.is2.vs2.xs2#K!qt2\
!wx2(6/
ball_eq_norm_neg_add_lt 2 o4$jX5#4._2#2#0#1(5/R$i3.Z3.k2!c5(3/
ball_zero_eq 2 h4$jX5#3.e2.u2#0#1(5/Q$i3.y2.u1!_4(3/
basis_finite_of_finite_spans 1 rA.gF/
basis_toMatrix_mul_linearMap_toMatrix 1 Zr1!Yr1/
bddBelow_insert 1 W4$j1$rN#0(1$ia3#1$_3#1#0(2(2$I#2(1#3$xtB$vA#4(1$oX1#4#3(2$vf3#4$_3#4#3(2#2(3#1\
#0(5^^^^^/
bddBelow_union 1 a3$j1$rN#0(1$ia3#1$_3#1#0(2(2$I#2(1$I#3(1$ytB$vA#4(1$oX1#4#3(2$vf3#4$_3#4#3(2#2(\
3#1#0(5^^^^^/
beq_eq_false_iff_ne 4 d5$nT.u1,m3F#0$fO.s1#0(2(4/W1$ZR.u1,m3F$xo1.s1#0(2$qF,l3F#0(2(4/4$i5.N.d2.a\
1!i6$XH.c2.Z1!~2(3(5/0!j6/
beq_false_of_ne 1 e2$c6.j1.m1.b2#1!e1(5/
beq_true 1 Y2$Y1.Y1$r1$F$y1.W1$f7(3.q1(2$el4.W1#0(2$vW6$y1.D$de4#0$f7(5(4/
biInf_inf 2 u1$nw6#5#3#0(3/w6!i8/
biSup_le_eq_sup 1 l8$rd4#5#4.h7(3/
bind_congr 1 q2!h2/
bind_pure 1 Z4!y3/
bind₁_rename_expand_wittPolynomial 6 eQ$lr1.X8.n6.b8.l8.eC.gO!bQ#2(8/l5$lr1.ZH.dG.cH.lH.xQ.~J!rV.\
zK(8/h2$Zo4.bL.rI.YF.lL.vW1.xL.bW1.~L!wX1!ZY1(A/yM$t~6.ko1.aZ1.aZ1.vo1.yo1.bp1.lp1#0(8/~9$rm1#9#7\
(2/6$c6.dX2.gX2$bt1.aX2#2(2!dZ2(4/
bind₁_wittPolynomial_xInTermsOfW 11 rN$cX4.m7.b3.b3.nE.nE.y7,kf2E(7/vK$ZW9#5$1.a3(3/c1&nl9#5#4.jf\
1.l8!li1(5/3&ml9#5#4.l8$b4.oE#5.rE.wE._E.fa1(6.sW1.bU!vj1!lb1(8/pR$yr5#7.t5.t5.s5.zR.lX1.zR.lX1(8\
/1$Zo5.nX1.t5.t5.zX1.YQ.YQ!kf2(7/r3$c6.si2.vi2$bt1#3#1(2#0(4/b1&ql9#7#6.mW2.sW2.bg2.uc2.YX2.WX2!g\
k2!qf2!lh2(B/8&pl9#5#4.lp1.XV.uo1.l8!mk2(7/3&ol9#5#4._N.fn1.sW1.ip1.lp1.XV.l8!Xo1!Wq1!tk2(C/5&ll9\
#5#4.l8.uo1.aG._N.XV.nT!wj1!_k2(A/
bind₁_xInTermsOfW_wittPolynomial 7 XG$cX4.z2.p1.p1.tf1.tf1.l3,_SE(7/c9.gm1/r3$yr5#5.r6.r6.q6.tI.Y\
J.tI.YJ(8/1$Zo5.aJ.r6.r6.rJ.nK.nK!_S(7/WL&vx9#3#2.wc1.lj1.e4.~i1.vk1.YX1.rW1.tW1!vj1!pm1!in1!xh1!\
td1(F/0&ux9#3#2.rW1.tW1.YX1.e4!Xo1(7/4&tx9#3#2.yG$r8.p1$1.p1.pV,sME#0(6.zW1.YX1.x9.ZC.e4!nX1!bG!b\
U!ao1(D/
bne_iff_ne 1 v4$i5.c1.W3.j1!u4$XH.~2.i1!X4(3(5/
borel_eq_generateFrom_Iio 1 _o1!zo1/
botOrderOrNoBotOrder._proof_1 1 j3$Zk3#3,PF(2/
botOrderOrNoBotOrder._proof_2 1 m3$Zk3#3,PF(2/
bot_isPrincipal 1 h4$vd1.S.k3.a1!a4(4/
bot_sdiff 1 c2$nc4#2.V.b1.f1$sn3#2#1.d1#0(4(5/
cardQuot_mul 5 YC&ww4.c7.Y4!vA!WC(4/k3&yw4.c7.a4!vA!lF(4/r9&_w4.WO.oG!~O(3/_C&~w4.vW1.tY1.dT.bT.r\
W1#0!Wa1(7/0&xa4.iU.rW1.vW1.bT.dT!oY1!cc1(7/
card_nsmul_eq_zero 1 u4!n4/
card_nsmul_eq_zero' 1 l2$Zx1$xh4#0(1#1$arC$~Y5#2(1$ZZ5#2#1(2#0(3^^^/
card_nthRoots_subgroup_units 4 vD!uD/b3$sw8#D#E.z8.xB#7#1#5(7/6&~G#E#C.vF.XC!~G(5/z4&eC._6.Y7.j5!\
ZM!_L(5/
card_orderOf_eq_totient_aux₂ 8 sB$XvC#9.~4#2#6#7;bB8(6/Y4$ud4.kE!mF(2/m8$pc3.XN#4(2/B$k2$F$1.~J.L\
(3$K.YL._J.gL(3$igB#D._J(2!iO(4/g5&dP.~J.zS#0(3/U&pF.~J.zS!oU(3/V$on1/q1&cP$w1$1$1$e8.l6$bd9(5#2$\
w1$1$1$e8$lc1$1$yI.dW1#4(4.p6(5.p8.h8!qX1!mX1!gG!xO!cV(A/
cauchySeq_finset_iff_sum_vanishing 4 ~C$nk3.g4.u7#5.~7.aB.r5.h6(7/zJ$fs7#E#F.dT#1.bO#A.ZT;mW1A(8/\
9$~g6#F#C.kT.YU.gO!zW1(6/YO!Zv1/
cauchySeq_finset_of_norm_bounded_eventually 1 hQ&wx9.pN.vN$Y6$0$t8$W5.vN(4#6!kO!sO!gQ(7/
cauchySeq_of_controlled 2 zH$Y1.x6.d9!ZA!yH(4/0$Y1.f6.x6!p7!zH(4/
cauchySeq_of_edist_le_of_summable 2 ZM$x1.eG.hG!qG!YM(4/4$xh2$d2.j9.n9.h9.o3!dM$r_9#C#B.g9.e9(4(7/
cauchySeq_of_le_tendsto_0' 1 ~6&xl3.Y6#5.n6.W6#2!y6!u6(7/
cauchy_iInf_uniformSpace' 2 Z5.x4/i3$i3.c6._2!e8(3/
cauchy_product 21 sJ&kX8#H#F#E#D.sI#3.rI!rJ$up2#H.a8.eI.rI(4$_mC#H.eI#E.hJ.rI(5(A/o5&lX8#I#G#F#E$\
zi1#I#I#I,dp22#6.iM(6#6$cG#I$fZ1#I.XL(2.iM(3$cQ#I.XL#6.iM(4#5$Y1$e5#I.ZK,pd23$cG#I$jO#I$rO#I$lP#I\
$ff1#I.sM(2(2(2(2.iM(3(4$e5#I.ZK,pd23.iM(4$gk1#I.sM.XK.hN.iM(5&us7#I#G#F#E#4#0(6(4(A/vD&mX8#L#J#I\
#H.qc1#5!Xd1!~c1(8/cP$sB#T.W_1.yz1$okC#T.fw1.zy1!fW2.Wz1.uz1.tz1(7(4/q3&nX8#T#R#Q#P(4/s4&oX8#V#T#\
S#R#F#0(6/w2$K#V.kf2.sb2(3$zm3#W1,bb2H,sb2H&pX8#W1#U#T#S#0(5(4^/kG&rX8#W1#U#T#S.~t2#G#K!kv2(8/3&q\
X8#W1#U#T#S.qk2#I#K.wj2#G!rq2!Zy2(B/p5&sX8.hy2#8#7(3/d1&tX8.k_2#9#E#0.wY3(5/sB&vX8.mi3#C#1.lf3#H#\
B!hk3$dI#C#1(2.ok3(9/G&uX8#b1#Z1#Y1#X1.ue3.wf3.Wh3!dl3!zk3(9/m3&qQ#a1#Y1#X1#W1.tm3#M.Xm3!uo3$up2#\
a1.ql3.rm3.Xm3(4(9/sT&lX8#b1#Z1#Y1#X1$zi1#b1#b1#b1$y~1#b1$~x1#b1$de2#b1.qk4(2(2(2#P.~g3(6#P$cG#b1\
$fZ1#b1.ag3(2.~g3(3$cQ#b1.ag3#P.~g3(4#O$Y1$e5#b1.yo3$Y3#b1%0$u3#b1$a6#b1$rD#b1$qD#b1$oY1#b1.qk4(2\
(2(2(2(2(3$cG#b1$jO#b1$rO#b1$lP#b1$ff1#b1.qk4(2(2(2(2.~g3(3(4$e5#b1.yo3$Y3#b1%0$u3#b1$a6#b1$rD#b1\
$qD#b1$oY1#b1.qk4(2(2(2(2(2(3.~g3(4$gk1#b1.qk4.qe3.Xl4.~g3(5&us7#b1#Z1#Y1#X1#N#J(6(4(A/0&xX8#b1#Z\
1#Y1#X1.mh4#N.Wh3#0!mm4(9/XG&~X8#d1#b1#a1#Z1.dz4#N.uv4.dt4.wv4!kW5!fW5!fw4!h~4(D/A&_X8#d1#b1#a1#Z\
1._q4.cr4#N!zW5!qW5(9/g5&zX8.Wn4#D#F#4.Zc5(5/q1&yX8#b1#Z1#Y1#X1.eZ5#L$q~1#b1.oe3.zY4$y4#b1#b1#b1.\
db4$vu1$1#b1.mZ4.sf3.lh4(5$vu1$1#b1.mZ4.Xk3.lh4(5(6(4.ub4.WY5.YY5.dX5!jZ5;kc5F;ib5F!hZ5!wY5(G/j6&\
wX8#b1#Z1#Y1#X1.Wh3#N.ub4#L#P.za4.og4.hX4.rZ4.iY5.oX5$vu1$1#b1.mZ4.Xk3.lh4(5.xn4.in4.sW4#4#1!Za4!\
wX5!yi4!yo4!dZ4;ah5F!nm4!_d5!XX5(U/
cbiSup_eq_of_forall 5 n2#1#0(1/p2$oc4#6#4.V.g1!n2(5/x6.z3/e1$jkA#9.qB#5.YC(4/W3$mkA#9#8.wA.eG(4/
cbiSup_eq_of_forall_not 2 ~3!u3/i3!Z7/
cbiSup_eq_of_not_forall 3 W9!v8/s2!oB/i6$ljC#A.pG.kE.sE#4(5/
charP_of_injective_ringHom 1 lB!eB/
charZero_of_inj_zero 3 b6!_5/8&bQ#1!d6(2/Z9&wy1#6#2!jF(3/
ciInf_const 1 W4$j1$Zc1$er2#1(1$md3#1(1#3$xW6$vA#4(1#3$uv2#4#2(2#1#0(5^^^^^/
ciInf_le 1 t1$j1$Zc1$~c2#1(1#1#3|$sW2#3$_3#3$r2#3$yW2#3$ri2#3$zB#3#1(2(2(2(2(2$cY4#3#2#0(3(3#3$lf\
C$vA#5(1#4$tm2#5#3(2#2#1#0(6^^^^^^/
ciInf_unique 1 X4$j1$Zc1$er2#1(1$~zA#1(1#2#4|$nuB$vA#4(1#3$uv2#4#2(2#1#0(5^^^^^/
ciSup_const 1 v3!o3/
ciSup_eq_ite 3 d3#0/z1$oc4#5#4#3#1!d3(5/_1$kuB#5#4#3#1#0(5/
ciSup_le 1 Y4!X4/
ciSup_neg 2 e5$Y1.W4.u4!Z5#0(4/0$Y1.z3.W4!o4!e5(4/
ciSup_of_empty 1 v3!m3/
ciSup_partialSups_eq 1 aA$Y1.n9.e9!~9#1(4/
ciSup_pos 3 n1#0/U#1/Z1!h3/
ciSup_subtype 2 wC#0/v1$oc4#C.pA.dC.iD!wC(5/
circleIntegrable_iff 8 eH$jxB$0.y3$3$bR.pG#0#3(7/rF$rf4$3$tP$sg1$jh1$3$fx1$3$gx1$3$dO(2(2!mV(3.fQ\
$z1$quB.cQ#3#2#0(4$rx6(8/x5$uz2$3#9.ma1.Xb1.xY1,iED.YZ1(7/h3$pu2$3.lV(2/i2$Yx1$0$3.bi1.h5$tU(5/o6\
$iY1$3#8$t7.qP#6.iQ.rL(7/W2&le2.np1.hO.lQ.po1.nm1.pp1.iO!mq1!cp1$px1!vp1(B/r2$Y1$i7$0.os1._s1(3$i\
7$0#3._s1(3$cc4$0$W5$4!lt1#3!st1(6#2(4/
circleIntegral.integral_congr 1 ZB!wA/
circleIntegral.integral_eq_zero_of_hasDerivWithinAt' 1 eB$h7#9.z8.n9$guC#9.t6.h8.y8!cB(5(4/
circleIntegral.integral_smul 1 _O$h7#B.mH._I$ocA#8$3#B._6.eA#5#4.bC.eC(9(4/
circleIntegral.integral_sub_inv_of_mem_ball 6 rQ&jf7$G$3$yB.qN(3(1/y1&if7$c7$3$3$3.tA$a1$3$1$3.X8\
.xI.qI(6.Y9(6$G$3.zN$a1$3$1$3.dO.wI.qI(6(3$G$3$yB.rI(3!hS!sQ(5/m1&gZ3.tD!yT(2/uB!xf1/t1&lf7._f1.n\
g1#0(3/E&kf7$ouB$3$bR$Wh1$3$3$~m1.mA$e~9$3$~m1(2(5.qZ1#6#4(6.na1$z1.Yb1.va1.mZ1!Yi1!~d1!yc1!rh1(A/
circleIntegral.norm_integral_le_of_norm_le_const 1 f8&eP.a5#4$h8#3#0(5/
circleIntegral.norm_integral_le_of_norm_le_const' 5 mF$iY1$3#9$t7.mB#7.xD.~B(7/W2&pg1.yF.ZC.yD._F\
.bC!yG!aG$px1(8/s1&m7.bC#3.ZC!pI.dJ(5/0&og1.ZC.bC#3.ZE.yD.XC!eJ!mF!nH!WF(A/b9&qg1.oJ$h8.n1#1!bM(5/
closedBall_pi 1 m6$uxB#5#4#3#2#1#0#8#7(8/
closure_Ioi' 2 j8$Y1.o5.a7!n7!i8(4/1$x1.e4._3!Z5!k8(4/
closure_Ioo 2 lC$ay5#9.m9.W8#4!yB$k2.hA.WA!xA!jC(4(6/2$x1.k5.w4!f6!nC(4/
closure_ball 14 mM$h7#8.WM#2!gM(4/1$cO#8#8$S^.sB#2.zB!nM(6/k8$vF/Q$iH/1$suB$0.v2$4$mR!XV.O.n6$lxC\
$0$WI$Yw1!zV(4(8/~B$iY1$0#C$z6#B#A#3.ma1(7/j4&e~5#8(1/e2$x1.ao1.mn1!no1#5(4/1&f~5.kn1.bh1#8!yn1!r\
o1.en1(6/m2&g~5#4#9.tp1.ri1#1#0#2!cq1!Zr1(9/2&d~5.bh1#3#8!gr1(4/2&ew5.nf1.fi1.bh1#8!_h1!ir1(6/1&y\
P$jX3#C.od1$d3#C#C#C.XZ1.mf1#9(6#9(4$W9#C.pe1$y4#C#C#C.ja1$d3#C#C#C.XZ1.mf1#9(6#9(6(3#8!gf1!lr1(5\
/0$Y1.gd1.td1!fe1!mr1(4/
closure_compl 1 u2!l2/
closure_eq_uniformity 1 cK;YKF/
closure_prod_eq 1 ZB$i3.Y9.Y7!xA(3/
clusterPt_iff_lift'_closure' 3 zF$Zj7#6#4(2/I$hh7#6.zC#2.h8$oi7#6.c7.yC.f8#1!zF#0(7(5/1$k2.e7.m7!\
u7!nG(4/
clusterPt_lift'_closure_iff 1 z3$ri7#3#3#3#0.L.L;t3E;t3E(8/
codisjoint_hnot_left 1 r3$q4$am4#0(1#1$WY6$cW1#2(1$qi5#2#1(2#0(3^^^/
codisjoint_hnot_right 1 f1$q4$am4#0(1#1$oxB$cW1#2(1$qi5#2#1(2#0(3^^^/
coe_basisOfPiSpaceOfLinearIndependent 1 vA!mA/
comap_coe_nhdsLT_eq_atTop_iff 9 lF$~h1.a9.a9,nCH^$YY4#6(1(3/W3$wV.ZH.ZH,b5H^#1(3/uU$r3.yi1$c6,Yl1\
E,vk1E,um1E#9.mh1!en1(6(2/uB$r3.mw1$c6,mx1E,dx1E,oy1E#6.bv1!Xz1(6(2/r2#0/a5$W~B#D.oY2#B.zO#8.oa2.\
lZ2#4(8/r4#0/F$eiC#K.Xm1#F#4#A!Yg2!pf2(7/V$x1.bg2$s5$_a1.bg2#7(2$k2.bg2.ng2$kkB#K.Xm1#F#A(4!Zg2(4\
(4/
comap_uniformity_of_spaced_out 2 p5$k2$b3.y1.b3.o2.r3(4$H.v5.y1$dn1.x1(1.o2.q3(5$qkB.x1.q3.o2(3$~\
i7.x1.b2.n2.j2#2#1(6(4/z5$x1$R._9(1$R,Y9H(1|.c9$ipC._9.Y9(2!mB(4/
commRing_strongRankCondition 6 WM&hY2#7#6.rH!vL(4/pz3&do5#H#G$b4.za3.s~2.~f3.hg3#B$b4.za3.s~2.~f3\
.hg3$b4$nk4#H.mh3.za3.qa2.rh3.xh3.Xi3$nw3#H#H.s~2.qa2.ra2.ra3.ya3.ya3.cj3.hj3$i~3.bi2#H#H.di2.hj3\
.bi2,_i3H^.bi2,_i3H^.il3(8(B(8.mh3.Wm3$ok4#H.mh3.za3.qa2.rh3.xh3.Xi3$nw3#H#H.s~2.qa2.ra2.ra3.ya3.\
ya3.cj3.hj3$i~3.bi2#H#H.di2.hj3.bi2,_i3H^.bi2,_i3H^.il3(8(B(8$sj5#H.za3.qa2.xh3$nw3#H#H.s~2.qa2.r\
a2.ra3.ya3.ya3.cj3.hj3$i~3.bi2#H#H.di2.hj3.bi2,_i3H^.bi2,_i3H^.il3(8(B#B(6.qm3(6._i4(6.ig4(7.Wj4.\
jg4#0!no4(7/2&co5#H#G.Zi4.yn3.jg4!ri4!rp4(7/v3&hY2#I#H.uz3#1(4/1&eo5#I#H.tq4!yr4!ot4(5/hX1$si8#K#\
K.Zu4.Zu4.eZ3.eZ3.eu4.eu4.lu4.lu4.z_4#E(C/
comp_add_left 1 m2$j1$cj4#0(1#1#2$uuB$vL#3(1$dZ5#3#2(2#1#0(4^^^^/
comp_comp_symm_mem_uniformity_sets 2 ~I$ph3.vE._H.fI.XI!rI!_I(6/1$ph3.vE._H.XI#E!~I#7(6/
comp_mul_left 1 g2$h7#4.c1.i1!Z2(4/
comp_symm_mem_uniformity_sets 2 WA!~9/1$ph3.q5.~8.Y9#6!WA#1(6/
compact_covered_by_add_left_translates 1 hE$Y1.eC.jC!bD!gE(4/
compact_open_separated_add_right 2 We1!~d1/dF$Y1.ur1.os1!Zt1#0(4/
compareOfLessAndEq_eq_eq 2 Z8!~7/D$i3.u4.i3!f8(3/
compareOfLessAndEq_eq_gt_of_lt_iff_not_gt_and_ne 1 k4$i5.f2.k3.y1!X4!j4(5/
compareOfLessAndEq_eq_lt 4 l8$kA.v6!g8(2/i1$kA.q8!u9(2/3$ZR.~3.p2!~9#0(4/y1$nT.r3.p2!sA#0(4/
compareOfLessAndEq_eq_swap_of_lt_iff_not_gt_and_ne 1 wE!vE/
compare_eq_iff_eq 1 i4!b4/
compare_gt_iff_gt 1 w4!p4/
compare_le_iff_le 1 ~A$ZR.z8.n1$qF.r9$_6$os1$xm2(2(2$Xg4#5$r2#5$d5#5$z4#5$W3#5$X5#5#4(2(2(2(2(2#2\
#3!_A(5(4/
compare_lt_iff_lt 1 Z4!y3/
compl_bot 1 z4!s4/
compl_frontier_eq_union_interior 1 _4!r4/
compl_le_compl_iff_le 1 t5!s5/
compl_sdiff_compl 1 l5!e5/
compl_sup_distrib 1 c5!z4/
compl_symmDiff_compl 1 z6$sB#3.x1.d6!s6(4/
compl_top 1 f8$x1$to4#1.I,Y6F.k1.j1(5$i1#1.k1,a6F(3$rxB#1.I.g1.k1(4$WY6#1#0.j1(3(4/
completeLatticeOfInf._proof_1 1 l2$Y1.g1.c1$xe1.f1.c1#0(3#1(4/
completeSpace_coe_iff_isComplete 1 z3$i5.U.m1.Z1!z2!y3(5/
completeSpace_extension 1 ZZ2$qw6#K.hX2#1.bY2#0$wi7#J#K.aY2#G#4(5(6/
completeSpace_iff_isComplete_range 1 k4$i5.N.e1.W1!e2!j4(5/
completeSpace_of_isComplete_univ 1 j4$k2$oe2.x2.q3#1.a4(4$sk2,Y1F.x2$Ys3#4(1#1.Z4(5$pkB#4.Z4#1(3$\
gj7#4#1(2(4/
complete_of_proper 1 d7&8/
constantCoeff_xInTermsOfW 14 oJ$za1.Z6#6.h6.k6.x6.zE.cD(7/p2$io1.Z6#6.h6.k6(4/qJ$bW9#8$1.YA.tR#1(\
5/K$aW9#8$1.YA#9(4/e1$za1.ZA#8.kP.nP.~P.sd1.Zb1(7/h1$y_1.ZA#8.dS.iP.~P.qd1#1(7/V$y_1.ZA#8.dS.iP.~\
P.~a1.Yb1(7/Q$c6.mk1.pk1$bt1#3#1(2#0(4/5$WR#8.~b1.td1.ic1.vd1.rc1!xj1!bl1(8/X5$gq2$1$jU#9$di1$1$j\
U$ne2$1$ZM$g5$yp1$tg2$1$df2$lQ$lz1$kz1(5(5(3.Xb1!dq1(6/Z1&yb6#8#7.rc1.ic1!fq1(5/0&zx9#8#7.~d1.td1\
.vd1.ic1.hm1.bb1!vh1!ir1!ug1!cl1(C/e1&yx9#6#5.zH.hK.jK.tM.xH!gM!ZU!fO!mr1(B/0&xx9#6#5.xG.xH.zH!oJ\
!ss1(7/
continuousAt_congr 1 e4$dj7#8#7#4#2.o3#0#1(7/
continuousOn_iff' 4 ~I$i5.p1.t3.m2!o5!_I(5/x5$x1$F$S.~L.tJ(3.XM$eV.~L.tJ(2!pO(4/0$i5.WK.~L.tJ!nM!\
xO(5/0$i5.dJ.WK.tJ!hL!yO(5/
continuousOn_iff_continuous_domRestrict 1 ~4$xz5.S#4.j1#2.r1(5/
continuousSMul_inducedₛₗ 1 j3$myA#E#D#7.t2(4/
continuousWithinAt_iff_continuousAt 2 e5!X5/0$i5.~1.k3.n1!g4!e5(5/
continuousWithinAt_of_notMem_closure 3 c5$x1.q4.t3$XH.p4.s3!Y5(3#0(4/0$x1.t3.y3!c4!c5(4/9$k2.e1.v\
1!m2!m5(4/
continuous_circleMap 3 t3$tA$0$W7(2/i2$jM/Y1$tA$3$bR(2/
continuous_edist 4 s3$Xq4%2!i2(2/YC$yL$d2.ZB.nA$fH.x8!iE!uF.r9(8/0$WM.o9.aB.oA!yD!vF(5/_3$x6$d2.r\
A.oA$rE$d2$fH.r9.r9.qA.nA$_6$d2.r9(2$Xi6$d2.bG.lA(3(8(4/
continuous_generateFrom_iff 1 r3$gkB#4#3#2#1.L(5/
continuous_if 1 a4!Z4/
continuous_if_le 1 j9$qn4#G#F#9#8#6.r7.s7#2$ey4#G#9.r7!e9(4(9/
continuous_if_le._to_dual_1 1 j9$qn4#G#F#9#8#6.r7.s7#2$ey4#G#9.r7!e9(4(9/
continuous_induced_rng 1 Y4$kyA#4#6#5#2#3.Q#0#1$nyA#6#5.Q#1#3$_X1$yg2#6(1.Q(2(6(9/
continuous_list_prod 1 v5$j1$YA$pT$~u5#0(1$nx2#2(1$uk2#3(1$kq3#4#1$ll1#4$ml1#4$kl1#4#0(2(2(2(3#6#\
5#7||$z8#7(1#8$H#9$z8#9(1$kQ#9(1#1#0(5$an4#8#9#7#6#3#1(1(5||$vwB#9$dN#8(1#7#6$je4#8#5(2$hi2#8#4(2\
$We4#8#5$ll1#8$ml1#8$kl1#8#4(2(2(2#3(4#2#1#0(A^^^^^^^^^^/
continuous_list_sum 1 g5$py6#A#B#9#8.r4#2!e5(7/
continuous_multiset_prod 1 u7$j1$YA$pT$~u5#0(1$nx2#2(1$sk1#3(1$kq3#4#1$ll1#4$ml1#4$kl1#4$em4#4#0(\
2(2(2(2(3#6#5#7||$X2#7(1#8$H#9$X2#9(1$f5#9(1#1#0(5$an4#8#9#7#6#3#1(1(5||$xwB#9$dN#8(1#7#6$je4#8#5\
(2$qk1#8#4(2$We4#8#5$ll1#8$ml1#8$kl1#8$em4#8#4(2(2(2(2#3(4#2#1#0(A^^^^^^^^^^/
continuous_nsmul 1 W2$YA$nx2#0(1$ei4#1(1$in4#2#1$dp3#2$nW2#2$bx1#2#0(2(2(2(3$1$zwB$bz1#4(1$ub6#4#\
3(2$aZ5#4#2(2$ja6#4#3$dj4#4$Ym6#4#2(2(2#1(4#0(5^^^^^/
continuous_of_continuousAt_zero₂ 4 hZ1$fn6#J.nJ.dL.oL#7#2.oM(7/R$hn6#F#E.fJ.mJ.vX1#1.tM(7/aD$ym6#\
E#D.gG#C.wP.~d1(6/C!mn1/
continuous_of_le_add_edist 6 vH$yL$d2.sF#7$fH.vD!kG!uH.yD(8/n1$Xf1$d2.xE.qC.n1.vD!oI!gJ#B(8/0$yL$\
d2.yE.sF$fH.vD!kG!hJ.yD(8/V$yL$d2.sF#7$fH.vD!kG!uH.j9(8/Q$Xf1$d2.pJ.qC.n1.vD!oI!cL#B(8/0$yL$d2.qJ\
.sF$fH.vD!kG!dL.j9(8/
continuous_of_tendsto_nhds_zero 1 l9$lb4#D#D#9.j4.r7.b6.g6(7/
contraction_of_isPowMul_of_boundedWrt 13 sD&qd2.oB(1/x4$sG/Z2$sG/e2$uh6$0.fF!oI.mB!yM(5/i2$WD$1$t\
9$1$YD(2(2/r5$sG/W6&P.gZ1#7!ya1(3/3&mk8$a1$0$0$0.v9$a1$0$0$0.v9#7$E$0$0$0.o4.kA$G$0$P.iV(3(6(6.iV\
(6$a1$0$1$0.lT$a1$0$0$0.v9#7$E$0$0$0.o4.kA$G$0$P.iV(3(6(6#2(6$a1$0$0$0.v9#7$E$0$0$0.o4$E$0$0$0.o4\
.kA$G$0$P.iV(3(6.iV(6(6#7!fW1!eX1!bb1(7/Z3&aX1$a1$0$0$0.v9#7$E$0$0$0.o4.kA$G$0$P.iV(3(6(6.dS!~c1!\
ge1(4/w7$bh3#J#F.cR.hR#A#8#2(7/n2&f8#7.om1.of1#5!to1(5/3&nk8.pi1.xe1#7.of1$a1$0$1$0.if1$a1$0$0$0.\
v9#7$E$0$0$0.o4.kA$G$0$P.iV(3(6(6#2(6!ej1!wo1#0(8/0&u~1.xe1$a1$0$1$0.lT$a1$0$0$0.v9#7$E$0$0$0.o4.\
kA$G$0$P.iV(3(6(6#2(6$a1$0$1$0.lT.dS#2(6$a1$0$1$0.ue1$E$0$0$0.o4$a1$0$0$0.v9#7$E$0$0$0.o4.kA$G$0$\
P.iV(3(6(6.dS(6#2(6!yo1$Xc2$0$ao1$a1$0$0$0.v9#7$E$0$0$0.o4.kA$G$0$P.iV(3(6(6.dS#2(5(6/
contravariant_swap_mul_of_contravariant_mul 1 e3$q4#0#1$S||$Xr2#1(1$zz6#2#2#2#3$YY1#4#4#4$lz2#4$c\
m4#4$hm4#4#2(2(2(2#1#0(6^^#1(4$axB$jH#3(1#2$xq2#3#1(2#0(4^^^^/
convexOn_dist 1 _I$liA#5.d3#2#1(4/
convexOn_norm 4 yE$iY1$0#D$z6#C#B#4#8(7/Q$iY1$0#D$z6#C#B#3#6(7/q1&ne2.XF#3._B#4.u9.q9!aH!mG(8/2&m\
e2.vA._B.q9.xA.XF.u9.u8#4#3!yE!tF!qB!iH(D/
convex_Iio 3 _Q$na8#I.~7!pQ(3/f1!dS/s1!_T/
convex_ball 1 j7$Yn2$0.a7$rA.X4$qW1$0$g1$e1$6(4(5/
convex_iff_ordConnected 1 wB$k2.Y6$r1.m2.W6(2$jb2.W6.m2(2$glA#4#2#0(3(4/
countable_iff_nonempty_embedding 1 l2$if7.v1._1$ew7#2$1#0(3!k2(4/
covariant_flip_iff 1 w3$ae1.b1.R!o3(3/
covariant_swap_mul_of_covariant_mul 1 e3$q4#0#1$S||$Xr2#1(1$Z_6#2#2#2#3$YY1#4#4#4$lz2#4$cm4#4$hm4\
#4#2(2(2(2#1#0(6^^#1(4$cxB$jH#3(1#2$xq2#3#1(2#0(4^^^^/
csInf_le_of_le 1 z2$j1$~c2#0(1$I#1(1#2#3$sW2#4$_3#4$r2#4$lO#4$XD#4$Xu1#4#3(2(2(2(2(2#2(3$H#5$I#5(\
1$q1#5(1#3#1(5$b3#6$_3#6$r2#6$lO#6$XD#6$Xu1#6#5(2(2(2(2(2#2#3(4$ofC$vA#7(1$tm2#7#6(2#5#4#3#2#1#0(\
8^^^^^^^^/
csInf_singleton 1 X1$j1$er2#0(1#1$fxB$vA#2(1$uv2#2#1(2#0(3^^^/
csSup_eq_csSup_of_forall_exists_le 3 aB$XZ6#A(1/iP!ha1/K!Xb1/
csSup_le_csSup 1 r2$j1$~c2#0(1$I#1(1$I#2(1$st6#3$_3#3$r2#3$d5#3$z4#3$Xu1#3#2(2(2(2(2(2#0(3$dY1#4#\
2(2$b3$I#5(1$gD#5(1#3#2(4$dxB$vA#6(1$tm2#6#5(2#4#3#2#1#0(7^^^^^^^/
decidableEqOfDecidableLE._proof_2 1 r1$~e4#5.m1#3#2#0(5/
decidable_of_decidable_of_iff._proof_1 1 L#1!J(1/
decide_eq_decide 2 f3!Y3/f1!g4/
decide_eq_true_iff 1 n1$i3.F#1!f1(3/
decide_false 1 c1$YX1$s5#0$~f4(3/
decide_not 4 s3$iP.M#2#1(3/P$YX1#4.i1#1(3/~1$YX1.M#2$qF#4#1(2(3/H$iP#4.i5#1(3/
decide_true 1 e1$iP$Y5#0$ox2(3/
definition._proof_1._@.Mathlib.MeasureTheory.Measure.Typeclasses.Finite.1878421158._hygCtx._hyg.\
2 1 x3$k2.X1$uy4#2#1.W1(3$wo2.B.W1.s2(3$tdC#2#1(2(4/
definition._proof_2._@.Mathlib.Analysis.InnerProductSpace.PiL2.2921777918._hygCtx._hyg.2 1 oA$~p2\
#5.h2(2/
definition._proof_2._@.Mathlib.MeasureTheory.Measure.Typeclasses.Finite.1878421158._hygCtx._hyg.\
2 1 z2$fb3#2#1#0(3/
definition._proof_4._@.Mathlib.MeasureTheory.Measure.Typeclasses.Finite.1878421158._hygCtx._hyg.\
2 1 c2$oY6.8!Y2.M.P(4/
den_dvd_of_is_root 6 mW1$cO#A#A$S^,lSF#5#4#3(6/i1&oe2#D#B.wJ(3/q3&pe2#2.eM.gM#0$dI.eM#2(2(5/q2&qe\
2.eM#2.sc1#0!td1(5/q1$oh2#D.oI.wJ.ac1!xf1.qL(6/u1$joC#B.s5!kh1.rB(4/
dense_differentiableAt_norm 18 lY1$tA$0$W7(2/d5$tA$0$W7(2/i1$kw3$0$W7.xr4(3/bF$tA$0$W7(2/Z2$jM/oU\
&yl3$G$0$P#G(3#B$Y1$V$0$l2$0.nb4(2$m1$0%0$i2$0$u2$0.~Y4(2(2(3$G$0$t4$0$l5$0$m5$0$d6$0.Ws2(2(2(2(2\
#G(3(4$V$0$l2$0.nb4(2$m1$0%0$i2$0$u2$0.~Y4(2(2(3#G(4$p5$0.Ws2$e1.zs2#G(5#F(4(3/_B&zl3$s8.jw2.rw2$\
dF$zW3$0$0$g1$g1.~6.~6.a7.a7#M.zw2.Zw2.jw2.ax2$sD.jw2$X6.h8.iw2$0|._x2(3(2.gw2$id1.h8$0.iw2$0|$g1\
._x2.hy2(6(G#M.ny2$or4$zW3$0$0$g1$g1.~6.~6.a7.a7#M.zw2.Zw2.jw2.ax2$sD.jw2$X6.h8.iw2$0|._x2(3(2.gw\
2$id1.h8$0.iw2$0|$g1._x2.hy2(6(G#M.jw2$mn4$0$0$g1$g1.~6.~6.a7.a7#M.zw2.Zw2.jw2.ax2$sD.jw2$X6.h8.i\
w2$0|._x2(3(2.gw2$id1.h8$0.iw2$0|$g1._x2.hy2(6(G(4#E.kz2(6(3$s8.jw2$eg1.jw2.wa3(2$m1.jw2%0$i2.jw2\
$eG.jw2$Z8.jw2$a8.jw2$kP.jw2$Xa1.jw2.wa3(2(2(2(2(2(2(3(3#B!ka3!xa3(5/~2&_l3#B(1/w5&~l3.Zj3.uj4$W9\
#N.sj4#J(3.se3.Ye3#0#2#5(8/aI&Zd1#F(1/1&Wm3#E.gq3#F$s8.wn3.gr3$dF$zW3$0$0$g1$g1.~6.~6.a7.a7#P.or3\
.tm3.wn3.vr3$sD.wn3$X6.h8.Wn3$0|.ps3(3(2._m3$id1.h8$0.Wn3$0|$g1.ps3.Wt3(6(G#P.ct3$or4$zW3$0$0$g1$\
g1.~6.~6.a7.a7#P.or3.tm3.wn3.vr3$sD.wn3$X6.h8.Wn3$0|.ps3(3(2._m3$id1.h8$0.Wn3$0|$g1.ps3.Wt3(6(G#P\
.wn3$mn4$0$0$g1$g1.~6.~6.a7.a7#P.or3.tm3.wn3.vr3$sD.wn3$X6.h8.Wn3$0|.ps3(3(2._m3$id1.h8$0.Wn3$0|$\
g1.ps3.Wt3(6(G(4#H.fq3(6(3#0!XW4(6/k1&Xm3#E#K.qW4#3#5(5/T&Ym3#K.gq3#5#J(4/g3&Zm3#G(1/~B&am3.rm4.h\
i4.nk4!jn4!bl4(5/WL&bm3.tY5.pZ5.kX5.gc5.wY5.yY5#2#0!rc5(9/fR&cm3.na5.vk5.mo5.xk5.oo5#0(6/4&sP.Yp5\
.Yu5!fY6(3/
dense_iff_inter_open 1 q5!p5/
dense_pi 1 m5$k2.q1.b2!i2!c5(4/
derivWithin_of_mem_nhds 2 rC$t~B#8#7#8.r4.W5.f4#6.f2.q2._2#3#2#1#0(E/2$kr2.Y5#8.b5.q5.z7.Y6!rC.q6\
(8/
deriv_const_add 1 g9$kr2.w4#7.z4.i5.n8.v7!d9.i6(8/
deriv_const_add_id 1 y7$k_7#3#2#3.w3.d4.m4.j3#1$fXC#3#2#1(3(9/
deriv_eqOn 1 xB!qB/
deriv_mul_const_field 1 hK!YK/
deriv_sub_const 1 e9$kr2.u4#7.x4.g5.l8.t7!b9.g6(8/
deriv_zero_of_not_differentiableAt 1 lF!cF/
diagonal_dotProduct 4 f4$q~4#9#8#6.m1#4#2#1#0(8/8$qm1#8.l1.q1!f4.t1(5/8!o4/mD$c6$td1#7$qe4#7.hF$n\
y1#8#5#1.i6(4.~G.t6(5.~G(3.ZG$ve4#7.hF$ny1#8#5#1.i6(4.~G.t6(5$pm3#7.hF$ny1#8#5#1.i6(4.~G.t6!nH(6(\
4/
differentiableAt_inv 6 Yt1$zW4#8.uj1._k1.aq1.tk1.tk1!~s1$qq4#8.tk1(2(8/g3$clC#8.nk1#5#4.vk1(5/~6$\
aZ2$0$z6.gT.iT(4/q4&rl9.y~1.n~1.oX2.p~1!Zb2!ub2(6/0&xi2.y~1.oX2.n~1.p~1!Yc2(5/1&tC.f~1.w~1.ra2.n~\
1.p~1!jX2!ac2(7/
directedOn_iff_directed 1 a9!Z9/
directedOn_iff_isDirectedOrder 2 l7$x1$nb8.d4$gy7.d4#3$S.k4.n4(5(2.o4$bdC#3.d4.k4.n4(4#0(4/2!n7/
directed_comp_iff_of_surjective 2 X4$nx7#8#7#5#4#0(5/J.e5/
discreteTopology_iff_orderTopology_of_pred_succ 1 o5!h5/
discreteTopology_iff_singleton_mem_nhds 1 m5$i3.9.Z1!e5(3/
discreteUniformity_iff_setRelId_mem_uniformity 1 l3!e3/
discrim_le_zero 9 wO&ns7#B#A#9#8.aF#5!iI(7/oB&os7#B#A#9#8.XY1#6#5#0!hX1(9/z2&ps7#B#A#9#8(4/Z6&qs7\
#9#8#7#6.ih1#0#4$cG#9$fZ1#9.ze1(2.ah1(3$cG#9$jO#9$rO#9$lP#9$tO#9$gO#9.tg1(2(2(2(2(2#5(3#5$cQ#9.ze\
1.kf1.ah1(4$YlC#9$gO#9.tg1(2.Yh1#5(4$Xr1#9$fc1#9$zj1#9.t8(2(2#5#1(4(D/ri2&rs7#A#9#8#7.sk1#5#6#4.d\
k1#1!hn1!Yr1(C/d3&ts7#B#A#9#8#7.vx3#6#5#1!iz3(A/sA&ss7#A#9#8#7#6,vx3F#5#4.sk1;eW4E;jz3F(B/t1&vs7#\
A#9#8#7#6.me4#5#4#0!xf4(A/r2&ws7#B#A#9#8#7.uh4#6#5.qx3#0!ii4(B/
disjoint_assoc 1 u5$i5.c1.~1.h1!f3!t5(5/
disjoint_iSup₂_iff 1 x4$i3.X2.q2!p4(3/
disjoint_lift'_closure_nhds 1 r6$q6.j5$zr4#6.z2$zf6#6#5#2(3(3(2/
disjoint_nhdsSet_principal 3 e6!X6/0$i5.w2.y4.s2!i5!e6(5/0$i5.h1.w2.s2!r4!f6(5/
disjoint_nhds_atTop 1 e3$Y1.q1.X2!j2!X3(4/
disjoint_nhds_atTop_iff 2 k5$x1.e3.n3!X4!j5(4/X2$moB#4.k7(2/
disjoint_nhds_nhds 1 Z5$q6$K.w1.j2$YH.w1$mi7#6(1(2(3$zr4#6.j2$zf6#6#5#2(3(3(2/
disjoint_nhds_nhds_iff_not_inseparable 1 X4$XH.v1.n1!w3(3/
disjoint_principal_nhdsSet 2 v8!o8/2$i5.h1.c3.s2!~4!x8(5/
disjoint_right_comm 2 f3$Wb4#5#4#3.a1#0(5/d1$Wb4#5#4#3.e1#1(5/
disjoint_sdiff_self_left 1 Y3$YX7#3.L.P#2.Y1$qxB#3#2#1#0(4(6/
dist_add_add_le 1 i4&lc5.c2.k2.f2.n2.w1!o3!Y4!h4(8/
dist_dist_dist_le 1 Z3&oa4.i1.o1.l1.r1.W1!w2!X3!z1(8/
dist_dist_dist_le_right 1 Z3&fP.f1.Y1.V!Y3!t2(5/
dist_edist 1 W3&S.Y1.I!v2(3/
dist_eq_norm_neg_add' 1 Z5&b7.j2.f2.L!x4!f4(5/
dist_eq_norm_sub 1 x7&_2.L.d3.p1!x4!w7(5/
dist_eq_norm_sub' 1 x7&_2.L.d3.p1!x4!w7(5/
dist_le_norm_add_norm 1 z4&qY3.y3.e1.N.w2.g1!n4!r3!x4(8/
dist_le_pi_dist 1 y2$k2.t1.e2!k2!v2(4/
dist_lineMap_lineMap 1 gH$qoC#6#B#5#9#4.w9.mA(7/
dist_ne_zero 1 a2$oW8$0#3.M.W1#1#0!Z2(7/
dist_self_add_right 1 h6&oU.n2.v1.l4.n1!d4!a5!f6(7/
dist_smul₀ 1 t9&sfA.n5.q5.k6.X5.g6.v7!p7!g7!l8!k9(A/
dist_triangle4 1 Z3&xs2.m1.s1.v1.b1.p1!y2!Z2(7/
dist_triangle_left 1 r2&rY3.X1.d1.L.Z1!h2!q2(6/
dist_triangle_right 1 q2&dm3.Z1.e1.L.W1!g2!p2(6/
dist_zero_left 1 j3&b7.t1.p1.h1!b3!q2(5/
dite_eq_left_iff 2 n5$Y1.m1$r1.Z1.k1(2$pH.k1.Z1(2$kd4.O.m4#0(3(4/~2$qI.O.m4$qF#4#0(2(3/
dite_eq_right_iff 1 n7$wJ.Z1.d5$kd4#4.i4#0(3(3/
div_add_same 1 j6!c6/
div_eq_inv_mul 1 d4$j1$nr2#0(1#1#2$WuC$uC#3(1$yq2#3#2(2#1#0(4^^^^/
div_eq_mul_one_div 1 X5$jL#3.w1.M$xlC#3#2#1#0(4(4/
div_eq_zero_iff 1 e5$i3.m1.u1!W5(3/
div_inv_eq_mul 1 ~3$j1$Zd2#0(1#1#2$luC$uC#3(1$rc2#3#2(2#1#0(4^^^^/
div_le_div_iff_of_pos_left 1 rB$i3.u4.x4!jB(3/
div_le_div_iff₀ 1 pA!iA/
div_le_div_of_nonneg_right 1 r8$ed6#8.z2.~3.W3.i2!g5!q8(7/
div_le_div₀ 1 mB$ed6#C.n4.p5.q4.W4!_6!lB(7/
div_le_egauge_closedBall 4 aC!ZC/uQ$x1.Za1.XZ1!ja1!yc1(4/0$Y1.iZ1.XZ1!sZ1!zc1(4/0$Xf1$d2.qV.yT.ZV\
.jY1!_X1!_c1.oV(8/
div_le_iff_of_neg 3 qC$Yv3#9.d9.X8!oC(4/6!rC/e7$ef6#9.vE#3#2(4/
div_le_iff₀ 1 q7!j7/
div_lt_comm₀ 1 o8$Y1.o4$r1.w3.m4(2$pH.m4.w3(2!h8(4/
div_lt_div_iff₀ 1 nA!gA/
div_lt_div_of_pos_right 1 m8$~m3#8.z2.~3.W3.i2!g5!l8(7/
div_lt_iff_of_neg 5 vA$cy4#9.Z9$td8#9.l9#7!rA(4(3/j1$iW2#9.k8(2/S$_p2#9.fF$n5#9#9#9.yD.k5#2(6#3.k\
D!kC!ZD(7/a4$_p2#9.rE.hF#4.kD!eH!hG(7/S$_m3#9.zE._H#4.kD!aI!fH(7/
div_lt_iff₀ 1 o7!h7/
div_lt_iff₀' 1 r7$ym3#7#7.e2.e2#3.y2.o3#2$Xd6#7#6#5#4#3#2#1#0(8$iY6#7#6#5#4#3#2#1#0(8(A/
div_mul_cancel 1 g4$j1$nc1#0(1#1#2$ig4$uC#3(1$cc1#3#2(2#1#0(4^^^^/
div_mul_cancel_of_imp 4 h8#0!g8(1/H$hz8#6.W4.i6(3/s2$pyB#5#4#2#3#0(5/7!qB/
div_mul_cancel₀ 2 s4$bd3#4#3#2#0(4/A!u4/
div_mul_div_comm 1 x7$j1$nr2#0(1#1#2#3#4$kg4$uC#5(1$yq2#5#4(2#3#2#1#0(6^^^^^^/
div_mul_eq_div_div 1 e6$rnB#4#3#2#1#0(5/
div_mul_eq_div_div_swap 1 m5$j1$Zd2#0(1#1#2#3$utC$uC#4(1$rc2#4#3(2#2#1#0(5^^^^^/
div_mul_eq_mul_div 1 W6$j1$nr2#0(1#1#2#3$jg4$uC#4(1$yq2#4#3(2#2#1#0(5^^^^^/
div_neg 1 b4!z3/
div_neg_eq_neg_div 3 h7$h7#4$n5#4#4#4.n2#0.p4(6.f2$ef6#4.n1#0.e2(4(4/W2$h7#4.e3.k3!e9(4/V$k2.m9$K\
#4.d3.g3(3$lnC#4.b2.d3.g3(4!dA(4/
div_nonneg_of_nonpos 2 ZB$Yv3#8.q7.n6!XB(4/6!aB/
div_one 1 Y4!v3/
div_pos_iff_of_pos_left 2 k8$ylC#7.w2#3.a5.k2;c8E#4#0(8/G$i3.r3.t3!t8(3/
div_pos_iff_of_pos_right 1 eB$i3.r3.t3!WB(3/
div_right_comm 1 y6$j1$nr2#0(1#1#2#3$dh6$uC#4(1$yq2#4#3(2#2#1#0(5^^^^^/
div_self_le_one 1 Z8#0/
div_sub' 2 m8&tl9#5#4#3#1#2(5/W1&sl9#5#4$zi1#5#5#5$y~1#5$~x1#5$qX7#5.j7(2(2(2#2$Y3#5%1$xL#5$Ya8#5\
$rO#5.j7(2(2(2(3(6#2.m2.j6.j3.e4!l7!l9!n5!q8(C/
domain_nontrivial 1 t6$mz1#8.r3.h4$lf6#8.f4.o5!r6.r3#0(6(4/
dotProduct_add 1 y6$gaC#7#5.t6.v6.x6(5/
dotProduct_diagonal 4 Y4$q~4#9#8#6.o1#3#2#1#0(8/6$Xq2#8.n1.c1.t1!Y4(5/8!f4/eD$c6$td1#7$qe4#7.xE$n\
y1#8#5#1.a6(4.kG.k6(5.kG(3.pF$ve4#7.xE$ny1#8#5#1.a6(4.kG.k6(5$pm3#7.xE$ny1#8#5#1.a6(4.kG.k6!WH(6(\
4/
dotProduct_diagonal' 5 Y4$en8#9#8#6.o1#3#1#2#0(8/6$Xq2#8.n1.c1.t1!Y4(5/8!f4/~6$fl3#9#9$S^.c7#5#4#\
3(6/i6$et3#8#7#6.Y5.Y6#1#0(7/
dotProduct_single 5 g4$mj5#9.g1.o1#6#2#1#0#3(8/6$Xq2#8.Z2.b1.u1!g4(5/8!n4/u6$fl3#9#9$S^.f7#5#4#3(\
6/h6$et3#8#7#6.g5.l6#1#0(7/
dotProduct_sub 1 a8$w_B#5.m2.Z2.r2.t2$x1$td1#5.Z2$tt3#5#5#5.i4.r2$qc5#5$yd9#5$moA#5$suA#5$gl6#5.m\
2(2(2(2(2.t2(3(6(3$td1#5$tt3#5#5#5.i4.Z2.t2(6.r2(3$qzB#5.m2.Z2.r2.t2(5!s7(4(6/
dual_solid 1 _D$Y1.WB.rB!hC!zD(4/
dvd_abs 2 e4$i3.t2.v2!W4(3/g1$i3.t2.v2!j5(3/
dvd_and_not_dvd_iff 3 bH$h7#B.tG#8!_G(4/gA!iR/6!oR/
dvd_antisymm 5 dC!cC/P$x1.qA.WB!oB!WD(4/0$x1.t8.n7$hi1.r8._6.j7!~9(4!XD(4/n4$h7#E$n5#E#E#E$a7#E$e\
L#E.iF(2(2#B.lF(6#B$_v8#E.gF#B(3(4/i1$h7#C$n5#C#C#C$a7#C$nY2#C.e9(2(2.h9#5(6.h9!xI(4/
dvd_cancel_right_mem_nonZeroDivisors 4 s5&bO#5#4#2#3(4/2&bO#5#4#1#3(4/r2$uyB#7.d7#1#0#5#2(6/C$i3.\
n3.y2!q8(3/
dvd_geom_sum₂_iff_of_dvd_sub 5 xQ$Y1.fQ.xP!sQ#2(4/0$Y1.rO.mO!fP!xQ(4/N&re2#6#4#1.qE.nH$vu1$1.i7.u\
E.w2$1$n5,i7H,i7H,i7H,w7H$r8,i7H$1,i7H,s8H,nAH#0(6$r8,i7H$1,i7H,s8H,nAH$d1$1$1$1,i4H,d6H#0(6(6(6^\
(5.f8.pA!yH!oR!iR(B/f2$za1#6.i7.z8.g9.lA.s5.e6(7/u1$y_1#6.i7.s2.t7.lA#2.d6(7/
dvd_geom_sum₂_iff_of_dvd_sub' 1 zB!sB/
dvd_mul_of_dvd_right 1 u2$ph2#5.O#3#2.h1#1$vyB#5#4#2#0(4(7/
dvd_neg 1 u6$i3.k2.i3!m6(3/
dvd_of_mul_left_dvd 1 Y6$kf4#7.z2#5#4#1(5/
dvd_prime_pow 2 bM!aM/i1$x1.pM.uL!kN#0(4/
dvd_sub_pow_of_dvd_sub 10 zZ1$Y1.mV$r1.lV.nR(2$pH.nR.lV(2!sZ1(4/g2!dc1/bA$y_1#A.aS.bN.lS#1#7.vN(7\
/d1$y_1#A.aS.bN.lS#1#6.vN(7/o4$io1#A.aS.gS.mS(4/G!vs1/3&ys2#A#9#8.yq1.nh1.Zn1!js1!ys1(8/f4!dx1/O$\
~~7#A.xU.lR(3/B&zs2#A#9#8.~n1.tt1.wt1!fu1!by1(8/
dvd_zero 1 n2!e2/
edist_eq_enorm_sub 1 e6!X6/
edist_le_Ico_sum_edist 5 i7$WM.Z3.r5.o3!g7$ao3$d2$tr2.p5$~a6$d2$pO$d2$~J$d2$yM$d2$nr1(2(2(2$tr2$q\
r2(4.o3(5(5/e3$~T$d2.k9.x8$fH.q7!kA#0.~8(8/0$WM.a8.m9.W9!v9!rA(5/n6$kA.eF!ZH(2/n1!pI/
edist_le_coe 1 t3!m3/
edist_neg_neg 1 gB!ZB/
edist_nndist 1 w3!p3/
edist_pi_le_iff 1 j5$xu7#6.c4#4(3/
edist_triangle4 3 Y3$~T$d2.c1.m1$fH$YK$d2.I(2!y2!~2.f1(8/2!Y3/0$WM.q1.g1.o1!z1!b3(5/
edist_zero_right 1 d4!_3/
egauge_ball_le_of_one_lt_norm 10 jQ&c9.eO#4(2/x2$q6.wS$qF.vS$_6$g3.r1(2(2(2/M!~T/z7$qM$d2.~a1.jE.\
_E#0(5/mG$_f4#F#D#E#C#B.tk1#9(7/a1&nX5.zr1.xr1.zs1#3(4/6&xj6$W9#F.ws1$cG#F$jO#F$rO#F$lP#F$ff1#F$f\
c1#F$oX3#F,qs2B(2(2(2(2(2(2#1(3(3.iW2$G$0$t4$0$l5$0$m5$0$d6$0$z9$0$pA$0$b2$0$7(2(2(2(2(2(2(2.ys1(\
3.Xr1.dr1!qt1!jr1!ls1(8/xa1$Y1.vt2.Wu2!ju2!sy2(4/0$ZW2$d2._c1.fq2.ir2.Zp2!ty2!st2(7/V$er3.iz2(1/
egauge_eq_top 1 e7!a7/
egauge_smul_right 3 fL$hzB#A#9#8#7#6#4;yKA(7/q1$cN$d2._G.dG!rM.fG(5/WC$c6$~1$d2$tr2$t2$d2$d2$d2.o\
P.j9.n9(6.p9(4$~1$d2$tr2.j9$E$d2$d2$d2.u5.p9.n9(6(4$WbB.j9.n9.p9!~S!fT(5!_Y1(4/
egauge_univ 2 cH!WH/D$Y1.z5.v8!o9!pH(4/
egauge_zero_right 1 b8$xmA#6#4.r3.k4.a8#1#0(7/
emultiplicity_eq_coe 4 yA&u1#1(1/0$k2.m5.c6!j6!yA(4/0$zp2$_I.W4.x3.i5$em3#0!zA(7/a1!YC/
emultiplicity_eq_emultiplicity_iff 1 lB$ee4.t9.y9!sA!kB(4/
emultiplicity_eq_of_dvd_of_not_dvd 1 pA$r3.Y9#1(2/
emultiplicity_eq_top 1 y5!u5/
emultiplicity_eq_zero 3 bA!aA/G$i3.f5.c2!kA(3/t3;uAF/
emultiplicity_eq_zero_iff_multiplicity_eq_zero 1 o4!h4/
emultiplicity_le_emultiplicity_iff 9 aG$c6.zN.tN.qO#2#0(5/0$p4.t8#3.Y7!aG(2(2/a4!cK/f4$Wt1$1.jO(2\
/7$c6,zNF,tNF,qOF#1#0(5/0$p4.WL#2.Y7!yO(2(2/I$ZW2$_I$qz2.c9.t7.v7!lP$lbC.v7(1(7/bD#0#1!qc1(2/0$p4\
.aX1#6.XX1!sc1(2(2/
emultiplicity_mul 4 wB!vB/Z4$mk7#9#8#7#6#1#0#3(7/E$Y1.aC.vC$hi1.WC.tC.ZC!eD(4!iG(4/0$Y1.dB.aC!mC!\
jG(4/
emultiplicity_ne_zero 1 ~2$i3.R.d1!t2(3/
emultiplicity_neg 2 a6$p4.a3$_yB#4.y4.w5.m2#1(5(2/7$Y1.k1.b3!~3!h6(4/
emultiplicity_pow_self 1 n5$Y1.y3.a4$XH.x3.Z4!g5(3!m5(4/
emultiplicity_pow_sub_pow_of_prime 1 YG!xF/
enorm_eq_zero 1 m3!d3/
enorm_inv 1 t7!k7/
enorm_le_coe 1 h2$i3.P.f1!Z2(3/
enorm_le_iff_norm_le 1 o5;c5F/
enorm_ne_top 1 k1$pX3.F(1/
enorm_neg 1 v2!m2/
enorm_norm 1 _2!r2/
enorm_one 1 e3!~2/
enorm_zero 1 x2!q2/
eq_add_neg_iff_add_eq 2 j5!c5/y1$jL#5.x6#3!b7(4/
eq_add_neg_of_add_eq 1 r5$Y1.h2$f9#5.j3#2(3$Xd4#5#4#3#2#1(5#0(4/
eq_bot_mono 1 s2$ZC$~f2#0(1$x_3#1$WS#1$_R#1#0(2(2(2#2#3$oe2#4$WS#4$_R#4#3(2(2#0#1(4$uG#5#2$hl4#5$\
ls9#5$WS#5$_R#5#4(2(2#3(3(2(3$z_B$tS#6(1$yf2#6#5(2$W~3#6$WS#6$_R#6#5(2(2#4(3#3#2#1#0(7^^^^^^^/
eq_bot_or_bot_lt 1 f1$ZC$~f2#0(1$x_3#1$WS#1$_R#1#0(2(2(2#2$__B$tS#3(1$yf2#3#2(2$W~3#3$WS#3$_R#3#2\
(2(2#1(3#0(4^^^^/
eq_comm_eq 1 p1!i1/
eq_div_iff 1 l1$W_B#5#4#1#3#2#0(6/
eq_iff_eq_cancel_left 1 o1!n1/
eq_intCast 1 q3$_bA#6$2#5#3.K.l1#2(7/
eq_inv_mul_iff_mul_eq 1 n7$YA$Wv1#0(1#1#2#3$qY6$dN#4(1$vt1#4#3(2#2#1#0(5^^^^^/
eq_inv_smul_iff 2 n5!g5/t1$zr2#6.u5#2!a7(4/
eq_mul_inv_iff_mul_eq 1 o7$YA$Wv1#0(1#1#2#3$Xd4$dN#4(1$vt1#4#3(2#2#1#0(5^^^^^/
eq_natCast 1 X3$bcA#4$1#5#2$mx3#3#1(7/
eq_natCast'._f 1 cC$jL#A.W7.pA!~B(4/
eq_neg_of_add_eq_zero_right 1 e2$j1$zt5#0(1#1#2$K#3$d3#3#3#3$h3#3$XF#3$y2#3$o1#3$c1#3$xH#3#2(2(2(\
2(2(2(2#1#0(6$Y3#3%0$u3#3$o3#3$y2#3$o1#3$c1#3$xH#3#2(2(2(2(2(2(2(3(3$pY6$vL#4(1$YZ5#4#3(2#2#1#0(5\
^^^^^/
eq_nnratCast 1 j4!j3/
eq_of_div_eq_one 1 j5$j1$Zd2#0(1#1#2$K#3$zi1#3#3#3$y~1#3$~x1#3$sd1#3#2(2(2(2#1#0(6$Y3#3%1$xL#3$nf\
1#3$dA#3$XB#3$cR#3$sd1#3#2(2(2(2(2(2(2(3(3$j_B$uC#4(1$rc2#4#3(2#2#1#0(5^^^^^/
eq_of_le_of_not_lt' 1 y1$q4$Ww2#0(1#1#2$xO#3$vM#3$~R#3#2(2(2#0#1(4$R$WJ#4$gE#4$~R#4#3(2(2#1#2(4(1\
$i_B$cW1#5(1$uf3#5#4(2#3#2#1#0(6^^^^^^/
eq_of_powMul_faithful 1 eW2$eX3.Wq1.np1.Zq1.dq1#H#G!XW2#D(8/
eq_on_inv₀ 1 tA#0/
eq_or_eq_neg_of_abs_eq 2 k5$vw5#5.w1#2(3/9$vw5#5.w1.s3(3/
eq_or_eq_or_eq_of_forall_not_lt_lt 2 y9;p9F/X1;yAF/
eq_or_lt_of_le' 1 l1$q4$Ww2#0(1#1#2$xO#3$vM#3$~R#3#2(2(2#0#1(4$m_B$cW1#4(1$uf3#4#3(2#2#1#0(5^^^^^/
eq_ratCast 1 g4!g3/
eq_rec_constant 1 _3!n3/
eq_seminorms 1 lE!kE/
eq_singleton_bot_of_sSup_eq_bot_of_nonempty 2 t5!s5/3$Y1.t2.X4!t4!w5(4/
eq_sub_iff_add_eq 1 b5!_4/
eq_sub_iff_add_eq' 1 e5$ua7#4.z1.t1#1!Y5(5/
eq_sub_of_add_eq' 1 b7$jL#5.y1#3$mg4#5#4#2#1#3!p4(6(4/
eq_top_iff 1 m1$ZC$~f2#0(1$~Z2#1$WS#1$_R#1#0(2(2(2#2$rzB$tS#3(1$yf2#3#2(2$zZ2#3$WS#3$_R#3#2(2(2#1\
(3#0(4^^^^/
eq_zero_of_neg_eq 1 w7$jc2#6.o6(2/
eq_zero_of_zero_eq_one 1 r5$ea1#3.m1#0.h2!r4(5/
eq_zero_or_norm_pos 1 g5$x1$Z2.o4.v1(2.w1$hi1.o4.Y1.v1!u4(4$o_B$0$e1.u1.m1!d5(5(4/
essSup_ennreal_smul_measure 2 _4$lq8#7#5#2#1#4(5/9!~4/
essSup_map_measure_of_measurable 5 cD$fx5#G#K.YC#D.jB(5/0!cD/W2!dF/c1$ex5#L#K.zD.oF.jB(5/0!lG/
essSup_mono_measure 1 q4$fq8#9#7#5#6#2(5/
even_two 1 _3$~iB#1#0(2/
eventually_abs_sub_lt 1 bF$xi7#8.fB.fB,~CH^#0.dA!aF(6/
eventually_le_const_iff_forall_gt_eventually_lt_const 3 tU$Y1.vT.nT!oU#0(4/z8$tw5#D#D#E$b3#F,e4I#\
1#0(4^^$nz4#D#A(2(3/i4!Xi1/
eventually_le_limsup 1 t5!s5/
eventually_mem_of_tendsto_nhdsWithin 1 tB$vh7#6#7#4#1.gA#2#0$ssC#7#5#3#2(4(8/
eventually_norm_pow_le 1 i4$WD$1$t9$1$YD(2(2/
existsUnique_add_zsmul_mem_Ico 2 dF$qjA#9.o3#1.oA.jA(5/z3$iW2#9.e4(2/
existsUnique_add_zsmul_mem_Ioc 4 pA$tjA#9.o3#1.n4.u7(5/n2$zk6#9.e4.Z7!mB(4/2$XrB#9.k7#1.g7.Z7!mB!\
bD#4(8/x3$vm1#9.e4(2/
existsUnique_eq 1 _3$jWC#2#2$v9#3#0#1(3^#1(3/
existsUnique_zsmul_near_of_pos 2 oV&rV#4(1/W8!od1/
existsUnique_zsmul_near_of_pos' 2 h8$bh6#8.i4.j3!d8#1.Y5(6/P$vm1#8.i4(2/
exists_Ico_subset_of_mem_nhds' 1 nh1$Y7.ZW1.pW1$k2.ZW1$Q.xd1.zd1(2$akB#B.XV.pO(3!je1(4!mh1(4/
exists_Ioo_extr_on_Icc 4 hA$iy6#F#D#B#A#5#4(6/YH$fd6#Q.vP.kQ.xP,YRE!hR#2(7/nE$mz1#P#5#F$sf4#P#O#G\
#5#F#0(6(4/q4$mz1#O#8#E$sf4#O#N#F#8#E#0(6(4/
exists_associated_mem_of_dvd_prod 5 w8$qI.y3.y3,e8H^$f~8#6#0(2(3/u3$qI._6._6,q9H^!kA(3/Y7,wKF/q2$\
nZ5#D#1#7#6#0(5/_2$nZ5#F#3#9#8#1(5/
exists_associated_pow_of_mul_eq_pow 6 xE$rP#D.~9#A#2#9(5/h2$Zl4#C.r7.c9.a9!WH(5/sC!tT/WK!_n1/sK$Y\
1$K#U.bZ2$n5#U#U#U.ot1.kx1.iY2(6(3$K#U.aZ2.iY2(3$zlC#U.nt1._u1.ev1.kx1.aZ2.iY2#3(8$dn3#U.Xy1.ou1#\
1#5(5(4/5$x1.mv1.Yu1$zkC#U.ou1.rt1.lt1!ev1#7(6!wc2(4/
exists_compact_superset 1 iD$dmA#C#C$oB.WD#C.aD#5(4#7#1#0(6/
exists_div_btwn 5 qJ&ys7#B#A#9#8$ga3#B$xu3#B$Wr3#B$Xr3#B$hp4#B$bm4#B,vc1F(2(2(2(2(2.~D(3.b7#2$Y1.\
aE.cE.aF&xs7#B#A#9#8#6#5#3(7(4(8/y8&rV#2(1/gG&_s7#C#B#A#9#6#7$ga3#C$xu3#C$Wr3#C$Xr3#C$hp4#C$bm4#C\
.vc1(2(2(2(2(2.bd1(3.hB$nf4#C.mK.bd1$sz4#C.hA.bd1$qN#C%0$YR#C._N(2(3&xs7#C#B#A#9#7#6#4(7(5(4#4#3(\
B/4&zs7#C#B#A#9.dT.uJ.bT#7.hB#6!uV!mU!oX1!yi1(E/1$Y1.~J.wK$WU._J.vK.xJ!iO(4!Yj1(4/
exists_dual_vector 18 hQ&8/4$Y7.aP.dP&8&gP.xN._N(2(4/di1&hP,ia2F#4.ec1.bc1.tY1;ab2F;nc2F(7/ro1&iP\
.t_2.~y2.fz2#9#4.et2;ev3F(7/v1$Y7.pv3.sv3&jP#3#8#1#6(4&kP.e_2#8#3.Xr2(4(4/fD&lP.zY4#8.i_3#3.pf1!s\
a4(6/kF$Y7.aP.zt4&8&gP.~s4.kY1(2(4/nC&mP.is4.rs4,gZ5E.kY1.ku4.ks4!us4;da5E!uu4!Zu4(A/eN$qqA$0$0#G\
$0$g1$g1.Ze1$x2.cf1.nl4.el4(B/6&nP$ZX3.me5#G.pe5.ze5#4.vu5(6.wu5.bt5.ps5#0!du5!~x5(7/rB$Y7.aP.rd6\
&8&gP.bc6.Wi2(2(4/fB&oP.nl6.mh6.oe6.fo2!Ym6!jh6!_o6(7/q4&qP.fo2.oe6.Xr6.vs6#0!ct6!pt6(7/Y1&rP.fo2\
.oe6.vs6.Xr6#0!pt6!wu6(7/7$Y1.ar6$F$0.Xr6.fo2(3$g~9#L#K.Xr6.fo2(4!yu6(4/0&pP#L#K.rq6.Yr6.vq6!vt6!\
Zv6(7/d2&sP.ww6.xm6!bx6(3/qM&tP.id7._b7.ej7.pc7!Xj7!sj7!_n7(7/
exists_dual_vector'' 3 uE&cB.sC!hE(2/l4$n~9#6#5(2/7&rg1#6#5.i7.tG.xC!WH!eJ!nG(8/
exists_eq_left' 2 t2$hk3#3#1#0(3/J$i3.K.M!Z3(3/
exists_eq_or_imp 1 s3$i3.Q.X1!k3(3/
exists_eq_right' 2 r2$hk3#3#1#0(3/H$i3.K.M!~2(3/
exists_eq_right_right 1 z2$i3.P.S!r2(3/
exists_eq_right_right' 2 ~2$hk3#4#1#0(3/J$i3.P.S!h3(3/
exists_floor 1 r1$ie8#5.Y1#3#2(4/
exists_fun_of_mem_tangentConeAt 6 vL!uL/d1$c6.kG.kF!uG!WN(4/0$Y1.aB.kF!bG!XN(4/w8$eZC.f9.oU.~8.~A\
.uT!yV(6/_2!xY1/f8$ej7.W5#7.w8.~8.~A._8!~g1(7/
exists_glb_Ioi 1 iA!hA/
exists_hasDerivAt_eq_slope 1 vG&_x9#7#8.eA.o8.q8$G$0$P.lB(3#0$_5$0.zA.lB!wD(4(8/
exists_increasing_or_nonincreasing_subseq 1 w9&se2#2#8(2/
exists_integral_multiples 1 _7$_y1#D#B(2/
exists_lt_of_lt_ciSup 1 a5$j1$Zc1$xW2#1(1#2$md3#2(1#3#5|$e5#5$l8#5$r2#5$qH#5$fC#5$zB#5$oF#5#3(2(2\
(2(2(2(2#2$~XC#5#4$zM#5$fC#5$zB#5$oF#5#3(2(2(2(2#0(4(4$n~B$vA#6(1#5$__3#6#4(2#3#2#1#0(7^^^^^^^/
exists_lt_of_lt_csSup 1 w8$j1$xW2#0(1$I#1(1#2$dY1#3#1(2$e5#4$l8#4$r2#4$qH#4$fC#4$zB#4$oF#4#3(2(2(\
2(2(2(2#1$pL#4$zM#4$fC#4$zB#4$oF#4#3(2(2(2(2#2(3(4$o~B$vA#5(1$__3#5#4(2#3#2#1#0(6^^^^^^/
exists_maximal_of_chains_bounded 1 v2$ew6#3#2.v1$huB#3#2(2(4/
exists_mem_nhds_isCompact_mapsTo_of_isCompact_mem_nhds 2 oI$Y1.XH.xH!jI#8(4/9$Y1.r9.vB$_a8#C#A.X7\
.p9#0(5!xI(4/
exists_nat_one_div_lt 4 kE$Yd5#8.k6.o5!iE(4/k6$fhC#8.q6.iH.iB.yH.p5!kE#0$ixC#8.iI.o6.o5!qE!_E(6(9\
/0$x1.qF.XG!ZH!zK(4/0$Y1.nB.gC!XF!_K(4/
exists_nhds_half_neg 2 _Q$~gB#7#7#0#0.iM(5/n3$bjB.wS#9.dT#5.kT(5/
exists_nonarchimedean_pow_mul_seminorm_of_finiteDimensional 11 c7$ad2#6#5.f6.Y7.Z4(5/pI&Wx4#B#9._\
J!pP(4/qw1$na2#W1#V._h2.di2.si2(5/5&hR#V#T.nn2!lq2(4/f4$kcA#W1.yj2#3(3/b2$sG/2$jW1$0.sq2.uZ2.dv2#\
0!dx2(6/y9&vk2.u_2.pW3.xW3!jZ3!ya3(5/c3#5/k2&g5.dd3.dZ3.fd3#0(4/m7&Xx4.dd3.fd3.dZ3.zc3!xg3!ho3(6/
exists_norm_eq 4 h7$iY1$0#7$z6#6#5#3.h5(7/z1$iY1$0#7$z6#6#5.f5#1(7/k2&fo5.t6#3.v6.oA.e5$G$0$t4$0$\
l5$0$m5$0$d6$0.c8(2(2(2(2.qA(3$G$0$t4$0$l5$0$m5$0$d6$0.c8(2(2(2(2.e5(3!~8!f9!xA$_5$0.c8.pB#0(4!bB\
(C/J&rr4.l5.t6.v6#3!h7!uB(6/
exists_not_acc_lt_of_not_acc 1 w3$x1.b3.b2$XH.a3.a2!s3(3#0(4/
exists_open_nhds_zero_half 1 aB$XhB#7#7#0#0.~7(5/
exists_orthonormalBasis 2 ot1$sG/z_1$ue6#B.zF(2/
exists_pos_lt_mul 2 qF$Y1.lE.~D!lF#0(4/0$_z2#9#3.fC.v9.x8!qF!pD(7/
exists_pos_mul_lt 1 pJ$x1.~C.uD!zE!oJ(4/
exists_prop_congr 1 Z2#1/
exists_ratio_hasDerivAt_eq_ratio_slope 1 ia1&sY3.z4.W5.f5.d5(4/
exists_right_inv_of_exists_left_inv 5 w9$mf6#7.i9.k6!u9.c9#0(6/q3!kD/s1!bF/i2!kH/A!vH/
exists_square_le 2 n7$_p2#6.n5.X6#2.t5#0!k7(7/u1$c6$R$e5#5$l8#5._8(2#1.X5(4(1.Y9!e9#0(4/
exists_zero_lt 2 e9$jc2#7.l7(2/6$ynC#7.l7.b7!h9#2#0(6/
expChar_pos 1 l2&xS#2#0(2/
faithfulSMul_iff_algebraMap_injective 1 v7$i5.R.f3.W2!h5!u7(5/
fderivInnerCLM._proof_1 1 g2$p_7$0$yq3$0$iW4(2#4#2#0(5/
fderivWithin_inter 2 rG#0/j6$gXC#9#8#M#L#7#J#6#5#4#3#2#1#D#0#B#A(G/
fderivWithin_of_mem_nhds 1 ZA!y9/
fderivWithin_univ 1 qB$qb7.c3.k5.X5;hBF(4/
fderivWithin_zero_of_not_differentiableWithinAt 1 nB!eB/
fderiv_add_const 2 a9$aZ6#A#9#8.t2.p3.n2#5.h3.w3.b3.W5#1(C/L$aZ6#A#9#8.t2.p3.n2#5.h3.w3.b3#2#1(C/
fderiv_const_add 1 z9!q9/
fderiv_sub_const 1 tA!kA/
fderiv_zero_of_not_differentiableAt 2 vA$dX1.f9.t9!rA#0(4/7!wA/
fermatLastTheoremFour 6 _8&xw4.q6#8#0(3/0&ul9#F#8.q6#2!_8(5/w3$eh2/vR&vl9#C.jA#A#H#0(5/W3$sW1.Yf1\
.z1!ph1(3/Y9&wl9#G.Yf1#E#3#0(5/
fermatLastTheoremThree 8 vE$o~1/XT&~x9.cC#B#9#H#0(5/k6&Wy9.gi1#F#D#3#0(5/0$XY2.qk1.oj1.rj1!nl1!go\
1(5/j5&Xy9#3#8#1#7#6!ht1(6/eB&Yy9#J#H#7#3(4/t1&Zy9#K#I#8#4(4/Z1&ay9#K#I#8#4(4/
fermatLastTheoremWith_nat_int_rat_tfae 44 o5$bN.c4!n5(2/B$bN.e4!z5(2/B$bN.g4!f6(2/eA$cf7#4#3#2#1#\
M#5#0(7/f1&tfA,wW1D,zW1D.aE,oh1D$a1$2$1$2.X2$X1$2$u1.e4(3#H(6,wZ1D$a1$2$1$2.X2$X1$2$u1.c4(3#H(6.p\
7$a1$2$1$2.X2$X1$2$u1.g4(3#H(6.Z9.w8._8#1!tC!vB!nD!xD!fC!XD!rH!lH!iH(M/rD&ufA.qK$a1$2$1$2.X2$X1$2\
$u1.ZJ(3#K(6.wZ1$a1$2$1$2.X2$X1$2$u1.~I(3#K(6.oh1$a1$2$1$2.X2$X1$2$u1.XJ(3#K(6$a1$2$1$2.hP$w2$2.Y\
Q#8(3#K(6.lQ.oQ$a1$2$1$2.hP$w2$2.YQ#9(3#K(6.zW1$a1$2$1$2.hP$w2$2.YQ#A(3#K(6.wW1.WL.fL.aL!cO!qM!iN\
!iV!zT!aT!_M!mO!sN!xS!dV!uT!pU(T/W1$tN$2.YW1$hl1#8!hW1$ak2#0#K(8/n2&vfA.wW1.zW1.oQ#4!_Y1!aZ1(6/B!\
xJ/m5$u_3$2.dc1.WQ#K#3#8(6/6$u_3$2.dc1.WQ#K#3#A(6/t1&wfA.wW1.zW1.oQ.qK$a1$2$1$2.X2$X1$2$u1.ZJ(3#K\
(6.wZ1$a1$2$1$2.X2$X1$2$u1.~I(3#K(6.oh1$a1$2$1$2.X2$X1$2$u1.XJ(3#K(6.aL$a1$2$1$2.nc1$w2$2.jc1#8(3\
#K(6$a1$2$1$2.nc1$w2$2.jc1#A(3#K(6.fL.WL#4!cO!qM!iN!_d1!Zf1!gf1!sN!mO!_M!dV!xS(Q/9!dK/h3&xfA.wW1.\
zW1.oQ.oh1$a1$2$1$2.X2$X1$2$u1.XJ(3#K(6.qK$a1$2$1$2.X2$X1$2$u1.ZJ(3#K(6.wZ1$a1$2$1$2.X2$X1$2$u1.~\
I(3#K(6.fL.aL$a1$2$1$2.nc1$w2$2.jc1#A(3#K(6.WL#4!iN!cO!qM!zj1!_d1!gf1!_M!sN!mO!xS(O/E!lJ/e3$u_3$2\
.dc1.WQ#K#3#9(6/f1&yfA.wW1.zW1.oQ.oh1$a1$2$1$2.X2$X1$2$u1.XJ(3#K(6.wZ1$a1$2$1$2.X2$X1$2$u1.~I(3#K\
(6.qK$a1$2$1$2.X2$X1$2$u1.ZJ(3#K(6.WL$a1$2$1$2.nc1$w2$2.jc1#8(3#K(6$a1$2$1$2.nc1$w2$2.jc1#9(3#K(6\
.fL.aL#4!iN!qM!cO!go1!Zf1!mo1!mO!sN!_M!uT!dV(Q/Z3&zfA.wW1.zW1.oQ.oh1$a1$2$1$2.X2$X1$2$u1.XJ(3#K(6\
.wZ1$a1$2$1$2.X2$X1$2$u1.~I(3#K(6.qK$a1$2$1$2.X2$X1$2$u1.ZJ(3#K(6.fL.WL$a1$2$1$2.nc1$w2$2.jc1#9(3\
#K(6.aL#4!iN!qM!cO!zj1!go1!mo1!mO!_M!sN!uT(O/O$tN$2.YW1$hl1#A!hW1$ak2#2#K(8/5$tN$2.YW1$hl1#9!hW1$\
ak2#1#K(8/k1&_fA.wW1.zW1.oQ.oh1$a1$2$1$2.X2$X1$2$u1.XJ(3#K(6.qK$a1$2$1$2.X2$X1$2$u1.ZJ(3#K(6.wZ1$\
a1$2$1$2.X2$X1$2$u1.~I(3#K(6.WL.aL.fL#4!iN!cO!qM!go1!_d1!zj1!mO!sN!_M(M/n5$Y1.g_1.d_1!v_1#3(4/c1$\
jm1._y1$r_1#5(1(2/0$yy1.xy1.~y1!__1!bW2(4/C$jm1.Yz1$r_1#4(1(2/0$yy1.Wz1.Zz1!cW2!pW2(4/G$jm1.cz1$r\
_1#6(1(2/J$Y1.hX2.eX2!qX2#2(4/0$yy1.dz1.fz1!bX2!vX2(4/1$yy1.gz1.Zz1!wX2!pW2(4/E$F$2.kz1.V(3$hC,h5\
H&~fA,dz1H,~y1H#0$YI,a5H,_y1H;ZW2H(3$YI,a5H,cz1H;ZX2H(3(5(2^/J$Y1.nY2.kY2!wY2#1(4/0$yy1.kz1.mz1!h\
Y2!~Y2(4/q3$bm5.lZ2.nZ2!ic2!qc2(4/8$bm5.oZ2.qZ2!rc2!zc2(4/1$dm5.rZ2#H!_c2(3/p8&XgA.ik2.ah2.sb2.kk\
2.bl2(5/_1&XgA.lm2.ih2.kh2.kk2.bn2(5/W2&XgA.uo2.ih2.sb2.wh2.fp2(5/s6$Y1$i7$h1.sb2.nb2(3$i7$1.cz1.\
a5(3$eT$h1.hb2$Zg1.cz1(4$r_1#6(1(4/H$Y1$i7$h1.kc2.nb2(3$i7$1._y1.a5(3$eT$h1.hb2$Zg1._y1(4$r_1#5(1\
(4/a3$Y1$i7$h1.ih2.nb2(3$i7$1.md2.a5(3$eT$h1.hb2$Zg1.md2(4$r_1#7(1(4/t3&WgA$a1$h1$1$h1.mx1#7#I(6$\
a1$h1$1$h1.mx1#6#I(6.Yq2.ms2$G$h1$re1.cf2(3$a1$h1$1$h1.pq2$E$h1$h1$h1.gZ2.eh2$G$h1$re1.af2(3(6#I(\
6.X~2$a1$h1$1$h1.pq2$E$h1$h1$h1.gZ2.xh2$G$h1$re1.af2(3(6#I(6.gx2$a1$h1$1$h1.pq2$E$h1$h1$h1.gZ2.nh\
2$G$h1$re1.af2(3(6#I(6.ff2._e2#1!Xt2!j~2!sx2!yp2!bx2!oX3!u_2!zn2(L/qA!ki3/
fermatLastTheoremWith_of_fermatLastTheoremWith_coprime 6 mC$bn7#E#B#8.~9(4/zS$ft6#K.kT.nW1.dW1#6!\
bX1!jf1(7/6$Y1.ZU.mT!lU!qf1(4/~2!qi1/e2$un2#K.WM.Xj1.ah1.dh1(5/s2$te1#K.sg1.fl1.Zj1.il1.bj1!Xn1!q\
n1(8/
finAddFlip_apply_mk_left 3 Y8$_J#9#9$S^.q3#5#4#3(6/wJ$Y1,yDB$F$1$y6#7,xDC(2$y6#6,xDB(2(3$js4#7#6#\
5,xDC,xDB(5#2(4/Q$Y1$F.Y1.Z2.o2(3$F.e1.Y2.n2(3$_r2.e1.Y1.z1.Y2.n2(5!sS(4/
finAddFlip_apply_mk_right 5 u8$_J#9#9$S^.g4#5#4#3(6/wJ$Y1,oEB$F$1$y6#7,nEC(2$y6#6,nEB(2(3$js4#7#6\
#5,nEC,nEB(5#2(4/u1&aW4#2#4#3#0(4/N$ly1.c1.X2.c3!zU(4/1$Y1$F.X1.Y2.d3(3$F.d1.X2.c3(3$_r2.d1.X1.y1\
.X2.c3(5!aV(4/
finEquivMultiples._proof_1 1 j2$j1$af1#0(1#1$v6$pqB#2#1#0(3(1$tl3$vL#3(1$pf1#3#2(2#1#0(4^^^^/
finEquivMultiples._proof_2 1 xP$j1$af1#0(1#1$fk2#2#1#0(3$v~B$vL#3(1$pf1#3#2(2#1#0(4^^^^/
finEquivMultiples.match_1 1 ~D#0$y6.o6#2(2$jZ1.o6#2(2#1(3/
finEquivMultiples.match_3 1 rD#0$y6.e6#2(2$jZ1.e6#2(2#1(3/
finEquivMultiples.match_5 1 wC!jC/
finEquivPowers._proof_2 3 n4$tl3#4#3#2#0(4/pG$tl3#C#B#A.bK(4/D$tl3#C#B#A.eK(4/
finEquivPowers.match_1 1 dE#0$y6.s6#2(2$jZ1.s6#2(2#1(3/
finEquivPowers.match_3 1 zD#0$y6.i6#2(2$jZ1.i6#2(2#1(3/
finEquivPowers.match_5 1 gD!zC/
finProdFinEquiv._proof_1 1 n4&tY3.h1#1.y1#2!x3!m4(6/
finProdFinEquiv._proof_2 3 m5&tY3.b2#3.i2#4!w4!l5(6/k1&tG,f6F#3;v6F(3/r4&em3.XB.sA.wA!mB!gB(5/
finProdFinEquiv._proof_3 1 uA&bW4.T#1.k1(3/
finProdFinEquiv._proof_4 1 s2&ul4.V.Z1!l2(3/
finProdFinEquiv._proof_5 1 y4&tY3.W2#1.d2#2!c4!x4(6/
finProdFinEquiv._proof_6 1 x4&tY3.l1#2.s1#3!b4!w4(6/
finRotate_apply 1 nJ&tg1#3#6!fH(3/
finRotate_of_lt 4 a2.m5/Y3&wu8#1#2#0(3/Z1$u~B#2.R#1#0.m5.X5(6/N!q6/
finSuccEquiv'_above 1 f5!Y5/
finSuccEquiv_symm_some 1 y1$yj7#1.p1#0$zj7#1#0(2(4/
finiteMultiplicity_iff_emultiplicity_ne_top 2 k4$Wt1$1.e4(2/C$Y1.T$r1.S.D(2$pH.D.S(2$x1$F$S.S.D(3\
$r1.S.D(2$eV.S.D(2!r4(4(4/
finiteMultiplicity_mul_aux._unary 13 bv1$uk5#O#N#L#K#H#E#0(7/_4&ki1#C#0(2/t9$fz9#V#U#S#R(4/h4$Zy3\
#F#3(2/j2$j_2#V.yb2#S#F(4/vJ$k6$F$1.wX2#E(3$F$1.uX2.gw1(3.yo2$pQ#E.a3(2$F$1.wX2#E(3&wX2,uX2H#F#0(\
3^$F$1.uX2.gw1(3&kX5,uX2H#F#0#3(4^(6/g5$hX1$1$e8$WP$bf2(4/a1$lb1.be3.a3#0(3/eA&ki1#B#0(2/b3$Zy3#E\
#3(2/w1$j_2#V.yb2#S#E(4/sB$k6$F$1.g~1#C(3$F$1.e~1.gw1(3.ax3$pQ#C.a3(2$F$1.g~1#C(3&wX2,e~1H#D#0(3^\
$F$1.e~1.gw1(3&kX5,e~1H#D#0#2(4^(6/~C!Wn4/
finprod_cond_ne 2 b5$sy2#8#3#1#4.w3(5/~1$pv4#8#7.s3#5#1(5/
finprod_eq_mulIndicator_apply 1 u5$Zz2#4#4$S^,W5D#2#1#0(6/
finprod_eq_prod 1 b5!_4/
finprod_eq_prod_of_mulSupport_subset 1 xH!YG/
finprod_eq_prod_plift_of_mulSupport_subset 1 y6$x1.~5.d6!u6#0(4/
finprod_eq_prod_plift_of_mulSupport_toFinset_subset 2 aC$x1.oB.dA$XH.nB.cA!WC(3#0(4/0$x1.dA.nA!YB\
!aC(4/
finprod_eq_single 1 ZB!yA/
finprod_mem_empty 1 c5!z4/
finprod_mem_eq_prod_of_inter_mulSupport_eq 5 q7!p7/s1$Y1.k4.t8!c9#1(4/1$Y1.e5.x7!b8!i9(4/F!o7/H$Y\
1.t4.x4!X5!kA(4/
finprod_mem_range' 1 _8!t8/
finprod_mem_union' 2 vA$zq3#8#4#3#2(4/r1$zr2#7.eB.Y4!eC(4/
finprod_mem_union_inter 2 s4$vw2#7#3#1(3/Z5$vw2#A#5#3(3/
finprod_of_infinite_mulSupport 1 l5!e5/
finprod_one 1 y8!r8/
finrank_eq_zero_of_basis_imp_false 2 nB!eB/0$dwB.hA.hA$kG^.h2.n2#2!nB(6/
finrank_euclideanSpace 2 _9$ue6#2.Y1(2/T&o2$kv8#2.m4.b1$~t9#3.b2#3$Wp5#3,b1H(2^(3$yt9#3#2#2.b1$Wp\
5#2.b1(2.p3(6(5.w3$iv8#2.H.b1$tj6.H$YWB.y1.m4.t2(3(2$aWB.y1#2.m4.b1.t2.q3(6(5!WA!xA(5/
finrank_euclideanSpace_fin 1 f5&o2.r4#0$jv8#2.F.Z1$bU.F$ZWB.w1.E#3|.t2(3(2$bWB.w1#2.E#3|.Z1.t2.q3\
(6(5!~4!y4(5/
finrank_span_eq_card 2 rB$Y1.dA.YB!mB#0(4/3$x1.c6.k6!z6!uB(4/
finrank_top 1 q5&Y1.X4.d4!h5(3/
finsum_eq_finsetSum_of_support_subset 1 u8$YWC#5#4#3#2#1#0(6/
finsum_eq_single 1 rB!kB/
finsum_eq_sum 1 b5!_4/
finsum_eq_sum_of_support_subset 1 xH!YG/
finsum_eq_sum_plift_of_support_subset 1 y6$x1.~5.d6!u6#0(4/
finsum_eq_sum_plift_of_support_toFinset_subset 2 aC$x1.oB.dA$XH.nB.cA!WC(3#0(4/0$x1.dA.nA!YB!aC(4/
finsum_eq_zero_of_forall_eq_zero 2 g3$XWC#3#4#2.g1.q2#0(6/E!m3/
finsum_mem_congr 1 u3$WWC#8.~2#7.Z3.d3!t3(6/
finsum_mem_empty 1 g5!X5/
finsum_mem_eq_sum_of_inter_support_eq 5 q7!p7/s1$Y1.k4.t8!c9#1(4/1$Y1.e5.x7!b8!i9(4/F!o7/H$Y1.t4.\
x4!X5!kA(4/
finsum_mem_image' 2 aU$Y1.oS.iT!~T$c6$R$efA#7.mS(2(1.iT$dlA#7.mS(2#0(4(4/8!cU/
finsum_mem_range' 1 _8!t8/
finsum_mem_singleton 1 W6!v5/
finsum_mem_union' 2 vA$zq3#8#4#3#2(4/r1$zr2#7.eB.Y4!eC(4/
finsum_mem_union_inter 2 s4$vw2#7#3#1(3/Z5$vw2#A#5#3(3/
finsum_mul 4 r5$mf4#5.W4.Z3#1#0(5/i1$mf4#6._5.X3#2#1(5/v5$dZ6#7#6.o8#3$c6$R$og2#7,oBF(2(1$kp5#7,o\
BF(2$xq5#7,oBF(2#0(4(5/8$lf4#6._5.s8!yC#2(5/
finsum_of_infinite_support 1 l5!e5/
finsum_option 8 X5$bfB.b3#4.n2#2.X2(5/x7$Zz2#9#9$S^.l8#5#4#3(6/j7$zvB.b3#5|.b3#5|#5^.j5.l5.f7!gK(\
6/l4$zr2#4.p7.e6!rO(4/1$la2#4.w5.~5.~5.e6.p7$xr2#4.~5(2!xO(8/n2$q6.WQ$me1#6#0(2(2/F$kA.iP!wR(2/I$\
ofA.b3.m3#0.eP(4/
finsum_sum_filter 3 n9!m9/_8$k2.xC$H#D.lC$b1.lC#D.oC(3.uC#5(5$pz5#D#5.uC(3$k2$H#D.lC$b1.lC#D.oC(3\
.uC#5(5.mD$zhB#C#D#9#8#7#5(6!lI(4(4/~1!fK/
finsum_zero 1 W9!v8/
finsuppTensorFinsupp_apply 3 bp3$meC.Xh1.gj3.kn3.Xk3.qn3.kh3.ek3!po3(8/k8$uq4.ul2.yv3._t3!lx3(4/s\
3$uq4.cq1._x3.Yp3$vxA#N#H#L#K#G#E#F#D.sr3(9(4/
fn_max_add_fn_min 1 g4!Z4/
fn_max_mul_fn_min 1 o4$j1$q4$XA#1(1$Xr2#1(1#3#3|#4#5$cWC#6$jH#5(1#4$xq2#5#3(2#2#1#0(7^^^^^^^/
fn_min_add_fn_max 1 i8!e8/
fn_min_mul_fn_max 1 t8$j1$q4$XA#1(1$Xr2#1(1#3#3|#4#5$dWC#6$jH#5(1#4$xq2#5#3(2#2#1#0(7^^^^^^^/
forall_apply_eq_imp_iff 1 p2$i3.K.O!h2(3/
forall_eq' 2 g2$hk3#3#1#0(3/K$i3.F.H!t2(3/
forall_eq_apply_imp_iff 1 p2$i3.K.O!h2(3/
forall_eq_or_imp 1 f3$i3.L.S!X3(3/
forall_prop_domain_congr 1 t3$fWC#7#5#1#0(4/
forall₂_true_iff 1 x1$i3.A$Y5!p1(3/
forall₃_true_iff 2 b2$wjB.C.5(2/D$i3.I$Y5!h2(3/
four_mul_le_sq_add 5 vE$vn2#8.x4.w7.w7._9(5/h1$aw1#8.pC.ZE._7.ZE._7$a~5#8.u9.w7#1#0(5$a~5#8.u9.w7\
#1#0(5(8/3!eG/u1$YrB#8._7.g8.p6.c4!nH!yH._7(8/_1!yJ/
frobenius._proof_1 1 v1$bN#1!u1(2/
frobeniusEquiv._proof_1 1 X1$lk4#1#1.D.D(4/
frontier_eq_closure_inter_closure 1 f4!Y4/
frontier_eq_inter_compl_interior 1 f5$qWC#2#1.X1(3/
frontier_ge_subset_eq 2 nM$rz5#E#B.nB.~8(4/B$vX6.uA.uA,uAH^.zA.qB.aC!yM(6/
frontier_le_subset_eq 2 nM$rz5#E#B.nB._8(4/B$vX6.uA.uA,uAH^.zA.qB.aC!yM(6/
gcdMonoidOfGCD._proof_1 1 k4$oh2#6.u3._1#1!T#0(6/
gcdMonoidOfGCD._proof_2 5 c6$oh2#7.e5.h5#0!w5.v3(6/g3!e9/_2!lC/h6!sI/1$ly3#A.uD.hB!mH.rC.rG!zI(7/
gcdMonoidOfGCD._proof_3 1 c2$oh2#5.d1.g1#1!Q#0(6/
gcdMonoidOfGCD._proof_4 1 o2$oh2#4.M.q1.o1!c2#0(6/
gcdMonoidOfGCD._proof_5 1 f4$zWC#5#4#2#1#0(5/
gcd_eq_zero_iff 1 cF$sl3#7.o4.~C!bF(4/
gcd_isUnit_iff 1 hC!aC/
gcd_mul_dvd_mul_gcd 2 eJ$azB#F.bG#9#7#C#0(6/a1$YzB#F.kI#9#7#C#0(6/
gcd_pow_left_dvd_pow_gcd 2 d3$ph2#5.T.a2.m2.f2!_2!c3(7/G$ph2#5.T.a2.f2.k2!d3!t3(7/
gcd_pow_right_dvd_pow_gcd 5 p5$x1.y4.k3!l5#0(4/c4$tv4#8#7#6.o6.e9(5/k5$tv4#6#5#4#3.WF(5/l5$ykC#8.\
oF.gJ.~H.eG#0(6/0$ph2#8.oF.~G.hJ.WI!zJ!vK(7/
ge_antisymm_iff 1 w1$~e4#4.Z1#2#1#0(5/
generateFrom_eq_prod 1 x6$gX2.c6.Y5.q2!q6(4/
generateFrom_pi_eq 1 yc1#0/
generateFrom_prod_eq 2 xP$hp8.nF.gJ._K$ZkA.hF.kF.sI.dJ#E#D#8.~J#6!qE(A(4/ZJ$cp8#F#E.yg1.~g1#7#3!l\
i1!yi1(8/
geom_le 3 _6&_s2#3.e4(2/z2&nr2.a8.Z3#4.e3$kW1$0$d7#4#0(4(5/7&rK.a8.e3#4.Z3!y9(5/
geom_sum_eq 2 k5$kA.u2!f5(2/p8$Y1$K#5.w6$zi1#5#5#5$y~1#5$~x1#5$de2#5.rD(2(2(2.n8.q8(6(3$K#5$n5#5#\
5#5$a7#5$nY2#5$rD#5$qD#5$oY1#5.rD(2(2(2(2(2.w6.q8(6.n8(3$_zB#5.rD.w6.n8.q8#0(6!cC(4/
geom_sum_inv 12 s9$Y1.n5.z6$XH.m5.y6!w7(3!r9(4/0!s9/_W1!rg1/qA$W~1#9.pG.lj1#7.qp1(5/c1$dZA#9.oG.q\
o1(3/A$W~1#9.pG.ro1.jb1.xo1(5/X1$lg2#9.pG#7.qo1.jb1(5/_1$Y1$K#9$n5#9#9#9,mQF.qo1.jb1(6.hn1(3$K#9.\
qo1$n5#9#9#9,mQF.hn1#7(6(3$af8#9.YH.qo1#7.hn1$ad3#9.XH#7#5(4(6$qnC#9.rG.dn1.cm1#7(5(4/m3$W~1#9.pG\
.Yy1.cm1.xo1(5/S$lg2#9.pG#7.xo1.cm1(5/Q$tnC#9.ur1.dn1.cm1(4/m8$Y1.ue1.he1!Zf1!td2(4/
geom_sum₂_self 3 a8!x7/t2$Xl2#1.r7!xA(3/i3!YE/
geom_sum₂_with_one 1 w8!p8/
getElem?_eq_none_iff 2 b8$nT.f5.a5!j6#0(4/l2$ZR.f8.a5$hi5#7.i2(2$qF.l4#0(2(4/
getElem?_eq_some_getElem_iff 1 a4$ud4.Y2!q3(2/
gt_mem_nhds 1 s1$ZC$yg2#0(1$bg2#1(1$Z~3#2#1#0(3#3#4$pe2#5$cg2#5#3(2#0#1(4$vhC$tS#6(1$vm2#6#5(2$zf\
2#6#4(2$ge4#6#5#4#3(4#2#1#0(7^^^^^^^/
gt_trans 1 i1$j1$rN#0(1#1#2#3$e5#4$l8#4#3(2#1#2(4$e5#5$l8#5#4(2#1#2(4$ae6$vA#6(1$oX1#6#5(2#4#3#2#\
1#0(7^^^^^^^/
half_le_self_iff 2 j8$ij1#5._2#3!h8(4/_4!bD/
half_lt_self_iff 3 ~C$Yv3#5.W8.q1!rC(4/Z1!yD/1$i5.v3.~4.b4!l8!aE(5/
hasDerivAtFilter_iff_tendsto_slope 4 ~P!_P/aH$p4.oY1!yg1(2/n5$k2.Xi1$td1#8.wU#4(3$quC#8.hR.dS.wU#\
4(5!mm1(4/i4$cwC#6.Z7.Z2!sp1#8.w5#2.d7(8/
hasDerivAt_iff_tendsto_slope_left_right 2 f2$zt3#8#7#6#5#4(5/y6$i3.j2.~4!_8(3/
hasDerivAt_iff_tendsto_slope_zero 1 YN$i3.lB.yG!wM(3/
hasDerivAt_integral_of_dominated_loc_of_lip 6 ie1$xC$0$~9(2/X1$Yd1.wO(1/k2&cy6.fZ1.Xb1.xO.XV!yh1!\
_c1(6/1&by6.nW1.XV.xO.~U!_h1!iY1(6/cP$zf9#O,ft2F#G(3/_s1$x1$f9#R.ct3.at3(3$f9#R$yi1#R#R#R.lx3.ct3\
.Zt3(6.Xr3(3$xY6#R.bz2.ct3.Xr3.Zt3(5!Xx3(4/
hasDerivWithinAt_Ioi_iff_Ici 1 Z7!y6/
hasDerivWithinAt_iff_tendsto_slope 2 h9$Zo2#8#0.g4(3/c1$vgB#8#0.y6(3/
hasFDerivAtFilter_const 1 YD$Y1$f9#6.l9$cD#6%0$iD#6$hd3#6$~a2#6$Yb2#6$jW2#6.a6(2(2(2(2(2(3(3$f9#6\
.g6.k9(3$ng4#6.a6.g6.k9(4!bC(4/
hasFDerivAtFilter_iff_isLittleOTVS 1 jQ$n_7#D#C#B#A#9#8#7#6#5#4#3#2#1#0(E/
hasFDerivAtFilter_iff_tendsto 3 iW1$xn3#7.xF.lP.oP!ZW1(5/r1$og4#A._E.kP.nP#0(5/m4$p4.rQ!hc1(2/
hasFDerivAtFilter_sub_const_iff 1 kB$i3.c6.g6!cB(3/
hasFDerivAt_iff_isLittleO_nhds_zero 3 iO$XbB#8#8#5#8.vA.zA.uC.wC.uJ.aK(A/r9$mg4#6.W7.fV.pQ.~O!uX1\
(6/X1$i3.rN.qA!yY1(3/
hasFDerivWithinAt_insert 1 l9$ZoC#F#C#3#5#2#4#1(7/
hasFDerivWithinAt_insert_self 1 ZN!wM/
hasFDerivWithinAt_sdiff_singleton 1 j8!c8/
hasLineDerivWithinAt_univ 1 o7.i3/
hasSeparatingCovers_iff_separatedNhds 4 YY1$bi1.XT$c6,iW1D,gVD,rX1D#B#1#A#9(7(2/S$kA.iQ!wY1(2/bA!\
aj1/ZA&Zh1#2#5#0(3/
hasStrictDerivAt_abs 1 c5$jM/
hasStrictDerivAt_inv 3 yK$xf9#3.i7(2/z1$wvC#3.i2.aL!tM#1#1(6/jX3&va9#B#A.nb2.pb2.bj2.sh2.hl2.ad2#\
0(9/
hasStrictFDerivAt_norm_sq 4 q7$tA$0$W7(2/Y3$tA$0$W7(2/i1$kw3$0$W7$Wh1$0$0$~9$xy3$0$W7(2.cL(5(3/X8\
$x6$0.~F$E$0$0$0.hJ$ml2#4$hh3#4.mC(2#0(3$ml2#4$hh3#4.mC(2#0(3(6$xd4$0#4$~9.mC#2#0(6(4/
hasSum_bot 2 z2$c6$Z2.c1.Z1(2.k1$_w5.c1.Z1(2$ZwA#6#3(2(4/e3$k2.f3.Y4!r4!b6(4/
hasSum_fintype_support 1 yS!wS/
hasSum_geometric_of_lt_one 2 iF!cF/d6&mc5.z2.jK.jH!dL!oL(5/
hasSum_geometric_two' 4 _U&io5.~5#0$_5$0.X4._5$mA$0$v4._5.eW1&go5(5(4(3/B&ho5#0.~5!_U(3/_1&sB/6&c\
n3/
hasSum_le_inj 1 uE$Y1.wD.oD!pE#1(4/
hasSum_subtype_iff_indicator 1 u7!n7/
hasSum_sum 3 Y8$qI.x3.x3,X7H^!e7(3/wD$lnB#B.XH#3#2.mL(5/b2#3/
hasSum_zero 1 z5!y5/
himp_himp._to_dual_1 1 k7$i3.s2.v2!c7(3/
himp_self 1 p2$wh6#2.L.W1.h1!o2(5/
hnot_inf_distrib 1 l5!c5/
iInf_apply 1 cA!bA/
iInf_bool_eq 1 r5!k5/
iInf_congr 1 l1$j1$Zc1$yw4#1(1#1#3|#2#4|#3$K#5#2#0(1#1#0(1(3|$cYC$vA#5(1#4$xi5#5#3(2#2#1#0(6^^^^^\
^/
iInf_const 1 _3!t3/
iInf_dite 8 d9#0/v2$qd4#8#6.l6.h1!d9(5/W2$pd4#8#6.s6.m1$qF.l6#0(2(5/K!rE/n1#0/d1$pd4#8#6.l6.h1#0(\
5/T$qd4#8#6.s6.m1!fG(5/D!xI/
iInf_emptyset 2 _5$pd4#4#2.d1.l1$vq5#3#0(2(5/H!d6/
iInf_eq_bot 2 f8!Y8/0$i5._1.k4._3!a7!f8(5/
iInf_eq_iInf_finset 3 s5$Y1.r4.b5!l5$qq4#3#0(2(4/C$pXC#4.r4#2.v4!s5(5/X1$sfC#5.x1#3#4#2.x1#1^(6/
iInf_insert 2 o5!m5/u1!Y7/
iInf_le_of_le 1 a2$j1$Zc1$eq3#1(1#1#3|#3#3$b3#5$_3#5$r2#5$tm4#5$aR#5#3(2(2(2(2#2#0(1#1(4$XgC$vA#6\
(1#5$oi5#6#4(2#3#2#1#0(7^^^^^^^/
iInf_plift_down 1 X1$px7#3.B#2#1.N!Q#0(7/
iInf_prod 3 s5$vfC#5.n2#2.r2#0(5/Z2$ufC#5#4#2.h3#0(5/M$wfC#6#4#3.f3#1(5/
iInf_psigma 3 _5$tfC#5.v2#4.y2#0(5/a2$yfC#5#3#4.q3#0(5/N$zfC#6.t2#5.o3#1(5/
iInf_range 1 w4!p4/
iInf_sup_eq 1 i6$ZC$Yh4$ii5#1(1#1#3|#3$fYC$tS#4(1#3$pi5#4#2(2#1#0(5^^^^^/
iInf_univ 2 b4$qd4#4#2.a1.i1!l3(5/B!e4/
iInf₂_eq_bot 2 eD$x1$F$S.b8.t4(3.d8$eV.b8.t4(2!WD(4/0$i5.n5.b8.t4!i9!eD(5/
iSupIndep.comp' 1 m9$nmC#9#A#7#1#3#0(6/
iSupIndep.injOn 1 y8!x8/
iSupIndep.injective 1 f6$r3.v3#1#0(1(2/
iSupIndep.sSupIndep_range 1 d4$Y1.N.o1!e2!c4(4/
iSupIndep_range_lsingle 4 ft1#4/P$q6.oq1$k2$R.oq1(1$hO#H.gr1.pr1(3$heB#J#H.hf1.ao1#D(5!gt1(4(2/0!\
Zu1/mB!qZ2/
iSup_apply 1 cA!bA/
iSup_bool_eq 1 r5!k5/
iSup_congr_Prop 1 t4$j1$ab2#0(1$S$S#1#4|#1#5|$r1#3#2(2#3$K#7#3$Y1#5#4#1#0(4(1#2#0(1(3|$oXC$vA#7(1\
$yZ2#7#6(2#5#4#3#2#1#0(8^^^^^^^^/
iSup_const 1 W4$xW6#4#3$fC#4$zB#4$vW2#4#2(2(2(2#0#1(5/
iSup_emptyset 2 w5$hYC#4#2.d1.l1$vq5#3#0(2(5/H!Z6/
iSup_eq_iSup_finset 1 o5$on7#3#0(2/
iSup_eq_iSup_of_partialSups_eq_partialSups 2 x7$x1$la7.t6.b7.e7(3$pa7.Y6.c7.f7(3$jW7.t6#6.g6._6.b\
7.e7(6#0(4/9!y7/
iSup_eq_top 1 e8!X8/
iSup_extend_bot 4 _D$~w7#5#6#7#3#2#1.f2#0(8/f3$q6.wF$k2.xF#6$R$i1#8#5#0(1#2(3(1|$fpC#6.vF(2#0(4(2\
/4$kA.wF!eH(2/l1!qI/
iSup_false 2 r2$jYC#2$s5#1$Xb6$s5#1#0(1^(5/8!r2/
iSup_inf_eq 1 b6!_5/
iSup_insert 1 d7!_6/
iSup_le_iff._simp_2 1 _1$njB#4#3#2#1#0(5/
iSup_of_empty' 1 g1$Zr1$mi6$bwA#1(1$sb8#1(1#2#4|$vXC$os9#4(1#3$qs9#4#2(2#1#0(5^^^^^/
iSup_plift_down 1 b1$j1$Zc1$ab2#1(1#1#3|$wXC$vA#3(1#2$yZ2#3#1(2#0(4^^^^/
iSup_range 1 w4!p4/
iSup_range' 1 c7$j1$q4$Zc1$ab2#2(1#2#4|#2#4|$xXC$vA#5(1#4#3$yZ2#5#2(2#1#0(6^^^^^^/
iSup_split 1 f6$rd4#5#3.s4(3/
iSup_split_single 1 bA$cO#4#4$S^.Q.x1.n2!aA(6/
iSup_union 1 j7!a7/
iSup_univ 2 Y4$tZ6#4#2.a1.i1$qq5#3#0(2(5/B!b4/
iSup_unpair 1 j4!b4/
iSup₂_disjoint_iff 1 x4$i3.X2.q2!p4(3/
iff_of_false 1 I$ZR#3#2#1#0(4/
im_inner_eq_norm_sub_i_smul_mul_self_sub_norm_add_i_smul_mul_self_div_four 3 _C$XpC#6#5#4#3#2#1.a\
7(7/u2$toC#6#5#4#3#2#1.a7(7/ka1&wa9.zD.~2.c7.f9.yB.cA.z7!qE!_C!tF!lE(B/
image_le_of_liminf_slope_right_le_deriv_boundary 6 xE&by9.oA.qA#1#C#7(5/X1$tA$0$W7(2/f8&cy9#4.wK#\
3(3/YE$vF/W1$py4$0.B$4$mR.q6.aP$ac6$0$4!gc1.q6(4$sq5$0$v4.q6!rc1(4(8/E&dy9.vQ.xO#2#C!vd1(5/
image_le_of_liminf_slope_right_lt_deriv_boundary' 7 tB$Yc6$0.B$v4!kB(4/a6$vF/k8$jM/gI&kD#I#6!ri1(\
3/2!ui1/e2&ZgA$un3$0$0$0$7$YS.c2.W3#X1#I#6(A.lk1.~a1.ya1$G$0$P.Zj1(3.wa1.oc1#0!dk1!_k1(A/2&YgA.oc\
1.ya1.wa1.~a1#C!Zl1(6/
image_parallelepiped 2 fL$YrA$0$0#9#8$g1$g1.d4.s7#5#3.f1(B/r3$ai8$0#B#A$g1.ZG.lM#7#5#4.yO._O(B/
imp_and 1 t1$eWC#0#0#3^#0#2^(3/
imp_congr_right 1 W1$iWC#3#3#3^#3#2^#0(4/
induced_iff_nhds_eq 1 o3$i3.N.j1!g3(3/
induced_sInf 1 t7!m7/
induced_topology_eq_preorder 1 i5$xYC#B#A#9#8#7#6#5#4(8/
inf_add_sup 1 nE$krB#5#3.u2.e3(4/
inf_assoc 1 d6!W6/
inf_comm 2 d3$ad6#3#2.N#1#0!s2!~2(7/g1$ad6#3#2.K#0#1!c4!i4(7/
inf_eq_left 1 z4$ae1.d1.f1!r4(3/
inf_eq_right 1 r4$ae1.d1.f1!j4(3/
inf_eq_top_iff 1 b6$j1$cw1#0(1$iq1#1$_3#1$r2#1$d5#1#0(2(2(2(2#2#3$cvC$vA#4(1$yv1#4#3(2$hq1#4$_3#4\
$r2#4$d5#4#3(2(2(2#2(3#1#0(5^^^^^/
inf_iSup_eq 1 z3$ZC$Yh4$ji5#1(1#2#2#4|$dvC$tS#4(1#3$ni5#4#2(2#1#0(5^^^^^/
inf_idem 2 e2!c2/9!f2/
inf_ind 3 k2$od6#6#5#3#4(4/s1$fa6#7.s2#5#4#0(5/N$da6#7.s2#5#4#0(5/
inf_inf_inf_comm 1 w3!p3/
inf_le_iff 1 j6$hkC#4#3#1#0#2(5/
inf_le_inf_left 1 j1$ZC$qw2#0(1#1#2#3$oe2#4$WS#4$_R#4$dw1#4#3(2(2(2#1#2(4$kvC$tS#5(1$yv2#5#4(2#3#\
2#0#1(6^^^^^^/
inf_le_inf_right 1 j1$ZC$qw2#0(1#1#2#3$oe2#4$WS#4$_R#4$dw1#4#3(2(2(2#1#2(4$lvC$tS#5(1$yv2#5#4(2#3\
#2#0#1(6^^^^^^/
inf_le_sup 1 q1$cZC#3.F#1#0.d1!p1(6/
inf_left_idem 2 d2!b2/9!e2/
inf_right_idem 2 e2!c2/9!f2/
inf_sSup_eq 1 z1$ZC$ji5#0(1$xn2#1(1#2$qvC$tS#3(1$ni5#3#2(2#1#0(4^^^^/
inf_sdiff_assoc 1 uG!pG/
inf_sdiff_inf 1 c3!~2/
inf_sdiff_self_left 1 a3!z2/
inf_sdiff_self_right 1 W9!x8/
inf_sdiff_sup_right 1 z1$md6#4.W1#1#2.O!s1(6/
inf_sup_left 1 i8$iV#4.u1.r1!e8(4/
inf_sup_right 3 z2$vh2#4.K.X1#0(4/M$vh2#4.K#2#0(4/2$vh2#4.K#1#0(4/
inf_sup_self 1 x2!o2/
infinite_not_isOfFinAddOrder 1 _M$j1$c~2#0(1#1$R$fk2#2$sl6#2#1(2#0(3(1$rZC$vL#3(1$Xc3#3#2(2#1#0(4\
^^^^/
infinite_not_isOfFinOrder 4 bC$x1.vB.pA!XC#0(4/w5$Y1.e8.m9!cA!~H(4/W4!WM/I$x1.ZM.sL$XH.cL.rL!mM(3\
#0(4/
infinite_of_mem_nhds 1 X4$x1.v2.q2!p3!W4(4/
injective_iff_map_eq_zero 1 fE$viC#A#9#B.z5.q7#6#5#4#1.k6!ZD(B/
injective_nsmul_iff_not_isOfFinAddOrder 1 n5$j1$c~2#0(1#1$sZC$vL#2(1$Xc3#2#1(2#0(3^^^/
injective_zpow_iff_not_isOfFinOrder 4 mE$ii6#8.ZC#6(3/s3$kg6#6.j7#4#3(4/O!~I/0$x1.rF.vF!aG!WJ(4/
innerSL._proof_2 1 e4&he5.w2.z2(2/
inner_add_add_self 1 hI&sd5#6#4.f4._2.b3.d4.y2.Y3.v1!l5!i5!r4(C/
inner_add_right 1 sA$ma2#7#7.e3.e3.y3.g6.j6(7/
inner_eq_sum_norm_sq_div_four 1 vb1&sw1#6#4.iK.iR.W5.~5.aN.e8.j8.p8!pR!yT!wV(D/
inner_neg_left 4 xH$io1#6#6.a9.a9(4/n1$x_1#6#6.a9.a9.t9(5/4&k1#6#4.v9.cE.z2!_H!jJ(7/V&j1#6#4.y5.v\
9.z2!YB!oJ(7/
inner_neg_neg 1 Z6&Yg2#6#4.v3.w1.t1!s4!a4(7/
inner_neg_right 2 hD$io1#6#6.l3.l3(4/J&XR#6#4.s9.y2.p6!qD!kD(7/
inner_re_symm 1 y7&P.i4.Z3!r7(3/
inner_self_eq_norm_mul_norm 1 z7&vl4.h6._2.r3.l3!q7!a7!a6(7/
inner_self_eq_zero 1 mB!fB/
inner_self_im 4 m4!l4/u8&ko5#5#3.p7.z2._5!~C(6/W3$XbA$0#5.dE.z6.fG(5/7&jo5#5#3.m3._5.p7.z2.o3!k9!\
gG!fD(A/
inner_smul_left_eq_star_smul 2 fW1!YW1/0!fW1/
inner_smul_real_left 1 _C&vg1#7#5.s5.y3.r5.Z7!sC!rA(8/
inner_sub_left 1 a9&xu8#7#5$WY2#7#6.U$il2#6$iu2#6$wS#6$xS#6$hW1#6$_V#6.k1(2(2(2(2(2#1(3#0(5.W3$WY\
2#7#6.U$gf1#6#6#6$op2#6$bi2#6$ei2#6$di2#6$aU#6.k1(2(2(2(2(2#2.e6(6#0(5.z2.t1!q8!c8!y7(A/
inner_sub_right 1 t8&xu8#7#5$WY2#7#6.U#2$il2#6$iu2#6$wS#6$xS#6$hW1#6$_V#6.l1(2(2(2(2(2#0(3(5._2$W\
Y2#7#6.U#2$gf1#6#6#6$op2#6$bi2#6$ei2#6$di2#6$aU#6.l1(2(2(2(2(2#1.c6(6(5.y2.t1!d8!v7!l7(A/
inner_sub_sub_self 1 uP&xl9#6#4.W5.r3.y3._4.p3.v3.s1!c6!Z6!i5(C/
inner_sum 1 u5$cx2#8#8#7#8.r1.r1.W1.s1.q2.u2.Y2(B/
inner_zero_left 3 vC$qn2#5#5.g7.g7.z7(5/V&agA#5#3.~7.v1!vC(5/0&tY5#5#3.n4.~7.v1!dA!vD(7/
inner_zero_right 1 j8$qn2#5#5.Y3.Y3.s3(5/
inseparable_iff_forall_isClosed 1 ~5$i3.D.a1!t5(3/
inseparable_iff_forall_isOpen 1 f6$i3.D.a1!X6(3/
instArchimedeanNat 1 n7!j7/
instArchimedeanRat 1 h3&wg1#0(1/
instAssociativeMin_mathlib 1 P$ZC$qw2#0(1$vZC$tS#1(1$yv2#1#0(2(2^^/
instAsymmGt 1 R$ZZA#1.I$ZbC#1#0(2(3/
instCommSemiringNNRat._aux_13 1 z1&Xf2/
instCommutativeMin_mathlib 1 P$ZC$qw2#0(1$xZC$tS#1(1$yv2#1#0(2(2^^/
instConditionallyCompleteLinearOrderBotWithBotOfConditionallyCompleteLinearOrder._proof_1 1 w4#0/
instCountableForallOfFinite 1 u2$ia7.G$ka7#0.F$1^.F$tZ9^(3(2/
instDecidableEqFin._proof_1 1 c1#1!a1(1/
instDecidableEqOrdering._proof_2 1 g1#0!e1(1/
instDecidableEqProd._proof_1 1 a2$yk5#7#6.y1$wM#7#6#3#2(4#1#0(6/
instDecidableEqProd._proof_2 1 q2#3!o2(1/
instDecidableEqProd._proof_3 1 q2#3!o2(1/
instDecidableEqSignType._proof_2 1 g1#0!e1(1/
instDecompositionMonoidOfIsGCDMonoid 3 t7$x1.W7.l5!p7#0(4/y9$h7#D$n5#D#D#D$a7#D$nY2#D.sB(2(2.vB#8\
(6.vB!jH(4/l6$x1.xL._K!yM!ZO(4/
instEMetricSpaceSeparationQuotient._proof_1 2 Z9!x7/Z2!cB/
instFieldPadic._proof_15 1 O$sX7$~V$h1$c5$q5$r5$h1$a3$h1$s2$h1$c5(2(2.J!N(8$aw6$h1$c5$q5$r5$h1$fG\
.J!N(8(2/
instFiniteAlgHomOfFinite 2 bT$te6#C#B(2/k6$sh8#C#C.lU.hE.yR.yR.kV.jS.bW1.sS.wU#1#0(D/
instFintypeSignType._proof_1 3 s4$pl8$ai3$znA.n4#0!q4(5/0$Y1.Y1.c2!p2!s4(4/0$k2.P$t5$ai3.S.V$ft7$\
ai3.M(2#0(5$bcB$ai3#0.M(3!t4(4/
instGCDMonoidNat._proof_1 1 p2$dt6$1.A.c1.f1!h2(5/
instIdempotentOpMin_mathlib 1 P$ZC$qw2#0(1$za6$tS#1(1$yv2#1#0(2(2^^/
instInfiniteNat 1 i1&kb4$fs3$1$fN$M$1$1$1$p8$1$hB(2.G$m1$1%1$q8%1(1(3(6(1(2.G!g1(3/
instInhabitedRat._proof_2 1 f1$cm5.A(1/
instIsAddCyclicInt 1 x2!o2/
instIsCancelMulZero 2 z5!s5/j2!d8/
instIsCodirectedOrder 3 v6$mu2#A.m6#8#7(4/H$xm3#A.~3#5$iu3#A.c5#3(3.k5#2!f7(7/C$xm3#A.~3#4$iu3#A.\
c5#1(3.k5#0!s7(7/
instIsTorsionFreeOfIsDomainOfNoZeroSMulDivisors 1 _B$Y1.dB.YB!vB#0(4/
instLawfulBCmpCompare_mathlib 3 t4$k2.h3.x3!Z4!q4(4/p3$k2.r7.v7!z7!e8(4/p8$r3.wF$vuB#3#2#1#0(4(2/
instLawfulBEqBool 1 x7$cb6$y1$ZX1(2/
instLeftCommutativeOfCommutativeOfAssociative 1 v3!o3/
instLinearOrderENat._proof_1 1 f1$~WB$1$lQ#3#2#0#1(6/
instMinUniformSpace._proof_1 1 l6$h7.B.X2.W5!e6(4/
instNoMaxOrderOfNontrivial 2 ~4$jc2#5.h4(2/e1$ghC#5.g2.W3#3!z5!b6!Y5#0(8/
instNoMinOrderOfNontrivial 2 Z5$jc2#5.w1(2/R$Zh6#5.w1.r2!c5#0.j2$gxC#5.j3.h2#3!q5!y5(6(7/
instOneMulHom._proof_1 1 l1$q4$j1$hb1#0(1#2#3$wbC#4$uC#3(1$Xb1#3#2(2#1#0(5^^^^^/
instOrderTopologyOrderDual 1 c5$cz9.u1.Y2(2/
instOrderTopologyReal 2 b7$rg7$0$0.Q.f4,t5E$nu8$0$sm5#0(3(6/y2!v9/
instPerfectSpace 1 e1$ol2#1.J(2/
instPosMulMonoWithZeroOfMulLeftMono 1 zC$qy8.I.P.S.W1$tXB#3#1#2#0(4(5/
instR0SpaceOfPerfectlyNormalSpace 3 p2!o2/f6!y8/l1!iA/
instR1Space 2 w6$x1.W6.Y5$XH.~5.X5!q6(3#0(4/0$Y1.a3.Y5!s5!w6(4/
instSMulZeroClass._proof_1 4 p8$nZB#5#4#3.n2#0.k3.e4(7/z3$d_2#4.hA.X3.e4!XC!mC(6/1$d_2#4.q7.X9.e4\
!bA!oC(6/1$vmC#4.k3.f4._3!qC!c7(6/
instSigmaCompactSpaceForallOfFinite 1 c8!z7/
instStrongNormalizationMonoid._proof_3 1 p5$h7.Y5$n5.Y5.Y5.Y5$a7.Y5$ov5#5.X5(2(2$cG.Y5,h5F#1(3,a2\
F(6,a2F$j_A#5.X5#3$n5.Y5.Y5.Y5$a7.Y5$ov5#5.X5(2(2$cG.Y5,h5F#1(3,a2F(6(4(4/
instSubsingletonSubtype_mathlib 1 q5$vuA#8#6,u2C#1!c3(5/
instT1SpaceCofiniteTopology 1 f2$mM.c1.g1$xhA.F#0(2(3/
instT6SpaceOfMetrizableSpace 1 N$Xj3#2#1#0(3/
instUniqueUnitsOfSubsingleton._proof_2 1 ~1$Zj3#3#2#0.o1!_1(5/
integrableOn_Icc_iff_integrableOn_Ioc' 2 W8$_W5#E#D#C#6.q4.a5#5#9.b4#7(A/h2$xe1.X7.s4!r9(3/
integrableOn_Ici_iff_integrableOn_Ioi' 2 o6$_W5#C#B#A#4.f3.v3#3#7.v2#5(A/h2$xe1.p5.h3!d8(3/
integrableOn_exp_Iic 1 iB&mf7.i9.f6.Y6.W6!eB!x9!x8(7/
integrableOn_exp_mul_complex_Ioi 4 W6$Yx1$0$3.T.i3$tU(5/a6&vP.v9.f8#0.pA.rA!yA!qB(7/r3&wP.f8#0(2/\
f3&uJ.hG#1(2/
integrableOn_exp_neg_Ioi 2 p8$yU$0.j2.h8$ca1(4/8$yp8$0$0.6.d3.k4.n3.U.j2.d4!x8$jgA$0$v4#1(3(B/
integrable_inv_one_add_sq 8 q4$tA$0$W7(2/g6$F$0._1.a6(3$ZF$0$v4,a6H&zo2#1#0(2(4^/Y1$WD$1$t9$1$YD(\
2(2/k1$ip1$1$W4$1$dg1$1$nS$1$nK$1$~K$1$g5(2(2(2(2(2$og1(3/Y3$sp2$0.A$WA.eB$Ym1(5/f5&3.~1$Y1$V$0._\
R$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.~K(2(2(2(2(2(3$G$0.wY2._1(3(4$V$0._R$m1$0%0$i2$0$u2$0$p6$0$y5$0\
$o6$0.~K(2(2(2(2(2(3._1(4$p5$0.~K$e1.wL._1(5&hb1#0(1(4(2/g2$w~1$0.u2.XO.W2#0(5/zk1&i~5.cP$h8.eP.k\
M.cM;mb2F;yc2F!aR!mO(9/
integral_comp_neg_Iic 2 h5$yU$0.d3.t4$ca1(4/9$_Z3$0$0.d3$WA$Yo1.d3$WA$Yo1.i5(9/
integral_exp_mul_complex 2 XK!WK/xU&Yx4.sK.ZL$G$3$yB#2(3.dL!lR(5/
integral_exp_mul_complex_Ioi 5 x4$sl1/l5$XcC#1.f2#3;YAC(4/v4&vP.aC.pB#0.oD.qD!xD!qE(7/o1$ph7$0$0$\
7$4$6.fG.e2.YD#1!tG(A/y1&oc5.~6$G$3$yB#3(3(2/
integral_exp_neg_Ioi 1 Y3&b7.~1.n1.p1!X3!w2(5/
integral_one_div_one_add_sq 2 g7$tA$0$W7(2/dS.u8$ZF$0$v4,W9H&zo2#1#0(2(4^/
integral_smul_const 3 iZ1#1/0$Y1.hV.jW1$XH.gV.iW1!cY1(3!iZ1(4/t1$jL#C.na1.jL!_a1(4/
integral_univ_inv_one_add_sq 1 oP&xg1.h4$h8!f6(3/
interior_Icc 1 g9!Z9/
interior_Ici' 1 e7!X7/
interior_Ico 1 f9!Y9/
interior_inter 1 o3$_p5#3.p1.u1!m2!n3(5/
interior_pi_set 1 j7$usC#A#3#2#7#6#1#0(7/
intervalIntegrable_const 1 y7$uy6#6#5#2#1.l1$lwB$0#6.I.b1#0(5#4#3(8/
intervalIntegrable_const_iff 2 i8$Wt8#3#C#2#1#0#B.p6#5#4(9/W1$i3.w1.v3!b9(3/
intervalIntegrable_iff 2 j5$Xt8$0#7$WA#3.r2.u2#0#6.k1#4(A/o1$i3.W1.o4!w6(3/
intervalIntegrable_iff_integrableOn_Icc_of_le 1 i8$Y1.e3$r1.z2.c3(2$pH.c3.z2(2!b8(4/
intervalIntegral.continuousOn_primitive_interval' 2 mF&e2.W3#8.xB$Wf1$0$4#8#7(4$mN$0$4#8#7(4(5/Y1\
$Y1.Y7$wp8$0#C$WA.W4.l8#5$ggA$0$v4.W3.i3(4#6(8$YcC#C.W4.b4!XA#5.W3.i3#6!mF(9!oG(4/
intervalIntegral.continuousOn_primitive_interval_left 1 h7$ke4#9#8#7#3#4#5#0(7/
intervalIntegral.continuousWithinAt_primitive 10 YN#4#3#2(2/8!aN/a8$zg2$0.i3$tU(3/n7!Xd1/hR!bY2/d\
2!ka2/_2&~b3#1#5#0(3/8!td2/j1&~b3#J#4#2(3/8!kf2/
intervalIntegral.continuous_parametric_intervalIntegral_of_continuous' 5 gF&vB.bC!aE(2/mG&A#6$G$0\
$P.xQ(3#5$Y1$V$0.vl1$m1$0%0$i2$0$u2$0.am1(2(2(3$G$0$t4$0$l5$0$m5$0$d6$0.vU(2(2(2(2.xQ(3(4$V$0.vl1\
$m1$0%0$i2$0$u2$0.am1(2(2(3.xQ(4$p5$0.vU$e1.sV.xQ(5#3(4(4/0&xP.ZS#6$G$0$P.xQ(3!gU!xV(5/sI&_P#5.vK\
$G$0$P.xK(3#4$_5$0.vU.xK$mA$0$v4.xK.t6#2(5(4$Y1$V$0.vl1$m1$0%0$i2$0$u2$0.am1(2(2(3$G$0$t4$0$l5$0$\
m5$0$d6$0.vU(2(2(2(2.xK(3(4$V$0.vl1$m1$0%0$i2$0$u2$0.am1(2(2(3.xK(4$p5$0.vU$e1.sV.xK(5#2(4(6/2&zP\
.Xf1.ah1#5$G$0$iL$0.pm1(2.xK(3.vK!sh1!tj1!po1(8/
intervalIntegral.hasDerivAt_integral_of_dominated_loc_of_deriv_le 5 rN$~Z8#H.zA.YB!wE.cN#D#C#I#4(\
9/k3!ZR/k1$_Z8$0.v7.X8!iS#B#D#C#I#1(9/j2!WV/iA$lw3#I#H#G(3/
intervalIntegral.integral_add 1 jC$la2#9.~3.c4.b8.i4.e8!cC!iC(8/
intervalIntegral.integral_add_adjacent_intervals 2 c6!b6/n4!nA/
intervalIntegral.integral_add_adjacent_intervals_cancel 8 aG&f2#6(1/bA$p4.hP$lW4#6#7(2(2/K&f2#5(1\
/j2$gW5$0#A$WA#4.z6.Z7#3.pI.rR!rS!fJ!nJ(C/z3$p4.pW1$lW4#7#6(2(2/t2&f2#7(1/d2$p4.sb1$lW4#6#5(2(2/z\
1$gW5$0#A$WA#4.m7.r7#3.pI.rR!rS!~X1!ZY1(C/
intervalIntegral.integral_comp_add_mul 1 a9!y8/
intervalIntegral.integral_comp_add_right 4 _3$tA$0$W7(2/B$_Z3$0$0.j1$WA$Yo1.j1$WA$Yo1.X4(9/g7$eb3\
$0#7$WA#6#5.h5$0$WA.~5#0#2.y8(C/k3$eb3$0#7$WA#6#5.h5$0$WA.~5#0#2.e9(C/
intervalIntegral.integral_comp_mul_right 9 l4$_Z3$0$0.x1$WA$Yo1.x1$WA$Yo1.c4(9/WA!hE/m5$eb3$0#8$W\
A#7#6.a5$0$WA.t9#0#2.YH(C/2$eb3$0#8$WA#7#6.a5$0$WA.t9#0#2.eH(C/p1$Yd1#3(1/gC#2/c1$pW5$0.q9.a5$hp5\
$0.cP#5#6(4.lP$aW5$0.q9.a5$qm5$e1#5#6(7(6/l1$pW5$0.q9.a5$hp5$0.cP#6#5(4.fP$aW5$0.q9.a5$qm5$e1#6#5\
(7(6/e2#2/
intervalIntegral.integral_comp_sub_left 4 u7&te2#1#0(2/j2&te2#0#2(2/6&te2#0#3(2/Z2$iH/
intervalIntegral.integral_comp_sub_mul 4 oA&~s2#1#4#0(3/j1&~s2#0#3#4(3/F&~s2#0#3#5(3/mB!uN/
intervalIntegral.integral_deriv_eq_sub' 1 kB!dB/
intervalIntegral.integral_eq_sub_of_hasDeriv_right 1 XL!wK/
intervalIntegral.integral_eq_sub_of_hasDeriv_right_of_le 1 YT&nf7.fE.z9.lA.XJ.ZJ!hH!lL!WT(8/
intervalIntegral.integral_le_sub_of_hasDeriv_right_of_le 2 sK$yU$0.J.Z5$ca1(4/s1&j~5._7.qI.f8.h8!\
jJ!hM(6/
intervalIntegral.integral_mono_ae_restrict 3 w7$hm3$0$W7.t4#7#6#9#5#4(8/3$hm3$0$W7.t4#7#6#8#5#4(8\
/p3&dm1.~4.q5.b5.s5!w7!_7!nB(7/
intervalIntegral.integral_mono_on 3 n6$hm3$0$W7.j3#7#6#9#5#4(8/3$hm3$0$W7.j3#7#6#8#5#4(8/u4&dm1.q\
3.h4.x3.j4!n6!r6!jB(7/
intervalIntegral.integral_of_ge 3 s4$yb6#7#6#5#2#1#3#4(7/Z1$xb6#7#6#5#3#4#2#1#0(8/A!y5/
intervalIntegral.integral_of_le 1 q7&zd6#4#3#0(3/
intervalIntegral.integral_undef 2 nC$x1.vA.iB$XH.uA.hB!jC(3#0(4/W1!hD/
intervalIntegral.intervalIntegral_eq_integral_uIoc 2 gB$xb6#7#6#5#3#2#4#1#0(8/d6$ZcC#7#6#5#3#2#4#\
1;zG6(8/
intervalIntegral.norm_integral_eq_norm_integral_uIoc 1 d8&wV.p2.i1.X2!Z4!c8(5/
intervalIntegral.norm_integral_le_integral_norm_uIoc 1 X4&_6.x1.m2.k3!t3!W4(5/
intervalIntegral.norm_integral_le_of_norm_le_const_ae 3 pE$ph6$0$t8$YS!gE#4#3(6/6&ey6.YB.sA.z3.aB\
#2!pE!ZD(7/j2&dy6.W3.l4#2.W6.z3!l5!cH!xE(8/
intervalIntegral.norm_integral_min_max 3 W6&P._2.Z3!t5(3/q3$yb6#8#7#6#2#3#5#4(7/E&b7$vy3#8.m6$td9\
#8$wd9#8$koA#8$quA#8$el6#8$aeA#8.l6(2(2(2(2(2.Y3(3(3.Z3._2!y9!t9(5/
intervalIntegral.norm_intervalIntegral_eq 6 u7$soC$0#6$z6.y3#4.X5.W2(7/w3&fB.Y9.z8!mB(3/L&Wt7.Y9.\
z8.g8!pB!cA(5/g3&Yk3.kC.cF.z8!iF!mF(5/8&Xt7.g8.z8.aF!eD!qF(5/3&~s7.a5.y6.X2.i1!u7!e6!~F(7/
intervalIntegral.sub_le_integral_of_hasDeriv_right_of_le 2 cF&~P.oC.fC!wE(3/WI$vF/
intervalIntegral.sub_le_integral_of_hasDeriv_right_of_le_Ico 11 iN&zg1.rM.YG.aG.bN.hN(5/X2&_g1.l7\
.~J.~O.jP(4/l8$sG/6&~g1.lV.zW1.wV#2!ZY1(5/k2$WD$1$t9$1$YD(2(2/m2$tA$0$W7(2/a4$tA$0$W7(2/e1&Wh1.mf\
1.Xi1.ai1.jf1!ji1.mi1(6/X1&wT.l7.oZ1$eM$0$4.mZ1.m7(4(3/ng1&Xh1,Xp2F#A#B.l7.xj1.zj1.dk1;yp2F;tt2F(\
9/5&yg1.fC.~C.kB.mB!YE!iu2(6/
intervalIntegral.tendsto_integral_filter_of_dominated_convergence 1 hK$os8$0$WA#D.WI#0.aK(6/
invOf_mul_cancel_left' 1 k5!d5/
invOf_mul_cancel_right' 1 l4!c4/
inv_atBot₀ 3 d8$pY1#5#4(2/n4$bd5#6.z4#4#3(4/X8$Y1$K.fD$cG.fD$Xy4.fD$yX4#7.WF(2(2.tI(3.kD(3$K.fD.t\
I$cG.fD$Xy4.fD$yX4#7.WF(2(2.kD(3(3$ecC.fD$yX4#7.WF(2.tI.kD(4$h7.fD$cG.fD.dI.kD(3$jp5#7.x9$cG#7.cI\
#1(3(3$jjA#7#6#5#4#1#0(6(4(4/
inv_div_inv 1 c5$j1$nr2#0(1#1#2$_nC$uC#3(1$yq2#3#2(2#1#0(4^^^^/
inv_eq_of_mul_eq_one_left 1 g4!Z4/
inv_eq_one 1 n1$j1$Zd2#0(1#1$rf6$uC#2(1$rc2#2#1(2#0(3^^^/
inv_eq_zero 1 p4$i5.l1.z1.o1!i3!o4(5/
inv_le_iff_one_le_mul₀' 1 b7$i5.u2.z3.t3!a7!p5(5/
inv_le_inv₀ 2 x8$i5.a5.q6.a4!e7!w8(5/0$i5.X4.a5.a4!h6!x8(5/
inv_lt_iff_one_lt_mul₀' 1 Z7$i5.s2.x3.r3!Y7!n5(5/
inv_lt_inv₀ 1 w8$ym3#8#8.g3.g3._3.y3#3#2$zb6#8#7#6#5#4#2#3#0#1(9$zb6#8#7#6#5#4#3#2#1#0(9(A/
inv_lt_zero' 2 r7$vm1#5._3(2/k5!zC/
inv_mul_cancel_comm_assoc 1 z3$j1$tw6#0(1#1#2$anC$uC#3(1$uq6#3#2(2#1#0(4^^^^/
inv_mul_cancel_left 1 l5$j1$nc1#0(1#1#2$of6$uC#3(1$cc1#3#2(2#1#0(4^^^^/
inv_mul_cancel_right 1 f5$j1$nc1#0(1#1#2$vf4$uC#3(1$cc1#3#2(2#1#0(4^^^^/
inv_mul_cancel_right₀ 2 q5#1/H$Yf8#4$jz7#4#3(2#2$nd9#4#3#2!q5(4#0(5/
inv_mul_eq_div 1 Z4$rbB#3#2#0#1(4/
inv_mul_eq_iff_eq_mul 1 n7$YA$Wv1#0(1#1#2#3$cnC$dN#4(1$vt1#4#3(2#2#1#0(5^^^^^/
inv_mul_le_of_le_mul₀ 2 wB$pt1#C.q7.ZA!nB#8(5/s1$Y1.u5.oC!iD#1(4/
inv_mul_mul_self 2 h7$gz8#3.n2.n3(3/e2!l9/
inv_neg 1 z3$h7#3.W2.z1!s3(4/
inv_neg'' 1 Z6$ohC#5#5#3#3.g3.v2.g3#2$ucC#5#4.b4#0#2(5(9/
inv_nhdsGT_zero 1 Y7!x6/
inv_pos 2 f5$Wq2#6.i2#1.u3!c5(5/~1!Z7/
inv_pow._f 1 nC$tZB#6#5.W3#4(4/
inv_smul_eq_iff 2 p5$zr2#6.d3#2!i5(4/r1!a7/
inv_smul_le_iff_of_pos 1 v7$~i5#B#A#6#5#4#3#2#1#9#0.Y5#7(C/
inv_smul_smul 1 b6!_5/
inv_sub_inv 2 WD&ax4#5#4.q4#2#3$cG#5.z5.p4(3._9$cQ#5.v3._3.p4(4$cQ#5.v3.y9.p4(4(9/2&Zx4#5#4.p8.i3\
.h5.g3._9.q4$cQ#5.v3.f5#2(4$cQ#5.v3.f5#3(4!pA!WD(C/
invertibleMul._proof_2 1 i5!Z5/
invertibleMul._proof_3 1 i5!Z5/
invertiblePow._proof_1 1 h6!a6/
invertiblePow._proof_2 1 b6!_5/
invertible_unique 1 Z5!y4/
irreducible_mul_units 2 bC$wj1#8.s7#6.o9.y7.y7#0$vP#8.y7(2(8/r3$Y1$i1#8#6$YY1#8#8#8.t7.o9._C(6(3$\
i1#8.Z9.o9(3$i_A#8#7#5#6.o9(5#0(4/
irreducible_sq_not_dvd_iff_eq_zero_and_no_irreducibles_or_squarefree 1 wB!sB/
irreducible_units_mul 4 YC$wj1#8.s7.x7.x7#6.p9$vP#8.x7(2#0(8/2$x1.W8.h7$hi1._7.e7.g7!w8(4!aC(4/t3\
$x1$i1#8$YY1#8#8#8.t7$~_A#8#7$fa3.qC.uC.wC(3(3#6(6.p9(3$i1#8#6$YY1#8#8#8.t7.xC.p9(6(3$t_A#8#7.wC#\
6.p9(5#0(4/2$x1.WD.h7$hi1._C.e7.g7!hD(4!~F(4/
isAlgebraic_algHom_iff 1 kJ$epA#E#D#9.XA.kD#A.bF#7(8/
isAlgebraic_algebraMap 2 jG$fw9#6#5#4.n5.o6#3#2.y8(8/j5$huC#5.wK.y8.pA$vd1#5.sJ.y8!cK(4(5/
isAlgebraic_iff_isIntegral 1 xQ$qm1#9.WF.hI#0.jI(5/
isAlgebraic_iff_not_injective 2 eE$mbA.s4.W1#4.nB._B.Y5$xr6.s4#5.W1#4.U.f4.i4.q4#1.Y5!bE(B(7/x1$Y\
1.j5$r1.i5.z3(2$pH.z3.i5(2$x1$F$S.i5.z3(3$r1.i5.z3(2$eV.i5.z3(2!_F(4(4/
isAlgebraic_one 1 c6$jc8#5#4#3#2#1#0.m1$hdC#5#4#3#2#1(5(8/
isBot_iff_eq_bot 1 r3$mgC#5#2.k2#0.h2#1!j3(7/
isBoundedBilinearMap_smul 2 bN&8/Y3&fm3.lL.wL.zL!~P(4/
isClosedEmbedding_smul_left 1 nC$ad2#B#A.yB.~A#4(5/
isClosed_eq 1 q3$va8#7.X1#5.e1.p1!h3.k3!p3(8/
isClosed_iff_frequently 2 b3$blB#2#1#0(3/r1$~Z6.q3.Y1,Z1F!q4(4/
isClosed_induced_iff 1 x7$i3.y5.r2!p7(3/
isClosed_le_of_isClosed_nonneg 1 l9$wJ.X7.t5$i3.X7.t5!f9(3(3/
isClosed_nonneg 1 b7$wJ._4.k2$i3._4.k2!~6(3(3/
isClosed_of_closure_subset 1 n2$_p5#3#1.T!l2#0(5/
isClosed_property 1 c4$ww2#6.c1.~1.g1!~3$sa8#6#5.g1#1(4(6/
isCompactElement_iff_le_of_directed_sSup_le 1 _8$sB#9.y6#4$oc8#9.v6#5#4#1(5(4/
isCompact_iff_ultrafilter_le_nhds 1 YB$x1$F$S.W3.q3(3.g8$eV.W3.q3(2!wA(4/
isCompact_iff_ultrafilter_le_nhds' 2 j5!d5/F$i3.D.a2!r5(3/
isCompact_of_finite_subcover 2 bT$Y1.wP.zP!iQ!aT(4/b8.Zb1/
isCompact_univ_pi 1 X8$dl3.g6.g6$S^.V.c1.x1!W8(6/
isComplete_image_iff 5 gC$wj3.n4.w8.fC(3/W2$wj3.s6.j9.gE(3/y3$sjA.ZH.iH.lH#0(4/v2$rjA.zJ.cK.fK#0(\
4/a5$xe8#A#9#8#7#6#4#0(7/
isConj_iff_eq 2 j9$io5#6.n2.a4#4#3#0(6/1$Y1.~6.w6!q7!k9(4/
isCoprime_one_left 1 t9!m9/
isCoprime_one_right 1 q9!j9/
isCoprime_self 2 v7$vn2#6.h3#2#1#4(5/5$gz4#6.i3!p3#4.X4!z7(6/
isCoprime_zero_left 1 sA$gz4#6.i4!p4#4#1!qA(6/
isCyclic_iff_exists_orderOf_eq_natCard 1 q6$i3.w3.h1!i6(3/
isCyclic_of_card_pow_eq_one_le 1 x7$Y1.z5.u6!d7!w7(4/
isEmpty_Prop 1 t1$i3.5.8!l1(3/
isEmpty_or_nonempty 1 b1$sm2.7.C.4!Z1!G(5/
isEmpty_subtype 1 j2$i3.B.G!b2(3/
isField_of_isIntegral_of_isField' 2 i4$q~B#6!e4(2/q8$x1$Wf8#9$a~1#9,y6E(2#2(3$gC#9#9$i1#A$YY1#A#A\
#A$lz2#A$vb3#A$bs1#A$as1#A$a~1#A,y6F(2(2(2(2(2#3#0(6$e2#A%1$c_1#A$_e2#A$bs1#A$as1#A$a~1#A,y6F(2(2\
(2(2(2(3(3^(2$XeC#9$a~1#9,y6E(2$XbC#9$_w6#9#7(2(2#2(4!h8(4/
isGLB_Ioo 1 k6$ogC#8#2.e5#5.l4!c6!j6(7/
isGLB_biInf 1 z6$Y1$_u3#4$_3#4$r2#4$pi2#4.f1(2(2(2.W1.Y2(4$K#4$rW8#4.g1.W1(3.Y2(3$bc6#4.f1.W1.Y2(\
4$jsC#4#3#2#1#0(5(4/
isGLB_ciInf 1 t1$j1$Zc1$~c2#1(1$md3#1(1#2#4|$sW2#4$_3#4$r2#4$yW2#4$ri2#4$zB#4#2(2(2(2(2(2$cY4#4#3\
#0(3(3$mdC$vA#5(1#4$tm2#5#3(2#2#1#0(6^^^^^^/
isGLB_lt_iff 1 vG$j1$XA#0(1$I#1(1#2#3$_u3#4$_3#4$r2#4$lO#4$XD#4$W3#4$X5#4#3(2(2(2(2(2(2#2#1(4$ud6\
$vA#5(1$sf3#5#4(2#3#2#1#0(6^^^^^^/
isIntegral_trans 3 ig1$XwB.dd1.dd1#8^,rf1D#2#1#0(6/V!hh1/gN!sY2/
isIntegrallyClosed_iff 2 W6$ldC#3#2#7#6#1#0(6/_2$i3.e1.d3!t8(3/
isLUB_empty 1 q1$j1$rN#0(1$mi5#1$_3#1#0(2(2$cdC$vA#2(1$oX1#2#1(2$vi5#2$_3#2#1(2#0(3(3^^^/
isLUB_iff_sSup_eq 1 o2$j1$Zr2#0(1$I#1(1#2$bc6$vA#3(1$hz2#3#2(2#1#0(4^^^^/
isLUB_image2_of_isLUB_isLUB 2 vA$Zz7#J#I#G#F.t9.XA#6#2(1#1#0(9/XC$Yz7#K#I#H#F.vL.oD#7#2(1#1#0(9/
isLUB_le_iff 1 Z3$j1$rN#0(1$I#1(1#2#3$ZY2#4$_3#4#3(2#2#1(4$dgC$vA#5(1$oX1#5#4(2#3#2#1#0(6^^^^^^/
isLUB_pair 1 a1$YA$jX4#0(1#1#2$edC$qf3#3(1$Y~3#3#2(2#1#0(4^^^^/
isLeast_univ_iff 1 ~4$wV.b3.b3,QH^!i4(3/
isLeftRegular_iff_right_eq_zero_of_mul 2 X6$jL#5$yj2#5#5#5$wa6#5$yY5#5.X3(2(2#3.a3(6.a3!w5(4/k5$Y\
1$f9#6.k8.q7(3$f9#6.h8.j8(3$ng4#6.y6.h8.j8(4#0(4/
isLindelof_of_countable_subcover 1 _X1.sX1/
isLittleO_abs_log_rpow_rpow_nhdsGT_zero 5 l7&uJ#2#0(2/k3&8/x8$qj1#1!vJ(2/z1$Y1$F$0$G$0.cL.xI(3.sH\
(3$F$0.xI$G$0.cL.sH(3(3$dcC$0.bL.xI.sH(4!sK(4/1&_2.xH$G$0$t4$0$l5$0$m5$0$d6$0$z9$0$pA$0.j1(2(2(2(\
2(2(2.xI(3.XK!yJ!uL(5/
isLittleO_log_rpow_rpow_atTop 3 f3&x4.p1$eM$0$4#2.S(4(2/nB&x4.~B#0(2/I&fP.XC.aC.YC!jF!~E(5/
isLittleO_pow_const_const_pow_of_one_lt 5 e5$xh7$0$0.w2.Y2.z1.Y2!n4$aoC$0.r1.I.y1(4(8/t8&ue2#3#0(\
2/d5&ve2.uI.qF.yG.jF!WJ!kH!qI(7/bD&ye2.iN.fT.hK.nN.zK.sP!wV!jW1!fQ!cR(A/1&xe2.pJ.iN.tK.hK.zK!uN!k\
W1(7/
isLocalization_iff 1 bL!_K/
isLocalization_iff_isLocalizationMap 1 r5$yc8#6#5#4#3#2#1#0(7/
isLocalizedModule_iff_isLocalization 5 bi1$jL.d6.df1.pA$or6#B#7.d6#A.~5.~6#2.x9.qe1.oA(A(4/aC!fu1\
/fB!mY2/ZJ!Ys2/t6!kz2/
isMax_top 1 W1$ZC$bg2#0(1$~Z2#1$WS#1#0(2(2$ndC$tS#2(1$zf2#2#1(2$zZ2#2$WS#2#1(2#0(3(3^^^/
isNoetherian_of_finite 1 i5!b5/
isNoetherian_submodule 1 tA$fd6._6#1#4.g9.e7#0!sA(7/
isNonarchimedean_smoothingFun 11 zB&__1$f8$0.Z6.iB.pB(4#1.iB#0.xB(5/u6&__1$f8$0.Z6.hI.fI(4#5.fI#4\
.qI(5/p4&fy6$f8$0.Z6.qM.sM(4#9.qM#8!aN.dN(6/fH&8/z1$pE$0$g1$e1$v5$fB#5(6/5!tg1/X2$tN$0$iI$e1#G!t4\
$oH#6#3(8/2&hy6.ba1#E.~g1.ha1#A.Zh1!uh1!Zd1!wh1!xi1(A/p5&vG.qa1#E#A.na1!lo1$mN$0$4.la1.f2(4(6/1&i\
y6#E#A._k1.na1.qa1.~g1.Zh1!oo1.cm1(9/2&gy6.ba1.ha1#E.~g1#A.Zh1.na1.qa1.~Z1!zi1!po1!wg1(C/
isNonarchimedean_spectralNorm 5 yK$gi1#D#B.lC#A#9(5/rA$do2#D.yJ.oS._K.~T(5/p1$gi1#D.tN.lC.gS.WU(5\
/_J$gi1#D.tN.lC.gS.WU(5/r2$caA.yJ.bS.yV.fX1.ad1#2#1(7/
isOfFinAddOrder_iff_nsmul_eq_zero 1 c7$j1$af1#0(1#1$pdC$vL#2(1$pf1#2#1(2#0(3^^^/
isOfFinAddOrder_of_finite 1 y1$j1$c~2#0(1$fk7#1(1#2$qdC$vL#3(1$Xc3#3#2(2$jaC#3#1(2#0(4^^^^/
isOfFinOrder_iff_pow_eq_one 1 d6$_b1$S$S.i4(3/
isOpen_empty 1 ~1$x1$oe2.B$ZjA#1(1.F$wb6#1#0.F(3(4.G$zuC#1#0.F(3$qh3#1$wb6#1#0.F(3(2(4/
isOpen_iff_generate_intervals._to_dual_1 1 Y6$Zv1._2(1/
isOpen_iff_nhds 2 X7$i3.h5.c2!v6(3/2$i5.M.Z1.c2!l2!Z7(5/
isOpen_pi_iff' 1 Wh1$xgA.vM.E(2/
isOpen_prod_iff 1 ~D$i3.g7.t4!tD(3/
isOpen_singleton_iff_punctured_nhds 1 q9$i3.k6.Y5!i9(3/
isOpen_singleton_of_finite_mem_nhds 5 l2$k2.l1.y1!Z2!i2(4/r5$h7.Y5.X7.q6$xlA#9#5.o6(3(4/i3$Y1.ZA.\
~A!jB#0(4/0$Y1.c9.ZA!nA!oB(4/0$x1.c9.h9!w9!pB(4/
isPeriodicPt_add_iff_nsmul_eq_zero 1 v5$j1$af1#0(1$1#2$xdC$vL#3(1$pf1#3#2(2#1#0(4^^^^/
isPeriodicPt_mul_iff_pow_eq_one 1 r5$qr3#3.c4.c2.n1!l5(5/
isPiSystem_Ixx_mem 1 sd1#Q#L#H#9#5(4/
isPowMul_smoothingFun 7 n5$wx3#2#1#4#0(4/Y4$WD$1$t9$1$YD(2(2/e3$sG/X1&ch1#3#2(2/0$nQ#3!~D(2/tJ&mk\
8$a1$0$0$0.hF$a1$0$0$0.hF.tG$E$0$0$0.wK.f2$G$0$P.lG(3(6(6.sJ(6$a1$0$1$0.p7$a1$0$0$0.hF.tG$E$0$0$0\
.wK.f2$G$0$P.lG(3(6(6#4(6$a1$0$0$0.hF.tG$E$0$0$0.wK$E$0$0$0.wK.f2$G$0$P.lG(3(6.sJ(6(6$a1$0$0$0.hF\
.tG$E$0$0$0.wK.f2$G$0$P.vG(3(6(6!lK!_M!sX1(7/x1$w~1$1.iZ1.XY1.oA#0(5/
isPowMul_spectralNorm 4 YE$gi1#D#B._9#A#9(5/gE$gi1#E.WJ.fC.jN.ZP(5/sN$gi1#E.WJ.fC.jN.ZP(5/N$WbA.i\
I.eN.~Y1.cq1.aZ1#2#6(7/
isPreconnected_closed_iff 4 fK$dX1.d9.pA!XC!eK(4/0$x1.e9.e8!YA!fK(4/W2$dX1.d9.pA!XC!gM(4/0$x1.e9.\
e8!YA!hM(4/
isPreconnected_of_forall 1 uC;rCE/
isPrimal_zero 1 W7$h7#4.v5.n6$sl3#4.v4.v5#0(4(4/
isPrimePow_iff_unique_prime_dvd 3 YS$x1.pR.rR!_R#0(4/5#5#1!YS(2/W5$Y1.YL.vM!gN!eX1(4/
isPrimePow_nat_iff_bounded_log 2 WD$Xb9.P.pA.t8!~C(4/0&v3$ff2.P$a1$1$1$1$_C$1$1$WW2$1$~~1(2(3.P#5\
(6(2#5.q9!~B!WD(5/
isPrimePow_pow_iff 2 p7#2/7$p4.a4$dz9$1$qc3#1#0#4#3!p7(7(2/
isProperMap_iff_isClosedMap_and_compact_fibers 3 yA$x1._9.YA!uA#0(4/a6$x1.ZF.vE!rF!WH(4/C$Y1.X4.Z\
5!x5!jH(4/
isProperMap_iff_isClosedMap_of_inj 1 m4$Y1.s1.w2!o3!l4(4/
isReduced_of_noZeroDivisors 1 mE$ly3#9.~B.nB#7.dB#6!lE(7/
isRegular_iff_eq_zero_of_mul 1 z6$i5.K._2.o2!~4!y6(5/
isRelPrime_of_no_nonunits_factors 2 i8$sl3#D.u7#B#2(4/7$sl3#D.u7#A#1(4/
isRightRegular_iff_left_eq_zero_of_mul 2 Y6$jL#5$yj2#5#5#5$wa6#5$yY5#5.X3(2(2.a3#3(6.a3!x5(4/n5$Y\
1$f9#6.o8.r7(3$f9#6.k8.n8(3$ng4#6.z6.k8.n8(4#0(4/
isSMulRegular_map 1 u3$vWC#5.m3.S.g1#0(5/
isSeparable_algebraMap 1 XC!uB/
isSigmaCompact_univ 1 O$ynA#2#1#0(3/
isUniformAddGroup_of_addCommGroup 5 bN$ca2#5#5.nJ.fK!WN!aN(6/kB$aW6#4.r1.wW1(3/_1$lo1#4#4#2#2(4/M\
$v~1#4#4#2#2(4/5$~y6.Y2#4.uH#2.u5!jb1.gI.eI!qY1(9/
isUniformEmbedding_iff' 1 k6$WU.o2.f2.P!d6(4/
isUniformEmbedding_subtype_val 1 b2$Y1$ue8.B#2.H#1.M(5$uG$bv5.B(1$vzA.B#2.M#1(4.H(3$zdC.B#2.H#1.M\
(5$_X1$bv5.B(1.H(2(4/
isUniformInducing_iff 1 e4$ye8#5#4#3#2#1#0(6/
isUniformInducing_iff' 2 Y9$i5.z2.m7.t6!c8!X9(5/2$i5.J.z2.a2!y4!a9(5/
isUniformInducing_iff_uniformSpace 1 g7$i5.J.d2.U!h3!f7(5/
isUnit_iff_dvd_one 1 d8!W8/
isUnit_of_dvd_unit 1 q2$jm3#5#4#3!p2(4/
isUnit_of_mul_isUnit_left 1 h7$fz4#7#6#5#4.f5!f7(6/
isUnit_of_mul_isUnit_right 1 c7$ef8#7#6#5#3.f5!a7(6/
ite_and 2 o5$xZ6#8.f2#7.k2#5#4#3.u2#3$xe1#6#7#0(3$gu1#8.u2#4$te4#6#2#0#8#4#3(6(4$or1#8#3(2(C/o2$x\
Z6#8.f2#7.k2#5#4#3.u2#3$xe1#6#7#0(3$gu1#8.u2#4$te4#6#2#0#8#4#3(6(4$or1#8#3(2(C/
ite_cond_congr 1 y6$gc6#7#6#5#0#4#3#2#2;m4D#1#1;k6D(C/
ite_eq_ite 2 k6$leC#5#4#4#3#2#1#0!Y6(8/0$ud4.P!k6(2/
ite_eq_left_iff 2 z3$r3.Q#0(2/w2$q6.Q$qF#4#0(2(2/
ite_id 1 o2$cfC#1#3#2#0(4/
ite_prop_iff_or 4 m3$aZ1#4#3#0(3/N$q6.e1$qF#4#0(2(2/z1$q6.c1$kk1#4#3#0(3(2/M$aZ1.e1#2#0(3/
ite_zero_mul_ite_zero 2 X8$oo1#7.i3.s1.n3.y1.~1.f1!u7(8/A!Z8/
iterateFrobenius._proof_1 1 j2$bN.o1!i2(2/
iterateFrobenius_inj 2 YB&YQ#8#7.hA.jA#0(5/3&XQ#8#7#2#1!bB(5/
lcm_dvd_iff 4 _A$p4.s6#0(2/l1$p4.s6!fC(2/r4$p4.s6!~G(2/gF!eW1/
le_add_neg_iff_add_le 1 Z3$k_1#6#5#4#3#1#0.d2(7/
le_ciInf 1 X4!W4/
le_ciInf_iff 1 W4$j1$Zc1$~c2#1(1$md3#1(1#2#4|#4$sW2#5$_3#5$r2#5$yW2#5$ri2#5$zB#5#3(2(2(2(2(2$cY4#\
5#4#1(3(3$juB$vA#6(1#5$tm2#6#4(2#3#2#1#0(7^^^^^^^/
le_compl_comm 2 h4$wJ.g1.r1!a4(3/0$i5.c1.r1.g1!c3!h4(5/
le_compl_iff_disjoint_right 2 w6$wJ.m1.i4!p6(3/0$i5.g2.i4.m1!a5!w6(5/
le_csInf_iff 1 Y2$j1$~c2#0(1$I#1(1#2$sW2#3$_3#3$r2#3$yW2#3$ri2#3$zB#3#2(2(2(2(2(2#1(3$dY1#4#2(2$e\
xB$vA#5(1$tm2#5#4(2#3#2#1#0(6^^^^^^/
le_div_iff₀ 1 o7!h7/
le_egauge_smul_right 4 dB!cB/oO$cN$d2.pX1.rW1!nZ1.yW1(5/dG$zcC#E#C.of1.Wq1#9#0#7(7/A!aq1/
le_hasSum 1 _4$jL#D.t3.b3!t4(4/
le_himp_comm 2 k4$wJ.g1.s1!d4(3/0$i5.b1.s1.g1!d3!k4(5/
le_himp_iff' 1 f4$i5.b1.s1.m1!d3!e4(5/
le_himp_iff._simp_1 1 t1$fhB#4#3#2#1#0(5/
le_iInf_iSup 1 q3$rXC#6#5#3.Y3.j2#0!p3(7/
le_iInf₂_iff 3 i4$_b2#5#4#2.v1#1(5/M$xfC#6.k1#3.t1#2(5/A$i3.x1.h2!c5(3/
le_iSup₂_of_le 1 W3$j1$Zc1#0$li6|$eq3#2(1#3#3#3#0(1#6||#4#4#0(1$b3#7$_3#7$r2#7$pi2#7$Yr2#7#4(2(2(\
2(2#3#2#1#0(2(4$zXC$vA#8(1#7#6$oi5#8#5(2#4#3#2#1#0(9^^^^^^^^^/
le_inv_smul_iff_of_pos 1 u7$~i5#B#A#6#5#4#3#2#1#9#0#8.Z5(C/
le_map_inv_iff 2 gA$Yz2#7#7$S^.x1#0.~1!eA(6/1$_J$S$S$S^.g1.y1.W2!hA(6/
le_mem_nhds 1 a2$ZC$yg2#0(1$bg2#1(1$Z~3#2#1#0(3#3#4$pe2#5$cg2#5#3(2#1#0(4$ZXC$tS#6(1$vm2#6#5(2$zf\
2#6#4(2$ge4#6#5#4#3(4#2#1#0(7^^^^^^^/
le_mul_of_one_le_left' 1 j3$j1#0#1$hb1#2(1$pp1#3(1$~e2#4$eL#4$dA#4#1(2(2#0(3$b3#5#1$Y3#5%1$xL#5$n\
f1#5$dA#5#2(2(2(2(3#3(4$yc6$uC#6(1#5#4$Xb1#6#3(2$dm3#6#2(2#1#0(7^^^^^^^/
le_mul_of_one_le_of_le 1 z2$j1#0#1#2$hb1#3(1$rN#4(1$~e2#5$eL#5$dA#5#1(2(2$_3#5#0(2(3$b3#6$_3#6#1(\
2$Y3#6%1$xL#6$nf1#6$dA#6#2(2(2(2(3#5(4$b3#7$_3#7#2(2#5#4(4$ifC$uC#8(1#7#6#5$Xb1#8#4(2$wt1#8#3(2#2\
#1#0(9^^^^^^^^^/
le_mul_of_one_le_right' 1 i3$j1#0#1$hb1#2(1$pp1#3(1$pt2#4$eL#4$dA#4#1(2(2#0(3$b3#5#1$Y3#5%1$xL#5$\
nf1#5$dA#5#2(2(2(2(3#3(4$ye4$uC#6(1#5#4$Xb1#6#3(2$dm3#6#2(2#1#0(7^^^^^^^/
le_neg_iff_add_nonpos_left 1 g3$wm2#5#4#3#2#0#1.o1(7/
le_neg_iff_add_nonpos_right 1 h3$k_1#5#4#3#2#0#1.o1(7/
le_neg_self_iff 1 X5$XH.b2.o2$Y1$r1.c4.o4(2.h3$ZgC#4#4#2#2#0.a2#0.n2(8!W5(4(3/
le_nhds_iff 1 ~7$i3.S.x1!t7(3/
le_nhds_of_limsSup_eq_limsInf 2 l7$df4#B#1#6.e7,y6E#0!k7(7/U$Xn3#B#1#6.f8,o4F#0!j8(7/
le_of_inf_le_sup_le 6 b7$Wf4#6#4.c4.Y4.n2!j4!a7(7/8$Yf4#6.m2#4.Y4.z3!b7!j7(7/X1!h8/0$Wf4#6#4.z3.j\
3.n2!k7!m8(7/8$Yf4#6.m2#4.j3.e3!n8!v8(7/I$Yf4#6.m2#4.e3#3!w8!i9(7/
le_of_isLUB_le_isGLB 2 Z3$wm3#B#A#8#7#6#2!X3(7/C$wm3#B#A#5#8#6!l3!Z3(7/
le_of_le_of_eq'' 1 h1$j1#0#1#2$pp1#3(1$b3#4#0#2#3(4$K#5#3#2(3$yp2$vA#6(1#5#4#3$um2#6#2(2#1#0(7^^^\
^^^^/
le_padicValNat_iff_replicate_subperm_primeFactorsList 1 x6$Y1.l5$r1.k5.R(2$pH.R.k5(2!q6(4/
le_self_pow₀ 1 e5$oa1#4#0(2/
le_sub_iff_add_le 1 j4$k_1#6#5#4#3#1#2.p1(7/
le_sub_iff_add_le' 1 j6$i5.v1.q2.k2!z4!i6(5/
le_sup_iff 1 f6$egC#4#3#1#0#2(5/
le_sup_sdiff 1 x3$x1.u2.h1$wv4#3#2#0#1.f1(5!v3(4/
leftLim_eq_of_eq_bot 1 r8$p4.a4!j8(2/
leftLim_eq_of_isBot 2 f4$ad8#8.Z3#3!e4(4/n2!o6/
leftLim_eq_of_tendsto 3 gA$yr4#C.z4!fA(3/z1$q6.e7$qF.d7!ZC(2(2/Y1$WfC#B.f7.r7.t7.~4!jC(6/
left_eq_dite_iff 2 d5$Y1.l1$r1.Z1.j1(2$pH.j1.Z1(2$kd4.P.c4#0(3(4/w2$qI.P.c4$qF#4#0(2(3/
left_eq_mul₀ 1 t4!m4/
left_mem_segment 1 xI!qI/
length_permsOfList._f 1 gC&ZQ.w3.y3(2/
lift_rank_le_of_injective_injectiveₛ 5 lG$fg4.~7(1/1$Wv6.~7.d9$ru6$ulA$nW3.~7.d9(3!mG(2(3/s1$wsC.\
_9(1/1$~u6._9.bB$su6$tlA$gu6._9.bB(3!fI(2(3/W1$X~A!cJ._9(2/
lift_rank_mul_lift_rank 3 qq1$_r7.jK#L.cK#I.Zn1.xN.zp1(7/eF!qZ2/x5!nf2/
limsInf_eq_of_le_nhds 2 cA$pd6#9.c2.m7.w7.s6!bA!Z8(7/~1$jo7#9.k9(2/
linearIndepOn_iffₛ 6 ff1#0/W7#0/_1!eo1/k5!tt1/l7!~_1/t2!uX2/
linearIndepOn_pair_iff 1 wM$_J$S$S$S^.i5.b5.j9!vM(6/
linearIndependent_algHom_toLinearMap 1 sD$bhC#8#7#6#5#4#3#2#1#0(9/
linearIndependent_iff 1 ~A$i3.d1.p5!tA(3/
linearIndependent_iff' 1 ZK!YK/
linearIndependent_iff'' 1 kX1#2/
linearIndependent_iff'ₛ 6 wJ$xY4#C#C.WA#B#9#9.fA#8.uB#7.hB(B/nA$sB#E.wS.aM!bU(4/v5!Wa1/h4$rqA#E#E\
.ZR#E#B#B._M.zM.lR.kR.vQ(B/x3$x~6.jM#F.mM.rM.Yf1.yf1#1#3(8/tE!~w1/
linearIndependent_iff_injective_fintypeLinearCombination 1 uB$Y1.z4$r1.y4.a3(2$pH.a3.y4(2$i3.y4.a\
3!oB(3(4/
linearIndependent_le_infinite_basis 3 q8$jiC$iu6$gv6.y6._6#1(5/xV!ee1/S!if1/
linearIndependent_le_span_aux' 1 iS$d~6.xB.xB$Wb7$ki6.xB(2.eB.eB$Zb7$ni6.eB(2._B._B$rz7.eB$kG|._B\
(2.hC.hC$Xw4$e_6.xB.eB._B(3.hC(2.tC.tC$Xw4.xB.tC(2.dG.gG$jXC.eB.dG.gG#0(4(I/
linearIndependent_monoidHom 15 pb1!ob1/cL$eu4.ad1#F#8#9.vf1.Ym1#C#7(8/2$eu4.ad1#F#8#9.vf1.dm1#C#7\
(8/h3&yl4#G#F.yi1.qj1.ol1(5/i2&zl4#G#F.yi1.uj1.ol1(5/n4$gw8#J#H.fr1.mr1#1#3#2(7/Z1&xl4#F#E._k1.ob\
2.pd1!Xc2(6/l6&_l4#F#E.pd1.od2!si2(5/6!yi2/1&wl4#F#E.pd1$Wu4.ad1#F.wX2.ek1.nb2(5.WY2.Zm1.bu1.fu1.\
jm1.em1.lm1$Wu4.ad1#F.bn1#8.ad1$g_7#G#G#G,Xn1H$wZ3#G#G#G.un1$wZ3#G#G#G,qc1H#6#0(1$sq3,ad1H#I,dd1H\
,id1H#0#2(6(6$sq3,ad1H#I,dd1H,id1H#0#1(6(6$wZ3#G#G#G.un1$wZ3#G#G#G,qc1H#6#0(1,pd1H(6$sq3,ad1H#I,d\
d1H,id1H#0#1(6(6(6^(5.xk1.yY2.~j1.vo1._k1.kX2!qc2!ww1!zw1!ls1!XZ2!Zp1!ic2!ds1!ib2!wW2!aj2(T/~N&~l\
4#I#H.ha3.ja3.sY3#0!_Z3(7/0$Ye9#I.ca3.f_2$qb8#I.vm2#G(3.X_2.X~2!bb3(7/nB.Yz2/T$p4.zj3!ln3(2/s2&Wm\
4#E#D.vb3.sd3.nd3!lg3!iq3!kp3(8/
linearIndependent_option' 1 ZQ$Xt5#9#8.pN.sN#5.oO(6/
linearIndependent_pow 7 mV$km3#B.oT.tT.jU.nU.vT.eU!sU(8/u7$drA#9#9.pF#9.oF.oF.cI.XI.lI.fI.yH(B/g4\
$v~6.vY1.pF#9.cZ1.hZ1.nZ1.eQ#0(8/0&zj6#9#8.oZ1.na1.qZ1!jd1!qh1(7/2&yj6#9#8$qp7.qL#9.XI.YM.qL$fc6#\
A$F,qLH#0#3(3$qL,vJH#0#3(3#5#0(1,~MH(5^(5.WN.vR.iQ!cR!pV!sh1(9/e8$sbA.uk1.rE#A.nn1._n1.al1$Xs6.uk\
1#8.rE#A.eE.yE.kk1.sk1#6.al1!_p1(B(7/kD$nt1.iC.hy1.p_1.WH.qC!qW2!lX2(7/
linearIndependent_subsingleton_iff 1 o4!h4/
linearIndependent_toLinearMap 2 vA$gpA#8#7#6#5#4#3.p1#0(8/XA$gW7.ZF#B.mK.rK.YH.aH#1#0(8/
linearMap_toMatrix_mul_basis_toMatrix 1 aj1!Zj1/
linearOrderOfSTO._proof_1 1 a4$in2#5#4!_3(3/
linearOrderOfSTO._proof_3 1 Y5$in2#8#7!y4(3/
linearOrderOfSTO._proof_4 1 Y5$in2#8#7!y4(3/
linearOrderOfSTO._proof_5 1 b6$in2#8#7!~5(3/
linearOrderOfSTO.match_1 1 g8!z7/
lipschitzOnWith_iff_norm_neg_add_le 1 qG$i3.c1.x5!iG(3/
lipschitzWith_iff_norm_sub_le 1 j7$i3.Y1.t3!b7(3/
lipschitzWith_sup_right 1 fA&jy6.n3.p8$W9#7$cC#7#6(2$y4#7#7#7$Z5#7$i6#7$W1#7$Z1#7$O#7#6(2(2(2(2(2\
._2.X3(6(3.Y3.k3!v9!bA!i8$vW9(9/
logDeriv_mul 10 qL&ok8#A#8.bF(3/w1&pk8#A#8.sE.WD(4/a8!pV/P&pk8#A#8.wC.yE(4/v3!da1/r4!ze1/f1&ok8#A\
#8.xC(3/g2&ok8#A#8.XD(3/s1!bc1/Q$bZ2#A.rA(2/
lowerBounds_empty 1 _3$ZgB#2.y3(2/
lowerSemicontinuousAt_tsum 1 r3$k2.g1.r1!a2!q3(4/
lowerSemicontinuousWithinAt_sum 1 tE#3/
lt_div_iff_of_neg 3 uE$qj6#8.WG(2/w1$iW2#8.~D(2/r3$vm1#8.~D(2/
lt_div_iff₀ 1 m7!f7/
lt_div_iff₀' 1 u7$ym3#7#7.e2.e2.z2#3#2.n3$iY6#7#6#5#4#3#2#1#0(8$Xd6#7#6#5#4#3#2#1#0(8(A/
lt_iff_exists_add 4 r7$dpB#6.s5.m3(3/h5$yjB#8#1#6.n4!~C(5/w1$iV#9.YE#5!rE(4/a2$pW6.~2.b6.k2!WH(4/
lt_isLUB_iff 1 fE$i3.vA.XB!XE(3/
lt_min 1 l2$j1$XA#0(1#1#2#3$e5#4$l8#4$r2#4$uN#4#3(2(2(2#2#1(4$e5#5$l8#5$r2#5$uN#5#4(2(2(2#3#1(4$i\
e6$vA#6(1$sf3#6#5(2#4#3#2#1#0(7^^^^^^^/
lt_min_iff 1 Z3$qhC#4#3#0#2#1(5/
lt_mul_right 1 _4$Xn3#7.s3.q3#4.u2!z4!i4(7/
lt_of_lt_of_eq'' 1 h1$j1#0#1#2$~y1#3(1$e5#4#0#2#3(4$K#5#3#2(3$_p2$vA#6(1#5#4#3$rf3#6#2(2#1#0(7^^^\
^^^^/
lt_of_lt_of_le' 1 h2$j1$rN#0(1#1#2#3$e5#4$l8#4#3(2#1#2(4$b3#5$_3#5#4(2#1#2(4$biC$vA#6(1$oX1#6#5(2\
#4#3#2#1#0(7^^^^^^^/
lt_of_mul_lt_mul_left' 1 w1$j1#0#1#2$eh1#3(1$~y1#4(1$vY5#5#1#0(3$e5#6#1$n5#6#6#6$a7#6#2(2#5#4(6$n\
5#6#6#6$a7#6#2(2#5#3(6(4$zhC$uC#7(1#6#5#4$qg1#7#3(2$bb6#7#2(2#1#0(8^^^^^^^^/
lt_top_iff_ne_top 1 f1$ZC$~f2#0(1$~Z2#1$WS#1$_R#1#0(2(2(2#2$cuB$tS#3(1$yf2#3#2(2$zZ2#3$WS#3$_R#3#\
2(2(2#1(3#0(4^^^^/
lt_top_of_lt 1 o1$ZC$bg2#0(1$~Z2#1$WS#1#0(2(2#2#3$pe2#4$cg2#4#3(2#1#0(4$euB$tS#5(1$zf2#5#4(2$zZ2#\
5$WS#5#4(2#3(3#2#1#0(6^^^^^^/
map_add_eq_zero 1 a7!z6/
map_add_left_nhds_zero 1 t4!k4/
map_coe_atBot_of_Ioo_subset 1 rG!qG/
map_coe_atTop_of_Ioo_subset 2 tD$h7.n8.fC.mB!mD(4/e6!wJ/
map_eq_zero._simp_1 1 X3$sbB#9#8#7#6#5#4#3#2#1#0(A/
map_equiv_removeNone 2 tH$d_2.i8.xD.~F.cB#0$me1#7#2(2(6/s1$me1#8#4(2/
map_finset_sup' 5 s5$zs3#A#9#7.g3.g3!q4!k3.q3.m4$pt3#9#B#A.y2#1(5(A/k3#1/y3$zs3#E#D#B#3#3!a9#1.b8\
.m9$pt3#D#F#E.f7#5(5(A/J!t7/E$zs3#E#D#B.n7.n7!rD!t7.b8.m9$pt3#D#F#E.f7#5(5(A/
map_indicator 1 t4!k4/
map_inv₀ 1 YG!xF/
map_mul_eq_one 1 a7!z6/
map_mul_zero_of_map_zero 2 n5&Xt2.s3#5.v3#1(4/A&Wt2.n3#5.s3.v3!x5!n5(6/
map_natCast 1 i3$wbA#5#7#6#4#3#2#1(7/
map_ne_zero 2 f8$bd3#B#8#2#1(4/~B$bn3#E.s9.cH#0.eH(5/
map_ne_zero_of_mem_nonZeroDivisors 1 l8$b_2#B.q3.h5#2!s7(5/
map_nhds_induced_eq 1 a5$sB.B.d1.h3!z4(4/
map_nhds_induced_of_mem 1 a4!z3/
map_nhds_subtype_val 1 j3$ajC.V#3#2.a1#0(5/
map_nnratCast 1 x8!o8/
map_nsmul._f 1 _9!t9/
map_pow._f 1 XA!w9/
map_pow_le_pow._f 3 i9&gm3.t7.X7!z8(3/p3$trC#B.Z5#6.~A(4/z4&hm3.hA.sB.i5.ZB.cE.fA!tD!eF!XD!uH(A/
map_ratCast 1 aE$jL#6.d2.WD!zD(4/
map_real_smul 1 aA$_~9$0$7$4$6.e2$mR$km5(7/
map_wittPolynomial 2 cD$Xb2.p1.f1.i2.q2(4/jI$z_1#7#5.XH.eH#3.oK#1(7/
map_wittStructureInt 16 oF!nF/bV$fx2.h5.e5.s5.w5(4/e7$sZ5$2.aQ$lH.fn1#1(5/e1$Xh3.Wd1.kS.~l1.ah1.k\
m1.Xq1.co1(7/m1$ah3.Wd1.kS.un1.fi1.km1.~p1#1(7/W1$ah3.Wd1.kS.un1.fi1.km1.Yo1.bo1(7/Q$c6.dw1.gw1$b\
t1#4#1(2#0(4/l1$sZ5$h1.aQ$qE.th1#1(5/aI$lr1.zz1.hz1.W_1.e_1.t~1.bg2!fk2.sI(8/m1$fx2.fX2.YO.bd2.ed\
2(4/8$eX3.aH.XH.dH.hH.XW2.ud2!Zm2#1(8/hL$gq2$1$jU#8$di1$1$jU$ne2$1$ZM$g5$yp1$tg2$1$df2$lQ$lz1$kz1\
(5(5(3#3!nb3(6/0$jm1.~m2!ob3(2/q2!de3/B$Y1.nX3.dX3!qb3!pe3(4/1$y~9.Yn2!re3(2/
map_zpow' 2 ~8$wq4#A.e4.z6!u8(4/W4!xC/
map_zsmul' 2 Z9$wq4#A.g4.X7!y8(4/c4!bD/
max_add 1 c2$pnB#6#4#5#3#2#1#0(7/
max_assoc 1 mF$avC#4$XD#4$W3#4$X5#4#3(2(2(2#2#1#0(5/
max_choice 2 y4$WQ.g2.i2!h4(3/k1$mM.g2.i2!u5(3/
max_comm 1 d2$bvC#3$XD#3$W3#3$X5#3#2(2(2(2#1#0(4/
max_def' 1 r3!k3/
max_eq_left 1 i2$o_2#4$XD#4$W3#4$X5#4#3(2(2(2#2#1#0(5/
max_eq_right 1 Y2$wg4#4$XD#4$W3#4$X5#4#3(2(2(2#2#1#0(5/
max_idem 1 z2$za6#1.J(2/
max_le_add_of_nonneg 1 y5$njC#8#7#3#2.r4!n5!w5(7/
max_left_comm 1 t3$nvC#4$XD#4$W3#4$X5#4#3(2(2(2#2#1#0(5/
max_mul_mul_right 1 v3$j1$XA#0(1$eh1#1(1$~e2#2#0$_3#2$r2#2$d5#2$z4#2$W3#2$X5#2#1(2(2(2(2(2(2(3#3#\
4#5$hjC$uC#6(1$Wr6#6#5(2$qg1#6#4(2#3#2#1#0(7^^^^^^^/
max_rec 2 p3$r3.n2.f4(2/O$r3.u3#1#0(1(2/
max_self 1 W3$zn3#2$XD#2$W3#2$X5#2#1(2(2(2#0(3/
max_sub_max_le_max 1 y7$Y1.x2.q3!r4!x7(4/
max_sub_min_eq_abs 1 X7!w6/
max_sub_min_eq_abs' 4 qA$Y1.t9.w9!lA#0(4/d1$h7#7.m8.Y7$sh2#7#6.m8#1#2$We7#7#6#2#1(4(6(4/s2$Y1.xD.\
_D!kE#0(4/5$h7#7.n4.m4!qE(4/
max_sub_sub_left 1 k7$h7#6.p2.d2$iuC#6.k1._1!n6$xy4#6.g6.l6#3(4#1#0#2(8(4/
max_zero_sub_max_neg_zero_eq_self 4 k8$Y1.n7.r7!W8#0(4/P!~8/e1$Y1.y9.~9!fA#0(4/D!vA/
maximalFor_eq_iff 1 w6$fZ6#5#5$xO#5#4,w1H#3#0(1(4$xO#6#5#4#1(1,w1I(4|^#0(3/
maximal_iff_forall_gt 1 m5!l5/
measurableAtom_of_measurableSingletonClass 1 j2$k2.o1.~1!c2$ekC#3#2#0(3(4/
measurableAtom_subset 1 n4$aiA#5.Q.a1.m1#3#3#0$ZiA#5,v1F,x1F#1(4(8/
measurableDiv_of_mul_inv 2 g7$ko1#5#6|#5#6|$S^.k1.y1.t2!f7(6/u1$ko1#5#6|#5#6|$S^.k1.j8.s8!Y9(6/
measurableSMul_of_mul 2 W2$Wp8#4#2#3#1#0(5/I$Xp8#4#2#3#1#0(5/
measurableSet_bddAbove_range 1 yL$WD$1$t9$1$YD(2(2/
measurableSet_inl_image 2 h4$qlA#4.G.U#0$xvA#4#3(2(5/h1$i3.Y1.d1!l5(3/
measurableSet_inr_image 2 e5$rlA#3.H.U#0$_vA#4#3(2(5/E$i3.Y1.d1!l5(3/
measurableVAdd_of_add 2 W2$to8#4#2#3#1#0(5/I$so8#4#2#3#1#0(5/
measurable_const' 1 gD$dl3#5#7|#5#7|$S^.b1#2.W2!fD(6/
measurable_eq_mp 1 e4!d4/
measurable_from_prod_countable_left 1 z6$p4.n2!r6(2/
measurable_measure_prodMk_left_finite 2 ah1!zg1/l1$wl3#C.di1.ki1.vh1#0(5/
measurable_of_isClosed 2 a5$jd8#9#7#1#0(4/2$bp8#8.x1#4!c5(4/
measurable_of_tendsto_metrizable 1 t2$WD$1$t9$1$YD(2(2/
measurable_of_tendsto_metrizable' 2 k6!j6/p2!X9/
measurable_piCongrLeft 1 v5!u5/
measurable_pi_iff 1 kA$i3.~8.b2!cA(3/
measurable_tProd_elim._f 3 xD$h~4#E#4#6#5#1#3(6/h2$nk8#E#D#6#4#5#B#3#1#0(9/Y1$h~4#E#4#6#5#1#3(6/
measure_Ioc_lt_top 1 X3$sp1#8#4#3.z1!W3.s1!q2(7/
measure_Ioo_lt_top 1 X3$sp1#8#4#3.z1!W3.s1!q2(7/
mem_balancedCore_iff 1 w5$i3.k4._1!o5(3/
mem_ball_iff_norm 1 X4$ob4#4.N#2#1#0(5/
mem_ball_zero_iff 1 m4$i5.o1.i2.W2!m3!l4(5/
mem_closedBall_iff_norm 1 X4$pa4#4.N#2#1#0(5/
mem_closedBall_zero_iff 1 m4$i5.o1.i2.W2!m3!l4(5/
mem_closure_iff 1 g5$Xv3#9#8#4#3(4/
mem_closure_iff_frequently 2 y7!z6/1$i5.N.v3.~2!z7$XH.u3._2!j4(3(5/
mem_closure_iff_nhds_basis' 1 w6$i3.x2.Z2!o6(3/
mem_closure_of_mem_closure_union 2 _A$x1.oA.m9!wA#1(4/4$Y1.~1.t2!k3!YB(4/
mem_closure_zero_iff_norm 2 m6!f6/0$i5.w2.k4.n2!b5!m6(5/
mem_leftAddCoset_iff 1 xC$j1$X~2#0(1$I#1(1#2#3$dkC$vL#4(1$Wc3#4#3(2#2#1#0(5^^^^^/
mem_leftCoset_iff 1 oC!fC/
mem_nhdsLE_iff_exists_Ioc_subset' 4 sC$du2.lA(1/_3$tv3$S.X9.c9!sC(4/p1$jb9.rA(1/A$tv3$S.X9.rA!fI(\
4/
mem_nhdsSet_iff_exists 1 i4!b4/
mem_nhdsSet_iff_forall 1 y4$i3.w2.p1!q4(3/
mem_nhds_prod_iff 1 e8!X8/
mem_nhds_uniformity_iff_right 1 k4$i3.S.c2!c4(3/
mem_of_mem_permsOfList._f 1 j9$va4.x5#3.o7(3/
mem_permsOfList_of_mem 5 uG$ax7#A#A.XG,nGF.YG#5#0(7/vC!hT/0!oT/1!qT/6$mM.jI.sJ;wTF(3/
mem_sphere_iff_norm 2 i3$jx5#4.N#2#1#0(5/R$i3.S._1!W4(3/
mem_sphere_zero_iff_norm 2 i3$jx5#3.M.k1#1#0(5/Q$i3.o1._1!~3(3/
mem_tangentConeAt_of_add_smul_mem 5 oF$awC#G#5#B#2.dA.qE#4#1(8/8$_h7#G#F#5#B#A$a6#G$rD#G$qD#G.~B(\
2(2(2.WB.eC#9#2#4!oF#6(D/k1$X~B#G#5#B#2.dA.qE#4#1(8/e6!jN/A!rN/
mem_tangentConeAt_of_frequently 4 zE$ds4#6#D#3#5.k5.dD#2(7/Y3$WwC#D#6#A.t6.l5.~6#3!zE!_H(9/g6$x1.\
qN.uN!dO#2(4/F$ds4#7#E.h8#6.j9.qO#1(7/
mem_tangentConeAt_of_openSegment_subset 4 ~6$vF/f2$WoC$0.e2$v4.m5(4/m5&8/~F&zV#1!vU(2/
metricSpacePi._proof_1 1 ~2!Y2/
min_add 1 e2$qnB#6#4#5#3#2#1#0(7/
min_assoc 1 uD$zYC#4$z4#4$W3#4$X5#4#3(2(2(2#2#1#0(5/
min_comm 1 d2$~YC#3$z4#3$W3#3$X5#3#2(2(2(2#1#0(4/
min_def' 1 r3!k3/
min_eq_left 1 n2$j1$XA#0(1#1#2$b3#3$_3#3$r2#3$uN#3#2(2(2(2#1#0(4$fe6$vA#4(1$sf3#4#3(2#2#1#0(5^^^^\
^/
min_eq_right 1 d2$j1$XA#0(1#1#2$b3#3$_3#3$r2#3$uN#3#2(2(2(2#0#1(4$ge6$vA#4(1$sf3#4#3(2#2#1#0(5^^^\
^^/
min_idem 1 z2$xaC#1.J(2/
min_le_emultiplicity_add 1 v7$x1.h6.d6$mqC.X6.a6(2!u7(4/
min_le_max 1 w1$gZC#3.K#1#0(4/
min_le_min_right 1 p1$ZC$Wt2#0(1#1#2#3$oe2#4$WS#4$_R#4$kdA#4$yf8#4$_x1#4$x~1#4#3(2(2(2(2(2(2#1#2(\
4$pjC$tS#5(1$vv2#5#4(2#3#2#1#0(6^^^^^^/
min_left_comm 1 t3$iZC#4$z4#4$W3#4$X5#4#3(2(2(2#2#1#0(5/
min_rec 2 p3$r3.n2.f4(2/O$r3.u3#1#0(1(2/
min_self 1 W3$_l3#2$z4#2$W3#2$X5#2#1(2(2(2#0(3/
minpoly.aeval_ne_zero_of_dvdNotUnit_minpoly 1 ~V&aQ.mI.kH.yJ!xK!zV(5/
minpoly.algHom_eq 2 aM$ZW7.YG.k5.bG.lG.tG.yJ!XM#0(8/Z8$WpA#E#D#C.yR.~R#8.YS#7(8/
minpoly.coeff_zero_eq_zero 1 ~9$s~1#9#8.W6.j5#4(5/
minpoly.degree_eq_one_iff 1 cM!zL/
minpoly.degree_le_of_ne_zero 3 oF$bw2#8#7.f5.e9#4#2.d8#3(8/x1$_w1#7.kA.fC#0.hC(5/9!lH/
minpoly.dvd 1 iL$x1$K$J#9$A#9$tI#9$gI#9#7(2(2(2(2$~~3#9$tI#9$gI#9#7(2(2#3.XE(4$Y3$J#9$A#9$tI#9$gI\
#9#7(2(2(2(2%0$u3$J#9$A#9$tI#9$gI#9#7(2(2(2(2$YB#9$A#9$tI#9$gI#9#7(2(2(2(2(2(3(3$ZY7$J#9$A#9$tI#9\
$gI#9#7(2(2(2(2$tsC$J#9$A#9$tI#9$gI#9#7(2(2(2(2$__1$J#9$A#9$tI#9$gI#9#7(2(2(2(2$WZ2$J#9$A#9$tI#9$\
gI#9#7(2(2(2(2$ua2$J#9$A#9$tI#9$gI#9#7(2(2(2(2$~5#9$A#9$tI#9$gI#9#7(2(2(2(2(2(2(2(2.XE#3(4$yx9#9$\
tI#9$gI#9#7(2(2#3.XE!gG(5!hL(4/
minpoly.dvd_map_of_isScalarTower 1 hA!aA/
minpoly.eq_X_sub_C_of_algebraMap_inj 6 tI$s~3#7#6#5.n8.f9#4#3.b6(8/y5$og4#6.pN.rC.b6!~M(5/ZI$fy9#\
A#A.WU.WU#2.af1#0#1(8/1$x1.dd1.hd1!ud1!vg1(4/x4$sw9#A.vZ1.WU#2$Y1$F.xO.zf1$X1.xO$x~A$1$gbC(2.vZ1(\
3(3.hd1$_w9#A.WU#2.vZ1#0(5!wg1(4(5/0$Y1.ki1.Yi1!vj1!sl1(4/
minpoly.exists_algEquiv_of_root' 1 xE$XY7#C#B._D.tE.rD(5/
minpoly.irreducible 3 eJ$my3#E.kF.dD!qE.wC.iD!dJ(7/Z8&Xm4#G#E#7#6.YN#3(6/B$x1.h6.t4$hi1.f6.p4.s4!\
v7(4!tR(4/
minpoly.mem_range_of_degree_eq_one 3 o6!n6/b9$mW6#8#7#6#5#4.hC(6/YI$f_B#7.jE#3.~G!wX1(5/
minpoly.natDegree_eq_one_iff 1 g6&yM/
minpoly.natDegree_pos 6 q3$Zh2.~1(1/0!q3/rD$Xn5#8.Z4.~4.b5.w5.r6.a8!fH(8/8&ky6#8#6.b8.g4.s6!oH!o7\
!hH(8/X6$zr5#9.l5#8.j5.ZI.mI.cI#5(8/1$ao5.oI.l5#8.~I.XM.kM!sN(7/
minpoly.root 4 ZA$da8.g2$lD.g2.k5(2.n2.q4!t8!i8!XA(7/i4!lE/t1!dG/lE$s~3#B#A._C.xP.aM#8#6#5(8/
minpoly.unique 3 pK!gK/n5&ya9#B#9.vM.tM!zP!oO(6/5&xa9#A#8.XA#4!fQ(5/
minpoly.unique' 3 de1$cO.iU.iU$1^.~W1.vN.la1#2(6/O&yl9.tZ1.WX1.ZX1.hZ1!fa1!ze1!ee1(7/i8&zl9#G#E#A\
(3/
minpoly.zero 3 h7$s~1#5#4.w1.X2#1(5/W3$Zg2#5.x1(2/Y2&ey9#5#3.a3.w3._4.l5!kC!i7!jA(9/
mk_eq_mk_of_basis 1 XJ$Y1.d5$Wd5$Wr4#A#9(2(1$Yv6#A#9(2$c6.d8$Wd5$Wr4#A#9(2(1$xiB#A#9#4#1(4!_I(4(4/
mod_addOrderOf_nsmul 1 r9$j1$af1#0(1#1$1$lrC$vL#3(1$pf1#3#2(2#1#0(4^^^^/
mod_addOrderOf_zsmul 1 bC$j1$X~2#0(1#1$2$sxC$vL#3(1$Wc3#3#2(2#1#0(4^^^^/
monotoneOn_of_deriv_nonneg 1 Z7&lo5#2#4.s4.u4!Y7(5/
monotoneOn_of_hasDerivWithinAt_nonneg 1 d8&qv3.b5.v5!c8!X8(4/
monotone_dual_iff 2 ~4!u4/0$i5.p2.X3.v2!Y4!~4(5/
monotone_of_deriv_nonneg 2 Y5$tA$0$W7(2/a1$jM/
mulPosReflectLT_iff_contravariant_pos 2 eC$ea1#8#7#3.pB!XC(5/C$ea1#8#7#2.pB!XC(5/
mul_add_mul_le_mul_add_mul 3 wF$mg2#H#G#E#C#4(5/m2$mg2#H#G#D#C#4(5/v2$arB#H.ZE.hH.gG.yA#8!aL.kG(8/
mul_boole 1 p4!g4/
mul_dite 1 p4$tW6#6#6,UF#5#4,a1F,e1F(7/
mul_div_assoc 1 x5!q5/
mul_div_cancel_left_of_imp 1 r5!k5/
mul_div_cancel_left₀ 1 b5!_4/
mul_div_cancel_of_imp 4 h8#0!g8(1/H$syB#6#5.i6(3/q2$bd3#5#4#2#0(4/9!qB/
mul_div_cancel_right 1 p3$j1$nc1#0(1#1#2$fW6$uC#3(1$cc1#3#2(2#1#0(4^^^^/
mul_dvd_mul 1 w9$bf6#B#A#3#1#2#0(6/
mul_dvd_mul_iff_left 1 b6$it3#7#7.~1$~lC#7.y1.t5#5#4#1(6#2.r2.l2$oz5#7.f2#4#3#0(5(8/
mul_dvd_mul_iff_right 1 b7!_6/
mul_dvd_mul_left 1 l4$h7#7.l3.h3!e4(4/
mul_eq_left 1 a4$WF$~X5#0(1$vc8#1$wb3#1$fv1#1$ev1#1#0(2(2(2(2#2#3$tqB$fQ#4(1$Xk4#4#3(2$zq6#4$wb3#\
4$fv1#4$ev1#4#3(2(2(2#2(3#1#0(5^^^^^/
mul_eq_left₀ 2 w4$zZB#5.p1.p4#1#4#3.h2#0(8/c1$Y1.j2.m2$pH.v1.i2(2!W6(4/
mul_eq_mul_left_iff 2 i6$p4.w2#0(2/m1#0/
mul_eq_one_iff_eq_inv 1 t6$YA$Wv1#0(1#1#2$xqB$dN#3(1$vt1#3#2(2#1#0(4^^^^/
mul_eq_one_iff_inv_eq 1 ~4$k2.g2$r1.Z2.e2(2$jb2.e2.Z2(2!u4(4/
mul_eq_right 1 b4$WF$~X5#0(1$ae8#1$wb3#1$fv1#1$ev1#1#0(2(2(2(2#2#3$uqB$fQ#4(1$Xk4#4#3(2$~q6#4$wb3\
#4$fv1#4$ev1#4#3(2(2(2#2(3#1#0(5^^^^^/
mul_eq_zero_iff_right 1 y3$i3.v1.y1!q3(3/
mul_finprod_cond_ne 4 d8$yd2#7.Z6.q6.y6#1(5/w3$pv4#7#6.m6#4#1(5/c3$x~B#6#5#4#3.XF.rD#0(7/e5$x1.XK\
.nJ$ey7#7#6.m6#4#3(5#0(4/
mul_finsum 4 z5$lf4#5.~3#1#0.Z3(5/r1$lf4#6.c6#2#1.X3(5/m5$dZ6#7#6.Y9#3$c6$R$og2#7,wBF(2(1$kp5#7,w\
BF(2$xq5#7,wBF(2#0(4(5/6$mf4#6.c6#2.c9!aD(5/
mul_inv 1 X4!u3/
mul_invOf_cancel_right' 1 l4!c4/
mul_invOf_eq_iff_eq_mul_right 1 u4$pr3#5.W2#3.x1!o4(5/
mul_inv_cancel 1 l4$j1$nc1#0(1#1$aW6$uC#2(1$cc1#2#1(2#0(3^^^/
mul_inv_cancel_left 1 l5$j1$nc1#0(1#1#2$gc4$uC#3(1$cc1#3#2(2#1#0(4^^^^/
mul_inv_cancel_right 1 f5$j1$nc1#0(1#1#2$mrB$uC#3(1$cc1#3#2(2#1#0(4^^^^/
mul_inv_eq_iff_eq_mul 1 o7$YA$Wv1#0(1#1#2#3$cW6$dN#4(1$vt1#4#3(2#2#1#0(5^^^^^/
mul_inv_eq_one 1 p4$YA$Wv1#0(1#1#2$rrB$dN#3(1$vt1#3#2(2#1#0(4^^^^/
mul_inv_le_of_le_mul₀ 2 nB$Wq2#C.q7#8.aA!gB(5/s1$Y1.u5.fC!ZD#1(4/
mul_ite_zero 1 c4!z3/
mul_le_mul' 1 g3$j1#0#1#2#3$eh1#4(1$rN#5(1$pt2#6#1$_3#6#0(2(3$~e2#7#2$_3#7#1(2(3$b3#8$_3#8#2(2#7#\
6(4$b3#9$_3#9#3(2#6#5(4$yqB$uC#A(1#9#8#7#6$qg1#A#5(2$wt1#A#4(2#3#2#1#0(B^^^^^^^^^^^/
mul_le_mul_of_nonpos_left 4 ZB$vn2#D#C#8#1#A(5/p3!mE/p3$vn2#D#C#8#1#9(5/v1$iV#D$ee2#D#D#D$qa6#D$g\
i4#D.zD(2(2$wv1#D%0$tj3#D$oi4#D.zD(2(2(3.Z6(6.Z6$pi4#D.zD.Z6(3(4/
mul_le_of_le_of_le_one 1 z2$j1#0#1#2$hb1#3(1$rN#4(1$pt2#5$eL#5$dA#5#1(2(2$_3#5#0(2(3$b3#6$_3#6#1(\
2#4#3(4$b3#7$_3#7#2(2#6$Y3#7%1$xL#7$nf1#7$dA#7#3(2(2(2(3(4$brB$uC#8(1#7#6#5$Xb1#8#4(2$wt1#8#3(2#2\
#1#0(9^^^^^^^^^/
mul_le_of_le_one_left' 1 a3$j1#0#1$hb1#2(1$pp1#3(1$~e2#4$eL#4$dA#4#1(2(2#0(3$b3#5#1#3$Y3#5%1$xL#5\
$nf1#5$dA#5#2(2(2(2(3(4$crB$uC#6(1#5#4$Xb1#6#3(2$dm3#6#2(2#1#0(7^^^^^^^/
mul_le_of_le_one_right' 1 Z3$j1#0#1$hb1#2(1$pp1#3(1$pt2#4$eL#4$dA#4#1(2(2#0(3$b3#5#1#3$Y3#5%1$xL#\
5$nf1#5$dA#5#2(2(2(2(3(4$drB$uC#6(1#5#4$Xb1#6#3(2$dm3#6#2(2#1#0(7^^^^^^^/
mul_left_cancel_iff 1 q1$j1$eh1#0(1$qy4#1#0(2#2#3#4$YW6$uC#5(1$qg1#5#4(2$ak4#5#4#3(3#2#1#0(6^^^^^\
^/
mul_left_eq_iff_eq_invOf_mul 1 a5$pr3#5.~1#3.x1!_4(5/
mul_left_inj_of_invertible 1 ~4$bf8#5#4#1#3#2$dc6#5#4#1#0(4(6/
mul_left_iterate_apply_one 1 t4!k4/
mul_left_mono 1 j1$j1#0$eh1#1(1$rN#2(1$~e2#3#1$_3#3#0(2(3$hrB$uC#4(1#3$qg1#4#2(2$wt1#4#1(2#0(5^^^\
^^/
mul_lt_mul_of_neg_left 5 cC$tw2#D#C#8#1#A(5/p3!pF/W1$_hC#D.b7.X7.Z7.f6!_F!wG(7/o2$tw2#D#C#8#1#9(5\
/v1$iV#D$ee2#D#D#D$qa6#D$gi4#D.WF(2(2$wv1#D%0$tj3#D$oi4#D.WF(2(2(3.Z7(6.Z7$pi4#D.WF.Z7(3(4/
mul_mem_nonZeroDivisors 3 _A$rP#6.j6.s7#0#3(5/j3$rP#6.j6.qC#0#4(5/d1$YZ4#4.a2.k2#2#1!lF!pF(7/
mul_ne_mul_right 1 f1$j1$eh1#0(1$qy4#1#0(2#2#3#4$irB$uC#5(1$qg1#5#4(2$ak4#5#4#3(3#2#1#0(6^^^^^^/
mul_neg_iff 1 pF$rt1.ZB.l5.dB.r5$WU.YB.k5.h5!uD(4$WU.cB.q5.o5!hF(4(6/
mul_neg_one 1 m3!d3/
mul_nonneg_iff_of_pos_left 1 hG$vlC#6#5#4#2#3#1#0(7/
mul_nsmul' 1 v3!o3/
mul_nsmul._f 3 u6$sB#7.c3.Z5!n6(4/1!v6/v4!pB/
mul_one_div 1 g5$jL#3.w1.~3!Z5(4/
mul_one_sub 1 u6$Y1$uG#3$uy1#3#3#3.q1.t2.f2(6.g2(3$uG#3.t2#1(3$pg4#3.n1.f2.t2#1(5!n6(4/
mul_pow._f 2 m8$ud1#7.g7.o4!f8(4/m5!yD/
mul_pow_sub_one 2 b4$fsC#4#3#0.c2(4/b1$~s1#2#1(2/
mul_right_cancel_iff 1 ~1$j1$eh1#0(1$Ze8#1#0(2#2#3#4$dW6$uC#5(1$qg1#5#4(2$_q6#5#4#3(3#2#1#0(6^^^^\
^^/
mul_right_comm 1 z4$pZB#4.d1#2#0#1(5/
mul_right_inj 1 Z1$jlC#5#4#3#2#1#0(6/
mul_right_inj_of_invertible 1 w4$df8#5#4#1#3#2$dc6#5#4#1#0(4(6/
mul_right_mono 1 j1$j1#0$eh1#1(1$rN#2(1$pt2#3#1$_3#3#0(2(3$XsB$uC#4(1#3$qg1#4#2(2$wt1#4#1(2#0(5^^\
^^^/
mul_self_add_mul_self_eq_zero 2 bC$kg1.q5.r4.t5.u4!aB!zB(6/0$i5.n4.u5.v4!Y9!bC(5/
mul_self_eq_zero 1 _2$i3.i1.l1!s2(3/
mul_self_inj_of_nonneg 2 XG&za9#C#B#6#7#0#2(6/i1&_a9#9#8#4#3#0(5/
mul_self_lt_mul_self 1 _3$nlC#8.v2#5#4#5#4.W3#3#2#0#0#1#1(D/
mul_smul_one 2 b6!a6/1!c6/
mul_two 1 l4$yc5#2.K#0.u2.u2(5/
mul_zpow 2 o6!f6/k6!wC/
mul_zsmul 1 _3!t3/
mul_zsmul' 4 vE!pE/0$Y1.iD.xC!uD!vE(4/f7!_L/0$Y1.XL.vK!eL!aM(4/
multiplicity_eq_zero 1 a4!z3/
multiplicity_mul 1 gF$dmC#B.gA#8.tD.yD$kzB#B.gA#8.tD.yD#1#0(7(6/
multiplicity_pos_of_dvd 2 t7$oc3.t5#0(2/2$x1$F$1.t5.k1(3.Z2$emC#6#5#4#3#1(5!t7(4/
multiplicity_self 2 _H$nk7#9.ZH#6#6#5#0(6/Z2$x1.jJ$s5$_a1.jJ!XK(2$xA#9.cJ(2(4/
natCast_mem 1 r6$fx3#7#6#1(3/
ne_top_of_le_ne_top 1 k2$ZC$~f2#0(1$~Z2#1$WS#1$_R#1#0(2(2(2#2#3$ih1#4#0$Wj3#4$Wj5#4$WS#4$_R#4#3(2\
(2#2(3(2(3$oe2#5$WS#5$_R#5#4(2(2#2#1(4$imC$tS#6(1$yf2#6#5(2$zZ2#6$WS#6$_R#6#5(2(2#4(3#3#2#1#0(7^^\
^^^^^/
ne_top_of_lt 1 u1$ZC$bg2#0(1$~Z2#1$WS#1#0(2(2#2#3$pe2#4$cg2#4#3(2#1#0(4$hmC$tS#5(1$zf2#5#4(2$zZ2#\
5$WS#5#4(2#3(3#2#1#0(6^^^^^^/
negPart_eq_zero 2 Z5$Yg8#4#2.t2#0#1(5/8$i3.i2.w2!a5(3/
neg_abs_le 1 e8$~e4#5.Z3.t3#1!t7(5/
neg_add 1 X4!u3/
neg_add_eq_iff_eq_add 2 f7!a7/2$jt3#4#4.o1$WsB#4.V$di4#4$ci4#4$ch4#4$_h4#4#3(2(2(2(2.n1(4#1.v1#0;\
f7F(8/
neg_add_eq_zero 2 k4!d4/0$i5.W2.e2.Z2!d3!k4(5/
neg_add_le_iff_le_add 1 o4$wm2#6#5#4#3#1.d2#0(7/
neg_convexOn_iff 4 cU$la2#M.hO.yR.zS.~R.YT!XU!bU(8/Y8!ec1/p2$la2#M.pc1.od1.yd1.sd1._d1!se1!ye1(8/\
f1$la2#M.pc1.yd1.uP._d1.yP!Zg1!cg1(8/
neg_div' 1 X4$h7#4.Y2._1!w3(4/
neg_eq_self 2 z3!s3/0$i5.b1.s1.p1!X3!z3(5/
neg_inv 1 o6$h7#3.w4.x2!h6(4/
neg_le_iff_add_nonneg 1 i3$k_1#5#4#3#2#1.n1#0(7/
neg_le_iff_add_nonneg' 1 h3$wm2#5#4#3#2#1.n1#0(7/
neg_le_neg_iff 3 j4$wm2#6#5#4#3#2.X2.Z2(7/c1$k_1#6#5#4#0#1.z2.~2(7/~2$i3.v4.d2!i8(3/
neg_le_self_iff 1 m6$i3.c2.q2!e6(3/
neg_le_sub_iff_le_add' 1 n6$i5.i2.c3.X3!z4!m6(5/
neg_lt_neg 2 X3$jc2#5.g1(2/t1$Wi4#5.g1(2/
neg_lt_neg_iff 1 x8$ae1.W5.d2!p8(3/
neg_lt_self_iff 2 t7$Wi4#4.Y4(2/a1$i3.c2.q2!q8(3/
neg_lt_sub_iff_lt_add 1 o7!h7/
neg_neg_of_pos 1 g3$jc2#4.f1(2/
neg_nsmul._f 2 m7$ad4#6#5.a4.a4$qi4#6.Z2.a4(3(5/_4$h7#6.zB.tB!gC(4/
neg_one_mul 1 n3!e3/
neg_one_pow_eq_or._f 2 WB!vA/q1!mC/
neg_one_smul 1 q6!h6/
neg_one_sq 1 y3!p3/
neg_one_zsmul_add 2 s5$yf4#3.O#0(3/F$yf4#3.O#1(3/
neg_smul 1 bD!_C/
neg_sq 1 q4$tf6#3.n1#1#0#0(5/
neg_strictConvexOn_iff 3 ie2$cl6#R.dZ2(2/~9$bl6#N.fP(2/t6$x1.zm2.am2!vp2!Zv2(4/
neg_vadd_vadd 1 b6!_5/
neg_zsmul 2 e5$Wh4#4.O#2(3/F$Y1$K#4.m2.l3(3$K#4.l2.l3(3$rf6#4#3.l2(3!e5(4/
nhdsGE_eq_iInf_inf_principal 1 cA$ba6.H.~6.Y2.b2.b5!bA(6/
nhdsGT_eq_bot_iff 3 a7$p4.p3!y6(2/e5$x1.rB.aB$XH.v3.ZB!fC(3#0(4/0$x1.aB.cB!nB!jC(4/
nhdsLE_eq_iInf_inf_principal 1 cA$ba6.H.~6.Y2.b2.b5!bA(6/
nhdsLE_eq_iInf_principal 2 k7$WuB.U#5.r2,v68.i7.c4#0(7/k2!q9/
nhdsLE_sup_nhdsGE 1 x4!q4/
nhdsLT_eq_bot_iff 2 WA$_J$S$S$S^.g7#5#4#3(6/i2$_J$S$S$S^.zA#5#4#3(6/
nhdsSet_empty 1 s2!l2/
nhdsSet_eq_principal_iff 1 i6$Y1.j4$r1.R.h4(2$pH.h4.R(2!b6(4/
nhdsWithin_insert_of_ne 1 vF$sh3#E.nB#5#9!qF(5/
nhdsWithin_inter 1 g7$h7.E.d5.c5$jZC.E.e2.j1.n1(4(4/
nhdsWithin_inter' 1 z4$h7.E.d4.~3!s4(4/
nhdsWithin_inter_of_mem 1 x4$gz2.U.k3.r1.j1!w4(5/
nhdsWithin_pi_eq_bot 1 d6$i3.n1.z2!~5(3/
nhdsWithin_singleton 2 h5$gz2.q3.a4.g1.V!g5(5/6!h5/
nhdsWithin_univ 1 z4!s4/
nhds_basis_opens' 1 l7$pW6.b1.W1.o1!k7(4/
nhds_comap_dist 1 l5$doC#2.s1#0(3/
nhds_eq_iInf_abs_sub 8 nK!dK/Z3$iW2#7.nG(2/A$Zy5#7.nG.q2!yN#1#0(6/z1$vm1#9.i4(2/o2!lS/i3!tV/6$Zy5\
#7.nG.q2!yN#0#1(6/X3!bZ1/
nhds_eq_order 3 nB$bp2.g8.r7(2/zE$zl3.H.f5#4.rM.kQ(5/3$zl3.H.f5#4.rM.oQ(5/
nhds_eq_order._to_dual_1 9 lF!kF/Y3$bp2.pF._4(2/f4!wM/wA$zl3.H.m4#4._T.sX1(5/3$zl3.H.m4#4._T.wX1(\
5/v4!pc1/W1!qd1/z1!of1/T!mg1/
nhds_eq_uniformity_prod 1 lA!eA/
nhds_induced 2 j6$wJ.Y2.g3!c6(3/0$i5.t1.g3.Y2!o4!j6(5/
nhds_le_uniformity 1 dB$yrC#A#A.z7.z7.p8.p8#8#8!aB!aB(A/
nhds_prod_eq 2 bB!aB/0!bB/
nhds_top_basis 1 Y9$ZC$yg2#0(1$Wt2#1(1$~Z2#2$WS#2$_R#2$dw1#2$dY2#2$_x1#2$x~1#2#0(2(2(2(2(2(2(2$Z~\
3#3#2$_R#3$dw1#3$dY2#3$_x1#3$x~1#3#1(2(2(2(2(2(3$ff9#4(1$coC$tS#5(1$vm2#5#4(2$vv2#5#3(2$zZ2#5$WS#\
5$_R#5$Yt2#5#3(2(2(2#2(3$ge4#5#4$_R#5$Yt2#5#3(2(2#1(4$vs9#5#0(2(6^^^^^^/
nhds_top_order 2 wA$uXC.l1$s5.v7$Xb6.r8(5/z1!lC/
nhds_translation_add_neg 1 j6!a6/
nhds_translation_mul_inv₀ 1 u5!l5/
nhdset_of_mem_uniformity 2 bG!aG/mK$k2.bW1.yX1$olB.jC.jC.YV.aW1#6(5$k2.yX1.yW1!uY1!ra1(4(4/
nndist_le_pi_nndist 1 u6$x1.a2.w1!z2!t6(4/
nndist_pi_le_iff 1 v5$wV._3._3,i2H^$x8._3$wk3#7#5#0(3(2(3/
nndist_zero_right 1 q4!h4/
nnnorm_eq_zero 1 w5!p5/
nnnorm_pow_le'._f 2 rC$vrC#8.g5#6.qA(4/M$urC$g3.x2.r5.qA(4/
no_small_fermat 6 o5$sW1#9#7#5(3/4&Ym4.t3.v3.r5#2!o5(5/N$sW1#B#8#7(3/4&Zm4._3.W4.o6#3!l6(5/b3!v9/\
~1&zE/
no_small_fermat._proof_1_1 1 s1$cZ6.WE(1/
no_small_fermat._proof_1_2 1 s1$cZ6.WE(1/
nodup_permsOfList._f 7 h5$ul8.m2.z2(2/u3$tj8#C#6#7#5(4/YQ!WZ1/j5!le1/m1$gn3$1$WP#E#D#A#0(6/eF$x1$\
K#P.hu1._r1(3$s5$_a1$K#P.hu1._r1(3!jv1(2#4#7!cu1(2(4/a6$Y1.~A.aC!pC!p~1(4/
nonZeroDivisorsLeft_eq_nonZeroDivisors 1 k4$h7.I$oN.I$fP.I$z4.I$Xu1.I$vW2.I.t3(2(2(2(2.c1.c1(4.c1\
$_l3.I$z4.I$Xu1.I$vW2.I.t3(2(2(2.c1(3(4/
nonZeroDivisorsRight_eq_nonZeroDivisors 1 z2!s2/
nonempty_subtype 1 d2$mw6#2#1#0(3/
nontrivialTopology_iff_exists_norm_ne_zero 1 m4$i3.I.l1!e4(3/
normUnit_coe_units 1 p9$cO#9#9$S^.b5#5#4#3(6/
normUnit_mul_normUnit 2 aD!vB/W3;ZGF/
norm_abs_eq_norm 1 j3$up2#5#3.q1.s1(4/
norm_add_le 1 W8&_l9.g1.Z4.Z2.s6.W2.v5.c3.g3.e3!g4!w6!y5!~7!f5!r7!k6(G/
norm_add_le_of_le 1 r3&oa4.l2#3.n2#2.a2#1#0!x2(8/
norm_add_mul_self 1 xC&bgA.z1.g2.q5.u5!uC(5/
norm_add_sq 7 fN&vw1#6#4.dC.c6.dF.uD(6/P$wX1#6$0.Z5.h5.v5.dC.hL(7/C$wX1#6$0.Z5.h5.v5.c6.gL(7/5$wX\
1#6$0.Z5.h5.v5.dF.uD(7/m6$tZC#6#5#4#3#2#0#1(7/1&uw1.hO.XJ.vD.iL.d6.oL.eC.hF!sO!mO!ZO!dV!gN(D/6&tw\
1.vD.h6.eC.v2.y9.b2.d6!dE!vC!oA!gV(B/
norm_add_sq_eq_norm_sq_add_norm_sq_of_inner_eq_zero 1 vG&ze2.zF.k3.x3.b7.~3!gG!l8!cG(8/
norm_algebraMap' 2 r7&Yt1.c4.h3!c6(3/0&Xt1.Z3.h3.c4!c5!r7(5/
norm_circleMap_zero 1 j5&am4.w2.b2.q2.O.W1!q3!m3!s4(8/
norm_eq_sqrt_re_inner 1 t5&wV.z4.b1.l4!c5!s5(5/
norm_fderiv_le_of_lip' 1 oI&W7#3.bD#2!fI(4/
norm_image_of_norm_eq_zero 4 _J$Y1.jI.iJ!vJ#0(4/0$Y1.pI.jI!WJ!_J(4/3$x1.t9.i8!dA!YK(4/0$x1.i8.z8!\
i9!ZK(4/
norm_image_sub_le_of_norm_deriv_le_segment_01' 1 k8&Yh1.z4#2!j8(3/
norm_image_sub_le_of_norm_deriv_right_le_segment 4 lA$k2.i9.r9!aA!iA(4/i4$jM/x6&l~5$ez2$0#0(2#B#8\
(3/o9&m~5.nQ#8#B!XT(4/
norm_indicator_le_norm_self 1 g3&fP.Z2.o1.l1!f3!~2(5/
norm_inf_sub_inf_le_add_norm 1 WH&n~5.t5.Z3.i3.~2$W9#8$rq1#8.j7(2.t7(3.o2!k6!m5!zG!tG(A/
norm_inner_le_norm 1 f9&Xl3.m1.X4.Z2.X2!e9!t5(6/
norm_intCast_abs 1 e5&lR.e1.k4.b1!n4!y4(5/
norm_intCast_eq_abs_mul_norm_one 1 j9&eq4.q2.x6.a3!c9(4/
norm_le_norm_add_norm_sub 1 Z3&_e2.J.U.v1.p1!Y3!w2(6/
norm_le_norm_add_norm_sub' 1 g5&Yt2.~3.p1.U.J!d4!e5(6/
norm_le_zero_iff 1 u5!n5/
norm_natAbs 1 w8&wV.y5.i2.X2!n6!v8(5/
norm_neg_add 1 k6&wz1._5.o2.Z2!c6!i5(5/
norm_pos_iff 2 c4$qz5$0$4.T.K(4/c1$XH.h2.k4!c5(3/
norm_root_le_spectralValue 27 wB&o8.kA.qA#0!vB(4/yH$ay3#1._F#0(3/0$nQ.WG!tT(2/7&P.fR.dE!vT(3/3&_2\
$a1$0$0$0.fG.XK$E$0$0$0.xL.tH$E$0$0$0.gK._G$G$0$P.kH(3(6(6(6$a1$0$0$0.fG.fN$E$0$0$0.gK._G$G$0$P.k\
H(3(6(6.dE!vN!ZU(5/2&mk8$a1$0$0$0.fG$a1$0$0$0.fG.dE$E$0$0$0.gK._G$G$0$P.kH(3(6(6.tH(6$a1$0$1$0.tE\
$a1$0$0$0.fG.dE$E$0$0$0.gK._G$G$0$P.kH(3(6(6.WG(6$a1$0$0$0.fG.XK$E$0$0$0.gK$E$0$0$0.gK._G$G$0$P.k\
H(3(6.tH(6(6.dE!hJ!bL!bU(7/x6$da1.eZ1.~a1#1$0.sY1.j9(6/d4!gf1/Z3&fy9.~h1.Wd1.pg1.uf1#4!gi1!wh1(7/\
n6&gy9$a1$0$1$0.tE$a1$0$0$0.fG.XX1$E$0$0$0.gK._G$G$0$P.fX1(3(6(6.gj1(6.XX1.il1.hj1$a1$0$0$0.fG$a1\
$0$0$0.fG.XX1$E$0$0$0.gK._G$G$0$P.fX1(3(6(6.sk1(6#1!_m1!bl1!_o1(9/I$bZ2#E#D(2/S$je2#C#B(2/hB$_k4.\
ah1#I.ed1#G.Yh1#E.jh1!u~1#D.bw1.jz1(B/r1$~s1.ck1$nQ.ck1#3(2(2/n3&o6.m_1.fa2!ab2._a2(4/7&hy9.Yw1.Y\
W2.lz1.k_1.m_1!qX2!z~1!gb2(8/g1&gf1.rY2#2.ck1!oc2(4/Z3$_k4.yd1#J.qd1#H.wd1#F.be1!tf2#E.vc2.xc2(B/\
t2$oa1#3#1(2/0!qi2/Y6$tN$0$iI$e1.ee1!dm2$oH!so2#3(8/1&jy9.zj2.qk2.Xg2.Yd2!bl2!vo2(6/2&iy9.ty1.xi2\
.Yd2.Xg2.ad2!rj2!xo2!si2(8/0&ew5.zc2$nu2#J$~f9#J#I(2.vc2(3.ad2.ty1!yf2!zo2(6/qE$Zh2.qx2(1/s3&~r3.\
sp2.ku1!fb3(3/rD&b7.fm3.yb3.sj3!~m3!~o3(5/
norm_smul_inv_norm 6 z4$Y1$i7$0.f3.f2(3$oS#4#1.W4(3$yoC#4.c3#1(3#0(4/W6$_f4#7#5.u6.j7#3.m8#2(7/u4\
&dD.hA$G$0$t4$0$l5$0$m5$0$d6$0$z9$0$pA$0.lG(2(2(2(2(2(2.YC(3.n9.k8!fC!pF(6/h4&z5.n9.k8(2/W4&qE/n2\
$fB/
norm_smul_le 2 p7$YY6#6#4.z3(3/J$YY6#6#4#0(3/
norm_smul_of_nonneg 1 e5$iY1$0#5$z6#4#3#2#0(7/
norm_sub_eq_norm_add 8 w6!v6/a7$x6$0.dB.ZB$mp2#7#6#5#4#3.X3(6(4/v4&km3#7#5.yG.zF.WA.~F.eF.aA.cB#0\
!eH!tI!hG(D/W4$x6$0.tM.pM$mp2#7#6#5#4#3.v3(6(4/z1$wX1#7$0.Z9.d9.r9.zM.WN(7/a1$wX1#7$0.Z9.d9.r9.WA\
.eF(7/c2&jm3#7#5.yG.pQ.aA#0!ZR(7/B&im3.lL.YK.YL._M.bP.XN.qQ.hF.bA.nP.XA.nF.rN.tM.v4.dB.z4!vL!iL!f\
P!tQ!rL!eK!zP!hJ!uO!wP!aO!~D!wM!bS!wI(W1/
norm_sub_le 1 f5&cW4.k4.p1.i4.n1.c1!~4!d5!s3(8/
norm_sub_le_norm_add 1 v5&bm4.d4.U.b4.z1.S!l5!t5!b5(8/
norm_sub_le_of_le 1 i3&oa4.c2#3.e2#2.x1#1#0!o2(8/
norm_sub_mul_self 1 ~C&pc5.w1.m2.w5._5!yC(5/
norm_sub_rev 1 YB&_j6.h2.h6.f2.w4.a1!r7!Z6!x9!vA(9/
norm_sub_sq 4 kJ$ln6#6$0.mI.uH.~5.i6(6/W4&ny6.~F.j6.~2.dD!kJ(5/1&my6.~2.gB.n6.j6.kB!mN!_E(7/0&ly6\
.q7.~2.gB.yD.j6.n6!xC!nN(8/
norm_sup_sub_sup_le_add_norm 1 bH&n~5.u5.a3.j3.W3$W9#8$rq1#8.k7(2.u7(3.p2!l6!n5!YH!yG(A/
norm_withSeminorms 2 t7!s7/u7$tq4.X2.ZF.uE!fF(4/
norm_zero 1 m3&kk1.y1.c1!s2!e3(4/
normalClosure.algHomEquiv._proof_3 1 e2$xx4#4#3#2#1#0(5/
normalClosure.algebra._aux_1 1 WL$dr5.x3#A#9.kJ.b4!sK.cC#1#0(9/
normalClosure.normal 2 _g1$as6#D#B.Zg1.eg1#6$mf9#D#B#A#8#6#5(6.zf1(7/q5$op4#D#B.tl1.lm1.kl1(5/
normal_exists_closure_subset 5 n4$kf8.Y1.Z2#4#3#0(5/e3$vy4#8#7#4#2(4/vJ$vy4#K#J#9#5(4/0$zW6#K#J#B\
.bP$c6$wk1.hM$d5.hM$z4.hM$dz7.hM$rw6.hM$vt6.hM$gl4.hM$wX4#K(1(2(2(2(2(2(2$y_7.hM$wt6.hM$gl4.hM$wX\
4#K(1(2(2(2#B#9(5$b3.hM.jM#B.bP(4$hjB#K#B#9(3#0(4!qR(6/E$xuB.hM#9#G$wX4#K(1#1(5/
normalize_eq_normalize_iff 1 r4$Y1.d2$r1.x1.b2(2$pH.b2.x1(2!k4(4/
normalize_eq_normalize_iff_associated 2 a2$ZpC#5#4#3#1(4/oC;rEF/
normalize_zero 1 g4$iz8#2.S.p2(3/
normedAlgebraRat._proof_1 2 g6$sG/n8&y7.w9.a3.c3!oD(4/
notMem_closure_iff_nhdsWithin_eq_bot 1 r3!k3/
not_bddAbove_iff 1 f5$i3.X1.d2!X5(3/
not_bddBelow_iff 1 r5$i3.X1.d2!j5(3/
not_covBy_iff 1 m4$vd4.a1.g1#0(3/
not_differentiableAt_abs_zero 1 lY1$ZF$0$v4.v1&qc5.b2#0#1(3(4/
not_differentiableAt_norm_zero 4 WX1&no5.gJ$G$0$P.gJ(3.XI$_5$0$z9$0$pA$0.rK(2(2.gJ!nT(4(4/0&mo5$G\
$0$P.gJ(3.XI.gJ!WX1(4/8&d7.mJ.WI!ZX1(3/l4$iY1$0#9$z6.ba1#7#0#5(7/
not_irreducible_one 1 l4$kA.R!g4(2/
not_isMin_of_lt 1 a1$j1$rN#0(1#1#2$e5#3$l8#3#2(2#0#1(4$Zg6$vA#4(1$oX1#4#3(2#2#1#0(5^^^^^/
not_isOfFinAddOrder_of_injective_nsmul 1 c9$j1$af1#0(1#1$jw7$1#2$1$m3$1#3#3$t3$1#3$ax3#3$uo3#3#2(\
2(2(3#0#1(6^(3$lpC$vL#3(1$pf1#3#2(2#1#0(4^^^^/
not_isPrimePow_zero 1 t9$vpC#6#5(2/
not_lt_bot 1 Z1$ZC$bg2#0(1$x_3#1$WS#1#0(2(2#2$wpC$tS#3(1$zf2#3#2(2$W~3#3$WS#3#2(2#1(3#0(4^^^^/
not_lt_iff_eq_or_lt 1 l2$hi1.q1.c1.f1!h2(4/
not_lt_iff_le_imp_ge 1 e3$i3.I.Z1!W3(3/
not_minimal_iff 2 k3$aZ1.u2.m2#0(3/p1$i3.J.d1!w4(3/
not_squarefree_zero 4 Y7$gzB#2$Wx8#2#1(2.Y5(3/d1!c8/7$kA.e5!j8(2/1$Yg6#2.a4!p8(3/
not_subsingleton_iff_nontrivial 1 h2$Y1.B$r1.D.6(2$Wg4.6.A(2!j1(4/
not_summable_iff_tendsto_nat_atTop_of_nonneg 1 yA!xA/
npowRec_add 1 xD!wD/
nsmul_add._f 2 e8$ud1#7.Y7.j4!X8(4/p5!tD/
nsmul_eq_mul 2 d7$iV#3$ja1#3#3#3.p6.l3#0(6.g6$dV#3.d6.l3!_5#0(5(4/k7$oy3#5.q8.dB.zC#2(5/
nsmul_eq_nsmul_iff_modEq 1 xG$j1$c~2#0(1#1$1$1$erC$vL#4(1$Xc3#4#3(2#2#1#0(5^^^^^/
nsmul_eq_zero_iff_modEq 1 u4$j1$af1#0(1#1$1$drC$vL#3(1$pf1#3#2(2#1#0(4^^^^/
nsmul_eq_zero_iff_right 1 ~4$i5._1.b2.X2!_4!W4(5/
nsmul_injOn_Iio_addOrderOf 1 r4$j1$af1#0(1#1$grC$vL#2(1$pf1#2#1(2#0(3^^^/
nsmul_left_monotone 1 l5$YA$ei4#0(1$an2#1(1$tl6#2$dp3#2$nW2#2$bx1#2#1(2(2(2$dW1#2#0(2(3#3$hk2#4$d\
W1#4#2(2$cD#4%0$iD#4$ep3#4$nW2#4$bx1#4#3(2(2(2(2(3#0(4$srC$bz1#5(1$aZ5#5#4(2$_z8#5#3(2#2#1#0(6^^^\
^^^/
nsmul_one._f 1 r8$fx3#5#4#1(3/
nsmul_two_semiclosed 4 _F$gz2#6.u4.e9.f5$ca6#6.u4#1.e5.e9#0(6(5/x2$vm1#7#5(2/8$x1.zH.cI!zI#0(4/0$\
x1.pG.lG!gH!ZJ(4/
nsmul_zero._f 1 c7!~6/
of_decide_eq_self_eq_true 1 x1$iP.D.V;t1F(3/
one_add_le_pow_of_two_add_nonneg 1 j5$ij1#7#6.m4#4(4/
one_add_one_eq_two 1 Z6!X5/
one_div_lt_one_div_of_lt 3 x9$Y1.f6.r8!s9#0(4/0$yd6#7.w3.d6.y4.k2!x9!k8(7/0$Y1.m5._4!W6!y9(4/
one_div_mul_eq_div 1 e5$f_2#3.T#1(3/
one_div_mul_one_div 2 d5$f_2#3.T#1(3/I$f_2#3.T#0(3/
one_div_mul_one_div_rev 2 X4$f_2#3.Q#1(3/9$f_2#3.Q#0(3/
one_div_ne_zero 1 _3$qyB#3#2.X2#1$eqC#3.k2.~1$sd9#3.i2$lz7#3#2(2(3(4#0(6/
one_div_neg_one_eq_neg_one 1 q4!j4/
one_eq_inv 1 s1$j1$Zd2#0(1#1$dxC$uC#2(1$rc2#2#1(2#0(3^^^/
one_le_two 2 g5$ye4#4.a2.a2.Y4#2#0!d5(7/4$yp2#4.a2.r2.n3#2!g5!k5(7/
one_le_zpow₀ 1 b7$Xh4#8.e5#4(3/
one_lt_div 1 c8$td6#6#6.b2.b2.r3._2#2#1$lyB#6#5#4#3#2#1#0(7$ZqC#6#5#4#3#2#1#0(7(A/
one_lt_iff_ne_one 1 Z2$kz4#4#2#3.a1!y1(5/
one_lt_inv_iff₀ 1 p8$aiC#6.z4.z7#2.~3!i8!o8(7/
one_lt_inv_mul₀ 1 s6$i5.o3.x3.r3!Z5!r6(5/
one_lt_of_lt_mul_right 1 s3$j1#0#1$hb1#2(1$~y1#3(1$vY5#4$eL#4$dA#4#1(2(2#0(3$e5#5#1#4$n5#5#5#5$a7\
#5$eL#5$dA#5#2(2(2(2#4#3(6(4$~qC$uC#6(1#5#4$Xb1#6#3(2$bb6#6#2(2#1#0(7^^^^^^^/
one_lt_pow_iff_of_nonneg 1 X7$nhC#8#8#6#6.p4._3#4._3!q6(9/
one_lt_pow₀ 1 b9$ciC#8#6,x4F#5$zj2#8$1#8,e5F#5#1(6#2$ugC#8#7#6#5#1#4#3;_8E#0(9(7/
one_lt_two 1 ~5$_p2#5.w2$d3#5#5#5$h3#5$XF#5$y2#5.u5(2(2(2.w2.w2(6.s3.o2!_5!l5(7/
one_nsmul 1 g5!Z5/
one_pow._f 1 c7!~6/
one_sub_mul 1 x6$Y1$uG#3$uy1#3#3#3.p1.v2.g2(6.h2(3$uG#3.v2#0(3$pg4#3.m1.g2.v2#0(5!q6(4/
one_zpow 1 h8$j1$Zd2#0(1$2$xxC$uC#2(1$rc2#2#1(2#0(3^^^/
one_zsmul 1 n3!g3/
opensMeasurableSpace_iff_forall_measurableSet 1 s1$kd8#5#1#4#3#2#0(6/
or_and_right 2 Z4$i5.M.z1.I!i2!Y4(5/0$i5.B.M.I!q1!Z4(5/
or_false 1 S$nn3$s5#0$~f4(3/
or_iff_left 1 O$gg6#2#1!N(3/
or_iff_right_of_imp 1 T$k2$r1.7#1(2#2#2|$ii1#2#1(2#0(4/
or_left_comm 1 r3$i5.I.y1.D!q3!n2(5/
or_right_comm 1 f3$rt1#2#2.I.u1$x8$r1#2#2(2$WH#2(1(2!Y3(6/
or_self 1 S$gg6#0#0$x8#0#1|$ze1#0(1(2(3/
or_self_iff 1 V$i3.M#0!T(3/
orderOf_dvd_card 1 c9&gf7.n7.o2.Z4.s2._2!Y8!x8!y5(8/
orderOf_dvd_iff_pow_eq_one 1 r6!k6/
orderOf_dvd_iff_zpow_eq_one 3 wA$qr3#6.d8.m6.p8$h7#6.m6.d8!qA(4(5/k2$sX8.u3.~4(2/Z3!a9/
orderOf_injective 2 u9$cj2#5.i6.h4$rw8#7#5#6#4#3#1#0(7(4/Y4$p4.dA$qw7#7#5.e4#2.i5.t5(6(2/
orderOf_pos_iff 1 j4!c4/
orthonormalBasis_one_dim 1 iA$l_B$0$W5$4.t7.d3!hA(6/
orthonormal_iff_ite 4 vG$k~9#B#9(2/K&qk8#B#9.YB.rA.c6.q7!ZC!xB!i8!zG(A/z8&rk8.fP.sM!_P!wP(4/z2!fT/
padicNorm.dvd_iff_norm_le 9 lC!kC/9$c6$F$h1.t3.rB(3._8$dWA#1.Z8(2#0(4/s6$p4.k4$fm5.~3.e4!jJ(3(2/u\
6$da3.Y4.d4(2/p2$vw1#2.jR(2/n3!kW1/5!lW1/L!rW1/3$Y1.dU.sU$wqC#4#3#1(3!jX1(4/
padicNorm.instIsAbsoluteValueRat 1 g3&iH$tqC#3.Y2(2.u1!W3!z2(4/
padicNorm.int_eq_one_iff 8 cH$k2$V$h1.aA.rG.aM(4.WG$ql1$h1.cE$cY1$bn2$eg2$Zg1#3(7!bH(4/y3$rcC$h1.\
qA$q5.h9$bWA(5/~3$k2$V$h1.aA.rG.aM(4.WG$ql1$h1.cE$cY1$bn2$eg2$Zg1#3(7!bH(4/aO&~e2.kQ#2(2/c3$cW2$h\
1$fw2.kQ.wA#2(5/hN$fb1.pQ.uS&Zf2.oQ#1(2&af2.oQ#0(2(4/0$Y1.wV.nV!mq1!xh2(4/0&Yf2.YU.qQ!fV!yh2(4/
padicNorm.mul 14 v3&ct2#2#1#0(3/5&bt2#2#1!v3(3/S&at2.t1.n4.v1!t4!Z4(5/9&Zt2.n4.t1.v1.r1!Z4!y4!W4(\
7/l1&_v1#3#2!m6(3/S&dt2.b7.q5.s5.o5!v6!i7!t6(7/v2$Y1$i7$h1.x8.g9(3$i7$1#5.p9(3$eT$h1.u8$Zg1#5(4!c\
A(4/t5$q6.wE$Wx1.sE.vE#2#1(4(2/o3#2/C#1/8&ft2.zD.tC.xC!cK(4/E$q_2$h1.vG.pC#0.sH.vH(6/N$xK$h1.zG.t\
H.zC.wH.vC!nL!qL(8/8&et2$a1$h1$2$h1.bH.pC$M$2$2$2.zI.sH.vH(6(6$a1$h1$2$h1.nC.pC.XN(6$a1$h1$2$h1.n\
C.pC.jM(6.zC.vC.WE.~D!zK!rL!dG!lK(B/
padicNorm.neg 1 W4&uY3.d1.p3.b1!t3!h3(5/
padicNorm.nonarchimedean 3 m2$uy5#4#3#2#1#0(5/~2$uy5#4#3#1#2!l5(5/0&lm3.t1.i4.W3!W5!m5(5/
padicNorm.nonneg 3 j3$p4.s1#0(2/b6!o9/6$fm5.h2.q2!u9(3/
padicNorm.triangle_ineq 1 w2$fWA.g1.p1.s1!z1!v2(5/
padicNorm.zero_of_padicNorm_eq_zero 2 r6!q6/C$txC$h1.k3.k1.t1.W7!X3(6/
padicValInt.one 1 u2$tY8/
padicValNat.eq_zero_iff 3 b6$cB.p2.x2.p2$mM,b1H,w2H$WQ,s2H,v2H&z3(3(3^.x2&y3,n2H;a4H(2^(4/n5$cB.w\
7.Z8.w7$WQ,z7H,Y8H&nY2(3^.Z8&y3,u7H;v8H(2^(4/c5$qa4.r6(1/
padicValNat.mul 2 dB&mf3._5.kA.y5.iA!~A!yA(6/B!oB/
padicValNat.pow 1 j5$jb4$2#3#2#1#0(5/
padicValNat_eq_emultiplicity_of_ne_one 4 X2!W2/l9$Y7.j4.u5&qF.U(1&h~5.U(1(4/1$Y1.p3.l4$ek1.X3.j4.\
o3!m5(4!oB(4/0$Y1.g1.p3!Y4!pB(4/
padicValNat_factorial_mul_add 5 Y4&4.f2(1/u9&Zt7#2#7#5#0(4/1$vqC#7.e5$zb5#7#5.e5!tA!xD(5(3/R&Yt7.\
v6.v4.Y6$uqC#7._5(2!m8!q7!zD(7/1&Y1.s4.v4!wE(3/
padicValRat.defn 1 zZ1&~l9.X4.m4.u4$X1$2$u1$Yq2$2$ba3.Z4.Z6(4(3.c4.X6.f4.c6$X1$2$u1.i8(3!v5$_E$Yq\
2$2$ba3.Z4.Z6(4.t4!tL(3$_E.b4.W6!c7(3$_E.e4.b6!m7(3$_E.xG.nG!aI(3$_E.d9.l8!hG(3(F/
padicValRat.finite_int_prime_iff 2 v3$p4.X3!q3(2/F$i3.K.Y1!X4(3/
padicValRat.le_padicValRat_add_of_le 17 t4&xw1#4#3#0(3/G&ww1.Y2.l2.c2#1!u4(5/i1&yw1#4#5#0(3/D&~O.\
t5.p5!s6(3/g3$jm1.v7!jA(2/e1$jm1.vA!sB(2/e8$yy1.aE.dD#4#2(4/v1!vL/b5$_w4.dG.gG.aE(3/q4$c6$~1$_I.d\
T$d1$_I$_I$_I$aI$_I$he4(2.ZO.WO(6.iT(4.lT$lq2$_I.dT$np2$he4$mb6.ZO.WO.iT(8$esB$_I$qz2$dH$_I$y_4$_\
I$fe4(2(2$he4$mb6.WO.YO(7(4/a5$x1.fZ1.kZ1!xZ1!va1(4/0$Y1.sY1.oY1!XZ1!wa1(4/0$pd8$_I$y_4$_I$fe4(2$\
qz2$fj8$_I$fe4(2.YO.fX1!xa1.WO(8/4!ya1/A$mbC.ZO$vN$_I$ua3$_I$eb6(2.bS.dS(4.vS!ab1!hb1(5/4$Y1.mG.s\
I!XK!mb1(4/1&_O.vD.cE.zD!yF!ob1(5/
padicValRat.min_le_padicValRat_add 2 f4&bf2.n2.u2.q2!e4$Wf1$2$WB.n2.p2(4(5/p2&bf2.p2.u2.q2!y6$ot1\
$2$WB.n2.p2(4(5/
padicValRat.mul 1 ei1&ht2.pD.wA.zA._E.XB.aB.z7.~7.o7.u8.X9!uE!cG!cE!qA!tF$_E.nN.cN!sQ(3$_E._H.bH!\
_M(3(I/
padicValRat.multiplicity_sub_multiplicity 1 o4&wY3.A.o1.t1.h1.Y1!v2$_E.s1.g1!f4(3$_E.n1.X1!r3(3(8/
padicValRat.of_int 1 h4&dW4.W2.O!r3(3/
padicValRat.of_nat 1 W5&cm4._1.N.Z2!v3!g4(5/
padicValRat.padicValRat_le_padicValRat_iff 8 h2$yy1#7#4#3#0(4/I$yy1#7#6#3#2(4/j8!hB/e2!qD/d2$vw1.\
ZE.cE(2/e5!bL/2!cL/F$i3.n3.t4!oL(3/
padicValRat.pow 6 k8&oo5$on3#5$m1$h1%1$ga2%1(1(3(2.Y4.c4!o6!l6(5/f4&ro5$a1$h1$1$h1.fJ.rA.f9(6$a1$\
h1$1$h1.zJ.rA#1(6$kW1$h1$cn2.rA#1(4(3/Z2&qo5.d3._1!xC(3/6&po5.d3._1.r9!xC!yE!vC(6/o2&oo5$on3#4$m1\
$h1%1$ga2%1(1(3(2.bG.W2!_G!yG(5/Z6&so5$on3#6$a1$h1$1$h1.g1#4#1(6(2._1.yH$on3#6$E$h1$h1$h1$r4$h1$e\
w2(2#4.iJ(6(2.wH#0!rL!jK(8/
padicValRat_of_nat 1 n1&fH.N.E!g1(3/
pairwise_on_bool 2 mC$~h1.z2.z2,lBH^$fl4(3/b3$~h1.y3.y3,hFH^$xo1$f7$_6$y1$f7(2(2(3/
parallelepiped_comp_equiv 5 oG!nG/g1!yH/k1!tI/g5$x1.d6.w5!Y7!sO(4/Zf1!wX2/
parallelepiped_orthonormalBasis_one_dim 11 W5&k3$uR$0$0.v2$jJ$0.v2(2$X~1$0.v2(2(5.g1!s4!m4(4/iF&k\
y9.r6.q8;XKF(3/0$_J.eN.eN,Z5H^.n5.r6.q8!jK(6/a8$w~1.V.z5.~P#1$Y1.V$F$0#3,wPH#0(2#2#0(1(3|$F$0#2.w\
P.vP(2.wP(3$hs4.V$F$0#3,wPH#0(2#2#0(1(3^(1$_6$0.wP(2(4(5/gH!sj1/1!~j1/f2$WhA.eN$0.fO.el1.ul1$pmA.\
eN$0.ul1.fO(4$ojA.eN$0.ul1.fO(4(7/~5&XZ6.vb1(1/J&ol1.gq1.xh1$w1.V$0.dq1.th1.V$w2$0,Wp1H#2#0(1(3^(\
5.Zq1!ys1!qs1!js1(7/h2!Zv1/1!hv1/
parallelepiped_single 14 xU$et7#5#3.n3,qUE#4.rT(6/l8$kq2$0$ya1.pP.ya1#0(5/k1$pe6$0$4.pP.ya1#0(5/x\
3&cgA.ya1.db1#0!ri1(4/j1$vg4$0$ya1.pP.ya1#0(5/d5$xC$0$~9(2/c1$pe6$0$4.pP.kO#0(5/V$kq2$0$ya1.pP.kO\
#0(5/f2$vg4$0$ya1.pP.kO#0(5/s4!py1/l4&dgA.qi1.kO$G$0$P.kO(3!t_1#0(5/S&egA.qi1$G$0$P.kO(3.kO!yX2(4\
/A!hY2/6!oY2/
parallelogram_law 1 uW1&zw1#6#4.v2.f5.n5.q5.i5.l3!x7!b8(A/
parallelogram_law_with_norm 1 _8&cf2.k2.i3.n4.r4!q8(5/
parallelogram_law_with_norm_mul 8 vA$x6$0.p6.e2$mp2#6#5#4#3#2.b2(6(4/2$x6$0.t6.~2$mp2#6#5#4#3#2.y\
2(6(4/E$x6$0.y6.W4$mp2#6#5#4#3#2#1(6(4/2$x6$0.W7.a4$mp2#6#5#4#3#2#0(6(4/rC$wX1#6$0.l5.t5.b6.qG.qG\
(7/9$wX1#6$0.l5.t5.b6.x6.~6(7/D&jt2$dF.u5#6.x5.X6.b6$d3#6#6#6._B.x6.~6(6(6.y6.W7.ZI!kO!aO(6/3&it2\
.YC.p6.t6._3.y6.Y4.W7.z2.c2!uE!hB!kB!yA!vA!_O(F/
partialOrderOfSO._proof_3 1 v2$in2#5#4#3(3/
partialOrderOfSO._proof_4 1 z2$in2#9#8#7(3/
partialOrderOfSO.match_1 2 a8!t7/g4!aC/
partialOrderOfSO.match_5 2 t7!g7/p4!WC/
partialSups._proof_1 1 Y2$Xo7#5#1#4#3(4/
partialSups_disjointed 7 dB$Zo7#9#1(2/Z1!dB/I$gs3#9.l9#1!dB(4/m4$gs3#9.l9#1!dB(4/o8$gs3#C.vM#2!bP\
(4/ya1&o~5.pv1#7.hx1.lu1.lw1#3!_x1!ux1!y_1(9/l4$xqC#E#D.na1.qN#A#9#3(7/
partialSups_iff_forall 1 cF$i3.cA.s2!_E(3/
perfectSpace_iff_forall_not_isolated 1 o7$i3.9.Z1!g7(3/
perfectSpace_of_module 2 za1$ad3#H.WV.zJ$nrC#H.hW1#6!XY1#0!ka1(6(4/q1$WD$1$t9$1$YD(2(2/
periodic_circleMap 2 d6&~w1.n3$z1.o2.f4!s5(5/9&_w1$wQ$M$3$3$3.a2.r2$E$3$3$3.i2$E$3$3$3.i2.c4.f4(6\
$z1(6(6(1.s2.q3.l2!l6!e6(6/
pi_eq_sum_univ 1 ZC$rkC#5,mBF.ZA.bA.XA(5/
pi_le_borel_pi 1 j5$x1$fo8.W3.o1.j3.a4.~3(5.h4$xjC.W3.o1.j3.a4.~3(5!i5(4/
pi_norm_le_iff_of_nonneg 1 n9$txB#5#4#3#2#1#0#7#6(8/
piecewise_ae_eq_of_ae_eq_set 1 g6$hc6.j5.m5.j4.t5.l4.n4.p4!z5(8/
posMulReflectLT_iff 1 _5$zy9#4#3#2#1#0(5/
posPart_add_negPart 3 _E$wg4#5.r3.Z4._C!zE(5/R!vF/2!yF/
posPart_sub_negPart 3 wB!vB/4!_B/1$ZuC#4#2.W2.f2#0!~B(6/
posSumOfEncodable._proof_2 1 o5&y8/
pos_iff_ne_zero 1 Z2$kz4#4#2#3.a1!y1(5/
powMulEquiv_pow 2 kG$ZrC#6._3.cB!hG#4!b4(6/1!lG/
pow_card_eq_one 1 w4$x1$mW1$1$kb1$hg6#3.T#0(3.b1(4$K#3.c1$Y3#3%1$xL#3$nf1#3$dA#3$XB#3.T(2(2(2(2(3\
(3$ig6#3.T#0.b1(4$oqC#3#2#1#0(4(4/
pow_dite 1 W6$gtB#6#7.W1#4#3.c1.g1(7/
pow_dvd_of_mul_eq_pow 5 o8!l8/0$ph2#D.j7.j5.q7.Z6!c8!o8(7/3$ph2#D.g6.W5.l5.Z6!y6!s8(7/t9$Y1.vH.bH\
!dI!kI(4/i3#9!wL(1/
pow_dvd_pow_iff 4 Y5!X5/Y7$oh2#9.k5.r7.j6!aC.W7(6/u2!zE/2$jm3#A.jC#7!WF(4/
pow_dvd_pow_of_dvd 1 n4$crC#5._1#3.u2.q2$_p1$cmC#5._1#3.u2(4(1(6/
pow_dvd_pow_of_dvd_of_le 1 v2$ph2#7._1.q1.s1.v1!m2!u2(7/
pow_eq_one_iff_left 1 f5$j1$cj1#0(1$ty4#1#0(2$1#3$i7$1#1,JL(3$ypC$uC#5(1$ki1#5#4(2$_a6#5#4#3(3#2#\
1#0(6^^^^^^/
pow_eq_one_iff_modEq 1 s4$wJ.d2.l1!l4(3/
pow_eq_pow_iff_modEq 5 oC$i5.z9.gB.Z6!wB!nC(5/0$i5.k8.z9.Z6!yA!oC(5/W4!jG/0$i5.jD.jE.w1!qG$oX9.t1\
#2#1(3(5/0$i5.n1.jD.w1!cE!rG(5/
pow_eq_zero_iff' 4 b8$q6.t7$qF.s7$_6$1.h1(2(2(2/A$ZR.v4.z4$lf6#6.t2$nf1#6$dA#6$mV#6.r2(2(2(2!d7.t\
4!x6(6$kA.z4!g8(2(4/k1$r3.m9#0(2/0#0/
pow_le_pow_left' 1 Y3$YA$uk2#0(1$an2#1(1$ub3#2$ll1#2$ml1#2$kl1#2#1(2(2(2$dW1#2#0(2(3$yb3#3$ll1#3$\
ml1#3$kl1#3#2(2(2(2$dW1#3#1(2(3#4#5$hk2#6$dW1#6#4(2#1#0(4$1$zpC$dN#8(1$hi2#8#7(2$eW3#8#6(2#5#4#3#\
2#1#0(9^^^^^^^^^/
pow_left_inj 1 ~1$j1$cj1#0(1$ty4#1#0(2$1#3#4$i7$1#2,LM(3$_pC$uC#6(1$ki1#6#5(2$_a6#6#5#4(3#3#2#1#0\
(7^^^^^^^/
pow_lt_one₀ 1 u9$fiC#8#6,i5F#5$zj2#8$1#8,w4F#5#1(6#2$hrC#8#7#6#5#1#4#3;m9E#0(9(7/
pow_mul' 1 _3$q4$dj1#0(1#1$1$1$wlC$jH#4(1$li1#4#3(2#2#1#0(5^^^^^/
pow_mul._f 3 s6$sB#7.Y3.X5!l6(4/1!t6/o4!gB/
pow_nonneg._f 1 cA$xrC#A#9#8#7#5#4#1(7/
pow_orderOf_eq_one 2 z5$h7#2.t2.y2!s5(4/7!a6/
pow_padicValNat_dvd 1 n2&XT.r1.k1#0!g2(4/
pow_pos._f 1 sB$og6#A#9#8#7#6#4#1(7/
pow_right_anti₀ 1 xA$ngC#8.r5.q8.q6.q4!~9!wA(7/
pow_right_comm 1 l4!e4/
pow_succ_pos._f 2 r6!q6/q3$df4#9.g4$YY1#9#9#9$lz2#9$az8#9.d4(2(2.X5#6(6._9.z3!w9!fA(7/
preimage_add_ball 4 i8$W~5#5#5.p3.w3#0(5/M$ob4#5.t3#3.i1#1(5/w2$nf6#5.v5#2#0(4/c2$ob4#5.t3.oC#0#1\
(5/
preimage_add_closedBall 4 i8$W~5#5#5.p3.w3#0(5/M$pa4#5.t3#3.i1#1(5/w2$nf6#5.v5#2#0(4/c2$pa4#5.t3.\
oC#0#1(5/
prime_dvd_prime_iff_eq 1 _4$qtB#7.h2#4#3#2(5/
prime_factors_irreducible 4 cJ$mZ5#G#1#9#8#0(5/tB!rU/z1$hz9#G#F#9!wW1(4/d6$Y1.gX1.fX1$cJ.cX1.fX1!\
_c1(3!jY1(4/
prime_factors_unique 4 xA$jm3#A.W9#2!wA(4/_4$wt2#A#6#5(3/k2$q_8#A.W9.eE#6$wt2#A#6#5(3(5/p4$mZ5#G#\
1#C#B#0(5/
prod_mem_nhds_iff 1 Y7!x6/
propext_iff 1 Y3$Y_B#1#0(2/
pseudoEMetricSpacePi._proof_1 1 s6$r3.X4$k2$~1$d2.n2.~3.r2(4$F$d2.~3.r2(3$~c6$d2$WW1$ed2.~3(4!X6(\
4(2/
pseudoEMetricSpacePi._proof_4 4 xC!oB/a3$ii7.K.X4.s6$Yb7$yb1,yQE(1$Yj7.K.s6(2(2(4/mF#1/X1$wV.lS.l\
S,bRH^$x8.lS$wk3#7#5#0(3(2(3/
pseudoMetricSpacePi._proof_3 3 pG$sxB.rA.ZF#1#0(4/Y2$W_5.k3.aA.mA#3.rI(5/D$W_5.g3.YA.WJ#2.ZJ(5/
range_circleMap 3 s7!r7/Z1!v8/q9!eI/
rank_eq_zero_iff 10 uA$q6.m5$xmC$vc2$pl4$zu6!sA.k5!y9(6(2/f4$XZ6#6(1/yO$kv6/L!qe1/1$x1.dP.WP!uP!s\
e1(4/e8$wbB.Xl1(1/0!Wn1/yM$Y1.el1._l1!fm1!zd2(4/0$Y1.kl1.el1!tl1!_d2(4/6$qv6.lG.k1!be2$mv6.lG(1(4/
rank_fun' 1 z7$uu6.e2(1/
rank_pi 2 d9$eb7$rk1.X6.y7$cv8#D.g5#A.~5.d4.u2#9(7(4/C$r3.a6!i9(2/
rank_pos_iff_exists_ne_zero 2 q6$WeB#5.k6(2/~1$noC$vc2.c2$Yq3$pl4!o8(5/
rank_prod' 1 e5!~4/
rank_range_of_injective 1 j4$co5#A#7(2/
rank_span 2 ~7$xq4$jl4.c4.g5!u7(4/1$x1.d4.z3!W5!W8(4/
rank_subsingleton 1 dB!WB/
rank_subsingleton' 3 YC$k2$jf8$vc2.m4.c3.q4(4$na7$vc2.c3.q4(3$kfC$vc2$Yq3$ql4.c3(4!jB(4/2$guB$vc2\
$Yq3$ql4.e3!aC(5/0!bC/
rat_add_continuous_lemma 2 pG&dn3#9#7#6#5#1#0(6/dC&fgA#F#D#C#B.uP#7#9$pc1#E#E#E.s6#5#3(6(1.wH#0#1\
!WK(B/
rat_inv_continuous_lemma 9 nY1&bx1#I#H#G#F.qT.pQ.zV!mY1!cY1(9/E&ax1#I#H#G#F.fS.pQ.qT.zV$Y1$e5#I.h\
H.te1$cG#I.xV.dM(3(4$e5#I.hH.te1.dM(4$gk1#I.tV.fH.mX1.dM(5#0(4!nY1(A/m2&dx1#I#H#G#F.qT.fS.zV!mY1!\
lb1(9/3&Wx1#I#H#G#F.zV$Y1$e5#I.hH.te1.zV(4$e5#I.hH.te1#9(4$gk1#I.tV.fH.mX1#9(5#7(4(6/1&cx1#I#H#G#\
F.zV.qT.fS$Y1$e5#I.hH.te1.zV(4$e5#I.hH.te1#9(4$gk1#I.tV.fH.mX1#9(5#7(4!nb1(9/Y1&Zx1#I#H#G#F.qT#9#\
A.zV#2$Y1$e5#I.hH.te1.zV(4$e5#I.hH.te1#9(4$gk1#I.tV.fH.mX1#9(5#7(4(A/v2!kf1/S&Yx1#I#H#G#F.zV#9#A.\
qT.pQ.fS!_f1!tf1!yc1!WZ1!tb1(F/4&Xx1#I#H#G#F.gJ.~M.XN#A!zN!rg1(A/
rat_mul_continuous_lemma 8 o6&df2#B#9#8#7.i5.n6(6/rc1&hf2#O#M#L#K.fZ1.he1.hZ1#4!dj1(9/r1&jf2#O#M#\
L#K.hc1.he1.fc1#3!zk1(9/d3&gf2#O#M#L#K.fc1#0.he1#2#B(9/m1&if2#O#M#L#K.he1.hZ1#0#B#1(9/g3&Wx1#O#M#\
L#K#0#C(6/Z2&ff2#O#M#L#K.YY1.fZ1.hZ1.aY1.fc1.hc1.eX1.ch1$oJ#O$ta3#O#L(2.Xh1$oJ#O$ta3#O#L(2#F#E(4(\
4#G!bc1!ed1!pY1!at1!co1!ej1!tp1!_k1(M/x9&kf2#P#N#M#L.dy1#H.iv1.iw1#0!ox1!yY2(B/
re_inner_eq_norm_add_mul_self_sub_norm_sub_mul_self_div_four 1 li1&kt2.r5.X7.~2.v7._4!pC!dB(7/
real_inner_add_sub_eq_zero_iff 5 x9!w9/2!x9/i5&xY3.pE.ZB.iD.WB.kD.dB.g2!bF!lE!uE!wD(B/r3$x6$0$q2$\
yo3$0$0$XW3$0$h~2$0$Zf1$0$jJ$0$qU$0$nJ$0$c3$0.tA(2(2(2(2(2(2$f~2$0$Zf1$0$jJ$0$qU$0$nJ$0$c3$0.tA(2\
(2(2(2(2(2(3.lH(4$0.pH$zo3$0$0$XW3$0$h~2$0$Zf1$0$jJ$0$qU$0$nJ$0$c3$0.tA(2(2(2(2(2(2$f~2$0$Zf1$0$j\
J$0$qU$0$nJ$0$c3$0.tA(2(2(2(2(2(2(3.lH(4$pl5$0$~9(2.WB(6$E$0$0$0.eI.z2.z2(6$xd4$0#4$~9#3#2#1(6(4/\
2$x6$0$q2$yo3$0$0$XW3$0$h~2$0$Zf1$0$jJ$0$qU$0$nJ$0$c3$0.tA(2(2(2(2(2(2$f~2$0$Zf1$0$jJ$0$qU$0$nJ$0\
$c3$0.tA(2(2(2(2(2(2(3.lH(4$0.pH$zo3$0$0$XW3$0$h~2$0$Zf1$0$jJ$0$qU$0$nJ$0$c3$0.tA(2(2(2(2(2(2$f~2\
$0$Zf1$0$jJ$0$qU$0$nJ$0$c3$0.tA(2(2(2(2(2(2(3.lH(4$pl5$0$~9(2.dB(6$E$0$0$0.eI.~2.~2(6$xd4$0#4$~9#\
3#2#0(6(4/
real_inner_self_eq_norm_mul_norm 1 c7&mm3._3.a4#0(3/
real_inner_self_eq_norm_sq 1 w4&dm4.S.r1!o4(3/
regularSpace_TFAE 7 pF.hF/e2$lb2.XD._C(2/c6$lb2.fB._7(2/a1$i5.8.z2.c1!g4!dP(5/~F$x1.pd1.fd1!ce1!d\
f1(4/e9$Y1.ym1.~n1!io1#0(4/1$x1.Ym1.vl1!om1!oo1(4/
riesz_extension 12 al1!Zl1/0$cO#F#F$S^.fc1.ic1.vd1!al1(6/O$is5.w3#F.o4.Xb1.bc1#C.ed1.ud1#6#1(A/f4\
&WY8.iZ1#5.mb1,sZ1F#0;Wq1F!Wm1(7/hV$is5.w3#K.o4.az1.Xl2#H.Wo2.Zo2#6#1(A/1!rp2/pC!fW3/w9$jsA.w3#D.\
o4.~T.nW1#A(6/wA$qs5$0$0#F$0$g1$g1.Xb1$x2#D.YF.d1(B/a1&XY8.dr3.bm3.bk3.Yk3#0!cn3!Zr3(7/f3$h7#F#1$\
y4#F#F#F.qd1.tu3.is3(6$x_B#F#E#1.tu3.is3$YnC#F.nd1#1(3(6(4/v4&YY8$dF.lh3#G.oh3.yh3#5.dt3(6.rt3.wv\
3#0!wx3!a_3(6/
right_eq_ite_iff 1 X6$wJ.T.m3$vd4.m3#4#0(3(3/
ringChar.ringChar_eq_one 1 f7!Y7/
rootsOfUnity._proof_1 2 v7$WR.s2.y5.b6.l3.e6.l3!l7!u7(8/I!Z8/
rootsOfUnity._proof_2 3 r5!m5/0!r5/8!s5/
rootsOfUnityEquivNthRoots._proof_3 2 xC$lb1#6.X6$dd3#6#5(2(3/X1$Wr1#6#5(2/
rootsOfUnityEquivNthRoots._proof_4 3 _F$lb1#7.v6$dd3#7#6(2(3/X1$Wr1#7#6(2/gJ$Y1$H.ib1.pa1.va1.za1\
.WJ(5$H#6.i2.l2.g3$Xa4#6.a6.WJ(3(5$gf4#6#5#4#3#2.WJ(6$xw3#6.g3#0(3(4/
rootsOfUnityEquivNthRoots._proof_5 3 uH$lb1#7.p8$dd3#7#6(2(3/X1$Wr1#7#6(2/fJ$Y1$H.n6.u3.W4.b4.wK(\
5$H#6.d2.f2.y2$Xa4#6.m6.wK(3(5$gf4#6#5#4#3#2.wK(6$xw3#6.y2#0(3(4/
rootsOfUnityEquivNthRoots._proof_6 3 pF$lb1#7.g6$dd3#7#6(2(3/~D$Wr1#6#5(2/K$Y1$H$lv5#5,r5F(2,o3F,\
w3F,~3F$~Z4#5,g3F$xB#5.~2#0(3$r8#5$1#5,u5F$xB#5.~2#0(3,h6F(6$io2#5.~2,b9F#0,fHF(5$io2#5.~2,mHF#0,\
pIF(5(6(5$H#5.V.Y1._1$Xa4#5,r5F$~Z4#5,g3F$xB#5.~2#0(3$r8#5$1#5,u5F$xB#5.~2#0(3,h6F(6$io2#5.~2,b9F\
#0,fHF(5$io2#5.~2,mHF#0,pIF(5(6(3(5$gf4#5#4#3#2#1$~Z4#5,g3F$xB#5.~2#0(3$r8#5$1#5,u5F$xB#5.~2#0(3,\
h6F(6$io2#5.~2,b9F#0,fHF(5$io2#5.~2,mHF#0,pIF(5(6(6$xw3#5._1#0(3(4/
sInf_apply_eq_sInf_image 1 Z4!Y4/
sInf_image 1 b5!_4/
sInf_image' 1 o4$j1$q4$yw4#1(1$k3#1(1#2#4|$nsC$vA#4(1#3$xi5#4#2(2#1#0(5^^^^^/
sInf_sup_eq 1 g5$ZC$ii5#0(1$xn2#1(1#2$osC$tS#3(1$pi5#3#2(2#1#0(4^^^^/
sInf_within_of_ordConnected 2 r9$ux8.r7#A.m6.o8.Y7!u8#6#5#1#0(A/Z1$sx8.h8#A.m6.o8.Y7!u8#6#3#2#4(A/
sSupIndep_iff 1 YJ#0/
sSup_apply_eq_sSup_image 1 Z4!Y4/
sSup_eq_bot 1 p5$yp2#5#1._3.n5.l3!X5#2(7/
sSup_eq_iSup' 1 v3$j1$ab2#0(1$I#1(1$isC$vA#2(1$yZ2#2#1(2#0(3^^^/
sSup_image 1 b5!_4/
sSup_le_iff 1 a1$j1$Zr2#0(1$I#1(1#2$tgC$vA#3(1$hz2#3#2(2#1#0(4^^^^/
sSup_le_sSup 1 q1$j1$Zr2#0(1$I#1(1$I#2(1$b3$I#3(1$gD#3(1#1#0(4$ksC$vA#4(1$hz2#4#3(2#2#1#0(5^^^^^/
sSup_range 1 N$j1$Zc1$ab2#1(1#1#3|$lsC$vA#3(1#2$yZ2#3#1(2#0(4^^^^/
sSup_singleton 1 X1$j1$Zr2#0(1#1$msC$vA#2(1$hz2#2#1(2#0(3^^^/
sSup_within_of_ordConnected 2 YA$wx8.m7#A.j6.j8.~6!p8#6#3#2#4(A/H$tx8.c8#A.j6.j8.~6!p8#6#5#1#0(A/
same_add_div 1 l6!e6/
scaleRoots_aeval_eq_zero_of_aeval_mk'_eq_zero 2 Xg1$vvB.hM.bN.kO#5#4#3(6/yB&ly9#9#7.gA.t8!zr1!lr1\
(6/
sdiff_eq_sdiff_iff 2 q6$sn3#3#2#1#0(4/p1$sn3#3#2#0#1(4/
sdiff_inf_distrib 4 X5$~n3#5.W2.w2.y2#0(5/t3$kg1.n6.a3.p6.d3$rg6#5#4#1#0#2(5$rg6#5#4#3#0#2(5(6/0$\
i5.e5.q6.e3!c7!v8(5/0$i5.q2.e5.e3!a6!w8(5/
sdiff_inf_self_left 1 c5!~4/
sdiff_inf_self_right 1 a5!z4/
sdiff_le_comm 2 j4$wJ.f1.r1!c4(3/0$i5.b1$xO#4$vM#4$~R#4$jN#4$mf1#4.M(2(2(2(2#0.q1(4.f1!c3!j4(5/
sdiff_le_iff' 1 i4$i5.b1.u1.p1!h3!h4(5/
sdiff_sdiff_eq_self 1 l3!e3/
sdiff_sdiff_right 20 f9!Y9/p5$vh2#4.j1#1#3(4/c3!XF/e1!WJ/k1$sg4#4.Y1#3.e6.b1(5/0!yK/I!_I/2!nL/tF!\
gb1/3!ib1/n1!Wd1/2!Yd1/k3!gg1/h2!wi1/a6!Zn1/c1!fq1/_3!bu1/d2!lw1/4!ow1/m6!it1/
sdiff_sdiff_right_self 1 u6!n6/
sdiff_sdiff_self 1 ~4$Y1$i1#3.J.j3(3$xO#3.d1.H#1(4$psC#3#2#1.H(4$sn3#3#2#1#0(4(4/
sdiff_self 1 s2$q4$cz7#0(1#1$nXC$cW1#2(1$rs9#2#1(2#0(3^^^/
sdiff_sup 21 nD$vh2#4.Z1#2#3(4/t3$sg4#4.N.w7.d2.j1(5/9$sg4#4.N.w7.d2.l1(5/5!rH/O$uZ4#4#4.l2(3/N$m\
vC#4.N.d2.w7.j1(5/S!uJ/2!eK/c5$jq2#4.N.d2#2(4/0!nP/8$jq2#4.N.w7#2(4/4$vh2#4.Z1.e2.nM(4/Y1$uZ4#4#4\
.f2(3/A!hR/k2$qZC#4.M#2.g2(4/t2!mW1/d5$yYC#4.Z1#2#1.m1(5/4!_b1/w1!xd1/l4$evC#4.N.pU(3/9!ki1/
sdiff_sup_self 1 p3!i3/
sdiff_unique 6 o7!n7/8!w7/4!x7/X3!XB/8!gB/2!hB/
segment_eq_Icc 1 r6$fw1#6.i4.q4!i6!q6(5/
segment_eq_image_lineMap 1 mE$ko1.m1.m1$S^.h3.k6.r9!lE(6/
segment_same 1 ~K$W_6#F#E#D#B#9#5#4#1#8(9/
segment_subset_Icc 2 _c1$WW6#M._a1.nZ1.cY1.ea1!_b1!zc1.kZ1(8/Z1$_~5#M.kZ1.gd1.cY1.ea1!ac1!~d1.nZ1\
(8/
self_eq_neg 2 g7$wJ.d5.b1!Z7(3/1$i5.b1.~2.o1!h7!j4(5/
self_mul_sign 1 kK$yeA#6.cD.mI(3/
seminormFromBounded_add 5 o4$gi2#8.j4(2/_7&~j6$t2$0$0$0.yC.k8.r9(6$t2$0$0$0.yC.q8.r9(6$t2$0$0$0.y\
C.d8.r9(6.k8$G$0$P.f8(3.q8.d8!nB!yB!tA!lB!wB!oA(D/t7$kR#A.s7#3#2#1(5/6$hY6$0.l9$e1$qt2$0$zD$0$g1(\
2$e1$rt2$0$aY1$0$zD$0$g1(2(2$u2$0$zD$0$g1(2(2$4$gk2$0$g1$e1$6(4(5(4.d8.gD.f8!lK!pI(9/0&Wk6.d8$G$0\
$P.f8(3.k8.q8!mK(5/
seminormFromBounded_aux 7 Y6&oy6#4.~3!l5(3/oW1&qy6.wM#8.aM!qc1(4/0$x1.ZN.cM!eO!rc1(4/5$ZF$0$v4.y3\
&py6#8.aM!qM!sc1(4(4/ZL$Y1.~w1.yw1!xx1!sc1(4/j2&ry6$G$0$iL$0.oe1(2,aMF(3#7$Y1$V$0.r8.if1$G$0.uj1,\
aMF(3(4,kz1F$p5$0.ne1$e1.Z_1,aMF(5#0(4;Wy1F(4/N&lL.s_1#6#1#0(4/
seminormFromBounded_bddAbove_range 2 fH$ol3$0.nA$e1$qt2$0$zD$0$g1(2$e1$rt2$0$aY1$0$zD$0$g1(2(2$u2\
$0$zD$0$g1(2(2$4$gk2$0$g1$e1$6(4(5(4,mBF.t7,l7F!s9;nCF;cHF(A/2&of7,mBF$G$0$P.t7(3#3#7,k7F#0!fH(7/
seminormFromBounded_eq_zero_iff 2 m7&at7.p4.q5!l7(3/v1&at7.m6#5!f9(3/
seminormFromBounded_ge 7 y8&cQ.Y4#4!x8(3/b3&dQ.j8.b9#1(3/0&oD.g5.j8.b9#0!YC(5/_9&fQ#7#6#1(3/4!ZM/\
r1$x1$~1$0$YK$0$W4$0$e1(2(2$t2$0$0$0$f6$0$Yp1$0$pW1$0$z9$0$pA$0$b2$0$7(2(2(2(2(2(2.Y4.a6(6.jC(4$~\
1$0$YK$0$W4$0$e1(2(2.Y4$E$0$0$0$r4$0$aY1$0$p6$0$y5$0$o6$0$z9$0$pA$0$b2$0$7(2(2(2(2(2(2(2(2.jC.a6(\
6(4$ip2$0$z9$0$pA$0$b2$0$7(2(2(2$e1$qt2$0.l4$e1$rt2$0.u4.m4$4$gk2$0$g1$e1$6(4(5(4.jC.Y4.a6!mH(8!y\
N(4/0&eQ.Y4.jC.a6!zN(4/
seminormFromBounded_isNonarchimedean 6 z3$gi2#8.u3(2/yA$WQ.tA._A&bh1$G$0$P.lA(3.lA.jA.qA$zK$0.dC.\
lA(3#0(6(3/W7$kR#A.y9#3#2#1(5/k1$x1.iM.qM!YN!fN(4/2$Y1.~A.iF$hi1.tA.gF._A!iJ(4!iN(4/o2$Y1.~7.j7!i\
8!~P(4/
seminormFromBounded_le 1 cD$ol3$0.X8$e1$qt2$0$zD$0$g1(2$e1$rt2$0$aY1$0$zD$0$g1(2(2$u2$0$zD$0$g1(2\
(2$4$gk2$0$g1$e1$6(4(5(4.g4.i4,z6F!c7;y9F;ZDF(A/
seminormFromBounded_mul 8 i3$gi2#7.d3(2/_9$x1.nC.rC!dD#1(4/u2&ZY8.d7.nA.b7$G$0$P.~6(3#1!jD(6/n3!r\
J/m1!cL/rS&bY8#A#1.aN.k9.cY1!yn1(6/2$hY6.jG.~G$e1.XJ.z6.fM.~6;zn1F;Wb1F(9/0&aY8#9#2.oK.d7$t2$0$0$\
0$f6$0$Yp1$0$Yj2$0$sO$0$_L$0$hH$0.XE(2(2(2(2(2(2$E$0$0$0$r4$0$eR$0$aC$0$jE$0$Xj2$0$Yj2$0$sO$0$_L$\
0$hH$0.XE(2(2(2(2(2(2(2(2(2.mK.d7(6.~6(6.W7!mN!Wo1(8/
seminormFromBounded_neg 1 b9&g5.m6.i3$G$0$P.b3(3!~8(4/
seminormFromBounded_of_mul_apply 12 t9$gi2#7.o9(2/X5&~a9.zA.~A$G$0$P.~A(3!tE#0(5/n2&Wb9.~A$G$0$P.\
~A(3.zA$_5$0.mC.~A#0(4(4/y9&rc8.hQ.zO$G$0$P.hQ(3#0(4/2&Zb9.zO.hQ$G$0$P.hQ(3!eR(4/g1&ab9.zO.hQ$G$0\
$P.hQ(3!fS(4/4&Yb9._N.jP$G$0$P.jP(3#3#0!uS(6/S&Xb9.a5$lm1$0#8$Xm1#8$E$0$0$0,l7H,a5H$E$0$0$0,e2H#7\
#0(1$G$0$P#7#0(1(3(6(6^(4!tT(3/x4&cb9.dB(1/W2&bb9$lm1$0#8$jy6$0.dA(2.yY1(4.~X1.wX1!ka1!qZ1!tY1(6/\
1&dm1.a5.dU$lm1$0#8$Xm1#8$E$0$0$0,l7H,a5H$E$0$0$0,e2H#7#0(1$G$0$P#7#0(1(3(6(6^(4$lm1$0#8$Xm1#8$E$\
0$0$0,l7H,dUH$E$0$0$0,e2H$Y3,yTH%0,bUH#0(4$G$0$P$Y3,yTH%0,bUH#0(4(3(6(6^(4!yV!nX1!sa1(7/4&YN$lm1$\
0#7$Xm1#7$E$0$0$0,e2H$E$0$0$0,e2H,e3H#6#0(1(6$G$0$P#6#0(1(3(6^(4$lm1$0#7$Xm1#7$E$0$0$0,l7H,e3H$E$\
0$0$0,e2H#6#0(1$G$0$P#6#0(1(3(6(6^(4$lm1$0#7$Xm1#7$E$0$0$0,e2H#6$n5#8#8#8,Y3H#2#0(6(1$G$0$P#6#0(1\
(3(6^(4.e3!p8!y6!wa1(7/
seminormFromBounded_of_mul_is_mul 3 ~A&qA#7$n5#9#9#9.j5#3.W8(6(1._6.X8.e9$G$0$P.Z8(3!xA!tA(7/7&rK\
.e9$G$0$P.Z8(3._6.X8!~A(5/W1&ms4.b4.j4.f4.d4!dC!X6(6/
seminormFromBounded_one 5 jC&my9.t9$G$0$P.t9(3#0(3/f1&ny9.t9$G$0$P.t9(3$_5$0.ZB.t9#0(4(3/x5&oy9.t\
B.pI$G$0$P.pI(3!XC!bJ(5/L&ny9.pI$G$0$P.pI(3$_5$0.ZB.pI#0(4(3/L&p5$lm1$0#6$Xm1#6$E$0$0$0,v2H#5$n5#\
7#7#7.i2,z3H#0(6(1$G$0$P#5#0(1(3(6^(4$lm1$0#6$Xm1#6$E$0$0$0,v2H#5#0(1$G$0$P#5#0(1(3(6^(4!r7!_K(4/
seminormFromBounded_one_le 2 rE&oy9$t2$0$0$0$f6$0$Yp1$0$pW1$0.zB(2(2(2.nC.ZC(6.i7$G$0$P.i7(3!dE!Y\
E(5/2&aB$lm1$0#6$Xm1#6$E$0$0$0,e2H#5$n5#7#7#7,x1H,a5H#0(6(1$G$0$P#5#0(1(3(6^(4$lm1$0#6$Xm1#6$E$0$\
0$0,e2H#5#0(1$G$0$P#5#0(1(3(6^(4!s9!tE(4/
seminormFromBounded_zero 1 kA$gi2#3.fA(2/
seminormFromConst._proof_11 1 y9$rr5.k4$m_2$1$jU$lQ.j4!n8!c9(6(2/
seminormFromConst._proof_2 1 c6$WD$1$t9$1$YD(2(2/
seminormFromConst._proof_4 5 i6$WD$1$t9$1$YD(2(2/m1$gt2$0$W7(2/d4$kR#8.k9#2#1.kA(5/x4$mbB.t8#8$0,\
WEE.pE.pC.~8;qGC#5.pA.tA(B/t8$tN$0$iI$e1.mK!bO$oH!tP#1(8/
seminormFromConst._proof_7 1 u5$WD$1$t9$1$YD(2(2/
seminormFromConst_apply_c 2 cL&rc5.vA.WC.z7.a5$G$0$P.z7(3!~C!cE!tJ(8/r2$WD$1$t9$1$YD(2(2/
seminormFromConst_apply_of_isMul 1 xK&to5.c8.WB$G$0$P.WB(3.iA!jK!_H(6/
seminormFromConst_const_mul 17 o6$cj7$1$1$WP.X4$ez2$1(1.v4$1$db5$ez2$1#0(2(1^$as3$1.X4(2(8/b5$Xs3\
$1$WP$WD$1$t9$1$YD(2(2.tB(4/xK!pW1/jC&vy6#8#7#6#2.aE(5/v1!xk1/g1!cm1/W2!do1/o2!kp1/a2$la1$0$g1$e1\
$6(4/n3!yv1/j4&uy6.cE.vF.zG$G$0$P.vE(3!Zj1$hk1$0.sG.tC#0(4(6/z2$Xf2.iV.XX2(2/i2&wy6#8#7._E.aE#6#2\
$i_2#8._D#6#0(4(7/r3!hd2/e9&ty6.tC.xG.vF.zG.im2(5/1&sy6.vF.zG.tC.zl2.cE$G$0$P.vE(3.WF$G$0$P.YF(3!\
gn2!W~1!hj2(B/b3&ms4.l7.p8.y7.w7!nq2!eA(6/
seminormFromConst_isMul_of_isMul 3 cF&qA$dF.j9#9.m9.r9#6$n5#9#9#9.b8#3.aD(6(6.u9.bD.xD$G$0$P.xB(3\
!YF!_E(7/7&rK.xD$G$0$P.xB(3.u9.bD!cF(5/g5$WD$1$t9$1$YD(2(2/
seminormFromConst_isPowMul 2 h8$wx3#2#1#4#0(4/p3$WD$1$t9$1$YD(2(2/
seminormFromConst_seq_antitone 2 ~i1&c3.uW1.nZ1!_i1(3/eE&p~5.uS.ik1.zS.nr1$G$0$P.zS(3.qS!Zl1!rp1!\
hv1(9/
seminormFromConst_seq_zero 1 tC&yu8.u7.x7$G$0$P.q6(3!kC#1(5/
seqClosure_eq_closure 1 u1$fw1#3.d1.i1!n1!t1(5/
set_pi_mem_nhds_iff 1 k6!d6/
sign_finRotate 5 q9!p9/g6!p9/WD$rY2#1(1/g1$rY2.pA(1/W1$df6.C.f1.hL.lL(4/
sign_neg 2 k5$spC#5#3#1.c3#0(5/U!c6/
sign_pos 1 l5!e5/
single_dotProduct 6 n4$mj5#9.e1.m1#6#2#1#0#3(8/8$qm1#8.Z2.s1!n4.u1(5/8!w4/v6$fl3#9#9$S^.p7#5#4#3(\
6/f2$vd1#7.z6.e6$oq1#7.l5.x6#2.d6.d6!_D$yr2#7.d6(2(8(4/f4$et3#8#7#6.p5.u6#1#0(7/
slope_def_field 1 Z4$im3#4.V.t2.c2(4/
slope_same 1 wE!pE/
small_Pi 1 c4.X5/
smoothingFun_apply_of_map_mul_eq_mul 11 w6$WD$1$t9$1$YD(2(2/yC&hQ.sG!lJ(2/_7&J$a1$0$0$0.dB.XD$E$0\
$0$0.X4.f2$G$0$P.fM(3(6(6!lR(2/1&se1.jM$a1$0$0$0.dB.dM$E$0$0$0.X4.f2$G$0$P.fM(3(6(6#1!tR(4/~1!tT/\
x3&e~5.x8(1/p1$sG/T&ch1#3#2(2/0$nQ#3!ca1(2/yB&P.ik1.fa1!~l1(3/1&wV$a1$0$0$0.dB.fa1$E$0$0$0.X4.XO$\
E$0$0$0.X4.f2$G$0$P.XO(3(6(6(6$a1$0$0$0.dB.Yf1$E$0$0$0.X4.f2$G$0$P.XO(3(6(6.fa1!uj1!bm1(5/
smoothingFun_nonneg 1 r4$WD$1$t9$1$YD(2(2/
smoothingFun_of_map_mul_eq_mul 7 gC$WD$1$t9$1$YD(2(2/b6$sG/X1&ch1#1#0(2/0$nQ#1!oJ(2/aH&g5.kY1.pE$\
a1$0$0$0.aK._P$E$0$0$0.X4.f2$G$0$P.fL(3(6(6!na1(4/1&eh1$a1$0$0$0.aK.pE$E$0$0$0.X4.fL$E$0$0$0.X4.f\
2$G$0$P.fL(3(6(6(6$a1$0$0$0.aK._P$E$0$0$0.X4.f2$G$0$P.fL(3(6(6.pE$a1$0$0$0.aK.eV$E$0$0$0.X4.f2$G$\
0$P.fL(3(6(6!va1!mX1(6/1&dh1$a1$0$0$0.aK.~P$E$0$0$0.X4.f2$G$0$P.fL(3(6(6$a1$0$0$0.aK.ZS$E$0$0$0.X\
4.f2$G$0$P.fL(3(6(6$a1$0$0$0.aK.lL$E$0$0$0.X4.f2$G$0$P.fL(3(6(6.pE!YV!xa1(6/
smoothingSeminorm._proof_2 2 Y5$WD$1$t9$1$YD(2(2/iE$sG/
smoothingSeminorm._proof_6 4 v5$WD$1$t9$1$YD(2(2/~5&Yj1$G$0$P.h8(3.h8$zK$0.j9.h8(3$cA$0$g1$e1$v5#\
0(5(4/wC&Yj1$G$0$P.mE(3.mE$zK$0.j9.mE(3$cA$0$g1$e1$v5#1(5(4/2&n5$a1$0$0$0.cD.aF$E$0$0$0.g4.f2$G$0\
$P.mE(3(6(6$a1$0$0$0.cD.sE$E$0$0$0.g4.f2$G$0$P.mE(3(6(6$a1$0$0$0.cD.yE$E$0$0$0.g4.f2$G$0$P.mE(3(6\
(6$a1$0$0$0.cD.kE$E$0$0$0.g4.f2$G$0$P.mE(3(6(6!yI!sO(6/
smulCommClass_self 1 r6!k6/
smul_balancedCore_subset 1 k9$x1.s8.x7!g9#1(4/
smul_ball 4 qH!nH/g8&yY3.ZO$W9#9.qM$cG#9$jO#9$rO#9$lP#9$ff1#9$fc1#9$oX3#9$yy3#9.pM(2(2(2(2(2(2(2#\
4(3(3.jI.aP!zO!tP(6/Z4$jY6$0.WJ$e1!WS#1#0.wQ;_TE(8/f1$YYA.c8#1(2/
smul_closedBall 3 yC$k2.iC.lC!sC#1(4/_2&pA._9#2!uF(3/5&oA._9#2!xF(3/
smul_closedBall' 2 l9$zsC#8#7#6#5#4#3#2#1#0(9/R$ktC#8#7#6#5#4#3#2#1#0(9/
smul_dite 1 u6$tW6#7#7.U#4#3.c1.g1(7/
smul_eq_zero 2 m9$r3.Z7!e9(2/p2#0/
smul_eq_zero_iff_eq 1 r8!k8/
smul_eq_zero_iff_left 1 j6$i3.v3.f4!b6(3/
smul_inv_smul 1 b6!_5/
smul_left_injective 3 u6!t6/p1!h8/a3$xn3#A.h3.w8.z8#0(5/
smul_mem_closure_star_mul 6 Yi1$wj1#K.yT.Zh1.eh1.yf1.yf1!~h1$vP#K.yf1(2(8/Y1!yi1/~1$y~2#E.wE.cG.~\
j1$Y1$n3#E.xE.XF$Wr2.xE$x~2#E.wE(2(2.~j1(5$i1#E.~j1._j1(3$z~2#E.wE.~j1(3!nk1(4(5/b4$w~2#K.ed1.gn1\
.zn1.~n1#1#0(7/e5$y~2#C.yp1.er1.ts1$Y1$n3#C.zp1.Zq1$Wr2.zp1$x~2#C.yp1(2(2.ts1(5$i1#C.ts1,_j1E(3$z\
~2#C.yp1.ts1(3!Zu1(4(5/n6$w~2#I.hl1.sl1.vz1.yz1#1#0(7/
smul_ne_zero 1 t6$q6.j5$Wx1.f5.i5#1#0(4(2/
smul_ne_zero_iff 1 _5$i3.d3.X4!s5(3/
smul_neg 1 v7!o7/
smul_sphere 3 rE$Xq8#A#8(2/g3&pA.fA#2!zH(3/5&oA.fA#2!WI(3/
smul_sphere' 3 qH!nH/Y8&yY3.xN$W9#9.iM$cG#9$jO#9$rO#9$lP#9$ff1#9$fc1#9$oX3#9$yy3#9.hM(2(2(2(2(2(2\
(2#4(3(3.aI.yO!rO!lP(6/p3$eyB$0.ZL#1.oQ#0;cTE(6/
span_eq_top_of_isLocalizedModule 3 zu1!yu1/k3#0/3$Y1.ys1.vs1!pt1!ly1(4/
span_gcd 1 i6!b6/
specializes_TFAE 1 h9$i5.x6.g7.Z7!h8!g9(5/
specializes_iff_eq 1 q1$otC#5#4#2#1#0(5/
spectralAlgNorm_mul 4 xA$qm1#8.p9#2#0#1(5/a2$zk4#A.l6#8.r6#6.e7(6/T&an1._7.t9.W8!vD!WD(5/C&lt2.y7\
.t9._7.W8!yA!WD!_D(7/
spectralAlgNorm_of_finiteDimensional_normal._proof_1 1 lA&J.y5!eA(2/
spectralAlgNorm_of_finiteDimensional_normal._proof_6 1 xC$vs6.W9#9.W4#7.f4#5.f9!tC.o9#1#0(B/
spectralNorm.eq_of_normalClosure 3 u7$gi1#8#6.o2#5#4(5/fD$do2#A.~C.yH.WT.lJ(5/t1$gi1#A.eD.b9.qH.m\
J(5/
spectralNorm.eq_of_normalClosure' 2 fB$do2#6.c3.Z8.rJ.s9(5/X8$gi1#6#4.p1#3#2(5/
spectralNorm.eq_of_tower 1 o7$je2#8#7(2/
spectralNorm.normedField 1 m7$ptC#A.~3#8#7#6.z4(6/
spectralNorm.normedField._proof_6 1 hA&tc5#8#7#2#1!gA(5/
spectralNorm.normedField._proof_7 1 WE&wV.s5.s3.~4!c8!~D(5/
spectralNorm.normedField._proof_9 1 qA$qtC#8,u2E#6#5#4$pc1#6#6#6,q3E#1#0(6(6/
spectralNorm.normedSpace._proof_1 1 n9$_q2.h7#9.Z7#7.f7#5.r7!i9._7#1#0(B/
spectralNorm_eq_iSup_of_finiteDimensional_normal 15 jQ$oa2#E#C.XM.aM.pM(5/W2&p5.fN.tQ!kR!cS(4/dF$\
sG/5&kD.qc1.oc1!xh1(3/fS$je2#G#F(2/eB$bs6#K#I.vo2.kn1#G$nf9#K#I.Yo1#H#G#E(6#9(7/hE&r~5#2.~x1.qW3.\
_W3.f~2!vX3!jX3!dW3(8/4&q~5.d~1.Wq1.Xy1.wz1!z~1!f_1!_X3(7/1&_6.iu1.n~1.mq1!ox1!XY3(5/1&p8$a1$0$0$\
0.uk1.Wq1$E$0$0$0.Xs1$E$0$0$0.Xs1.tL$G$0$P.qm1(3(6.iq1(6(6$a1$0$0$0.uk1$a1$0$0$0.uk1.Wq1$E$0$0$0.\
Xs1.tL$G$0$P.qm1(3(6(6.iq1(6.mq1!kt1!ZY3(5/0$x1$~1$0$hE$a1$0$0$0.uk1.sm1.iq1(6.mq1(4$~1$0$hE.sm1.\
ik1(4$jYA.sm1.ik1.iq1!mr1#4#0(6!aY3(4/0&_6.gi1$a1$0$0$0.uk1.~l1$E$0$0$0.Xs1.tL$G$0$P.qm1(3(6(6.ik\
1!hp1!bY3(5/O&W7.mb1.yY1#3!xY3(4/t9$Y1.gc3$f9#E.dc3.Yc3(3$fa7.zU#E#E.Wc3.Wc3.fV$ze7.zU#E#E._d3(4!\
ji3#0.dc3(A!vg3(4/0&We5#E#D.ub3.ec3!je3!ti3(6/
spectralNorm_eq_invariantExtension 1 Xd1&1.zV(1/
spectralNorm_extends 1 n9$bZ2#5#4(2/
spectralNorm_mul 6 lK$gi1#E#C.qC#B#A(5/rA$do2#E.lJ.bS.nK.oT(5/p1$gi1#E.gN.qC.zR.pT(5/_J$gi1#E.gN.\
qC.zR.pT(5/X2$kW6.lJ.uR.jV.xW1.sc1#2#1(7/n2$bZ2#E#D(2/
spectralNorm_neg 6 mO$do2#B.jG.gL.uW1.zM(5/t1$gi1#B.rG.YA.YL._M(5/b6$gi1#B#9.YA#8#7(5/nH$wsB.jG.z\
K$mu1.jG.qG(2._l1.yW1#1(6/j2$bZ2#B#A(2/x2$do2#B.jG.gL.uW1.zM(5/
spectralNorm_one 1 Y7$oa2#4#2.h2.r2.c3(5/
spectralNorm_smul 3 xO$gi1#C.vG.bA.oL.kN(5/d6$gi1#C#A.bA#9#8(5/jb1$bZ2#D#C(2/
spectralNorm_unique 20 yC$zx4#C#A.~7#9#8(5/fW1$jv3#F.~Y1.rY1.eZ1#2.hd1(6/eI$jv3#G.WS.sR.fS#3$qc5#\
5$joA#5,~BB(2#0(3(6/c6$zx4#H#F.kQ#E#D(5/hA!vl2/u3!pp2/n1!cr2/~1!ct2/r2!yv2/W2!zx2/mA$YpC#J#H.Yo1#\
G#F(5/j8$jv3#J.fX3.tz2.b_2#6.k_2(6/l9$zk4#I.as3#G.es3#E#A(6/jW1!wu4/c3!Xy4/j2!l_4/a2!qW5/iF$ws6.o\
d5#N.kd5#L.kk4#J.xd5!Zm5#F#2.ff5(B/yT$nn4#P#P.yg6#E.hh6.vh6#O#O#4#7.di6$bo5#P$xo5#P,pc6A(2(2#1(D/\
pU$nn4#T#T#I.iw6._f7.hg7#S#S#B#8.cv6$bo5#T$xo5#T,pc6E(2(2#4(D/
spectralNorm_unique_field_norm_ext 2 l7$tZ8#8#7(2/WK$Zz8.yE#B$0.iQ$g1$e1.kK!kR(8/
spectralNorm_zero 2 h5$je2#2#1(2/m3$bZ2#4#3(2/
spectralNorm_zero_lt 3 g9$bZ2#7#6(2/xA$hu2$0.k4.w2!bK(4/0!cK/
spectralValueTerms_finite_range 2 zL$qI.t8.yL#0(3/i2$wV.t8.yL#0(3/
spectralValueTerms_of_lt_natDegree 1 u9$da1.i5.m5#0$0.q4.v5(6/
spectralValueTerms_of_natDegree_le 2 o4&kd5.z3#9#8(3/f3$uQ.W3.b5;o48$0.w7.o1(6/
spectralValue_X_pow 7 jD$v~3#5.hA#2#1(4/wU$sG/2$oY9$0.se1!ei1.Xf1(4/h1!sj1/3$k2.dV$Q$F$0.kC._1(3.\
lW1(2$nx5.kC.~F!eX1(3!wj1(4/N$_J.c9.c9$0^.b2.rE.qH!ok1(6/L$iuB$0$1.nH!cl1._1(5/
sq_eq_sq₀ 2 p6$bS/8$i3.e4.h4!q6(3/
sq_eq_zero_iff 1 w1$bS/
sq_le 1 f3$bS/
sq_le_sq 2 o6$s_2#5#4#3#2#1(5/1$s_2#5#4#3#2#0(5/
sq_le_sq₀ 1 c4$na4/
sq_nonpos_iff 1 v8$nf8#7.n3.m4.z4!m8(5/
sq_pos_of_pos 1 w4$og6#5#4#3#2#1#0$m1$1%1$q8%1(1(3(7/
sq_sub_sq 1 W1&em4#3#2#1#0(4/
squarefree_iff_irreducible_sq_not_dvd_of_exists_irreducible 2 x5$epC#4.L(2/q1$q6.o4$qF.n4#0(2(2/
squarefree_iff_no_irreducibles 1 _6$eg4#8.s5#2#2!n6(5/
starConvex_iff_div 4 xF&eb9#G#E#D#C.zH#4$cG#G$fZ1#G.oD(2.eE(3$cQ#G.oD#4.eE(4#2$Y1$e5#G.uK$Y3#G%0$\
u3#G$a6#G$rD#G$qD#G$oY1#G.rE(2(2(2(2(2(3$cG#G$jO#G$rO#G$lP#G$ff1#G.rE(2(2(2(2.eE(3(4$e5#G.uK$Y3#G\
%0$u3#G$a6#G$rD#G$qD#G$oY1#G.rE(2(2(2(2(2(3.eE(4$gk1#G.rE._E.uF.eE(5#0(4(A/5&eb9#G#E#D#C.WI#3$cG#\
G$fZ1#G.oD(2.eE(3$cQ#G.oD#3.eE(4#1$Y1$e5#G.uK$Y3#G%0$u3#G$a6#G$rD#G$qD#G$oY1#G.rE(2(2(2(2(2(3$cG#\
G$jO#G$rO#G$lP#G$ff1#G.rE(2(2(2(2.eE(3(4$e5#G.uK$Y3#G%0$u3#G$a6#G$rD#G$qD#G$oY1#G.rE(2(2(2(2(2(3.\
eE(4$gk1#G.rE._E.uF.eE(5#0(4(A/w3&fb9#G#E#D#C.iE#3$cG#G$fZ1#G.oD(2.eE(3.fE#4$cQ#G.oD#3.eE(4$cQ#G.\
oD#4.eE(4$Xr1#G.rE.iH$qe2#G.oJ.iH.uJ&db9#G#E#D#C#4#3#0(7(5(4(C/sH&oQ#H#F#E#D(4/
star_left_conjugate_le_conjugate 5 g7!f7/e3!oA/sE$jz2#C.fB.oD#7#3(5/E$jl2#C.fB.WE.aM#4(5/9!wP/
star_left_conjugate_lt_conjugate 3 o4!n4/h1!z5/y1!w7/
star_left_conjugate_nonneg 6 hL!bL/2$cO#B#B$S^.xB.WC.dC!jL(6/jA$trB#D.pS.tS._S.mR!lV#1#0(8/f2$jz2\
#D.dH.lS#5#4(5/P$jl2#D.dH.nS.rS#6(5/s1$x1.nZ1.Xa1!pa1#1(4/
star_left_conjugate_pos 1 h5$rP#8.m3.q3!Y5#1(5/
star_one 1 s3!d3/
strictConcaveOn_log_Ioi 10 y3$Yn2$0.n3$rA.f3.dS(5/~K&kD#6#5#1(3/y8$cW2$0$v4.oS.vS$Y1$V$0.f8$m1$0%\
1$uA$0$zL$0$yM$0$_U$0$W6$0.e1(2(2(2(2(2(3,rVF(4$V$0.f8#8#7(4$aqC$0.c1$e1.fS#7#8#2(7#3(4(5/hO&nt2$\
l4$E$0$0$0.nY1#8.pY1(6(1#8.pY1#9.cY1.eY1!ga1$_5$0.mP#9!vW1(4!~Z1(9/2$Y1$V$0.f8$t2$0$0$0.aQ.Y7.b7(\
6._O(4$V$0.f8.Y7$E$0$0$0.rP._O.b7(6(4$jY6$0.mP$e1!bR._O.Y7.b7#0(8!dw1(4/Y5&kD#7#6#2(3/y3$gn3$0$v4\
.vW2.vS$Y1$V$0.f8,fY2F$m1$0%1$uA$0$zL$0$yM$0$_U$0$W6$0.e1(2(2(2(2(2(3(4$V$0.f8#9#8(4$oyB$0.c1$e1.\
fS#9#8#2(7#4(4(5/Zg1&mt2$l4$E$0$0$0.nY1#A.pY1(6(1#A.pY1.jZ2.eY1#9;ad3F!ee3$_5$0.mP#9!rl1(4(9/2$Y1\
$V$0.f8._O$t2$0$0$0.aQ.k~1.n~1(6(4$V$0.f8$E$0$0$0.rP._O.n~1(6.k~1(4$bf4$0.mP$e1!bR._O.k~1.n~1#0(8\
!kj3(4/1$Ze6$0$v4.t6.z6.c7!fw1!mj3(7/
strictConcaveOn_of_slope_strict_anti_adjacent 4 nC!mC/vb1&_Y3#E#D#C#B.~G.XG.sG$cG#E$fZ1#E.zD(2.nF\
(3.wG$cQ#E.zD.zG.nF(4$cQ#E.zD.uG.nF(4(B/_C&_Y3#E#D#C#B.aG.~F.XG$cG#E$fZ1#E.zD(2.vF(3.bH$cQ#E.zD.Y\
G.vF(4$cQ#E.zD.ZH.vF(4(B/Y1&zY3#E#D#C#B.aG.~G.wG.bH!zH!ho1!g~1(B/
strictConvexOn_exp 11 sM&kD#6#5#1(3/f6&gl1#7#6#2(3/bC&sm3#7#8(2/cR&rm3.XT#8#7.dX1!ia2;Za2F(6/v4&q\
m3.XT#7#8$G$0$P.dT(3.dX1.zX1.ZT!ia2$_5$0.xT.dT$mA$0$v4.dT.~4&pm3#8#7#0(3(5(4$Y1$V$0.~5$m1$0%0$i2$\
0$u2$0._T(2(2(3$G$0$t4$0$l5$0$m5$0$d6$0.xT(2(2(2(2.dT(3(4$V$0.~5$m1$0%0$i2$0$u2$0._T(2(2(3.dT(4$p\
5$0.xT$e1$oU$0.ZV$e1$pU$0.eV.gV$4._u1(5(4.dT(5&pm3#8#7#0(3(4!ja2!df1!oY1(D/b5&kD#5#4#0(3/u9$bbB.y\
6#1(2/9&om3.~3#5#6.zl2!lu2;cu2F(6/cB&uo2#5#6(2/Z5&nm3.~3#5#6$G$0$P.Z4(3.zl2.i~2.y3!lu2$_5$0.xT.Z4\
$mA$0$v4.Z4.~4&bp1#5#6#0(3(5(4$Y1$V$0.~5$m1$0%0$i2$0$u2$0._T(2(2(3$G$0$t4$0$l5$0$m5$0$d6$0.xT(2(2\
(2(2.Z4(3(4$V$0.~5$m1$0%0$i2$0$u2$0._T(2(2(3.Z4(4$p5$0.xT$e1$oU$0.ZV$e1$pU$0.eV.gV$4._u1(5(4.Z4(5\
&bp1#5#6#0(3(4!mu2!uZ3!YW3(D/1$Ze6$0$v4.a4.y3.j4!ff2!ye3(7/
strictConvexOn_of_slope_strict_mono_adjacent 9 hH&rt2#H#G#F#E#9#7#5(7/qc1&eW4#I#H#G#F.zI#5#A.WJ#4\
#8!bM!XN!vQ(D/hZ1&fW4#J#I#H#G.Yu1#6#B.lL#5#9!mw1!fx1!__1(D/YD&gW4#M#L#K#J.bX3.eX3#E#8#C#3#1(B/j1&\
hW4#M#L#K#J#C.bX3.eX3#9#E#2#0(B/WB!zq3/i8$x1.cw3.hw3!hx3!gz3(4/1&jW4#N#M#L#K.hn3.ki3#A#D#F.ni3#9!\
hz3(C/tX1&iW4#N#M#L#K.li3#A.ki3.oi3#9.ni3.ii3!Yl3!dm3!uz3!kz3(F/
strictMonoOn_of_deriv_pos 1 vB$hX1$0$x2$v4$wT(4/
strictMono_of_deriv_pos 4 e6$tA$0$W7(2/W1$jM/9$tA$0$W7(2/2$jM/
strictMono_of_odd_strictMonoOn_nonneg 2 dA$~h4#E.k8(2/t1$rq2#E.k8(2/
strongNormalizationMonoidOfMonoidHomRightInverse._proof_1 8 _G$jk1.v5.y5;gG8.y4.d6.mA(6/w1$jk1.zA\
.WB#1.y4.d6.yB(6/l1$jk1.WC.ZC#0.y4.d6.~C(6/_9$ew8.t8#9.e9.j9#5.hB.kC(7/q1$h7#9.ZT.v9$jr2.k9.t8#9.\
s9#5.YT.x8!sV(8(4/c8$pw3#B.nW1#5#4.vW1(5/e4$pw3#B.nW1#5#4.iP(5/W3$Zj3#9.x4.mA.XJ!jl1(5/
strongNormalizationMonoidOfMonoidHomRightInverse._proof_2 8 Z9,iQF/y6$h7.r9$cG.r9$fZ1.r9$oc1.r9$_\
Z4#7.r5(2(2(2#1(3.bD$hz7.r9$_Z4#7.r5(2#1.bD$ubC#7.r5#0$n5.r9.r9.r9$a7.r9$nt2.r9$cR.r9$oc1.r9$_Z4#\
7.r5(2(2(2(2(2#1.bD(6(4(5(4/_2$jk1.YA.bA;hI8.r9.jA.aD(6/r9$~wC#7.r5#1(3/~1$eY5.Z6#7.l6.r6#3(5/6!r\
U/4$h7#7.eJ.cJ$p_A#7.r5#1.cJ!~U(5(4/0$Zj3#7.r5.aD.hD!XV(5/
strongNormalizationMonoidOfMonoidHomRightInverse._proof_3 1 w4$gt6#4$xw6#4#3(2#2#1#0(5/
strongNormalizationMonoidOfMonoidHomRightInverse._proof_4 1 d5$vn3#3#2#1#0.n3(5/
strongNormalizationMonoidOfMonoidHomRightInverse._proof_5 1 p8$stC#4#3#1#0(4/
strongNormalizationMonoidOfMonoidHomRightInverse._proof_6 1 h5$vn3#3#2#1#0.p3(5/
strongNormalizationMonoidOfMonoidHomRightInverse._proof_8 1 s5$vn3#5#4#3#2.W4(5/
strongNormalizationMonoidOfMonoidHomRightInverse._proof_9 1 q9$vn3#9#8#5#4#0(5/
strongRankCondition_iff_succ 2 ZF&xm2#3#4#0(3/r2$fs4#4.oB!ZF(3/
strongRankCondition_of_orzechProperty 1 cG$gs4#3#0(2/
sub_add_add_cancel 1 z5$x1$f9#4$vy1#4#4#4.k1.n1#1(6$vy1#4#4#4.k1#2.q1(6(3.v1$duC#4#3.n1#1#2.q1(6$\
jL#4$vy1#4#4#4$nz2#4$ax2#4$wi3#4$hx2#4$ai2#4#3(2(2(2(2(2#2$yi1#4#4#4$bm3#4$dp3#4$nW2#4$bx1#4$goA#\
4$wi3#4$hx2#4$ai2#4#3(2(2(2(2(2(2(2(2#1#0(6(6$vy1#4#4#4$nz2#4$ax2#4$wi3#4$hx2#4$ai2#4#3(2(2(2(2(2\
$vy1#4#4#4$nz2#4$ax2#4$wi3#4$hx2#4$ai2#4#3(2(2(2(2(2#2#0(6#1(6$vtC#4$hx2#4$ai2#4#3(2(2#2#1#0(5(4(\
4/
sub_add_cancel 1 b4!_3/
sub_add_cancel_left 1 f5$jL#3.c2.o1$fd4#3#2.c2#1.n1$nrB#3.M#1#0(4(6(4/
sub_add_eq_sub_sub 1 e6$h7#4.t1.p1$tuC#4#3#2#1#0(5(4/
sub_add_sub_comm 1 r7$haB#5#4#3#1#2#0(6/
sub_eq_iff_comm 2 j3$qbB#4#3#2#1#0(5/l1$Y1.W2$r1.a1._1(2$pH._1.a1(2!s4(4/
sub_eq_iff_eq_add' 1 p3$yj3#4.O#2#1#0(5/
sub_eq_neg_self 1 ~5!u5/
sub_eq_of_eq_add 2 w3$Y1.u1$f9#5#3.X3(3$_tC#5#4#3#2#1(5#0(4/8!w3/
sub_eq_of_eq_add' 1 p6$Y1.z1$f9#5#3.k2(3$~tC#5#4#3#2#1(5#0(4/
sub_eq_self 1 o6$jt3#3#3.P$suC#3#2#1(3#0.o1#1$vuC#3.k1#1(3(8/
sub_eq_sub_iff_add_eq_add 2 x3$yj3#5.P#3#2.Y1(5/f6$xY6#5.P#3.p4#0(5/
sub_eq_sub_iff_sub_eq_sub 2 q3$yj3#5.P#3#2.Y1(5/i3$Zx5#5#4#3#1.e1(5/
sub_half 1 i7$h7#3.k3.l3$sh2#3.k2.k3#0.k3!a7(6(4/
sub_le_iff_le_add 1 k4$k_1#6#5#4#3#0.o1#1(7/
sub_le_self_iff 2 W6$vz4#5#4#3#2#0(5/8$i3.p1.g2!X6(3/
sub_le_sub 1 kA$qwC#9#7.g6.c2$dl6#9.a2.u1!X9(4#5#4#3#2#6#1#0(C/
sub_le_sub_iff_left 2 r7$wm2#7#6#5#4.i6.Y3.r4(7/X3!mA/
sub_le_sub_iff_right 1 v4$k_1#6#5#4#3.p2#2#1(7/
sub_lt_iff_lt_add' 1 g6$i5.v1.p2.k2!y4!f6(5/
sub_lt_self_iff 1 n6$i3.p1.g2!f6(3/
sub_lt_sub_iff_left 1 _A!tA/
sub_neg_eq_add 1 x3!o3/
sub_nonpos 1 l4$k_1#5#4#3#2#0.n1.c2(7/
sub_one_mul 1 w6$k2$uG#3$uy1#3#3#3.p1.f2.w2(6.h2(3$uG#3.w2#0(3$ouC#3.m1.f2.w2#0(5!p6(4/
sub_one_mul_padicValNat_factorial 3 bb3$kY4._C#2$k6$F$1$M$1$1$1.b1.o3._1(6#6(3$F$1.o3.b4(3$F$2$X1\
$2$u1._C(3,zS6(3$pQ#6._1(2$F$1$M$1$1$1.b1.o3._1(6#6(3&ry9,zSB$X1$2$u1,kAH(3$X1$2$u1,vCH(3,zS7$X1$\
2$u1,o3H(3$X1$2$u1,sBH(3$X1$2$u1,cEH(3$X1$2$u1,zCH(3$_E.mF#3!rF(3$_E,XFH,kAH;gFH(3$_E,zCH,dEH;xEH\
(3$_E$M$1$1$1,b1H,o3H,_1H(6#7#0(3(C^$F$1.o3.b4(3$fb1$X1$2$u1,_CH(3,zS7&sy9,zSB$X1$2$u1,kAH(3$X1$2\
$u1,vCH(3,zS7$X1$2$u1,o3H(3$X1$2$u1,sBH(3$X1$2$u1,cEH(3$X1$2$u1,zCH(3$_E.mF#3!rF(3$_E,XFH,kAH;gFH\
(3$_E,zCH,dEH;xEH(3$_K,GH#7#4(3$aJ,kAH(1$_K,o3H#7$zY2#7,_1H(2(3$_E,o3H,b4H#0(3(F&ty9,zSB$X1$2$u1,\
kAH(3$X1$2$u1,vCH(3,zS7$X1$2$u1,o3H(3$X1$2$u1,sBH(3$X1$2$u1,cEH(3$X1$2$u1,zCH(3$_E.mF#3!rF(3$_E,X\
FH,kAH;gFH(3$_E,zCH,dEH;xEH(3$YI,b4H#3#1(3$_E,o3H,b4H#0(3$_K#7$M$1$1$1,b1H,o3H,_1H(6$dI#7,_1H(2(3\
$_K,GH#7#4(3$YI,kAH#3;fFH(3$_K,o3H#7$zY2#7,_1H(2(3(H(4^(6(3/1&qy9.o3.sB.kA.s4#2.nA!cb3!eC(8/0&py9\
.o3.nA.s4#2.o4!db3!lB(7/
sub_pos._simp_1 1 o2$Yy5#5#4#3#2#1#0(6/
sub_pow_expChar_pow_of_commute 3 WB$mx6#D.s9#B#A#A#6$kx6#D.wA#A(3(7/D$h7#7.d6.Y6$xrB#7.r1._5#4#3#\
2#1;WBA(8(4/T$sh2#7.f2.Z3.c3.f3!YC(6/
sub_smul_dslope 2 cH#0/L!rH/
sub_smul_slope 2 iE$sB#9.W9.bD!bE(4/i5!qJ/
sub_sq 1 lF&pf7#3#2#1#0(4/
sub_sub 1 ~5$uf4#4#3#1#0(4/
sub_sub_eq_add_sub 1 a6$j1$zt5#0(1#1#2#3$cyB$vL#4(1$YZ5#4#3(2#2#1#0(5^^^^^/
sub_sub_self 2 p5$jL#3#0.T$th2#3.M#0#1.S$bsB#3#2#0#1(4(6(4/8!p5/
sub_sub_sub_cancel_left 1 m7$jL#4.Z1.W1$fd4#4#3.Z1.T.V$_g6#4.N#0#1#2(5(6(4/
sub_sub_sub_cancel_right 1 Z6$jL#4.W1.U$th2#4#3.W1.Q.T$_g6#4#3#2#1#0(5(6(4/
subalgebraOfSubring._proof_1 3 k5!j5/8!l5/h1$p4.v3$kt5#2.O#0(3(2/
subalgebraOfSubring._proof_2 3 qA!pA/8!rA/l2$ft5#4.r3#2.WC.qB$gmC.r5#4.n6.y5#2$fuA.r5#4.s3.y5$ptA\
.r5#4.r3.y5$qi3#4.r3(2(5(5#1(7!hD(7/
subalgebraOfSubring._proof_3 1 y8$~bC#4.o3.n3.v3$qi3#4.n3(2#2.v4(7/
subset_balancedCore 1 nG&x4.XE#0(2/
subset_interior_iff_isOpen 2 Y2.y1/s1$wJ.Q.L$i3.Q.L!p3(3(3/
subset_interior_iff_mem_nhdsSet 1 u3$i3.N.W2!m3(3/
subset_interior_iff_nhds 1 d4$i3.X2.p1!~3(3/
subset_sInf_of_within 2 j6#0/z1#1/
subset_sSup_of_within 2 j6#0/z1#1/
subset_succChain 1 i5$Yz5#3#1(2/
subsingleton_or_nontrivial 1 c2$w_3.8.C!b2(3/
succChain_spec 3 j5$r3.r2#1(2/0#1/2!h5/
succ_dvd_or_succ_dvd_of_succ_sum_dvd_mul 8 hM$WR#H.xE#C.ZL#B.gL!~L!gM(8/a2$WR#H.iG.kF.oG.vN#E!wI!\
lO(8/6$WR#H.~F.fK.gN#1#1!qO$xA#H#1(2(8/Z6!wU/bA$j_2#N.dZ1#K#G(4/2$WR#N.eb1.lZ1.yd1#1#1!Xf1$xA#N#1\
(2(8/o3$j_2#N.dZ1#K#F(4/2$WR#N.eb1.pZ1.Yi1#1#1!ti1$xA#N#1(2(8/
succ_nsmul'._f 2 a6!Z6/t5!rB/
sum_card_orderOf_eq_card_pow_eq_one 4 zM$Zl7$1#5.U#1.b2$ccB#5$1$yI.u3.U,tRF(6(6/t6$p4.gT#2(2/c1$X\
b4#7#4.uO.yO#1(5/q1$Xb4#6#3.XQ.bQ#0(5/
sum_inner 2 y5$cx2#8#8#7#8.r1.r1.W1.s1.r2.v2.Z2(B/p2!l8/
sum_pow_char 1 Y2$fx2#6#6.i1.i1(4/
summable_abs_iff 3 oF._2/D$kg1.~B.oA.aC.sB$x1$F$S.~B.oA(3$r1.~B.oA(2$eV.~B.oA(2!vE(4$x1$F$S.aC.sB\
(3$r1.aC.sB(2$eV.aC.sB(2!tF(4(6/m2$i3.tB.wB!gI(3/
summable_iff_not_tendsto_nat_atTop_of_nonneg 2 X5!w4/1$rs2.e1.Z2!X5(3/
summable_iff_vanishing 1 k8!d8/
summable_iff_vanishing_norm 1 Y7!x6/
summable_norm_iff 4 YA$tA$0$W7(2/k5!mF/d1&_6.dB.qB.y8!vC!uG(5/zP&ex1.de1.we1.~e1.jb1!sg1!Zg1(6/
summable_of_sum_range_le 1 f4$WD$1$t9$1$YD(2(2/
sup_assoc 1 c6!~5/
sup_comm 2 W3$tg4#3#2#1#0.N$nd6#3#2#0#1(4$kd6#3#2#0#1(4(7/Z1$tg4#3#2#0#1.K$nd6#3#2#1#0(4$kd6#3#2#\
1#0(4(7/
sup_eq_bot_iff 2 e4$jvC#4#3#1#0.j1(5/n1$i3.s3.s1!o5(3/
sup_eq_left 1 r4$ae1.d1.g1!j4(3/
sup_eq_right 1 j4$ae1.d1.g1!b4(3/
sup_himp_distrib 3 Y5$cgC#5.Y2#0.z2.W3(5/x3$i5.g5.t6.f3!g7!z8(5/0$i5.s2.g5.f3!c6!_8(5/
sup_idem 2 b2$sgC#2.t1#0(3/9!c2/
sup_ind 2 q3$nh6#7.b2#5#4#0(5/N$lh6#7.b2#5#4#0(5/
sup_inf_right 3 z2$jq2#4.K.X1#0(4/M$jq2#4.K#2#0(4/2$jq2#4.K#1#0(4/
sup_inf_self 2 q2!o2/9!r2/
sup_left_comm 1 d4$ZC$sw2#0(1#1#2#3$hZC$tS#4(1$xv2#4#3(2#2#1#0(5^^^^^/
sup_lt_iff 1 j4$qjC#4#3#1#0#2(5/
sup_right_comm 1 _3$ZC$sw2#0(1#1#2#3$oZC$tS#4(1$xv2#4#3(2#2#1#0(5^^^^^/
sup_right_idem 1 p2$ZC$sw2#0(1#1#2$pZC$tS#3(1$xv2#3#2(2#1#0(4^^^^/
sup_sdiff_cancel' 1 z3!s3/
sup_sdiff_distrib 2 c5$~n3#5.v1#3#2.v2(5/7$~n3#5.v1.k2.n2#0(5/
sup_sdiff_eq_sup 1 k2$md6#5.Z1#3#2.j1!d2(6/
sup_sdiff_inf 1 b3!_2/
sup_sdiff_left_self 1 c3!~2/
sup_sdiff_right_self 1 W5!v4/
sup_sdiff_self 1 j4$x1.g3.z1$wv4#3#2#0#1.X1(5!h4(4/
sup_sub_inf_eq_abs_sub 1 XI$o_2#5.b2.z2.e7!WI(5/
sup_sup_distrib_left 1 Y3$ZC$sw2#0(1#1#2#3$XZC$tS#4(1$xv2#4#3(2#2#1#0(5^^^^^/
sup_sup_sup_comm 1 Y4$ZC$sw2#0(1#1#2#3#4$YZC$tS#5(1$xv2#5#4(2#3#2#1#0(6^^^^^^/
t0Space_iff_or_notMem_closure 1 l4$i3.9.m1!d4(3/
t1Space_TFAE 5 dI$zg7#3.j1.wG.sH.uH._H#0(7/W2$i3.yD.qE!XK(3/YO$mfA#B.vU.vf1.hV$whA#B#0(2(5/XF$ju5\
#D#C!ix1(3/i6$ju5#D#C!vX2(3/
tangentConeAt_mono_nhds 1 WB!~A/
tendsto_Ioi_atBot 1 W9$nk3#3.k2#8#1.Z5#2.u4(7/
tendsto_Ioo_atBot 1 k9$nk3#3.n2#9#1.i5#2.X5(7/
tendsto_Ioo_atTop 1 k9$nk3#3.n2#9#1.i5#2.X5(7/
tendsto_add 1 g3$YA$nx2#0(1$bh4#1(1$in4#2#1#0(3#3#4$xvC$bz1#5(1$ub6#5#4(2$bZ5#5#3(2$ja6#5#4#3#2(4\
#1#0(6^^^^^^/
tendsto_atBot_ciSup 1 mJ$cO.h9.h9$S^.p9#5#4#3(6/
tendsto_atTop_of_eventually_const 1 l2$XwC#7#6#4#5.d1#2!c2(7/
tendsto_atTop_of_geom_le 1 d4&ue2#4#2(2/
tendsto_card_div_pow_atTop_volume' 28 _G$xC$0$~9(2/A&3.hE$Y1$V$0.WW1.yF.hE(4$V$0.WW1.yF#2(4$p5$0.\
s9$e1._G#2(5#1(4(2/hf2$Y7.zQ.nU&uo5.sQ#5.ZK.cK#1$_5$0.s9#5.oi3(4(6&vo5#5.ZK.sQ.cK#0$_5$0.s9#5.oi3\
(4(6(4/6&Q.aK.cK!xw2(3/j6$iH/gN.ov3/g1$hX1$0$x2$v4$wT(4/uJ$_b1$0$S.df4(3/a5$Zu9$0#M.YJ!kh4.ai4#1(\
6/r1!kq4/A!sq4/b2$ndB.ar4.Yb4#9#K#6#4#2#0(8/b9&S.rw4.cx4!cW5(3/F!wW5/tA$kg1.fd5.xb5.kd5.Wc5!Yg5!h\
h5(6/n7.pI/d5$dv1$0$WA.Zs5.n2$tU$Ym1(6/x1&3.av5$Y1$V$0.WW1.yF.av5(4$V$0.WW1.yF#7(4$p5$0.s9$e1._G#\
7(5#6(4(2/l4&wo5.fc5$G$0$P#9(3(2/hG!al6/s4!xp6/gC&5.av5$Y1$V$0.WW1.yF.av5(4$V$0.WW1.yF#7(4$p5$0.s\
9$e1._G#7(5#6(4(2/m8&Y7.h_6.Ze7!je7.qc2(4/E&xo5.~z6.aX7.zz6.~y6$G$0$P.zX6(3!hW7!~e7.iX7(8/g9$dv1$\
0.tr5.Zs5.n2$tU$Ym1(6/8$sp2$0.n2$WA.Zs5$Ym1(5/XB&x4#3#2(2/U&yo5.yx7.Zy7,dh3E!qy7!e_7!~z7(6/
tendsto_comp_coe_Ioo_atBot 1 s9$lb4.r5#A#4#2.v5.y5#3(7/
tendsto_comp_coe_Ioo_atTop 1 s9$lb4.r5#A#4#2.v5.y5#3(7/
tendsto_const_nhds_iff 1 p4$i3.c2.a1!h4(3/
tendsto_exp_div_rpow_atTop 4 _3$p~B$0$qU$0.g1(2$e1$6$km5#0(6/p7$xC$0$~9(2/n2&b3$a1$0$0$0.n2#2$X1$\
0$p2#4(3(6.eC.iC!rD!ZE(5/0$jyB$0.sA$e1!oB!ZC.bC.eC.iC!sC!WD!aE(B/
tendsto_exp_mul_div_rpow_atTop 1 eE&dK#3$G$0$P#3(3#4$_5$0.iC#3!~D(4(4/
tendsto_iff_dist_tendsto_zero 1 j6$i5.m2.k4.b2!e5!i6(5/
tendsto_iff_norm_sub_tendsto_zero 1 X6$wJ.y2.X1$i3.y2.X1!x5(3(3/
tendsto_indicator_const_apply_iff_eventually 2 Y5$rd9#9#8#2#1(4/5$k2.a4.e4!i4!Y5(4/
tendsto_indicator_const_apply_iff_eventually' 4 l8!f8/x2!dB/nB$ko1.Z6.Z6$S^,lIF#5#4#3(6/b5#0/
tendsto_inv_atBot_zero 1 W5$th6#5#5#1.n2.t3.y3.~2!g4(8/
tendsto_inv_atTop_zero 1 v4$th6#5#5#1.i2.m3.r3.w2!Z4(8/
tendsto_ite 12 ~8$om3.Y6#B#A#7#6!i8(6/Y9$xe4.Y6#B#A#7#6!rH(6/r3$ZR.ZG#F#1#4(4/l5$ud1#F.WQ.wP$vz2#\
F.pE#C.zP#B#A#9!uQ(8(4/e3$om3#G#D#C#B#A!ZU(6/c1$om3.l8#C#B#8#7!gV(6/v1$f_5#F.gI.bW1(3/t1$oq5#F#A(\
2/t1$xe4#G#D#C#B#A!ta1(6/V$xe4.l8#C#B#8#7!tb1(6/V$f_5#F.YA.dc1(3/a1$oq5#F#9(2/
tendsto_leftLim_of_tendsto 2 _A$yr4#9.o5!zA(3/y1$q6._8$qF.z8!sC(2(2/
tendsto_list_prod 1 z4$j1$q4$YA$nx2#0(1$uk2#1(1$kq3#2#1$ll1#2$ml1#2$kl1#2#0(2(2(2(3#5#5#5||$pd2#5\
(1#7#6|$z8#8(1#9$H#A$z8#A(1$kQ#A(1#1#0(5$kh7#A#9#5#1(1#4$zf4#9#8#3#1(1(3(5||$vvC#A#9$dN#8(1$je4#8\
#7(2$hi2#8#6(2$We4#8#7$ll1#8$ml1#8$kl1#8#6(2(2(2#5(4#4#3#2#1#0(B^^^^^^^^^^^/
tendsto_log_mul_rpow_nhdsGT_zero 3 k6$qj1#1!j6(2/j2&t8.g4$G$0$P.z4(3.y4!r8(4/e2&vT#1#0(2/
tendsto_log_mul_self_nhdsLT_zero 4 h3&8/h8&gb9.y4.k5#1!~A(4/g2$yU$0.n1.m8$ca1(4/t5$XoC$0.n1$v4.v1\
(4/
tendsto_natCast_atTop_cobounded 1 dC$x1.x3.q4!b5!cC(4/
tendsto_nat_ceil_atTop 1 z4&b1._3#0!r4(3/
tendsto_nat_floor_atTop 3 i8$vgC#5.g3.w3.a5(4/y1$Yd5#5#4.m5!dA(4/j3$ikB#5.~5.v4.fB$hhC#5.X5.ZB.m5\
!lA$qd9#5.s4.rA(3$sc8#5.bB!iC.m5!fA(5.v4(8(5/
tendsto_nat_floor_mul_div_atTop 9 fL$hdA#9$zf8#9.Y9(2(2/M$zXB#9,ub2E(2/nA&tm3#F#D#C#B#5#4(6/4$pfC\
#D.dS.tR;mUE#1#0#3;oW1E(8/s2$hO#B#1.kY1(3$rhC#C,dHH,fd2H&vm3#C#A#9#8#2#0#1(7(4^/2&um3#B#9#8#7.wM#\
1#4!lZ1(8/gW1&wm3#C#A#9#8#5#2.sc1#0(8/u3&ym3#B#9#8#7#4#1#3#0(8/1&xm3#B#9#8#7.eO.cO$ga3#B$pX7#B.ZN\
(2#1(3#4#1$fyB#B.ZN.cO#1(4#3$nf4#B.~P#1$sz4#B.dH#1.fd2&tm3#B#9#8#7#1#0(6(5(4$Y1$qz4#B.yZ1.kY1$ga3\
#B$xu3#B$Wr3#B$Xr3#B$kz7#B.~P(2(2(2(2#1(3(4$qz4#B.yZ1.kY1#1(4$wcC#B.~P.cH$xy9#B.ob2.cH$~y9#B.sb2.\
ub2#8$je8#B.nN.cH#7(4(5(4#1(5&tm3#B#9#8#7#1#0(6(4!sd2(E/
tendsto_nhdsWithin_of_tendsto_nhds 1 W2$yh7#7#6#4.X1.d1#1#0$in3#7#5#3#2(4(8/
tendsto_nhds_true 1 a4$i3.L.S!y3(3/
tendsto_norm_atTop_iff_cobounded 1 n4$elB#4#3$0#1.w1#0.V(7/
tendsto_one_div_add_atTop_nhds_zero_nat 1 XC$peA#6.Y6#0(3/
tendsto_pi_nhds 1 l4!e4/
tendsto_pow_atTop_nhds_zero_of_lt_one 2 fF$WD$1$t9$1$YD(2(2/rA!tP/
tendsto_rpow_atTop 2 t3!s3/k7$k2._8.X9!g9!bB(4/
tendsto_smoothingFun_of_map_one_le_one 6 mP$sG/Z2$sG/jF&8/n1$pE$0$g1$e1$v5$fB#2(6/k5&u8.nl1#C.ll1\
!zn1(4/2&fx1$a1$0$0$0.zJ.rj1$E$0$0$0.eE.f2.bn1(6(6$a1$0$0$0.zJ#8$E$0$0$0.eE.f2.bn1(6(6$a1$0$0$0.z\
J.gj1$E$0$0$0.eE.f2.bn1(6(6#C$a1$0$0$0.zJ.yd1$E$0$0$0.eE.f2.bn1(6(6!Zl1!ao1!vi1(8/
tendsto_sub_comap_self 1 cE$XW5#D#A#9#8(4/
tendsto_subtype_rng 1 b6$flB#6.a2#8#3.l1#4.e3(7/
tendsto_zero_iff_norm_tendsto_zero 1 o7$i3.f4.l4!g7(3/
three_add_one_eq_four 4 g8$kb2#1#0.o1.o1(4/P$kb2#1#0.h7.o1(4/N$kb2#1#0.m8.o1(4/X1!y9/
toArithmeticFunction_congr 3 Z7#0/0$a5,a6E#3#1!Z7(4/4$po1#5$F$1.k4.I(3$yI.k4.I(2.k2#2.k4(1$Yc1$1.\
k4(2(6/
toMatrix_distrib_mul_action_toLinearMap 1 Wc1!vb1/
toUnits._proof_1 1 W2$j1$nc1#0(1$ewC$uC#1(1$cc1#1#0(2(2^^/
totallyBounded_iff_ultrafilter 1 c4!~3/
traceForm_nondegenerate 6 wC$bpA#9#8#1.lA.c9#5.uA.XB(8/vl1$XtB#B#3.kG.yG.bH(5/uB$WY7#9#8.md2.fe2.\
dd2(5/j1$~X7#9#1.md2.tf2.ye2(5/H$je2#9#7(2/J$_s6#A#8(2/
trace_eq_sum_embeddings 1 ~t3&Xk6#J#I.Yg3.zZ3.xX3.fb3!_h3!_t3!Zs3(9/
true_implies 1 I$fb4.F(1/
tsub_eq_zero_iff_le 2 n4$Wi2#7._1#5.n2!l4(5/l2$i5.Y3.d5._2!w5!W7(5/
tsub_le_iff_left 1 u4$i5.l1.b2.W2!t3!t4(5/
tsub_le_self 1 l3$tn3#7.o2.t1#4#1#0(6/
tsub_le_tsub_iff_right 1 s4$pwC#A.g2.e3#5#4#3#1.u2(8/
tsub_le_tsub_left 3 q4$ZrB#9#4#3.j2.p1!m4#1.W2(8/E!X5/1$Y1.X2.o2!d3!a5(4/
tsub_left_inj 1 i8$kg1.i3.p3.l3.s3$Wi6#B#A#9#8#7#6#5#4#3#2#0(B$Wi6#B#A#9#8#7#6#5#3#4#2#1(B(6/
tsub_pos_iff_lt 1 z6!s6/
tsub_pos_iff_not_le 3 l6$XH._4.Z3!e6(3/0!l6/0$i5.w2.g3.a3!r4!m6(5/
tsub_right_comm 1 j4!c4/
tsub_tsub 6 q6$_c6#7.b2#5#4#3#2.i4(7/1$Y1.k2.n3!z3!r6(4/0$Y1.f2.k2!f3!s6(4/n2$_c6#7.b2#5#4#3.i1#0\
(7/0$x1.~7.b8!j8!f9(4/1$Y1.w6._6!f7!h9(4/
tsum_bot 2 _A$vb2.k8.p5!i4#6.z7.W8(6/bC$zb2.mH.rH$Y1.mH.lH$cJ.xC.lH!tM(3#0(4#8.cF.ZF(6/
tsum_eq_finsum 3 p9$r3$WwA#7#6#5#4#3#2(6$gh6#7#6#5#4#3#2!o9#0(8(2/0$gh6#7#6#5#4.k1#2!o9#0(8/p4!~D/
tsum_eq_single 1 l6!e6/
tsum_eq_sum' 1 j5!c5/
tsum_eq_zero_of_not_summable 1 Y7!v6/
tsum_extend_zero 2 y9$Xx7#5#8#9#4#3#2.z3#0(8/D!XA/
tsum_fintype 1 s5$~h1.q1.q1,v3H^$qF.p1!h4(2(3/
tsum_iSup_decode₂ 8 wL!mL/z1$Wx7#9$1#D.dE$ja7#9#8(2.rH.eI#1(8/W6!uT/h1$Y1.~T.nU$XH._T.mU!WV(3#1(4\
/0!bV/B!gV/b1$iYC#9#6.dA.gA$kA.dA!cW1(2(5/J!aX1/
tsum_ite_eq 2 d6!_5/d1!d7/
tsum_nonneg 1 y6$swC#A#B#8#5#9#0#3(7/
tsum_of_norm_bounded 2 xA&wH$ml2#A$hh3#A#9(2.mA(3.pA!wA.uA(4/5&o8.Y5#3!v7!WB(4/
tsum_zero 1 ZH!yG/
two_add_one_eq_three 3 u6$kb2#1#0.i1.i1(4/N$kb2#1#0.z5.i1(4/X1!m7/
two_add_two_eq_four 4 y4$bM#1.M.d4.p2.d4.p2!v4!v4(8/3$bM#1.M.s1.r2.s1.r2!z4!z4(8/v1$bM#1.M.s1.r2.\
d4.p2!z4!v4(8/6$bM#1.M.p5.s2.d4.p2!_6!v4(8/
two_inv_lt_one 1 b5$yd6#4.j4$zi1#4#4#4.p3.j4.d3(6.e3.p4!a5!y4(7/
two_mul 1 o4$oy3#2.K.u2.u2#0(5/
two_mul_le_add_sq 3 YA$vn2#8.k4#1#1#0(5/K$aw1#8.c6.~6.W8.Y7.Z8!pA!sA(8/e3$aw1#8.c6.mB.hC.pB.hC!tD\
!~D(8/
uniformContinuousOn_inv₀ 11 k7!j7/uL$tN$0$iI$e1#4!qS$oH#2.gQ(8/p6$ou2#F#E.qY1.vR(4/J$ou2#F#E.tR.d\
W1(4/K&zy6.tY1.zU$W9#F.pU.tR(3.sU.rY1.eW1!Zb1!ya1!la1(9/I&yy6.vU.vW1.sU.zU!pb1(5/Y8&_y6.ac1#B#9.y\
T.sU#0$Y1$V$0$l2$0.jS(2$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.ve1(2(2(2(2(2(3$G$0$t4$0$l5$0$m5$0$d6$0.v\
e1(2(2(2(2#9(3(4$V$0$l2$0.jS(2$m1$0%0$i2$0$u2$0$p6$0$y5$0$o6$0.ve1(2(2(2(2(2(3#9(4$p5$0.ve1$e1.if\
1#9(5#7(4!hj1!aj1(9/K&jS$G$0$t4$0$l5$0$m5$0$d6$0.ve1(2(2(2(2.yU(3.yU$zK$0.ve1.yU(3.kk1(4/I&~y6#B#\
9.yT#A#7$_5$0.ve1#9$mA$0$v4#9.v3#7(5(4(6/iG&Wz6#9.yT#B$_5$0.ve1#9!ly1(4(4/0&xy6.wR.vX1.zY1.rY1$W9\
#F.pU.vR(3$G$0$t4$0$l5$0$m5$0$d6$0.ve1(2(2(2(2.rU(3.vU.zU.vW1$G$0$t4$0$l5$0$m5$0$d6$0.ve1(2(2(2(2\
#9(3#B#9!WY1!xZ1!tb1!mZ1!ab1!bl1!l~1(J/
uniformContinuous_dist 2 r8&W8#1#0(2/n7&sk8.jA#4.g7.yA.~A#0!fB!hC!bC(9/
uniformContinuous_of_tendsto_zero 3 j8$cbB#D#C#8#4#A.h7#3#2._5.u5(A/fB$Y1.yE.aH!sH!sJ(4/2$k2.s8.x\
9!lA!vJ(4/
uniformContinuous_sInf_rng 2 y8$mkB.t1.x1.w3.i2.m2.d7(6/l1!bA/
uniformity_eq_uniformity_interior 2 jK$ph3.a7#6#3.yB#1!iK(6/u3$k2.kN.vN!WO#0(4/
uniformity_prod_eq_prod 1 c8!~7/
union_support_maximal_linearIndependent_eq_range_basis 15 ZG!YG/mM$mk6.bI#E.v7.XJ,kTF$st7#9#F,uOF\
(3$mX4.bI#F#F#D#D.iH.iH!mH!mH#E.v7#C.wH#A.aI.XJ!nc1(H(7/g5$yi2.v7#9.~G.ZH.YL.eS!yh1#2(8/r5!in1/rC\
$yi2.qu1#E.uu1.yu1.yx1.nz1!e_1#7(8/z9!ee2/hK$vh4.ro2#N.in2.Xq2.pv2.jp2$mX4.ro2#O#O#M#M.yn2.yn2!Wo\
2!Wo2#N.in2#L.go2#J.qo2.jp2!ly2(H.sp2.fs2._t2(A/r4$yi2.in2#I.ln2.pn2.Wu2.Yw2!eX3#B(8/w1$aw1#O.tX3\
.ZY3.qr2.cY3.jY3!XZ3!bZ3(8/V$vh4.ro2#N.in2.Xq2.pv2.jp2$mX4.ro2#O#O#M#M.yn2.yn2!Wo2!Wo2#N.in2#L.go\
2#J.qo2.jp2!ly2(H.sp2.du2.gu2(A/i1$yi2.in2#I.ln2.pn2.iu2.qZ3!mb3#B(8/N$aw1#O.tX3.sb3.bu2.vb3.jY3!\
dc3!gc3(8/fU$yi2.aj3#L.ej3.ij3.jx3.rz3!oa4#1(8/s1#0/l2$yi2.aj3#L.ej3.ij3.ux3.zc4!ve4#1(8/
uniqueAdd_of_twoUniqueAdd 4 qC$vs4#7#5#2(3/I$vs4#7#4#1(3/h2$x1$Z2.zE.gF(2.yD$rt1.zE.vD.gF.xD!aF!k\
F(6$x1$R$Q.yE.fF(2(1$Z2.zE.gF(2$mn3.yE.fF(2#0(4(4/bI$x1.cX1.fX1!rX1#9(4/
uniqueDiffOn_Ici 2 l1$jM/l5$vF/
uniqueDiffOn_Iic 2 l1$jM/l5$vF/
uniqueDiffWithinAt_Iio 4 l1$jM/n2$Yn2$0.u3$rA.s1.X9(5/Z5$vF/O$Y1._6$fh7$0$yf6$0.G#0.v1(4(2$bkC$0.\
G#0.v1(4$YoC$0.G$4$mR!b9!j6#0(7(4/
uniqueDiffWithinAt_Ioi 4 l1$jM/n2$Yn2$0.u3$rA.s1.w8(5/y4$vF/O$py4$0.G$4$mR#0.v1$ac6$0$4!_8#0(4$sq\
5$0.s1#0!j6(4(8/
uniqueDiffWithinAt_univ 1 z7!y7/
unitInterval.one_minus_nonneg 1 a3&gh1.q1!Z3(2/
unitOfInvertible._proof_1 1 X3!u2/
unitOfInvertible._proof_2 1 X3!u2/
upperBounds_mono_mem 1 _1$j1$rN#0(1$I#1(1#2#3$b3#4$_3#4#3(2#1#0(4$H#5$I#5(1$q1#5(1$XxC#5$_3#5#4(2\
#3(3#2(5$dhC$vA#6(1$oX1#6#5(2#4#3#2#1#0(7^^^^^^^/
vadd_eq_add 1 R$do3$ej6#0(1#1#2$~sC$nz8#3(1$vz8#3#2(2#1#0(4^^^^/
vadd_neg_vadd 1 b6!_5/
vadd_right_cancel 1 x5!q5/
vadd_sphere_zero 1 _5!r5/
vadd_vadd 1 h2$j1$pT$af1#1(1$fj6#2#1#0(3#3#4#4$jtC$vL#6(1#5$pf1#6#4(2$wz8#6#5#4#3(4#2#1#0(7^^^^^^\
^/
vadd_vsub_vadd_cancel_right 1 _7$Y1.s2$K#6.o2#2(3$Yh6#6#4#1.o2#2(5$YxC#6#5#4#3#2#0(6(4/
vsub_add_vsub_cancel 1 n7$sB#5.W3#2!g7(4/
vsub_self 1 W6!v5/
vsub_vadd_eq_vsub_sub 2 q4!p4/o7$knC#6.i1#0(3/
wellFoundedGT_iff_monotone_chain_condition 1 g8$Xa3._1.f2$pf8#5#4.x1.z1!q7(5(3/
wellFoundedGT_iff_monotone_chain_condition' 2 kL$Y1.fF.kG!~G!jL(4/0!kL/
wellQuasiOrderedLE_iff 1 XS#1!~R(1/
wellQuasiOrderedLE_iff_wellFoundedLT 1 ~4!_4/
wittPolynomial_zmod_self 13 dL$l~5.i1.k2#1.g1(4/n8$Zm1.a3.p1.p1.sB.sB.y3,dg1E(7/jC$Wb2.Z6.e6.e6.d\
6.YI.uU.YI.uU(8/1$pa2.wU.e6.e6.cV.XG.XG!dg1(7/g5$idB#3.tW1(2/e5$x6.e6$q2.YG.Z6.mG.rG.xh1.jW1(6.kW\
1$Yn5.Z6.e6.yF.XG.xh1.vG$dW9.Z6$1.d6(3.jW1(8(4/g7$c6.rx1.tx1$bt1.X6#1(2#0(4/T$ey3#2#1!fy1(3/2&Xn3\
#3#2.kW1.zh1.qW1.nk1!zq1!ez1(8/2&Wn3#3#2.kW1.qW1.zh1.bj1.qg1.gX1!gz1.ek1!ti1(B/2&~m3#3#2.xW1.gX1.\
iX1.kW1.qW1!Yd1!kz1(9/C&_m3#1#0.f9.WQ.YB.zL.sD!zT!oz1!yN(A/3&zm3#1#0.v1._8.YB.~C.sD.b4.f9!aA!yI!i\
A!_z1(D/
wittStructureInt.congr_simp 1 n3#8/
wittStructureInt_prop 3 zV$Zo4.bL.c9.hA.lL.eU.WN.lT.fF!oV!yV(A/x4$lr1.pN.vB.sN._N.xX1.cP!sa1.bQ(8\
/4&zo5#4$hr2.bL.c9.eL.lL$eW9$1.x3$h1$qE.eV(5.fF(6$wx1$mr6$h1$sc1#4$h1.rC(3.nD.rC$wi4$h1.~H.yC.aI(\
4.eE$si4$h1$h1.~H.rC.yC.cD.aI(7.pE(8$sc1#4$h1.rC(3$sc1#4$h1.rC(3,nDH^$pr6$h1$sc1#4$h1.rC(3.nD.rC$\
wi4$h1.~H.yC.aI(4.eE$si4$h1$h1.~H.rC.yC.cD.aI(7.pE(8$uZ5#4.x3$h1.rC#4$hr2,qEH,~DH,vEH,XFH$xZ5$1,x\
3H$h1,rCH$Xl5#5$1#0(3(5,fFH(6^(5.dV(6.sH.mT.rK.eX1#0!yT!qX1!zV!va1(C/
wittStructureRat_rec 4 qL$di1$h1.lK$jh1$h1$hf2$h1$od5$h1$Ym5(2(2$gd5$h1$qu2$h1$Ym5(2(2(3(3/x4&jh1\
#3.mI.g1!XP(4/1&ih1#3.g1$hr2.z2$h1.b3.h3.m3._G(6.r4.u4!nQ!gI(7/c8&hh1#3.r4.g1.WS.WB.hE!uY1!oQ(8/
wittStructureRat_rec_aux 8 t2,sQE/ne1&t~5#5.td1.rW1.eX1.xd1.wX1#0!bh1!od1(9/d5$Wo5.cN.L.sA.j3.jX1\
.mN,lX2E(7/t7$cM$h1.L$gG.a7.y3.kc1#1(7/b9$tY4$h1.L.cE.K.a7.bA.eP.lP(8/1$eX4.mP.L.cE.WQ.j3.jz1!lX2\
(7/~2$waA$h1.iL$gG.iU.yT._T#1(7/G&s~5#5.gk1.fK.rW1.ci1.wQ.zI.yM!fn1!rm1!fh1!~a2(C/
wittStructureRat_vars 17 _n1$tr6$h1.bg1.cd1$qE.ng1.of1.ug1.tf1.Xj1#3#2(B/h1$ooA$h1.cd1$qE.of1.tf1\
#9.Wk1.Yk1#1#0(A/qF$Wo5.na1.rK.iV.lx1,xh2E.Xb1,ni2E(7/H$roA$h1.lZ1$qE.xb1.Wc1(5/~8$tY4$h1.rK.me1.\
qF.bL.nL.th1._h1(8/1$eX4.~h1.rK.me1.li1.lx1.xh2!ni2(7/s8&cY8#7#B#1#5!ar2(5/2$yn7#F$1.ln2.pn2#3#1!\
aq2!hr2(8/0!jr2/2$Xs5$h1.zg1$qE.nk1.sk1.sn2.vn2!lr2.qa2(9/0$ii3$h1.zg1$qE.nk1.sk1#A.wk2.Xj2!rm2!n\
r2(A/9$ii3$h1.lZ1$qE.xb1.Wc1#8.pq1.cu1#0!xr2(A/l3$Xs5$h1.lZ1$qE.xb1.Wc1#8.fu2!gv2.ku2(9/0$ii3$h1.\
lZ1$qE.xb1.Wc1#8.st2.lu2!nu2!iv2(A/5$ii3$h1.gE$qE.sE.yE#5.wH.cQ!YS!ov2(A/F$x1.a6.c3!r6!Yw2(4/0$x1\
.c3.r2!W4!Zw2(4/
xInTermsOfW.eq_1 1 ZG!_F/
xInTermsOfW.eq_def 2 aP&uc5#3#2$1.yC$n5,oCH,oCH,oCH.lD$y4,oCH,oCH,oCH.ZE$fc3,gCH$1,nCH#0(4$vu1$v6\
#0(1,oCH.jE$w9$v6#0(1$kS#0(1(2$v6#0(1$n5,oCI,oCI,oCI,lDH$ti2,rIH,gCI,uIH,zIH,XJH$r8,gCI$1,gCI,kJH\
,YKH$y6#1#0(2(6(6$r8,oCI$1,oCI.lH$Zo3,XKH,gCI,mCI,fKH$y6#1#0(2(5$a1$1$1$1,r8I,XKH$d1$1$1$1,~8I#1$\
y6#1#0(2(6(6(6(6^(5(6$ti2.rI,gCH.uI.zI.XJ$r8,gCH$1,gCH.kJ.gK#0(6(6(6=$1.yC$n5,oCH,oCH,oCH.lD$y4,o\
CH,oCH,oCH.ZE$fc3,gCH$1,nCH#0(4$vu1$v6#0(1,oCH.jE$w9$v6#0(1$kS#0(1(2$v6#0(1$n5,oCI,oCI,oCI,lDH$ti\
2,rIH,gCI,uIH,zIH,XJH$r8,gCI$1,gCI,kJH,YKH$y6#1#0(2(6(6$r8,oCI$1,oCI.lH$Zo3,XKH,gCI,mCI,fKH$y6#1#\
0(2(5$a1$1$1$1,r8I,XKH$d1$1$1$1,~8I#1$y6#1#0(2(6(6(6(6^(5(6$ti2.rI,gCH.uI.zI.XJ$r8,gCH$1,gCH.kJ.r\
L#0(6(6(6=$1#0$zg4,oCH$n5,oCH,oCH,oCH.lD$y4,oCH,oCH,oCH.ZE$fc3,gCH$1,nCH$dQ$1#0(2(4$vu1$v6$dQ$1#0\
(2(1,oCH.jE$w9$v6$dQ$1#0(2(1$kS$dQ$1#0(2(1(2$v6$dQ$1#0(2(1$n5,oCI,oCI,oCI,lDH$ti2,rIH,gCI,uIH,zIH\
,XJH$r8,gCI$1,gCI,kJH,YKH$y6$dQ$1#1(2#0(2(6(6$r8,oCI$1,oCI.lH$Zo3,XKH,gCI,mCI,fKH$y6$dQ$1#1(2#0(2\
(5$a1$1$1$1,r8I,XKH$d1$1$1$1,~8I$dQ$1#1(2$y6$dQ$1#1(2#0(2(6(6(6(6^(5(6$ti2.rI,gCH.uI.zI.XJ$r8,gCH\
$1,gCH.kJ.rL#0(6(6(6(2=!iO!ZP(7/hK&gx1#3#2$1#0$n5,p1H,p1H,p1H,pf1H$y4,p1H,p1H,p1H,dg1H$fc3#4$1,o1\
H#0(4$vu1$v6#0(1,p1H,ng1H$w9$v6#0(1$kS#0(1(2$v6#0(1$n5,p1I,p1I,p1I,pf1I$b4,yh1I#5,~h1I,ai1I,ei1I$\
r8#5$1#5,ri1I,ej1I$y6#1#0(2(6(6$r8,p1I$1,p1I,dh1H$Zo3#6#5#4#3$y6#1#0(2(5$a1$1$1$1,r8I#6$d1$1$1$1,\
~8I#1$y6#1#0(2(6(6(6(6^(5(6$b4,yh1H#4,~h1H,ai1H,ei1H$r8#4$1#4,ri1H,gj1H#0(6(6(6=(3/
xInTermsOfW_aux 2 qR&~o5#3#2.dO.Z6.wA!bQ(6/5&_o5#3#2.Z6.iA$b4.j3#3.q3.w3.~3.lI(6.w2.mB.W5!tR!pG!c\
K(B/
xInTermsOfW_zero 1 cP&Xz6#2#1.jJ.d2!dM(5/
zero_div 1 o4!h4/
zero_eq_mul 1 b3$i3.j1.r1!z2(3/
zero_min 2 h3!f3/9!i3/
zero_pow 1 l5!e5/
zero_zpow 3 i6!b6/X4.v8$j8,f5H&i~1#2#0(2(2^/G!sA/
zpow_add 1 uJ$YA$Wv1#0(1#1$2$2$fsB$dN#4(1$vt1#4#3(2#2#1#0(5^^^^^/
zpow_add' 4 x6&sF#3#2#0(3/dF$q6.rL$qF.qL.~O(2(2/Y1$q6.wG$Zc2.sG.vG#2(3(2/w1$sB#9.pJ.jG$_w1#9.gG.m\
J!eO.oJ(5(4/
zpow_add_one 1 pJ$YA$Wv1#0(1#1$2$wrB$dN#3(1$vt1#3#2(2#1#0(4^^^^/
zpow_add_one₀ 3 c9$ji6#5.n1#3(3/h3#2/aF$sB#5$YY1#5#5#5.x2$YY1#5#5#5.x2.kK.xP(6#3(6.kK$kcC#5#4#3#2\
.kK(5(4/
zpow_add₀ 1 n7$ji6#5.e3#3(3/
zpow_eq_one_iff_modEq 1 e5$Y1.s2$r1.r2.r1(2$pH.r1.r2(2!X5(4/
zpow_le_one_of_nonpos₀ 1 ~6$Xh4#8.q4#4(3/
zpow_lt_one_iff_right₀ 2 k7$rxC#9#8#7#6#5#4#1#0#2(9/p1$Xh4#7.o3#3(3/
zpow_mul 1 eR$j1$Zd2#0(1#1$2$2$bmC$uC#4(1$rc2#4#3(2#2#1#0(5^^^^^/
zpow_neg 1 Z5$ii6#4.O#2(3/
zpow_neg_one 1 Y3$j1$mr1#0(1#1$yf4$uC#2(1$cr1#2#1(2#0(3^^^/
zpow_nonneg 1 rA$Y1.v8.h9!~9!qA(4/
zpow_one 1 o3$j1$mr1#0(1#1$Zg4$uC#2(1$cr1#2#1(2#0(3^^^/
zpow_pos 1 nA$Y1.r8.d9!x9!mA(4/
zpow_right_strictAnti₀ 1 u8$~m3#8.e5.z5.j4.r4!v7!t8(7/
zpow_sub 1 r7$YA$Wv1#0(1#1$2$2$wuC$dN#4(1$vt1#4#3(2#2#1#0(5^^^^^/
zpow_sub_one 1 x7$YA$Wv1#0(1#1$2$muC$dN#3(1$vt1#3#2(2#1#0(4^^^^/
zpow_sub_one₀ 1 w8$sB#4$YY1#4#4#4.b3.e3.~6(6.q2$Wf6#4#3#2#1.q2(5(4/
zsmul_add 1 tF$j1$xt5#0(1#1#2$2$amC$vL#4(1$XZ5#4#3(2#2#1#0(5^^^^^/
zsmul_add_comm 1 w5!p5/
zsmul_eq_mul 2 yH$_c5#4.v1.wF._F#2(5/W1$unC#4.eF.lA#2(4/
zsmul_left_strictMono 1 r6$vm1#6.i2(2/
zsmul_one 1 ~A$nn1#4.m1#1(3/"

end ShortFLT.Calc
