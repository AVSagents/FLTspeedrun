/-! Part 1 of the text that `OAI.Calc` reads. -/

namespace ShortFLT.Calc

def part1 : String := "\
Real
Nat
Int
Complex
Real.linearOrder
ShortFLT.Arith.field 0
Real.instIsStrictOrderedRing
Real.instField
Prod u_2 u_1
Finset u_1
Ring.toSemiring u_1
Subtype.val 0+
Nat.Prime
OAI.NumberTheory.Transcendence.Tensor.Plane
HMul.hMul 0 0 0
Eq 0+
Inv.inv 0
Membership.mem u_1 u_1
Set u_1
Polynomial u_1
Eq u_1+
OAI.NumberTheory.Beal.Jets.instFactPrimeValNat_oAI
HAdd.hAdd 0 0 0
Lex u_2,u_1^
NormedAddCommGroup.toAddCommGroup u_1
Real.instInv
And
Not
*0
Finset.instSetLike u_1
ShortFLT.Arith.nat
LT.lt 0
AddGroup.toSubNegMonoid u_1
Nat.cast 0
Iff.mpr
AddCommGroup.toAddGroup u_1
HPow.hPow 0 0 0
SetLike.instMembership u_1 u_1
SubNegMonoid.toAddMonoid u_1
HSub.hSub 0 0 0
Real.partialOrder
PadicAlgCl
Real.semiring
Rat
Eq u_2+
*u_1+
HMod.hMod 0 0 0
ShortFLT.Arith.int
OfNat.ofNat 0
OAI.NumberTheory.Beal.Calibration.State.κ
AddMonoid.toAddZeroClass u_1
NormedAddCommGroup.toSeminormedAddCommGroup u_1
Set.instMembership u_1
Iff
AddCommGroup.toAddCommMonoid u_1
Complex.ofReal
instNatCastInt
Equiv u_2,u_1^+ u_2,u_1^+
Finset.sum 0 0
Iff.mp
Bool
Complex.I
CommSemiring.toSemiring 0
LE.le 0
CommRing.toRing u_1
Multiset u_1
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Recut.Capsule u_2 u_1
Or
OAI.NumberTheory.Transcendence.Arith.instFactPrimeValNat_oAI
Field.toSemifield 0
NumberField.RingOfIntegers 0
ENNReal
OfNat.ofNat u_2
Zero.toOfNat0 u_2
ShortFLT.Arith.cfield 0
PadicComplex
Zero.toOfNat0 0
Finset u_2
Eq.mpr 0
Preorder.toLT 0
Complex.im
OAI.NumberTheory.Beal.ScaledModel.B
Complex.re
Real.instNatCast
DFunLike.coe 0+ 0+ 0+
PartialOrder.toPreorder u_1
Field.toDivisionRing 0
HDiv.hDiv 0 0 0
MulZeroClass.toZero 0
Semifield.toCommSemiring 0
Neg.neg 0
Real.instAddCommMonoid
AddZeroClass.toAddZero u_1
Padic
instFieldPadic
*0+
DistribLattice.toLattice u_1
ShortFLT.Arith.ring 0
OfNat.ofNat u_1
AlgebraicClosure.instField 0
DivisionRing.toRing 0
LE.le u_1
Field.toCommRing 0
HAdd.hAdd u_1 u_1 u_1
CommSemiring.toSemiring u_1
Semiring.toNonAssocSemiring u_1
NNReal
instHAdd u_1
iff_of_eq
Insert.insert u_1 u_1
Set u_2
CommMonoid.toMonoid u_1
HSMul.hSMul 0 u_1 u_1
Membership.mem u_2 u_2
AddZero.toZero u_1
Complex.instCharZero
Complex.instField
eq_true
OAI.NumberTheory.Beal.LocalModel.ι
instHSMul 0 u_1
Zero.toOfNat0 u_1
NormedSpace.toModule 0 u_1
Module.toDistribMulAction 0 u_1
DistribMulAction.toDistribSMul 0 u_1
DistribSMul.toSMulZeroClass 0 u_1
SMulZeroClass.toSMul 0 u_1
Preorder.toLE u_1
Field 0
PartialOrder.toPreorder 0
DFunLike.coe u_2,u_1^+ u_2,u_1^+ u_2,u_1^+
Equiv.instEquivLike u_2,u_1^+ u_2,u_1^+
EquivLike.toFunLike u_2,u_1^+ u_2,u_1^+ u_2,u_1^+
ofLex u_2,u_1^
DFunLike.coe u_1+ u_1+ u_1+
OAI.NumberTheory.Beal.Packet.leaf
OAI.NumberTheory.Beal.ScaledModel.I
Equiv.Perm u_1+
AddZeroClass.toAddZero u_2
NormedSpace.complexToReal u_1
intervalIntegral u_1
OAI.NumberTheory.Beal.Cone.PriceModel.K
AddZero.toZero u_2
Finset.instInsert u_1
Real.log
Monoid.toNPow u_1
NPow.toPow u_1
instLTNat
eq_true_intro
*u_2+
instHMul 0
Classical.propDecidable
InvOneClass.toInv 0
NNReal.instLinearOrderedCommGroupWithZero
Real.instPreorder
PadicAlgCl.valued
WithBot u_1
HSub.hSub u_1 u_1 u_1
Lattice.toSemilatticeInf u_1
Prod.fst u_2 u_1
OAI.NumberTheory.Transcendence.Arith.FinPlace.resPrime 0
Real.instAddGroup
instDistribLatticeOfLinearOrder u_1
True
instHSub u_1
id 0
OAI.NumberTheory.Transcendence.Arith.Place.base u_1
Rat.instField
SemilatticeInf.toPartialOrder u_1
LT.lt u_1
Multiset.instMembership u_1
Nat.instLinearOrder
Field.toSemifield u_1
Iff.trans
NumberField.RingOfIntegers u_1
Finset u_1,u_2^
DivInvOneMonoid.toInvOneClass 0
DivisionMonoid.toDivInvOneMonoid 0
HMul.hMul u_1 u_1 u_1
WithTop u_1
inv_pos 0
Rat.linearOrder
Rat.instIsStrictOrderedRing
False
Membership.mem 0 0
ite 0+
Real.instIsOrderedRing
congrArg 0+ 0+
AddMonoid.toAddZeroClass u_2
MonoidWithZero.toMulZeroOneClass 0
Polynomial.degree u_1
mul_inv_cancel₀ 0
Polynomial.semiring u_1
Semiring.toNonAssocSemiring 0
WithLp.instAddCommGroup 0
abs 0
LinearOrder.toPartialOrder 0
MulZeroClass.toZero u_1
AddCommMonoid.toAddMonoid u_2
Eq.mp 0
GroupWithZero.toDivisionMonoid 0
AddCommMonoid.toAddCommSemigroup u_1
instHDiv 0
AddCommMagma.toAdd u_1
AddCommSemigroup.toAddCommMagma u_1
SubNegMonoid.toSub u_1
DFunLike.coe u_1+,u_2+^ u_1+ u_2+
Or.elim
instLENat
OAI.NumberTheory.Transcendence.Arith.closureAt.match_1 0++
Semifield.toCommSemiring u_1
GroupWithZero.toMonoidWithZero 0
MulZeroOneClass.toMulZeroClass 0
eq_false
Nat.instDiv
Finset.instSetLike u_2
DFunLike.coe u_2+,u_1+^ u_2+ u_1+
ShortFLT.Arith.ring u_1
Fin
OAI.NumberTheory.Beal.Leaf.α
Eq.symm 0+
Fin.val
Real.normedField
Eq.refl 0+
Real.commRing
Real.normedAddCommGroup
SetLike.instMembership u_2 u_2
And.intro
EquivLike.toFunLike u_1+ u_1+ u_1+
instHMul u_1
Equiv.instEquivLike u_1+ u_1+
HSMul.hSMul 0 0 0
Real.instMonoid
WithTop.some u_1
Bool.true
CommRing.toNonUnitalCommRing 0
Eq.symm u_1+
Ne 0+
WithBot.some u_1
Classical.decEq u_1+
Exists u_1+
NonUnitalCommRing.toNonUnitalNonAssocCommRing 0
NonUnitalNonAssocCommRing.toNonUnitalNonAssocRing 0
Complex.instSemiring
CommRing.toCommSemiring u_1
Distrib.toMul 0
Perfection u_1
Unit
Complex.instNormedField
Sigma.fst u_2 u_3
Prod 0 0
Sigma.fst u_2 u_1
CommRing.toNonAssocCommRing 0
NonAssocCommRing.toNonAssocRing 0
Finsupp u_1 u_2
NumberField.instCommRingRingOfIntegers 0
Semiring.toModule u_1
Prod.snd u_2 u_1
Pi.finite 0+ 0+
Singleton.singleton u_1 u_1
SubNegZeroMonoid.toNegZeroClass 0
SubtractionMonoid.toSubNegZeroMonoid 0
Finsupp.instFunLike u_1 u_2
CommRing.toCommSemiring 0
Eq.trans 0+
Nat.instAddCommMonoid
Max.max 0
NormedField.toField 0
Real.pi
CommRing u_1
Nat.lt_irrefl
ite u_1+
Preorder.toLT u_1
Fintype.decidablePiFintype 0 0
Int.cast 0
Ne u_1+
instHAdd 0
instOfNatNat
HPow.hPow u_1 0 u_1
Norm.norm 0
Real.lattice
Semiring.toAddCommMonoid u_1
WithLp.instDecidableEq 0
Finset.card u_1
of_eq_true
CompleteAtomicBooleanAlgebra.toCompleteBooleanAlgebra u_1
List u_1
Set.instCompleteAtomicBooleanAlgebra u_1
Option u_1
Norm.norm u_1
Field u_1
instHSMul 0 0
Finset.filter u_1
Prod.snd 0 0
Function.Embedding u_2+ u_1+
Int.toNat
CompleteBooleanAlgebra.toCompleteLattice u_1
SetLike.instMembership 0 0
Eq u_3+
Function.instFunLikeEmbedding u_2+ u_1+
CommMonoidWithZero.toMonoidWithZero u_1
instMulZeroClassOfSemiring u_1
Set.instMembership u_2
EmptyCollection.emptyCollection u_1
ChainCompletePartialOrder.instOfCompleteLattice u_1
ChainCompletePartialOrder.toPartialOrder u_1
OAI.NumberTheory.Beal.LocalModel.U
OAI.NumberTheory.Beal.ScaledModel.u
OAI.NumberTheory.Beal.tensor 0 0
AddCommGroup.toDivisionAddCommMonoid 0
SubtractionCommMonoid.toSubtractionMonoid 0
HasQuotient.Quotient u_1 u_1
Lattice.toSemilatticeSup 0
Ring.toAddGroupWithOne 0
Eq u_1
Finset.univ 0
Finite.of_fintype 0
Submodule u_1 u_1
DivisionSemiring.toGroupWithZero 0
Nat.Primes
Real.instRCLike
Real.measurableSpace
LinearOrder u_1
*u_3+
instHPow u_1 0
Finset.instSingleton u_1
Ideal.instHasQuotient u_1
Nat.cast_nonneg 0
MulOneClass.toMulOne u_1
PadicComplex.normedField
Equiv u_1 u_3
NNRat
Nat.instMonoid
Finsupp.support u_1 u_2
Real.exp
of_eq_false
AddGroupWithOne.toAddMonoidWithOne 0
LT.lt.ne' 0
NonUnitalNonAssocRing.toNonUnitalNonAssocSemiring 0
NonUnitalNonAssocSemiring.toDistrib 0
Semifield.toDivisionSemiring 0
Int.instLEInt
Real.instMul
IntermediateField.botEquiv._proof_1 0
MeasureTheory.setToFun._proof_3 0
One.toOfNat1 0
OrderDual u_1
Valued.toUniformSpace 0 0
Eq.refl u_1+
IsStrictOrderedRing u_1
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.CutDeck.Exhibit.I
Subring 0
Finset 0
Int.instLinearOrder
Monoid.toMulOneClass u_1
Polynomial.instZero u_1
OAI.NumberTheory.Beal.Leaf.fin
ShortFLT.Arith.field u_1
NumberField 0
Iff.intro
Int.instSemiring
OAI.NumberTheory.Beal.Calibration.Letter
Real.instNontrivial
RingHom.map_mul 0 0
instAddNat
Nat.div_add_mod
NegZeroClass.toNeg 0
Polynomial.instMul u_1
Prod.mk 0 0
NontriviallyNormedField.toNormedField u_3
Prod.fst 0 0
SetLike.coe u_1 u_1
Prod u_1 u_2
Semiring.toMonoid u_1
ite_cond_congr 0+
Eq.symm u_2+
Subtype 0+
Finset.erase u_1
Inter.inter u_1
Real.instNeg
Subtype.val u_1+
Complex.instInv
ConditionallyCompleteLattice.toConditionallyCompletePartialOrder u_1
DFunLike.coe u_2+,u_3+^ u_2+ u_3+
Multiset.ofList u_1
DFunLike.coe u_1+,u_3+^ u_1+ u_3+
Int.instAddCommMonoid
List.isSetoid u_1
*u+
MulOneClass.toMulOne 0
Exists 0+
NormedAddCommGroup.toNorm u_1
OAI.NumberTheory.Transcendence.Arith.Place u_1
Prod.snd u_1 u_1
ConditionallyCompletePartialOrder.toConditionallyCompletePartialOrderSup u_1
Exists u_2+
Int.lt_irrefl
OAI.NumberTheory.Beal.Gauss.System.Ω
OAI.NumberTheory.Beal.Gauss.Zoom.b
Polynomial.natDegree u_1
Function.Embedding u_2+ u_3+
Subtype.val u_2+,u_1+^
Function.instFunLikeEmbedding u_2+ u_3+
Polynomial.X u_1
AbsoluteValue 0 0
AbsoluteValue.funLike 0 0
Eq u_2
Nat.instMulZeroClass
NormedField.toField u_1
Additive u_1
Rat.cast 0
Option.some u_1
RCLike.toPosMulReflectLT 0
Union.union u_1
Valued.toIsUniformAddGroup 0 0
instHPow 0 0
NumberField.instCommRingRingOfIntegers u_1
SemilatticeSup.instIsDirectedOrder 0
Lattice.toSemilatticeSup u_1
Nat.instLattice
dite u_1+
Bool.false
Bool.instFinite
OfNat.ofNat u_3
Set.ofPred u_1
AddGroup.toSubNegMonoid 0
NatCast.natCast 0
Set.instLE u_1
Valued.isTopologicalDivisionRing 0 0
Zero.toOfNat0 u_3
Set.image u_2 u_1
Monoid.toNPow 0
MonoidWithZero.toMonoid u_1
NPow.toPow 0
NumberField.to_charZero 0
Quotient.mk u_1+
Set.image u_1 u_2
MonoidWithZero.toMulZeroOneClass u_1
MulZeroOneClass.toMulZeroClass u_1
AddCommGroup.toAddCommMonoid 0
And.left
CharZero 0
Finset.sum u_1 u_1
Polynomial.revAt
Int.instCommRing
Real.instMax
instMulZeroClassOfSemiring 0
Finset.instDistribLattice u_1
OAI.NumberTheory.Transcendence.Arith.FinPlace.abv 0
WithLp.instSMul 0 0
AddMonoidAlgebra.commRing 0 0
Complex.instNorm
RingHom u_1 u_1
RingHom.instFunLike u_1 u_1
instHMod 0
AddCommGroup.toAddGroup 0
CommSemiring.toSemiring u_3
Equiv u_1+ u_1+
Nat.instMod
Preorder.toLT u_2
Real.instLE
Finset u_3
Monoid.toMulOneClass 0
OAI.NumberTheory.Beal.Asymptotic 0
OAI.NumberTheory.Beal.LocalModel.O
Classical.decEq u_2+
Finset.prod 0 0
MeasureTheory.integral 0 0
Nat.cast_pos 0
Rat.commSemiring
RingCon.instCompleteLattice._proof_10 0
congrArg u_1+ 0+
AddCommGroup.toDivisionAddCommMonoid u_1
DecidableEq u_1+
IsUnit u_1
MulOne.toOne 0
Pi.instNonempty 0+ 0+
And.right
Real.instLT
ShortFLT.Arith.up_eq
UniformSpace.Completion.instField 0
*u_4+
AddZero.toAdd u_1
ShortFLT.Arith.cfield u_1
lt_irrefl 0
Equiv u_3 u_1
Finset.instEmptyCollection u_1
ValuationSubring 0
DFunLike.coe u_1+ u_1+ 0+
Set.instEmptyCollection u_1
instDecidableNot
NormedField.instCompletableTopField 0
OAI.NumberTheory.Beal.Packet.slice
PadicAlgCl.normedField
SDiff.sdiff u_1
Subsemiring.comap._proof_4 0 0
propext
AddMonoid.toAddSemigroup u_1
AddSemigroup.toAdd u_1
ConditionallyCompleteLinearOrder.toConditionallyCompleteLattice u_1
NormedField.toField u_3
not_not_intro
Associates u_1
Int.instLTInt
List.cons u_1
NormedAddCommGroup.toSeminormedAddCommGroup u_2
OAI.NumberTheory.Beal.BoseDist.zoom._proof_2
Polynomial.C u_1
ShortFLT.Arith.ring u
AddCommMagma.toAdd 0
AddCommSemigroup.toAddCommMagma 0
SubtractionCommMonoid.toSubtractionMonoid u_1
Field.toCommRing u_1
Int.instNegInt
Nat.succ
NonUnitalNonAssocRing.toHasDistribNeg 0
Prod.fst u_1 u_1
Field.toSemifield u_3
Finset.instSetLike u_2,u_1^
Inv.inv u_1
Membership.mem u_2,u_1^ u_2,u_1^
NegZeroClass.toZero 0
Rat.instDivisionRing
Rat.semiring
Semifield.toCommSemiring u_3
SetLike.instMembership u_2,u_1^ u_2,u_1^
ShortFLT.Arith.ring u_2
*v+
Decidable.decide
Equiv.instEquivLike u_1 u_3
Odd 0
Option u_2
instDistribOfSemiring 0
HasDistribNeg.toInvolutiveNeg 0
InvolutiveNeg.toNeg 0
OAI.NumberTheory.Beal.WindowPrice.Win.rms._proof_3
DenselyNormedField.toNormedField u_1
Eq u+
Equiv u_1+ u_3+
Even 0
RCLike u_1
RCLike.charZero_rclike u_1
RCLike.toDenselyNormedField u_1
Real.instCommSemiring
Real.instRing
iff_self
not_congr
Bot.bot u_1
List.find? u_1
Set.instInter u_1
Submodule.map._proof_2 0 0 0 0
ZMod
AddCommMonoid.toAddCommSemigroup 0
DFunLike.coe u_1+ 0+ u_1+
ENNReal.instAdd
RingHom.map_zero 0 0
Semifield.toCommGroupWithZero 0
_private.OAI.NumberTheory.Beal.Calibration.TreePrice.0.OAI.NumberTheory.Beal.Calibration.Tree.Run\
.net._proof_1
Additive u_2
Finset.image 0 0
Int.instCommSemiring
OAI.NumberTheory.Beal.LocalModel.commRing
OAI.NumberTheory.Beal.ProbeCalculus.BProbe
Real.instZeroLEOneClass
iff_comm
ConditionallyCompletePartialOrderSup.toPartialOrder u_1
Eq.rec 0 u_1+
Finset.expect 0 0
OAI.NumberTheory.Beal.Cone.PriceModel.field
PadicComplex.charZero
PseudoMetricSpace.toUniformSpace u_1
Real.instIntCast
SubtractionMonoid.toSubNegMonoid u_1
CommRing v
Compl.compl u_2
NumberField.RingOfIntegers.val 0
OAI.NumberTheory.Beal.ScaledModel.ι
Real.instZero
Set.instCompl u_2
ShortFLT.Arith.up_lt
Subring.instSetLike 0
instHSub 0
Decidable
OAI.NumberTheory.Beal.Jets.OC
ShortFLT.Arith.le_sub_add
ShortFLT.Arith.ring v
WithBot.bot u_1
Field.toDivisionRing u_1
Prod.mk u_1 u_1
Real.instMonoidWithZero
lt_or_gt_of_ne 0
AddCommMonoid.toAddMonoid u_1
Equiv u_3+ u_1+
Insert.insert 0 0
OAI.NumberTheory.Beal.WindowPrice.TestPrice.cost
Polynomial.Monic u_1
Top.top u_1
_private.Mathlib.Order.Lattice.Nat.0.Nat.instConditionallyCompleteLinearOrderBot._simp_7
AddCommMonoidWithOne.toAddMonoidWithOne u_1
AddMonoid.toNSMul 0
DivisionRing.toRing u_1
Finset.instSetLike 0
Finsupp.instAddCommMonoid 0 0
NSMul.toSMul 0
NonAssocSemiring.toAddCommMonoidWithOne u_1
instDecidableEqNat
Complex.norm_mul
ENat
Finsupp 0 0
LT.lt u_2
instDistribOfSemiring u_1
Equiv u_1 u_2
Finset.instInsert 0
Int.natCast_nonneg
OAI.NumberTheory.Beal.Calibration.Coord
and_iff_right
Equiv.symm u_3 u_1
Finsupp u_2 u_1
Set.instInsert u_1
Distrib.toMul u_1
GeneralizedBooleanAlgebra.toDistribLattice u_1
RingHom 0 0
Semiring.toAddCommMonoid 0
SubNegZeroMonoid.toNegZeroClass u_1
SubtractionMonoid.toSubNegZeroMonoid u_1
WithTop.top u_1
CommRing.toRing 0
Max.max u_1
RingHom.instFunLike 0 0
DFinsupp u_1 u_2
Eq.ndrec 0 u_1+
Equiv u_2 u_1
Fact
Finset.instUnion u_1
Finsupp.instFunLike u_2 u_1
Iff.symm
Set.Subsingleton u_1
SubNegMonoid.toSub 0
Subtype.val u_2+
congr_arg_heq 0+ 0+
AddMonoidWithOne.toAddMonoid 0
Finset.decidableMem u_1
Ideal u_1
Preorder.toLE 0
Prod u_1 u_1
Sigma.fst 0 0
CommMonoid.toMonoid 0
OAI.NumberTheory.Beal.Cone.Sector.lo
OAI.NumberTheory.Beal.WindowPrice.Test.fee
OAI.NumberTheory.Transcendence.Schanuel.Cube.Vec
OAI.NumberTheory.ExtendedRiemannHypothesis.View.rel
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.CutDeck.Exhibit.d
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.CutDeck.arity
RingHom.map_one 0 0
SemilatticeSup.toMax 0
SemilatticeSup.toMax u_1
SummationFilter.support u_1
CommRing u
DistribLattice.toLattice 0
Finset.cons u_2
Finsupp 0 u_1
Finsupp.instFunLike 0 u_1
Finsupp.support u_2 u_1
OAI.NumberTheory.Beal.Cone.Sector.hi
Polynomial.coeff u_1
Polynomial.instSub u_1
Polynomial.leadingCoeff u_1
Ring.toAddGroupWithOne u_1
RingCon.instCompleteLattice._proof_9 0
Set.range u_1 u_2+
ShortFLT.Arith.inv_mul_inv 0
ShortFLT.Arith.up_le
instDistribLatticeOfLinearOrder 0
Finset.instInter u_1
Finset.val u_2
HEq 0
OAI.NumberTheory.Beal.Cone.temp
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.blockMode
dite u_1
AddMonoidWithOne.toNatCast 0
False.elim 0
MulOne.toMul u_1
OAI.NumberTheory.Transcendence.Arith.FinPlace 0
OAI.NumberTheory.Transcendence.Tensor.Layout.rel
DFunLike.coe 0+,u_3^,u_1^ u_1 u_3
DivInvMonoid.toInv 0
Eq.symm u_3+
EquivLike.toFunLike 0+,u_3^,u_1^ u_1 u_3
Finsupp.support u_2 u_3
Function.update u_1 u_2
Int.mul_ediv_add_emod
Nat.le_antisymm
SupSet.sSup u_1
instDecidableEqFin
AddGroup.toSubtractionMonoid u_1
AddGroupWithOne.toAddGroup u_1
Function.support u_1 u_2
Int.instAdd
Multiplicative u_1
OAI.NumberTheory.Transcendence.Tensor.Flat.Cap.μ
One.toOfNat1 u_1
add_le_add_right 0
AddMonoidWithOne.toOne 0
CommGroupWithZero.toDivisionCommMonoid 0
DFinsupp.instDFunLike u_1 u_2
ENNReal.instPartialOrder._proof_4
MvPolynomial 0 0
Nat.factorial
Nat.instSemiring
OAI.NumberTheory.Beal.Rate.Ladder.Helper.nToLe
RingCon.instCompleteLattice._proof_10 u_1
RingHom.map_pow 0 0
Set.instUnion u_1
le_max_right 0
And.casesOn 0
CommRing u_2
Equiv u_2 u_3
NegZeroClass.toZero u_1
OAI.NumberTheory.Beal.Degree.Exposed._proof_1
OAI.NumberTheory.Beal.LocalModel.R
OAI.NumberTheory.Transcendence.Tensor.Flat.width
Or.inr
Subtype u_2+
WithLp.measurableSpace 0
congr 0+ 0+
mul_eq_zero_of_right 0
Algebra.algebraMap 0 0
Complex.arg
Equiv u_1+ u_2+
NumberField.RingOfIntegers.instAlgebra_1 0
Preorder.toLE u_2
Prod.mk u_2 u_1
AbsoluteValue.map_mul 0 0
AddCommMonoidWithOne.toAddMonoidWithOne 0
ConditionallyCompletePartialOrderSup.toSupSet u_1
Finsupp u_1 u_3
OAI.NumberTheory.Beal.Jets.Prism.R
OAI.NumberTheory.Transcendence.Arith.Place.weight 0
OrderHom u_1 u_1
Prod u_2 0
Real.instRatCast
Subtype u_1+
_private.Mathlib.Data.Nat.Factorization.Basic.0.Nat.factorization_eq_card_pow_dvd_of_lt._proof_1_1
mul_eq_zero_of_left 0
Additive u_3
Fin.is_lt
Finset.range
Finsupp.instFunLike u_1 u_3
Lean.Grind.nestedProof
List.filter.match_1 u_1+
SemilatticeInf.toPartialOrder u_2
Set.instSingletonSet u_1
Union.union 0
le_max_left 0
Finset.instUnion 0
Min.min u_1
Multiset.find? u_1
OfNat.ofNat u_4
Preorder u_1
Rat.commRing
pow_pos 0
LinearOrder.toPartialOrder u_1
Min.min 0
MonoidWithZero.toMonoid 0
Multiset.cons u_1
Multiset.find?_cons._proof_2 u_1
OAI.NumberTheory.Beal.Leaf.ne
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Deck.toKnit
Perfection.instCommMonoid u_1
Prod.mk u_1 u_2
RingHom.map_add 0 0
Set.instMembership u_1,u_2^
ShortFLT.Arith.mul_inv_mul 0
UniformSpace.Completion u_1
_private.OAI.NumberTheory.Beal.Gauss.MeanFormula.0.OAI.NumberTheory.Beal.Gauss.charge._proof_1
congr_arg_heq u_1+ 0+
instCommCStarAlgebraComplex
AddMonoidHom.toMultiplicative._proof_4 0 0
Bool.ne_true_of_eq_false
CommGroupWithZero.toDivisionCommMonoid u_1
Eq u_4+
Inner.inner 0 0
InvOneClass.toInv u_1
OAI.NumberTheory.Beal.WindowPrice.Mux.factor
SemilatticeSup.toPartialOrder u_1
Set 0
Set.Elem u_1
ValuationSubring.instSetLike 0
AddMonoid.toAddZeroClass 0
Complex.instAddCommMonoid
DivInvOneMonoid.toInvOneClass u_1
DivisionCommMonoid.toDivisionMonoid 0
DivisionCommMonoid.toDivisionMonoid u_1
Equiv.instEquivLike u_3 u_1
GE.ge 0
Int.instAddGroup
LE.le u_2
LaurentPolynomial 0
NNRat.cast_def 0
NNRat.instNNRatCast
NNRatCast.toOfScientific 0
Nat.instPreorder
NontriviallyNormedField.toNormedField 0
OAI.NumberTheory.Beal.Cone.PriceModel
OAI.NumberTheory.Beal.LocalModel
OAI.NumberTheory.Beal.ProbeCalculus.Raw.seed._proof_1
OAI.NumberTheory.Beal.ScaledModel.R
OAI.NumberTheory.Transcendence.Arith.instNontriviallyNormedFieldClosureAt
OfScientific.ofScientific 0
Rat.addGroup
SemilatticeInf.toMin u_1
Set.Icc u_1
Sigma.mk 0 0
decide_eq_true
ite u_2
AddGroup.toSubtractionMonoid 0
DivisionMonoid.toDivInvOneMonoid u_1
IsAbsoluteValue.abs_isAbsoluteValue 0
Rat.instLattice
Real.exp_zero
RingHom u_1 0
Semifield.toCommGroupWithZero u_1
mul_eq_zero_of_left u_1
CommSemiring.toSemiring u_2
Complex.instMul
DFunLike.congr_fun 0+ 0+ 0+
Eq.refl u_2+
Equiv u_3+ u_2+
Finsupp.single u_1 u_2
Int.ofNat
Membership.mem u_2,u_1^ u_1,u_2^
Nat.cast_zero 0
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Recut.Capsule.mk u_2 u_1
Or.inl
Prod u_2 u_3
Prod.fst u_2 u_3
Real.arcsin
congrArg u_1+ u_1+
congrFun' 0+ 0+
div_eq_mul_inv u_1
wfParam 0+
AddGroup.toSubNegMonoid u_2
Additive u_4
Equiv u_1 u_4
Equiv u_4 u_1
GeneralizedBooleanAlgebra.toSDiff u_1
Ideal.instIsTwoSided_1 u_1
List.instMembership u_1
Nat.instPartialOrder
OAI.NumberTheory.Transcendence.Arith.FinPlace.place 0
Rat.numDenCasesOn'._proof_1
SeminormedAddCommGroup.toAddCommGroup u_2
ShortFLT.Arith.sub_cases
Subtype.mk u_2+,u_1+^
WithBot.LT u_1
WithTop.LT u_1
_private.OAI.NumberTheory.Beal.WindowProtocol.Balance.0.OAI.NumberTheory.Beal.WindowPrice.Mux.mom\
ent._proof_1
ite_eq_right 0+
Algebra.toModule 0 0
Complex.exp
DFinsupp u_1 u_3
Membership.mem u_3 u_3
Multiset.find? u_2
OAI.NumberTheory.ExtendedRiemannHypothesis.scaleBot
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.CutDeck.Catalog.output
RingCon.instCompleteLattice._proof_9 u_1
SubNegMonoid.toAddMonoid 0
Zero.toOfNat0 u_4
instDecidableIff._proof_4
CompleteLattice.toCompleteSemilatticeSup u_1
Complex.instNormedAddCommGroup
DivInvMonoid.toMonoid u_1
Equiv u_3 u_2
MulOne.toMul 0
Nat.cast_ofNat 0
OAI.NumberTheory.Beal.LocalModel.queryLeg._proof_1
OAI.NumberTheory.Beal.ScaledModel.lab
Polynomial u
Polynomial.divModByMonicAux u_1
Semiring.toModule._proof_2 u_1
ZMod.commRing
instOrderTopologyReal
AddMonoidWithOne.toNatCast u_1
Compl.compl u_1
CompleteSemilatticeSup.toSupSet u_1
Equiv.instEquivLike u_1+ u_3+
EquivLike.toFunLike u_1+,u_3+^ u_1+ u_3+
Exists 0
Finset.erase u_2
Module.finrank 0 0
Multiset.prod u_1
Nat.mod_two_eq_zero_or_one
NormedCommRing.toSeminormedCommRing 0
OAI.NumberTheory.Beal.ScaledModel.charZero
OAI.NumberTheory.Beal.ScaledModel.field
PartialOrder.toPreorder u
PartialOrder.toPreorder u_2
Preorder.toLE u
Real.decidableLT
Real.instAddCommGroup
Set.instCompl u_1
ShortFLT.Arith.ring u_3
_private.Mathlib.Topology.Inseparable.0.specializes_iff_pure._proof_1_2
AddLeftCancelSemigroup.toIsLeftCancelAdd 0
Additive.addCommMonoid u_4
CommMonoid u_4
DFinsupp.instDFunLike u_1 u_3
DFunLike.coe u_3+,u_1+^ u_3+ u_1+
Eq.mpr_prop
Eq.rec u_1+ u_2+
Exists.intro u_1+
Fin.fintype
Finset.instSDiff u_1
Finset.sum u_2 u_3
Lattice.toSemilatticeInf 0
Ne u_2+
NonUnitalSeminormedCommRing.toNonUnitalSeminormedRing 0
NonUnitalSeminormedRing.toSeminormedAddCommGroup 0
OAI.NumberTheory.Beal.Cone.topTemp
Option.none u_2
OrderDual u
SeminormedAddCommGroup.toSeminormedAddGroup 0
SeminormedCommRing.toNonUnitalSeminormedCommRing 0
SubNegZeroMonoid.toNegZeroClass u_2
SubtractionMonoid.toSubNegZeroMonoid u_2
mul_inv 0
AbsoluteValue.toNormedField._proof_1 0
CommCStarAlgebra.toNormedCommRing 0
DFunLike.coe u_1+,u_3+^ u_3+ u_1+
DivisionRing.toRatAlgebra 0
Equiv u_1+ u_4+
Equiv.instEquivLike u_3+ u_1+
Equiv.symm u_1+ u_3+
EquivLike.toFunLike u_1+,u_3+^ u_3+ u_1+
Finset.prod u_2 u_1
HAdd.hAdd 0+ 0+ 0+
IsDedekindDomain.HeightOneSpectrum u_1
Nat.cast_ne_zero 0
OAI.NumberTheory.Beal.Angle.ω
OAI.NumberTheory.Beal.Calibration.State.P
OAI.NumberTheory.Beal.Packet.angle
Pi.single u_1 u_2
Singleton.singleton 0 0
UniformSpace.toTopologicalSpace 0
WithBot.LE u_1
WithTop.LE u_1
instDecidableIff._proof_1
*u_1
*u_5+
CommRing 0
Finset.filter u_2
Neg.neg u_1
OAI.NumberTheory.Transcendence.Arith.Place.fin u_1
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Knit.Cfg
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Port
Real.instIsOrderedCancelAddMonoid
SeminormedAddCommGroup.toAddCommGroup u_1
SetLike.instMembership u_3 u_3
UniformSpace.Completion.commRing 0
_private.OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Direct.0.OAI.NumberTheory.ExtendedRiema\
nnHypothesis.FlexPrice.pot._proof_1
add_le_add_left 0
and_congr_right'
ite u_2+
le_abs_self 0
norm_nonneg 0
AddCommGroup.toAddCommMonoid u_2
AddCommGroup.toAddCommMonoid u_3
AlgebraicClosure.instCommRing 0
Equiv u_2+ u_1+
Filter u_1
Finset.instSetLike u_3
Finset.mem_filter u_1
IsTopologicalDivisionRing.toIsTopologicalRing 0
MulZeroOneClass.toMulOneClass 0
Nat.instMonoidWithZero
OAI.NumberTheory.Beal.Asymptotic.instAddCommGroup 0
OAI.NumberTheory.Beal.Asymptotic.instModuleReal 0
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Window.Stubs
Option.none u_1
PosMulReflectLE.toPosMulReflectLT 0
PosMulStrictMono.toPosMulReflectLE 0
Ring.toSemiring 0
SeminormedAddCommGroup.toPseudoMetricSpace u_1
_private.Mathlib.Algebra.Polynomial.Monic.0.Polynomial.monic_X_pow_add_C._simp_1_1 0
instSecondCountableTopologyReal
ite_cond_congr u_1+
CommMonoidWithZero.toMonoidWithZero 0
ENNReal.instZero
Equiv.instEquivLike u_1 u_2
IsTopologicalRing.toContinuousNeg 0
Lex u_1,u_2^
NonAssocSemiring.toAddCommMonoidWithOne 0
Option.some u_2
Real.instAddLeftCancelSemigroup
Ring.toIntAlgebra 0
RingCon.instCompleteLattice._proof_10 u_3
Set u_2,u_1^
Setoid u_1+
SubringClass.toNonAssocRing._proof_7 u_2 u_1
instMulNat
mul_eq_zero_of_left u
propext_iff
AddMonoidWithOne.toOne u_1
CommGroupWithZero.toCommMonoidWithZero 0
DFunLike.coe 0+,u_2^,u_1^ u_2 u_1
Eq.symm u+
Equiv.instEquivLike u_2 u_1
EquivLike.toFunLike 0+,u_2^,u_1^ u_2 u_1
List.count u_1
MulZeroOneClass.toMulOneClass u_1
Nat.decLe
NegZeroClass.toZero u_2
NormedAddCommGroup.toAddCommGroup u_2
OAI.NumberTheory.Beal.Calibration.State.old
OAI.NumberTheory.Beal.Width.Setup.L
OAI.NumberTheory.Transcendence.Arith.Place.inf u_1
Pi.commRing 0 0
Real.instFloorRing
Real.instIsOrderedAddMonoid
_private.Mathlib.Data.Fintype.Pi.0.Fintype.mem_piFinset._simp_1_4
instLatticeInt
instMulZeroOneClassOfSemiring u_1
neg_abs_le 0
AddCommGroup.toDivisionAddCommMonoid u_2
CauSeq.Completion.Cauchy 0 0
ENNReal.instPartialOrder
Eq.ndrec 0 0+
Equiv.symm u_1 u_3
Finset.instPartialOrder u_1
Int.natAbs
NormedSpace.toModule u_3 u_2
OrderDual u_2
Preorder.toLE u_3
Sigma.snd 0 0
SubNegMonoid.toAddMonoid u_2
Subsemiring.comap._proof_2 0 0
SubtractionCommMonoid.toSubtractionMonoid u_2
instDecidableAnd
ne_of_eq_of_ne 0+
pow_succ 0
AddZeroClass.toAddZero 0
Dvd.dvd 0
Equiv u_4+ u_1+
Field u_2
GroupWithZero.toDivInvMonoid 0
IsStrictOrderedRing.toPosMulStrictMono 0
Nat.cast u_1
Nat.pow_pos
OAI.NumberTheory.Beal.Jets.Budget.n
OAI.NumberTheory.Transcendence.Tensor.Diagonal.CostGate.τ
Option u_3
Polynomial.reflect u_1
PseudoMetricSpace.toUniformSpace u_2
Real.log_one
Real.norm
SeminormedAddCommGroup.toPseudoMetricSpace u_2
Set.instMembership 0
Subtype u_1
UniformSpace.toTopologicalSpace u_1
decide_eq_false
instDecidableEqBool
instInhabitedRat._proof_1
CommMonoid u_2
Complex.instNatCast
Eq.mpr_not
Equiv.Perm u_1
Int.floor 0
Int.negSucc
IsOrderedCancelAddMonoid.toAddLeftReflectLE 0
NormedSpace.toModule u_3 u_1
OAI.NumberTheory.Beal.Cone.slopeVol
OAI.NumberTheory.Beal.Jets.FlagOverlap.listen._proof_3
OAI.NumberTheory.Beal.Jets.Prism.coeta._proof_1
OAI.NumberTheory.Beal.ScaledModel
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Recut.Capsule.index u_2 u_1
OrderDual.instPreorder u_1
PadicAlgCl.charZero
RingHom.id u_3
Semiring.toNonAssocSemiring u_3
Set.preimage u_2 u_1
UniformSpace.toTopologicalSpace u_2
mul_boole 0
rfl u_1+
AddMonoidHom.map_add u_1 0
CommRing u_3
CommRing.toCommMonoid 0
DFunLike.coe 0+,u_1^,u_3^ u_1 u_3
Eq.refl u+
Equiv u_2+ u_3+
EquivLike.toFunLike 0+,u_1^,u_3^ u_1 u_3
Function.update u_1+ u_2+
HMul.hMul u_2 u_2 u_2
MonoidHom u_1 u_1
MulZeroClass.toMul 0
Prod
Rat.instPartialOrder
Set.Nonempty u_1
Set.instUnion u_2
Sigma.mk 0 0+
Singleton.singleton u_2 u_2
Union.union u_2
normSeminorm._proof_1 u_1 0
Additive.addCommMonoid u_2
DFunLike.coe u_1+,u_2+^ u_2+ u_1+
Dist.dist 0
Equiv.instEquivLike u_2 u_3
Finset.instSingleton u_2
GroupWithZero.toMonoidWithZero u_1
IntermediateField.botEquiv._proof_1 u_1
Max.max 0+
MeasureTheory.SimpleFunc u_3 u_1
MvPolynomial.vars u_2 u_1
NormedField u_1
OAI.NumberTheory.Beal.Calibration.Tree.Move.test._proof_1
OAI.NumberTheory.Beal.Mean 0
OAI.NumberTheory.Beal.Mean.instFunLikeForallReal 0
OAI.NumberTheory.Beal.Packet.Assign
OAI.NumberTheory.Beal.Packet.env
Perfection.coeffMonoidHom u_1
Polynomial.instAdd u_1
Prod.Lex.instLE u_2 u_1
Quotient u_1+
Subtype.mk u_2
Sum.inr 0 0
_private.OAI.NumberTheory.Beal.Cone.Rear.0.OAI.NumberTheory.Beal.Cone.Proof.x
_private.OAI.NumberTheory.Beal.JetBounds.BoundedProbes.0.OAI.NumberTheory.Beal.ProbeCalculus.BPro\
be.pull_id._simp_1_2
apply_ite 0+ 0+
dite 0+
CommSemiring.toCommMonoid 0
DFunLike.coe 0+,u_3^,u_1^ u_3 u_1
DivInvMonoid.toInv u_1
Eq.trans u_1+
EquivLike.toFunLike 0+,u_3^,u_1^ u_3 u_1
Exists.intro u_2+
Fin.isLt
Finset.sum u_1 0
Finset.sum u_2 u_1
Ideal.Quotient.ring u_1
Lattice.inf_le_left u_1
Nat.decLt
OAI.NumberTheory.Beal.Cone.Body.ord
OAI.NumberTheory.Beal.Cone.Rows.α
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.defect
OAI.NumberTheory.Beal.ScaledModel.view._proof_1
OAI.NumberTheory.Beal.SpectralBound.Eval.peek._proof_1
OAI.NumberTheory.Beal.Width.Res
OAI.NumberTheory.Beal.WindowPrice.psi
Or.casesOn
Pi.commSemiring 0 0
Polynomial.div_wf_lemma u_1
Prod.ext 0 0
Prod.snd u_1 u_2
Rat.addCommMonoid
Real.cos
SeminormedAddGroup.toAddGroup 0
Set.range 0 0+
Subring.toCommRing 0
Sum 0 0
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SeparatorProgress.0.OAI.NumberTheory.Tran\
scendence.Tensor.Diagonal.Separator.layer._simp_1_1 u_1
instIsTopologicalRingReal
ite_eq_left 0+
mul_eq_zero_of_right u_1
Equiv.instEquivLike u_1+ u_2+
EquivLike.toFunLike u_1+,u_2+^ u_1+ u_2+
Exists.casesOn u_1+
Finset u_5
HMul.hMul u u u
IsDedekindDomain.HeightOneSpectrum.intValuation._proof_1
IsStrictOrderedRing.toCharZero 0
MeasureTheory.SimpleFunc.instFunLike u_3 u_1
Nat.card 0
Nat.zero_lt_of_ne_zero
OAI.NumberTheory.Beal.Calibration.XCoord
OAI.NumberTheory.Beal.Cone.PriceModel.mk
OAI.NumberTheory.Beal.Jets.Frame.X
OAI.NumberTheory.ExtendedRiemannHypothesis.FlexPrice.real
Option.none u_3
Prod.fst u_1 u_2
Prod.fst u_2 u_2
Prod.snd u_2 u_2
Prod.snd u_2 u_3
Real.instSemilatticeSup
RingHom.map_mul u_1 u_1
iff_false_intro
mul_eq_zero_of_right u
AddCancelCommMonoid.toAddCommMonoid u_1
Additive.addZeroClass u_1
Classical.decEq u_3+
ConditionallyCompleteLinearOrder.toLinearOrder u_1
DivisionMonoid.toInvolutiveInv 0
Finset.gcd u_1 u_2
Finsupp.embDomain._proof_4 u_2 u_1 u_3
Finsupp.embDomain._proof_4 u_2 u_3 u_1
Function.update u_2+ u_3+
Int.le_antisymm
MonoidHom.instFunLike u_1 u_1
MulOneClass u_1
Multiset u_2
Multiset.instAddCancelCommMonoid u_1
Nat.instDvd
Nat.sub_add_cancel
OAI.NumberTheory.Beal.Calibration.Tree.Frame.reb
OAI.NumberTheory.Beal.Cone.Rows.tag
OAI.NumberTheory.Beal.Segre.outputs._proof_2
OAI.NumberTheory.ExtendedRiemannHypothesis.View.copy u_1
OAI.NumberTheory.Transcendence.Batcher.sort u_1
OAI.NumberTheory.Transcendence.Tensor.Flat.Cap.support
Polynomial.commRing u
Polynomial.commRing u_1
Prod.fst u_3 u_4
Prod.mk u_2 u_3
Real.normedField._proof_4
Semiring.toNonAssocSemiring u
Set u_1,u_2^
Set.Ioc u_1
UniformFun.ofFun._proof_1 0 0
WithLp.ofLp u_1,u_2^
congrArg u_2+ 0+
dite 0
eq_self 0+
*u_4
AbsoluteValue u_1 0
AbsoluteValue.funLike u_1 0
Additive.addGroup u_1
CommSemiring.toSemiring u
DFunLike.coe u_3+,u_2+^ u_3+ u_2+
DivisionSemiring.toGroupWithZero u_1
Eq 0+,u_1^
Equiv.instEquivLike u_3+ u_2+
Equiv.symm u_2+ u_3+
EquivLike.toFunLike u_3+,u_2+^ u_3+ u_2+
Finset.decidableMem 0
Finset.erase 0
Fintype.card 0
Group u_1
Group.toDivInvMonoid u_1
HSub.hSub u_2 u_2 u_2
LE.le u_1,u_2^
Lattice.inf_le_right u_1
MvPolynomial u_2 0
Nat.floor 0
NormedField.norm_mul u_1
OAI.NumberTheory.Beal.Cone.Body.tap
OAI.NumberTheory.Beal.Packet.marker
OAI.NumberTheory.Beal.ScaledModel.U
OAI.NumberTheory.Beal.Segre.outputs._proof_1
OAI.NumberTheory.Beal.Sensor.prob
OAI.NumberTheory.ExtendedRiemannHypothesis.View
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Recut.Capsule.index 0 0
Polynomial.Monic.decidable u_1
Polynomial.instDecidableEq u_1
Real.nnabs._proof_4
Real.pi_pos
Real.sqrt
Submonoid u_1
Subtype u_2
Subtype.mk u_1+
Subtype.val u_1
Sum.inl 0 0
ValuationSubring.instCommRingSubtypeMem 0
WithBot.decidableLE 0
WithLp.instModule 0 0
congrFun' u_1+ 0+
instDecidableTrue
instOfNat
AddGroupWithOne.toAddGroup 0
Bool.false_eq_true
DFunLike.coe 0+,u_1^,u_2^ u_1 u_2
DFunLike.coe 0+,u_1^,u_3^ u_3 u_1
DFunLike.coe u_1+,u_4+^ u_1+ u_4+
DecidablePred u_1+
DivisionMonoid.toDivInvMonoid u_1
Eq v+
Eq.symm u_4+
Eq.symm v+
Equiv.instEquivLike u_1 u_4
Equiv.instEquivLike u_4 u_1
Equiv.refl u_1
EquivLike.toFunLike 0+,u_1^,u_2^ u_1 u_2
EquivLike.toFunLike 0+,u_1^,u_3^ u_3 u_1
Exists.casesOn u_2+
Finset.map u_2 u_1
Finset.sdiff_subset u_1
Finsupp.support u_1 u_3
Function.update u_2 u_1
Iff.of_eq
Lattice.le_inf u_1
MulOpposite u_1
NumberField.RingOfIntegers.val u_1
OAI.NumberTheory.Beal.NeutralSubstitution.Signals.auxWin
OAI.NumberTheory.Beal.ScaledModel.testPrice
OAI.NumberTheory.Beal.SpectralBound.Eval.reserveReading._proof_1
OAI.NumberTheory.Beal.Width.Res.instField
OAI.NumberTheory.Beal.WindowPrice.Factor
OAI.NumberTheory.ExtendedRiemannHypothesis.View.map
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.weight
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.B
Option.some_ne_none u_1
OrderDual.instSemilatticeSup u_2
OrderHom.instPreorder u_1 u_1
Pi.instFintype 0 0
Preorder.toLE 0+
Rat.instInv
Ring.toSemiring u
RingCon.instCompleteLattice._proof_10 u_2
SemilatticeInf u_2
Sigma.snd u_2 u_1
Zero u_2
and_iff_left
and_self
imp_self._simp_1
instHAdd 0+
le_antisymm 0
min_le_left 0
mul_le_mul_right 0
AddCommGroup.toAddGroup u_2
AddCommMonoid.toAddMonoid 0
AddMonoid u_1
CommRing.toNonUnitalCommRing u_1
Equiv.instEquivLike u_3 u_2
Field.toCommRing u
Finset.instInsert u_2
GroupWithZero.toDivisionMonoid u_1
HAdd.hAdd u_2 u_2 u_2
Insert.insert u_2 u_2
Int.self_le_toNat
IntermediateField.instSMulWithZeroSubtypeMem._proof_3 u_2 u_1
IsDomain.to_noZeroDivisors 0
Lattice.inf u_1
Lattice.toSemilatticeInf u_2
MulOne.toOne u_1
Multiplicative u_2
Multiplicative.monoid u_1
MvPolynomial.X 0 0
NonUnitalCommRing.toNonUnitalNonAssocCommRing u_1
NonUnitalNonAssocCommRing.toNonUnitalNonAssocRing u_1
NonUnitalNonAssocRing.toHasDistribNeg u_1
OAI.NumberTheory.Beal.Calibration.Taper.tint._proof_3
OAI.NumberTheory.Beal.Cyclic.Qbar
OAI.NumberTheory.Beal.Jets.instCommRingRed
OAI.NumberTheory.Beal.ProbeCalculus.Raw.naked._proof_1
OAI.NumberTheory.Beal.ProbeCalculus.World.Ω
OAI.NumberTheory.Beal.Segre.Modp
OAI.NumberTheory.ExtendedRiemannHypothesis.View.instOrderBot
OAI.NumberTheory.ExtendedRiemannHypothesis.View.instSemilatticeSup
OrderDual.instDecidableEq u_1
Pi.instAdd 0 0+
Pi.instAdd 0+ 0
Rat.instCharZero
Ring.toAddCommGroup u_1
RingCon.instCompleteLattice._proof_10 0+
SemilatticeInf.mk u_1
SemilatticeInf.toPartialOrder 0
SeminormedAddGroup.toNorm 0
Semiring.toModule._proof_1 u_1
Set.ext u_1
Sigma u_2 u_1
_private.Mathlib.Data.Fintype.Card.0.Finite.wellFounded_of_trans_of_irrefl._simp_1_3 0
_private.OAI.NumberTheory.Beal.Jets.PrismConstruction.0.OAI.NumberTheory.Beal.Jets.Fontaine.eta._\
proof_5
and_congr
false_implies
instBEqOfDecidableEq u_1
instBEqOfDecidableEq u_2
instCountableNat
pos_of_ne_zero 0
Additive.add u_1
Associates.instCommMonoidWithZero u_1
Complex.instZero
DistribLattice.toLattice u_2
EmptyCollection.emptyCollection u_2
Field u_4
Field.toCommRing u_2
Finset.ext u_1
Finsupp u_2 0
Finsupp.instAddCommMonoid u_2 0
Function.comp u_4 u_1 u_2
HasDistribNeg.toInvolutiveNeg u_1
InnerProductSpace.toNormedSpace 0 0
InvolutiveNeg.toNeg u_1
Irreducible u_1
Lattice.toSemilatticeSup 0+
LaurentPolynomial.T 0
Lean.Grind.CommRing.Mon.degree
List.count u_2
Monoid.toSemigroup 0
Mul u_1
Multiset.instPartialOrder._proof_1 0
Nat.card_fin
Nat.lt_or_ge
Ne u+
NormMulClass.toNoZeroDivisors 0
OAI.NumberTheory.Beal.Cone.Body.cost
OAI.NumberTheory.Beal.Jets.Budget
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.instLattice
OAI.NumberTheory.Beal.Width.Setup.q
OAI.NumberTheory.Beal.WindowPrice.Test
Prod u_5 u_3
Real.exp_pos
Ring.toAddCommGroup 0
SemilatticeInf.toMin 0
Set.range u_1 0+,u_2^
Set.range u_1 u_1+
Set.toFinset u_1
ShortFLT.Library.bdry u_1
Sigma.mk u 0
Sigma.mk u_2 u_3
Sigma.snd u_2 u_3
Submodule u_4 u_3
_private.Mathlib.Data.Finset.Lattice.Fold.0.Finset.sup_le_of_le_directed._simp_1_2
_private.Mathlib.LinearAlgebra.Matrix.Determinant.Basic.0.Matrix.det_fromBlocks_zero₂₁._simp_1_4
_private.OAI.NumberTheory.Beal.Segre.Thermal.0.OAI.NumberTheory.Beal.Segre.Mesh.trialLegs._proof_1
abs_choice 0
abs_nonneg 0
algEquivEquivAlgHom._proof_2 0 0
eq_false'
instNonemptyOfInhabited 0+
isReduced_of_noZeroDivisors 0
ite_eq_right_of_eq_false 0+
max_choice 0
normalClosure.algHomEquiv._proof_3 u_3 u_2
or_congr_left
or_iff_right_iff_imp._simp_1
AddMonoidAlgebra.commRing 0 u_2
Additive.addMonoid u_1
Additive.addMonoid u_2
CommMonoid u_1
CompleteLattice.toLattice u_1
Complex.norm_pow
ContinuousLinearMap u_3 u_3 u_2 u_1
Equiv.instEquivLike u_2+ u_1+
Equiv.symm u_1+ u_2+
EquivLike.toFunLike u_1+,u_2+^ u_2+ u_1+
Finset.mem_insert u_1
Finset.mem_insert_of_mem u_1
Finsupp.mapRange.addMonoidHom._proof_1 0 0
Fintype u_1
Fintype.card u_1
HAdd.hAdd u_3 u_3 u_3
HDiv.hDiv u_1 u_1 u_1
Ideal u_2
Ideal.span 0
Int.emod_two_eq
IsOrderedAddMonoid.toAddLeftMono 0
LinearMap 0 0 0 0
LinearMap.instFunLike 0 0 0 0
MeasurableDiv.measurable_const_div 0
MeasureTheory.Measure.restrict_apply u_2
Monoid u_1
Monoid u_2
Multiset.ToType 0
NNReal.instPartialOrder
Nat.choose
Nat.succ_ne_zero
Nonneg.floorSemiring._proof_1 u_1
NumberField.InfinitePlace u_1
OAI.NumberTheory.Beal.Asymptotic.const 0
OAI.NumberTheory.Beal.Cone.Sector.dot
OAI.NumberTheory.Beal.Jets.Prism.ring
OAI.NumberTheory.Beal.Spectral.Input.L
OAI.NumberTheory.Beal.Width.Low.δ._proof_1
OAI.NumberTheory.Beal.WindowPrice.Mux.rigEnv._proof_1
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.BoundaryBound._proof_1
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Params.low
Prod u_3 u_5
Real.eulerMascheroniConstant
Real.instAdd
Real.sin
RingCon.instCompleteLattice._proof_9 u_2
RingHom.map_mul u_1 u_2
SProd.sprod u_2 u_1 u_2,u_1^
Semifield.toDivisionSemiring u_1
Semiring.toMonoid 0
Set.Ioi u_1
Set.instSProd u_2 u_1
Set.instSingletonSet 0
Set.preimage u_1 u_1,u_2^
ShortFLT.Arith.ite_cases 0
ShortFLT.Arith.ring u_4
Sigma u_2 u_3
Subtype.mk u_1
Sum.isLeft 0 0
and_congr_left'
instInhabitedPUnit 0+
inv_pos u_1
inv_pow 0
ite_eq_left_of_eq_true 0+
ite_eq_right u_1+
not_and_of_not_left
pow_add 0
AddCommMonoid u_2
AddMonoidAlgebra.commRing u_1 0
AddMonoidHom u_1 u_3
AddZero.toAdd 0
Additive.addCommMonoid u_3
Cardinal u_1
CommMonoid u_3
CommSemiring.toSemiring u_4
Complex.instNeg
DecidableEq u_2+
Disjoint u_1
Eq 0++
Eq.rec 0 0+
Eq.symm 0++
Equiv.instEquivLike u_1+ u_4+
Equiv.symm u_1+ u_4+
EquivLike.toFunLike u_1+,u_4+^ u_1+ u_4+
Field u
Field.toSemifield u_2
Fin.castLE
Finset.mem_insert_self u_1
Finsupp.single u_1 u_3
Function.comp u_1 u_4 u_3
Function.comp u_4 u_2 u_3
HSMul.hSMul 0 0+ 0+
Ideal.instIsTwoSided_1 u_2
Int.instDecidableEq
Int.instPartialOrder
IsStrictOrderedRing u_2
LinearOrder u_2
Monoid.toMulOneClass u_3
MulOne.toMul u_3
MulOneClass.toMulOne u_3
Multiset.instMembership u_2
MvPolynomial 0 u_1
Nat.instAddCancelCommMonoid
Nat.one_lt_cast._simp_1 0
OAI.NumberTheory.Beal.Band
OAI.NumberTheory.Beal.Degree.Trial.rear._proof_1
OAI.NumberTheory.Beal.SpectralBound.Eval.reserveReading._proof_2
OAI.NumberTheory.Beal.WindowPrice.Mux.Schedule.Run.base._proof_3
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Raw.X
OAI.NumberTheory.Transcendence.Tensor.Diagonal.BoundCore.G.mul
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Params.B
OAI.NumberTheory.Transcendence.Tensor.Flat.Cap.Code.Vec
OAI.NumberTheory.Transcendence.Tensor.Flat.widthFactor
One u_3
Prod.mk u_1 u_1,u_2^
RCLike.toInnerProductSpaceReal 0
Real.instSupSet
Real.locallyFinite_volume
RingHomClass.toAddMonoidHomClass 0 0 0
Semifield.toCommSemiring u_2
Set.Ioo u_1
Set.instDistribLattice u_1
Sigma.instFintype 0 0
Sigma.mk u_2 u_1
SubsemiringClass.toNonAssocSemiring._proof_5 u_2 u_1
Subtype.property u_1+
UniformSpace.to_regularSpace u_1
WithTop.not_top_le_coe u_1
_private.Mathlib.Algebra.Group.Int.Defs.0.Int.instIsAddTorsionFree._proof_1
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SocketCharge.0.OAI.NumberTheory.Transcend\
ence.Tensor.Diagonal.socketCharge_sparse._simp_1_1 0
iSup 0 u_1+
iSup u_1 0
instDecidableOr
instDistribLatticeOfLinearOrder u_2
instZeroAdditiveOfOne u_3
mul_eq_zero_of_left v
wittStructureRat._proof_1
*u_2
*w+
AbsoluteValue.ne_zero 0 0
AddGroup.toAddCancelMonoid._proof_3 u_1
AddRightCancelSemigroup.toIsRightCancelAdd 0
AddZero.toZero 0
CauSeq.Completion.Cauchy.field 0 0
CommRing.toCommSemiring u
CommRing.toCommSemiring u_3
Complex.instRCLike
Continuous.mul_const 0 0
DFunLike.coe 0+,u_2^,u_3^ u_2 u_3
DFunLike.coe u+ u+ u+
DFunLike.congr_fun u_1+ u_1+ 0+
Equiv.symm u_1 u_2
EquivLike.toFunLike 0+,u_2^,u_3^ u_2 u_3
Field.toSemifield u_4
Filter.instMembership u_1
Finset.sup 0 u_1
HEq.refl 0
Ideal.Quotient.commRing 0
InvolutiveInv.toInv 0
IsIntegral 0 0
IsOrderedCancelAddMonoid.toAddLeftReflectLT 0
List.getElem?_eq_getElem u_1
Matrix.vecCons 0
NNReal.instTopologicalSpace
Nat.cast_succ u_1
Nat.instAddCancelCommMonoid._proof_1
OAI.NumberTheory.Beal.Cone.Body.shift
OAI.NumberTheory.Beal.Cone.Leg.atSite
OAI.NumberTheory.Beal.Cone.Proof.tail
OAI.NumberTheory.Beal.Cone.up
OAI.NumberTheory.Beal.PowerPrice.Rig.leg
OAI.NumberTheory.Beal.PowerPrice.Rig.top
OAI.NumberTheory.Beal.Width.Setup
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.State
OAI.NumberTheory.Transcendence.Tensor.Diagonal.BoundCore.G.b
OAI.NumberTheory.Transcendence.Tensor.Diagonal.BoundCore.G.n
OAI.NumberTheory.Transcendence.Tensor.Diagonal.BoundCore.G.t
OAI.NumberTheory.Transcendence.Tensor.Diagonal.BoundCore.R_mul
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Loom.Inputs._proof_1
Polynomial.semiring u
Rat.den
Real.borelSpace
Real.exp_eq_exp
Real.instCommMonoid
RingHom.map_mul u_2 u_1
Semifield.toCommSemiring u_4
SemilatticeSup.toMax 0+
Semiring.toMonoidWithZero 0
ShortFLT.Arith.toNat_cases
Sigma.fst 0 0+
Sigma.snd 0 0+
Subsemiring.comap._proof_4 u_1 u_1
_private.OAI.NumberTheory.Transcendence.Tensor.Layout.Restrictions.0.OAI.NumberTheory.Transcenden\
ce.Tensor.Layout.sum_shared_kernel._simp_1_2 u_1 u_4
congr_arg_heq u_2+ 0+
continuous_fst u_1 u_1
dite_eq_left 0+
instOfNatAtLeastTwo 0
ite_cond_congr u+
ite_eq_left_of_eq_true u_1+
pow_mul 0
sq_pos_of_pos 0
sup_of_le_right 0+
AbsoluteValue.abs._proof_2 0
AddCommMonoid.toAddMonoid u_9
AddGroupWithOne.toAddMonoidWithOne u_1
AddZeroClass.toAddZero u_8
Bool.ne_false_of_eq_true
Complex.exp_zero
Complex.instIntCast
DFunLike.coe 0+,u_1^ u_1 u_1
DFunLike.coe u_1+,u_4+^ u_4+ u_1+
DistribLattice.toLattice u_4
DistribMulAction.toMulAction 0 u_1
DivInvMonoid.toDiv 0
Eq u_1+,u_2+^
Eq.congr_left 0+
Equiv u_1 u_1
Equiv.instEquivLike u_1 u_1
Equiv.instEquivLike u_4+ u_1+
Equiv.swap u_1
EquivLike.toFunLike 0+,u_1^ u_1 u_1
EquivLike.toFunLike u_1+,u_4+^ u_4+ u_1+
Exists.intro 0+
Filter.atTop.isCountablyGenerated 0
Fin.ne_of_gt
Fin.succ
Finset.notMem_empty 0
Finset.sup' 0 0
IsDedekindDomain.HeightOneSpectrum.asIdeal u_1
IsStrictOrderedRing u_4
LE u_1
Lattice.toSemilatticeInf u_4
LinearOrder u_4
MeasureTheory.Measure.cofinite._proof_2 u_1
MeasureTheory.SimpleFunc u_2 u_1
MulZeroClass u_1
Multiset 0
Nat.dvd_of_mod_eq_zero
Nat.find
Nat.instIsStrictOrderedRing
Nat.instNeZeroSucc
Nat.zero_le
NegZeroClass.toNeg u_1
OAI.NumberTheory.Beal.Calibration.Rebate.active
OAI.NumberTheory.Beal.Calibration.Taper.tintWin._proof_1
OAI.NumberTheory.Beal.Jets.Red
OAI.NumberTheory.Beal.ProbeCalculus.Probe
OAI.NumberTheory.Beal.ProbeCalculus.Saturation.Chart.C
OAI.NumberTheory.Beal.Width.Setup.aux
OAI.NumberTheory.Transcendence.Arith.FinPlace.comap 0 0
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Params.L
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.patchBits
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Recut.terminals
OAI.NumberTheory.Transcendence.Tensor.Layout.map
OrderDual.instOrderBotOfOrderTop u_1
OrderTop u_1
PUnit.fintype 0
Polynomial.module u_1 u_1
Rat.instNatCast
Real.cauchy
Real.decidableEq
RingCon.instCompleteLattice._proof_9 v
RingHom.id u_1
SemilatticeInf.toPartialOrder u_4
SeminormedAddGroup.toNorm u_1
Set.sInter u_1
ShortFLT.Arith.field u_2
ShortFLT.Arith.field u_4
Sigma.fst u 0
UniformSpace.Completion.instNormedFieldOfCompletableTopField._proof_19 0
_private.Mathlib.Order.WithBot.0.WithBot.le_bot_iff._simp_1_3 u_1
_private.Mathlib.Topology.UniformSpace.Real.0.Real.instCompleteSpace._simp_1 u_1 u_2
iSup u_1 u_2+
implies_congr 0 0
instDistribLatticeOfLinearOrder u_4
instOfNatPNatOfNeZeroNat._proof_1
mul_inv_cancel₀ u_1
*u_7+
*u_8+
AddCancelCommMonoid.toAddCancelMonoid._proof_1 0
AddMonoid.toAddZeroClass u_4
Additive.subNegMonoid u_1
Cardinal u,v^
Classical.arbitrary 0+
CommRing u_4
CompleteLinearOrder.toConditionallyCompleteLinearOrderBot u_1
ConditionallyCompleteLinearOrderBot.toConditionallyCompleteLinearOrder u_1
DFunLike.coe 0+,u_2^,u_1^ u_1 u_2
DFunLike.coe u_3+,u_2+^ u_2+ u_3+
DFunLike.congr_arg u_1+ u_1+ 0+
DFunLike.congr_fun u_2+ u_2+ u_2+
DivInvMonoid u_1
ENNReal.instAddCommMonoidWithOne
Eq.refl u_1
Equiv.instEquivLike u_2+ u_3+
Equiv.swap u_1+
EquivLike.toFunLike 0+,u_2^,u_1^ u_1 u_2
EquivLike.toFunLike u_3+,u_2+^ u_2+ u_3+
Finset.image u_1 u_2
Finset.univ u_1
Fintype.expect_const 0 0
Function.update u_2+ u_1+
HEq u_2
Ideal.Quotient.mk u_1
Ideal.Quotient.semiring u_1
Int.instAddLeftMono
Int.instRing
LinearMap.map_smul 0 0 0
LinearOrderedCommMonoidWithZero.toIsBotZeroClass 0
Matrix.one_apply 0 0
MeasureTheory.SimpleFunc.instFunLike u_2 u_1
Monoid.toMulOneClass u_2
MulOneClass.toMulOne u_2
Multiset.instAdd u_1
Nat.cast_add 0
NormedField.toField u_2
OAI.NumberTheory.Beal.Band.scale
OAI.NumberTheory.Beal.Calibration.SweepData.tags._proof_1
OAI.NumberTheory.Beal.Calibration.instDecidableEqCoord
OAI.NumberTheory.Beal.Degree.Scene.plus._proof_1
OAI.NumberTheory.Beal.ScaledModel.series
OAI.NumberTheory.Beal.WindowPrice.Win.rms
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.N
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.T
Option.map₂ u_2 u_3 u_1
Ordering
PUnit 0+
PartialOrder.toPreorder u_3
Pi.addCommMonoid 0+ 0
Polynomial.natDegree u
Polynomial.semiring._proof_15 u
Prod.mk u_3 u_4
QuotientAddGroup.Quotient.addCommGroup._proof_1 u_1
Real.normedField._proof_5
Ring.toNonAssocRing u_1
Set.Ioo 0
SetRel u_1 u_2
ShortFLT.Arith.ring u_5
_private.Mathlib.Data.Nat.Cast.NeZero.0.NeZero.one_le._proof_1_1
_private.Mathlib.LinearAlgebra.Basis.Cardinality.0.union_support_maximal_linearIndependent_eq_ran\
ge_basis._simp_1_4 0+
_private.Mathlib.Order.Lattice.Nat.0.Nat.iSup_lt_succ._simp_1_1
_private.OAI.NumberTheory.Beal.ProbeCalculus.ProbeBasic.0.OAI.NumberTheory.Beal.ProbeCalculus.Wor\
ld.has_mk_tr._simp_1_1
_private.OAI.NumberTheory.Beal.Segre.Thermal.0.OAI.NumberTheory.Beal.Segre.Mesh.trial._proof_2
_private.OAI.NumberTheory.Beal.WindowPrice.Existence.0.OAI.NumberTheory.Beal.WindowPrice.Pool.sca\
ledWarm
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SeparatorProgress.0.OAI.NumberTheory.Tran\
scendence.Tensor.Diagonal.Separator.layer._simp_1_2
abs_of_pos 0
congr_arg_heq u_1+ u_1+
eq_self u_1+
heq_of_eq 0+
iff_of_false
iff_of_true
implies_congr_ctx
instDecidableFalse
instIsTopologicalAddGroupReal
inv_inv 0
lt_iff_lt_of_le_iff_le 0 0
lt_of_lt_of_eq 0
min_le_right 0
mul_eq_zero_of_left u_3
nhds u_2
or_congr
sub_eq_zero_of_eq 0
AddMonoidHom.map_add u_2 u_1
AddZero.toZero u_8
Additive.addGroup u_3
Additive.preorder u_1
AlgebraicClosure.Vars u
CommMonoid.toMonoid u_2
CommRing w
CompleteLinearOrder.toCompleteLattice u_1
Complex.continuous_ofReal
Complex.ext
ConditionallyCompleteLattice.toLattice u_1
DFinsupp.toFun u_1 u_2
DFinsupp.toFun u_1 u_3
DFunLike.coe 0+,u_3^,u_2^ u_2 u_3
Dist.dist u_2
ENNReal.instLinearOrder
ENNReal.instTopologicalSpace
Eq u_2+,u_3+^
Eq.ndrec 0 u_2+
Eq.symm u_1
Equiv.symm u_3 u_2
EquivLike.toFunLike 0+,u_3^,u_2^ u_2 u_3
EuclideanDomain u
EuclideanDomain.toCommRing u
Exists.casesOn 0+
Field.toCommRing u_3
Field.toCommRing u_5
Field.toSemifield u
Filter.Tendsto 0 u_1
Filter.Tendsto 0 u_2
Finset.Nonempty 0
Finset.mem_erase_of_ne_of_mem 0
Finset.mem_singleton u_1
Finset.sum 0 0+
Finset.sum 0 u_1
Finsupp u_1 u_8
Finsupp.erase u_1 u_2
Function.comp 0+ u_1+ u_2+
Function.comp u_1 u_3 u_2
Function.eq_update_iff u_2+ u_3+
Function.invFun u_1+ u_2+
Group u_3
HAppend.hAppend 0 0 0
HAppend.hAppend u_1 u_1 u_1
Iff.rfl
IsDedekindDomain.HeightOneSpectrum.isPrime u_1
List.cons_ne_nil 0
MeasureTheory.SimpleFunc.range u_3 u_1
MeasureTheory.sigmaFinite_of_locallyFinite 0
Monoid.toMulOneClass u_4
MulOneClass.toMulOne u_4
Multiplicative u_4
Nat.instOne
NontriviallyNormedField.toNormedField u_2
OAI.Combinatorics.WeakComposition
OAI.NumberTheory.Beal.Calibration.SweepData.noise._proof_1
OAI.NumberTheory.Beal.Calibration.SweepData.tags._proof_2
OAI.NumberTheory.Beal.Calibration.Taper.tint._proof_4
OAI.NumberTheory.Beal.Gauss.Zoom.mean
OAI.NumberTheory.Beal.Jets.Fontaine.A
OAI.NumberTheory.Beal.Profile.logHaar
OAI.NumberTheory.Beal.ScaledModel.const_testPrice
OAI.NumberTheory.Beal.Width.Low.k
OAI.NumberTheory.Beal.Width.Low.len
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Price.pay_mul
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.CutDeck.Catalog.back
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.CutDeck.toDeck
OfNat.ofNat u
OrderDual.instMulZeroClass u_1
OrderDual.instSemilatticeSup u_1
Polynomial u_3
Polynomial.commRing u_3
PseudoMetricSpace.toDist u_2
Real.decidableLE
Real.instMin
Real.instOne
Real.log_zero
RingCon.instCompleteLattice._proof_10 u
Semifield.toCommSemiring u
SemilatticeInf u_1
SemilatticeInf.toPartialOrder u
Semiring.toMonoid u_4
Set.eq_of_subset_of_subset u_1
Set.iUnion u_1 0
Set.image_mono u_1 u_2
Set.instEmptyCollection u_2
Set.instLE u_2
SetRel.preimage u_1 u_2
SubNegMonoid.toSub u_2
WithBot.instOrderBot._proof_2 u_1
WithTop.instOrderTop._proof_2 u_1
ZMod.instField
Zero u_3
_private.Init.Data.Nat.Lemmas.0.Nat.succ_mod_succ_eq_zero_iff._simp_1_1
_private.Mathlib.Algebra.Order.Nonneg.Ring.0.Nonneg.orderedSub._simp_1 0
_private.Mathlib.Topology.Inseparable.0.Topology.IsInducing.specializes_iff._simp_1_2 u v
_private.OAI.NumberTheory.Beal.Calibration.SweepNoise.0.OAI.NumberTheory.Beal.Calibration.SweepDa\
ta.resPrime_ne
_private.OAI.NumberTheory.Beal.Width.Step.0.OAI.NumberTheory.Beal.Width.Run.independent._proof_1
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SocketCharge.0.OAI.NumberTheory.Transcend\
ence.Tensor.Diagonal.socketCharge_le_iff._simp_1_2
div_eq_mul_inv 0
forall_prop_decidable
instHSub u_2
min_choice 0
mul_eq_zero_of_left u_2
ne_zero_of_eq_one 0
not_or_intro
or_iff_right
secondCountableTopologyEither_of_left 0 0
*u_6+
AddCommMonoid.toAddMonoid u_4
AddMonoid.toAddZeroClass u_3
AddMonoidHom.toMultiplicative._proof_4 0+ 0+
AlternatingMap.instSMul u_1 u_2 u_3 u_4 0
BoundedOrder.toOrderBot u_1
CStarAlgebra.toNormedRing 0
CommCStarAlgebra.toCStarAlgebra 0
CommMonoid.toMonoid u_10
CommRing.toCommSemiring u_2
CompleteAtomicBooleanAlgebra.toCompleteBooleanAlgebra u_2
CompleteBooleanAlgebra.toCompleteDistribLattice u_1
CompleteBooleanAlgebra.toCompleteDistribLattice u_2
CompleteDistribLattice.toFrame u_1
CompleteDistribLattice.toFrame u_2
Complex.instOne
Complex.norm_I
ContinuousLinearMap.funLike u_3 u_3 u_2 u_1
DFunLike.coe 0+,u_1^,u_4^ u_1 u_4
DFunLike.coe 0+,u_1^,u_4^ u_4 u_1
DFunLike.coe 0+,u_3^,u_2^ u_3 u_2
DFunLike.coe 0+,u_4^,u_1^ u_1 u_4
DFunLike.coe 0+,u_4^,u_1^ u_4 u_1
DFunLike.coe u_2+ u_2+ u_2+
DFunLike.coe u_2+,u_3+^,u_4+^ u_2+,u_4+^ u_3+
DFunLike.congr_arg 0+ 0+ 0+
DFunLike.congr_fun u_1+,u_2+^ u_2+ u_1+
DistribLattice.toLattice u
DivInvMonoid.toDiv u_1
ENNReal.coe_rpow_of_ne_zero._simp_1
ENNReal.instOrderTop
ENNReal.toReal
Eq u_10+
Equiv u_2 u_4
Equiv u_4 u_2
Equiv.symm u_1 u_4
Equiv.symm u_4 u_1
EquivLike.toFunLike 0+,u_1^,u_4^ u_1 u_4
EquivLike.toFunLike 0+,u_1^,u_4^ u_4 u_1
EquivLike.toFunLike 0+,u_3^,u_2^ u_3 u_2
EquivLike.toFunLike 0+,u_4^,u_1^ u_1 u_4
EquivLike.toFunLike 0+,u_4^,u_1^ u_4 u_1
Exists u_3+
Field u_3
Fin.ext
Finset.Nat.instHasAntidiagonal
Finset.decidableMem u_2
Finset.sum_insert u_1 0
Finsupp u_1 0
Finsupp.update._proof_3 u_2 u_1
Fintype.sum_prod_type 0 0 0
Function.update 0+ 0+
HSMul.hSMul 0 u_2,u_3^,u_4^ u_2,u_3^,u_4^
HSub.hSub u u u
HSub.hSub u_3 u_3 u_3
Ideal.primeCompl u_1
Int.lt_or_le
Int.mul_ne_zero
Int.zero_lt_one
IntermediateField.botEquiv._proof_1 u_2
LT u_1
List.length u_1
List.toFinset u_2
MeasureTheory.setToFun_undef u_1 u_2 u_3
Monoid.toMulOneClass u_10
MulOneClass.toMulOne u_10
Multiplicative u_3
Multiset.card 0
NNReal.instZero
NNReal.measurableSpace
Nat.add_sub_cancel
Nat.decidableForallFin
Nat.findGreatest
Nat.instIsDomain
Nat.instLinearOrderedCommMonoidWithZero
Nat.instStarOrderedRing
Nat.instStarRing
Ne.symm u_1+
OAI.NumberTheory.ABC.Witt.W.instCommRing 0
OAI.NumberTheory.Beal.Band.lid_of_mem
OAI.NumberTheory.Beal.Band.lid_of_notMem
OAI.NumberTheory.Beal.Cone.Sector
OAI.NumberTheory.Beal.Cone.Sector.mass
OAI.NumberTheory.Beal.Cut.I
OAI.NumberTheory.Beal.Jets.Prism
OAI.NumberTheory.Beal.NeutralSubstitution.Aux.D
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.instMax
OAI.NumberTheory.Beal.ProbeCalculus.World.sees_read
OAI.NumberTheory.Beal.Rate.Ladder.L
OAI.NumberTheory.Beal.Width.Low.v
OAI.NumberTheory.Beal.Width.Low.ι
OAI.NumberTheory.Beal.WindowPrice.Mux.Schedule.Run.base._proof_4
OAI.NumberTheory.Beal.WindowPrice.Win.cut
OAI.NumberTheory.ExtendedRiemannHypothesis.ColdPrice.Sample.av
OAI.NumberTheory.Transcendence.Arith.Emb.place u_1
OAI.NumberTheory.Transcendence.Tensor.Diagonal.BoundCore.G.c
OAI.NumberTheory.Transcendence.Tensor.Flat.Cap.ins
OAI.NumberTheory.Transcendence.Tensor.Flat.Cap.price._proof_1
OfNat.ofNat u_2,u_3^,u_4^
One.toOfNat1 u_2
Option.some_ne_none 0
Or.resolve_left
Order.Frame.toHeytingAlgebra u_1
Order.Frame.toHeytingAlgebra u_2
OrderHom.instFunLike u_1 u_1
OrderHom.lfp u_1
OrderHom.mk u_1 u_1
OrderIso.addRight._proof_1 u
OrthonormalBasis u_1 0 0
PartialOrder u_1
PartialOrder.toPreorder 0+
Pi.single 0 0
Prod u_3 u_4
RCLike.ofReal u_1
Rat.den_nz
Real.cos_pi_div_two
Real.instAddRightCancelSemigroup
Real.instDivisionRing
Ring.toSemiring u_2
RingCon.instCompleteLattice._proof_10 u_1,u_2^
RingHom.map_one u_1 u_1
RingHom.map_pow u_1 u_1
RingHom.map_pow u_1 u_2
SemigroupWithZero.toSemigroup u_1
SeminormedAddGroup.toAddGroup u_1
Semiring.left_distrib u_1
Semiring.toModule 0
Semiring.toModule._proof_1 u_3
Semiring.toModule._proof_2 u_3
Semiring.toMonoid u_2
Set.Ico u_1
Set.image_mono u_2 u_1
Set.instCompleteAtomicBooleanAlgebra u_2
Set.instSDiff u_1
SetLike.coe u_2 u_2
ShortFLT.Arith.down_lt
Sigma 0 0
Submonoid.instSetLike u_1
TopologicalSpace.t2Space_of_metrizableSpace 0
UniformFun.ofFun._proof_1 u_2,u_4^ u_3
Zero.toOfNat0 u_2,u_3^,u_4^
_private.Init.Data.Nat.Bitwise.Lemmas.0.Nat.zero_lt_pow
_private.Mathlib.MeasureTheory.OuterMeasure.AE.0.MeasureTheory.ae_le_set._simp_1_1 u_1 u_3
_private.Mathlib.Topology.Separation.Regular.0.disjoint_nhdsSet_nhds._proof_1_2
_private.OAI.NumberTheory.Beal.Calibration.TreeDefinitions.0.OAI.NumberTheory.Beal.Calibration.Tr\
ee.Frame.slots_tensor._simp_1_5 u_1 u_2
abs u_1
algebraMap.coe_mul 0 0
algebraMap.coe_zero u_1 u_2
compl_le_compl u_1
compl_le_compl u_2
continuous_snd u_1 u_1
funext 0+ 0+
instDistribLatticeOfLinearOrder u
instHDiv u_1
instHSMul 0 u_2,u_3^,u_4^
instMulZeroOneClassOfSemiring 0
instNatPowNat
instPowNat 0
instSubNat
ite u_1
le_trans' 0
max_eq_right_of_lt 0
mul_div_cancel₀ 0
ne_of_gt 0
not_true_eq_false
rfl 0+
AbsoluteValue.comp._proof_1 0 0
AddAction.orbit u_2 u_1
AddAction.toAddSemigroupAction u_2 u_1
AddGroup.toAddCancelMonoid._proof_4 u_1
AddGroup.toSubtractionMonoid u_3
AddMonoid.toAddSemigroup u_2
AddMonoid.toAddZeroClass u_9
AddSemigroupAction.toVAdd u_2 u_1
AddZeroClass.toAddZero u_3
AddZeroClass.toAddZero u_4
Additive.addCommMonoid u_1
Additive.addZeroClass u_2
Algebra.id u_1
BddBelow u_1
Cardinal v,u^
Cardinal w,v^
CompleteLattice.toConditionallyCompleteLattice u_1
Complex.measurableSpace
ConditionallyCompleteLinearOrder u_1
ConditionallyCompletePartialOrderInf.toPartialOrder u_1
DFinsupp.mk' u_1 u_2
DFunLike.coe 0+,u_2^,u_3^ u_3 u_2
DFunLike.coe u_1,u_2^+ u_1+ u_2+
DFunLike.coe u_2,u_3^,u_4^+ u_2,u_3^+ u_4+
DFunLike.congr_fun u+ 0+ u+
DFunLike.congr_fun u_1+ u_1+ u_1+
DivInvMonoid.toMonoid u_2
ENNReal.coe_le_coe._gcongr_2
ENNReal.coe_ne_zero
ENNReal.coe_rpow_of_nonneg
Encodable.encode u_1
Eq u_3+,u_2+^
Eq w+
Eq.symm u_1+,u_2+^
Equiv.symm u_2 u_3
Equiv.symm u_2 u_4
Equiv.symm u_4 u_2
Equiv.trans u_2 u_1 u_3
Equiv.trans u_3 u_1 u_2
EquivLike.toFunLike 0+ 0+ 0+
EquivLike.toFunLike 0+,u_2^,u_3^ u_3 u_2
Exists.choose u_1+
Fin.instPartialOrder
Fin.zero_lt_one
Finset.mem_singleton_self 0
Finsupp u_2 u_3
Finsupp.mapRange.addMonoidHom._proof_1 0+ 0+
Finsupp.mk u_2 u_1
FractionalIdeal.definition._proof_2._@.Mathlib.RingTheory.FractionalIdeal.Basic.1107666208._hygCt\
x._hyg.2 u_1 u_2
Function.Embedding u_1+ u_3+
Function.Injective.eq_iff 0+ 0+
Function.update u_2 u_3
Group.toDivInvMonoid u_2
Ideal.Quotient.commRing u_1
Inhabited.default u_1+
Inner.inner u_1 u_2
Int.eq_of_mul_eq_mul_left
Int.instCommMonoid
IsLUB u_1
IsLeast u_1
IsOrderedAddMonoid.toAddRightMono 0
LE.le.trans u_1
Lattice.toSemilatticeInf u
LinearEquiv.automorphismGroup._proof_7 u_9
LinearOrder.toMax 0
List.cons_ne_nil u_1
Matrix.det 0 0
MeasureTheory.weightedSMul._proof_2 u_3
MonoidHom.map_one u_2 u_1
MulAction.toSemigroupAction 0 0
MulAction.toSemigroupAction 0 u_1
MulOneClass u_2
MulZeroClass.toMul u_1
Multiset.instPartialOrder._proof_4 0
Nat.Internal.Linear.Var
Nat.abs_cast 0
Nat.add_one_sub_one
Nat.cast_nonneg u_1
Nat.instAddCommSemigroup
Nat.instAddMonoid
Nat.instCommMonoid
Nat.mul_pos
Nat.odd_iff
Nat.one_le_cast._simp_1 0
Nat.sub_le
NatCast.natCast u_1
NonUnitalCommSemiring.toCommSemigroup 0
NonUnitalSemiring.toSemigroupWithZero u_1
NontriviallyNormedField u_1
NontriviallyNormedField.toNormedField u_1
NormalizedGCDMonoid.toGCDMonoid u_1
NormedField.norm_mul 0
NormedField.toNormedDivisionRing._proof_5 u_2
NumberField.discr._proof_1 u_1
OAI.NumberTheory.Beal.Cone.Body.backed
OAI.NumberTheory.Beal.Degree.Trial.Report.D
OAI.NumberTheory.Beal.Jets.Build.T
OAI.NumberTheory.Beal.Jets.Build.X
OAI.NumberTheory.Beal.Jets.Strip.val
OAI.NumberTheory.Beal.Jets.instCommRingOver
OAI.NumberTheory.Beal.ProbeCalculus.World.sees_comap
OAI.NumberTheory.Beal.Slot.mk
OAI.NumberTheory.Beal.Spectral.Flag.mat
OAI.NumberTheory.Beal.Spectral.Input.slot
OAI.NumberTheory.Beal.Spectral.theta
OAI.NumberTheory.Beal.Width.Low.Prefix
OAI.NumberTheory.Beal.Width.Low.instCommRingPrefix
OAI.NumberTheory.Beal.instCommRingModO 0
OAI.NumberTheory.ExtendedRiemannHypothesis.FlexPrice.val_eq_bot
OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.place
OAI.NumberTheory.Transcendence.Tensor.Diagonal.BoundCore.v
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Knit.Cfg.rows
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Recut.Capsule.packets u_2 u_1
OAI.NumberTheory.Transcendence.Tensor.Flat.log_two
OfNat.ofNat u_8
OrderDual.infSet u_1
OrderDual.instOrderBotOfOrderTop u
OrderDual.instOrderBotOfOrderTop u_2
OrderTop u
OrderTop u_2
OrthonormalBasis.instFunLike u_1 0 0
Pi.addCommGroup 0 0
Pi.commRing u_1 0
Polynomial.leadingCoeff_ne_zero u
Preorder u_2
Prod.ext u_1 u_1
Prod.fst u_1 u_1,u_2^
Prod.snd u_1 u_1,u_2^
Prod.snd u_3 u_4
Rat.instOfNat
Rat.normalize.congr_simp
Real.exp_ne_zero
Real.instAddCommSemigroup
Real.tan
RingCon.instCompleteLattice._proof_10 u_5
RingHom.map_add u_1 u_1
RingHom.map_one u_1 u_2
RingHom.map_one u_2 u_3
RingHomClass.toRingHom._proof_1 0 0 0
RingHomInvPair.ids u_9
Semigroup.toMul u_1
SemigroupAction.toSMul 0 0
SemigroupAction.toSMul 0 u_1
Semiring.toNonUnitalSemiring u_1
Set.Countable.toEncodable u_1
Set.instBoundedOrder u_1
Set.instDistribLattice._proof_1 0
Set.mem_insert 0
Set.range u_1 0+
ShortFLT.Arith.ring w
SubNegZeroMonoid.toNegZeroClass u_3
Subalgebra.map._proof_1 0 0 0
Subsemiring.comap._proof_4 u_1 u_2
SubtractionMonoid.toSubNegZeroMonoid u_3
Subtype.mk u_2+
SupSet u_1
TopologicalSpace u_1
TopologicalSpace u_2
Trunc.mk u_1+
Ultrafilter.toFilter 0
UniformFun.ofFun._proof_1 u_2,u_3^ u_4
Unique.instInhabited u_1+
WithBot.coe_le_coe._simp_2 u_1
Zero.toOfNat0 u_8
_private.Mathlib.Order.GaloisConnection.Defs.0.GaloisConnection._simp_2
_private.Mathlib.SetTheory.Cardinal.ENat.0.Cardinal.toENat._simp_3 u_1
_private.Mathlib.Topology.Separation.SeparatedNhds.0.separatedNhds_iff_disjoint._simp_1_4
_private.OAI.NumberTheory.Beal.Cone.Geometry.0.OAI.NumberTheory.Beal.Cone.half
_private.OAI.NumberTheory.Beal.Width.Step.0.OAI.NumberTheory.Beal.Width.Run.path._proof_1
_private.OAI.NumberTheory.Beal.Width.Step.0.OAI.NumberTheory.Beal.Width.Run.path._proof_2
_private.OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Envelope.Wire.0.OAI.NumberTheory.Extend\
edRiemannHypothesis.Envelope.Setting.wireBal
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SeparatorProgress.0.OAI.NumberTheory.Tran\
scendence.Tensor.Diagonal.Separator.sum_load._simp_1_2 u_1 u_4
add_le_add_left 0+
algebraMap.coe_mul u_1 u_2
congrArg u_1 0+
congrArg u_1 0+,u_1^
dite_eq_left u_1+
eq_comm_eq 0+
instLEFin
instLinearOrderedCommGroupWithZeroNNRat
ite_eq_left u_1+
le_iInf_iff._simp_1 u_1 u_4
lt_asymm 0
mul_eq_zero._simp_1 u_1
mul_pow 0
normalClosure.algHomEquiv._proof_3 0 0
not_and_of_not_right
not_false_eq_true
sup_le_sup_left 0+
sup_of_le_left 0+
*u_10+
*u_3
AbsoluteValue.map_neg 0 0
Add u_1
AddCommMonoid.toAddMonoid u_5
AddGroup.toAddCancelMonoid._proof_3 0
AddGroup.toAddCancelMonoid._proof_3 u
AddGroupWithOne.toIntCast 0
AddMonoidHom.comp._proof_1 0+ 0+ 0+
AddMonoidHom.comp._proof_2 0+ 0+ 0+
AddMonoidHom.ker u_1 u_3
AddMonoidWithOne.toAddMonoid u_1
Additive u_10
Additive.addCommMonoid u_10
Additive.subtractionMonoid u_1
AdicCompletion.liftRingHom._proof_8 u_1
AlgHomClass.toRingHomClass 0 0 0 0
Bool.fintype
Cardinal u_2
CommMonoid u_10
CommRing u_7
CommRing.toRing u_2
CommSemigroup.isCentralScalar 0
Complex.instCommSemiring
ConditionallyCompleteLattice u_1
Continuous.borel_measurable 0 0
DFinsupp.erase u_1 u_2
DFunLike.congr_fun u_1+ 0+ u_1+
DivisionMonoid u_1
DivisionSemiring.to_moduleIsTorsionFree u_1 u_2
DualNumber 0
EMetricSpace.metrizableSpace 0
ENNReal.instAddCommMonoid
ENNReal.instOrderBot
Eq.casesOn 0 0+
Eq.recOn u_1+ u_2+
Eq.refl u_2+,u_3+^
Eq.refl u_3+
Eq.trans u_2+
Equiv.smul_def u_2 u_1 u_3
Equiv.trans u_2 u_4 u_3
Equiv.trans u_3 u_2 u_4
Equiv.trans u_4 u_2 u_3
Field u_5
Filter u_2
Filter.Germ u_1 u_2
Fin.ne_of_lt
Finset.HasAntidiagonal.antidiagonal 0
Finset.inter_eq_right u_1
Finset.mem_erase u_1
Finset.mem_erase._simp_1 u_1
Finset.mem_filter._simp_1 u_1
Finset.mem_insert_self 0
Finset.mem_sdiff._simp_1 u_1
Finset.mem_union._simp_1 u_1
Finset.notMem_empty u_1
Finset.subset_univ u_1
Finset.sum_insert u_1 0+
FinsetCoe.fintype u_1
Finsupp.instFunLike u_2 u_3
Finsupp.single u_1 u_4
Function.Injective.eq_iff' 0+ 0+
Function.instFunLikeEmbedding u_1+ u_3+
GCDMonoid.gcd u_1
GroupWithZero.toDivInvMonoid u_1
HAdd.hAdd u u u
HPow.hPow u 0 u
Int.cast_ne_zero 0
Int.instIsStrictOrderedRing
Int.instPreorder
IntermediateField.botEquiv._proof_1 u_3
IsCoprime.symm u
IsDedekindDomain.HeightOneSpectrum.intAdicAbvDef._proof_1
IsFractionRing.to_map_ne_zero_of_mem_nonZeroDivisors 0 0
IsStrictOrderedRing.noZeroDivisors 0
LE.le u
LT.lt u
LT.lt.ne' u_1
LinearMap.map_smul u v u
List.append_left_inj 0
List.elem u_1
List.not_mem_nil 0
Matrix.cons_val_fin_one u_1
MeasureTheory.Content.apply_ne_top w
MeasureTheory.setToFun_eq u_1 u_2 u_3
MulActionHom.id._proof_1 u_4 0
MulOne.toOne u_10
MulOne.toOne u_2
MulRightMono u_1
Multiplicative.mul u_1
Nat.add_comm
Nat.ctorIdx
Nat.even_iff
Nat.instAddCommMonoidWithOne
Nat.instIsOrderedCancelAddMonoid
Nat.instLocallyFiniteOrder
Nat.instNonUnitalSemiring
Nat.le_succ_of_le
Nat.log
NonUnitalCommRing.toNonUnitalCommSemiring 0
NormedCommRing.toNormedRing 0
NormedSpace.toModule 0 0
OAI.NumberTheory.Beal.Band.lo
OAI.NumberTheory.Beal.Cone.Body
OAI.NumberTheory.Beal.Gauss.Zoom.thermalLab
OAI.NumberTheory.Beal.Jets.Fontaine.ring
OAI.NumberTheory.Beal.Rate.Ladder.L_pos
OAI.NumberTheory.Beal.WindowPrice.Mux.cost
OAI.NumberTheory.Beal.WindowPrice.System.W
OAI.NumberTheory.Transcendence.Arith.Place.abv u_1
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Price.pay_pow
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Knit.cost
OfNat.ofNat u_1,u_2^
OfNat.ofNat u_10
One.toOfNat1 u_10
One.toOfNat1 u_4
Option.some u_3
OrderDual.instPartialOrder u
OrderDual.instPreorder u
OrderTopology.to_orderClosedTopology 0
PartialOrder u
Pi.commMonoid 0 0
Pi.instZero 0 0
Pi.instZero u_1 u_2
Polynomial.C_0 u_1
Polynomial.Monic.leadingCoeff u
Preorder u
Preorder.toLT u
RCLike.zero_re u_1
Rat.instZeroLEOneClass
Real.ext_cauchy
Real.instConditionallyCompleteLinearOrder
Real.log._proof_1
Real.one_le_exp
Real.partialOrder._proof_3
RingHom.map_zero u v
Semiring.right_distrib u_1
Semiring.toModule._proof_1 u
Semiring.toOppositeModule 0
Set.Finite u_1
Set.fintypeInterOfLeft u_1
ShortFLT.Arith.orOf
ShortFLT.Arith.ring u_7
Sigma.instDecidableEqSigma 0 0
StarOrderedRing.toExistsAddOfLE 0
Subring.mul_mem 0
Subtype
Subtype.fintype u_1
Subtype.instLinearOrder._proof_7 u_1
TopologicalSpace u
TopologicalSpace.SecondCountableTopology.to_firstCountableTopology 0
TrivSqZeroExt.commRing 0 0
Ultrafilter u_1
UniformSpace.Completion.instAddCommGroup 0
Units.val 0
Zero.toOfNat0 u_1,u_2^
_private.Mathlib.Algebra.Polynomial.Monic.0.Polynomial.monic_X_pow_add_C._simp_1_2
_private.Mathlib.Algebra.Polynomial.Roots.0.Polynomial.roots_C_mul._simp_1_2 u
_private.Mathlib.Data.Nat.Log.0.Nat.log.go_aux._proof_1_1
_private.Mathlib.Topology.MetricSpace.Pseudo.Defs.0.PseudoMetricSpace.toPseudoEMetricSpace._simp_3
_private.Mathlib.Topology.NhdsSet.0.mem_nhdsSet_iff_forall._simp_1_3 u_1 u_2
_private.Mathlib.Topology.Separation.Regular.0.exists_mem_nhds_isClosed_subset._proof_1_2
_private.OAI.NumberTheory.Beal.PrimeEstimate.Main.0.OAI.NumberTheory.Beal.PrimeEstimate.pp
_private.OAI.NumberTheory.Beal.Width.Sphere.0.OAI.NumberTheory.Beal.Width.pack._proof_1
_private.OAI.NumberTheory.Beal.Width.Step.0.OAI.NumberTheory.Beal.Width.Run.independent._proof_8
_private.OAI.NumberTheory.Beal.Width.Step.0.OAI.NumberTheory.Beal.Width.Run.independent._proof_9
_private.OAI.NumberTheory.Beal.WindowPrice.Existence.0.OAI.NumberTheory.Beal.WindowPrice.Pool.fro\
zen
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PatchFinish.0.OAI.NumberTheory.Transcende\
nce.Tensor.Diagonal.Patch.phase
_private.OAI.NumberTheory.Transcendence.Tensor.WireGeometry.Crossing.0.OAI.NumberTheory.Transcend\
ence.Tensor.WireGeometry.log_pos
add_le_add_right 0+
by_contra
dvd_mul_of_dvd_left u_1
dvd_trans u_1
eq_false_intro
eq_self u_1
eq_sub_of_add_eq u_1
eq_sub_of_add_eq u_3
forall_const._simp_1 0
inf_comm u
instDecidableEqProd._proof_1 0 0
lt_of_lt_of_eq'' 0
map_isIntegral_int 0 0 0
mul_ite_zero 0
mul_left_comm 0
noConfusion_of_Nat 0+
nonpos_iff_eq_zero._simp_1 u_1
not_lt u_1
right_ne_zero_of_mul 0
AbsoluteValue.map_one u_1 u_2
AddCommGroup.toDivisionAddCommMonoid u_3
AddCommMagma.toAdd u_2
AddCommMonoid u_4
AddCommMonoid.toAddCommSemigroup u_2
AddCommSemigroup.toAddCommMagma u_2
AddGroup.instAddTorsor 0
AddGroup.instAddTorsor._proof_1 u_1
Additive.addMonoid u_3
AlgebraicClosure u
Bool.casesOn 0
Cardinal u
CharZero u_1
Classical.not_imp._simp_1
CommGroupWithZero.toGroupWithZero 0
CommMonoid.toMonoid u_4
CompleteSemilatticeInf.toPartialOrder u_1
Complex.commRing
ConditionallyCompletePartialOrder.toConditionallyCompletePartialOrderInf u_1
Continuous.tendsto' 0 0
DFunLike.coe 0+,u_1+^ u_1+ 0+,u_1+^
DFunLike.coe u_2+ u_2+ 0+
DFunLike.coe u_2+,u_1+^,u_3+^ u_2+ u_3+
DFunLike.coe u_3,u_4^+ u_3+ u_4+
DFunLike.coe_injective u_1+,u_2+^ u_1+ u_2+
DFunLike.congr_fun u+,w+^ w+ u+
DFunLike.congr_fun u_1+,u_4+^ u_1+ u_4+
Decidable.casesOn 0
DistribMulAction.toDistribSMul u_1 u_3
DistribSMul.toSMulZeroClass u_1 u_3
DivInvMonoid.toMonoid 0
DivisionMonoid.toDivInvMonoid 0
DivisionRing.toRing u_2
ENNReal.ofReal
Eq.refl 0++
Eq.symm u_6+
Equiv.symm_apply_apply u_1 u_3
Field.toDivisionRing u_2
Fin.mk
Fin.val_eq_of_eq
Finset u_3,u_5^
Finset u_5,u_3^
Finset.Nonempty u_3
Finset.biUnion u_2 u_1
Finset.biUnion u_3 u_1
Finset.filter 0
Finset.instEmptyCollection u_2
Finset.instSetLike u_5
Fintype 0
Fintype.sum_sum_type 0 0 0
Fintype.sum_unique 0 0
FunLike.distribSMul._proof_1 u_2,u_3^,u_4^ u_2,u_4^ u_3
Function.hasSMul 0 0 0
Function.update_of_ne 0+ 0+
GT.gt 0
GetElem.getElem u_1 0 u_1
HAdd.hAdd u_2,u_1^ u_2,u_1^ u_2,u_1^
HMul.hMul u_3 u_3 u_3
HPow.hPow u_2 0 u_2
HSMul.hSMul u_1 u_3 u_3
Ideal.span u_1
InnerProductSpace.gramSchmidt 0 u_1 u_1
Int.even_iff
Int.instNormMulClass
Int.instNormedCommRing
Int.instZeroLEOneClass
Int.odd_iff
IntermediateField.adjoin 0 0
IsDenseInducing.extend_eq u_2 u_3 u_1
IsLeftCancelAdd.addLeftReflectLE_of_addLeftReflectLT 0
IsOfFinAddOrder u_1
IsStrictOrderedRing.toMulPosStrictMono 0
LE.le u_3
LE.le.trans_lt u_1
LinearEquiv
LinearMap u_1 u_1 u_1 u_1
LinearMap.instFunLike u_1 u_1 u_1 u_1
List.bagInter u_1
List.cons 0
List.mem_cons_self 0
List.mem_cons_self u_1
Matrix.det u_1 0
MeasureTheory.AEEqFun.instNeg._proof_1 0
Membership.mem u u
Membership.mem u_5 u_5
Monoid u_3
MonoidHom.map_mul u_2 u_1
MonoidWithZeroHom.map_mul 0+ 0+
MulOne.toOne u_4
Multiplicative.commMonoid u_2
Multiplicative.commMonoid u_4
Multiset.notMem_zero 0
MvPowerSeries.instCommRing 0 u_1
Nat.add
Nat.add_sub_of_le
Nat.cast_ne_zero u_1
Nat.eq_add_of_sub_eq
Nat.eq_zero_of_zero_dvd
Nat.instMulZeroOneClass
Nat.one_dvd
Nat.pow
Nat.sub_eq_of_eq_add
Nat.zero_lt_of_lt
Nat.zero_lt_one
NeZero.charZero_one 0
Neg.neg u_2
NonUnitalNonAssocSemiring.right_distrib u_1
Nontrivial u_1
NontriviallyNormedField u_2
Norm.norm u_3
NormedField.toNormedDivisionRing._proof_5 0
NormedField.toNormedDivisionRing._proof_5 u_1
NumberField u_1
NumberField.RingOfIntegers.instIsFractionRing 0
NumberField.equivReindex._proof_2 u_1
OAI.NumberTheory.ABC.Witt.W.instFinite
OAI.NumberTheory.Beal.Band.hi
OAI.NumberTheory.Beal.Band.len
OAI.NumberTheory.Beal.Calibration.Rebate.slot
OAI.NumberTheory.Beal.Calibration.SweepData.noisy._proof_1
OAI.NumberTheory.Beal.Calibration.SweepData.noisy._proof_2
OAI.NumberTheory.Beal.Calibration.Tree.Frame.slots
OAI.NumberTheory.Beal.Cone.Fam.Sim._proof_1
OAI.NumberTheory.Beal.Cone.Fam.atom
OAI.NumberTheory.Beal.Cone.Fam.idx
OAI.NumberTheory.Beal.Cone.Fam.tpi
OAI.NumberTheory.Beal.Cone.PriceAt.int
OAI.NumberTheory.Beal.Cone.Sector.w
OAI.NumberTheory.Beal.Degree.Segre.sign
OAI.NumberTheory.Beal.Degree.Stage.h
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.raw
OAI.NumberTheory.Beal.ProbeCalculus.Raw.ofBody._proof_2
OAI.NumberTheory.Beal.Slot.band
OAI.NumberTheory.Beal.WindowPrice.Mux.Schedule.Run.send._proof_1
OAI.NumberTheory.Beal.WindowPrice.Mux.Schedule.Run.send._proof_2
OAI.NumberTheory.ExtendedRiemannHypothesis.logBot_eq_bot
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Menu.map._proof_3
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.fieldExponent
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Codec.len_bool
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.CutDeck.Desc.k
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.CutDeck.Exhibit.finite
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Recut.Stage.kit
OAI.NumberTheory.Transcendence.Tensor.Flat.Cap.μ._proof_2
OAI.NumberTheory.Transcendence.Tensor.Layout
OAI.NumberTheory.Transcendence.Tensor.wordType
OfNat.ofNat u_7
One.toOfNat1 u
Or.imp_right
OrderDual.instConditionallyCompleteLattice u_1
OrderDual.instLE u_1
OrderDual.instTopologicalSpace u
OrderIso.addLeft._proof_1 u
Ordering.gt
Ordering.isLE
Polynomial.C u
Polynomial.C_1 u
Polynomial.eval 0
Polynomial.monomial u_1
Polynomial.semiring._proof_14 u
PosMulStrictMono.toPosSMulStrictMono 0
PowerSeries u_1
Preorder u_3
Rat.instAddLeftMono
Rat.monoid
Real.instSub
Real.logb
Real.partialOrder._proof_6
Real.pi_div_two_pos
Real.zero_lt_one
RelEmbedding.natLT._proof_1 u_1
RingCon.instCompleteLattice._proof_9 u_3
RingHom u u
RingHom.congr_fun u u
RingHom.id 0
RingHom.instFunLike u u
RingHom.map_add u_2 u_1
RingHom.map_mul u_3 u_1
RingHom.map_zero u_1 u_1
SMulZeroClass.toSMul u_1 u_3
Seminorm.instOrderBot._proof_1 u_3 u_7
Semiring u_1
Semiring.toModule._proof_1 u_2
Semiring.toModule._proof_2 u
Semiring.toMonoid u_3
Set u
Set u_3
Set.Elem 0
Set.Finite.toFinset u_1
Set.indicator 0 0
Set.mem_insert_iff._simp_1 u_1
Set.mem_inter_iff._simp_1 u_1
Set.mem_range_self u_2 u_1+
Set.sdiff_eq u
SetLike.instMembership u_5 u_5
Setoid.completeLattice u_1
SubNegMonoid.toNeg 0
Subalgebra.algebra._proof_1 u_2 u_3
Submodule.Quotient.mk u_1 u_1
Submodule.map._proof_2 0 u_1 0 0
Subsemiring.comap._proof_4 u v
Subtype u_1+,u_3+^
Subtype.casesOn 0 u_1+
Subtype.val 0++
Ultrafilter.instMembershipSet u_1
UniformFun.ofFun._proof_1 u_3 u_4
ValuationSubring.isLocalRing 0
WithLp.ofLp u_2,u_1^
Zero.toOfNat0 u_7
_private.Init.Data.Nat.Div.Basic.0.Nat.le_div_iff_mul_le._simp_1_3
_private.Init.Data.Nat.MinMax.0.Nat.min_comm._simp_1_4
_private.Init.PropLemmas.0.forall_eq_apply_imp_iff._simp_1_1 0+ 0+
_private.Mathlib.Data.List.Sublists.0.List.mem_sublists'._simp_1_1 0
_private.Mathlib.LinearAlgebra.Finsupp.Supported.0.Finsupp.supported._simp_3 u_1 u_4
_private.Mathlib.SetTheory.Cardinal.ENat.0.Cardinal.toENat._simp_3 0
_private.Mathlib.Topology.MetricSpace.Pseudo.Constructions.0.Prod.pseudoMetricSpaceMax._simp_6 u_1
_private.Mathlib.Topology.Neighborhoods.0.isOpen_iff_nhds._simp_1_1 u_1
_private.Mathlib.Topology.Separation.Hausdorff.0.t2_iff_isClosed_diagonal._simp_1_2 u
_private.Mathlib.Topology.UniformSpace.Separation.0.SeparationQuotient.instUniformSpace._simp_3 \
u v
_private.OAI.NumberTheory.Beal.Bose.Measure.0.OAI.NumberTheory.Beal.LocalModel.BoseImpl.Radial.ν.\
_proof_2
_private.OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Movement.0.OAI.NumberTheory.ExtendedRie\
mannHypothesis.Price.log_card_nonneg
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.DSLGrid.0.OAI.NumberTheory.Transcendence.\
Tensor.Diagonal.RealizationLoom.bit
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.DSLGrid.0.OAI.NumberTheory.Transcendence.\
Tensor.Diagonal.RealizationLoom.col
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PatchDecoder.0.OAI.NumberTheory.Transcend\
ence.Tensor.Diagonal.Patch.Decoder.fork._simp_1_5 u_1 u_2
add_add_add_comm u_1
algebraMap.coe_mul u_3 u_2
algebraMap.coe_zero 0 0
and_comm
beq_iff_eq._simp_1 u_1
bot_unique 0+
congrArg 0+ u_1+
congrFun' u_1 0+
continuous_pow 0
dite_eq_right_of_eq_false u_1
div_le_iff₀ 0
div_mul_cancel₀ 0
funext u_1 u_2
ge_iff_le._simp_1 u_2
inner_self_eq_norm_mul_norm u_1 u_2
instAddENat
instHAdd u_2
instHAdd u_2,u_1^
instHSMul u_1 u_3
instNonemptyProd 0 0
isFiniteMeasureOnCompacts_of_isLocallyFiniteMeasure 0
ite_cond_congr u_2+
le_abs_self u_1
le_antisymm u_1
le_iff_le_iff_lt_iff_lt 0 0
le_of_eq_of_le u_1
le_of_le_of_eq u_1
lt_of_eq_of_lt 0
lt_of_lt_of_eq u_1
minpoly.rootsOfMinPolyPiType._proof_3 u_1
mul_eq_zero_of_right u_3
mul_eq_zero_of_right v
multiplicity 0
not_le_of_gt 0
not_lt_of_ge 0
not_or
of_decide_eq_self_eq_true 0+
of_decide_eq_true
or_self_iff
or_true
pow_ne_zero 0
sub_ne_zero_of_ne 0
sub_nonneg._simp_1 u
sup_comm u
sup_of_le_left 0
tsub_le_iff_right._simp_1 0
AddCommMonoid u_1
AddCommMonoidWithOne.toAddMonoidWithOne u_2
AddCommMonoidWithOne.toAddMonoidWithOne u_3
AddCon.lift._proof_2 0 0
AddGroup.toAddCancelMonoid._proof_4 0
AddGroup.toAddCancelMonoid._proof_4 u_2
AddMonoid.toAddZeroClass u
AddMonoidHom.comp._proof_1 0 0 0
AddMonoidHom.toIntLinearMap._proof_1 0 0
AddZero.toAdd u_2
AddZeroClass u_2
Additive.addCommSemigroup u_2
Additive.subtractionCommMonoid u_1
Algebra.TensorProduct.instCommRing 0 0 0
AlgebraNormClass.map_smul_eq_mul u_1 u_2 u_1
AlgebraicClosure 0
Bot.bot u_2
CommSemigroup u_2
CompleteLattice.toCompleteSemilatticeInf u_1
CompleteSemilatticeSup u_1
Complex.instNontrivial
Complex.ne_zero_of_re_pos
Complex.ofReal_ne_zero
ConditionallyCompleteLinearOrder.isCompact_Icc 0
ConditionallyCompletePartialOrderInf u_1
Convex.combo_self 0 0
DFunLike.coe u_1,u_2^+ u_2+ u_1+
DFunLike.coe u_2+ 0+ u_2+
DFunLike.coe u_2+,u_1+^ u_1+ u_2+
DFunLike.congr_arg u_1+ u_1+ u_1+
DFunLike.congr_fun u+,v+^ u+ v+
Decidable.byContradiction
Disjoint.notMem_of_mem_left u_1
DivisionCommMonoid u_1
DivisionRing.toDivInvMonoid 0
DivisionSemiring.to_moduleIsTorsionFree 0 0
ENNReal.instCanonicallyOrderedAdd
ENNReal.instCommSemiring._proof_12
ENNReal.instCommSemiring._proof_16
ENNReal.instLE
ENNReal.instPartialOrder._proof_6
ENNReal.one_ne_top
Eq u_5+
Eq.refl u_5+
Eq.refl v+
Eq.symm u_5+
Equiv.apply_eq_iff_eq 0+ 0+
Equiv.surjective u_1+ u_1+
Equiv.trans u_1 u_3 u_2
Equiv.trans u_2 u_3 u_1
Equiv.trans u_3 u_4 u_2
Filter.Tendsto 0 0
Fin.castLE._proof_1
Finset.Subtype.fintype 0
Finset.card_insert_of_notMem u_1
Finset.cons u_1
Finset.notMem_erase u_1
Finset.sub u_1
Finset.sum u_2 0
Finsupp.embDomain.match_1 u_2 u_1+
Finsupp.embDomain.match_1 u_2 u_3+
Finsupp.ext u_1 u_2
Finsupp.single_eq_of_ne u_1 u_2
Finsupp.support u_1 u_8
Function.update_apply_equiv_apply u_5+ u_3+ u_2+
HEq.refl u_1
HSMul.hSMul 0 u_2 u_2
HSMul.hSMul 0 v v
Ideal.quotientEquivAlgOfEq._proof_1 0 0
Iff.not_right
Int.cast_add 0
Int.instMul
Int.ofNat.noConfusion 0
IntermediateField.botEquiv._proof_1 u
IsTopologicalAddGroup.toContinuousAdd 0
LE.le 0+
LE.le.trans 0
LT.lt.le 0
Lean.Grind.nestedDecidable
LinearMap.mkContinuousOfExistsBound₂._proof_2 u_1 u_4
LinearOrder u
LinearOrder.toDecidableLE u_1
LinearOrder.toPartialOrder u
LinearOrderedCommGroupWithZero.toCommGroupWithZero 0
List.cons u_2
List.sum 0
Matrix.mulVec 0 0 0
Matrix.mulVecLin._proof_1 u_1 u_4
MeasurableMul.measurable_const_mul 0
MeasureTheory.IntegrableOn.integrable_indicator 0 0
MeasureTheory.Lp.simpleFunc.smul._proof_2 0
MeasureTheory.SimpleFunc.lintegral_mono_fun u_1
MeasureTheory.SimpleFunc.range u_2 u_1
MeasureTheory.lintegral_congr u_1
Membership.mem v v
Min.min u_2
Module.Basis.toMatrix_update u_2 u_2 u_1 u_3
Monoid.toMul u_1
MonoidHom.map_pow u_1 u_1
MulLeftMono u_1
MulPosReflectLE.toMulPosReflectLT 0
MulPosStrictMono.toMulPosReflectLE 0
MulRingNorm.ofAbsoluteValue._proof_3 0
Multiset.Pi.cons._proof_1 u_1
Multiset.count 0
Multiset.fintypeCoe 0
Multiset.mem_cons_self u_1
Multiset.notMem_zero u_1
MvPolynomial.C_pow 0 0
NNReal.instSemiring
Nat.decidable_dvd
Nat.div_eq_of_lt
Nat.instAtLeastTwoHAddOfNat
Nat.instCommSemiring
Nat.instIsCancelMulZero
Nat.le_add_left
Nat.lt_add_right
Nat.mod_lt
Nat.pow_le_pow_left
Nat.zero_lt_succ
Ne u_3+
Ne u_5+
Ne.isUnit 0
Ne.symm 0+
NegZeroClass.toNeg u_2
NoZeroDivisors.eq_zero_or_eq_zero_of_mul_eq_zero 0
NonAssocSemiring.toAddCommMonoidWithOne u_2
NonAssocSemiring.toAddCommMonoidWithOne u_3
Nonneg.floorSemiring._proof_1 u_3
Norm.norm u_2
NormedDivisionRing.norm_mul u_1
NormedDivisionRing.to_continuousInv₀ 0
NormedField.toNormedDivisionRing 0
NumberField.Embeddings.instFintypeRingHom u_1 0
NumberField.discr._proof_1 0
NumberField.instNontrivialRingOfIntegers 0
NumberField.to_charZero u_1
OAI.NumberTheory.Beal.Band.scale._proof_1
OAI.NumberTheory.Beal.Band.up_of_mem
OAI.NumberTheory.Beal.Calibration.Tree.Frame.h
OAI.NumberTheory.Beal.Calibration.Tree.Frame.slope
OAI.NumberTheory.Beal.Cone.Body.taps
OAI.NumberTheory.Beal.Degree.lcd
OAI.NumberTheory.Beal.Jets.Budget.alphabet
OAI.NumberTheory.Beal.Jets.Build.Q
OAI.NumberTheory.Beal.PrimeEstimate.width
OAI.NumberTheory.Beal.ProbeCalculus.Series
OAI.NumberTheory.Beal.ProbeCalculus.World.sees_bot._simp_1
OAI.NumberTheory.Beal.Rate.Ladder.Helper.eqToLe
OAI.NumberTheory.Beal.Spectral.BaseRows
OAI.NumberTheory.Beal.Spectral.Flag.α
OAI.NumberTheory.Beal.Spectral.Flag.β
OAI.NumberTheory.Beal.WindowPrice.Mux.Match.cost₀
OAI.NumberTheory.Transcendence.Arith.FinPlace.f._proof_1 u_1
OAI.NumberTheory.Transcendence.Arith.FinPlace.resPrime u_1
OAI.NumberTheory.Transcendence.Arith.Place.weight u_1
OAI.NumberTheory.Transcendence.Arith.instCharZeroClosureAt
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Raw.val
OAI.NumberTheory.Transcendence.Tensor.Diagonal.BoundCore.two_lt
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.CutDeck.Catalog.win
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Step.desc
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Kit.toKnit
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.Plane
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.Signal
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Recut.Starter.bits
OfNat.ofNat u_3,u_4^
Option.some 0
Or.intro_left
OrderDual.instConditionallyCompletePartialOrderSupOfConditionallyCompletePartialOrderInf u_1
OrderDual.instLinearOrder u
OrderDual.instPartialOrder u_1
OrderDual.instSemilatticeInf u
OrderDual.instSemilatticeSup u
Ordering.eq
Ordering.lt
PUnit.instUnique 0+
PartialOrder u_2
Pi.addCommMonoid 0 0+
Pi.instAdd u_2 u_1
Pi.module 0 0 0
Polynomial u_2
Polynomial.aeval_mul u_1 u_2
Polynomial.natDegree_eq_of_degree_eq_some u
Prod.ext u_1 u_2
Rat.instMul
Rat.instPreorder
Real.cauchy_zero
Real.instDivInvMonoid
Real.instSupSet._proof_1
Real.two_le_pi
RingCon.instCompleteLattice._proof_9 u
RingHom.congr_arg 0 0
RingHom.map_add u_1 0
RingHom.map_one u v
RingHom.map_one u_2 u_1
RingHom.map_zero u_2 u_1
SemilatticeInf u
SemilatticeInf.toMin u_2
SemilatticeSup u
Semiring.right_distrib u
Semiring.toModule._proof_2 u_2
Set.Finite.exists_finset_coe u_1
Set.Subset.trans u_2
Set.eq_of_subset_of_subset u_2
Set.iUnion u_1 u_2+
Set.inclusion u_1
Set.mem_range_self 0 0+
Set.preimage u_1 u_1
SetCoe.ext 0
SetLike.coe_mem u_1 u_1
Setoid.r u_1+
Sigma.fst u_1 u_4
SubNegMonoid.toSub u_3
Submodule.hasQuotient u_1 u_1
Submodule.map._proof_2 u_2 u_1 u_1 u_1
Subsemiring.comap._proof_2 u_1 u_2
Subsemiring.comap._proof_4 u_2 u_1
Subsemiring.comap._proof_4 u_2 u_2
Subsemiring.comap._proof_4 u_2 u_3
SubtractionCommMonoid.toSubtractionMonoid u_3
Subtype.fintype._proof_1 0
Subtype.fintype._proof_1 u_1
SummationFilter u_1
TensorProduct.mapBilinear._proof_2 u_1 u_2 u_3
TensorProduct.mapBilinear._proof_2 u_3 u_2 u_1
TopologicalSpace u_3
True.intro
Ultrafilter 0
UniformFun.ofFun._proof_1 u_1 u_1
UniformSpace.Completion 0
UniformSpace.Completion.continuous_map₂ u_1 u_1 u_1 u_1
UniformSpace.Completion.instAddMonoid._proof_2 u_1
WithTop.coe_ne_top u
WithZero.decidableLE._proof_4 u_1
WittVector u_1
WittVector.instCommRing u_1
Zero u_4
Zero u_8
Zero.toOfNat0 u_3,u_4^
_private.Mathlib.Data.ENat.Basic.0.ENat.toNat_eq_iff._simp_1_1
_private.Mathlib.Data.Multiset.Fintype.0.Multiset.instFintypeElemProdNatOfPredLtSndCountFst._simp\
_8
_private.Mathlib.LinearAlgebra.Finsupp.Supported.0.Finsupp.supported._simp_3 u_4 u_1
_private.Mathlib.LinearAlgebra.Span.Defs.0.Submodule.span_zero_singleton._simp_1_1 u_1 u_2
_private.Mathlib.MeasureTheory.Function.SimpleFuncDenseLp.0.MeasureTheory.Integrable.induction._s\
imp_1_1 u_1 u_5
_private.Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic.0.intervalIntegrable_const_iff._si\
mp_1_1 u_3
_private.Mathlib.Order.Interval.Finset.Basic.0.Finset.Iio_insert._simp_1_1 u_1
_private.Mathlib.Order.LiminfLimsup.0.Filter.HasBasis.liminf_eq_ite._simp_1_1 u_1
_private.Mathlib.Order.WithBot.0.WithBot.le_bot_iff._simp_1_3 u
_private.Mathlib.RingTheory.DedekindDomain.IntegralClosure.0.FiniteDimensional.exists_is_basis_in\
tegral._simp_1_1 u_1 u_2
_private.Mathlib.RingTheory.WittVector.IsPoly.0.WittVector.oneIsPoly._simp_3
_private.Mathlib.Topology.Inseparable.0.Topology.IsInducing.specializes_iff._simp_1_2 u_1 u_1
_private.Mathlib.Topology.Maps.Basic.0.Topology.IsInducing.dense_iff._simp_1_1 u v
_private.Mathlib.Topology.MetricSpace.HausdorffDistance.0.Metric.infEDist_lt_iff._simp_1_2 u_1 u_3
_private.Mathlib.Topology.Order.Basic.0.tendsto_order._simp_1_2 u_1 u_2 u_4
_private.Mathlib.Topology.Order.Basic.0.tendsto_order._simp_1_3 u_1 u_2
_private.Mathlib.Topology.UniformSpace.Basic.0.uniformity_hasBasis_open_symmetric._simp_1_1
_private.OAI.NumberTheory.Beal.Calibration.TreeSelect.0.OAI.NumberTheory.Beal.Calibration.Tree.Ru\
n.log_freq
_private.OAI.NumberTheory.Beal.Jets.FontaineWitt.0.OAI.NumberTheory.Beal.Jets.WittBuild.seq._proo\
f_2
_private.OAI.NumberTheory.Beal.PrimeEstimate.Inversion.0.OAI.NumberTheory.Beal.PrimeEstimate.weig\
ht
_private.OAI.NumberTheory.Beal.Segre.Thermal.0.OAI.NumberTheory.Beal.Segre.half_mem
_private.OAI.NumberTheory.Transcendence.Arith.Place.Value.0.OAI.NumberTheory.Transcendence.Arith.\
valuationOf._proof_1 0
_private.OAI.NumberTheory.Transcendence.Shared.Batcher.0.OAI.NumberTheory.Transcendence.Batcher.p\
hases_fold._simp_1_6
_private.OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Wick.0.OAI.NumberTheory.Transcendenc\
e.Shared.SpectralBooks.Fermion.annihilation_mul_creation._simp_1_2 u_1
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.DSLGrid.0.OAI.NumberTheory.Transcendence.\
Tensor.Diagonal.LoomGrid.start
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.DSLGrid.0.OAI.NumberTheory.Transcendence.\
Tensor.Diagonal.LoomGrid.terminal
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.HostCargo.0.OAI.NumberTheory.Transcendenc\
e.Tensor.Diagonal.Host.Cargo.total_at_cut._simp_1_1 u_1
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.HostNetwork.0.OAI.NumberTheory.Transcende\
nce.Tensor.Diagonal.Host.Shift.source_test
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseBRows.0.OAI.NumberTheory.Transcenden\
ce.Tensor.Diagonal.Recut.Stage.tokens_iff._simp_1_1 0+ 0+ 0+
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseBRows.0.OAI.NumberTheory.Transcenden\
ce.Tensor.Diagonal.Recut.Starter.wt_easy._simp_1_2
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SocketCharge.0.OAI.NumberTheory.Transcend\
ence.Tensor.Diagonal.socketCharge_sparse._simp_1_1 u_1
bot_unique 0
congrArg u_2 0+
congr_arg_heq u+ 0+
congr_arg_heq u_2+,u_3+^ u_1+
congr_arg_heq u_3+ 0+
congr_arg_heq u_5+ 0+
exists_exists_and_eq_and._simp_1 u_1 u_2
forall_congr 0+
ge_iff_le._simp_1 u_1
iSup_neg 0
id 0+
iff_false_right
inf_of_le_right u_1
instCompleteSemilatticeInfOrderDualOfCompleteSemilatticeSup u_1
instDecidableEqProd 0 0
instDistribSMul._proof_1 u_1
instFiniteAlgHomOfFinite u_2 u_1 u_1
instHMul u_2
instHSMul 0 0+
instHSub u_3
instInhabitedTrue
instNonemptyOfInhabited 0
instPreorderENat
instTopologicalSpaceMultiplicative u_1
inv_eq_one_div 0
inv_ne_zero 0
inv_smul_smul₀ 0 u_1
ite_cond_congr u_4+
ite_eq_right_of_eq_false u_1+
le_sup_right u_1
left_ne_zero_of_mul 0
lt_of_le_of_ne 0
lt_of_lt_of_eq u_3
lt_of_lt_of_le' 0
max_eq_left_of_lt 0
max_lt_iff._simp_2 u_1
measurable_fst 0 0
measurable_snd 0 0
mem_nonZeroDivisors_of_ne_zero 0
mul_eq_zero_of_right u_2
mul_le_mul_left 0
ne_of_eq_of_ne u_1+
ne_zero_of_eq_one u
one_div u_1
one_ne_zero' 0
pow_eq_zero_iff._simp_1 0
pow_succ u_1
pow_succ' u_1
rfl u_2+
starRingEnd_self_apply 0
strictMono_mul_left_of_pos 0
sup_bot_eq 0+
sup_of_le_left u_1
true_or
zpow_add₀ 0
AbsoluteValue.abs._proof_1 0
AbsoluteValue.abs._proof_2 u_1
AbsoluteValue.map_mul u_1 u_2
AbsoluteValue.pos u_1 u_2
AddCancelCommMonoid.toAddLeftCancelMonoid 0
AddCancelMonoid.toAddRightCancelMonoid 0
AddCommGroup.toAddCancelCommMonoid._proof_1 0
AddCommGroup.toIntModule 0
AddCommMonoid.toAddMonoid u_7
AddCommMonoidWithOne.toAddCommMonoid 0
AddCommMonoidWithOne.toAddMonoidWithOne u
AddCommMonoidWithOne.toAddMonoidWithOne v
AddGroup u_1
AddGroup.toAddCancelMonoid 0
AddGroup.toSubNegMonoid u_1,u_4^
AddGroupSeminorm.funLike._proof_1 u_1
AddHom.map_add u_1 u_2
AddLeftCancelMonoid u_1
AddLeftCancelMonoid.toAddLeftCancelSemigroup 0
AddMonoid u_2
AddMonoid.toAdd 0
AddMonoid.toAddZeroClass v
AddMonoid.toZero 0
AddMonoidAlgebra.commRing 0 u_1
AddMonoidAlgebra.instAddCommMonoid u_2 u_1
AddMonoidHom.comp._proof_2 0 0 0
AddMonoidHom.map_add 0 0
AddMonoidHom.map_add u_1 u_6
AddMonoidHom.map_add u_1,u_2^ u_1,u_2^
AddMonoidHom.map_add u_2,u_3^ u_1
AddMonoidHom.map_zero u_3 u_2
AddMonoidWithOne.toAddMonoid u
AddMonoidWithOne.toAddMonoid u_3
AddMonoidWithOne.toAddMonoid v
AddRightCancelMonoid.toAddRightCancelSemigroup 0
AddSubgroup.instAddSubgroupClass u_1,u_4^
AddSubgroupClass.toAddSubmonoidClass u_1,u_4^ u_1,u_4^
AddSubmonoid.add_mem u_2
AddSubmonoid.instBot u_2
AddSubmonoid.instCompleteLattice._proof_14 u_2
AddSubmonoid.mem_bot u_2
AddSubmonoid.zero_mem u_1
AddSubmonoidClass.toZeroMemClass 0 0
AddUnits u_1
AddZero.mk 0
AddZero.toZero u_9
AddZeroClass.toAddZero u
AddZeroClass.toAddZero u_9
Additive.addAction u_2 u_1
Additive.addGroup u_2
Additive.addSemigroup u_1
Additive.preorder u_3
Additive.subNegMonoid u_2
AlgEquiv.applyMulSemiringAction._proof_6 0 0
Algebra.id u_2
AlternatingMap u_1 u_2 u_3 u_4
Associates.count u_1
Associates.instCommMonoid._proof_7 u_1
Bool.linearOrder
BorelSpace.opensMeasurable 0
Cardinal v
Classical.not_not._simp_1
CommRing u_5
CommRing.toRing u_3
Complex.I_mul_I
Complex.I_sq
Complex.commRing._proof_10
Complex.instAdd
Complex.instStarRing
Continuous.fst' 0 0 0
Continuous.snd' 0 0 0
ContinuousAt.div_const 0 0
ContinuousLinearEquiv 0 0 u_1 0
ContinuousNeg.continuous_neg 0
ContinuousOn u_2 u_1
DFunLike.coe 0+,u_2^,u_4^ u_2 u_4
DFunLike.coe 0+,u_4+^ u_4+ u_4+
DFunLike.coe 0+,u_4^,u_2^ u_4 u_2
DFunLike.coe u+ u+ 0+
DFunLike.coe u_3+ u_3+ u_3+
DFunLike.congr 0+ 0+ 0+
DFunLike.congr_fun u_1+,u_2+^ u_2+ u_1+,u_2+^
DFunLike.congr_fun u_1+,u_3+^ u_3+ u_1+
DFunLike.congr_fun u_2+ u_2+ 0+
DFunLike.congr_fun u_3+ 0+ u_3+
DFunLike.congr_fun u_3+,u_4+^ u_3+ u_4+
DecidableEq u_1
DenselyNormedField.toNormedField u_3
Dist.dist u_1
Distrib.toAdd u_1
DistribMulAction.toDistribSMul 0 0
DistribSMul.toSMulZeroClass 0 0
DivInvMonoid u_2
DivisionRing.toDivisionSemiring u_1
ENNReal.coe_ne_top
ENNReal.instCommSemiring._proof_13
ENNReal.instOne
ENNReal.instOrderedSub
ENNReal.instSub
ENNReal.ofNNReal
ENNReal.rpow_ne_top_of_ne_zero
Eq u_3+,u_7+^
Eq.ndrec 0 u_1
Eq.ndrec 0 u_1,u_8~,u_4,u_8~~
Eq.ndrec 0 u_2
Eq.ndrec 0 u_4,u_8~,u_1,u_8~~
Eq.refl u_1++
Eq.symm u_1+,0+^
Equiv 0+ 0+
Equiv u_3 u_4
Equiv.Perm 0+
Equiv.instEquivLike u_2 u_4
Equiv.instEquivLike u_4 u_2
Equiv.symm_apply_apply u_3 u_1
EquivLike.toEmbeddingLike 0+ 0+ 0+
EquivLike.toFunLike 0+,u_2^,u_4^ u_2 u_4
EquivLike.toFunLike 0+,u_4^,u_2^ u_4 u_2
Exists.elim 0+
Field.toCommRing u_4
Field.toNontrivial u_1
Filter.Tendsto u_2 u_1
Filter.Tendsto.const_div_atTop 0 0
Filter.Tendsto.const_sub 0 0
Filter.germSetoid u_1 u_2
Filter.principal_mono._gcongr_1 u
Fin.prop
Finite.algEquiv u_2 u_1 u_1
Finite.instProd 0 0
Finite.le_ciSup_of_le 0 u_1
Finset.Ioc u_1
Finset.card u_2
Finset.image_nonempty._simp_1 0 0
Finset.insert_nonempty 0
Finset.instOrderBot u_1
Finset.instSetLike u_3,u_5^
Finset.mem_insert._simp_1 u_1
Finset.mem_inter u_1
Finset.mem_inter._simp_1 u_1
Finset.mem_map u_2 u_1
Finset.mem_product._simp_1 u u
Finset.mem_range._simp_1
Finset.mem_sdiff u_1
Finset.mk_mem_product 0 0
Finset.orderEmbOfFin 0
Finset.prod_eq_mul_prod_sdiff_singleton_of_mem u_1 u_2
Finset.singleton_nonempty 0
Finset.subset_univ 0
Finset.sum u_3 u_2,u_1^
Finset.sum_pair 0 0
Finset.sup 0 0
Finset.val u_1
Finsupp u_1 u_4
Finsupp.instAddCommMonoid u_1 0
Finsupp.instFunLike u_1 u_4
Finsupp.mem_support_iff._simp_1 u_1 u_2
Finsupp.single_eq_same u_1 u_2
Finsupp.update u_1 u_2
Fintype u_2
Function.const 0+ u_1+
Function.onFun u_1+ u_2+ 0+
GaloisCoinsertion.choice_eq u_1 u_2
GaloisInsertion.choice_eq u_2 u_1
Group u_2
HEq 0+,u_1^
HEq.refl u_1+
HMul.hMul u_7 u_7 u_7
HMul.hMul v v v
HPow.hPow u_3 0 u_3
HSMul.hSMul u_1 u_1 u_1
Homeomorph.measurableEmbedding 0 0
Ideal.le_of_dvd u_2
IdemCommSemiring.toCommSemiring u_2
Iff.not_left
Int.cast u_1
Int.cast v
Int.instDvd
Int.instMonoid
Int.mul_emod_mul_of_pos
Int.neg_le_neg_iff._simp_1
IntermediateField.module'._proof_1 u_2 u_1
Inv.inv u_2
Inv.inv u_4
IsClosed.preimage u_1 0
IsCodirectedOrder u_1
IsCoprime u_2
IsDomain.toNontrivial u_1
IsLocalRing.ResidueField 0
IsOrderedAddMonoid.toAddLeftMono u_1
IsScalarTower.right u_1 u_1
IsTopologicalAddGroup.toContinuousAdd u_4
LE.le u_2,u_1^
LinearIsometryEquiv.toHomeomorph u_1 u_2 u_4 u_5
LinearMap
LinearOrder.toDecidableLT 0
LinearOrder.toMax u_1
LinearOrder.toMin 0
LinearOrderedCommGroupWithZero.toLinearOrderedCommMonoidWithZero 0
LinearOrderedCommMonoidWithZero.toPosMulStrictMono 0
List u_3
List.Sublist.cons_cons u_1
List.append_left_inj u_1
List.mem_cons_of_mem u_1
List.prod 0
Matrix.det.congr_simp 0 0
Matrix.det.congr_simp v u_2
Matrix.mulVecLin._proof_1 0 u_1
Matrix.mulVecLin._proof_1 u_1 u_2
Matrix.mulVecLin._proof_1 u_1 u_3
Matrix.submatrix u_1 0 0 0 0
Matrix.vecCons u_1
Matrix.vecEmpty u_1
MeasurableEmbedding.setIntegral_map 0 u_5 0
MeasureTheory.Measure.cofinite._proof_1 u_1
MeasureTheory.Measure.prod_apply u_1 u_2
MeasureTheory.Measure.restrict_apply_univ u_1
MeasureTheory.OuterMeasure.trim u_1
MeasureTheory.weightedSMul._proof_2 u_1
Membership.mem uA uA
Membership.mem u_1,u_2^ u_1,u_2^
Membership.mem u_3,u_5^ u_3,u_5^
Membership.mem u_4 u_4
Module.Basis.prod._proof_1 u_3
Module.Free.ChooseBasisIndex 0 0
MonoidHom.map_mul u_1 u_2
MulAction u_2 u_1
MulAction.toSemigroupAction u_2 u_1
MulLeftMono u_2
MulLeftMono u_3
MulOne.toMul u_2
MulOne.toMul u_4
MulOneClass.toMulOne v
MulRightMono u_3
MulZeroOneClass u_1
MulZeroOneClass.toMulOneClass v
Multiplicative.commMonoid u_1
Multiplicative.group u_1
Multiplicative.leftCancelMonoid u_1
Multiplicative.monoid u_2
Multiset.count u_1
Multiset.instAdd 0
Multiset.map 0 0
MvPolynomial u u
MvPolynomial u_1 0
MvPolynomial u_1 u_2
MvPolynomial.X u_1 0
NNRat.instCharZero
Nat.ModEq.trans
Nat.add_sub_add_right
Nat.add_sub_cancel_left
Nat.casesAuxOn 0
Nat.cast_mul 0
Nat.cast_one 0
Nat.eq_one_of_dvd_one
Nat.eq_zero_of_le_zero
Nat.eq_zero_of_not_pos
Nat.instCommMonoidWithZero
Nat.instMax
Nat.instOrderedSub
Nat.lt_of_succ_lt
Nat.lt_of_succ_lt_succ
Nat.minFacAux
Nat.mul_add
Nat.ne_zero_of_lt
Nat.one_le_two_pow
Nat.one_lt_cast 0
Nat.sub_le_of_le_add
Nat.sub_lt_right_of_lt_add
Nat.sub_lt_sub_right
Nat.testBit_bitwise
Nat.two_pow_pos
Ne u_1
Ne.isUnit u_1
Ne.isUnit u_3
Ne.lt_top 0
NeZero.one_le
Neg.neg u
Neg.neg u_3
NegZeroClass.toNeg u_3
NegZeroClass.toZero u_3
NonAssocRing.toNonAssocSemiring 0
NonAssocSemiring.toAddCommMonoidWithOne u
NonAssocSemiring.toAddCommMonoidWithOne v
NonAssocSemiring.toMulZeroOneClass v
Nonempty u_4
Nonneg.linearOrderedCommMonoidWithZero._proof_3 0
Nonneg.semifield._proof_12 0
Norm.norm v
NormedAddCommGroup u_1
NumberField.RingOfIntegers.instFreeInt 0
OAI.NumberTheory.Beal.Asymptotic.const_eq_zero 0
OAI.NumberTheory.Beal.Calibration.Act.Vol.pred
OAI.NumberTheory.Beal.Calibration.SweepData.h
OAI.NumberTheory.Beal.Calibration.Taper._proof_3
OAI.NumberTheory.Beal.Calibration.Tree.Frame.row
OAI.NumberTheory.Beal.Cone.Body.cost.congr_simp
OAI.NumberTheory.Beal.Cone.Body.map
OAI.NumberTheory.Beal.Cone.Fam.total_apply
OAI.NumberTheory.Beal.Degree.Keys
OAI.NumberTheory.Beal.Degree.Trial.Report.frac
OAI.NumberTheory.Beal.Jets.Fontaine
OAI.NumberTheory.Beal.Jets.Fontaine.Branch
OAI.NumberTheory.Beal.Jets.Frame.ring
OAI.NumberTheory.Beal.Jets.GermRing
OAI.NumberTheory.Beal.Jets.Marker.group
OAI.NumberTheory.Beal.Jets.instCommRingGermRing
OAI.NumberTheory.Beal.LocalModel.H.Demand.score
OAI.NumberTheory.Beal.LocalModel.mem_O_of_isIntegral
OAI.NumberTheory.Beal.LocalModel.red
OAI.NumberTheory.Beal.NeutralSubstitution.prime_one_lt
OAI.NumberTheory.Beal.Packet.taps
OAI.NumberTheory.Beal.PrimeEstimate.primes
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.instPartialOrder
OAI.NumberTheory.Beal.ProbeCalculus.Ctx.pi._proof_2
OAI.NumberTheory.Beal.ProbeCalculus.Probe.instPartialOrder
OAI.NumberTheory.Beal.ProbeCalculus.Raw.grp
OAI.NumberTheory.Beal.ProbeCalculus.World
OAI.NumberTheory.Beal.Seed.instNonempty
OAI.NumberTheory.Beal.Segre.Mesh.J
OAI.NumberTheory.Beal.Sensor.ratio
OAI.NumberTheory.Beal.Spectral.Input.flag
OAI.NumberTheory.Beal.Width.Setup.N
OAI.NumberTheory.Beal.WindowPrice.Cmd
OAI.NumberTheory.Beal.WindowPrice.Mux.base
OAI.NumberTheory.Beal.WindowPrice.Mux.weight
OAI.NumberTheory.Beal.WindowPrice.Mux.win
OAI.NumberTheory.ExtendedRiemannHypothesis.ColdPrice.Sample.price
OAI.NumberTheory.ExtendedRiemannHypothesis.Price.real_on_comap
OAI.NumberTheory.ExtendedRiemannHypothesis.Price.toFlexPrice
OAI.NumberTheory.ExtendedRiemannHypothesis.View.copies u_1
OAI.NumberTheory.Transcendence.Arith.Place.deg u_1
OAI.NumberTheory.Transcendence.Schanuel.CAT.coe_halfTime
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Obj.map_eq_zero._simp_1
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Price.overhead_pair
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Price.pay
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Price.pull
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Raw.map
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.wedgeSign
OAI.NumberTheory.Transcendence.Tensor.Diagonal.CostGate.Accept
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Deck.weight
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.wedge
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.Network.Legal
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Window.finite
OAI.NumberTheory.Transcendence.Tensor.Flat.Cap.integrable
OAI.NumberTheory.Transcendence.Tensor.Flat.Cap.μ._proof_1
OAI.NumberTheory.Transcendence.Tensor.Layout.atom
OAI.NumberTheory.Transcendence.Tensor.Layout.refl
OAI.NumberTheory.Transcendence.Tensor.Layout.supp
OAI.NumberTheory.Transcendence.Tensor.tmul
Option.bind_fun_none u_4 u_8
Or.imp
Or.resolve_right
OrderDual u_3
OrderDual.instLT u_1
OrderDual.instLinearOrder u_1
OrderDual.instNontrivial u_1
OrderDual.instPartialOrder u_2
OrderDual.isDirected_le u_1
OrderIso.le_iff_le u_1 u_2
Perfection.quotientMulEquiv._proof_1 u_1
Pi.commRing 0 u_1
Pi.commRing 0+ 0
Pi.subNegMonoid 0 0+
Polynomial.C_0 u
Polynomial.C_neg u
Polynomial.X 0
Polynomial.X u
Polynomial.aevalEquiv._proof_1 z u
Polynomial.degree_le_natDegree u
Polynomial.map u u
Polynomial.monomial_zero_right u
Preorder.toLE u_5
Prod.Lex.instLT u_2 u_1
Prod.fst u_5 u_3
Prod.snd u_3 u_5
Quotient u_1+,u_2+^
RCLike u_3
RCLike.charZero_rclike u_3
RCLike.ofReal_pow._simp_1 u_1
RCLike.toDenselyNormedField u_3
Rat.instIntCast
Rat.mul_add
Rat.normalize
Rat.normalize._proof_1
Rat.normalize._proof_3
Rat.normalize._proof_4
Rat.ofScientific._proof_2
Real.HolderTriple.right_pos
Real.exp_log
Real.instSemigroup
Real.log_natCast_nonneg
Real.partialOrder._proof_1
Real.sin_pi_div_two
Ring.toAddGroupWithOne u
RingCon.instCompleteLattice._proof_10 uA,uB^
RingCon.instCompleteLattice._proof_10 u_5,u_6^
RingHom.map_add u_2 u_2
RingHom.map_mul u_2 u_2
RingHom.map_mul u_2 u_3
RingHom.map_pow u_2 u_1
RingHom.map_pow u_2 u_2
RingHom.map_pow u_2 u_3
SMulCommClass.smul_comm u_2 u_2 u_1
SMulZeroClass.toSMul 0 0
Semifield.toDivisionSemiring u
Semigroup u_1
SemigroupAction.toSMul u_2 u_1
SeminormedAddCommGroup.toNorm u_3
SeminormedCommRing.toSeminormedRing 0
Semiring.natCast_succ u_1
Semiring.toModule._proof_1 0
Semiring.toModule._proof_2 v
Semiring.toMonoidWithZero u_1
SeparatelyContinuousAdd u_1
Set.Subset.trans u_1
Set.Subset.trans ua
Set.empty_subset u
Set.instDistribLattice._proof_4 0
Set.inter_subset_inter_left u_1
Set.mem_image._simp_1 u_2 u_1
Set.mem_toFinset u_1
Set.preimage 0 0
Set.sdiff_subset_sdiff_left u_1
SetLike.instMembership u_3,u_5^ u_3,u_5^
ShortFLT.Arith.cfield u_2
ShortFLT.Arith.cfield u_3
ShortFLT.Arith.not_and
ShortFLT.Arith.ring 0+
Sigma.ext 0 0
Sigma.fst u_1 u_2
Sigma.snd u_1 u_2
Sigma.snd u_1 u_4
SignType
StrictMono.le_iff_le 0 0
SubNegMonoid.toZSMul 0+
Subalgebra.algebra'._proof_2 u_1 u_2
Subalgebra.algebra'._proof_2 v u
Subalgebra.instPartialOrder u_4 u_3
Subalgebra.map._proof_1 0 u_1 0
Subalgebra.map._proof_1 u_2 u_1 u_3
Subalgebra.mul_mem 0 u_2
Submodule.instIdemCommSemiring u_2 u_2
Submodule.instPartialOrder u_4 u_3
Submodule.instTop u_1 u_1
Submodule.map._proof_2 u u u u
Submodule.map._proof_2 u_1,u_2^ u_1,u_2^ u_3 u_3
Submodule.toAddSubmonoid u_2 u_5
Subring u_1
Subring.instSubringClass u_1
Subring.sub_mem 0
Subring.zero_mem 0
SubringClass.toSubsemiringClass 0 0
SubsemiringClass.toAddSubmonoidClass 0 0
Subsingleton u_1+
SubtractionMonoid.toSubNegMonoid u_3
Subtype.ext u_1+
Subtype.mk 0+
Subtype.val u+
Sum.isRight 0 0
TensorProduct.mapBilinear._proof_1 u_3 u_1,u_2^
Top.top u
TopologicalSpace.MetrizableSpace.toT0Space u_1
UniformSpace.Completion.instAddMonoid._proof_1 u_1
Units.ext u_1
Valuation.restrict._proof_1 u v
Valued.completable 0 0
WithBot 0
WithBot.LE.bot_le u_1
WithBot.LE.coe_le_coe u_1
WithBot.LT.bot_lt u_1
WithBot.LT.coe_lt_coe u_1
WithBot.instPreorder 0
WithBot.instPreorder._proof_2 0
WithBot.not_coe_le_bot u_1
WithLp.instMulAction 0 0
WithTop.LE.coe_le_coe u_1
WithTop.LE.le_top u_1
WithTop.LT.coe_lt_coe u_1
WithTop.LT.lt_top u_1
WithTop.not_top_le_coe u
WittVector.frobeniusEquiv._proof_3 u_1
ZSMul.toSMul 0+
Zero u_1
Zero.toOfNat0 u
ZeroHom.map_zero' u_2 u_3
_private.Init.Data.Nat.Lemmas.0.Nat.succ_mod_succ_eq_zero_iff._simp_1_4
_private.Init.Data.Rat.Lemmas.0.Rat.num_nonneg._simp_1_2
_private.Mathlib.Algebra.BigOperators.Ring.Finset.0.Finset.prod_sum._simp_1_3 u_1 u_2
_private.Mathlib.Algebra.Field.GeomSum.0.geom_sum_eq._simp_1_1 u_3
_private.Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset.0.Finset.prod_le_prod₀._simp_1_\
1 u_1
_private.Mathlib.Algebra.Polynomial.Derivative.0.Polynomial.mem_support_derivative._simp_1_2
_private.Mathlib.Basic.ENNReal.Inv.0.ENNReal.inv_lt_top._simp_1_3 u_1
_private.Mathlib.Basic.NNReal.Defs.0.Real.toNNReal_pos._simp_1_1
_private.Mathlib.Data.Fintype.Card.0.Finite.wellFounded_of_trans_of_irrefl._simp_1_3 u_1
_private.Mathlib.Data.Nat.Prime.Defs.0.Nat.prime_def._simp_1_1
_private.Mathlib.LinearAlgebra.Basis.Cardinality.0.union_support_maximal_linearIndependent_eq_ran\
ge_basis._simp_1_4 u_1+
_private.Mathlib.LinearAlgebra.Finsupp.Supported.0.Finsupp.supported._simp_3 u_2 u_1
_private.Mathlib.MeasureTheory.Integral.IntegrableOn.0.MeasureTheory.integrable_indicator_iff._si\
mp_1_2 u_1 u_4
_private.Mathlib.NumberTheory.Divisors.0.Nat.filter_dvd_eq_properDivisors._simp_1_4 u_1
_private.Mathlib.NumberTheory.Divisors.0.Nat.map_div_right_divisors._simp_1_1 u_1 u_2
_private.Mathlib.Order.Filter.Basic.0.Filter.disjoint_iff._simp_1_1 u_1
_private.Mathlib.Order.Filter.Map.0.Filter.comap_map._simp_1_1 0
_private.Mathlib.Order.Interval.Set.Basic.0.Set.Icc_eq_Icc_iff._simp_1_2 0
_private.Mathlib.Order.OrderDual.0.OrderDual.instLinearOrder._simp_1 u_1
_private.Mathlib.RingTheory.DedekindDomain.Ideal.Lemmas.0.Associates.le_singleton_iff._simp_1_3 u\
_1
_private.Mathlib.RingTheory.Ideal.Maximal.0.Ideal.isPrime_of_maximally_disjoint._simp_1_2 u_1 u_2
_private.Mathlib.SetTheory.Cardinal.Basic.0.Cardinal.mk_lt_aleph0_iff._simp_1_1 u_1
_private.Mathlib.Topology.Instances.ENNReal.Lemmas.0.ENNReal.tendsto_mul._simp_1_3 u_1 u_2 u_3
_private.Mathlib.Topology.MetricSpace.HausdorffDistance.0.Metric.infEDist_closure._simp_1_1 u_1
_private.Mathlib.Topology.UniformSpace.Basic.0.UniformSpace.comap._simp_1 u_2 u_1 u_1
_private.OAI.NumberTheory.Beal.Calibration.Polar.0.OAI.NumberTheory.Beal.Calibration.Act.xOnly_un\
it._simp_1_1 u' v
_private.OAI.NumberTheory.Beal.Gauss.MeanFormula.0.OAI.NumberTheory.Beal.Gauss.charge
_private.OAI.NumberTheory.Beal.Jets.Main.0.OAI.NumberTheory.Beal.Jets.Build.heights._proof_1
_private.OAI.NumberTheory.Beal.ProbeCalculus.ReadLogic.0.OAI.NumberTheory.Beal.ProbeCalculus.Worl\
d.sees_finset_sup._simp_1_1 u_1
_private.OAI.NumberTheory.Beal.Profile.Saturation.0.OAI.NumberTheory.Beal.LocalModel.Saturation.p\
ropagate._simp_1_1 u v
_private.OAI.NumberTheory.Beal.Rate.Upper.0.OAI.NumberTheory.Beal.Rate.Ladder.U.B.add._proof_1_20
_private.OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Square.0.OAI.NumberTheory.Transcende\
nce.Schanuel.TensorPrice.Square.S
_private.OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Wick.0.OAI.NumberTheory.Transcendenc\
e.Shared.SpectralBooks.Fermion.annihilation_mul_creation._simp_1_1 u_1
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SocketCharge.0.OAI.NumberTheory.Transcend\
ence.Tensor.Diagonal.socketCharge_sparse._simp_1_1 u_2
absurd 0
algebraMap.coe_mul u_2 u_3
and_congr_right
apply_ite u_1 u_4
apply_ite u_1+ u_2+
cast u_1
congr u_1+ 0+
congrArg u_2 0+,u_2^
congrArg u_2 u_1
congrArg u_2+ u_2+
congrFun' u_2 0+
congrFun' u_2+ 0+
congr_arg_heq u_1+,u_2+^ 0+
congr_arg_heq u_1+,u_4+^ 0+
congr_arg_heq v+ 0+
continuousAt_snd 0 0
continuous_snd 0 0
contravariant_lt_of_covariant_le 0
dif_pos u_1+
dite_congr u_1+
dite_eq_left_of_eq_true 0+
dite_eq_right 0+
dite_eq_right_of_eq_false u_1+
div_le_of_le_mul₀ 0
eq_comm 0+
eq_comm_eq u_2+
eq_self u_2
eq_zero_of_zero_dvd u_1
finEquivPowers._proof_1 u_1
forall_apply_eq_imp_iff₂._simp_1 u_1 u_2
forall_congr u_1+
funext u_1+ 0+
funext u_2+ u_1+
ge_iff_le._simp_1 0
iInf_comm u u+ u+
inf_idem u_1
instAddMonoidWithOneENat
instClosedIicTopology 0
instDecidableEqPUnit 0+
instDecidableEqSum.decEq._proof_4 0 0
instDecidableIff
instDecidableOr._proof_1
instHAdd u_3
instHSMul u_1 u_1
instLEAdditive u_1
instLTENat
instSeparatelyContinuousMulMultiplicativeOfSeparatelyContinuousAdd u_1
intervalIntegral 0
intervalIntegral.integral_of_le 0
inv_mul_eq_div u_1
isUnit_of_dvd_one u_1
ite_cond_congr u_5+
ite_congr u_1+
ite_eq_left u_2+
ite_eq_left_of_eq_true u_3+
ite_eq_left_of_eq_true u_4+
ite_eq_left_of_eq_true v+
ite_eq_right_iff._simp_1 u_1
ite_eq_right_iff._simp_1 u_1+
le_div_iff₀ 0
le_max_iff._simp_1 u_1
le_sup_left u_1
le_sup_of_le_right 0+
le_trans' u_1
le_trans' u_3
lt_iff_lt_of_le_iff_le' u_3 u_3
lt_irrefl u_1
lt_of_eq_of_lt u_1
lt_of_eq_of_lt u_3
lt_of_le_of_ne' 0
lt_of_lt_of_eq'' u_2
lt_of_not_ge 0
lt_of_not_ge u_5
mul_add uA,uB^
mul_eq_zero_of_left u_4
mul_inv_cancel₀ u
mul_left_comm u_1
mul_ne_zero u_1
ne_of_apply_ne 0+ 0+
ne_of_lt 0
nhds u_1
nhdsWithin_le_nhds u_1
nonpos_iff_eq_zero._simp_1 0
norm_nonneg u_1
norm_nonneg u_2
not_and_or
or_iff_left
padicValRat
pow_succ_pos 0
right_distrib uA,uB^
rootsOfUnityEquivNthRoots._simp_2 u_1
sdiff_le u_2
self_le_add_left u_1
slope 0 0 0
strongNormalizationMonoidOfMonoidHomRightInverse._proof_3 u_1
sub_eq_self 0
sub_eq_zero_of_eq u_3
sup_idem 0+
sup_idem u_1
sup_le_iff._simp_3 u
sup_le_iff._simp_3 u_2
sup_le_sup_left 0
sup_le_sup_right 0+
two_ne_zero 0
xInTermsOfW u_1
zero_le 0
zero_pow 0
*u_5
*u_9+
AbsoluteValue.comp._proof_1 u_1 u_1
AbsoluteValue.comp._proof_1 u_2 u_3
AbsoluteValue.map_mul u_1 0
AbsoluteValue.map_zero 0 0
AddCommGroup u_3
AddDissociated u_1
AddEquiv.map_zero u_3 u_2
AddEquivClass.map_add u_2,u_3^ u_3 u_2
AddGroup.addRightReflectLE_of_addRightMono 0
AddGroup.toSubtractionMonoid u_2
AddGroupWithOne.toAddGroup u
AddGroupWithOne.toAddGroup u_3
AddGroupWithOne.toAddMonoidWithOne u_2
AddMonoid u_4
AddMonoid.toAdd u_3
AddMonoid.toAddZeroClass u_5
AddMonoid.toNSMul u_1
AddMonoid.toZero u_3
AddMonoidAlgebra.coeff 0 0
AddMonoidAlgebra.mapAddEquiv._proof_3 u_1 u_3
AddMonoidHom 0 0
AddMonoidHom.instFunLike 0 0
AddMonoidHom.map_add u_1 u_4
AddMonoidHom.map_multiset_sum 0 0
AddMonoidHom.map_nsmul 0 0
AddMonoidHom.map_zero 0 0
AddMonoidHom.map_zero u_1 0
AddMonoidWithOne.toAddMonoid u_2
AddOpposite u_1
AddSubgroup.neg_mem u_1
AddSubmonoidClass.toAddMonoid u_1,u_4^ u_1,u_4^
AddZero.toAdd u_3
AddZero.toZero u_3
AddZero.toZero u_4
AddZeroClass.toAddZero v
Additive u_5
Additive u_8
Additive.add u_2
Additive.addAction u_1 u_2
Additive.addCommMonoid u_5
Additive.preorder u_2
AdjoinRoot u_2
AdjoinRoot u_5
AdjoinRoot.instCommRing u_2
AdjoinRoot.instCommRing u_5
AlgHom 0 0 0
AlgHom.funLike 0 0 0
AlgHom.toLinearMap._proof_1 u_1 0 0
Algebra.TensorProduct.includeLeftRingHom._proof_2 uR uA
Algebra.TensorProduct.includeLeftRingHom._proof_4 uR uB uA
AlgebraicClosure.instField u
Associates.factors'._proof_1 u_1
BitVec.ofNat._proof_1
Bool.not_false
Bool.not_true
Bool.of_not_eq_true
BooleanRing.toCommRing 0
Bot.bot 0+
Cardinal.partialOrder u_2
CharZero u_2
ClosedIicTopology u
CommMonoid u_5
CommMonoidWithZero.toCommMonoid 0
CommSemiring.toSemiring u_5
CompleteLattice u_1
Complex.IsExactOn._proof_1 u
Complex.cos
Complex.wedgeIntegral u_1
ContinuousLinearMap 0 0 u_1 0
ContinuousLinearMap.funLike 0 0 u_1 0
ContinuousMul u_3
DFinsupp u_2 u_1
DFinsupp.coe_zero u_1 u_2
DFinsupp.instDFunLike u_2 u_1
DFinsupp.single u_2 u_1
DFunLike.coe u+ 0+ u+
DFunLike.coe uR+,uA+^ uR+ uA+
DFunLike.coe u_1+,u_8+^ u_1+ u_8+
DFunLike.coe u_6+,u_7+^ u_6+ u_7+
DFunLike.congr_arg u_1+,u_2+^ u_2+ u_1+
DFunLike.congr_fun u+,v+^ v+ u+
DFunLike.congr_fun u_1+,u_2+^ u_1+ u_2+
DFunLike.congr_fun u_1+,u_2+^,u_3+^,u_4+^ u_4+ u_1+,u_2+^,u_3+^,u_4+^
DFunLike.congr_fun u_4+ u_4+ u_4+
DenselyNormedField.toNontriviallyNormedField 0
Disjoint.inter_eq u_1
DistribMulAction.toMulAction 0 u_4
DistribMulAction.toMulAction u_2 u_1
DivInvOneMonoid.toInvOneClass u_4
DivisionMonoid.toDivInvOneMonoid u_4
EDist.edist u_1
ENNReal.coe_natCast
ENNReal.instCharZero
ENNReal.instNoZeroDivisors
ENNReal.instOrderTop._proof_1
ENNReal.instOrderTopology
ENNReal.instPartialOrder._proof_3
ENNReal.inv_ne_zero
ENNReal.inv_top
ENNReal.ofReal_ne_top
ENNReal.top_ne_zero
ENNReal.zero_ne_top
Eq 0+,u_1+^
Eq u_1++
Eq u_3
Eq u_6+
Eq u_8+
Eq.congr_left u+
Eq.congr_left u_1+
Eq.refl u_1+,u_2+^
Eq.symm u_7+
Eq.symm w+
Eq.trans u_1
Eq.trans u_2
Equiv u_4 u_5
EquivLike.injective 0+ 0+ 0+
EquivLike.toFunLike u_1+,u_2+^,u_3+^ u_3+ u_1,u_2^+
Exists.intro 0
Field.toSemifield u_5
Filter.EventuallyEqSet.subset u_2
Filter.Tendsto.eventually_ge_atTop u_2 u_1
Filter.atTop_neBot 0
Filter.instMembership u
Filter.principal u_1
Filter.tendsto_id 0
Finite 0+
Finset.Nonempty.ne_empty u_1
Finset.Nonempty.of_image 0 0
Finset.Subset.antisymm 0
Finset.card 0
Finset.cons_nonempty u_2
Finset.decidableMem u_3
Finset.expect_product 0 0 0
Finset.instSDiff u_2
Finset.instSetLike._proof_1 u_2
Finset.mem_cons_of_mem u_5
Finset.mem_cons_self u_5
Finset.mem_image_of_mem 0 0
Finset.mem_image_of_mem u_1 u_5
Finset.mem_insert_of_mem 0
Finset.mem_range
Finset.mem_singleton._simp_1 u_1
Finset.mem_univ u_1
Finset.notMem_empty u_3
Finset.sum 0 u_2
Finset.sum u_3 u_1
Finset.sum_apply_dite._proof_2 u_1
Finset.sum_insert 0 0
Finset.sum_insert u_2 0
Finset.sup'.congr_simp u_3 u_5
Finset.sup'.congr_simp u_4 u_3
Finsupp u 0
Finsupp.instFunLike u_1 u_8
Finsupp.mapRange u_1 u_3 u_2
Finsupp.mem_support_iff u_1 u_2
Finsupp.onFinset u_1 u_2
Finsupp.zipWith u_1 u_3 u_4 u_2
Fintype.decidableEqEquivFintype u_2 u_2
Fintype.ofFinite 0
Fintype.sum_congr 0 0
Fintype.sum_eq_single u_2 v
FloorSemiring.instCharZero 0
FractionRing.field._proof_1 u_1
Function.Injective u_1+ u_2+
Function.Injective.eq_iff' u_1+ u_1+
Function.Injective.eq_iff' u_3+ u_3+
Function.Injective.extend_apply u_3 u_2+ u_1+
Function.Surjective.nonempty_preimage u_1 u_1
Function.comp 0+ 0+ 0+
Function.comp u_2+ u_3+ u_1+
Function.comp_def u_3+ u_2+ u_4+
Function.comp_def u_5+ u_2+ u_3+
Function.id_comp 0+ 0+
Function.update_of_ne u_1 u_2
HAdd.hAdd u_8 u_8 u_8
HAdd.hAdd v v v
HEq v+
HEq.refl u_2
HasDerivAt.congr_deriv 0 0
HasDerivAt.congr_simp 0 0
HasDerivAt.hasDerivWithinAt u u_1
HasLineDerivWithinAt._proof_1 u v
HasQuotient.Quotient 0 0
Ideal 0
Ideal.Quotient.ringCon._proof_2 u_1
Ideal.add_mem u
Ideal.instHasQuotient 0
Ideal.instHasQuotient_1 u_1
Ideal.instIsTwoSided_1 u
Ideal.le_of_dvd u_1
Ideal.mul_mem_right u_1
Ideal.quotientEquiv._proof_1 u_1 u_2
Ideal.quotientEquiv._proof_1 u_2 u_1
Ideal.sub_mem u_1
InfSet.sInf 0
Inner.inner u_1 u_3
Int.cast u_3
Int.decLe
Int.ediv
Int.instAddCommGroup
Int.instIsOrderedAddMonoid
Int.instLocallyFiniteOrder._proof_1
Int.instNontrivial
Int.mul_add_emod_self_left
Int.mul_pos
Int.natCast_nonneg._simp_1
Int.ne_of_gt
Int.ofNat_le
Int.ofNat_lt
Int.one_ne_zero
Inv.inv u
InvOneClass.toInv u_4
InvolutiveStar.toStar 0
IsDomain.to_noZeroDivisors u_1
IsGLB u_1
IsLUB u_3
IsMin u_1
IsOpen.isClosed_compl u
IsOrderedCancelAddMonoid.toAddLeftReflectLE u_1
IsStrictOrderedRing.noZeroDivisors u_3
IsTopologicalSemiring.toContinuousAdd u_1
IsUniformInducing.isDenseInducing u_3 u_5
IsUnit 0
IsUnit.dvd._simp_1 0
LE.le.not_gt 0
LE.ofSetLike u_1 u_1
LT.lt.le u_1
LT.lt.trans_le 0
LinearMap.eqLocus._proof_2 u_2 u_3 u_4 u_5
LinearMap.id_apply u v
LinearMap.map_smul u_1 u_2 u_1
LinearMap.map_sub 0 0 0 0
LinearOrder.toDecidableEq 0
List u_4
List.Pairwise.imp u_2
List.Perm.mem_iff u_1
List.Sublist u_1
List.append_left_inj w
List.find?_cons u_1
List.getElem?_eq_getElem 0
List.length 0
List.mem_of_ne_of_mem u
List.nodup_ofFn_ofInjective 0
LocallyFiniteOrder u_1
Matrix.one_apply u_1 0
Measurable.aemeasurable 0 0
Measurable.prod 0 0 0
MeasurableDiv.measurable_div_const 0
MeasurableEmbedding.map_apply u_2 u_3
MeasurableSpace u_1
MeasurableSpace u_3
MeasureTheory.AEEqFun.aestronglyMeasurable u_1 u_2
MeasureTheory.AEEqFun.instAddMonoid u_1 u_4
MeasureTheory.Integrable.toL1._proof_1 u_1 u_7
MeasureTheory.Measure u_2
MeasureTheory.Measure.cofinite._proof_2 0
MeasureTheory.Measure.measure_mono_left u_2
MeasureTheory.Measure.restrict_apply u_1
MeasureTheory.SimpleFunc.restrict_apply u_1 0
MeasureTheory.integral_sub 0 0
MeasureTheory.lintegral 0
MeasureTheory.measure_union u_1
MeasureTheory.weightedSMul._proof_2 0
MeasureTheory.weightedSMul._proof_2 u_2
Min u_1
Module.End.instAlgebra u_1 u_1 u_1
Module.toDistribMulAction 0 0
Monoid.toMulAction._proof_1 u_1
Monoid.toSemigroup u_2
MonoidHom.map_inv 0 0
MonoidHom.map_mul 0 0
Mul u_2
MulAction u_1 u_2
Multiplicative.monoid u_4
Multiplicative.mulOneClass u_2
Multiset.decidableDforallMultiset._proof_1 u_1
Multiset.mem_add._simp_1 u_1
Multiset.mem_singleton_self 0
MvPowerSeries.instCommRing 0 0
NNReal.coe_natCast
NNReal.instAddCancelCommMonoid._proof_1
NNReal.instLinearOrder
NNReal.instOne
NNReal.toReal
NSMul.toSMul u_1
Nat.Prime.one_lt'
Nat.add_sub_cancel_right
Nat.cast u
Nat.cast_sub 0
Nat.cast_succ u_2
Nat.decidableBallLE
Nat.div_mul_le_self
Nat.dvd_mul_left
Nat.eq_zero_of_add_eq_zero
Nat.gcd
Nat.instAddMonoidWithOne
Nat.instNonAssocSemiring
Nat.instSemigroupWithZero
Nat.le.step
Nat.le_of_lt_succ
Nat.le_refl._simp_1
Nat.le_sub_one_of_lt
Nat.lt_or_gt_of_ne
Nat.lt_succ_iff
Nat.mod_eq_of_lt
Nat.mul_le_mul
Nat.mul_le_mul_left
Nat.mul_lt_mul_of_pos_right
Nat.not_lt
Nat.not_lt_of_le
Nat.not_succ_le_zero
Nat.pos_of_neZero
Nat.pos_of_ne_zero
Nat.sInf_le
Nat.sub
Nat.sub_one_add_one_eq_of_pos
Nat.sub_pos_of_lt
Nat.sub_sub
Nat.sub_sub_self
Nat.succ_pred_eq_of_pos
Nat.succ_sub
Nat.succ_sub_succ_eq_sub
Nat.zero_ne_one
Ne u_2
Ne.symm u_2+
NeZero.of_gt' 0
NeZero.one 0
NoZeroDivisors.eq_zero_or_eq_zero_of_mul_eq_zero u_1
NoZeroDivisors.eq_zero_or_eq_zero_of_mul_eq_zero u_2
NonAssocSemiring.toNonUnitalNonAssocSemiring u_2
NonUnitalNonAssocSemiring.right_distrib u
NonUnitalNonAssocSemiring.toAddCommMonoid u_1
NonUnitalNonAssocSemiring.toAddCommMonoid u_2
NonUnitalNonAssocSemiring.toAddCommMonoid u_4
Nonneg.linearOrderedCommMonoidWithZero._proof_2 u_2
Nonneg.linearOrderedCommMonoidWithZero._proof_3 u_2
Norm.norm u_4
Norm.norm u_5
NormedAddCommGroup.toNormedAddGroup 0
NormedAddCommGroup.toSeminormedAddCommGroup 0
NormedDivisionRing.toDivisionRing u_1
NumberField.InfinitePlace.comap._proof_2 0 0
NumberField.InfinitePlace.comap._proof_2 u_1 u_2
NumberField.RingOfIntegers.coe_ne_zero_iff 0
NumberField.RingOfIntegers.instHasFiniteQuotients 0
NumberField.canonicalEmbedding.latticeBasis._proof_2 0
OAI.NumberTheory.Beal.Band.up_of_notMem
OAI.NumberTheory.Beal.Band.width
OAI.NumberTheory.Beal.Calibration.Act.h
OAI.NumberTheory.Beal.Cone.Body.comap
OAI.NumberTheory.Beal.Cone.PriceModel.scl_ne_zero
OAI.NumberTheory.Beal.Cyclic.Bridge.size
OAI.NumberTheory.Beal.Degree.Trial.diff._proof_1
OAI.NumberTheory.Beal.Degree.dia._proof_4
OAI.NumberTheory.Beal.Degree.multiCost._proof_1
OAI.NumberTheory.Beal.Jets.Fontaine.R
OAI.NumberTheory.Beal.Jets.Fontaine.evaluation
OAI.NumberTheory.Beal.Jets.Prism.contacts 0
OAI.NumberTheory.Beal.LocalModel.BoseImpl.len_radial
OAI.NumberTheory.Beal.LocalModel.pot
OAI.NumberTheory.Beal.ModO 0
OAI.NumberTheory.Beal.PowerPrice.G
OAI.NumberTheory.Beal.PowerPrice.extend
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.cap
OAI.NumberTheory.Beal.ProbeCalculus.Ctx.pi._proof_3
OAI.NumberTheory.Beal.ProbeCalculus.Probe.read_mk
OAI.NumberTheory.Beal.ProbeCalculus.Probe.res_ask
OAI.NumberTheory.Beal.ProbeCalculus.Read.cost_tap_id_atom_up
OAI.NumberTheory.Beal.ProbeCalculus.World.sees_tapMod
OAI.NumberTheory.Beal.Profile.Shape.id
OAI.NumberTheory.Beal.Seed.instFinite
OAI.NumberTheory.ExtendedRiemannHypothesis.Envelope.OrbitCone.nonneg u_1
OAI.NumberTheory.ExtendedRiemannHypothesis.FlexPrice.val.congr_simp
OAI.NumberTheory.ExtendedRiemannHypothesis.FlexPrice.val_delta
OAI.NumberTheory.ExtendedRiemannHypothesis.FlexPrice.val_eq_real
OAI.NumberTheory.ExtendedRiemannHypothesis.FlexPrice.val_tpi
OAI.NumberTheory.ExtendedRiemannHypothesis.View.rel_copy._simp_1 u_1
OAI.NumberTheory.ExtendedRiemannHypothesis.View.rel_map._simp_1
OAI.NumberTheory.Transcendence.Arith.FinPlace.f._proof_1 u_3
OAI.NumberTheory.Transcendence.Arith.FinPlace.valToReal._proof_1 u_1
OAI.NumberTheory.Transcendence.Arith.Gauge.spanLoss._proof_1 0
OAI.NumberTheory.Transcendence.PeriodRelations.Score.sample._proof_1
OAI.NumberTheory.Transcendence.Schanuel.Cube.step
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.FieldLabel
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.amplitude
OAI.NumberTheory.Transcendence.Tensor.Diagonal.BoundCore.G.mk
OAI.NumberTheory.Transcendence.Tensor.Diagonal.BoundCore.v_eq
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Codec.len_port
OAI.NumberTheory.Transcendence.Tensor.Diagonal.CostGate.coeff
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.CutDeck.Exhibit.Data
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.Euler.Net.t
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.Euler.Runs.root
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.area
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Recut.Capsule.key u_2 u_1
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.Round.stat_card
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Test.map₂
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Window.V
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Window.nonempty
OAI.NumberTheory.Transcendence.Tensor.Layout.At
OAI.NumberTheory.Transcendence.Tensor.Layout.prod
Odd.neg_pow 0
Option.instDecidableEq._proof_4 u_1
Or.symm
OrderBot u
OrderBot.toBot 0+
OrderBot.toBot u_1
OrderDual.instConditionallyCompleteLinearOrder u_1
OrderDual.instMaxOfMin u_1
OrderDual.instOrderTopOfOrderBot u
OrderDual.instSemilatticeInf u_1
OrderDual.instSemilatticeInf u_3
OrderTopology u
OrthonormalBasis.measurableEquiv._proof_1 0
OrthonormalBasis.measurableEquiv._proof_1 u_1
PSigma 0+ 0
PSigma.fst u_1 u_2
PSigma.snd u_1 u_2
Padic.instCharZero
PadicAlgCl.norm_extends
Pi.commRing 0 0+
Pi.isScalarTower 0 u_1 u_1 u_1
PiLp.edist_eq_sum u_2 u_1
PiLp.edist_eq_sum u_2 u_4
Polynomial 0
Polynomial u_5
Polynomial.C 0
Polynomial.C_eq_zero u_1
Polynomial.C_mul u
Polynomial.C_neg u_1
Polynomial.aeval_mul u u_1
Polynomial.aeval_sub u_1 u_2
Polynomial.coeff u
Polynomial.coeff_C_zero u
Polynomial.coeff_X_pow u_1
Polynomial.commRing 0
Polynomial.degree_ne_bot u
Polynomial.instOne u
Polynomial.leadingCoeff_eq_zero u
Polynomial.map u_1 u_2
Polynomial.modByMonic u_1
Polynomial.natDegree_lt_natDegree u u
PowerSeries 0
Preorder.toLE u_6
Prod u_1 0
Prod.fst 0+ 0
Prod.snd 0 0+
Prod.snd 0+ 0
Rat.add._proof_1
Rat.commGroupWithZero
Rat.instNeg
Rat.num
Real.commRing._proof_14
Real.denselyNormedField
Real.instCommMonoidWithZero
Real.instCompleteSpace
Real.instDistribLattice._proof_6
Real.instInfSet
Real.instIsDomain
Real.log_le_iff_le_exp
Real.metricSpace._proof_1
Real.ofCauchy.inj
Real.sin_zero
Real.sqrt_pos_of_pos
Ring.HasFiniteQuotients.finiteQuotient 0
Ring.toAddGroupWithOne u_2
Ring.toNonAssocRing 0
Ring.toNonAssocRing._proof_4 u_1
RingCon.instCompleteLattice._proof_10 u_4
RingCon.instCompleteLattice._proof_10 v
RingCon.instCompleteLattice._proof_9 u_4
RingHom.kerLift._proof_2 u_1 u_2
RingHom.map_add 0 u_1
RingHom.map_add u_1 u_2
RingHom.map_add u_3 u_2
RingHom.map_mul u u
RingHom.map_mul u_3 u_3
RingHom.map_one u_2 u_2
RingHom.map_zero u_1 u_2
RingHomClass.toAddMonoidHomClass u_1 u_1 u_1
RingHomClass.toMonoidHomClass u_1,u_2^ u_2 u_1
RingHomClass.toRingHom._proof_1 u_2 0 u_2
SDiff.sdiff u_2
Semifield.toCommSemiring u_5
SemigroupWithZero.toMulZeroClass u_1
SemilatticeSup u_1
SemilatticeSup u_3
SemilatticeSup.toPartialOrder 0
SemilatticeSup.toPartialOrder u_3
SemilinearEquivClass.toAddEquivClass u,v^,w^ u u v u,w^
SeminormedAddGroup.toAddGroup u_2
SeminormedAddGroup.toContinuousENorm 0
Semiring.toMonoidWithZero u_4
Semiring.toNonAssocSemiring u_2
Set u_1,u_2^,u_3^
Set.Ici_inter_Iic u_1
Set.Subset.trans w
Set.disjoint_left u_1
Set.indicator_of_mem 0 0
Set.instBooleanAlgebra u_1
Set.inter_eq_self_of_subset_right u
Set.involutiveInv u_1
Set.mem_compl u_1
Set.mem_image_of_mem u_1 0
Set.mem_range._simp_1 u_1 u_2+
Set.nonempty_ordConnectedComponent u_1
Set.notMem_empty u_1
Set.not_nonempty_empty u_1
Set.ofPred 0
Set.pi u_1 u_2
Set.preimage u_1 u_2
Set.range u_1 u_4
Set.union_eq_self_of_subset_left u_1
Set.union_subset u_2
Set.univ u_1
Set.univ u_1,u_2^
SetCoe.ext u_1
SetCoe.ext u_2
SetLike.coe 0 0
ShortFLT.Arith.down_eq
ShortFLT.Arith.ring u_1,u_2^
Sigma.mk u_1 u_4
Sigma.mk u_2 u_5
SizeOf.sizeOf u_1+
Star.star 0
SubNegMonoid.toZSMul 0
SubNegZeroMonoid.toNegZeroClass u_4
Subalgebra.algebraMap_mem uR uA
Subalgebra.map._proof_1 0 u_2 0
Subalgebra.map._proof_1 u_1 u_2 u_3
Subalgebra.map._proof_1 u_2 u_2 u_1
Submodule.isIdempotentElemEquiv._proof_4 u_1 u_2
Submodule.map._proof_2 u',u_2^ u_4 u_2 u_2
Submodule.map._proof_2 u_2 u_2 u_1 u_1
Submodule.map._proof_2 u_3 u_4 u_1 u_1
Submodule.map._proof_2 u_5 u_6 u_1 u_2
Submodule.setLike u_1 u_1
Submodule.span_eq_of_le 0 0
Submodule.toAddSubmonoid u_1 u_4
Submonoid.mul_mem u_1
Submonoid.pow_mem u_1
Subring.add_mem 0
Subring.one_mem 0
Subsemiring.comap._proof_2 u u
Subsemiring.comap._proof_2 u v
Subsemiring.comap._proof_2 u_2 u_3
Subsemiring.comap._proof_4 u u
SubsemiringClass.toAddSubmonoidClass v u_2
SubsemiringClass.toSubmonoidClass v u_2
SubtractionMonoid.toSubNegZeroMonoid u_4
Subtype.casesOn 0 u_1
Subtype.ext u_1
Subtype.finite 0+
Subtype.instDecidableEq 0+
Subtype.mk.congr_simp 0+
Subtype.preorder 0
Subtype.property 0+
Sum.inl_ne_inr 0 0
SummationFilter.HasSupport u_1
TensorProduct.instModule uR uA uB
TensorProduct.mapBilinear._proof_1 u_1 u_2,u_3^
UniformFun.ofFun._proof_1 u u
UniformFun.ofFun._proof_1 u_1 0
UniformSpace.Completion.instNormedSpace._proof_1 0 0
UniformSpace.Completion.instNormedSpace._proof_1 u_1 u_2
UniformSpace.Completion.instNormedSpace._proof_1 u_2 u_1
UniformSpace.to_regularSpace u_2
Units.instGroup u_1
Units.mk u_1
Units.mul_inv_eq_iff_eq_mul u_1
Units.val u_1
WithBot.coe_inj._simp_2 0
WithBot.instPreorder._proof_1 u_1
WithBot.not_lt_bot 0
WithLp.ofLp 0
WithTop.coe_le_coe._simp_1 u_1
WithTop.instPreorder._proof_1 u_1
WithZero.decidableLE._proof_3 u_1
WithZero.decidableLT._proof_3 u_1
WittVector.coeff u
ZMod.natCast_zmod_val
ZSMul.toSMul 0
_private.Init.Data.Int.DivMod.Lemmas.0.Int.tdiv_eq_ediv._simp_1_9
_private.Init.Data.List.Pairwise.0.List.pairwise_flatten._simp_1_5 0
_private.Init.Data.Nat.Bitwise.Lemmas.0.Nat.eq_0_of_lt_one
_private.Init.Data.Nat.Lemmas.0.Nat.succ_mod_succ_eq_zero_iff._simp_1_2
_private.Mathlib.Algebra.Group.Torsion.0.two_nsmul_eq_zero._proof_1_1
_private.Mathlib.Algebra.Polynomial.Roots.0.Polynomial.roots_C_mul._simp_1_2 u_1
_private.Mathlib.Analysis.Asymptotics.Lemmas.0.Asymptotics.isLittleO_one_iff._simp_1_2 u_4
_private.Mathlib.Analysis.Normed.Unbundled.SpectralNorm.0.spectralValue_X_sub_C._simp_1_2
_private.Mathlib.Basic.ENNReal.Inv.0.ENNReal.inv_lt_top._simp_1_3 u
_private.Mathlib.Data.Finset.Lattice.Fold.0.Finset.sup_induction._simp_1_1 u_1
_private.Mathlib.Data.Finset.Lattice.Lemmas.0.Finset.insert_inter_of_notMem._simp_1_1 u_5
_private.Mathlib.Data.Finset.Pi.0.Finset.Pi.cons_injective._simp_1_2 u_1
_private.Mathlib.Data.List.Sublists.0.List.mem_sublists'._simp_1_1 u_1
_private.Mathlib.Data.Multiset.Fintype.0.Multiset.instFintypeElemProdNatOfPredLtSndCountFst._simp\
_5 u_1 u_2
_private.Mathlib.Data.Multiset.Sum.0.Multiset.mem_disjSum._simp_1_3 v u_1
_private.Mathlib.Data.Nat.Find.0.Nat.findGreatest_eq_iff._simp_1_1
_private.Mathlib.Data.Rat.Defs.0.Rat.zero_ne_one._proof_1_1
_private.Mathlib.LinearAlgebra.Finsupp.Supported.0.Finsupp.supported._simp_3 u_1 u_5
_private.Mathlib.LinearAlgebra.LinearIndependent.Defs.0.linearIndependent_iff'ₛ._simp_1_2 u_1 u_4
_private.Mathlib.LinearAlgebra.LinearIndependent.Lemmas.0.LinearMap.iSupIndep_map._simp_1_1 u_1
_private.Mathlib.LinearAlgebra.Matrix.Determinant.Basic.0.Matrix.det_mul._simp_1_2 u_1
_private.Mathlib.LinearAlgebra.Span.Defs.0.Submodule.mem_span_insert._simp_1_1 u_1 u_2
_private.Mathlib.Logic.Equiv.Defs.0.Equiv.symm_apply_eq._proof_1_2 0+ 0+
_private.Mathlib.MeasureTheory.Integral.FinMeasAdditive.0.MeasureTheory.SimpleFunc.norm_setToSimp\
leFunc_le_sum_mul_norm_of_integrable._simp_1_1 u_1
_private.Mathlib.MeasureTheory.Integral.Lebesgue.Add.0.MeasureTheory.lintegral_iSup._simp_1_4 u_1
_private.Mathlib.MeasureTheory.OuterMeasure.AE.0.MeasureTheory.ae_le_set._simp_1_1 u_1 u_1
_private.Mathlib.Order.Atoms.0.isAtom_iff_le_of_ge._simp_1_1
_private.Mathlib.Order.Filter.Prod.0.Filter.mem_prod_iff_left._simp_1_2 u_1 u_2
_private.Mathlib.Order.Filter.Prod.0.Filter.mem_prod_top._simp_1_2
_private.Mathlib.Order.Interval.Set.Basic.0.Set.Icc_eq_Icc_iff._simp_1_2 u_1
_private.Mathlib.Order.Interval.Set.OrdConnectedComponent.0.Set.dual_ordSeparatingSet._simp_1_2 u\
_1 u_2
_private.Mathlib.RingTheory.Multiplicity.0.Int.finiteMultiplicity_iff_finiteMultiplicity_natAbs._\
simp_1_2
_private.Mathlib.RingTheory.Multiplicity.0.emultiplicity_eq_of_dvd_of_not_dvd._simp_1_2 0
_private.Mathlib.RingTheory.MvPolynomial.Homogeneous.0.MvPolynomial.IsHomogeneous.prod._proof_1_\
3 0
_private.Mathlib.Topology.Instances.ENNReal.Lemmas.0.ENNReal.tendsto_mul._simp_1_3 u_1 u_1 u_2
_private.Mathlib.Topology.Maps.Basic.0.Topology.IsInducing.dense_iff._simp_1_1 u_1 u_1
_private.Mathlib.Topology.MetricSpace.Bounded.0.Metric.comap_dist_right_atTop._simp_1_1 u
_private.Mathlib.Topology.MetricSpace.Bounded.0.Metric.comap_dist_right_atTop._simp_1_1 u_4
_private.Mathlib.Topology.MetricSpace.HausdorffDistance.0.Metric.continuous_infEDist._simp_1_2 0\
+ 0
_private.Mathlib.Topology.Order.0.closure_induced._simp_1_3 u v
_private.Mathlib.Topology.Order.Basic.0.Preorder.topology._simp_2
_private.Mathlib.Topology.UniformSpace.Defs.0.Filter.HasBasis.uniformContinuousOn_iff._simp_1_4 \
u v
_private.Mathlib.Topology.UniformSpace.Real.0.Real.instCompleteSpace._simp_2 u_3
_private.OAI.NumberTheory.Beal.Jets.PrismConstruction.0.OAI.NumberTheory.Beal.Jets.Fontaine.dualE\
v_teich
_private.OAI.NumberTheory.Beal.ProbeCalculus.ProbeBasic.0.OAI.NumberTheory.Beal.ProbeCalculus.Pro\
be.mk_le_mk._simp_1_1
_private.OAI.NumberTheory.Beal.ProbeCalculus.ReadLogic.0.OAI.NumberTheory.Beal.ProbeCalculus.Read\
.mk_le_iff._simp_1_1
_private.OAI.NumberTheory.Beal.Sensor.Main.0.OAI.NumberTheory.Beal.WindowPrice.Mux.Schedule.Run.s\
ignalBody._proof_1
_private.OAI.NumberTheory.Beal.WindowPrice.Existence.0.OAI.NumberTheory.Beal.WindowPrice.Pool.the\
rmal
_private.OAI.NumberTheory.Beal.WindowPrice.Reduce.0.OAI.NumberTheory.Beal.WindowPrice.grow._proof\
_1
_private.OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Envelope.Wire.0.OAI.NumberTheory.Extend\
edRiemannHypothesis.Envelope.Setting.shift
_private.OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Joint.Exterior.0.OAI.NumberTheory.Exten\
dedRiemannHypothesis.Price.Joint.anticommutator._simp_1_1 0+
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.HostCargo.0.OAI.NumberTheory.Transcendenc\
e.Tensor.Diagonal.Host.Cargo.recurrence._simp_1_2
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseBOutput.0.OAI.NumberTheory.Transcend\
ence.Tensor.Diagonal.Recut.Stage.key_checks._simp_1_4 u_1
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseBRows.0.OAI.NumberTheory.Transcenden\
ce.Tensor.Diagonal.Recut.Stage.tokens_iff._simp_1_1 u_1 u_2 u_3
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SeparatorMeso.0.OAI.NumberTheory.Transcen\
dence.Tensor.Diagonal.Separator.Fast.round._proof_1
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SeparatorProgress.0.OAI.NumberTheory.Tran\
scendence.Tensor.Diagonal.Separator.layer._simp_1_1 0
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SeparatorProgress.0.OAI.NumberTheory.Tran\
scendence.Tensor.Diagonal.Separator.layer._simp_1_1 u_4
abs_ne_zero 0
abs_of_nonneg 0
addRightReflectLE_of_addLeftReflectLE 0
add_assoc u_1
add_neg_cancel_left u_1
algEquivEquivAlgHom._proof_2 0 u_1
algebraMap.coe_mul w u
algebraMap.coe_zero u_1 u_1
and_congr_left_iff._simp_1
and_congr_right_iff._simp_1
and_self_iff
bot_unique u_2
ciSup_pos u_1
congrArg u_1 u_2
congrArg u_2 u_3
congrArg u_2+ u_1+
congr_arg_heq u_2+ u_1+
congr_arg_heq u_3+ u_3+
congr_arg_heq u_4+ 0+
continuousAt_fst 0 0
continuous_abs 0
continuous_const_mul 0
deriv 0 0
dist_zero_left 0
dite_eq_left u_1
dite_eq_right u_1+
dite_eq_right_of_eq_false 0+
eq_add_neg_iff_add_eq u_3
eq_comm u_1+
eq_neg_add_iff_add_eq u_1
eq_neg_of_add_eq_zero_left u_1
eq_of_heq u_2
eq_or_ne u_1+
eq_rec_constant u_2+ u_1+
eq_self u_2+
eq_sub_of_add_eq' u_3
exists_eq_left'._simp_1 u_1+
exists_eq_right'._simp_1 u_1+
exists_false._simp_1 0+
finsum 0 u_1+
forall_prop_of_true
funext 0+ u_1+
funext u_2+ 0+
gt_iff_lt._simp_1 0
heq_of_eq u_1+
iInf_neg u_1
iInf_pos u_1
iSup_true u_1
if_neg u_1+
if_pos u_1+
iff_true_intro
imp_iff_right
inf_of_le_left 0+
inner_self_eq_norm_mul_norm 0 u_3
instBooleanRingBool
instClosedIciTopology 0
instClosedIciTopologyOrderDual u
instCommSemiringENat._proof_16
instContinuousAddAdditiveOfContinuousMul u_3
instDecidableEqOfIff
instDecidableEqSum.decEq._proof_4 u_2 u_1
instDecidableEqSum.decEq._proof_5 u_2 u_1
instHSMul 0 u_2
instHSub u
instIsLeftCancelAddOfAddLeftReflectLE 0
instLawfulBEqBool
instLinearOrderENat._proof_1
instLinearOrderedAddCommMonoidWithTopENat
instOrderTopologyOrderDual u
instSubENat
instTopologicalSpaceAdditive u_1
instTopologicalSpaceAdditive u_3
intervalIntegral.integral_symm u_1
inv_div 0
inv_neg 0
isClosed_eq 0 u
isReduced_of_noZeroDivisors u_3
isUnit_one 0
ite v+
ite.congr_simp 0+
ite_eq_left u+
ite_eq_left u_1
ite_eq_left_iff._simp_1 u_2+
ite_eq_left_iff._simp_1 v+
ite_eq_left_of_eq_true u_2+
ite_eq_right_of_eq_false u_4+
le_add_of_nonneg_right u_1
le_inf_iff._simp_1 u
le_max_right u_1
le_of_eq u_1
le_of_le_of_eq u
le_sup_of_le_left u_1
le_trans u
le_trans u_1
left_ne_zero_of_mul u
lt_div_iff₀ 0
lt_of_eq_of_lt u_2
lt_of_lt_of_eq u_2
mem_ball_zero_iff u_1
mem_nonZeroDivisors_of_ne_zero u_1
mem_rootsOfUnity_iff_mem_nthRoots u_1
minpoly u_1 u_2
minpoly.rootsOfMinPolyPiType._proof_3 u
mt
mul_assoc u_1
mul_eq_zero_of_left u_7
mul_eq_zero_of_right u_7
mul_inv_cancel₀ u_4
mul_le_mul_of_nonneg_right 0
mul_le_mul_right u_2
mul_le_mul_right v
mul_ne_zero 0
ne_of_apply_ne u_1+ u_2+
ne_of_eq_of_ne u+
neg_add u_1
neg_add_cancel_right u_1
neg_eq_iff_eq_neg 0
neg_neg_of_pos 0
neg_one_zsmul u_1
nhds u_3
normSeminorm._proof_1 u_2 u_1
not_false
not_iff_comm
not_le_of_gt u_1
of_decide_eq_false
one_zsmul u_1
or_left_comm
pow_succ' u_2,u_3^
rfl u_3+
right_ne_zero_of_mul u
right_ne_zero_of_mul u_1
small_self v
smul_one_smul u_1 u_3 u_2
starMulOfComm._proof_2 u_1
sub_add_cancel u_1
sub_add_eq_add_sub u_1
sub_add_sub_comm u_1
sub_eq_of_eq_add' 0
sub_eq_of_eq_add' u_3
sub_eq_zero u_3
sub_eq_zero_of_eq u_2
sub_left_inj u
sub_self 0
succ_nsmul u_1
sup_assoc u
sup_le u
sup_le u_1
sup_of_le_right 0
sup_of_le_right u_1
tendsto_nhdsWithin_of_tendsto_nhds 0 0
top_le_iff._simp_2 u_1
wfParam u_1+
wfParam u_1++
zero_eq_mul._simp_1 0
zero_zsmul u_1
zpow_zero u_3
*w
AEMeasurable.ennreal_ofReal u_1
AbsoluteValue.isAbsoluteValue u_3 u_2
Add u_3
AddCancelMonoid.toAddLeftCancelMonoid u_3
AddCommGroup 0
AddCommGroup u_1
AddCommMonoid u_5
AddCommMonoid.toAddMonoid u_8
AddCommute u_2
AddCommute u_3
AddCon.addSubgroup_quotientAddGroupCon u_1
AddCon.lift._proof_2 u_1,u_2^ u_1,u_2^
AddEquiv.map_zero u_2 u_3
AddEquiv.piCongrRight x u_1 u_2
AddEquiv.prodCongr v y w z
AddEquiv.toEquiv uA₁ uA₂
AddEquiv.toEquiv u_2,u_1^ u_3,u_1^
AddEquiv.toEquiv u_20,u_17^ u_21,u_18^
AddEquiv.toEquiv u_5,u_7^ u_5,u_8^
AddEquiv.toEquiv x,u_1^ x,u_2^
AddEquiv.toEquiv y,v^ z,w^
AddEquivClass.instAddMonoidHomClass u_1,u_2^ u_1 u_2
AddEquivClass.map_add u,v^,w^ v u,w^
AddGroup u_2
AddGroup u_6
AddGroup.addLeftReflectLE_of_addLeftMono 0
AddGroup.instAddTorsor._proof_1 u_2
AddGroup.toAddCancelMonoid u_3
AddGroup.toAddCancelMonoid._proof_3 u_2
AddGroup.toAddCancelMonoid._proof_4 u
AddGroup.toOrderedSub 0
AddGroup.toSubNegMonoid u
AddGroup.toSubNegMonoid u_3
AddHom.map_add' u_3 u_4
AddHom.toFun u_3 u_4
AddLeftCancelMonoid.toAddLeftCancelSemigroup u_3
AddLeftCancelSemigroup.toIsLeftCancelAdd u_3
AddMonoid u_3
AddMonoid.add_zero u_3
AddMonoid.toAdd u
AddMonoid.toAdd w
AddMonoid.toAddAction._proof_1 u_1
AddMonoid.toAddAction._proof_2 0
AddMonoid.toAddZeroClass u_1,u_4^
AddMonoid.toAddZeroClass u_6
AddMonoid.toAddZeroClass u_7
AddMonoid.toAddZeroClass u_8
AddMonoid.toZero u
AddMonoid.zero_add u
AddMonoid.zero_add u_1
AddMonoidAlgebra.algebra 0 0 0
AddMonoidAlgebra.algebra 0 0 u_2
AddMonoidAlgebra.commRing u u
AddMonoidAlgebra.mapAddEquiv._proof_3 u_3 u_1
AddMonoidAlgebra.nonUnitalNonAssocSemiring._proof_1 u_1 u_2
AddMonoidAlgebra.semiring 0 u_2
AddMonoidHom.map_add u_1 u_2
AddMonoidHom.map_add u_3 u_2
AddMonoidHom.map_zero u_1,u_2^ u_1,u_2^
AddMonoidHom.map_zero u_2,u_3^ u_1
AddMonoidHom.toMultiplicative._proof_3 u_5 u_4
AddMonoidHom.toMultiplicative._proof_4 u_1 u_2,u_3^
AddMonoidHom.toZeroHom u_2 u_3
AddMonoidHomClass.toAddHomClass u_1,u_3^ u_3 u_1
AddMonoidHomClass.toAddMonoidHom u_3 u_4 u_3,u_4^
AddMonoidWithOne.toOne u
AddSemiconjBy u_1
AddSemigroup u_1
AddSemigroup.toAdd u_3
AddSubgroup.add_mem u_1
AddSubgroup.add_mem u_2
AddSubgroup.neg_mem u_2
AddSubgroup.toAddSubmonoid u_1
AddSubgroup.zero_mem u_1
AddSubmonoid u_1
AddSubmonoid u_4
AddSubmonoid u_5
AddSubmonoid.add_mem u_1
AddSubmonoid.copy._proof_2 u_1
AddSubmonoid.zero_mem u_2
AddSubmonoidClass.toAddZeroClass v u_2
AddUnits.neg u_1
AddUnits.neg_val u_1
AddUnits.val_neg u_1
AddZero.toAdd u_6
AddZero.toAdd u_8
AddZero.toZero u
AddZeroClass u_1
AddZeroClass u_8
AddZeroClass.toAddZero u_5
AddZeroClass.toAddZero u_6
AddZeroClass.toAddZero u_7
Additive u
Additive.addAction u_1 u_3
Additive.addMonoid u_4
Additive.addSemigroup u_2
Additive.involutiveNeg u_2
Additive.isLeftCancelAdd u_1
Additive.isOrderedAddMonoid u_1
AdicCompletion.instAlgebra._proof_10 u_1 u_2
AdicCompletion.instAlgebra._proof_4 u_1 u_2
AdicCompletion.instAlgebra._proof_6 u_1 u_2
AdicCompletion.instAlgebra._proof_8 u_1 u_2
AffineMap 0 0 0 0 0
AffineMap.instFunLike 0 0 0 0 0
AffineMap.lineMap 0 0 0
AlgEquiv.applyMulSemiringAction._proof_5 0 0
AlgEquiv.fintype 0 0
AlgEquiv.ofBijective._proof_1 u_1 u_1
AlgEquiv.toAddEquiv uR uA₁ uA₂
AlgHom u_1 u_1 u_1
AlgHom.funLike u_1 u_1 u_1
AlgHom.toLinearMap._proof_1 0 0 0
AlgHom.toLinearMap._proof_1 u_5 u_4,u_7^ u_1
AlgHomClass.toRingHomClass u,z^ u u z
AlgHomClass.toRingHomClass u_5 u_1 u_2 u_3
Algebra.TensorProduct.includeLeftRingHom._proof_3 uR uA uB
Algebra.TensorProduct.lift._proof_7 u_2 u_3 u_1
Algebra.algebraMap u_2 u_1
Algebra.botEquiv._proof_1 0 0
Algebra.toModule 0 u_1
Algebra.to_smulCommClass u_1 u_1
AlgebraNorm.restriction._proof_2 v u
AlgebraNormClass.map_smul_eq_mul u_3 u_2 u_3
AlgebraicClosure.instCharZero 0
AlgebraicClosure.instGroupWithZero._proof_11 u_2
AlgebraicClosure.maxIdeal u
AlgebraicClosure.maxIdeal._proof_1 u
Associated.of_eq u_1
Asymptotics.IsBigOWith.bound u_1 u_4 u_3
Asymptotics.IsLittleO.forall_isBigOWith u_1 u_4 u_7
BEq u_1
Bool.bne_false
Bool.eq_iff_iff
Bool.false_ne_true
BooleanAlgebra.toBiheytingAlgebra u_1
Bot.bot u
Cardinal u_3
Cardinal v,w^
Cardinal.aleph0 u
Cardinal.aleph0 v
Cardinal.commSemiring u,v^
Cardinal.commSemiring v,u^
Cardinal.commSemiring w,v^
Cardinal.instZero u_2
Cardinal.orderBot u_2
Cardinal.partialOrder._proof_4 u
CauSeq u_1 u_1
CauSeq.LimZero 0 0
CauSeq.instCommRingOfIsAbsoluteValue u_1 u_1
CauSeq.le_of_le_of_eq u_1
CauSeq.limZero_congr 0 0
CauSeq.not_limZero_of_not_congr_zero u_1 u_2
CauSeq.zero_limZero 0 0
CharZero.NeZero.two 0
Classical.byContradiction
Classical.choose u_1+
Classical.not_imp
Classical.not_not
Classical.or_iff_not_imp_left
Codisjoint u_1
CoheytingAlgebra u_2
CommGroupWithZero.toDivisionCommMonoid u_4
CommMagma.toMul u_2
CommMonoid 0
CommMonoid.toMonoid u_3
CommMonoidWithZero u_1
CommRing.toRing u
CommSemigroup.toCommMagma u_2
CommSemiring u_2
CommSemiring.toCommMonoid u_1
CommSemiring.toCommMonoid u_2
CommSemiring.toCommMonoidWithZero u_1
CommSemiring.toSemiring u,v^+
CommSemiring.toSemiring v,u^+
CommSemiring.toSemiring w,v^+
Commute.left_comm u_1
Compl.compl u_3
CompleteLattice.toBoundedOrder u_1
CompleteLattice.toConditionallyCompleteLattice u_1,u_2^
CompleteSemilatticeSup.toPartialOrder u_1
Complex.addGroupWithOne
Complex.cos_pi
Complex.instDivInvMonoid
Complex.instRing
Complex.log_zero
Complex.norm_eq_zero_iff
Complex.norm_nonneg
Complex.ofReal_mul._simp_1
Complex.re_add_im
Complex.sin_pi
ConditionallyCompleteLattice.toLattice u_1,u_2^
Continuous u_2 u_1
Continuous u_5 u_3
Continuous.div_const 0 0
Continuous.fst' u_1 u_1 u_2
Continuous.fst' u_3 u_3 u_1
Continuous.fun_pow 0 0
Continuous.snd' u_1 u_1 u_1
Continuous.snd' u_1 u_1 u_2
Continuous.snd' u_3 u_3 u_1
ContinuousAdd u_3
ContinuousAt.fst'' 0 0 0
ContinuousAt.mul 0 0
ContinuousConstSMul.continuous_const_smul u_1 u
ContinuousLinearEquiv.equivLike 0 0 u_1 0
ContinuousLinearMap.bound u u v v
ContinuousMul u_2
ContinuousNeg.continuous_neg u_1
ContinuousOn.mono v w
DFunLike u_1+ u_1+ 0+
DFunLike.coe 0++ 0++ 0++
DFunLike.coe 0+,u_1+,u_2+^^ u_1+,u_2+^ u_1+,u_2+^
DFunLike.coe 0+,u_3^,u_4^ u_3 u_4
DFunLike.coe u+,u_1+^ u+ u+,u_1+^
DFunLike.coe u,v^++ u,v^++ 0+
DFunLike.coe u_1+,0+^ u_1+ 0+
DFunLike.coe u_1+,u+^ u+ u_1+
DFunLike.coe u_1+,u_2+^ u_2+ u_1+,u_2+^
DFunLike.coe u_1,u_3^+ u_1+ u_3+
DFunLike.coe u_2,u_3^+ u_2+ u_3+
DFunLike.coe u_3+ u_3+ 0+
DFunLike.coe v+ v+ v+
DFunLike.coe.hcongr_6 u_1+ u_1+ 0+
DFunLike.congr u_2+ 0+ u_2+
DFunLike.congr_arg u+ u+ u+
DFunLike.congr_arg u_1+,u_2+^ u_1+,u_2+^ u_1+
DFunLike.congr_arg u_2+,u_3+^ u_2+ u_3+
DFunLike.congr_arg u_2+,u_6+^ u_2+ u_6+
DFunLike.congr_arg u_3+ u_3+ 0+
DFunLike.congr_fun u_1+,u_2+^ u_1+,u_2+^ u_2+
DFunLike.congr_fun u_1+,u_2+^,u_5+^ u_1+,u_2+^ u_5+
DFunLike.congr_fun u_1+,u_7+^ u_1+ u_7+
DFunLike.congr_fun u_11+,u_7+^ u_7+ u_11+
DFunLike.congr_fun u_2+ 0+ u_2+
DFunLike.congr_fun u_2+,u_5+^ u_2+ u_5+
DFunLike.congr_fun u_3+,u_5+^,u_7+^ u_3+,u_7+^ u_5+,u_7+^
DFunLike.congr_fun u_3+,u_7+^ u_7+ u_3+
DecidableEq 0+
DecidableEq u_2
DecidablePred 0+
DecidablePred u_2+
DenselyNormedField.toNormedField u_6
DenselyNormedField.toNormedField v
Disjoint u_2
Disjoint.inter_eq u_2
Distrib.left_distrib u
Distrib.left_distrib u_1
Distrib.right_distrib u
Distrib.right_distrib u_1
Distrib.toAdd 0
DistribMulAction.toDistribSMul u_2 u_9
DistribMulAction.toDistribSMul u_3 u_2
DistribMulAction.toDistribSMul u_4 u_1
DistribMulAction.toDistribSMul u_4 u_9
DistribMulAction.toMulAction u_3 u_5
DistribMulAction.toMulAction u_4 u_5
DistribSMul.toSMulZeroClass u_2 u_9
DistribSMul.toSMulZeroClass u_3 u_2
DistribSMul.toSMulZeroClass u_4 u_1
DistribSMul.toSMulZeroClass u_4 u_9
DistribSMul.toSMulZeroClass u_6 u_1
DivInvMonoid.toInv u
DivInvMonoid.toInv u_2
DivisionCommMonoid.toDivisionMonoid u_4
DivisionRing.toDivInvMonoid u_1
DivisionRing.toRatAlgebra u_1
DivisionSemiring.toGroupWithZero u
DivisionSemiring.toGroupWithZero u_2
DivisionSemiring.toSemiring u_2
DivisionSemiring.to_moduleIsTorsionFree u u
DivisionSemiring.to_moduleIsTorsionFree u_1 u_3
DivisionSemiring.to_moduleIsTorsionFree u_2 u_3
Dvd.dvd.neg_right 0
Dvd.intro u_1
ENNReal.coe_inv
ENNReal.coe_ne_top._simp_1
ENNReal.instCommSemiring._proof_11
ENNReal.inv_eq_top._simp_1
ENNReal.inv_eq_zero._simp_1
ENNReal.measurable_ofReal
ENNReal.mul_div_cancel
ENNReal.mul_iInf_of_ne 0
ENNReal.mul_ne_top
ENNReal.mul_right_inj
ENNReal.natCast_ne_top
ENNReal.ofNat_ne_top
ENNReal.ofReal_mul
ENNReal.rpow_lt_top_of_nonneg
ENNReal.toReal_nonneg
ENNReal.toReal_top
ENat.natCast_ne_top
Eq u_1,u_2^+
Eq.casesOn 0 u_1+
Eq.congr_left v+
Eq.ndrec 0 u_2+,u_1+^
Eq.ndrec 0 u_2+,u_6+^,u_5+,u_6+^^
Eq.ndrec 0 u_3+
Eq.ndrec 0 u_5+,u_6+^,u_2+,u_6+^^
Eq.rec 0 u_2+
Eq.rec 0+ u+
Eq.rec u_2 u_1
Eq.rec u_2 u_3
Eq.refl u_2
Eq.refl u_2+,u_1,u_2^+^
Eq.refl u_4+
Eq.refl u_7+
Eq.substr 0+
Eq.symm u_12+
Eq.symm u_3+,u_4+^
Eq.symm u_4+,u_2+^
Eq.symm u_8+
Eq.symm w++,v++^
Eq.trans u_4+
Equiv 0+,u_1+,u_3+^^ u_3+,u_2+^
Equiv u_2 u_2
Equiv u_3+ u_4+
Equiv w+ w'+
Equiv.Set.rangeInl._proof_1 u_1 u_2
Equiv.Set.rangeInr._proof_1 u_1 u_2
Equiv.apply_symm_apply u_1+ u_3+
Equiv.apply_symm_apply u_3 u_1
Equiv.forall_congr_right u_2+,u_3+^ u_2+,u_3+^
Equiv.injective u_2+ u_3+
Equiv.instEquivLike u_3 u_4
Equiv.instEquivLike._proof_1 u_1+ u_2+
Equiv.mk u_1,u_8~ u_4,u_8~
Equiv.mk u_2+,u_6+^ u_5+,u_6+^
Equiv.mk u_4,u_8~ u_1,u_8~
Equiv.refl u_2+
Equiv.symm_apply_apply u_1 u_2
Equiv.symm_apply_apply u_1+ u_3+
Equiv.symm_apply_apply u_2+ u_3+
EquivLike.toEmbeddingLike 0+,u_1^,u_4^ u_1 u_4
EquivLike.toFunLike 0+,u_3^,u_4^ u_3 u_4
EquivLike.toFunLike u_1+ u_1+ 0+
Equivalence.comap 0 0
Field.toNontrivial u_2
Filter w
Filter.Eventually u_1
Filter.EventuallyEq u v
Filter.EventuallySubset.antisymm u_1
Filter.Frequently.filter_mono u_1
Filter.HasBasis.eq_of_same_basis u_1 u_3
Filter.HasBasis.eventually_iff u_1 u_3
Filter.NeBot.ne u_1
Filter.NeBot.ne' u_1
Filter.Tendsto u_2,u_3^ u_3
Filter.Tendsto w u
Filter.comap_map u_3 u_3
Filter.instMembership u_1,u_2^,u_3^
Filter.instSupSet v,u^
Filter.mem_iff_inf_principal_compl u
Filter.mem_lift_sets u_1 u_2
Filter.mem_of_superset._gcongr_1 u
Filter.prod_comm u_2 v
Filter.tendsto_inf_left u_1 v
Fin.cast._proof_1
Fin.castLE_injective
Fin.castSucc_ne_last
Fin.forall_fin_one
Fin.forall_iff_succAbove
Fin.heq_ext_iff
Fin.instOfNat
Fin.isEmpty'
Fin.mk_zero
Fin.ne_of_val_ne
Fin.succ_injective
Fin.succ_ne_zero
Fin.val_ne_of_ne
Finite.algEquiv u_1 u_2 u_2
Finite.le_ciSup_of_le 0 u_2
FiniteDimensional.rclike_to_real 0
Finset.HasAntidiagonal.mem_antidiagonal._simp_1 0
Finset.Nonempty.card_pos u_1
Finset.Nonempty.image 0 0
Finset.Subset.antisymm u_1
Finset.card_eq_sum_ones 0
Finset.coe_inj u_1
Finset.empty_subset u_1
Finset.expect.eq_1 u_1 u_3
Finset.expect.eq_1 u_1 u_4
Finset.expect_const 0 0
Finset.filter.congr_simp u_1
Finset.forall_mem_cons u_2
Finset.insert_eq_of_mem u_1
Finset.instGeneralizedBooleanAlgebra u_1
Finset.instSingleton 0
Finset.mem_biUnion._simp_1 u_1 u_2
Finset.mem_biUnion._simp_1 u_2 u_1
Finset.mem_cons._simp_1 u_1
Finset.mem_erase_of_ne_of_mem u_1
Finset.mem_filter u_2
Finset.mem_sdiff._simp_1 u_5
Finset.mem_singleton u_2
Finset.mem_union._simp_1 u_2
Finset.nonempty_of_ne_empty u_1
Finset.notMem_empty u_4
Finset.notMem_empty u_5
Finset.notMem_empty u_8
Finset.notMem_empty._simp_1 u_1
Finset.notMem_erase 0
Finset.prod 0 u
Finset.prod u_2 v
Finset.prod_cons u_2 u_1
Finset.range_subset_range._gcongr_1
Finset.range_zero
Finset.singleton_subset_iff u_1
Finset.sum 0 v
Finset.sum u_1 0+
Finset.sum u_2 v
Finset.sum u_3 0
Finset.sum u_4 0
Finset.sum u_6,u_7^ u_7
Finset.sum_coe_sort u_5 u_4
Finset.sum_comm 0 0 0
Finset.sum_fn 0 0 0
Finset.sum_fn u_1 u_2 u_5
Finset.sum_fn u_4 u_2 u_3
Finset.sum_insert u_5 u_3
Finset.sum_insert u_5 u_4
Finset.sum_insert u_6,u_7^ u_7
Finset.sum_sigma u_3 u_4 u_6
Finset.sum_subset u_1 u_4
Finset.union_insert u_1
Finsupp.embDomain.match_1 u_2 0
Finsupp.instAdd u_1 u_2
Finsupp.instAdd u_1 u_3
Finsupp.instAddCommMonoid u 0
Finsupp.instAddZeroClass 0 0
Finsupp.instAddZeroClass u_1 0
Finsupp.mapDomain_apply_of_injective u_2 u_3 u_1
Finsupp.mapRange.addEquiv u_1 u_2 u_3
Finsupp.mem_support_iff._simp_1 u_1 u_3
Finsupp.notMem_support_iff u_1 u_3
Finsupp.single_eq_of_ne u_1 u_3
Finsupp.single_eq_same u_1 u_3
Finsupp.sum_eq_single u_4 u_1 u_1
Fintype u_7
Fintype.decidableForallFintype 0
Fintype.mem_piFinset._simp_1 u_1 u_3
Fintype.sum_sigma 0 0 0
FractionRing.instFaithfulSMul u_1 u_2
FractionalIdeal.mul_def u_1 u_2
FreeAddMonoid u_1
FreeAddMonoid u_2
FunLike.addMonoid._proof_3 u_1 u_2 u_3
Function.Injective.eq_iff u_1+ u_2+
Function.Injective.eq_iff u_1+ v+
Function.Injective.extend_apply 0+ 0+ 0+
Function.Injective.extend_apply u_1 u_2 u_3
Function.Injective.partialOrder u_1 u_2
Function.LeftInverse u_1,u_8~ u_4,u_8~
Function.LeftInverse u_2+,u_6+^ u_5+,u_6+^
Function.LeftInverse u_4,u_8~ u_1,u_8~
Function.RightInverse u_1,u_8~ u_4,u_8~
Function.RightInverse u_2+,u_6+^ u_5+,u_6+^
Function.RightInverse u_4,u_8~ u_1,u_8~
Function.Surjective u_4 u_5
Function.Surjective.forall u_3+ u_1+
Function.Surjective.iInf_comp u_2 u_1+ u_2+
Function.Surjective.iUnion_comp u_1 u_1+ u_1+
Function.extend_apply' u_3 u_2+ u_1+
Function.mem_mulSupport._simp_2 u_1 u_3
Function.mem_mulSupport._simp_2 u_1 u_5
Function.update_of_ne u_1+ u_2+
Function.update_self u_1 u_2
Function.update_self u_1+ u_2+
GCDMonoid.gcd_dvd_right u_1
GeneralizedBooleanAlgebra u_1
GeneralizedBooleanAlgebra.toGeneralizedCoheytingAlgebra u_1
GeneralizedCoheytingAlgebra.sdiff_le_iff u_2
HAdd.hAdd u_6 u_6 u_6
HAdd.hAdd w w w
HDiv.hDiv u_2 u_2 u_2
HEq 0+
HEq.refl 0+
HEq.refl 0++,u_1+^
HEq.refl u+,v+^
HEq.rfl u_2
HEq.trans u_2
HMul.hMul 0+ 0+ 0+
HMul.hMul u_10 u_10 u_10
HSMul.hSMul 0 u_4 u_4
HSub.hSub u_4 u_4 u_4
HasDerivAt.const_add 0 0
HasDerivAt.hasDerivWithinAt u u_3
HasDerivWithinAt 0 0
HasDerivWithinAt.congr_simp u u_1
HasDerivWithinAt.congr_simp u u_3
HasEquiv.Equiv 0+ 0
HasQuotient.Quotient u_3 u_3
HasStrictDerivAt.hasDerivAt 0 0
Hausdorffification._proof_1 u_1 u_1
Hausdorffification._proof_2 u_1
Homeomorph.toEquiv u_4 u_5
Ideal.Quotient.lift._proof_1 0 0
Ideal.basisSpanSingleton._proof_7 0
Ideal.instAlgebraQuotient u_2 u_1
Ideal.mem_comap._simp_1 u u u
Ideal.mul_mem_left u
Ideal.quotientEquiv._proof_4 u_1 u_2
Ideal.zero_mem u_1
IdemSemiring.toSemiring u_1
Iio_mem_nhds 0
InfSet u_1
Inner.inner 0 u_1
Int.add_mul
Int.casesOn 0
Int.cast u_2
Int.cast_mul._simp_1 u_1
Int.cast_ne_zero u_1
Int.decEq._proof_1
Int.decEq._proof_4
Int.decidableDvd._proof_1
Int.dvd_mul_left
Int.dvd_zero
Int.dvd_zero._simp_1
Int.emod_def
Int.emod_lt_of_pos
Int.instCharZero
Int.instIsDomain
Int.instNeZeroOfNatOfNat
Int.instSub
Int.le_natAbs
Int.le_refl
Int.le_total
Int.lt_or_gt_of_ne
Int.mul_emod_right
Int.natAbs_of_nonneg
Int.negSucc_lt_zero
Int.ofNat_eq_zero
Int.ofNat_le._gcongr_1
Int.ofNat_sub
Int.toNat_le
Int.zero_ne_one
IntermediateField.instSMulWithZeroSubtypeMem._proof_3 u_1 u_2
IntermediateField.module'._proof_1 u_3 u
IntermediateField.module'._proof_1 v u
IntermediateField.powerBasisAux._proof_1 u_1 u_2
IntermediateField.subset_adjoin u_2 u_1
InvolutiveInv u_2
InvolutiveInv.toInv u_1
Irreducible.natDegree_pos u
Irreducible.prime u_1
IsAbsoluteValue.abs_isAbsoluteValue u_1
IsAbsoluteValue.abv_inv u_3 u_2
IsCancelAdd.toIsRightCancelAdd u_1
IsCancelMulZero.toIsLeftCancelMulZero 0
IsClosed.closure_subset v
IsClosed.isOpen_compl u
IsClosed.mk u
IsCompact.image u_5 u_5
IsCompact.measurableSet 0
IsDedekindDomain.HeightOneSpectrum.intValuation u_2
IsDedekindDomain.HeightOneSpectrum.intValuation_if_neg u_1
IsDedekindDomain.HeightOneSpectrum.prime u_1
IsDenseInducing.extend.congr_simp u_2 u_3 u_1
IsFractionRing.den._proof_1 u_1 u_2
IsFractionRing.to_map_ne_zero_of_mem_nonZeroDivisors u_1 u_2
IsGLB.mem_closure 0
IsLeftCancelMul u_1
IsLocalRing.ResidueField.field 0
IsLocalization.toLocalizationMap u_1 u_2
IsMulTorsionFree u_1
IsOpen u_1
IsOpen.isClosed_compl u_1
IsOpen.mem_nhds u_1
IsOrderedAddMonoid.toAddRightMono u_1
IsOrderedCancelAddMonoid.toAddLeftReflectLE u_3
IsOrderedMonoid u_1
IsOrderedRing.toIsOrderedAddMonoid u_1
IsOrderedRing.toMulPosMono 0
IsPrimePow u_1
IsRightCancelAdd.addRightStrictMono_of_addRightMono 0
IsSimpleOrder.bot_ne_top u_1
IsStrictOrderedRing.toCharZero u_1
IsStrictOrderedRing.toIsOrderedRing u_1
IsStrictOrderedRing.toPosMulStrictMono u_1
IsTopologicalSemiring.toContinuousAdd u_3
IsUnit.eq_one u_1
IsUnit.mul_right_inj u_2
IsUnit.of_mul_eq_one u_1
IsUnit.of_mul_eq_one_right u
Isometry.dist_eq u v
LE.le u_5
LE.le.ge_iff_eq' 0
LE.le.lt_iff_ne' u_1
LE.le.lt_of_ne 0
LE.total 0
LE.total u_1
LT.lt u_1,u_2^
LT.lt u_2,u_1^
LT.lt u_4
LT.lt.ne' u_2
LT.lt.ne' u_4
Lattice.toSemilatticeInf u_1,u_2^
Lean.Grind.CommRing.Mon
Left.neg_nonpos_iff._simp_1 u
LinearEquiv u_1 u_2 u_4 u_5
LinearEquiv.arrowCongrAddEquiv u_9 u_10 u_12 u_13 u_17 u_18 u_20 u_21
LinearEquiv.arrowCongrAddEquiv u_9 u_9 u_9 u_9 u_7 u_8 u_5 u_5
LinearEquiv.instEquivLike u_1 u_2 u_4 u_5
LinearEquiv.instEquivLike u_3 u_4 u_1 u_2
LinearEquiv.invFun u_1 u_2 u_3 u_4
LinearEquiv.left_inv u_1 u_2 u_3 u_4
LinearEquiv.ofEq._proof_1 u_4 u_1
LinearEquiv.ofTop._proof_3 0 0
LinearEquiv.ofTop._proof_3 u u
LinearEquiv.refl u_9 u_5
LinearEquiv.right_inv u_1 u_2 u_3 u_4
LinearEquiv.toAddEquiv u u u_1 u_2
LinearEquiv.toAddEquiv u u v w
LinearEquiv.toAddEquiv u u y z
LinearEquiv.toAddEquiv u_5 u_6 u_2 u_3
LinearIsometryEquiv 0 0 0 0
LinearMap.addCommMonoid uR uR uA uA,uB^
LinearMap.addCommMonoid uR uR uB uA,uB^
LinearMap.eqLocus._proof_2 u_3 u_4 u_1 u_2
LinearMap.injective_iff_surjective_of_finrank_eq_finrank u v v
LinearMap.llcomp._proof_2 u_1 u_2 u_3 u_4
LinearMap.lsmul._proof_1 u_2 u_1
LinearMap.map_coe_ker u_1 u_1 u_2 u_1
LinearMap.map_smul 0 u_1 u_1
LinearMap.map_smul 0 u_1,u_2^ u_1,u_2^
LinearMap.map_smul u_1 u_2 u_3
LinearMap.map_smul u_1 u_2 u_4
LinearMap.map_smul u_1 u_3 u_4
LinearMap.map_smul u_2 u_1,u_2^ u_3
LinearMap.map_smul' u_1 u_2 u_3 u_4
LinearMap.map_smulₛₗ u_3 u_4 u_2 u_1
LinearMap.module uR uR uR uA uA,uB^
LinearMap.module uR uR uR uB uA,uB^
LinearOrderedAddCommMonoidWithTop.toAddCommMonoid 0
List u_2
List.Nodup.notMem 0
List.Perm 0
List.Perm.of_eq u_1
List.Subperm u_1
List.append_eq_append_iff u_1
List.append_inj_left' u_1
List.elem_iff u_1
List.eq_nil_of_length_eq_zero u_1
List.erase u_1
List.find?_cons_of_pos u_1
List.length_ofFn u_1
List.map 0 0
List.map_nil 0 u_1
List.mem_of_ne_of_mem u_4
List.merge_right u_1
List.nodup_singleton 0
List.not_mem_nil u_1
List.pairwise_cons_of_mem 0
List.reverse_perm u_1
List.singleton_sublist u_1
List.sublist_cons_self u_1
Matrix.det 0 u_1
Matrix.diagonal_apply_ne' v u_2
Matrix.mulVecLin._proof_1 u_1 u_5
Matrix.mul_apply 0 0 0 0
Matrix.transpose w v v
Matrix.updateRow_ne 0 0 0
Measurable.prod u_1 u_1 u_1
MeasurableNeg.measurable_neg 0
MeasurableNeg.measurable_neg u_1
MeasurableSpace u_2
MeasurableSpace.DynkinSystem.has_compl u_1
MeasurableSpace.DynkinSystem.has_empty u_1
MeasurableSpace.DynkinSystem.has_iUnion_nat u_1
MeasureTheory.AEEqFun.comp._proof_1 u_1 u_3 u_2
MeasureTheory.AEEqFun.instSub._proof_1 u_1
MeasureTheory.AEEqFun.pair._proof_1 u_1 u_3 u_2
MeasureTheory.AEStronglyMeasurable u_1 u_2
MeasureTheory.Ico_ae_eq_Ioc 0
MeasureTheory.Integrable.restrict 0 0
MeasureTheory.Integrable.toL1._proof_1 u_1 u_2
MeasureTheory.Integrable.toL1._proof_1 u_2 u_4
MeasureTheory.IntegrableOn u_1 u_3
MeasureTheory.IntegrableOn.mono_set 0 u_1
MeasureTheory.IntegrableOn.union 0 u_5
MeasureTheory.IsFiniteMeasure.toIsLocallyFiniteMeasure 0
MeasureTheory.Measure u_1
MeasureTheory.Measure u_3
MeasureTheory.Measure.absolutelyContinuous_smul u_1
MeasureTheory.Measure.instIsScalarTowerOfENNReal u_2 u_6 0
MeasureTheory.Measure.isFiniteMeasure_map u_2 u_3
MeasureTheory.Measure.map_apply 0 0
MeasureTheory.Measure.restrict 0
MeasureTheory.Measure.restrict_congr_set 0
MeasureTheory.Measure.restrict_mono_ae u_2
MeasureTheory.Measure.restrict_zero_set u_1
MeasureTheory.Measure.sum_apply u_1 u_2
MeasureTheory.MemLp.toLp._proof_1 u_1 u_2
MeasureTheory.MemLp.toLp._proof_1 u_1 u_5
MeasureTheory.OuterMeasure.comap._proof_2 u_3 u_1,u_3^
MeasureTheory.OuterMeasure.instPartialOrder._proof_2 u_3
MeasureTheory.StronglyMeasurable u_1 u_2
MeasureTheory.aestronglyMeasurable_zero u_1 u_8
MeasureTheory.eLpNorm_eq_eLpNorm' u_1 u_2
MeasureTheory.integrableOn_union._simp_1 u_1 u_4
MeasureTheory.integral_indicator_const 0 0
MeasureTheory.lintegral u_1
MeasureTheory.lintegral_congr 0
MeasureTheory.lintegral_const_mul' u_1
MeasureTheory.lintegral_eq_zero_iff' u_1
MeasureTheory.lintegral_indicator u_1
MeasureTheory.measure_compl_le_add_of_le_add u_1
MeasureTheory.measure_iUnion 0 u_1
MeasureTheory.measure_iUnion 0 u_2
MeasureTheory.measure_ne_top_of_subset u_1
Membership.mem u_1,u_2^,u_3^ u_1,u_2^,u_3^
Metric.closedBall 0
Metric.closedBall u_1
Metric.infEDist_ne_top u
Metric.mem_ball._simp_1 u_4
Metric.mem_closedBall_self u_1
MetricSpace.instT0Space 0
MetricSpace.instT0Space u_1
Module.Basis.span._proof_1 0 0 0
Module.Basis.span._proof_1 u_3 u_2 u_1
Module.Free.of_divisionRing u_1 u_2
Module.Free.self 0
Module.IsNoetherian.finite 0 u_3
Module.finrank 0 u_1
Module.finrank u v
Module.toDistribMulAction u_2 u_1
Module.toDistribMulAction u_2 u_9
Module.toDistribMulAction u_3 u_2
Module.toDistribMulAction u_3 u_5
Module.toDistribMulAction u_4 u_1
Module.toDistribMulAction u_4 u_5
Module.toDistribMulAction u_4 u_9
Monoid u_4
Monoid.toSemigroup u_3
Monoid.toSemigroup u_4
MonoidHom.id._proof_2 u_1
MonoidHom.map_mul u_1 u_4
MonoidHom.map_one 0 0
MonoidHom.map_one 0+ 0
MonoidHom.map_one u 0
MonoidHom.map_one u_1 0
MonoidHom.map_one u_1 u_1
MonoidHom.map_pow u_1 u_2
MonoidHom.toMulEquiv._proof_3 u_2 u_1
MonoidHom.toMulEquiv._proof_3 u_6 u_5
MonoidHom.toOneHom u_2 u_3
MonoidWithZero u_1
MonoidWithZeroHom.map_mul 0 0
MonoidWithZeroHom.map_mul u_1 u_1
MonoidWithZeroHom.map_mul u_2 u_1
MonoidWithZeroHom.map_mul u_2 u_3
Monotone.imp u v
Monotone.leftLim_le u_1 0
MulAction u_1 u_3
MulAction.orbit u_2 u_1
MulAction.toSemigroupAction 0 u_4
MulAction.toSemigroupAction u_3 u_5
MulAction.toSemigroupAction u_4 u_5
MulLeftReflectLT u_1
MulOne.toMul u_10
MulOne.toOne v
MulZeroClass.toMul u_3
MulZeroClass.toZero u_2
Multiplicative u_5
Multiplicative u_6
Multiplicative.commMonoid u_5
Multiplicative.divisionCommMonoid u_1
Multiplicative.divisionMonoid u_1
Multiplicative.group u_6
Multiplicative.monoid u_3
Multiplicative.mul u_3
Multiplicative.mulOneClass u_1
Multiplicative.semigroup u_1
Multiset u_5
Multiset.find?_eq_none_iff u_2
Multiset.find?_eq_some_iff u_2
Multiset.instMembership 0
Multiset.instPartialOrder._proof_1 u_1
Multiset.instPartialOrder._proof_1 u_1,u_2^
Multiset.map u_1 u_1
Multiset.mem_cons._simp_1 u_1
Multiset.mem_cons_of_mem u_1
Multiset.mem_cons_of_mem u_3
Multiset.notMem_zero u_2
Multiset.range
Multiset.sum 0
Multiset.sum u_1
MvPolynomial.C_pow 0 u_2
MvPolynomial.bind₁ 0 u_1 0
MvPolynomial.bind₁ u_2 u_2 0
MvPolynomial.eval₂Hom 0 0 0
MvPolynomial.rename 0 0 0
MvPolynomial.rename 0 u_2 0
MvPowerSeries.monomial.eq_1 u_1 u_2
NNReal.borelSpace
NNReal.coe_pos._simp_1
NNReal.eq
NNReal.instOrderedSub
NNReal.instPartialOrder._proof_5
NNReal.instPartialOrder._proof_6
NNReal.instSub
NNReal.sqrt._proof_1
NNReal.sqrtHom
Nat.Coprime.mul_left
Nat.Coprime.symm
Nat.Prime.eq_one_or_self_of_dvd
Nat.Prime.not_dvd_one
Nat.add_le_of_le_sub'
Nat.add_lt_of_lt_sub
Nat.add_mul_div_left
Nat.add_pos_right
Nat.add_sub_cancel'
Nat.bitwise._unary
Nat.card_unique 0
Nat.cast_add_one_pos 0
Nat.cast_dvd_cast 0
Nat.cast_injective u_1
Nat.cast_ne_one 0
Nat.cast_pow 0
Nat.commute_cast u_1
Nat.decidable_dvd._proof_1
Nat.div_mul_cancel
Nat.div_pos
Nat.dvd_gcd
Nat.dvd_mul_right_of_dvd
Nat.dvd_of_mem_divisors
Nat.dvd_of_pow_dvd
Nat.eq_mul_of_div_eq_right
Nat.factorial_ne_zero
Nat.find_spec
Nat.instAddMonoidWithOne._proof_1
Nat.instDecidablePredOdd
Nat.instIsOrderedAddMonoid
Nat.instOrderBot
Nat.le.refl
Nat.le_floor 0
Nat.le_succ
Nat.le_trans
Nat.le_zero_eq
Nat.log2
Nat.lt_add_left
Nat.lt_iff_le_pred
Nat.lt_of_le_of_ne
Nat.lt_one_iff
Nat.lt_one_iff._simp_1
Nat.lt_or_eq_of_le
Nat.minFac_one
Nat.minFac_prime
Nat.minSqFacAux._unary._proof_4
Nat.modEq_of_dvd
Nat.mod_eq_zero_of_dvd
Nat.mod_mod
Nat.mod_one
Nat.mul
Nat.mul_add_div
Nat.mul_add_mod_of_lt
Nat.mul_dvd_of_dvd_div
Nat.mul_ne_zero
Nat.not_dvd_of_lt_of_lt_mul_succ
Nat.not_le_of_gt
Nat.not_le_of_lt
Nat.not_lt_zero
Nat.one_le_of_lt
Nat.one_le_pow
Nat.one_lt_pow
Nat.one_mod
Nat.primeFactorsList._proof_1
Nat.sqrt.iter
Nat.sub_eq_zero_of_le
Nat.sub_le_sub_right
Nat.sub_lt_left_of_lt_add
Nat.sub_one_lt
Nat.succ_le_of_lt
Nat.succ_ne_self
Nat.testBit_bit_succ
Nat.zero_ne_add_one
Nat.zero_sub
Ne 0+,u_2+^
Ne.bot_lt u_4
NeZero.ne' 0
Neg.neg u_4
Neg.neg v
Neg.neg w
NegZeroClass.toNeg u_4
NoZeroDivisors u_1
NonAssocSemiring u_1
NonAssocSemiring.toNonUnitalNonAssocSemiring u_1
NonAssocSemiring.toNonUnitalNonAssocSemiring u_4
NonUnitalNonAssocSemiring u_1
NonUnitalNonAssocSemiring.left_distrib u
NonUnitalNonAssocSemiring.left_distrib u_1
NonUnitalNonAssocSemiring.right_distrib u_2
Nonempty u_1+
Nonempty w'+,w+^
Nonneg.divisionSemiring._proof_3 u_1
Nonneg.floorSemiring._proof_1 u_4
Nonneg.linearOrderedCommMonoidWithZero._proof_2 u_1
Nonneg.linearOrderedCommMonoidWithZero._proof_3 u_1
Nonneg.semifield._proof_12 u_1
NontriviallyNormedField u
NontriviallyNormedField.toNormedField u
NormedAddCommGroup u_2
NormedAddCommGroup.toSeminormedAddCommGroup u_3
NormedDivisionRing.toNormMulClass 0
NormedField 0
NormedField.nhdsNE_neBot 0
NormedField.norm_mul u_2
NormedField.toField u
NormedField.toField u_6
NormedField.toField v
NormedField.toNorm u_1
NormedField.toNormedCommRing 0
NormedRing.toRing 0
NormedSpace 0 u_1
NormedSpace.norm_smul_le u_3 u_1
NumberField.Embeddings.instFintypeRingHom 0 0
NumberField.RingOfIntegers.instIsNoetherianInt u_3
NumberField.place._proof_2 0 0
OAI.Combinatorics.WeakComposition.instFintype
OAI.NumberTheory.Beal.Band.mem_pos
OAI.NumberTheory.Beal.Calibration.Rebate.f
OAI.NumberTheory.Beal.Calibration.State.resp_pure
OAI.NumberTheory.Beal.Calibration.SweepData.tile._proof_2
OAI.NumberTheory.Beal.Calibration.Taper.charge
OAI.NumberTheory.Beal.Calibration.Taper.rebate
OAI.NumberTheory.Beal.Calibration.Tree.Frame.Sound.diag
OAI.NumberTheory.Beal.Calibration.Tree.Frame.Sound.total
OAI.NumberTheory.Beal.Calibration.Tree.Frame.len
OAI.NumberTheory.Beal.Calibration.Tree.Node.ix
OAI.NumberTheory.Beal.Cone.Body.instAddCommMonoid._proof_6
OAI.NumberTheory.Beal.Cone.Env.drift
OAI.NumberTheory.Beal.Cone.Fam.coeff
OAI.NumberTheory.Beal.Cone.Fam.finite
OAI.NumberTheory.Beal.Cone.Leg.Closed.subalgebra._proof_5
OAI.NumberTheory.Beal.Cone.Leg.comap_series
OAI.NumberTheory.Beal.Cone.PriceAt
OAI.NumberTheory.Beal.Cone.Sector.ext
OAI.NumberTheory.Beal.Cone.Sector.instSemilatticeSup._proof_1
OAI.NumberTheory.Beal.Cone.Sector.width
OAI.NumberTheory.Beal.Cyclic.Shape.Q
OAI.NumberTheory.Beal.Degree.Segre.bound
OAI.NumberTheory.Beal.Degree.Trial.scores
OAI.NumberTheory.Beal.Gauss.Trial.batchTape_ord
OAI.NumberTheory.Beal.Gauss.Trial.coeff
OAI.NumberTheory.Beal.Gauss.Trial.tape_ord
OAI.NumberTheory.Beal.Gauss.poly
OAI.NumberTheory.Beal.Jets.FlagOverlap.Gets
OAI.NumberTheory.Beal.Jets.Fontaine.branch_norm
OAI.NumberTheory.Beal.Jets.Frame
OAI.NumberTheory.Beal.Jets.Prism.w
OAI.NumberTheory.Beal.Jets.cp_norm_p
OAI.NumberTheory.Beal.Leaf.width
OAI.NumberTheory.Beal.LocalModel.BoseImpl.request_congr
OAI.NumberTheory.Beal.LocalModel.G.res_q
OAI.NumberTheory.Beal.LocalModel.H.Pair.left
OAI.NumberTheory.Beal.LocalModel.H.Pair.right
OAI.NumberTheory.Beal.LocalModel.finite
OAI.NumberTheory.Beal.ModO u_1
OAI.NumberTheory.Beal.NeutralSubstitution.Signals.flagTaps
OAI.NumberTheory.Beal.NeutralSubstitution.prime_log_pos
OAI.NumberTheory.Beal.Packet.markers
OAI.NumberTheory.Beal.Packet.sig
OAI.NumberTheory.Beal.PowerPrice.Rig.coeff
OAI.NumberTheory.Beal.PowerPrice.Rig.mk
OAI.NumberTheory.Beal.PrimeEstimate.F
OAI.NumberTheory.Beal.PrimeEstimate.lap
OAI.NumberTheory.Beal.PrimeEstimate.sub_one_ne
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.atom_typed
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.pull
OAI.NumberTheory.Beal.ProbeCalculus.Ctx.Supplies
OAI.NumberTheory.Beal.ProbeCalculus.Ctx.more_A
OAI.NumberTheory.Beal.ProbeCalculus.Probe.defect_eq_zero._simp_1
OAI.NumberTheory.Beal.ProbeCalculus.Probe.instLattice._proof_2
OAI.NumberTheory.Beal.ProbeCalculus.Probe.mk_ofBody
OAI.NumberTheory.Beal.ProbeCalculus.Probe.res_mask
OAI.NumberTheory.Beal.ProbeCalculus.Probe.res_mask_apart
OAI.NumberTheory.Beal.ProbeCalculus.Probe.res_res
OAI.NumberTheory.Beal.ProbeCalculus.Probe.res_sup
OAI.NumberTheory.Beal.ProbeCalculus.ProbeRequest.tap._proof_1
OAI.NumberTheory.Beal.ProbeCalculus.Raw.shift._proof_1
OAI.NumberTheory.Beal.ProbeCalculus.Read.Interp.cost
OAI.NumberTheory.Beal.ProbeCalculus.World.Assigns.typed
OAI.NumberTheory.Beal.ProbeCalculus.World.Has.post_tap
OAI.NumberTheory.Beal.ProbeCalculus.World.Val
OAI.NumberTheory.Beal.ProbeCalculus.World.sees_mk._simp_1
OAI.NumberTheory.Beal.Profile.Shape.card_id
OAI.NumberTheory.Beal.Profile.exp_measurableEmbedding
OAI.NumberTheory.Beal.Profile.rise_of_notMem
OAI.NumberTheory.Beal.Rate.Ladder.Helper.toLe
OAI.NumberTheory.Beal.ScaledModel.LeafPack._proof_1
OAI.NumberTheory.Beal.ScaledModel.view_full
OAI.NumberTheory.Beal.Sensor.Port.line
OAI.NumberTheory.Beal.Spectral.Input.slot_eq
OAI.NumberTheory.Beal.Spectral.band
OAI.NumberTheory.Beal.Spectral.instFintypeBaseRows
OAI.NumberTheory.Beal.VBound.congr u_1
OAI.NumberTheory.Beal.Width.Family.leaf
OAI.NumberTheory.Beal.Width.Res.instFintype
OAI.NumberTheory.Beal.Width.wi
OAI.NumberTheory.Beal.WindowPrice.Mux.dues
OAI.NumberTheory.Beal.WindowPrice.Mux.start_gt
OAI.NumberTheory.Beal.WindowPrice.Test.read_scale_zero
OAI.NumberTheory.Beal.WindowPrice.Win.d
OAI.NumberTheory.Beal.WindowPrice.Win.marker._proof_1
OAI.NumberTheory.Beal.boseCost
OAI.NumberTheory.Beal.boseCost_nonneg
OAI.NumberTheory.Beal.instCommRingModO u_1
OAI.NumberTheory.ExtendedRiemannHypothesis.ColdPrice.Sample
OAI.NumberTheory.ExtendedRiemannHypothesis.Envelope.Setting.gap
OAI.NumberTheory.ExtendedRiemannHypothesis.FlexPrice.val_le_real
OAI.NumberTheory.ExtendedRiemannHypothesis.FlexPrice.val_tmul
OAI.NumberTheory.ExtendedRiemannHypothesis.Price.val_shared
OAI.NumberTheory.ExtendedRiemannHypothesis.View.rel_finset_sup._simp_1 u_1
OAI.NumberTheory.ExtendedRiemannHypothesis.continuous_expBot
OAI.NumberTheory.ExtendedRiemannHypothesis.expBot
OAI.NumberTheory.ExtendedRiemannHypothesis.expBot_soft u_1,u_3^
OAI.NumberTheory.ExtendedRiemannHypothesis.expBot_soft u_3
OAI.NumberTheory.ExtendedRiemannHypothesis.logBot_of_ne_zero
OAI.NumberTheory.ExtendedRiemannHypothesis.scaleBot_one
OAI.NumberTheory.ExtendedRiemannHypothesis.scaleBot_scaleBot
OAI.NumberTheory.Transcendence.Arith.FinPlace.f._proof_1 0
OAI.NumberTheory.Transcendence.Schanuel.Cube.cell
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Menu.instOne._proof_1
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Price.d
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Price.pay_sup
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Raw
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.bits_two
OAI.NumberTheory.Transcendence.Schanuel.ThermalPrice.ScoreSystem.shift 0 0+
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.forwardKernel
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.negativeChoose
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.wedgeSign_erase
OAI.NumberTheory.Transcendence.Tensor.Diagonal.BoundCore.G
OAI.NumberTheory.Transcendence.Tensor.Diagonal.BoundCore.L_add
OAI.NumberTheory.Transcendence.Tensor.Diagonal.BoundCore.R_add
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Codec.Easy.prod
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Codec.bool._proof_1
OAI.NumberTheory.Transcendence.Tensor.Diagonal.CostGate.exponent
OAI.NumberTheory.Transcendence.Tensor.Diagonal.CostGate.limit
OAI.NumberTheory.Transcendence.Tensor.Diagonal.CostGate.slope
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.CutDeck.Alt.e
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.CutDeck.Catalog.alt
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.CutDeck.Layout.term
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.blockCodec._proof_1
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Low.after
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.Euler.Net.toFlow._proof_1
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.Network.weight
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.Piece.eval
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.Space.mix_mix
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.Web.d
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.splice
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.splice._proof_1
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Recut.Capsule.key 0 0
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Recut.Starter.codec._proof_1
OAI.NumberTheory.Transcendence.Tensor.Diagonal.load 0
OAI.NumberTheory.Transcendence.Tensor.Flat.Cap.pays
OAI.NumberTheory.Transcendence.Tensor.Flat.Cap.price
OAI.NumberTheory.Transcendence.Tensor.Layout.Leg
OAI.NumberTheory.Transcendence.Tensor.Layout.setoid
OAI.NumberTheory.Transcendence.Tensor.Layout.wire
OAI.NumberTheory.Transcendence.Tensor.bits_bool
OfNat.ofNat v
One.toOfNat1 u_3
OneHom.map_one' u_2 u_3
Option.some_ne_none u_2
Option.some_ne_none u_3
Order.Coframe u
Order.Frame u
Order.IsSuccPrelimit u_1
Order.lt_succ_of_not_isMax u_1
OrderBot u_1
OrderDual.instCoframe u
OrderDual.instCompleteLattice u_1
OrderDual.instFrame u
OrderDual.instHeytingAlgebra u_2
OrderDual.instLocallyFiniteOrder u_1
OrderDual.instMonoidWithZero u_1
OrderDual.instMulZeroOneClass u_1
OrderDual.instNonUnitalNonAssocSemiring u_1
OrderDual.instOrderTopOfOrderBot u_1
OrderDual.instPreorder u_2
OrderDual.supSet u_1
OrderEmbedding u_3 u_3
OrderIso.le_iff_le u_2 u_1
OrderIso.lt_iff_lt u_1 u_2
OrderIso.smulRight._proof_2 u_2 u_1
OrderTop.toTop u
PProd.fst u_1 u_2
PProd.snd u_1 u_2
PSigma.fst u_1+ u_1+
PSigma.mk 0+ 0
PSigma.mk 0+ 0+
PSigma.snd u_1+ u_1+
PadicSeq.norm_zero_iff
PartialOrder.toPreorder u_6
Pi.commRing u_1 u_2
Pi.commRing u_2 0
Pi.commRing v w
Pi.instAdd 0 0
Pi.instAdd x u_1
Pi.instAdd x u_2
Pi.instSubsingleton 0 u_1+
Pi.single_eq_of_ne u_2 v
PiLp.projₗ._proof_1 u_1
Polynomial u_4
Polynomial.C_eq_natCast u
Polynomial.C_inj u_1
Polynomial.Monic.ne_zero u
Polynomial.aeval u_1 u_1
Polynomial.aeval_X_pow u u_1
Polynomial.aeval_X_pow u_1 u_2
Polynomial.aeval_mul u_2 u_2
Polynomial.aeval_sub u_2 u_2
Polynomial.coeff_C_mul u_1
Polynomial.coeff_eq_zero_of_degree_lt u
Polynomial.commRing u_2
Polynomial.commRing u_4
Polynomial.eq_one_of_monic_natDegree_zero u
Polynomial.eval u_1
Polynomial.eval₂ u_1 u_3
Polynomial.eval₂ w u
Polynomial.leadingCoeff_X u
Polynomial.map u_1 u_1
Polynomial.monic_X_sub_C u
Polynomial.monomial_injective u
Polynomial.ofFinsupp u
Polynomial.ofFinsupp.inj u
Polynomial.ofFinsupp_inj u
Polynomial.revAt_invol
Polynomial.ring u_1
Polynomial.rootMultiplicity u
Polynomial.semiring 0
Polynomial.semiring w
Polynomial.sum u u
Polynomial.toPowerSeries 0
PolynormableSpace.continuousSMul 0 0
PosMulReflectLE.toPosMulReflectLT u_1
PosMulStrictMono.toPosMulReflectLE u_1
PowerSeries.mk 0
PredOrder u_1
Preorder u_5
Preorder.toLE u_4
Prime.dvd_or_dvd u_1
PrincipalIdealRing.isNoetherianRing u_1
Prod.Lex.le_iff u_2 u_1
Prod.Lex.monotone_fst 0 0
Prod.ext u_2 u_1
Prod.fst 0 0+
Prod.fst u_3 u_2
Prod.fst u_3 u_5
Prod.fst u_4 u_3
Prod.mk u_2 0
Prod.mk.inj 0 0
Prod.mk.inj u u
Prod.mk.inj u_2 u_1,u_2^
Prod.snd u_3 u_2
Prod.snd u_4 u_3
Prod.snd u_5 u_3
Prod.swap 0 0
PseudoMetricSpace.toDist 0
PseudoMetricSpace.toUniformSpace 0
Quotient.congr u_2+ u_2+
QuotientAddGroup.Quotient.addCommGroup._proof_1 0
RCLike u_6
RCLike v
RCLike.charZero_rclike u_6
RCLike.charZero_rclike v
RCLike.conj_inv 0
RCLike.ofReal 0
RCLike.re 0
RCLike.toDenselyNormedField u_6
RCLike.toDenselyNormedField v
Rat.addCommGroup
Rat.add_mul
Rat.cast_add 0
Rat.cast_natCast 0
Rat.cast_sub 0
Rat.commSemigroup
Rat.divInt.match_3 0+
Rat.divInt_eq_divInt_iff
Rat.instAdd
Rat.instLT
Rat.instMetricSpace._proof_1
Rat.instMetricSpace._proof_7
Rat.instNormedField
Rat.maybeNormalize_eq_normalize
Rat.maybeNormalize_eq_normalize._proof_1
Rat.mul_pos
Rat.ofInt._proof_1
Rat.pow_pos
Rat.reduced
Rat.zpow_nonneg
Real.cos_pi
Real.cos_zero
Real.expOrderIso._proof_1
Real.instAddMonoid
Real.instArchimedean
Real.instCommSemigroup
Real.instField._proof_8
Real.log_le_log_iff
Real.lt_sInf_add_pos
Real.norm_natCast
Real.nullSingletonClass_volume
Real.pi.eq_1
Real.pseudoMetricSpace
Real.pseudoMetricSpace._proof_1
Real.sinh_zero
Real.sqrt_le_left
Real.sqrt_zero
Ring.toAddCommGroup u_3
Ring.toNonAssocRing u_2
Ring.toNonAssocRing._proof_4 0
Ring.toSemiring u_3
RingCon.instCompleteLattice._proof_10 uC
RingHom u_2 u_1
RingHom.congr_arg u_1 u_1
RingHom.congr_fun 0 0
RingHom.congr_fun u_1 u_2
RingHom.instFunLike u_2 u_1
RingHom.instRingHomClass 0 0
RingHom.kerLift._proof_3 u_2 u_1
RingHom.mapMatrix._proof_2 0 0 0
RingHom.map_add u,u_1^ u_1,v^
RingHom.map_add uA,uB^ u_2
RingHom.map_add u_2 u_2,u_3^
RingHom.map_add u_2 u_3
RingHom.map_add u_3 u_2,u_3^
RingHom.map_add u_4 u_3
RingHom.map_mul 0 u_1
RingHom.map_mul u,u_1^ u_1,v^
RingHom.map_mul u_2 u_2,u_3^
RingHom.map_mul u_3 u_2,u_3^
RingHom.map_one u_1 0
RingHom.map_one u_3 u_1
RingHom.map_one w u
RingHom.map_one_ne_zero u v
RingHom.map_pow 0 u_1
RingHom.map_sub u_2 u_1
RingHom.map_zero u_2 u_2
RingHom.map_zero u_2 u_2,u_3^
RingHom.map_zero u_2 u_3
RingHom.map_zero u_2 u_4
RingHom.map_zero u_3 u_4
RingHom.toMonoidWithZeroHom u_1 u_3
RingHomClass.toAddMonoidHomClass u,z^ u z
RingHomClass.toAddMonoidHomClass u_1,u_3^ u_1 u_3
RingHomClass.toAddMonoidHomClass u_2 0 u_2
RingHomClass.toRingHom u_5 u_2 u_3
RingHomClass.toRingHom._proof_1 u_1 0 u_1
RingHomClass.toRingHom._proof_1 u_1 u_1 u_1
RingHomClass.toRingHom._proof_1 u_1,u_2^ u_1 u_2
RingHomIsometric.ids u
RingHomSurjective.ids u
SMulCommClass.symm u_4 u_2 u_9
SMulZeroClass.toSMul u_2 u_9
SMulZeroClass.toSMul u_4 u_1
SMulZeroClass.toSMul u_4 u_9
SMulZeroClass.toSMul u_6 u_1
SemiconjBy.eq u_1
Semifield.toDivisionSemiring u_2
Semigroup u_2
Semigroup.toMul u
SemigroupAction.toSMul 0 u_4
SemigroupAction.toSMul u_3 u_5
SemigroupAction.toSMul u_4 u_5
SemigroupWithZero.toMulZeroClass 0
SemilinearEquivClass.toAddEquivClass u_1,u_2^ u_3 u_4 u_1 u_2
SeminormedAddCommGroup.toAddCommGroup 0
SeminormedAddCommGroup.toPseudoMetricSpace 0
SeminormedAddCommGroup.toPseudoMetricSpace u_3
SeminormedAddCommGroup.toSeminormedAddGroup u_1
SeminormedAddCommGroup.toSeminormedAddGroup u_2
SeminormedAddGroup.toAddGroup u_3
SeminormedCommRing.toSeminormedRing u
SeminormedRing.toPseudoMetricSpace 0
SeminormedRing.toRing 0
SeminormedRing.toRing u_1
Semiring.natCast_succ u
Semiring.toAddCommMonoid u_3
Semiring.toModule u_3
Semiring.toModule._proof_1 u_1,u_2^
Semiring.toModule._proof_2 u_1,u_2^
Semiring.toMonoidWithZero u
Semiring.toMonoidWithZero u_3
Semiring.toNonAssocSemiring w
SeparatelyContinuousMul u_1
Set.EqOn.eventuallyEq_of_mem u_1 u_2
Set.Finite.exists_finset_coe u
Set.Ici 0
Set.Ico 0
Set.Iic_inter_Iic u_1
Set.Iio u_1
Set.Infinite u_1
Set.Ioc_subset_Ioc u_1
Set.Ioi 0
Set.MapsTo.image_subset u_1 u_2
Set.Nonempty.image_const u_1 u_2
Set.Nonempty.image_const u_2 u_2
Set.Nonempty.ne_empty u
Set.Subset.rfl u_1
Set.Subset.trans u
Set.addMonoid w
Set.add_subset_add_left u_1
Set.coe_toFinset u_1
Set.compl_iUnion₂ u u_1+ 0
Set.disjoint_singleton u_1
Set.eq_empty_of_forall_notMem u_1
Set.eq_empty_of_subset_empty u
Set.eq_of_subset_of_subset u
Set.eq_univ_of_univ_subset u_1
Set.equivOfEq u_4
Set.finite_empty u_2
Set.iUnion₂_subset_iUnion u 0+ 0
Set.image_id u
Set.image_inter u_1 u_2
Set.image_pair u_1 u_2
Set.indicator_of_notMem 0 0
Set.instDistribLattice u_2
Set.inter_assoc u
Set.inter_comm u
Set.inter_comm u_2
Set.inter_subset_inter_right u_1
Set.mem_Icc._simp_1 u_1
Set.mem_Ioo._simp_1 u_1
Set.mem_iUnion_of_mem 0 0+
Set.mem_pi._simp_1 u_1 u_2
Set.mem_preimage._simp_1 u_2 u_1
Set.mem_range._simp_1 0 0+
Set.mem_singleton u_4
Set.mem_union_right u_1
Set.mem_univ u_2
Set.nonempty_Ico u_1
Set.nonempty_Ioi 0
Set.nonempty_of_mem u
Set.notMem_empty 0
Set.notMem_empty u_2
Set.notMem_sdiff_of_mem u_1
Set.not_finite._simp_1 u_1
Set.ordConnectedComponent u_1
Set.preimage_iUnion₂ u_1 u_1 u_1+ 0
Set.range u_1 u_2
Set.range u_1 u_3+
Set.rangeFactorization_eq_rangeFactorization_iff 0+ 0
Set.self_mem_Ici u_1
Set.self_notMem_Iio 0
Set.self_notMem_Ioi 0
Set.uIcc_subset_uIcc_left 0
Set.union_eq_self_of_subset_left u
Set.univ_nonempty u
SetLike.smul._proof_1 u_1 u_1 u_3
Setoid.iseqv u_1
ShortFLT.Arith.cfield u_6
ShortFLT.Arith.cfield v
ShortFLT.Arith.oring u_2
ShortFLT.Arith.ring u_6
ShortFLT.Arith.ring v,w^
Sigma.fst u_2 u_5
Sigma.snd u 0
Sigma.snd u_2 u_5
StarMul.toInvolutiveStar 0
StarOrderedRing.toIsOrderedRing 0
Std.Associative u_1+
Std.le_refl._simp_1 0
StrictMono.tendsto_atTop
SubNegMonoid.toAddMonoid u_6
SubNegMonoid.toAddMonoid w
SubNegMonoid.toSub u
SubNegZeroMonoid.toSubNegMonoid 0
Subalgebra.instSetLike._proof_1 v u
Subalgebra.map._proof_1 u u u
Subalgebra.map._proof_1 u_1 u_1 u_1
Subalgebra.map._proof_1 u_1 u_2 u_1
Subalgebra.map._proof_1 u_3 u_2 u_4
Subalgebra.map._proof_1 u_3 u_3 u_1
Subalgebra.map._proof_1 u_4,u_7^ u_5 u_1
Subalgebra.pow_mem 0 u_2
Subalgebra.smul_mem u_2 u_1
Subalgebra.toSubmodule u_4 u_3
Subalgebra.toSubsemiring u v
SubalgebraClass.toAlgebra._proof_10 u_1 u_2 u_3
SubalgebraClass.toAlgebra._proof_12 u_1 u_2 u_3
SubalgebraClass.toAlgebra._proof_14 u_1 u_2 u_3
SubalgebraClass.toAlgebra._proof_8 u_1 u_2 u_3
Subfield.topologicalClosure._proof_2 0
Subgroup.one_mem u_1
Submodule.FG.of_finite u_3 u_4
Submodule.add_mem 0 u_1
Submodule.add_mem u v
Submodule.comap u_2 u_2 u_4 u_5
Submodule.completeLattice u u
Submodule.idemSemiring u_1 u_1
Submodule.idemSemiring._proof_5 u u
Submodule.instPowNat u_1 u_1
Submodule.instSMul u_1 u_1 u_1
Submodule.map._proof_2 u_1 0 0 0
Submodule.map._proof_2 u_1 u_1 0 0
Submodule.map._proof_2 u_1 u_1 u_1 u_1
Submodule.map._proof_2 u_1 u_1 u_2 u_2
Submodule.map._proof_2 v u u u
Submodule.map._proof_2 v,w^ v,w^ w w
Submodule.map₂._proof_2 0
Submodule.map₂._proof_2 u_1
Submodule.mul u_1 u_1
Submodule.quotEquivOfEq._proof_1 u_2 u_1
Submodule.span_eq_of_le u_1 u_2
Submodule.span_zero_singleton u_1 u_2
Submodule.zero_mem u_1 u_2
Submodule.zero_mem u_3 u
Submonoid.LocalizationMap.lift₀ u_1 u_2 u_3
Submonoid.LocalizationMap.map_zero u_1 u_2
Submonoid.closure_eq_of_le u_2
Submonoid.mul_mem 0
Submonoid.one_mem u_1
Submonoid.pow_mem 0
SubmonoidClass.toMulOneClass v u_2
Subring.add_mem u_1
Subring.instPartialOrder 0
Subring.mul_mem u_1
Subring.one_mem u_1
Subring.pow_mem 0
Subring.zero_mem u_1
SubringClass.subtype._proof_2 u_2 u_1
Subsemiring.comap._proof_2 0 u_4
Subsemiring.comap._proof_2 0 u_6
Subsemiring.comap._proof_2 u_1 u_1
Subsemiring.comap._proof_2 u_2 u_1
Subsemiring.comap._proof_4 u_1 0
Subsemiring.comap._proof_4 u_1 u_3
Subsemiring.comap._proof_4 u_3 u_3
Subsemiring.comap._proof_4 u_3 u_4
Subsemiring.copy v
Subsemiring.ofClass._proof_2 u_2 u_2
Subsemiring.ofClass._proof_2 u_4 u_4
SubtractionCommMonoid u_1
SubtractionCommMonoid.add_comm u_1
SubtractionMonoid u_1
SubtractionMonoid.toSubNegMonoid w
Subtype u_2+,u_1+^
Subtype.coe_ne_coe u_2+
Subtype.fintype._proof_1 u_7
Subtype.instDecidableEq u_1+
Subtype.instLinearOrder._proof_7 0
Subtype.instLinearOrder._proof_7 u_2
Subtype.instLinearOrder._proof_7 v
Subtype.mk.congr_simp u_1+
Subtype.mk.injEq u_1
Subtype.partialOrder u_1
Subtype.property u_1
Subtype.property u_2+
Subtype.val v+
Sum.inr_ne_inl 0 0
T1Space.mk u
T4Space.t3Space 0
TensorProduct 0 0 0
TensorProduct.AlgebraTensorModule.lift._proof_6 u_4 u_3 u_2 u_1
TensorProduct.AlgebraTensorModule.mk uR uR uA uB
TensorProduct.directSum._proof_8 u_3
TensorProduct.finsuppLeft._proof_2 u_1
TensorProduct.leftModule uR uR uA uB
TensorProduct.map._proof_1 u_2 u_11 u_9
TensorProduct.mapBilinear._proof_1 u_1 u_2
TensorProduct.mapBilinear._proof_1 u_5 u_6
TensorProduct.mapBilinear._proof_2 uR uB uA
TensorProduct.mapBilinear._proof_2 u_1 u_1 u_2
TensorProduct.mk._proof_2 u_1 u_2 u_3
TensorProduct.rid._proof_2 u_1 u_2
TensorProduct.rid._proof_4 u_1 u_2
TensorProduct.uncurry._proof_3 u_5 u_1 u_3 u_4
Top.top u_2
TopologicalSpace u_5
TopologicalSpace.Opens.comap._proof_1 u_1 u_2
Topology.IsInducing.continuous_iff u_3,u_5^ u_3 u_2
TrivSqZeroExt.commMonoid._proof_2 u_1 u_2
ULift.ext u_1 u_2
UniformFun.ofFun._proof_1 u 0
UniformSpace u
UniformSpace u_1
UniformSpace u_3
UniformSpace.Completion.instDist u_1
UniformSpace.Completion.instNormedRing 0
UniformSpace.Completion.instNormedRing._proof_1 0
UniformSpace.Completion.ring._proof_23 u_1
Unique.instSubsingleton 0+
Unique.instSubsingleton u+
Unique.instSubsingleton u_1+
Units u_1
Units.eq_mul_inv_iff_mul_eq u_1
Units.instDistribMulAction._proof_2 u_1 0
Units.instMul u_1
Units.mul_inv_cancel_right u_1
Units.zero_lt u_2
Valuation u_2 0
Valuation.instFunLike u_2 0
Valuation.integer._proof_4 v u
Valuation.map_mul u_1 u_2
Valuation.map_one u_1 0
Valuation.map_zero u_1 u_4
Valuation.restrict._proof_1 u_3 u_4
WellFounded.Nat.fix.go._proof_1 0+
WithBot.addLeftMono 0
WithBot.addZeroClass 0
WithBot.coe_ne_bot u_1
WithBot.decidableLT._proof_4 u_1
WithBot.instOrderBot._proof_2 0
WithBot.not_lt_bot u_1
WithBot.zero u_1
WithLp.ofLp u_1,u_3^
WithTop.instLE u_1
WithTop.instOrderTop._proof_2 u
WithTop.top_le_iff u_1
WithZero.coe_ne_zero._simp_1 u_1
WithZero.decidableLE._proof_3 0
WithZero.decidableLE._proof_3 v
WithZero.exp_le_exp u_3
WittVector.fontaineThetaModPPow._proof_2 u₂
ZMod.charP
ZeroHom.funLike._proof_1 u_1 u_2
ZeroLEOneClass.neZero.two 0
_private.Height.0.OAI.NumberTheory.Beal.Cyclic.Fiber.le_log_two
_private.Init.Data.Int.Order.0.Int.le_iff_eq_or_lt._simp_1_4
_private.Init.Data.List.Pairwise.0.List.pairwise_flatten._simp_1_5 u_1
_private.Init.Data.List.Range.0.List.mem_range'._simp_1_7
_private.Init.Data.Nat.Bitwise.Lemmas.0.Nat.testBit_mod_two_pow._simp_1_2
_private.Init.Data.Nat.Lemmas.0.Nat.mul_self_lt_mul_self_iff._simp_1_1
_private.Init.Data.Order.Factories.0.Std.instReflOfTotal 0+
_private.Init.Data.Order.Factories.0.Std.instReflOfTotal u_1+
_private.Init.Data.Order.Ord.0.Std.LawfulBEqCmp.lawfulEqCmp._simp_1 u
_private.Init.Data.Rat.Lemmas.0.Rat.divInt_eq_divInt_iff._simp_1_4 u_1+
_private.Init.Data.Rat.Lemmas.0.Rat.nonneg_total._simp_1_1
_private.Mathlib.Algebra.BigOperators.Finsupp.Basic.0.Finsupp.support_sum._simp_1_5 u_1 u_2
_private.Mathlib.Algebra.Group.Invertible.Defs.0.invertibleMul._simp_1 0
_private.Mathlib.Algebra.GroupWithZero.Action.Defs.0.Function.Surjective.distribSMul._simp_1 u_3 \
u_1 u_1,u_3^
_private.Mathlib.Algebra.GroupWithZero.Defs.0.noZeroDivisors_iff_left_eq_zero_of_mul._simp_1_2
_private.Mathlib.Algebra.MvPolynomial.Variables.0.MvPolynomial.mem_vars_iff_mem_support._simp_1_\
2 u u_1
_private.Mathlib.Algebra.MvPolynomial.Variables.0.MvPolynomial.mem_vars_iff_mem_support._simp_1_\
3 u u_1
_private.Mathlib.Algebra.Order.GroupWithZero.Basic.0.inv_nonpos._simp_1_1 u_1
_private.Mathlib.Algebra.Order.Ring.IsNonarchimedean.0.IsNonarchimedean.apply_sum_le_sup._simp_1_\
1 u_2 u_5
_private.Mathlib.Algebra.Order.Star.Basic.0.StarOrderedRing.of_nonneg_iff'._simp_1_1 u_3
_private.Mathlib.Algebra.Polynomial.AlgebraMap.0.Polynomial.eq_zero_of_mul_eq_zero_of_smul._simp_\
1_2 u
_private.Mathlib.Algebra.Polynomial.AlgebraMap.0.Polynomial.eq_zero_of_mul_eq_zero_of_smul._simp_\
1_2 u_1
_private.Mathlib.Algebra.Polynomial.Coeff.0.Polynomial.coeff_C_mul._simp_1_2 u
_private.Mathlib.Algebra.Polynomial.Div.0.Polynomial.finiteMultiplicity_of_degree_pos_of_monic._s\
imp_1_3 u
_private.Mathlib.Analysis.Asymptotics.Lemmas.0.Asymptotics.isBigO_one_iff._simp_1_2 u_1 u_2
_private.Mathlib.Analysis.Asymptotics.Lemmas.0.Asymptotics.isBigO_one_iff._simp_1_2 u_3 u_2
_private.Mathlib.Analysis.Calculus.Deriv.Slope.0.hasDerivAt_iff_tendsto_slope_zero._simp_1_1 u v
_private.Mathlib.Analysis.Convex.EGauge.0.egauge_ball_le_of_one_lt_norm._simp_1_1
_private.Mathlib.Analysis.Normed.Group.InfiniteSum.0.cauchySeq_finset_of_norm_bounded_eventually.\
_simp_1_2 u_1
_private.Mathlib.Analysis.Normed.Module.Ball.Pointwise.0.smul_sphere'._simp_1_1 u_4
_private.Mathlib.Analysis.Normed.Unbundled.SmoothingSeminorm.0.smoothingSeminorm._simp_1 u_3
_private.Mathlib.Analysis.SpecialFunctions.Exp.0.Real.tendsto_exp_div_pow_atTop._simp_1_2 0
_private.Mathlib.Analysis.SpecialFunctions.Pow.NNReal.0.ENNReal.strictMono_rpow_of_pos._simp_1_2
_private.Mathlib.Analysis.SpecialFunctions.Pow.Real.0.Real.rpow_eq_zero._simp_1_1
_private.Mathlib.Basic.ENNReal.Inv.0.ENNReal.inv_lt_top._simp_1_2
_private.Mathlib.Basic.NNReal.Defs.0.Real.toNNReal_eq_toNNReal_iff._simp_1_1
_private.Mathlib.Data.Finset.BooleanAlgebra.0.Finset.compl_erase._simp_1_4 u_1
_private.Mathlib.Data.Finset.Card.0.Finset.exists_of_one_lt_card_pi._simp_1_2 0+ 0+
_private.Mathlib.Data.Finset.Image.0.Finset.coe_image._simp_1_1 u_1
_private.Mathlib.Data.Finset.Image.0.Finset.coe_image._simp_1_2 u_1 u_2
_private.Mathlib.Data.Finset.Pi.0.Finset.Pi.cons_injective._simp_1_2 0
_private.Mathlib.Data.Finset.Range.0.Finset.nonempty_range_iff._proof_1_4
_private.Mathlib.Data.Fintype.Pi.0.Fintype.mem_piFinset._simp_1_7 u u_1
_private.Mathlib.Data.Fintype.Pi.0.Fintype.mem_piFinset._simp_1_7 u_3 u_1
_private.Mathlib.Data.List.Nodup.0.List.nodup_flatMap._simp_1_4 u_1 u_2
_private.Mathlib.Data.List.Sublists.0.List.mem_sublists'._simp_1_3 u_1 u_2
_private.Mathlib.Data.Nat.Factorization.PrimePow.0.Nat.mul_divisors_filter_prime_pow._simp_1_4 u_1
_private.Mathlib.Data.Nat.Find.0.Nat.find_le_iff._simp_1_1
_private.Mathlib.Data.Nat.MaxPowDiv.0.Nat.maxPowDvdDiv.go_spec._simp_1_4
_private.Mathlib.Data.Prod.Basic.0.Prod.mk_right_injective._simp_1_1 u_1 u_2
_private.Mathlib.Data.Rat.Cast.Order.0.Rat.cast_strictMono._simp_1_1 u
_private.Mathlib.Data.Rat.Cast.Order.0.Rat.cast_strictMono._simp_1_1 u_1
_private.Mathlib.Data.Set.Insert.0.Set.insert_subset._proof_1_1 u_1
_private.Mathlib.FieldTheory.IntermediateField.Adjoin.Basic.0.IntermediateField.exists_finset_of_\
mem_iSup._simp_1_1 u_1 u_2
_private.Mathlib.GroupTheory.MonoidLocalization.MonoidWithZero.0.Submonoid.LocalizationMap.map_eq\
_zero_iff._simp_1_1 u_1 u_2
_private.Mathlib.LinearAlgebra.Dimension.StrongRankCondition.0.linearIndependent_le_infinite_basi\
s._simp_1_1 u_6 u_4
_private.Mathlib.LinearAlgebra.Finsupp.Supported.0.Finsupp.supported._simp_3 u_1 u_2
_private.Mathlib.LinearAlgebra.FreeModule.Finite.Matrix.0.linearMapEquivFun._proof_1 u_2
_private.Mathlib.LinearAlgebra.LinearIndependent.Defs.0.LinearIndependent.of_subsingleton'._simp_\
1_2 u_1 u_4
_private.Mathlib.LinearAlgebra.Matrix.Determinant.Basic.0.Matrix.det_mul._simp_1_2 0
_private.Mathlib.LinearAlgebra.Matrix.PosDef.0.Matrix.PosDef.diagonal._simp_1_1 u_1 u_4
_private.Mathlib.LinearAlgebra.Projection.0.Submodule.quotientEquivOfIsCompl._simp_4 u_1 u_1
_private.Mathlib.Logic.Equiv.Defs.0.Equiv.eq_symm_apply._proof_1_2 u_1+,u_2+^ u_1+,u_2+^
_private.Mathlib.Logic.Equiv.Defs.0.Equiv.eq_symm_apply._proof_1_2 u_4+ u_4+
_private.Mathlib.Logic.Equiv.Fin.Basic.0.finAddFlip_apply_mk_right._proof_1_1
_private.Mathlib.MeasureTheory.Function.L1Space.HasFiniteIntegral.0.MeasureTheory.hasFiniteIntegr\
al_iff_norm._simp_1_1 u_1 u_4
_private.Mathlib.MeasureTheory.Function.LpSeminorm.Indicator.0.MeasureTheory.memLp_indicator_iff_\
restrict._simp_1_1 u_1 u_2
_private.Mathlib.MeasureTheory.Function.SimpleFunc.0.MeasureTheory.SimpleFunc.map_preimage._simp_\
1_2 v
_private.Mathlib.MeasureTheory.Integral.Lebesgue.Basic.0.MeasureTheory.lintegral_eq_nnreal._simp_\
1_1 u_1 u_3
_private.Mathlib.MeasureTheory.Measure.Stieltjes.0.StieltjesFunction.outer_Ioc._simp_1_4 u_1
_private.Mathlib.NumberTheory.Divisors.0.Nat.filter_dvd_eq_properDivisors._simp_1_4 0
_private.Mathlib.NumberTheory.NumberField.Basic.0.NumberField.RingOfIntegers.ker_algebraMap_eq_bo\
t._simp_1_2 0
_private.Mathlib.NumberTheory.Padics.PadicNorm.0.padicNorm.nonarchimedean_aux
_private.Mathlib.Order.Bounds.Basic.0.upperBounds_empty._simp_1_2 0
_private.Mathlib.Order.CompactlyGenerated.Basic.0.CompleteLattice.Iic_coatomic_of_compact_element\
._simp_1_5
_private.Mathlib.Order.Defs.LinearOrder.0.instLawfulBCmpCompare_mathlib._simp_1 u_2
_private.Mathlib.Order.Filter.AtTopBot.Basic.0.Filter.tendsto_atTop'._simp_1_2 u v
_private.Mathlib.Order.Filter.AtTopBot.Tendsto.0.Filter.tendsto_atTop._simp_1_2 u_1 u_2
_private.Mathlib.Order.Filter.Bases.Basic.0.Filter.HasBasis.tendsto_left_iff._simp_1_2 u_1 u_2
_private.Mathlib.Order.Filter.Bases.Basic.0.Filter.hasBasis_self._simp_1_1 u_1 u_3
_private.Mathlib.Order.Filter.Basic.0.Filter.disjoint_iff._simp_1_2 u
_private.Mathlib.Order.Filter.Basic.0.Filter.frequently_iff_forall_eventually_exists_and._simp_1_1
_private.Mathlib.Order.Filter.Map.0.Filter.comap_map._simp_1_1 u_1
_private.Mathlib.Order.Filter.Prod.0.Filter.prod_eq_bot._simp_1_1 u_1
_private.Mathlib.Order.Filter.Prod.0.Filter.prod_eq_bot._simp_1_2 u_1 u_2
_private.Mathlib.Order.Filter.SmallSets.0.Filter.eventually_smallSets_eventually._simp_1_5
_private.Mathlib.Order.Filter.Tendsto.0.Filter.tendsto_pure._simp_1_3 u_1 u_2
_private.Mathlib.Order.Interval.Finset.Basic.0.Finset.Iio_insert._simp_1_3 u_1
_private.Mathlib.Order.Interval.Set.Pi.0.Set.pi_univ_Icc._simp_1_1 u_1 u_2
_private.Mathlib.Order.Lattice.Nat.0.Nat.instConditionallyCompleteLinearOrderBot._simp_2 0+
_private.Mathlib.Order.LiminfLimsup.0.Filter.HasBasis.liminf_eq_ite._simp_1_1 u
_private.Mathlib.Order.LiminfLimsup.0.Filter.limsup_const._simp_1_1 0+
_private.Mathlib.Order.Preorder.Finite.0.Finset.exists_maximalFor._simp_1_1 u_1
_private.Mathlib.RingTheory.DedekindDomain.AdicValuation.0.IsDedekindDomain.HeightOneSpectrum.val\
uation._proof_1 u_1
_private.Mathlib.RingTheory.DedekindDomain.IntegralClosure.0.FiniteDimensional.exists_is_basis_in\
tegral._simp_1_1 u_1,u_2^ u_1
_private.Mathlib.RingTheory.Ideal.Operations.0.Ideal.prod_eq_iInf_of_pairwise_isCoprime._simp_1_\
2 0 0
_private.Mathlib.RingTheory.Ideal.Quotient.Operations.0.RingHom.kerLift_injective._simp_1_1 u v u\
_1
_private.Mathlib.RingTheory.Multiplicity.0.emultiplicity_le_emultiplicity_iff._simp_1_1
_private.Mathlib.RingTheory.OreLocalization.Ring.0.OreLocalization.add_smul._simp_1_1 u_1
_private.Mathlib.RingTheory.PowerBasis.0.PowerBasis.mem_span_pow'._simp_1_3 u_1
_private.Mathlib.SetTheory.Cardinal.Basic.0.Cardinal.mk_lt_aleph0_iff._simp_1_1 0
_private.Mathlib.SetTheory.Cardinal.Basic.0.Cardinal.mk_lt_aleph0_iff._simp_1_1 u
_private.Mathlib.Topology.Compactness.Lindelof.0.IsLindelof.indexed_countable_subcover._simp_1_2 \
u_1
_private.Mathlib.Topology.ContinuousOn.0.continuousWithinAt_union._simp_1_2 u_1 u_2
_private.Mathlib.Topology.Inseparable.0.Topology.IsInducing.specializes_iff._simp_1_2 u_1 0
_private.Mathlib.Topology.Inseparable.0.Topology.IsInducing.specializes_iff._simp_1_2 u_1 u_2
_private.Mathlib.Topology.Instances.ENNReal.Lemmas.0.ENNReal.tendsto_mul._simp_1_3 u_1 u_1 u_1
_private.Mathlib.Topology.Maps.Basic.0.Topology.IsInducing.continuous_iff._simp_1_1 u_1 u_2
_private.Mathlib.Topology.MetricSpace.HausdorffDistance.0.IsOpen.exists_iUnion_isClosed._simp_1_\
6 0 0
_private.Mathlib.Topology.MetricSpace.HausdorffDistance.0.IsOpen.exists_iUnion_isClosed._simp_1_\
6 u v
_private.Mathlib.Topology.MetricSpace.Pseudo.Constructions.0.NNReal.nndist_eq._simp_1_2
_private.Mathlib.Topology.MetricSpace.Pseudo.Constructions.0.NNReal.nndist_eq._simp_1_3 0
_private.Mathlib.Topology.NhdsSet.0.mem_nhdsSet_iff_forall._simp_1_3 u_1,u_2^ u_2
_private.Mathlib.Topology.Order.0.closure_induced._simp_1_3 u_1 0
_private.Mathlib.Topology.Order.0.closure_induced._simp_1_3 u_1 u_1
_private.Mathlib.Topology.Order.DenselyOrdered.0.closure_Ioo._simp_1_2 u_2
_private.Mathlib.Topology.Order.LeftRightNhds.0.mem_nhdsLE_iff_exists_Ioc_subset'._proof_1_2
_private.Mathlib.Topology.Separation.Basic.0.IsCompact.mem_closure_iff_exists_inseparable._simp_1\
_3 u_1
_private.Mathlib.Topology.Separation.Hausdorff.0.t2_iff_nhds._simp_1_2 u_1
_private.Mathlib.Topology.UniformSpace.Basic.0.UniformSpace.comap._simp_1 u_1 u_2 u_3
_private.Mathlib.Topology.UniformSpace.Basic.0.UniformSpace.comap._simp_1 u_4 u_3 u_3
_private.Mathlib.Topology.UniformSpace.Cauchy.0.DiscreteUniformity.eq_pure_of_cauchy._simp_1_1 u_4
_private.Mathlib.Topology.UniformSpace.Cauchy.0.cauchy_iff._simp_1_3 u_1 u_2
_private.Mathlib.Topology.UniformSpace.UniformEmbedding.0.isComplete_image_iff._simp_1_2 u_3 u_4
_private.Mathlib.Topology.UniformSpace.UniformEmbedding.0.isComplete_image_iff._simp_1_3 u_1 u_2
_private.OAI.NumberTheory.Beal.Bose.Measure.0.OAI.NumberTheory.Beal.LocalModel.BoseImpl.Radial.Io\
c_eq
_private.OAI.NumberTheory.Beal.Calibration.Calibrate.0.OAI.NumberTheory.Beal.Calibration.PolarAux\
.Row.trans_eq
_private.OAI.NumberTheory.Beal.Calibration.Calibrate.0.OAI.NumberTheory.Beal.Calibration.PolarAux\
.Row.typed_ans
_private.OAI.NumberTheory.Beal.Calibration.TaperRamp.0.OAI.NumberTheory.Beal.Calibration.Taper.qu\
ad
_private.OAI.NumberTheory.Beal.Calibration.TreeDefinitions.0.OAI.NumberTheory.Beal.Calibration.Tr\
ee.Frame.valid_tensorReb._simp_1_4 u_1
_private.OAI.NumberTheory.Beal.Cyclic.BridgeBounds.0.OAI.NumberTheory.Beal.Cyclic.Bridge.log_two_\
le
_private.OAI.NumberTheory.Beal.Gauss.MeanFormula.0.OAI.NumberTheory.Beal.Gauss.Box.loss
_private.OAI.NumberTheory.Beal.Gauss.MeanFormula.0.OAI.NumberTheory.Beal.Gauss.Test.M
_private.OAI.NumberTheory.Beal.Gauss.Sign.0.OAI.NumberTheory.Beal.Gauss.mon_opp._simp_1_1 u_3 u_1
_private.OAI.NumberTheory.Beal.Jets.Peel.0.OAI.NumberTheory.Beal.p_one
_private.OAI.NumberTheory.Beal.Jets.PrismConstruction.0.OAI.NumberTheory.Beal.Jets.Fontaine.dualE\
v._proof_7
_private.OAI.NumberTheory.Beal.Jets.PrismConstruction.0.OAI.NumberTheory.Beal.Jets.Fontaine.xi_eq
_private.OAI.NumberTheory.Beal.Jets.StageRings.0.OAI.NumberTheory.Beal.Jets.Over.equiv._proof_3
_private.OAI.NumberTheory.Beal.NeutralSubstitution.Auxiliary.0.OAI.NumberTheory.Beal.NeutralSubst\
itution.signed
_private.OAI.NumberTheory.Beal.PrimeEstimate.Main.0.OAI.NumberTheory.Beal.PrimeEstimate.P
_private.OAI.NumberTheory.Beal.ProbeCalculus.ProbeShift.0.OAI.NumberTheory.Beal.ProbeCalculus.Pro\
be.shiftSeq_tapSeq._simp_1_1
_private.OAI.NumberTheory.Beal.ProbeCalculus.ReadInterpolation.0.OAI.NumberTheory.Beal.ProbeCalcu\
lus.Ctx.price_slide._simp_1_2 0
_private.OAI.NumberTheory.Beal.ProbeCalculus.ReadLogic.0.OAI.NumberTheory.Beal.ProbeCalculus.Read\
.instSemilatticeSup._proof_5
_private.OAI.NumberTheory.Beal.Profile.RasterBasic.0.OAI.NumberTheory.Beal.LocalModel.G.pull_id._\
simp_1_3
_private.OAI.NumberTheory.Beal.Profile.Saturation.0.OAI.NumberTheory.Beal.LocalModel.Saturation.p\
ropagate._simp_1_1 u_4 u_4
_private.OAI.NumberTheory.Beal.Segre.Twin.0.OAI.NumberTheory.Beal.Segre.assigns_iff._simp_1_3
_private.OAI.NumberTheory.Beal.Sensor.FormulaLimit.0.OAI.NumberTheory.Beal.WindowPrice.Mux.Schedu\
le.path_curve
_private.OAI.NumberTheory.Beal.Width.Gradient.0.OAI.NumberTheory.Beal.Width.Setup.sum_term
_private.OAI.NumberTheory.Beal.Width.Shape.0.OAI.NumberTheory.Beal.Width.exists_candidates._simp_\
1_1 u
_private.OAI.NumberTheory.Beal.Width.Shape.0.OAI.NumberTheory.Beal.Width.ker
_private.OAI.NumberTheory.Beal.Width.Step.0.OAI.NumberTheory.Beal.Width.Pure.sees_digits
_private.OAI.NumberTheory.Beal.Width.Step.0.OAI.NumberTheory.Beal.Width.Setup.CO
_private.OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Envelope.Minorant.0.OAI.NumberTheory.Ex\
tendedRiemannHypothesis.Envelope.q_nonneg
_private.OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Energy.0.OAI.NumberTheory.Transcende\
nce.Shared.SpectralBooks.Fermion.countCoefficient
_private.OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.0.OAI.NumberTheory.Transcend\
ence.Shared.SpectralBooks.Fermion.exists_integral_factors._simp_1_1 u_3
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.DiskRouting.0.OAI.NumberTheory.Transcende\
nce.Tensor.Diagonal.Map.Minor.RowOk.blue
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.DiskRouting.0.OAI.NumberTheory.Transcende\
nce.Tensor.Diagonal.Map.Minor.RowOk.green
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.GrammarExpand.0.OAI.NumberTheory.Transcen\
dence.Tensor.Diagonal.Grammar.Params.accept_sum._simp_1_10 u_1
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.GrammarStep.0.OAI.NumberTheory.Transcende\
nce.Tensor.Diagonal.Grammar.Params.plan._simp_1_1 u_1
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PatchFinish.0.OAI.NumberTheory.Transcende\
nce.Tensor.Diagonal.Patch.quantize._simp_1_6 0
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseBRows.0.OAI.NumberTheory.Transcenden\
ce.Tensor.Diagonal.Recut.Stage.tokens_iff._simp_1_1 0+,u_1^,u_4^ u_1 u_4
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SeparatorProgress.0.OAI.NumberTheory.Tran\
scendence.Tensor.Diagonal.Separator.layer._simp_1_1 u_1,u_2^
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SocketCharge.0.OAI.NumberTheory.Transcend\
ence.Tensor.Diagonal.socketCharge_le_iff._simp_1_1 0
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SocketCharge.0.OAI.NumberTheory.Transcend\
ence.Tensor.Diagonal.socketCharge_le_iff._simp_1_1 u
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SocketCharge.0.OAI.NumberTheory.Transcend\
ence.Tensor.Diagonal.socketCharge_sparse._simp_1_1 u_3
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SoupFast.0.OAI.NumberTheory.Transcendence\
.Tensor.Diagonal.Codec.Emits.test_zero._simp_1_1 u_1+ u_3+
_private.OAI.NumberTheory.Transcendence.Tensor.Layout.Restrictions.0.OAI.NumberTheory.Transcenden\
ce.Tensor.Layout.sum_shared_kernel._simp_1_2 0 0
_private.OAI.NumberTheory.Transcendence.Tensor.Layout.Restrictions.0.OAI.NumberTheory.Transcenden\
ce.Tensor.Layout.supp_map._simp_1_4 u v
abs_sub_comm 0
add_add_add_comm u_2
add_add_sub_cancel u_1
add_assoc u_3
add_eq_right 0
add_eq_zero._simp_1 u
add_le_add_left u_2
add_le_add_right u_1
add_le_add_right u_2
add_le_add_right u_6
add_left_cancel_iff u_1
add_neg_add_add_cancel u_1
add_neg_cancel u_1
add_neg_eq_iff_eq_add u_1
add_neg_eq_iff_eq_add u_3
add_right_cancel_iff u_1
add_sub_cancel_left u_1
add_sub_cancel_right u_1
add_sub_sub_cancel u_1
add_tsub_cancel_right 0
algEquivEquivAlgHom._proof_3 0 0
algebraMap.coe_mul u_2 u_2
algebraMap.coe_mul u_3 u_3
algebraMap.coe_natCast 0 u_1
algebraMap.coe_neg u_1 u_2
algebraMap.coe_zero u_2 u_3
algebraMap.coe_zero u_3 u_1
and_congr_left
and_false
and_iff_left_of_imp
and_true
apply_dite u_1+ u_1+
apply_ite u+ v+
beq_iff_eq 0
bot_unique u_1
ciSup_const u_1 u_4
closure 0
closure_minimal u_1
cond.eq_2 0+
congr u_1 0+
congr u_3+ u_4+
congrArg 0++ 0+
congrArg u_1+ u_2+,u_1+^
congrArg u_2+ u_3+,u_4+^
congrArg u_2+,u_1+^ 0+
congrArg u_2+,u_1+^ u_1+,u_2+^
congrArg u_3 0+
congrArg u_3 u_2
congrArg u_3+ u_2+
congrArg u_3+ u_2+,u_3+^
congrArg u_4+ u_4+
congrArg₂ u_3+ u_4+ u_2+
congrFun 0+ 0+
congrFun' u_1+ u_1+
congrFun' u_4+ 0+
congr_arg_heq 0+ u_1+
congr_arg_heq u+,v+^ 0+
congr_arg_heq u_1+,u_2+^ u_1+
congr_arg_heq u_1+,u_3+^ u_3+
congr_arg_heq u_1+,u_3+^ u_4+
congr_arg_heq u_1+,u_4+^ u_1+,u_4+^
congr_arg_heq u_2+,v+^ u_2+,v+^
congr_arg_heq u_4+ u_4+
congr_arg_heq u_5+,u_6+^ 0+
congr_arg_heq u_6+ 0+
congr_arg_heq v+ v+
congr_arg_heq w+ 0+
continuous_const_add 0
continuous_dist u
continuous_fst u u
dif_neg u_1+
dif_neg u_2+
disjoint_compl_left u_2
dist_zero_left u_1
dist_zero_left u_2
dist_zero_right u_4
dite u+
dite_congr u_1
dite_eq_left u_1+,u_2+^
dite_eq_left_of_eq_true u_1+,u_2+^
dite_eq_right u_1
div_eq_mul_inv u
div_eq_mul_inv u_2
div_le_div_of_nonneg_right 0
div_le_iff₀' u_3
div_lt_iff₀ 0
div_nonneg 0
dvd_mul_left u
eq_comm_eq v+
eq_div_of_mul_eq 0
eq_iff_true_of_subsingleton._simp_1 u_1+
eq_inv_of_mul_eq_one_right u_1
eq_neg_add_iff_add_eq u_3
eq_neg_of_add_eq_zero_right 0
eq_or_lt_of_le 0
eq_or_ne 0+
eq_or_ne u_1
eq_self u_4+
eq_sub_iff_add_eq 0
eq_sub_iff_add_eq u_3
eq_sub_of_add_eq 0
eq_sub_of_add_eq' 0
exists_apply_eq_apply._simp_1 0+ 0+
exists_apply_eq_apply._simp_1 u_1+ u_2+
exists_eq_right'._simp_1 u_2+
exists_false._simp_1 u_1+
exists_prop._simp_1
exists_prop_congr
fderiv_def u_1 u_2 u_3
finRotate_last'._proof_2
finSuccEquiv._proof_1
finsum_of_infinite_support u_1 u_7
forall_const._simp_1 u_1+
forall_eq._simp_1 u_1+
funext u_1+ u_2+
funext u_4+ u_1+
funext₂ 0+ 0+ 0+
gt_iff_lt._simp_1 u_2
gt_mem_nhds 0
hasDerivWithinAt_iff_tendsto_slope' 0 0
heq_of_eq u_2
heq_of_eq v+
iInf u_2 u_2+
iInf_emptyset u_3 u_1
iInf_le 0 0+
iInf_pos 0
iInf_pos u
iSup_pos u_1
iSup_subtype u_3 u_3+
id_eq 0+
id_eq u_2+
if_congr u_1
if_neg 0+
if_pos u_1
iff_false
imp_congr_left
implies_true 0
implies_true u_1+,u_2+^
implies_true u_2+,u_3+^
inf_eq_right u_1
inf_le_of_left_le u_1
inf_le_of_right_le u
inf_le_of_right_le u_1
inf_of_le_left u
inf_of_le_left u_2
inf_of_le_right u
instBEqOfDecidableEq 0
instCommSemiringNNRat
instContinuousAddAdditiveOfContinuousMul u_2
instContinuousMulMultiplicativeOfContinuousAdd u_3
instDecidableAnd._proof_1
instDecidableEqSum.decEq._proof_4 u_9 u_8
instDecidableEqSum.decEq._proof_5 u_9 u_8
instDistribOfSemiring u_2
instFiniteAlgHomOfFinite u_1 u_2 u_2
instFunLikeOrderEmbedding u_3 u_3
instHAdd u
instHAdd u_6
instHAdd u_8
instHAdd w
instHMul u
instHMul u_10
instHMul u_3
instHSMul 0 u_4
instHasEquivOfSetoid 0+
instIdempotentOpMax_mathlib u
instIsAddTorsionFreeAdditiveOfIsMulTorsionFree u_1
instIsBotZeroClass 0
instIsDedekindFiniteMonoid u_1
instIsEmptyFalse
instIsOrderedModule u_1 u_1
instIsRightCancelAddOfAddRightReflectLE 0
instLEENat
instLTAdditive u_1
instLawfulBEq 0
instLawfulBEq u_1
instLinearOrderENat
instMeasurableEqOfSecondCountableTopologyOfT2Space 0
instMulZeroClassOfSemiring u
instMulZeroOneClassOfSemiring u,v^+
instMulZeroOneClassOfSemiring v,u^+
instMulZeroOneClassOfSemiring w,v^+
instNeZeroNatHAdd_1
instOneMultiplicativeOfZero u_3
instOrderedSubENat
instPolynormableSpace 0 0
instReflLe 0
instSMulOfMul u_1
instSeparatelyContinuousAddAdditiveOfSeparatelyContinuousMul u_1
instSubsingletonDecidable
instSuccOrderOrderDualOfPredOrder u_1
instTopologicalSpaceAdditive u_2
instTopologicalSpaceMultiplicative u_3
integral_univ_inv_one_add_sq
interior u
intervalIntegral.integral_of_le u_5
intervalIntegral.integral_symm u_5
inv_le_inv₀ u_3
inv_pos._simp_1 u_3
inv_pos_of_pos 0
inv_smul_smul₀ 0 0
invertibleOfPos._proof_1 0
isClosed_le_prod 0
isCompact_singleton 0
isGLB_Ioi 0
isGLB_iff_sInf_eq u_1
isPrimePow_def u_1
isUnit_of_invertible u
isUnit_of_subsingleton u_1
ite u_5+
ite.congr_simp u_1
ite_cond_congr u_3+
ite_cond_congr u_4
ite_cond_congr u_7+
ite_cond_congr u_8+,u_9+^
ite_cond_congr w+
ite_congr 0+
ite_eq_ite._simp_1 u_1
ite_eq_left 0++
ite_eq_left u_2
ite_eq_left_iff._simp_1 u_1
ite_eq_left_of_eq_true 0++
ite_eq_right u+
ite_eq_right u_2
ite_eq_right_of_eq_false u_3+
ite_false 0+
ite_self 0+
ite_true 0+
le_add_of_nonneg_left u_1
le_add_of_nonneg_right 0
le_add_tsub u_1
le_bot_iff._simp_1 0
le_bot_iff._simp_1 u_1
le_div_iff₀' u_3
le_iff_eq_or_lt u_2
le_iff_lt_or_eq 0
le_inf u
le_inv_mul_iff₀ 0
le_max_iff._simp_1 u
le_min_iff 0
le_of_eq_of_le u_3
le_of_le_of_eq u_2
le_of_not_gt u_2
le_rfl 0
le_rfl u_1
le_rfl u_2
le_sup_left u
le_sup_of_le_left 0+
le_sup_of_le_right u_2
le_sup_right u
le_total u
le_trans' u_2
le_trans' u_6
left_ne_zero_of_mul u_1
logDeriv 0 0
lt_iff_lt_of_le_iff_le' u_1 u_1
lt_isLUB_iff u_1
lt_max_of_lt_right u_3
lt_min_iff._simp_1 u_1
lt_of_le_of_ne' u_1
lt_of_lt_of_eq'' u_1
lt_of_lt_of_le 0
lt_of_mul_lt_mul_left 0
lt_of_not_ge u_1
lt_of_not_ge u_2
lt_self_iff_false._simp_1 0
lt_top_of_lt 0
lt_trans 0
lt_trans u_1
lt_trichotomy 0
lt_tsub_iff_left 0
map_eq_zero_iff u u u
map_mul_eq_one u_3 u_1 u_2
max_eq_left u_1
max_eq_right u_1
max_lt 0
max_lt u_1
measurableSet_Ioo 0
measurable_fst u_1 u_1
measurable_prodMk_left u_1 u_2
measurable_subtype_coe u_1,u_2^
mem_closedBall_iff_norm u_1
min_eq_left u_2
min_eq_right 0
min_eq_right u_2
minpoly.rootsOfMinPolyPiType._proof_2 0 u_1
minpoly.rootsOfMinPolyPiType._proof_2 u_1 u_2
minpoly.rootsOfMinPolyPiType._proof_3 u_2
minpoly.rootsOfMinPolyPiType._proof_3 u_3
mul_assoc u_3
mul_div_mul_left 0
mul_dvd_mul u
mul_eq_mul_left_iff._simp_1 u_1
mul_eq_zero_of_left u_5
mul_eq_zero_of_right u_4
mul_invOf_cancel_right' u
mul_inv_cancel_right₀ u_2
mul_inv_cancel₀ u_2
mul_inv_lt_iff₀ u_2
mul_ite_zero u_1
mul_le_mul_of_nonneg_left 0
mul_mul_mul_comm u_1
mul_ne_zero 0+
mul_neg_one 0
mul_one_div u_1
mul_one_div_cancel 0
ne_of_apply_ne u_1+ u_1+
ne_of_mem_of_not_mem u_2 u_2
ne_of_ne_of_eq 0+
ne_zero_of_dvd_ne_zero 0
ne_zero_of_dvd_ne_zero u_1
ne_zero_of_eq_one u_1
ne_zero_of_eq_one u_3
neg_add u_4
neg_add_cancel_left u_1
neg_eq_iff_eq_neg u_1
neg_eq_neg_one_mul u_1
neg_eq_zero u_1
neg_le_neg_iff._simp_1 u_2
neg_mul_neg u
neg_nonneg u_1
neg_one_smul 0 0
neg_one_smul 0 u_1
nhds u
nhdsWithin 0
nhds_neBot u_1
nonZeroDivisors.coe_ne_zero 0
normSeminorm._proof_1 0 0
normSeminorm._proof_1 u_7 u_1
normalClosure.algHomEquiv._proof_3 u_2 u_1
not_forall_of_exists_not u_1+
not_isMax_of_lt u_1
not_lt 0
not_or._simp_1
of_decide_eq_self_eq_true u_1+
one_lt_inv₀ 0
one_ne_zero' v
one_pow 0
or_iff_left_of_imp
orderOf u_1
orderOf_dvd_iff_pow_eq_one u_1
orderOf_dvd_iff_zpow_eq_one u_1
orderOf_eq_zero u_1
pos_of_gt 0
pow_le_of_le_one 0
pow_ne_zero_iff 0
pow_succ_pos u_2
rootsOfUnityEquivNthRoots._simp_1 u_2
round 0
sdiff_le_comm u_2
self_le_add_right u_1
semigroupDvd 0
smul_eq_zero._simp_1 u_1 u_3
smul_inv_smul₀ 0 u_2
smul_one_mul u_1 0
smul_one_mul u_3 0
smul_one_mul u_3 u_2
smul_smul u_1 u_3
sub_add_sub_cancel u_3
sub_eq_of_eq_add' u_1
sub_eq_self u_1
sub_left_inj 0
sub_left_inj u_1
sub_lt_self u
sub_neg 0
sub_nonneg._simp_1 u_1
sub_pos._simp_1 u
sub_right_comm u_1
sub_right_inj._simp_1 0
succ_nsmul u_3
summable_of_hasFiniteSupport u_1 u_2
sup_comm 0+
sup_eq_bot_iff._simp_2 u_1
sup_inf_sdiff u_1
sup_le_sup_right 0
sup_of_le_left u
sup_of_le_left u_2
sup_of_le_right u
sup_of_le_right u_2
sup_sub_inf_eq_abs_sub 0
sup_sub_inf_eq_abs_sub u_1
tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within 0 0
tendsto_nhds_of_eventually_eq 0 u_1
tendsto_nhds_of_tendsto_nhdsWithin u_1 u_1
tendsto_one_div_atTop_nhds_zero_nat 0
top_inf_eq u_1
top_unique u_2
true_and
true_equivalence 0+
true_iff
true_implies
tsub_le_iff_left 0
tsub_le_tsub_iff_right u_1
two_mul 0
two_pos 0
two_smul 0 u_1
uniformity u_1,u_2^,u_3^
unitInterval.one_mem
unitInterval.zero_mem
unitsEquivNeZero._proof_3 v
wittPolynomial 0
zero_le u
zero_lt_one 0
zero_ne_one._simp_1 0
zpow_zero u_1
zpow_zero u_2
*u,v^+,v+^
*u_6
*u_9
*v+,u+^
*z+
AEMeasurable.restrict u_1 u_5
AEMeasurable.restrict u_2 u_3
AbsoluteValue.abs._proof_3 0
AbsoluteValue.comp._proof_1 u_1 0
AbsoluteValue.comp._proof_1 u_1 u_2
AbsoluteValue.comp._proof_1 u_2 u_1
AbsoluteValue.comp._proof_1 u_2 u_2
AbsoluteValue.comp._proof_1 u_4 u_2
AbsoluteValue.comp._proof_1 u_5 u_2
AbsoluteValue.comp._proof_1 v u
AbsoluteValue.eq_zero u_1 u_2
AbsoluteValue.funLike._proof_1 u_1 0
AbsoluteValue.map_neg u_1 u_2
AbsoluteValue.map_one u_1 0
AbsoluteValue.map_zero u_1 0
AbsoluteValue.map_zero u_2 u_3
AbsoluteValue.mulHomClass u_1 0
AbsoluteValue.nonneg u_1 u_2
AbsoluteValue.nonneg u_4 u_5
AbsoluteValue.zeroHomClass u_4 u_5
Add u_2
Add u_9
AddAction u_1 u_5
AddAction u_2 u_1
AddAction u_2 u_3
AddAction.mem_orbit u_2 u_3
AddAction.mem_orbit_self u_1 u_3
AddAction.mem_orbit_symm u_1 u_2
AddAction.orbitRel._proof_3 u_1 u_2
AddAction.orbit_eq_iff u_1 u_2
AddAction.orbit_eq_iff u_2 u_1
AddAction.orbit_vadd u_1 u_2
AddAction.orbit_vadd_subset u_1 u_3
AddCommGroup.toAddCancelCommMonoid._proof_1 u_1
AddCommGroup.toAddCancelCommMonoid._proof_1 u_2
AddCommGroup.toAddCancelCommMonoid._proof_1 u_3
AddCommGroup.toAddCommMonoid u_1,u_3^
AddCommGroup.toAddGroup u_3
AddCommGroup.toDivisionAddCommMonoid u_4
AddCommGroup.toIntModule u_1
AddCommGroup.toIntModule u_3
AddCommGroupWithOne.toAddCommMonoidWithOne 0
AddCommMonoid u_3
AddCommMonoid u_7
AddCommMonoid.toAddCommSemigroup u_1+
AddCommMonoid.toAddMonoid u
AddCommMonoid.toAddMonoid u_3
AddCommMonoidWithOne.toAddMonoidWithOne uA
AddCommMonoidWithOne.toAddMonoidWithOne uB
AddCommSemigroup u_1
AddCommSemigroup.toAddSemigroup u_3
AddCon.instFunLikeForallProp._proof_1 u_1
AddCon.lift._proof_2 u_1 u_2
AddCon.lift._proof_2 u_1,u_2^ u_3
AddCon.lift._proof_2 u_3 u_5
AddCon.lift._proof_2 u_5 u_3
AddCon.lift._proof_2 u_5,u_6^ u_5,u_6^
AddCon.rel_mk u_1
AddEquiv.map_zero u_3 u_1
AddEquiv.refl._proof_1 u_1
AddEquivClass.instAddMonoidHomClass 0 0 0
AddEquivClass.instAddMonoidHomClass u,v^,w^ v u,w^
AddEquivClass.instAddMonoidHomClass u_1 u_1 u_1
AddEquivClass.instAddMonoidHomClass u_1,u_3^,u_4^ u_1,u_3^ u_4
AddEquivClass.instAddMonoidHomClass u_11,u_12^,u_7^ u_12 u_11,u_7^
AddEquivClass.instAddMonoidHomClass u_3,u_5^ u_3 u_5
AddEquivClass.instAddMonoidHomClass u_3,u_5^ u_5 u_3
AddEquivClass.map_add u_1,u_2^ u_2 u_1
AddEquivClass.map_add u_1,u_2^,u_3^ u_3 u_1,u_2^
AddEquivClass.map_add u_2,u_8^ u_8 u_2
AddGroup.FG.mk u_3
AddGroup.FG.mk u_4
AddGroup.FG.out u_3
AddGroup.FG.out u_4
AddGroup.addRightReflectLE_of_addRightMono u_1
AddGroup.continuousConstSMul_int u_8
AddGroup.covariant_iff_contravariant u_2
AddGroup.instAddTorsor u_1
AddGroup.toAddCancelMonoid._proof_1 u_1
AddGroup.toAddCancelMonoid._proof_2 u_1
AddGroup.toAddCancelMonoid._proof_3 u_1,u_2^
AddGroup.toAddCancelMonoid._proof_3 u_3
AddGroup.toAddCancelMonoid._proof_3 u_5
AddGroup.toAddCancelMonoid._proof_4 u_5
AddGroup.toOrderedSub u
AddGroup.toSubtractionMonoid u_5
AddGroup.toSubtractionMonoid u_6
AddGroup.toSubtractionMonoid v
AddGroup.toSubtractionMonoid._proof_1 u_1
AddGroup.toSubtractionMonoid._proof_2 u_1
AddGroupFilterBasis.isTopologicalAddGroup u_6
AddGroupNorm.eq_zero_of_map_eq_zero' u_1
AddGroupWithOne.toAddMonoidWithOne u
AddGroupWithOne.toIntCast u
AddHom.map_add u_1 u_3
AddHom.map_add u_10 u_9
AddLECancellable.le_add_tsub_swap u_1
AddLECancellable.le_tsub_iff_left u_1
AddLECancellable.tsub_eq_of_eq_add u_1
AddLeftCancelMonoid.toAddMonoid u_1
AddLeftMono u_3
AddLeftMono u_5
AddMemClass.add._proof_1 u_1 u_1
AddMemClass.add_mem u_1 u_1
AddMonoid.FG.fg_top u_3
AddMonoid.FG.mk u_3
AddMonoid.add_zero u_2
AddMonoid.toAdd u_1
AddMonoid.toAdd u_2
AddMonoid.toAddAction._proof_1 0
AddMonoid.toAddAction._proof_2 u_1
AddMonoid.toAddSemigroup u_3
AddMonoid.toNSMul u_2
AddMonoid.toOppositeAddAction._proof_1 u_1
AddMonoid.toZero u_1
AddMonoid.toZero u_2
AddMonoid.zero_add u_3
AddMonoidAlgebra 0 0
AddMonoidAlgebra u_2 u_1
AddMonoidAlgebra.coeff u 0
AddMonoidAlgebra.coeff u_1 u_2
AddMonoidAlgebra.coeffEquiv._proof_2 0 u
AddMonoidAlgebra.coeffEquiv._proof_2 u_2 u_1
AddMonoidAlgebra.coeff_eq_zero._simp_1 u_3 u_7
AddMonoidAlgebra.coeff_inj u_1 u_4
AddMonoidAlgebra.coeff_inj._simp_1 u_1 u_4
AddMonoidAlgebra.commRing u_1 u_2
AddMonoidAlgebra.ext_iff u_3 u_7
AddMonoidAlgebra.mapAddEquiv._proof_3 u_2 u_1
AddMonoidAlgebra.mapDomainRingEquiv._proof_4 u_2 u_1
AddMonoidAlgebra.nonAssocSemiring u u_1
AddMonoidAlgebra.nonAssocSemiring u_1 0
AddMonoidAlgebra.semiring 0 u_1
AddMonoidAlgebra.semiring u u
AddMonoidAlgebra.supDegree_single_ne_zero u u_1 u_1
AddMonoidAlgebra.zero 0 0
AddMonoidHom.add._proof_1 u_2 u_3
AddMonoidHom.add._proof_1 u_3 u_2
AddMonoidHom.add_apply u_1 u_1
AddMonoidHom.codRestrict u v u_2
AddMonoidHom.comp u_2 u_3 u_4
AddMonoidHom.comp._proof_1 u_2 u_1,u_3^ u_3
AddMonoidHom.comp._proof_1 u_9 u_8 u_7
AddMonoidHom.eqLocusM u_3 u_4
AddMonoidHom.eq_iff u v
AddMonoidHom.flip._proof_2 u_1 u_3 u_2
AddMonoidHom.fst._proof_1 u_1 u_2
AddMonoidHom.fst._proof_2 u_1 u_2
AddMonoidHom.ker._proof_2 u_6 u_1
AddMonoidHom.liftOfRightInverse u_1 u_2 u_3
AddMonoidHom.map_add u_1 u_2,u_3^
AddMonoidHom.map_add u_2 0
AddMonoidHom.map_add u_2 u_3
AddMonoidHom.map_add u_3 u_1
AddMonoidHom.map_add u_3 u_1,u_2^
AddMonoidHom.map_add u_3 u_4
AddMonoidHom.map_neg u_1 0
AddMonoidHom.map_neg u_1 u_4
AddMonoidHom.map_nsmul u_1 u_2
AddMonoidHom.map_zero u_1 u_2
AddMonoidHom.map_zero u_2 u_1
AddMonoidHom.map_zero u_3 u_1
AddMonoidHom.map_zero u_3 u_5
AddMonoidHom.map_zero u_4 u_5
AddMonoidHom.map_zero u_7 u_8
AddMonoidHom.map_zero u_8 u_9
AddMonoidHom.mrange._proof_1 u_1 u_2 u_3
AddMonoidHom.mrange._proof_1 u_6 u_5 u_5,u_6^
AddMonoidHom.snd._proof_1 u_1 u_2
AddMonoidHom.snd._proof_2 u_1 u_2
AddMonoidHom.toIntLinearMap._proof_2 0 0
AddMonoidHom.toMultiplicative._proof_3 0 0
AddMonoidHom.toMultiplicative._proof_3 u_1 u_2,u_3^
AddMonoidHom.toMultiplicative._proof_3 u_3 u_2
AddMonoidHom.toMultiplicative._proof_3 u_4,u_5^ u_2
AddMonoidHom.toMultiplicative._proof_3 u_6 u_5
AddMonoidHom.toMultiplicative._proof_4 0 u_1
AddMonoidHom.toMultiplicative._proof_4 u_3 u_2
AddMonoidHom.toMultiplicative._proof_4 u_4 u_3
AddMonoidHom.toZeroHom u v
AddMonoidHom.toZeroHom uA uA,uB^
AddMonoidHom.toZeroHom uB uA,uB^
AddMonoidHom.toZeroHom u_2 u_4
AddMonoidHomClass.toAddMonoidHom u v u,v^
AddMonoidHomClass.toAddMonoidHom u_2 u_3 u_1
AddMonoidHomClass.toZeroHomClass u_1,u_2^,u_3^ u_3 u_1,u_2^
AddMonoidWithOne.toNatCast u_2
AddMonoidWithOne.toOne uA
AddMonoidWithOne.toOne uB
AddMonoidWithOne.toOne u_2
AddMonoidWithOne.toOne u_3
AddOpposite.instAddGroup._proof_1 u_1
AddOpposite.instAddMonoid._proof_4 u_1
AddOpposite.instAddMonoid._proof_5 u_1
AddOpposite.instAddSemigroup._proof_1 u_1
AddOpposite.instAddZeroClass._proof_1 u_1
AddOpposite.instAddZeroClass._proof_2 u_1
AddOpposite.instSubNegMonoid._proof_1 u_1
AddOpposite.instSubNegMonoid._proof_2 u_1
AddOpposite.instSubNegMonoid._proof_3 u_1
AddOpposite.instSubNegMonoid._proof_4 u_1
AddOpposite.instSubNegMonoid._proof_5 u_1
AddOpposite.op_inj u_1
AddOpposite.unop_add u_1
AddSemiconjBy u_2
AddSemigroup u_3
AddSemigroup.to_isAssociative u_1
AddSemigroup.to_isLawfulIdentity u_4
AddSubgroup.closure_eq u_1
AddSubgroup.copy._proof_3 u_1
AddSubgroup.instSetLike._proof_1 u_1
AddSubgroup.instTop u
AddSubgroup.instTop._proof_1 u_1
AddSubgroup.mem_toAddSubmonoid._simp_1 u_1
AddSubgroup.quotientEquivOfEq._proof_1 u_1
AddSubgroup.quotientEquivOfEq._proof_2 u_1
AddSubgroup.quotientEquivOfEq._proof_4 u_1
AddSubgroup.sub._proof_1 0
AddSubgroup.zmultiples._proof_3 u_1
AddSubgroupClass.sub 0 0
AddSubmonoid.add_mem u_2,u_5^
AddSubmonoid.add_mem u_3
AddSubmonoid.closure_eq u_1
AddSubmonoid.closure_eq_of_le u_2
AddSubmonoid.comap u_4 u_5 u_4,u_5^
AddSubmonoid.comap._proof_2 u_4 u_3,u_4^ u_3
AddSubmonoid.instBot._proof_1 u_1
AddSubmonoid.instBot._proof_2 u_1
AddSubmonoid.instCompleteLattice._proof_14 u_1
AddSubmonoid.instSetLike u_1
AddSubmonoid.instSetLike u_4
AddSubmonoid.instTop._proof_1 u_1
AddSubmonoid.prod u_8 u_4
AddSubmonoid.zero_mem u_3
AddSubmonoid.zero_mem' u_3
AddSubmonoid.zero_mem' u_4
AddSubmonoid.zero_mem' u_4,u_8^
AddSubmonoidClass.toAddCommMonoid u_1,u_4^ u_1,u_4^
AddSubmonoidClass.toZeroMemClass u_2 u_2
AddTorsor.nonempty u_1 u_1
AddUnits.instSub._proof_2 u_1
AddUnits.val u_1
AddZero.toAdd u_4
AddZero.toAdd u_5
AddZero.toAdd u_7
AddZero.toZero u_1,u_4^
AddZero.toZero u_5
AddZero.toZero u_7
AddZero.toZero v
AddZeroClass u_3
AddZeroClass u_4
AddZeroClass.toAddZero u_1,u_4^
Additive u_6
Additive u_7
Additive v
Additive.add u
Additive.add u_7
Additive.add u_8
Additive.add v
Additive.addAction._proof_1 u_2 u_1
Additive.addAction._proof_1 u_3 u_2
Additive.addCommGroup u_1
Additive.addCommMonoid u_6
Additive.addCommMonoid u_8
Additive.addZeroClass u_4
Additive.isLeftCancelAdd u_2
Additive.isLeftCancelAdd u_4
Additive.isRightCancelAdd u_1
Additive.isRightCancelAdd u_4
Additive.linearOrder u_1
Additive.neg u_2
Additive.partialOrder u_2
Additive.preorder u_5
Additive.subtractionCommMonoid u_8
Additive.vadd u_1 u_2
Additive.vadd u_2 u_3
AdicCompletion.transitionMap_map_one u_1
AdicCompletion.transitionMap_map_pow u_1
AdjoinRoot u_1
AdjoinRoot.instCommRing u_1
AdjoinRoot.lift_of u_2 u_1
AffineMap u_4 u_3 u_2 u_1 u_1
AffineMap.instFunLike u_4 u_3 u_2 u_1 u_1
AlgEquiv.applyMulSemiringAction._proof_3 0 0
AlgEquiv.fintype 0 u_1
AlgHom 0 u_2 u_2
AlgHom.algHomClass u u,u_1^ v
AlgHom.commutes u_1 u_3 u_3
AlgHom.funLike 0 u_2 u_2
AlgHom.funLike u u,u_1^ v
AlgHom.subsingleton u u v
AlgHom.toLinearMap._proof_1 u_1 u_1 0
AlgHom.toLinearMap._proof_1 u_2 u_2 0
AlgHom.toLinearMap._proof_2 u_3 u_2 u_1
AlgHom.toLinearMap._proof_2 u_3 u_4 u_1
AlgHomClass.toRingHomClass u,u_1^,v^ u u,u_1^ v
AlgHomClass.toRingHomClass u,v^ u u v
AlgHomClass.toRingHomClass u_1 u_2 u_1 u_1
AlgHomClass.toRingHomClass u_1,u_2^ u_3 u_2 u_1
AlgHomClass.toRingHomClass u_1,u_3^ u_1 u_1 u_3
AlgHomClass.toRingHomClass u_1,u_4^ u_5 u_4 u_1
AlgHomClass.toRingHomClass u_2,u_3^ u_1 u_2 u_3
AlgHomClass.toRingHomClass u_2,u_5^ u_5 u_5 u_2
Algebra u_1 u_2
Algebra u_2 u_1
Algebra.IsAlgebraic.isAlgebraic u_1 u_3
Algebra.IsAlgebraic.isAlgebraic u_2 u_3
Algebra.IsIntegral.isIntegral 0 u_1
Algebra.IsIntegral.of_finite u_1 u_2
Algebra.IsIntegral.of_finite u_3 u_4
Algebra.TensorProduct.lift._proof_10 u u u
Algebra.algebraMap u_1 u_2
Algebra.algebraMap_eq_smul_one u_1 u_2
Algebra.algebraMap_eq_smul_one u_3 u_1
Algebra.algebraMap_eq_smul_one u_3 u_2
Algebra.cast u_2 u_1
Algebra.cast u_3 u_1
Algebra.commute_algebraMap_left u w
Algebra.commute_algebraMap_left v u_1
Algebra.isIntegral_def u_1 u_2
Algebra.smul_def' u_3 u_2
Algebra.toSMul u_1 u_2
Algebra.toSMul u_3 u_4
Algebra.toSMul u_5 u_4
Algebra.to_smulCommClass u w
Algebra.to_smulCommClass u_1 u_2
AlgebraNormClass.map_smul_eq_mul u_2 u_1 u_2
AlgebraNormClass.map_smul_eq_mul v u v
AlgebraicClosure.instCommRing._proof_26 0
AlgebraicClosure.instGroupWithZero._proof_11 0
AlgebraicClosure.instGroupWithZero._proof_11 u
AlgebraicClosure.instGroupWithZero._proof_11 u_3
AlgebraicClosure.instIsAlgClosure 0
AlternatingMap.instFunLike u_1 u_2 u_3 u_4
AlternatingMap.map_swap u_1 u_2 u_6 u_7
AlternatingMap.map_update_update u_1 u_2 u_3 u_7
ArithmeticFunction.convolution_vonMangoldt_zeta
ArithmeticFunction.vonMangoldt_apply_one
ArithmeticFunction.zeta
Associated.eq_zero_iff u_2
Associated.of_eq 0
Associated.symm 0
Associated.trans u_2
Associates.associated_map_mk u_1
Associates.prod_top u_1
Associates.uniqueUnits u_1
Asymptotics.IsBigO.comp_tendsto u_2,u_3^ u_5 u_4 0
Asymptotics.IsBigOWith.bound u_1 u_3 u_4
Asymptotics.IsBigOWith.bound u_1 u_4 u_5
Asymptotics.IsBigOWith.congr_const u_1 0 0
Asymptotics.IsBigOWith.congr_const u_1 u_4 u_7
Asymptotics.IsBigOWith.of_bound u_1 u_2 u_3
Asymptotics.IsLittleO.forall_isBigOWith u_1 u_3 u_4
Asymptotics.IsLittleO.forall_isBigOWith u_1 u_4 u_5
Asymptotics.IsLittleO.norm_left u_2,u_3^ 0 u_3
BddAbove u_1
BddAbove.insert u_1
BddAbove.union u_1
BiheytingAlgebra.toCoheytingAlgebra u_1
BiheytingAlgebra.toHeytingAlgebra u_1
Bool.cond_false 0+
Bool.cond_true 0+
Bool.not_eq_eq_eq_not._simp_1
Bool.toNat_eq_one._simp_1
Bool.toNat_lt
Bool.true_eq_false
Bornology.induced._proof_1 u_1,u_2^ u_2
Bornology.isCobounded_biInter u_1 u_2
Bot.bot 0
Bot.bot v
Bot.bot w
BoundedOrder.toOrderBot u_2
CanonicallyOrderedAdd.mk u_1
CanonicallyOrderedAdd.toMulLeftMono 0
Cardinal u_1,u^
Cardinal v'
Cardinal v',v^
Cardinal w
Cardinal.addLeftMono u_1
Cardinal.addRightMono u
Cardinal.aleph0 u,v^
Cardinal.aleph0 u_1
Cardinal.aleph0 v,u^
Cardinal.aleph0.eq_1 u
Cardinal.aleph0_le_lift u v
Cardinal.aleph0_le_mk u_1
Cardinal.bddAbove_of_small v
Cardinal.bddAbove_of_small v'
Cardinal.commSemiring u_1
Cardinal.commSemiring._proof_10 u,u₁'^
Cardinal.instLE u,v^
Cardinal.instMul u_1
Cardinal.instNatCast u
Cardinal.instNatCast u_1
Cardinal.instOne u_2
Cardinal.liftInitialSeg._proof_1 u_1 u_2
Cardinal.lift_iSup v v' v'
Cardinal.lift_iSup v' v v
Cardinal.lift_inj u₀ u₀
Cardinal.lift_mk_eq' w w'
Cardinal.lift_mk_fin u
Cardinal.linearOrder u
Cardinal.linearOrder u,u_1^
Cardinal.linearOrder u,v^
Cardinal.linearOrder u_1
Cardinal.linearOrder u_2
Cardinal.linearOrder v
Cardinal.linearOrder w
Cardinal.lt_aleph0_iff_finite u
Cardinal.mk_lt_aleph0 u
Cardinal.mk_lt_aleph0 v
Cardinal.mk_punit 0
Cardinal.mk_range_eq_of_injective w v
Cardinal.orderBot._proof_1 u_2
Cardinal.partialOrder._proof_1 u
Cardinal.partialOrder._proof_2 v
Cardinal.partialOrder._proof_4 u_1
Cardinal.partialOrder._proof_4 u_2
Cardinal.toENat u,v^
Cardinal.toENatAux_eq_nat u_1
Cardinal.toENatAux_eq_zero u_1
Cardinal.toENatAux_zero u_1
Cardinal.toENat_eq_natCast u_1
Cardinal.toENat_eq_natCast._simp_1 u_3
Cardinal.toENat_eq_top u
Cardinal.toENat_eq_top u,v^
Cardinal.toNat u
Cardinal.toNat u,v^
Cardinal.toNat v',v^
Cardinal.toNat v,u^
Cardinal.toNat w,v^
Cardinal.toNat_eq_one v
Cardinal.zero_toNat v
CauSeq.Completion.Cauchy.divisionRing 0 0
CauSeq.addGroup._proof_5 u_1 u_2
CauSeq.const_equiv 0 0
CauSeq.equiv._proof_2 u_1 u_1
ChainClosure.isChain u_1
CharP.CharOne.subsingleton u_1
CharP.cast_eq_zero u_1
CharP.cast_eq_zero_iff 0
CharP.cast_eq_zero_iff u_2
CharP.intCast_eq_zero_iff 0
Classical.indefiniteDescription._proof_1 u_1
Classical.indefiniteDescription._proof_1 u_2+
Classical.indefiniteDescription._proof_1 u_3
Classical.indefiniteDescription._proof_1 u_4
Classical.not_forall u_1+
Classical.or_iff_not_imp_right
ClusterPt.of_le_nhds' u
CoheytingAlgebra.toGeneralizedCoheytingAlgebra u_1
CommCStarAlgebra.toNonUnitalCommCStarAlgebra 0
CommGroup u_1
CommMonoid u_6
CommMonoid u_8
CommMonoid.toMonoid u_5
CommMonoidWithZero.toCommMonoid u_1
CommRing u_6
CommRing.toCommMonoid u_1
CommRing.toCommMonoid u_2
CommRing.toCommSemiring u_4
CommSemiring u_1
CommSemiring u_3
CommSemiring.toCommMonoidWithZero u_2
CommSemiring.toCommMonoidWithZero u_3
CommSemiring.toNonUnitalCommSemiring 0
CommSemiring.toNonUnitalCommSemiring._proof_4 0
CommSemiring.toSemiring u_1+
Commute.all u
Commute.div_eq_div_iff_of_isUnit u
Commute.left_comm w
Commute.mul_mul_mul_comm u_1
Commute.mul_pow u_2
Commute.pow_left u_1
Commute.pow_left u_2
Commute.refl u_1
Commute.right_comm u_3
Commute.sub_left u_1
Commute.symm u_1
Commute.symm u_3
CompleteLattice.toBoundedOrder u_2
CompleteLinearOrder u_1
Complex.I_ne_zero
Complex.I_re
Complex.IsExactOn._proof_1 u_1
Complex.addCommGroup._proof_11
Complex.arg_neg_one
Complex.commRing._proof_9
Complex.conj_I
Complex.continuous_exp
Complex.hasStrictDerivAt_exp
Complex.instSub
Complex.isAbsoluteValueNorm
Complex.log_one
Complex.measurable_im
Complex.measurable_re
Complex.mk
Complex.normSq_mul
Complex.ofReal_eq_zero
Complex.ofReal_exp
Complex.ofReal_one
Complex.sin
Complex.sin_zero
Con.instCompleteLattice._proof_9 u_1
Con.instFunLikeForallProp._proof_1 u_1
ConditionallyCompleteLinearOrder.isCompact_Icc u_1
ConditionallyCompletePartialOrderSup.toSupSet 0
Continuous u_1 u_2
Continuous.comp 0 0 0
Continuous.comp_lowerSemicontinuous 0 0 0
Continuous.const_mul u_1 u_2
Continuous.const_smul 0 u_8 u_1
Continuous.continuousAt u_5 u_3
Continuous.continuousOn u_1 u_2
Continuous.fst' u u v
Continuous.fst' u_2 u_3 u_2,u_3^
Continuous.fun_add 0 0
Continuous.intervalIntegrable u_5
Continuous.le_induced u_1 u_1
Continuous.mul_const u_1 u_2
Continuous.prodMk_right 0 0
Continuous.snd' u u v
Continuous.snd' u_2 u_3 u_2,u_3^
Continuous.tendsto u_2,u_3^ u_3
Continuous.tendsto' u_1 u_1
Continuous.tendsto' u_2,u_4^ u_5
Continuous.tendsto' u_7 0
ContinuousAdd u_1
ContinuousAt.continuousWithinAt 0 0
ContinuousAt.tendsto u u_1
ContinuousConstSMul.continuous_const_smul u_2 u_1
ContinuousConstSMul.continuous_const_smul u_4 u_5
ContinuousConstVAdd.continuous_const_vadd u_4 u_5
ContinuousLinearEquiv.continuous u_4 u_5 u_1 u_6
ContinuousLinearEquiv.continuous u_5 u_4 u_6 u_2
ContinuousLinearMap 0 0 u_2 u_3
ContinuousLinearMap.add u_3 u_3 u_2 u_1
ContinuousLinearMap.map_add u_4 u_4 u_2 u_3
ContinuousLinearMap.map_smulₛₗ u_4 u_5 u_2 u_1
ContinuousLinearMap.zero._proof_1 v u
ContinuousMul u_1
ContinuousMul.to_continuousSMul 0
ContinuousOn.const_mul 0 0
ContinuousOn.const_mul u_1 u_2
ContinuousOn.domRestrict u_1 u_2
ContinuousOn.mul u_1 u_2
ContinuousOn.mul_const u_1 u_2
ContinuousOn.preimage_isClosed_of_isClosed 0 0
ContinuousSemilinearEquivClass.toSemilinearEquivClass u_3,u_5^ u_1 u_2 u_3 u_5
ContinuousSemilinearEquivClass.toSemilinearEquivClass u_3,u_5^ u_2 u_1 u_5 u_3
ContinuousSub.continuous_sub 0
ContinuousSub.measurableSub u_4
ContinuousWithinAt.congr_of_eventuallyEq u_1 u_2
ContinuousWithinAt.tendsto 0 0
ContravariantClass u_2 u_2
Convex.combo_eq_smul_sub_add u_1 u_2
Convex.combo_eq_smul_sub_add u_1 u_3
Convex.combo_self u_1 u_2
Countable.exists_injective_nat' u
CovBy u_1
CovariantClass u_2 u_2
DFinsupp.instAdd u_1 u_2
DFinsupp.instDFunLike._proof_3 u v
DFinsupp.single u_1 u_2
DFinsupp.single_apply u_2 u_1
DFunLike u+,v+^ u+,v+^ v+
DFunLike.coe 0+,u_2+^,u_1+^ u_1+ u_2+
DFunLike.coe 0+,u_2+^,u_1+^ u_2+ u_1+
DFunLike.coe 0+,u_2^ u_2 u_2
DFunLike.coe 0+,u_3+^,u_1+^ u_1+ u_3+
DFunLike.coe 0+,u_4^,u_5^ u_4 u_5
DFunLike.coe u++ u++ 0+
DFunLike.coe u+,v+^ v+ v+
DFunLike.coe uA+,uB+^ uA+ uA+,uB+^
DFunLike.coe uA+,uB+^ uB+ uA+,uB+^
DFunLike.coe u_1+,0+^ u_1+ u_1+
DFunLike.coe u_1+,u_2+^,u_3+^ u_1+,u_3+^ u_2+,u_3+^
DFunLike.coe u_1,u_2^+ u_1,u_2^+ 0+
DFunLike.coe u_1,u_2^,u_3^+ u_3+ u_1,u_2^+
DFunLike.coe u_1,v^+ v+ u_1+
DFunLike.coe u_2+,0+^ 0+ u_2+,0+^
DFunLike.coe u_2+,u_3+^,u_1+^ u_2+ u_3+,u_1+^
DFunLike.coe u_2+,u_3+^,u_4+^ u_3+ u_4+
DFunLike.coe u_2+,u_6+^ u_6+ u_2+
DFunLike.coe u_3+,u_4+^ u_3+ u_4+
DFunLike.coe u_3+,u_4+^ u_4+ u_3+
DFunLike.coe u_4+,u_1+^ u_4+ u_1+
DFunLike.coe u_4+,u_5+^ u_4+ u_5+
DFunLike.coe u_4+,u_6+^ u_4+ u_6+
DFunLike.coe u_5+ u_5+ u_5+
DFunLike.coe u_5+,u_2+^ u_2+ u_5+
DFunLike.coe u_7+,u_9+^ u_7+ u_9+
DFunLike.coe v',v^++ v',v^++ 0+
DFunLike.coe v,u^++ v,u^++ 0+
DFunLike.coe w+ w+ w+
DFunLike.coe w,v^++ w,v^++ 0+
DFunLike.coe.hcongr_6 u+,v+^ u+,v+^ v+
DFunLike.coe.hcongr_6 u_2+ u_3+ u_1+
DFunLike.coe.hcongr_6 u_5+,u_6+^ u_5+ u_6+
DFunLike.coe_fn_eq u_1+,u_2+^ u_1+ u_2+
DFunLike.coe_fn_eq u_2+,u_3+^ u_2+ u_3+
DFunLike.congr u_1+,u_3+^ u_1+ u_3+
DFunLike.congr_arg u+ u+ 0+
DFunLike.congr_arg u+,u_1+^ u+ u+,u_1+^
DFunLike.congr_arg u+,u_1+^ u_1+ u+
DFunLike.congr_arg u+,u_1+^,u_2+^ u+,u_1+^ u+,u_2+^
DFunLike.congr_arg u+,v+^ u+ v+
DFunLike.congr_arg u+,v+^ v+ u+
DFunLike.congr_arg u_1+ 0+ u_1+
DFunLike.congr_arg u_1+,u_3+^,u_4+^ u_1+,u_3+^ u_4+
DFunLike.congr_arg u_1+,u_3+^,u_6+^ u_6+ u_1+,u_3+^
DFunLike.congr_arg u_2+ u_2+ 0+
DFunLike.congr_arg u_2+ u_2+ u_2+
DFunLike.congr_arg u_2+,u_3+^,u_7+^ u_2+,u_3+^ u_7+
DFunLike.congr_arg u_5+ u_5+ u_5+
DFunLike.congr_arg w+ w+ 0+
DFunLike.congr_fun u'+,u_2+^ u'+ u_2+
DFunLike.congr_fun u+,v+^,w+^ u+,v+^ w+
DFunLike.congr_fun u_1+,u_2+^ u_1+,u_2+^ u_1+
DFunLike.congr_fun u_1+,u_2+^ u_1+,u_2+^ u_1+,u_2+^
DFunLike.congr_fun u_1+,u_2+^,u_3+^ u_1+,u_3+^ u_2+,u_3+^
DFunLike.congr_fun u_1+,u_2+^,u_3+^,u_4+^ u_2+ u_1+,u_2+^,u_3+^,u_4+^
DFunLike.congr_fun u_1+,u_2+^,u_3+^,u_4+^ u_2+,u_4+^ u_1+,u_2+^,u_3+^,u_4+^
DFunLike.congr_fun u_1+,u_2+^,u_3+^,u_4+^ u_3+ u_1+,u_2+^,u_3+^,u_4+^
DFunLike.congr_fun u_1+,u_3+^ u_1+ u_3+
DFunLike.congr_fun u_1+,u_5+^ u_1+ u_5+
DFunLike.congr_fun u_2+,u_4+^ u_2+ u_4+
DFunLike.congr_fun u_3+,u_5+^ u_5+ u_3+
DFunLike.congr_fun u_5+,u_7+^ u_5+ u_7+
DFunLike.congr_fun u_5+,u_7+^,u_8+^ u_7+,u_8+^ u_5+
DFunLike.congr_fun u_7+ u_7+ u_7+
DFunLike.congr_fun v+,w+^ v+ w+
DFunLike.congr_fun v₁+,v₂+^,w₁+^,w₂+^ w₁+ v₁+,v₂+^,w₁+^,w₂+^
DFunLike.congr_fun v₁+,v₂+^,w₁+^,w₂+^ w₂+ v₁+,v₂+^,w₁+^,w₂+^
DFunLike.ext'_iff u_1+,u_3+^ u_3+ u_1+
DFunLike.ext_iff u_1+,u_4+^ u_1+ u_4+
DFunLike.ext_iff u_11+,u_8+^ u_8+ u_11+
DFunLike.ext_iff u_2+,u_3+^ u_2+ u_3+
DFunLike.ext_iff u_4+,u_6+^ u_4+ u_6+
DFunLike.ext_iff v+,w+^ v+ w+
Decidable.not_and_iff_not_or_not'
Decidable.not_or_of_imp
DecidableEq u_3+
Dense.inter_open_nonempty 0
Dense.inter_open_nonempty u
DenselyNormedField.toNormedField u_2
DifferentiableAt.fun_mul u_1 u_2 u_4
DirectedOn.directed_val u_2
DirectedOn.directed_val u_3
Disjoint u
Disjoint.eq_bot u_1
Disjoint.le_bot u_1
Disjoint.notMem_of_mem_left 0
Disjoint.preimage u_3 u_1
Disjoint.sdiff_eq_right u_1
Disjoint.symm u
Dist u_3
Dist.dist u
Dist.dist u_1,u_4^
Distrib.left_distrib u_2
Distrib.right_distrib u_2
Distrib.toAdd u_2
Distrib.toMul u_2
Distrib.toMul v
DistribMulAction.toDistribSMul u_2 u_1,u_4^
DistribMulAction.toDistribSMul u_5 u_2
DistribMulAction.toMulAction 0 u_2
DistribMulAction.toMulAction u_1 u_7
DistribMulAction.toMulAction u_2 u_7
DistribMulActionSemiHomClass.toAddMonoidHomClass u_1,u_2^,u_3^ u_1 u_1 u_3 u_1,u_2^
DistribSMul.toSMulZeroClass u_2 u_1,u_4^
DivInvMonoid.toDiv u_2
DivInvMonoid.toInv u_4
DivInvOneMonoid.toDivInvMonoid u_1
DivisionCommMonoid u_8
DivisionRing.inv_zero 0
DivisionRing.inv_zero u_2
DivisionRing.toDivInvMonoid u_2
DivisionRing.toNontrivial 0
DivisionRing.toNontrivial u_2
DivisionSemiring.toGroupWithZero u_5
DivisionSemiring.to_moduleIsTorsionFree 0 u
DivisionSemiring.to_moduleIsTorsionFree u_1 u
DivisionSemiring.to_moduleIsTorsionFree u_2 u_2
DivisionSemiring.to_moduleIsTorsionFree u_3 u_3
DivisionSemiring.to_moduleIsTorsionFree u_3 u_4
DivisionSemiring.to_moduleIsTorsionFree u_6 u_7
Dvd.dvd u
Dvd.dvd u_1
Dvd.dvd v
EMetricSpace.instT0Space u_1
EMetricSpace.metrizableSpace u_2
ENNReal.Tendsto.mul_const 0
ENNReal.add_biSup' u_1
ENNReal.add_biSup' u_2
ENNReal.biSup_add' u_1
ENNReal.cancel_of_ne
ENNReal.coe_div_le
ENNReal.coe_inv._simp_1
ENNReal.coe_le_coe._simp_1
ENNReal.coe_tsum u_4
ENNReal.continuous_ofReal
ENNReal.div_pos
ENNReal.eq_sub_of_add_eq
ENNReal.essSup_indicator_eq_essSup_restrict u_1
ENNReal.essSup_piecewise u_1
ENNReal.half_pos
ENNReal.iSup_eq_zero._simp_1 u_1
ENNReal.iSup_zero u_1+
ENNReal.instAddCommMonoidWithOne._proof_3
ENNReal.instAddCommMonoidWithOne._proof_4
ENNReal.instAddCommMonoidWithOne._proof_5
ENNReal.instCommSemiring
ENNReal.instCommSemiring._proof_10
ENNReal.instCompleteLinearOrder
ENNReal.instLinearOrderedAddCommMonoidWithTop._proof_2
ENNReal.instMeasurableMul₂
ENNReal.instNontrivial
ENNReal.instSemilatticeSup
ENNReal.instT4Space
ENNReal.inv_mul_cancel
ENNReal.le_rpow_inv_iff
ENNReal.lt_add_right
ENNReal.measurableSpace
ENNReal.mul_eq_right
ENNReal.mul_iInf_of_ne u_1+
ENNReal.mul_inv_cancel
ENNReal.mul_inv_cancel_left
ENNReal.mul_rpow_of_nonneg
ENNReal.ofReal_add_le
ENNReal.ofReal_of_nonpos
ENNReal.ofReal_toReal_le
ENNReal.orderIsoIicOneBirational._proof_1
ENNReal.rpow_add
ENNReal.rpow_eq_top_iff_of_pos
ENNReal.rpow_ne_top_of_nonneg'
ENNReal.sum_le_tsum 0
ENNReal.toNNReal
ENNReal.toNNReal_coe
ENNReal.toNNReal_zero
ENNReal.toReal_mono
ENNReal.toReal_one
ENNReal.toReal_zero
ENNReal.top_mul
ENNReal.top_sub_coe
ENNReal.tsum_coe_eq u_1
ENat.instNatCast
ENat.natCast_inj
ENat.natCast_le_natCast._simp_1
ENat.natCast_toNat
ENat.toENNReal_top
ENat.top_pos
ENorm.enorm 0
ENorm.enorm u_3
ESeminormedAddMonoid.toAddMonoid u_4
EmbeddingLike.apply_eq_iff_eq u_3+,u_4+^ u_3+ u_4+
EmbeddingLike.apply_eq_iff_eq._simp_1 u_1 u_2 u_3
EmbeddingLike.map_eq_zero_iff u_1,u_2^,u_3^ u_3 u_1,u_2^
EmbeddingLike.map_eq_zero_iff u_3 u_3 u_3
Empty
Empty.instIsEmpty
Encodable.countable 0
Encodable.encode_injective u_4
Encodable.finPi 0
Eq u_1+,u_3+^
Eq u_1,u_2^,u_3^+
Eq u_2++
Eq u_3++
Eq u_3+,u_1+^
Eq u_7+
Eq u_9+
Eq v++
Eq.congr_left u_2+
Eq.congr_left u_3+
Eq.congr_left u_5+
Eq.congr_left y+
Eq.not_lt u_2
Eq.recOn u_2 u_1
Eq.recOn u_2 u_3
Eq.refl 0+,u_1^
Eq.refl u+,v+^
Eq.refl u,v^+,v+^+
Eq.refl u_1+,u_2+^,u_3+^
Eq.refl u_1,u_2^+
Eq.refl v+,u+^+
Eq.symm 0+,u_1+^
Eq.symm u++
Eq.symm u+,u_1+^
Eq.symm u+,v+^
Eq.symm u_1++
Eq.symm u_1+,u_4+^
Eq.symm u_1+,u_5+^
Eq.symm u_1+,u_7+^
Eq.symm u_1,u_2^,u_3^+
Eq.symm u_1,u_3^+,u_1,u_4^+^
Eq.symm u_1,u_4^+
Eq.symm u_10+
Eq.symm u_11+
Eq.symm u_13+
Eq.symm u_2
Eq.symm u_2+,u_1+^
Eq.symm u_2+,u_3+^
Eq.symm u_2,u_1~
Eq.symm u_3++
Eq.symm u_4
Eq.symm u_4+,u_1+^
Eq.symm u_4,u_1+^
Eq.symm u_6+,u_7+^
Eq.symm u_9+
Eq.symm v+,u+^
Eq.symm v+,w+^
Eq.to_iff
Eq.trans u_2+,u_1+^
Eq.trans u_2+,u_3+^
Eq.trans u_3+
Eq.trans_le u_1
Eq.trans_lt u_1
Equiv.Perm.sign_mul u
Equiv.Perm.sign_mul v
Equiv.Perm.sign_one u
Equiv.Perm.sign_one v
Equiv.Perm.sign_swap u_1
Equiv.Perm.sign_swap u_7
Equiv.Set.imageOfInjOn._proof_3 u_1 u_2
Equiv.Set.imageOfInjOn._proof_4 u_2 u_1
Equiv.Set.union'._proof_1 u_1
Equiv.Set.union'._proof_2 u_1
Equiv.Set.unionSumInter._proof_2 u_1
Equiv.apply_eq_iff_eq u+ 0+
Equiv.apply_symm_apply u_1 u_2
Equiv.apply_symm_apply u_1+ u_2+
Equiv.apply_symm_apply u_1+ u_4+
Equiv.apply_symm_apply u_2+ u_3+
Equiv.apply_symm_apply u_3 u_2
Equiv.apply_symm_apply u_4 u_1
Equiv.apply_symm_apply u_4 u_2
Equiv.bijective u_2+ u_2+
Equiv.bijective u_3+ u_4+
Equiv.equivOfIsEmpty._proof_2 u_1 u_2
Equiv.exists_congr_left u_1+ u_1+
Equiv.exists_congr_right u_2+ u_1+,u_2+^
Equiv.ext u_1 u_1
Equiv.ext u_1 u_2
Equiv.ext u_2 u_1
Equiv.iInf_congr u_1 u_4 u_5
Equiv.injective u_2 u_1
Equiv.instEquivLike 0+ 0+
Equiv.instEquivLike u_1+,u_3+^ u_2+,u_3+^
Equiv.instEquivLike u_2 u_2
Equiv.instEquivLike u_3+ u_4+
Equiv.instEquivLike u_4 u_5
Equiv.instEquivLike._proof_1 0+ 0+
Equiv.instEquivLike._proof_1 u_1,u_8~ u_4,u_8~
Equiv.instEquivLike._proof_1 u_2+,u_6+^ u_5+,u_6+^
Equiv.instEquivLike._proof_1 u_4,u_8~ u_1,u_8~
Equiv.left_inv uA₁+ uA₂+
Equiv.left_inv u_1+,u_2+^ u_1+,u_3+^
Equiv.left_inv u_1+,x+^ u_2+,x+^
Equiv.left_inv u_17+,u_20+^ u_18+,u_21+^
Equiv.left_inv u_2+ u_2+
Equiv.left_inv u_4+ u_4+
Equiv.left_inv u_4+ u_5+
Equiv.left_inv u_5+,u_7+^ u_5+,u_8+^
Equiv.left_inv v+,y+^ w+,z+^
Equiv.mk 0+ 0+
Equiv.piUnique._proof_1 u_1+ u_2+
Equiv.prodAssoc._proof_2 0 0 0
Equiv.prod_comp u_1 u_1 u_4
Equiv.right_inv uA₁+ uA₂+
Equiv.right_inv u_1+,u_2+^ u_1+,u_3+^
Equiv.right_inv u_1+,x+^ u_2+,x+^
Equiv.right_inv u_17+,u_20+^ u_18+,u_21+^
Equiv.right_inv u_2+ u_2+
Equiv.right_inv u_4+ u_4+
Equiv.right_inv u_4+ u_5+
Equiv.right_inv u_5+,u_7+^ u_5+,u_8+^
Equiv.right_inv v+,y+^ w+,z+^
Equiv.subLeft._proof_1 u_1
Equiv.subLeft._proof_1 u_6
Equiv.sum_comp 0 0 0
Equiv.sum_comp u_1 u_2 u_3
Equiv.swap u_2
Equiv.swap_apply_left u_1
Equiv.swap_apply_of_ne_of_ne u_1+
Equiv.swap_apply_right u_1+
Equiv.swap_mul_self_mul u
Equiv.swap_self u_1
Equiv.symm_apply_apply u_1 u_4
Equiv.symm_apply_apply u_1+ u_2+
Equiv.symm_apply_apply u_1+ u_4+
Equiv.symm_apply_apply u_2 u_3
Equiv.symm_apply_apply u_2 u_4
Equiv.trans u_1 u_2 u_1
EquivBEq.toReflBEq u_1
EquivLike.apply_eq_iff_eq u_4+ u_4+ u_4+
EquivLike.bijective u_3+ u_3+ u_3+
EquivLike.injective u+,v+^ u+,v+^ v+
EquivLike.injective u_1+,u_2+^,u_4+^ u_4+ u_1+,u_2+^
EquivLike.injective u_1+,u_3+^,u_4+^ u_1+,u_3+^ u_4+
EquivLike.injective u_2+,u_3+^ u_2+ u_3+
EquivLike.injective u_4+,u_5+^ u_4+ u_5+
EquivLike.surjective u_1+,u_2+^ u_1+,u_2+^ u_1+,u_2+^
EquivLike.surjective u_3+ u_3+ u_3+
EquivLike.surjective u_4+,u_5+^ u_4+ u_5+
EquivLike.toEmbeddingLike u_1+ u_1+ u_1+
EquivLike.toEmbeddingLike u_1+,u_2+^,u_3+^ u_3+ u_1+,u_2+^
EquivLike.toEmbeddingLike u_3+ u_3+ u_3+
EquivLike.toFunLike 0+,u_2+^,u_1+^ u_1+ u_2+
EquivLike.toFunLike 0+,u_2+^,u_1+^ u_2+ u_1+
EquivLike.toFunLike 0+,u_2^ u_2 u_2
EquivLike.toFunLike 0+,u_4^,u_5^ u_4 u_5
EquivLike.toFunLike u_1+,u_2+^,u_3+^ u_1+,u_3+^ u_2+,u_3+^
EquivLike.toFunLike u_3+,u_4+^ u_3+ u_4+
EuclideanDomain u_1
EuclideanDomain.toCommRing u_1
Even.pow_abs 0
Exists u_6+
Exists.casesOn 0
Exists.casesOn u_2
Exists.casesOn u_3+
Exists.choose_spec u_1+
Exists.intro 0+,u^
Exists.intro 0+,u_2^
Exists.nonempty 0+
False.casesOn 0
Field u_6
Field u_9
Field z
Field.isDomain 0
Field.toCommRing u_6
Field.toCommRing u_9
Field.toCommRing z
Field.toNontrivial u_2,u_3^
Field.toNontrivial u_3
Filter u
Filter u_1,u_2^,u_3^
Filter u_3
Filter.Eventually 0
Filter.Eventually.and u_5
Filter.Eventually.eq_1 u_4
Filter.Eventually.filter_mono u_2
Filter.Eventually.mono._gcongr_1 u_2
Filter.EventuallyEq u_1 u_4
Filter.EventuallyEq.add u v
Filter.EventuallyEq.hasFDerivWithinAt_iff u_1 u_2 u_3
Filter.EventuallyEq.symm u_1 u_2
Filter.Frequently.mem_closure u_5
Filter.Germ.coeAddHom._proof_1 u_1 u_2
Filter.Germ.coeAddHom._proof_2 u_1 u_2
Filter.Germ.instAddCommSemigroup._proof_1 u_1 u_2
Filter.Germ.instAddMonoid._proof_1 u_1 u_2
Filter.Germ.instAddMonoid._proof_2 u_1 u_2
Filter.Germ.instAddMonoid._proof_3 u_1 u_2
Filter.Germ.instAddMonoid._proof_4 u_1 u_2
Filter.Germ.instAddMonoid._proof_6 u_1 u_2
Filter.Germ.instAddMonoid._proof_7 u_1 u_2
Filter.Germ.instAddMonoid._proof_8 u_1 u_2
Filter.Germ.instAddMonoid._proof_9 u_1 u_2
Filter.Germ.instAddSemigroup._proof_1 u_1 u_2
Filter.Germ.instAddZeroClass._proof_1 u_1 u_2
Filter.Germ.instAddZeroClass._proof_2 u_1 u_2
Filter.HasAntitoneBasis.mem_iff u_1 0
Filter.HasBasis.eq_biInf 0 0+
Filter.HasBasis.eq_biInf u_1,u_2^ u_5
Filter.HasBasis.eventually_iff u_6 u_7+
Filter.HasBasis.isLittleOTVS_iff u_1 u_3 u_4 u_5 0+ 0+
Filter.HasBasis.liminf_eq_ite u_1 u_5 u_6
Filter.HasBasis.liminf_eq_sSup_iUnion_iInter u_1 u_4 u_5
Filter.HasBasis.liminf_eq_sSup_iUnion_iInter u_1 u_5 u_6
Filter.HasBasis.liminf_eq_sSup_univ_of_empty u_1 u_4 u_5
Filter.HasBasis.mem_iff' u u+
Filter.HasBasis.mem_iff' u_3 u_5+
Filter.HasBasis.mem_of_superset u_1 0+
Filter.HasBasis.mem_of_superset u_1 u_3
Filter.HasBasis.tendsto_right_iff u_1 u_11 0+
Filter.HasBasis.tendsto_right_iff u_1 u_2 u_4
Filter.HasBasis.tendsto_right_iff u_2 u_3 u_3+
Filter.HasBasis.to_hasBasis u_1 u_4 u_3
Filter.Ioi_mem_atTop u_2
Filter.IsBasis.hasBasis u_1 u_3
Filter.IsBounded u_1
Filter.IsCountablyGenerated u_1
Filter.NeBot 0
Filter.NeBot.mk u_3
Filter.NeBot.nonempty_of_mem u
Filter.NeBot.nonempty_of_mem u_1
Filter.OrderBot.atBot_eq u_6
Filter.Tendsto u_2 u_3
Filter.Tendsto u_3 u_4
Filter.Tendsto.add u_1 u_2
Filter.Tendsto.add_const u_1 u_2
Filter.Tendsto.const_add u_1 u_2
Filter.Tendsto.const_mul_atTop_of_neg 0 0
Filter.Tendsto.const_sub 0 u_1
Filter.Tendsto.eventually_ge_atTop u_3 u_2
Filter.Tendsto.eventually_le_const u w
Filter.Tendsto.eventually_lt_atBot u_3 u_4
Filter.Tendsto.eventually_lt_const u w
Filter.Tendsto.eventually_mem u_2 u_1
Filter.Tendsto.le_comap 0 0
Filter.Tendsto.mono_left 0 0
Filter.Tendsto.mono_left u_1 u_2
Filter.Tendsto.mono_right u_1 u_1
Filter.Tendsto.zero_smul_const u_1 u_2 u_3
Filter.atBot 0
Filter.atTop 0
Filter.atTop u_4
Filter.atTop_eq_pure_of_isTop u
Filter.atTop_neBot u_3
Filter.empty_mem_iff_bot u
Filter.eventuallyEq_of_mem u_1 u_2
Filter.eventually_all u 0
Filter.eventually_atTop._simp_2 u_3
Filter.eventually_bot u_1
Filter.exists_seq_comp_tendsto u_2 u_1
Filter.ext u_1,u_2^,u_3^
Filter.filter_eq u_1
Filter.filter_eq u_1,u_2^
Filter.giGenerate._proof_1 u_1
Filter.image_mem_map u_1 u_1
Filter.inf_principal_eq_bot u
Filter.instBot u_1
Filter.instTop u
Filter.inter_mem_inf u
Filter.isBounded_le_of_top u_1
Filter.isCobounded_le_of_bot u_1
Filter.lift'_lift'_assoc u u u
Filter.lift_assoc u_5 u_7 u_7,u_8^
Filter.limsInf u_1
Filter.lt_mem_sets_of_limsSup_lt u_1
Filter.map_neBot u_2 u_3
Filter.map_neBot v u
Filter.mem_iInf_of_mem u_1 0
Filter.mem_lift_sets u_1 u_3
Filter.mem_of_superset u
Filter.mem_of_superset._gcongr_1 u_2
Filter.preimage_mem_comap u_1 v
Filter.prod_mono_left u u_2
Filter.sets u_1
Filter.sets u_1,u_2^
Filter.singleton_mem_pure u
Filter.tendsto_add_atTop_nat
Filter.tendsto_atTop_add_const_right 0 0
Filter.tendsto_atTop_mono 0 0
Filter.tendsto_congr' u_1 u_2
Filter.tendsto_inf_left u,v^ v
Filter.tendsto_top u_5 u_2,u_3^
Filter.univ_mem u
Fin.addCases_left 0+
Fin.castPred_succAbove
Fin.castSucc
Fin.castSucc_lt_last
Fin.is_lt._simp_1
Fin.lastCases 0+
Fin.last_zero
Fin.le_coe_addNat
Fin.le_refl._simp_1
Fin.not_lt._simp_1
Fin.pred_succAbove
Fin.subNat._proof_1
Fin.succAbove
Fin.succAboveCases._proof_2
Fin.succAbove_ne
Fin.succAbove_ne._simp_1
Fin.succAbove_of_castSucc_lt
Fin.succAbove_of_lt_succ
Fin.succ_pos
Fin.sum_univ_castSucc u_2
Fin.sum_univ_four u_2
Fin.sum_univ_succ u_2
Fin.sum_univ_succAbove u_2
Fin.sum_univ_three u_2
Fin.sum_univ_two 0
Fin.sum_univ_two u_2
Fin.val_cast_of_lt
Fin.val_eq_zero_iff
Fin.val_injective
Fin.val_zero
Finite u_1+
Finite u_3+
Finite.instSum 0 0
Finite.of_fintype u_1
Finite.of_subsingleton u
Finite.to_countable 0+
Finite.to_countable u
FiniteMultiplicity.mul_iff u_1
FiniteMultiplicity.not_isUnit u_1
Finset u_6
Finset.Aesop.range_nonempty
Finset.HasAntidiagonal.mem_antidiagonal._simp_1 u_1
Finset.Icc_eq_cons_Ico 0
Finset.Ico 0
Finset.Ico_eq_cons_Ioo 0
Finset.Ico_self 0
Finset.Ioc_subset_Ioc_right 0
Finset.Nonempty u_1
Finset.Nonempty u_2
Finset.Nonempty.card_ne_zero u_1
Finset.Nonempty.ne_empty 0
Finset.add_sum_erase u_1 u_5
Finset.apply_sup'_eq_sup'_comp 0+ u_1 0+
Finset.apply_sup_eq_sup_comp u_2 u_1 u_3
Finset.apply_sup_eq_sup_comp_of_linearOrder 0 0 u_1
Finset.boundedOrder u_1
Finset.card_biUnion 0 u_1
Finset.card_cons u_1
Finset.card_eq_one u_2
Finset.card_filter 0
Finset.card_filter_le 0
Finset.card_image_of_injOn u_1 u_2
Finset.card_le_one u_1
Finset.card_pos u_1
Finset.card_sdiff_of_subset u_1
Finset.card_univ u_1
Finset.coe_image u_1 u_2
Finset.coe_subset._gcongr_2 v
Finset.coe_sup' u_2 u_3
Finset.cons_eq_insert u_1
Finset.decidableNonempty 0
Finset.disjoint_singleton_left._simp_1 u_1
Finset.dvd_prod_of_mem 0 0
Finset.empty_ne_singleton 0
Finset.eq_empty_of_forall_notMem u_1
Finset.eq_of_veq u_3
Finset.erase_subset u_1
Finset.expect_product u_1 u_2 u_4
Finset.ext_iff u_1
Finset.filter u_3
Finset.filter.congr_simp u_2
Finset.filter_eq' 0
Finset.filter_mem_eq_of_subset 0
Finset.filter_subset u_1
Finset.finite_toSet 0
Finset.forall_mem_cons u_1
Finset.gcd_cons u_1 u_2
Finset.inl_mem_disjSum._simp_1 u_1 u_2
Finset.inr_mem_disjSum._simp_1 u_1 u_2
Finset.insertNone._proof_1 u_3
Finset.insert_eq_of_mem 0
Finset.insert_erase 0
Finset.insert_erase u_1
Finset.instSetLike._proof_1 0
Finset.instSetLike._proof_1 u_1
Finset.instSetLike._proof_1 v
Finset.inter_insert_of_mem u_1
Finset.inter_insert_of_notMem u_1
Finset.isGreatest_max' u_2
Finset.le_sup u_1 u_1
Finset.le_sup u_2 u_3
Finset.le_sup' u_2 u_3
Finset.le_sup_of_le u_3 u_1
Finset.max_empty u_1
Finset.max_singleton u_1
Finset.measurable_sum u_2 u_3 u_4
Finset.mem_Icc._simp_1 u_1
Finset.mem_Ico._simp_1 u_1
Finset.mem_Iio._simp_1 u_1
Finset.mem_Ioc._simp_1 u_1
Finset.mem_attach u_1
Finset.mem_biUnion u_3 u_1
Finset.mem_compl._simp_1 u_1
Finset.mem_cons_self u_1
Finset.mem_filter 0
Finset.mem_filter u_3
Finset.mem_filter._simp_1 0
Finset.mem_image._simp_1 u_1 u_2
Finset.mem_image_of_mem u_1 u_2
Finset.mem_insert 0
Finset.mem_insert_of_mem u_3
Finset.mem_insert_of_mem uι
Finset.mem_insert_self u_2
Finset.mem_insert_self uι
Finset.mem_insert_self v
Finset.mem_inter_of_mem 0
Finset.mem_of_mem_erase u_1
Finset.mem_product._simp_1 u_1 u_2
Finset.mem_product._simp_1 u_2 u_2
Finset.mem_product._simp_1 u_4 u_4
Finset.mem_sdiff u_2
Finset.mem_sdiff._simp_1 0
Finset.mem_sigma._simp_1 u_1 u_2
Finset.mem_singleton_self u_1
Finset.mem_singleton_self u_3
Finset.mem_singleton_self u_4
Finset.mem_singleton_self u_7
Finset.mem_subtype._simp_1 u_1
Finset.mem_union u_1
Finset.mem_union._simp_1 u_3
Finset.mem_union_left u_1
Finset.mem_univ 0
Finset.mem_univ._simp_1 0
Finset.mk u_3
Finset.mk_mem_product u_1 u_2
Finset.mk_mem_product u_2 0
Finset.mul_prod_erase u_1 u_4
Finset.mul_sum 0 0
Finset.ne_of_mem_erase 0
Finset.ne_of_mem_erase u_1
Finset.nonempty_Iic u_1
Finset.nonempty_of_ne_empty 0
Finset.notMem_empty u_2
Finset.notMem_empty u_6
Finset.notMem_empty u_7
Finset.notMem_empty v
Finset.notMem_empty w
Finset.notMem_empty._simp_1 u_2
Finset.notMem_of_mem_powerset_of_notMem u_1
Finset.notMem_singleton u_3
Finset.not_nonempty_empty u_2
Finset.orderIsoOfFin._proof_2 u_1
Finset.orderIsoOfFin._proof_2 u_2
Finset.orderIsoOfFin._proof_3 u_1
Finset.powerset._proof_1 u_1
Finset.powersetCard._proof_1 u_1
Finset.prod 0 u_1
Finset.prod u_1 0
Finset.prod u_1,u_3^ 0
Finset.prod_congr 0 0
Finset.prod_congr u_2 u_1
Finset.prod_empty u_1 u_1
Finset.prod_eq_mul_prod_sdiff_singleton u_1 u_2
Finset.prod_eq_one 0 0
Finset.prod_eq_zero u_1 u_4
Finset.prod_erase u_1 u_4
Finset.prod_erase_mul u_1 u_4
Finset.prod_induction u_1 u_7
Finset.prod_insert 0 0
Finset.prod_insert u_1 0
Finset.prod_insert u_1 0+
Finset.prod_insert u_1 u_2
Finset.prod_insert u_1 u_5
Finset.prod_insertNone u_1 u_2
Finset.prod_inter_mul_prod_sdiff u_1 u_2
Finset.prod_le_one u_1 u_5
Finset.prod_list_map_count u_1 u_4
Finset.prod_multiset_map_count u_1 u_5
Finset.prod_ne_zero_iff 0 0
Finset.prod_of_isEmpty u_1 u_3
Finset.prod_piecewise u_1 u_2
Finset.set_biUnion_insert u_5 u_2
Finset.set_biUnion_insert u_8 u_1
Finset.set_biUnion_insert_update u_3 u_1
Finset.singleton_subset_iff._simp_1 0
Finset.singleton_subset_set_iff u_1
Finset.subset_insert v
Finset.subset_singleton_iff' 0
Finset.subset_union_left u_1
Finset.subset_union_right 0
Finset.subset_union_right u_1
Finset.sum 0 u_5
Finset.sum u 0
Finset.sum u_1 u_3
Finset.sum u_3 u_3,u_1^
Finset.sum u_3,u_1^ 0
Finset.sum u_4 u_1
Finset.sum_Ico_consecutive 0
Finset.sum_Ico_eq_sub u_1
Finset.sum_Ico_succ_top u_3
Finset.sum_add_distrib u_1 u_4
Finset.sum_add_sum_compl u_1 u_4
Finset.sum_apply_dite u_1 u_2 u_3
Finset.sum_apply_dite._proof_1 u_1
Finset.sum_apply_ite u_1 u_2 u_3
Finset.sum_attach u_1 u_4
Finset.sum_bij u_1 u_2 u_3
Finset.sum_bij' u_1 u_2 u_3
Finset.sum_coe_sort 0 u_1
Finset.sum_comm u_2 u_1,u_2^ u_2
Finset.sum_comm u_3 u_4 u_5
Finset.sum_comm' u_3 u_4 u_5
Finset.sum_congr 0 0+
Finset.sum_congr u_1 u_4
Finset.sum_cons u_1 u_4
Finset.sum_cons u_2 u_1
Finset.sum_const_zero 0 0
Finset.sum_const_zero u_1 u_3
Finset.sum_disjSum u_1 u_2 u_4
Finset.sum_disjUnion u_1 u_4
Finset.sum_disjiUnion u_1 u_2 u_4
Finset.sum_dite_eq u_1 u_2
Finset.sum_dite_eq' u_1 u_2
Finset.sum_empty 0 0
Finset.sum_empty u_1 u_3
Finset.sum_empty u_2 u_1
Finset.sum_eq_single u_1 u_4
Finset.sum_eq_single_of_mem u_1 u_4
Finset.sum_eq_zero u_1 u_4
Finset.sum_eq_zero_iff._simp_1 u_1 u_4
Finset.sum_eq_zero_iff_of_nonneg 0 0
Finset.sum_equiv u_1 u_2 u_3
Finset.sum_fiberwise u_1 u_2 u_4
Finset.sum_fiberwise_of_maps_to u_1 u_2 u_4
Finset.sum_filter 0 0
Finset.sum_filter u_1 u_4
Finset.sum_filter_add_sum_filter_not u_1 u_4
Finset.sum_finset_product u_3 u_4 u_5
Finset.sum_finset_product' u_3 u_4 u_5
Finset.sum_finset_product_right u_3 u_4 u_5
Finset.sum_finset_product_right' u_3 u_4 u_5
Finset.sum_fn 0 0+ u_1
Finset.sum_fn u_1 0 u_2
Finset.sum_fn u_1 0 u_3
Finset.sum_fn u_1 u_5 u_6
Finset.sum_fn u_1 u_7 u_8
Finset.sum_insert 0 0+
Finset.sum_insert u_1 u_4
Finset.sum_insert u_1 u_5
Finset.sum_insert u_3 0
Finset.sum_insert u_5 u_1
Finset.sum_insert v u
Finset.sum_ite u_1 u_2
Finset.sum_ite_eq u_1 u_2
Finset.sum_ite_eq' u_1 u_2
Finset.sum_ite_mem u_1 u_2
Finset.sum_le_card_nsmul u_1 u_5
Finset.sum_map u_1 u_2 u_3
Finset.sum_map_toList u_1 u_3
Finset.sum_nbij u_1 u_2 u_3
Finset.sum_nbij' u_1 u_2 u_3
Finset.sum_pair u_2 u_1
Finset.sum_product u_2 u_1 u_2
Finset.sum_product u_3 u_4 u_5
Finset.sum_product u_4 u_1 u_4
Finset.sum_product w w v
Finset.sum_range u_1
Finset.sum_range_reflect u_4
Finset.sum_range_zero u_1
Finset.sum_range_zero u_3
Finset.sum_sdiff u_1 u_4
Finset.sum_singleton u_1,u_5^ u_4
Finset.sum_singleton u_2 u_3
Finset.sum_subset_zero_on_sdiff u_1 u_4
Finset.sum_subtype u_1 u_4
Finset.sum_union u_1 u_4
Finset.sum_union u_2 u_1
Finset.sum_union_inter u_1 u_4
Finset.sup'._proof_1 u_1 u_2
Finset.sup'.congr_simp 0 0
Finset.sup'.congr_simp 0 u_4
Finset.sup'_congr u_2 u_3
Finset.sup'_cons u_2 u_3
Finset.sup'_eq_sup u_1 u_3
Finset.sup'_eq_sup u_1,u_4^ u_3
Finset.sup'_induction u_2 u_3
Finset.sup'_le u_2 u_3
Finset.sup'_le_iff u_2 u_3
Finset.sup'_union 0 0
Finset.sup_cons u_2 u_3
Finset.sup_empty u_2 u_3
Finset.sup_eq_bot_iff u_2 u_3
Finset.sup_eq_bot_of_isEmpty 0 u_3
Finset.sup_induction u_2 u_3
Finset.sup_insert u_2 u_3
Finset.sup_le 0 u_2
Finset.sup_le u_2 u_3
Finset.sup_le_iff u_2 u_3
Finset.sup_le_iff._simp_2 u_2 u_3
Finset.sup_le_iff._simp_2 u_7 u_5
Finset.sup_lt_iff 0 0
Finset.sup_lt_iff 0 u_11
Finset.tsum_subtype u_1 u_2
Finset.union_eq_right u_1
Finset.univ u_3,u_1^
Finset.univ_map_equiv_to_embedding u_2 u_1
Finset.univ_nonempty 0
Finset.univ_sum_single u_1 0
Finset.val 0
Finset.val_inj u_1
Finsupp.add_apply 0 0
Finsupp.coe_update u_1 u_2
Finsupp.erase_ne u_1 u_2
Finsupp.erase_same u_1 u_2
Finsupp.ext 0 u_1
Finsupp.ext_iff 0 u
Finsupp.instAdd._proof_1 u_2
Finsupp.instAddMonoid u 0
Finsupp.instAddMonoid u_1 0
Finsupp.instAddZeroClass u_1 u_3
Finsupp.instAddZeroClass u_7 u_11
Finsupp.instAddZeroClass w u
Finsupp.instZero u_7 u_3
Finsupp.mapRange.addMonoidHom._proof_1 u_1 u_3
Finsupp.mapRange.addMonoidHom._proof_1 u_1,u_3^ u_2
Finsupp.mem_support_iff u_2 u_3
Finsupp.mem_support_iff._simp_1 u_1 u_4
Finsupp.mem_supported_support u_1 u_2 u_2
Finsupp.mk.congr_simp u_2 u_1
Finsupp.notMem_support_iff u_1 u_2
Finsupp.notMem_support_iff u_2 u_1
Finsupp.single_eq_of_ne u_1 u_4
Finsupp.single_eq_same u_1 u_4
Finsupp.single_eq_same u_2 u_5
Finsupp.single_left_injective u_1 u_3
Finsupp.sum_add_index u_1 u_8 u_10
Finsupp.sum_add_index' 0 u u_1
Finsupp.sum_add_index' u_1 u_2 u_3
Finsupp.sum_add_index' u_1 u_8 u_10
Finsupp.sum_eq_single u_1 u_8 u_10
Finsupp.sum_fintype u_1 u_8 u_10
Finsupp.sum_of_support_subset u_1 u_8 u_10
Finsupp.sum_single_index u_1 u_8 u_10
Finsupp.sum_zero_index u_1 u_8 u_10
Finsupp.support_nonempty_iff u_1 0
Finsupp.support_single u_1 0
Finsupp.toFun u_1 u_5
Finsupp.unique_single_eq_iff._simp_1 u_1 u_4
Fintype u_4
Fintype u_5
Fintype u_9
Fintype.card u_2
Fintype.card u_2,u_1^
Fintype.card u_3,u_1^
Fintype.card_bool
Fintype.card_fun u_1 u_2
Fintype.card_ne_zero u_3
Fintype.decidableForallFintype._proof_1 0
Fintype.decidableForallFintype._proof_1 v
Fintype.expect_const u_3 0
Fintype.mem_piFinset._simp_1 u_1 0
Fintype.ofBijective._proof_2 u_4 u_3
Fintype.ofSubsingleton._proof_1 u_1
Fintype.prod_eq_mul_prod_subtype_ne u_1 u_4
Fintype.subtype._proof_2 u_1
Fintype.sum_bijective u_1 u_2 u_3
Fintype.sum_bool u_1
Fintype.sum_empty 0 u_1
Fintype.sum_equiv u_1 u_2 u_3
Fintype.sum_option 0 0
Fintype.sum_pow 0 0
Fintype.sum_sigma u_7 u_8 u_9
Fintype.sum_sum_type u_4 u_5 u_6
Fintype.sum_unique 0+ 0
Fintype.sum_unique u_4 u_7
Fintype.sum_unique v u_6
Fintype.truncEquivFin._proof_2 u_1
FirstCountableTopology u_2
FirstCountableTopology.nhds_generated_countable u_2
FractionRing.field._proof_1 u
FractionRing.instFaithfulSMul u v
FractionRing.isScalarTower_liftAlgebra u w
FractionalIdeal.instNontrivialNonZeroDivisors u_2 u_1
FractionalIdeal.mul_one_div_le_one u_3 u_4
FractionalIdeal.semifield._proof_9 u_1 u_2
FreeMonoid.instCancelMonoid._proof_1 u_1
FreeMonoid.instCancelMonoid._proof_2 u_1
FreeMonoid.lift._proof_1 u_1 u_2
FreeMonoid.lift._proof_2 u_1 u_2
FreeMonoid.lift._proof_4 u_1 u_2
FreeMonoid.prodAux_eq u_4
FunLike u_3+ u_2+ u_1+
FunLike.addMonoid._proof_1 u_1 u_2 u_3
FunLike.distribSMul._proof_1 u_1,u_2^,u_3^ u_2 u_1
FunLike.distribSMul._proof_1 u_10,u_8^ u_8 u_10
FunLike.distribSMul._proof_1 u_2,u_3^,u_4^ u_3 u_4
Function.Bijective u_1+ u_2+
Function.Bijective.injective u_4+ u_6+
Function.Embedding u_1+ u_2+
Function.Embedding.inj' u_1+ u_2+
Function.Embedding.inj' u_2+ u_1+
Function.Embedding.injective u_1+ u_3+
Function.Embedding.injective u_2+ u_3+
Function.Embedding.toFun u 0+
Function.Embedding.toFun u_1+ u_2+
Function.Embedding.toFun u_2+ u_1+
Function.HasFiniteMulSupport.eq_1 u_1 0
Function.Injective 0+ 0+
Function.Injective 0+ u_1+
Function.Injective u_1+ u_1+
Function.Injective v+ v+
Function.Injective.comp u_1+ u_1+,u_3+^ u_4+
Function.Injective.eq_iff 0+ u_1+
Function.Injective.eq_iff u_1 u_2,u_3~
Function.Injective.eq_iff u_1 u_4
Function.Injective.eq_iff u_1+ u_6+
Function.Injective.eq_iff u_1+,u_2+^ u_1+
Function.Injective.eq_iff u_2+ u_1+
Function.Injective.eq_iff u_4+ u_5+
Function.Injective.eq_iff u_5+ u_6+
Function.Injective.eq_iff' 0+ u_1+
Function.Injective.eq_iff' u+ u+
Function.Injective.eq_iff' u_1+ u_4+
Function.Injective.eq_iff' u_1+,u_2+^ u_1+,u_2+^
Function.Injective.eq_iff' u_2 u_1
Function.Injective.eq_iff' u_5+ u_5+
Function.Injective.extend_apply u_4 u_2+ u_1+
Function.Injective.extend_apply u_4+ 0+ u_1+
Function.Injective.extend_apply u_4+ u_2+ u_1+
Function.Injective.map_swap u+ v+
Function.Injective.ne 0+ 0+
Function.Injective.ne u_1+ u_1+
Function.Injective.ne_iff' 0+ 0+
Function.Injective.ne_iff' 0+ u_1+
Function.Injective.ne_iff' u_2+ u_1+
Function.Injective.of_comp u_2+ u_1+ u_1+
Function.Injective.semilatticeSup._proof_1 u_1 u_2
Function.Injective.semilatticeSup._proof_2 u_1 u_2
Function.Injective.semilatticeSup._proof_3 u_1 u_2
Function.Involutive.eq_iff u_1+
Function.IsPeriodicPt.minimalPeriod_dvd u_1
Function.LeftInverse.injective u_1+ u_1+
Function.RightInverse.leftInverse u_1 u_1
Function.Surjective u_1+ u_1+
Function.Surjective.exists u_3 u_4
Function.Surjective.iInf_comp u_1 u_4 u_5
Function.Surjective.iInf_comp u_1 u_4+ u_4
Function.Surjective.iInf_congr u_1 u_4 u_5
Function.Surjective.iUnion_comp u_1 0+ u_5
Function.Surjective.of_comp_left u_2+ u_1+ u_1+
Function.Surjective.range_eq u_1 u_1+
Function.apply_extend u_2+ 0+ u_1+ 0+
Function.comp u_1+ u_2+ u_3+
Function.comp_apply u_1+ u_3+ u_1+
Function.comp_def 0+ 0+ u_1+
Function.comp_def u_1+ 0+ 0+
Function.comp_def u_1+ u_2+ 0+
Function.comp_id u_7+ u_2+
Function.extend_comp u_1+ u_2+ u_3+
Function.extend_comp u_1+ u_3+ u_2+
Function.id_comp u_1+ u_5+
Function.injective_id u_1+
Function.invFun 0+ 0+
Function.iterate_succ u
Function.mem_support u_1 u_3
Function.minimalPeriod_pos_of_mem_periodicPts u_1
Function.mulSupport u_1 0
Function.notMem_mulSupport u_1 u_5
Function.notMem_support u_5 u_6
Function.onFun u_1+ u_1+ 0+
Function.smulCommClass u_1 u_4 u_3 u_5
Function.smulCommClass u_2 u_4 u_3 u_5
Function.support u_1 0
Function.support u_1 u_3
Function.support_comp_eq_preimage u_1 u_2 u_3
Function.support_comp_subset u_1 u_3 u_4
Function.support_eq_empty_iff u_1 u_3
Function.support_subset_iff u_1 u_3
Function.support_subset_iff' u_1 u_3
Function.support_zero u_1 u_3
Function.surjective_id u_1+
Function.update u_1+ 0+
Function.update_eq_self u_1+ u_2+
Function.update_of_ne u_2 u_1
Function.update_of_ne u_2 u_3
Function.update_of_ne u_2+ u_1+
Function.update_of_ne u_3+ u_1+
Function.update_self 0+ 0+
Function.update_self u_2 u_1
Function.update_self u_2 u_3
Function.update_self u_2+ u_1+
GaloisConnection.l_iSup u_1 u_2 0
GaloisConnection.l_iSup u_1 u_2 u_1+
GaloisConnection.le_iff_le u_1 u_3
GaloisConnection.le_iff_le u_2 u_3
GaloisConnection.u_iInf u_1 u_2 0
GaloisConnection.u_iInf u_1 u_2 u_1+
GeneralizedCoheytingAlgebra u_2
GeneralizedCoheytingAlgebra.toLattice u_1
GeneralizedCoheytingAlgebra.toSDiff u_1
GetElem.getElem.congr_simp u_1 0 u_1
Group.toCancelMonoid._proof_3 v
Group.toDivisionMonoid._proof_3 u_1
GroupWithZero.toDivInvMonoid u_2
GroupWithZero.toDivisionMonoid u_2
GroupWithZero.toDivisionMonoid u_4
GroupWithZero.toNontrivial u_2
HAdd.hAdd u_1,u_2^ u_1,u_2^ u_1,u_2^
HAdd.hAdd u_4 u_4 u_4
HAdd.hAdd u_7 u_7 u_7
HAppend.hAppend w w w
HEq u_1
HEq.refl u+,v++^
HEq.refl u_4+
HEq.rfl u_1
HEq.trans 0+
HMul.hMul u_2,v^ u_2,v^ u_2,v^
HMul.hMul u_4 u_4 u_4
HMul.hMul u_6 u_6 u_6
HMul.hMul u_9 u_9 u_9
HPow.hPow v 0 v
HSMul.hSMul u v v
HSMul.hSMul u_1 u_2 u_2
HSMul.hSMul u_1 u_6,u_7^ u_6,u_7^
HSMul.hSMul u_2 u_1 u_1
HSMul.hSMul u_2 u_1,u_4^ u_1,u_4^
HSMul.hSMul u_3 u_2 u_2
HSMul.hSMul u_3 u_4 u_4
HSMul.hSMul u_5 u_1 u_1
HSMul.hSMul u_5 u_2 u_2
HSMul.hSMul u_7 u_9 u_9
HSMul.hSMul v v v
HSMul.hSMul v w w
HSub.hSub u_7 u_7 u_7
HSub.hSub v v v
HasDerivAt.congr_deriv 0 u_1
HasDerivAt.congr_simp 0 u_1
HasDerivAt.deriv u u
HasDerivAt.hasDerivWithinAt 0 0
HasDerivAt.hasDerivWithinAt u u_2
HasFDerivAtFilter.isLittleOTVS u_1 u_2 u_3
HasFDerivAtFilter.of_isLittleO u_1 u_2 u_3
HasLineDerivWithinAt._proof_1 0 u_1
HasLineDerivWithinAt._proof_1 0 u_2
HasLineDerivWithinAt._proof_1 u_1 u_3
HasQuotient.Quotient u u
HasQuotient.Quotient u_2 u_2
HasStrictDerivAt.congr_simp 0 0
HasStrictDerivAt.congr_simp u u_1
HasStrictDerivAt.congr_simp u u_3
HasSum.tendsto_sum_nat 0
HeytingAlgebra.toOrderBot u_1
Homeomorph.continuous_invFun u_4 u_5
Homeomorph.continuous_toFun u_4 u_5
Ideal u
Ideal u_3
Ideal.IsIntegral.under_ne_bot 0 u_1
Ideal.IsMaximal u_4
Ideal.IsMaximal.eq_of_le u_1
Ideal.IsMaximal.out u
Ideal.IsPrime.mul_le u
Ideal.IsPrime.mul_mem_iff_mem_or_mem u
Ideal.IsPrime.ne_top u_1
Ideal.IsPrime.ne_top' u_1
Ideal.IsPrime.ne_top' u_2
Ideal.Quotient.commRing u
Ideal.Quotient.commRing u_2
Ideal.Quotient.commRing u_3
Ideal.Quotient.eq_zero_iff_dvd 0
Ideal.Quotient.field._proof_13 u_1
Ideal.Quotient.groupWithZero._proof_10 u_1
Ideal.Quotient.mk_singleton_self u_1
Ideal.absNorm_eq_one_iff u_1
Ideal.absNorm_ne_zero_iff u_3
Ideal.add_mem 0
Ideal.add_mem u_2
Ideal.dvd_span_singleton._simp_1 u_2
Ideal.eq_top_of_isUnit_mem u_1
Ideal.instHasQuotient u_2
Ideal.instHasQuotient_1 u
Ideal.instHasQuotient_1 u_3
Ideal.isCoprime_iff_sup_eq u
Ideal.mem_bot u_2
Ideal.mem_comap._simp_1 u v u_1
Ideal.mem_quotient_iff_mem_sup._simp_1 u
Ideal.mem_span_insert u
Ideal.mem_span_singleton_self u_1
Ideal.mul_mem_mul_rev 0
Ideal.piQuotEquiv._proof_5 u_2 u_1
Ideal.pow_mem_pow u_1
Ideal.quotientEquiv._proof_5 u_1 u_2
Ideal.quotientEquiv._proof_5 u_2 u_1
Ideal.quotientEquivAlg._proof_1 u_1 u_1 u_1
Ideal.quotientEquivAlgOfEq._proof_1 u_1 u_1
Ideal.quotientEquivAlgOfEq._proof_1 u_1 u_2
Ideal.relIsoOfSurjective._proof_1 u_2 u_1 u_3
Ideal.relIsoOfSurjective._proof_4 u_2 u_1 u_3
Ideal.span_singleton_eq_bot u_1
Ideal.span_singleton_le_iff_mem u_2
Ideal.sup_mul_eq_of_coprime_right u
Ideal.under_ne_bot u_1 u_2
Ideal.zero_mem u
IdemSemiring.toSemilatticeSup u
Iff.ne 0+ 0+
Iff.ne 0+ u+
Iff.ne 0+ w+
Iic_mem_nhds u
InfHom.instFunLike._proof_1 u_1 u_2
InfSet.sInf u_1
InfTopHom.instFunLike._proof_1 u_1 u_2
InnerProductSpace.Core.toCore u_1 u_2
InnerProductSpace.Core.toSeminormedAddCommGroup._proof_1 u_1 u_2
InnerProductSpace.Core.toSeminormedAddCommGroup._proof_3 u_1 u_2
InnerProductSpace.Core.toSeminormedAddCommGroup._proof_4 u_1 u_2
InnerProductSpace.gramSchmidt._proof_2 u_3
Int.ModEq.dvd
Int.add_le_add_left
Int.add_lt_add_right
Int.add_neg_eq_sub
Int.associated_natAbs
Int.cast u
Int.cast u_4
Int.cast_add u_4
Int.cast_add._simp_1 u
Int.cast_eq_zero 0
Int.cast_inj 0
Int.cast_inj._simp_1 0
Int.cast_inj._simp_1 u_1
Int.cast_ite 0
Int.cast_natCast 0
Int.cast_one 0
Int.cast_one u_4
Int.cast_sub 0
Int.cast_sub._simp_1 0
Int.cast_zero 0
Int.decEq._proof_5
Int.dvd_iff_dvd_of_dvd_add
Int.dvd_mul_of_dvd_left
Int.dvd_mul_right
Int.dvd_natCast
Int.dvd_neg
Int.dvd_neg._simp_1
Int.dvd_of_emod_eq_zero
Int.ediv_mul_cancel
Int.emod_nonneg
Int.eq_nat_or_neg
Int.eq_neg_of_eq_neg
Int.eq_of_mul_eq_mul_right
Int.eq_zero_of_abs_lt_dvd
Int.even_pow
Int.floor_nonneg 0
Int.gcd_dvd_natAbs_left
Int.gcd_dvd_natAbs_right
Int.infinite
Int.instAddMonoid
Int.instMax
Int.instMod
Int.isUnit_sq
Int.le_of_lt
Int.le_of_lt_add_one
Int.le_trans
Int.lt_of_mul_lt_mul_left
Int.lt_of_mul_lt_mul_right
Int.mul_comm
Int.mul_ediv_cancel'
Int.mul_ediv_mul_of_pos
Int.mul_eq_zero
Int.mul_le_mul_iff_of_pos_right
Int.mul_lt_mul_of_pos_right
Int.mul_neg_of_neg_of_pos
Int.mul_neg_of_pos_of_neg
Int.mul_nonneg
Int.mul_nonneg_of_nonpos_of_nonpos
Int.natAbs_lt_natAbs_of_nonneg_of_lt
Int.natAbs_one
Int.natAbs_pos
Int.natCast_ne_zero
Int.negSucc_not_nonneg
Int.neg_inj
Int.neg_le_neg_iff
Int.neg_le_zero_iff
Int.neg_lt_neg_iff
Int.neg_ofNat_le_ofNat
Int.nonpos_of_neg_nonneg
Int.not_le_of_gt
Int.odd_pow
Int.ofNat_dvd
Int.ofNat_dvd_left
Int.ofNat_inj
Int.ofNat_le._simp_1
Int.ofNat_lt._simp_1
Int.ofNat_toNat
Int.one_le_abs
Int.quotientZMultiplesNatEquivZMod._proof_1
Int.sign_eq_one_of_pos
Int.strongNormalizationMonoid._proof_6
Int.sub_eq_zero_of_eq
Int.sub_nonneg_of_le
Int.tdiv_zero
Int.toNat_eq_max
Int.toNat_of_nonneg
Int.zero_le_ofNat
Inter.inter u
IntermediateField.algebraMap_mem u_1 u_2
IntermediateField.botEquiv._proof_1 u_4
IntermediateField.botEquiv._proof_1 u_5
IntermediateField.botEquiv._proof_1 v
IntermediateField.botEquiv._proof_1 w
IntermediateField.instSMulWithZeroSubtypeMem._proof_3 w v
IntermediateField.mem_adjoin_pair_left 0 0
IntermediateField.mem_adjoin_pair_right 0 0
IntermediateField.subset_adjoin u_1 u_2
IntermediateField.toField u_1 u_2
IntervalIntegrable.def' 0
IntervalIntegrable.def' u_2
Inv u_2
InvImage 0+ 0+
InvOneClass.toOne u_1
InvolutiveNeg u_1
InvolutiveNeg u_2
Ioi_mem_nhds u_5
Ioo_mem_nhdsGT 0
Irreducible.associated_of_dvd u_1
Irreducible.not_isUnit u_1
Irreducible.prime u_2
IsAbsoluteValue.abv_mul' 0 0
IsAlgebraic.isIntegral u_1 u_2
IsBot u
IsBot.atBot_eq u_2
IsBot.isMin u_1
IsCancelAdd.toIsLeftCancelAdd u
IsCancelAdd.toIsLeftCancelAdd u_9
IsCancelAdd.toIsRightCancelAdd u_4
IsCancelAdd.toIsRightCancelAdd u_5
IsCancelAdd.toIsRightCancelAdd u_9
IsClosed.closure_eq u_1
IsClosed.closure_subset u
IsClosed.closure_subset u_2
IsClosed.measurableSet u_1
IsClosed.mk u_1
IsClosed.preimage u_2 u_1
IsCodirectedOrder u
IsCodirectedOrder u_3
IsCompact.compl_mem_cocompact u_2
IsCompact.disjoint_nhdsSet_left u_1
IsCompact.disjoint_nhdsSet_right u_4
IsCompact.isClosed u_2
IsCompact.measure_ne_top u_1
IsCompact.nhdsSet_prod_eq_biSup v u_2
IsCompact.prod_nhdsSet_eq_biSup v u
IsCompactElement u
IsCompl u_1
IsCompl.sum_add_sum u_1 u_4
IsCompl.sup_eq_top u_2
IsCoprime.of_mul_left_left 0
IsDedekindDomain u_2
IsDedekindDomain.HeightOneSpectrum u_2
IsDedekindDomain.HeightOneSpectrum.irreducible u_1
IsDedekindDomain.HeightOneSpectrum.isMaximal u_1
IsDedekindDomain.HeightOneSpectrum.valuation u_2 u_1
IsDedekindDomain.HeightOneSpectrum.valuation_of_algebraMap u_2 u_1
IsDedekindDomain.toIsDomain u_1
IsDedekindFiniteAddMonoid.add_eq_zero_symm u_1
IsDedekindFiniteAddMonoid.add_eq_zero_symm u_2
IsDirected u_1+
IsDomain.toIsCancelMulZero u
IsDomain.to_noZeroDivisors u_4
IsDomain.to_noZeroDivisors u_7
IsEmpty u_1+
IsEmpty u_9
IsEmpty.forall_iff 0+
IsFractionRing u_2 u_1
IsFractionRing.injective u_1 u_1
IsFractionRing.injective u_4 u_4
IsFractionRing.isUnit_map_of_injective u_6 u_5
IsFractionRing.to_map_eq_zero_iff u_3 u_4
IsFractionRing.to_map_ne_zero_of_mem_nonZeroDivisors u_3 u_4
IsGLB.iInf_eq u 0+
IsGLB.insert u_3
IsGLB.lowerBounds_eq u_1
IsGLB.mono u_1
IsGLB.sInf_eq u_1
IsGLB.union u_3
IsGLB.unique u_1
IsGalois.integral u_1 u_2
IsGreatest.csSup_eq u_1
IsGreatest.csSup_eq u_2
IsGreatest.directedOn u_1
IsGreatest.isLUB u_1
IsGreatest.mono u_1
IsGreatest.nonempty u_1
IsGreatest.unique u_1
IsIntegral.isAlgebraic u v
IsIntegral.of_finite u_1 u_2
IsIntegralClosure.equiv._proof_3 u_1 u_2 u_3 u_4
IsIntegralClosure.lift._proof_1 u_1 u_3 u_4
IsLUB.bddAbove u_1
IsLUB.sSup_eq u_2
IsLeast.csInf_mem u_1
IsLeftCancelAdd.addLeftStrictMono_of_addLeftMono 0
IsLeftCancelAdd.addLeftStrictMono_of_addLeftMono u_2
IsLeftCancelAdd.addLeftStrictMono_of_addLeftMono u_4
IsLeftCancelAdd.add_left_cancel u_2
IsLeftCancelMul u_2
IsLeftCancelMul u_4
IsLeftCancelMulZero.mul_left_cancel_of_ne_zero u_1
IsLocalRing.ResidueField.field._proof_5 0
IsLocalization'.toIsLocalizationMap u_1 u_2
IsLocalization.isInteger_smul u_1 u_2
IsLocalization.map_units u_1 u_1
IsLocalization.toLocalizationMap u_1 u_3
IsMax u_1
IsMax.Ioi_eq u_1
IsMax.not_lt u_1
IsMin.Iic_eq u_1
IsMin.Iio_eq u_1
IsNoetherian u_2 u_3
IsNoetherian.iff_fg u_2 u_3
IsNonarchimedean.apply_natCast_le_one u_1 u_3
IsOfFinOrder.mem_powers_iff_mem_zpowers u_1
IsOfFinOrder.of_pow 0
IsOfFinOrder.orderOf_pos u_1
IsOfFinOrder.powers_eq_zpowers u_1
IsOpen u_6
IsOpen.isClosed_compl u_3
IsOpen.measurableSet u_1
IsOpen.mem_nhds u
IsOpenMap.interior_preimage_subset_preimage_interior u_1 u_2
IsOpenMap.preimage_closure_eq_closure_preimage u_1 u_2
IsOrderedAddMonoid._proof_1 u_1
IsOrderedAddMonoid.add_le_add_right 0
IsOrderedCancelAddMonoid.toAddLeftReflectLE u
IsOrderedCancelAddMonoid.toAddLeftReflectLE u_2
IsOrderedCancelAddMonoid.toIsCancelAdd u
IsOrderedCancelAddMonoid.toIsCancelAdd u_1
IsOrderedCancelAddMonoid.toIsOrderedAddMonoid 0
IsOrderedCancelMonoid._proof_1._to_additive_1 u_1
IsOrderedModule.toPosSMulMono u_1 u_1
IsOrderedModule.toSMulPosMono 0 u_3
IsOrderedModule.toSMulPosMono u_1 u_1
IsOrderedMonoid._proof_1._to_additive_1 u_1
IsOrderedRing.toPosMulMono u_1
IsOrderedRing.toZeroLEOneClass u_2
IsRegular.mk u_1
IsRegular.smul_right_injective u_1 u_3
IsRightCancelAdd.add_right_cancel u_2
IsRightCancelMul u_1
IsRightCancelMul u_4
IsRightCancelMulZero.mul_right_cancel_of_ne_zero u_1
IsScalarTower.algebraMap_apply u_3 u_2 u_1
IsScalarTower.left 0 0
IsScalarTower.restrictScalars 0 u_1 u_2
IsScalarTower.restrictScalars 0 u_3 u_4
IsSemitopologicalRing.toIsTopologicalAddGroup u_8
IsStrictOrderedRing.toIsOrderedCancelAddMonoid 0
IsStrictOrderedRing.toNontrivial u_3
IsStrictOrderedRing.toPosMulStrictMono u_4
IsStrictOrderedRing.toZeroLEOneClass u_2
IsTop u_2
IsTopologicalAddGroup.ext u_6
IsTopologicalAddGroup.toContinuousAdd u_1
IsTopologicalAddGroup.toContinuousAdd u_3
IsTopologicalAddGroup.to_continuousSub u_4
IsTopologicalSemiring.toContinuousAdd 0
IsTopologicalSemiring.toContinuousMul 0
IsUltrametricDist.norm_natCast_le_one u_1
IsUniformEmbedding.injective u v
IsUniformInducing u u
IsUniformInducing u_1 u_2
IsUniformInducing u_3 u_2
IsUniformInducing.cauchy_map_iff u v
IsUniformInducing.comap_uniformity ua ub
IsUniformInducing.isDenseInducing uα vα
IsUniformInducing.isUniformEmbedding u_1 u_1
IsUniformInducing.uniformContinuous_iff u_1 u_1 u_2
IsUnit u_2
IsUnit.div_mul_cancel u
IsUnit.inv_mul_cancel_right u_2
IsUnit.mul_iff u_1
IsUnit.mul_inv_eq_iff_eq_mul u_1
IsUnit.mul_left_inj u
IsUnit.mul_right_dvd._simp_1 u_1
IsUnit.mul_right_inj u
IsUnit.of_mul_eq_one_right u_1
Isometry.norm_map_of_map_zero u_3 u_3
LDL.lowerInv._proof_2 u_2 u_1
LE u
LE.le u,v^+
LE.le u_2+
LE.le.disjoint_compl_right u_1
LE.le.eventuallySubset u_2
LE.le.ge_iff_eq 0
LE.le.ge_iff_eq' u
LE.le.ge_iff_eq' u_2
LE.le.lt_iff_ne u_1
LE.le.lt_iff_ne' u_2
LE.le.trans_eq u_1
LE.total u_2
LE.total u_3
LSeries.convolution 0
LT.lt.not_ge u_1
LT.lt.trans u_1
LT.lt.trans_le u_1
Lattice.toSemilatticeSup u
Lattice.toSemilatticeSup u_4
LawfulBEq.toReflBEq 0
Lean.Omega.Decidable.and_not_or_not_and_of_not_iff
Lean.Omega.Int.ofNat_sub_dichotomy
Left.neg_neg_iff._simp_1 u
Left.neg_nonpos_iff._simp_1 u_1
Left.neg_pos_iff._simp_1 u
Left.nonneg_neg_iff._simp_1 u
LinearEquiv u_2 u_2 u_2,u_1^ u_2,u_1^
LinearEquiv.instEquivLike 0 0 0 0
LinearEquiv.instEquivLike 0 0 u_1 u_1
LinearEquiv.instEquivLike u_1 u_1 u_3 u_1,u_2^
LinearEquiv.instEquivLike u_2 u_2 u_2,u_1^ u_2,u_1^
LinearEquiv.instEquivLike._proof_1 u_1 u_2 u_3 u_4
LinearEquiv.instEquivLike._proof_1 u_3 u_4 u_1 u_2
LinearEquiv.map_eq_zero_iff u_1 u_6 u_7 u_9
LinearEquiv.map_smulₛₗ u_8 u_4 u_5 u_2
LinearEquiv.ofTop._proof_3 u_1 u_1
LinearEquiv.ofTop._proof_3 u_2 u_1
LinearEquiv.ofTop._proof_3 u_2 u_2
LinearEquiv.ofTop._proof_3 u_3 u_3
LinearEquiv.ofTop._proof_3 u_4 u_1
LinearEquiv.ofTop._proof_3 u_5 u_1
LinearEquiv.ofTop._proof_3 v u
LinearEquiv.symm_symm u_7 u_7 u_1,u_5^,u_7^ u_1,u_5^,u_7^
LinearIsometry.norm_map u_3 u_4 u_2 u_1
LinearIsometry.norm_map u_6 u_3 u_5 u_2
LinearIsometryEquiv.instEquivLike 0 0 0 0
LinearMap uR uR uA uB,uA^
LinearMap uR uR uB uA,uB^
LinearMap u_1 u_2 u_4 u_6
LinearMap u_2 u_2 u_2 u_2
LinearMap.BilinForm.sum_right u v w
LinearMap.IsScalarTower.compatibleSMul u_1 0 u_5 0
LinearMap.IsScalarTower.compatibleSMul u_2 u_2 u_6 0
LinearMap.IsScalarTower.compatibleSMul' u_1 u u_1
LinearMap.IsScalarTower.compatibleSMul' v u u_1
LinearMap.applyₗ'._proof_3 u_4 u_2 u_1
LinearMap.comp._proof_2 u_1,u_2^ u_1,u_5^ u_6 u_6 u_8 u_9
LinearMap.comp._proof_3 u_1,u_2^ u_1,u_5^ u_6 u_6 u_8 u_9
LinearMap.comp.congr_simp u_1 u_1 u_1 u_1,u_3^ u_1,u_5^ u_1,u_4^
LinearMap.congr_fun u_3 u_3 u_1 u_2
LinearMap.continuous_on_pi u_1 0 u_1
LinearMap.continuous_on_pi u_2 u_1 u_3
LinearMap.definition._proof_3._@.Mathlib.LinearAlgebra.Determinant.3313153336._hygCtx._hyg.2 u_3 \
u_1 u_2
LinearMap.det_zero'' u_1 u_2
LinearMap.eqLocus._proof_2 u_1 u_2 u_3 u_4
LinearMap.eqLocus._proof_2 u_1,u_2^ u_3 u_4 u_5
LinearMap.flip uR uR uR uR uA uB uA,uB^
LinearMap.instFunLike uR uR uA uA,uB^
LinearMap.instFunLike uR uR uB uA,uB^
LinearMap.instFunLike u_1 u_2 u_4 u_6
LinearMap.instFunLike u_2 u_2 u_2 u_2
LinearMap.instFunLike u_5 u_5 u_3 u_1,u_2^,u_3^,u_4^
LinearMap.instFunLike._proof_1 u_9 u_7 u_1 u_6
LinearMap.instSMul u_5 u_5 u_5 u_2 u_2
LinearMap.ker_eq_bot_of_injective 0 0 0 u_1
LinearMap.ker_eq_bot_of_injective u_2 u_2 u_2,u_3^ u_2
LinearMap.llcomp._proof_2 u_5 u_1 u_3 u_4
LinearMap.llcomp._proof_2 u_6 u_5 u_3 u_1
LinearMap.lsmul._proof_1 0 0
LinearMap.lsmul._proof_1 u 0
LinearMap.lsmul._proof_1 u_4 0
LinearMap.map_add u_3 u_4 u_1 u_2
LinearMap.map_add u_3 u_4 u_2 u_1
LinearMap.map_add u_6 u_4 u_5 u_1,u_2^
LinearMap.map_add u_6 u_7 u_5 u_1,u_2^
LinearMap.map_le_range u_1 u_3 u_2 u_4
LinearMap.map_smul 0 u_1 u_2
LinearMap.map_smul 0 u_2 0
LinearMap.map_smul 0 u_2 u_1
LinearMap.map_smul 0 u_3 u_4
LinearMap.map_smul u u,x^ w
LinearMap.map_smul u_1 u_2 u_3,u_4^
LinearMap.map_smul u_3 u_2 u_1
LinearMap.map_smul u_3 u_2 u_1,u_2^
LinearMap.map_smul u_3 u_2 u_6
LinearMap.map_smul u_4 u_3 u_1
LinearMap.map_smul u_4 u_5 u_3
LinearMap.map_smul u_5 u_2 u_1,u_3^
LinearMap.map_smul u_5 u_4 u_1
LinearMap.map_smul u_5 u_6 u_2,u_4^
LinearMap.map_smul w v,w^ v,w^
LinearMap.map_smul_of_tower u_1 0 u_5 0
LinearMap.map_smul_of_tower u_2 u_2 u_6 0
LinearMap.map_smulₛₗ u_4 u_2 u_3 u_1
LinearMap.map_smulₛₗ u_4 u_5 u_2 u_1
LinearMap.map_smulₛₗ u_6 u_7 u_5 u_1,u_2^
LinearMap.map_sum₂ u_1 u_1 u_2 u_2 u_3 u_5 u_7 u_10
LinearMap.map_zero u_1 u_1 u_1 u_1
LinearMap.map_zero u_4 u_5 u_3 u_1
LinearMap.module u_3 u_4 u_6 u_2 u_1
LinearMap.range u_1 u_1 u_1,u_2^ u_3
LinearMap.range_codRestrict u_2 u_1 u_6 u_5
LinearMap.range_eq_top u_1 u_1 u_1,u_2^ u_3
LinearMap.restrictScalars._proof_1 u_1 u_2 0
LinearMap.restrictScalars._proof_1 u_1,u_2^ u_1,u_2^ 0
LinearMap.restrictScalars._proof_1 u_2,u_4^ u_6 u_5
LinearMap.restrictScalars._proof_1 u_3 u_5 u_4
LinearMap.ringLmapEquivSelf._proof_2 u_2 u_1
LinearMap.toAddMonoidHom uR uR uA uA,uB^
LinearMap.toAddMonoidHom uR uR uB uA,uB^
LinearMap.toDistribMulActionHom._proof_1 0 u_2 0 0
LinearMap.toDistribMulActionHom._proof_1 u_1 u_1,u_2^ u_1 u_1
LinearMap.toMatrixAlgEquiv'._proof_1 0 0
LinearMap.toMatrixAlgEquiv'._proof_1 u_1 u_2
LinearOrder.lift'._proof_1 u_1 u_1
LinearOrder.lift'._proof_2 u_1 u_1
LinearOrderedAddCommMonoidWithTop.toIsOrderedAddMonoid 0
LinearOrderedCommMonoidWithZero.toCommMonoidWithZero 0
LinearOrderedCommMonoidWithZero.toIsMulTorsionFree 0
LipschitzWith.lipschitzOnWith u_2 u_3
LipschitzWith.memLp_comp_iff_of_antilipschitz u_1 u_2 u_3
List u_8
List.Forall₂ u_3 u_3
List.Forall₂.sum_le_sum u_3
List.MergeSort.Internal.splitInTwo_snd._proof_2 u_1
List.Nodup u_1
List.Nodup u_2
List.Nodup.injective_get 0
List.Nodup.injective_get u
List.Nodup.map u u
List.Nodup.notMem u_1
List.Nodup.of_cons u
List.Pairwise.cons u
List.Perm u_1
List.Perm u_4
List.Perm.cons u_1
List.Perm.cons_inv u_1
List.Perm.count_eq 0
List.Perm.count_eq u_1
List.Perm.eq_nil u_1
List.Perm.filterMap u_1 u_1
List.Perm.insert u_1
List.Perm.length_eq u_1
List.Perm.nil_eq u_1
List.Perm.nodup_iff u
List.Perm.of_eq u
List.Perm.subperm_left 0
List.Perm.subperm_right u_1
List.Perm.sum_eq u_4
List.Sublist.append_right u
List.Sublist.cons u_1
List.Sublist.cons_cons u_2
List.Sublist.filterMap u_1 u_1
List.Sublist.length_le u_1
List.Sublist.refl u_2
List.Sublist.subperm u_1
List.TProd.elim_of_ne u_4 u_6
List.TProd.mk_elim u v
List.append_cancel_left_eq 0
List.append_cancel_left_eq u_1
List.append_eq_nil_iff._simp_1 u
List.append_inj u_1
List.append_left_inj u_2
List.append_right_inj u_1
List.bagInter_nil u_1
List.contains_eq_mem u_1
List.countP_go_eq_add u_1
List.count_cons_of_ne u_2
List.elem_eq_true_of_mem u_1
List.eq_nil_of_length_eq_zero u_2
List.eraseP_cons_of_pos u_1
List.erase_comm u_1
List.filter u_1
List.filter_sublist u_1
List.forall_mem_cons u_2
List.get u_1
List.getElem?_eq_getElem u_2
List.getElem_drop' u_1
List.getElem_eraseIdx._proof_5 u_1
List.getElem_set_ne._proof_1 u_1
List.idxOf u_1
List.instMembership u_3
List.map_singleton u_1 u_2
List.mem_cons u_1
List.mem_cons_of_mem 0
List.mem_cons_self u
List.mem_cons_self u_2
List.mem_map._simp_1 u_1 u_2
List.mem_map_of_mem u u
List.mem_of_getElem u_1
List.mem_of_getElem? 0
List.mem_of_ne_of_mem u_1
List.mem_singleton_self 0
List.nil_append u_1
List.nodup_iff_count_of_mem u
List.nodup_singleton u_1
List.not_mem_nil u_2
List.pairwise_append_comm u_1
List.pairwise_middle u_1
List.pairwise_singleton u_1
List.perm_comm 0
List.perm_middle u
List.perm_replicate 0
List.prod_eq_foldl u_1
List.prod_eq_zero_iff 0
List.reverse u_1
List.reverse_involutive u_1
List.sublist_nil u
List.sublist_of_cons_sublist u_1
List.subperm_cons u_1
List.sum_append u_1
List.sum_hom₂ u_1 u_8 u_8 u_8
List.sum_hom₂ u_2 u_5 u_6 u_7
List.sum_le_length_nsmul u_3
List.sum_le_sum u_1 u_3
List.sum_neg u_8
List.sum_replicate u_2
List.sum_toFinset 0 0
List.sum_toFinset u_1 u_5
List.tfae_singleton
Localization.isLocalization u_1
LocallyFiniteOrder.toLocallyFiniteOrderBot._proof_1 u_1
LocallyFiniteOrder.toLocallyFiniteOrderBot._proof_2 u_1
MapClusterPt u_2 u_1
Matrix 0 0 u_1
Matrix.det u_1 u_2
Matrix.det u_9 0
Matrix.det v 0
Matrix.det v u_2
Matrix.det.congr_simp u_1 u_10,u_11^
Matrix.det.congr_simp u_1 u_2
Matrix.det.congr_simp u_1 u_2,u_3^
Matrix.det.congr_simp u_1 u_4
Matrix.det.congr_simp u_4 u_2
Matrix.det.congr_simp u_4 u_3
Matrix.det.congr_simp u_5 u_7
Matrix.det.congr_simp v 0
Matrix.det.congr_simp w v
Matrix.detInvertibleOfLeftInverse._proof_1 u_2 u
Matrix.det_succ_row w
Matrix.det_updateRow_eq_zero v u_2
Matrix.diagonal.congr_simp u_1 u_2
Matrix.diagonal_apply_eq u_3 u_2
Matrix.diagonal_apply_ne v u_2
Matrix.diagonal_apply_ne' v u_3
Matrix.empty_eq 0
Matrix.instHMulOfFintypeOfMulOfAddCommMonoid 0 0 0 0
Matrix.instIsRightCancelAdd 0 0 0
Matrix.invertibleOfDetInvertible._proof_2 u' v
Matrix.isUnit_det_of_right_inverse u_1 u_2
Matrix.map 0 0 0 0
Matrix.module 0 0 0 0
Matrix.mulVec 0 u_1 u_1
Matrix.mulVec u_1 u_4 u_5
Matrix.mulVecLin._proof_1 0 0
Matrix.mulVecLin._proof_1 u_1 0
Matrix.mulVecLin._proof_1 u_4 u_1
Matrix.mulVecLin._proof_1 u_5 u_7
Matrix.mul_apply u_1 0 0 0
Matrix.mul_apply u_1 u_10,u_11^ u_10,u_11^ u_10,u_11^
Matrix.one 0 0
Matrix.one_apply u_1 u_10
Matrix.one_apply u_1 u_11
Matrix.one_apply u_1 u_2
Matrix.one_apply_ne u_1 0
Matrix.smul 0 0 0 0
Matrix.smulCommClass u_7 u_11,u_9^ u_10,u_12^ u_2 u_1
Matrix.submatrix 0 0 0 0 0
Matrix.submatrix v 0 0 0 0
Matrix.toLin'OfInv._proof_2 u_1 u_2 u_3
Matrix.transpose_transpose w v v
Matrix.updateCol 0 u_1 u_1
Matrix.updateCol u_1 u_2 u_2
Matrix.updateRow v 0 0
Matrix.vecMul_transpose u_1 u_4 u_5
Max.max u
Measurable u_6,u_7^ u_7
Measurable.aemeasurable u_2 u_1,u_2^
Measurable.fst u_1,u_2^ u_1 u_2
Measurable.fun_comp u_1 0 0
Measurable.fun_comp u_6 u_6 u_7
Measurable.norm u_4 u_2
Measurable.of_eval u_1 0 u_1
Measurable.prod u_1 u_1 0
Measurable.prod u_1,u_2^ u_1 u_2
Measurable.prod u_2 u_3 u_4
Measurable.setOf 0
Measurable.snd u_1,u_2^ u_1 u_2
Measurable.sub_const u_4 u_2
MeasurableAdd.measurable_add_const u_2
MeasurableAdd.measurable_const_add u_2
MeasurableAdd₂.measurable_add u_1
MeasurableEmbedding.ae_map_iff 0 0
MeasurableEmbedding.aestronglyMeasurable_map_iff u_9 u_8 u_1
MeasurableEmbedding.eLpNorm_map_measure u_1 u_8 u_9
MeasurableEmbedding.integral_map 0 0 0
MeasurableEmbedding.lintegral_map u_1 u_9
MeasurableEmbedding.measurable 0 0
MeasurableEmbedding.setIntegral_map 0 0 0
MeasurableMul.measurable_const_mul u_2
MeasurableMul.measurable_mul_const u_2
MeasurablePow.measurable_pow 0 0
MeasurableSet u_1
MeasurableSet.nullMeasurableSet u_1
MeasurableSet.of_compl u_5
MeasurableSet.prod u_3 u_4
MeasurableSpace u_5
MeasurableSpace.DynkinSystem.Has u_1
MeasurableSpace.giGenerateFrom._proof_1 u_1
MeasurableSpace.instPartialOrder._proof_1 u_6
MeasurableSpace.measurableSet_generateFrom u_3,u_4^
MeasurableVAdd.toMeasurableConstVAdd u_1 u_1
MeasureTheory.AEEqFun.aestronglyMeasurable u_1 u_6
MeasureTheory.AEEqFun.cast u_1 0
MeasureTheory.AEEqFun.cast u_1 u_4
MeasureTheory.AEEqFun.instAddCommMonoid u_1 u_4
MeasureTheory.AEStronglyMeasurable.add u_1 u_2
MeasureTheory.AEStronglyMeasurable.stronglyMeasurable_mk u_1 u_2
MeasureTheory.Content.le_innerContent u_1
MeasureTheory.Content.mono w
MeasureTheory.Ico_ae_eq_Ioc u_1
MeasureTheory.Integrable.aestronglyMeasurable 0 0
MeasureTheory.Integrable.aestronglyMeasurable u_1 u_2
MeasureTheory.Integrable.smul_measure u_2 u_1
MeasureTheory.Integrable.toL1._proof_1 u_1 u_4
MeasureTheory.IntegrableOn 0 u_1
MeasureTheory.IntegrableOn.intervalIntegrable u_5
MeasureTheory.IntegrableOn.mono_set 0 0
MeasureTheory.IntegrableOn.mono_set u_1 u_3
MeasureTheory.IntegrableOn.mono_set u_1 u_6
MeasureTheory.IsFiniteMeasure.toSigmaFinite u_3
MeasureTheory.L1.integralCLM'._proof_3 u_1
MeasureTheory.L1.setToL1'._proof_5 u_2
MeasureTheory.L1.setToL1'._proof_5 u_5
MeasureTheory.Lp.coeFn_smul u_1 u_2 u_4
MeasureTheory.Lp.ext u_1 u_4
MeasureTheory.Lp.instNormedAddCommGroup u_1 u_4
MeasureTheory.Lp.simpleFunc.toSimpleFunc_toLp u_1 u_2
MeasureTheory.Lp.toLp_coeFn u_1 u_4
MeasureTheory.Measure 0
MeasureTheory.Measure.AbsolutelyContinuous.ae_le u_1
MeasureTheory.Measure.FiniteSpanningSetsIn.spanning u_2
MeasureTheory.Measure.IsAddHaarMeasure.toIsFiniteMeasureOnCompacts 0
MeasureTheory.Measure.Regular.of_sigmaCompactSpace_of_isLocallyFiniteMeasure 0
MeasureTheory.Measure.Regular.toOuterRegular 0
MeasureTheory.Measure.WeaklyRegular.of_pseudoMetrizableSpace_of_isFiniteMeasure u_3
MeasureTheory.Measure.ae_ennreal_smul_measure_eq u_1
MeasureTheory.Measure.apply_eq_zero_of_isEmpty u_1
MeasureTheory.Measure.cofinite._proof_2 u_3
MeasureTheory.Measure.cofinite._proof_2 w
MeasureTheory.Measure.cofinite._proof_3 u_1
MeasureTheory.Measure.haar.addCHaar_sup_eq u_1
MeasureTheory.Measure.haar.is_left_invariant_addIndex u_1
MeasureTheory.Measure.instDistribMulActionOfIsScalarTowerENNReal u_1 0
MeasureTheory.Measure.instFunLike 0
MeasureTheory.Measure.instFunLike u_2
MeasureTheory.Measure.instFunLike u_3
MeasureTheory.Measure.instIsScalarTowerOfENNReal u_1 u_5 0
MeasureTheory.Measure.instOuterMeasureClass 0
MeasureTheory.Measure.le_add_right u_1
MeasureTheory.Measure.map_apply u_1,u_2^ u_1,u_2^
MeasureTheory.Measure.map_apply u_2 u_1,u_2^
MeasureTheory.Measure.map_apply_of_aemeasurable u_2 u_3
MeasureTheory.Measure.measure_mono_left u_1
MeasureTheory.Measure.nonpos_iff_eq_zero' u_1
MeasureTheory.Measure.pi_of_empty u_4 u_5
MeasureTheory.Measure.quasiMeasurePreserving_snd u_1 u_2
MeasureTheory.Measure.real 0
MeasureTheory.Measure.restrict_apply' u_1
MeasureTheory.Measure.restrict_apply_eq_zero' u_1
MeasureTheory.Measure.restrict_apply_eq_zero' u_2
MeasureTheory.Measure.restrict_apply₀' u_2
MeasureTheory.Measure.restrict_congr_set u_2
MeasureTheory.Measure.restrict_eq_self u_2
MeasureTheory.Measure.restrict_mono' u_2
MeasureTheory.Measure.sum_apply u_1 u_2,u_3^
MeasureTheory.Measure.sum_apply u_1 u_3
MeasureTheory.Measure.sum_apply u_2 u_5
MeasureTheory.Measure.sum_apply_of_countable u_2 u_4
MeasureTheory.Measure.sum_apply_of_countable u_2 u_5
MeasureTheory.Measure.toOuterMeasure u_1
MeasureTheory.MeasurePreserving.integral_comp u_2 u_3 u_2
MeasureTheory.MeasurePreserving.lintegral_comp 0 0
MeasureTheory.MemLp.coeFn_toLp u_1 u_4
MeasureTheory.MemLp.eLpNorm_lt_top u_2 0
MeasureTheory.MemLp.eq_1 u_1 u_2
MeasureTheory.MemLp.norm u_2 u_4
MeasureTheory.MemLp.toLp._proof_1 u_6 u_7
MeasureTheory.MemLp.toLp._proof_1 u_6 u_8
MeasureTheory.OuterMeasure.instFunLikeSetENNReal._proof_1 u_1
MeasureTheory.OuterMeasure.instOuterMeasureClass u_1
MeasureTheory.OuterMeasure.isCaratheodory_sum u
MeasureTheory.OuterMeasure.sum._proof_3 u_1 u_2
MeasureTheory.OuterMeasure.trim_congr u_1
MeasureTheory.SimpleFunc.approxOn._proof_1 0+
MeasureTheory.SimpleFunc.eapprox_comp u_1 u_2
MeasureTheory.SimpleFunc.instFunLike._proof_1 u_1 u_2
MeasureTheory.SimpleFunc.integral_eq_integral u_1 u_2
MeasureTheory.SimpleFunc.lintegral_mono_measure u_1
MeasureTheory.SimpleFunc.measurableSet_fiber u_1 0
MeasureTheory.SimpleFunc.measure_preimage_lt_top_of_integrable u_1 u_3
MeasureTheory.SimpleFunc.memLp_iff_finMeasSupp u_1 u_4
MeasureTheory.SimpleFunc.mem_range._simp_1 u_1 u_2
MeasureTheory.SimpleFunc.mem_range_of_measure_ne_zero u_1 0
MeasureTheory.SimpleFunc.restrict_lintegral_eq_lintegral_restrict u_1
MeasureTheory.SimpleFunc.tendsto_approxOn_range_Lp_eLpNorm._proof_1 u_1 u_2
MeasureTheory.SimpleFunc.tendsto_approxOn_range_Lp_eLpNorm._proof_1 u_4 u_2
MeasureTheory.StronglyMeasurable.add u_1 u_2
MeasureTheory.StronglyMeasurable.aestronglyMeasurable u_1 u_2
MeasureTheory.ae 0 0
MeasureTheory.ae u_2 u_2
MeasureTheory.ae_imp_of_ae_restrict 0
MeasureTheory.ae_restrict_eq u_2
MeasureTheory.ae_restrict_iff' 0
MeasureTheory.ae_restrict_mem 0
MeasureTheory.aestronglyMeasurable_const u_1 u_2
MeasureTheory.aestronglyMeasurable_zero u_1 u_7
MeasureTheory.eLpNorm_congr_ae u_1 u_4
MeasureTheory.eLpNorm_eq_eLpNorm' u_1 u_8
MeasureTheory.eLpNorm_eq_zero_iff u_1 u_4
MeasureTheory.eLpNorm_exponent_top u_1 u_8
MeasureTheory.eLpNorm_indicator_eq_eLpNorm_restrict u_1 u_6
MeasureTheory.eLpNorm_map_measure u_1 u_8 u_9
MeasureTheory.eLpNorm_one_eq_lintegral_enorm u_1 u_2
MeasureTheory.hasFiniteIntegral_zero u_1 u_7
MeasureTheory.iSup_lintegral_measurable_le_eq_lintegral u_1
MeasureTheory.instSFiniteOfSigmaFinite u_3
MeasureTheory.integrableOn_const_iff 0 u_3
MeasureTheory.integrableOn_union._simp_1 0 u_3
MeasureTheory.integral u_1 0
MeasureTheory.integral u_1 u_6
MeasureTheory.integral_const_mul u_1 u_6
MeasureTheory.isFiniteMeasureZero u_2
MeasureTheory.isFiniteMeasure_dirac u_1
MeasureTheory.isFiniteMeasure_sfiniteSeq u_2
MeasureTheory.isLocallyFiniteMeasure_of_isFiniteMeasureOnCompacts 0
MeasureTheory.lintegral_const_mul'' u_3
MeasureTheory.lintegral_enorm_of_ae_nonneg u_1
MeasureTheory.lintegral_eq_zero_of_ae_eq_zero u_1
MeasureTheory.lintegral_indicator_one₀ u_1
MeasureTheory.lintegral_mul_const'' u_1
MeasureTheory.lintegral_prod_swap u_1 u_2
MeasureTheory.lintegral_zero u_1
MeasureTheory.lintegral_zero u_2
MeasureTheory.measurableSet_toMeasurable u_1
MeasureTheory.measurePreserving_add_left u_2
MeasureTheory.measureReal_restrict_apply_univ 0
MeasureTheory.measureReal_restrict_apply_univ u_1
MeasureTheory.measure_add_right_null u_1
MeasureTheory.measure_empty u_1 u_1
MeasureTheory.measure_eq_iInf u_1
MeasureTheory.measure_eq_zero_iff_ae_notMem u_1 u_1
MeasureTheory.measure_inter_add_sdiff u_3
MeasureTheory.measure_lt_top_of_subset u_1
MeasureTheory.measure_mono_null u_1 u_1
MeasureTheory.measure_ne_top 0
MeasureTheory.sdiff_null_ae_eq_self u_1 u_1
MeasureTheory.setIntegral_congr_set u_1 u_3
MeasureTheory.setIntegral_const 0 0
MeasureTheory.setLIntegral_le_lintegral u_1
MeasureTheory.setToFun.congr_simp u_1 u_2 u_3
MeasureTheory.setToFun_eq u_1 u_5 u_6
MeasureTheory.setToFun_undef u_1 u_5 u_6
MeasureTheory.sfiniteSeq u_2
MeasureTheory.sfinite_sum_of_countable u_3 0
MeasureTheory.sum_sfiniteSeq u_1
MeasureTheory.tendsto_setToFun_approxOn_of_measurable_of_range_subset._proof_1 u_1 u_2
MeasureTheory.weightedSMul._proof_2 u_4
Membership u u
Membership.mem w w
Metric.ball 0
Metric.closedBall u_2
Metric.closedBall_eq_empty u_1
Metric.isCompact_of_isClosed_isBounded u_4
Metric.mem_nhds_iff 0
Metric.mem_thickening_iff_infDist_lt u
Metric.nhds_basis_ball 0
Module.Basis.constr_apply u_1,u_2^ u_8 u_1 u_2 0
Module.Basis.injective u_7 u_8 u_9
Module.Basis.mk_apply 0 u_1 u_1
Module.Basis.repr_symm_single_one u_5 u_1 u_3
Module.Basis.tensorProduct._proof_4 u_1 u_2 u_3
Module.Basis.tensorProduct._proof_5 u_1 u_2
Module.Basis.toMatrix_apply u_1 u_2 u_5 u_6
Module.Finite u_2 u_3
Module.Finite.fg_top u u
Module.Finite.fg_top u v
Module.Finite.fg_top u_1 u_3
Module.Finite.fg_top u_5 u_7
Module.Finite.of_fg_top u_6 u_5
Module.Finite.of_fg_top u_6 u_7
Module.Finite.self u
Module.Free.ChooseBasisIndex.fintype 0 u_3
Module.Free.instNonemptyChooseBasisIndexOfNontrivial 0 u_3
Module.Free.instNonemptyChooseBasisIndexOfNontrivial u_1 u_2
Module.Free.of_divisionRing 0 0
Module.Free.of_divisionRing 0 u_1
Module.Free.rank_eq_card_chooseBasisIndex u u_1
Module.IsNoetherian.finite 0 u_1
Module.IsTorsionFree.to_faithfulSMul u v
Module.compHom._proof_2 v u
Module.finrank u_1 u_1,u_3^
Module.finrank u_1 u_3
Module.finrank u_3 u_1,u_3^
Module.finrank u_3 u_3
Module.finrank u_3 u_3,u_1^
Module.finrank_eq_card_chooseBasisIndex 0 u_3
Module.finrank_pi u u₁'
Module.toDistribMulAction u_1 u_7
Module.toDistribMulAction u_2 u_1,u_4^
Module.toDistribMulAction u_2 u_7
Module.toMulActionWithZero._proof_1 0 0
Module.zero_smul u_8 u_5
Monoid.mul_one u_2
Monoid.npow_zero u_1
Monoid.toMul u_2
Monoid.toMulOneClass u_5
Monoid.toMulOneClass v
Monoid.toOne u_1
Monoid.toOne u_2
Monoid.toOppositeMulAction._proof_2 u
Monoid.toOppositeMulAction._proof_2 u_1
Monoid.toSemigroup u
Monoid.toSemigroup u_1
Monoid.toSemigroup v
MonoidHom.codRestrict u v u_2
MonoidHom.comp._proof_2 u_1 u_2 u_2
MonoidHom.inl._proof_2 u_1 u_2
MonoidHom.inr._proof_1 u_1 u_2
MonoidHom.map_mul u 0
MonoidHom.map_mul u_1 0
MonoidHom.map_mul u_1 u_1
MonoidHom.map_mul u_3 u_2
MonoidHom.map_mul u_6 u_7
MonoidHom.map_one 0+ 0+
MonoidHom.map_one u_1 u_2
MonoidHom.map_one u_2 u_5
MonoidHom.map_one u_3 u_2
MonoidHom.map_one u_3 u_5
MonoidHom.map_one u_4 u_5
MonoidHom.map_one u_6 u_5
MonoidHom.map_pow 0+ 0+
MonoidHom.map_pow u 0
MonoidHom.map_pow u_1 0
MonoidHom.map_pow u_1 u_6
MonoidHom.map_pow u_2 u_1
MonoidHom.toHomUnits._proof_1 u_1 u_2
MonoidHom.toHomUnits._proof_2 u_1 u_2
MonoidHom.toMulEquiv._proof_3 0 0+
MonoidHom.toMulEquiv._proof_3 0 u_1
MonoidHom.toMulEquiv._proof_3 0+ 0+
MonoidHom.toOneHom u v
MonoidHom.toOneHom u_3 u_2
MonoidHomClass.toMonoidHom u v u,v^
MonoidHomClass.toMonoidHom u_2 u_3 u_1
MonoidWithZero.toSemigroupWithZero u_1
MonoidWithZeroHom u,v^+ 0
MonoidWithZeroHom u_1 u_1
MonoidWithZeroHom v,u^+ 0
MonoidWithZeroHom w,v^+ 0
MonoidWithZeroHom.ValueGroup₀.instLinearOrderedCommGroupWithZero u_1 u_2
MonoidWithZeroHom.funLike u,v^+ 0
MonoidWithZeroHom.funLike u_1 u_1
MonoidWithZeroHom.funLike v,u^+ 0
MonoidWithZeroHom.funLike w,v^+ 0
MonoidWithZeroHom.map_mul u_3 u_1
MonoidWithZeroHom.map_mul v v
MonoidWithZeroHom.map_one' u_2 u_3
MonoidWithZeroHom.toMonoidHom u_1 u_2
MonoidWithZeroHom.toZeroHom u_2 u_3
MonoidWithZeroHomClass.toMonoidHomClass 0 0 0
MonoidWithZeroHomClass.toMonoidHomClass u_1 u_2 u_3
MonoidWithZeroHomClass.toZeroHomClass u_1 u_2 u_3
MonoidWithZeroHomClass.toZeroHomClass u_1,u_3^ u_1 u_3
MonoidWithZeroHomClass.toZeroHomClass u_3,u_4^ u_4 u_3
Monotone u_2 u_1
Monotone.add_const u_1 u_2
Monotone.csInf_image_le u_2 u_2
Monotone.csSup_image_le u_2 u_2
Monotone.le_csInf_image u_2 u_2
Monotone.le_csSup_image u_1 u_2
Monotone.le_csSup_image u_2 u_2
Monotone.map_bddAbove 0 0
Monotone.map_max u_1 0
Monotone.map_min u_1 0
Mul u
Mul u_7
Mul u_8
Mul v
MulAction.toSemigroupAction 0 0+
MulAction.toSemigroupAction u_1 u_7
MulAction.toSemigroupAction u_2 u_7
MulAction.toSemigroupAction v w
MulActionHom.id._proof_1 0 0
MulActionHom.id._proof_1 u_2 u_1
MulActionHom.id._proof_1 u_2,u_3^ u_2
MulActionHom.id._proof_1 u_3 0
MulActionHom.id._proof_1 u_5 0
MulActionSemiHomClass.map_smulₛₗ u_1,u_2^ u_3 u_4 u_1 u_2
MulActionSemiHomClass.map_smulₛₗ u_2,u_5^ u_6 u_3 u_5 u_2
MulEquiv.map_one u_2 u_2
MulEquivClass.instMulHomClass u_2 u_2 u_2
MulEquivClass.map_mul u_1,u_2^ u_2 u_1
MulEquivClass.map_mul u_2,u_3^ u_3 u_2
MulHom.map_mul u_10 u_9
MulLeftMono u
MulLeftMono u_5
MulLeftMono.toPosMulMono u_1
MulOne.toMul u_5
MulOne.toOne u
MulOneClass u_4
MulOneClass.toMulOne u_5
MulOpposite.forall u_1
MulOpposite.op_zero u_2
MulOpposite.unop_inj u_1
MulPosStrictMono.toMulPosMono u
MulRingNorm u_1
MulRingNorm.funLike u_1
MulRingNorm.funLike._proof_1 u_1
MulRingSeminorm.funLike._proof_1 u_1
MulRingSeminormClass.toMonoidHomClass u_1 u_2 u_3
MulRingSeminormClass.toMonoidHomClass u_2 u_2 0
MulRingSeminormClass.toMonoidHomClass v v 0
MulZeroClass.toMul u_2
MulZeroClass.toMul u_4
MulZeroClass.toZero u
MulZeroClass.toZero u_3
MulZeroClass.toZero u_4
MulZeroClass.zero_mul 0
MulZeroOneClass.mul_zero u_2
MulZeroOneClass.mul_zero u_3
MulZeroOneClass.zero_mul u_1
MultilinearMap.instZero._proof_1 u_3
MultilinearMap.instZero._proof_2 u_3 0
Multiplicative u
Multiplicative u_7
Multiplicative u_9
Multiplicative.commMonoid u_3
Multiplicative.commMonoid u_7
Multiplicative.commSemigroup u_1
Multiplicative.group u_2
Multiplicative.involutiveInv u_1
Multiplicative.involutiveInv u_2
Multiplicative.mul u_2
Multiplicative.mul u_9
Multiplicative.mulAction u_1 u_5
Multiplicative.mulAction u_2 u_3
Multiplicative.mulOneClass u_3
Multiplicative.mulOneClass u_4
Multiplicative.preorder u_3
Multiplicative.preorder u_5
Multiplicative.semigroup u_3
Multiset u_4
Multiset.Mem._proof_1 u_1
Multiset.Nodup u_2
Multiset.Nodup.add_iff u_1
Multiset.Nodup.dedup u_1
Multiset.Nodup.powerset u_1
Multiset.Rel u_2 u_2
Multiset.add_le_add_left u_1
Multiset.add_le_add_right 0
Multiset.bind_bind u_2 u_2 u_1,u_2^
Multiset.cons_le_cons u_1
Multiset.cons_le_cons u_2
Multiset.count.congr_simp u_1
Multiset.count.congr_simp u_2
Multiset.count.congr_simp u_3
Multiset.count_eq_zero u_1
Multiset.count_eq_zero_of_notMem u_2
Multiset.count_eq_zero_of_notMem v
Multiset.count_le_of_le u_1
Multiset.dvd_prod u_1
Multiset.encoderOfCardBound._proof_3 u_1
Multiset.filter_tab 0 0
Multiset.fold.congr_simp u_1
Multiset.forall_mem_cons u_1
Multiset.instAddLeftReflectLE 0
Multiset.instPartialOrder 0
Multiset.instPartialOrder._proof_4 u_1
Multiset.instPartialOrder._proof_4 u_1,u_2^
Multiset.le_of_add_le_add_right u_1
Multiset.map_congr v u_1
Multiset.map_eq_zero._simp_1 0 0
Multiset.map_eq_zero._simp_1 u_1 u_1
Multiset.mem_cons u_1
Multiset.mem_cons_of_mem u_4
Multiset.mem_cons_self 0
Multiset.mem_filter._simp_1 u_1
Multiset.mem_map._simp_1 v u_1
Multiset.mem_range
Multiset.nodup_map_iff_inj_on u_2 u_1
Multiset.nodup_map_iff_inj_on u_3 u_1
Multiset.notMem_zero u_3
Multiset.notMem_zero u_4
Multiset.prod._proof_1 u_2
Multiset.prod_add u_1
Multiset.prod_induction u_2
Multiset.prod_sum u_4 u_5
Multiset.sum._proof_1 u_1
Multiset.sum_add u_5
Multiset.sum_cons u_2
Multiset.sum_hom₂ u_2 u_4 u_4 u_4
Multiset.sum_hom₂ u_2 u_5 u_5 u_5
Multiset.sum_le_card_nsmul u_2
Multiset.sum_le_sum_of_rel_le u_2
Multiset.sum_map_le_sum_map u_1 u_2
Multiset.sum_replicate u_2
Multiset.sum_tab 0 0
Multiset.sup_cons u_1
Multiset.sup_le u_1
Multiset.sup_zero u_1
Multiset.tab 0 0
Multiset.tab.congr_simp 0 0
Multiset.toList 0
Multiset.zero_le u_1
Multiset.zero_le u_2
MvPolynomial u_2 u_1
MvPolynomial u_2 u_3
MvPolynomial.C_1 u_1 0
MvPolynomial.C_eq_coe_nat u_1 0
MvPolynomial.C_pow u_1 0
MvPolynomial.IsHomogeneous u_2 u_3
MvPolynomial.algebraMap_eq 0 0
MvPolynomial.bind₁ 0 u_2 0
MvPolynomial.coe_vars_subset_iff u u_1
MvPolynomial.degrees_map_of_injective u v u_1
MvPolynomial.eval₂Hom_comp_C u_1 u v
MvPolynomial.mem_support_iff._simp_1 u u_1
MvPolynomial.support_map_of_injective u v u_1
MvPolynomial.support_sum_monomial_coeff u u_1
MvPowerSeries.C._proof_4 u_1 u_2
NNNorm.toENorm u_3
NNRat.coe_natCast
NNRat.coe_nonneg
NNRat.divNat._proof_1
NNRat.divNat_inj
NNReal.HolderTriple.left_pos
NNReal.HolderTriple.right_pos
NNReal.addLeftReflectLT
NNReal.coe_mono
NNReal.coe_one
NNReal.hasMeasurablePow
NNReal.instAddCancelCommMonoid
NNReal.instFloorSemiring
NNReal.instIsStrictOrderedRing_1
NNReal.instIsTopologicalSemiring
NNReal.instOrderBot
NNReal.instPartialOrder._proof_8
NNReal.instPowReal
NNReal.instSemiring._proof_22
NNReal.instSemiring._proof_23
NNReal.mulLeftMono
NNReal.rpow_add
NNReal.rpow_inv_rpow_self
NNReal.rpow_one
NNReal.rpow_pos
NNReal.rpow_sub'
NNReal.toRealHom
NNReal.zero_le_coe
NSMul.toSMul u_2
Nat.Coprime
Nat.Coprime.coprime_dvd_left
Nat.Coprime.mul_dvd_of_dvd_of_dvd
Nat.Coprime.pow_left
Nat.Coprime.pow_right
Nat.ModEq.comm
Nat.ModEq.dvd
Nat.Prime.prime
Nat.WithBot.one_le_iff_zero_lt
Nat.add_div
Nat.add_eq_zero_iff._simp_1
Nat.add_le_add
Nat.add_le_add_left
Nat.add_le_add_right
Nat.add_le_of_le_sub
Nat.add_left_cancel
Nat.add_left_cancel_iff._simp_1
Nat.add_lt_add
Nat.add_mul_div_right
Nat.add_sub_assoc
Nat.add_sub_self_left
Nat.bitwise_div_two_pow
Nat.bitwise_mod_two_pow
Nat.bitwise_rec_lemma
Nat.card u_1
Nat.card_coe_set_eq 0
Nat.card_fun 0 0
Nat.card_of_isEmpty 0
Nat.card_pos 0
Nat.cast u+
Nat.cast u_1+
Nat.cast u_2
Nat.cast_add_one u_1
Nat.cast_comm u_1
Nat.cast_commute u_2
Nat.cast_eq_one 0
Nat.cast_eq_zero u_1
Nat.cast_eq_zero._simp_1 0
Nat.cast_inj 0
Nat.cast_inj._simp_1 u_1
Nat.cast_injective 0
Nat.cast_le._simp_1 u_1
Nat.cast_le_one u_1
Nat.cast_lt._simp_1 u_1
Nat.cast_ne_zero u_3
Nat.cast_nonneg' 0
Nat.cast_nonneg' u_1
Nat.cast_nonneg._simp_1 0
Nat.cast_pos' 0
Nat.cast_pos._simp_1 u_3
Nat.cast_pow._simp_1 u_1
Nat.cast_succ 0
Nat.cast_zero uA,uB^
Nat.cast_zero u_3
Nat.ceil 0
Nat.choose_succ_self
Nat.choose_symm
Nat.choose_zero_right
Nat.coprime_zero_left._simp_1
Nat.digitsAux.eq_2
Nat.div_div_eq_div_mul
Nat.div_eq_of_eq_mul_right
Nat.div_le_self
Nat.div_lt_self
Nat.div_one
Nat.div_self
Nat.div_zero
Nat.dvd_div_iff_mul_dvd._simp_1
Nat.dvd_div_of_mul_dvd
Nat.dvd_of_mul_dvd_mul_left
Nat.dvd_of_mul_dvd_mul_right
Nat.dvd_refl
Nat.dvd_right_iff_eq
Nat.dvd_zero
Nat.encodable
Nat.eq_mul_of_div_eq_left
Nat.eq_of_mul_eq_mul_left
Nat.find.congr_simp
Nat.find_min
Nat.find_min'
Nat.finite_of_card_ne_zero 0
Nat.floor_le 0
Nat.gcd_dvd_gcd_of_dvd_left
Nat.gcd_greatest
Nat.gcd_one_left
Nat.insert_self_properDivisors
Nat.instAntisymmLe
Nat.instCanonicallyOrderedAdd
Nat.instCharZero
Nat.instDecidableEqPrimes
Nat.instLawfulBEq
Nat.instMeasurableSpace
Nat.instMulOneClass
Nat.instNeZeroHPow
Nat.instNoMaxOrder
Nat.instNonUnitalNonAssocSemiring
Nat.instSemigroup
Nat.instSuccAddOrder
Nat.instUniqueFactorizationMonoid
Nat.instZeroLEOneClass
Nat.le_add_of_sub_le
Nat.le_add_right
Nat.le_add_right._simp_1
Nat.le_mul_of_pos_left
Nat.le_of_add_le_add_right
Nat.le_of_dvd
Nat.le_of_eq
Nat.le_of_succ_le_succ
Nat.le_one_iff_eq_zero_or_eq_one
Nat.le_or_eq_of_le_succ
Nat.le_self_pow
Nat.le_sqrt
Nat.le_sub_iff_add_le'
Nat.le_zero
Nat.log.go.match_1.congr_eq_1 u_1
Nat.log2_zero
Nat.log_mono_right
Nat.log_of_lt
Nat.lt_add_left_iff_pos._simp_1
Nat.lt_add_of_pos_right
Nat.lt_floor_add_one 0
Nat.lt_iff_le_and_not_ge
Nat.lt_min
Nat.lt_of_lt_of_le
Nat.lt_of_not_le
Nat.lt_sub_iff_add_lt
Nat.lt_succ_of_le
Nat.lt_succ_of_lt
Nat.lt_succ_self
Nat.maxPowDvdDiv.go._unary._proof_2
Nat.mem_primeFactorsList'
Nat.minFacAux._proof_1
Nat.minFac_dvd
Nat.minSqFacAux._unary._proof_1
Nat.min_eq_right
Nat.mod_mod_of_dvd
Nat.mod_zero
Nat.mul_add_mod
Nat.mul_add_mod_self_left
Nat.mul_comm
Nat.mul_div_cancel
Nat.mul_div_mul_left
Nat.mul_div_right
Nat.mul_eq_zero
Nat.mul_le_mul_right
Nat.mul_left_cancel
Nat.mul_lt_mul''
Nat.mul_lt_mul_of_pos_left
Nat.mul_ne_zero_iff
Nat.mul_self_le_mul_self_iff
Nat.multinomial 0
Nat.not_succ_le_self
Nat.one_div_cast_pos 0
Nat.one_le_cast 0
Nat.one_le_cast u_1
Nat.one_le_iff_ne_zero
Nat.one_lt_ofNat u_1
Nat.one_lt_two
Nat.pow_dvd_pow_iff
Nat.pow_le_pow_iff_left
Nat.pow_lt_pow_of_lt
Nat.pow_succ'
Nat.pred
Nat.pred_le_iff
Nat.primeFactorsList.eq_2
Nat.prime_dvd_prime_iff_eq
Nat.prime_two
Nat.prod_factorial_pos 0
Nat.recOnPosPrimePosCoprime._proof_3
Nat.sub_eq_iff_eq_add'
Nat.sub_le_iff_le_add
Nat.sub_le_sub_iff_right
Nat.sub_le_sub_left
Nat.sub_lt
Nat.sub_right_comm
Nat.succ.inj
Nat.succ_add
Nat.succ_le_succ_iff
Nat.succ_lt_succ_iff
Nat.succ_pred
Nat.succ_succ_ne_one
Nat.testBit_add_one
Nat.testBit_lt_two_pow
Nat.testBit_two_pow_mul_add
Nat.totient
Nat.zero_add
Nat.zero_div
Nat.zero_dvd._simp_1
Nat.zero_pow_of_pos
Ne 0+,u_1+^
Ne u_1+,0+^
Ne u_4+
Ne u_8+
Ne.bot_lt 0
Ne.bot_lt u
Ne.isUnit u
Ne.isUnit u_2
Ne.lt_top u_4
Ne.symm u_3+
NeZero.charZero_one u_4
NeZero.ne' u_2
NeZero.one u_2
Neg.neg u_5
Neg.neg u_6
NegMemClass.neg_mem u_2 u_2
NegZeroClass.toNeg u_5
NegZeroClass.toNeg u_6
NegZeroClass.toNeg v
NegZeroClass.toZero u_4
NegZeroClass.toZero v
NoBotOrder u_2
NoTopOrder u_4
NoZeroDivisors.eq_zero_or_eq_zero_of_mul_eq_zero u
NoZeroDivisors.eq_zero_or_eq_zero_of_mul_eq_zero u_7
NoZeroDivisors.eq_zero_or_eq_zero_of_mul_eq_zero v
NonAssocRing.toNonUnitalNonAssocRing u_1
NonAssocSemiring.natCast_succ u_1
NonAssocSemiring.natCast_zero uA,uB^
NonAssocSemiring.toAddCommMonoidWithOne uA
NonAssocSemiring.toAddCommMonoidWithOne uB
NonAssocSemiring.toMulZeroOneClass u_1
NonAssocSemiring.toMulZeroOneClass u_3
NonAssocSemiring.toNonUnitalNonAssocSemiring u_3
NonUnitalCStarAlgebra.toNormedSpace 0
NonUnitalCommCStarAlgebra.toNonUnitalCStarAlgebra 0
NonUnitalCommRing.toNonUnitalRing u_1
NonUnitalNonAssocSemiring.left_distrib u_4
NonUnitalNonAssocSemiring.right_distrib v
NonUnitalNonAssocSemiring.toAddCommMonoid u_3
NonUnitalNonAssocSemiring.toDistrib u_1
NonUnitalNonAssocSemiring.toMulZeroClass u_1
NonUnitalNonAssocSemiring.toMulZeroClass u_2
NonUnitalRingHom.comp u_2 u_3 u_4
NonUnitalRingHom.map_zero' u_2 u_4
NonUnitalRingHom.toAddMonoidHom u_2 u_3
NonUnitalRingHom.toAddMonoidHom u_3 u_4
NonUnitalSeminormedCommRing.toNonUnitalSeminormedRing u_3
NonUnitalSeminormedRing.toIsTopologicalRing 0
NonUnitalSeminormedRing.toNorm u_1
NonUnitalSeminormedRing.toSeminormedAddCommGroup u_3
NonUnitalSemiring.toSemigroupWithZero u
Nonempty 0+
Nonempty u+
Nonempty u_2+
Nonempty u_3+
Nonneg.floorSemiring._proof_1 u_2
Nonneg.instModule._proof_1 u_1
Nonneg.linearOrderedCommMonoidWithZero._proof_2 0
Nonneg.semifield._proof_11 u_4
Nonneg.toNonneg._proof_1 u_2
Nonneg.zero._proof_1 0
Nonneg.zero._proof_1 u_1
Nontrivial u
Nontrivial u_2
Nontrivial.to_nonempty 0
NontriviallyNormedField u_3
Norm.norm u
Norm.norm u_4,u_2^
Normal.splits' u_1 u_2
Normal.toIsAlgebraic u_1 u_3
Normal.toIsAlgebraic u_2 u_3
NormalizedGCDMonoid u_1
NormedAddCommGroup.toAddCommGroup 0
NormedAddCommGroup.toSeminormedAddCommGroup u_1,u_4^
NormedAddGroup.toAddGroup 0
NormedAddGroup.toNorm 0
NormedAddGroup.toNorm u_1
NormedAddGroup.to_isIsometricVAdd u_3
NormedCommRing.toSeminormedCommRing u_1
NormedDivisionRing.norm_mul u_2
NormedDivisionRing.to_continuousInv₀ u
NormedDivisionRing.to_normOneClass u_1
NormedField.nhdsNE_neBot u_2
NormedField.toNorm 0
NormedField.toNorm u_2
NormedField.toNormedCommRing u_1
NormedField.toNormedDivisionRing._proof_5 u
NormedField.toNormedSpace._proof_1 0
NormedSpace u_3 u_1
NormedSpace u_3 u_2
NormedSpace.norm_smul_le u_2 u_1
NormedSpace.norm_smul_le u_4 u_3
NormedSpace.toIsBoundedSMul u_3 u_2
NormedSpace.toModule 0 u_2
NormedSpace.toModule 0 u_3
Not.imp
NumberField.InfinitePlace.comap._proof_2 u_1 u_1
NumberField.RingOfIntegers.instHasFiniteQuotients u_3
NumberField.RingOfIntegers.instIsFractionRing u_1
NumberField.RingOfIntegers.instIsIntegralInt u_1
NumberField.RingOfIntegers.instIsNoetherianInt u_1
NumberField.canonicalEmbedding.latticeBasis._proof_2 u_1
NumberField.canonicalEmbedding.latticeBasis._proof_4 u_1
NumberField.discr._proof_1 u_3
NumberField.equivReindex._proof_2 0
NumberField.instNontrivialRingOfIntegers u_3
NumberField.mk 0
NumberField.place._proof_1 0
NumberField.place._proof_2 0 u_3
NumberField.place._proof_2 u_2 u_1
OAI.NumberTheory.ABC.Witt.W 0
OAI.NumberTheory.Beal.Angle.mem_leaf_of_double
OAI.NumberTheory.Beal.Asymptotic.const_nonneg._simp_1 0
OAI.NumberTheory.Beal.Asymptotic.instIsOrderedAddMonoid 0
OAI.NumberTheory.Beal.Band.up
OAI.NumberTheory.Beal.BoseSlice.Slice
OAI.NumberTheory.Beal.Calibration.Act.Vol.total
OAI.NumberTheory.Beal.Calibration.Act.logScale
OAI.NumberTheory.Beal.Calibration.Rebate.Valid.mk
OAI.NumberTheory.Beal.Calibration.State
OAI.NumberTheory.Beal.Calibration.State.d
OAI.NumberTheory.Beal.Calibration.State.flagTest
OAI.NumberTheory.Beal.Calibration.State.marks._proof_1
OAI.NumberTheory.Beal.Calibration.State.sum_eq_denom
OAI.NumberTheory.Beal.Calibration.SweepData.Valid.total
OAI.NumberTheory.Beal.Calibration.SweepData.labels
OAI.NumberTheory.Beal.Calibration.SweepData.noiseBound
OAI.NumberTheory.Beal.Calibration.SweepData.tile._proof_1
OAI.NumberTheory.Beal.Calibration.SweepData.tile._proof_3
OAI.NumberTheory.Beal.Calibration.SweepUpper._proof_1
OAI.NumberTheory.Beal.Calibration.SweepUpper._proof_2
OAI.NumberTheory.Beal.Calibration.Taper._proof_1
OAI.NumberTheory.Beal.Calibration.Taper._proof_2
OAI.NumberTheory.Beal.Calibration.Taper.crop._proof_1
OAI.NumberTheory.Beal.Calibration.Taper.waste
OAI.NumberTheory.Beal.Calibration.Tree.Frame.active_const
OAI.NumberTheory.Beal.Calibration.Tree.Frame.scale
OAI.NumberTheory.Beal.Calibration.Tree.calibration_of_selection
OAI.NumberTheory.Beal.Cone.Body.FrameLE.cost
OAI.NumberTheory.Beal.Cone.Body.FrameLE.mono
OAI.NumberTheory.Beal.Cone.Body.Sep.comap
OAI.NumberTheory.Beal.Cone.Body.instAdd
OAI.NumberTheory.Beal.Cone.Body.instAddCommMonoid
OAI.NumberTheory.Beal.Cone.Body.le_add
OAI.NumberTheory.Beal.Cone.Body.tap_le_taps
OAI.NumberTheory.Beal.Cone.Body.view.congr_simp
OAI.NumberTheory.Beal.Cone.Env
OAI.NumberTheory.Beal.Cone.Fam.tmul._proof_1
OAI.NumberTheory.Beal.Cone.Fam.total
OAI.NumberTheory.Beal.Cone.Leg.Closed.subalgebra._proof_3
OAI.NumberTheory.Beal.Cone.Leg.comap_power
OAI.NumberTheory.Beal.Cone.PriceAt.int._proof_2
OAI.NumberTheory.Beal.Cone.PriceModel.core
OAI.NumberTheory.Beal.Cone.Proof.coord
OAI.NumberTheory.Beal.Cone.Proof.cost_slide
OAI.NumberTheory.Beal.Cone.Proof.ord_taps
OAI.NumberTheory.Beal.Cone.Rows.drift
OAI.NumberTheory.Beal.Cone.Sector.rear
OAI.NumberTheory.Beal.Cone.up._proof_2
OAI.NumberTheory.Beal.Cone.up_zero
OAI.NumberTheory.Beal.Cut.le
OAI.NumberTheory.Beal.Cut.mem_parts
OAI.NumberTheory.Beal.Cyclic.Bridge.stable_le
OAI.NumberTheory.Beal.Cyclic.Fiber.expense
OAI.NumberTheory.Beal.Cyclic.Fiber.expense.eq_1
OAI.NumberTheory.Beal.Cyclic.Fiber.fermat_bound
OAI.NumberTheory.Beal.Cyclic.Shape.wild_le
OAI.NumberTheory.Beal.Cyclic.Shape.wild_nonneg
OAI.NumberTheory.Beal.Cyclic.global_of_spectral
OAI.NumberTheory.Beal.Degree.Rear.scene._proof_1
OAI.NumberTheory.Beal.Degree.Scene.Good._proof_1
OAI.NumberTheory.Beal.Degree.Scene.data
OAI.NumberTheory.Beal.Degree.Scene.mat
OAI.NumberTheory.Beal.Degree.Stage.fam
OAI.NumberTheory.Beal.Degree.Trial.rear
OAI.NumberTheory.Beal.Degree.dia._proof_2
OAI.NumberTheory.Beal.Degree.mean
OAI.NumberTheory.Beal.Degree.parts
OAI.NumberTheory.Beal.Degree.sp
OAI.NumberTheory.Beal.Echo.logp_pos
OAI.NumberTheory.Beal.Echo.p_pos
OAI.NumberTheory.Beal.Gauss.Trial.idx
OAI.NumberTheory.Beal.Gauss.Zoom.Z
OAI.NumberTheory.Beal.Gauss.Zoom.b_pos_real
OAI.NumberTheory.Beal.Gauss.Zoom.thermalLab._proof_2
OAI.NumberTheory.Beal.Gauss.Zoom.thermal_bt
OAI.NumberTheory.Beal.Jets.Coeff.cap_ker_sup
OAI.NumberTheory.Beal.Jets.Coeff.loss
OAI.NumberTheory.Beal.Jets.FlagOverlap.gets_pull
OAI.NumberTheory.Beal.Jets.FlagOverlap.lit
OAI.NumberTheory.Beal.Jets.FlagOverlap.reduceTuple
OAI.NumberTheory.Beal.Jets.Fontaine.br_spec
OAI.NumberTheory.Beal.Jets.Fontaine.br_succ
OAI.NumberTheory.Beal.Jets.Fontaine.ev
OAI.NumberTheory.Beal.Jets.Fontaine.ev_succ_test
OAI.NumberTheory.Beal.Jets.Fontaine.ev_test
OAI.NumberTheory.Beal.Jets.Fontaine.shift_norm
OAI.NumberTheory.Beal.Jets.Frame.F_cool
OAI.NumberTheory.Beal.Jets.Frame.cap_block
OAI.NumberTheory.Beal.Jets.Frame.cap_ghost
OAI.NumberTheory.Beal.Jets.Frame.cap_jet
OAI.NumberTheory.Beal.Jets.Frame.gate
OAI.NumberTheory.Beal.Jets.Frame.gate_F
OAI.NumberTheory.Beal.Jets.Frame.joint_le u_1
OAI.NumberTheory.Beal.Jets.Prism.eta
OAI.NumberTheory.Beal.Jets.Prism.ev
OAI.NumberTheory.Beal.Jets.Prism.ev_teich
OAI.NumberTheory.Beal.Jets.Strip.Flat.of_mem
OAI.NumberTheory.Beal.Jets.Strip.ext
OAI.NumberTheory.Beal.Jets.Strip.mk
OAI.NumberTheory.Beal.Jets.Sweep.pack._proof_2
OAI.NumberTheory.Beal.Leaf.sig
OAI.NumberTheory.Beal.LocalModel.BoseImpl.Radial.negExp_me
OAI.NumberTheory.Beal.LocalModel.BoseImpl.int_scl
OAI.NumberTheory.Beal.LocalModel.BoseImpl.request_scale
OAI.NumberTheory.Beal.LocalModel.BoseImpl.testPrice
OAI.NumberTheory.Beal.LocalModel.G.gap
OAI.NumberTheory.Beal.LocalModel.G.shift_q
OAI.NumberTheory.Beal.LocalModel.Screen._proof_1
OAI.NumberTheory.Beal.LocalModel.U._proof_1
OAI.NumberTheory.Beal.LocalModel.instNontrivialR
OAI.NumberTheory.Beal.LocalModel.mem_O_of_lt
OAI.NumberTheory.Beal.LocalModel.powerLeg
OAI.NumberTheory.Beal.LocalModel.powerLeg.congr_simp
OAI.NumberTheory.Beal.LocalModel.red_eq_iff
OAI.NumberTheory.Beal.Mean.sub u_1
OAI.NumberTheory.Beal.NeutralSubstitution.Box.b
OAI.NumberTheory.Beal.NeutralSubstitution.Cleared.num
OAI.NumberTheory.Beal.NeutralSubstitution.Row 0
OAI.NumberTheory.Beal.Packet.sees_tap
OAI.NumberTheory.Beal.PowerPrice.Rig
OAI.NumberTheory.Beal.PowerPrice.Rig.ext
OAI.NumberTheory.Beal.PowerPrice.Rig.mk.congr_simp
OAI.NumberTheory.Beal.PowerPrice.charges
OAI.NumberTheory.Beal.PowerPrice.pen
OAI.NumberTheory.Beal.PowerPrice.pen_zero
OAI.NumberTheory.Beal.PrimeEstimate.A
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.defect_sup_right
OAI.NumberTheory.Beal.ProbeCalculus.BProbe.scale_apply
OAI.NumberTheory.Beal.ProbeCalculus.Ctx.Iso.supplies
OAI.NumberTheory.Beal.ProbeCalculus.Ctx.eval_mk
OAI.NumberTheory.Beal.ProbeCalculus.Ctx.free_shift
OAI.NumberTheory.Beal.ProbeCalculus.Probe.ext
OAI.NumberTheory.Beal.ProbeCalculus.Probe.focus_sup
OAI.NumberTheory.Beal.ProbeCalculus.Probe.instLattice._proof_1
OAI.NumberTheory.Beal.ProbeCalculus.Probe.instLattice._proof_3
OAI.NumberTheory.Beal.ProbeCalculus.Probe.instLattice._proof_8
OAI.NumberTheory.Beal.ProbeCalculus.Probe.len_tap_zero
OAI.NumberTheory.Beal.ProbeCalculus.Probe.mk
OAI.NumberTheory.Beal.ProbeCalculus.Probe.read_tap
OAI.NumberTheory.Beal.ProbeCalculus.Probe.read_ub
OAI.NumberTheory.Beal.ProbeCalculus.Probe.res_focus
OAI.NumberTheory.Beal.ProbeCalculus.Probe.res_focus_apart
OAI.NumberTheory.Beal.ProbeCalculus.Probe.res_pull
OAI.NumberTheory.Beal.ProbeCalculus.Probe.res_shiftSeq
OAI.NumberTheory.Beal.ProbeCalculus.Probe.res_tap
OAI.NumberTheory.Beal.ProbeCalculus.Probe.shift
OAI.NumberTheory.Beal.ProbeCalculus.Probe.tap
OAI.NumberTheory.Beal.ProbeCalculus.ProbeRequest.join._proof_1
OAI.NumberTheory.Beal.ProbeCalculus.Raw.defectAt._proof_1
OAI.NumberTheory.Beal.ProbeCalculus.Raw.pi._proof_2
OAI.NumberTheory.Beal.ProbeCalculus.Read.pack_eq_mk
OAI.NumberTheory.Beal.ProbeCalculus.Read.pi._proof_1
OAI.NumberTheory.Beal.ProbeCalculus.Read.pi._proof_2
OAI.NumberTheory.Beal.ProbeCalculus.Saturation.Edge.x
OAI.NumberTheory.Beal.ProbeCalculus.Saturation.Iso.e
OAI.NumberTheory.Beal.ProbeCalculus.Saturation.Iso.map
OAI.NumberTheory.Beal.ProbeCalculus.SectorTap.Residual.diag
OAI.NumberTheory.Beal.ProbeCalculus.World.HasTapMod.send_exact
OAI.NumberTheory.Beal.ProbeCalculus.World.has_res
OAI.NumberTheory.Beal.ProbeCalculus.tap_pi
OAI.NumberTheory.Beal.ProbeCalculus.valid_shift
OAI.NumberTheory.Beal.Profile.Radial.map₂
OAI.NumberTheory.Beal.Profile.Radial.measurable
OAI.NumberTheory.Beal.Profile.mul_me
OAI.NumberTheory.Beal.Profile.rise_of_mem
OAI.NumberTheory.Beal.Rate
OAI.NumberTheory.Beal.Rate.Ladder.Box
OAI.NumberTheory.Beal.Rate.Ladder.Box.one
OAI.NumberTheory.Beal.Rate.Ladder.U.B
OAI.NumberTheory.Beal.Rate.Ladder.U.neg
OAI.NumberTheory.Beal.Rate.r
OAI.NumberTheory.Beal.ScaledModel.RealizesProfile.smul_iff
OAI.NumberTheory.Beal.ScaledModel.cp_alg
OAI.NumberTheory.Beal.ScaledModel.eventually_iff
OAI.NumberTheory.Beal.Seed.teich
OAI.NumberTheory.Beal.Segre.Mesh
OAI.NumberTheory.Beal.Segre.Mesh.e
OAI.NumberTheory.Beal.Segre.modp
OAI.NumberTheory.Beal.Segre.modp_eq_zero
OAI.NumberTheory.Beal.Segre.saturated
OAI.NumberTheory.Beal.Sensor.Curve.lid._proof_1
OAI.NumberTheory.Beal.Sensor.toll_sub
OAI.NumberTheory.Beal.Spectral.Flag.cross 0
OAI.NumberTheory.Beal.Spectral.Input
OAI.NumberTheory.Beal.Spectral.Input.Ldummy
OAI.NumberTheory.Beal.SpectralBound.charge
OAI.NumberTheory.Beal.VBound.add 0
OAI.NumberTheory.Beal.VBound.congr 0
OAI.NumberTheory.Beal.VBound.mul 0
OAI.NumberTheory.Beal.Width.API.eventual
OAI.NumberTheory.Beal.Width.Low.rep
OAI.NumberTheory.Beal.Width.Low.rep._proof_1
OAI.NumberTheory.Beal.Width.Low.table._proof_1
OAI.NumberTheory.Beal.Width.Res.instFintype._proof_1
OAI.NumberTheory.Beal.Width.Setup.mix
OAI.NumberTheory.Beal.Width.power
OAI.NumberTheory.Beal.WindowPrice.Mux.Match.scaled
OAI.NumberTheory.Beal.WindowPrice.Mux.Schedule.β
OAI.NumberTheory.Beal.WindowPrice.Mux.Term
OAI.NumberTheory.Beal.WindowPrice.Mux.frozen._proof_1
OAI.NumberTheory.Beal.WindowPrice.Mux.frozen._proof_2
OAI.NumberTheory.Beal.WindowPrice.Mux.grid._proof_1
OAI.NumberTheory.Beal.WindowPrice.Mux.offset
OAI.NumberTheory.Beal.WindowPrice.Test.Pure.read_scale_zero
OAI.NumberTheory.Beal.WindowPrice.Test.all_add._simp_1
OAI.NumberTheory.Beal.WindowPrice.Test.all_sum._simp_1 u_1
OAI.NumberTheory.Beal.WindowPrice.Test.all_win._simp_1
OAI.NumberTheory.Beal.WindowPrice.TestPrice.At.cost_interp
OAI.NumberTheory.Beal.WindowPrice.TestPrice.At.cost_zero
OAI.NumberTheory.Beal.WindowPrice.Win.interp_read
OAI.NumberTheory.Beal.WindowPrice.Win.x
OAI.NumberTheory.Beal.WindowPrice.from_inputs
OAI.NumberTheory.Beal.eventually_tensor 0 0
OAI.NumberTheory.ExtendedRiemannHypothesis.Envelope.OrbitCone.trans u_1
OAI.NumberTheory.ExtendedRiemannHypothesis.Envelope.Setting.pos
OAI.NumberTheory.ExtendedRiemannHypothesis.Envelope.Setting.score
OAI.NumberTheory.ExtendedRiemannHypothesis.Envelope.Setting.ultra
OAI.NumberTheory.ExtendedRiemannHypothesis.Envelope.exists_approx
OAI.NumberTheory.ExtendedRiemannHypothesis.FlexPrice
OAI.NumberTheory.ExtendedRiemannHypothesis.FlexPrice.val_smul
OAI.NumberTheory.ExtendedRiemannHypothesis.Price.val_add_le
OAI.NumberTheory.ExtendedRiemannHypothesis.View.Has 0
OAI.NumberTheory.ExtendedRiemannHypothesis.View.equivalence
OAI.NumberTheory.ExtendedRiemannHypothesis.View.rel_copies._simp_1 u_1
OAI.NumberTheory.ExtendedRiemannHypothesis.View.rel_finset_sup._simp_1 0
OAI.NumberTheory.ExtendedRiemannHypothesis.View.rel_join._simp_1 u_2
OAI.NumberTheory.ExtendedRiemannHypothesis.expBot_logBot
OAI.NumberTheory.ExtendedRiemannHypothesis.expBot_soft u_1
OAI.NumberTheory.ExtendedRiemannHypothesis.scaleBot_le_scaleBot
OAI.NumberTheory.ExtendedRiemannHypothesis.tpow_ne_zero
OAI.NumberTheory.Transcendence.Arith.FinPlace u_1
OAI.NumberTheory.Transcendence.Arith.FinPlace.aboveEquiv._proof_2 u_2 u_1
OAI.NumberTheory.Transcendence.Arith.FinPlace.isNonarchimedean 0
OAI.NumberTheory.Transcendence.Arith.FinPlace.norm_embedding 0
OAI.NumberTheory.Transcendence.Arith.FinPlace.place u_1
OAI.NumberTheory.Transcendence.Arith.FinPlace.valToReal._proof_2 u_1
OAI.NumberTheory.Transcendence.Arith.Gauge.spanLoss._proof_1 u_1
OAI.NumberTheory.Transcendence.Arith.Place.ctorIdx u_1
OAI.NumberTheory.Transcendence.Arith.Place.weight.eq_1 u_1
OAI.NumberTheory.Transcendence.Batcher.Wires u_1
OAI.NumberTheory.Transcendence.Schanuel.Cube.Batch.n_mul_h
OAI.NumberTheory.Transcendence.Schanuel.Cube.Challenge.v
OAI.NumberTheory.Transcendence.Schanuel.Cube.Frame.billBound
OAI.NumberTheory.Transcendence.Schanuel.Cube.Frame.pair
OAI.NumberTheory.Transcendence.Schanuel.Cube.Frame.skew
OAI.NumberTheory.Transcendence.Schanuel.Cube.Posts
OAI.NumberTheory.Transcendence.Schanuel.Cube.baseline._proof_1
OAI.NumberTheory.Transcendence.Schanuel.Cube.span
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Menu.map._proof_5
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Price.asPrice._proof_1
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Price.mul
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Price.pull._proof_1
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Price.width
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Raw.obj_ne
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.instOneObj
OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.obj_motion
OAI.NumberTheory.Transcendence.Schanuel.ThermalPrice.ScoreSystem.shift u_1 u_2
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.Factors.minusLeft u_1 u_2 u_3 u_4
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.Factors.minusRight u_1 u_2 u_3 u_4
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.Factors.plusLeft u_1 u_2 u_3 u_4
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.Factors.plusRight u_1 u_2 u_3 u_4
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.Matching.weight 0 0
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.contractionPolynomial
OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.wedgeSign_insert
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Bus.Snapshot.head_eq
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Codec.Emissions.mono._proof_1
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Codec.Emissions.small
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Codec.Emits.inl
OAI.NumberTheory.Transcendence.Tensor.Diagonal.CostGate
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Env.ext
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Env.mk
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.CutDeck.Desc.layout
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.CutDeck.Layout.small
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Init.bundle
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Params
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Params.high
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Grammar.Step.bill_next
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.Net.succ
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.Sim.notes._proof_1
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.fast_word_fin
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.header
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.planCodec._proof_1
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.site_testBit
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host.testBit_hi
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Jobs.total._proof_1 0 0
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Kit.weight
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Knit.Proj.charge
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Knit.Proj.heat
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Knit.Proj.terminal
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Knit.exposes_tab._simp_1
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Knit.finite
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Knit.instFintypeCfg
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Loom.CutParams.soup._proof_2
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map.join_flip_other
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.Network.Good.nodup
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.Network.left
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.Network.right
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.Piece.e
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.Polygon.Small.thin
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.Polygon.Spot.cost
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.Quad.e13._proof_2
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch.exists_digits
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Recut.Capsule.Slots u_2 u_1
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Recut.Sparse.summary
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Recut.Stage.S
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Recut.Stage.rawCodec._proof_1
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Recut.Stage.spec
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Recut.Starter.factor
OAI.NumberTheory.Transcendence.Tensor.Diagonal.SameMatches.match_iff
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.B_add
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.ask_cable
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.ask_early
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.joinCables_flip_stub
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.Parent.Path
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.Parent.depth
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.Parent.subpay
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.Round.expn
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.Round.expn.eq_1
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.Step.centers
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.Step.progress
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.Trial
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Separator.wt
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Slab.value
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Soup.pinCounts
OAI.NumberTheory.Transcendence.Tensor.Diagonal.Window.flip_other
OAI.NumberTheory.Transcendence.Tensor.Flat.Cap.le_shared
OAI.NumberTheory.Transcendence.Tensor.Flat.widthFactor.eq_1
OAI.NumberTheory.Transcendence.Tensor.Layout.equivalence
OAI.NumberTheory.Transcendence.Tensor.Layout.local_comap
OAI.NumberTheory.Transcendence.Tensor.Layout.rel_of_notMem
OAI.NumberTheory.Transcendence.Tensor.Layout.symm
OAI.NumberTheory.Transcendence.Tensor.shared
OAI.NumberTheory.Transcendence.Tensor.wire
OfNat 0
OfNat.ofNat 0+
OfNat.ofNat uA
OfNat.ofNat uB
OfNat.ofNat u_1,u_4^
OfNat.ofNat u_3,u_7^
OfNat.ofNat u_5
OfNat.ofNat u_9
OfNat.ofNat_ne_zero._simp_1 0
One u
One u_1
One u_2
One u_4
One.toOfNat1 0+
One.toOfNat1 uA
One.toOfNat1 uB
One.toOfNat1 v
OneHom
OneHom.funLike._proof_1 u_1 u_2
OneHom.map_one' u v
OneHom.map_one' u_3 u_2
OneMemClass.one_mem u_1 u_1
OpensMeasurableSpace.mk u_6
Option.casesOn 0 u_2
Option.casesOn 0 u_3
Option.instDecidableEq 0
Option.instDecidableEq._proof_4 0+
Option.ite_none_right_eq_some._simp_1 u_1
Option.not_isSome_iff_eq_none u_1
Option.some.inj u_1
Option.some_inj u_1
Or.imp_left
Order.lt_add_one_iff._simp_1 0
Order.lt_succ_iff_not_isMax u_1
Order.max_of_succ_le u_1
Order.succ_le_of_lt u_1
OrderBot.bddBelow 0
OrderBot.bddBelow u_1
OrderBot.toBot 0
OrderBot.toBot u
OrderDual u_4
OrderDual u_6
OrderDual u_8
OrderDual.addLeftMono u
OrderDual.infSet u_8
OrderDual.instGeneralizedHeytingAlgebra u_2
OrderDual.instNoZeroDivisors u_1
OrderDual.instNonempty u
OrderDual.instNonempty u_3
OrderDual.instNontrivial u
OrderDual.instOrderBotOfOrderTop u_6
OrderDual.instPartialOrder u_6
OrderDual.instPreorder u_3
OrderDual.instPreorder u_4
OrderDual.instSemigroupWithZero u_1
OrderDual.isDirected_le u
OrderDual.isDirected_le u_3
OrderDual.noBotOrder u_4
OrderDual.noTopOrder u_2
OrderHom.instFunLike._proof_1 u_2 u_3
OrderIso.addLeft._proof_1 u_1
OrderIso.continuous 0 0
OrderIso.ext u_1 u_2
OrderIso.le_symm_apply u_2 u_3
OrderIso.symm_apply_le u_2 u_6
OrderTop u_6
OrderTop.toTop u_2
OreLocalization.instCommRing u_1
OreLocalization.numeratorRingHom._proof_1 u_1
OreLocalization.numeratorRingHom._proof_2 u_1
OreLocalization.oreDiv_add_char u_1 u_2
OreLocalization.oreSetComm._proof_2 u_1
Orthonormal.inner_left_fintype u_1 u_3 u_2
PEquiv.eq_some_iff u_1 u_2
PEquiv.eq_some_iff u_2 u_3
PSigma.casesOn 0+ 0+ 0
PSigma.casesOn 0+ 0+ 0+
PSigma.casesOn u+ u+ u+
Padic.limSeq._proof_1
Padic.valuation
PadicSeq.not_equiv_zero_const_of_nonzero
PartialOrder u_6
PerfectRing.one u_1
PerfectRing.one u_2
Pi.Function.module u_1 u_3 u_3
Pi.Function.module u_3 u_1 u_1
Pi.addCommMonoid 0 0
Pi.addCommMonoid u_1 u_3
Pi.addCommMonoid u_3 u_1
Pi.addMonoid u_2 0
Pi.basisFun_repr 0 0
Pi.basisFun_repr 0 u_1
Pi.commRing 0 u_2
Pi.commRing u_2 u_2
Pi.commRing u_2 v
Pi.commRing u_3 0
Pi.commRing u_3 u_3
Pi.commRing w u
Pi.continuousAdd u_1 0
Pi.distrib._proof_1 u_1 u_2
Pi.distrib._proof_2 u_1 u_2
Pi.instIsBoundedSMul u_1 u_3 u_2
Pi.instSubsingleton u_1+ 0+
Pi.instSubsingleton u_1+ u_1+
Pi.instZero u_1 u_4
Pi.mulAction 0 0+ 0
Pi.mulAction 0+ 0 0
Pi.nonAssocSemiring 0 u_1
Pi.semiring 0 0
Pi.single_eq_of_ne 0 0
Pi.single_eq_of_ne u_1 u_2
Pi.single_eq_of_ne u_1 u_4
Pi.single_eq_of_ne u_1 u_5
Pi.single_eq_of_ne u_1 u_6
Pi.single_eq_same 0 0
Pi.single_eq_same u_1 u_2
Pi.single_zero u_1 u_2
Pi.smulZeroClass u_1 u_2 u_3
Pi.subNegMonoid 0 0
Pi.uniformSpace u_1,u_2^ u_3
Pi.uniformSpace u_2 u_1
Pi.uniqueOfIsEmpty 0+ 0+
Pi.uniqueOfIsEmpty._proof_1 0+ 0+
PiLp.norm_eq_of_L2 u_8 u_7
PiLp.norm_eq_sum u_1 u_2
PiLp.norm_eq_sum u_3 u_2
PointedCone._proof_1 u_2
Polynomial.C w
Polynomial.C_1 0
Polynomial.C_add u
Polynomial.C_add u_1
Polynomial.C_eq_natCast 0
Polynomial.C_eq_zero u
Polynomial.C_mul v
Polynomial.C_mul' u
Polynomial.C_ne_zero u
Polynomial.C_ne_zero u_1
Polynomial.C_ne_zero u_5
Polynomial.C_neg v
Polynomial.C_sub u
Polynomial.C_sub u_3
Polynomial.Monic.eq_one_of_isUnit u
Polynomial.Monic.leadingCoeff v
Polynomial.Nontrivial.of_polynomial_ne u_1
Polynomial.Splits.zero u
Polynomial.X w
Polynomial.X.eq_1 u_1
Polynomial.X_mul u
Polynomial.aeval 0 0
Polynomial.aevalEquiv._proof_1 u_1 u_2
Polynomial.aeval_X_pow 0 0
Polynomial.aeval_add u_1 u_2
Polynomial.aeval_dvd u_1 u_2
Polynomial.aeval_eq_zero_of_mem_rootSet u_1 w
Polynomial.aeval_map_algebraMap u_2 u_1 u_1
Polynomial.aeval_modByMonic_eq_self_of_root u_1 u_2
Polynomial.aeval_mul u v
Polynomial.aeval_mul u_1 u_3
Polynomial.aeval_mul u_3 u_2
Polynomial.aeval_mul u_4 u_5
Polynomial.aeval_mul u_5 u_5
Polynomial.aeval_sub u v
Polynomial.aeval_sub u_3 u_2
Polynomial.aeval_zero u_3 u_2
Polynomial.aeval_zero u_3 u_6
Polynomial.algEquivOfCompEqX._proof_4 u_1
Polynomial.coeff 0
Polynomial.coeff_C_mul_X_pow v
Polynomial.coeff_C_of_ne_zero u
Polynomial.coeff_X_of_ne_one u
Polynomial.coeff_expand_mul u
Polynomial.coeff_mul_X_zero u
Polynomial.coeff_natDegree u_1
Polynomial.coeff_ne_zero_of_eq_degree u
Polynomial.coeff_ne_zero_of_eq_degree u_1
Polynomial.coeff_reflect u_1
Polynomial.coeff_toSubring u_1
Polynomial.commSemiring._proof_1 u
Polynomial.degree u
Polynomial.degree_C_mul u
Polynomial.degree_X_pow_le u
Polynomial.degree_eq_bot u
Polynomial.degree_eq_iff_natDegree_eq u_1
Polynomial.degree_eq_natDegree u
Polynomial.degree_eq_of_le_of_coeff_ne_zero u
Polynomial.degree_le_natDegree u_5
Polynomial.degree_monomial u
Polynomial.degree_ne_bot u_3
Polynomial.degree_ne_bot u_4
Polynomial.degree_ne_bot v
Polynomial.derivative_of_natDegree_zero u
Polynomial.derivative_sub 0
Polynomial.divByMonic_eq_of_not_monic u
Polynomial.divModByMonicAux.eq_def u_1
Polynomial.eval_C u_2
Polynomial.eval₂AlgHom._proof_1 u_1 u_2 u_3
Polynomial.eval₂AlgHom._proof_1 u_2 u_1 u_3
Polynomial.eval₂AlgHom._proof_1 u_2 z u
Polynomial.eval₂AlgHom._proof_1 u_3 u_1 u_1
Polynomial.eval₂AlgHom._proof_1 u_3 u_2 u_4
Polynomial.eval₂AlgHom._proof_1 u₁ w v
Polynomial.eval₂AlgHom._proof_1 w v u
Polynomial.eval₂_at_apply u v
Polynomial.instOne 0
Polynomial.leadingCoeff_C_mul_X_pow u
Polynomial.leadingCoeff_expand u
Polynomial.leadingCoeff_ne_zero u_1
Polynomial.leadingCoeff_ne_zero u_5
Polynomial.lt_natDegree_of_mem_eraseLead_support u_1
Polynomial.map_eq_zero_iff u v
Polynomial.mem_roots'._simp_1 v
Polynomial.modByMonic_eq_of_not_monic u
Polynomial.modByMonic_eq_zero_iff_dvd u_1
Polynomial.monic_X u
Polynomial.monic_X_add_C v
Polynomial.monic_X_pow_add_C u
Polynomial.monic_X_sub_C w
Polynomial.natDegree 0
Polynomial.natDegree_X_sub_C u
Polynomial.natDegree_eq_of_degree_eq u u
Polynomial.natDegree_eq_of_degree_eq v u
Polynomial.natDegree_eq_of_le_of_coeff_ne_zero v
Polynomial.natDegree_eq_zero_iff_degree_le_zero u
Polynomial.natDegree_le_natDegree u u
Polynomial.natDegree_le_of_degree_le u
Polynomial.natDegree_lt_natDegree u_1 u_1
Polynomial.natDegree_map_eq_of_injective u v
Polynomial.natDegree_mem_support_of_nonzero v
Polynomial.natDegree_pos_iff_degree_pos u
Polynomial.natDegree_zero u
Polynomial.notMem_support_iff u_1
Polynomial.reflect_C_mul u_1
Polynomial.rootMultiplicity u_2
Polynomial.rootMultiplicity_C u
Polynomial.semiring._proof_14 u_1
Polynomial.semiring._proof_15 u_1
Polynomial.smul_eq_C_mul u
Polynomial.sum_zero_index u u
Polynomial.support v
Polynomial.support_nonempty u
Polynomial.toFinsupp u
Polynomial.toFinsupp u_1
Polynomial.zero_le_degree_iff u
PosMulReflectLE.toPosMulReflectLT u_4
PosMulReflectLT u_1
PosMulReflectLT.toContravariantClass u_1
PosMulStrictMono.toPosMulMono 0
PosMulStrictMono.toPosMulReflectLE u_4
PowerBasis.basis_eq_pow u_3 u_2
PowerBasis.lift._proof_3 0 0
PreInnerProductSpace.Core.re_inner_nonneg u_1 u_2
PreTilt u_1
PreTilt.instCommRing u_1
Preorder u_4
Preorder.topology._proof_3 u
Prime.dvd_pow_iff_dvd 0
Prime.irreducible 0
Prime.ne_zero u_1
Prime.ne_zero u_2
Prime.not_isUnit u_1
PrincipalIdealRing.isNoetherianRing u_2
Prod u_1 u_1,u_2^
Prod u_2 u_2
Prod.Lex.lt_iff u_2 u_1
Prod.ext u u
Prod.ext u_2 u_2
Prod.ext u_2 u_3
Prod.ext u_3 u_4
Prod.ext u_3 u_5
Prod.ext u_5 u_3
Prod.ext v w
Prod.fst u_1 u_2,u_3^
Prod.fst u_1 u_3,u_2^
Prod.fst_mul_snd u_3 u_4
Prod.instAddCommMonoid._proof_1 u_1 u_2
Prod.instAddCommMonoid._proof_2 u_1 u_2
Prod.instAddGroup._proof_1 u_1 u_2
Prod.instAddMonoid._proof_1 u_1 u_2
Prod.instAddMonoid._proof_2 u_1 u_2
Prod.instAddMonoid._proof_4 u_1 u_2
Prod.instAddMonoid._proof_5 u_1 u_2
Prod.instAddSemigroup._proof_1 u_1 u_2
Prod.instAddZeroClass u_4 u_8
Prod.instAddZeroClass._proof_1 u_1 u_2
Prod.instAddZeroClass._proof_2 u_1 u_2
Prod.instNeg 0 0
Prod.mk.eta u_2 u_1
Prod.mk.eta u_2 u_3
Prod.mk.inj u v
Prod.mk.injEq 0 0
Prod.mk.injEq u v
Prod.mk.injEq u_1 u_2
Prod.mk_add_mk u_7 u_8
Prod.mk_eq_zero._simp_1 u_3 u_4
Prod.mk_right_injective 0 0
Prod.snd u_1,u_2^ u_3
Prod.subNegMonoid._proof_1 u_1 u_2
Prod.subNegMonoid._proof_2 u_1 u_2
Prod.subNegMonoid._proof_3 u_1 u_2
Prod.subNegMonoid._proof_4 u_1 u_2
Prod.swap_injective u_1 u_2
PseudoEMetricSpace.edist_comm u_1
PseudoMetricSpace u_1
PseudoMetricSpace.cobounded_sets u_1,u_2^,u_3^
PseudoMetricSpace.ext u_3
PseudoMetricSpace.toDist u_1,u_4^
PseudoMetricSpace.toDist u_3
PseudoMetricSpace.toPseudoEMetricSpace u_3
PseudoMetricSpace.toUniformSpace u_3
Quotient.decidableEq 0+
QuotientAddGroup.kerLift._proof_2 u v
QuotientAddGroup.kerLift._proof_2 u_2 u_1
QuotientAddGroup.kerLift._proof_2 u_2 u_3
QuotientAddGroup.kerLift._proof_2 u_4 u_6
QuotientAddGroup.leftRel_apply u_1
QuotientAddGroup.subsingleton_iff u
RCLike u_2
RCLike.charZero_rclike u_2
RCLike.conj_eq_iff_im u_1
RCLike.ext_iff u_1
RCLike.innerProductSpace 0
RCLike.lt_iff_re_im u_1
RCLike.ofReal_inj v
RCLike.ofReal_mul u_1
RCLike.ofReal_ne_zero u_1
RCLike.ofReal_neg u_1
RCLike.ofReal_one u_1
RCLike.ofReal_pow u_1
RCLike.ofReal_zero u_1
RCLike.ofReal_zero v
RCLike.toDenselyNormedField u_2
RCLike.zero_re u_2
Rat.addMonoid
Rat.add_zero
Rat.cast_le._simp_1 u_2
Rat.cast_le_natCast u_2
Rat.cast_ne_zero 0
Rat.cast_neg 0
Rat.cast_pos_of_pos 0
Rat.cast_pos_of_pos u_1
Rat.coe_int_num_of_den_eq_one
Rat.commGroupWithZero._proof_6
Rat.denseRange_cast 0
Rat.divInt._proof_1
Rat.divInt_add_divInt
Rat.divInt_mul_left
Rat.divInt_mul_right
Rat.instDiv
Rat.instIsOrderedAddMonoid
Rat.instPosMulMono
Rat.instSup
Rat.intCast_inj._simp_1
Rat.isDomain
Rat.le_trans
Rat.mk'.congr_simp
Rat.mkRat_nonneg
Rat.mul._proof_2
Rat.mul_nonneg
Rat.mul_one
Rat.natCast_lt_cast._simp_1 u_2
Rat.normalize._proof_2
Rat.normalize_eq_mkRat
Rat.normalize_eq_zero._simp_1
Rat.numberField
Rat.pow_def._proof_1
Rat.pow_def._proof_2
Real.add_one_le_exp
Real.arcsin._proof_2
Real.arcsin_mem_Icc
Real.arcsin_neg_one
Real.arcsin_one
Real.arcsin_sin'
Real.arctan_zero
Real.cauchy_one
Real.commRing._proof_1
Real.commRing._proof_3
Real.commRing._proof_7
Real.continuous_arcsin
Real.continuous_exp
Real.cos_nonneg_of_mem_Icc
Real.cos_one_le
Real.cos_one_pos
Real.cos_pi_div_three
Real.cosh
Real.denselyNormedField._proof_3
Real.enorm_eq_ofReal
Real.eq_one_of_pos_of_log_eq_zero
Real.eulerMascheroniSeq'
Real.eulerMascheroniSeq'.eq_1
Real.hasStrictDerivAt_tan
Real.iSup_nonneg u_2+
Real.instDistribLattice._proof_4
Real.instDistribLattice._proof_8
Real.le_toNNReal_iff_coe_le
Real.log_lt_iff_lt_exp
Real.log_lt_log_iff
Real.log_nonneg_iff
Real.log_pos_iff
Real.log_pow
Real.logb_div
Real.logb_lt_logb_iff
Real.measurable_exp
Real.metricSpace
Real.mul_iSup_of_nonneg 0+
Real.mul_iSup_of_nonneg u_1+
Real.mul_rpow
Real.negMulLog_one
Real.negMulLog_zero
Real.norm_of_nonneg
Real.normedCommRing._proof_15
Real.normedField._proof_15
Real.normedField._proof_7
Real.one_half_lt_eulerMascheroniConstant
Real.one_le_pi_div_two
Real.one_sub_sq_div_two_lt_cos
Real.pi_div_two_le_two
Real.pi_le_four
Real.pseudoMetricSpace._proof_5
Real.ratCast_lt
Real.rpow_add
Real.rpow_eq_zero._simp_1
Real.rpow_le_rpow_iff
Real.sInf_empty
Real.sin_nonneg_of_nonneg_of_le_pi
Real.sin_pi
Real.sin_pi_div_six
Real.sin_pos_of_pos_of_lt_pi
Real.sqrt.eq_1
Real.sqrt_eq_iff_mul_self_eq
Real.sqrt_eq_zero
Real.sqrt_eq_zero'
Real.sqrt_inj
Real.sqrt_le_sqrt
Real.sqrt_nonneg
Real.sqrt_one
Real.sqrt_pos
Real.strictMono_rpow_of_base_gt_one
Real.tan_zero
Real.tendsto_exp_atTop
Real.tendsto_tan_neg_pi_div_two
Real.tendsto_tan_pi_div_two
Real.toNNReal
RelEmbedding.map_rel_iff' u_2 u_1
RelEmbedding.natLT._proof_1 u
Ring u_1
Ring.HasFiniteQuotients.finiteQuotient u_3
Ring.isField_iff_maximal_bot u_4
Ring.toNonAssocRing._proof_1 u_1
Ring.toNonAssocRing._proof_4 u
Ring.toNonAssocRing._proof_4 u_2
RingCon.instCompleteLattice._proof_10 u_11
RingCon.instCompleteLattice._proof_10 u_2,u_5^
RingCon.instCompleteLattice._proof_10 v₂
RingCon.instCompleteLattice._proof_9 u_5
RingHom u_1 u_2
RingHom w w
RingHom.comp u u_1,u^ v
RingHom.congr_arg u u
RingHom.congr_arg u_2 u_2
RingHom.congr_fun 0 u_3
RingHom.ext_int u_3
RingHom.id._proof_2 u_1
RingHom.instFunLike u_1 u_2
RingHom.instFunLike w w
RingHom.instFunLike._proof_1 u u
RingHom.instFunLike._proof_1 u_1 u_2
RingHom.instRingHomClass u u,u_1^
RingHom.instRingHomClass u_4 u_3
RingHom.isUnit_map u u
RingHom.kerLift._proof_3 u_2 u_3
RingHom.mapMatrix._proof_1 0 0 0
RingHom.map_add u u,u_1^
RingHom.map_add u v
RingHom.map_add u_1 u_3
RingHom.map_add u_1,u_4^ u_1,u_5^
RingHom.map_add u_1,v^ v
RingHom.map_add u_2,u_4^ u_2,u_5^
RingHom.map_add u_3 u_1
RingHom.map_add u_3 u_3
RingHom.map_add v u_2
RingHom.map_mul u u_1
RingHom.map_mul u v
RingHom.map_mul u_1 0
RingHom.map_mul u_1,u_4^ u_1,u_5^
RingHom.map_mul u_1,v^ v
RingHom.map_mul u_2,u_4^ u_2,u_5^
RingHom.map_mul u_3 0
RingHom.map_mul u_3 u_4
RingHom.map_mul v u_2
RingHom.map_mul v w
RingHom.map_one u u
RingHom.map_one u_2 u_2,u_3^
RingHom.map_one u_2 u_4
RingHom.map_one u_3 u_2
RingHom.map_one u_3 u_2,u_3^
RingHom.map_one u_3 u_3
RingHom.map_one u_3 u_4
RingHom.map_one u_4 u_3
RingHom.map_pow 0 u_2
RingHom.map_pow u u
RingHom.map_pow u u,u_1^
RingHom.map_pow u u_1
RingHom.map_pow u_1 u_3
RingHom.map_pow u_1,u_3^ u_1,u_4^
RingHom.map_pow u_3 u_3
RingHom.map_zero 0 u_1
RingHom.map_zero u u,u_1^
RingHom.map_zero u u_1
RingHom.map_zero u w
RingHom.map_zero u_1 u_4
RingHom.map_zero u_3 u_1
RingHom.map_zero u_3 u_2,u_3^
RingHom.map_zero u_3 u_3
RingHom.map_zero u_5 u_5
RingHom.map_zero' u_2 u_3
RingHom.toAddMonoidHom u_1 u_3
RingHom.toMonoidHom u_2 u_3
RingHom.toNonUnitalRingHom u_2 u_3
RingHom.toNonUnitalRingHom u_3 u_4
RingHomClass.toAddMonoidHomClass u,u_1^,v^ u,u_1^ v
RingHomClass.toAddMonoidHomClass u,v^ u v
RingHomClass.toAddMonoidHomClass u_1 u_2 u_3
RingHomClass.toAddMonoidHomClass u_1,u_2^ u_1 u_2
RingHomClass.toAddMonoidHomClass u_1,u_3^ u_3 u_1
RingHomClass.toAddMonoidHomClass u_2,u_3^ u_2 u_3
RingHomClass.toAddMonoidHomClass u_2,u_3^ u_3 u_2
RingHomClass.toAddMonoidHomClass u_2,u_5^ u_5 u_2
RingHomClass.toMonoidHomClass 0 0 0
RingHomClass.toMonoidHomClass u_1 u_2 u_3
RingHomClass.toMonoidHomClass u_2,u_3^ u_3 u_2
RingHomClass.toMonoidHomClass u_5 u_3 u_4
RingHomClass.toMonoidWithZeroHomClass 0 0 0
RingHomClass.toMonoidWithZeroHomClass u_1,u_3^ u_1 u_3
RingHomClass.toMonoidWithZeroHomClass u_3,u_4^ u_4 u_3
RingHomClass.toRingHom._proof_1 u_1 0 u_2
RingHomClass.toRingHom._proof_1 u_1,u_2^ u_2 u_1
RingHomClass.toRingHom._proof_1 u_1,u_2^,u_3^ u_1,u_3^ u_2,u_3^
RingHomClass.toRingHom._proof_1 u_1,u_4^ u_4 u_1
RingHomClass.toRingHom._proof_1 u_2 u_2 u_2
RingHomClass.toRingHom._proof_1 u_2,u_3^ u_3 u_2
RingHomClass.toRingHom._proof_1 u_3 u_3 u_3
RingHomClass.toRingHom._proof_1 u_5 0 u_3
RingHomClass.toRingHom._proof_1 u_6,u_7^ u_6 u_7
RingHomCompTriple.comp_eq u u u
RingHomCompTriple.right_ids u_9 u_6
RingHomSurjective.ids u_1
RingHomSurjective.ids u_2
RingNorm.funLike._proof_1 u_1
RingNormClass.mk u_1 u_2 u_3
RingSeminorm.funLike._proof_1 u_1
RingSeminorm.ne_zero_iff u_2
SDiff.sdiff 0
SMul u_1 u_2
SMul u_2 u_3
SMulCommClass.smul_comm u_2 0 u_1
SMulCommClass.smul_comm u_2 u_2 u_2,u_3^
SMulCommClass.symm u_4 u_6 u_1
SMulCommClass.symm u_6 u_4 u_1
SMulZeroClass.toSMul u_2 u_1,u_4^
SMulZeroClass.toSMul u_3 u_2
SProd.sprod 0 0 0
SProd.sprod u v v,u^
SemiconjBy.mul_right u_1
SemiconjBy.one_left u
SemiconjBy.one_right u_1
SemiconjBy.one_right u_2
SemiconjBy.pow_right u_2
Semifield.toDivisionSemiring u_5
Semifield.toNontrivial u_1
Semifield.toNontrivial u_2
Semigroup.to_isLawfulIdentity 0
SemigroupAction.toSMul 0 0+
SemigroupAction.toSMul u_1 u_7
SemigroupAction.toSMul u_2 u_7
SemigroupAction.toSMul v w
SemigroupWithZero u_1
SemigroupWithZero.toSemigroup u
SemilatticeInf.ofIsGLB._proof_3 u_1
SemilatticeSup.instIsDirectedOrder u_1
SemilatticeSup.instIsDirectedOrder u_4
SemilatticeSup.toMax u
SemilatticeSup.toPartialOrder 0+
SemilatticeSup.toPartialOrder u
SemilinearEquivClass.instSemilinearMapClass u_1 u_1 u_3 u_1,u_2^ u_1,u_2^,u_3^
SemilinearEquivClass.instSemilinearMapClass u_1 u_2 u_4 u_5 u_8
SemilinearEquivClass.instSemilinearMapClass u_2 u_3 u_4 u_5 u_1
SemilinearEquivClass.toAddEquivClass 0 0 0 0 0
SemilinearEquivClass.toAddEquivClass u_1 0 0 u_1 u_1
SemilinearEquivClass.toAddEquivClass u_1,u_2^,u_3^ u_1 u_1 u_3 u_1,u_2^
SemilinearEquivClass.toAddEquivClass u_1,u_3^,u_4^ u_3 u_3 u_1,u_3^ u_4
SemilinearEquivClass.toAddEquivClass u_11,u_12^,u_7^ u_11 u_11 u_12 u_11,u_7^
SemilinearEquivClass.toAddEquivClass u_2,u_8^ u_7 u_4 u_8 u_2
SemilinearEquivClass.toAddEquivClass u_3,u_5^ u_1 u_2 u_3 u_5
SemilinearEquivClass.toAddEquivClass u_3,u_5^ u_2 u_1 u_5 u_3
SemilinearMapClass.distribMulActionSemiHomClass u_1 u_1 u_3 u_1,u_2^ u_1,u_2^,u_3^
Seminorm.instOrderBot._proof_1 u_1 u_6
Seminorm.mem_ball_zero u_1 u_6
SeminormedAddCommGroup.toIsTopologicalAddGroup u_1
SeminormedAddCommGroup.toIsTopologicalAddGroup u_2,u_3^
SeminormedAddCommGroup.toNorm u_1
SeminormedAddCommGroup.toNorm u_5
SeminormedAddCommGroup.toPseudoMetricSpace u_1,u_4^
SeminormedAddCommGroup.toSeminormedAddGroup u_3
SeminormedAddCommGroup.toSeminormedAddGroup u_6
SeminormedAddGroup.toAddGroup u_5
SeminormedAddGroup.toContinuousENorm u_2
SeminormedAddGroup.toNorm u_2
SeminormedAddGroup.toNorm u_3
SeminormedAddGroup.toNorm u_4
SeminormedAddGroup.toPseudoMetricSpace 0
SeminormedAddGroup.toPseudoMetricSpace u_2
SeminormedAddGroup.toPseudoMetricSpace u_3
SeminormedCommRing.toCommRing 0
SeminormedCommRing.toNonUnitalSeminormedCommRing u_3
SeminormedCommRing.toSeminormedRing u_1
SeminormedRing.toRing u_3
Semiring.left_distrib u
Semiring.mul_zero 0
Semiring.natCast_succ u_2
Semiring.natCast_succ u_4
Semiring.toAddCommMonoid u_1+
Semiring.toModule._proof_1 u,u_1^
Semiring.toModule._proof_1 v
Semiring.toModule._proof_2 0
Semiring.toModule._proof_2 u,u_1^
Semiring.toMonoid u
Semiring.toNonAssocSemiring uA
Semiring.toNonUnitalSemiring u
Semiring.zero_mul u
Semiring.zero_mul u_1
SeparatedNhds.disjoint_nhdsSet u_1
SeparationQuotient.instNormedSpace._proof_1 u_4
SeparationQuotient.instNormedSpace._proof_3 u_1 u_4
Set.Countable u_1
Set.Countable v
Set.Countable.exists_surjective u
Set.Countable.exists_surjective v
Set.Countable.measurableSet u_1
Set.Countable.to_subtype u_5
Set.Finite u
Set.Finite u_2
Set.Finite.bddAbove u
Set.Finite.countable u_1
Set.Finite.encard_lt_top u_1
Set.Finite.eventually_cofinite_notMem 0
Set.Finite.exists_finset_coe 0
Set.Finite.exists_finset_coe u_2
Set.Finite.exists_finset_coe u_4
Set.Finite.image u u
Set.Finite.image u_3 u_2
Set.Finite.inter_of_right u_1
Set.Finite.interior_biInter u u_1
Set.Finite.isBounded u_2
Set.Finite.measurableSet u_1
Set.Finite.mem_toFinset u_1
Set.Finite.subset u_1
Set.Finite.toFinset 0
Set.Finite.to_subtype 0
Set.Finite.to_subtype v
Set.Icc 0
Set.IccExtend_of_mem 0 0
Set.Icc_eq_empty_of_lt u_1
Set.Icc_eq_empty_of_lt u_3
Set.Ici u_1
Set.Ici_bot u_1
Set.Ici_inter_Ici u_1
Set.Ico_insert_right u_1
Set.Ico_insert_right u_2
Set.Iic_bot u_1
Set.Iio_subset_Iic 0
Set.Infinite.to_subtype u
Set.Infinite.to_subtype u_4
Set.InjOn u_1 u_2
Set.InjOn.injective u v
Set.Ioc 0
Set.Ioc_subset_Iic_self 0
Set.Ioc_subset_Ioi_self 0
Set.Ioi_subset_Ici_self 0
Set.Ioi_subset_Ioi u_1
Set.MapsTo.image_subset u v
Set.MapsTo.image_subset u_1,u_2^ u_1,u_3^
Set.Nonempty.fst u_1 u_2
Set.Nonempty.image u_1 u_2
Set.Nonempty.image u_1,u_3^ u_3
Set.Nonempty.image u_2 u_1
Set.Nonempty.snd u_1 u_2
Set.Nonempty.to_subtype u_2
Set.PairwiseDisjoint u_1 u_2
Set.Subset.antisymm u
Set.Subset.antisymm u_1
Set.Subset.rfl u
Set.Subset.rfl u_3
Set.Subsingleton.anti u_1
Set.Subsingleton.eq_singleton_of_mem u
Set.Subsingleton.finite u_1
Set.SurjOn u_1 u_2
Set.SurjOn.image_eq_of_mapsTo 0 0
Set.addActionSet._proof_2 u_1 u_2
Set.addActionSet._proof_3 u_1 u_2
Set.addMonoid._proof_1 u_1
Set.addMonoid._proof_2 u_1
Set.addSemigroup._proof_1 u_1
Set.addZeroClass._proof_1 u_1
Set.addZeroClass._proof_2 u_1
Set.add_subset_add_left u_2
Set.biInter_range u_3 u_3 u_4
Set.biInter_subset_of_mem u_1 u_1
Set.biUnion_range u_2 u_1 u_1+
Set.biUnion_range u_2 u_2 u_5
Set.biUnion_range u_3 u_1 u_2+
Set.commSemigroup._proof_1 u_1
Set.compl_iUnion₂ u_2 u_1+ 0
Set.compl_subset_comm u_2
Set.encard_eq_zero u_2
Set.eq_empty_of_subset_empty w
Set.eq_of_subset_of_subset w
Set.eq_univ_of_forall u_7
Set.eq_univ_of_subset u
Set.ext u_1,u_2^
Set.ext_iff u_1
Set.finite_empty u
Set.finite_empty u_1
Set.finite_singleton u
Set.finite_singleton u_1
Set.finite_univ u_1
Set.fintypeImage._proof_1 v u
Set.fst_image_prod_subset u_1 u_2
Set.iInter_comm u_1 u_4 0
Set.iInter_comm u_1 u_4 u_5
Set.iInter_comm u_2 u_4 u_1+
Set.iInter_ofPred u_2 u_4
Set.iInter_subset u_2 0
Set.iInter₂_subset_of_subset u_2 u_2+ 0
Set.iUnion_comm u_1 u_4 0
Set.iUnion_comm u_1 u_4 u_5
Set.iUnion_congr u_1 u_5+
Set.iUnion_empty u_1 0
Set.iUnion_of_empty u_1 u_6+
Set.iUnion_subset u 0+
Set.iUnion₂_subset_iUnion u_1 u_3+ 0
Set.image 0 0
Set.image u_2 u_2
Set.image2_vadd u_1 u_2
Set.image_add_left' u_1
Set.image_id 0+
Set.image_inter_support_eq u_1 u_2 u_3
Set.image_inv_eq_inv u_2
Set.image_mul_left_Icc' 0
Set.image_preimage_eq_of_subset u_1 u_2
Set.image_preimage_eq_of_subset u_3 u_2
Set.image_preimage_subset u_5 u_6
Set.image_sdiff u_1 u_2
Set.image_univ_of_surjective u_1 u_2
Set.indicator_apply_eq_self u_1 u_3
Set.indicator_apply_eq_zero u_1 u_3
Set.indicator_eq_self u_1 u_3
Set.indicator_image u_1 u_1 0
Set.indicator_le_indicator_of_subset u_1 0
Set.indicator_of_mem u_1 0
Set.indicator_preimage_of_notMem u_1 u_2
Set.indicator_support u_1 u_3
Set.injOn_of_injective u_1 u_2
Set.instBoundedOrder u_2
Set.instLE u
Set.instMembership u
Set.inter_assoc u_1
Set.inter_comm ua
Set.inter_eq_self_of_subset_left 0
Set.inter_eq_self_of_subset_left u
Set.inter_eq_self_of_subset_left u_2
Set.inter_eq_self_of_subset_right 0
Set.inter_iUnion₂ u_2 u_1+ 0
Set.inter_subset_left w
Set.inv_Ioo_0_right u_1
Set.involutiveInv._proof_2 u_1
Set.isEmpty_coe_sort u_1
Set.left_mem_Icc u_1
Set.left_mem_Icc u_3
Set.mapsTo_image 0 0
Set.mapsTo_image u v
Set.mem_Ico._simp_1 u_1
Set.mem_Iic._simp_2 u
Set.mem_Iic._simp_2 v
Set.mem_Ioc._simp_1 u_1
Set.mem_biUnion 0 0
Set.mem_biUnion u_1 u_1
Set.mem_compl 0
Set.mem_empty_iff_false._simp_1 u_1
Set.mem_iUnion._simp_1 u_1 0
Set.mem_iUnion._simp_1 u_1 u_2+
Set.mem_iUnion_of_mem u u_1
Set.mem_iUnion_of_mem u,v^ u+
Set.mem_iUnion_of_mem u_1 0+
Set.mem_iUnion_of_mem u_4 u_5+
Set.mem_image._simp_1 u_1 u_2
Set.mem_image2_of_mem u_3 u_4 u_3,u_4^
Set.mem_image_of_mem u_1 u_1
Set.mem_insert u
Set.mem_insert u_7
Set.mem_insert_of_mem 0
Set.mem_mul u_2
Set.mem_neg u_2
Set.mem_ordConnectedComponent_ordConnectedProj u_1
Set.mem_preimage._simp_1 u v
Set.mem_range._simp_1 u_1 u_3+
Set.mem_range_self u_1 0+,u_4^
Set.mem_range_self u_1 u_1+
Set.mem_range_self u_1 u_2+
Set.mem_range_self u_1 u_4
Set.mem_range_self u_4 u_2+
Set.mem_singleton 0
Set.mem_singleton u_1
Set.mem_singleton u_2
Set.mem_singleton u_3
Set.mem_singleton v
Set.mem_union_left 0
Set.mem_union_left u_2
Set.mem_union_left u_4
Set.mem_univ u
Set.mem_univ u_1
Set.monoid._proof_2 u_2
Set.monoid._proof_2 u_3
Set.mulIndicator_inter_mulSupport u_1 u_3
Set.mulIndicator_mulIndicator u_1 u_3
Set.mul_subset_mul_right 0+
Set.ncard_eq_toFinset_card 0
Set.neg_subset u_2
Set.neg_subset_neg u_2
Set.nonempty_of_mem 0
Set.nonempty_of_mem u_6
Set.notMem_empty u_7
Set.not_finite._simp_1 u_2
Set.not_subset u_1
Set.ordConnected_Ioo 0
Set.ordConnected_iff_uIcc_subset u_1
Set.preimage u_1 u_3
Set.preimage u_1 u_4
Set.preimage u_3 u_1
Set.preimage_const_mul_Ioo_of_neg 0
Set.preimage_const_mul_Ioo₀ 0
Set.preimage_const_of_notMem u_1 u_3
Set.preimage_eq_iff_eq_image u_3 u_3
Set.preimage_iUnion₂ u_1 u_2 u_2+ 0
Set.preimage_image_eq u v
Set.preimage_image_eq u_1 u_1,u_2^
Set.preimage_image_eq u_2 u_1,u_2^
Set.preimage_smul u_2 u_3
Set.range v'+ v'+
Set.range v+ v+
Set.range_nonempty_iff_nonempty u_1 u_2+
Set.right_mem_Icc u_1
Set.sdiff_eq u_1
Set.sdiff_eq u_2
Set.sdiff_eq u_3
Set.sdiff_self u_1
Set.sdiff_subset_sdiff_left u_2
Set.sdiff_subset_sdiff_right u
Set.sdiff_subset_sdiff_right u_1
Set.sdiff_union_of_subset u_1
Set.self_mem_Ici 0
Set.self_notMem_Iio u_1
Set.singleton_zero u_2
Set.snd_image_prod_subset u_1 u_2
Set.subset_biUnion_of_mem u_1 u_1
Set.subset_biUnion_of_mem v u
Set.subset_iUnion_of_subset u_1 0+
Set.subset_sdiff_union u_1
Set.subset_union_left._simp_1 u_1
Set.subset_union_right u_1
Set.subset_union_right u_2
Set.subset_union_right._simp_1 u_1
Set.subset_univ u_2
Set.subsingleton_univ u
Set.subtractionMonoid._proof_6 w
Set.support_indicator u_1 u_3
Set.surjOn_image 0 0
Set.toFinite 0
Set.toFinset_card u
Set.union_eq_self_of_subset_right u_1
Set.uniqueEmpty u
Set.uniqueEmpty._proof_1 u_1
Set.univ u
Set.univ_inter u
Set.zero_smul_set u_1 u_2
SetCoe.forall u
SetLike.coe_mem u_3 u_3
SetLike.coe_set_eq u_1 u_2
SetLike.ext'_iff u u
SetLike.instMembership u_4 u_4
SetLike.mem_coe._simp_1 u_1 u_1
SetRel.mem_preimage._simp_1 u_1 u_2
Setoid.ker._proof_1 0 0
Setoid.ker._proof_1 u_1 u_2
Setoid.mk.congr_simp u_1+
Setoid.refl u_2+
Setoid.refl' 0
ShortFLT.Arith.down_le
ShortFLT.Arith.mul_inv_mul u_1
ShortFLT.Arith.oring 0
ShortFLT.Arith.ring u,w^
ShortFLT.Arith.ring u_2,v^
ShortFLT.Arith.ring u_9
ShortFLT.Arith.ring z
Sigma u_3 u_6
Sigma u_9 u_7
Sigma.ext 0 u_1
Sigma.ext u_1 u_4
Sigma.ext u_2 u_1
Sigma.ext u_2 u_5
Sigma.fst 0 u_1
Sigma.fst u_3 u_6
Sigma.instFintype u_1 u_3
Sigma.mk.injEq u v
Sigma.mk.injEq u_1 u_4
Sigma.snd 0 u_1
Sigma.snd u_3 u_6
SigmaCompactSpace.isSigmaCompact_univ u_1
SignType.enumList
Singleton.singleton u_3 u_3
Singleton.singleton u_4 u_4
StarAddMonoid.toInvolutiveStar 0
Std.LawfulBCmp.toLawfulBEqCmp 0
Std.LawfulBEqCmp.lawfulEqCmp 0
Std.LawfulIdentity u_1+
Std.LawfulLeftIdentity u_1+ u_1+
Std.Symm.iff u_1
StieltjesFunction.measurableSet_Ioi u_1
StieltjesFunction.measure_Iic 0
StrictMono.lt_iff_lt u_1 u_1
StrictMono.range_inj_of_wellFoundedLT 0 u_1
SubNegMonoid.toAddMonoid u_3
SubNegMonoid.toAddMonoid u_4
SubNegMonoid.toNeg u_2
SubNegMonoid.toNeg v
SubNegZeroMonoid.toNegZeroClass u_5
SubNegZeroMonoid.toNegZeroClass u_6
SubNegZeroMonoid.toNegZeroClass v
Subalgebra u u
Subalgebra.add_mem 0 u_2
Subalgebra.algebra'._proof_2 uA uR
Subalgebra.algebra'._proof_2 u_1 0
Subalgebra.algebra'._proof_2 u_2 0
Subalgebra.algebraMap_mem u_3 u_4
Subalgebra.equivOfEq._proof_2 u_2 u_1
Subalgebra.instMulActionSubtypeMem._proof_1 uA uR
Subalgebra.instMulActionSubtypeMem._proof_1 u_6 u_5
Subalgebra.instUnique u
Subalgebra.map._proof_1 u z u
Subalgebra.map._proof_1 u,u_1^ u_2 u
Subalgebra.map._proof_1 u_1 u_1 0
Subalgebra.map._proof_1 u_1 u_2 w
Subalgebra.map._proof_1 u_1,u_3^ u_2,u_3^ u_3
Subalgebra.map._proof_1 u_2 u_3 u_1
Subalgebra.map._proof_1 u_3 u_1 u_2
Subalgebra.map._proof_1 u_3 u_1 u_4
Subalgebra.map._proof_1 u_3 u_2 u_3
Subalgebra.map._proof_1 u_3 u_4 u_1
Subalgebra.map._proof_1 u_4 u_3 u_3
Subalgebra.map._proof_1 u_6 u_7 u_1
Subalgebra.map._proof_1 u_6 u_7 u_6
Subalgebra.map._proof_1 v u_2 u
Subalgebra.map._proof_1 v v u
Subalgebra.map._proof_1 v w u
Subalgebra.mem_toSubmodule u_4 u_3
Subalgebra.toSubmodule._proof_2 u v
Subfield.inv_mem u
SubfieldClass.toDivisionRing._proof_5 u_1 u_2
SubfieldClass.toSubgroupClass u_2 u_2
Subgroup.inv_mem u_1
Subgroup.inv_subset_closure u_2
Subgroup.mul_mem u_1
Subgroup.subset_closure u_2
Subgroup.toGroup u_1
SubgroupClass.toSubmonoidClass u_2 u_2
Submodule u u
Submodule u_3 u_3
Submodule.FG u u
Submodule.FG u_1 u_6
Submodule.IsPrincipal.span_singleton_generator u u
Submodule.Quotient.instZeroQuotient 0 0
Submodule.addSubgroupClass 0 0
Submodule.add_mem u_2 u_1
Submodule.add_mem u_4 u_5
Submodule.add_mem u_6 u_7
Submodule.eq_starProjection_of_mem_orthogonal u_1 u_2
Submodule.eq_top_of_finrank_eq u v
Submodule.ext u v
Submodule.fg_iff_compact u u
Submodule.hasQuotient u_3 u_3
Submodule.idemSemiring u u
Submodule.instBot u u_1
Submodule.instBot u v
Submodule.instBot u w
Submodule.instBot u_2 u_2
Submodule.instIsTorsionFree u_1 u_2
Submodule.instNontrivial u u
Submodule.instOrderBot u_1 u_2
Submodule.instOrderBot._proof_2 u_2 u_2
Submodule.instOrderBot._proof_2 u_4 u_2
Submodule.instOrderBot._proof_2 v u
Submodule.instOrderBot._proof_2 w u
Submodule.instPartialOrder u_1 u_2
Submodule.isCompl_orthogonal u_1 u_2
Submodule.isScalarTower u_2 u_1 u_1
Submodule.map._proof_2 u 0 0 0
Submodule.map._proof_2 u',u_2^ u_2 u_2 u_2
Submodule.map._proof_2 u,x^ w u u
Submodule.map._proof_2 u_1 u_2 0 0
Submodule.map._proof_2 u_1,u_2^ u_1,u_2^ 0 0
Submodule.map._proof_2 u_1,u_2^ u_1,u_3^ u_1 u_1
Submodule.map._proof_2 u_1,u_2^ u_2 u_1 u_1
Submodule.map._proof_2 u_1,u_3^ u_2,u_3^ u_3 u_3
Submodule.map._proof_2 u_2 0 0 0
Submodule.map._proof_2 u_2 u_1 u_3 u_4
Submodule.map._proof_2 u_2 u_3,u_4^ u_1 u_1
Submodule.map._proof_2 u_2 u_4 u_1 u_1
Submodule.map._proof_2 u_2 u_6 u_3 u_3
Submodule.map._proof_2 u_2,u_3^ u_3 u_2 u_2
Submodule.map._proof_2 u_3 u_4 0 0
Submodule.map._proof_2 u_3 u_4 u u
Submodule.map._proof_2 u_4 u_2,u_3^ u_1 u_1
Submodule.map._proof_2 u_4 u_4 u_1 u_1
Submodule.map._proof_2 u_4 u_5 u_1 u_2
Submodule.map._proof_2 u_5 u_5 u_5 u_5
Submodule.map._proof_2 u_5 u_7 u_2 u_2
Submodule.map._proof_2 u_5 u_9 u_1 u_2
Submodule.map._proof_2 u_8 u_10 u_14 u_14
Submodule.map._proof_2 u_9 u_11 u_8 u_10
Submodule.map._proof_2 v v' u u
Submodule.map_le_iff_le_comap u_1 u_2 u_4 u_5
Submodule.map₂._proof_2 u_2
Submodule.mem_comap._simp_1 u_2 u_2 u_4 u_5
Submodule.mem_comap._simp_1 u_3 u_2 u_4 u_1
Submodule.mem_map_of_mem u_3 u_2 u_4 u_1
Submodule.mem_span_singleton_self._simp_1 u_1 u_2
Submodule.mem_toAddSubmonoid._simp_1 u_1 u_4
Submodule.mem_top u u
Submodule.mul_mem_mul_rev u u
Submodule.pow_succ' u u
Submodule.setLike u_4 u_3
Submodule.smulMemClass u_3 u_1
Submodule.smul_mem u v
Submodule.smul_mem u_1 u_2
Submodule.smul_mem_iff u_3 u_3 u_6
Submodule.smul_mono_left u_1 u_1 u_4
Submodule.smul_of_tower_mem u_5 u_4 u_3
Submodule.smul_starProjection_singleton u_1 u_2
Submodule.span_eq u u
Submodule.span_eq_of_le u_1 u_4
Submodule.span_eq_of_le u_3 u
Submodule.span_eq_of_le u_7 u_4
Submodule.span_image u_1 u_1 u_6 u_5,u_6^
Submodule.starProjection_apply_mem u_1 u_2
Submodule.starProjection_eq_self_iff u_2 u_1
Submodule.sub_mem u_1 u_2
Submodule.sub_projection_mem u_1 u_2
Submodule.toAddSubgroup_eq_top u_1 u_2
Submodule.toAddSubgroup_injective u_4 u_5
Submodule.toAddSubmonoid u_1 u_8
Submodule.toAddSubmonoid u_2 u_1
Submodule.toAddSubmonoid_inj u_2 u_5
Submodule.zero_mem 0 u_1
Submodule.zero_mem u v
Submodule.zero_mem u w
Submodule.zero_mem uR uA
Submodule.zero_mem u_2 u_1
Submodule.zero_mem u_4 u_5
Submodule.zero_mem u_6 u_7
Submonoid.LocalizationMap.lift u_1 u_3 u_2
Submonoid.LocalizationMap.lift₀._proof_1 u_1 u_2 u_3
Submonoid.LocalizationMap.map_zero u_3 u_2
Submonoid.LocalizationMap.mul_inv_right u_1 u_2
Submonoid.LocalizationMap.mul_inv_right u_1 u_3
Submonoid.closure u_2
Submonoid.closure_eq u_1
Submonoid.copy._proof_2 u_1
Submonoid.instBot u
Submonoid.instCompleteLattice._proof_14 u
Submonoid.instTop u_1
Submonoid.mem_bot u
Submonoid.mem_closure_of_mem u_2
Submonoid.mul_mem u_2,u_5^
Submonoid.mul_mem u_4
Submonoid.one_mem u_4
Submonoid.one_mem u_5
Submonoid.one_mem' v
Submonoid.toSubsemigroup u_1
Subring.mul_mem u_3
Subring.one_mem u_3
Subring.zero_mem u_2
Subring.zero_mem u_3
SubringClass.addSubgroupClass u_1 u_1
SubringClass.subtype._proof_1 0 0
SubringClass.subtype._proof_2 0 0
SubringClass.toNonAssocRing._proof_7 0 0
SubringClass.toNonAssocRing._proof_7 u u
SubringClass.toNonAssocRing._proof_7 u_2 u_2
SubringClass.toRing._proof_10 u_1 u_1
SubringClass.toSubsemiringClass u u
SubringClass.toSubsemiringClass u_1 u_1
Subsemigroup.carrier u_1
Subsemiring.comap._proof_2 u u_1
Subsemiring.comap._proof_2 u w
Subsemiring.comap._proof_2 u,u_1^ u_2
Subsemiring.comap._proof_2 u_1 u_3
Subsemiring.comap._proof_2 u_1,u_4^ u_2
Subsemiring.comap._proof_2 u_2 u_4
Subsemiring.comap._proof_2 u_3 u_2
Subsemiring.comap._proof_2 v w
Subsemiring.comap._proof_4 0 u_4
Subsemiring.comap._proof_4 u u_1
Subsemiring.comap._proof_4 u,u_1^ v
Subsemiring.comap._proof_4 u_1,u_2^ u_1
Subsemiring.comap._proof_4 u_1,u_4^ u_2
Subsemiring.comap._proof_4 u_2 u_4
Subsemiring.comap._proof_4 u_3 0
Subsemiring.comap._proof_4 v w
Subsemiring.instModuleSubtypeMem._proof_2 u_2 u_3
Subsemiring.toSubmonoid v
Subsemiring.zero_mem u_1
Subsemiring.zero_mem' v
SubsemiringClass.addSubmonoidWithOneClass u_1 u_1
SubsemiringClass.toCommSemiring 0 0
SubsemiringClass.toNonAssocSemiring._proof_5 v v
SubsemiringClass.toSubmonoidClass 0 0
SubsemiringClass.toSubmonoidClass u u
Subsingleton u+
Subsingleton.elim 0+
Subsingleton.elim u_1+
Subsingleton.measurableSet u_1
SubtractionCommMonoid.add_comm u_3
SubtractionCommMonoid.toSubtractionMonoid u_4
SubtractionMonoid.toSubNegZeroMonoid u_5
SubtractionMonoid.toSubNegZeroMonoid u_6
SubtractionMonoid.toSubNegZeroMonoid v
Subtype u_3+
Subtype.casesOn 0 0+
Subtype.coe_eq_of_eq_mk u_1
Subtype.coe_eq_of_eq_mk u_1+
Subtype.coe_ne_coe u_1+
Subtype.dense_iff u_2
Subtype.ext 0+
Subtype.ext 0+,u_1^
Subtype.ext u
Subtype.ext u_2+
Subtype.fintype 0
Subtype.forall u_1+
Subtype.instLinearOrder._proof_7 u
Subtype.instLinearOrder._proof_7 u_3
Subtype.instLinearOrder._proof_7 u_4
Subtype.metricSpace 0
Subtype.mk u
Subtype.mk u_1+,u_3+^
Subtype.mk.congr_simp u_2+
Subtype.prop u_1+
Subtype.property 0+,u_1^
Subtype.property u
Subtype.property u+
Subtype.semilatticeSup._proof_1 u_1
Subtype.semilatticeSup._proof_2 u_1
Subtype.semilatticeSup._proof_3 u_1
Subtype.semilatticeSup._proof_4 u_1
Subtype.val 0+,u_1^
Subtype.val u
Subtype.val u_1+,u_4+^
Subtype.val u_3+
Subtype.val_injective u+
SuccOrder.ofCore._proof_2 u_1
Sum u_1 u_2
Sum u_4 u_5
Sum.casesOn 0 0 0
Sum.inl_injective u_1 u_2
Sum.inl_ne_inr u_1 u_2
Sum.inl_ne_inr u_2 u_1
Sum.inr_injective u_1 u_2
Sum.inr_ne_inl u_2 u_1
Summable u_1 u_2
Summable.hasSum 0 u_1
Summable.tsum_mul_left u_3 0
SummationFilter.neBot_or_eq_bot u_2
SupHom.instFunLike._proof_1 u_1 u_2
SupSet u_8
T25Space.t2_5 u_1
T5Space.toT1Space u_1
TensorProduct.AlgebraTensorModule.curry._proof_2 u_4 u_2 u_1 u_3 u_5
TensorProduct.AlgebraTensorModule.lift._proof_1 u_2 u_3 u_4 u_1 u_5
TensorProduct.AlgebraTensorModule.lift._proof_5 u_1 u_3 u_2
TensorProduct.AlgebraTensorModule.lift._proof_6 u_1 u_2 u_3 u_2
TensorProduct.AlgebraTensorModule.lift._proof_6 u_1 u_2 u_4 u_3
TensorProduct.AlgebraTensorModule.lift._proof_6 u_1 u_2 u_6 u_5
TensorProduct.AlgebraTensorModule.lift._proof_6 u_1 u_5 u_3 u_2
TensorProduct.AlgebraTensorModule.lift._proof_6 u_2 u_1 u_6 u_5
TensorProduct.AlgebraTensorModule.lift._proof_6 u_2 u_3 u_2 u_1
TensorProduct.AlgebraTensorModule.lift._proof_6 u_4 u_5 u_2 u_1
TensorProduct.AlgebraTensorModule.lift._proof_6 u_6 u_5 u_3,u_4^ u_1,u_2^
TensorProduct.AlgebraTensorModule.lift._proof_7 u_5 u_1 u_3 u_2
TensorProduct.AlgebraTensorModule.lift.equiv._proof_1 u_1
TensorProduct.AlgebraTensorModule.mk._proof_1 u_3 u_2 u_1
TensorProduct.AlgebraTensorModule.mk._proof_2 uR u_1 u_3 u_2
TensorProduct.AlgebraTensorModule.mk._proof_2 u_1 u_2 u_1 u_3
TensorProduct.AlgebraTensorModule.mk._proof_2 u_1 u_2 u_3 u_4
TensorProduct.AlgebraTensorModule.mk._proof_2 u_1 u_2 u_4 u_3
TensorProduct.AlgebraTensorModule.mk._proof_2 u_1 u_5 u_2 u_3
TensorProduct.AlgebraTensorModule.mk._proof_2 u_6 u_5 u_3,u_4^ u_1,u_2^
TensorProduct.AlgebraTensorModule.rid._proof_2 u_2 u_1 u_3
TensorProduct.AlgebraTensorModule.rid._proof_2 u_2 u_3 u_1
TensorProduct.AlgebraTensorModule.rid._proof_2 u_3 u_2 u_1
TensorProduct.addCommSemigroup u_3 u_1 u_2
TensorProduct.addCommSemigroup._proof_1 u_3 u_1 u_2
TensorProduct.directSum._proof_10 u u_1 v₁ w₁
TensorProduct.directSum._proof_10 u_6 u_5 u_1 u_2
TensorProduct.directSum._proof_4 u_6 u_5 u_2 u_4 u_1 u_3
TensorProduct.directSum._proof_5 u_6 u_5 u_1 u_3 u_2 u_4
TensorProduct.directSum._proof_6 u_5 u_6 u_1 u_3 u_2 u_4
TensorProduct.directSum._proof_8 u_5
TensorProduct.finsuppLeft._proof_2 u_2
TensorProduct.finsuppLeft._proof_2 u_3
TensorProduct.leftHasSMul u_1 u_1 u_6 u_7
TensorProduct.lid._proof_6 u_1
TensorProduct.lid._proof_6 u_2
TensorProduct.liftAux._proof_2 u_2 u_11,u_9^
TensorProduct.map._proof_1 u_1 u_2 u_3
TensorProduct.mapBilinear._proof_1 u v₁
TensorProduct.mapBilinear._proof_1 u w
TensorProduct.mapBilinear._proof_1 uR uA,uB^
TensorProduct.mapBilinear._proof_1 u_1 u_3
TensorProduct.mapBilinear._proof_1 u_1 u_4
TensorProduct.mapBilinear._proof_1 u_4 u_2,u_3^
TensorProduct.mapBilinear._proof_2 u_1 u_3 u_2
TensorProduct.mk._proof_1 u_9 u_11 u_2
TensorProduct.mk._proof_2 u_6 u_7 u_1
TensorProduct.mk._proof_2 u_9 u_11 u_2
TensorProduct.rid._proof_4 u_2 u_1
TensorProduct.zero_tmul u_1 u_3 u_4
TopologicalSpace.Compacts.instSetLike._proof_1 u_1
TopologicalSpace.IsCompletelyMetrizableSpace.discrete u_2
TopologicalSpace.IsCompletelyMetrizableSpace.instMetrizableSpace u_2
TopologicalSpace.IsTopologicalBasis.mem_closure_iff u
TopologicalSpace.IsTopologicalBasis.mem_nhds_iff u
TopologicalSpace.OpenNhdsOf.toOpens u_1
TopologicalSpace.Opens.carrier u_1
TopologicalSpace.Opens.comap._proof_1 u_2 u_1
TopologicalSpace.Opens.comap._proof_5 u_1 u_2
TopologicalSpace.Opens.gi._proof_1 u_1
TopologicalSpace.Opens.instSetLike._proof_1 u_2
TopologicalSpace.Opens.mk.congr_simp w
TopologicalSpace.gciGenerateFrom._proof_1 u_1
TopologicalSpace.induced 0 0
TopologicalSpace.induced u_1 u_2
TopologicalSpace.t2Space_of_metrizableSpace u_2
Topology.IsClosedEmbedding.tendsto_nhds_iff u_5 u_6 u_4
Topology.IsCoinducing.eq_coinduced u_1 u_2
Topology.IsEmbedding.mk u_1 u_1
Topology.IsInducing.continuousAt_iff u_1 u_2 u_3
Topology.IsInducing.continuous_iff u_1 u v
Topology.IsInducing.induced 0+ 0+
Topology.IsInducing.induced u_3 u_5
Topology.IsInducing.mk u v
Topology.IsInducing.mk u_1 u_2
Topology.IsInducing.specializes_iff u_1 u_2
Topology.IsInducing.tendsto_nhds_iff u_1 u_2 0
Topology.IsOpenEmbedding.of_isEmbedding_isOpenMap u_1 u_3
Topology.IsQuotientMap.mk u_1 u_1
TrivSqZeroExt.ext u_1 u_2
TrivSqZeroExt.fst 0 0
Trunc.instSubsingletonTrunc u_1+
TwoSidedIdeal.instTop u_2
TwoSidedIdeal.ofRingCon.inj u_1
TwoSidedIdeal.one_mem_iff u_2
ULift u_1 0
ULift.down u_1 u_2
ULift.fintype 0 u_1
Ultrafilter.compl_notMem_iff u
UniformFun.hasBasis_uniformity_of_basis u_1 u_2 u_5
UniformFun.ofFun._proof_1 0 0+
UniformFun.ofFun._proof_1 u_10,u_11^ u_7
UniformFun.ofFun._proof_1 u_2 0
UniformFun.ofFun._proof_1 u_2 u_1
UniformFun.ofFun._proof_1 u_2 u_1,u_2^
UniformFun.ofFun._proof_1 u_4 0
UniformFun.ofFun._proof_1 u_5 0
UniformFun.ofFun._proof_1 u_6 0
UniformFun.ofFun._proof_1 v 0
UniformSpace.Completion.commRing._proof_1 u_1
UniformSpace.Completion.extensionHom._proof_2 0 0
UniformSpace.Completion.instAddCommGroup._proof_1 u_1
UniformSpace.Completion.instAddMonoid._proof_1 u
UniformSpace.Completion.instAddMonoid._proof_2 u
UniformSpace.Completion.instNorm 0
UniformSpace.Completion.instNormedAlgebra._proof_2 u_1 u_2
UniformSpace.Completion.instNormedCommRing 0
UniformSpace.Completion.instNormedCommRing._proof_1 u_1
UniformSpace.Completion.instNormedCommRing._proof_2 u_1
UniformSpace.Completion.instNormedRing._proof_1 u_1
UniformSpace.Completion.instNormedRing._proof_1 u_2
UniformSpace.Completion.isUniformInducing_coe u_1
UniformSpace.Completion.mul._proof_1 u_1
UniformSpace.comap u u
UniformSpace.comap u_3 u_2
UniformSpace.ext_iff u_1,u_2^,u_3^
UniformSpace.nhds_eq_comap_uniformity u_1,u_2^,u_3^
UniformSpace.toTopologicalSpace u_3
Unique u_1+
Unique u_4
Unique u_7+
Unique.instInhabited 0+
UniqueDiffWithinAt.dense_tangentConeAt u_1 u_2
UniqueDiffWithinAt.mk u_1 u_2
UniqueFactorizationMonoid u_1
UniqueFactorizationMonoid.fintypeSubtypeDvd._simp_2 u_1 u_2
UniqueFactorizationMonoid.instDecompositionMonoid 0
UniqueFactorizationMonoid.instDecompositionMonoid u_1
UniqueFactorizationMonoid.instDecompositionMonoid u_2
Units.coe_dvd u_1
Units.copy._proof_1 u_1
Units.copy._proof_2 u_1
Units.eq_mul_inv_iff_mul_eq u_2
Units.eq_one u_1
Units.ext 0
Units.instDiv._proof_2 u_1
Units.instOne u_1
Units.instOne._proof_1 u_1
Units.inv u_1
Units.inv_eq_of_mul_eq_one_right u_1
Units.inv_mul 0
Units.inv_mul v
Units.inv_mul_eq_iff_eq_mul u
Units.inv_mul_eq_iff_eq_mul u_2
Units.inv_mul_of_eq u_1
Units.isUnit u_1
Units.isUnit_mul_units u_1
Units.mul_left_dvd u_1
Units.ne_zero 0
Units.ne_zero u_2
Units.val u
Units.val u_2
Units.val_eq_one._simp_2 u_1
UnivLE.small v' v,v'^
Valuation u_1 0
Valuation.extendToLocalization._proof_4 u_1 u_2
Valuation.extendToLocalization._proof_4 u_3 u_1
Valuation.instFunLike u_1 0
Valuation.map_mul 0 0
Valuation.map_mul u v
Valuation.map_mul u_2 0
Valuation.map_zero u_1 u_2
Valuation.ne_zero_iff u_1 0
Valuation.restrict._proof_1 0 0
Valuation.restrict._proof_1 u_1 u_2
Valuation.supp._proof_2 0 u_1
Valuation.supp._proof_2 v u
Valuation.toMonoidWithZeroHom u_1 u_2
Valued.instIsTopologicalRing 0 0
WeakPseudoEMetricSpace.edist_self u_1
WellFounded.Nat.fix.go._proof_1 u_1+
WellQuasiOrderedLE.finite_of_isAntichain u_5
WithBot.LE.casesOn u_1
WithBot.LT.casesOn u_1
WithBot.addMonoidWithOne 0
WithBot.bot_add 0
WithBot.charZero 0
WithBot.coe_ne_bot 0
WithBot.coe_zero u
WithBot.instNatCast 0
WithBot.instOrderBot._proof_2 u
WithBot.le_of_add_le_add_right 0
WithBot.not_coe_le_bot 0
WithBot.not_coe_le_bot u
WithBot.zero 0
WithLp 0
WithLp.instAddCommGroup u_1,u_3^
WithLp.instAddCommGroup u_3
WithLp.instModule u_3 u_1,u_3^
WithLp.instModule u_3 u_3
WithTop.LE.casesOn u_1
WithTop.LT.casesOn u_1
WithTop.add u_1
WithTop.add_top u_1
WithTop.canLift u_1
WithTop.coe_inj._simp_1 u_1
WithTop.coe_mul u_1
WithTop.coe_mul_eq_bind u_1
WithTop.coe_ne_top u_1
WithTop.coe_one u
WithTop.coe_untop u_1
WithTop.instMonoidWithZero._proof_4 u_1
WithTop.instMonoidWithZero._proof_5 u_1
WithTop.instMulZeroClass._proof_1 u_1
WithTop.instMulZeroClass._proof_2 u_1
WithTop.instMulZeroOneClass._proof_1 u_1
WithTop.instMulZeroOneClass._proof_2 u_1
WithTop.instMulZeroOneClass._proof_3 u_1
WithTop.instMulZeroOneClass._proof_4 u_1
WithTop.instNoZeroDivisors u_1
WithTop.instNonAssocSemiring._proof_3 u_1
WithTop.instNonAssocSemiring._proof_4 u_1
WithTop.instNonUnitalNonAssocSemiring._proof_1 u_1
WithTop.instNonUnitalNonAssocSemiring._proof_2 u_1
WithTop.instOrderTop._proof_2 u_5
WithTop.instPartialOrder._proof_1 0
WithTop.instPartialOrder._proof_1 u_5
WithTop.instSemigroupWithZero._proof_1 u_1
WithTop.instSemiring._proof_5 u_1
WithTop.instSemiring._proof_6 u_1
WithTop.map₂_coe_right u_1 u_2 u_3
WithTop.map₂_top_right u_1 u_2 u_3
WithTop.mul_coe_eq_bind u_1
WithTop.mul_def u_1
WithTop.mul_top u_1
WithTop.mul_top' u_1
WithTop.semilatticeSup._proof_2 u_1
WithTop.top_le_iff._simp_1 u
WithTop.top_mul u_1
WithTop.top_mul' u_1
WithTop.top_ne_coe u
WithTop.top_ne_coe u_1
WithTop.untopD_eq_iff u_1
WithTop.untopD_zero_mul u_1
WithZero.coe_ne_zero u_4
WithZero.coe_ne_zero v
WithZero.decidableLT._proof_3 0
WithZero.decidableLT._proof_4 u_1
WithZero.instLinearOrderedCommGroupWithZeroMultiplicativeInt
WithZero.instMulLeftMono u_1
WittVector.fontaineThetaModPPow._proof_2 u
WittVector.fontaineThetaModPPow._proof_2 u_1
Xor
Zero u
Zero.instNonempty 0
Zero.instNonempty u_4
Zero.ofOfNat0 0
Zero.toOfNat0 u_1,u_4^
Zero.toOfNat0 u_3,u_7^
Zero.toOfNat0 u_5
Zero.toOfNat0 u_9
Zero.toOfNat0 v
ZeroHom.map_zero' u v
ZeroHom.map_zero' uA uA,uB^
ZeroHom.map_zero' uB uA,uB^
ZeroHom.map_zero' u_2 u_4
ZeroHomClass.toZeroHom u_2 u_3 u_1
_private.Init.Data.Int.DivMod.Lemmas.0.Int.negSucc_emod_ofNat_succ_eq_zero_iff._simp_1_5
_private.Init.Data.Int.Pow.0.Int.pow_succ._simp_1_2
_private.Init.Data.List.Attach.0.List.mem_pmap._simp_1_1 u_1 u_2
_private.Init.Data.List.Find.0.List.findIdx_cons.findIdx_go_succ u_1
_private.Init.Data.List.Nat.Range.0.List.mem_range._simp_1_1
_private.Init.Data.List.Pairwise.0.List.nodup_iff_count_eq_ite._simp_1_1 u_1
_private.Init.Data.List.Pairwise.0.List.pairwise_flatten._simp_1_5 u
_private.Init.Data.List.Pairwise.0.List.pairwise_map._simp_1_2 u_1 u_2
_private.Init.Data.List.Range.0.List.mem_range'._simp_1_10 u_1
_private.Init.Data.List.Sort.Basic.0.List.merge._unary._proof_2 u_1
_private.Init.Data.List.Sort.Basic.0.List.merge._unary._proof_3 u_1
_private.Init.Data.List.Sort.Basic.0.List.merge.match_1._arg_pusher u_1 u_1+ u_1+ u_1+
_private.Init.Data.List.Sort.Basic.0.List.merge.match_1.eq_2 u_1 u_2
_private.Init.Data.List.Sort.Basic.0.List.mergeSort.match_1._arg_pusher u_1 u_1+ u_1+ u_1+
_private.Init.Data.Nat.Lemmas.0.Nat.succ_mod_succ_eq_zero_iff._simp_1_3
_private.Init.Data.Order.Factories.0.Std.instReflOfTotal u_2+
_private.Init.Data.Order.Factories.0.Std.instReflOfTotal u_3+
_private.Init.Data.Rat.Lemmas.0.Rat.divInt_eq_divInt_iff._simp_1_2
_private.Init.Data.Rat.Lemmas.0.Rat.nonneg_antisymm._simp_1_2
_private.Init.PropLemmas.0.exists_eq_right_right._simp_1_1
_private.Init.PropLemmas.0.forall_apply_eq_imp_iff._simp_1_1 0+ u_1+
_private.Init.PropLemmas.0.forall_eq_apply_imp_iff._simp_1_1 0 u_2+
_private.Init.PropLemmas.0.forall_eq_apply_imp_iff._simp_1_1 0+ 0
_private.Init.PropLemmas.0.forall_eq_apply_imp_iff._simp_1_1 u_1+ u_4
_private.Init.PropLemmas.0.forall_eq_apply_imp_iff._simp_1_1 u_3+ 0
_private.Init.PropLemmas.0.forall_eq_apply_imp_iff._simp_1_1 u_3+ u_4+
_private.Init.PropLemmas.0.forall_eq_apply_imp_iff._simp_1_1 u_4 0
_private.Init.PropLemmas.0.forall_eq_apply_imp_iff._simp_1_1 u_4 u_3
_private.Init.PropLemmas.0.forall_eq_apply_imp_iff._simp_1_1 v+ 0
_private.Mathlib.Algebra.Algebra.Subalgebra.Lattice.0.Algebra.adjoin_union_coe_submodule._simp_1_\
2 u_2
_private.Mathlib.Algebra.Algebra.Subalgebra.Lattice.0.Subalgebra.instUnique._simp_2 u_1 u_2
_private.Mathlib.Algebra.BigOperators.Group.Finset.Basic.0.Finset.prod_erase._proof_1_1 u_1 u_2
_private.Mathlib.Algebra.BigOperators.Group.Finset.Basic.0.Finset.prod_list_map_count._proof_1_1 \
u_1 u_2
_private.Mathlib.Algebra.BigOperators.Group.Finset.Basic.0.Multiset.prod_sum._proof_1_1 u_1 u_2
_private.Mathlib.Algebra.BigOperators.Group.Finset.Basic.0.Multiset.prod_sum._proof_1_2 u_1 u_2
_private.Mathlib.Algebra.BigOperators.Group.Finset.Piecewise.0.Finset.sum_dite_eq'._proof_1_1 u_\
1 u_2
_private.Mathlib.Algebra.BigOperators.Group.Finset.Piecewise.0.Finset.sum_dite_eq._proof_1_1 u_1 \
u_2
_private.Mathlib.Algebra.BigOperators.Ring.Finset.0.Finset.prod_sum._simp_1_3 u_1 u_1
_private.Mathlib.Algebra.CharZero.Defs.0.charZero_of_inj_zero._simp_1_1 u_1
_private.Mathlib.Algebra.GCDMonoid.Basic.0.Associates.out_dvd_iff._simp_1_1 u_1
_private.Mathlib.Algebra.Group.Action.Pointwise.Set.Basic.0.Set.mem_inv_smul_set_iff._simp_1_2 u_\
2 u_1
_private.Mathlib.Algebra.Group.Commute.Defs.0.Commute.left_comm._simp_1_1 u_1
_private.Mathlib.Algebra.Group.Commute.Defs.0.Commute.left_comm._simp_1_1 u_3
_private.Mathlib.Algebra.Group.Defs.0.inv_eq_of_mul 0
_private.Mathlib.Algebra.Group.Defs.0.neg_eq_of_add u_1
_private.Mathlib.Algebra.Group.Irreducible.Lemmas.0.irreducible_mul_units._simp_1_2 u_1
_private.Mathlib.Algebra.Group.Semiconj.Basic.0.SemiconjBy.inv_inv_symm_iff._simp_1_1 u_1
_private.Mathlib.Algebra.Group.Semiconj.Basic.0.SemiconjBy.inv_inv_symm_iff._simp_1_1 u_2
_private.Mathlib.Algebra.GroupWithZero.Action.TransferInstance.0.Equiv.smulZeroClass._simp_1 u_1 \
u_2
_private.Mathlib.Algebra.GroupWithZero.Basic.0.inv_eq_of_mul u_2
_private.Mathlib.Algebra.GroupWithZero.Defs.0.isCancelMulZero_iff_forall_isRegular._simp_1_4 u_1
_private.Mathlib.Algebra.GroupWithZero.Defs.0.mul_eq_mul_left_iff._simp_1_1 0
_private.Mathlib.Algebra.GroupWithZero.Defs.0.mul_eq_mul_left_iff._simp_1_1 u_1
_private.Mathlib.Algebra.Module.Submodule.Ker.0.LinearMap.disjoint_ker._simp_1_1 u_1 u_3
_private.Mathlib.Algebra.Module.Submodule.Ker.0.LinearMap.ker_eq_bot'._simp_1_1 u_1
_private.Mathlib.Algebra.Module.Submodule.Ker.0.LinearMap.ker_eq_bot._simp_1_1 u_1
_private.Mathlib.Algebra.Module.Submodule.Ker.0.LinearMap.ker_eq_bot_of_injective._simp_1_1 u u
_private.Mathlib.Algebra.Module.Submodule.Ker.0.LinearMap.ker_eq_bot_of_injective._simp_1_1 u u_1
_private.Mathlib.Algebra.Module.Submodule.Ker.0.LinearMap.ker_eq_bot_of_injective._simp_1_1 u v
_private.Mathlib.Algebra.Module.Submodule.Ker.0.LinearMap.ker_eq_bot_of_injective._simp_1_1 u w
_private.Mathlib.Algebra.Module.Submodule.Ker.0.LinearMap.ker_eq_bot_of_injective._simp_1_1 u_1 u\
_2
_private.Mathlib.Algebra.Module.Torsion.Free.0.IsAddTorsionFree.to_isTorsionFree_nat._simp_1 u_1
_private.Mathlib.Algebra.MvPolynomial.Eval.0.MvPolynomial.map_injective._simp_1_1 u u_1
_private.Mathlib.Algebra.MvPolynomial.Eval.0.MvPolynomial.map_mapRange_eq_iff._simp_1_1 u u_1
_private.Mathlib.Algebra.MvPolynomial.Variables.0.MvPolynomial.vars_add_subset._simp_1_1 u_1
_private.Mathlib.Algebra.Order.BigOperators.Ring.List.0.CanonicallyOrderedAdd.list_prod_pos._simp\
_1_3 u_2
_private.Mathlib.Algebra.Order.CauSeq.Basic.0.CauSeq.add_equiv_add._simp_1_1 u_1
_private.Mathlib.Algebra.Order.CauSeq.Basic.0.isCauSeq_neg._simp_1_2 u_1
_private.Mathlib.Algebra.Order.Floor.Defs.0.FloorRing.ofBounded._proof_3 u_1
_private.Mathlib.Algebra.Order.GroupWithZero.Basic.0.inv_nonpos._simp_1_1 0
_private.Mathlib.Algebra.Order.Ring.Defs.0.IsStrictOrderedRing.of_mul_pos._simp_1_1 u
_private.Mathlib.Algebra.Order.Ring.IsNonarchimedean.0.IsNonarchimedean.apply_sum_le_sup._simp_1_\
1 u_3 u_2
_private.Mathlib.Algebra.Order.Star.Basic.0.StarOrderedRing.of_nonneg_iff'._simp_1_1 u_2
_private.Mathlib.Algebra.Polynomial.Basic.0.Polynomial.coeff_mem_coeffs._simp_1_2 u_1 u_2
_private.Mathlib.Algebra.Polynomial.Degree.Lemmas.0.Polynomial.degree_map_eq_of_injective._simp_1\
_1 0 0 0
_private.Mathlib.Algebra.Polynomial.Eval.Coeff.0.Polynomial.map_id._simp_1_1 u_1
_private.Mathlib.Algebra.Polynomial.Identities.0.Polynomial.polyBinomAux1 u
_private.Mathlib.Algebra.Polynomial.Lifts.0.Polynomial.lifts_and_degree_eq_and_monic._simp_1_1 0
_private.Mathlib.Algebra.Polynomial.Lifts.0.Polynomial.lifts_and_degree_eq_and_monic._simp_1_1 u_1
_private.Mathlib.Algebra.Polynomial.Roots.0.Polynomial.roots_C_mul._simp_1_2 v
_private.Mathlib.Algebra.Ring.Basic.0.isCancelMulZero_iff_noZeroDivisors._proof_1_1
_private.Mathlib.Algebra.Ring.Int.Parity.0.Int.odd_iff._proof_1_3
_private.Mathlib.Analysis.Asymptotics.Lemmas.0.Asymptotics.isBigO_one_iff._simp_1_2 0 0
_private.Mathlib.Analysis.Asymptotics.Lemmas.0.Asymptotics.isBigO_one_iff._simp_1_2 u_1 0
_private.Mathlib.Analysis.Asymptotics.Lemmas.0.Asymptotics.isBigO_one_iff._simp_1_2 u_1 u_3
_private.Mathlib.Analysis.Asymptotics.Lemmas.0.Asymptotics.isBigO_one_iff._simp_1_2 u_2 u_2
_private.Mathlib.Analysis.Asymptotics.TVS.0.Asymptotics.isLittleOTVS_iff_isLittleO._simp_1_1 u_1 \
u_2 u_3
_private.Mathlib.Analysis.Asymptotics.TVS.0.Asymptotics.isLittleOTVS_iff_tendsto_div._simp_1_4
_private.Mathlib.Analysis.Calculus.FDeriv.Bilinear.0.IsBoundedBilinearMap.hasStrictFDerivAt._simp\
_1_3 u_2 u_2 u_3 u_2
_private.Mathlib.Analysis.Calculus.FDeriv.Pow.0.aux._simp_1_1 u_4
_private.Mathlib.Analysis.Calculus.FDeriv.Pow.0.aux._simp_1_3
_private.Mathlib.Analysis.Calculus.TangentCone.Basic.0.UniqueDiffWithinAt.mono_nhds._simp_1_1 u v
_private.Mathlib.Analysis.Complex.Exponential.0.Real.add_one_lt_exp_of_pos
_private.Mathlib.Analysis.Complex.Norm.0.Complex.isCauSeq_conj._simp_1_3 u_1 u_2 u_3
_private.Mathlib.Analysis.Convex.Deriv.0.ConvexOn.slope_le_of_hasDerivWithinAt_Iio._simp_1_1 u_1
_private.Mathlib.Analysis.Convex.EGauge.0.egauge_lt_iff._simp_1_2 u_1 u_3
_private.Mathlib.Analysis.LocallyConvex.BalancedCoreHull.0.balancedCore_mem_nhds_zero._simp_1_3
_private.Mathlib.Analysis.LocallyConvex.WithSeminorms.0.SeminormFamily.basisSets_smul_left._simp_\
1_1 u_3 u_7
_private.Mathlib.Analysis.LocallyConvex.WithSeminorms.0.WithSeminorms.toPolynormableSpace._simp_1\
_2 u_1 u_1
_private.Mathlib.Analysis.LocallyConvex.WithSeminorms.0.WithSeminorms.toPolynormableSpace._simp_1\
_2 u_4 u_4
_private.Mathlib.Analysis.MeanInequalities.0.Real.young_inequality_of_nonneg._simp_1_1
_private.Mathlib.Analysis.Normed.Lp.PiLp.0.LinearIsometryEquiv.piLpCongrLeft_single._simp_1_1 u_1\
+ u_1+
_private.Mathlib.Analysis.Normed.Lp.PiLp.0.PiLp.pseudoMetricAux._simp_5
_private.Mathlib.Analysis.Normed.Unbundled.InvariantExtension.0.IsUltrametricDist.algNormOfAlgEqu\
iv._simp_2 u_1 u_1 0
_private.Mathlib.Analysis.Normed.Unbundled.SeminormFromConst.0.seminormFromConst_const_mul._proof\
_1_1
_private.Mathlib.Analysis.RCLike.Lemmas.0.RCLike.span_one_I._simp_1_1 u_1 u_2
_private.Mathlib.Analysis.RCLike.Lemmas.0.RCLike.span_one_I._simp_1_1 u_1 u_3
_private.Mathlib.Analysis.SpecialFunctions.Complex.Log.0.Complex.exp_eq_exp_iff_exists_int._simp_\
1_3 u_3
_private.Mathlib.Analysis.SpecialFunctions.Exp.0.Real.tendsto_exp_div_pow_atTop._simp_1_4 u_1
_private.Mathlib.Analysis.SpecialFunctions.Pow.Complex.0.Complex.inv_cpow_eq_ite._simp_1_2 u_3 u_\
4 u_6
_private.Mathlib.Analysis.SpecialFunctions.Pow.Real.0.Real.rpow_mul._simp_1_1 0
_private.Mathlib.Analysis.SpecificLimits.Basic.0.tendsto_nat_floor_atTop._simp_1_1 u_1
_private.Mathlib.Basic.IsEmpty.Basic.0.isEmpty_Prop._simp_1_1 u_1
_private.Mathlib.Basic.IsEmpty.Basic.0.isEmpty_Prop._simp_1_1 u_2+
_private.Mathlib.Basic.NNReal.Defs.0.Real.toNNReal_le_toNNReal_iff._simp_1_1
_private.Mathlib.Data.DFinsupp.Defs.0.DFinsupp.single_eq_same._proof_1_1 v u
_private.Mathlib.Data.Finset.Basic.0.Finset.disjoint_filter_filter'._simp_1_2 u_1
_private.Mathlib.Data.Finset.Basic.0.Finset.filter_or._proof_1_1 u_1
_private.Mathlib.Data.Finset.BooleanAlgebra.0.Finset.compl_erase._simp_1_2 u_1
_private.Mathlib.Data.Finset.Lattice.Fold.0.Finset.sup_lt_iff._simp_1_2 u_1
_private.Mathlib.Data.Finset.Lattice.Lemmas.0.Finset.insert_inter_of_notMem._simp_1_1 0
_private.Mathlib.Data.Finset.Lattice.Lemmas.0.Finset.insert_inter_of_notMem._simp_1_1 u_1
_private.Mathlib.Data.Finset.Powerset.0.Finset.mem_powerset._simp_1_6 u_1
_private.Mathlib.Data.Finset.Sigma.0.Finset.pairwiseDisjoint_map_sigmaMk._simp_1_2 u_1 u_2
_private.Mathlib.Data.Finset.Union.0.Finset.mem_disjiUnion._simp_1_1 0
_private.Mathlib.Data.Finset.Union.0.Finset.pairwiseDisjoint_fibers u_1 0
_private.Mathlib.Data.Finsupp.Antidiagonal.0.Finsupp.instHasAntidiagonal._simp_3 u_1
_private.Mathlib.Data.Finsupp.Basic.0.Finsupp.equivMapDomain._simp_1 u_1 u_1
_private.Mathlib.Data.Finsupp.Basic.0.Finsupp.equivMapDomain._simp_2 u_1 u_5
_private.Mathlib.Data.Finsupp.Basic.0.Finsupp.equivMapDomain_single._simp_1_1 u_3+ u_4+
_private.Mathlib.Data.Finsupp.SMulWithZero.0.Finsupp.support_smul._simp_1_1 u_1 u_4
_private.Mathlib.Data.Finsupp.Single.0.Finsupp.single_eq_zero._simp_1_1 u_1 u_2 u_3
_private.Mathlib.Data.Fintype.Perm.0.mem_permsOfList_of_mem._simp_1_9 u_1 u_2
_private.Mathlib.Data.Fintype.Pi.0.Fintype.mem_piFinset._simp_1_2 u_1 u_2
_private.Mathlib.Data.Int.Init.0.Int.natMod_lt._proof_1_1
_private.Mathlib.Data.List.Find.0.List.find?_eq_find?_of_perm._proof_1_5 u_1
_private.Mathlib.Data.List.Lattice.0.List.bagInter.match_1.eq_2 u_1 u_1+
_private.Mathlib.Data.List.Lattice.0.List.bagInter.match_1.eq_2 u_1 u_2
_private.Mathlib.Data.List.Lattice.0.List.bagInter.match_1.eq_3 u_1 u_1+
_private.Mathlib.Data.List.Lattice.0.List.bagInter.match_1.eq_3 u_1 u_2
_private.Mathlib.Data.List.Nodup.0.List.nodup_flatMap._simp_1_2 u_1 u_2
_private.Mathlib.Data.List.Pairwise.0.List.tfae_of_cycle._simp_1_3 u_1
_private.Mathlib.Data.List.Sublists.0.List.map_pure_sublist_sublists._simp_1_1 u_1
_private.Mathlib.Data.Matrix.Mul.0.Matrix.isRightRegular_iff_vecMul_injective._simp_1_1 u_1+ u_1+
_private.Mathlib.Data.Multiset.Fintype.0.Multiset.instFintypeElemProdNatOfPredLtSndCountFst._simp\
_3 u_1 u_2
_private.Mathlib.Data.Multiset.Fintype.0.Multiset.instFintypeElemProdNatOfPredLtSndCountFst._simp\
_5 u_3 u_3,u_5^
_private.Mathlib.Data.Multiset.Fintype.0.Multiset.instFintypeElemProdNatOfPredLtSndCountFst._simp\
_6
_private.Mathlib.Data.Multiset.Fintype.0.Multiset.instFintypeElemProdNatOfPredLtSndCountFst._simp\
_7 u_1 u_2
_private.Mathlib.Data.Multiset.Fintype.0.Multiset.map_univ_coeEmbedding._simp_1_1
_private.Mathlib.Data.Multiset.MapFold.0.Multiset.foldr_induction'._simp_1_2 0
_private.Mathlib.Data.Multiset.MapFold.0.Multiset.foldr_induction'._simp_1_2 u_1
_private.Mathlib.Data.Multiset.MapFold.0.Multiset.foldr_induction'._simp_1_2 u_4
_private.Mathlib.Data.Multiset.Pi.0.Multiset.mem_pi._simp_1_1 u_1,u_2^
_private.Mathlib.Data.Multiset.Pi.0.Multiset.mem_pi._simp_1_3 v u_1
_private.Mathlib.Data.Multiset.Powerset.0.Multiset.nodup_powerset._simp_1_1 u_2
_private.Mathlib.Data.Multiset.Sum.0.Multiset.mem_disjSum._simp_1_3 u u
_private.Mathlib.Data.Multiset.Sum.0.Multiset.mem_disjSum._simp_1_3 u_5 u_1
_private.Mathlib.Data.Multiset.UnionInter.0.Multiset.union_add_distrib._simp_1_3 0
_private.Mathlib.Data.Nat.Factorization.Basic.0.Nat.Ico_pow_dvd_eq_Ico_of_lt._proof_1_5
_private.Mathlib.Data.Nat.Factorization.Defs.0.Nat.factorization_eq_zero_iff._simp_1_1 0 0
_private.Mathlib.Data.Nat.Find.0.Nat.le_find_iff._simp_1_1 0
_private.Mathlib.Data.Nat.Find.0.Nat.le_find_iff._simp_1_1 v+
_private.Mathlib.Data.Nat.Log.0.Nat.clog.go_spec._simp_1_6
_private.Mathlib.Data.Nat.Log.0.Nat.log.go_spec._simp_1_9
_private.Mathlib.Data.Nat.Log.0.Nat.log_of_lt._proof_1_3
_private.Mathlib.Data.Nat.PadicValNat.0.Nat.pow_dvd_iff_le_padicValNat._simp_1_2
_private.Mathlib.Data.Nat.Squarefree.0.Nat.squarefree_mul._simp_1_1 0
_private.Mathlib.Data.Prod.Basic.0.Prod.mk_right_injective._simp_1_1 0 0
_private.Mathlib.Data.Set.Image.0.Set.image_preimage_eq._proof_1_3 u_1 u_1
_private.Mathlib.Data.Set.Insert.0.Set.insert_inter_of_notMem._proof_1_1 0+
_private.Mathlib.Data.Set.Insert.0.Set.insert_subset._proof_1_1 u_3
_private.Mathlib.Data.Set.NAry.0.Set.image2_assoc._simp_1_1 u_1 u_3 u_5
_private.Mathlib.FieldTheory.IsAlgClosed.Basic.0.IsAlgClosed.lift._proof_9 u v
_private.Mathlib.FieldTheory.IsAlgClosed.Basic.0.IsAlgClosed.lift._proof_9 u_1 u_4
_private.Mathlib.GroupTheory.GroupAction.Defs.0.AddAction.orbitRel._proof_1 u_1 u_2
_private.Mathlib.GroupTheory.Perm.Sign.0.Equiv.Perm.signAux_mul._simp_1_2 0
_private.Mathlib.GroupTheory.Perm.Sign.0.Equiv.Perm.signAux_mul._simp_1_2 u_1
_private.Mathlib.GroupTheory.Perm.Sign.0.Equiv.Perm.signAux_mul._simp_1_2 u_2
_private.Mathlib.GroupTheory.Perm.Sign.0.Equiv.Perm.signAux_mul._simp_1_3 u_1
_private.Mathlib.GroupTheory.Perm.Sign.0.Equiv.Perm.signAux_swap._simp_1_5 0+
_private.Mathlib.GroupTheory.Perm.Sign.0.Equiv.Perm.signAux_swap_zero_one'._simp_1_5 u_1
_private.Mathlib.GroupTheory.Perm.Sign.0.Equiv.Perm.signBijAux_injOn._simp_1_2 u_1 u_4
_private.Mathlib.GroupTheory.SpecificGroups.Cyclic.0.card_orderOf_eq_totient_aux₂._simp_1_4 u_1
_private.Mathlib.LinearAlgebra.Basis.Cardinality.0.union_support_maximal_linearIndependent_eq_ran\
ge_basis._simp_1_4 u_2+
_private.Mathlib.LinearAlgebra.Dimension.StrongRankCondition.0.linearIndependent_le_infinite_basi\
s._simp_1_1 u_1 u_1
_private.Mathlib.LinearAlgebra.Dimension.StrongRankCondition.0.linearIndependent_le_span'._simp_1\
_1 0
_private.Mathlib.LinearAlgebra.Dimension.StrongRankCondition.0.linearIndependent_le_span'._simp_1\
_1 u_1
_private.Mathlib.LinearAlgebra.DirectSum.Finsupp.0.finsuppTensorFinsupp_apply._simp_1_1 u_1 u_1
_private.Mathlib.LinearAlgebra.Finsupp.Supported.0.Finsupp.supported_empty._simp_1_1 u_1 u_2 u_3
_private.Mathlib.LinearAlgebra.LinearIndependent.Basic.0.LinearIndependent.disjoint_span_image._s\
imp_1_2 u_1 u_2 u_3
_private.Mathlib.LinearAlgebra.LinearIndependent.Defs.0.LinearIndependent.of_subsingleton'._simp_\
1_1 u' u_2 u_4
_private.Mathlib.LinearAlgebra.LinearIndependent.Defs.0.LinearIndependent.of_subsingleton'._simp_\
1_2 u_1 u_2
_private.Mathlib.LinearAlgebra.LinearIndependent.Defs.0.LinearIndependent.of_subsingleton'._simp_\
1_2 u_1 u_5
_private.Mathlib.LinearAlgebra.LinearIndependent.Defs.0.linearIndependent_iff'ₛ._simp_1_2 0 0
_private.Mathlib.LinearAlgebra.LinearIndependent.Defs.0.linearIndependent_iff'ₛ._simp_1_2 u' u_4
_private.Mathlib.LinearAlgebra.LinearIndependent.Lemmas.0.LinearMap.iSupIndep_map._simp_1_1 0
_private.Mathlib.LinearAlgebra.LinearIndependent.Lemmas.0.iSupIndep_range_lsingle._simp_1_1 u_1 u\
_2 u_2
_private.Mathlib.LinearAlgebra.Matrix.Nondegenerate.0.Matrix.separatingLeft_transpose_iff._simp_1\
_4 u_1 u_2 u_3
_private.Mathlib.LinearAlgebra.Matrix.NonsingularInverse.0.Matrix.isUnit_iff_isUnit_det._simp_1_\
1 u
_private.Mathlib.LinearAlgebra.Matrix.ToLinearEquiv.0.Matrix.exists_mulVec_eq_zero_iff_aux w u
_private.Mathlib.LinearAlgebra.Prod.0.LinearMap.ker_coprod_of_disjoint_range._simp_1_4 u_1 u_2
_private.Mathlib.LinearAlgebra.Prod.0.Submodule.sup_eq_range._simp_1_1 u_1 u_2
_private.Mathlib.LinearAlgebra.SModEq.Pow.0.SModEq.pow_mul_of_le._simp_1_1 u
_private.Mathlib.LinearAlgebra.Span.Basic.0.Submodule.disjoint_span_singleton''._simp_1_1 u_1 u_3
_private.Mathlib.LinearAlgebra.Span.Basic.0.Submodule.disjoint_span_singleton._simp_1_1 u_1 u_4
_private.Mathlib.LinearAlgebra.Span.Defs.0.Submodule.mem_span_insert._simp_1_1 u u
_private.Mathlib.LinearAlgebra.Span.Defs.0.Submodule.mem_span_pair._simp_1_1 u_1 u_2
_private.Mathlib.Logic.Encodable.Basic.0.Encodable.mem_decode₂'._simp_1_2 u_1 u_2
_private.Mathlib.Logic.Equiv.Basic.0.Equiv.swap_eq_refl_iff._proof_1_2 u+
_private.Mathlib.Logic.Equiv.Defs.0.Equiv.cast._proof_3 u_1
_private.Mathlib.Logic.Equiv.Defs.0.Equiv.symm_apply_eq._proof_1_2 u_1+ u_2+
_private.Mathlib.Logic.Equiv.Defs.0.Equiv.symm_apply_eq._proof_1_2 u_4+ u_4+
_private.Mathlib.MeasureTheory.Constructions.BorelSpace.Order.0.Dense.borel_eq_generateFrom_Ico_m\
em_aux._simp_1_2 0 0+
_private.Mathlib.MeasureTheory.Function.L1Space.HasFiniteIntegral.0.MeasureTheory.hasFiniteIntegr\
al_const_iff_enorm._simp_1_1 u_1 0
_private.Mathlib.MeasureTheory.Function.LpSeminorm.Basic.0.MeasureTheory.memLp_zero_iff_aestrongl\
yMeasurable._simp_1_1 u_1 u_2
_private.Mathlib.MeasureTheory.Function.LpSpace.Basic.0.MeasureTheory.Lp.dist_def._abel_1_1 u_1 u\
_2
_private.Mathlib.MeasureTheory.Function.SimpleFunc.0.MeasureTheory.SimpleFunc.lintegral_eq_of_sub\
set._simp_1_1 u_1 u_2
_private.Mathlib.MeasureTheory.Function.SimpleFunc.0.MeasureTheory.SimpleFunc.lintegral_eq_of_sub\
set._simp_1_2 u_1
_private.Mathlib.MeasureTheory.Function.SimpleFunc.0.MeasureTheory.SimpleFunc.range_indicator._si\
mp_1_1 u_1
_private.Mathlib.MeasureTheory.Function.SimpleFunc.0.MeasureTheory.SimpleFunc.support_eq._simp_1_\
1 u_1 u_3
_private.Mathlib.MeasureTheory.Function.SimpleFunc.0.MeasureTheory.SimpleFunc.support_eq._simp_1_\
1 u_1 u_5
_private.Mathlib.MeasureTheory.Function.StronglyMeasurable.AEStronglyMeasurable.0.aestronglyMeasu\
rable_iff_aemeasurable_separable._simp_1_2 0
_private.Mathlib.MeasureTheory.Function.StronglyMeasurable.AEStronglyMeasurable.0.aestronglyMeasu\
rable_iff_aemeasurable_separable._simp_1_3 u_1
_private.Mathlib.MeasureTheory.Integral.Bochner.Basic.0.MeasureTheory.integral_eq_lintegral_of_no\
nneg_ae._simp_1_1 u
_private.Mathlib.MeasureTheory.Integral.CircleIntegral.0.circleIntegral.integral_sub_center_inv._\
simp_1_2 0
_private.Mathlib.MeasureTheory.Integral.Lebesgue.Norm.0.MeasureTheory.lintegral_ofReal_le_lintegr\
al_enorm._simp_1_1 u_2
_private.Mathlib.MeasureTheory.Integral.MeanInequalities.0.ENNReal.funMulInvSnorm_rpow u_1
_private.Mathlib.MeasureTheory.MeasurableSpace.Constructions.0.measurableSet_inr_image._simp_1_1 \
u_1 u_2
_private.Mathlib.MeasureTheory.Measure.Content.0.MeasureTheory.Content.regular._simp_2 u_1 u_3
_private.Mathlib.MeasureTheory.Measure.Haar.NormedSpace.0.MeasureTheory.integrable_comp_smul_iff.\
_simp_1_3 u_1
_private.Mathlib.MeasureTheory.Measure.Haar.OfBasis.0.Module.Basis.parallelepiped._simp_3 u_1
_private.Mathlib.MeasureTheory.Measure.Lebesgue.Basic.0.Real.smul_map_diagonal_volume_pi._simp_1_\
1 0 u
_private.Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar.0.TopologicalSpace.PositiveCompacts.Icc01.\
_simp_1 u_1
_private.Mathlib.MeasureTheory.Measure.Map.0.MeasureTheory.Measure.nonempty_of_not_aemeasurable u\
_2 u_3
_private.Mathlib.MeasureTheory.Measure.MeasureSpaceDef.0.MeasureTheory.exists_measurable_superset\
._simp_1_1 u_1
_private.Mathlib.MeasureTheory.Measure.Regular.0.MeasureTheory.Measure.InnerRegularWRT.measure_eq\
_iSup._simp_1_1 u_1 u_3
_private.Mathlib.MeasureTheory.Measure.Stieltjes.0.StieltjesFunction.outer_trim._simp_1_2 u_1
_private.Mathlib.MeasureTheory.Measure.WithDensity.0.MeasureTheory.lintegral_withDensity_eq_linte\
gral_mul._simp_1_2 0 u_1
_private.Mathlib.MeasureTheory.OuterMeasure.AE.0.MeasureTheory.ae_eq_set._simp_1_2 u_1 u_3
_private.Mathlib.MeasureTheory.OuterMeasure.AE.0.MeasureTheory.compl_mem_ae_iff._simp_1_1 u_1 u_1
_private.Mathlib.MeasureTheory.OuterMeasure.AE.0.MeasureTheory.compl_mem_ae_iff._simp_1_1 u_1 u_3
_private.Mathlib.MeasureTheory.OuterMeasure.Induced.0.MeasureTheory.OuterMeasure.exists_measurabl\
e_superset_eq_trim._simp_1_2 u_1 u_3
_private.Mathlib.NumberTheory.Divisors.0.Nat.filter_dvd_eq_divisors._simp_1_4 u_1
_private.Mathlib.NumberTheory.Divisors.0.Nat.map_div_right_divisors._simp_1_1 u_1 u_1
_private.Mathlib.NumberTheory.Divisors.0.Nat.mem_divisorsAntidiagonal._simp_1_4 u_1
_private.Mathlib.NumberTheory.Divisors.0.Nat.mem_divisorsAntidiagonal._simp_1_5
_private.Mathlib.NumberTheory.NumberField.Basic.0.NumberField.RingOfIntegers.ker_algebraMap_eq_bo\
t._simp_1_2 u_5
_private.Mathlib.Order.Bounds.Basic.0.lt_isLUB_iff._simp_1_1 0
_private.Mathlib.Order.Bounds.Basic.0.lt_isLUB_iff._simp_1_1 u_1
_private.Mathlib.Order.Bounds.Basic.0.upperBounds_empty._simp_1_2 0+
_private.Mathlib.Order.Bounds.Basic.0.upperBounds_empty._simp_1_2 u_1
_private.Mathlib.Order.Bounds.Basic.0.upperBounds_empty._simp_1_2 u_2
_private.Mathlib.Order.Bounds.Basic.0.upperBounds_empty._simp_1_2 v
_private.Mathlib.Order.CompactlyGenerated.Basic.0.isSupFiniteCompact_iff_all_elements_compact._si\
mp_1_2 u_2 u_3
_private.Mathlib.Order.CompleteBooleanAlgebra.0.Order.Frame.MinimalAxioms.sSup_inf_eq u_1
_private.Mathlib.Order.Defs.LinearOrder.0.instLawfulBCmpCompare_mathlib._simp_1 u_1
_private.Mathlib.Order.Directed.0.directedOn_iff_directed._simp_1_7
_private.Mathlib.Order.Disjoint.0.IsCompl.of_le._proof_1_1 u_1
_private.Mathlib.Order.Disjointed.0.partialSups_disjointed._simp_1_1
_private.Mathlib.Order.Disjointed.0.partialSups_disjointed._simp_1_2 u_1
_private.Mathlib.Order.Filter.AtTopBot.Basic.0.Filter.tendsto_atTop'._simp_1_1 u_1 u_2
_private.Mathlib.Order.Filter.AtTopBot.Finset.0.Filter.atTop_finset_eq_iInf._simp_1_4 0
_private.Mathlib.Order.Filter.Bases.Basic.0.Filter.HasBasis.comap._simp_1_1 u_1 u_2
_private.Mathlib.Order.Filter.Bases.Basic.0.Filter.HasBasis.disjoint_iff._simp_1_6 u
_private.Mathlib.Order.Filter.Bases.Basic.0.Filter.HasBasis.disjoint_iff._simp_1_6 u_1
_private.Mathlib.Order.Filter.Bases.Basic.0.Filter.HasBasis.map._simp_1_2 u_1 u_2
_private.Mathlib.Order.Filter.Bases.Basic.0.Filter.HasBasis.tendsto_left_iff._simp_1_2 u_4 u_5
_private.Mathlib.Order.Filter.Basic.0.Filter.disjoint_iff._simp_1_2 u_1
_private.Mathlib.Order.Filter.Basic.0.Filter.disjoint_iff._simp_1_2 u_2
_private.Mathlib.Order.Filter.Basic.0.Filter.iInf_neBot_of_directed'._simp_1_2 u
_private.Mathlib.Order.Filter.Basic.0.Filter.mem_inf_principal'._simp_1_1 u
_private.Mathlib.Order.Filter.Basic.0.Filter.principal_univ._simp_1_1 u
_private.Mathlib.Order.Filter.Lift.0.Filter.lift'_inf_principal_eq._simp_1_3 u
_private.Mathlib.Order.Filter.Map.0.Filter.comap_comap._simp_1_1 u_1 u_2
_private.Mathlib.Order.Filter.Map.0.Filter.comap_map._simp_1_1 u_2
_private.Mathlib.Order.Filter.Map.0.Filter.map_comap_of_surjective._simp_1_1 u
_private.Mathlib.Order.Filter.Map.0.Filter.mem_comap_iff_compl._simp_1_1 u_1 u_2
_private.Mathlib.Order.Filter.NAry.0.Filter.map₂._simp_3 u_2 u_3 u_4
_private.Mathlib.Order.Filter.NAry.0.Filter.map₂._simp_4 u_1 u_1
_private.Mathlib.Order.Filter.NAry.0.Filter.map₂._simp_4 u_1 u_2
_private.Mathlib.Order.Filter.NAry.0.Filter.map₂._simp_4 u_3 u_3
_private.Mathlib.Order.Filter.Pi.0.Filter.mem_pi._simp_1_3 u_1 u_2
_private.Mathlib.Order.Filter.Prod.0.Filter.compl_mem_coprod._simp_1_3 u_1 u_2
_private.Mathlib.Order.Filter.Prod.0.Filter.compl_mem_coprod._simp_1_3 u_2 u_3
_private.Mathlib.Order.Filter.Prod.0.Filter.map_prod._simp_1_3 u_1 u_2
_private.Mathlib.Order.Filter.Prod.0.Filter.prod_eq_bot._simp_1_1 u
_private.Mathlib.Order.Filter.Prod.0.Filter.prod_eq_bot._simp_1_5
_private.Mathlib.Order.Filter.Prod.0.Filter.prod_principal_principal._simp_1_1 u_1
_private.Mathlib.Order.Heyting.Basic.0.GeneralizedHeytingAlgebra.toDistribLattice._simp_3 u_2
_private.Mathlib.Order.Heyting.Basic.0.Pi.instGeneralizedHeytingAlgebra._simp_1 u_1 u_2
_private.Mathlib.Order.Hom.Basic.0.OrderEmbedding.ltEmbedding._simp_1 0
_private.Mathlib.Order.Interval.Finset.Basic.0.Finset.Iic_subset_Iic._simp_1_1 u_1
_private.Mathlib.Order.Interval.Set.Basic.0.Set.Ico_sdiff_left._simp_1_1
_private.Mathlib.Order.Interval.Set.Disjoint.0.Set.Ico_disjoint_Ico._simp_1_2 u_1
_private.Mathlib.Order.Interval.Set.OrdConnectedComponent.0.Set.dual_ordSeparatingSet._simp_1_2 u\
_1 u_1
_private.Mathlib.Order.LiminfLimsup.0.Filter.HasBasis.liminf_eq_ciSup_ciInf._simp_1_3 u_1
_private.Mathlib.Order.OrderDual.0.OrderDual.instLinearOrder._simp_1 0+
_private.Mathlib.Order.OrderDual.0.OrderDual.instLinearOrder._simp_1 u_1+
_private.Mathlib.Order.OrderDual.0.OrderDual.instLinearOrder._simp_1 u_2+
_private.Mathlib.Order.WithBot.0.WithBot.le_bot_iff._simp_1_3 0
_private.Mathlib.RingTheory.AdicCompletion.Basic.0.AdicCompletion.of_injective_iff._simp_1_2 u_1 \
u_4
_private.Mathlib.RingTheory.AdicCompletion.Basic.0.IsHausdorff.eq_iff_smodEq._simp_1_1 u_1 u_1
_private.Mathlib.RingTheory.AdicCompletion.Basic.0.IsHausdorff.eq_iff_smodEq._simp_1_1 u_1 u_4
_private.Mathlib.RingTheory.DedekindDomain.AdicValuation.0.IsDedekindDomain.HeightOneSpectrum.int\
Valuation.map_add_le_max'._simp_1_5 0
_private.Mathlib.RingTheory.DedekindDomain.AdicValuation.0.IsDedekindDomain.HeightOneSpectrum.int\
Valuation_le_pow_iff_dvd._simp_1_2 u_1
_private.Mathlib.RingTheory.DedekindDomain.Ideal.Basic.0.instWfDvdMonoidIdeal._simp_1 u_1
_private.Mathlib.RingTheory.DedekindDomain.Ideal.Lemmas.0.Ideal.prime_of_isPrime._simp_1_1 u_2
_private.Mathlib.RingTheory.DedekindDomain.IntegralClosure.0.FiniteDimensional.exists_is_basis_in\
tegral._simp_1_1 0 u
_private.Mathlib.RingTheory.DedekindDomain.IntegralClosure.0.FiniteDimensional.exists_is_basis_in\
tegral._simp_1_1 u_2 u_1
_private.Mathlib.RingTheory.Finiteness.Basic.0.Submodule.fg_pi._simp_1_1 u_1 u_6
_private.Mathlib.RingTheory.Ideal.GoingUp.0.Ideal.exists_coeff_mem_comap_sdiff_comap_of_root_mem_\
sdiff._simp_1_1 u
_private.Mathlib.RingTheory.Ideal.Maps.0.Ideal.comap._simp_4 u_2 u_4
_private.Mathlib.RingTheory.Ideal.Prime.0.Ideal.isPrime_bot._simp_1 u u
_private.Mathlib.RingTheory.Ideal.Quotient.Operations.0.Ideal.quotientMap._simp_1 u_1
_private.Mathlib.RingTheory.Ideal.Quotient.Operations.0.Ideal.quotientMap._simp_1 u_4
_private.Mathlib.RingTheory.Ideal.Quotient.Operations.0.RingHom.kerLift_injective._simp_1_1 0 0 0
_private.Mathlib.RingTheory.Ideal.Quotient.Operations.0.RingHom.kerLift_injective._simp_1_1 u_1 u\
_1 u_1
_private.Mathlib.RingTheory.Ideal.Quotient.PowTransition.0.Submodule.eq_factor_of_eq_factor_succ.\
_proof_1_2
_private.Mathlib.RingTheory.Localization.Integral.0.IsFractionRing.isAlgebraic_iff'._simp_1_1 u v
_private.Mathlib.RingTheory.Localization.NormTrace.0.Algebra.map_leftMulMatrix_localization._simp\
_1_1 u_1 u_2 u_1,u_2^
_private.Mathlib.RingTheory.Multiplicity.0.emultiplicity_eq_of_dvd_of_not_dvd._simp_1_2 u_1
_private.Mathlib.RingTheory.MvPolynomial.Homogeneous.0.MvPolynomial.IsHomogeneous.prod._proof_1_\
3 u_1
_private.Mathlib.RingTheory.MvPolynomial.Homogeneous.0.MvPolynomial.IsHomogeneous.prod._proof_1_\
3 u_3
_private.Mathlib.RingTheory.OreLocalization.Ring.0.OreLocalization.instModuleOfIsScalarTower._sim\
p_1 u_2 u_1 u_1
_private.Mathlib.RingTheory.Polynomial.Subring.0.Polynomial.support_toSubring._simp_1_1 u
_private.Mathlib.RingTheory.Polynomial.Subring.0.Polynomial.support_toSubring._simp_1_1 v
_private.Mathlib.RingTheory.PowerBasis.0.PowerBasis.mem_span_pow'._simp_1_3 0
_private.Mathlib.RingTheory.PowerBasis.0.linearIndependent_pow._simp_1_3 u
_private.Mathlib.RingTheory.Teichmuller.0.Perfection.mk_teichmuller._simp_1_2 u_6
_private.Mathlib.RingTheory.Teichmuller.0.Perfection.teichmullerFun_sModEq._simp_1_1 u_6
_private.Mathlib.RingTheory.TwoSidedIdeal.Basic.0.TwoSidedIdeal.setLike._abel_1 u_1
_private.Mathlib.RingTheory.UniqueFactorizationDomain.Defs.0.UniqueFactorizationMonoid.induction_\
on_prime._simp_1_1 u_2
_private.Mathlib.RingTheory.WittVector.Complete.0.WittVector.isAdicCompleteIdealSpanP._simp_3 u_\
1 u_4
_private.Mathlib.RingTheory.WittVector.Frobenius.0.WittVector.map_frobeniusPoly._simp_1_4 u_2 u_\
1 u_1,u_2^
_private.Mathlib.RingTheory.WittVector.IsPoly.0.WittVector.oneIsPoly._simp_2
_private.Mathlib.RingTheory.WittVector.TeichmullerSeries.0.WittVector.dvd_sub_sum_teichmuller_ite\
rateFrobeniusEquiv_coeff._simp_1_1 u_1
_private.Mathlib.SetTheory.Cardinal.Basic.0.Cardinal.lift_sSup._simp_1_1 v v
_private.Mathlib.SetTheory.Cardinal.Basic.0.Cardinal.range_natCast._simp_1_3 u_1+
_private.Mathlib.SetTheory.Cardinal.NatCard.0.Finite.card_eq._simp_1_1 w w'
_private.Mathlib.SetTheory.Cardinal.Order.0.Cardinal.add_le_add' u
_private.Mathlib.SetTheory.Cardinal.Order.0.Cardinal.add_le_add' u_1
_private.Mathlib.SetTheory.Cardinal.Order.0.Cardinal.cast_succ u,v^
_private.Mathlib.SetTheory.Cardinal.Order.0.Cardinal.mk_set._simp_1_1 u_2
_private.Mathlib.SetTheory.Cardinal.SchroederBernstein.0.Function.Embedding.schroeder_bernstein_o\
f_rel._proof_1_3 u v
_private.Mathlib.SetTheory.Cardinal.ToNat.0.Cardinal.toNat_strictMonoOn._simp_1_2 u_1 u_1+
_private.Mathlib.SetTheory.Cardinal.ToNat.0.Cardinal.toNat_strictMonoOn._simp_1_2 u_1 u_3
_private.Mathlib.SetTheory.Cardinal.ToNat.0.Cardinal.toNat_strictMonoOn._simp_1_2 u_1 u_4
_private.Mathlib.Topology.Algebra.InfiniteSum.Defs.0.Summable.hasSum._proof_1_1 u_1 u_2
_private.Mathlib.Topology.Algebra.InfiniteSum.SummationFilter.0.SummationFilter.comap_uncondition\
al._simp_1_5 u_1 u_1
_private.Mathlib.Topology.Algebra.InfiniteSum.SummationFilter.0.SummationFilter.comap_uncondition\
al._simp_1_5 u_2,u_4^ u_1
_private.Mathlib.Topology.Algebra.Valued.ValuationTopology.0.Valued.hasBasis_nhds_zero._simp_1_2 \
v u
_private.Mathlib.Topology.Algebra.Valued.ValuationTopology.0.Valued.mem_nhds_zero._simp_1_1 u_2 u\
_1
_private.Mathlib.Topology.Algebra.Valued.ValuationTopology.0.Valued.mk'._simp_1 u_3 u_4
_private.Mathlib.Topology.Bornology.Basic.0.Bornology.isBounded_union._simp_1_1 u_2
_private.Mathlib.Topology.Compactness.Compact.0.IsCompact.elim_directed_family_closed._simp_1_1 u\
_1
_private.Mathlib.Topology.Compactness.Compact.0.IsCompact.inter_iInter_nonempty._simp_1_1 u_2
_private.Mathlib.Topology.Compactness.Compact.0.isCompact_of_finite_subcover._simp_1_2 u_1
_private.Mathlib.Topology.Compactness.Lindelof.0.isLindelof_of_countable_subcover._simp_1_2 u_1
_private.Mathlib.Topology.Constructions.0.CofiniteTopology.isOpen_iff._simp_1_1 u_1 u_2
_private.Mathlib.Topology.Constructions.0.interior_pi_set._simp_1_1 u v
_private.Mathlib.Topology.EMetricSpace.Diam.0.Metric.ediam_le_iff._simp_1_2 u_1 u_4
_private.Mathlib.Topology.Inseparable.0.inseparable_iff_forall_isClosed._simp_1_4
_private.Mathlib.Topology.Instances.ENNReal.Lemmas.0.ENNReal.tendsto_mul._simp_1_3 0 0 0
_private.Mathlib.Topology.Instances.ENNReal.Lemmas.0.ENNReal.tendsto_mul._simp_1_3 0 0 u_1
_private.Mathlib.Topology.Instances.ENNReal.Lemmas.0.ENNReal.tendsto_mul._simp_1_3 0 0 u_3
_private.Mathlib.Topology.Instances.ENNReal.Lemmas.0.ENNReal.tendsto_mul._simp_1_3 u_2 u_3 u_1
_private.Mathlib.Topology.Maps.Basic.0.Topology.IsInducing.dense_iff._simp_1_1 u_1 u_2
_private.Mathlib.Topology.MetricSpace.HausdorffDistance.0.IsOpen.exists_iUnion_isClosed._simp_1_\
6 u u_1
_private.Mathlib.Topology.MetricSpace.HausdorffDistance.0.Metric.continuous_infEDist._simp_1_2 0 0
_private.Mathlib.Topology.MetricSpace.HausdorffDistance.0.Metric.continuous_infEDist._simp_1_2 u_\
3 u_4
_private.Mathlib.Topology.MetricSpace.HausdorffDistance.0.Metric.infEDist_closure._simp_1_1 0
_private.Mathlib.Topology.MetricSpace.HausdorffDistance.0.Metric.infEDist_closure._simp_1_1 u
_private.Mathlib.Topology.MetricSpace.HausdorffDistance.0.Metric.infEDist_closure._simp_1_1 u_4
_private.Mathlib.Topology.MetricSpace.Isometry.0.isometry_iff_nndist_eq._simp_1_2
_private.Mathlib.Topology.MetricSpace.Pseudo.Constructions.0.Prod.pseudoMetricSpaceMax._simp_5 0+
_private.Mathlib.Topology.MetricSpace.Pseudo.Constructions.0.Prod.pseudoMetricSpaceMax._simp_5 u
_private.Mathlib.Topology.MetricSpace.Pseudo.Constructions.0.PseudoMetricSpace.induced._simp_1 u_3
_private.Mathlib.Topology.MetricSpace.Pseudo.Constructions.0.PseudoMetricSpace.induced._simp_3 u_\
1 u_2
_private.Mathlib.Topology.MetricSpace.Pseudo.Defs.0.Dense.exists_dist_lt._simp_1_1 u
_private.Mathlib.Topology.Neighborhoods.0.isOpen_iff_nhds._simp_1_1 u
_private.Mathlib.Topology.Neighborhoods.0.isOpen_iff_nhds._simp_1_1 u_6
_private.Mathlib.Topology.Neighborhoods.0.isOpen_iff_nhds._simp_1_1 u_7
_private.Mathlib.Topology.NhdsSet.0.mem_nhdsSet_iff_forall._simp_1_3 u_2 u_1
_private.Mathlib.Topology.Order.0.closure_induced._simp_1_3 u_3 u_5
_private.Mathlib.Topology.Order.0.continuous_inf_rng._simp_1_1 u v
_private.Mathlib.Topology.Order.0.continuous_sInf_rng._simp_1_1 u v
_private.Mathlib.Topology.Order.0.mem_nhds_induced._simp_1_2 u_1 u_2
_private.Mathlib.Topology.Order.AtTopBotIxx.0.comap_coe_nhdsLT_eq_atTop_iff._simp_1_3 u_4
_private.Mathlib.Topology.Order.AtTopBotIxx.0.comap_coe_nhdsLT_eq_atTop_iff._simp_1_4 u_1 u_2
_private.Mathlib.Topology.Order.Basic.0.nhds_eq_order._simp_1_4 u_1
_private.Mathlib.Topology.Order.Basic.0.tendsto_order._simp_1_1 u_1 u_2
_private.Mathlib.Topology.Order.Basic.0.tendsto_order._simp_1_2 ua ub ub+
_private.Mathlib.Topology.Order.Basic.0.tendsto_order._simp_1_3 u_2 u_1
_private.Mathlib.Topology.Order.IsLUB.0.ConditionallyCompleteLinearOrder.isCompact_Icc._proof_1_1\
0 u_1
_private.Mathlib.Topology.Order.IsLUB.0.ConditionallyCompleteLinearOrder.isCompact_Icc._simp_1_2 u
_private.Mathlib.Topology.Order.IsLUB.0.ConditionallyCompleteLinearOrder.isCompact_Icc._simp_1_2 \
u_1
_private.Mathlib.Topology.Order.LeftRightLim.0.Monotone.le_leftLim._simp_1_2 u_1
_private.Mathlib.Topology.Order.LeftRightNhds.0.mem_nhdsGT_iff_exists_Ioo_subset'._proof_1_2
_private.Mathlib.Topology.Order.OrderClosed.0.isOpen_lt._simp_1_1 v
_private.Mathlib.Topology.Order.T5.0.Set.compl_ordConnectedSection_ordSeparatingSet_mem_nhdsGE._s\
imp_1_2 u_1+
_private.Mathlib.Topology.Semicontinuity.Basic.0.ContinuousAt.comp_lowerSemicontinuousAt._simp_1_\
1 u_1 u_2
_private.Mathlib.Topology.Semicontinuity.Basic.0.lowerSemicontinuousAt_tsum._simp_1_1 u_1 u_2
_private.Mathlib.Topology.Separation.Basic.0.IsCompact.finite_compact_cover._simp_1_1 u_1
_private.Mathlib.Topology.Separation.Basic.0.IsCompact.finite_compact_cover._simp_1_3 u_1
_private.Mathlib.Topology.Separation.Basic.0.IsCompact.finite_compact_cover._simp_1_3 u_4
_private.Mathlib.Topology.Separation.Basic.0.IsCompact.finite_compact_cover._simp_1_3 u_5
_private.Mathlib.Topology.Separation.Basic.0.IsCompact.finite_compact_cover._simp_1_3 u_7
_private.Mathlib.Topology.Separation.Basic.0.SeparatedNhds.of_isCompact_isCompact_isClosed._simp_\
1_2 u_1
_private.Mathlib.Topology.Separation.Basic.0.isOpen_singleton_of_finite_mem_nhds._simp_1_1 u_1
_private.Mathlib.Topology.Separation.Basic.0.t1Space_TFAE._simp_1_12 u_1
_private.Mathlib.Topology.Separation.Basic.0.t1Space_TFAE._simp_1_12 u_4
_private.Mathlib.Topology.Separation.Basic.0.t1Space_TFAE._simp_1_16 0+
_private.Mathlib.Topology.Separation.Basic.0.t1Space_TFAE._simp_1_16 u
_private.Mathlib.Topology.Separation.Regular.0.regularSpace_TFAE._simp_1_5 u_2
_private.Mathlib.Topology.Separation.SeparatedNhds.0.Set.hasSeparatingCover_empty_left._simp_1_1 w
_private.Mathlib.Topology.UniformSpace.Basic.0.UniformSpace.comap._simp_1 u_1 u_2 0
_private.Mathlib.Topology.UniformSpace.Basic.0.UniformSpace.comap._simp_1 u_2 u u
_private.Mathlib.Topology.UniformSpace.Basic.0.UniformSpace.comap._simp_1 u_3 u_1 u_2
_private.Mathlib.Topology.UniformSpace.Basic.0.UniformSpace.comap._simp_1 u_3 u_4 u_4
_private.Mathlib.Topology.UniformSpace.Basic.0.closure_eq_uniformity._simp_1_1 u_1 0
_private.Mathlib.Topology.UniformSpace.Cauchy.0.DiscreteUniformity.eq_pure_of_cauchy._simp_1_2 u_\
1 u_2
_private.Mathlib.Topology.UniformSpace.Cauchy.0.UniformSpace.secondCountable_of_separable._simp_\
1 0 0+ 0
_private.Mathlib.Topology.UniformSpace.Cauchy.0.UniformSpace.secondCountable_of_separable._simp_\
1 u_1 u_1+ 0
_private.Mathlib.Topology.UniformSpace.Cauchy.0.UniformSpace.secondCountable_of_separable._simp_\
1 u_2 u_1+ 0
_private.Mathlib.Topology.UniformSpace.Cauchy.0.UniformSpace.secondCountable_of_separable._simp_\
1 u_3 u_4 u_7
_private.Mathlib.Topology.UniformSpace.Cauchy.0.UniformSpace.secondCountable_of_separable._simp_\
1 ua ua+ 0
_private.Mathlib.Topology.UniformSpace.Defs.0.Filter.HasBasis.uniformContinuousOn_iff._simp_1_2 u\
_1 u_1
_private.Mathlib.Topology.UniformSpace.Defs.0.Filter.HasBasis.uniformContinuousOn_iff._simp_1_4 \
u u
_private.Mathlib.Topology.UniformSpace.UniformEmbedding.0.IsUniformInducing.uniformContinuous_iff\
._simp_1_1 u_1 u_1
_private.Mathlib.Topology.UniformSpace.UniformEmbedding.0.isComplete_image_iff._simp_1_2 u_1 u_2
_private.Mathlib.Topology.UniformSpace.UniformEmbedding.0.isComplete_image_iff._simp_1_2 u_1 u_5
_private.Mathlib.Topology.UniformSpace.UniformEmbedding.0.isComplete_image_iff._simp_1_2 u_3 u_5
_private.OAI.NumberTheory.Beal.Asymptotic.0.OAI.NumberTheory.Beal.Asymptotic.instIsStrictOrderedM\
oduleReal._simp_2 0 u_2
_private.OAI.NumberTheory.Beal.Asymptotic.0.OAI.NumberTheory.Beal.Asymptotic.instIsStrictOrderedM\
oduleReal._simp_2 u_1 u_2
_private.OAI.NumberTheory.Beal.Asymptotic.0.OAI.NumberTheory.Beal.Asymptotic.instLinearOrder._pro\
of_3 u_1
_private.OAI.NumberTheory.Beal.Asymptotic.0.OAI.NumberTheory.Beal.Asymptotic.instLinearOrder._pro\
of_6 u_1
_private.OAI.NumberTheory.Beal.Bose.Measure.0.OAI.NumberTheory.Beal.LocalModel.BoseImpl.Radial.hi\
nge_id
_private.OAI.NumberTheory.Beal.Bose.Measure.0.OAI.NumberTheory.Beal.LocalModel.BoseImpl.q
_private.OAI.NumberTheory.Beal.Bose.RadialBounds.0.OAI.NumberTheory.Beal.LocalModel.BoseImpl.inte\
rp_test
_private.OAI.NumberTheory.Beal.Bose.RadialBounds.0.OAI.NumberTheory.Beal.LocalModel.BoseImpl.quer\
y_score
_private.OAI.NumberTheory.Beal.Bose.ResidueLabels.0.OAI.NumberTheory.Beal.LocalModel.teich_integr\
al'
_private.OAI.NumberTheory.Beal.Calibration.Calibrate.0.OAI.NumberTheory.Beal.Calibration.PolarAux\
.Row.mult
_private.OAI.NumberTheory.Beal.Calibration.Calibrate.0.OAI.NumberTheory.Beal.Calibration.PolarAux\
.Row.typed_hybrid
_private.OAI.NumberTheory.Beal.Calibration.Calibrate.0.OAI.NumberTheory.Beal.Calibration.PolarAux\
.Row.z_eq
_private.OAI.NumberTheory.Beal.Calibration.MoveCosts.0.OAI.NumberTheory.Beal.Calibration.GS.det_m\
ap
_private.OAI.NumberTheory.Beal.Calibration.SweepSetup.0.OAI.NumberTheory.Beal.Calibration.left_in\
v_of_right_inv 0 0
_private.OAI.NumberTheory.Beal.Calibration.TaperThermal.0.OAI.NumberTheory.Beal.Calibration.Taper\
.low_le._simp_1_2
_private.OAI.NumberTheory.Beal.Calibration.TreeDefinitions.0.OAI.NumberTheory.Beal.Calibration.Tr\
ee.Frame.sound_tensor._simp_1_4 0 u_4 u_3
_private.OAI.NumberTheory.Beal.Cone.Back.0.OAI.NumberTheory.Beal.Cone.Proof.mixed
_private.OAI.NumberTheory.Beal.Cone.Back.0.OAI.NumberTheory.Beal.Cone.Proof.taps_split._simp_1_2 \
u_1
_private.OAI.NumberTheory.Beal.Cone.Back.0.OAI.NumberTheory.Beal.Cone.Proof.taps_split._simp_1_3 \
0+
_private.OAI.NumberTheory.Beal.Cone.Rear.0.OAI.NumberTheory.Beal.Cone.Proof.top_union
_private.OAI.NumberTheory.Beal.Cone.Rear.0.OAI.NumberTheory.Beal.Cone.Proof.xpos
_private.OAI.NumberTheory.Beal.Cyclic.BridgeBounds.0.OAI.NumberTheory.Beal.Cyclic.Bridge.frame_co\
st
_private.OAI.NumberTheory.Beal.Cyclic.BridgeBounds.0.OAI.NumberTheory.Beal.Cyclic.Bridge.outer
_private.OAI.NumberTheory.Beal.Cyclic.BridgeBounds.0.OAI.NumberTheory.Beal.Cyclic.Bridge.rows
_private.OAI.NumberTheory.Beal.Cyclic.BridgeBounds.0.OAI.NumberTheory.Beal.Cyclic.Bridge.sum_rows
_private.OAI.NumberTheory.Beal.Cyclic.BridgeBounds.0.OAI.NumberTheory.Beal.Cyclic.Bridge.width_eq
_private.OAI.NumberTheory.Beal.Degree.PowerBody.0.OAI.NumberTheory.Beal.Cone.Body.wire_power._sim\
p_1_1 u_1
_private.OAI.NumberTheory.Beal.Degree.SingularValues.0.OAI.NumberTheory.Beal.Degree.size_dia._sim\
p_1_1
_private.OAI.NumberTheory.Beal.Degree.Span.0.OAI.NumberTheory.Beal.Degree.TestGrid.point
_private.OAI.NumberTheory.Beal.Degree.Span.0.OAI.NumberTheory.Beal.Degree.TestGrid.weight
_private.OAI.NumberTheory.Beal.Degree.Transfer.0.OAI.NumberTheory.Beal.Degree.Load.translate._sim\
p_1_1 0
_private.OAI.NumberTheory.Beal.Degree.Transfer.0.OAI.NumberTheory.Beal.Degree.Penalty.transfer._s\
imp_1_1
_private.OAI.NumberTheory.Beal.Gauss.MeanFormula.0.OAI.NumberTheory.Beal.Gauss.thermal
_private.OAI.NumberTheory.Beal.Gauss.PriceAt.0.OAI.NumberTheory.Beal.powAbs._proof_1
_private.OAI.NumberTheory.Beal.Gauss.PriceAt.0.OAI.NumberTheory.Beal.powAbs._proof_4
_private.OAI.NumberTheory.Beal.Gauss.PriceAt.0.OAI.NumberTheory.Beal.priceScale._proof_2
_private.OAI.NumberTheory.Beal.Jets.Peel.0.OAI.NumberTheory.Beal.p_pos
_private.OAI.NumberTheory.Beal.Jets.Prism.0.OAI.NumberTheory.Beal.Jets.Prism.common_teich._simp_1\
_1 u
_private.OAI.NumberTheory.Beal.Jets.StageRings.0.OAI.NumberTheory.Beal.Jets.Over.basis._proof_1
_private.OAI.NumberTheory.Beal.LocalModel.Construction.0.OAI.NumberTheory.Beal.LocalModel.Constru\
ction.RingAt
_private.OAI.NumberTheory.Beal.LocalModel.Construction.0.OAI.NumberTheory.Beal.LocalModel.Constru\
ction.ball
_private.OAI.NumberTheory.Beal.NeutralSubstitution.Gap.0.OAI.NumberTheory.Beal.NeutralSubstitutio\
n.play._proof_1
_private.OAI.NumberTheory.Beal.PrimeEstimate.Contour.0.OAI.NumberTheory.Beal.PrimeEstimate.exp_on\
e_le
_private.OAI.NumberTheory.Beal.PrimeEstimate.Disk.0.OAI.NumberTheory.Beal.PrimeEstimate.peel_boun\
d._simp_1_5 u_1
_private.OAI.NumberTheory.Beal.ProbeCalculus.Decoupling.0.OAI.NumberTheory.Beal.ProbeCalculus.Ctx\
.price_mid._simp_1_2 u_1
_private.OAI.NumberTheory.Beal.ProbeCalculus.Decoupling.0.OAI.NumberTheory.Beal.ProbeCalculus.ray\
_bound._simp_1_1 u_1
_private.OAI.NumberTheory.Beal.ProbeCalculus.ProbeAngular.0.OAI.NumberTheory.Beal.ProbeCalculus.P\
robe.len_split._simp_1_1 0
_private.OAI.NumberTheory.Beal.ProbeCalculus.ProbeAngular.0.OAI.NumberTheory.Beal.ProbeCalculus.P\
robe.len_split._simp_1_1 u_1
_private.OAI.NumberTheory.Beal.ProbeCalculus.ProbeShift.0.OAI.NumberTheory.Beal.ProbeCalculus.Pro\
be.shiftSeq_tapSeq._simp_1_3
_private.OAI.NumberTheory.Beal.ProbeCalculus.RawProbes.0.OAI.NumberTheory.Beal.ProbeCalculus.Ctx.\
At.pair._simp_1_2
_private.OAI.NumberTheory.Beal.ProbeCalculus.RawProbes.0.OAI.NumberTheory.Beal.ProbeCalculus.Ctx.\
at_pi._simp_1_2 u_1
_private.OAI.NumberTheory.Beal.ProbeCalculus.ReadInterpolation.0.OAI.NumberTheory.Beal.ProbeCalcu\
lus.Ctx.price_slide._simp_1_1 0
_private.OAI.NumberTheory.Beal.ProbeCalculus.ReadInterpolation.0.OAI.NumberTheory.Beal.ProbeCalcu\
lus.Ctx.price_slide._simp_1_2 u_1
_private.OAI.NumberTheory.Beal.ProbeCalculus.ReadLogic.0.OAI.NumberTheory.Beal.ProbeCalculus.Read\
.instSemilatticeSup._proof_6
_private.OAI.NumberTheory.Beal.ProbeCalculus.ReadLogic.0.OAI.NumberTheory.Beal.ProbeCalculus.Worl\
d.sees_finset_sup._simp_1_1 u_3
_private.OAI.NumberTheory.Beal.ProbeCalculus.SaturationSupplies.0.OAI.NumberTheory.Beal.ProbeCalc\
ulus.World.assigns_pi._simp_1_2
_private.OAI.NumberTheory.Beal.Profile.Definitions.0.OAI.NumberTheory.Beal.ScaledModel.win._proof\
_1
_private.OAI.NumberTheory.Beal.Profile.RasterDensity.0.OAI.NumberTheory.Beal.LocalModel.G.level_l\
sc
_private.OAI.NumberTheory.Beal.Profile.RasterExpression.0.OAI.NumberTheory.Beal.LocalModel.G.Span\
.lipschitz._simp_1_1 u_1
_private.OAI.NumberTheory.Beal.Profile.RasterExpression.0.OAI.NumberTheory.Beal.LocalModel.G.Span\
.lipschitz._simp_1_2 u_1
_private.OAI.NumberTheory.Beal.Profile.ZoomSaturation.0.OAI.NumberTheory.Beal.ScaledModel.Zooming\
.win_hinge._simp_1_1 u_1
_private.OAI.NumberTheory.Beal.Rate.Pair.0.OAI.NumberTheory.Beal.Rate.Ladder.Fits.lit._proof_1_8
_private.OAI.NumberTheory.Beal.ScaledModel.ProfileClosure.0.OAI.NumberTheory.Beal.ScaledModel.Rea\
lizesProfile.of_cover._simp_1_2 u_2
_private.OAI.NumberTheory.Beal.SectorTap.Basic.0.OAI.NumberTheory.Beal.ProbeCalculus.SectorTap.se\
q._proof_1
_private.OAI.NumberTheory.Beal.Sensor.Main.0.OAI.NumberTheory.Beal.WindowPrice.Mux.Schedule.Run.C\
odes
_private.OAI.NumberTheory.Beal.Sensor.Main.0.OAI.NumberTheory.Beal.WindowPrice.Mux.Schedule.Run.c\
odes_glob
_private.OAI.NumberTheory.Beal.Sensor.Main.0.OAI.NumberTheory.Beal.WindowPrice.Mux.cost_eq
_private.OAI.NumberTheory.Beal.SpectralBound.GlobalEstimate.0.OAI.NumberTheory.Beal.SpectralBound\
.eventually_disjoint._simp_1_2 u_1
_private.OAI.NumberTheory.Beal.SpectralBound.Inequality.0.OAI.NumberTheory.Beal.SpectralBound.rec\
ord
_private.OAI.NumberTheory.Beal.SpectralBound.Markers.0.OAI.NumberTheory.Beal.SpectralBound.Cell.s\
hallow_le._simp_1_3 u_2 u_3
_private.OAI.NumberTheory.Beal.SpectralBound.PrimeErrors.0.OAI.NumberTheory.Beal.Echo.rescale
_private.OAI.NumberTheory.Beal.Width.Shape.0.OAI.NumberTheory.Beal.Width.exists_candidates._simp_\
1_1 u_1
_private.OAI.NumberTheory.Beal.Width.Step.0.OAI.NumberTheory.Beal.Width.Run.pfx_typed
_private.OAI.NumberTheory.Beal.Width.Step.0.OAI.NumberTheory.Beal.Width.Run.step._simp_1_3 0 0
_private.OAI.NumberTheory.Beal.WindowPrice.Existence.0.OAI.NumberTheory.Beal.WindowPrice.Pool.W_c\
ost
_private.OAI.NumberTheory.Beal.WindowPrice.Existence.0.OAI.NumberTheory.Beal.WindowPrice.Pool.str\
etch
_private.OAI.NumberTheory.Beal.WindowPrice.Existence.0.OAI.NumberTheory.Beal.WindowPrice.Pool.str\
etch_v
_private.OAI.NumberTheory.Beal.WindowProtocol.Balance.0.OAI.NumberTheory.Beal.WindowPrice.Mux.mom\
ent
_private.OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Descent.0.OAI.NumberTheory.ExtendedRiem\
annHypothesis.Price.Tower.local_nonempty
_private.OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Direct.0.OAI.NumberTheory.ExtendedRiema\
nnHypothesis.FlexPrice.word_block._simp_1_1 u_1 u_4
_private.OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Envelope.Extract.0.OAI.NumberTheory.Ext\
endedRiemannHypothesis.Envelope.OrbitCone.inherit_eq u_1
_private.OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Envelope.Minorant.0.OAI.NumberTheory.Ex\
tendedRiemannHypothesis.Envelope.expW_soft
_private.OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Envelope.Minorant.0.OAI.NumberTheory.Ex\
tendedRiemannHypothesis.Envelope.q_eq_zero
_private.OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Envelope.Minorant.0.OAI.NumberTheory.Ex\
tendedRiemannHypothesis.Envelope.q_upper
_private.OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Joint.Exterior.0.OAI.NumberTheory.Exten\
dedRiemannHypothesis.Price.Joint.anticommutator._simp_1_1 u_2+
_private.OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Joint.Split.0.OAI.NumberTheory.Extended\
RiemannHypothesis.Price.Joint.placed
_private.OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Joint.Split.0.OAI.NumberTheory.Extended\
RiemannHypothesis.Price.real_between._simp_1_4 0
_private.OAI.NumberTheory.ExtendedRiemannHypothesis.Price.View.Defs.0.OAI.NumberTheory.ExtendedRi\
emannHypothesis.View.map._simp_1 u+
_private.OAI.NumberTheory.Transcendence.Arith.Place.Product.0.OAI.NumberTheory.Transcendence.Arit\
h.Place.finprod_split._proof_1_1 u_1
_private.OAI.NumberTheory.Transcendence.Schanuel.Cube.Scaffold.0.OAI.NumberTheory.Transcendence.S\
chanuel.Cube.zoom._proof_1
_private.OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.Signs.0.OAI.NumberTheory.Transcende\
nce.Schanuel.TensorHeight.tintMask._simp_1_1
_private.OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Square.0.OAI.NumberTheory.Transcende\
nce.Schanuel.TensorPrice.Square.stock_split._simp_1_2 0
_private.OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Energy.0.OAI.NumberTheory.Transcende\
nce.Shared.SpectralBooks.sup_pos
_private.OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.0.OAI.NumberTheory.Transcend\
ence.Shared.SpectralBooks.Fermion.exists_integral_factors._simp_1_1 u_2
_private.OAI.NumberTheory.Transcendence.Shared.SpectralBooks.Fermion.0.OAI.NumberTheory.Transcend\
ence.Shared.SpectralBooks.Fermion.split_entry
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.DSLGrid.0.OAI.NumberTheory.Transcendence.\
Tensor.Diagonal.LoomGrid.cell_glue._simp_1_1 0
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.DSLGrid.0.OAI.NumberTheory.Transcendence.\
Tensor.Diagonal.LoomGrid.cell_glue._simp_1_1 u
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.DSLGrid.0.OAI.NumberTheory.Transcendence.\
Tensor.Diagonal.LoomGrid.cell_glue._simp_1_1 u_1
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.DSLGrid.0.OAI.NumberTheory.Transcendence.\
Tensor.Diagonal.LoomGrid.cell_glue._simp_1_1 u_2
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.DiskRouting.0.OAI.NumberTheory.Transcende\
nce.Tensor.Diagonal.Map.Minor.rows
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.GrammarExpand.0.OAI.NumberTheory.Transcen\
dence.Tensor.Diagonal.Grammar.Params.accept_sum._simp_1_3
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.GrammarExpand.0.OAI.NumberTheory.Transcen\
dence.Tensor.Diagonal.Grammar.Params.alternatives
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.GrammarExpand.0.OAI.NumberTheory.Transcen\
dence.Tensor.Diagonal.Grammar.Params.fresh._proof_2
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.GrammarReset.0.OAI.NumberTheory.Transcend\
ence.Tensor.Diagonal.Grammar.Init.well._proof_1_1
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.GrammarSpec.0.OAI.NumberTheory.Transcende\
nce.Tensor.Diagonal.Knit.existsUnique_valid._simp_1_1 u_1
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.GrammarSpec.0.OAI.NumberTheory.Transcende\
nce.Tensor.Diagonal.Knit.existsUnique_valid._simp_1_1 v
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.HostCargo.0.OAI.NumberTheory.Transcendenc\
e.Tensor.Diagonal.Host.Cargo.total_at_cut._simp_1_1 0
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.HostCargo.0.OAI.NumberTheory.Transcendenc\
e.Tensor.Diagonal.Host.Cargo.total_at_cut._simp_1_2
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.HostNetwork.0.OAI.NumberTheory.Transcende\
nce.Tensor.Diagonal.Host.shift._proof_1
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.HostSimulate.0.OAI.NumberTheory.Transcend\
ence.Tensor.Diagonal.Host.Sim.Session.admissible_plans._simp_1_5
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.HostSimulate.0.OAI.NumberTheory.Transcend\
ence.Tensor.Diagonal.Host.Sim.Session.allowed_none._simp_1_2 u+
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.HostSimulate.0.OAI.NumberTheory.Transcend\
ence.Tensor.Diagonal.Host.Sim.Session.allowed_none._simp_1_2 u_1
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Jobs.0.OAI.NumberTheory.Transcendence.Ten\
sor.Diagonal.Jobs.Faithful.grouped u_1 u_2 u_3 u_4
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Jobs.0.OAI.NumberTheory.Transcendence.Ten\
sor.Diagonal.Recut.Capsule.profile_bound._simp_1_1 u_1 u_4
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Jobs.0.OAI.NumberTheory.Transcendence.Ten\
sor.Diagonal.Recut.Capsule.profile_bound._simp_1_2 u_2
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PatchDecoder.0.OAI.NumberTheory.Transcend\
ence.Tensor.Diagonal.Patch.Decoder.fork._simp_1_5 u u
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PatchFinish.0.OAI.NumberTheory.Transcende\
nce.Tensor.Diagonal.Patch.ker_expand._simp_1_5 u_1 v,w^ v,w^ v,w^
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PatchFinish.0.OAI.NumberTheory.Transcende\
nce.Tensor.Diagonal.Patch.quantize._simp_1_6 u_1
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PatchFinish.0.OAI.NumberTheory.Transcende\
nce.Tensor.Diagonal.Patch.quantize._simp_1_6 u_2
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PatchFinish.0.OAI.NumberTheory.Transcende\
nce.Tensor.Diagonal.Patch.simultaneous._simp_1_2 0
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PatchFinish.0.OAI.NumberTheory.Transcende\
nce.Tensor.Diagonal.Patch.simultaneous._simp_1_2 u_1
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseA.0.OAI.NumberTheory.Transcendence.T\
ensor.Diagonal.Loom.row_fast
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseABus.0.OAI.NumberTheory.Transcendenc\
e.Tensor.Diagonal.Bus.accepted_iff._simp_1_4 u_3
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseALoom.0.OAI.NumberTheory.Transcenden\
ce.Tensor.Diagonal.Loom.CutParams.sparsity_le._simp_1_3 0
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseBOutput.0.OAI.NumberTheory.Transcend\
ence.Tensor.Diagonal.Recut.Stage.aggregate_charges._simp_1_4 0
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseBOutput.0.OAI.NumberTheory.Transcend\
ence.Tensor.Diagonal.Recut.Stage.aggregate_charges._simp_1_4 u_1
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseBOutput.0.OAI.NumberTheory.Transcend\
ence.Tensor.Diagonal.Recut.Stage.key_checks._simp_1_2 u_1
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseBOutput.0.OAI.NumberTheory.Transcend\
ence.Tensor.Diagonal.Recut.Stage.key_checks._simp_1_4 0
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseBOutput.0.OAI.NumberTheory.Transcend\
ence.Tensor.Diagonal.Recut.Stage.mix_fast._simp_1_1
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseBRows.0.OAI.NumberTheory.Transcenden\
ce.Tensor.Diagonal.Recut.Stage.decode._simp_1_1 u_1
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseBRows.0.OAI.NumberTheory.Transcenden\
ce.Tensor.Diagonal.Recut.Stage.each
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseBRows.0.OAI.NumberTheory.Transcenden\
ce.Tensor.Diagonal.Recut.Stage.tokens_iff._simp_1_1 u_1+ u_1+ u_1+
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SeparatorConstruction.0.OAI.NumberTheory.\
Transcendence.Tensor.Diagonal.Separator.Round.solution_iff._simp_1_12 u v
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SeparatorConstruction.0.OAI.NumberTheory.\
Transcendence.Tensor.Diagonal.Separator.hit._simp_1_2 u_4
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SeparatorMeso.0.OAI.NumberTheory.Transcen\
dence.Tensor.Diagonal.Separator.Fast.alphabet._proof_2
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SeparatorProgress.0.OAI.NumberTheory.Tran\
scendence.Tensor.Diagonal.Separator.Step.centers._simp_1_2
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SeparatorProgress.0.OAI.NumberTheory.Tran\
scendence.Tensor.Diagonal.Separator.degree_coarsen._simp_1_5 u+
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SeparatorProgress.0.OAI.NumberTheory.Tran\
scendence.Tensor.Diagonal.Separator.degree_coarsen._simp_1_5 u_1+
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SeparatorProgress.0.OAI.NumberTheory.Tran\
scendence.Tensor.Diagonal.Separator.degree_coarsen._simp_1_5 u_3+
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SeparatorProgress.0.OAI.NumberTheory.Tran\
scendence.Tensor.Diagonal.Separator.hist._simp_1_2 u_1
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SeparatorProgress.0.OAI.NumberTheory.Tran\
scendence.Tensor.Diagonal.Separator.layer._simp_1_1 u
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SeparatorProgress.0.OAI.NumberTheory.Tran\
scendence.Tensor.Diagonal.Separator.layer._simp_1_1 u_2
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SocketCharge.0.OAI.NumberTheory.Transcend\
ence.Tensor.Diagonal.socketCharge_sparse._simp_1_1 0+
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SocketCharge.0.OAI.NumberTheory.Transcend\
ence.Tensor.Diagonal.socketCharge_sparse._simp_1_1 u'
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SocketCharge.0.OAI.NumberTheory.Transcend\
ence.Tensor.Diagonal.socketCharge_sparse._simp_1_1 u_1,u_2^
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SocketCharge.0.OAI.NumberTheory.Transcend\
ence.Tensor.Diagonal.socketCharge_sparse._simp_1_1 u_4
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SocketCharge.0.OAI.NumberTheory.Transcend\
ence.Tensor.Diagonal.socketCharge_sparse._simp_1_1 w
_private.OAI.NumberTheory.Transcendence.Tensor.Diagonal.SoupFast.0.OAI.NumberTheory.Transcendence\
.Tensor.Diagonal.Codec.Emits.test_zero._simp_1_1 0+ 0+
_private.OAI.NumberTheory.Transcendence.Tensor.Price.Width.0.OAI.NumberTheory.Transcendence.Tenso\
r.Flat.Tight.triangle._simp_1_2 u_1
_private.OAI.NumberTheory.Transcendence.Tensor.WireGeometry.Crossing.0.OAI.NumberTheory.Transcend\
ence.Tensor.WireGeometry.Cut.eval
_private.OAI.NumberTheory.Transcendence.Tensor.WireGeometry.Crossing.0.OAI.NumberTheory.Transcend\
ence.Tensor.WireGeometry.rev
abs_of_nonneg u_1
abs_sup_sub_sup_le_abs u_1
addGroupFilterBasisOfComm._proof_2 u_1
addOrderOf u_1
add_add_add_comm u_1,u_2^
add_add_add_comm u_3
add_add_sub_cancel u_2
add_eq_left u_4
add_eq_right u_4
add_eq_zero._simp_1 u_1
add_eq_zero._simp_1 u_4
add_eq_zero_iff_eq_neg u_3
add_le_add u_1
add_le_add u_5
add_le_add_iff_left._simp_1 u_1
add_le_add_iff_right._simp_1 0
add_le_add_iff_right._simp_1 u
add_le_add_iff_right._simp_1 u_1
add_le_add_left u
add_le_add_left u_1
add_le_add_right u
add_le_of_le_of_nonpos u_1
add_le_of_nonpos_left u_1
add_le_of_nonpos_right u_1
add_left_cancel_iff u_3
add_left_inj._simp_1 0
add_left_inj._simp_1 u_1
add_left_mono u_1
add_ne_add_right u_1
add_neg_add_add_cancel u_3
add_neg_cancel_comm_assoc u_1
add_neg_cancel_left u_3
add_neg_cancel_right u_1
add_neg_cancel_right u_3
add_neg_eq_iff_eq_add u_2
add_neg_eq_iff_eq_add u_6
add_neg_eq_zero u_1
add_neg_eq_zero u_3
add_nonneg 0
add_nonneg u_1
add_nsmul u_3
add_one_mul u
add_one_zsmul u_3
add_pow_expChar_pow_of_commute u_1
add_right_cancel_iff 0
add_right_comm u_1
add_right_inj._simp_1 0
add_right_injective 0
add_right_injective u_3
add_right_mono u_1
add_sub_add_left_eq_sub u_1
add_sub_add_right_eq_sub u_1
add_sub_cancel 0
add_sub_cancel u_3
add_sub_cancel_left u_2
add_sub_right_comm u_1
add_tsub_le_left 0
add_zsmul u_3
aemeasurable_zero u_2 u_3
aestronglyMeasurable_indicator_iff u_1 u_4
aestronglyMeasurable_smul_const_iff u_1 u_7 u_8
algEquivEquivAlgHom._proof_2 u u_1
algEquivEquivAlgHom._proof_2 u v
algEquivEquivAlgHom._proof_2 u_1 u_2
algEquivEquivAlgHom._proof_2 u_1 u_3
algEquivEquivAlgHom._proof_3 u_1 u_2
algebraMap.coe_mul u_1 u_1
algebraMap.coe_mul u_1 u_3
algebraMap.coe_mul u_2 u_1
algebraMap.coe_mul u_3 u_1
algebraMap.coe_mul u_4 u_3
algebraMap.coe_mul v w
algebraMap.coe_natCast 0 0
algebraMap.coe_neg 0 0
algebraMap.coe_neg u_3 u_3
algebraMap.coe_pow u_1 u_3
algebraMap.coe_sub 0 0
algebraMap.coe_sum 0 0 0
algebraMap.coe_zero 0 u_4
algebraMap.coe_zero u_1 u_3
algebraMap.coe_zero u_1 v
algebraMap.coe_zero u_3 u_3
algebraMap.coe_zero u_4 u_3
algebraMap.coe_zero u_4 u_5
algebraMap.coe_zero u_6 u_5
algebra_compatible_smul u_1 u_3 u_3
algebra_compatible_smul u_2 u_3 u_1
and_iff_not_or_not
and_iff_right_of_imp
and_not_self
apply_dite u_2+ u_1+
apply_dite u_9+ u_9+
apply_ite 0+ u_1+
apply_ite u_1+ 0+
apply_ite u_1+ u_1+
apply_ite u_2+ u_2+
apply_ite u_3+ u_3+
apply_ite u_5+ u_7+
apply_ite u_8+ u_8+,u_9+^
apply_ite u_9+ u_8+,u_9+^
associated_iff_eq u_2
associated_mul_unit_left u_2
basisOfPiSpaceOfLinearIndependent._proof_1 0 u_1
basisOfPiSpaceOfLinearIndependent._proof_1 u_3 u_1
basisOfPiSpaceOfLinearIndependent._proof_3 0 0
basisOfPiSpaceOfLinearIndependent._proof_3 u 0
bddAbove_Iio u_1
bddAbove_insert u_1
bddAbove_union u_1
beq_of_eq 0
beq_of_eq u_1
beq_self_eq_true 0
biInf_inf u u+
bne_iff_ne._simp_1 u_1
bot_inf_eq u_1
bot_le 0
bot_le u_1
bot_le u_2
bot_lt_iff_ne_bot u
bot_lt_of_lt 0
bot_lt_of_lt u
bot_sup_eq 0+
bot_unique u_2+
chainClosure_maxChain u_1
ciSup_const 0 0+
ciSup_le_iff u_1 u_4
ciSup_neg u_1
ciSup_of_empty u_1 u_4
ciSup_of_empty u_2 u_4
ciSup_unique u_1 u_4
circleIntegral 0
circleIntegral v
circleMap_ne_center
closure u_2
closure_Ico 0
closure_induced 0 0
comp_mul_left u_1
compare_lt_iff_lt u_1
compl_injective u
compl_le_of_compl_le u_1
cond.eq_1 0+
cond.eq_1 u_1+
cond.eq_2 u_1+
congrArg 0+,u_1+^ u_1+
congrArg 0+,u_1^ 0+,u_1^
congrArg 0+,u_1^ u_1
congrArg u_1+ u_1+,u_2+^
congrArg u_1+,u_2+^ 0+
congrArg u_1+,u_4+^ u_4+,u_1+^
congrArg u_2 u_4
congrArg u_2+ u_1+,u_4+^
congrArg u_2+,u_3+^ u_2+,u_3+^
congrArg u_3 u_1
congrArg u_3+ 0+
congrArg u_4 u_2
congrArg u_4+,u_1+^ u_1+,u_4+^
congrArg₂ u_1+ u_1+ u_1+
congrFun u_1 u_1
congrFun u_1+ 0+
congrFun' 0+,u_1^ 0+
congrFun' u_2+ u_1+
congrFun' u_2+,u_1+^ 0+
congrFun' u_2+,u_3+^ 0+
congrFun' u_4+ u_1+
congr_arg_heq 0++ 0+
congr_arg_heq u+ v+
congr_arg_heq u++ u+
congr_arg_heq u+,w+^ 0+
congr_arg_heq uB+ 0+
congr_arg_heq u_1+ u_3+
congr_arg_heq u_1+,u_2+^ u_1+,u_2+^
congr_arg_heq u_1+,u_3+^ u_1+,u_3+^
congr_arg_heq u_1+,u_3+^,u_4+^ 0+
congr_arg_heq u_1+,u_5+^ u_5+
congr_arg_heq u_1+,u_7+^ 0+
congr_arg_heq u_13+ 0+
congr_arg_heq u_2+ u_2+
congr_arg_heq u_2+ u_3+
congr_arg_heq u_2+,u_3+^ 0+
congr_arg_heq u_2+,v+^ v+
congr_arg_heq u_3+ u_1+
congr_arg_heq u_5++ u_5++
congr_arg_heq u_6+ u_6+
congr_arg_heq v+ v++
congr_arg_heq v+,w+^ v+,w+^
conj_trivial 0
continuousAt_id' 0
continuousMul_induced 0 0 0
continuous_add u_1
continuous_add_const u_1
continuous_apply_apply 0 0 0
continuous_const 0 u_5
continuous_fst 0 0
continuous_fst 0 u_1
continuous_fst u_1 u_2
continuous_fst u_1,u_3^ u_2,u_3^
continuous_fst u_3,u_4^ u_3,u_4^
continuous_fst u_6 u_7
continuous_iff_le_induced u_1 u_2
continuous_induced_dom 0+ 0+
continuous_induced_rng u_2 u_2 u_2
continuous_list_sum u_1 u_3 u_5
continuous_mul_const 0
continuous_multiset_sum u_1 u_3 u_5
continuous_norm u_4
continuous_pow u_3
continuous_snd 0 u_1
continuous_snd u u
continuous_snd u_1 u_2
continuous_snd u_1,u_3^ u_2,u_3^
continuous_snd u_3,u_4^ u_3,u_4^
continuous_snd u_6 u_7
contravariant_swap_add_of_contravariant_add u_2
covariant_swap_add_of_covariant_add u_1+
covariant_swap_add_of_covariant_add u_2
csInf_le_csInf u_1
csSup_le_iff u_1
csSup_singleton u_1
decide_eq_true_eq
decide_eq_true_iff
definition._proof_2._@.Mathlib.MeasureTheory.Measure.Typeclasses.Finite.1878421158._hygCtx._hyg.\
2 u_1
deriv_const 0 0
deriv_mul_const_field 0 0
dif_pos 0+
differentiableAt_const u_1 u_2 u_4
discrim._proof_1
disjoint_compl_right u_2
disjoint_iff u_1
disjoint_sdiff_self_right u
disjoint_top u_2
dist_nndist u_2
dist_pi_le_iff u_1 u_4
dist_pi_le_iff u_2 u_3
dist_zero_left u_3
dist_zero_right u_2
dite u_9+
dite.congr_simp u+
dite.congr_simp u_1+
dite_eq_left 0++
dite_eq_left u_2+,u_3+^
dite_eq_left_of_eq_true u_3
dite_eq_right v+
dite_eq_right_iff._simp_1 u_1
dite_eq_right_iff._simp_1 u_1+
dite_eq_right_of_eq_false u_2+,u_5+^
dite_eq_right_of_eq_false u_5+,u_7+^
div_div_eq_mul_div u_1
div_eq_div_iff 0
div_eq_iff 0
div_eq_mul_inv u_4
div_eq_mul_inv u_6
div_eq_one_iff_eq 0
div_le_div_iff₀ u_1
div_le_div_of_nonneg_left 0
div_le_iff₀' 0
div_le_one u_1
div_le_one_of_le₀ 0
div_lt_div_iff_of_pos_right 0
div_lt_one 0
div_mul_cancel₀ u_3
div_ne_zero u_2
div_pos 0
div_zero u_3
dotProduct.eq_1 v u_2
dvd_cancel_left_mem_nonZeroDivisors u_1
dvd_mul_left u_1
dvd_mul_of_dvd_left 0
dvd_mul_of_dvd_right u_3
dvd_mul_right u_2
dvd_mul_right u_3
dvd_neg u_1
dvd_neg._simp_1 u_1
dvd_of_eq 0
dvd_of_mul_left_dvd 0+
dvd_of_mul_left_dvd u_1
dvd_of_mul_right_dvd 0+
dvd_of_mul_right_dvd u_1
dvd_pow 0
dvd_pow_self 0
dvd_sub u_1
dvd_trans v
dvd_zero u_1
dvd_zero._simp_1 u_1
egauge_zero_right u_1 u_2
egauge_zero_right u_3 u_4
emultiplicity u
emultiplicity_eq_of_dvd_of_not_dvd u_1
emultiplicity_eq_of_dvd_of_not_dvd u_2
enorm_ne_top 0
eqRec_heq u_1 u_2
eqRec_heq u_3 u_2
eq_add_neg_iff_add_eq u_1
eq_add_neg_iff_add_eq v
eq_bot_iff u
eq_bot_mono 0+
eq_comm u_2+
eq_comm u_3+
eq_comm v+
eq_comm_eq u+
eq_comm_eq u++
eq_comm_eq uB+
eq_comm_eq u_1+
eq_div_iff_mul_eq u_1
eq_div_iff_mul_eq u_2
eq_div_iff_mul_eq u_3
eq_equivalence u_1+
eq_iff_iff
eq_iff_true_of_subsingleton._simp_1 0+
eq_iff_true_of_subsingleton._simp_1 u_5+
eq_iff_true_of_subsingleton._simp_1 u_7+
eq_inv_mul_iff_mul_eq 0
eq_neg_iff_add_eq_zero u_1
eq_neg_iff_add_eq_zero u_4
eq_neg_of_add_eq_zero_left u_2
eq_neg_of_add_eq_zero_left u_4
eq_of_heq 0+
eq_of_le_of_not_lt u_2
eq_of_sub_eq_zero u_1
eq_one_div_of_mul_eq_one_right 0
eq_or_eq_neg_of_abs_eq 0
eq_or_lt_of_le u_2
eq_or_lt_of_le u_4
eq_or_lt_of_le' 0
eq_or_ne u_2
eq_self 0+,u_1^
eq_self u_1+,u_2+^
eq_self u_2+,u_3+^
eq_sub_iff_add_eq' u_1
eq_sub_of_add_eq u
eq_sub_of_add_eq u_2
eq_sub_of_add_eq v
eq_sub_of_add_eq' u_1
eq_top_mono 0
eq_top_mono u
eq_top_or_lt_top u
eq_zero_of_zero_eq_one 0
eventually_mem_of_tendsto_nhdsWithin u_1 u_1
eventually_mem_of_tendsto_nhdsWithin u_1 u_3
exists_and_left._simp_1 0
exists_apply_eq_apply._simp_1 u_1+ u_1+
exists_apply_eq_apply._simp_1 u_1+ u_3+
exists_comm u_5 u_1+
exists_congr u_1+
exists_eq_left'._simp_1 u_2+
exists_eq_left._simp_1 0+
exists_eq_left._simp_1 u+
exists_eq_left._simp_1 u_1+
exists_eq_right._simp_1 u_1+
exists_eq_right._simp_1 v+
exists_eq_right_right._simp_1 0+
exists_exists_and_eq_and u_1+ u_2+
exists_false._simp_1 u+
exists_false._simp_1 u_3+
exists_lt_of_ciInf_lt u_1 u_4
exists_lt_of_csInf_lt u_1
exists_nat_gt 0
exists_pair_ne u_2
fact_one_le_one_ennreal
fderivInnerCLM._proof_1 u_2 u_1
fderivWithin_of_mem_nhds u u v
finAddFlip_apply_mk_left
finEquivPowers._proof_2 u_1
finiteMultiplicity_iff_emultiplicity_ne_top 0
finprod_cond_eq_prod_of_cond_iff u_1 u_5
finprod_congr 0 u_1+
finsum 0 0+
finsum 0 u_2+
finsum_congr 0 u_1+
finsum_congr u_5 0
finsum_congr u_5 u_1+
finsum_eq_sum_of_support_subset u_1 u_5
finsum_eq_sum_of_support_toFinset_subset 0 0
finsuppTensorFinsupp._proof_1 u_1 u_1 u_2 0
finsuppTensorFinsupp._proof_1 u_1 u_2 u_2 u_3
fn_max_add_fn_min u_1 u_2
fn_min_add_fn_max u_1 u_2
forall_and u_1
forall_congr 0
forall_congr u_1+,u_2+^
forall_congr u_2+,u_3+^
forall_congr' 0
forall_eq._simp_1 u_1
forall_eq_or_imp._simp_1 u_1+
forall_false
forall_lt_iff_le u_1
forall_prop_domain_congr
forall₂_congr u_1+ 0
frobeniusEquiv._proof_1 0
frontier.eq_1 u
funext 0 u_1+
funext 0+ 0++
funext u_1+ u_4+
funext u_1+ u_5+
funext u_3+ u_3+
funext u_4 u_1+
funext u_4+ u_5+
funext₂ u_1+ 0 0+
gcdMonoidOfGCD._proof_4 u_1
gcd_eq_zero_iff u_1
ge_iff_le 0+
ge_iff_le u_1
ge_iff_le u_2
ge_mem_nhds 0
ge_mem_nhds u
getElem?_neg u_1 0 u_1
gt_iff_lt u_1
gt_iff_lt._simp_1 u_1
gt_iff_lt._simp_1 v
half_pos 0
hasDerivAt_id' u
hasFDerivWithinAt_inter u_1 u_2 u_3
heq_eq_eq 0+,u_1^
heq_of_eq u+
heq_of_eq u+,v+^
heq_of_eq u_1,u_2~
heq_of_eq u_5+
heq_of_eq w+
himp_self u_2
iInf_congr_Prop u_1
iInf_le u_1 0
iInf_le_of_le u u+
iInf_le_of_le u w
iInf_neg 0
iInf_neg u
iInf_of_empty u 0
iInf_of_isEmpty u_8 u_9
iInf_plift_down u_1 u_4
iInf_range' u_1 u_2 u_4
iInf_true 0
iInf₂_le_of_le u_1 u_4 u_6
iSup 0 u_2+
iSup u_1 u_4
iSup v,u^ 0
iSup v,u^ v+
iSup_comm 0 u_4+ 0
iSup_comm 0 u_4+ u_1+
iSup_congr u_1 0
iSup_congr u_1 u_2+
iSup_congr u_1 u_4
iSup_eq_of_tendsto 0 0
iSup_extend_bot u_1 0 u_2+
iSup_inf_eq u w
iSup_le_iff._simp_2 u_1 u_4
iSup_neg u_1
iSup_neg u_3
iSup_of_empty u_1 0
iSup_pos 0
iSup_subtype u_2 u_2+
iUnion_disjointed u_1 0
if_congr 0+
if_congr u_1+
if_neg u_1
if_pos 0+
iff_false_left
iff_or_self._simp_1
imp_false._simp_1
implies_true u_1+
implies_true u_2+
implies_true u_5+
induced_topology_le_preorder u v
inf_assoc u
inf_assoc u_1
inf_assoc u_1,u_2^
inf_comm u_1
inf_idem u_2
inf_inf_distrib_left u
inf_inf_inf_comm u
inf_le_inf_left u
inf_le_left u
inf_le_of_left_le 0+
inf_le_of_left_le u
inf_le_of_right_le 0+
inf_le_of_right_le u,v^
inf_le_right u_1
inf_le_sup u
inf_left_comm u
inf_left_comm u_1
inf_left_idem u_1
inf_of_le_left u_1
inf_of_le_left u_3
inf_of_le_right u_3
inf_of_le_right u_6
inf_right_comm u
inf_right_idem u
inf_sup_self u
infinite_not_isOfFinOrder u_1
injective_pow_iff_not_isOfFinOrder u_1
inner_re_symm u_1 u_2
instAntisymmLe 0
instAssociativeMax_mathlib u
instCharZeroENat
instCommutativeMax_mathlib u
instCompactIccSpaceForall 0 0
instContinuousAddAdditiveOfContinuousMul u_1
instContinuousMulMultiplicativeOfContinuousAdd u_1
instDecidableEqOfIff._proof_1
instDecidableEqProd._proof_1 u_1 u_1
instDecidableEqProd._proof_1 u_2 u_1
instDecidableEqSum 0 0
instDecidableEqSum.decEq._proof_3 0 0
instDecidableEqSum.decEq._proof_3 v u
instDecidableEqSum.decEq._proof_5 0 0
instDecidableEqSum.decEq._proof_6 v u
instDistribOfSemiring v
instDistribSMul._proof_1 u_2
instDistribSMul._proof_1 u_3
instDistribSMul._proof_1 v
instEquivBEqOfLawfulBEq u_1
instFieldPadic._proof_9
instFiniteMultiplicative u_1
instFiniteProp
instFintypeProd._proof_1 0 0
instHAdd u_1,u_2^
instHAdd u_4
instHAdd u_7
instHDiv u_2
instHMul u_4
instHSMul u_1 u_2
instHSMul u_1 u_6,u_7^
instHSMul u_2 u_1,u_4^
instHSMul u_3 u_4
instHSMul u_5 u_2
instHSMul v w
instIdempotentOpMin_mathlib u
instInfiniteNat
instInnerProductSpaceRealComplex
instIsAddHaarMeasureVolume 0
instIsDedekindFiniteAddMonoid u_1
instIsDedekindFiniteAddMonoid u_2
instIsDedekindFiniteMonoid u_2
instIsDomain 0
instIsStrictOrderGt u
instLEAdditive u
instLawfulBCmpCompare_mathlib 0
instLawfulBEq u_2
instMulZeroClassOfSemiring u_2
instMulZeroClassOfSemiring u_3
instMulZeroClassOfSemiring u_4
instNatCastNat
instNontrivialOfCharZero u_2
instOfNatAtLeastTwo u_1
instOneMultiplicativeOfZero u
instOneMultiplicativeOfZero u_1
instOrderTopENat._proof_1
instPreorderENat._proof_2
instProperSpaceReal
instSubsingletonPUnit 0+
instT4SpaceOfMetrizableSpace 0
instTopologicalSpaceProd 0 0
instTrichotomousLt 0
instTrivialStarReal
instUniqueUnitsOfSubsingleton u_1
instUniqueUnitsOfSubsingleton._proof_2 u_1
instWeaklyLocallyCompactSpaceOfLocallyCompactSpace 0
instZeroAddHom._proof_1 u_1 u_2
instZeroAdditiveOfOne u
instZeroAdditiveOfOne u_1
instZeroAdditiveOfOne u_2
instZeroAdditiveOfOne u_4
intCast_mem u_1 u_1
integralClosure._proof_1 0 0
integral_exp_mul_complex
intervalIntegrable_iff_integrableOn_Ioc_of_le u_1
intervalIntegral.integral_of_ge u_5
intervalIntegral.intervalIntegrable_exp
invOf_eq_right_inv u',v^
inv_comp_inv u_1
inv_eq_iff_eq_inv 0
inv_eq_iff_eq_inv u_1
inv_eq_of_mul_eq_one_right 0
inv_eq_of_mul_eq_one_right v
inv_eq_zero u_1
inv_le_iff_one_le_mul₀' 0
inv_mul_cancel_left u_1
inv_mul_cancel_right₀ u_2
inv_mul_cancel₀ 0
inv_mul_eq_div 0
inv_mul_lt_iff₀ 0
inv_ne_zero u_1
inv_ne_zero u_5
inv_neg u_1
inv_neg''._simp_1 0
inv_neg''._simp_1 u_3
inv_nonneg u_1
inv_nonneg u_3
inv_nonneg._simp_1 u_3
inv_pos u_4
inv_smul_smul₀ 0 u
inv_smul_smul₀ 0 u_4
inv_smul_smul₀ u_1 u_2
inv_sub_inv' u_1
invertibleOfPos 0
invertiblePow._proof_2 0
irrefl u_1
isBot_bot u_1
isClosed_empty._simp_1 0
isClosed_singleton u_1
isDirected_onFun u_1 u_1+
isGLB_empty u_1
isGLB_iInf u 0+
isGLB_pair u_3
isIntegral_algebraMap u_2 u_3
isIntegral_one 0 0
isIntegral_one u v
isIntegral_one u_2 u_3
isIntegral_zero 0 0
isIntegral_zero u_2 u_3
isIntegrallyClosed_iff_isIntegrallyClosedIn u_1 u_4
isLUB_ciSup u_1 u_4
isMin_bot u
isNoetherian_mk u_2 u_4
isOfFinOrder_iff_pow_eq_one u_1
isOfFinOrder_of_finite u_1
isOpen_const u_1
isOpen_discrete u_6
isOpen_empty u_1
isOpen_iUnion w 0+
isOpen_induced_iff u_1 u_2
isOpen_interior u_1
isPeriodicPt_mul_iff_pow_eq_one u_1
isReduced_of_noZeroDivisors u
isUniformInducing_iff_uniformSpace u u
isUniformInducing_iff_uniformSpace u_1 u_2
isUniformInducing_iff_uniformSpace u_3 u_2
isUnit_iff_eq_one u_1
isUnit_iff_exists_inv u_2
isUnit_iff_exists_inv' u_1
isUnit_iff_ne_zero._simp_1 u_1
isUnit_of_dvd_one 0
isUnit_of_mul_isUnit_left u_6
isUnit_of_mul_isUnit_right u_6
isUnit_one u_1
isUnit_one._simp_2 u_1
isometry_add_left u_3
ite u_3+
ite.congr_simp u+
ite.congr_simp u_1+
ite.congr_simp u_3+
ite.congr_simp v+
ite_cond_congr u_1
ite_cond_congr u_3+,u_4+^
ite_cond_congr u_6
ite_cond_congr v+
ite_eq_left u+,v+^
ite_eq_left_iff._simp_1 0+
ite_eq_left_iff._simp_1 u_1+
ite_eq_left_iff._simp_1 u_5+
ite_eq_left_of_eq_true u+
ite_eq_left_of_eq_true u_5+
ite_eq_or_eq 0+
ite_eq_right u+,v+^
ite_eq_right u_1
ite_eq_right u_2+
ite_eq_right u_4+
ite_eq_right v+
ite_eq_right_iff._simp_1 0+
ite_eq_right_of_eq_false u_2+
ite_false u_1+
ite_false u_4+
ite_nonneg u_1
ite_not 0+
ite_self u+
ite_self u_1
ite_self u_1+
ite_true u_4+
le_add_of_le_right u_1
le_add_of_nonneg_left u+
le_add_of_nonneg_of_le 0
le_add_of_nonneg_of_le u_1
le_add_self 0
le_bot_iff._simp_1 u_2+
le_ciSup u_1 u_4
le_compl_iff_le_compl u_2
le_csSup u
le_csSup_of_le u_1
le_div_iff₀ u_4
le_emultiplicity_of_pow_dvd 0
le_iInf u_6 u_6+
le_iInf_comp u_1 0 u_4+
le_iInf_iff._simp_1 u_1 0+,u_8^,u_9^
le_iInf_iff._simp_1 u_1 u_2+
le_iInf_iff._simp_1 u_1 u_2+,u_3+^
le_iInf_iff._simp_1 u_1 u_3+
le_iInf_iff._simp_1 u_1 u_6
le_iInf_iff._simp_1 u_1 u_8
le_iInf_iff._simp_1 u_1 u_9
le_iInf_iff._simp_1 u_2 u_4
le_iSup_of_le 0 0
le_iSup_of_le 0 0+
le_iSup_of_le u_1 u_4
le_iff_eq_or_lt 0
le_iff_le_iff_lt_iff_lt u u
le_inf 0
le_inf u_2
le_inf_iff._simp_1 u_2
le_isGLB_iff u_1
le_max_iff u
le_max_iff._simp_1 0
le_max_iff._simp_1 u_2
le_max_left u_1
le_max_of_le_right u_1
le_min u_1
le_mul_of_one_le_left' u_1+
le_mul_of_one_le_right' u_1+
le_of_eq_of_le u
le_of_eq_of_le u_2
le_of_le_of_eq u_3
le_of_lt 0
le_of_not_ge u+,u_1+^
le_or_gt u_1
le_rfl u
le_sInf_iff u_1
le_self_pow₀ u_2
le_sup_left._simp_2 u_4
le_sup_of_le_left u
le_sup_of_le_right u
le_sup_of_le_right u_1
le_sup_right 0+
le_trans' 0+
left_eq_add._simp_1 u_4
left_eq_add._simp_1 u_8
left_ne_zero_of_mul 0+
left_ne_zero_of_mul u_3
left_ne_zero_of_mul_eq_one u
linearIndependent_equiv u' u_1 u_2 u_4
linearIndependent_toLinearMap u_6 u_7 u_8
locallyCompact_of_proper 0
lowerBounds_mono_mem u_1
lt_add_of_le_of_pos u_1,u_2^
lt_add_of_lt_of_pos' u_4
lt_add_one u
lt_add_one u_4
lt_asymm u_2
lt_csSup_iff u
lt_iff_le_and_ne 0
lt_iff_lt_of_le_iff_le u+,v+^ u+
lt_iff_lt_of_le_iff_le u_2 0
lt_iff_lt_of_le_iff_le u_2 u_2
lt_iff_lt_of_le_iff_le u_3 u_3
lt_iff_lt_of_le_iff_le' u_1 0
lt_inf_iff u_1
lt_irrefl u_4
lt_max_iff._simp_1 u_1
lt_max_of_lt_left 0
lt_mem_nhds 0
lt_mem_nhds u
lt_min 0
lt_min u_4
lt_min_iff._simp_1 0
lt_of_add_lt_add_left u_1
lt_of_eq_of_lt u
lt_of_eq_of_lt v+
lt_of_le_not_ge u_1
lt_of_le_of_lt' u_1+
lt_of_lt_of_eq u_4
lt_of_lt_of_eq u_5
lt_of_lt_of_eq'' u_3
lt_of_lt_of_le u_1
lt_of_lt_of_le u_2
lt_of_lt_of_le u_3
lt_of_lt_of_le' u_1
lt_of_lt_of_le' u_2
lt_of_lt_of_le' u_3
lt_of_not_ge u_1+
lt_of_not_ge u_2+
lt_of_not_ge w+
lt_or_eq_of_le 0
lt_or_ge 0
lt_sSup_iff u_1
lt_trans u_3
lt_tsub_iff_left u_1
lt_tsub_iff_right 0
map_add u_1 u_1 u_1
map_add u_1 u_2 u_3
map_add u_2 u_2 u_2
map_add_eq_zero u_1 u_6 u_1,u_6^
map_add_eq_zero u_2 u_1 u_1,u_2^
map_add_eq_zero u_8 u_9 u_7
map_indicator u_1 u_3 u_4 u_3,u_4^
map_intCast 0 0 0
map_mul u_1 0 u_1
map_natCast u u,u_1^ u,u_1^
map_ne_zero_iff u_1 u_2 u_3
map_ne_zero_iff u_2 u_3 u_1
map_ne_zero_of_mem_nonZeroDivisors u_1,u_2^ u_1 u_2
map_ne_zero_of_mem_nonZeroDivisors u_1,u_3^ u_1 u_3
map_ne_zero_of_mem_nonZeroDivisors u_1,u_4^ u_1 u_4
map_ne_zero_of_mem_nonZeroDivisors u_3,u_4^ u_4 u_3
map_nhds_induced_eq u u
map_one u_3 u_2 u_2,u_3^
map_pow 0 0 0
map_pow u_2 0 u_2
map_zero u_2 u_3 u_2,u_3^
map_zero u_3 u_2 u_2,u_3^
map_zsmul u_8 u_10 u_10,u_8^
max_add_add_right u_1
max_comm 0
max_comm u_4
max_eq_left_of_lt u_3
max_eq_right_of_lt u_1
max_eq_right_of_lt u_4
max_le u_1
max_le_iff 0
max_le_max_right u
max_lt_iff u
max_lt_iff._simp_2 u
max_mul_of_nonneg 0
measurableVAdd_of_add u_1
measurable_coe_nnreal_ennreal
measurable_fst u_1 0
measurable_fst u_1 u_2
measurable_iff_comap_le u_6,u_7^ u_7
measurable_norm 0
measurable_norm u_1
measurable_snd u_1 0
measurable_snd u_1 u_1
measurable_snd u_1 u_2
measurable_subtype_coe u_6
mem_ball_zero_iff 0
mem_ball_zero_iff u_4
mem_closedBall_iff_norm u_2
mem_closure_iff_nhdsWithin_neBot 0
mem_interior_iff_mem_nhds u_2
mem_leftCoset_iff u_1
mem_measurableAtom_self u_2
mem_nonZeroDivisors_of_ne_zero u_4
min_comm 0
min_le_iff u
min_le_iff._simp_2 0
min_le_left u_1
min_le_left u_4
min_le_right u_1
minpoly.rootsOfMinPolyPiType._proof_2 0 0
mkRat
mul_add u_2
mul_boole u_1
mul_boole u_4
mul_boole u_8
mul_comm u_2
mul_div_assoc' 0
mul_div_cancel_left₀ u_1
mul_div_mul_right 0
mul_div_right_comm u_1
mul_dvd_mul_iff_left 0
mul_dvd_mul_left u_1
mul_eq_left₀ u_1
mul_eq_zero._simp_1 u
mul_eq_zero._simp_1 u_4
mul_eq_zero_of_left 0+
mul_eq_zero_of_right 0+
mul_inv u_1
mul_inv_cancel_left u_1
mul_inv_cancel_left₀ u_2
mul_inv_cancel_right₀ u
mul_inv_cancel_right₀ u_4
mul_ite_zero u_2
mul_le_mul_iff_left₀._simp_1 0
mul_le_mul_left u_1
mul_le_mul_left u_1+
mul_le_mul_left u_2
mul_le_mul_right u_4
mul_left_cancel_iff u_1
mul_left_iterate u_4
mul_left_iterate_apply_one u_4
mul_lt_mul'' u
mul_lt_mul'' u_2
mul_lt_mul_iff_of_pos_right 0
mul_mul_mul_comm 0
mul_ne_zero u
mul_ne_zero u_2
mul_ne_zero_iff 0
mul_nonneg 0
mul_nonneg u_1
mul_nonneg_iff_right_nonneg_of_pos u
mul_nsmul' u_2
mul_one_div u_3
mul_pos_iff_of_pos_left._simp_1 u_1
mul_right_inj' u_1
mul_right_injective₀ 0
mul_right_injective₀ u_1
mul_right_mono 0
mul_smul_comm u w
mul_smul_one u_2 u_3
mul_smul_one u_6 u_7
mul_zpow u_1
mul_zsmul' u_1
multiplicity u_1
multiplicity_eq_of_emultiplicity_eq_some u_1
multiplicity_eq_zero u_1
multiplicity_le_emultiplicity u
natCast_mem u_1 u_1
ne_bot_of_gt u
ne_bot_of_le_ne_bot u
ne_eq 0+
ne_iff_lt_or_gt 0
ne_of_apply_ne u+ u+
ne_of_apply_ne u_2+ 0+
ne_of_apply_ne u_6 u_5
ne_of_eq_of_ne u_2+
ne_of_gt u_1
ne_of_gt u_5
ne_of_mem_of_not_mem u_1 u_1
ne_of_mem_of_not_mem u_3 u_3
ne_of_mem_of_not_mem' 0 0
ne_of_mem_of_not_mem' u_1 u_1
ne_of_ne_of_eq u_1+
ne_top_of_lt 0
ne_zero_of_eq_one u_2+
ne_zero_of_eq_one u_7
ne_zero_of_lt u_3
neg_abs_le u_1
neg_add u
neg_add u_2
neg_add_cancel 0
neg_add_cancel u_1
neg_add_cancel u_3
neg_add_cancel_comm_assoc u_1
neg_add_cancel_left u_3
neg_add_eq_iff_eq_add u_3
neg_add_eq_sub 0
neg_add_eq_zero v
neg_eq_iff_eq_neg u_2
neg_eq_iff_eq_neg w
neg_eq_neg_one_mul 0
neg_eq_of_add_eq_zero_left u_2
neg_eq_zero u_2
neg_eq_zero_sub u_1
neg_inj._simp_1 u_1
neg_injective u_1
neg_le u_1
neg_le_neg_iff._simp_1 u
neg_lt_neg 0
neg_mul_eq_neg_mul u_1
neg_mul_neg 0
neg_nonneg 0
neg_one_mul u_1
neg_one_mul u_2
neg_one_smul u v
neg_one_smul u_1 u_3
neg_pos_of_neg 0
neg_pos_of_neg u
neg_sq 0
neg_sub_neg u_1
nhds v
nhdsGT_le_nhdsNE 0
nhdsLT_le_nhdsNE 0
nhdsLT_neBot 0
nhdsWithin_insert_of_ne u_2
nhdsWithin_le_nhds 0
nhdsWithin_le_of_mem u_2
nhds_bot_basis u
nhds_eq_comap_uniformity u
nhds_eq_comap_uniformity ua
nnnorm_smul u_1 u_2
nnnorm_smul u_1 u_3
nnnorm_smul_le u_3 u_1,u_2^
noConfusion_of_Nat u_1+
nonZeroDivisors.coe_ne_zero u_1
nonZeroDivisors.ne_zero 0
nonZeroDivisors.ne_zero u_1
nonneg_le_nonneg_of_sq_le_sq 0
nonpos_iff_eq_zero._simp_1 u_2+
nontrivial_iff u_2
normSeminorm._proof_1 u 0
normSeminorm._proof_1 u_1 u_5
normSeminorm._proof_1 u_3 u_1
normSeminorm._proof_1 u_5 0
norm_add_mul_self u_1 u_2
norm_eq_sqrt_re_inner u_3 u_1
norm_eq_sqrt_re_inner u_3 u_2
norm_eq_zero._simp_1 u_1
norm_le_zero_iff 0
norm_ne_zero_iff u_2
norm_nonneg u_3
norm_nonneg u_4
norm_nonneg u_5
norm_nonneg u_6
norm_sub_mul_self u_1 u_2
normalClosure.algHomEquiv._proof_3 v u
normalize_associated u_1
normalize_eq_normalize_iff_associated u_1
notMemRangeEquiv._proof_1
not_and._simp_1
not_exists u_1+
not_exists._simp_1 u_1+
not_exists._simp_1 u_4
not_exists._simp_1 u_7+
not_iff_not
not_imp_not
not_imp_of_and_not
not_injective_infinite_finite 0+ u_1+
not_isOfFinOrder_of_injective_pow u_1
not_le 0
not_le u_1
not_lt._simp_1 0
not_lt_of_ge u_1
not_lt_of_ge u_2
not_lt_of_gt 0
not_lt_of_gt u_1
not_lt_zero._simp_1 0
not_or_of_imp
not_prime_zero u_1
not_top_lt u
nsmul_eq_mul' u_1
nsmul_eq_zero_iff_right u_1
nsmul_le_nsmul_right u_3
nsmul_right_inj u_1
one_add_one_eq_two 0
one_div_le_one_div_of_le 0
one_div_mul_cancel 0
one_dvd u_1
one_le_div u_1
one_lt_div 0
one_mul u_2
one_ne_zero u_1
one_ne_zero' u_1
one_ne_zero' u_2
one_ne_zero._simp_1 0
one_nsmul u_2
one_smul u_1 u_6
one_smul u_3 u_1
one_zsmul u_3
or_comm
or_congr_right'
or_iff_not_and_not
or_self
orderOf_dvd_card u_1
orderOf_dvd_natCard u_6
orderOf_dvd_of_pow_eq_one u_1
orderOf_eq_zero_iff u_1
orderTopology_of_ordConnected 0
padicNorm
padicValNat
padicValNat.eq_zero_of_not_dvd
padicValRat.finite_int_prime_iff
partialSups_apply u_1 u_2
pi_congr 0+ 0
pos_iff_ne_zero 0
pos_of_gt v
pos_of_lt_add_right u_1
pos_of_ne_zero u
pos_of_ne_zero u_3
pos_of_ne_zero u_4
powMulEquiv.congr_simp u_1
pow_card_eq_one' u_6
pow_dvd_of_le_emultiplicity 0
pow_dvd_of_le_multiplicity u_1
pow_eq_one_iff_modEq u_1
pow_eq_pow_iff_modEq u_1
pow_eq_zero_iff._simp_1 0+
pow_injOn_Iio_orderOf u_1
pow_le_of_le_one u_2
pow_le_pow_iff_left₀ 0
pow_le_pow_iff_right₀ 0
pow_left_inj₀ 0
pow_mod_orderOf u_1
pow_ne_zero u
pow_ne_zero u_1
pow_ne_zero v
pow_nonneg 0
pow_orderOf_eq_one u_1
pow_right_comm u_1
pow_right_monotone u_3
pow_succ u_3
pow_succ' 0
pow_succ' u_2
pow_succ_nonneg u_1
pow_succ_nonneg u_2
prod_mem_nhds ua ua
pseudoMetricSpacePi u_1 u_2,u_3^
pseudoMetricSpacePi u_2 u_3
refl_mem_uniformity u
rel_iff_cov u_1 u_1
rfl u_1
right_eq_ite_iff._simp_1 u_1+
right_ne_zero_of_mul u_2
right_ne_zero_of_mul u_3
rootsOfUnityEquivNthRoots._simp_1 0
rootsOfUnityEquivNthRoots._simp_1 u_1
rootsOfUnityEquivNthRoots._simp_2 0
rootsOfUnityEquivNthRoots._simp_2 u_2
rootsOfUnityEquivNthRoots._simp_2 u_4
rootsOfUnityEquivNthRoots._simp_3 u
round._proof_1
sInf_eq_iInf' u_1
sInf_image u_1 u_2
sInf_le_sInf u_1
sInf_range u_1 u_4
sInf_singleton u_1
sSup_image' u_1 u_2
sSup_inf_eq u
sdiff_eq_bot_iff u_2
sdiff_le u_1
self_le_add_right 0
self_mem_nhdsWithin u_1
semigroupDvd u_1
set_pi_mem_nhds_iff u_2 u_3
small_self u
small_self v'
smulCommClass_self u_2 u_1
smul_add 0 u_1
smul_ball u_1 u_2
smul_closedBall' u_1 u_2
smul_eq_mul u_9
smul_eq_zero._simp_1 0 u
smul_eq_zero_iff_left u_2 u_3
smul_le_smul_of_nonneg_left u_1 u_1
smul_le_smul_of_nonneg_right u_1 u_1
smul_one_mul u_1 u_3
smul_one_mul u_2 u_3
smul_one_smul u_1 u_3 u_3
smul_one_smul u_4 u_2 u_3
smul_one_smul v₁ u w
smul_one_smul w u v
smul_smul 0 u_1
smul_smul 0 u_2
smul_smul u_1 u_2
smul_smul u_1 u_5
smul_sphere' u_1 u_2
smul_sub 0 u_1
smul_zero u_1 u_2
smul_zero u_3 u_1,u_2^
specializes_of_eq u_1
spectralNorm_nonneg u v
spectralNorm_nonneg u_1 u_2
sq_le_sq₀ 0
strongNormalizationMonoidOfMonoidHomRightInverse._proof_4 u_1
sub_add_eq_sub_sub u_1
sub_add_eq_sub_sub_swap u_1
sub_add_eq_sub_sub_swap u_3
sub_add_sub_cancel u_1
sub_add_sub_cancel' u_1
sub_eq_iff_eq_add u_1
sub_eq_iff_eq_add u_2
sub_eq_iff_eq_add u_3
sub_eq_iff_eq_add' u_3
sub_eq_neg_add u_1
sub_eq_neg_add u_3
sub_eq_of_eq_add 0
sub_eq_of_eq_add u_1
sub_eq_of_eq_add' u_2
sub_eq_self u_2
sub_eq_sub_iff_add_eq_add u_2
sub_eq_sub_iff_add_eq_add u_3
sub_eq_zero 0
sub_eq_zero u_1
sub_eq_zero_of_eq u_1
sub_eq_zero_of_eq v
sub_inf u_1
sub_mem_comm_iff u_3 u_3
sub_ne_zero_of_ne u_1
sub_neg_eq_add u_1
sub_one_zsmul u_3
sub_pos._simp_1 0
sub_right_inj._simp_1 u
sub_right_inj._simp_1 u_1
sub_right_inj._simp_1 v
sub_right_injective 0
sub_right_injective u_3
sub_sub u_1
sub_sub_sub_cancel_right u_2
sub_zero u_3
sub_zsmul u_3
subsetSupSet._proof_1 u_1
subset_closure u_3
subset_interior_iff_isOpen u
subsingleton_of_zero_eq_one u_3
succ_nsmul v
succ_nsmul' 0
sum_card_orderOf_eq_card_pow_eq_one u_1
supSet_to_nonempty 0
supSet_to_nonempty u_1
sup_assoc u_1
sup_comm u_1
sup_eq_bot_iff u_1
sup_iInf_eq u w
sup_idem u
sup_idem w
sup_le u_2
sup_le u_6
sup_le_iff._simp_3 0
sup_le_iff._simp_3 u_1
sup_le_sup_left u
sup_le_sup_right u
sup_left_comm u
sup_left_comm u_1
sup_of_le_left u_3
sup_of_le_right u_3
sup_sInf_eq u
sup_sup_distrib_left 0+
tendsto_comp_coe_Ioo_atBot 0 0
tendsto_comp_coe_Ioo_atTop 0 0
tendsto_inv₀ 0
tendsto_list_sum u_1 u_2 u_3
tendsto_mul u
tendsto_mul u_3
tendsto_nhdsWithin_of_tendsto_nhds 0 u
tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within u u
tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within u_1 u
tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within u_2 u_4
tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within v u_1
tendsto_nhds_of_eventually_eq u u_2
tendsto_nhds_of_tendsto_nhdsWithin 0 0
tendsto_nhds_of_tendsto_nhdsWithin u_1 0
tendsto_nhds_of_tendsto_nhdsWithin u_1 u_3
tendsto_sub_nhds_zero_iff u_3 u_2,u_3^
tendsto_sub_nhds_zero_iff v u
three_ne_zero 0
toAddUnits._proof_1 u_1
top_inf_eq u_1,u_2^
top_le_iff._simp_2 0
top_unique u
top_unique u_5
top_unique v
total_of u_1
trivial
true_equivalence u_1+
true_ne_false
tsub_eq_zero_of_le 0
tsub_le_iff_right._simp_1 u_1
tsub_le_tsub u
tsub_le_tsub_left 0
tsum_bot u_3 u_1
tsum_bot u_5 u_4
tsum_bot u_6 u_4
tsum_congr 0 u_2
tsum_eq_sum' u_1 u_2
tsum_eq_sum' u_1 u_3
two_add_one_eq_three u_1
two_smul 0 0
uniformity u_2,u_1^
unit_associated_one u_1
unitsEquivNeZero._proof_3 0
upperBounds u_1
vadd_vsub u_1 u_2
xInTermsOfW 0
xInTermsOfW._proof_1
zero_dvd_iff._simp_1 0
zero_dvd_iff._simp_1 v
zero_eq_neg u_1
zero_le._simp_1 u_1
zero_le_one' u_1
zero_lt_one u
zero_lt_one u_1
zero_lt_one u_4
zero_ne_one 0
zero_ne_one u_1
zero_ne_one' 0
zero_nsmul u_3
zero_nsmul u_4
zero_pow u
zero_tsub 0
zero_zsmul u_3
zpow_lt_zpow_iff_right₀._simp_1 u_3
zpow_mod_orderOf u_1
zpow_ne_zero 0
zpow_neg 0
zpow_nonneg 0
zpow_one u_2
zsmul_zero u_1

0$5$0$7$4$6(4/qaW~ovO0$5$0$7$4$6(4/qX90$U/lsblYyE0$5$0$7$4$6(4/glhvk40$U/qX90$5$0$7$4$6(4/fnxrwH0\
$5$0$7$4$6(4/fldYdZsartk_kymlxU0$5$0$7$4$6(4/WjshXv~bsmsZt~exZ30$5$0$7$4$6(4/zZl~20$5$0$7$4$6(4/g\
l~zyhyrpnwi30$5$0$7$4$6(4/gnZkuZplYX14$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$\
W3#2$X5#2#0(2(2(2(2(3/$u6$sl4#3#2#1#0#3$tI#3$gI#3#2(2(2$q~1#3$W3#3$X5#3#1(2(2$sL#3$wK#3$tI#3$gI#3\
#2(2(2(2(2(3(7$ul4#3#2#1#0#3$~F#3#2(2$q~1#3$W3#3$X5#3#1(2(2$sL#3$wK#3$tI#3$gI#3#2(2(2(2(2(3$ay4#3\
$tI#3$gI#3#2(2(2#1#0(4(8(2/ppljynzpD0$5$0$7$4$6(4/nicesxoipdklaZww40$g2$3$q3$p3(3/cyrrsabzZpnyB0$\
g2$3$q3$p3(3/imkdyjuhjnd~mZfemxpphrmZ90$g2$3$q3$p3(3/iaqzD0$g2$3$q3$p3(3/qmdXdothYZmoux20$g2$3$q3\
$p3(3/nqwmkaF0$5$0$7$4$6(4/pbbpJ0$5$0$7$4$6(4/jyiYL0$5$0$7$4$6(4/dZu_tZ~u60$5$0$7$4$6(4/Ytozp10$5\
$0$7$4$6(4/czgzhycnyWtlaussaeck10$5$0$7$4$6(4/_ifkrdYaustoXhjpXm_Xwru70$g2$3$q3$p3(3/mWkeyuv10$5$\
0$7$4$6(4/xq~X10$5$0$7$4$6(4/~opv20$5$0$7$4$6(4/iXqkpz10$5$0$7$4$6(4/Ys~Z80$g2$3$q3$p3(3/WmoeagmZ\
akZkgZoD0$g2$3$q3$p3(3/cyXikfmkia~el_ZjgaYYmn~zvwwjth_a40$5$0$7$4$6(4/nlrfl60$5$0$7$4$6(4/qokcWzd\
22$j1/$X9#0(1/$u6#1$~F#1#0(2(2/wcbs_lh20$U/xq~X10$U/fnbcijki30$U/~Xqzvtwd70$U/Yaljt20$U/qabYwm12$\
j1/$XZ2#0(1/$u6#1$~F#1$tC#1$YZ2#1#0(2(2(2(2/npzrquynzXy82$j1/$XZ2#0(1/$u6#1$~F#1$tC#1$YZ2#1#0(2(2\
(2(2/qX92$j1/$XZ2#0(1/$u6#1$~F#1$tC#1$YZ2#1#0(2(2(2(2/obbpJ2$j1/$XZ2#0(1/$u6#1$~F#1$tC#1$YZ2#1#0(\
2(2(2(2/orXkfiondH2$j1/$XZ2#0(1/$u6#1$~F#1$tC#1$YZ2#1#0(2(2(2(2/ortptoh40$U/qaW~ovO2$j1/$xG#0(1/$\
YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/ZeszbmtpXnma82$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#\
1#0(2(3/kumuqowumpyaw50$l1/lsblYyE0$l1/YuxfiYkvf30$l1/qnjyvyjb70$l1/xq~X10$l1/h~owpjcwabv40$l1/qe\
cbiz90$l1/lqa~os_40$U/o_ossau~gvyfagdfxiWvupgcjszsoqWnY50$U/czp_Ymh~_Xsm_wzkjwo~hmodWkgbd20$U/zbh\
xH0$l1/mYvwZgazoxwb30$l1/hfkqf~qyXI0$U/akoyjowU0$l1/cznfWxug10$l1/ZvvzvwWnxott~taG0$l1/qbnrzmA0$l\
1/byshmZlxoa40$l1/obbpJ0$l1/jyiYL0$l1/dzaZc10$U/meWadtnjpeK2$ZC/$mK#0(1/$xF#1#0(2/mqlbiZsiboobtyZ\
boiC2$ZC/$mK#0(1/$xF#1#0(2/csllnXc52$ZC/$mK#0(1/$xF#1#0(2/xq~X12$j1/$i8#0(1/$u6#1#0(2/uerlvpaiZYp\
mzb~blqrYpG0$5$0$7$4$6(4/~uwWfpA0$5$0$7$4$6(4/yX90$g2$3$q3$p3(3/obbpJ0$g2$3$q3$p3(3/wubXjuxY60$g2\
$3$q3$p3(3/hmYZwyvZ80$g2$3$q3$p3(3/osqoadk~jctduuYWglXbpxZsWlebcfeX~40$U/aYkjqgpT0$U/voqysWskp50$\
U/ymel~noyX30$U/eZwXZD0$U/agyXdf20$U/_qpWv~nilosbWqxxogoiYsio_rm50$U/cmuZcoze_Zhlkczqj~XlfrWsrosu\
yhWbfxZZzspoogW_punpbgc~ybirWu70$U/jabhrgslhmXquiXriijaahqtuZluprsroolzyWwnsZhYnxpkxY_Xensgjc60$U\
/lii~~ixk~k70$U/Ys~Z82$WF/$fr1#0(1/$ak1#1#0(2/wubXjuxY62$WF/$fr1#0(1/$ak1#1#0(2/iyiylG2$kG/$yH#0(\
1/$eI#1#0(2/WoZXssM2$kG/$yH#0(1/$eI#1#0(2/xq~X12$kG/$yH#0(1/$eI#1#0(2/rawbrg_qpga12$kG/$yH#0(1/$e\
I#1#0(2/nqwmkaF0$5$0$7$4$6(4/qabYwm10$5$0$7$4$6(4/lkerZdd10$5$0$7$4$6(4/lr~ah60$5$0$7$4$6(4/wiYzd\
vF0$U/hjfamwawyktbhpdedwkutY30$U/epdrdeYguuWblqe_WhttwlzW50$5$0$7$4$6(4/azyvwd20$5$0$7$4$6(4/lYqc\
XX60$5$0$7$4$6(4/bvmyWutJ0$5$0$7$4$6(4/WppW~zwkiR0$5$0$7$4$6(4/ezwscemteqppbXar20$l1/ywymsfXvds10\
$U/uvxN0$U/gdnzcrYs40$U/lokpnXkchgbfspypqqlG0$U/tcxwitzk~u_mkXiwn__bk40$U/imefuea20$U/wiYzdvF0$U/\
Xexnxhfmk10$U/qijqyng30$U/cnhydeYsroylXmguzexyWgyrbmrgfcjy~zh10$U/YqkggWgsi20$U/amukq_J0$U/calyny\
Z__10$U/btbtsZWygkwlg~lwwpvguofWxwa10$U/ft~zhchawv~zsWlls~xklmztXew_C0$U/ywnvlnvgbrj_qlwZoWziYsfW\
Y_nrtgxbG0$U/ueslYvzG0$U/dzaZc10$U/v_dsppi40$U/jyiYL0$U/otvT0$5$0$7$4$6(4/_aybZxXx10$5$0$7$4$6(4/\
_evmXc~rd_12$j1/$tY1#0(1/$u6#1$~F#1$tC#1#0(2(2(2/jYu_aa~Wlikv_wgZWdnfjwvc12$j1/$tY1#0(1/$u6#1$~F#\
1$tC#1#0(2(2(2/kuqYorXpy_Xpyr52$j1/$i8#0(1/$u6#1#0(2/qX90$5$0$7$4$6(4/fmprftX~ZhhyldkpzvXprrqemlc\
10$5$0$7$4$6(4/ep~nayij20$5$0$7$4$6(4/_X~sWoXatWo10$5$0$7$4$6(4/~uWbvvsovV0$5$0$7$4$6(4/ncxhpwkup\
XvwrxxxjmZ_rrlvZohzWYjWulddu20$5$0$7$4$6(4/dflfdem~qkYpkzbav_xnypl~fijelwhaoaK0$5$0$7$4$6(4/_wdbb\
ph~cdbuxllZedfot20$5$0$7$4$6(4/YdYglc_d60$5$0$7$4$6(4/ephvstvbYb50$5$0$7$4$6(4/cjfvcZYijgkztg_qbc\
snC0$5$0$7$4$6(4/flxncxpdiiuvmsZjejtYY60$5$0$7$4$6(4/swxZuXhqm~X20$5$0$7$4$6(4/ZtobgZwcvwyv10$5$0\
$7$4$6(4/ZrijmktxvdogYf10$5$0$7$4$6(4/htnejlkwWYtXfy_fvW20$5$0$7$4$6(4/ebtoxhvq_ualdazP0$5$0$7$4$\
6(4/_rc_h60$5$0$7$4$6(4/hnlzcgWF0$5$0$7$4$6(4/ppzwdysgsYooqa30$5$0$7$4$6(4/WtymveauznZrnnYk50$5$0\
$7$4$6(4/gnlnoihqYc80$5$0$7$4$6(4/eZohzX~ozq10$5$0$7$4$6(4/fbxYeakG0$5$0$7$4$6(4/h~nyud30$5$0$7$4\
$6(4/YdaayY20$5$0$7$4$6(4/ucWcdyv_ofaioXfmqknmzklsmmxjgop_qabYotWd_dmvfWyawF0$5$0$7$4$6(4/xx~z~b2\
0$5$0$7$4$6(4/ktZlqy50$5$0$7$4$6(4/mjzlllh40$5$0$7$4$6(4/fdxrtXqs~YahZXazWWbsmglqzibpxqegnymcL0$5\
$0$7$4$6(4/hfholpnvahppgth_ekzdruddG0$5$0$7$4$6(4/gXYZitWaiybWYWqzfctghdhXrivlcWxxX~ny20$5$0$7$4$\
6(4/ffhziyfwhmkiayrhpqskWXX60$5$0$7$4$6(4/hltkepitbsawj_60$5$0$7$4$6(4/ep~rcstmYX10$5$0$7$4$6(4/g\
ndkzfeyehdoudy10$5$0$7$4$6(4/enhzbpzW60$5$0$7$4$6(4/zYorewXXftcnuegmgiWnarjbsnzwcWtcYgitgxuamaXln\
tXpfdqaqlZdvqrda50$5$0$7$4$6(4/ZsbsqqbtfdzZgggWwP0$5$0$7$4$6(4/nqwmkaF0$5$0$7$4$6(4/memy~nmeiq_~t\
Ypv~ab10$5$0$7$4$6(4/YkYnwcyF0$5$0$7$4$6(4/clZ_hfxjXC0$5$0$7$4$6(4/dbnrsd20$5$0$7$4$6(4/mdd~N0$5$\
0$7$4$6(4/apWxZikajD0$5$0$7$4$6(4/va~uvWjnS0$5$0$7$4$6(4/yY~szhcbqM0$5$0$7$4$6(4/a_yXevF0$5$0$7$4\
$6(4/xulzozosc_ZaxyWnammsmwhu__qXk70$5$0$7$4$6(4/hmpazlc~20$5$0$7$4$6(4/pqulexsmyfjmtZYqnnn_to~_w\
phizXbuewQ0$5$0$7$4$6(4/oqvbhchfnkpzYakpifK0$5$0$7$4$6(4/ZkobdXf40$5$0$7$4$6(4/mpbaoypXz30$5$0$7$\
4$6(4/carnkpyegr_j10$5$0$7$4$6(4/rwrlvi_qb20$5$0$7$4$6(4/mjhhvlbdiyidWI0$5$0$7$4$6(4/obbpJ0$5$0$7\
$4$6(4/nhrtaij20$5$0$7$4$6(4/phfqr_jdauuU0$5$0$7$4$6(4/ooyffkchXhmzXwugZzxjrn_tmrxrZ_uC0$5$0$7$4$\
6(4/btg~wd20$5$0$7$4$6(4/dvWadx~nYYrpy_ZX_gxcfWygpkutsfpdzghi_kK0$5$0$7$4$6(4/Yfvjw_uphG0$5$0$7$4\
$6(4/_cqproddW30$5$0$7$4$6(4/jgc~dhjYs70$5$0$7$4$6(4/uYwksg_Z_ioZybbpuhliuogkkmnigymq~kWZhkwsWY_n\
qwf50$5$0$7$4$6(4/d~wiuniZgklzpxchqxrlZmwtW~stkbyktj_40$5$0$7$4$6(4/XZdo~hcpzXrvnzjksxlwWtyq10$5$\
0$7$4$6(4/ctgosxgqmwljwA2$~2/$~3#0(1/$X3#1$c3#1#0(2(2/xq~X10$5$0$7$4$6(4/lnvwmWn10$5$0$7$4$6(4/vj\
pxmacbapvxb41$_9/$g2$h2$B$1$1$C#0(1^#0(3$a2#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0\
(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1\
^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(\
3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1\
$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2$g3$u4$w4$B$\
1$1$C#0(1^#0(3$a2#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$iF$B$1$1$C#0(1^#0(3$a2#0(1(2(2$zC$f1$B$\
1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1\
$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5(6$\
uH$B$1$1$C#0(1^#0(3$a2#0(1(2(3/agyXdf21$_9/$g2$h2$B$1$1$C#0(1^#0(3$a2#0(1(2$~E$f1$B$1$1$C#0(1^#0(\
3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$\
a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a\
2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$hD$f1$B$1$1$C#0(1\
^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(\
3$a2#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$iF$B$1$1$C#0(\
1^#0(3$a2#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0\
(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$\
1$C#0(1^#0(3$a2#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$a2#0(1(2(3/Z_ikipetanZD1$_9/$g2$h2$B$1$1$C#0(1^#0(3\
$a2#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#\
0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2\
#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0\
(3$a2#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#\
0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$gF$f1$B$1$1$C#\
0(1^#0(3$a2#0(1(2$iF$B$1$1$C#0(1^#0(3$a2#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(\
1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0\
(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$a2#0(1(2(3/vcgbrzmea\
fyW11$_9/$g2$h2$B$1$1$C#0(1^#0(3$a2#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$\
a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2\
#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1\
(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#\
0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(\
1^#0(3$a2#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$iF$B$1$1$C#0(1^#0(3$a2#0(1(2(2$zC$f1$B$1$1$C#0(\
1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1\
^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5(6$uH$B$1$1\
$C#0(1^#0(3$a2#0(1(2(3/mkd~lgolgXtZ10$5$0$7$4$6(4/YaghhpclvmkzsjnaivcL0$5$0$7$4$6(4/_cly_wpt50$5$\
0$7$4$6(4/WdiXgq~Xhjytag~mWzZ10$5$0$7$4$6(4/jm_zh~sq_nYp~cya_pgidz_WlYlgjYzmbYR0$5$0$7$4$6(4/Wsec\
Yvlhoif60$5$0$7$4$6(4/syxdv~xxen60$5$0$7$4$6(4/kYlydxtkZbZX~rYrigcilbnm10$5$0$7$4$6(4/ciyikWgYipX\
Wtb_pdflgkswlYvbpxoxwhcXB0$5$0$7$4$6(4/bZtjvb10$5$0$7$4$6(4/aoiaxmZwyemfrcXb10$5$0$7$4$6(4/b~fivb\
10$5$0$7$4$6(4/gs~Z80$U/xvhc10$5$0$7$4$6(4/dswbsW40$5$0$7$4$6(4/dcbYwm10$5$0$7$4$6(4/dbayZwW20$5$\
0$7$4$6(4/l_zimvq60$5$0$7$4$6(4/ykjlpvO0$5$0$7$4$6(4/usWXlva10$5$0$7$4$6(4/cbaYbq40$5$0$7$4$6(4/a\
gyXdf20$5$0$7$4$6(4/kdtxfij20$X3$0$0|$tV$0$0$0^$0$~6^(3(2/Ys~Z80$5$0$7$4$6(4/ddvikdgodnR0$5$0$7$4\
$6(4/hdtlyfq~YihyoW_eel10$5$0$7$4$6(4/ojZja30$5$0$7$4$6(4/a~qhzyF0$5$0$7$4$6(4/cnujocw50$5$0$7$4$\
6(4/iXusWlsfraWsxmjrlbXfqXintuo90$5$0$7$4$6(4/gpzvgvmjsqbYYG0$5$0$7$4$6(4/iXmtok~eXoeseqzrXlL0$5$\
0$7$4$6(4/Wnc~rZej_50$5$0$7$4$6(4/nnrm_tXrwsffwcrtjZusgjmv~vYehlyZlu~tuv60$5$0$7$4$6(4/Wpydzeqfwk\
ydgy_20$5$0$7$4$6(4/~ovoaqfsheW50$5$v6$m1$1%2$q8%2(1(3(1$0^$m1$v6$m1$1%2$q8%2(1(3(1%0$ks4$m1$1%2$\
q8%2(1(3$fi9%0(3(3(1$7$4$6(4/acljppl70$5$0$7$4$6(4/ZY_tX~sp_20$5$0$7$4$6(4/aZtjydxphG0$5$0$7$4$6(\
4/ZZ_qq~twunj~bZigfv50$5$0$7$4$6(4/~W_tqk~Zspucegsr_zYW50$5$0$7$4$6(4/lsblYyE0$5$0$7$4$6(4/egykgl\
zm30$5$0$7$4$6(4/quWjYyxjuwd20$5$0$7$4$6(4/cWuWom30$5$0$7$4$6(4/X~XnbkttYni~scXrhd30$5$0$7$4$6(4/\
YjfukeqzdWx70$5$0$7$4$6(4/vjZja30$5$0$7$4$6(4/hlxvz~Wxi20$5$0$7$4$6(4/iXytjv_eqeXgjn_vri_L0$5$0$7\
$4$6(4/entXyodqjj30$5$0$7$4$6(4/dbqzbtkXtgmbwjtgp73$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/rW_\
nczocl13$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/YqkggWgsi23$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#\
1#0(3(3/xq~X13$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/qebWzspizjm13$~2/$~3#0(1/$bB#1#0(2/$g2#2\
#1$nD#2#1#0(3(3/wuxkffWhrasl~B0$5$0$7$4$6(4/glpjydxphG0$5$0$7$4$6(4/_kxgknn~60$5$0$7$4$6(4/_qsdyz\
tjYqizX40$5$0$7$4$6(4/gcvlcWbhy_oYxeprysnoybmWblsqS0$5$0$7$4$6(4/pyWqdZj~ymkuybgYskoantzephgbmafN\
0$5$0$7$4$6(4/_nqvzzM0$5$0$7$4$6(4/wcrpbiwZyrw90$5$0$7$4$6(4/cfirijdZb30$5$0$7$4$6(4/dgWmcspuas~3\
0$5$0$7$4$6(4/huh_awW20$5$0$7$4$6(4/dkYhtaQ0$5$0$7$4$6(4/rar_wszWpcg20$5$0$7$4$6(4/ywhbqptD0$5$0$\
7$4$6(4/jh~XO0$5$0$7$4$6(4/l_s~obzx70$5$0$7$4$6(4/WoZXssM0$5$0$7$4$6(4/Zimewqbp10$5$0$7$4$6(4/agi\
yoyw70$5$0$7$4$6(4/fldcZYZhG0$5$0$7$4$6(4/zXt~50$5$0$7$4$6(4/bewzmbusshK0$5$0$7$4$6(4/euhuhugkzvh\
_YfE0$5$0$7$4$6(4/entwXuemdposXq60$5$0$7$4$6(4/a_czvtfwzoZ10$5$0$7$4$6(4/yyyWpcX_rr30$5$0$7$4$6(4\
/vescWz_fuwZWWYqcWex~W_20$5$0$7$4$6(4/enZclyYpXvckpvvdaaxdewsxxstzysWvlwwdksrybrqnlrzkx10$5$0$7$4\
$6(4/XXk~rorvpyhWgxWtge~_qukfzXyr~~oqewlr_ryjozF0$5$0$7$4$6(4/_cemryxutlqhp~rdx_pdWZroqnmblphlmmx\
ahtyfnbcblehnzkag~i10$5$0$7$4$6(4/gphhzt50$5$0$7$4$6(4/hrxgqayjE0$5$0$7$4$6(4/warbecWog40$5$0$7$4\
$6(4/hWoim_g~cdbegZsxhxjZN0$5$0$7$4$6(4/etpw_eptZoG0$5$0$7$4$6(4/frtXbjsv_Z20$5$0$7$4$6(4/Xeb~ytt\
XG0$5$0$7$4$6(4/iiovnnpsmXzbepoyYfp~rZmJ0$5$0$7$4$6(4/XZdecrpc90$g2$3$q3$p3(3/vismXqwbnh30$5$0$7$\
4$6(4/ld~yz~10$g2$3$q3$p3(3/agyXdf20$g2$3$q3$p3(3/kWvtv~bskzgmyceaxcwqrI0$g2$3$q3$p3(3/surgXgaqje\
iZmWzjiZndqJ0$5$0$7$4$6(4/wijbuohuWs~yZL0$5$0$7$4$6(4/nm_szlbYgWfut_o_~Wzkagqr10$g2$3$q3$p3(3/eaw\
jymZvcwzn10$g2$3$q3$p3(3/jkdktjwyzdf40$g2$3$q3$p3(3/iwWkyxkwA0$g2$3$q3$p3(3/bwwpZycwXydnbjqh~dS0$\
g2$3$q3$p3(3/ggbbhfnhvghnXmjzbrgdg60$g2$3$q3$p3(3/pcxhpumsWtechwguxagxt_l_eYyehwamoksbhq~omkvYzZ5\
0$g2$3$q3$p3(3/WoZXssM0$g2$3$q3$p3(3/mjrnvZhvS0$g2$3$q3$p3(3/ZWpvYewYXqdYttshxG0$g2$3$q3$p3(3/X_X\
pWipw90$g2$3$q3$p3(3/yafgtih~Wp_eemvsD0$g2$3$q3$p3(3/Zqvhzlmajohrj50$g2$3$q3$p3(3/kgrZjXttnyn10$g\
2$3$q3$p3(3/tgsgceyYltrwytuoZ10$g2$3$q3$p3(3/qfXnvmhsmcpjXtS0$g2$3$q3$p3(3/lnjsxWbubo~XpiZZ10$g2$\
3$q3$p3(3/ZindjzrXxYflecfdQ0$5$0$7$4$6(4/lexrc_Wtmw_i60$g2$3$q3$p3(3/XWZbYgmkrtv~ZN0$g2$3$q3$p3(3\
/riYX~nwzmclxinYhpazmdaWlenlojiqbihdx~zbjntF0$g2$3$q3$p3(3/nrztZYyjes70$g2$3$q3$p3(3/WsrXtqlnWZie\
gxhwfchWnwnYyrXXXwenhkbuZWxmtYzpxbaO0$5$0$7$4$6(4/gktqtWdnhZvashzilZ90$5$0$7$4$6(4/nhpW~nj20$5$0$\
7$4$6(4/wYldepjosv12$~2/#0/$5$0$7$4$6(4/sizownvecezpZ_ezudT2$~2/#0/$5#1$0^#0(1$7$4$6(4/dxfmlbh50$\
5$0$7$4$6(4/nhhrsoWZo20$5$0$7$4$6(4/rgmptqbp10$5$0$7$4$6(4/sentZox30$5$0$7$4$6(4/lgcsjgiasmjw70$5\
$0$7$4$6(4/iwWkyxkwA0$5$0$7$4$6(4/xYlm~vqkqkvc10$5$0$7$4$6(4/XXYt_gK0$5$0$7$4$6(4/w_dnnrcap10$5$0\
$7$4$6(4/flZgri_krW80$5$0$7$4$6(4/YWknnXymcm__eD3$_9/$~2/$qT#0(1/$X3$zf1#2#1#0(3$gn1#1#0$~i1#1$_1\
#1$c8#1#0(2(2$jT#1$mO#1(1$Xk1#1(1$X1#1$cL#1$lA#1$u9#1$nJ#1#0(2(2(2(2$B$1$1$C#0(1^#2(3(3(4(3(3(2/j\
yiYL3$_9/$~2/$qT#0(1/$X3$zf1#2#1#0(3$gn1#1#0$~i1#1$_1#1$c8#1#0(2(2$jT#1$mO#1(1$Xk1#1(1$X1#1$cL#1$\
lA#1$u9#1$nJ#1#0(2(2(2(2$B$1$1$C#0(1^#2(3(3(4(3(3(2/agyXdf25$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1\
#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$X3$zf1#1$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x\
7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$Za1#4$c3#4#3(2$lE#4#3#\
2#1#0(5(3(3$gn1$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5\
$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$Za1#4$c3#4#3(2$lE#4#3#2#1#0(5(3$~i1$tB#4#4$t5#5\
$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3\
$lE#5#4#3#2#1(5#0(5^(2$_1$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(\
2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$c8$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(\
2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$\
Za1#4$c3#4#3(2$lE#4#3#2#1#0(5(3(2(2$jT$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#\
5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$mO$tB#4#4$t5#5$_A#5$y7#5\
$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#\
2#1(5#0(5^(2(1$Xk1$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$Z\
I#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2(1$X1$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2\
(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$cL$tB\
#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(\
2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$lA$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3\
#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$u9$tB#4#4$t5#5$_A#5$y7#5$x7#\
5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(\
5#0(5^(2$nJ$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#\
5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$Za1#4$c3#4#3(2$lE#4#3#2#1#0(5(3(2(2(2(2$B$1$1$C#0(1\
^#1(3(3(4(3(3(2/hcblvk~gmjrm45$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4\
/$X3$zf1#1$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5\
$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$Za1#4$c3#4#3(2$lE#4#3#2#1#0(5(3(3$gn1$tB#4#4$t5#5$_A\
#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE\
#5#4#3#2#1(5#0(5^(2$Za1#4$c3#4#3(2$lE#4#3#2#1#0(5(3$~i1$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2\
$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$_1$tB#4\
#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(\
2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$c8$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5\
#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$Za1#4$c3#4#3(2$lE#4#3#2#1#0(5(\
3(2(2$jT$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x\
7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$mO$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y\
7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2(1$Xk1$tB#4#4$t5#5\
$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3\
$lE#5#4#3#2#1(5#0(5^(2(1$X1$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(\
2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$cL$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#\
4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(\
2$lA$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$\
c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$u9$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$\
x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$nJ$tB#4#4$t5#5$_A#5$y\
7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4\
#3#2#1(5#0(5^(2$Za1#4$c3#4#3(2$lE#4#3#2#1#0(5(3(2(2(2(2$B$1$1$C#0(1^#1(3(3(4(3(3(2/Xsawzdizzh65$~\
2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$X3$zf1#1$tB#4#4$t5#5$_A#5$y7#5\
$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#\
2#1(5#0(5^(2$Za1#4$c3#4#3(2$lE#4#3#2#1#0(5(3(3$gn1$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_\
A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$Za1#4$c3#4#3\
(2$lE#4#3#2#1#0(5(3$~i1$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(\
2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$_1$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(\
2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$c8\
$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5\
#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$Za1#4$c3#4#3(2$lE#4#3#2#1#0(5(3(2(2$jT$tB#4#4$t5#5$_A#5$y7#5$x\
7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#\
1(5#0(5^(2$mO$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y\
7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2(1$Xk1$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e\
9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2(1$X1$tB#4\
#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(\
2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$cL$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5\
#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$lA$tB#4#4$t5#5$_A#5$y7#5$x7#5$\
c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#\
0(5^(2$u9$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$\
x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$nJ$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$\
y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$Za1#4$c3#4#3(2$l\
E#4#3#2#1#0(5(3(2(2(2(2$B$1$1$C#0(1^#1(3(3(4(3(3(2/WWpkwzctzweuv~ywwwynmsyupWhhZvxld85$~2/$~3#0(1\
/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$X3$zf1#1$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#\
5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5\
^(2$Za1#4$c3#4#3(2$lE#4#3#2#1#0(5(3(3$gn1$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$\
x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$Za1#4$c3#4#3(2$lE#4#3\
#2#1#0(5(3$~i1$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$\
y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$_1$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$\
_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$c8$tB#4#4$t\
5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(\
2(3$lE#5#4#3#2#1(5#0(5^(2$Za1#4$c3#4#3(2$lE#4#3#2#1#0(5(3(2(2$jT$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#\
4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(\
2$mO$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$\
c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2(1$Xk1$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7\
#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2(1$X1$tB#4#4$t5#5$_\
A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$l\
E#5#4#3#2#1(5#0(5^(2$cL$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(\
2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$lA$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(\
2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$u9\
$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5\
#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$nJ$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5\
$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$Za1#4$c3#4#3(2$lE#4#3#2#1\
#0(5(3(2(2(2(2$B$1$1$C#0(1^#1(3(3(4(3(3(2/iaqzD6$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2\
/$_9/$ZP#3#2#1#0(4/$s3#4(1/$X3$zf1#2$kM#5#4#3#2#1#0(6$mH#5#4#3#2#1#0(6(3$gn1$kM#5#4#3#2#1#0(6$mH#\
5#4#3#2#1#0(6$~i1$kM#5#4#3#2#1#0(6$_1$kM#5#4#3#2#1#0(6$c8$kM#5#4#3#2#1#0(6$mH#5#4#3#2#1#0(6(2(2$j\
T$kM#5#4#3#2#1#0(6$mO$kM#5#4#3#2#1#0(6(1$Xk1$kM#5#4#3#2#1#0(6(1$X1$kM#5#4#3#2#1#0(6$cL$kM#5#4#3#2\
#1#0(6$lA$kM#5#4#3#2#1#0(6$u9$kM#5#4#3#2#1#0(6$nJ$kM#5#4#3#2#1#0(6$mH#5#4#3#2#1#0(6(2(2(2(2$B$1$1\
$C#0(1^#2(3(3(4(3(3(2/xq~X10$5$0$7$4$6(4/owX_uXjpWZigdmhmujZyslyhsZryWuwWwzwrkmXYZbytZxkomeYXxyiy\
dgsp~qiconr~jWw20$5$0$7$4$6(4/mphqpbmdtgsdbupvacopzyk_wlquYp20$5$0$7$4$6(4/wiifXqf10$5$0$7$4$6(4/\
awszD0$5$0$7$4$6(4/tmuyp60$5$0$7$4$6(4/lcmbxhnXjl10$5$0$7$4$6(4/bkjrZuWptbYmtfcm_km~N0$5$0$7$4$6(\
4/dY~nnel20$5$0$7$4$6(4/dlraZedfiatv40$5$0$7$4$6(4/ahsjXbnbXavk_jY32$~2/$~3#0(1/$X3$c2#1#0(2$_7#1\
#0(2(2/qX90$5$0$7$4$6(4/kua_j_gtlhjg50$5$0$7$4$6(4/qYkjksnizfeo22$~2/$~3#0(1/$X3#1$c3#1#0(2(2/jyi\
YL0$5$0$7$4$6(4/XebhdfwZqavaYx10$5$0$7$4$6(4/mgWxxoxich~l62$~2/$~3#0(1/$X3#1$c3#1#0(2(2/WoZXssM2$\
~2/$~3#0(1/$X3#1$c3#1#0(2(2/phbm12$~2/$~3#0(1/$X3#1$c3#1#0(2(2/jh~XO2$~2/$~3#0(1/$X3#1$c3#1#0(2(2\
/qX90$5$0$7$4$6(4/rvrn~be10$5$0$7$4$6(4/sr~auaW10$5$0$7$4$6(4/ch_afdugmf_pucg20$5$0$7$4$6(4/WZdoh\
ziT0$5$0$7$4$6(4/qoitYbYbouxxWbfrucwabbj_ai_ck_sdhkzYoiZiqhyzyptjZfsaqexeo~cakWcyzhZ_rxjpmiyjcdof\
dr20$U/bmesZ_zb~pjqaj~elwsujC0$U/aer~suXmxXh10$5$0$7$4$6(4/sgcv_ppioz80$5$0$7$4$6(4/vwXoqnXmvA0$U\
/eswW~uW70$5$0$7$4$6(4/rcmjuhw~WZroZ10$5$0$7$4$6(4/d_oteizl40$5$0$7$4$6(4/Ybuqecfadwhxqmkpydg~N0$\
5$0$7$4$6(4/Z~zXvl_jhr_fYi30$5$0$7$4$6(4/ZsqvnlR0$5$0$7$4$6(4/Wdvwdupoiklx30$5$0$7$4$6(4/_ouwktnl\
10$U/aycjvkulembolovuuvgm~y30$U/Wrzwulx93$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/agyXdf20$5$0$\
7$4$6(4/bxaxnb10$5$0$7$4$6(4/fYl~h43$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/qaW~ovO0$5$0$7$4$6\
(4/_ayeolXsysiwypnvqlkxyD0$5$0$7$4$6(4/j_jqzdo50$5$0$7$4$6(4/cnuWcxpt50$5$0$7$4$6(4/_cqjdZotZffZy\
xC0$5$0$7$4$6(4/peXsuttfhzndnvw_crqvfluswa70$5$0$7$4$6(4/qo_Yum__difzYhZwXsen~i10$5$0$7$4$6(4/~iv\
jYgthzs~wutyjW70$5$0$7$4$6(4/qWa_ypoawZstvYtte30$5$0$7$4$6(4/u_oglhWyXb_s20$5$0$7$4$6(4/mq~yejvvi\
assffxvD0$5$0$7$4$6(4/bcwomzdkuiz10$5$0$7$4$6(4/WhconqieYvovpxvlWK0$5$0$7$4$6(4/WZyZpzYlc~ktx70$U\
/ecmoZyqwWYfZ_hvdrwbW80$U/WoZXssM2$~2/$~3#0(1/$X3#1$c3#1#0(2(2/qabYwm12$~2/$~3#0(1/$X3#1$c3#1#0(2\
(2/WuWmv22$~2/$~3#0(1/$X3#1$c3#1#0(2(2/emo_fetG2$~2/$~3#0(1/$X3#1$c3#1#0(2(2/bskrhvktfacwYZaqilj2\
2$~2/$~3#0(1/$X3#1$c3#1#0(2(2/wclf~_ckw~fXmee_xtnngliXb12$~2/$~3#0(1/$X3#1$c3#1#0(2(2/Wa~dmcfqvxi\
b22$~2/$~3#0(1/$X3#1$c3#1#0(2(2/x_tWom30$g2$3$q3$p3(3/sYZbzfZunyn10$g2$3$q3$p3(3/x_tWom30$5$0$7$4\
$6(4/fWYdYofbjwtwtgimduoYf50$U/egykglzm30$5$0$7$4$6(4/lgddvzierJ0$5$0$7$4$6(4/aWuwnkcuhlD0$5$0$7$\
4$6(4/iynglr~Wobb_hsS0$5$0$7$4$6(4/chf_~xiwlg_eno~50$5$0$7$4$6(4/p_ojqfniuheZuuezZcu10$5$0$7$4$6(\
4/czqXa~XxsWtYl20$5$0$7$4$6(4/WxagukXfzajWl20$5$0$7$4$6(4/gZouesO0$5$0$7$4$6(4/lcw_wriWftZc_hZhhl\
coYqoc10$5$0$7$4$6(4/wkYrnarwYnbgjulN0$5$0$7$4$6(4/hzvjagkqhG0$5$0$7$4$6(4/x_juxbixr60$5$0$7$4$6(\
4/bfXevgu~Y10$5$0$7$4$6(4/cZtdyZt~Y10$5$0$7$4$6(4/WZdyubXj_50$5$0$7$4$6(4/scapaXXtz~k30$5$0$7$4$6\
(4/agidhp40$l1/iexnbnbptXvA0$l1/qaW~ovO0$l1/iaqWy__jtvC0$X3$yO$2$dB(2$XE$2$2$xD$XC(4(2/YWZqXbwgim\
60$l1/kcmZueY_fb~y10$l1/ggcmfc_~nkliI0$l1/woayZjt20$l1/ksbZaas_yZgcactXvWgcbjkizwaxrsxdZ_fmoXXg~_\
ihA0$l1/qabYwm10$l1/m_tqq_evrpbxcj20$l1/nhpW~nj20$l1/WoZXssM0$X3$yO$2$dB(2$XE$2$2$xD$XC(4(2/WoZXs\
sM0$l1/YmZw_tvtosskvpqrira90$l1/plpcsqgypWP0$l1/leXyXpvyqasl~B0$l1/mnlibA0$l1/WoXfZymxXiebfc10$l1\
/agyXdf20$l1/rWydmc~zkufltf_na10$l1/Yyikhs_pvtgz40$l1/ncvkrcfpteinfhrelWr_pnewl40$l1/ymylqWcYfZxq\
ynbojWqZdnxoWbcg10$l1/egykglzm30$l1/jmZpm~ns40$l1/wubXjuxY60$l1/naqvzYa~b10$l1/lexhiZrlzqnX~Xj_va\
P0$l1/otvT0$l1/qX90$l1/hmYZwyvZ80$l1/tWpojtf~aG0$U/wwnhufD0$l1/kcl_gnji20$l1/Zakmdnji20$U/lopmf50\
$l1/eyyqk_vd10$U/zXt~50$U/bvgbvXeyfp60$U/WZrwjrt30$U/XhbrlxvqYwaeXZyqeerD0$U/~wqizdmcWWvh_jiwu10$\
U/yW_pefaorlwgy~50$U/a_yXevF0$U/nlhuyy_B0$l1/XXgvyK0$U/ph~fZXzhmXwh30$U/ldtzbqt60$U/wuhc__WWmi_dm\
yy~~nWfX40$U/afooh_jomkjlxrksijvzyN0$U/qwsZu_b~kH0$U/kqgdqlmihgQ0$U/_X~smWmatmWG0$l1/ygXyYveflV0$\
U/x_tWom30$U/wsgbZoZjXccteYqA0$U/ms~qbfheclirnl_upjYnjqWXjrzpgWgdpdiC0$U/rwntYlqwstqP0$U/diocjtgp\
htzs70$U/aWkkE0$U/ypA0$l1/ZXrYukph10$l1/ckuYy60$5$h1$c5$q5$r5(4/Ys~Z80$5$h1$c5$q5$r5(4/nwniehtmny\
gx10$5$h1$c5$q5$r5(4/qX90$5$h1$c5$q5$r5(4/lqa~os_40$5$h1$c5$q5$r5(4/uyto~_dYbtis40$5$h1$c5$q5$r5(\
4/ciyXlzv10$5$h1$c5$q5$r5(4/pkYabipaYco10$5$h1$c5$q5$r5(4/jWfapzvfG0$5$h1$c5$q5$r5(4/YovYknxX20$5\
$h1$c5$q5$r5(4/xqafozvfG0$5$h1$c5$q5$r5(4/kcfu~uZZmuwV0$5$h1$c5$q5$r5(4/pldedXXdyrevql10$5$0$7$4$\
6(4/ukeZpvO0$5$h1$c5$q5$r5(4/fumqyuccvisna_sC0$5$h1$c5$q5$r5(4/aW_Y_WfamceqbisxyvYanZz10$U/flxfxn\
f_hp_ipoYiyYepfjrfeYcXmfqwzXhWoeojbdo~ZkxjyawWokaejtjjnzrWan10$U/mhtne~XaruiiZZorrcwZ10$U/_blv40$\
U/dfl_ZWZb10$l1/YynxepaZgb10$l1/yolxsqiC0$l1/hsrkzor90$l1/YkWbcR0$l1/kehlxZaWWgl~ayXYbL0$l1/~Wb~s\
~uyyqpcB0$l1/Xjsi_eZrmigzYwm~q_w40$l1/XjsximplntpmcYj_itn10$l1/zXt~50$l1/zyt_hmXcntpwixjXmW~ljwic\
ibqxwZhv~gmdvH0$l1/xvhc10$l1/_blv40$l1/calcXYxXtdsaueq10$U/fjjxoyfa_~dftemybmZbiZgcmcfetgb20$U/nw\
coiXWrvM0$5$0$7$4$6(4/hnhnwmqkjZYd30$5$0$7$4$6(4/eumfirzpyzu10$5$0$7$4$6(4/kcxtnakhy22$j1/$i8#0(1\
/$u6#1#0(2/qabYwm12$j1/$i8#0(1/$u6#1#0(2/x_tWom30$U/zayu_dznhWusrmYoqdXmF2$j1/$i8#0(1/$u6#1#0(2/Y\
s~Z80$U/gqlorcwjpnhabWpvcogcWX_gXyrkfnY~_70$U/_yagmgo60$5$0$7$4$6(4/XcmmlkQ0$5$0$7$4$6(4/jurksokg\
hmWgemhgt_vu30$5$0$7$4$6(4/XW_arhzbmoattafXtdx50$U/bcqwt~kqZvZ30$U/jixluYYzy10$l1/uebdr_klZfdwWdi\
txZpwqnZ90$l1/iaqzD0$l1/Ys~Z80$5$h1$c5$q5$r5(4/Yiybbk~hth_Wdny80$5$h1$c5$q5$r5(4/rmjzjyvYrupi10$5\
$h1$c5$q5$r5(4/qaW~ovO0$5$0$7$4$6(4/wrn~o10$5$0$7$4$6(4/y_jWmwhnkU0$5$0$7$4$6(4/XY_xZnob~enxYevsf\
bextvy40$5$0$7$4$6(4/ignWstxjmaonxZ~vzjgy_oF0$5$0$7$4$6(4/flxnwqx_ov10$5$0$7$4$6(4/hsjrcZbn_muauY\
Wxxxcera_frz~_seiXsh~~cpviqpmbfwaQ0$5$0$7$4$6(4/~_nmWqf10$5$0$7$4$6(4/ssZ_mmZ_bup~xo40$5$0$7$4$6(\
4/kYusqZhyrbfokZWmfgfdcadwYvbZlwouqbtzvWaZgcoxatdc~ucd60$5$0$7$4$6(4/calynyZ__10$5$0$7$4$6(4/oynZ\
Zsf~aG0$5$0$7$4$6(4/tgitlvq60$5$0$7$4$6(4/XuuxsoO0$5$0$7$4$6(4/XxwYuvh50$5$0$7$4$6(4/zsgrdfsjr20$\
l1/jcWhngnusgyF0$l1/XhitvL0$l1/kpxgpapsqze_pzfgysqsapZcerkE0$l1/nptYqcuxdqY~ow~ZtjZbbunqctcxWvZhr\
krmkuegwYpyszXWfqpzpaW10$5$0$7$4$6(4/~ssrxcjXZj10$5$0$7$4$6(4/myidzngkt10$5$0$7$4$6(4/gdf~emymqku\
~opWg20$U/qoixWtfwnqjdtakhsXmqrpWwsqZ10$5$0$7$4$6(4/prnpptb~mk50$5$0$7$4$6(4/ncmoswwubywfjnfX10$5\
$0$7$4$6(4/fcvnhvrXvyulYgW~kjXfrigtey30$5$0$7$4$6(4/pareiYsakWuyszgviaZmvXA0$5$0$7$4$6(4/wusyaWI0\
$5$0$7$4$6(4/qnXfpYll60$5$0$7$4$6(4/ZwgcqgcvoteuxhlWaak_drdkkivqdfxs60$5$0$7$4$6(4/x_tWom30$5$0$7\
$4$6(4/YcwlpcZetqZZh30$5$0$7$4$6(4/rehdhgotO0$5$0$7$4$6(4/WZdlrzgdW30$5$0$7$4$6(4/XhhxWcw20$5$0$7\
$4$6(4/dxfmlbh50$5$0$7$4$6(4/WdYzvXtcyM0$l1/gpfaYp_YplcunkyqvoebogkqXraJ0$l1/hptwgi_iW_zrlmxwroeb\
ogkqXraJ0$l1/npndfWmmuXpcbuwrv_jpnlxzklpfxsWqjYqhC0$U/bmmk_kseujYqshxb32$ZC/$Xl1#0(1/$xF#1$df1#1#\
0(2(2/lqa~os_42$ZC/$Xl1#0(1/$xF#1$df1#1#0(2(2/dubcqg~qb22$ZC/$Xl1#0(1/$xF#1$df1#1#0(2(2/Wkyj~jvai\
jbXB2$j1/$i8#0(1/$u6#1#0(2/lsblYyE2$j1/$i8#0(1/$u6#1#0(2/kcxtnakhy20$U/ejvvWZnska32$j1/$i8#0(1/$u\
6#1#0(2/wo~wX~Zj92$j1/$i8#0(1/$u6#1#0(2/agyXdf20$l1/qcfsYYhWeighs_M0$l1/xa_eilh80$l1/eaaw_dYguuWb\
lqe_WhttwlzW50$l1/rmybilh80$l1/hsZjidfnjth20$l1/qwcpixc_okqwXkorfilcXlqjxcXXbzyyg10$l1/nhrtaij20$\
l1/uwXok_ikirjivaZmkir_lhduO0$l1/gfj~vweZWgvxggbaknzoZ_deD0$l1/XtYolzsrYlxyyWsujwjcrvhnvdYZg10$U/\
cWdsj_tqiczstw_zc10$U/himskfooxue~jhoftinZ10$U/gXdphvdmWjyzlszsXlY_djzzwgdlT0$U/WgctsX~Y~20$U/iZm\
ibcQ2$ZC/$mK#0(1/$xF#1#0(2/qabYwm10$U/yoqfauqcXgelf40$U/fpvtypekeylcr~uatnotfXjkqfr60$U/fnlzcphgl\
mbgxzwhonotfXjkqfr60$U/YvvsYqlgpuknrXfr_cgyWvYY90$5$0$7$4$6(4/rrvgmvcflfxsilZ_W~uzrYijYwqeompjnC0\
$5$0$7$4$6(4/qlz~jqteofqlatymm40$5$0$7$4$6(4/nslhXYqYa30$5$0$7$4$6(4/qm_hWvi40$5$0$7$4$6(4/qgispn\
otcZYkr90$5$0$7$4$6(4/drlysqalook_O0$5$0$7$4$6(4/elndcZl16$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0\
(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$s3#4(1/$X3$kM#5#4#3#2#1#0(6$mH#5#4#3#2#1#0(6(2/xeyao_tqluo_ug36$~2/\
$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$s3#4(1/$X3$kM#5#4#3#2#1#0(6$mH#5\
#4#3#2#1#0(6(2/XoddhrZXxtbmmug60$5$0$7$4$6(4/fn~jXduyuciw10$5$0$7$4$6(4/kbppfeecZg60$U/tzx~B0$5$0\
$7$4$6(4/mnrmrhigjwZlyYgjyrYYf10$5$0$7$4$6(4/qjXZfdhqtb_Yvflv~Ywyd~qkyqsdfkW~60$5$0$7$4$6(4/fidmw\
rqns~jnWXzhtlbjffmXvbqbdeum70$5$0$7$4$6(4/lsgtsgdj50$5$0$7$4$6(4/m_zcnwxzyvonuhljX10$U/wo~wX~Zj90\
$5$0$7$4$6(4/giiptXbtR0$5$0$7$4$6(4/bsgxozXdydduruF0$5$0$7$4$6(4/e_hbZsrWaiXuinampv_kZXd~jjlpqqf~\
oof50$5$0$7$4$6(4/Weg~lzai30$5$0$7$4$6(4/aZYmzleZykbdZ~WnerualZsazoddrp_rprmkvwoWvsWfhkmgi40$5$0$\
7$4$6(4/ge~_ouo_wsZ90$5$0$7$4$6(4/YtWfyyYkiz~iXsb_ufWlZqqnkZqzE0$5$0$7$4$6(4/Wdyv_etkfec_P0$5$0$7\
$4$6(4/yYabxuhjjWzn40$5$0$7$4$6(4/nmowchkvietzywdpiefZ~ygyrmqZc80$5$0$7$4$6(4/fqjxowvXirxwjpqw~yk\
xxkhXumvipgzwvtcP1$YP/$X3$i4#0(1$c3$i4#0(1$tH#0(1(2(2/XwlkxoeXuyn11$YP/$X3$i4#0(1$c3$i4#0(1$tH#0(\
1(2(2/bithnushpzswWrrkB0$5$0$7$4$6(4/pWkopfzctgmputotkgqlk~~~uvz80$5$0$7$4$6(4/kWtwsok70$5$0$7$4$\
6(4/XZywgcpZlrntakejcskyfvbYvkmcqjH0$5$0$7$4$6(4/dhkuthT0$5$0$7$4$6(4/oclafi~edvZ30$5$0$7$4$6(4/v\
smqtodcn20$5$0$7$4$6(4/quriyrzpeywk20$5$0$7$4$6(4/zYqXam_mszxmhWtqk10$5$0$7$4$6(4/pnvqwsfXpZXfm10\
$5$0$7$4$6(4/knjdgnlykffgY20$5$0$7$4$6(4/kblqgZjaxyx12$~2/$~3#0(1/$X3#1$c3#1#0(2(2/ykjlpvO0$5$0$7\
$4$6(4/b~Xta10$5$0$7$4$6(4/vwiwq~YC0$5$0$7$4$6(4/ngtihhegbsklcr12$~2/$~3#0(1/$X3#1$c3#1#0(2(2/Ycw\
Wnsbahfbftlgo62$~2/$~3#0(1/$X3#1$c3#1#0(2(2/yyyWpcX_rr32$~2/$~3#0(1/$X3#1$c3#1#0(2(2/otvT2$~2/$~3\
#0(1/$X3#1$c3#1#0(2(2/io_xekXie_dWybx12$~2/$~3#0(1/$X3#1$c3#1#0(2(2/Yyx~XZfh12$~2/$~3#0(1/$X3#1$c\
3#1#0(2(2/vusneilwtwwXgtA2$~2/$~3#0(1/$X3#1$c3#1#0(2(2/owcbuozaudtz12$~2/$~3#0(1/$X3#1$c3#1#0(2(2\
/miisswmWcvYbqm~aoxa42$~2/$~3#0(1/$X3#1$c3#1#0(2(2/WsqynnnWWh_32$~2/$~3#0(1/$X3#1$c3#1#0(2(2/agiy\
oyw72$~2/$~3#0(1/$X3#1$c3#1#0(2(2/sYfYfhmwcnpx~r31$_9/$g2$h2$B$1$1$C#0(1^#0(3$a2#0(1(2$~E$f1$B$1$\
1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2$wA$f1$B$1$1$\
C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C\
#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$hD$f1$\
B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$\
1$C#0(1^#0(3$a2#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$iF\
$B$1$1$C#0(1^#0(3$a2#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f\
1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3\
$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$a2#0(1(2(3/Ys~Z80$5$0$7$4$6(4/xoqnrcnZvj\
gurYr10$5$0$7$4$6(4/wyXcZXbgclYmleW70$5$0$7$4$6(4/fndspcm80$5$0$7$4$6(4/epZkrzgdW30$5$0$7$4$6(4/l\
YvY~Yo_Y~~fydfeE0$5$0$7$4$6(4/ZgingzveYhmcrnncjx10$5$0$7$4$6(4/pafifqfljdmvxgbYjmfunavk~yw~muop_a\
necbgyyebxZ_uWYznaetnt~~qctijtoyipcfqy_vmntr~zfhehh~ydtmfYvtso90$5$0$7$4$6(4/nagweWqupgXoXhzWjwtt\
kpzmcG0$5$0$7$4$6(4/qcmYZWldjWgsm40$5$0$7$4$6(4/aWktk~W20$5$0$7$4$6(4/h_yZk~vkispyby_h~zzWa60$5$0\
$7$4$6(4/fkzrjWdWamtxvrYrtvkpmycruh~gZjknusxWfefwZnYvqXtpvoYZpivzZcyuibusio_tZpw_mYY80$5$0$7$4$6(\
4/kYecgcdogyfa~mkuYXnbWhvtvfy~gyjt_~kk_p70$5$0$7$4$6(4/wkjeWm_ycmlv10$5$0$7$4$6(4/enxzqbyjflcpB0$\
5$0$7$4$6(4/aoeZfYrpvslv~vhozf10$5$0$7$4$6(4/XvWuqvoeyws_j10$5$0$7$4$6(4/_yphc~ercfk50$5$0$7$4$6(\
4/gnxvccxyau_ccoetcog~_hf60$5$0$7$4$6(4/gnxvontezfjr70$5$0$7$4$6(4/qkzXnvahajyZZ20$5$0$7$4$6(4/ft\
zWzhziqlzkr20$5$0$7$4$6(4/YjZwwmzqey_rjl20$5$0$7$4$6(4/onfiogzsmj~vreygWmeoujjjL0$5$0$7$4$6(4/mh~\
jhvZauhatd10$5$0$7$4$6(4/nnfnxnpqYpxtxsj_ovymo40$5$0$7$4$6(4/jnrbaai__Xkfnfxswmfprp_fcwe60$5$0$7$\
4$6(4/jlZkfjqgXXihYzrY10$5$0$7$4$6(4/hvnejkbrZret10$5$0$7$4$6(4/mpn~cxp_~lbwowxgjfarWy_hvn50$5$0$\
7$4$6(4/llhyZmnu~oii20$5$0$7$4$6(4/njzpmpth~Zbpym10$l1/gvrbncvvdxgqXutgmujr~ikcdG0$5$0$7$4$6(4/fg\
n~h40$5$0$7$4$6(4/fldoaspmslzkqxC0$5$0$7$4$6(4/WjZwWzdtsxcm~lZyB0$5$0$7$4$6(4/WlZaszthknfXfkheu10\
$5$0$7$4$6(4/frrbZxXx10$5$0$7$4$6(4/eseom_ctevtuunn30$X3$0$0|$tV$0$0$0^$0$~6^(3(2/xq~X10$5$0$7$4$\
6(4/jkdjkyfE0$5$0$7$4$6(4/fltcrXteb30$l1/_X~_WWkte_XWyk10$5$0$7$4$6(4/kaznxvZpS0$U/aWZseqvtgeewvX\
orZ20$U/brisuqcvczxmijnqzW~gnhjZcuI0$U/_qlfzqned~atjridfgrum~ryxXcgzvYoZwf30$U/Zoumcnqzm_fiywzXch\
uoa10$U/zZl~20$U/iZysXkkhYm~cls_byes20$5$0$7$4$6(4/iWkcob~eYnyZvdbuXmwM0$5$0$7$4$6(4/Zfnpveej_50$\
5$0$7$4$6(4/hnlj~yvnkgWZaqkB0$5$0$7$4$6(4/bttjvcmsW30$5$0$7$4$6(4/Wo_q~cif50$5$0$7$4$6(4/klzasaxb\
r20$5$0$7$4$6(4/qlzf_zoXyoinhWvWutjvXofvhedtmkpkgWXkjZg_nftrndwnwczrZcru_sntYzrj10$5$0$7$4$6(4/eb\
hatpqhrv20$5$0$7$4$6(4/pkzwgy_oaaiG0$5$0$7$4$6(4/w_YzngujwkkrsXsptmZptgeoH0$5$0$7$4$6(4/WZatdz~gm\
c~qL0$5$0$7$4$6(4/XXqalfhoXWdZxdsA0$5$0$7$4$6(4/sYfbj_dmswY~J0$5$0$7$4$6(4/~ypnXxfukYuwt20$5$0$7$\
4$6(4/qihZbcpXeWyavwk_cp10$U/owh_kojR0$U/~iscsyptllm80$U/bnol_xkei50$l1/jljznadd22$~2/$~3#0(1/$X3\
#1$c3#1#0(2(2/hooXewvsaxwxgmi12$~2/$~3#0(1/$X3#1$c3#1#0(2(2/pdZbmqhe_A0$5$0$7$4$6(4/rnnlzksu32$~2\
/$~3#0(1/$X3#1$c3#1#0(2(2/imjo~nqlo22$~2/$~3#0(1/$X3#1$c3#1#0(2(2/iwxelj60$U/jumcdjWzkytZXrI0$U/W\
_yozluoWzyt~ztyW_70$X3$yO$2$dB(2$XE$2$2$xD$XC(4(2/i_owia_iZ10$5$0$7$4$6(4/ztcp_70$5$0$7$4$6(4/djy\
pqauadgXlpdpsqk70$5$0$7$4$6(4/avvXxWtqhbnkYWyzpoalpodsawze~ktWyX90$5$0$7$4$6(4/iXmtXsZpktkq20$5$0\
$7$4$6(4/fdlapxctuXyE0$5$0$7$4$6(4/hfz~Whtrmo50$5$0$7$4$6(4/py~qpulmoniqqriXXvj_lWhmwhtZ_hm_nwqsn\
20$5$0$7$4$6(4/wZhng~aiZmQ0$5$0$7$4$6(4/ghxkmfr80$5$0$7$4$6(4/fxrmlb~U0$5$0$7$4$6(4/fnbcob60$5$0$\
7$4$6(4/gd~jbyww12$j1/$i8#0(1/$u6#1#0(2/pbbpJ0$l1/XdeYvycwfabwomuasZXl30$l1/Yx~aX~soYntjupYzvhabk\
10$l1/hlpfvurrwZfkol~Y20$5$0$7$4$6(4/wvhc10$l1/YtYkfc_Wikjryrnagjuokbsf10$l1/ZzicxZiXjk30$5$0$7$4\
$6(4/YcbedihxbL0$5$0$7$4$6(4/WvmwxwjvvZzowrjpxlh20$5$0$7$4$6(4/XWhnXe~srqifjtsh60$5$0$7$4$6(4/_km\
bspq10$l1/_qbukqdwywaipxnpixciu~bD0$l1/~YtzgZWbxvprdtwwxprm70$l1/fllbyraoh~XwdYvrnxzwx20$5$h1$c5$\
q5$r5(4/leWWk~mog~YJ0$5$h1$c5$q5$r5(4/vkXeXualcdjjao30$5$h1$c5$q5$r5(4/Wibxo~fo70$5$h1$c5$q5$r5(4\
/hapz_tsWho10$5$h1$c5$q5$r5(4/u_tzmzYaooYnWX~zxpoquk10$U/vyyfiZoqvuepnrkxsev10$U/jumo~zsq60$U/k_y\
ahmnviv10$U/rwxxdE0$l1/vyitan10$l1/bbqZg_ahC0$l1/ggyk_ul20$l1/Yaljt20$U/hugxZgkqnii20$5$0$7$4$6(4\
/yptoYc_t_ovuyaauWczr~XngnWxnjoR0$5$0$7$4$6(4/njdun~gplkzwmlag32$~2/$~3#0(1/$X3#1$c3#1#0(2(2/lsgt\
sgdj50$5$0$7$4$6(4/Ydovy~hbungagzXZrmd~abqyZptizZvmbdq70$5$0$7$4$6(4/blWdncyyefeostrezo10$U/myc~i\
WeyWpXk_ZluymxukgqXzXfpiXogqy~pzcxrdYizwkqtY10$U/oeX~yxF0$5$0$7$4$6(4/ignmhwjmqnjbwgL0$5$0$7$4$6(\
4/zsmcXX60$5$0$7$4$6(4/npvpdzzX80$5$0$7$4$6(4/tyXw~zonddrbwG0$5$0$7$4$6(4/XZ~iiiysgqnoumjma30$5$0\
$7$4$6(4/epdvZrmnWa20$5$0$7$4$6(4/lpzccWmtZhW10$5$0$7$4$6(4/WWfr~fg_nfvYW20$5$0$7$4$6(4/ZxgnsqZra\
omsxvzpWb30$5$0$7$4$6(4/_wtmkmrwY_kM0$5$0$7$4$6(4/bqqWhlncxjwplh12$kG/$kl5#0(1/$gr5#1$md5#1$so4#1\
$rl5#1#0(2(2(2$ml5#1#0(2(3/qabYwm10$5$0$7$4$6(4/~omgWqlYrG0$5$0$7$4$6(4/Yxqg_upYfB0$5$0$7$4$6(4/_\
qmooD0$5$0$7$4$6(4/msWYgmgppaXoaP0$5$0$7$4$6(4/euhagppfG0$5$0$7$4$6(4/YwhbiYeast_qrgisten20$5$0$7\
$4$6(4/or~zrhh40$5$0$7$4$6(4/aa~be_ajmf20$5$0$7$4$6(4/garcodi10$5$0$7$4$6(4/YgnfWa_qaiiuauF0$5$0$\
7$4$6(4/enpzXrZgbzy__hzqi30$5$0$7$4$6(4/bcwo~l60$U/epdn_iaju_XgsidbpWXXgYqWn22$j1/$i8#0(1/$u6#1#0\
(2/YkWbcR2$j1/$i8#0(1/$u6#1#0(2/owxoeU0$U/mbzlefeI0$U/uubcenrggZildyl~WchdZvgcYqziy20$U/fYl~h40$5\
$0$7$4$6(4/Zrjxcqk30$5$0$7$4$6(4/pkeXeXE0$5$0$7$4$6(4/Yppdye92$j1/$i8#0(1/$u6#1#0(2/ntY~10$5$0$7$\
4$6(4/qusepohbefN0$5$0$7$4$6(4/jalYL0$5$0$7$4$6(4/qijqyng30$l1/kffpcndK0$5$0$7$4$6(4/fchrd_Xywzkj\
Z_D0$5$0$7$4$6(4/caqzvzybdwZg_hcvdn50$5$0$7$4$6(4/XoumkzXXvsqdgU0$U/frtwvycZqiuwrZbXkopteeZwW24$j\
1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/zZl~\
24$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/\
tiigvwZ~apkeiM4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$\
aB#3#2#1#0(4/etfXZ_k50$g2$3$q3$p3(3/ygdpYjgc_wfyl~z20$g2$3$q3$p3(3/aYpdikurd~jqkXw_WlD0$5$0$7$4$6\
(4/sengixabyewwotZinimt10$5$0$7$4$6(4/ygWfcjR0$g2$3$q3$p3(3/qecbiz90$5$0$7$4$6(4/qn~xfC0$5$0$7$4$\
6(4/YZtmcxk_d20$5$0$7$4$6(4/WrjwZygftdH0$l1/ml~yWm12$j1/$X9#0(1/$u6#1$~F#1#0(2(2/lgykggyrrjWW10$U\
/h~oYvm~dogG0$U/rxZJ2$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/XwhimXyvf30$l1/isZvgxwZk\
hh70$l1/nhtoWnA0$l1/gnnzmYjXpfzomfebjsxm~kqgnuuk50$l1/exzyWfkhdctyiffhgrxm~kqgnuuk50$l1/bfkmnzk80\
$l1/WnWmvdl80$5$0$7$4$6(4/WuWmv20$l1/entjYfnsE0$U/mynkeWtvoA2$q4/$oW1#0(1/$jG#1$wg1#1#0(2(2/WuWmv\
20$U/XYlibbYi~qXba80$U/vkjze~wX70$5$0$7$4$6(4/dnWYnYgvlf10$5$0$7$4$6(4/woayZjt20$g2$3$q3$p3(3/amu\
kq_J0$5$0$7$4$6(4/nblnc70$U/ZWfdpudWu~cJ0$U/Wo_q~cif50$U/ykjlpvO0$U/exjz_ludoiyc10$U/hXY_kojR0$U/\
qubgfob30$U/jgtw~dZXvysZYoozi70$U/fXdkvdZX70$U/hxssykYbjdhcgb80$U/gtX_ui~~WqrdekzoH0$U/htjskwahbg\
uwakfjhx_E0$U/mlbotufI0$U/exvWnj_bakz10$U/flnaXjq~sWif~ojkfcdg10$U/gZwxdtsfhtlzb~~XtZhgytvaYiXlD0\
$U/vZxsvdbr30$U/hvzyYbr_djfdhZyZ42$kG/$yH#0(1/$eI#1#0(2/qabYwm12$kG/$yH#0(1/$eI#1#0(2/twmqodgYlwY\
m_uffzlrhI2$kG/$yH#0(1/$eI#1#0(2/Y_dqneXvds12$kG/$yH#0(1/$eI#1#0(2/qkpXqZwgim62$kG/$yH#0(1/$eI#1#\
0(2/uiihsyvZhU2$kG/$yH#0(1/$eI#1#0(2/nuaxuilsklpravjmlneztdXufWWz_herleZnhaXG2$kG/$yH#0(1/$eI#1#0\
(2/eemtptyo_eaxye~pZirnk_ZcvvgWqs22$kG/$yH#0(1/$eI#1#0(2/suWyyo~Zd_Wv90$5$0$7$4$6(4/anfZjbxjcsmA0\
$5$0$7$4$6(4/bXlschWj_50$5$0$7$4$6(4/cs_t~ZXwXu12$Zx1/$jl5#0(1/$fr5#1$ld5#1$ro4#1$ql5#1#0(2(2(2$l\
l5#1#0(2(3/hoktWoryvWbX20$5$0$7$4$6(4/ckdtZzegz30$5$0$7$4$6(4/cs~X10$U/kmkcomb~cY10$U/skuwjrt30$U\
/elvjjyWwpxdg20$U/za_hidm_ym50$U/flfjwWxyf20$U/Xb~nvhi_kcvfYK0$U/iXWlaboht30$U/hjbbesgsD0$U/Zp~qk\
x~kdig20$U/Zag~vosjd20$U/WclpohoYyZayzothaqbvkYjWi10$U/wa~fZaetG0$U/axjjgZXj40$U/Z_Xwtxlr10$U/rvr\
yQ0$U/ztYtZ10$U/agbsolR0$U/kYvmhY10$U/_XdkZda10$U/iyiylG0$U/ltXu_40$U/ggyk_ul20$5$0$7$4$6(4/ruWws\
wsgc30$5$0$7$4$6(4/cvYtbcdB2$~2/$qT#0(1/$X3#1#0(2/qabYwm10$5$0$7$4$6(4/bnYtZYxvwouqxfyj20$5$0$7$4\
$6(4/czymoeconmy90$5$0$7$4$6(4/Yfipazjma~lta_b10$5$0$7$4$6(4/j_ccblpYZpuhvgqdmcqnirZXY_qcaboyvqbh\
fldhhv~bXzjiYamZpg_gjnsXzpYdmdYetYfWkYsvxtiN0$5$0$7$4$6(4/psvibeqqzn_tY30$5$0$7$4$6(4/qebWzspizjm\
10$5$0$7$4$6(4/cgcezinWdQ0$5$0$7$4$6(4/YcmiYkXiW~tzlmxggesrcjpejo10$5$0$7$4$6(4/qftqjraet20$5$0$7\
$4$6(4/YWZkldYfoXoY10$U/yxri20$5$0$7$4$6(4/mldexu10$5$0$7$4$6(4/numhdli80$5$0$7$4$6(4/aone__Xjrkp\
lpobslxyglzgunyg11$~2/$X3#0$0|$tV#0#0$0^#0$~6^(3(2/rwxxdE0$5$0$7$4$6(4/fn~rtzo10$5$0$7$4$6(4/_obk\
twa30$5$0$7$4$6(4/Xd_nkvgwYdbWaxjWiy30$5$0$7$4$6(4/ewsodXnzsxovlbW~zal~k20$5$0$7$4$6(4/s_Xxbgm_fd\
psdwzZYdqtr40$5$0$7$4$6(4/hmYZwyvZ80$5$0$7$4$6(4/vbdpZsdX_A0$5$0$7$4$6(4/juxwXmequA0$5$0$7$4$6(4/\
uaacnqyXXfY10$5$0$7$4$6(4/Zxqaqn_oX~g10$5$0$7$4$6(4/pynlk_rsZzZyyimzxfil_YzwrsudvzWZaYbxzdg~gjZrZ\
ypalH0$5$0$7$4$6(4/xm_ltazWhnhWwdfYvbsWmcjiuX_lkXowtzhXxhcvxiZwygslojmuryeqXqabV0$5$0$7$4$6(4/cmz\
e~dvgsdrjyfimZc~gcalalqY~~R0$5$0$7$4$6(4/Zhrqypspjlnnyvp~uWcmtyZdQ5$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(\
2/$lh1$~4#3#2#1#0(4(1/$X3$~u2$~4#4#3#2#1(4#0#4#3(4$qZ2#4#3$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3$B$1\
$1$C#0(1^$~4#4#3#2#1(4(3$tW1$~4#4#3#2#1(4#0(2(6(3(2/qaW~ovO0$5$0$7$4$6(4/hhzugyfE1$_9/$g2$h2$B$1$\
1$C#0(1^#0(3$a2#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#\
0(1^#0(3$a2#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C\
#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$\
1$1$C#0(1^#0(3$a2#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B\
$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$gF\
$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$iF$B$1$1$C#0(1^#0(3$a2#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f\
1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$\
1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$a2#0(1(2\
(3/XqlpisdpnXrg50$5$0$7$4$6(4/rgnsuonkt10$5$0$7$4$6(4/bfXYx~fX20$5$0$7$4$6(4/aaanzdlbjh~Xtubkkkyn\
gdnnXzvrsr30$5$0$7$4$6(4/eYkq~e~tmXsj_fvYE1$_9/$g2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$~E$f1$B$1$1$C#0(1^\
#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$\
L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(\
1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$\
L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2\
(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$L#0(1(2$iF$B$1$1$C#0(1^#0(3$L#0(1\
(2(2$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2\
$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1\
(2(5(6$uH$B$1$1$C#0(1^#0(3$L#0(1(2(3/imjo~nqlo21$_9/$g2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$~E$f1$B$1$1$C\
#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^\
#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3\
$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hD$f1$B$1$1$C#0(1^\
#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#\
0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$L#0(1(2$iF$B$1$1$C#0(1^#0(3$\
L#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#\
0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$\
L#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$L#0(1(2(3/joYibwbrm80$5$0$7$4$6(4/xyX~taitZZXnf20$5$0$7$4$6(4/clv\
due90$5$0$7$4$6(4/vkjze~wX70$5$0$7$4$6(4/zekrux~Xe20$5$0$7$4$6(4/vebemsbnch~l60$5$0$7$4$6(4/xizvl\
gopfbndzhwhyn_evoXwXc80$5$0$7$4$6(4/lbx~_nj20$5$0$7$4$6(4/WXkcahdkorxfcyzfa_lnX40$5$0$7$4$6(4/zal\
pl~regnfy80$5$0$7$4$6(4/fZYhmrpY10$5$0$7$4$6(4/acljppl70$5$0$7$4$6(4/hlxjt~C3$~2/$~3#0(1/$bB#1#0(\
2/$g2#2#1$nD#2#1#0(3(3/x_okofwpctkpbxwas10$5$0$7$4$6(4/bofauezZWwidwndkXac_ukaea_nqnr40$5$0$7$4$6\
(4/XjrqpwXthyuotvyqv~wYYavo30$5$0$7$4$6(4/cZXlmdfmsulriZehywobmZrV0$5$0$7$4$6(4/eplwrwWY10$5$0$7$\
4$6(4/epZw_~zwkqXmptwM0$5$0$7$4$6(4/yojhalvlvkcV0$5$0$7$4$6(4/Zyxvghwpi_zcqjp10$5$0$7$4$6(4/eplfk\
fcqZybtvpfftezngve10$5$0$7$4$6(4/cfi~lwuvdn_~qx50$5$0$7$4$6(4/dzywxraS0$5$0$7$4$6(4/Wiortag~Wbps~\
~~jsWadfdhcxjyxlrqrdpW~enuiso~f_evYvaYH0$5$0$7$4$6(4/mpdqmkwcrjU0$5$0$7$4$6(4/qtdtumX50$5$0$7$4$6\
(4/pfnokXgf60$5$0$7$4$6(4/b_WXgodq~Welj~g_dZpa_nXusJ0$5$0$7$4$6(4/ortptoh40$5$0$7$4$6(4/~WtzjZpig\
bA0$5$0$7$4$6(4/XYqnydbdrdvgfYaYvqikm20$5$0$7$4$6(4/WinswYkjzvhizq~f_orizbaa30$5$0$7$4$6(4/YlcXga\
vYqt90$5$0$7$4$6(4/XlelubzrC0$5$0$7$4$6(4/iyWxslfmicuXrzhpevzZ50$5$0$7$4$6(4/_Wgygdh70$5$0$7$4$6(\
4/imjsn_Y_YeeW20$l1/zbhxH0$5$0$7$4$6(4/WZkjXgq_pru20$5$0$7$4$6(4/~geawy_hWdmW10$5$0$7$4$6(4/nulqb\
q~mwqkG0$5$0$7$4$6(4/vyizwYvtwfZO0$5$0$7$4$6(4/qecbiz90$5$0$7$4$6(4/dchkyxyXggzsbZguhZnorufX~aedo\
sn_ZWWinsugjmzciWhrgykmV0$5$0$7$4$6(4/Zitokowkk~dvcsgZyvm~hqahT0$5$0$7$4$6(4/g~fhwWW90$5$0$7$4$6(\
4/qljwv60$l1/zrczXm~bbftwK0$5$0$7$4$6(4/WfXblybhuqmbhB0$5$0$7$4$6(4/lpdnsWyu40$5$0$7$4$6(4/_ksbsW\
40$5$0$7$4$6(4/aid~xzubo40$5$0$7$4$6(4/mlvlhndYdyZyp30$5$0$7$4$6(4/drgplYyraajWmhYdzWlslblodqnift\
Ys70$5$0$7$4$6(4/vyhmuydxiyelthohpwkYxqwZy90$5$0$7$4$6(4/~abXtxuwoobrzkdnYiazXkqoywfXachsF0$5$0$7\
$4$6(4/WXghnqXvyxkqalX10$5$0$7$4$6(4/wwgidjdoqbaZbnj_fl20$5$0$7$4$6(4/bzaWtvjxd__lX10$5$0$7$4$6(4\
/d~sdisdmy~myXXsiut40$5$0$7$4$6(4/hzXaipvuxP0$5$0$7$4$6(4/zeogwYYelXryX_ekqjbipaqcgF0$5$0$7$4$6(4\
/j_ypvfYzczwZl10$5$0$7$4$6(4/cs~avxWritqhYuina10$5$0$7$4$6(4/gfbnnjasov_f40$5$0$7$4$6(4/WnlfXxheW\
urbvZ80$5$0$7$4$6(4/zerzZ_jXegackuWdicmwtX30$5$0$7$4$6(4/_yZhbXcmicrXm_60$5$0$7$4$6(4/aXhjrhbhZbf\
yjzoI0$5$0$7$4$6(4/ZWZuZYebakYnlqWm10$5$0$7$4$6(4/qpXdzYzX20$5$0$7$4$6(4/dcfzmqfsqYjoptphd30$5$0$\
7$4$6(4/ear~zoW50$5$0$7$4$6(4/Z_oaomkjymhdt80$5$0$7$4$6(4/jj~cqexW80$5$0$7$4$6(4/swsshjtpkbrczaYl\
YogqkWubYG0$5$0$7$4$6(4/imepp_pjfr_~yhcng_o10$5$0$7$4$6(4/fkhhgaYu10$5$0$7$4$6(4/ggiWftC0$5$0$7$4\
$6(4/mrlvugdckkfmlma_sxufzqcYYYmeth~zbsznmeuempYofq~gelebZfYV0$5$0$7$4$6(4/wckZmxtczobrcYt~Ykpdws\
_qincwun~_lotc80$5$0$7$4$6(4/Zzqammez_ZmpyitQ0$5$0$7$4$6(4/njhyrtsaF0$5$0$7$4$6(4/cd~ZchYja_wmnbg\
jzcx30$5$0$7$4$6(4/epdrroddW30$U/hfzeshaf10$l1/Y_dqneXvds12$~2/$~3#0(1/$X3#1$c3#1#0(2(2/qaW~ovO0$\
5$0$7$4$6(4/jgnZWavzbb60$5$0$7$4$6(4/zgshcnbylfriYgx30$5$0$7$4$6(4/_sZuoYrpnzirx~hwr~Ycwj~gia_Zhp\
hC0$5$0$7$4$6(4/iXiitytnghdp10$5$0$7$4$6(4/iXmi_zyrtehgngw~12$q4/$gM#0(1/$jG#1#0(2/XkovWgtqvu22$q\
4/$gM#0(1/$jG#1#0(2/tc~fZmZxbhaiD2$q4/$gM#0(1/$jG#1#0(2/x_tWom30$U/_jhkljiZ10$l1/Zimewqbp10$l1/ag\
iyoyw70$X3$yO$2$dB(2$XE$2$2$xD$XC(4(2/fqvvooyf_kS0$X3$yO$2$dB(2$XE$2$2$xD$XC(4(2/herydqiYnjvXac70\
$X3$yO$2$dB(2$XE$2$2$xD$XC(4(2/geXaYnw_jjluxJ0$X3$yO$2$dB(2$XE$2$2$xD$XC(4(2/rgmptqbp10$X3$yO$2$d\
B(2$XE$2$2$xD$XC(4(2/qmdsqogplydqridiZWjvuy10$X3$yO$2$dB(2$XE$2$2$xD$XC(4(2/rclgYql70$l1/ewmpZinq\
nf80$X3$yO$2$dB(2$XE$2$2$xD$XC(4(2/Xaqontzmc20$X3$yO$2$_1$2$lH(2(2$XE$2$2$xD$XC(4(2/qebWzspizjm10\
$X3$yO$2$_1$2$lH(2(2$XE$2$2$xD$XC(4(2/leXyXpvyqasl~B0$X3$yO$2$dB(2$XE$2$2$xD$XC(4(2/xwbninbxrU0$X\
3$yO$2$_1$2$lH(2(2$XE$2$2$xD$XC(4(2/ia_rnbas~g80$X3$yO$2$_1$2$lH(2(2$XE$2$2$xD$XC(4(2/buWyrglglcw\
lixlmlI0$l1/orrko_psbuh30$X3$yO$2$dB(2$XE$2$2$xD$XC(4(2/qqYxtwvn_xpbmctzmsi10$X3$yO$2$dB(2$XE$2$2\
$xD$XC(4(2/XyrzljvzfeeeeXgyqzomojpgYgH0$X3$yO$2$dB(2$XE$2$2$xD$XC(4(2/YkygYdaxmZcXaN0$X3$yO$2$dB(\
2$XE$2$2$xD$XC(4(2/Wafclg_vcza30$l1/gs~woc~sbzXXYgYwzvhZYnkI0$l1/hmp__kunoewgoP0$l1/jpX__50$U/vub\
whWotcB0$l1/ykjlpvO2$q4/$gM#0(1/$jG#1#0(2/bktpeoaoI2$q4/$gM#0(1/$jG#1#0(2/kkeXruiyhzbzcoB0$5$0$7$\
4$6(4/yesqdsy90$U/qwfxjYf30$U/Wyhiey~_fng30$U/jmZpm~ns40$l1/gabhZxZ__10$U/flhnkpsfkyqecjx_npWyZuW\
fuZO0$l1/qcmxiptof10$5$0$7$4$6(4/otvT0$5$0$7$4$6(4/wuxkffWhrasl~B0$U/_W~zcosvcsY10$U/xljxdshrdccl\
prnmpwyWZztxgi80$U/weiiuhofxylwlXnXngibXgYfxuuxqcejYugfXkYfeb10$5$h1$c5$q5$r5(4/hqfdjmgcexrfrnslE\
0$5$h1$c5$q5$r5(4/bcwwnakhy20$5$h1$c5$q5$r5(4/icbYnh~YlXwyzs~aej10$l1/ssWrYbyegE0$l1/egrjxbdeuaby\
nsWeXinX_10$l1/iwxelj60$l1/ZumwmyxgvhYiX20$l1/igcivanZtk70$l1/qYeYwretnubk~E0$U/~m~jmlszycZr_mjdv\
~iitYkynzioihvkwXm_10$U/bexphz_ejzzrZsWrztzsxYecra~nq~oWnjzfnqdc10$U/nlrwrw~y~Zj~ymrvcwmXcdku40$U\
/twyhcggwnprxtj_S0$U/nf~mscXG0$U/iqlq_y_J0$l1/dehbfk~vaelvA0$l1/nqwmkaF0$l1/ZapfmrZlwvazwg10$l1/Y\
cf_hddZknqfYC0$l1/goehrlsqzqXrjkg_eB0$l1/bmYlvxhbyne~lN0$l1/fihqq~lsmoew10$l1/lY~ikspqiW50$l1/rgm\
ptqbp10$l1/sentZox30$U/auxzsntWyb10$U/ulthehWqruky_smoZ40$U/m_ov~jht80$U/XzgnYriWjnYd~d~fzmqag10$\
U/WWuXthWavXa~_opuijftcjntcbmanmztykjoegZuytheXehlrsWythcZ_10$U/wumnpsrl_tgi_X_~cdqY_wztgWbdhzbeX\
enkktqyvZyuY_o10$U/YXqgbonobctnWekoabs~Zhqz~d~kmxfgrqjYdsonZkpuYuitwjzhq~wqkwfmmj_coieox_elsogyhh\
ti_brhdlxxhbqstZ~YwqrdhpetbjrltjcXsprypZqkXXqojwwryzZXvwq60$U/vjpmXztzofmh20$U/zommxskugrO0$U/vnh\
dmpikXYbvtwouwjbid40$l1/msro~YidYqmqZnkmkWXa60$l1/gcwkntjqnWXfWY10$l1/yyo_WtgYhfrzJ0$l1/kqwdhaerg\
xrqknirfZ20$l1/kaqieWetdxfWK0$l1/jmej_xusubtB0$5$h1$c5$q5$r5(4/qabYwm10$5$h1$c5$q5$r5(4/enljnXmiq\
hpnI0$U/aagxz~Z_fb~y12$ZC/$mK#0(1/$xF#1#0(2/lgyycZZohdhxut~12$ZC/$mK#0(1/$xF#1#0(2/kkjiblokvhwWpv\
nv82$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/dywcaXosaZqcw_lhnlZ_D0$5$0$7$4$6(4/WwhZfx\
ZmrlYpkeWqtcvvxhO0$5$0$7$4$6(4/iqlq_y_J0$5$0$7$4$6(4/o_zx_jlE0$5$0$7$4$6(4/wYwkbfn~huzWqb10$5$0$7\
$4$6(4/dgXspcm20$5$0$7$4$6(4/iWkxyeg_txtjj_vcplweigdxqdm10$5$0$7$4$6(4/wtjr10$5$0$7$4$6(4/cs~gXWj\
vkrWgkxuggrmapb10$l1/qldosXyc~XrkC0$l1/nrZqs~dvonuadX10$l1/njnhpXyc~XrkC0$l1/orhfgmkrdpwYdX10$l1/\
nntlqejarzkXYpu20$l1/ll~ZrslbrzkXYpu20$l1/oZdlbih40$5$0$7$4$6(4/fn~vurxoreuX20$g2$3$q3$p3(3/fYl~h\
40$g2$3$q3$p3(3/xWfkWXtpiXWwxbZvoXS0$g2$3$q3$p3(3/WcfjaxugbZs~xcmsnjxrvklb30$5$0$7$4$6(4/phvbczua\
oT0$5$0$7$4$6(4/Xwhnnw90$5$0$7$4$6(4/msWeblpzircvwYzodyacvy50$5$0$7$4$6(4/xugzzoen~aWdlhwkzbs70$5\
$0$7$4$6(4/qubgfob30$5$0$7$4$6(4/dd~nbxtznx30$5$0$7$4$6(4/zgx~izpXorX10$5$0$7$4$6(4/lkesddhk50$5$\
0$7$4$6(4/_msoWf40$5$0$7$4$6(4/zulotzJ0$5$0$7$4$6(4/nixeim30$l1/mpbfehcyZWiyWmo_mYsYitXXxvWjP0$l1\
/klbzfXckhtvYeczz~yz~j__otegcmYjcpjxszowwnludZr~pYrthB0$U/_c~Yvgq10$5$0$7$4$6(4/qbnrzmA0$5$0$7$4$\
6(4/orxferwzf10$5$0$7$4$6(4/oefhhiyaaslli_pbvf10$5$0$7$4$6(4/_zc_kppz70$5$0$7$4$6(4/wwmlgtuWthdbq\
hsrzomim_afmmp_gjsfs_gy40$5$0$7$4$6(4/iwrqokkXaihdywXz60$5$0$7$4$6(4/ztsabsweaL0$5$0$7$4$6(4/pddi\
kvWWgeYaw_huY20$5$0$7$4$6(4/rvtdss40$5$0$7$4$6(4/aiccwhyja_szlwm_muitjarX10$5$0$7$4$6(4/mjfmWzrvr\
v40$5$0$7$4$6(4/pfjxfij20$5$0$7$4$6(4/mlhjz~ZfobaccfmsZB0$5$0$7$4$6(4/lffppywkmcbftakmW10$5$0$7$4\
$6(4/fnlbwbsZtA0$5$0$7$4$6(4/rvzl10$5$0$7$4$6(4/kftWgW10$5$0$7$4$6(4/xustez40$5$0$7$4$6(4/pYw_iH0\
$5$0$7$4$6(4/jaqiiuelU0$5$0$7$4$6(4/XurpzXbXmi40$5$0$7$4$6(4/rW_nczocl10$l1/qlduYqsuWjghetlmoncfk\
wggogdshrisYid12$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/WyxgwmjlXsaZjjxdnXyxe22$j1/$x\
G#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/gitzYdsbrypyrsgoxWef42$j1/$xG#0(1/$YF#1$tC#1$tG#1$z\
G#1#0(2(2(2$yG#1#0(2(3/acfyjopfwieadwcyoagxrahcWpicku42$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$y\
G#1#0(2(3/ZqkmwfZifpXvYWXidpakpjzlYyzpknm82$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/yi\
tzyWXjv52$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/XokbWeaaqdttiU1$j1/$u6$dc3$ZW4#0$1(2\
$h1$qE(3$i~2$h1$py1$ZW4#0$1(2$1$u2$1$sC(2(3$sN$jZ3$ZW4#0$1(2$1$e8(3(4(2/Wgs~vjzblsp_jzqlydqvblWgd\
vait10$U/kyncyWXcj80$U/iZilYs~E0$U/raljpyymYzsobZn~l_cqedfgpWZ20$U/hXpfqqyfugqwYlbccyfWeXneqqrngo\
u~iy10$U/fXhYWrmewwpeopwiiWgop_p~gkfoxddga60$U/Ygyqfrtyldzuyznrhxgb_qkunwolmcuf~10$l1/WXwwuyzq82$\
ZC/$mK#0(1/$xF#1#0(2/pijysmjwqeyafkziiwyaZluf82$ZC/$mK#0(1/$xF#1#0(2/kbnygvge_A2$ZC/$mK#0(1/$xF#1\
#0(2/ofrkmclZmzyocij~shmuWpeG0$5$0$7$4$6(4/epZkWtaWorfexa10$5$0$7$4$6(4/gnZ_cbX~qhZ70$5$0$7$4$6(4\
/glxj~ducJ0$5$0$7$4$6(4/cxZdou~bdYWyif~sivcD0$5$0$7$4$6(4/eptzloWzrnisWYhpih40$5$0$7$4$6(4/foaqdk\
sf90$5$0$7$4$6(4/hfknWnpzk60$U/iaqzD0$5$0$7$4$6(4/erzeYszpcdC0$5$0$7$4$6(4/ldxnbgsrydXhtfm16$~2/$\
~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$s3#4(1/$X3$kM#5#4#3#2#1#0(6$mH#5#\
4#3#2#1#0(6(2/dqjagwstnn16$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$s3\
#4(1/$X3$kM#5#4#3#2#1#0(6$mH#5#4#3#2#1#0(6(2/j_mxy~B6$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(\
2(2(2/$_9/$ZP#3#2#1#0(4/$s3#4(1/$X3$kM#5#4#3#2#1#0(6$mH#5#4#3#2#1#0(6(2/nnzYknWhwsWffs16$~2/$~3#0\
(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$s3#4(1/$X3$kM#5#4#3#2#1#0(6$mH#5#4#3#\
2#1#0(6(2/nnv~nixkoyj16$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$s3#4(\
1/$X3$kM#5#4#3#2#1#0(6$mH#5#4#3#2#1#0(6(2/Wcgso~80$5$0$7$4$6(4/afedluWrqjo_zel_zoxWmujsocmnsbeifb\
xZntWijk~r~kZgbsbspiqww10$5$0$7$4$6(4/azismzbphyqqtXS0$5$0$7$4$6(4/gltzYhftZoWqx60$g2$3$q3$p3(3/q\
abYwm10$5$0$7$4$6(4/wttZ80$U/adXhYgxnbjmaqktXidcg72$~2/$~3#0(1/$X3$c2#1#0(2$_7#1#0(2(2/opnbgB0$5$\
0$7$4$6(4/rr~bsralpzql_xydfZvlgZzsWnionhZdw30$5$0$7$4$6(4/tphyYxhdshsnhrvuZwrkzabXzyYdYiwydteij10\
$5$0$7$4$6(4/ypvwxxtkvfmnaldsvtqq~noYydXh_Zdtyr10$5$0$7$4$6(4/qjzaYzy_ayXkxqlrvjqfa40$5$0$7$4$6(4\
/qnl~~ZbbxWncwwJ0$5$0$7$4$6(4/njncWjbiXiqdw_XspisD2$~2/$~3#0(1/$X3#1$c3#1#0(2(2/jitb~acerV2$~2/$q\
T#0(1/$X3#1#0(2/vyinjybyqlw82$~2/$qT#0(1/$X3#1#0(2/qaW~ovO2$~2/$qT#0(1/$X3#1#0(2/tYaWzvkyroZ12$YP\
/$~2/$X3#0$i4#2(1|$tV#0#0$i4#2(1^#0$c3$i4#2(1$tH#2(1(2^(3(2/rgmptqbp12$YP/$~2/$X3#0$i4#2(1|$tV#0#\
0$i4#2(1^#0$c3$i4#2(1$tH#2(1(2^(3(2/sentZox30$5$0$7$4$6(4/huvXbjuof~glahomX40$5$0$7$4$6(4/Yrweewx\
Yhpionrunxxakjipfdjnhx~ab~onf70$5$0$7$4$6(4/fiitt_b40$5$0$7$4$6(4/vyniwXrkpssaXamjzfvrWqjs60$5$0$\
7$4$6(4/XuWYYgmrjyvn20$5$0$7$4$6(4/eiihtucilyiWYsmma~baihexlWfankZeeeq~_bdXr_ZqfrYXvwatJ0$5$0$7$4\
$6(4/ngyp_lha~~z~istYm_zxwghqodXtZF0$5$0$7$4$6(4/wubsizhzWbzklits~kufgyuvqqnXZzamW20$5$0$7$4$6(4/\
XYfufvsmg_axfzxD0$5$0$7$4$6(4/zwwukYZ10$5$0$7$4$6(4/ernqpC0$5$0$7$4$6(4/fpjibeZawe24$~2/$~3#0(1/$\
_9/$ge5#2#1(2/$X3$WnB#3#2#1#0$Xm2#3#2#0(3$hd6$_A#3$y7#3$x7#3$c3#3#2(2(2(2(2$W4$_A#3$y7#3$x7#3$c3#\
3#2(2(2(2(2$gt5#3$y7#3$x7#3$c3#3#2(2(2(2(2(2$Xm2#3#2#0(3(3$m1$1%1$q8%1(1(3(7$gn1$tB#3#3$t5#4$_A#4\
$y7#4$x7#4$c3#4#3(2(2(2(2$e9$_A#4$y7#4$x7#4$c3#4#3(2(2(2(2#4$ZI#4$y7#4$x7#4$c3#4#3(2(2(2(2(3$Xm2#\
4#3#1(3#0(5^(2$Za1#3$c3#3#2(2$Xm2#3#2#0(3(3$XnB#3#2#1#0$Xm2#3#2#0(3$hd6$_A#3$y7#3$x7#3$c3#3#2(2(2\
(2(2$W4$_A#3$y7#3$x7#3$c3#3#2(2(2(2(2$gt5#3$y7#3$x7#3$c3#3#2(2(2(2(2(2$Xm2#3#2#0(3(3$m1$1%1$q8%1(\
1(3(7(3(2/wusianf_er10$5$0$7$4$6(4/ltXu_40$5$0$7$4$6(4/en~ji~pyynK0$5$0$7$4$6(4/czyptawt_v10$5$0$\
7$4$6(4/fnxrnfs~rpdZka20$5$0$7$4$6(4/fnlr~~dvXpy90$5$0$7$4$6(4/gntjcukqhG0$5$0$7$4$6(4/zchb~hcYV0\
$5$0$7$4$6(4/hlxnpXdYnecwlnqtWiwhjqckps10$5$0$7$4$6(4/hn~zcYmquhmXoY60$5$0$7$4$6(4/hydWkttx~C0$5$\
0$7$4$6(4/enhrwdo50$5$0$7$4$6(4/lhpl~~k20$5$0$7$4$6(4/gnhjdclyzvmtagXyqpaytxizmxZshY~vuxqhdrzkqYs\
ukwivhaf10$5$0$7$4$6(4/gllXsutvjf~k_Ywjnkvd_y~aquac~coixcwrL0$5$0$7$4$6(4/pZpwv~pqkllb_~qYn~yvZb9\
0$5$0$7$4$6(4/zgXbqb~WYceqvgnkcX~pofc~zWf80$5$0$7$4$6(4/mljymWWblxayxvpZ_eM0$g2$3$q3$p3(3/klrvnxy\
jy20$5$0$7$4$6(4/knXvYmdZy_btyZz_tR0$5$0$7$4$6(4/lnpWiZzfX_weitou_tsdlh~sG0$5$0$7$4$6(4/lnrmzYiZk\
sxisivZflzeaekdwknnvB0$l1/gZgrlX_fnwrvnghWfZ~ikzYfkyk50$l1/iZWl~ajWthtoX_WWdtX20$5$0$7$4$6(4/lqa~\
os_40$5$0$7$4$6(4/hzjlwqcxiB0$5$0$7$4$6(4/gfxopWpwypmmwa40$U/fpvWphZevmzWcWS0$5$0$7$4$6(4/~uYXtG0\
$5$0$7$4$6(4/fnpraylbpt10$5$0$7$4$6(4/fcb~ixiqt50$5$0$7$4$6(4/cnpcyqgdj10$5$0$7$4$6(4/ddodsv~_nYy\
Ygorge~~t~hog80$5$0$7$4$6(4/WaassXbpkar20$5$0$7$4$6(4/p_Ymrclsfirz10$5$0$7$4$6(4/Xbqhwmegcjvlmyh3\
4$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$X3$uZ1#3#2#0(3$c3$uZ1#3#2#0(3$he1#3#2#1#0(4(2(2/lymd_XrkhbmZxoz\
10$5$0$7$4$6(4/imjzYuzpqk10$5$0$7$4$6(4/wyyuybzsj14$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$X3$uZ1#3#2#0(\
3$c3$uZ1#3#2#0(3$he1#3#2#1#0(4(2(2/haatosabbncsj14$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$X3$uZ1#3#2#0(3\
$c3$uZ1#3#2#0(3$he1#3#2#1#0(4(2(2/qX94$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$X3$uZ1#3#2#0(3$c3$uZ1#3#2#\
0(3$he1#3#2#1#0(4(2(2/lcWwxxojyL0$5$0$7$4$6(4/dhkZZo10$5$0$7$4$6(4/ZZtmcxk_d20$U/h_mlwvi40$5$0$7$\
4$6(4/yqfutXreffgb_pab10$5$0$7$4$6(4/cuh_ztbfi30$5$0$7$4$6(4/qkpx__~khpYchjt70$5$0$7$4$6(4/knxfnx\
qnYwav~ubojzbha10$5$0$7$4$6(4/dnzdhWnH0$5$0$7$4$6(4/ouhtddxYXuwaZllWbhxaofazC0$5$0$7$4$6(4/abiiea\
yxhbwkYduM0$5$0$7$4$6(4/upbX_soxbnygrzhnaXwsalnqYzuzdiyurcpWcn70$5$0$7$4$6(4/ngtkobbWtpfh10$5$0$7\
$4$6(4/qrl~o10$5$0$7$4$6(4/tvxN0$5$0$7$4$6(4/cynYgaqwiqn30$5$0$7$4$6(4/bZqefth_rJ0$5$0$7$4$6(4/mr\
bjhk10$l1/rwxzqkzss_u20$X3$0$0|$tV$0$0$0^$0$~6^(3(2/qX90$5$0$7$4$6(4/knXftqtmmtcYjmrsmXukK0$5$0$7\
$4$6(4/mnxavdan_dWxkr_vk_ckkX30$5$0$7$4$6(4/fh_iw_yflliffvestZZB0$5$0$7$4$6(4/rkXYwauXtyuiwboWika\
WXrc~yij_eW10$5$0$7$4$6(4/dwsfwmntXZjiX80$5$0$7$4$6(4/iozthf_vawneoettframD0$5$0$7$4$6(4/wY~bglhn\
c_30$5$0$7$4$6(4/gbZensmi10$5$0$7$4$6(4/hjbfXsyZY~pmvkbxnqmW~_sZfanYxenwfhruekhudryqvaZfhqyibqmZy\
ivzwWzyqWo_kl~xnpsXruazlxscnC0$U/aoZwlsXyZG0$U/qqghhnojw90$U/zovxdXvxtkefmw_wcaqcWzucQ0$U/Wvpfqjj\
Yjorf_WjszWygeav_uE0$5$h1$c5$q5$r5(4/Xofvjtbgpwofhdjqffynyialylsupls_lpi60$U/kxbfX80$5$h1$c5$q5$r\
5(4/awanopWgsphhnlglWiWdjezuuhnd~bpwtbnsWZvsbupeshWrsaZWZddWZsyva~uXZE0$5$h1$c5$q5$r5(4/WoZXssM0$\
U/jmuabWI0$U/uXdwcq10$U/zwjYugtO0$5$0$7$4$6(4/knnhkrigyipe_Ymbggc_~dpYbhsl~ovxuYYWwaodZdolqaeojmc\
X60$U/iZWpcbqiYyuhnYsuhdxtkcevpcl20$5$0$7$4$6(4/jlbZhYcu_merzpqYj~fbpey~30$5$0$7$4$6(4/_wsfYddhxZ\
j~tadlbxo10$5$0$7$4$6(4/wmkewoyrjnrehygc10$5$0$7$4$6(4/kkYcdsYqdxcwe12$kG/$kl5#0(1/$gr5#1$md5#1$s\
o4#1$rl5#1#0(2(2(2$ml5#1#0(2(3/fqqtlgYhnW30$U/fXw~wvxifkZm50$U/fpbgiytxumW10$U/zZtjmXh22$j1/$xG#0\
(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/oYvpqwmxc70$5$h1$c5$q5$r5(4/yX90$5$0$7$4$6(4/WgndapXey\
q10$5$0$7$4$6(4/ewxykWrjZg30$5$0$7$4$6(4/bleyrroih20$5$0$7$4$6(4/cbaoZuqdE0$5$0$7$4$6(4/brohYquih\
20$5$0$7$4$6(4/XztjlXqmm40$5$0$7$4$6(4/pexXrirZWhknifZWhejF0$5$0$7$4$6(4/WlmijnrA0$U/iXihkcQ0$U/o\
jZja30$5$0$7$4$6(4/k_sqfYbnzlnpWxXpsn_I0$U/~eqtWYrYkicweafykmizYWdoN0$5$0$7$4$6(4/rWZpplhppga10$5\
$0$7$4$6(4/Ywbhck~xlzbe10$5$0$7$4$6(4/byb_hYuY40$5$0$7$4$6(4/cnsoybQ1$q4/$jG$sc1$YN#0$1(2$h1$qE(3\
$ji1$h1$yg1$YN#0$1(2$1$u2$1$sC(2(3$sN$zg1$YN#0$1(2$1$e8(3(4(2/gsailaWdWbz~emtyy11$q4/$jG$sc1$YN#0\
$1(2$h1$qE(3$ji1$h1$yg1$YN#0$1(2$1$u2$1$sC(2(3$sN$zg1$YN#0$1(2$1$e8(3(4(2/duxXzr~xagS1$q4/$jG$sc1\
$YN#0$1(2$h1$qE(3$ji1$h1$yg1$YN#0$1(2$1$u2$1$sC(2(3$sN$zg1$YN#0$1(2$1$e8(3(4(2/oqwdhp40$5$0$7$4$6\
(4/YwhrXhZWllsul_emhc20$5$0$7$4$6(4/XdubXurveF0$g2$3$q3$p3(3/ieWo_XqcqM0$g2$3$q3$p3(3/rgmptqbp10$\
g2$3$q3$p3(3/sentZox30$g2$3$q3$p3(3/xq~X10$g2$3$q3$p3(3/qX90$g2$3$q3$p3(3/pbbpJ0$5$0$7$4$6(4/qY~u\
yqthfvk~lfxXWj10$5$0$7$4$6(4/endoirk~acT0$5$0$7$4$6(4/Zzf~bjiasg30$5$0$7$4$6(4/hlhfYsYiipZ10$5$0$\
7$4$6(4/WyXZjznkbqo~x90$5$0$7$4$6(4/drlrowtbi40$5$0$7$4$6(4/dniltiymlkqxkk10$5$0$7$4$6(4/flxbpben\
lyjoA0$5$0$7$4$6(4/mm_toyivyrlfo20$5$0$7$4$6(4/mslyz_aXglmcegv_fevZrxXa10$5$0$7$4$6(4/YdfYuy_tdfX\
arfxp~dormsbe~Z50$5$0$7$4$6(4/tcbdrsgYxrudbsjyq~hjN0$5$0$7$4$6(4/fydkghpzb20$5$0$7$4$6(4/Zniywomt\
yXxI0$5$0$7$4$6(4/XhyXqqbZi10$g2$3$q3$p3(3/sqv_svuYnvdtqXnkZvjnoWZ~oic~Xl10$5$0$7$4$6(4/p_YmjG0$5\
$0$7$4$6(4/eapirdXkgpbuS0$U/njZja30$U/hXwiifZ12$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(\
3/juxmpm30$l1/WXqjrugcmzD0$l1/oe~ybgfpgedz40$l1/njhyrtsaF0$U/wawzly50$l1/venxhxH0$l1/hwxizs70$l1/\
YzmXha~_iD0$l1/~smXppfe20$l1/_i_Xbsqqr~I0$l1/kdbrtoh40$U/jcxZYce40$U/tgitlvq60$U/kaaXkXXcj80$U/eZ\
daYakql12$j1/$i8#0(1/$u6#1#0(2/os_dnxxiyfZvswisZzxZoJ2$kG/$yH#0(1/$eI#1#0(2/joomvdhwobfjxcyliqh22\
$kG/$yH#0(1/$eI#1#0(2/hmksYsgysWdcjwW12$kG/$yH#0(1/$eI#1#0(2/pgclZttxA2$kG/$yH#0(1/$eI#1#0(2/agyX\
df23$kG/$tm1/$zt1#0(1/$jr5#2#2|$hj5#2#2#2^#2#1^(3(2/qabYwm10$5$0$7$4$6(4/zwdxgD0$5$0$7$4$6(4/vWaw\
Yfcoh80$5$0$7$4$6(4/WqqXbWI0$5$0$7$4$6(4/delX~dYij~g82$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG\
#1#0(2(3/vsrywYjphvdnd~r~jaZoYbekbsdg32$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/Wyiwep\
ayg~bZ92$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/xiXb~htZzY42$j1/$xG#0(1/$YF#1$tC#1$tG\
#1$zG#1#0(2(2(2$yG#1#0(2(3/esq~rraJ2$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/tktshnpkr\
Xae_mh_abccih12$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/oskf~a_~zbo62$j1/$xG#0(1/$YF#1\
$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/behXX_hjhort80$U/juxmpm30$U/p_hwW~kkr90$U/giiptXbtR0$U/vm_l_xZ\
iqxeyhciconxtaWljh20$U/luhYbWI0$U/qsakjZetG0$U/fjjlhyowY60$U/nqzxdvgrdgd10$U/sentZox30$U/~ivYX_qb\
WqgloP0$U/gecpzinWkzc30$U/gYpkZsvhvneYYWtatvgmsubdshoqtXevp~lfnYogxpqriclYp60$5$0$7$4$6(4/z_dXbYe\
wiwtYivmnzR0$5$0$7$4$6(4/lyspbsqozcWx_70$5$0$7$4$6(4/csldttpfvxtYivmnzR0$5$0$7$4$6(4/decxaYcpzcWx\
_74$~2/$qT#0(1/$1/$1/$X3$Yq1$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#1#0(6#3#2(3$wf1$a1$1$1$1$_C$1$1$m\
D$1$kD$1$hA(2(2(3#1#0(6#3#2(3(2/kqlcrWbhc13$~2/$qT#0(1/$1/$X3$Yq1#0#2#1(3$wf1#0#2#1(3(2/jyiYL2$~2\
/$qT#0(1/$X3#1#0(2/bwmpgkgiz20$5$0$7$4$6(4/vYlXmmqcj~baE0$5$0$7$4$6(4/XkjmdWtrYbzclbpmogxbpdvhhkZ\
cptdogZfv40$5$0$7$4$6(4/aWvqiuhzfXttdvbbmbo~30$5$0$7$4$6(4/llbZYojwh_x70$5$0$7$4$6(4/qjtwp_wZyeny\
d12$~2/$~3#0(1/$X3$bJ$c2#2#1(2|$tV$bJ$bJ$c2#2#1(2^$bJ$_7#2#1(2^(3(2/rgdhZmwU0$5$0$7$4$6(4/terfljx\
WweWbozD0$5$0$7$4$6(4/xojbzmmpnWpnxwjttycqaghrlomstapodcWkxm~vusgzyZbWfWnmjXtrx~gbolgaYcibuWcwYzv\
~WWeuracvqg~jy~k50$5$0$7$4$6(4/fis~jkYp_upaqqqgrplvsjtsv40$5$0$7$4$6(4/t_jcnzjxdcobulwavW_ZibhWrc\
qvoXonh~lX_olmicdba~fXnrWkWl~XmpimznjZlkfYZ~a80$5$0$7$4$6(4/pWakqndq~gbj_~lsuhYzfgdblrkrZseZpojWz\
Zxeqpj_ybspin~ZfYhv30$5$0$7$4$6(4/YXnnWYpyXkxid~bu_XputqcrabxZmjjpkawmpfvZgcWvxyg_hjtbh10$5$0$7$4\
$6(4/tc~fZmZxbhaiD2$1/$tJ$C#0(1(1/$g2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2$pX1#1#0(2(3/pq_uXtk~akzfYdm\
12$1/$tJ$C#0(1(1/$g2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2$pX1#1#0(2(3/WculrgnkkseZqO2$1/$tJ$C#0(1(1/$g\
2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2$pX1#1#0(2(3/qefbdnenxyrfk~crlxzsg~~60$5$0$7$4$6(4/uhrcajhcddh20\
$5$0$7$4$6(4/ZmZ_mZ~40$5$0$7$4$6(4/roaWutpl~WyvWrxXWqbYdZqinmw10$5$0$7$4$6(4/ypjXhYprxe10$5$0$7$4\
$6(4/XjnpzhpXppva10$5$0$7$4$6(4/Xjnyeckmb32$1/$tJ$C#0(1(1/$g2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2$pX1\
#1#0(2(3/xotxsXkprulyXokb_yxZjo10$5$0$7$4$6(4/kptdshZbmwa92$1/$tJ$C#0(1(1/$g2$f1#1#0(2$Z3$z2#1#0(\
2$_2#1#0(2(2$pX1#1#0(2(3/nrX~fpnfvdm42$1/$tJ$C#0(1(1/$g2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2$pX1#1#0(\
2(3/prbff~ijjkwg60$5$0$7$4$6(4/gl~nZmx~xX80$5$0$7$4$6(4/qydqtctcWghmraad_gc21$YP/$X3$i4#0(1$c3$i4\
#0(1$tH#0(1(2(2/xq~X10$5$0$7$4$6(4/mwnjpvokZhqonwrnudiehF0$5$0$7$4$6(4/tYglrokvljzqd42$1/$tJ$C#0(\
1(1/$g2$h2#1#0(2$~E$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2$wA$f1#1#0(2$a3$f1#1#0(2$s2$f1#1#0(2$Z3$z2#1#0\
(2$_2#1#0(2(2(2(2$g3$u4$w4#1#0(2(5$hD$f1#1#0(2$s2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2(2$g3$u4$w4#1#0(\
2(5$gF$f1#1#0(2$iF#1#0(2(2$zC$f1#1#0(2$a3$f1#1#0(2$s2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2(2(2$g3$u4$w\
4#1#0(2(5(6$uH#1#0(2(3/jsloxvfl20$5$0$7$4$6(4/exzejhY24$_9/$~2/$~3#0(1/$We3#2(1/$X3$hz3#3#2#1#0(4\
$zq2$2$ov1#3#0(2$c2#2#1(2$lH$mf2#3#0(2$XV$ov1#3#0(2$nJ$ov1#3#0(2$mf2#3#0(2(2(2$c8$c2#2#1(2$_7#2#1\
(2(2$XV$c2#2#1(2$nJ$c2#2#1(2$_7#2#1(2(2(2(8(2/tegpdcqlo22$~2/$qT#0(1/$X3#1#0(2/eitck~ats_u25$_9/$\
~2/$~3#0(1/$bB#1#0(2/$tz1#3#2#1#0(4/$X3$~M#4#3#2#1#0(5$mj1#4#3#2#1#0(5(2/nixeim30$5$0$7$4$6(4/Y_s\
egunWixeiovgsWewxed_30$5$0$7$4$6(4/lcWdmjkyqffa_oojZjmpflxcW20$5$0$7$4$6(4/xsglvkxsxorfpvh40$5$0$\
7$4$6(4/Z_ocwnab_gjgzyY50$5$0$7$4$6(4/ZvyYWcw20$5$0$7$4$6(4/XppwlYw20$5$0$7$4$6(4/cjeu~aYYcwf_nzz\
wbiG0$5$0$7$4$6(4/_wmubXnZkbpwcl80$5$0$7$4$6(4/XvpllZek_ihs~dWdr10$5$0$7$4$6(4/gxfYvjR0$5$0$7$4$6\
(4/WvYpkqaZXvghdf~gsYuagxmaytiZqsiazw20$5$0$7$4$6(4/~ZeyzB0$g2$3$q3$p3(3/lsgtsgdj50$g2$3$q3$p3(3/\
rkjvnpcsstpniqawbspF0$g2$3$q3$p3(3/mu~arYbccnpXzfntpWndWnzrcz~mehYgaserdewgkrh50$5$0$7$4$6(4/gpZx\
qopZdT0$g2$3$q3$p3(3/fexrzkkmule10$5$0$7$4$6(4/diywezqeZslA0$5$0$7$4$6(4/mqlkmYwXguXaaXak_lY~yiti\
qghegxlbtYz10$5$0$7$4$6(4/Zexny_rldYxhlXeYwhz~iyl30$5$0$7$4$6(4/qoat_ocWZtd90$5$0$7$4$6(4/wrfll20\
$5$0$7$4$6(4/mjpXnoh40$l1/fnXkYeaJ0$5$0$7$4$6(4/cZhepWonlqXvddg10$5$0$7$4$6(4/sgXxlksbe60$5$0$7$4\
$6(4/etXoluYI0$5$0$7$4$6(4/aexcnf~krD0$5$0$7$4$6(4/aqfZtkd~glyclXC7$~2/$~3#0(1/$bB#1#0(2/$1/$vn1#\
3#2#1#0(4/$zz1#4#3#2#1$rV#4#3#2#1#0(5(5/$1/$X3$oZ2#6#5#4#3$rV#6#5#4#3#2(5#1$t2$1$1$1$f6$1$r6(2#0$\
nh1#6#5#4#3#2(5(6(7$pZ2#6#5#4#3$rV#6#5#4#3#2(5#1$t2$1$1$1$f6$1$r6(2#0$nh1#6#5#4#3#2(5(6(7(2/qijYY\
nh80$U/txohYA7$~2/$~3#0(1/$bB#1#0(2/$1/$vn1#3#2#1#0(4/$zz1#4#3#2#1$rV#4#3#2#1#0(5(5/$1/$X3$oZ2#6#\
5#4#3$rV#6#5#4#3#2(5#1$t2$1$1$1$f6$1$r6(2#0$nh1#6#5#4#3#2(5(6(7$pZ2#6#5#4#3$rV#6#5#4#3#2(5#1$t2$1\
$1$1$f6$1$r6(2#0$nh1#6#5#4#3#2(5(6(7(2/qokruevlg57$~2/$~3#0(1/$bB#1#0(2/$1/$vn1#3#2#1#0(4/$zz1#4#\
3#2#1$rV#4#3#2#1#0(5(5/$1/$X3$oZ2#6#5#4#3$rV#6#5#4#3#2(5#1$t2$1$1$1$f6$1$r6(2#0$nh1#6#5#4#3#2(5(6\
(7$pZ2#6#5#4#3$rV#6#5#4#3#2(5#1$t2$1$1$1$f6$1$r6(2#0$nh1#6#5#4#3#2(5(6(7(2/wecaf____37$~2/$~3#0(1\
/$bB#1#0(2/$1/$vn1#3#2#1#0(4/$zz1#4#3#2#1$rV#4#3#2#1#0(5(5/$1/$X3$oZ2#6#5#4#3$rV#6#5#4#3#2(5#1$t2\
$1$1$1$f6$1$r6(2#0$nh1#6#5#4#3#2(5(6(7$pZ2#6#5#4#3$rV#6#5#4#3#2(5#1$t2$1$1$1$f6$1$r6(2#0$nh1#6#5#\
4#3#2(5(6(7(2/ocxWeR7$~2/$~3#0(1/$bB#1#0(2/$1/$vn1#3#2#1#0(4/$zz1#4#3#2#1$rV#4#3#2#1#0(5(5/$1/$X3\
$oZ2#6#5#4#3$rV#6#5#4#3#2(5#1$t2$1$1$1$f6$1$r6(2#0$nh1#6#5#4#3#2(5(6(7$pZ2#6#5#4#3$rV#6#5#4#3#2(5\
#1$t2$1$1$1$f6$1$r6(2#0$nh1#6#5#4#3#2(5(6(7(2/ucmappcZlub10$5$0$7$4$6(4/Xx~dsoyshoge70$5$0$7$4$6(\
4/ojZ_YfekcXcfzyet30$5$0$7$4$6(4/pjfWiw_ig30$5$0$7$4$6(4/rsmlixplp70$5$0$7$4$6(4/c~fvlndjy~10$5$0\
$7$4$6(4/WzgsvWjnS0$5$0$7$4$6(4/bYkqyzZj90$5$0$7$4$6(4/XerdmbZ_Y~_xztqG0$5$0$7$4$6(4/uijcursXhjsd\
mbbYgrldajvrz_wdmwkWyvubpziejsf_atckqouwnvk10$5$0$7$4$6(4/yljhhutvS0$5$0$7$4$6(4/cmjsftrpgZbkffpq\
ap20$5$0$7$4$6(4/Y~ztWlrhdhXuXE0$5$0$7$4$6(4/eclaWxtuumctm10$5$0$7$4$6(4/XnWdyfYpnhiriym30$5$0$7$\
4$6(4/XdhdkZzw_rrhnwo10$5$0$7$4$6(4/XyhrqL4$~2/$~2/$~3#1(1/$ah5#2#1#0(3/$X3$vl1#3#2#1#0(4#4|$tV$v\
l1#3#2#1#0(4$vl1#3#2#1#0(4#4^$vl1#3#2#1#0(4$c3#4#2(2^(3(2/jyiYL0$U/iY~eshaf12$q4/$gM#0(1/$jG#1#0(\
2/koeogWuv12$q4/$gM#0(1/$jG#1#0(2/gcgst_ma12$q4/$gM#0(1/$jG#1#0(2/rY_Wtocoe~p22$q4/$gM#0(1/$jG#1#\
0(2/vwhypnoiwWG2$q4/$gM#0(1/$jG#1#0(2/qusepohbefN2$q4/$gM#0(1/$jG#1#0(2/iqwjiqbm_jnwlqI0$l1/gelws\
qbjhaYWjgYoa10$l1/lbtuaij20$l1/dY~nnel20$l1/om_exmlyaB0$l1/fydxfgD0$l1/amZvZemqjH0$l1/dmuXtwK0$l1\
/oWeliofx~pjI0$5$0$7$4$6(4/cWknxfl_jZ40$U/iXigamcJ0$U/WvodwcawYyw_qjxulsroWWxs40$U/iXWmdh~u40$5$0\
$7$4$6(4/ZXhnxgpjxgwlhN0$U/az~inqiymulzapuvykreXWsj90$5$0$7$4$6(4/_blv40$U/_iX~ic~jqwkpu~wWmghhcW\
kal10$5$0$7$4$6(4/Xreb~itjlN0$5$0$7$4$6(4/ZrWauloxqdgwo20$5$0$7$4$6(4/refa_z~XhZZwbuZohahig_pusxy\
zzqxYY~xpO0$5$0$7$4$6(4/~svpZnsbcWseidWzXYhZynpgibig90$5$0$7$4$6(4/_ionazsjnor~dvtmZzpdl_Zmrmfcif\
dwWuXwwjtv_inumtdkdW~rxzagyuklnWA0$U/areZhptcrkcbZkinqzlidWkal10$U/fcmi_wejhofbZmy~40$l1/myidzngk\
t10$l1/acljppl70$l1/lnnXhkltWrqN0$l1/mhrqnqcecH0$U/xmuyp60$5$0$7$4$6(4/dubcqg~qb20$5$h1$c5$q5$r5(\
4/emzsqvYXnyf20$5$h1$c5$q5$r5(4/fylm_kbquucijYpwjfu~rabxiXluvn~leeugyZtL0$5$h1$c5$q5$r5(4/msu_ejn\
zvnhkugZwguYeamH0$5$h1$c5$q5$r5(4/b_yq~bY10$5$h1$c5$q5$r5(4/ecpxyWe~hwjm~kYsnwZnsx20$U/ioqbwv~Xtv\
g10$l1/Z~XXcaz_D0$l1/iiyklpibce30$l1/kbbh10$l1/Y~XxdcmP0$l1/ngtvwsswtZrpjh_urgcngilb_iywdzbs40$U/\
ctzhbYyda90$U/Zimewqbp10$U/pehqlxsZop40$5$0$7$4$6(4/sYvjaaZy20$U/qecbiz90$U/Wexczns~Yrk12$j1/$i8#\
0(1/$u6$Zn2#1(1$~k2$s7#1#0(3(2/iuarXXkawdB2$j1/$i8#0(1/$u6#1#0(2/xuxfqY22$j1/$i8#0(1/$u6#1#0(2/xi\
Yo~_k22$j1/$i8#0(1/$u6#1#0(2/vmfhwwuqijljvehnjsYgnsvn22$j1/$i8#0(1/$u6$Zn2#1(1$~k2$s7#1#0(3(2/mfb\
YjazX22$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/yuczlpwargg12$j1/$xG#0(1/$YF#1$tC#1$tG\
#1$zG#1#0(2(2(2$yG#1#0(2(3/Ys~Z80$5$0$7$4$6(4/mrpzgW10$5$0$7$4$6(4/YqlvmtwZ50$g2$3$q3$p3(3/hmpazl\
c~20$5$h1$c5$q5$r5(4/hlxvz~Wxi20$5$h1$c5$q5$r5(4/c~ZvgqylcfcqZftgbw90$5$0$7$4$6(4/exzlleYdmb20$5$\
0$7$4$6(4/XcmcuZX~o~10$5$0$7$4$6(4/b_szyvoyjfW10$5$0$7$4$6(4/hofpjYfsximbfspeorujM0$5$0$7$4$6(4/i\
Xe_nb_xacky10$5$0$7$4$6(4/iWulit10$5$0$7$4$6(4/juxmpm30$U/pyyfmZZ40$l1/xmuyp60$l1/jr~bYXXhhh_obl_\
uazse10$l1/jr~bXsi_metpixh~YjwwYh~t~cojtwpkj~XiiwkXWuuijdpehysyoZrX20$5$0$7$4$6(4/odX~myak10$l1/p\
rjq_d40$l1/pjjYhiL0$l1/pjxrgiL0$5$0$7$4$6(4/epZlXWduJ0$5$0$7$4$6(4/hnxXzYiszbZehwwWnZjghiqD0$5$0$\
7$4$6(4/jkYWtjwrXr10$5$0$7$4$6(4/_elijnfZi10$5$0$7$4$6(4/W~mnZcpvslturzaejidv70$5$0$7$4$6(4/Ymeok\
saZevdYprbjixrdbaYvbnvy_yaxgfcqhwmzxpf_vvkuYxktptznyo10$5$0$7$4$6(4/mpXkvcYtijeW~iorH0$U/b_yYqnwU\
0$U/o_opwvi40$U/suswfqqloeoZaB0$5$0$7$4$6(4/XiiwzdseE0$5$0$7$4$6(4/ziyla~YfoV2$ZC/$mK#0(1/$xF#1#0\
(2/tWegsikhvm12$ZC/$mK#0(1/$xF#1#0(2/wsq_ZqzapedV2$j1/$i8#0(1/$u6#1#0(2/iaqzD2$j1/$i8#0(1/$u6#1#0\
(2/ykjlpvO0$U/e~knrbnnl10$l1/ebwbujl~sc~ljjxhqetZ_WmkcZip30$U/jalmgsfbddB0$U/ruvpxbutbbotwgghg~wr\
fkdrnu40$U/quWlirnvjlyoyatruvymXnbsnpXmcvnkes10$U/f~ospfkalpufiYXuiuovmhywboC0$l1/aZ~XglU0$l1/on~\
fpgi30$U/gvrbncvvdxgqXutgmujr~ikcdG0$U/iZymncvvdxgqXutgmujr~ikcdG0$U/hxbmZxYpbqdxnqkdgpcWYwmcG0$U\
/hn~bklwrniWY_ekdgpcWYwmcG0$l1/euwkkyXjbYXsjoakbxfxwxWxF0$l1/ZycnnYohyc~utzhpWmn_qr~c30$l1/bmmk_k\
seujYqshxb30$g2$3$q3$p3(3/jrfnhcirkt_ppzWzbtZvinrk~apu_l30$g2$3$q3$p3(3/ppZsat~jrgsgpkYbjzxozWwbx\
nYxfxdruyjrZuusfcarukbswh~ndgYz_ejWhbzumij~hjxl~Y~bibrzubkbvbnkdx~xhXhpcXewicyWzxzitqYcgdfXwdkew~\
bocYfjx~xojmwxscsoacylwpwj10$g2$3$q3$p3(3/WceejXtgl~ptWgwn~caWb~avYcrnnupsdrszxvgomYbuv_jkonYqXlW\
Xyktg~xbiic_xwztmpl_rxqtfsqwmpXz_ezhozbcgnmmblfgtsljjXp30$l1/iXWgds~E0$U/fvwxgnde42$j1/$i8#0(1/$u\
6#1#0(2/h_iybwWrmciq80$U/yolxsqiC0$l1/gl~XmvnmwpkZaXXnubp~vwrka10$5$0$7$4$6(4/jddoweeYWibbXdD0$5$\
0$7$4$6(4/lbtuaij20$5$0$7$4$6(4/Wfvktosyaf_kozA0$5$0$7$4$6(4/eppkkr~zdhsyganzmyoexnvfhgdcvcuc_uml\
ugfaD0$5$0$7$4$6(4/cnYoWbjmxiifykzwiWpgwg~rm~~sw_grXhcYfzo_asufeXZe10$5$0$7$4$6(4/fnxjxorr_rnYeat\
l~wcaoXxphqusxdbvdnnros30$5$0$7$4$6(4/Wb_jtXzm_lwxeohXajcyWxjoYtXsykeXjlltzbiu~fchrn90$5$0$7$4$6(\
4/hnd~orkjc70$5$0$7$4$6(4/lemc_YmuqbodcjgddbaWksogtey_M0$5$0$7$4$6(4/hq~ogozghceoddzlowfsD0$5$0$7\
$4$6(4/wwcennZufuavhWuyfmmcYWT0$5$0$7$4$6(4/dX~ksfihplbgo~30$5$0$7$4$6(4/skjnbWkwgqlWol80$5$0$7$4\
$6(4/~oWwgpaaZcYqYjWkwximwz~pesvypX82$~2/$~3#0(1/$X3$bJ$c2#2#1(2|$tV$bJ$bJ$c2#2#1(2^$bJ$_7#2#1(2^\
(3(2/rwxxdE0$g2$3$q3$p3(3/jmZpm~ns40$5$0$7$4$6(4/gesaWuWdairigkcxhhsWdyWcsyXzghpvXprilcWS0$5$0$7$\
4$6(4/awctkXYvlqarvyppq~vffsr~i~cXYm_~afiea~jatesb20$5$0$7$4$6(4/wijuyothq~afZxZxqvxrqZZY10$U/bWZ\
~Z~dlsy~yZjWwu40$5$0$7$4$6(4/mofrenZYWwZgjjujR0$5$0$7$4$6(4/qeXXqpnshZgYhmbaspkW_prYjebjaW_yXf60$\
5$0$7$4$6(4/qexehqoeoxxzxsnbtcicvfvmpzyddyasdimeid~anynryrzZqWXwwvdjllvC0$5$0$7$4$6(4/hl~fnojzqYd\
K0$5$0$7$4$6(4/W~amsfxjXC0$5$0$7$4$6(4/xpbnXzWetzm_wuh~YyqvuYiZsZ_xbzfcR0$5$0$7$4$6(4/wpjyqn_ecnc\
Wy~bydmgdnZgZlc_xWhxnwjmtdntikclyu50$5$0$7$4$6(4/wgWmwesirxdp~rou_fgsepY30$5$0$7$4$6(4/htfbqyle~1\
0$5$0$7$4$6(4/yukqoXrYZhXolnst30$5$0$7$4$6(4/cymskqmZnlpmWl40$5$0$7$4$6(4/dgagwsXfpzoZmfvc~90$5$0\
$7$4$6(4/lm_mdkXktZgsdZsnji~k40$5$0$7$4$6(4/iaqzD2$1/$tJ$C#0(1(1/$g2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(\
2(2$pX1#1#0(2(3/Ymdapqk~~_n~qsXx30$5$0$7$4$6(4/lwX~zjpvsqlr30$5$0$7$4$6(4/nylefoogrZr__osg22$1/$t\
J$C#0(1(1/$g2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2$pX1#1#0(2(3/jYoolabZguvi_xdyqybyfZ52$1/$tJ$C#0(1(1/\
$g2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2$pX1#1#0(2(3/nqegdyyefxugnpjWvopZfz_tof_jr22$1/$tJ$C#0(1(1/$g2\
$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2$pX1#1#0(2(3/ysZh~xZhxfywc_czmL0$5$0$7$4$6(4/dcqvxungjgixof30$l1/\
sYgoebfpxabftWlXdft80$5$0$7$4$6(4/fszinmdwjZr__osg22$1/$tJ$C#0(1(1/$g2$f1#1#0(2$Z3$z2#1#0(2$_2#1#\
0(2(2$pX1#1#0(2(3/lgbbyWkakgpahmodmpeg_dpc~f10$5$0$7$4$6(4/gfs~a~axbN0$5$0$7$4$6(4/nsgXaXxyB0$5$0\
$7$4$6(4/ehxuyex60$5$0$7$4$6(4/ghpwc_usrM0$5$0$7$4$6(4/c~vtYsadqrired_~23$~2/$~3#0(1/$uD#1$lA#1$u\
9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/lkzWipsihezo23$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2\
(2(2/$g2#2#1#0(3/l_s~obzx73$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/sa~Z~kav\
_fZgeG3$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/nhpW~nj23$~2/$~3#0(1/$uD#1$l\
A#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/cyyfthYtig_vXuue~rWvb53$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#\
1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/jddwwmztzA3$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2\
#1#0(3/ecvlXYd_cxwzkXe~XhYrsWW73$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/sux\
wzwcy43$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/olz~eK3$~2/$~3#0(1/$uD#1$lA#\
1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/YYkvvrhzh_Xky53$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2\
(2(2(2(2/$g2#2#1#0(3/okzfhvxwJ3$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/lcWw\
xxojyL0$5$0$7$4$6(4/WWedgz_yjwgWgvdwtch10$5$0$7$4$6(4/WzdjjfYfP0$5$0$7$4$6(4/flfododxwO0$5$0$7$4$\
6(4/njbjqkhf60$5$0$7$4$6(4/dvsgd~ja_uvcihfnyxb_jWr10$5$0$7$4$6(4/bkerrwyln90$g2$3$q3$p3(3/h_XYw_c\
uyka10$g2$3$q3$p3(3/fkjavnXs30$g2$3$q3$p3(3/hwxizs71$_9/$g2$h2$B$1$1$C#0(1^#0(3$a2#0(1(2$~E$f1$B$\
1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2$wA$f1$B$1$\
1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1\
$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$hD$f\
1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$\
1$1$C#0(1^#0(3$a2#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$\
iF$B$1$1$C#0(1^#0(3$a2#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2\
$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$\
g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$a2#0(1(2(3/ltXu_40$5$0$7$4$6(4/kqlcrWb\
hc11$_9/$g2$h2$B$1$1$C#0(1^#0(3$a2#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a\
2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#\
0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(\
2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0\
(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1\
^#0(3$a2#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$iF$B$1$1$C#0(1^#0(3$a2#0(1(2(2$zC$f1$B$1$1$C#0(1\
^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^\
#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5(6$uH$B$1$1$\
C#0(1^#0(3$a2#0(1(2(3/XcreyZfWiskihasntD0$5$0$7$4$6(4/fjjoozzwpR0$5$0$7$4$6(4/hu~dgXalbeda20$5$0$\
7$4$6(4/bYaYewt_y60$5$0$7$4$6(4/aWpjbq_zb50$5$0$7$4$6(4/kbzbj_otvWngoo30$5$0$7$4$6(4/pskcoZcYbZhw\
bf50$5$0$7$4$6(4/lyWtwuaWrwovfXW_Zxoa~_itikkhxaYyA0$5$0$7$4$6(4/c_h_kukZZmhjepZbXsqZjns30$5$0$7$4\
$6(4/phfsqeiodr20$5$0$7$4$6(4/kwXba_Wmbtvi20$5$0$7$4$6(4/knjyk~Wlv~niZaxXmzgyYXkYYdlZ_sewafen_jzm\
scWh~aXcwpqsZZk~vWd20$5$0$7$4$6(4/ll~kYxjaygrnmXepxknoiisocn~xO0$5$0$7$4$6(4/Xughmlsr70$5$0$7$4$6\
(4/jgsn~W10$5$0$7$4$6(4/XzncnbxmO0$5$0$7$4$6(4/gkjnjkudK0$5$0$7$4$6(4/rgsn~W10$5$0$7$4$6(4/dnsxtm\
dcbgalL0$g2$3$q3$p3(3/qoqnaoydlgXm30$g2$3$q3$p3(3/ZaZ_pW~nncvpf30$g2$3$q3$p3(3/oukZjozco_10$5$0$7\
$4$6(4/cZ~bbvhyodhZG0$5$0$7$4$6(4/dziveqm_t_nxYuYmx10$5$0$7$4$6(4/_uoWqbzeiY11$1/$X3$cH#0(1$lR#0(\
1(2/ZmZ_mZ~41$q4/$jG#0$2|$gj5#0#0$2^#0$xD^(3(2/lsblYyE1$1/$X3$cH#0(1$lR#0(1(2/xq~X12$~2/$hd5#0(1/\
$X3#1$c3#1$g8#1#0(2(2(2/lprWcktrqqn_xztp10$5$0$7$4$6(4/dcWngYhiV0$5$0$7$4$6(4/_kfhupgeezfiuch20$5\
$0$7$4$6(4/fh~kqwXwqepbK0$5$0$7$4$6(4/hnbmbXirK0$5$0$7$4$6(4/WXunvl20$5$0$7$4$6(4/gnZgsmO0$5$0$7$\
4$6(4/cXoeyvWp~dulbid40$5$0$7$4$6(4/ghZaqindeflpA0$U/ayiwcufWagcY10$5$0$7$4$6(4/orduzmA0$5$0$7$4$\
6(4/mptZYYuwxI0$5$0$7$4$6(4/icgsezpqhtzf51$j1/$u6#0$0|$Za2#0#0$0^#0$~6^(3(2/rwxxdE6$~2/$px2#0(1/$\
Yv2#1#0(2/#2$~2|/#3$qT#1#0(1(1|/$me3#4#3#2(3/$~h3$wf5#5#4#3#0#2(5$h~3#5#5$yf1#6#5#4#1(4#4#1(1|^#5\
$zf3$yf1#6#5#4#1(4$yf1#6#5#4#1(4#4#1(1^$yf1#6#5#4#1(4#3#1(1^(3^(3(2/nptjznotoXk_kB0$5$0$7$4$6(4/p\
rZf~kjox10$5$0$7$4$6(4/bjZWvgplsa20$5$0$7$4$6(4/fxwsokzvzpN0$5$0$7$4$6(4/cjeghrhYta20$5$0$7$4$6(4\
/hzjwkxshtpN0$5$0$7$4$6(4/epdkdyxpa20$5$0$7$4$6(4/jWphceXnajlejtrdZfa_maiqbhZ60$5$0$7$4$6(4/v_mvp\
dnrlgk50$5$0$7$4$6(4/tynzhWkzYov~bryogn10$5$0$7$4$6(4/njZja30$5$0$7$4$6(4/lclWfhuvoA0$5$0$7$4$6(4\
/aewtbcWfpbwysatc10$5$0$7$4$6(4/ykpZrvW20$5$0$7$4$6(4/gsutrpleN0$5$0$7$4$6(4/pYZWcyjekXf10$5$0$7$\
4$6(4/bys_p_zgeyevzwfM0$5$0$7$4$6(4/dfrxnaZi10$5$0$7$4$6(4/bxmcjeaj10$5$0$7$4$6(4/a_XxnlR0$U/dtij\
kbjtvwyWj90$5$0$7$4$6(4/zwlfeXvsyflb10$5$0$7$4$6(4/~W_ab_iYzyY~Xhpvvq~mdYdahd10$5$0$7$4$6(4/dpyXk\
XhkkdlZxXpWetonbqvzhYrfu~bvYQ0$g2$3$q3$p3(3/WYuz_edlix_cpd30$g2$3$q3$p3(3/coZqXskd_dR0$U/WWtremxn\
eewsnZV0$5$0$7$4$6(4/hn~zoxp20$5$0$7$4$6(4/uo_jyYqshmzZhdymmD0$5$0$7$4$6(4/dtyybkpydcbjx10$5$0$7$\
4$6(4/fnpvcrfwwbiY_wYlzhnZXdtvza60$5$0$7$4$6(4/WesaiYewXeg_a_qgtjzyh~am20$5$0$7$4$6(4/Whvzzbjdqxq\
d60$5$0$7$4$6(4/ja~ZrsqlqZfqvlWE0$5$0$7$4$6(4/fs_agtr_bltgxoXkiW60$5$0$7$4$6(4/xebeypXqxdxptyP0$5\
$0$7$4$6(4/uq~X~cwkXsldH0$5$0$7$4$6(4/enpjhpv20$5$0$7$4$6(4/oqqtd_ewcXpmusraaw~wW70$5$0$7$4$6(4/f\
nxzbycK0$5$0$7$4$6(4/hktjrciio90$5$0$7$4$6(4/YdXurgZrdtZsxoaot~lke10$5$0$7$4$6(4/igxdqunY40$5$0$7\
$4$6(4/xrrXguA0$5$0$7$4$6(4/hlxzjtC0$5$0$7$4$6(4/smYnerzWwjrYpmwjkkzlfz_xkZvxak10$l1/kpZkmcW~z_gh\
xrd10$X3$yO$2$dB(2$XE$2$2$xD$XC(4(2/lgddvzierJ0$X3$yO$2$dB(2$XE$2$2$xD$XC(4(2/wa~wdecwdsnwb10$X3$\
yO$2$dB(2$XE$2$2$xD$XC(4(2/fY_tcmfdXylguyycYwukfT0$X3$yO$2$dB(2$XE$2$2$xD$XC(4(2/woayZjt20$X3$yO$\
2$_1$2$lH(2(2$XE$2$2$xD$XC(4(2/xisbj_u_qr_copWrXjD0$l1/prZf~kjox10$X3$yO$2$_1$2$lH(2(2$XE$2$2$xD$\
XC(4(2/t_tnxtixtnylelp~oqydasXrrpbhbzvf~ugfktj_d10$X3$yO$2$dB(2$XE$2$2$xD$XC(4(2/wexbaZpvdz~uP0$l\
1/lsgtsgdj50$l1/tc~fZmZxbhaiD0$l1/huqYkohpgusiwmddWafix20$X3$XW4$2(1$_w3$s7$2$xD(3(2/wa~wdecwdsnw\
b10$l1/lbx~_nj20$U/enssntuyvzk~40$5$h1$c5$q5$r5(4/xyX~taitZZXnf20$5$h1$c5$q5$r5(4/Wqeenfiiqs_XyD0\
$5$h1$c5$q5$r5(4/mdd~N0$5$h1$c5$q5$r5(4/Zimewqbp10$5$0$7$4$6(4/YpbebWgopnaxYe~dse_gwnipqpettzpeV0\
$5$0$7$4$6(4/_g_~nsckfpZ20$5$0$7$4$6(4/goZshnxzes_mixavaw~sksvqwoqy10$5$0$7$4$6(4/z_njyxfqj30$U/_\
qvtcmcgfhapW10$U/_Xtriemk_theksqgs10$U/kWfmto~ttpswdxYYcovu_eznoXcjWs_j~10$U/iXimncspoapedh_nWfhv\
xYdzepwZjWn20$U/celdqqartqZZcnadnmadbdjqddhzdydqgtchZb~belwnC0$U/jmkWfnjyYvgnzsofcyjidfjWkmifnao~\
Zgeowh40$U/adfxmn_gnwathrngWxhjXpezWxn10$U/tlpwZsvujaxlaWfoXtj10$U/zuixpdskbskfmvWXmvkc_niglhXxul\
syql50$U/XXaqgvnidsztlxpdoylcoebannihXjoZwpwetowqfXjYmq_dtlgsrzpysgbznuglcdgseWefpghsuommiJ0$U/jj\
pvYah10$U/zcxsmgZpmxe_rvagzgo60$U/zgekXgaolcYWkbloaYtlZZivwucjjsZwei70$U/ar~suWnfngWsiprftYliw_ro\
fabhsfmkx~h60$l1/mpXkxYdhdmxWkhp~mkjw~oyYbaydmrW~pxeH0$5$0$7$4$6(4/plhtdqrmzhwlcclqvzmXcekysabyas\
ggc30$5$0$7$4$6(4/nlxlvctwflmcmdfbpXtnxcWdWhWetdtwXK0$U/gpjljhZ10$U/~synngp12$j1/$xG#0(1/$YF#1$tC\
#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/jkejdjcomwfwcpubciucxpguwayzspgpgasnz~_~U0$5$0$7$4$6(4/eWuaycvnvs\
gkeislhbzajojtyyjeO0$5$0$7$4$6(4/bsbvt_ZqkujhrrftmjaleZh62$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(\
2$yG#1#0(2(3/lnpWWxyWqzj10$l1/dfl_ZWZb10$5$h1$c5$q5$r5(4/ckuYy60$5$h1$c5$q5$r5(4/rwxxdE2$j1/$xG#0\
(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/vgdrmuqbqtz_XmrZswdn40$g2$3$q3$p3(3/sqgooZwmgd10$g2$3$\
q3$p3(3/wsqxeziWnf~pYztk34$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(\
2(2(2(2(3/$aB#3#2#1#0(4/fnxrwH4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5\
#2#0(2(2(2(2(3/$aB#3#2#1#0(4/vmkn~jWpm54$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#\
2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/bwl_ta~gqgxpoi_yvdkhmb_xvwvfw~XznWlWfggjicpzlT4$j1/$X9#0(1/\
$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/hdjjWZ_d_~Xm~l\
_44$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4\
/enpfXwjkqYdhxcJ4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3\
/$aB#3#2#1#0(4/Zfnpveej_54$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(\
2(2(2(2(3/$aB#3#2#1#0(4/fllXnYywcmbieu54$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#\
2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/WZdyubXj_50$5$0$7$4$6(4/Wflqhiwqu50$5$0$7$4$6(4/u_ocYW_zvX_\
ii92$j1/$i8#0(1/$u6$ol1$1#1$p7#1#0(2(3$nk1#1$~I$1$1$u2$1$sC(2(3#0$vI$1$1$e8(3(4(2/qX90$5$0$7$4$6(\
4/n_jseYxgzE0$5$0$7$4$6(4/mllyfmXbqyex_40$5$0$7$4$6(4/fnhcovvte~bnL0$5$0$7$4$6(4/bsaZftyln90$5$0$\
7$4$6(4/lcWwxxojyL0$5$0$7$4$6(4/ccmvagseWE0$5$0$7$4$6(4/uxsc42$ZC/$mK#0(1/$xF$iR#1$dc1#1$zm1#1#0(\
2(2(2$sb1#1#0(2(2/cWuqidi_B2$ZC/$mK#0(1/$xF#1#0(2/imjo~nqlo22$ZC/$mK#0(1/$xF#1#0(2/Zwwuk_rvny12$Z\
C/$mK#0(1/$xF#1#0(2/iwxelj64$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#\
0(2(2(2(2(3/$aB#3#2#1#0(4/~qWusXWncpyl44$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#\
2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/btmYwXj_lvWW60$5$0$7$4$6(4/jmu_ZofyZldpifykjwWF0$5$0$7$4$6(\
4/qWv~n_mqrugA0$5$0$7$4$6(4/qfzyuwaI0$5$0$7$4$6(4/opxrzox~epZq_ltcpv_50$5$0$7$4$6(4/nnpwyxw~jhdue\
gvYbwR0$g2$3$q3$p3(3/hemvjpioodYskamfm30$g2$3$q3$p3(3/lsblYyE0$5$0$7$4$6(4/qqZbwhthbulxagjwkvpYbr\
aoasymjsZzpwWzs~hoda70$g2$3$q3$p3(3/pqvcnqdalzbgebegoWXvuxx60$5$0$7$4$6(4/Zfyp~zha_d40$5$0$7$4$6(\
4/YxzzxsYlv60$5$0$7$4$6(4/sidpvc34$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2\
$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/xustez44$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#\
2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/pYw_iH0$5$0$7$4$6(4/kxYuc20$5$0$7$4$6(4/hzXY~wkdX80$U/kcxtn\
akhy20$U/gecocsWvke20$5$0$7$4$6(4/sWfZahqwpbqfpe10$5$0$7$4$6(4/_wdcaswhciofnWi_YYXowX~gxrwYWimdq_\
nWysXkiYxpxrls~70$l1/cWtlXo_uY50$l1/Xjh~dyZocy10$l1/~gccijki30$l1/amukq_J0$l1/WXhcigtY_80$l1/obzs\
vigddp30$l1/ortptoh40$l1/opXqi54$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X\
5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/g~fhwWW94$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2\
$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/ZysvnhjtoylvwI4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(\
2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/sWfdpZiZlxlXhurydXy~y54$j1/$X9#0(1/$XA#1(1/$yA#\
2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/kmefjco~XftZzhtpwvaduktZeb\
bW80$U/XWeZiksWagcY10$U/gprcrslWqgA0$U/mopkWqi40$U/cqkirsWor_~jdbq30$U/cjpmcowrmqlqqb50$5$0$7$4$6\
(4/WfsfYyxjuwd20$5$0$7$4$6(4/WYvi_Yd30$5$0$7$4$6(4/gldxjrO0$5$0$7$4$6(4/uzybgB0$U/qm_hWvi40$U/Y~z\
Xfx~30$U/fgbcdb~_Z60$U/lWkrhoeoaecmoZXnsqziuqelYjWi10$U/ezsWkejp_I0$U/cur~lYoizlff10$U/tYgdrZZhpl\
lsrvii70$U/gxjXomZC0$U/fvjkW~kzylid10$U/uyhzxaidZD0$U/eYYqqgr_lumahtg10$U/oaaatuhWudpcprourk10$U/\
gnrtyb_h10$U/YxWuZdxWJ0$5$0$7$4$6(4/qoijxcphguZfYuylxmguWkprjcYzg~dizZjzgukaocujlfjy~40$5$0$7$4$6\
(4/wel_gio_sfndZ20$5$0$7$4$6(4/wkpYebivf30$g2$3$q3$p3(3/dgybjnibfgdXt~q50$g2$3$q3$p3(3/lWpzzxndfy\
asaru30$5$0$7$4$6(4/flpbkXmopt~qgjfac80$5$0$7$4$6(4/kqwnZYqktYYpkfeynZyoXqd__70$5$0$7$4$6(4/eptXW\
dbzjrcdkZwrexmymZpaxht40$5$0$7$4$6(4/XZqibqZjehbjgim90$5$0$7$4$6(4/hak~yxn~aZwgivehN1$YP/$X3$i4#0\
(1$c3$i4#0(1$tH#0(1(2(2/kcxtnakhy20$5$0$7$4$6(4/wwnhufD0$5$0$7$4$6(4/xovpfbrtyglsc_l30$5$0$7$4$6(\
4/lumpfumw~z_hq~eomumslz50$5$0$7$4$6(4/ktjq_d40$5$0$7$4$6(4/kcmZueY_fb~y10$5$0$7$4$6(4/jYqdganfmk\
liI0$5$0$7$4$6(4/tydptwb30$5$0$7$4$6(4/cexZeuce_jzA0$5$0$7$4$6(4/psw~ihZYubiZqvwWcxqinfwnW31$YP/$\
X3$i4#0(1$c3$i4#0(1$tH#0(1(2(2/sYZbzfZunyn11$YP/$X3$i4#0(1$c3$i4#0(1$tH#0(1(2(2/suWyyo~Zd_Wv92$~2\
/$~3#0(1/$X3#1$c3#1#0(2(2/uiihsyvZhU0$5$0$7$4$6(4/uyYphsv_ob85$_9/$~2/$~3#0(1/$bB#1#0(2/$tz1#3#2#\
1#0(4/$X3$~M#4#3#2#1#0(5$mj1#4#3#2#1#0(5(2/jaqlncyF0$5$0$7$4$6(4/msw~mmqoflfpk~ZqzuhxwgypepoWoF0$\
5$0$7$4$6(4/agxtwle71$_9/$g2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1\
$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#\
0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(\
3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#\
0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#\
0(1^#0(3$L#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$L#0(1(2$iF$B$1$1$C#0(1^#0(3$L#0(1(2(2$zC$f1$B$1$1$C#0(1\
^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(\
3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(6$uH$B$1$1$C#0(1^\
#0(3$L#0(1(2(3/ZmZ_mZ~41$_9/$g2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$\
B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1\
$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^\
#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1\
$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1\
$C#0(1^#0(3$L#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$L#0(1(2$iF$B$1$1$C#0(1^#0(3$L#0(1(2(2$zC$f1$B$1$1$C#\
0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^\
#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(6$uH$B$1$1$C#0\
(1^#0(3$L#0(1(2(3/jyiYL6$_9/$~2/$~3#0(1/$bB#1#0(2/$tz1#3#2#1#0(4/$~M#4#3#2#1#0(5/$X3$_t3$~M#5#4#3\
#2#1(5$~t3$~M#5#4#3#2#1(5$qU$~M#5#4#3#2#1(5$nJ$~M#5#4#3#2#1(5$mj1#5#4#3#2#1(5(2(2(2$Yu3$~M#5#4#3#\
2#1(5$nJ$~M#5#4#3#2#1(5$mj1#5#4#3#2#1(5(2(2$~i1$~M#5#4#3#2#1(5$qU$~M#5#4#3#2#1(5$nJ$~M#5#4#3#2#1(\
5$mj1#5#4#3#2#1(5(2(2$jT$~M#5#4#3#2#1(5$mO$~M#5#4#3#2#1(5(1$Xk1$~M#5#4#3#2#1(5(1#0(4(3(4$gn1$~M#5\
#4#3#2#1(5$mj1#5#4#3#2#1(5$~i1$~M#5#4#3#2#1(5$qU$~M#5#4#3#2#1(5$nJ$~M#5#4#3#2#1(5$mj1#5#4#3#2#1(5\
(2(2$jT$~M#5#4#3#2#1(5$mO$~M#5#4#3#2#1(5(1$Xk1$~M#5#4#3#2#1(5(1#0(4(3(3(2/kiYYvejbhZknjczts26$_9/\
$~2/$~3#0(1/$bB#1#0(2/$tz1#3#2#1#0(4/$~M#4#3#2#1#0(5/$X3$_t3$~M#5#4#3#2#1(5$~t3$~M#5#4#3#2#1(5$qU\
$~M#5#4#3#2#1(5$nJ$~M#5#4#3#2#1(5$mj1#5#4#3#2#1(5(2(2(2$Yu3$~M#5#4#3#2#1(5$nJ$~M#5#4#3#2#1(5$mj1#\
5#4#3#2#1(5(2(2$~i1$~M#5#4#3#2#1(5$qU$~M#5#4#3#2#1(5$nJ$~M#5#4#3#2#1(5$mj1#5#4#3#2#1(5(2(2$jT$~M#\
5#4#3#2#1(5$mO$~M#5#4#3#2#1(5(1$Xk1$~M#5#4#3#2#1(5(1#0(4(3(4$gn1$~M#5#4#3#2#1(5$mj1#5#4#3#2#1(5$~\
i1$~M#5#4#3#2#1(5$qU$~M#5#4#3#2#1(5$nJ$~M#5#4#3#2#1(5$mj1#5#4#3#2#1(5(2(2$jT$~M#5#4#3#2#1(5$mO$~M\
#5#4#3#2#1(5(1$Xk1$~M#5#4#3#2#1(5(1#0(4(3(3(2/Zaq~qhxyB0$5$0$7$4$6(4/coZqXskd_dR1$_9/$g2$h2$B$1$1\
$C#0(1^#0(3$L#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^\
#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0\
(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^\
#0(3$L#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0\
(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$gF$f1$B$1$1$C#0(1^\
#0(3$L#0(1(2$iF$B$1$1$C#0(1^#0(3$L#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$\
L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2\
(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$L#0(1(2(3/h_tZlmox10$5$0$7$4$6(4\
/ygXyYveflV0$5$0$7$4$6(4/d~f~jki10$5$0$7$4$6(4/zkfxbWmcjD0$5$0$7$4$6(4/fYlpdujw40$5$0$7$4$6(4/wub\
XjuxY60$5$0$7$4$6(4/lsmvo~fcwkijtYcP0$U/wvwk42$j1/#0/$5#1$0^#0(1$7$4$6(4/W~amsfxjXC0$5$0$7$4$6(4/\
cbayyfYpXjzc20$5$0$7$4$6(4/gcha~~__F0$5$0$7$4$6(4/aZtmlrhX~Yo40$5$0$7$4$6(4/avwmmvwyqffK0$5$0$7$4\
$6(4/hwnhm~xzalyy~f20$5$0$7$4$6(4/vaWtuyxv_ta40$5$0$7$4$6(4/etfXZ_k50$5$0$7$4$6(4/qalbhecJ0$5$0$7\
$4$6(4/zoYerwC0$g2$3$q3$p3(3/uWpchkwasmyhfX_inXupd20$g2$3$q3$p3(3/xqZ_txkuoxnrkl~enbojxyn~N0$5$0$\
7$4$6(4/gpZecYv90$5$0$7$4$6(4/mwcyvfmc60$g2$3$q3$p3(3/tkej_Xiiqw10$g2$3$q3$p3(3/tgitlvq60$5$0$7$4\
$6(4/wolbtbkjZkwZxZo_khyZbb60$5$0$7$4$6(4/xWtoythwnjbfm~Yjt10$U/XiozpobXZJ0$5$0$7$4$6(4/ZzcyYtruu\
vxrswrugghzuiqeWqarmiieZgfrh~oyirtWreWepoYvvpsim~furlbkt90$U/dY~nnel20$U/Yaeyjpu_xatkuiac~h_Yvvo4\
0$5$0$7$4$6(4/nZnegZ70$5$0$7$4$6(4/uis~cYfcguumqze90$5$0$7$4$6(4/qextYXZncjWnnimzsz20$5$0$7$4$6(4\
/lkjohtxuZzdaXbawoyqfZcqredmYcbYY10$5$0$7$4$6(4/p_jWqpdaZndnZjckvepalmrhep10$5$0$7$4$6(4/Xebbjtkr\
xvm50$5$0$7$4$6(4/btt~W~rcm20$5$0$7$4$6(4/oljyqlxqpnuhhWiahitiYscxhx60$5$0$7$4$6(4/eyWvkYaoetwB0$\
5$0$7$4$6(4/hitZjWdzevhec~ah10$5$0$7$4$6(4/Xkjcrrgei30$5$0$7$4$6(4/~ipcbbgcs70$5$0$7$4$6(4/xeshYj\
YD0$5$0$7$4$6(4/mpffennwd70$5$0$7$4$6(4/_syeWfZjgqokF0$5$0$7$4$6(4/vqqtk~zrtloayo60$U/nsptvY~ysgv\
hemwvZwW20$U/oYjWa__trosfXZtmyejvefmrWzZzK0$U/fiWWkt_pWdekegq20$U/welXWXtWabbwcYv80$5$0$7$4$6(4/W\
ffaakpfZf~mpWynarlkyi_s22$~2/$~3#0(1/$X3#1$c3#1#0(2(2/ntY~10$5$0$7$4$6(4/igcivanZtk70$5$0$7$4$6(4\
/vokcsjs_aujZXtnijssWaxk_dvcS0$5$0$7$4$6(4/pjzZZK0$5$0$7$4$6(4/b_sasejmvpcho~W20$5$0$7$4$6(4/iyiy\
lG0$5$0$7$4$6(4/WdvZlgztvam90$5$0$7$4$6(4/zbhxH0$U/dbrntefgXxktmeqoroV0$5$0$7$4$6(4/ZX_isithfZjiX\
n10$5$0$7$4$6(4/jcldfvXpnjp10$5$0$7$4$6(4/al~dyns~qfb60$5$0$7$4$6(4/narbWhiraF0$5$0$7$4$6(4/bXxZf\
e90$5$0$7$4$6(4/Xqa~hYh_b_oggtZgzq80$U/qtf~N0$U/ntY~10$U/njhyrtsaF0$5$0$7$4$6(4/ehpokjYucWgfuY_S0\
$5$0$7$4$6(4/ehjppuuiccigZqK0$5$0$7$4$6(4/qwgZngszmjshwzqvieihexpnXK0$5$0$7$4$6(4/em_hyaYo_awWucz\
vvrg_eigybvgvvjdapdgwzl70$5$0$7$4$6(4/lblxnpalbvqfnqcsypufj80$U/_~_knj~lWzhthsk~oX10$5$0$7$4$6(4/\
scqWZswmoZvmXbsgp~Yfxtz~he20$5$0$7$4$6(4/ccbwawetYqmnjligyaWrkpYythW~ldeYyarqrimeP0$5$0$7$4$6(4/q\
bzYhXwd~fqt~zm~btaciU0$X3$yO$2$dB(2$XE$2$2$xD$XC(4(2/dktvZdokuqjlbev60$X3$yO$2$dB(2$XE$2$2$xD$XC(\
4(2/wyiYtdWgkpjlA0$l1/uydbzjpkT0$5$0$7$4$6(4/ecZiju_hupc_Xmulln20$5$0$7$4$6(4/zZlcii20$5$0$7$4$6(\
4/yycXm_Xr10$5$0$7$4$6(4/gn~jhxype80$5$0$7$4$6(4/vermyrd~vc_xH0$5$0$7$4$6(4/XZukypicZnZ40$5$0$7$4\
$6(4/qyiyquwvwYhcck60$5$0$7$4$6(4/ewmoWeYZpllltba~xtbWnZhxl_ycC0$5$0$7$4$6(4/atYql~a~aylgE0$5$0$7\
$4$6(4/Zhi~YeafwydkmyaoumucfegueO0$5$0$7$4$6(4/yolciackxnyqtiYmfXfksrltbXqpj20$5$0$7$4$6(4/gwsajo\
_sZipvksyqjbnn20$5$0$7$4$6(4/zcfbiflhz__lmbbnmvzbWddYstx_qfiZ_creaoYyimWtvevpjwkdqWayE0$5$0$7$4$6\
(4/blZ~qkwoyfbodsr~F0$U/dZwXxYc_x~yeaXwgeYjWw_dsZWdoN0$U/iZmtWafuo_50$U/hj_YXiYfbchmwWpcrogygZ_ff\
b~~crkqK0$U/tWkdhju70$U/grszfuxfhyvqhvXvD0$U/enrbmeXirnR0$5$h1$c5$q5$r5(4/amzhaZ__YF0$5$h1$c5$q5$\
r5(4/ojrbr~zy40$5$h1$c5$q5$r5(4/uebgvflcywY~wi_ebswzvczhZnqxurT0$5$h1$c5$q5$r5(4/okobnttx~C0$5$h1\
$c5$q5$r5(4/wwnhufD0$5$h1$c5$q5$r5(4/amukq_J0$U/sooaXlJ0$U/affZ~rxlsvj~sZgXYghWysjqoyyyZuXexZuZjZ\
ykjgbYdmnpbwXN0$U/bdx~otvXudhn~jkXlqyboYlxorkuh~~vYxdkoZZf_gre40$U/gawaceayZiirmgxdoguhgtm80$U/si\
y_oyWsn_vyuvioZr~fxiwT0$U/burfe_c~iumXwpnucWtvrP0$U/glbhvyaYyqmYlukxdoplhsszpWbdiztx40$U/arjdjnoz\
Xv_oL0$l1/wecaf____30$l1/w_osjrdcgq__rvx~dcvYpr10$l1/WoeXb~vhlxZls10$l1/jiozWmqxzjrdfkkn30$l1/orf\
ll20$l1/cuW~XWC0$U/XWknlccvpqohK2$q4/$gM#0(1/$jG$aw2#1$v_1#1$yc2#1#0(2(2(2$zj5#1#0(2(2/Xs~zkxvibg\
ZXA0$U/deWre82$j1/$i8#0(1/$u6#1#0(2/jyiYL0$U/wwycs_mfuZaZnalfnyP2$j1/$i8#0(1/$u6$Zn2#1(1$~k2$s7#1\
#0(3(2/lwXsogY42$j1/$i8#0(1/$u6#1#0(2/fs~qrsz_qsjeugYZeb30$U/pkzordgtG0$U/YsrdndvioedB0$U/ovZJ0$l\
1/maroirXbbodccobwwgvkYyZvjaxedfL0$X3$~V$h1$c5$q5$r5$h1$a3$h1$fG(2$Y6$h1$nP$eP(3$mP$h1$a3$h1$fG(2\
$q5$r5(4(8$c3$~V$h1$c5$q5$r5$h1$a3$h1$fG(2$Y6$h1$nP$eP(3$mP$h1$a3$h1$fG(2$q5$r5(4(8$ym1$h1$c5$q5$\
r5$h1$c5$Y6$h1$nP$eP(3$mP$h1$a3$h1$fG(2$q5$r5(4(8(2(2/b_yYqnwU0$5$0$7$4$6(4/meqbZcWf50$5$0$7$4$6(\
4/ckxo~myWvc10$5$0$7$4$6(4/miyrqrF0$5$0$7$4$6(4/gddiovnsfymqWmwuWv_aXJ0$5$0$7$4$6(4/bvzseqkoaszXf\
Ycyyuvvnkcrvgqntqtbkizxszigxdwa_cigibvvjyl~itcwasshhmekq70$5$0$7$4$6(4/aZdvsoaYz90$5$0$7$4$6(4/iq\
udeYb~r_ZXe~~iYjluktcsvvW_dtcex~bcs~wkvfmqpXucl10$5$0$7$4$6(4/vwrvwtcccZWcnbl~ix__Yfgsag~kacqrZtW\
gaejiq~rfthppa30$5$0$7$4$6(4/rcfmXWdywqiuB0$5$0$7$4$6(4/tWy~btjzj40$5$0$7$4$6(4/eugwfjZdh10$5$0$7\
$4$6(4/YpsZYblvpZi_rbnvjdXe60$5$0$7$4$6(4/X_Xt~sxlvqlp_woxyab70$5$0$7$4$6(4/gltnaylbpt10$5$0$7$4$\
6(4/glxrirZtyu40$5$0$7$4$6(4/ksrbeYxwjv40$5$0$7$4$6(4/bh~~rWqwukdK0$l1/YyXmpW_vn~WferXpx_isze_~j8\
0$l1/pp~rlZfnaWutkpZZyae70$l1/mpdnbxcvirjidWWeljvjkyZaZ20$5$0$7$4$6(4/rYzWeyri11$j1/$u6#0$0|$Za2#\
0#0$0^#0$~6^(3(2/qabYwm11$j1/$u6#0$0|$Za2#0#0$0^#0$~6^(3(2/wYvmdxYcV1$j1/$u6#0$0|$Za2#0#0$0^#0$~6\
^(3(2/dequkcY10$5$0$7$4$6(4/ho_Xj~ahY41$j1/$u6#0$0|$Za2#0#0$0^#0$~6^(3(2/mlb__50$5$0$7$4$6(4/vexx\
csanWdyjwslr~lanXvwk50$5$0$7$4$6(4/jkemskhcqbwmoZt_rahZZorzA1$j1/$u6#0$0|$Za2#0#0$0^#0$~6^(3(2/qu\
crlfouaB0$5$0$7$4$6(4/YcbeYYjdZxfWngmzwr~znipf~dpYia_tsplqjtx~nZqecdWafkqXqc_pwfksrpcdxXbikubuvsY\
axZybq_yYlqZwlm40$5$0$7$4$6(4/rYpjih_wa_XxevpZbiwXhYoiljoavxhbunkyaivgfonzuhzYmZYulgfWWippaetmpau\
ileheZyoiqcuc~Zapaghurm30$5$0$7$4$6(4/pawpyygorctqtngXjhiymn_qx_zecO0$5$0$7$4$6(4/eebYcyXlsvpibhk\
swcymvqxcrujZt~rqaowhmphquzpstkWecZxkaalbas~WF0$5$0$7$4$6(4/WlvZegh50$5$0$7$4$6(4/Zdiv~co32$j1/$x\
G#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/daqXqXx_dimH0$U/fphrgsYlknYYcuygsr~wkwhqow~yrpali60\
$U/gtZbZhz~Zeb_fZvXbbmysxxbYggcWghqezymfWYXgcgroYgsu_Wnxsveyxiqd24$1/$j1/$tJ$C#1(1(1/$i8#1(1/$u6$\
wx2#3#2(2$xx2#3#2#0#1(4(2/jvcwya54$1/$j1/$tJ$C#1(1(1/$i8#1(1/$u6$wx2#3#2(2$xx2#3#2#0#1(4(2/kqggY~\
XgchYe20$X3$XM$1$h1$qE(3$XE$h1$~I$1$1$u2$1$sC(2(3$sN$vI$1$1$e8(3(4(2/XubnihpgjnbdbW10$X3$XM$1$h1$\
qE(3$XE$h1$~I$1$1$u2$1$sC(2(3$sN$vI$1$1$e8(3(4(2/vol~gulhhna40$X3$XM$1$h1$qE(3$XE$h1$~I$1$1$u2$1$\
sC(2(3$sN$vI$1$1$e8(3(4(2/cmnYobrapzoa10$X3$XM$1$h1$qE(3$XE$h1$~I$1$1$u2$1$sC(2(3$sN$vI$1$1$e8(3(\
4(2/XodYjkxrr20$X3$XM$1$h1$qE(3$XE$h1$~I$1$1$u2$1$sC(2(3$sN$vI$1$1$e8(3(4(2/vwlrqons~qojdja20$X3$\
XM$1$h1$qE(3$XE$h1$~I$1$1$u2$1$sC(2(3$sN$vI$1$1$e8(3(4(2/tw~ywcjoboamq_piezxmfqpZuwdogil_xq10$X3$\
XM$1$h1$qE(3$XE$h1$~I$1$1$u2$1$sC(2(3$sN$vI$1$1$e8(3(4(2/xmyq_xYYllmtdaWwWcZcixtqWgsbqv_ay~~E0$X3\
$XM$1$h1$qE(3$XE$h1$~I$1$1$u2$1$sC(2(3$sN$vI$1$1$e8(3(4(2/hknr_mbz~dw~k~zqXjaeZzxme20$X3$XM$1$h1$\
qE(3$XE$h1$~I$1$1$u2$1$sC(2(3$sN$vI$1$1$e8(3(4(2/YymjncWpvcXtvjchwxyyaXju~xtysZm30$X3$XM$1$h1$qE(\
3$XE$h1$~I$1$1$u2$1$sC(2(3$sN$vI$1$1$e8(3(4(2/cg~djpicl~jexfah_hp20$X3$XM$1$h1$qE(3$XE$h1$~I$1$1$\
u2$1$sC(2(3$sN$vI$1$1$e8(3(4(2/ughu~Zfcontep_jadxqooZovXabzalyzdvZZh50$X3$XM$1$h1$qE(3$XE$h1$~I$1\
$1$u2$1$sC(2(3$sN$vI$1$1$e8(3(4(2/qmnhboztqcjugqvWaxngknZzcYypoX10$X3$XM$1$h1$qE(3$XE$h1$~I$1$1$u\
2$1$sC(2(3$sN$vI$1$1$e8(3(4(2/yksaoXefnudYYXmx~mdiwtuXdq20$X3$XM$1$h1$qE(3$XE$h1$~I$1$1$u2$1$sC(2\
(3$sN$vI$1$1$e8(3(4(2/swakfaybYzatuXcpceYezixrH0$X3$XM$1$h1$qE(3$XE$h1$~I$1$1$u2$1$sC(2(3$sN$vI$1\
$1$e8(3(4(2/ximpvqeXjejpnnfqlokbxV0$X3$XM$1$h1$qE(3$XE$h1$~I$1$1$u2$1$sC(2(3$sN$vI$1$1$e8(3(4(2/a\
cZ_dWsfebjsjrtzrojgb80$X3$XM$1$h1$qE(3$XE$h1$~I$1$1$u2$1$sC(2(3$sN$vI$1$1$e8(3(4(2/fibuYqZzzYpbmg\
ncqbhcitpj30$X3$XM$1$h1$qE(3$XE$h1$~I$1$1$u2$1$sC(2(3$sN$vI$1$1$e8(3(4(2/foyzkYbhdp_afYtbWipiXYdp\
nC0$X3$XM$1$h1$qE(3$XE$h1$~I$1$1$u2$1$sC(2(3$sN$vI$1$1$e8(3(4(2/mgmkdqzgxqaZ~diZY10$X3$XM$1$h1$qE\
(3$XE$h1$~I$1$1$u2$1$sC(2(3$sN$vI$1$1$e8(3(4(2/pugpxWmtxpimZZmotZgtmlwevej~sjl40$X3$XM$1$h1$qE(3$\
XE$h1$~I$1$1$u2$1$sC(2(3$sN$vI$1$1$e8(3(4(2/lintxhsixgspqdtvyabwlpumlzmry20$X3$XM$1$h1$qE(3$XE$h1\
$~I$1$1$u2$1$sC(2(3$sN$vI$1$1$e8(3(4(2/egWyf~k~kYvvjekjiYrukcyjvx~pwcbXWzjXnl~pirsnk_ykaXufXfxtsf\
ZYltWyqrrrzXkT0$X3$XM$1$h1$qE(3$XE$h1$~I$1$1$u2$1$sC(2(3$sN$vI$1$1$e8(3(4(2/aWYWzicbcqXoscdufzxra\
nxuJ0$X3$XM$1$h1$c8$h1$sN(2(3$XE$h1$~I$1$1$u2$1$sC(2(3$sN$vI$1$1$e8(3(4(2/rebsc_wWtpvhkgdbytl60$5\
$h1$c5$q5$r5(4/xq~X10$5$h1$c5$q5$r5(4/lgcsjgiasmjw70$5$h1$c5$q5$r5(4/cwbtfihcX~km~eWmbg_svWl40$5$\
h1$c5$q5$r5(4/ecqYqqfoh_waovptXkhjd_mgfXhoraI0$5$h1$c5$q5$r5(4/s_ylnvbWxleqklyhjvn_zcf_hjjXxYxqa~\
oXqmjpeyZycjgWzwkkW20$5$h1$c5$q5$r5(4/meqYlhgelt_WmmaZgfyahZugxmjXXfysXfcgltscctmxyp_bxYXsqrixYvj\
tsujelwkqlX_kr60$5$h1$c5$q5$r5(4/ssrfxuYpuV0$5$h1$c5$q5$r5(4/rcxfu~vZqv_XvfktubrubWYysL2$j1/$i8#0\
(1/$u6#1#0(2/jecfkucWwhitz10$U/eycxasrtsb30$l1/fbtYd_uYtn_XphpuYzYavffqjcT0$l1/fblXiuszkoryohpuYz\
YavffqjcT0$l1/hhngnqiiisrqeXmnt_ergocyjenZZhjsWq10$U/ZXrgnsXWrikfZoatlznXiiYbWteaqvawioXlY~znhF0$\
g2$3$q3$p3(3/klrllutt_jowxyemhe32$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/qX90$U/iZekX\
ej~Z10$U/vmymbXlqjbU0$l1/jpxgvqrsiphk~okseuaWylX40$U/fzsirXltvdaxskobcdrsWZybqvZzw10$U/htvabylsXi\
tzvrxdxzajgpcWYwmcG0$U/gpfaYp_YplcunkyqvoebogkqXraJ0$U/XXez_D0$5$0$7$4$6(4/Zrs_jxldenlradfcYp70$5\
$0$7$4$6(4/of~dkzyWeugpmwj_K0$5$0$7$4$6(4/ornujqgnbgkw30$5$0$7$4$6(4/qdpvsibZYwvtfavtdrlwcgswYWz~\
pnXxcgsacZbqazoA0$5$0$7$4$6(4/pdzswceuqfaXtk~N0$5$0$7$4$6(4/ndtWfxXd_20$5$0$7$4$6(4/oZZcYgX~vr~x3\
0$5$0$7$4$6(4/kwfbdnfqw30$5$0$7$4$6(4/nmsY_aesbgmjiY20$g2$3$q3$p3(3/qusepohbefN0$5$0$7$4$6(4/ta~l\
hXoqpnk10$5$0$7$4$6(4/tpjiqZovigjXWWpXu~ff~kebY20$5$0$7$4$6(4/ha_wasavv10$5$0$7$4$6(4/YdkZxrxYfng\
l_upZ_w61$YP/$X3$i4#0(1$c3$i4#0(1$tH#0(1(2(2/jyiYL0$5$0$7$4$6(4/uexdbdj_p~ptXraqaYumm50$5$0$7$4$6\
(4/zX~_uwI0$5$0$7$4$6(4/gkjusx70$5$0$7$4$6(4/jrZZlO2$1/$tJ$C#0(1(1/$g2$~q2$z2#1#0(2$_2#1#0(2(2$Z3\
$z2#1#0(2$_2#1#0(2(2$pX1#1#0(2(3/nnjjyznrz30$5$0$7$4$6(4/acmZWYnraYkyXjy~~zqe_rsWrixsjvikYmZ~_lqz\
nabeWrwkmfz~c10$5$0$7$4$6(4/_uyZqiavu60$5$0$7$4$6(4/d~dtwaciW_fyt~wjprYwXq32$~2/$~3#0(1/$X3#1$c3#\
1#0(2(2/jmZpm~ns40$5$0$7$4$6(4/kyiow_mvakxYqnir~bd30$5$0$7$4$6(4/llvwncmnnjzduhmiWs_YOB$~2/$px2#0\
(1/$Yv2#1#0(2/$_9/$~2/$~3#0(1/$bB#1#0(2/$lh1#3(1/$tz1#4#3#2#1(4/$te5#5#8#7#4#3#2#6#0#1(9/$me3#9#8\
#7(3/$~h3$wf5#A#9#8#0$ra1#7#A#9#6#5#4#8#2#3#1(A(5$h~3#A#A$yf1#B#A#9#1(4$ra1#9#C#B#8#7#6#A#4#5#3#1\
(B|^#A$zf3$yf1#B#A#9#1(4$yf1#B#A#9#1(4$ra1#9#C#B#8#7#6#A#4#5#3#1(B^$yf1#B#A#9#1(4$Ye3#9#C#B#8#7#6\
#A#4#5#3#1(B^(3^(3(2/hY~jukrijeadnohsxnxWbhW20$5$0$7$4$6(4/_enftdi_10$5$0$7$4$6(4/mddykllgjueptV0\
$5$0$7$4$6(4/rmZzX_mjU0$5$0$7$4$6(4/WnvyyfdguYb_L0$5$0$7$4$6(4/XtfZfYtjvkW70$5$0$7$4$6(4/Zh_tlxxZ\
vveWjYzn50$5$0$7$4$6(4/Xwse~amyZgfZkWYqx~ksxgxmhvovkjYm10$g2$3$q3$p3(3/hukkwutYXwlltXpvf30$5$0$7$\
4$6(4/YxdttgzoWltroqur_kslbgjujay40$5$0$7$4$6(4/jkdbbpYmp60$5$0$7$4$6(4/h_oeiomaWsoWlZtlqaehz30$5\
$0$7$4$6(4/Xt~vYrouo80$5$0$7$4$6(4/fnprba60$5$0$7$4$6(4/hntzzd30$5$0$7$4$6(4/aXlfZaoZgiqYmYWvve_i\
30$5$0$7$4$6(4/wuWWpeavwvpmZqqakmqXucrtipopoqZ20$5$0$7$4$6(4/dblp~Zwqaqyk80$5$0$7$4$6(4/XznWaZkog\
apiWkeyovF0$5$0$7$4$6(4/hn~XoedmwebijgYiWua80$5$0$7$4$6(4/wY~xruffXaYghqltYtjnhZtZqX_WZ~90$5$0$7$\
4$6(4/zWYgoYhbsc_h90$5$0$7$4$6(4/njns_nzlvmZWqhh~t40$5$0$7$4$6(4/uchajlch20$5$0$7$4$6(4/pjjyszehe\
_uXds_zpqiYmjjseqlzZxnjbkjedtZwq~YWZiWmwyhzZgO0$5$0$7$4$6(4/pZdZgsseurxpnhkhlXZ~kieysds20$5$0$7$4\
$6(4/mdZlka_Ym~jZ~Ztsa20$5$0$7$4$6(4/aZihbpes60$5$0$7$4$6(4/amukq_J0$5$0$7$4$6(4/zu~YZajcwzlXciah\
xmD0$5$0$7$4$6(4/m_okzxztXk80$5$0$7$4$6(4/qqwd~_cccrv10$5$0$7$4$6(4/bu_Wtok~mXyo30$l1/X~dfsYD0$5$\
0$7$4$6(4/flh__srment40$5$0$7$4$6(4/kavWqZyhhjkjogsxoooeuchyZYpsG0$5$0$7$4$6(4/k_Xn__joz~mvg_20$5\
$0$7$4$6(4/obXuspods~aw~Wa90$5$0$7$4$6(4/grrb~slftpjyL0$5$0$7$4$6(4/marmz~bqbZs40$5$0$7$4$6(4/aZy\
ndqrbrqA0$5$0$7$4$6(4/YdfwXhowkrA6$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$mX1#3#2#1#0$m1$0%0$i2$0$WI(2(3\
(5/$~H#4#3#2#1$m1$0%0$i2$0$WI(2(3#0(6/$X3$~H#5#4#3#2$m1$0%0$i2$0$WI(2(3#1(6$c2#6#5(2^#0(1$_7#5#4(\
2(2/oaZZ~Xk~Yzca10$5$0$7$4$6(4/xsrqtluetgfjeh20$5$0$7$4$6(4/fvbWdbXosx70$5$0$7$4$6(4/ruvtWvvkqyzk\
ltqx90$5$0$7$4$6(4/jhhrZiondH0$5$0$7$4$6(4/qzim10$5$0$7$4$6(4/ZlpvYnrppfwepWqbaefdjYstZ10$5$0$7$4\
$6(4/ZcmqlcoyZsblYylsY~uucyysiZmiXnlabzXawcwjz30$U/rmkamhk~_G0$5$0$7$4$6(4/b~slWYwjiYbqZxuXXppwof\
vidiq~tdtkydjil20$5$0$7$4$6(4/ncmbWltrgspk10$5$0$7$4$6(4/vpXclWo_jXgftrn_abYc10$5$0$7$4$6(4/bnuWc\
xpt50$U/oYjZrdn~tnjedrX80$U/bzdXm_mqwzdpwynmE0$5$0$7$4$6(4/qlZZpecomWeogudWjJ0$l1/qexcvp_lK0$X3$e\
m6$2$2$dB(3$XE$2$2$xD$XC(4(2/mZptzjdYY_q_fvF0$l1/ygWbsmohyxWobxoiYsf~uo30$l1/mslsyyWmeYtjaecokYxl\
nvocpbxlit10$l1/aYkXuqggkoYkzZbZaxpwwrfcX~pXZM0$l1/uizafYtbk10$l1/tgitlvq60$U/fxcmtWi__Xyytgucovf\
~rfc30$U/rY~knlgmj60$U/YmZmhzeXW10$U/_YbZzsqjourioQ0$U/arzZkYe~kmvmpXgj~W30$U/dZ_vztpcndmtnaqzu22\
$~2/$~3#0(1/$X3#1$c3#1#0(2(2/ovZJ0$5$0$7$4$6(4/pjxqna_ilWjxXxifryizffodqwyYXeqbh24$j1/$X9#0(1/$XA\
#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/lYqcXX60$5$0$7$4$\
6(4/nuxioYyWWz_zncgYmjzaanhml~40$5$0$7$4$6(4/fubcehaWlnsunnoYf~j_fWYiufYj90$5$0$7$4$6(4/mkzqjh_Yc\
Wbvxfw92$j1/$i8#0(1/$u6#1#0(2/p~ybi60$U/ehrhnWjmjbu~eoitZxv~bupwiqrkrltwrgtV0$U/iZulgmteo23$j1/$i\
8#0(1/#1/$u6$s9#2$XK#2$A#2$W2#2#1(2(2(2$bA#2$W2#2#1(2(2$~j2#2$e3#2$p7#2#1(2(2$Y8#2$I#2(1$kN#2(1#0\
(4(3(4$_X2#2#1$~j2#2$e3#2$p7#2#1(2(2$Y8#2$I#2(1$kN#2(1#0(4(3(3(2/us~ybos_~ou10$U/zbacuioD0$5$0$7$\
4$6(4/lpXlWzr10$5$0$7$4$6(4/gp~g~j10$5$0$7$4$6(4/bcwwnakhy20$5$0$7$4$6(4/ftptXbZA0$5$0$7$4$6(4/~y\
tochZufuyxal10$5$0$7$4$6(4/Yjswzly_bYewiZZir_YgmwW10$5$0$7$4$6(4/fq~vYndfrpohb_puvoxhfkdZh60$5$0$\
7$4$6(4/dbllbdw~id10$5$h1$c5$q5$r5(4/gphhzt50$U/p~ybi60$5$h1$c5$q5$r5(4/tvxN0$5$h1$c5$q5$r5(4/wiY\
zdvF0$l1/Zhkymaw10$l1/fhpqlmfucR0$l1/Wrzwulx90$5$0$7$4$6(4/eYYd~bsbnpbepWkeczassj64$j1/$X9#0(1/$X\
A#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/YdaayY24$j1/$X9#\
0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/a~qhzyF4$j\
1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/xcbj\
wptvszhkZcjdtZXogxtv_pgulh~Z_pXkZhun~r_WpyC4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2\
$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/gxX~joov~p54$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(\
2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/ejvjw_uphG4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#\
2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/gntbszo_~i14$j1/$X9#0(1/$XA#1(1/$yA#\
2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/hzvjagkqhG4$j1/$X9#0(1/$XA\
#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/glzksaaqry20$5$0$\
7$4$6(4/Zf~mklai10$5$0$7$4$6(4/Xt~nkrdZmwumXu~lXhyci_bbse~cb50$g2$3$q3$p3(3/vafbWkh~X50$5$0$7$4$6\
(4/wYge_xlzzcrwajfeczfreget10$5$0$7$4$6(4/myiegswy_cXnoelzkgpjkV0$5$0$7$4$6(4/x_e~cqtwpidaZpf~Zkd\
ys40$5$0$7$4$6(4/pwcxqvp~~xtofst10$5$0$7$4$6(4/fwnqqyazoyxusjF0$g2$3$q3$p3(3/dYjda_~dl_Y_60$5$0$7\
$4$6(4/hwxYdWWmqrce~zcpln~lZ~YwbT0$5$0$7$4$6(4/babWwptgll_jdaYylrnofWqae40$5$0$7$4$6(4/~aedZwZasf\
Wu40$g2$3$q3$p3(3/xq~hcsaaWdtcgx~WlqtF0$g2$3$q3$p3(3/mrn_o40$g2$3$q3$p3(3/qcwWgx~_D0$g2$3$q3$p3(3\
/nehowwgY10$U/mcbyypdw50$U/tofieffqY12$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/joaf_lp\
iZt42$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/wkpYebivf30$l1/flbceZaX70$l1/qvkm50$l1/u\
_ofYnh80$l1/ZYo~fhfiltzrE0$l1/pbbpJ0$l1/~akmiZawe70$l1/siYydcpoP0$l1/teXivepoP0$l1/ogXj_u10$l1/bg\
ctYhhahss10$l1/yWqYvzy_fYqw12$YA/$ky1#0(1/$aS#1$mu1#1#0(2(2/lixeim32$YA/$ky1#0(1/$aS#1$mu1#1#0(2(\
2/xchnseb_kfxbq12$WF/$fr1#0(1/$ak1#1#0(2/l_s~obzx70$5$0$7$4$6(4/agqrftC2$j1/$xG#0(1/$YF#1$tC#1$tG\
#1$zG#1#0(2(2(2$yG#1#0(2(3/nagomllygncXbD2$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/qec\
biz90$U/fwXilZfh~sWnhe_huz20$U/fZY~iXXuC2$j1/$i8#0(1/$u6#1#0(2/wgip_firaF2$kG/$yH#0(1/$eI#1#0(2/w\
iYzdvF2$kG/$yH#0(1/$eI#1#0(2/kgdgmiWpvukivyhkd12$kG/$yH#0(1/$eI#1#0(2/agiyoyw72$tm1/$zt1#0(1/$_a2\
#1#0(2/qecbiz90$5$0$7$4$6(4/advobpxz~apYzbiE0$5$0$7$4$6(4/qewvilxWufkjZwjcyr30$5$0$7$4$6(4/Xtjbqf\
tddclb10$U/xWkcfga40$U/juxi_dhnyfl30$U/oe~ybgfpgedz40$U/eljfelYXbkbibnXXWqXvYajtfsemeXZhlL0$U/XeW\
pgYoeea_hqWja_pqvnrC0$U/nnfXYaeuJ0$U/ea_kfl_uotfm10$U/q_XvtasnXnG0$U/Zaujkwjrdgd10$U/qhlWn30$U/hn\
~njfxpupXtrbZbrkzimXsoewlpZgztpqZa~uysynG0$U/tgrhZ~W_~wntWkjZbpmnkyg70$U/bxzzudghhzYZqf~_gfxiYdyW\
rZ~_fkso_pqzduhvbsbdwwR0$5$0$7$4$6(4/y_yd_derahioYjjqQ0$U/e_iY~hpbZw~qfiwhzbpE2$j1/$X9#0(1/$u6$pP\
#1$3$f3#1$e3#1$n6#1$h5#1#0(2(2(2(2$W6$3$o7(2(4$3|$Za2$pP#1$3$f3#1$e3#1$n6#1$h5#1#0(2(2(2(2$W6$3$o\
7(2(4$pP#1$3$f3#1$e3#1$n6#1$h5#1#0(2(2(2(2$W6$3$o7(2(4$3^$pP#1$3$f3#1$e3#1$n6#1$h5#1#0(2(2(2(2$W6\
$3$o7(2(4$qi2^(3(2/gYkqyowdiZumZv30$5$0$7$4$6(4/~Yo~pd_vvbub30$5$0$7$4$6(4/fsfyulatYemagtn80$5$0$\
7$4$6(4/xojrqfztWejec50$5$0$7$4$6(4/xe~agwq~sY_Xjckxzmqygfaocs10$5$0$7$4$6(4/WYptvYys~uWopqiY10$5\
$0$7$4$6(4/u_jn_oxbukWxkioYeXmyvzuxuxqixazeWzklxew_grloilzrvikpaefeoadef10$5$0$7$4$6(4/tckypxkquo\
_XYmjZwYelpl~or_~_kklt~zdrdxvltx_iZfkpgbvXnxuwW~nk30$5$0$7$4$6(4/fnpwmXjqlcpubsgqnbYyXoigxy20$5$0\
$7$4$6(4/WlllwctsbdZYYYsty~lrqez~grdxXfpmk~t10$5$0$7$4$6(4/hnlvzrcngarXroq90$5$0$7$4$6(4/ephvewli\
ox~px60$5$0$7$4$6(4/hnZsmxtszWesgojplyuA0$5$0$7$4$6(4/hltbcbsrmckunwK0$5$0$7$4$6(4/lYeuwpsYwqvWde\
vcsvjgxfnrWYcxrqym40$5$0$7$4$6(4/flZkZncn20$5$0$7$4$6(4/enhrkqunv10$5$0$7$4$6(4/epxnztoipzjr~Wexo\
_l_uhzD0$5$0$7$4$6(4/rijbZhyyZY~wrgcmXbhtif~ipebkcru_xdrj_cXmqXwYyWg_v_wY_qlmpbprn~gYmbhu10$5$0$7\
$4$6(4/aqZxhtyWiazdlqnurgZ~YnszYxZlvqdzseXqqmatpYunoXrik~Ztboykwirh_ZauifqiawflheincocvZthw_csjqt\
YmmejbZh_kepyxvgluodmmou_ckaY10$5$0$7$4$6(4/phtuioYekw~qvXnghwzlmxtabuvvmynbqoE1$YP/$X3$i4#0(1$c3\
$i4#0(1$tH#0(1(2(2/acljppl71$YP/$X3$i4#0(1$c3$i4#0(1$tH#0(1(2(2/dY~nnel21$YP/$X3$i4#0(1$c3$i4#0(1\
$tH#0(1(2(2/jcxZYce41$YP/$X3$i4#0(1$c3$i4#0(1$tH#0(1(2(2/tgitlvq60$5$0$7$4$6(4/bnzizxvqvbYqlxw_z1\
0$5$0$7$4$6(4/rqlrpgm~_d30$5$0$7$4$6(4/WmzWmyebquZw~ryxbU0$5$0$7$4$6(4/nfllb70$5$0$7$4$6(4/cjvZoe\
rYtzzblk_70$5$0$7$4$6(4/Wfh_vxo_qrxdqkk__WrXmwJ0$5$0$7$4$6(4/Znbwky~qmY40$5$0$7$4$6(4/etneXsfeeyi\
10$5$0$7$4$6(4/YnWyxyYnpehfL0$5$0$7$4$6(4/WvyxhZWjk_jkfE0$5$0$7$4$6(4/hnxjZzac_fpgswdvilYXp40$5$0\
$7$4$6(4/axglgkiu~di_zpkchytvjbWcpdlK0$5$0$7$4$6(4/gnprea_20$5$0$7$4$6(4/WycrtoagzbU0$5$0$7$4$6(4\
/suWtvzlwfry50$U/xtscyZghfZF1$_9/$g2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z\
3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$\
B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C\
#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$\
B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$\
B$1$1$C#0(1^#0(3$L#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$L#0(1(2$iF$B$1$1$C#0(1^#0(3$L#0(1(2(2$zC$f1$B$1\
$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C\
#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(6$uH$B$1$\
1$C#0(1^#0(3$L#0(1(2(3/ouWgshfYoub10$5$0$7$4$6(4/jmZpm~ns40$5$0$7$4$6(4/rcaboskhyW_l20$U/bghjZiif\
B0$5$0$7$4$6(4/gmzkespYlgt20$5$0$7$4$6(4/YvmbizZZi10$5$0$7$4$6(4/ycWhhbX20$5$0$7$4$6(4/ba~_vhW~vf\
yXB0$5$0$7$4$6(4/WdoxgjgiZB6$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$\
s3#4(1/$X3$kM#5#4#3#2#1#0(6$mH#5#4#3#2#1#0(6(2/YkdqutbemwymXmn40$5$0$7$4$6(4/ljnY_~16$~2/$~3#0(1/\
$bB#1#0(2/$fL#2#1(2/$mX1#3#2#1#0$m1$0%0$i2$0$WI(2(3(5/$me3$~H#4#3#2#1$m1$0%0$i2$0$WI(2(3#0(6$xc1#\
4#3#2#1$m1$0%0$i2$0$WI(2(3#0(6$js1#4#3#2#1$m1$0%0$i2$0$WI(2(3#0(6(3/$~h3$~H#5#4#3#2$m1$0%0$i2$0$W\
I(2(3#1(6$yf1$~H#6#5#4#3$m1$0%0$i2$0$WI(2(3#2(6$xc1#6#5#4#3$m1$0%0$i2$0$WI(2(3#2(6$js1#6#5#4#3$m1\
$0%0$i2$0$WI(2(3#2(6#1(4$~H#7#6#5#4$m1$0%0$i2$0$WI(2(3#3(6$c2#8#7(2^#1(1||$h~3$~H#5#4#3#2$m1$0%0$\
i2$0$WI(2(3#1(6$~H#5#4#3#2$m1$0%0$i2$0$WI(2(3#1(6$yf1$~H#6#5#4#3$m1$0%0$i2$0$WI(2(3#2(6$xc1#6#5#4\
#3$m1$0%0$i2$0$WI(2(3#2(6$js1#6#5#4#3$m1$0%0$i2$0$WI(2(3#2(6#1(4$~H#7#6#5#4$m1$0%0$i2$0$WI(2(3#3(\
6$c2#8#7(2^#1(1|^$~H#5#4#3#2$m1$0%0$i2$0$WI(2(3#1(6$zf3$yf1$~H#6#5#4#3$m1$0%0$i2$0$WI(2(3#2(6$xc1\
#6#5#4#3$m1$0%0$i2$0$WI(2(3#2(6$js1#6#5#4#3$m1$0%0$i2$0$WI(2(3#2(6#1(4$yf1$~H#6#5#4#3$m1$0%0$i2$0\
$WI(2(3#2(6$xc1#6#5#4#3$m1$0%0$i2$0$WI(2(3#2(6$js1#6#5#4#3$m1$0%0$i2$0$WI(2(3#2(6#1(4$~H#7#6#5#4$\
m1$0%0$i2$0$WI(2(3#3(6$c2#8#7(2^#1(1^$yf1$~H#6#5#4#3$m1$0%0$i2$0$WI(2(3#2(6$xc1#6#5#4#3$m1$0%0$i2\
$0$WI(2(3#2(6$js1#6#5#4#3$m1$0%0$i2$0$WI(2(3#2(6#1(4$~H#7#6#5#4$m1$0%0$i2$0$WI(2(3#3(6$_7#8#7(2^#\
1(1^(3^(3(2/qX93$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/qecbiz93$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$\
nD#2#1#0(3(3/Zmtexipuceuc13$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/hWumdigyn_ipeysvyXxyZcszj90\
$5$0$7$4$6(4/lnnfgstP2$~2/$qT#0(1/$X3#1#0(2/WoZXssM0$5$0$7$4$6(4/bpZcYzgmcihnt70$5$0$7$4$6(4/jokl\
duvpl10$5$0$7$4$6(4/Xiy~kydoiT0$5$0$7$4$6(4/eecuixplp70$U/acgojxpheynvg_20$U/ywymsfXvds10$5$0$7$4\
$6(4/bqvisjusfry50$5$0$7$4$6(4/Xih_znt~eowYfgcW60$5$0$7$4$6(4/fXohragG0$5$0$7$4$6(4/erclj_igjH0$5\
$0$7$4$6(4/vc~bZmc_dxuld20$5$0$7$4$6(4/drmqfqetb_f40$5$0$7$4$6(4/zoeyYhZtC0$5$0$7$4$6(4/jmudytqh1\
0$5$0$7$4$6(4/owxoeU0$5$0$7$4$6(4/qmzxgetG0$5$0$7$4$6(4/oYahWcareqzjhXaznmwawB0$5$0$7$4$6(4/wkzYs\
kemYagXjYhZtqtavkjyjjisxpjw40$5$0$7$4$6(4/fqewauyf~zlomtrwqvs_sciruitbZbiiknYmkkYbj_Wna~fbqffinwr\
zXfakhbvzZjhqqxjxig_qlgR0$5$0$7$4$6(4/jbZqfsrifpjfjnXkqccZwWwbfrlvv_Zgin~ikYcrdjU0$5$0$7$4$6(4/lg\
nmXowlvZ30$5$0$7$4$6(4/ysvruXqs~cWe20$5$0$7$4$6(4/drfYWofpiYjcnsnupoXpWWhszbkWtqndd~haoubWn90$5$0\
$7$4$6(4/Yr~fWqeyapf~kcfrcbZzeefYrbrmnjmuxnZgznfld~oo~fcq50$5$0$7$4$6(4/awWpslffql~ebgshlhrarscXj\
20$5$0$7$4$6(4/fltvlzmT0$5$0$7$4$6(4/scmWvqXd~jYdqqkemepupt_emvjkWF2$~2/$~3#0(1/$X3#1$c3#1#0(2(2/\
tswxtvXqak20$5$0$7$4$6(4/vYfihsm~hank90$5$0$7$4$6(4/hlpn~qntdX10$5$0$7$4$6(4/iXmuoh_Zqm10$5$0$7$4\
$6(4/ZZeuhikXWchi~sWtiZa10$5$0$7$4$6(4/Yl~g~Z_mprgcymnksw_cxtqhrnZ10$5$0$7$4$6(4/gennq_J0$5$0$7$4\
$6(4/tiXYkj_opostjzf60$5$0$7$4$6(4/kktmwuloplZ~pfhnY50$5$0$7$4$6(4/WZYkagkqhG0$5$0$7$4$6(4/yo_lZq\
jdYv~20$5$0$7$4$6(4/zyaxxpZ~ZgalL0$5$0$7$4$6(4/bxlZjtxvmXWeZijydxgldXobc10$5$0$7$4$6(4/epZspZqih1\
0$U/Wehko~kYkzzcutodl53$j1/$X9#0(1/$pl2#1#0(2/$YF#2#1$uu2#2#1#0(3(3/YkWbcR0$5$0$7$4$6(4/Xs~zkxvib\
gZXA0$5$0$7$4$6(4/c~awhmZtC0$5$0$7$4$6(4/bkufiedtyczicoihmyuovpZ_cXWXN0$l1/kqlcrWbhc10$5$0$7$4$6(\
4/jehXZxvw50$5$0$7$4$6(4/ucclwrwrahpqy20$5$0$7$4$6(4/bYvx_locm20$5$0$7$4$6(4/pyyfmZZ40$5$0$7$4$6(\
4/ZcvlsZqv~Xjnqwnk~zS0$5$0$7$4$6(4/YqkggWgsi20$5$0$7$4$6(4/niYZxdzeo_cY10$5$0$7$4$6(4/twylhbY10$5\
$0$7$4$6(4/clYWXsfqyyziYjou40$5$0$7$4$6(4/_oYah~fhr~_eczmrpZaWwslS0$5$0$7$4$6(4/za_fvtyuXYqrmeb~z\
bZd20$5$0$7$4$6(4/~cvZwyZiesrrYaS0$5$0$7$4$6(4/lZhkw_rqp30$5$0$7$4$6(4/ojdevwZmZaktgscypkF0$U/aru\
~vsXwmeiZjjZ_pppuWwdloWZxr30$U/qxbfhwa10$U/beWWoku~iaXvhfyc10$l1/w_dnnrcap10$U/ooasmjzyqXe~hrqdZd\
qldbpnpD0$U/yllcY90$U/unbuxop_m80$U/wwsbiyh_yxxtYzobahcG0$U/zZ~~V0$U/_X~_WWWYe_XWW40$U/knvYb_uno1\
0$U/mntpeYeen10$U/qcWgXduXvaptrvisafsWt~sgvt20$U/YxtYszjYqZus_U0$U/dri~ointbriYWaiuzpensYtWigxgZd\
d20$U/wjtpljWdwvtk10$U/bWvtirqjcbl_ulXgbbyeusruyuYqZfqn80$U/YjroqzfvootyqJ0$U/wlhhhkWxtghux60$U/a\
loXmsWzwtnXA0$U/foqehsyrr20$U/nsbWWjqqou~v_~trhmXlXencZgx_n30$5$h1$c5$q5$r5(4/kaejdepfbi10$5$h1$c\
5$q5$r5(4/csqkaaxcxcXfe10$5$h1$c5$q5$r5(4/bslkflxafZuZmZgi~WA0$5$h1$c5$q5$r5(4/iaaczdjcsoivfdZN0$\
l1/iYapjpoeb20$U/z~zug~fB0$U/_hxdvtaS0$U/zZhdilfu10$U/ulzudlntYf~he_xgmlokguQ0$U/XYkxgzhga~xsieng\
50$U/_wmulzXxmZfcsyYYu80$U/qgbiylcXypZn~bwxo30$U/mq~YrvaYfltkag10$U/Z_XezajWxkyjdc20$U/tcrpfzfuX~\
f_bu10$U/u_yeaojdeWj_rfixc~gyjG0$U/YYar_WwrlzhtuihvzpxynZA0$U/Xa~XtfdZvinopWyavqixhkkksW30$U/brzj\
ygv~rqeZfy~~qXhlvvymjjpwhlxy_gjzZxY_rgkbxtdD0$U/xgmpjokmXmvXops40$U/WZkfoidYoecciW10$U/Ytprsfrjcl\
cnzehhanWaojYvZwavtiN0$U/_gYvhZ~oceWqWnZagfyyayvcxr_wfrC0$U/jkeg_vtoceuxlxM0$U/bjyiioicqrwlvsr_wj\
sXXfkkstikg_H0$5$0$7$4$6(4/gZ_ZvXyA0$5$0$7$4$6(4/fumYerqYiXrpZmjfr60$5$0$7$4$6(4/Yxdkcoh~ZXdgkryg\
gxggduC0$5$0$7$4$6(4/lyntbyfbYixorluqwwidjexybvvkhtulkyi10$5$0$7$4$6(4/aixy~ysiikviU0$5$0$7$4$6(4\
/hlZsy_K0$U/njXd40$U/nmufrzYnndb20$U/iXmmkue30$U/Wvzkhahn60$U/iXimcZhw80$5$0$7$4$6(4/m_YzcgA0$U/a\
cvokiniXww~ZN0$U/aYeiyxwkZmxs_YXj30$l1/amoxiqkehvw~ZN0$l1/aYeiyxwkZmxs_YXj30$l1/pgbbcinrYZywz_ewQ\
0$5$0$7$4$6(4/qtf~N0$5$0$7$4$6(4/XwhimXyvf30$5$0$7$4$6(4/hplaeB0$5$0$7$4$6(4/nqgzoujkmwoZxpN0$5$0\
$7$4$6(4/XynzbpkkpWdtbzcuWybcYptW40$5$0$7$4$6(4/YugeyoYsmlE0$5$0$7$4$6(4/XqpuryobY~kwi40$5$0$7$4$\
6(4/Zjygueej_50$g2$3$q3$p3(3/nWdiphl~snwalbgsgmshmdXuealuqYE0$l1/opX_fgfkWwqkWyWddybYhbkhze_asS0$\
l1/epvtmjhxzWlbgezzelwhdaxekWa80$l1/fldwe~ieoregojagdlwhdaxekWa80$g2$3$q3$p3(3/lsfZo~a_azeaaned_o\
g10$l1/gn_cZrW~xrbteWybgjftmdWwvxijrcnpnWsrs80$l1/czcpn~lrzguvbkmzzxwvgtqnpXeqYfrkasWpiA0$U/zZtlU\
0$U/hpnwnht30$U/bfqlqnonsntfbytanswnfo_okWZxr30$U/XmXfsmulh30$U/eyceeqm~gemfzpaqjrppqbennzpkzcwrb\
quv10$5$0$7$4$6(4/mnxvYorWyunnxphqgwq~zaA2$j1/$i8#0(1/$u6#1#0(2/jmksda_oxF2$j1/$i8#0(1/$u6#1#0(2/\
dWpmqunZtk72$1/$tJ$C#0(1(1/$X3$XM$1$cH#1(1$v2$cH#1(1$b2$cH#1(1$ow1#1#0(2(2(2(3$XE$cH#1(1$~I$1$1$u\
2$1$sC(2(3$lR#1(1$vI$1$1$e8(3(4(2/dkYZtsZyme_spnelG2$1/$tJ$C#0(1(1/$X3$XM$1$cH#1(1$v2$cH#1(1$b2$c\
H#1(1$ow1#1#0(2(2(2(3$XE$cH#1(1$~I$1$1$u2$1$sC(2(3$lR#1(1$vI$1$1$e8(3(4(2/luhdy_~rdiYtxF2$1/$tJ$C\
#0(1(1/$X3$cH#1(1$c3$cH#1(1$ow1#1#0(2(2(2/qaW~ovO4$1/$j1/$tJ$C#1(1(1/$i8#1(1/$u6$wx2#3#2(2$xx2#3#\
2#0#1(4(2/bYzqXmnsqtpZbogi_xxv12$j1/$i8#0(1/$u6#1#0(2/jY~ztodXk74$1/$j1/$tJ$C#1(1(1/$i8#1(1/$u6$w\
x2#3#2(2$xx2#3#2#0#1(4(2/jjlvyW80$l1/iZmugactrgvnqj_y~iypgqmwodtZ10$U/wab_ZhjaizvxguXcn_s~wdYi10$\
U/jovmjviX_yszjzldqjrdvzazjenWhjiXcZisZpbsyq~tuuXzj40$U/etvWvyvXdfbzsiZr~ahalcpN0$U/fytrZ~dhtxg_w\
vqZu_nu_ehraZpjxa20$U/mwlkuylpWosvZvdzuktg_ZgmvusXXkakZrWytegXbqtfjntjnfca20$U/heqsu~gsxXzpesnosZ\
kmnvaaneXj_rfqjhxpfeYelbotgyoveml80$l1/eZwXZD0$l1/dlvWvyvXdfbzsiZr~ahalcpN0$U/eaaw_dYguuWblqe_Wht\
twlzW50$l1/yoqfauqcXgelf40$l1/mZXziB0$l1/qljzyC0$U/exbvjete30$U/oynZZsf~aG0$U/WboefbfukdXXrsndpir\
xents~rr22$j1/$i8#0(1/$u6#1#0(2/tkcXZikZhnhidj70$5$0$7$4$6(4/plzvaf~_pxnzvu10$5$0$7$4$6(4/r_xqfvo\
bnabrlhn_qWuC0$5$0$7$4$6(4/Yakwr_raxpw~qgwiies_j_jbWapqYgho60$5$0$7$4$6(4/rYfd~zwrWaWedecot~bcocs\
qbvyhnxpYgbmmbibWbzyet~YXtjyncZlmqzvxt~WtxjulznexsqvcdZqZpkXggYZmfizyzeoX_uebsH0$5$0$7$4$6(4/Ysqx\
lnnYrdWqXiucyWdn~W~jzrzuXsudZtoXYnqlblilmzlkxuWlltww10$5$0$7$4$6(4/ragdznl_vqWrYibbpsxgiwddxnpXZW\
deWalvgzhkofrmxtrang_ZzehvtWfsmdbvw_azfysntA0$5$0$7$4$6(4/mlb__50$5$0$7$4$6(4/bxjnbZh_ww_hXmchrwv\
cnnmmZevhwYT0$5$0$7$4$6(4/nlZvltgtvv10$5$0$7$4$6(4/qwWYanuuixmpxZd_mZbkcpx70$5$0$7$4$6(4/pmdnuwup\
vWYpftgmt_krjW10$5$0$7$4$6(4/i_Wpekemgdskcg~rWe_zZwthfB0$5$0$7$4$6(4/cdnhXmtfeqrkqxsvfydYgksupzXd\
fpZyc~gs22$1/$tJ$C#0(1(1/$g2$~q2$z2#1#0(2$_2#1#0(2(2$Z3$z2#1#0(2$_2#1#0(2(2$pX1#1#0(2(3/jt~_qigmo\
~WeM2$~2/$~3#0(1/$X3#1$c3#1#0(2(2/Zihft~Wj~80$5$0$7$4$6(4/ca_wWv~cscyXuigqwzbZdaYvgihz~51$_9/$X3$\
tB$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B\
$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B\
$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C\
#0(1^#1(3$L#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1\
(3$L#1(1(2(2(2(3$cI#1(1#0(5^(2$gd1$h2$B$1$1$C#0(1^#0(3$L#0(1(2$g8$h2$B$1$1$C#0(1^#0(3$L#0(1(2$eA$\
B$1$1$C#0(1^#0(3$L#0(1(2(2$cI#0(1(3(2/ZmZ_mZ~40$5$0$7$4$6(4/jp~brWYf22$1/$tJ$C#0(1(1/$g2$f1#1#0(2\
$Z3$z2#1#0(2$_2#1#0(2(2$pX1#1#0(2(3/lpdXZmzh90$5$0$7$4$6(4/bgyfwXxye_zywY92$1/$tJ$C#0(1(1/$g2$f1#\
1#0(2$Z3$z2#1#0(2$_2#1#0(2(2$pX1#1#0(2(3/olxluc_y40$5$0$7$4$6(4/yndl62$1/$tJ$C#0(1(1/$g2$h2#1#0(2\
$~E$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2$wA$f1#1#0(2$a3$f1#1#0(2$s2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2(2(\
2$g3$u4$w4#1#0(2(5$hD$f1#1#0(2$s2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2(2$g3$u4$w4#1#0(2(5$gF$f1#1#0(2$\
iF#1#0(2(2$zC$f1#1#0(2$a3$f1#1#0(2$s2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2(2(2$g3$u4$w4#1#0(2(5(6$uH#1\
#0(2(3/lc~jkpj~~crh~aXZfkzZ22$1/$tJ$C#0(1(1/$g2$rx2$f1#1#0(2$wA$f1#1#0(2$a3$f1#1#0(2$s2$f1#1#0(2$\
Z3$z2#1#0(2$_2#1#0(2(2(2(2$g3$u4$w4#1#0(2(5(2$~E$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2$wA$f1#1#0(2$a3$f\
1#1#0(2$s2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2(2(2$g3$u4$w4#1#0(2(5$hD$f1#1#0(2$s2$f1#1#0(2$Z3$z2#1#0\
(2$_2#1#0(2(2(2$g3$u4$w4#1#0(2(5$gF$f1#1#0(2$iF#1#0(2(2$zC$f1#1#0(2$a3$f1#1#0(2$s2$f1#1#0(2$Z3$z2\
#1#0(2$_2#1#0(2(2(2(2$g3$u4$w4#1#0(2(5(6$uH#1#0(2(3/vafijoevf12$1/$tJ$C#0(1(1/$g2$rx2$f1#1#0(2$wA\
$f1#1#0(2$a3$f1#1#0(2$s2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2(2(2$g3$u4$w4#1#0(2(5(2$~E$f1#1#0(2$Z3$z2\
#1#0(2$_2#1#0(2(2$wA$f1#1#0(2$a3$f1#1#0(2$s2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2(2(2$g3$u4$w4#1#0(2(5\
$hD$f1#1#0(2$s2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2(2$g3$u4$w4#1#0(2(5$gF$f1#1#0(2$iF#1#0(2(2$zC$f1#1\
#0(2$a3$f1#1#0(2$s2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2(2(2$g3$u4$w4#1#0(2(5(6$uH#1#0(2(3/cck_okjdcid\
io_oJ1$_9/$g2$h2$B$1$1$C#0(1^#0(3$a2#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3\
$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a\
2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(\
1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^\
#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2$g3$u4$w4$B$1$1$C#0\
(1^#0(3$a2#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$iF$B$1$1$C#0(1^#0(3$a2#0(1(2(2$zC$f1$B$1$1$C#0\
(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(\
1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5(6$uH$B$1$\
1$C#0(1^#0(3$a2#0(1(2(3/imjo~nqlo21$_9/$g2$h2$B$1$1$C#0(1^#0(3$a2#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$a2\
#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$a2#0\
(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(\
1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(\
3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2\
#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$iF$B$1$1$C#0(1^#0\
(3$a2#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#\
0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#\
0(1^#0(3$a2#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$a2#0(1(2(3/sidpvc31$_9/$g2$h2$B$1$1$C#0(1^#0(3$a2#0(1(2\
$~E$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2$w\
A$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3\
$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1\
(2(5$hD$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(\
1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$\
a2#0(1(2$iF$B$1$1$C#0(1^#0(3$a2#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2\
#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1\
(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$a2#0(1(2(3/jyiYL1$_9/$g2$h2$B\
$1$1$C#0(1^#0(3$a2#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1\
$C#0(1^#0(3$a2#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$\
1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4\
$B$1$1$C#0(1^#0(3$a2#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z\
2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5\
$gF$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$iF$B$1$1$C#0(1^#0(3$a2#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a\
3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2\
$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$a2#0(\
1(2(3/iaqzD0$5$0$7$4$6(4/epvc_jwewzoP0$5$0$7$4$6(4/lyXqlghqt50$5$0$7$4$6(4/awbgdhrlixpujne_j60$5$\
0$7$4$6(4/cbfwzdseE0$5$0$7$4$6(4/avixqlvtC0$5$0$7$4$6(4/kljdy_ZxX50$5$0$7$4$6(4/kn~_neojazXl10$5$\
0$7$4$6(4/olZ_byzsuo_camhofxf_ZkcXtzXgtblw~udsWmpnZsdWetomyihoYB0$5$0$7$4$6(4/pndz~hgufe_i~trwqwh\
v~mWgy_vWbpkxzwdzjcwYaedW_bqqnhhc30$5$0$7$4$6(4/nnlXuxvjpswjw70$5$0$7$4$6(4/crpnipes60$5$0$7$4$6(\
4/hnhnvjl_aG0$5$0$7$4$6(4/hdfdirk~rK0$5$0$7$4$6(4/h~zYhxwzto20$5$0$7$4$6(4/kY~hzzbhihtitcE0$5$0$7\
$4$6(4/evjWZxtbr_C0$5$0$7$4$6(4/eb_mYsZcZxC0$5$0$7$4$6(4/XffymZqk__v10$5$0$7$4$6(4/eaadkcmvswM0$5\
$0$7$4$6(4/fpglXkycxbnljbmXp40$5$0$7$4$6(4/hlzjookvzXlmqrfcY30$5$0$7$4$6(4/Xf_kakhsrbkzrfc~t80$5$\
0$7$4$6(4/vYZtswarfjpiop_ywjlYprfxrprXsXwzwXtdb10$5$0$7$4$6(4/fnhrrrimkcgH0$5$0$7$4$6(4/tkZjZhjrx\
wamwopvilZlxmrc50$5$0$7$4$6(4/vmZiYdmqcbopoomp10$5$0$7$4$6(4/aXafnwqqzxlnoohYncXrdseXtaZhck90$5$0\
$7$4$6(4/usbpci~h60$5$0$7$4$6(4/es~bjZumXirZlrk30$5$0$7$4$6(4/adk~XbWxhttnrjbhmpWjmvvvyht20$5$0$7\
$4$6(4/cvicwZvjZWgy_u_aepqvo10$5$0$7$4$6(4/okobnttx~C0$5$0$7$4$6(4/aZiXoay~sZoYZhufou10$5$0$7$4$6\
(4/bxviXzautveasgoysh20$5$0$7$4$6(4/ZouhhauXwbZoWYZg~XsWqlbpkeY~kqswZwcicvYiiqxeYfkn_yjqL0$5$0$7$\
4$6(4/gicdxsocuvZXfglverkwvadbkYbcdbenfj90$5$0$7$4$6(4/cehYmgwtzk10$5$0$7$4$6(4/hnxjhtbctdtlebwWZ\
ZbbozydZlcteswyppcuqiR0$5$0$7$4$6(4/YkseefcgXcXxyYzl_ulkuscXYalc30$5$0$7$4$6(4/kZxbsrdqs_60$5$0$7\
$4$6(4/cvtl~pY80$5$0$7$4$6(4/zszkxZbZjovq60$5$0$7$4$6(4/tWkt~te_hmzfujowgsY10$5$0$7$4$6(4/jnp_enZ\
lYXshtX_crtu10$5$0$7$4$6(4/salaebWhqtaO0$5$0$7$4$6(4/x_Ymv20$5$0$7$4$6(4/oqkXlYziW~zlcZWhpajtwT0$\
5$0$7$4$6(4/iZyklcc10$5$0$7$4$6(4/bfiXkdh_hkC0$5$0$7$4$6(4/b_sqazp~dpXla10$5$0$7$4$6(4/XkdrclYvab\
bmfaequu30$5$0$7$4$6(4/tagyejxb~Ywz_rlhlJ0$5$0$7$4$6(4/cyhZzqginhm50$5$0$7$4$6(4/kels_yhzrYxwyqtZ\
uik40$5$0$7$4$6(4/en~rkpoxpaYwyzkwhohdiI0$5$0$7$4$6(4/gjXYrwjauywlG0$5$0$7$4$6(4/gidlaurb~jojq~vs\
cpXvwXzphcx20$5$0$7$4$6(4/WgiYztbsdkokkrH0$5$0$7$4$6(4/iXqnX~szW~tgda_iibdjyF0$5$0$7$4$6(4/YXosnj\
_y30$5$0$7$4$6(4/zcxvryWj70$5$0$7$4$6(4/~W_kbkolg40$5$0$7$4$6(4/eiibgblqYlZmz10$5$0$7$4$6(4/ehX__\
uveuyv10$5$0$7$4$6(4/xeiniuyK0$5$0$7$4$6(4/WtzwiwcWpndgrwxWplZXcfG0$5$0$7$4$6(4/uagstodcn20$5$0$7\
$4$6(4/zZrqi20$5$0$7$4$6(4/gnon_dbaso20$5$0$7$4$6(4/frcZkjpfpajax30$5$0$7$4$6(4/~ugxmsxXzuXa80$5$\
0$7$4$6(4/XnltmYqhxurflXhfpmomrvflczpslcgvuif10$5$0$7$4$6(4/a~gZnXqZgWd~baWyvx20$5$0$7$4$6(4/aXqw\
~tyxctndfbXhqejfuz_YwywyjYzhgqfcz10$5$0$7$4$6(4/lgykggyrrjWW10$5$0$7$4$6(4/updnkunkkhfa~ygWdyxbuw\
qrneufYdgggW20$5$0$7$4$6(4/axwgkycuWaznity~_yXm10$5$0$7$4$6(4/vkofwrztl~i20$5$0$7$4$6(4/rgxufa_bu\
nkxrqYlvWpluYA0$5$0$7$4$6(4/cmkhcszptaXvccccXp_30$5$0$7$4$6(4/adlmnvivsxhcZqm80$5$0$7$4$6(4/Zjfxn\
uvrdsuscecy60$U/eXo_crYs40$U/gZlsndYs40$5$0$7$4$6(4/qZvep_oqprdWopv_ll_O0$l1/wWZshZetG0$l1/pprW~r\
Xi20$l1/lldpdnzfvqixYcYikvsW10$l1/hhbc_urA0$l1/usZ~gjehpZeG0$U/vabrXjX~t~_jZZqgteuZu~40$l1/XynjoZ\
mnzXjlsvmgY90$l1/YiXutc_YzeghlcggwifpsfmWuoirhH0$5$h1$c5$q5$r5(4/cszYsbqlC0$l1/XZdinqensjwnvulV0$\
U/mgitrZdgq20$U/d~qbikeyvdaerzznxswhn_vvc10$U/yrWxdQ0$l1/pyyfmZZ40$5$0$7$4$6(4/o_tnhf~aql10$5$0$7\
$4$6(4/kmYmjerimeebjgjxdgwjk60$5$0$7$4$6(4/YkWbcR0$g2$3$q3$p3(3/ykjlpvO0$g2$3$q3$p3(3/xmuzwyqjmam\
~ulbf~fsB0$5$0$7$4$6(4/vewgipwqkue20$g2$3$q3$p3(3/cgxim_A0$U/vofxeqmiiWnthoegpnzXnsX20$U/gdzrbnex\
k30$5$0$7$4$6(4/YZiYhogtkvyc93$j1/$i8#0(1/$1/$u6$s9#2$XK#2$e3#2$p7#2#1(2(2(2$Zu3#2#1(2$~j2#2$e3#2\
$p7#2#1(2(2$Y8#2$I#2(1$kN#2(1$rW1#2$nR#2$vo1#2$wK#2$W2#2#1(2(2(2(2#0(3(4(3(4$_X2#2#1$~j2#2$e3#2$p\
7#2#1(2(2$Y8#2$I#2(1$kN#2(1$rW1#2$nR#2$vo1#2$wK#2$W2#2#1(2(2(2(2#0(3(4(3(3(2/duwlqjxyB3$j1/$i8#0(\
1/$1/$u6$s9#2$XK#2$e3#2$p7#2#1(2(2(2$Zu3#2#1(2$~j2#2$e3#2$p7#2#1(2(2$Y8#2$I#2(1$kN#2(1$rW1#2$nR#2\
$vo1#2$wK#2$W2#2#1(2(2(2(2#0(3(4(3(4$_X2#2#1$~j2#2$e3#2$p7#2#1(2(2$Y8#2$I#2(1$kN#2(1$rW1#2$nR#2$v\
o1#2$wK#2$W2#2#1(2(2(2(2#0(3(4(3(3(2/imjo~nqlo20$5$0$7$4$6(4/xh~vyr70$5$0$7$4$6(4/qnhgzpxw_10$5$0\
$7$4$6(4/atwj_jZpXoepj20$5$0$7$4$6(4/sytxmotrd10$5$0$7$4$6(4/_g~ngrfunT0$5$h1$c5$q5$r5(4/nkemwrob\
jqoix50$5$h1$c5$q5$r5(4/cWknxfl_jZ40$5$h1$c5$q5$r5(4/rgmptqbp10$5$h1$c5$q5$r5(4/sentZox30$5$h1$c5\
$q5$r5(4/jitbthpbjqoix50$5$h1$c5$q5$r5(4/aitwpsojZkZonvxe10$l1/m_yubWxgenp20$5$h1$c5$q5$r5(4/agyX\
df20$l1/sYvrshkqs~djexwqsf~XwtuYzkvjmzik_neanxYgxXcq40$5$0$7$4$6(4/vamuhWpskqdlZnpodvltajwmYatiig\
gtthjZcxXkeWe40$5$0$7$4$6(4/jchseylkWqdmsX10$5$0$7$4$6(4/xeg_edzXylaWgbfmdkrqkocuuqkjuaviXfl10$5$\
0$7$4$6(4/dexeigaebllgg40$5$0$7$4$6(4/gZYfrkzs_XowWvuhufxco10$5$0$7$4$6(4/fzjwpmhsWbaydjjxtkkjn12\
$do3/$nf7#0(1/$jnA#1$rf7#1#0(2(2/jehaxajrdtrutsYxqG0$5$0$7$4$6(4/cxdu_ajlZhgw_ev_T4$j1/$X9#0(1/$X\
A#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/gldxjrO4$j1/$X9#\
0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/gZouesO0$5\
$0$7$4$6(4/wccz~ZltchL0$5$0$7$4$6(4/jn~jppsu~fhx~fnWaztdW_flfkjx30$g2$3$q3$p3(3/rinpilsr70$g2$3$q\
3$p3(3/agidhp40$g2$3$q3$p3(3/xyXdtxnma_74$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4\
#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/b_yYqnwU4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$\
d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/uynfeakfqlaI0$5$0$7$4$6(4/enpXtmcy72$q4/$oW1#0(1/$j\
G#1$wg1#1#0(2(2/f_imiuvpl10$U/fpjsesWm80$U/rvvT0$U/XdxWeqq_xh70$l1/qabcufbWG0$l1/qokruevlg50$l1/W\
lxaYwmhhupE0$l1/gdnzcrYs40$l1/owxoeU0$l1/gjv~imYkyhz10$l1/eZ_dbj_bakz10$l1/lauWWcv~_uY30$l1/hnkes\
ksqkp40$l1/bZetgxkaioh~20$l1/mcg_kme_pg70$l1/enlXwn~J0$l1/fYl~h40$l1/hnhdwn~J0$5$0$7$4$6(4/fhjlvz\
hdm10$5$0$7$4$6(4/lmzjpghejscw20$5$0$7$4$6(4/hrfxee_m50$g2$3$q3$p3(3/wiYzdvF0$U/iZijwvjesWm80$U/l\
yXvvtZkipjwrrB0$U/iurpxmqiXshotpZqlP2$ZC/$mK#0(1/$xF$iR#1$dc1#1$zm1#1#0(2(2(2$sb1#1#0(2(2/xozbnaw\
_edO2$ZC/$mK#0(1/$xF$iR#1$dc1#1$zm1#1#0(2(2(2$sb1#1#0(2(2/uoqdtabWfslrW12$pT/$pW3#0(1/$_s1#1#0(2/\
gubcqg~qb23$j1/$q4/$gM#0(1/$lY4#2#2|$fj5#2#2#2^#2#1^(3(2/YkWbcR3$j1/$q4/$gM#0(1/$lY4#2#2|$fj5#2#2\
#2^#2#1^(3(2/h_tZlmox10$5$0$7$4$6(4/aZXZwluteqppbXar20$5$0$7$4$6(4/uglgdkbnahXYlb_dmlbquzB0$5$0$7\
$4$6(4/XprefW_u60$U/igyutoO0$U/f_djtgZzjxzXxjbD0$U/XZw_~im_eqqwrgZunwjxfwubXutufH0$U/enzjlkZcrfX5\
0$U/vqep_ghawXYotkE0$U/vhZxih10$U/a~zXfx~30$U/xqpfbzhkclC2$~2/$~3#0(1/$X3$c2#1#0(2$_7#1#0(2(2/php\
W~nj20$5$0$7$4$6(4/ypzzzhg~ozasllrmypqXesednptcloZyddiquohuexE0$5$0$7$4$6(4/nopYwkfvskWxYicwanaaY\
iuf10$5$0$7$4$6(4/serjtYlxwtktpaesubuW30$5$0$7$4$6(4/gopijgkdqlvfZqo80$5$0$7$4$6(4/ZexsyXdo30$5$0\
$7$4$6(4/zgczZrhta~xYukgmcYiY20$5$0$7$4$6(4/YovYknxX20$5$0$7$4$6(4/jWfapzvfG0$5$0$7$4$6(4/kW_bgd1\
0$5$0$7$4$6(4/af~djZw20$5$0$7$4$6(4/a_ygwnW_rw_tuzer~szxM0$5$0$7$4$6(4/Waqhht~sqbWampY10$5$0$7$4$\
6(4/dtit_ZrgnvffcdpmZskwbgfU0$5$0$7$4$6(4/mgy~wn_dWldZhagfgxmZX~tiXYdXxynxiB0$5$0$7$4$6(4/aXbot10\
$5$0$7$4$6(4/kddyaaJ0$5$0$7$4$6(4/uwngdcs_izpbdjaWuanlE0$5$0$7$4$6(4/kralA0$5$0$7$4$6(4/dxaooWwdk\
hvhnXts30$5$0$7$4$6(4/Whyasjxohpqd~Yxx10$5$0$7$4$6(4/jmuabWI0$5$0$7$4$6(4/oa~YcglafA0$5$0$7$4$6(4\
/ebYifvj90$5$0$7$4$6(4/glZcYlmvyk_Yzztlsmahj80$5$0$7$4$6(4/umuqjmWgemyyrwE0$5$0$7$4$6(4/WZti_trk_\
huo_gWgYoqYyxycvc~Xm80$5$0$7$4$6(4/ahbgdloovtujmeeuW10$5$0$7$4$6(4/_kZYxWrwmnopp~zd52$_9/$We3#0(1\
/$X3$ov1#1#0(2$mf2#1#0(2(2/qq~rwfhfXrww60$5$0$7$4$6(4/jb~sjz20$5$0$7$4$6(4/fnXtopqZy20$5$0$7$4$6(\
4/_d_yP0$5$0$7$4$6(4/WgwicZzwofZw80$5$0$7$4$6(4/ukjWhtnyqc30$5$0$7$4$6(4/bvjnWYaYzrV0$5$0$7$4$6(4\
/ergzn~fjxybmrZt70$5$0$7$4$6(4/fhwuyxjcbjv80$5$0$7$4$6(4/javZgfW_~ktblciuvv10$5$0$7$4$6(4/vkoiYxb\
psdxdazsmc50$5$0$7$4$6(4/kmdrgruG0$5$0$7$4$6(4/egiy_tkbqk80$5$0$7$4$6(4/eWfqcbeWlvqvzk10$5$0$7$4$\
6(4/ZxZcdybdZ~ttXfnmN0$5$0$7$4$6(4/XnvYvsqXdsk_pe30$5$0$7$4$6(4/sZZlhz20$5$0$7$4$6(4/aagvsgn60$5$\
0$7$4$6(4/daeumxX~jiq~50$5$0$7$4$6(4/WubovvsrZf~Zmjht10$5$0$7$4$6(4/ya~kZazgteml60$5$0$7$4$6(4/cw\
Wrg_qsknW~C0$5$0$7$4$6(4/~osxhtlZawjyhdYgmh_gafxvfavmL0$5$0$7$4$6(4/Ylxzj~sXqan30$5$0$7$4$6(4/Ykz\
ijanWle10$5$0$7$4$6(4/biXxrzy_F0$5$0$7$4$6(4/owspWrtxedcrqe60$5$0$7$4$6(4/gnprmqYm_i60$5$0$7$4$6(\
4/fnxfumlldaYmmgtZjfjkbvwqXctZS0$5$0$7$4$6(4/YwWYjqybWglR0$5$0$7$4$6(4/crzccXZfoV0$5$0$7$4$6(4/wu\
heazWryuaqnO0$5$0$7$4$6(4/bbosW~mvudweC0$5$0$7$4$6(4/ziiZndm_h47$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$\
0/$mX1#4#3#2#1#0(5/$~H#5#4#3#2#1#0(6/$X3$~H#6#5#4#3#2#1(6$c2#7#6(2^#0(1$_7#6#5(2(2/opnbgB2$~2/$~3\
#0(1/$X3$c2#1#0(2$_7#1#0(2(2/fa~msnbmdWltg48$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$0/$mX1#4#3#2#1#0(5/$\
me3$~H#5#4#3#2#1#0(6$xc1#5#4#3#2#1#0(6$js1#5#4#3#2#1#0(6(3/$~H#6#5#4#3#2#1(6/$~h3$yf1$~H#7#6#5#4#\
3#2(6$xc1#7#6#5#4#3#2(6$js1#7#6#5#4#3#2(6#1(4$~H#8#7#6#5#4#3(6$c2#9#8(2^#1(1|$zf3$yf1$~H#7#6#5#4#\
3#2(6$xc1#7#6#5#4#3#2(6$js1#7#6#5#4#3#2(6#1(4$yf1$~H#7#6#5#4#3#2(6$xc1#7#6#5#4#3#2(6$js1#7#6#5#4#\
3#2(6#1(4$~H#8#7#6#5#4#3(6$c2#9#8(2^#1(1^$yf1$~H#7#6#5#4#3#2(6$xc1#7#6#5#4#3#2(6$js1#7#6#5#4#3#2(\
6#1(4$_7#8#7(2^(3(2/xq~X17$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$0/$mX1#4#3#2#1#0(5/$~H#5#4#3#2#1#0(6/$\
X3$~H#6#5#4#3#2#1(6$c2#7#6(2^#0(1$_7#6#5(2(2/qX97$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$0/$mX1#4#3#2#1#\
0(5/$~H#5#4#3#2#1#0(6/$X3$~H#6#5#4#3#2#1(6$c2#7#6(2^#0(1$_7#6#5(2(2/qabYwm10$5$0$7$4$6(4/ZnrzamW_\
eghqi10$5$0$7$4$6(4/cr~gmXeXbrWmXlwug~mu~exzXdyhWubbt_fzsZcujehwo_~iwbvumhxrqgkgljye60$5$0$7$4$6(\
4/j_YazbzwxquB0$l1/zrcqszX10$5$0$7$4$6(4/rcbkcg10$5$0$7$4$6(4/oourwfvfxQ0$5$0$7$4$6(4/vjt_~laWfXH\
0$5$0$7$4$6(4/_wlyryyma~x_X30$5$0$7$4$6(4/higXclWZbghy~20$5$0$7$4$6(4/wmulYyE0$5$0$7$4$6(4/vydqZw\
bh~npuss10$5$0$7$4$6(4/Z~Xnaukcg60$5$0$7$4$6(4/vs~yikkrjvutuX10$5$0$7$4$6(4/jiiXrYbgXeturYll10$5$\
0$7$4$6(4/fihcobtidsntzp10$5$0$7$4$6(4/ywbubpYvZemXnq90$U/wttjl20$U/Wxgpdjnne~YxoWcxfyy20$5$0$7$4\
$6(4/crYjeXaosbwxYZuXvlgmdlrxvdaiybzu~tpkrexqbXcg10$5$0$7$4$6(4/aalpguyppagqYfvmktwheyffjvfhklwcf\
dYaumvzobsacfox_epjsWzgdXxsi~yiaaaqhlxraY~ZqwfXmsmiglqhdyyjhwztyvpvD0$5$0$7$4$6(4/hwsfX~WyrffZtdf\
v10$5$0$7$4$6(4/~osYxZghztn_10$U/bYkqyzZj90$5$0$7$4$6(4/zir_uwxmtwve~j70$5$0$7$4$6(4/fnhXXaandwpe\
ebcplM0$5$0$7$4$6(4/dyhxnzqvvyn10$5$0$7$4$6(4/gcgZpccWiwfzo_60$5$0$7$4$6(4/ewxrcpnxwqtncj~k10$5$0\
$7$4$6(4/WztqgohgnmXhcbYzrraqpB0$5$0$7$4$6(4/uYqvxfakA0$5$0$7$4$6(4/Ws_YjiWk~Zxlxoyp30$5$0$7$4$6(\
4/ZovYwlmYrZ~pijX70$5$0$7$4$6(4/bqfw~urpsXaYenncpsrixabik20$5$0$7$4$6(4/hnx_Wgal50$5$0$7$4$6(4/fi\
X_ahpz_bhmquxqrZlspU0$5$0$7$4$6(4/co__uYwrojC0$5$0$7$4$6(4/lmkliWcfXsztzdeqXWfYQ0$U/eysyvi_nYqpdY\
kz60$U/kWjgpmytahnwy20$U/tWqhecmP0$U/YWklqakzd_b_eXau_cWfupr20$U/wsW~rpbfnyqmXjxywcG0$U/zefrlpwov\
xZcnWwWeccWjmnblzihu~jddgrtvcaqlpynvgdf10$U/ywnchXcwjwkugW~u90$U/YWpjWiqZqW~knrkysidd_obwcb~XF0$U\
/_YonvtZvudckgf10$U/sgcoc_etuaaqfdjhsqnf10$5$h1$c5$q5$r5(4/kydXdylyzXWx40$5$h1$c5$q5$r5(4/lenjkin\
pl_lh10$5$h1$c5$q5$r5(4/pblillh40$l1/fhjrkelA0$l1/hvXaYdolbYjb20$l1/gltw~uopnnjbmnrkb~htfvopYpXco\
yZqmemdllrfvaP0$l1/hnhstqoyopkfnkgqWfgpiwhajrnjXlZbrtjaxaldd10$U/YjYxrlbwcw~ooevtkWjuqprwXedzvjq6\
0$U/kcwX_jiwlidxqjdrsvhbk_evZeC0$U/~W_ctyhyo_kpwgn20$5$0$7$4$6(4/eyheZqr~bvqiskywsuxzud~vjkhlmvqj\
nbmusxusvl_yWcafvuemyfuYxluWzlfWciYuvdsjXeXgtad10$5$0$7$4$6(4/iW_ggdnjshfaWivpotlZyjumiurc~eqtxw_\
XtfXe60$5$0$7$4$6(4/gchXnwXiehfkwm~sgzd__yoagmfhpZzbhdg40$5$h1$c5$q5$r5(4/gnxXa_eM0$U/bslg_wwf80$\
U/vmpWhflYiY30$l1/mic_dqZ50$l1/wwXqbdk20$5$0$7$4$6(4/h_mlwvi40$5$0$7$4$6(4/Ygyizrb10$5$0$7$4$6(4/\
akefjhY20$5$0$7$4$6(4/ZvlaW_nydcqmyhWhhZhynYyhbpvizjodrhmnonoukwdvrn10$5$0$7$4$6(4/ZXbldtdcrvjcxZ\
nXXonviggvsse~sgzkpXrltkjzf20$5$0$7$4$6(4/mpfyskwP0$5$0$7$4$6(4/onboihxa_o10$5$0$7$4$6(4/Wv~zdoW1\
0$5$0$7$4$6(4/loqmdkjgetwB0$5$0$7$4$6(4/biytZyqmxW~oWR0$5$0$7$4$6(4/pylonpiqhslw_dpqjdwjkyZf10$5$\
0$7$4$6(4/fseokWqjrC0$5$0$7$4$6(4/iseutYwgavX10$l1/qnvwzfzWooxtbtp_slpZrmnwnasjjXYqYfpyYeO0$5$0$7\
$4$6(4/nb~gntau80$l1/npdfufjlkYuzZuWzdfdtnrvr~puu~Wjxktx~qhB0$U/gZkW~l10$U/amznlQ2$j1/$i8#0(1/$u6\
#1#0(2/xkZmlarbkYjhgqyeclM0$U/knZijfg10$U/cWpzfvYcujmYsWwYYkwrXA0$U/d~piptp_ym50$U/hXkmoxWZqXacYi\
ncWqou_ZjouwbZomuozthoWdkmllvpvggygtpmwzmcYecpky30$U/qWkcnlYxqniXYhbnkZrcyyxnosddWfhujkwoWg_Zsxal\
dnhhYlhXZdlWcXkyfsduiXjbC0$U/icwohdXb_kuYxeaqoxpYZjbmbuev_qXvX_uXrjgswojdXWubdhweoxjjucbnnWy~swmt\
90$U/dubxseXb_kuYxeaqoxpYZjbmbuev_qXvX_uXrjgswojdXWubdhweoxjjucbnnWy~swmt90$U/dkdcweofrd_h_~lXvrs\
ioknkXYotpYqrgWXfkbppaazWro_bmxkbwyv_vlwqdZxobYdv70$U/jwqqwWteipiWpetshWdobjZZYmW10$U/gkoogjvcarZ\
lxdcpsXqXffvix_ggabnkkkE0$U/f~oslvvykdXXrsndpirxents~rr20$l1/gnfoihxofdnaxf~hkdslWijdhcht_m50$l1/\
~qbXextvnohWxXXvtrWnvjrjfXt40$l1/gxcurruuYkxz_kjvtlyvtsbnyjt_Wbk10$l1/hjrZfawtmiXczuwejiYgjjZp~uz\
p~rv30$U/iXWjkvWXxZC0$l1/efrrowjYeYyiZlZrxs~fWlskrZ90$l1/hl~XuyzYeYyiZlZrxs~fWlskrZ90$U/iZmmZep90\
$l1/fjfadevWjdohn~rfdv~onaeldZyA0$l1/gnZsyb70$U/emnlsraV0$U/hn~jxwndvc_ydfnecudbogkqXraJ0$U/YY_Zu\
toxogjbbXnyYcsfdXadqgfcutj~yctt~tcnub12$j1/$i8#0(1/$u6$1#2|$yf3$1$1#2^$1#1^(3(2/WyhqYt~nczyestyrW\
cwf22$j1/$i8#0(1/$u6$1#2|$yf3$1$1#2^$1#1^(3(2/cmZ~WmeyXoXYfnkvo12$j1/$i8#0(1/$u6#1#0(2/wubXjuxY62\
$j1/$i8#0(1/$u6#1#0(2/Xecknaeg_tn~WyvbZoZ~nkomku42$j1/$i8#0(1/$u6#1#0(2/lulabXuuiohZnwXqnszZdw10$\
5$0$7$4$6(4/hltvtYhjI0$5$0$7$4$6(4/Zqvoytqh10$5$0$7$4$6(4/Z_oZberrXjsi40$5$0$7$4$6(4/vyovbpklWjsi\
40$5$0$7$4$6(4/dzwzeonjsoC0$5$0$7$4$6(4/bhu~wduurXbbcieglc30$5$0$7$4$6(4/adx~obgZhdtihdr10$5$0$7$\
4$6(4/btltpWyzXtbkdlswwmZhP0$5$0$7$4$6(4/osmx_zvfqnzcxvwxyyiZydtYcrnbjycWucrc_zsnamreqfttyrmXY~hd\
aXYXikmzfr10$5$0$7$4$6(4/bpzbgbcXymZrblM0$5$0$7$4$6(4/dvdoqaprbicosbzkdXkT0$5$0$7$4$6(4/dtfrhvzyy\
kwYgrYdc_qnavhsd~zzaxrzbXwW~hhpgcvgYxlgZ_w20$5$0$7$4$6(4/rrjqgymvzaaucqghznxW20$5$0$7$4$6(4/jnhtZ\
vmfvibca_mpYiXXjalzixdhZzwziafrtZpzcqskxvwngiylavsz30$5$0$7$4$6(4/n_oschle_ymZcXgxy50$5$0$7$4$6(4\
/uYlmoqZkgrzfgsin~50$5$0$7$4$6(4/wpvoWzwkZcerwWk~hr~~~zunYucrlxpffXO0$5$0$7$4$6(4/kpbvbilowefoYej\
elmvwzbeiqjfn80$5$0$7$4$6(4/iZagklrallY20$5$0$7$4$6(4/x_tv~jjuZg_etsmzsfoed10$5$0$7$4$6(4/eoknmbo\
YZimozhgxW10$5$0$7$4$6(4/vwhoyyza~zwuuXtakWeopmwqwjmZyX40$5$0$7$4$6(4/jrfdyY~dgpl_dXN2$1/$tJ$C#0(\
1(1/$g2$~q2$z2#1#0(2$_2#1#0(2(2$Z3$z2#1#0(2$_2#1#0(2(2$pX1#1#0(2(3/kpZnddfzujcpxhYWgYF0$5$0$7$4$6\
(4/aXtanjhsbfpntxuZvzn~WrXm~qvYzbguwzvxmuoohmqZYX40$5$0$7$4$6(4/~anozktnls_iWWoparP0$5$0$7$4$6(4/\
YecXnxfuuYlxI0$5$0$7$4$6(4/YugjuWpgfncbeG2$~2/$qT#0(1/$X3#1#0(2/eumfirzpyzu10$U/WrWZigyda92$~2/$q\
T#0(1/$X3#1#0(2/uebxXupxidYyrqtmYia62$~2/$qT#0(1/$X3#1#0(2/tWZxlvncvainYfgsglqiroqsmpcZ_pe12$~2/$\
qT#0(1/$X3#1#0(2/kqlcrWbhc12$~2/$qT#0(1/$X3#1#0(2/nwxWjekzilfWX_dldqhyz42$~2/$qT#0(1/$X3#1#0(2/ye\
XdfjvrWgctsnpdhZi22$~2/$qT#0(1/$X3#1#0(2/nW_yecykgXob30$U/hljrciq10$5$0$7$4$6(4/ZlcigyZrS3$~2/$~3\
#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/e_mryxlobeuvjkmY70$5$0$7$4$6(4/wYwuyW~_mqmkB0$5$0$7$4$6(4/zcl\
y_wpt50$5$0$7$4$6(4/fytncZ~xtraYD0$5$0$7$4$6(4/Z_nrdx_m_YZeb~scqleczYjcioilyiA0$5$0$7$4$6(4/Zhfii\
nYedeXvja~nxyhhpanWepk20$5$0$7$4$6(4/ceslbpzpZjvwqqohXtfh80$5$0$7$4$6(4/vYojlfqA0$5$0$7$4$6(4/Xaq\
ontzmc20$g2$3$q3$p3(3/WysfYctgaT0$g2$3$q3$p3(3/pioiXctgaT0$5$0$7$4$6(4/XbXaijcYeoeo70$5$0$7$4$6(4\
/pjfjox~dhgXyox_qe~usayQ0$5$0$7$4$6(4/zZtlU0$5$0$7$4$6(4/ayreyZmiwx~xYnWnYfvlddXeZhqtnbzzhtwnzWiX\
hvyvnX~fi_qkzx_aetncd~iorndwvo~nvsYoXgiF0$5$0$7$4$6(4/_WokWcatrkogyphdrcrjpmxaaXgZdX20$5$0$7$4$6(\
4/nllnmuZlr_vhdg__df~cZ~40$5$0$7$4$6(4/Wflmz_hoe20$5$0$7$4$6(4/gthnlljjvfy20$5$0$7$4$6(4/Wvwqftbh\
m20$5$0$7$4$6(4/XzqaXbrfS0$5$0$7$4$6(4/or~ZuazYct~px_aezao10$5$0$7$4$6(4/fouei~vyXxfijrf40$5$0$7$\
4$6(4/XmtzXxwYykWvfXwZw30$5$0$7$4$6(4/cpmirWognfvgZx~WtmZ60$5$0$7$4$6(4/jYkqncY~oYcinaxfjezcgviwb\
yibvgXhzC0$5$0$7$4$6(4/cXqXYZkXZ10$5$0$7$4$6(4/_Wgf~_WaXgZ_70$5$0$7$4$6(4/balcbbonzvo_sltxqtqzkcj\
mhrYvnqepxxek20$5$0$7$4$6(4/mmZuoyhnq_se~mxtXcfzwpczeygpF0$5$0$7$4$6(4/kytWyqhYtWnlh_qz20$5$0$7$4\
$6(4/YcpYlYe~cibrfwerjZxWwyxo_~Zzi30$5$0$7$4$6(4/zucosaximeuuWkq50$5$0$7$4$6(4/desqps_42$~2/$~3#0\
(1/$X3$c2#1#0(2$_7#1#0(2(2/agyXdf22$~2/$~3#0(1/$X3$c2#1#0(2$_7#1#0(2(2/acljppl72$~2/$~3#0(1/$X3$c\
2#1#0(2$_7#1#0(2(2/dY~nnel20$5$0$7$4$6(4/a~mZszfkokfflscebjishWayvqxopZjYjnz_dxXWondq_bankppvjbil\
rWrlzoae~zuWYmcxWcajwpgmxpeO0$5$0$7$4$6(4/thnprf_aful_e10$5$0$7$4$6(4/cvcikewyjlksooctaxYikmbca_f\
hYlfxpgnqccpkjhccfYhivrZZwWgyrWqdyejsgfgltvaS0$5$0$7$4$6(4/muWxcgpstZdtoZhfsgwbZXdbsvfitxruqykvYu\
oiaZaldD0$U/e~gzidyla10$U/kwxmjjpxxkk10$U/eXlditafzxs20$5$0$7$4$6(4/YZb~zsu_WA0$5$0$7$4$6(4/zclzf\
ufZvdggtlxjkyjtfh10$5$0$7$4$6(4/Zrlc~qWdiseqeyafvroZWelxbx~ugaqmingp90$5$0$7$4$6(4/dvdorzXedhepts\
y20$5$0$7$4$6(4/pYlbcjwZ~ol_cbjaehihqlje10$5$0$7$4$6(4/cdiby_s~ymyzWqpmWX~mv~iD0$5$0$7$4$6(4/fpnr\
aWnqtwcfkdftXsqZucgkm10$5$0$7$4$6(4/lqghspa~mgdzdvl20$5$0$7$4$6(4/hY_lvgiyo10$l1/sidpvc30$l1/qgyf\
r~tv72$~2/$~3#0(1/$X3#1$c3#1#0(2(2/yo_qxxelzciY~xtsaYmgadenx~Wyoha12$~2/$~3#0(1/$X3#1$c3#1#0(2(2/\
fybuiyoebup12$~2/$~3#0(1/$X3#1$c3#1#0(2(2/awx_erhsinmkA0$l1/jcxZYce40$5$0$7$4$6(4/fmzazujYgiXdwk1\
0$5$0$7$4$6(4/Xrmcolwoa__J0$5$0$7$4$6(4/iXWhi~XdvlsnZcrhpuuqyjqhZxWA0$l1/do_mnzztU0$U/fbYjYzlXkpz\
y_mzyZigrs90$U/fegttgapk_q20$l1/iycXchrmgbhA0$5$h1$c5$q5$r5(4/duwlqjxyB0$5$h1$c5$q5$r5(4/ZemuvxlZ\
_pqptsXtiWrmfp10$5$h1$c5$q5$r5(4/iYaxlqr_cX_djXagjtXZ~ktx~x~__pE0$5$h1$c5$q5$r5(4/ewwmYo~uholXdZp\
xrhkD0$5$h1$c5$q5$r5(4/YkXty~bdbqtpvtcoxwhnmYjK0$5$h1$c5$q5$r5(4/nslhXYqYa30$U/dbxYqWp_huZeiehmjy\
xxcflYlpscpctrhY~H0$U/zcxWcznXwijlj~WzzexzcxuZiZsB0$U/Xghjblco_ewtcuWxZlkA0$U/parlqriP0$U/tlfznrX\
nuZrrabthZk80$U/pWfXhwntfkW~kXYphwZicpxrWZkpezsxbipdd~uvfbXxreplgqZinpdxrshnqpscXZtoyZffXG0$5$0$7\
$4$6(4/hXwiXZhzrkgvbfyi60$5$0$7$4$6(4/iZipagn_h20$5$0$7$4$6(4/fjZaroZa~fifWlZprfXeexvpu~hnbpezplb\
ckib_adzwrtbXu20$5$0$7$4$6(4/hltosfwdhhmhshjWlhtvhuijmrfmpZp60$5$0$7$4$6(4/twhXa_o_tYfF0$5$0$7$4$\
6(4/ZuxmeeejXM0$5$0$7$4$6(4/qpnwrtbhbbbhWroZh20$U/gjzXxhawy_fhqtYiZB0$5$h1$c5$q5$r5(4/lsblYyE0$l1\
/ciyXlzv10$l1/kydy~__byaaw40$5$0$7$4$6(4/gmpwzittjz_mupwwelgofp10$5$0$7$4$6(4/aermjdo_oga14$j1/$X\
9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/htXavmtW\
fkfggC4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1\
#0(4/oWanXz_XYkyXwafn30$U/wcbs_lh20$5$0$7$4$6(4/cXrgsfxyquggfS0$5$0$7$4$6(4/ulb__50$5$0$7$4$6(4/x\
umvsXi~didlj~WYaH0$g2$3$q3$p3(3/tuvvbzmexxrqY~qZ~XwV0$g2$3$q3$p3(3/bynvxodg50$g2$3$q3$p3(3/lY~iks\
pqiW50$g2$3$q3$p3(3/iWpdlZw~lWpqbWwc~bps40$5$0$7$4$6(4/bgxjsqzmge_ibuhdrqifmhynarrrwqt_yhgkZm~ock\
nqkvgpC0$5$0$7$4$6(4/nnbkti90$5$0$7$4$6(4/hwxnvXrjgxnphbxyYzwj20$g2$3$q3$p3(3/jyiYL0$5$0$7$4$6(4/\
wydptlqgada20$5$0$7$4$6(4/nWfsrnWWlrvgyH0$5$0$7$4$6(4/~ebeYoegYrxXjyrnO0$g2$3$q3$p3(3/YqZ~vcl_zYu\
eyiI0$g2$3$q3$p3(3/WkzcihcrZvYt20$g2$3$q3$p3(3/ld~yz~10$g2$3$q3$p3(3/pdrvhWz_90$5$0$7$4$6(4/aWzuz\
vghxvlzdY_p30$5$0$7$4$6(4/ae~rgrfjxuxoetoxgh_qgE0$5$0$7$4$6(4/uerX~~x~Zqh80$5$0$7$4$6(4/kywp_sYop\
_miagrhyg10$U/enxXvqhhz_dteakcYeluvfljkv30$U/ykporZrstA0$U/oyyjcpavr~xczP0$U/jgsn~W12$WF/$vg1#0(1\
/$ak1#1$hY3#1#0(2(2/pofchXXjkuqWy_rYT0$U/iXqkvaytYuesegkYmtjvvqWZodosmthwsec_20$l1/joudbhkcv50$l1\
/eWfexy_L0$l1/ghxa~Yaz20$l1/WqqXbWI0$l1/foaYjYjjt10$l1/smfa_efnZdlxpjYzxY~l70$l1/aqkwrnwulsdM0$l1\
/hmeZaveiryWpexij~30$l1/rkeumrelsZyixdoXk90$l1/lagxzevjfuWod60$l1/WaqXWfvjfuWod60$l1/yawzZwqhsogq\
Winwud10$l1/pw~lcbcoWprzhWw40$l1/WZdohziT0$5$0$7$4$6(4/wkzYx~j~ZunY70$U/tsZdnZitcB0$5$0$7$4$6(4/z\
ywYrgWywI0$5$0$7$4$6(4/Xziyfqy60$5$0$7$4$6(4/~icZkywtyq~k60$5$0$7$4$6(4/aWvtYXzXkg_rYXpvyjxYtqYws\
cY10$l1/sofoXku_mh20$U/tenujowU0$U/dubcqg~qb20$U/wYvjomaX_e20$U/rmopnwsvB0$U/gzgkraYs40$U/qmp~eWo\
lwmZM0$U/oizdbomWczXZl60$U/im_ehwcv10$U/~_WjfvxYiygvYA0$U/cgcnafmiWbdYYjfxvmfn_awWu22$~2/$qT#0(1/\
$X3#1#0(2/n_jseYxgzE0$5$0$7$4$6(4/oewgyysgpqzfy90$5$0$7$4$6(4/Zy~ZdvWkxfY~10$5$0$7$4$6(4/dXxZfe90\
$5$0$7$4$6(4/Yuhhfei~_ZWxoW70$5$0$7$4$6(4/mitZrrkcaokoyagYirziosdhh50$5$0$7$4$6(4/YWpzihhw~Xonojs\
vzdkA0$5$0$7$4$6(4/r_nXxjd_WkM0$5$0$7$4$6(4/sqfhoqctqpYz~dllWqpYq~iH0$5$0$7$4$6(4/_sfimfYyXkXrybk\
n10$5$0$7$4$6(4/uwhzygzhwbmm~Wze_F0$5$0$7$4$6(4/xsahrapmXyspkZok50$5$0$7$4$6(4/a~na_~fxnnciiisYyn\
tm70$5$0$7$4$6(4/joqo_jgekxjwz~f~xfzao_m10$5$0$7$4$6(4/XjXzy~jYjWajrc20$5$0$7$4$6(4/dfabalavtcn20\
$5$0$7$4$6(4/dummq~l30$5$0$7$4$6(4/uYlWwswxjZgydZknlB0$5$0$7$4$6(4/keWxvok~s12$1/$tJ$C#0(1(1/$g2$\
f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2$pX1#1#0(2(3/agXjhY12$~2/$~3#0(1/$X3#1$c3#1#0(2(2/dktalqmawj70$5$0\
$7$4$6(4/o_zu~XcZ~oJ2$1/$tJ$C#0(1(1/$g2$h2#1#0(2$~E$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2$wA$f1#1#0(2$a\
3$f1#1#0(2$s2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2(2(2$g3$u4$w4#1#0(2(5$hD$f1#1#0(2$s2$f1#1#0(2$Z3$z2#\
1#0(2$_2#1#0(2(2(2$g3$u4$w4#1#0(2(5$gF$f1#1#0(2$iF#1#0(2(2$zC$f1#1#0(2$a3$f1#1#0(2$s2$f1#1#0(2$Z3\
$z2#1#0(2$_2#1#0(2(2(2(2$g3$u4$w4#1#0(2(5(6$uH#1#0(2(3/vqzprsuvsqrvktbcyrozxqbejvrynO2$1/$tJ$C#0(\
1(1/$g2$h2#1#0(2$~E$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2$wA$f1#1#0(2$a3$f1#1#0(2$s2$f1#1#0(2$Z3$z2#1#0\
(2$_2#1#0(2(2(2(2$g3$u4$w4#1#0(2(5$hD$f1#1#0(2$s2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2(2$g3$u4$w4#1#0(\
2(5$gF$f1#1#0(2$iF#1#0(2(2$zC$f1#1#0(2$a3$f1#1#0(2$s2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2(2(2$g3$u4$w\
4#1#0(2(5(6$uH#1#0(2(3/wqvey_YwWXpeZXqbtU0$5$0$7$4$6(4/WWzxfXmeXeYmirzorapbgmaYWkvhXiiopmm30$5$0$\
7$4$6(4/gcvWbZWky_~xzvasW20$5$0$7$4$6(4/dnrivhexar~iylV0$5$0$7$4$6(4/bZqijfxWX90$5$0$7$4$6(4/YtYr\
hpvwhiqwmhybYnqdek30$5$0$7$4$6(4/dbrykovxdphrx_hznvmmxvjrtk_ddYxvZebdiaw20$5$0$7$4$6(4/Zztaourmqe\
znxox~uvsnrajZnl40$5$0$7$4$6(4/~w~zhzqzjoWg~nzpbqqw40$5$0$7$4$6(4/eidp_cnyicjyB0$5$0$7$4$6(4/Yaam\
nefxd80$5$0$7$4$6(4/Wf~hwrartL0$5$0$7$4$6(4/hnZcrWYcfpk20$5$0$7$4$6(4/ebgXdx30$5$0$7$4$6(4/ikemdW\
rxeunY30$5$0$7$4$6(4/enxwyaZoemghgeg20$5$0$7$4$6(4/htXosknkgfijbrkvvnth~h~pdim10$5$0$7$4$6(4/htjm\
loWnuytjO0$5$0$7$4$6(4/oentXj~_clhWq20$5$0$7$4$6(4/zalmmmijlh10$5$0$7$4$6(4/_mbiungWuwshmWZ40$5$0\
$7$4$6(4/WdfzWknzXK0$5$0$7$4$6(4/tmeyapXy23$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#\
2#1#0(3/ppnbbbahzinZ10$5$0$7$4$6(4/hrrowmd_advr~XhjbmyhjWWnikl_wxchpomrnoje~hadyqti~_iuu20$5$0$7$\
4$6(4/pkekxgakak20$5$0$7$4$6(4/dYlxndYdv80$5$0$7$4$6(4/jpfdfytW80$5$0$7$4$6(4/ahhlXpy~XhWmjfzcdje\
ajn_ziXehopbmkmlhrjxgf~_lgoezyhisyjcn~eqXtmYylmxuden10$5$0$7$4$6(4/_c~Yvgq10$5$0$7$4$6(4/qyi~nnZc\
wi10$5$0$7$4$6(4/zydiomcenveimepq30$5$0$7$4$6(4/iiojdctnyfkkgek_YhoomyXunbopqF0$5$0$7$4$6(4/nbrzu\
ryokcuXWo~pXk20$5$0$7$4$6(4/gofvgjiv~dxcamWzuyiyfbwdfrWjcitmuchnufjiXzkxnocte~mp_~i~gu_jhvYnlor~o\
dZZobjmcnu_aokoemfcihexqyc_sxfaXgklptU0$5$0$7$4$6(4/p_yZwmgedboqwdaf~uD0$5$0$7$4$6(4/Zrwzgtijw80$\
5$0$7$4$6(4/hlxjizq80$l1/_d_yP0$U/falYv~G0$5$0$7$4$6(4/dzgWwcYahgvbmw20$5$0$7$4$6(4/u_ynphYxdZfom\
N0$5$0$7$4$6(4/lwr_jdpkWxpctky_isvdnfXYndubhJ0$5$0$7$4$6(4/abaisagjauiwm_fkmx~YwxxneZ_rlqXkpacxqi\
WpikvWZe_zlwzcbsuWxpxmqflhsvodvv~rfsiptqYpwaWtfrlfrvx_kqjve50$5$0$7$4$6(4/Zzygnnsyk60$5$0$7$4$6(4\
/eptXfydpicYN0$5$0$7$4$6(4/hnZcZhxzv10$5$0$7$4$6(4/Zplobpspvajhpwcc~Xfwnutukh_Xibalatg_92$j1/$i8#\
0(1/$u6#1#0(2/ygdt~dZYibY~jyyekaepaX_Zgwd_pvXno_vftZ32$j1/$i8#0(1/$u6#1#0(2/eghZl_sopzxmmropaZffl\
vaYvg12$j1/$i8#0(1/$u6#1#0(2/omoZyYb__maXjZeqh~hwevfbqz10$5$0$7$4$6(4/~mbcxcbWXrvob~wuwim60$5$0$7\
$4$6(4/qhdXesF0$5$0$7$4$6(4/hchlrxrkeekuuv_nZvcXmqktu30$U/hgnxwzzvvyuuWzz80$U/vnfuyrzyWZXXbiabtvj\
cXiZgfd70$l1/sxvlpvWiaZjhYWWjfi20$5$0$7$4$6(4/uqYcmWcloq_qdhG0$l1/shfpxnmcfvZ~wvXwtig~wZabWcutqpC\
0$5$0$7$4$6(4/YnojXmXz~otesinrregwWY60$5$0$7$4$6(4/WziZjittkdpgoZzpxeowzg50$5$0$7$4$6(4/WYqrtzWpo\
10$5$0$7$4$6(4/nllnt_yfvmWX40$5$0$7$4$6(4/mgnfnWvYnmuqwygspv_ytWc20$5$0$7$4$6(4/sus~jqfpm80$U/bmZ\
qjYsmicWpG0$U/dalcvdZemjvkZ10$U/jyd~rrecagcY10$U/fxbpm~gWZvYfvfW_sbdpYie_ewY_kfxYvuB0$U/bpZlhyowY\
60$5$0$7$4$6(4/a_onn_flyL0$5$0$7$4$6(4/YxjljwYocyvfyjbv_jmqakdihrkj30$5$0$7$4$6(4/vkezhcvZxnZyoX1\
0$5$0$7$4$6(4/flhnbeYX_eha_qpWbvqwYweiH0$5$0$7$4$6(4/_gyq~~kxYWdppkztv90$l1/jdxXx20$5$0$7$4$6(4/r\
qYgsbqlC0$g2$3$q3$p3(3/acljppl70$g2$3$q3$p3(3/dY~nnel20$U/YfhWdlbg30$U/ajrWrglg30$5$0$7$4$6(4/Zvf\
rWhWsnZ_tofnkhohxpXldltbxenuj70$5$0$7$4$6(4/voq~zdWWpqltntypI0$5$0$7$4$6(4/jslWtfZaYpeeuchC0$5$0$\
7$4$6(4/XjZhXamm~ccegg22$~2/$~3#0(1/$X3#1$c3#1#0(2(2/ggcehY20$5$0$7$4$6(4/zcirafjur_nD0$5$0$7$4$6\
(4/kcqsmwixpyamJ0$U/muvdaYjolfqxYrqflohcuYf10$X3$yO$2$dB(2$XE$2$2$xD$XC(4(2/a_yXevF0$U/fu_rebYsZu\
b__tpweobzar90$U/phfsneafqfdmzzf40$U/xoozlrsuvqmqeqd_pmbsmwkZuteWgF0$l1/khlygvge_A0$X3$yO$2$dB(2$\
XE$2$2$xD$XC(4(2/khlygvge_A0$l1/kbnygvge_A0$X3$yO$2$dB(2$XE$2$2$xD$XC(4(2/lkdnjXaWrvfrpvWo80$X3$y\
O$2$dB(2$XE$2$2$xD$XC(4(2/ZynbtZZcmyeXgwWtqelgzxwj~lZ~kbw~enkpvoA2$j1/$i8#0(1/$u6#1#0(2/auWqfXrYv\
apgb~12$j1/$i8#0(1/$u6#1#0(2/sY~riuXyt42$j1/$i8#0(1/$u6#1#0(2/rsayxfwaplzweYugs~ukZ22$j1/$i8#0(1/\
$u6#1#0(2/jh~XO0$l1/novcvvlZrvhh82$j1/$i8#0(1/$u6#1#0(2/pqp~oWrlszeWzYkzpdlgq22$j1/$i8#0(1/$u6#1#\
0(2/wmvWlzfvYhxvjjY42$j1/$i8#0(1/$u6#1#0(2/fawt~hwoajhtwm42$j1/$i8#0(1/$u6#1#0(2/uYqvxfakA2$j1/$i\
8#0(1/$u6#1#0(2/pafgtuXoogocYcd~aumgqxbdwsZYqwgqo_iW~hw_z12$j1/$i8#0(1/$u6#1#0(2/uoqulrj~pljZZfZ_\
f22$j1/$i8#0(1/$u6#1#0(2/oslrwhgyad_WgtA0$l1/me~ndbijn~~vffeentnkduifx30$l1/uWoYjv_oWsnbm_qyYpjyX\
aexrV0$l1/bYkxidjhZM0$5$0$7$4$6(4/aiWjymaaqjvmyqwYoxr90$l1/zof~ZitkzXWZuiavppvaJ0$l1/cZeiYykuxfvh\
i10$l1/aneykluifrxz20$l1/zkxzcjK0$l1/WXwWqgeeeomvrx70$l1/ZXupgnozfvblqzpyftsYofrgasdWdbdxeXmx40$l\
1/Wjopeebocpv_kfohZwW~G0$l1/WffhkendamwZ~nZrsoZpshiqfpWphw~pya20$l1/dnWWbjWjcwpsnoXtkhdn_c10$U/gl\
tfng~jtccgXqYkzsYtpdeyhicfdeYkmeXm~uxqcnXfjtn50$l1/Yd~icXhYWmI0$l1/yaWkZdevaL0$l1/p_Ygwonkt10$l1/\
azczqqj_mkamdxcbldZryn20$l1/Z~pXWdfpzmecdpqyndZryn20$l1/x_com~qkxrfcorqe90$l1/XuWhksn~rZ10$l1/byr\
iviwd~rfcorqe90$l1/ear~zoW50$5$h1$c5$q5$r5(4/opZqevK0$U/umeadbvpyzu10$U/wubXjuxY60$U/cWo_ymZgZoWd\
zekV0$5$0$7$4$6(4/fsllftmwizafrpua10$5$0$7$4$6(4/dgsogYXempgjXlemmvWXkmnugrw__10$5$0$7$4$6(4/xmZv\
yYtjizpYtrkywwbgC0$5$0$7$4$6(4/lYfXYsjmqj_XuYgzpbypnawL0$5$0$7$4$6(4/zsWy~Zej_50$5$0$7$4$6(4/iXal\
eztoZzY40$5$0$7$4$6(4/cmZ_pZvmuewbYlxfbbkz~WWporZrol10$5$0$7$4$6(4/YxqgYqcqyX_ft_yyulltxcg50$5$0$\
7$4$6(4/glxnzbgrXdz~z~jkg~mcroZykxtwj~kbzcyrvlkjYzo_lkvauXzeqiiXC0$5$0$7$4$6(4/bhh~zpjl80$5$0$7$4\
$6(4/_qfglYjshkvlsWy_ilks30$5$0$7$4$6(4/flZoWbbfne70$5$0$7$4$6(4/~yfmheh50$5$0$7$4$6(4/gpnzokydqd\
wjO0$5$0$7$4$6(4/zwgw~zeZZsey80$U/WokfknjJ0$U/nabZlbXYbqjkxWZZggX_yYZycB0$5$0$7$4$6(4/sYu_fo10$l1\
/iZilYs~E0$l1/iZmyivhE0$l1/hvfhsgv40$l1/ahsttzijkk30$l1/rclgYql70$5$0$7$4$6(4/wqubwoX_R0$5$0$7$4$\
6(4/glZwtmxm20$5$0$7$4$6(4/b~ivastmxig10$5$0$7$4$6(4/ghxwWwebE0$5$0$7$4$6(4/oprqZhp70$X3$~V$h1$c5\
$q5$r5$h1$a3$h1$fG(2$Y6$h1$nP$eP(3$mP$h1$a3$h1$fG(2$q5$r5(4(8$c3$~V$h1$c5$q5$r5$h1$a3$h1$fG(2$Y6$\
h1$nP$eP(3$mP$h1$a3$h1$fG(2$q5$r5(4(8$ym1$h1$c5$q5$r5$h1$c5$Y6$h1$nP$eP(3$mP$h1$a3$h1$fG(2$q5$r5(\
4(8(2(2/tucrlfouaB0$5$0$7$4$6(4/hlXeekdkp90$5$0$7$4$6(4/ghZ_cvvWckh40$5$0$7$4$6(4/egl_fpsyhJ0$5$0\
$7$4$6(4/wawzly50$5$0$7$4$6(4/fxjfvmyw10$5$0$7$4$6(4/cszYsbqlC0$5$0$7$4$6(4/iiwmgWhl_Yn~yfnjdi~q_\
pwcmowchyhhowkjXWkfmpN0$5$0$7$4$6(4/beaXqnYWXlB0$5$0$7$4$6(4/pvjqW80$5$0$7$4$6(4/eeWcxpscpyhYepl1\
0$5$0$7$4$6(4/ghhm~brY10$5$0$7$4$6(4/s_stpji_wvs50$l1/jpvwdimgt~xcp_zX~rffxfXzuqffxlemvcxofhJ0$5$\
0$7$4$6(4/jfxkeQ0$l1/jpdXogkfjljjyyvwmf~ZblXy~ivzaZkZpzshgxl~20$l1/kpvw~dthbkcZv_pjvg20$U/gWdnnzo\
gk~rufXccw~kwYbZWaYbuWxukoXuuxkkfip20$U/ktXkWwdhV0$U/YwbgxudobYz40$U/goewyrxvwzYbF0$U/Welvpfwlxsf\
genlualgpefujt30$U/Wylwhi_yXXoayZpci30$5$0$7$4$6(4/_mixnzsZh10$5$0$7$4$6(4/ajvwhzzofnZigYiduzhavp\
Ycgimemka30$U/XoZuqvcazjztwq12$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/yWvZmmZjZt42$q4\
/$gM#0(1/$jG$1#2|$au9$1$1#2^$1#1^(3(2/kcxtnakhy24$1/$j1/$tJ$C#1(1(1/$i8#1(1/$u6$wx2#3#2(2$xx2#3#2\
#0#1(4(2/tsWbkYfZejZV0$l1/Woyqfxwf_30$l1/XsgtjfYufkprU0$l1/gt_orhZdz20$l1/gltgZycXtH0$l1/~ZWzn90$\
U/fzckexpwXjizskqtmuuyonzllWmq80$U/wh~jliZZXWoqg20$U/vht__xbun_qqg20$U/phnfdgepauuZj~dYvvyfwZjevc\
kbaXlabf70$U/odbl_foefndj~ekstfhtxydWtwht~irfecqvud40$U/zebZaholzqdntobbteWZvmapsi~arahjulpnwdswm\
70$l1/ZnW_XodaoohWxXXvtrWnvjrjfXt40$l1/fZpsshsbabbXaZjdYksxwuZfeqYw~_laA0$l1/ghtaZaZcj~_gwdzZvqqs\
l~naZiwpytYx30$U/gswrut~wc_kfZX_bZxxybwaeoXqhjbiYYzrWbzH0$U/iXauu~yrntfalixwsubh~qbhqaev_fwiv10$l\
1/fnbcijki30$l1/owh_kojR0$l1/da~dZbewfYirpkWkZW_tjuiwkikvgr10$l1/aghwggzrD0$U/~Xe_n~voZnh60$U/Xlk\
slioyaYgdztXvG0$U/afacpwskoiYyWwkXvajh30$U/zX~jce10$U/ziny_~Yu~~vmdugnk_tm10$U/Ztbpckveqzjrwkeyyq\
50$U/oofrXwhdjf60$U/ZycnnYohyc~utzhpWmn_qr~c30$U/n_mxigkxeoeahi~30$5$0$7$4$6(4/adiokZvXowogsi70$5\
$0$7$4$6(4/jflybih40$5$0$7$4$6(4/llhnywdgmzaxiYWYpmicpumrYXbugeeuiwwxistntYjmlkpwjf_g~xbXYwWa_kmi\
skuudc~fZuwk20$5$0$7$4$6(4/YtovgWwnmWgqC0$5$0$7$4$6(4/aWuaW~cYvYlX~rxclaubavt~aQ0$5$0$7$4$6(4/lyi\
fmdctYWgkbzuaidkg~efvirbmxnryjj~fbs30$5$0$7$4$6(4/eppjolpp50$5$0$7$4$6(4/upbnzWekmsvbeijfkyxpmmvp\
bcsse__pyzgbdcvgt_vkyyaqo_XexXqjd_50$5$0$7$4$6(4/pfr_YyqWiav~U0$5$0$7$4$6(4/qjtrlc_YvshWnpovXpina\
rz~_inlwcdcdunyrX40$5$0$7$4$6(4/swikxqupZvgpjYfhkXextr70$5$0$7$4$6(4/Yjbprocigfvch_Z_wqiYloWjYhcl\
h20$5$0$7$4$6(4/~ugWpWznpa70$5$0$7$4$6(4/gpfwWbT1$YP/$X3$i4#0(1$c3$i4#0(1$tH#0(1(2(2/rWZrxashhli1\
0$5$0$7$4$6(4/Wjstfueva12$1/$tJ$C#0(1(1/$g2$~q2$z2#1#0(2$_2#1#0(2(2$Z3$z2#1#0(2$_2#1#0(2(2$pX1#1#\
0(2(3/kff_ozwyhN2$~2/$~3#0(1/$X3#1$c3#1#0(2(2/hidfwt~_srY_pfslWr_aWnsWvXZknlhteixicT0$5$0$7$4$6(4\
/fpfajtuxkqmkB3$~2/$~3#0(1/$1/$X3$XM$v6#0(1#2$v2#2$b2#2#1(2(2(3$XE#2$~I$v6#0(1$1$u2$1$sC(2(3$c3#2\
#1(2$vI$v6#0(1$1$e8(3(4(2/bYvmmbnuhttjZT3$~2/$~3#0(1/$1/$X3$XM$v6#0(1#2$v2#2$b2#2#1(2(2(3$XE#2$~I\
$v6#0(1$1$u2$1$sC(2(3$c3#2#1(2$vI$v6#0(1$1$e8(3(4(2/rmzrmtyehloolqbbjdhakbX33$~2/$~3#0(1/$uD#1$lA\
#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/mqvoxxrnbidnqeO3$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0\
(2(2(2(2(2/$g2#2#1#0(3/keheXhYYrs23$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/\
jyiYL3$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/nkelgdi_B3$~2/$~3#0(1/$uD#1$l\
A#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/XWvtelZ31$_9/$X3$bd2$h2$B$1$1$C#0(1^#0(3$L#0(1(2(1$_g2\
$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$zT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$cU$z2$B$1\
$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#\
0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(\
3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#\
0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(\
3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hU$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#\
0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$kT$f1$B$1$1$C#0(1\
^#0(3$L#0(1(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(\
3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#\
0(3$L#0(1(2(5(2$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#\
0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(4(5$Wh2$f1$B$1$1$\
C#0(1^#0(3$L#0(1(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(\
1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#\
0(1^#0(3$L#0(1(2(5$rh1$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0\
(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2(2$zC$f1$B$1$1$C#\
0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^\
#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(4$X~1$h2$B$1$1\
$C#0(1^#0(3$L#0(1(2$_1$h2$B$1$1$C#0(1^#0(3$L#0(1(2$c8$h2$B$1$1$C#0(1^#0(3$L#0(1(2$zT$f1$B$1$1$C#0\
(1^#0(3$L#0(1(2$cU$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0\
(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L\
#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$zC$f1$B$1$1$C#0(1^#0\
(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L\
#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hU$f1$B$1$1$C#0(1^#0\
(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(\
1(2(2(2$kT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(\
1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2\
(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(2$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#\
0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#\
0(1(2(5(4(5(2(2(2$ng2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$_1$h2$B$1$1$C#0(1^#0(3$L#0(1(2$c8$h2$B$1$1$C#0(\
1^#0(3$L#0(1(2$zT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$cU$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$\
L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#\
0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$\
L#0(1(2(5$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#\
0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$\
L#0(1(2(5$hU$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#\
0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$kT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1\
(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_\
2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(2$hD$f1$B$1$1$C#0(1^#0(3$L#0\
(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(\
2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(4(5(2(2(2$zc2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$~Y2$h2$B$1$1$C#0(\
1^#0(3$L#0(1(2$gf2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$g7$h2$B$1$1$C#0(1^#0(3$L#0(1(2$zT$f1$B$1$1$C#0(1^#\
0(3$L#0(1(2$cU$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L\
#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1\
(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$zC$f1$B$1$1$C#0(1^#0(3$L\
#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1\
(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hU$f1$B$1$1$C#0(1^#0(3$L\
#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(\
2(2$kT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$\
s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g\
3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(2$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(\
2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(\
2(5(4(5(2(2(2(2(7(2/jenmXZenfrpznmWnodauD1$_9/$X3$bd2$h2$B$1$1$C#0(1^#0(3$L#0(1(2(1$_g2$h2$B$1$1$\
C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$zT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$cU$z2$B$1$1$C#0(1^#\
0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L\
#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(\
2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L\
#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(\
2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hU$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L\
#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$kT$f1$B$1$1$C#0(1^#0(3$L#0(\
1(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$\
Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(\
2(5(2$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(\
2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(4(5$Wh2$f1$B$1$1$C#0(1^#0(3\
$L#0(1(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0\
(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L\
#0(1(2(5$rh1$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#\
0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2(2$zC$f1$B$1$1$C#0(1^#0(3$L\
#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1\
(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(4$X~1$h2$B$1$1$C#0(1^#0(\
3$L#0(1(2$_1$h2$B$1$1$C#0(1^#0(3$L#0(1(2$c8$h2$B$1$1$C#0(1^#0(3$L#0(1(2$zT$f1$B$1$1$C#0(1^#0(3$L#\
0(1(2$cU$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2\
$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$\
B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2\
$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$\
B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hU$f1$B$1$1$C#0(1^#0(3$L#0(1(2\
$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$kT\
$f1$B$1$1$C#0(1^#0(3$L#0(1(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$\
B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w\
4$B$1$1$C#0(1^#0(3$L#0(1(2(5(2$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z\
2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(4(\
5(2(2(2$ng2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$_1$h2$B$1$1$C#0(1^#0(3$L#0(1(2$c8$h2$B$1$1$C#0(1^#0(3$L#0\
(1(2$zT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$cU$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$\
wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z\
2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$\
zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z\
2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$\
hU$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B\
$1$1$C#0(1^#0(3$L#0(1(2(2(2$kT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B\
$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#\
0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(2$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1\
$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4\
$B$1$1$C#0(1^#0(3$L#0(1(2(5(4(5(2(2(2$zc2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$~Y2$h2$B$1$1$C#0(1^#0(3$L#0\
(1(2$gf2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$g7$h2$B$1$1$C#0(1^#0(3$L#0(1(2$zT$f1$B$1$1$C#0(1^#0(3$L#0(1(\
2$cU$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$\
f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$\
1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$\
f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$\
1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hU$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$\
f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$kT$f1$\
B$1$1$C#0(1^#0(3$L#0(1(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$\
1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$\
1$1$C#0(1^#0(3$L#0(1(2(5(2$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$\
1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(4(5(2(\
2(2(2(7(2/YupzpqpjypnkWzh_jg~cgcvwci21$_9/$g2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$\
L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1\
(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_\
2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$L#0(1\
(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$\
g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$L#0(1(2$iF$B$1$1$C#0(1^#0(3$L#0(1(2(2$\
zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z\
2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(\
6$uH$B$1$1$C#0(1^#0(3$L#0(1(2(3/tulabwlkzipceyigownvotywj~ZA1$_9/$g2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$\
~E$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1\
$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1\
$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hD$f1\
$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$\
C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$L#0(1(2$iF$B$1$\
1$C#0(1^#0(3$L#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$\
C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$\
1$C#0(1^#0(3$L#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$L#0(1(2(3/yu~nipzZncWWkfibxk11$_9/$g2$h2$B$1$1$C#0(1\
^#0(3$L#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L\
#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0\
(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L\
#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0\
(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$L\
#0(1(2$iF$B$1$1$C#0(1^#0(3$L#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(\
2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2\
$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$L#0(1(2(3/javdcWkcubklqjywwzrZvWY_jvas\
idkYnkiibse_fYndfeXghh~jYugdWvqbahodepft~Xo21$_9/$g2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$~E$f1$B$1$1$C#0(\
1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(\
3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#\
0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(\
3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1\
(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$L#0(1(2$iF$B$1$1$C#0(1^#0(3$L#0\
(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1\
(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0\
(1(2(5(6$uH$B$1$1$C#0(1^#0(3$L#0(1(2(3/Zc~tyhqzvftahedvxqhuydwZrycYvdldpksu32$~2/$~3#0(1/$X3#1$c3\
#1#0(2(2/opvghyjWvxdvY_vXeola20$5$0$7$4$6(4/kltriWcnuZlztaXZah~wghvzWpmevjfkdlgygxzjznviizruredc1\
0$5$0$7$4$6(4/Z~tqcgYXjXsaqyrYse50$5$0$7$4$6(4/qpxgdf_ZjkbteZs~pyi~vehpkb_vqkZ20$5$0$7$4$6(4/njpx\
yvkpugkvbtbkge40$5$0$7$4$6(4/mnphewXerbC0$5$0$7$4$6(4/k~tvheH0$5$0$7$4$6(4/enpzokl_qxylz50$5$0$7$\
4$6(4/llfjbsupjeuXswfjmrpv~cftzkYunmxbzgwgyzWw~j50$5$0$7$4$6(4/ddlbyxutlsl10$5$0$7$4$6(4/~ulctzZj\
WWnn10$5$0$7$4$6(4/jrfaivbtsaovjeony~ziwyxbvi~nrlbzXcxekdqhvgncbzk17$~2/$~3#0(1/$bB#1#0(2/$1/$vn1\
#3#2#1#0(4/$zz1#4#3#2#1$rV#4#3#2#1#0(5(5/$1/$X3$oZ2#6#5#4#3$rV#6#5#4#3#2(5#1$t2$1$1$1$f6$1$r6(2#0\
$nh1#6#5#4#3#2(5(6(7$pZ2#6#5#4#3$rV#6#5#4#3#2(5#1$t2$1$1$1$f6$1$r6(2#0$nh1#6#5#4#3#2(5(6(7(2/roqj\
e_scim_gwbX_52$~2/$~3#0(1/$X3$c2#1#0(2$_7#1#0(2(2/lqvfkgWhlxZmjlYxhjyhQ0$5$0$7$4$6(4/a~qcyYXssZnv\
v~zK0$5$0$7$4$6(4/mfpfiy60$5$0$7$4$6(4/anjgt_dusZYscuembr~gWoO0$5$0$7$4$6(4/xeciZo_vZq20$5$0$7$4$\
6(4/fY~czvounidkibW_XlU0$5$0$7$4$6(4/ga_bwpdlaYjXXmpng10$5$0$7$4$6(4/k_tlzpZXxipxjyT0$5$0$7$4$6(4\
/aa~quWyxbgpmoi_j_azZojwWtauZlzkvl_fxs20$g2$3$q3$p3(3/lyspbsqozcWx_70$5$0$7$4$6(4/guWucrqiiob10$g\
2$3$q3$p3(3/jm_oWZctuYam~efdjZx_uxorkct_oqW40$5$0$7$4$6(4/jwcmqZx~n_msxbWa_~yWzvnW_piYy60$5$0$7$4\
$6(4/fyxksYjczxyh_fqWWo50$5$0$7$4$6(4/Zkiyiqoecjr~s~xWiZXbxiv80$5$0$7$4$6(4/hapz_tsWho10$5$0$7$4$\
6(4/soadZxdfjujpfwrlyeM2$~2/$~3#0(1/$X3$c2#1#0(2$_7#1#0(2(2/xYwgubeYeciuic20$5$0$7$4$6(4/bxgx~rio\
yYlodd70$5$0$7$4$6(4/mch~krYD0$5$0$7$4$6(4/qn~_vWzm10$5$0$7$4$6(4/Zlcx~wgtlrdlmxfjmXwWqtgkZ60$5$0\
$7$4$6(4/suWyyo~Zd_Wv90$5$0$7$4$6(4/qjvkwp90$5$0$7$4$6(4/avsZZddg_XmWzZ~tYlfrmkewzmL0$5$0$7$4$6(4\
/WffclYezZvXd30$5$0$7$4$6(4/qgdjnlrWlihquthztedr10$5$0$7$4$6(4/pZtuZmet_snrvaY30$5$0$7$4$6(4/dq~c\
ZrofslacngtosYjgpiderxe10$5$0$7$4$6(4/nftbdglpfvn40$5$0$7$4$6(4/XalurnbrpeaWgqWqXZZatfA0$5$0$7$4$\
6(4/hYlmX~yor10$5$0$7$4$6(4/ZWutfueva10$5$0$7$4$6(4/w_tjX_aJ0$5$0$7$4$6(4/ZcWjjeyxukcV0$5$0$7$4$6\
(4/ZnWramcYYT0$5$0$7$4$6(4/ayyxwfnsvrx10$5$0$7$4$6(4/hkunxtgdpWj~Wgzgz10$5$0$7$4$6(4/WhXzvq60$5$0\
$7$4$6(4/dfiraepprghcyhYF0$5$0$7$4$6(4/kgnlnmltw63$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/sWZs\
qWdbkWY_YzvxcZgcZd73$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/lsblYyE0$5$0$7$4$6(4/vcrpopfpXutob\
cYefl~y50$5$0$7$4$6(4/pnvqeym~10$5$0$7$4$6(4/~_nnsbqlYI0$5$0$7$4$6(4/XvsjhhXhdxplXeboc10$5$0$7$4$\
6(4/eptjrdxgn~cZkte_j60$5$0$7$4$6(4/dlellwnwibz_d10$5$0$7$4$6(4/epjpfkXfmhpsYYfXYZbgl10$5$0$7$4$6\
(4/zmysfXmlgspazYte40$5$0$7$4$6(4/Ypj_bXXlojxzytkz~jnZkit62$q4/$gM#0(1/$jG#1#0(2/qbhzxgpndH2$q4/$\
gM#0(1/$jG#1#0(2/nbtzWwondH0$U/iwWkyxkwA0$l1/eaqs~YYXxbhA0$5$h1$c5$q5$r5(4/lpdnbtwbjYloy~xtdxaoff\
lemigksgxXijadoerhtrXv~n10$U/mycWkvkkh_yhWueW~XXjuhknYZban20$U/cpp~adbpfne10$U/_sjpzfsryjWWaiclcc\
_ZfsobjYkfsjzltzsm50$U/iXuywsYqritzjbYzZlpdylvhxbtqnqpg60$5$0$7$4$6(4/hjbvqitoxG0$5$0$7$4$6(4/hlt\
zmuWYpc60$5$0$7$4$6(4/fofZlswkyfkjnh50$5$0$7$4$6(4/nbvYbW20$5$0$7$4$6(4/ewcyXpXX_erkwr50$5$0$7$4$\
6(4/arfrx_uXffqvofxyar~~pbWZs60$5$0$7$4$6(4/ZlxziZ~v_yY40$5$0$7$4$6(4/iZygXcqepe10$5$0$7$4$6(4/zv\
s~Yw_30$5$0$7$4$6(4/z_dXvxth20$5$0$7$4$6(4/lsluepmXtahnk~qk10$5$0$7$4$6(4/bvfblYdccrurhB0$5$0$7$4\
$6(4/b_YYslfoiT0$U/jwlrifWYeXB0$5$0$7$4$6(4/_ydiklai10$5$0$7$4$6(4/qgdXupH0$5$0$7$4$6(4/eeWaucm_i\
omdiZxWxC0$5$0$7$4$6(4/co_bdwnltpkZpkiwukXZWrgnihhqvtbkhsgbcxaYzeryytwiddhj~bjgneemajbpqnWyccxv22\
$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/kgttvsnK2$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2\
(2(2$yG#1#0(2(3/xWaafyhkyggogvbkysfcr10$5$h1$c5$q5$r5(4/lkerZdd10$5$0$7$4$6(4/cawalo10$5$0$7$4$6(\
4/gltXmqxsxvzjefaibYynnkfoX~srgsdYfxfzN0$5$0$7$4$6(4/enlftpqrhhfnhyglj40$5$0$7$4$6(4/hdxamWduJ0$5\
$0$7$4$6(4/ephbuepXdlv_ihvdhplxWbnYwbrinuXYrnxqfP0$5$0$7$4$6(4/glpXXkwbirZW~hqapuB0$5$0$7$4$6(4/o\
nfW~54$WF/$vg1#0(1/$rp1#1(1/$op1#2$tk1#2$co1#2$cn1#2#1(2(2(2$qq1#2$qp1#2$Wp1#2$~q1#2#0(2(2(2(2(3/\
$uq1#3#2#1#0(4/YdaayY24$WF/$vg1#0(1/$rp1#1(1/$op1#2$tk1#2$co1#2$cn1#2#1(2(2(2$qq1#2$qp1#2$Wp1#2$~\
q1#2#0(2(2(2(2(3/$uq1#3#2#1#0(4/pmYpsW~lyWkL4$WF/$vg1#0(1/$rp1#1(1/$op1#2$tk1#2$co1#2$cn1#2#1(2(2\
(2$qq1#2$qp1#2$Wp1#2$~q1#2#0(2(2(2(2(3/$uq1#3#2#1#0(4/aoZbYahYdWqYYyshzopsZXwk14$WF/$vg1#0(1/$rp1\
#1(1/$op1#2$tk1#2$co1#2$cn1#2#1(2(2(2$qq1#2$qp1#2$Wp1#2$~q1#2#0(2(2(2(2(3/$uq1#3#2#1#0(4/hno~ijWk\
wp54$WF/$vg1#0(1/$rp1#1(1/$op1#2$tk1#2$co1#2$cn1#2#1(2(2(2$qq1#2$qp1#2$Wp1#2$~q1#2#0(2(2(2(2(3/$u\
q1#3#2#1#0(4/dqaXZsumXurpYzjytWfh14$WF/$vg1#0(1/$rp1#1(1/$op1#2$tk1#2$co1#2$cn1#2#1(2(2(2$qq1#2$q\
p1#2$Wp1#2$~q1#2#0(2(2(2(2(3/$uq1#3#2#1#0(4/ZzytXtutX52$1/$1/$X3$XM$1$cH$a1$1$1$1$_C$1$1$mD$1$kD$\
1$hA(2(2(3#1$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1$c8$cH$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#1\
$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1$lR$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#1$M$1$1$1$p8$1$h\
B(2#0$m1$1%1$q8%1(1(3(6(6(1(2(3$XE$cH$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#1$M$1$1$1$p8$1$hB(2#0$m1\
$1%1$q8%1(1(3(6(6(1$~I$1$1$u2$1$sC(2(3$lR$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#1$M$1$1$1$p8$1$hB(2#\
0$m1$1%1$q8%1(1(3(6(6(1$vI$1$1$e8(3(4(2/jcwofeiyYpujcrmtc32$1/$1/$X3$XM$1$cH$a1$1$1$1$_C$1$1$mD$1\
$kD$1$hA(2(2(3#1$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1$c8$cH$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2\
(3#1$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1$lR$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#1$M$1$1$1$p8\
$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1(2(3$XE$cH$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#1$M$1$1$1$p8$1$hB(2#\
0$m1$1%1$q8%1(1(3(6(6(1$~I$1$1$u2$1$sC(2(3$lR$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#1$M$1$1$1$p8$1$h\
B(2#0$m1$1%1$q8%1(1(3(6(6(1$vI$1$1$e8(3(4(2/Yugisyox_Wcs22$1/$1/$X3$XM$1$cH$a1$1$1$1$_C$1$1$mD$1$\
kD$1$hA(2(2(3#1$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1$c8$cH$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(\
3#1$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1$lR$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#1$M$1$1$1$p8$\
1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1(2(3$XE$cH$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#1$M$1$1$1$p8$1$hB(2#0\
$m1$1%1$q8%1(1(3(6(6(1$~I$1$1$u2$1$sC(2(3$lR$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#1$M$1$1$1$p8$1$hB\
(2#0$m1$1%1$q8%1(1(3(6(6(1$vI$1$1$e8(3(4(2/Z_ikipetanZD2$1/$1/$X3$XM$1$cH$a1$1$1$1$_C$1$1$mD$1$kD\
$1$hA(2(2(3#1$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1$c8$cH$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#\
1$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1$lR$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#1$M$1$1$1$p8$1$\
hB(2#0$m1$1%1$q8%1(1(3(6(6(1(2(3$XE$cH$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#1$M$1$1$1$p8$1$hB(2#0$m\
1$1%1$q8%1(1(3(6(6(1$~I$1$1$u2$1$sC(2(3$lR$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#1$M$1$1$1$p8$1$hB(2\
#0$m1$1%1$q8%1(1(3(6(6(1$vI$1$1$e8(3(4(2/kakXpqcX_bczlZcK2$1/$1/$X3$XM$1$cH$a1$1$1$1$_C$1$1$mD$1$\
kD$1$hA(2(2(3#1$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1$c8$cH$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(\
3#1$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1$lR$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#1$M$1$1$1$p8$\
1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1(2(3$XE$cH$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#1$M$1$1$1$p8$1$hB(2#0\
$m1$1%1$q8%1(1(3(6(6(1$~I$1$1$u2$1$sC(2(3$lR$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#1$M$1$1$1$p8$1$hB\
(2#0$m1$1%1$q8%1(1(3(6(6(1$vI$1$1$e8(3(4(2/Y_dqneXvds14$j1/$i8#0(1/$XK#1$e3#1$p7#1#0(2(2(2/$1/$u6\
$s9#3$y9#3#3$e3#3$p7#3#2(2(2$s1#3$ag1#3$W2#3#2(2(2(2$~7#3$e3#3$p7#3#2(2(2(2(5$bx2#3#3$W2#3#2(2$ag\
1#3$W2#3#2(2(2$~7#3$e3#3$p7#3#2(2(2(2(5$zZ3$XK#3$e3#3$p7#3#2(2(2(2$y9#3#3$e3#3$p7#3#2(2(2$s1#3$ag\
1#3$W2#3#2(2(2(2$~7#3$e3#3$p7#3#2(2(2(2(5$y9#3#3$e3#3$p7#3#2(2(2$s1#3$ag1#3$W2#3#2(2(2(2$~7#3$e3#\
3$p7#3#2(2(2(2(5$cm3$XK#3$e3#3$p7#3#2(2(2(2$y9#3#3$e3#3$p7#3#2(2(2$s1#3$ag1#3$W2#3#2(2(2(2$~7#3$e\
3#3$p7#3#2(2(2(2(5$ps5#3$e3#3$p7#3#2(2(2#3$e3#3$p7#3#2(2(2$~7#3$e3#3$p7#3#2(2(2(2#3$s1#3$ag1#3$W2\
#3#2(2(2(2$~7#3$e3#3$p7#3#2(2(2(2$~7#3$e3#3$p7#3#2(2(2(2$mw4#3#2#3$ag1#3$W2#3#2(2(2$~7#3$e3#3$p7#\
3#2(2(2(2(5(A(3$r8$XK#3$e3#3$p7#3#2(2(2(2$1$XK#3$e3#3$p7#3#2(2(2(2$ZA$XK#3$e3#3$p7#3#2(2(2(2$1$os\
5#3$e3#3$p7#3#2(2(2#3$e3#3$p7#3#2(2(2$~7#3$e3#3$p7#3#2(2(2(2$nw4#3#2(2(6(3#1#0(6$pI$y9#3#3$e3#3$p\
7#3#2(2(2$s1#3$ag1#3$W2#3#2(2(2(2$~7#3$e3#3$p7#3#2(2(2(2(5$li3#3#3$e3#3$p7#3#2(2(2$s1#3$ag1#3$W2#\
3#2(2(2(2$~7#3$e3#3$p7#3#2(2(2(2(5(2(6(4$_X2#3#2$zZ3$XK#3$e3#3$p7#3#2(2(2(2$y9#3#3$e3#3$p7#3#2(2(\
2$s1#3$ag1#3$W2#3#2(2(2(2$~7#3$e3#3$p7#3#2(2(2(2(5$y9#3#3$e3#3$p7#3#2(2(2$s1#3$ag1#3$W2#3#2(2(2(2\
$~7#3$e3#3$p7#3#2(2(2(2(5$cm3$XK#3$e3#3$p7#3#2(2(2(2$y9#3#3$e3#3$p7#3#2(2(2$s1#3$ag1#3$W2#3#2(2(2\
(2$~7#3$e3#3$p7#3#2(2(2(2(5$ps5#3$e3#3$p7#3#2(2(2#3$e3#3$p7#3#2(2(2$~7#3$e3#3$p7#3#2(2(2(2#3$s1#3\
$ag1#3$W2#3#2(2(2(2$~7#3$e3#3$p7#3#2(2(2(2$~7#3$e3#3$p7#3#2(2(2(2$mw4#3#2#3$ag1#3$W2#3#2(2(2$~7#3\
$e3#3$p7#3#2(2(2(2(5(A(3$r8$XK#3$e3#3$p7#3#2(2(2(2$1$XK#3$e3#3$p7#3#2(2(2(2$ZA$XK#3$e3#3$p7#3#2(2\
(2(2$1$os5#3$e3#3$p7#3#2(2(2#3$e3#3$p7#3#2(2(2$~7#3$e3#3$p7#3#2(2(2(2$nw4#3#2(2(6(3#1#0(6$pI$y9#3\
#3$e3#3$p7#3#2(2(2$s1#3$ag1#3$W2#3#2(2(2(2$~7#3$e3#3$p7#3#2(2(2(2(5$li3#3#3$e3#3$p7#3#2(2(2$s1#3$\
ag1#3$W2#3#2(2(2(2$~7#3$e3#3$p7#3#2(2(2(2(5(2(6(3(2/otvT0$l1/lcWwxxojyL0$U/YpcmgXG0$5$0$7$4$6(4/z\
Xtc_tW50$5$0$7$4$6(4/_n_pWpW44$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#\
2#0(2(2(2(2(3/$aB#3#2#1#0(4/hlxvz~Wxi24$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2\
$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/~wtdvwYfjpsqWWiC4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(\
2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/zwvfwzfjqy~jJ0$5$0$7$4$6(4/_qybef_kambeikqquu\
20$5$0$7$4$6(4/gn~nxshjZmrwkqa60$5$0$7$4$6(4/zwdovbWqeZjw70$5$0$7$4$6(4/YbYYWicjjtlq~q10$5$0$7$4$\
6(4/kaaXkXXcj80$5$0$7$4$6(4/aiXmZfgxWur~picqksYZilwxdbdauy~qblZsltYrckpauy_yzducZlfb_h_G0$5$0$7$4\
$6(4/goaotbf~whdkhfbwhdaduguhzacdywWebWWmjhbkhvukdguhdrbXjpedxvp40$5$0$7$4$6(4/ohvrpgrZh90$g2$3$q\
3$p3(3/jqaszhnWZbYX10$g2$3$q3$p3(3/qizsWzlnyah_ezZXbbmljpzs10$g2$3$q3$p3(3/iYeytyjgyywqvqzXQ0$g2$\
3$q3$p3(3/myiegswy_cXnoelzkgpjkV0$5$0$7$4$6(4/hsbgswfksecd60$5$0$7$4$6(4/ofzoq~M0$5$0$7$4$6(4/xit\
Xlspc10$5$0$7$4$6(4/csrs_modnhotJ0$5$0$7$4$6(4/ol~zYda80$g2$3$q3$p3(3/tuk_ectxlhpauo10$U/tzd~g~S0\
$U/_jl_r_v10$U/qYfpoX_nydjh50$U/omksdazfhdjid20$l1/fo_WqXq~WZim_gzM0$l1/Zqqowm_vYyeirYaziq_G0$l1/\
lemeWWWwg~anznct70$l1/jlXw30$l1/bajWbXhdC0$l1/ckxmZjF0$l1/dXXlneffhhjqYh40$l1/w_juZemguZqF0$l1/jW\
fapzvfG0$l1/jpXZdL0$5$0$7$4$6(4/fltryxsproqdnXhk_lns13$q4/$ll2#0(1/$Zq3#1$qo3#1$uW4#1$Zj2#1$ej2#1\
$es1#1$iv1#1#0(2(2(2(2(2(2(2/$yh3#2$es1#2$iv1#2#1(2(2#0(3/Wa~lWWgbpa_flfgthegolxcuWohnlebwroqyXhY\
rYazteoZyjXwtydo~W12$q4/$ll2#0(1/$jG$aw2#1$sP#1$am1#1$Yl1#1$es1#1$iv1#1#0(2(2(2(2(2(2$zj5#1$wg1#1\
$es1#1$iv1#1#0(2(2(2(2(2/jmuabWI3$q4/$ll2#0(1/$Zq3#1$qo3#1$uW4#1$Zj2#1$ej2#1$es1#1$iv1#1#0(2(2(2(\
2(2(2(2/$yh3#2$es1#2$iv1#2#1(2(2#0(3/sgXxlksbe60$5$0$7$4$6(4/eyxbYtmcrXldftuz_hYouocZWuvlg10$5$0$\
7$4$6(4/g~fpeedbspu_evdvhydycmzo20$5$0$7$4$6(4/eppbknWmmhuyvnZt20$5$0$7$4$6(4/ucxsZmexqvkgzpjpbXs\
xK3$q4/$ll2#0(1/$Zq3#1$qo3#1$uW4#1$Zj2#1$ej2#1$es1#1$iv1#1#0(2(2(2(2(2(2(2/$yh3#2$es1#2$iv1#2#1(2\
(2#0(3/egykglzm30$5$0$7$4$6(4/gnpnqusbx_tg60$5$0$7$4$6(4/nlphdmcwxaWt~uhdt_10$5$0$7$4$6(4/enlrYZp\
tedYskk_gcczeiknp60$5$0$7$4$6(4/iXyty~sYWbfelmigpe80$5$0$7$4$6(4/bZlphxkm_yhwnsZicj_ehgrjuynasosm\
i~Xiqk_vj70$5$0$7$4$6(4/Zhvumgavu60$5$0$7$4$6(4/ZzgntxwihtjWZwrf30$5$0$7$4$6(4/mydqjf_zfi10$5$0$7\
$4$6(4/~Wboj~~vewtH0$5$0$7$4$6(4/ZlZwa_ciYjrwys10$5$0$7$4$6(4/vYwjxWY~rM0$5$0$7$4$6(4/Xdyx_YgiN4$\
q4/$oW1#0(1/$jl1#1(1/$il1#2$sP#2$am1#2$Yl1#2#1(2(2(2$jN#2$mf1#2$tg1#2$om1#2#0(2(2(2(2(3/$tq1#3#2#\
1#0(4/fnYdjxfxfhlndYp24$q4/$oW1#0(1/$jl1#1(1/$il1#2$sP#2$am1#2$Yl1#2#1(2(2(2$jN#2$mf1#2$tg1#2$om1\
#2#0(2(2(2(2(3/$tq1#3#2#1#0(4/WZdyubXj_54$q4/$oW1#0(1/$jl1#1(1/$il1#2$sP#2$am1#2$Yl1#2#1(2(2(2$jN\
#2$mf1#2$tg1#2$om1#2#0(2(2(2(2(3/$tq1#3#2#1#0(4/zZl~24$q4/$oW1#0(1/$jl1#1(1/$il1#2$sP#2$am1#2$Yl1\
#2#1(2(2(2$jN#2$mf1#2$tg1#2$om1#2#0(2(2(2(2(3/$tq1#3#2#1#0(4/azqv_XaonE4$q4/$oW1#0(1/$jl1#1(1/$il\
1#2$sP#2$am1#2$Yl1#2#1(2(2(2$jN#2$mf1#2$tg1#2$om1#2#0(2(2(2(2(3/$tq1#3#2#1#0(4/cnuWcxpt54$q4/$oW1\
#0(1/$jl1#1(1/$il1#2$sP#2$am1#2$Yl1#2#1(2(2(2$jN#2$mf1#2$tg1#2$om1#2#0(2(2(2(2(3/$tq1#3#2#1#0(4/Y\
ppdye90$U/hgyjjbasiyc10$U/yW_juXwwWyL0$U/YwmXtgz~m~erfZ~Yf~R3$q4/$kG/$yH#0(1/$inA#2#2|$cu9#2#2#2^\
#2#1^(3(2/h_mlwvi40$5$0$7$4$6(4/yzim10$U/rW_nczocl10$l1/balrl_s~lvnoqk10$U/wyXksuiklYcoegv50$U/uw\
rWbustnyn10$U/ms~uz~nreiYYW10$U/dcvcdxdtde_Y~kX10$U/dXtyhaZwhfb20$U/fZlnlhZX70$U/ckuYy60$U/gnoYyn\
W_gY30$U/ewxXglke60$U/eYkrfhluaB0$U/gZkmhned40$U/kchqscznlymoc10$5$0$7$4$6(4/rslvvvvkivpybJ0$5$0$\
7$4$6(4/fmdkqnzveafkivfxs~ji20$5$0$7$4$6(4/niXZlpphvZwWunb_elpfaklf10$5$0$7$4$6(4/goqdpWXxmtkarni\
Zuiwp_ryvlvitqgzlkqnS0$5$0$7$4$6(4/juxyX50$5$0$7$4$6(4/oyylWhZppZnlyeXlm_e_lj_hWndceZ90$5$0$7$4$6\
(4/ycxhdogvayhfwvkzZivtneypjZjYptzvmdYYtwhneb_endmoXn10$5$0$7$4$6(4/yoj_cZsWsslfppXhh~sd~wrxvhxpo\
szhfqj10$5$0$7$4$6(4/fldgYaswnieafa10$5$0$7$4$6(4/svzn70$5$0$7$4$6(4/z_qlitiYld~xxa_xccG0$5$0$7$4\
$6(4/gndYavpaqY80$5$0$7$4$6(4/qo_hglzvkdfYyYwfbaWzpcuZ10$5$0$7$4$6(4/ab~jwtuyX70$5$0$7$4$6(4/Wlxa\
cnena~utwyasZW10$5$0$7$4$6(4/fcmyorhfrZfmobdYh~aXWWup80$5$0$7$4$6(4/dXbbktnmvqektn_f__ZF0$U/oucrx\
zjmk_cwsYyob~WueialZWgbokdw_XqYWlcsvcY_40$5$0$7$4$6(4/Wmpmjda_mYqtmjxjY40$U/iZymtryrpmyvfptzYcZun\
hciXdWebnexuvi60$l1/qpjgvyF0$l1/pagup~aYYyvhwWgwZu_lwgb_vYjaWqljd_10$5$0$7$4$6(4/X_davo_kpN0$5$0$\
7$4$6(4/zX~lV0$5$0$7$4$6(4/aulZWqrisXgdgb20$5$0$7$4$6(4/tvzp70$5$0$7$4$6(4/muhpWby_lllh_kS0$5$0$7\
$4$6(4/YvdnckopXkxrvss80$5$0$7$4$6(4/fYeXvWnubpbpqsWXbgvhfhkpgtYZ10$5$0$7$4$6(4/ZtmjrpnstW60$5$0$\
7$4$6(4/W~XbndhmsM0$5$0$7$4$6(4/jyys_va12$1/$tJ$C#0(1(1/$g2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2$pX1#1\
#0(2(3/gkYpslgpplgtXvpbkd10$5$0$7$4$6(4/ecgxkYvXxpjcgqF1$YP/$X3$i4#0(1$c3$i4#0(1$tH#0(1(2(2/vchxj\
Zhf_Yjz_yhnE2$~2/$~3#0(1/$X3#1$c3#1#0(2(2/acljppl70$5$0$7$4$6(4/ckzmokwlpnmmh~XiblymfgdgmfoY30$5$\
0$7$4$6(4/pWpZbxkbqai_Yuyg10$5$0$7$4$6(4/Zxwecikq~tnxoyafaXZnfdeZolkqalh_ublrunokbmfpadZE0$5$0$7$\
4$6(4/Zmzwq10$U/bnhqXhxuWre~pq~vpedhktgqWWxs40$U/anZbqt10$5$0$7$4$6(4/galylG0$5$0$7$4$6(4/ZZtwxai\
zqdC0$5$0$7$4$6(4/psbepfjctfh10$5$0$7$4$6(4/t_splzai32$~2/$qT#0(1/$X3#1#0(2/kpXqWhsedC2$~2/$qT#0(\
1/$X3#1#0(2/vqgcicwfhgtdiykwntfibeaoymjrmduhkj_hquyrvvhqtvWw~hpabZX32$~2/$qT#0(1/$X3#1#0(2/YkWbcR\
2$~2/$qT#0(1/$X3#1#0(2/cgslmlp~x90$5$0$7$4$6(4/ajcobdzqgjapWiz20$5$0$7$4$6(4/~_Xoepzfseh90$5$0$7$\
4$6(4/WeheZfxcspsvvZWWnXk10$5$0$7$4$6(4/XtocYtdtjfml90$5$0$7$4$6(4/bxjapmsaxrnnimsaYdC0$5$0$7$4$6\
(4/hnZ_~pYxZn50$5$0$7$4$6(4/WXlWuYuza~wovleaWs30$5$0$7$4$6(4/_WeYueiZd_E0$5$0$7$4$6(4/hZgrhywX_yW\
ynhb20$5$0$7$4$6(4/qytjipcdvdd_x~ktul20$5$0$7$4$6(4/ZW_Wd~aqyvlZpWrfhofX10$5$0$7$4$6(4/yenuvyxgxh\
y_ZqW_fo60$5$0$7$4$6(4/twcZfiyzaiy_ZqW_fo60$5$0$7$4$6(4/X_YmvXbWnXrjhuofhofX10$5$0$7$4$6(4/cofsbx\
mhoYgefinbxbqC0$5$0$7$4$6(4/cyskmpkp_pyWYjxhf10$5$0$7$4$6(4/beWmnleceqohxsvZxY90$5$0$7$4$6(4/Wugp\
Zvb_mvxlkaepZ50$5$0$7$4$6(4/riYahwWhgnboqjbYj30$5$0$7$4$6(4/yumpnpXzvaaggnsreqD0$5$0$7$4$6(4/xgXg\
gYuqyXyvtwYfgk30$5$0$7$4$6(4/fvbwU0$5$0$7$4$6(4/frjya~x__mb50$5$0$7$4$6(4/acvxj~lhzYbwfXzhpu10$5$\
0$7$4$6(4/ftbcth~ary60$5$0$7$4$6(4/duaYkhr~YY90$5$0$7$4$6(4/XtZb_gqZlcfvousnuYcmWlJ0$5$0$7$4$6(4/\
fllXZwuubvW_rw30$5$0$7$4$6(4/aY_llwexI0$5$0$7$4$6(4/saqy__Ze20$5$0$7$4$6(4/hnjfeimsoB0$5$0$7$4$6(\
4/vvwk40$5$0$7$4$6(4/iak_abwxvcobZw10$5$0$7$4$6(4/wgip_firaF0$5$0$7$4$6(4/a_cbruXm10$5$0$7$4$6(4/\
kytvrZZ~nY10$5$0$7$4$6(4/emjxpxvq20$5$0$7$4$6(4/cYZckvcpriksiavYhmjcjyeoeqeWamkkijreXvupZj_50$5$0\
$7$4$6(4/ehfWdYboaxz~v~pgsh10$5$0$7$4$6(4/bZiXtvwxoWfzjvbwkqcizgYalgbfwf70$5$0$7$4$6(4/aba~Waatfb\
stwZC0$5$0$7$4$6(4/auvbfclbzm_qqYcdfYs~kf_Z40$5$0$7$4$6(4/crjdWhuZYqomnhgtk_lglukud_dd~sejkzcbWft\
WXd~ya_tpsqiyqXrqzhwrvuzasq~aH0$5$0$7$4$6(4/_oujcukqhG0$5$0$7$4$6(4/Z_XwupXlqoD0$5$0$7$4$6(4/oecy\
WfXyd10$5$0$7$4$6(4/tuclgoZer~oE0$5$0$7$4$6(4/bYqcdktkrwXktW90$5$0$7$4$6(4/YaqpWdnoq_le50$5$0$7$4\
$6(4/iwXXtuYZcnquM0$5$0$7$4$6(4/e_x~yzXkecty50$5$0$7$4$6(4/gaqz~Xxvfjlts_20$5$0$7$4$6(4/wmvWuYtao\
mihZk50$5$0$7$4$6(4/bfftkhYrzslhsqcoeWhkgoguQ0$5$0$7$4$6(4/agxzZo~vqzrajtbe20$5$0$7$4$6(4/clpXzsa\
wggWlthwP3$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/rWafXdXZsjxewreidZjpsplB3$~2/$~3#0(1/$bB#1#0\
(2/$g2#2#1$nD#2#1#0(3(3/qus~jqfpm80$5$0$7$4$6(4/biiosxtYjmrzlin~E0$5$0$7$4$6(4/W~nZtZxaXcnmgWaqcm\
bacqrdj80$5$0$7$4$6(4/epxn~cnzaXfbm10$5$0$7$4$6(4/vyyfqW~oxYXtz30$5$0$7$4$6(4/b_x_XjrawmYWdsWcxvW\
yclk~~afbr_vjpmujcfkYgzbaXjymui~kYqgekcc~qlXzvW~ovlwelvvcywlpuh~hflhbiryXngdT0$5$0$7$4$6(4/egWYqz\
~nlqeoY~axaly~XtqXcieyh~Xucosmfp~kYxoaeielritsdWmkhZpnhZlrJ0$5$0$7$4$6(4/ycmbuhbWa~10$5$0$7$4$6(4\
/qkpYoxh30$5$0$7$4$6(4/fo_pfsiqmso20$5$0$7$4$6(4/owxepumA0$5$0$7$4$6(4/lkovbnwfjoYiritbbmoccXa10$\
5$0$7$4$6(4/aestastxitlqgwtbh30$5$0$7$4$6(4/fxbiXaZt40$5$0$7$4$6(4/htpexlB0$5$0$7$4$6(4/Zj~dcqZrs\
xvg10$5$0$7$4$6(4/hppnjklwWdnXtybha~Xxa~X20$5$0$7$4$6(4/quqfffb~rWycwov_qyiohS0$5$0$7$4$6(4/fzXuy\
zveZnZC0$5$0$7$4$6(4/gvdy_x20$5$0$7$4$6(4/ZhkysdX_tj90$5$0$7$4$6(4/hv~Xnf20$5$0$7$4$6(4/clZvbivet\
YwlkplwkgZtsZmxdcZagYmdih50$5$0$7$4$6(4/wttXfne10$5$0$7$4$6(4/jkzjXZvZ~fhs_YjejwvZibyiktnruWfxlq6\
0$5$0$7$4$6(4/auvcmnn_b10$5$0$7$4$6(4/lhleaswxvrd_e10$5$0$7$4$6(4/qwbvstmxpmvdhYu_oa~10$5$0$7$4$6\
(4/xgxWodflcbqkwdc20$5$0$7$4$6(4/lwhrabvmimnjcbxX50$5$0$7$4$6(4/uwhnpR0$5$0$7$4$6(4/qokruevlg50$5\
$0$7$4$6(4/ZexYjYH0$5$0$7$4$6(4/ddi~gD0$5$0$7$4$6(4/bfvi~pgZiE0$g2$3$q3$p3(3/rW_nczocl13$~2/$~2/$\
~3#1(1/$X3#1#3|$tV#1#1#3^#1$c3#3#1(2^(3(2/wusyaWI0$U/Zmzwq10$5$0$7$4$6(4/lixeim30$5$0$7$4$6(4/Zmt\
exipuceuc10$5$0$7$4$6(4/tafniscXhcj_WrX30$U/qcb_dfltvB0$5$0$7$4$6(4/qmZkmxieZj_Xo10$5$0$7$4$6(4/m\
itmrkXwgwYh30$5$0$7$4$6(4/ywhewrbkjYrerq10$5$0$7$4$6(4/ahrzZlmemar20$5$0$7$4$6(4/Ylu_kbohfqhpaaZf\
ffylz~sibdhehymytWamxcyks~fgu_zflgzYkpb60$5$0$7$4$6(4/bnrdgdh_q_uhuZfsavpshpyvcmb_ftyu_ryY~cioing\
gfgsxhpresr_iqaapkqffhxt~iyfanWztdurYYwyxdymp10$5$0$7$4$6(4/flZgjpnkscnmpfxft~~ts_jX10$5$0$7$4$6(\
4/_kWpyaoslqzfxsYltjeYksxZpsupvzchmmZydkXqievbgjhurbroewnpaqmYZqfgxWpxl20$5$0$7$4$6(4/c~tr_vglpzy\
nrat50$U/~spfgwfaoZg40$5$0$7$4$6(4/rizkwrazrdia40$5$0$7$4$6(4/kW_isibws10$5$0$7$4$6(4/flpzzcmsW30\
$5$0$7$4$6(4/frYdwZrspz80$5$0$7$4$6(4/dnsgqxcsdjmsqik86$~2/$~2/$~2/$~3#2(1/#2#2|/$ah5#4#3#1(3/$X3\
$vl1#5#3#2$af3#5#4#3#2#1#0(6(4#6|$tV$vl1#5#3#2$af3#5#4#3#2#1#0(6(4$vl1#5#3#2$af3#5#4#3#2#1#0(6(4#\
6^$vl1#5#3#2$af3#5#4#3#2#1#0(6(4$c3#6#3(2^(3(2/jyiYL0$5$0$7$4$6(4/vebkY~ms_mgWd10$U/Zkdz_~ukntie_\
gcWtsnWxjiwaocbm20$l1/Wmnmtuwbwq_laedceD0$U/zudYewbjmgXrvesskcubgqXycjXduxrpYR0$U/jmzquZterX90$U/\
XhyokyawbjjthsWsymWrxsofctXuqoxyz90$U/esqxnpra~hzxvxtYvzgwi20$U/r_yu_Zqzccia30$U/cehzwiqbgXvA0$5$\
0$7$4$6(4/yqf_ladvyng50$5$0$7$4$6(4/xYpurYa~b10$5$0$7$4$6(4/egWYqWYkrvtYqqh~btnvc_uxWf~fffc~srikh\
~d_uocbckktlcWfZg~rXscxXZlbsidebl90$5$0$7$4$6(4/oWZmxa~wgewZi10$5$0$7$4$6(4/etXumth10$5$0$7$4$6(4\
/qoalmYbs_r10$5$0$7$4$6(4/riYimjxafruWWX~_jknl_pmvgdtqtv_fYl~fntl20$5$0$7$4$6(4/agXioZicyjhentYWx\
n~~foybiZ20$5$0$7$4$6(4/dY_gcuoyasxX_YxXfXvvR0$5$0$7$4$6(4/we~wddmpkbZemuWwhkkgj10$5$0$7$4$6(4/ei\
ouacYqdxhzdushbh20$5$0$7$4$6(4/owncfid~YjeylcwXum30$5$0$7$4$6(4/isZwmmukZpmXtitp10$U/muhXgZr~b_p2\
0$5$0$7$4$6(4/zkxgodnH0$U/d_ypnxZrwb10$U/cyi_obdwgoyWXJ0$U/esq~rraJ2$j1/$xG#0(1/$YF#1$tC#1$tG#1$z\
G#1#0(2(2(2$yG#1#0(2(3/b_otYnnfa_vxqXa22$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/lsblW\
uYh_hdu_i32$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/WaeuWvbfc_ffhsvhwWskzcrW20$5$h1$c5\
$q5$r5(4/tyWrzmsshnbuueK0$5$0$7$4$6(4/lsgq_XWtr_ZusO0$5$0$7$4$6(4/jlntlrsZjL0$X3$~V$h1$c5$q5$r5$h\
1$a3$h1$fG(2$Y6$h1$nP$eP(3$mP$h1$a3$h1$fG(2$q5$r5(4(8$c3$~V$h1$c5$q5$r5$h1$a3$h1$fG(2$Y6$h1$nP$eP\
(3$mP$h1$a3$h1$fG(2$q5$r5(4(8$ym1$h1$c5$q5$r5$h1$c5$Y6$h1$nP$eP(3$mP$h1$a3$h1$fG(2$q5$r5(4(8(2(2/\
WexetjWxptutwahbwblytyj40$g2$3$q3$p3(3/ae_Wvjribqhi~fpgeZobuuom_d~Whglijwlvx20$5$0$7$4$6(4/onjdez\
wqcn_c20$g2$3$q3$p3(3/Y_dXbe~pbapewjO0$5$0$7$4$6(4/_u~ntZzjldmf_20$5$0$7$4$6(4/eit~nmkcudE0$5$0$7\
$4$6(4/uemesndunnjcxH0$5$0$7$4$6(4/~ooh~utpXrbwbyXrXeugcwhXYktXXeZ~YmH0$5$0$7$4$6(4/rvlpXA0$5$0$7\
$4$6(4/gltXieoyH0$5$0$7$4$6(4/uijZjckYnrWnwi60$5$0$7$4$6(4/XW_bqfXmmXYfbecgnYmWWivlrdbvxjweuate60\
$5$0$7$4$6(4/flljYcidmusvmf50$5$0$7$4$6(4/__aYeWhc40$5$0$7$4$6(4/grtnpbYmjX30$5$0$7$4$6(4/q_buWbp\
iYzueXqjhkM0$5$0$7$4$6(4/XYk~o_Zeoto60$5$0$7$4$6(4/YfvxlsrgzH0$5$0$7$4$6(4/sqfpvc30$l1/qnjqkgippY\
ZerpkqmW80$l1/oksqzXbgargaXcetgpknpiydwkijyrsXepaXcsjkilogphznbpN0$l1/faeia~volduhXXdjjbeWqZZvnvr\
mhxtecrth10$l1/yqeeqvqunmdb_fmWvkZsiZbugiejnYg_WXwje~mymogqaaiaYfpdW_hgmqf70$l1/oksqfWgopievgz~kq\
bknjqx50$l1/rWoa~tykyyhhklewckbwf30$l1/YwbkfXmXrbemnphofXpn~wzW~y50$l1/bkxZlevusnX~kklaiWvjwpkhbj\
puwfampeqnY10$l1/oiWgfYZqnnwrgexztA0$l1/yoojqfiYkXmt_npzxqdslXbftWtsxYyoawthZfaskajzycsqdbweL0$l1\
/rsZzgcpqiijYwWXhaWnggvbbpngjvwurtylgcdsZkdZbgqbmez_lWYYq_~iA0$l1/wttfdy50$l1/jYzvypsF0$l1/awajtj\
equycoweXA0$l1/gqozlaB0$l1/mplgprYmz~mh~~fyrpmtbmipgzppzddqX~saZpepuZ_kgY10$l1/plfizaigYkWysnXxlx\
vbc_rrw~udkrYfzlzguWtgdgaC0$l1/wyrixbvxgZilghuhXWE0$l1/XyXZynZzyuscnizjYegqjefkigG0$l1/Yiicgd10$l\
1/lgsYbwgXpsimwmlavzrZcXXbzXD0$l1/fabwZivjzaylXlwlqYqucyymZg30$U/ckX_Wexidfw~watft~aeolxyuockkcks\
qlekpt_20$l1/mlfjrnxZiwaxbW_zh10$U/squwpwYlpvxqfphcgO0$U/xcxlyecsrboWXo10$U/bcrWiptjYbwvubXuhiG0$\
U/gzwuzrqbjXkswgkhvgnbkWltyohx~cXet_sX_vzeofkZguhXZ_vXrfvng_etsen~mymYmrkYwohWcq_Wstocdcrwqcppcnp\
ZadcYkgsf~kbdmdmeovalvXgykowm~Zcitkt~aoglqcjbkjeaphwt_ozbjmikttqlyYk50$U/rgbzadymclhxrfsxF0$U/cri\
X_jjsc_~cxxpsmdoZlX_hjulWW_kzY~_oklkesglteZW~~mxdjlYospwxnamwiocln_bckyjvjZedyivrWft~ceib_jauqwxs\
jdbjaxwubZdkuu_ZknisutkYjk~~vnacgcnfYgYWnmeWn~atsng_X_cZpmuZ~sP0$U/lspagylX~grznYWvWlYlnqawnbkkl_\
pstdeZO0$l1/hlddhpv_Wx~eYzwivxvc_zoznh~C0$U/iXukZjndYq_byclydoXmlZlXzYj_etE0$U/isrbudqktrtcjgpxor\
xbmtlebuehuqWktJ0$U/WWsumfXjmrbyw_XejzyrntoM0$5$0$7$4$6(4/k_mxy~B0$5$0$7$4$6(4/XqlXYWC2$j1/$i8#0(\
1/$u6$1#2|$yf3$1$1#2^$1#1^(3(2/wmv~comZfgcY12$j1/$i8#0(1/$u6$1#2|$yf3$1$1#2^$1#1^(3(2/kaaXkXXcj80\
$U/hnbpricgtcdgjXajypvrhavnxL0$5$0$7$4$6(4/nllXgowkloWykgjdqYqo~g_wuX10$5$0$7$4$6(4/gltffdk_pqu20\
$5$0$7$4$6(4/gndZczYA0$g2$3$q3$p3(3/sidpvc30$5$0$7$4$6(4/ojrrl~imetZaWxkrthiy80$5$0$7$4$6(4/Xmpru\
zXoj50$5$0$7$4$6(4/nqqodkphhayjzqW~Y20$5$0$7$4$6(4/sgdicaqruf10$5$0$7$4$6(4/tWZljWXykztwXreokoerq\
aX50$5$0$7$4$6(4/isab~al_glhlxetcgnx_khqXpXuhnZlx_d_fbhcyeZn~nvtsjhyclYekny_vYdfxnzvum_z~WhyzxwYj\
ine~xeYZrbyW~dwf_xamgklqenoctY~pfrXZ_yt30$5$0$7$4$6(4/fwnzXhWztlyictXl_YhbbqabhZZwXltgwadopixkvix\
wXXi80$5$0$7$4$6(4/qawitjYsYwvdrwchlYphgrXiWbZdjmvazZudZpWkxZYYdkexoawarukppZobpywulluYXXjYtqatgm\
oZhwgXibfqtlXjs~rstpsidcltZtjufYZptmyuWqrn~wcwYihubtjagejiXnP0$5$0$7$4$6(4/ioqyXssydqmivxbrYYcklg\
ktM0$5$0$7$4$6(4/bgnqqYavwzY~tazxW_plvfnmltsawdgqdfM0$5$0$7$4$6(4/spdfihfscugZvtcXrkaticrtqxpnwsZ\
Y50$5$0$7$4$6(4/jlrWggpgw_lypwqjYoyrhsigrzWzsvlol~ox~dwlyryarjpsU0$5$0$7$4$6(4/uphaqiixezknzlydYn\
Ynpbdtioy50$5$0$7$4$6(4/YnmtkuovgioxuWqkkC0$U/qgXkywrhzelYoiuZ~30$5$0$7$4$6(4/bkcwhxxpwwg21$_9/$X\
3$bd2$h2$B$1$1$C#0(1^#0(3$L#0(1(2(1$_g2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$z\
T$f1$B$1$1$C#0(1^#0(3$L#0(1(2$cU$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$\
B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$\
1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$zC$f1$\
B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$\
1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hU$f1$\
B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C\
#0(1^#0(3$L#0(1(2(2(2$kT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C\
#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0\
(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(2$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1\
$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1\
$C#0(1^#0(3$L#0(1(2(5(4(5$Wh2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$\
1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0\
(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$rh1$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B\
$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#\
0(1^#0(3$L#0(1(2(2(2(2(2$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$\
1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$\
1$1$C#0(1^#0(3$L#0(1(2(5(4$X~1$h2$B$1$1$C#0(1^#0(3$L#0(1(2$_1$h2$B$1$1$C#0(1^#0(3$L#0(1(2$c8$h2$B\
$1$1$C#0(1^#0(3$L#0(1(2$zT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$cU$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#\
0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(\
1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#\
0(1^#0(3$L#0(1(2(5$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(\
1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#\
0(1^#0(3$L#0(1(2(5$hU$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(\
1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$kT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$wA$f1$B$1$1$C#0(1^#\
0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$\
L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(2$hD$f1$B$1$1$C#0(1\
^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L\
#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(4(5(2(2(2$ng2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$_1$h2$B$\
1$1$C#0(1^#0(3$L#0(1(2$c8$h2$B$1$1$C#0(1^#0(3$L#0(1(2$zT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$cU$z2$B$1$1$\
C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1\
^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L\
#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1\
^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L\
#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hU$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1\
^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$kT$f1$B$1$1$C#0(1^#0\
(3$L#0(1(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L\
#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3\
$L#0(1(2(5(2$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3\
$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(4(5(2(2(2$zc2$h2$B$1\
$1$C#0(1^#0(3$L#0(1(2$~Y2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$gf2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$g7$h2$B$1$1\
$C#0(1^#0(3$L#0(1(2$zT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$cU$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^\
#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0\
(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^\
#0(3$L#0(1(2(5$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0\
(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^\
#0(3$L#0(1(2(5$hU$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0\
(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$kT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$wA$f1$B$1$1$C#0(1^#0(3$\
L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(\
1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(2$hD$f1$B$1$1$C#0(1^#0(\
3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1\
(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(4(5(2(2(2(2(7(2/ywnvmZggbyhlP4$_9/$We3#0(1/$~2/$~3#0(1\
/$X3$hz3#3#1#0#2(4$zq2$2$ov1#3#2(2$c2#1#0(2$lH$mf2#3#2(2$XV$ov1#3#2(2$nJ$ov1#3#2(2$mf2#3#2(2(2(2$\
c8$c2#1#0(2$_7#1#0(2(2$XV$c2#1#0(2$nJ$c2#1#0(2$_7#1#0(2(2(2(8(2/pkX_jbnYmvZ31$_9/$X3$bd2$h2$B$1$1\
$C#0(1^#0(3$L#0(1(2(1$_g2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$zT$f1$B$1$1$C#0\
(1^#0(3$L#0(1(2$cU$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0\
(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L\
#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$zC$f1$B$1$1$C#0(1^#0\
(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L\
#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hU$f1$B$1$1$C#0(1^#0\
(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(\
1(2(2(2$kT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(\
1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2\
(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(2$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#\
0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#\
0(1(2(5(4(5$Wh2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3\
$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(\
2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$rh1$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(\
3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1\
(2(2(2(2(2$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L\
#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3\
$L#0(1(2(5(4$X~1$h2$B$1$1$C#0(1^#0(3$L#0(1(2$_1$h2$B$1$1$C#0(1^#0(3$L#0(1(2$c8$h2$B$1$1$C#0(1^#0(\
3$L#0(1(2$zT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$cU$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1\
(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2\
$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1\
(2(5$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2\
$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1\
(2(5$hU$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2\
$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$kT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3\
$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1\
$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(2$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$\
s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$\
u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(4(5(2(2(2$ng2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$_1$h2$B$1$1$C#0(1^#0(3\
$L#0(1(2$c8$h2$B$1$1$C#0(1^#0(3$L#0(1(2$zT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$cU$z2$B$1$1$C#0(1^#0(3$L#0\
(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$\
s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g\
3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$\
s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g\
3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hU$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$\
Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$kT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$wA$\
f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B\
$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(2$h\
D$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$\
1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(4(5(2(2(2$zc2$h2$B$1$1$C#0(1^#0(3$\
L#0(1(2$~Y2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$gf2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$g7$h2$B$1$1$C#0(1^#0(3$L#\
0(1(2$zT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$cU$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2\
$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$\
z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5\
$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$\
z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5\
$hU$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$\
B$1$1$C#0(1^#0(3$L#0(1(2(2(2$kT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$\
B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C\
#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(2$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f\
1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w\
4$B$1$1$C#0(1^#0(3$L#0(1(2(5(4(5(2(2(2(2(7(2/sentZox31$_9/$g2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$~E$f1$B\
$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$\
C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(\
1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hD$f1$B$1$1$\
C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#\
0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$L#0(1(2$iF$B$1$1$C#0(1\
^#0(3$L#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#\
0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1\
^#0(3$L#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$L#0(1(2(3/i_mhmxonpgayfttbXl31$_9/$g2$h2$B$1$1$C#0(1^#0(3$L\
#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(\
2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3\
$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(\
5$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2\
$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$L#0(1(2$\
iF$B$1$1$C#0(1^#0(3$L#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1\
$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$\
w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$L#0(1(2(3/qbnrzmA2$j1/$tY1#0(1/$u6#1$~F#1$tC#\
1#0(2(2(2/lph~Zsq_xvwqkB0$5$0$7$4$6(4/XvgowZorpbcC0$5$0$7$4$6(4/YdirojZngbjG0$5$0$7$4$6(4/~mZbYeb\
ucqa92$j1/$tY1#0(1/$u6#1$~F#1$tC#1#0(2(2(2/n_ykpbkYerhA2$j1/$tY1#0(1/$u6#1$~F#1$tC#1#0(2(2(2/rgns\
uonkt12$j1/$tY1#0(1/$u6#1$~F#1$tC#1#0(2(2(2/myidzngkt12$j1/$tY1#0(1/$u6#1$~F#1$tC#1#0(2(2(2/jqkYk\
cdiaahr_Wbsybt12$j1/$tY1#0(1/$u6#1$~F#1$tC#1#0(2(2(2/nbhenffA0$5$0$7$4$6(4/glhrWttjugWqx60$5$0$7$\
4$6(4/gltXcfirbcqC0$5$0$7$4$6(4/xs~euWrjWde~snoxcqxwpz_fukuxigmdhgxh20$5$0$7$4$6(4/glhw_fmibizwqa\
j20$5$0$7$4$6(4/fntsmxdlqlgqbXqyZyamkYkiuY20$5$0$7$4$6(4/jmojx~rjs_uj~qcXeedYldWldisutZXtfzW20$5$\
0$7$4$6(4/swsmWjekwqiptufaeul_dR0$5$0$7$4$6(4/ZzibyrjdnnZI0$5$0$7$4$6(4/qjv~XWXxgqdfWWwvrviqotkXk\
50$g2$3$q3$p3(3/lp~j_lj_pf~rluvnuoxZ50$5$0$7$4$6(4/nlzvyYaxcggXdooYWWqmZqgmZgsWqsXC0$5$0$7$4$6(4/\
ntZWiZ~bvA0$5$0$7$4$6(4/pnfYtsn_qjpo_hjplxF0$5$0$7$4$6(4/_sm_qcxgzpdyfafW~mhtxYx_hy_wYxI0$5$0$7$4\
$6(4/plxatgblbWfd_cvk_yZcc~X~g80$5$0$7$4$6(4/Zzn_ebhtlsl10$5$0$7$4$6(4/cXbsiehxZY_mgbl60$5$0$7$4$\
6(4/~WoXqndpnfyemwjknhhjxvaoyoqY~hnYnanlpYplpZ10$5$0$7$4$6(4/cjpzojXnfqqik10$5$0$7$4$6(4/~wjXjrWu\
kZzWrx~n_rliqof30$5$0$7$4$6(4/cbqzkavWderpXdW10$5$0$7$4$6(4/wwhhssnrXk~sjcbb_bdbbXaehl_orruujqtqg\
_azieswwsfervtrwivrgkvpvXpgdWq~10$5$0$7$4$6(4/crvZZbuyYmjozsupqpseborvWlszaXpqXvfwjnoeziYm_fzcgYW\
debuZ40$5$0$7$4$6(4/bnmpZrnqgisjqfpzmkywwYvfv_losYzyhf_y20$5$0$7$4$6(4/z_dmrjsaznxXchnmpmey_xXxnd\
ualxalyusip_30$5$0$7$4$6(4/YfXuv_peiwydh90$5$0$7$4$6(4/egymroYlathH0$5$0$7$4$6(4/prtvZjmjA0$5$0$7\
$4$6(4/k~wxzvW20$5$0$7$4$6(4/krhfybnlgdivne40$5$0$7$4$6(4/onjdqxfXkgnfpjoe~c~S0$5$0$7$4$6(4/hmYgY\
brdhWhimXyrhXcpywesg__segdXhdajrodgodtdyydbrZtswdaXde~bthgxYy~dxjhv20$5$0$7$4$6(4/wyhyusdvkiYrruf\
gebbe~_kndh~zgjYY~dtZmdpswrZqhei20$5$0$7$4$6(4/Yx~zgqixr60$5$0$7$4$6(4/ainrkkoaZYlljWbodtxiwqbmbl\
cildazcoo20$5$0$7$4$6(4/~kszyx~g_zphx~Yhg~haztzbC0$5$0$7$4$6(4/djyj_hsyktihhxjtlunxYdhZ10$5$0$7$4\
$6(4/YjpqjstajcB0$5$0$7$4$6(4/jpdfzgdgml~lWl~j~zofzjjuvbebercznn20$5$0$7$4$6(4/ejhmrtjflWvd10$5$0\
$7$4$6(4/fnhbtrj~Ykgzrxz10$5$0$7$4$6(4/Yr~alZanugWgiete_adZlkfbmomukelovwbl_qXlprxJ0$5$0$7$4$6(4/\
arronZp~nmnqA2$tm1/$zt1#0(1/$_a2#1#0(2/Ys~Z80$5$0$7$4$6(4/njjsxm_yrokufpsXrlXhzisW22$~2/$~3#0(1/$\
X3$c2#1#0(2$_7#1#0(2(2/jhZvcf~tWZzZxj30$5$0$7$4$6(4/jWphY~XgchYe22$~2/$~3#0(1/$X3#1$c3#1#0(2(2/wm\
ovpcWhF0$5$0$7$4$6(4/fvYaqwccfrYi30$5$0$7$4$6(4/cdovayg~fydumyyejc~mk~10$5$0$7$4$6(4/bhvcrlvioO0$\
5$0$7$4$6(4/dcbYkrqblzrs_bzvi~odowltWe_mZgqzarG0$5$0$7$4$6(4/gxX~joov~p50$5$0$7$4$6(4/gpwXhlkrmm1\
0$5$0$7$4$6(4/niiquehcg~~ufwp30$5$0$7$4$6(4/gd_rrauvqqbZ10$5$0$7$4$6(4/sY~tlchcg~~ufwp30$5$0$7$4$\
6(4/glYuxpiYbF0$5$0$7$4$6(4/gvnfa_byeyvn92$~2/$~3#0(1/$X3#1$c3#1#0(2(2/nux~cdp~srkq_gZvuc40$5$0$7\
$4$6(4/qjnsXlyxogadT0$l1/ppxghzbzkkudy_fT0$U/vjzfxlx~X_sbtao10$U/e_ddbsaxdhsbxermyXd~pzjhrhivoXah\
WxnnkiyZmzXwcooi_jXbvqp60$U/axWcheobuhtmo_k20$U/ZZnoz~imY~Zktxulrjjiweo20$U/wlZdvmmst40$U/XX_fvll\
bsjykXkb~qlrfesmrf60$U/xjlX~amXwlpbiptWw20$U/ggWyu~ah_vmalwr~cvhugmwjhlXZsqvlseclzqcuagkewxwkzZs_\
~qtjXefiderr~vyxXljZvo_qhdftfYfxnYxrjksrbqwjiicywdepbj_ld_rbZXqmr20$U/rnhZxrrybzzmjeZ~_n~ZlYzx~it\
bw30$U/ltxgnaow_bkhglmjlu40$U/kuq~YasbmlxhotjWZ_aiqxC0$5$0$7$4$6(4/jqai_cnuZee~70$5$0$7$4$6(4/~uz\
lmsdnswvsZ~qZvqXdg10$5$0$7$4$6(4/dbabyfziartwvi10$5$0$7$4$6(4/jbZvvs_n20$5$0$7$4$6(4/ebtoqtspykmn\
zttqXi~rnt_gfaijcmjxqswbo__Xdl_h~oofvtj~W_buYYwzc10$5$0$7$4$6(4/svbjkegWzzfaiB0$5$0$7$4$6(4/Zt~rq\
tzdujsw_ZYmpcX_ZYik_nsusYF0$5$0$7$4$6(4/dX_Zf_YpuajlscYflukgztabouYkumt~rkYrvbWat80$5$0$7$4$6(4/g\
lhlcl_uyljudjkkw_~wX_qaoofYlkyvmngwitY_10$5$0$7$4$6(4/bZdofpgjyufhv10$g2$3$q3$p3(3/pYepjrXiwswWcg\
bfxXoelr10$g2$3$q3$p3(3/dubcqg~qb20$5$0$7$4$6(4/lWkgjlXducbv30$5$0$7$4$6(4/zYYhsrmW_pn90$5$0$7$4$\
6(4/kr~uniuskdk40$5$0$7$4$6(4/btfWovvWh~hXig~dm_kB0$5$0$7$4$6(4/WbrpZra~kD0$5$0$7$4$6(4/gnprqd_im\
libv10$U/ZuxXgeysyjkearYwitlapZexaechziblilgZcailhagljtsXhZjzsy_dS0$U/_uiosduvv_cnalgxcy10$U/Yp~~\
khZipiXp90$U/hWkYdgYa~WtfWwqZbdwkwmwWlljZfb~qsdWzxlxjvtXjphyntahdmdYitjx~wkktdtecpx~pahYf_~uplnvm\
gzmewYwtpYtuvmhkvccuptjrxqqrjuywteepfyiljXWebodnsgvgrpeogZcsuloejf__usviqo_flwpvWbfifcWeW_rjysuW_\
Y_mukjiztlmwnnsbuee_ZxcihyqcnhdnxZs20$U/ysgfexXxqowYX_zxwvgetwWgklzgvqowy_lezYayzpckmpwhyrZ_erhax\
dpzfhXyXotyvhxmyXbtneephZvZsXXpbmuXmkhwgYypXwqmqh~pwbcXdYmtbjZqvqnjlmcn_zuisxkizlwpsjdg~~jeaXythm\
qwxWhwmhqWhjj_xnsktmrinYhtrvqfrcztcesyuuvrklD0$5$0$7$4$6(4/pnrbXomzhs~l~b~tZl_gsgjXxjugazr__xXcwa\
w__E0$5$0$7$4$6(4/earXhuWtg40$5$0$7$4$6(4/wwscbXjgsdwL0$5$0$7$4$6(4/ZksrwciliolnlqoltZa_emZjdfwpb\
qcghXyZ10$5$0$7$4$6(4/nbbh_fqeZpwYwxcmrwvjZe30$5$0$7$4$6(4/qlZ_djxpWz~tsxymlqfnaencd90$5$0$7$4$6(\
4/Wmefs~n~~_mM0$5$0$7$4$6(4/~qlkqkusfvbiugeqnXijbnytZWzeu_Z10$5$0$7$4$6(4/zsyfwziidxnsxd~ZqWZXiph\
XpwA0$U/gvXfbZaX70$U/nlfoxxxZcko10$5$0$7$4$6(4/oWpxYfysnhZJ0$l1/a_to~l64$j1/$X9#0(1/$XA#1(1/$yA#2\
$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/eYvXXmswbglzXiYwZifjfW14$j1\
/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/earzZ\
ymlYlcdjypunYt_mfr~nE4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(\
2(2(3/$aB#3#2#1#0(4/bev__wpwqsuxqzeucc84$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#\
2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/mc_bYvjvem_psoxhvn64$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#\
2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/wytss_hfXtfabZafYh~hxqqjj_Zy74$j1/$X9#0(1\
/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/gjwblujdyzwtg\
mwrYfkwWdlmxWfvd30$U/raa_mkWzzk23$pT/$od2#0(1/$m~3#1$dq3#1$gX4#1$_r3#1#0(2(2(2(2/$_s1$op3#2$nu1#2\
#1(2#0(3$qp3#2$nu1#2#1(2#0(3(2/imjo~nqlo23$pT/$od2#0(1/$m~3#1$dq3#1$gX4#1$_r3#1#0(2(2(2(2/$_s1$op\
3#2$nu1#2#1(2#0(3$qp3#2$nu1#2#1(2#0(3(2/ncrvhniud20$U/rsrwxiuuhjc73$pT/$od2#0(1/$m~3#1$dq3#1$gX4#\
1$_r3#1#0(2(2(2(2/$_s1$op3#2$nu1#2#1(2#0(3$qp3#2$nu1#2#1(2#0(3(2/jyiYL4$j1/$X9#0(1/$XA#1(1/$yA#2$\
e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/ehnqgXy_phoWsYh20$g2$3$q3$p3\
(3/gawlwwjpnqdkwbzH0$g2$3$q3$p3(3/iwfxbwuwgrrbpvhjpabJ0$g2$3$q3$p3(3/qbhXa_ylpb_l~q~Zefq80$g2$3$q\
3$p3(3/mldYZrlwrxuul~yWXG0$g2$3$q3$p3(3/nnp~zkecrwxcqae20$g2$3$q3$p3(3/xkskeru~zdZlcz~qkL0$g2$3$q\
3$p3(3/XqZewpurkZoslssXel50$g2$3$q3$p3(3/prlpadh40$5$0$7$4$6(4/hcxmgp_u~nmf~o10$5$0$7$4$6(4/e_tlW\
xpuqun60$5$0$7$4$6(4/_gshfXlZcXoXvpmltJ2$j1/$X9#0(1/$u6#1$~F#1#0(2(2/uuaagii44$j1/$X9#0(1/$XA#1(1\
/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/dkYhtaQ4$j1/$X9#0(1/$\
XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/bxpbmYcgmZjd_sz\
_bpiZaoQ4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2\
#1#0(4/gXgXtqyxWC4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(\
3/$aB#3#2#1#0(4/WxZiafynZd_dd~krlhuYaoQ2$ZC/$ju1#0(1/$xF#1$ku1#1#0(2(2/toapqoovYYa12$ZC/$ju1#0(1/\
$xF#1$ku1#1#0(2(2/cuh_ztbfi32$q4/$gM#0(1/$jG#1#0(2/jyiYL4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2\
#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/moqXrrkqjincy34$j1/$X9#0(1/$XA#1(1/$yA#2$e\
3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/YgXXraydml_qcwk~sp_44$j1/$X9#\
0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/yWkZotWclt\
ciXkad~XsZksktYsq14$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2\
(3/$aB#3#2#1#0(4/ondtwjgWwqtp20$l1/mcbyypdw50$l1/hq~wyXYjzzfZXu_artsyfuehug20$l1/fXphubywWm20$l1/\
oYzklbvrr20$l1/flpwxcsqljW20$l1/sgwWgbynxoZYnghsrscjnWG0$l1/W_WvoWfgzozxZckv_xmlttbkqn20$l1/qinti\
gcfsngxYmbg~tajhb10$l1/ztcp_72$ZC/$Xl1#0(1/$xF#1$df1#1#0(2(2/dcWuup~YuwqdR2$j1/$i8#0(1/$u6#1#0(2/\
YggXia34$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#\
1#0(4/eXkwguWrdYi~Xttce34$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2\
(2(2(2(3/$aB#3#2#1#0(4/~wgvnriXu_n~dyztXdbzezu~grn94$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(\
2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/mWpqcsxfhyf24$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#\
2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/_kmvcfuuaermfzp~q~Xfoxyu~snXxzbs12$q\
4/$oW1#0(1/$jG#1$wg1#1#0(2(2/cecwvosjd20$l1/iynoxcfurX~umjqlcmmiohjccG2$q4/$oW1#0(1/$jG#1$wg1#1#0\
(2(2/ZiWmopzzoga12$YA/$xX1#0(1/$aS#1#0(2/w_dnnrcap10$5$0$7$4$6(4/~Y~XowY_nq20$5$0$7$4$6(4/W~ttnqv\
Ximrl20$U/gYqn~ohiL0$U/hrfky_tWnjr42$kG/$yH#0(1/$eI#1#0(2/XubnihpgjnbdbW12$kG/$yH#0(1/$eI#1#0(2/W\
ycfxY~fq40$5$0$7$4$6(4/iwxelj60$5$0$7$4$6(4/cXr~qbfqpbcC0$5$0$7$4$6(4/Z_teY50$U/iumugpngwxX90$U/Y\
~mgehsk80$U/puaZnikYiutdA0$U/ditpWjpk_kkhg~lxoimuP0$5$0$7$4$6(4/Yexwsxxgyq80$U/lynZh~y_Zz~_iasmce\
wYoznjojjdXjmp_30$5$0$7$4$6(4/WuwzXvlvyqZdneYnnnZWZYmjpmYvfZuWikkswleYZ_60$5$0$7$4$6(4/WtzhmYZpmn\
ZnujfinpYkepxbnpjw50$5$0$7$4$6(4/epZouaZltO0$5$0$7$4$6(4/cpoz_pgvzYYjhwyjZrqjY_fawrwmne40$5$0$7$4\
$6(4/cWk_mqqdjqoix50$5$0$7$4$6(4/gumoZn~ebllgg40$5$0$7$4$6(4/litulfigsaG2$~2/$qT#0(1/$X3#1#0(2/Zu\
mwmyxgvhYiX20$5$0$7$4$6(4/bmp~lsasaggwtcy50$5$0$7$4$6(4/iaaYt_ey_ibneiwdzXwzZdjX_Yfecejvj_eniivjb\
~jboWbthaxzX10$5$0$7$4$6(4/dkegxoG0$5$0$7$4$6(4/poZWzXB0$5$0$7$4$6(4/lrdab~wtrslkocjllsfls30$5$0$\
7$4$6(4/hqvyrxpm_YcpedxrWhkou_p_is20$5$0$7$4$6(4/buwxotvguWZzxvlWfWywoWyB0$5$0$7$4$6(4/ZkjzwtmiZc\
ZWZhcle34$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$g2$f1$B$1$1$C#0(1^$~4#3#2#1#0(4(3$a2$~4#3#2#1#0(4(1(2$Z\
3$z2$B$1$1$C#0(1^$~4#3#2#1#0(4(3$a2$~4#3#2#1#0(4(1(2$_2$B$1$1$C#0(1^$~4#3#2#1#0(4(3$a2$~4#3#2#1#0\
(4(1(2(2$pX1$B$1$1$C#0(1^$~4#3#2#1#0(4(3$a2$~4#3#2#1#0(4(1(2(3/kgnsgoqwxkeZ13$~2/$~3#0(1/$bB#1#0(\
2/$g2#2#1$nD#2#1#0(3(3/mymbjthboYvgvuyzY23$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/yaamzooyesYm\
eeu~gpfqrtmfuknzWrYclC0$5$0$7$4$6(4/cbhpyqn_WqXznWsmg__gxpWw20$5$0$7$4$6(4/WhrgwWcmdohYahvWiqloYf\
wc_tvldXqwYiYeZC0$5$0$7$4$6(4/onZpfpaWvqutlshfkWdjcockutxtcYgXfpkm~YYWgkqcZiXjmghdnabkcefpbtxXwXh\
v_rxdel_yjkzm~jauWr_Xfxdv~edmw_j50$5$0$7$4$6(4/bfnZzb~okgapbbZK0$5$0$7$4$6(4/ciiqWnylfwhoy~n~WfZl\
mX~60$5$0$7$4$6(4/fixuhZYnb_jcWmbnixfkecupZyqrlc_30$5$0$7$4$6(4/ZhhffZiyn_akYu~jWztediwuXrO0$5$0$\
7$4$6(4/X_swhWX_olX_~h10$5$0$7$4$6(4/adkjYbsepYYyu20$5$0$7$4$6(4/dknxqggqt50$5$0$7$4$6(4/_slzWjjy\
lqsyabZcercqomXhWhypXrXWYyWuprdnr10$5$0$7$4$6(4/arynzwreg30$5$0$7$4$6(4/pydmwvqnoewgoP2$1/$tJ$C#0\
(1(1/$g2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2$pX1#1#0(2(3/cmZ~WmeyXoXYfnkvo12$1/$tJ$C#0(1(1/$g2$f1#1#0\
(2$Z3$z2#1#0(2$_2#1#0(2(2$pX1#1#0(2(3/vYvXnivftvmH0$5$0$7$4$6(4/a_YzX50$5$0$7$4$6(4/ziheZtk_aWZt_\
Yqj60$5$0$7$4$6(4/XjfqdaXj70$5$0$7$4$6(4/ZrzmyhYZcagmjWZq~eYZ20$5$0$7$4$6(4/umjeknodtkzrYqU0$5$0$\
7$4$6(4/ZlYkjcvrbxeojWqihnZm20$5$0$7$4$6(4/dvymoXbqx~Ycstww_Xhd10$5$0$7$4$6(4/huxjwdofvqghayiiwze\
oknkZjXqzYjXykvf20$5$0$7$4$6(4/cZrfsecwl_llehmf20$5$0$7$4$6(4/aymoanaWylaF0$5$0$7$4$6(4/aoZbYahYd\
WqYYyshzopsZXwk10$5$0$7$4$6(4/ZtchWuxxovs_uu_bksJ0$5$0$7$4$6(4/bbvzltilXkmocgoc_xhmq~wnqdmbb20$5$\
0$7$4$6(4/cbfiwZbyxZxwmnsruY~naxymnohtYcaXY~oibzsmYnZnzzu_msxZtx80$5$0$7$4$6(4/hnhvewliox~px60$5$\
0$7$4$6(4/ygxbodZneke40$5$0$7$4$6(4/~kyrtbfpljd80$5$0$7$4$6(4/ZqexrfmZsprp_oYxK0$5$0$7$4$6(4/bhfZ\
afnybste40$5$0$7$4$6(4/sploxlZerpWkXZx_alJ0$5$0$7$4$6(4/Xvpvle~tbnkspsYlodcttaYYhe20$5$0$7$4$6(4/\
WjlmyguZskslliwWbbqtuYmmpknlpokdebkWcD0$5$0$7$4$6(4/adqbrfuiK0$5$0$7$4$6(4/WmeXsaixqsZA0$5$0$7$4$\
6(4/qkuqWv_sfXhoxlfWJ0$5$0$7$4$6(4/chbyjta~eo60$5$0$7$4$6(4/jdnzXXvY10$5$0$7$4$6(4/o_ibtbqfWYYlzq\
qccl20$5$0$7$4$6(4/glhbarhdyeWwoZ~~kl20$5$0$7$4$6(4/kiyxmYsofgZgXYfjd10$5$0$7$4$6(4/siyorZgyc_whk\
advggh30$5$0$7$4$6(4/fm_tolmqnWvmZzmy10$5$0$7$4$6(4/hysjyfysnhZJ0$5$0$7$4$6(4/afcos~q_qsZXaA0$5$0\
$7$4$6(4/olrmldvwaa30$5$0$7$4$6(4/_wa~wpbskl~b50$5$0$7$4$6(4/mjXrZiiC3$~2/$~3#0(1/$uD#1$lA#1$u9#1\
$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/jumlWarh10$5$0$7$4$6(4/bznZchqusZWxkXwggpyiG0$5$0$7$4$6(4/hcan\
_zWbqZaqW60$5$0$7$4$6(4/Y~wvz~mtqyp_kqsnnvZhzlzfsj_mZfkhmxplle_dtcXuluZwoerhbspnlppv_lftriXw~dzZt\
gzez_pjXkpqmpzybeY_tmhmmljZYyxnfWmrbxamlZvesqqxcfcwxtZxtZrfwvbhzw10$5$0$7$4$6(4/qphy~nktsmazdvXsz\
arYrcrngplbZfWaZZuYafXX_hmYcccyquwrZibYWtfoE0$5$0$7$4$6(4/flpXcun_mfvhZwY_kXkqaeisboYymmhpiapx_wz\
xYorpuvqpftXqlneuafmeqummsupyzsvp10$5$0$7$4$6(4/qijwdybrupfkpt~nWmflwwpy40$U/qusepohbefN0$U/Y_dqn\
eXvds10$5$0$7$4$6(4/e_titlbtcixqxzich20$5$0$7$4$6(4/pugybZqrmpwYiv~zxzhtZwZf20$5$0$7$4$6(4/Zyrjtf\
~dbz~jfx~kqcj20$U/pqgrl~wqdXwfv40$U/tawixexrxXczklthlpcXkpYjeZdpmittifckwP0$5$0$7$4$6(4/hfwxs~gdl\
a80$5$0$7$4$6(4/lkjcfsrXXxspqD0$5$0$7$4$6(4/tawv_cznzquewjxnrpWiyacfdfbyvhfgdogxWcerXo__ipgiwbupf\
pq10$5$0$7$4$6(4/pkzecdwmunjeciweYfYvez70$5$0$7$4$6(4/qeaZna~ercpmjwfuzixcesmA0$5$0$7$4$6(4/tc~~u\
kX_pbcZdWuE0$5$0$7$4$6(4/l_oYWpaweZyXnYXbojobf_WeXpsii_i_wvtqG0$5$0$7$4$6(4/lfXbugqsjcnaypWXhbX10\
$5$0$7$4$6(4/asabfhZe20$5$0$7$4$6(4/cskpe_wt~jZzbfvpszXqwaZWalmjvegqqlgxfsabZfkrdzvukqqbjhdmniYc~\
rysufplYyfyY20$5$0$7$4$6(4/WokfknjJ0$5$0$7$4$6(4/bzwesYD0$U/nWZ~avr30$5$0$7$4$6(4/Wx~tWdtbbetgM0$\
l1/WdYnhfoiy70$5$0$7$4$6(4/azm_Wu~av_j~bihfgfjqam~YXvqnmsgeaxfxdoyzjrfziuyvwWs~lxesugxia_bqzmykzf\
tYlmXjwqwpmiuapgZadsutgqnhay10$5$0$7$4$6(4/Yv~Yhymczt_tzdWkgmfwmbzxWqioWoyxviuejgzjtoboogcarzzyXb\
yh~~rcWmkhox_tgrlfJ0$5$0$7$4$6(4/klt~tdzXXU0$5$0$7$4$6(4/rqYYeXxWgxixjsgtecYwvuWmbZreD0$5$0$7$4$6\
(4/knXvnXkYH0$5$0$7$4$6(4/pkueXobvcz_k20$5$0$7$4$6(4/wcbqtdXpyuvnhvno~usqlcmueyhdipWYhf_jpledaeaz\
~jzW20$5$0$7$4$6(4/bW_bsXksjuzhdkkkkxjbu20$5$0$7$4$6(4/~gvhdfkgejiB0$5$0$7$4$6(4/WvlreouifzpZbfva\
ZevcjmiydXqyY~XszlZXwlkkoq_XopitYjqbfWkdzjhajn~bht~10$U/Wotbj~hcirC0$5$0$7$4$6(4/YpbcZcwuzlYD0$5$\
0$7$4$6(4/~gvazmfgj10$5$0$7$4$6(4/tsvreasenw~vra10$5$0$7$4$6(4/aqu_vcWwxa_tL0$5$0$7$4$6(4/kwmxwtj\
xuoph80$5$0$7$4$6(4/hwmWZmqvc40$5$0$7$4$6(4/Xfxz~w~vtrufyvfyldqq~a80$5$0$7$4$6(4/XdkrxllqcrehXbjW\
WfrlWaehpf84$~2/$~3#0(1/$~2/$1/$X3$v6#0(1#2|#4|$tV$v6#0(1#2|$v6#0(1#2|#4^$v6#0(1#2|$c3#4#3(2^(3(2\
/nyXkovnzxzefeg40$5$0$7$4$6(4/aycflzewYkxaxvm20$5$0$7$4$6(4/lgtcYpopdikw50$5$0$7$4$6(4/tbbjsn~cej\
meyY10$5$0$7$4$6(4/epxXrbXxjet80$5$0$7$4$6(4/zcko~ofikepufkqmbkcypZbslWF0$5$0$7$4$6(4/jkekrcmqXY~\
kdfs10$5$0$7$4$6(4/agilrxphkkmy40$5$0$7$4$6(4/ch_glXttfkr10$5$0$7$4$6(4/_kxzxv~yqglxgsyZqwr50$5$0\
$7$4$6(4/ZeWzrzXowwrsYworxgcboylvubwtovvhYuasb20$5$0$7$4$6(4/ziu~ujhsWoftkWZbiWcZebmsalZfmcfwD0$5\
$0$7$4$6(4/ruWWk~volF0$5$0$7$4$6(4/dzgYtyWdtngxcW12$~2/$~3#0(1/$X3#1$c3#1#0(2(2/rgmptqbp10$U/Wgxw\
gupytyjnv_kbdr~YjqS0$U/dswuvriXxgZvyWrhlhswlw~yviuiZh~sjpmoWil_wwwWy_30$5$0$7$4$6(4/vgXacy~puWtzt\
40$5$0$7$4$6(4/wqaoufuWcWytXpbqk30$5$0$7$4$6(4/cYko~rqgzfnG0$5$0$7$4$6(4/XzqmYyS0$U/qgdej~fhifijx\
uR0$U/Xb_ycozul~wunXu~dfYybivfsgytg50$U/ZhnsaxcjdiZWdZYzxiXxoezY~ozuW~bu_uqjvlw_ilr60$l1/prhkllh4\
0$U/tlfymjjpzhgohb__gizZhxfwq10$l1/YlxzyZl~vZpgYdG0$l1/gxzjxqbmabrWalcojakp50$U/lWtXtrtmhsn10$U/c\
b_aw~ptkXXue_tZM0$U/~moxdifwoXdwcnkrgtitXebfjk_fWuxtkcWzuhdXzxomW~vftptkwzomc60$U/X~ikwgnujmazreW\
hbmxcmlwlqX_10$5$0$7$4$6(4/cmue_xvzdupedp~ekrYsfeB0$5$0$7$4$6(4/is~dYetjfWyZfbYelegzpl~avkgWgWugk\
kuimqWX~lgZyZlZcbuufzvjlniA0$5$0$7$4$6(4/nq~wjbdscYWutrktev40$5$0$7$4$6(4/hkdgu___qWwnU0$l1/_qwys\
w~30$l1/bhokcyWofuYtcebem10$l1/oWaXXaeogg~dehe20$l1/t_tyoXZwiq20$l1/ueslYvzG0$l1/dv~ng_vd10$l1/aW\
kkE0$U/qqgqXbYmZX_mkzvy20$5$h1$c5$q5$r5(4/lopbrjnhzwuWYku70$5$h1$c5$q5$r5(4/mWixdsrXZeyW80$5$h1$c\
5$q5$r5(4/peavvh~phscfrvd10$5$h1$c5$q5$r5(4/Yyh~aeerlWbkWa~izy80$5$h1$c5$q5$r5(4/jauZWlabe60$5$h1\
$c5$q5$r5(4/bsqcYfWuym70$5$h1$c5$q5$r5(4/fyyXigh10$5$h1$c5$q5$r5(4/ha~WvcvlZYmi30$5$h1$c5$q5$r5(4\
/XovYknxX20$5$h1$c5$q5$r5(4/pWZegWXpasG0$5$h1$c5$q5$r5(4/dysgss~kzipnyozlrelfhK0$5$h1$c5$q5$r5(4/\
nhvx_cdkfugs20$5$h1$c5$q5$r5(4/egykglzm30$5$h1$c5$q5$r5(4/gabhZxZ__10$5$h1$c5$q5$r5(4/lgdZs~piWmf\
cpYlfzdyru_rlnrqlkwgonYaU0$5$h1$c5$q5$r5(4/d_izbpZzZtnafZwfcaY10$5$h1$c5$q5$r5(4/ekzxZx~urrsoW_sg\
_ZbXlm20$U/mmZaXZmclvpbWhykevxiYyZtdmtZgylZ_S0$U/peXazktvcsjemmgsyrfpZwrohepblwdbjh10$U/oqfpooggh\
eaXnnwolznWkrqD0$U/bisgdleZjYfxlqccxZYpltveouriX~YhldW~vwxhZ_bmbWgmsynodtasg_idrg_iYkhpo_Zhscrdd_\
mp60$U/xWavXdersmZcrA0$U/uoez~mc~dw_YpYneYfZquhwkrl~pgW_WR0$U/brwxr~rgdmosmll_xw~stiZpWbmfwX30$l1\
/bvjptyXadavlXaZD0$U/lnXf_aw~pzj10$U/r_hw~XmqwbhvembsY~yrwY10$U/ojjtyka~pzj10$U/qgtlwdljzfdlkj_ir\
e~mfyjgrcuc10$U/Y~za_XzYjZadlWbzX~YsmiZwT0$U/lyncy~Wtxmyqjyvspeldqxfgrcuc10$l1/WnWmlfpbrZgcR0$U/f\
l~nljkgYjt_uo~txponeYjWebkWdtL0$U/pcfvYynxk90$U/riYsdompouuY80$U/ZixnodwobpvjvdZqpynmjqxfE0$U/abh\
xz~rcannWWb~XiC0$U/Yq~WdZb_10$U/wuhnr_ZxW_Yyztrez32$j1/$X9#0(1/$u6$J#1$e3#1$n6#1$h5#1#0(2(2(2(2$t\
b1#1$~F#1#0(2(2(2/akjf_rnpdhD0$U/iWpZfZwbC0$U/_wgufvimjyXur22$ZC/$mK#0(1/$xF$iR#1$dc1#1$zm1#1#0(2\
(2(2$sb1#1#0(2(2/bsZqqauzjZvyjwicjjiZgrulX22$ZC/$mK#0(1/$xF$iR#1$dc1#1$zm1#1#0(2(2(2$sb1#1#0(2(2/\
o_Yityndafm~XzYktkahwtocfu~jxjswfhYyqltgvcjcqscjxX~~cfw_uotYgkcWv_dq_kM2$j1/$i8#0(1/$u6$Zn2#1(1$~\
k2$s7#1#0(3(2/YgbokikWYjz~tyr10$5$0$7$4$6(4/oWuqlXh~uweichkcj~80$5$0$7$4$6(4/eqlugaWqzonYuss_mzrq\
fxXpsecvg_ubkzotuhYgYm_egrf60$5$0$7$4$6(4/gyim~~dsuvzocteZM0$5$0$7$4$6(4/Z_tsXuY~pouYeXpudjfrzY10\
$5$h1$c5$q5$r5(4/gZouesO0$5$h1$c5$q5$r5(4/gldxjrO0$U/oZlramae_A0$l1/oZlramae_A0$l1/YsrdndvioedB0$\
X3$~V$h1$c5$q5$r5$h1$a3$h1$fG(2$Y6$h1$nP$eP(3$mP$h1$a3$h1$fG(2$q5$r5(4(8$c3$~V$h1$c5$q5$r5$h1$a3$\
h1$fG(2$Y6$h1$nP$eP(3$mP$h1$a3$h1$fG(2$q5$r5(4(8$ym1$h1$c5$q5$r5$h1$c5$Y6$h1$nP$eP(3$mP$h1$a3$h1$\
fG(2$q5$r5(4(8(2(2/wYvWmqidoa10$X3$~V$h1$c5$q5$r5$h1$a3$h1$fG(2$Y6$h1$nP$eP(3$mP$h1$a3$h1$fG(2$q5\
$r5(4(8$c3$~V$h1$c5$q5$r5$h1$a3$h1$fG(2$Y6$h1$nP$eP(3$mP$h1$a3$h1$fG(2$q5$r5(4(8$ym1$h1$c5$q5$r5$\
h1$c5$Y6$h1$nP$eP(3$mP$h1$a3$h1$fG(2$q5$r5(4(8(2(2/dY~nnel20$5$0$7$4$6(4/qqulWdXbkhpwB0$5$0$7$4$6\
(4/chim_qgeXWzxucB0$5$0$7$4$6(4/hdtk_Zytk_ez~l~10$5$h1$c5$q5$r5(4/fnxrwH0$5$h1$c5$q5$r5(4/_aybZxX\
x10$5$0$7$4$6(4/a~tykfgywZlczjcvnXyF0$5$h1$c5$q5$r5(4/hdhesmanmoja_i40$5$0$7$4$6(4/gbhkkWkaeZ20$5\
$h1$c5$q5$r5(4/nqlXWpgYglrcabybdm90$5$h1$c5$q5$r5(4/wusyaWI0$5$0$7$4$6(4/fawWaxq_egXieZwvc~uzencu\
ck50$5$h1$c5$q5$r5(4/gsljgqXX_WYiZw80$5$0$7$4$6(4/tsWiljrWagcY10$5$0$7$4$6(4/iuxukluZn20$5$0$7$4$\
6(4/bgnvgyfE0$5$0$7$4$6(4/pqvcnqdalzbgebegoWXvuxx62$j1/$i8#0(1/$u6#1#0(2/cszngtXaZ62$j1/$i8#0(1/$\
u6#1#0(2/oqwfWeYoehxyoZkqwXZfeggnsk_80$l1/fsZW~fdrqa~WzZWpbqffYZjyktvih~azYvXgG0$l1/wqugl~fcce_rX\
yx30$l1/mqjqXmyikyZdWyx30$l1/csugqZ~uwcfWapmuE0$l1/iiWzkfhllWZxvZcq20$l1/byWbXYffZpWjoylvzxvzlhs2\
0$l1/Ymib~zfpcexybWzqpD0$l1/XmoqZkhyYignw_xwujkbuWebpaC0$l1/bwrmofknxamshnuegZy10$l1/eZcgZqbaWWio\
hawckcjtmncZYXwy_actlmnzgV0$l1/fnpfmjakeeiwd_kvcoiwWt~XgikW~YcWZiXhA0$l1/YgbsmY_iXXssdjvzE0$l1/en\
bsm~hptlyxZeyrdjX~qgdigxzxqxrYYvuwecfobkyxuutictayz80$l1/gntbYt~fnklvlcvwqsveZo~shaqhhfreniyitqyh\
vXakajcusro90$U/_XtdU0$l1/jYebbWqXZWZYomkuhxoiaxhwrqcwXsi_nrruF0$l1/aygkq_eq_ceqbbfqv10$l1/Yygmtm\
toxwXlv_zitW70$l1/godwnv_xYlpbbZXXYulloysrdlI0$l1/mmygquWcdmcxajugvhappqkmlXhq_iwXXkv80$l1/kbttpl\
vgju_Wd10$l1/hwlbxysbgq_dqYaor_~e_glzrq_i_cnYWme40$l1/loeqtYXbcfYX_efYnzlropapcYzagsvwe10$l1/wixe\
zywtbkzXztgx_ZYkq~lzdwadj~YbM0$l1/gukwzocW~_p_lhet40$l1/i_h_jyzzg_eiybzofxcwuxvhbircZxucilpXthagr\
jZD0$l1/neqhrWjdYsfWxmjzorpsd~qqpkeXeax~zoza_rm~W~uXZZe50$l1/YWjbhZ_tpvltaXZisxQ0$l1/YiY_rroXvd80\
$l1/qesovydkn_fdhvuehXiZuhqs_mt_zc~snyngzkrv80$l1/rWoglfvoihiwg~wlmjrZpZibXZxt~b_XYZqkllthyosXC0$\
l1/caumccnzdbwfljizifnouqdjC0$l1/Yodvtw_kdhq~jssqhr~rpeixc90$l1/igwcgu~nnmqsdwgcwgsyzsxnkxoY30$l1\
/uwgthx_Xu~habwknzpeqcgzqseq10$l1/hwwXjkWtXWzjytX~zgZly~jueYjofiuaektxuG0$l1/ne~eto~wWkzfgog_tbZv\
kXZogcZaYbeXgordZ40$l1/vo_pnXliXf40$l1/jYauesjXqf~mlXYqimxmXzpxgxtufrynfi~R0$l1/juvf_vppoeXoe_XeX\
YzdYpjs~ximkzrrbWiufhjkui50$l1/jrbfjsstonbpnukglgvmaZmxctcuYbf_fiZz10$5$0$7$4$6(4/uulyzcWz_cgatqw\
anacsF0$5$0$7$4$6(4/XdfbmfnrvqdkmwWwgC0$l1/lpxodbkfvbmirlrXacaeYjXnof_h20$U/lqjtyznaykucyilqckfo7\
0$5$0$7$4$6(4/gxjjjo_zoWpz62$q4/$gM#0(1/$jG#1#0(2/amukq_J2$YA/$xX1#0(1/$aS#1#0(2/lbtuaij22$YA/$xX\
1#0(1/$aS#1#0(2/pfjxfij22$YA/$xX1#0(1/$aS#1#0(2/mZppnmj22$q4/$gM#0(1/$jG#1#0(2/Yw~ivWiqpkouqdgt10\
$U/h~oskuqcfnlboiwa~xwahmZ~kqyhqdWm_Ygn~10$U/fZdpZXobsmkkyyZt~ytzzgeX10$l1/fzkXqYbjZaxz_kjvtlyvts\
bnyjt_Wbk10$l1/hXkkbeyumiXczuwejiYgjjZp~uzp~rv32$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2\
(3/ppntaXskj~fgsckxE0$g2$3$q3$p3(3/qX~p_50$l1/ciXkeeigcy30$l1/ZbnWs~zflgj40$U/vwnfi_xgpc~nqpb80$U\
/_Yrzs_wrvZoytuXgXWtejjyupeX_cw~gub60$U/hzzjuZdupYn20$5$0$7$4$6(4/pisXfYgWbhs_YportW50$5$0$7$4$6(\
4/ysZorZlyZzo40$5$0$7$4$6(4/_qZub~XifWqv40$5$0$7$4$6(4/XZrWjztfifiycbWkhgnurykx43$~2/$~3#0(1/$uD#\
1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/Xs~zkxvibgZXA0$5$0$7$4$6(4/exvaxljx30$5$0$7$4$6(4/r\
Wp_jwzldjqc10$5$0$7$4$6(4/pqvq_Xqr~xuvjail80$5$0$7$4$6(4/nkz~rhdZcYsYnf_rffccwg30$5$0$7$4$6(4/hov\
jYatnxjjsj10$5$0$7$4$6(4/qnXkxmfb~nnqzxYvhca~xykypwYioXgcqayddfsdyl20$5$0$7$4$6(4/wyys~ZYarsrU0$5\
$0$7$4$6(4/cpbz_cizebV0$5$0$7$4$6(4/XjvmcbeWlvqvzk10$5$0$7$4$6(4/Xjnobzkcgj_ejZ~20$5$0$7$4$6(4/cp\
zzxfuWnXbYYgu70$5$0$7$4$6(4/~ubbe__gmztcnvksnZnmqg~iwbcg40$5$0$7$4$6(4/bZXfd~es60$5$0$7$4$6(4/kpn\
ysrYb~iYZlmWaoimf~fYiG0$5$0$7$4$6(4/qZZafcvxgaz_tqxxuokmqaup70$5$0$7$4$6(4/kpnyspjsjraYjuvmfwaiiy\
i~ajyY40$5$0$7$4$6(4/oZrycxhasrc~lZfrieWzqvyiyjU0$5$0$7$4$6(4/~w~tbvtblqeqktZstntyXhtiarxoXl~uvcY\
qcybrYhbxayvbpjcmu_WyzWb~g__sWW_he52$1/$tJ$C#0(1(1/$g2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2$pX1#1#0(2(\
3/ZmmxWcWkxwpXXhlq50$5$0$7$4$6(4/WZyW_~z60$5$0$7$4$6(4/YhurjalzWM0$5$0$7$4$6(4/ZZrbZrZsW63$j1/$X9\
#0(1/$li2#1$vo1#1$wK#1$tI#1$gI#1#0(2(2(2(2(2/$YF#2#1#0(3/YinwbtvixgyymWT3$j1/$X9#0(1/$li2#1$vo1#1\
$wK#1$tI#1$gI#1#0(2(2(2(2(2/$YF#2#1#0(3/eewq_kZknxnfih72$q4/$gM#0(1/$jG#1#0(2/ysamshhfttsdrptqx83\
$j1/$X9#0(1/$li2#1$vo1#1$wK#1$tI#1$gI#1#0(2(2(2(2(2/$YF#2#1#0(3/qijqyng32$q4/$gM#0(1/$jG#1#0(2/ky\
mzbvkjnG3$j1/$X9#0(1/$li2#1$vo1#1$wK#1$tI#1$gI#1#0(2(2(2(2(2/$YF#2#1#0(3/dcWuup~YuwqdR3$j1/$X9#0(\
1/$li2#1$vo1#1$wK#1$tI#1$gI#1#0(2(2(2(2(2/$YF#2#1#0(3/cmeZykgms~nlZgrY_Zxr13$j1/$X9#0(1/$li2#1$vo\
1#1$wK#1$tI#1$gI#1#0(2(2(2(2(2/$YF#2#1#0(3/iysanjlZg12$q4/$gM#0(1/$jG#1#0(2/XkyYsrt~cXmrksxg_Ydjo\
o_bvelhxlpkwXrp22$q4/$gM#0(1/$jG#1#0(2/imjo~nqlo22$q4/$gM#0(1/$jG#1#0(2/sidpvc38$~2/$~3#0(1/$bB#1\
#0(2/$fL#2#1(2/$0/$mX1#4#3#2#1#0(5/$lh1$~4#5#4#3#2(4(1/$~H#6#5#4#3#2#1(6/$X3$Wv2#7#6#5#4#3#2#1#0(\
8$wf1$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3$B$1$1$C#0(1^$~4#7#6#5#4(4(3$tW1$~4#7#6#5#4(4#1(2(6$bP#7#\
6#5#4#3#2#0(7$mH$n2#7#6#5#4#3#2(6$zR#7#6#5#4#3#2(6$yR#7#6#5#4#3#2(6$~4#7#6#5#4(4$hR#7#6#5#4#3#2$n\
B$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(7$a9$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(6(3(\
2/Wo_q~cif52$j1/$tY1#0(1/$u6#1$~F#1$tC#1#0(2(2(2/lYqeYknyq_qenrlD2$j1/$tY1#0(1/$u6#1$~F#1$tC#1#0(\
2(2(2/xq~X10$5$0$7$4$6(4/~_WncuZlxggniq10$5$0$7$4$6(4/cvzYlsxw~kbA0$5$0$7$4$6(4/~oWhltthr10$5$0$7\
$4$6(4/gvf_ao_uF0$5$0$7$4$6(4/mlzZdcZZvhtkrXv~g_B0$5$0$7$4$6(4/~mcxtueroWXoXZnpvz~p~akqsXrWp~lvj~\
WvpZZtdWhknabWmkcqzkosqnrzheej_xjeuxwsbksG0$5$0$7$4$6(4/WXumgjeXhieoewsgldlitwlqoiWyynkzYwdlZppZX\
yns~rg70$5$0$7$4$6(4/isvsZnqfboc10$5$0$7$4$6(4/nnrbruvdZYXz_lqyxpgdXypadvYYiri10$5$0$7$4$6(4/mnrm\
lfcdcj60$5$0$7$4$6(4/nnfj_deexzfuvXkw_ztfqzYfrZgtd10$5$0$7$4$6(4/iXW_hifiwtoiwrxppZorzwZugywoxYeW\
dW~l_ryig~ddcyry_lyp70$5$0$7$4$6(4/msbyba_YznyryweqcqepsryyjqfgvmK0$5$0$7$4$6(4/_cYWskeaqj30$l1/i\
ZWt_snZiw_piddq_oY10$5$0$7$4$6(4/_YthgaYWXxgle60$5$0$7$4$6(4/zennaa~uv_badyenWhfpcii50$5$0$7$4$6(\
4/dbbknuXjzvWcWzadkwszWiXdeWYccroebzbzuocdqthenipsmez_k_nblaeZrhX10$5$0$7$4$6(4/zgYrxpZha~tlogXya\
pabnury20$5$0$7$4$6(4/ndtx_Wytuxvg_abgdZC0$5$0$7$4$6(4/ZzvghirouoxrWsgcvgyeY~aYevghshq_uh~mioT0$5\
$0$7$4$6(4/dmZqiklWpsd_~aA0$5$0$7$4$6(4/bokzmcmYjcci_~wiWXyroWcjb~10$5$0$7$4$6(4/gcqalx~gZ~jylnbq\
sspw40$5$0$7$4$6(4/Wjrlr~WcfY_oT0$5$0$7$4$6(4/bjlozadnfwbrqyxZrkeB0$5$0$7$4$6(4/axveafoxtyoejalvi\
ptbmbhrbpjg50$5$0$7$4$6(4/~uilfjxkbYvbfti_zcZtdsbjwnudyqhianro_lYpm_spo90$5$0$7$4$6(4/zwvxmYZemrc\
xZZlhzozYmdt10$5$0$7$4$6(4/cbnnfpigqvv_dtl~phwypgZkeZdhvhbu62$~2/$~3#0(1/$X3$c2#1#0(2$_7#1#0(2(2/\
gexawWnZyxgjyhrgrayrohG0$5$0$7$4$6(4/Wzztzmhukpquhvf_vqyaR0$5$0$7$4$6(4/zcbdvkXrl_ZhtxsloeWZrYxnr\
bzufhgrdyjzzupijihxldxXZjxYa10$5$0$7$4$6(4/cZxgwpkbiqvrodfcYddZwnldigrprjWmlYZliaq10$5$0$7$4$6(4/\
gecdsno_dkwXvlzkfWjaejt~a~ponq10$5$0$7$4$6(4/vgndrg~jeXYfdp40$5$0$7$4$6(4/miygi_do~mmZwG0$5$0$7$4\
$6(4/fllnhvwXdb~40$5$0$7$4$6(4/gvgzmd~a~vgnD0$5$0$7$4$6(4/gbYwbqknzZycw40$U/lWetcmnZ~usaihap~hqlx\
wzxyl10$5$0$7$4$6(4/~irtruyplhvoaxhmimxfjZgzhsmkvuarxgttZZsr30$5$0$7$4$6(4/nvllXgfYbypixd50$5$0$7\
$4$6(4/gXgXtqyxWC0$5$0$7$4$6(4/gzjfcaqoW80$5$0$7$4$6(4/iecmtdxrYYs~gZzakbjsegrvklplE0$5$0$7$4$6(4\
/xcccaxpjjnijfcalsY_jsbzYlYplE0$5$0$7$4$6(4/a~zW_guuk_evnYupnXYnrxmekWaqfrhZtxvycozzmnqggszirjywn\
xekfdiwqkvxos30$5$0$7$4$6(4/YcmtXkseWE0$5$0$7$4$6(4/fjYamimyfZxM0$l1/xiocevvifissW~xZdn_uA0$l1/te\
XdXYip~f_~WjdziYaxzZ10$l1/ZaqzvdtXWrbxncvmqG0$U/iZilyjrvxjgg~ZmzawD0$l1/uizzavWltopuiq_~hl20$l1/x\
_ezYousaZgobgudrgf50$l1/d_dfpzdqkdXqXbbU0$l1/XwcbruyavaqaXamaXghefovtwmefjY30$5$0$7$4$6(4/jnjtiZl\
xgkjmD0$5$0$7$4$6(4/emjeWssqvlXZhtrytC0$5$h1$c5$q5$r5(4/XcbYgE0$5$h1$c5$q5$r5(4/xkozhoeflzhvmcbzi\
ghlaagXtroeqYZW60$U/lqa~os_40$l1/gkYXmf~uhah40$g2$3$q3$p3(3/nddqbibeuiwzzH0$U/khjdxqbutH0$U/ephnx\
_djkyqecjx_npWyZuWfuZO0$U/bZ~oXytouZc_Xl30$U/~ehxecurresWubtcewkjYWuWvwnr~i20$U/xccZZgWhYWoyYnuxY\
nxzlcWdfsD0$U/viyk~n~k~~c~gZqYsY20$U/ddbqeibWaiqeczhshoXV0$U/Xpp~yaaYeybqzXu60$l1/yW_YuxsdljxaZab\
y_A0$l1/rqwlibnssexb10$l1/c~XyvtofkhkdtXeyhla40$l1/vvxn10$l1/WZrwjrt30$l1/misry~auxYY_sWWltypv~fs\
niWccqmtR0$l1/_ahzalnXkoyphynn~ctXmx~rlxmgmqWZfgm20$U/aXha~zXehnvhflg~wpqugfciZjx~mik_iWXtftlmzcf\
lK0$l1/uYaowiqpdO0$U/hprgvjkZdosclT0$U/t~_stiZoZXD0$5$0$7$4$6(4/ZesxgbjyvR0$5$0$7$4$6(4/tmozpijwW\
voehevZqmbybN0$U/flbceZaX70$U/ysw~xYY30$5$0$7$4$6(4/km_ddi_nXhdW~tO2$Yr1/$xc2#0(1/$rg2#1#0(2/sYpt\
_pyubismp~xrtvcWWWoehqckcobvrgYureWkhonukdX_mxonaomzR2$Yr1/$xc2#0(1/$rg2#1#0(2/WoZXssM2$Yr1/$xc2#\
0(1/$rg2#1#0(2/nhpW~nj22$Yr1/$xc2#0(1/$rg2#1#0(2/phpW~nj22$Yr1/$xc2#0(1/$rg2#1#0(2/Xkm~bylajtokL2\
$Yr1/$xc2#0(1/$rg2#1#0(2/h_tZlmox12$Yr1/$xc2#0(1/$rg2#1#0(2/sugjcvwgcqA2$j1/$i8#0(1/$u6$J#1$e3#1$\
p7#1#0(2(2(2$tb1#1#0(2(2/igWuolR0$U/kYjtjy_fkbWuYpphZZ_Wir~xxvp_D0$U/ykXummzXu_dtbl~daW_ifXsYyvp_\
D0$5$0$7$4$6(4/oWpjnmn~idWg40$5$0$7$4$6(4/fynvfdwY~htx90$l1/ZgXqszy_F0$5$0$7$4$6(4/Ywsvim32$ZC/$m\
K#0(1/$xF#1#0(2/nphfggmrpl80$l1/tWqhecmP4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4\
#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/epdvZrmnWa20$g2$3$q3$p3(3/quxqXht_yatdWb10$g2$3$q3$p3(3/ts\
qXkwkv_chocnhZlf30$g2$3$q3$p3(3/eimby~ZnrcusJ0$g2$3$q3$p3(3/lmZuZbdehxYbowgXi~Xuugbf__p~ql20$g2$3\
$q3$p3(3/jjXkZiqjkXfdo30$5$0$7$4$6(4/cicxseD0$g2$3$q3$p3(3/nysrxbbtkabdiZaZucjcYzmzjfggtmp60$g2$3\
$q3$p3(3/jiizfoyqkxdYeq~Wnj_fpsllpdsfW20$g2$3$q3$p3(3/wwgriaibXmvsuzstosXzjdxpngf~wso~gXhqgiXgdwg\
tZcZqurg_lvi20$g2$3$q3$p3(3/mZlaxxjug_j40$5$0$7$4$6(4/YbYkfZhZi10$5$0$7$4$6(4/tspgvgoi30$5$0$7$4$\
6(4/bbfvtvebZ10$5$0$7$4$6(4/fjkzqiojscb~~uggWA0$U/lektu40$5$0$7$4$6(4/gitXhwuhiszdfndYvi_rmXnwvth\
ZYXygsnnoilrlqmxpX~xXxtly_uYlszvdfzdbgaZyeXdYcmqfxeygqnXtsjpagXsfyaum_armZyir_fjZR0$5$0$7$4$6(4/Y\
aw~ltWYdYZpffyjulmqZmxS0$5$0$7$4$6(4/pemcwngYbqrmffuWwygohgjkqrWvaspYq_mjYcgk~ueN0$5$0$7$4$6(4/Z_\
Xkc~h_nmoehwfZXzpsXuc20$l1/YopbbwiqzXch~Yps_xwrksvdwn_30$l1/nmZyaww_wYitZoK0$l1/uWkYl~30$l1/skuXl\
hdf20$l1/coZqXskd_dR0$l1/enlwbhzYtiW20$l1/eYtvyn70$l1/dsa_jr72$q4/$gM#0(1/$jG#1#0(2/kx~gvn14$j1/$\
X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/gltvt~b\
tedZxiZWnjXZyZwssbiyioeygWuB4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2\
#0(2(2(2(2(3/$aB#3#2#1#0(4/gbtqbxmrmfaZXg54$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$\
z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/a_YytyojiXeasrfnwZjqhhaXjbXsrnF4$j1/$X9#0(1/$XA#1(1/$yA#\
2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/WXunvl22$WF/$vg1#0(1/$ak1#\
1$hY3#1#0(2(2/eeskqyXwwwioA2$WF/$vg1#0(1/$ak1#1$hY3#1#0(2(2/xq~X10$U/jmksda_oxF0$U/~ZWyyE2$j1/$i8\
#0(1/$u6#1#0(2/mynkeWtvoA2$kG/$yH#0(1/$eI#1#0(2/poaqda~Ygknj82$kG/$yH#0(1/$eI#1#0(2/uoqdtabWfslrW\
12$kG/$yH#0(1/$eI#1#0(2/Zimewqbp12$j1/$i8#0(1/$u6#1#0(2/dq~m_omhaji_knxgvgyuxm62$j1/$i8#0(1/$u6#1\
#0(2/nhtkbusryumI2$j1/$i8#0(1/$u6#1#0(2/imtxYhYfjW82$j1/$i8#0(1/$u6#1#0(2/mfxum82$j1/$i8#0(1/$u6#\
1#0(2/siztaecmq~60$5$0$7$4$6(4/gnxXa_eM0$U/zgiyZpiio10$U/ZrWXcqiio10$U/jjvhcbdy80$U/qdZuyjdgn_P0$\
U/dalqX~Wcj80$U/YmzdfixYxnwusutdcqmmfzlghfhuchtktpdhh_vhXjh50$U/yYlx_ZyyiYU0$U/jtvYE0$U/hhfchljgX\
ljm~yufthjzwkcazghmbhjdhj~Yw40$U/hhfwdbxrolngWW~XarqshZeYtZa_XqkkvZ_emrylajXXjhkXeyzsqqgWi10$U/en\
vqWWka_bozlse_kxsX_e~iseqi_cwggW_~b_oorhfzw~iqdwYkmxmE0$U/hZ_zbhlwXfp~lo_o~vaZcsvenlpjxa20$U/ejnm\
pf_owWWxnyYmkmw_dxlhnqopdmffb10$U/ffbchqvshoXbksqfwdkbXXrhnqopdmffb10$U/gmejexJ0$U/YfYjbbhd40$U/f\
pnmkmfkrag30$5$0$7$4$6(4/kclyy~hhYXhprpWYaXWejzykzZxZtG0$5$0$7$4$6(4/bzdfdqgh~WWkfWogkjebYH0$5$0$\
7$4$6(4/xegyk~eibydl_jlWocirvZp10$5$0$7$4$6(4/akjf_rnpdhD0$5$0$7$4$6(4/WzmifbyYfldqv50$5$0$7$4$6(\
4/WfXdjqvcWdjbjN0$5$0$7$4$6(4/bfutxYp~wsni~fiWi~XyovG0$5$0$7$4$6(4/dZktrcnkdpdjdisiYun60$5$0$7$4$\
6(4/gnZwjjzeefrrwfhjjljvt_uydy40$5$0$7$4$6(4/kndhZ40$5$0$7$4$6(4/Zwmukrgocjueqgij~yysyygW~fqjssdp\
glizagYotwtkicenucfgar10$5$0$7$4$6(4/eWvdbgodjjxZe_ppjXoktbkvXvaosaszrazcZI0$U/iitckywzruyL0$U/pe\
criuelU0$U/lcWwxxojyL0$5$0$7$4$6(4/mydaWztilroXXxcsyuzbcviWjue~d10$5$0$7$4$6(4/knXauzlWbWx90$5$0$\
7$4$6(4/njjtqbehyvtqhkZhyudcskox~nkncltZxpdslhavpsvjzfcqmXvXywcyS0$5$0$7$4$6(4/y_swcbk_hhpc_sYYZh\
ta50$5$0$7$4$6(4/Wpuxjlf10$5$0$7$4$6(4/dmYkX_hfbmkmdYwmXugmcgnkzftazk10$5$0$7$4$6(4/bbvobhfxB0$5$\
0$7$4$6(4/vihphny_lst_ss~xpYg30$5$0$7$4$6(4/oio_ldpctubzk32$1/$tJ$C#0(1(1/$g2$h2#1#0(2$~E$f1#1#0(\
2$Z3$z2#1#0(2$_2#1#0(2(2$wA$f1#1#0(2$a3$f1#1#0(2$s2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2(2(2$g3$u4$w4#\
1#0(2(5$hD$f1#1#0(2$s2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2(2$g3$u4$w4#1#0(2(5$gF$f1#1#0(2$iF#1#0(2(2$\
zC$f1#1#0(2$a3$f1#1#0(2$s2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2(2(2$g3$u4$w4#1#0(2(5(6$uH#1#0(2(3/nplb\
kzYkYfhrp15$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$lh1$~4#3#2#1#0(4(1/$X3$~u2$~4#4#3#2#1(4#0#4#3(4$qZ2#4\
#3$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3$B$1$1$C#0(1^$~4#4#3#2#1(4(3$tW1$~4#4#3#2#1(4#0(2(6(3(2/q_js\
eijszY11$_9/$g2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3\
$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(\
1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2\
(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(\
1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(\
1(2(5$gF$f1$B$1$1$C#0(1^#0(3$L#0(1(2$iF$B$1$1$C#0(1^#0(3$L#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2\
$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$\
B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$L#0(1(2(\
3/qijqyng31$_9/$g2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#\
0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L\
#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(\
2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L\
#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L\
#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$L#0(1(2$iF$B$1$1$C#0(1^#0(3$L#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$L#0(\
1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$\
_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$L#0(1\
(2(3/XuWweZyZtsumpduXpT0$5$0$7$4$6(4/cybchdtpzgm~rZgZyggubZ50$5$0$7$4$6(4/XakoiimrfcqlzeznccttxcW\
W60$5$0$7$4$6(4/hndncZ70$5$0$7$4$6(4/d~zwaxhkxXxI6$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2\
(2/$_9/$ZP#3#2#1#0(4/$s3#4(1/$X3$kM#5#4#3#2#1#0(6$mH#5#4#3#2#1#0(6(2/qecbiz96$~2/$~3#0(1/$uD#1$lA\
#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$s3#4(1/$X3$kM#5#4#3#2#1#0(6$mH#5#4#3#2#1#0(6(2/r\
m_sWeZpm36$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$s3#4(1/$X3$kM#5#4#\
3#2#1#0(6$mH#5#4#3#2#1#0(6(2/dWvcipWbcffc50$5$0$7$4$6(4/tiYzZgZsdiq~mnsxosI0$5$0$7$4$6(4/X_itWYrX\
pi33$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/swmsyjzWfsZZc10$5$0$7$4$6(4/Zsg\
qfdgmbjgkouqpvjN0$5$0$7$4$6(4/gh~ZrgqeqM0$5$0$7$4$6(4/epo~exgvrM0$5$0$7$4$6(4/YqubdfWhZbkE0$5$0$7\
$4$6(4/b~igxWzpqY10$5$0$7$4$6(4/oexXrzanfZ_WyX50$g2$3$q3$p3(3/ZsgZjrXcwqrqWjm90$g2$3$q3$p3(3/eqfh\
bajmule10$g2$3$q3$p3(3/ccmkyocqakskl90$5$0$7$4$6(4/z_wmXxy~zjgi~_YfvV0$5$0$7$4$6(4/fsqwdtfWYr~jWk\
j50$5$0$7$4$6(4/gnhvbolqmpWmk_kaWa~Xeddgedsggkygfk_i~d10$5$0$7$4$6(4/_qukub40$5$0$7$4$6(4/zXtsept\
s30$l1/wrpqhrwmyzfdYgjvnZhnf50$5$0$7$4$6(4/Za_nrsiogykeplZsosyrtzsl_nhfh~yYrxyvuowl10$5$0$7$4$6(4\
/ggxkrtdXc~hfbbxYhh~ekjI0$5$0$7$4$6(4/psfouejnkuzrccmxmfYbvqdx_jkewyfX20$5$0$7$4$6(4/mwwsiXpapnZ~\
hjZeanvWF0$5$0$7$4$6(4/egn_pzvubbh~iD0$5$0$7$4$6(4/bh_dnszqL0$5$0$7$4$6(4/XyhfkaayiYU0$5$0$7$4$6(\
4/ZnWXdfwvez20$5$0$7$4$6(4/glxntvm20$5$0$7$4$6(4/ysmegta20$5$0$7$4$6(4/jgXZzsjmYvZpvh20$5$0$7$4$6\
(4/dlZzpddiXC0$5$0$7$4$6(4/ah_wsvYdytfXk~exi10$5$0$7$4$6(4/xttx_Zz70$5$0$7$4$6(4/hiydeobwx_Xkxt_r\
sdiI0$5$0$7$4$6(4/tumuiaWhbhWce~brzfx90$5$0$7$4$6(4/fionYdzusXzvxufpydouM0$5$0$7$4$6(4/a_XzfX_qWk\
kbbWsZoszcmdhdimbbz90$5$0$7$4$6(4/ZpW_gehaglj~O0$5$0$7$4$6(4/crjjonpxgXg80$5$0$7$4$6(4/iycatrgei3\
0$5$0$7$4$6(4/zYxpqdakZreap20$5$0$7$4$6(4/Xrjtdlmfjs__12$~2/$~3#0(1/$X3#1$c3#1#0(2(2/kskqudpWoysW\
ioWrbwV0$l1/hoos_d_iYYW~I0$l1/mkzoXxcaduvB0$l1/nmtegdqpnzi60$l1/hgiw~v~~mqp70$l1/oaqnypc_zWldnj10\
$l1/eehokiqocn_oroqi10$U/X~dfsYD0$U/hlhrew~fvY~rlnnmkqvbncaafwlegZz~~nmZagWyd_crfiegxji10$l1/Ygi_\
pi_suA0$5$0$7$4$6(4/bestjXYovdtx_zbsudXaZwbWriX_otA0$5$0$7$4$6(4/Xesliggavzthjje20$5$0$7$4$6(4/ai\
ojeijZycolv70$5$0$7$4$6(4/XkiXaoxlocbvkuvivH0$5$0$7$4$6(4/eq~gifp20$5$0$7$4$6(4/WkzbjpzD0$5$0$7$4\
$6(4/cublrvXwtelwin_mlfllpwuujw~akH0$5$h1$c5$q5$r5(4/bqfnubXXwm40$l1/twijtsytdXlXqoWkoqldodYfgb60\
$l1/nwwZyqnqZqgijrf40$l1/a_hvZbetG0$5$h1$c5$q5$r5(4/aaqzzZYyXjWhamgex~ocb10$U/Yseigsee10$U/eZpnna\
cYYrWgeh20$U/gkhcmzWuZYN0$l1/nYqr~YcXXtY20$U/ywhbqptD0$U/lkjZWqzuhah40$U/aWphbgXyvsgjy_20$U/pnvqe\
ym~10$U/aYlmr_eddWjdwysdozYXpvynwvigklu~q30$5$0$7$4$6(4/kginZbyZWT0$5$0$7$4$6(4/XgyvbqqnathH0$l1/\
Xys_hywgzE0$l1/ywq_wuv10$5$0$7$4$6(4/hupWqqxri_w~60$5$0$7$4$6(4/jptowwcsvgXXwpdhM0$5$h1$c5$q5$r5(\
4/eplsjWqstyn60$5$h1$c5$q5$r5(4/gdnZotWsnjlk30$5$0$7$4$6(4/fiybmbY10$X3$~V$h1$c5$q5$r5$h1$a3$h1$f\
G(2$Y6$h1$nP$eP(3$mP$h1$a3$h1$fG(2$q5$r5(4(8$c3$~V$h1$c5$q5$r5$h1$a3$h1$fG(2$Y6$h1$nP$eP(3$mP$h1$\
a3$h1$fG(2$q5$r5(4(8$ym1$h1$c5$q5$r5$h1$c5$Y6$h1$nP$eP(3$mP$h1$a3$h1$fG(2$q5$r5(4(8(2(2/Xqabeezw_\
hraXpbvXW60$X3$~V$h1$c5$q5$r5$h1$a3$h1$fG(2$Y6$h1$nP$eP(3$mP$h1$a3$h1$fG(2$q5$r5(4(8$c3$~V$h1$c5$\
q5$r5$h1$a3$h1$fG(2$Y6$h1$nP$eP(3$mP$h1$a3$h1$fG(2$q5$r5(4(8$ym1$h1$c5$q5$r5$h1$c5$Y6$h1$nP$eP(3$\
mP$h1$a3$h1$fG(2$q5$r5(4(8(2(2/wWqZxYceoa10$5$0$7$4$6(4/syduve~g~lA0$5$0$7$4$6(4/YtWsW_rXmhcxp10$\
5$0$7$4$6(4/frdxpaZZmrhxo~nWttml_20$5$0$7$4$6(4/wiotxfXgwuheobbrbkmJ0$5$h1$c5$q5$r5(4/dquqyqtejhX\
zr10$5$h1$c5$q5$r5(4/YkYnwcyF0$l1/glbisXZ20$5$h1$c5$q5$r5(4/uWuliofdxn90$5$0$7$4$6(4/pgcuXgjkxWsz\
sih~oachjl60$5$0$7$4$6(4/qWZuvwlT0$5$0$7$4$6(4/endYtXsYngE0$U/iqkwlmzl~WcypsyhtZWevdl_aYhuYxX_qWP\
0$5$0$7$4$6(4/enhozq_kcjzdS0$5$0$7$4$6(4/WYZwtYcdfazE0$5$0$7$4$6(4/ytnpX80$5$0$7$4$6(4/jzpbyC0$5$\
0$7$4$6(4/lkjeeoZvWB0$5$0$7$4$6(4/rmtngWbpZy70$5$0$7$4$6(4/nZpydfunrze40$l1/jYfuZmefheoaeZaj20$l1\
/jpbXnzuXrXlwmxepfqXD0$l1/ophipkkoynrzWimpwxqe~ZrjhWuXeWyupkgcmbjoqvZxucYmZilbuulYZbhWciW10$5$0$7\
$4$6(4/ldlkcaA0$l1/pptYt~bskoXkkdgj_ff~mi_ohlS0$l1/qnr~eq~jWYvctiXm10$5$0$7$4$6(4/YvYhWtkpbbf22$j\
1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/weifkaayiYU0$l1/iZalZtokjWgbrdyqkfufhpXqWy~Xjml\
pzqctyyjbYptpbH0$U/gXkZZvYtvjuhYkg_bydzjtfrW_mwhfpa_q20$l1/hxYfvYaj~nxkYYYvgqylmgh_yk40$l1/afXbnX\
ocm_ujXglcfwfyrXzxYhhtdtZWZnn20$l1/fxceZWpiYizWaZjdYksxwuZfeqYw~_laA0$l1/ehZlivZbk~_gwdzZvqqsl~na\
ZiwpytYx30$5$0$7$4$6(4/biYvzbhmhuY_yifp10$5$0$7$4$6(4/yq_hlxtlXXiwsnWqh60$5$0$7$4$6(4/woqZjlbZigx\
X90$5$0$7$4$6(4/ocWk_q_WaeenWjffegy~m_s10$5$0$7$4$6(4/vWjZkWdsiuqbethpnvyocfhbXxgzjlXhxhjcetkaXcn\
Xlyzcnqu~WtopZocewh_Ydp_pvqdcmdemuoojYxwg_i~b20$5$0$7$4$6(4/jWkbiqdWW~Ynqujti~dkupfxngsjtkztYYorz\
xytkfk_wfgoenvhdxmvYfiZZZmdcsbszt30$5$h1$c5$q5$r5(4/kaaXkXXcj80$5$0$7$4$6(4/hebYjqYjkdYrkecctqeZa\
rxrysfiiooiyhz10$5$0$7$4$6(4/fyWbjjjYWsyYqjizgtXkWozmw_YlbolpmrvjmlckwgrzomptXzusyzhcaxoYzyrfjulu\
tifybWnbgmb10$5$0$7$4$6(4/jehduhYilrobvbuna50$5$h1$c5$q5$r5(4/p_Yrvs_rdjvbahQ0$5$0$7$4$6(4/vustig\
ytqw_jtpYYzeqq70$5$0$7$4$6(4/hlhjwvwpzfzZ50$5$0$7$4$6(4/Wggyfll_jcvmdjsv~WruwqhutzwtyZarwyoznkqmZ\
pfZvbqilvzvvubuukYyrt~oZb20$5$0$7$4$6(4/WWpum_eqvWoaxbh_w~g10$5$0$7$4$6(4/qagfxWwjhaYmXpleczqo30$\
5$0$7$4$6(4/gnxXjxhcxB0$5$0$7$4$6(4/xexkZxcf~30$5$0$7$4$6(4/hlZksdw30$5$0$7$4$6(4/uaWktxyhel_E0$5\
$0$7$4$6(4/memkYrdhr90$5$0$7$4$6(4/kYllmmxZxzxWfxnZ10$5$0$7$4$6(4/nuhnflcgZrjwuzroi60$5$0$7$4$6(4\
/m_tYyyXckZvzceq60$5$0$7$4$6(4/y_dtedk_kmyrvmmnl10$5$0$7$4$6(4/warr~prwxtvXxhyon51$0/$5$0$7$4$6(4\
/swswrisrhis40$5$0$7$4$6(4/oyXvrrdkpZwmngqyiP1$0/$5$0$7$4$6(4/kWqsstzfygmH0$5$0$7$4$6(4/kqwrelcZl\
sgecaoa80$5$0$7$4$6(4/gyXpewqarthhxkuY~Y20$5$0$7$4$6(4/WsbWkbgWv~l_pnYq10$5$0$7$4$6(4/fitqX~mtt_m\
frybdjj80$5$0$7$4$6(4/umfolijs~fwxWWa_YX21$0/$5$0$7$4$6(4/y_ulWlZgfebk11$0/$5$0$7$4$6(4/byXbhvp_z\
bimrvjuB1$0/$5$0$7$4$6(4/vkuxvqccrZgW40$5$0$7$4$6(4/vZnr_X80$5$0$7$4$6(4/uptZbp40$5$0$7$4$6(4/tur\
khzWpXqdZ_hbiqpz~lg~20$5$0$7$4$6(4/rwciwmrlpkZpecbclevruubq_fbWvyvrse~70$5$0$7$4$6(4/Z_d_Ybsd_jje\
rgmYw~kowdrYgn~fWWtZqcwsI0$5$0$7$4$6(4/bbaoeiT0$5$0$7$4$6(4/nprivmWni10$g2$3$q3$p3(3/oWpjnmn~idWg\
40$g2$3$q3$p3(3/rYl_tzfgeoY~Xhwrdfvwlj50$g2$3$q3$p3(3/Wo_q~cif50$5$0$7$4$6(4/pa_kqojimh_Z~xgXaz20\
$5$0$7$4$6(4/rgnurblfhzwXdwk30$5$0$7$4$6(4/ukzeZ~msZimiu~huxsvrbuZkeve30$5$0$7$4$6(4/rucherp_fvgp\
aaf_bihZexpgrvlh~bdudymzlXaf~k20$5$0$7$4$6(4/XZqYZurf_rkbpwva~YqjcqheWme_q90$5$0$7$4$6(4/Xx~tobm~\
byk~_cXeekfwftwomWXgwx~a~fxtYWecfnqzibrggwakfve10$5$0$7$4$6(4/Wq_nvlxzdiy_asjvwzqvboxttytyxgydsvr\
XwhnWXlql30$5$0$7$4$6(4/pZlqutdZeN0$5$0$7$4$6(4/spxwzhlasmXxXwbtYfjZWtWgv~naxkqWyywexmWgecn~Wqe_z\
uvZsjWI0$5$0$7$4$6(4/eZ~xoYpXWuXftnr~rtpWwrYW10$5$0$7$4$6(4/_szxmorhYWoqiYXvsawyttaloC0$5$0$7$4$6\
(4/wkyxnruyvqxtWpf_XacbwsWntN0$5$0$7$4$6(4/hgxilutmchnlltsiWhovllmZ__P0$5$0$7$4$6(4/onxa~letapdul\
uwptjjaacnXqrmsrtzooxwrxgiXprcaedj~efismqxr~qmopztyaZXWuilzhupq_agyinfrlYxhmwrzc80$5$0$7$4$6(4/ql\
fzyfg63$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/WWffsbghf~kmgxZpgaedvXZzjYtkfwybcY_qkoYujyR0$5$\
0$7$4$6(4/vpbXXgvnbowWv_sacqtlk~ZlibtjWmYdgrrbvl_io_wZbgixzco_70$5$0$7$4$6(4/olliz_dn_ptoZWwZso_c\
kimud40$5$0$7$4$6(4/onxfjjwiwwrWdixi~umrmxZfWXd_ufA0$5$0$7$4$6(4/klvvzxXZnZdbw30$5$0$7$4$6(4/mndt\
xwsZrG0$5$0$7$4$6(4/bzqxj~i_rppP0$5$0$7$4$6(4/abYkWwoZjlxYYixedrE0$5$0$7$4$6(4/Zbqkdjpn~wj20$5$0$\
7$4$6(4/djht_vdv~yxoWqbmYji60$5$0$7$4$6(4/zilXXYx_pf~Xdnrqpqwut__eXx20$5$0$7$4$6(4/iZaoaswpme40$5\
$0$7$4$6(4/WrykrwwXnjrcumnXtpthaybmtmqogrYybaxw_q90$5$0$7$4$6(4/eplntu_qgq~cYgybffl~_jhiWqWybjynn\
yayWbcghuntibW20$5$0$7$4$6(4/cjbotYsYjtyryWw_fdkbvq50$5$0$7$4$6(4/ep~bjp_cmYz_J0$5$0$7$4$6(4/kZd~\
vpy10$5$0$7$4$6(4/mjhjmxZldgwb30$5$0$7$4$6(4/pbjggoy10$5$0$7$4$6(4/mpxgkXZ_XpbXkYomzhY_cpcnb_kfwp\
zX~rl10$g2$3$q3$p3(3/dgsbtWydvzxhxckY10$5$0$7$4$6(4/mnfn~cziordib~om_vbpnrbtkiuh_q10$5$0$7$4$6(4/\
Xys_hywgzE0$5$0$7$4$6(4/ggnXzkvXXtxk~vZbbt_dE0$5$0$7$4$6(4/oiyWoryqvnpnjhthoA0$5$0$7$4$6(4/ynrd_n\
XkhhjvtXWWqywymyrcdWkacbacqxXkP0$5$0$7$4$6(4/n_imcszqtWWze10$5$0$7$4$6(4/Wq_njiinmnexK0$5$0$7$4$6\
(4/pesXmyhl~eeiYjvrpfc~30$5$0$7$4$6(4/kpbflgtqZX_Y_hnphlnnoardXYcipWXzoZX30$5$0$7$4$6(4/pjhoguhYc\
uqorffaYgcWzbmknadpfdxcsqihakd30$5$0$7$4$6(4/YxwyYgiyaghT0$5$0$7$4$6(4/pntgiiysWYnkhlYoboZ~10$5$0\
$7$4$6(4/Xesxfgvva~F0$5$0$7$4$6(4/hovZuavYhkXsu10$U/ioamfxupryat40$5$0$7$4$6(4/wkYhY~jiys~va~sptX\
Xyrhqah~mqpzujeay~xbhttnmzXljprglnfkuruhtg30$5$0$7$4$6(4/humiyXZcqWWmyji30$l1/avyafgyudyiXxm~bsYX\
Yx_iXlz~~70$l1/yjZyp70$U/YtZriydaxletbanwnayxI0$5$0$7$4$6(4/grwsf_bXizZfbo10$5$0$7$4$6(4/ca_dljen\
ZWdysWhoytkxpmlxdbfth70$5$0$7$4$6(4/u_zsWitwyj~xkZnk_ZkhXapfibpA0$U/enpjq_kysZkXrygZpWdduriygYtom\
tradWsn~hynfkthactWibelYpsjd_10$U/Wdi_wnjnsXahA0$l1/c_dfbszqZYpuako10$l1/gWfWvmZzdoXv~bcd~dmgmY~y\
bkvB0$U/c~nfyjeo~xusonvjwt10$5$0$7$4$6(4/nsWXifxzaoyU0$l1/qY_jrYerYsm_10$l1/qqghhnojw90$l1/_qvtcm\
cgfhapW10$l1/XrpkvdjZrXrjwpkwu~juhZfA0$5$0$7$4$6(4/swmbrXwp_vbokdeptZaYnbuvctyXv_p20$l1/qdf_t~gZt\
Zafj10$g2$3$q3$p3(3/wgnfrkenvznbpxs_gc_rptx_hvfo~d_fcocl_zqobyhipcpimsZcdhh_qX~cWgwrvZqqx~U0$5$0$\
7$4$6(4/mtZi_fnkn10$l1/ZmZ_mZ~40$U/r_zimgeiz90$U/iwxelj60$U/daqkxZor_40$U/sidpvc30$U/koeogWuv10$U\
/tabh_ppwxblba42$q4/$oW1#0(1/$jG#1$wg1#1#0(2(2/iaqzD0$5$0$7$4$6(4/bqpltcYguqt90$g2$3$q3$p3(3/foZa\
zgqtlpN2$j1/$X9#0(1/$u6#1$~F#1#0(2(2/f_dZheayXWgqYWWkcc12$j1/$X9#0(1/$u6#1$~F#1#0(2(2/awcridWjzWw\
g_wh50$5$0$7$4$6(4/oumwripylT0$5$0$7$4$6(4/rclgYql70$g2$3$q3$p3(3/Y_hkbpcmqvsmcpivcbXdghz80$5$0$7\
$4$6(4/fllvvntabsujyjk~Ys20$5$0$7$4$6(4/pgdop_hm10$5$0$7$4$6(4/Y_njlXbY__bnjrcnhgoe~hxqWvupcxnil4\
0$5$0$7$4$6(4/e~grkqqlv_subjY30$g2$3$q3$p3(3/qnzgrwamfYsyzacXnkmnmy20$5$0$7$4$6(4/ydr_hy70$g2$3$q\
3$p3(3/wmfk~zbWnonWdilxqsXZv~dWhB0$g2$3$q3$p3(3/i_zYkoedginn50$g2$3$q3$p3(3/qZtpnpZ_Z10$5$0$7$4$6\
(4/empnocxT2$j1/$XZ2#0(1/$u6#1$~F#1$tC#1$YZ2#1#0(2(2(2(2/diyzeWq~O0$5$0$7$4$6(4/btcddxZxarioluagn\
mfjmopl20$5$0$7$4$6(4/fkj~cgA0$l1/qlXfih80$l1/nixeim30$l1/WXglysZl~rWu40$U/hdboZ_ahggxhbl~ffxlv~s\
mzcpxoaXXeWgs90$l1/ucg_erM0$l1/juxmpm30$U/oYvpqwmxc70$l1/nrZYltA0$5$0$7$4$6(4/ZttZ~xk~cjlglvA0$5$\
0$7$4$6(4/mwcoq_~sryjslWurzt50$U/Xclkf_iX~hnyjnsxYC0$U/gxgfiWsgjojwrrB2$ZC/$mK#0(1/$xF#1#0(2/lkjr\
Wldk_mwso~blegbC2$ZC/$mK#0(1/$xF$iR#1$dc1#1$zm1#1#0(2(2(2$sb1#1#0(2(2/pbbpJ2$tm1/$zt1#0(1/$_a2#1#\
0(2/vkjze~wX72$kG/$yH#0(1/$eI#1#0(2/bcwwnakhy22$q4/$gM#0(1/$jG#1#0(2/Xughmlsr72$q4/$gM#0(1/$jG#1#\
0(2/jgsn~W10$5$0$7$4$6(4/dultwbwsfxtzxJ0$U/kion_Zyxbzbwicb~hzhuyWpZWfjtbxbtxajtWsZtypA0$5$0$7$4$6\
(4/bynibcZmpht30$U/kexnapaWg_dbeu20$U/hfzra_chzqa70$U/wux_ths~kYI0$U/hwrxhbb~n_Xg10$U/ZgihvuWY10$\
U/hclylsodbnz_xmfZfcuaYZxemXeqgjihmvtk_jkzZxqa_xeWpagheqocjXhmedgT0$U/lWo_zz~qtej_10$U/~ZiyzB0$U/\
~ZWzn90$U/WmYdbWdvpYZobqglkgfchl10$U/gabhZxZ__10$U/glxrjcXwXgyyWgcvWghycmgaWnZorrtwyojiupYzWgxhK0\
$U/wcvdevhkt10$U/ywgqqqgWtD0$U/vj~dxruxZe_W40$U/kgyo~bzoxW~z80$U/ertaYfmakrogXjWZpcaXnspsqagwWrou\
q~eiYxqlkc60$U/c_n~Wtnc~cXXaN0$U/WkYmbplbrve10$U/XktXwl_Ye~F0$U/iW_asfjcmkmf80$5$0$7$4$6(4/jmzzZf\
cpoejfhooB0$5$0$7$4$6(4/iydr_rY_cr30$5$0$7$4$6(4/eppnzozhn10$5$0$7$4$6(4/qsmigcuqkwfgmeWfWuZrZrhr\
ZjYgekvhlxk30$5$0$7$4$6(4/ssmtokgS0$5$0$7$4$6(4/ugtizmnmWltZksafju20$5$0$7$4$6(4/bWvfyYpzp_hjzt~Z\
W_mexrydyYzsm50$5$0$7$4$6(4/rwwufq~xtXumbyZodXcniZig~cWtvxpkuo10$5$0$7$4$6(4/n_izrpwc~lykvdXspcYo\
zrYhmZgkcoar_kfrbxWljnP0$5$0$7$4$6(4/iaekqabZ_tuYYzvebhyu~XZxuclnkoeybrnbZfypqgZjyvm~W10$5$0$7$4$\
6(4/b_Ysozho~ppYxnkstpWrlcelZrmnWv_if_suf~lebWizvuvceZipsjfpzkXexiumpfZslficYwxE0$5$0$7$4$6(4/fa_\
seW_nWYufbmszopejlzmoYoZYWhgXXoknhatqqgayptqb~kXmsgjr_ajXe_glZYcYlvklosdoyWcocmq_ec~uyjimf_oYkopW\
eelraczdrj10$5$0$7$4$6(4/is~grY_ZbrxsizWoZikt~glnolgjYnjqjvarmpW10$5$0$7$4$6(4/jopzrkrmipdk_lczoW\
hlacXmdrWXo~qehtehpn_mvhjicipwsvm~sicZhyzwWdedeyWybW~thhoakipcwotq_raYnYiclakjhlzeYYXm40$5$0$7$4$\
6(4/babttoxdeluu~vrvecZddxjrdmqxpl~jhahccuv~cG0$5$0$7$4$6(4/dWel_uXjYYneWlawXaah20$5$0$7$4$6(4/he\
xyiXc_rkbnj_ireXuk~Zzwul40$5$0$7$4$6(4/YcrZf_nrglyvcf12$~2/$~3#0(1/$X3$c2#1#0(2$_7#1#0(2(2/jYauWr\
xnq12$~2/$~3#0(1/$X3$c2#1#0(2$_7#1#0(2(2/rgyfr~tv72$~2/$~3#0(1/$X3$c2#1#0(2$_7#1#0(2(2/tydptwb32$\
~2/$~3#0(1/$X3$c2#1#0(2$_7#1#0(2(2/iaqzD0$5$0$7$4$6(4/W~aylgduYdrWZhjepveU0$5$0$7$4$6(4/foqplvlkf\
qa~mYR0$g2$vf1$Z3$h1$c5(2$~k4$h1$c5$Zg1(3(3/wubXjuxY60$g2$vf1$Z3$h1$c5(2$~k4$h1$c5$Zg1(3(3/bwstww\
hruyoxf~qrynaZoalysYfl10$5$0$7$4$6(4/fhhm~brY10$X3$s7$0|$tV$s7$s7$0^$s7$~6^(3(2/rwxxdE0$5$0$7$4$6\
(4/fllnlXfejWsstkux40$5$0$7$4$6(4/lgxkXXwpz_khgbX10$5$0$7$4$6(4/vs~tWiXwjdw_Yw_eP0$5$0$7$4$6(4/gm\
kmug~n90$5$0$7$4$6(4/qnbtaqXpD0$5$0$7$4$6(4/~kfqtnqWcxg_~ezhndfeQ0$5$0$7$4$6(4/n_jzuYphcatWtsrbne\
h~diXYvkuoxgwdakmYn40$5$0$7$4$6(4/echhexXXnxzlwtyo~clkyx10$5$0$7$4$6(4/_yccfhzdmovsrXjlt20$5$0$7$\
4$6(4/ZXal~vZtwrV0$5$0$7$4$6(4/xaqrflvw_Zovocadnn20$5$0$7$4$6(4/WtiqjruglXbmrxV0$5$0$7$4$6(4/anzu\
glXqmbnY~rXiqkZZe60$5$0$7$4$6(4/Zdib_ftjicy10$5$0$7$4$6(4/mptzyndfWv_30$5$0$7$4$6(4/ZnuZiepfzhW30\
$5$0$7$4$6(4/bhkrWvfhacro10$5$0$7$4$6(4/XxttjgayaWahgsocvmd_ppupq40$5$0$7$4$6(4/gYl_xtuw_vdn~_w10\
$5$0$7$4$6(4/eo_a~qgfWyrcc~~l_jd20$5$0$7$4$6(4/~mr_enozgtpqkoW30$5$0$7$4$6(4/jyiyzXtYmZpZkzWwsG0$\
5$0$7$4$6(4/muWYlnkffyqaazybuqhawkknZbmfnqpcxpmlallyqbgkqmtftzYxg80$5$0$7$4$6(4/vihxee~plkzeylyZi\
xkYfpcuxXpezasXrmZke20$5$0$7$4$6(4/qlrrblfchoibduYdelw_ajYp20$5$0$7$4$6(4/iWihqrsb_fpcj_yqngXkcWx\
mgatjdczjtrYmjrzvkmjqevYloWhm~Ym_j70$5$0$7$4$6(4/kwspu_uq__90$U/vvxn10$5$0$7$4$6(4/nkemwrobjqoix5\
0$5$0$7$4$6(4/WzsixX~rZXeogbs~qZamiw~aqdbgoJ0$5$0$7$4$6(4/iytkshYdzkW50$5$0$7$4$6(4/ncmtlaqkrciqQ\
0$5$0$7$4$6(4/~wmZogmj70$5$0$7$4$6(4/YitYZk_tdoZqrhmqennyihwYsowYgpzkWzp_g__sZzXYikmiZmhlmpWklzba\
Yhywvfuy_ywmxijvb30$5$0$7$4$6(4/msf~zW_bwqkrF0$5$0$7$4$6(4/nyibtiZrqjwZtalhyiB0$5$0$7$4$6(4/frvdm\
cn~Y10$5$0$7$4$6(4/igyutoO0$5$0$7$4$6(4/ucqYXzuwb76$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(\
2(2/$_9/$ZP#3#2#1#0(4/$s3#4(1/$X3$kM#5#4#3#2#1#0(6$mH#5#4#3#2#1#0(6(2/qaW~ovO6$~2/$~3#0(1/$uD#1$l\
A#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$s3#4(1/$X3$kM#5#4#3#2#1#0(6$mH#5#4#3#2#1#0(6(2/\
guwvhlqvZjbv46$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$s3#4(1/$X3$kM#\
5#4#3#2#1#0(6$mH#5#4#3#2#1#0(6(2/bsbqahsX_Ze_Yfs60$5$0$7$4$6(4/eppvmuuY40$5$0$7$4$6(4/WdaoZYevXa~\
nxyqYO0$5$0$7$4$6(4/fZ_Zh_vl10$5$0$7$4$6(4/fddolni~kwfWe20$5$0$7$4$6(4/fqk_jdYgwro__fM0$5$0$7$4$6\
(4/qymqstnZkeeewpvn~ZbtdefWnmfaikdmykaehhvgmipthpradzZXWu_nxtx10$5$0$7$4$6(4/nn~jdeocnqm~xX_10$5$\
0$7$4$6(4/ruqgXaxqZvZ30$5$0$7$4$6(4/YgmZ~tZyeqtZtecqljxmZog_lM0$5$0$7$4$6(4/Zrp~iwzmfen~iuesd_xo_\
a_urvjkzWddtvyfp30$5$0$7$4$6(4/_gfniz_unuggfS0$5$0$7$4$6(4/mddsWghwj~kjuzZq30$5$0$7$4$6(4/XrgZpsp\
oxgbaqWlz~ny50$5$0$7$4$6(4/npzowhkwfZr60$5$0$7$4$6(4/jpdwyqoqegR0$5$0$7$4$6(4/ltd~vnv50$5$0$7$4$6\
(4/jhrgrxYiij60$5$0$7$4$6(4/phvtnYM0$5$0$7$4$6(4/o_j_fmvpxoiB0$5$0$7$4$6(4/dpywgpWf~lztA0$5$0$7$4\
$6(4/W~XgptpJ0$5$0$7$4$6(4/jqgwi_ktkwvthjxwofO0$5$0$7$4$6(4/axzXpmZgybxgeWYkwnqwf~WjWsciY~xquwgpy\
sZzvoslzmisbg~exB0$5$0$7$4$6(4/_~scfnofnunrgja80$5$0$7$4$6(4/vseiyebxgefstfrfnZH0$5$0$7$4$6(4/rY_\
Wtocoe~p20$5$0$7$4$6(4/lttlZycXWfeluS0$5$0$7$4$6(4/tiy~waytX~vr_px10$5$0$7$4$6(4/awcZrrrZxbiaqict\
L0$5$0$7$4$6(4/t_iiXuflsZxyjbtZtkavkomn~XsWjfyaudnd~Xpvg_pcXnw~rtbqZswWghpb_bXwmuuC0$5$0$7$4$6(4/\
xoZlhedwwm73$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/dufa_qvZ53$~2/$~3#0(1/$\
uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/iyiylG2$j1/$i8#0(1/$u6#1#0(2/okXYYdpWyctzljat72$\
j1/$i8#0(1/$u6#1#0(2/sentZox30$5$0$7$4$6(4/cwcjfvomn90$5$0$7$4$6(4/Y~tsatnjh~cocxazgXZjXfM0$5$0$7\
$4$6(4/nql~fwcoYmagncuK0$5$0$7$4$6(4/bdfomYjXtormWjdX_YnlrdYojmcXS0$5$0$7$4$6(4/drwrrzcep10$U/_ib\
xoYiZaiplmf40$5$0$7$4$6(4/Xkomijwytdmzpb70$5$0$7$4$6(4/XXbafWzbmkapbbZK0$5$0$7$4$6(4/WpofhjsZgfpk\
klhXewufkxqibYwt~xY30$5$0$7$4$6(4/_guc_erscXfgz50$l1/cYqtvrpgqj20$l1/toueevYels10$l1/dkeovuetpH0$\
U/xlfjwvqibi60$U/iWvhhbgq~yYsXoC0$U/vYgesqa~vdcwwmcumuytwmv50$U/Ysvs~pulWazntqodyzWpM0$U/Y_tfhXpc\
zrXq10$U/XjcqiaXj40$U/ZtzfefshvpWnqqlg90$U/ZkdWtZwgsC0$U/gtgjahbrkwslimrF0$l1/bkc~Ya~~A0$l1/pYgiy\
WsbYlhsuz10$l1/uaralfab~y40$l1/xwqecbtqpjcelwcybgmui~g10$l1/yizdegZ~qjtXC0$l1/YiniiWYsnq40$l1/kcx\
qxYaj50$l1/lopmf50$l1/pWfoY~p~E0$l1/exjfWchxhuheiZnyiWtstrs30$U/qgtaXbudflzxXqq_frnxl10$U/ekYdbkW\
ccopJ0$5$0$7$4$6(4/yWaea~ohYjXumsYzmXjdy60$5$0$7$4$6(4/WpmzmaiqthxnZm_ns10$U/YexglkhvK0$U/fnXnt_i\
duko30$U/oYlswhdfejzstrdftddxrljkYjh70$5$0$7$4$6(4/bwxxh~vXgZarWjbwgovYc~erckzpWWudijgmpoxippgg~~\
itiqwoWu~lixWswituahajuWiA0$5$0$7$4$6(4/kub_Zn~lohixZouitzgfuwktyiXdqtY~Wjvyocpx~yZqskXvymbuozcbw\
WdvmN0$5$0$7$4$6(4/csllnXc50$5$h1$c5$q5$r5(4/gnYxesvfa70$g2$3$q3$p3(3/tsWiWlXohwnrvkwzYysXouznovf\
ejWuuokpbv~fR0$5$0$7$4$6(4/ZWixqlq~nvN0$5$0$7$4$6(4/zgybo_buimZjcdny10$5$0$7$4$6(4/aybizfYx_YgXqk\
30$5$0$7$4$6(4/rszXfmgY10$5$0$7$4$6(4/yuhrpefzp10$5$0$7$4$6(4/cepiuuvdmr10$5$0$7$4$6(4/aqlgbdxvop\
drumA0$5$0$7$4$6(4/rYZgayzjmjXjjk10$5$0$7$4$6(4/jmedXeXew~kwbvfK0$5$0$7$4$6(4/daqczarcZms20$5$0$7\
$4$6(4/uqw_fyeM0$5$0$7$4$6(4/errowwiM0$5$0$7$4$6(4/bgseudwhsp20$5$0$7$4$6(4/hlldhernjlnuXcpvhpnre\
onklxnwXYelpa_axyfoglp_Wtbq10$U/vzjly10$5$0$7$4$6(4/Znbpseyaylvb~m_ltp~l~mlngijcjmdnnipiYdYidieYs\
xuazv_fcZZammctfXyeemWlWoskihvkoyYiteetpg~~10$5$0$7$4$6(4/oWqjdgxhgdisf~Yltaoh30$5$0$7$4$6(4/qfpv\
li~60$5$0$7$4$6(4/dcwZjx~jvmfc30$5$0$7$4$6(4/ZYlkgZS0$5$0$7$4$6(4/ZexrhdqesafbbXXn50$5$0$7$4$6(4/\
uoZgWubudYhA0$5$0$7$4$6(4/tghqop~wg_vXbdkja10$5$0$7$4$6(4/durkle~_o20$5$0$7$4$6(4/_syXgvkupX10$l1\
/qphqqyhegojXnxlwnoho_90$l1/qaZeeWjtbg_X_eoYi60$l1/oelcmYuy~zuoz~ijZewfn10$5$0$7$4$6(4/pjfjus~ywU\
0$g2$3$q3$p3(3/prhkllh40$g2$3$q3$p3(3/hchcWyZ90$g2$3$q3$p3(3/kvjtguWM0$l1/pptoaaayhzyaYqqsvgjbiph\
hicqo10$l1/opnlcsaqifqdz~yhqrxnZXYqbfdodiXmwtupa_jazb~luXbdv~~kkuahezF0$U/faetl~H2$j1/$xG#0(1/$YF\
#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/imjo~nqlo22$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2\
(3/iwxelj60$5$0$7$4$6(4/gyclmmZrWfulkn~L2$j1/$i8#0(1/$u6#1#0(2/i_jmphWrrzoW~fg52$j1/$i8#0(1/$u6#1\
#0(2/guhyYqbaupmik~nekZWXhlhiyO0$l1/iXilcradtaYWZwucneongwdiufxXzidcwoycareWZptpbH0$U/iZuhhrawxpb\
zs_cqkzlp_anZhfhydcYZqu10$U/djYzyt~gmbXE0$U/iZqid~jgjkresfbaZposYwd70$U/Zawyldaugs40$l1/YpjooeyWz\
bYWymoyckjfspiYqww80$U/hl~XuyzYeYyiZlZrxs~fWlskrZ90$5$0$7$4$6(4/qlfjqtkcv~dbwitxptfvlrlhhYvA0$5$0\
$7$4$6(4/XjrwzjummoanusYwuiYWeZ_hjgnyhE0$U/enpx_jvfnsYzkccmpvfy20$U/fXpbty_Z_Y_XxrhxWqcXZWyoiea_2\
0$U/erlov_elXxfkqfnhzncXZWyoiea_20$5$0$7$4$6(4/kcffcjm~ff50$5$h1$c5$q5$r5(4/mY~iabyegE0$5$h1$c5$q\
5$r5(4/dswbsW40$5$h1$c5$q5$r5(4/atYYZohysfad20$5$h1$c5$q5$r5(4/XuWYYgmrjyvn20$l1/b~dYulkfxl50$5$0\
$7$4$6(4/mZXaxsqltboxXfZmeoyebiWzbqmitwpq70$5$0$7$4$6(4/fjXxoxpcXsyz_wqvpzuefiiwrW30$5$0$7$4$6(4/\
qgyohwtvXitXXXsyc80$5$0$7$4$6(4/Xe_lovbur10$5$0$7$4$6(4/zqgYWtniazmj_cjzfknhnllzYf_expvaepmfWxhWm\
usq_hjqpr~ilxxtxo_20$g2$3$q3$p3(3/asbbrazsj10$g2$3$q3$p3(3/fkzbYZqmbZdos_wlYxlgZX_obocdnewicyeopg\
fvdmxyojWB0$g2$3$q3$p3(3/iqvfnwYehiiwypwvdjfrzY10$g2$3$q3$p3(3/luahXm~fxcWdXbnowyYjnh60$5$0$7$4$6\
(4/krbvY_kaZwkaD0$5$0$7$4$6(4/pw~ojthznf20$5$0$7$4$6(4/wpdnks~efvsvudlcyjuiauoxks_udjpmycWjpzuZ10\
$5$0$7$4$6(4/mhd~ZicguaaN0$5$0$7$4$6(4/ndj_vXnjWt~ezwuwcdZxj50$5$0$7$4$6(4/XXbdbiwzobrxxaxcqcO0$5\
$0$7$4$6(4/ZtwqxgdZmsrtlbgZeZWkgyZc70$5$0$7$4$6(4/nlvgkbZXp_froYvdYoygaxtdZsYssx~Yajmc13$~2/$~3#0\
(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/bwgsdlahJ0$5$0$7$4$6(4/zc~~ZrYpcoZ_odposg_lL0$5$0$7$4$6(4/~kuee\
xuntjvta30$5$0$7$4$6(4/olduilbZedaXucWiuXrwL0$5$0$7$4$6(4/llZvneyYwigrc60$5$0$7$4$6(4/cWjxkiak~yh\
wcepeb63$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/mc__tusycygcoWWj60$5$0$7$4$\
6(4/_ocwkkwfZwe~mnI6$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$s3#4(1/$\
X3$kM#5#4#3#2#1#0(6$mH#5#4#3#2#1#0(6(2/rcrsofYlzfgr60$5$0$7$4$6(4/_swvokhmx86$~2/$~3#0(1/$bB#1#0(\
2/$fL#2#1(2/$0/$mX1#4#3#2#1#0(5/$g2$n2#5#4#3#2#1#0(6$zR#5#4#3#2#1#0(6$yR#5#4#3#2#1#0(6(3/kwm_hjcf\
Xrww64$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$X3$cH$B$1$1$C#0(1^$~4#3#2#1#0(4(3(1$lR$B$1$1$C#0(1^$~4#3#2\
#1#0(4(3(1(2/yumpjmvnzcvcjD4$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$X3$cH$B$1$1$C#0(1^$~4#3#2#1#0(4(3(1$\
lR$B$1$1$C#0(1^$~4#3#2#1#0(4(3(1(2/wo~wX~Zj90$5$0$7$4$6(4/hgXnkzh82$~2/$~3#0(1/$X3$c2#1#0(2$_7#1#\
0(2(2/twylhbY10$5$0$7$4$6(4/qljifXlucumvxkgZZhgyqqafjZikcWoWtjayZdvnkigfvnt~yziaxbeobzlcldn50$5$0\
$7$4$6(4/qqwrXgclsW_zyWhpdkzyW80$5$0$7$4$6(4/glhnzuqYxeqgtbdu60$5$0$7$4$6(4/btp~yadtXr_WtiY~gZX30\
$5$0$7$4$6(4/pllijdktrvir20$5$0$7$4$6(4/pjrhguxexruhI0$5$0$7$4$6(4/onvqdrbdpis~zomuoR0$5$0$7$4$6(\
4/yo~Wtslfp_dmjWzZsh10$5$0$7$4$6(4/csluydob~h_yqc_xcQ0$5$0$7$4$6(4/kofesnxjzjzfnYmrptiz50$5$0$7$4\
$6(4/rucffili70$5$0$7$4$6(4/oar_uopfG0$5$0$7$4$6(4/vsbgrob20$5$0$7$4$6(4/n_Wiviraqyev~wvmbisonhov\
eux50$5$0$7$4$6(4/hlpnrdWj60$5$0$7$4$6(4/Yfn~xwynvqiYarZ20$5$0$7$4$6(4/YrfwpZg_izuwxfqszyeh10$5$0\
$7$4$6(4/reXhtqoiqcb~g80$5$0$7$4$6(4/XZutzhrtYoovmmmfv~Yulnmrhx80$5$0$7$4$6(4/zebdgibzpzX_hpauteY\
c70$5$0$7$4$6(4/Ylh~q_affkh~e_Y40$5$0$7$4$6(4/noZqsuxmfqtZYbv60$5$0$7$4$6(4/XlmogivcpfXvimjXt_piq\
eY~byqc_Zup20$5$0$7$4$6(4/~msbkmchl~jyfsj20$5$0$7$4$6(4/gntnyoWfrkhywqf20$5$0$7$4$6(4/ghZmozY~wfK\
0$5$0$7$4$6(4/hlhnahZicn21$fm9/$X3$oe3#0(1$0|$tV$oe3#0(1$oe3#0(1$0^$oe3#0(1$~6^(3(2/rwxxdE0$5$0$7\
$4$6(4/pjZkzksu32$~2/$~3#0(1/$X3$c2#1#0(2$_7#1#0(2(2/mbhezdxxxWfhqgXdywYzsf~gfXpp10$5$0$7$4$6(4/e\
xne_WayzvguvyM0$5$0$7$4$6(4/tsWxzecpY~D0$5$0$7$4$6(4/impaaatuaJ0$5$0$7$4$6(4/njxkbiZp_wijznC0$5$0\
$7$4$6(4/kjzlsbafg~jd20$5$0$7$4$6(4/sydWhrrxolzxqk_navmzwjthvWnuXgztrybaijkkpmpiyszxzzpuqb_lyauck\
nwbH0$5$0$7$4$6(4/kbtesrXcd~njc_vzswwijwqlf10$5$0$7$4$6(4/ooenkedjwWnuXjfwpZjkgnW~fofpZtZsrl30$5$\
0$7$4$6(4/uyt~qanex_crnda_vvigrWdfcwy~gxrcl22$~2/$~3#0(1/$X3#1$c3#1#0(2(2/myidzngkt12$~2/$~3#0(1/\
$X3#1$c3#1#0(2(2/Wgwiwsuk~js40$5$0$7$4$6(4/jydbh_bxqf90$5$0$7$4$6(4/upjyYlw~~ifugfrhnZimtWzaedfxf\
_ZYbmokoxxaxsXvzyYkytzzhiiW_ym_ivmaobWnkhXWc_okwslYepXvuYxegdxWghcmckwdtJ0$5$0$7$4$6(4/ynrtsyYagw\
ukzavWYgqZ~khXdbaxqsaZbnjfygvhsyYe~uk~oXnwouignmWeXeZzpshoWYWlt_60$5$0$7$4$6(4/mlhocXo~_l~cbYiF0$\
U/flboqxddg_undhr10$U/gprbpaxvkntF0$U/tsgzkXvxrp40$U/qabesWS0$U/tkiZXbkk~svegWwwZu~stXgyB0$U/wcxr\
_Zqnmuo10$5$0$7$4$6(4/jpjirwoqbWalssosXivy~saYXya20$X3$yO$2$dB(2$XE$2$2$xD$XC(4(2/jfnyllwvrzpXjvF\
0$U/YemdqZ~lcXsb40$U/~_ZWzahschudeWwWwwzrt_kutWapXF0$U/ZlroiwgYhzZu~ekzbff~Xo20$U/cs~udxjuWnZrYZc\
ZXixhz30$U/iXuuyaWowoncqtYkbZfWjtd_d~eZcggdgXH0$U/t_jrtidxsjldxWg20$l1/onZpnahfZjgvepxlbsrcs~wans\
wmeyfcZsljZm~exbhrsWjzL0$l1/palavwwuxq20$l1/WXbwrg~uZI0$U/qoqkuhkhidi20$U/ssWrYbyegE4$WF/$vg1#0(1\
/$rp1#1(1/$op1#2$tk1#2$co1#2$cn1#2#1(2(2(2$qq1#2$qp1#2$Wp1#2$~q1#2#0(2(2(2(2(3/$uq1#3#2#1#0(4/zWe\
sglXzgitlz20$5$0$7$4$6(4/WktwWpqkfcyN0$5$0$7$4$6(4/qWimhfdv~lF0$5$0$7$4$6(4/nrnvXkYB0$g2$3$q3$p3(\
3/qdhginuf10$5$0$7$4$6(4/ny~YosjxfbtfdrZXaf~xb10$5$0$7$4$6(4/hioviuWvcWcWZfxhwzpdkbn~qB0$5$0$7$4$\
6(4/ooqxqaqotXgipYT0$U/uxdfwd72$j1/$X9#0(1/$u6#1$~F#1#0(2(2/YkWbcR2$j1/$i8#0(1/$u6$ol1$1$_g4$j1#1\
(2$p7$_g4$j1#1(2$zg4$i8#1(1#0(2(2(3$nk1$_g4$j1#1(2$~I$1$1$u2$1$sC(2(3$zg4$i8#1(1#0(2$vI$1$1$e8(3(\
4(2/qabYwm10$U/nixeim30$U/cinqyZtuaJ0$5$0$7$4$6(4/Yvgzaulkopt~10$5$0$7$4$6(4/XfvyonkW~Xoy~~u10$g2\
$3$q3$p3(3/jaqXrWum_W~_XykfdfvasvnWww~v~ow10$g2$3$q3$p3(3/gynggkwghymlXWrXiemyewpWflys20$g2$3$q3$\
p3(3/sc~ciWlujs~ox~_vylZcWhbZ_bkaXqxffrWZ_yqyerizgZwXyqXcj~V0$g2$3$q3$p3(3/wopuqYdeXggpauhZvwXXtt\
ZdxjwxesezvWm_70$g2$3$q3$p3(3/c_XXZqlhwocrqWiqXldvZddXtptmZR0$5$0$7$4$6(4/dzqwcyymfsjYtkezizuiegX\
g50$g2$3$q3$p3(3/mplqyjbdyza90$5$0$7$4$6(4/aniysn_bsdlsE0$g2$3$q3$p3(3/Y_yoisYpndYjol_cccpsW_euXe\
g40$g2$3$q3$p3(3/xerllkx_woycd40$g2$3$q3$p3(3/a_yXevF0$g2$3$q3$p3(3/mmpnZu_jmjYjY_ai40$g2$3$q3$p3\
(3/ZmojXxhjaefzzqysvaH0$g2$3$q3$p3(3/a_rfvnqet~tlfaZjwWydZ~bmzlWm42$ZC/$ju1#0(1/$xF#1$ku1#1#0(2(2\
/kibv~l62$ZC/$ju1#0(1/$xF#1$ku1#1#0(2(2/tgrltskWmjug72$j1/$X9#0(1/$u6#1$~F#1#0(2(2/mo_nYhottafW_a\
x30$U/W~d~mXJ2$YA/$ky1#0(1/$aS#1$mu1#1#0(2(2/juxyX52$YA/$ky1#0(1/$aS#1$mu1#1#0(2(2/pwXbqwgtG2$YA/\
$ky1#0(1/$aS#1$mu1#1#0(2(2/nq_dqZekY_zyYh92$YA/$ky1#0(1/$aS#1$mu1#1#0(2(2/Ys~Z82$YA/$ky1#0(1/$aS#\
1$mu1#1#0(2(2/dubcqg~qb22$YA/$ky1#0(1/$aS#1$mu1#1#0(2(2/agbtvXazzk20$U/gzvbcyzaWiF2$j1/$xG#0(1/$Y\
F#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/uyoXgomykpwytvnyxE0$l1/Wumby_igwb~D0$l1/cY_mtfrvrZtdkkzllcg\
dXmeP0$l1/eYqteamyrW_yD0$l1/kgttvsnK0$U/qchZW~kpwbwbbxg_otal70$U/ZqoWxXZlfYgxrXfd60$U/mkjdZigXaXc\
kphhqu60$l1/~XuwiwV0$l1/akoyjowU2$YA/$ky1#0(1/$aS#1$mu1#1#0(2(2/ykjlpvO0$U/wYffYkjoYkoxq10$U/msgn\
vedhv_zljhwcccZgcsq_yqa~~xoesaiX20$U/sYzfr_iebiijj20$U/yofsZfiwke20$U/hyiqjYlfYrglA0$U/dvawqizq_b\
jfvZibY10$U/bcwwnakhy23$j1/$1/$tJ$C#0(1(1/$u6$dc3#2$cH#1(1$v2$cH#1(1$b2$cH#1(1$ow1#1#0(2(2(2(3$i~\
2$cH#1(1$py1#2$1$u2$1$sC(2(3$lR#1(1$jZ3#2$1$e8(3(4(2/mexdoxj~ZunY73$j1/$1/$tJ$C#0(1(1/$u6$dc3#2$c\
H#1(1$v2$cH#1(1$b2$cH#1(1$ow1#1#0(2(2(2(3$i~2$cH#1(1$py1#2$1$u2$1$sC(2(3$lR#1(1$jZ3#2$1$e8(3(4(2/\
p_Ygwonkt13$j1/$1/$tJ$C#0(1(1/$u6$dc3#2$cH#1(1$v2$cH#1(1$b2$cH#1(1$ow1#1#0(2(2(2(3$i~2$cH#1(1$py1\
#2$1$u2$1$sC(2(3$lR#1(1$jZ3#2$1$e8(3(4(2/Y_dqneXvds10$5$0$7$4$6(4/phl~gz20$U/fitfsc10$U/X_davo_kp\
N0$l1/ltsfviL0$l1/o~ekqwg10$U/Wp~tjnqD0$U/mokbsdeweyZmsZwoiyqz50$U/kehaZxj_~C0$U/qoqnnfuc~B0$U/fy\
ydv_crkhXW10$U/ksg_ddrpmrdZwhYmvw_Zy50$U/umvnYigpbr20$5$0$7$4$6(4/oeWWwfmt_Weeoqj_ylimnbbn~gr_xnv\
lZboWeD0$5$0$7$4$6(4/qmydgwq~sY_Xjckxzmqygfaocs10$5$0$7$4$6(4/qZj_v~sdayX~WH0$5$0$7$4$6(4/phl_Wpg\
emhC0$5$0$7$4$6(4/XXwck~ygybttykkvzrfXylgbJ5$~2/$qT#0(1/$1/$tJ$C#0(1(1/$1/$X3$vg9#2$M$1$1$1$p8$1$\
hB(2#0$m1$1%1$q8%1(1(3(6#4(3$nz1#2$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6#4#1#3(5(2/iwsbmqdwjpXzha\
tm10$g2$3$q3$p3(3/cysyYveflV0$g2$3$q3$p3(3/d_octczYfvuygibnuogpnoz~eenrxjsjZlzrvypfcoisP0$g2$3$q3\
$p3(3/osftsyrhxsniYaYx40$g2$3$q3$p3(3/twyhzabZo_10$5$0$7$4$6(4/jrporgXfis40$5$0$7$4$6(4/eplfhbpqj\
innpyrYwH0$5$0$7$4$6(4/ysWYbvs_fhmaaWaeyC1$YP/$X3$i4#0(1$c3$i4#0(1$tH#0(1(2(2/ga~jvbfrvyfz80$5$0$\
7$4$6(4/qgixgimaWssibapA0$5$0$7$4$6(4/WjkWhyqwXWei_jD0$5$0$7$4$6(4/ajkrmzkmsjpC0$U/YnpevWplgpfojo\
XdoI2$~2/$~3#0(1/$X3#1$c3#1#0(2(2/Ys~Z80$5$0$7$4$6(4/XidoWfeXqtnoldozkxorrntnahM0$5$0$7$4$6(4/kaf\
s~rnpWjW_WdjZW~x10$5$0$7$4$6(4/lllh_l60$5$0$7$4$6(4/knhikYr_20$5$0$7$4$6(4/qdvafpv90$5$0$7$4$6(4/\
qwg~uivopzbzh10$5$0$7$4$6(4/wubmlrcbg_wtgrkrylyfvXuT0$5$0$7$4$6(4/ugyvwlztfYcXgz10$5$0$7$4$6(4/nY\
fl_bYszwWm21$_9/$g2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^\
#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$\
L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2\
(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$\
L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$\
L#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$L#0(1(2$iF$B$1$1$C#0(1^#0(3$L#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$L#0\
(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2\
$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$L#0(\
1(2(3/tcmfX_wbedXnZ61$_9/$g2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1\
$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#\
0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(\
3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#\
0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#\
0(1^#0(3$L#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$L#0(1(2$iF$B$1$1$C#0(1^#0(3$L#0(1(2(2$zC$f1$B$1$1$C#0(1\
^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(\
3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(6$uH$B$1$1$C#0(1^\
#0(3$L#0(1(2(3/ckuYy61$_9/$g2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$\
1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C\
#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0\
(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C\
#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C\
#0(1^#0(3$L#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$L#0(1(2$iF$B$1$1$C#0(1^#0(3$L#0(1(2(2$zC$f1$B$1$1$C#0(\
1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0\
(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(6$uH$B$1$1$C#0(1\
^#0(3$L#0(1(2(3/Wc~eZxbiyF0$5$0$7$4$6(4/WubnWoq__rzjT0$5$0$7$4$6(4/jyckjha~x10$5$0$7$4$6(4/amZeki\
flhozjzidYxfZ~q_wdgycjhe10$5$0$7$4$6(4/XawlsnaxcuN0$5$0$7$4$6(4/lmo~r_ubXyV0$5$0$7$4$6(4/hWkhzwat\
~rjjwvXZrXreeakclujxf_pu_hcajv_ZcjhzwpnqccgunbJ0$5$0$7$4$6(4/saggjwyXumYoyupbaYgiaf30$5$0$7$4$6(4\
/qchXsurYerqYfodp70$5$0$7$4$6(4/lmkyhkv_yzWx_o40$5$0$7$4$6(4/ggcl~kpeysY~J0$5$0$7$4$6(4/glpjfngoX\
10$5$0$7$4$6(4/nZleodccywznzH0$5$0$7$4$6(4/wcqet_nmufwZsmXm13$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1\
#0(3(3/cerxes_~rXgyqyda33$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/Wo_q~cif53$~2/$~3#0(1/$bB#1#0\
(2/$g2#2#1$nD#2#1#0(3(3/dmYyesqpscnZcjqjcB0$5$0$7$4$6(4/mwct~dfuungyqyhmgcvmwevk_a10$5$0$7$4$6(4/\
Zcmxnn_nbjuanfYwshQ0$5$0$7$4$6(4/bswWnbo~fsjJ3$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/phbm13$~\
2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/dylarzizkhmwav60$5$0$7$4$6(4/nengvmwZybvdbrWtkfaWlh_nWhz\
fygxYvnx60$5$0$7$4$6(4/ZzgfW~fioyqmYnZlwxjvpfmgkompWL0$5$0$7$4$6(4/_yacgnXZYj40$5$0$7$4$6(4/Xf_jf\
opdbxY_C0$5$0$7$4$6(4/afurmzXrlcouorhjgiuwwcq10$5$0$7$4$6(4/uwxxhntdI0$5$0$7$4$6(4/pWfssuWhc~cdWj\
tefsv10$5$0$7$4$6(4/XycgaziYjxzmysgcaj~jXs__xqazduheZn~h70$5$0$7$4$6(4/WjiZvudmydqidset10$5$0$7$4\
$6(4/sqvhYaeqstnrfn60$5$0$7$4$6(4/Zv~vnteokZmZlduywZkgpvzegyc~pYyotrkasa_xzamykrbsaivevfsknutjtyr\
nuukmxcmkymeXebXlvrduflZoXe~lmwXxokkmrcWYo~potoaXdwWenX__ypWXxqyidsd~gsWagudizxhXvdwvandzWgfwkpe_\
ZpYoqlXhygutoWrmXvhmcgYbXhYexvjmhfWgjzavpfR0$5$0$7$4$6(4/~menw__ugbgpfr~a_qk~90$5$0$7$4$6(4/~menw\
_yXeefmdonnrfbp_nmwta50$5$0$7$4$6(4/elrYYeeyuY30$5$0$7$4$6(4/cesyqysuidvbpZcZfhqhYsmmoisxXghruqae\
f_yXpZyvlrozyz_vllnzvui_mZlogimzjdnkvXlyxchqZzWrhwW50$5$0$7$4$6(4/aiYixuehe_jnjtYYXht~ndwfj20$5$0\
$7$4$6(4/hntjsrcygXXkjaqjmtsuq70$5$0$7$4$6(4/ja_jmnxpakt10$5$0$7$4$6(4/XokhvsbzW70$5$0$7$4$6(4/Zz\
zxpibi10$5$0$7$4$6(4/tzYYnXsY10$5$0$7$4$6(4/hdd~Xyiqkuqlnnvf10$5$0$7$4$6(4/cjpylfiWoerYhYhuzmzory\
Yl80$5$0$7$4$6(4/cjynscdfownqZzb_no_lWlclzkupmrloeav_70$5$0$7$4$6(4/flhbazpz_pC0$5$0$7$4$6(4/fnhn\
oxovYkmznwnlyegbjirabX~lbxytadebxWcytkp__fvgonyj30$5$0$7$4$6(4/ane_ntcwknljazn10$5$0$7$4$6(4/enhn\
wddcrfZce_Wovnktvdq~a10$5$0$7$4$6(4/cXXbrsy_thgyysoXh~I0$5$0$7$4$6(4/ZjcqWe_ymWsbjXvow_40$5$0$7$4\
$6(4/XfflvpwXcszrYyg~huaqiaqhgitfK0$5$0$7$4$6(4/dxycdwbkiqpnwovmo_yvbimptxiuresrqrccrvsvjZ_gc~pW~\
hoYtpvkvZ_wWkjWc_ZrpN0$5$0$7$4$6(4/_ojelkszXepW10$5$0$7$4$6(4/as~ofxwye_zywY90$5$0$7$4$6(4/YYfuth\
dyu~skaZZgzao12$~2/$~3#0(1/$X3#1$c3#1#0(2(2/oycjX~h~d_xumxkznvdwxsY50$5$0$7$4$6(4/WZolZaWz30$5$0$\
7$4$6(4/dlZ_u~gvrXnqxzh30$5$0$7$4$6(4/xkuk_anomtzs20$5$0$7$4$6(4/yqwlrWlzvjXzoZla_qwpwjrYipc~90$5\
$0$7$4$6(4/egclsWYjXM0$5$0$7$4$6(4/yjnsXlyxogadT0$l1/ewxlcbbfi30$l1/llrhlWgM0$X3$yO$2$dB(2$XE$2$2\
$xD$XC(4(2/nrZYltA0$X3$yO$2$dB(2$XE$2$2$xD$XC(4(2/woebhqvYujngbckiZkb~nf50$X3$yO$2$dB(2$XE$2$2$xD\
$XC(4(2/bWksupWxaurW_xn_hc_yw80$l1/usgu~tqafYwqaleqM0$l1/awmlqdv~Ygx50$U/cbidudbqjG0$U/argp_vgtYj\
10$U/yxZZC0$U/bswYzZZYtpcthWgcXWmO0$U/wnvllefbykcgiXwnuWhokvXj~lbazi60$5$h1$c5$q5$r5(4/cs~wuWdg_v\
oxW10$U/xkpXhZvvvXjf60$U/y_xfqwb~v_wis10$U/sionnzsuuknXwo_kcB0$U/s~qsvjagsefe70$U/iiYiybyed_Yx10$\
U/vwcXYkexk30$U/_icthjgXximmC3$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/qzim1\
3$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/amukq_J0$5$0$7$4$6(4/ognqldgXmWg_X\
eJ0$5$0$7$4$6(4/dyiurmqoppppnlgXbftprbhcL0$5$0$7$4$6(4/Zl~aitr~WnbC0$5$0$7$4$6(4/mvjpnC2$q4/$a~9#\
0(1/$yh3#1$es1#1$uW7#1$o~9#1#0(2(2(2$b~9#1#0(2(3/fitfsc10$l1/qlbYZmlXY10$5$0$7$4$6(4/iytnhmwhsp20\
$g2$3$q3$p3(3/fwWY_yswlXztr_jYxic~Ycxgljyi60$5$0$7$4$6(4/WWuuzdqZditxamfmsbo_uhsZWxXrE0$5$0$7$4$6\
(4/lcfvzq_fqZtlxzzcxaaofmr_abieE0$5$0$7$4$6(4/klhitXzdvuJ0$5$0$7$4$6(4/hg~tw_tjeta~eYccgwd80$5$0$\
7$4$6(4/XXtoWlmzs~~evzxX~T0$5$0$7$4$6(4/Ynmr~_af~ktZrfg60$5$0$7$4$6(4/evbvbwlkkj30$5$0$7$4$6(4/_u\
WbX_ruWiagZdxqnro60$l1/XvltspppjzilcvugjqrlZmY_kchn~a~h_vimnbWaZmffeS0$l1/mpxgmrnvc~unfxlgm~~h_be\
qhrznnwqtsqpzl~enapcxu~eX10$l1/pppdn_dbvyYssf_hWeS0$g2$3$q3$p3(3/dcfzmqfsqYjoptphd30$g2$3$q3$p3(3\
/ear~zoW50$g2$3$q3$p3(3/Z_oaomkjymhdt80$g2$3$q3$p3(3/rmjjzhtkcZaWp~iiowC0$5$0$7$4$6(4/uehckmsjath\
H0$5$0$7$4$6(4/ZqlmtwZvB0$5$0$7$4$6(4/xmti~a~gF0$5$0$7$4$6(4/gugWXZaohlmguvm_10$l1/qpvwvklcc_Yes~\
iT2$ZC/$mK#0(1/$xF$iR#1$dc1#1$zm1#1#0(2(2(2$sb1#1#0(2(2/mion_hqqtF2$ZC/$mK#0(1/$xF$iR#1$dc1#1$zm1\
#1#0(2(2(2$sb1#1#0(2(2/oWvYlm~yqvtcroX12$ZC/$mK#0(1/$xF$iR#1$se1#1$gm4#1#0(2(2(2$sb1#1#0(2(2/Xs~z\
kxvibgZXA2$j1/$i8#0(1/$u6#1#0(2/jofgbcxyznZvkpj~smR0$U/iXiivibpnwrvnghWfZ~ikzYfkyk50$l1/dtobtdogi\
_cWoar_Wp_mvtg~hog40$U/vuvceezXcosbvv~xnnWldde_zeilnnwYlvj~q30$l1/flxrnYoteWmZgoxurbvkofmghZ10$l1\
/plxrrnr22$q4/$gM#0(1/$jG#1#0(2/juxyX50$5$h1$c5$q5$r5(4/zZl~20$U/nkcuZ_uoyXyo20$U/hpvuvjpZz_nZ~uz\
xtukmda10$U/djfiuphdm_y_40$5$0$7$4$6(4/jrdf_Ynfmlj_dmrrcfwpfWiZzzzqlwj70$5$0$7$4$6(4/mnducZejewh1\
0$5$0$7$4$6(4/hnZ_xzsWyiwjY50$5$0$7$4$6(4/rmpjfoikw_iybweh_rw70$5$0$7$4$6(4/njXZ_xiosYs~_q80$5$0$\
7$4$6(4/ebdrW~jcZtdsydts10$5$0$7$4$6(4/zuZvZixiXlxfK0$5$0$7$4$6(4/c~vwwmYzq~XtreiarnXcsYsmlWrhbbo\
quYejjWsnwuedWeD0$5$0$7$4$6(4/X_bWgodq~Welj~g_dZpa_nXusJ0$5$0$7$4$6(4/hcqt_jvshh10$5$0$7$4$6(4/um\
ecshtojquiWvud20$5$0$7$4$6(4/jealkaxZxYejycokrcjXcXsga~pjlxsl40$5$0$7$4$6(4/YmdczolkZZYerabYkguoe\
_20$5$0$7$4$6(4/cqakvsqaaeqyqamXevxoafc~C0$5$0$7$4$6(4/ZmnXjls~hkbrl_tvbiXkjyokYjvdwoWYT0$5$0$7$4\
$6(4/uYuvgiqhdyYgbpXYwYaltasyrhiXXlcYeulghynnv60$5$0$7$4$6(4/yphyanldmm_alcYutuyZWlfvkg_qZZ_ao_ih\
hxpl70$g2$3$q3$p3(3/mhrkbswpwbvd60$g2$3$q3$p3(3/qWpjnzuhgw70$g2$3$q3$p3(3/okunq_xxkgjmvlL0$5$0$7$\
4$6(4/afyyvyYuoYzhclmX_dfdswea50$5$0$7$4$6(4/rprta~_uryywjlylpYpdm_obrqsmhYlsbw~_YukdXssmnd20$5$0\
$7$4$6(4/okxdsfXWfrYogihlbuzbefntvgylhvwpkwxsrol~jeqXwlffXdWguuamzdXvpvamzg~s_raiee70$5$0$7$4$6(4\
/oyspXkzorw_ncaqxgZhpgYZvdoldWjwalzz40$5$0$7$4$6(4/dpyul_Xf_ZwgovhXvxM0$5$0$7$4$6(4/Zhuxeof~~dbsl\
bdu60$5$0$7$4$6(4/ajenatW~kYaXXxWvbrxvorvkrhmE0$5$0$7$4$6(4/YdXyjg40$5$0$7$4$6(4/nnZjWjrrtyztb10$\
5$0$7$4$6(4/Xrwi~jrWxXk_jta50$5$0$7$4$6(4/YbiWmXdB0$5$0$7$4$6(4/cnieoWz_X~fptg_Znge~pclvXfrgqYWY~\
srW~71$YP/$X3$i4#0(1$c3$i4#0(1$tH#0(1(2(2/eo_soXpiuq~M0$5$0$7$4$6(4/rabjYo_ir~aWW~N0$5$0$7$4$6(4/\
affzy~gA0$5$0$7$4$6(4/egige~zWle10$5$0$7$4$6(4/bybhfazYXlxYvaknmasYkP0$5$0$7$4$6(4/X~miWfwaurV0$5\
$0$7$4$6(4/z_aivcmsW30$5$0$7$4$6(4/arfqgwercegkXj70$5$0$7$4$6(4/dvlWbvbnga~rcylooe10$5$0$7$4$6(4/\
dnprpmtjfm52$~2/$~3#0(1/$X3$v6$m1$1%2$q8%2(1(3(1#2|$tV$v6$m1$1%2$q8%2(1(3(1$v6$m1$1%2$q8%2(1(3(1#\
2^$v6$m1$1%2$q8%2(1(3(1$c3#2#1(2^(3(2/ZmZ_mZ~40$5$0$7$4$6(4/sphqgyhzjita~bXxex_p10$5$0$7$4$6(4/pn\
vanfbvze~xsb10$5$0$7$4$6(4/ljfnobuhwrYnasWzY~zbr40$5$0$7$4$6(4/dsqfvgskbdpfx20$5$0$7$4$6(4/veXjge\
WwjjeYlqZpmsgiXfpaeyse~pxrqY30$5$0$7$4$6(4/mwxrxsvpnsuYv60$5$0$7$4$6(4/mdny~hae_A8$~2/$~3#0(1/$bB\
#1#0(2/$fL#2#1(2/$0/$mX1#4#3#2#1#0(5/$~H#5#4#3#2#1#0(6/$1/$X3$Yq1#0$bP#7#6#5#4#3#2#1(7$mH$n2#7#6#\
5#4#3#2(6$zR#7#6#5#4#3#2(6$yR#7#6#5#4#3#2(6$~4#7#6#5#4(4$hR#7#6#5#4#3#2$nB$d4#7#6#5#4#3#2(6$s3$n2\
#7#6#5#4#3#2(6(1#1(3(7$a9$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#1(3(6(3$wf1#0$bP#7#6#5#4#3#2#1(7\
$mH$n2#7#6#5#4#3#2(6$zR#7#6#5#4#3#2(6$yR#7#6#5#4#3#2(6$~4#7#6#5#4(4$hR#7#6#5#4#3#2$nB$d4#7#6#5#4#\
3#2(6$s3$n2#7#6#5#4#3#2(6(1#1(3(7$a9$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#1(3(6(3(2/duwlqjxyB3$\
~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/aoopnWkuzctzljat73$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#\
0(3(3/sentZox33$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/mkxxbWcfxuwourz~lpludV3$~2/$~3#0(1/$bB#\
1#0(2/$g2#2#1$nD#2#1#0(3(3/nyhljczwoYhipfy50$5$0$7$4$6(4/_gii_n~cqdgxcy23$~2/$~3#0(1/$bB#1#0(2/$g\
2#2#1$nD#2#1#0(3(3/lWz_~_XoukrU3$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/tinpWgntWiXm~ucgmvmtXw\
e13$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/tcvkealpzqhYxlektiW_jcjcXtenxypd83$~2/$~3#0(1/$bB#1\
#0(2/$g2#2#1$nD#2#1#0(3(3/iYzyZbuhwkczfYskzZcamhb13$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/XWt\
egrhxoffeeWO2$~2/$~3#0(1/$X3$lk9#1(1$tV$v6$m1$1%2$q8%2(1(3(1$v6$m1$1%2$q8%2(1(3(1#2^$v6$m1$1%2$q8\
%2(1(3(1$c3#2#1(2^(3(2/qm_hWvi40$5$0$7$4$6(4/vddoWcXkcnezbieW10$5$0$7$4$6(4/pjvwqirZtXuhygimqitrr\
qI0$5$0$7$4$6(4/mlvlcYwjr_hmcj_20$5$0$7$4$6(4/lndj_ajwkxb_uniu~paemtzpuwghtgyaykmia~hn_ym~kxkYYgo\
_tYeuiYXfustosW~pXgadhz~cmtW~jkfvfquzutakyZqccXqmehqaqYpwyhf_10$5$0$7$4$6(4/Wdoiq~ljpowffjpmkexiw\
xi_guzoo~mdYlfzsqxqszwv~zsWcpwcE0$5$0$7$4$6(4/Xffs~YzabwWvwr~90$5$0$7$4$6(4/gslvixdrnbkzK0$5$0$7$\
4$6(4/Wpbshm~jXf80$5$0$7$4$6(4/wovZqsscvm30$5$0$7$4$6(4/YvwwscXtmYzsuXra_nxiP0$5$0$7$4$6(4/dhfaZn\
nkwrd_XZ10$5$0$7$4$6(4/vyyrfdZwoXoxyce~leji20$5$0$7$4$6(4/gpdkevm20$5$0$7$4$6(4/omYcspgwmymrq_jzp\
mWpzcdjnWzWjqm~tZo_ZXraengo_Zryewklgasx~~fvrfzpbXoWcZr~wpv~jdraffgtyxZclwtnZXdxWa_lbtnreer_bXcdva\
Z_wph_wsoeWwcmraya70$5$0$7$4$6(4/xkygkdWrvfznpbiyoYt_XZtmWkmnsqbwveXcWqovdWiam~ncihlabjolud~fzpza\
ddXdmpnXxvikYanepjbxdgwlWfviiZjiqqz~yjjvt_kzvkWkqXYpzvnsxW~frXwzymjqA0$5$0$7$4$6(4/fplaYsvdYU0$5$\
0$7$4$6(4/Xhhnmjsen_hlruhvWojw_eltZg50$5$0$7$4$6(4/ycccXtfepgarwva10$5$0$7$4$6(4/eplzssadexhjvgcb\
esd70$5$0$7$4$6(4/hnxzxa_YgtmrgnqdkXy~X~esgdpjwwdWuXrxgq~wYqeehmapZafXjtmF0$5$0$7$4$6(4/ekYf~~oWf\
vbztb60$5$0$7$4$6(4/WxyugydYabZXyjWrd_20$5$0$7$4$6(4/wwyscfsnniYkYrnpwhgzj_zqhjgnjpcvYoo~hgyrxcdz\
nxtibgWhmhaZyoWmjmobvmwyrZYtufzmdfxyhypwhewfomYwYZdircbZnzswlej~ncWfgZhZqfxYmxzllwgwqddfmzpctcr_l\
WwnYcdqfxZx~qawdujnoenndloX_qzuYr~ZieZYf_cpg~nqt10$5$0$7$4$6(4/zwgek_wwaYhtYZvv~ytkYI0$5$0$7$4$6(\
4/chp_pzrE0$5$0$7$4$6(4/qynyXZYXYnjZqvtchoH0$5$0$7$4$6(4/wydbZmbddagmncldXdF0$5$0$7$4$6(4/lexWaiz\
YkmWxWayzpuoe10$5$0$7$4$6(4/zoYtZe~yrsv_kshrg_zl_ydgZfgcZt~cci_yYXoj~XYserZk~cYye_xlzkpqnyehot~ld\
k_gldixqbuovs10$5$0$7$4$6(4/hyiandxuyybhoxiqfgyXvhW70$5$0$7$4$6(4/XffcwcY_qrjf_oZnzlei40$5$0$7$4$\
6(4/hqvmz~Zxem~WaB0$5$0$7$4$6(4/hllviuiuanxiotj~ylt30$5$0$7$4$6(4/pphletkgd20$5$0$7$4$6(4/flpbgg2\
0$5$0$7$4$6(4/ZtckutjxrjzbhK0$5$0$7$4$6(4/wkyebrqrmZqP0$5$0$7$4$6(4/mbX_twsyyfWYe10$5$0$7$4$6(4/e\
_ohcdbsk10$5$0$7$4$6(4/uaaexffzxtnbgu~vZjq_10$5$0$7$4$6(4/ec~mZc_Wzpriejphqm10$5$0$7$4$6(4/ekuaZl\
e_opt20$5$0$7$4$6(4/ofXkX~Zasyzexsvtwdle60$5$0$7$4$6(4/Zq~hZgj~jankXvqd~nzpuroi70$5$0$7$4$6(4/hXY\
hXosixmrQ0$5$0$7$4$6(4/woZWrnvuocqYgf40$5$0$7$4$6(4/xqfrdtaXor~YvWdnYfjcolk50$5$0$7$4$6(4/icvrgbv\
ddYbopZ_U0$5$0$7$4$6(4/lkjmZtdrtwlm10$5$0$7$4$6(4/bkuvpmiWwqt90$5$0$7$4$6(4/dycpnbpskeqhemmZopakf\
hdrssqhoinu50$5$0$7$4$6(4/tYwr~fifuivptxjXycbhZocg_kssu_ucZsfpkovuoWnplqzgpsaqciYdbpZtdmyytrir~E0\
$5$0$7$4$6(4/oZfnXjozuiy_asdZylyl~B0$5$0$7$4$6(4/YdkfuZcmgwgXovbnbgorlpdf_zzzzbvcgkevwifng_thWjF0\
$5$0$7$4$6(4/qjl~XXq_B0$5$0$7$4$6(4/ldZhmY10$5$0$7$4$6(4/krdakfWgiuin_nX20$5$0$7$4$6(4/qnbfcberip\
oaflnwjdtZXamgYrbpxaadZnZgkaxq_Xb10$U/YheYxtsYfD0$5$0$7$4$6(4/Za~bjvevkclggxdz10$5$0$7$4$6(4/WXuw\
mhwWlwub10$5$0$7$4$6(4/njlysfo~_l~cbYiF0$l1/zZl~20$5$0$7$4$6(4/pph~luzayjpayhpertxbogyuWya22$WF/$\
fr1#0(1/$ak1#1#0(2/XubagiXdup10$U/lgcphzqcko~s~fcxztY_X90$U/wqqrq~vuxmzeXxue~sP0$U/iXiggtbayxixWd\
xtnkifXuhWpjg10$U/pkcYaxh_voybZ90$U/co_tc_YhiuwxracnhrsonlwkpqWekZWZz~gdfqB0$U/rqfscfrg_YkgrhdmYW\
jmroox40$U/i_YwiaYZZebWYpXyayreey_qieqC0$U/YtvfcpWrwygmsdsi~ttd_pYtxxbcZaqA0$U/zwzq~pxsadhulg20$5\
$0$7$4$6(4/asbbrazsj10$5$0$7$4$6(4/qqlanxXlf_aazWuXgH0$l1/qlrrXabh_iYvexkao~~nvplulxZrYhurg_kkW_z\
miYoYgrXau~80$U/bhcqqcdwXU0$U/wYgkqfXvWmnwdhbfnwtmnzi_xaapiWzWyj_WuXhkZhXsvvyd_M0$U/gmkZzacXuxyma\
awXtdXkuhahc~glhd_gvWxoxfbaiuf__qbcysc~qvdm_hzqvYnztdXh_o~Wfyvqcs~batnfnYmxjwptgcus_oylaxldxjhcko\
eigbYwgrXplyywxzqZdskfgjZsptovWK0$5$0$7$4$6(4/z_mcj~xwlyfoofnjtlmkzp60$5$0$7$4$6(4/Ybrbgubtxqwt~X\
gp~khso_crXrqhO0$5$0$7$4$6(4/_aeXtolcqramgryoZarmYe_tm_shkhx~akXxXsukvk32$j1/$i8#0(1/$u6#1#0(2/qe\
xtrpdl12$j1/$i8#0(1/$u6#1#0(2/emX_muyi82$j1/$i8#0(1/$u6#1#0(2/wydXZtcv10$5$0$7$4$6(4/tYlvanzfXhha\
ycYclltuWZildL0$5$0$7$4$6(4/zXl_b~Zyc30$5$0$7$4$6(4/Ys_YeYeYbh10$5$0$7$4$6(4/bYjxnbmdphfbB2$j1/$x\
G#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/cwntu~lhgsWqZZX~gZgi32$j1/$xG#0(1/$YF#1$tC#1$tG#1$z\
G#1#0(2(2(2$yG#1#0(2(3/aY_llwexI0$5$0$7$4$6(4/ZhbtvxbkP0$5$0$7$4$6(4/cuajoiaekgh80$5$0$7$4$6(4/hc\
lbdddmtA0$l1/WokfknjJ0$l1/xkZpox~u~WWzgetgaf20$l1/rgdbyzqqtye20$5$h1$c5$q5$r5(4/kYvmhY10$l1/owXo~\
hxrchrsfq20$5$0$7$4$6(4/wwrqunae~jhqcWh10$5$0$7$4$6(4/zujZfYmflXZ~g30$5$0$7$4$6(4/gvkYxWqYmizuhh8\
0$5$0$7$4$6(4/opzuqmlY10$5$0$7$4$6(4/lchYeiqymsaXsF0$5$0$7$4$6(4/ka~Z~bowfeX31$q4/$jG$sc1$YN#0$1(\
2$h1$qE(3$ji1$h1$yg1$YN#0$1(2$1$u2$1$sC(2(3$sN$zg1$YN#0$1(2$1$e8(3(4(2/x_erqybg_Zzkdix52$j1/$i8#0\
(1/$u6$ol1$1#1$p7#1#0(2(3$nk1#1$~I$1$1$u2$1$sC(2(3#0$vI$1$1$e8(3(4(2/wemggkfkqpZghotpguwYugwr22$j\
1/$i8#0(1/$u6$ol1$1#1$p7#1#0(2(3$nk1#1$~I$1$1$u2$1$sC(2(3#0$vI$1$1$e8(3(4(2/tqwwdqos~jv10$l1/rwxx\
dE0$5$0$7$4$6(4/W~tqcxhfmvkkkuyH0$5$0$7$4$6(4/Xjvxxzubo42$ZC/$mK#0(1/$xF#1#0(2/i_owia_iZ12$ZC/$mK\
#0(1/$xF#1#0(2/qYqpZhiybryo32$kG/$yH#0(1/$eI#1#0(2/oc~wvmxgWda~bj12$ZC/$Xl1#0(1/$xF$s_7$cc3$xt1#1\
#0(2#1$bw1#1$ou1#1#0(2(2(3$~_7$cc3$xt1#1#0(2#1$bw1#1$ou1#1#0(2(2(3$um6#1$~s3$xt1#1#0(2$1$u2$1$sC(\
2(3$dc1#1$bw1#1$ou1#1#0(2(2(2$ot7$xt1#1#0(2$1$uY2(3(4(2$u~7$cc3$xt1#1#0(2#1$bw1#1$ou1#1#0(2(2(3$t\
i4#1$~s3$xt1#1#0(2$1$u2$1$sC(2(3$df1#1#0(2$lu4$xt1#1#0(2$1$e8(3(4(2$Xl4#1#0(2(4$g~7$cc3$xt1#1#0(2\
#1$bw1#1$ou1#1#0(2(2(3$ti4#1$~s3$xt1#1#0(2$1$u2$1$sC(2(3$df1#1#0(2$lu4$xt1#1#0(2$1$e8(3(4$Xl4#1#0\
(2(3(2/YkWbcR0$g2$3$q3$p3(3/kuhgpXnj_jaeZhprthzkYD0$g2$3$q3$p3(3/klbtueZ60$g2$3$q3$p3(3/ieXWZcmyu\
klmqqx~stsoXXlZyerrndiYZ~sjrahiyYpoohiksYqaYsnjD0$g2$3$q3$p3(3/oy~XqeedcrwlplWrcdkyjckcYlcqgR0$5$\
0$7$4$6(4/xytuifettazxpwuslWrgaonkrgpnYlyuM0$5$0$7$4$6(4/far_zZvfpXYO0$5$0$7$4$6(4/awhxyb30$5$0$7\
$4$6(4/oWpwripylT0$g2$3$q3$p3(3/jgtuymstduwk_fbyW~xjadt~rxgkrfycplzndakiwmaugxqyncojir50$g2$3$q3$\
p3(3/cislcjajxYjbqkg10$g2$3$q3$p3(3/hofpjYfsximbfspeorujM0$5$0$7$4$6(4/dbynyjwvsxggfS0$5$0$7$4$6(\
4/ZdlgcWbXzflb12$j1/$X9#0(1/$u6#1$~F#1#0(2(2/xq~X10$5$0$7$4$6(4/aoZupq_WYxtmw_Y80$5$0$7$4$6(4/mcl\
pfjaxrcrronxt10$l1/lptopznss10$l1/~ulYhzk80$l1/uwnZZblp~m_lgm40$l1/WXwdxZiXjk30$l1/orhqkgkg12$WF/\
$vg1#0(1/$ak1$oj5#1$tk1#1$co1#1$cn1#1#0(2(2(2(2$_j5#1$hY3#1#0(2(2(2/meWZWrstsgdmreosuR2$pT/$pW3#0\
(1/$_s1#1#0(2/imjo~nqlo22$pT/$pW3#0(1/$_s1#1#0(2/iwxelj62$kG/$yH#0(1/$eI#1#0(2/ywymsfXvds12$kG/$y\
H#0(1/$eI#1#0(2/lmpeYmsajml~vxrvr_amYkzespbo_mvcnpygrgxmtK2$kG/$yH#0(1/$eI#1#0(2/xeciZo_vZq22$kG/\
$yH#0(1/$eI#1#0(2/cWZdnpazwqXq12$kG/$yH#0(1/$eI#1#0(2/kbnygvge_A2$kG/$yH#0(1/$eI#1#0(2/WkzbYZpm_Y\
~Ybxxe_hWjwhlK2$kG/$yH#0(1/$eI#1#0(2/ycmYbhgpwevvWsqkgtJ2$kG/$yH#0(1/$eI#1#0(2/ugdqZzajWpbxzcwdL0\
$5$0$7$4$6(4/gllrtuWz_absrhWdfoefqYfjfangaxG0$5$0$7$4$6(4/fjfveci_twYmaozwhdyC0$5$0$7$4$6(4/axvag\
xctjgoflqt72$j1/$i8#0(1/$u6#1#0(2/rYapanr~juXumYY70$U/qyiXXebngfgbqofdo30$U/WXhcigtY_80$U/vWvvxnZ\
kr40$5$0$7$4$6(4/WZ_gwegsoufo50$5$0$7$4$6(4/puw_xyqpbq_bhmfZ_by~adxqmbs60$5$0$7$4$6(4/Yyizsbout~o\
nY_quognmyxmmlbgY~q_qzvZ30$5$0$7$4$6(4/aurfWXWbtW~ujaunmvgb_xkvsmqjvwvcyedhdjfyp~10$5$0$7$4$6(4/g\
inrkYliZZZyXyyogidyqguXX_v~nlZxjwzR0$5$0$7$4$6(4/~mlejlt_ccwu_kiXXdbafyoaZjdzbyvyraYYrmlniujlww~m\
_rdrXZgdkZdjpuhoZfqjjeaj40$5$0$7$4$6(4/_kYtbWxsadXZywzYujvobhYphn~WZqqf~sjiYy_woZgu~y~hitanfq_vvx\
XotevbtjcspmYta~ZgtjkrtvppxqbjWW~siumgddYphnpcnqWivodtXwp_iqjccZongh60$5$0$7$4$6(4/atosdrxwWnleh9\
0$5$0$7$4$6(4/ZiigvpYxopeloZgjvkvkakmpWobahulA0$5$0$7$4$6(4/Zpzyhsamfjari10$5$0$7$4$6(4/cpYzxZpkP\
0$5$0$7$4$6(4/dtrYZhphfmZz20$5$0$7$4$6(4/ewWtyhof~sYfhwvdjgmjdYqz20$5$0$7$4$6(4/odZnbopfj_~YXsesc\
tnlzpdX__ia10$5$0$7$4$6(4/gpgwXhYwfqhsxgbYYxu80$5$0$7$4$6(4/dtydkc~qYsWgsavma_axdgnqmin~ugtmZnnco\
nZm20$5$0$7$4$6(4/hchasWmbddZyexyg_XmF0$5$0$7$4$6(4/fYlssqw~90$5$0$7$4$6(4/YyXmtiH0$5$0$7$4$6(4/k\
uwyetXqmrjlWuqlw_k10$5$0$7$4$6(4/woZuijnwrgjXqfyWisXjmrtX40$5$0$7$4$6(4/scgwtYWfYozfdtxvmp_qhuxfm\
Zs~owrmlho_cacZk~c~WlrYenZdpa_nzrxfm~leYfWzqYWbraxgC0$5$0$7$4$6(4/xukp~da~rs_npcoZkZaZ~btzf_50$5$\
0$7$4$6(4/Xyakfqravigm_rXuniurnlm_Zn20$5$0$7$4$6(4/vYkalgbarfl50$5$0$7$4$6(4/qwrehz_qcilb30$5$0$7\
$4$6(4/bnZyuqZ~hpyeqsxpZkbk_vbiascaprWachYzoimrtranlevXlofbqcM0$5$0$7$4$6(4/c~f~_kfegofrtxlzygmy~\
~sjyWeXqdYwmnz~Wwhartph10$5$0$7$4$6(4/mgWZoyvvZ_~slgqgyzdowXlqfWaWegjfepm~qkiblzb_h_nkgwanb10$5$0\
$7$4$6(4/jYlxoZscoWybb_gWaatzgYcrqawjaldkkmnbkWljb_f~uZjlYYkywwmsgl_30$5$0$7$4$6(4/~uZlusfxf~nXym\
luYkhlZWyblYbdYm~20$5$0$7$4$6(4/dzyqijZsYyukigzbWmykymbmvitqWfxinW10$5$0$7$4$6(4/crlslllWwZddxw_u\
~xwvcqW20$5$0$7$4$6(4/eupvugYjpZ70$5$0$7$4$6(4/lmkzdvF0$5$0$7$4$6(4/zqoiuxznyW_cekd_jlhme_q~htshX\
__mV5$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$lh1$~4#3#2#1#0(4(1/$X3$~u2$~4#4#3#2#1(4#0#4#3(4$qZ2#4#3$a1$\
1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3$B$1$1$C#0(1^$~4#4#3#2#1(4(3$tW1$~4#4#3#2#1(4#0(2(6(3(2/myidzngkt1\
0$5$0$7$4$6(4/roq_a_ogvogI0$5$0$7$4$6(4/Wo_Zuuub10$5$0$7$4$6(4/rubfyWbznzitrZuqlglXds20$5$0$7$4$6\
(4/hmzeqvaWmxkdw~iYqy_gpihYoH0$5$0$7$4$6(4/oYqYson__mrxemeyfswjewfkkXYj10$5$0$7$4$6(4/nqlirsXYrye\
vZfqX~Q0$5$0$7$4$6(4/qsrunmnx_eqqpd_hlYwotYvd~Zc10$5$0$7$4$6(4/wkumlsyfxfxhsoxg_~~eshztnvfZyoWaX6\
1$_9/$g2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(\
2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$\
f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u\
4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$\
z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$g\
F$f1$B$1$1$C#0(1^#0(3$L#0(1(2$iF$B$1$1$C#0(1^#0(3$L#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$\
B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C\
#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$L#0(1(2(3/duwlq\
jxyB0$5$0$7$4$6(4/hitqc_Z~k_nwxr~trdngbbvr30$5$0$7$4$6(4/ymfhzb_wscXaZWkYecsiZjvi~bu10$5$0$7$4$6(\
4/aqqz_wmwtyjz~fcbfpy50$5$0$7$4$6(4/_Wgvgd20$5$0$7$4$6(4/xehckhaqhZushsX~V0$5$0$7$4$6(4/huWf~uzy_\
ta40$5$0$7$4$6(4/dnWzXxkytsgG0$5$0$7$4$6(4/aoZbkxfxiYU0$5$0$7$4$6(4/bXqzwmsajD0$5$0$7$4$6(4/meqva\
ecmbXxhrtt_nseqgrlefq20$5$0$7$4$6(4/mknlWZYpmcikgg10$5$0$7$4$6(4/hvbWisaXgy70$5$0$7$4$6(4/bjemnpn\
llP3$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/owxoeU0$5$0$7$4$6(4/zytnhmquynd\
p_er~affB0$5$0$7$4$6(4/qgbnnznftpna30$5$0$7$4$6(4/YxdWkzcmerng10$5$0$7$4$6(4/fxknuydmYsZb_20$5$0$\
7$4$6(4/iXmhynvuB0$5$0$7$4$6(4/Zlhu~YtZha_nesi20$5$0$7$4$6(4/~cqvhlomk10$5$0$7$4$6(4/YvgYc_u~yB0$\
5$0$7$4$6(4/bdfnmn_udzknsxWq~v10$5$0$7$4$6(4/bnz~xwnWujXyzosy~uholpWF0$5$0$7$4$6(4/drWctffuejw_ru\
uXhvr10$5$0$7$4$6(4/_kZdoovadfZarrjD0$5$0$7$4$6(4/smvcgwwepcXwdjK0$5$0$7$4$6(4/rsrhjvkmG7$~2/$~3#\
0(1/$bB#1#0(2/$fL#2#1(2/$0/$mX1#4#3#2#1#0(5/$~H#5#4#3#2#1#0(6/$X3$~H#6#5#4#3#2#1(6$c2#7#6(2^#0(1$\
_7#6#5(2(2/lyiqqxphivxusjF7$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$0/$mX1#4#3#2#1#0(5/$~H#5#4#3#2#1#0(6/\
$X3$~H#6#5#4#3#2#1(6$c2#7#6(2^#0(1$_7#6#5(2(2/XiYuuYujoxaG2$~2/$~3#0(1/$X3$c2#1#0(2$_7#1#0(2(2/um\
Zm~vumogfcnYrufZk_gbdtqs~g23$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/eeWf~z~~xlpxcnpeiyYxg53$~2\
/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/yyxssmielbjlwshE0$5$0$7$4$6(4/YavrgvpiuvmZadjiXgpuejz~ywx\
vjehgg_mhmfizxltiN0$5$0$7$4$6(4/fnZcoxgoa~ojj~ut10$5$0$7$4$6(4/enZYx_cteqK0$5$0$7$4$6(4/hlxcvcuga\
gv10$5$0$7$4$6(4/bvtdkfXerX~10$5$0$7$4$6(4/YbYyncZwyrmxb_WjZ60$5$0$7$4$6(4/hlpnljalxtgfeqk80$5$0$\
7$4$6(4/fllbXkxekfwWgv_fhrrecZWzwh~oleZdhqpzkpmtxzmWbsa40$5$0$7$4$6(4/fltnajZXyzjZxze~bnjZajxZ~ga\
vbW~ue_~hgabhnxeewrgex~Y50$5$0$7$4$6(4/zmsztmckofuZcdpynyZhe20$5$0$7$4$6(4/hnlX_~uglroldslZvzpuku\
iH3$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/nldol60$5$0$7$4$6(4/cq~zfj_bj~ozptmkcgapdWuhqWbixem\
mikmlcumN0$5$0$7$4$6(4/d_hb~vYxgpwobzlZzlwYvaalwq~ks_an_sutqc_tqgkWpys30$5$0$7$4$6(4/YdrqjjyxetlX\
gkoc_sjWergfXp_nlopZbxnvg~jx_emdlovi~a~rJ0$5$0$7$4$6(4/bzqvrjauyXqlusqnp~b_qttsYnse10$g2$3$q3$p3(\
3/rclWz~wqtcn30$g2$3$q3$p3(3/bsabYjs~fiyqnzbbjsY_lgxthj_zu20$g2$3$q3$p3(3/owXffxgcjyYzXuXreXwdN0$\
g2$3$q3$p3(3/kags_kjlyWbztm~pmWk50$5$0$7$4$6(4/iitcoYpjx20$5$0$7$4$6(4/kyd~dg~ebk10$5$0$7$4$6(4/Y\
aqudxqjglcZdB0$5$0$7$4$6(4/skYkxhsgc72$~2/$~3#0(1/$X3$c2#1#0(2$_7#1#0(2(2/YkWbcR3$~2/$~3#0(1/$bB#\
1#0(2/$X3$pb3$2$c2#2#1(2$dB$jJ$c2#2#1(2$_1$c2#2#1(2$c8$c2#2#1(2$_7#2#1(2(2(2(2$y_2$c2#2#1(2$rh1$c\
2#2#1(2$nJ$c2#2#1(2$_7#2#1(2(2(2(2$rd3#2#1#0(3(6$2|$tV$pb3$2$c2#2#1(2$dB$jJ$c2#2#1(2$_1$c2#2#1(2$\
c8$c2#2#1(2$_7#2#1(2(2(2(2$y_2$c2#2#1(2$rh1$c2#2#1(2$nJ$c2#2#1(2$_7#2#1(2(2(2(2$rd3#2#1#0(3(6$pb3\
$2$c2#2#1(2$dB$jJ$c2#2#1(2$_1$c2#2#1(2$c8$c2#2#1(2$_7#2#1(2(2(2(2$y_2$c2#2#1(2$rh1$c2#2#1(2$nJ$c2\
#2#1(2$_7#2#1(2(2(2(2$rd3#2#1#0(3(6$2^$pb3$2$c2#2#1(2$dB$jJ$c2#2#1(2$_1$c2#2#1(2$c8$c2#2#1(2$_7#2\
#1(2(2(2(2$y_2$c2#2#1(2$rh1$c2#2#1(2$nJ$c2#2#1(2$_7#2#1(2(2(2(2$rd3#2#1#0(3(6$xD^(3(2/lqa~os_40$5\
$0$7$4$6(4/Zbykuegasg30$5$0$7$4$6(4/hY~zrzy_F0$5$0$7$4$6(4/XqkXzfzYfqbfjnbbq_10$5$0$7$4$6(4/iumug\
pngwxX90$5$0$7$4$6(4/gwrv~yz~tpXD0$5$0$7$4$6(4/oxhymzxon10$5$0$7$4$6(4/~oW~skbsmbfmdsgfjsyoitrV0$\
5$0$7$4$6(4/YxtZhbkzix~sXbZqym50$5$0$7$4$6(4/jrxlfvmpeo60$5$0$7$4$6(4/XvjXWoYfYwntYpnuXL0$5$0$7$4\
$6(4/ldZiWH0$5$0$7$4$6(4/alWfZlhdts~yjwYpeWyXjcm30$5$0$7$4$6(4/uoajqqlWbsW20$5$0$7$4$6(4/epZovtzk\
iYgto40$5$0$7$4$6(4/hxwWqcj_pdspfvXsfpptXjnXnx50$5$0$7$4$6(4/gxwbtdnyptazZvXl~g40$5$0$7$4$6(4/etf\
Wlzdhhwrrldo10$5$0$7$4$6(4/qfpwefvszg70$5$0$7$4$6(4/fhdvez_scbc_ofZjvYaf10$5$0$7$4$6(4/e~gXxjdsez\
r_vwXjbagefnuZrXy_hqsib_epnuj~cWmlhitybbiWuilXfccO0$5$0$7$4$6(4/f~wWgnYl_yxg_mqh~brfo_Ybmuhhmair9\
0$5$0$7$4$6(4/b~pwfx_nlzeqar~~rgoodXutflaytxgrkz_fdywvlnyundK0$5$0$7$4$6(4/hzrnawpkWWhkragbiwl~_p\
vM0$5$0$7$4$6(4/Zhxlmfoymc_gwhbh10$5$0$7$4$6(4/Wf_qbpjsgXpnXuzarzp~dkomkjmgp_xf_wiwXekuuhnzmgcjv_\
40$5$0$7$4$6(4/Znuzt_rnxYcvL0$5$0$7$4$6(4/rYvu_aj~x52$~2/$~3#0(1/$X3#1$c3#1#0(2(2/eextoqsjd22$~2/\
$~3#0(1/$X3#1$c3#1#0(2(2/pegep_g~~Xtb20$5$0$7$4$6(4/~ikratZdzv~b10$5$0$7$4$6(4/WrrlgrtXqv~b10$5$0\
$7$4$6(4/zwlbfwktkZe_YX20$l1/c_xYgzvcvrZXlkWtrbrXpird10$l1/yc~ZrhaZozZwprihn30$U/Xaqiexvhkd30$U/l\
_jxZzdh60$U/iyiurXmdXqcunbpglWdhimYfpaYZkla20$U/clmwk_lshpj10$5$0$7$4$6(4/joYibwbrm80$U/XzjuYgzrW\
tunxizzaylmWc20$U/X~jYxvmXa~ptdZzujnfWsonpZfizom20$U/fldcmeyhipwmZv_fdeektxlXbtorkwgxdZm_20$5$0$7\
$4$6(4/jysaZtWdlcr40$U/dbYdsnZfjqlyjjS0$U/okjysynzzZXcXa10$U/acbazbzwxquB0$U/kqfove~vYwsE0$U/baam\
rqharf_hxzbZxxvbjeicd10$U/rgdhZmwU0$U/vytiYmwU0$U/YmuabncXuybqec60$5$h1$c5$q5$r5(4/YqkggWgsi20$U/\
wusyaWI0$U/g~Xm_WwaYpfsZF2$ZC/$mK#0(1/$xF#1#0(2/Yuht_WyeqXnlW_E2$ZC/$mK#0(1/$xF$iR#1$dc1#1$zm1#1#\
0(2(2(2$sb1#1#0(2(2/pqv~cxisug22$ZC/$mK#0(1/$xF$iR#1$se1#1$gm4#1#0(2(2(2$sb1#1#0(2(2/leXt_ldceWrw\
Ydgsralqsllu_rxhbyderop12$j1/$i8#0(1/$u6$Zn2#1(1$~k2$s7#1#0(3(2/x_uggvyrwk~ZZ14$q4/$oW1#0(1/$jl1#\
1(1/$il1#2$sP#2$am1#2$Yl1#2#1(2(2(2$jN#2$mf1#2$tg1#2$om1#2#0(2(2(2(2(3/$tq1#3#2#1#0(4/aWktk~W20$l\
1/zYuke_ndJ0$U/zX~lV0$5$0$7$4$6(4/Ys~upj~bqzyo10$5$0$7$4$6(4/mtzrjT0$5$0$7$4$6(4/enhhktsXZfbl40$5\
$0$7$4$6(4/c~qrs_tpqj40$5$0$7$4$6(4/WZdisquWX90$5$0$7$4$6(4/etntmvkoncr60$5$0$7$4$6(4/sgywa50$5$0\
$7$4$6(4/w_juZemguZqF0$5$0$7$4$6(4/cqfpkbdiZxZxZ10$5$0$7$4$6(4/WkYmmtF0$5$0$7$4$6(4/cuhWyl30$5$0$\
7$4$6(4/myX~~pb30$5$0$7$4$6(4/kent~_untu20$5$0$7$4$6(4/io_gqYhclZoL0$5$0$7$4$6(4/lt_~wf10$5$0$7$4\
$6(4/fmzsZkshZymlrq40$5$0$7$4$6(4/YmjxlfcmnvG0$5$0$7$4$6(4/jenYbzergsqaxzk20$5$0$7$4$6(4/tsWwergf\
uWpf_k10$5$0$7$4$6(4/hvfbjZgxtXwliN0$5$0$7$4$6(4/vmkn~jWpm50$5$0$7$4$6(4/gdY_hoscjY10$5$0$7$4$6(4\
/gn~jav~cddjjyWWjvc20$5$0$7$4$6(4/epXzijXWvkn~p40$5$0$7$4$6(4/hndbxeacZkzjgiuftzobyvuxygwXrvinXnd\
j_ZZ10$5$0$7$4$6(4/w_zdtWporvzb_gs~st60$5$0$7$4$6(4/Yblv_sekrXjlsW_e30$l1/jrpligwglkalczxplka~40$\
l1/npnlwlslqYZerpkqmW80$l1/lpdXrbhXjdugjkYyiYiWdi10$U/aauZxmqpwg20$U/aWkjd~xbYuxZG0$U/XxtnptyXeig\
22$j1/$i8#0(1/$u6#1#0(2/rawaYiY12$j1/$i8#0(1/$u6#1#0(2/skjvojbaqzyo12$j1/$i8#0(1/$u6#1#0(2/iytksh\
YdzkW50$5$0$7$4$6(4/blvbnqeznqqehW_h_fm~jwho70$5$0$7$4$6(4/qnxYZstlsudkpid90$5$0$7$4$6(4/YcwsgbyY\
bbXX30$5$0$7$4$6(4/Wtjjn_Zkzblnrmkf10$g2$3$q3$p3(3/q_XcsYngebv_ogpja~bkkdvaze_vekujk_fte10$g2$3$q\
3$p3(3/kW_dX~gacnebI0$g2$3$q3$p3(3/foZdrhhdhoapbx60$g2$3$q3$p3(3/YoYoZzihjoZZvwz~v_yvpx~jxXvYwXu_\
ojfYdE0$g2$3$q3$p3(3/jkW_iwgWvwkt_c_bokzdWmZtyhF0$g2$3$q3$p3(3/YyyXhvWtbmihenZgkZXvxX10$l1/qnjaYr\
nfitkctarksYqbrkihnabxs_rqYubeuxinirWlkvbbboZYcpqXnZbae_snugxejrWgdpqpoYuakfwaxxbxjymqxpi_cj20$5$\
0$7$4$6(4/oqvduv60$U/iZmtcbdpurw_rga~ZnsXhltYg80$l1/iXqghjbhviqkjkqwYewudphteoZth10$U/h_tgr~bs~WY\
c_se~wpwdhzqiB0$U/iZmsZimowgqwhdcczkunsbmYbkmeosytngxqebqfuwrsvvropbbWkuikw70$U/tmuwWivn_vZtrX~ap\
uduwmzkykYo~gclpucsenik~cnI0$U/kenllbo~qZsajj~pnvgmohozceygxYwZqohlzklhiowE4$j1/$X9#0(1/$m_1#1(1/\
$yA#2$e3#2$n6#2$h5#2#1(2(2(2#0(3/$YF#3#2$Zz4#3$A#3$tI#3$gI#3#2(2(2(2#1#0(4(3/opXalax30$U/walYj~hn\
qwC0$U/vnzu~sflklhD0$5$0$7$4$6(4/prdaxubYt60$5$0$7$4$6(4/jldtembluqgoyfpqpmkrlzqpggrn_luduYobbeae\
Xykfo90$5$0$7$4$6(4/ZXYdyeuvY~roztH0$5$0$7$4$6(4/Zqqj~mu~cwdcy10$5$0$7$4$6(4/Z_dZtgjirYcxgzWlXWof\
uln21$YP/$X3$i4#0(1$c3$i4#0(1$tH#0(1(2(2/yaWkZdevaL1$YP/$X3$i4#0(1$c3$i4#0(1$tH#0(1(2(2/pkX_jbnYm\
vZ31$YP/$X3$i4#0(1$c3$i4#0(1$tH#0(1(2(2/WktadvpYewrwWrrkB0$5$0$7$4$6(4/ZyXhmwtgaT0$5$0$7$4$6(4/vp\
bvabXfqupalgfsu_rhq_YanyW~ZwscxhcocqbWp_tykdlyjhw~_tY80$5$0$7$4$6(4/yegwesto_bskzWzq40$5$0$7$4$6(\
4/fnxXXyfyg10$5$0$7$4$6(4/XllpgtpgccdvgjYuzvzfWk_aWtyXX_ohWc_yYeA0$5$0$7$4$6(4/vYqpqnqbcnazcw_u_r\
U0$5$0$7$4$6(4/umujkgckjwkbgXbrfelYsnlheghdp10$5$0$7$4$6(4/wYvmdxYcV0$5$0$7$4$6(4/byripbhs_gtbC0$\
5$0$7$4$6(4/emzt_ahyaYnjuh30$5$0$7$4$6(4/WwkWureblesXplugqyyYbWgA0$5$0$7$4$6(4/ZWoWabekbd~g10$5$0\
$7$4$6(4/WmYgY~pfdZqzfvkknspcoXqb10$5$0$7$4$6(4/pcxkprwzjahoene60$5$0$7$4$6(4/tcrgjlnencswWWldxaY\
sxfzqsn_puybci90$5$0$7$4$6(4/nsmydtumgy~soX_ibiurm_lif~ws_m~s_Xv~U0$5$0$7$4$6(4/jtfll20$5$0$7$4$6\
(4/qskugfkdzs30$5$0$7$4$6(4/uWixbvw~Xpye_yxWtvz~xwZus_knmzXbqYhkcaojzkjngnt10$5$0$7$4$6(4/avpnvs_\
zxmlhlibuv~wcctadoYl~_I0$U/iZatcfe_n_w70$5$0$7$4$6(4/YhexaZXiXC0$l1/wrpqWmzjjyxsZZ_v~nmT0$5$0$7$4\
$6(4/cxt~ZpenkrtqZtrmdxwz~jprWpyp_YbZkd_shdzwzoYd_YyZZigiXZqWipimppjezYdieX_heyZ_huujhynnt~x~chrh\
oxs~vyjnyjrYqy50$5$0$7$4$6(4/mgiuvYXsqpnzailWvXaubhsfsQ0$5$0$7$4$6(4/ynbvqaohdxdYpiunavkrWllzwdxs\
10$5$0$7$4$6(4/upbvlonofXz~pqvpn_ux~iupnvqWrimuZflZazyc10$5$0$7$4$6(4/mlhtqXrisw_zxiiYrpYyenkb~~c\
tuwpe_adD0$5$0$7$4$6(4/qjvwxznuxkYaW_yezabwuebZ_qwXqoZhjWWblXqzohA0$5$0$7$4$6(4/kYaddayawej11$YP/\
$X3$i4#0(1$c3$i4#0(1$tH#0(1(2(2/qabYwm10$U/muhtqfyvYajk30$5$0$7$4$6(4/n_Y~fzsXWzWrgs40$5$0$7$4$6(\
4/mphywzdxal30$5$0$7$4$6(4/Ymssmlh80$5$0$7$4$6(4/k_mof_pbo40$5$0$7$4$6(4/zysjibw20$5$0$7$4$6(4/ap\
zsnbxzD0$5$0$7$4$6(4/kYfgpxWhcX_dzkfyXZanpW30$5$0$7$4$6(4/~mcxgrfunT0$5$0$7$4$6(4/bZbiyYw20$5$0$7\
$4$6(4/~qznsqxzD0$5$0$7$4$6(4/litXddxtZcrbhlB0$5$0$7$4$6(4/iubnznZm~ofnird10$5$0$7$4$6(4/bwaxohrq\
Wsm60$5$0$7$4$6(4/Zlhi_tWlnxdqd71$_9/$X3$tB$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1\
(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$e\
A$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$e\
A$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C#0(1^#1(3$L#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B\
$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2(3$cI#1(1#0(5^(2$gd1$h2$B$1$1$C#0(1^#0(3$L\
#0(1(2$g8$h2$B$1$1$C#0(1^#0(3$L#0(1(2$eA$B$1$1$C#0(1^#0(3$L#0(1(2(2$cI#0(1(3(2/Zsae_tljedgS1$_9/$\
X3$tB$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h\
2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h\
2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$\
1$C#0(1^#1(3$L#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1\
^#1(3$L#1(1(2(2(2(3$cI#1(1#0(5^(2$gd1$h2$B$1$1$C#0(1^#0(3$L#0(1(2$g8$h2$B$1$1$C#0(1^#0(3$L#0(1(2$\
eA$B$1$1$C#0(1^#0(3$L#0(1(2(2$cI#0(1(3(2/Zmumbkz81$_9/$X3$tB$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1\
$C#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0\
(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0\
(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C#0(1^#1(3$L#1(1(2$oO$h2$B$1$1$C#0(1^#1(\
3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2(3$cI#1(1#0(5^(2$gd1$h2$B\
$1$1$C#0(1^#0(3$L#0(1(2$g8$h2$B$1$1$C#0(1^#0(3$L#0(1(2$eA$B$1$1$C#0(1^#0(3$L#0(1(2(2$cI#0(1(3(2/W\
uWmv24$~2/$~3#0(1/$~2/$qT#0(1/$X3$lu5$2$lH#1$c2#3#2(2$jJ#1$qU#1$nJ#1#0(2(2(2$jJ$c2#3#2(2$_1$c2#3#\
2(2$c8$c2#3#2(2$_7#3#2(2(2(2(2$vQ$2#1$lH$qU#1$nJ#1#0(2(2$XV#1$nJ#1#0(2(2(5$vQ$2$c2#3#2(2$lH$_1$c2\
#3#2(2$c8$c2#3#2(2$_7#3#2(2(2(2$XV$c2#3#2(2$nJ$c2#3#2(2$_7#3#2(2(2(2(5(8$zq2$2#1$c2#3#2(2$lH#0$XV\
#1$nJ#1#0(2(2$c8$c2#3#2(2$_7#3#2(2(2$XV$c2#3#2(2$nJ$c2#3#2(2$_7#3#2(2(2(2(8(2/mdd~N0$5$0$7$4$6(4/\
W_rkxeoua20$5$0$7$4$6(4/s_xoZpswwfXtn90$5$0$7$4$6(4/ob~Yheetix60$5$0$7$4$6(4/vpXcloWbteqcsmWjXXmi\
bo10$5$0$7$4$6(4/pWvclaisnyfklqWpfXoaXvsl10$5$0$7$4$6(4/falYfhbvewpsiqXxtfakgdYwpwlgux20$5$0$7$4$\
6(4/niicsjtxurpL0$5$0$7$4$6(4/njbuoXY_jouniwomw20$5$0$7$4$6(4/lndjjyyaehxen_~drbou60$5$0$7$4$6(4/\
lalzb_wasbmZqvwqqZbWA0$g2$3$q3$p3(3/aYvgoYYhtesnyZsdiy_10$g2$3$q3$p3(3/pkekxgakak20$g2$3$q3$p3(3/\
hodlnkxyYwC0$g2$3$q3$p3(3/YW_iXgkzdrhA0$5$0$7$4$6(4/gjfaumf~60$g2$3$q3$p3(3/iokvhvztbptacgcvyeWui\
vXdljxnXlbZXmjiwbkcP0$g2$3$q3$p3(3/eyyy_mphzunYfbyazXf~l~kimxypbxuayadfZehWrjG0$5$0$7$4$6(4/eptfd\
vdugU0$g2$3$q3$p3(3/xolsiiYfjomvX~unvonwa50$g2$3$q3$p3(3/woqYtstyageWvckuxxxqybktYZYbXjaS0$g2$3$q\
3$p3(3/necr_Y~hukjditfhYgXaZz~gXkzme20$g2$3$q3$p3(3/dYoswsYayrrgZbneqsZsnmziehdsZhvyipXnYqnhelfcc\
wwzchldfa~xrkiWrkhcgC0$5$0$7$4$6(4/jWkrfodtXX10$5$0$7$4$6(4/moa_cuXnls_W~10$5$0$7$4$6(4/jYqv~goZX\
kmtu_u40$g2$3$q3$p3(3/iesh_ZpiatbYtbtooxqgzZig_30$5$0$7$4$6(4/klxqhu~ldtdu60$5$0$7$4$6(4/pn~kemdz\
uuunrrO0$5$0$7$4$6(4/XxdprXglxjjhpsaybwrlpzqspcpkudWcrtbfohdqfkizpvnvre30$5$0$7$4$6(4/mnfYZunvywj\
Yirveanm_msln~brwfmmlpZJ0$5$0$7$4$6(4/yptYqkXxankXppqae~mfjcWcC0$5$0$7$4$6(4/hhXxxaXYaja_wa40$5$0\
$7$4$6(4/cviZsxfoxfrE0$5$0$7$4$6(4/~isvgg~WvXbpdl~eqmm_am~Yvvfy_roeqfqW10$5$0$7$4$6(4/enhfY_wYkZi\
W20$5$0$7$4$6(4/hn~XgeXssp~dxppstvrc10$5$0$7$4$6(4/i_xXgrf_fZhzi_tfiagqbvlb~ghkdnqiXhYYm_H0$5$0$7\
$4$6(4/fnpffi~ooicigiYXoaYp~ccseL0$5$0$7$4$6(4/oprwuficluuchmfedopqehXkZvl_jwkibidfycbZwh_tuvyywi\
rh_grqujucefbsglpybV0$5$0$7$4$6(4/qffpzcZ~kanomnca~z43$~2/$~3#0(1/$1/$X3$v6#0(1#3|$tV$v6#0(1$v6#0\
(1#3^$v6#0(1$c3#3#2(2^(3(2/tiYW_khtun_kW~znZ~tgrK0$5$0$7$4$6(4/iYapjpoeb20$5$0$7$4$6(4/mnZfsyZxM0\
$5$0$7$4$6(4/olbZgqYcpvrd_sfpfb_tYiY20$5$0$7$4$6(4/oZlramae_A0$5$0$7$4$6(4/vWuq_dzk_ftlpI0$5$0$7$\
4$6(4/yWv~sxogc70$5$0$7$4$6(4/aitoxymZpvkts10$5$0$7$4$6(4/wsrwiytZld_spuijM0$l1/XrslkwrpyrlZ_lllr\
ZWfZt_ahpxI0$U/iXauZilkrnfvrhtziYbYlxtzWXxqXa_mnv20$5$h1$c5$q5$r5(4/jnbpzmoqiqhtssxpv~pbuupnYyajb\
oE0$U/vmuvquroltoZafskjpvwqtI0$U/hzgoXicoY~ztvuvytkigo_na_szkj70$U/fgsxefv~f~kjykjxA0$U/wjtlxc_wa\
rpawwWqz20$U/fyyfpjWogfmflK0$U/iXuqypqvfpwegpbtm~xhfiv40$5$0$7$4$6(4/WZtoom_ivvXwijz~ZYnrkqwhpsdg\
YpmglarkpmmaO0$5$0$7$4$6(4/Zj~giapkzYycdqdqogptlyzmtuspeuWZqpilgwfefoWmundjmjinm_t_xlfqWsbptZZw_v\
nxv_E0$5$0$7$4$6(4/zusucYvctcqapbxjnznqczzZvcqjyybzdlugfhnpzB0$5$0$7$4$6(4/ejpldafezWggzvhjnxxx30\
$5$0$7$4$6(4/sigcYwuWqc20$5$0$7$4$6(4/bXtZYrswrwdnntjwme~tfavuC0$5$0$7$4$6(4/efwaaxb30$5$0$7$4$6(\
4/ntY~10$5$0$7$4$6(4/quWb~jXwZb20$5$0$7$4$6(4/fXguwkrtdcxh~ancwozvaA0$U/~Xmijd20$5$0$7$4$6(4/hdji\
pfobxkfitr_hyr50$5$0$7$4$6(4/iajZWdntywwYy_14$j1/$X9#0(1/$m_1#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2#0(\
3/$YF#3#2$Zz4#3$A#3$tI#3$gI#3#2(2(2(2#1#0(4(3/mWkeyuv10$5$0$7$4$6(4/njzpwW_ZWY50$5$0$7$4$6(4/jgyf\
X_G0$5$0$7$4$6(4/xYlgYmZZuuWscuJ0$U/dchkuysbaeozzqqbq40$5$0$7$4$6(4/eqlfs~kyXjjparXuoolq70$5$0$7$\
4$6(4/uarylwezgo10$U/XYYvsrflcrzu11$q4/$jG$sc1$YN#0$1(2$h1$c8$h1$sN(2(3$ji1$h1$yg1$YN#0$1(2$1$u2$\
1$sC(2(3$sN$zg1$YN#0$1(2$1$e8(3(4(2/jeXminlvzqkwYpnneC1$q4/$jG$sc1$YN#0$1(2$h1$c8$h1$sN(2(3$ji1$h\
1$yg1$YN#0$1(2$1$u2$1$sC(2(3$sN$zg1$YN#0$1(2$1$e8(3(4(2/hmjsgc_kohny71$q4/$jG$sc1$YN#0$1(2$2$lH(3\
$ji1$2$yg1$YN#0$1(2$1$u2$1$sC(2(3$xD$zg1$YN#0$1(2$1$e8(3(4(2/henlzbzsj11$q4/$jG$sc1$YN#0$1(2$2$c8\
$2$xD(2(3$ji1$2$yg1$YN#0$1(2$1$u2$1$sC(2(3$xD$zg1$YN#0$1(2$1$e8(3(4(2/rotkaWzzp11$q4/$jG$sc1$YN#0\
$1(2$2$lH(3$ji1$2$yg1$YN#0$1(2$1$u2$1$sC(2(3$xD$zg1$YN#0$1(2$1$e8(3(4(2/memrflYjbetanofn93$1/$q4/\
$1/$jG$sc1$YN#1$1(2$cH$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#2$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6\
(6(1$c8$cH$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#2$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1$lR$a1$1\
$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#2$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1(2(3$ji1$cH$a1$1$1$1$_C\
$1$1$mD$1$kD$1$hA(2(2(3#2$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1$yg1$YN#1$1(2$1$u2$1$sC(2(3$lR\
$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#2$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1$zg1$YN#1$1(2$1$e8\
(3(4(2/sYqZlmox13$1/$q4/$1/$jG$sc1$YN#1$1(2$cH$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#2$M$1$1$1$p8$1$\
hB(2#0$m1$1%1$q8%1(1(3(6(6(1$c8$cH$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#2$M$1$1$1$p8$1$hB(2#0$m1$1%\
1$q8%1(1(3(6(6(1$lR$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#2$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(\
1(2(3$ji1$cH$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#2$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1$yg1$Y\
N#1$1(2$1$u2$1$sC(2(3$lR$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#2$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3\
(6(6(1$zg1$YN#1$1(2$1$e8(3(4(2/qabYwm13$1/$q4/$1/$jG$sc1$YN#1$1(2$cH$a1$1$1$1$_C$1$1$mD$1$kD$1$hA\
(2(2(3#2$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1$c8$cH$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#2$M$1\
$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1$lR$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#2$M$1$1$1$p8$1$hB(2#\
0$m1$1%1$q8%1(1(3(6(6(1(2(3$ji1$cH$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#2$M$1$1$1$p8$1$hB(2#0$m1$1%\
1$q8%1(1(3(6(6(1$yg1$YN#1$1(2$1$u2$1$sC(2(3$lR$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#2$M$1$1$1$p8$1$\
hB(2#0$m1$1%1$q8%1(1(3(6(6(1$zg1$YN#1$1(2$1$e8(3(4(2/jiYWgvwhu_oi13$1/$q4/$1/$jG$sc1$YN#1$1(2$cH$\
a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#2$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1$c8$cH$a1$1$1$1$_C$\
1$1$mD$1$kD$1$hA(2(2(3#2$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1$lR$a1$1$1$1$_C$1$1$mD$1$kD$1$h\
A(2(2(3#2$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1(2(3$ji1$cH$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3\
#2$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1$yg1$YN#1$1(2$1$u2$1$sC(2(3$lR$a1$1$1$1$_C$1$1$mD$1$k\
D$1$hA(2(2(3#2$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1$zg1$YN#1$1(2$1$e8(3(4(2/calynyZ__13$1/$q\
4/$1/$jG$sc1$YN#1$1(2$cH$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#2$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3\
(6(6(1$c8$cH$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#2$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1$lR$a1\
$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#2$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1(2(3$ji1$cH$a1$1$1$1$\
_C$1$1$mD$1$kD$1$hA(2(2(3#2$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1$yg1$YN#1$1(2$1$u2$1$sC(2(3$\
lR$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#2$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1$zg1$YN#1$1(2$1$\
e8(3(4(2/duwlqjxyB0$U/vuxoYdcyvg20$U/Zaglvjdj53$1/$q4/$tJ$C#1(1(1/$jG$sc1$YN#1$1(2$cH#2(1$c8$cH#2\
(1$lR#2(1(2(3$ji1$cH#2(1$yg1$YN#1$1(2$1$u2$1$sC(2(3$lR#2(1$zg1$YN#1$1(2$1$e8(3(4(2/foZvvZlXygz_hR\
0$g2$3$q3$p3(3/c_nubuy_gqYaeoqYXN0$5$0$7$4$6(4/hlvagZpZmWpz60$g2$3$q3$p3(3/rawaYiY10$g2$3$q3$p3(3\
/qftqjraet20$g2$3$q3$p3(3/sicYqyt_tdm20$g2$3$q3$p3(3/ldlueshjkXfdo30$5$0$7$4$6(4/hWfutkZwvvYphzYo\
mgkfxmkkxjjC0$5$0$7$4$6(4/oZdlbih40$5$0$7$4$6(4/dsgnWnoYubxc_Wdg20$5$0$7$4$6(4/pnjtmXofmdekipu20$\
g2$3$q3$p3(3/Z_loqfcv10$g2$3$q3$p3(3/hofbgZ~qeqazglyuX30$g2$3$q3$p3(3/iazqZhmyYerd~t40$g2$3$q3$p3\
(3/vYfmjod__eZvE0$5$0$7$4$6(4/fq~rWkwn_uYz~22$j1/$X9#0(1/$u6#1$~F#1#0(2(2/oqvduv60$U/ZmZ_mZ~40$l1\
/icWrqyjwr90$l1/wmpmzysk_u80$5$0$7$4$6(4/XpjozabwiwtYivmnzR4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h\
5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/Yrjhtk~pqY_rmvhuig14$j1/$X9#0(1/$XA#1(1\
/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/iuwoYz_gpoksk~24$j1/$\
X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/zsmbsaj\
hA4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4\
/nqwyWbcYimrkt90$U/tnxtvguaf24$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#\
2#0(2(2(2(2(3/$aB#3#2#1#0(4/~gvojYc~ujlhkZqoYagZYs22$q4/$oW1#0(1/$jG#1$wg1#1#0(2(2/soaixlhxwzYndz\
otuzsufuniL2$q4/$oW1#0(1/$jG#1$wg1#1#0(2(2/Z_ikipetanZD2$q4/$oW1#0(1/$jG#1$wg1#1#0(2(2/ysgWis_nck\
g~micfnhZh22$j1/$i8#0(1/$u6#1#0(2/rwrlvi_qb20$U/hcwqWktalfZjxixXg~20$U/ekdtruixajtgx_rXxt~tdjxf_s\
_kssbqozlodligb10$U/ZW_eurbb~~ilzjD2$tm1/$zt1#0(1/$_a2#1#0(2/YqkggWgsi22$kG/$yH#0(1/$eI#1#0(2/xid\
fZh~htvgA2$kG/$yH#0(1/$eI#1#0(2/pYlbvgl32$kG/$yH#0(1/$eI#1#0(2/myidzngkt12$kG/$yH#0(1/$eI#1#0(2/y\
kjlpvO2$kG/$yH#0(1/$eI#1#0(2/jyiYL0$U/pwxtpffdcgow52$kG/$yH#0(1/$eI#1#0(2/lafjWamgaawZ12$kG/$yH#0\
(1/$eI#1#0(2/lulWXZxhpeysntB2$kG/$yH#0(1/$eI#1#0(2/cc~gwh_bdgtxn_clk30$U/Zo_vjWpecZil82$ZC/$mK#0(\
1/$xF#1#0(2/Xughmlsr72$ZC/$mK#0(1/$xF#1#0(2/jgsn~W10$U/pgy_kml_iZ~eT0$5$0$7$4$6(4/iXamzuu40$5$0$7\
$4$6(4/eXw_zhi22$j1/$i8#0(1/$u6#1#0(2/gabhZxZ__13$j1/$i8#0(1/$q4/$lY4$XW9#0#2$p7#2#1(2(3$nm6#2$yg\
1#0$1$u2$1$sC(2(3#1$zg1#0$1$e8(3(4(2/YkWbcR2$j1/$i8#0(1/$u6#1#0(2/h_tZlmox10$U/iYltfueXvmiWashW30\
$U/tkZeedslwY_20$U/hhnmhlWqjkA0$U/gpfdvsdmxmkeznomyesXqbq20$U/hnboclewafmtaaYWncqW~70$U/vicfaZ~so\
oD0$U/tcltenuiZu10$U/xuxfqY20$U/jYutZviWYyazfYcYhwhzsE0$U/aubggsZvXD0$U/xiy~uaopymbD0$U/imyb~eqqZ\
ofXfW30$U/ykiWXgXjdheozcWvkw~owdYwc90$U/de~laupzwZsnvxsgooYp~ZhayzpvyrlnixhmwY_Xk_psumWrH0$U/dkz_\
dsZvXD0$U/xktZdfbmZu10$U/p_Ykk~qpYw20$U/dXnqWykK0$U/woayZjt20$U/qur_ktiWfumh40$5$0$7$4$6(4/hitYtm\
mzxqZm~hkiqYlbYakqgm~kZfurjmkha20$5$0$7$4$6(4/gmtqjptiwWcanpudgpanqweth_ZiobpjklczZezfhswoynp20$5\
$0$7$4$6(4/ncqtstzauvzoXcldz20$5$0$7$4$6(4/fvsthXafZhqpC0$l1/_X~_WubYf_Xmha20$5$0$7$4$6(4/gjpgdXb\
zucyggokh10$5$0$7$4$6(4/~exqwtrjou10$5$0$7$4$6(4/XdqzoZuzpu70$U/hhtkctxp~krpWZrwwzc10$5$0$7$4$6(4\
/WWfeasXmZzp~tH0$5$0$7$4$6(4/axjxncxgtctepkwt70$5$0$7$4$6(4/zgyhjnotkXxywfWYhZnWrlZbagK0$5$0$7$4$\
6(4/Wesoygzf_ilok_rnxkvvgneXWou_ufdvfgszwrljxbycq10$5$0$7$4$6(4/_Yh_ZsXnZub~ey_~invwYyYyywvpt20$5\
$0$7$4$6(4/iurWcuahyviysbY~komqfdWXWfkimnb20$5$0$7$4$6(4/__fiZnxsZtB0$5$0$7$4$6(4/XvjiXpfp~moa30$\
5$0$7$4$6(4/WX_k~tcjayn20$5$0$7$4$6(4/Xr~xZrfcXxsseF0$5$0$7$4$6(4/~wjnzsfit_sl60$5$0$7$4$6(4/ZcWX\
mXpuaB0$5$0$7$4$6(4/uYadsqZYpobaxD0$5$0$7$4$6(4/nhtoWnA0$5$0$7$4$6(4/oarkfpYd~~tgS0$5$0$7$4$6(4/Z\
bohenmddWzc90$5$0$7$4$6(4/fqffpsnYlxopfi11$YP/$X3$i4#0(1$c3$i4#0(1$tH#0(1(2(2/agbsolR0$5$0$7$4$6(\
4/wtntxyi~10$5$0$7$4$6(4/iigjwlmzbgtlrkokesltZ_~wpzoxcl_a~p_90$5$0$7$4$6(4/WeWgigfepmbwxpdntvWutn\
kXdrbawnurxutses~wfgvXgcE0$5$0$7$4$6(4/nrZafYgspak70$5$0$7$4$6(4/aXonzutji50$5$0$7$4$6(4/fnZsebwp\
tfhq30$5$0$7$4$6(4/eavYxmiu~_nqYXYed11$_9/$g2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$\
L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1\
(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_\
2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$L#0(1\
(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$\
g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$L#0(1(2$iF$B$1$1$C#0(1^#0(3$L#0(1(2(2$\
zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z\
2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(\
6$uH$B$1$1$C#0(1^#0(3$L#0(1(2(3/ZiXpdeW~dagfrgYbeguaxu~w91$_9/$g2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$~E$\
f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$\
1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$\
C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hD$f1$B$\
1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0\
(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$L#0(1(2$iF$B$1$1$C\
#0(1^#0(3$L#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0\
(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C\
#0(1^#0(3$L#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$L#0(1(2(3/sentZox31$_9/$g2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$\
~E$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1\
$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1\
$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hD$f1\
$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$\
C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$L#0(1(2$iF$B$1$\
1$C#0(1^#0(3$L#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$\
C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$\
1$C#0(1^#0(3$L#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$L#0(1(2(3/rgmptqbp10$5$0$7$4$6(4/cghhyatdjqoix51$_9/\
$g2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$\
B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$\
1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$\
B$1$1$C#0(1^#0(3$L#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$\
1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$gF$f1$\
B$1$1$C#0(1^#0(3$L#0(1(2$iF$B$1$1$C#0(1^#0(3$L#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1\
$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^\
#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$L#0(1(2(3/dinjvbixdW\
mpsY~yrcvaxu~w91$_9/$g2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#\
0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#\
0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0\
(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#\
0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#\
0(3$L#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$L#0(1(2$iF$B$1$1$C#0(1^#0(3$L#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3\
$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0\
(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$\
L#0(1(2(3/Zimewqbp10$U/loknkj3B$~2/$px2#0(1/$Yv2#1#0(2/$_9/$lh1#0(1/$~2/$~3#0(1/$bB#1#0(2/$tz1#4#\
2#1#0(4/$te5#5#8#7#3#2#1#6#0#4(9/#9/$X3$ra1#7#A#9#5#4#3#8#2#6#1#0(B$Ye3#7#A#9#5#4#3#8#2#6#1#0(B(2\
/nqwmkaF0$5$0$7$4$6(4/YoZzw~e_vXkgzupXy~jzae20$5$0$7$4$6(4/e_tvsyXZclz50$5$0$7$4$6(4/ewmoqgWZcagr\
ocq20$5$0$7$4$6(4/ncxynE0$5$0$7$4$6(4/vcsr_F0$5$0$7$4$6(4/gvbWrzl40$5$0$7$4$6(4/ZtcYrkc~noceprrtg\
seI0$5$0$7$4$6(4/hllbW_fnXrX10$5$0$7$4$6(4/u_tdnwxvO0$5$0$7$4$6(4/_ywwzzrmcbb90$5$0$7$4$6(4/XtYlz\
~ecb50$5$0$7$4$6(4/bjfvyuse30$5$0$7$4$6(4/asfpgaYhpgc30$5$0$7$4$6(4/ZswYWzXXYvjmyW20$5$0$7$4$6(4/\
l_jdhZkkieaW_WbaenWqfuZlYyjttyWehbvvocezwqXafYhmx~hYXebrjY_yneveZrcXfaWapchWameqvmltYdecrWdmlkWuW\
cbZcxwdR0$5$0$7$4$6(4/hwmjzz_kqyqgaYn~bXwupii~tWpcY_hsjXzoraqkmoloYtyseqpbbzYu_onYkvhWfgmpvlazYjq\
xhvrayA0$5$0$7$4$6(4/axwlWqWuYzoZ30$5$0$7$4$6(4/flxvzd30$5$0$7$4$6(4/qpd_gtkE0$5$0$7$4$6(4/Z~agbX\
suygg~l50$5$0$7$4$6(4/juxxyndpofcf_dv~_Wvp10$5$0$7$4$6(4/brmXmgZZw~ezsnZjyy~kkeg70$5$0$7$4$6(4/nq\
vt~avtlYzr~_vrpzuZtl10$5$0$7$4$6(4/hZof~jvnhges~yT0$5$0$7$4$6(4/hjfbviYxwsWYmilaJ0$5$0$7$4$6(4/dp\
binflp10$5$0$7$4$6(4/ZtmqpglnpoWg_nzZ_g80$5$0$7$4$6(4/XrpojlmZg_hxuI0$5$0$7$4$6(4/lhdvtpz_90$5$0$\
7$4$6(4/azdywWZlWWYak30$5$0$7$4$6(4/alZ~iuqkfoymgbscjjdxYs73$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#\
0(3(3/cmkgmtf10$5$0$7$4$6(4/jrnzWrhvff20$5$0$7$4$6(4/mllbXYXfbj23$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD\
#2#1#0(3(3/xYjZoj~xtexdO3$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/mkhfbmmxmt~bouchzebarjifXYqao\
dswmvzy93$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/pYqafaseYqzqqZuwjmprtvdnjbagY_dkd10$5$0$7$4$6\
(4/dnpzhi_vkwcM0$5$0$7$4$6(4/fcmodvgdonkmg_A0$5$0$7$4$6(4/tqzwtggrxft_o~ojrdtXzetypancjdgzptmh20$\
5$0$7$4$6(4/kgwXwphnzh_txauY~WopnneWtYuabtZuwU0$5$0$7$4$6(4/WlZds__qsyunpkS0$5$0$7$4$6(4/tkZZivkp\
kYkXjqovpdfmw40$5$0$7$4$6(4/Whrwthm~~vljp10$5$0$7$4$6(4/hlxvfcxYpZWhvYyoQ0$5$0$7$4$6(4/wqwtthr~od\
qnurezcXm60$g2$3$q3$p3(3/f_ymX~mbkyawrf~byf10$5$0$7$4$6(4/YwhZgixqzhkhnojvuY_ptlZgygWXw_euu~mwfr_\
o~fnWfJ0$5$0$7$4$6(4/c~f~XZzbyvreglA0$5$0$7$4$6(4/Ylxt_eeyfetf20$5$0$7$4$6(4/~WufjXpnl30$5$0$7$4$\
6(4/~qrgbmtzK0$5$0$7$4$6(4/qljwzwlz~~uk80$5$0$7$4$6(4/a~vejtgazzemeysL0$5$0$7$4$6(4/Xrj~mlpxvs_~r\
ttetvukfhXZzl~hYB0$5$0$7$4$6(4/xubeuevic_uibl10$5$0$7$4$6(4/mwnoscuvebsyioy_jT0$5$0$7$4$6(4/dtwjw\
ivvaxozcv20$5$0$7$4$6(4/hftwyXhwwO0$5$0$7$4$6(4/eY~ydcpXvnm50$5$0$7$4$6(4/hwcoZoxviZgkofjvtqassvw\
viXfhwsprjwwaqeuacduZWZWrpfcmqpXso_ibn_mYoQ0$5$0$7$4$6(4/cZdiynfngexubnicaqZvYeW_qivul~clmn_br_Xn\
kXYWtmjanub30$5$0$7$4$6(4/YofpvwboZXwY_zseklY~utqxbvpid~b~ardWmWhfogiZ_cwkZnYM0$U/lsploslagWG0$U/\
t_ductfxtdWccn_czswsu60$U/ngwxfmqdwvirzcovZwW20$5$0$7$4$6(4/f_oXYxwptX_lwj_hx_nrcpr_~d~_astyd20$5\
$0$7$4$6(4/wakgzlWqs_rupjorgcbulYkplWddio30$5$0$7$4$6(4/pY~XZfctZWxgZaWdb_rchZ_Zjtw60$5$0$7$4$6(4\
/~smebqlzasv~gheyl_L0$5$0$7$4$6(4/ysbztitS2$j1/$i8#0(1/$u6#1#0(2/iwxelj60$U/nynrZbWwnevaZyp~D0$U/\
~qedsfhlYqsihsrbuxrqdtoreytfd~yWbedlftpgiiyj10$5$0$7$4$6(4/~omp~qgqtiov10$5$0$7$4$6(4/YZirurutoks\
g30$5$0$7$4$6(4/WkjuYce40$5$0$7$4$6(4/XyrWjvtbeZ~A0$5$0$7$4$6(4/gnxXziydimZht20$U/cZrepvll~~eyYtr\
50$5$0$7$4$6(4/btffubXYgdvjwievYffebL0$5$0$7$4$6(4/~sceeblqbo~crpcpgXfeomlYck40$5$0$7$4$6(4/WjYsX\
Zrum~pfogqdXryaeXrD0$l1/qusepohbefN0$l1/pine~ifonrb70$l1/cwbwYbXjuZWXg_dvsZv10$l1/vgmmoWody20$l1/\
xkibqelbiXYY_b50$l1/ZozaYtdpkXYY_b50$5$0$7$4$6(4/qrfYwtrWnfXx40$U/y~qyqd30$U/ZbxwotfomtWcmosif90$\
U/bfuopivX_~l_iibqlckxXnm_vqqyagmwijdZ10$U/sn~efsfpueqikmZhchytg10$U/Yrf_Zrx_hahok_qkzmter_WhzbuY\
imn90$U/cgiXaWbj50$U/nsgZfoazih90$U/Xo_sgaYvcnyM0$U/epxzjc_vtoYjafkfsWgXucndwobn70$U/dhllgjlsbZfZ\
cjdirWdxjn10$U/apixryZxgcrisfdomWihhvwtYzdq_uguzfgZurlblkqmaqYaxo60$U/_uvwemsrhtZprafqXhsmmdtolmn\
vxvhcewdfYaeZpkcWrntwZlE0$U/ychn_lfvfzlleZ~sWhqqpcbmkoegZtxmiZ_dtZeZfgdYyZgevvXbl~Whrg~zjpYXhhgdA\
0$l1/btpyeqcfXvndZrjvmfB0$U/eljjkZXjrreaup20$U/epbgnbxioxf_ki10$U/uijgkfdnYt~ltvjs10$U/YcggvWXjxx\
~kzgxzmrmpe10$U/xvbZ60$U/cof_sjlft20$5$0$7$4$6(4/xqqgilf~xddlot_40$5$0$7$4$6(4/YYkfobl_cmx10$5$0$\
7$4$6(4/ykppknYoiigR0$5$0$7$4$6(4/jeWsxxxYf20$5$0$7$4$6(4/glxbhqnfisZ_idfukv20$5$0$7$4$6(4/zZ~~V0\
$5$0$7$4$6(4/epZkrzwfnwkgoZWXw~ylxeZ20$5$0$7$4$6(4/cpucrsqvbj~q60$5$0$7$4$6(4/bbqpebeY10$5$0$7$4$\
6(4/midgzcpoP0$5$0$7$4$6(4/wqvgsaxdteqjkXxfnYzcmbujdtXYxsyneuihXXprrlsrryetjx_YgtminyvxqWXjqdktww\
ddmrh_hWruxwielcufrws_zrjXwsvyn_k20$5$0$7$4$6(4/qiyqpmzwiWhjhZWujsmwyyYcutea~ixrotkQ0$5$0$7$4$6(4\
/_XtdU0$5$0$7$4$6(4/zkkWarW_qa40$5$0$7$4$6(4/mdjgdgs20$5$0$7$4$6(4/iXmjmyZsm40$5$0$7$4$6(4/ggw_Xr\
daYjaghz~keqclfrslczciwzWwe_ZziWalsbbj40$5$0$7$4$6(4/lcgsaXeghngeqmzfbZoqsYxgsYyvaccjikscginozcYe\
J0$5$0$7$4$6(4/XwbkxdYaWZ_gbu~cnrc~vpajtiscuwXkcizllseZYZYYWfczqsgcnfpmpzgnYfr~xZpfq52$j1/$xG#0(1\
/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/fotpwvyqlexzpkc80$X3$~V$h1$c5$q5$r5$h1$a3$h1$fG(2$Y6$h1$\
nP$eP(3$mP$h1$a3$h1$fG(2$q5$r5(4(8$c3$~V$h1$c5$q5$r5$h1$a3$h1$fG(2$Y6$h1$nP$eP(3$mP$h1$a3$h1$fG(2\
$q5$r5(4(8$ym1$h1$c5$q5$r5$h1$c5$Y6$h1$nP$eP(3$mP$h1$a3$h1$fG(2$q5$r5(4(8(2(2/jydXlmssZlaaz10$X3$\
~V$h1$c5$q5$r5$h1$a3$h1$fG(2$Y6$h1$nP$eP(3$mP$h1$a3$h1$fG(2$q5$r5(4(8$c3$~V$h1$c5$q5$r5$h1$a3$h1$\
fG(2$Y6$h1$nP$eP(3$mP$h1$a3$h1$fG(2$q5$r5(4(8$ym1$h1$c5$q5$r5$h1$c5$Y6$h1$nP$eP(3$mP$h1$a3$h1$fG(\
2$q5$r5(4(8(2(2/sentZox30$5$0$7$4$6(4/kuhgpXnj_jaeZhprthzkYD0$5$0$7$4$6(4/Xgste_rdqYvcnuwzrXuj50$\
5$0$7$4$6(4/Zou_phvXgnXaT0$5$0$7$4$6(4/pqwydhn~cmX80$5$0$7$4$6(4/_sWxvi10$l1/npXspjsumsvwpYbouqy_\
svWWxraYggnocYvqprY_I0$l1/mpbXYjvruU0$5$0$7$4$6(4/enhby~rgssl~jtfjyev40$5$0$7$4$6(4/flpzrmrhhuzky\
lcD0$5$0$7$4$6(4/cj~grXm~cufczkWdiZydZdijovlE0$5$0$7$4$6(4/~mhkc~nluWgrpXkzbdlhzrlecmgY10$5$0$7$4\
$6(4/XeqfYzgrkkmhvnj_elriv~nkd_YA0$l1/e~wgpsyxxsjaaZyaeaZjgffy_ybXWnbevrYWWoaim_vpcykupjZbWZhZgqy\
jlWYWk~j_do~~olnYqWYqrvln40$l1/XpWcrXooiYiWhjpqilkXyfjseqpxtpgkdtl~Whgigrgczvitxjkovwo_ypWepjXdpw\
Zdknjqo~xmqhdlZww50$U/esbxYXtfuojWrslum_a32$ZC/$mK#0(1/$xF$iR#1$dc1#1$zm1#1#0(2(2(2$sb1#1#0(2(2/q\
ecbiz92$ZC/$mK#0(1/$xF$iR#1$dc1#1$zm1#1#0(2(2(2$sb1#1#0(2(2/wubXjuxY62$ZC/$mK#0(1/$xF$iR#1$dc1#1$\
zm1#1#0(2(2(2$sb1#1#0(2(2/daapfrxeueoyvf~zdrYilydwiur30$5$0$7$4$6(4/ikmtghC0$5$0$7$4$6(4/fjxahebo\
e~mtkacgt80$5$0$7$4$6(4/huhhYcysjB0$5$0$7$4$6(4/iqtl_tnWbvJ2$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(\
2(2$yG#1#0(2(3/jYqmY~YWrlli10$5$0$7$4$6(4/~mpeuhZ~xeasfjbchD0$5$0$7$4$6(4/fnlniiu_qszu_xpZyW10$5$\
0$7$4$6(4/Zjxz~j~tlumfm30$5$0$7$4$6(4/WaafraWY~r_muprxbddiq~oYdttWskU0$U/fnpfnxeZWgvxggbaknzoZ_de\
D0$U/iZqjujptyrlvYqrbxYijZoZsqkqqdakebtiw10$U/iXeibcuXnpnnZpZhfnXaefyymvw~zYhluvWaykk_rxslzZ20$l1\
/gnljxw_oisafnqr_WzrfwioZhmwhmsgeWdW70$l1/bWvnxzzkhdz62$ZC/$Xl1#0(1/$xF$iR#1$dc1#1$bw1#1$ou1#1#0(\
2(2(2(2$sb1#1$df1#1#0(2(2(2/gaqpZustfhXZzdzfywou82$ZC/$Xl1#0(1/$xF$iR#1$dc1#1$bw1#1$ou1#1#0(2(2(2\
(2$sb1#1$df1#1#0(2(2(2/nnhXyoWbXu10$l1/uwsrsbY10$l1/ZbnsWhyc10$U/XhitvL0$U/nkcXpWcbbuU0$U/hrzpxya\
njaWorlxjldfkD0$U/gzngZWYyfne10$U/hgXnwxrwstqP0$5$0$7$4$6(4/npjqrhuvtsfgfwctn_jbrzkYjsY10$5$0$7$4\
$6(4/u_xbddxmH6$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$s3#4(1/$X3$kM\
#5#4#3#2#1#0(6$mH#5#4#3#2#1#0(6(2/gm_tjXckbYjnrG6$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(\
2/$_9/$ZP#3#2#1#0(4/$s3#4(1/$X3$kM#5#4#3#2#1#0(6$mH#5#4#3#2#1#0(6(2/yyyWpcX_rr36$~2/$~3#0(1/$uD#1\
$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$s3#4(1/$X3$kM#5#4#3#2#1#0(6$mH#5#4#3#2#1#0(6(\
2/WiXwhgnfm_46$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$s3#4(1/$X3$kM#\
5#4#3#2#1#0(6$mH#5#4#3#2#1#0(6(2/wY~bglhnc_30$5$0$7$4$6(4/adiz_wsdiZrmaZefscZhaufZ60$5$0$7$4$6(4/\
WdheZmX~_nho~mwmdv30$5$0$7$4$6(4/uktZyfdvxd~oyorvbiqXhuirosXtwefusk~s~xW~xa~tYwgvjoYrqeZol~nkvvxn\
wwnwgYydnkwgljC0$5$0$7$4$6(4/qemvklfpad_tptYdwZcZbjgosjxXbfxnXut~wdT0$5$0$7$4$6(4/piXrYlleutouy~j\
60$5$0$7$4$6(4/olxqx~_kxlXcj~vcjq~mrZihqc_btWkiwocbnytczuyfC0$5$0$7$4$6(4/ynvwxzsdajjgyyZdv~u~tep\
zvbytusabm~_cqkipepnjjx~dbdYqnqzzjdcYX_sbkxezwYYhcssaiXlhawmpwbmehrfuzXwvXYfihzvszncltqqfvyzjuasY\
qimdhiecYmpqwO0$5$0$7$4$6(4/qpnwqrqrrX_XxjgWdXhlZkeZt20$5$0$7$4$6(4/bvzzYtepafrgzrg10$5$0$7$4$6(4\
/upnlZnpxlkWufynWmuvWrthmydgWkkjfljczufev_Zvw20$5$0$7$4$6(4/hlhjhut40$5$0$7$4$6(4/hn~buWlZpl~XXak\
ghhqf40$5$0$7$4$6(4/hlxbXdhJ0$5$0$7$4$6(4/niirrrkpz~lx70$5$0$7$4$6(4/agsh_atk_ty50$5$0$7$4$6(4/ms\
Wk_hrjq30$5$0$7$4$6(4/oWqWaazyrw_uarnobgmf90$5$0$7$4$6(4/genmneqWiplXuzr10$5$0$7$4$6(4/enljiqaznW\
rpkamejjg_bib10$5$0$7$4$6(4/WessxjecY~hiixmdxZgqoqdyB0$5$0$7$4$6(4/fnhvbqmgscbp_tlcearjJ0$5$0$7$4\
$6(4/axqradfwlok~iizpkk_lrdscygT0$5$0$7$4$6(4/ynjqrZunfbznmvWehlWakbiegpwoe~m30$5$0$7$4$6(4/njxqu\
jXjocZyrwvwqhXfs40$5$0$7$4$6(4/Xpjtub_ybhZWw_mub62$~2/$~3#0(1/$X3#1$c3#1#0(2(2/YwajrXawml~80$5$0$\
7$4$6(4/XcWlyjXsYrvkXXZU0$5$0$7$4$6(4/XpsiWtiZveefze10$5$0$7$4$6(4/c~tqruXnv10$5$0$7$4$6(4/gnrYrZ\
xd~Yhq70$5$0$7$4$6(4/enZouo_uF0$5$0$7$4$6(4/~qgXZq_pjhnvpxvlWK2$j1/$i8#0(1/$u6#1#0(2/eyxcsfvfxQ2$\
j1/$i8#0(1/$u6#1#0(2/ph~vyr72$j1/$i8#0(1/$u6#1#0(2/Zc~Zfojefbnb_rxhkddtkxo32$j1/$i8#0(1/$u6#1#0(2\
/hqot_jlwXtZeenqxd~lYtbzetixqnXYcp12$j1/$i8#0(1/$u6#1#0(2/sgg~bqXw22$j1/$i8#0(1/$u6#1#0(2/oppWuYf\
_cXsm30$5$0$7$4$6(4/nwccptZ_ukcV0$5$0$7$4$6(4/hdfWwbzdd10$5$0$7$4$6(4/mlZ_YbykpqiealO0$5$0$7$4$6(\
4/eWjuux_mufXyk_ah~eZezWni~ystZ20$5$0$7$4$6(4/qpndvb20$5$0$7$4$6(4/prmqjcowg_davjw70$5$0$7$4$6(4/\
vokchZqgzsYW20$5$0$7$4$6(4/~wmamvygpxrylcyaxeWtWckyWqujW~fy90$5$0$7$4$6(4/hnZcojYtxfXqWmZ_htnW_uX\
eujottsokagwV0$5$0$7$4$6(4/gllvjfmikYaitzepase40$5$0$7$4$6(4/ezXlvsWpvvcWlq30$5$0$7$4$6(4/foY~ykr\
~lh_ytcqexzo10$5$0$7$4$6(4/hl~n_toaugXvnvX90$5$0$7$4$6(4/bjvv~eg_gYdd~dxusvXifnwxcgYdbXZuZ~qB0$5$\
0$7$4$6(4/iZawhcwwhvpYknE0$5$0$7$4$6(4/pjrheplznw10$5$0$7$4$6(4/jntrigdmqiur~wr50$5$0$7$4$6(4/Xji\
vmjrgksvhalfe_d_ldakqaojpvguoWXu90$5$0$7$4$6(4/iXWyglvidm10$5$0$7$4$6(4/jjpvYah10$5$0$7$4$6(4/zil\
b~njZcr40$5$0$7$4$6(4/owbbmwWdXWvpB0$5$0$7$4$6(4/m_ioYliwrI2$~2/$hd5#0(1/$X3#1$c3#1$g8#1#0(2(2(2/\
nphzjhlbZaYjcvmpb_20$g2$3$q3$p3(3/nwcwmnrjbzpwjlYplqnbxxioYxxpihZqqhl_q_pXdv20$g2$3$q3$p3(3/yoj_a\
nroZXzsnpdY20$g2$3$q3$p3(3/npZqevK2$~2/$~3#0(1/$X3$c2#1#0(2$_7#1#0(2(2/nYzsnWYiawsd10$5$0$7$4$6(4\
/daetl~H0$5$0$7$4$6(4/~enWi~rz_pl10$5$0$7$4$6(4/cloyhb~sdXuZp20$5$0$7$4$6(4/pnvlqucttazH0$5$0$7$4\
$6(4/Yuapmnhguqt90$5$0$7$4$6(4/qjvghYXfnj_tw22$~2/$~3#0(1/$X3$c2#1#0(2$_7#1#0(2(2/vo~pZZgkt12$~2/\
$~3#0(1/$X3$c2#1#0(2$_7#1#0(2(2/mnpxwtkm20$5$0$7$4$6(4/gzrgmWyrtfsei60$5$0$7$4$6(4/hnpXcvuuncYhpk\
zjXH0$5$0$7$4$6(4/efvaprlkeoXmsvjtv_phcbvzeajs~otzxcocr30$5$0$7$4$6(4/fZlszho~Ybbga10$5$0$7$4$6(4\
/fZlxyeXrf20$5$0$7$4$6(4/gZZ~ZeXrf20$5$0$7$4$6(4/ffrgYltimero~oai10$5$0$7$4$6(4/grzkpfvhsYj~~jH0$\
5$0$7$4$6(4/fcksjnaZsuWjkiiibrdYrYkr40$5$0$7$4$6(4/jggbovyibncejpbjpzzdl~Wdutjz80$5$0$7$4$6(4/diW\
a~pdXZqgfkhuyfxwdWwYvghchE0$5$0$7$4$6(4/hrXmvYvmtlqYZzaw_una50$5$0$7$4$6(4/nytfti_Yalvrdc_tsqYfnu\
ep~XYe10$5$0$7$4$6(4/lpbfehwiaasptlXaax_ZuYfimeqqqivaenlpcfvyYtgbtdbchbrYYravltW~Zutxx~zqeuuoXogf\
dyhgYdYWN2$~2/$~3#0(1/$X3$c2#1#0(2$_7#1#0(2(2/tmZrYWnhlYvhlXmujtvnyaYA0$5$0$7$4$6(4/gelhamXafalby\
z60$5$0$7$4$6(4/_gnspWsZzXWciZ_tnpdqwkplz~30$5$0$7$4$6(4/chXbZZXmuYzgegj10$5$0$7$4$6(4/zuoWoYklse\
cpzmzudlywqqYqZqW80$5$0$7$4$6(4/njbijYfv~cXgWv70$5$0$7$4$6(4/ondtwjgWwqtp20$5$0$7$4$6(4/jyttY~bs1\
0$5$0$7$4$6(4/ypzjo~Zkifugh_nnoozgspZp_WgkxXoltyugxngcrjZyzWzwtnQ0$5$0$7$4$6(4/nbvazeC0$5$0$7$4$6\
(4/lrfqd_zaWcee_es20$5$0$7$4$6(4/spbfebvkxXuYtsjgeawtYrYun~~XmZy_Zldq~XnxdXnuomXnvifeWsZwmf~k10$5\
$0$7$4$6(4/zqpXwtYevgzmuy10$5$0$7$4$6(4/brwhZcwywdnixmhampwrqnwpfaqmrXhyngXdxrWcbWv_70$5$0$7$4$6(\
4/qjlyolcYnkcrN2$j1/$i8#0(1/$u6#1#0(2/lflo_pdjiqxc20$l1/tWqdseuulykYarmqbwo70$l1/vitscWgZWcZnqT0$\
l1/vWawYfcoh80$l1/Wcqgqmdqouqiezrbmpai~dmnesbko~tvfrservi80$l1/khzsdXwcWZtj20$l1/nrzufxekztwj20$l\
1/vchehkjxWzysoWnxZmv40$l1/k_zpydZoyeorvgbnei_sYaaehnihio12$q4/$gM#0(1/$jG#1#0(2/kffpcndK2$q4/$gM\
#0(1/$jG#1#0(2/nhtoWnA0$l1/iXytytdavhYnkdZpZfjXemvWaXnvnlsXmns_yrevcd30$5$h1$c5$q5$r5(4/Xqvyzdz_F\
0$5$h1$c5$q5$r5(4/wcrvbfYhnW30$5$h1$c5$q5$r5(4/rqYgsbqlC0$5$h1$c5$q5$r5(4/o_zfmgjfpbac10$5$h1$c5$\
q5$r5(4/wttZ80$5$h1$c5$q5$r5(4/qijqyng30$U/WXobvz_bqesiYhWjvgYYczYqlu~aW_wWepkagix10$U/dsa_pevfo_\
ZoxttU0$U/szcj~gZpmpjt10$U/_ypYeYh~rkaxqvndzXoaooktdw~trbdjnxuYjrwYu20$U/ZvtjijbYwywebZgeeZpccufw\
sWcsmzxifwdE0$l1/ehrf_lfjs30$l1/zqrZYeljgWctuWkqg80$l1/zi_mg_glcng~jlllq70$l1/zsgrgo~negezychbj10\
$l1/Yuhnbdnlypotasfai10$l1/ejsnstxwnYpfpidbj_qxXpC0$l1/ctmqwwaaevnjksz30$l1/rehqYcWirW~vriYkWpzbY\
40$l1/hophgiWdwgowz_jovusodtnvW10$U/cYqWueyk10$U/rkYoXkbngaouhzvzdXusnbejfhncZa10$5$0$7$4$6(4/nn~\
kfzjocofjpzkeqhrbzipZulwXx_q80$5$0$7$4$6(4/dlfYedr_kihmYdvs_x_hckkkZK0$5$0$7$4$6(4/WfnpWYtcm20$5$\
0$7$4$6(4/eodfXncY~xfg~fjhedir~XumthzqsaygotfZrZoimtkXytXp54$q4/$oW1#0(1/$jl1#1(1/$il1#2$sP#2$am1\
#2$Yl1#2#1(2(2(2$jN#2$mf1#2$tg1#2$om1#2#0(2(2(2(2(3/$tq1#3#2#1#0(4/ghgsjWyrtalrrhXqnxdfl24$q4/$oW\
1#0(1/$jl1#1(1/$il1#2$sP#2$am1#2$Yl1#2#1(2(2(2$jN#2$mf1#2$tg1#2$om1#2#0(2(2(2(2(3/$tq1#3#2#1#0(4/\
btg~wd24$q4/$oW1#0(1/$jl1#1(1/$il1#2$sP#2$am1#2$Yl1#2#1(2(2(2$jN#2$mf1#2$tg1#2$om1#2#0(2(2(2(2(3/\
$tq1#3#2#1#0(4/WkjcWpaye~k_YxefuZdpp_jjkmie~c14$q4/$oW1#0(1/$jl1#1(1/$il1#2$sP#2$am1#2$Yl1#2#1(2(\
2(2$jN#2$mf1#2$tg1#2$om1#2#0(2(2(2(2(3/$tq1#3#2#1#0(4/qWZuvwlT4$q4/$oW1#0(1/$jl1#1(1/$il1#2$sP#2$\
am1#2$Yl1#2#1(2(2(2$jN#2$mf1#2$tg1#2$om1#2#0(2(2(2(2(3/$tq1#3#2#1#0(4/jcbc_Yxdyqih54$WF/$vg1#0(1/\
$rp1#1(1/$op1#2$tk1#2$co1#2$cn1#2#1(2(2(2$qq1#2$qp1#2$Wp1#2$~q1#2#0(2(2(2(2(3/$uq1#3#2#1#0(4/ysrq\
hhZWvF0$5$0$7$4$6(4/rmzwxjkctwznK2$pT/$od2#0(1/$_s1#1$nu1#1#0(2(2/ykporZrstA2$pT/$od2#0(1/$_s1#1$\
nu1#1#0(2(2/qecbiz90$5$0$7$4$6(4/fydXzyXyyhlo50$5$0$7$4$6(4/yokvgqyjkdeYbbYrWublvgfvqnYlyO0$5$0$7\
$4$6(4/zws~jXg_moXxc32$Zx1/$mf7#0(1/$ir5#1$qf7#1#0(2(2/wo~wX~Zj90$5$0$7$4$6(4/yofbqspqiW50$g2$3$q\
3$p3(3/kyXpapfvtuyk30$g2$3$q3$p3(3/jenzgWWbknzqcfyhyYnw_wvcA0$g2$3$q3$p3(3/lqqYkay80$g2$3$q3$p3(3\
/Z_Xtxhpjjint_uE0$g2$3$q3$p3(3/aofisqXYS0$g2$3$q3$p3(3/dwwWbswjhdvxWyoovzX80$g2$3$q3$p3(3/gygdxmt\
e~zp_aZdci10$g2$3$q3$p3(3/oukZinpbdpWsn50$5$0$7$4$6(4/uesY_WqZeqogyH0$5$0$7$4$6(4/fgxsrsYeZb80$5$\
0$7$4$6(4/yq_bohaXtaipXwyevfssftar34$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3\
#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/fndpnZZste_wzphx74$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(\
2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/epxgybqpwdtmxlD4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$\
n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/YuhZvpdkktoyefxWyvD4$j1/$X9#0(1/$\
XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/y_ylgqlwfrbzlxg\
hs_bgaXprxP4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#\
3#2#1#0(4/nyyf~kWgXrXxt~y_deoWt74$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$\
X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/rwc_bauawyugwk~ljXigYXG4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1\
(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/d~zWWgcvXsjmZhyjgo~tydZg_lk14$j1/$X9#0(1/$XA\
#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/dgrvZYyutmooxlqhs\
anigZYmuh20$l1/jirYxqxuY50$5$0$7$4$6(4/ygdWrxtqfuivbeycwqjbXbtlhgi10$5$0$7$4$6(4/jcg_wk_d40$5$0$7\
$4$6(4/dcrecvXjivod~gf_jg_xfbbh80$l1/Wekefg~pZ60$l1/hsgdgg~pZ60$l1/ywXqhhWdww70$l1/ndXwm30$5$0$7$\
4$6(4/entvqjdlor10$5$0$7$4$6(4/aysmqZkfaq10$5$0$7$4$6(4/_yjtWlqgZbymffyocny30$5$0$7$4$6(4/hnpvgvd\
eal62$ZC/$mK#0(1/$xF#1#0(2/eWYYxyjhZmo52$ZC/$mK#0(1/$xF#1#0(2/hkzkZrcXrap_I0$5$0$7$4$6(4/Zrrpcqup\
zsnkgfxgYB2$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/hopuXifZomnuvvpg~trckotzZpiuXoeeee\
qwqcWoebaj_Y~kten__yzouvrelnfxdxjW42$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/agXrZXYls\
tsZzlgbXtbgxxsYvcF0$U/qmuse_gn_zmtdis53$kG/$tm1/$zt1#0(1/$jr5#2#2|$hj5#2#2#2^#2#1^(3(2/agyXdf22$Z\
x1/$jl5#0(1/$fr5#1$ld5#1$ro4#1$ql5#1#0(2(2(2$ll5#1#0(2(3/WopXaykwA0$U/siifzu~av_boeT4$j1/$X9#0(1/\
$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/ftptXbZA4$j1/$\
X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/vytdWWj\
WdXossa40$U/nkXWmpvpkoqabkx~xcX__YpWdpqwjquc~~rd_L0$U/x_YbnvgheqjYe20$U/kymzbvkjnG0$U/qqwwuwgtG0$\
U/meW_Yfcoh80$5$0$7$4$6(4/ckz_udrg~nocY20$5$0$7$4$6(4/gmuvpY~ovyXptM0$5$0$7$4$6(4/vcafXfnvwngeXvl\
jdifi10$5$0$7$4$6(4/mchjwwzxoyz~Xrdwoqj~W10$5$0$7$4$6(4/kmjZnludbqdsbcnfztieWpauyzZ~kizZvZoqWx_df\
bc20$5$0$7$4$6(4/vY_nizimymsyZ_WWgfejio50$5$0$7$4$6(4/y_zuxguG0$5$0$7$4$6(4/XfyelqlkkXkP0$5$0$7$4\
$6(4/bZd~qzz_kXuol~__F0$5$0$7$4$6(4/ZZt~ZzxpWnrybdpo~gvwWlE0$5$0$7$4$6(4/_oeew~byotZXyo40$5$0$7$4\
$6(4/_kl~Y~uvtfiYg~ogxeciphtwpN0$5$0$7$4$6(4/XnZpcoZjuZkzahgytwwYlD0$5$0$7$4$6(4/fltXcvruWijrnshx\
_70$5$0$7$4$6(4/cztc_kmusxfmpzhuvX_lwmiqI0$5$0$7$4$6(4/cyilazen20$5$0$7$4$6(4/cxqgYg10$5$0$7$4$6(\
4/hllxkXxg_v_zkZ40$5$0$7$4$6(4/endZhmzmozux_10$5$0$7$4$6(4/wcskmpZowdqtoxg80$U/hsrkzor90$5$0$7$4$\
6(4/veXgkvZiYnqbsX~y~nfo20$5$0$7$4$6(4/iemuxz~g~j30$5$0$7$4$6(4/WcWriZkut_uikpgijordremy20$5$0$7$\
4$6(4/_X~_Weyae_Xmu90$5$0$7$4$6(4/z~scztkblWYWilhrnWYeorhrWD0$5$0$7$4$6(4/_X~smufatmu90$5$0$7$4$6\
(4/z~sczXukcssasYvgmakbe30$5$0$7$4$6(4/dboyWozcsdgX13$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(\
2(2(2/$g2#2#1#0(3/da~znzzigpcerY93$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/X\
YafgWenfphssho~xuy33$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/lbx~_nj23$~2/$~\
3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/YwgbksYYnxkxcuWl43$~2/$~3#0(1/$uD#1$lA#1$\
u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/cgcezinWdQ0$5$0$7$4$6(4/sYqaflwytdmzpb70$5$0$7$4$6(4/fnZom\
maftmiWxdwtev~ibXsw50$5$0$7$4$6(4/ZdvdufcWb_akkE0$5$0$7$4$6(4/nesZmdtdglokatdumobK0$5$0$7$4$6(4/k\
pZyxuxvWpfpakjrxbsdrWxsWrE0$5$0$7$4$6(4/~YtzfacYpXlZdmsfl60$5$0$7$4$6(4/dblegnqlb~lyxzqzojiWdxpE0\
$5$0$7$4$6(4/Xh~rjysgfmooiWrsl57$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$0/$mX1#4#3#2#1#0(5/$lh1$~4#5#4#3\
#2(4(1/$X3$Ze3$~H#6#5#4#3#2#1(6$eb2$~H#6#5#4#3#2#1(6$xc1#6#5#4#3#2#1(6(2$gZ2#6#5#4#3#2#1#0(7$~H#6\
#5#4#3#2#1(6$iZ2#7#6$fZ2#7#6#5#4#3#2$tW1$~4#7#6#5#4(4#1(2#0(8$nz1$B$1$1$C#0(1^$~4#7#6#5#4(4(3$tW1\
$~4#7#6#5#4(4#1(2$Yq1$B$1$1$C#0(1^$~4#7#6#5#4(4(3$bP#7#6#5#4#3#2#0(7$mH$n2#7#6#5#4#3#2(6$zR#7#6#5\
#4#3#2(6$yR#7#6#5#4#3#2(6$~4#7#6#5#4(4$hR#7#6#5#4#3#2$nB$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0\
(3(7$a9$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(6(3$a2$~4#7#6#5#4(4(1$wf1$B$1$1$C#0(1^$~4#7#6#\
5#4(4(3$bP#7#6#5#4#3#2#0(7$mH$n2#7#6#5#4#3#2(6$zR#7#6#5#4#3#2(6$yR#7#6#5#4#3#2(6$~4#7#6#5#4(4$hR#\
7#6#5#4#3#2$nB$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(7$a9$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2\
(6(1#0(3(6(3(5(4^(4$be3$~H#6#5#4#3#2#1(6$eb2$~H#6#5#4#3#2#1(6$xc1#6#5#4#3#2#1(6(2$gZ2#6#5#4#3#2#1\
#0(7$~H#6#5#4#3#2#1(6$iZ2#7#6$fZ2#7#6#5#4#3#2$tW1$~4#7#6#5#4(4#1(2#0(8$nz1$B$1$1$C#0(1^$~4#7#6#5#\
4(4(3$tW1$~4#7#6#5#4(4#1(2$Yq1$B$1$1$C#0(1^$~4#7#6#5#4(4(3$bP#7#6#5#4#3#2#0(7$mH$n2#7#6#5#4#3#2(6\
$zR#7#6#5#4#3#2(6$yR#7#6#5#4#3#2(6$~4#7#6#5#4(4$hR#7#6#5#4#3#2$nB$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#\
3#2(6(1#0(3(7$a9$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(6(3$a2$~4#7#6#5#4(4(1$wf1$B$1$1$C#0(1\
^$~4#7#6#5#4(4(3$bP#7#6#5#4#3#2#0(7$mH$n2#7#6#5#4#3#2(6$zR#7#6#5#4#3#2(6$yR#7#6#5#4#3#2(6$~4#7#6#\
5#4(4$hR#7#6#5#4#3#2$nB$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(7$a9$d4#7#6#5#4#3#2(6$s3$n2#7#\
6#5#4#3#2(6(1#0(3(6(3(5(4^(4(2/jofbgxsxgA7$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$0/$mX1#4#3#2#1#0(5/$lh\
1$~4#5#4#3#2(4(1/$X3$Ze3$~H#6#5#4#3#2#1(6$eb2$~H#6#5#4#3#2#1(6$xc1#6#5#4#3#2#1(6(2$gZ2#6#5#4#3#2#\
1#0(7$~H#6#5#4#3#2#1(6$iZ2#7#6$fZ2#7#6#5#4#3#2$tW1$~4#7#6#5#4(4#1(2#0(8$nz1$B$1$1$C#0(1^$~4#7#6#5\
#4(4(3$tW1$~4#7#6#5#4(4#1(2$Yq1$B$1$1$C#0(1^$~4#7#6#5#4(4(3$bP#7#6#5#4#3#2#0(7$mH$n2#7#6#5#4#3#2(\
6$zR#7#6#5#4#3#2(6$yR#7#6#5#4#3#2(6$~4#7#6#5#4(4$hR#7#6#5#4#3#2$nB$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4\
#3#2(6(1#0(3(7$a9$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(6(3$a2$~4#7#6#5#4(4(1$wf1$B$1$1$C#0(\
1^$~4#7#6#5#4(4(3$bP#7#6#5#4#3#2#0(7$mH$n2#7#6#5#4#3#2(6$zR#7#6#5#4#3#2(6$yR#7#6#5#4#3#2(6$~4#7#6\
#5#4(4$hR#7#6#5#4#3#2$nB$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(7$a9$d4#7#6#5#4#3#2(6$s3$n2#7\
#6#5#4#3#2(6(1#0(3(6(3(5(4^(4$be3$~H#6#5#4#3#2#1(6$eb2$~H#6#5#4#3#2#1(6$xc1#6#5#4#3#2#1(6(2$gZ2#6\
#5#4#3#2#1#0(7$~H#6#5#4#3#2#1(6$iZ2#7#6$fZ2#7#6#5#4#3#2$tW1$~4#7#6#5#4(4#1(2#0(8$nz1$B$1$1$C#0(1^\
$~4#7#6#5#4(4(3$tW1$~4#7#6#5#4(4#1(2$Yq1$B$1$1$C#0(1^$~4#7#6#5#4(4(3$bP#7#6#5#4#3#2#0(7$mH$n2#7#6\
#5#4#3#2(6$zR#7#6#5#4#3#2(6$yR#7#6#5#4#3#2(6$~4#7#6#5#4(4$hR#7#6#5#4#3#2$nB$d4#7#6#5#4#3#2(6$s3$n\
2#7#6#5#4#3#2(6(1#0(3(7$a9$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(6(3$a2$~4#7#6#5#4(4(1$wf1$B\
$1$1$C#0(1^$~4#7#6#5#4(4(3$bP#7#6#5#4#3#2#0(7$mH$n2#7#6#5#4#3#2(6$zR#7#6#5#4#3#2(6$yR#7#6#5#4#3#2\
(6$~4#7#6#5#4(4$hR#7#6#5#4#3#2$nB$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(7$a9$d4#7#6#5#4#3#2(\
6$s3$n2#7#6#5#4#3#2(6(1#0(3(6(3(5(4^(4(2/XqfctdvyxawpaYdf_~X17$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$0/\
$mX1#4#3#2#1#0(5/$lh1$~4#5#4#3#2(4(1/$X3$Ze3$~H#6#5#4#3#2#1(6$eb2$~H#6#5#4#3#2#1(6$xc1#6#5#4#3#2#\
1(6(2$gZ2#6#5#4#3#2#1#0(7$~H#6#5#4#3#2#1(6$iZ2#7#6$fZ2#7#6#5#4#3#2$tW1$~4#7#6#5#4(4#1(2#0(8$nz1$B\
$1$1$C#0(1^$~4#7#6#5#4(4(3$tW1$~4#7#6#5#4(4#1(2$Yq1$B$1$1$C#0(1^$~4#7#6#5#4(4(3$bP#7#6#5#4#3#2#0(\
7$mH$n2#7#6#5#4#3#2(6$zR#7#6#5#4#3#2(6$yR#7#6#5#4#3#2(6$~4#7#6#5#4(4$hR#7#6#5#4#3#2$nB$d4#7#6#5#4\
#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(7$a9$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(6(3$a2$~4#7#6#5#\
4(4(1$wf1$B$1$1$C#0(1^$~4#7#6#5#4(4(3$bP#7#6#5#4#3#2#0(7$mH$n2#7#6#5#4#3#2(6$zR#7#6#5#4#3#2(6$yR#\
7#6#5#4#3#2(6$~4#7#6#5#4(4$hR#7#6#5#4#3#2$nB$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(7$a9$d4#7\
#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(6(3(5(4^(4$be3$~H#6#5#4#3#2#1(6$eb2$~H#6#5#4#3#2#1(6$xc1#6\
#5#4#3#2#1(6(2$gZ2#6#5#4#3#2#1#0(7$~H#6#5#4#3#2#1(6$iZ2#7#6$fZ2#7#6#5#4#3#2$tW1$~4#7#6#5#4(4#1(2#\
0(8$nz1$B$1$1$C#0(1^$~4#7#6#5#4(4(3$tW1$~4#7#6#5#4(4#1(2$Yq1$B$1$1$C#0(1^$~4#7#6#5#4(4(3$bP#7#6#5\
#4#3#2#0(7$mH$n2#7#6#5#4#3#2(6$zR#7#6#5#4#3#2(6$yR#7#6#5#4#3#2(6$~4#7#6#5#4(4$hR#7#6#5#4#3#2$nB$d\
4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(7$a9$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(6(3$a2$\
~4#7#6#5#4(4(1$wf1$B$1$1$C#0(1^$~4#7#6#5#4(4(3$bP#7#6#5#4#3#2#0(7$mH$n2#7#6#5#4#3#2(6$zR#7#6#5#4#\
3#2(6$yR#7#6#5#4#3#2(6$~4#7#6#5#4(4$hR#7#6#5#4#3#2$nB$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(\
7$a9$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(6(3(5(4^(4(2/ooajnXspflutgkxXK7$~2/$~3#0(1/$bB#1#\
0(2/$fL#2#1(2/$0/$mX1#4#3#2#1#0(5/$lh1$~4#5#4#3#2(4(1/$X3$Ze3$~H#6#5#4#3#2#1(6$eb2$~H#6#5#4#3#2#1\
(6$xc1#6#5#4#3#2#1(6(2$gZ2#6#5#4#3#2#1#0(7$~H#6#5#4#3#2#1(6$iZ2#7#6$fZ2#7#6#5#4#3#2$tW1$~4#7#6#5#\
4(4#1(2#0(8$nz1$B$1$1$C#0(1^$~4#7#6#5#4(4(3$tW1$~4#7#6#5#4(4#1(2$Yq1$B$1$1$C#0(1^$~4#7#6#5#4(4(3$\
bP#7#6#5#4#3#2#0(7$mH$n2#7#6#5#4#3#2(6$zR#7#6#5#4#3#2(6$yR#7#6#5#4#3#2(6$~4#7#6#5#4(4$hR#7#6#5#4#\
3#2$nB$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(7$a9$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3\
(6(3$a2$~4#7#6#5#4(4(1$wf1$B$1$1$C#0(1^$~4#7#6#5#4(4(3$bP#7#6#5#4#3#2#0(7$mH$n2#7#6#5#4#3#2(6$zR#\
7#6#5#4#3#2(6$yR#7#6#5#4#3#2(6$~4#7#6#5#4(4$hR#7#6#5#4#3#2$nB$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(\
6(1#0(3(7$a9$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(6(3(5(4^(4$be3$~H#6#5#4#3#2#1(6$eb2$~H#6#\
5#4#3#2#1(6$xc1#6#5#4#3#2#1(6(2$gZ2#6#5#4#3#2#1#0(7$~H#6#5#4#3#2#1(6$iZ2#7#6$fZ2#7#6#5#4#3#2$tW1$\
~4#7#6#5#4(4#1(2#0(8$nz1$B$1$1$C#0(1^$~4#7#6#5#4(4(3$tW1$~4#7#6#5#4(4#1(2$Yq1$B$1$1$C#0(1^$~4#7#6\
#5#4(4(3$bP#7#6#5#4#3#2#0(7$mH$n2#7#6#5#4#3#2(6$zR#7#6#5#4#3#2(6$yR#7#6#5#4#3#2(6$~4#7#6#5#4(4$hR\
#7#6#5#4#3#2$nB$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(7$a9$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#\
2(6(1#0(3(6(3$a2$~4#7#6#5#4(4(1$wf1$B$1$1$C#0(1^$~4#7#6#5#4(4(3$bP#7#6#5#4#3#2#0(7$mH$n2#7#6#5#4#\
3#2(6$zR#7#6#5#4#3#2(6$yR#7#6#5#4#3#2(6$~4#7#6#5#4(4$hR#7#6#5#4#3#2$nB$d4#7#6#5#4#3#2(6$s3$n2#7#6\
#5#4#3#2(6(1#0(3(7$a9$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(6(3(5(4^(4(2/nYqd_pbdZms20$5$0$7\
$4$6(4/yagmoimxvhacayvkZZ60$5$0$7$4$6(4/dmYkrounexZ~bndhnop~w80$5$0$7$4$6(4/hlZwhslZwfoojcan40$5$\
0$7$4$6(4/btZYquYmtdH0$5$0$7$4$6(4/iuwmwfaseygrzvasrzsXgxgka50$5$0$7$4$6(4/YjpsWklrlcXe20$5$0$7$4\
$6(4/WlougqhbZnZ40$5$0$7$4$6(4/nY_alhYlndkrqp_mezhoahoZvYieclhhisnklfywhwxvohhaiZbvh10$5$0$7$4$6(\
4/tuloYmigthqfuXqkxofqx~jyerwoxpfsuvoroccrbpvh_xrzZrcjpktstgxZXfhixkruvZhqouhxWhxqfnqWnpYZ_xleusc\
e90$5$0$7$4$6(4/opldYad~iYuyvjppj~fhkkY90$U/bcrXcopg80$5$0$7$4$6(4/hcwzygpxutqgrez80$5$0$7$4$6(4/\
hydhwfoqcvr~vljg10$5$0$7$4$6(4/vkubkhzueseoYuWhtrkibtwe_vxkonsqzYWoB0$5$0$7$4$6(4/dchdzZdcWeogo~_\
am10$5$0$7$4$6(4/hndbdhZ~~YWp_60$5$0$7$4$6(4/wyy_zjpkT0$5$0$7$4$6(4/hllj~Zlmpa70$5$0$7$4$6(4/pytx\
akofljgvq10$5$0$7$4$6(4/xgtkuYarM0$5$0$7$4$6(4/epxvY_b10$5$0$7$4$6(4/qavtynmZ_fu80$5$0$7$4$6(4/um\
uyhyamd_bfgx_wXvqancpyYubivrpvyjzfhsj30$5$0$7$4$6(4/xawigpgakafx~XXt_ttovWrszd10$5$0$7$4$6(4/ygyw\
ZyhWsndZhykq40$5$0$7$4$6(4/kumia~kky30$5$0$7$4$6(4/ph~vyr70$5$0$7$4$6(4/gn~bbmevF0$5$0$7$4$6(4/Zd\
_gamceyuj_C0$5$0$7$4$6(4/~mbqczjw40$5$0$7$4$6(4/XXuazyhjpW10$5$0$7$4$6(4/fltnanp~Y10$5$0$7$4$6(4/\
s_d~eecidg__Wulm30$5$0$7$4$6(4/chhyyknZclxk90$5$0$7$4$6(4/pwskbproyYfeXWxXdgseWkif_l_q30$5$0$7$4$\
6(4/ggixfX~v~~nlWbsxoxtotanheogoYd10$5$0$7$4$6(4/zglzXxlvdjg70$5$0$7$4$6(4/aovYxkgYqqzusuZlYugepb\
odX~wE0$5$0$7$4$6(4/agxeZWYZz40$5$0$7$4$6(4/flZ_sZasicjbyen~auflXXWqczg60$5$0$7$4$6(4/Yxllpsixmxg\
10$5$0$7$4$6(4/ZtovtcejqaW10$5$0$7$4$6(4/Wjcdidvr_smXvpmltJ0$5$0$7$4$6(4/cls_lyZqknr10$g2$3$q3$p3\
(3/vcmhnecla_lcsX_nxetwtrj90$5$0$7$4$6(4/YkjfnrsnnpesksudsB0$5$0$7$4$6(4/~esYdsWura70$5$0$7$4$6(4\
/mYvkijYmphypyuYlpYhkbglyypcuyngyhbkbwrwazdXkds_~mO0$5$0$7$4$6(4/Xrw~Yezcvyy~20$5$0$7$4$6(4/__cqt\
oZydzv~guZwdzvh~iu~cenyhYkprlfrT0$5$0$7$4$6(4/scmXfpWYwXmqyA0$5$0$7$4$6(4/cwcqkkxkirzsv~30$5$0$7$\
4$6(4/osmahvzngcpeduYj_zuuu90$5$0$7$4$6(4/f_woxjqyphvtYzoeq~vXosejq_70$5$0$7$4$6(4/WjymyzxZyYinf~\
H0$5$0$7$4$6(4/ahcqgzjcosszleobblh30$5$0$7$4$6(4/Yrbbbs_gynadhc22$j1/$i8#0(1/$u6#1#0(2/fm_Yoht_kz\
t~zrjbnvYloWhX70$5$0$7$4$6(4/d_ypnxZrwb10$5$0$7$4$6(4/qjzedvz10$5$0$7$4$6(4/ZY_pthnlmmfsYfiaYw~im\
P0$5$0$7$4$6(4/nWX_kihB0$5$0$7$4$6(4/WisWbnzkbqcqwdS0$5$0$7$4$6(4/uuhcgwwyYkggWm~ykykcYYyWm50$5$0\
$7$4$6(4/auWlytxditwWWu40$5$0$7$4$6(4/cvZpvxs40$5$0$7$4$6(4/zikpqxq40$5$0$7$4$6(4/msmYepY__xfxWos\
peWa20$5$0$7$4$6(4/_qjogobae_eif_jsvxkz_10$5$0$7$4$6(4/hmjsgc_kohny70$5$0$7$4$6(4/XqquYufhWgU0$5$\
0$7$4$6(4/cYuwbskjagZJ0$5$0$7$4$6(4/rymoepgtjdhqtkylzoyE0$5$0$7$4$6(4/qq~khsZllXlemfadXgrpdjA0$5$\
0$7$4$6(4/XkyuaqsXowlrkki30$5$0$7$4$6(4/jmdhyuXdclpsfp40$5$0$7$4$6(4/Yec_ttbpxg~nxB0$5$0$7$4$6(4/\
yc~ocjmmqti~kweoasceZrk40$5$0$7$4$6(4/jynZZogYkduoq_ugfutygykaqumwR0$5$0$7$4$6(4/rymXkXknXgcZqrex\
sduupy10$5$0$7$4$6(4/YtgWvrXYhbczm20$5$0$7$4$6(4/vawq~zbtf40$5$0$7$4$6(4/lqphtxoWWeovzlfz10$5$0$7\
$4$6(4/WrjyjXjwZmXXwe~lZjyknZ20$5$0$7$4$6(4/aZooYkrocd_gP0$5$0$7$4$6(4/~oyrYtvkgmlN0$5$0$7$4$6(4/\
WvwpZsWmWmuazufB0$5$0$7$4$6(4/X~njqynaimrl20$5$0$7$4$6(4/pwniYZfdZiajqX~10$5$0$7$4$6(4/fnnYfaV0$5\
$0$7$4$6(4/ezvv_egjZt70$5$0$7$4$6(4/hfrtsXc30$5$0$7$4$6(4/zWgoa_gmn~XoZ~mgvqhqwf~ymabekr10$5$0$7$\
4$6(4/czywXfXkiaYd30$5$0$7$4$6(4/atvbWkntpnZ40$5$0$7$4$6(4/eptzhYkrkggXdtkQ0$5$0$7$4$6(4/YriXbrdo\
qqmjp12$~2/$~3#0(1/$X3#1$c3#1#0(2(2/bYkqyzZj90$5$0$7$4$6(4/bhlXWkftqfb60$X3$yO$2$dB(2$XE$2$2$xD$X\
C(4(2/uoqwkoyWwrzgv10$l1/WinordgtG0$l1/tqZgigbtwzgu~jrz40$l1/qwgt~ipmWYjyeafxvXnvhWeqx_o20$U/qswc\
eyexam20$U/WhesmjvXseP0$l1/WbldcxneblfcbWhslYwXf60$l1/_uWzf~~~oven50$l1/bqlmqlcooqgenja_h20$l1/Zv\
fnsWzeyvfhocXhilWbyc~hhgoicl_cwxrwrT0$l1/ccZrwhxnhZmli40$U/gpszqtrXz20$l1/Wjhvuikrtk10$U/puho~~hk\
~K0$U/aZlXmxjyljXXZfppbjYna30$U/ugnXZye~wsygcmjwtlxXjpagsX~ezXdwbwZoklhYpwxlqepgolbnp~vciwYetbZ~e\
ooomWh70$U/voqfqjiXdsmnpyjoxsfgWpXq_fbqoiXmdWZntiA0$5$0$7$4$6(4/fswaxXbnm~yp70$U/tYaWzvkyroZ10$U/\
_kbiciZirwayba~Xqpfpiki40$l1/f_imiuvpl10$U/cwcjfvomn90$l1/yiinWyihzyf50$l1/wqZbgzjWfcdr~vl~Zg~uy2\
0$l1/hclf~uukiurwf~kjswh_ruwvszb80$U/syipqizjwsseqllzcqeqwhhiv50$U/dZlpeqXdtpbczdey_ZxakngriteZ_g\
rwZ~ghWzuohY_ice40$U/ultvedwliltD0$U/bbYfwzax~chpcyH0$U/uoapWfhi~ms20$U/tslrudYE0$l1/wewiz~Wktaup\
lubfkouWdpxquXqgaexaB0$l1/vkd_uWjefclnke70$l1/qfhWqnS0$l1/plpWhtzx80$l1/olXZoadd20$l1/klhYilYluki\
ykojb40$l1/wou_fnvZbfykkm90$5$0$7$4$6(4/tkpxstkldwgsanYT0$5$0$7$4$6(4/azispyzoZmvamhboxqZb~10$5$0\
$7$4$6(4/eoepfnhbcklcb~jph_30$5$0$7$4$6(4/hqegtibjyWtoXT0$5$0$7$4$6(4/ogmhZWigWZgXqk30$5$0$7$4$6(\
4/fm_kvthblfZt~wtaxpmgzzw20$5$0$7$4$6(4/Ybrpthyefc_xmxsc_rI0$5$0$7$4$6(4/lgscidlmhdefkWkgXo_rquja\
~B0$U/gnZYoftsyy~ycXveZbpYccjs~jqwexW_YpY60$U/j_Ycm_dYtiZsjecdjdB0$5$0$7$4$6(4/yokqZqmWlupYqsp20$\
5$0$7$4$6(4/h_YafxcydYY30$5$0$7$4$6(4/eYa_uiljXbWpeYirhs70$X3$~V$h1$c5$q5$r5$h1$a3$h1$fG(2$Y6$h1$\
nP$eP(3$mP$h1$a3$h1$fG(2$q5$r5(4(8$c3$~V$h1$c5$q5$r5$h1$a3$h1$fG(2$Y6$h1$nP$eP(3$mP$h1$a3$h1$fG(2\
$q5$r5(4(8$ym1$h1$c5$q5$r5$h1$c5$Y6$h1$nP$eP(3$mP$h1$a3$h1$fG(2$q5$r5(4(8(2(2/ywca_vstwtcsx20$5$0\
$7$4$6(4/gabhZxZ__10$5$0$7$4$6(4/Wvl_kmmax50$5$0$7$4$6(4/iXWzfmM0$5$0$7$4$6(4/WXwpjsqcskgtd~10$5$\
0$7$4$6(4/Xjxuonwivvwmmvgd80$5$0$7$4$6(4/iXyjlcsfq50$5$0$7$4$6(4/iXygnjXwtXsumyu_snfrasi10$5$0$7$\
4$6(4/iXuktnuctXkuslXf40$g2$3$q3$p3(3/jWfuZtayfkwaqwrfthXyntornZibmdjrtwy50$5$0$7$4$6(4/hgxejasfq\
ahZgJ0$U/wcbtWmonYzlkd~y93$YA/$xX1#0(1/$W~7#1$dE#1$_m1#1#0(2(2(2/$aS$kw4#2$tpA#2#2$_m5#2$qW3#2#1(\
2(2$bU#2$xm5#2$qW3#2#1(2(2(2$Xp5#2$dE#2$_m1#2#1(2(2(2(5$aqA#2#2$qW3#2#1(2$xm5#2$qW3#2#1(2(2$Xp5#2\
$dE#2$_m1#2#1(2(2(2(5#0(4$i~7#2#1#0(3(2/Y_dqneXvds10$5$0$7$4$6(4/lurpfiXywtlc60$5$0$7$4$6(4/o_ong\
lsr70$5$0$7$4$6(4/cktrigwjpclS0$l1/opXk~wXtYaZcmwuyzymXpX90$l1/olXlbWWcrpyivtlnyemseWsWmE0$l1/lpx\
YlYf_Xch10$U/f~krwcvwkrkqnxdYvnqWta~pzH0$U/lWtkkd~~zwqxxoawwjup10$U/Xidfo_sd~ikpZef90$U/kkzdmolnY\
nl_sfYvn50$U/fyXkreZxz~flZrmeXjzbub~Wms~lwl_nwrxupbanw10$U/hndw~pyzXzez~nXqmaeaZjvi~aomfh__xslxWs\
aujZjYXrqleYlmsuYidkR0$U/aeqiongtumdnge~sqpup10$U/vuqqishwszzmcseuqpup10$5$0$7$4$6(4/jazyiwlsurc_\
dovlcgaZ~nnwkZygsmXhW70$5$0$7$4$6(4/wkuextsuYaneeehulyzxZo_nYljshjcqaoa40$5$0$7$4$6(4/cxyogmnpbyW\
Zd10$5$0$7$4$6(4/wseoWftcwZmnygrjgneffqlmcjaaj_ZnnZZrlq10$U/pmerYqpfG0$U/fcwxbnnzn10$U/oqwdhp42$q\
4/$gM#0(1/$jG#1#0(2/citjdlmrzkspedzgycws_imm_s~rpvjjYp_wykI2$q4/$gM#0(1/$jG#1#0(2/o_YXedmXtYkiewy\
Xnocha_vkcd_f~22$q4/$gM#0(1/$jG#1#0(2/sWafvtiuwWoyjeiufvzsvd52$q4/$gM#0(1/$jG#1#0(2/oiiwf_tnszfiz\
xhuqteqjeiZnp12$1/$tJ$C#0(1(1/$X3$cH#1(1$c3$cH#1(1$ow1#1#0(2(2(2/a_yXevF2$1/$tJ$C#0(1(1/$X3$cH#1(\
1$c3$cH#1(1$ow1#1#0(2(2(2/bcwwnakhy22$1/$tJ$C#0(1(1/$X3$cH#1(1$c3$cH#1(1$ow1#1#0(2(2(2/WYkkouoZfx\
rcc_dhZoT2$1/$tJ$C#0(1(1/$X3$cH#1(1$c3$cH#1(1$ow1#1#0(2(2(2/wwWwatjwA0$l1/qckzs~llciD0$U/Wvgxzh_u\
sl_vbibunmzdqwgpZtzldpdkbXjaXghWrYjaZfthd~YZfefzpvbzk_Wj80$U/zgsttdhyveqgdtxoawal~uyZuvgphZbtqagY\
yrggghxexjhavWZrvjzqxdWummpYtmfljctsZcYhyyN0$l1/sqfwmoWokrgmnz30$l1/nmnxwwiccY~sqcibrvc_opX40$l1/\
tofdmyfiatH1$1/$X3$cH#0(1$lR#0(1(2/Ys~Z80$l1/mc_qyi30$U/hz_g_mWsZYsd~ihb_wdnpydxhlYp~wJ0$l1/dpicl\
teW_m80$l1/fhtvrcztdsK0$U/Xtzsj~ZtvjuhYkg_bydzjtfrW_mwhfpa_q20$l1/_cY~vweZWgvxggbaknzoZ_deD0$l1/X\
_bWgodq~Welj~g_dZpa_nXusJ0$U/iXelomdoxomjbhegbyYdepwlrwidtpc_oK0$U/aoZbYahYdWqYYyshzopsZXwk10$5$0\
$7$4$6(4/qnZdrZqY90$U/aqofhvzryXyo20$U/fprZufganirvbojfZieXhocC0$U/Y~tkYybdrdz_40$5$0$7$4$6(4/ofn\
jdXojcqF0$5$0$7$4$6(4/XlcvakmqjsiWWYrkjrzP0$5$0$7$4$6(4/paqola~fXwpkfdd_ifbxuyjlX30$5$0$7$4$6(4/k\
gxiYuyvq~mZgXoWailXtX~g_vdornjvusysmzgsitY10$5$0$7$4$6(4/agnquwdjxdqxgB0$5$0$7$4$6(4/ou~b~eWaacei\
gmnivc_aec40$5$0$7$4$6(4/ynvgkznwokcXqlheltZpufyzylxggoanostcZXhlanhythvfintWnltvtrhwWmshekhmZaq~\
ecb30$5$0$7$4$6(4/WpsrrlbW_kznhmlyz20$5$0$7$4$6(4/qY_fngeZgvprbtH0$5$0$7$4$6(4/zoYpnWXs~WshlnoatX\
oc90$5$0$7$4$6(4/rmuZputzhbhxdYp~zii10$5$0$7$4$6(4/upptweccvxWjgmuWjaycflieyeXZg10$5$0$7$4$6(4/_k\
xtgvfrybxbW10$5$0$7$4$6(4/~calXrfrybxbW10$5$0$7$4$6(4/dhxcdtlvvv_buWrejfF0$5$0$7$4$6(4/ct~aXdgyrt\
zhmXgnwoU0$5$0$7$4$6(4/plduwvpZbtfwuiztrqE0$5$0$7$4$6(4/XuguolllrklY10$5$0$7$4$6(4/xmdnrWWlfkXpky\
P0$5$0$7$4$6(4/btvzvnqrtkS0$5$0$7$4$6(4/Wl_jcWl10$5$0$7$4$6(4/_evaoqqnZzXyzfibvXtphhs30$5$0$7$4$6\
(4/d~mdsalzrwoeeqw40$5$0$7$4$6(4/zwcvv~p~cfzymanXeeorhZx~fmhZnyq50$5$0$7$4$6(4/Zne~tfezYosbvjZw~9\
0$5$0$7$4$6(4/~ssrftb~kyYliw~wA0$U/omihwmfhgajf60$U/xcvowvYgiWZtgeswnWXiffiamiume30$5$0$7$4$6(4/s\
WklgoZjxq80$5$0$7$4$6(4/en~ziolnz~l_pT0$5$0$7$4$6(4/bfnpxWevscrwvyp90$5$0$7$4$6(4/~eohuXiYnwf81$_\
9/$X3$_t3$tB$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1\
(2$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$\
e9$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$\
h2$B$1$1$C#0(1^#1(3$L#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$\
1$C#0(1^#1(3$L#1(1(2(2(2(3$cI#1(1#0(5^(2$~t3$tB$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L\
#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1\
(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1\
(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C#0(1^#1(3$L#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$\
h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2(3$cI#1(1#0(5^(2$qU$tB$h2$B$1$1$C#0(1^\
#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B$1$1$C#0(1^#1(3$L#\
1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B$1$1$C#0(1^#1(3$L#\
1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C#0(1^#1(3$L#1(1(2$\
oO$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2(3$c\
I#1(1#0(5^(2$nJ$tB$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3\
$L#1(1(2$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(\
2(2(2$e9$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(\
2(2(2$h2$B$1$1$C#0(1^#1(3$L#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$e\
A$B$1$1$C#0(1^#1(3$L#1(1(2(2(2(3$cI#1(1#0(5^(2$gd1$h2$B$1$1$C#0(1^#0(3$L#0(1(2$g8$h2$B$1$1$C#0(1^\
#0(3$L#0(1(2$eA$B$1$1$C#0(1^#0(3$L#0(1(2(2$cI#0(1(3(2(2(2$Yu3$tB$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B\
$1$1$C#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1\
$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1\
$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C#0(1^#1(3$L#1(1(2$oO$h2$B$1$1$C#0(1\
^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2(3$cI#1(1#0(5^(2$nJ$t\
B$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B$\
1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B$\
1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C#\
0(1^#1(3$L#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(\
3$L#1(1(2(2(2(3$cI#1(1#0(5^(2$gd1$h2$B$1$1$C#0(1^#0(3$L#0(1(2$g8$h2$B$1$1$C#0(1^#0(3$L#0(1(2$eA$B\
$1$1$C#0(1^#0(3$L#0(1(2(2$cI#0(1(3(2(2$~i1$tB$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0\
(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2\
$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2\
$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C#0(1^#1(3$L#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2\
$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2(3$cI#1(1#0(5^(2$qU$tB$h2$B$1$1$C#0(1^#0\
(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B$1$1$C#0(1^#1(3$L#1(\
1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B$1$1$C#0(1^#1(3$L#1(\
1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C#0(1^#1(3$L#1(1(2$oO\
$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2(3$cI#\
1(1#0(5^(2$nJ$tB$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L\
#1(1(2$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(\
2(2$e9$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(\
2(2$h2$B$1$1$C#0(1^#1(3$L#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$\
B$1$1$C#0(1^#1(3$L#1(1(2(2(2(3$cI#1(1#0(5^(2$gd1$h2$B$1$1$C#0(1^#0(3$L#0(1(2$g8$h2$B$1$1$C#0(1^#0\
(3$L#0(1(2$eA$B$1$1$C#0(1^#0(3$L#0(1(2(2$cI#0(1(3(2(2$jT$tB$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$\
C#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(\
1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(\
1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C#0(1^#1(3$L#1(1(2$oO$h2$B$1$1$C#0(1^#1(3\
$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2(3$cI#1(1#0(5^(2$mO$tB$h2$\
B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B$1$1$C\
#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B$1$1$C\
#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C#0(1^#\
1(3$L#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1\
(1(2(2(2(3$cI#1(1#0(5^(2(1$Xk1$tB$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$t5$h2$B\
$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#\
0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#\
0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C#0(1^#1(3$L#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1\
^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2(3$cI#1(1#0(5^(2(1$X1$tB$h2$B$1$1$C#0(1^#0(3$L#0(1(2\
$h2$B$1$1$C#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$\
B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$\
B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C#0(1^#1(3$L#1(1(2$oO$h2$B$1$1$\
C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2(3$cI#1(1#0(5^(2\
$cL$tB$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$\
h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$\
h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1\
$1$C#0(1^#1(3$L#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(\
1^#1(3$L#1(1(2(2(2(3$cI#1(1#0(5^(2$lA$tB$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$\
t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B\
$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B\
$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C#0(1^#1(3$L#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$\
1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2(3$cI#1(1#0(5^(2$u9$tB$h2$B$1$1$C#0(1^#0(3$L#\
0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g\
8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g\
8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C#0(1^#1(3$L#1(1(2$oO$h2$B\
$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2(3$cI#1(1#0\
(5^(2$nJ$tB$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(\
2$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e\
9$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h\
2$B$1$1$C#0(1^#1(3$L#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1\
$C#0(1^#1(3$L#1(1(2(2(2(3$cI#1(1#0(5^(2$gd1$h2$B$1$1$C#0(1^#0(3$L#0(1(2$g8$h2$B$1$1$C#0(1^#0(3$L#\
0(1(2$eA$B$1$1$C#0(1^#0(3$L#0(1(2(2$cI#0(1(3(2(2(2(2$B$1$1$C#0(1^#0(3(3(4(3(4$gn1$tB$h2$B$1$1$C#0\
(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B$1$1$C#0(1^#1(3\
$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B$1$1$C#0(1^#1(3\
$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C#0(1^#1(3$L#1(1\
(2$oO$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2(\
3$cI#1(1#0(5^(2$gd1$h2$B$1$1$C#0(1^#0(3$L#0(1(2$g8$h2$B$1$1$C#0(1^#0(3$L#0(1(2$eA$B$1$1$C#0(1^#0(\
3$L#0(1(2(2$cI#0(1(3$~i1$tB$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C\
#0(1^#1(3$L#1(1(2$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1\
(3$L#1(1(2(2(2$e9$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1\
(3$L#1(1(2(2(2$h2$B$1$1$C#0(1^#1(3$L#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$\
L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2(3$cI#1(1#0(5^(2$qU$tB$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$\
1$C#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#\
0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#\
0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C#0(1^#1(3$L#1(1(2$oO$h2$B$1$1$C#0(1^#1\
(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2(3$cI#1(1#0(5^(2$nJ$tB$h\
2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B$1$1\
$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B$1$1\
$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C#0(1\
^#1(3$L#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L\
#1(1(2(2(2(3$cI#1(1#0(5^(2$gd1$h2$B$1$1$C#0(1^#0(3$L#0(1(2$g8$h2$B$1$1$C#0(1^#0(3$L#0(1(2$eA$B$1$\
1$C#0(1^#0(3$L#0(1(2(2$cI#0(1(3(2(2$jT$tB$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2\
$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$\
B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$\
B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C#0(1^#1(3$L#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1\
$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2(3$cI#1(1#0(5^(2$mO$tB$h2$B$1$1$C#0(1^#0(3$L\
#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$\
g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$\
g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C#0(1^#1(3$L#1(1(2$oO$h2$\
B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2(3$cI#1(1#\
0(5^(2(1$Xk1$tB$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#\
1(1(2$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2\
(2$e9$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2\
(2$h2$B$1$1$C#0(1^#1(3$L#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B\
$1$1$C#0(1^#1(3$L#1(1(2(2(2(3$cI#1(1#0(5^(2(1$X1$tB$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0\
(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L\
#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L\
#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C#0(1^#1(3$L#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$L#1(1(2\
$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2(3$cI#1(1#0(5^(2$cL$tB$h2$B$1$1$C#\
0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B$1$1$C#0(1^#1(\
3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B$1$1$C#0(1^#1(\
3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C#0(1^#1(3$L#1(\
1(2$oO$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2\
(3$cI#1(1#0(5^(2$lA$tB$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^\
#1(3$L#1(1(2$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#\
1(1(2(2(2$e9$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#\
1(1(2(2(2$h2$B$1$1$C#0(1^#1(3$L#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1\
(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2(3$cI#1(1#0(5^(2$u9$tB$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0\
(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#\
1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#\
1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C#0(1^#1(3$L#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$L#\
1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2(3$cI#1(1#0(5^(2$nJ$tB$h2$B$1\
$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B$1$1$C#0(\
1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B$1$1$C#0(\
1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C#0(1^#1(3\
$L#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(\
2(2(2(3$cI#1(1#0(5^(2$gd1$h2$B$1$1$C#0(1^#0(3$L#0(1(2$g8$h2$B$1$1$C#0(1^#0(3$L#0(1(2$eA$B$1$1$C#0\
(1^#0(3$L#0(1(2(2$cI#0(1(3(2(2(2(2$B$1$1$C#0(1^#0(3(3(4(3(3(2/hsgyfx~vYXhnwlWE8$~2/$~3#0(1/$bB#1#\
0(2/$fL#2#1(2/$0/$mX1#4#3#2#1#0(5/$lh1$~4#5#4#3#2(4(1/$~H#6#5#4#3#2#1(6/$X3$Wv2#7#6#5#4#3#2#1#0(8\
$wf1$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3$B$1$1$C#0(1^$~4#7#6#5#4(4(3$tW1$~4#7#6#5#4(4#1(2(6$bP#7#6\
#5#4#3#2#0(7$mH$n2#7#6#5#4#3#2(6$zR#7#6#5#4#3#2(6$yR#7#6#5#4#3#2(6$~4#7#6#5#4(4$hR#7#6#5#4#3#2$nB\
$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(7$a9$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(6(3(2\
/calynyZ__18$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$0/$mX1#4#3#2#1#0(5/$lh1$~4#5#4#3#2(4(1/$~H#6#5#4#3#2\
#1(6/$X3$Wv2#7#6#5#4#3#2#1#0(8$wf1$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3$B$1$1$C#0(1^$~4#7#6#5#4(4(3\
$tW1$~4#7#6#5#4(4#1(2(6$bP#7#6#5#4#3#2#0(7$mH$n2#7#6#5#4#3#2(6$zR#7#6#5#4#3#2(6$yR#7#6#5#4#3#2(6$\
~4#7#6#5#4(4$hR#7#6#5#4#3#2$nB$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(7$a9$d4#7#6#5#4#3#2(6$s\
3$n2#7#6#5#4#3#2(6(1#0(3(6(3(2/imjo~nqlo28$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$0/$mX1#4#3#2#1#0(5/$lh\
1$~4#5#4#3#2(4(1/$~H#6#5#4#3#2#1(6/$X3$Wv2#7#6#5#4#3#2#1#0(8$wf1$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2\
(3$B$1$1$C#0(1^$~4#7#6#5#4(4(3$tW1$~4#7#6#5#4(4#1(2(6$bP#7#6#5#4#3#2#0(7$mH$n2#7#6#5#4#3#2(6$zR#7\
#6#5#4#3#2(6$yR#7#6#5#4#3#2(6$~4#7#6#5#4(4$hR#7#6#5#4#3#2$nB$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6\
(1#0(3(7$a9$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(6(3(2/sidpvc30$5$0$7$4$6(4/eergscdyyzdc68$\
~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$0/$mX1#4#3#2#1#0(5/$lh1$~4#5#4#3#2(4(1/$~H#6#5#4#3#2#1(6/$X3$Wv2#\
7#6#5#4#3#2#1#0(8$wf1$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3$B$1$1$C#0(1^$~4#7#6#5#4(4(3$tW1$~4#7#6#5\
#4(4#1(2(6$bP#7#6#5#4#3#2#0(7$mH$n2#7#6#5#4#3#2(6$zR#7#6#5#4#3#2(6$yR#7#6#5#4#3#2(6$~4#7#6#5#4(4$\
hR#7#6#5#4#3#2$nB$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(7$a9$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#\
3#2(6(1#0(3(6(3(2/agyXdf20$5$0$7$4$6(4/aYvrhZicaunY70$5$0$7$4$6(4/kecfwXkYtt61$_9/$g2$h2$B$1$1$C#\
0(1^#0(3$a2#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^\
#0(3$a2#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1\
^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$\
C#0(1^#0(3$a2#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1\
$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$gF$f1$\
B$1$1$C#0(1^#0(3$a2#0(1(2$iF$B$1$1$C#0(1^#0(3$a2#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$\
1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$\
C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$a2#0(1(2(3/p\
keZtzagkuniXp~fqbtq31$_9/$g2$h2$B$1$1$C#0(1^#0(3$a2#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B\
$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1\
$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C\
#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$\
f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2$g3$\
u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$iF$B$1$1$C#0(1^#0(3$a2#0(1(2(2$\
zC$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z\
3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(\
1(2(5(6$uH$B$1$1$C#0(1^#0(3$a2#0(1(2(3/Wgyosausn21$_9/$g2$h2$B$1$1$C#0(1^#0(3$a2#0(1(2$~E$f1$B$1$\
1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2$wA$f1$B$1$1$\
C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C\
#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$hD$f1$\
B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$\
1$C#0(1^#0(3$a2#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$iF\
$B$1$1$C#0(1^#0(3$a2#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f\
1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3\
$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$a2#0(1(2(3/tebbcrnkjuxfabdA1$_9/$g2$h2$B\
$1$1$C#0(1^#0(3$a2#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1\
$C#0(1^#0(3$a2#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$\
1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4\
$B$1$1$C#0(1^#0(3$a2#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z\
2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5\
$gF$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$iF$B$1$1$C#0(1^#0(3$a2#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a\
3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2\
$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$a2#0(\
1(2(3/lWkjhigXgbXYazte11$_9/$g2$h2$B$1$1$C#0(1^#0(3$a2#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z\
2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$\
B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$\
1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$\
s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2$\
g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$iF$B$1$1$C#0(1^#0(3$a2#0(1(2\
(2$zC$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(\
2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2\
#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$a2#0(1(2(3/xYa~Xene~10$5$0$7$4$6(4/hnbcnysxlb50$5$0$7$4$6(4/nytkXv\
rljxhWWtxoZ~40$5$0$7$4$6(4/c_YnddekfWn_70$5$0$7$4$6(4/kabu_gtyXs~q20$5$0$7$4$6(4/kY~gxmWqYa10$5$0\
$7$4$6(4/chiexwmqbI3$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/qn~xfC3$~2/$~3#0(1/$bB#1#0(2/$g2#2\
#1$nD#2#1#0(3(3/qpdqvtdpdXYiu~WeqWknS0$5$0$7$4$6(4/be~yxb~vqihXkM0$5$0$7$4$6(4/enpfnrcdvqgzjrWXpl\
33$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/mpzb_eybosxG0$5$0$7$4$6(4/rwhZpkvflqZ10$5$0$7$4$6(4/\
avyydzilYXX_Z60$5$0$7$4$6(4/dXrptuwbcksYbnYirfiXjeg10$5$0$7$4$6(4/on~zrdhhjfepsf_lmklcyYjhzg60$5$\
0$7$4$6(4/pnjn_shs~XfwfzpZH0$5$0$7$4$6(4/cx~gahXfocu20$5$0$7$4$6(4/xyo_bZnzuexWWo_Yt40$5$0$7$4$6(\
4/ZnxtWfcxwXtcyhXdB0$5$0$7$4$6(4/XpZfcnaxqXfyscgWauz~b_u20$5$0$7$4$6(4/XxtxXduvvefpobsgpwxduyqxnr\
mudttZaiWWrespWddtkgkqv20$5$0$7$4$6(4/zmhxkmonXo20$5$0$7$4$6(4/ZZ~kqfdclvxkfZYqotubszfeardvgzcm~p\
iWs~kyusfmaWWb_G0$5$0$7$4$6(4/nhxsxwuB0$g2$3$q3$p3(3/bWvxxX_YlgicmscsuquC0$g2$3$q3$p3(3/ZWjt_ruZn\
ZgtdX50$g2$3$q3$p3(3/hqegtibjyWtoXT0$g2$3$q3$p3(3/mbfcdwo_eblzuv10$g2$3$q3$p3(3/ml~zbWWZbl_znnWy5\
0$g2$3$q3$p3(3/euxsdaagzbU0$5$0$7$4$6(4/ZZapyuhYZblwbaWjsj30$5$0$7$4$6(4/zY~nxpohxzaH0$5$0$7$4$6(\
4/fhd~mna~_nih20$5$0$7$4$6(4/ehlqvrdtWelh20$5$0$7$4$6(4/fmz_dj_xtgzp10$5$0$7$4$6(4/mgnXXfYzmkdayt\
gQ0$5$0$7$4$6(4/hl~rlkvnv10$5$0$7$4$6(4/ZneYjxluhvngZZrhe40$5$0$7$4$6(4/ch_mfldmxrsfccdZ10$5$0$7$\
4$6(4/grbzas~busWkvngv80$5$0$7$4$6(4/pdXwuubQ0$5$0$7$4$6(4/aZnw_XWizZprnritthN0$5$0$7$4$6(4/ftjjd\
Xp_ix_lqrpsYds20$5$0$7$4$6(4/noagpnwer90$5$0$7$4$6(4/juWuduY_ynbyiudkh_imsomzxslyfZyifhkX10$5$0$7\
$4$6(4/XtzzibrxZzsgyX_~rWwtlheaXdrcufrX10$5$0$7$4$6(4/bZamnt~fS0$5$0$7$4$6(4/cZuZ~bftXdciufymteU0\
$5$0$7$4$6(4/bbvavdvfYpi~scmZ20$5$0$7$4$6(4/cwao_vyaWsltj_jstypbesndxzyuvexaxyiopatv70$5$0$7$4$6(\
4/lybZzbWn_XwdmaeZoxqnlY10$5$0$7$4$6(4/texmxuwqqlbkixobp_ozehc~siznnvluZoZWgyvsaqdXmqehz~ujtdmZZw\
gWYhuwuane30$5$0$7$4$6(4/mqlwftZftsdtXhd_tYwbtpo~qZvYdvxWsgwldztvxntiaywpfalYkcqcahwbrdnhxnptur20\
$5$0$7$4$6(4/zmcghnqeXhkbYc~Wk10$5$0$7$4$6(4/gvneekyWgiepfip_gpmnYosqdgL0$5$0$7$4$6(4/ghxzgspWvok\
WwcugacXcgkZgayk10$5$0$7$4$6(4/gddrq~k~gfawrrkokewhfvpnoH0$5$0$7$4$6(4/YWpmvmhZaXjusmdt~D0$5$0$7$\
4$6(4/fzzfxoG0$5$0$7$4$6(4/yimXyqguaorjvfy10$5$0$7$4$6(4/dZlxcmag~p~XowgbhyyffbkYkpwtjggZfgomYsvl\
nYeuq_ydeqtacjwzxsxf~ne80$5$0$7$4$6(4/ZtjpWaoryzerZzdourinfund10$5$0$7$4$6(4/bbyxsphatczl40$5$0$7\
$4$6(4/Xs~tfgvvzvxZxkz_ptXkewm10$5$0$7$4$6(4/joaf_lpiZt40$5$0$7$4$6(4/fkdbjeouq~qmzfYXfkcR0$5$0$7\
$4$6(4/bkjuxtcZ40$5$0$7$4$6(4/krnvuocZh_wWXnsY~~yyfivlY~F0$5$0$7$4$6(4/upndrYulXlrdjxnxZi_WtdlW_z\
sXjhYsWfvmxYqtaqX~_ZpsbvahcXWcclx_YyqgbassdsXddrwlYoqyvgwhZ_pb_30$5$0$7$4$6(4/mgdrzkledvxkfhdaobX\
m_niarH0$5$0$7$4$6(4/~ouipm10$5$0$7$4$6(4/dWnplmXoz30$5$0$7$4$6(4/jupkYm_d80$5$0$7$4$6(4/gXluYgiz\
hsceaeXZkicsdH0$g2$3$q3$p3(3/hmonpolvw~50$g2$3$q3$p3(3/jozzqXkdnuhU0$g2$3$q3$p3(3/kumuqowumpyaw50\
$5$0$7$4$6(4/foarXczvl_fd_lezotblW~qZZ10$g2$3$q3$p3(3/w_tkka_ogbptuz10$5$0$7$4$6(4/WrzscyvgYvcjgx\
B2$~2/$~3#0(1/$X3#1$c3#1#0(2(2/bYlZaYzozsazYWzxqltexA0$U/ahstnicqav~rT0$U/bkh~XsXdsjkpz50$5$h1$c5\
$q5$r5(4/vgyfvgZioprradznA0$5$h1$c5$q5$r5(4/tcxwWpilvvt10$5$h1$c5$q5$r5(4/rmkdtrXwfct20$5$h1$c5$q\
5$r5(4/fcWwxcZahijfYl~uP0$5$h1$c5$q5$r5(4/iennsdbxfct20$5$h1$c5$q5$r5(4/tusgXckixde40$U/YWkXrpsvr\
nfjxafrYp80$U/iXWrqbkoanfdyruh~xZuWfuZO0$U/cjopwlcedfctWo_zZacpgWhhW_qnftmfrsuot~ouZ~mpnkmnwtbtwx\
sI0$U/XXYrtYwXxwwfzgilmZpqktA0$U/XpmwnfphxxtXWftC0$U/WrvWuXnnzjephv_ZkvuhhxwZa_pgyfWjrynotZZjkXwk\
30$U/cXnkt~aYipwcqcwWtbgY_tXwx_cg~gYhnqokdXZgbjwivhabWXZvp40$5$0$7$4$6(4/kljikXZnYpvavpnbeWaszXZM\
0$5$h1$c5$q5$r5(4/zbhxH0$5$0$7$4$6(4/pcbmoicpYfQ0$5$0$7$4$6(4/ehbbevZWyimga20$5$0$7$4$6(4/aXxdYt~\
Xa30$5$0$7$4$6(4/~wsovY_trN0$5$0$7$4$6(4/Xoukapoblyurct40$5$0$7$4$6(4/fefbfil_vov~qz60$5$0$7$4$6(\
4/grvXjftibXE0$5$0$7$4$6(4/~iYnvojpmvWyceZefzqbvj10$5$0$7$4$6(4/WpZhfdg_hcuyqWzwpokggaD0$5$0$7$4$\
6(4/cbxluljxrnb~wwshfZD0$5$0$7$4$6(4/bcgZexpgarddrf92$j1/$i8#0(1/$u6$J#1$e3#1$p7#1#0(2(2(2$tb1#1#\
0(2(2/asbbrazsj10$5$0$7$4$6(4/eWnjxZd~ZifXWboahcrbYZyYiemji_Xd~vYdkD0$5$0$7$4$6(4/xa_tvtp~gfbedot\
jdXqfxfdglhXgcZjhtstcr40$5$0$7$4$6(4/YmZiahdunpmiZupWtzi~M0$5$0$7$4$6(4/vwmwia~~A0$5$0$7$4$6(4/je\
gkyzndwxoXrbnypgtveiyiYtm30$5$0$7$4$6(4/zWlaWgwsK0$5$0$7$4$6(4/flljtwZbZ10$5$0$7$4$6(4/voewwf~Xyh\
nhc_hsh~vqwtqwlhk80$5$0$7$4$6(4/YWzufWccgYhA0$5$0$7$4$6(4/scrbbjiwopH2$j1/$i8#0(1/$u6#1#0(2/pfjxf\
ij22$j1/$i8#0(1/$u6#1#0(2/tucWrYgei30$5$0$7$4$6(4/kWfjutnxdXrblkzxzZglkXgprorxozzokxvof_mcjvlbwh2\
0$5$0$7$4$6(4/XYkXeiylvA0$5$0$7$4$6(4/tq~_pnmnn_miojWpd90$5$0$7$4$6(4/XxdlviYjqacrcxXrgtciy20$5$0\
$7$4$6(4/epdjbycyqwzsZlqi~i20$5$0$7$4$6(4/kqksnZqhulYxzL2$j1/$i8#0(1/$u6$ol1$1#1$p7#1#0(2(3$nk1#1\
$~I$1$1$u2$1$sC(2(3#0$vI$1$1$e8(3(4(2/ks~oiuhQ4$q4/$gM#0(1/$jl1#1(1/$il1#2$sP#2$ix1#2#1(2(2$jN#2$\
mf1#2$tg1#2$om1#2#0(2(2(2(2(3/$hr5#3#2#1#0(4/agyXdf20$5$0$7$4$6(4/xq_xdwkdy24$j1/$X9#0(1/$XA#1(1/\
$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$u6$sl4#3#2#1#0#3$tI#3$gI#3#2(2(2$q~\
1#3$W3#3$X5#3#1(2(2$sL#3$wK#3$tI#3$gI#3#2(2(2(2(2(3(7$ul4#3#2#1#0#3$~F#3#2(2$q~1#3$W3#3$X5#3#1(2(\
2$sL#3$wK#3$tI#3$gI#3#2(2(2(2(2(3$ay4#3$tI#3$gI#3#2(2(2#1#0(4(8(2/kpZlrXsmga10$5$0$7$4$6(4/Yhctq~\
bi10$5$0$7$4$6(4/todpkvwpn_aXukr~z80$5$0$7$4$6(4/zqZxuwktYljZ30$5$0$7$4$6(4/ykoldZfbqvok~qbwakafz\
awtcvqyyiqixqo_urxq_XckrXuhmzzaYjzrvo90$5$0$7$4$6(4/fnhvr_fkzkqrihZpzyqoWdD0$5$0$7$4$6(4/jugvrgW_\
zyiyZWv10$5$0$7$4$6(4/mdrd~lzbWZv~U0$5$0$7$4$6(4/jhppXz~hix60$5$0$7$4$6(4/Xt~khdxkqnL0$5$0$7$4$6(\
4/hn~bjp_cmYz_J0$5$0$7$4$6(4/nphdYeioXwghcdlfpv_50$5$0$7$4$6(4/pljhbfxxijqgi_bZbwR0$g2$3$q3$p3(3/\
Wisdmmkts~ftWqrycjZyfdjx30$5$0$7$4$6(4/lmj~jjW_enpV0$5$0$7$4$6(4/ymZZxiyy40$5$0$7$4$6(4/blvzwajgg\
10$5$0$7$4$6(4/~qwwguvb30$5$0$7$4$6(4/hwcu~ZinXl10$5$0$7$4$6(4/ZycjzdZskansyqxsXnYhnesjc20$X3$l~3\
$3$o7(2$w~3$3$qi2(2(2/YkWbcR0$g2$3$q3$p3(3/nkelgdi_B0$g2$3$q3$p3(3/pqvnZp_trjdu_sruXshuYt_u~E0$g2\
$3$q3$p3(3/nokceeuiXahpjhYp30$g2$3$q3$p3(3/rWZklpj~gdx~b_xoufcfutWnaZfncZirpXbZmoiZXaeA0$5$0$7$4$\
6(4/pablyzzkkcmrtdujyynom10$5$0$7$4$6(4/f~bjiZtaps~tWWypqkgswYxergmcc70$5$0$7$4$6(4/fXkpcWe20$5$0\
$7$4$6(4/cqoqkcZcnrxsXfZmmsxf70$5$0$7$4$6(4/ZcrkbnZuhokfZns_ol_V0$5$0$7$4$6(4/uvjdYdX~50$5$0$7$4$\
6(4/vWfgiowrabXngm~rlanazS0$5$0$7$4$6(4/wYvWmqidoa10$U/Wsb_tzekvwyZpnwh~tfkj10$U/rkYspj_qul43$q4/\
$gM#0(1/$_i1#1$sP#1$ix1#1#0(2(2(2/$jG$t_7#2$_i1#2$v_1#2$yc2#2#1(2(2(2$t~7#2$yc2#2#1(2(2#0(4$h~7#2\
#1#0(3(2/qaW~ovO0$U/WuWXylkmiyrC2$j1/$i8#0(1/$u6#1#0(2/vYew_WpuaB0$U/ywhyyivm~ug20$U/Zlsiirzwem32\
$kG/$yH#0(1/$eI#1#0(2/empkZWnetfakcavrlsWkfq_dz12$kG/$yH#0(1/$eI#1#0(2/vgXacy~puWtzt40$5$0$7$4$6(\
4/fcWYYyawx20$5$0$7$4$6(4/YlZlamlXh22$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/ygXyYvef\
lV2$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/YqkggWgsi20$U/XktjiZxqiZnXp~vyo14$j1/$X9#0\
(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/pcraltbg_xv\
hdzkxphZmvhvsZ~fd64$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2\
(3/$aB#3#2#1#0(4/hrldfgY30$U/Y~dskr50$U/fcb~XbyXavXZo_kpobhx~10$U/hnkesksqkp40$U/dygajXxankpgYfZk\
b~~bopb90$U/ne~qZYmzqF0$U/oqkzwdeZ_Z~gH0$U/~uZpZX_10$5$0$7$4$6(4/wghcbsljx_hrjgri_rvv_bxwR0$5$0$7\
$4$6(4/bpfk_zvnadq20$5$0$7$4$6(4/ks_csxhqq_saoZA0$5$0$7$4$6(4/fwXnbxrzZtpvkYl40$5$0$7$4$6(4/Xlpdf\
hslpW10$5$0$7$4$6(4/yqg_WXjhwYtoWoo50$5$0$7$4$6(4/eplnduXrwP0$5$0$7$4$6(4/hnxvokZoc90$5$0$7$4$6(4\
/WyhW_kwvqbd_qqvfWiaowB0$5$0$7$4$6(4/hltnfttrshro10$5$0$7$4$6(4/qovZaxodkhplWke~dgbwXmiZlqreceemw\
yhYty~hqWlka90$5$0$7$4$6(4/x_ubsozwZo_Xhasaelczin10$5$0$7$4$6(4/arZuqvszwgkXiXinklqpba_~eew22$~2/\
$~3#0(1/$X3$c2#1#0(2$_7#1#0(2(2/qgyfr~tv70$5$0$7$4$6(4/gbwXtmYYtyceunsq60$5$0$7$4$6(4/ucmjxxmom_z\
sa11$YP/$X3$i4#0(1$c3$i4#0(1$tH#0(1(2(2/tsWYwqwpk~fy~pD1$YP/$X3$i4#0(1$c3$i4#0(1$tH#0(1(2(2/coZqX\
skd_dR1$YP/$X3$i4#0(1$c3$i4#0(1$tH#0(1(2(2/Wyhcl~aoWX40$5$0$7$4$6(4/cwmjeaxgzE0$5$0$7$4$6(4/xpjXZ\
J0$5$0$7$4$6(4/ZYqkdvfYuwlm10$5$0$7$4$6(4/_cxgXvrco_ljXrpywmvxI0$5$0$7$4$6(4/~g_pntncYwe10$5$0$7$\
4$6(4/WZiwXvood30$5$0$7$4$6(4/iXuywg~j10$5$0$7$4$6(4/k_Xcosgaifmke41$_9/$X3$bd2$h2$B$1$1$C#0(1^#0\
(3$L#0(1(2(1$_g2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$zT$f1$B$1$1$C#0(1^#0(3$L\
#0(1(2$cU$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(\
2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2\
$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(\
2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2\
$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hU$f1$B$1$1$C#0(1^#0(3$L#0(1(\
2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$k\
T$f1$B$1$1$C#0(1^#0(3$L#0(1(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1\
$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$\
w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(2$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$\
z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(4\
(5$Wh2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$\
s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g\
3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$rh1$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2\
$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2(\
2$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3\
$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(\
5(4$X~1$h2$B$1$1$C#0(1^#0(3$L#0(1(2$_1$h2$B$1$1$C#0(1^#0(3$L#0(1(2$c8$h2$B$1$1$C#0(1^#0(3$L#0(1(2\
$zT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$cU$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f\
1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$\
1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$zC$f\
1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$\
1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hU$f\
1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1\
$C#0(1^#0(3$L#0(1(2(2(2$kT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1\
$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^\
#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(2$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1\
$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1\
$1$C#0(1^#0(3$L#0(1(2(5(4(5(2(2(2$ng2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$_1$h2$B$1$1$C#0(1^#0(3$L#0(1(2$\
c8$h2$B$1$1$C#0(1^#0(3$L#0(1(2$zT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$cU$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B\
$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1\
$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B\
$1$1$C#0(1^#0(3$L#0(1(2(5$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1\
$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B\
$1$1$C#0(1^#0(3$L#0(1(2(5$hU$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1\
$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$kT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$wA$f1$B$1$1$\
C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(\
1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(2$hD$f1$B$1$\
1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1\
^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(4(5(2(2(2$zc2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$~\
Y2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$gf2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$g7$h2$B$1$1$C#0(1^#0(3$L#0(1(2$zT$\
f1$B$1$1$C#0(1^#0(3$L#0(1(2$cU$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$\
1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$\
C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$zC$f1$B$\
1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$\
C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hU$f1$B$\
1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0\
(1^#0(3$L#0(1(2(2(2$kT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0\
(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3\
$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(2$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C\
#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C\
#0(1^#0(3$L#0(1(2(5(4(5(2(2(2(2(7(2/rclgYql71$_9/$g2$h2$B$1$1$C#0(1^#0(3$a2#0(1(2$~E$f1$B$1$1$C#0\
(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2$wA$f1$B$1$1$C#0(1\
^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^\
#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$hD$f1$B$1$1\
$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0\
(1^#0(3$a2#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$iF$B$1$\
1$C#0(1^#0(3$a2#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1\
$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w\
4$B$1$1$C#0(1^#0(3$a2#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$a2#0(1(2(3/dubcqg~qb21$_9/$g2$h2$B$1$1$C#0(1^\
#0(3$a2#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3\
$a2#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(\
3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(\
1^#0(3$a2#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0\
(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$gF$f1$B$1$\
1$C#0(1^#0(3$a2#0(1(2$iF$B$1$1$C#0(1^#0(3$a2#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$\
C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(\
1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$a2#0(1(2(3/acWpk\
aF0$5$0$7$4$6(4/hyysZZgkt10$5$0$7$4$6(4/qhlZodpecH0$5$0$7$4$6(4/hWY~fclXktycvm30$5$0$7$4$6(4/hfvi\
lrggiowrXkobzWWmB0$5$0$7$4$6(4/XZtz~hxk40$5$0$7$4$6(4/WhhyegeugZYjl10$5$0$7$4$6(4/efjysaihngiri10\
$5$0$7$4$6(4/imtxYhYfjW80$5$0$7$4$6(4/okzfhvxwJ0$5$0$7$4$6(4/dynacruwbjsomsj10$5$0$7$4$6(4/wkuujf\
ZiyvsxmxZYpfcnrZbjl10$5$0$7$4$6(4/awhXYwZ_gsld~ifgmzkxjvfuj_30$5$0$7$4$6(4/xgnrXuYcfjoupciaWxue10\
$5$0$7$4$6(4/ookvkaWobZkci~chsroti30$5$0$7$4$6(4/fnpzlvkqdWdlaqhhXXsvyvWmkvmrczXv_etjieYmcZckqyWv\
mvav50$5$0$7$4$6(4/cZoqYqun_reWdxvXhjvhinut_ugwmqhb_qdnZiuqufZwtkvXnqP0$5$0$7$4$6(4/fnZsayptd70$5\
$0$7$4$6(4/flZoayjyvixskj30$5$0$7$4$6(4/btdqyodlbl30$5$0$7$4$6(4/zuwmXX~trvnbvWsjfujxbyXghqmsiihu\
tlzn~ioneXuf~ltj_hobehsnXweknoYodZeee~hWkuwWmuY20$5$0$7$4$6(4/XmenjqmwXtsmdmbiYpyZcmvpey_ooj_bytY\
pjqZ~emegzylebe~gaaxfvrgipqqoXrpv_Zsuysfg~_~kZvjaqskxsZmjetlYopZ~_qexWizWlqbXvgxovxeXZXzbZYmntelo\
~cdximkowlWdghravXpWlcjia_t~bulgzobemdvivZdsyfeYXezkcZrqaxdnq_aypdutfi~XWyen_30$5$0$7$4$6(4/hjf_n\
npoM0$5$0$7$4$6(4/WnobjvpZx20$5$0$7$4$6(4/bziverx~vWf80$5$0$7$4$6(4/_YaikvuipW10$5$0$7$4$6(4/~WuX\
wybp~d10$5$0$7$4$6(4/dZbnxf~_YtqZkr20$5$0$7$4$6(4/hljrXnphb_ykailpbnikhjWWa~bXbighfu10$5$0$7$4$6(\
4/b_npZZb~g10$5$0$7$4$6(4/koetviobkYhA0$5$0$7$4$6(4/XbqbypskelphbxnnhffzP0$5$0$7$4$6(4/hl~zfjXvmg\
bxvjzfbm30$5$0$7$4$6(4/_quj_g30$5$0$7$4$6(4/srr~oWb~yyXZpknq30$5$0$7$4$6(4/bvgifcgjkiotuyueqhH0$5\
$0$7$4$6(4/zihhmhmZw80$5$0$7$4$6(4/hlljmw_XpZmYS0$5$0$7$4$6(4/~iykrvfdXa_xkmam_v40$5$0$7$4$6(4/zp\
kla~rYXrezZZ~bXf20$5$0$7$4$6(4/ejbtvdXYhskxiZzZqu90$5$0$7$4$6(4/WxyusYc_rqyxb~Wmkjzs10$5$0$7$4$6(\
4/gjw_glpYoZkw20$5$0$7$4$6(4/oWjbbjcv_rgvtfaXswmwfkfvdZ30$5$0$7$4$6(4/eyhkccwj_hgmsllpXtldsq10$5$\
0$7$4$6(4/uWqbdxo~ofgooYWqc50$5$0$7$4$6(4/fqasbYxnyYaWWczouih_H0$5$0$7$4$6(4/xaveeeWbxlZxqYanjqkb\
ZgarcZjtdsbgzzdaWgWj_qnnnoxtci~lWXbmgcaYb_qlnWtor_vvs_vhyogyZyWh~ynkuXhvjckqZzXsQ0$5$0$7$4$6(4/Wr\
Wqinxpreyald30$5$0$7$4$6(4/W~Wrtyup70$5$0$7$4$6(4/fnlbiytlsrkulfdr_l40$5$0$7$4$6(4/_ebofphfnbpG0$\
5$0$7$4$6(4/faetl~H0$5$0$7$4$6(4/YZefzkxdh20$5$0$7$4$6(4/_kxtbW~wpjYtnjnX~ebcce_awzxrjxYwfpjmoXov\
kZWbxwv10$5$0$7$4$6(4/hndzhhplbdaqYxY20$5$0$7$4$6(4/ymswfX30$5$0$7$4$6(4/zw~taedfrXWhP0$U/wq~cyni\
gZot_h10$U/lYfsjomhb~X85$~2/$~3#0(1/$bB#1#0(2/$1/$vn1#3#2#1#0(4/$X3$uZ1#4#3$bq1#4#3#2#1#0(5(3$c3$\
uZ1#4#3$bq1#4#3#2#1#0(5(3$he1#4#3#2$bq1#4#3#2#1#0(5(4(2(2/qaW~ovO5$~2/$~3#0(1/$bB#1#0(2/$1/$vn1#3\
#2#1#0(4/$X3$uZ1#4#3$bq1#4#3#2#1#0(5(3$c3$uZ1#4#3$bq1#4#3#2#1#0(5(3$he1#4#3#2$bq1#4#3#2#1#0(5(4(2\
(2/ia_ywmcfkW85$~2/$~3#0(1/$bB#1#0(2/$1/$vn1#3#2#1#0(4/$X3$uZ1#4#3$bq1#4#3#2#1#0(5(3$c3$uZ1#4#3$b\
q1#4#3#2#1#0(5(3$he1#4#3#2$bq1#4#3#2#1#0(5(4(2(2/jyckjha~x10$U/pkckdrYfZwhdhYxqYdyjabzn_XgnpXnmZr\
gwpWt~WzmsadI0$5$0$7$4$6(4/xufqjeyjo_eYgsE0$5$0$7$4$6(4/lm_zlzZqWrpzR0$5$0$7$4$6(4/aZdepnpc90$5$0\
$7$4$6(4/pWdn~20$5$0$7$4$6(4/yuczlpwargg10$U/nldol60$5$0$7$4$6(4/aZbXlyhzqygcbsnhhtjY10$5$0$7$4$6\
(4/WZymfhaw~Z_hs_90$5$0$7$4$6(4/~ch~_sgxrqotbtbyzrqWrvYd10$5$0$7$4$6(4/flhngiZeoiyZhgx30$5$0$7$4$\
6(4/zioWnyljwwsltpcsxuG0$5$0$7$4$6(4/ulzoqvxcvm60$5$0$7$4$6(4/entjnYzapkt_kvwfe10$5$0$7$4$6(4/enp\
nqyyc_40$5$0$7$4$6(4/zWhhwylfW~uiZ60$5$0$7$4$6(4/mpxjXfns~uxZecf50$5$0$7$4$6(4/cWpkcmfufarkpx20$5\
$0$7$4$6(4/~gsdstgwzq_sjqokzZgbgvo_nf_npqiXsH0$5$0$7$4$6(4/ukourgwrvohjhwdqgWmgbt_WwopfZnYu_jZWxy\
x~oktkdy~hb30$5$0$7$4$6(4/gl~rlkc_20$5$0$7$4$6(4/enljqnckdzjlhqjmpho20$5$0$7$4$6(4/dzXjrviZZjojyY\
40$5$0$7$4$6(4/WxdzrXuixq_l40$5$0$7$4$6(4/ad~Wgc10$5$0$7$4$6(4/flZoqYYegbi70$5$0$7$4$6(4/xjzZgbnu\
zqtcixzkjT0$U/xjxat_wl~X_gldYdlfXuvj60$U/rq~pc~ixrX10$U/ocrYupvvm_xZp10$U/umfYitjnaunmlnoZfcgZyvg\
v_gZvWiyhc_w_bbcgurkhdZbthqWkYtZC0$U/Wo_ttrupbewy60$U/sur_Zg~q_ztp30$5$0$7$4$6(4/emeedxeuegXmaksY\
~vbmz_tuswrzqf~qy20$5$0$7$4$6(4/oWphfiapqdZcycxuve_hjcejfpvtldjea_70$U/gkYskpme~frpwx_ZhjxYptnz~q\
jbcqA0$U/xlfxbchcyWnm20$U/do_ziuWpxvprYeXrfiqgqnh40$U/~ckozhevYb~xc~WisatYnawqWxjowojchpfC0$U/vzh\
~x10$l1/eWfcidWchYohcd30$l1/XjfwcoWlkzx40$l1/xgydi_nqkt20$5$h1$c5$q5$r5(4/dokaXthh~WlK0$U/slve_ln\
xyu~Z30$U/f_txw~ZhjbakiZnWY~Q0$U/s_jmzrXmxXh10$U/Zaq~suXmxXh10$U/dycgd~qpimcA0$5$0$7$4$6(4/XhipWy\
nWWyXYguwpzgpksWjXX_l10$5$0$7$4$6(4/cvlcXtzzdqYzW70$5$0$7$4$6(4/gn~rxscrfZyesXS0$5$0$7$4$6(4/ersb\
kaZ_rboasjY10$U/pehzybsu~wdisZcmydlYxxllYC0$5$0$7$4$6(4/nijlw~__bXdiXhbW~sgkfuraprC0$5$0$7$4$6(4/\
YpfjzfhYphYfdmtaXzeybwYdulhyi10$5$0$7$4$6(4/epZtuxvxkW~_YjrZmvbWqcbmcteuhelzlvZereelyhmdfxyXifK0$\
5$0$7$4$6(4/xwy_nhksfzlwkdyhyqmhfwujxZckdrfoepZwr~jB0$5$0$7$4$6(4/sWkxgkfXnZtxV0$5$0$7$4$6(4/dxde\
ldog80$5$0$7$4$6(4/_wak~nlWyntlf10$5$0$7$4$6(4/vovYmlxcWXjgyY~hmfj20$5$0$7$4$6(4/ZfrlsygybYYyX20$\
5$0$7$4$6(4/iXumacob60$5$0$7$4$6(4/tmhnztmdjyZWn~_Y52$1/$tJ$C#0(1(1/$g2$z2#1#0(2$_2#1#0(2$f~3#1#0\
(2(3/knfzqZqY90$5$h1$c5$q5$r5(4/ajfqdmwrqfudouj12$j1/$i8#0(1/$u6#1#0(2/pmpzgbikmojG2$j1/$i8#0(1/$\
u6$J#1$e3#1$p7#1#0(2(2(2$tb1#1#0(2(2/mghfZYwimWzdybkB2$YA/$xX1#0(1/$aS$zv1#1$dE#1$_m1#1#0(2(2(2$_\
v1#1#0(2(2/jyiYL0$l1/mn~uwYcqtZbbiggchefXn_iK0$5$h1$c5$q5$r5(4/ep~rcstmYX10$5$0$7$4$6(4/q_tlpqlbj\
g~v10$5$0$7$4$6(4/czdajwf70$5$0$7$4$6(4/kabckolbjg~v10$5$0$7$4$6(4/cXYksXbpge20$5$0$7$4$6(4/brYdy\
ptZfm20$X3$~V$h1$c5$q5$r5$h1$a3$h1$fG(2$Y6$h1$nP$eP(3$mP$h1$a3$h1$fG(2$q5$r5(4(8$c3$~V$h1$c5$q5$r\
5$h1$a3$h1$fG(2$Y6$h1$nP$eP(3$mP$h1$a3$h1$fG(2$q5$r5(4(8$ym1$h1$c5$q5$r5$h1$c5$Y6$h1$nP$eP(3$mP$h\
1$a3$h1$fG(2$q5$r5(4(8(2(2/guhyYqbaupmik~nekZWXhlhiyO0$g2$3$q3$p3(3/yofWfWtuf_l_njhuZrqZo50$5$0$7\
$4$6(4/X_wdyy_L0$5$0$7$4$6(4/n_olxzazcWqzf30$5$0$7$4$6(4/zkiji~_ipjx40$5$0$7$4$6(4/xkuujyalkydeYa\
ucnglvnYjfjbW40$5$h1$c5$q5$r5(4/moqafgtlfYcnuWl_eZezkZXqvskXuezey_lorbdimWuawzxurfb~ZsaiylsG0$5$h\
1$c5$q5$r5(4/lcberx50$5$0$7$4$6(4/rwXrc_nD0$5$0$7$4$6(4/fynwXyeuvvgrXXlhYermfasupWbrqB0$5$0$7$4$6\
(4/rehYpYaxXvoWmlbkb~WdsolXzjdtqnu_ZxeuwpehdogbWogc~cfrhvZl~mmosacXipkedcalpripYsXvsx_my~dX~vdxZW\
dbnchvwwlpyejdveYdlyczyYxYWjgxWytvphYtf_dcutbpfrhvbWriibisWwxzekwnpst_pr_ockfqqwxiewftihrcmjWWXz~\
ewZv~lggyvaqcXacnol_WtdkoehpguxwbqbnmjwwhrZ_z__qtpqX_vflXtlyWrodyxfbblj10$5$0$7$4$6(4/svpttqclntp\
WcbWirwuM0$5$0$7$4$6(4/_z_~U0$5$0$7$4$6(4/aZq_YhhjL0$5$0$7$4$6(4/nuWpctyzx10$5$0$7$4$6(4/ghhbYdx6\
0$5$0$7$4$6(4/Wcbtxiy~dxn_zijjc60$5$h1$c5$q5$r5(4/oYgcoog70$5$0$7$4$6(4/wuWzfzfZiZjmithvZu~wykqnj\
20$5$0$7$4$6(4/tiyoZtzyYnYb_pZv~oq_vkoneqagmY10$5$0$7$4$6(4/qwcpyYnrmjtbjyz_z_YmXqdiahteirbgvf~fy\
fsivgX20$5$0$7$4$6(4/kmZnXsuhioqbbXucsaerhgWhbnZhmankvxvhxtXqyrykyqxjh_ffkYuorxxogwbfygkdgZsbmtjy\
a_bbnj10$5$0$7$4$6(4/lpXdmyp70$5$0$7$4$6(4/ymzwcvsqgkp30$5$0$7$4$6(4/vgnqdokxeU0$l1/mjXbqoiwulbXV\
0$l1/fZ~nWsyzjt_eZdf~jgWWdzjlaZjzkzYfbpk~lXeZksntXdlz~o~g_uY_sc_duwmtzqmuYiZbWpneZbtzZZWZl10$l1/W\
nobsplWW_zvxuxZWvuic_YawYXml_b~zgqWkq_yrfZwpndhzlz~pWvdemjzprYie_rXZjcohyyfwbifYnoltq30$U/fpfa~hZ\
ypyq~lgw~j_nvtvZbXaL0$U/etZ_wrkYbdWui~Wak_nvtvZbXaL2$j1/$i8#0(1/$u6#1#0(2/xWp_kewel22$j1/$i8#0(1/\
$u6#1#0(2/kuxwzqakA2$j1/$i8#0(1/$u6#1#0(2/YwxX_xwclplejsmZI2$j1/$i8#0(1/$u6#1#0(2/Xagxxfbrdxjr12$\
j1/$i8#0(1/$u6#1#0(2/jsktvtsXkdu_60$l1/hznbuiWnmj30$l1/hiWexwbmbfqvetj~pXhnukhqkkatmoexrdugfZvkzm\
h~ZbonuvdldmzYynfvkwyX10$l1/wY_plxta~~vit_oyWfedy~mfnchtlqmxg40$l1/bkihXZecWlfiuxzgyZk_dbpdthwnnj\
eqghnqpbXeqZnZtssxnogjuooXdnwtjvzxvhdjWrlkZj_wshiccrqpiv~Ymojrfg20$l1/yeWpZglZpiypaborm_xvfnspzXo\
Wm~_omsaqynpkyZsfsXkysmv_akldyZrjcwkotkYkcbtzYvqsk_yjadlvmmhq60$l1/dsplwYdldqgwyjzzgg_ciiZZqztkpg\
cWrXtmikzprjzgaWcXgYuel_hybopptXkpYqnibrhmokigzqpbrqs~Xtofyazmbkzhtdsoketqzjstcoibm~gffxip~mwrrcX\
e_dwbdilllyZxzh_kWfbjXYxfijkypcxq_exe~lvzYnWwdqyurYgxlruiZfXqkderepwftsalh12$ZC/$Xl1#0(1/$xF#1$df\
1#1#0(2(2/aW_samo~cmX80$U/uvllbi90$U/Y~pnmZvqpk10$U/erfohszdnwrvnghWfZ~ikzYfkyk50$U/dlvWvyvXdfbzs\
iZr~ahalcpN0$U/Xawnjk80$U/kcraYogytiruzmXcXlyekZxtlofYhykhgqlngkZpH0$U/vmksbjtyW_nlvXldppdWeegfYv\
w_flanublpxnlYE0$U/qljzyC0$U/nlndWz30$U/nlbq~y30$U/efzxrslWqgA0$U/g~bpmxjoZX_ZkuxqrmYvudaZogmqlga\
awercxYpgrvhB0$U/qWdddwtgdkxsaqupE0$U/xYutxqsmiuqczkZwqYXXwnzdbqwbwhhgjYxcuZv_50$U/uwsfuesrybjlWv\
vg_YzpihxcdvfnkryWdwagbgutkuxzeYZnWap~Wyb20$U/etn_wZWdjegksZznY50$U/iXitXXh_okcfdXwkgpvpsfYmI0$5$\
0$7$4$6(4/Zxjazmlyao~bbdzejcA0$5$0$7$4$6(4/X~qdyxiesyvpbbivfqlD0$5$0$7$4$6(4/XxtsoxYglxlYc~tam10$\
5$0$7$4$6(4/Yjh~nYwh~v_cjpqimcv~gooeW~wkXglkdadvegZkhq_h40$U/vzZgao30$5$0$7$4$6(4/W~vmqXxofmg_yrr\
xeliF0$5$0$7$4$6(4/ikWazfadpvcw_x_XgX40$5$0$7$4$6(4/eptXvzgtZ10$5$0$7$4$6(4/hl~fewrpfum_WhW_Xvgtf\
xekXqxWzrlwfyinf20$5$0$7$4$6(4/_qypromjwZyzfcjoYfewvbp_XmpWXrmotl~50$5$0$7$4$6(4/ppXcvbfizwfjZqpk\
_~aafeWqpbt_wl20$5$0$7$4$6(4/Y_YpwyqlphYmsozbYfkJ0$U/zWjrlojd~lagx~hXxsgcvYvrtozyYhbq_nZdhzuoywsu\
cZzxX40$U/hpnrvgaakXyjaYhP0$U/hll~fcZwglhclnddgciYnjhfsYflhmdpenf30$U/df~smhuexksszitmcczwqgnunzk\
zXkr~XsokWzgfbXfjmjxkdoW~bmqsxZxxhqphamvuvalwlaeffntwqvWzxy_Xsdd50$U/jqpZbrgptdtiYqtfecfqqlstxa~e\
ljppkrZT0$U/nhdacabewkT0$5$0$7$4$6(4/gooq~sqmZmcbvYetkcpobjq~acnvYnqfxytlwmXizmiWkbuWnzgrYbbhfjvu\
a40$5$0$7$4$6(4/Zsroxz_kXdfksan60$5$0$7$4$6(4/llpceuefoXYlvozqjrlhcguaV0$5$0$7$4$6(4/fibjntycWacz\
cogT0$5$0$7$4$6(4/mkhxromwrhp_m40$5$0$7$4$6(4/qeWosbrlqoipupXnnYqrjudjhaus~dhi~ttXztXkyewwkjncXqs\
rhvZdhjpC0$5$0$7$4$6(4/nmdyXvs~mtpwyywfthrspaukhZ70$5$0$7$4$6(4/hchpihwcjhnjsZq_zivsbpnimjtdgxrtY\
zcw40$5$0$7$4$6(4/yWvusWfdptjcmXkfwlojom50$5$0$7$4$6(4/bry~~gvpmikucmZwycsptgtkmpvpZkjftqchazlXxo\
ywahnndozsmxijcxWnde_zf_q80$5$0$7$4$6(4/hoeXliyghzmceupxgyzdrd13$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#\
2#1#0(3(3/ZYk~YmZ~dzp33$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/vgnqdokxeU3$~2/$~3#0(1/$bB#1#0(\
2/$g2#2#1$nD#2#1#0(3(3/WcupmrtbyC3$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/tWyZziiohrbsWfnhvydy\
qcXYkso23$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/ZceeolgxmreulqD0$5$0$7$4$6(4/knfjutmWYqacazWc\
hZswuafpursgnYv~nzrxg_mcgnoqWC0$5$0$7$4$6(4/jnzfpbio~dsoytXzqWZx_l70$5$0$7$4$6(4/WecwloT0$5$0$7$4\
$6(4/lYlfeZxonjvXqpgrjm10$5$0$7$4$6(4/hWjndhndezbWmbwyplxltbw80$U/dofZxfbi_wanfl_dq_ec_lA0$5$0$7$\
4$6(4/ZyniofuiiWiksecvfgoepkjlX90$5$0$7$4$6(4/Zebhhponkh10$5$0$7$4$6(4/WpeYZiT0$5$0$7$4$6(4/cYfdq\
frsljpjrdtYh~um40$5$0$7$4$6(4/~eXonylfneirXaZ20$5$0$7$4$6(4/hysnjazraxYkbkmq~eu~Z_ZwghlYhjancfZ~j\
lgpZ70$5$0$7$4$6(4/wYkW~qXX~YwleWfiarpzzYiqqeaajppmycsjbatYqwruoulWqfm_yhxmujpgrapbW30$5$0$7$4$6(\
4/cZ_vu~pyyggcXxi10$5$0$7$4$6(4/kl~Z~ta70$5$0$7$4$6(4/novcvvlZrvhh80$5$0$7$4$6(4/ywilsouvp~kysC0$\
5$0$7$4$6(4/YswpYrnhfgrotpajjatpvwW37$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$0/$mX1#4#3#2#1#0(5/$~H#5#4#\
3#2#1#0(6/$X3$Yq1$B$1$1$C#0(1^$~4#6#5#4#3(4(3$bP#6#5#4#3#2#1#0(7$mH$n2#6#5#4#3#2#1(6$zR#6#5#4#3#2\
#1(6$yR#6#5#4#3#2#1(6$~4#6#5#4#3(4$hR#6#5#4#3#2#1$nB$d4#6#5#4#3#2#1(6$s3$n2#6#5#4#3#2#1(6(1#0(3(7\
$a9$d4#6#5#4#3#2#1(6$s3$n2#6#5#4#3#2#1(6(1#0(3(6(3$wf1$B$1$1$C#0(1^$~4#6#5#4#3(4(3$bP#6#5#4#3#2#1\
#0(7$mH$n2#6#5#4#3#2#1(6$zR#6#5#4#3#2#1(6$yR#6#5#4#3#2#1(6$~4#6#5#4#3(4$hR#6#5#4#3#2#1$nB$d4#6#5#\
4#3#2#1(6$s3$n2#6#5#4#3#2#1(6(1#0(3(7$a9$d4#6#5#4#3#2#1(6$s3$n2#6#5#4#3#2#1(6(1#0(3(6(3(2/juxyX50\
$5$0$7$4$6(4/qndiZZzYplznbzrig10$5$0$7$4$6(4/mnnhoalfgrhrhZntvnbbdmWuinyZ~j~ceirWlqs~Zqjevtwlxuuq\
uggxuklhrWzbWxpadZzpdpojvlC0$5$0$7$4$6(4/on~Zrnowjn~cgsfvobnYjY10$g2$3$q3$p3(3/optlzsocbxiorB0$5$\
0$7$4$6(4/jn~ZikWfsYqbgurlh80$5$0$7$4$6(4/cnbn_kuyrZikZWqk20$5$0$7$4$6(4/bXujmiXmd10$5$0$7$4$6(4/\
_~_dV0$5$0$7$4$6(4/hltjghoteqK0$5$0$7$4$6(4/XxlcwzZfWpceD0$5$0$7$4$6(4/obrieWl20$5$0$7$4$6(4/emdc\
hbeotfnelwxWr20$5$0$7$4$6(4/qawZwcZhmfiohmwlhvXgqcb10$5$0$7$4$6(4/zsvmXhrrvXyXfbxgmjXmuixYZjsvnoo\
qYwzmgdaYxfldllcfwj30$5$0$7$4$6(4/~_zwqmeZi10$5$0$7$4$6(4/qlZpoZWcyaxnifuzo_byX~ju_fnqrcfygve_rxh\
aWqmg20$5$0$7$4$6(4/mrfuYnd10$5$0$7$4$6(4/jrhlXg_ppzW_nWrufe30$5$0$7$4$6(4/qpntmyreknxabtYuokheWs\
rfggWmtdXXwWzvnqXdydmmjmdstgjervlohbgsWmkWx40$5$0$7$4$6(4/ckuhliWycxZntlyk~lft20$5$0$7$4$6(4/crmu\
re_lgsiszlfwzbfwwbWwW20$5$0$7$4$6(4/wYftpqaynlulE0$5$0$7$4$6(4/XktwYblbttpslWvXeX_zs~F0$5$0$7$4$6\
(4/ZW_kls_utrYH0$5$0$7$4$6(4/vWqdeYlpn50$5$0$7$4$6(4/Yvlk~jte_lal_lz10$5$0$7$4$6(4/WZd~qzzrgcrlkq\
a10$5$0$7$4$6(4/kicebnesywa30$5$0$7$4$6(4/ucbwvmxrYn~C0$5$0$7$4$6(4/Wgb~XoeYelrcxtlmsD0$5$0$7$4$6\
(4/amoiqfZXY_bitwYd~dbyibcaYxformwhwcpB0$5$0$7$4$6(4/tqZ_qqdvsZd_mbYqteff_Zj~YlZiokusutcXkwkoWkeW\
xX20$5$0$7$4$6(4/pW_ZxYeh_lYgZbhZZnedwsegplvW_jozpyfq~XG0$5$0$7$4$6(4/tqkxaz~oc~lYspomWqurbfYbf_z\
mejYdvvenukt50$5$0$7$4$6(4/ngtvfg_pshYmnoloeegetxlfu~dijfYwhk20$5$0$7$4$6(4/ciiqv_ZYnfdz~iXjWjlw~\
hmxxkal_Zm10$U/oiyWoryqvnpnjhthoA0$5$0$7$4$6(4/pjfjitZugrvZtmlnvelsYdvmYlP0$5$0$7$4$6(4/hXksitfob\
pheG0$U/tmkfZkxdga90$5$0$7$4$6(4/rwbYZizeol30$U/dWZYw_wWwXdyjtomvdqg_10$U/XWppvXmgyzhXkXzatp20$l1\
/cfvYhjlyiaF0$U/cmzdjWvmbwrww30$U/yknpksoXewvZxycnwlusZ~fzmZixYl30$U/zuczmo_d~h_yhmkmkngioewewfj~\
nrilf~mqxWnryd10$U/XqZvvX~kWsWhuzukjyrZxYvsowqqjo_hbjWykj~z_ksc_lYhmWbrsvgvdcoYyawlzr30$5$0$7$4$6\
(4/qbz~ixbxZufqk_nhzeycjapk_WtcZsjgrWx40$5$0$7$4$6(4/Zcmjywtmepshwxf10$5$0$7$4$6(4/amzjgguc~B0$5$\
0$7$4$6(4/XgsggkvZwtmkH0$5$0$7$4$6(4/ajhufoxovfgz_pjksY30$U/rWahajYszkW50$5$0$7$4$6(4/baabWcfndsu\
c_bvcfgxnoWD0$g2$3$q3$p3(3/fwxtpZvliylbgnhms30$g2$3$q3$p3(3/qbnrzmA0$g2$3$q3$p3(3/sarZnpamsprxWZr\
qzkcC0$5$0$7$4$6(4/Wjclow20$5$0$7$4$6(4/gltvhsXlyze10$5$0$7$4$6(4/xgnXbtXolnjiY20$5$0$7$4$6(4/pmz\
cazofpbkC2$ZC/$mK#0(1/$xF#1#0(2/ktpvzXzezZgYu60$U/vslum_wxyXqhkxpv~40$5$0$7$4$6(4/mwXyfgizbe50$g2\
$3$q3$p3(3/ro_vscrfjZkZZoI0$g2$3$q3$p3(3/yovouXluYwuuefleZo~ieogmXWmZebksgifyD0$g2$3$q3$p3(3/eagZ\
qpqbiaavpYWu20$g2$3$q3$p3(3/subxqegWanvQ0$5$0$7$4$6(4/kytju~wbst~_aawuwavnw_eozyXyfgbh20$g2$3$q3$\
p3(3/aqkatcjpsvwzsbpwYZ10$g2$3$q3$p3(3/ooYWallundyqmW30$g2$3$q3$p3(3/ZYlefyk_aiZ20$g2$3$q3$p3(3/n\
_jXvdaYcb10$g2$3$q3$p3(3/Xawnjk80$g2$3$q3$p3(3/xumw~yG0$g2$3$q3$p3(3/nYqd_pbdZms20$5$0$7$4$6(4/bz\
iyhXcZfkodwoyZlwxmR0$g2$3$q3$p3(3/vkzwYgypkI0$5$0$7$4$6(4/fznxnrtmYX10$5$0$7$4$6(4/hlnqWtntdX12$j\
1/$i8#0(1/$u6#1#0(2/usbrviWev_32$q4/$gM#0(1/$jG#1#0(2/dcWuup~YuwqdR0$5$0$7$4$6(4/muqzrrfvoWdtmYcm\
dhcexddh10$5$0$7$4$6(4/YrriqYwolypn_mormeWswyWiacsWzylocYlobwwtZWZkfjr40$5$0$7$4$6(4/WelcztxWhnXx\
hplv_XpyahnlD0$5$0$7$4$6(4/jubmgupteF0$5$0$7$4$6(4/fsacppnlwip_tvrmkawkt_hzdfenv~cdrqgoZmx_eWoddY\
mhrd10$5$0$7$4$6(4/oizobkaYgoWrXio20$5$0$7$4$6(4/ZtmjfhseuurmlxfghlWzlov_s_jwt_jtnE0$l1/jlXapYk~1\
0$l1/agbsolR0$l1/hlwus_qyXI0$U/twhkniYdbrih50$U/X_ynsZndXyJ0$l1/qpzoepu10$l1/YlrksXojarck_g42$j1/\
$i8#0(1/$u6#1#0(2/bqYW~fmwWbkcavsyw12$j1/$i8#0(1/$u6#1#0(2/yeqisZqhcwqsYvogoik12$j1/$i8#0(1/$u6#1\
#0(2/lpZyw~ZWWvphxbqnhlxdiZol42$q4/$oW1#0(1/$jG#1$wg1#1#0(2(2/hwnbtZ_mxqYbiYXvisdgdl_dphcy12$q4/$\
oW1#0(1/$jG#1$wg1#1#0(2(2/ygczmfbfi30$5$0$7$4$6(4/cWkpeZguH0$U/pijtgxgtqsiX_knrpbq42$tm1/$zt1#0(1\
/$_a2#1#0(2/pkZdodXz__taroceiXxeknzWd12$tm1/$zt1#0(1/$_a2#1#0(2/Yumcjtju92$tm1/$zt1#0(1/$_a2#1#0(\
2/XYkXeiylvA2$tm1/$zt1#0(1/$_a2#1#0(2/YY~cfswL2$kG/$yH#0(1/$eI#1#0(2/wubXjuxY62$kG/$yH#0(1/$eI#1#\
0(2/pcWZtd~nmfq_wowiY10$5$0$7$4$6(4/wWqZxYceoa10$5$0$7$4$6(4/dequkcY10$U/uYqvxfakA0$U/gechhggo60$\
U/bWpzZxhn50$U/YzmXha~_iD0$5$0$7$4$6(4/dhfrtywxzvvoe10$U/vhrkzbu30$U/gpfWke~~ogWhd40$U/vkunqfeunz\
oZtk60$U/WuWsk~rva10$U/ne~ua~rudxu_tXI0$U/iXeimtYaxZC0$U/fehz_mta_YC0$U/i_owia_iZ10$5$0$7$4$6(4/f\
_omq~XeykrboYmN0$5$0$7$4$6(4/bgrWdnXtpcvnaXihoXkhbtky90$5$0$7$4$6(4/hWknlylzr_qccbwx_acwjcsxccko~\
oK0$5$0$7$4$6(4/bxf~hzsmZrz~aquoi40$5$0$7$4$6(4/gootqrkzjsap_kszlloketyzhx20$5$0$7$4$6(4/ziigqsoB\
0$5$0$7$4$6(4/qkzekjxyhodjfexfwaXakzpz_YszyfzqedXaYkm20$5$0$7$4$6(4/keqydjnnoqaZzbeeqqdgnwbhxd20$\
5$0$7$4$6(4/lkjZWqzuhah40$5$0$7$4$6(4/lituhnuhjdwsYde40$5$0$7$4$6(4/hcgslm~~bwlmrpl~geqpjs30$5$0$\
7$4$6(4/gyckgjixndudrurxebtgdk~qtYgwnZpgkdgyiorZbewiwmvZq~A0$5$0$7$4$6(4/qbjhenkppsbZvx20$5$0$7$4\
$6(4/dbloqewvycauE0$5$0$7$4$6(4/l_yetxlrhul~z_imgXq10$5$0$7$4$6(4/cinkqknhnabQ0$5$0$7$4$6(4/azaqf\
lbugdYsdnnqe_m20$5$0$7$4$6(4/qpjiWYpiytp50$5$0$7$4$6(4/lmzqvtxspYnyfpx10$5$0$7$4$6(4/dwhzbapjyL0$\
5$0$7$4$6(4/hnZgsimkpv10$5$0$7$4$6(4/_ii~gpl_bjqnkYfynqxg90$5$0$7$4$6(4/wuhZnWz_g_nxkexuntfebqaq~\
toZgWZab~qjdefzbmqY20$5$0$7$4$6(4/Yzvg~WwgqyzXrtzya_sqbip~aahnkzdWrxvvaswhuvgkz~sXbcqx30$5$0$7$4$\
6(4/Wpjaav_~du~dgppaZkwiuxecrppwepzYzboo~cmak_pk_Wctkutcitbxzb_Wlo~cjqbtgya_WlezoblskyudkxlqblcgB\
0$5$0$7$4$6(4/Wh~nmiZypfxZymllnnK0$5$0$7$4$6(4/hmdobrb~pegXlqqm70$5$0$7$4$6(4/fvbowr~vR0$5$0$7$4$\
6(4/qh~ac~Xlkfbfleuu90$5$0$7$4$6(4/YllgdeofhXymvddgYZx80$5$0$7$4$6(4/apcXmbbxWebZbbsl_XtmxX70$5$0\
$7$4$6(4/y_ifrtaiqfmpc10$5$0$7$4$6(4/fnZouo_uF0$5$0$7$4$6(4/fldozrom_rncxz~n33$~2/$~3#0(1/$1/$X3$\
mz3#2#1#0(3$qZ2#2#1#0(3(2/dozsWq_ota33$~2/$~3#0(1/$1/$X3$mz3#2#1#0(3$qZ2#2#1#0(3(2/sentZox30$5$0$\
7$4$6(4/rcmd_ivspnubaWE0$5$0$7$4$6(4/scxrzbyqhbh~ycgZuho10$5$0$7$4$6(4/XpYoimvboY40$5$0$7$4$6(4/Y\
pyrctYqicWe10$5$0$7$4$6(4/X_XYlYYviilxf10$5$0$7$4$6(4/WXwgyZwXf43$j1/$X9#0(1/$1/$u6$Wf5#2#1#0(3$n\
g5#2#1#0(3(2/joaf_lpiZt43$j1/$X9#0(1/$1/$u6$Wf5#2#1#0(3$ng5#2#1#0(3(2/sentZox33$~2/$~3#0(1/$bB#1#\
0(2/$g2#2#1$nD#2#1#0(3(3/nsfkiwkwyahdfffXl10$5$0$7$4$6(4/paveudsfwcbYezjueuXsqoxbomsstsrA0$5$0$7$\
4$6(4/Zs_oWekidhxytcWvyZqYhez~fbtmcmhtjqwxwgilzuqqpafcpvlepcqapbziZse_eWivrrrevtsy_j_hYlvnfmkZzqf\
beajco_WzYYgax20$5$0$7$4$6(4/WzyafmYyygyE0$5$0$7$4$6(4/yksqtdmsrf20$5$0$7$4$6(4/xYwYaxvw50$5$0$7$\
4$6(4/crrz_vXhd_XjvgldxyXnlhgwlqWdduj~fqlio~~oqXnaagoXyiaiWXpkpqqgcif~40$5$0$7$4$6(4/Xb~svrasnw_n\
vqykxddpmv~ymb~ukR0$5$0$7$4$6(4/cegfjfmrklbrerctf__hcq__~yyeez~g~nhiaamhwnvqn_xghpld~uYwwopgWhYys\
zXXYWfYvfwYx_essdlojnr~hutecwznlskwau_zbdqheV0$5$0$7$4$6(4/nWewjZa__ffsiwcgWyecctysZybb~fuwq~wcmc\
rYZbrhaXqovXWYb~Wdudvczgiid~L0$5$0$7$4$6(4/dlhqwafXfzilxjmricawaldgswrhpwdZjycxhez~lZZsskbcbaadcn\
l20$5$0$7$4$6(4/jwxcjvZpYashWjbjwYdyidpb_hk~gzzWpkyrbzH0$5$0$7$4$6(4/abytY_o_amse~vuzquigvoXyidyZ\
wXa90$5$0$7$4$6(4/agXlpxtkjtbyexsgxs_fvrnbtdoxgufXlpnwkbqe~klotvqncwG0$5$0$7$4$6(4/xalifoydus~30$\
5$0$7$4$6(4/dehrZileWnxX60$5$0$7$4$6(4/awmbrqslmkx30$5$0$7$4$6(4/WxlZbYxeYyccnjl60$5$0$7$4$6(4/lu\
hygnrncnjncsozvrnXiwjhtK0$5$0$7$4$6(4/Ypmn~gqjlZxuYkwWhecprgXWcWqYnwlXgeYmL0$5$0$7$4$6(4/ep~rqZok\
v__g~S0$5$0$7$4$6(4/fehxeqwWvffuxqzWjwWqeissk~ybndlm~dqexbbxzWZebjjowubovipbhdzpiWWF0$5$0$7$4$6(4\
/wlnrWdy~furtmhe10$5$0$7$4$6(4/~yldq~hfmj~Q0$5$0$7$4$6(4/xjxjozsj~ZtYY40$5$0$7$4$6(4/Wj_mohv~hZYY\
z70$5$0$7$4$6(4/hlxjkfuhkbznmWv_veaZdWxp~oe__kakbpblyd60$5$0$7$4$6(4/hY~wuavspjdxu_cm20$5$0$7$4$6\
(4/gwlYyxp_msqy50$5$0$7$4$6(4/hmZrvrwWeN2$~2/$qT#0(1/$X3#1#0(2/wYvWmqidoa10$5$0$7$4$6(4/exckfapY1\
8$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$0/$mX1#4#3#2#1#0(5/$d4#5#4#3#2#1#0(6/$s3$n2#6#5#4#3#2#1(6(1/$X3\
$bP#7#6#5#4#3#2$lB$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#1#0(4(7$mH$n2#7#6#5#4#3#2(6$zR#7#6#5#4#\
3#2(6$yR#7#6#5#4#3#2(6$~4#7#6#5#4(4$hR#7#6#5#4#3#2$nB$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1$lB$d\
4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#1#0(4(3(7$a9$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1$lB$d4#7\
#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#1#0(4(3(6(2/nYqd_pbdZms20$5$0$7$4$6(4/sYlae~nzmyruYaP0$5$0$7$4\
$6(4/hybZpqXYXfY10$5$0$7$4$6(4/i_nfw~nnqWasqhvfih10$5$0$7$4$6(4/jqfihhYdsqpdosm_fXmisW20$5$0$7$4$\
6(4/gurh~hdpphb_90$5$0$7$4$6(4/ephbZogshznkubsC0$5$0$7$4$6(4/Ytl~zxWbfbizcx20$5$0$7$4$6(4/cviuroj\
cwvam~oqt20$5$0$7$4$6(4/qdhhlzge_A0$5$0$7$4$6(4/alsfYfpWwtxp10$5$0$7$4$6(4/lY~w~lZitfzkiaus20$5$0\
$7$4$6(4/asw_fxsxgA0$U/Xfa~Wnxyycn_apq~ckghdx_wW~32$~2/$~3#0(1/$X3#1$c3#1#0(2(2/cinfvmzeYdjofjzv1\
3$~2/$~2/$~3#0(1/$X3#2#2|$tV#2#2#2^#2$c3#2#1(2^(3(2/bcwwnakhy22$~2/$~3#0(1/$X3#1$c3#1#0(2(2/smknd\
yahbdbziodogqH2$~2/$~3#0(1/$X3#1$c3#1#0(2(2/gaqz~Xxvfjlts_22$~2/$~3#0(1/$X3#1$c3#1#0(2(2/Yelfdsxc\
vsrE0$l1/Ymjfoxxc20$5$0$7$4$6(4/d_y~ewYnWjfjb_YsxG0$5$0$7$4$6(4/zsW~nyuZgWkonfxi~zfcjoopa30$5$0$7\
$4$6(4/v_Ydzjr~gtfzpb70$5$0$7$4$6(4/_us_WibZfxrnvgtmppliuemXXsspA0$5$0$7$4$6(4/oofzhbdWWhqefgnjgG\
0$5$0$7$4$6(4/djYfhsbZhkbzinjubnzufoirpO0$5$0$7$4$6(4/b~jsc_ugZrZwozhfxwYd40$5$0$7$4$6(4/qbrWYe82\
$q4/$gM#0(1/$jG#1#0(2/islWZxzXtjns~qXtgrt10$l1/Wo_q~cif50$U/aWpegta20$U/uendzjxrkcsniznp20$l1/bbk\
Ysh_eegljxwjxdWaxW10$l1/soq_zri~ypeqaw70$U/q_irtdpmnewhuWlWxvmzyywfccT0$l1/juxyX50$U/nmuc~x~jhadX\
oyjz_hZdhfK0$U/nWZ~ngovkpZwtnp40$l1/aW_zXekrcjj10$5$0$7$4$6(4/bYfixnsszWWjaiz~vA0$U/qsrgflazih90$\
l1/iXeymblv10$U/tagZdW_idlrcrpc_sbpgZWgxgY__c_lbuo30$U/rnpmWmiuvzZYA0$U/wvkWxW_ktlWZ10$U/WsqezptW\
sdpvrrdlgdpZ_kugudaXaayxbybtcgdK0$U/eovqzf_dtuw~fjwtqyokmaWbhF0$U/klfzvjmlspjG0$U/gdYjnpsepisZQ0$\
U/exnuYwZemkyH0$U/~yzhophvxsv_Xis_thbihajb40$U/ZnmWZcdXnfvx~ny50$U/_klkirpgWlvlbp80$l1/bxzaZrt10$\
5$0$7$4$6(4/eb~jdXb_n50$5$0$7$4$6(4/fpXeXyveZ60$5$0$7$4$6(4/hlcYprfiZdoY80$5$0$7$4$6(4/grbmhhuntv\
vz10$5$0$7$4$6(4/Wbaoxtfvxywox90$5$0$7$4$6(4/kWofsuthYkm10$5$0$7$4$6(4/aevmfsfmmwYvapaekdoYchXwd_\
_ZrwXqzo10$5$0$7$4$6(4/joYbxdyuswncrkwaczeeldziZqkF0$5$0$7$4$6(4/lsuryethdYZ~xwlnwlnnfnfnaq10$5$0\
$7$4$6(4/daa_viaskmrsussujgZjzYbkcZraslrhkN0$5$0$7$4$6(4/jagtWesfaWnkaifkpmzo30$5$0$7$4$6(4/suhxz\
awbtqXC0$5$0$7$4$6(4/iW_sZqtW10$U/_Zlbvycze30$U/tllXyfhvJ0$5$h1$c5$q5$r5(4/exzejhY22$1/$tJ$C#0(1(\
1/$g2$z2#1#0(2$_2#1#0(2$f~3#1#0(2(3/YkWbcR2$WF/$fr1#0(1/$ak1$oj5#1$tk1#1$~w6#1#0(2(2(2$_j5#1#0(2(\
2/dofzmjag_~u~qzYoavikdYyv12$ZC/$mK#0(1/$xF$iR#1$dc1#1$zm1#1#0(2(2(2$sb1#1#0(2(2/YkWbcR2$ZC/$mK#0\
(1/$xF#1#0(2/h_tZlmox10$U/kWkYZXjZtafYO1$YA/$aS#0#1$0||$eu9#0#0#1$0|^#0$du9#1#1$0^#1$~6^(3^(3(2/q\
X92$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/xkXjlyxolYXr30$l1/njrlfyu_Xu10$5$h1$c5$q5$\
r5(4/tabh_ppwxblba40$5$0$7$4$6(4/ZiyybXqcqM0$X3$~V$h1$c5$q5$r5$h1$a3$h1$fG(2$Y6$h1$nP$eP(3$mP$h1$\
a3$h1$fG(2$q5$r5(4(8$c3$~V$h1$c5$q5$r5$h1$a3$h1$fG(2$Y6$h1$nP$eP(3$mP$h1$a3$h1$fG(2$q5$r5(4(8$ym1\
$h1$c5$q5$r5$h1$c5$Y6$h1$nP$eP(3$mP$h1$a3$h1$fG(2$q5$r5(4(8(2(2/iWvxxxcjopvdw~YoylvYiYsifa10$5$0$\
7$4$6(4/surXx_lga_iiZajwusbnmdyZjqYn10$5$0$7$4$6(4/kzduhB0$5$0$7$4$6(4/XlvgarljgdaWfgmzpeqWW10$5$\
0$7$4$6(4/lYofkYfqfvdqWiYWF0$5$0$7$4$6(4/ycbqhupy10$5$0$7$4$6(4/YnujuydaN3$j1/$i8#0(1/$XK#1$e3#1$\
p7#1#0(2(2(2/$u6$s9#2$XK#2$A#2$W2#2#1(2(2(2$bA#2$W2#2#1(2(2#0(4$_X2#2#1#0(3(2/ZmZ_mZ~43$j1/$i8#0(\
1/$XK#1$e3#1$p7#1#0(2(2(2/$u6$s9#2$XK#2$A#2$W2#2#1(2(2(2$bA#2$W2#2#1(2(2#0(4$_X2#2#1#0(3(2/qijnjl\
YbcYtWyakjov50$5$0$7$4$6(4/wovzoatYmklczg10$5$0$7$4$6(4/Wncuprmzc20$l1/qpbndpkrearyfXly~zejWlXnzm\
osczrq~Zln~zx~zwjdsgrajmsfW_C0$g2$3$q3$p3(3/gWYrpYtazpxwzYiy~sgnkatkfF0$5$0$7$4$6(4/dYvfnjkikqewz\
WqgladD0$5$0$7$4$6(4/YwalYlhduxkporhxlsaq~u70$5$0$7$4$6(4/~oybyixrdifaXgmM0$5$0$7$4$6(4/WzgbZ_Wkh\
cboh50$5$0$7$4$6(4/eroWpihZkcdlikpt70$5$0$7$4$6(4/grnqsggwzbvd~w10$5$0$7$4$6(4/glxvniquxtezx10$g2\
$3$q3$p3(3/kmn_a_uvXjqyen10$U/exwqWcpapkYzpyztnlymWxkZtZadhbwnijkZdsquj__xxqjWabqsmggtp~_zy_uhWyk\
taycWZewfpftcW_rpaZtWvxh_yXZixgzogxrxltWavrr_Zy~ga50$U/_wjWctwaodedgr~onWZmjiehygnsczxhglylyrohkm\
wdYkaiqgYqbqyklgabnlh~qWqdWXxzkyXdhpbhYuahxipolfikXvtxegdWh~jsigywcgftuwlseeYiWbofu_YitF0$U/ezgYs\
~ryyz_zgraghYoctwpgkyzv~stth_cphwsfzni_mdmxsp_gldxbgmmqlbqpgvcmb_wYyyezhq~Y_mxsxcvhwX_bi~afaiXltj\
_opawYroghfiks~mdnqrsvwZY_tqA0$U/YjvfukfqezYxekcbpjssXsmZhtnYivc~wrogsihpyr~hvhayampqbXvmhpivXxdW\
Yap_bl_onYofdhYest~egurkljpwlhfogfxvYnochqcjfepaleauyh_zfgZwiblsoC0$5$0$7$4$6(4/ckuYy60$5$0$7$4$6\
(4/uYfwxokocYedbl_R0$5$0$7$4$6(4/gfzrskoswlWcZ20$5$0$7$4$6(4/XXhZ_ku_ZueuyWa_yWwg_40$5$0$7$4$6(4/\
~ucxben_rldzzkbi_pYoijl_R0$5$0$7$4$6(4/kwcZovWX_lxXtvZllXjWw20$5$0$7$4$6(4/fn~zvwuxb60$l1/mphqiga\
b~XbntwZWerZmeohYe_w~10$l1/npbvXazxzXdzjoYawgcwv~Zvxlr_gidzdnpwj_i~anp_fnhdtqZ~aerm_zXmftjclxbX62\
$j1/$i8#0(1/$u6#1#0(2/wusyaWI0$U/gzYay_hoWaaxskobcdrsWZybqvZzw10$l1/~ZWyyE0$U/ramwhgXnhYZtsjev90$\
U/hzjeybwjeZchoXziovgitnkoxdG0$U/fZdwaeZWYWYnYvqhk_ujt~jlsk90$U/hlbafeiztlYtXzpvbahpYljM0$l1/peql\
e_ayqX~vZo_roiuzavebb70$l1/gjvnnjs__lvpvcZzubkjtreXitqecmaeydeoq~10$l1/gZZulmwWwkvpvcZzubkjtreXit\
qecmaeydeoq~10$U/bWvnxzzkhdz62$j1/$i8#0(1/$u6#1#0(2/lovbhZiqizomeevfphtlber30$5$0$7$4$6(4/Ycurajb\
kanXhqXvbhqmk~egqlnR0$5$0$7$4$6(4/wspyjrqWqnqwjK0$U/albfZ_wqXl40$U/arZpdtyXeig20$U/wYuWxnmagWG0$U\
/aWpkbxyletednf50$5$0$7$4$6(4/upptnXtkjoshr80$5$0$7$4$6(4/ktjveeqnXZgpdgdO0$5$0$7$4$6(4/hdnj_~df~\
YvskpkT0$5$0$7$4$6(4/XZlhlrhqqxg~ZwD0$5$0$7$4$6(4/pWvXoiq_qc33$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2\
#1#0(2(2(2(2(2/$g2#2#1#0(3/uuh_s_bYqsXdsqtniZXeaY93$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(\
2(2/$g2#2#1#0(3/titagwtynvhbejpj12$~2/$~3#0(1/$X3$l~3#1$_1#1$v2#1$b2#1#0(2(2(2(2$w~3#1$c3#1#0(2(2\
(2/hcvpsYhbecbxpylQ2$~2/$~3#0(1/$X3$l~3#1$qU#1$a3#1$s2#1#0(2(2(2(2$w~3#1$c3#1#0(2(2(2/fqliajkaYrc\
B0$5$0$7$4$6(4/xyinlshpkhzpP6$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/\
$s3#4(1/$X3$kM#5#4#3#2#1#0(6$mH#5#4#3#2#1#0(6(2/gcrgqZsdq10$5$0$7$4$6(4/xrvq~10$5$0$7$4$6(4/Yjcsn\
hpwWnx~xose20$5$0$7$4$6(4/mlbjYXwy_Wazvrfbo30$5$0$7$4$6(4/tp~rs_vncyykYjeusYvftrhfogZs60$5$0$7$4$\
6(4/uwbydx~ibaZZcdkeiqpxqmbblfqaWnhejtdfsktzK0$5$0$7$4$6(4/uabykdpnmkxrxsb_t_Wjr10$5$0$7$4$6(4/wp\
bnbdlfxszrjbtWfXqyivfeufbfnuuogmtpgYsffzhwcZsozoffulnZ32$1/$tJ$C#0(1(1/$g2$~q2$z2#1#0(2$_2#1#0(2(\
2$Z3$z2#1#0(2$_2#1#0(2(2$pX1#1#0(2(3/qjraxpzhnx76$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(\
2/$_9/$ZP#3#2#1#0(4/$s3#4(1/$X3$kM#5#4#3#2#1#0(6$mH#5#4#3#2#1#0(6(2/bcwwnakhy23$~2/$~3#0(1/$uD#1$\
lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/aoZzhcenriais~j__ejXuop_z~uyu32$~2/$~3#0(1/$X3#1$c3#1\
#0(2(2/ph~vyr72$~2/$~3#0(1/$X3#1$c3#1#0(2(2/kdhaguD2$~2/$~3#0(1/$X3#1$c3#1#0(2(2/XYqlvxqnYjizrn_Z\
bn_ihhe22$~2/$~3#0(1/$X3#1$c3#1#0(2(2/em_vkebdmrvv52$~2/$~3#0(1/$X3#1$c3#1#0(2(2/Xsqycvhxuarbwbfl\
gxc32$~2/$~3#0(1/$X3#1$c3#1#0(2(2/mhZubWgzYvshifbmrs~fbkldG2$~2/$~3#0(1/$X3#1$c3#1#0(2(2/lwWxuYvh\
cqknzmC2$~2/$~3#0(1/$X3#1$c3#1#0(2(2/Zqvoytqh12$~2/$~3#0(1/$X3#1$c3#1#0(2(2/xqpqo~plncl~XfpA2$~2/\
$~3#0(1/$X3#1$c3#1#0(2(2/aabqpqkheoXt_mY20$5$0$7$4$6(4/a~jwyihzzefi~uepbhmgo~20$5$0$7$4$6(4/xizvx\
rkzefegtrdugw_zxxkhzI0$5$0$7$4$6(4/e_dnXlsfdnkglwswYe52$~2/$~3#0(1/$X3#1$c3#1#0(2(2/kergXaxqZvZ30\
$5$0$7$4$6(4/lalYdf20$5$0$7$4$6(4/qegXfckxuisWwu40$5$0$7$4$6(4/hyrbhzfwYwtpoip~rdyJ0$5$0$7$4$6(4/\
sqaubYcWi_x_xqhU0$5$0$7$4$6(4/njnsfYmXhqs~hsgcuic10$5$0$7$4$6(4/pjZvkmpzZ~xjwlnXsWncmqwyrkcvszkbm\
dhjvn_~mikYcdmqeWyznY_vtx_YlcqZwqxh_mkfteqothdYZ10$5$0$7$4$6(4/hlpcfYcgP0$g2$3$q3$p3(3/WkyYzczahX\
~iz~opj60$5$0$7$4$6(4/afxWgZdzyF0$5$0$7$4$6(4/_sbxmium~xaYvmamz20$5$0$7$4$6(4/c~awlaYywqWc10$5$0$\
7$4$6(4/Ysvemdi~mphxZfwzqrjWgkwtfikmWyisomfvx~cjuyglelgZpYzvswvB0$5$0$7$4$6(4/c_hgjeljcno~bscwovi\
dc_qg~xbWhqybXs_u30$5$0$7$4$6(4/afsbpvYrcqb10$5$0$7$4$6(4/sulzyfZunyn10$l1/frbjaolyWy~pkgYtwlX~ah\
Y_dfiA0$5$0$7$4$6(4/fnlXwiS0$5$0$7$4$6(4/er_sfvfzkmhmaZnpxaejsur42$~2/$~3#0(1/$X3$c2#1#0(2$_7#1#0\
(2(2/amukq_J2$~2/$~3#0(1/$X3$c2#1#0(2$_7#1#0(2(2/lqa~os_42$~2/$~3#0(1/$X3$c2#1#0(2$_7#1#0(2(2/lsb\
lYyE0$5$0$7$4$6(4/chkpptkm_wF0$5$0$7$4$6(4/axvghkwuanzvauO0$5$0$7$4$6(4/XlbltbwsepycoowflYtyWqji_\
30$5$0$7$4$6(4/uith_aeyjcWkriG0$5$0$7$4$6(4/lZjzlqzs_mYcmgyntuF0$5$0$7$4$6(4/nhl~fbbi~av~U0$5$0$7\
$4$6(4/bkongm_zb50$5$0$7$4$6(4/Wclm~dWzjtkkre70$5$0$7$4$6(4/YuWXtdfhhY20$5$0$7$4$6(4/WZuqbm_qz~bx\
pvrik_bki~ksfzkofaxazd50$5$0$7$4$6(4/jvZlycmb20$5$0$7$4$6(4/ljxuZqbmnhYeYh_I0$5$0$7$4$6(4/mZbucpX\
lqs~x30$5$0$7$4$6(4/jddWeWcslYoybXiocmh_Z30$5$0$7$4$6(4/nphatxsYelamlbagddyZubhjvpmjml~k_fwr_10$5\
$0$7$4$6(4/lbpZrazW~N0$5$0$7$4$6(4/bvc~q_Yi10$U/_gcgizldWrpxzb90$5$0$7$4$6(4/~wzrnhnXzQ0$5$0$7$4$\
6(4/drWof_yhr~qzc10$U/XhfebkbiwWaq~qccheiqlbbYsfi_X_rbZlrwonpWtserueiwcgqytgolwpgemX_dXpnmexlfroz\
uYlr20$U/iXmgteshsizewcdkdX82$j1/$i8#0(1/$u6$J#1$e3#1$p7#1#0(2(2(2$tb1#1#0(2(2/tofieffqY10$U/rq~a\
rutyWeXG0$5$0$7$4$6(4/on~oiyr_fnvn70$5$0$7$4$6(4/_exdaZmjhlgjzdqwXc__abWeXgfoWdqoepoithcWsh~Wikel\
~npXwkWoh~dchZc~XlnZe__ybigXqcZc60$5$0$7$4$6(4/jyXgy_py~bWtc10$5$0$7$4$6(4/v_octrhpvyvuh40$5$0$7$\
4$6(4/kW_YuoeYgdb_oumfjrhoeppgk~d32$j1/$i8#0(1/$u6#1#0(2/Ykstcqdbxzki~aXZ50$U/ehnmviq12$j1/$i8#0(\
1/$u6#1#0(2/lgtcYpopdikw52$j1/$i8#0(1/$u6#1#0(2/Zclama_plsz~_aXZ50$5$h1$c5$q5$r5(4/rijslqoukXvWza\
zXv70$U/YX~avqXdt_fleyr70$l1/ZgXsyxjfwu_sv~30$U/d~gcigtY_80$U/diXehootWzunocvipqbaxeipakc10$5$0$7\
$4$6(4/oafXiYxhectksXoe_ap~~YfdXlryfyniaunsehjqozhdWb10$5$0$7$4$6(4/guZqjqZxA0$5$0$7$4$6(4/wwyXWh\
~y_azzvkdecN0$5$0$7$4$6(4/pbrwXmquzA0$5$0$7$4$6(4/d_xxbtWXcrogcZX~50$5$0$7$4$6(4/kskamoZjsn_Wi_im\
20$5$0$7$4$6(4/vqwlvexcZghW~as~gbooapdaudwzntn40$5$0$7$4$6(4/nrtp~cYxWavj20$5$0$7$4$6(4/yuWvfZine\
eaWhH0$g2$3$q3$p3(3/WYvi_Yd30$g2$3$q3$p3(3/qmzxgetG0$g2$3$q3$p3(3/dojuwalybZxgpsliC0$5$0$7$4$6(4/\
ao_vgXcXiWakj10$g2$3$q3$p3(3/nmZvun_lZq_oA0$5$0$7$4$6(4/aelfYgfrzhB0$5$0$7$4$6(4/fgiptxZcdyWvG0$5\
$0$7$4$6(4/rs~zgbanlt90$5$0$7$4$6(4/weinlakYxZpyoR0$5$0$7$4$6(4/ZzaYashvYfW~h~dnWR0$5$0$7$4$6(4/Z\
wstXygmuiz10$5$0$7$4$6(4/~uwailqz~xciftkoZdc90$5$0$7$4$6(4/_kcjpyansdaxWzlXjzy~jso80$5$0$7$4$6(4/\
btjneqXdZ~~rg90$5$0$7$4$6(4/lslhakudK0$5$0$7$4$6(4/ZhrnspXnd~pkjri20$5$0$7$4$6(4/~mxfYfZnadZ10$5$\
0$7$4$6(4/zWrvvXmybcwbjYcZXmoeyiowkod70$5$0$7$4$6(4/xmurwtqYgYqWdr30$5$0$7$4$6(4/hWybvlcfz_Yperrc\
qyYXv~femiojyrn~nwohigbcca~rwiea10$5$0$7$4$6(4/rWudWxfmzom~c_mZezjZddp10$5$0$7$4$6(4/ouhccq~ihhzf\
mW50$5$0$7$4$6(4/qYkslbmuvYylriyffiZjWXkzi20$U/marjbgxtlpyYx~ZqB0$U/vsqdqqroertohqspsg10$U/encozt\
Xsikzrdib90$U/mizh__zkeesXb10$5$0$7$4$6(4/vwcykrwmri_zoqhnzdE0$5$0$7$4$6(4/nmkZcp_mzxuyuuyz~ZZ~_v\
_xllbv_nZWayoc10$5$0$7$4$6(4/btwaXmZzcbth20$5$0$7$4$6(4/XyxbyidwZauqpYlZcbYnivbx50$5$0$7$4$6(4/dk\
ovnvuwhgaoiuvji50$5$0$7$4$6(4/eqfhbajmule10$5$0$7$4$6(4/tyie~auZ~yZfmxx80$5$0$7$4$6(4/Yhefwr_htaq\
gzH0$5$0$7$4$6(4/ar~vbauiYugebglzjkmhmct20$5$0$7$4$6(4/aulirtYstfbtpppYrtX~YkczzlpgsdtgWWhcgo40$5\
$0$7$4$6(4/huacjmykfulcquXdgsqrvYqWr~wF0$5$0$7$4$6(4/jdvXmnlwshuuuxeuts_oo__d~jfA0$5$0$7$4$6(4/WX\
qorppts_u~kXxzplf14$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2\
(3/$aB#3#2#1#0(4/gmjwolv_xYj34$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#\
2#0(2(2(2(2(3/$aB#3#2#1#0(4/YzycXdlargrneroewee34$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2\
$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/~XuwiwV4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1\
(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/pYaZrpbua_iqgWbZbYYvk~geizgrlcolcdXK4$j1/$X9\
#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/eYkdpuvwZ\
YrY~mqtyYwafpwcmpgsxtvqdngZatxXuj_nrV4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$\
W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/fqutqo~guWYhparprtdcz_ctsadmcXgltYzbT4$j1/$X9#0(1/$XA#1(1/$yA\
#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/epfn~u~hwxpe~n~XfyuaeoZva\
g24$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4\
/fldcZYZhG4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3\
#2#1#0(4/hlZshpzjoYsnegYfypzacZ_uag24$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W\
3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/ahkiZvpdcXdwacvzm_yexghXmYthbD4$WF/$vg1#0(1/$rp1#1(1/$op1#2$tk\
1#2$co1#2$cn1#2#1(2(2(2$qq1#2$qp1#2$Wp1#2$~q1#2#0(2(2(2(2(3/$uq1#3#2#1#0(4/gZouesO4$WF/$vg1#0(1/$\
rp1#1(1/$op1#2$tk1#2$co1#2$cn1#2#1(2(2(2$qq1#2$qp1#2$Wp1#2$~q1#2#0(2(2(2(2(3/$uq1#3#2#1#0(4/hhbum\
YjY54$WF/$vg1#0(1/$rp1#1(1/$op1#2$tk1#2$co1#2$cn1#2#1(2(2(2$qq1#2$qp1#2$Wp1#2$~q1#2#0(2(2(2(2(3/$\
uq1#3#2#1#0(4/oenYuzacdZyulqeqvXYC4$WF/$vg1#0(1/$rp1#1(1/$op1#2$tk1#2$co1#2$cn1#2#1(2(2(2$qq1#2$q\
p1#2$Wp1#2$~q1#2#0(2(2(2(2(3/$uq1#3#2#1#0(4/iegfytZcWXW~qlsd90$5$0$7$4$6(4/ZechuWifiau10$5$0$7$4$\
6(4/jyWvgvnkwvvn20$5$0$7$4$6(4/ZWYrpWcztssw30$U/sarxnnZev_30$U/gXxlWsWyZkjhbs40$5$0$7$4$6(4/Zjvyo\
w22$oi6/$of7#0(1/$knA#1$sf7#1#0(2(2/lwWpmsM2$ZC/$mK#0(1/$xF#1#0(2/tsWYwqwpk~fy~pD2$ZC/$mK#0(1/$xF\
#1#0(2/tYZuftpcvlmhD2$kG/$yH#0(1/$eI#1#0(2/ZsqvnlR2$ZC/$mK#0(1/$xF#1#0(2/XicnmfoXjukfex_w_n~20$5$\
0$7$4$6(4/ryn~cuqedqyvxevaxjwjyJ0$5$0$7$4$6(4/Xmtllrqs~by~oxrwkzasmXeuafK0$5$0$7$4$6(4/bY_~cocvZj\
yzpbydnmdtyxysdvwfmv60$g2$3$q3$p3(3/XwctYqytvZb90$g2$3$q3$p3(3/qamdtserdvcv_klztkjhqhaq_vnC0$g2$3\
$q3$p3(3/cebvtzvlZZkqhvlsscibmbpxkgiY30$5$0$7$4$6(4/XaZcacqijqslm~bfg~ewih_Wesktw~wXk~jgmeqkzutmx\
a10$5$0$7$4$6(4/~eicyuxXdi__xYA0$5$0$7$4$6(4/wcWoeYaycncquWfozljWWghYlapY60$5$0$7$4$6(4/lqqokwssd\
XlxbjloxytoYeamccjzB0$5$0$7$4$6(4/akWqhkZvyyaykhN0$5$0$7$4$6(4/sjj~vZG2$YA/$ig3#0(1/$zh3#1$pF#1$i\
X3#1$lg3#1#0(2(2(2$jg3#1#0(2(3/wwivujjYjqM2$YA/$ig3#0(1/$zh3#1$pF#1$iX3#1$lg3#1#0(2(2(2$jg3#1#0(2\
(3/jh~XO0$U/nuZwkd10$U/wqtdoV0$U/_c~~xckkbzbsfbXWjtlZkdxgxneWnwlD0$5$0$7$4$6(4/cmkcZsXfX10$l1/oYZ\
fnzWej~ppqi40$l1/df_kktt12$j1/$i8#0(1/$u6$J#1$A#1$W2#1#0(2(2(2$tb1#1#0(2(2/a_to~l62$j1/$i8#0(1/$u\
6$J#1$A#1$W2#1#0(2(2(2$tb1#1#0(2(2/aermjdo_oga12$YA/$xX1#0(1/$aS#1#0(2/WiyswYgYpepbvjbu10$g2$3$q3\
$p3(3/qmZkfr_hrlcfqsZg30$g2$3$q3$p3(3/xwyoxXachmxeg52$kG/$yH#0(1/$eI#1#0(2/ueXZvtisxplWbxl_pYjYzb\
ota72$kG/$yH#0(1/$eI#1#0(2/iwxelj62$kG/$yH#0(1/$eI#1#0(2/qaW~ovO2$kG/$yH#0(1/$eI#1#0(2/muaWmgyyoy\
csvXuYfsnoilgpzikjllzqhutpjmhrunuZ_ZWvbWmYkstaav62$kG/$yH#0(1/$eI#1#0(2/vwXoqnXmvA2$kG/$yH#0(1/$e\
I#1#0(2/tofieffqY10$5$0$7$4$6(4/aazxdcrqm30$5$0$7$4$6(4/fldoromeavylG0$5$0$7$4$6(4/a_to~l62$j1/$t\
Y1#0(1/$u6#1$~F#1$tC#1#0(2(2(2/uqwlvWiwtfcicads80$5$0$7$4$6(4/btYuvvY_uv~pochtWWit10$5$0$7$4$6(4/\
WXww_ZmettmYqWWeysq~nufp~l30$U/ZyxusymZg__thbZrqsWjX30$U/fzbuvvlZ~ipjbnsi70$U/YslgwkS0$U/sZddZWtn\
30$U/uynZigYwa_p_g_bZik~20$U/YfuamcdfyyWbgdbtbbcckmceoO0$U/csql~hqvbugqrXttoaooyJ0$U/~ZexpdZbJ0$U\
/~ZexmdWbJ0$U/vesujzYZpiswiuZsmWhksXbicnfjYqniyI0$U/ncxynE0$U/fkdytwexxY20$U/guxvqjasrbZzjtavj70$\
U/k_zxsqqaD0$U/hYluZaur20$U/~WbmxsZZqvpd30$U/lywxfgqdlkuznr~YC0$U/wabxgnoynb50$5$0$7$4$6(4/wusxyd\
hmpmo~vXfeqZWiisZ10$5$0$7$4$6(4/ZX~nlnnyZngqY_gck50$5$0$7$4$6(4/eYvwpxnbYoxsscY20$5$0$7$4$6(4/php\
W~nj20$5$0$7$4$6(4/hiYxzwdqlgisWD0$U/dmZtc~lwiB0$5$0$7$4$6(4/hlrivnucW30$5$0$7$4$6(4/nWpmWqf10$l1\
/wrpahnw_plWd50$5$0$7$4$6(4/fltblWknXoK0$l1/wrpahfwzehisgX10$U/fp~zdXyZ__uZwrxbhW_s_ynccbrcvuXnpr\
zG0$l1/ux~ocZ~jkiWWh20$5$0$7$4$6(4/c~qYvjZqqznm31$YP/$X3$i4#0(1$c3$i4#0(1$tH#0(1(2(2/amukq_J0$5$0\
$7$4$6(4/w_d~ylpYzn~WyXYompfwsZ~Xoxu30$5$0$7$4$6(4/aWkuybcesjuer10$5$0$7$4$6(4/hdjknioZY10$5$0$7$\
4$6(4/qnzoii_Yr50$5$0$7$4$6(4/x_jlozgzfbWakfgiR0$5$0$7$4$6(4/loac~npx~elpWpxzbelqvwWckZWzposgvjjj\
80$5$0$7$4$6(4/YqlhyXsqujwWpkl_qbsgcYbWcyb10$5$0$7$4$6(4/wwsnjuzhwddqvO0$5$0$7$4$6(4/zwjq~pwzebgc\
10$5$0$7$4$6(4/ZxjZrgf~sZkjnryiWhiYk20$5$0$7$4$6(4/WZxfmWvWwwrZ_bhnra~kusocwrYri80$5$0$7$4$6(4/sa\
klmwtplpjvxgmab12$1/$tJ$C#0(1(1/$g2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2$pX1#1#0(2(3/gsljgqXX_WYiZw80$\
5$0$7$4$6(4/ieWwWvtfZgyw11$_9/$g2$h2$B$1$1$C#0(1^#0(3$a2#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3\
$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f\
1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$\
1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$a2#0(1(\
2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(\
2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$iF$B$1$1$C#0(1^#0(3$a2#0(1\
(2(2$zC$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(\
1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$\
a2#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$a2#0(1(2(3/jkzrfU0$5$0$7$4$6(4/tsrp~rfvZM0$5$0$7$4$6(4/ecxv~w_hy\
10$5$0$7$4$6(4/Yj~lwi~czYqsWwB0$5$0$7$4$6(4/anposuR0$5$0$7$4$6(4/zkhfvwW~hapZ10$5$0$7$4$6(4/WlZ_t\
mwfio20$5$0$7$4$6(4/ZfcortoB0$5$0$7$4$6(4/fxfepklaeYcj50$5$0$7$4$6(4/fnnZijqlna10$5$0$7$4$6(4/apm\
wmqV0$5$0$7$4$6(4/gzfXwYseu30$5$0$7$4$6(4/bvgssYw20$5$0$7$4$6(4/_gighiatC0$5$0$7$4$6(4/qabcufbWG0\
$5$0$7$4$6(4/WpzpdyWjksoy70$5$0$7$4$6(4/qsWx~sO6$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2\
/$_9/$ZP#3#2#1#0(4/$s3#4(1/$X3$kM#5#4#3#2#1#0(6$mH#5#4#3#2#1#0(6(2/xenrbbpnhodf_ztyhsA6$~2/$~3#0(\
1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$s3#4(1/$X3$kM#5#4#3#2#1#0(6$mH#5#4#3#2\
#1#0(6(2/jkugyyZyi36$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$s3#4(1/$\
X3$kM#5#4#3#2#1#0(6$mH#5#4#3#2#1#0(6(2/pYwubZWeseqtoxg80$5$0$7$4$6(4/zcbiYnojtcyspXXaiscxjut_k60$\
5$0$7$4$6(4/oaqguqbp10$5$0$7$4$6(4/Ytwdrbky_Wqbpz_wytWprjqjgawy10$5$0$7$4$6(4/geXayq10$5$0$7$4$6(\
4/pY~pae10$5$0$7$4$6(4/cesejcG0$5$0$7$4$6(4/kgbjWismdgu40$5$0$7$4$6(4/~aapZ_wsobnkR0$5$0$7$4$6(4/\
WbuovgeiYeetsiZihE3$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/YimYu_umZwZfghXpggcarU2$~2/$~3#0(1/\
$X3$c2#1#0(2$_7#1#0(2(2/oZlramae_A0$5$0$7$4$6(4/eZgXtrZlg_oa30$g2$3$q3$p3(3/gcxYkXftujzlluZusngbX\
vaawzZtjnq40$g2$3$q3$p3(3/fcvtvpZWkte__upqmm~ltpepujpmzfdmgjts30$5$0$7$4$6(4/zWuZncaudasQ0$5$0$7$\
4$6(4/Xl~ZvaXey_YWG0$U/iuvhfiumemrYeaeeoyzkvI0$5$0$7$4$6(4/aumvkfbfYexcgzpXfxarYqX70$5$0$7$4$6(4/\
XiWXbpWagWXshmv_spcns10$5$0$7$4$6(4/mYqvaZpWouweic~Zz~iYwnV0$5$0$7$4$6(4/leWmzzbkp~agcpI0$5$0$7$4\
$6(4/kYeWxcjsdizkZ~ymmxC0$5$0$7$4$6(4/bYfjevusdhoYx~q90$5$0$7$4$6(4/knXlcaA0$5$0$7$4$6(4/iqaxXWkw\
pwctbacB0$5$0$7$4$6(4/~kptqu~lYYtcXjzjxx50$5$0$7$4$6(4/atlgvszbyjgW_v~jcwdmv_q10$5$0$7$4$6(4/gXw_\
hqtgY70$5$0$7$4$6(4/iZWzfmM0$5$0$7$4$6(4/Zpbjmzios_WksgmhdcY~qiZtgicjWcohjXmxxyjrZxtzvbrZkWt~tidz\
s~Zzhyqxdus60$U/oqumhx_hw20$5$0$7$4$6(4/rkZjkkvihXbtk~43$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(\
3/wubXjuxY60$5$0$7$4$6(4/pecdctZv~tV0$5$0$7$4$6(4/bqfyles_jih~zmA0$5$0$7$4$6(4/_wlvvcyeYaprrjlcuE\
2$~2/$~3#0(1/$X3#1$c3#1#0(2(2/nyiowlwwanbi22$~2/$~3#0(1/$X3#1$c3#1#0(2(2/a_onn_flyL0$5$0$7$4$6(4/\
XziZbmocphkwtjsO0$5$0$7$4$6(4/zwdddamxhdtkn20$5$0$7$4$6(4/bffyyo_WrmprhZxgwZnwlY50$5$0$7$4$6(4/t_\
jltxxcn20$U/xjfyinYoz40$U/vnlwjdatssisqyaizoWdy10$U/mcblfo_lszrnvY~ptD0$U/hWfWamZjsXlz60$l1/qjxqZ\
btx20$U/jys_voet~ktspj_okXZXnsxWnu~xccgaojXakqhhadlcyuopclq60$U/YxaYsvsqdZc40$U/_ydvgspwjqyehgee_\
xzzrdsnjpbianaZluidup20$U/__t_wmXYvhe30$U/dnsledgiilXc~ba_cXbtmajqYveD0$l1/haamWckpmthcibO0$5$h1$\
c5$q5$r5(4/p_Ygwonkt10$5$h1$c5$q5$r5(4/aktl_XjhaB0$l1/muxYe_XbZjilhtzcwl50$l1/XfflyqlpXrx~pcbmqfl\
20$U/dtjrpcdwXU0$U/v_YfmmrglpheXjswvWl30$U/qsWdgvZarfXomcvexnjjZnXbu10$U/kcwck_hfbh_u20$U/giicuoj\
lhuwj~Y40$U/~gYZyWbcrazwqo_XksH0$5$h1$c5$q5$r5(4/hlhb~vZtgyZN0$5$h1$c5$q5$r5(4/jcafYwyzcsnmYmoaxc\
90$5$0$7$4$6(4/eWeyrpuzja20$5$0$7$4$6(4/ikYqWhprmd~cjwnjZsk60$U/ZYqkdvfYuwlm12$j1/$i8#0(1/$u6$Zn2\
#1(1$~k2$s7#1#0(3(2/umZmxxfpgbmaZ12$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/wwislsgk_i\
qitldqY_mtZY82$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/kke_ixxqbdZpsbpxj20$5$0$7$4$6(4\
/bwrmyoYZzoWjXpxC0$l1/qijfczhdjf60$l1/_qykbxdbmftukldmfYfiXC0$l1/hdtqZuZuqtq30$5$0$7$4$6(4/ogXj_u\
10$5$0$7$4$6(4/ZyywtX~dgc_vn10$5$0$7$4$6(4/npzwmhxdtWA0$5$0$7$4$6(4/YoezYiWZorP0$5$0$7$4$6(4/liYw\
dg__dcq80$5$0$7$4$6(4/yYgZoztliomnhYtvzzU0$5$0$7$4$6(4/aqvjd~ueboYdruXztfeq~10$5$0$7$4$6(4/ocbkak\
lD0$5$0$7$4$6(4/eZYflooq60$5$0$7$4$6(4/aeqfwrZbhnuYqugYuexjbkkb_lWlmyshlXdv20$5$0$7$4$6(4/enh~kyw\
ciaryH0$l1/hl~gmows_~jkzosvldqufyxcWcpphwx~h~t10$l1/zexdttgitXnksYWtxxy~e__sXyZ_ziq_xje60$l1/kphq\
mmslX_zkudegrrsWZba_iZ~Xvq~60$l1/jpbvvjWmfrifqqvZfdihekirx~lwilzidmnivfh10$l1/llXlXzdrq70$g2$3$q3\
$p3(3/kphqhjfcfsZ~Xrviwv~ldci_J0$l1/qnjydm~dmbxryaZbWweYamhrdZYmcqatazgiskYpcsgXdciombjvaygmtnWXa\
grjcvsuneomq_piWYumrYygwwkvje10$5$0$7$4$6(4/ca_fwcqmzgady62$ZC/$mK#0(1/$xF#1#0(2/uurgqoWoYYglpdav\
lhtC2$ZC/$mK#0(1/$xF#1#0(2/fov_rcevijt12$q4/$gM#0(1/$jG#1#0(2/lcWwxxojyL0$U/zXdkps~dF0$X3$XM$v7$v\
6$m1$1%0$q8%0(1(3(1$1(2$h1$qE(3$XE$h1$~I$v7$v6$m1$1%0$q8%0(1(3(1$1(2$1$u2$1$sC(2(3$sN$vI$v7$v6$m1\
$1%0$q8%0(1(3(1$1(2$1$e8(3(4(2/nmXbmxqXxi40$X3$XM$v7$v6$m1$1%0$q8%0(1(3(1$1(2$h1$c8$h1$sN(2(3$XE$\
h1$~I$v7$v6$m1$1%0$q8%0(1(3(1$1(2$1$u2$1$sC(2(3$sN$vI$v7$v6$m1$1%0$q8%0(1(3(1$1(2$1$e8(3(4(2/iwxe\
lj60$X3$XM$v7$v6$m1$1%0$q8%0(1(3(1$1(2$h1$qE(3$XE$h1$~I$v7$v6$m1$1%0$q8%0(1(3(1$1(2$1$u2$1$sC(2(3\
$sN$vI$v7$v6$m1$1%0$q8%0(1(3(1$1(2$1$e8(3(4(2/lsuavrvbehzqzW10$X3$XM$v7$v6$m1$1%0$q8%0(1(3(1$1(2$\
h1$c8$h1$sN(2(3$XE$h1$~I$v7$v6$m1$1%0$q8%0(1(3(1$1(2$1$u2$1$sC(2(3$sN$vI$v7$v6$m1$1%0$q8%0(1(3(1$\
1(2$1$e8(3(4(2/fky~bzZvgm10$5$0$7$4$6(4/Zvtgqkylqkuc_f~~sh60$U/WlpZrvmcfrmZoixeZangY~ZfYp~10$U/mc\
glyXtbmpebyataxZgcWmjtsahkn~zlurin~oa~pYmWkhzWmeubmfzYXnydchkqj40$U/bumeycmWmpy_jndqwhz~ZkYozdjhy\
hYn_ozjffgbqgtZgspztgzgmZgiXhhytr_fn30$U/oawvzuXZX_Wigrfykkrptg~kjifjXxwpXm_10$5$0$7$4$6(4/sWaard\
qYbwhtZoookegrW_Xtuqvfyspq20$5$0$7$4$6(4/xoliubtbsiuatE0$5$0$7$4$6(4/_oeYt~pd60$5$0$7$4$6(4/lj~pw\
_pmppowXlkkdj90$5$0$7$4$6(4/krdtp_b_bic_d16$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$_9/\
$ZP#3#2#1#0(4/$s3#4(1/$X3$kM#5#4#3#2#1#0(6$mH#5#4#3#2#1#0(6(2/dubcqg~qb26$~2/$~3#0(1/$uD#1$lA#1$u\
9#1$a3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$s3#4(1/$X3$kM#5#4#3#2#1#0(6$mH#5#4#3#2#1#0(6(2/l_jZb\
fxyQ6$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$s3#4(1/$X3$kM#5#4#3#2#1\
#0(6$mH#5#4#3#2#1#0(6(2/cktvdmzbvnl16$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#\
2#1#0(4/$s3#4(1/$X3$kM#5#4#3#2#1#0(6$mH#5#4#3#2#1#0(6(2/twmzbXZvB6$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#\
1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$s3#4(1/$X3$kM#5#4#3#2#1#0(6$mH#5#4#3#2#1#0(6(2/swwkjdXhmnxH\
6$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$s3#4(1/$X3$kM#5#4#3#2#1#0(6\
$mH#5#4#3#2#1#0(6(2/jgsn~W10$5$0$7$4$6(4/qltvvWbowvZx~vdk~x20$5$0$7$4$6(4/onbocaA5$~2/$~3#0(1/$uD\
#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$X3$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(\
2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$Za1#4$\
c3#4#3(2$lE#4#3#2#1#0(5(3(2/lpvobfmYqubofwqA0$5$0$7$4$6(4/vpja_cW_l_wbesywk~jtXvxxpuZbyxmWtWscckn\
wbYuwullX10$5$0$7$4$6(4/ynXkXzlqfcmWXsjlkiqtrkbxfxH0$5$0$7$4$6(4/qjxYfyxyup~WG0$5$0$7$4$6(4/xkdsu\
spehvlhsd_hwYE0$5$0$7$4$6(4/bp~zojpqm_uXhgx30$5$0$7$4$6(4/xp~jwhdfxod_x_fqzafh~Wsx_qWilZWzupnkwcX\
_qyYsxltrxnbanxcvrlebkcuqjXrpWhqwoivfnhfop_Xojtxtdn~WipgYlmsum10$5$0$7$4$6(4/bkc_sbfwZscYw~mb30$5\
$0$7$4$6(4/mnzzwaisykhtZXerbL0$5$0$7$4$6(4/lnlsiouZ_rirL0$5$0$7$4$6(4/bnbwy~yz~Y_xs~m~oqap80$5$0$\
7$4$6(4/qldZmcbhmohgzjzclF0$5$0$7$4$6(4/djumoefeplhuwpnwqgXm~M0$5$0$7$4$6(4/ayywphcbqM0$5$0$7$4$6\
(4/qljdipsghnc10$5$0$7$4$6(4/nndjcZZksup_~i20$5$0$7$4$6(4/~crxxneXmvZ10$5$0$7$4$6(4/nidhdcny30$5$\
0$7$4$6(4/sprtprqfhZfuZegeicyzronnsg_bkpfZgfrYnmzaujam21$_9/$g2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$~E$f1\
$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$\
1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#\
0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hD$f1$B$1$\
1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1\
^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$L#0(1(2$iF$B$1$1$C#0\
(1^#0(3$L#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1\
^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0\
(1^#0(3$L#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$L#0(1(2(3/uallYacprYWz~s20$5$0$7$4$6(4/anpzXeqo~o21$_9/$g\
2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$\
1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$\
1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$\
1$1$C#0(1^#0(3$L#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$\
1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$gF$f1$B$\
1$1$C#0(1^#0(3$L#0(1(2$iF$B$1$1$C#0(1^#0(3$L#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C\
#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0\
(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$L#0(1(2(3/yucb~balog11\
$_9/$g2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2\
$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f\
1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4\
$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z\
2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$gF\
$f1$B$1$1$C#0(1^#0(3$L#0(1(2$iF$B$1$1$C#0(1^#0(3$L#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B\
$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#\
0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$L#0(1(2(3/xwbZ__\
xjaz11$_9/$g2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L\
#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(\
2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2\
$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(\
2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(\
2(5$gF$f1$B$1$1$C#0(1^#0(3$L#0(1(2$iF$B$1$1$C#0(1^#0(3$L#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a\
3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$\
1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$L#0(1(2(3/\
Wwmhri_dfaYolld_vhjhM1$_9/$g2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$\
1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C\
#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0\
(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C\
#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C\
#0(1^#0(3$L#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$L#0(1(2$iF$B$1$1$C#0(1^#0(3$L#0(1(2(2$zC$f1$B$1$1$C#0(\
1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0\
(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(6$uH$B$1$1$C#0(1\
^#0(3$L#0(1(2(3/wqgkXdiwuvcy70$5$0$7$4$6(4/atpYjnh~xW90$5$0$7$4$6(4/bbxyxZpzbkbXmk10$5$0$7$4$6(4/\
bholisyes~kZgei10$5$0$7$4$6(4/WlfoZtbc_~hgakbsYefX~msigqi70$5$0$7$4$6(4/nZX_xdT4$~2/$~3#0(1/$~2/$\
qT#0(1/$X3$lu5$2$lH#1$c2#3#2(2$jJ#1$qU#1$nJ#1#0(2(2(2$jJ$c2#3#2(2$_1$c2#3#2(2$c8$c2#3#2(2$_7#3#2(\
2(2(2(2$vQ$2#1$lH$qU#1$nJ#1#0(2(2$XV#1$nJ#1#0(2(2(5$vQ$2$c2#3#2(2$lH$_1$c2#3#2(2$c8$c2#3#2(2$_7#3\
#2(2(2(2$XV$c2#3#2(2$nJ$c2#3#2(2$_7#3#2(2(2(2(5(8$zq2$2#1$c2#3#2(2$lH#0$XV#1$nJ#1#0(2(2$c8$c2#3#2\
(2$_7#3#2(2(2$XV$c2#3#2(2$nJ$c2#3#2(2$_7#3#2(2(2(2(8(2/jh~XO0$5$0$7$4$6(4/ypp~ledvawmnkyvbYpxXqxf\
ir~WyhzgYursdtqrYt_tX~he10$5$0$7$4$6(4/dXtYfmsdWXbX_eccscriwdYg~oK0$5$0$7$4$6(4/_kpZcxqwWdqYnysi~\
aekhdXeojXdutXwXbdra30$5$0$7$4$6(4/_c~pommsYqdWcrWYzsarczj~lhug~zjtn~30$5$0$7$4$6(4/YtczlufZi10$5\
$0$7$4$6(4/jsbbsXnfhnpgoifjgmh80$5$0$7$4$6(4/a_tvlbdmxw_Xjdzbanhxo40$5$0$7$4$6(4/uicuflZk~~frfrxY\
dfsjhqpqqeYdXjjzzmsbwcydWXbtZfcevYtqm~xeYeoe20$5$0$7$4$6(4/dtlcXnbawzmrulXWnXybZxmk_k~b~brzso_Zhm\
atfkbtfz_vbnxostxXusdwsZob_smksu~xajdfnwokxsYbWwZY90$5$0$7$4$6(4/ryi~vbdnqyhfi_~l50$5$0$7$4$6(4/Y\
jfs~ianhmlq30$5$0$7$4$6(4/~uYacqcfvpukxdgdgYbght~cbmWsarzl~rZuorols20$5$0$7$4$6(4/zujqdelxgzexdhe\
~uxwsB0$5$0$7$4$6(4/wyXezukW~kxaWgiXkWyickrW10$5$0$7$4$6(4/cpsWfyrWuho_aaysqezlZ~_grmcyy_oas10$5$\
0$7$4$6(4/drY_~psoZmztgyP0$5$0$7$4$6(4/njnsrgrsd~l_dbfgqvyqZovXpp~zdfztr_acwsb10$5$0$7$4$6(4/knzv\
czpiksxx30$g2$3$q3$p3(3/YyqcytkfaYuqunev~jZjmU0$g2$3$q3$p3(3/lflchhpdYdt~evflK0$g2$3$q3$p3(3/ksfm\
yiqbiqbqzl_~~tfwh20$5$0$7$4$6(4/gtxgdvphwqlxz40$5$0$7$4$6(4/jn~ZotWhoeatmgpikgwht~g10$5$0$7$4$6(4\
/mnxqjvginjZkvdWwtpjoYYcepovazZqa_hxWXtWhtduvvX~YiabZWcvrdgxxizokhvdyly~ixZb_oZ_XXcpkZW~hsutrhzw_\
igtpjbodl62$~2/$qT#0(1/$X3#1#0(2/pyyfmZZ40$5$0$7$4$6(4/dpckzbk__osnfcbibpmwkiZ10$5$0$7$4$6(4/ziks\
stksscxcxoa40$U/grrbrjaZdoXjimrF0$U/tsZgXsivXgyaiZWvwqzpnciehheWwqfWI0$5$0$7$4$6(4/hvv~fg_onfliyq\
cxnatZjo90$5$0$7$4$6(4/wcrxqrqsh_gzdYljxrubolpsjkgcsyA0$5$0$7$4$6(4/iiipospYWid~jemudfwuH0$5$0$7$\
4$6(4/pq~iikviyw~azs~merXpZe_xqghkfaZsdWjg_odfayxZmw__WkfgaiE0$5$0$7$4$6(4/enlbnjnaYlzdd~WlrhZ_ky\
alddpXautszbgtXgZleZF0$5$0$7$4$6(4/vkpzqdkyaopc_x10$5$0$7$4$6(4/rytuzfZehuc~lbns60$5$0$7$4$6(4/hY\
kxfkpYWfd~srtsrXb~sB0$5$0$7$4$6(4/cZYufZkpcpmoufues10$5$0$7$4$6(4/iwruioyjjht30$5$0$7$4$6(4/rwxxd\
E0$5$0$7$4$6(4/yqafehthWgbkvl~tfmYdyb40$5$0$7$4$6(4/lYeXhabzkmXmriXuXydjYzgxriW__bvtYmhrnt10$5$0$\
7$4$6(4/XcW~sdodZbjl~g60$5$0$7$4$6(4/WzilritYgnrfT0$5$0$7$4$6(4/azWrxouzvZvcmiqyqfqZ~skYgg~X80$5$\
0$7$4$6(4/afXrkhzZoWkgnpWmI0$5$0$7$4$6(4/bhYoludo_lrbhc_upcJ0$5$0$7$4$6(4/iWuwijpsgptniD0$5$0$7$4\
$6(4/ZvmljplcwkjXrvcvpdf~tZyqqWhryikS0$5$0$7$4$6(4/d~ci_lWugzecbomqueh70$5$0$7$4$6(4/Zjctqhguibgs\
Zu10$5$0$7$4$6(4/YdYclmbjvZlkvhfZE0$5$0$7$4$6(4/zspakW~gcxdhlY_cooxfbWiomeaZ90$5$0$7$4$6(4/~qftvd\
cZegzkbpe~bmbXZrve_rdroWhsqrreseA0$5$0$7$4$6(4/abuozrqwlpskoXs~ZWvwuZl_60$l1/olbpWu_fofsxrpea~kYf\
30$5$0$7$4$6(4/opXlgrzWlluW30$U/amz_yYWdzgckqrzmpXpeptrbfmo40$U/ikdzWlpogwiaZiZXdbgjvfXrknoa10$U/\
brmxWqm_vpeuehveX_uut~nYqckawnffkcZelpxkqpxs_lkxuYqmX_wxwfbYns10$U/~ofsnmwwrutiqaWivZWjplk~~zuXpn\
lpt~ja_Xu~r~lhZlhnkzqYujWcWwwWodbiZgetaB0$5$h1$c5$q5$r5(4/eiobxtYnhyhzaizajZhnmra50$5$h1$c5$q5$r5\
(4/juW~arxkpgqYoY_vbycsdbkbZXcibXYl~tz30$5$h1$c5$q5$r5(4/nndjYmkZdxzWql10$U/sucebosyaxY10$U/Xalfn\
YctXhjknozytwxac10$U/gpzekWxm20$U/wjfzZkiZmv~q_50$5$0$7$4$6(4/uppdmnzgZuramtdfzip_jxwiwaxvlcxWsdr\
knaYdqXWJ4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#\
2#1#0(4/gprh_ZmXkosZcWz44$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2\
(2(2(2(3/$aB#3#2#1#0(4/lWZp~xZiussqC4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W\
3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/ehzYXpoegcoakG4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(\
2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/ozfgXo34$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#\
1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/Zaqiipj_74$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6\
#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/XWhnXe~srqifjtsh64$j1/$X9#0(1/$XA#1\
(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/i_xvdmYodYWfak_iary\
dI4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4\
/sewom~maoh_two40$U/zYk~ltYbb~nohfuZh~_tisypteZno_dkg_uX~si10$U/ezsx_ktrjb14$j1/$X9#0(1/$XA#1(1/$\
yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/aZtjydxphG0$U/bjo~npdze\
rtidnrcmogo14$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB\
#3#2#1#0(4/gc_xl_f~XigZdzxpvWtetYyhplatoZYsdmievnXag_drinoosXtcvmkzwoJ4$j1/$X9#0(1/$XA#1(1/$yA#2$\
e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/enr~XlzWWq54$j1/$X9#0(1/$XA#\
1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/hZYvZypabfrauXnZao\
ipqjpq_dudeoygplujdslcv80$U/exssgmqwvA4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2\
$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/cZdomguaqqkyG4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2\
(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/hnboydpsYrbhbjxE0$5$0$7$4$6(4/mYfhcbykshxR0$5$0$\
7$4$6(4/aZbgxaotY_kM0$5$0$7$4$6(4/Yrpfgy~qWth20$5$0$7$4$6(4/jqgndiYzfZO2$j1/#0/$5#1$0^#0(1$7$4$6(\
4/dknxqggqt52$j1/#0/$5#1$0^#0(1$7$4$6(4/Yppdye90$U/_sjzjnpjxzfC3$ZC/$tm1/$mK#1(1/$hnA#1#3|$fu9#1#\
1#3^#1#1^(3(2/Ys~Z80$l1/ncZXzoztW12$ZC/$Xl1#0(1/$xF$ii2#1#0(2$df1$ii2#1#0(2$wp3#1#0(2(2(2/f_imiuv\
pl12$ZC/$Xl1#0(1/$xF$ii2#1#0(2$df1$ii2#1#0(2$wp3#1#0(2(2(2/eextoqsjd22$ZC/$Xl1#0(1/$xF$ii2#1#0(2$\
df1$ii2#1#0(2$wp3#1#0(2(2(2/emcdyjljw10$l1/WYaj~gnYhss10$l1/fkjavnXs30$5$0$7$4$6(4/zYbyddlkt_wmya\
eatamYxcxuW50$5$0$7$4$6(4/cdv~cqxeZaWXzjmlqm_rakz10$5$0$7$4$6(4/ownoothboaus20$U/eimYehlnipG0$5$0\
$7$4$6(4/seXfsvhoddsmefvdalpsgfkcedXodpfx_k~nfagWwpevZsZZjxfmzyutwtyhkcqilitvkf_qlpfseZsuZnx~wE0$\
5$0$7$4$6(4/~wzllmckqcj_koYayzW~Yqjfxhlzryc~bsd~wzd~YX10$5$0$7$4$6(4/Xnpaontrddbae10$5$0$7$4$6(4/\
Zlcbsgqamzv~cY_Zgp10$g2$3$q3$p3(3/rYamzxlbYctYb_inilwnfudflareqsmawYauyay~fh_YYmnfz~qpWwgkYYZyoeh\
~zkprygjWbfmbXmdntjdeXypoadxmgdm_YwvmkulgjrlXmYg_ik_voYfjWbutjmgeadtrZhWe~Y_ZyaojYdWv_hpZnfnsqnox\
pcXmesnf_WmvjodlhblapdkkatZY~p_aafqhtlcrdkP0$g2$3$q3$p3(3/r_zgYtjgmkmpatgcblK0$g2$3$q3$p3(3/ekty_\
~jfjqpggkhsexzon40$5$0$7$4$6(4/qlx~ba_dyqdfzerqiocZgWnrslYklbtzgkgjhF0$5$0$7$4$6(4/qhvnYsZmYaxanp\
vrte_btio10$g2$3$q3$p3(3/ssgmcdwWsdi30$g2$3$q3$p3(3/nmuugrnw~t~ghYzfmdXrbnsxvW20$5$0$7$4$6(4/xmpX\
nzc_qjrXtefqXjrxopkqk~gn10$5$0$7$4$6(4/hcxWtjZvhewthmsob~uZWfxybo_uhrtyx_H0$5$0$7$4$6(4/cf~v~gnYd\
xcqZsWrrcpikgiztxraolrndsd~wzd~YX10$U/_ZttU0$5$0$7$4$6(4/pgnbsrguvaWZYrQ0$5$0$7$4$6(4/plx~YkmiZWv\
zdyXiX~cupcfoagjokXr40$5$0$7$4$6(4/jgXmZw_l~XmjeXsqB0$5$0$7$4$6(4/lmecXmcncuayeWvqm10$5$0$7$4$6(4\
/nuqpyfhn~ZK0$U/Zecdjnfk~ghn12$j1/$X9#0(1/$u6#1$~F#1#0(2(2/rwrlvi_qb22$j1/$X9#0(1/$u6#1$~F#1#0(2(\
2/pcmfsc12$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/buhkcupZbrkfnyrWwaZ_yugqS2$j1/$xG#0\
(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/iY~xii~_hZ_wguj82$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(\
2(2$yG#1#0(2(3/vwnoogkegavkcczz~22$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/bozZlbeqM0$\
l1/jafrcWfseazklpeknlX20$l1/eyspdnnY_~ZqwbwYkuvff90$l1/lcWjmfts_tqK0$l1/YslgwkS0$5$0$7$4$6(4/jnnX\
gyF0$l1/gopyxxcoZwtYzyd~lbb80$l1/wenq~djezoYdvmXnxiv70$l1/wkpYebivf30$l1/royuxjzcwW_cedr_cq80$l1/\
kfvnuigddp30$l1/agXjhY12$q4/$oW1#0(1/$jG#1$wg1#1#0(2(2/eokkxxpmWpu12$q4/$oW1#0(1/$jG#1$wg1#1#0(2(\
2/vu~trhkpq_qT2$YA/$xX1#0(1/$aS#1#0(2/agyXdf22$ZC/$cd5#0(1/$xF#1$df1#1$kd5#1$dd5#1#0(2(2(2(2/kgmf\
flulknsojrXXvmbXjjzY_qXaZ10$5$0$7$4$6(4/gxngeamdblfo10$U/fXhdjqnk90$U/oW_gZtszxf42$WF/$fr1#0(1/$a\
k1#1#0(2/wafpbYqdZsygfjpjgqgzkdhziq~cko_Wubfwy~eZiQ2$WF/$fr1#0(1/$ak1#1#0(2/ciyWmmmcnfaflybXqe_gh\
kYyqwyg12$kG/$yH#0(1/$eI#1#0(2/fq~vachisvdr50$5$0$7$4$6(4/_eXddjb~b10$5$0$7$4$6(4/ymkwdcpiq30$5$0\
$7$4$6(4/pqatpyfqdwythdZdoziWqX20$5$0$7$4$6(4/bgyuifihZkqqf10$5$0$7$4$6(4/vijnigyZuhkrbalch~qdodi\
vpy_40$U/joZhjZrmZhxj~Y40$U/xoaliikpjXvqghdly10$U/WiWgiericjtwspxvt_pliawmcfghlfhlpzmpfhbD0$U/yyx\
bXZvi~Wfek_ivzakwjzjhWdsrydupqWpfbbdgspis20$U/tuvzqWmZx10$U/wgmb~pzkrfWjkwsanrgjbyddelmwjcbmZxhYe\
rzxceXzpu~h30$U/hzzXwqfswpehlqgzrez30$U/pwxgcnXacfL0$U/xqqzdW~ijumehdey10$U/pfjxfij20$U/e_ohcdbsk\
10$U/rabrXqmwtknK0$U/wWoqesixZYN0$5$0$7$4$6(4/cu~YxcayYopdkXqcecA0$5$0$7$4$6(4/twXwWlXumzxo30$g2$\
3$q3$p3(3/tgiaXkfpN0$5$0$7$4$6(4/gnjf_qXshmvpfodhfZhZtqljlvQ0$5$0$7$4$6(4/uqlYgpudqiashcibh~etX50\
$5$0$7$4$6(4/calXnE0$5$0$7$4$6(4/hWYmWlxibxdfubgies50$5$0$7$4$6(4/yqaoqtebpXcr~mbqpduZad30$5$0$7$\
4$6(4/ctzq~sac21$YP/$X3$i4#0(1$c3$i4#0(1$tH#0(1(2(2/ruqgXaxqZvZ31$YP/$X3$i4#0(1$c3$i4#0(1$tH#0(1(\
2(2/ggco~frXZ~_xztqG0$5$0$7$4$6(4/egyeiuopsG0$5$0$7$4$6(4/_qYejpvaH0$5$0$7$4$6(4/aXXyZlY80$5$0$7$\
4$6(4/mWztYjWxnbe10$5$0$7$4$6(4/iww~~ntbffgmffj10$5$0$7$4$6(4/myWioycdmtrsdXXghtuyhZavqm~flpX20$5\
$0$7$4$6(4/arvtmzggcyd10$5$0$7$4$6(4/zioiku_ga_sphbgWewrxx~rwgYyjW_lYmfG0$5$0$7$4$6(4/entsneaxajr\
ovu_pz30$5$0$7$4$6(4/cuwfqoxwZujlzdeshhz~hywpuvrumuuaX20$5$0$7$4$6(4/enhZpmq~zmlgtsned~nwrWW10$5$\
0$7$4$6(4/gnpXcwsc_g~saarocZs40$5$0$7$4$6(4/c_tswhhnndkd_kZc_ogbunZzwY~ympvgja40$5$0$7$4$6(4/ep~r\
ZcXoYsaXkpru_of10$5$0$7$4$6(4/erYdxqYYvfuhazyxpWlhyvfeH0$5$0$7$4$6(4/affxvqY~damkD0$5$0$7$4$6(4/c\
v~XtfavC0$5$0$7$4$6(4/XjZX~kl10$5$0$7$4$6(4/Wfko~_l~aynbiB0$5$0$7$4$6(4/_qblyccxZzH0$5$0$7$4$6(4/\
~e_ngjjy_tE0$5$0$7$4$6(4/dppWfelvacwlgerklqymwa30$5$0$7$4$6(4/en~zvwuxb60$5$0$7$4$6(4/lprubmcioig\
s40$5$0$7$4$6(4/~msdzbfwlnimlda_a80$5$0$7$4$6(4/Yzyqiq~ud~fg13$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#\
1#0(3(3/aq_qgnonfchclky_XztzxbrddZsYre_WghatmxcnpaXgphyzeW~E2$~2/$~3#0(1/$X3#1$c3#1#0(2(2/luxZpxx\
Ygoseb~utfZwx~r_Yo_p_10$5$0$7$4$6(4/fumdqqwsXnzgtayyfgyx_bs10$5$0$7$4$6(4/YiodwhdzXgWYWjmqeZvdadw\
tcg50$5$0$7$4$6(4/wkjtnosWugibqjpflow~30$5$0$7$4$6(4/raZj_jbxctZghcX60$5$0$7$4$6(4/qsfqytsyoljYXl\
bslfnhcye10$g2$3$q3$p3(3/jsfakoouyrYdewcz30$5$0$7$4$6(4/~qfkhsdwcltvuhplfnf~yhkkuZjtlvofgsq40$5$0\
$7$4$6(4/zk~qi_xrZtaajyhz60$5$0$7$4$6(4/endh_ZziulpXXpqtel40$5$0$7$4$6(4/iYlgzXvtswe~qI0$5$0$7$4$\
6(4/nWpdqfitzlmdyhzuE0$5$0$7$4$6(4/emZexlXgqpneXzaxiWYmcamsWWhoO0$5$0$7$4$6(4/YXxpvhlquaoWpi80$5$\
0$7$4$6(4/cbaYsnrWvkbXxI0$5$0$7$4$6(4/hlZ~fnzXjX_hhocW10$5$0$7$4$6(4/XzyqbvtstjwzB0$5$0$7$4$6(4/h\
ntfZ~~oYdcu40$l1/iXqxjwhE0$5$0$7$4$6(4/~ydmmfexznpfYk90$5$0$7$4$6(4/Yrj~_gK0$5$0$7$4$6(4/bpigayZh\
tmcoW_Z70$U/glZs~qorYYdxxryoranXgegWxWzszYerbwG0$5$0$7$4$6(4/ZgyZvgXswbsiZZX~e20$5$0$7$4$6(4/caly\
iYZcXueYgbeepaXrZcptspd10$5$0$7$4$6(4/mjvbia70$5$0$7$4$6(4/X~ccwjs~_ygm_WD0$5$0$7$4$6(4/penezgj~d\
10$5$0$7$4$6(4/ccWwrrmnsufc30$5$0$7$4$6(4/kkYkxXkvzkkXe10$5$0$7$4$6(4/fntfovaimca40$5$0$7$4$6(4/z\
Xtspkrr30$5$0$7$4$6(4/ge~drmdejupbXhYtJ0$5$0$7$4$6(4/fnhkwWYtA0$5$0$7$4$6(4/bwbnhy~tZjzyppzXq_b40\
$5$0$7$4$6(4/ka~_cofpm80$5$0$7$4$6(4/gmecnWWxjiv42$~2/$~3#0(1/$X3#1$c3#1#0(2(2/sYp_Zmjdy20$5$0$7$\
4$6(4/a_XmvepYizfojlmXovkubkprpYh10$5$0$7$4$6(4/~_Xegbqt~~lZ_oc50$5$0$7$4$6(4/ZvzgmWsZ_ojktYq10$5\
$0$7$4$6(4/YZhbZg~qjnYyyhoeje20$5$0$7$4$6(4/imZxc__azvewj10$5$0$7$4$6(4/en~b~gWelocbxcdZyizmiezzm\
N0$U/se~vnnhwarwwnccyXZriWX10$l1/tmklarogvp_~lnhzgfdWioXpbvos~XdhbemgfhkswzgP0$X3$yO$2$dB(2$XE$2$\
2$xD$XC(4(2/eycporepl_r_~yqgx50$l1/xsfbjzzXjameYmi60$l1/csllnXc50$U/X_XXgYWXe_cfdwlxpdA0$U/epdvif\
hexcXZae_faW_sqjXXswnynraeflhXpXeZXrcS0$X3$yO$2$dB(2$XE$2$2$xD$XC(4(2/ZY~qhxlprWivddyu50$U/WqqXbW\
I0$l1/eYvzYor~fupvXYXqydnZwy20$l1/sqgooZwmgd10$l1/vYlrzhYyyn90$U/XblXarkqZy10$U/sWabp~luoXd~z~hcX\
~10$U/hidyxdeYvchwofL0$U/Wnpceyexam20$5$0$7$4$6(4/cuqxgfb~tYkbwG0$5$0$7$4$6(4/gmpqWzinljweb_wwogi\
~M0$U/xwszdijec30$U/xkcnZvfyfm10$U/WqjfbaZtmcqmXetxWiXbptcyxm_20$U/kwmmwyYWhohbbamc10$U/W~neXvoyk\
azhb~idjirwzc~eoWYed_h30$U/sslZXgssrg~sue_xZttQ0$U/viYkZtuQ0$U/egymtezXihb~lmwwYptjfoy~uqZWke20$U\
/h_oaswhn50$U/ZsqxZvxe40$U/im_ykv~sakZ~pwoxbvYztmYqvcco~Zrr~bbN0$5$0$7$4$6(4/ja~vsocw20$5$0$7$4$6\
(4/ZpYdlglnszzzawL0$5$0$7$4$6(4/Xfkufk~elqwhaackqhavlpYfbrjzhXWYB0$5$0$7$4$6(4/XfYl~zpYkZXqkitlta\
rxmy20$5$0$7$4$6(4/woqqrrrqssZvifqbXzrYcW~qyWewztjrsxw80$5$h1$c5$q5$r5(4/en~ji~pyynK0$5$h1$c5$q5$\
r5(4/fXYyyqijrayyyZatsmv_gYZa~ocicsrxql10$5$h1$c5$q5$r5(4/eXgxfWilggZjoy20$5$h1$c5$q5$r5(4/gennq_\
J2$j1/$i8#0(1/$u6$J#1$A#1$W2#1#0(2(2(2$tb1#1#0(2(2/bktrliqp_25$j1/$i8#0(1/$1/$tJ$C#0(1(1/$tJ$R$vE\
#3$qB#3$e3#3$p7#3#2(2(2(2$rW1#3$nR#3$vo1#3$wK#3$W2#3#2(2(2(2(2#1(3(3(1(1/$u6$Zz9#4#3#2(3$az9#4#3#\
2#1#0(5(2/xq~X12$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/agckWZbdtjnb_hWdsc32$j1/$xG#0\
(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/sexZ~ukwZucigejYqluaxwWx_byzjqwljq82$j1/$xG#0(1/$YF#1$\
tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/pqqivZdrbpa__~cekXw20$5$0$7$4$6(4/Wqzuszmdrah~wpn60$5$0$7$4$6(4\
/bidsbl~I0$5$0$7$4$6(4/jmXfkill50$X3$~V$h1$c5$q5$r5$h1$a3$h1$fG(2$Y6$h1$nP$eP(3$mP$h1$a3$h1$fG(2$\
q5$r5(4(8$c3$~V$h1$c5$q5$r5$h1$a3$h1$fG(2$Y6$h1$nP$eP(3$mP$h1$a3$h1$fG(2$q5$r5(4(8$ym1$h1$c5$q5$r\
5$h1$c5$Y6$h1$nP$eP(3$mP$h1$a3$h1$fG(2$q5$r5(4(8(2(2/kgttvsnK0$5$0$7$4$6(4/glbzrpnsZqta40$5$0$7$4\
$6(4/gf~whzzaiK0$5$0$7$4$6(4/pcmZwYawbueknYhllk~xZtxkL0$5$0$7$4$6(4/tmumwoek~duo40$g2$3$q3$p3(3/l\
hdvtpz_90$5$0$7$4$6(4/jwnaigaebllgg40$5$0$7$4$6(4/tmftkmxXeoodpYg10$5$0$7$4$6(4/iwh~ore~t10$5$0$7\
$4$6(4/kYvmhY10$5$0$7$4$6(4/ccrfscntnx_gbvyX80$5$0$7$4$6(4/lydpkhaXnf_mkp20$5$0$7$4$6(4/tubcXh~Z1\
0$5$0$7$4$6(4/ooigZebnY~lR0$5$0$7$4$6(4/~ZuwiwV0$5$0$7$4$6(4/goqfiepWbdv10$5$0$7$4$6(4/Wes~txmZv2\
0$5$0$7$4$6(4/fnhvjXyzg70$5$0$7$4$6(4/flwdcqiYbF0$l1/lp~zeXwniZ~jyrxwcljWmYfgYYdZekfunfZixexx40$l\
1/ophizcxhsotalzXY~kmmgtub~tqkpucjppYlflZm20$l1/pp~zenxswtaiojztYYwc~qvdrcogkakwylxmcsgjX__vszdvz\
_spxeY_x~tebiq10$5$0$7$4$6(4/piyaYiY10$5$0$7$4$6(4/_qglekpfqarxydbkt20$U/g_WtnxXykC0$U/vkXXdnjbXd\
as~wJ0$5$0$7$4$6(4/gmuZcXlbvW10$l1/qidjq_al~clC0$l1/olhejk60$l1/mapkkY_lvheph20$l1/Ylxtfmbenehetc\
fXcvpwmxYrm_qzrkgj70$l1/kwltXcjrntcsZacyzhj_lonqa10$l1/fWtyZnpwlne~_B0$l1/fhhvlidwnowvdxh~iH0$l1/\
vgbrfZfiiaZyY~qd_YxndL0$l1/eYoirlfwauvxbrN0$l1/awqXpXccslkYh10$l1/Wirepwdfs~opzXe_hzbx_Xpqbhojzeq\
bsuxifwucWzzniuiwcn~vaga50$5$0$7$4$6(4/ncWek_tqt~xmoo30$5$0$7$4$6(4/XslbeksjrcpotjZ60$5$0$7$4$6(4\
/vyXfwiXsaeyvlathnfg10$l1/ppbfsfXsepb_fXdtagqWvgox_biXydqmv__uakYb~gjbv~dcuduoj~vtsekWezhkZx~kihb\
ceXvmYwYazzhxcmnryqZgkrsscqZwgnrxgWeiafz_vnighc40$5$0$7$4$6(4/lioplvtfafW80$5$0$7$4$6(4/~kpamqoxg\
Wxlgej~pm90$U/etjZasilalyjh~gugYguxttqqWWA0$U/hhbbxXteipiWpetshWdobjZZYmW10$U/hnfqeuew~fj_e~mjheZ\
tsXdo_fbgrsvy30$U/XWhnXe~srqifjtsh60$U/glhf~iXbYfsnhccW~dZikpWf_Xjervpv70$5$0$7$4$6(4/onbe_kmYvbX\
jvm~mp~XnXirman~~jvaqXhbK0$5$0$7$4$6(4/Xo_lhaq~wlWuys20$5$0$7$4$6(4/gnZgkjivu60$5$0$7$4$6(4/Zmeno\
s~Yxhiay_zfmbfZ~XgXefddf70$5$0$7$4$6(4/arwYgoudnww_qsYdl20$5$0$7$4$6(4/bbnevlekveohtvH0$5$0$7$4$6\
(4/X_ohX~jzrejv_surXWacdoiqyYkjuihhcwm~jZ~cpdlaartsinwwtjzn60$5$0$7$4$6(4/bbqrbbpfojbtW20$5$0$7$4\
$6(4/xttjftu30$5$0$7$4$6(4/dv~vgamrqsvpf70$5$0$7$4$6(4/cvie~vd_iiiuktvpkfmxyopYdngajsbzhnXheebhw6\
0$U/xchzmtnn_x_czmv90$U/gptnflZerahfdfbgiqirbdmXjckWneYv~ynnurW_g_WvxfZjzgfklupYwlae13$~2/$~3#0(1\
/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/xawrvcZeaagenchZ80$5$0$7$4$6(4/gffgcnYWypznohd\
qshj60$5$0$7$4$6(4/jhvtYZ70$5$0$7$4$6(4/lsmhntiZmftw20$g2$3$q3$p3(3/fesnha_emroYoxxvvP0$U/bdXuxyl\
gcie_oucjvlifknkexurvfXYiYxgpZa60$5$0$7$4$6(4/t_stYfxhqtgebt_cik60$5$0$7$4$6(4/Y~zhbZbZdyqZultE0$\
5$0$7$4$6(4/cdyaaYixubbbYfx10$5$0$7$4$6(4/~YYqWkbd_zgkfrYzWwcypqaic10$5$0$7$4$6(4/jxzwoXWeF0$5$0$\
7$4$6(4/mnrbwmknll~Xnqy_iuxh33$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/osWpsybitlkudp22$~2/$~3#\
0(1/$X3$v6$m1$1%2$q8%2(1(3(1#2|$tV$v6$m1$1%2$q8%2(1(3(1$v6$m1$1%2$q8%2(1(3(1#2^$v6$m1$1%2$q8%2(1(\
3(1$c3#2#1(2^(3(2/ykjlpvO2$~2/$~3#0(1/$X3$v6$m1$1%2$q8%2(1(3(1#2|$tV$v6$m1$1%2$q8%2(1(3(1$v6$m1$1\
%2$q8%2(1(3(1#2^$v6$m1$1%2$q8%2(1(3(1$c3#2#1(2^(3(2/jyiYL3$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(\
3(3/qWaxdu~xYm~e_WnmJ3$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/jkzpcWqmldsygusotfuWWYjll60$5$0$\
7$4$6(4/dzXkrylXuhko20$5$0$7$4$6(4/axdgwXz~jvZdkydailamep10$5$0$7$4$6(4/lnxa~dihdppkcrodkaq50$5$0\
$7$4$6(4/Wqlqatwqahzxq50$5$0$7$4$6(4/wrtomliu82$~2/$~3#0(1/$X3#1$c3#1#0(2(2/celZsWyhZurgYWZ12$~2/\
$~3#0(1/$X3#1$c3#1#0(2(2/jmedXeXew~kwbvfK2$~2/$~3#0(1/$X3#1$c3#1#0(2(2/Xsktakhovrbfxq12$~2/$~3#0(\
1/$X3#1$c3#1#0(2(2/lghnsc~sldjq_ucsE0$U/hysZatYurkchzyWommWh10$U/hq_ethWqm_42$~2/$~3#0(1/$X3#1$c3\
#1#0(2(2/l_smchbxwf~ZcY22$~2/$~3#0(1/$X3#1$c3#1#0(2(2/hq_ethWqm_42$~2/$~3#0(1/$X3#1$c3#1#0(2(2/ja\
rouwboxxhwwiWgnqgkictqtXxXarjnvy_xtvrlnsZ62$~2/$~3#0(1/$X3#1$c3#1#0(2(2/pytyptZXhiYxldbkZzmtnhsuo\
pwocmwiyypj52$~2/$~3#0(1/$X3#1$c3#1#0(2(2/ckXWZkYxcepbrgkovxv12$~2/$~3#0(1/$X3#1$c3#1#0(2(2/WYybc\
~sniu~B2$~2/$~3#0(1/$X3#1$c3#1#0(2(2/awxnadgq12$~2/$~3#0(1/$X3#1$c3#1#0(2(2/hmije_xlqpneamWpoiglo\
npqWL2$~2/$~3#0(1/$X3#1$c3#1#0(2(2/jishstYkvzfto_o32$~2/$~3#0(1/$X3#1$c3#1#0(2(2/qus~jqfpm80$5$0$\
7$4$6(4/WxlZwWmoe20$5$0$7$4$6(4/Wdar~~dfa10$5$0$7$4$6(4/ctchezZZi10$5$0$7$4$6(4/XswuXh_vhqdaE0$5$\
0$7$4$6(4/nswahedfgdZD0$g2$3$q3$p3(3/kndhZ40$5$0$7$4$6(4/aqfbebvvttyiYg_Xuxdswjd_rupoixXU0$5$0$7$\
4$6(4/YtZfhYgoyz~A0$5$0$7$4$6(4/ZZxvqkdXsrZlv~yZwbg70$5$0$7$4$6(4/kkunhetZWT0$5$0$7$4$6(4/YbYuvgu\
wxtpkgfo10$g2$3$q3$p3(3/lkzrjghW_kyqpfuqd20$g2$3$q3$p3(3/kinkvabmnbsvwyynyZkxq40$g2$3$q3$p3(3/xyt\
soedzqg~sjcX20$g2$3$q3$p3(3/ykywjvewgXf10$g2$3$q3$p3(3/pYwnvofgiB0$5$0$7$4$6(4/bexxxdtcowgXZnpbhq\
kl60$5$0$7$4$6(4/earmxctu50$5$0$7$4$6(4/argcbpbtecso10$5$0$7$4$6(4/xpdXo_xn_Wvkirbtxzgwupxaqp_ubk\
zzgdtjr~jg~bheu_lztdglki_60$5$0$7$4$6(4/ecesrbvduZdwcdd10$5$0$7$4$6(4/ep~vue_ZYglsuYWfbclnXgax~bg\
em20$5$0$7$4$6(4/jrbfbWfsfjfoXqf40$g2$3$q3$p3(3/dmelx~e~ido60$g2$3$q3$p3(3/Z_teY50$g2$3$q3$p3(3/x\
qqexlZpfo60$g2$3$q3$p3(3/rqowplfrYtd90$g2$3$q3$p3(3/heWkdXjf_udlhcmZnzX30$g2$3$q3$p3(3/wmdwnpmrwj\
ieWbhg_pX~__ZkqtusnrziZedwxkrT0$g2$3$q3$p3(3/lnzqti~sfwcjoziN0$g2$3$q3$p3(3/qZncartxXXqhF0$g2$3$q\
3$p3(3/jtrtc20$g2$3$q3$p3(3/kbrdW~yt10$g2$3$q3$p3(3/mnXp~vg~kj_O0$5$0$7$4$6(4/oysWW_ZwrXeaL0$5$0$\
7$4$6(4/bnpkgcnljX~zZ~ndY~a10$5$0$7$4$6(4/ZqXmbcohWZjxYrnwV0$5$0$7$4$6(4/Zl~wnjqpinK0$5$0$7$4$6(4\
/ljfsnYM0$5$0$7$4$6(4/zqWfpgx_pwuXhmYaZ50$5$0$7$4$6(4/bYjbnhlgncYtwgvbWlXdcltkudhfWtyu30$5$0$7$4$\
6(4/lffthaalcbW10$5$0$7$4$6(4/ojnsXifwilbpocuogdyyjdmb10$5$0$7$4$6(4/jlZkskui~rzwrlYpjvhdxZhWojsl\
mbfywjnWztexmvqpzpYzmqXpunYWjya~~bozhZumk~djytbwZfnfqdazbpmp_ne~fumngn~dnesh_juYXdkYtylcznmaytjbx\
Wxxgwwcbaadsiam_ohsY10$5$0$7$4$6(4/egyXYyWwmdrjdqf30$5$0$7$4$6(4/zmmoYeWWbp20$5$0$7$4$6(4/_ouZanr\
igycxhib10$5$0$7$4$6(4/YnbwcwqoiiudsZf10$5$0$7$4$6(4/gllbzjR0$5$0$7$4$6(4/jkthjjppb~khI0$5$0$7$4$\
6(4/_WgvfYuXbhmol55$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$X3$zf1#1$\
tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#\
4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$Za1#4$c3#4#3(2$lE#4#3#2#1#0(5(3(3$gn1$tB#4#4$t5#5$_A#5$y7#5$x7#\
5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(\
5#0(5^(2$Za1#4$c3#4#3(2$lE#4#3#2#1#0(5(3$~i1$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7\
#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$_1$tB#4#4$t5#5$_A#\
5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#\
5#4#3#2#1(5#0(5^(2$c8$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#\
5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$Za1#4$c3#4#3(2$lE#4#3#2#1#0(5(3(2(2$jT$tB\
#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(\
2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$mO$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3\
#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2(1$Xk1$tB#4#4$t5#5$_A#5$y7#5$\
x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2\
#1(5#0(5^(2(1$X1$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#\
5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$cL$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e\
9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$lA$tB#4#4\
$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(\
2(2(3$lE#5#4#3#2#1(5#0(5^(2$u9$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4\
(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$nJ$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3\
#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(\
5^(2$Za1#4$c3#4#3(2$lE#4#3#2#1#0(5(3(2(2(2(2$B$1$1$C#0(1^#1(3(3(4(3(3(2/hihtXryXrqgqptcb70$5$0$7$\
4$6(4/gdb~asm40$5$0$7$4$6(4/iWunwzosjlhk50$5$0$7$4$6(4/xpdvwiwXhtnYnqvlkWZhjcarienneockY~lXe10$5$\
0$7$4$6(4/jnbjwmuqepWzik~css_10$5$0$7$4$6(4/tqgwwsdztcbvc10$5$0$7$4$6(4/lincibnnWnny_d10$5$0$7$4$\
6(4/jurm_XkhzeWcdicvnig_40$5$0$7$4$6(4/Zfnv_~ZvdbWXgm_ubF0$5$0$7$4$6(4/zw~dqvtzK0$5$0$7$4$6(4/dba\
ep_oZWYYkYXYvpkkXjW~jdivzustjgkzdjxlyrroghnbkyswW20$5$0$7$4$6(4/glhveafblnoH0$5$0$7$4$6(4/XXhpqph\
ksrxhbkZXwXalifC0$5$0$7$4$6(4/tktxlzjXj~swpgep30$5$0$7$4$6(4/dxineeeevfoxXjR0$5$0$7$4$6(4/zyypX_d\
hyzsxuYzhmzuymlszrZZvYyWWpbpe_tkWdjX~vpjscsrmayer_gqsnjmZ~jzf~vbqecmcfpaez30$5$0$7$4$6(4/dhs_qilt\
Yjzlsdu_ozmdrlletWokxtjknggjlbksmrsjkesmuqA0$5$0$7$4$6(4/dfuqedZWisw_ldYnoWfjblnYYll~xselI0$5$0$7\
$4$6(4/dXtjdXYd~WzariXnZuw20$5$0$7$4$6(4/Zfb_eo~vhnjvhw~_cyuWbxft_yhpkrehgxdjkhrig20$5$0$7$4$6(4/\
ZdlZdkipz_k~zaffqk~hs_oakvh_rmF0$l1/dubcqg~qb20$l1/kpvwzrZfoqbezftiWz_tM0$5$0$7$4$6(4/ppdXWXcf~wl\
pyy22$j1/$i8#0(1/$u6#1#0(2/pdhnrj~ruuYk20$5$h1$c5$q5$r5(4/yiYWkbboYaiYnp10$5$h1$c5$q5$r5(4/hofzdz\
iriqz~znmimhzjdcuwdWju~30$U/avscYvxZnkaa_nraumgza_afyypyhknmW10$U/Xdygkiaefel~osnd10$U/q_Yeb~nyog\
dlpogliphuujZdtdgE0$U/gXxzuzwjesvedopgpet~WmW_b~YsaeXYcsmYfyljtnw10$U/Ya~uopleWdbcI3$~2/$~3#0(1/$\
uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/fopij~gtddsoH3$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s\
2#1#0(2(2(2(2(2/$g2#2#1#0(3/uucf_rwcqc_Yxark13$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$\
g2#2#1#0(3/kbnygvge_A0$U/iXurjdtyqszyzil_ogpd_ajl~hcah80$5$0$7$4$6(4/ynxwZcbwycppikwsplvWnrjtjtpq\
nxcpqmvvWW~pdnducepXZ_voWyatfpwu_rrYoo~fiihbiym~ax20$5$0$7$4$6(4/ykporZrstA0$5$0$7$4$6(4/r_yciwcY\
sY_kH2$q4/$ll2#0(1/$jG#1$wg1#1$es1#1$iv1#1#0(2(2(2(2/qX92$q4/$ll2#0(1/$jG#1$wg1#1$es1#1$iv1#1#0(2\
(2(2(2/obbpJ2$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/YumXon~~bbmbnavw10$5$0$7$4$6(4/h\
Wfg_vag10$5$0$7$4$6(4/etbzoxnaikpc~faubr14$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z\
4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/htYrZYgyXjoowd54$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#\
1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/~qbXWxw~14$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6\
#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/gnxXa_eM0$5$0$7$4$6(4/WswieWh~hcc~_\
~joixpkfbuvrm~ZhkbmaYk_db_vtgrgqYieYjgyh90$5$0$7$4$6(4/eYqxgv_gcuvYfvporrkpxke~q10$g2$3$q3$p3(3/p\
djqadh40$5$0$7$4$6(4/liWXobvyjbrncWvnxuwqeL0$g2$3$q3$p3(3/k_Yqenngtqt90$g2$3$q3$p3(3/us~ybos_~ou1\
2$ZC/$ju1#0(1/$xF#1$ku1#1#0(2(2/qX92$j1/$af7#0(1/$u6#1$bf7#1#0(2(2/yWYd~bxcZ50$U/eygxzmok10$U/vWa\
wYfcoh82$q4/$gM#0(1/$jG#1#0(2/isfhxdiWkiziuqq22$q4/$gM#0(1/$jG#1#0(2/njhyrtsaF0$l1/grvdZfnsE0$l1/\
e~w~ulugshhbzdqn50$l1/yttdrW24$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#\
2#0(2(2(2(2(3/$aB#3#2#1#0(4/_c~Yvgq14$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W\
3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/gdXd_qxtmmuwZaogC0$5$0$7$4$6(4/do_wcgpzXD0$U/emX_muyi80$5$0$7$\
4$6(4/uidplqWscdbmH0$U/fcWgbclZmxfrlgcc72$j1/$i8#0(1/$u6#1#0(2/xYqogXtvoA2$WF/$fr1#0(1/$ak1#1#0(2\
/iwWkyxkwA0$U/emionZeftyg_cz_ofZikvuquhhs~oxwlebqfobiYphb~cdvgB0$U/bebWl_dctloaWwsgzsYsorrxytylWx\
O0$U/zkvbycethrYjzbporyWlmWlycjyWvoku90$U/fXsm~_mn60$U/gjv~imYkyhz10$U/eggcdq~wfjP0$U/wnrlx_uwXWg\
60$U/fltwkeYtq~kZnpawv_vYdwe_sYZvnnj~dWrbYh~XuhppeWoYXuueweXortprI2$j1/$i8#0(1/$u6#1#0(2/nYqd_pbd\
Zms22$~2/$~3#0(1/$X3$c2#1#0(2$_7#1#0(2(2/dum~gxqaoecmzXZoW_H0$U/iZim__xZZJ1$YP/$X3$i4#0(1$c3$i4#0\
(1$tH#0(1(2(2/fqq~cmopbX~wmD0$5$0$7$4$6(4/_glwWbT0$5$0$7$4$6(4/ephvfvsstbWrZdliB0$5$0$7$4$6(4/vq~\
fWqqjpZc__d_bQ0$5$0$7$4$6(4/hllXZo_Zsqc~WsjYXlqWpwR0$5$0$7$4$6(4/trpqWXavwrgmcWZz~_neduifdkb20$5$\
0$7$4$6(4/urzvrWfygmcipjqestfkb20$5$0$7$4$6(4/~uvxzXepzzZon_cvvqtqZtphXzruWyrM0$5$0$7$4$6(4/uwqrd\
cuogzotYeXxeuf50$5$0$7$4$6(4/Yszqryjcnj~ZhrXxeuf50$5$0$7$4$6(4/rm_uhjb_xacbzmWl~e_dhwji_Yksbxuima\
fjlZwoxoXxwgaXmbvazlxm80$5$0$7$4$6(4/cncueZwvX~a72$q4/$oW1#0(1/$jG#1$wg1#1#0(2(2/YaqXaqay_rugr~qZ\
nf10$5$0$7$4$6(4/anrzqXb_Ydckejo60$5$0$7$4$6(4/ggshWkacnrjwieipZenX40$5$0$7$4$6(4/ZkWkeW__xjljYxt\
jquP0$5$0$7$4$6(4/X_Xvr__sidrwemeaij~90$5$0$7$4$6(4/ZdlYdo~ptdzdjvutjdpZsnmYe10$5$0$7$4$6(4/Wcgnp\
tahf30$5$0$7$4$6(4/vkjuhrYXilzXjhs15$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$lh1$~4#3#2#1#0(4(1/$X3$~u2$~\
4#4#3#2#1(4#0#4#3(4$qZ2#4#3$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3$B$1$1$C#0(1^$~4#4#3#2#1(4(3$tW1$~4\
#4#3#2#1(4#0(2(6(3(2/fabyxelqtsiip~ah_iYkrvK5$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$lh1$~4#3#2#1#0(4(1/\
$X3$~u2$~4#4#3#2#1(4#0#4#3(4$qZ2#4#3$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3$B$1$1$C#0(1^$~4#4#3#2#1(4\
(3$tW1$~4#4#3#2#1(4#0(2(6(3(2/hWYmWlxibxdfubgies51$_9/$g2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$~E$f1$B$1$1\
$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(\
1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0\
(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hD$f1$B$1$1$C#0(\
1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$\
L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$L#0(1(2$iF$B$1$1$C#0(1^#0(\
3$L#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$\
L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(\
3$L#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$L#0(1(2(3/joaf_lpiZt40$5$0$7$4$6(4/YlZhiWowp60$5$0$7$4$6(4/bvWl\
yxxpbgrqza_tweqYftyZkkX~pswaE5$_9/$~2/$~3#0(1/$bB#1#0(2/$tz1#3#2#1#0(4/$X3$~M#4#3#2#1#0(5$mj1#4#3\
#2#1#0(5(2/agyXdf25$_9/$~2/$~3#0(1/$bB#1#0(2/$tz1#3#2#1#0(4/$X3$~M#4#3#2#1#0(5$mj1#4#3#2#1#0(5(2/\
pyycYbcx20$5$0$7$4$6(4/zwWvvmbsdrlxzwWWV0$5$0$7$4$6(4/knt~tfgbM0$5$0$7$4$6(4/W~jaymhiunZ40$5$0$7$\
4$6(4/__t_tunjuhblnoWZYrfk~izliyqejlh10$5$0$7$4$6(4/~ozeYZkisgid_hjwpWcqZ~qwinukxtltmdhagWO0$5$0$\
7$4$6(4/gcwX~vqxxffvY~oxXoZvpqw10$5$0$7$4$6(4/bY~medubo_WG0$g2$3$q3$p3(3/tsWbkYfZejZV0$g2$3$q3$p3\
(3/wwnhufD0$5$0$7$4$6(4/aiylZdnpnxcdfZWmzeWa20$5$0$7$4$6(4/eWXuqrifnrlpZvqdjmr30$5$0$7$4$6(4/ftpw\
urxqhbkfvhWnYtckQ0$5$0$7$4$6(4/fpZhZrhXncS2$~2/$qT#0(1/$X3#1#0(2/hofoupXqyfxnc48$~2/$~3#0(1/$bB#1\
#0(2/$fL#2#1(2/$0/$mX1#4#3#2#1#0(5/$d4#5#4#3#2#1#0(6/$s3$n2#6#5#4#3#2#1(6(1/$X3$kM$n2#7#6#5#4#3#2\
(6$zR#7#6#5#4#3#2(6$yR#7#6#5#4#3#2(6$~4#7#6#5#4(4$hR#7#6#5#4#3#2#1(7#0(6$mH$n2#7#6#5#4#3#2(6$zR#7\
#6#5#4#3#2(6$yR#7#6#5#4#3#2(6$~4#7#6#5#4(4$hR#7#6#5#4#3#2#1(7#0(6(2/iwWkyxkwA0$5$0$7$4$6(4/jnddbs\
~hlveizjxnqepYbcr20$5$0$7$4$6(4/_xcgdYF0$5$0$7$4$6(4/pooXv~H0$5$0$7$4$6(4/heaqzreX_y40$5$0$7$4$6(\
4/brlkZkl10$5$0$7$4$6(4/qumwzYqqWsgatayvyr67$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$0/$mX1#4#3#2#1#0(5/$\
~H#5#4#3#2#1#0(6/$X3$bP#6#5#4#3#2#1#0(7$mH$n2#6#5#4#3#2#1(6$zR#6#5#4#3#2#1(6$yR#6#5#4#3#2#1(6$~4#\
6#5#4#3(4$hR#6#5#4#3#2#1$nB$d4#6#5#4#3#2#1(6$s3$n2#6#5#4#3#2#1(6(1#0(3(7$a9$d4#6#5#4#3#2#1(6$s3$n\
2#6#5#4#3#2#1(6(1#0(3(6(2/foqplvlkfqa~mYR3$j1/$X9#0(1/$pl2#1#0(2/$YF#2#1$uu2#2#1#0(3(3/vYZXrqgn~Z\
K0$5$0$7$4$6(4/blxYel53$j1/$X9#0(1/$pl2#1#0(2/$YF#2#1$uu2#2#1#0(3(3/xo_rzoYs_r10$5$0$7$4$6(4/bmYW\
rljuqgkrC0$5$0$7$4$6(4/gZhhazyozZjwpWZp~33$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/fcmttshh~WlK\
3$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/nked__ajqwjA3$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3\
(3/iwxelj60$5$0$7$4$6(4/h_XuudfdwsgWWuWdky_snvkziwuucd_10$5$0$7$4$6(4/sWvo_uawfeuYxark10$5$0$7$4$\
6(4/Xj~hvqksxfzXbu80$5$0$7$4$6(4/wo~_xkvny~WgmduqWibxsjoX20$5$0$7$4$6(4/gltnXbnYovmbxcJ0$5$0$7$4$\
6(4/hnxbtkqo_ott~gdbR0$X3$XW4$2(1$_w3$s7$2$xD(3(2/Ymygl_fqZwnzagmwu10$X3$XW4$2(1$_w3$s7$2$xD(3(2/\
vmjxjYqmWvWyoy_yu10$l1/fdl~gZfpjXn10$l1/iZeymbvmWkc30$l1/qYfY~uixWk_wcm20$l1/kmzn~uixWk_wcm20$5$0\
$7$4$6(4/cgwgdofkhwudkivwjzwjrZfvmfs~WfoynrooltkeeayaYsevynptfZyyl_c10$5$0$7$4$6(4/W_bxfgajlqWpib\
WnYoxjZYfcjqrkr90$U/ioauixo_kdvWWmy~40$U/gsfWegaXl10$U/~cfkaqngyhccj20$U/fugmhqdYaXm~aYouWZtWbfXr\
oevj60$5$h1$c5$q5$r5(4/tswsws~crl10$5$h1$c5$q5$r5(4/aWXmkvmyemc10$U/wqaXsrtaphYbB0$U/dsakxZkeWl~c\
w~w60$U/pcbceapvcYgievaobf30$5$h1$c5$q5$r5(4/juxi_dhnyfl30$5$h1$c5$q5$r5(4/pehoohYuzmL0$U/WqqrWp~\
tsshYfufafqejd20$U/bxasnydzroD0$U/jmuyXypccpeqo~xXbl~cpiypcxvYuvyYmZecupdqbrr_lyuZm~uxpbnW50$U/ap\
rjxaqrbXmnsxaavl~wzptgpedfxsYfiqqI0$U/r~t~y10$U/gZYuZcZbjXjcrrr_tz~qfD0$U/erntz_elYguqtg_Wlhqdsgm\
_M0$U/grnhtWariYtvoizYWubcfnlb~fWhxlz10$U/fkzWpftvctywhdvvYwpifeXrh_usuau~hmtWjxo_Xkyrtavabzuqogd\
xoeodvaXXesw_ybpZlmZYmnmslp10$U/bnhyZYW~ftWousmytkrrqlwXplvobfaxvqXb_ssqWlgE0$U/ochlXpbsrzluwubXg\
dqkqnWnfrYhmverxypz40$l1/qjrgnufgoobvtaZd~eldE0$l1/pZdpjbpea80$l1/klfYuqtqmy~y~bbtaYoxB0$l1/lhft_\
kpea80$U/ygXyYveflV0$U/w_dnnrcap10$5$0$7$4$6(4/dWzWeXaxv20$5$0$7$4$6(4/WrgnWgi_R0$5$0$7$4$6(4/ZXt\
oyebzqrC0$5$0$7$4$6(4/qecirlqwfjzsnxsscD0$5$0$7$4$6(4/rYqvlhfc10$5$0$7$4$6(4/uiz~yjdz~juXnXaxhode\
bYv80$5$0$7$4$6(4/enhxltbhvs50$5$0$7$4$6(4/entvbqX~10$5$0$7$4$6(4/dchtrxjlk__A0$5$0$7$4$6(4/fjhbZ\
bZkgd_Zzpipweb10$5$0$7$4$6(4/d_yryglnfXy20$5$0$7$4$6(4/jWktcvzcn_soeludhtgwbxoftA0$5$0$7$4$6(4/Yi\
YqozahoYyoZmozsZr10$5$0$7$4$6(4/aY_aznwr60$5$0$7$4$6(4/du~ccZnxrvxigZbZlvsldadewpdYs__xxshnbvai~z\
~whdWlcayYjylo~jbcgib~uXnne~YdduwyXt20$5$0$7$4$6(4/Zj_kyaba20$l1/fqvZeljbqrlbvyuZY~iewYbaWwfvvYjp\
10$l1/gcbgunWdWpb~iugzqstrwn_mldqnYsyylp50$l1/joqdXggsZyaqdjfwbnvcs_scns_bagklfeg10$l1/wufkhcvwnh\
bWktp80$l1/qptYrruWWypzdpedynobbexiadI0$U/ZdokZifpXx_ntgmwdbd_degv_gvx_XjB0$U/mwlvyd~lfX20$5$0$7$\
4$6(4/bzisjuuod50$5$0$7$4$6(4/Yxlsi~mqWlE0$5$0$7$4$6(4/Zlpeb_yvblE0$5$0$7$4$6(4/dlclldhnd50$l1/cv\
~ammfscW30$5$0$7$4$6(4/iXajjvukuE0$5$0$7$4$6(4/bjhYlrjwrtYZ70$5$0$7$4$6(4/dmodzuWqn~vc_xH0$5$0$7$\
4$6(4/hnY_fmqvnkmyI0$l1/xWp_kewel20$l1/kuxwzqakA0$U/ugmd~risWXt40$U/qmjttyqzwvrsktoatzp~qZ20$gnA$\
2$xD$WB$he2(4/obrghJ2$ZC/$mK#0(1/$xF#1#0(2/oijyblgmuXlX22$ZC/$mK#0(1/$xF#1#0(2/nYptYoXzxxojO2$ZC/\
$mK#0(1/$xF#1#0(2/kwwWZikbjWl_N2$j1/$i8#0(1/$u6#1#0(2/Yexkmvyi80$5$0$7$4$6(4/ollytrxvfdm~zduYgii2\
0$l1/ZtdcjYeirclkgf~dvaergwapWfjokzgfXzjD0$l1/h~cjYxou_szisvwtukdkflq10$l1/fdZfmspg~ayisvwtukdkfl\
q10$U/iXWhm~wnZ~bZxgzsbcyXXgeppvX40$5$0$7$4$6(4/oltrhzuZpdzptYZH0$5$0$7$4$6(4/w_YfpddYvdoysyYqX50\
$5$0$7$4$6(4/ckuZ~tnaiolY30$U/Yjbwpxnsi~ouZdqgWwbXosxmanwwvhjrmwyxlwoD0$U/cfbdmtkvzZospXW~fn_10$5\
$0$7$4$6(4/behvcpme~fhqZeYt~90$5$0$7$4$6(4/XbYj_Ys~jXZZWxhlwsgr_lktWpkfovldiisYYvozXXcqytmecs_~ba\
Zrld_sxobu~Ymmyztmifjodf_dqpve_jmfdZlm50$5$0$7$4$6(4/spr~ryenwzzaid~wmjotgmwgmfnt70$5$0$7$4$6(4/k\
nZfelhzomkzkhqlxYjqfocJ0$5$0$7$4$6(4/fcvztczcxfcpaqh10$5$0$7$4$6(4/bw~janxywc~L0$5$0$7$4$6(4/yY~f\
uie~aiWoh~xYw_t~itdyzgrbo80$5$0$7$4$6(4/xoYuqzvpoomauocm~ao60$5$0$7$4$6(4/y_joanawgmwyujYmea32$~2\
/$~3#0(1/$X3#1$c3#1#0(2(2/kltmtmd~shis32$~2/$~3#0(1/$X3#1$c3#1#0(2(2/vkxXdymc~mstczf50$g2$3$q3$p3\
(3/yuchWwrwnouq10$g2$3$q3$p3(3/Xwl_Zskfm_WZuxn_50$g2$3$q3$p3(3/xmoYdh~_gbqvXcWwidY~W10$g2$3$q3$p3\
(3/je~zxqWzgWpg30$g2$3$q3$p3(3/oyhowXvYrcyE0$g2$3$q3$p3(3/fuhcpZfreuwh40$g2$3$q3$p3(3/touiWuujifl\
~kipaZobieuxZ20$5$0$7$4$6(4/imYmlkukilX~uZz_kqWik~ui60$g2$3$q3$p3(3/Wa~co~iccrmepjWyWgsiytr30$g2$\
3$q3$p3(3/ZirudvaeWfYncksizA0$g2$3$q3$p3(3/Wyyma_kam~e60$g2$3$q3$p3(3/YaancZufpagbwhimXo_rxpbgyy_\
n30$g2$3$q3$p3(3/ndrvfS0$5$0$7$4$6(4/wchiwkZnfbulgto~rgswfel_qr_yytveos10$g2$3$q3$p3(3/cecyohbWlv\
ynehf60$g2$3$q3$p3(3/xyYcsccdbZ_ypuhmmewx60$g2$3$q3$p3(3/skZavzfYynogXstcrquptA0$5$0$7$4$6(4/umZY\
hmrkzwqij~aXzqI0$5$0$7$4$6(4/~uzcjmgY_muWnufzusxunfevpqcfrfZ10$5$0$7$4$6(4/ZhflrzoYltcWf10$5$0$7$\
4$6(4/bbytzpzccaZWsjglF0$5$0$7$4$6(4/ondefmpYuxmvo12$j1/$i8#0(1/$u6$J$J#1$e3#1$p7#1#0(2(2(2$A$J#1\
$e3#1$p7#1#0(2(2(2$hk5#1$W2#1#0(2(2(2(2$tb1$J#1$e3#1$p7#1#0(2(2(2$tb1#1#0(2(2(2/Xs~zkxvibgZXA2$YA\
/$xX1#0(1/$aS#1#0(2/amukq_J2$YA/$xX1#0(1/$aS$zv1#1$dE#1$_m1#1#0(2(2(2$_v1#1#0(2(2/ykjlpvO2$YA/$xX\
1#0(1/$aS$zv1#1$dE#1$_m1#1#0(2(2(2$_v1#1#0(2(2/secirstd~mw22$YA/$xX1#0(1/$aS$zv1#1$dE#1$_m1#1#0(2\
(2(2$_v1#1#0(2(2/ecmmpi_suA2$YA/$xX1#0(1/$aS$zv1#1$dE#1$_m1#1#0(2(2(2$_v1#1#0(2(2/volqecleZfiswkl\
dxiYls_12$YA/$xX1#0(1/$aS$zv1#1$dE#1$_m1#1#0(2(2(2$_v1#1#0(2(2/Yeg_eziiWbqWo52$YA/$xX1#0(1/$aS$zv\
1#1$dE#1$_m1#1#0(2(2(2$_v1#1#0(2(2/ymvuuvmoXthbtsbuZ32$YA/$xX1#0(1/$aS$zv1#1$dE#1$_m1#1#0(2(2(2$_\
v1#1#0(2(2/bYfixnsszWWjaiz~vA2$YA/$xX1#0(1/$aS$zv1#1$dE#1$_m1#1#0(2(2(2$_v1#1#0(2(2/jmZpm~ns42$YA\
/$xX1#0(1/$aS$zv1#1$dE#1$_m1#1#0(2(2(2$_v1#1#0(2(2/qijqyng32$YA/$xX1#0(1/$aS#1#0(2/kibv~l62$YA/$x\
X1#0(1/$aS#1#0(2/ciYuniZelkvtrtrgke82$YA/$xX1#0(1/$aS#1#0(2/gec_Zlw_pT0$5$0$7$4$6(4/sY_outoWaf10$\
5$0$7$4$6(4/XzntadlrlP0$5$0$7$4$6(4/ZwxbZdowwrfaYjavthbvXrowrk10$5$0$7$4$6(4/uyidvmwimqfZo10$5$0$\
7$4$6(4/xmZygiZhmdYfvgvt73$~2/$~2/$~3#1(1/$X3$XM#1#2$v2#2$b2#2#0(2(2(3$XE#2$~I#1$1$u2$1$sC(2(3$c3\
#2#0(2$vI#1$1$e8(3(4(2/qX90$5$0$7$4$6(4/pndzyjdaeZx_W_icmeawiqlu__gYowYweXYmegxxylgzXmXhZbgcnrnqu\
ur30$5$0$7$4$6(4/lnxaXswhWxWyliyzd_zmfYwYhepgdiYztyrWotcfkltplcublcyv_beu_jocwaYvyanwgnXtwtp_Xyyp\
ot~cnr_Yr_~oW_pYfkrvZrrbtlsyns30$5$0$7$4$6(4/mnbZ~WcuqZxujy~gx~_dlskp_gujlttvqdzevryXrqXWttqeqnub\
yxqfbZ10$5$0$7$4$6(4/pithX_lwumXpobzfqYvlosJ0$5$0$7$4$6(4/hiYbntefmuYtjxYhiexxU0$5$0$7$4$6(4/ZXlz\
fjfkxzeqqzjgxheN0$5$0$7$4$6(4/cvWZxdjrvrfnxylyqnWswxjloijvpthXlglikkwbWksqt_ZhZ~oH0$5$0$7$4$6(4/Y\
jkdgdcndnr~ws_WgtqyhodnneoWolvlbz_jx~spW~sxj60$5$0$7$4$6(4/ektrimz_XpsbjXrmlekhD0$5$0$7$4$6(4/azt\
avxjxgohsxhud30$5$0$7$4$6(4/enxvfmbWXywXWZhrjail_hYvxxnurisyn~O0$5$0$7$4$6(4/pnduXwm_pgwXewi10$5$\
0$7$4$6(4/onduquYaqjxq30$5$0$7$4$6(4/XXrnlhfgtnowbaaikgh90$5$0$7$4$6(4/knXqW~nykw10$5$0$7$4$6(4/_\
qw~c~pzpZD0$5$0$7$4$6(4/hllrYotXmtmbZtqjg_thvzxx22$j1/$i8#0(1/$u6#1#0(2/npntcd~hpXaysutptbejbyclw\
_zf50$5$0$7$4$6(4/hltv~exeC0$5$0$7$4$6(4/qjpW~knpabafftXcucqcZp10$5$0$7$4$6(4/btp_khv~aqasamrjdYv\
b10$5$0$7$4$6(4/atvYusXrYY60$5$0$7$4$6(4/hndbYXlv~cYu34$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$X3$uZ1#3#\
2#0(3$c3$uZ1#3#2#0(3$he1#3#2#1#0(4(2(2/h_tZlmox10$5$0$7$4$6(4/bvt~Zovvof60$5$0$7$4$6(4/_ahdjeaj10\
$5$0$7$4$6(4/hlwkowrfpu60$5$0$7$4$6(4/hcaYror_iwyltjgscYto15$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$1/$X\
3$v6#0(1$uZ1#5#4#2(3|$tV$v6#0(1$v6#0(1$uZ1#5#4#2(3^$v6#0(1$c3$uZ1#5#4#2(3$he1#5#4#3#2(4(2^(3(2/we\
qpeepzde10$5$0$7$4$6(4/WlpasuZWufvqbrjiadoYtwhZf10$5$0$7$4$6(4/_cabk~llA0$5$0$7$4$6(4/afcqYgdyuei\
y10$5$0$7$4$6(4/eq_gvjvdz~b_YhoawbmXta__uzx40$5$0$7$4$6(4/gynzvYbbggu~pinjdp_deZ~cWZYigbmoZlA0$5$\
0$7$4$6(4/mkzZadbdbaohftcfR0$5$0$7$4$6(4/yukdh~u_hj40$5$0$7$4$6(4/oitjdfvitrynfes50$5$0$7$4$6(4/v\
srhXW30$U/WoZk~zsq60$U/qizezu_10$5$0$7$4$6(4/azipmzduw_nntYaWaZwI0$5$0$7$4$6(4/tu~jeXtpZ40$5$0$7$\
4$6(4/bnuzffbaXvkwK0$5$0$7$4$6(4/rpxgnWnvrvomZpgojznxkazXeZi__twlpbdeshnnaYgXgYhr_czxqrky_wXpZvzy\
_10$5$0$7$4$6(4/vu~aX_tnxZyrZp_dazvehXjdZk~rjr~aYoqztWikhadcchpurx_~rkagnlgmuhXvlnlnaxXeio~oZmYhd\
WaYdqkdm~fhifrbqefi__u~f_rnyrZwz_yvdgqbl10$5$0$7$4$6(4/dinajxwZqZmqus~_oebZXcZL0$U/sqelqwjmycsogt\
qyb80$l1/hbpoipujrxy_ijlqXfcduql_xscvqwmZnlriiYYonZhzxwfYo_r~ZXvvdudW_ugyys50$l1/grgjbkgi~kWcuZWY\
Xt~rgtq~ouiqy_Yw~eYcWgszlWbbpYxfjv~bYXmxcvmXXZyjoI2$j1/$i8#0(1/$u6#1#0(2/oZppnmj20$U/fcgsmvn~ytZd\
yaK0$5$0$7$4$6(4/oaghoWwrWwjYmvXgZypeWdhb_m_WtowYqYqxilxjwpWmk50$g2$3$q3$p3(3/WgnZlorivrWeY40$g2$\
3$q3$p3(3/WugWyWXjk~owifZtYnqnfqf40$g2$3$q3$p3(3/wmvwkrjhccf_n30$g2$3$q3$p3(3/rcgzrbW~smjw70$g2$3\
$q3$p3(3/xYqqvwuer_aw~20$5$0$7$4$6(4/ssWrYbyegE0$5$0$7$4$6(4/csknlmbyWyq~zcvvvelru40$5$0$7$4$6(4/\
nYf~tyavchtWuygxipwdyza40$5$0$7$4$6(4/vsqdqqroertohqspsg10$5$0$7$4$6(4/ouxexddwvdgwgpijI0$5$0$7$4\
$6(4/tsbyvqhvxWzk90$l1/imejszthYWcpuD0$l1/cziyebsZdM0$l1/bdkoZcrWb60$l1/bd_rb_xf20$l1/sokaxfakA0$\
l1/WalfdonK0$5$0$7$4$6(4/brfiu~jpqH0$5$0$7$4$6(4/cvpZeZfoltzyqouyq10$g2$3$q3$p3(3/qurzwu~d~duiWrb\
op_ufa30$5$0$7$4$6(4/gfowuzoddbqqwWfG0$5$0$7$4$6(4/gtjyZwslXdr_wzU0$5$0$7$4$6(4/XpvjgxZneYpl_c20$\
5$0$7$4$6(4/aiWu_vhlnbdhWrslj_oczXlZcrdri~70$5$0$7$4$6(4/aznnsWcrkxhpxufZ30$5$0$7$4$6(4/atcbbno~W\
ZgWsiueYatoWZthaugjsbXtptlemjji_~hywjadpmjizbt50$U/ZWZ~dtkYpmdyh50$U/WcleqyavxbYvfge~txkgyawtbrwh\
_cdgkozhcupqgcgnu70$U/hZYvdzpkpiiypcznYen_zZb_tbipfgpqXoWrdnZbhZwWxWhp40$U/iXanycunbWvaYnwqbntdwW\
Yy~thmyteehlldQ0$5$0$7$4$6(4/mlxqdnbkjZoiziWrfnbnp~ivqqzkws~geityuWmhxvgxooiZilwD0$U/fvvjiXtql12$\
j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/ucmjxxmom_zsa10$5$0$7$4$6(4/movexxjqJ0$5$0$7$4\
$6(4/lcbzvotuyn90$5$0$7$4$6(4/YWfxiW_sgsqaxzk20$5$0$7$4$6(4/iZqhxdP0$5$0$7$4$6(4/asgczhbc~ugzlcsu\
~sbM3$q4/$gM#0(1/$aw2#1$sP#1$ix1#1#0(2(2(2/$jG$np3#2#1#0(3$pp3#2#1#0(3(2/mqlddfdrraXtxcYvsm53$q4/\
$gM#0(1/$aw2#1$sP#1$ix1#1#0(2(2(2/$jG$np3#2#1#0(3$pp3#2#1#0(3(2/nynmmhosgudilyt~sdm52$j1/$i8#0(1/\
$u6$J#1$e3#1$p7#1#0(2(2(2$tb1#1#0(2(2/cuh_ztbfi33$q4/$gM#0(1/$aw2#1$sP#1$ix1#1#0(2(2(2/$jG$np3#2#\
1#0(3$pp3#2#1#0(3(2/uio~~jhgxcqgtpmt64$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$\
W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/hznrishZnudoqZongeak14$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#\
2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/ghrZ_Wnvk94$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2\
$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/evk~vlgyXjoowd50$U/dxaaZhtjnexK0\
$5$0$7$4$6(4/_cvvlvzxiqxG0$5$0$7$4$6(4/xgdxYui~hp_lactpdszlrjd20$5$0$7$4$6(4/axqcaup_yeosnYyn90$U\
/egqqb~bfnWpYru80$U/sozvpnxvvWbslzmk~nj70$U/XoYuhbqmlzvc30$5$0$7$4$6(4/YYvfedocchugmbeopXavixlzjr\
~wufXX50$5$0$7$4$6(4/gkeukmc_sqtzuhxqcysYdpvryuxefwnxWtWXpD0$5$0$7$4$6(4/Wibxo~fo70$5$0$7$4$6(4/f\
oppcudrfkgxe_nsfkfhmhzccmWqjyj_eS0$5$0$7$4$6(4/Yumw~qzquelpsqre10$5$0$7$4$6(4/icqodsXqlW_ndadvc40\
$5$0$7$4$6(4/b_oXkbeapvlZantudfidscdxydYzgkgeeYmd20$5$0$7$4$6(4/yaropW~xgzZfwwwg_uYxfqne_bfzvsXnp\
hnujWpXajer10$g2$3$q3$p3(3/qmoumc~wzuavZhWH0$g2$3$q3$p3(3/mmkwdkgr_grykcot30$5$0$7$4$6(4/xYqu~mtm\
v10$g2$3$q3$p3(3/Zgczkfcq80$g2$3$q3$p3(3/qWjigWkeyYugliwaz10$g2$3$q3$p3(3/pWv~uarYzitgpdWdnh10$g2\
$3$q3$p3(3/oZzf~phg20$g2$3$q3$p3(3/lprwZlcbmb40$g2$3$q3$p3(3/gmirxwux_rzpjhm_ekZXjfizl90$g2$3$q3$\
p3(3/yWzxz_cZikfrWkxXtxskewsfr50$g2$3$q3$p3(3/iovrhjY~jnma80$g2$3$q3$p3(3/kmkngwkpbqzljqYectuhB0$\
g2$3$q3$p3(3/nwxgYh_azvewj10$g2$3$q3$p3(3/tawp_hrjq30$g2$3$q3$p3(3/msWk_hrjq30$g2$3$q3$p3(3/wYvmd\
xYcV0$g2$3$q3$p3(3/bwhpwnearZ_hT0$g2$3$q3$p3(3/eqlhyjqZgrascihzvghywwluoaugxYjYcfzjujrspprn_Zugdl\
lxhs60$g2$3$q3$p3(3/lYksxclkXhxamZrk__zsnYYs20$g2$3$q3$p3(3/eagXbyzp~wXcora~nwq20$g2$3$q3$p3(3/jd\
hzrhh40$g2$3$q3$p3(3/ciwZngXfgdgybsmrdoinh80$g2$3$q3$p3(3/eerkacqvmahpqlneg_flr_rh10$g2$3$q3$p3(3\
/WWepyvqmrhgmdo32$ZC/$ju1#0(1/$xF#1$ku1#1#0(2(2/ieahbwlncyypbq82$ZC/$ju1#0(1/$xF#1$ku1#1#0(2(2/fW\
jyzp~svbvmew42$ZC/$ju1#0(1/$xF#1$ku1#1#0(2(2/dgXspcm22$ZC/$ju1#0(1/$xF#1$ku1#1#0(2(2/WYvi_Yd34$j1\
/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/elndc\
Zl14$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(\
4/nrfkbih42$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/wusyaWI0$l1/lkjeeoZvWB0$l1/uwrWbus\
tnyn10$l1/dZYnvdl80$5$0$7$4$6(4/igcmyxkwA0$l1/~yZYmirnp14$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2\
#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/~synngp12$j1/$i8#0(1/$u6#1#0(2/rYpYYvmikhe\
fXlnckqiU0$5$0$7$4$6(4/xgsloibbrjahqjrduxszlkbyamvWgwtbyofnax32$pT/$pW3#0(1/$_s1#1#0(2/ecwxbgbmgl\
vm30$5$0$7$4$6(4/gebiivniqu_O0$U/kmZyXyldvX90$U/YlZkWoqgf10$U/eqZryxfgvumk_vmi40$U/tjX~ih10$U/rcb\
kcg10$U/ziy_xuiyusbivC0$U/oytyowibiirxkpyoB0$5$0$7$4$6(4/drldoqpYjjnf10$5$0$7$4$6(4/nqwcwXfiphqui\
vdY_aC0$5$0$7$4$6(4/dnfmYtYjyvpjrplmh_relmfxl_wchqgpd_YxjhwznzzmilffuecZxdvtumn30$5$0$7$4$6(4/hrn\
_soWic10$5$0$7$4$6(4/muhubldZeA0$U/zqwXckzfYiy~rdqoB0$U/XyxYhvvvicibmhnvkhe20$U/tlfsardtA0$U/rljx\
xjwa70$5$0$7$4$6(4/cycmXk~yj_wbZopesr14$_9/$~2/$~3#0(1/$We3#2(1/$X3$hz3#3#2#1#0(4$zq2$2$ov1#3#0(2\
$c2#2#1(2$lH$mf2#3#0(2$XV$ov1#3#0(2$nJ$ov1#3#0(2$mf2#3#0(2(2(2$c8$c2#2#1(2$_7#2#1(2(2$XV$c2#2#1(2\
$nJ$c2#2#1(2$_7#2#1(2(2(2(8(2/xcrZcwojplsp~yvdsYWI0$5$0$7$4$6(4/wibfpvef81$_9/$X3$la3$tB$h2$B$1$1\
$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B$1$1$C#0(1^\
#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B$1$1$C#0(1^\
#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C#0(1^#1(3$L\
#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(\
2(2(3$cI#1(1#0(5^(2$gd1$h2$B$1$1$C#0(1^#0(3$L#0(1(2$g8$h2$B$1$1$C#0(1^#0(3$L#0(1(2$eA$B$1$1$C#0(1\
^#0(3$L#0(1(2(2$cI#0(1(3$mo2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$g8$h2$B$1$1$C#0(1^#0(3$L#0(1(2$eA$B$1$1$\
C#0(1^#0(3$L#0(1(2(2$cI#0(1(3(3$c3$la3$tB$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2\
$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$\
B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$\
B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C#0(1^#1(3$L#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1\
$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2(3$cI#1(1#0(5^(2$gd1$h2$B$1$1$C#0(1^#0(3$L#0\
(1(2$g8$h2$B$1$1$C#0(1^#0(3$L#0(1(2$eA$B$1$1$C#0(1^#0(3$L#0(1(2(2$cI#0(1(3$mo2$h2$B$1$1$C#0(1^#0(\
3$L#0(1(2$g8$h2$B$1$1$C#0(1^#0(3$L#0(1(2$eA$B$1$1$C#0(1^#0(3$L#0(1(2(2$cI#0(1(3(3$ry4$tB$h2$B$1$1\
$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B$1$1$C#0(1^\
#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B$1$1$C#0(1^\
#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C#0(1^#1(3$L\
#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(\
2(2(3$cI#1(1#0(5^(2$gd1$h2$B$1$1$C#0(1^#0(3$L#0(1(2$g8$h2$B$1$1$C#0(1^#0(3$L#0(1(2$eA$B$1$1$C#0(1\
^#0(3$L#0(1(2(2$cI#0(1(3$mo2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$g8$h2$B$1$1$C#0(1^#0(3$L#0(1(2$eA$B$1$1$\
C#0(1^#0(3$L#0(1(2(2$cI#0(1(3(3(2(2/ykjlpvO1$_9/$X3$la3$tB$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C\
#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1\
^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1\
^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C#0(1^#1(3$L#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$\
L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2(3$cI#1(1#0(5^(2$gd1$h2$B$1\
$1$C#0(1^#0(3$L#0(1(2$g8$h2$B$1$1$C#0(1^#0(3$L#0(1(2$eA$B$1$1$C#0(1^#0(3$L#0(1(2(2$cI#0(1(3$mo2$h\
2$B$1$1$C#0(1^#0(3$L#0(1(2$g8$h2$B$1$1$C#0(1^#0(3$L#0(1(2$eA$B$1$1$C#0(1^#0(3$L#0(1(2(2$cI#0(1(3(\
3$c3$la3$tB$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(\
2$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e\
9$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h\
2$B$1$1$C#0(1^#1(3$L#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1\
$C#0(1^#1(3$L#1(1(2(2(2(3$cI#1(1#0(5^(2$gd1$h2$B$1$1$C#0(1^#0(3$L#0(1(2$g8$h2$B$1$1$C#0(1^#0(3$L#\
0(1(2$eA$B$1$1$C#0(1^#0(3$L#0(1(2(2$cI#0(1(3$mo2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$g8$h2$B$1$1$C#0(1^#0\
(3$L#0(1(2$eA$B$1$1$C#0(1^#0(3$L#0(1(2(2$cI#0(1(3(3$ry4$tB$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C\
#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1\
^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1\
^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C#0(1^#1(3$L#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$\
L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2(3$cI#1(1#0(5^(2$gd1$h2$B$1\
$1$C#0(1^#0(3$L#0(1(2$g8$h2$B$1$1$C#0(1^#0(3$L#0(1(2$eA$B$1$1$C#0(1^#0(3$L#0(1(2(2$cI#0(1(3$mo2$h\
2$B$1$1$C#0(1^#0(3$L#0(1(2$g8$h2$B$1$1$C#0(1^#0(3$L#0(1(2$eA$B$1$1$C#0(1^#0(3$L#0(1(2(2$cI#0(1(3(\
3(2(2/duwlqjxyB0$5$0$7$4$6(4/kY~uyvgytd~Xcz_10$5$0$7$4$6(4/f~jZytgvj80$5$0$7$4$6(4/WvWbllfWlnuwre\
XZ~nmnyqzwqxZ50$5$0$7$4$6(4/dnZYhfrZnrWH0$5$0$7$4$6(4/opxpeek50$5$0$7$4$6(4/hxfefqjgzP0$5$0$7$4$6\
(4/hlrvu~qniasnL6$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$s3#4(1/$X3$\
kM#5#4#3#2#1#0(6$mH#5#4#3#2#1#0(6(2/ZY_xZXvfxsvxkXqzdbD0$5$0$7$4$6(4/kWvayzzok_~W40$5$0$7$4$6(4/k\
ioxiYt_iZdiWrre~umqudu_e90$5$0$7$4$6(4/naqkqmjfd30$5$0$7$4$6(4/akxxnngcybikeh_unygfWldhlqxc10$5$0\
$7$4$6(4/fnpvnknX~oikczWyngpgyvhphbpy_xiZogqXhex_atzzmkvpwXgpZc_qkcYqZsjyiwkixjhWu_qWgtebe10$g2$3\
$q3$p3(3/qcwWXaw_qnnh~vykwuhH0$5$0$7$4$6(4/bnWtWfhwzxhlvWuuorZyi80$g2$3$q3$p3(3/aihauezY40$g2$3$q\
3$p3(3/qckzs~llciD0$5$0$7$4$6(4/ZtWmggobZj_zcet10$5$0$7$4$6(4/fnZ_~qu_ei10$5$0$7$4$6(4/lkXatcfl~s\
asgzyhqmh30$5$0$7$4$6(4/WjpsX~oWvi_cti~bYZyl20$5$0$7$4$6(4/glhbtlcdmumyr50$5$0$7$4$6(4/Wbyq~Xzrm_\
fojdWoxm30$5$0$7$4$6(4/enlfXY_izhznhrqmhzswvYebZvnobxnT0$5$0$7$4$6(4/epdjgi~ZlqcYjrjxiX80$5$0$7$4\
$6(4/ZjoWrofzqt~fZYbkmstaWbzmgupV0$5$0$7$4$6(4/tmXorZw_sYwXkr~_pzG0$5$0$7$4$6(4/tkYgvhoquemblsdjk\
yluaupzmzN0$5$0$7$4$6(4/smuZleqibmvilw50$5$0$7$4$6(4/bovkbWaH0$5$0$7$4$6(4/cnhxnmxxvi90$5$0$7$4$6\
(4/arlrnYYwlvv~js~p40$5$0$7$4$6(4/Zhbmeegfm~bZocconhisqzph90$5$0$7$4$6(4/osf_dtmlkyijWtofeXhdueji\
wXbcj20$5$0$7$4$6(4/Zh_nf~rnekjrai10$U/emug_qsnWcomWqofwjWxn30$5$0$7$4$6(4/k_xYkXgxwyXcrepcaxukpf\
XjipnpcyYwZfXlbkdrXXmD0$5$0$7$4$6(4/wmjfyetpmP0$5$0$7$4$6(4/Xbuyzggr~bhgivjrcgclhilejpcgF0$5$0$7$\
4$6(4/Ymus_dYkownfn__d~P0$5$0$7$4$6(4/njhXkrcrgbwQ0$5$0$7$4$6(4/anocurqXvieXomrXbokylYdibdofv30$5\
$0$7$4$6(4/flZltyid~xYdsoyx~ztolYzuZivuY50$5$0$7$4$6(4/Zw~XlcenbcxnhtXdR0$5$0$7$4$6(4/_qwrmzY~X70\
$5$0$7$4$6(4/b_hZc~tztj__e30$5$0$7$4$6(4/na_ojWX~qpukwtuZS0$5$0$7$4$6(4/kicpksebkYhA0$5$0$7$4$6(4\
/kYabvpi~pj10$5$0$7$4$6(4/__jjxufwaYxI0$5$0$7$4$6(4/X~vvik_~ohrj~wqlulv_qlybh~rbvbwWrusmindggedlo\
izbjihvalwcftidfqsZZXkqYbgY20$5$0$7$4$6(4/ZjhstlXZlshwmblmpkeWjgyW~fyj_zfubve_p~yzwZbs20$U/kyb~_a\
nrr20$5$0$7$4$6(4/za~ypibi10$5$0$7$4$6(4/ZhicffZxhvcjyb_Yeeu_W90$5$0$7$4$6(4/ecubfbE0$5$0$7$4$6(4\
/eurrgwkskexcilYdvnsYqYyqwdw80$5$0$7$4$6(4/hzjXsmZhYqdgv_wwYYmhcZiboaoluwysrxl20$5$0$7$4$6(4/hz__\
uqnpwolZl_vtydyvefZl_Zum~yXoxlov70$5$0$7$4$6(4/bagjrcxZnb_q10$5$0$7$4$6(4/pwhWvezajtjg10$5$0$7$4$\
6(4/qWvukozue~prh_ei_60$5$0$7$4$6(4/YZqpxfntx_Zqy30$5$0$7$4$6(4/Ynbgw~bh_ap_ieYqiX_12$~2/$~3#0(1/\
$X3#1$c3#1#0(2(2/f_imiuvpl12$~2/$~3#0(1/$X3#1$c3#1#0(2(2/nd~d~nj20$5$0$7$4$6(4/qmZopzxvO2$~2/$~3#\
0(1/$X3#1$c3#1#0(2(2/oovcclWmZtzttnnf82$j1/$i8#0(1/$u6#1#0(2/ieWvorflkxm12$j1/$i8#0(1/$u6#1#0(2/q\
exisarcZxjr12$j1/$i8#0(1/$u6#1#0(2/muwpZyiboizuxutqonhumvWcxlslpmozsZkfesolW42$j1/$i8#0(1/$u6#1#0\
(2/xumouyc~mXxWgtA2$j1/$i8#0(1/$u6#1#0(2/sokaxfakA0$l1/ga~drmipxr~ZyT0$U/tmvqrWr~kbZmqWyy10$l1/rW\
qtjlvyywWgdqvZqzfxu40$l1/vizoYnk_~YrqA0$U/ZrjjzZsiaoZxcsuA0$U/YrmXxqzfszod~bazM0$U/xZZutzeYrgxYZ1\
0$U/enhfgnbxjrxchsupwrfxXifjYzzZoumwrggZp_htdmpklnZ10$l1/cmzqzor90$l1/Wvcjluncrqaf30$U/xuhjipn_yn\
vaqtzP0$5$h1$c5$q5$r5(4/fkYgbgoYkWh_ikXxk70$U/fpzc~~bughyato60$U/vtbmiWklWakYa~msw40$U/XpZmy_ppsw\
vizlh_jjfwgjjrYwbregzWciaxpwzjYm30$U/WiifeccqZyovlxlx~qYtWlum_40$U/Zcroy_ef_Wj~YJ0$U/oo_uj~oZJ0$U\
/jYaibdiio10$U/bWkzmnpmkjxkkaanaqih10$U/tgspkpre_psnwptijgonxeYeydaqqona~vvyfZXygX70$U/cYlz_d_Xi~\
fy~pD0$5$0$7$4$6(4/qvkm50$5$0$7$4$6(4/w_nmqrffpvfgazelD0$5$0$7$4$6(4/m_tgrvszxhmtXA0$l1/~sjaiYYWs\
vZxXigmxxirZZw80$l1/XxcranjXttbmx_hqyboie~mweresvruyZoga_vs20$l1/_wmdWYedYWrlxwzucpp_vvbsr_jthetl\
cioY~10$l1/alxtmaWkoyXcroxvjwnkrqYkdaqllw70$l1/fzfcbs~A0$l1/~ef_unrptZ~ZYw~dczxl__iuWe_aB0$l1/enl\
vwniadsfsbYvrnxzwx20$l1/b~dsmrngnurhaha~WygytfYzax_joraYyrip60$U/gnxrtivly_qWmzf_jbttenZWyZuWfuZO\
0$l1/dtcvoavpX_lxigZgfadvlQ0$l1/btoWXznoskzpmWkkjmo~waZ10$l1/fnxz~vx~apX_cYcaZkYpoK0$l1/iXmmsnXai\
skcukgjK0$l1/blseYzwcpwo~rcX_yjbyounWydXg~cWgtXzq60$l1/YXXxYg~~~nnv~msmrldtWkpugteWambaqyeuzscwel\
~YwhvS0$5$h1$c5$q5$r5(4/gnlnXujmqhpnI0$U/gfzXphyqxiX32$j1/$i8#0(1/$u6$J#1$e3#1$p7#1#0(2(2(2$tb1#1\
#0(2(2/jofX_ept~ef32$j1/$i8#0(1/$u6$J#1$e3#1$p7#1#0(2(2(2$tb1#1#0(2(2/WYkhsaitvrA2$j1/$i8#0(1/$u6\
$J#1$e3#1$p7#1#0(2(2(2$tb1#1#0(2(2/vq_ZhgwkirtnWk_pnw10$5$0$7$4$6(4/qihxnejoluwynjhaclctj10$5$0$7\
$4$6(4/nslvaXwycmxr30$l1/phpW~nj20$5$0$7$4$6(4/omoyWaayvK0$5$0$7$4$6(4/XpWWdodgx_igYljsooirrxXpL0\
$g2$3$q3$p3(3/dyyZnoedWpQ0$g2$3$q3$p3(3/wqgxu_whcorsezU0$5$0$7$4$6(4/qydwiomtc~jprWZkWhkymasl20$5\
$0$7$4$6(4/gllbXzljtgpyazndraXnn~80$5$0$7$4$6(4/kwmerxqoxfzXxegnpucerqbr_u20$l1/hfbyqXW40$5$0$7$4\
$6(4/bznscojecYif20$5$0$7$4$6(4/vyYWbsu20$l1/Ydfjcrf_Wdfi20$5$0$7$4$6(4/X~smopsxshjjygieecdvZjiav\
thnzijwvcZbvyqWkuZrXzp20$5$0$7$4$6(4/n_YxbZueZkZ_zioxwsrmu_rarjtlvZpkxrnisZoyWginZd_~gupiwWzZdxtj\
10$5$0$7$4$6(4/xcxrXh~bnwxYyqjXpYpnkfxcbgbjoflrZhorerYWZbqWtuZbYaqpjxlwZ~tavu50$5$0$7$4$6(4/WflgY\
qvmobvlXnanrbbzYpXX40$5$0$7$4$6(4/cbitfiO0$5$0$7$4$6(4/igcXflsyg10$5$0$7$4$6(4/dfczsuvasB0$l1/nwn\
rbmzWob~enYsetpxZvfmhZYukkiwm10$l1/nexYzWuYzwtWdov~cjbZykWpettpXWuphfm20$l1/lqfuyu~xYwllenxWfyWjf\
akpXjyWusfjXrA0$l1/jktrpua_ywrmmseqkjzsv~itjglzYbrsmg50$l1/cgi_X~uZw_nW~weaqXauyZobheceaZodtoW50$\
l1/nizvw_W_nZmxtcyzbl_sWydYqYtgtzdV0$l1/mpxgqzwxYmbxcfkvdl_fjgYdguWccdfbWfeklXhdudgnhM0$l1/lphiqX\
gor~WXbvsxwlrWcqxjA0$U/gsprntzZaxxq52$j1/$XZ2#0(1/$u6#1$~F#1$tC#1$YZ2#1#0(2(2(2(2/llvgggoN2$j1/$X\
Z2#0(1/$u6#1$~F#1$tC#1$YZ2#1#0(2(2(2(2/XWjpwhejjZplgU0$l1/epX_h~ttr10$5$0$7$4$6(4/hnZgsmO2$j1/$xG\
#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/ikumYq_h~hpltZlhpyvZyjpWkzaP2$j1/$xG#0(1/$YF#1$tC#1$\
tG#1$zG#1#0(2(2(2$yG#1#0(2(3/nokvydYelYmXyWaI0$l1/gltjyaujcWcWj_o_Y~yfbsocdvfO0$U/iZyzknhhq~lXdwa\
bid90$U/iXml_lorZZ_tjokrZ_tzdpWhlonkpjZjjZej_htkpgvjlXcI0$l1/iXegxlscwWmg_sogXnhitym~Xg30$l1/kpbk\
tcwqs60$U/W~w_rW~dfw_we60$5$0$7$4$6(4/ldv_syWvzP0$5$0$7$4$6(4/Yd~XtYalzqpkkq90$5$0$7$4$6(4/ljnyju\
vdaXnspY10$5$0$7$4$6(4/cYklmgrdtZgWk~gnE0$5$0$7$4$6(4/negYinqsbu10$5$0$7$4$6(4/jopwvsofW10$5$0$7$\
4$6(4/zaeuaxgiZWyfnpZippY_gghmnmWdwul_vt~60$5$0$7$4$6(4/WvtbfbemWfXlzzyfs__holvycXme20$5$0$7$4$6(\
4/iqvXfwWitbhjU0$5$0$7$4$6(4/kknXdjoYjmWn10$5$0$7$4$6(4/qefpljbcopqftuvxflt40$5$0$7$4$6(4/Zqqb~Ye\
rodkmazvYZxqne80$5$0$7$4$6(4/bsrZbhcZchxhdlfrnqWqzlYgcfo_acamtpgzcyukfkfXhq_~fyjymodpvm10$5$0$7$4\
$6(4/_rcqyF0$5$0$7$4$6(4/wYaksgxown10$5$0$7$4$6(4/pZZqmrbWYxwH0$U/WjrvwrP0$5$0$7$4$6(4/vp~zvWvnhs\
v_WtYWxsZchbouZllmanthZqqteusndlXql~ryjW_xWqrgqmyaY_qZZiZgmvpfs_gaidgegcXqriplbpsopcc_fT0$5$0$7$4\
$6(4/YtjancxakpXleafZwxakdsdmpmYojctohlis10$5$0$7$4$6(4/fslvyvtYnosksfyeryW10$5$0$7$4$6(4/mfxefx~\
Yxzodrtpz40$5$0$7$4$6(4/e_czbpdxnkll_fwgwwldbhxsl10$5$0$7$4$6(4/avyyhgnyexietqogkqZf90$5$0$7$4$6(\
4/Zrooi_ZqrmdbddYhWcgY10$5$0$7$4$6(4/Xplktu_eXZuvtk40$5$0$7$4$6(4/xuvmvakjqjgvuucvmkrim40$5$0$7$4\
$6(4/jzWnaYqgf90$5$0$7$4$6(4/nnpx~ZZj~omw_mmxwqihdcxap10$5$0$7$4$6(4/zWgirbtZqP0$5$0$7$4$6(4/bxlW\
_fvsiWjZZmhdkrkoehhgvZi_juwXztms_y30$5$0$7$4$6(4/xWvontzmc20$5$0$7$4$6(4/ktlqZbij10$5$0$7$4$6(4/e\
Yqepfjctfh10$5$0$7$4$6(4/doznZbXjXwvscfn~W_pn80$5$0$7$4$6(4/cqdryprZqwqdkf~jqWoshbvYtwuszpdkcWgyt\
iwYYmmoijzylpvbfct13$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/lkYldYoYxkxYdcjoyJ3$~2/$~3#0(1/$bB\
#1#0(2/$g2#2#1$nD#2#1#0(3(3/Xecjx~XWiyqrbkbjrd30$g2$3$q3$p3(3/nexrktzuyzp_sU0$g2$3$q3$p3(3/pmedZo\
wlbuWyohWbijdWfoP0$g2$3$q3$p3(3/WalfdonK0$g2$3$q3$p3(3/nebWnnlv70$g2$3$q3$p3(3/Wcrahd~YhubqrouugZ\
rfpijuywqZ80$g2$3$q3$p3(3/rkyzlztooYjYvzjgYZatZM0$5$0$7$4$6(4/YhvtheWxnK0$5$0$7$4$6(4/gsbbhcZbqaj\
~P0$5$0$7$4$6(4/hcgiuezWheroZsP0$5$0$7$4$6(4/nppYa__jzqmfdYrj~fqmYbuZw40$5$0$7$4$6(4/duhXpspwwWXk\
y50$5$0$7$4$6(4/hmyshbxdw30$5$0$7$4$6(4/qhjhcfjwZ30$5$0$7$4$6(4/Xlvkommefqng10$5$0$7$4$6(4/ykX_Zt\
o~qZxdepaaxhbdsjdbupcoqc30$5$0$7$4$6(4/k_dzvkcmnpc~aagq30$5$0$7$4$6(4/XX~grntaZobXempsz10$5$0$7$4\
$6(4/qnr~jgWokodrfeoodxkiuaoiwefaczclrYXqzjmpZknaZYcghxgZqWxyaudwd_mgtl_brm90$5$0$7$4$6(4/llxabzd\
zeWdxx_plrorxn_WqelWrfbXpXjzZdjvvYeektXdYfewjk80$5$0$7$4$6(4/nlbZveYimhysXYpymbZabYg_yailcsjbbitX\
WjgvyglomxqfobajkjncWYo_pXoD0$5$0$7$4$6(4/pjb_rYn_mXtzZivcZpiipcsgchojqzlC0$5$0$7$4$6(4/mpxgXXzfb\
XH0$5$0$7$4$6(4/dpfxuvylnumbxnis~feXYakxqlXloYgssj~bsC0$5$0$7$4$6(4/jltwckdevrjYsflojn_ndxgadseie\
ZYb~WbZlpmYurfz_m~_W10$5$0$7$4$6(4/llrfyhmU0$5$0$7$4$6(4/xWfjq_usvz~wfrXlgxeckkaoi40$g2$3$q3$p3(3\
/qffgZsdX_A0$5$0$7$4$6(4/enxvnxikiX_cWrsmwj90$g2$3$q3$p3(3/gymXnrcefcigrldl50$g2$3$q3$p3(3/ymutzZ\
bf_kd~sYz~~10$g2$3$q3$p3(3/cquhqlqyziZqpqXpXpyyrF0$g2$3$q3$p3(3/YuwuXd~uiyjYU0$g2$3$q3$p3(3/or~pZ\
ehyi~pWzwf80$5$0$7$4$6(4/nnpxfe~Z_cgaz_pYc50$5$0$7$4$6(4/ojZfhWsaklfq30$5$0$7$4$6(4/mlrWrgqp~xaXu\
90$5$0$7$4$6(4/bXqlzmgZYph_ccjhXqiZskXbmgshh_ZzpmdWZmes30$5$0$7$4$6(4/olv~gxYWwhxexif12$j1/$i8#0(\
1/$u6#1#0(2/pofXtjxnelhYu60$5$0$7$4$6(4/epZgoofzzfztgyP0$5$0$7$4$6(4/ebkdfenpfeonbvya_ltgmztX12$Y\
P/$~2/$X3#0$i4#2(1|$tV#0#0$i4#2(1^#0$c3$i4#2(1$tH#2(1(2^(3(2/Wo_q~cif50$5$0$7$4$6(4/ZynsyZmjmo~nx\
vtqXprknbenXwxz_22$j1/$i8#0(1/$u6#1#0(2/jpp~xudoYZ_pzaiofgdlwmWWxWa_M0$5$0$7$4$6(4/YdYhrnsfYxjbgu\
vXF0$5$0$7$4$6(4/bgse~idk~XvyZfx~WbXWfablikpwk_dd10$5$0$7$4$6(4/cxpnwu~pgogtz_nrnoWqz~nbofkw~T0$5\
$0$7$4$6(4/mbZqxhag10$5$0$7$4$6(4/kbhZtnvmo_uauzakafYhsfmqWwXyquuY~v30$5$0$7$4$6(4/cXxoWpjkdxnsnp\
_ednt_mzqa20$5$0$7$4$6(4/WziftpfevWdznyB0$5$0$7$4$6(4/ckujeeveprlpxdttt_mXhbeymqipdnsnip~fuP0$5$0\
$7$4$6(4/jqavjXgaogccWeuxllefux_nWahXsykkZXP0$5$0$7$4$6(4/ZkYcchlmynG0$5$0$7$4$6(4/ymkiysH0$5$0$7\
$4$6(4/ojrW~Xlejc10$5$0$7$4$6(4/ZXb_x_ifzwjhlZhYXoserpbqi20$5$0$7$4$6(4/ukumsqwhutZdXbkhbtZZlvrwW\
mfeYayhzf10$5$0$7$4$6(4/~qwtaxndbteeYsxzdYWzU0$5$0$7$4$6(4/_mZWXWni~qrfXfWb50$5$0$7$4$6(4/Zd_rrZZ\
WmdYrsqWpsmf~yixtk30$5$0$7$4$6(4/ap~jqlpwzztlcoWXYXubrvteou~o_bnz20$5$0$7$4$6(4/_ucyjhajprjxzrhoj\
bptlsbXytcpsg_ywxZ60$5$0$7$4$6(4/_slioWzqzcshmfsoeup~dYkfrvxXG0$5$0$7$4$6(4/Xxlpla~uyYmsbakzuao_s\
pngqWos10$5$0$7$4$6(4/vpvofrZr~bZpcnlaxtjwpyeqyhb_mgvsWdiajpZccXcazsfpxocahzcjxrsx~fnaceqWlzw_sE0\
$5$0$7$4$6(4/uWuwbku_q~_vmfwWyxfxcidhmsdhnpfWygknmy_nekzlrahrZZqjcoo10$5$0$7$4$6(4/zuocpfWkvmsXyx\
20$5$0$7$4$6(4/ooZeaYqnaygcmU0$5$0$7$4$6(4/~kxqXYnwpcM3$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(\
2(2(2(2/$g2#2#1#0(3/fgyutrxsx_uuP3$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/c\
Y_YwifuquhZcYk20$5$0$7$4$6(4/koYr~gqqclre~shWXqgdWposdninYe_lrfiwox_iWoXbZvjoxZplipZ30$5$0$7$4$6(\
4/woZgktvjmqwuvd~~nepsupatofZepz_zzmlhWpyd10$5$0$7$4$6(4/sovwhZpbfwhzqapqhgtohokrutwmhakrocqP0$5$\
0$7$4$6(4/burXllpzolwjg_Wfvoabyd~YfngqnldWd_kcn~z40$5$0$7$4$6(4/mbzhg~jzn50$l1/jfjlel40$U/xlbpp_m\
zidYlczrmidtsYZjvlWbd~jytyB0$U/fsrovwidcgsetxYsala73$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2\
(2(2/$g2#2#1#0(3/rgnkiWl~uyD3$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/qwhZdi\
ldjquE3$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/qydXlrZachg13$~2/$~3#0(1/$uD\
#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/csllnXc53$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2\
(2(2(2(2/$g2#2#1#0(3/wubXjuxY63$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/koai\
dbfk~mp~tpeZzZgZwhZ13$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/cu~menhfzecmyn\
WgXZma_hZlb13$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/pyyhswgktZeiXujhZxrq~b\
yyu10$l1/iXivuoarljgvanmazp~~tqnZpksjZkduwpscr50$l1/iXWlWlgsgnvjcszkx~~upgbljaffvYXklm_Z20$5$0$7$\
4$6(4/oijicuwonns80$5$0$7$4$6(4/YgcwZrvurnrmWh10$5$0$7$4$6(4/ZyyzjqbnmwxWyX52$~2/$~3#0(1/$X3#1$c3\
#1#0(2(2/ogs~cZt_o_WZwrecWdgzfWXetlrvpZtsjXyWurYoD2$~2/$~3#0(1/$X3#1$c3#1#0(2(2/smZiozkazsZuYgsqS"

end ShortFLT.Calc
