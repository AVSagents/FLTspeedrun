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

0$5$0$7$4$6(4/YWWYtmWuZWWzXWv30$5$0$7$4$6(4/XWWm70$U/ZWYW~WXuZacWwaam70$5$0$7$4$6(4/XWXedWmXw30$U\
/XWWm70$5$0$7$4$6(4/XWXedWmXy30$5$0$7$4$6(4/aWXetmXrfatWYrZYdeYvdeezWWgdczYakqkF0$5$0$7$4$6(4/aWY\
eezyWfe~mYrZYduYvdeezWWgpcnZrjq70$5$0$7$4$6(4/WXXcqF0$5$0$7$4$6(4/ZWXedeXZghlWWrXkWnwYgx70$5$0$7$\
4$6(4/YWXedeXwZWejmYcqsF4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2\
(2(2(2(3/$u6$sl4#3#2#1#0#3$tI#3$gI#3#2(2(2$q~1#3$W3#3$X5#3#1(2(2$sL#3$wK#3$tI#3$gI#3#2(2(2(2(2(3(\
7$ul4#3#2#1#0#3$~F#3#2(2$q~1#3$W3#3$X5#3#1(2(2$sL#3$wK#3$tI#3$gI#3#2(2(2(2(2(3$ay4#3$tI#3$gI#3#2(\
2(2#1#0(4(8(2/ZWYusmWsXemjwy10$5$0$7$4$6(4/aWWqkWyZcqsmybgqcXYrnheyWqXmsXZrdiezU0$g2$3$q3$p3(3/YW\
YmcmWshdakWXchmmvYidaF0$g2$3$q3$p3(3/bWYeejyXYYlXZsfWtnZqfW~muYedunwqZWfjwWiqczZee~WYxrZo70$g2$3$\
q3$p3(3/XWYYdmWXv30$g2$3$q3$p3(3/bWYqsWyaaqkWXrnxWXyYYmcmuqfuezZy10$g2$3$q3$p3(3/ZWYWdmXrZiejXZgp\
70$5$0$7$4$6(4/YWYqkWWrv30$5$0$7$4$6(4/XWWYdmWWv30$5$0$7$4$6(4/YWWqkWWrpZemvYaaezU0$5$0$7$4$6(4/X\
WXadWmXw30$5$0$7$4$6(4/bWYeuiXrppuWXrnxeXxYoheWwWe~eXYrfquiXrft70$5$0$7$4$6(4/bWYeejXXchejwvfaWkY\
ZchejYccqkzyYYmcWwcY_WzYrfqkF0$g2$3$q3$p3(3/YWYackWnbakWU0$5$0$7$4$6(4/YWYWdmWYu30$5$0$7$4$6(4/YW\
YadmWYw30$5$0$7$4$6(4/YWYidWWXaq70$5$0$7$4$6(4/YWYWdmuYYm70$g2$3$q3$p3(3/cWYeezXrfqejXrfZdmWYeqkX\
ZrflejU0$g2$3$q3$p3(3/gWYeezXagpc_Yckqc_Xfmqc_Yhm~eZyacufjwYwqczWcgpcmarftWpbrxqsZbrtqcjU0$5$0$7$\
4$6(4/YWWcejwWu30$5$0$7$4$6(4/ZWYWlmXwZacWwZeq72$j1/$X9#0(1/$u6#1$~F#1#0(2(2/YWYicWyWYaaF0$U/YWYW\
dmWYu30$U/ZWYe~mWvZWWzmqfimF0$U/XWYokeWYf~70$U/YWYWdmuXfhemU0$U/ZWYWtmXuZWWjXau32$j1/$XZ2#0(1/$u6\
#1$~F#1$tC#1$YZ2#1#0(2(2(2(2/aWYqsmXrjZemwYcqkiwy12$j1/$XZ2#0(1/$u6#1$~F#1$tC#1$YZ2#1#0(2(2(2(2/X\
WWm72$j1/$XZ2#0(1/$u6#1$~F#1$tC#1$YZ2#1#0(2(2(2(2/YWYqcmWrv32$j1/$XZ2#0(1/$u6#1$~F#1$tC#1$YZ2#1#0\
(2(2(2(2/ZWYeezwnXammwrZp72$j1/$XZ2#0(1/$u6#1$~F#1$tC#1$YZ2#1#0(2(2(2(2/YWYqkiWXYtcF0$U/YWWYtmWuZ\
WWzXWv32$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/ZWYeejyYcqkuuZgZlWWqbmeiU2$j1/$xG#0(1\
/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/ZWYackXXndWnwWeqkiwYeqkuuagp70$l1/ZWYW~WXuZacWwaam70$l1/\
ZWYac_XYYZlmuWepmWU0$l1/ZWYmsWxWYemjwy10$l1/YWYWdmWYu30$l1/ZWYukWwYYmskWXfdmmXqz30$l1/ZWYWlmXuZac\
WwZem70$l1/YWWYtWmuZacWwZam70$U/bWYWlmXXfpeewrhleewbgdlmuWedWnwnfdWnwbgdczWbgdczmqdmeewbYokzwaYos\
nwz10$U/aWYokmmqhZeewYYo_mmqhtkkWXfdeewYgdWzXXfdeewaYokzw_10$U/XXXWeew_10$l1/aWYW~WXnntmmuubakmuq\
XmsnYy10$l1/YWYqcWmrrZeewXaqceV0$U/ZWYeWjyZWYlWWqbiWF0$l1/YWYadmmqXceiXqx30$l1/YWXaczWnXmcmuqpZee\
wXYheyU0$l1/XXZZejWnv30$l1/ZWYeejyYcqcuyXWmkewYWs70$l1/YWYqcmWrv30$l1/XWWYdmWWv30$l1/YWYadmmqZeeF\
0$U/ZWYYtmWvdmWkXXeZeiwXfteuU2$ZC/$mK#0(1/$xF#1#0(2/dWYW~WYbgZ~XYYiZtnZrpWijyZYhWzWqXmkoYnv32$ZC/\
$mK#0(1/$xF#1#0(2/ZWWYdWXrbaezXWhp72$ZC/$mK#0(1/$xF#1#0(2/YWYWdmWYu32$j1/$i8#0(1/$u6#1#0(2/eWYqsW\
yacWtnZbiZlYbrfiejyfqifjyacacjXqZmcWwfWo70$5$0$7$4$6(4/ZWYatmXvZWWjXaw30$5$0$7$4$6(4/XWWq70$g2$3$\
q3$p3(3/YWYqcmWrv30$g2$3$q3$p3(3/aWYeejyYcqcXyXWmsmYy10$g2$3$q3$p3(3/aWYqsWyZeWlWWqbiezYy10$g2$3$\
q3$p3(3/eWYqsmwWYq_mwuhemnwuneeowufWfjbrfuejyZaefzuqZqezarZpcWYrZpcnYrjqsYarv30$U/YWYaajyWYheewXu\
30$U/ZWYWtmXXfZlWWqbmeewy10$U/ZWYWtWmXdqcjyXWmsWYy10$U/YWYedmmqZemF0$U/ZWYW~mWuZWWjYZu30$U/aWYate\
XrdmcnmqZokewuZaquxWgpkenthqczmYlpejwXb_cjXbYokew_10$U/aWWYtmXqfaazmqnhanwYeteewXfdajyXXhWkttbqkW\
wXXhWkttXqkiwXXhWkttjqcjuYszYiXykzknwqZYsWqlkpcXZXfdajV0$U/aWYYtmXqfaazmqnhanwYeteewXfdajyXXhWqlt\
bqkWwXXhWqltXqkiwXXhWqltjqcjuYk_XiXe~yknwqZYsWqlkpcXZXfdajV0$U/YWWYdWXqbokWXXfdajV0$U/YWYWdmuYYm7\
2$WF/$fr1#0(1/$ak1#1#0(2/aWYeejyYcqcXyXWmsmYy12$WF/$fr1#0(1/$ak1#1#0(2/YWYYdWXrZeejXy12$kG/$yH#0(\
1/$eI#1#0(2/ZWYWdmXrdaezXYgp72$kG/$yH#0(1/$eI#1#0(2/YWYWdmWYu32$kG/$yH#0(1/$eI#1#0(2/aWYeejyZaqcX\
XrndWWwYgiejU2$kG/$yH#0(1/$eI#1#0(2/ZWYWdmXrZiejXZgp70$5$0$7$4$6(4/ZWYWtmXuZWWjXau30$5$0$7$4$6(4/\
ZWYW~WXvZacWwaaq70$5$0$7$4$6(4/WXZ_keU0$5$0$7$4$6(4/YWYYtmWuZWWzXXv30$U/XWWgleuYm_vjWrZYsWqlkdejw\
XXhWwdtfZaeV0$U/XWXelWmuZYsWqlkdezmmbWzpxWgpkeuYm_vjwWXw70$5$0$7$4$6(4/YWXamzyWaaeF0$5$0$7$4$6(4/\
ZWYW~mWvZWWjYZw30$5$0$7$4$6(4/YWYqcmmrpZeWXrZq70$5$0$7$4$6(4/YWYcdeXvZWezXYgleuwz10$5$0$7$4$6(4/b\
WYmsWzageWzyccmsmXqpheWwWexeXV0$l1/aWYW~WYuZqejWYgpcXXrhiejU0$U/WYXciF0$U/ZWYedmmqZiWjXZex70$U/bW\
WYtWXqXYajyagW~nYulqeXwufa_WwYedWjWqpqWF0$U/bWYYtWXqXYajyagW~nYulqeXwXfZdnuZehWzWqXmkoYy10$U/YWYY\
lWXuZWeiwZYo70$U/YWYYtmWuZWWzXXv30$U/ZWWYtmWuZWWjYqZo_WYz10$U/YWWYlWXuZWeiwZWo70$U/ZYXateXrdmkWyX\
XhWqltZqkentXqcjuYk_XiXm_zsmwqZgyjYrfdaiXe~yczXYy30$U/aWYW~mWuhiWkXXeZeiwbim70$U/ZWYW~WXuZWeiwYem\
70$U/aWYW~WYuhiWkXnZmcWwbcm70$U/YYXatmmuZYsWe~kdejWqXhuplmbWwtxYgpkeuYm_vjwZaq70$U/XXXediXf~WsWe~\
kZejuYk_XiXm_zkmwqZYsWqlkpkuW_10$U/YWYYlWXvZYsWqlkdezuXXhWwdtXqcjuYk_XiXe~y_mwqZYsWqlkpkuXz10$U/Z\
WYWlmXvZacWwXflWnU0$U/YWYadmmqZeeF0$U/YWYaajyWYeeewy10$U/XWWYdmWWv30$U/WWXo70$5$0$7$4$6(4/YWYaduW\
wZWWjmZy30$5$0$7$4$6(4/aWYa~WXuhmWkXXYpcmuqdueF2$j1/$tY1#0(1/$u6#1$~F#1$tC#1#0(2(2(2/aWYqsmwWmdmW\
YshlezWYgdqzXrndeiWnfhWXxYcqmzwagp72$j1/$tY1#0(1/$u6#1$~F#1$tC#1#0(2(2(2/aWYqkeyWcqkiXaYukzXrbmez\
msdqcF2$j1/$i8#0(1/$u6#1#0(2/XWWm70$5$0$7$4$6(4/YWYcWzWpbWsWoXktckmXbmsmvYWhWvWthhlmuWeZqWV0$5$0$\
7$4$6(4/XWXedmmqXciWw_10$5$0$7$4$6(4/WmbmiWmmbmiWV0$5$0$7$4$6(4/XWYgzzyWogzjwXYs70$5$0$7$4$6(4/YW\
YcWzWpbWsWoXktc_mYehuiXmbmimxrbguiXmZW_zwvZWWjXZchWyWukt70$5$0$7$4$6(4/XWYclhuYmbvzWpbqkeuYecujWX\
chezwqZcWzWpbWsWoXktsuWpbWkWutht70$5$0$7$4$6(4/YWYisWuXmzkkXpbee_WXXdWsxWgpsmXmZWxzU0$5$0$7$4$6(4\
/XWYcduWwZWejXpbeeF0$5$0$7$4$6(4/XWXeleqtXqcuWelt70$5$0$7$4$6(4/YWYWkWitpheuyXYwyjWrftqvxqdWzjXqZ\
s70$5$0$7$4$6(4/YWXetmWmZWxzyXXdWsxXghamwqdeWwxZix70$5$0$7$4$6(4/ZWYWzjyZYWlWWqfiWwxz10$5$0$7$4$6\
(4/YWXWzzyYWYlWWqdeWwxz10$5$0$7$4$6(4/YWm_kWwXpZiWqtpdWWwZYs70$5$0$7$4$6(4/ZWYWzjWsrlmmueldWjzXWm\
cXXnz30$5$0$7$4$6(4/ZWm_kWxYqheWqtbus_WWelWXV0$5$0$7$4$6(4/WYZckeV0$5$0$7$4$6(4/XWXeteWrZakWV0$5$\
0$7$4$6(4/YWYZzzWsXWzzuXYpcF0$5$0$7$4$6(4/YWm_kWwXpZeuuXm_kiXnft70$5$0$7$4$6(4/YWXetmWnrhimwWelmm\
U0$5$0$7$4$6(4/YWYeduWwZWWzmqZc_mU0$5$0$7$4$6(4/YWXukWzWYasmU0$5$0$7$4$6(4/YWWcWjzWYeeF0$5$0$7$4$\
6(4/XXXadmmqXcmF0$5$0$7$4$6(4/cWYcWzWpbWsWoXktc_XXeqkXZrjhyjyYgqsmyZiq_XarjlmnwZiqkixudeWzWqZgyjW\
rfxeuYqhisWuYecuzwz10$5$0$7$4$6(4/XWcheumWchWzU0$5$0$7$4$6(4/XWYlsWWpbm70$5$0$7$4$6(4/YWYdejWXgdc\
F0$5$0$7$4$6(4/aWm_kWxYqdeiqtbucXzXb_kmwXb_cmwqbacwxZihWwxZipsuxbemsux_10$5$0$7$4$6(4/aWYZzzWsXWz\
zWsfhyjXZehyjzWaa_WYqb_sF0$5$0$7$4$6(4/aWYWzjXqrpmmuellWjzXb_kmwXb_cmwqheWjntdacwxaelWwxaepsux_10\
$5$0$7$4$6(4/aWYmsuxYYZzzXqbWzzXqfhyjzWYeWjntfu70$5$0$7$4$6(4/ZWXaejzYakezyXWm_WXZgxseYrx30$5$0$7\
$4$6(4/YWXedeXwZWejmZaqsF0$5$0$7$4$6(4/ZWXaejzYdqsWzXWmseYrdeumwqz30$5$0$7$4$6(4/YWXetmWuZWeiwWdu\
70$5$0$7$4$6(4/oWYa~WYbgxunwegpckbhuuckdckqc_agglfjeubXnufrhZ~pgsgZdsfqiZdofveZtYivglojyfmm_nuqja\
czYqfm_muqbaczWnfZWjcjaYhzwsbr70$5$0$7$4$6(4/cWYW~WYrhmejydiqezXsnhemuqXmcoYcglmjU0$5$0$7$4$6(4/Z\
WYWdmXrZiejXZgp70$5$0$7$4$6(4/dWYW~WYrhW~XZZiZloYudeeiwXeZunwnfdnoZrfucF0$5$0$7$4$6(4/ZWYemjyWYhu\
WxXu30$5$0$7$4$6(4/aWYa~WYXedlWWqfquWwz10$5$0$7$4$6(4/YWYucuyWYeeF0$5$0$7$4$6(4/XWXqceU0$5$0$7$4$\
6(4/aWYeumwqpZeWXsdmezU0$5$0$7$4$6(4/aWYeejyaYalWWqhiWnwz10$5$0$7$4$6(4/YWYisWyXYYlmuWeluiXXv30$5\
$0$7$4$6(4/YWYWtmmuZWWjXXv30$5$0$7$4$6(4/bWchemvYgdimvYgZ~mvYeisWycchmmXrdhWkXXeZWzYpbyuiXqjisWYp\
bmcF0$5$0$7$4$6(4/YWYWdmWrXeejwXchmmvYu30$5$0$7$4$6(4/aWchemvYehqmvYcisWwrnhymvYeisWwrbcanvYetc_W\
WeluiXYchWjnXhisWwrv30$5$0$7$4$6(4/YWYYteWrbYemwrfhimvYaisWwrbcqmvYetcF0$5$0$7$4$6(4/YWYeyjyWYemu\
xy10$5$0$7$4$6(4/XWXqcumWetsjmy10$5$0$7$4$6(4/bWYWtmXagZtXYbgZtmuXYpcWwdcm70$5$0$7$4$6(4/aWYqsWya\
cWlmuWetmmXrv30$5$0$7$4$6(4/ZZXqkWXrXqkznWgdmmwWgtcF0$5$0$7$4$6(4/YWYqcmWrv30$5$0$7$4$6(4/ZWYqsmw\
WYqsmwy10$5$0$7$4$6(4/YZZYezwXglieWrhdejU0$5$0$7$4$6(4/bWcheWyWcqsmwagdkmnZghemwaghenwZetszwZdqkm\
wYchWnwbYismwZetsjU0$5$0$7$4$6(4/YWYadWmYYukF0$5$0$7$4$6(4/dWYqsmXshpemwYcukzyXaqsnZshdmmwZeukzyX\
WmkXZZgtsmXrnqsjYccqkjXZg~ejxz10$5$0$7$4$6(4/ZWYaduXwZWejXaglWnwz10$5$0$7$4$6(4/YWXadeXwZWejmYcqk\
F0$5$0$7$4$6(4/aWYW~WXvbqekXnZmcWwbiq70$5$0$7$4$6(4/hWYWtmXagqkjybY_WzwegdX_bZqmckZdmqkzZXpmkjbrf\
tvnmfexfjaqhtkkYZeheiwXeZWzckmaqYwlgdXzwrx30$5$0$7$4$6(4/cWYaqWwZgpWzwrXaeeXqhqcXwrhddmWYgqkjXXdm\
kzWagtczWYYkWjZrhmkzwz10$5$0$7$4$6(4/bWXaleXqdqkeXqfqk_WWgheuXqfqsXwrbayWwbgxWzwz10$5$0$7$4$6(4/Z\
WYaduXwZWemwqZoWjXrZoWzXrx32$~2/$~3#0(1/$X3#1$c3#1#0(2(2/YWYWdmWYu30$5$0$7$4$6(4/XWa_cWntfZWF0$5$\
0$7$4$6(4/ZWYeyjwXa_sWxWipkWXsx31$_9/$g2$h2$B$1$1$C#0(1^#0(3$a2#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$a2#0\
(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$a2#0(1\
(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(\
2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$\
a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0\
(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$iF$B$1$1$C#0(1^#0(3\
$a2#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(\
3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(\
1^#0(3$a2#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$a2#0(1(2(3/ZWYW~mWuZWWjYZu31$_9/$g2$h2$B$1$1$C#0(1^#0(3$a\
2#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(\
1(2(2$wA$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0\
(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3\
$a2#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(\
3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$gF$f1$B$1$1$C#0(\
1^#0(3$a2#0(1(2$iF$B$1$1$C#0(1^#0(3$a2#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^\
#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3\
$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$a2#0(1(2(3/bWYeejyagqs\
mXrndeiWqhuejXy11$_9/$g2$h2$B$1$1$C#0(1^#0(3$a2#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1\
$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C\
#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1\
^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B\
$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2$g3$u4$w\
4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$iF$B$1$1$C#0(1^#0(3$a2#0(1(2(2$zC$f\
1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2\
$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(\
5(6$uH$B$1$1$C#0(1^#0(3$a2#0(1(2(3/aWYqkWXrnpmWyXWmezuqbiezYagp71$_9/$g2$h2$B$1$1$C#0(1^#0(3$a2#0\
(1(2$~E$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2\
(2$wA$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(\
2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2\
#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a\
2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$gF$f1$B$1$1$C#0(1^#\
0(3$a2#0(1(2$iF$B$1$1$C#0(1^#0(3$a2#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(\
3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2\
#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$a2#0(1(2(3/aWYqkWXrnpuWyX\
WiezuqbiezXbgp70$5$0$7$4$6(4/cWYW~WYbgZlXZrluejyekqcoybiWdnXqbmkWwWetmoU0$5$0$7$4$6(4/YWYcdeXvZWe\
zXYgleF0$5$0$7$4$6(4/cWYa~WYbimkzwYelWnYrhlWXZrhpc_WWehWuU0$5$0$7$4$6(4/fWYeumwrntmmXcgtckaZeafzw\
upiXzZZeZ~WXqZacjWqhuuowrvmkXZfgtkXZdgtcjU0$5$0$7$4$6(4/aWYmsmXqnhWeyXWacjXagmcF0$5$0$7$4$6(4/aWY\
eWzwZmZeWXrZiejwau30$5$0$7$4$6(4/eWYemjyaguunwrhhuWxunaXjZdmqkjyYYdWjWcgpsnaget_WU0$5$0$7$4$6(4/f\
WYeumwrfqejxuleuWarhtmnwsnxuWYggtkzXaoqmzwrnhemuqXm_XYbsqkzwfcucF0$5$0$7$4$6(4/YWXadWXYYmkF0$5$0$\
7$4$6(4/cWYusmXrnZenwcgdcnYccqkzwbiamWxrhp70$5$0$7$4$6(4/YWXadWXXamkF0$5$0$7$4$6(4/YWYWdmuYYq70$U\
/WYZgiF0$5$0$7$4$6(4/ZWYWtmXvZWWjXaw30$5$0$7$4$6(4/ZWYWtmXuZWWjXaw30$5$0$7$4$6(4/YWXatWmuZWWzXYw3\
0$5$0$7$4$6(4/YWWYtWmuZWeiwYcq70$5$0$7$4$6(4/YWYWtWmuZWWjXWv30$5$0$7$4$6(4/YWWYdmWYiheiU0$5$0$7$4\
$6(4/XWXadmWnXs70$5$0$7$4$6(4/ZWYW~mWuZWWjYZu30$5$0$7$4$6(4/ZWYeezwXWqsmwy10$X3$0$0|$tV$0$0$0^$0$\
~6^(3(2/YWYWdmuYYm70$5$0$7$4$6(4/aWYa~WmuhmmWwvbaWjWqjmeF0$5$0$7$4$6(4/aXXaeexYitszXwXaaXxXaaqzXs\
hx70$5$0$7$4$6(4/YWYmkWWqv30$5$0$7$4$6(4/ZWYa~mWvZWWjYZw30$5$0$7$4$6(4/XWXadmmqZakeV0$5$0$7$4$6(4\
/fWYemzwZeqmzwqjyWYxrtZWmWYcukzZeoukjYbiukjx_10$5$0$7$4$6(4/bWYeuWxrfuskWbYmsmXaitsF0$5$0$7$4$6(4\
/cWYqsmXrfpenwxXWWuYcgdmmwZeqcjx_10$5$0$7$4$6(4/ZWYaduXvZWejYYgpumwz10$5$0$7$4$6(4/gWYqsmXrjpenws\
jWunwYmqcnarfxkjxWiyezWshhmXardukjYcoqkXxrfxcjmy10$5$0$7$4$6(4/ZWYckzWXZtsmmnhpkkWYcmkmU0$5$0$7$4\
$6(4/ZWYskmmrbaijwvXammXqx30$5$v6$m1$1%2$q8%2(1(3(1$0^$m1$v6$m1$1%2$q8%2(1(3(1%0$ks4$m1$1%2$q8%2(\
1(3$fi9%0(3(3(1$7$4$6(4/YWYqkuWrnZeWXrbm70$5$0$7$4$6(4/ZWYackXZmdWmuqbmeiU0$5$0$7$4$6(4/ZWXatmXwZ\
WejXZghWnwz10$5$0$7$4$6(4/cWYakjXZYtcnYnhpkkWZeqkXZrfdmmwz10$5$0$7$4$6(4/cWWcmzwYWkmzwaWsmzwqpZuW\
YrhuejwXaqkF0$5$0$7$4$6(4/ZWYW~WXuZacWwaam70$5$0$7$4$6(4/aWYWtmXufqWkXXeZWzXcu30$5$0$7$4$6(4/aWYe\
ejyYcqsWYrpdWWwYcqezU0$5$0$7$4$6(4/ZWYeejyWYeumwz10$5$0$7$4$6(4/dWYeWzyaguWzyegeWjyYYmcWwfkmWjabe\
pkF0$5$0$7$4$6(4/aWYeWzyZYmWjzXWmcuXbet70$5$0$7$4$6(4/YWYmcmWqx30$5$0$7$4$6(4/XWXelentXqcuWYlx70$\
5$0$7$4$6(4/bWYmsmzWeqmWntfdlWWqbmuWntjtmjZqx30$5$0$7$4$6(4/YWXelentXqsmWYlxsWV0$5$0$7$4$6(4/aWXa\
tmXaa_sjyYcmmjyYYmcWwbgumuxsx33$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/aWYW~WXuhmWkXnZmcWwccm7\
3$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/aWYW~mWuhiWkXXeZeiwbim73$~2/$~3#0(1/$bB#1#0(2/$g2#2#1\
$nD#2#1#0(3(3/YWYWdmWYu33$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/aWYqsWyXeqkWXrndWWwYgqcXU3$~2\
/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/bWYW~WYuheWkXdgdunwqXyejwdgq_XYrv30$5$0$7$4$6(4/ZWXetmXvZ\
WejXZghWnwz10$5$0$7$4$6(4/XWXalentXqcuWYlt70$5$0$7$4$6(4/bWYqsmXrpZeXYrZeejwbcmcnwz10$5$0$7$4$6(4\
/cWYqcWXZa_kzwuZiejYYltkXYYltk_ZcgtmuxcgZtmWqXaczXagZvnwz10$5$0$7$4$6(4/cWYqcWXndeyzwrntmnwaa_kiZ\
rn~eXnthhWnwba_kzyYYacjWqdmezZegt70$5$0$7$4$6(4/XXbYejmrZw70$5$0$7$4$6(4/bWYeejyaYatnYvbaWjWqlmen\
wz10$5$0$7$4$6(4/aWYatmXubqWkXXeZeiwcgq70$5$0$7$4$6(4/aWYqsWyXeqkWXrpdWWwYgqcnU0$5$0$7$4$6(4/YWWY\
deXvZWWjXZw30$5$0$7$4$6(4/ZWYWlmXvZacWwZeq70$5$0$7$4$6(4/bWYWtmXaeZdnYqjWtmWqXm_mZy10$5$0$7$4$6(4\
/ZWWYtmWuZWWzXaepWF0$5$0$7$4$6(4/XWWsceU0$5$0$7$4$6(4/ZWYqcWXrnZeWXrZiejU0$5$0$7$4$6(4/ZWYWdmXrda\
ezXYgp70$5$0$7$4$6(4/YWYqcWmrnZeWXrXo70$5$0$7$4$6(4/YWWYdWXrbaejXWhp70$5$0$7$4$6(4/XWXeteWrXgimw_\
10$5$0$7$4$6(4/WYXgqF0$5$0$7$4$6(4/ZWYqkumrndymyXWmsmXrfq70$5$0$7$4$6(4/aWYYtmWufquiWubaWjWagpcnY\
rZcijU0$5$0$7$4$6(4/ZWXaejzXb_cmXpbqkjmXaqsuxZchezU0$5$0$7$4$6(4/aWYqsWmrnZaXzXWmsmXrhq70$5$0$7$4\
$6(4/aWYWtWmuZmejWagpcXXrhWijU0$5$0$7$4$6(4/eWYeejyagasnwunqmWwulacowagqcjbvdeWzWqXmsobz10$5$0$7$\
4$6(4/eWXetmXagtejydmukexboZiXzeag_owuhmfzmubsWnwrZlmmwqbcWowcgdfzwnfZWowfgdcjahuukexrleqnwrx30$5\
$0$7$4$6(4/eWYemzmshlmeYrhdlmXYjqcjXsZokjnthyejapbqsuxvZgyzWrXmsnubghunwqjWfjntpismwz10$5$0$7$4$6\
(4/gWYemzmqhlWnwbchezydmafjyZsWXjygaYlentdqkentbmezwnfdquxXeqkzuqZgyjWagpfzwnfpeZnigpsXxXftsuxdmq\
kovYghyzU0$5$0$7$4$6(4/XXXedmmqXcmF0$5$0$7$4$6(4/YXXelWXvZWWzmqXkmF0$5$0$7$4$6(4/ZWYeejyYcqkuyXWm\
smmz10$5$0$7$4$6(4/aWYqkeyXdeduXwhie_ZXnpuWXrfdmmwqXuejweiqkuU0$5$0$7$4$6(4/XXXelentXqkumXehyjV0$\
5$0$7$4$6(4/XXXelentXqkuWqb_kWV0$5$0$7$4$6(4/aWYeejyYcqcnyXWmsmYz10$5$0$7$4$6(4/cWYeejyWdalnmvlaa\
_YfmhXYybeiejwYiqczWegpcWarfxmowew30$5$0$7$4$6(4/YWXaezyWYasmwWx30$g2$3$q3$p3(3/ZWYqkuWrnZumwXaq_\
mwYcqcF0$5$0$7$4$6(4/XWZZejmy10$g2$3$q3$p3(3/ZWYW~mWuZWWjYZu30$g2$3$q3$p3(3/dWYeejyYcqkeYrhqc_ZXh\
qc_admlmWwXqqkiwWkqkiwaoefjU0$g2$3$q3$p3(3/bWYeejyacheXyZgqkeyYkqkmYrfqkiwWiqknwqdyezmcgtejU0$5$0\
$7$4$6(4/aWYW~WnXgZlXYvbgezWqXmsXnagt70$5$0$7$4$6(4/cWYeejyZYcduYwlaa_YfmhXYybeiejwYiqczWegpcWarf\
xmowfw30$g2$3$q3$p3(3/bWYeumwrnpeXyXWiejYrfhuWYcgtcF0$g2$3$q3$p3(3/bWYeejyZeqejyXWiejwYcqmnwrv30$\
g2$3$q3$p3(3/aWYeejyaYWlWWqhiWnwy10$g2$3$q3$p3(3/cWYeezwZeqkWXrhZdnYrbiezwcmdWWwYcmezwdu30$g2$3$q\
3$p3(3/cWYqsmXrhZemwacqkjyXaqkXYrhxW_WWehumwagqkzZy10$g2$3$q3$p3(3/gWYeumwrnhuWYrhhinwceqkjybmqko\
Xrhtmowhawezwrnxuowia_ezwrb_ejacgtc_XnbaczWqXm_Xbrtqezwau30$g2$3$q3$p3(3/ZWYWdmXrdaezXYgp70$g2$3$\
q3$p3(3/ZWYqcWXrXamWxrfp70$g2$3$q3$p3(3/bWYeejyYXmezYrhdcXXrdeinwrhhinwXeqkjU0$g2$3$q3$p3(3/aWWYd\
muYcqceYrhdWF0$g2$3$q3$p3(3/aWYeezwWZeezwuXYymwrfWlWWqbiWnwrhm70$g2$3$q3$p3(3/bWYeejyYcqcnXbgtc_W\
WeheXYcgtcF0$g2$3$q3$p3(3/aWYqkWXZgtckWXaq_WXagtcF0$g2$3$q3$p3(3/cWYeejyagWtWZubWfzWegpcWarZpsXar\
nmenwrv30$g2$3$q3$p3(3/aWYeejwXjlejWZgdmmwZgp_Wxy10$g2$3$q3$p3(3/aWYwkmwXaq_mwqXaejXZgdejwXip70$g\
2$3$q3$p3(3/dWYeuWYbgtkzwuleuWYbiqkzwrndeiWqneWF0$5$0$7$4$6(4/YWagkmwuXgm_WnZgyjWrfZqWV0$g2$3$q3$\
p3(3/cWYeezXrfqezwuXammXaguezwrhp70$g2$3$q3$p3(3/gWYeejyYcqcnXrnxunwegdfjYrryejnhgtkowagZtnYrtWfj\
nigtsowbgZ~WXqZacjWqfWfowgglfjZrv30$g2$3$q3$p3(3/YWYdeexWgdeiWrfp70$g2$3$q3$p3(3/dWYeejyYfqknwYfq\
kjnagZlnZrZYtmarZgyzWfgpezYrnqkzuqXafjYrhqkiwYXafzZrfqsnwbgtczXfg~WnwYjqkzYrpqcF0$5$0$7$4$6(4/dWY\
W~WYvjiuXxudanzYvlWXkYndmsWwXeZWjbhw30$5$0$7$4$6(4/ZWYqsmwWYeezwy10$5$0$7$4$6(4/ZWWYtmXuXoekXXYpc\
WwZeq72$~2/#0/$5$0$7$4$6(4/dWYW~WYujyW_adcuc_adgmkkYndacjXqZmcWwhkq72$~2/#0/$5#1$0^#0(1$7$4$6(4/Z\
WYusmyWYimjXz10$5$0$7$4$6(4/ZWYemzwWYqcWXrjp70$5$0$7$4$6(4/YWYqcuWrnZeWXrXo70$5$0$7$4$6(4/YWWYdWX\
rZeejmYgp70$5$0$7$4$6(4/bWYeejyaYWlWZrXuejwbiq_WYrjqcF0$5$0$7$4$6(4/aWYeejyaYWlWWqhiWnwy10$5$0$7$\
4$6(4/bWYW~WYuhimXwubakWwWetumZqv30$5$0$7$4$6(4/YWYadWXnZakF0$5$0$7$4$6(4/aWYWtmXuhmWkXXeZeiwZim7\
0$5$0$7$4$6(4/YWXetWmvZWejmYcakzU0$5$0$7$4$6(4/aWYac_XXmdenwnXqezuqhmeywbcqcF3$_9/$~2/$qT#0(1/$X3\
$zf1#2#1#0(3$gn1#1#0$~i1#1$_1#1$c8#1#0(2(2$jT#1$mO#1(1$Xk1#1(1$X1#1$cL#1$lA#1$u9#1$nJ#1#0(2(2(2(2\
$B$1$1$C#0(1^#2(3(3(4(3(3(2/XWWYdmWWv33$_9/$~2/$qT#0(1/$X3$zf1#2#1#0(3$gn1#1#0$~i1#1$_1#1$c8#1#0(\
2(2$jT#1$mO#1(1$Xk1#1(1$X1#1$cL#1$lA#1$u9#1$nJ#1#0(2(2(2(2$B$1$1$C#0(1^#2(3(3(4(3(3(2/ZWYW~mWuZWW\
jYZu35$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$X3$zf1#1$tB#4#4$t5#5$_\
A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$l\
E#5#4#3#2#1(5#0(5^(2$Za1#4$c3#4#3(2$lE#4#3#2#1#0(5(3(3$gn1$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(\
2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$Za1#\
4$c3#4#3(2$lE#4#3#2#1#0(5(3$~i1$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#\
4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$_1$tB#4#4$t5#5$_A#5$y7#5$x7#5$c\
3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0\
(5^(2$c8$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x\
7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$Za1#4$c3#4#3(2$lE#4#3#2#1#0(5(3(2(2$jT$tB#4#4$t5#5$_A#\
5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#\
5#4#3#2#1(5#0(5^(2$mO$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#\
5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2(1$Xk1$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2\
(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2(1\
$X1$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c\
3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$cL$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x\
7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$lA$tB#4#4$t5#5$_A#5$y7\
#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#\
3#2#1(5#0(5^(2$u9$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI\
#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$nJ$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$\
e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$Za1#4$c3\
#4#3(2$lE#4#3#2#1#0(5(3(2(2(2(2$B$1$1$C#0(1^#1(3(3(4(3(3(2/aWYW~mWaiZ~mYsXYtmWqXmkXmy15$~2/$~3#0(\
1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$X3$zf1#1$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3\
#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(\
5^(2$Za1#4$c3#4#3(2$lE#4#3#2#1#0(5(3(3$gn1$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5\
$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$Za1#4$c3#4#3(2$lE#4#\
3#2#1#0(5(3$~i1$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5\
$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$_1$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9\
$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$c8$tB#4#4$\
t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2\
(2(3$lE#5#4#3#2#1(5#0(5^(2$Za1#4$c3#4#3(2$lE#4#3#2#1#0(5(3(2(2$jT$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5\
#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^\
(2$mO$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5\
$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2(1$Xk1$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y\
7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2(1$X1$tB#4#4$t5#5$\
_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$\
lE#5#4#3#2#1(5#0(5^(2$cL$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2\
(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$lA$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2\
(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$u\
9$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#\
5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$nJ$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#\
5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$Za1#4$c3#4#3(2$lE#4#3#2#\
1#0(5(3(2(2(2(2$B$1$1$C#0(1^#1(3(3(4(3(3(2/ZWYWlmXsXYlmuWelWXxWv35$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#\
1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$X3$zf1#1$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$\
y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$Za1#4$c3#4#3(2$l\
E#4#3#2#1#0(5(3(3$gn1$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#\
5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$Za1#4$c3#4#3(2$lE#4#3#2#1#0(5(3$~i1$tB#4#\
4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2\
(2(2(3$lE#5#4#3#2#1(5#0(5^(2$_1$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#\
4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$c8$tB#4#4$t5#5$_A#5$y7#5$x7#5$c\
3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0\
(5^(2$Za1#4$c3#4#3(2$lE#4#3#2#1#0(5(3(2(2$jT$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7\
#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$mO$tB#4#4$t5#5$_A#\
5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#\
5#4#3#2#1(5#0(5^(2(1$Xk1$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2\
(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2(1$X1$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4\
(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2\
$cL$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c\
3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$lA$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x\
7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$u9$tB#4#4$t5#5$_A#5$y7\
#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#\
3#2#1(5#0(5^(2$nJ$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI\
#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$Za1#4$c3#4#3(2$lE#4#3#2#1#0(5(3(2(2(2(2$B$1$1\
$C#0(1^#1(3(3(4(3(3(2/fWYeejyXYYlXZdiZ~naupiXkZhuuckdemxeyYqfyfjwZ_qcjXlgdczWlgdcjWegpsodrZo75$~2\
/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$X3$zf1#1$tB#4#4$t5#5$_A#5$y7#5$\
x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2\
#1(5#0(5^(2$Za1#4$c3#4#3(2$lE#4#3#2#1#0(5(3(3$gn1$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A\
#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$Za1#4$c3#4#3(\
2$lE#4#3#2#1#0(5(3$~i1$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2\
#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$_1$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2\
(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$c8$\
tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#\
4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$Za1#4$c3#4#3(2$lE#4#3#2#1#0(5(3(2(2$jT$tB#4#4$t5#5$_A#5$y7#5$x7\
#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1\
(5#0(5^(2$mO$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7\
#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2(1$Xk1$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9\
$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2(1$X1$tB#4#\
4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2\
(2(2(3$lE#5#4#3#2#1(5#0(5^(2$cL$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#\
4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$lA$tB#4#4$t5#5$_A#5$y7#5$x7#5$c\
3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0\
(5^(2$u9$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x\
7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$nJ$tB#4#4$t5#5$_A#5$y7#5$x7#5$c3#5#4(2(2(2(2$e9$_A#5$y\
7#5$x7#5$c3#5#4(2(2(2(2#5$ZI#5$y7#5$x7#5$c3#5#4(2(2(2(2(3$lE#5#4#3#2#1(5#0(5^(2$Za1#4$c3#4#3(2$lE\
#4#3#2#1#0(5(3(2(2(2(2$B$1$1$C#0(1^#1(3(3(4(3(3(2/XWYYdmWXv36$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#\
1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$s3#4(1/$X3$zf1#2$kM#5#4#3#2#1#0(6$mH#5#4#3#2#1#0(6(3$gn1$kM#5#4#\
3#2#1#0(6$mH#5#4#3#2#1#0(6$~i1$kM#5#4#3#2#1#0(6$_1$kM#5#4#3#2#1#0(6$c8$kM#5#4#3#2#1#0(6$mH#5#4#3#\
2#1#0(6(2(2$jT$kM#5#4#3#2#1#0(6$mO$kM#5#4#3#2#1#0(6(1$Xk1$kM#5#4#3#2#1#0(6(1$X1$kM#5#4#3#2#1#0(6$\
cL$kM#5#4#3#2#1#0(6$lA$kM#5#4#3#2#1#0(6$u9$kM#5#4#3#2#1#0(6$nJ$kM#5#4#3#2#1#0(6$mH#5#4#3#2#1#0(6(\
2(2(2(2$B$1$1$C#0(1^#2(3(3(4(3(3(2/YWYWdmWYu30$5$0$7$4$6(4/iWYeWzXagtkXZrfZdoagepenwrtmvnwqfZtobq\
huezwiwWfjwqdmWzYcgt_XarfxcpcdiZfjwZqukXZrhxckXnZmcWwgcukZdeidfjwasusnZrhxcF0$5$0$7$4$6(4/fWYmsmX\
rhpeXZrfp_nWqbiezweiqcjxagWnjZrf~WWxYcqkjxy10$5$0$7$4$6(4/YWYWtmmvZWWjXXx30$5$0$7$4$6(4/XWYYdmWXx\
30$5$0$7$4$6(4/XWWYdmmqZaiF0$5$0$7$4$6(4/YWWYteWYgtseXrZqceU0$5$0$7$4$6(4/cWYeejyagaWjyZeqkeYrnZn\
XyZYheiwXYpcmuqnuWzay10$5$0$7$4$6(4/YWYYdWXrZeezmYgp70$5$0$7$4$6(4/bWYusmXrfqkkWXau_WYbgtkF0$5$0$\
7$4$6(4/cWYeezyXeqmXxrndWmuqhuuXxrdmezU2$~2/$~3#0(1/$X3$c2#1#0(2$_7#1#0(2(2/XWWm70$5$0$7$4$6(4/bW\
YqsWyaYqezyZiWtmWqXiezuqjqeF0$5$0$7$4$6(4/bWYqsWyagatXYvbakWwWexuWYrx32$~2/$~3#0(1/$X3#1$c3#1#0(2\
(2/XWWYdmWWv30$5$0$7$4$6(4/aWYeejyYcqcnXrntWnwXpheWwWeleuU0$5$0$7$4$6(4/ZWYqkeyZYaduXwbaWmwqfqezm\
z12$~2/$~3#0(1/$X3#1$c3#1#0(2(2/ZWYWdmXrdaezXYgp72$~2/$~3#0(1/$X3#1$c3#1#0(2(2/XWYscWU2$~2/$~3#0(\
1/$X3#1$c3#1#0(2(2/XWWsceU2$~2/$~3#0(1/$X3#1$c3#1#0(2(2/XWWm70$5$0$7$4$6(4/WXb_cumYlt70$5$0$7$4$6\
(4/WXb_kentZs70$5$0$7$4$6(4/ZWXadeXZYokjzXWmcuXaYokjXqx30$5$0$7$4$6(4/XWXadmmqXceew_10$5$0$7$4$6(\
4/jWchemvYagejxZchWjybeisWydcisWyfgWdvbrZpnuarjddfdrZ~nuarjdlanegxcvdrploucrjpqpwvb_ejncgdcjnbgdc\
jnagp_WwYedWjWqbYviXrn_fawrjZoawpipozU0$U/dWYYtmXuhmeewulWXjYZeZtoZufiWjXnfdWjWnfdnYwhu30$U/aWWYt\
mXuhmWkXXeZeiwacmsXU0$5$0$7$4$6(4/ZWYWtWoZgdlWWqbmanwz10$5$0$7$4$6(4/aWYWdmXrfq_mWagt_WXagtcF0$U/\
ZWYWtmXwZWWjnqbmeF0$5$0$7$4$6(4/aWYeejyYcqcfYrpdWWwYesezU0$5$0$7$4$6(4/YWYWdeXwZacWwWbu70$5$0$7$4\
$6(4/cWYqsmwadqk_YXm~mnXrnhemYrfqcjWbgpcoYrfwezU0$5$0$7$4$6(4/aWYqseXrdiWzwvXammwafq_mwz10$5$0$7$\
4$6(4/ZWYeejyWYhumwXu30$5$0$7$4$6(4/aWYa~WXvhmmWwvbaWjWqjmWXwz10$5$0$7$4$6(4/XWXateWrXgimwz10$U/e\
WYW~WYujeekafmteYyhmWlZbvjqeiwaelWjXqZmcWwXfxfoU0$U/ZWYa~mWvZWWzmqfieF3$~2/$~3#0(1/$bB#1#0(2/$g2#\
2#1$nD#2#1#0(3(3/ZWYW~mWuZWWjYZu30$5$0$7$4$6(4/YWWcdWXXeheF0$5$0$7$4$6(4/XWWYdmuWZm73$~2/$~3#0(1/\
$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/YWWYtmWuZWWzXWv30$5$0$7$4$6(4/dWYatmXaetWjwWr~WnYqjmc_aZmmc_XYedWj\
WqrWqF0$5$0$7$4$6(4/YWWYdeXwZWWjXZw30$5$0$7$4$6(4/YWXatmmvZWezXYgheF0$5$0$7$4$6(4/aWXadeXvXoekXXe\
ZWjZccmWzYqft70$5$0$7$4$6(4/fWYeejyaga~XafqiezwrpdnobagtkjYbgZdoavfa_WwYedWjWqnqeF0$5$0$7$4$6(4/c\
WYeuWYrhtckXZeqezwrjiWnYrhtk_WWehuXYbiqkzwz10$5$0$7$4$6(4/bWYaduXagqkjzXWqsWYbiqkzwZeqmnwrht70$5$\
0$7$4$6(4/cWYeejyaYqejyXiq_nwnXyezuqduWnZrht_nYrv30$5$0$7$4$6(4/aWWYdeXZeqkjzXWmsmXagqkzU0$5$0$7$\
4$6(4/dWYWtmXagqkjydmaloXvdeWzWqXmkYZdmqkzU0$5$0$7$4$6(4/bWYeejyYcqcnYrpdWWwYguezU0$5$0$7$4$6(4/a\
WYa~WYvXoekmZolmmwZYqcjWYgpsXYrlqezU0$5$0$7$4$6(4/aWYaduXaghlWWrbmenwrdmenwrx30$U/cWYeejyYcqsWYrn\
lenwcgqkkadiqc_XYedWjWnfdajYfw30$U/ZWYWdmXrdaezXYgp72$~2/$~3#0(1/$X3#1$c3#1#0(2(2/ZWYWtmXuZWWjXau\
32$~2/$~3#0(1/$X3#1$c3#1#0(2(2/XWYYdmuXZm72$~2/$~3#0(1/$X3#1$c3#1#0(2(2/ZWYskmwYmZeWXrdm72$~2/$~3\
#0(1/$X3#1$c3#1#0(2(2/dWYqsWyZeWtnZupWfzXudeWzWggtejwWgqcjbegtezZy12$~2/$~3#0(1/$X3#1$c3#1#0(2(2/\
cWYqsmwWcmezwYgZlWYrjqkWYrhiezwuZWeiwYcqcnwYgq_nwy12$~2/$~3#0(1/$X3#1$c3#1#0(2(2/bWYeejyWeqknwaYq\
knwaaiezwbgp72$~2/$~3#0(1/$X3#1$c3#1#0(2(2/ZWYeejyWYeumwy10$g2$3$q3$p3(3/aWYqcWXZgtckWXaq_mWagtcF\
0$g2$3$q3$p3(3/ZWYeejyWYeumwy10$5$0$7$4$6(4/eWYqsWyagW~Xaunue_bgmdvnybYpWzXnfhWzWqXmkZZdgt70$U/aW\
YWtmXufqWkXXeZWzXcu30$5$0$7$4$6(4/aWYWtmXuZqejWbgpsmYrfqejU0$5$0$7$4$6(4/YWYWtWmuZeejWYgpsmvYWksW\
U0$5$0$7$4$6(4/cWYW~WYujquWwunquWwudeWzWnfZWzaeu30$5$0$7$4$6(4/cWYa~WYvjeWXwunmmXwudeWzWqXacjafw3\
0$5$0$7$4$6(4/dWYeWjyaguWjyecumjYdipkkXnZmcWwfcumzU0$5$0$7$4$6(4/bWYa~WYbidlWWqfqmXxZauczU0$5$0$7\
$4$6(4/bWYa~WYbidlWWqfimWxbiuczU0$5$0$7$4$6(4/YWYedWmYYusF0$5$0$7$4$6(4/eWYeejyaaqejydmWtYYbkukjz\
aqadnuZeheiwXeZWjcgmusF0$5$0$7$4$6(4/cWYeejyagW~nXagZ~XaudeeiwXYpcmuqfyWF0$5$0$7$4$6(4/ZWYeduXvZW\
ejYYgpumwz10$5$0$7$4$6(4/ZWWYdeXZgdlWWqbiWnwz10$5$0$7$4$6(4/YWXadeXvZWejmZaqkF0$5$0$7$4$6(4/YWXad\
eXvZWejmYcqkF0$5$0$7$4$6(4/ZWXatmXvZWejXZghWnwz10$5$0$7$4$6(4/aWYqsWyZea~WXZgZtmWqXmcXZz10$5$0$7$\
4$6(4/YWYYdWXrZheWXrv30$l1/bWYWtmXuheW_ZbmlmWwXeZeiwdmm70$l1/YWWYtmWuZWWzXWv30$l1/ZWYW~WmuZWeiwYc\
ucXxWv30$X3$yO$2$dB(2$XE$2$2$xD$XC(4(2/aWYW~WYudmWkXnZacjWnfxuWU0$l1/ZWWYtWmufWakXnZacjWqhiWXwy10\
$l1/bWYW~WYujquWwubakmuqXm_nYZep70$l1/ZWYWtmXuZacmuqfeWF0$l1/jWYW~WYbgZ~XXaeZdnaulWfzZhgZlZbu~WY_\
eoqigjwudjXrwqzivpwqnZfyZnfxeiwbYpcnuqdacjXqZmcWwoYn70$l1/ZWYWtmXuZWWjXau30$l1/bWYW~WYrdqejyXWmsW\
Ybgp_WYcgpcF0$l1/ZWYqsmwWYeezwy10$l1/ZWYWdmXrdaezXYgp70$X3$yO$2$dB(2$XE$2$2$xD$XC(4(2/ZWYWdmXrdae\
zXYgp70$l1/dWYW~WYbgZ~mZujyejZfgZ~WXqZmcWwaimkoZggpcF0$l1/YWZZeyWqfZeyWqv30$l1/bWYW~WYudmWkXdgdun\
wqXyejwdcq_XZrv30$l1/XWZZWjWy10$l1/YWYZiiyYXqsuWnbmkjnYgp70$l1/ZWYW~mWuZWWjYZu30$l1/ZWYdeiyYXqsuW\
ndmkjnZghqmwsv30$l1/aWYeqmwqnpeWyXWmknXYfqcjU0$l1/cWacezmqfhWkWndmmjnbgdajZqjdWXxcihqmYshpcF0$l1/\
cWacezmqfhWkWacusuYrZosXwsfamjZsbgeymshukjwy10$l1/aWYWtmXufqWkXXeZWzXcu30$l1/aWYWtmXuheWkXXeZWjZb\
u30$l1/aWYeejyYcqcXyXWmsmYy10$l1/aWYqsWyaaWlWWYgpkXXrfm70$l1/cWYW~WXuhuWkadmlunwnbafjwXgqkiwWgqcj\
Zfgpunwy10$l1/WWXo70$l1/XWWm70$l1/aWYqsWyZeWlWWqbiezYy10$l1/ZWYWtWmufWakXXeZeiwZgm70$U/ZWYWlmXuZW\
eiwacm70$l1/ZWYqsWmrnZeWXrXo70$l1/ZWYqceXrnZeWXrXo70$U/XWYYdmmqZaiF0$l1/YWWYdeXvZWWzmqbieF0$U/WYX\
gqF0$U/aWYa~WYvdmekXXeZWzmqdueF0$U/ZWYa~mWuZWWzmqfieF0$U/biXqkmyYcelXXvlmrnwvdeWjsXgpcWwYfZnnU0$U\
/bWYalmXagZdnYcgZtmWnfZmnwnfdajZdgxejYz10$U/YWacejyYXqkewYacejwYexqmwz10$U/YWYWtmmuZWWjXXv30$U/WX\
fYijwXv30$l1/XWXadmmqXceF0$U/XmdWWmWpXWejWy10$U/XidZWmwWu30$U/cWYeumwrntmnwZiqkkYdglWnYrhdtmuXeZW\
zmqlWfzXz10$U/cWYqcWXZgtk_XbmxuXyYYiejZrfZumwcgpkewZeqcoXcgtkF0$U/aWYeejyaYalWWqZoknXagt70$U/ZWeY\
tmXXeZlWWqdmWfwy10$U/WmbaWammbaWaV0$l1/aWYW~WYuhiWkXXYpcmuqdqWF0$U/ZWYeejyWYeumwy10$U/bWYeejyaYaa\
jyZeqkewcoheWwWedajZdw30$U/eWYW~mWuhaajZdetknmqnaXzwujaazagetkewaqleiXnfdWjWqbo_nmqnaXzwXfxeF0$U/\
aWYW~mWXfZlXYubaWjWqjmeewy10$U/bWYeejyaYa~WYrjatmWqXmkewckq70$U/YWYWdmmqZeeF0$U/XXXWeF0$l1/YWYadm\
mqbakWwWx30$l1/YWWYdmWYehWF0$5$h1$c5$q5$r5(4/YWYWdmuYYm70$5$h1$c5$q5$r5(4/YWYac_WYmdquxXgdquxWgdc\
zXWv30$5$h1$c5$q5$r5(4/XWWm70$5$h1$c5$q5$r5(4/YWWYtWmuZacWwZam70$5$h1$c5$q5$r5(4/aWYac_XaYZdXXuba\
kWwWYpsXYy10$5$h1$c5$q5$r5(4/YWYWdmuXYheiU0$5$h1$c5$q5$r5(4/aWYW~WXnntWXyYYmcWwccacF0$5$h1$c5$q5$\
r5(4/ZWYW~WXnndWWwaaacF0$5$h1$c5$q5$r5(4/YWWYtWmuZWWzXYYp70$5$h1$c5$q5$r5(4/ZWYac_XYmdWWwaaacF0$5\
$h1$c5$q5$r5(4/ZWYmsWwXWockWnbamWwZep70$5$h1$c5$q5$r5(4/bWYmsWwZemcjWZedWjYYepcF0$5$0$7$4$6(4/YWW\
YtmWuZWWzXWx30$5$h1$c5$q5$r5(4/cWYW~WYujyWkYeimc_XYYpkmuqXmcXacep70$5$h1$c5$q5$r5(4/fWYeWjyZeWlXZ\
ufWX_agmpfZyiqmsZycgmcXwZehWzWnfZWzZku30$U/cWXetmXrbeanwXgtkkZdkqcyWWfq_nZrhtkkaegZkWmbgZXowrhpen\
wuZYsWqlklejXqZmcWwmbyyZuYm_vjYrfdaiXe~ycjaba_ezwXfpejV0$U/YWWqcyWWZqcWWrhtcWWrXdWeWWgtkzWrv30$U/\
WXZgqF0$U/ZWYa~WXuZWeiwXfhWnU0$l1/ZWYWtmmufeWkXXeZWzmqhaiF0$l1/YWWYtmWuZWWjnqdaiF0$l1/YWYYtmWuZWW\
zmqdaiF0$l1/YWYuceyWYeWF0$l1/cWYWtmXagZtXXvhuejacgd~WXqZmcWwXfZfoZrx30$l1/aWYa~mWagZtmYrbatmWqXmk\
ewbeq70$l1/ZWYctmXvfa_myXb_smWrhdquxYWqkjwXftumwbw30$l1/bWYaduXvhiW_ZZmlmmwXiqkiwWiqczmqnuezZcgt7\
0$l1/WYXgqF0$l1/gWYeezyacatXYZgZdoZYhZtobuxqe_dfymk_ahotvZzekmsnuqhacjYnflWjXqZmcWwXfhwZV0$l1/WYZ\
giF0$l1/WXZgqF0$l1/cWYWtmXufqeuwulWX_aampuWwYedWjWqpWXF0$U/YWYeleuYm_vjWrXhuvdmbWzpxYgpkeuYm_vzWr\
fdaiXe~ycjmYy30$U/aWYW~mWuhmekXXeZWzmqjmeF0$5$0$7$4$6(4/aWXetmXrfalWWrdmejXrheezU0$5$0$7$4$6(4/bW\
YW~WYudmWkZdmlmWwXeZWjYeu30$5$0$7$4$6(4/aWYW~WYudqWkXXYpcWwZgm72$j1/$i8#0(1/$u6#1#0(2/ZWYWtmXuZWW\
jXau32$j1/$i8#0(1/$u6#1#0(2/ZWYeejyWYeumwy10$U/cWYeezyaWY~WYrjmejzeiiWzyZamkWwWedazaeiqsF2$j1/$i8\
#0(1/$u6#1#0(2/YWYWdmuYYm70$U/ZWWYtmXwZaaiXe~ycmwqXhuvdmbWzpxagpkeuYm_vzXrfdaiXe~ycjXay30$U/ZWYat\
mXvZWWzmqbmeF0$5$0$7$4$6(4/YWYisWyWYhmmwXu30$5$0$7$4$6(4/cWYeezXagxckXZgxumwuhuejmcgZtmWqXaczXegq\
cF0$5$0$7$4$6(4/cWYeezXagpckXZgxumwuhuejmcgZtmWqXm_Wabgp70$U/aWYqsmwZaqckWXcqsmwacqcF0$U/aWYqsWyW\
eqkWXrfq_WYrv30$l1/dWYeezwWcqc_YccqkzYdgZlWWqbiejZdgpcnwYgqsXarfp70$l1/XWYYdmWXv30$l1/YWYWdmuYYm7\
0$5$h1$c5$q5$r5(4/aWYW~WmudqejYufWa_XYYpkmuqXmcnYdgp70$5$h1$c5$q5$r5(4/aWYqkeyZeWlnmubakWwWetuWYr\
v30$5$h1$c5$q5$r5(4/YWWYtmWuZWWzXWv30$5$0$7$4$6(4/WYZckuU0$5$0$7$4$6(4/YWYeyzuuXamWntZp70$5$0$7$4\
$6(4/bWYemuxsnpemYsnpmuxaa_czXcidtmuXYpcWwba_snU0$5$0$7$4$6(4/bWYeyjXqnpenWsnlmuxZa_cjZaidtmWnfZW\
jYYlxeF0$5$0$7$4$6(4/YWXelentXqsmWYlhWjV0$5$0$7$4$6(4/cWcpemvamlmmvagYsWmXktk_YcmtWYyeoWlfuYWcujY\
rZlWjXqZacjWqnquiYbXhWuWtht70$5$0$7$4$6(4/YWYctmWuZWWzXXx30$5$0$7$4$6(4/ZWYqkWXrfZaewuXacuWYghumw\
qv30$5$0$7$4$6(4/aWYcejmqhZejWudeezXrdWluXrXosmwXdqcewrZkejmqnpenwagpW_XdgdsmZrfdunwcgxejwWkqcnwa\
gdczXdgxezYrfhunwagtezuqlmezZcgp70$5$0$7$4$6(4/aWYW~WYuhiWkXnZmcWwbcm70$5$0$7$4$6(4/ZWWYtmWufWakX\
XeZeiwagm70$5$0$7$4$6(4/YWWYtWmuZWeiwYcm70$5$0$7$4$6(4/YWXWtWmuZWWzXYu30$5$0$7$4$6(4/YWYaduWvZWWj\
mZw30$5$0$7$4$6(4/YWWcdeXvZWWjXZ_70$l1/ZWWYteXrZm_WyXWacjYYdqcF0$l1/XWWcdmmqZWiF0$l1/aWYeejxYgdmm\
vYckuiXrftczmqZYmmwXckuiXrhpcjxWv30$l1/YWWWeuurdcejmrjt_uWrXWizWXZtczwshlimwWWWizWXZtczwXWaiywZZq\
cuwshpkjxWYZeyvYoceyvYgxkjU0$5$0$7$4$6(4/ZYXqkmyZacezyXWmcnXz10$5$0$7$4$6(4/aWYeWjyaYWlWWqhiWXwy1\
0$5$0$7$4$6(4/aWacejzXaiWjybaoezyYacezuqXmsnXz10$U/ZYXq_iXYZisWXpbmkjnXghezwuZoyjWrZhumwYchumvYet\
kmvYu30$5$0$7$4$6(4/YWYckzuWYicmwy10$5$0$7$4$6(4/ZWYYtmWufakuuubakmuqXacjYnhacF0$5$0$7$4$6(4/cWYq\
smwZYocnwYgZdmuaYo_mYrhdmmwZgxummnhtcjxZiqcF0$5$0$7$4$6(4/cWYeWjyagWdnmubWfzZrZiejarfZWowdgp_WZrn\
qcnmqlqcowy10$5$0$7$4$6(4/ZWYeWjyWYeuWwy10$5$0$7$4$6(4/XWYocuwWjZaF0$5$0$7$4$6(4/cWYokmwWYosmurnp\
eyWXflezuujyejmXhZtmWnfZeiwZYocnwdmqsjZnv30$5$0$7$4$6(4/ZWYeejyWYeumwy10$5$0$7$4$6(4/aWYeWjyZYYlm\
YrXqejwYgq_mmqhqcF0$5$0$7$4$6(4/ZWYWijyWcqkmXrXcijU0$5$0$7$4$6(4/YWXadeXwZWejmZaqkF0$5$0$7$4$6(4/\
ZWYusmyWYimWwz10$5$0$7$4$6(4/ZWYusmyWYimjXz10$5$0$7$4$6(4/aWYeWzyaYalWWqhimjYz10$l1/XWYgduWwZYsWq\
lkdejuYo_XiXe~ycmwqZYsWqlkpkeX_10$l1/XXXeduWwZYsWqlkdejuYk_XiXe~ycmwqZYsWqlkpkeX_10$l1/fWYeezXagt\
ejxrhWumwagtkWZbkqczwqfdmnwegqszYeYyejwrZWmmwrfpsjmy10$U/WXXYleuYm_vjWrZYsWqlkpcem_12$ZC/$Xl1#0(1\
/$xF#1$df1#1#0(2(2/YWWYtWmuZacWwZam72$ZC/$Xl1#0(1/$xF#1$df1#1#0(2(2/aWYeejyaaiejyXYZWzYYu32$ZC/$X\
l1#0(1/$xF#1$df1#1#0(2(2/aWYeezwYmpmmXrndeiWYgdcjYYgqcF2$j1/$i8#0(1/$u6#1#0(2/ZWYW~WXuZacWwaam72$\
j1/$i8#0(1/$u6#1#0(2/aWYW~WYudqWkXXYpcWwZgm70$U/ZWYe~mWXfhlWWqZocnX_12$j1/$i8#0(1/$u6#1#0(2/aWYW~\
WYuheWkXXeZWzYau32$j1/$i8#0(1/$u6#1#0(2/ZWYW~mWuZWWjYZu30$l1/cWYmsWyaaWtXYuniW_XYedeiwWedvXweu30$\
l1/ZWYmsWyWYlmWxXu30$l1/XWWYduWwZYsWqlkdezmmbWzpxWgpkeuYm_vjwWXw70$l1/ZWYmsWyWYleWxYu30$l1/aWYmsW\
yaaac_WWYpsmYsfm70$l1/YWWYtmWwXkm_mmbWwtxYgdaiXm_zkmwqZYsWe~kZejwXXhWwdtfZaeV0$l1/ZWYqsmwWYqsmwy1\
0$l1/XWWYlWmwZYsWqlkdezuXXhWwdtXqczmmbWzpxqXYqF0$l1/XWWgduWvZYsWqlkdezmmbWzpxWgpkeuYm_vjwWXw70$l1\
/XWXadumnZq_kWXXhWwdtZqkeuYm_vjWrfdaiXe~ycjmWz30$U/XWYokumqnlamwWYqczWXfdeewrbgijU0$U/YWYokmmqnha\
mwWYqcjWYgpkmmqZaazwYYosmmqhp70$U/bWaokWzZemejyZea~nZrjuejyZamkWwWYpsearfhajYYfZfeweYokjV0$U/YWYc\
ejyWYqcWXrfdemwYaqcF0$U/YWYilWWXfdmmU2$ZC/$mK#0(1/$xF#1#0(2/ZWYWtmXuZWWjXau30$U/ZWYYteXrZm_WyXWac\
jYYdqkewy10$U/XWWgleuYm_vjWrXhewdmbWzpxXgpkeuYm_vjwXYosuWrx30$U/XWXeleuYm_vjWrXhuvdmbWzpxXgpkeuYm\
_vjwXYosuWrx30$U/YWYmkewXodaiXe~ycmwXXhWwdtZqczmmbWzpxqXYqF0$5$0$7$4$6(4/cWYqkewYcukjYsXaejwaWaez\
YrfpcmWrhaazwYcucmWrbimzwqfxcuU0$5$0$7$4$6(4/XXXuyjWclpcWptfpkeWYlpcF0$5$0$7$4$6(4/aWYWtmXaiZlWWq\
bmeXxy10$5$0$7$4$6(4/ZWYeWjyWYhuWwXu30$5$0$7$4$6(4/aWYW~WXXjZlXYubaeiwWYp_mmsjm70$5$0$7$4$6(4/bWY\
usmyYeqWzyXWmsWYshuWzU0$5$0$7$4$6(4/XWWgdWmXYx76$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2\
/$_9/$ZP#3#2#1#0(4/$s3#4(1/$X3$kM#5#4#3#2#1#0(6$mH#5#4#3#2#1#0(6(2/bWYeWjyYcmsWYbgpc_WWehumYcgpcF\
6$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$s3#4(1/$X3$kM#5#4#3#2#1#0(6\
$mH#5#4#3#2#1#0(6(2/bWYmcWXZgpc_YZmdWmYrZpsmXqbuenwqv30$5$0$7$4$6(4/XWXe~eWrZosunXZmkzU0$5$0$7$4$\
6(4/aWYusmwZghWmWsdqkjU0$U/WYbkiF0$5$0$7$4$6(4/aWWaejXrjZWmWrdqsjwWWWemwYgZemwZgpsjwy10$5$0$7$4$6\
(4/eWYmsmXqhpeXWrjxunWrjpczWYgpWjWZgxWjwYgucmwXcymzwqfp70$5$0$7$4$6(4/gWYW~WYXeZtnZrnWlYbulqWjaig\
tWjyikW~pbujqWjYqdmsWwXeZuowqtWgzblgZXjU0$5$0$7$4$6(4/aWYWtmXagZlWWqbmenwy10$5$0$7$4$6(4/dWYW~WYu\
jeWXwujWXkbempuWwYedWjWqtumYwy10$U/aWYW~WYuheWkXXeZWzYau30$5$0$7$4$6(4/aWYWtmXaeZlWWqbmeXwy10$5$0\
$7$4$6(4/bWWYtWmufqmWwulqWXwudeWzWqXmcoZy10$5$0$7$4$6(4/gWYqsmwWmpemYcilejwdmqkYbrbq_mwrfdlmuWetm\
mXrjymjweoqsobrdqkjwagt70$5$0$7$4$6(4/ZWYqkeyWcq_WXrZq_WU0$5$0$7$4$6(4/jWYeuWYshpkkZXi~WowfqqkzyZ\
ua~YdujWgzmufiWjXqZifjdrvqcjWhgxfjcrXrkiwg_WfYxdgp_YdrvWgzerlqkjwz10$5$0$7$4$6(4/YWYqcWmrnZeWXrXo\
cewWv30$5$0$7$4$6(4/cWYyyzyWZednYYipkXmqbmsnZsfd~fXrhcejwWetWYwdemkF0$5$0$7$4$6(4/aWYeWzXqplWeyXW\
msmXWftWzU0$5$0$7$4$6(4/ZWWYtmWuZWWzmailejYZgpceU0$5$0$7$4$6(4/bWYqcWXrndiWxagdiWxbgZleXsjqsWYrfZ\
akXXeZWzmZixezXagpceU0$5$0$7$4$6(4/dXXukmwWaqcjmuZcmjYrZqejwWn~enXqndvnYqnlmWwXedWnwnfZWnwqZomzar\
fefjwWv31$YP/$X3$i4#0(1$c3$i4#0(1$tH#0(1(2(2/aWYqkWXZgtckWXaq_WXrfqcF1$YP/$X3$i4#0(1$c3$i4#0(1$tH\
#0(1(2(2/bWYeejyacqkeyXiqknwnXiejZrZp_WZrjqmmwrv30$5$0$7$4$6(4/cWYcmjXrZiejwuhieWxulqmWxubakWwXeq\
kiwWeqczmai~ejYegpceU0$5$0$7$4$6(4/YWYmkeyWYaqWxy10$5$0$7$4$6(4/dWYcmjXrZiejwvXaeeXshqsWZrf~ejxXb\
u_mYdgxkjXaiyejxrft70$5$0$7$4$6(4/XWZYmzyWYaiF0$5$0$7$4$6(4/aWYqsmXrZqckWXaq_WYYgtcF0$5$0$7$4$6(4\
/aWYeejyWeqkWYrbiejYrv30$5$0$7$4$6(4/bWYeejyaYuknyXWmknXagxsnU0$5$0$7$4$6(4/bWYcejxYWcejxvZmWkYcm\
hemuqXmsnZaet70$5$0$7$4$6(4/XYZckjWWjpseWsfZaF0$5$0$7$4$6(4/XXZskeWrjZmumsjpceU0$5$0$7$4$6(4/YaXa\
mjntb_kjWXip72$~2/$~3#0(1/$X3#1$c3#1#0(2(2/YWYWtWmuZWWjXWv30$5$0$7$4$6(4/XWYcdmWXx30$5$0$7$4$6(4/\
YWWYtmWuZWWzmqdaiF0$5$0$7$4$6(4/bWYWtmXagZdnYrZc~nXudeWzWqXmcomz12$~2/$~3#0(1/$X3#1$c3#1#0(2(2/dW\
YeumwqnheXyckWlXZrpWijyZamkWwWepeYU2$~2/$~3#0(1/$X3#1$c3#1#0(2(2/aWYWtWmuZmejWagpcXXrhWijU2$~2/$~\
3#0(1/$X3#1$c3#1#0(2(2/WWXo72$~2/$~3#0(1/$X3#1$c3#1#0(2(2/aWYeumwqnhWeyWfqejwWnheWwWelWeU2$~2/$~3\
#0(1/$X3#1$c3#1#0(2(2/YWWYdWXrXcmmwqXo72$~2/$~3#0(1/$X3#1$c3#1#0(2(2/aWYeumwqnlWnwWfqc_XWnheWwWel\
WeU2$~2/$~3#0(1/$X3#1$c3#1#0(2(2/aWYeumwqnhuWYrfZa_WWehWeU2$~2/$~3#0(1/$X3#1$c3#1#0(2(2/bWYackXZe\
qckZbgdakXdgdunwnfZenwnftunXrfZaF2$~2/$~3#0(1/$X3#1$c3#1#0(2(2/ZWYammwqnhumwYWsc_WWehuWU2$~2/$~3#\
0(1/$X3#1$c3#1#0(2(2/YWWYdWXrbaejXWhp72$~2/$~3#0(1/$X3#1$c3#1#0(2(2/bWYW~WYudqWkXdgdunwnfZunwqlie\
zZbgp71$_9/$g2$h2$B$1$1$C#0(1^#0(3$a2#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(\
3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$\
a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0\
(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1\
^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2$g3$u4$w4$B$1$1$C#\
0(1^#0(3$a2#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$iF$B$1$1$C#0(1^#0(3$a2#0(1(2(2$zC$f1$B$1$1$C#\
0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0\
(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5(6$uH$B$1\
$1$C#0(1^#0(3$a2#0(1(2(3/YWYWdmuYYm70$5$0$7$4$6(4/bWYeejyXeateZrdmejyYYdWjWqb_ejZz10$5$0$7$4$6(4/\
aWYW~WXuheakXcgdkWZrfZenwnfhinwccqcF0$5$0$7$4$6(4/YWXaejzWWcmmwz10$5$0$7$4$6(4/YWXedeXvZWejmZaqkF\
0$5$0$7$4$6(4/bWYemzXrnhWnwbYoskZagqkkXXeZWzXXx30$5$0$7$4$6(4/bWYemzXrZZlXXagddnYrjaajzYYmcWwZYs7\
0$5$0$7$4$6(4/lWYqsmXsfaazwujyejafi~ejyhuqkZxkuq_ZxsnqcXZXftcpwfitmnmqhpfjbsjZfjybiu_nmqhhvYxfgxk\
nZXftkpwgixunmqhtfzbsjdfjyoeqejyacacjXnfdWjWqdfvowszyfjesZzfjfsjlfjU0$5$0$7$4$6(4/cWYemjyaguWjydY\
YtWZrZmejwXgqkiwWeqcjWbgdczXcgpeXxdYokjU0$5$0$7$4$6(4/bWYemjyaYWlWZrXuejwbiq_WYsjqcF0$5$0$7$4$6(4\
/ZWYemjyWYeuWxy10$5$0$7$4$6(4/cWYeWjyagaejyaYYtWarlqkWarfZWowdgpsXarlmeewrnqcF0$5$0$7$4$6(4/jWYeW\
jyagaejydmWtobuxuXnwulaa_YnghgjerhagjfrrqkiwaYrsqwnflmqwnfhmqwqZagjfrfZeqwogZgjwWYrsqwggdczdnglnz\
angtnjxogZwnmqhdgjcsryeewrZrsZxsbrcF0$5$0$7$4$6(4/dWYqkeyWcqcnwnXiezuqXqejYrfZenwqdqmjYXftsnZsZqs\
zXaYokjXrjukXYXftsmwdixkmwy10$5$0$7$4$6(4/aWYeejyYcqcXntpdWWwYgeyzU0$5$0$7$4$6(4/ZWXetmmZgdlWWrde\
ezmaghezU0$5$0$7$4$6(4/ZWYqkeyWdaduXwhiezmvdeezuXWqcjZXhqkF0$5$0$7$4$6(4/aWYclWXZgZdnYubaeiwWeqki\
waiqkuU0$5$0$7$4$6(4/ZWYqsWntpZeuWrbq_Wntx30$5$0$7$4$6(4/aWXetmXrZYdeYwjmuWnthhlentdeezwXWqcjZdgp\
muxz10$5$0$7$4$6(4/ZWXelentXqsmXqbiWzWYlpkF0$5$0$7$4$6(4/aWYWtmXYlZtmYvbakmuqXmkXntjq70$5$0$7$4$6\
(4/aWYemuxqrpeWXsndWWwbeeyzU0$5$0$7$4$6(4/aWYeyzyZaeyzybeeWzyYYmcWwceq70$5$0$7$4$6(4/bWa_kmWYZhej\
wsdukjWaghyjwWaimuxsfeyjwrv30$5$0$7$4$6(4/aWYcWzwYcqkjWZgdiWwYgtcF0$5$0$7$4$6(4/YaXqseuXudezwqfYe\
juYmdemwqv30$5$0$7$4$6(4/aXXukmmsfhumWqjp_uuWglmeWrjpsWpWgxsjwWv30$5$0$7$4$6(4/XXZdiuwYXqsjwYXWqz\
wqXo70$5$0$7$4$6(4/XWYYzjzWYaquxalx70$5$0$7$4$6(4/XgddXmwmbWzpxWfZcXWfelWmwWfxceU0$5$0$7$4$6(4/ZX\
XukmwWaqczWWaamzwqv30$5$0$7$4$6(4/ZXXukmwWaqcjXWYwsmWshpcF0$l1/YWYetmWxZaaiXe~ykmwXXhWwdtXqczmmbW\
zpxqXYqF0$5$0$7$4$6(4/XWWYdmuWZq70$5$0$7$4$6(4/aWXetmWZeqcjyWfqezyYYacjWqXoeF0$5$0$7$4$6(4/bWYadu\
WvfWakmckqk_XYedWjWqjquXarft70$5$0$7$4$6(4/cWYa~mWagqcjybiqknZrpheWwWetWXZegpkF0$5$0$7$4$6(4/YWYe\
duWvZWWjmZy30$5$0$7$4$6(4/cWYusWyZeWlWWqjyWjXqjyWzXqjtWF0$X3$0$0|$tV$0$0$0^$0$~6^(3(2/YWYWdmWYu30\
$5$0$7$4$6(4/YWYWtmmwZWWjXXz30$5$0$7$4$6(4/YWXaejzWYeezuWz30$l1/WmdWmxbWXlWWthy30$5$0$7$4$6(4/ZWc\
heWyYcalWWqbisWYz10$U/bWYWtWnZgpcXycgatmuXYpcWwXf~uWnbgpkF0$U/cWYmsmyagmseZrtdmuWrXmkewbimseXZetc\
jndghanwqx30$U/eWYmseXZetcjnaghinwqptuXyekmkYyYacejwYXqczmqdeinwqfeqnwqfhnYwz10$U/aWYeqmwqndmeYrr\
dquxXgdkentXqczmYllejwXb_cjYby30$U/WXXcqF0$U/aWYmseXrtdeWXqboejyXWaczmqbsejnagt70$5$0$7$4$6(4/dWY\
eejyagW~WYrlmezydcWtoZvfiWjXqZmcWwhqyezU0$5$0$7$4$6(4/ZWXatmXvZWezXYgpmmwz10$5$0$7$4$6(4/ZWXedeXw\
feWjmwbaezWWgpcnYrXw70$5$0$7$4$6(4/YWWcdeXwZWezXYgZiF0$5$0$7$4$6(4/aWYW~mWudqWkXXeZWzYcu30$5$0$7$\
4$6(4/YWXukWWqZucjmy10$5$0$7$4$6(4/fWYmsWxZihanvYasejxcchWzwelWXzwsjpynwnXeanvYgxsjwanqkyWYjismws\
jpsWnbgxcfarjp_WnbgxcvZrjpceU0$5$0$7$4$6(4/aWYusWzZealWWqbqmzXz10$5$0$7$4$6(4/bWYW~WXqfqezyXWmcXX\
qhuezU0$5$0$7$4$6(4/dWYeejyagiejydgaiywuhmuXxrhafzyZaaczWqXmcnaqjefzU0$5$0$7$4$6(4/aWYusmyWfalWWr\
heuWxrhmezU0$5$0$7$4$6(4/cWYmsmXaitkkYcmdWWYrfhuWwakumzwz10$5$0$7$4$6(4/bWYW~WYbitsmyXYZWjYbiukjX\
z10$5$0$7$4$6(4/bWYemzwZoheXyXWeezuqbuWXxrhq70$5$0$7$4$6(4/cWYemzwWcmmzwuZmeXxrjalWWqbiWXxrlq70$U\
/ZWYWtmXwZWWzmqbmmF0$U/aWYa~WYwfiWkXXeZeiwXflmXV0$U/ZXXaejwYoZeewXaq_WV0$l1/YXXaejwXXaejwy12$~2/$\
~3#0(1/$X3#1$c3#1#0(2(2/cWYqsWyagWdnZulWX_XnbmkmuqXm_XYbgp72$~2/$~3#0(1/$X3#1$c3#1#0(2(2/aWYeezwZ\
gdWmXYgtkjU0$5$0$7$4$6(4/ZWYeWWxqfdmWwz12$~2/$~3#0(1/$X3#1$c3#1#0(2(2/ZWYeejyYcqceyXWmsWmy12$~2/$\
~3#0(1/$X3#1$c3#1#0(2(2/YWWYdWXrbaejmy10$U/cWYWlmXudqW_Ydm~eYyacacjXqZacjWqpeXF0$U/cWYWtmXaeZtWZd\
eZ~XmujWakYZeheiwXYpcWwgmm70$X3$yO$2$dB(2$XE$2$2$xD$XC(4(2/aWYW~WXubqWkXnZmcWwbim70$5$0$7$4$6(4/W\
XZcceV0$5$0$7$4$6(4/bWYqcWXrppenwacqk_WWehumwbiqcjXbepezU0$5$0$7$4$6(4/cWYqsmXrfZmWwagdtuWZetknwY\
jqknvYedtuWrXmseXZgpenwqhxuiXslyWzU0$5$0$7$4$6(4/ZWWmkWXqtZWmWZiheWx_10$5$0$7$4$6(4/ZWYusWzYYaWzy\
XWmsmuay30$5$0$7$4$6(4/ZWYemjzYciWzyXWmsWY_10$5$0$7$4$6(4/dWcheWyYZq_mwXchumvYed~WYpbmsuYcg~Wowqh\
hlentbqkentZqczmYlZejwZgqsnZrnafjw_10$5$0$7$4$6(4/YWYu_iXYZqcmwXchWmvYet70$5$0$7$4$6(4/YWYdmkWWZe\
WzU0$5$0$7$4$6(4/ZWYemjzWcaWjX_10$5$0$7$4$6(4/YWYedWmYYukF0$5$0$7$4$6(4/ZWYusWzWYimjX_12$j1/$i8#0\
(1/$u6#1#0(2/YWYqkWWrv30$l1/aeXqkWnqhhezXYgddmmqncejXYft_mwacqkF0$l1/ZWXatWnqdemewrphimwXWqczmqde\
ejYZaokjXrx30$l1/YWXedeXvbcezWWgpkewZaosmXYftkF0$5$0$7$4$6(4/WXZgiF0$l1/ZWXaezyWaosuXrZeazwYgdkWX\
rZosuXrZeazwYgxkF0$l1/YWXadeXvZWezmqXgumwz10$5$0$7$4$6(4/aWYW~WYqbWlmuWetmWYsv30$5$0$7$4$6(4/cWYa\
~WYYhZtnZYeddYZvhyekYZYpsWwXeZWzadw30$5$0$7$4$6(4/WYXYleuYWzxjWrZYsWqlkpcem_10$5$0$7$4$6(4/ZWYa~W\
XuZWeiwYeq70$l1/ZWXaezyWbkezWYftsmwvZWWzmqboejXYft_mwnbiezU0$l1/ZWXadenYglmewrrdWmWrfdajmYdqcXnqh\
hezU0$l1/YWXedeXvfcejnWgpsuWWgtcjoqXgqmwZaokjV0$5$h1$c5$q5$r5(4/bWYeWjyYcmcXwbmdWWwYgmsXU0$5$h1$c\
5$q5$r5(4/bWYmsmXqXockWXamkXwbcmWjwy10$5$h1$c5$q5$r5(4/ZWYmceXqnZeWXqdm70$5$h1$c5$q5$r5(4/XWXmcem\
qnZWuWqXo70$5$h1$c5$q5$r5(4/dWYeWzXqnpeXyZem_WmqnZfYyZamkWwWepeYwbqWXjwy10$U/dWYW~WYuheWkYdmdnYyh\
oWlnuaYp_muqbaczWqXm_Yay10$U/YWWYtmmuZWWjXZedaF0$U/YWYYtmmuZWWjXZediewy10$U/YWWYdWXXehWF0$l1/XWWY\
dmuXfZimU0$l1/YWXatmWuZWeiwXfZymU0$l1/ZWYWtmXvZWWzmqbmeF0$l1/YWYWdmuXfhemU0$U/aWYeWjyXealmuWelWzm\
qfqeF0$5$0$7$4$6(4/eWYeejxZeeezYqfheWZshpczXcaqszYqXymmwqbmuXxrfpsjmz10$5$0$7$4$6(4/aWYcmjXrjleWX\
rjpsmXWexcjmy12$~2/$~3#0(1/$X3#1$c3#1#0(2(2/aWYWtmXagZlWWqbmenwy10$5$0$7$4$6(4/iWYeuWwagqkjwvbyWo\
aqruezwqpZXpcdgtkkXXeZWzXiqiXzwdguWzwqzqfjwegt70$5$0$7$4$6(4/dWYeuWwagpkkXcmhWYyYYmcmuqpWfXZqlqcz\
U0$U/bWYW~mWwdqW_ZcmZnnyXXhWwdtfqkeuYm_vzXrfdaiXe~ysmwqZYsWqlkdezuqZYsWqlkZejwXXhWwdtfxmXV0$U/YWW\
YdWXqZokWXz10$5$0$7$4$6(4/aWYWteWZgpezwYdqkmwaghymwYgpejU0$5$0$7$4$6(4/ZWYa~mWuZWWjYZw30$5$0$7$4$\
6(4/YWYcejxWYcejxy10$5$0$7$4$6(4/bWYeejyXeqWzyXYZWjZnhiWnwsx30$5$0$7$4$6(4/cWYeWzyWYmeXwcgxsWYcgx\
_mYcgxczU0$5$0$7$4$6(4/YWXedeXwZWWjmZamsF0$5$0$7$4$6(4/aWYeWzXrjZeWXqdqsjU0$5$0$7$4$6(4/bWYeejyWY\
eWnwbgxsmXagqszwy10$5$0$7$4$6(4/cWYa~mmagZtnZaeddnZXjqszyZamkWwWepeoU0$5$0$7$4$6(4/aWYatmXubqeiyY\
YmcmuqjaknU0$5$0$7$4$6(4/aWWYtmXnnlmmmbgxkkXXYpcWwcgq72$kG/$kl5#0(1/$gr5#1$md5#1$so4#1$rl5#1#0(2(\
2(2$ml5#1#0(2(3/ZWYWtmXuZWWjXau30$5$0$7$4$6(4/aWYa~mWvhiWkXXeZeiwbiq70$5$0$7$4$6(4/aWYa~WXufqekXX\
YpcWwZiq70$5$0$7$4$6(4/YWYadmWXbqkF0$5$0$7$4$6(4/aWYW~mWufqumwvbakmuqXmkeYrjmezU0$5$0$7$4$6(4/ZWY\
ac_XXmdWWwacacF0$5$0$7$4$6(4/bWYeezXagxckXZgpenwsbiejmsndWWwYcmejU0$5$0$7$4$6(4/YWYdezuWYqcF0$5$0\
$7$4$6(4/ZWWYdeXZghlWWqbiWnw_10$5$0$7$4$6(4/ZWYWtmXwZWWjXay30$5$0$7$4$6(4/bWYWtmXagtezyaiqknwaqhe\
WwWeleXV0$5$0$7$4$6(4/ZWXetmmqdqkeyWfetmWrbWejwZeqknwZy30$5$0$7$4$6(4/YWWYdmuYaukmU0$U/XWXeleuYm_\
vjWrXhuvdmbWzpxXgpkeuYm_vjwWZu72$j1/$i8#0(1/$u6#1#0(2/YWYuceyWYeWF2$j1/$i8#0(1/$u6#1#0(2/YWYWdmWY\
iZaF0$U/YWYokmwXWaejwy10$U/ZWYeWjyWdelmuXXhWwdtXqcjuYk_XiXe~ycnwqZYsWqlkp_WX_10$U/XWWYdmuWZm70$5$\
0$7$4$6(4/YWYWejmrpZeWmz10$5$0$7$4$6(4/YWWYdWXrZZiWXrx30$5$0$7$4$6(4/ZWYeezyWYimmwz12$j1/$i8#0(1/\
$u6#1#0(2/XWWaijU0$5$0$7$4$6(4/bWYeejyYcqcnYrndWWwYguejU0$5$0$7$4$6(4/XWWYdmWWx30$5$0$7$4$6(4/YWW\
YlWXuZWeiwZWo70$l1/WXZdiywXv30$5$0$7$4$6(4/cWYeejyaguWjyckm_WYrnheyWqXmsnXy10$5$0$7$4$6(4/dWWYtmX\
uhuunwuhuWkbbmpuWwYedWjWqtqWzaggp70$5$0$7$4$6(4/cWYeWjyYeWdXZujyWjaudeWzWqXmcnay10$U/XXXeleuYWzxj\
WrXhuplmbWwtxXgpkeuYm_vjwWZu74$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#\
2#0(2(2(2(2(3/$aB#3#2#1#0(4/WXXcqF4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#\
2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/aWYaajyZYmmjybcetmuXYpcWwXhq74$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#\
2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/ZWYe~mWvZWWjYZy30$g2$3$q3$p3(3/cWYW~\
WYbgZtWYqlWtmuXYpcWwaiyejweu30$g2$3$q3$p3(3/aYXqkWXqnhanwYcuc_mYldezmYlZezuqbqmjYy10$5$0$7$4$6(4/\
dWWYtmXagtmnwqnpenwckqcjaWfZtmWqXm_WYqpm70$5$0$7$4$6(4/YWYqkeyWYeezmy10$g2$3$q3$p3(3/ZWYWlmXuZacW\
wZem70$5$0$7$4$6(4/YWWcejxWu30$5$0$7$4$6(4/YWXadeXvZWWjmYcmkF0$5$0$7$4$6(4/aWYeezXYgpkkWXamWzXrx3\
0$l1/XWYocmmqv32$j1/$X9#0(1/$u6#1$~F#1#0(2(2/bWYWtmXagZtXYubaWjWcgdczXdiqcF0$U/YWYokmmqrZmewXaaaj\
V0$U/WXZciF2$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/ZWYW~mWnndeiWqfieiU0$l1/aWYqsWwZm\
ZymyXWmkewYcqknU0$l1/XWYckjWnv30$l1/YWYetmWxZaaiXe~ykmwmbazZuYm_vjWrfdaiXe~yczXYy30$l1/YWYelWXxZa\
aiXe~ykmwmbyyZuYm_vjWrfdaiXe~ycjXZy30$l1/YWYdeyyWYosmWz10$l1/YWYadmmqbakmuz10$5$0$7$4$6(4/XWYYdmu\
XZm70$l1/YWXedmmqbaeiwYy30$U/ZWYeejyXYYlmuWelWnwXv32$q4/$oW1#0(1/$jG#1$wg1#1#0(2(2/XWYYdmuXZm70$U\
/cWYWtmXuheW_YdmZfYyacmsWwXeZWjagu30$U/aWYW~mWuhmWkXXeZWjZau30$5$0$7$4$6(4/aWYalmXuhiWkXXYpcmuqhu\
eF0$5$0$7$4$6(4/ZWYWtmXuZacmuqfeWF0$g2$3$q3$p3(3/ZWYW~WXuZWeiwYem70$5$0$7$4$6(4/XXXqkeWrv30$U/aWY\
W~mWXfZ~mmqhWtmWqXmkXZy10$U/aWYW~mWudqWkXXeZWzYcu30$U/YWYWtWmuZWWjXWv30$U/aWYe~WXaeZlWWnftWzmqbmm\
F0$U/ZWYetmXuZWWzmqbmmF0$U/YWYYtmmuZacWwZam70$U/dWYW~WXaeZtXXunuWkbfmmckYZYpsWwXeZWzbdu30$U/ZWYms\
WzWYosmWqdu70$U/bWYmsWzagWdXZZedtmWnfZWzmqdumF0$U/ZWYe~mmqbqceXrpdWWwXfpumwYeZymw_10$U/aWYe~mmqbq\
cnmqbqk_WWedajYZghWzYXflejV0$U/YWYqkWwWYokmwy10$U/ZWYedmmqdeezWqdaajXrz30$U/aWYe~mmqbqcXXrpdWWwZe\
dajYZghWzYXflejV0$U/bWYe~mmqbqcnmqbqkkYZghWjZZghWjyYYmcmuqZo_XYrdmsnmqfqsF0$U/YWYokWWrZaajWrx30$U\
/aWYe~mmqbqcXXrpdWWwXfpumwYetumw_12$kG/$yH#0(1/$eI#1#0(2/ZWYWtmXuZWWjXau32$kG/$yH#0(1/$eI#1#0(2/d\
WYqsWyZeWtXXrlqsmXrndnXyZYheiwXYpcWwgmmezarv32$kG/$yH#0(1/$eI#1#0(2/aWYW~WYuZqejWYgpsWYrdqejU2$kG\
/$yH#0(1/$eI#1#0(2/aWYW~WYuheWkXnZacjWnfpeXU2$kG/$yH#0(1/$eI#1#0(2/YWYackXXndWmuqbaiiU2$kG/$yH#0(\
1/$eI#1#0(2/gWYqsWyXZlejYujqWkaXZdfjygsWlZckgZtpZujqeiwaelunwmgdcjXdgZgjwXkqkiwWkqczbikqcqwy12$kG\
/$yH#0(1/$eI#1#0(2/fWYeumwrntemuulWX_YggtWXZrhZlYauxiX_Ynfm_muqbmkWwWexfuuewqkjU2$kG/$yH#0(1/$eI#\
1#0(2/bWYeejyaYWlWZrXuejwcgqsnXagtcF0$5$0$7$4$6(4/aWYqsmWrppeWXrpdWWwbeiezU0$5$0$7$4$6(4/ZWYaduXv\
ZWejXaglWnwz10$5$0$7$4$6(4/YWYqcmwWmZqmyXWeuiXrfZqmU2$Zx1/$jl5#0(1/$fr5#1$ld5#1$ro4#1$ql5#1#0(2(2\
(2$ll5#1#0(2(3/bWYeejyaaiejybiWtmuXeZeiwdcm70$5$0$7$4$6(4/ZWWYtmWuXoekXXeZWjYbw30$5$0$7$4$6(4/YWY\
WdmWYw30$U/ZWYaajyZaalmuWedajYYy30$U/ZWYW~mWvZWWzmqfieF0$U/aWYe~WYvdmeewubaWjWqZo_WZz10$U/aWYmsmy\
ZeaWzyXWmkewZgq70$U/ZWYetmXXfZlWWqZosWYz10$U/aWYa~mmqZmWzyXWmkewaYo_mYqx30$U/XWgkdWWXfdefV0$U/YWY\
etWmuZWWzmqbWqF0$U/ZWYokWwYoZeewXamkewZw30$U/ZWYW~WmudmWkXXeZWzXWv30$U/XWYYleuYm_vjWrZZsmplWhWwdt\
ZqczmmbWzpxqXcmF0$U/aWYeezXrnZeWXZeqkjU0$U/YWYaazyWYokWXXft70$U/YWYaajyWYokWXXft70$U/XWYoceWz10$U\
/XYXWmew_10$U/ZWYqsWyWYleWXrv30$U/YWYWijyWYWaF0$U/XWYoceWXfx70$U/YWYYdWXrZeejXy10$U/XWcdWWU0$U/ZW\
YWtmXvZWWzmqbmeF0$5$0$7$4$6(4/aWYWtmXufqmkXXeZWzXcy30$5$0$7$4$6(4/YXXatmWuZWeiwXdq72$~2/$qT#0(1/$\
X3#1#0(2/ZWYWtmXuZWWjXau30$5$0$7$4$6(4/cWYmsmXqfmkXwvXauWYqhmsXwYit70$5$0$7$4$6(4/ZWXaezyWdelWWrX\
gumwagt70$5$0$7$4$6(4/cWYa~WYvZWWjXaexunwqdqWjZdgpkF0$5$0$7$4$6(4/rWYqsWyagWrnwdmukzwubiejbhelezy\
jyuWjymYfgzwpmtobgqnZpbaqnlYrgrhZYrgrhd~nucetWjYqdacjXqZmcWwwan_ckrfdxawngvgzwmYnkowqvWjpwk_ukzwq\
tnhjwqx30$5$0$7$4$6(4/bWYqsWyZeWtnXubakmuqXiezuqjiunwy10$5$0$7$4$6(4/aWYqsWyXeqkWXrndWWwYgqcXU0$5\
$0$7$4$6(4/aWYWtmXuZqejWbgpkXXrhmejU0$5$0$7$4$6(4/cWacejyZamenwqnhymwdehymYcgpkjyYacezuqXm_Waqbse\
jU0$5$0$7$4$6(4/YWYokmwWYqkuWrfp70$5$0$7$4$6(4/bWYeejyagqsmXrpdeiWqhuejXz10$U/WXbgiF0$5$0$7$4$6(4\
/XWXmcewWu30$5$0$7$4$6(4/YWYWlmmvZacWwZYs70$5$0$7$4$6(4/bWcheWXrdhWkYpbeenwpbWlWWqhisWXpbm_mvYiis\
mwZchWnvYgpcF1$~2/$X3#0$0|$tV#0#0$0^#0$~6^(3(2/YWWYdWXXehWF0$5$0$7$4$6(4/XWXedmWnXw70$5$0$7$4$6(4\
/YWYdekWWbaWzU0$5$0$7$4$6(4/bWYcejxYYlejwaoZumuagteWxXbqczU0$5$0$7$4$6(4/cWYW~muaghe_WnXmsnmdgxcn\
ubgpsnmdgxsWwz10$5$0$7$4$6(4/cWYqsWyZeWtnXrleWzXrnheyWnfZeiweeq_XYrjxeiU0$5$0$7$4$6(4/aWYqsWyZeWl\
WWqbiezYy10$5$0$7$4$6(4/aWYqsmXrhZemwZghezU0$5$0$7$4$6(4/ZWWYtmWuXomkXXeZWjYbw30$5$0$7$4$6(4/aWYq\
keyWcqcnwXcmejXrhlWnwy10$5$0$7$4$6(4/bWYeezyYcqcXybiWtmWqXm_mZz10$5$0$7$4$6(4/gWYeejyaYW~WZrhu_WZ\
rlWnzZfixcjbdsu_nasjtcjyYYmcWwakqmzwakqcoasnenjxqtWXZxequszwqv30$5$0$7$4$6(4/hWYW~WYXeZlXZdiZlYbr\
lWnjYqjdnowhku_YasjpcpbjilXYxshpc_XnbaczWnfZWjbhgxmjbhgpXYxiousjwjuunjcfixkjwy10$5$0$7$4$6(4/eWYe\
uWxrnZeyYcg~WXxXexkXZrnymjaaixcjXecucYYsjtcjU0$5$0$7$4$6(4/cWYqsmyXeqezwcgpmnwubqmnwdgtsmXrphemuq\
XmsXaWjtknU5$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$lh1$~4#3#2#1#0(4(1/$X3$~u2$~4#4#3#2#1(4#0#4#3(4$qZ2#\
4#3$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3$B$1$1$C#0(1^$~4#4#3#2#1(4(3$tW1$~4#4#3#2#1(4#0(2(6(3(2/YWW\
YtmWuZWWzXWv30$5$0$7$4$6(4/YWYgtmWuZWWzXXz31$_9/$g2$h2$B$1$1$C#0(1^#0(3$a2#0(1(2$~E$f1$B$1$1$C#0(\
1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2$wA$f1$B$1$1$C#0(1^\
#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#\
0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$hD$f1$B$1$1$\
C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(\
1^#0(3$a2#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$iF$B$1$1\
$C#0(1^#0(3$a2#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$\
1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4\
$B$1$1$C#0(1^#0(3$a2#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$a2#0(1(2(3/bWYW~mWaiZlXZubaWjWnftWnZsv30$5$0$7\
$4$6(4/aWYW~WYXeZlWWqfquWwy10$5$0$7$4$6(4/YWXadWXpbqceXpbaezU0$5$0$7$4$6(4/fWYemjyZeqejyZkWfowrhy\
uiXggtsjyYYacjWqdWfYbrhxWovYsq_Xwrjp70$5$0$7$4$6(4/bWYeumwrntmmmsdqcnwuZWeiwYiucnYrv31$_9/$g2$h2$\
B$1$1$C#0(1^#0(3$L#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C\
#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0\
(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C\
#0(1^#0(3$L#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0\
(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$gF$f1$B$1$1$C\
#0(1^#0(3$L#0(1(2$iF$B$1$1$C#0(1^#0(3$L#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^\
#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#\
0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$L#0(1(2(3/ZWYeejyYcqceyXWms\
Wmy11$_9/$g2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#\
0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2\
$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$\
g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2\
$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2\
(5$gF$f1$B$1$1$C#0(1^#0(3$L#0(1(2$iF$B$1$1$C#0(1^#0(3$L#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3\
$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1\
$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$L#0(1(2(3/Z\
WYqceyZYWlWWZgpcnXrXo70$5$0$7$4$6(4/bWYW~WYujquWxubakWwWYpknXslm70$5$0$7$4$6(4/ZWYeezyWYeumwz10$5\
$0$7$4$6(4/aWYW~mWuhmWkXXeZWjZau30$5$0$7$4$6(4/ZWYusWmqpZeWXsdq70$5$0$7$4$6(4/ZWYqkeyZYaduXwbaWmw\
qhmezmz10$5$0$7$4$6(4/eWYeejyaaqejydcWfzyaqqsXxecmk_XYedWjWqhiXYxrhenXwrx30$5$0$7$4$6(4/ZWYeezwXW\
eezwy10$5$0$7$4$6(4/bWYusmwWYu_mwvXqeWYrjhWnwqhaumwsbiejwz10$5$0$7$4$6(4/aWYa~WYvZWejXZitejXZipez\
U0$5$0$7$4$6(4/YWYedWmXYhWjV0$5$0$7$4$6(4/YWYqkuWrnZeWXrbm70$5$0$7$4$6(4/YWXedWXYYmsF3$~2/$~3#0(1\
/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/cWYeejyYeqkXydiWdnYrfuejyZamkmuqXmcnay10$5$0$7$4$6(4/eWYWtmXagakj\
ZrfZdnYcYt_nwqnqeourlqczyYYmcWwZoumournqczU0$5$0$7$4$6(4/dWYeezXrfpekZdcmc_WWcqknwqbiWourhqcjZZka\
kzYrft70$5$0$7$4$6(4/cWYqsmXrfpemwvdmejZrbq_WYrndWWwYeqezZrflejZZgt70$5$0$7$4$6(4/YWXaejzWWcmmw_1\
0$5$0$7$4$6(4/ZWXedeXZghtuWWgtcenYglWnwrz30$5$0$7$4$6(4/bWYqsWyagWtXYvbakWwWexuWYrx30$5$0$7$4$6(4\
/aWYqsWyXaqkWYYltk_WnXmcXXba_kzU0$5$0$7$4$6(4/aWXetWntdqcXyZa_cnwZa_kkXXgdsWWrflmnwZeeyzwz10$5$0$\
7$4$6(4/YWYcdeXwZgyzWWgt_Wntbq_Wntx30$5$0$7$4$6(4/XWXadmmqXciWw_10$5$0$7$4$6(4/fWYeejyaaqkeyaiW~X\
arZY~mZrrqkowZkq_owfgpsWbrpqsnwqbifzarjqczWggdfjwXsqkowqXefjwWsqcjcdqiXzwqpqcparjpejbhep70$5$0$7$\
4$6(4/ZWZYWzwXaqszWYgdcF0$5$0$7$4$6(4/YWXWiuWqhtcF0$5$0$7$4$6(4/XYZZejnWgdcF0$5$0$7$4$6(4/XXXmcey\
WZaleuYm_vzWrZYsWqlkZejwXXhWwdtfZaeV0$5$0$7$4$6(4/YWYqkiWXYtcF0$5$0$7$4$6(4/XXb_cmyWYgyjwWZWqjV0$\
5$0$7$4$6(4/ZWYeejyYcqsmmYYosuwqhdlWWqbieuXXfhijwrx30$5$0$7$4$6(4/cWYYtmXagZtXXZedlXZrnaajnrplmWw\
XeZWjaXpaajnrft70$5$0$7$4$6(4/YWYcezyXbqsuyXWmsWnz10$5$0$7$4$6(4/XXb_cmyWYgyjwWZu70$5$0$7$4$6(4/Y\
WWwkmwXndquxXoZyWzYbqsuWWgtczmaghiF0$5$0$7$4$6(4/XWXadmmqXceewz10$5$0$7$4$6(4/aWYeejyYcqcnXrndeiW\
nftWnwYu30$l1/XXXWeew_10$5$0$7$4$6(4/ZYXqkmyXcWlWnWgdcjYaeleF0$5$0$7$4$6(4/aWYmsmuvfiW_WWehuWwbYt\
70$5$0$7$4$6(4/ZWYqsmmqZqckWXaq_WXrbmcF0$5$0$7$4$6(4/aWYeejyWeqcXXrdakjYXYtcF0$5$0$7$4$6(4/ZWYWlm\
XuZacWwZem70$5$0$7$4$6(4/gWYeWzXagtkXZdgpcjyfaiWjYbgtsXbegpcjyZemkXZrh~Woarfp_WYqhuezwdsafjwqjZfo\
wubaeiwWeluYxfqqcF0$5$0$7$4$6(4/eWWYdWXrZlWXwbiqkzZeaqcjwZemkXZrh~eWXrfpsjaYgp70$5$0$7$4$6(4/XWYg\
dWmXZusF0$5$0$7$4$6(4/YWYWijwWu30$l1/Wmbm_XuYe~eim_10$5$0$7$4$6(4/YWXaleXvbcWmwrbgejnYglezU0$5$0$\
7$4$6(4/ZWYmcWXsjheWwy10$5$0$7$4$6(4/ZWYatmXuZWWjXaw30$5$0$7$4$6(4/aWYeWjyaYalWWqhiWXwz10$5$0$7$4\
$6(4/ZXXwcmwXeZqWnthpcmWqv30$5$0$7$4$6(4/eWYcmjXrZiejwvZgmzXrbqmuxckqczwqnW~mYrdumuxdmqczwvbaWjWq\
defF0$5$0$7$4$6(4/bWYeezwYmZeuWsfqkmYYlhumwqhpkuWsfq_WwXgeyzwqv30$5$0$7$4$6(4/cWYcquxsZqkentbqczy\
WfedXncg~ejyYYqkentZWezwqjiejZaa__XarftkF0$5$0$7$4$6(4/bWXammwqpdWXybiatmWqXmcuZagqczU0$5$0$7$4$6\
(4/cWYemzwZmtWnyYkWtmuXeZWnwqXqezuqlWXnYsht70$5$0$7$4$6(4/aWYaduXwZWejYYgukjYZgukzU0$5$0$7$4$6(4/\
cWYqsmXrjZWnwYgqszyWYeeXxrdmmXxrx30$5$0$7$4$6(4/aWYeejzaYalWWqhiWnw_10$5$0$7$4$6(4/dWYemzwZeqmzwv\
fqmXxrfaijyYcmmzwYmqckXXeZeiwZoqsnU0$5$0$7$4$6(4/ZWYYtWmuZmejWagdcjYYcukjYXhp70$5$0$7$4$6(4/bWYW~\
WYuhWakXdgdunwnfZunwnf~umYsh~Wnwy10$5$0$7$4$6(4/aWYeejzXYpe_WWeteyXagx70$5$0$7$4$6(4/aWYWqzwYcaqz\
XshddmWYgleyU0$5$0$7$4$6(4/dWYemzwZeqmzwvhuuXxuZWenwqbiWXxrhyWYxditkF0$5$0$7$4$6(4/bWYemzwZeaajYs\
hddmWYcukjYz10$5$0$7$4$6(4/bWYemzwZemeewshddmWYcukjYnx30$5$0$7$4$6(4/aWYWtmXuZWWzWbgdcjWbgdczmbih\
ezmbipejU0$5$0$7$4$6(4/YWYcmjWrjdWmwy10$5$0$7$4$6(4/ZWYqcmmrndumwXYckjyXYZeiwYcqkiXagp70$5$0$7$4$\
6(4/YWYYdWXrbaejXXhp70$5$0$7$4$6(4/ZWYackXXndWnwWeqkiwaaqcnmnhp70$5$0$7$4$6(4/YXXukmwXXukmwy10$5$\
0$7$4$6(4/ZWYYtmWrbaijyXducnwXdukuurnheyWqXacjYZglmzmaitejU0$5$0$7$4$6(4/ZWYackXXndWmuqZmezuqXmej\
wXfusmwXfukuurv30$5$0$7$4$6(4/YWYmkeyWYdqWxXu30$5$0$7$4$6(4/XWWYdmuXYZaF0$5$0$7$4$6(4/eWYeuiXrZiu\
iXrjtcmWachezWbchejxrfZeWYpbqkWZpbqszwsXammvYgdunvYgxkjxYlZemwcchunvYeluiXshisWxYltcF0$5$0$7$4$6(\
4/hWa_kWXrdqckXZgpejXZgtmnwrplmnwakqkjafehXzbietkkXXeZWzXYldnYwhepfZwrx30$5$0$7$4$6(4/bWYeezyWfqe\
zyXWqkXZrbqkXZrdmezwz10$5$0$7$4$6(4/ZWYqcWXrfZeWXqhp70$5$0$7$4$6(4/cWYeWzyWfa~WZdedtmWrXaejwccqsn\
ZeetWzwz10$5$0$7$4$6(4/YWXedeXvZWejmYcqkF0$U/ZWYe~mWuZWWzmqfimF0$l1/aWYW~WYuZqejWYgpsWYrdqejU2$~2\
/$~3#0(1/$X3#1$c3#1#0(2(2/YWWYtmWuZWWzXWv30$5$0$7$4$6(4/ZWYWtWmuZmejWagpcXXrfWijU0$5$0$7$4$6(4/bW\
YeumwqpZiXzXWqsWZrdmenwqjqkF0$5$0$7$4$6(4/eWYqsmXagpkmwvhuW_ZeoqckYggda_XYgq_nwqZqezZrfZunwggpcnY\
rjqezZggpkF0$5$0$7$4$6(4/XWWkdmmYlZejmXYhyjV0$5$0$7$4$6(4/YWWkdWXXodquxXgZWzXYYhyjwWz32$q4/$gM#0(\
1/$jG#1#0(2/XWYYdmWXZlcmmrv32$q4/$gM#0(1/$jG#1#0(2/bWYqsWyacWtnXubakWwWcqkiwccyejU2$q4/$gM#0(1/$j\
G#1#0(2/ZWYeejyWYeumwy10$U/XWYocWnWgdajV0$l1/YWYqcWmrnZeWXrXo70$l1/YWWYdWXrbaejXWhp70$X3$yO$2$dB(\
2$XE$2$2$xD$XC(4(2/bWYWtmXuheW_YdmlmWwXeZWzZeu30$X3$yO$2$dB(2$XE$2$2$xD$XC(4(2/aWYqcuWrnlWnwZWsc_\
WnXmcnYrbiejU0$X3$yO$2$dB(2$XE$2$2$xD$XC(4(2/aWYWtmXufWakXcgdmnwqXuejwZiqceZrv30$X3$yO$2$dB(2$XE$\
2$2$xD$XC(4(2/YWYqcuWrnZeWXrXo70$X3$yO$2$dB(2$XE$2$2$xD$XC(4(2/eWYqsmwZaqc_YcgdmmXrhZdoarhmejyYYm\
cmuqlWfzaggp70$X3$yO$2$dB(2$XE$2$2$xD$XC(4(2/YWYqcmmrnZeWXrZm70$l1/aWYW~mWuZacmuqhmmzYZip70$X3$yO\
$2$dB(2$XE$2$2$xD$XC(4(2/ZWYac_WZmdeiWqdacXU0$X3$yO$2$_1$2$lH(2(2$XE$2$2$xD$XC(4(2/aWYqsWyXeqkWXr\
ndWWwYgqcXU0$X3$yO$2$_1$2$lH(2(2$XE$2$2$xD$XC(4(2/bWYW~WYudmWkXdgdunwqXyejwdcq_XZrv30$X3$yO$2$dB(\
2$XE$2$2$xD$XC(4(2/YWYqcWmrnZeyWYgdceU0$X3$yO$2$_1$2$lH(2(2$XE$2$2$xD$XC(4(2/aWYeezwZWsckWXaiezwW\
v30$X3$yO$2$_1$2$lH(2(2$XE$2$2$xD$XC(4(2/cWYW~WmudmWkXcg~ezWcg~ejwWiq_nwqjiunwrnWijU0$l1/YWYmkewn\
XaWzmqZp70$X3$yO$2$dB(2$XE$2$2$xD$XC(4(2/dWYqsmwndmeXZrhtckWXcqsmwnfqmnZrhtcF0$X3$yO$2$dB(2$XE$2$\
2$xD$XC(4(2/fWYqsmXagqkzwulWfowubWfiyYYmejwWeqkiwgsqcnwnhuuXarhtcF0$X3$yO$2$dB(2$XE$2$2$xD$XC(4(2\
/cWYqsmXagqkzwuXammwZgmmnwrhp70$X3$yO$2$dB(2$XE$2$2$xD$XC(4(2/bWYqsmXrfqckWXaq_WYbgtcF0$l1/bWYW~m\
WuZWWzXbedazuceukiwZgmkewnjimzuqv30$l1/cWYeejyagW~XXulWX_XYedWjWqlqmnwy10$l1/YWYmcWxXu30$U/aWYW~m\
WqfWlWWnftWnXqv30$l1/YWYWtWmuZWWjXWv32$q4/$gM#0(1/$jG#1#0(2/XWYc_iWuXaeeU2$q4/$gM#0(1/$jG#1#0(2/b\
WYeejyWeqknwZeqeywrbqkWYbYtkjU0$5$0$7$4$6(4/YWaYdWXrZeejnYgp70$U/YWXWdmuYedazWYw30$U/YWYWdWnYgpsg\
wXaiaznrx30$U/aWYWtmXuheWkXXeZWjZbu30$l1/aWYW~WYubmWkXnZmcWwaim70$U/XWXeleuYm_vjWrXhuplmbWzpxXgpk\
euYm_vjwWbcejV0$l1/aWYeWjyYeWlWWqbqWXwy10$5$0$7$4$6(4/WWXo70$5$0$7$4$6(4/bWYW~WYuheWkXdgdunwqXyej\
wdgq_XYrv30$U/aWYalmXufqWkXXYpcmuqZosXYz10$U/aiXaejXrdqkzmqXaejXrfcejXrfZWxXrhZWjoqZqsmwz10$U/dWY\
W~WYXfhenmqhdazwcedajwXf~m_WWedenwqZqejZrfdmnwqbocnYXfhmnmqhdazwdedajwXfZfF0$5$h1$c5$q5$r5(4/dWYW\
~WYuduWkZZmdnYyhkWlXYqdmsWwXeZWzbgu30$5$h1$c5$q5$r5(4/aWYW~WYufeWkXXYpcWwcem70$5$h1$c5$q5$r5(4/cW\
YeWzXqntWeydiackZemlmmuqZmcWwaguWjU0$l1/aWYW~mWuhiWkXnZacjWqjqWF0$l1/eWYqsWyagW~XarbiejydgW~oaggZ\
dnuZeheiwXeZeiweum70$l1/YWWYdWXrbaejmy10$l1/bWYW~WYuhiW_ZbmlmmuqZacjWnfpWYU0$l1/ZWWYtWmufiWkXXYpc\
muqdqWF0$l1/cWYqsmXrntmnwXaqc_WWexunwagqcF0$U/cWWqkmwYopWyWWdqkkZmZWanwvnymXwZcqcnwqplmWwXeZWzmqp\
WsmWXiqkF0$U/dWYeejyXeateZrlqciXaZyejwYfZfzXagdtmuXeZWzmqb_ejarXhWvWegpsewfgxeF0$U/XmZiamwmbaeWWr\
fZkmnmbaeWwWgp70$U/cWYW~WYujeWkYem~eYyaYlWjXnfdeiwWe~eYU0$U/YYXqkmwWWmkmwy10$U/YWYWdmWrXeejwXYqsW\
Xrv30$l1/bWYW~WYujmWkYcmlmmuqZacjWqfWXF0$l1/ZWYWdmXrZiejXZgp70$l1/cWYqsmXrndmmwbiqc_WnXmcnYrjyejU\
0$l1/bWYqsmXrnlWnwbaqc_WWehumwccqcF0$l1/dWYqsWyagqsXyakWloXudeeiwXeZenwqrqezZegp70$l1/bWYqsmwZaqc\
nwuXaumwYgpumwbgp70$l1/bWYqsmXrnZenwndmezYrZqejXrv30$l1/ZWWYtWmufeWkXnZmcmuqfqWF0$l1/YWYqcuWrnZeW\
XrXo70$l1/YWWYdWXrZeejmYgp70$U/ZWYaejyXcalmuWedazXZgpeF0$U/WmfydYwZYcajuaWaXzXz10$U/ZWYW~WXwZacWw\
XfpmWV0$U/dWYa~WYvbueXwuhWX_agmpuWwYYpkmuqXaczaqZo_YZz10$U/bWWhWXemZuZiXYWtcjyYcmejyagqsnymbyyZub\
WWjxnbkhezWqXmciXd~WkXWexkinxZgpkeuYm_vjwakq70$U/dWYeazvXaqckYbiqckZdglummqfkezmqnqkzwufmeewafqke\
wfgtkjYYflkmYrpleiXqZmcWwXf~WnU0$U/baXqkewWWqseWrfZmewYhpkkXXao_iXZgZlXXYflkmXrnpymwXf~ezXYflsmYr\
pZnnybgqknwdgdbwxbiqkjwahyezwqZoyzarf~bwxegpkestfiezwnfdayWukpmmwrZpkestfaezwqtozzXbgtezwnflenwnf\
henwnfdayWukhenwbgtcjoWgismwrflbxxXgismwrfdazYbYocvYrZokowrhtmewpZWfzU0$U/XWWqcfwaXqkewWao_iXz10$\
U/aWYa~WYudqekXXYpcWwXflenU0$U/XhXqsfWWgtcjWWgZejwZfZWfwYfZmewpdq70$l1/aWYYtmmnndaXwbYcczuubaWjWq\
dqWjZaedcF0$l1/YWYYtmmnndWWwXdmsmmnfdcF0$l1/YWWYtWmuZWWzmZeheuuqZp70$l1/aWWYtWmuXoWzYWfdckXXeZWzX\
bexWXwnv30$l1/YWYYtmmnndWWwWdmsWmqZp70$l1/YWWYtWmuZWWjmZehWewnv30$5$h1$c5$q5$r5(4/ZWYWtmXuZWWjXau\
30$5$h1$c5$q5$r5(4/aWXetWmufqWkZamlmWwXeZWjZay30$U/ZWWYtWmufWakXnZacjWqhmuWwy12$ZC/$mK#0(1/$xF#1#\
0(2/bWYeejyagamjyccmejxcmheyWqXmsnZy12$ZC/$mK#0(1/$xF#1#0(2/cWYemjyYeWdnYubyezuXkqkiwWkqcjaZkqsja\
y12$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/dWYeejwZmtmnXrf~WkZdeqcjXZeqcjyYYacjWqpuWF\
0$5$0$7$4$6(4/bWYaejXYgxckYagtW_XZgtenwuhqejmWhZ~WXqZmcmuqfWXF0$5$0$7$4$6(4/YWYWdmWrXeejwXYqsWXrv\
30$5$0$7$4$6(4/XWWYdmWrZaejmWhp70$5$0$7$4$6(4/aWYeejXXgpc_XYgZanwuZeamwqbWaF0$5$0$7$4$6(4/ZWWYdWX\
rZeejmZgp70$5$0$7$4$6(4/cWYeezXagxckXZghmmwuhuezYbYtckaZmlmWwXYpcWwfgqezZdgpcF0$5$0$7$4$6(4/XWchW\
eWWgt70$5$0$7$4$6(4/cWYeezXagpckYbgpmmwudmezXbYtckaZmlmWwXeZWzaWv30$l1/aWYakjXZgpcmWrZhumwqv30$l1\
/aWYqkiXZgpkiWXghumwnfp70$l1/aWYdejXZgpcmWrZhumwqv30$l1/aWYqsmXrZpkiWXgdsmXrfp70$l1/aWYdejXndqcjW\
XgdsmXrZpcF0$l1/aWYakjXZYtcjWXgdsmXrZpcF0$l1/YWYdeywWYqcF0$5$0$7$4$6(4/ZWXelWXqdWduXwbaWjWqXsmF0$\
g2$3$q3$p3(3/XWWYdmuWZm70$g2$3$q3$p3(3/aWaYtmmuZmezYrZZenwnfhanwXftejXaglWzYrv30$g2$3$q3$p3(3/eWY\
qsWyZemkXyckqcYyYmqsowXmqsowqXefjwZeqsXweghfzaggp70$5$0$7$4$6(4/YWYqsevrXaejnohp70$5$0$7$4$6(4/XW\
aYdmuYfZiWV0$5$0$7$4$6(4/bWYYtWnuZmezYrZZmnwagtezuqbwezmqfqknwZiqsWwagtejU0$5$0$7$4$6(4/dWYqsWyZe\
mkXyXkqcowWkqcowqbiezYqlqcowckqcowy10$5$0$7$4$6(4/YWYYtmmuZacWwZam70$5$0$7$4$6(4/ZWYa~WmuZWWjYWjl\
mWxz10$5$0$7$4$6(4/ZWWwkWXspdWeyXWacjYZw30$5$0$7$4$6(4/YWYackmXodWWwZWs70$5$0$7$4$6(4/XWWcdWmXYt7\
0$5$0$7$4$6(4/YWYdekWYYdeF0$5$0$7$4$6(4/ZWYqsWyWaaezXy10$l1/ZWYhizmXchueXpbqczwqbYezmqfdimvYcguiX\
rfpsjmy10$l1/YWWWWuwXYckjwrZWeuurdcejmrjtczwXWWeuurdcejmrjt_uWrXWizWXZtczwshp_uWnhZeyvYYa_iXshp70\
$U/YWYadmmqZeeew_10$5$0$7$4$6(4/XXZZejWnv30$5$0$7$4$6(4/XWYlsmuWcheiU0$5$0$7$4$6(4/WXZZa_mmbWzpxW\
gdkeuYm_vjwWXw70$5$0$7$4$6(4/XWcheewWZYuiXqz30$5$0$7$4$6(4/cXXisWwXgda_XaghinwuZgyzWdgpezYrhdquxW\
kqkjwYblezudYguiXqZpenwrhtsnZrv30$5$0$7$4$6(4/ZYXqsuWrnlmeyXb_kWYrhZumwqfeejnZgp70$5$0$7$4$6(4/XW\
cheewXXisWwnXw70$5$0$7$4$6(4/YXXisWwnZismwWcheymnfduiXrv30$5$0$7$4$6(4/WXb_cenox30$5$0$7$4$6(4/YY\
bZezuXghqiWrZdijyWYZqevXgdsmwsbgkmwy10$5$0$7$4$6(4/XXXisWwnXksmwWv30$5$0$7$4$6(4/ZWYqsmwWaqkmwy10\
$5$0$7$4$6(4/YWcheiWXglsmuqXismuWchemvYgxcF0$5$0$7$4$6(4/YXXisWwnZismwXcheyWpbWuiXrjp70$5$0$7$4$6\
(4/XWXelentXqcenoZqkF0$5$0$7$4$6(4/WYXgiF0$5$0$7$4$6(4/XYXeyzwWu30$5$0$7$4$6(4/XWYYdmuXfZiWV0$5$0\
$7$4$6(4/XWYgckWXYo70$5$0$7$4$6(4/ZWYYtmWufiWkXXeZWzYXv30$5$0$7$4$6(4/YWYgkiyYYWlWWqdaiiU0$5$0$7$\
4$6(4/aWYW~WXuhmWkXnZmcWwccm70$l1/eWYqsmwZeqknwsduejWrlqczXbgZemwcgxcnwqXammwZiq_nwqZuejYrjtcF2$j\
1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/bWYYtmXrZqcnYpbqkuwuZsmnvYgZtmWnfZWzXagq_mwy12$\
j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/bWYYtmXpbWlXZubuejYrZyejwWeqcjZaglezZbchezmrv3\
2$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/ZWYqkeyXchumwXchezWpbWlmuWcq_mwnfdmmwZgdczWa\
ghejXrbq_mwqZmejXrbqczmaaismwy12$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/cWYeejyXeWdnX\
rjiejyZmqsnmrnxenwfgZfnwXhZdnXnfhWzWqXaczYgg~mnwggp72$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#\
1#0(2(3/ZWYW~mmuZWmmwqbmezXXhp72$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/aWYYtmXuZiezY\
rXqejwZgqsmwagqkuwy11$j1/$u6$dc3$ZW4#0$1(2$h1$qE(3$i~2$h1$py1$ZW4#0$1(2$1$u2$1$sC(2(3$sN$jZ3$ZW4#\
0$1(2$1$e8(3(4(2/gWYW~WYujyW_agmpfZyioW~ZaunqXkammZvnuqjmkXwaYp_WwYYpkWwWYpcZdy10$U/ZWYaajyZYWlWW\
qfieewy10$U/XWWklWWXfdWuU0$U/aWYWteXrdmcnmqZokewuZaquxWgpkenthqczmYlpejwXb_cjXbYokew_10$U/ZWaskWw\
YaosknXghWzXYfZleuYm_vzWrZYsWqlkZezuqZYsWqlkpcem_10$U/ZWaokWnrbmsknYglWzWYfZleuYm_vzWrZYsWqlkZejw\
XXhWwdtfZaeV0$U/YWWYtmmubiW_mmbWzpxYgdaiXe~ykmwnfdaiXe~ycmwnfdaiXe~ycjmWz30$l1/XWXadmmqZckmwWx32$\
ZC/$mK#0(1/$xF#1#0(2/fWYW~WYbeZ~XYeeZtoZuveXkZgmtWXwZeheiwXYpcWwcoqXjdqv32$ZC/$mK#0(1/$xF#1#0(2/a\
WYqsmwZgZeWXZgtkjU2$ZC/$mK#0(1/$xF#1#0(2/cWYeumwagpkXYpbqczwWYqcWXZeqkzwqXqWnvYgtcjU0$5$0$7$4$6(4\
/YWXedeXwZgyzWWgtceXYllejV0$5$0$7$4$6(4/YWXetmWYldlentZqcWwZau70$5$0$7$4$6(4/XWXelentXqcuWYlt70$5\
$0$7$4$6(4/aWa_kuWrhZmuxYgddnWYlhezyXWmkXXYlpezU0$5$0$7$4$6(4/ZWXeleXrdalentZWezwYa_kuXrhhmuxagt7\
0$5$0$7$4$6(4/aWYWtmXufqekXXeZWzXcw30$5$0$7$4$6(4/aWYqsWzaaaezyXWmkXYz10$U/XWYYdmWXv30$5$0$7$4$6(\
4/aWYe~WYsbWlWWnftWXXsx30$5$0$7$4$6(4/XYXisWuXW~kjWpbWkWitv36$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#\
1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$s3#4(1/$X3$kM#5#4#3#2#1#0(6$mH#5#4#3#2#1#0(6(2/aWYmsmXqnZemXsfem\
jU6$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$s3#4(1/$X3$kM#5#4#3#2#1#0\
(6$mH#5#4#3#2#1#0(6(2/ZWYmcWXqnZmmXy16$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3\
#2#1#0(4/$s3#4(1/$X3$kM#5#4#3#2#1#0(6$mH#5#4#3#2#1#0(6(2/bWYeWjWsdmcXwqZeWzXqfmcF6$~2/$~3#0(1/$uD\
#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$s3#4(1/$X3$kM#5#4#3#2#1#0(6$mH#5#4#3#2#1#0(\
6(2/aWYmsWwZeZmWwXelWjU6$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$s3#4\
(1/$X3$kM#5#4#3#2#1#0(6$mH#5#4#3#2#1#0(6(2/XWWYdmWWfZaF0$5$0$7$4$6(4/hWaskmwYglejYrXeizWrbq_mwbgd\
lmZrZeqmwZgpezYeoeyjwga_szbqftkzyXWmsWardmejnYgqkzaga__nbYlxcjcqftkzU0$5$0$7$4$6(4/ZWXadeXYhlejzX\
WqcuXYhpejXrx30$5$0$7$4$6(4/YWXedeXwbcWmwrXkmuwYgx70$g2$3$q3$p3(3/ZWYWtmXuZWWjXau30$5$0$7$4$6(4/X\
WchWeWpbq70$U/XWchWmvZoZemWrZqczmqZismmqbcuyXrZokF2$~2/$~3#0(1/$X3$c2#1#0(2$_7#1#0(2(2/YWYucmWsv3\
0$5$0$7$4$6(4/hWYeezXagtkXZdmukjwqpmczadmusnwqZmejXZgtcjWgihXzYqfxcuU0$5$0$7$4$6(4/cWYmsWmqdmcnWs\
f~inpthpkvXrfpcnYqXeuWxqlkejwbXscjwsXs70$5$0$7$4$6(4/dWYcmjXrZiejwagxkuWshqkWZrfpkuWsheWnwshdmnXa\
gxkjwWexcuU0$5$0$7$4$6(4/XXXqkuqrhhiuwXfsseWrhpsjnWipceU0$5$0$7$4$6(4/XYXqcWobltsjWch_kjU0$5$0$7$\
4$6(4/YWbYejnXgxsjnWWwkjwYXcmzwqXo72$~2/$~3#0(1/$X3#1$c3#1#0(2(2/YWWYtmWXhZlWWqZkWzmy12$~2/$qT#0(\
1/$X3#1#0(2/bWYW~WXuhmW_XdmleiXqZmcWwdmm72$~2/$qT#0(1/$X3#1#0(2/YWWYtmWuZWWzXWv32$~2/$qT#0(1/$X3#\
1#0(2/bWYWtmXuheW_ZcmlmWwXeZWjacu32$YP/$~2/$X3#0$i4#2(1|$tV#0#0$i4#2(1^#0$c3$i4#2(1$tH#2(1(2^(3(2\
/YWYqcuWrnZeWXrXo72$YP/$~2/$X3#0$i4#2(1|$tV#0#0$i4#2(1^#0$c3$i4#2(1$tH#2(1(2^(3(2/YWWYdWXrZeejmYg\
p70$5$0$7$4$6(4/YWYmceyXb_cmwXZgyjxXgdquxYgpceU0$5$0$7$4$6(4/dWYcquxsZqkentbqczyaga~XZvfWXkZdmtuY\
ybYgyjYrfdquxZgpkentbqczmYldejwWYpcZbz10$5$0$7$4$6(4/YWYYlWXvZacWwXdq70$5$0$7$4$6(4/eWYW~WYbgZ~Xa\
cgZtYYurWfzZegddZbvhmeiwZeheiwXeZWjZew30$5$0$7$4$6(4/bWYW~WYuhie_XdoleiXqZmcWwcmq70$5$0$7$4$6(4/l\
WYW~WYujyW_agmpfZylaYfjynsqXjypWXnjyrinYjytcnojyfYhaowqlacjZnftWjYnflWjXnfdeiwWYpsecrzWYjxoquczhy\
10$5$0$7$4$6(4/gWYW~WYbiZlXXdeZ~nagglXpwqfWXzZsjZ~WXqZmcWweqifjcjgpsXxy10$5$0$7$4$6(4/eWYeejyague\
jyeeiejZfgp_WYrjyejweixckXXeZWzabeq_XbrflmXwfixcF0$5$0$7$4$6(4/cWYWdmXrfqmnwZaqcjZbglemwqfusjU0$5\
$0$7$4$6(4/ZWYalmXuZWeiwacq70$5$0$7$4$6(4/XWYgdmWXz30$5$0$7$4$6(4/ZWYgtmWvfiWkXXeZWzYXz34$~2/$~3#\
0(1/$_9/$ge5#2#1(2/$X3$WnB#3#2#1#0$Xm2#3#2#0(3$hd6$_A#3$y7#3$x7#3$c3#3#2(2(2(2(2$W4$_A#3$y7#3$x7#\
3$c3#3#2(2(2(2(2$gt5#3$y7#3$x7#3$c3#3#2(2(2(2(2(2$Xm2#3#2#0(3(3$m1$1%1$q8%1(1(3(7$gn1$tB#3#3$t5#4\
$_A#4$y7#4$x7#4$c3#4#3(2(2(2(2$e9$_A#4$y7#4$x7#4$c3#4#3(2(2(2(2#4$ZI#4$y7#4$x7#4$c3#4#3(2(2(2(2(3\
$Xm2#4#3#1(3#0(5^(2$Za1#3$c3#3#2(2$Xm2#3#2#0(3(3$XnB#3#2#1#0$Xm2#3#2#0(3$hd6$_A#3$y7#3$x7#3$c3#3#\
2(2(2(2(2$W4$_A#3$y7#3$x7#3$c3#3#2(2(2(2(2$gt5#3$y7#3$x7#3$c3#3#2(2(2(2(2(2$Xm2#3#2#0(3(3$m1$1%1$\
q8%1(1(3(7(3(2/YWWYlWXpZWlWWnflWeU0$5$0$7$4$6(4/XWcdWWU0$5$0$7$4$6(4/XWXeluntXqcuWZlx70$5$0$7$4$6\
(4/YWXaezyWYocuWYgdajV0$5$0$7$4$6(4/ZWXedeXZgdezyXWmceXZeqsmwqx30$5$0$7$4$6(4/ZWXedeXZgdlWWrXkWnw\
Ygt70$5$0$7$4$6(4/ZWXetmXvZWezXYgpmmwz10$5$0$7$4$6(4/ZWYqsmwXoZeWXZgtsmU0$5$0$7$4$6(4/bWXetmXrZoc\
nwXnZiXzZkq_WYbgdazwvdeezWWgpcYYrlqcnU0$5$0$7$4$6(4/aWXetmXagdlmWWgpsmXrbmenwXftkF0$5$0$7$4$6(4/a\
WYeWjyWeqkWYrbiWjYrv30$5$0$7$4$6(4/YWXetWmuZWWzXYw30$5$0$7$4$6(4/XZXiyzwWu30$5$0$7$4$6(4/eWXetmXa\
idazwbiqkkaWnhnevZgZlentdeezwXgq_owqXqejwWgq_nwnfZenwcgpcWarpqkiwbqq_owbkqkXZXftsjafgp_owz10$5$0$\
7$4$6(4/dWXeteXrdqkeybiymzmsndquxYgdquxYYqkzuqXafzYrfdnnwbgdvnwfmaazwsfiejwbgt70$5$0$7$4$6(4/aWYa\
qWxYlp_WntftcWntXamWntjlmuxqhpcF0$5$0$7$4$6(4/XXXadyYWmorvzWgZkXWevwykwWrkkoWrz30$5$0$7$4$6(4/XZZ\
ckznXXukjwWdccmwsfZaF0$g2$3$q3$p3(3/YWYacmwqZcmjWrv30$5$0$7$4$6(4/XXZdiuwYXqsjwYXWqjmshpceU0$5$0$\
7$4$6(4/XmZqguurXdebWrXwcjuXgbaWxrfZaF0$5$0$7$4$6(4/YXXhWvWWgxkWxmbmfaWrZYsWqlWqczWsjpceU0$l1/YWY\
etmmXeldmmmbWzpxXgdaiXe~ycmwqZYsWqlkpcem_10$l1/XWWaqzzXYYsWqlkZezmmbWzpxqXYqF0$5$0$7$4$6(4/YWWYtW\
muZacWwZam70$5$0$7$4$6(4/YWYelentXqkWntbeyzU0$5$0$7$4$6(4/ZWYmsuxYqhamwWbkezWYexsF0$U/ZWYeteXrdaa\
zyYZqcWwXfhqmway30$5$0$7$4$6(4/XXXadmmqXceF0$5$0$7$4$6(4/YWXeleXvZWemwqXkmmw_10$5$0$7$4$6(4/aWYee\
jyaaiezyXYZWzYYw30$5$0$7$4$6(4/ZWYeuiXrpZemXZghezU0$5$0$7$4$6(4/dWYqsWXrplumwaciezwvjeumwunyWkbfm\
puWwYedWjWqtWvnZrht70$5$0$7$4$6(4/aWYWtmXaeqkzyXWmsWYbgqkzU0$5$0$7$4$6(4/ZWWYdeXZcqkjzXWmsmXaeqkz\
U0$5$0$7$4$6(4/ZWcdfmyWcismwXcdvmvYghumvYgt74$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$X3$uZ1#3#2#0(3$c3$u\
Z1#3#2#0(3$he1#3#2#1#0(4(2(2/bWchemwYmpmWycaisWyYYyejwWeqczZcgtWF0$5$0$7$4$6(4/ZWWYtmWufiWkXXeZWz\
mqhaiF0$5$0$7$4$6(4/ZWYYtmXufeWkXXeZWjYXx34$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$X3$uZ1#3#2#0(3$c3$uZ1\
#3#2#0(3$he1#3#2#1#0(4(2(2/bWYeWjyZeemjyXiqcWZrfhmnwbiqcF4$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$X3$uZ1\
#3#2#0(3$c3$uZ1#3#2#0(3$he1#3#2#1#0(4(2(2/XWWm74$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$X3$uZ1#3#2#0(3$c\
3$uZ1#3#2#0(3$he1#3#2#1#0(4(2(2/ZWWYtWmufeWkXXYpcWwbem70$5$0$7$4$6(4/XWXadmWYZqkF0$5$0$7$4$6(4/YW\
XadeXvZWWjmZamkF0$U/ZWYmsWyWYleWXqv30$5$0$7$4$6(4/aYXqkWXqdeWjwuXeimwYcmcnXqft70$5$0$7$4$6(4/aWYe\
ejyWeqcnWrfeumwrv30$5$0$7$4$6(4/aWYWtWmuZmezYrZZWnwbgdcjYbaakzwaWscF0$5$0$7$4$6(4/bWYWajmsfhuWYWf\
pkjwWYeuWYqhpcexqv30$5$0$7$4$6(4/YWWctWmuZWeiwYcq70$5$0$7$4$6(4/dWYeejyagiejydeWlYaunuezYXfxejyaY\
lWjXnfdeiwWeZfnbqv30$5$0$7$4$6(4/cWYeWzyaguWjyZemsnZqphemuqXm_WZz10$5$0$7$4$6(4/ZYXqkmwYgZWWWXeZm\
zvYYisWwrXaWjWsbssmwnftcjnWgdejWXgtceWXelsmwqjZiF0$5$0$7$4$6(4/bWYW~WXuheW_ZcolmmuqZmcWweiq70$5$0\
$7$4$6(4/WXdheeU0$5$0$7$4$6(4/WXXciF0$5$0$7$4$6(4/YWacezmqnhWeyXaYejwYYo70$5$0$7$4$6(4/YWY_kmyWZe\
lWWqXkmF0$5$0$7$4$6(4/XWY_cmmtv30$l1/bWYW~WYuduWkZZmlmWwXeZWjZeu30$X3$0$0|$tV$0$0$0^$0$~6^(3(2/XW\
Wm70$5$0$7$4$6(4/cWYakjXZYtcjYbgpcmWrZhumwnfpenwqv30$5$0$7$4$6(4/cWYakjXZYtczmagqkjwWYqkiXZgdcjYb\
gpcF0$5$0$7$4$6(4/cWYqsmXrfqejwwXiWnurhueywqbaejwWz30$5$0$7$4$6(4/eWYqsmXrZqc_Ycg~WowqdmmmwrftuXw\
wZWWjZdgZfowqbiejwcmmsF0$5$0$7$4$6(4/bWYW~mWagZlWZrhqcWZrfpmnwZgqsnwy10$5$0$7$4$6(4/cWYqcmmrnlWnw\
ZYsc_WWepenwYcqcjmckqkjwaamcF0$5$0$7$4$6(4/ZWYWtmmuZmejWagpcXXrfaijU0$5$0$7$4$6(4/ZWYuceXrrZeWX_1\
0$5$0$7$4$6(4/cWWglWXZipejybiWqzwbgtWkadgZfjaunWqzZrnWqzweWwc_aggdfzauhmeiwZkqczXegdcjXdgdcjXegpk\
mZrtq_ownfdWowhglfjwWkqkowfgpcWarpqkownflunwhghfzuqdWfzbrrqcjXdgdfjbrfhWowfghfzuqlWnzbrXw70$U/YWY\
WtWnpbWlWWqZosWoz10$U/aWYeejyYcqcnyXWmkewYgq70$U/dWYammwrhle_YYcqc_ZYmdXnZrnlmmYrfqczWggpcWYrfdaz\
agg~eF0$U/ZWagimwrhZmuvagd~mWYdpejyXWaczmqbequXrhtcnU0$5$h1$c5$q5$r5(4/fWWYtWnZgpWzYrn~uWyfcWteZr\
tmcpwYjq_XwegZdnXnfheiwXeZWzbYlqcZwjgpsYU0$U/WXXcajU0$5$h1$c5$q5$r5(4/iWacejXqdqcjYujeynweedfzYqn\
huYwYoqejbagxcjyaousYyksuWjymwWXjybeaczXqbagzuqZagjwWuqcjXfgdcjXkgpcmZrfZWowqjyXjnigZYzerflXF0$5$\
h1$c5$q5$r5(4/ZWYWdmXrdaezXYgp70$U/ZWYWdmXXelmWwy10$U/XZXWeewXft70$U/ZWYalmXuZWeiwXfpumU0$5$0$7$4\
$6(4/gWYmsmXrjpenXrjZmmXrjxcjZdcqsjYbcqsjxqliejaXoqczXrjpcoXrjucjmXoqsjwXoqkuXqhdmjwWv30$U/XYXaaz\
wWtdeeuYWzxjWrZYsWqlkdejwXXhWwdtfZaeV0$5$0$7$4$6(4/cXXukmwYilWXWsZqsjwbYomzWrjpsmXbexcjmy10$5$0$7\
$4$6(4/cWYqcWXrppeXXrnxumwYcqckacmlmWwXeZWzaaiqkF0$5$0$7$4$6(4/bWYW~mWagZlnmubyezWdgpcmZrdqczYdgp\
unwy10$5$0$7$4$6(4/aWacejyWcqcnwZeqkmwYbq_mwagp72$kG/$kl5#0(1/$gr5#1$md5#1$so4#1$rl5#1#0(2(2(2$ml\
5#1#0(2(3/ZWYWtWmufWakXnZacjWqhiWF0$U/YWYaajzWYokmmqbaazmqz30$U/YWYaajzWYokmmqbeajV0$U/XWaoceWYfx\
72$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/aWYeejyaaWlmuWeqczYaghWF0$5$h1$c5$q5$r5(4/X\
WWq70$5$0$7$4$6(4/YWYeyzWYldsjyWYeWF0$5$0$7$4$6(4/aWYW~WYsbalmuWepeXxYw30$5$0$7$4$6(4/ZWYdekXZodW\
WwYYpeF0$5$0$7$4$6(4/YWXadeXvZWWjXndq70$5$0$7$4$6(4/ZWYdekXZodWWwaYheF0$5$0$7$4$6(4/aWYatmXvZWWjX\
bepeXwz10$5$0$7$4$6(4/dWYemzXrntWXXrfxWnXrfx_nWqpdWWwckucoU0$5$0$7$4$6(4/YWYaaexrpZeWXz10$U/YWYid\
WWYfdmmU0$U/YWYmkWWqv30$5$0$7$4$6(4/aWYqcmwWmhWeyXeqkyWbgpcWYrbqsmwqXeejXrhqkiwaaqkXXrx30$U/XXXal\
euYm_vjWrXhuvdmbWzpxXgpkeuYm_vjwWZu70$5$0$7$4$6(4/aWYeejyYcqcnXrndWWwYgmejU0$5$0$7$4$6(4/aWYqsmWr\
ndWXyXWiezuqhiejYZgp70$5$0$7$4$6(4/YWYqkeyWYaqmwrZo70$5$0$7$4$6(4/XWYcdWmXZukF1$q4/$jG$sc1$YN#0$1\
(2$h1$qE(3$ji1$h1$yg1$YN#0$1(2$1$u2$1$sC(2(3$sN$zg1$YN#0$1(2$1$e8(3(4(2/bWYeezwWcmmzwubeemXrhZlWW\
qdeeXZshp71$q4/$jG$sc1$YN#0$1(2$h1$qE(3$ji1$h1$yg1$YN#0$1(2$1$u2$1$sC(2(3$sN$zg1$YN#0$1(2$1$e8(3(\
4(2/aWWaejyYcmejyXWeejwYamenwrv31$q4/$jG$sc1$YN#0$1(2$h1$qE(3$ji1$h1$yg1$YN#0$1(2$1$u2$1$sC(2(3$s\
N$zg1$YN#0$1(2$1$e8(3(4(2/YWYYdWXrZhmmWrv30$5$0$7$4$6(4/cWYW~WYbgdlnZrhuejybeW~WXqZacjWnfpunarx30\
$5$0$7$4$6(4/ZWYqkuyZaWlWWYgpcXXrZs70$g2$3$q3$p3(3/YWYWlmmnndeiWqdaiiU0$g2$3$q3$p3(3/YWYqcuWrnZeW\
XrXo70$g2$3$q3$p3(3/YWWYdWXrZeejmYgp70$g2$3$q3$p3(3/YWYWdmWYu30$g2$3$q3$p3(3/XWWm70$g2$3$q3$p3(3/\
YWYqkWWrv30$5$0$7$4$6(4/cWYeezXagxckXZgpenwsXYqjyXWm_XXqlm70$5$0$7$4$6(4/YWXamjWrrZWuWYidejV0$5$0\
$7$4$6(4/aWYusmyXeWlWWnftuWxaw30$5$0$7$4$6(4/YWXetmWwZWejmYcusmw_10$5$0$7$4$6(4/cWYeejyYcqcnYrjqk\
_WWeheXZrlqkF0$5$0$7$4$6(4/ZWYusmyYYelWWqXomF0$5$0$7$4$6(4/bWYqsmwWcqcnwvXammwZgdWnwbgt70$5$0$7$4\
$6(4/ZWXelWXsdalWWrbimjXrfeezU0$5$0$7$4$6(4/aWYeejyYcqseYrZsc_WWehmuYrv30$5$0$7$4$6(4/cWYeejyaYYd\
XZulWX_YYnpumYrfhmnwqZuejwWqqczYeghqowXhp70$5$0$7$4$6(4/fWacejXrdmezYrhdlmZunanowubaeiwWYpsobrboe\
zYrjyejarht70$5$0$7$4$6(4/cWYeejyacqkeyXgqsnwdgZmnwdglejwbieezZrh~umwcgp70$5$0$7$4$6(4/ZWWYtmWuZa\
cmuqfimjYy10$5$0$7$4$6(4/bWYqsmXrpteWyXWiejwccqcnYrx30$5$0$7$4$6(4/aWYeezXrpZeWYYcqkzU0$g2$3$q3$p\
3(3/bWYW~WYbgZtnvYYcckXagdsmXrZpkmYrfdmnwdgpcWZrjqcjZpbmuiXqdismYpbucF0$5$0$7$4$6(4/YWWYdmWWbqkF0\
$5$0$7$4$6(4/ZWYqkeyXcaduXwbakWWrfdiXYrx30$U/YWYmcmWqv30$U/YWYaajzWYokWXz12$j1/$xG#0(1/$YF#1$tC#1\
$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/ZWYeejyWYimmwy10$l1/ZWYmcWXWipkkWXfdmWwZw30$l1/aWacejwYmpmeXrZmc_WW\
etWXU0$l1/ZWYqcWXrfZeWXqhp70$U/XWWYdmWXfdaF0$l1/ZWYWdmWWdqcjXy10$l1/YWYackWYYacF0$l1/ZWYqsmWrpZee\
wYYqsmXrx30$l1/ZWYatmXwZWWzmqbmmF0$l1/ZWXatmXvZWezmqbiejXagt70$l1/YWYdejWXYtcF0$U/YWYYtmmuZWeiwYc\
m70$U/YWWYtWmuZWeiwYcm70$U/ZWYeWjyZYYlWWqbieewy10$U/YWYokWzWYokmmqbu72$j1/$i8#0(1/$u6#1#0(2/dWYqs\
WyXeqkXyZkqcYyYiqcownZafjwWiq_mwqhuWowrlafjU2$kG/$yH#0(1/$eI#1#0(2/cWYqcWXZgtc_YcgdeyXagtc_WWehum\
wckqcjmy12$kG/$yH#0(1/$eI#1#0(2/bWYeejyYcqcnXrndmnwWiqcjZYgxeXYrhp72$kG/$yH#0(1/$eI#1#0(2/ZWYWtmX\
nndWWwYeacF2$kG/$yH#0(1/$eI#1#0(2/ZWYW~mWuZWWjYZu33$kG/$tm1/$zt1#0(1/$jr5#2#2|$hj5#2#2#2^#2#1^(3(\
2/ZWYWtmXuZWWjXau30$5$0$7$4$6(4/YWYcezyWYeeF0$5$0$7$4$6(4/aWYeWjyXeWlmuWelWXwbu30$5$0$7$4$6(4/ZWY\
eWjyWYimWwy10$5$0$7$4$6(4/YWYqcmwWmZqmyXWeuiXrfZieXrx32$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$y\
G#1#0(2(3/cWWYtmWufqWXZrjtcuYrn~eXarjpW_XYedeiwWeZnnarjxuXZegxkjU2$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#\
1#0(2(2(2$yG#1#0(2(3/ZWWYdmWrbqkiWZgpkmXXaqszwWdqcF2$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1\
#0(2(3/ZWYqcemrnZeyXXaqszXy12$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/YWWYdWXrZeejmWhp\
72$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/aWWqkmwXZdejyXcqkWYnhZlWWnflmWYrjheXXZgxkjU\
2$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/YWWqkuuuXeezWXghezmnbqcF2$j1/$xG#0(1/$YF#1$t\
C#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/aWYac_XXmdenwWgqczYagtumurv30$U/ZWYeejyWYimmwy10$U/ZWYmsmWqnZeWX\
qdeWjU0$U/aWYWtmXaeZlWWqbmeXwy10$U/fWYeWzXqntmWydmWtobujeXkajmtWnuqdacjXnfdWjWqjqnobqfp70$U/ZWYWd\
mXXehuWwy10$U/aWYqsmXrnZmmWrdmejU0$U/ZWYetmXXfdlWWqZosWYz10$U/aWYeejwZmdWeyXWaczXagtWF0$U/YWWYdWX\
rZeejmYgp70$U/aWYa~mWudaazYWfdtmWqXmkewbiu70$U/aWYW~WYudqmkXXYpcWwXfleXV0$U/dWacezmqhhumwuheeewrj\
yejyaakezmqZokzZegZtuYaYokzwYhuezwubkezuYedeiwWeteeweghquYrZokjYrv30$5$0$7$4$6(4/dWYeezyagWtWZuna\
fzYagZ~WXqZacjWnf~eYbrx30$5$0$7$4$6(4/bWYWtmXuhuWkXcgdunwqXmejwZiqknZrv30$5$0$7$4$6(4/dWYW~WYbgdd\
nXunafzZcgZ~WXqZacjWnfpeYbrx30$5$0$7$4$6(4/bWYWtmXuhuWkXcgdunwqXmejwccq_nYrv34$~2/$qT#0(1/$1/$1/$\
X3$Yq1$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#1#0(6#3#2(3$wf1$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#1#0(\
6#3#2(3(2/aWYWtmXubqWkXXeZeiwcgm73$~2/$qT#0(1/$1/$X3$Yq1#0#2#1(3$wf1#0#2#1(3(2/XWWYdmWWv32$~2/$qT\
#0(1/$X3#1#0(2/aWYeejyaaiejyXWacjXbu30$5$0$7$4$6(4/bWYeuWxagtckWndmmjXrhqkWU0$5$0$7$4$6(4/eWYeWjy\
YcmcnYrjyejwuhymzarhymjZrnxunweoqcjZei~ejyZamkmuqXmcnZfilfjU0$5$0$7$4$6(4/cWYeWjyXeWlXmubyezuXkqc\
jWdgpcYYrlqejwekucnwy10$5$0$7$4$6(4/ZWYmsWntfZeWXYlpcjU0$5$0$7$4$6(4/ZWYmsWntZpcmWYa_sjwy12$~2/$~\
3#0(1/$X3$bJ$c2#2#1(2|$tV$bJ$bJ$c2#2#1(2^$bJ$_7#2#1(2^(3(2/ZWYW~WmuZWWjYYelWF0$5$0$7$4$6(4/cWYqsW\
yXaqcnYrjuc_WnXmcnYcg~mjU0$5$0$7$4$6(4/rYXqkmwYmlWXyckWfzwcoqcknZglfjnZgpejyYfqkocrhhanwigZlodrpW\
gafqflYbwqhvwbwqnbZjwqhZtocrraoqfqfpgbwqjzYcwqpfZjwqhZtnubYpcXwZYpsmuqZacjWqvifpwYlqcqwshlfqwgip7\
0$5$0$7$4$6(4/cWYqsWyagWdnYubgWowrbcWowrfhaWarhpseardmezwYnq_nwy10$5$0$7$4$6(4/qWYeWjyaguWjyeoeXj\
yiwuXjymYfYjyqgvXjytmnXjyrifXjyroXXjyeur_XkrfxWtwqhmhjwaurczXygpsWkrfdWtwqXmhjwygrctjmYncjbhepksf\
qepkZdqfpkjU0$5$0$7$4$6(4/pWYeWjyaguWjyeoeXjyiwuXjymYfYjyqgvXjytmnXjyrifXjyroXXjyekmsXwbepWzXqbmk\
WwWetwcenepsobqfdxagqftnZwqfp70$5$0$7$4$6(4/lWYqsmXagtmnwXgtcjwdYqcYnfghfzbiitnzwYixczXagtmnwXgtc\
jdqpZeWXrpusebrtqcpcszukjwliZnmwz10$5$0$7$4$6(4/bWYqsWyacWtnXubakWwWcqkiwccyejU2$1/$tJ$C#0(1(1/$g\
2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2$pX1#1#0(2(3/YWchemvYgduiXnnZeWXrdhmmvYYp72$1/$tJ$C#0(1(1/$g2$f1\
#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2$pX1#1#0(2(3/YWcheuuuXeejXrZisWXpbqsmvYYp72$1/$tJ$C#0(1(1/$g2$f1#1#0\
(2$Z3$z2#1#0(2$_2#1#0(2(2$pX1#1#0(2(3/ZWchuiXXmlemwpbauiXnndWWYrfqsmwYgpcWXrbqkiwaaq_iXpbiWF0$5$0\
$7$4$6(4/YYXWizWshdeyWnft70$5$0$7$4$6(4/YWYWlWmuZacWwZWo70$5$0$7$4$6(4/XWWYlvWvZY_WakYykmwXXlWYdX\
kZejwXXhWwdtfZaeV0$5$0$7$4$6(4/WXXcqjmWf_szU0$5$0$7$4$6(4/YbXatmmvZeamwqdo_WXZit70$5$0$7$4$6(4/Yb\
XatmmvZWWjoqdemF2$1/$tJ$C#0(1(1/$g2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2$pX1#1#0(2(3/ZWYq_iXYiduiXnZcs\
jyWYeezvYcusmvYYdajU0$5$0$7$4$6(4/YWYukexXZZemuqfp72$1/$tJ$C#0(1(1/$g2$f1#1#0(2$Z3$z2#1#0(2$_2#1#\
0(2(2$pX1#1#0(2(3/XWcheexnXismuXfp72$1/$tJ$C#0(1(1/$g2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2$pX1#1#0(2(\
3/XWcheewnXismuXZpcF0$5$0$7$4$6(4/YWXedeXvZWezXnbqcuU0$5$0$7$4$6(4/aWWYtmuZgZqjYvbcezuWeleiYrbgej\
xbw31$YP/$X3$i4#0(1$c3$i4#0(1$tH#0(1(2(2/YWYWdmWYu30$5$0$7$4$6(4/eWYW~WYbiqsjyeauunwsnxmYybsadnXn\
fhWzWnfZWzbdw30$5$0$7$4$6(4/bWYW~mWaiZlWZrXuejwceqsnXbitcF2$1/$tJ$C#0(1(1/$g2$h2#1#0(2$~E$f1#1#0(\
2$Z3$z2#1#0(2$_2#1#0(2(2$wA$f1#1#0(2$a3$f1#1#0(2$s2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2(2(2$g3$u4$w4#\
1#0(2(5$hD$f1#1#0(2$s2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2(2$g3$u4$w4#1#0(2(5$gF$f1#1#0(2$iF#1#0(2(2$\
zC$f1#1#0(2$a3$f1#1#0(2$s2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2(2(2$g3$u4$w4#1#0(2(5(6$uH#1#0(2(3/YWYW\
dmWYihmjXnv30$5$0$7$4$6(4/ZWYe~mWuZWWjYZy34$_9/$~2/$~3#0(1/$We3#2(1/$X3$hz3#3#2#1#0(4$zq2$2$ov1#3\
#0(2$c2#2#1(2$lH$mf2#3#0(2$XV$ov1#3#0(2$nJ$ov1#3#0(2$mf2#3#0(2(2(2$c8$c2#2#1(2$_7#2#1(2(2$XV$c2#2\
#1(2$nJ$c2#2#1(2$_7#2#1(2(2(2(8(2/ZWYqceyZYeejyXWmcXmy12$~2/$qT#0(1/$X3#1#0(2/bWYW~WYuduW_ZbmlmWw\
XeZWjYdu35$_9/$~2/$~3#0(1/$bB#1#0(2/$tz1#3#2#1#0(4/$X3$~M#4#3#2#1#0(5$mj1#4#3#2#1#0(5(2/ZWYqsWyWa\
aezXy10$5$0$7$4$6(4/dWYemzwZmhanwbm~WYyfkWtuXrZheiwXeZWzaYfqmXxrhp70$5$0$7$4$6(4/cWYeejyaacejyYdm\
ezwYduuXxrhZteXrZmcWwcaouXashtcF0$5$0$7$4$6(4/aWYemjyYXmezwYfaezwYfeuWxrhp70$5$0$7$4$6(4/cWYeejya\
aqejydgeWjyYYmcWweeyeXwrv30$5$0$7$4$6(4/ZWYusmyWYeuWwz10$5$0$7$4$6(4/ZWYeWzyWYemzXz10$5$0$7$4$6(4\
/cWYusmyYeqejxZexuWwvZWWjXbiqszZaet70$5$0$7$4$6(4/bWYusmwZeukkWbaiejxaYiejxz10$5$0$7$4$6(4/bWYqsm\
yWeaqzYrZmsmwaYwknwYglWzU0$5$0$7$4$6(4/YWYedmWYiZqF0$5$0$7$4$6(4/XXXaleuYe~ujWrXhuvdmbWzpxXchejwX\
XhWwdtXWezwqZYsWqlkpcuWpbu70$5$0$7$4$6(4/WXXcyV0$g2$3$q3$p3(3/aWYWtmXagZlWWqbmenwy10$g2$3$q3$p3(3\
/cWYeejyagqcXXcgtc_XagtumZrhZtmWnfZWzXckqcF0$g2$3$q3$p3(3/dWYqcWXrnpeyYrfakjYnntunwXndfnudgZ~WXag\
dfjZrfdWnwdghfjwXeqsnwnfZWnwdg~ezarZpcnYrlmmowrv30$5$0$7$4$6(4/YXXetmWnndWWwXflWeV0$g2$3$q3$p3(3/\
ZWWYtmXrbWijyXWacjXZeqcF0$5$0$7$4$6(4/aWYW~mWnntWXyYYdWjWqjmeiU0$5$0$7$4$6(4/gWYeejyagac_ZXducowu\
rWvWwuvyuYwuzqX_YaelWjXqZmcWwlqakuZsvq_XarfpcF0$5$0$7$4$6(4/dWYeejyaYgmzYrn~eXXqndXYyZamkWwWehfuY\
snqkXZrfp70$5$0$7$4$6(4/aWYac_XXemc_WWepumubep70$5$0$7$4$6(4/WWZZiF0$5$0$7$4$6(4/YWYqcmuXYtcF0$l1\
/XWWgdmmqXceiV0$5$0$7$4$6(4/bWYqsmurdalXXZgZlWWYgdcjXcYtknU0$5$0$7$4$6(4/aWYemjyaYWlWWqhiWXxy10$5\
$0$7$4$6(4/ZWYe~WXuZWeiwYeu70$5$0$7$4$6(4/aWYW~WYvhiekXnZmcWwbcq70$5$0$7$4$6(4/bWYW~WXuZWWjYYguej\
xqdieXZrjpcF7$~2/$~3#0(1/$bB#1#0(2/$1/$vn1#3#2#1#0(4/$zz1#4#3#2#1$rV#4#3#2#1#0(5(5/$1/$X3$oZ2#6#5\
#4#3$rV#6#5#4#3#2(5#1$t2$1$1$1$f6$1$r6(2#0$nh1#6#5#4#3#2(5(6(7$pZ2#6#5#4#3$rV#6#5#4#3#2(5#1$t2$1$\
1$1$f6$1$r6(2#0$nh1#6#5#4#3#2(5(6(7(2/ZWYemjyWYhemXqv30$U/YWYokmWWet77$~2/$~3#0(1/$bB#1#0(2/$1/$v\
n1#3#2#1#0(4/$zz1#4#3#2#1$rV#4#3#2#1#0(5(5/$1/$X3$oZ2#6#5#4#3$rV#6#5#4#3#2(5#1$t2$1$1$1$f6$1$r6(2\
#0$nh1#6#5#4#3#2(5(6(7$pZ2#6#5#4#3$rV#6#5#4#3#2(5#1$t2$1$1$1$f6$1$r6(2#0$nh1#6#5#4#3#2(5(6(7(2/YW\
WYtWmuZWeiwYcuceU7$~2/$~3#0(1/$bB#1#0(2/$1/$vn1#3#2#1#0(4/$zz1#4#3#2#1$rV#4#3#2#1#0(5(5/$1/$X3$oZ\
2#6#5#4#3$rV#6#5#4#3#2(5#1$t2$1$1$1$f6$1$r6(2#0$nh1#6#5#4#3#2(5(6(7$pZ2#6#5#4#3$rV#6#5#4#3#2(5#1$\
t2$1$1$1$f6$1$r6(2#0$nh1#6#5#4#3#2(5(6(7(2/YWWYtWmuZacWwWbimjU7$~2/$~3#0(1/$bB#1#0(2/$1/$vn1#3#2#\
1#0(4/$zz1#4#3#2#1$rV#4#3#2#1#0(5(5/$1/$X3$oZ2#6#5#4#3$rV#6#5#4#3#2(5#1$t2$1$1$1$f6$1$r6(2#0$nh1#\
6#5#4#3#2(5(6(7$pZ2#6#5#4#3$rV#6#5#4#3#2(5#1$t2$1$1$1$f6$1$r6(2#0$nh1#6#5#4#3#2(5(6(7(2/YWYWdWmYY\
ucF7$~2/$~3#0(1/$bB#1#0(2/$1/$vn1#3#2#1#0(4/$zz1#4#3#2#1$rV#4#3#2#1#0(5(5/$1/$X3$oZ2#6#5#4#3$rV#6\
#5#4#3#2(5#1$t2$1$1$1$f6$1$r6(2#0$nh1#6#5#4#3#2(5(6(7$pZ2#6#5#4#3$rV#6#5#4#3#2(5#1$t2$1$1$1$f6$1$\
r6(2#0$nh1#6#5#4#3#2(5(6(7(2/aWYW~WXuhWakXnZmcWwbcumjU0$5$0$7$4$6(4/YWXadeXvbcWmwrXgqmwZgt70$5$0$\
7$4$6(4/ZWYocmWsbmcjWXfZWexYepkWxy10$5$0$7$4$6(4/YWYckmwqXaeiwy10$5$0$7$4$6(4/aWYW~WYudqekXXYpcWw\
Zgq70$5$0$7$4$6(4/ZWXatWmufeWkXXeZeiwagq70$5$0$7$4$6(4/aWYeezyaYWlWWqhiWnwz10$5$0$7$4$6(4/aWYW~WY\
udmWkXXeZWzXcu30$5$0$7$4$6(4/bWYeejyacqkeyXgqsnwWiq_mwqhemnwrduejU0$5$0$7$4$6(4/hWYeWjyZeqejZrnZn\
nwXnxeeyYdefzwYbefzwqbceowdgtcjnWoqkjwgsmnzwYpqsjbhwuviXrbsejxsvqnpvYghanwsjxkjU0$5$0$7$4$6(4/ZWY\
qcWXXitcjWYgt70$5$0$7$4$6(4/cWYeejyaYqWjyZkq_WYrjmkkXnZacjWqfWfjZz10$5$0$7$4$6(4/bWYemzwZoleXyXWe\
ejwYcqsWZrhmkF0$5$0$7$4$6(4/aWYqkuWrnZeWXrdmWjwYcmWjwy10$5$0$7$4$6(4/aWYeyjXrppuWXYltk_WWetmWwZeq\
kF0$5$0$7$4$6(4/bWYmsmXrpZWnYrZeWjwagq_WYrft70$5$0$7$4$6(4/XWWWWjyWYdWeU4$~2/$~2/$~3#1(1/$ah5#2#1\
#0(3/$X3$vl1#3#2#1#0(4#4|$tV$vl1#3#2#1#0(4$vl1#3#2#1#0(4#4^$vl1#3#2#1#0(4$c3#4#2(2^(3(2/XWWYdmWWv\
30$U/ZWYW~mWwZWWzmqfimF2$q4/$gM#0(1/$jG#1#0(2/YWYqkuWrnZeiXXaqcF2$q4/$gM#0(1/$jG#1#0(2/YWYaiywuXa\
mmuy12$q4/$gM#0(1/$jG#1#0(2/ZWYqsmuXgZdmWYglmmwnv32$q4/$gM#0(1/$jG#1#0(2/ZWYaiywuXiezWZgheyXrv32$\
q4/$gM#0(1/$jG#1#0(2/bWYeejyYcqcnYrndWWwYguejU2$q4/$gM#0(1/$jG#1#0(2/aWYac_XaYckjyXgqcWXrZpknXrfe\
ejU0$l1/dWYqsWyacWtnZunuWkYbghXkYndmsWwXeZWzahu30$l1/ZWYeezwWYqsmwy10$l1/YWYYdWXrZeezmYgp70$l1/YW\
YYlumrbWlWWqZgezXy10$l1/XWYYdmuXZskWU0$l1/YWWYlemrbWlWWqZgezXy10$l1/XWWYdmuXXskWU0$l1/ZWYqcuWrnZa\
uwZmdWWwYcqcXU0$5$0$7$4$6(4/ZWYWtWmuZmejWagpsWYrXoejU0$U/XWakdWWXfdeuU0$U/XXXaleuYm_vjWrXhuvdmbWz\
pxXgpkeuYm_vjwXZq70$U/XWakdWWXfdmeV0$5$0$7$4$6(4/ZWYwkmwYYqkkWXaqkeXrjlmmwz10$U/XYXaleuYWzxjWrXhu\
plmbWwtxXgpkeuYm_vjwXZq70$5$0$7$4$6(4/WXZgqF0$U/XYXaleuYWzxjWrXhuplmbWwtxXgpkeuYm_vjwWZu70$5$0$7$\
4$6(4/XYXalentXqkWntZaqzU0$5$0$7$4$6(4/aWYa~mmubqWXxubaWjWnfxeexaw30$5$0$7$4$6(4/aWchWuvYmhuiXWdh\
WkYpbWyiXujisWmpbWtuXrZhqmwnfdWjWqjismZpbmseYpbquiXqhp70$5$0$7$4$6(4/aYXismWpbmkjnYglsWnZglsWwvZg\
yjWrZisWXpbmsuXpbmuiXqht70$5$0$7$4$6(4/dYXismWpbmkjXpbiuiXqptmeyaiyejyckafjyZaafzarnqcjXgghfjarfd\
eowegpkWZrfZmowegpcmZrfhqmarpqkjwYbefjbrhpseYpbquiXqhhiowpbeqowpbmkF0$U/XaXaleuYWw~jWrXhud~mbWq~x\
XgpkeuYm_vjwXZq70$U/bWYeezXrfqckXZgpezYrbaijyXYZeiwZam70$l1/aWYeWjyaYWlWWqhiWXwy10$l1/YWYqkuWrnZe\
WXrbm70$l1/YWYdiyWrfZeyWnfp70$l1/ZWYdejXrXaejXrZp70$U/XWWYdWnqZaiF0$5$0$7$4$6(4/aWYeejyaaiejyXYZW\
zYYu30$5$h1$c5$q5$r5(4/aWYW~WYufeWkXXYpcWwceuceU0$5$h1$c5$q5$r5(4/fWYusWyZeackZdihyjnegtWjnZgpWjx\
YlZtmmYldejwWelWYntjhvYxqpymuxsrinjwy10$5$h1$c5$q5$r5(4/cYXqkWwYbqkWwsdWlentXqkWYYlxkXZsfleXZsfp7\
0$5$h1$c5$q5$r5(4/ZWYeeWxqnZemXy10$5$h1$c5$q5$r5(4/eWYusWyaaqmXxqnZfXxamhvmZeipc_XnbmkWwWYpsoby10\
$U/ZWWYtmWvZWWjYqbo_WYXft70$l1/XWakcmyWYokmmz10$l1/aWYWtmXuheWkXnZacjWnftmXU0$l1/XXXqcWU0$l1/YWYc\
tmWuZWWzmqdaiF0$l1/fWYW~WnXgpcXyckWfzaqnlneYrndnowXjqckcjmhinwaYp_muqbaczWnfZeiwfqm70$U/ZWYaazyZY\
elWWqZocnXz10$U/YWYqcWmrnZeWXrXo70$U/ZWYW~mmvdmWkXXeZWzmqdaiF0$5$0$7$4$6(4/YWYWleXwZacWwXbu70$U/Z\
WYWlmXuZacWwZem70$U/aWYW~WXvheWkXnZmcmuqZokXZz12$j1/$i8#0(1/$u6$Zn2#1(1$~k2$s7#1#0(3(2/YXXukmwXnZ\
mmmXitkeU2$j1/$i8#0(1/$u6#1#0(2/XWYYdmWXhdaF2$j1/$i8#0(1/$u6#1#0(2/XWWYdmuXZukeU2$j1/$i8#0(1/$u6#\
1#0(2/eWYW~WYujmWkacmtWeyhqanjyjuWtnubYpcnuqdmsmuqZmcWwkkm72$j1/$i8#0(1/$u6$Zn2#1(1$~k2$s7#1#0(3(\
2/YXXukmwXWaejxy12$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/aWYeWjyWeqcnWrfeejYZgpcF2$j\
1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/YWYWdmuYYm70$5$0$7$4$6(4/XYXqsuxWu30$5$0$7$4$6(\
4/ZWYaejyZYWlWWqfiumwy10$g2$3$q3$p3(3/YWYWdmWrXeejwXchmmvYu30$5$h1$c5$q5$r5(4/XWXelentXqcuWYlx70$\
5$h1$c5$q5$r5(4/bWWeyzuqZeuWxqphenXsndWWwYa_snYsx30$5$0$7$4$6(4/aWYe~mWuhiWkXXeZeiwbiu70$5$0$7$4$\
6(4/XWYYdmuXXksWntjdeF0$5$0$7$4$6(4/aWYqcWXrnpeWXrndWWwbamejU0$5$0$7$4$6(4/bWYeezXagpckYbgpWuwudm\
ezXXZtckXXeZWzXaYp70$5$0$7$4$6(4/YYXidWXapdWWwZausuU0$5$0$7$4$6(4/YWWqkWyWYisWXy10$5$0$7$4$6(4/ZW\
YeejyWYimmwy10$U/ZWYW~mWuZacmuqdmWF0$l1/XWWYdWnqZaiF0$l1/ZWYusuwXbWmzwqbcezmqfdaWXqfxceU0$l1/dWYe\
mWWrdkezWrjt_uXrbaezXWgpkjxnfqkjwbiqczYXhxejWXaeWmwZdqkmwshlymwYYq_WWrftszuagtcjwsXo70$5$0$7$4$6(\
4/YWYqkmWWYwkjwy10$l1/WXZdkeU0$l1/WXZdajmy10$l1/WXZccjmy10$5$0$7$4$6(4/YWXamjzWWcmWx_10$5$0$7$4$6\
(4/cWXetmXvXkekZZoZvXygiWlXYrdeejwXkqcjWggpsobrjWfzU0$5$0$7$4$6(4/aWYWlmXsfalmuWelWXxbw30$5$0$7$4\
$6(4/aWYeumwrpZeWXZgpezU0$5$0$7$4$6(4/bYXqkmwYXqsmwZeqkzyWacejXrbcezXagqkzwz10$5$0$7$4$6(4/jWYeej\
yXaoezYrjyezwvpaa_bimxmZymYrfjydYrfjypaY~nucetmqwpgdcjYogpgzuqdafzuqbegzuqZegzuqXagjfrZpsuerbrsub\
rvqkZdrht70$5$0$7$4$6(4/ZWYismwYYqcjmqXaejXqZqcewsXo70$U/ZWWYtmXXeZlWWqdmWF0$U/ZWYWdmuZam_mWqv30$\
U/aWYaajyZeaWjyXYZeiwbcmkewau30$5$0$7$4$6(4/aWYWtmXagdlWWqbmenwz10$5$0$7$4$6(4/aWYeezyacWlWWZgdcj\
XZgqkF2$ZC/$mK#0(1/$xF#1#0(2/YWYqkeWsnZeWXXftkeU2$ZC/$mK#0(1/$xF#1#0(2/YXXukmwWmZeuWsbaazwXv32$j1\
/$i8#0(1/$u6#1#0(2/XWYYdmWXv32$j1/$i8#0(1/$u6#1#0(2/YWYWtWmuZWWjXWv30$U/YWYokmmqrZeewXau70$l1/YWY\
as_WnbidmmmbWwtxXgdaiXm_zcmwqZYsWqlkpcem_10$U/ZWYcWjXqnZeiXqZo_mW_10$U/ZWYmsWyZaaWjzXXhWwdtZqkeuY\
m_vjWrfdaiXe~ycjmWz30$U/ZWWYtmXwfimWwwZYsWe~khezmmbWwtxXgpkeuYWzxjWrfdaiXe~ycjmWz30$U/ZWYmsWzZaaW\
zyXXhWwdtZqkeuYm_vjWrfdaiXe~ycjmWz30$l1/YWYadmmqXgeWxz10$l1/WWZocumqv30$U/YWYetmWxZaaiXe~ykmwXXhW\
wdtXqczmmbWzpxqXYqF0$U/YWYilWXXqdaiXe~ykmwXXhWwdtXqczmmbWzpxqXYqF0$U/XWWgleuYm_vjWrXhewdmbWzpxXgp\
keuYm_vjwXZq70$U/XWXeleuYm_vjWrXhuvdmbWzpxXgpkeuYm_vjwXZq70$l1/XWYYlmmwZYsWqlkdezuXXhWwdtXqczmmbW\
zpxqXYqF0$l1/XWYYluWwZYsWqlkdezmmbWzpxWgpkeuYm_vjwWXw70$l1/WXXYleuYm_vjWrZYsWqlkpcem_10$g2$3$q3$p\
3(3/aWYusmwYllumvZi_sjxWYusmwYbt_mXpduqywsjp70$g2$3$q3$p3(3/aWYcmmwnfdmmwpbeqywqZeezupduqywqZeezu\
pfWkWiohpsjXrb__mmXaqczWYglsWnohpkWXrdlmfvrfdmmwpfWkWiohpsjXrb_sjWXZeezuqZeezvYagkjwXaqkyvZigkjwX\
aqkyvaWdWcvrfxsmwYbt_mmXaqczWYglsWnohpkWXrdlmfvrfdmmwpfWkWiohpsjXrbgkjxy10$g2$3$q3$p3(3/aWcheuuuZ\
wyjWYghejXrZqkmwrXeejwXj_cWXrbqsmwrZp_mmYYqkiwYYq_iXYbtcjXXgd_yXcbtcjXXgd_iYmZWpywqjdejnohpeeXXgp\
smWrdhmevrfhemwpduqywqbaezvaWdWcvrfxkmwYbtszXaidejnohhmmvZigkjxsv30$l1/XWWkdWWYfdWuU0$U/XWYscWWrr\
ZeewXYaejV2$j1/$i8#0(1/$u6#1#0(2/bWYW~WYuhuW_YZmlmmuqZacjWqnqWF0$U/YWWYtmWuZWWjnqdaiF0$l1/XWXelWm\
wZYsWe~kdezmmbWwtxWgpkeuYm_vjwWXw70$5$0$7$4$6(4/XYbYuiXmZWxzwrXWmvxrv30$5$0$7$4$6(4/ZWYeezwWYqsmw\
y10$5$0$7$4$6(4/ZWacejnYYqkjwvXamumZetsmwz10$5$0$7$4$6(4/dWXaejzXcqcnWrhuWzwqlmemwcgpseXrfdmmwqpd\
WWwYdqseXZgtczueamezYYgxejwsx30$5$0$7$4$6(4/fWYeezXrfpeWXrhqcjncgpsWZrfdlmXegZlXbdeZtmWnfZenwagdc\
zYggpenwhmmkjwdeqejarfhiowqhafjwz10$5$0$7$4$6(4/dWXetmXagtejwaiq_WYrlqWzwqboemwrfdWzyXWm_mYdgpenw\
egpsjnYghiXXrhpkF0$5$0$7$4$6(4/fWYeezXrfpeWXrhqcjnYiqkjwcedlnXegZ~XbbeZtmWqXmezYrflWnYrjqczYggpen\
whimkjwYhafzwqpmkF0$5$0$7$4$6(4/XWZYmjzWWciWx_10$5$0$7$4$6(4/cWYeejyaaqkeyXiqkiWcglejYrfdiyZrhasn\
XpbqkiYrhp_nucaqcjU0$5$0$7$4$6(4/bWYW~WYudeqnvZgdtnXvdeWzWqXmsXneclezU0$5$0$7$4$6(4/ZWYeqmwYgtckX\
Ydq_mwrdeymwZgtk_WWehmeYpdqkF0$5$0$7$4$6(4/YWYateWYchezwXagejXrhhmeXrbqkzU0$5$0$7$4$6(4/aWYeejyYc\
qseYrfqk_WWehmuYrhqkF0$5$0$7$4$6(4/bWYatmXvZoekmbo~eeyfkWXjybem_WXrfhenwqbmejwXiqcjWcgpsYZrbYfjar\
x32$~2/$~3#0(1/$X3$bJ$c2#2#1(2|$tV$bJ$bJ$c2#2#1(2^$bJ$_7#2#1(2^(3(2/YWWYdWXXehWF0$g2$3$q3$p3(3/aW\
YWtmXuheWkXXeZWjZbu30$5$0$7$4$6(4/gWYeWjyYcmcnubgxeyZrfZdoautyeYwuvqXkdWntWXwZoqczXhgdcjXfgpkmarZ\
pcmarZpsnahitfjU0$5$0$7$4$6(4/fWYeWjyaguWjyZemceaYfhazarfZ~XaqpeajnqtqkYnqbosowfaosewhgxcjyZYhWzW\
nfZWzZau30$5$0$7$4$6(4/cWYW~WYbgZ~WYujyejaYfhazZrnlmWwXeZWjYfaosewegp70$U/aWaYtmXXeZlnXYeZteXrZmc\
Wwcgeajnqv30$5$0$7$4$6(4/aWYeWjyYeiWjyaaYtmWqbYejwZieajnqv30$5$0$7$4$6(4/fWWYtmWufqW_Zeoqc_bbimck\
afmlXpwkaosewigZtnYqfm_WwYedWjWqzynewYftfjU0$5$0$7$4$6(4/hWYeejyaaqejydmWtobuxavYxutqWkdfmZfownao\
sewfgZlYcrbfajnqvqckadYpsXwbYpcXwZeheiwXeZeiwocfajnqtq_anqbokpwsv30$5$0$7$4$6(4/YWXedWXZZqcjXaZqc\
zU0$5$0$7$4$6(4/aWYa~WYvZWWjYYetuWwz10$5$0$7$4$6(4/cWYeejnYdqkzwYfqsjwbeteWXrbkezwaipcmWYghymwrfu\
cjwsXs70$5$0$7$4$6(4/gWYeWzXsfmkXZqlyyjwqnqynpthpczaqfZvWxfeZmWwXgmcjYci_uvxrfpcjwsXs70$5$0$7$4$6\
(4/eWYqsWyagW~nYulqWkbhmpnXybYpWzXqbmkWZrZpcWZrZp_YZigp70$5$0$7$4$6(4/YWYWmjzWZalWWqbimF0$5$0$7$4\
$6(4/YWcheuvYmhuiXXdhW_WWehuiXZchWjny10$5$0$7$4$6(4/ZYXqsuWYltckWndeimwsdemjU0$5$0$7$4$6(4/YWcheu\
vYmhuiXXZlsWyXWmsmvYcisWwYv30$5$0$7$4$6(4/ZWYackXXnpmWyYYdWjWnfZenwqbqejwXgqkiwbcheuupbm70$5$0$7$\
4$6(4/XWYYdmWXv32$1/$tJ$C#0(1(1/$g2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2$pX1#1#0(2(3/YWYcmzwXZdiWxrnZe\
mmYitsmmsv30$5$0$7$4$6(4/YWWYtmWuZgyzWrZgyjWrflmuxWv30$5$0$7$4$6(4/YWchWuvYmhuiXXdhW_WWehuiXZchWz\
my12$1/$tJ$C#0(1(1/$g2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2$pX1#1#0(2(3/cWYqsmXrjZanYrZpeiwsnZeWXrdmej\
xbguejwy12$1/$tJ$C#0(1(1/$g2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2$pX1#1#0(2(3/dWYqsWXZgpkuurntmXydWYtm\
uXoqcjWfgpkoZrdmejxWhuezubYpsjU2$1/$tJ$C#0(1(1/$g2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2$pX1#1#0(2(3/bW\
YqsmXrjZieYsjZdmWYglWnwshaqjU0$5$0$7$4$6(4/ZYXqsuWrnZeyXYZqszXYihmjU0$l1/bWYeezXagxckYbgZauwudmez\
mXhZtmWnfZWzXXv30$5$0$7$4$6(4/YWcheuvYmhuiXWdhW_WWehuiXZchWzmy12$1/$tJ$C#0(1(1/$g2$f1#1#0(2$Z3$z2\
#1#0(2$_2#1#0(2(2$pX1#1#0(2(3/dWYqkeXYcqczwuhuW_ZWnhemarZpcmarZp_WYrlafjxbguejwWjp70$5$0$7$4$6(4/\
ZWYqsmuwXeemwZYx70$5$0$7$4$6(4/ZWWYtmXuZacWwZaucXU0$5$0$7$4$6(4/YWYdeizWaamF0$5$0$7$4$6(4/ZWYdmmw\
wXaeyXYgx70$5$0$7$4$6(4/ZWXatmXvbmekXXghWmwqhimzvYepumwbgqkF3$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#\
1#0(2(2(2(2(2/$g2#2#1#0(3/bWYWlmXufqW_ZcmlmmuqZacjWqnqWF3$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(\
2(2(2(2(2/$g2#2#1#0(3/ZWYqcWXrnZeWXrZiejU3$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2\
#1#0(3/cWYW~WYudmWkZdmZfYyacmsWwXeZWzYgu33$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2\
#1#0(3/ZWYqsmwWYeezwy13$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/eWYeejyYcqcn\
Yrdqc_ZYmdXYydmqsnwhmpuWwYedWjWqtmXF3$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(\
3/aWYeumwrhZemwYglejU3$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/dWYqsmwZmtmXy\
cmWloXudeenwcgdczWbgxejwWgqsnwqpqejZrlm73$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#\
1#0(3/ZWYYdWXrdqkWXrdqsmXrv33$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/XWXaij\
wWu33$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/aWWYtmXrfqceYrndeiWqdmezYrbm73\
$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/ZWWYdWXrdqkWXrdqcuXrv33$~2/$~3#0(1/\
$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/ZWWYtWmufeWkXXYpcWwbem70$5$0$7$4$6(4/bWYW~mWubo\
ezYujyeknZgdseXrZpkWwWehinwew30$5$0$7$4$6(4/YWYateWrbcejnYgt70$5$0$7$4$6(4/aWYeWjzYealWWqbqWXwz10\
$5$0$7$4$6(4/YXXocmwXeZeWwy10$5$0$7$4$6(4/eWYemzwZoteWZrpdWWwcgusmZeoqszXeoqsjYsjtkF0$5$0$7$4$6(4\
/ZWYYtmXufaakXnZmcWwacm70$g2$3$q3$p3(3/ZWYqkmuudammwuZWWjYZYp70$g2$3$q3$p3(3/YWYcckWYgdmmwYYp70$g\
2$3$q3$p3(3/YWYackWYYacF1$_9/$g2$h2$B$1$1$C#0(1^#0(3$a2#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$\
z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1\
$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1\
$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$a2#0(1(2\
$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2\
$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$iF$B$1$1$C#0(1^#0(3$a2#0(1(\
2(2$zC$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1\
(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a\
2#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$a2#0(1(2(3/XWcdWWU0$5$0$7$4$6(4/aWYWtmXubqWkXXeZeiwcgm71$_9/$g2$h\
2$B$1$1$C#0(1^#0(3$a2#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$\
1$1$C#0(1^#0(3$a2#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B\
$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4\
$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z\
3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(\
2(5$gF$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$iF$B$1$1$C#0(1^#0(3$a2#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$a2#0(1(\
2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2\
$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$a2\
#0(1(2(3/cWYemjyagumjyXYZWzXcihenuqfymjwy10$5$0$7$4$6(4/ZWYgtmWufiWkXXeZWzYXz30$5$0$7$4$6(4/YWYqk\
eyXZeduXwbaWmwqfaqF0$5$0$7$4$6(4/ZWYWtmXufaqkXXeZWzXXx30$5$0$7$4$6(4/aWYW~WYuhiekXnZmcWwbcq70$5$0\
$7$4$6(4/ZXXusuxXaqkzWXXusuxYgtcF0$5$0$7$4$6(4/cWYqsWyagW~nYulqW_XnbmkWwWedXnYrv30$5$0$7$4$6(4/cW\
chemvYghumWpbqkjybieejydaWtmWdgpcmZrfqczWaglejwWeqcnwZgp_nvYguWnvYgtcF0$5$0$7$4$6(4/bWYismwYcauiX\
rhZlmYpbWlWWZglezuqjismXpbqcnYZchezwy10$5$0$7$4$6(4/YYXaWzwYXqsuWrfp70$5$0$7$4$6(4/aWYeejyWeqcnwX\
eismwYcmuiXrhp70$5$0$7$4$6(4/amhu~fsctdaWxrXtm~pijkdmmXexkjwmhWWgsctdezmXhxcjnYgdiuwsfhiuWsdukjwY\
demzwqXo70$5$0$7$4$6(4/aaXqkuWrjhiuWrbgejxrfpymwXZqsjwabiWWwshpceU0$5$0$7$4$6(4/ZWYeejyYcqsWyXWms\
mXy10$5$0$7$4$6(4/YWYYdWXrbaejXy10$5$0$7$4$6(4/aWYatmXufqekXXeZWzXcw30$5$0$7$4$6(4/ZWYeejyYcqsmyX\
WmsmXz10$5$0$7$4$6(4/YWYYdWXrbaejXz10$5$0$7$4$6(4/aWYaduXvheWkXXgZenwqhuezYagt70$g2$3$q3$p3(3/bWY\
emjyaaimjyYiWtmuXeZWjZdu30$g2$3$q3$p3(3/aWYemzwWcqckWXaqkmXrjdWnwy10$g2$3$q3$p3(3/aWYusWyWeqcnWYi\
tcnXrv30$5$0$7$4$6(4/aWYaduXvdqWkXXgZenwqhiezYcgt70$5$0$7$4$6(4/bWXatmXvfqWkZdolmmwZYqczXWgpcnYrf\
WfzU0$5$0$7$4$6(4/XXXa~fWrlocupXgt71$1/$X3$cH#0(1$lR#0(1(2/YWYWlWmuZacWwZWo71$q4/$jG#0$2|$gj5#0#0\
$2^#0$xD^(3(2/ZWYW~WXuZacWwaam71$1/$X3$cH#0(1$lR#0(1(2/YWYWdmWYu32$~2/$hd5#0(1/$X3#1$c3#1$g8#1#0(\
2(2(2/bWYeWjxZemcWxndamjYYipcjU0$5$0$7$4$6(4/ZWYemjyZaalmuWeZqmU0$5$0$7$4$6(4/cWYatmXsfatXXdiZlXa\
vdeWzWqXmcoZz10$5$0$7$4$6(4/aWYdmkXZeuc_WWetWXXnjx70$5$0$7$4$6(4/ZWYeeixwXammXqx30$5$0$7$4$6(4/YW\
YadmWYiZiF0$5$0$7$4$6(4/YWXedWXXihmF0$5$0$7$4$6(4/cWYa~mWsfatnZZiZdoYvdeWzWqXmcoZz10$5$0$7$4$6(4/\
aWYdmkXZeuc_WWetmmuqfu70$U/aWYW~WYXeZ~mmubaWjWqhueewy10$5$0$7$4$6(4/XXXqkiWnv30$5$0$7$4$6(4/ZWYWa\
jXrjZeWXrjp70$5$0$7$4$6(4/bWYW~WYudqW_XdmlmmuqZmcmuqnuWF1$j1/$u6#0$0|$Za2#0#0$0^#0$~6^(3(2/YWWYdW\
XXehWF6$~2/$px2#0(1/$Yv2#1#0(2/#2$~2|/#3$qT#1#0(1(1|/$me3#4#3#2(3/$~h3$wf5#5#4#3#0#2(5$h~3#5#5$yf\
1#6#5#4#1(4#4#1(1|^#5$zf3$yf1#6#5#4#1(4$yf1#6#5#4#1(4#4#1(1^$yf1#6#5#4#1(4#3#1(1^(3^(3(2/aWYqsmXr\
jZmWxXgduWxYgpcF0$5$0$7$4$6(4/YWYmkiWnZacjU0$5$0$7$4$6(4/aWYeuWwqpZemXaexsmU0$5$0$7$4$6(4/aWYeWjw\
ZqZeWYYcmsjV0$5$0$7$4$6(4/aWYeWjxZoZeWYYcmczU0$5$0$7$4$6(4/aWYeuWwsrZemXaepsWV0$5$0$7$4$6(4/XWbYe\
jzXb_cmwWZu70$5$0$7$4$6(4/eWYeejyXeqejydmWlXbunqeowufa_WwYiqcowqZuezuqXWfjwcuqsXahgtcF0$5$0$7$4$6\
(4/ZWYeejxWWwckWXaiejxXu30$5$0$7$4$6(4/dWYW~WYbeZ~nXeeZtnZqdaXjyZamkmuqXmsnay10$5$0$7$4$6(4/YWYmc\
mWqv30$5$0$7$4$6(4/ZWYqsWyXaqkeyXYZWjYXv30$5$0$7$4$6(4/bWYmsmwXnpeXXqnxmWyYYqejwWgqcjZbgdaF0$5$0$\
7$4$6(4/XWcYdmuZfZiWV0$5$0$7$4$6(4/YWYucWmsnZeWXsZm70$5$0$7$4$6(4/ZWYeWzwWWsckWXaiWzwWv30$5$0$7$4\
$6(4/aWWYtmXufWakXcgdmnwqXuejwceiWzwcWscF0$5$0$7$4$6(4/ZWYqkeXrpZeWXrdq70$5$0$7$4$6(4/ZWYqsmyWYee\
zmZgt70$5$0$7$4$6(4/ZWYeejyWYhumwXw30$U/bWYmsmXqpZeewXamkXwZeqWjwz10$5$0$7$4$6(4/aWXatmXagdlWWrbi\
ejXagqkzU0$5$0$7$4$6(4/cWYqsmXrpteentnpunZqndquxYgdumwagpkentXuezwqdyWnwrnuezU0$5$0$7$4$6(4/cWYqs\
mXrpdenwZeqk_ZXb_c_mYlhezmYldejwWcqcnwnfZumwdgp_mmeipejadgpkzYcgt70$g2$3$q3$p3(3/bWYqsWyacWtWZrbi\
ejyYYacjWqdyejZy10$g2$3$q3$p3(3/aWYeejyYcqsWYrndWWwYcqejU0$U/ZYXqkmwWaqckWYZqkewYgdumwYep70$5$0$7\
$4$6(4/XWXedWmXZqsF0$5$0$7$4$6(4/bWYeejyaYo_mwYcqkkXcmheyWqXmsnmqhq_nU0$5$0$7$4$6(4/ZWYokmyWdelWW\
rbaajYrdmezU0$5$0$7$4$6(4/ZWXetuuXghejnnZq_mmqhZlWWqbcsmwZgheinagdazwz10$5$0$7$4$6(4/aWYeWjyZYYtu\
WbgtkinWgqkzuqbcknwYghiyYrdaazwy10$5$0$7$4$6(4/aWYa~mmqbqcnyXWmcnXrhemzU0$5$0$7$4$6(4/bWYYtmXuhuW\
_ZZmlmmuqZmcWwdgukeZsv30$5$0$7$4$6(4/ZYZZejnnZqckWZghiyWrdqseXrZlejU0$5$0$7$4$6(4/YYXqkmwYXqcuwuX\
asuWrbqkimy10$5$0$7$4$6(4/YWWYteWYgtseXrZqseXrXscF0$5$0$7$4$6(4/YWXelWXuZWWjmZw30$5$0$7$4$6(4/eWY\
W~WYubue_YaodvnyhuqsoybYpeiwZehWzWqXmcpcrrq70$5$0$7$4$6(4/XWXedmmqXceewz10$5$0$7$4$6(4/aWYWtmXagZ\
lmuWYpcnYrbm70$5$0$7$4$6(4/ZWYdWmwWgdkkXnZismwYYlezyXWmsmuZYpezU0$5$0$7$4$6(4/YWYqkeyWYgezWrZo70$\
5$0$7$4$6(4/XWYdamwnx30$5$0$7$4$6(4/XWXedmWnXs70$5$0$7$4$6(4/cWYqkeyZeaduXwjiWkaaYZ~XbfeZtuYrfiej\
wYkqczWdgdcjWdgdczbdghiF0$l1/ZXZZmzWYixkmuXjZmjXqv30$X3$yO$2$dB(2$XE$2$2$xD$XC(4(2/aWYWtmXuZqejWb\
gpsmYrfqejU0$X3$yO$2$dB(2$XE$2$2$xD$XC(4(2/aWYYtmXuheuWxubaeiwWexeuYsv30$X3$yO$2$dB(2$XE$2$2$xD$X\
C(4(2/ZWYeejyXZdezmnZsc_WnXaczmZidiiYrhdaXxy10$X3$yO$2$dB(2$XE$2$2$xD$XC(4(2/ZWYWtmXuZacmuqfeWF0$\
X3$yO$2$_1$2$lH(2(2$XE$2$2$xD$XC(4(2/cWYqcWXrnpeXycaiejyYmqkWarfZWowqjWfzXbgZfjU0$l1/YWYmkiWnZacj\
U0$X3$yO$2$_1$2$lH(2(2$XE$2$2$xD$XC(4(2/hWYeejyagW~XaYgZtobunifpwuxeX_YmgpfzdrfWgjwZWr_pwqbWgzdrf\
dWqwqXWgzdrfZgowmuyWowr~qkjU0$X3$yO$2$dB(2$XE$2$2$xD$XC(4(2/aWYW~WYXiZlnmubakWwWeteeYsv30$l1/aWYW\
tmXagZlWWqbmenwy10$l1/bWYqsWyacWtnXubakWwWcqkiwccyejU0$l1/dWYeezwXcmezwuZuWkaZeqckXXoqkiwWcqcjafg\
pmnZrhp70$X3$XW4$2(1$_w3$s7$2$xD(3(2/aWYYtmXuheuWxubaeiwWexeuYsv30$l1/ZWYeezwXWeezwy10$U/aWYqkeXr\
rlWXzXWmsewYcqkXV0$5$h1$c5$q5$r5(4/bWYW~WYujquWxubakWwWYpknXslm70$5$h1$c5$q5$r5(4/bWYqsWyXeqkXyXY\
ZWjXbcukjZaip70$5$h1$c5$q5$r5(4/XWXqceU0$5$h1$c5$q5$r5(4/YWYqcWmrnZeWXrXo70$5$0$7$4$6(4/aWchWvyYc\
isWyYeqejyXf_sWXrhdmnwcgpcWZrhqkiwWcqkiwXf_smXpbqkjwaiismwax30$5$0$7$4$6(4/XWcheumqdhekWXchWvU0$5\
$0$7$4$6(4/ZWYYtmmufeuWwvXseknZghqmwqbcejwZWqcjXWgpkWWrfxuiXXZo_iXz10$5$0$7$4$6(4/aWYeWzyYeWlWWqb\
qWXwz10$U/bWYqsmXrptuWYrndWmuqZosmXrjq70$U/YaXq_uWrfxajmWXm_uWWehazwqz30$U/YWWYdyXWWaWmwmby~lXrfd\
ajXmdWWmWXgpcyXWWammwz10$U/YWYidWuZWWeWWrXleWWXeZ_WWWYaejuZWWeWXrx30$U/bmdWWmWWgdWkuZWWemXrfWtXXb\
eZ~XYvdasWwXYpcWwXfpWyXWWamnwqXlWWWXeqkF0$U/aWWlWWWXYqsWwuZW_WWWYmezyXYZWzmqfW_WWWYiejwmdWWmWbgt7\
0$U/YWYadiX~~ZezmqXlWWWXYqsWwXWlWWWXaqczU0$U/XXXYejuZWWeWWrfZ_WWWYWezU0$U/YWWlWWWXYqcjuZWWeWWrpda\
yXWWaujWrZY_WWWYykmwqZosmWz10$U/aWWlWWWXYqcjuZWWeWWrplmmwZYqkkYYgZ_WWWYeejwmdWWmWbgddyXXWaWyXWWau\
jXrZmcWwXXlWWWXklejwXfteewagZ_WWWYmejwmdWWmWcgt70$U/XYdZWmwWu30$U/bWYqsmyXaoezwXaqkkZYasckXXeZmnw\
qZo_XZrhq70$U/YWYokmymdWWmWWgdajuZWWemWrXlWWWXeZ_WWWYeezU0$U/YmdWWmWWgZ_WWWYWejwmdWWmWXgdleuZWWem\
xWgdajnXgheF0$l1/aWcheinWgdejxYXqsmwqdisWwYXqcuwqdWmzvYaYejWnZusWwZetcjxWv30$5$0$7$4$6(4/dWYmsmXq\
jlWnYqjpsnWsbmsuxbeZmjwaYemnWsbmsuxsjxcjmy10$5$0$7$4$6(4/aWchmuWYgtszWZglsWwXZucmvYgdWmvYagejxZch\
WzwqZaiWxrdismwsv30$U/YWYedmmqZaajXz10$U/YWYokmyWYokWX_12$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2\
$yG#1#0(2(3/eWYWtmXZgpWnwsf_ckZdgZXowfoqsjotlqckXXeZWzXdmqczYpbuuiXspisWbpbucowqf_cF0$5$0$7$4$6(4\
/dWYaejyZemejyckyejydgeiowqdmc_XYedeiwWedviXdchmebrftuiXqv30$5$0$7$4$6(4/eWYeWjyagaWjydmqWjyakW~o\
aufiWjXqZmcWwiseiowqlmcF2$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/aWYmsWwZeZeWXZepcjU0\
$l1/ZWYa~WXuZWeiwXfhWnU0$5$h1$c5$q5$r5(4/YWWYdmWYehWF0$5$h1$c5$q5$r5(4/YWWYdWXXehWF2$j1/$xG#0(1/$\
YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/cWYeWzXqfmckZYcucXxbeZlWWqbyWjnZimkjU0$g2$3$q3$p3(3/aWYW~m\
WuZqejWbgpkXYrhiejU0$g2$3$q3$p3(3/aWYqsWnZgpkmwuXammwZaqseYrbqcjU4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$\
n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/XWXedWmXy34$j1/$X9#0(1/$XA#1(1/$y\
A#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/aWYeejyYcqcXzXWmsmY_14$j\
1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/cWYe\
ezwYmdmmXrbqkmwrZeumwrnheXXrhhuWYrdqsmwrr~mnweglmnwegddnZfgtcnZagtkkYZehWzWqXmkYarrq_XV4$j1/$X9#0\
(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/aWYeezWrrZa\
XzXWqsmYrdmezXrhqsF4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(\
2(3/$aB#3#2#1#0(4/aWXetmXrfiezyXWq_WYrbqkXYrbqkF4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2\
$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/ZWXatmXvZWezXYgpmmwz14$j1/$X9#0(1/$XA#1(1/$yA#2$e3\
#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/ZWXetmXrbaezyXWqsmXagtsmXYgtkF\
4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/Z\
WXatmXvZWejXZghWnwz10$5$0$7$4$6(4/aWYeezyXeWlWWnftuWYrx30$5$0$7$4$6(4/bWYeejyYcqsWYrnxmmyYYmcWwde\
uezU2$j1/$i8#0(1/$u6$ol1$1#1$p7#1#0(2(3$nk1#1$~I$1$1$u2$1$sC(2(3#0$vI$1$1$e8(3(4(2/XWWm70$5$0$7$4\
$6(4/ZWWYtmXufWakXnZmcWwacm70$5$0$7$4$6(4/YWYqcexXXskeWXgtsjwWv30$5$0$7$4$6(4/YWXaejzWYYizmXaqkjx\
Wz30$5$0$7$4$6(4/ZWYYtmmufiWkXnZmcWwbcm70$5$0$7$4$6(4/ZWWYtWmufeWkXXYpcWwbem70$5$0$7$4$6(4/ZWYYtm\
mufeWkXXYpcWwbem70$5$0$7$4$6(4/XWWYWzU2$ZC/$mK#0(1/$xF$iR#1$dc1#1$zm1#1#0(2(2(2$sb1#1#0(2(2/ZWYW~\
WXuZacWwaauceU2$ZC/$mK#0(1/$xF#1#0(2/ZWYeejyYcqceyXWmsWmy12$ZC/$mK#0(1/$xF#1#0(2/ZWYqceyYcWlWWYgd\
cjXagZaF2$ZC/$mK#0(1/$xF#1#0(2/YWWYdWXrbaejmy14$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d\
5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/aWYatmXubakXYsrheWwWeZqnU4$j1/$X9#0(1/$XA#1(1/$yA#2$\
e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/aWYatmXnntWXxYqheWwWexWuU0$5\
$0$7$4$6(4/cWYeejyaYWtnYufqejaXftejyZamkWwWeZfomqjqcF0$5$0$7$4$6(4/aWYeejyaYWlWWqhmWzXagpWjU0$5$0\
$7$4$6(4/YWYokmwWYqkWwy10$5$0$7$4$6(4/cWYmsmwZemknwsXeezXbgxkWXrfqejxqv30$5$0$7$4$6(4/cWYmsmwZemk\
nwqXeezXbgpkWXrfqejwqv30$g2$3$q3$p3(3/YWacuiXrZwc_mYlZezuYcheentZeyjwy10$g2$3$q3$p3(3/ZWYW~WXuZac\
Wwaam70$5$0$7$4$6(4/cWWqkWXrdmejwXaq_WYrftckZcghenwacqsjXbgpumwshZlWWqlyejXYgp_mXrhqejwciqcXYrftc\
F0$g2$3$q3$p3(3/dWYeezXagpckXZghmnwuhuezYeYtckXXeZWzXamqsnarjp70$5$0$7$4$6(4/aWYeezyaYWlWWqhaymwa\
gt70$5$0$7$4$6(4/ZWYeezyYcqceyXWmsWmz10$5$0$7$4$6(4/YWWYdWXrZeejmy14$j1/$X9#0(1/$XA#1(1/$yA#2$e3#\
2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/XWYYdmuXfZiWV4$j1/$X9#0(1/$XA#1\
(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/XWYgckWXYo70$5$0$7$\
4$6(4/XWWakiU0$5$0$7$4$6(4/YWWglWXnndWmuqXkmF0$U/aWYW~WYudqWkXXYpcWwZgm70$U/ZWYaajyZaaajyXWacjXau\
30$5$0$7$4$6(4/ZWWYtmWufeWknYgdkmuqXacjmagmcF0$5$0$7$4$6(4/iWYeezyaaiezycaalnYrnWlnYrrWdZcrxW~Zcg\
eZlaegeZ~afjeZlagupWXzZqjaczYnfpWzXqbmkWwWedgqwhum_Ycqht70$l1/aWYeejwZmZeWYYcqsjU0$l1/YWYdkmunpZe\
ewXaq70$l1/ZWYa~mWwZWWzmqfimF0$l1/ZWYW~WXuZWeiwYem70$l1/ZWYqcWXrpZeewYYq_mWrx30$l1/ZWYemzwWYqcWXr\
ZpcF0$l1/YWYqkiWXYtcF0$l1/YWWamjxXu34$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W\
3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/XWYgdWmXZusF4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$\
d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/ZWYcmjXrnZyWzZYctmuXWqcjmZw34$j1/$X9#0(1/$XA#1(1/$y\
A#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/bWYcejyZYomjXrnZyWzWlado\
Zufa_WwYYqcjWcgp_nYz14$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(\
2(2(3/$aB#3#2#1#0(4/cWYcmjXrnpeuYsdqckmcodaYxbgda_YfmqckYndmsWwXoqkiwWkqcjabw30$U/aWYW~WYudmeewub\
aWjWqdueewy10$U/aWYetmXufqekXXeZWzmqdumF0$U/YWYWdmWXfheewy10$U/cWYW~WYuheeuwulqW_aempuWwYedWjWqru\
WF0$U/bWYeezyZeW~WZubaunwqXqejwXflmnZrx30$5$0$7$4$6(4/aWYeezyYcqsWYrndWWwYcqezU0$5$0$7$4$6(4/ZWYW\
dmXrZlmmwZYqcF0$5$0$7$4$6(4/YWXamjzWaamF0$5$0$7$4$6(4/YWYaWWxsx30$U/ZWYeWjyWYhuWwXu30$U/ZWYqsmyWY\
okWXrdq70$U/aWYqsWyYeWlmuWaqcjYYgqcF0$U/XWakkWyXXhWqltXqkiuY_yZiXm_zkmwqZYsWqlkpcuW_10$U/ZWYmsWzW\
Yokmmqbm_mU0$U/aWYeWjyaWYlmuWYp_WYqbqWjU0$U/cWYW~WYqhuWjyZeWtmuXYpcmuqlWXzXcep70$U/YWWcejzWYokWm_\
10$U/ZWYeejzYWYlWWagpkewYWoejV0$U/aWYqsWyZealWWqZosmXrhq70$U/aWYokWyYcaajYrpdWWwXfhWnmqhqsF0$U/bW\
YqsWyacatnmqbWtmuXeZWnwnfdajZdYocnwz10$U/ZWYeejzWYokmXYgx70$U/ZWYskWXrpZeewXaiezU0$5$0$7$4$6(4/cW\
chemvYmlumwaeqczYbgxmnwqnluiXcYosnmqh~unwqnluiXbYoknmqhxmnwqndquxZgdquxYgdczmYldejwXb_cmwnfxWYU0$\
5$0$7$4$6(4/ZWWqkmWrfZWmwYaqcjyWaeezXZgp70$5$0$7$4$6(4/ZWYac_XXYZlmuWepuWU0$g2$3$q3$p3(3/cWYW~WYu\
dueXwudWfXwudeeiwXeZeiwfmm70$g2$3$q3$p3(3/cWYW~WYudqmXwudqWYwudeeiwXeZeiwfmm70$5$0$7$4$6(4/ZWXele\
XrdkezyXWmkuXrZgejxZfqkF0$5$0$7$4$6(4/ZWYcmjntbqc_mZglieXsb_kzXrplimwnXmkeYrdgezU0$5$0$7$4$6(4/YW\
Xetmmgld~fuXezkmwZb_kWWrhpkeXrdcyWxYltsmwz10$5$0$7$4$6(4/bWYusmXnhddmXbghmzWqdqWXxrx30$5$0$7$4$6(\
4/YWYqkuWrnhamwYZeezwabqsuuYgpcF1$YP/$X3$i4#0(1$c3$i4#0(1$tH#0(1(2(2/aWYW~WYudqWkXXYpcWwZgm70$5$0\
$7$4$6(4/ZWYWlmXuZWeiwacm70$5$0$7$4$6(4/cWYW~WYuduW_XemZvXyacacjXqZacjWqryWF0$5$0$7$4$6(4/bWYisWX\
pbmckYXmluiXachWzmcchWjyYYmcWwckismmqv30$5$0$7$4$6(4/WXZlsmmy10$5$0$7$4$6(4/ZWWYtWmufWakXnZacjWqh\
iWXwy10$5$0$7$4$6(4/bWYW~WYujieXwubakmuqXm_nXbep70$5$0$7$4$6(4/YWYWlmmuZacWwZYo70$5$0$7$4$6(4/bWY\
WtmXagmkzyXWmsWYbimkzU0$5$0$7$4$6(4/eWYeejyYeqkXyZkq_mYrndvXyheeXzyacacjXnfdWjWqvuuXbqht71$YP/$X3\
$i4#0(1$c3$i4#0(1$tH#0(1(2(2/aWYqcWXZgtckWXaq_mWagtcF1$YP/$X3$i4#0(1$c3$i4#0(1$tH#0(1(2(2/bWYeejy\
aYWlWZrXuejwcgqsnXagtcF2$~2/$~3#0(1/$X3#1$c3#1#0(2(2/YWYackXXndWmuqbaiiU0$5$0$7$4$6(4/aWYWtmXvhaa\
kXXeZumwqjiezYz15$_9/$~2/$~3#0(1/$bB#1#0(2/$tz1#3#2#1#0(4/$X3$~M#4#3#2#1#0(5$mj1#4#3#2#1#0(5(2/ZW\
YemjyWYheWxZu30$5$0$7$4$6(4/gWYaijyZeWtXYunanYwuvqfYwunqWkbkmxeXwaeleiwYYpkWwWYpcqckepcYU0$5$0$7$\
4$6(4/ZWYWtmXXhZlWWqbmWF1$_9/$g2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2\
$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$\
1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1\
^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$\
1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$\
1$C#0(1^#0(3$L#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$L#0(1(2$iF$B$1$1$C#0(1^#0(3$L#0(1(2(2$zC$f1$B$1$1$C\
#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1\
^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(6$uH$B$1$1$C#\
0(1^#0(3$L#0(1(2(3/YWYWlWmuZacWwZWo71$_9/$g2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$L\
#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(\
2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2\
$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(\
2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g\
3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$L#0(1(2$iF$B$1$1$C#0(1^#0(3$L#0(1(2(2$z\
C$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2\
$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(6\
$uH$B$1$1$C#0(1^#0(3$L#0(1(2(3/XWWYdmWWv36$_9/$~2/$~3#0(1/$bB#1#0(2/$tz1#3#2#1#0(4/$~M#4#3#2#1#0(\
5/$X3$_t3$~M#5#4#3#2#1(5$~t3$~M#5#4#3#2#1(5$qU$~M#5#4#3#2#1(5$nJ$~M#5#4#3#2#1(5$mj1#5#4#3#2#1(5(2\
(2(2$Yu3$~M#5#4#3#2#1(5$nJ$~M#5#4#3#2#1(5$mj1#5#4#3#2#1(5(2(2$~i1$~M#5#4#3#2#1(5$qU$~M#5#4#3#2#1(\
5$nJ$~M#5#4#3#2#1(5$mj1#5#4#3#2#1(5(2(2$jT$~M#5#4#3#2#1(5$mO$~M#5#4#3#2#1(5(1$Xk1$~M#5#4#3#2#1(5(\
1#0(4(3(4$gn1$~M#5#4#3#2#1(5$mj1#5#4#3#2#1(5$~i1$~M#5#4#3#2#1(5$qU$~M#5#4#3#2#1(5$nJ$~M#5#4#3#2#1\
(5$mj1#5#4#3#2#1(5(2(2$jT$~M#5#4#3#2#1(5$mO$~M#5#4#3#2#1(5(1$Xk1$~M#5#4#3#2#1(5(1#0(4(3(3(2/cWYW~\
WYujeWXxufWX_ZfmpumuqbmkWwWYpkYmy16$_9/$~2/$~3#0(1/$bB#1#0(2/$tz1#3#2#1#0(4/$~M#4#3#2#1#0(5/$X3$_\
t3$~M#5#4#3#2#1(5$~t3$~M#5#4#3#2#1(5$qU$~M#5#4#3#2#1(5$nJ$~M#5#4#3#2#1(5$mj1#5#4#3#2#1(5(2(2(2$Yu\
3$~M#5#4#3#2#1(5$nJ$~M#5#4#3#2#1(5$mj1#5#4#3#2#1(5(2(2$~i1$~M#5#4#3#2#1(5$qU$~M#5#4#3#2#1(5$nJ$~M\
#5#4#3#2#1(5$mj1#5#4#3#2#1(5(2(2$jT$~M#5#4#3#2#1(5$mO$~M#5#4#3#2#1(5(1$Xk1$~M#5#4#3#2#1(5(1#0(4(3\
(4$gn1$~M#5#4#3#2#1(5$mj1#5#4#3#2#1(5$~i1$~M#5#4#3#2#1(5$qU$~M#5#4#3#2#1(5$nJ$~M#5#4#3#2#1(5$mj1#\
5#4#3#2#1(5(2(2$jT$~M#5#4#3#2#1(5$mO$~M#5#4#3#2#1(5(1$Xk1$~M#5#4#3#2#1(5(1#0(4(3(3(2/ZWWYtmXXiZlm\
uWelWXU0$5$0$7$4$6(4/aWYeejyYcqsWYrndWWwYcqejU1$_9/$g2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$~E$f1$B$1$1$C#\
0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#\
0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$\
L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hD$f1$B$1$1$C#0(1^#\
0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0\
(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$L#0(1(2$iF$B$1$1$C#0(1^#0(3$L\
#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0\
(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L\
#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$L#0(1(2(3/ZWYW~mWYiZlWWqfWaF0$5$0$7$4$6(4/aWYW~WYuhiWkXXYpcmuqdqWF\
0$5$0$7$4$6(4/XWXadWmXiZiF0$5$0$7$4$6(4/aWYeumwqpZemXagxsmU0$5$0$7$4$6(4/ZWYW~WmsZalWWqfieF0$5$0$\
7$4$6(4/aWYeejyYcqcXyXWmsmYy10$5$0$7$4$6(4/cWYeejyXeWtnXunqW_XnbmkmarfZenwqnafzZy10$U/XYXWeewz12$\
j1/#0/$5#1$0^#0(1$7$4$6(4/aWYa~WYvZWWjYYetuWwz10$5$0$7$4$6(4/ZWXadeXvfeuWwubaWjWnfZinU0$5$0$7$4$6\
(4/ZWYW~WXXiZlWWnfZanU0$5$0$7$4$6(4/aWXatmXubquWxubaeiwWetmnU0$5$0$7$4$6(4/aWYalmXnnlenuubaeiwWex\
enU0$5$0$7$4$6(4/bWYW~WYujqmWxufqe_XYedeiwWeZaoU0$5$0$7$4$6(4/aWYW~WYXiZdeYvbakWwWepmnU0$5$0$7$4$\
6(4/ZWYe~mWvZWWjYZy30$5$0$7$4$6(4/ZWYWtmXvZWWjXXfqkF0$5$0$7$4$6(4/YWYokmyWYokWXz10$g2$3$q3$p3(3/d\
WYW~WYnhqc_ZemdfXYsnlmWwXeZWzmag~WowqpacF0$g2$3$q3$p3(3/dWYqsmwWYq_mwuhammwZgZ~XXegZ~WYcgt_marnlm\
WwXYpcWweom70$5$0$7$4$6(4/XXXedmmXiZqF0$5$0$7$4$6(4/YWYYleXvZWWjXXdqkF0$g2$3$q3$p3(3/ZWWcmmwnjZdm\
uYcqkWU0$g2$3$q3$p3(3/YWWYtWmuZWeiwYcm70$5$0$7$4$6(4/dWYeejyaYWtnZagZdYYshqkoYrnleiXnfdWjWqnymjbc\
gp70$5$0$7$4$6(4/cWYusWyagWdnYubWfzWegpcWarflWXxeg~Wowy10$U/aWYW~WYufiWkXnZacjWqjiWF0$5$0$7$4$6(4\
/iWYqsmXrhhanwqXaejXrhqsnZrfdlWXrdqsnwXaqkowcgZtnbudmezcrnq_WYrtqcowu~qXkYZehqmwnfdeiwYXqczYcg~Wo\
wrbYgjwbiq_pwgglXpwqx30$U/YWYYdWXrZeezmYgp70$U/XWYoceyXXhWwdtXqkeuYm_vzWrfdaiXe~ycjmWz30$5$0$7$4$\
6(4/WYbhizmy10$5$0$7$4$6(4/aWYeezXrhZiWXrdqkjyWYeumwagtceU0$5$0$7$4$6(4/bWYWtWmuZmezYrjqcWYrhqsnw\
qbmenwcgtceYbgxezwy10$5$0$7$4$6(4/eWYW~mWaiZ~mYvX_m_agilfkcnrinzybem_WwXb_smWrhpkentbWezwqnqnowz1\
0$5$0$7$4$6(4/eWYeumwsnteWZsnlWoYrj~ekmcqhnXxhopuWwYedWmwqpmXowz10$5$0$7$4$6(4/ZWWYdeXwXoekXXWqcz\
XbeqkF0$5$0$7$4$6(4/ZWWctWmuZWWnwnfhWnXrx30$5$0$7$4$6(4/eWYusmXrhpWzYYcqkjZqlqcjWbkqkWxqbiezwaiye\
jwqv30$5$0$7$4$6(4/bWYqsWyagWtXYubakWwWexuWYrv30$5$0$7$4$6(4/cWYeejyaYW~WYrjiezZrnheWwWexuXYrnqcF\
0$5$0$7$4$6(4/aWYeejyWeqcnWrbmezXrv30$5$0$7$4$6(4/aWYeezyaaiejyXWacjXbw30$5$0$7$4$6(4/YWWYtWmvZac\
WwZaq70$5$0$7$4$6(4/YWWwkWmsjZeWxy10$5$0$7$4$6(4/bWYmsmyacWtnXvbaeiwWeluXwcw30$5$0$7$4$6(4/aWYasm\
wudmezmuZqezuWcqcjXnhq_WU0$U/aWYosuWrnlWXwXfdW_WWepeXwXfdajnZgp70$U/dWYmkewXfhqmwufqWzmqjyWzmqflu\
WwuZacWwbkmsXaqfhuWwy10$U/cWYmsWyXamcnYqflmXwuZacWwbim_XU0$U/cWYmsWyagmkWXqfxuWwuZacWwbim_XU0$5$0\
$7$4$6(4/cWYcmjXrZiejwvXaeXZrfdqWxZguejwrbmeXZrftczU2$~2/$~3#0(1/$X3#1$c3#1#0(2(2/XWWaijU0$5$0$7$\
4$6(4/ZWWYtWmufiWkXXYpcmuqdqWF0$5$0$7$4$6(4/bWWYtmWufqejYWhZluYslqkuYsXsc_XYedeiwWYpknmciZfjZdgpk\
F0$5$0$7$4$6(4/XXXqcewWu30$5$0$7$4$6(4/bWYqsWyagWtmXrdWlnZudasWwXeZeiwdgm70$5$0$7$4$6(4/YWYYdWXrZ\
eejXy10$5$0$7$4$6(4/XWYcduWwZWezWYchejwYclmmU0$5$0$7$4$6(4/XXXWeew_10$U/ZYXaezwWWaezwvdaemwuZWumw\
nfdajnYcqkjYZgt70$5$0$7$4$6(4/aWYeumwrhZmmwvXeemXagtkzWZgt70$5$0$7$4$6(4/aWYqkeyWcqcnwZYmmmwrhlWn\
wz10$5$0$7$4$6(4/aWYeezwWcqkkWYYiezwXeqkF0$5$0$7$4$6(4/aWYeejyWeqkiYYcqkjYXgt70$5$0$7$4$6(4/ZWYqs\
myWYeezXz10$5$0$7$4$6(4/cWYeejyagq_myWdadYYdgZ~muYYqcjWdgp_narfq70$U/XWXWijU0$U/XWWaijU0$U/ZWYqcW\
XrfZeWXqhp70$5$0$7$4$6(4/ZWchemvYedsWzWWcuiXYchWzXqz30$5$0$7$4$6(4/ZWYisWXpbmskWWbismXpbmkWx_10$5\
$0$7$4$6(4/cWYqsmXqboeXxrfdejyWYeezXYgpmmwqbsmmwcaqszwqv30$5$0$7$4$6(4/gWYeWjyagumjyeaaXjyhaY~Ycd\
gZdXdrbkmpwrfhmpwqZufjarfZmpwqtufjZdehiYbshpspwy10$5$0$7$4$6(4/aWchemvYehWzXrZismXrXismXrfhqWntdq\
kjwy10$U/XZXq_eWWgtcjWWgZejwXfZammqdlmF0$5$0$7$4$6(4/cWYqsmXqboeXxrjdejyWYeezXYgpmmwqbsmmwcaqszws\
v30$5$0$7$4$6(4/gWYeWjyagumjyeaanjyhaY~YcdgZdXdrbkmpwrZpsWdrfdmpwegdcjWkgdczbkgxuXwYpenzwszqcF0$5\
$0$7$4$6(4/aWchemvYehmzXrZismXrXismXrfhqWntdqkjxy10$X3$yO$2$dB(2$XE$2$2$xD$XC(4(2/cWYW~WYubuW_Yem\
lmWwXYpcmuqnaXzYdep70$X3$yO$2$dB(2$XE$2$2$xD$XC(4(2/bWYWdmXrfqknwZeaezYrhlWnYYgtkjU0$l1/ZWWYtWmuZ\
acWYrfpumwYu30$5$0$7$4$6(4/WXXwceyXXhWwdtXqkeuYm_vjwWXw70$5$0$7$4$6(4/WXXcaex_10$5$0$7$4$6(4/XXXw\
cmwXnZemmy10$5$0$7$4$6(4/YWXedeXwZWejmYcqkF0$5$0$7$4$6(4/ZWYqkeyZYeduXwbaWmwqhmezmz10$5$0$7$4$6(4\
/aWYqcWXrdqkkWXaqkWYZgtkF0$5$0$7$4$6(4/bWYeezXrndmmYrpdeiWqdqejYrduezU0$5$0$7$4$6(4/dWYcmjXrZiejw\
uhaqWxcghunwqndWWwcamkuXslmWzwZmqWzwqv30$5$0$7$4$6(4/YWZYmzyWbalWWrXcqWxZgt70$5$0$7$4$6(4/cWYcmjX\
ZgtkWXagtczyXbu_WYrhhumYrhp_WZrndWWwYeyezU0$5$0$7$4$6(4/dWYeejyaYsmzWrhuejwvliWowubaWjWdgpsmZrZps\
nmdipenwrlmeowrft70$5$0$7$4$6(4/bWYcmjXrZiejwuXqezuXbuknXrhheXYrhpknWrv30$5$0$7$4$6(4/gWYcmjXZgtk\
WXagtczycYgmzXdgtsmXegtczyXducXarhlWnarhpcXbrndaXxbiqkjYbkqkjwbuqc_XYedWjWqpmWjZigxepwqx30$5$0$7$\
4$6(4/cWYeWzyXeqmXwrndWmuqhyezYcgp_WYqx30$U/XaXadiXf~WsWm_lZejuYkxbiXWz~kmwqZYsWqlkpsuWz10$U/YWao\
kmzXWeazWXfheF0$U/YYXqkWzXXhWwdtXqciXd~WsWqlkhejwXXhWzZtZqczmmbWzpxqXgmF0$U/ZWYeWjyWYokWXZet70$U/\
ZYXqkWzZYelentZqcWwXb__mwqdgyjwacu70$U/aWYe~WYuheekXXeZWzmqhmmF0$5$h1$c5$q5$r5(4/aWYWlmXuZacWwZgu\
cnYsv30$5$h1$c5$q5$r5(4/YYXqkWWsfZeWwy10$5$h1$c5$q5$r5(4/eWYmsmwWcmsmwuhamWwZgZ~nYeedfjycomsowccm\
knurnlmWwXeZWzaeYp70$5$h1$c5$q5$r5(4/aWYWdmXrfaWzXrfeWzXrv30$5$h1$c5$q5$r5(4/ZWYWlmXuZWeiwacm70$5\
$h1$c5$q5$r5(4/ZWYW~WXuZWeiwYem70$U/YWYokWyWYokWX_10$U/fWYa~WYuXhWWecg~ejaujeXkccqmckcmbWWqaggtcj\
uYYWYpwvlufkZbepeiwZehWzWqXmkewdWheWekgt70$U/aWWhWWeXaqkjwmbWWaWrXmk_XamdWiXWWXumwrZpkewYWhWWeZgq\
kjwmbaWaXrx30$U/aWWYdWXqXhWWeZeqkjwXfdmWuYWWwmwagpkF0$U/bWYWtmXmbWWaYrhqczyXWmkewYeWsWWmgqsnwqx30\
$U/aWYWdmumbWWqXagtczmqbaWiXWWjejYrft70$U/bWWhWWeXghejzacWlWZqXhWWeWcqkzuqbosWZmbWWqXrhqczU0$U/ZW\
YctmmvfeuWwvbaWjWqZokXnz10$l1/YWWYtWmuZacWwWbimjU0$l1/dWYemjyaaqWjydcmmjwZimcYxubaeiwWeZvWwcoucF0\
$l1/bWYemjyWYmeXxqfeWzYZexcF0$l1/cWYW~WYuhasXydmW~WXnfdWjWqfumzYfep70$l1/WWZZaF0$l1/ZWYWdmWZehuWw\
y10$U/ZWYWtmmqdaajyXWmsmmqfaajU2$q4/$gM#0(1/$jG$aw2#1$v_1#1$yc2#1#0(2(2(2$zj5#1#0(2(2/bWYW~WYujeW\
XxubaeiwWe~WXZsv30$U/XWWYdmmqZWiF2$j1/$i8#0(1/$u6#1#0(2/XWWYdmWWv30$U/dWYeWjyacWtnXunymXwurmWkYZY\
psmuqZacjWqteXF2$j1/$i8#0(1/$u6$Zn2#1(1$~k2$s7#1#0(3(2/YWYWdmuYcdeWU2$j1/$i8#0(1/$u6#1#0(2/dWYW~W\
YujyW_aampuXygsWlnuaYp_WwYedWjWqrWXF0$U/aWYeumwrnZeWXZgpejU0$U/bWYWtmXuhmW_ZZmlmWwXYpcWwekm70$U/W\
XZo70$l1/fWYW~WYrhW~XaZgZtoYupiXpwufifjardqfjwYmqkiwXmqkpwqXWfjwhgqcowfwqcF0$X3$~V$h1$c5$q5$r5$h1\
$a3$h1$fG(2$Y6$h1$nP$eP(3$mP$h1$a3$h1$fG(2$q5$r5(4(8$c3$~V$h1$c5$q5$r5$h1$a3$h1$fG(2$Y6$h1$nP$eP(\
3$mP$h1$a3$h1$fG(2$q5$r5(4(8$ym1$h1$c5$q5$r5$h1$c5$Y6$h1$nP$eP(3$mP$h1$a3$h1$fG(2$q5$r5(4(8(2(2/Z\
WWYtmXXeZlWWqdmWF0$5$0$7$4$6(4/YWYmkeyWYeWzmov30$5$0$7$4$6(4/YWYmkeyXYglmuWeZyWV0$5$0$7$4$6(4/YWY\
aejyWYhuiXqXceF0$5$0$7$4$6(4/ZXb_cWntjdmuxpbelmXubcejWqZkuiXYlxcXV0$5$0$7$4$6(4/fWYa~WYbcdmnwqnhW\
XZpbWfjwulismarlisWbrn~WovXoqczmigZXpwqndipwfwqczapbmfjwXpmkovYYgyzwqntWnuqdacjXnfdeiwWYpkebqrisW\
ntf~eF0$5$0$7$4$6(4/XWXadWnqXceewXfx70$5$0$7$4$6(4/aWYokmwXndeewXflezmubWakXXb_kWZrjqkjwYiqcjWagd\
cjWagxezuqZgyjWcgxezYrhdczmagxWnwqjismYrfdqXwccheenthpkF0$5$0$7$4$6(4/aWYokmwXndeewXflezmubWakXnZ\
gyzWcgxezwnfhmnwnfZWnwqZgyjWcgxezYrhpcWZrfqczmcexuiXXb_kjwXfqsXYrfxuiXbgpkF0$5$0$7$4$6(4/YWchemvY\
edakWXcheeXpbucF0$5$0$7$4$6(4/ZWcheWyZaWlWWnfhuiXau30$5$0$7$4$6(4/YWWYtWmuZacmXrfluiXYu30$5$0$7$4\
$6(4/dWYa~WYrhuejyegqcnYrppeYZrrlmWwXeZWjYeoqkF0$5$0$7$4$6(4/cWYeejyaguejyZiqkeyYiqkmYrfqcjWbgZfj\
wZiqkXarv30$5$0$7$4$6(4/YWXeleXvZWemwqXgumw_10$5$0$7$4$6(4/YWXeleXwZWemwqXkmmw_10$5$0$7$4$6(4/aWW\
YtWmuZWWnwbgdcjXagq_mwz10$5$0$7$4$6(4/aWYqsmyXfqkWXrndWWwXhqcnU0$l1/aWYYteXrZm_mvYcouiXrfZlWWnfpu\
iXZhismwqbkezmqv30$l1/ZWYhizmXamkjwYXqkewqZgeWwqjZaF0$l1/ZYbYuiXrhlazWYbqkjwYZeezwYXq_iXZfpsjmy10\
$5$0$7$4$6(4/XXXmsumrnZemmy11$j1/$u6#0$0|$Za2#0#0$0^#0$~6^(3(2/ZWYWtmXuZWWjXau31$j1/$u6#0$0|$Za2#\
0#0$0^#0$~6^(3(2/aWYeWjyYcmcXyXWmsmYy11$j1/$u6#0$0|$Za2#0#0$0^#0$~6^(3(2/ZWYmsWyWaieWxy10$5$0$7$4\
$6(4/YWYYtWnuZacWwZaukeU1$j1/$u6#0$0|$Za2#0#0$0^#0$~6^(3(2/YWYukWwWu30$5$0$7$4$6(4/XWWYlmmuZYsWql\
kdezmmbWzpxWgdczmmbWzpxqXYqF0$5$0$7$4$6(4/XWWYlWnuZYsWe~kdezmmbWwtxWgdczmmbWzpxqXYqF1$j1/$u6#0$0|\
$Za2#0#0$0^#0$~6^(3(2/aWYeWjyaaiWjyXYZWzYYu30$5$0$7$4$6(4/jWYeuWwrnhuWYqhhumYckukjwrndnYwhelWnwii\
q_XashpcZZrvuezmXjtczZeitcjygym_ZwgsmcZwuhuWoagitczwbiqsZarpenzwqzWfjdegdiexrfdnYxrfZdnXqbaczWnfZ\
WzYiWnkawy10$5$0$7$4$6(4/cWYqkuWrndmmXagukjwrZguWYXjtczwulmezYcitkeYrhaqzwuZoeXZXjtczwXfqkuYrjaqz\
wqZsezmbgdiexrfxeexrfZ~muYehimwnfZWjYbiyWYxrftcnYrpuezZeitczacgdnnwXZwkjwdmukjwy10$5$0$7$4$6(4/YW\
YYdWXrZdqWXXYwkjwrZgezmYgdeexrfdqmwXbqkumshpkmmshpcF0$5$0$7$4$6(4/cWYqsuWrndmmXagukjwrbguWYWjtczw\
ulmezYcitkeYrhWqzwubakWwYXqkiwZeqmnZshpkzXagZfnwckukjwegqcoYrZcqzwqjymzwqv30$5$0$7$4$6(4/ZWYadmXY\
ileWxz10$5$0$7$4$6(4/ZWYadmWZihuWxz12$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/ZWWYtWmu\
feuWxubaeiwWetWeU0$U/YXXaejzmbazZuYWzxjWrXhuvdmbWwtxYYqkjwXXhWwdtfdqmWrz30$U/aXXaejzZaWlXXuXhewdm\
bWwtxYgZsmplWhWqltjqezwqXhewdmbWwtxXiqkzuqXhewdmbWwtxWeqkzuqZYsWqlkpkeZbgx74$1/$j1/$tJ$C#1(1(1/$i\
8#1(1/$u6$wx2#3#2(2$xx2#3#2#0#1(4(2/YWWauiWrv34$1/$j1/$tJ$C#1(1(1/$i8#1(1/$u6$wx2#3#2(2$xx2#3#2#0\
#1(4(2/bWYeezXrntuWYrndWmXrZpsmXcgp70$X3$XM$1$h1$qE(3$XE$h1$~I$1$1$u2$1$sC(2(3$sN$vI$1$1$e8(3(4(2\
/cWYeejyagaWjyccmejwdmheWwWexWYU0$X3$XM$1$h1$qE(3$XE$h1$~I$1$1$u2$1$sC(2(3$sN$vI$1$1$e8(3(4(2/bWY\
WtmXagpkXyXWmsWYbgpsXU0$X3$XM$1$h1$qE(3$XE$h1$~I$1$1$u2$1$sC(2(3$sN$vI$1$1$e8(3(4(2/bWYeejwZmtmWy\
XWmejwYimejwbu30$X3$XM$1$h1$qE(3$XE$h1$~I$1$1$u2$1$sC(2(3$sN$vI$1$1$e8(3(4(2/aWYeejwZmZeWXZgpcXU0\
$X3$XM$1$h1$qE(3$XE$h1$~I$1$1$u2$1$sC(2(3$sN$vI$1$1$e8(3(4(2/cWYeejwZeuknwuXammXrfpeXxcgp70$X3$XM\
$1$h1$qE(3$XE$h1$~I$1$1$u2$1$sC(2(3$sN$vI$1$1$e8(3(4(2/fWYeejwZeqkXYrXqcjZdgpejweeqsjyWYeumwqfuem\
wqlWvyWrfdnzYrv30$X3$XM$1$h1$qE(3$XE$h1$~I$1$1$u2$1$sC(2(3$sN$vI$1$1$e8(3(4(2/fWYeejwZeqkXYrXqcjZ\
ag~ejweeqsjyWYeumwqfqejZbgdejwdmqknwqpqejxy10$X3$XM$1$h1$qE(3$XE$h1$~I$1$1$u2$1$sC(2(3$sN$vI$1$1$\
e8(3(4(2/dWYqsmXrXmejwbcqsjyWkammwqdmezmdgpkmYrfxWnwsv30$X3$XM$1$h1$qE(3$XE$h1$~I$1$1$u2$1$sC(2(3\
$sN$vI$1$1$e8(3(4(2/eWYemzwZeqcmWrftWnwsn~mWyfmmmjyYYiejwWcqczXggxunwZeqcjadgxcF0$X3$XM$1$h1$qE(3\
$XE$h1$~I$1$1$u2$1$sC(2(3$sN$vI$1$1$e8(3(4(2/cWYqsmWrjlWnwuXmmnYshlmmwaiqczWYgxcF0$X3$XM$1$h1$qE(\
3$XE$h1$~I$1$1$u2$1$sC(2(3$sN$vI$1$1$e8(3(4(2/hWYqsWyagusXyeoqsoarjtmXxuhmXkYkgpenwuruX_Ynfm_WwYY\
pkmuqXmcpcrzqfjxcWrcF0$X3$XM$1$h1$qE(3$XE$h1$~I$1$1$u2$1$sC(2(3$sN$vI$1$1$e8(3(4(2/fWYaqmwZgpkjYr\
XqejYrjxWkWXaWfowpXiejYrftknwXiqknwslm70$X3$XM$1$h1$qE(3$XE$h1$~I$1$1$u2$1$sC(2(3$sN$vI$1$1$e8(3(\
4(2/dWYaqmwZgpkjYrXqejYrjxWkWXaaymwagpkzYrZuezYrj~WF0$X3$XM$1$h1$qE(3$XE$h1$~I$1$1$u2$1$sC(2(3$sN\
$vI$1$1$e8(3(4(2/dWYeumwqhpejWbgpejxcmZeWXXdqcnwqhtezWcgtejxdu30$X3$XM$1$h1$qE(3$XE$h1$~I$1$1$u2$\
1$sC(2(3$sN$vI$1$1$e8(3(4(2/cWYeWzwZgZWnwZgxkXyWYeummrftcnwXgqcnwsjm70$X3$XM$1$h1$qE(3$XE$h1$~I$1\
$1$u2$1$sC(2(3$sN$vI$1$1$e8(3(4(2/cWYqcWXrflejWaglejxbmZeWXZetcnwXgqcnwsjm70$X3$XM$1$h1$qE(3$XE$h\
1$~I$1$1$u2$1$sC(2(3$sN$vI$1$1$e8(3(4(2/cWYqsmwWcqsmwqXmejXrjtWkWXaqkWYrflezWbglejxcu30$X3$XM$1$h\
1$qE(3$XE$h1$~I$1$1$u2$1$sC(2(3$sN$vI$1$1$e8(3(4(2/cWYqsmwWcqsmwqXmejXrjtWkWXaq_mwXeq_mwqZqezXrjx\
WF0$X3$XM$1$h1$qE(3$XE$h1$~I$1$1$u2$1$sC(2(3$sN$vI$1$1$e8(3(4(2/bWYqsmwZmZeWXrdqkmYrdqczWbglejxau\
30$X3$XM$1$h1$qE(3$XE$h1$~I$1$1$u2$1$sC(2(3$sN$vI$1$1$e8(3(4(2/hWYeezXrhpezYckqcowrnhvoarnpXoarnh\
eWarZpcWartqkiwZeqejZrh~ejaigp70$X3$XM$1$h1$qE(3$XE$h1$~I$1$1$u2$1$sC(2(3$sN$vI$1$1$e8(3(4(2/gWYe\
ezXrhpezYckqcowrndmYyXWiejYrhqsnwnflvWYrhqkjZrlWfowggtcF0$X3$XM$1$h1$qE(3$XE$h1$~I$1$1$u2$1$sC(2(\
3$sN$vI$1$1$e8(3(4(2/jWYeezXrfqkzYrjimmwdgtc_agkifzwutqnpwufufowujWopwufienwegdfjbrfhenwegdfjbrtq\
_pwqZqejarpqsowlgdgzuqXqejarpqsowcgdczYjmqkowrrq_Yadgpfzwy10$X3$XM$1$h1$qE(3$XE$h1$~I$1$1$u2$1$sC\
(2(3$sN$vI$1$1$e8(3(4(2/eWYeuWYbgtkzwrXamnZrhtckWbceezWrfqkjZrnammwdgtcF0$X3$XM$1$h1$c8$h1$sN(2(3\
$XE$h1$~I$1$1$u2$1$sC(2(3$sN$vI$1$1$e8(3(4(2/dWYeumwrhpenwubyW_WWaqcnwbgdcjXeeqezwrjyejU0$5$h1$c5\
$q5$r5(4/YWYWdmWYu30$5$h1$c5$q5$r5(4/bWYeejyaYWlWZrXuejwbiq_WYrjqcF0$5$h1$c5$q5$r5(4/eWYeumwrhdWn\
wbgxejyeaqejyXWyejarZpsmXagqkzwfkqcowy10$5$h1$c5$q5$r5(4/fWYqsmwZgZWnwbglejydYWfowrhdenwcgpejyXYZ\
WjaYoefzwrbiejYrhqcF0$5$h1$c5$q5$r5(4/fWYdejXrdqcnwWYdejXrdqknwulmWYXrhtkmuYglejYrjqcjYZgdfzWrZas\
mwZgpezYrfZlWWqnqeoXrhtkXYrrqsmwy10$5$h1$c5$q5$r5(4/hWYqsmuqXYdnYrjq_XarZpceyYqqkeyeuqkeyZyqcpwgg\
tfzuYyqcpwjgpkWdrrqkpwbgpcmZrzqcowigdczZkmmfzwrracpwjgxfzbrfxfpwbghfjbnvqkpwkgxejwsXo70$5$h1$c5$q\
5$r5(4/ZWYeejyWYlmmwXYpceU0$5$h1$c5$q5$r5(4/dWYeejyaguejycmiejyYoqcowXgqkiwWmqknwnfleowegtmnwnfZa\
F2$j1/$i8#0(1/$u6#1#0(2/cWYWtmXagZdnYrjyejyYYmcWwZkWfjU0$U/YWWYtmmubiWkXnZmcWwWZo70$l1/aWYdmmwndu\
szXWYeejxsrdaiXe~ycmwXXhWwdtfZaeV0$l1/aWYeumwsjdeiXZgdcWxsrdaiXe~ycmwXXhWwdtfZaeV0$l1/ZWYe~Wmvdmm\
WwvZYsWqlkhezmmbWzpxXgpkeuYm_vjWrfdaiXe~ycjmWz30$U/bWYa~WYrhmezzWcuenwqbmenwqndaiXe~ysmwXXhWwdtZq\
czmmbWzpxWgpkeuYm_vjwWXw70$g2$3$q3$p3(3/aWYusmXqhZeWwYcukjwYXeezWZgxkjU2$j1/$xG#0(1/$YF#1$tC#1$tG\
#1$zG#1#0(2(2(2$yG#1#0(2(3/XWWm70$U/YWYilWWXfdmmmqz30$U/aWYmsmXqnZmWwXfduWYqx30$l1/dWYqsmXrfZWnwY\
gqcjZrjZeWZagxkjXZiqejxrfp70$U/YWYokWzYYaazzXYYsWqlkdezmmbWzpxWgpkeuYm_vjwWXw70$U/XWWgdiXf~WsWqlk\
ZejuYYzZiXe~ykmwqZYsWqlkpkuW_10$U/XWYgduWwZYsWqlkdejuYo_XiXe~ycmwqZYsWqlkpkeX_10$U/XWYcdmmqZaiF0$\
5$0$7$4$6(4/cWYqsmwZeaqzYrfddmWYglezYXjxejxaw30$5$0$7$4$6(4/YWYaaWxrZYmzWXXukjWnfxczwWu30$5$0$7$4\
$6(4/ZWYismwnbqkiWXchejXrv30$5$0$7$4$6(4/aWYismwYYYmzwrXaieWshhWmWpbqkywqhx_mwWYismwYYYmzwrXaieWs\
hhWmWpbqkywqhx_mwy10$5$0$7$4$6(4/ZWYismwYYYmzwrXauiXrbaaWxrhp70$5$0$7$4$6(4/XXZYmzwXZYmzwy10$5$0$\
7$4$6(4/ZWYeuiXrZtcmWYchezwnv30$5$0$7$4$6(4/YWchuiXXmZemvaam70$5$0$7$4$6(4/ZWcheWyZcheWyXWmejYrfZ\
mmwqfismvYcm70$g2$3$q3$p3(3/bWYeejyYcqcnYrndWWwYguejU0$5$0$7$4$6(4/ZWWYdWXrdqkyWYgd_mwWZ_cF0$5$0$\
7$4$6(4/bWYeejnXdqkzwYfqsjwaeZeWXrbkezwaipcewsXs70$5$0$7$4$6(4/ZWYqcuWrnZumWYgp_WU0$5$0$7$4$6(4/c\
WYeejwZopuWwbq~ummqnheWwWgqczXegqczZz11$YP/$X3$i4#0(1$c3$i4#0(1$tH#0(1(2(2/XWWYdmWWv30$5$0$7$4$6(\
4/eWYemjyaguejybmanjyagukYbsnlmWwXYpcWwamafjU0$5$0$7$4$6(4/WXb_cenoz30$5$0$7$4$6(4/XWaYdmmXghaF0$\
5$0$7$4$6(4/WYZwkeU2$1/$tJ$C#0(1(1/$g2$~q2$z2#1#0(2$_2#1#0(2(2$Z3$z2#1#0(2$_2#1#0(2(2$pX1#1#0(2(3\
/XYXaazuqZYmjU0$5$0$7$4$6(4/iWYac_XamxumZqndnYYqndXeyiWYtpdYlZlqbdeZlafuvaY_giWnc_mYlhfzaqZgyjarf\
~WzmYlxejwbepWzmYllejwXb_smwqZmcWwsum70$5$0$7$4$6(4/aWYmsmyZYmWzyXWm_mYz10$5$0$7$4$6(4/bWYa~WYYlZ\
dXZvlieknZghqmwnfhimwqbYejwdasezU2$~2/$~3#0(1/$X3#1$c3#1#0(2(2/aWYWtmXuheWkXXeZWjZbu30$5$0$7$4$6(\
4/dWYWtmXqfqmnwqppWouubaWjWnfleYxckWfjwz10$5$0$7$4$6(4/YWYasjnWhdiuwXXqkzmXhdimwrfxcjmy1B$~2/$px2\
#0(1/$Yv2#1#0(2/$_9/$~2/$~3#0(1/$bB#1#0(2/$lh1#3(1/$tz1#4#3#2#1(4/$te5#5#8#7#4#3#2#6#0#1(9/$me3#9\
#8#7(3/$~h3$wf5#A#9#8#0$ra1#7#A#9#6#5#4#8#2#3#1(A(5$h~3#A#A$yf1#B#A#9#1(4$ra1#9#C#B#8#7#6#A#4#5#3\
#1(B|^#A$zf3$yf1#B#A#9#1(4$yf1#B#A#9#1(4$ra1#9#C#B#8#7#6#A#4#5#3#1(B^$yf1#B#A#9#1(4$Ye3#9#C#B#8#7\
#6#A#4#5#3#1(B^(3^(3(2/dWYeumwqntmnXdgpc_WdgZmmwqjeezZZgpWYXrlqejwrfp70$5$0$7$4$6(4/XWXadWmXYpcuU\
0$5$0$7$4$6(4/ZXXmsuxXaqkzWXXmsuxYgtcF0$5$0$7$4$6(4/ZWYYtmWuZoWkXXeZWjYbu30$5$0$7$4$6(4/bWYqsmyaY\
WtnXubaWnwqXuejwckqknU0$5$0$7$4$6(4/aWYqcWXrppeWXrpdWWwbamezU0$5$0$7$4$6(4/bWXatmXsfatnXaiZtmWrbW\
ejwZkq_WZrx30$5$0$7$4$6(4/eWYeejyaaqejyZeqkeYrnlmXaqptWowfepqowhgddnuZeheiwXeZWzZatqcpwz10$g2$3$q\
3$p3(3/bWYusmXrfhWnwsXYdmXaglenwXausjU0$5$0$7$4$6(4/cWYeezyagaWzyccmezyeeqenushd~WXqZmcWwXpq_Xwaj\
qknwz10$5$0$7$4$6(4/YWYaeixuXamWXnjp70$5$0$7$4$6(4/aWYaeixnnlWnybeu_myYecejwaXqczXaeaszU0$5$0$7$4\
$6(4/YWWaszWvXaemusbq70$5$0$7$4$6(4/YWXedWXXiheF0$5$0$7$4$6(4/YWXedWXYYmkF0$5$0$7$4$6(4/bWWaWzyZe\
adeYwdmmzZvdeezWWgpcXasjqknZrx30$5$0$7$4$6(4/eWYeuWwrntmWZrplunwnnalYbsda~YavfiWjXqZmcWwcagfjaqZt\
snZrx30$5$0$7$4$6(4/bWYalmXaiZ~WZubaeiwWetmXxdw30$5$0$7$4$6(4/cWYeuWxagpkkXZeuknwqbuWzyXWmsmZsdq7\
0$5$0$7$4$6(4/bWXetmXvXkmkZdcmk_XYgdWmwqlWnzYrfuezU0$5$0$7$4$6(4/eWYeuWxrntmWZrplunwnna~Wbfid~Yav\
fa_WwYedWjWqjyejZYrqcYwrx30$5$0$7$4$6(4/bWYatmXaiZtWZubaWjWnf~eXZsx30$5$0$7$4$6(4/YWXusuWrZYejxqb\
YeWxWjtcjmy10$5$0$7$4$6(4/YWYYtmWuZWWzmZgdaF0$5$0$7$4$6(4/fYXqkuWrjdqmwnbkejxqZgezuXZqkixnboejxqb\
sWXwcitcjndYo_WwceZfewWetWjxdmuszWnjtcjmy10$5$0$7$4$6(4/ZWYqsumYelsmwrdYemwrfYemwYgtcjWXghqmvYgdq\
zwqv30$5$0$7$4$6(4/XdXqcyWqWqkjWpbWsWcYgp70$5$0$7$4$6(4/ZWWctmXvZWWzXYepeF0$5$0$7$4$6(4/ZWYW~WXuZ\
WeiwYem70$5$0$7$4$6(4/bWYde_XaYZlXZXfZ~mYXfh~WXqZacjWqnqeF0$5$0$7$4$6(4/ZWYaajXsnZeWXZidajU0$5$0$\
7$4$6(4/ZWYYdmuYYo_WxYYm_Wxy10$5$0$7$4$6(4/bWYmsWyZeukXyXWmsmXqhusXU0$l1/YWYadWnqZeeewz10$5$0$7$4\
$6(4/YWXaejzXb_cmwWZeejntz30$5$0$7$4$6(4/cWaskmwWassmwZgZlnWYhtsnwXassmwuZWWjZYaskzZrbmejnbgtcF0$\
5$0$7$4$6(4/cWYqsmwZmpeXydiWtmWqXaczXagtejay10$5$0$7$4$6(4/cWYqsmXsfqezwrZWmmXshpenwrhp70$5$0$7$4\
$6(4/bWYe~WYujmekZZolmWwXeZWjaby30$5$0$7$4$6(4/bWYW~WYuheekYdmlmWwXeZWjZew30$5$0$7$4$6(4/YWYateWr\
bcejmYbqczU0$5$0$7$4$6(4/YWYateWrbcejnYgZazU6$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$mX1#3#2#1#0$m1$0%0$\
i2$0$WI(2(3(5/$~H#4#3#2#1$m1$0%0$i2$0$WI(2(3#0(6/$X3$~H#5#4#3#2$m1$0%0$i2$0$WI(2(3#1(6$c2#6#5(2^#\
0(1$_7#5#4(2(2/aWchemwYelWkWZeauiXYgxcF0$5$0$7$4$6(4/bWYeejyYcqsWYbitc_WWehumYcitcF0$5$0$7$4$6(4/\
aWYe~WYZauczyXWmsmY_10$5$0$7$4$6(4/bWYmceXZgdcjyWgqknWYetknXagdkjU0$5$0$7$4$6(4/ZWYeeywrXammwrZp7\
0$5$0$7$4$6(4/XWYYejU0$5$0$7$4$6(4/dWYalmXudqmXwunafjZunaquxvfieiwYedeiwWe~eentjhvowz10$5$0$7$4$6\
(4/gWYW~WYrhWtnXvdWXkbhcoyjxrrmfpZrhtk_bjyWfzwrlWfjybYpWzXqbmkWwWepfpnalxkzbz10$U/aWYWtmXqfWlWWqZ\
osWYqhq70$5$0$7$4$6(4/bWcoyjxXWaquxshdduXvdeeentjt_mYcgtkkXXgZemwqhiueotjtkXYckqkzwz10$5$0$7$4$6(\
4/bWYeezXrnZenwndmmmYrhtkmYrv30$5$0$7$4$6(4/aWYgyzWrhhmWwZghyjwYcqcmWrb_cjxWx30$5$0$7$4$6(4/YWXat\
mmvZWejXZgheF0$U/bWYmsWXqnlWXXqppeXwcmheWwWedazXdw30$U/bWYa~WYqbWdXYqbuWzyYYacjWqZokXZdet70$5$0$7\
$4$6(4/YXXqkeWrZhimwXftcjnnZYezwXgp70$l1/ZWYWdmWZilmWxqXo70$X3$em6$2$2$dB(3$XE$2$2$xD$XC(4(2/cWYe\
ezXagtezwrZiWWXagtknwrhp70$l1/cWYqcWXYdqczwuhuWzWZghiWYrhpc_WnXmsnZqbiejU0$l1/cWacmmwrdmckYbm~Wey\
dWYlnZrhWijyacmsWwXeZeiwbqmsXarbwunwrfp70$l1/dWYW~WnagqkzWqn~eXyaWY~XbrlaijyacmsWwXeZeiwdqmcobrbY\
fowrfp70$l1/aWYWlmXuhmWkXXYpcWwcem70$l1/YWWYtWmuZWeiwYcm70$U/aaXqkWwabqskYadqk_WWedajoYglWzYqnoej\
V0$U/YWWYdWoYgpkewXegezU0$U/YWecejyWYokWoYgt70$U/ZWYa~mWahddvWrXmkewaekezU0$U/bWYalmXudqmnwulma_X\
YYpkWwWkqczmqjyWvwz10$U/YaXqkewXodavxWglavxYgpkfotfdmmU2$~2/$~3#0(1/$X3#1$c3#1#0(2(2/WXZo70$5$0$7\
$4$6(4/dWYmsmXqjlWnYqjpsWWcihWjntjtWzWsfpWWWcihWjntjxcjmy14$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5\
#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/ZWYW~mWvZWWjYZw30$5$0$7$4$6(4/dWYW~WYbgZ\
~nmujiWowudefjarbefjwXqqcowagpcWbrnqcjbcghfXarhp70$5$0$7$4$6(4/fWYeejyaguejyeaqWzyagq_Xarfhfnwhmq\
cjyZamkWwWehvYZrvafjwz10$5$0$7$4$6(4/cWYW~WYuZuejWdgpcnZrbuejwbkq_WZrfp72$j1/$i8#0(1/$u6#1#0(2/XW\
WikWU0$U/ZWYetmXXedleuYm_vzWrZYsWqlkZejwmbyyZuYm_vjYrfdaiXe~ycjmXfpeF0$U/ZWYilmXXmdWWwXfpumU3$j1/\
$i8#0(1/#1/$u6$s9#2$XK#2$A#2$W2#2#1(2(2(2$bA#2$W2#2#1(2(2$~j2#2$e3#2$p7#2#1(2(2$Y8#2$I#2(1$kN#2(1\
#0(4(3(4$_X2#2#1$~j2#2$e3#2$p7#2#1(2(2$Y8#2$I#2(1$kN#2(1#0(4(3(3(2/bWYW~WYbgZ~WYubaWjWqduunwy10$U\
/YWYokmWXfZWjV0$5$0$7$4$6(4/YWYcejxWYucF0$5$0$7$4$6(4/XXXedmmqXceF0$5$0$7$4$6(4/aWYW~WYufeWkXXYpc\
Wwcem70$5$0$7$4$6(4/XXXedWmXYwsF0$5$0$7$4$6(4/bWYeezyYcqcnYrdqk_WWeheXYrjqkF0$5$0$7$4$6(4/cWYeezy\
WfatnZunmW_XYgdunwcgdcjWdgxezuqfyejZeg~ezU0$5$0$7$4$6(4/bWWYtWXrdiejnagpknYrfZlXXubgezWqbYejwaeqk\
nYrlyejwy10$5$0$7$4$6(4/aWYeWzyacWlWWnfhumYqx30$5$h1$c5$q5$r5(4/XXXedmmqXcmF0$U/XWWikWU0$5$h1$c5$\
q5$r5(4/WXXciF0$5$h1$c5$q5$r5(4/YWYYtmWuZWWzXXv30$l1/XWXadmmqZacuU0$l1/XXZZeizWYocuWnx30$l1/ZWYa~\
mWvZWWzmqfieF0$5$0$7$4$6(4/aWWqkmWrfhqWXrdiejwrnZemvYaisWwYdisWYpbmkjU4$j1/$X9#0(1/$XA#1(1/$yA#2$\
e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/XXXadmmqXcmF4$j1/$X9#0(1/$XA\
#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/ZWYa~mWvZWWjYZw34\
$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/gW\
YeejyaguejyeaqWzygsqcZntnZvowisqskZdgpvnwvxWfzckgd~YcrtufzydimkXwYfqczXqbmkWwWexfaV4$j1/$X9#0(1/$\
XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/ZWYeduXwZWejXag\
lWnw_14$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1\
#0(4/ZWYeduXvZWejXaglWnwz14$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0\
(2(2(2(2(3/$aB#3#2#1#0(4/ZWXetmXwZWejXZghWnwz14$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d\
5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/ZWYeduXvZWejYYgpumwz14$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2\
$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/aWYe~WYubqWkXXeZeiwbeu70$5$0$7$4\
$6(4/ZWYeezyWYaymwYgt70$5$0$7$4$6(4/bWYusmyWfeleZshqkeyWdadXaagxcnYsppumwYYqkiwZWqczYdmqkF0$g2$3$\
q3$p3(3/XWWqkuuuXauiXXZp70$5$0$7$4$6(4/cWYeejyaYW~WYrZcsnuqfqckadYoknwnnlmWwXeZeiwdom70$5$0$7$4$6\
(4/bWYackXZemc_YXnhunwXkqkiwWkqkiwZkqkuubYp_nwy10$5$0$7$4$6(4/bWYeejyaYW~WYrjaajYrnheyWnfZeiwcY~e\
ewbgdcF0$5$0$7$4$6(4/cWYeezXagxckZZaqkXYrjZlmuWe~mWU0$5$0$7$4$6(4/cWYeezXagpckZbeq_WXrfZlmuWe~mWU\
0$g2$3$q3$p3(3/YWchemvYedakWYchemvYedaF0$5$0$7$4$6(4/dWYeejyaYWtnXag~WowsnpenweoqsjYbgZqjyZamkmuq\
XaczZeu30$5$0$7$4$6(4/dWYeejyaYWtnXag~WowqnpenweoqcjYbgZajyZamkmuqXaczZeu30$5$0$7$4$6(4/bWYqsmXrp\
deXyXWiezuqduejYbgt70$g2$3$q3$p3(3/cWYeezXagxckZYcqcnYrfZlmuWe~mWxYjqknwy10$g2$3$q3$p3(3/XWWmsuxW\
u30$g2$3$q3$p3(3/YWYqcumtnZeWXrXo70$g2$3$q3$p3(3/YWWYdWXrZeejmXlp70$U/ZWYWlmXwZacWwXflWXV0$U/aWYW\
lmXudqWkXXYpcWwbim72$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/ZWYeejyYcqcuXrndWWwYWo72$\
j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/ZWYac_XXYZlmuWepuWU0$l1/ZWYedmmqdaWzXYex70$l1/\
XWWWajU0$l1/ZWYeWjyWYhemXsv30$l1/aWYqsmXrfdakWnZgemwacqcjU0$l1/YWYqkWWrv30$l1/YWYukWwWZmkkWXfdmmU\
0$l1/ZWYasmwuXammXnhp70$l1/ZWYeejyWYeeyXnhp70$l1/XWWYdmWWZp70$l1/ZWYeejyYcqsmuuZWWjXZYp70$l1/ZWYa\
ckXXndWnwWeqkiwaaqcnuy12$YA/$ky1#0(1/$aS#1$mu1#1#0(2(2/ZWYqsWyWYeezXy12$YA/$ky1#0(1/$aS#1$mu1#1#0\
(2(2/bWYWtmXagZdXZubakmuqXuezuqjyezXy12$WF/$fr1#0(1/$ak1#1#0(2/ZWYqcWXrnZeWXrZiejU0$5$0$7$4$6(4/X\
WYZakWnZWaF2$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/aWWYtmXuheWkZbmleiXnfdeiwWeZiXU2$\
j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/ZWYWlmXuZacWwZem70$U/dWYW~WYujeWkacmhnXycqWlXY\
nflWjXqZacjWqrmXF0$U/ZWYe~WXuZWeiwXfhWXV2$j1/$i8#0(1/$u6#1#0(2/aWYeejyWeqkiYYglejYXgp72$kG/$yH#0(\
1/$eI#1#0(2/YWYYtmWuZWWzXXv32$kG/$yH#0(1/$eI#1#0(2/cWYeejyagW~nYYeZdnYrfWijyZamkWwWedXYU2$kG/$yH#\
0(1/$eI#1#0(2/YWWYdWXrbaejXWhp72$tm1/$zt1#0(1/$_a2#1#0(2/ZWYWlmXuZacWwZem70$5$0$7$4$6(4/cWYa~WYrh\
WtnZufWf_XYYpkmuqXmcXZdgt70$5$0$7$4$6(4/aWYqsmwWYqcuwufiejYWhZlmuWetWnwYcqcnwz10$5$0$7$4$6(4/aWYe\
ezyWfalWWrbqezXagtezU0$U/XWWYdmmqZWyV0$U/bWYW~mWaeZ~mYqjWtmWqXmknZy10$U/aWacejwYmpmeXrZmc_WWetWXU\
0$U/ZWYetmXufeu_WXXhWwdtbqkeuYm_vzWrfdaiXe~ycmwqZYsWqlkpcem_10$U/cWYaejyZeWlXZpZeejyYmq_nwXmqcjWe\
gpcoYrnyWnwagtcF0$U/XYXqkewWWmkewy10$U/aWYqsWyWeqcnwXamezwaglWnwagp70$U/aWYqsWyXaqcXwZmdeiWqhWaF0\
$U/aWYqsWwZmlWeyXWacjXZgtWF0$U/XWascWWqv30$U/YWXetmWYhZdiXf~WsWqlkdejuYo_XiXm_zcmwnfZsmplWhWqltdq\
czmmbWzpxqZkmF0$U/XWaokeyXXhWwdtXqkeuYm_vzWrfdaiXe~ycjmWz30$U/aWWcdeXwfWikYccmk_mmbWzpxZgdaiXe~ys\
mwqZmkeuYm_vjWrfZsmplWhWwdtlqczmmbWzpxqjymF0$5$0$7$4$6(4/aWYqcWmrnlWnwWfqc_WnXacjmYcqcnYrfp70$U/e\
WYW~WYujyWkZdmdXXycsWlZaujqWjYqdmsWwXeZWjdju32$j1/$X9#0(1/$u6$pP#1$3$f3#1$e3#1$n6#1$h5#1#0(2(2(2(\
2$W6$3$o7(2(4$3|$Za2$pP#1$3$f3#1$e3#1$n6#1$h5#1#0(2(2(2(2$W6$3$o7(2(4$pP#1$3$f3#1$e3#1$n6#1$h5#1#\
0(2(2(2(2$W6$3$o7(2(4$3^$pP#1$3$f3#1$e3#1$n6#1$h5#1#0(2(2(2(2$W6$3$o7(2(4$qi2^(3(2/cWYW~WXuhmW_Zc\
mdXYyaYlWjXqZmcWwggm70$5$0$7$4$6(4/XWYgzzyWogzjwWZcmjV0$5$0$7$4$6(4/YYXqkuWshhakWYZqsexYZqsmwy10$\
5$0$7$4$6(4/YXXmkmwXnhamwYbqkuWqhhaF0$5$0$7$4$6(4/XXXmceyWZeleuYm_vzWrZYsWqlkZejwXXhWwdtfZaeV0$5$\
0$7$4$6(4/YYXqkuWqhhakWnbgimwsbcejXrv30$5$0$7$4$6(4/fWYeejyaguejyXdqcnwXjq_nwsbcanwXlqszwsbYfzarf\
qsebrpq_nwqnhemuqXmkuXrZwejxYZsezmegxkjxYpqsowbghyowggZfjwy10$5$0$7$4$6(4/dYbYejxYXqkmwubkejnsbke\
jXrndinwYbqc_mdghinwudafjXggpkmarZpcWbrfdaowggdynwfgxsumggdiowshxseZrhqsowYfqknwfgpcF0$5$0$7$4$6(\
4/bWbYezWrbqskmYfqsmwbghlWWqXgqmwZgpejnbglejZrft70$5$0$7$4$6(4/bYXqkmwYglimwYgdteYrbqknwZbq_mwvZW\
WjnYglejYrbsezXrjqcjpZgpezU0$5$0$7$4$6(4/ZWXedenYglejzXWqcenZgpejXrz30$5$0$7$4$6(4/YWXedeXwbcWmwr\
XgymwYgx70$5$0$7$4$6(4/ZWXeteXrdq_uXrpdWmwYdqcnwYglanwYgt70$5$0$7$4$6(4/YWXeteXrdclWWrbkejXrdgezU\
0$5$0$7$4$6(4/YXXukmwXndeertpZyWzmZmgwxYgZkWgfldWmwrf~iwxqboeznz10$5$0$7$4$6(4/YWXelWXwZWWjmZy30$\
5$0$7$4$6(4/XWXe~eWrXkimwz10$5$0$7$4$6(4/YWXeluWqbqkeyWdetWnYYqkjwYXiuiXrhpseYrdq_uXrx30$5$0$7$4$\
6(4/kWYeejyaasejZrbyejaqhZ~WbhetcpcqnpenwasmXzwYlqcowaoqsYwrjpupwYlqcqwaoqsYwrfpk_XYedWjWqfuvZwdi\
tWqwYnqkqwbqq_YwrfpkF0$5$0$7$4$6(4/kWYeqmwZeukzYrjxuXwqhZeWZqhhqmwegZenwrjZunwYbqcnwWgqkjwqnhvXaq\
pZqWzjoeXjwaasejZditcowspeXjwvfafjYlgZYjykaznjybeiejwZaqcjnXmqspwrZpsuWeghfzwqXuezuqjigjZdumkjneg\
xfjZnghYzwsjqfjneghfjZnghYzwqft70$5$0$7$4$6(4/eWYeqmwZeukzYrjxuXwqhZeWZqhhqmwZgZenwrjZunwYbqcnwWg\
qkjwqv31$YP/$X3$i4#0(1$c3$i4#0(1$tH#0(1(2(2/YWYqkuWrnZeWXrbm71$YP/$X3$i4#0(1$c3$i4#0(1$tH#0(1(2(2\
/YWYYdWXrZeezmYgp71$YP/$X3$i4#0(1$c3$i4#0(1$tH#0(1(2(2/YWYYtmmuZWeiwYcm71$YP/$X3$i4#0(1$c3$i4#0(1\
$tH#0(1(2(2/YWWYtWmuZWeiwYcm70$5$0$7$4$6(4/bWYeuWxagpkkXZeuknwqbWajyXWmsmXz10$5$0$7$4$6(4/aWYWdmX\
rfamWxZgpcXmqv30$5$0$7$4$6(4/dWYW~mWufqmXwunuuXwupeXkYZeheiwXeZeiwhim70$5$0$7$4$6(4/XXXqkuwWu30$5\
$0$7$4$6(4/cWYemzyYeqmjydeatmWqXm_WZdmmszU0$5$0$7$4$6(4/eWYusWwZoleXZsnhuXasnpmoyZaaczWnfZWjagsms\
zZz10$5$0$7$4$6(4/aWYeWjxZoZeWXZexcnU0$5$0$7$4$6(4/aWYeuWwsrZeWXZemsjV0$5$0$7$4$6(4/bWYeuWwsphuWY\
qjte_WWehmnU0$5$0$7$4$6(4/bWYeWjxZoteWXZexs_WWexeXV0$5$0$7$4$6(4/bWXelWXZemszYZemsjxvZWWjZagmszXa\
gmszU0$5$0$7$4$6(4/dWYalmuZeqmXwslqmXwsjxk_WWetmnZqjZnnZqjxcXxZw30$5$0$7$4$6(4/XWXedWmXYssF0$5$0$\
7$4$6(4/ZWWYtmXrbWijyXYZWzXaghWF0$5$0$7$4$6(4/aWYeejyYeqkeyXgqcWYrftmmwau30$U/YWYmsewWaYezWqZokF1\
$_9/$g2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2\
$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f\
1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4\
$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z\
2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$gF\
$f1$B$1$1$C#0(1^#0(3$L#0(1(2$iF$B$1$1$C#0(1^#0(3$L#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B\
$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#\
0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$L#0(1(2(3/aWYW~W\
XuhmmWxubakWwWexWeU0$5$0$7$4$6(4/aWYWtmXuheWkXXeZWjZbu30$5$0$7$4$6(4/ZWYqkuWrnZeyXpXeezWYgt70$U/Y\
WYicWyWYaizmy10$5$0$7$4$6(4/bWYeezXrnhuWYrhte_WWehmnU0$5$0$7$4$6(4/aWYqsmXrpZmmWrdmezU0$5$0$7$4$6\
(4/YWYWduWvZWWjmZw30$5$0$7$4$6(4/bWYemjyaYWlWWqhimXxaiusjU0$5$0$7$4$6(4/aWYatmXvhmWkXXeZeiwZiq76$\
~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$s3#4(1/$X3$kM#5#4#3#2#1#0(6$m\
H#5#4#3#2#1#0(6(2/cWYW~WYujyWkaceuc_XYYpkWwWeZnXYsv30$5$0$7$4$6(4/XWXakjmy16$~2/$~3#0(1/$bB#1#0(2\
/$fL#2#1(2/$mX1#3#2#1#0$m1$0%0$i2$0$WI(2(3(5/$me3$~H#4#3#2#1$m1$0%0$i2$0$WI(2(3#0(6$xc1#4#3#2#1$m\
1$0%0$i2$0$WI(2(3#0(6$js1#4#3#2#1$m1$0%0$i2$0$WI(2(3#0(6(3/$~h3$~H#5#4#3#2$m1$0%0$i2$0$WI(2(3#1(6\
$yf1$~H#6#5#4#3$m1$0%0$i2$0$WI(2(3#2(6$xc1#6#5#4#3$m1$0%0$i2$0$WI(2(3#2(6$js1#6#5#4#3$m1$0%0$i2$0\
$WI(2(3#2(6#1(4$~H#7#6#5#4$m1$0%0$i2$0$WI(2(3#3(6$c2#8#7(2^#1(1||$h~3$~H#5#4#3#2$m1$0%0$i2$0$WI(2\
(3#1(6$~H#5#4#3#2$m1$0%0$i2$0$WI(2(3#1(6$yf1$~H#6#5#4#3$m1$0%0$i2$0$WI(2(3#2(6$xc1#6#5#4#3$m1$0%0\
$i2$0$WI(2(3#2(6$js1#6#5#4#3$m1$0%0$i2$0$WI(2(3#2(6#1(4$~H#7#6#5#4$m1$0%0$i2$0$WI(2(3#3(6$c2#8#7(\
2^#1(1|^$~H#5#4#3#2$m1$0%0$i2$0$WI(2(3#1(6$zf3$yf1$~H#6#5#4#3$m1$0%0$i2$0$WI(2(3#2(6$xc1#6#5#4#3$\
m1$0%0$i2$0$WI(2(3#2(6$js1#6#5#4#3$m1$0%0$i2$0$WI(2(3#2(6#1(4$yf1$~H#6#5#4#3$m1$0%0$i2$0$WI(2(3#2\
(6$xc1#6#5#4#3$m1$0%0$i2$0$WI(2(3#2(6$js1#6#5#4#3$m1$0%0$i2$0$WI(2(3#2(6#1(4$~H#7#6#5#4$m1$0%0$i2\
$0$WI(2(3#3(6$c2#8#7(2^#1(1^$yf1$~H#6#5#4#3$m1$0%0$i2$0$WI(2(3#2(6$xc1#6#5#4#3$m1$0%0$i2$0$WI(2(3\
#2(6$js1#6#5#4#3$m1$0%0$i2$0$WI(2(3#2(6#1(4$~H#7#6#5#4$m1$0%0$i2$0$WI(2(3#3(6$_7#8#7(2^#1(1^(3^(3\
(2/XWWm73$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/ZWYWlmXuZacWwZem73$~2/$~3#0(1/$bB#1#0(2/$g2#2\
#1$nD#2#1#0(3(3/bWYqsWyZeWtWZubaWjWagdczZagxWF3$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/dWYqsWy\
aYqejydmiejyfkqkeyZYheownfdWnwegdcjWagtezuqjyeowy10$5$0$7$4$6(4/ZWWceywYgpcWU2$~2/$qT#0(1/$X3#1#0\
(2/ZWYWdmXrdaezXYgp70$5$0$7$4$6(4/ZWYeezyWZa~WYrdaijyYYmcWwWfq70$5$0$7$4$6(4/ZWWYtmWufiWkXXeZWzYW\
x30$5$0$7$4$6(4/aWYeWjyaaiWzyXYZWzYYw30$5$0$7$4$6(4/aWYW~WYufeekXXYpcWwceq70$U/cWYeejyaYWtnZrdmej\
yYYmcmuqjyWowy10$U/aWYW~WYuZqejWYgpcXXrhiejU0$5$0$7$4$6(4/aWYeejyYeqkeyXgqcWYrfhenwau30$5$0$7$4$6\
(4/bWYqsWyXeqkeyXiqknwWiq_mwnfxumwaiqezwy10$5$0$7$4$6(4/ZWYedmXXelmWw_10$5$0$7$4$6(4/YWYqkezWWciW\
Xrjx70$5$0$7$4$6(4/ZWYqkeyZYeduXwbaWmwqhmezm_10$5$0$7$4$6(4/aWYaduXvheekXXeZWjZbipeF0$5$0$7$4$6(4\
/ZWXatmXvZWWzXYipeF0$5$0$7$4$6(4/YWWYtmWuZacmuqXkWF0$5$0$7$4$6(4/YWYWdmWYiZaF0$5$0$7$4$6(4/ZWYqke\
XrnZeWXrdm70$5$0$7$4$6(4/cWYcmjyZYmWjyccyejyamqcnmrn~WYyacmsWwXeZWzZXv30$5$0$7$4$6(4/dWYeejyYZqcX\
yYdmezwZieynwsbYfjxrnhqmwXYpcWwceymearjhiowshp70$5$0$7$4$6(4/jYXammXrhpmzYZgxmjwrhZuXncgxseYrjtc_\
aceq_XxutmnXxuzmvYwuXvunwrzWtneuheaXZrhpsuXcgtcjnYiqkjwYZuezwnfhaWZrpqcowrZpseZngtsncYvqsjnggxkjU\
0$5$0$7$4$6(4/fYXammXZfqczYrhtsXxdcianwqhqkjasftkjWYdianwqhtejXXg~WzwYnqsjncgxkjU0$5$0$7$4$6(4/ZW\
YYdmuYcqkewYcqkWwy10$5$0$7$4$6(4/bWYqsWyacqWjyXWacjXZgxWzYy10$5$0$7$4$6(4/eWacezmqhZmmXqhdlnWvleq\
mwbgZlYnZgtejyhaoezYrnmcknaghymwqbaczWnfhamwqbofzbget70$5$0$7$4$6(4/gWYeejwXducnYYgpkzXckeejwrfdd\
umaidtnZagpsoyWjatobcgpkpyaceejwXWqczYckqczmeitfjakgpkF0$5$0$7$4$6(4/aWWYtmXrbWijyXduknwXducuwuba\
eiwWYp_mmaixejYbgpkF0$5$0$7$4$6(4/YWXelWXvZWWjmZy30$5$0$7$4$6(4/eWYeejyaguejyXnqkuarpdqowXdqc_mgg\
dynwufieiwYedWjWnfdnowckqkF2$~2/$~3#0(1/$X3#1$c3#1#0(2(2/aWYWtmXufqWkXnZacjWnfxuWU0$5$0$7$4$6(4/a\
WYeejyaYW~WYrXgtmWqXmsXm_10$5$0$7$4$6(4/YWXetWmwZWezXYgZqF0$5$0$7$4$6(4/YWYmcuzWWamWwWz30$5$0$7$4\
$6(4/cWYqsmXXgpenwXgxkzyWYeezXaguejxrbqkF0$5$0$7$4$6(4/dWYqsmXaitkkYcaqc_XegdakXXgqcjWbg~ejwZeqkX\
aag~eowagxkzU0$5$0$7$4$6(4/ZWYW~WXuZWeiwYeq70$5$0$7$4$6(4/cWYqsWyacWtnYuniW_XnbmkWwWgqkiweoqejU0$\
5$0$7$4$6(4/cWYqsWyXaqkWYrpxunyega~muYedWjWqnmunwz10$5$0$7$4$6(4/ZWYaduXwZWejYYgpumwz10$5$0$7$4$6\
(4/aWYeejyYcqcnXrpdWWwYgmezU0$5$0$7$4$6(4/aWYaduXvheWkXXgZenwqjqejYbgt70$5$0$7$4$6(4/cXXatmmufeen\
wulie_aegmc_YegtmuwuhmWzXnfhWzWqXaczbew30$5$0$7$4$6(4/YWXetmmwZWezXYgheF0$U/cWYW~WYuduW_Zeq~eYyac\
acjXqZmcmuqZoknZ_13$j1/$X9#0(1/$pl2#1#0(2/$YF#2#1$uu2#2#1#0(3(3/YWYuceyWYeWF0$5$0$7$4$6(4/bWYW~WY\
ujeWXxubaeiwWe~WXZsv30$5$0$7$4$6(4/ZWYaduXvZWWjXaileF0$5$0$7$4$6(4/gWYW~WYujyWYxuryuYxuxiX_cbkuc_\
Ynfm_WwYedWjWnf~vYcslanjxy10$l1/aWYWtmXubqWkXXeZeiwcgm70$5$0$7$4$6(4/ZWYW~mmYgdlmuWepmmU0$5$0$7$4\
$6(4/aWYeejyXYcdnYubakWwWeqkiwaiqkuU0$5$0$7$4$6(4/ZWYYtmWuZoekXXeZWjYbw30$5$0$7$4$6(4/ZWYW~mWuZac\
muqdmWF0$5$0$7$4$6(4/aWYqcmmrndumwXaqc_YaghWnwubakmuqXaczXcgqcF0$5$0$7$4$6(4/aWYW~mWuhiWkXXeZeiwb\
im70$5$0$7$4$6(4/bWYW~WYujeW_YdmlmmuqZmcWwdgm70$5$0$7$4$6(4/ZWYeWjyWYemzXy10$5$0$7$4$6(4/cWYeejwZ\
eq_mYrfddmWYcqcjYbimkzU0$5$0$7$4$6(4/eWYeuWwrfpenwaiqczyecmWjyXWiejwYcafjwckqsXarft70$5$0$7$4$6(4\
/aWYeyjXqbkejwqXcdmWYa_czXqboejwWx30$5$0$7$4$6(4/bWYeezyaaqejyZeq_WZrphemuqXm_WZz10$5$0$7$4$6(4/Y\
WYaazwWYqcmmrfp70$5$0$7$4$6(4/cWYqsmXrfZWnwYgqcjwWYmWzwYcqWzwqv30$U/XaXadiXn_XsWm_lZejuY_yZiXWz~k\
mwqZYsWqlkp_uWz10$U/WYbkkWU0$U/cWYeejyYeqejyXkqcmZrfqcjXdgtmnwag~ejU0$l1/aWYWtmXuhmWkXXeZeiwZim70\
$U/YWeYlfWrXeejwafheWXZfdazmqhpkewbbqcyWuet70$U/YXXWizWqZq70$U/XXXYWjmqZocmmqx30$U/cWYW~mWuhue_Yc\
oZfYarppeyXnfhWzWqXmkewcqafzU0$U/WiXorF0$U/WmdWWmWWXlWWWXy30$U/XWwochWXfpcF0$U/XWyokeWjfpcF0$U/cW\
YeejyaeiezyckqsXYrpxuXwbgpenwvdasWwXeZWzmqlWfowqfq70$U/bWYalmXagZtXYubaeiwWiqczmqluejYz10$U/fWYqs\
WwZemsuwbgpsnydmatYndgZtmWqXuejwWkqczmqdmezYqjyWzbrfhfF0$U/XmZqaWtqXWkWvqx30$U/eWYisWyYakejnagqkz\
wckWfzwrhhmmwvZacWwXfhanwYhuezwrliWowfgtkjXz10$U/YWWdmiwXoZWyWofdeewYw30$U/XmbygWWkfZWiXaZmkF0$U/\
ZWYokmyYcalWWqZoceXXfpcnU0$U/aWYeezXqnZemXYgpWjU0$U/bWYW~WYbeZtXXubuejXagpkmYrfdmnwqZmejwYgqcjWcg\
pcWYrfZenwqhqejZaexWXwrv30$5$h1$c5$q5$r5(4/ZWYukWXqZuckWXau_WU0$5$h1$c5$q5$r5(4/aWWYtmXaiZdnYsXYt\
muXeZWjYZu30$5$h1$c5$q5$r5(4/dWYWtmXaeZtWZdmucjydgW~WXqZacjWnfdnYxdu30$5$h1$c5$q5$r5(4/cWYeezXagx\
ckZbeq_WXrjZlWWqleeiU0$l1/aWYW~WXuheWkXXYpcWwcgm70$U/YYXaWjWXehajV0$U/YWaokmWWehajV0$U/YWaokWWXeh\
ajV0$U/YaXqcWWrfZemwqfcejwXYqcjoqXaezmqXaWjnqdheF0$U/bWYW~WYrhaWjXqpdeiWqZocnYrjeWjXqx30$U/cWYqsm\
XqfmkkXcmdWWXrZpkewYkqcnYqjmkF0$U/dWYmsWyagmsXyagWdoaudeWzWqXmcnYqnmsYU0$U/bWYeejyWYpWzYqZosmXrZm\
WzYqx30$U/bWYeejyWYpWzYqZosmXrfqWzWqx30$U/bWYeejyWYpWzYqZosmXrfaWzYqx30$U/ambWWaWrZqsWyacalmuWeda\
zYmbWWaXZgtkF0$U/aWWYtmWuZWWjuYWWYnYrhpkewZWhWWeagtezU0$U/bWYeejyaYW~WYrXhWWeZgxezyYYmcWwXfxWiXWW\
nezZrx30$U/fWWhWoXXaq_WwagqczwvXhWWedgZXkXgmhvYyZamkmuqXmkewmbWWabrXhWoXbiq_Xweoqczwz10$U/YmbWWaW\
rZWdWuYWWgmwYu30$U/aWYeWzwWcqkkWXfdmmwXcqczWagt70$U/bWYmizmqhhekYbamizmqhdtnXahdazwYcmizmqhdtmWqX\
mkewcgq70$U/cWYqsmXrppymwbgdenwvfqejYdgdlXarfsezZrnlmWwXeZWzmqfqejYegt70$U/aWYeejyZeYlmYrXqezXrft\
mmwahq_mwy10$U/cYXqkmwYYqk_XYgpWnYcgpczyXb_kmwXb_cmwqZgyjZdgtczmqbiezYckqczU0$5$0$7$4$6(4/ZWYedmW\
ZehuWw_10$5$0$7$4$6(4/bWYaajyZeqkmyZeuezyYYmcWwbiqknZrZokF0$5$0$7$4$6(4/bWYeezWZgpkumqfdtmYrZalWW\
qduezXagmkzmXfpkF0$5$0$7$4$6(4/fWYaajyZeaajycgiWjyeoq_myfsqsnyfqqfzybem_muqbmkWwWelfZcqhlnpwXZocz\
U0$5$0$7$4$6(4/YWYqkuWrndmmwXmheeyYYdWjWqfaaF0$5$0$7$4$6(4/XWXedWmXZqkF0$U/XWWocWU0$U/aWYW~WYuhim\
kXnZmcWwXftuWV0$U/YWYidWWXfdmWV0$U/YWYadmmqZeeew~10$U/YWYaazzWWaazWYw30$5$0$7$4$6(4/YWYWdWXrZeejX\
Ygp70$U/cWYqsmwZgpenwuXaumwaaqkzYcgp70$U/cWYqsWyagqsXyXkqcWXrdqczYcghezXrlmejU0$l1/cWYqsmwZgpenwu\
XaumwYeqkzYcgp70$l1/cWYqsWyagqsXyXkqcWXrdqczYcghezXrlmejU0$l1/ZWYqsmWrfhemwnbaejwuXammwZaqcjmy10$\
5$0$7$4$6(4/XWXWijU0$5$0$7$4$6(4/ZWYW~mWnndeiWqfieiU0$5$0$7$4$6(4/XXXedmmXy30$5$0$7$4$6(4/aWYaqjX\
rnpeWyZeqkeyYYmcWwbimkeU0$5$0$7$4$6(4/XWWYluWwZYsWqlkdezmmbWzpxWgpkeuYm_vjwWXw70$5$0$7$4$6(4/ZWYW\
~mmqZelWWqfieex_10$5$0$7$4$6(4/aWYqsmXsZqckWXaq_WXrfeejxy10$5$0$7$4$6(4/ZWYa~WmvZWejYZgpmmwz10$g2\
$3$q3$p3(3/dWchemvYeda_XachWkZdchW_abkmc_ZpbmuiXurisWZpbWlXYqdmsWwXeZWjcXv30$l1/aWYeejxZbqkzWZchu\
eXpbqczwqZokeWZbqkzWZchejwqjZaF0$l1/XWWglWmuZYsWqlkdejuYo_XiXe~ycmwnfdaiXe~yczmYw30$l1/XWXelWmuZY\
sWqlkdejuYk_XiXe~ycmwnfdaiXe~yczmYw30$g2$3$q3$p3(3/aWYqkuwYbimzwXhZlentXqkWXrZssuxZeucF0$l1/ZWYqs\
eXrbqsewwbkezvYcokWnYgtc_mmbm_nxXgdaiXe~ycmwqZYsWqlkpcem_10$l1/ZYXqcmwYfdmmwvbcezvYcosWnZgtc_mmbm\
_nxXgdaiXe~ycmwnfdaiXe~ycjmWz30$U/WaXoqF0$U/XWegdmmqZiiF0$U/XZXadiXxqWsWqlkZejuYwqWiXe~ykmwqZYsWq\
lkp_uWz10$U/ZWYokWyYcalWWqZosWY_10$U/ZWWYtmXvXkmkXXXhWwdtZqczmmbWzpxWgpciXd~WsWqlktejwXXhWwdtfleX\
V0$5$0$7$4$6(4/aWYeqmwZihmzwqZamumrZwkexrflmWxrfZWF2$j1/$i8#0(1/$u6#1#0(2/aWYW~WXuheWkXnZmcmuqhuW\
F2$j1/$i8#0(1/$u6#1#0(2/ZWWYtmXufWakXXYpcmuqdmWF2$1/$tJ$C#0(1(1/$X3$XM$1$cH#1(1$v2$cH#1(1$b2$cH#1\
(1$ow1#1#0(2(2(2(3$XE$cH#1(1$~I$1$1$u2$1$sC(2(3$lR#1(1$vI$1$1$e8(3(4(2/dWYW~WYbgZ~XXaeZdXZdgpkYyZ\
amkWwWednYU2$1/$tJ$C#0(1(1/$X3$XM$1$cH#1(1$v2$cH#1(1$b2$cH#1(1$ow1#1#0(2(2(2(3$XE$cH#1(1$~I$1$1$u\
2$1$sC(2(3$lR#1(1$vI$1$1$e8(3(4(2/bWYWtmXufWakXcgdmnwqXuejwdcuejwdu32$1/$tJ$C#0(1(1/$X3$cH#1(1$c3\
$cH#1(1$ow1#1#0(2(2(2/YWWYtmWuZWWzXWv34$1/$j1/$tJ$C#1(1(1/$i8#1(1/$u6$wx2#3#2(2$xx2#3#2#0#1(4(2/e\
WYqsWyagW~XZuhaXkbfmZXZybeaczXqbmkWwWexunwju32$j1/$i8#0(1/$u6#1#0(2/ZWYikWyZaWlmuWepmWU4$1/$j1/$t\
J$C#1(1(1/$i8#1(1/$u6$wx2#3#2(2$xx2#3#2#0#1(4(2/YWYicmwWu30$l1/XWYocuzXWce_mmbWzpxXgdaiXe~ycmwqZY\
sWqlkpcem_10$U/YWYWlWXwZYsWqlkdezuXXhWwdtXqczmmbWzpxqXYqF0$U/aWYWlmXwboezYqdaajyXXhWwdtbqkymmbm_n\
xXgpkeuYm_vjWrfdaiXe~y_mwqZYsWqlkxejwXXhWwdtfZaeV0$U/YWYetmWvZYsWqlkdezmmbWzpxWgpkeuYm_vjwWXw70$U\
/YWWYtmWwZYsWqlkdezmmbWzpxWgpkeuYm_vzXrfdaiXe~ycjmWz30$U/dWYeejwZaqc_YYcqcjZacqcjyeae~naeedleuYm_\
vzXrZYsWqlkhezuqZYsWqlkdejwXXhWwdtXqczmmbWzpxqXYqF0$U/dWYmsWyZeqejwYiqejwunemkadgdnnZrfdleuYm_vzX\
rZYsWqlkhejwXXhWwdtZqczmmbWzpxWgpkeuYm_vjwWXw70$l1/YWYedmmqZemF0$l1/YWYatmWwZYsWqlkdezmmbWzpxWgpk\
euYm_vjwWXw70$U/XWWYduWwZYsWqlkdezmmbWzpxWgpkeuYm_vjwWXw70$l1/ZWYYteXrZm_WyXWacjYYdqkewy10$l1/WYZ\
sseU0$l1/WXZoseU0$U/ZWYe~WXuZWeiwYfhWnU0$U/ZWWYtmWufWakXXeZeiwagm70$U/YWYaazyYYokWzXXhWwdtZqkeuYm\
_vjWrfdaiXe~ycjmWz32$j1/$i8#0(1/$u6#1#0(2/cWYmsmXqnteWXqn~mXyYYmcWweguWjU0$5$0$7$4$6(4/YWYZzzWqXW\
zzWqfdeWwy10$5$0$7$4$6(4/dWYemzwWcqcjYbeZ~XYZiZlWWYgpsmXeetsnZqv30$5$0$7$4$6(4/hWYemzwZeqejwckqcj\
yaguejwdmqczWfgpsobqndWWwYcmmzwYqqczbiep70$5$0$7$4$6(4/oWYeezXagtejwulWfowgelXjyjimqpwrrq_YwleZ~X\
olgt_owieZYjbde_fzwsZrcjZdmqsaxrfpenwqfqejZdgZfjwgsqcZwjepckghmmaqwrjZtraggpojybYpeiwZehWzWqgpcma\
rfdobgrfdvrwqlWfjwcumcF0$5$0$7$4$6(4/iWWYtWmufqmnwditcnYcgZqzwubaeiwWexWvarhhfzbqdmcZZapqkjxggpkX\
ZdgZnzwqxufjwjyqkXZrlqcjcgglXjYqfp70$5$0$7$4$6(4/lWacejXZitcnwujeinwYgluXxaitckacoqsYxrnueowYdqsn\
wshZtmWnfZWzZavqkzcrzm_WwlkmapwrjtfjwfkefzbshpcqerfZgqwfkqsowq~qfjdqnmcjU0$5$0$7$4$6(4/YWYukWwWu3\
0$5$0$7$4$6(4/eWYeWzXsfmkkXZexevZdltczycgYvvxrfdfkXXeZWzXeiusYwz10$5$0$7$4$6(4/XXXucumWixcjmy10$5\
$0$7$4$6(4/bYXqkmwWaqckYbgdijXrbcejXrndeiWnfhWnwbiqkuwZgp70$5$0$7$4$6(4/aYXqsuWrnlmeyXb_kWYrhqkjW\
bglejwaaqkuwbghymwbgp70$5$0$7$4$6(4/XXXisWwWndaiXe~ycmwXXhWwdtZismwqZYsWqlkpcem_10$5$0$7$4$6(4/aX\
XmcmvYa_czvaYicnyZaicXyagWtumZeluiXYlp_iYvdeeiwXeZWjndw32$1/$tJ$C#0(1(1/$g2$~q2$z2#1#0(2$_2#1#0(2\
(2$Z3$z2#1#0(2$_2#1#0(2(2$pX1#1#0(2(3/XXXu_iXYXqkiWpbaajwy12$~2/$~3#0(1/$X3#1$c3#1#0(2(2/aWYqsWyX\
eWlWWZgdczYZgpWF0$5$0$7$4$6(4/cWYqkeyWdaduXwjqunwujmejZegddYbvhmezuZaqkiwZYqczXWgpcobdgt71$_9/$X3\
$tB$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$\
B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$\
B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$\
C#0(1^#1(3$L#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#\
1(3$L#1(1(2(2(2(3$cI#1(1#0(5^(2$gd1$h2$B$1$1$C#0(1^#0(3$L#0(1(2$g8$h2$B$1$1$C#0(1^#0(3$L#0(1(2$eA\
$B$1$1$C#0(1^#0(3$L#0(1(2(2$cI#0(1(3(2/YWYWlWmuZacWwZWo70$5$0$7$4$6(4/XWWokexWYwcF2$1/$tJ$C#0(1(1\
/$g2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2$pX1#1#0(2(3/YWYmcmWsjhimwy10$5$0$7$4$6(4/bWYeejyagiejyceq_WY\
rpheyWqXmsnXz12$1/$tJ$C#0(1(1/$g2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2$pX1#1#0(2(3/YWYusuWrfZeWwy10$5$\
0$7$4$6(4/XXXaqjWz12$1/$tJ$C#0(1(1/$g2$h2#1#0(2$~E$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2$wA$f1#1#0(2$a3\
$f1#1#0(2$s2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2(2(2$g3$u4$w4#1#0(2(5$hD$f1#1#0(2$s2$f1#1#0(2$Z3$z2#1\
#0(2$_2#1#0(2(2(2$g3$u4$w4#1#0(2(5$gF$f1#1#0(2$iF#1#0(2(2$zC$f1#1#0(2$a3$f1#1#0(2$s2$f1#1#0(2$Z3$\
z2#1#0(2$_2#1#0(2(2(2(2$g3$u4$w4#1#0(2(5(6$uH#1#0(2(3/cWYqsmwZemsmwuXammwZgpuWZqhtumwqfuejxy12$1/\
$tJ$C#0(1(1/$g2$rx2$f1#1#0(2$wA$f1#1#0(2$a3$f1#1#0(2$s2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2(2(2$g3$u4\
$w4#1#0(2(5(2$~E$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2$wA$f1#1#0(2$a3$f1#1#0(2$s2$f1#1#0(2$Z3$z2#1#0(2$\
_2#1#0(2(2(2(2$g3$u4$w4#1#0(2(5$hD$f1#1#0(2$s2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2(2$g3$u4$w4#1#0(2(5\
$gF$f1#1#0(2$iF#1#0(2(2$zC$f1#1#0(2$a3$f1#1#0(2$s2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2(2(2$g3$u4$w4#1\
#0(2(5(6$uH#1#0(2(3/YWYqsuWrnZeWXrbeWjU2$1/$tJ$C#0(1(1/$g2$rx2$f1#1#0(2$wA$f1#1#0(2$a3$f1#1#0(2$s\
2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2(2(2$g3$u4$w4#1#0(2(5(2$~E$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2$wA$f1\
#1#0(2$a3$f1#1#0(2$s2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2(2(2$g3$u4$w4#1#0(2(5$hD$f1#1#0(2$s2$f1#1#0(\
2$Z3$z2#1#0(2$_2#1#0(2(2(2$g3$u4$w4#1#0(2(5$gF$f1#1#0(2$iF#1#0(2(2$zC$f1#1#0(2$a3$f1#1#0(2$s2$f1#\
1#0(2$Z3$z2#1#0(2$_2#1#0(2(2(2(2$g3$u4$w4#1#0(2(5(6$uH#1#0(2(3/bWYmsmXsbiWjwuXqezWYetezXZetejU1$_\
9/$g2$h2$B$1$1$C#0(1^#0(3$a2#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(\
2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$\
s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(\
2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#\
0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$\
a2#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$iF$B$1$1$C#0(1^#0(3$a2#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$\
a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a\
2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5(6$uH$B$1$1$C#0(1^\
#0(3$a2#0(1(2(3/ZWYeejyYcqceyXWmsWmy11$_9/$g2$h2$B$1$1$C#0(1^#0(3$a2#0(1(2$~E$f1$B$1$1$C#0(1^#0(3\
$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$a\
2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2\
#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$hD$f1$B$1$1$C#0(1^\
#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3\
$a2#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$iF$B$1$1$C#0(1\
^#0(3$a2#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(\
1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1\
$C#0(1^#0(3$a2#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$a2#0(1(2(3/YWWYdWXrZeejmy11$_9/$g2$h2$B$1$1$C#0(1^#0\
(3$a2#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a\
2#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$\
a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^\
#0(3$a2#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1\
^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$gF$f1$B$1$1$\
C#0(1^#0(3$a2#0(1(2$iF$B$1$1$C#0(1^#0(3$a2#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#\
0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^\
#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$a2#0(1(2(3/XWWYdmW\
Wv31$_9/$g2$h2$B$1$1$C#0(1^#0(3$a2#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a\
2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#\
0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(\
2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0\
(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1\
^#0(3$a2#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$iF$B$1$1$C#0(1^#0(3$a2#0(1(2(2$zC$f1$B$1$1$C#0(1\
^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^\
#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5(6$uH$B$1$1$\
C#0(1^#0(3$a2#0(1(2(3/XWYYdmWXv30$5$0$7$4$6(4/aWYe~mWuhmWkXXeZWjZacdeF0$5$0$7$4$6(4/aWYW~WYrbalmu\
WepenwYw30$5$0$7$4$6(4/aWYqkeyWdeduXwjienwvdeezWWgp_nYrjq70$5$0$7$4$6(4/aWYatmXagZlWWqbmenwz10$5$\
0$7$4$6(4/ZWYusmyYYalWWqXoeF0$5$0$7$4$6(4/YWXukmWWixcjmy10$5$0$7$4$6(4/YYXqkuWrjdWWxWipceU0$5$0$7\
$4$6(4/fXXqkinXgxseXrZkejxqboezmZgdkeWrZxsjwYhmWjZsZtcjnWkaajXqjmcomqZmkXwslWnjxshpceU0$5$0$7$4$6\
(4/cWYucyYulorvzWbukjwmhWWgscthezmXhxczmXip_WYsfhimwbipkXWsducjYebqsjwWv30$5$0$7$4$6(4/XgXqsgWrfZ\
WjuXgXejU0$5$0$7$4$6(4/ZWYa~WmvZWWjYYeleF0$5$0$7$4$6(4/ZWXetWmufiWkXXeZWzYZw30$5$0$7$4$6(4/aWYelm\
XudqekXXYpcWwbiq70$5$0$7$4$6(4/aWYelmXudqekXXYpcWwbiu70$5$0$7$4$6(4/ZWYemzmqnlmmuuZWeiwYakezmqv30\
$5$0$7$4$6(4/ZWYeyjzYa__myXWmsWY_10$5$0$7$4$6(4/ZWYe~WXsZalWWqfeymw_10$5$0$7$4$6(4/aWYalmuZeuk_WW\
etWXxZw30$5$0$7$4$6(4/aWWYtmXagxkmyXWm_WYbgt70$5$0$7$4$6(4/ZWYqkmwWYqseXrhhdmWYchejnXghezXrz30$5$\
0$7$4$6(4/ZWacejzWdaejzXWqcXXrbqcXXrbkezw_10$5$0$7$4$6(4/ZWYu_iXWau_iXsXcdmWYilsmWZilsmU0$5$0$7$4\
$6(4/dWYeezwXmpemYsdheWZsdhmzwXkeumwshdunwYixk_WnXmkXXcilsWXdilsWxrXs70$5$0$7$4$6(4/YWXelWntbalen\
tZqcWwWdu70$5$0$7$4$6(4/eWYW~WYqhqsnZqhqc_XdmmsnwspatmWnfZWzXbim_nwsrq70$5$0$7$4$6(4/cWYW~WYqhaWj\
yXkqcmZrfpeXwdgxuWwdgp70$5$0$7$4$6(4/eWYeejxZodeXyZeq_XYrnZfYwbgZfnwulifkYZYpsWwXYpcWwfqiXzZrjpfF\
0$5$0$7$4$6(4/ZWWYdWXrdaWjXrdeejU0$5$0$7$4$6(4/aWWYtmWufqejmbgZtmWqXacjYbiqsjmy10$5$0$7$4$6(4/dWY\
eWzXrjpekZXmZfnwZgqckYbexejYcgZ~WXqZacjWqpevnwsnq70$5$0$7$4$6(4/cWYeWzXrjpekXZepejXcepejyXWmsmXde\
tejxcw30$5$0$7$4$6(4/aWYWdmXrfaWzXrfeWzXrv30$5$0$7$4$6(4/dWYalmXuhuuXwegpcnyYYacjWqjyWYwfgpcnU0$5\
$0$7$4$6(4/cWYusmXsfqezwvXmeXZrhdWzXbiqkjXqx30$5$0$7$4$6(4/jWYeejyagiejydaWlYZutmnzckgxejwlWvsnwj\
yqsnwqndnXwdgZgaxk_qczZrptWXwZehWzWnfZWjchetnZxlWrcowqx30$5$0$7$4$6(4/hWYqcWXrnpeXydmWtobuxuXkdie\
ZnYxbiqczybem_muqbaczWnfZWjekehXZxcmqczU0$5$0$7$4$6(4/aWYWdmXrdaWXxrdeWXxrv30$5$0$7$4$6(4/gWXetmX\
agdlXZunavmwutmXnwujuvocshZlXYrdWfjZrfhupwqZyfzuqXuezuq~ifZxrnefjZrx30$5$0$7$4$6(4/cXXaejxYgdamWr\
jlWnwrnZmnYrZcmmwsdqcjZXZeejxagpknwy10$5$0$7$4$6(4/ZWaskmwYgZemwYbqkjU0$5$0$7$4$6(4/YWacezyWYeqmw\
z10$5$0$7$4$6(4/aWYa~WXvheWXwvbaWjWqjeanwz10$5$0$7$4$6(4/cWYeejyXamejybiWlXaudasWwXgqcjWbgdczYfgt\
Wowy10$5$0$7$4$6(4/ZWYeejwXZgyjxYXqkzmYlhimwYgtcjU0$5$0$7$4$6(4/aWWYtmXuZacWwZgusmYsjpWF0$5$0$7$4\
$6(4/XWYYdmuXZq70$5$0$7$4$6(4/eWYqsWyagW~nYupefkZgmdXZybeaczXnfhWzWqXacjZdglfF0$5$0$7$4$6(4/XWWkl\
WWXWs70$5$0$7$4$6(4/ZWYeezyYcqsWmrndWWwYWs70$5$0$7$4$6(4/ZWYusmwWYucuwuXamWxZgZaF0$5$0$7$4$6(4/aW\
YWtWmuZmezWbgdcjWagpcmYrZpcnYsbqcnYsXscF0$5$0$7$4$6(4/cWYeejyaYWtnZrfq_WYrpheyWnfZWzZegqkjZz10$5$\
0$7$4$6(4/ZWYqkeyZaqkWXrndWWwacqkeU0$5$0$7$4$6(4/cWYqsmWrnlmmwagmsnwYgdlWWqbiezYce~umwrx30$5$0$7$\
4$6(4/cWXetmXagddnYrjyWzYrphemwYWqcjYZg~WYwcglezU0$5$0$7$4$6(4/aWYeWjzWfalWWrbqezXaetezU0$5$0$7$4\
$6(4/dWYeejyagusnwagu_nXrhZlXZsnqcnwZeqkkXnZmcWwckucowZw30$5$0$7$4$6(4/bWYeejyWeqcmYrZpcnYsZqcnYs\
biezwy10$5$0$7$4$6(4/cWYusmwZsZWuYwlqWkXXgZunwnflWXxbg~ejadgt70$5$0$7$4$6(4/ZWYWajXrpZeWXZgt70$5$\
0$7$4$6(4/ZWWwkmwYoZeWXrdq70$5$0$7$4$6(4/aWYqsmyXaqcXyXWaczYaw30$5$0$7$4$6(4/aWYeejyXeW~WYrdaijyY\
YacjWqjmWF0$5$0$7$4$6(4/ZWYeduXvbmWkXXeZeiwWfu70$5$0$7$4$6(4/ZWYWdmWZcZmmwz10$5$0$7$4$6(4/dWYeezy\
aYW~WYrduunwrpdXowakqcowudeWzWqXaczZgoqkF0$5$0$7$4$6(4/aWYeejyWeqkWYrdeejYrv30$5$0$7$4$6(4/XXXYez\
m_10$5$0$7$4$6(4/ZWYqsmwXrZemXrbqkeV0$5$0$7$4$6(4/aWYqkezXcmejyXWiezuqfqezXrZw70$5$0$7$4$6(4/bWYe\
ezyagukmyXWmkXZsdmezU0$5$0$7$4$6(4/eXXukWXrhdaWxZeqkzyaiq_Xwamq_XwsZcmjXrdqk_WWetunwboaqWxcgpkzU0\
$5$0$7$4$6(4/bWYqsmXrpteuyXWqkeZsbiezwXjucnYrht70$5$0$7$4$6(4/gWYusmXrpdeXZrlmc_XcoqcYwuhayYxigZ~\
WXnfdWjWdgpcoarrmcobrrmszmiitfzZrx30$5$0$7$4$6(4/bWYWtmXagZtXYubaWjWcgdczXdiqcF0$5$0$7$4$6(4/bWYc\
quxsZqkentbqczwZeqsuxZeqsuxqflWnwWYqsuxWaqsuxqfxcuU0$5$0$7$4$6(4/ZWYa~WXvZgyzWrZgyjWrfdientjhezmY\
lpejwZw30$5$0$7$4$6(4/aWYisWXrnpeWyXWmknXpbmejU0$5$0$7$4$6(4/aWchemvYghuiXXchejyacheWXrdhW_WWetui\
XachumvYgp70$5$0$7$4$6(4/aWYW~mWagZlmXrhqknwWeqczWagtejwWcqknwqfismXbglsWU0$5$0$7$4$6(4/aWYismyYc\
mejyXWqejYrfZumwqbquiXachezU0$5$0$7$4$6(4/aWYisWXpbqkkYZaqc_WWgqkiwWcqcnwnfhenvYw30$U/ZWYedmmqZiW\
zXYex70$U/ZWYmkWXqrZeewXcu70$5$0$7$4$6(4/YYZdamwrZaazwXXqkinXgdazwXXqsjU0$l1/aWYqsmXrnZeWXrdmejU0\
$l1/YWYucmmnZqcjU0$l1/ZWYdqzWsbmkuuWghWzmnZqczmnfp70$l1/YWYedmmqZemjm_10$l1/ZWYusWyWdalmuWedajmYc\
ukF0$U/cWYeejyagmezyYgadoYrfqejzZYhWzWqXmkewfiqcoZrz30$l1/bWacejXqnpmuYYet_WwuZacWwbaeqnwqv30$l1/\
fWYeqmwqnpeXncgpckaZimkYwutanuYeetcjyZYheiwXeZWjcakm_Ywy10$5$h1$c5$q5$r5(4/XWYZiiyWYaceU0$l1/ZWXa\
deXvXoekXXghWmwqZoceYbelezU0$U/YWYWdmrYgpkewXugezU0$U/YWYaazyWWhuvdYgpciXd~mkmmqXhWwdYYokzU0$U/XW\
YocWnWgt70$l1/ZWYW~mWuZacmuqdmWF0$5$0$7$4$6(4/ZWYeejyYcqkezXWmsmm_10$5$0$7$4$6(4/bWYqkeyZeeduXwlq\
WkYdmpuWXrfdmnwqXuezuqpuezm_10$5$0$7$4$6(4/YWYuceyWYeWF0$g2$3$q3$p3(3/YWYWtWmuZWWjXWv30$g2$3$q3$p\
3(3/aWYW~WYXjtsmmsnheexWnheyWqXmkXZXjtceU0$5$0$7$4$6(4/ZWYqkeyWcqkyWZYhezwZYp70$g2$3$q3$p3(3/XWYY\
dmWXjZaF0$U/aWeYtWoZYokjwXfpm_WWedWnwqbo_WXaYokjwXfteF0$U/ZWYe~mWXfZlWWqZocnXz10$5$0$7$4$6(4/bWYe\
WzyaYqWzyXWmknXaexWzU3$j1/$i8#0(1/$1/$u6$s9#2$XK#2$e3#2$p7#2#1(2(2(2$Zu3#2#1(2$~j2#2$e3#2$p7#2#1(\
2(2$Y8#2$I#2(1$kN#2(1$rW1#2$nR#2$vo1#2$wK#2$W2#2#1(2(2(2(2#0(3(4(3(4$_X2#2#1$~j2#2$e3#2$p7#2#1(2(\
2$Y8#2$I#2(1$kN#2(1$rW1#2$nR#2$vo1#2$wK#2$W2#2#1(2(2(2(2#0(3(4(3(3(2/ZWYemjyXWYlmuWelWXU3$j1/$i8#\
0(1/$1/$u6$s9#2$XK#2$e3#2$p7#2#1(2(2(2$Zu3#2#1(2$~j2#2$e3#2$p7#2#1(2(2$Y8#2$I#2(1$kN#2(1$rW1#2$nR\
#2$vo1#2$wK#2$W2#2#1(2(2(2(2#0(3(4(3(4$_X2#2#1$~j2#2$e3#2$p7#2#1(2(2$Y8#2$I#2(1$kN#2(1$rW1#2$nR#2\
$vo1#2$wK#2$W2#2#1(2(2(2(2#0(3(4(3(3(2/ZWYeejyYcqceyXWmsWmy10$5$0$7$4$6(4/YWcZemwXw30$5$0$7$4$6(4\
/ZWYeejxWYasmwqv30$5$0$7$4$6(4/aWYeezXrphumwagZanwuZWWjXWx30$5$0$7$4$6(4/ZWWYdWXrdqsmWrdqcuXrv30$\
5$0$7$4$6(4/aWYeWzyXeWlWWnftWnXqx30$5$h1$c5$q5$r5(4/aWWYtmXrXkejybaWtmWnfZWjZagqcF0$5$h1$c5$q5$r5\
(4/ZWYWtWmuZmejWagpsWYrXoejU0$5$h1$c5$q5$r5(4/YWYqcuWrnZeWXrXo70$5$h1$c5$q5$r5(4/YWWYdWXrZeejmYgp\
70$5$h1$c5$q5$r5(4/aWWYtmXrbWijybaWtmWnfZWjZagqcF0$5$h1$c5$q5$r5(4/dWYeejyYcqcnYrn~WYyfcW~WXqZmcW\
wfmyejU0$l1/ZWYeWjyWYdeyXnbacjU0$5$h1$c5$q5$r5(4/ZWYW~mWuZWWjYZu30$l1/hWYemjyagumjyeomsmaqnlXpcsn\
tmXxhetmXxdeZ~pZgeZ~pZgeZtnubYpcnuqdmsmuqZacjWq~qnZwy10$5$0$7$4$6(4/fWYeWjyaeqkXydkqcYygqqkXyiuqk\
XybacvYwrnteinagdcjnZgdcjXqZmcWwkyqkpcrfhioartifjwrv30$5$0$7$4$6(4/aWYeWjyaYaWjyYZqcWwbakWXwrv30$\
5$0$7$4$6(4/bWWqkmWrbgejxZcqcjybgqsWXrbkejwaeqcjyXf_kmwXf_cmwnfpmXZrbeejxalp70$5$0$7$4$6(4/aWYWtW\
mufqejmbgZtmWqXaczXbiqcF0$5$0$7$4$6(4/cWYeezmsrdWnYsn~WnwXnhemuqXmkXaait_XZsz30$5$0$7$4$6(4/cWYee\
zmsrpumwXnhmnZsnheWwWYp_XashmmXxrz32$do3/$nf7#0(1/$jnA#1$rf7#1#0(2(2/cWYWlmXagZ~mYcgZlXaudeeiwXeZ\
unwnf~eowdmqcF0$5$0$7$4$6(4/cWYa~WYbgZ~WYvjyejZegZ~WXqZmcWwakafzU4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$\
n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/YWXamjzWaamF4$j1/$X9#0(1/$XA#1(1/\
$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/YWYedWmYYusF0$5$0$7$4$\
6(4/bWYWtmXufqWkZdmlmWwXeZWjYeu30$5$0$7$4$6(4/aWYmcmWqhhuWwYcmkjwWWqsWXrfdemwZcqcjwYXaejXZgpkjwy1\
0$g2$3$q3$p3(3/ZWYqsWyYYeejyXWm_WYy10$g2$3$q3$p3(3/YWYYdWXrZheWXrv30$g2$3$q3$p3(3/ZWYeejXXgpckWXa\
gezXrv34$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#\
1#0(4/ZWWYtmXXeZlWWqdmWF4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2\
(2(2(2(3/$aB#3#2#1#0(4/ZWWYdeXwdmmWwubaWjWqXsmF0$5$0$7$4$6(4/XWXelentXqkWntZu72$q4/$oW1#0(1/$jG#1\
$wg1#1#0(2(2/ZWYWtmXufWakXXeZWzXWv30$U/ZWYelmXuZWeiwXfpuWV0$U/WXXYiF0$U/aWYmsmyaYeWzyXWmkewbeq70$\
l1/ZWYW~WXuZWeiwYeuceU0$l1/YWWYtWmuZWeiwYcuceU0$l1/ZWXatmWufiWkXXYpcmuqZocuYz10$l1/ZWYedmmqZiWjXZ\
ex70$l1/YWYWdmWYiZaF0$l1/ZWYaajXrrZeewXaiezXqz30$l1/ZWYeejXqrZeewXaaazXrz30$l1/ZWYqcWXrjZakWXaimz\
wWv30$l1/ZWYqsmWrrZeewYYqsmXrz30$l1/ZWYakjXXYtkkWXflmmwXaqkF0$l1/aWWYlWXZgpcXyXYZWzXagtWF0$l1/XWX\
edmmqZaceV0$l1/XWWYdmuWZm70$l1/XWXaskWXfdWeV0$5$0$7$4$6(4/ZWYelmXuZWeiwacy70$5$0$7$4$6(4/bWYW~WYu\
jeWkYcolmmuqZmcWweiq70$5$0$7$4$6(4/ZWYetmXuZWWjXa_30$g2$3$q3$p3(3/YWYYtmWuZWWzXXv30$U/ZWYilmWZmdW\
muqZocnX~30$U/aWYaajyZeaajyaaetmWnfZWzmqjmmF0$U/cWYW~WYvduW_Xeq~WoyaYlWjXnfdWjWqZo_Xb_12$ZC/$mK#0\
(1/$xF$iR#1$dc1#1$zm1#1#0(2(2(2$sb1#1#0(2(2/aWYqkeXrnZWnWYgp_Wxau32$ZC/$mK#0(1/$xF$iR#1$dc1#1$zm1\
#1#0(2(2(2$sb1#1#0(2(2/aWYW~WYuhaakXXcqcjWZgpknXrZoejU2$pT/$pW3#0(1/$_s1#1#0(2/aWYeejyaceejyXYZWz\
YYu33$j1/$q4/$gM#0(1/$lY4#2#2|$fj5#2#2#2^#2#1^(3(2/YWYuceyWYeWF3$j1/$q4/$gM#0(1/$lY4#2#2|$fj5#2#2\
#2^#2#1^(3(2/ZWYW~mWYiZlWWqfWaF0$5$0$7$4$6(4/bWYmsmyageWzyccmsmXqrheWwWexeXV0$5$0$7$4$6(4/cWcheWy\
ZealXZdgZdnYvnafjYfgZdnXqbmkWwWetuiXbqqkF0$5$0$7$4$6(4/YWchWmWrpZemWrbaezU0$U/YWWYdeXuZWWjXZu30$U\
/bWYW~mWaeZlXZqdqWjyYYdeiwWexuXwbu30$U/YYXaleuYWzxjWrXhuplmbWwtxXgpkeuYm_vjwXaqkewXaaazwz10$U/ZWY\
aajXrrZeewXceeewrz30$U/bWYeejwXcqcXwuXauWXrftWXXrfp70$U/YWYocuWrXq70$U/ZWYqsmyWYosmWrdq70$U/ZWYqs\
WnqnZeyXYfdmmwy12$~2/$~3#0(1/$X3$c2#1#0(2$_7#1#0(2(2/ZWYqsmwXWeezwy10$5$0$7$4$6(4/fWXammwrZWumwai\
tcjWbgxmjWdgpcjZqfZamZeetkWWYgtczWWcqcXxrfZeXashpcjxWx30$5$0$7$4$6(4/eWYW~mmaetezwcg~W_XeolmYyZaa\
czWqXaczbcY_WzwfmqkzU0$5$0$7$4$6(4/cWYqsWyXaqcnmbexezwYgdlmuWepenmce~ezwZgt70$5$0$7$4$6(4/cWYW~WY\
shqceZrndWmuqbiWnYsjqczU0$5$0$7$4$6(4/aWYWdmXrZemzXrXoejU0$5$0$7$4$6(4/dWYeuWxagpkkXceymzYrfdlWWq\
byWXasjqczU0$5$0$7$4$6(4/YWWYtWmuZWWzXYYp70$5$0$7$4$6(4/ZWYW~WXnndWWwaaacF0$5$0$7$4$6(4/XWYYdmuXf\
ZimU0$5$0$7$4$6(4/ZWYemzyWcaWjXz10$5$0$7$4$6(4/eWYW~WYbeZ~XYeeZtYaufiXkYndmsWwXeZWjZeom_Ywy10$5$0\
$7$4$6(4/aWYcezmXgpc_XamheXyYYmcmuqhmWXwy10$5$0$7$4$6(4/aWYmsWwXZgyjxZgdquxWYaWjwYetczyYXqkmXqfq7\
0$5$0$7$4$6(4/dWYaWjyZeeWzYqn~eXXqjmc_YXZgyjxfgdquxegpk_XYbqkiwXehamwqlWXjbz10$5$0$7$4$6(4/XWWcdm\
WWx30$5$0$7$4$6(4/XXb_cWWqhZWF0$5$0$7$4$6(4/cWYW~WmuhWa_Zbcmc_aekmckYndacjXnfdeiwWYpsXby10$5$0$7$\
4$6(4/XWWWqjU0$5$0$7$4$6(4/cWYa~WYsbmkXZqpdWWwYgu_XxceukF0$5$0$7$4$6(4/bWYa~WYujeeiyckW~WXnfdeiwW\
Ypknucw30$5$0$7$4$6(4/ZWYWdmXXelmWwy10$5$0$7$4$6(4/aWYWdmXXepWzXYepWjU0$5$0$7$4$6(4/YWYetmmvZWWjX\
Xx30$5$0$7$4$6(4/bWXetmXaixknyYZWezwYbq_mwYbqcnYsjmkzU0$5$0$7$4$6(4/cWYWtmXuhuW_YemdXoyacmsmuqZmc\
Wwbmq70$5$0$7$4$6(4/dWXammwqphumwYeqkkZdmdvnuufqmnwqrqmnwqppuWwYYpkWwWehnXarx30$5$0$7$4$6(4/aWYem\
zwWcemzwvXammXshduWYshdkF0$5$0$7$4$6(4/cWYa~WYujyuWwulWnjZvdeeiwXYpcWwaiq72$_9/$We3#0(1/$X3$ov1#1\
#0(2$mf2#1#0(2(2/bWYW~WYujmmWxubakWwWe~mXYsv30$5$0$7$4$6(4/YWYqkuwWYqcF0$5$0$7$4$6(4/YWYedWnqZaqj\
XXfx70$5$0$7$4$6(4/XXXaqjW_10$5$0$7$4$6(4/bWYqsWyaYWtnXubaunwqXiejwckqkXU0$5$0$7$4$6(4/ZWYYtmmufe\
WkXnZmcmuqfqWF0$5$0$7$4$6(4/aWYaduXagdlWWqbiWnYrft70$5$0$7$4$6(4/bWYqsWzZeqejyWbiejzYYmcWwWjyejV0\
$5$0$7$4$6(4/bWYqsWzZeqejyXWmsmXrhuezU0$5$0$7$4$6(4/ZWYqsmmqZqc_XYgleewYghlmuWepumwYcqsF0$5$0$7$4\
$6(4/bWYeWjyZYYlmYrjqcmYrjqczYYiq_WZrjtkXZrv30$5$0$7$4$6(4/YWYqcmmtnZeWXrZm70$5$0$7$4$6(4/ZWYYtmm\
vfeWkXnZmcmuqfqeF0$5$0$7$4$6(4/bWYeejyaYa~WYrduezyYYmcWwceyezU0$5$0$7$4$6(4/bWYasmwrXiezybaa_mwuZ\
WmmwqbuejXbgt70$5$0$7$4$6(4/ZWYcezurXeezyWYaiiXrhdumwz10$5$0$7$4$6(4/YWYcezwWYqkF0$5$0$7$4$6(4/YW\
WYlWXvZacWwWdq70$5$0$7$4$6(4/bWYmsmXqnteWYsndWWwceimjU0$5$0$7$4$6(4/cWYemjyaYalXZdiZtmWqXaczYeipu\
Xxz10$5$0$7$4$6(4/aWYWtmXaaokzyXWmsWYbaokzU0$5$0$7$4$6(4/aWYemewrnpemyXWmknXaaokzU0$5$0$7$4$6(4/b\
WYa~WYbgZ~mYvZweknXf~ejadgdteYrdacjnYgpkWwWehinwXf~eF0$5$0$7$4$6(4/XWXateWrZocenXgdajV0$5$0$7$4$6\
(4/aWYW~WXaiZlWWnfheXxau30$5$0$7$4$6(4/ZWYW~WmuZWeiwYcucXU0$5$0$7$4$6(4/cWYeuWxrnteWydiWtmWqXmcYY\
biukjU0$5$0$7$4$6(4/XWXelentXqkWntZZqF0$5$0$7$4$6(4/bWXetmXrZYlXntZxekmbqtWnwda_skYZgdsmWrfdWmwqh\
WfYwdgt70$5$0$7$4$6(4/aWWYdeXZgdlXXubaWjWqjmenwz10$5$0$7$4$6(4/aWYeezyacWlWWZgdcjXbcqkF0$5$0$7$4$\
6(4/bWWYdWXZipenwrZmsmXsfqezwy10$5$0$7$4$6(4/aWYaduXagdlWWrXkmWxagqkzU0$5$0$7$4$6(4/ZWYa~mWwZWWjm\
ZeusF7$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$0/$mX1#4#3#2#1#0(5/$~H#5#4#3#2#1#0(6/$X3$~H#6#5#4#3#2#1(6$\
c2#7#6(2^#0(1$_7#6#5(2(2/YWYucmWsv32$~2/$~3#0(1/$X3$c2#1#0(2$_7#1#0(2(2/aWYW~WYsdamjyXYZWjYbipuWx\
y18$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$0/$mX1#4#3#2#1#0(5/$me3$~H#5#4#3#2#1#0(6$xc1#5#4#3#2#1#0(6$js\
1#5#4#3#2#1#0(6(3/$~H#6#5#4#3#2#1(6/$~h3$yf1$~H#7#6#5#4#3#2(6$xc1#7#6#5#4#3#2(6$js1#7#6#5#4#3#2(6\
#1(4$~H#8#7#6#5#4#3(6$c2#9#8(2^#1(1|$zf3$yf1$~H#7#6#5#4#3#2(6$xc1#7#6#5#4#3#2(6$js1#7#6#5#4#3#2(6\
#1(4$yf1$~H#7#6#5#4#3#2(6$xc1#7#6#5#4#3#2(6$js1#7#6#5#4#3#2(6#1(4$~H#8#7#6#5#4#3(6$c2#9#8(2^#1(1^\
$yf1$~H#7#6#5#4#3#2(6$xc1#7#6#5#4#3#2(6$js1#7#6#5#4#3#2(6#1(4$_7#8#7(2^(3(2/YWYWdmWYu37$~2/$~3#0(\
1/$bB#1#0(2/$fL#2#1(2/$0/$mX1#4#3#2#1#0(5/$~H#5#4#3#2#1#0(6/$X3$~H#6#5#4#3#2#1(6$c2#7#6(2^#0(1$_7\
#6#5(2(2/XWWm77$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$0/$mX1#4#3#2#1#0(5/$~H#5#4#3#2#1#0(6/$X3$~H#6#5#4\
#3#2#1(6$c2#7#6(2^#0(1$_7#6#5(2(2/ZWYWtmXuZWWjXau30$5$0$7$4$6(4/bWYusmyacWlXZvbaeiwWelWXxdw30$5$0\
$7$4$6(4/nWYusmyaga~XaurinjcjgxfjwlcmseomgdgjwagpkkacelXZxjyq_pwqpponwrmdvYhsnxeXwaYp_WwYedeiwWYp\
kpfYfogzgrfdajhqnqczU0$5$0$7$4$6(4/bWYW~WYuhiW_XdmleiXqZmcWwcmm70$l1/WXbckuu_10$5$0$7$4$6(4/XWYYd\
mmqZeqF0$5$0$7$4$6(4/ZWYqcWmrnZeyXXaqszXy10$5$0$7$4$6(4/aWYeejwZYeejwWcuczU0$5$0$7$4$6(4/YWXakmwv\
ZgyjWrXceiXrb_kF0$5$0$7$4$6(4/ZWcheWyZWclWYrZZmmvYgpceYndqkF0$5$0$7$4$6(4/ZWYW~WXuZacWwaaq70$5$0$\
7$4$6(4/aWWYtmmufiWkZZmlmmuqZacjWqZo_XZz10$5$0$7$4$6(4/aWYa~mWuhiWkXXeZeiwbiq70$5$0$7$4$6(4/bWYee\
jyagWtnXubaenwnfZenwnfleXZrv30$5$0$7$4$6(4/bWYW~WYrhWdnYrZsejyakW~WXnfdWjWqfyWF0$5$0$7$4$6(4/aWYq\
cWXrnpumwXcqc_WWYpsmXrhmejU0$5$0$7$4$6(4/aWYqcWmrnlWnwWfqc_WWYpsmXrfqejU0$U/WXXYyiXz10$U/aWYismyZ\
aaajybamWjyYYmcWwaedajZaYo_iXz10$5$0$7$4$6(4/bWcheuWsbismwXcismwqZcmzWrfismwspdqWxZchejXachejwXbu\
smwbchejxWdhe_WWehuiXWdheF0$5$0$7$4$6(4/cWYgyjyYcWlnmYipejydcqejyfmWdnYrjqsnwamqcownfpmowggpkentf\
uejZrhdczmallunwrZpkeotbyezwqZgyjXegtczmaldunwrfdquxamq_nwrZpkentfyezarhpkeotduezwnfdquxWqqkjwXb_\
cmarhpkentZafzwqZsmjapbqkXbpbqczmbitejZpbqsjmpbq70$5$0$7$4$6(4/cWYeejyYeqkmYqp~eXYsnheWwWeqcjYeg~\
eF0$5$0$7$4$6(4/bWYeezyaWYlWWcgpsWZbgp_WYrx30$U/aWYW~WYudmWkXXeZWzXcu30$5$0$7$4$6(4/bWYeezwWcmcnw\
vXammwZgdWXwbgt70$5$0$7$4$6(4/bWXedeXvdmenwubaejWdgdczZbiqkzZZepezU0$5$0$7$4$6(4/aWYqcWXrdqckWXaq\
kWYrdqcF0$5$0$7$4$6(4/bWYeezXrnhenwXndmnwWeqknwqbuejYbgp70$5$0$7$4$6(4/bWWYtmXrfqceYrnxmWyYYacjWq\
lmenwcgp70$5$0$7$4$6(4/dWYeWzyYeqejyYgyejybiafjyZamkmuqXm_narlWnYwrx30$5$0$7$4$6(4/YWWYtWmuZWWzXY\
eZaF0$5$0$7$4$6(4/aWYqsmXWetkjmWhZdmWYglWnWqhtceU0$5$0$7$4$6(4/aWWYdmWrbq_mwWaq_mwagpkWXrdmeWwrhZ\
auwy10$5$0$7$4$6(4/aWWYtWmuZeejYrhqkyWagtezXrZpkmYrfZenwqZgWnwshimWwrhdauwy10$5$0$7$4$6(4/YWXaWjz\
WWcmWw_10$5$0$7$4$6(4/cWYeezXrntmWwZgda_YdiiWzwubaWowagpcWYrhqczXeeqcF0$5$0$7$4$6(4/aWYeuWwrZiejx\
uXammXrv30$5$0$7$4$6(4/bWYcmmwsdmeWwrhZdmWageWzwaaiezYYetkjxy10$U/bWYeezXrfqckXZgpezYrXsejyXWmsWm\
y10$U/aWYqsmwWbqckWagdmmwZgpejmagp70$U/YWYWtmmvZWWzmqbaiF0$U/dWYW~mWuhuunwuhuekafghXvwufa_muqbmkW\
wWedajZatqkF0$U/bWYWtmXufqWkXXeZWjXdgpcmZrfdunwqdayXwrjayXwrv30$U/hWYaazmYetkkYbm~WoaqnlvWaqnhvYw\
jaskXnrfdloduXvfkZbepWzXqbmkWwWedajbeYokuaqhZouweascjwz10$U/bWYYleXqdmeXwqpdWWwXfhuWwaguWjwz10$U/\
dWYeWjyagaWjyXjiWXwqfdyXweemczyYYmcWwXfdqXwXnmkoYqft70$U/aWYadmmqZkeWYqfpkeXqdmWjwz10$U/cWWYtWmuf\
iWkXXeZWjZqlmcYwXfleXwckWXjwz10$5$h1$c5$q5$r5(4/aWWYtmXubqW_YcmlmWwXYpcWwbWo70$5$h1$c5$q5$r5(4/bW\
YWtmXubqWkZdmleiXnfdWjWqjWXF0$5$h1$c5$q5$r5(4/YWYakjWXgdcF0$l1/YWYedmmqXgeWx_10$l1/ZWYeduXvZWWzmq\
XkmWYsjx70$l1/bWXamjXZeuszwwbYejnqbqmzXYguszwaYu_WYXixkjwXgu_mWbixkjYYilWXXsjtcjV0$l1/bWXamjXZits\
knWghajYXitWnWsjt_WXshimWxshpcXXshmmWxshleWxbcamjxrfx70$U/cWYaazwWaqkkYbYokjYZgdtmYqladuYwdeWzWWg\
pkewagq_XarfdXzacgt70$U/cWYYtWnZghazybeW~nXaeZloZeeZdnXqbmkWwWedajbZlq_ewz10$U/aWYqsmWrpdmmwaaqc_\
WWYpkewbcqcnXrx30$5$0$7$4$6(4/kWYqsmXrfpWmwbaqczwcYqkyZZgpcXZrZtunwqhZlYbrneezZagpkXarjyejwrnpfpw\
ccq_nYrfdfowemqczwu~WgzXagtmnwqliejabgpkjyZYheiwXeZeiwk_qcpcrXbgjwy10$5$0$7$4$6(4/gWYeezXagpckZdm\
ZfoXrrqejwuviW_XbglfzXdgpfjwYwqczWagpcWbrftfowbiq_Xarflfnwikqczwy10$5$0$7$4$6(4/fWYaejXYgpckYbmxu\
XarpefjwubWfzarbefzbrfdumwqXiejwccqcoarrifjwaeqknYrftcF0$5$h1$c5$q5$r5(4/YWXetWmuZWWzXYy30$U/ZWYe\
WjyWYlWzmqbaeF0$U/ZWYWtmXufaikXXeZWzmqdaiF0$l1/YWYscuWrnZeWmy10$l1/YWWYdmWXhZqmwy10$5$0$7$4$6(4/Z\
WYmsWyWYleWXqv30$5$0$7$4$6(4/XWYYdmuWZokmU0$5$0$7$4$6(4/ZWYW~mWwZWWjYZy30$5$0$7$4$6(4/ZWcpeuyYche\
uyXdisWntjpmjXpfqaiXWZykzybXhWuWtbqkentZqcjWqXduguYWcujwWhu70$5$0$7$4$6(4/aWYicnombWimxrpdeyXXfis\
Wntjxk_WWedinvYa_sjYsdicnombWimxrx30$5$0$7$4$6(4/XXXqkexWYwcF0$5$0$7$4$6(4/XXXqkuuqXaiiwy10$5$0$7\
$4$6(4/YWchemyWYisWwWbq70$5$0$7$4$6(4/bWYeejyagWtnXagZtmuXeZWjZZu30$5$0$7$4$6(4/bWYeejyacWtnXubau\
nwnfZenwnfluXZrv30$5$0$7$4$6(4/ZWcheentZeyjwudismmXchmjyXYZWjYpbaquxZa_sjU0$5$0$7$4$6(4/YWYukemsn\
ZeWXsZo70$5$0$7$4$6(4/YWYucumnjZdmWYidaF0$l1/ZWYisWxZbismwsZhizmXchueXpbqczwqbYezmqfdyeXrdhuuWpbq\
cjwsXo70$5$0$7$4$6(4/YWYqcuWWWwkjwy10$l1/aWclemvZai_WwrXiezvZeZuyXZclejWXgl_WWYgl_WwqjZaF0$U/XWYg\
dmmqZWiF0$U/XWWYdmmqZaqF2$j1/$i8#0(1/$u6#1#0(2/eWYeejyaYW~WYrjyejyfqW~oZufiWjXqZmcWwhoefjU0$U/YWY\
mceWXepcF0$U/eWYW~WYqhWtnZeeZdXbqpW~muYedWjWnfxuXwhomcXwy10$U/aWYmsmyZeeWzyXWmkewYgq70$U/cWYe~mWa\
edtuXrjmcXyYjqcYwbYoc_mmbm_nxZgdaiXqlysmwqZYsWqlkdejwXXhWwdtXqczmmbWzpxegpkeuYm_vzarfdaiXe~ycjmWz\
30$U/cWWYtmXwhWa_YdeZXknegpWzaXfZteZrnmsYyXXhWktthqkeuYuzwjYrfdaiXuz__mwqZYsWktkhejwXXhWkttZqkiwX\
XhWkttXqkiwXXhWwdtfZaeV0$U/cWYYtmXwhWa_YdeZXknegpWzaXfZteZrnmsYyXXhWqlthqkeuYm_vjYrfdaiXm_z_mwqZY\
sWqlkhejwXXhWqltZqkiwXXhWqltXqkiwXXhWwdtfZaeV0$U/cWWYtmXwhaa_YdeZXknegpWzaXfZteZrnmsYyXXhWqlthqke\
uYm_vjYrfdaiXm_z_mwqZYsWqlkhejwXXhWqltZqkiwXXhWqltXqkiwXXhWwdtfZaeV0$U/cWYYtmXwhaa_YdeZXknegpWzaX\
fZteZrnmsYyXXhWwdthqkeuYe~ujYrfdaiXe~y_mwqZYsWwdkhejwXXhWwdtZqkiwXXhWwdtXqkiwXXhWwdtfZaeV0$U/YWYo\
kWyYYaajzXXhWwdtZqkeuYm_vjWrfdaiXe~ycjmWz30$U/YWWYdeXwdeeewwZYsWqlkhezmmbWzpxXgpkeuYm_vjWrfdaiXe~\
ycjmWz30$U/YWYokWzYYaazyXXhWwdtZqkeuYm_vjWrfdaiXe~ycjmWz30$l1/ZWYeWjzYcaqjwXsZeeuYm_vzWrZYsWqlkZe\
jwXXhWwdtfZaeV0$l1/YWXamzyXaidmmmbWzpxXgdaiXe~ycmwqZYsWqlkpcem_10$l1/ZWYaazuqbe~WXXfpkWyXXhWwdtZq\
keuYm_vjWrfdaiXe~ycjmWz30$l1/ZWYeeewnfhtmWZYoczyXXhWwdtZqkeuYm_vjWrfdaiXe~ycjmWz30$U/YWYaazzWWaaz\
WYYosF0$l1/XWWgduWxZaaiXe~ykmwXXhWwdtXqczmmbWzpxqXYqF0$l1/XWXelWmxZaaiXe~ykmwXXhWwdtXqczmmbWzpxqX\
YqF0$U/XWYklWWXfdeuU0$l1/XWWgduWvZYsWqlkdejuYo_XiXe~ycmwqZYsWqlkpceX_10$l1/XWXedmmqXcmF0$U/YWYokW\
yWYhemmqv30$U/XWXelmmwXhewdmbWzpxXgdaiXe~ycmwqZYsWqlkpkeX_10$U/YWaceznqnZsmqlWhWkttXqkiuY_yZiXuz_\
kmwqXhewdmbmxrxYgpkeuYm_vjwYZq72$j1/$i8#0(1/$u6$1#2|$yf3$1$1#2^$1#1^(3(2/bWYYtmXufqmWwulmeiyZYhei\
wXYpcWweYc_nuqv32$j1/$i8#0(1/$u6$1#2|$yf3$1$1#2^$1#1^(3(2/aWYac_XXnleXYqnhemuqXaczXXZxeiwy12$j1/$\
i8#0(1/$u6#1#0(2/aWYeejyYcqcXyXWmsmYy12$j1/$i8#0(1/$u6#1#0(2/fWYWtmXuhuezZunqWkbhmpfYykoWtnubYpcX\
wZehupwqZyfjwWsqczdjg~WF2$j1/$i8#0(1/$u6#1#0(2/cWYeezwXceezwuhuumwuhyWkXXeqkiwWeqknwqdmenwrfyejU0\
$5$0$7$4$6(4/ZWXetmXvZWWzXaamkF0$5$0$7$4$6(4/YWYWtWmuZacmuqXgWF0$5$0$7$4$6(4/bWYeWjyXeqWjyaiatmWn\
fZWjZaw30$5$0$7$4$6(4/bWYeWjyXeqWjyZgatmWnfZWzZbw30$5$0$7$4$6(4/ZWYalentXq_mXYYusuxqx30$5$0$7$4$6\
(4/aWYmsmyXb_cmwXammjntfdumWaexsuxqx30$5$0$7$4$6(4/ZWYmsmyXb_cmwZYeWjxYlleWXqjt70$5$0$7$4$6(4/ZWY\
eWjxYlZeWXqjdduXvZWWzXYcmWjxYlpsmU0$5$0$7$4$6(4/lWYWtmXefqkXZshtcknegdX_bgumckdlemc_ejavckaepqsob\
shtcbqfghvYxrhd~qevluWzYqfaczXqbaczWqXmsedrZnkbxpiXzowiwukzwqx30$5$0$7$4$6(4/ZWYaduXwncWmwrXYbnwZ\
aukzU0$5$0$7$4$6(4/bWYa~WYahqczyXWqcnXYitkXocgp_WXsht70$5$0$7$4$6(4/eWYqcWXrppeXZshdWvZrftmXxrphi\
mwYXqcjnbiymzwrbgezaaitcjnYgdvXxrjhqmwccukjqegxuXxrft70$5$0$7$4$6(4/bWYqsmXsjZWnurfZemwWeqszXYips\
jmz10$5$0$7$4$6(4/iWecezwYglWjnagtmXxrXqczZWecezwsbqcjaWoqseYrXqszwqrifjwgsqcYWrpqczZYglWjnWgpezY\
eixmzwqfp70$5$0$7$4$6(4/cWYWtmXvfqeiZdgpskXXeZWzXcY~Wowqz30$5$0$7$4$6(4/cWYeejyagmkWzdcWtmWqXqezu\
qjyeiabgpsF0$5$0$7$4$6(4/eWYeWzXsfmknock_kjwqlmczYZi~WjWXamcjYbjyyzwqfpsjmz10$5$0$7$4$6(4/cXXukmw\
WaqczmWilejWagpknwsZYmzWZgqszwWamenwshpcF0$5$0$7$4$6(4/YWWklWmYqdWmwZaqcuU0$5$0$7$4$6(4/dWYW~WYuj\
yWowupuejYudafzuYmqczWdgpcmarfZnnwfeqcF0$5$0$7$4$6(4/cWYW~WYrdqejyaiq_XyeeW~muYedWjWqjyejYy10$5$0\
$7$4$6(4/fWYeejyaguejyeaqWjygequowrlmc_aigdakYndacjXnfdmowqXuezZrfhXpwhu30$5$0$7$4$6(4/aYXqkWXrfl\
ejnWcqkjxZYqsmwy12$1/$tJ$C#0(1(1/$g2$~q2$z2#1#0(2$_2#1#0(2(2$Z3$z2#1#0(2$_2#1#0(2(2$pX1#1#0(2(3/X\
XZdaWwpbqkeWsdhmjnnXismmqhp70$5$0$7$4$6(4/jWcheWXrppWnwbm~WYygku_YygsWlnvYyisWykWXtacupefzfXhZ~qg\
vpWfiwdexWzYqfaczXqbmkWwWelwiXjchmbwz10$5$0$7$4$6(4/cWYisWxYopeXyYgWdoZaeqsjyZaaczWnfZWzacw30$5$0\
$7$4$6(4/bWYeejyYcqcnYrndWWwYguejxWv30$5$0$7$4$6(4/bWYW~WYuhuWkXdgdumwqXiejwZgqcnZrv32$~2/$qT#0(1\
/$X3#1#0(2/bWYW~WYudmWkZdmlmWwXeZWjYeu30$U/ZWYa~mWXfhlWWqZocnXz12$~2/$qT#0(1/$X3#1#0(2/dWYeezXrhp\
WkZbmhWYyYYdWjWagtejZrfZfYYbgxezwy12$~2/$qT#0(1/$X3#1#0(2/eWYeejyaguejyZiWtmarrqcownZqezarrqcjWbg\
dfjbrnqkiwbiafjbrhlWoarrqkjU2$~2/$qT#0(1/$X3#1#0(2/aWYWtmXubqWkXXeZeiwcgm72$~2/$qT#0(1/$X3#1#0(2/\
dWYW~WYuduezZrdaijyfgW~nYegdfjyaYlWjXqZmcWwhgm72$~2/$qT#0(1/$X3#1#0(2/bWYicWyZeWlnmubyezYrZyejwWk\
qczZZgtezZXhp72$~2/$qT#0(1/$X3#1#0(2/aWWYtmXufWakZamleiXqZmcWwdem70$U/YWYedmmqZeuF0$5$0$7$4$6(4/Z\
WYatmXnndWWwaaakF3$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/bWYqsWwXnpmmwbmdenwnXeejwbauejxbeqcF\
0$5$0$7$4$6(4/ZWYeejyYcq_myaYgtmWqXm_mm_10$5$0$7$4$6(4/YWYcdeXvZWejXZgleF0$5$0$7$4$6(4/bWYeejyWeq\
knwnfqejXrdqcnYrZqcF0$5$0$7$4$6(4/gWYeejyagaWzydgWXzygmWdpbupuunwqtm_edrptWXwZehWzWqXmspnlgt70$5$\
0$7$4$6(4/dWYa~WXvhuezXvnyekmdolXYybem_WwYYqcjWhgpcYchgpsXwZlqkF0$5$0$7$4$6(4/eWYW~WYujyWkafm~uYy\
hkWlpZujakXwaelWjXqZmcWwhkm70$5$0$7$4$6(4/XWYZW_mYlZezuXWo70$5$0$7$4$6(4/ZWYac_WZmdeiWqdacXU0$g2$\
3$q3$p3(3/ZWYW~WXnndeiWnfheiYy10$g2$3$q3$p3(3/ZWYac_XYmdeiWnfheiYy10$5$0$7$4$6(4/ZWYusmyYYatuWrbY\
ejwaYpeF0$5$0$7$4$6(4/YYXYmzwaZqkeWrjpcfWrZYejoXgpsjwWv30$5$0$7$4$6(4/WaXoqF0$5$0$7$4$6(4/bWecezw\
WgZW_XYbqkzXrdWdvXrbqcvXrhpymwuboezYrboezwYfqc_XdgZfzuXb_smZrnqkjwXf_kmZrnqsnwcgtcjnWkqcowagpezwn\
fdquxXkqcowagxezwqXyejarfqsnwnf~WYYrh~WouXjqkzwYldcF0$5$0$7$4$6(4/YWYgzyatpdiWxYodWWwmhy~fsctZkXW\
evwy_xqXkmF0$5$0$7$4$6(4/YYZYmzwYZqkumrjpseWrZcijxYZqsjwWv30$5$0$7$4$6(4/YWWctWmvZWWzXYeZiF0$5$0$\
7$4$6(4/ZXXetmWufiWkXXYpcmuqZsmF0$5$0$7$4$6(4/ZWYctmWufiWkXXeZWzYXx30$5$0$7$4$6(4/YWYeyzyYXqsuWrb\
q70$5$0$7$4$6(4/aWYmsmmqdqczuYcakzXnXaczWsfp70$5$0$7$4$6(4/cWYeezwZmteWydcmejyYYWfjwWcqczZegxWF0$\
5$0$7$4$6(4/bWYeejnthlW_YYcqc_WXb_cWXrhpsWZYltkXU0$5$0$7$4$6(4/aWYeumwYltkWXZghyzwqphuWYrhdi_WWeh\
euU0$5$0$7$4$6(4/cXXukmwXnleeyWde~WZrlWdnaXftcnZrpdvXybeiejwYcqczXXgp_WWrf~mnbrhdiF0$5$0$7$4$6(4/\
ZWYusmyYYelWWqXoeF0$5$0$7$4$6(4/YWXadeXvbcejWqXkmeXrft70$5$0$7$4$6(4/fWYW~WYbgZdnXvnaX_bdmdvovYmx\
vovYmxeyYnfpWzXighfjwZwqsowqbyfjwXqqkiwWqqcjdlg~eF0$5$0$7$4$6(4/aWacejXsnleyuaaakjwYbq_WxnpdWWwaY\
dknXnhpsmuz10$5$0$7$4$6(4/ZWaYdWXrZleyuXaakjwYbq_Wxnx30$5$0$7$4$6(4/hWYusmXaitejwciu_XarhxckbXope\
XZslqcjmsvatmWqXmcZYsxq70$5$0$7$4$6(4/cWYusmwZeqkkWcYemzXrfxWnYrft70$5$0$7$4$6(4/YWWYtWmuZacWwZaq\
72$~2/$~3#0(1/$X3$c2#1#0(2$_7#1#0(2(2/ZWYW~mWuZWWjYZu32$~2/$~3#0(1/$X3$c2#1#0(2$_7#1#0(2(2/YWYqku\
WrnZeWXrbm72$~2/$~3#0(1/$X3$c2#1#0(2$_7#1#0(2(2/YWYYdWXrZeezmYgp70$5$0$7$4$6(4/gWYqsmXaitkjWbgduW\
Yshtk_ZZmqckbemhapwbqqkzYudeqWYrhqkpwdgtcjnYeqknwjgZfzwnfhiWYrhqkpwdgtcjnXeqknwjgZfzwnfZWnwbg~ejw\
WeqknwegdcjYbghipwig~WYxrhpeowbkWnzwrx30$5$0$7$4$6(4/bWYqsmXaitkjWYgduWYshtkF0$5$0$7$4$6(4/hWYqse\
XrdqcnYshtsnydmmkoyYcqseYrtqsnZshtkoyZeqsuYrxq_Xasht_WYrbsejZrlWnzwrdmejnbgpfzZeitkjwvdeWzWqXmcnY\
rbwejdrnanzwrvq70$5$0$7$4$6(4/eWYeWjyYXmezYrjq_nwrbYWnwbgxejarhdcjYbghqnwXg~WYxrhpenwYjqsmwdmukzw\
agqseZrdq_XashtczU0$U/ZWYmsWzWamkewXcu70$U/aWYW~mWuhiekXnZacjWqZosnYz10$U/aWYmsWzZealWWqbmsewZgq7\
0$5$0$7$4$6(4/aWYalmXuhmekXXYpcWwceq70$5$0$7$4$6(4/bWYcezmYgpkkYbgda_WWeqkiwYYsmzXrhimXYrftczU0$5\
$0$7$4$6(4/eWYeejwXducnWYgpkzXbiyejwrfddmWYcqczmaitmmXrftcXZdmqcjmZgpkjwz10$5$0$7$4$6(4/bWYcezmYg\
pkkWXeqejwYeqejwZet70$5$0$7$4$6(4/bWYeejyagiejyZeq_mmrn~enwaYokuwudeeiwXeZeiwXfpuXV0$5$0$7$4$6(4/\
cWYa~WYbgZ~XoujyezXXfdijyZamkmuqXmsewcoqeexqz30$5$0$7$4$6(4/bWYaajzZamejyZgq_mmrn~WfyZaaczWnfZWzo\
qnmmgxqju70$5$0$7$4$6(4/aWYYtmXXeZlnmubaWjWagpcXZrhaazmrv30$5$0$7$4$6(4/XWYYdfWrfcejoy10$l1/YWWYd\
WXrZeejmy10$l1/YWYYtmmuZWmmwqbiezmy12$~2/$~3#0(1/$X3#1$c3#1#0(2(2/gWYW~mWuhuezZunmWkbhmpXYyk_Wdqb\
ulasnuqhmcXwZWrcjXmgpkmbrfZuowqzWgjby12$~2/$~3#0(1/$X3#1$c3#1#0(2(2/bWYqsmwZmpeXyXWmsmXrfqsXU2$~2\
/$~3#0(1/$X3#1$c3#1#0(2(2/bWYeejyWeqknwnfeezYZgtcnYrZqcF0$l1/YWYYtmmuZWeiwYcm70$5$0$7$4$6(4/cWYee\
jyagWtXXunue_XYedWjWqpqmnwz10$5$0$7$4$6(4/ZWYeezyWbalWWrdeezXZeqkzU0$5$0$7$4$6(4/cWYidWXZehanwbgZ\
lXZrhqunwrpxuiXegle_XYehimwqbYejwceq70$l1/ZWYWdmXYiduWxqXo70$U/cWYqsmXrrdenwXaqckYdgpenwubaWjWnfd\
azXdgtWow_10$U/aWYqcWXrnlWXyXWeejwYcqsmYrv30$l1/ZWYaazuuXieWwXflmWxy10$5$h1$c5$q5$r5(4/ZWYemjyXWY\
lmuWelWXU0$5$h1$c5$q5$r5(4/eWYW~WYuduWkZemhnXyigWlnuaeleiwYedWjWnfpfZxhqucF0$5$h1$c5$q5$r5(4/gWWY\
tmXuhuWkaaiuckZgmdXZyksWdqZulasXwbYpcXwZeheiwXeZeiwmYvspdsv30$5$h1$c5$q5$r5(4/dWYqsWyXeqkXyakW~na\
udeeiwXeZeiwagymzwfqucF0$5$h1$c5$q5$r5(4/dWYqsWyXeqkXyckWlXaufefjYbkukjyacacjXnfdWjWqhifjmy10$5$h\
1$c5$q5$r5(4/aWYWtmXaiZlWWqbmeXxy10$U/caXqkmwaXqsmXrhddvWrdqcnwbecezXrjqczyXWmkewabq_mwcegejYrlqc\
zU0$U/baXqkmwaXqkmwYgddWYqZocvWrbqknvWgpWvWrbq_mwqx30$U/cWYW~WXvZacWwahuezZrhpkewaaminwcg~ejwz10$\
U/ZWYW~WXvZacWwXfpmmU0$U/YXXWWzmqZmkewWeZWzmqfYezWqdokF0$U/bWYWtWXWZkWznqXYaznqhdajwXfdazwXftcXzc\
YoWjyYYmchXZgtcznYcq_nwrflqmZrfqkjwibmezwqdYWnwagtcjnqdiWuZZfZaewZftkewqZokewrZokjZz10$5$0$7$4$6(\
4/cWYeWjzaaWtXYuniW_XYYpkmuqXmkoZeex70$5$0$7$4$6(4/YWYqcuzXWammwWx30$5$0$7$4$6(4/cWcheWXqdhm_Xpbm\
uiXudisWZpbWdYYbgZdnvYmymzvYmpuWwYehimwnfZeiwfchmuaegtsjapbmkovYagfjwechWjV0$5$0$7$4$6(4/bWXaejzZ\
chmmvYmtuiXYchW_ZpbiWXxpbWtuXrbaczWnfZWjapbyuiXcchWjV0$5$0$7$4$6(4/bWYW~WYuhemXwvbaWjWqhmuXwz10$5\
$0$7$4$6(4/aWYW~WXaedlmuWepmmYqx30$5$0$7$4$6(4/aWYusmwZaukmwsXamzXrdemjWrjp70$U/aWYe~mmqbqcXXrpdW\
WwXfhuWYrfdazYZgt70$5$h1$c5$q5$r5(4/ZWYW~WXuZacWwaam70$l1/YWYWdmuXYheiU0$l1/bWYemjyZeW~WZubaeiwWe\
luXZsv30$5$0$7$4$6(4/dWYW~WYYeZtXXdeZloYdiZ~muYedeiwWehvnYqhaXjxy10$5$0$7$4$6(4/aWYeejyYcqcnXrndW\
WwYeqejU4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2\
#1#0(4/aWYe~WXqXYlXXqXYtmWqXaczYcy34$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3\
#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/bWYemzXrntmmuZYxcnwuZWWjZYeZaF0$U/YWYicWyWYaaF0$5$0$7$4$6(4/bWY\
eezyYcqsWYbgtk_WWehumYrjqkF0$5$0$7$4$6(4/YWYukWwWw30$5$0$7$4$6(4/bWYeezXagpckXZgpenwqbWajyXWmceXq\
dm70$g2$3$q3$p3(3/ZWchemvYeda_XYchemvYiZlmuWepmuXpbqkexy10$g2$3$q3$p3(3/YWYYtmmondWmuqbiWF0$g2$3$\
q3$p3(3/ZWWYtWmufeWkXnZmcmuqfqWF0$g2$3$q3$p3(3/bWYeqmwZgtkiybaac_WYXmezYrhdcjXcaoezYrhp70$5$0$7$4\
$6(4/fWYeezXagxckZYgqcnXrfZ~WZrhmejwemmcewufqejZdgxcemsnluowYuqczWigpcmbrfpfowheqcjcggpnowqXocF0$\
5$0$7$4$6(4/XWYhamwqXm70$5$0$7$4$6(4/cWYeejyaYaWjycgWteXrZmcWwekmcYYbgpenwqfp70$g2$3$q3$p3(3/XWWY\
dmWWv30$5$0$7$4$6(4/bWYWtmXagtezyXWmsWYbgxezU0$5$0$7$4$6(4/bWYeejyYcqcnYrdqk_WWeheXZrfqkF0$5$0$7$\
4$6(4/bWYqsmwWcqsmwvhammwuZWWnwqjmejXbgpezU0$g2$3$q3$p3(3/ZWYusmwWbqc_mYlZezWYilejntXo70$g2$3$q3$\
p3(3/aWYW~WXuZqezuWgqcjYYitejmbgp70$g2$3$q3$p3(3/XWZZejmy10$g2$3$q3$p3(3/YYXaWjnthZeWwy10$5$0$7$4\
$6(4/bWYqsmWrnpeWXrnxeXybeqcXyZamkWwWeZfXU0$5$0$7$4$6(4/bWYskmwXZqc_XagqckZXnxuWyZaqejwXgq_nwqXqe\
jwcgqkXU0$5$0$7$4$6(4/YWYskumrnZmmwXYssmwXbqcF0$5$0$7$4$6(4/WXXoceyXXhWwdtXqkeuYm_vjwWXw70$U/YWXe\
leuYm_vjWrXhuvdmbWzpxXgpkeuYm_vjwYYeWjV0$U/aWYW~mWufqWkXnZacjWqfuWF0$U/bWYW~WYrdWtXXufqmnwudeWzWq\
XmcYZy10$U/YWYYdWXrbaejXy12$WF/$vg1#0(1/$ak1#1$hY3#1#0(2(2/bWYW~WYrZY~WYcgZtWZrZdunwnfZmnwnf~mnXr\
v30$U/ZWYidWXZYmk_mmbWzpxXgdaiXe~ycmwqXhuvdmbWzpxagpkeuYm_vjwWfu70$l1/ZWYqsmWrnZemXsbqceU0$l1/XWY\
YdmuXYdiiU0$l1/YWYdeizWYosmW_10$l1/ZWYeWjyWYimWwy10$l1/ZWYWdmXrZhumwZYqsjmy10$l1/cWWYtWmufWakZZmZ\
fXygkWlXYqdmsWwXeZWjbfYlnjU0$l1/aWYWtmXnfuc_WWehWnubip70$l1/aWYasWwudeeiwYYpmjyXWmsmXnhucF0$l1/aW\
YW~WYnfpeiXsndWWwagaczYnbucF0$l1/ZWYYtmmnndWWwZeacjYnbucF0$l1/ZWYcckXXndWWwZeacjYnbucF0$l1/ZWWYtm\
XnfleimsndWWwZeacjYnbucF0$l1/YWYacjmXYpckWXaacjXnXwcF0$l1/XWXadmmqXceew_10$5$0$7$4$6(4/bWYW~WYujq\
W_XdmleiXnfdWjWqhuWF0$U/aWYmsWyXeWlWWnftuWwau30$5$0$7$4$6(4/ZWYaWzyZaeWjyXWacjXaw30$5$0$7$4$6(4/X\
WXateWrXceWwz10$5$0$7$4$6(4/aWYeWzyYcmcXYqpdWWwYgqWzU0$5$0$7$4$6(4/fWYW~WYbgxunwsn~WowdWsckbZguc_\
ZegZapwufieiwYedWjWnfpnXU0$l1/aWYWlmXvfqWkXnZmcWwXfpmnU0$U/ZWYeWjyYWYlWWqbmWF0$U/aWYeejyaaiejyXYZ\
WzYYu30$U/aWWYtmWZeqcjyXWm_WYbgp70$U/ZWYqsmWrnZmmWrbiejU0$U/ZWYmcWXqrZeewYcu70$U/aWYcWjXrndqWwZgp\
W_WWeheXU0$U/aWYaajXrnpuWyXYZWjWZgpkuXqhqsWU0$U/XWWYlmmuZacWwWZo70$U/aWYaazwYopeWXrflW_WWYpkewYgq\
70$U/XWaYleuYWzxjWrZZsmd~WhWqltZqczmmbWzpxqXcmF2$~2/$qT#0(1/$X3#1#0(2/ZWWYtmXufWakXnZmcWwacm70$5$\
0$7$4$6(4/ZWYqkeyXceduXwbakWWrfdiXYrz30$5$0$7$4$6(4/bWYusmXrnlWnwbodWWwYcusnU0$5$0$7$4$6(4/ZWYqsm\
yWaaezXz10$5$0$7$4$6(4/bWYeejyYcqcnYrZok_WWeheXZrZokF0$5$0$7$4$6(4/eWYeejyagWtXXufqejafgdazYrnlvn\
yacmsWwXeZWjcgsqkewdgt70$5$0$7$4$6(4/cWYeejyaYqWjycYYtWarZWfjwWmqcjZegpenwXfZfjU0$5$0$7$4$6(4/ZWY\
qcuWrnZyWzXWmsmXrfq70$5$0$7$4$6(4/eWYeezuZgZlXZXeZ~XafglWnwnjtezyYYmcWwdoennwrx30$5$0$7$4$6(4/cWY\
qsmXrfqejwvXeemwZeqkXZrZxkF0$5$0$7$4$6(4/dWYeejyagqkmydmqcXyYYmcWYrZpsnZrfWfowrx30$5$0$7$4$6(4/cW\
YqsWyZeWtWZrbiejycma~WXqZmcWwamqkoU0$5$0$7$4$6(4/dWYeumwYfqkXZqhtkzyWYiWnwYasejZdetkzwz10$5$0$7$4\
$6(4/eWYeumwYfqkXZqhtkjyeYalWWqpiWnYrbwezZeetkzwz10$5$0$7$4$6(4/YbXatmmvZiamwqbo_WXZilmjV0$5$0$7$\
4$6(4/YbXatmmvZWWjoqXguWx_10$5$0$7$4$6(4/XWWYdmuWXwkmU0$5$0$7$4$6(4/ZWYemzmsntqmyaYctmuXeZWznqXYq\
zXz10$5$0$7$4$6(4/ZWWYdWXrZleWxYglmmwy12$1/$tJ$C#0(1(1/$g2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2$pX1#1#\
0(2(3/YWWcejyWYWaF2$~2/$~3#0(1/$X3#1$c3#1#0(2(2/ZWYeejyXcWlmuWelWnwXfqcF0$5$0$7$4$6(4/ZWYeejyXcal\
muWelWnwXfqkF2$1/$tJ$C#0(1(1/$g2$h2#1#0(2$~E$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2$wA$f1#1#0(2$a3$f1#1#\
0(2$s2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2(2(2$g3$u4$w4#1#0(2(5$hD$f1#1#0(2$s2$f1#1#0(2$Z3$z2#1#0(2$_\
2#1#0(2(2(2$g3$u4$w4#1#0(2(5$gF$f1#1#0(2$iF#1#0(2(2$zC$f1#1#0(2$a3$f1#1#0(2$s2$f1#1#0(2$Z3$z2#1#0\
(2$_2#1#0(2(2(2(2$g3$u4$w4#1#0(2(5(6$uH#1#0(2(3/bWYqcWXYgtkyXrjZemwYcqcjybcWlWWbgdcjXZeismubgxkjX\
Zgxenwqv32$1/$tJ$C#0(1(1/$g2$h2#1#0(2$~E$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2$wA$f1#1#0(2$a3$f1#1#0(2$\
s2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2(2(2$g3$u4$w4#1#0(2(5$hD$f1#1#0(2$s2$f1#1#0(2$Z3$z2#1#0(2$_2#1#\
0(2(2(2$g3$u4$w4#1#0(2(5$gF$f1#1#0(2$iF#1#0(2(2$zC$f1#1#0(2$a3$f1#1#0(2$s2$f1#1#0(2$Z3$z2#1#0(2$_\
2#1#0(2(2(2(2$g3$u4$w4#1#0(2(5(6$uH#1#0(2(3/aWYqcmwWmZumwYeqsmWXgtkyXrjhWnwXcqcjU0$5$0$7$4$6(4/cW\
YakjXrXaeywZeqkzYrnpmmurjqkWYbgtsmurjqc_WnXmknXnh~ejXZYtcnwy10$5$0$7$4$6(4/bWYeezwXmZWnwbghWnurhq\
kWXZgtcnurhqcF0$5$0$7$4$6(4/YWa_kmyWZeyzyXaYejwWdemuxqx30$5$0$7$4$6(4/YWa_kmyWWgeWntjt70$5$0$7$4$\
6(4/aWXadumYihyzXrrdyWxYlpezYvbaejXWgpceZZgt70$5$0$7$4$6(4/fWYcmjntbqkzXagdlmmYihyjZrh~WowvbefjXX\
dusuxdemkzwvbaWjWqdifzaggxunwqx30$5$0$7$4$6(4/cWYcmjntbiWzwvXsm_ZYohemwXWqczZeg~eeYsb_kXZqhtkF0$5\
$0$7$4$6(4/cWXaezyWdmezyckqsXmrnheWwWe~Wowbiq_WYrft70$5$0$7$4$6(4/aWYeejyaaqkeyXgqkiWagdcjYbaqcF0\
$5$0$7$4$6(4/aWYWtmXaidlWWqbmeXxz10$5$0$7$4$6(4/aWYatmXvZWWzYaitmWxz10$5$0$7$4$6(4/ZWXetmXwZWejma\
cusmw_10$5$0$7$4$6(4/YWYedmWY_30$5$0$7$4$6(4/bWYeuWxrntemyXWmsnXagukzU0$5$0$7$4$6(4/aWXamjXrrZaXz\
XWqceXZipezYrx30$5$0$7$4$6(4/bWYe~WYrZYduYwfimzYrfimzZrplmmwnZWejwbeukXYsnq_nwz10$5$0$7$4$6(4/aWY\
e~WYvZWezXYipezXYitezU0$5$0$7$4$6(4/bWYW~mWuhimXxvbakmuqXmsnYdit70$5$0$7$4$6(4/aWYa~WYvZWWjYbilmW\
xz10$5$0$7$4$6(4/aWYucmWsbq_mwvXaeWXsdqcnwsbq70$5$0$7$4$6(4/aWYa~WYudqekXXYpcWwZgq70$5$0$7$4$6(4/\
YWYYtmmwZacWwZau73$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/aWYusmXsXemzWZixc\
jU0$5$0$7$4$6(4/cWYe~WYrZoejyaYhezmnbqc_mbi~ejmdgZlnufkukiyacmsmuqZgyzWrZpcmuqXgiebrlWfjxrZ_mzarf\
hyjxdYtejV0$5$0$7$4$6(4/YWYYdWXrZdeiXrZcsmwy10$5$0$7$4$6(4/YWYYdWXrZdiWxYgZqmwy10$5$0$7$4$6(4/YXX\
qkuWrjZeWxy10$5$0$7$4$6(4/fWYqseXXgtkuXsfqcjntjleyYrp~WYyggafjygeqkeyZYgyjXegtezwnfdquxXmqknwrfde\
nwfgpkentXWfzZrhpkentXWfzwnfZeowdgpcXncghXZxegpsuxshqcpufgtezU0$5$0$7$4$6(4/YWYadmmqZeeew_10$5$0$\
7$4$6(4/aWYaijyZeWlXXubaWjWqhmWF0$5$0$7$4$6(4/cWYeezyagiezydaqWzyYYmcWweeyWzYrx30$5$0$7$4$6(4/fWY\
eejyaYW~WYrduuXxeoevfwrftkjyYYmcWwceyWYxfqivfwrftkjU0$5$0$7$4$6(4/bWYemzwZem_fwrXamWxZeyajwrhp70$\
5$0$7$4$6(4/lWYeejyaayijyckWXjygsmnzZrnxvZynaXdZeoeZtqZuhjXkatgdgjatghgzuqlygzerf~urwogdcjZtgdgjw\
ckrsqwnfturwqfygzerfpurwogdczXtgdgjwZkrsqwnfhurwngpsmhrbrkiwXkrkqwqZygjfrZpcmhrZrcjWtghgzuqlXgzhn\
avsZbhkokjwrhp70$5$0$7$4$6(4/cWYemjyXeqezmsptmnwdYokkXnZmcWwagWXzU0$5$0$7$4$6(4/ZWYammwqpZemXXfhe\
zU0$5$0$7$4$6(4/YWXedWXXYpsmU0$l1/XXXaqjW_10$U/YWYikWyWYeWF0$5$0$7$4$6(4/ZWYadeXwfeymwYiZtmWqXacj\
mby30$5$0$7$4$6(4/bWYeezwZgZWnwuXaumwYgpezWbgp70$5$0$7$4$6(4/bWYqkepYgx_mwrZwqmwsfqckWYYwymwsfqkm\
wrZwymwshqcF0$5$0$7$4$6(4/eWXateXrduseXrroejYshxknYcfqkjxvlaqvYrjZfzarhdqvYrjhejycmqsowfgxumwudee\
jnXgqkjwXiqkiwXmqkiwcXqezwnfxaWZrhdczbfghfjnbgdqwZrjtsXxrbsezZfglfjbrhpcoaXj_ejxgglfzwrx30$5$0$7$\
4$6(4/YWXadWnYgdmjnYgt70$5$0$7$4$6(4/XWXe~eWrjcejrXgdmzU0$5$0$7$4$6(4/XWXetfWrXwimwz10$5$0$7$4$6(\
4/jWYeejwZeukXZrhddoasZevYxigpcnYsjyezwsnxfoyiwuspwagqk_XYedWjWqXnfF2$j1/$i8#0(1/$u6#1#0(2/hWYeez\
Xagxknwccq_nWrjZfjwureumwagqsjyimqezaZgxckXXmqkiwWsqkiwZuWfzchgpcF2$j1/$i8#0(1/$u6#1#0(2/cWYdmmwZ\
eqszwWYdijyWYaumwcgqsjXrbuejYXgxknwqv32$j1/$i8#0(1/$u6#1#0(2/cWYdmmwZeqszwWYdijyWYuumwXgqsjYrbaej\
Ycgx_mwqv30$5$0$7$4$6(4/cWWwkWXrbiejmrjxcnYspZeWXZgxkXZsx30$5$0$7$4$6(4/YWYWqzwWYqcF0$5$0$7$4$6(4\
/bWWYtmXYboezwsbsejxvjeWknYgdkWwYXqkiwagmqnwsx30$U/bWYeejyYeqsmXrphmnyYYdWjWqZocXZrlq70$U/WmhWmgg\
tgWcXWwouiewmhWWXlzhq70$l1/WmhWWXlzhaayYWeuh~Yz10$5$0$7$4$6(4/aWcdfWyZea~WYvbaWjWqdikYZz10$l1/Wmj\
aWxtvyXXyYWeuh~YfhZsXWmyhWraz10$5$0$7$4$6(4/dWYeejwWcmenwrjddmWYkm_mwqZmeXZrhx_nXrft70$5$0$7$4$6(\
4/cWXatmXrbmezycaa_mwubaejWcgpcoZcgpcoXagqkjxz10$5$0$7$4$6(4/YWYWtWmuZWWjnYbucF0$5$0$7$4$6(4/ZWXY\
ejwXaWejwqZeWmwqv30$5$0$7$4$6(4/eWYW~WYrbWtnZrnW~maunafjZhgZdnuZeheiwXeZWzZeg~Wpwy10$5$0$7$4$6(4/\
aWYeejyWeqkyXYeqkzWagp70$U/aWYeejyXeeezyXYZWzmqdmezXbgt70$U/aWYW~WXXfZlXYubaeiwWYpkewZiu70$U/aWYW\
~WYudmWkXXeZWzXXfxeewy10$U/ZWYetmXXedleuYm_vzWrZYsWqlkZejwmbyyZuYm_vjYrfdaiXe~ycjmay30$U/ZWYatmXX\
fhlWWqZosWYz10$5$0$7$4$6(4/ZWWYtmXudeWkXXYpcWwbWo70$5$0$7$4$6(4/dWYisWXZYokzwvhamjXpbuezyeeqeewrl\
mckXXeZWnwagdczZacheowz10$5$0$7$4$6(4/bWYW~WYXgZlXZrZYtmWdgpcmXrf~enwau30$5$0$7$4$6(4/ZWXedeXvXoe\
kXYZeezwqfYmmwrfluWnaghajobgpkzU0$5$0$7$4$6(4/bWYeezXrplenvYmleeyYYuejwWiqknwqdyuiXcgt70$l1/WXZsk\
eU0$5$0$7$4$6(4/XWchWuvYmZemvYWo70$g2$3$q3$p3(3/YWYqkuWrnZeWXrbm70$g2$3$q3$p3(3/YWYYdWXrZeezmYgp7\
0$U/ZWYmsmyWamkewXcq70$U/ZWYmsmyWYmkewYcq70$5$0$7$4$6(4/cWYqcWXrflWnwqXqezXagpkkWXaqcXnthqczWZgpm\
uxbgpczWcgpenwqx30$5$0$7$4$6(4/cWYeWjyWeqkiYYgpumwqhuejwaYqkXZrft70$5$0$7$4$6(4/bWWYtmWZeqczyagqs\
nYrpheWwWepuXZrx30$5$0$7$4$6(4/bWYa~WYbgZlXZrdaijyYYacjWnflenU2$~2/$~3#0(1/$X3#1$c3#1#0(2(2/XWYYd\
mmXgdaF0$5$0$7$4$6(4/aWYa~mWvdienwvbaWjWqhmmnwz10$5$0$7$4$6(4/aWYqcWXZetckWXaqkmXrZmejwy10$U/bYXs\
cWwWZeWjwufqWjmYcmcjyXWacjnWhhWzYcep70$X3$yO$2$dB(2$XE$2$2$xD$XC(4(2/YWYWtmmuZWWjXXv30$U/bYXqkWwY\
cmckWYZqsuYrZosWwqbsezmqdmcXwy10$U/YYXaWzmqhhamwXfhimwXfpcF0$U/dYXqkWwYcmckYYhqkewqjWlWWqbYnXwXfh\
WzwZehaowXfpWzZqv30$l1/aWYeezwZgZeWXZgtkjU0$X3$yO$2$dB(2$XE$2$2$xD$XC(4(2/aWYeezwZgZeWXZgtkjU0$l1\
/aWYqsmwZgZeWXZgtkjU0$X3$yO$2$dB(2$XE$2$2$xD$XC(4(2/bWYqsmwZeaezwYgZdmWYglejYbaiezwrv30$X3$yO$2$d\
B(2$XE$2$2$xD$XC(4(2/fWYeejyagW~mZuhuW_agmpWpwjglWpwjglfjwYuqkpwdgpkWcrxq_owqXmfzcrlqczYigtfzbfuq\
kzcrv32$j1/$i8#0(1/$u6#1#0(2/cWYW~WYujmmWwujmWjaudeWzWqXmcoay12$j1/$i8#0(1/$u6#1#0(2/YWYaejyXYYlm\
uWelumwXv32$j1/$i8#0(1/$u6#1#0(2/dWYqsWyaYqejydWYlnaufWfjYbgZdnXqbmkWwWehXYwhu32$j1/$i8#0(1/$u6#1\
#0(2/XWWsceU0$l1/aWYeejyaYW~WYrZoejyYYmcWwcgm72$j1/$i8#0(1/$u6#1#0(2/dWYqsWyaWYtXXdgZlnaufafjYbgZ\
dnXqbmkWwWedXYwhu32$j1/$i8#0(1/$u6#1#0(2/bWWYtmXuhuW_YdeZa_XnbmkWwWetuXwau32$j1/$i8#0(1/$u6#1#0(2\
/aWYeejyYcqsWmrntWeyYYmcWwccmceU2$j1/$i8#0(1/$u6#1#0(2/YWWYtWmuZWWzXYeZaF2$j1/$i8#0(1/$u6#1#0(2/i\
WYqsWyagqsXyamWdYbuvmepwuhufzYcgZdqangZtYfrrifjylymceyekmsXwbepWzXqbmkWwWelgawWv32$j1/$i8#0(1/$u6\
#1#0(2/cWYeejyaguejyckq_WYrfZakXXeZWjZZeZaF2$j1/$i8#0(1/$u6#1#0(2/aWWYtmXagZdnYrfWijyYYmcWwacmceU\
0$l1/bYXqsewXamckWnboeymsZukXwrbmseYbit_WwqXo70$l1/dYXqkWwYbq_WwqXYlXZYZqcjXqn~WYnagpkXwubaWjWqla\
XF0$l1/ZWWYtmXrXYlWWnfhuWYrv30$5$0$7$4$6(4/aXXukmwXXucuwudaiWxYgdWnwqpdWWwaaqezU0$l1/cWYqsmXqZqk_\
XaehezYvba_mwdoheWwWedazZnnq70$l1/bWYmsmwZoteWXqdqk_WWedajZbw30$l1/YWXateWrZosmWrbaejnXgpkF0$l1/X\
WXadmmqZeimwz10$l1/YWXaezyYagezyXWmkewZaiejnZgpkF0$l1/dWYWejnWgpkkXZgpWzWvjyWkYbgpenwcedtYauruunw\
vhmWzXqbmkWwWedajcdiqseZrft70$l1/aWYqcmWrbcejwvdammwvhmWkXXeZWzmqjiWnwYfqczU0$l1/cWYWejnWgpkkXZgp\
WzWvhiWnwbedtnZrjaizyfkWfjyacmsWwXeZWzmqruenwYhqczU0$l1/bWYatWnYgddnYZgd~nYZed~WXqZmcWwXfZvnYrbse\
jwz10$U/YWXedeXwZYsWqlkdezmmbWzpxWgpciX~yZsWqlkhumwrfdaiXe~ykWWrhpkeuYm_vjwWfgezXrz30$l1/aWYa~WXu\
heekXXYpcWwXfxenU0$l1/aWYW~WYudqWkXnZmcmuqhiWF0$l1/aWYW~WYuZWWjYYetuWwy10$l1/aWYqsmXrfZi_WYgdeuwu\
fqejYXZtckXXYpcmuqZo_mYz10$l1/aWYqsmXrfZi_WYgdeuurnpenwaYsckXXYpcmuqZoknXz10$l1/ZWYqcmmnhZlmXrZai\
jyXWmsmXrbmejwWv30$l1/YWYckiyWaqsmWrbaijU0$l1/ZWYqcmmrndumwXYckjyXWmsmXrbmejwWv30$l1/YWYYdWXrbaej\
XXhp70$5$h1$c5$q5$r5(4/YWYqkWWrjZaF0$U/bWYW~WYuheWkYdmlmWwXeZWjZeu30$U/aWYeejyYcqcXyXWmsmYy10$U/b\
WYokmwYmpmWycaaajyYYyejwWeqczZcgtWF0$5$0$7$4$6(4/cWWYtmXuZqejWcgpsnXrheejwdexWnwdep70$5$0$7$4$6(4\
/gWYW~WYujyW_agmdXZyiyW~nas~unjycgacjYqdacjXqZacjWqlanzchip70$5$0$7$4$6(4/dWYeezXqntmWZrfmc_Xaglu\
nwvlaf_XYYpkWwWepmoU0$5$0$7$4$6(4/eWYeezXqntmWZrfmckZeopenwamqkkbhopumuqbmkWwWetWpU0$5$0$7$4$6(4/\
ZWWctmXvZWejXaghumwz10$5$0$7$4$6(4/ZWWkdWXZodWmwYeqsmXrx30$5$0$7$4$6(4/fWYeezXagpkXwuleWowceZ~WYr\
huejwdeleowdedlobvdeeiwXeZWjYiw30$5$0$7$4$6(4/dWYaduXvheekmdmlmmwYYqcjWfgdcjZdgdXowqrmsnYrrmkF0$5\
$0$7$4$6(4/hWXetmXagtWjydeWfzaggpsXwuXkn_ccyq_YYrfZXjyWladpasjqcqaszqkkZbgdsXYrflenwqdeezuqZWejwi\
mu_nwmmu_pwz10$5$0$7$4$6(4/ZWYucuyYcalWWqbmeF0$5$0$7$4$6(4/bWYusmwZYucnwvfemzYrXclWWqbimjYrXoezU0\
$5$0$7$4$6(4/ZWXetmXvZWezXaihejmz10$5$0$7$4$6(4/ZWYusmWspZemXz10$5$0$7$4$6(4/aWYe~WYvZWejXZitejXZ\
ipezU0$5$0$7$4$6(4/aWYa~WYvZWezXYipezXYitezU0$U/ZWWYtmWuZWWzXWfqcF0$U/fWYW~WYujyWkZfmtuYyjsmXjyhy\
WtnubYpcXwZYpsmuqZmcWwhoyWjU0$5$0$7$4$6(4/YWYqcWyWaaezWy10$l1/XWWklWWXfdWuU0$l1/XWXilWWXfZimU0$l1\
/XWWgdWnqXceyU0$l1/YWWcdeXvZWezmqbiejmz10$l1/YWYqcmmrnZeWXrZm70$5$0$7$4$6(4/ZWYmsWyWbelWWqbmmF0$5\
$0$7$4$6(4/XWXedmmqXceew_10$5$0$7$4$6(4/YXXakkmYqdWWwYYo_WV0$5$0$7$4$6(4/XWYdqkWWZaajV0$5$0$7$4$6\
(4/XXXasjWXfp70$X3$~V$h1$c5$q5$r5$h1$a3$h1$fG(2$Y6$h1$nP$eP(3$mP$h1$a3$h1$fG(2$q5$r5(4(8$c3$~V$h1\
$c5$q5$r5$h1$a3$h1$fG(2$Y6$h1$nP$eP(3$mP$h1$a3$h1$fG(2$q5$r5(4(8$ym1$h1$c5$q5$r5$h1$c5$Y6$h1$nP$e\
P(3$mP$h1$a3$h1$fG(2$q5$r5(4(8(2(2/aWYeWjyaceWjyXYZWzYYu30$5$0$7$4$6(4/YWYeyjzWYemuxqbu70$5$0$7$4\
$6(4/YWa_kyWwXWqmWYlpsF0$5$0$7$4$6(4/YWYucemsnZeWXsXo70$5$0$7$4$6(4/XWWYdmWXfdaF0$5$0$7$4$6(4/ZWY\
edmXYileWx_10$5$0$7$4$6(4/XWYZiiyWYaceU0$5$0$7$4$6(4/cWctemvbmlmmvbWhWvWtptmXybmWdoauZYsWoXkpezuZ\
ehWzWnfZWjabctWiXaZykF0$5$0$7$4$6(4/YWchemvYedakWYchWzWpbaiF0$5$0$7$4$6(4/WXZYajU0$5$0$7$4$6(4/bW\
YeejyXfqejwYcqc_WnXmkuYcgpsWU0$5$0$7$4$6(4/YWYdmkWWbaWjV0$5$0$7$4$6(4/ZWYqkeyWYdyWXrfduWwYgp70$l1\
/ZmZeYmwXchueWpbqczwYclWjXpdiamwXel_mnWgdmzvZepsjmy10$5$0$7$4$6(4/XXXqcWmqv30$l1/bWYismwXghWmXpbq\
szXrfdaWYpdiuyXqhpczmWei_mwYcqcjWXclejwqjZaF0$l1/ZWYlsmnqZeejwYYqcmvYcocjxWv30$U/ZWchmuWrdhWjXpbW\
denYglsWzXYYsWqlkZejwmbyyZuYqluzXZgtczmmbWzpxqbisWYpbu70$U/XYXq_iXaXismwy10$U/ZWYqsWyYXqkinZghqmw\
Xgp70$U/ZWchemvYghuiXuXammwpbiuiXy10$U/bWYWWzwYchW_WachW_XYexuiXubaunwdgdcjWZgdcjZpbyuiXrhisWU0$U\
/aWYmsmvYmhWnvYmdWWwYakejwachenvYep70$5$0$7$4$6(4/ZWYqsmyWYokWXrZkWzU0$5$0$7$4$6(4/dWYeezyaguejyZ\
iaduYvjaqYwfgdduawhmeiwZaqczWWgpcXcrZpsnmiedfzU0$U/bWYW~WYubqWkYdmleiXnfdWjWnfdajacw32$j1/$xG#0(1\
/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/ZWYeejyYcqsWmrndWWwYWo72$q4/$gM#0(1/$jG$1#2|$au9$1$1#2^$\
1#1^(3(2/aWYW~WYudqWkXXYpcWwZgm74$1/$j1/$tJ$C#1(1(1/$i8#1(1/$u6$wx2#3#2(2$xx2#3#2#0#1(4(2/bWYeejy\
XeWtnXubakWwWgqczZbgxWF0$l1/ZWYqsWwWnZumWnbqcF0$l1/ZWYasmwudakWzXWmkewZeqcXV0$l1/YWYqkWzWYokWXrZg\
ejV0$l1/YWXaejzWYoceXrZeejV0$l1/WXZcyV0$U/ZWYmsWzZaaWzzXYYsWqlkdezmmbWzpxWgpkeuYm_vjwWXw70$U/XWWq\
kewaXscmwWXmceWqht70$U/XWWqkewaXqcuwWWocWmqht70$U/YaXaazwXYokjWWWWemWXYWemwWYqcmWrXaezmXZcajwqfpc\
jwqfpcjwqfpcF0$U/YWYokmmqfZeewXYoczwWWWWmWXYaWWWrXaezWWgdemwXZciewqfpcjwqfpcjwqfpcjU0$U/YaXqkmwWY\
mcmWqhddmmqZeezWYgdmmwXaqkumXZocjwqfpczWXgdmmwYYqsWXrZciumqfpcjwqft70$l1/YWYatmWsXkdmmmbWzpxXgdai\
Xe~ycmwqZYsWqlkpcem_10$l1/ZWYaazuqbaskXXfleWwvZYsWqlkdezmmbWzpxWgpkeuYm_vjwWXw70$l1/ZWYdmmmqZps_W\
YeleewuZYsWqlkdezmmbWzpxWgpkeuYm_vjwWXw70$U/ZWWYtmXXfldWYXfhuWwvZYsWqlkhezmmbWzpxXgpkeuYm_vjWrfda\
iXe~ycjmWz30$U/ZWYmsmzWcee_mmbWzpxXgdaiXe~ycmwqZYsWqlkhejwXXhWwdtfZaeV0$l1/ZWYe~mWvZWWzmqfimF0$l1\
/ZWYWtmXwZWWzmqbmmF0$l1/YWWYtWmwXkekXXXhWwdtZqcjuYo_XiXe~ycmwqZYsWqlkp_WY_10$l1/YWWYdeXwZWWzmqbim\
F0$U/XYXqkewYbYeznq~30$U/WYXcleuYWzxjWrZYsWqlkpcem_10$U/WYXcdiXf~WsWe~kZezmmbWzpxqZYqF0$U/WXXYiew\
_10$U/WYXcazyXXhWwdtXqkeuYm_vjwXXcajV0$U/WYXcazyXXhWwdtXqkeuYm_vjwWXw70$U/aWYW~WYubmekXnZmcWwXfpm\
nU0$U/XWYYluWwZYsWqlkdezmmbWzpxWgpkeuYm_vjwWXw70$U/bWYmsWyagaajyYYYlXZudeWzWnfZWzYeu30$5$0$7$4$6(\
4/aWYemuxqppemXYlpk_WWetuWYqx30$5$0$7$4$6(4/YWYakywWYqcF0$5$0$7$4$6(4/fWYeeWXZexsuxqjtcnYrhZmmWYc\
msjntfhmnXsb_cjxrfquXxrhZmWZZihyjwYitcnYdmmszwrfpcmWYipenwrhZeWXZexcnZrhtcWZZipWowrhpsuxsv30$5$0$\
7$4$6(4/YWXismWrpZeewWZcuiXYgpsF0$5$0$7$4$6(4/bWYeejyachWnYrZo_iXYgpsmXrndeiWqhismYcgdazvYcqcjXy1\
0$5$0$7$4$6(4/aWYeezuZgZleXpbiejwagda_WYgdmmwZglejYrfdumwagpcWYrZpcWXrdqcnwnfhuiXYcqkewpbmejwagqc\
F0$5$0$7$4$6(4/YWXedWXpbqceXpbaezU0$5$0$7$4$6(4/eYXamWxrhhymwagukjwYdqcXXshxsuXajqczWYitkjnZgqkjw\
qbkezWditcgZrZemzwqbYeWXshtsuXdgtcjwsXs70$5$0$7$4$6(4/aWYeijXrdqkzWYXeezXrhtcF0$5$0$7$4$6(4/fWece\
zwYglWjmqfWWvWrhxsmwqhWmnwWjtczZegp_XarhWejZrfpmmwZeZajwy10$5$0$7$4$6(4/bWYeejyWfednYrZYdeYwfWfkY\
ZgdsmWrZp_WWrfxeYarx30$5$0$7$4$6(4/dWYmsmyagu_mwZepmXxZgd~mueoheWwWelmnZshqcjZeitezaqx30$5$0$7$4$\
6(4/ZWYaduXwZWejmZaucnwz10$5$0$7$4$6(4/ZWYetmXvZWWjXaw31$YP/$X3$i4#0(1$c3$i4#0(1$tH#0(1(2(2/bWYWt\
mXuhuW_ZZmlmWwXeZWzZcu30$5$0$7$4$6(4/aWYa~mWudqekXXeZWzYcw32$1/$tJ$C#0(1(1/$g2$~q2$z2#1#0(2$_2#1#\
0(2(2$Z3$z2#1#0(2$_2#1#0(2(2$pX1#1#0(2(3/YWaceexqhZWmWrfp72$~2/$~3#0(1/$X3#1$c3#1#0(2(2/gWYYtmXag\
ZtnZegZtoZaeZlYbrpmfjydmq_XdrntnXycgacjYnfleiwYYpkmuqXmcpdrpWgjwXv30$5$0$7$4$6(4/ZWYgtmXXgZdXXrba\
tmWqXmcnm_13$~2/$~3#0(1/$1/$X3$XM$v6#0(1#2$v2#2$b2#2#1(2(2(3$XE#2$~I$v6#0(1$1$u2$1$sC(2(3$c3#2#1(\
2$vI$v6#0(1$1$e8(3(4(2/cWYWtmXuhemXwunuW_XYedWjWqpuWYwy13$~2/$~3#0(1/$1/$X3$XM$v6#0(1#2$v2#2$b2#2\
#1(2(2(3$XE#2$~I$v6#0(1$1$u2$1$sC(2(3$c3#2#1(2$vI$v6#0(1$1$e8(3(4(2/eWYqsWyZeWtnXrbyWoarhp_mwubaW\
jWqlmejZeoeXnwrhpcF3$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/cWYeejyagamjycc\
mejxdmheyWqXmsXay13$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/aWYW~WmuZWenwnfh\
eXYrjlWF3$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/XWWYdmWWv33$~2/$~3#0(1/$uD\
#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/ZWYW~WXXiZlmuWepWeU3$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3\
#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/XWYcckWXYccF1$_9/$X3$bd2$h2$B$1$1$C#0(1^#0(3$L#0(1(2(1$_g2$h2$B$1\
$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$zT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$cU$z2$B$1$1$C#0(\
1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(\
3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1\
(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(\
3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1\
(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hU$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(\
3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$kT$f1$B$1$1$C#0(1^#0(3$L\
#0(1(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1\
(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0\
(1(2(5(2$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0\
(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(4(5$Wh2$f1$B$1$1$C#0(1^#\
0(3$L#0(1(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$\
L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(\
3$L#0(1(2(5$rh1$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3\
$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2(2$zC$f1$B$1$1$C#0(1^#0(\
3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#\
0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(4$X~1$h2$B$1$1$C#0(1^\
#0(3$L#0(1(2$_1$h2$B$1$1$C#0(1^#0(3$L#0(1(2$c8$h2$B$1$1$C#0(1^#0(3$L#0(1(2$zT$f1$B$1$1$C#0(1^#0(3\
$L#0(1(2$cU$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(\
1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$\
_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$zC$f1$B$1$1$C#0(1^#0(3$L#0(\
1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$\
_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hU$f1$B$1$1$C#0(1^#0(3$L#0(\
1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2\
$kT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$\
f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u\
4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(2$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z\
3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5\
(4(5(2(2(2$ng2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$_1$h2$B$1$1$C#0(1^#0(3$L#0(1(2$c8$h2$B$1$1$C#0(1^#0(3$\
L#0(1(2$zT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$cU$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2\
(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z\
3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2\
(5$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z\
3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2\
(5$hU$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_\
2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$kT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f\
1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1\
$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(2$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2\
$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4\
$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(4(5(2(2(2$zc2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$~Y2$h2$B$1$1$C#0(1^#0(3$\
L#0(1(2$gf2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$g7$h2$B$1$1$C#0(1^#0(3$L#0(1(2$zT$f1$B$1$1$C#0(1^#0(3$L#0\
(1(2$cU$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$\
a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B\
$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$\
a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B\
$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hU$f1$B$1$1$C#0(1^#0(3$L#0(1(2$\
s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$kT$\
f1$B$1$1$C#0(1^#0(3$L#0(1(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B\
$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4\
$B$1$1$C#0(1^#0(3$L#0(1(2(5(2$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2\
$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(4(5\
(2(2(2(2(7(2/dWYemjyYeqejyakWfjyckqcoarjZa_XYedeiwWepWeU1$_9/$X3$bd2$h2$B$1$1$C#0(1^#0(3$L#0(1(2(\
1$_g2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$zT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$cU$z\
2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1\
$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(\
1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1\
$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(\
1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hU$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1\
$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$kT$f1$B$1$1$\
C#0(1^#0(3$L#0(1(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(\
1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#\
0(1^#0(3$L#0(1(2(5(2$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#\
0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(4(5$Wh2$f1$B\
$1$1$C#0(1^#0(3$L#0(1(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1\
$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1\
$1$C#0(1^#0(3$L#0(1(2(5$rh1$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$\
1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2(2$zC$f1$B$1\
$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C\
#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(4$X~1$h2$\
B$1$1$C#0(1^#0(3$L#0(1(2$_1$h2$B$1$1$C#0(1^#0(3$L#0(1(2$c8$h2$B$1$1$C#0(1^#0(3$L#0(1(2$zT$f1$B$1$\
1$C#0(1^#0(3$L#0(1(2$cU$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0\
(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#\
0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$zC$f1$B$1$1$C#0\
(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#\
0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hU$f1$B$1$1$C#0\
(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3\
$L#0(1(2(2(2$kT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3\
$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(\
2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(2$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0\
(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0\
(3$L#0(1(2(5(4(5(2(2(2$ng2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$_1$h2$B$1$1$C#0(1^#0(3$L#0(1(2$c8$h2$B$1$1\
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
(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(4(5(2(2(2$zc2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$~Y2$h2$B$1$1\
$C#0(1^#0(3$L#0(1(2$gf2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$g7$h2$B$1$1$C#0(1^#0(3$L#0(1(2$zT$f1$B$1$1$C#\
0(1^#0(3$L#0(1(2$cU$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#\
0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$\
L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$zC$f1$B$1$1$C#0(1^#\
0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$\
L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hU$f1$B$1$1$C#0(1^#\
0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0\
(1(2(2(2$kT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0\
(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(\
2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(2$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L\
#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L\
#0(1(2(5(4(5(2(2(2(2(7(2/dWYqsWWZgpWzwsXYtnZbeZdYXbgZtmWbgdcjWbgdczXagtWowsXo71$_9/$g2$h2$B$1$1$C\
#0(1^#0(3$L#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0\
(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3\
$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0\
(3$L#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3\
$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$gF$f1$B$1$1$C#0(1^#0\
(3$L#0(1(2$iF$B$1$1$C#0(1^#0(3$L#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#\
0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2\
(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$L#0(1(2(3/fWYqsmXagtckZXkqcoarftkX\
YZgtc_WWYpsmXrleWowfqqczwsXo71$_9/$g2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$L#0(1(2$\
Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1\
$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$\
C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1\
$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4\
$B$1$1$C#0(1^#0(3$L#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$L#0(1(2$iF$B$1$1$C#0(1^#0(3$L#0(1(2(2$zC$f1$B$\
1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$\
C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(6$uH$B$1\
$1$C#0(1^#0(3$L#0(1(2(3/dWYqsmXrntmnwWdyezwuZWWjXZgxunwqhmejU1$_9/$g2$h2$B$1$1$C#0(1^#0(3$L#0(1(2\
$~E$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f\
1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$\
1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hD$f\
1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1\
$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$L#0(1(2$iF$B$1\
$1$C#0(1^#0(3$L#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1\
$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1\
$1$C#0(1^#0(3$L#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$L#0(1(2(3/mWYqsmXagtckZdgZXuwuryuowiwqczwWhafzwu~WX\
qwZuqczcnghopwqft_XZbgtc_XYedeiwWYpkYbrfqejwmoagjYjgpsZfrdzfjwqhpfocrzyfjwrfxceU1$_9/$g2$h2$B$1$1\
$C#0(1^#0(3$L#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^\
#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0\
(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^\
#0(3$L#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0\
(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$gF$f1$B$1$1$C#0(1^\
#0(3$L#0(1(2$iF$B$1$1$C#0(1^#0(3$L#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$\
L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2\
(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$L#0(1(2(3/jWYqsmXrntmnwdmqckbhgZ\
apwuzyfzmnpefzwudeWzWqXmcoarfqejwiwq_Zerfp_XZrv32$~2/$~3#0(1/$X3#1$c3#1#0(2(2/aWYWmmwrjZeymrfZumw\
WYdmmwZetcjxWv30$5$0$7$4$6(4/jWYusWwZaoWzYqjmkjwdmmszZfeiejwsfZnoYZgpsjwhoeXjwWuusWwZexczWiilmjwh\
YxumwsfZaF0$5$0$7$4$6(4/bWYemuxZgpk_YXceyjYrfdlWWqjiWnYrft70$5$0$7$4$6(4/fWYeejwZipemYrfxejxdcWmj\
xaiqszWYmukXZrjtczWeg~mjwy10$5$0$7$4$6(4/ZYXamzwYZWmjXshpsWXnjZqjwWv30$5$0$7$4$6(4/ZWYemjxXWusWxq\
Xo70$5$0$7$4$6(4/WeboijU0$5$0$7$4$6(4/YWXetWnXgdtvWrXm_WqYgx70$5$0$7$4$6(4/bXZhaWnshpsuWabqszwqjc\
qWxrfhyWWXexkjwYlgejYZexkjwYfqkumrjpceU0$5$0$7$4$6(4/ZWYak_XWpdWWwaam_muz10$5$0$7$4$6(4/aWYdmmXrh\
ddWmYcmezwXet70$5$0$7$4$6(4/gWYeqmwZgpcnYrjtseXrjqsjWYlqcowXehqmwZgpkjnYgxejxapqsjofgpcWndgZfjYbg\
pkjxy17$~2/$~3#0(1/$bB#1#0(2/$1/$vn1#3#2#1#0(4/$zz1#4#3#2#1$rV#4#3#2#1#0(5(5/$1/$X3$oZ2#6#5#4#3$r\
V#6#5#4#3#2(5#1$t2$1$1$1$f6$1$r6(2#0$nh1#6#5#4#3#2(5(6(7$pZ2#6#5#4#3$rV#6#5#4#3#2(5#1$t2$1$1$1$f6\
$1$r6(2#0$nh1#6#5#4#3#2(5(6(7(2/cWYW~WYuhuW_ZZmdfXyaYleiwYYpkmuqXmsoZy12$~2/$~3#0(1/$X3$c2#1#0(2$\
_7#1#0(2(2/dWYeejyYeqejyXkqcownXmezZrnqkiwagyejZegtkjXdmqkjU0$5$0$7$4$6(4/bWYeumwagpk_XagtezXagZi\
jyXWmsmXz10$5$0$7$4$6(4/ZWWukWXrhZaF0$5$0$7$4$6(4/dWYa~WYbgpkmybiqkeZrnpWYycqWdnXqbaczWqXaczbfehf\
F0$5$0$7$4$6(4/ZWYWtmmuZmejWagpsWYrZoejU0$5$0$7$4$6(4/dWWYtmXagZtnXYiZdoZujyejbufa_WwYedWjWqriXF0\
$5$0$7$4$6(4/bWYqsWyXeqkWXXjtckYcmheWwWelmnwdcucF0$5$0$7$4$6(4/bWYWtmXagZlXZrZYtmZrZyejwWgqczXdgt\
WF0$5$0$7$4$6(4/gWYW~WYpbWtnZpbWloYutmfowuxefjbggZtodunuXkakmZvnuqjaczYnfpWzXqbmkWwWYpcpvYan70$g2\
$3$q3$p3(3/bWYWtmXuhuWkXcgdunwqXmejwZiqknZrv30$5$0$7$4$6(4/ZWYeejyYcq_mXrndWWwYeisWU0$g2$3$q3$p3(\
3/dWYW~WYujimWwunueXwurqW_agmdquxbgdkentfqczmYllezuqZgyjXrfdWzmYlZejwiom70$5$0$7$4$6(4/cWYeezXagp\
kWXrdmejwqnxmWYqdqWzwYeaczXbYpkjwuZacWwdam70$5$0$7$4$6(4/bWWqcemrnZeiXZepeXwrZaejxYcmcnYqhp70$5$0\
$7$4$6(4/bWWqcemrnZeiXZYpcnYnftkmWrjhumuqfqeiwrv30$5$0$7$4$6(4/XWXmcemqnZWuWqXo70$5$0$7$4$6(4/cWY\
eezXagdczWYgd_WYrfpckZWndeiWqleWF2$~2/$~3#0(1/$X3$c2#1#0(2$_7#1#0(2(2/cWYeejyaYWtnYdeZtmWqXm_XYbg\
xcYU0$5$0$7$4$6(4/aWYadeXvfqWknagxe_XYedeiwWepmnU0$5$0$7$4$6(4/YWYWdeXvZacWwWbq70$5$0$7$4$6(4/ZWW\
ceywYgxcWU0$5$0$7$4$6(4/cWYeWzyagiezwZmtumwbkqkkXXYpcWwZYwmjYrjWvnYrftczU0$5$0$7$4$6(4/bWYeejyaYW\
lWZrXuejwcgqsnXagtcF0$5$0$7$4$6(4/ZWYWqmwrfZWF0$5$0$7$4$6(4/dWYeezwWcmejXrhdlXZrhyezWYcqkjwvZWWjZ\
dgxWYXbeqkjwrx30$5$0$7$4$6(4/aWYeezyWfelWWrbqezXagtezU0$5$0$7$4$6(4/dWYeejyaaqejyYgyWowqpheyWqXmc\
nYrfyejafgpkF0$5$0$7$4$6(4/aWYeWzwWcemzwWYimjnYgpkjwy10$5$0$7$4$6(4/ZWYemevshZtmXYbxkzmZagszwuZac\
muqZoyjwacoyjxYy30$5$0$7$4$6(4/YWYaquxshZeWnojtcF0$5$0$7$4$6(4/ZWYYtmWuZgyzWrZdquxWgdcjWagpkWYrfl\
WXnojtkeYYbxkjU0$5$0$7$4$6(4/XWWYdmmalpkmmalx70$5$0$7$4$6(4/aWYW~mWvdqekXXeZWzYcw30$5$0$7$4$6(4/Z\
WYaijyYcalWWqbmeF0$5$0$7$4$6(4/bWYeejyagWtnXagdtmuXeZWjZZw30$5$0$7$4$6(4/aWYeezyaaWlWWagdcjXbeqkF\
0$5$0$7$4$6(4/bWYWtmXagZtXXvbaWjWqlqmnwz10$5$0$7$4$6(4/bWYeejyXYismybiq_WYrpheyWqXmsnZrdismU0$5$0\
$7$4$6(4/XXXadWWWgpkmWpbq70$5$0$7$4$6(4/aWYaduXvfqekmaolmmwXWqcjZag~enwz10$5$0$7$4$6(4/aWYWlmXvhi\
ekXnZmcWwcgq73$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/fWYW~WYudmW_Zem~mYyhuWlZbuvyX_ZcetWjYqdm\
sWwXeZWjamu33$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/ZWYW~WXuZacWwaam70$5$0$7$4$6(4/eWYW~mWaeZ\
lnXqjyWYwqpmkkXXeZWzYdmaXjwget70$5$0$7$4$6(4/ZWYmsWwWYeWjwy10$5$0$7$4$6(4/aWYadmWZepWjXZepWzU0$5$\
0$7$4$6(4/cWYqsmvYopeWXrpxenyekW~WXqZmcWwfiismU0$5$0$7$4$6(4/aWXetmXrZYduXwjqumwvdeezWWgp_nYrfq70\
$5$0$7$4$6(4/ZWYq_iXYchekWXchmmvYgluiXz10$5$0$7$4$6(4/dWYeezXrfqejxwbiejYrhuejxdcqk_WWehWYYrz30$5\
$0$7$4$6(4/bWYqsWxZgpumwvXaWnwYglWnwshmezU0$5$0$7$4$6(4/dWYaduXwbqmnwufWfYwudeezWcgdcjWcgp_Xarpus\
nwgiqkF2$q4/$gM#0(1/$jG#1#0(2/ZWYqkiXrXeemwrZp72$q4/$gM#0(1/$jG#1#0(2/ZWYdmmwrZWmmwrZp70$U/aWYeej\
yaYWlWWqhiWnwy10$l1/ZWYaazuuXimWwXfleWxy10$5$h1$c5$q5$r5(4/fWYeyjxYcucjYYhqsXwYlqcXwsb_cjZnb_cjwb\
meyjxYcucjWdiZfWxYlpcXntfpsjmy10$U/cWYW~WYbgZ~XYvjyejuXsnejymZixmwnbmkWwWedazamZiZnwz10$U/aWYatmX\
aehlWWqZosWYbex70$U/YWacejnqplqmwZfheuWqfldmmmbWzpxXgdaiXe~ycmwqZYsWqlkpcem_10$U/YXXidWXYnZsmqlWh\
WqltZqcWwmbyyZuYWzxjXrfdaiXe~yczXYw30$5$0$7$4$6(4/aWYe~mWvhmWkXXeZWjZay30$5$0$7$4$6(4/YWXedWWYche\
jwWbismmqZqkF0$5$0$7$4$6(4/ZWYWtWmuZmejXrXmejXrfpmmvYgpWuvYgp70$5$0$7$4$6(4/XWWksmwWv30$5$0$7$4$6\
(4/bWWYtmXsfatnXsbmmzyYYmcWwdiq70$5$0$7$4$6(4/aWYismwWaiezvYgd~mvYYmuiXrhluiXYgdlWWqbiezXrfismXrx\
30$5$0$7$4$6(4/ZWXatmXxZaWmwYcqsWYrx30$5$0$7$4$6(4/YWYilWmXqdWWwWdu70$5$0$7$4$6(4/XXXisWWpbaajV0$\
5$0$7$4$6(4/ZWYcezyZYalWWqfieF0$5$0$7$4$6(4/cWYW~WYqheWzydgatmuXeZWzYZi~WYxz10$5$0$7$4$6(4/bWYmsm\
XqpZmmYsdaWXxshukF0$5$0$7$4$6(4/aWYW~WYYedlmuWepeXXqx30$U/ZWYmcuWqnleWXqndWWwacm70$5$0$7$4$6(4/ZW\
YeezyWYaqmwZgt70$5$0$7$4$6(4/YWYWdmWYcdeF0$5$0$7$4$6(4/cWYeejyagiezydgW~nYrfqezyZYhWzWqXmkYYz10$5\
$0$7$4$6(4/nWWYtmXuhuWkafmxWXyiiqnjylWzWjyoYvnjyqsqXjyjaX~bhupbhjjuvnhziudrY_kvmhqpwnbsfzuqvaczbn\
fhqownfdfiweYp_XwcYpknuqfaczXqbaczWnfZWzkzg~xtwy12$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0\
(2(3/ZWWYtmWZeZlWWqdmWF2$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/dWWYtmXXiZlXZdiZlYYci\
Z~muYedeiwWehnXafixcF0$5$h1$c5$q5$r5(4/ZWYW~WXvZacWwaaq70$5$0$7$4$6(4/YWYaejyWYemmwy10$5$0$7$4$6(\
4/dWXetmXsfqkeyWhe~WYbit_mZXjts_agmhfoYrntWnwndeejwXoqcjWfgdcjZiiukow_10$5$0$7$4$6(4/aWXetmXsZocX\
zXWqsmXaitsmYXjtsF0$5$0$7$4$6(4/YWYucezWWgeWx_10$5$0$7$4$6(4/dWXetmXsfqkeyWhe~mmdit_mYaidkjzfqWto\
YfgZlXYrdeejwXoqcjWfgdcjZiidfjZ_10$5$0$7$4$6(4/aWXetmXsZocXzXWqsmmbitsmXaidkjV0$5$0$7$4$6(4/YWYWm\
jwXu34$WF/$vg1#0(1/$rp1#1(1/$op1#2$tk1#2$co1#2$cn1#2#1(2(2(2$qq1#2$qp1#2$Wp1#2$~q1#2#0(2(2(2(2(3/\
$uq1#3#2#1#0(4/XXXadmmqXcmF4$WF/$vg1#0(1/$rp1#1(1/$op1#2$tk1#2$co1#2$cn1#2#1(2(2(2$qq1#2$qp1#2$Wp\
1#2$~q1#2#0(2(2(2(2(3/$uq1#3#2#1#0(4/ZWYqkeyWYleWxYglmmwXjp74$WF/$vg1#0(1/$rp1#1(1/$op1#2$tk1#2$c\
o1#2$cn1#2#1(2(2(2$qq1#2$qp1#2$Wp1#2$~q1#2#0(2(2(2(2(3/$uq1#3#2#1#0(4/XWWYluWvZYsWqlkdezmmbWzpxWg\
pkeuYm_vjwWXw74$WF/$vg1#0(1/$rp1#1(1/$op1#2$tk1#2$co1#2$cn1#2#1(2(2(2$qq1#2$qp1#2$Wp1#2$~q1#2#0(2\
(2(2(2(3/$uq1#3#2#1#0(4/ZWYqsmmqrZeWXrZw_mU4$WF/$vg1#0(1/$rp1#1(1/$op1#2$tk1#2$co1#2$cn1#2#1(2(2(\
2$qq1#2$qp1#2$Wp1#2$~q1#2#0(2(2(2(2(3/$uq1#3#2#1#0(4/bWYeejyWfatXYrZYduYwhyWowvfimmwqZWejwbmq74$W\
F/$vg1#0(1/$rp1#1(1/$op1#2$tk1#2$co1#2$cn1#2#1(2(2(2$qq1#2$qp1#2$Wp1#2$~q1#2#0(2(2(2(2(3/$uq1#3#2\
#1#0(4/YWXaleXvZWemwqXgumwz12$1/$1/$X3$XM$1$cH$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#1$M$1$1$1$p8$1$\
hB(2#0$m1$1%1$q8%1(1(3(6(6(1$c8$cH$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#1$M$1$1$1$p8$1$hB(2#0$m1$1%\
1$q8%1(1(3(6(6(1$lR$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#1$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(\
1(2(3$XE$cH$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#1$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1$~I$1$1\
$u2$1$sC(2(3$lR$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#1$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1$vI\
$1$1$e8(3(4(2/dWYWtmXagqcjydmWlXZdgpkYyZamkmuqXmcnay12$1/$1/$X3$XM$1$cH$a1$1$1$1$_C$1$1$mD$1$kD$1\
$hA(2(2(3#1$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1$c8$cH$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#1$\
M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1$lR$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#1$M$1$1$1$p8$1$hB\
(2#0$m1$1%1$q8%1(1(3(6(6(1(2(3$XE$cH$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#1$M$1$1$1$p8$1$hB(2#0$m1$\
1%1$q8%1(1(3(6(6(1$~I$1$1$u2$1$sC(2(3$lR$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#1$M$1$1$1$p8$1$hB(2#0\
$m1$1%1$q8%1(1(3(6(6(1$vI$1$1$e8(3(4(2/bWYW~WXuhWakXnZmcmZrftmnZrflWF2$1/$1/$X3$XM$1$cH$a1$1$1$1$\
_C$1$1$mD$1$kD$1$hA(2(2(3#1$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1$c8$cH$a1$1$1$1$_C$1$1$mD$1$\
kD$1$hA(2(2(3#1$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1$lR$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#1\
$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1(2(3$XE$cH$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#1$M$1$1$1\
$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1$~I$1$1$u2$1$sC(2(3$lR$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#1$M$1\
$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1$vI$1$1$e8(3(4(2/bWYeejyagqsmXrndeiWqhuejXy12$1/$1/$X3$XM$1\
$cH$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#1$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1$c8$cH$a1$1$1$1\
$_C$1$1$mD$1$kD$1$hA(2(2(3#1$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1$lR$a1$1$1$1$_C$1$1$mD$1$kD\
$1$hA(2(2(3#1$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1(2(3$XE$cH$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(\
2(3#1$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1$~I$1$1$u2$1$sC(2(3$lR$a1$1$1$1$_C$1$1$mD$1$kD$1$h\
A(2(2(3#1$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1$vI$1$1$e8(3(4(2/cWYqsmXrnpeXydeWtmWegpcWZrZp_\
WYrnyejU2$1/$1/$X3$XM$1$cH$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#1$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1\
(3(6(6(1$c8$cH$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#1$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1$lR$\
a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#1$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1(2(3$XE$cH$a1$1$1$1\
$_C$1$1$mD$1$kD$1$hA(2(2(3#1$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1$~I$1$1$u2$1$sC(2(3$lR$a1$1\
$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#1$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1$vI$1$1$e8(3(4(2/aWYW~W\
YuZqejWYgpsWYrdqejU4$j1/$i8#0(1/$XK#1$e3#1$p7#1#0(2(2(2/$1/$u6$s9#3$y9#3#3$e3#3$p7#3#2(2(2$s1#3$a\
g1#3$W2#3#2(2(2(2$~7#3$e3#3$p7#3#2(2(2(2(5$bx2#3#3$W2#3#2(2$ag1#3$W2#3#2(2(2$~7#3$e3#3$p7#3#2(2(2\
(2(5$zZ3$XK#3$e3#3$p7#3#2(2(2(2$y9#3#3$e3#3$p7#3#2(2(2$s1#3$ag1#3$W2#3#2(2(2(2$~7#3$e3#3$p7#3#2(2\
(2(2(5$y9#3#3$e3#3$p7#3#2(2(2$s1#3$ag1#3$W2#3#2(2(2(2$~7#3$e3#3$p7#3#2(2(2(2(5$cm3$XK#3$e3#3$p7#3\
#2(2(2(2$y9#3#3$e3#3$p7#3#2(2(2$s1#3$ag1#3$W2#3#2(2(2(2$~7#3$e3#3$p7#3#2(2(2(2(5$ps5#3$e3#3$p7#3#\
2(2(2#3$e3#3$p7#3#2(2(2$~7#3$e3#3$p7#3#2(2(2(2#3$s1#3$ag1#3$W2#3#2(2(2(2$~7#3$e3#3$p7#3#2(2(2(2$~\
7#3$e3#3$p7#3#2(2(2(2$mw4#3#2#3$ag1#3$W2#3#2(2(2$~7#3$e3#3$p7#3#2(2(2(2(5(A(3$r8$XK#3$e3#3$p7#3#2\
(2(2(2$1$XK#3$e3#3$p7#3#2(2(2(2$ZA$XK#3$e3#3$p7#3#2(2(2(2$1$os5#3$e3#3$p7#3#2(2(2#3$e3#3$p7#3#2(2\
(2$~7#3$e3#3$p7#3#2(2(2(2$nw4#3#2(2(6(3#1#0(6$pI$y9#3#3$e3#3$p7#3#2(2(2$s1#3$ag1#3$W2#3#2(2(2(2$~\
7#3$e3#3$p7#3#2(2(2(2(5$li3#3#3$e3#3$p7#3#2(2(2$s1#3$ag1#3$W2#3#2(2(2(2$~7#3$e3#3$p7#3#2(2(2(2(5(\
2(6(4$_X2#3#2$zZ3$XK#3$e3#3$p7#3#2(2(2(2$y9#3#3$e3#3$p7#3#2(2(2$s1#3$ag1#3$W2#3#2(2(2(2$~7#3$e3#3\
$p7#3#2(2(2(2(5$y9#3#3$e3#3$p7#3#2(2(2$s1#3$ag1#3$W2#3#2(2(2(2$~7#3$e3#3$p7#3#2(2(2(2(5$cm3$XK#3$\
e3#3$p7#3#2(2(2(2$y9#3#3$e3#3$p7#3#2(2(2$s1#3$ag1#3$W2#3#2(2(2(2$~7#3$e3#3$p7#3#2(2(2(2(5$ps5#3$e\
3#3$p7#3#2(2(2#3$e3#3$p7#3#2(2(2$~7#3$e3#3$p7#3#2(2(2(2#3$s1#3$ag1#3$W2#3#2(2(2(2$~7#3$e3#3$p7#3#\
2(2(2(2$~7#3$e3#3$p7#3#2(2(2(2$mw4#3#2#3$ag1#3$W2#3#2(2(2$~7#3$e3#3$p7#3#2(2(2(2(5(A(3$r8$XK#3$e3\
#3$p7#3#2(2(2(2$1$XK#3$e3#3$p7#3#2(2(2(2$ZA$XK#3$e3#3$p7#3#2(2(2(2$1$os5#3$e3#3$p7#3#2(2(2#3$e3#3\
$p7#3#2(2(2$~7#3$e3#3$p7#3#2(2(2(2$nw4#3#2(2(6(3#1#0(6$pI$y9#3#3$e3#3$p7#3#2(2(2$s1#3$ag1#3$W2#3#\
2(2(2(2$~7#3$e3#3$p7#3#2(2(2(2(5$li3#3#3$e3#3$p7#3#2(2(2$s1#3$ag1#3$W2#3#2(2(2(2$~7#3$e3#3$p7#3#2\
(2(2(2(5(2(6(3(2/WWXo70$l1/ZWWYtWmufeWkXXYpcWwbem70$U/YWWcWzyWYokWXz10$5$0$7$4$6(4/WXb_cumYlx70$5\
$0$7$4$6(4/WXb_kentZw74$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2\
(2(2(3/$aB#3#2#1#0(4/XWXelentXqcuWYlx74$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2\
$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/ZWYalWntZlm_WWehmWntZp_WYqx34$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$\
n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/ZWWeyzuqZeWzyWYeyjXZet70$5$0$7$4$\
6(4/aWa_kmwWa_smwvfamuxYgdlWWqhemuxagt70$5$0$7$4$6(4/ZWXetmXvZgyzWWgtsWntdqsWntfqkF0$5$0$7$4$6(4/\
ZWYeyjXrZeyjXrfddmWYcqkF0$5$0$7$4$6(4/aWYeyjXrppeeyXWeejwbaq_WntfqkF0$5$0$7$4$6(4/ZWYeWjyZYYlWWqb\
ieewy10$5$0$7$4$6(4/iWYeezXagxckZdmqkYbrjZlXZrhmvowjoqczwufqejYjqqsZcrjtckcjgtupwdyqczcrnlXpwc_qc\
YerjpfjybYpWzXqbaczWnfZWzbcu30$5$0$7$4$6(4/iWYeezXagpckZdmqkYbrfZlXZrhmvowjoqszwufqejYjqqsZcrftck\
cjgtupwdyqczcrnlXpwc_qcYerjpfjybYpWzXnfheiwXeZWzbcu30$5$0$7$4$6(4/YXZocmwXghamwXgp70$g2$3$q3$p3(3\
/ZWYaejXYgxckWXaismXpbucF0$g2$3$q3$p3(3/fWYW~WYbgZ~XafgZdnYurifzZegZlZbuhacnuqdmsmuqZmcWwkim70$g2\
$3$q3$p3(3/ZWYqkuuYYpkmwuXammwYYlmmwnfp70$g2$3$q3$p3(3/bWYackXZemc_YXnhunwXkqkiwWkqkiwZkqkuubYp_n\
wy10$5$0$7$4$6(4/bWYW~mWuhuW_ZamlmWwXYpcmuqjyWF0$5$0$7$4$6(4/XWYZeywWWqcF0$5$0$7$4$6(4/ZWYW~mmuZW\
mmwqbmezXy10$5$0$7$4$6(4/aWYasmwuba_mwWfqc_WWehWeU0$5$0$7$4$6(4/XWWqcemrfZWmwy10$g2$3$q3$p3(3/ZWY\
msuxYbqsuxuXa_mWYehyjU0$U/XWYoseWYft70$U/XWYokeWYfx70$U/aWYW~WXXfZlXYubakWwWexummqv30$U/bWYW~WYuh\
uW_XboleiXqZmcWwXftWoU0$l1/aWYemjyaYaazuuZWeiwacaazuqhm70$l1/aWYeeewqndummqjpummqjZlmuWeleXYXfxcF\
0$l1/bWYac_XaYZdXXcYpckXnZmcmuqjmuXwy10$l1/XWXmcWU0$l1/YWYuceyWYemjXqbm70$l1/YWYukWwXmZeWXy10$l1/\
ZWYmkmuqbaeiwvXaazWZaaczU0$l1/ZWWYtmWufeWknYgdWjWqhmeiU0$l1/ZWYW~WXnndWWwaaacF0$l1/XWXucmuy10$5$0\
$7$4$6(4/ZWXedeXvXoeknYgdWjWqZoceYbcm_WwXfpsF3$q4/$ll2#0(1/$Zq3#1$qo3#1$uW4#1$Zj2#1$ej2#1$es1#1$i\
v1#1#0(2(2(2(2(2(2(2/$yh3#2$es1#2$iv1#2#1(2(2#0(3/nWYWtmXuhuWkaZimckbcmpfZxk_uc_eoiloaxufnXkhlWvc\
_glmnckdpmhxcyyiXdpbqrmkYweYp_nuqjmkXwaYp_muqbmkmuqXacjivilZF2$q4/$ll2#0(1/$jG$aw2#1$sP#1$am1#1$Y\
l1#1$es1#1$iv1#1#0(2(2(2(2(2(2$zj5#1$wg1#1$es1#1$iv1#1#0(2(2(2(2(2/ZWYWdmXXelmWwy13$q4/$ll2#0(1/$\
Zq3#1$qo3#1$uW4#1$Zj2#1$ej2#1$es1#1$iv1#1#0(2(2(2(2(2(2(2/$yh3#2$es1#2$iv1#2#1(2(2#0(3/aWYemjyaYW\
lWWqhiWXxy10$5$0$7$4$6(4/cWYqsmwWmdmmwagtWkXZgtejXZgpeexrnZyWYrrdXoyacacjXqZmcWwggq70$5$0$7$4$6(4\
/cWYeejzWfalXZvXoenwwpyWkYZghemwqXqejwbqqsnZrpqkF0$5$0$7$4$6(4/ZWXedeXvbcejWqZocXYZamsWwXfpkF0$5$\
0$7$4$6(4/bWYeejyWbadnYvfymkmcopuWXrfdWmwqZeejwboWfzU3$q4/$ll2#0(1/$Zq3#1$qo3#1$uW4#1$Zj2#1$ej2#1\
$es1#1$iv1#1#0(2(2(2(2(2(2(2/$yh3#2$es1#2$iv1#2#1(2(2#0(3/aWYWtmXufqWkXXeZWzXcu30$5$0$7$4$6(4/YWX\
edeXvbcejWqXkmWwYet70$5$0$7$4$6(4/aWXukWWsfhWWwWelmjwZaukWxqXo70$5$0$7$4$6(4/aWXetmWqZm_mybaatmWq\
XmcuXsjimjwacm_WwbipceV0$5$0$7$4$6(4/ZWYmkWwXfhukWWbedeXvbeimwqXmkuYz10$5$0$7$4$6(4/aWYa~WYqfmkew\
XsZuWYbetWzyXXhWwdtbqkeuYm_vzWrfdaiXe~ycmwqZYsWqlkpcem_10$5$0$7$4$6(4/aWYeWzyYcmcnyXWmsmYz10$5$0$\
7$4$6(4/aWYeWjXqZokkWaYmcXXZelWzmqft70$5$0$7$4$6(4/aWYWtmXufqekXXeZWzXXjqkF0$5$0$7$4$6(4/YWYalunt\
XqkmntbiyzU0$5$0$7$4$6(4/ZWYa~WXvbcejWqfeWjXqdiWzXqx30$5$0$7$4$6(4/XWWYluntXqkmntXo70$5$0$7$4$6(4\
/YWWclWXnndWmuqXkeF4$q4/$oW1#0(1/$jl1#1(1/$il1#2$sP#2$am1#2$Yl1#2#1(2(2(2$jN#2$mf1#2$tg1#2$om1#2#\
0(2(2(2(2(3/$tq1#3#2#1#0(4/bWYqsWzaYqezyYiqsmXrpheWwWexeXV4$q4/$oW1#0(1/$jl1#1(1/$il1#2$sP#2$am1#\
2$Yl1#2#1(2(2(2$jN#2$mf1#2$tg1#2$om1#2#0(2(2(2(2(3/$tq1#3#2#1#0(4/ZWXatmXvZWejXZghWnwz14$q4/$oW1#\
0(1/$jl1#1(1/$il1#2$sP#2$am1#2$Yl1#2#1(2(2(2$jN#2$mf1#2$tg1#2$om1#2#0(2(2(2(2(3/$tq1#3#2#1#0(4/WX\
XcqF4$q4/$oW1#0(1/$jl1#1(1/$il1#2$sP#2$am1#2$Yl1#2#1(2(2(2$jN#2$mf1#2$tg1#2$om1#2#0(2(2(2(2(3/$tq\
1#3#2#1#0(4/aWYeezyYcqcXzXWmsmY_14$q4/$oW1#0(1/$jl1#1(1/$il1#2$sP#2$am1#2$Yl1#2#1(2(2(2$jN#2$mf1#\
2$tg1#2$om1#2#0(2(2(2(2(3/$tq1#3#2#1#0(4/YWXatmmvZWezXYgheF4$q4/$oW1#0(1/$jl1#1(1/$il1#2$sP#2$am1\
#2$Yl1#2#1(2(2(2$jN#2$mf1#2$tg1#2$om1#2#0(2(2(2(2(3/$tq1#3#2#1#0(4/ZWYeezyWYimmwz10$U/aWYW~WmuhmW\
jXubaeiwWexWXU0$U/aWYW~WXufqWjXubaeiwWexWeU0$U/bWYcWjXqnpeuYqZmc_WnXaczXqjmsewagu73$q4/$kG/$yH#0(\
1/$inA#2#2|$cu9#2#2#2^#2#1^(3(2/ZWYmsWyWYleWXqv30$5$0$7$4$6(4/XWYYezU0$U/aWYW~WXuhmWkXnZmcWwccm70\
$l1/aWYW~WYubmukWYYdWjWqZocnmqjq70$U/cWYW~WYujquWwunyW_XnbaczWqXmkYZaep70$U/aWYqcWXrdqckWXaqkmXag\
tcF0$U/aWWYtWmufeWkZamleiXqZacjWqluWF0$U/bWYqsWyageejybeWtmuXYpcWwdeq_WYrv30$U/YWYo_yWXoZeewXYosm\
U0$U/ZWYmsmWqrZeewXcu70$U/YWWYdmWYehWF0$U/ZWYqcWXrrZeewYYq_mWrz30$U/ZWYW~WmuZacWwacmsWU0$U/aWYW~W\
YqbWlmuWepeXwYu30$U/YWYedWXqbokWXYet70$U/ZWYW~mWuZiejWagpkWXrfZmmwqfmezXZgp70$5$0$7$4$6(4/cWYeejy\
YcqcnYqjqc_WWeheXZqlqcF0$5$0$7$4$6(4/bWYokmwYgZuWwXgpejyWYaajXrdqkWYqbqezwy10$5$0$7$4$6(4/bWYdmmw\
XcqczwWYheewagtckWZYokmwbglWXwXghejU0$5$0$7$4$6(4/dWYW~WYbgpmnwqnpmnmqbqckXfg~ezuYoqkiwXoqcjWfgdc\
zanjyejZegpkzanlaajYrhp70$5$0$7$4$6(4/YWYaijyWYeWF0$5$0$7$4$6(4/fWYeejyagqkmydmeyuarhhfzwrfWtmWqX\
mezuqjyejYeoeyebrhlfzwrht70$5$0$7$4$6(4/iWYeuWYrhqkzwulWX_aYmlfYybkWfjZfgtkzZegtmXnZxqkjdrhtkjymw\
alXYqdmsWwXeZWzefqq_XaYd_fzwmgtkzwz10$5$0$7$4$6(4/bZXq_uWrbqckXaghuuXrhd~eXrdwezyYbqkinXgpseWrfha\
XZrhhyuZrht70$5$0$7$4$6(4/ZWXetmnZgdlWWrbiejXZfqkzU0$5$0$7$4$6(4/WZXkiF0$5$0$7$4$6(4/cWYatmXYlpWz\
Yqfxe_WWehWXnthmsXwqlq70$5$0$7$4$6(4/YWXaejzYXqcenXaqkzU0$5$0$7$4$6(4/eWYWtuXrfqmzwcg~W_XeedfkXXe\
ZWzXgasejZditcowsx30$5$0$7$4$6(4/aWYadmXagdWzXaghWzU0$5$0$7$4$6(4/aWXatmXvbcWmwrbgezYaitseXrhimzw\
z10$5$0$7$4$6(4/eWYeejyYeqWzwckmc_XagleXZqpmkzyYYmcWwZmaXjYggpkF0$5$0$7$4$6(4/cWYeWzyWfatWZdiZtmW\
rXuezuqjyejZeemkXwrx30$U/ZWYeWjyWdeduXwZYsWe~khezuXXhWqltZqczmmbWwtxWgpciXl_XsWe~klejwXXhWwdtfZyW\
V0$5$0$7$4$6(4/bWYeWjyaYeyjycgalentbqkWwWe~WnYqb_kF0$U/YWYilWmXqdaiXe~ykmwXXhWwdtXqcjuYk_XiXe~y_m\
wqZYsWqlkpcuX_10$l1/YWYasjWXep70$l1/ZWYWlWXsdWdeYwZYsWqlkhezmmbWzpxXgdczmmbWzpxWgpkeuYm_vjwWXw70$\
5$0$7$4$6(4/aWYW~WXuhmWkXXYpcmuqduWF0$5$0$7$4$6(4/WgXgrF0$5$0$7$4$6(4/ZaXqkWyYWkmjyXWmcfXrXomjU0$\
5$0$7$4$6(4/WaXoiF0$5$0$7$4$6(4/bWWYtmWZiZlXZulmW_XYedWjWqlWqXxy10$5$0$7$4$6(4/YWWcdeXvbcejnWgpse\
XrbkejxWx30$5$0$7$4$6(4/aaXqcuWsndquxWghimwYdqsjYYihyjntfeWjotdmszXsx30$5$0$7$4$6(4/YWWcdeXvZWWjm\
ZaaczU0$5$0$7$4$6(4/YWWcdWXnZasmuqx30$5$0$7$4$6(4/ZWYamjXrnZeWmy12$1/$tJ$C#0(1(1/$g2$f1#1#0(2$Z3$\
z2#1#0(2$_2#1#0(2(2$pX1#1#0(2(3/bWYaWzmYidejxZgZlXXYcqcjYrndeiWqjeWF0$5$0$7$4$6(4/cWYeWjyaYWtnYde\
dtmWqXm_XYbeZXzU1$YP/$X3$i4#0(1$c3$i4#0(1$tH#0(1(2(2/cWYW~WYujyWkXXYpcmuqdqmzZsfumjasv32$~2/$~3#0\
(1/$X3#1$c3#1#0(2(2/YWYqkuWrnZeWXrbm70$5$0$7$4$6(4/cWYeumwrntmmXcgtc_XagqkzXakqkjwakqWzwubaWjWqdy\
WzYeimkjU0$5$0$7$4$6(4/aWYYdWXrdqcWXrfqczWYcqkzWYeqkjwYeiWzwy10$5$0$7$4$6(4/cWYa~WnuhiWjXZeZ~XYqn\
WdoYqlqWjyaYgyzXbgtczmYlhunwrZpkentdefzwqZgyzXcgtkiwXb_kmZrhpkentXyezwnf~enwgw30$5$0$7$4$6(4/XWaY\
dmWYv30$U/XYXadiXf~WsWe~kZejuYk_XiXm_zkmwqZYsWqlkpsuWz10$U/XWacdmmqZeiF0$5$0$7$4$6(4/YWYYdWXrZeej\
Xz10$5$0$7$4$6(4/ZWXatmXrXkejyXWm_WYrbq70$5$0$7$4$6(4/aWYasmwuba_mwamdWWwYgm70$5$0$7$4$6(4/ZWYqke\
yWcq_mWrbq_WU2$~2/$qT#0(1/$X3#1#0(2/ZWYusmvWWamzwy12$~2/$qT#0(1/$X3#1#0(2/jWYeejyaguWjyeoeXjyigWt\
ZZupuXqwuxWoqwuvyX_Zpgd_XgrfxeowqhafzuqfafzfrfleowqgdcjXfgpkmarZpcmarfdvYdshZvagshp72$~2/$qT#0(1/\
$X3#1#0(2/YWYuceyWYeWF2$~2/$qT#0(1/$X3#1#0(2/ZWWYdWXrXiezuqZeuWxrXo70$5$0$7$4$6(4/bWYeezyXeWduXwh\
yW_XYYpkWWrf~eXarx30$5$0$7$4$6(4/aWYaduXvhiWkXXeZeiwZguWzU0$5$0$7$4$6(4/bWWYtWmuXoWuYcgpczyYYacjW\
qdqWXZdgpczU0$5$0$7$4$6(4/ZWXatWmuZWWnwnfZqWmZeqcjwz10$5$0$7$4$6(4/dWYa~mWaguejwqpZnXyYYmcWarZpkX\
YcoWfjwqx30$5$0$7$4$6(4/XWXeleotXqcuWalx70$5$0$7$4$6(4/cWYa~WXvhemXwvlWfXwvdeWzWqXm_nYfgmczU0$5$0\
$7$4$6(4/aWYa~WYsZelWWqfimzY_10$5$0$7$4$6(4/aWYeduXwdqmkXXgZemwqXwuWxbgx70$5$0$7$4$6(4/cWYeumwsbm\
ejwujeumYrflWnwsndeiWqleWF0$5$0$7$4$6(4/cWYeumwqbmejxujeumYrjleiYrjdlmuWe~mmU0$5$0$7$4$6(4/cWYeum\
wqbmejxujeumYrjlWnwqpdeiWqleeF0$5$0$7$4$6(4/cWYeumwsbmejwujeumYrflWnwspdeiWqleeF0$5$0$7$4$6(4/cWY\
eumwsbacnwsnxmmXbgp_WYrjdlmuWe~mmU0$5$0$7$4$6(4/cWYeumwqbmejxujeumYrjleiYrjZlmuWe~mWU0$5$0$7$4$6(\
4/cWYeumwsbmejwujeuWYbitsjyXYZWzZYu30$5$0$7$4$6(4/cWYeumwqbmejxujeuWYbidkjxvZacWwdaq70$5$0$7$4$6(\
4/cWYeuWYshxckZYcmejxZgqczyXYZWzZYw30$5$0$7$4$6(4/cWYeumwsbmejwujeuWYbitszyXYZWzZYw30$5$0$7$4$6(4\
/cWYeuWYsZtsjycaiWnwqdqejxvZacWwdaq70$5$0$7$4$6(4/cWYeumwqbmejxujeuWYbidkjxuZacWwdam70$5$0$7$4$6(\
4/YWYedmWYy30$5$0$7$4$6(4/aWYeduXagdlWWqbmenwsdq70$5$0$7$4$6(4/cWYqsmXsnpenyYcqsmZrpheyWqXmknXegx\
_nU0$5$0$7$4$6(4/aWYe~WYudqekXXYpcWwZgu70$5$0$7$4$6(4/aWYqkeXrnZWnwXaqcnwZeqcF0$5$0$7$4$6(4/dWYem\
zwZolmmycaadYYuraXkYZaqczWfgpcmarfdvoZshZfF0$5$0$7$4$6(4/aWXetmXaitsWmrndWWwZeqmzwYw30$5$0$7$4$6(\
4/ZWYWdmXrdamWxrdWijU0$5$0$7$4$6(4/ZWYqkeyWcqkmXrbq_WU0$5$0$7$4$6(4/aWYetmXuhmWkXXeZeiwZiq70$5$0$\
7$4$6(4/XXXWeewz10$5$0$7$4$6(4/aWYqsmwWcqc_WZghejXuZacWwYgq_WU0$5$0$7$4$6(4/aWYeejyWeqkiYYglejYXg\
p70$5$0$7$4$6(4/ZWYqkeyWcqkWXrdq_WU0$5$0$7$4$6(4/XWWYlentXqkyWnb_ceU0$5$0$7$4$6(4/XWWYlentXqkWntX\
o70$5$0$7$4$6(4/fWYdejWnbeyzwufa_WnthdeyXYltkkZdmaXjbrfddYZnheyzwvdasWwXeZWjaaYtejbhepfjwz10$5$0$\
7$4$6(4/ZWYeduXvZgyzWWgt_muaa_kjXnfeyzwz10$5$0$7$4$6(4/dWYemuxrpheiYrba_muYltckmckmcowvbaeiwWelWn\
ucg~WYwfgpkF0$5$0$7$4$6(4/ZWXadeXwXoekXXgdWmwqXkeXwagt70$5$0$7$4$6(4/cWYeWzXrhdmWwuXaenucghuWwagp\
kzYnZuezwYcmcjU0$5$0$7$4$6(4/mWYeezyagasnwYZqczZqpZinygsWlpbkeZlZeegZ~nbrrifzypmacrwujngawurWhjbs\
gddaiubgfzaqnm_XwcetWjYqdmsWwXeZWjcwWnsucrjtsbdrhnkF0$5$0$7$4$6(4/ZWXatmXwZWezXYgpmmwz10$5$0$7$4$\
6(4/bWYWtmXufqmnwubaWjWqduunwy10$5$0$7$4$6(4/YWYYtmmvZacWwZYgezU0$5$0$7$4$6(4/aWYemjyYeWlXYvbaWjW\
qZo_mmz10$5$0$7$4$6(4/aWYemzuubmWkYbYoskXXYpcWwZYs70$5$0$7$4$6(4/bWYWlmXvhue_ZaoleiXqZmcWwdiq70$5\
$0$7$4$6(4/bWYW~WYuhuWkYdolmmuqZacjWqfueF0$5$0$7$4$6(4/ZWYqsmwWYqkuwuXammwZgdmmwy10$5$0$7$4$6(4/a\
WYWtmmuZmezYrXmezYrfpenwYgpenwXhp70$5$0$7$4$6(4/bWYeejyYcqseYrhqk_WWehmuYrjqkF0$5$0$7$4$6(4/cWYee\
zyaacdeXvlWX_admhanwZaqczWbgpcmYrfdfnwYjq_nwz10$5$0$7$4$6(4/cWYW~WYujeuXwubakWwWYpknZsjmWYwsv30$5\
$0$7$4$6(4/bWYa~WYvjmuWxXfZtmWqXm_XZZidazU3$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/eWYeejyagW~\
mZrnWdnYrfWfjyesW~YcuhmeiwZehWzWnfZWjZfu33$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/aWYeejyWeqki\
XZeqkzWagp70$5$0$7$4$6(4/cWYWtmXagakjZrfdlWWqbmeXZnh~ejwz10$5$0$7$4$6(4/dWYeumurfqczyckmWjyXWmejZ\
rfhWXanhxejwZeyeywcgpkF0$5$0$7$4$6(4/XWXelentXqcuWYlpauwqz30$5$0$7$4$6(4/aWYWdmXrZieeqWhpejxrhhum\
wy10$5$0$7$4$6(4/aWYeyzwWgZW_XYa_cfmrft_mwZmlmuxaXscjYrdeyjoWhpkzXYlpauwqnpmuxZgpmuxrfeyjyXb__mZr\
hdquxYkqkzuqZgyzWdgpejYrhpkentXyejZrjqkzuqZYzzXdgxejZrhqknwrZpkeqtbyejYrfqknwbgtczZYlpauwsjq_Xntf\
qcF0$5$0$7$4$6(4/aWYqcmwWmlmWnthlezXudeyjYrdeyzwZa_ckYZgpejYudyezmYlhunwrZpsuWdgpejYrhpkeotXyejZr\
jqkzuqZoyzXdgxejZrhqknwrZpkentbyejYrfqknwbgtczZYlxezZagp70$5$0$7$4$6(4/aWYeejyaaiejzXYZWzYYy30$5$\
0$7$4$6(4/ZWYW~WXwZacWwaaq70$5$0$7$4$6(4/aWYWtWXZeqcjyXWmsmXagqcjU0$5$0$7$4$6(4/ZWWYdWXrZlumWYgpc\
F0$5$0$7$4$6(4/cWYeumwqnteWYqnlWnYrftWzXdgqcjyYYmcWwdeWnnwqv30$5$0$7$4$6(4/bWYeWjyZYYlmYrZZenwnfx\
umYrftWjZYgqcjU0$5$0$7$4$6(4/YWYetuWvZWWjnZy30$5$0$7$4$6(4/XYXedWnqXcmF0$5$0$7$4$6(4/YZXqkmmspZeu\
nXgpsmU0$5$0$7$4$6(4/ZXXetmXrZYdeYwdoummshh~WXrZWejwZjqcnmsx30$5$0$7$4$6(4/ZWYwkmwXndiWzZdqcXzZbq\
kyWWgp_uYZYwkjV0$5$0$7$4$6(4/ZWYe~uXrZalWWqdoezX_10$5$0$7$4$6(4/XYXedWnqXceF0$5$0$7$4$6(4/YWXatuW\
rbatuWrXmcuXz10$5$0$7$4$6(4/XYXedmmqZceF0$5$0$7$4$6(4/cWYkimwqbiezvYgdlunYgp_WYrdhezYZeq_iXrpxWnY\
rdhezZpbWtmWqXm_Wapbq70$5$0$7$4$6(4/YWYq_iXWXaezvYw30$5$0$7$4$6(4/eWYisWyZeqejyaaWdoaggZdoapbWdnX\
nfhWzWeglfjcrZpkWarrqkiwWmqkiwesmfzvYgxuiXy10$5$0$7$4$6(4/aWYqsWyaYWlWWZgpknXrfm70$5$0$7$4$6(4/bW\
YusmXrfqkjXZWamjYrhtcF0$5$0$7$4$6(4/bWYusmXrfqkjmYcmezwrnZeWXsdmezYrhZaF0$5$0$7$4$6(4/aWYusmXrhZq\
mXrhZdmWYilWnwrXo70$5$0$7$4$6(4/cWYeWexrdmejwujae_WWe~uWYrhuejwz10$5$0$7$4$6(4/YWYWdmWWjhWF0$5$0$\
7$4$6(4/YWWYtWmuZWeiwYcuceU0$5$0$7$4$6(4/XWWYdmWWjZaF0$5$0$7$4$6(4/YWYaizyWYeeF0$5$0$7$4$6(4/ZWYe\
ezyZYYlWWZgpsmXXht70$g2$3$q3$p3(3/aWYW~WXuhmWkXnZmcWwccm73$~2/$~2/$~3#1(1/$X3#1#3|$tV#1#1#3^#1$c3\
#3#1(2^(3(2/ZWYeWjyWYeuWwy10$U/XWaYdmWYv30$5$0$7$4$6(4/ZWYqsWyWYeezXy10$5$0$7$4$6(4/bWYqsWyZeWtWZ\
ubaWjWagdczZagxWF0$5$0$7$4$6(4/cWYqsmXrntmXydaWtmWagpcWYrf~WnwbiqcF0$U/aWYWlmXufqWkXXYpcmuqjmWF0$\
5$0$7$4$6(4/bWYeejyaaqejyXiqkiWagpkXYrbuejU0$5$0$7$4$6(4/bWYW~WXuhmW_ZZmleiXqZmcmuqlWXF0$5$0$7$4$\
6(4/cWYW~WYudmekZdmqk_XYedWjWqfWfowz10$5$0$7$4$6(4/aWYqcWXrppmmWrndWWwbamezU0$5$0$7$4$6(4/cWa_kWX\
qdmcnYqhddeZwfuuXwvXseknZghqmWrhpseWXgtczWXgpsXasdhWXweom_iXechWjnfgZfYwrfhaoaqhtuXwrft70$5$0$7$4\
$6(4/gYXismweZeWzwsdatuWbetsnwYZqWzwdgdteXcetkowYbuWzwggddZZqdyWzvYcisWwYlq_mZqhpsuXdetcYbqhpk_XY\
edWjWqxmWYwpbmuiXsbYfjYeetcjnammkjbietcjqbimkjwz10$5$0$7$4$6(4/aWXetmXvXseknYYqkjnXWqkjwYjiWzwagh\
qnXqhtezU0$5$0$7$4$6(4/hWYalmXaeZteZdetcowfmlvXaqdhunvYehaowdmmkjwuhmvYwutuvZwuhmeiwZYpsWwXehaWbr\
hpseWhgtcjafehvYwpbeviXqbkfjbhetcjngsmkzdmetczU0$5$0$7$4$6(4/aWYi_myZeukmyXWmcnYZclWzU0$U/YYXqkmy\
Xb_cmwXb_smwqZokWXz10$5$0$7$4$6(4/aWWYlWXZeZdnXqhatmuXeZWjmcw30$5$0$7$4$6(4/aWYWtmXvZWWjXbepeXwz1\
0$5$0$7$4$6(4/YWXetWmvZWejXZgZiF0$5$0$7$4$6(4/ZWYqcezXaq_WyXWacjYWz30$5$0$7$4$6(4/bWYaduXwdqmnwub\
aejWbgpknXrhuunwrx36$~2/$~2/$~2/$~3#2(1/#2#2|/$ah5#4#3#1(3/$X3$vl1#5#3#2$af3#5#4#3#2#1#0(6(4#6|$t\
V$vl1#5#3#2$af3#5#4#3#2#1#0(6(4$vl1#5#3#2$af3#5#4#3#2#1#0(6(4#6^$vl1#5#3#2$af3#5#4#3#2#1#0(6(4$c3\
#6#3(2^(3(2/XWWYdmWWv30$5$0$7$4$6(4/aWYqsmXqZqckWXaq_WXrfeejwy10$U/dWYW~WnagdWjyca_ezXqnhqXaqhhym\
wqbcfjyZYhWzWqXmsXaqbgfjU0$l1/aWYmseXrnpeewZmdeinWgpsuYrbosmXqv30$U/YWYadvWvZYsWm_ldezmmbWq~xWgpc\
iX~yZsWm_llejwXXhWwdtfZyWV0$U/ZWYaajyYYo_myXWmkewYeq70$U/aWYaduXwhmuWwubaaiXe~ykmwqXacjuYk_XiXe~y\
knwqZYsWqlkp_mmqjq70$U/bWYW~WXYhZtWnrheijydgatuXrZhWzWqXmkewekeizU0$U/ZWYWtmXubcejnWgpsWnrfeijU0$\
U/aWWYtmXufeWkXXeZWjZqZocXZz10$5$0$7$4$6(4/bWYqsWyagqkWXrpdWWwbiqcnU0$5$0$7$4$6(4/aWYqsWyaaWlWWYg\
psmYrfm70$5$0$7$4$6(4/cWYqcmwWmdimwZmtmnXrhtezYufiejYrfWdoarnqcYyfiqcowfiqkzacgZtobrZYtnYqfifzuqd\
ifzbrrqsownfhmoweg~ezuqjifzbrrqcowigdczWgg~ejwXuq_nwdgpcWarlq_nwqtefzay10$5$0$7$4$6(4/bWYW~WXuhuW\
kXnZmcmuqhumzXdip70$5$0$7$4$6(4/ZWYe~mWvZWWjYZw30$5$0$7$4$6(4/aWYW~WYuZWeiwYcucnYsv30$5$0$7$4$6(4\
/eWYW~WYbiZ~mYdiZtnaqjymjbqjWnjwYlZlentdqkymYlhezuqZgyzWrZpcWwdqmsnbqfmsuxy10$5$0$7$4$6(4/cWYW~WY\
nnlmnYsndquxYgdkWwXb_cmwnfZfXweiu_Wwekucjntv30$5$0$7$4$6(4/bWYac_Xaauc_WXb_cmwnfxmWwcgucXwccucjnt\
v30$5$0$7$4$6(4/dWYmsmXqfmsuxujaWkaZmheWwWeZfYwbim_XwYlp70$5$0$7$4$6(4/cWYWtmXqfqWjZqb_c_WWehWXwb\
im_XwYlp70$5$0$7$4$6(4/cWYW~WXqfqWjZqb_c_WWepmWwdgmsXwYlp70$5$0$7$4$6(4/bWYmsmXqfmsuxuXamWwagm_Ww\
Ylp70$U/YWacezmqnZeinYgdazWy10$5$0$7$4$6(4/YWXatmWuZWeiwWdq70$U/ZWWYlWXZeZlWWnflWXwWv30$U/aWWYtmX\
rXYijybaWtmWnfZWjZagqcF0$U/YWWYdWXrZeejmWhp72$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/\
bWYeuWxrb_ckXZeukjnthWlWWqbuWF2$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/aWWYtmXuZakent\
XqezwqhiWXxrb_sWU2$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/bWYeejwZmdmmXrfdenXrfZtWZag\
psWmagpckXXYpcmuqduWF0$5$h1$c5$q5$r5(4/ZWYqsmwWbqc_WYcqkzWXhZlWWnfhWeU0$5$0$7$4$6(4/bWYW~WYujieiy\
ckW~WXqZmcWwceacF0$5$0$7$4$6(4/XXXa_iXqZYuiXqv30$X3$~V$h1$c5$q5$r5$h1$a3$h1$fG(2$Y6$h1$nP$eP(3$mP\
$h1$a3$h1$fG(2$q5$r5(4(8$c3$~V$h1$c5$q5$r5$h1$a3$h1$fG(2$Y6$h1$nP$eP(3$mP$h1$a3$h1$fG(2$q5$r5(4(8\
$ym1$h1$c5$q5$r5$h1$c5$Y6$h1$nP$eP(3$mP$h1$a3$h1$fG(2$q5$r5(4(8(2(2/dWYeejyaguejyckqsXaagtckYbg~e\
owbgZ~WXnfdeiwWepuXU0$g2$3$q3$p3(3/eWcheentZeyjwudmuiXuhisWXpbW~XafeZ~YauriXjnojeqywqntWXwZeheiwX\
YpcmuqnqXF0$5$0$7$4$6(4/XXb_cWntfhqiWYlpcF0$g2$3$q3$p3(3/ZWYWtmXuZgyzWrZgyjWrfhmevrfeqywy10$5$0$7\
$4$6(4/ZWYdekXZYos_WWepeewnbu70$5$0$7$4$6(4/ZWYYtmWuZacmuqXoezmqdq70$5$0$7$4$6(4/YWYqcWmrnZeWXrZo\
kmmqdZeF0$5$0$7$4$6(4/cWYqkewYopumWXftckXcghummqhZdoXrZkejyfeqsXYrppumuqbmkmuqXmknarZocoU0$5$0$7$\
4$6(4/WXXYiewz10$5$0$7$4$6(4/XWXedWmXfdeewz10$5$0$7$4$6(4/bWYW~WXagZtnYrZYtmuXkqcjWagpknZrdm70$5$\
0$7$4$6(4/eWYW~WYclZtnmunyeXxurmeYxuniapvYgZlXYqdacjXnfdWzmclZejwikaqzcpbeyjwy10$5$0$7$4$6(4/YWXe\
tmWwXkekXXgdWmwqfismXpbu70$5$0$7$4$6(4/YWYcteXvZWWzmqbieF0$5$0$7$4$6(4/XXXeduWwZaWmwqZguiX_10$5$0\
$7$4$6(4/ZWchemupbWlmvYca_iXwZacWwZchWnvYy30$5$0$7$4$6(4/YWYackWXgZmmwnfduiXYYlsWU0$5$0$7$4$6(4/Z\
WYeezyYcqcuyXWmsWmz10$5$0$7$4$6(4/YWWYdWXrZeejmz10$l1/aWYmsmwXcemzwqZokeWYgdumwqfxceU0$l1/ZWchuuW\
pbqcjXpdW~mvZWgleuYm_vzWrZYsWqlkZejwXXhWwdtbismwqdYsWqlkluiXrfdaiXe~ycjmWz30$l1/bWYqsmXpbqcjXacle\
jwXbiuiXZZismwqhpckWXckejXrjhezXbclejwXv30$l1/bWchemvYcguiXrft_umYWqczwXhpcmvYci_mwZZgWmwqhZmmwac\
i_mwqhpckWYYdezvYcocXYagtkmvYcsezmZYqczwqhp70$l1/aWYdezvYcosWXYgt_mwuXaeiXrdhuewZciejYrhp70$l1/ZW\
chuuWpbqcjXpdWdmWpbiqmvYgp_mXZgtcF0$l1/bWYdmmwZei_mwqhZeymrnZemXXYhezwqhqenwrZmezwy10$l1/dWYq_eXr\
dqszuaglsmnqhqenwrjqckWXaq_uXrfqszubglsmnqjuejZdgtcF0$l1/ZWchuuWpbqcjXuXauiXZbismwqdaijU0$l1/dWYe\
mWWrdkezWrjt_uXrbaezXWgpkjxnfqkjwbiqckWXaiumWrdoejXrjt_eYrdeejYXgpkjxnhqkjwcYs_nwy10$l1/dWWaeznYg\
lejxrdgejWZghemwqhxkiYrdhuewbgqezwcgZdmWXaq_uXrfqszwZdqkWYrdeejwrjdknwpbiajZXhxmnwdgtcF0$l1/XWche\
ewWXismU0$l1/XWYoceyWYaiiU0$l1/XWchuempbqczmuXaeexXYokjmy10$l1/XWYwceyWYaaF0$l1/YWWWeuwZZqcuwshli\
mwWWskmmrftszwZZqcWWWhdeuwqhdWmmrdcejmrjtczwsXWuiXfZismwshp70$l1/YWWWWuwXYsczwXWaiznXgZijxrftkWWW\
Ys_uWrXsszwZZqcWmrZaijwrjtcznXgZuiXXchmzwy10$l1/ZWchuuWpbqcjXuXaeyvYcgeyvYgp_WU0$l1/YWWYtmmubWq_m\
mbWzpxYgdkWwXXhWwdtXqczmmbWzpxqfWiF0$l1/XWYYdmuYfZimU0$l1/YWYYtmmubWq_mmbWwtxYgdkWwXXhWqltXqczmmb\
WzpxqfWiF0$l1/YWWYtmmuXgm_mmbWzpxYgdWzmmbWzpxWgpkeuYm_vjwaWs70$U/gWYqsmwZmtmnwdgpW_adghfzXuvifzYr\
pW~WXnfdWnwcgpcmarnqkiwasqkYcrjqkjajgdXpwcgtcF0$l1/bWYqsmXrfdeiWZeqczwqdeeWYrjtcF0$U/bWYmsWyaWYte\
ZrhmsWyYYdWjWnftWXndgpcF0$U/aWWYtmWZedlWWqbsejwXflWXnbgpkF0$U/bWWYtmXwbsejZqbWtmWqXm_XwYfpmeZrfte\
F0$U/kYXqcmwYZqcjXqdeanwqhmkewwlisWnXglsWwechWkbhmtnZymYYtqbqvWtubrbn_ayanq_ZwjchWkngglYzdubofjfq\
~WdfdrfnkqvYmdaiXqlysowXXhWwdtpqkiwXXhWwdtnqczmmbWzpxdgdcjuYk_XiXe~ysnwqXhuvdmbWzpxbgdcjuYk_XiXe~\
ycnwnfdaiXe~y_mwnfdaiXe~ysmwnfdaiXe~ykmwqZYsWqlkZejwXXhWwdtfhganmgpkF0$U/bWYmsWyYfqkXwXmdWWwcedaz\
XYhqcjYz10$U/kWacejwYedajnZglejnagpkXwvlisWnaglsWwechWkbhmtnZymYYtqbqvWtearbn_ayYlqcawjmpiowoe~vi\
Xufsfzeq~isWyY~qkbwnmdaiXqlysowXXhWwdtpqczmmbWzpxegdczmmbWzpxdgpciXf~WsWqlkxejwmbazZuYm_vzYrZpciX\
f~WsWqlkpezuqZYsWqlklezuqZYsWqlkhezuqZYsWqlkdejwXXhWwdtXqczmmbWzpxqbboucrft70$U/aWYmsWyaYednYZell\
mmmbWzpxYgdaiXe~ykmwqZYsWqlkZejwXXhWwdtfZaeV0$l1/YWXamjzXailmmmbWzpxXgdaiXe~ycmwqZYsWqlkpcem_10$U\
/YWYaazzWaaazWxXaaiXm_zkmwXXhWqltXqczmmbWzpxqXYqF0$U/ZWWYtmXwfeuWwvZYsWqlkhezmmbWzpxXgpkeuYm_vjWr\
fdaiXe~ycjmWz30$U/XWZYWjyXXhWwdtXqkymmbWzpxXgpkeuYm_vjwWXw70$5$0$7$4$6(4/ZWYmkWXqnZemXy10$5$0$7$4\
$6(4/ZWYWdmWZelmWwy12$j1/$i8#0(1/$u6$1#2|$yf3$1$1#2^$1#1^(3(2/aWYW~mmuheWXwubaWjWqjmeewy12$j1/$i8\
#0(1/$u6$1#2|$yf3$1$1#2^$1#1^(3(2/ZWYeWjyZYYlWWqbieewy10$U/YWYetmWXfhleuYm_vzWrZYsWqlkZejwXXhWwdt\
fZaeV0$5$0$7$4$6(4/aYXqsuWrZgejwsbcejnZgdqmwqjpsuXYeZmzwqXo70$5$0$7$4$6(4/YWXedeXwZWejXndqceV0$5$\
0$7$4$6(4/XWZYmjzWYaqF0$g2$3$q3$p3(3/YWWYdWXrZeejmy10$5$0$7$4$6(4/YWchemwWchemwnZYuiXXgpczvYedamv\
YYqcjU0$5$0$7$4$6(4/ZWYeyjyYa__WyXWmsWYy10$5$0$7$4$6(4/aWYW~WYYgZlnXrb__WyYYdquxXgpcWwba__WU0$5$0\
$7$4$6(4/YWaYlentXeezwXaqsuxYu30$5$0$7$4$6(4/dWacejyZYmWjyceymjyYoqkmarfZeowqlafjnagxWjaspqcF0$5$\
0$7$4$6(4/iWYqkeyZeqkeyceqsmwdgdakXdgtezarnqkinYkqknwggZfzwnfhunwbglfjarZpsmZrhqcpwegdcjXdgtezcrn\
qczWdglejdrnqkiwWoqcnwqbYmowagtcjWhgpejwWyqsnwqXmfjYrfZepwagdczZbgdfjndgtejbrf~enbrh~umwkgpczZbgp\
fjwdgqkpwsnqkobqfqsebrvmkZxagpsZZrfp70$5$0$7$4$6(4/iWacejXrdmmzYshxmjyYbqcowfghXkcjsucknagtejZdiZ\
nzwfidsZnaghfzbrjZ~muYYpkmuqXmcnuku30$5$0$7$4$6(4/nWYeuWYrb_knvYiqcjndglejwrj_ezXrftc_aXmhymwag~u\
YxiitkZxnbkejYrliXZwshlWnYcghyzZpbWfjwYpqknwqhxiowbgpkjxnn~fZynwWYjypqWtuZrhrsuZrnqc_hrevc_Znjacz\
YqboeowggtkiwYdafjbrhdcjnYoqsowrfdWswqbYeowggtcjnfghfzcnihozwpidcanfg~gjirjp70$5$0$7$4$6(4/eWYeej\
yagumjybmWloXvtasXyacacjXqZmcWZrZpkYbsjmfywz10$5$0$7$4$6(4/hWYeejyaYW~WYrduuXnegdfjbhumszwshtkkXX\
eZWjZakqcYnfghfzbiwmszwsht70$5$0$7$4$6(4/dWYemzXrfdWXxZglWzYqfdWXxZgtWzWYilezXqXuWjwcYpcjxWx30$5$\
0$7$4$6(4/YmZqhuurhsamwXdskuWrhxkjwaXdWbWshp_uoXgdyvwXXqkumrftkfnrfxkjwWv30$5$0$7$4$6(4/aWYqsmXrf\
lsWWZghemwsdhWjWpbeuiXqdismWpbmkjmqjZiF0$5$0$7$4$6(4/cWYeezXagpkkZWpdWmwZeqkXZrf~ejXdgt70$U/cWYeu\
mwqnlenwZeqc_ZYmhemuqXmcYYbkqcjU0$5$0$7$4$6(4/aWYqsmwWcqckWYYq_mwXeqcF1$_9/$X3$bd2$h2$B$1$1$C#0(1\
^#0(3$L#0(1(2(1$_g2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$zT$f1$B$1$1$C#0(1^#0(\
3$L#0(1(2$cU$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0\
(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2\
$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$zC$f1$B$1$1$C#0(1^#0(3$L#0\
(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2\
$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hU$f1$B$1$1$C#0(1^#0(3$L#0\
(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(\
2$kT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2\
$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$\
u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(2$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$\
Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(\
5(4(5$Wh2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1\
(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(\
2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$rh1$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(\
1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2\
(2(2$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2\
$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1\
(2(5(4$X~1$h2$B$1$1$C#0(1^#0(3$L#0(1(2$_1$h2$B$1$1$C#0(1^#0(3$L#0(1(2$c8$h2$B$1$1$C#0(1^#0(3$L#0(\
1(2$zT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$cU$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$w\
A$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2\
$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$z\
C$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2\
$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$h\
U$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$\
1$1$C#0(1^#0(3$L#0(1(2(2(2$kT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$\
1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0\
(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(2$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$\
B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$\
B$1$1$C#0(1^#0(3$L#0(1(2(5(4(5(2(2(2$ng2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$_1$h2$B$1$1$C#0(1^#0(3$L#0(1\
(2$c8$h2$B$1$1$C#0(1^#0(3$L#0(1(2$zT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$cU$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_\
2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$\
B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w\
4$B$1$1$C#0(1^#0(3$L#0(1(2(5$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$\
B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w\
4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hU$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$\
B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$kT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$wA$f1$B$1\
$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C\
#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(2$hD$f1$B\
$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#\
0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(4(5(2(2(2$zc2$h2$B$1$1$C#0(1^#0(3$L#0(1(\
2$~Y2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$gf2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$g7$h2$B$1$1$C#0(1^#0(3$L#0(1(2$\
zT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$cU$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1\
$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1\
$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$zC$f1\
$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1\
$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hU$f1\
$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$\
C#0(1^#0(3$L#0(1(2(2(2$kT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$\
C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#\
0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(2$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$\
1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$\
1$C#0(1^#0(3$L#0(1(2(5(4(5(2(2(2(2(7(2/aWYeejyaYW~WYrXoejyYYmcWwcWo74$_9/$We3#0(1/$~2/$~3#0(1/$X3\
$hz3#3#1#0#2(4$zq2$2$ov1#3#2(2$c2#1#0(2$lH$mf2#3#2(2$XV$ov1#3#2(2$nJ$ov1#3#2(2$mf2#3#2(2(2(2$c8$c\
2#1#0(2$_7#1#0(2(2$XV$c2#1#0(2$nJ$c2#1#0(2$_7#1#0(2(2(2(8(2/aWYqsmXrZqckWXaq_WXrfqcF1$_9/$X3$bd2$\
h2$B$1$1$C#0(1^#0(3$L#0(1(2(1$_g2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$zT$f1$B\
$1$1$C#0(1^#0(3$L#0(1(2$cU$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$\
C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(\
1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$zC$f1$B$1$1$\
C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(\
1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hU$f1$B$1$1$\
C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#\
0(3$L#0(1(2(2(2$kT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#\
0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0\
(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(2$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1\
^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1\
^#0(3$L#0(1(2(5(4(5$Wh2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#\
0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(\
3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$rh1$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C\
#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0\
(3$L#0(1(2(2(2(2(2$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(\
1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#\
0(1^#0(3$L#0(1(2(5(4$X~1$h2$B$1$1$C#0(1^#0(3$L#0(1(2$_1$h2$B$1$1$C#0(1^#0(3$L#0(1(2$c8$h2$B$1$1$C\
#0(1^#0(3$L#0(1(2$zT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$cU$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0\
(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3\
$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0\
(3$L#0(1(2(5$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3\
$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0\
(3$L#0(1(2(5$hU$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3\
$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$kT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$wA$f1$B$1$1$C#0(1^#0(3$L#\
0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(\
2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(2$hD$f1$B$1$1$C#0(1^#0(3$\
L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2\
(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(4(5(2(2(2$ng2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$_1$h2$B$1$1$C#\
0(1^#0(3$L#0(1(2$c8$h2$B$1$1$C#0(1^#0(3$L#0(1(2$zT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$cU$z2$B$1$1$C#0(1^\
#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$\
L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2\
(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$\
L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2\
(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hU$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$\
L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$kT$f1$B$1$1$C#0(1^#0(3$L#0\
(1(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2\
$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1\
(2(5(2$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1\
(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(4(5(2(2(2$zc2$h2$B$1$1$C#0\
(1^#0(3$L#0(1(2$~Y2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$gf2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$g7$h2$B$1$1$C#0(1\
^#0(3$L#0(1(2$zT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$cU$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L\
#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0\
(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L\
#0(1(2(5$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0\
(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L\
#0(1(2(5$hU$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0\
(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$kT$f1$B$1$1$C#0(1^#0(3$L#0(1(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(\
2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2\
$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(2$hD$f1$B$1$1$C#0(1^#0(3$L#0(\
1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2\
$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(4(5(2(2(2(2(7(2/YWWYdWXrZeejmYgp71$_9/$g2$h2$B$1$1$C#0(1^#0(\
3$L#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1\
(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2\
$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1\
(2(5$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2\
$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$L#0(1\
(2$iF$B$1$1$C#0(1^#0(3$L#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2\
$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$\
u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$L#0(1(2(3/aWYqsmXrfZymuqndmmwZeqcjmuZWeiwb\
Wo71$_9/$g2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0\
(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$\
s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g\
3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$\
Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(\
5$gF$f1$B$1$1$C#0(1^#0(3$L#0(1(2$iF$B$1$1$C#0(1^#0(3$L#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$\
f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$\
1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$L#0(1(2(3/XX\
ZZejWnv32$j1/$tY1#0(1/$u6#1$~F#1$tC#1#0(2(2(2/aWYqsmXrjZemXshZmWxZgpcF0$5$0$7$4$6(4/aWYa~WYXgZlXX\
rbatmWqXmkXYz10$5$0$7$4$6(4/ZWYcdeXvfeWkXXgZWnwqhmejYz10$5$0$7$4$6(4/aWYa~mWagZtmYrbatmWqXmkXYz12\
$j1/$tY1#0(1/$u6#1$~F#1$tC#1#0(2(2(2/bWYeejyagaWjyXWmkXZZeqcjU2$j1/$tY1#0(1/$u6#1$~F#1$tC#1#0(2(2\
(2/aWYW~WYXeZlWWqfquWwy12$j1/$tY1#0(1/$u6#1$~F#1$tC#1#0(2(2(2/aWYeWjyaYWlWWqhiWXwy12$j1/$tY1#0(1/\
$u6#1$~F#1$tC#1#0(2(2(2/bWYqcmWrbu_WwudqmmwuZWeiwYcqsWZsdqkXwy12$j1/$tY1#0(1/$u6#1$~F#1$tC#1#0(2(\
2(2/ZWYqcmWrbusWwy10$5$0$7$4$6(4/YWXedeXwbcWmwrXgmuXrhx70$5$0$7$4$6(4/ZWXedeXwZWejXaghWnXqht70$5$\
0$7$4$6(4/eWYeqmwrdqkzWYbqkjyWZetnZunanowaasezwcgpc_XYYqcjXWgpcXagsqszwbawezwz10$5$0$7$4$6(4/ZWXe\
imwrrZyWzXWqceXYdqkjYrx30$5$0$7$4$6(4/cWXeimwrrZyWYrpZqXzeWY~WXXgpkWWrfZfYZdgxkjYYhqkzU0$5$0$7$4$\
6(4/eWYqsmWrnhanwbglmmwvleinwrnqsuYrjqkkXnZmcWwZqqcYncgtkowqdefzXagpkF0$5$0$7$4$6(4/bWYW~WYXgZtuW\
cgtezwnbYmnwrZp_WncgtknwYjqcnwz10$5$0$7$4$6(4/aWXaezyXaq_mybWYtmWqXmsnYz10$5$0$7$4$6(4/XfZckjrXZs\
keWrjhauwshpsgWrZcijxqXo70$g2$3$q3$p3(3/bWYqcewWaq_WYsjlWXxWYqcjWYgxcjxWv30$5$0$7$4$6(4/cWYqkiXsb\
imjWaWqejwrjpcWYrXeimwWgqczurjp_WWXgxcjmy10$5$0$7$4$6(4/WmZWagorv30$5$0$7$4$6(4/XYZYmzwWcheexqXca\
WxXXukjxqXo70$5$0$7$4$6(4/XWYgzyatpZbmwmhypijkdWkXWbhpxnxqncezmYlt70$5$0$7$4$6(4/ZWchemmsdhmjnYgd\
ieWrdhejxqZaqzvYagejxqXo70$5$0$7$4$6(4/ZWWctmXnpdWWwZamcnuz10$5$0$7$4$6(4/bWYa~WXvhue_ZZgmk_XYedW\
jWqleinwz10$5$0$7$4$6(4/bWYcteXXgtkuwYYq_iXXdhWzyaacqzyccqseYrdqk_XYedWjWqnuWzZXfpejwecoknvYeismw\
qx30$5$0$7$4$6(4/ZWacezyWdelWWrbmejnZgpezU0$5$0$7$4$6(4/aWYaqmXrftkkXXdmejwrbiuWYrftk_WWehuWYXhmk\
zwz10$5$0$7$4$6(4/ZWXaleXvZWejXXdmejwrbiuWYrftkF0$5$0$7$4$6(4/iWYeezXkfpanwqhtejyYcqcvmbetcXndgps\
ewqnqkjXZgpmhwahqcjZrhdtobrvqfjxZeqcvmcetkXnegpsewqpqkzyYYdWjWqtmfzckgx_mU0$5$0$7$4$6(4/iWYusmwZe\
qkXZYlqcjnqhtk_aZidejZarqkjYhYoXzwrhdlWWqbefzXagxkXcXxmkzwdekfzwrhuezZeacfjwYftkjwz10$5$0$7$4$6(4\
/eWYemuXrfhazwvXsmnwvnannZrfdduXvdeezWWgpsobsfqcoarhumuZrfhazwrx30$5$0$7$4$6(4/eWYeeuXqhtkkmbewez\
wvXge_agkmaowrfd~WXrZWejwgsucnweecfzwbiayXwrhtkF0$5$0$7$4$6(4/YWXadeXwfcWmwrXgWvXrht70$5$0$7$4$6(\
4/bWYW~WYbgZdXXubaeiwWexunwau30$5$0$7$4$6(4/XWa_kiWnb_cF0$5$0$7$4$6(4/XWWeyjWYlpcF0$5$0$7$4$6(4/X\
Wa_kiWYldcjntXeyzuy10$5$0$7$4$6(4/XWa_cWntfhyjWYldcWntZpcjWYldcF0$5$0$7$4$6(4/eWYqsmmZetcfYrhtmeZ\
rfhazZrftcmWrfcyWwrlqkXncgpsewdgpkjyWYieeYqhtsWobgtkzWeghmXndgpsewrhpkWXrfcaXwrjeynwqbocjarhp70$5\
$0$7$4$6(4/eWYqsWyaXmezYrjqkjoWeqknwrfpenwXYwWzwabqkzZYnqcjnqdqczwagqcvmcet_mwdaYfjwYflejwrv30$5$\
0$7$4$6(4/ZWXaezyZWYlWWqfeumwz10$5$0$7$4$6(4/bWYeuuXrjtckmbqZymyWjetnndgpcYntppeentdeezwqjgemwrfh\
Wmwqhueowz10$5$0$7$4$6(4/bWYcmmwrppeewbcqkkmYohemwXWqcjZXfpenwrlqejYbgtkF0$5$0$7$4$6(4/bWYokWXrhl\
mmwXaqkzybaiezyXWmsmXagtsXwbcmuiXrht70$5$0$7$4$6(4/aWYcmmwrppemyXWmknXagt70$5$0$7$4$6(4/dWYeWjnad\
qcnwqhqcjwXaoymwagpkewcetejwWiqejxYgucjwsXo70$5$0$7$4$6(4/YWchemvYqZWeXpbauiXsz30$5$0$7$4$6(4/YWX\
elWXwbcWmwrdemzvYehuiXZchmF0$5$0$7$4$6(4/bXXisWwXYYuiXqhdtmmXchWjnZgdejwrbeWnvYgisWxrhdlWWqduezvY\
YguiXqbkWnwrbqcjwZgq_iXz10$5$0$7$4$6(4/YXXadWWYchejwXbisWwXYguiXqht72$tm1/$zt1#0(1/$_a2#1#0(2/YWY\
WdmuYYm70$5$0$7$4$6(4/aWYmsmXqhZemuqbieiwrfZmmwXcqcjWYgdumwqfp72$~2/$~3#0(1/$X3$c2#1#0(2$_7#1#0(2\
(2/aWYeuiXZgxkjWXghuiXWcqkjxy10$5$0$7$4$6(4/bWYeumwrntuWYrndWmXrZpsmXcgp72$~2/$~3#0(1/$X3#1$c3#1#\
0(2(2/ZWYqkeyWcqkyXXaiezwy10$5$0$7$4$6(4/aWYakjXZghdmXagdkWXrz30$5$0$7$4$6(4/eWYqsmXrpZumYaitsXwd\
mqczWYgp_mYrjm_Xarft70$5$0$7$4$6(4/ZWYcmjXrZeejwvXaumU0$5$0$7$4$6(4/cWYW~WYvXwekYcoZfuygkWlXYZgps\
mWrftmownfZmowqZgnjZrrifjwXrukowgoqczU0$5$0$7$4$6(4/ZWYeduXwZWejXaglWnw_10$5$0$7$4$6(4/ZWYqsWzWZe\
ezyXWmceYz10$5$0$7$4$6(4/cWYeejyaguejyacqsnZrrhemuqXm_WZ_10$5$0$7$4$6(4/bWYqsWzZeqejyXWmsmXrhuejV\
0$5$0$7$4$6(4/cWYeejyaguejyZeqsnZrrhemuqXm_WZ_10$5$0$7$4$6(4/aWYqsmXrrZeWXrfiejV0$5$0$7$4$6(4/bWY\
eejzXeqejyXWaczYcglWnw_12$~2/$~3#0(1/$X3#1$c3#1#0(2(2/dWYWtmXufqW_ZcmdnYyhoWlXYqdmsmuqZacjWnfxuYU\
0$5$0$7$4$6(4/ZWYeyjwYYeyjwqXeWzWqv30$l1/ZWYdqzWsbaWzmqZZmWxnfp70$U/ZXXamWwqXoseXrfZeWwZbqczU0$U/\
dWmcejyZYmejyckWtnaurWfewunomnwrnomnwggtczXbgpcgXbgxezwqncenwcgtcjYbgZfjweXqejZrhpknZrnwejqcghfew\
rhp70$U/XeXqcmvZWqkkWXfZjmwXcpeF0$U/YWaokmyebqsmvaoZjmwWeZkmeqngezXpfq70$U/YWaokmmqXaWjnqx30$U/Ye\
XqcmvaohefwYfZjmwvZWWzmqdqajnqbicnU0$U/YdXqcwWrfhbjWbfhajqWYmsewrx30$U/eWchfmwYmlWnycm_ejqdgZfewr\
hlcnafgtkjXpreuiYYcpmmvXgt_iYYcpuibYcpuibrhtk_XpriuiYZcpumvXgt_iYZcpuibZcpuibrht_mvgeqc_XYedWjWqZ\
ocYqfgZjowgYokzwpfivowrh~eF0$U/WmbijZrafcajwahpqwwarscjwqXhWwdz10$U/XWcpWmvaWikmwrdpWmvav30$U/YWc\
ZbmvehdWkWXcpuibXcpuibrbm70$5$0$7$4$6(4/YWWYtmWubcezuYXqkiwWbkezU0$5$0$7$4$6(4/YWYgyzyWbmqjmXitkk\
nXgdquxWgp_WXrb_kuU0$5$0$7$4$6(4/YWXatWovZWejmZewceXsht70$5$0$7$4$6(4/YWYqseWXghyzwy10$5$0$7$4$6(\
4/ZWYqsuxWYqsuxpduyjxYqZiWXrb_skXZghyzmvXcymwXfqkzmZgdanwrhd~mmilhejwXj_kWXrhpkeuXmzkWWrhp_eotfqe\
jnthxeF0$5$0$7$4$6(4/YWYq_iXWZYezmXgtkeWrZcezwrx30$5$0$7$4$6(4/ZXXaejntdhmuxsbalWXrb_kuyWbiejntrh\
eentZqczmYlZemwrfdquxbw30$5$0$7$4$6(4/aZf_cmWrb_kjXvZgyjYvXgumwYlhlentbqkWXrflavxXWqkjwZf__WYrb_k\
zmYltkXZrx30$5$0$7$4$6(4/aWXaejntrlavxXaqsuxrZgyzwZeqkkmYbucuXshdlentbqcvWrfdquxWgpcXnYhqsnwrx30$\
5$0$7$4$6(4/YWXateXvZWejmYduceXsht70$g2$3$q3$p3(3/bWYqcWnYglWXxrhZdmWYgpmuXrZqkzYYdqkmwrjp70$g2$3\
$q3$p3(3/aWYeejyaaiejyXYZWzYYu30$5$0$7$4$6(4/bWYWtmXagZtXYbgdtmuXYpcWwdcq70$5$0$7$4$6(4/ZWacezyZa\
WlWnWgdcjXYfqkF0$5$0$7$4$6(4/ZYXamWxrhhyjWXaukjU0$5$0$7$4$6(4/bYXqkmwYgZekYbaqckZYbqckXXgqcjWbgpe\
jwcgq_mU0$5$0$7$4$6(4/YWYqcmyWacejXrb_kmU0$5$0$7$4$6(4/YWXetmmYldlentZqkWWrfhumwYw30$U/dWYW~mmaeZ\
tuWrdcWnwrfdWnwcgpcWZrdqcznWcqkjwYWouXmrjaajwWfhazwqZokewrdWiuYqZYXjmrjaajwWfhazwqZokewrv30$U/YaX\
qkewXodavxWglavxYgpkeotfdeewYw30$U/YaXqkewXoZeewXeskewYw30$U/dWWhmWuubieewrfaazXXftckZaemuXYXftcz\
mqfdajwXfhWnnqZocXYqZoczmqZokjwXfdazwbemWXuYWWYnmqhpkewqZoczmqXhmWuacokewaemkewqZokewrfdazmqhZtnm\
qhaazwcgqeXuYWWgnmqhpkewqZoczmqXhmWubcokewbgmkewqZokewrfdazmqhpkewfqZsmd~WpWqlkty_mwYedWjWqXhuplm\
fWwdthkpejwXXhWwdtftmnmqhZnXZcoueewrfdajwXfpkewaiiazmqjuWzmqfdazmqhpkewXftczmqrq70$U/bWWhmWuubiW_\
YmbWWayZXhmWutbmezZrhdkfuYaW_jXagtkiwmdaXeXmbeWyxXkq_mwrfZ_mfWhWsWXmldumwrfdaiXYW~sWYrlqsnwrZpkeu\
YaW_jXagxezwnfZ_maWbWsWXmlhunwbgtcjuZcXiXuYaW_jXbgtczmmbeWyxWeq_nwZgtczmmbeWyxWeq_mwrfpunZdiyeewr\
fdajwXfpkewZkiazmqlyWzmqfdazmqhpkewXftknZdkWsWWmkaazwqZoczmqfdajuYaW_nnqZo_nZqZoczmqZokjwXfdazwy1\
0$5$0$7$4$6(4/cWYqsWwZYocnwrXqWXnqdaazWrhpkjxWgq_WYYghamwXgxkjxqXommwYXqkmwsjpceU0$5$0$7$4$6(4/ZW\
YWtWnZgZlWWqbeanwy10$5$0$7$4$6(4/ZWYeejyYcqsuXrndWWwYaoejU0$5$0$7$4$6(4/dYXqkWyYcWlXYuluW_aYZskjb\
YZskjweodquxagdkentdqkiwXb_smwqZgyzWrfdquxWgpsobqhq70$5$0$7$4$6(4/cYXaejXZgpcnYrftseWXgtseXZgtcjn\
agqkjwy10$5$0$7$4$6(4/cWacezwYakezwqfeinwrfhamWrhhqmXrhpsuYagtcjU0$5$0$7$4$6(4/ZWYWteWZgt_mWXet_W\
nYgtcF0$5$0$7$4$6(4/bWacezwYakezwqfatmmuhaakXYZiezwnfhamYrhdczXYZskzYYZskjwdw30$5$0$7$4$6(4/dWYqs\
mXrfpekYYjqc_XYnqckXXgqkiwWcqkiwZacfzwbaYfzwqlq70$U/ZWYeWjzWYokWXZex70$U/ZWYeejwXfhemwWedajU0$5$0\
$7$4$6(4/bWYW~WYXedtXYubaWjWqluWXwz10$l1/YWWYdmuYYusWU4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1\
(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/cWYeejyaguejyacuWzwaYsckXXeZWzXcetmzZegukjU4\
$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/cW\
YeejyaguejydYlmXwrlakuwubakmuqXmcoXcexcXabitcF4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d\
5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/bWYmsWxZeemzwuXoenXshhlmuWepmmXqz34$j1/$X9#0(1/$XA#1\
(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/bWYeWjxZWmmzwuXoemY\
shhlmuWelWXwYy34$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/\
$aB#3#2#1#0(4/dWYeejyaguejyeYscoXcetc_abipejafi~ejzZYheiwXeZWjbakmsF4$j1/$X9#0(1/$XA#1(1/$yA#2$e3\
#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/dWYusmXaitkzYWixuWYshtskWXau_m\
wagukjZXi~ejYbitsF0$U/aWYqsWyaYWlmuWcqkiwagiejU3$pT/$od2#0(1/$m~3#1$dq3#1$gX4#1$_r3#1#0(2(2(2(2/$\
_s1$op3#2$nu1#2#1(2#0(3$qp3#2$nu1#2#1(2#0(3(2/ZWYeejyYcqceyXWmsWmy13$pT/$od2#0(1/$m~3#1$dq3#1$gX4\
#1$_r3#1#0(2(2(2(2/$_s1$op3#2$nu1#2#1(2#0(3$qp3#2$nu1#2#1(2#0(3(2/ZWYWtWmuZmejWagpsWYrXo70$U/aWWY\
tmXXeZdnYvbaWjWqZocXZz13$pT/$od2#0(1/$m~3#1$dq3#1$gX4#1$_r3#1#0(2(2(2(2/$_s1$op3#2$nu1#2#1(2#0(3$\
qp3#2$nu1#2#1(2#0(3(2/XWWYdmWWv34$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$\
X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/aWYeyjzZaeyjzbamWzyYYmcWwceu70$g2$3$q3$p3(3/ZWYYtmWufeWkXXb_kmwqZg\
yjWrfpeXwYldaF0$g2$3$q3$p3(3/aWYdmWxZghqywnnZemuYcukiYrbgkjU0$g2$3$q3$p3(3/ZWYukiXrbgkzWXbqkjWXZh\
ezwqbgkjU0$g2$3$q3$p3(3/YWa_kmwWa_kyWrfZmuxWa_kiwXgp70$g2$3$q3$p3(3/YWa_kmwWa_kmwqXeyjWYlpkmwy10$\
g2$3$q3$p3(3/cWYmsWyXYhW_WbgZenwqjyejZdgdczYrfqejU0$g2$3$q3$p3(3/bWYqsWyZcmcXyYZuezwWiqcjXZghumwq\
jqkXZrv30$g2$3$q3$p3(3/YWYqkiWnZqcF0$5$0$7$4$6(4/bWYeejyaaiejycYYtmuXeZumwnfxumZrv30$5$0$7$4$6(4/\
aWYWlmXuhaakXnZmcmYrZpcXZbgp70$5$0$7$4$6(4/aWYa~WYvXoekmZolmmwZYqcjXWgpsXYrlqezU2$j1/$X9#0(1/$u6#\
1$~F#1#0(2(2/YWYmkeyWaaWzmy14$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2\
#0(2(2(2(2(3/$aB#3#2#1#0(4/ZWYWlmXvZacWwZeq74$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#\
2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/cWYusmXshpWWxZgukzyWgemzXaitknWsdumzwz14$j1/$X9#0(1/$X\
A#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/ZWYe~mWwZWWjmZeu\
sF4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4\
/cWYusmXshpWWxZgukzyWYemzXcitkXXsfumzwz12$ZC/$ju1#0(1/$xF#1$ku1#1#0(2(2/aWWYtWmuZmejWbgdcjXaglenw\
y12$ZC/$ju1#0(1/$xF#1$ku1#1#0(2(2/aWYeejyWeqcnWrfeumwrv32$q4/$gM#0(1/$jG#1#0(2/XWWYdmWWv34$j1/$X9\
#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/aWYemzXrn\
lmmyWhetmuXWqcjmZw34$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(\
2(3/$aB#3#2#1#0(4/cWYemzXrntuWZsfqc_XditezmubaWjWqdyWzmy14$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#\
2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/gWYeejyaguejyecmejygkWfjyieyWjyjyWlnuaYp_\
WwYedeiwWepfZwlu34$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(\
3/$aB#3#2#1#0(4/ZWYusmwXaucmwqZWmWxrv30$l1/ZWYWlmXwZacWwXflWXV0$l1/bWYaajXrdaazuaYtcjyWYeeewndakj\
YXfdknurfp70$l1/YWXmkWWsXmskWXfdmWV0$l1/aWYeejwZmZmmXrZmcXU0$l1/ZWXamWxrrZeewXcqkWXrz30$l1/cWYdmm\
wnZiejxsfWtnXnfuc_WWcqkiwYYlunwsjm70$l1/dWYqsWyXeqkWXrnxWnZYmqsjxubaWjWnfZfyXfgd_WZrjx_XU0$l1/bWY\
qsWyXeqkWmrnxWeyYYmcmuqha_WYrZlmnwsj~WF0$l1/WXZcceV2$ZC/$Xl1#0(1/$xF#1$df1#1#0(2(2/aWWYlWXZgZdnYu\
baeiwWeqkiwaiqceU2$j1/$i8#0(1/$u6#1#0(2/XXXqceyWYWaF4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2\
(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/ZWYeyjzZaeyjzXWmcXXqdeyzXYlpsF4$j1/$X9#0(1/$XA\
#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/eWYeWzyYemkXnthey\
jwwhmWkafqukkbhipekYZeheiwXeZWjbfy34$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3\
#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/aWWYtmXuheWkXXYpcWwceqmzU4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h\
5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/hWYemzyageWjydialYZufiX_cgumk_dkmdYaydi\
aczYqfaczXnfhWzWqXmsadgit72$q4/$oW1#0(1/$jG#1$wg1#1#0(2(2/ZWWYtmXufeWkXXeZWjYWv30$l1/cWYW~WYujmWk\
aZmZfyanjZikYndmsWwXYpcWwXfZfiZnjZiF2$q4/$oW1#0(1/$jG#1$wg1#1#0(2(2/aWYqsWyZamejyXWm_WXrdqejU2$YA\
/$xX1#0(1/$aS#1#0(2/aWYWtmXuhmWkXXeZeiwZim70$5$0$7$4$6(4/ZWYaduXvZWejYYcukjmz10$5$0$7$4$6(4/bWYeW\
zyYeadXZvbaWjWqduuXwz10$U/YWWYdWXqZokWXXfx70$U/ZWYe~mWXfZlWWqZocnXXfx72$kG/$yH#0(1/$eI#1#0(2/cWYe\
ejyagaWjyccmejwdmheWwWexWYU2$kG/$yH#0(1/$eI#1#0(2/aWYW~WmuZWenwqbqWnwqdm70$5$0$7$4$6(4/YWWYdWXrba\
ejmy10$5$0$7$4$6(4/aWYeezyaYW~WYrfatmWqXmsnYz10$5$0$7$4$6(4/YWYWdmmXghWF0$U/bWYW~WYujmmWwubaWjWql\
uWXwy10$U/YXXqkWWrpZeewXaaezU0$U/bWYqsWyaYqejyXiqcmXrftumwceqcF0$U/eWYeWjyagW~XXbeZlYburaXkYZehWz\
WnfZWjcckmkYwy10$5$0$7$4$6(4/ZWYW~mmubmmkXnZmcWwaYw70$U/YWWYtWnubiW_mmbWwtxYgdaiXm_zkmwnfdaiXm_zc\
mwnfdaiXe~ycjmWz30$5$0$7$4$6(4/hWYeezmqdmmzwujauXxupymYwuveX_YcgdazZeitsYxietmnwkYokzyacmsWwXeZWj\
dckq_pmqht70$5$0$7$4$6(4/gWYatmXubqW_ZemxmobsnZfpasn~vocsnxeXwaYp_WwYedeiwWYp_pcsXr70$5$0$7$4$6(4\
/YWXedeXvZWWjmZamsF0$5$0$7$4$6(4/cWYusmyagqkWXshpenwcgdlWWqhuezmqbimzwaitmnwqhuezZXftkF0$5$0$7$4$\
6(4/aWWYtmXrXkejybaWtmWnfZWjZagqkF0$5$0$7$4$6(4/aWWYtmWufqejmbgZtmWqXacjYbiqkF0$5$0$7$4$6(4/aWWYt\
mWZeZ~mYubaWjWnfxeXU2$~2/$qT#0(1/$X3#1#0(2/bWYW~WYuhiW_ZbmlmmuqZacjWnfpWYU0$5$0$7$4$6(4/cWYeWjyag\
uWjyccadoYvdasWwXeZWzZaw30$5$0$7$4$6(4/lWYeezXagxsuxujyWowfqqsjntnpfZdr~WgjxYlZtpdrXbgjxYldnowhuq\
sjntfqejZdgxsuxqnleiXnfdWjWqzaXXwy10$5$0$7$4$6(4/ZWYW~mWwZWWjYZw30$5$0$7$4$6(4/ZWYWtmXwZWWjXaw30$\
5$0$7$4$6(4/cWYqsmXrjhyjYbghumwsb_cmWrfqejxYlpcF0$5$0$7$4$6(4/dWYcmmwqb_ckYXhuejwYlZdYXbiZtmWnfZW\
zaagq_XarjhyjU0$5$0$7$4$6(4/dWYeejyaaqejydcWfjyakqcnYrfafjwudasWwXYpcWwdeaXjU0$5$0$7$4$6(4/cWYeWj\
yXeWdXZubWfzWegdcjWegpcYZrnmuXwrv34$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$g2$f1$B$1$1$C#0(1^$~4#3#2#1#0\
(4(3$a2$~4#3#2#1#0(4(1(2$Z3$z2$B$1$1$C#0(1^$~4#3#2#1#0(4(3$a2$~4#3#2#1#0(4(1(2$_2$B$1$1$C#0(1^$~4\
#3#2#1#0(4(3$a2$~4#3#2#1#0(4(1(2(2$pX1$B$1$1$C#0(1^$~4#3#2#1#0(4(3$a2$~4#3#2#1#0(4(1(2(3/ZWYicXyX\
cWlmuWeluiXpbmWF3$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/aWcpemvaghezXuXammwpfiejYy13$~2/$~3#0\
(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/aWcpemwYmpuiXXZZlWWbgtejXrbqsmwYglejwWaqsmwYghezXrZpknvaaicnwZg\
pWF0$5$0$7$4$6(4/cYXaejXshlejYbelezyWacmWYrhlWnwshtWnwceqczU0$5$0$7$4$6(4/eYXaejXshlWXwvjiuXwZeZt\
naaeZXzycqqWzaqpdquxZgheiwXb_kmwqZgyjWrfpenwhomkF0$5$0$7$4$6(4/YmdiwaXXZtswmmdimrWrZYezwmdWnpWXgZ\
_WakYWejwmdWYdXXgZsWqlsscjuZWnpmWrfpszwqXlmpdXWherWXgZmzwqXhueyXXdeuwmZekmwshpceU0$5$0$7$4$6(4/aW\
XatmXvheekmaolmmwXWqczZbgpmnwz10$5$0$7$4$6(4/eWYeejyaaqejyZeq_XxZiqcoarfdtmWnfZWzXeixeYbrft70$5$0\
$7$4$6(4/dWYeezwYmdmWYrhpWkYYiqszYYkqcowqphemuqXm_WYbg~mzwZeuejafgpkzU0$5$0$7$4$6(4/fWYusmXagpkkZ\
dmqc_XdmxeobrnlmWwXeZWowqfevowsjeXpwegpkF0$5$0$7$4$6(4/bWYqsWyZealXXcgdtmWqXm_WYrdyezU0$5$0$7$4$6\
(4/bWYusmXaitkkWZgmmzwYYukF0$5$0$7$4$6(4/aWYqsWyacalmuWetmmXrx30$5$0$7$4$6(4/gWYusmXaitkkZdaukjZZ\
mqmzwrpdWWwgeifzwYcuczZecukjwaqifzYcip_nacitczwz10$5$0$7$4$6(4/ZWYokmyZYalWWqZocnXz10$5$0$7$4$6(4\
/cWYeejyagW~nYuliW_XYedWjWqpqmnwy12$1/$tJ$C#0(1(1/$g2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2$pX1#1#0(2(3\
/aWYac_XXnleXYqnhemuqXaczXXZxeiwy12$1/$tJ$C#0(1(1/$g2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2$pX1#1#0(2(3\
/YWYaajyWYdeymnbacjU0$5$0$7$4$6(4/YWYcejyWYeWF0$5$0$7$4$6(4/XXf_keWsb_kkWXf_cjmXZusux_10$5$0$7$4$\
6(4/ZWYeezyWWgumwXit70$5$0$7$4$6(4/cWYeyzyZaeyzybea~nXvpyWYwvfiWjXqZmcWwgiq70$5$0$7$4$6(4/cWYqsWy\
agiWjydgatmuXeZWjadcmejwz10$5$0$7$4$6(4/cWYemzwWcmWzYshddmWYcukzWaiukzWbgpkF0$5$0$7$4$6(4/cWYusmy\
WfatnZvbaezWWgpsnXeitsXYbe~mzwz10$5$0$7$4$6(4/eWYac_XagqkjZufqmnwrnafzYcgtk_agiyezwrpuejyaoadnuZY\
psWwXeZWjZntWfzU0$5$0$7$4$6(4/bWYeezyWfqejzXWqsmYcgt_WYrhuezwz10$5$0$7$4$6(4/aWYeezwXmZWnwaYeumwr\
hpmmwy10$5$0$7$4$6(4/XWWYluWvZYsWqlkdezmmbWzpxWgpkeuYm_vjwWXw70$5$0$7$4$6(4/cWYemzwWcmenwrhddmWZa\
ukzuXeqkXZrht70$5$0$7$4$6(4/dWYeezmXilejwvXse_XagukzXdmqkzyYYqkWWrf~uWZsh~WXafgtkzU0$5$0$7$4$6(4/\
lWYemzXqfmkkZnlqezyfeusnyhuqvnwqp~Xqeegpk_fnymc_bqexWkZbepWzXqbmkmuqXmsqdqnunjbqteabwnetXzwqx30$5\
$0$7$4$6(4/YWXedeXwbcWmwrXgqmwZgx70$5$0$7$4$6(4/bWYeezwZmpenyXWmsmXagtsnU0$5$0$7$4$6(4/aWYeezwZgZ\
ekWXeqsmXrhdeF0$5$0$7$4$6(4/aWYqkeyYXiejYrhdsuXagtsuWrfq_WXrhp70$5$0$7$4$6(4/bWYeumwqptemyXWmsnXs\
fqezU0$5$0$7$4$6(4/aWYcmjXrZiejwsZcmjWYitkWWZitczU0$5$0$7$4$6(4/eWYqsmyagadeXwnaXXwudeWzWWgp_nbsf\
afjwesucXbrfxWzU0$5$0$7$4$6(4/YgdZZmvYgde_mXche_WmzWWWWWYwspvk_cayfZWqcjrpnjeF0$5$0$7$4$6(4/XXXat\
eWrXWejwXZismU0$5$0$7$4$6(4/aWYWtmmZgpezyXWmsmmagtezU0$5$0$7$4$6(4/cWYeejyaYa~WYrZwezZrpheWwWexeu\
ZrnqkF0$5$0$7$4$6(4/aWYqsmXrpZeWXrZoezXrx30$5$0$7$4$6(4/YWYqkWWXjdejwy10$5$0$7$4$6(4/bWYeejyYeqee\
xrhhumwvZacWwZgqsnmshheF0$5$0$7$4$6(4/aWXetmmsdqkewaodeWWrfhWnXXjtkjXbgt70$5$0$7$4$6(4/aWYisWyXci\
ejYagpc_WnXm_mvYeismYpbmcF0$5$0$7$4$6(4/cWYW~WXaesezwqp~WnyYYdWjWqnimXodgtczU0$5$0$7$4$6(4/bWYmqm\
wrnpenWqpdWWwbiiWfYrhpkF0$5$0$7$4$6(4/bWYW~WYXeZtXYvbaWjWqluWXwz10$5$0$7$4$6(4/aWYmqmwqppeWyXWmkn\
XafqczU0$5$0$7$4$6(4/XWWaszmqbYezmqv30$5$0$7$4$6(4/bWYa~WYvjeWXwvbaWjWqlmmXwz10$5$0$7$4$6(4/YWYwc\
uwXgZaF3$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/YWYWduWuZacmuqdWaF0$5$0$7$4\
$6(4/cWYaduXagdtXXvnye_XYgdmmwqbWejwWhanjZdgtkF0$5$0$7$4$6(4/aWYqcWXrdqc_WZgpezXuZWWjXZgpWF0$5$0$\
7$4$6(4/oWYqsmwZotmnZshdmmwZgdtnaarqczbshlqnwXftejxbimfXwjexvZwqXvnjwrfpsXenitsnZeitsXfpe~Xzeeelo\
zaqfpqowhihinwsftcjwsXY~nfqeZYjffepojbqfpyowiihqnwsft_nccexXzdmepkqdsftk_XYedWjWqniXfcrftnzwZnqke\
wdgxcYfpitkF0$5$0$7$4$6(4/jWYmqmwqdukznWgdajYrjpWmYaexWzZeepkoZsftcjwWoenzwWginzwWimXjaqriXjcsZmc\
joYglmjnagxczwqfxceU0$5$0$7$4$6(4/kWXedfXrduseYrjtmXxvnaf_bietnjdqnaXzymymkqZqppumwaaqcjYXgpcXWrf\
teqdqtmkZdq~ucawqfwezZsbYfjxqhtmaaqvmsobqfdnYxqht70$5$0$7$4$6(4/fWYW~WYbgZ~WYunaX_bgmteZyksWtnYqf\
m_muqbmkmuqXacjdgsqcF0$U/bWYeejyYcqcnYrndWWwYguejU0$U/aWYW~WYuZqejWYgpsWYrdqejU0$5$0$7$4$6(4/cWYe\
ejyagiejyceq_WYrlmckXnZmcWwccWXjU0$5$0$7$4$6(4/dWYeejwZgZumwaeZtnWdeZdoXagZtmWcgpcWZrfZnnwZiq_Xwy\
10$5$0$7$4$6(4/cWYqsmwZghW_YYcqc_WWaqknwqlemnwqhq_nYrfmcF0$U/aWYW~WnagZlWYrXiejwaaqsuYZgtcF0$U/ZW\
acmmwrnZqmXrrdaiXm_zkmwnZYsWqlkZejwmbyvduYWzxjXrfdaiXe~ycjmYy30$5$0$7$4$6(4/aWYqsWzYeWlWWYgdcjXbg\
pmF0$5$0$7$4$6(4/bWYeejyYcqcnYrdhe_WWeheXZrdheF0$5$0$7$4$6(4/eWYeejyagqseZrhqckadiqc_Ypbeiowudifz\
brfqsmbrtqknwbgdcjnXsq_owbgtezwqdifzbrhqsnwqXifzbrhqknwqtmezvYsqezvYkWfzwy10$5$0$7$4$6(4/aWYcezmY\
gxc_mYgdymwsZgejYYgxc_WWeheuYsdqcF0$5$0$7$4$6(4/ZXXqkuWrjdamwYWqkmwsnZeuWrZgejxXZq_WXrZqsjU0$5$0$\
7$4$6(4/ZWYqkeyWcqkeXrZkejxXbqkWXrdqsjU0$5$0$7$4$6(4/eWYcmjXrnhWnYrndunwegdunwfgpcmZrnqcnwnfZunwf\
gpezuqleejafet_nmbiqsjYrhZfYwrv30$5$0$7$4$6(4/cWYcmmwsdqkjYbetcmXrfqWzwXZeejxrv30$5$0$7$4$6(4/ZWY\
cejyWcqkmXrbiejU0$5$0$7$4$6(4/cWYeezwWgZWkYZgpejYufqejYrfWdnZrZYlXZrfqkXZrhtmnwufuejbrZlmnwggdfjw\
YiqsnwggtezYrZpkWbrnqcjWggtejarfZmowegZfzarflmnwcghfzYrlqkownfdmnwggtejarlqkiwcqqezwgmqcF0$5$0$7$\
4$6(4/ZWWYtmWuZWWzXWfqcF0$5$0$7$4$6(4/YWYadmmqZeeewz10$U/YWYaajyWYdajXXy30$5$0$7$4$6(4/aWXatmXvhi\
WkXXgZumwqjiezYZgt70$l1/ZWYaduXvZWWzmqbmmzXz10$5$0$7$4$6(4/fXXukmvYgdaWxXXusmvYgZumvYgpkeWsXqcnvY\
gxkzyXiismwXYcmzZpbqkWapbqczmXidezYpbqszwvZWWzmYiluiXrbyuiXrfdqWxYghviXrjdqWxpbmuiXrbismapbqcjnXb\
ukjXrnismYpbmsnvYihviXsb_kjwz10$5$0$7$4$6(4/dWcheuWsbismwXcismwqZcmzWrfismwspZqmyakWtnaudeezWbgte\
zarZpkmYrpqczWbgxejwWgqknwggpkmYrhqsnwnfZenwbg~ejwbeismwbYsmzapbqkXbpbqczmbitejapbqszwz10$5$0$7$4\
$6(4/YWXWWzwWZismwqXo70$5$0$7$4$6(4/YWchemvYmZmWmqdhemvYehqmvYgxcfmrfhuiXYchWjnYchejxy10$5$0$7$4$\
6(4/YWWcejwWXscjWy10$5$0$7$4$6(4/ZWWYtmWufeWknYgdWjWqfqWjmy10$5$0$7$4$6(4/bWWYtWmuboWewrhuWzwYfqc\
uwungejqXgpcWwbWo_iXbchmjnWhtWewrfhiXmqhxuXwrfZzWYqhpceU0$5$0$7$4$6(4/ZWWYtWmubcWnwrbYWnwrfhaXmqh\
lmWwrboejmrv30$5$0$7$4$6(4/bWYeezXrphumwbmdWmYrfhmnYrx30$5$0$7$4$6(4/eWcheuWsbismwXcismwqZcmzWrfi\
smwspxWXyeaWtoYudeenwfgdcjXbg~ezuqZefjwXeqcjWbglfjwWsqkiwWgqsnwqXuezuqrismmbilviXrhaviXrfdiXxbgZv\
iXrjt70$U/aWYmsWyWemkewXam_WYqx30$5$0$7$4$6(4/ZWchWmyYcqkWyXWacjXpbiWnwz10$5$0$7$4$6(4/ZWYisWXrpZ\
eWXZaqkzU0$5$0$7$4$6(4/aWYqsWyaYmsmwXndeiWqhiezmaip70$5$0$7$4$6(4/aWYqkeyXcmWjyXWiezuqfqWzXrZo70$\
5$0$7$4$6(4/bWYeejyWeqknwnfimmYrhtkWYrhqcF0$5$0$7$4$6(4/aWYWtmXvhmWkXXeZeiwZiq70$5$0$7$4$6(4/eWYe\
ejwZotmWZrf~e_aYimkkXXeZWjbagWXzwqjaXzU0$5$0$7$4$6(4/cWYokewXfdmmurppmmXrnxmmmqZockackmc_XYedWjWq\
paiyU4$~2/$~3#0(1/$~2/$1/$X3$v6#0(1#2|#4|$tV$v6#0(1#2|$v6#0(1#2|#4^$v6#0(1#2|$c3#4#3(2^(3(2/cWYW~\
WYYiZtXXunquXwudeWzWqXmkoZy10$5$0$7$4$6(4/aWYWtmXnndWWwbYwsWwbYwcnuqv30$5$0$7$4$6(4/aWYWtmXnndenw\
WgqczYYgtWnurv30$5$0$7$4$6(4/ZXXaejWXgheewXfpkexYYpkF0$5$0$7$4$6(4/ZWXedeXvZWezXaaukzXagt70$5$0$7\
$4$6(4/bmZmoeWrfdmmwvfqeWwvZWWzYcWdWbxYipumurjt70$5$0$7$4$6(4/bWYWtmXagZlWWqjaqjXqjaqjYbgpcF0$5$0\
$7$4$6(4/bWYWtmXagZlWZrXuejwcaqsXYbgtcF0$5$0$7$4$6(4/ZWXadeXvZWejXaghWnXqht70$5$0$7$4$6(4/aWXadWX\
ZemkzmqbiezWXfdajwXjhWnwqx30$5$0$7$4$6(4/dWYeejyYcmmzwYcqcyWqitmjXckqkjxvZacWwZeqmzwYWdWbxci~uWar\
hxkF0$5$0$7$4$6(4/cmZmYWwXaeyzwvfqezXYlZlWWZgp_mZait_mZrXdWbxYileXZrhxkF0$5$0$7$4$6(4/ZWWYdeXvfee\
kXXeZWzYaw30$5$0$7$4$6(4/aWYeumwqphWeybYYtmWqXqejwZgaizU2$~2/$~3#0(1/$X3#1$c3#1#0(2(2/YWYqcuWrnZe\
WXrXo70$U/bWYeejyYcqcnmqfaazwaYoknwrndWWwYgaazvZiqcF0$U/bWYaajyZYmejycaeejyYeqcnwcghqWYrjqkjwYiqc\
zWdgpsWYrjq_mwqbuezXrfhmnwZglejwWiq_mwqlqejYXfpeewrfaajZrhp70$5$0$7$4$6(4/bWYeejyYcqcnXrnxmWyYYmc\
WwdiqejU0$5$0$7$4$6(4/bWYeejyaYW~WYrZwmjYrnheWwWexeuZshqcF0$5$0$7$4$6(4/ZWYaqzuuXiezWZgdqWxZgp70$\
5$0$7$4$6(4/XWYcdmWXjZiF0$U/ZWYcWjyYcalWWqboejwXfhueYrZokF0$U/YWYeijwXfZWWnrfdazyWYocuWqbWaewXfda\
zwqZo_uWrZokF0$U/ZXXadiXf~WsWqlkZejuYk_XiXe~ykmwqZYsWqlkpsWnZgpkewXghajXYdqczmqbokmwz10$l1/YWYqki\
WXgdcF0$U/XmbetYWrZo_euYecWmwrbYejwmbWzZWrx30$l1/aWXatmXagdkWwuZWeiwXfpeyYrdq70$l1/cWYeWzXqfqkeww\
jeenwnZmc_WWedazZagmsnwz10$U/ZYXqkWwYmZmWwXfdeWwZw30$U/ZYXqkmwYfhekWXfdmmwXfdmmwXfp_mU0$U/gWYqkew\
WYqkewqbadnYcedWjXrZokzZdgdlYYYhZ~oafgZdZZvvuf_YaeleiwYYpkWwWedazagsmsXwdgdazwckqkewckqkewqf~fF0$\
U/XXXaleuYm_vjWrXhuvdmbWzpxXgpkeuYm_vjwXYosuWrx30$5$0$7$4$6(4/eWYeWjyYcmcnYrfuezZegpcjyXWmsmYcgtu\
nweoqcjwy10$5$0$7$4$6(4/kWYW~mWaeZtnZegZtobigZtZZheZdqecmmkzwcmmc_bigdYpwutaYkenglgrwngZdoZqjaczY\
qfm_muqbaczWqXmcrdrfroowruqsbfrfpkjU0$5$0$7$4$6(4/cWYW~mWagZlXZubWfzZrZWfjwWmq_mwqhWfjYdgZfjU0$5$\
0$7$4$6(4/aWWYtmWufWakZbmlmWwXYpcmuqhyWF0$l1/ZWYeezyWYokWXZgt70$l1/bWYqsmWrppeWycgWtmWagpcWYrfdaz\
ZagtWnwz10$l1/bWYeWjyaaqWjyZim_WYqnheyWqXmsnXy10$l1/ZWWYtWmuZacWwacmcXXqv30$l1/ZWYWlmXvZacWwXflWn\
U0$l1/YWXatWmuZWWzmqdeeF0$l1/YWYWdmmqZeeF0$U/cWYW~WYujyekaZmtuXyacacjXqZmcWwXfdvnU0$5$h1$c5$q5$r5\
(4/bWWYtmWufqWkYbmZvXyacmsmuqZacjWqpWaF0$5$h1$c5$q5$r5(4/bWYusWyaaWtXXubaeiwWe~mXxbu30$5$h1$c5$q5\
$r5(4/cWYusWyYeWdXZudWX_XYedWjWnfdvXxeu30$5$h1$c5$q5$r5(4/dWYW~WYshWtnZunmWkZgmpeyXqbmkWwWYp_Yash\
m70$5$h1$c5$q5$r5(4/aWYusWyaYWlWWqhimjYy10$5$h1$c5$q5$r5(4/aWYW~WYsZW~WmubaWjWqhuWF0$5$h1$c5$q5$r\
5(4/ZWYWdmWZihuWxy10$5$h1$c5$q5$r5(4/aWYemjyYcuceybaWtmWqXmsXmy10$5$h1$c5$q5$r5(4/YWWYtWmuZWWjXZY\
p70$5$h1$c5$q5$r5(4/aWYemjyacemjyXWmsmYnv30$5$h1$c5$q5$r5(4/cWYemjyagumjyXgqcWYrfZumwqboejXqhqcnX\
qjymzwy10$5$h1$c5$q5$r5(4/aWYmsmXshdWWwZaukzuy10$5$h1$c5$q5$r5(4/aWYWtmXufqWkXXeZWzXcu30$5$h1$c5$\
q5$r5(4/aWYW~WYubmWkXnZmcWwaim70$5$h1$c5$q5$r5(4/eWacejXqdqcknYglWjYrbgezYqjqcknZgZXzarbkejZqlqck\
XXeZeiwZaoezaqrqcF0$5$h1$c5$q5$r5(4/aWWYteXrdmcnwYbqcuwuZWeiwYakejYqhqcF0$5$h1$c5$q5$r5(4/aWYWtWm\
ubcWnwrZqejwYXmezwqXqejwYfqkXwYghanwWhp70$U/ZWYaajyYcedXXwZYsWqlkhezmmbWzpxXgpkeuYm_vjWrfdaiXe~yc\
jmWz30$U/ZWYaajyZYe~WYwZYsWqlkhezmmbWzpxXgpkeuYm_vjWrfdaiXe~ycjmWz30$U/dWYeejyYcqcnXrptWnwbiqckaf\
odvXarnpuWwYedWjWnfdazYhw30$U/jWYqsWyaguejyeoqsWydsmfjyjsWlpbujWgzZuvinqwudfYkarg~erwqjqgjbrfterw\
kgpsngrzqcjYrg~fjbrflerwoghfjwZgrsqwkgpsmgrxqczYrghfjwXgrkowqXqgzarxqcjYrg~fjdrftYpwrsqcF0$U/aWYa\
ejyYaq_mXrntWXYrnheWwWYp_WZy10$U/cWYqsWyaguejycaWdYYuduejXdgp_mZrfdmnwfgpcWZrfqcjWdgZfjwYiqczWdgt\
ejwdkqsXZrv30$U/bWYa~WYqZadvWrfYejwXfxumwagmcnYqfqWjYbepcjwqjmazXrx30$l1/bWYa~mWagZ~WZvduezXvdeWz\
WqXmkewcmq70$U/aWYmsmXqfZmWwXcmcjU0$U/eWYmsmXqfpeXwckmcjyWYiWjXaepkXZqlWXjwy10$U/aWYmsmXqfdWWwYcm\
cjU0$U/fWYeumwagqcjwuleWoarfZ~WYbgxunwqfleYbrfdtmWnfZWzmqdafF0$U/dWYmsmwZaqk_YZm~WXyYYmejwWcqczmq\
piWowakqcjwfiqejwz10$U/fWYeumwagqcjwuleWoarfZdnYrjyejwfednowvbaeiwWedazXgedfF0$l1/ZWYctmWZgZtWYrb\
atmWqXmkewaYs70$U/YWXeleuYm_vjWrbaejwmbyyZuYm_vzWrfdaiXe~ycjmYYokmw_10$U/ZWYokWyYcelWWqbosWY_10$U\
/bWYW~mWuhuW_ZbolmWwXeZWzmqlqeF0$U/eWYqsWyacqWjybkW~mardmezyhmadnXnfhWzWqXmkewbsqcZwgw30$U/bWYqcW\
XrppeXyZiWtmWZgpcmXrZpkewZiq_mYrx30$U/ZWYWtmXuZacmuqZocXXz10$U/bWYYtmWufWakZbkmkkabmpuWwYedWjWqZo\
comz12$j1/$X9#0(1/$u6$J#1$e3#1$n6#1$h5#1#0(2(2(2(2$tb1#1$~F#1#0(2(2(2/ZWYWtWmuZmejWagpsWYrXYijU0$\
U/ZWWYtmWuZWWzmqdWanwz10$U/aWYeezyaYiWzyXWmkewbcaajYrx32$ZC/$mK#0(1/$xF$iR#1$dc1#1$zm1#1#0(2(2(2$\
sb1#1#0(2(2/cWYdmWxrXiejYrhqczmuXaeiXZitkWYrhqsXmshpkeU2$ZC/$mK#0(1/$xF$iR#1$dc1#1$zm1#1#0(2(2(2$\
sb1#1#0(2(2/jWYYtmXagZ~WXulWfowggZdpcfgZ~ZeuzuWkdXnpopwomZvnuqjmknbrbrkrwqfifzgrXr_pwnfluowngpsmb\
rfrczWhgtgzdrZrcjWhgdgjwesqcrwqtacbcshlnqwrgtfjwXv32$j1/$i8#0(1/$u6$Zn2#1(1$~k2$s7#1#0(3(2/bWYeez\
wWYsckYbgleWXrhZlWWqhuejXy10$5$0$7$4$6(4/bWYqkWyZeqezWYgxc_YcgZqnwubakWwWetWnuy10$5$0$7$4$6(4/iWY\
eezXagxckXZghmnZqhZlXZrhafibnftckcZmxvZwboq_nbnhxkXbrlmfywsfZdnXqbaczWqXacjdlWncF0$5$0$7$4$6(4/cW\
YW~WYujeWXwubWfzWegpcWarfZvnweeuWzwy10$5$0$7$4$6(4/cWYac_XaYZtXXaeZtWarZWfjwWmqcjadgZXnucYpkjU0$5\
$h1$c5$q5$r5(4/YWYedWmYYusF0$5$h1$c5$q5$r5(4/YWXamjzWaamF0$U/aWYqsmXrhZmmwXcqkjU0$l1/aWYqsmXrhZmm\
wXcqkjU0$l1/bWYWtmXuhmW_ZZmlmWwXYpcWwekm70$X3$~V$h1$c5$q5$r5$h1$a3$h1$fG(2$Y6$h1$nP$eP(3$mP$h1$a3\
$h1$fG(2$q5$r5(4(8$c3$~V$h1$c5$q5$r5$h1$a3$h1$fG(2$Y6$h1$nP$eP(3$mP$h1$a3$h1$fG(2$q5$r5(4(8$ym1$h\
1$c5$q5$r5$h1$c5$Y6$h1$nP$eP(3$mP$h1$a3$h1$fG(2$q5$r5(4(8(2(2/ZWYeejyYcqkuXrndWWwYem70$X3$~V$h1$c\
5$q5$r5$h1$a3$h1$fG(2$Y6$h1$nP$eP(3$mP$h1$a3$h1$fG(2$q5$r5(4(8$c3$~V$h1$c5$q5$r5$h1$a3$h1$fG(2$Y6\
$h1$nP$eP(3$mP$h1$a3$h1$fG(2$q5$r5(4(8$ym1$h1$c5$q5$r5$h1$c5$Y6$h1$nP$eP(3$mP$h1$a3$h1$fG(2$q5$r5\
(4(8(2(2/YWYYdWXrZeezmYgp70$5$0$7$4$6(4/YWchemvYedakWYcheuWpbucF0$5$0$7$4$6(4/bWYeezyYcqcnXrpxeXY\
rnheWwWYp_mZz10$5$0$7$4$6(4/aWYqkexYqhWnwXndWmuqbqmzXrfu70$5$h1$c5$q5$r5(4/XWXedWmXy30$5$h1$c5$q5\
$r5(4/YWYaduWwZWWjmZy30$5$0$7$4$6(4/dWYatmXsfetnZunqWkbakuckYZeheiwXYpcWwhou70$5$h1$c5$q5$r5(4/bW\
YqsmXrjpmkWbYlWnwXaqsjV0$5$0$7$4$6(4/aWYusWzYYmmzyXWmkXYz10$5$h1$c5$q5$r5(4/ZWYYtmXXeZdeYXfhtmuXY\
pseWrfpeyYXfx70$5$h1$c5$q5$r5(4/ZWYeWjyWYeuWwy10$5$0$7$4$6(4/dWYYtmXuhieiydcac_aekmc_bgmteiYnflWj\
XqZmcWwiYccouqv30$5$h1$c5$q5$r5(4/ZWYYtmXXeZlmuWYp_muXZpeiwy10$5$0$7$4$6(4/aWYYtmXuhimWwubaWjWqjq\
eewy10$5$0$7$4$6(4/ZWWYdeXZgZlWWqbiWnwy10$5$0$7$4$6(4/YWYYtmWwZWWzXXz30$5$0$7$4$6(4/dWYeezXagpckX\
ZghmnwuhuezYeYtckXXeZWzXamqsnarjp72$j1/$i8#0(1/$u6#1#0(2/YWYqkymuXammurZo72$j1/$i8#0(1/$u6#1#0(2/\
eWYW~WYbgZluXuniWkbcomc_bWndfZycgmcnuqdmsWwXYpcmbrfxvownZo70$l1/bWYmseXrZscjnYgdajnYglWmwaYqczwqn\
ZuWYbitsmWshdyWYbetsjXXetczmy10$l1/aWYqsmXrfdakWXcmsmwZeemzwqZo70$l1/aWYqsmXrfdakWXcusmwZeeWzwqZo\
70$l1/ZWYmseXrZockWXcusuwXbamzwqZo70$l1/ZWYmseXrZockWZYhizmYYmkjwXv30$l1/ZYXqkWWsZWWzwrbi_WyWaamj\
XXetsuWrhluyXy10$l1/ZWYucmWqhhuyXuXamWwXaukzXpdm70$l1/ZYXqkWWsZWWzwrbi_WyYZqsmWsbaWzwrXYlmuWepuyX\
Wv30$l1/YYXqcuvZmZemwXgdcWXrbqcjnXgheWxYYmkzwWv30$l1/aWWglWXZgpejyZWYleuYm_vjXrZYsWqlkdezuqZYsWql\
kZenwcgtkiwXXhWwdtfZaeV0$l1/aWXelWXZgpejyZWYleuYm_vjXrZYsWqlkdejwXXhWwdtXqejZrhpkeuYm_vjwWXw70$l1\
/YYXqsuWrdlW_mYlZezWabi_mwy10$l1/cWWglWXZgpejyZawezZrnZnnwWndaiXe~y_mwXXhWwdtbqkiwXXhWwdtZuezZrhd\
czmmbm_nxWiqcowrZpkeuYm_vjwWXw70$l1/cWXelWXZgpejyZawezZrnZnnwWndaiXe~y_mwXXhWwdtbqczmmbWzpxXiq_nw\
rfdaiXqlycWZrnqkjwXXhWwdtfZaeV0$U/WZXkqF0$l1/bYXqsuWrdlW_XXepuyXufemjZpdWtmWnfZWjZpdyeyvZehanwpdm\
70$l1/aWacezwYakezwqZYdWnXaq_WYrftkeU0$l1/aWYeWzwZYemzwqZYdmWaehezWailejwXv30$l1/aWccezwYcismwqZY\
dmWZaqsznYgt_WYpbiqmvYgpkjwXv30$l1/ZZXq_iXZZismwqbgezmqnZuWXpbu_uWpbqszuYhdqmvYccuiXrftczmy10$l1/\
XYdYezwZhZkWfWgp70$l1/ZZXqkWwpdiamwXil_WwYclWkWmZegmwYchuuWpbqczwZclWF0$l1/ZmZeYmwXchueWpbqczwYcl\
WkWYchuuWpbqcjuXabezwZclWF0$l1/ZZXq_iXZZismwqbgezmqnZmmvYccuiXrfhyWXpbu_uWpbqszwXfp70$l1/aWccezwY\
cqczmuXiWnwZZqsmwqZo70$l1/bmZeYmwXchueWpbqczwYclWkuXabejXpbiimvYgpkjYbgl_WyXYZWjYpdqmnwpdm70$l1/a\
WchuuWpbqcjXpdWdyWoaqcnvZmdenwbgteznWcq_mwrfZmmwYgpcyWocqsmvYckuiXrftkXYrdlWF0$l1/YmZeYmwXclWkWnb\
i_mncZqkjU0$l1/ZWccejXrnZeWXZglijU0$l1/aWccejXpbauiXshZdyWoYq_eYrdlWknZldezuXXdusxWgpsuXrfimjYZet\
kzYpdm70$l1/aWckimwYchemvYitkzwZaeuiXfZismwshtczmuXajmwZchmmvYitsmwacismqYchejxrdqczmy10$l1/aWYqs\
mnZchezwqZYdmWZaqsjXrdeuiXZfismwqhpkeU0$l1/ZWchuuWpbqcjnYgdajyWcasuwXZismnYchejwrfdaF0$l1/ZWYm_yX\
WYu_yXqbi_WyWacezWpbiqmvYgpkzXpdm70$l1/ZYXqcmvYccuiXrftsmvZmZemvYcguiXrfhimwrdi_WU0$l1/bYXqcmvYcc\
uiXrftsmvZmhimwXchueXpbqczwagq_yXuZacWwacleXZrdlWF0$l1/aWchuuWpbqcjXpdWtuWrfi_WyYZeezwWeqcnwagpse\
XrbismnZchejwrhmezvZu30$l1/ZWYeejyWYeeyXrZckjU0$l1/aWYauiXfbismwshZtuWrfi_WyYZqcmuqbkeznaglmznagl\
Wzwrha_yXy10$l1/aWYauiXfbismwsht_mnYgduiXYchmzwrfdakWXaismqZchejxrbq_eYrbismXpbukzXrfdaF0$l1/ZWch\
uuWpbqcjnYgdajwYbWuiXsdcuiXrjtkewZZq_iXZXismwqfxceU0$5$0$7$4$6(4/cWYqcWXrnpenwXhqc_Zbiqc_ZZeqk_XY\
edWjWqpmmnwz10$5$0$7$4$6(4/aWYeezWYgpkmXrfdumwqpZeWnYglWXwrx30$l1/ZWclemupdmsmvZYi_Wwqbi_WWpdmsjm\
y10$U/ZWchmuWrdhWjWYbqczvYmdavxWgd_mWZetsmvYu30$5$0$7$4$6(4/ZWYeyjzZaeyjzXWmcXXqdu72$q4/$gM#0(1/$\
jG#1#0(2/ZWYW~WXuZWeiwYem72$YA/$xX1#0(1/$aS#1#0(2/ZWYeezwWYqsmwy12$YA/$xX1#0(1/$aS#1#0(2/ZWYqsmwW\
aqkmwy12$YA/$xX1#0(1/$aS#1#0(2/ZWYqsmwXaqcmwy12$q4/$gM#0(1/$jG#1#0(2/cWYqsWyaaqkXydimWjyYYmcmuqji\
WjYrnm70$U/aWYmsWzaYilWYbcmk_mmbWzpxYgdaiXe~ykmwqZYsWqlkZejwXXhWwdtfZaeV0$U/XWYocezXXhWqltXqkeuYW\
zxzWrfdaiXe~ycjmWz30$l1/ZWYokyWqbe~mWXfpsWyXXhWwdtZqkeuYm_vjWrfdaiXe~ycjmWz30$l1/ZWYaazuYeh~mWYYo\
czyXXhWwdtZqkeuYm_vjWrfdaiXe~ycjmWz32$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/bWYmsmXr\
bmejwsXeumwsZeWnwsfp70$g2$3$q3$p3(3/YWYWeWxqv30$l1/ZWYeeewsnZummqZmsWU0$l1/ZWYaajxYoZeewXaaazXqx3\
0$U/YWaceznqnZeWnqbgeewrdocF0$U/YWaclWnYglajyXXhWwdtZqkeuYm_vjWrZpkeuYe~uzXrfdaiXe~ycjmWz30$U/aWY\
eWjzaYalWWqZokXYZex70$5$0$7$4$6(4/aWYeezwZYokWXrhZdmWYcqkjYYcqkjxYcqcF0$5$0$7$4$6(4/aWYusmXrnZyWY\
rpdeiWqdeeF0$5$0$7$4$6(4/bWYeezXaitkkWXameXxrdqkF0$5$0$7$4$6(4/cWYeuWxrfqkkXZeukjZrbiWXxrhqc_WWYp\
smXagukzZrx33$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/bWYW~WYujeWXxubaeiwWe~\
WXZsv30$5$0$7$4$6(4/YWYgtmmuZWeiwYcu70$5$0$7$4$6(4/ZWYeyjyYa__muuZWWjXaYp70$5$0$7$4$6(4/aWYeejyYc\
qsuxaYZlentZqcWwYa_knuy10$5$0$7$4$6(4/aWYW~WXnhhyjXnntumuubaWzmYlZenwrftmnwYlleiU0$5$0$7$4$6(4/YW\
aYlentXeezwnZeeywYlheiU0$5$0$7$4$6(4/fWYqsmwYXqkmwZgpcmWagtcmYrjqcjwWYq_nwqXaejarjZemwYemsuXrlmcY\
xqhZmnwbgpcF0$5$0$7$4$6(4/bWYWlmXvfqWkZdoleiXqZmcWwbmq70$5$0$7$4$6(4/XmZmYmyWWdWbwWZq70$5$0$7$4$6\
(4/bWYeezyaYW~WYrduezyYYmcWwceyezU0$5$0$7$4$6(4/YbXatmmvZmamwqZoceXadqsjV0$5$0$7$4$6(4/ZWYateWrdm\
qmwsbm_WXsbcejxz10$5$0$7$4$6(4/YbXadeXvZsyzWrZsyjWrfhWvXrjpivxrbmymwsdmkexz10$5$0$7$4$6(4/ZWYmsmy\
WbalWWqbmeF0$5$0$7$4$6(4/WmbeiZuYYdvzmsXheyXmbakoxy10$5$0$7$4$6(4/WYXheyXmbakoxrXhmuZmbakoxy10$5$\
0$7$4$6(4/WmdimjXmdWYdXtZwciXppX_WeyaycF0$5$0$7$4$6(4/WYXhuyimdWYdXthZsmvvWlWYdXkp70$5$0$7$4$6(4/\
YWXadiXdtWsWnpkZejnmdimrWmdWYdXtbqkWxrbcejXaZqsjuYa_WiXnpykjwYZeyzwYecejxmbikcuZmufmxrfpkF2$1/$tJ\
$C#0(1(1/$g2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2$pX1#1#0(2(3/XXXWdmuWYqkmwXgdcjWXgdezuqXaezuqZismvYYw\
ceU0$5$0$7$4$6(4/XWWcteWrZaWjmz10$5$0$7$4$6(4/YWWmcmWqfpamwvXeemU0$5$0$7$4$6(4/aWYatmXaedlWWqbmeX\
wz13$j1/$X9#0(1/$li2#1$vo1#1$wK#1$tI#1$gI#1#0(2(2(2(2(2/$YF#2#1#0(3/bWYeejyaYqmjyZeqsXxWnheWwWexW\
eU3$j1/$X9#0(1/$li2#1$vo1#1$wK#1$tI#1$gI#1#0(2(2(2(2(2/$YF#2#1#0(3/aWYqkeyZYYlnXubaeiwWcqczXcgtmj\
my12$q4/$gM#0(1/$jG#1#0(2/YWYqkexWYqkexrXYdmuXaeiWXrjtkzmy13$j1/$X9#0(1/$li2#1$vo1#1$wK#1$tI#1$gI\
#1#0(2(2(2(2(2/$YF#2#1#0(3/YWWYlWXuZWeiwZWo72$q4/$gM#0(1/$jG#1#0(2/ZWYqsWyXaqceyXYZWjYWv33$j1/$X9\
#0(1/$li2#1$vo1#1$wK#1$tI#1$gI#1#0(2(2(2(2(2/$YF#2#1#0(3/aWWYlWXZgZdnYubaeiwWeqkiwaiqceU3$j1/$X9#\
0(1/$li2#1$vo1#1$wK#1$tI#1$gI#1#0(2(2(2(2(2/$YF#2#1#0(3/cWYeejyaYackZdgmckaagqkiwemleiXqZmcWweom7\
3$j1/$X9#0(1/$li2#1$vo1#1$wK#1$tI#1$gI#1#0(2(2(2(2(2/$YF#2#1#0(3/ZWWYdWXrZleWXrZp_WU2$q4/$gM#0(1/\
$jG#1#0(2/bWYismwYaqkjWXchejmrnleiYYgt_muXhZtXYbeiezurfhWnXrZlsmwqnheWwWe~WeU2$q4/$gM#0(1/$jG#1#0\
(2/ZWYeejyYcqceyXWmsWmy12$q4/$gM#0(1/$jG#1#0(2/YWWYdWXrZeejmy18$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$0\
/$mX1#4#3#2#1#0(5/$lh1$~4#5#4#3#2(4(1/$~H#6#5#4#3#2#1(6/$X3$Wv2#7#6#5#4#3#2#1#0(8$wf1$a1$1$1$1$_C\
$1$1$mD$1$kD$1$hA(2(2(3$B$1$1$C#0(1^$~4#7#6#5#4(4(3$tW1$~4#7#6#5#4(4#1(2(6$bP#7#6#5#4#3#2#0(7$mH$\
n2#7#6#5#4#3#2(6$zR#7#6#5#4#3#2(6$yR#7#6#5#4#3#2(6$~4#7#6#5#4(4$hR#7#6#5#4#3#2$nB$d4#7#6#5#4#3#2(\
6$s3$n2#7#6#5#4#3#2(6(1#0(3(7$a9$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(6(3(2/aWYW~mWudqWkXXe\
ZWzYcu32$j1/$tY1#0(1/$u6#1$~F#1$tC#1#0(2(2(2/aWYikWyZeikWyXWacjXaileXxy12$j1/$tY1#0(1/$u6#1$~F#1$\
tC#1#0(2(2(2/YWYWdmWYu30$5$0$7$4$6(4/bWYqcWXZgtk_YXaqk_WWexmWYrhqkF0$5$0$7$4$6(4/aWYeezyYcq_myaga\
tmWqXm_WZz10$5$0$7$4$6(4/ZWYeezyYcqsmyXWmsmXz10$5$0$7$4$6(4/YWYgdeXvZWezXYgleF0$5$0$7$4$6(4/XYXYm\
zwXZskeWrfdiuwXXqsjxqXo70$5$0$7$4$6(4/nWYeuWYshpkkZbmZfXygsWnjyjuenjylWrkqwlWrsqfrhd~Xenghgbwrxms\
ragitczynarcrgrhdgrwulueiwbepWzXnfhWzWqXmcoeocr_rwqbvgjwXnnsYwhuukjwz10$5$0$7$4$6(4/lWYa~WYbiukjy\
eoqsowhmtXZdqntmZZqndoaykefYjycgmcnuqdmsWwXwqspwqXqfjdrf~eZdrhnYzwoehvYcshpkF0$5$0$7$4$6(4/aWYqke\
yWcqcnwZaqkWYrhlWnwy10$5$0$7$4$6(4/cWYemmushxcfXrZqkeWrdmsjwaYeejxqhammwsfleXYqjpceU0$5$0$7$4$6(4\
/ZWYemjxXaWWjxqXo70$5$0$7$4$6(4/ZXXskeWrjdamwXXdWuWrbqkjxXXdWuWrbqkzusfZaF0$5$0$7$4$6(4/XYZYWzzWY\
aqwvfkddiYWom_Wub_~ahpxldejuaWaXzXmhy~fsct~cmwqZYsWqlkpcem_10$5$0$7$4$6(4/bWYWlmmudmW_Yckqc_Zeg~m\
uwvZgyjYrZgyzXrZpkentbqczmYldejwXb_cmwqZgyjaz10$5$0$7$4$6(4/YWacdeXvZWezXYglmuwz10$l1/XWYocmzXYYs\
WqlkZezmmbWzpxqXYqF0$5$0$7$4$6(4/YmZecmyXaalWWqXdmiwWdq70$5$0$7$4$6(4/YmZecmyXaalWWqXdWdwZdqshwab\
scjoZgt70$5$0$7$4$6(4/cWmcejXrdqcnwrXqmmwZgpezwvdammwrdoejtqfgijwrhq_mWYgtcfYrhtezyXaYejwYfeumwrd\
sejtqfgijwrjqkjXdeqknwcgtkF0$5$0$7$4$6(4/beXqkmwYglemwYgdduYwZWejqYglejYrjqknXrfqsnwz10$5$0$7$4$6\
(4/ZWYemzvYgZemvYgdmeWrbqkjWYchejxsv30$5$0$7$4$6(4/bWYismwXaYejXrhZmmvYgxsjWXchezWYXq_mwrXiuiXrjx\
sjYvXammXsdhmWYsdhmzwbw30$5$0$7$4$6(4/aWacejXsnZWnwXeqseXagt_WYrjp70$5$0$7$4$6(4/gWYeWzXagtkXZdgp\
cjyfYa~WYqhuezwdmafjwqtatmWqXm_Ycz10$5$0$7$4$6(4/ZWYqkeyYdqkmyWdelentbqkentZWezwqhmezmYlt70$5$0$7\
$4$6(4/YWYukentfZikWXYgyjwYw30$5$0$7$4$6(4/aWYqkentplWXxXaqkexuZWWjYbidquxqXs70$5$0$7$4$6(4/eWYee\
jwXb__WYrhdtnZsnqsmXrpdWWwYkafjwXb_kXZrhZfowqx30$5$0$7$4$6(4/fWYeejwXb__WYrhtmmwqp~WomYlpcjYbgt_n\
aqfqezwvZWWjafetmnwrbiWnwqfZnYwbiqkzZagpkF0$5$0$7$4$6(4/bWYgyjwXoZyWYrpdWmwcaaquxqfpenwrjiWjYbgtk\
F0$5$0$7$4$6(4/cWYqkWXrdmWzwsfadWocgpmjnbgxcfZrfqWjxXaqsmXrfqWzwsjt72$~2/$~3#0(1/$X3$c2#1#0(2$_7#\
1#0(2(2/dWYW~WYujiejYunyW_XggdfjXggpkWbrfZmowbgpsoaagtsoZrv30$5$0$7$4$6(4/dWYqseXZgtcnYshtsnyWYee\
jnZgpezYcitkzZz10$5$0$7$4$6(4/gWYqsmwZotmnZrnhqnwfmhvYcshtW_XYbmezYrvqkzuqbgWnwbgtfzwqZmezYrvqczW\
agtezcrZpcWYrhqcjYbghiYbrhpfZxrh~eF0$5$0$7$4$6(4/eWYqseXZgtcnYshtcmXrbwejYbitkzyXeqsuZrhumzwrnalW\
WqbiejnagqkjZditkzaz10$5$0$7$4$6(4/dWYeejyYXmezYrjqkzuYXmezYrlqkjwacqseXbgtsnZshtcnYrbcejZditkzU0\
$5$0$7$4$6(4/aWYeejyaagumwrphimwnXmkXnYgt70$5$0$7$4$6(4/aWYeejyYbiezwaohimwWehqmwbw30$5$0$7$4$6(4\
/YWXelentXqsmWYlpsmWqz30$5$0$7$4$6(4/YWacezwWWqskWYZeezwXchmF0$5$0$7$4$6(4/YYXqkWzWbelWWrdeqmwrdi\
ejV0$U/XYXqceyWZeleuYWzxzWrZYsWqlkZejwXXhWwdtfZaeV0$5$0$7$4$6(4/dWYq_iXXbisWwYXiezwYgpcjWaglsmycY\
eezvYoZvnmachWjnYgqkjYrfpkkXXeZWzaZkq_iXz10$5$0$7$4$6(4/aWXaejXZgdcjWXgdsmXrfpcF0$5$0$7$4$6(4/ZWY\
e~mWwZWWjmZeusF0$5$0$7$4$6(4/ZWYetmXwZWWjmaausF0$5$0$7$4$6(4/eWYeuWxagtknXci~ezwqnxWnZsnqkjmvdmeX\
xcgt_myYYmcWwZeq70$5$0$7$4$6(4/eWYeuWxagtknXci~ezwqnhuWYshqkjmvlqWYxfgt_nyYYmcWwZmq70$5$0$7$4$6(4\
/iYXqkWXqppeXZdiZfzwfkenzbrhpckYXxusowvfaqZxdgddomlihyzweoenzbrhdlpmmihyzwjsunzdrhdlenthqcnuqZgyz\
XrfdquxYgpkWwWexeoU0$5$0$7$4$6(4/ZWYYtmmufeWkXXYpcWwbeq70$5$0$7$4$6(4/bWYqsmXagtskWXaq_WYrhqkF0$l\
1/aWYYtmWufaakZXnleiXnfdeiwYXqczmnhqsuZrfxWF0$l1/aWYcckXXmpeeycWY~muYYpkmuqbYejwXZtejndgpsXU0$l1/\
ZWWYtWmufWakXnZacjnWgpkuuZghinwqfm70$U/bWYilmXaqlmXwamxuWnrnlmWwXeZWzmqnmmF0$l1/aWYYtmWufaakZWnlm\
WwXYpseWrfdinwYlqcjZy10$l1/aWYcckXXmpeeycYY~WXqZacjnWgpkuYrb_ejwcu30$l1/ZWWYtWmufWakXXYpseWrfdymw\
YhqcjYy10$l1/gWYW~WYrbgejwbm~meXrndnobrvmc_bigxunwuzeXknbgpWzXqbmkWwWepnYU0$5$0$7$4$6(4/XWWwkeWrZ\
hauwsfZaF0$5$0$7$4$6(4/dWYeejyaguejybmadnYrlWfzyZaaczWqXmcXbz10$5$h1$c5$q5$r5(4/YWYWdWmXehWF0$5$h\
1$c5$q5$r5(4/fWYisWXqnpuWycgyWjyfkeXjycom_YwcgmfzuqhqWZwrfZdnuZehWzWqXm_oYy10$U/YWWYtWmuZacWwZam7\
0$l1/bWYW~mWaeZlXZubaWjWqhmuXwy10$g2$3$q3$p3(3/aWacejXZitkjXZihimwWgtcF0$U/XYXmauwqhhamwy10$U/XWX\
eleuYm_vjWrXhuplmbWzpxXgpkeuYm_vjwWZeijV0$U/YWYadWuXagejwXfdWyWZbqkF0$U/aYXqciXaZmkmwYfhe_XaodWWw\
XfhqmwZgZsWoXcqcjnqhq70$U/YWYYleXvZaaiXe~ycmwqXhuvdmbWzpxZgpkeuYm_vjwYcq70$U/dWYW~WYuhuunwufqekaf\
ghfkYZehWzWqXmkewbsq70$U/cWYqsmWrplmmwaoxmWyekW~WXqZqejwWgqczmqpqezZz10$U/aWYa~WXuboezYvbeimwnfZW\
zmqdmWjZz10$l1/dWYWtmXagqkjydaalXZdgtkoyZamkWwWedazagw30$l1/bWYeejyYcqcnYrpdWWwXfheXZrx30$l1/aWYa\
duXvfqekmZolmmwZYqczWWgpkewaiqknZrx30$l1/WZXgiF0$l1/ZWYa~mWuZWWzmqfieF0$l1/fWYqsWyagqsnYrhdmmwuna\
fzZcgtkXZrluezwvhif_XYedWjWqZosobrpWfzwiw30$l1/dWYqsmXrpZiXZrr~eXyfgW~mXYgpkWarpqsownfZWowfg~ezuq\
ZocnYrnafzwgoqcoarht70$U/cYXqkWwYedWzXrbYezWqbmkWwYfqknwrpZeewYfqkmwYeqczXaghWnwqfhimwYelWjXqbsej\
Zrht70$l1/ZWWYtmXubmWkXXeZeiwaWo70$U/aWYaajXrrpuWwXodWWwXftuWYrz30$U/ZWYmsewYWeWzWqZokF0$5$0$7$4$\
6(4/ZWYeejyXbiezyXYZWzmYw30$5$0$7$4$6(4/aWYqkeyXdaduXwdai_ZbmpeyXYgpkWXrfZunwnfdaoZrx30$U/ZWYedmm\
qdaWzXYex70$U/YWWYdmWYeZqWwy10$5$0$7$4$6(4/aWYWlmXZgZlXYubakWwWiqkiwWgqkiwaiuejU2$Yr1/$xc2#0(1/$r\
g2#1#0(2/mWYqsWyagaejZrlmc_acaq_nwgeZdpahiZtpduZfYkZqgxunwufXY_ftmpXaxusuckggmrsjmurafiwee~WjZnft\
WjYqdmsmuqZmcWwtWo72$Yr1/$xc2#0(1/$rg2#1#0(2/ZWYWdmXrdaezXYgp72$Yr1/$xc2#0(1/$rg2#1#0(2/ZWYqsmwWY\
eezwy12$Yr1/$xc2#0(1/$rg2#1#0(2/ZWYqsmwXWeezwy12$Yr1/$xc2#0(1/$rg2#1#0(2/YWXaejxWXwckWWZeejxWv32$\
Yr1/$xc2#0(1/$rg2#1#0(2/ZWYW~mWYiZlWWqfWaF2$Yr1/$xc2#0(1/$rg2#1#0(2/ZWYskWyZWY~WYubaWjWqdWaF2$j1/\
$i8#0(1/$u6$J#1$e3#1$p7#1#0(2(2(2$tb1#1#0(2(2/ZWYqsWyWYlmmWrv30$U/ZWYmsWyWbelmmmbWzpxWgpciXd~WsWq\
lklejwXXhWwdtfhWXV0$U/ZWYmsWyWZelmmmbWzpxWgpciXd~WsWqlkhejwXXhWwdtflWXV0$5$0$7$4$6(4/bWYeejyaYW~W\
YrjaijyYYmcWwckm70$5$0$7$4$6(4/bWYW~WYXeddXZubaWjWnf~WXxcw30$l1/ZWYW~WmuZWeiwYeu_WU0$5$0$7$4$6(4/\
YWYaejyWYeuiXy12$ZC/$mK#0(1/$xF#1#0(2/YWchemvYiZeWwWYukjU0$l1/YWYWtmmvZWWzmqbaiF4$j1/$X9#0(1/$XA#\
1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/YWXedeXwZWWjmZamsF\
0$g2$3$q3$p3(3/cWYeuWYrftckXZeqejwrjWlWWqbyWF0$g2$3$q3$p3(3/cWYeumwqhpW_WcmdWmXrZpcWYrhqkiwdcmenw\
qhxWF0$g2$3$q3$p3(3/bWYqcWXZgtcjYuXammXagpkzYy10$g2$3$q3$p3(3/eWYeejyagiejyZiyejwemhfnwXnluowYsqk\
owqZifjZrfZmowqtmezbdoqkjwgu30$g2$3$q3$p3(3/YWYusevrXaeuurfhqywy10$5$0$7$4$6(4/YWWqkWyWYhemvYu30$\
g2$3$q3$p3(3/fWYeejyYfqkmYsnlWnwcihyXarpefjwrndquxYgdquxXgpkentXqcjZeoqsobrfp70$g2$3$q3$p3(3/fWYe\
ejyYfqknwYjyezwqnafjXZgxc_WnXaczagghmjnbiq_XarftcF0$g2$3$q3$p3(3/eYXqkWXqnhanwbiuckneglWXxubgfzZe\
eZ~mZrZgyjXbgtczmYlhmnwrfduowqZgyjWbgtczmYlZmnwrZpsuZrfqsubggtcjabgdnnwsv30$g2$3$q3$p3(3/ZYXamjXr\
b_kjWXihejU0$5$0$7$4$6(4/aWYeezXrpZeWXaglezU0$5$0$7$4$6(4/YWYmcuWqnZeWXqbm70$5$0$7$4$6(4/YWWcdeXv\
ZWejXZgZiF0$5$0$7$4$6(4/cWYqsmwZqdenwcgdumwYgdlWWqbuezZrhu70$U/XWXWdmuXWo70$5$0$7$4$6(4/lWYW~WYbg\
tejyWlaloYgeZdZbjeZ~pcceZlYbrrqkabrfhoowqjmkYbrrqkabrfdoowqjmckcnmlXpwig~Xzeqpm_YcrvqkbwsedXjyiwq\
kpwse~YjbqvqfzcrfrfjwrwqcjbqndfiaqlmsXwbepWzXqbmkWwWeZiZdrzqsugrzqcjbqx30$5$0$7$4$6(4/bWYWdmXrZpu\
mwZgdumwqbiejwbepumwZgdumwqZiejwbep70$5$0$7$4$6(4/dWYeejyaaqsmwZaqczYqjmcXXrbq_WXrf~mmwqjmc_WWetu\
mwZghWjZqlmknXrdqcnXrfZvmwqlmcF0$5$0$7$4$6(4/cWYeejyWeeejXrheejwXexWjYYghezYYgp_WXrfxWjU0$l1/dWYe\
umwsntmWZZgp_mZrjZ~mZagpcXarjlWnYrjZtmuXeZWzZZu30$l1/bWYeWjyWeqkyYZeqcjYXgxkXYYgxcF0$l1/XWYYdWWXg\
pkmWrZo70$l1/XWYcckWnXaejwXYqkeU0$l1/aWYeejyYcqsWYrndWWwYcqejU0$l1/ZWXamjXrrZeewYcqkmXrz30$l1/YWY\
dWkWYYdWF0$l1/YWYackWXaacF2$q4/$gM#0(1/$jG#1#0(2/XXXicWU4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2\
#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/fWXetmXvhie_ZZmdvXyhkaXjyjmmXjylYpf_ZYjqcz\
YqfaczXqbaczWnfZWzaliZoF4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2\
(2(2(2(3/$aB#3#2#1#0(4/bWYusWzaWYdXZvfuW_XYedWjWqfWnF4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(\
2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/eWYeWjyagu_WwaYu_WwulWfYxnnhnXYsp~WYxgqpumuqb\
mkWwWehvXV4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3\
#2#1#0(4/YWYadmWYiZiF2$WF/$vg1#0(1/$ak1#1$hY3#1#0(2(2/aWYWtmXagZtWmubakmuqXmkXZrXo72$WF/$vg1#0(1/\
$ak1#1$hY3#1#0(2(2/YWYWdmWYu30$U/aWYW~WXuheWkXnZmcmuqhuWF0$U/WXXYyV2$j1/$i8#0(1/$u6#1#0(2/ZWYeejy\
XYYlmuWelWnwXv32$kG/$yH#0(1/$eI#1#0(2/bWYW~WYrZsejyZeqejyYYmcWwZkm72$kG/$yH#0(1/$eI#1#0(2/aWYW~WY\
uhaakXXcqcjWZgpknXrZoejU2$kG/$yH#0(1/$eI#1#0(2/YWYqcWmrnZeWXrXo72$j1/$i8#0(1/$u6#1#0(2/fWYeejyagW\
~Xarpq_WYrn~WoarrqckcdmpeyXqbmkWwWetfXU2$j1/$i8#0(1/$u6#1#0(2/YXZlcmmrXaezwWYqcF2$j1/$i8#0(1/$u6#\
1#0(2/ZWYqsmwWbqckWXaq_mwWv32$j1/$i8#0(1/$u6#1#0(2/YWWukmwWv32$j1/$i8#0(1/$u6#1#0(2/aWYeejyWYiWXx\
Ygpmmwqv30$5$0$7$4$6(4/YWXetWmuZWWzXYy30$U/ZWYeWzyYWYlWWqZosWYz10$U/ZWYeWzyZWYlWWqZosmXz10$U/WWZo\
cuwXXscF0$U/XWYokewXhdammqfp70$U/ZWYW~mmuZWWjYYeleewy10$U/dWYeWjyaYosmwXgaazwuhaajYrlueewXftc_aZm\
mc_XYedWjnWgdczXdgpcWarZp_nmqZocnwgmaazmqhp70$U/ZWYeWjyYWYdXmubaWjWqdWaF0$U/XWchWWWrv30$U/ZWYaajX\
rrhumwXodaiXe~ykmwXXhWwdtXqcjuYk_XiXe~ycnwqZYsWqlkpceY_10$U/cWYe~WYujyWkncgZXjYubwejaqfWleuYm_vjY\
rZYsWwdklezuqZYsWqlkhezuqZYsWqlkdezuqZYsWqlkZejwXXhWwdtfZaeV0$U/cWYe~WYujyWkncgZXzXubwejaqhWleuYm\
_vjYrZYsWwdklejwXXhWwdtbqczmmbWzpxXgpkeuYm_vjWrZpkeuYm_vjwWXw70$U/YWYetWmuZYsWqlkdezmmbWzpxWgpkeu\
Ym_vjXrfdaiXe~ycjmWz30$U/YWYelmmudaa_mmbWzpxYgdaiXe~ykmwnfdaiXe~ycmwqZYsWqlkpcem_10$U/YWYetmmubaa\
_mmbWzpxYgdaiXe~ykmwqZYsWqlkZezuqZYsWqlkpcem_10$U/YWYWdmmqZeeew_10$U/YWYscmWrpZeewXYeezU0$U/YWYed\
mmqZikWXpZu70$5$0$7$4$6(4/fWYqsWyagimjycaiejxdmqkomqdukzyhia~WXqZmcWwioefzbXftmzwz10$5$0$7$4$6(4/\
cWYeezXXftk_YYcqc_WWkqkiwYiyejxZeqknmqlukzU0$5$0$7$4$6(4/aWYqcuWrndumwWXsckXbgZauwubaWjWnflenwZiq\
_WYrjt70$5$0$7$4$6(4/ZWYWtWmuZmejWagpsWYrXYijU0$5$0$7$4$6(4/aWYqcWXZitkkWXaqkmXrZmejxz10$5$0$7$4$\
6(4/YWXeyzyYXqsmWYlxsmWYlpkF0$5$0$7$4$6(4/ZWYeyjwYoZiWXYlxkkXZa_sjXZa_czyYYmcWwWhq70$5$0$7$4$6(4/\
ZWYeyjwYodmWntjdmWntfdlWWqbimuxsfq70$5$0$7$4$6(4/bWXelWXrZYdXXYgZdeYwjye_acmtWnwndeezuqbaejwWoqki\
wcqafzU0$5$0$7$4$6(4/XWWmseWrv30$5$0$7$4$6(4/oWYW~WYbgZ~XafgZ~YcjgZ~ZZaeZlqcgeZlofrfXlbhunjYbwunb\
Z_jtmhfYwee~WjZqhmcXwZehWzWqXufjwkuznzwiergjwnarcjU0$5$0$7$4$6(4/kWYeWjyaguejyeoefjyiouWjykeqXjyc\
WbgjypWXtnYqfm_WwYedWjWqffwqwfexvpwhuqcjwy10$U/bWYW~WYudqW_ZZmlmmuqZmcWweim70$U/ZWYWtmmufeWkXXeZW\
zYXv30$U/ZWWYtWmufeWkXXYpcWwbem70$5$0$7$4$6(4/gWYeWjyaguWjyeousobsfxuXwZemsjyYYacjWqpenzbiipsnXsv\
30$5$0$7$4$6(4/aWYusmXsfZmWwXcmsjU0$5$0$7$4$6(4/YmbaknmnhZkmiXXqkuWrfhayWrgxkjwmZaZiXrYWezWshpcyW\
hZYkmmrXdmiWrjtcjmy10$5$0$7$4$6(4/bWYdejXufWakZZgdakXdgdunwqXiejwWdukXZslqcF0$5$0$7$4$6(4/YXXatmm\
uZWWzXYw30$5$0$7$4$6(4/dWYdejXufqW_ZndqsXyfeqkeyZqqsWbrfdmownfZWnwqXafzuqpmmjZdihfjU0$5$0$7$4$6(4\
/YWYadmWYbqsjXnx30$5$0$7$4$6(4/ZWYakjXqbcezuYeZdmWYYt_WwZagejxy10$5$0$7$4$6(4/ZWaYdWXrZdmmurdmseX\
rZlWjU2$1/$tJ$C#0(1(1/$g2$h2#1#0(2$~E$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2$wA$f1#1#0(2$a3$f1#1#0(2$s2$\
f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2(2(2(2$g3$u4$w4#1#0(2(5$hD$f1#1#0(2$s2$f1#1#0(2$Z3$z2#1#0(2$_2#1#0(2\
(2(2$g3$u4$w4#1#0(2(5$gF$f1#1#0(2$iF#1#0(2(2$zC$f1#1#0(2$a3$f1#1#0(2$s2$f1#1#0(2$Z3$z2#1#0(2$_2#1\
#0(2(2(2(2$g3$u4$w4#1#0(2(5(6$uH#1#0(2(3/ZWYasjmWihmjXXipkiU5$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$lh1\
$~4#3#2#1#0(4(1/$X3$~u2$~4#4#3#2#1(4#0#4#3(4$qZ2#4#3$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3$B$1$1$C#0\
(1^$~4#4#3#2#1(4(3$tW1$~4#4#3#2#1(4#0(2(6(3(2/YWWYtmWuZacmuqXkmjmy11$_9/$g2$h2$B$1$1$C#0(1^#0(3$L\
#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(\
2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3\
$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(\
5$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2\
$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$L#0(1(2$\
iF$B$1$1$C#0(1^#0(3$L#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1\
$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$\
w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$L#0(1(2(3/YWWYlWXuZWeiwZWo71$_9/$g2$h2$B$1$1$\
C#0(1^#0(3$L#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#\
0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(\
3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#\
0(3$L#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(\
3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$gF$f1$B$1$1$C#0(1^#\
0(3$L#0(1(2$iF$B$1$1$C#0(1^#0(3$L#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L\
#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(\
2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$L#0(1(2(3/bWYackXndac_YWn~uWyZamk\
WwWe~WYwcYp70$5$0$7$4$6(4/bWYqcWWYgtc_WagdmmwuZacmuqbisWZaetsmvYiqsmYrfp70$5$0$7$4$6(4/bWYakjXrZa\
ckYYYtknwYYZlmuWetumwnjqsmXrZpejU0$5$0$7$4$6(4/YWXedWXWhdeF0$5$0$7$4$6(4/bWYeezwZotemXrndWmXrfxum\
wbw36$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$s3#4(1/$X3$kM#5#4#3#2#1\
#0(6$mH#5#4#3#2#1#0(6(2/ZWYWlmXuZacWwZem76$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$_9/$\
ZP#3#2#1#0(4/$s3#4(1/$X3$kM#5#4#3#2#1#0(6$mH#5#4#3#2#1#0(6(2/aWYemjyYcucXyXWmsmYy16$~2/$~3#0(1/$u\
D#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$s3#4(1/$X3$kM#5#4#3#2#1#0(6$mH#5#4#3#2#1#0\
(6(2/bWYeejyYeWdXZubaunwqXmejwZiyejU0$5$0$7$4$6(4/bWYYtmmwfqWkZakqc_YegtekYndmsWwXeZWzZby30$5$0$7\
$4$6(4/ZWYYtmWudmekXnZacjWqZseF3$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/bWY\
qsmXqfuckWndmWzYXaqcjU0$5$0$7$4$6(4/cWYeejyYcqcnXrnpenwceqkkaZmlmWwXeZWzacmqkF0$5$0$7$4$6(4/ZWYdm\
mwnrZmmXrZu70$5$0$7$4$6(4/ZWYqsWzWcakWXrZx70$5$0$7$4$6(4/aWYqsWyXaqkWYrpdeiWqfeenwz10$5$0$7$4$6(4\
/XXXatgWrrocerXgt70$5$0$7$4$6(4/bWYeejyagiejyZeqsXYrnhemuqXm_WZy10$g2$3$q3$p3(3/cWYW~WYbgZ~WYudWX\
_XnbaczWnfZWzZegdXF0$g2$3$q3$p3(3/ZWWYtmXrXkejyXWacjXZeqcF0$g2$3$q3$p3(3/aWWYtWmufeWkZbmleiXqZacj\
WnftuXU0$5$0$7$4$6(4/ZWYcquxsZqkentbqczyYXqkmWqbiWzU0$5$0$7$4$6(4/aWYeejyXeateYrdmezyYYdWjWqbsejZ\
z10$5$0$7$4$6(4/YWXetwv_aadye_~~~~~ezjdziaeppivdvaejWXgpseXrdeezU0$5$0$7$4$6(4/XYXadWnqXcmF0$5$0$\
7$4$6(4/WXr_cumglx70$l1/WmhWWgsctZkXWevwy_uXZt70$5$0$7$4$6(4/fWYeuWwrfqkzYuluW_agmhvWyZYhWzWbgxej\
arfdenwdgZfjwWgqsnwegdcjWbg~ejarZpsYcbiyWzwegtcF0$5$0$7$4$6(4/fWYeWzwZeqmnZqhZfzwrnZeWXZetcnYrjyW\
YwrpqkjU0$5$0$7$4$6(4/fWYeuWwrhZWnYYcmkzwrn~WoaqhtmnWrhlWXwrndeiWqnanYwrbiWnYqhtcF0$5$0$7$4$6(4/c\
WYeWzwZeqkWXqhZdWZrjammXqhtsXYbaiWzwrhp70$5$0$7$4$6(4/bWYW~WYXgZlWZrhqcWZrfxWnwcgiezwy10$5$0$7$4$\
6(4/YWXadmmqbeeewXex70$5$0$7$4$6(4/ZWWYtWmufeuWwubaWjWqhWaF0$5$0$7$4$6(4/YWWcdeXvZWejmZYhezU0$5$0\
$7$4$6(4/XWXedmmXidiF0$5$0$7$4$6(4/ZWYWdmXrZhumwXcqcF0$5$0$7$4$6(4/cWYW~WYujeWXwujWX_XYedWjWqnqeY\
wy10$5$0$7$4$6(4/aWYa~WYvZWWjXaeleXwz10$5$0$7$4$6(4/bWXatmXsdhWnybiatmWqXmcnYsdhumZqx30$5$0$7$4$6\
(4/YWYu_iXWZWmzvYw30$5$0$7$4$6(4/bWYW~mmaidejYbgpk_WWedenwnfpeuYsdqkXZrft70$5$0$7$4$6(4/bWWYtmmZi\
dezXagpkkZbmheWwWgqkiwYgqkiwagyezU0$5$0$7$4$6(4/bWYW~mmaihejYbgpkkZWnheyWqbuejwWiqczYXju_mwz10$5$\
0$7$4$6(4/bWYW~mmaihejYWhpkkZXhucuwbcqczyYYdWjWqlqWjZZgdqXxZgpkF0$5$0$7$4$6(4/aWYeWzyWeaezmaidejw\
YcmkF0$5$0$7$4$6(4/bWYeezXagtkkWXaiejYbgtkF0$5$0$7$4$6(4/aWYeejyWeqcnWrfeezXrx30$5$0$7$4$6(4/aWYe\
ezwWcqkkWXaq_mwWZmcnwz10$5$0$7$4$6(4/bWYa~WYvjeWXwubaWjWqlmmXwz12$~2/$~3#0(1/$X3#1$c3#1#0(2(2/dWY\
qsWyagWdXZuniWkbbmpumuqbmkmbrfZenwqrifjay10$l1/bWYqsWyXeqkXyXWmsmXbetcXZqv30$l1/ZWYaejWrnlmmWrndW\
mXrZpsmXagp70$l1/YWWqkmwXZskmwuXasmWXghejU0$l1/YWYYdmWrbqcWXrfdemwYgdiuwYgp70$l1/YWWqkmwXZdiywXgZ\
dmuYYaejXrv30$l1/YWYcckWXghejWYgdczWXghezmnZckjXrv30$U/YWYadWnqZeeewz10$U/YWXedeXwZYsWqlkdezmmbWz\
pxWgpcyX~xkXiXe~ysmXrhpkeuYm_vzWWgtczmmbWzpxqXYkWuYglejV0$l1/ZWYWtWmubmWkXXeZeiwbWo70$5$0$7$4$6(4\
/gWYW~WYujyWkZfmdfeyioqXjydyWlZeuZzXkanlmsXwbepWzXqbaczWqXm_omfep70$5$0$7$4$6(4/bWYeezWZgpckXZemk\
jXbgZlWWqbimnwy10$5$0$7$4$6(4/bWYWlmXaeZlWZrXuezuqjmeXwrjiejU0$5$0$7$4$6(4/cWYqsWyZaWlXZrbiuXwrnh\
eWwWexunwacWfjwy10$5$0$7$4$6(4/XWYgckWXYskeU0$5$0$7$4$6(4/XWakcWyWYaaF0$5$0$7$4$6(4/fWYeWjyagW~XX\
upeX_YdmpfZybyqcXdrflWpwqbuejwXyqcjWcgpcpbrzeXYwrv30$5$h1$c5$q5$r5(4/ZWYW~mWufWakXnZacjWqfWaF0$l1\
/fWYWtmXufqe_ZemdXnmrnlXYyjya~pbvluWzYqfm_WwYYpkWwWedazdkw30$l1/cWYqsmXrnteWydcWtmWegpcmXrf~Wowbi\
qcF0$l1/aWYqsmXrnZeWXrfiejU0$5$h1$c5$q5$r5(4/dWWYtmXXepWjycWYdoaujeXkafmtWXwZeheiwXeZWzZhu30$U/ZW\
YmsWyWamkewXcq70$U/bWYmsWzYYmcXyaiatmWnfZWzmqjymF0$U/aWYmsWyZeelWWqZosmXqhu70$l1/bWYW~mWuhuWkYcml\
mWwXeZWjZeu30$U/ZWWYtmWuZWWzXaepWF0$U/bWYeWjyYeWdXZubaWjWqduuXwy10$U/cWYeWjyYeWdXZubaWjWqdWXjZdeZ\
XjU0$U/ZWYmsWwWYeWjwy10$U/cWWhWWeubaeWwufeuWwujqeewunyeewuraX_nbgpWzXqbmkWwWelXiXYWp70$5$0$7$4$6(\
4/aWYeejyYcqcnmrndWWwYgm70$5$0$7$4$6(4/bWYeejyagWlXXubaeiwWe~WnYrv30$l1/ZWWYtWmufiWkXnZmcWwbcm70$\
l1/YWYdeiyWYdmWU0$5$0$7$4$6(4/aWcheWyZeWlnXubaeiwWYp_mvYgm70$5$0$7$4$6(4/bWYeezwZYmezurjdWWXrdmey\
wshp70$5$h1$c5$q5$r5(4/ZWXammuqhhdmWZgdmmw_10$5$h1$c5$q5$r5(4/ZWYeduXwZWejmaceeiwrz30$5$0$7$4$6(4\
/ZWYeWjyWYimjXy10$X3$~V$h1$c5$q5$r5$h1$a3$h1$fG(2$Y6$h1$nP$eP(3$mP$h1$a3$h1$fG(2$q5$r5(4(8$c3$~V$\
h1$c5$q5$r5$h1$a3$h1$fG(2$Y6$h1$nP$eP(3$mP$h1$a3$h1$fG(2$q5$r5(4(8$ym1$h1$c5$q5$r5$h1$c5$Y6$h1$nP\
$eP(3$mP$h1$a3$h1$fG(2$q5$r5(4(8(2(2/dWYeWjyageWjydgmWjyfkiWjyZYhWzWqXaczagu30$X3$~V$h1$c5$q5$r5$\
h1$a3$h1$fG(2$Y6$h1$nP$eP(3$mP$h1$a3$h1$fG(2$q5$r5(4(8$c3$~V$h1$c5$q5$r5$h1$a3$h1$fG(2$Y6$h1$nP$e\
P(3$mP$h1$a3$h1$fG(2$q5$r5(4(8$ym1$h1$c5$q5$r5$h1$c5$Y6$h1$nP$eP(3$mP$h1$a3$h1$fG(2$q5$r5(4(8(2(2\
/ZWYeejyYcqsmmrndWWwYcm70$5$0$7$4$6(4/ZWYisWyXcWlmuWeluiXXfqcF0$5$0$7$4$6(4/ZWYcezmqpdqmwZYwk_WWe\
hWnU0$5$0$7$4$6(4/ZXXetmXrZYdeYwZkWnwaid~WXrZWejwXjqcnmsx30$5$0$7$4$6(4/bWYW~mWrfWlXXsjWlXYrhiejy\
ZamkWwWexenwbiZXF0$5$h1$c5$q5$r5(4/ZWYqsWyXdemzyXYZWzmYcq_Wxz10$5$h1$c5$q5$r5(4/ZWYemjyWYhuWxXu30\
$l1/YWYedmmqZgeWxz10$5$h1$c5$q5$r5(4/ZWYqsWyXdelmuWedqmXrz30$5$0$7$4$6(4/dWYW~mmqfa~WZwnaf_ZfmtuY\
ybem_WwYedWjWnfZfewgy30$5$0$7$4$6(4/YWYYdmuYYosmWqv30$5$0$7$4$6(4/XWZYejzWYocumXgdazU0$U/XYXismwW\
nZiWzXXhWqltZqkeuYe~ujWrfdaiXe~ycWWrhpkeuYm_vjwWXw70$5$0$7$4$6(4/YWZYezWrrZeewWZcejXrZokF0$5$0$7$\
4$6(4/YWYqkeyWYcejXrZokumqv30$5$0$7$4$6(4/WYXciewz10$5$0$7$4$6(4/WYZcajU0$5$0$7$4$6(4/aWYeejyaaWl\
WWagdcjXbeqcF0$5$0$7$4$6(4/ZWWqkWyXcWlmuWeqcjWYgp_WYagp70$5$0$7$4$6(4/aWYqsWwZgZemXrhhumwqv30$l1/\
aWYYteXrZm_WYqndWmuqfqWjnZgdajU0$l1/aWYq_eXrdqczmqZguuXrhZemwqfxceU0$l1/dWWaeznYglejxrdgejWZghemw\
qhxkiYrdhuewbgqezwcgpknmrhqejZrhZWmWrdgezXrjt_eXrXiejXXgpkjxnfq_iXZfpsjmy10$5$0$7$4$6(4/XWXqcemqv\
30$l1/ZWclemvZehuyXqbi_mWpdWuyXqfxceU0$l1/bWYeejwXaq_WYrfZuWYnhpcjxWv30$5$0$7$4$6(4/ZXXadWXpXaumv\
Wgt72$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/ZWWYtWmufimWwubaWjWqhWaF0$l1/ZWYilWmXoZa\
nyagaazuuZYsWqlklezmmbWzpxYgpkeuYm_vzWrfdaiXe~ycmwqZYsWqlkpcem_10$U/ZWYe~mWxZiWnyXXhWwdtbqkeuYm_v\
zWrfdaiXe~ycmwqZYsWqlkpcem_10$l1/XWYocezWZaleuYWzxzWrZYsWe~kZejwXXhWwdtfZaeV0$l1/YWXalWXXfdckmZod\
aiXe~ysmwXXhWwdtZqczmmbWzpxWgpkeuYm_vjwWXw70$l1/ZWYokyWqbas_WXflmWwvZYsWqlkdezmmbWzpxWgpkeuYm_vjw\
WXw70$l1/ZWYdeewnbms_WZeheewuZYsWqlkdezmmbWzpxWgpkeuYm_vjwWXw70$5$0$7$4$6(4/YWWYlmmqbqkemrndeiWqb\
aazXrbuceU0$5$0$7$4$6(4/aWYqkewYcukzmWhZdmWYgdazXaitceU0$5$0$7$4$6(4/aWYWdWWZgpejwZeqkewXaukzmWhp\
70$5$0$7$4$6(4/eWYeumwqnhuWYrftmnwXf~WYxrndWWwYiyezmqnanzwy10$5$0$7$4$6(4/bWYokmmqbqkWxWYo_mwWixk\
jWXfZeewXflWXwrXaajxWYo_mwWixkjyXYokmmqZocnYqhdeewsZaajYrZuszwXYocnwXideewqndWWwYYo_mmqfq_WxYYokn\
wYixkjXXftejXsbaajwy10$5$0$7$4$6(4/cWYaajyZeqWjyckWtmuYZqcjnWgpsWYrZpsmYrfhWnwbgp_uWagtczWagpejwW\
eqcnwqdYWnwrfpeewZYoknwZipeewcgpmjxrfaajYXfdajZeetcnmqjpeewcgpmjxrv30$5$h1$c5$q5$r5(4/ZWYeWjyZYYl\
WWqbieewy10$5$0$7$4$6(4/ZWYokmwXnhamwWYqczWXfdeewXflmWwrZaajxXYo_mwXixkzWXflezWsZaajwy10$5$0$7$4$\
6(4/eWYqkewYcukjYXfdezmqhuWzXshZlXXrZosXYshtmmwXfxWXxrheezmqfZfjwbYosmwXfxuXwaitc_WnXmsnXrZo_nYsh\
xumwXf~eXxrjiezmqfdfjwYcqkewagukjU0$5$0$7$4$6(4/dWYW~WYXeZtXYufWX_XYedWjWqnenzZfehnjU0$5$h1$c5$q5\
$r5(4/bWYeWjyaYqWjycYYtmWqXmsXYbedajU0$5$0$7$4$6(4/dWYYtmXuhuWkaaimckbfemckYZehWzWqXm_oZfedajU0$5\
$0$7$4$6(4/YWXedeXvZWWzmqXkmWwXfx70$5$0$7$4$6(4/dWYmkewYgda_WYepezmuduezmubyezuXkqcowqZyezarZpkmZ\
rfZWowcgdcjWfgxejwWiqkiwWgqczXdgdajafit_mZrZocoashlunwXfpsnwqdaazZrZocoYqpukjU0$5$0$7$4$6(4/aWYem\
jmsnZaXzZeqmuxqpheentZqcjWqdumF0$5$0$7$4$6(4/aWYemjmsZZdeYwfieXntfdtmmYldejwWelmXV0$5$0$7$4$6(4/Y\
WXetWmvZWWzXYiZiF0$5$0$7$4$6(4/YWWYtWmuZacWwZauceU0$5$0$7$4$6(4/XWXedWmXiZiF0$5$0$7$4$6(4/bWYWtmX\
aitejyXWmsWYbixejU0$5$0$7$4$6(4/aWYeuWxrnZemXaihejU0$5$0$7$4$6(4/cWYemjyagimjydiimjyYYacjWqnuuWxz\
10$5$0$7$4$6(4/cWWYtmXaiZlXZvnquXxudeeiwXeZWzabeukF0$5$0$7$4$6(4/cWYemjyagemjyceu_nyYYmcWwcmimzU0\
$5$0$7$4$6(4/cWWYtmXvhuWXxulmmjavdeWzWqXm_naait70$5$0$7$4$6(4/cWYemjyagimjyZiadYmudeeiwXeZWzadeuk\
F1$0/$5$0$7$4$6(4/ZWWYtWmuXoekXXeZWjYbcukF0$5$0$7$4$6(4/bWYemjyaWY~WYxXyWeyZaaczWqXmcoZait71$0/$5\
$0$7$4$6(4/ZWWYtWmufWakXXYpcWwbeimzU0$5$0$7$4$6(4/cWYemjyagimjydiimjyYYdWjWnfxuWxew30$5$0$7$4$6(4\
/bWYemjyaWY~WYxXWynyZaaczWqXmcXaslq70$5$0$7$4$6(4/cWYemjyaaqmjyceu_nyYYacjWqdWnjZz10$5$0$7$4$6(4/\
bWWYtmXaiZtXmuhuukWZYhWzWnfZWzYaiZfF0$5$0$7$4$6(4/cWYemjyaWYtnZZiZlXavdasWwXYpcWwdeucoU1$0/$5$0$7\
$4$6(4/ZWWYtWmuXoekXXYpcWwZgucnU1$0/$5$0$7$4$6(4/bWWYtmXvhWa_Zbeuc_XnbmkWwWYp_XYsnq71$0/$5$0$7$4$\
6(4/ZWWYtWmufWakXnZmcmuqfimzYz10$5$0$7$4$6(4/ZWWukmwYaukF0$5$0$7$4$6(4/ZWWukmWsbqkF0$5$0$7$4$6(4/\
cWYemzXrntmXxagda_WcgdunwnfZumwqXmezuqbuuXxrdmmjU0$5$0$7$4$6(4/hWYemzXaixckZdoZfYbstqckbhitfzYdid\
loYdiZdnXqbmkWwWYpkXcjixvZxrx30$5$0$7$4$6(4/hWYemzXaixkiycka~nagilfjybkusobsxqkkbbkuckYZeheiwXeZW\
zYiwu_Zdsht70$5$0$7$4$6(4/XWXadmmXidiF0$5$0$7$4$6(4/WXZgyjxXb_cF0$g2$3$q3$p3(3/bWYeejyaYW~WYrjaij\
yYYmcWwckm70$g2$3$q3$p3(3/cWYeejyagWtnZufaa_aXnpumYrfhenwqZyejwWgqczYeg~euwy10$g2$3$q3$p3(3/aWYW~\
mWudqWkXXeZWzYcu30$5$0$7$4$6(4/fWYqsmwWcmeXwqjyWjwrXsckWfYeezXrfdXF0$5$0$7$4$6(4/eWWYdWXrdqsmXrZq\
sWYbimczZeepkjmrv30$5$0$7$4$6(4/dWYeejyaYqWjyZeqsXwYl~uWarfZlentbqkentZqcjWqjeyjaaoqcjU0$5$0$7$4$\
6(4/cWYeyjyZaYlXYcgZtmuXb_kWarlqkjwXf_cWarhqkjwXf_kWarlqknwrfdavxXmqsnwrZpcYZrfmsuxZmyejwy10$5$0$\
7$4$6(4/dWYeyjxYbqczXYlxcnYsjqkkWXaeyjxYdqcjYYltmXxdgpkF0$5$0$7$4$6(4/cWXatmXaixknyYcmmjyYbaezwYX\
iezwqlimzvYetWYntjhymwqjeyjxcgtmXxegumjxrb__nvYetWoYshhyzXpbmszU0$5$0$7$4$6(4/bWWYdeXwfismWXgdcjn\
XWqkjwbieyjxYbqczXYlx_mwbcusnYZixkjntfisWwbiqmzwYlhuiXqjt70$5$0$7$4$6(4/XYbYezwaXqcewy10$5$0$7$4$\
6(4/lWYqsWxYdqcnwbiu_XxrfZnzaXghmuXrfqkXZslukjbsjp_YcrxufzWrhpcYwqpaejWXghvYcrxufzWrhpcjwsXs70$5$\
0$7$4$6(4/aWYaazwYfhmkYXndquxXgZWzYaa_smXYldquxqhxsF0$5$0$7$4$6(4/bWYemuxXb_czwvfeyzWshWlWWqheyzX\
aa_kentftsjZz10$5$0$7$4$6(4/aWYqcWXYltc_WZa_cXxrZimuxWjtc_WnXmsWYYltmzwYcqcF0$5$0$7$4$6(4/aWYqcWX\
nb_kjyXceyjYshduWntdukjyXYZWjXaa_kXxrbiejU0$5$0$7$4$6(4/YXbscyXmufWmwrZcezmahdamwrjZkWembeynwrfdq\
uwmdWnpWWgtkuWrZoizmWgtsjnmbikswrfpkenrZY_mXsYqkuWrhZ_WeyaWejxrjZ_WyyYWaWxrfZaF0$5$0$7$4$6(4/YWYu\
kWWsfZaF3$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/iWYW~WYrdqmnwdmqczwurifowuxuXowuxifjZgglfjymq\
q_narrqc_ZmymckZbYpcXwZehWzWqXm_naggp70$5$0$7$4$6(4/iWYeuWYshpkXZrlWXzwfeucjbZeukjwqhifjwqpimzYcg\
ZfjwbsqczmgehWzXaitcjWXetmnwdgpcjxWx30$5$0$7$4$6(4/YgdlXmvYgdmzWgddXmwmbmiWWrhxcjmy10$5$0$7$4$6(4\
/cWYqkiXsXiWWYrjtkXXsjpcWnXgZWnwqhZumwsftWmWrjpceU0$5$0$7$4$6(4/XZXYmzwaXqkeWrjpceU0$5$0$7$4$6(4/\
YWWqkmWrfZuiXXchWjU0$5$0$7$4$6(4/YWYaleXvZiamwqdosWoZgt70$5$0$7$4$6(4/cWYa~WYvjuWzZvjye_YeopuWwYe\
dWjWqlqWjbz10$5$0$7$4$6(4/XmZecmyWWdmiwWZq70$5$0$7$4$6(4/XmZecmyZXqciXlamkvWrlocwWrx30$5$0$7$4$6(\
4/YeXqkmwXYqk_Wbbq_fwrZWrmwrpdWWwYgkezpqhluiXz10$5$0$7$4$6(4/YZXqkmzXWiimwYw30$5$0$7$4$6(4/fWYqsm\
Xpbqk_YXaqkkYdmu_iXdou_iXshhf_YcchezYeou_iXequ_iXshd~WXqZmcWweuq70$5$0$7$4$6(4/dWXetmXqdhWnvYoZqu\
XrfqkkYpbyWYxpbW~nvYmenzvYmpumwaaqczWbgdcjWbgpknZpbqknahilsmagilsWxrx30$5$0$7$4$6(4/ZWYmsmyWbedeX\
vbeejnYYqkjwYbWezwqdmWzvYgismU0$5$0$7$4$6(4/YWXedeXvbcWmwrXgymwYgt70$5$0$7$4$6(4/WXb_suwXv30$5$0$\
7$4$6(4/YYbYezWsb_kjnWgdmjU0$5$0$7$4$6(4/WYZgyzwXv30$5$0$7$4$6(4/caXqkWxYbqsjXqfYezWYex_WYrfqezWY\
etsjxZeqcnYrZeWzwsfxceU0$g2$3$q3$p3(3/cWYW~WYuhuW_XemtWYyacacjXnfdeiwWehvXU0$5$0$7$4$6(4/dWYckmwr\
biejwagZenWrhhmnuZgtcjwWgmmzWrhhWXZsdqkjwy10$5$0$7$4$6(4/ZWWYtWmufiWkXnZmcWwbcm70$5$0$7$4$6(4/cWY\
W~WYuZuezYrXuezZrfZmnwYgpcXZrleWzwbiq_nXqhp70$5$0$7$4$6(4/dWYW~WYujquWwunquWwuraXkYZeheiwXeZWzbfu\
30$5$0$7$4$6(4/fWYeezWZgpmuxrftWjZdidWowqfpsnWYgpkmXrfeyzwqZWfzZsXqWjwqjZiF0$5$0$7$4$6(4/ZWWYtWmu\
faizmYgdtmWnfZWzYaw30$5$0$7$4$6(4/aWWYtmWufWakZbmleiXnfdWjWqlqeF0$5$0$7$4$6(4/cWYcmjXrnpmmYrnlmnw\
ZeqkkaZimk_XYedWjWqpueF0$5$0$7$4$6(4/XXZgyjxXZgyjxWglsmwXb_kentXq_iXrfdientjdquxrXismwsXksWU0$5$0\
$7$4$6(4/cWYm_iXYchWjnWchejxadqcjYsfqWjWXelsWXpbmsjwadqkyYYXismwsjpceU0$5$0$7$4$6(4/aWYeumwqplWnw\
Wfqc_WWehumU0$5$0$7$4$6(4/YWWwsuWWitcjnWhhimwXXqkiwsfZaF0$5$0$7$4$6(4/ZWYYdmuYcmkewYcmkWwy10$5$0$\
7$4$6(4/bWYeWjyYeqWjyXYZeiwbimcXwYu30$U/aWYW~mmqbmcXyXWmcXXqZokXU0$5$0$7$4$6(4/hWYeejyaguWjyeieWj\
ygsiWjyigymjyksWdqcuvaakodghqnwnfhinwqboejwYdqcjnYgpsuWrfhamwnfhiqwXfhqqwXfpsuarbgfzmqhp70$5$0$7$\
4$6(4/cWYW~WYujeWkYcmdnXyacacjXqZmcmuqpeXF0$l1/fWYaazwYcqsjYvjyW_agmuc_beilWnwbiqsjyZamkWwWedazbe\
eukF0$l1/YXXaWWxqZq70$U/ZaXaazwaZqk_XardWWwXfpqmwaepymw_10$5$0$7$4$6(4/ZaXqkmvYghmkWaZqsmvYglmF0$\
5$0$7$4$6(4/caXqkmvYgpqmwZchejyYdhumwachezYwluWkXXeZeiwadqcnvYgZnF0$5$0$7$4$6(4/cWYeejyXee~Wnpbue\
jybmisWyZYhWzWfgdfzuqXqezuqbksWarpismwdy30$U/bWXeteXrZqcwXrZqkkuYYzZiXe~ykmwWeZsmplWhWwdtbqczmmbW\
zpxqbgqmwZgpkXZqbqsuwqnoejnbimkjwZfhejV0$U/YWecezyYXqkewYZqcgXrx30$l1/cWYWtmXagZtXXvhuejavdeWzWqX\
mkeweoq70$l1/eWYW~WYbgZ~XZrhuezybeatoauvaX_YnfaczXqbmkWbrfZWpwqZocpcrjq70$U/aWYadWnYcqkjwXfdWXXrf\
pmuXrfdajXrx30$5$0$7$4$6(4/ZWaksmWrndumyXYZWjoZgpeF0$l1/bWYqsWyacWtnXubaeiwWcqczXdgxWF0$l1/aWYeej\
yYcqcnyXWmkewYgq70$l1/bWYqsmXrptuWYrndWmuqZosmXrjq70$l1/bWYatmXvhuekmZoZaYzacmsmWrfpWmwqXiejwXfZf\
nwfkqkF0$5$0$7$4$6(4/hWYqsWyagW~XarpWtoZstWlpZuxymzduhacnuqdmsWwXYpcWwhuq_Zxckqsjey10$l1/bWYqsWWX\
ghmzXagxczXagpcF0$g2$3$q3$p3(3/fWYW~WYujeakafYZ~YacgZlZcggZlXdrfyejcrrqkiwZkqkowigdczmYlhunwggtfz\
wqZgyzXkg~ezwnfdquxZkqcpweghfzwnfdquxXkqcpwggtkiwXb_cmZrrqkjwcyq_Xnfgpfzurv30$5$0$7$4$6(4/WYdhmym\
alp70$l1/YWYWlWmuZacWwZWo70$U/YWWYtmWrXYlWWnfhuWXrv30$U/YWWYdWXrbaejmy10$U/YWWYlWXrXYlWWnfhmmXrv3\
0$U/YWWYdWXrZeejmy10$U/YWYqkuWrnZeiXXaqcF0$U/bWYeejyageejyXiqcWYrZpsXXrhmejU2$q4/$oW1#0(1/$jG#1$w\
g1#1#0(2(2/XWYYdmWXv30$5$0$7$4$6(4/aWYqsmWrnpuWXrndeiWqheumwy10$g2$3$q3$p3(3/aWYeezXYgxckWXammzXr\
v32$j1/$X9#0(1/$u6#1$~F#1#0(2(2/cWYcejyZYoejyaausXydmW~WXnfdWjWqlqmzay12$j1/$X9#0(1/$u6#1$~F#1#0(\
2(2/bWYemzXrnteeXrdaijxagZlmuWexmWU0$5$0$7$4$6(4/aWYW~mWuZqejWbgpcnYrdqejU0$5$0$7$4$6(4/YWYqcmmrn\
ZeWXrZm70$g2$3$q3$p3(3/bWYusmwXndWXxbgda_WnXmsXXZitcXXZitszYZixejU0$5$0$7$4$6(4/bWXetWmufiWkZdgxW\
uwudeWzWqXm_XarjmcXV0$5$0$7$4$6(4/YWWYtmWuZWWzmqdaqF0$5$0$7$4$6(4/fWYeejyaguejyegeWzydgqcXwbghfnw\
vnafjacchezyjsWlXYqdmsWwXeZWjdjmqkF0$5$0$7$4$6(4/aWYqsWwZqZqmyXWqsmXrfm_mwbcqkF0$g2$3$q3$p3(3/bWY\
qcWxYcucnwsXaeexYcuszwWeusmXshpcF0$5$0$7$4$6(4/YWchemWrZaejWWgpkF0$g2$3$q3$p3(3/cWYW~WYujieXxuley\
jauZgyzXrZgyjXrZpkentZqkiwWepmXxYldXF0$g2$3$q3$p3(3/ZWYeejyYa_smXrndeiWqdeyjXy10$g2$3$q3$p3(3/YYX\
amjnthZeWxy10$5$0$7$4$6(4/XWWYdmWXjdiiU2$j1/$XZ2#0(1/$u6#1$~F#1$tC#1$YZ2#1#0(2(2(2(2/ZWYasmwuXaum\
uYgp70$5$0$7$4$6(4/cWYqsmXrpdemwXaqckYbgxmnwdkqkjyYYmcWwZcq_XarlWfzwz10$5$0$7$4$6(4/YWYWdmWrZaezW\
Ygp70$l1/YWYmkmuqXm70$l1/ZWYqsWyWaaezXy10$l1/YWXadmmqbaazWXfxsmmqz30$U/ZWYelWXZgZ~mmrdmezyXXhWwdt\
bqkeuYm_vzWrZpkeuYm_vjWrfdaiXe~ycjYay30$l1/XWWqkeyWYismmy10$l1/ZWYeejyWYimmwy10$U/aWYeejyaaWlmuWe\
qczYaghWF0$l1/XWYdiiWrv30$5$0$7$4$6(4/bWYeezXrphenwYcmezwuZWeiwYcuezU0$5$0$7$4$6(4/cWYW~mWagZlXZu\
bWfzZrZWfjwWmq_mwqnqejaakqkjU0$U/dWYW~mWaeZtnZupqW_YdedXkYZeheiwXeZWzbfu30$U/aWYokWzZeW~mYXfZtmWn\
fZWzmqdqmF2$ZC/$mK#0(1/$xF#1#0(2/eWYW~WYujmWkadmteYyesWlZZujqWjYqdmsWwXeZWjdju32$ZC/$mK#0(1/$xF$i\
R#1$dc1#1$zm1#1#0(2(2(2$sb1#1#0(2(2/YWYqkWWrv32$tm1/$zt1#0(1/$_a2#1#0(2/aWYW~mWuhmWkXXeZWjZau32$k\
G/$yH#0(1/$eI#1#0(2/aWYW~WYufeWkXXYpcWwcem72$q4/$gM#0(1/$jG#1#0(2/ZWYeejyYcqsWyXWmsmXy12$q4/$gM#0\
(1/$jG#1#0(2/YWYYdWXrbaejXy10$5$0$7$4$6(4/bWYqcWXZgtc_YXaqk_WWexWXXrhqkF0$U/ZWYWtmXuXom_mmbWzpxYg\
dkeuYm_vzWrZpkeuYm_vjWrfZsmplWhWwdtdqczmmbWzpxqXkmF0$5$0$7$4$6(4/bWYeejyaYWtnYvbaWjWqlqWnwz10$U/b\
WYeejyaaqejyZiq_WYrnheyWqXmsnXy10$U/aWYe~WYwZWWjnqfeWzYZex70$U/aWWYtWmuZmezuWgqczXbghWnwy10$U/aWX\
qkWXrnpWeyXWeejwbaq_WYrv30$U/ZWWYdWXrZZymwYYqcF0$U/jWYqsmwZmtmnwdgpW_agmpfZyioq_pwbm~XqwdglXkfcmx\
enuqfigjcrbrkowqdmfjfrpq_ownfhuqwfgpkWcrtqkiwWoqcowqdvfjcogdfzwhWrcZfrpqkjU0$U/bWYqsmwZmteWyXWiej\
YrfxumwagtWF0$U/WYXcyV0$U/WXZcyV0$U/cWYW~WYbgZdXXujWfewXfZ~muYedeiwWmqczYfYokewegp70$U/aWYW~WYubm\
WkXnZmcWwaim70$U/ZWXetWmufWaknbgpWzXuZYsWqlklezmmbWzpxYgpkeuYe~uzWrfdaiXe~ycmwnfdaiXe~ycjmWz30$U/\
aWYmsWyaaaWjyXWmkXYy10$U/aWYmsmXqnZmmWqdmWjU0$U/XWWWejwXfZeewWYocmmqht70$U/ZWYeejyZcqsmXrpdeiWqZo\
cXYrbq70$U/XXXediXf~WsWqlkZejuYkxbiXWz~kmWrhpciXf~WsWm_lZWmwrfdaiXe~yczmXYqsF0$U/cWYqsmXrfqezwuXa\
mmwZgqcXZrhp70$U/aWYeejyaaiejzXYZWzmqhemF0$U/ZWYeWzmqnZeiXXflWzWy10$U/bWYW~WYufuW_XdmlmmuqZmcmuql\
qWF0$5$0$7$4$6(4/cWYW~mWuhiW_ZbmdvXyaYleiwYedeiwWehfYU0$5$0$7$4$6(4/aWYW~mWudqWkXnZacjWnfxeXU0$5$\
0$7$4$6(4/XWXedmWpbmcuWXYokjV0$5$0$7$4$6(4/aWYisWyYcqcuXrnluiXWdhWknagpeexrjqceZrnlmmuqZmcmuqfqmn\
wYhqknmsh~ejwy10$5$0$7$4$6(4/XWWYdmWrZisWmpbm70$5$0$7$4$6(4/YWWYteWXghezwYXeezwnfhimwXYwkjXrXgejU\
0$5$0$7$4$6(4/dWYeumwqnhuWYrftmnwYhqknmsh~ejwuZWWjXckqseZrjaqzwegpcF0$5$0$7$4$6(4/YWYokmvYWisWxrX\
aajWXflsWWpbukjyWYaajXpbauiXshhimvYglimwqZocF0$5$0$7$4$6(4/ZWYYtmXXeZlWWqbYWnwrfZWnwagpcWYrdqcjWZ\
gpkWYrfqczWaglejwYZmezwqZiejwaYo_mvYeisWxrfaajYXflsWYpbukjU0$5$0$7$4$6(4/eWaYeznXaqkjwZepejwbaqsu\
YrhaqzwcgpckaYcqc_WZXuezwqbeqmwZpqczYqjqczZaghynwdYwkjarfp70$5$0$7$4$6(4/cWYeejnXgdeexrdqcjyYcqse\
XrbaqzwagpseXZghqmwYYwkjYrft_eXZgtczmqhqcjZZghqnwcYwkjYrfZlWWqbcmnwrfhmeXrdkWnwrfdajZrf~WnwYlq_nm\
shtejwy10$5$0$7$4$6(4/bWYqsmmqZqcknXgdeexrfqsuXXft_mmqZwkjYrnpumwYfqcnmshtejwYfiejnagpeexrhqczwZf\
iezwqZosnwqfaazXrboeewrfaazmshtejwubakmuqXmkXYrbsezYXjtsnwqbsWnwYhqknmshxejwrdsWnwrfdazZrflWnwYdq\
_mmshxejwy10$5$0$7$4$6(4/aWYeWjyZYYtuWYgtezwYZqezXrhpseWYgtezwqbYenwZgtcjnYgheexrhqsuXXft_mmqZwkz\
Yrv30$5$0$7$4$6(4/cWYeejyagmsnwXnxmnmqhhezmulaazYrZYdvXdgdfzwnfgunwagtcjXbgpcvXdgdfjarhdczXfgZfjw\
XoqkiwaXyezYrpqkzuqdafjarnqcjWbgdfjarf~enwYlq_nmshpejwYlqejndg~eexrfqczwZlqezwqZokowqlaazYrb_eewr\
laazmshpejwy10$5$0$7$4$6(4/hWYeWjyaguWjycmeWjygsqcZnqtqckbbimczaqxeajcrzuXjwWfZdnXqbmkmuqXmcYcjgh\
ypwqv30$5$0$7$4$6(4/cWYW~WYbgZ~WYujyejaYf~ejyZamkWwWepeYnqnqcF0$5$0$7$4$6(4/dWYeumwqntmWZagpc_Xdg\
qczXagqcjabgpckXnZmcWwdcannwqv30$5$0$7$4$6(4/bWYeWjyWeqknWagpkXXagp_WYrfp72$~2/$~3#0(1/$X3$c2#1#0\
(2$_7#1#0(2(2/ZWYeejyYcqkeyXWmsmmy12$~2/$~3#0(1/$X3$c2#1#0(2$_7#1#0(2(2/YWYYtmmuZWmmwqdeezmy12$~2\
/$~3#0(1/$X3$c2#1#0(2$_7#1#0(2(2/YWYWlmmuZacWwZYo72$~2/$~3#0(1/$X3$c2#1#0(2$_7#1#0(2(2/XWYYdmWXv3\
0$5$0$7$4$6(4/dWYa~WYbgZdXXvlWXkbdmpumuqbmkWarZpcWbrflnowcw30$5$0$7$4$6(4/cWYeWjyaguWjyccWdoYudas\
WwXeZWzZau30$g2$vf1$Z3$h1$c5(2$~k4$h1$c5$Zg1(3(3/aWYeejyYcqcXyXWmsmYy10$g2$vf1$Z3$h1$c5(2$~k4$h1$\
c5$Zg1(3(3/dWYWtmXrfqsWycgWdoapfWtovaguejyaYlWjXggpkWarfZWowqrafzYy10$5$0$7$4$6(4/YWYdmkWWZeWjV0$\
X3$s7$0|$tV$s7$s7$0^$s7$~6^(3(2/YWWYdWXXehWF0$5$0$7$4$6(4/ZWXetmXrZctuWWgtseXrdmezwYbqkF0$5$0$7$4\
$6(4/ZWYqkeyWbedXXXjdtmWqZWejwbeqkuU0$5$0$7$4$6(4/bWYemzXsnheXxYcuc_WWYpsmXcitmjU0$5$0$7$4$6(4/ZW\
WYdWXrbieWwrbiejU0$5$0$7$4$6(4/ZWYemjxWYusWwy10$5$0$7$4$6(4/eWYeumwqptmXyZmuWjyZqW~WXqZmcmuqtefYw\
ckqczU0$5$0$7$4$6(4/hWYW~WYujyW_adquckcjeuckdhkmc_YmgdcXerflWqwqbWgjwXWrcjWmgpcadrXjfZxfe~mzwy10$\
5$0$7$4$6(4/eWYeejyagW~XXupWnYxutWXzYcgddnuZeheiwXYpcWwesq70$5$0$7$4$6(4/cWYmsmXrbmejwvjmeXwuZWWn\
wnfhuWwakqkF0$5$0$7$4$6(4/aWYeejwZoZqmXrpdWWwYgq70$5$0$7$4$6(4/bWYeezwXmdWnwbeqk_WWehenXagpkjZbgl\
WzU0$5$0$7$4$6(4/bWYeejwZohenwYcqk_WWehenXcgxkF0$5$0$7$4$6(4/bWYeumwspZiXYrpdWWwYiqejwZawezYrfpen\
wsx30$5$0$7$4$6(4/aWYeumwspZyWYrpdWWwYcq70$5$0$7$4$6(4/ZYXqkmwYihamWrhhmjU0$5$0$7$4$6(4/ZWXaWjXrp\
ZWuWZghumwqx30$5$0$7$4$6(4/ZWXaWzyWdelWWrXguWwagt70$5$0$7$4$6(4/cWYeezyWda~mYvXomkZeohfYybeiejwYY\
qczWZgpcmarZpsnahgt70$5$0$7$4$6(4/cWYW~WYuhimnZrjdtmuXeZWzYZkWfjxz10$5$0$7$4$6(4/dWYW~WYuhimnZrny\
ejwqpheyWqXmknXfkmcowqx30$5$0$7$4$6(4/bWYeejxZoZemYZgpcXXZgpknXrft70$5$0$7$4$6(4/dWYW~WYuhimnZqnq\
czyYYdWjWqhiuXaqpqczU0$5$0$7$4$6(4/kWYW~WYujyW_agmhapcshhqpwlgpsuZrpqWjxhWvcjxnmpmuXrZpsWwXYpcWwY\
xunzwY~qcqwqb_ezabex_oesfxsaU0$5$0$7$4$6(4/eWYmsmXrbiejwqfmsuYrjiejwaeZdmWZeqcjaZeqczYqfZnWxsbwez\
ZagpkXwy10$5$0$7$4$6(4/bWYeyjwWYeyjxqbiejXZgpcjYqbYejnYglejwaep70$5$0$7$4$6(4/gWYmsmXsjhanwbiqczZ\
qnhioYshhqowdgpsuabitsnZrfZnjxemdWWwYrumzwYtqcowqbgvXarftsmXqjpeXxqjdXF0$5$0$7$4$6(4/ZWYW~WXrZgej\
yXWacjXacqcF0$U/WZXgiF0$5$0$7$4$6(4/aWWYtmXrXkejybaWtmWnfZWjZagqcF0$5$0$7$4$6(4/dWYmsmXrpZqmyaiqk\
eyWhelYbunueowstalXYZgpsmWrZpsWWrfxWobrx30$5$0$7$4$6(4/bWYeejyaYWdXZubaWjWagpsXYdgp70$5$0$7$4$6(4\
/bWYWtmXagqsjyXYZeiwaaukXZrv30$5$0$7$4$6(4/ZWYqsmyWWkeWXrjt70$5$0$7$4$6(4/nWYeqmXshpezYsbwezZrjts\
earlqcjygaeyowYvyWzwegxkjnfgZfjwvzivmdmetszXnavkjwvfeipwmYnsjfpipkjYYhumzwdghqpwggpcYxrnleiXqZmcW\
wmeq70$5$0$7$4$6(4/XXZZezmnhdiiyWYaiiU0$5$0$7$4$6(4/dWYW~WYuhuWkaZmtWYyhkWlnuaelWjXnfdeiwWepvYU0$\
5$0$7$4$6(4/ZWYeduXvZWWjXZipeF0$5$0$7$4$6(4/YWWYdeXuZWWjXZu30$5$0$7$4$6(4/ZWYqkeyWcqkWXrdqkuXrv36\
$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$s3#4(1/$X3$kM#5#4#3#2#1#0(6$\
mH#5#4#3#2#1#0(6(2/YWWYtmWuZWWzXWv36$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2\
#1#0(4/$s3#4(1/$X3$kM#5#4#3#2#1#0(6$mH#5#4#3#2#1#0(6(2/bWYeWjyaYqmjyXWmknXaexmjU6$~2/$~3#0(1/$uD#\
1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$s3#4(1/$X3$kM#5#4#3#2#1#0(6$mH#5#4#3#2#1#0(6\
(2/cWYeejyagaWjydcmejyYYdeiwWeZnnZsv30$5$0$7$4$6(4/XWXeteWrXgimwz10$5$0$7$4$6(4/ZWXadeXvXoekXXeZW\
jnqXgaXwbelWjV0$5$0$7$4$6(4/YWYedWnXghmzW_10$5$0$7$4$6(4/ZYXqkWxYqZWeXZehimwsz30$5$0$7$4$6(4/aWYq\
smmqZqckWaYeejwaceejXqfp70$5$0$7$4$6(4/hWYqcWXYdqkjXagpkXwrnduXarhleowgeddXcYhqsXwrhpmeXbgtsWZrft\
c_YhgpXzYjawezZqht_Warfd~muYedWjWqfevowrfqezU0$5$0$7$4$6(4/aWacejXqhlWjWYZqkjWYgp_Wwy10$5$0$7$4$6\
(4/aWYqsmwZaqckWXaiezwacqcF0$5$0$7$4$6(4/bWacejXqhlmuWrbmkjyWgqknWYbq_WwrhtmeYYgtcnXrftcF0$5$0$7$\
4$6(4/fWYa~WYYhqsXwrpZaoyWfalubvlqX_YacqcjXXgpcWcrZpcZdrjmcpaYrq_Ywrhtvnwqx30$5$0$7$4$6(4/bWYeezy\
Zaq_WYbgtk_WWehWnYrjqkF0$5$0$7$4$6(4/bYXqkmwYglWXxrbYeWXZeukzwrhp70$5$0$7$4$6(4/aWacimwrbqkknXbqk\
zXrnoezyXWmsWqbgt70$5$0$7$4$6(4/XXXmsuxXjZeexYlp70$5$0$7$4$6(4/XWYYWjntjZeexYlp70$5$0$7$4$6(4/WYd\
lWgU0$5$0$7$4$6(4/XYZYezwWghieWrhZejU0$5$0$7$4$6(4/XeXqcgWrv30$5$0$7$4$6(4/aWYeejyYcqkeYrpdWWwYYs\
ezU0$5$0$7$4$6(4/ZXXqkuWrpleeyXWeejwaaqkuXrx30$5$0$7$4$6(4/YWYaazyWYaqjXz10$5$0$7$4$6(4/ZWYYtmmqX\
dWrXrpdWWwZamcyWqeqkF0$5$0$7$4$6(4/cWmcezyZYoezybchuWydYwsnwXndXXZqpdnuyWpetnYqvoejwZYpsWwgrismwq\
ZWejwYdefzwnfhiWbpbqkjwiYocyWqmqkF0$5$0$7$4$6(4/WXXpWmaqdycumgdxujV0$5$0$7$4$6(4/YWcheWyWYhmwviYg\
ziZtZq_iXrv30$5$0$7$4$6(4/ZWYqsmuXgZdmWYglmmwnv30$5$0$7$4$6(4/WgdxWiYWom_WU0$5$0$7$4$6(4/XWqksXyW\
YZcXWfelWjmXy30$5$0$7$4$6(4/ZWYeejygdZpmXrpdeiWqrkccXz10$5$0$7$4$6(4/ZWYqkeygdxxmyWde~WrpjWdidWWW\
WmmszisptXXlwmXrZhemwqXxXWWWWaqjdpzyjeupcWenwrfhziicgqkF0$5$0$7$4$6(4/ZWYqcmmtnZumwXaq_mwXcqcF3$~\
2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/ZWYqkWyZYeejyXWmcnXy13$~2/$~3#0(1/$uD\
#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/YWYYdWXrZeejXy12$j1/$i8#0(1/$u6#1#0(2/aWYqcuWrnlWn\
wWfqc_WWYpsmXrfqejxWv32$j1/$i8#0(1/$u6#1#0(2/YWWYdWXrZeejmYgp70$5$0$7$4$6(4/aWYWtmXuhmWkXnZacjWqj\
iWF0$5$0$7$4$6(4/dWYa~WYuhuuiXdmaazwrnpenyZamkWwWepWovYoefewrht70$5$0$7$4$6(4/aWYeuiXZghuiXqhZdmW\
ZchmWYXftkjU0$5$0$7$4$6(4/bWYisWXrppmmvZoluyXZche_ZZixe_XYedWjWqnquiXcgtuiXqx30$5$0$7$4$6(4/XWYcd\
mWpbqkmvZYismU0$U/ZYXqkmyZYmsWyXaYezuqZo_Wnagt70$5$0$7$4$6(4/cWYeejyaguejyckq_WYrpheyWqXmsnXz10$5\
$0$7$4$6(4/aWYaduXvhmekmZolmmwXWqczZagxenwz10$5$0$7$4$6(4/fWYeuWwrfpenwcgqczyYmqsmXaetckbdgxWYwdg\
ZtmWqXaczXaqqczbegt70$5$0$7$4$6(4/bWYeejwZeqkkmYcqk_WWeheXZrx30$l1/ZWYaiywudaW_WWepumuy10$l1/YWYq\
kuuXgZdmWYgheiU0$l1/YWYcckWYgdmmwXZhejU0$U/YXXYWzWqZocmWqZokF0$U/bWYeWjyYeadXZvbaWjWqbo_WZdedazU0\
$U/aWYeejyaYW~WYrdiWvwpfqckXXeZWjZaemizvagp70$U/ZWYqcWWahlcnwudeW_WWaqcjXaghmWordpejU0$U/bWYeejyW\
eqknwXeqezwZamenwrhp70$U/YWYadmmqZaajXXft70$U/cWYa~WYrhWtXXvnuW_XYedWjWcgpkewcoqknU0$U/ZWYW~WXvZa\
cWwXfpmm~10$U/aYXqkWzZYe~mYaYoczyYYmcWwYflmnU0$l1/YWYqcuWrnZeimXaqcF0$l1/bWYeejyaaiejwbcqc_WWetmW\
wceqcF0$l1/aWYeejyWYmumwqfeWzXrv30$l1/eWYdW_XagtW_Xdm~uWygsqsnZnhZdnXnfhWzWnfZWzbighXF0$l1/aWYac_\
XamdenwWaqcjYYgtumurv30$l1/aWYaqmwqnhuWwamdWWwYgm70$l1/YWYYtmmvZacWwXflmmU0$l1/XWYYdmmqZaiF0$l1/Y\
WWYtmmuZWeiwXfhuWV0$l1/YWYelWXuZYsWqlkdezmmbWzpxWgdczmmbWzpxqdimF0$U/bWYYtmXuhimWwuheynwXfd~WXqZm\
cWwXf~mearbokF0$U/aWYW~WXwZacWwbedajYbamsF0$5$0$7$4$6(4/bWYeejyaasejyYjqcnwYnhmnwXeqknwqXmejwccqs\
eYrv30$5$0$7$4$6(4/bWYcejXrplWnYrntumwXnheWYrfZunwqdaynwz10$U/aWYWtmXqZmWjyXWmcnYy10$U/aWYelmXqbm\
WjyXWaczmqhmmF0$U/YWWYdeXwZaaiXe~ycmwqXhuvdmbWzpxZgpkeuYm_vjwYcu70$5$0$7$4$6(4/jWYeezXagxckXZghmm\
wuhuezYbYtckafoqsYbrjZdpcjgxnpwsnlvowciqc_dlgdfowuZbgjmWhZ~pdrXYijyqyaYjysgXtoaqnaczZnfxeiwbYpcnu\
qdmsWwXYpcmuqtyYF0$5$0$7$4$6(4/jWYeezXagpckZdmqcoZrfZlXZrhiejyhuqfzcigpc_YcgtunurnlXpwcWsc_dmgdXu\
wubnvZwufjYkadYpsXwbYpcXwYdqkiwYbqkiwXYpcmuqpqYF0$5$0$7$4$6(4/ZWWYdWXrbaezXWhp70$5$h1$c5$q5$r5(4/\
ZWYqcWXrrZmmWrdaejV0$g2$3$q3$p3(3/kWYeejyaguezZegxckbhuqckdlmdYXcsndYYylWrcpcrnZfowhuqc_ZnjmkXwae\
leiwYedWjWnflgbU0$5$0$7$4$6(4/YWchemvYedakWXchWjXpbaiF0$5$0$7$4$6(4/cWYa~WYubmW_ZamdvXyacacjXnfde\
iwWehfoU0$5$0$7$4$6(4/ZWYqcuWrndumwWdqc_WWYpsmXrbmejU0$5$0$7$4$6(4/YWXWdWXrZhemwWZqcF0$5$0$7$4$6(\
4/ZWYYleXZgZlWWqbiWnwy10$5$0$7$4$6(4/ZXXaejyZYWlWWZgdczmacqcF0$5$0$7$4$6(4/ZWYYtmWufiezmZgZtmuXYp\
cmuqZsWnwy10$5$0$7$4$6(4/ZWYqsmWrnlmmwXZsc_WnXaczmYcqcF0$5$0$7$4$6(4/aWYYtmWufqWkZXnlmWwXgqcjWbgp\
kXZrZcijU0$5$0$7$4$6(4/aWYW~WYuZmezuWcqkiwZgqsWYrv30$5$0$7$4$6(4/YWWYdeXwZWWjXZy30$5$0$7$4$6(4/YW\
YeduWuZWWjmZy30$5$0$7$4$6(4/aWYW~WYudqmkXXYpcWwZgu70$5$0$7$4$6(4/YWXi_WzXctemvZolmWXpduyjxYctWiXa\
ZyczymZybiXifysmwXXhWvWtZqcjWqfimF0$U/WZdsiF0$5$0$7$4$6(4/ZWYauyXclxsjXphWsWoXkd~WXuZaaiXaZycmXrd\
q_mwZgtczmmbmimxWeqcnwagpezwqZYsWoXkZumwZglejYrhpkeuYecujWZgpejYrfqkjwXXhWvWtXiezXrfqcnwrfhumXpdu\
yjxZctWiXaZyczU0$5$0$7$4$6(4/cWYW~mXrbWlXZulWviXulmWkYndmsWwXeZeiwdkqsYbrv30$5$0$7$4$6(4/XXb_cmwW\
a_cF0$5$0$7$4$6(4/aWWYtmXagZdeYbgZtmWnfZWzXau30$5$0$7$4$6(4/YWWYdWXrZZqmWrv30$5$0$7$4$6(4/cWYW~WY\
uduW_YZmdvXyaYlWjXnfdeiwWYpkYby10$5$0$7$4$6(4/aWYqkeyWcqcnwndmezWZaqcnwrv30$5$0$7$4$6(4/aXXaejwYg\
dakYZmdWWXrdqcjYYcqknwnZocF0$5$0$7$4$6(4/aWYWlmXuhiekXnZmcWwcgq70$5$0$7$4$6(4/ZWYqkewYoZeuWYgp_mU\
0$l1/YYXqsuWrdlWjnaZi_mwrbYejwsXo70$l1/ZWchuuWpbqcjXuXeqmvYgpkmvYedajXpbieF0$l1/YWchuuWpbqczmuZky\
jWrZkyzWpbqcjnZlpsmvYWs70$5$0$7$4$6(4/YWYeyjwXa_cjWXep70$g2$3$q3$p3(3/YWYqkiWXgdcF0$g2$3$q3$p3(3/\
YWYackWnXcmWwy10$g2$3$q3$p3(3/YWXaejWXgdcjU0$l1/ZWclemupdmkmvZai_Wwqbi_WWpdmsjmy10$l1/bWYeezXagp_\
iXZba_iXrftcXWrXeuiXrdisWYrjpWmwrfpcWYrfWmmwZYqczvYckuiXrftcWXpbq_mvYeqszWpbiazwqfxceU0$U/ZWYmsWy\
WaaWzXy12$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/ZWYeejyYcqceyXWmsWmy12$j1/$xG#0(1/$Y\
F#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/YWWYdWXrbaejmy10$5$0$7$4$6(4/cWYW~WYujyWkaaimk_XnbaczWqXmcY\
Ycet72$j1/$i8#0(1/$u6#1#0(2/aWWYtWmufWakZacmc_XnbaczWqXacjZdu32$j1/$i8#0(1/$u6#1#0(2/eWYeejyaaqej\
ydcWfjygcuWjybqqkXZeetckYndacjXqZacjWqrmXF0$l1/ZWYidWmXoZanyagaazuuZYsWe~klezmmbWwtxYgpkeuYWzxzWr\
fdaiXm_zcmwqZYsWqlkpcem_10$U/ZWYilWXZqpmmyXXhWwdtbqkeuYm_vzWrfdaiXe~ycmwqZYsWqlkpcem_10$U/ZWWqkmy\
ZcqkmWrndWWwXfpWnwZw30$U/cWYilmXXmtmXyYfqcYwZkmcknZghWzWnfZWzaqZosnZz10$U/aWYWtmXvhmWkXXeZeiwXflm\
nU0$l1/XWWclmuWtZeeuYm_vzWrZYsWqlkZejwXXhWwdtfZaeV0$U/XWXelWmxZaaiXe~ykmwXXhWwdtXqczmmbWzpxqXYqF0\
$5$0$7$4$6(4/XYZsseWrfdieWrdhejwYXqsumrfxcemWiZaWxrjpceU0$5$0$7$4$6(4/XXXmcmvYa_cjWXfdteWrbcijnXg\
pkumXglsmwqbcejnXhpsjmz10$U/WWXgdiXf~WsWqlkZezmmbWzpxqbYiF0$U/XWYokezXXhWwdtXqciXf~WsWqlkdejwXXhW\
wdtfhimmqx30$U/XXXaajzXXhWwdtXqciXd~WsWqlkdejwXXhWwdtfhimmqx30$5$0$7$4$6(4/YWYmkeyWYgezmXZqsjU0$5\
$h1$c5$q5$r5(4/aWYW~mWuhiWkXnZacjWqjqeF0$5$h1$c5$q5$r5(4/ZWYWtmXvZWWjXaw30$5$h1$c5$q5$r5(4/aWXatW\
mubmekZamlmWwXeZWzZcw30$5$h1$c5$q5$r5(4/bWYW~WYuhie_XdoleiXqZmcWwcmq70$l1/ZWYalmXuZWeiwXfleiYnx30\
$5$0$7$4$6(4/aWYmsmXshhuWxXfpcmWqZokjWXfdWjXWYmkewrZo_WWXedazwshp70$5$0$7$4$6(4/cWYiyjzZaiyzybciy\
zydgWloZaeZXzyacmsWwXeZWjbcy30$5$0$7$4$6(4/cWYeWjyaYsmjyagWdXaupWXkYZehWzWqXmknmz10$5$0$7$4$6(4/Y\
WYdeyuuXaeiXy10$5$0$7$4$6(4/eWYgyzWrZgyjXrflWnwZgq_WZrfhyjxqpdWowagdWkYfgtejYufefjZrfWtuXrbgejwXY\
pcmuqbouoweitsYwdgtuowfixuowqlqkF0$g2$3$q3$p3(3/ZWYYtmXufeWkXXeZWjYXv30$g2$3$q3$p3(3/dWYeejyYcqsW\
YpbquiXqhZ~mXdgqejZcgpkzwrdquiXcchWzwufismarfisWaciq_nZrftkjyZYheiwXeZWzYpbefjYy10$g2$3$q3$p3(3/c\
WYisWyZeisWycamWjyYmqkWarfZWowqnyejaachmnvYetcF0$g2$3$q3$p3(3/aWYqkeyWYq_mwZgZemwagpejwXYeumXrfme\
jwrhtkmXpbmuiXqhp70$5$0$7$4$6(4/ZWacezwYehyjXYlZemwqv30$5$0$7$4$6(4/aWYmsWyZeWlmuWYpkXXZep70$5$0$\
7$4$6(4/aWYeyjxYXscjXYlxsmwZchWjWYidWWXsjtsuxZchWjWXWukjntXksWwsXosjmz10$5$0$7$4$6(4/XYZYezwaXqsu\
uWgpcF0$5$0$7$4$6(4/cWYdmWnZgtkjwagqkuwrfqezWYhhezXrXukjU0$5$0$7$4$6(4/cWYeezyacatXXbeddYYXfZ~WXq\
ZmcWZrZpcoacgt70$5$0$7$4$6(4/eWYa~WYbixejwdmuejwvdmeXZslqczyYYmcWwZoeXowqx30$5$0$7$4$6(4/YXlskeWr\
ZcijwrhgijwbZqszoXgdyvwXXqkumrftsjrXhxcjmy13$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/YXdpWmwXmZ\
eiXXu30$5$0$7$4$6(4/ZWYctWnXgddyWreatmWqXmcyWqgiWjYsx30$5$0$7$4$6(4/bWYusmXqZucXwvXauWYqhmkF0$5$0\
$7$4$6(4/YXZtaWxqfceexrfZWvWrjZqjwWv30$5$0$7$4$6(4/YWYucWWqXaWjwaXqsjwWv30$5$0$7$4$6(4/aWYqkeyZee\
duXwduW_XYYqcjWbgdcjZbgdqF3$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/aWYqsWxW\
YqcmXrjZdmWYglmzWYeukjU0$5$0$7$4$6(4/bWYa~WYbgZlXZrja~nXvdeWzWqXmsnYz16$~2/$~3#0(1/$uD#1$lA#1$u9#\
1$a3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$s3#4(1/$X3$kM#5#4#3#2#1#0(6$mH#5#4#3#2#1#0(6(2/bWYW~mW\
aiZtnXbiZtmWqXaczYdu30$5$0$7$4$6(4/ZWYatmXvZWWzmqbmeew_16$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$0/$mX1#\
4#3#2#1#0(5/$g2$n2#5#4#3#2#1#0(6$zR#5#4#3#2#1#0(6$yR#5#4#3#2#1#0(6(3/bWYW~WYujmWkXnZmcWwdcusXYsv3\
4$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$X3$cH$B$1$1$C#0(1^$~4#3#2#1#0(4(3(1$lR$B$1$1$C#0(1^$~4#3#2#1#0(\
4(3(1(2/bWYemjyaYW~WYsjumjyYYmcWwcWo74$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$X3$cH$B$1$1$C#0(1^$~4#3#2#\
1#0(4(3(1$lR$B$1$1$C#0(1^$~4#3#2#1#0(4(3(1(2/aWYW~WYuheWkXXeZWzYau30$5$0$7$4$6(4/YWYWleXvZacWwXbq\
72$~2/$~3#0(1/$X3$c2#1#0(2$_7#1#0(2(2/ZWYeWjyWYemzXy10$5$0$7$4$6(4/YmlWWetzmqhmmnhhzybWchezWsfZ_X\
WWwjdazYYYmzwqZWqjwmlWWetzmqhWmXXukeWshxkjwWv30$5$0$7$4$6(4/cWYeejyagukewZghumwvbyekXnZmcWwckukew\
bgZfF0$5$0$7$4$6(4/aWXetmXsZocnyXWq_WYsZosmwbaqkF0$5$0$7$4$6(4/cWYukewYgle_YcodWWwcgu_XYsdemjYrft\
70$5$0$7$4$6(4/YWYeijxYZqkeWrjpceU0$5$0$7$4$6(4/YWYcWjxWXaiWwsjpceU0$5$0$7$4$6(4/YXXaejxYXqkumrjp\
cmWrXeijxqXo70$5$0$7$4$6(4/bWYW~WYnpxumuvXwm_XYedWjWqnuWjYnx30$5$0$7$4$6(4/bWYW~WXnptmnuvX_m_XYed\
WjWqluWjYnx30$5$0$7$4$6(4/eWYW~WYuhuWkYemhvYyfgW~ocujqWjYqdmsmuqZmcWwfwm70$5$0$7$4$6(4/YWYackXXmd\
WWwZcacF0$5$0$7$4$6(4/ZWYac_XXmdWWwZeacF0$5$0$7$4$6(4/XWWac_mYlZezWWv30$5$0$7$4$6(4/XYXqkewWnZimy\
XXhWwdtZqkeuYe~ujWrfdaiXe~ycjmWz30$5$0$7$4$6(4/XWXedWnXglimwz10$5$0$7$4$6(4/ZWbYezyYa__myXWm_Wntf\
eqmwqx30$5$0$7$4$6(4/ZYXq_eWrphuuWrflmuxvZWWzXYbqcjYYlt70$5$0$7$4$6(4/aWYemjnZgxckWXaoejwYcucF0$5\
$0$7$4$6(4/aZXqkmyZea~mYaiZtuntbqkuntZqcjnZlZejwWjqmjnZgxkF0$5$0$7$4$6(4/ZYXq_eWrphmuxZccejxvZWWz\
XYlpmeXrjt70$5$0$7$4$6(4/ZWbYezyYceyzyXWm_WnYgxcXntx30$5$0$7$4$6(4/bWYWtWnZgpcnYsndWWwYaoejwbiucF\
0$5$0$7$4$6(4/bWYa~uXrfalXZulmuWxuZkyzXrbkyjXrfhyuxXgpsuntXqcjmbeuseZrjt70$5$0$7$4$6(4/bWYa~WnYgp\
cXyceeWzyYYmcWwdemsnU0$5$0$7$4$6(4/YWXedwWrbe~uWrZgyjWrfhuWntz30$5$0$7$4$6(4/ZWYdm_XYmdWmuqXgWXw_\
10$5$0$7$4$6(4/YWXetWmuZWeiwWbiWjV1$fm9/$X3$oe3#0(1$0|$tV$oe3#0(1$oe3#0(1$0^$oe3#0(1$~6^(3(2/YWWY\
dWXXehWF0$5$0$7$4$6(4/ZWYmsmWsfZmWwy12$~2/$~3#0(1/$X3$c2#1#0(2$_7#1#0(2(2/cWYeezXqZmezYqhtkmvYWeW\
nwrhdWWXbgtkjwWcaWnwbetkjwy10$5$0$7$4$6(4/ZWYgyjzYcaWjyaaWteXrZmcWwaYw70$5$0$7$4$6(4/XWYYluWqZglm\
uWedaeV0$5$0$7$4$6(4/aWYeejyaYWlmuWYpcnXrhm70$5$0$7$4$6(4/YXb_cmwXb_kmwqZgyjWXetcF0$5$0$7$4$6(4/X\
Xb_seWrhdquxYhZejU0$5$0$7$4$6(4/mWYW~WYrhWdnZrnWlXbrtWdocszW~ocqXXlqZqbXlqfvXgnkhkmZhcnthdYkbnpmc\
ouqlacjZqhacjYnflWjXXgdcjXWgdczckgpozcugtfswwa_kjwhet70$5$0$7$4$6(4/cWYeuWwaetmuxqhtkWWYcmkzwXWqm\
uxrhpcmWagtcjU0$5$0$7$4$6(4/dWYqsmwZchejWXgZlXZZgZ~XaZgZloXudeunwdgpkmZrlqsnwqXyezZrhqsnwqnyuiXrf\
qejU0$5$0$7$4$6(4/cWYW~mWXgZdnYrZYtmZrnqsnwagdsmZrnqsnwZgdczWdgZfjZrZpcmZrnqczZegxejYpbq_Xarv32$~\
2/$~3#0(1/$X3#1$c3#1#0(2(2/aWYeWjyaYWlWWqhiWXwy12$~2/$~3#0(1/$X3#1$c3#1#0(2(2/bWYqsWyZeWtXXubaWjW\
agp_XYrjm70$5$0$7$4$6(4/ZWYWdmXrZcyWxsZq_WXrv30$5$0$7$4$6(4/fXXukmvYgZmmvYgpkeWsXq_mvYgxkeWsZYmjY\
pbqcmYpbqczmWiZejZpbqszwWYYmzZpbqcWapbqczmWiZejZpbqszwqfdaWxpbmuiXrXisWapbqcjnXXukjWrlismYpbmsnvY\
iluiXsb_kjwXXukmvYgZmmvYgpcjxWx30$5$0$7$4$6(4/fWYq_iXWWeezXpbqcWXrfismwshpcmvYYgmzYpbqsWYpbqczmYi\
hezXpbqszwckm_iXqnisWwYWqezvYgpcjZdelsWapbmcmvYYismwWgq_iXqXeezXrdhWjmqfxcuU0$5$0$7$4$6(4/ZWXamWw\
qjZeWwWjpsWmsfZaF0$U/ZWYe~WXYhZlmmYlZezuqZgyjYrfdajXay30$U/ZWYe~WnYgZlWWnfdajXZepmF0$U/ZWacejyZYa\
lWWqZocnXZet70$U/YWacejyWYemWwy10$U/bYXqkewXgZmmwXeZtWYqhWlmuWYpsWYrjmseXrZo_mwbep70$U/ZWacejyZYe\
lWWqZocnXZex70$5$0$7$4$6(4/ZYXammwqhdajnXWaajxXaqczwXfpsuWrbgezmqhxceU0$X3$yO$2$dB(2$XE$2$2$xD$XC\
(4(2/cWYqsmXrfqezwrXeWnwrZienwrhp70$U/ZWYWtWmXfp_WyXYZeiwaaaajU0$U/aWacWjWrfheewvfae_mZldejWqbkyj\
YrfdyuxYcqkjwbd_czYaYokF0$U/aWacWjWrfheewvfaejnYedejyXWmkewYgeejwaYokF0$U/cWYW~WYujeakZdcmc_Xfghe\
owqZafjwWoqcjZfghiXwfgp70$U/XbXqcyWueZWfWZfdazmqhpkewxXaaiXWz~cmwXXhWwdtfZaeV0$U/bWYemWwZemkjwuXa\
mmXZetWXwrfp70$l1/bYZckjWXihWmWsjt_WYsbiWXxshpcWYsbWWXxshleWxYcamjxrfxcjnWZocnWsdWmzwshpceU0$l1/Z\
WYeejyYcqkuyXWmkewYYs70$l1/YWYcdeXvZWezmqbiezXz10$U/aWYeWjyXealmuWepWzmqdqeF0$U/aWYW~mWuhiWkXnZac\
jWqjqWF4$WF/$vg1#0(1/$rp1#1(1/$op1#2$tk1#2$co1#2$cn1#2#1(2(2(2$qq1#2$qp1#2$Wp1#2$~q1#2#0(2(2(2(2(\
3/$uq1#3#2#1#0(4/aWYa~WXaeZlnmubaeiwWYpkewZgu70$5$0$7$4$6(4/bWYW~WYujeWXwvbaWjWqlmmXwz10$5$0$7$4$\
6(4/ZWYdWkXZmdWWwWZwsmwau30$5$0$7$4$6(4/XWYwkymWip70$g2$3$q3$p3(3/YWXukmwWYdejU0$5$0$7$4$6(4/aWch\
emvYagejxZchWjyWYaejXYghymwsfmejwy10$5$0$7$4$6(4/XWYcc_WXndaiXm_zkmwXXhWqltXqkiwXXhWwdtfZaeV0$5$0\
$7$4$6(4/bWYWtmXagZdXZrZYtmZrZyejwWiqczXdgxWF0$U/XWYokeWXft72$j1/$X9#0(1/$u6#1$~F#1#0(2(2/YWYucey\
WYeWF2$j1/$i8#0(1/$u6$ol1$1$_g4$j1#1(2$p7$_g4$j1#1(2$zg4$i8#1(1#0(2(2(3$nk1$_g4$j1#1(2$~I$1$1$u2$\
1$sC(2(3$zg4$i8#1(1#0(2$vI$1$1$e8(3(4(2/ZWYWtmXuZWWjXau30$U/ZWYqsWyWaaezXy10$U/aWYeejyaYWlmuWYp_W\
Yrhm70$5$0$7$4$6(4/bWYeWzyZea~mYqjatmWqXm_mZz10$5$0$7$4$6(4/bWYa~WXvhuWXwvliW_XYedWjWqlqeXwz10$g2\
$3$q3$p3(3/fWYeejyYfqkmYqnlWnwcehyXarpefjwrndquxYgdquxXgpkentXqcjZeoqsobrfp70$g2$3$q3$p3(3/fWYeej\
yYfqknwYjyezwqnafjXZgpc_WWYpkYbrbmsuYcg~Wowqhp70$g2$3$q3$p3(3/eYXqkWXqnhanwbimcknegxuXxubgfjYbiZ~\
mZrZgyjXbgtczmYlhmnwrfduowqZgyjWegtczmYlZeowrZpsuZrfqsebhgtcjabgdnnwqv30$g2$3$q3$p3(3/ZWYmsevrZai\
iXYgtkjWXbqkjXrjhqywuXamWwYbtsmmndqkzWXdqkjxZghqywy10$g2$3$q3$p3(3/ZWWqkuuuZgyjWYgtkentXiezwqbiWj\
nohleuuXYqkzwYYcezwXgxsevrv30$5$0$7$4$6(4/cWYisWXZgtk_YcmluiXagqkzXpbaizyZmW~WXqZmcmuqnquiXz10$g2\
$3$q3$p3(3/YWYwkWxWYckmuqfp70$5$0$7$4$6(4/ZWYqkuyWcismwZcheWXrhluiXXht70$g2$3$q3$p3(3/bWYikWXrdmc\
kXpZiejYqbaajyXYZeiwcausnmndacjwy10$g2$3$q3$p3(3/YWcdemwWY_ckWXcdmmwXu30$g2$3$q3$p3(3/YWYWtmmuZWW\
jXXv30$g2$3$q3$p3(3/ZWYicWXrnhuiWZgdiuxuZWWjXXv30$g2$3$q3$p3(3/bYXqkWXsnhuWxYfqknwuZgyzWrZgyjWrfh\
eXZrv30$g2$3$q3$p3(3/bWYucWXsnhanwZYuknwujuezmnnhemZrZpcmXrfZenwnflWXxYjq_nwy12$ZC/$ju1#0(1/$xF#1\
$ku1#1#0(2(2/YWYuceyWYheWU2$ZC/$ju1#0(1/$xF#1$ku1#1#0(2(2/aWYqsWwZWqckWnfaezWYgx_WU2$j1/$X9#0(1/$\
u6#1$~F#1#0(2(2/bWYeezXrntmWYrndeiWagpcXZrdemjwZu30$U/YWYadmmqZeuV2$YA/$ky1#0(1/$aS#1$mu1#1#0(2(2\
/YWYaijyWYeWF2$YA/$ky1#0(1/$aS#1$mu1#1#0(2(2/aWYeumwrnZeWXaglejU2$YA/$ky1#0(1/$aS#1$mu1#1#0(2(2/c\
WYqsWyacW~WZdgZtmuXeZumwqjiuXarhp72$YA/$ky1#0(1/$aS#1$mu1#1#0(2(2/YWYWdmuYYm72$YA/$ky1#0(1/$aS#1$\
mu1#1#0(2(2/aWYeejyaaiejyXYZWzYYu32$YA/$ky1#0(1/$aS#1$mu1#1#0(2(2/aWYqsWyaaWlmuWaqkiwaaqejU0$U/ZW\
YeejXqrZmewXaaazXrx32$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/dWYeWjyaguWjyegeWjyYYmcW\
wfkmWjaqhmcF0$l1/aWYeumwsnZimyXWmkewbeq_mU0$l1/cWYeumwsntmmXnjqsjyZea_nwsdmenwsnheyWqXm_nXy10$l1/\
aWYackWZgpumuXgxcnXYgxcF0$l1/ZWWYtmWZeZlWWqdmWF0$U/aWYaajyZeeeewqbmkewvZacWwXfpmmYqdmkewz10$U/ZWY\
mkewYYockWYZqczmqbaazWZedazU0$U/bWYW~WYXfZtnYZedazyYYdeiwWedazZbcmkF0$l1/WXZccuV0$l1/ZWYeWjyZWYlW\
WqbiWF2$YA/$ky1#0(1/$aS#1$mu1#1#0(2(2/YWYWtWmuZWWjXWv30$U/aWYeWjyYcmcnmqndeiWnfdazYYy30$U/ZWYWlmX\
qbaajyXXhWwdtZqkeuYm_vjWrZpciXd~WsWqlkpejwXXhWwdtfZaXV0$U/aWYaajwYmpuWyXWaczXqZosmY_10$U/ZWYW~WXX\
fZlWWnfheewau30$U/aWYW~WYudaazYubaeiwWeleewbu30$U/cWYa~WYvjye_Zcemc_XYedWjWnfdajZaedfF0$U/aWYW~WY\
ufeWkXXYpcWwcem73$j1/$1/$tJ$C#0(1(1/$u6$dc3#2$cH#1(1$v2$cH#1(1$b2$cH#1(1$ow1#1#0(2(2(2(3$i~2$cH#1\
(1$py1#2$1$u2$1$sC(2(3$lR#1(1$jZ3#2$1$e8(3(4(2/bWYW~WYujiW_XcmleiXnfdWjWqnuWF3$j1/$1/$tJ$C#0(1(1/\
$u6$dc3#2$cH#1(1$v2$cH#1(1$b2$cH#1(1$ow1#1#0(2(2(2(3$i~2$cH#1(1$py1#2$1$u2$1$sC(2(3$lR#1(1$jZ3#2$\
1$e8(3(4(2/aWYW~WYuZWWjYYetuWwy13$j1/$1/$tJ$C#0(1(1/$u6$dc3#2$cH#1(1$v2$cH#1(1$b2$cH#1(1$ow1#1#0(\
2(2(2(3$i~2$cH#1(1$py1#2$1$u2$1$sC(2(3$lR#1(1$jZ3#2$1$e8(3(4(2/aWYW~WYuZqejWYgpsWYrdqejU0$5$0$7$4\
$6(4/YXXqkmwWYqcF0$U/YWYaijyWYheWU0$U/aWYW~WXuhmWkXXYpcmuqduWF0$l1/YWWaizWWhpcF0$l1/YWYWijWXhpcF0\
$U/ZWYmcWXqpZeewYcq70$U/cWYW~WYrZmkXyagq_Wwakq_WwubaeiwWe~WnYegpcF0$U/aWYWdmXrdaejYqdeejYqv30$U/a\
WYeejyacWlWWZgdcjXZgqcF0$U/bWYWtmXagZtnYubaWjWbgdczXbkqcF0$U/bWacejXqnpmuYrnlmXzbag~WXnfhimwqXmke\
waku70$U/aWYW~WXuheWkXXYpcWwXfxenU0$5$0$7$4$6(4/aWYeejnXgdeexrdqcjyYcqseXrbaqzwagpsmXrbgumwpbqczy\
XWmsmXaghyWYrdhejwz10$5$0$7$4$6(4/XWYoceyWZeleuYm_vzWrZYsWqlkZejwXXhWwdtfZaeV0$5$0$7$4$6(4/YYXqcm\
mshdejnWgZeexrZqcF0$5$0$7$4$6(4/YYXaezvYghamWrdhejU0$5$0$7$4$6(4/YWXaezyYXqsuWpbqczWYgheewYZaqzwq\
hdmmmqhheWnrftkF5$~2/$qT#0(1/$1/$tJ$C#0(1(1/$1/$X3$vg9#2$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6#4(\
3$nz1#2$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6#4#1#3(5(2/cWYW~WYujmmWwulWX_XnbaczWnfZWzZbedXF0$g2$\
3$q3$p3(3/aWYW~WYubmWkXXYpcmuqjmWF0$g2$3$q3$p3(3/gWYW~WXuhmW_ZcmdXXbqnpnYntnhnZylwWlqduZgyjarZgyz\
ZrfdquxcgpkenthqczmYlpejwZedquxYgdczmYldezuqXmsaby10$g2$3$q3$p3(3/aWYqsmXqb_kmwuXammwZaqcXXrfhyjU\
0$g2$3$q3$p3(3/aWYemjyWeqcnWrfeuWxrv30$5$0$7$4$6(4/ZWYqsmWrjdWmwXaqsjU0$5$0$7$4$6(4/aWXetmXrZYdeY\
wfiejZvdeezuXWqcjYdiqkF0$5$0$7$4$6(4/cWYeWjyWeqkXYYgxsXYZgxczYcepemwsv31$YP/$X3$i4#0(1$c3$i4#0(1$\
tH#0(1(2(2/aWYeejyYeqkeyXgqkiWagdcjYYgqcF0$5$0$7$4$6(4/aWYemzXrnhuWxaghuWxvZWWjXZeukF0$5$0$7$4$6(\
4/XXXi_myYXqkewXbcuyXrx30$5$0$7$4$6(4/XXXateWrXWejwWYismwqZcuyXz10$U/aWYctmmvfeuWwvjqeewvdeWzWqXm\
kewdcs72$~2/$~3#0(1/$X3#1$c3#1#0(2(2/YWYWdmuYYm70$5$0$7$4$6(4/dWYeejyYeqmnwdgxkjXZgxunwsndeiWqdqm\
nZrnqszwYkWfjxy10$5$0$7$4$6(4/bWYeumwrhhumwuXakmYYcqcnwshdenwZeqsjU0$5$0$7$4$6(4/XWWskewXv30$5$0$\
7$4$6(4/YWYqkewXWqkewy10$5$0$7$4$6(4/YWcdemwWYqcF0$5$0$7$4$6(4/ZWYeezwYmZeWXZgdazwXYp_WU0$5$0$7$4\
$6(4/eWYeejyagiejydaWlYbciZlXZrtWnnwsppuWwYedeiwWehvoU0$5$0$7$4$6(4/bWYeejyaaqmjyXYZWnwqjmejXbeqs\
zU0$5$0$7$4$6(4/aWWYdeXvfeWkYcolmWwXeZWjZdw31$_9/$g2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$~E$f1$B$1$1$C#0(\
1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(\
3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#\
0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(\
3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1\
(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$L#0(1(2$iF$B$1$1$C#0(1^#0(3$L#0\
(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1\
(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0\
(1(2(5(6$uH$B$1$1$C#0(1^#0(3$L#0(1(2(3/aWWYtmWufqWkXnZacjWqhmmjZsXo71$_9/$g2$h2$B$1$1$C#0(1^#0(3$\
L#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2\
(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z\
3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2\
(5$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_\
2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$L#0(1(2\
$iF$B$1$1$C#0(1^#0(3$L#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f\
1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4\
$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$L#0(1(2(3/YWWYdmWYehWF1$_9/$g2$h2$B$1$1$C#0(\
1^#0(3$L#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$\
L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#\
0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$\
L#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#\
0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$\
L#0(1(2$iF$B$1$1$C#0(1^#0(3$L#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1\
(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(\
2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$L#0(1(2(3/aWYW~WXaeZlmuWepmWxbu30$5$0\
$7$4$6(4/aWYeumwrnhuWYrhhWuwuZWWjXWv30$5$0$7$4$6(4/ZWWYdWXrdqsmXXgtsWmrv30$5$0$7$4$6(4/dWWYtmXpbm\
ezwYWsckYckqkjYWhZloXudeWzWnfZWjbcmafzwbiismZrhxcF0$5$0$7$4$6(4/ZWWYdWXrdq_mwYcismWrhhWuwy10$5$0$\
7$4$6(4/ZWYqcuWrnZumwZYeezwZWscF0$5$0$7$4$6(4/jWYeejyagumjyeoWdnbbgtcXcXftezwunqeZZrhxfnvY_qkjxur\
yfqwuxanXwujqWjYqdacjXqZacjWqxWvparhdYovYar_awrjp70$5$0$7$4$6(4/cWYeWjyaYWdnmubyejarZyejarfZunweg\
p_XZegt_XYXfZfzwy10$5$0$7$4$6(4/cWYW~WmuhimXwunuW_XnbmkWwWexeYwammcF0$5$0$7$4$6(4/bWYeejyaYaduXvh\
yW_XYedWmwqlqWowz10$5$0$7$4$6(4/bWYW~WYbgxsmyXYZWjYYitmnwz10$5$0$7$4$6(4/ZWXetWmuZWWnwqfiejXz10$5\
$0$7$4$6(4/aWaskmwYcukjWYZeuWxrhtcF0$5$0$7$4$6(4/aWYemzXrhdmWxuXasmWYcucnwrjlWF3$~2/$~3#0(1/$bB#1\
#0(2/$g2#2#1$nD#2#1#0(3(3/cWYqsWmrnpenwcYsc_WnXmkXZrbiejxdu33$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1\
#0(3(3/aWYW~mWudqWkXXeZWzYcu33$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/cWYqsWmrnpenwcYsc_WWYpsm\
XrhuejxdYp70$5$0$7$4$6(4/dWYaejyYaq_mXrntmXZrnZnXygeWloarlyejybYpeiwZehWzWnfZWzbiu30$5$0$7$4$6(4/\
aWYW~WYuheWkXagdenwqbqejwXeqcjWagpcmYrftenwaeqcF0$5$0$7$4$6(4/aWYYtmXvfeWkZamlmWwXeZWzZXx33$~2/$~\
3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/XWYscWU3$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/ZWYqsmWrj\
ZaexuXammwZaqsjmy10$5$0$7$4$6(4/iWYeejyaguejyeaaXzyhumkpwkwqk_bdmxunwfqqczcke~fzybem_WwYedWjWqvaY\
qwz10$5$0$7$4$6(4/dWYaduXvhiekmdodXYyhkWlXYrdeejwXoqcjWcgpcZZrtafjwekqsoZrft70$5$0$7$4$6(4/ZWYaiz\
yZYYlWWZgdcjXZeqkF0$5$0$7$4$6(4/bWYusmXqfqkkWXaiWXwbgpkF0$5$0$7$4$6(4/dWYqsmXqXwk_WYgdeXZshZlXavb\
aeiwWe~WYxZgteYwz10$5$0$7$4$6(4/ZWWYdWXXelmjXZip70$5$0$7$4$6(4/bWYWlentXiezwZa_kWYshukzXYlhWXxbit\
cF0$5$0$7$4$6(4/dWackmwudmeWwuZgyzWcgtkymYlZmnwrZpsXnthmmzZshxWowYlpsnXda_sjaYlpkjU0$5$0$7$4$6(4/\
aWYaduXwhmekmZolmmwXWqczZagxenwz10$5$0$7$4$6(4/YWYWtwv_aalmuWehzilYw30$5$0$7$4$6(4/YgdZZmyWrkcsWs\
rkcsWshdleXqbisWntflekun_~~~llxykucYdltiuoloXidWWWWeexkcxvxmmdjmxYgZkq~~~~tdvlmuqgnZoyrypiWlZWWWW\
WWWWWYq~jbnbyifhtoZoZgmccblbtZqcjWqXlhWWWWaiZutqlg_mlaZuglhvXvXbeZpotYmtXWWWWWWWWWXw~souYksqrhvXv\
XbeZpotoxZchejwgdxZnU0$5$0$7$4$6(4/XgdZZmyWWqcerpnbmjrpnbmzwz10$5$0$7$4$6(4/XgdZZmyWWxXWWWWaqjdpz\
yjeupcmcuWz10$5$0$7$4$6(4/YWYgtmmXiZlWWnfZyWV0$5$0$7$4$6(4/fWacejXrfcezmqhdquXrftcnwbgZ~XnZghejyf\
WdmrYrfsmuXrhtcjnZgtsebrfZtmuaZyejarfqkjwWgq_nwegpsuYdgZfjnagdqgZrjt_YxrpyejnagZfzwqhlmzZeghanwbg\
tmowshp70$5$0$7$4$6(4/ZWYgimwqbqckmZoleuXYhpkzXYhdtmuXWqcjXagpknmailezU0$5$0$7$4$6(4/XWXelmmglddv\
otZqseWXgtcjXXbeijwrbeizU0$5$0$7$4$6(4/YWYdejmWhZdmWnbqceU0$5$0$7$4$6(4/YWWYdWXrZdeiXrXYijU0$5$0$\
7$4$6(4/ZXXqkWXrpZeWXZgt70$5$0$7$4$6(4/YWYcmjWrZWejwz10$5$0$7$4$6(4/cWYmsmXqjpenwwXamWwZemkXZrft7\
0$5$0$7$4$6(4/dWYeWzyYYomzYrfuejwdedlWWqbaiXxcgtunwqnmcXwz10$5$0$7$4$6(4/dWYqcWXrpdiWxagpekZXbu_n\
wYcqczyYYmcWwdYkmzaeixWzwqZkmzardqejwcet70$5$0$7$4$6(4/YWXedeXvZWezmZihejXz10$5$0$7$4$6(4/eWXeleX\
sdqkeXsfqkkZXducnwZkqczyamueYxZexkjYggd~WXqZmcWweYciXxslenjYqZtczmbi~ezYhgpcXwz10$5$0$7$4$6(4/ZWZ\
YmzyYcalWWrZgmzXrZgmjYrx30$5$0$7$4$6(4/cWXedeXvfqWjZdeZqmwqphemwXWqcjYbkumzXqjtcXarx30$5$0$7$4$6(\
4/cWYmsmXqfqejwvhWa_WWkqcjXZepeXwWlqczU0$5$0$7$4$6(4/bWYa~mWYeukXwnfdlWWqfiumYsjmkiwz10$5$0$7$4$6\
(4/eWYamWxZedczybia~XYqdWXzaXftejwvbaWjWqliWjYfehnnwqx30$5$0$7$4$6(4/dWcheuWsdhmmvYgduiXZchejwYZc\
mzwXgpejwvhueiyegWtmXpbmsuWagpezwnfhiWYrhpcWYrfqkownfZWnwagxezuqXcaXxpbquiXrfismapbqcjnXfukjYrnak\
jwz10$5$0$7$4$6(4/bWYa~WYudmekZdolmWwXeZWjYew30$5$0$7$4$6(4/bWYeejyageejyZiq_WYrpheyWqXmsnXz10$5$\
0$7$4$6(4/bWWYtmXrbWijybiqceZrnheWwWYp_WYbgpsnZrx32$~2/$~3#0(1/$X3#1$c3#1#0(2(2/fWYW~mWuhuWkYemhv\
YygwWtpautuX_ZcetWjYqdacjXqZmcWwgym70$5$0$7$4$6(4/ZWYeezyWYWajXZgt70$5$0$7$4$6(4/bWYeezXrpZqWzceq\
ejyYYWezuqdmunwz10$5$0$7$4$6(4/aWWYdeXZgpejzXWmsmXagtezU0$5$0$7$4$6(4/gWYW~WYujyW_agmpvocqnZvoyd_\
a~ZcvluWzYnfpWzXnfhWzWqXmsYaqvq70$5$0$7$4$6(4/aWYeWjyXealmuWelWXwbw30$5$0$7$4$6(4/ZWYeyjwYYeyjwqX\
eWzWqx30$l1/aWYeejyWeqcnWrbmumwrv30$l1/YWYdkWwWYmcF0$X3$yO$2$dB(2$XE$2$2$xD$XC(4(2/XWYdiiWrv30$X3\
$yO$2$dB(2$XE$2$2$xD$XC(4(2/cWYqsmwZgZWnwZgZtnYrZmezYrndWmuqbiejYrhq_XZrv30$X3$yO$2$dB(2$XE$2$2$x\
D$XC(4(2/cWYYtmXuhiWkXdgxejarZyejarfZunwegp_XZrdqcowdgqcowy10$l1/bWYeejyYeqsmYrnlWnwZiqckXXYpcWwZ\
euejU0$l1/aWYcejyZYWlmYrXqejwbeqknXrv30$U/ZWYadmXqbokWXZedazU0$U/aWYa~mWudqekXXeZWzmqhueF0$U/WZbo\
iF0$U/cWYeijyZaalXYvluWYwvpqekYndmsWwXeZWzmqpqeF0$U/XZXqkewWXYaznWgZejwqXYajWXfpcjnWYokjwZXaazwWY\
okzU0$5$h1$c5$q5$r5(4/aWYac_XaYZlWWqfeWzYZedcF0$U/aWYaajyZeWlWWqbmWzYZedajU0$U/aWYmsmXqZockXZmdWm\
uqbqeewy10$U/dWYeejyaguejyZeqsnZrndnXyZaaczWqXacjYgu30$U/XaXqcWWrf~ajWWaocmnqht70$U/bWYW~mWaeZtnX\
beZtmWqXaczYdu30$U/ZWYaajyZYelWWqZocnXz10$U/aWYatmXvbqeewubaWjWnfdajZby33$~2/$~3#0(1/$uD#1$lA#1$u\
9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/XWYYejU3$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$\
g2#2#1#0(3/ZWYW~WXuZWeiwYem70$5$0$7$4$6(4/ZWWYtmXuZgyzWrZgyjWrfpmWwZehyjYy10$5$0$7$4$6(4/dWYYtmXv\
fqmnwunueowuhaXXwufa_WwYedeiwWYpcobrZocoarx30$5$0$7$4$6(4/ZWYqcWXrpZeewXaqkmXrZosF0$5$0$7$4$6(4/W\
WXYajU2$q4/$a~9#0(1/$yh3#1$es1#1$uW7#1$o~9#1#0(2(2(2$b~9#1#0(2(3/YWYaijyWYheWU0$l1/XWYskumrfZeewy\
10$5$0$7$4$6(4/aWYW~WYufemkXXYpcWwceu70$g2$3$q3$p3(3/eWYeejyaYWtnZrfWfzZrnhfnwaoWfjwbgZ~muYYpkmuq\
Xm_YZrlWfowqv30$5$0$7$4$6(4/gWYeejyaguezZegxckbYgmckYbg~Wowfqqsjwigqc_XYedWjWqvqnnwy10$5$0$7$4$6(\
4/dWYqsWmrXkejxqfaejycWYdYmubaenwqXuezuqdmezYegdnnwsf~Wnwy10$5$0$7$4$6(4/aWYqsWmrXkejxqXaejU0$5$0\
$7$4$6(4/aWYuseXrdqckmaqZaXzYYhiWWrhpcuXaix70$5$0$7$4$6(4/ZWa_kyWvbim_WXb_cmwqbeyzuacmsux_10$5$0$\
7$4$6(4/ZWYeyzyZYelmmYlZejwYemsuxZa_sF0$5$0$7$4$6(4/YWYelentXqceXXihyjV0$5$0$7$4$6(4/ZWYeyzyYa_ky\
XvfemkXXedquxWgp_mYsb_cXV0$l1/YaXi_mwpbaekmXcluiXwZWsmqlWhWwdtXqcjuZkfzWuYm_vjXYghezvYgpkeuYm_vjw\
Xdu70$l1/afXqkmvYaisWxrbq_mWpbarmvYgxkzWrfdazmWckqmwXchmmvYitkzwZYauiXfbismwshtcjwsXo70$l1/XWYwcm\
mqhdajmWchuempbqcjwsXo70$g2$3$q3$p3(3/ZWYqcmmrndumwXYckjyXYZeiwYcqkiXagp70$g2$3$q3$p3(3/YWYYdWXrb\
aejXXhp70$g2$3$q3$p3(3/ZWYackXXndWnwWeqkiwaaqcnmnhp70$g2$3$q3$p3(3/ZWYqcmmrndumwXYckjyXWmsmXrZdsW\
YrZp70$5$0$7$4$6(4/bWYW~WYbgZ~mYcgZtmWnfZWzXbu30$5$0$7$4$6(4/ZWYeejWrnZeWXXglejU0$5$0$7$4$6(4/ZWY\
qkeyWcqkyXYYq_mwy10$5$0$7$4$6(4/aWYWtmXrbaijybeq_WYrnhemuqXaczXcgqcF0$l1/aWYeumwqfdmWxYcaazwqXmsj\
my12$ZC/$mK#0(1/$xF$iR#1$dc1#1$zm1#1#0(2(2(2$sb1#1#0(2(2/aWYWlmXuhiWkXXYpcmuqhuWF2$ZC/$mK#0(1/$xF\
$iR#1$dc1#1$zm1#1#0(2(2(2$sb1#1#0(2(2/cWYWlmXudqW_Zem~eYyacacjXqZacjWqlaXF2$ZC/$mK#0(1/$xF$iR#1$s\
e1#1$gm4#1#0(2(2(2$sb1#1#0(2(2/bWYW~WYujeWXxubaeiwWe~WXZsv32$j1/$i8#0(1/$u6#1#0(2/cWYW~WmuheW_Zcm\
dnXyaYleiwYYpkmuqXacjZfqmcF0$U/YWYidWXXYos_mmbWzpxXgdaiXe~ycmwqZYsWqlkpcem_10$l1/XWXaazuvXce_mmbW\
zpxXgdaiXe~ycmwqZYsWqlkpcem_10$U/ZWYokWyZYe~WYXfllmmmbWzpxYgdaiXe~ykmwqZYsWqlkZejwXXhWwdtfZaeV0$l\
1/XWXeduWnpdaiXe~ykmwXXhWwdtXqczmmbWzpxqXYqF0$l1/WYbccjmy12$q4/$gM#0(1/$jG#1#0(2/YWYaijyWYeWF0$5$\
h1$c5$q5$r5(4/WXXcqF0$U/aWYmsmmqnpmmWqrdWWwXftWnU0$U/aWYeWjzZWYlnmqfiWzyaca~WXXgpcmWrflemwqZocnZz\
10$U/aWYatmmqdmWzyXWmkewYgmWjV0$5$0$7$4$6(4/YWYokewWYokmwXftcmmqdhmjWXfZeewXgZmzwsXaazWrXucmmqfp7\
0$5$0$7$4$6(4/YWYaajxXWaqjxqXo70$5$0$7$4$6(4/ZWXeleXZgdlWWrXkWnwXjhezU0$5$0$7$4$6(4/cWYeWjyYeqejy\
aYYtWarZWfjwWmqczXegxunwXfZfjU0$5$0$7$4$6(4/ZWYqkewYgZmmwqXaezmqXmsmwy10$5$0$7$4$6(4/aWYqkexYYo_m\
wwXammwacqcXwXft70$5$0$7$4$6(4/aWYqsmXrZwkkWYYq_WYrZwkF0$5$0$7$4$6(4/ZWXalWXZeZduXvhaakuYk_XiXe~y\
_mwXXhWwdtbqkiwXXhWwdtZqczmmbWzpxWgdczmmbWzpxqXomF0$5$0$7$4$6(4/XWYoceyWZaleuYm_vzWrZYsWqlkZejwXX\
hWwdtfZaeV0$5$0$7$4$6(4/YWYokmwXnZeWXrZgmjU0$5$0$7$4$6(4/aWYW~WYuZacmXrfdWnwqZomzuYgteexZgp70$5$0\
$7$4$6(4/aWYakjXWglezuqXakmwWYw_mwqnZmmuZeqkiwXgdeiXrZaqjYrfp70$5$0$7$4$6(4/aWYqkuWsnZumwnbmeywXa\
q_mwnfheiYrbaqzXrfp70$5$0$7$4$6(4/aWYac_mYlZezuZeemjntfdientjlWXwrZgyzXXetcjU0$5$0$7$4$6(4/ZWYamj\
ntfdientjZeWwrZgyjWYetcjyWYaientjdmWwrZgyzWZetcjU0$5$0$7$4$6(4/aWYWmjXsb_czmXb_sjWXWuczwXb_cmXqhp\
ckWXaauWwsb_czmXb_sjXrZgyzWaetcjU0$5$0$7$4$6(4/dYXammwshlmmwqbcquxagdquxbgpsmWrbuejXZgpsuxsftcjYc\
aqszYqbYejwsXs70$g2$3$q3$p3(3/ZWYaejXYgpkjWXchmmvYetcF0$g2$3$q3$p3(3/ZWYeejyYcqkumrndWWwYYo70$g2$\
3$q3$p3(3/aWYW~mmudmWkZXnlmWwXeZWnwqlmezmXhp70$5$0$7$4$6(4/fWYeWzyaga~XXbeZlYagiZ~oYuxiX_YaelWjXq\
ZacjWqzWnYwz10$5$0$7$4$6(4/aWYeyjxYbWmzwqdeyjxZgluiXqXimzWWcuszwYlhWmXsjlsWwWYWmzwYlhWWxpbmsjmqjZ\
iF0$5$0$7$4$6(4/hYXqkmwYbq_mwsXmanwrjhamwbaoejwrbgejZrjZWfYrhxckaYmhfXyiwWtZnfgZdnuYdqezwnfhqmZrh\
pkmYrfZenwqhufjndglfjxYhqcpwYlqkpwshmiowrjp70$5$0$7$4$6(4/dWYW~WYbeZ~XYuleymwufkmowrbgmowrfhiWbrh\
pseWggtcjnggdfjngg~muYrftcF0$5$0$7$4$6(4/aWYukewYgZuWxYgddmWYilezXqZmmzXrx30$5$0$7$4$6(4/aWYokmyW\
delWWrhimzmqfqkXXsfqkF0$5$0$7$4$6(4/bWYwkWXZitszWYcukzvYohuWYshlsmYvZWWjXcYo_WYbitczU0$5$0$7$4$6(\
4/XWYZikWWZq70$5$0$7$4$6(4/ZWYukemqbqkjmqXamjXrv30$5$0$7$4$6(4/aWYaqWwrdqkWmrfddmWYYkWzwagt70$5$0\
$7$4$6(4/YWYctmmuZWeiwYcq70$5$0$7$4$6(4/fWYemzwZoteWZrptmXafgpk_aggdvmmbet_owrplmWwXeZWjYboukjYgY\
wWjcrhxWzwz11$YP/$X3$i4#0(1$c3$i4#0(1$tH#0(1(2(2/bWYW~WYujiWkZdmleiXqZmcWwcem70$5$0$7$4$6(4/cWYW~\
WYudqmnZrfdtmWnfZWzXbkWfjwz10$5$0$7$4$6(4/YWYadmmXedqWwz10$5$0$7$4$6(4/aWYemjyXeWlWWnftuWYsv30$5$\
0$7$4$6(4/bXXmkmwXnlWnYsbqc_WnXmcnYXfhmXxqdqkuuqv30$5$0$7$4$6(4/aWYqcuyZealWWqbiejYqhq70$5$0$7$4$\
6(4/YWWcdeXwZWejXZgZiF0$5$0$7$4$6(4/cWYqsmXrplWnwbexe_WWehumwce~eF0$5$0$7$4$6(4/aWXatmXvbqekmaqlm\
mwXaqczWWgpcnYrluezU0$5$0$7$4$6(4/ZWYadmXXfdWzXXfhWzU2$~2/$~3#0(1/$X3$v6$m1$1%2$q8%2(1(3(1#2|$tV$\
v6$m1$1%2$q8%2(1(3(1$v6$m1$1%2$q8%2(1(3(1#2^$v6$m1$1%2$q8%2(1(3(1$c3#2#1(2^(3(2/YWYWlWmuZacWwZWo7\
0$5$0$7$4$6(4/ZWecejxXehimwqXamjnYgxseXrfxcuU0$5$0$7$4$6(4/XbZckjWWjpkfWsfZaF0$5$0$7$4$6(4/aWYcmj\
XrZiejwnhdiWxWaakzwXWieywrfp70$5$0$7$4$6(4/bWYeezXsnheXxZgpW_WWehmXYrv30$5$0$7$4$6(4/eWYemjyaYYtn\
mslqkeyfkumjyaqifjyaqqkyXggpfzuqbmfjwXqqcpwqXefjwckusowiu30$5$0$7$4$6(4/bWYeejyYcqcnYZgtc_WWeheXZ\
agtcF0$5$0$7$4$6(4/aWYqsmXrhZemwYcqkjU8$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$0/$mX1#4#3#2#1#0(5/$~H#5#\
4#3#2#1#0(6/$1/$X3$Yq1#0$bP#7#6#5#4#3#2#1(7$mH$n2#7#6#5#4#3#2(6$zR#7#6#5#4#3#2(6$yR#7#6#5#4#3#2(6\
$~4#7#6#5#4(4$hR#7#6#5#4#3#2$nB$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#1(3(7$a9$d4#7#6#5#4#3#2(6$\
s3$n2#7#6#5#4#3#2(6(1#1(3(6(3$wf1#0$bP#7#6#5#4#3#2#1(7$mH$n2#7#6#5#4#3#2(6$zR#7#6#5#4#3#2(6$yR#7#\
6#5#4#3#2(6$~4#7#6#5#4(4$hR#7#6#5#4#3#2$nB$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#1(3(7$a9$d4#7#6\
#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#1(3(6(3(2/ZWYemjyXWYlmuWelWXU3$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2\
#1#0(3(3/aWYqcuWrnlWnwZWsc_WWYpsmXrfqejxWv33$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/YWWYdWXrZe\
ejmYgp73$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/bWYqsWWrdqsjWXgpumwsnZeWXZeqszwXaqkXYrjp73$~2/\
$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/bWYqsWyWeqkiXbgdmmwagxsmYrdmejxy10$5$0$7$4$6(4/bWYa~WYXgZl\
XXrba~nYudeWzWqXmcoYz13$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/bWYqsmXagxckWXaqcnYrflWF3$~2/$~\
3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/eWYqsmXagxc_WYgpenwqjyezWegpc_WnXmcnZegheowqv33$~2/$~3#0(1/$\
bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/fWYeumwqhhWnYrhpcXZrXyejwuhuezWagpkYyXWmezuqbiejYggpsXarbafjwy13$~2\
/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/cWYqsmXagtcjXbgZemwqnZeWXrfienwrflmnwXaqcjU3$~2/$~3#0(1/$\
bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/cWYqsWyWeqkXZrfammwrfpumwbiqcjU2$~2/$~3#0(1/$X3$lk9#1(1$tV$v6$m1$1%\
2$q8%2(1(3(1$v6$m1$1%2$q8%2(1(3(1#2^$v6$m1$1%2$q8%2(1(3(1$c3#2#1(2^(3(2/ZWYeWjyWYhuWwXu30$5$0$7$4\
$6(4/YZXdWbWrZqkjuXuZezWrx30$5$0$7$4$6(4/cWYukewYglmjYYidWWxYgpknXsjpkXYsfZaF0$5$0$7$4$6(4/YWXuse\
WXitcjnXgdamwsfZaF0$5$0$7$4$6(4/YmdXWsfiomcvhogbavcoeckpYZWYmzwmzy~jhpwhqpvk_cayfZWtWWqijkdmwXZss\
zwqrkcsWpbqkeucWWfgsZdbuiXrfxcjukWWtrfzbwvidlZY_qXXZisWxrfZaF0$5$0$7$4$6(4/aWYgzyatpdaiXaZaejxYod\
quxaotWnmsZxWzymbmimXrbmkWwWeZcnlsacXiYWqbnvxqZoyzZz10$5$0$7$4$6(4/aWYeWzyYeaqzuuZWWjXbYwkiYqx30$\
5$0$7$4$6(4/YWYaqjyYYclWnWgpsmXXjdkF0$5$0$7$4$6(4/YWYdeexvXeeexnZq70$5$0$7$4$6(4/YWYaqzuuXammmsZp\
70$5$0$7$4$6(4/ZWacezyXf_kmyaWYteXrbcejwWedquxqhmanwz10$5$0$7$4$6(4/ZWacezyZaYtuWrXeejwaaqcvXrx30\
$5$0$7$4$6(4/YWWpWmaqdaejyWYWcXWfelmmwy10$5$0$7$4$6(4/XXXedWmXYwkF0$5$0$7$4$6(4/ZWYYsWqlYcezwqZwk\
jWrXWtwvfcqsmwgddvmwrrkkoXrndaiXe~aymwrfdqjXrZYsWqlYkezwqZwkzmmbWzpmZgtczmsnpmwvfgqkjYrfW~muXXhWw\
dtbqcjudWWeqqqcwfWZrjqkjwmbWzZWagpezwnfZcXWfeleWYrjqkjwYeqknwnfpWiYWom_WZrx30$5$0$7$4$6(4/ZWYYsWq\
lYcezwqZwkjWrXWtwvfcqsmwgddvmwrrkkoXrndaiXe~aymwrfdqjXrZYsWqlYkezwqZwkzmmbWzpmZgtczmsnpmwvfgqkjYr\
fW~mmmbWzpxYgdcjudWWeqqqcwfWZrjqkzuqXhWwdWeqcnwrfZcXWfeleWZrfqkzuqbmezYrfZcXWfelmnwaw30$5$0$7$4$6\
(4/YXXetmmvZWWjmYcusF0$5$0$7$4$6(4/YXXhWvWWgxkmyWYYsWqlYqcjXsXhWpeXgt70$5$0$7$4$6(4/ZWYW~mWudaawx\
wbaWjWqhaawx_10$5$0$7$4$6(4/XWXedyYWmorvzWgZqwvfYqsF0$5$0$7$4$6(4/aWXetWrppaejyaWhWpeohqckZXbpejy\
mdWqcihllezmmbmfqxYgdczWnfdaiXiYzcmwnfZcXmktjWnwXjqkF0$5$0$7$4$6(4/ZWYeejyXf_smXrpdeiWqZoyjXz10$5\
$0$7$4$6(4/YXf_cmyYaYtuWrXeezuqZoyjwXf__WXrx30$5$0$7$4$6(4/fWWpWmaqdaejyWdkejoagpkXwvfeWiXWgjejwv\
lWXiXWgnejwvXpWetxcqezmggdleZvxmi_dXxqc_cappXauYWqoowqZvk_nmhWydtdc_kowXXtWulkliyjarflayYW~vznntl\
qczmmhWydtdc_snwqZYkXydtdcoxbgpcyXk~nWyY~vznnWtfqczmmhW~vznny_mwqZYkXydtdcoxYgdczmmhWydtdc_kmwqZY\
kXydtdcoxWgpkeuYm_vjwWXw70$5$0$7$4$6(4/aWYWsWWraqczXspZeWXmbWerXrfpmzU0$5$0$7$4$6(4/YWWcdeXwZWWjX\
Zw30$5$0$7$4$6(4/cWYeejyYcqsWYrnlenwcgqkkaZmlmWwXeZWzaekqkF0$5$0$7$4$6(4/dWYW~WYbgd~XavpmmzYvdasW\
wXeZWzaai~Wowz10$5$0$7$4$6(4/dWYW~WYbgd~XavhacnaspleiXqZmcWwfeu_Xarx30$5$0$7$4$6(4/kWYeezXrfpeXnY\
jq_nwYnqkowshxmYnegpkjxrjlXjocgtezZia_kZwhepkzbqfddmWbihumwagp_XZhacfjwazqczwrbwezZjgtcjocgdfjbrf\
havZrjqcjcrft70$5$0$7$4$6(4/dWYeejyaYqWzyZeqsXwdeZXnZqhdtmWqXmsXaqpqWYwrx30$5$0$7$4$6(4/bWYadeXvb\
oekZbmlmmWrfZWowqlWfjYqhmsXabetkF0$5$0$7$4$6(4/bWYWtmXagZdnYrjqezyYYmcWwZkuezU0$5$0$7$4$6(4/bWXet\
mXXjZlXZulmW_XYeqczWagpcWYrf~WnwceqkF0$5$0$7$4$6(4/XYXqkexWWmkexy10$5$0$7$4$6(4/XWXedmWXYmsF0$5$0\
$7$4$6(4/bWYqsmXrZqk_XaghezYuZWWjXZgxeF0$5$0$7$4$6(4/YWYqkeyWYdieXrfdeewYgp70$5$0$7$4$6(4/aWYeeew\
rhlejWXaaazwrdqcF0$5$0$7$4$6(4/aWYWlmXagZlWWnfpenwZu30$5$0$7$4$6(4/ZWYaajXrZqkjWXYokjyWaaazXrZeez\
wXaaazwy10$5$0$7$4$6(4/ZWYokmwWgZeewuXiezXXYosmwXgt_mWXftcF0$5$0$7$4$6(4/ZWWYtWnZgZlWWqbiWjnagp70\
$5$0$7$4$6(4/ZXbYejwYbcezwYgtsumYXqcjnXghezwrv30$5$0$7$4$6(4/bWYW~WnYgpejXqnxmenZgtknwZeZtWnXgdcj\
WqdyWjnbgp70$5$0$7$4$6(4/aWYe~mWvdqekXXeZWjmcgusF0$5$0$7$4$6(4/aWYusmwXnZeWYsdqcXXsdqczmy10$5$0$7\
$4$6(4/aWYusmwXaucmwqdqkWyWYemjYrdqsmXsfqkmwqZgejU0$5$0$7$4$6(4/aWYusmwXnZWnwXeusmwaaukmwqdqcXU0$\
5$0$7$4$6(4/bWYeWjyaaWtXYubakWwWexuXwZu30$5$0$7$4$6(4/aWYeejyYeqsmXrndeiWqdqejXy10$5$0$7$4$6(4/fW\
YeejyaYW~WZait_mZeedXjbYlpkzyYYdeiwWepunwcipWoaqrm_YntftkF0$5$0$7$4$6(4/lWYeyjyZYoejycammjyeYcfjy\
hYofjykoenjymwyXjyoYXdrmmgdnuxXtqszmkgxcjxrsmsZwsa_czyeY~WjZnftWjYnfleiwYYpkmuqXmkbgsjnXzdqlfyjwz\
10$5$0$7$4$6(4/bWYemuxZipmjwrXaejWYghyjWZgxcWYrjpcF0$5$0$7$4$6(4/gWYeezXrfpe_mYlZejZXlusuxqneyjwX\
jqkXntZcfjxXrqsjwsZ_mzWsbiejYrjhyzaqrmcYntft70$5$0$7$4$6(4/YWYYqzWrfZeWwy10$5$0$7$4$6(4/XXXwcmwWu\
30$5$0$7$4$6(4/ZWchemvYeduiXsXisWxYlZqmwy10$5$0$7$4$6(4/eWYemzwYdqsjnZgdijwWYmenvYghqnwsjhWnYpbqs\
eZXlq_mwqhxsjxrbkejWdgtcjxWv30$U/ZWYokmyZYalWWqZocnX_10$5$0$7$4$6(4/bWYeejyYeWlXZrZYtmZrZyezYrfZe\
nwqliezYy10$5$0$7$4$6(4/bWYeWzyYeatXXubaWjWqlueXwz10$5$0$7$4$6(4/ZWXamWwqjZmWwWjpkWmsfZaF0$l1/WXX\
cqF0$5$0$7$4$6(4/ZYXqsuWrZokjnYWaejwrZoseWYYosjWXgpkzmqfxceU2$WF/$fr1#0(1/$ak1#1#0(2/ZWYWtmXXZtc_\
WWehWnuy10$U/YWeYteWrbgejwXfdWfwXeocjnYgZkWeqx30$U/YWYWteWrpokWoqZmajwYbqcyWmet70$U/XWakdWoXodaiX\
uz_kmwXXhWkttXqczmmbWzpxqXYqF0$U/ZWYaWjXrfZWewuXamWXqdqczWy10$U/eWYemWwZgpc_YXciWjZdetcjyZemWzYrf\
pWXwdmmkjwZemWzarfZtmWqXm_XYbgmsowqv30$U/cWYeWzXqnhamYrhdsnYbepejwbgmsmXqhpsnYbedejwy10$U/aWYemWw\
ZgpckXZcmcnwqbWkWeZgpk_WWedajXZWdWaYrft70$U/bWWmkWXqhZWWwafokzyaaiWjyXaYmmwrfdajZYamknwqjWkWeYgpk\
F0$U/YWectWovZWWzmqdeWjoaft70$5$0$7$4$6(4/ZWYYtmXufeWkXXeZWjYXv30$5$0$7$4$6(4/aWYeejXZgpckXZglWnw\
qXYajyXWmsmmrXo70$l1/bYZckjWXihWmWsjt_WYsbiWXxshpcnWsbmeWxshlWWxYcWmjxrfxcjnWZocWYsbieWxshxkjwWv3\
0$U/aWYatmXufqekXXeZWzmqdueF0$U/dWYW~mWuhimemcYocjpqhtcjmqZo_XzkbqsxWrfZWjnYkqkjwYZyezwqbosnYYpWi\
zZXfpsfwrhpcewXfZfF0$U/cWWhmWuuZeeewrXhmWuYYokjyagqeXwYftknYbehazwqZokewrfsenYqbokzYbgmsewrfdazmq\
hZdfZcimsewrjumXwYftczmqZokjuYaWcnmqh~WzmqfdajawXhuplmfWwdthklejXqZmcWwmbyvduaWzpxbtfqczmmbWzpxqj\
yunZqbokzZdkmsewrfdazmqhpenmqhZXzmqfdazaz10$5$0$7$4$6(4/cWYaWzwYcqcnXrhiejwqpdquxWgdmmwZgmsXwYlpe\
zU0$5$0$7$4$6(4/dWYeezwZeeezwbeeezwceeezwqfddmWYglejYbgxenwdgqcjwZgt70$5$0$7$4$6(4/fWYqsmXrfiezYZ\
gpczydmqcXygoq_WyYYqezuqZyezuqZWfzuqXiejwZsefzwboefzwdoefzweoefzwqft72$j1/$i8#0(1/$u6#1#0(2/ZWYai\
jyXcWlmuWelWXU2$j1/$i8#0(1/$u6#1#0(2/ZWYmsWyXWYlWWnflWXU2$j1/$i8#0(1/$u6#1#0(2/XWYYlWmuZacWwXXo70\
$5$0$7$4$6(4/dWYW~WYbgZlnZulafzmupeXkYZgqcjXbgdfjwXgqcjWbgdfjwbkqsnmrv30$5$0$7$4$6(4/WXb_cumXb_sj\
V0$5$0$7$4$6(4/YWa_kmwWmZeyWXa_smwy10$5$0$7$4$6(4/YXZgyjxWgdakWYghmuxXghWF2$j1/$xG#0(1/$YF#1$tC#1\
$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/bWYeuWxrb_c_YWnlWnYshlWuwubaeiwXb_cmwqdyWF2$j1/$xG#0(1/$YF#1$tC#1$t\
G#1$zG#1#0(2(2(2$yG#1#0(2(3/ZWYWdmXrdamWxrdWijU0$5$0$7$4$6(4/aWXamzwYcukkWacq70$5$0$7$4$6(4/ZXXqk\
WXrhdWkWXZqsmXrhhWF0$5$0$7$4$6(4/ZWYqkeyWcqkeXrdaezwZu30$l1/ZWWYtmWuZWWzXWfqcF0$l1/ZWWYtmmqZqsmmq\
XsckYYmhemuqXmkXYXflejU0$l1/YWWYdWWYgpsmmqZqsmmqXscF0$5$h1$c5$q5$r5(4/YWYWijyWYWaF0$l1/bWYeejyaca\
WjycgWtmWqXm_XYXftejU0$5$0$7$4$6(4/aWYeezwWYsckYZgdmmwZgZlWWqhmejXy10$5$0$7$4$6(4/aWYeezyYeqkeyXW\
aczmqbqWXwZgt70$5$0$7$4$6(4/aWYqsmmqrdWnwXndWmuqdqmjXrfq70$5$0$7$4$6(4/YWYokmwWYqszWy10$5$0$7$4$6\
(4/bWYW~WYuduWkXbgdunwqXqejwbcqsnZrv30$5$0$7$4$6(4/ZWYW~mmvdmekXXeZWzmqdeqF1$q4/$jG$sc1$YN#0$1(2$\
h1$qE(3$ji1$h1$yg1$YN#0$1(2$1$u2$1$sC(2(3$sN$zg1$YN#0$1(2$1$e8(3(4(2/cWYW~WYujyWkZZmdfXyacmsmuqZm\
cmuqlaXF2$j1/$i8#0(1/$u6$ol1$1#1$p7#1#0(2(3$nk1#1$~I$1$1$u2$1$sC(2(3#0$vI$1$1$e8(3(4(2/cWYusmwWYu\
ckYXauknwufuunwubaWowqXiezuqXmejwcmq_WYsv32$j1/$i8#0(1/$u6$ol1$1#1$p7#1#0(2(3$nk1#1$~I$1$1$u2$1$s\
C(2(3#0$vI$1$1$e8(3(4(2/ZWYYdWXrXiezuqbimzWrbimjU0$l1/YWWYdWXXehWF0$5$0$7$4$6(4/cWYeWzyaYWtnXunqW\
_XYedeiwWYp_naeet70$5$0$7$4$6(4/aWYeWzyaYWlWWqhiWXwz12$ZC/$mK#0(1/$xF#1#0(2/aWYW~WXubqWkXnZmcWwbi\
m72$ZC/$mK#0(1/$xF#1#0(2/bWYeejyagWtWZubakmuqXmkXYrjm72$kG/$yH#0(1/$eI#1#0(2/bWYqsWyacWtmXrbuejyY\
YdWjWqjyumwy12$ZC/$Xl1#0(1/$xF$s_7$cc3$xt1#1#0(2#1$bw1#1$ou1#1#0(2(2(3$~_7$cc3$xt1#1#0(2#1$bw1#1$\
ou1#1#0(2(2(3$um6#1$~s3$xt1#1#0(2$1$u2$1$sC(2(3$dc1#1$bw1#1$ou1#1#0(2(2(2$ot7$xt1#1#0(2$1$uY2(3(4\
(2$u~7$cc3$xt1#1#0(2#1$bw1#1$ou1#1#0(2(2(3$ti4#1$~s3$xt1#1#0(2$1$u2$1$sC(2(3$df1#1#0(2$lu4$xt1#1#\
0(2$1$e8(3(4(2$Xl4#1#0(2(4$g~7$cc3$xt1#1#0(2#1$bw1#1$ou1#1#0(2(2(3$ti4#1$~s3$xt1#1#0(2$1$u2$1$sC(\
2(3$df1#1#0(2$lu4$xt1#1#0(2$1$e8(3(4$Xl4#1#0(2(3(2/YWYuceyWYeWF0$g2$3$q3$p3(3/bWYeezXagxckYbgpWuw\
udmezXXZtckXXYpcWwZeacF0$g2$3$q3$p3(3/XWaYejwZXqcF0$g2$3$q3$p3(3/bWYeezXagpckYbgpmeYrbqkjyZeq_mXp\
bquiXqhZdXYpbuuiXqhhanwcchejwafi_mwZfqsjyZamkWwWepWvYpdq_uYrjp70$g2$3$q3$p3(3/YWchemvYYwc_nWaqkjX\
YchemvYetseXrZismwqfguyXrdgejxy10$5$0$7$4$6(4/fWYeezXagxckZXmlWnwZmafzwujyejZhqqkywudeWzWqXaczabq\
q_owduq_owqv30$5$0$7$4$6(4/aWYasmwuXmejYXgpmmXrZtcF0$5$0$7$4$6(4/XWWYdmWXhZaF0$5$0$7$4$6(4/aWYW~m\
WuZqejWbgpcnYrdqezU0$g2$3$q3$p3(3/nWYW~mWudqW_ZemdnYyiwWlYbuXbY_flmtoaytmXtshurjZ_kwmxodyroX~Zdqx\
mcZwhehfiwfeZfiwdYpsnuqhacjYnfleiwYYpkmuqXmsqjy10$g2$3$q3$p3(3/cWYqsWyYeqmnwqndWWXrZpsmYckqczwau3\
0$g2$3$q3$p3(3/bWYeezXagpckYbgpWuwudmezXXZtckXXeZWzXaYp70$5$0$7$4$6(4/bWYeezyYcqsWYbgtk_WWehenXrj\
qkF0$5$0$7$4$6(4/aWYeezyWfalWWrheezYZeqkzU2$j1/$X9#0(1/$u6#1$~F#1#0(2(2/YWYWdmWYu30$5$0$7$4$6(4/b\
WYWejyZeaejyZiqejyYYyezuqXiejwZkqejU0$5$0$7$4$6(4/bWYqsWyXeqkeyXiqknwWcqsnwnflmnwbeuezwy10$l1/ZWY\
qcWXrjZeWXshp70$l1/YWYdekWXfheyWz10$l1/aWYeumwsnduWzXYZWzmqdqeewagx70$l1/YWXadeXvZWezmqXkmmwz10$l\
1/YWYukyWWYpcF2$WF/$vg1#0(1/$ak1$oj5#1$tk1#1$co1#1$cn1#1#0(2(2(2(2$_j5#1$hY3#1#0(2(2(2/cWYW~WYrhW\
dnZrfqejyakW~WXnfdeiwWepmnarv32$pT/$pW3#0(1/$_s1#1#0(2/ZWYeejyYcqceyXWmsWmy12$pT/$pW3#0(1/$_s1#1#\
0(2/YWWYdWXrbaejmy12$kG/$yH#0(1/$eI#1#0(2/aWYW~WYuZqejWYgpcXXrhiejU2$kG/$yH#0(1/$eI#1#0(2/eWYeejy\
agqkuYrn~WYyfcW~XarhqejarnxWpwfgxmnwfgZ~ncggt_XarnxeyYnfpeiwZYpsWwXYpcWwhum72$kG/$yH#0(1/$eI#1#0(\
2/ZWYWtmmuZmejWagpsWYrZoejU2$kG/$yH#0(1/$eI#1#0(2/bWYeejyWeqknwXeqknwYcqcnwbgp72$kG/$yH#0(1/$eI#1\
#0(2/aWYqsmwZgZeWXZgtkjU2$kG/$yH#0(1/$eI#1#0(2/bWYaejyZeW~WYubyezWdgxejwWkqsnwqXyejYrfdunwagp_mZr\
juezZrv32$kG/$yH#0(1/$eI#1#0(2/bWYW~WYuheWkXag~ezWag~ejwWeq_nwqfqezZrfmezZrv32$kG/$yH#0(1/$eI#1#0\
(2/cWYeejyagWtmYubWfzuXmqcjWegpcYYbgtcoZrv30$5$0$7$4$6(4/cWXetmXagZdXXYlxezwYa_c_YcgtuWntlqkzyfga\
lentfq_WwYedWjWqrqmF0$5$0$7$4$6(4/bWYeyjXrrZanyYiWtmWrXuezuqjyejZaa_knwrx30$5$0$7$4$6(4/bWYmsmyag\
eWzyccmsmXqpheWwWexenU2$j1/$i8#0(1/$u6#1#0(2/cWYeWjyacWtnXuniW_XYYpkmuqXmkYadep70$U/dWYW~mWuhuW_Z\
emtuXyhqWlXYqdmsWwXeZeiweum70$U/ZWYqcWXrpZeewYYq_mWrx30$U/ZWYYlWXufiWkXXYpcWwbYo70$5$0$7$4$6(4/Za\
XqkmyZYalWoWgpcfYrdq70$5$0$7$4$6(4/bWaskmwYcukjYYZqkjXZitckWXassmwZeukzYYbiWXxrhtcF0$5$0$7$4$6(4/\
cWYW~mWubcenwcgtsuWbg~ezwnfhamYrjqkjwYXqezZrhdcjYYhtejZdit_WnbgtsnZshp70$5$0$7$4$6(4/iWYW~WYXeZtn\
ZrnqkXydmqkowaehvYndgZfjcjitszwv~uekYZeheiwXeZWjeiweiowggxvZxrjtkF0$5$0$7$4$6(4/fWYeejyagqsnwYcqc\
jXdaoezYrnanzwshdlWWqhuezZrbm_WaYhqsnwfqukjxrx30$5$0$7$4$6(4/gWYqsmwWYq_WYbghyjZpbyejwrhddmWYglej\
YXaeiowbgtsvarhqczwYZqsmwdqukjxrfpeWXbiqsuxdchWowqbcfzYrftsvarhqczwYZqsmwdqukjxrx30$5$0$7$4$6(4/g\
WYqsmwWhZemwYglezyYZqsmwbghimwYgxuXxeetckXZgpezZrbiejYrhqkkpZgtezZrjkezYrjqkknagZfjcrboejarhiqnwq\
hdlentfq_WwYedWjWqheizcrpqkXZrZ_mjntneXzwXlusuxggpsedrjtszYcghXYntjhapwqhtmXndgZfzwclqcowqhhinwcg\
lnZxrjpkF0$5$0$7$4$6(4/YWXadeXwjcWmwrXwqmwZgt70$5$0$7$4$6(4/fWYeejyaaqejZshduXxYmqsmarfpk_WWetuWZ\
rlukzXagZnzXfqmkjwz10$5$0$7$4$6(4/aWYaduXwZWejXbipezXbipezU0$5$0$7$4$6(4/aWYuceXZitkkWXaq70$5$0$7\
$4$6(4/XYXadfWrpocumaZqcjV0$5$0$7$4$6(4/XWWYtuWvZYsWe~kdezmmbWwtxWgpkeuYm_vjwWXw70$5$0$7$4$6(4/XY\
XaruxrZoamwqjtkeWrZcjzwYZskeorbYezwqjp70$5$0$7$4$6(4/YWYqkeoWgpsknWghiWXrZoimwqjtceV0$5$0$7$4$6(4\
/fWacejXrfduWnagpcvYrftkkXaghuXaqhdtYaYfqsjyYYmcWYrZp_WYhqmsuZrfpaowqht70$5$0$7$4$6(4/dWYeejyague\
zXrnlWnwckqcnwupiW_XYYpkWwWehvXU0$5$0$7$4$6(4/XWYcckWnXaejwXcheeU0$5$0$7$4$6(4/XWYYdWWXgpkmvYYo70\
$5$0$7$4$6(4/aWcheWXrdhezmXchumwrnZeWXZgt_iXYchWnwy10$5$0$7$4$6(4/cWcheWXrdq_iXrZcuiXagtezwuXammX\
rfqkzvYaismYrjqcF0$5$0$7$4$6(4/eWYqsmwWYqkewYgtcmWrXaezmqhlejybiq_XyckqsmXrbgumwpbqczZrplWnwYdmez\
vYgpcowZeq_iXZeqcjZrdisWbrnqczyZYheiwXeZWjbachuowfgxcnYrjqcnYrjqkeZrftkF0$5$0$7$4$6(4/bWcheWyZeqe\
jnagq_iXrfdlWWrXeuiXrfpumwbiqsuYcglsmwqdqkF0$5$0$7$4$6(4/aWcheWyWcq_mwaglemwYdaezvYgpcnwZYq_iXZYq\
cjYrdisWXrfqczU0$5$0$7$4$6(4/aWYqsWyXaqkWYrndeiWqfeenwy10$5$0$7$4$6(4/aWa_kmwYmpeWntbqk_WWetWnU0$\
5$0$7$4$6(4/gWYeyjXZihanwXhqkjxrpZqmyeeWtoaciZdZnegdiowrnxXpcsnteentfiezwnfdquxaaqkzuqZgyjYXgtczm\
YlpWmwrZpsnZYl~fzU0$5$0$7$4$6(4/eWXatmXsboezYrjxuXxYfqkearhxk_mYldWmwrbeyzXaihinwcgxkjXYl~WYxYhqk\
uarhxkzU0$5$0$7$4$6(4/eWa_kWXsbkezmagtszwWa_kXZsbkejxagtc_WYlxuXxYfqszwbgdenwegdlWWqbeyzXaihinwXj\
qkjxrbuezarx30$5$0$7$4$6(4/gWYeejyaYWtnZrjmejyfqW~YafgZlentfqfzwXb__mcrhpkentbqfzwnfdquxXwqkzuqZg\
yjWjgtkiwja_cobsbwfzmdgtszwja_snasbwfjxdgtcF0$5$0$7$4$6(4/cWa_kWXsbkejxagtcWntbsejYrhddmWYlhuWxYf\
qszYrhdenwcgt70$5$0$7$4$6(4/cWXatmXsboejxbghqnwbgdlentZWezwYa__WYsbsejxcgtsWntb_ejZrht70$5$0$7$4$\
6(4/bWYuseXrjhymwvXsm_WWghuWxYfqsjZrbsejZrx30$5$0$7$4$6(4/ZWYdWkWXcaczuZamcF0$5$0$7$4$6(4/YWYYtmW\
uZWWzXXx30$5$0$7$4$6(4/eWYusmXsjpenwaieyzwqfyejYca_kjxspZeWXsdmmjxbiWvXxsht75$~2/$~3#0(1/$bB#1#0(\
2/$fL#2#1(2/$lh1$~4#3#2#1#0(4(1/$X3$~u2$~4#4#3#2#1(4#0#4#3(4$qZ2#4#3$a1$1$1$1$_C$1$1$mD$1$kD$1$hA\
(2(2(3$B$1$1$C#0(1^$~4#4#3#2#1(4(3$tW1$~4#4#3#2#1(4#0(2(6(3(2/aWYeWjyaYWlWWqhiWXwy10$5$0$7$4$6(4/\
ZWYasmwuba_mwWndWWwYWo70$5$0$7$4$6(4/YWWYdWXrZdeiXrXo70$5$0$7$4$6(4/dWYeumwrfauiXbgtsjyYcmezwbais\
WZrhx_XyXWmsWay10$5$0$7$4$6(4/eWYWtmXagqkjyYkWlYmudasmuqZmcmZrlq_ownf~mXarhlvnvYqqkjxfu30$5$0$7$4\
$6(4/cWYeumwrnteWZsnlWnYrh~mzXagqkjYbgxkkXXeZWzZaYwknwcgt70$5$0$7$4$6(4/cWYeumwrntmWZrpxmWyYYdWjW\
nfpeXZrhpWowz10$5$0$7$4$6(4/eWYeuWYrhtckZXmZfexagdfzXaguezwrpheyWnfZWzaXjtejbrnq70$5$0$7$4$6(4/eW\
YW~WYbiZ~XXegZ~nmudifjZrrqsmbrpqkiwXsqsnwqXifzarf~eexhgdfjZhgefzwrx31$_9/$g2$h2$B$1$1$C#0(1^#0(3$\
L#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2\
(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z\
3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2\
(5$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_\
2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$L#0(1(2\
$iF$B$1$1$C#0(1^#0(3$L#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f\
1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4\
$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$L#0(1(2(3/ZWYemjyXWYlmuWelWXU0$5$0$7$4$6(4/c\
WYeejyaaqejyZimWzwZkimnwrhZtmWqXmkWYrnqkiwccmcXacgtcF0$5$0$7$4$6(4/dWYeWjyagummwrnZfXyZoW~marZheo\
wqZafjwWoqczabimkzaeoqezwrv30$5$0$7$4$6(4/dWYeWjyXeaknwuhasnwdmqckXnZmcWwagmcoarv30$5$0$7$4$6(4/Y\
WXadWXXiheF0$5$0$7$4$6(4/bWYW~WXacdejyXgqsnwWiqkiwbauezwaiqcF0$5$0$7$4$6(4/aWWYtmXvhiWXxubakWwWex\
umU0$5$0$7$4$6(4/bWYa~mWYiZlXZaeZtmWqXmsnZz10$5$0$7$4$6(4/ZWWYtWmufeWkXXeZWjYbeZaF0$5$0$7$4$6(4/a\
WYeejxZoZeWYYcqczU0$5$0$7$4$6(4/bWYeezXrfqcjWXeqcjyWYgumwsZqsmXrZmenwqhpkWXbgpcF0$5$0$7$4$6(4/bWY\
qkeyWcqcnwbceezWrfqczYZeqcjU0$5$0$7$4$6(4/ZWYedmWXdqcjXXdqcjV0$5$0$7$4$6(4/aWYusmXrpZemXagxsmU3$~\
2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/YWYWdmWYiZaF0$5$0$7$4$6(4/dWYeezXqptm\
WZrlmk_WWehmXwZeyWzwbmmczU0$5$0$7$4$6(4/YWYqcewWXockWXaqcewWv30$5$0$7$4$6(4/bWYeezXrfmkkWXaiWnwrh\
mkF0$5$0$7$4$6(4/ZWYokWXnhhdWXZgdeewnz30$5$0$7$4$6(4/XWWkdWWWZasF0$5$0$7$4$6(4/aWXaazyXaiejYqpdWW\
wbYokyXagt70$5$0$7$4$6(4/YWXaezyWWcmmwWft70$5$0$7$4$6(4/ZWYalmuZodWWwWdmWzU0$5$0$7$4$6(4/bWYeezya\
YiWzyceq_mmqfqckXXeZeiwckqezU0$5$0$7$4$6(4/bWYeezyaau_murfemzYrptuWxcgxekXXeZWzXcgq_Xwz10$5$0$7$4\
$6(4/bWYa~WYvjasmyYYqcmWrfxeXxdYtsnYsfqkF0$5$0$7$4$6(4/aWYa~WYXfhdeXvbaezWWgpkXZsfqcnU0$5$0$7$4$6\
(4/bWYW~WmuhuuWwvbakmuqXmsnYdelWzU0$5$0$7$4$6(4/ZWWYtmXvZacWwZeeWzU7$~2/$~3#0(1/$bB#1#0(2/$fL#2#1\
(2/$0/$mX1#4#3#2#1#0(5/$~H#5#4#3#2#1#0(6/$X3$~H#6#5#4#3#2#1(6$c2#7#6(2^#0(1$_7#6#5(2(2/cWYeezXagp\
ckZYcqcnYrfZlmuWe~mWU7$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$0/$mX1#4#3#2#1#0(5/$~H#5#4#3#2#1#0(6/$X3$~\
H#6#5#4#3#2#1(6$c2#7#6(2^#0(1$_7#6#5(2(2/bWYeezXagpckWXaiejYbgpcF2$~2/$~3#0(1/$X3$c2#1#0(2$_7#1#0\
(2(2/fWYeejyaguejyeaqWjydmqsYarntmnwiiqckYZehWzWqXm_ocdgpnowqv33$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#\
2#1#0(3(3/eWYeWjyaguezZqndnWydmqkYwagmc_XYYpkWwWYp_oZy13$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(\
3/bWYqsmXrfmkmwuXammwZeeezwbaqcjU0$5$0$7$4$6(4/fWacezwYglejWYZqkjyXgqkWnYgtkkmbqZfYyhuqcXnbgtsnwq\
radnuZehemwnfhWmwqvqfjarhafjwgmqkF0$5$0$7$4$6(4/bWXetmXrfatWZvbaezWWgpcnYrlqsnZrx30$5$0$7$4$6(4/X\
WXeleqtXqcuWelx70$5$0$7$4$6(4/XWZYejzWYocumXgdajV0$5$0$7$4$6(4/ZWYeezWqpZemmZgdajXrx30$5$0$7$4$6(\
4/bWYeumwqfqkkXZeqczYrfqezyXWmsmYcgt70$5$0$7$4$6(4/aWXetmXagpcXzXWq_WYbgpsmwbaqkF0$5$0$7$4$6(4/dW\
XetmXXm_kzWYlxsjYbgxkWqtjZikYYm_kzZeiqcjxYm_sjmvZoyjXrZmcWwaoyejZdgpcYwz10$5$0$7$4$6(4/dWXelWqtZh\
umWeltkWntjxcnYrjxcuyYm_kiYYm_kzZeiqcjxsXcleotbqkWwWedvnwckqcjaqdmWjV0$5$0$7$4$6(4/cWYa~mWagZ~WZv\
Xke_aXphXYybem_WwYYqcjWcgdcjagw30$5$0$7$4$6(4/ZWXedeXvXom_mYlhemwrZgyjWXgtczYnfeyzwZeeyzwz13$~2/$\
~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/YWXqkWwXu30$5$0$7$4$6(4/gWacejyYbqsuXrfqknwckWnuxqpeyjxgepk\
zyXWmsWnagtejZrlWfYntfhnuxstmczwz10$5$0$7$4$6(4/gWYqsmwZmhiWXrdqkjnXgtejXrjyWYntfdnuxsrmczwvbcezu\
WehinwYbqsnwZg~WoaYlpsYntjlXjwrx30$5$0$7$4$6(4/fYXqkmwYglWXntftseWrbqkmwZgumuxqleyjxeepkzyWacmmwZ\
eqmuxqhtkjnXglejXrfuuXntfZnuxspmczwz10$5$0$7$4$6(4/cWYatWntdmmuxqheyjxcedlentZqcWwYa_cnYYlpsXntj~\
WzU0$g2$3$q3$p3(3/aWYqcWXrnpeWyXWiejwbcqsWYrv30$g2$3$q3$p3(3/fWYW~WYbgZ~XafgZdXabeZdpmhghvowdmqcj\
xufiWjXqZmcWwjYofzYsv30$g2$3$q3$p3(3/cWYcejXXglWnwqjZtnXuZWumwqbaymwdcqkXZrfxcF0$g2$3$q3$p3(3/bWY\
eezuudmezmuZqejWZgdczXXjqkeZrbqejwsv30$5$0$7$4$6(4/ZWYWtmmZgdlWWqbaanwz10$5$0$7$4$6(4/YWWYdumYgdl\
WWqbaymwz10$5$0$7$4$6(4/ZWYeejyWZkezyZYctmWWgp_mmbgt70$5$0$7$4$6(4/aWYWdmXrfqkmXagtsmXagtcF2$~2/$\
~3#0(1/$X3$c2#1#0(2$_7#1#0(2(2/YWYuceyWYeWF3$~2/$~3#0(1/$bB#1#0(2/$X3$pb3$2$c2#2#1(2$dB$jJ$c2#2#1\
(2$_1$c2#2#1(2$c8$c2#2#1(2$_7#2#1(2(2(2(2$y_2$c2#2#1(2$rh1$c2#2#1(2$nJ$c2#2#1(2$_7#2#1(2(2(2(2$rd\
3#2#1#0(3(6$2|$tV$pb3$2$c2#2#1(2$dB$jJ$c2#2#1(2$_1$c2#2#1(2$c8$c2#2#1(2$_7#2#1(2(2(2(2$y_2$c2#2#1\
(2$rh1$c2#2#1(2$nJ$c2#2#1(2$_7#2#1(2(2(2(2$rd3#2#1#0(3(6$pb3$2$c2#2#1(2$dB$jJ$c2#2#1(2$_1$c2#2#1(\
2$c8$c2#2#1(2$_7#2#1(2(2(2(2$y_2$c2#2#1(2$rh1$c2#2#1(2$nJ$c2#2#1(2$_7#2#1(2(2(2(2$rd3#2#1#0(3(6$2\
^$pb3$2$c2#2#1(2$dB$jJ$c2#2#1(2$_1$c2#2#1(2$c8$c2#2#1(2$_7#2#1(2(2(2(2$y_2$c2#2#1(2$rh1$c2#2#1(2$\
nJ$c2#2#1(2$_7#2#1(2(2(2(2$rd3#2#1#0(3(6$xD^(3(2/YWWYtWmuZacWwZam70$5$0$7$4$6(4/aWYa~WXaiZlWWnfhe\
Xxaw30$5$0$7$4$6(4/ZWYW~WmuZWeiwYcucnU0$5$0$7$4$6(4/dWYW~WYXiZ~WZujWfowudasWwXYpcWwcoefjasv30$5$0\
$7$4$6(4/bWYW~WYujmmWwubaWjWqluWXwy10$5$0$7$4$6(4/aWYqsWyXaqsWybeatmuXeZWjZaw30$5$0$7$4$6(4/XXZYe\
zmXXukjwy10$5$0$7$4$6(4/dWYeWzyYeWdnmci~ejZegpkkXXeZWzXcY_mjarf~eowqx30$5$0$7$4$6(4/bWYcmjXrZiejw\
vfqW_WWcqcjXXducnwZiqczU0$5$0$7$4$6(4/XXXukeWsZscWmrfp70$5$0$7$4$6(4/dWYalmXagZtXYbgZdoauheXkYZYp\
sWwXYpcWwfqq70$5$0$7$4$6(4/YWYamzwWv30$5$0$7$4$6(4/aWYa~WXvhaientjpezmYlhejwvZgyjXrZgyzWrfZWjZaw3\
0$5$0$7$4$6(4/bWYeezXrnteWyXWmsXYZgqkjU0$5$0$7$4$6(4/XWXeleqtXqcuWYlhyjntz30$5$0$7$4$6(4/aWYmsmXY\
lhyjnthhdmXaa_suxYltkWwYelWXntb_kjV0$5$0$7$4$6(4/aWYmsmXYlhyzwwXge_WWehWnYYlhyzw_10$5$0$7$4$6(4/Z\
WYemuxYltsknWgdeWwYceyzw_10$5$0$7$4$6(4/YWYqcWntZqcWntZqcjU0$5$0$7$4$6(4/ZWYdmWntb_suxrrZWeXZa_su\
xYltkWwz10$5$0$7$4$6(4/cWYqcWXYlhyjnthlWjWYa_suxYlt_WwqfZWnwqbYenwrfZqkWXaqkmXYlhyjnthpWjwXceyjnt\
b_kjYqftemwqbcmnwrfZqF0$5$0$7$4$6(4/cWWmkWXYltskXaceyjwbehqnwqhZi_WWelenwYamczXcgp_Wndgtcjm_10$5$\
0$7$4$6(4/aWYeyjntb_kjXqXamuxYlhyzwYelWjwXa_cmwvXamWntb_suxrdmcnWYa_suxYlt_WwqfhmuxXgt70$5$0$7$4$\
6(4/aWYemuxYlts_WaehuWntb_kjzXWmsWXbep_WYYltkF0$5$0$7$4$6(4/bWYqsmWrjlWnWrhddmWYglWnYrfhezU0$5$0$\
7$4$6(4/iWYusmyYeqejyYkuejyfqq_YycuatpduragzmuZvnqwuluWzYnfpeiwZehWpwkgdczWkg~fzuqXmfjdrZpkZcrtmf\
jxkYnfzwz10$5$0$7$4$6(4/aWXatmXvheWkXXgZWnwqjmezXbgt70$5$0$7$4$6(4/ZWWYdeXvfeWkXXeZWzYaw32$~2/$~3\
#0(1/$X3#1$c3#1#0(2(2/ZWYW~mWudWakXXeZWzYWv32$~2/$~3#0(1/$X3#1$c3#1#0(2(2/aWYqsWyacWtmXrXYtmuXeZW\
jZWv30$5$0$7$4$6(4/ZWXamWwqplWuyXWmceXZet70$5$0$7$4$6(4/ZWXamWwqphWuyXWmceXaet70$5$0$7$4$6(4/aWXa\
WzyYcmejyXWmceXagqcjxWx30$l1/dWYeezwZaqc_Ycm~WXyfiW~WXggdczWggdcjWcgdcjYbiqkjbegp70$l1/bWYeezwWcq\
smwuheW_WWaqcnwqbuWnwrbqejYrv30$U/aWWYdWXrdqcnwXaq_mwagZanwy10$U/XWaYdmWXfhiewy10$U/YWaYdfXvZWsmq\
lWhWe~tXqcjuYkxbiXWz~_mwqZYsWqlkpsmXz10$U/ZWYctmXubmWkXXeZeiwXfpeuU0$5$0$7$4$6(4/ZWYqceyZYWlWWZgp\
cnXrXo70$U/ZYXqsewXgpqmwXgddmmqbcejXrbgejwadqsmwz10$U/ZYXqsewXgpquwWgdezyZacejyXeYumwrZpkewYbqsew\
ZgpanwZgt70$U/XWXediXf~WsWqlkZejuZkufWuYm_vzWrfdaiXe~ycjnXghajoYhdezU0$5$0$7$4$6(4/bWYW~WYrha~WYb\
gZtmWqXm_mZz10$U/aWYa~WYXeZ~mnvbaWjWqZokXZZft70$U/aWYW~WYuZWumwqZmejwYeaazwZgaazwy10$U/bWYW~WYubm\
WkZdmleiXqZmcWwbmm70$U/bWYW~WYuhiW_ZbmleiXqZmcWweem70$U/fWYW~WYujyW_ademc_ZhemckbjmpXYycgmcnuqdac\
jXqZacjWq~uXF0$U/ZWYW~WmuZWWjYYelWF0$U/ZWWYtmXuZWWzXYepWF0$U/cWYW~WYuhiWkXnZmcWwdmqkXwdmq_Wwy10$5\
$h1$c5$q5$r5(4/aWYW~mWuhiWkXXeZeiwbim70$U/ZWYeWjyWYeuWwy10$U/aWYeejzaYiWzyXWmkewbcmejYqz32$ZC/$mK\
#0(1/$xF#1#0(2/bWYemjyYeWdnYubyezWdgpcmZrZp_mZrXo72$ZC/$mK#0(1/$xF$iR#1$dc1#1$zm1#1#0(2(2(2$sb1#1\
#0(2(2/aWYemzXrnZeiXZipezWy12$ZC/$mK#0(1/$xF$iR#1$se1#1$gm4#1#0(2(2(2$sb1#1#0(2(2/cWYWtmXaitejwcc\
mmzYrfZ~XYbixejwWfqmjZrfZtmWqXm_mYci~ejwbiu_nwy12$j1/$i8#0(1/$u6$Zn2#1(1$~k2$s7#1#0(3(2/aWYeejyXY\
Y~mYubakWwWgqkiwcgqkeU4$q4/$oW1#0(1/$jl1#1(1/$il1#2$sP#2$am1#2$Yl1#2#1(2(2(2$jN#2$mf1#2$tg1#2$om1\
#2#0(2(2(2(2(3/$tq1#3#2#1#0(4/ZWYemjyWYeuWxy10$l1/ZWYqsmyWYokWXrdaizU0$U/WgXgrF0$5$0$7$4$6(4/bWYW\
lmXuhuejYubakWwWYpcXZdgp70$5$0$7$4$6(4/WXbdqiU0$5$0$7$4$6(4/XWXeyjzYXqkWntZdmuxz10$5$0$7$4$6(4/YW\
YadWXYldsWntZukF0$5$0$7$4$6(4/YWXadWXYldmjXYlt70$5$0$7$4$6(4/ZWYedmXYlhmzXYldmjV0$5$0$7$4$6(4/YWY\
WdmWXbqcF0$5$0$7$4$6(4/ZWWYtmWufeWknYgdWjWqhmeiU0$5$0$7$4$6(4/YWacejyXbalentZqkiWqZgmuxz10$5$0$7$\
4$6(4/YWYYleXuZWWjXZu30$5$0$7$4$6(4/XWYgckWnZcWF0$5$0$7$4$6(4/YWYWleXuZacWwXbm70$5$0$7$4$6(4/XWYg\
ckmXbZlmuWeZqWU0$5$0$7$4$6(4/bWYW~WYuheW_ZamlmWwXeZeiwcmm70$5$0$7$4$6(4/XWaYejntv30$5$0$7$4$6(4/Z\
WYeejXXgpckXZglmmwqXYlWWqbWaF0$5$0$7$4$6(4/YWWYteWYgtsmWrZeejwWv30$5$0$7$4$6(4/cWYeejyaguejyckq_W\
YrrheyWqXmsnX_10$5$0$7$4$6(4/bWYeezXagxckmXqdWWwcgq_WYrz30$5$0$7$4$6(4/ZWYeyjzYa_kyXwZWWjXailmF0$\
5$0$7$4$6(4/aWYeejyYcqcXzXWmsmY_10$5$0$7$4$6(4/aWYqsWzaaWlWWYgpkXXrfu70$5$0$7$4$6(4/aWXetmXrZYdeY\
wjmumwwdeezWWgp_XZrfu70$5$0$7$4$6(4/aWYeejzWdelnXubaWmwnflmnYrz30$5$0$7$4$6(4/eWXetmXrZYdeYwfiejZ\
vnaX_bduqckbjgdakZbgdcnXrfhepwggpkWbrtqkiwWqqkownf~eZbrvqkF0$5$0$7$4$6(4/eWYWtmXufqmnwujyejafghfz\
yZamkWwWepeYbrtqkF0$5$0$7$4$6(4/bWYeezyXfetnYubammwqXiejwZkqkXZrfqkF0$l1/aYXaejXZgpkzmqZYmuWrhhmu\
XrhpcjxWv30$l1/aWYusmwXceWzwqZokeWYgdumwqfxceU0$l1/ZWYlsmnXYlsmwqbmsWWpbiimvYgpcjxWv30$U/ZWYmsWyW\
aaazWqdaajU0$U/ZWWYtmXwZWWjnqdaajXqfaazU0$U/ZWYeWzyWYokmmqdaajXqx32$j1/$i8#0(1/$u6#1#0(2/YWYYdmWY\
cZWF2$j1/$i8#0(1/$u6#1#0(2/bWYWlmXagZtnYagZtmuXeZeiwakm72$j1/$i8#0(1/$u6#1#0(2/bWYeejyaYWdXZubaWj\
WagpsXYdgp70$5$0$7$4$6(4/dWYeWzXqpdeXyakednaunymzafexceyacacjXqZmcmuqrifF0$5$0$7$4$6(4/aWYqsmXrXo\
cjWXghumwWfpsjmy10$5$0$7$4$6(4/bWYeejyYcqcnmrnxmWyYYmcWwdim70$5$0$7$4$6(4/aWYaduXwXgekZbolmmwXWqc\
zZagxenwz10$g2$3$q3$p3(3/bWYeuyWrhZiWXrhZtmWagdiyubgtkjXWhZlmuWelmmYrZckiZrhtsmXacdezwy10$g2$3$q3\
$p3(3/ZWWYdWXrdqkWXZcdezwWbiezwy10$g2$3$q3$p3(3/aWWYdWXrdqcnwYYiezmnZpezwrbWijU0$g2$3$q3$p3(3/dWY\
eezmnZlezwrXaWnwbchezwuZeenwcchezwYYyezwuZWWjXZeqkuunhqkzwZaWfzwy10$g2$3$q3$p3(3/cWcheWyZeWlWZrlq\
knwnXuezZrdqcjZdeqkuundqkzwckqejXpbqkjU0$g2$3$q3$p3(3/cWYeejyYeiejyXiq_nwnXuezZrfqkiwckqejYpbqkzZ\
caqkjU0$l1/gWYqkmuWghWmXaghezYcg~ejxbmq_mwfgpkzwqdYfzYYgdWowshpcjWYcmejXrhuezZrjtWowZgdfjwrdYfzYd\
glWnwegxkjxrZasmvYcYviXrftsmWYglinwegpkjwZnqcmYdglWnwegxkzwqfxceU0$5$0$7$4$6(4/YWYWdmuYYuceU0$U/X\
WYocuzXYYsWqlkZezmmbWzpxXgpkeuYm_vjwWXw70$l1/YWYidWXXYo_kWXXhWwdtZqkeuYm_vjWrfdaiXe~ycjmWz30$U/aW\
YWteXrdmcnmqZoc_WXb_cmwqZgyzYrfdquxagpkewYgaazmqz30$U/aWYokewXsdmmXvboezYqbaazmqZoc_mmbm_nxYgdaiX\
qlykmwqZYsWqlkZejwXXhWwdtdqczmmbWzpxcgpkeuYm_vjwWXw70$U/ZWWYtmmqbaajwZYo_kWYdqsWwamdaiXm_zsmwXXhW\
qltZqczmmbWwtxWgdczmmbWzpxqXYqF0$U/ZWYYtmmqbaajwZYo_kWYdqsWwamdaiXe~ysmwXXhWwdtZqczmmbWzpxWgdczmm\
bWzpxqXYqF4$j1/$X9#0(1/$m_1#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2#0(3/$YF#3#2$Zz4#3$A#3$tI#3$gI#3#2(2(\
2(2#1#0(4(3/XWWeyjxWa_cF0$U/ZWYYtmWZeZdXmubaWjWqfaaF0$U/YWYocmWrZocmWXftkewz10$5$0$7$4$6(4/YWYuki\
WnZasjU0$5$0$7$4$6(4/YWYaajnWYwkjwrXaWzwWaceewYXaqzwqhdeewZhpkzWXYokjwqXaWjWXftkmmqbYeewXjtczwy10\
$5$0$7$4$6(4/YWYWkWitpZmWstbWzzWsx30$5$0$7$4$6(4/ZWYeejyZYc~WYrZoejyYYmcWwZYs70$5$0$7$4$6(4/cWYee\
jyYeWtnYulqezmudafjXfgxejwXoqsnwnfZeowqfafzmfgp71$YP/$X3$i4#0(1$c3$i4#0(1$tH#0(1(2(2/aWYW~WYudqWk\
XnZmcmuqhiWF1$YP/$X3$i4#0(1$c3$i4#0(1$tH#0(1(2(2/aWYqsmXrZqckWXaq_WXrfqcF1$YP/$X3$i4#0(1$c3$i4#0(\
1$tH#0(1(2(2/bWYeejyacqkeyXiqknwnXiejZrZp_WZrbqejZrv30$5$0$7$4$6(4/ZWYac_XXmdeiWnfpeyXy10$5$0$7$4\
$6(4/gWacejXrdqcnYca_czZYlxcYwqhtcWnrZqsmwZgdfjwXaqseWZgtkXZYldvXntjpcYwqhtcWnrZqsmwZgpejwsXs70$5\
$0$7$4$6(4/bWYqseXnhZdnYXaqcjyXWmkXZYfqsjU0$5$0$7$4$6(4/ZWXedWXZghumwXex70$5$0$7$4$6(4/fWYqcWXrdm\
k_WbgxWkXaghWoanhtc_XaglunaYtqkjxrnlmmuqZmcmuqpmmowYvq_YxrlmkF0$5$0$7$4$6(4/cWYW~WYbYtc_XamhWowXm\
qcjWegpcoXrnuunurhp70$5$0$7$4$6(4/eWYeqmwrnpeXZsn~WYyfcW~mbrZhuowqZifzuqXifzuqtyezbegeqnwrjtcF0$5\
$0$7$4$6(4/aWYeWjyYcmcXyXWmsmYy10$5$0$7$4$6(4/YWchemwWcheuwuXauiXYgduiXy10$5$0$7$4$6(4/ZWYWtmmuZm\
ejYrXmejYrfpuiXYgpuiXXhp70$5$0$7$4$6(4/bWchemvYmluiXXeq_iXuZuezYrhqcWZrfpuiXcgluiXbchejZrv30$5$0$\
7$4$6(4/bWYqsWyaYeejwbmdeiWqhmWjZy10$5$0$7$4$6(4/cWYWtmXpbeejYrftWkYpbeezZubaWjWcgdcjXcgtezYrflWY\
Zrf~WF0$5$0$7$4$6(4/aWYcuiXYgpckWagdcXXpbmezXrfpemwy10$5$0$7$4$6(4/fWYWtmXpbWlXZulqWowXflsmarnlvX\
yjgWlXYqdmsWwXeZWjdjeZviXesqkewpbmfjwy10$5$0$7$4$6(4/dWYW~WYuhuWkapbiWkafmpuowZkq_owqbyezbrfduowq\
XyezbrfZuowggp_mbrrqcjXhghfjwdchuowcsqcF0$5$0$7$4$6(4/WWdhWeU0$5$0$7$4$6(4/ZWchemwYYsckWXchmmwZu3\
0$5$0$7$4$6(4/eWcheWyYcWlXZulWXkbhmhfXyjYYtnYqfefzcrflmowjgpsmZrlqczWggtfjwXwq_nwqfqfzZrfZunwdgp_\
mcrlqcjbpbqfzaXhp70$5$0$7$4$6(4/eWYqcWXZgtk_YcYmc_WWcqcjaZgxWYxZomkjwdcqsWYbgtcjZeidfjwz10$U/YWch\
eewXsdWmmqZisWX_10$5$0$7$4$6(4/aWYmsmyaYalWWqhiWjYz10$l1/WmdqcXXmdWYdXnXhWthnx30$5$0$7$4$6(4/pWYe\
mzXrboezYshxuvxqpZfYbqtmkknjglWXxYhtejZrfxvZwv~aYjfsdb~adv~ivvxvzWozevzmYkeneZgcjfghqowqZtcYwWfpc\
kadexWzYqfmcvXrfhqmwqZacjWqZfxcbrbkfjwrrinjcrzqczhqfdhvddltczU0$5$0$7$4$6(4/dWYeejnZgpc_Ycm~mmuub\
afzuXoqcjWfgpkoZrpmenwYjqczurv30$5$0$7$4$6(4/cWYeejxXducnwZgqcjwXducnWYgxkzXbYeejxrfZWjxWx30$5$0$\
7$4$6(4/eWYemuXrfpanwqhdeXZqhpczWba_ejxcehymwqfoejwrXeimwdgpkWXrfpsjmz10$5$0$7$4$6(4/YbZkizmWgtke\
nrhYezoXgxkjxrlsamwXlskuWrhxkjwWZucjmy10$5$0$7$4$6(4/aXXqkuWrjdamwXZqcjoYgpsjoYgxkenrfkezwXbscfXr\
hxsjnadqcuWsjtcjmy10$5$0$7$4$6(4/bWYeejyaYWtnYubaWjWqlmenwy11$YP/$X3$i4#0(1$c3$i4#0(1$tH#0(1(2(2/\
ZWYWtmXuZWWjXau30$U/bWYWtmXuhee_YdmlmWwXeZWzmqlWfF0$5$0$7$4$6(4/bWYW~WYuduWkXcgdunwnfZmnwqjiezYdg\
p70$5$0$7$4$6(4/YWYeyjwWYeyjxsZm70$5$0$7$4$6(4/ZWYusWyWYhuWwXu30$5$0$7$4$6(4/aWYmsWyaaalWWqbqWjYz\
10$5$0$7$4$6(4/ZWYmsmyWYimWxz10$5$0$7$4$6(4/YWYateWrbcejXsbq70$5$0$7$4$6(4/dWYemjyagmsWydgmWjyfas\
ezZsnlmmuqZacjWqfeXzay10$5$0$7$4$6(4/aWYa~mWqfWlWWnftWnXqx30$5$0$7$4$6(4/ZWYeWzyWYimjXz10$5$0$7$4\
$6(4/YWYateWrZeqmwXit70$5$0$7$4$6(4/cWYWtmXqfWtnYunqW_XYedeiwWepeYweu30$5$0$7$4$6(4/cWYW~WYqZmkXy\
ckWtmuXeZWzYcepWjay10$5$0$7$4$6(4/ZWYmsWyWZaduXvbaWjWqXseF0$5$0$7$4$6(4/ZWXadeXvXoekXXeZWjmagiWjw\
z11$_9/$X3$tB$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(\
1(2$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2\
$e9$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2\
$h2$B$1$1$C#0(1^#1(3$L#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1\
$1$C#0(1^#1(3$L#1(1(2(2(2(3$cI#1(1#0(5^(2$gd1$h2$B$1$1$C#0(1^#0(3$L#0(1(2$g8$h2$B$1$1$C#0(1^#0(3$\
L#0(1(2$eA$B$1$1$C#0(1^#0(3$L#0(1(2(2$cI#0(1(3(2/aWYWtWmubmenwubaWjWnftmnwWv31$_9/$X3$tB$h2$B$1$1\
$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B$1$1$C#0(1^\
#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B$1$1$C#0(1^\
#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C#0(1^#1(3$L\
#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(\
2(2(3$cI#1(1#0(5^(2$gd1$h2$B$1$1$C#0(1^#0(3$L#0(1(2$g8$h2$B$1$1$C#0(1^#0(3$L#0(1(2$eA$B$1$1$C#0(1\
^#0(3$L#0(1(2(2$cI#0(1(3(2/XWWYluWuZWWzmWv31$_9/$X3$tB$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1\
^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(\
3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(\
3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C#0(1^#1(3$L#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$L#1(\
1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2(3$cI#1(1#0(5^(2$gd1$h2$B$1$1$C\
#0(1^#0(3$L#0(1(2$g8$h2$B$1$1$C#0(1^#0(3$L#0(1(2$eA$B$1$1$C#0(1^#0(3$L#0(1(2(2$cI#0(1(3(2/XWYYdmu\
XZm74$~2/$~3#0(1/$~2/$qT#0(1/$X3$lu5$2$lH#1$c2#3#2(2$jJ#1$qU#1$nJ#1#0(2(2(2$jJ$c2#3#2(2$_1$c2#3#2\
(2$c8$c2#3#2(2$_7#3#2(2(2(2(2$vQ$2#1$lH$qU#1$nJ#1#0(2(2$XV#1$nJ#1#0(2(2(5$vQ$2$c2#3#2(2$lH$_1$c2#\
3#2(2$c8$c2#3#2(2$_7#3#2(2(2(2$XV$c2#3#2(2$nJ$c2#3#2(2$_7#3#2(2(2(2(5(8$zq2$2#1$c2#3#2(2$lH#0$XV#\
1$nJ#1#0(2(2$c8$c2#3#2(2$_7#3#2(2(2$XV$c2#3#2(2$nJ$c2#3#2(2$_7#3#2(2(2(2(8(2/XWXqceU0$5$0$7$4$6(4\
/ZWWmkWyWYieWwqbiWzU0$5$0$7$4$6(4/ZWWmkWyWZelWWqbmmWwqdmmWwqx30$5$0$7$4$6(4/ZYXaejXrhhimwWghejU0$\
5$0$7$4$6(4/bWYemzmshlWnwqXaejWYYokjxZeqcjmqjZiF0$5$0$7$4$6(4/YWYYtmmcldkewrZatvotZqsvotXqczXch_k\
F0$5$0$7$4$6(4/ZWYisXyYcxmvotdxekYYmheWwWeZsmjZWleYwZkpknnz10$5$0$7$4$6(4/XWiYleptXqkmmcltkeU0$5$\
0$7$4$6(4/XaXqciXuZWejwmbmlWWrv30$5$0$7$4$6(4/ZXXukmmsfhmeWrjliiWrbaWjwsfZaF0$5$0$7$4$6(4/cWYeezX\
agxckXZgpenwsXYqjyXWm_nuYe~eiU0$g2$3$q3$p3(3/aWYasmwufaW_XnfqkuuagZtmWqXmsnmnhqcF0$g2$3$q3$p3(3/Y\
WYYdWXrZdeiXrZcsmwy10$g2$3$q3$p3(3/aWYmsmXrnZeWXqdaijYrv30$g2$3$q3$p3(3/bWYeejyagmkWyXWmkXZqdmejU\
0$5$0$7$4$6(4/XWWgdWmXZdejV0$g2$3$q3$p3(3/fWYeejyYcqcnubYtc_YnlWfjwfgteibnnqczmnjqkjyYYdeiwWexeia\
fgpsowZsyezarfp70$g2$3$q3$p3(3/dWYac_Xagqc_YcgdiiZrnhWowbgdeownfZeownfZWowagdczWegpezuqpa_Warftez\
anfacowqZc_nwrv30$5$0$7$4$6(4/XWXedmmnZqcu~10$g2$3$q3$p3(3/cWYeejyYcqcnuZgZlmuWYpknuckqcjYrbuWnwd\
gpcF0$g2$3$q3$p3(3/fWYckmwudmWkZdmdvmZqnhvXyXZxejbqbofzcrntWXwZehWzWnfZWjaYxqspwy10$g2$3$q3$p3(3/\
aWYackWZgpezuWaqcnwagp_muYeqczXnZmejwrdasWYrfleiXnfqczwy10$g2$3$q3$p3(3/fXZZezmnZqczmnba_WYrftsmu\
beqczmnhpsnwunaiiXrnhfYyXZteiZdgpkzYnnyejwXZtczarbsezarnlmWwXeZWzmnfqcZwYjqsowy10$5$0$7$4$6(4/YWY\
WtmmoZZlWWqbosmmz10$5$0$7$4$6(4/YWYWtmmoZZdeXvbaWjnWgpkuXz10$5$0$7$4$6(4/YWYac_mnbqkuurZcc_WWYpsm\
my10$g2$3$q3$p3(3/bWYackWZgpezuXZteyWZgpkzYnbiejwXZtcjYrbsejYrv30$5$0$7$4$6(4/XXZdaWxqXYeixqXo70$\
5$0$7$4$6(4/XXZsseWrjhaWmshdqjwWv30$5$0$7$4$6(4/YWYgzyatpdaiXaZaejxYoZsWcnYqcWwmfquouaWpWWjfi_czm\
mbWzZXrflmzmelx70$5$0$7$4$6(4/XmzWWWWWYwspvk_cayfZYckjrpnXmjwWWwcjmy10$5$0$7$4$6(4/cWYeeywZgpcnWb\
Yt_mwqfpeWXbedkzXrfZWjxWx30$5$0$7$4$6(4/ZWYeWjntrhamwWbiWjnXgxsF0$5$0$7$4$6(4/YXbgsjWvZee_WWedqux\
Zw30$5$0$7$4$6(4/aWYcWjXrZwkkpYgdquxrjgejYrpdyWwagxymwXb_kzmqpheWwWelmfYrjqkF0$5$0$7$4$6(4/YWXede\
XwZWemwqXcyWwYgx70$5$0$7$4$6(4/YWXelentbatvWWgtsfXrZgyzwcbq_mwz10$5$0$7$4$6(4/YXXukmwXnZiWzWdetuX\
rjcquxrZkmzwZgd~mnYcqkjwXWqczmaetejpagdquxrZokF0$5$0$7$4$6(4/XWXelmmgld~frtZq_uWWgtcjnYgxienthdqW\
xrbqkF0$5$0$7$4$6(4/cYXaejXrbkezmgfqszwbitseWrdqkmwYdqsmwrftsuXrXqcvXrZokzmYfqczwXghejxXaqsuXrXqc\
WuXinejoaakezwrfhymwrbsejwrjtcF0$5$0$7$4$6(4/YWcdfmvYgZWWWWWWemwrhZWWWXgtkzwrhtcF3$~2/$~3#0(1/$1/\
$X3$v6#0(1#3|$tV$v6#0(1$v6#0(1#3^$v6#0(1$c3#3#2(2^(3(2/eWYW~WYshW~XZYeZlYbsnW~WXnfdWjWqrinjZditWj\
U0$5$0$7$4$6(4/aWYW~WXuheWkXXYpcWwcgm70$5$0$7$4$6(4/WXb_kentfdaF0$5$0$7$4$6(4/cWYWajmsfhuWYbepkjw\
WYeuWYqhpsmubgxcjU0$5$0$7$4$6(4/aWYqsmXrhZmmwXcqkjU0$5$0$7$4$6(4/aWYqsmwZYqsmwuXammwZgpumwYgp70$5\
$0$7$4$6(4/aWYWdmXrfqkmXrfqsmXrfqcF0$5$0$7$4$6(4/bWYeejyYeWlWZrXuejYrfhmnwbeuezwy10$5$0$7$4$6(4/b\
WYeejyYYomjyXiqcWZrfqcjXcgdiXxaiqkjU0$l1/ZWYqsWWYftkmwvXaazWYglymwXaokjXrZpsuXrZeazwYgdkF0$U/aWYm\
smXYftcjnqXaWzmqbimewrfdazzWYYsWqlkZezmmbWzpxqXYqF0$5$h1$c5$q5$r5(4/cWYeezXagxcjnbgdWXwqdeWzwqbse\
zWqdqcWnXgmkjYqbqcjwy10$U/ZWYWleXWbokjwXflmknXgZWjnqZgWenqhpkewaw30$U/YWZocWzXXhWqltXqciXl_XsWe~k\
dejwXXhWwdtfhWuwXfdeF0$U/bWYW~WXXfZlXYudaazZwdasWwXeZWjnqlWfF0$U/XWWqcfwaXqkewWWqseWrfZmewYhpkF0$\
U/aWYeijyZaalnXvbakWwWedajZbeleF0$U/XYXaazwWYocWwxXaaiXm_zcmwXXhWwdtfZaeV0$5$0$7$4$6(4/aWZYmzWrXe\
ejxpbalmmXitcnvYgdeuWshhuWwpbqk_WWeheeXshtuiXrZgmzXpbqsWYpbqczU0$5$0$7$4$6(4/cWYYmzwXchezmWidqWxW\
Yq_iXrbiuiXrfheeXshpuiXrjtcmmYidaWxXglsmwYgismwqbaqWxrfismwshpkkWZYkmzYpbqkzXXZucnvYgdmnvYgpkmmXi\
tsmvYgxkzU0$5$0$7$4$6(4/bXXwcmvYgdiWxYchezWZchejwXYcmzwachejxvXauiXXbu_mvYghWnvYgpsmmYitknvYgxkF0\
$5$0$7$4$6(4/aWcheWXrdhumvYehtmXrdhWuvYmdWWwYchenvYy30$5$0$7$4$6(4/YWXWdmWrbqsmwnZeezvYWksWU0$5$0\
$7$4$6(4/aWcheemsZismwWbismwqXcaexrdismwspZemvYaismU0$5$0$7$4$6(4/ZWYqsWzWaaezX_10$5$0$7$4$6(4/XW\
WaijU0$5$0$7$4$6(4/ZWYWlmXvXkekXnZmcWwWhq70$5$0$7$4$6(4/aWYgdeXwXge_YcmxenyacqsmWrZpsWWrfZfnwcYss\
F0$U/XXXWeew~10$5$0$7$4$6(4/bWYeyjzYa_kyXwheWXxuluW_XYedWjWqnqeF0$5$0$7$4$6(4/aWYdW_XnfasjXvZacWw\
YeqmzU4$j1/$X9#0(1/$m_1#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2#0(3/$YF#3#2$Zz4#3$A#3$tI#3$gI#3#2(2(2(2#\
1#0(4(3/YWYackWnbakWU0$5$0$7$4$6(4/ZWXamzwYYYqzwqbm70$5$0$7$4$6(4/ZWWYdmWYcimzwz10$5$0$7$4$6(4/cW\
YW~WYujmmWwvnye_XYedWjWqpyeXwz10$U/bWYaajyZeaajyceW~nXvdeeiwXYpcWwXf~enU0$5$0$7$4$6(4/cWYWtmXagZd\
XZrZYtWarlqkWarlqcjWegxejwecq_nweiqkF0$5$0$7$4$6(4/aWYW~WYubqekXnZacjWqfqeF0$U/bWYmsWyacWlXZubaei\
wWelWXwdu31$q4/$jG$sc1$YN#0$1(2$h1$c8$h1$sN(2(3$ji1$h1$yg1$YN#0$1(2$1$u2$1$sC(2(3$sN$zg1$YN#0$1(2\
$1$e8(3(4(2/dWYW~mWaiZtnZrfWtnaudeWzWqXacjafgtmYxy11$q4/$jG$sc1$YN#0$1(2$h1$c8$h1$sN(2(3$ji1$h1$y\
g1$YN#0$1(2$1$u2$1$sC(2(3$sN$zg1$YN#0$1(2$1$e8(3(4(2/bWYWlmXagZlXZubaeiwWgqkiwbkqcXU1$q4/$jG$sc1$\
YN#0$1(2$2$lH(3$ji1$2$yg1$YN#0$1(2$1$u2$1$sC(2(3$xD$zg1$YN#0$1(2$1$e8(3(4(2/ZWYW~mWudaakXXeZWzYXv\
31$q4/$jG$sc1$YN#0$1(2$2$c8$2$xD(2(3$ji1$2$yg1$YN#0$1(2$1$u2$1$sC(2(3$xD$zg1$YN#0$1(2$1$e8(3(4(2/\
ZWYusWmsnZeWXsdm71$q4/$jG$sc1$YN#0$1(2$2$lH(3$ji1$2$yg1$YN#0$1(2$1$u2$1$sC(2(3$xD$zg1$YN#0$1(2$1$\
e8(3(4(2/bWYW~WYpZWtXXubuezWdgpcWZrf~enwaiqcF3$1/$q4/$1/$jG$sc1$YN#1$1(2$cH$a1$1$1$1$_C$1$1$mD$1$\
kD$1$hA(2(2(3#2$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1$c8$cH$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(\
3#2$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1$lR$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#2$M$1$1$1$p8$\
1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1(2(3$ji1$cH$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#2$M$1$1$1$p8$1$hB(2#\
0$m1$1%1$q8%1(1(3(6(6(1$yg1$YN#1$1(2$1$u2$1$sC(2(3$lR$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#2$M$1$1$\
1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1$zg1$YN#1$1(2$1$e8(3(4(2/ZWYemjyYcWlWWqbWaF3$1/$q4/$1/$jG$sc1$\
YN#1$1(2$cH$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#2$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1$c8$cH$\
a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#2$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1$lR$a1$1$1$1$_C$1$1\
$mD$1$kD$1$hA(2(2(3#2$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1(2(3$ji1$cH$a1$1$1$1$_C$1$1$mD$1$k\
D$1$hA(2(2(3#2$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1$yg1$YN#1$1(2$1$u2$1$sC(2(3$lR$a1$1$1$1$_\
C$1$1$mD$1$kD$1$hA(2(2(3#2$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1$zg1$YN#1$1(2$1$e8(3(4(2/ZWYW\
tmXuZWWjXau33$1/$q4/$1/$jG$sc1$YN#1$1(2$cH$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#2$M$1$1$1$p8$1$hB(2\
#0$m1$1%1$q8%1(1(3(6(6(1$c8$cH$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#2$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8\
%1(1(3(6(6(1$lR$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#2$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1(2(\
3$ji1$cH$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#2$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1$yg1$YN#1$\
1(2$1$u2$1$sC(2(3$lR$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#2$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6\
(1$zg1$YN#1$1(2$1$e8(3(4(2/bWYWlmXudqW_YdmleiXqZacjWqlWXF3$1/$q4/$1/$jG$sc1$YN#1$1(2$cH$a1$1$1$1$\
_C$1$1$mD$1$kD$1$hA(2(2(3#2$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1$c8$cH$a1$1$1$1$_C$1$1$mD$1$\
kD$1$hA(2(2(3#2$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1$lR$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#2\
$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1(2(3$ji1$cH$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#2$M$1$1$\
1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1$yg1$YN#1$1(2$1$u2$1$sC(2(3$lR$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(\
2(3#2$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1$zg1$YN#1$1(2$1$e8(3(4(2/aWYW~WYuhiWkXnZmcWwbcm73$\
1/$q4/$1/$jG$sc1$YN#1$1(2$cH$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#2$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1\
(1(3(6(6(1$c8$cH$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#2$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1$l\
R$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#2$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1(2(3$ji1$cH$a1$1$\
1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#2$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1$yg1$YN#1$1(2$1$u2$1$sC(\
2(3$lR$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3#2$M$1$1$1$p8$1$hB(2#0$m1$1%1$q8%1(1(3(6(6(1$zg1$YN#1$1(\
2$1$e8(3(4(2/ZWYemjyXWYlmuWelWXU0$U/ZWYeWjyWYaazXYedajU0$U/aWYWtmXagZlWWqbqWnwy13$1/$q4/$tJ$C#1(1\
(1/$jG$sc1$YN#1$1(2$cH#2(1$c8$cH#2(1$lR#2(1(2(3$ji1$cH#2(1$yg1$YN#1$1(2$1$u2$1$sC(2(3$lR#2(1$zg1$\
YN#1$1(2$1$e8(3(4(2/bWYW~WYujeWXxufuW_XYYpkWwWeZXeU0$g2$3$q3$p3(3/aYXqkWXqnhanwYcuc_mYldezmYlZejw\
Ygm_WU0$5$0$7$4$6(4/ZWYeyjzZaeyjzXWmsWYqdu70$g2$3$q3$p3(3/YWYYdmWYcZWF0$g2$3$q3$p3(3/YWYokmwWYqku\
Wrfp70$g2$3$q3$p3(3/aWYqcWXrndWXyXWmejwYcqkXYrv30$g2$3$q3$p3(3/YWYmsevrXaeuurjhqywy10$5$0$7$4$6(4\
/eWYeezXagxckZZaq_XarjZdnXrnafjxacqsnYrjZtmWnfZeiwZmm70$5$0$7$4$6(4/YWYdeywWYqcF0$5$0$7$4$6(4/bWY\
eezXagpckWnZasmXrZpenwnfp70$5$0$7$4$6(4/aWYqkiXZgdczXYgdkWWrZpcF0$g2$3$q3$p3(3/XXXYlWmuZacWwYYo70\
$g2$3$q3$p3(3/aWYW~WYuZgyzWrZgyjWrZpsWYsb__mYsb_cF0$g2$3$q3$p3(3/ZWYdmWxYldckWXYlmWxYlp70$g2$3$q3\
$p3(3/ZWYWlentXqkyXXihyzXYihyjU0$5$0$7$4$6(4/ZWYYtmXubiekXnZmcWwWZsezmsx32$j1/$X9#0(1/$u6#1$~F#1#\
0(2(2/YWYWdmuYYuceU0$U/YWYWlWmuZacWwZWo70$l1/aWYeumwsnZWnXrbamjU0$l1/aWYac_XaYmc_WWepenXsv30$5$0$\
7$4$6(4/dWYeezyagWtWZunafjYbgZ~WXqZacjWnf~eYbrx34$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2\
$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/cWWcezyXcWlXZrlqcuZrnhemuqXaczYckqcowz14$j1/$X9#0(\
1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/bWYWtmXWhZlm\
YrjqcmYrjqczYYgxejmcgp74$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(\
2(2(2(3/$aB#3#2#1#0(4/ZWWaejXrpZemWZghezU4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z\
4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/aWYW~WXrZYlmYrfqkiWbgdczYbeqsmwz10$U/YWYokmmqXaeewqx34$j1\
/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/dWYee\
zyWbadnYcg~ezyfmmejyZaaejwWkqcownfpuXarrqkF2$q4/$oW1#0(1/$jG#1$wg1#1#0(2(2/eWYeejyagq_WXrfda_Zcgq\
c_aecmc_bXnpeyXnfheiwXYpcWwism72$q4/$oW1#0(1/$jG#1$wg1#1#0(2(2/bWYeejyagqsmXrndeiWqhuejXy12$q4/$o\
W1#0(1/$jG#1$wg1#1#0(2(2/cWYeejyaguejydeqkeyYiqkWYrhqcjWdgpejwZiq_XYrv32$j1/$i8#0(1/$u6#1#0(2/aWY\
qsWyacWlmuWetmmXrv30$U/dWYW~WYujieXwunaXkbempeyXnfhWzWqXmsoYdep70$U/ZWYWlmXXfZleuYm_vzWrZYsWqlkZe\
zuqXhuvdmbWzpxZgpkeuYm_vjYrfdaiXe~ycjmZy30$U/cWYWlmXaeZtnZbeZdnZudeeiwXeZWjZfu32$tm1/$zt1#0(1/$_a\
2#1#0(2/aWYW~mWuhiWkXXeZeiwbim72$kG/$yH#0(1/$eI#1#0(2/aWYeumwqnhuWYrfhW_WWehuWU2$kG/$yH#0(1/$eI#1\
#0(2/ZWWYdWXrdammwqdm72$kG/$yH#0(1/$eI#1#0(2/aWYeWjyaYWlWWqhiWXwy12$kG/$yH#0(1/$eI#1#0(2/YWYWtWmu\
ZWWjXWv32$kG/$yH#0(1/$eI#1#0(2/XWWYdmWWv30$U/aWYW~WYXfZtWYwbakWwWedajYcw32$kG/$yH#0(1/$eI#1#0(2/a\
WYqcuWrnlWXyXYZWjYbaiejwy12$kG/$yH#0(1/$eI#1#0(2/bWYqsmWrnpenXYgpc_WnXmkXZYcqcjU2$kG/$yH#0(1/$eI#\
1#0(2/aWYqcuWrndumwWdqc_WWYpkXXZgpkXXagpcF0$U/aWYaajyZeWlnXvbakWwWedazYZy32$ZC/$mK#0(1/$xF#1#0(2/\
ZWYeejyYcqsWyXWmsmXy12$ZC/$mK#0(1/$xF#1#0(2/YWYYdWXrbaejXy10$U/bWYW~WYujeWXwvbaWjWqZo_XYcet70$5$0\
$7$4$6(4/XWWkdWWXWw70$5$0$7$4$6(4/XWWgdmWW~32$j1/$i8#0(1/$u6#1#0(2/aWYW~WYubmWkXnZmcWwaim73$j1/$i\
8#0(1/$q4/$lY4$XW9#0#2$p7#2#1(2(3$nm6#2$yg1#0$1$u2$1$sC(2(3#1$zg1#0$1$e8(3(4(2/YWYuceyWYeWF2$j1/$\
i8#0(1/$u6#1#0(2/ZWYW~mWYiZlWWqfWaF0$U/aWYW~WmuhmWkYcmlmWwXeZWzmqfeyiW_10$U/YWYWteWrZaWzmqbeWzmqv\
30$U/aWYe~WYuheWkXXeZWzmqhmmF0$U/cWYe~WYuhemWwXfZ~nYupqmuwuboezXqbmkWwWYpkewfqu70$U/cWYe~WYuhemWw\
ulqW_abascknaglWjXqZmcmuqbokYb_10$U/ZWYqsmwXZsckWXaq_mwXv30$U/ZWYqsmwXbqckWXaq_mwZu30$U/XWYYdmWXh\
daF0$U/cWYqsmwZmdenwXaueewrhZlmWdgpcWYrfhmnwag~eewbgp70$U/ZWYaajXrnZeWXXflejU0$U/bWYqsmwZmZenwXaq\
knXrhtWnwy10$U/bWYqsmwZYqsmwqfWdmWaehezXrhm70$U/dWYqsmwZYocnwufaazYrjeezXrf~W_WWehumwag~umwagpcYU\
0$U/hWYqsmXrhhWnwujyeewbgZdXZrpW~YcdgdynwqrmckcgYocowu~yWowuhmeiwZeheiwXeZmnwdgp_pmqrqsnZrXrczby1\
0$U/ZWYcWjXrnZeWXXflejU0$U/ZWYqsmwXYsckWXaq_mwYu30$U/YWWYtmmuZWWzXYedaewy10$U/ZWYmsmWqpZeewXcq70$\
U/ZWYWtmXuZacmuqfeWF0$U/ZWYeejyYYssmXrrdeiWqZo_WX_10$5$0$7$4$6(4/fWYeWjyaguWzZrnxuXwfgda_ZeelfjYu\
lmWkYiglWpwnfhepwqZmfzuqXmfjwYsqkiwhwyWpwqv30$5$0$7$4$6(4/hWYokWXshlW_YZgxWkafkuc_XXflfzXXfpejyge\
aajcrfaajZrjZlYdleZlXYnfleiwYedWjWegpkpdmeZfzaqv30$5$0$7$4$6(4/ZWYokmwWYosmwuXaeewYgdeewZgxceU0$5\
$0$7$4$6(4/YXXqkuWrrZWumYgdimwsz30$l1/WmdWkneWXlWyYny30$5$0$7$4$6(4/YWclmevXghteWrbcuyXrbu70$5$0$\
7$4$6(4/YWaokmyWZalWWqZokuXz10$5$0$7$4$6(4/YXXatmWXfhlWWqdeqmwz10$U/aWcheWzZaokmybcW~mXpba~WXqZac\
jWqdosnZ_10$5$0$7$4$6(4/aWYaejyYchumvYopuiXboheWwWelmnU0$5$0$7$4$6(4/YWYaluWvbcejnWYqkjwZau_iXqbi\
smXpbq70$5$0$7$4$6(4/ZWacuyXrphuyXYdq_yXvZeamwqbWkWeaclezU0$5$0$7$4$6(4/cWYi_XyXcalXZdgddnvcWhWWY\
dgtcnvceqkkafgZXyWmgi_mwpbqkkYndmsWwXeZWjadw30$5$0$7$4$6(4/YmbWWXWrZadeXpjelWWrdisXuYWmmmwrdisnXr\
x30$5$0$7$4$6(4/hWYeumwrntmWZdgtc_agmpvnXqnpfZyluWlXYqdmsWwXeZWjedsmfzwdmafzwqv30$5$0$7$4$6(4/YXZ\
ZekXXpdWWwZausuU0$5$0$7$4$6(4/YWYaduWwbcejnWgpcenZgt70$5$0$7$4$6(4/ZYXqkmyZYalWnWgpseYrdq70$5$0$7\
$4$6(4/ZWYokmyWakezWXfpsuXrbmkF0$5$0$7$4$6(4/bWYeWzyaYWtnXubaWjWnfxunYqx30$5$0$7$4$6(4/aWYW~WYYeZ\
lmuWepeXXqv30$5$0$7$4$6(4/bWYac_XaYmkkYcmheWwWYp_XYqjq70$5$0$7$4$6(4/XWYckjWnv30$5$0$7$4$6(4/bWYe\
WjyageuWwqpdeiWqhumWwz10$5$0$7$4$6(4/bWYeWzyaYqWzyXWmknXcemczU0$5$0$7$4$6(4/aWYeejyYcqsWYrnlenwXp\
heWwWeleuU1$YP/$X3$i4#0(1$c3$i4#0(1$tH#0(1(2(2/ZWYqsWyWYleWXrv30$5$0$7$4$6(4/XWcheewWZYuiXqx30$5$\
0$7$4$6(4/bWcleWyZcheeYpbmckYYgpejYudismZudasWYrnqkiwXmqcjWagpkuYrZwezZdeqkjxegp70$5$0$7$4$6(4/eW\
YeezXagxsuxubmmjZrb_sWYslqc_mdgleXxrdmezYcgxckYcidfjYcihfjyZamkentZqkiwWepenZstqcF0$5$0$7$4$6(4/Z\
WYqsWwnXaezuYYpcF0$5$0$7$4$6(4/aWYa~WYvheekXXeZWzYaw30$5$0$7$4$6(4/ZWXetmXvZWejXnfqsmuZgt70$5$0$7\
$4$6(4/bWYeezwYmpeXyccmejyYYdumwnfZumwnftuWZrv31$_9/$g2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$~E$f1$B$1$1$C\
#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^\
#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3\
$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hD$f1$B$1$1$C#0(1^\
#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#\
0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$L#0(1(2$iF$B$1$1$C#0(1^#0(3$\
L#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#\
0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$\
L#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$L#0(1(2(3/cWWYtmXrXkejybiqkXmrnZvWyZaaczWnfZWzabiqszZegxceU1$_9/$\
g2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B\
$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1\
$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B\
$1$1$C#0(1^#0(3$L#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1\
$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$gF$f1$B\
$1$1$C#0(1^#0(3$L#0(1(2$iF$B$1$1$C#0(1^#0(3$L#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$\
C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#\
0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$L#0(1(2(3/YWWYdWXrZee\
jmYgp71$_9/$g2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$\
L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1\
(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(\
2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1\
(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1\
(2(5$gF$f1$B$1$1$C#0(1^#0(3$L#0(1(2$iF$B$1$1$C#0(1^#0(3$L#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$\
a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B\
$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$L#0(1(2(3\
/YWYqcuWrnZeWXrXo70$5$0$7$4$6(4/aWWYtmXrbWijybaWtmWnfZWjZagqkF1$_9/$g2$h2$B$1$1$C#0(1^#0(3$L#0(1(\
2$~E$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$\
f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B\
$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hD$\
f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$\
1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$L#0(1(2$iF$B$\
1$1$C#0(1^#0(3$L#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$\
1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$\
1$1$C#0(1^#0(3$L#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$L#0(1(2(3/cWWYtmXrXkejybiqkXmrnZvWyZaaczWnfZWzadmq\
szYcgxceU1$_9/$g2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0\
(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$L#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$L#\
0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2\
(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#\
0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#\
0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$L#0(1(2$iF$B$1$1$C#0(1^#0(3$L#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$L#0(1\
(2$a3$f1$B$1$1$C#0(1^#0(3$L#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$L#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$L#0(1(2$_\
2$B$1$1$C#0(1^#0(3$L#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$L#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$L#0(1(\
2(3/YWYqcWmrnZeWXrXo70$U/YWWYdmuYaaWjUB$~2/$px2#0(1/$Yv2#1#0(2/$_9/$lh1#0(1/$~2/$~3#0(1/$bB#1#0(2\
/$tz1#4#2#1#0(4/$te5#5#8#7#3#2#1#6#0#4(9/#9/$X3$ra1#7#A#9#5#4#3#8#2#6#1#0(B$Ye3#7#A#9#5#4#3#8#2#6\
#1#0(B(2/ZWYWdmXrZiejXZgp70$5$0$7$4$6(4/dWYeejyaaqejydaqWjyagqcnZrfpeowudeWzWqXmkoYggp70$5$0$7$4$\
6(4/aWYeWjyWeqkiYYgpumwqfaejU0$5$0$7$4$6(4/aWYeWjyWeqkyWnfqsmuagleiYrfp70$5$0$7$4$6(4/YWYWdmWWbmc\
F0$5$0$7$4$6(4/YWYWdmWYWocF0$5$0$7$4$6(4/YWYedmmqZeeew_10$5$0$7$4$6(4/cWYqsmyWbalXXwlWX_abmpuWXrf\
dWowqXWfjweoq_nU0$5$0$7$4$6(4/ZWXetmXrbWijyXWm_WYrbq70$5$0$7$4$6(4/aWYW~WYvdmWkXXeZWzXcw30$5$0$7$\
4$6(4/bWYa~WYujeWkYbmlmWwXeZWjadw30$5$0$7$4$6(4/ZWXalWXvfWakXXeZWzYaw30$5$0$7$4$6(4/ZWYatmXuZWWjX\
aiZiF0$5$0$7$4$6(4/bWYqsWyZeqezyXWmsmXrhuezU0$5$0$7$4$6(4/ZWWYdeXwfeakXYZqcjWagdczXbeqkF0$5$0$7$4\
$6(4/hWYeuWxrnheXYshhqnwdgdduXwhyWkbhghfjbuxmvyWrxqkZylsufjykcdupwkcdejdpZW~Zdr~q_ZypaYlYaqluejwY\
hyfzwnfhandrhp_WgrZpseXmgZgzdrhdcjnXarsqwlgtcjWog~fzuqbseqwog~fzwqboWqwng~fzwnfhXrfrx30$5$0$7$4$6\
(4/fWYeejyagqsWZrpZiXzfkWlobrpqkYyduikmwdg~WkdXnxXpwkgxX_dpZefzdpZq_pvXmZfyZqjqejwaqqkiwZqqcjXfgd\
czWhglfjbrfZmpwkghfzuqfWgzbrrqczXkgZgjbrZpcpdrZbfzU0$5$0$7$4$6(4/bWYa~mWvhuWXwvbaWjWqjyWXwz10$5$0\
$7$4$6(4/YWXedWXXamkF0$5$0$7$4$6(4/XXXucmmsZp70$5$0$7$4$6(4/aWYeeexZgpkkWXcaqjYrjheF0$5$0$7$4$6(4\
/cWYW~WYvbaqXxagxunwqpheyWqXmcXZdmqmzwqx30$5$0$7$4$6(4/cWYcmjXrZiejwvdqW_YdmheWwWeqczWagdczXXfu_n\
wamqczU0$5$0$7$4$6(4/cWYW~WYvbaqXxdgxWnwqpheyWqXmcXZdYwkXashpkF0$5$0$7$4$6(4/aWYcmjXrZiejwwXauWXa\
cukjw_10$5$0$7$4$6(4/aWYcmjXrZiejwwXaWXXXjpuWxrfx70$5$0$7$4$6(4/ZWXalWXZiZlWWqfieF0$5$0$7$4$6(4/a\
WWctmXqboejwWXoc_WWYpsmXaehinwqx30$5$0$7$4$6(4/ZWYeijXYhpk_mYlZezWYlhuWwz10$5$0$7$4$6(4/YWYmsuxYh\
ZeWwy10$5$0$7$4$6(4/aWYeWjnZgpkkWXaiWjYYhpkF0$5$0$7$4$6(4/dWYeWzyaa_kXZqpdWWweiusWwecmWjwdetmuxsx\
33$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/ZWWcejXrnZeWmy10$5$0$7$4$6(4/YWWamjntjZeWwYlp70$5$0$\
7$4$6(4/YWYWmjntfdWWwYlp73$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/ZWYqsWxWndmmwXWsc_WnXmcXmy13\
$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/dWYeezXshpeXXrhxcmWYglmzwWiqsmwsnZeWXZgpmzwbiiezwsZeuX\
xZgpmzwy13$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/eWYeezXrntWnwXndmnwdgZunwZgpejwcmyezashlWnZr\
hxsXadgdnzwcaq_nwsv30$5$0$7$4$6(4/ZWYctmWZgZtWYrbatmWqXmcnmz10$5$0$7$4$6(4/cWYeejyagqsmXrphunyYYd\
WjWqjyejaz10$5$0$7$4$6(4/eWYusWyacukXZqfpeXZqf~WjaYlxk_WnXmkXXsduWzZqftmnZqfZXzaYlxkF0$5$0$7$4$6(\
4/eWYmsWyacukXwaiqWjwdeZnuxspdeiWqhemzXnjmczYdimcjaqpeyjxz10$5$0$7$4$6(4/cWYa~WXqfaeXZrfpk_WWepeX\
ZdgpkF0$5$0$7$4$6(4/eWYW~WYujyejaurmeYwulifkYndmsmuqZmcWwdganowqx30$5$0$7$4$6(4/aWYqcWXZetkkWXaqk\
mXrZmejwz10$5$0$7$4$6(4/bWXetmXvdqmXxubaejWZgdczXcglunYqht70$5$0$7$4$6(4/dWYemjyagumjycku_WYsjZfk\
XnZmcWwccukoU0$g2$3$q3$p3(3/aWYckWxudaanwYiZlWWnfhWnmbgxkexy10$5$0$7$4$6(4/ZWqkkYvXgZ~WXrZYleYvXo\
m_XXXtWWqijk~jXrfdayYWmorvztZWezwqZoezmgddvzU0$5$0$7$4$6(4/aWXatWmufeWkZbYZ~WXnfdeiwWe~enU0$5$0$7\
$4$6(4/YWXadeXvbcejWqXkmWwYet70$5$0$7$4$6(4/YWacezWqpZemnYgt70$5$0$7$4$6(4/XWXa~eWrXkimwz10$5$0$7\
$4$6(4/YWgcejwWYmkWwXedWzWqv30$5$0$7$4$6(4/XmZecmybXqciXwdmcuoXgt70$5$0$7$4$6(4/bWYa~moag~azwache\
_WWglmWxceqinwdftczwZausnYpbmkzU0$5$0$7$4$6(4/cWYWtmXagZtnZrfqejyYYmcmuqdyWowy10$5$0$7$4$6(4/dWYW\
~mWuhuezXunaXkZfopeyXnfhWzWqXmcoartq70$5$0$7$4$6(4/bWYeezyagWtXYubaWnwnfZWnwnflWXZrx30$5$0$7$4$6(\
4/YWa_kWzWWgeWntjt70$5$0$7$4$6(4/bWYWlmXufqW_ZamleiXqZmcWwekm70$5$0$7$4$6(4/aWWdmrWrfcmeXrhtcjnYg\
tsuXrfZtuXrXdmbXrfgmuXrhtcjnZgtseYrfxsuXrbkejrYgtcXwspdeiWqboejXsboezmgdqszwbit70$5$0$7$4$6(4/ZWX\
adeXwXoekXmZWhWWrhpcyWmYquiXrhpsuYrXdmbYrfomuYrhtcjnbgtsuXrfxsuYrbsejragt_Wwsx30$5$0$7$4$6(4/fWYe\
ejnZgpejYbgxkjydgeezXrboezmgnqszwfitckZZgpejnbg~mzwccqcnwYhqkerfgxkjbshdtmWnfZWzXfw30$U/ZWYmkewYm\
ZeyXYYokWwy10$U/bWYaajyZeaajyZYoknmqfhqnwubaWjWqdqWjndgp70$U/aWYosuWrnlWXwXfdW_WWeteewaYocjnZgp70\
$5$0$7$4$6(4/dWacejXrdmc_YYbqsnwaeZtuXrfyWzwbgmcjnegmkjyYYmcWwZkmsuacetcF0$5$0$7$4$6(4/cYXqkmwYam\
cjnZamkjyYguWjyXaYmmwrZpseXrjyWzwaemcjnbemkjU0$5$0$7$4$6(4/cWYeejyaasezXrnlmeyYbyezwXeqkiwWiqcjnd\
glejaeepseZeetcF0$5$0$7$4$6(4/ZWYaduXwZeiWWrhpkenagpsmwXboejwZgt70$5$0$7$4$6(4/ZWYWluXrZalWWqfieF\
2$j1/$i8#0(1/$u6#1#0(2/YWWYdWXrbaejmy10$U/cWYW~mWuhuezZcgZtmWqXmsnZrhmcoZrfmcF0$U/YYXeizyYYeijymb\
azZuYWzxzWrXhewdmbWwtxWgdcjuYk_XiXm_z_mwqZYsWqlkpsuXz10$5$0$7$4$6(4/bWYeumwqphenyXWmsWZagqczU0$5$\
0$7$4$6(4/aWYa~WmuXgekZbmlmWwXeZWzZbw30$5$0$7$4$6(4/YWYYtmmuZWeiwYcq70$5$0$7$4$6(4/ZWYqcWXXftckWX\
aqkmXrZmcF0$5$0$7$4$6(4/YWXedeXvbcejWqXgqmwZex70$U/aWYeumwrZeumwrfddmmqZeqmXagtkzU0$5$0$7$4$6(4/b\
WYqcWXrppenwaakezwvZWWzYcghumwqbsejXqfqkF0$5$0$7$4$6(4/cWYqsWntdqk_WbgdmmwvfeyzYrfeyzZrpheWwWelun\
wba_cowz10$5$0$7$4$6(4/bWa_kmwWa_smwvfqezWYllezyXWmsWntdqkXZrfhWnwz10$l1/bWYeejyYcqcnYrndWWwYguej\
U0$l1/bWYqsmXrntmWyXWeejwYiqcnYrv30$l1/aWYqcWXrnpmmwacqckXagtWnwubaeiwWelWnwceqcF0$l1/ZWYqsmWrnZe\
yXYgdmmwy10$l1/ZWYqcuWrnlmmwWbqc_WWYpsmXrfiejU0$l1/ZWYqcWmrnlmmwZWsc_WWYpsmXrfiejU0$5$0$7$4$6(4/X\
WchmeWrdhWuvYipyjU0$U/XaXeaWwXft70$U/ZYXmkewXgheewvXaajXYZmsmwqdaazU0$U/ZWYosuWqbosWnqhddWrYgpsWX\
rfhumwqnkejwZcqcjuXwnkmmqbiWjpqdheF0$U/YWYmkfwYXmkewXYokzmqbYWjnqZeazwz10$U/ZWYocmmqhdmWwcflsmWYe\
xazvYgddmmqZaazWXftsmXqjo_iYz10$U/YWYWlmmvZacWwXfleuU0$U/aWYW~WYufeekXXYpcWwXfxWnU0$U/ZWYWtmXvZWW\
zragpkewYuoezU0$U/XWXeleuYm_vjWrXlutzYWhWwdtZqczmmbWzpxqXojmw_10$U/aYXqkmwYohimwagle_WWedajnYcqkj\
nYgqkjwaemkF0$U/gWYqsmyafqknwcglekaaohqobrhhqYcrhpknYqplmWwXedquxWgpkewge_ejarpqcjYbgp_YcjetcjZce\
xWjZqx30$U/hWecejXrdqcjYbgpsnZeetczafedXzaqppqmwhgdWfXrdqcnwqhuejwdmaXzwqpdavxXgdavxWgpkewZuq_oU0\
$U/oWYW~WYbgZ~XoegdfjbrnpvWaqnxvZernpyowigtfjohgpfjfrnpwZaqnhwqwoizYzwupvoawunyWjZqhmcXwZehWzWqXm\
scba~qcqwsgpcpcrfpYsiqhpcF0$l1/bYZZezWrbq_WYqpZeewYZqsmwZgdcnYqx30$U/aWYeWjzZYoWjyXWmkewYcaazYqz3\
0$U/aWYeWjzZeWlXmubaWjWqZo_WYWfx70$U/bWYcWjyZeaWjybYo_WwcoheWwWedazYdw30$U/cWYcWjyZeaWjycgaazXdep\
skXnZacjWqZo_nYeex70$U/WaZoiF0$U/YWYWtWouZacmuqfgWF0$5$0$7$4$6(4/bWYWtmXaaoknwqpdWWwYeqmewcgpkF0$\
5$0$7$4$6(4/ZWYeWjyZaYlmuWYp_Wnqbm70$5$0$7$4$6(4/bWYeejyagaWzyXWmkXZZeqczU0$5$0$7$4$6(4/aWYWtmXae\
dlWWqbmeXwz10$5$0$7$4$6(4/YWXedeXvdceznXWqkjwWbiizXXftsF0$5$0$7$4$6(4/WiXorF0$5$0$7$4$6(4/ZWXedeX\
ZchezyZZq_eWXgtcjmYckWnvYgdazwrz30$5$0$7$4$6(4/XXXadhWrvocunaZqkjV0$5$0$7$4$6(4/YWXadWXpbqcuWYche\
zU0$5$0$7$4$6(4/ZWYeuiXrnZeWXZchejU0$5$0$7$4$6(4/fWYq_eXZchezXpbmkzwWeq_uwYYokzYZchezwulammwuZsui\
XvXkWnwwtmWowuxmX_YZfqcznZaqkjwZZWfzarpq_owrZp_uWfgdfzbrhdcznWmqkowfglfzwnflamarpq_owrZp_eYegdfza\
rhpcpneoismwXftkjdZhZfewrtaviXrht70$5$0$7$4$6(4/cWYeejyZXmezYrjqsnwrdYWnwcgxezwqfaeznbiismwcchWzw\
rfeeznrhaazwZiismwrv30$5$0$7$4$6(4/WZXkqF0$5$0$7$4$6(4/XXXadfWrfoceoXgx70$5$0$7$4$6(4/WZfschU0$5$\
0$7$4$6(4/ZWYidmXYmdWmuqbmmF0$5$0$7$4$6(4/iWYmsmXqfmsuxujyW_agmdvWyjiW~pauZbX_dem~mXwbepWzmYllezu\
qZgyjXrZpkentZqkiwWetvZwncnsawYlp70$5$0$7$4$6(4/gWYW~WXXeZlXZdeZlYZgeZtXcuxinuxuhyfzua_qkiwXb__md\
rhpkentbyfzwqZyfjwW_qczddkmkzdgsmkZwYltcF0$5$0$7$4$6(4/jWYaWzwWaiWjYqb_kjycYeejyeoeXzbqb_ckbjmpvZ\
ykYXtXbrbggjydqqsefrnZnowYbrc_mYlZfzZqjaczmYltezuqZgyjYrZpkentdqkiwXf_smwqZoyzWrfdavxWgpspdy12$j1\
/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/bWYeejwZmteWXZgxc_WnXmkXZqbgejU0$X3$~V$h1$c5$q5$\
r5$h1$a3$h1$fG(2$Y6$h1$nP$eP(3$mP$h1$a3$h1$fG(2$q5$r5(4(8$c3$~V$h1$c5$q5$r5$h1$a3$h1$fG(2$Y6$h1$n\
P$eP(3$mP$h1$a3$h1$fG(2$q5$r5(4(8$ym1$h1$c5$q5$r5$h1$c5$Y6$h1$nP$eP(3$mP$h1$a3$h1$fG(2$q5$r5(4(8(\
2(2/ZWWYtmWZgZtWYrXoejyYYdWjWqfiWF0$X3$~V$h1$c5$q5$r5$h1$a3$h1$fG(2$Y6$h1$nP$eP(3$mP$h1$a3$h1$fG(\
2$q5$r5(4(8$c3$~V$h1$c5$q5$r5$h1$a3$h1$fG(2$Y6$h1$nP$eP(3$mP$h1$a3$h1$fG(2$q5$r5(4(8$ym1$h1$c5$q5\
$r5$h1$c5$Y6$h1$nP$eP(3$mP$h1$a3$h1$fG(2$q5$r5(4(8(2(2/YWWYdWXrZeejmYgp70$5$0$7$4$6(4/bWYeezXagxc\
kYbgpWuwudmezXXZtckXXYpcWwZeacF0$5$0$7$4$6(4/bWYeezXagxckXZghWuwuhuezYXZtckXXeZeiwZim70$5$0$7$4$6\
(4/YWacejyYaclentZqcWwYa_suU0$5$0$7$4$6(4/aWYeejyacqkeyXgqcmXrfhenwZu30$5$0$7$4$6(4/YWYadmWY_70$l\
1/bWclemupdmseXrdluWYqfduyXqfhqmwpdeanwWclWzXaipcjxWv30$l1/XWWokeWXjpsjmy10$5$0$7$4$6(4/aWXetmmsd\
qkewaodWmwYcaqjYrZokjXbgt70$5$0$7$4$6(4/ZWXetmuXfle_WWghumuXftsWYrx30$5$0$7$4$6(4/aWYwkWXnZokzwWY\
wkuwvbiemmshdazwaodWWwYcqkXXXjpkF0$5$0$7$4$6(4/aXXatmXrZY~mYnZokzXagdtmWrbWejwZYwcXZnZokzwZYwkuwz\
10$5$0$7$4$6(4/XXXaqjwWndimyXXhWwdtZqkeuYm_vjWrfdaiXe~ycjmWz30$l1/eWYmsWzaYYtnmuXYnknbgZXjbhiZtuY\
rnmcZyYnq_YwimdaiXqlysnwXXhWwdthqcjuYo_XiXe~ycnwqZYsWqlklejwXXhWwdtbqkiwXXhWwdtZqkiwXXhWwdtXqczmm\
bWzpxqtWiF0$l1/eWYeWzyaYYtnmunaakncgZXjbhiZtuYrrm_YyYlqkYwjmdaiXqlysnwXXhWwdthqkiwmbyyZuYm_vjYrfd\
aiXe~y_mwqZYsWqlkhejwXXhWwdtZqkiwXXhWwdtXqczmmbWzpxqtWiF0$U/cWYaajyZeWtnmuhiW_ZeomckYZYpsmuqZmcmu\
qruWF2$ZC/$mK#0(1/$xF$iR#1$dc1#1$zm1#1#0(2(2(2$sb1#1#0(2(2/ZWYWlmXuZacWwZem72$ZC/$mK#0(1/$xF$iR#1\
$dc1#1$zm1#1#0(2(2(2$sb1#1#0(2(2/aWYeejyYcqcXyXWmsmYy12$ZC/$mK#0(1/$xF$iR#1$dc1#1$zm1#1#0(2(2(2$s\
b1#1#0(2(2/eWYemzXrnhuWxagheXxcgZdoZrdumzZrnhXYyZYheiwXeZmowqrifjYy10$5$0$7$4$6(4/YWcheWyWYisWwWb\
q70$5$0$7$4$6(4/aWcheWXpbmskXache_WWehuiXbchWnvYet70$5$0$7$4$6(4/ZWYWtWnZgdlWWqbeanwz10$5$0$7$4$6\
(4/YWXWdeXwZaseWrfhmuXrx32$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/aWYemjyacheWyXWmknv\
YcmmjU0$5$0$7$4$6(4/cWYeezyagiezydaqWzyYYmcWweeqezZbgpkF0$5$0$7$4$6(4/ZWXetmWXb_kjyaaiWzyXb_smwXe\
ZWzYYdqkF0$5$0$7$4$6(4/aWcheWXrdeejwvXaemwYem_mwz10$5$0$7$4$6(4/dWYisWyXcmezYagpk_ZempWYyZYhWzWgg\
dcjWbgdczWbgdcjWggdcjbpbuunwekqczU0$U/XWXelWmvZYsWqlkdezmmbWzpxWgpkeuYm_vjwWXw70$U/ZWYilmXXsduWYw\
ZYsWqlkhezmmbWzpxXgpkeuYm_vjWrfdaiXe~ycjmWz30$U/aWYidWXZsdmeYrhm_WXqndaiXe~ysmwXXhWzZtZqczmmbWzpx\
WgpkeuYm_vjZrfdaiXe~ycjmWz30$l1/YWXelWXXfdckmZodaiXm_zsmwXXhWqltZqczmmbWwtxWgpkeuYm_vjwWXw70$l1/Z\
WWYteXrZm_WyXWacjYZcmcF2$ZC/$Xl1#0(1/$xF$iR#1$dc1#1$bw1#1$ou1#1#0(2(2(2(2$sb1#1$df1#1#0(2(2(2/dWY\
eumwagpc_Xcg~WjXZeqknwqndeiWqfyejaqbm72$ZC/$Xl1#0(1/$xF$iR#1$dc1#1$bw1#1$ou1#1#0(2(2(2(2$sb1#1$df\
1#1#0(2(2(2/aWYeezwZelWmWrbqcjU0$l1/ZWYemjyWcaWjXy10$l1/ZWYusmyWYokWXZet70$U/XWWcdmmqZWiF0$U/aWYm\
sWyaaaWjzXWmkewbeu70$U/aWYeWjzZWYlXYZeddnXvdeemwqXaejwZYqczmqfymF0$U/aWYetmXaedlWWqZosmYaex70$U/a\
WYW~mWuhmeewubaWjWqjmeewy10$5$0$7$4$6(4/bWYokmwYgdeiWXfhezwqXiWzWrfqkmuaWqcnXrftcjxWv30$5$0$7$4$6\
(4/YWYmkeyWZalWWqdaiF6$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$s3#4(1\
/$X3$kM#5#4#3#2#1#0(6$mH#5#4#3#2#1#0(6(2/bWWYtmWufqejZWhZtmuXYpcWwbiqcXU6$~2/$~3#0(1/$uD#1$lA#1$u\
9#1$a3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$s3#4(1/$X3$kM#5#4#3#2#1#0(6$mH#5#4#3#2#1#0(6(2/aWYWt\
WmuZmejWagpcXXrhWijU6$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$s3#4(1/\
$X3$kM#5#4#3#2#1#0(6$mH#5#4#3#2#1#0(6(2/ZWYWtmXrbaijyXYZWzXaghWF6$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1\
$s2#1#0(2(2(2(2(2/$_9/$ZP#3#2#1#0(4/$s3#4(1/$X3$kM#5#4#3#2#1#0(6$mH#5#4#3#2#1#0(6(2/ZWYWtmmuZmejW\
agpcXXrfaijU0$5$0$7$4$6(4/fWYa~WYvjye_agodXZwgmZnXwjmtWXwZehWzWqXmsYacepkpU0$5$0$7$4$6(4/dWYeWjwZ\
otmnXqnZnWZqnheWwWepWYxcoukF0$5$0$7$4$6(4/mWYqsWyXeqkXydaWfYxYhhfzbrhZlpZeeZtZnt~WlqZmiZ~qmYlpgzm\
YltgjwoedtnuXb_knwqZgyjYrZpkentdqkiwYedWjWqfbquxrgdquxsgp_XarlefzZjyusuwlgZgzwqb_sjwz10$5$0$7$4$6\
(4/hWYeejyagaWjydmWtobrhqcpYrnxfYyhmWtoZegpsodegpckZbepWzXnfhWzWqXmkqbk_qkowqv30$5$0$7$4$6(4/cWYq\
sWyaYeejyXiqcWZrf~eXZrf~WXZrfp70$5$0$7$4$6(4/jWYeumwrfpeWwbgpsnZenqkYbshtcjwhuqcjWcedmmXrhpeWwbgp\
_XqegdnYxrhp_YcrfpcF0$5$0$7$4$6(4/gWaskmwYgZumwXfusuxbimkzmaihyjZrfhynwshxseWrbq_mnagpkjnWglejZei\
dXzwqjYejYrhqcjWZgpezYrfZumwagtejntfpcmXrjqmuxsbcfjwrXimeYrhqkjpagtejwrbYezXrnymzwsfhamwYgdejnWgl\
ejXrfxamwaghejwWcqcnwcgpcmXrfqcuwYlpcjxWx30$5$0$7$4$6(4/bWacezwYbq_mwsbYezWYfqczwYbq_mwsXmanwrjp7\
0$5$0$7$4$6(4/cWYa~WXqfqmnwqpdWWwaamkXZdgpkF0$5$0$7$4$6(4/gWYemzwZeqmnwqfZmmwqhWeuZqhZfowrhpcjWbY\
_WjafgtkzZqhZemZshlWjYqhuejwqjZiF0$5$0$7$4$6(4/XWXedmmXZmsF0$5$0$7$4$6(4/ZWXeleXqZwkeXqdqs_WWgZan\
mZet_WxYgx70$5$0$7$4$6(4/XWXedmmqXciWwz10$5$0$7$4$6(4/aWYcWjyZaWlXXubaeiwWexeuYqv30$5$0$7$4$6(4/Z\
WYYtWmufeWkXXYpcWwbYoWjU0$5$0$7$4$6(4/YWWYtmWuZacmuqdaceU0$5$0$7$4$6(4/eWYW~WYujyWXwujaX_bemhnXyb\
YpWzXqbmkWwWetnXcqv30$5$0$7$4$6(4/cWYeWjyaguejyZemsnZrphemuqXm_WZz10$5$0$7$4$6(4/bWXetmXrZocnycaW\
~mYrZY~WXrZyezuqXqezuqfqWjadgt70$5$0$7$4$6(4/cWYasmwuba_mwYYpeuYqjqkzwvZWWjXZYteeZqlqkzwz10$5$0$7\
$4$6(4/bWXetmmZepezwbodWmwYYxejXndaaXwbgtkzU0$5$0$7$4$6(4/cWYasmmZepezwrbquWYrftczyWceeeYqhpmzYrh\
lmnwXit70$5$0$7$4$6(4/YWecejxah_kjWXetyjwWecejxXedqzoWftyjwsXs70$5$0$7$4$6(4/YYZckjWXidmzWsftaWxq\
dceexrfZaF0$5$0$7$4$6(4/cWYeumwqphenyagqcnZrpheWwWelunYegpkF2$~2/$~3#0(1/$X3#1$c3#1#0(2(2/aWYeejw\
WYiejwuXeumwYeqcF0$5$0$7$4$6(4/cWYeejyagWtXXunmenwvdasmuqZacjWqpyeF0$5$0$7$4$6(4/aWYa~mXrdmezyZem\
ejyYYmcWwZguezU0$5$0$7$4$6(4/YWYaduWvZWejXYghumwz10$5$0$7$4$6(4/ZWYgtmWZgZtWYrbatmWqXmcnm_10$5$0$\
7$4$6(4/YWXetmmvZWejXZgheF0$5$0$7$4$6(4/aWYa~WYvXoekmZolmmwZYqcjWYgpcXZrhyezU2$j1/$i8#0(1/$u6#1#0\
(2/ZWYqcuWrnZeyXXaqszXy12$j1/$i8#0(1/$u6#1#0(2/YWcZemwXu32$j1/$i8#0(1/$u6#1#0(2/eWYqsmXagpkmwujiW\
nYrfhejxdmqc_WnXm_XXZgxcoarv32$j1/$i8#0(1/$u6#1#0(2/gWYeejxZeqc_YccqszZegZtoauvueowudeunwqZqfzuqX\
ifzuqfqunarfxejxjuqcF2$j1/$i8#0(1/$u6#1#0(2/ZWYeejxWnZeWXZgp72$j1/$i8#0(1/$u6#1#0(2/aWYeejxWcaejx\
Zaukmwqv30$5$0$7$4$6(4/bWYW~WYbgZlXZrdatmuXeZWzYZw30$5$0$7$4$6(4/aWYetmXagZlWWqbmenwz10$5$0$7$4$6\
(4/bWYeuWwrfpWuXrhpcmWYcmkjwy10$5$0$7$4$6(4/dXXmkmwXnZumwagtuWZrfdiWwdelmmwagtczYZimWzwqlimmwagtc\
jU0$5$0$7$4$6(4/XXXmkexWu30$5$0$7$4$6(4/XWqkcpmgdxuzvYWqkjU0$5$0$7$4$6(4/bWYeejyaYWtnXubaWjWbgdcj\
ZdgqcF0$5$0$7$4$6(4/cWYqsmwWcmyjYrhhezyXemyzYrhlezWYltejydaiejYrpheWwWeZvWntlqkF0$5$0$7$4$6(4/dWX\
etmXagtsmYalpezwvlWfnwupqW_XYgdenwagpcmYrfq_nwqhafjYrhWXvxdgtcnwz10$5$0$7$4$6(4/aWXetmXrfmyzXrpdW\
mwYcmezwYgmyjYrht70$5$0$7$4$6(4/ZWYmyjzWdalWWrbmezXalpezU0$5$0$7$4$6(4/aWa_kmwXndquxWcqcnwrdaWvxa\
gtsmwZa_cnwy10$5$0$7$4$6(4/YWXetmWalhleotZqcWwYa__WwYw30$5$0$7$4$6(4/dWYeezyWfetXnthqkeyWnatoarfW\
lYntrq_YbrptWnwZaqkiwaYqcjYWgp_oZegdfzU0$5$0$7$4$6(4/ZWa_kmzXWke_WWghmuxaglWnwz10$5$0$7$4$6(4/XXX\
ucmmsXwcjmy10$5$0$7$4$6(4/YXXukWxYXqkmmWexkixqXo70$5$0$7$4$6(4/XWYgzyatpZsWqlWqciY~nm_WuaWaXzXtfd\
aiXe~aejwYx30$5$0$7$4$6(4/YWXidWXXmdWmuqXkmF0$5$0$7$4$6(4/XYdZWmwWu30$5$0$7$4$6(4/ZYXqkmyZaWlWWnf\
hqmwaw30$5$0$7$4$6(4/ZWYqsWXqZqckWXaq_WXrdeejwy10$5$0$7$4$6(4/ZWYeijyWcqkmXrbeWzXrv32$~2/$hd5#0(1\
/$X3#1$c3#1$g8#1#0(2(2(2/bWYeejxZeqcWxndamjYrZmmWxrfpcF0$g2$3$q3$p3(3/gWYW~WYujquWxunafzmfgZlobrZ\
kfjyjyW~ZcjiZ~Ycjgpnpwsn~eiZqhacjYqdacjXnfdeiwWehXYxmu30$g2$3$q3$p3(3/ZWYqcuWrndumwWdqc_WnXmsWYrb\
iejxWv30$g2$3$q3$p3(3/YWYqcmWrjZaF2$~2/$~3#0(1/$X3$c2#1#0(2$_7#1#0(2(2/aWYmsmWqnpmWyXWmsmYqfiWjU0\
$5$0$7$4$6(4/ZWYmsWyWYeWzXy10$5$0$7$4$6(4/ZWXatmuZodWWwZYpmWwz10$5$0$7$4$6(4/aWYokmyZealWWqfeWzYZ\
edqzU0$5$0$7$4$6(4/YWYmkexWedazWYXqcjU0$5$0$7$4$6(4/aWYqsmWrnpuWXrndeiWqheumwz10$5$0$7$4$6(4/YWYm\
kexWYxkewXaYejwy12$~2/$~3#0(1/$X3$c2#1#0(2$_7#1#0(2(2/aWYW~WYuZWWjXaeleXwy12$~2/$~3#0(1/$X3$c2#1#\
0(2$_7#1#0(2(2/ZWYukWXqfZmWwy10$5$0$7$4$6(4/YWYaajzYagezyXWmsWnZgdazU0$5$0$7$4$6(4/YWXedeXwbcejnW\
gpkewWbguWwrZosF0$5$0$7$4$6(4/aWYaajzXdadXnZgdazYrphqmwYZqcjoWgpsuYZetkewYfqkewYfqkewajqkjwz10$5$\
0$7$4$6(4/aWYmsWzZeWlXmubaWjWqdmWjm_10$5$0$7$4$6(4/ZWYmsWzWbalWWqbmmF0$5$0$7$4$6(4/ZWYmsWzWZalWWq\
dmmF0$5$0$7$4$6(4/aWccejzXYlWXxvZWWzYZdqsjY_10$5$0$7$4$6(4/aWccejzZeukmyXWmcnYZdqcjV0$5$0$7$4$6(4\
/bWYmsWyacsejxXqtueZrjlmkXXeZWjncc_ejxrhq70$5$0$7$4$6(4/cWYmsWyacsejxYqtueZrjhmkaYlxuuZrjd~WXqZms\
eWrfdnnU0$5$0$7$4$6(4/cWYmsWyYeiinwqrhenncgpskZZlqcjaYld~muYedWjnWgpsna_10$5$0$7$4$6(4/bWccejzZcg\
ejzbeW~nXced~WXqZmcWweisezU0$5$0$7$4$6(4/cWYW~WnacsejxrhlmnwvdmenncgxkjyYbqkWwYXqcjnZgZfnwz10$5$0\
$7$4$6(4/kWYusmXrfqczWbagqnwdghaowfgxkjZgaYfjwrjtszbqfwezYrlmnuxjelXjwrtmcjwcgenearfpipwqhtsuYrjm\
fzwqfsejarpqcjnajqknwqtqcjWYcqcnwqfxceU2$~2/$~3#0(1/$X3$c2#1#0(2$_7#1#0(2(2/fWYeWjyaaWlXZunaXkbhu\
uc_ZgmhnZycgacjYqdmsWwXeZWzZku30$5$0$7$4$6(4/bWchemwYmpeXyceatmuXeZWjZZchWnwz10$5$0$7$4$6(4/aXXis\
myYcm_iXXeiWzwpbalWWqZkWXwpbmsmvYYsWXwpbmkzU0$5$0$7$4$6(4/XYXadmnalduiXrfdavxWWqkjwXZismU0$5$0$7$\
4$6(4/aWXatmWqdmeWwrpZymyYbaezwXYqcjnXWqkjwacm_iXbiiWzwpbq70$5$0$7$4$6(4/ZWacmWWYlpczwqbcmWwWetcF\
0$5$0$7$4$6(4/ZWYusmwXaucmwqZWmWxrv30$5$0$7$4$6(4/ZWWYtmWZedlWWqdmeF0$5$0$7$4$6(4/gWYcmjntfhmuxqZ\
YezXYldanwsZsejxqjlmuxqZcmjZslWfzarjhyjYqhmsWntfxuXarpqcjntfxcuU0$5$0$7$4$6(4/XXZwcmwWv30$5$0$7$4\
$6(4/ZWchemvYeZuiXsZisWxYlhWuwy10$5$0$7$4$6(4/cWYu_iXYehyWWqfmkmYqhtkmYqdhWjnbgdeXwrfpkmYqdhemvYe\
hinwXgmkjwYZqWzwZemkjwYbeyzwWchWjnbgZejwqjZiF0$5$0$7$4$6(4/aWYcmjmrZeejwvZmW_WWYpknXagt70$5$0$7$4\
$6(4/fWYeezXqpZqmyckWkWgsfucoarjd~YYfgZ~WXXgpcmbrftWowdeteYuXevkjndgpcXxisqszU0$5$0$7$4$6(4/ZWYee\
ywsXYeWXrfxcjmy12$j1/$i8#0(1/$u6#1#0(2/bWYeezwZeqkjWZgdmmwagtcF0$l1/eWYW~WYujeWkabm~eXwgsqckYZehW\
zWqXmsoaqtmfjU0$l1/cWYW~WYudqWjZdgZtmWqXm_mYqlWfjU0$l1/aWYeWjyXeWlmuWelWXwbu30$l1/hWYqsWyXeqkXycY\
~W_abmpenbigxkjYbkukjyk_WdqbujakXwaYp_WwYYpkWwWetXawdmuvpwshp70$l1/aWYdejXrdqcmWrbq_mwnv30$l1/aWY\
qsmwZgdcmWZaqkzwnv30$l1/bWWYtmXrXkejybaW~nXubkejXnfdWjWqlWXzYcgp70$l1/cWYW~WYXZtc_Yckqc_Zdgda_Xfg\
hWowagdczWegpejwWoqcnwqpqezucmmezwy12$q4/$gM#0(1/$jG#1#0(2/WXZdiywXv32$q4/$gM#0(1/$jG#1#0(2/XWYck\
jWnv30$l1/YWYqsuWrfZemwYZqcjwWYqkewXfZemwqtZWeXwZYsWykldezmmbuzoxWgpkeuYm_vjwWXw70$5$h1$c5$q5$r5(\
4/ZWYemjyZWYlWWnfhuWU0$5$h1$c5$q5$r5(4/ZWWYtmWufWakXnZacjWqhmWF0$5$h1$c5$q5$r5(4/XWchWuvYmZemvYWo\
70$5$h1$c5$q5$r5(4/ZWYemjyYcucemsndWWwYWo70$5$h1$c5$q5$r5(4/XWchWeWpbq70$5$h1$c5$q5$r5(4/YWWYlWXu\
ZWeiwZWo70$U/hWYa~WYujyW_abmlXYybwW~pcjeZ~peupaoZwunyWjncgpkXwYfqczXnfhWzWnfZWzmqdvnZwiet70$U/aWY\
WlmXxXqummqpheyWqXmkewcgyF0$U/YYXqsuWrfdajWZXqsuWrft70$U/ZZbYezwYfdejuYm_nmwmbWzZwXgddmmqdgqmwXgt\
seXrfZsWqlcaazwYgt70$U/YWecezycXqciXm_eejwmbyyZwZbcezwYfZsWqlaqciXe~mkF0$l1/ZWYeezmqrZeewXaiezU0$\
l1/bWXatmXXeZlXZrZpekXXYpcWwXfxeyZrfq70$l1/aWXaezyZYeejyWhiezyYYacjWqZosXYrZteF0$l1/cWYeezyagaWjy\
ckmezyYYmcWwXfxWYYqhqkF0$l1/aWYeezuuXoumwvXkWnwvbaWjWqZo_WZbgt70$l1/aWYdWjXrXeezuZehdmmqZiezuYcqc\
zWZgdcXw_10$l1/aWYeezyWYocnXrZdWjYZgdsmXrft70$l1/cWYeejyYcqcnYsjmeXxshZlWWqbqmXxdgumjxrv30$l1/bWY\
emjyagamjyXcqkyWagpkWZrfZmmwqZeezuqbqezXaixuWYsjtcF0$U/ZWYWlmXwZacWwYflWnU0$U/bWYW~mWudWqewrhmcew\
XfxmknYghimwqXmsewbWgazwceZazmqlq70$5$0$7$4$6(4/cXXqkuWrfdqmwqZkezwXfqsuYrhxcnYbetcmXrZiejXZgpcjx\
qXo70$5$0$7$4$6(4/bWYcmjXrZiejwvbqejXagZluXsfqkuXsXsckXXYpcWwZeyezU0$5$0$7$4$6(4/ZWXadeXuZWWnwnfl\
WnwYw30$5$0$7$4$6(4/iWYmsWyaguWzyeoqWzyfgWdpYuzqW_cmmdgefsXrc_cXdvcqwunyWjZqhacjYqdmsWwXeZWjaqgdc\
jYqgdczXqgdcjghgtfF4$q4/$oW1#0(1/$jl1#1(1/$il1#2$sP#2$am1#2$Yl1#2#1(2(2(2$jN#2$mf1#2$tg1#2$om1#2#\
0(2(2(2(2(3/$tq1#3#2#1#0(4/bYXqkezXaimjybcmmjydiWlentdqsmuqZmcWweYgyzU4$q4/$oW1#0(1/$jl1#1(1/$il1\
#2$sP#2$am1#2$Yl1#2#1(2(2(2$jN#2$mf1#2$tg1#2$om1#2#0(2(2(2(2(3/$tq1#3#2#1#0(4/YWYadWmYYukF4$q4/$o\
W1#0(1/$jl1#1(1/$il1#2$sP#2$am1#2$Yl1#2#1(2(2(2$jN#2$mf1#2$tg1#2$om1#2#0(2(2(2(2(3/$tq1#3#2#1#0(4\
/dWYemjyXbcezzXguW_ZeeuckbdmhvnmqpteentfqczXqbmkWwWepfentx34$q4/$oW1#0(1/$jl1#1(1/$il1#2$sP#2$am1\
#2$Yl1#2#1(2(2(2$jN#2$mf1#2$tg1#2$om1#2#0(2(2(2(2(3/$tq1#3#2#1#0(4/YWYYdmuYYosmWqv34$q4/$oW1#0(1/\
$jl1#1(1/$il1#2$sP#2$am1#2$Yl1#2#1(2(2(2$jN#2$mf1#2$tg1#2$om1#2#0(2(2(2(2(3/$tq1#3#2#1#0(4/aWYYtm\
mufeWzYubakWwWetWXwcu34$WF/$vg1#0(1/$rp1#1(1/$op1#2$tk1#2$co1#2$cn1#2#1(2(2(2$qq1#2$qp1#2$Wp1#2$~\
q1#2#0(2(2(2(2(3/$uq1#3#2#1#0(4/aWYeejyaaiejzXYZWzYYw30$5$0$7$4$6(4/bWYqsWmrnpeXycaiejyYYmcWwcWo7\
2$pT/$od2#0(1/$_s1#1$nu1#1#0(2(2/aWYW~mWufqWkXnZacjWqfuWF2$pT/$od2#0(1/$_s1#1$nu1#1#0(2(2/ZWYWlmX\
uZacWwZem70$5$0$7$4$6(4/bWYW~WYuhuWkYdmleiXqZmcmuqjmWF0$5$0$7$4$6(4/dWWYtWmufWakZdglW_aegtW_bfg~W\
_YnfaczXqbaczWnfZWjcggdnowhqqczU0$5$0$7$4$6(4/aWYqsmXqZqkkWXaq_WXrfeejwz12$Zx1/$mf7#0(1/$ir5#1$qf\
7#1#0(2(2/aWYW~WYuheWkXXeZWzYau30$5$0$7$4$6(4/ZWWYtWmufeWkXnZmcmuqfqeF0$g2$3$q3$p3(3/aWYeWjntnhuW\
wYlpW_WWeheXU0$g2$3$q3$p3(3/cWYW~WYujieXwuleyjauZgyzXrZgyjXrfdquxXgdcjWqfuWjntpm70$g2$3$q3$p3(3/X\
WYYduWuZWWjmXv30$g2$3$q3$p3(3/aWYeejyaeacjXZgZlmuWetenuqbm70$g2$3$q3$p3(3/ZWWYdWXrZlumuqZeejU0$g2\
$3$q3$p3(3/ZXXqkmWrbeeywsXqckWXZqsWXrdieywsZqcF0$g2$3$q3$p3(3/ZWchemvYedakWZgdkuXrbeezWXYtszXrv30\
$g2$3$q3$p3(3/YWchemvYidakWnbismWpbaqjU0$5$0$7$4$6(4/bWYeejyYcqcnYrdqk_WWeheXYrjqkF0$5$0$7$4$6(4/\
ZWYqcWmrnZymyXWmsmXrfq70$5$0$7$4$6(4/cWYqkeyWdaduXwjyWowvjmezZufiezuYYqcjXWgp_naggxezU4$j1/$X9#0(\
1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/ZWXamjzWdamj\
zXWmceYYihuWxqz34$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3\
/$aB#3#2#1#0(4/ZWXamzWYipskWWZemjXZipsF4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#\
2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/bWYemjXZipcnwubimzXaipknwXndWWwYYo74$j1/$X9#0(1/$XA#1(1/$yA\
#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/gWYqsWyagqsXyeaiejygiyejy\
iiaXjyjyWlXYqdmsWwXYpcWwiwm_ZU4$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5\
#2#0(2(2(2(2(3/$aB#3#2#1#0(4/bWYemzXrbimzWrfpejyYcu_WYsftezmuZWWnwqbmeF4$j1/$X9#0(1/$XA#1(1/$yA#2\
$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/bWYemzXrbimzWrfpejyYcu_WYsf\
tezmuZacWYrZpcXXz14$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2\
(3/$aB#3#2#1#0(4/cWYemjXZipkzWYipejXZitejwvXaeXxYcukjZXilWXxrx34$j1/$X9#0(1/$XA#1(1/$yA#2$e3#2$n6\
#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/gWYqsWyagqsXyeguejygcmejyiiaXjykuiX\
zybem_WwYedeiwWe~npU0$l1/aWYusmXrnZeWXZeqcjU0$5$0$7$4$6(4/fWYeezXagxckZXmtmnweoqcuwufqezbgghfjyZa\
mkmuqXmkYchglfjU0$5$0$7$4$6(4/aWWYdWXrbaezXagZijU0$5$0$7$4$6(4/cWYW~WmuhummwdeqsjyYiqsmZrfqczWagZ\
fzuqXmejwccq_XYrfqcF0$l1/ZWYdmmwuXakWXZYtcF0$l1/ZWYeejyWYdeiXZYtcF0$l1/aWYW~mWwhmWkXXeZWzmqjmmF0$\
l1/XYXqcWWqv30$5$0$7$4$6(4/YWXeleXvZaWmwqXgumw_10$5$0$7$4$6(4/aWYWdmXrfqkyXYgpezXXgpezU0$5$0$7$4$\
6(4/aWYqcmmrpZymybYYtmWrXiezYrZp_WYrhq_WZrhqkF0$5$0$7$4$6(4/YWXetmmwZWejXZgheuwz12$ZC/$mK#0(1/$xF\
#1#0(2/ZWYskWWYgtckWXYskWXZgtcF2$ZC/$mK#0(1/$xF#1#0(2/aWYeejyZYmejyXWiejwYYs_WXbgtcF0$5$0$7$4$6(4\
/aWXatmXvXke_XcolmmwXWqcjXWgpkXYrjyezU2$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/hWYisW\
Xpbu_mvYeisWxbgpcvxulWviXfchmjbpbiviXsjqcjotnluiXfchW_YpbiviXulisWapbukowjchmpvYidfjyaYlWzmalhezu\
qZoyzWrfdavxWgdczbbu32$j1/$xG#0(1/$YF#1$tC#1$tG#1$zG#1#0(2(2(2$yG#1#0(2(3/bWYW~WYuZeejZrZdmnwZgdc\
jWagxejwWiqknwqfisWXpbusnwbchumvYixejU0$U/cWYW~WYYeZtnZYeZ~nYudasWwXYpcWwfkm73$kG/$tm1/$zt1#0(1/$\
jr5#2#2|$hj5#2#2#2^#2#1^(3(2/ZWYW~mWuZWWjYZu32$Zx1/$jl5#0(1/$fr5#1$ld5#1$ro4#1$ql5#1#0(2(2(2$ll5#\
1#0(2(3/aWYeejyaYWlWWqhmumwy10$U/cWYW~WYudmW_ZemdXXyacmsWwXeZWzaeu34$j1/$X9#0(1/$XA#1(1/$yA#2$e3#\
2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/XXXedWmXYwsF4$j1/$X9#0(1/$XA#1(\
1/$yA#2$e3#2$n6#2$h5#2#1(2(2(2$d5#2$z4#2$W3#2$X5#2#0(2(2(2(2(3/$aB#3#2#1#0(4/aWYeejyaaaqzXrnZaXzY\
YdWjWqjieF0$U/eWYaazwYcqc_WbgxWkXZYokzZqbWfewrnhfnXqnZvXyacacjXnfdeownfZunwnftuomqhpfowy10$U/aWWY\
tWmuZWWnwnfdenwqbqeewrdmejU0$U/ZWYqsWyXaqceyXYZWjYWv30$U/aWYeezXrnZeWYYglejU0$U/aWYeWjyXeWlmuWepu\
Wwbu30$5$0$7$4$6(4/ZWYWtWmudmejmagZtmWqXaczXagqcF0$5$0$7$4$6(4/cWYeumwqnhuWYrftmnwuZWWjXckqcF0$5$\
0$7$4$6(4/YWYokWWshZeewWYocWxrnZemmqbamzwXYocF0$5$0$7$4$6(4/ZWYYtmXXeZlWWqXmejwXeqcjYXflWXxrfaajY\
Xfpmzwy10$5$0$7$4$6(4/eWYeejyYcqsmXrZocnwqbaazXrnxumZqndvWbqndfeyiYYlXYqdWfzuqbafjwboqczWegdcjWfg\
psXcfgpsYarv30$5$0$7$4$6(4/aWYmsmwXnhWnwXndenwWeqkiwYgqsmYrZocnwqbaazYrv30$5$0$7$4$6(4/ZWYeejyWYc\
ezXYgp70$5$0$7$4$6(4/XWYgzzyWogzjwWZcmzU0$5$0$7$4$6(4/YWXadumYidlentZWezwWZkmjntbqkF0$5$0$7$4$6(4\
/ZWZYmzyWbelentZWezwXbusuxagdqWxYllWXwrx30$5$0$7$4$6(4/YWZYmjntZqkkWWZcmjntbqkF0$5$0$7$4$6(4/ZXXu\
suxXgdaWxYlheWwrpZeuWsb_smwXZusuxZamkzU0$5$0$7$4$6(4/ZWYatmWqXssmWqdqk_mYldezmYlZejwXfusuxZamkzXz\
10$5$0$7$4$6(4/ZWXedeXwXoekXXgZemwqdqWjmrdqWjYrx30$5$0$7$4$6(4/cWYcmjXrZiejwvXaeXZrjdqWxZguejxrbm\
eXZrjtczU0$5$0$7$4$6(4/ZWWYtmXXedlWWqdmeF0$5$0$7$4$6(4/YWYadmWYWokF0$5$0$7$4$6(4/XWXi_WzYXqcenXcl\
ejV0$5$0$7$4$6(4/ZWXamjzWdelWWrXguWxagx70$5$0$7$4$6(4/cWYW~WYujyWkaaimc_XnbaczWqXmcYYcep70$U/YWYY\
tmWuZWWzmqdaiF0$5$0$7$4$6(4/bWYeejyYcqcXwYdqcXwujeeXwubaWjWqleinwcep70$5$0$7$4$6(4/ZWaYdWXrZeezXq\
bgezXqv30$5$0$7$4$6(4/dWYeWjyYaoejycaWdYZfeZ~WXqZmseWrZpcYnfgxsXnggxcF0$5$0$7$4$6(4/WmdWYdXWXlWak\
Yy30$5$0$7$4$6(4/WmdimjXmdWYdXtXY_mXsbW_WeyaysF0$5$0$7$4$6(4/WmbakYmmbakYV0$5$0$7$4$6(4/WmbeiZuYY\
dvjmmbeiZuYYdvjV0$5$0$7$4$6(4/ZWYctmXXgZdXXrbatmWqXmcnmz13$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0\
(2(2(2(2(2/$g2#2#1#0(3/cWYW~WYuhuWkaampmXyaYlWjXqZmcWwgom73$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#\
0(2(2(2(2(2/$g2#2#1#0(3/eWYWtmXagZtnZupeX_bemhfXybem_WwYedWjWqvWfowy13$~2/$~3#0(1/$uD#1$lA#1$u9#1\
$a3#1$s2#1#0(2(2(2(2(2/$g2#2#1#0(3/ZWYeezwXWeezwy13$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2(2(\
2(2/$g2#2#1#0(3/cWYqsWyZeWtXXdgZ~WardmejyZamkWwWeZvXU3$~2/$~3#0(1/$uD#1$lA#1$u9#1$a3#1$s2#1#0(2(2\
(2(2(2/$g2#2#1#0(3/aWYWtmXuZqejWbgpkXXrhmejU0$5$0$7$4$6(4/cWYeejyaguejydiq_WYrpheyWqXmsnXz10$5$0$\
7$4$6(4/cWXetmXvheekmaoZnXygiWlXYrdeejwXiqkiwWoqczahgxmowz10$5$0$7$4$6(4/aWYaduXwbqWkXXgZenwnftmn\
wbeqkF0$5$0$7$4$6(4/dWYW~WYuZuezZrXWfzZrfpWowYiqczZrhWfzXcgp_nwy10$5$0$7$4$6(4/cZXqkmwYcqkWYrftej\
xYXqkmwWYqkiXZgdWnwqhqcjxy10$5$0$7$4$6(4/aWXatmXrZYdeYwdmejZvdeezuXWqcjYdiqkF0$5$0$7$4$6(4/dWYalm\
XagZdeYvlWf_ZfmlfYybeaczXYgpkWarZpcWarfZXpwdw30$5$0$7$4$6(4/bWYeumwrhZmeYrhddmXXghWnwrbcezYrx37$~\
2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$0/$mX1#4#3#2#1#0(5/$lh1$~4#5#4#3#2(4(1/$X3$Ze3$~H#6#5#4#3#2#1(6$eb\
2$~H#6#5#4#3#2#1(6$xc1#6#5#4#3#2#1(6(2$gZ2#6#5#4#3#2#1#0(7$~H#6#5#4#3#2#1(6$iZ2#7#6$fZ2#7#6#5#4#3\
#2$tW1$~4#7#6#5#4(4#1(2#0(8$nz1$B$1$1$C#0(1^$~4#7#6#5#4(4(3$tW1$~4#7#6#5#4(4#1(2$Yq1$B$1$1$C#0(1^\
$~4#7#6#5#4(4(3$bP#7#6#5#4#3#2#0(7$mH$n2#7#6#5#4#3#2(6$zR#7#6#5#4#3#2(6$yR#7#6#5#4#3#2(6$~4#7#6#5\
#4(4$hR#7#6#5#4#3#2$nB$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(7$a9$d4#7#6#5#4#3#2(6$s3$n2#7#6\
#5#4#3#2(6(1#0(3(6(3$a2$~4#7#6#5#4(4(1$wf1$B$1$1$C#0(1^$~4#7#6#5#4(4(3$bP#7#6#5#4#3#2#0(7$mH$n2#7\
#6#5#4#3#2(6$zR#7#6#5#4#3#2(6$yR#7#6#5#4#3#2(6$~4#7#6#5#4(4$hR#7#6#5#4#3#2$nB$d4#7#6#5#4#3#2(6$s3\
$n2#7#6#5#4#3#2(6(1#0(3(7$a9$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(6(3(5(4^(4$be3$~H#6#5#4#3\
#2#1(6$eb2$~H#6#5#4#3#2#1(6$xc1#6#5#4#3#2#1(6(2$gZ2#6#5#4#3#2#1#0(7$~H#6#5#4#3#2#1(6$iZ2#7#6$fZ2#\
7#6#5#4#3#2$tW1$~4#7#6#5#4(4#1(2#0(8$nz1$B$1$1$C#0(1^$~4#7#6#5#4(4(3$tW1$~4#7#6#5#4(4#1(2$Yq1$B$1\
$1$C#0(1^$~4#7#6#5#4(4(3$bP#7#6#5#4#3#2#0(7$mH$n2#7#6#5#4#3#2(6$zR#7#6#5#4#3#2(6$yR#7#6#5#4#3#2(6\
$~4#7#6#5#4(4$hR#7#6#5#4#3#2$nB$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(7$a9$d4#7#6#5#4#3#2(6$\
s3$n2#7#6#5#4#3#2(6(1#0(3(6(3$a2$~4#7#6#5#4(4(1$wf1$B$1$1$C#0(1^$~4#7#6#5#4(4(3$bP#7#6#5#4#3#2#0(\
7$mH$n2#7#6#5#4#3#2(6$zR#7#6#5#4#3#2(6$yR#7#6#5#4#3#2(6$~4#7#6#5#4(4$hR#7#6#5#4#3#2$nB$d4#7#6#5#4\
#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(7$a9$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(6(3(5(4^(4(2/ZWY\
WtmmufaakXXeZeiwZgm77$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$0/$mX1#4#3#2#1#0(5/$lh1$~4#5#4#3#2(4(1/$X3$\
Ze3$~H#6#5#4#3#2#1(6$eb2$~H#6#5#4#3#2#1(6$xc1#6#5#4#3#2#1(6(2$gZ2#6#5#4#3#2#1#0(7$~H#6#5#4#3#2#1(\
6$iZ2#7#6$fZ2#7#6#5#4#3#2$tW1$~4#7#6#5#4(4#1(2#0(8$nz1$B$1$1$C#0(1^$~4#7#6#5#4(4(3$tW1$~4#7#6#5#4\
(4#1(2$Yq1$B$1$1$C#0(1^$~4#7#6#5#4(4(3$bP#7#6#5#4#3#2#0(7$mH$n2#7#6#5#4#3#2(6$zR#7#6#5#4#3#2(6$yR\
#7#6#5#4#3#2(6$~4#7#6#5#4(4$hR#7#6#5#4#3#2$nB$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(7$a9$d4#\
7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(6(3$a2$~4#7#6#5#4(4(1$wf1$B$1$1$C#0(1^$~4#7#6#5#4(4(3$bP#\
7#6#5#4#3#2#0(7$mH$n2#7#6#5#4#3#2(6$zR#7#6#5#4#3#2(6$yR#7#6#5#4#3#2(6$~4#7#6#5#4(4$hR#7#6#5#4#3#2\
$nB$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(7$a9$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(6(\
3(5(4^(4$be3$~H#6#5#4#3#2#1(6$eb2$~H#6#5#4#3#2#1(6$xc1#6#5#4#3#2#1(6(2$gZ2#6#5#4#3#2#1#0(7$~H#6#5\
#4#3#2#1(6$iZ2#7#6$fZ2#7#6#5#4#3#2$tW1$~4#7#6#5#4(4#1(2#0(8$nz1$B$1$1$C#0(1^$~4#7#6#5#4(4(3$tW1$~\
4#7#6#5#4(4#1(2$Yq1$B$1$1$C#0(1^$~4#7#6#5#4(4(3$bP#7#6#5#4#3#2#0(7$mH$n2#7#6#5#4#3#2(6$zR#7#6#5#4\
#3#2(6$yR#7#6#5#4#3#2(6$~4#7#6#5#4(4$hR#7#6#5#4#3#2$nB$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3\
(7$a9$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(6(3$a2$~4#7#6#5#4(4(1$wf1$B$1$1$C#0(1^$~4#7#6#5#\
4(4(3$bP#7#6#5#4#3#2#0(7$mH$n2#7#6#5#4#3#2(6$zR#7#6#5#4#3#2(6$yR#7#6#5#4#3#2(6$~4#7#6#5#4(4$hR#7#\
6#5#4#3#2$nB$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(7$a9$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6\
(1#0(3(6(3(5(4^(4(2/dWYW~WYujyWkacemckbcemckYndacjXqZmcmuqpiXF7$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$0\
/$mX1#4#3#2#1#0(5/$lh1$~4#5#4#3#2(4(1/$X3$Ze3$~H#6#5#4#3#2#1(6$eb2$~H#6#5#4#3#2#1(6$xc1#6#5#4#3#2\
#1(6(2$gZ2#6#5#4#3#2#1#0(7$~H#6#5#4#3#2#1(6$iZ2#7#6$fZ2#7#6#5#4#3#2$tW1$~4#7#6#5#4(4#1(2#0(8$nz1$\
B$1$1$C#0(1^$~4#7#6#5#4(4(3$tW1$~4#7#6#5#4(4#1(2$Yq1$B$1$1$C#0(1^$~4#7#6#5#4(4(3$bP#7#6#5#4#3#2#0\
(7$mH$n2#7#6#5#4#3#2(6$zR#7#6#5#4#3#2(6$yR#7#6#5#4#3#2(6$~4#7#6#5#4(4$hR#7#6#5#4#3#2$nB$d4#7#6#5#\
4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(7$a9$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(6(3$a2$~4#7#6#5\
#4(4(1$wf1$B$1$1$C#0(1^$~4#7#6#5#4(4(3$bP#7#6#5#4#3#2#0(7$mH$n2#7#6#5#4#3#2(6$zR#7#6#5#4#3#2(6$yR\
#7#6#5#4#3#2(6$~4#7#6#5#4(4$hR#7#6#5#4#3#2$nB$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(7$a9$d4#\
7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(6(3(5(4^(4$be3$~H#6#5#4#3#2#1(6$eb2$~H#6#5#4#3#2#1(6$xc1#\
6#5#4#3#2#1(6(2$gZ2#6#5#4#3#2#1#0(7$~H#6#5#4#3#2#1(6$iZ2#7#6$fZ2#7#6#5#4#3#2$tW1$~4#7#6#5#4(4#1(2\
#0(8$nz1$B$1$1$C#0(1^$~4#7#6#5#4(4(3$tW1$~4#7#6#5#4(4#1(2$Yq1$B$1$1$C#0(1^$~4#7#6#5#4(4(3$bP#7#6#\
5#4#3#2#0(7$mH$n2#7#6#5#4#3#2(6$zR#7#6#5#4#3#2(6$yR#7#6#5#4#3#2(6$~4#7#6#5#4(4$hR#7#6#5#4#3#2$nB$\
d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(7$a9$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(6(3$a2\
$~4#7#6#5#4(4(1$wf1$B$1$1$C#0(1^$~4#7#6#5#4(4(3$bP#7#6#5#4#3#2#0(7$mH$n2#7#6#5#4#3#2(6$zR#7#6#5#4\
#3#2(6$yR#7#6#5#4#3#2(6$~4#7#6#5#4(4$hR#7#6#5#4#3#2$nB$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3\
(7$a9$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(6(3(5(4^(4(2/dWYWtmXagZtnZegZlXZrnafjyZamkmuqXmc\
Xay17$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$0/$mX1#4#3#2#1#0(5/$lh1$~4#5#4#3#2(4(1/$X3$Ze3$~H#6#5#4#3#2\
#1(6$eb2$~H#6#5#4#3#2#1(6$xc1#6#5#4#3#2#1(6(2$gZ2#6#5#4#3#2#1#0(7$~H#6#5#4#3#2#1(6$iZ2#7#6$fZ2#7#\
6#5#4#3#2$tW1$~4#7#6#5#4(4#1(2#0(8$nz1$B$1$1$C#0(1^$~4#7#6#5#4(4(3$tW1$~4#7#6#5#4(4#1(2$Yq1$B$1$1\
$C#0(1^$~4#7#6#5#4(4(3$bP#7#6#5#4#3#2#0(7$mH$n2#7#6#5#4#3#2(6$zR#7#6#5#4#3#2(6$yR#7#6#5#4#3#2(6$~\
4#7#6#5#4(4$hR#7#6#5#4#3#2$nB$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(7$a9$d4#7#6#5#4#3#2(6$s3\
$n2#7#6#5#4#3#2(6(1#0(3(6(3$a2$~4#7#6#5#4(4(1$wf1$B$1$1$C#0(1^$~4#7#6#5#4(4(3$bP#7#6#5#4#3#2#0(7$\
mH$n2#7#6#5#4#3#2(6$zR#7#6#5#4#3#2(6$yR#7#6#5#4#3#2(6$~4#7#6#5#4(4$hR#7#6#5#4#3#2$nB$d4#7#6#5#4#3\
#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(7$a9$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(6(3(5(4^(4$be3$~H#\
6#5#4#3#2#1(6$eb2$~H#6#5#4#3#2#1(6$xc1#6#5#4#3#2#1(6(2$gZ2#6#5#4#3#2#1#0(7$~H#6#5#4#3#2#1(6$iZ2#7\
#6$fZ2#7#6#5#4#3#2$tW1$~4#7#6#5#4(4#1(2#0(8$nz1$B$1$1$C#0(1^$~4#7#6#5#4(4(3$tW1$~4#7#6#5#4(4#1(2$\
Yq1$B$1$1$C#0(1^$~4#7#6#5#4(4(3$bP#7#6#5#4#3#2#0(7$mH$n2#7#6#5#4#3#2(6$zR#7#6#5#4#3#2(6$yR#7#6#5#\
4#3#2(6$~4#7#6#5#4(4$hR#7#6#5#4#3#2$nB$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(7$a9$d4#7#6#5#4\
#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(6(3$a2$~4#7#6#5#4(4(1$wf1$B$1$1$C#0(1^$~4#7#6#5#4(4(3$bP#7#6#5#4\
#3#2#0(7$mH$n2#7#6#5#4#3#2(6$zR#7#6#5#4#3#2(6$yR#7#6#5#4#3#2(6$~4#7#6#5#4(4$hR#7#6#5#4#3#2$nB$d4#\
7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(7$a9$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(6(3(5(4^(\
4(2/aWYW~WYuZmezuWcqkiwbcqcXXrv30$5$0$7$4$6(4/cWYasmwufaW_XnfqsnZnhZtmWqXmsnZeYtcF0$5$0$7$4$6(4/b\
WYqkiXrdaezuXlZlnWYgZlWWagdcjZnfqknXnhp70$5$0$7$4$6(4/bWXetmXagdtXXbgZtmWrXqezuqdmezYdgt70$5$0$7$\
4$6(4/aWYmsmwZYeejwvXaumwaw30$5$0$7$4$6(4/dWYeejyaYWlXZdeqczyaoWXjyZYheiwXeZmnwnfhfYwcgZfYZrft70$\
5$0$7$4$6(4/bWYeezyagaWzyXWmkXZZeqczU0$5$0$7$4$6(4/aWYqcWXZgtkkWXaq_mWagtkF0$5$0$7$4$6(4/mWYqsWya\
cqmjydgWlYbuvaXkdjmZwZykYXdoarvucofrfrkrwechmrwtgxckanlmsXwbepWzXqbmkWwWe~fYgrhrsrwfchurwugxcF0$5\
$0$7$4$6(4/kWYqsmwZmtmnZegtkzWYgtuiXfgtszYcg~ejarhisWXrZefzwsnpvXykcmfjykqifzwmmxmqwcgxWkbpbufjau\
jqWjYhgtfjdrfluowhgZfjwYsqkiwXsq_owdg~fzuqZyezarfZWowegpgzZrflvqwgilXpwjgxfzbpbWfjfrjp70$5$0$7$4$\
6(4/dWYeumwrhpenwWchmnwrjZemwYglejWpbqejYcgtsjU0$U/ZWYeWjyWYhWzmqdaeF0$5$0$7$4$6(4/cWYeuWwrntmnWs\
ndeiWqjyuWYbetszU0$5$0$7$4$6(4/cWYemjyXeqmXxrpdeiWqdmmzYckukzU0$5$0$7$4$6(4/eWYeumwrntmmXcgtckafo\
hvmZsntmnZrhtmnarhxsnZfitkkYZYpsWwXeZWzbdmenzwz10$5$0$7$4$6(4/aWYYdWXrdqcWXrfqkiwXaiezwXamezwsbiW\
Xxrx30$5$0$7$4$6(4/aWXetmXvfqekXXghWmwqdmezXcgt70$5$0$7$4$6(4/ZWWYtWmuZacWYrfpumwYw30$5$0$7$4$6(4\
/ZWXedeXvZWejYYcqsjYz10$5$0$7$4$6(4/ZWWYdeXZgxceyXWmsmXagxceU0$5$0$7$4$6(4/YWWYdWXrZZqmWrjZaF0$5$\
0$7$4$6(4/XWXedmmXZmkF0$5$0$7$4$6(4/YXXmkmwXnZqWzXWmsmXrZs70$5$0$7$4$6(4/bWWYtmXrfqsmXrXsc_mZeqsj\
ZZgqszwXdmejxWhZtmWnfZeiwZYoenwslmmnwshpenwcgpcF0$5$0$7$4$6(4/aWWYtWmuZWWnwagtejwWeqkiwXeqknwnfda\
nYrjhWnXrjtkeYbgxcuwy10$5$0$7$4$6(4/cWYeejyagaejyXkqsnwWkqczZbglmXYdgtkjU0$5$0$7$4$6(4/aWYW~WXuhm\
ekXnZmcWwccq70$5$0$7$4$6(4/YWcZemwXu30$5$0$7$4$6(4/YWXeleXvZWejXZaqkF0$5$0$7$4$6(4/bWYusmXagpkkWX\
ceWnYrfpkF0$5$0$7$4$6(4/ZWYusmyZWYlWWqbieF0$5$0$7$4$6(4/aWYa~mWaidlWWqfieXxz10$5$0$7$4$6(4/ZWXetm\
XXidlWWqdmeF0$5$0$7$4$6(4/cWYemjyagumjybaatmWnfZWzZeipeXxz10$5$0$7$4$6(4/bWYusmyZeqWjyXWmsmXcexkn\
U0$5$0$7$4$6(4/gWYW~WYujyW_agmpfnZqnxnYcqn~nZycYteiwaelWjXqZacjWqtqXzZfep70$5$0$7$4$6(4/dWYemjyag\
imjyYgm_XYsnmmjwubakmuqXmcnYslqmjwegukoYsfp70$5$0$7$4$6(4/ZWYeyzyZaeyzyXWmcXXqdq70$5$0$7$4$6(4/bW\
YeejyaYgmzYrfdeeXshqczyXWmknmZixejwZeqkuXsjqczU0$5$0$7$4$6(4/ZWYeejyWcaWzmYelejU0$5$0$7$4$6(4/cWX\
etmXrfqezydagsmwuZgyjXXgtcWYrhqcjWcg~ezuqfqejarjyejarx30$5$0$7$4$6(4/aWXaezyZWYlWWbgpkXYrbiezU0$5\
$0$7$4$6(4/aWXaezyZWYlWWbgpcnYrbiezU0$5$0$7$4$6(4/aWYa~WYvXoekmZolmmwZYqcjXWgpcXZrhyezU0$5$0$7$4$\
6(4/ZWYadmWZidqjXZidqzU0$g2$3$q3$p3(3/cWYeejyaYainwsZwc_XagdqnwsZw_mZrnheWwWexWXarv30$5$0$7$4$6(4\
/YWqkkYvXgZdmmXghmwvfatcF0$5$0$7$4$6(4/ZWYaduXwZWejmacemzwz10$5$0$7$4$6(4/gWYeejyagiajydmismwfmln\
XbqndnovYgtviXgchezybwatonq~mfzvYehvfwvjakXwaYp_WwYedWjWqnafzbdft70$5$0$7$4$6(4/ZWYismyWcismwXcis\
mwYchumvYgt70$5$0$7$4$6(4/aWcokmvYeZufwvbiWnwuZoyzWXgtcWYrhqkiwWcqkiwXf_kmXpbqkjwYcocnYrdhWjXdft7\
0$5$0$7$4$6(4/YWYYdWWXgp_ewYcokmvYehufwz10$5$0$7$4$6(4/cWYeejyaguejyZeqsnZrnhemuqXm_WZy10$5$0$7$4\
$6(4/cWYeejyaguejyakqkeyYiqkyWagtezuqXmezZrZpcnZrduejU0$5$0$7$4$6(4/WmfWeYwZWYleubWWbhpxlZezmmbWz\
pxqXYqF0$5$0$7$4$6(4/bWYeumurfqczyWYiWnurhqsjXz10$5$0$7$4$6(4/bWWcdeXvXoenurjqkkXXeZWzXagueywdgpk\
F0$5$0$7$4$6(4/ZWXaeywvXkm_WWgZqmXnhpezU2$j1/$i8#0(1/$u6#1#0(2/eWYYtmXagZtnZegZtoZaiZ~YYufiWjXnfd\
eiwWehvowdmqszmy10$5$0$7$4$6(4/ZWWYlWXZeZlWWnflWXwWv30$5$0$7$4$6(4/YYXscmwXedWF0$5$0$7$4$6(4/dWWY\
tWmufeWkZamZfowWrqckYZYpsWwXYpcmuqlWnzaggp70$5$0$7$4$6(4/ZWXWdWXrZdmmwWdqcF0$5$0$7$4$6(4/bWYqcWXr\
npeXxXcqc_WnXmkXZsbiejU0$5$0$7$4$6(4/cWYasmwufeeyYrnleiYrdasnwsdyejyYYacjWqdumjYegp70$5$0$7$4$6(4\
/aWYemjyWeqkiYndqcnuYgxcnWrv30$5$0$7$4$6(4/XWXqkeWrpZWuWz10$5$0$7$4$6(4/XWXadWmXgdimwz10$5$0$7$4$\
6(4/aWYeejyZYcdeYvfai_ZXnpuWwYYqcjWbgpkXarZs70$5$0$7$4$6(4/bWYctmmvXge_YcgpWkaceqckYZaqczWbgpcWar\
fdXowXx30$5$0$7$4$6(4/bWYWlmXagZlXZubaeiwWgqkiwbkqcXU0$5$0$7$4$6(4/ZWYYtmmuZgejYubakWwWepeXU0$5$0\
$7$4$6(4/aWYeWzwZYZdmWZamkjYnv30$5$0$7$4$6(4/cWYqsmuufqW_XdgmckXXcqkiwWcqkiwZmyWzwbYp70$5$0$7$4$6\
(4/dWYeejyaguejyamyejydeac_XYqqczWegdcjWcgpsoZrfacF0$5$0$7$4$6(4/bWYqsmXqnlWeybiackXXeZWzXag~eiU0\
$5$0$7$4$6(4/aWYeWzXshZWuwuXammXqfukjmy10$5$0$7$4$6(4/bWYac_XYmtmWydiW~WXqZmcWweiacF0$5$0$7$4$6(4\
/dWYeWzwZYZlmYce~mzwXaiWzwuZWWjXckmcYxrhacF0$5$0$7$4$6(4/eWWYtmWufqmXwditcXafetc_YfqmkjYnnleiXnfd\
WjWqjyWYwfitceU0$5$0$7$4$6(4/bWYqsWyWfetXYvduezmuXsmkYZgd_WXrfdWmwqpWfjZz10$5$0$7$4$6(4/aWYctmXpX\
WlnXubaeiwWYp_WZz10$5$0$7$4$6(4/aWYeejyXealmuWelWnwbw30$5$0$7$4$6(4/bWYemzwZYZlmYrfalWWqbuejXacuk\
zU0$5$0$7$4$6(4/eWYa~WYbid~XaurimXxuhumYwufiWjXnfdWjWqvefYxz10$5$0$7$4$6(4/aWYeezXrphumwagdanwuZW\
WjXbw30$5$0$7$4$6(4/bWYqsmXrpZeWXrhWijwZeqkF0$5$0$7$4$6(4/aWYaduXvXke_YcolmmwXWqcjZag~enwz10$5$0$\
7$4$6(4/bWYeWzyZea~WZvbaWjWqdymXwz10$5$0$7$4$6(4/cWYW~WYujieXwulWf_XYedeiwWepmXwfw30$5$0$7$4$6(4/\
YWYWijzWYWqF0$5$0$7$4$6(4/ZWYeejzZWYlWWZgpsmXWhx70$5$0$7$4$6(4/ZWYeejzWYimmw_10$5$0$7$4$6(4/eWXae\
zyZeq_mYrppunwegpenwurafzYegdfzyZamkWwWelnowagqsXarft70$5$0$7$4$6(4/aWXatmXaghlWWrdeezYaghezU0$5$\
0$7$4$6(4/aWYqcWXZgtkkWXaqkmXrfqkF0$5$0$7$4$6(4/bWXetmXagZtnXvbaejXWgp_mZrdqmnwrx30$5$0$7$4$6(4/a\
WYqcWXrpZWnWqbqcXXrZiejwz12$~2/$~3#0(1/$X3#1$c3#1#0(2(2/aWYW~WYudmWkXXeZWzXcu30$5$0$7$4$6(4/aWYee\
zwWcqkkWXaq_mwXeqkF0$X3$yO$2$dB(2$XE$2$2$xD$XC(4(2/bWYeejyaaWtXYubakmZrfZWnwqjyezXy10$l1/aWYeezXr\
nZeWXZgpejU0$l1/cWYqsmwZmtWXydeWtmuXeZumwagdczZZeqcowy10$l1/eWYqsmXrhZmmwagqkjydcmejyfaiejyYYefjw\
WgqsnwqrafzXbg~Wowrv30$U/aWYW~WYvheekXXeZWzmqhmeF0$U/ZWYmsWXqpZeewXamsuXrx30$l1/cWYa~WYvjyekXYZqc\
jWqZo_Wnbgp_XwammseZrft70$l1/ZWYadWnqdakexYidWzXnx30$l1/cWYW~WYuZuejWcg~ezuqjeuXYrjtsnXdgqszwy10$\
l1/dWaceymsbu_WwrfpWzYcehimurfddmmqZeqmuXjlmjYqhpkXwckmseXrjt70$l1/aWYusWxYdqckWXaeanwqdmcF0$U/YX\
XqkWWrrZeewXaaejV0$l1/ZWYde_WZodWWwXfpeyXz10$U/YWYaajyWYhmewXYocF0$U/eWYa~mWaeZtXYunaX_ZhmlfYybem\
_WwYedWjWqZo_oZjet70$U/cWYYteWrZWqewrbWqewrdWqewrfdajmqXokewqXoeXwcWgazwqbocjwXfdaenqhhWenqhlWenq\
hpkewWfZazmqfZanYqjWqewrfhajwqZocF0$U/aWYYtWnZghazyZgeWjyXXhWwdtbqkyWqXacjuYk_XiXe~y_mwqZYsWqlkps\
XnbgdazU0$5$0$7$4$6(4/ZWWYteWrZhuWxYZqsjXZip70$U/bWYWtmXuheW_ZcmlmWwXeZWjacu30$U/bWYosuWrpleeyZgW\
~nYZeZ~WXqbcejwWe~Wzmqniynwz10$l1/ZWYWtmXufWakXXeZWzXWv30$U/aWYWtmXuhmWkXnZacjWqjiWF0$l1/aWYqsmWr\
npmWyXWeejwYgqcnXrv30$l1/eWYqsWyagqsXyeeWtYauriXkYndmsWwXYpcmuqnafzYcgp70$l1/gWYqsWyagW~XarpW~Ycu\
jyWkcjmhvZycgmcnuqdacjXqZacjWqlWfjcjgp70$U/cWYW~WYuduW_ndgZX_Zfolanwndm_eXrZpkmuqXmkewdcsezU0$U/a\
WYiazyZYY~mnqdkinwqphWiXn_XsWqlkdezuqXmciXd~WsWqlktejwXXhWwdtfluuYcetkF0$U/XYXqkewWco_eWrdokF0$U/\
ZWcYiWwrpZuuXrfdazWZdeWzwz10$U/YWWYdmnYgpkewXcYqWwrx30$U/ZWYW~WXuZWeiwXfhWnU0$l1/aYXqcmuXihWzXqhh\
amwWhZdmWpbasuWrbqsjnXglejwachWjYXilsWU0$l1/ZWYqcWXpbqckWXaqkewXcismwXfp70$l1/XaXqcWorv30$l1/YWYd\
mzWqXmceU0$l1/YWYqkewXZWejwy10$l1/YWcheinWgdejxYXqkmwqXisWwWv30$l1/ZWYqsmvYYqckWXZeejwXdisWXrfp70\
$5$0$7$4$6(4/cWYW~WYujymjYYiZtmuXeZWzZeixWXxy10$5$0$7$4$6(4/ZWXadeXvXoe_mYlhezmYldejwXb_cmwqXsuWw\
aehyzU0$5$0$7$4$6(4/cWYqcWXrnpemYrnpuXZrnheWarZpcmXrflWnweiqcF0$5$0$7$4$6(4/aWYqcWXrndWnwXcqc_WnX\
msmYrbiejU0$5$0$7$4$6(4/ZWYqcWmrndumwXWsc_WWYpsmXrbmejU0$5$0$7$4$6(4/eWYeejyaguejyYga~Xarfafjbqpl\
eiXqZmcWwbiqkXbrtmkF0$5$0$7$4$6(4/cWYqsmXrptmWydaaajyYYWfjwWeqcjadgtmnwaet70$5$0$7$4$6(4/eWYeejya\
guejyYgalnautqeewufa_WwYedmnwnfZuowqvifzagglXzU0$U/ZWXetWXXgdleuYm_vzWrXmciXd~WsWqlkhejwaedaiXe~y\
czXZaqkeXrfmcjV0$U/bWYW~mWXfpejyZeuWjyYYmcWwZcuezmcg~Wjwy10$5$0$7$4$6(4/bWYeezXagxckYbgZauwuZWeiw\
YcmejU0$5$0$7$4$6(4/ZWYWlWmuZmezuWeqcjYZgZauwy10$5$0$7$4$6(4/bWYeezXagpckXZghWuwuhuejmcgZtmWqXm_W\
my10$X3$~V$h1$c5$q5$r5$h1$a3$h1$fG(2$Y6$h1$nP$eP(3$mP$h1$a3$h1$fG(2$q5$r5(4(8$c3$~V$h1$c5$q5$r5$h\
1$a3$h1$fG(2$Y6$h1$nP$eP(3$mP$h1$a3$h1$fG(2$q5$r5(4(8$ym1$h1$c5$q5$r5$h1$c5$Y6$h1$nP$eP(3$mP$h1$a\
3$h1$fG(2$q5$r5(4(8(2(2/ZWWYtmXXgZdXXrfWijyYYdWjWqfiWF0$5$0$7$4$6(4/aWYW~WYubmWkXnZmcWwaim70$5$0$\
7$4$6(4/XWcheuyWWcimvYit70$5$0$7$4$6(4/XXXidWWXZq70$5$0$7$4$6(4/XWZccWxXXukzyWYcuiXsXs70$5$0$7$4$\
6(4/XXZZe_mXsZeWWrXciiXsZgmzwz10$5$0$7$4$6(4/XWYc_kWWYaiyU0$5$0$7$4$6(4/XWYc_kWWZaiixXYcszwwbcejW\
qZguiXsXs70$5$0$7$4$6(4/XWYc_kWWWqcuWXZxkmmnjtsF0$g2$3$q3$p3(3/dWecuyXrdcejxudmW_YYm~WoasnhvuYrnh\
XfZpdqc_YaelWjXnfdWjWnfZnYU0$5$0$7$4$6(4/aXXqkuWrbqckXZghWnwuZWWjXZgqcF0$U/bWYaajyZeWtXYvjme_Xnbm\
kWwWedajaay33$YA/$xX1#0(1/$W~7#1$dE#1$_m1#1#0(2(2(2/$aS$kw4#2$tpA#2#2$_m5#2$qW3#2#1(2(2$bU#2$xm5#\
2$qW3#2#1(2(2(2$Xp5#2$dE#2$_m1#2#1(2(2(2(5$aqA#2#2$qW3#2#1(2$xm5#2$qW3#2#1(2(2$Xp5#2$dE#2$_m1#2#1\
(2(2(2(5#0(4$i~7#2#1#0(3(2/aWYW~WYuZqejWYgpsWYrdqejU0$5$0$7$4$6(4/aWWYtmXuhiWkZWnlmWwXeZeiwaim70$\
5$0$7$4$6(4/ZWYeejyYcq_WyXWmsWYy10$5$0$7$4$6(4/aWYeejyXcWlnXubakWwWgqcjZbgtWF0$l1/aYXqkmwYglejnWg\
hejmrfZqeWrbqkmXrhpsjmy10$l1/YWchuenXgZmzvYgpsenWchejpXchejwcZqcmwshp70$l1/XWWokuuWYocjxWv30$U/XW\
YokewYrdaiXe~ycmwXXhWwdtZqczmmbWzpxqXYqF0$U/ZWcpemvaehuiXuXauiXpbeuiXpbm_mvYu30$U/YWWYteWXghejXrh\
himvYghuiXrXguiXrv30$U/YWWYteWYghezWrhhqmvYgduiXrbguiXrXscF0$U/aWYismvYaismvYelsWnXchejXpbq_iXqnp\
mmvacicXwpbeqmvYgluiXrdhWjzXYZWzmqhemF0$U/ZWbYuiXrZismwwdiuiXvfisWYpbismyZchuiXachuiXqhisWyYdqsWw\
XelumwqXWejwYXuejZrhdczmqjmuiYbcpWzvYaouiXrhismwpbmsF0$U/ZWchuiXXchuiXqbisWyWYicXXpfm_mvYu30$U/ZW\
chuiXXchuiXqbisWyWaicnWpfm_mvYu30$5$0$7$4$6(4/cWYqsmwpbiemvYgZlXZZgZ~XXZgZtmWdgpkWarhqcjWegtezYrf\
ZWnwZgtezYrf~uiXceismwy10$5$0$7$4$6(4/bWYWtmXufquiXrZYtmXrlq_nwcgxezWdg~ejwYkq_nwqZiezZrlqsnwcgpc\
mXrlq_nwqdyejZrdhenZpbqcF0$5$0$7$4$6(4/ZWchemvYaismwvXauiXYcq_iXz10$5$0$7$4$6(4/dWcheWXpbqckYYcis\
mwujismZpbeinwsbisWwunismZpbaviXqplmeXrZpkWwWexuiXbghviXz10$U/ZWYisWyZYWlWWqfiuiXy10$U/ZWYeejyYai\
ejyXYZWzXYu30$U/YWYYdWXrZhmmWrv32$q4/$gM#0(1/$jG#1#0(2/jWYemjyagumjyekWtoYuvqX_dkmdgYypkWdqfkeZlb\
eqdXlouee~WjZnfteiwaelWjXnfdWjWqtuXF2$q4/$gM#0(1/$jG#1#0(2/fWYeejyaYWtnZufqejmbgZtYauvqX_bkmxeyYn\
fpeiwZYpsmuqZmcmuqzefZwy12$q4/$gM#0(1/$jG#1#0(2/cWYeejyYeWlXZulWa_XfgheowcgpkmarjqcjWfgxejwaoqcua\
rv32$q4/$gM#0(1/$jG#1#0(2/fWYeejyaYWtnZufqejmbgZtYauvqX_bkmxeXwaelWjXqZacjWqrqXjdy12$1/$tJ$C#0(1(\
1/$X3$cH#1(1$c3$cH#1(1$ow1#1#0(2(2(2/YWYWtmmuZWWjXXv32$1/$tJ$C#0(1(1/$X3$cH#1(1$c3$cH#1(1$ow1#1#0\
(2(2(2/aWYW~WYufeWkXXYpcWwcem72$1/$tJ$C#0(1(1/$X3$cH#1(1$c3$cH#1(1$ow1#1#0(2(2(2/dWYeejyaguejyZeq\
snZrndvWZsnlmmuqZmcWwgWo72$1/$tJ$C#0(1(1/$X3$cH#1(1$c3$cH#1(1$ow1#1#0(2(2(2/aWYqsWyaYeejyXWmkXYy1\
0$l1/aWYqsmXrjZakWXaq_WYrv30$U/fWWlWWWWphumWrntmnZrndnYyigyWzydgqkYbrfpnkuYk_XyYWWWWzZthqcXwZehei\
wXeZWjuYk_XyYWWWWzZtjqczmmbWzpxqzmnF0$U/bWWlWWWWphuWwmdWWWmrfedXZrfW_WWWWskkYZgpWyXWWWizymbyyZubW\
WWWwdklejXqZmcWwmbyyZubWWWWwdkpejwXXhWwdtftWnwcmqczZ_10$l1/bWYeejyYcqcnYYitc_WWeheXZZitcF0$l1/cWY\
eejxYcamzwuZeenwujmmzZubaeiwWeqkiwamqkXZaitcF0$l1/aWYeejyWYmumwsdeWXxrv31$1/$X3$cH#0(1$lR#0(1(2/Y\
WYWdmuYYm70$l1/YWWukWyWYhWeU0$U/YWYokmmqrheewXsdeeuYWzxzWrZYsWe~kZejwXXhWwdtfZaeV0$l1/ZWYqceXspZe\
ewXaq_muz10$l1/YWYdeyuwXaazWnbu70$U/ZWYa~mWxZiWXzXXhWwdtbqkeuYm_vzWrfdaiXe~ycmwqZYsWqlkpcem_10$l1\
/XWWcduWwZYsWqlkdezmmbWzpxWgpkeuYm_vjwWXw70$l1/XWYoceyWZaleuYm_vzWrZYsWqlkZejwXXhWwdtfZaeV0$U/ZWY\
idWXZopmmyXXhWwdtbqkeuYm_vzWrfdaiXe~ycmwqZYsWqlkpcem_10$U/XWWYluWvZYsWqlkdezmmbWzpxWgpkeuYm_vjwWX\
w70$5$0$7$4$6(4/ZWYucWXsbamjwy10$U/aWYmsWyaaaazWqrdWWwXftWnU0$U/aWYaajXqrlWeybeiWzyaYo_myZaaejwWY\
qczXXgpkewakq70$U/aWYatmXaedlWWqZosmYXfpWjV0$5$0$7$4$6(4/YWYqcmmqZqcWxXiZWjU0$5$0$7$4$6(4/XWYgzzy\
Zb_cmwdXdWrxqZkiuWsb_kzU0$5$0$7$4$6(4/cYXqkmwYglemwWeqkjycgWlWWYglezYrZpseXrdqcnwbcqsmZrhp70$5$0$\
7$4$6(4/dWYqsmXagtkjWXghuWnbiqkzwrhZtuXrbqsnwXaq_WYYjyezwrhtc_WnXmseYrdq_nwYcqcnYcgtkjU0$5$0$7$4$\
6(4/aWYeejyaacejyYZqcWwbakWnwrv30$5$0$7$4$6(4/cWYqsmwXnhaWYrhqsnwrZhanwbgxezWbgpmWnccqkzwrhp70$5$\
0$7$4$6(4/gWYqsmwZWameYrhqkjpagtejwrbYezWrjymzwshpcmWrdqWowYlxuiXfgpkzwqdWemYeghyjZpbafjwYfqknwqh\
xanwbgpkjnWgdejZditszwWYqsmwqjZiF0$5$0$7$4$6(4/dWYa~WYujyWowufquXwudeWzWqXmcnZfqqczU0$5$0$7$4$6(4\
/cWYqsWyagiWjycaiejwdoheyWqXmsXaz10$5$0$7$4$6(4/dWYokmyZYaajybiymjydmW~WXqZefjwWqqcjZgkqczYz10$5$\
0$7$4$6(4/dWYeejyagaWjydmmejwboheWwWeZvXYfitejwz10$5$0$7$4$6(4/cWYaqWwrbu_mwrZacmmYelezwrXmmmXrft\
cjwWeqkXxbexcuU0$5$0$7$4$6(4/YWXaleotXqsWotbaWjotx30$5$0$7$4$6(4/YWXaleotXqsWotZeWjotx30$5$0$7$4$\
6(4/YWe_cmWqf_kkWXYeWjotjdeWotjt70$5$0$7$4$6(4/YWe_kWWqf_kkWXaaWjotjdeWotjt70$5$0$7$4$6(4/YaZckjW\
XiZqjwbXuczWXjpceU0$5$0$7$4$6(4/ZWWYtmXrbayjyXWmsmXagp_WU0$5$0$7$4$6(4/ZWYokmwXndWeyXeqcWYrdqkiwa\
cqcnmtv30$5$0$7$4$6(4/ZWYqcmyWdalWWqbiejYsbq70$5$0$7$4$6(4/XYXadmmXYwkF0$5$0$7$4$6(4/eWYaazyYcmen\
wqppeXZrfdazZeoqczyYYmcWwZmanowqx30$5$0$7$4$6(4/bWYqsmXrpZenWYgpkewbYo_WYrft70$5$0$7$4$6(4/ZWYaaz\
mqhZemmqZaajwrpdmuwYYokzXYYokzyXWmsmXXfdazwacaazwz10$5$0$7$4$6(4/YWXadeXvZWejXZYokewrbieewZYoczwz\
10$5$0$7$4$6(4/ZWaskmyWdalmWWgpsWnrfaazwZeaazwz10$U/aWYmsWyaaaajyXWmkXXqfaajU0$U/eWWcajwXmlWnYqn~\
WYwYmZnYydsaajyfsaajybem_WwYYpkWwWeZvnmqv30$5$0$7$4$6(4/ZWYYtmXufaqkXnZmcWwacu70$5$0$7$4$6(4/aWXe\
deXwfWakXXgZmnwqjqejYZgt70$5$0$7$4$6(4/bWXatmXagZtnXvbaejXWgp_mZrdqmnwrx30$5$0$7$4$6(4/bWYqsmXrhp\
ekWXaiezwagteF1$_9/$X3$_t3$tB$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$t5$h2$B$1$1\
$C#0(1^#1(3$L#1(1(2$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^\
#1(3$L#1(1(2(2(2$e9$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^\
#1(3$L#1(1(2(2(2$h2$B$1$1$C#0(1^#1(3$L#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(\
3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2(3$cI#1(1#0(5^(2$~t3$tB$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B\
$1$1$C#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1\
$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1\
$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C#0(1^#1(3$L#1(1(2$oO$h2$B$1$1$C#0(1\
^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2(3$cI#1(1#0(5^(2$qU$t\
B$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B$\
1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B$\
1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C#\
0(1^#1(3$L#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(\
3$L#1(1(2(2(2(3$cI#1(1#0(5^(2$nJ$tB$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$t5$h2\
$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$\
C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$\
C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C#0(1^#1(3$L#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0\
(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2(3$cI#1(1#0(5^(2$gd1$h2$B$1$1$C#0(1^#0(3$L#0(1(2$g\
8$h2$B$1$1$C#0(1^#0(3$L#0(1(2$eA$B$1$1$C#0(1^#0(3$L#0(1(2(2$cI#0(1(3(2(2(2$Yu3$tB$h2$B$1$1$C#0(1^\
#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B$1$1$C#0(1^#1(3$L#\
1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B$1$1$C#0(1^#1(3$L#\
1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C#0(1^#1(3$L#1(1(2$\
oO$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2(3$c\
I#1(1#0(5^(2$nJ$tB$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3\
$L#1(1(2$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(\
2(2(2$e9$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(\
2(2(2$h2$B$1$1$C#0(1^#1(3$L#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$e\
A$B$1$1$C#0(1^#1(3$L#1(1(2(2(2(3$cI#1(1#0(5^(2$gd1$h2$B$1$1$C#0(1^#0(3$L#0(1(2$g8$h2$B$1$1$C#0(1^\
#0(3$L#0(1(2$eA$B$1$1$C#0(1^#0(3$L#0(1(2(2$cI#0(1(3(2(2$~i1$tB$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1\
$1$C#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C\
#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C\
#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C#0(1^#1(3$L#1(1(2$oO$h2$B$1$1$C#0(1^#\
1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2(3$cI#1(1#0(5^(2$qU$tB$\
h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B$1$\
1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B$1$\
1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C#0(\
1^#1(3$L#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$\
L#1(1(2(2(2(3$cI#1(1#0(5^(2$nJ$tB$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$t5$h2$B\
$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#\
0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#\
0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C#0(1^#1(3$L#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1\
^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2(3$cI#1(1#0(5^(2$gd1$h2$B$1$1$C#0(1^#0(3$L#0(1(2$g8$\
h2$B$1$1$C#0(1^#0(3$L#0(1(2$eA$B$1$1$C#0(1^#0(3$L#0(1(2(2$cI#0(1(3(2(2$jT$tB$h2$B$1$1$C#0(1^#0(3$\
L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2\
$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2\
$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C#0(1^#1(3$L#1(1(2$oO$h2\
$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2(3$cI#1(1\
#0(5^(2$mO$tB$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(\
1(2$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2\
$e9$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2\
$h2$B$1$1$C#0(1^#1(3$L#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1\
$1$C#0(1^#1(3$L#1(1(2(2(2(3$cI#1(1#0(5^(2(1$Xk1$tB$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(\
3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#\
1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#\
1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C#0(1^#1(3$L#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$L#1(1(2$\
g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2(3$cI#1(1#0(5^(2(1$X1$tB$h2$B$1$1$C\
#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B$1$1$C#0(1^#1\
(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B$1$1$C#0(1^#1\
(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C#0(1^#1(3$L#1\
(1(2$oO$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(\
2(3$cI#1(1#0(5^(2$cL$tB$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1\
^#1(3$L#1(1(2$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L\
#1(1(2(2(2$e9$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L\
#1(1(2(2(2$h2$B$1$1$C#0(1^#1(3$L#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(\
1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2(3$cI#1(1#0(5^(2$lA$tB$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#\
0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^\
#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^\
#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C#0(1^#1(3$L#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$L\
#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2(3$cI#1(1#0(5^(2$u9$tB$h2$B$\
1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B$1$1$C#0\
(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B$1$1$C#0\
(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C#0(1^#1(\
3$L#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1\
(2(2(2(3$cI#1(1#0(5^(2$nJ$tB$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$\
C#0(1^#1(3$L#1(1(2$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#\
1(3$L#1(1(2(2(2$e9$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#\
1(3$L#1(1(2(2(2$h2$B$1$1$C#0(1^#1(3$L#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3\
$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2(3$cI#1(1#0(5^(2$gd1$h2$B$1$1$C#0(1^#0(3$L#0(1(2$g8$h2$B$\
1$1$C#0(1^#0(3$L#0(1(2$eA$B$1$1$C#0(1^#0(3$L#0(1(2(2$cI#0(1(3(2(2(2(2$B$1$1$C#0(1^#0(3(3(4(3(4$gn\
1$tB$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h2\
$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h2\
$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$1\
$C#0(1^#1(3$L#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^\
#1(3$L#1(1(2(2(2(3$cI#1(1#0(5^(2$gd1$h2$B$1$1$C#0(1^#0(3$L#0(1(2$g8$h2$B$1$1$C#0(1^#0(3$L#0(1(2$e\
A$B$1$1$C#0(1^#0(3$L#0(1(2(2$cI#0(1(3$~i1$tB$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(\
1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$\
eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$\
eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C#0(1^#1(3$L#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$\
B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2(3$cI#1(1#0(5^(2$qU$tB$h2$B$1$1$C#0(1^#0(\
3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B$1$1$C#0(1^#1(3$L#1(1\
(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B$1$1$C#0(1^#1(3$L#1(1\
(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C#0(1^#1(3$L#1(1(2$oO$\
h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2(3$cI#1\
(1#0(5^(2$nJ$tB$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#\
1(1(2$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2\
(2$e9$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2\
(2$h2$B$1$1$C#0(1^#1(3$L#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B\
$1$1$C#0(1^#1(3$L#1(1(2(2(2(3$cI#1(1#0(5^(2$gd1$h2$B$1$1$C#0(1^#0(3$L#0(1(2$g8$h2$B$1$1$C#0(1^#0(\
3$L#0(1(2$eA$B$1$1$C#0(1^#0(3$L#0(1(2(2$cI#0(1(3(2(2$jT$tB$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C\
#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1\
^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1\
^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C#0(1^#1(3$L#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$\
L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2(3$cI#1(1#0(5^(2$mO$tB$h2$B\
$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B$1$1$C#\
0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B$1$1$C#\
0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C#0(1^#1\
(3$L#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(\
1(2(2(2(3$cI#1(1#0(5^(2(1$Xk1$tB$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$t5$h2$B$\
1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0\
(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0\
(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C#0(1^#1(3$L#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^\
#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2(3$cI#1(1#0(5^(2(1$X1$tB$h2$B$1$1$C#0(1^#0(3$L#0(1(2$\
h2$B$1$1$C#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B\
$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B\
$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C#0(1^#1(3$L#1(1(2$oO$h2$B$1$1$C\
#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2(3$cI#1(1#0(5^(2$\
cL$tB$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h\
2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h\
2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$\
1$C#0(1^#1(3$L#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1\
^#1(3$L#1(1(2(2(2(3$cI#1(1#0(5^(2$lA$tB$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$t\
5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$\
1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$\
1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C#0(1^#1(3$L#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1\
$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2(3$cI#1(1#0(5^(2$u9$tB$h2$B$1$1$C#0(1^#0(3$L#0\
(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8\
$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8\
$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2$B$1$1$C#0(1^#1(3$L#1(1(2$oO$h2$B$\
1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2(3$cI#1(1#0(\
5^(2$nJ$tB$h2$B$1$1$C#0(1^#0(3$L#0(1(2$h2$B$1$1$C#0(1^#0(3$L#0(1(2$t5$h2$B$1$1$C#0(1^#1(3$L#1(1(2\
$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$e9\
$cF$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$C#0(1^#1(3$L#1(1(2(2(2$h2\
$B$1$1$C#0(1^#1(3$L#1(1(2$oO$h2$B$1$1$C#0(1^#1(3$L#1(1(2$g8$h2$B$1$1$C#0(1^#1(3$L#1(1(2$eA$B$1$1$\
C#0(1^#1(3$L#1(1(2(2(2(3$cI#1(1#0(5^(2$gd1$h2$B$1$1$C#0(1^#0(3$L#0(1(2$g8$h2$B$1$1$C#0(1^#0(3$L#0\
(1(2$eA$B$1$1$C#0(1^#0(3$L#0(1(2(2$cI#0(1(3(2(2(2(2$B$1$1$C#0(1^#0(3(3(4(3(3(2/bWYW~WYudqmjmulieX\
xudeeiwXeZWjaWv38$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$0/$mX1#4#3#2#1#0(5/$lh1$~4#5#4#3#2(4(1/$~H#6#5#\
4#3#2#1(6/$X3$Wv2#7#6#5#4#3#2#1#0(8$wf1$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3$B$1$1$C#0(1^$~4#7#6#5#\
4(4(3$tW1$~4#7#6#5#4(4#1(2(6$bP#7#6#5#4#3#2#0(7$mH$n2#7#6#5#4#3#2(6$zR#7#6#5#4#3#2(6$yR#7#6#5#4#3\
#2(6$~4#7#6#5#4(4$hR#7#6#5#4#3#2$nB$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(7$a9$d4#7#6#5#4#3#\
2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(6(3(2/aWYW~WYuhiWkXnZmcWwbcm78$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$0/$m\
X1#4#3#2#1#0(5/$lh1$~4#5#4#3#2(4(1/$~H#6#5#4#3#2#1(6/$X3$Wv2#7#6#5#4#3#2#1#0(8$wf1$a1$1$1$1$_C$1$\
1$mD$1$kD$1$hA(2(2(3$B$1$1$C#0(1^$~4#7#6#5#4(4(3$tW1$~4#7#6#5#4(4#1(2(6$bP#7#6#5#4#3#2#0(7$mH$n2#\
7#6#5#4#3#2(6$zR#7#6#5#4#3#2(6$yR#7#6#5#4#3#2(6$~4#7#6#5#4(4$hR#7#6#5#4#3#2$nB$d4#7#6#5#4#3#2(6$s\
3$n2#7#6#5#4#3#2(6(1#0(3(7$a9$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(6(3(2/ZWYeejyYcqceyXWmsW\
my18$~2/$~3#0(1/$bB#1#0(2/$fL#2#1(2/$0/$mX1#4#3#2#1#0(5/$lh1$~4#5#4#3#2(4(1/$~H#6#5#4#3#2#1(6/$X3\
$Wv2#7#6#5#4#3#2#1#0(8$wf1$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3$B$1$1$C#0(1^$~4#7#6#5#4(4(3$tW1$~4#\
7#6#5#4(4#1(2(6$bP#7#6#5#4#3#2#0(7$mH$n2#7#6#5#4#3#2(6$zR#7#6#5#4#3#2(6$yR#7#6#5#4#3#2(6$~4#7#6#5\
#4(4$hR#7#6#5#4#3#2$nB$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(7$a9$d4#7#6#5#4#3#2(6$s3$n2#7#6\
#5#4#3#2(6(1#0(3(6(3(2/YWWYdWXrZeejmy10$5$0$7$4$6(4/aWYqkuWrnleWXrntWnyYYmcWwceq78$~2/$~3#0(1/$bB\
#1#0(2/$fL#2#1(2/$0/$mX1#4#3#2#1#0(5/$lh1$~4#5#4#3#2(4(1/$~H#6#5#4#3#2#1(6/$X3$Wv2#7#6#5#4#3#2#1#\
0(8$wf1$a1$1$1$1$_C$1$1$mD$1$kD$1$hA(2(2(3$B$1$1$C#0(1^$~4#7#6#5#4(4(3$tW1$~4#7#6#5#4(4#1(2(6$bP#\
7#6#5#4#3#2#0(7$mH$n2#7#6#5#4#3#2(6$zR#7#6#5#4#3#2(6$yR#7#6#5#4#3#2(6$~4#7#6#5#4(4$hR#7#6#5#4#3#2\
$nB$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(7$a9$d4#7#6#5#4#3#2(6$s3$n2#7#6#5#4#3#2(6(1#0(3(6(\
3(2/ZWYW~mWuZWWjYZu30$5$0$7$4$6(4/bWYW~WYujiW_YdmleiXnfdWjWqlmWF0$5$0$7$4$6(4/ZWYW~WXpZelmuWepmWV\
1$_9/$g2$h2$B$1$1$C#0(1^#0(3$a2#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0\
(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1\
(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2\
(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$\
a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0\
(3$a2#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$iF$B$1$1$C#0(1^#0(3$a2#0(1(2(2$zC$f1$B$1$1$C#0(1^#0\
(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(\
3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5(6$uH$B$1$1$C#0\
(1^#0(3$a2#0(1(2(3/bWWYtmXagZtXXZiZlXZrZccuwudeeiwXeZeiweWo71$_9/$g2$h2$B$1$1$C#0(1^#0(3$a2#0(1(2\
$~E$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2$w\
A$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3\
$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1\
(2(5$hD$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(\
1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$\
a2#0(1(2$iF$B$1$1$C#0(1^#0(3$a2#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2\
#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1\
(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$a2#0(1(2(3/YWWYdWXrbaezmnXscF\
1$_9/$g2$h2$B$1$1$C#0(1^#0(3$a2#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0\
(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1\
(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2\
(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$\
a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0\
(3$a2#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$iF$B$1$1$C#0(1^#0(3$a2#0(1(2(2$zC$f1$B$1$1$C#0(1^#0\
(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(\
3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5(6$uH$B$1$1$C#0\
(1^#0(3$a2#0(1(2(3/YWYwkmwWYwkuwuXakmWXjhejxXv31$_9/$g2$h2$B$1$1$C#0(1^#0(3$a2#0(1(2$~E$f1$B$1$1$\
C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2$wA$f1$B$1$1$C#\
0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0\
(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$hD$f1$B$\
1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$\
C#0(1^#0(3$a2#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$iF$B\
$1$1$C#0(1^#0(3$a2#0(1(2(2$zC$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$\
B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u\
4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5(6$uH$B$1$1$C#0(1^#0(3$a2#0(1(2(3/YWYYlmmsbqceXrndWmuqbeeexZgxkeU\
1$_9/$g2$h2$B$1$1$C#0(1^#0(3$a2#0(1(2$~E$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0\
(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2$wA$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1\
(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2\
(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5$hD$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$\
a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0\
(3$a2#0(1(2(5$gF$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$iF$B$1$1$C#0(1^#0(3$a2#0(1(2(2$zC$f1$B$1$1$C#0(1^#0\
(3$a2#0(1(2$a3$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$s2$f1$B$1$1$C#0(1^#0(3$a2#0(1(2$Z3$z2$B$1$1$C#0(1^#0(\
3$a2#0(1(2$_2$B$1$1$C#0(1^#0(3$a2#0(1(2(2(2(2$g3$u4$w4$B$1$1$C#0(1^#0(3$a2#0(1(2(5(6$uH$B$1$1$C#0\
(1^#0(3$a2#0(1(2(3/YWYYdWXrZaqjXrXgejU0$5$0$7$4$6(4/aWYe~WXuheekXXYpcWwcgu70$5$0$7$4$6(4/bWYac_Xa\
gdakYcghWkXcgdunwnfZmnwqfuezZnv30$5$0$7$4$6(4/bWYeejyXeW~WZubakWwWgqkiwdgqsXU0$5$0$7$4$6(4/bWYWtm\
XuhmW_XdmlmWwXYpcmuqnyeF0$5$0$7$4$6(4/XWWYdmWWXosemrft70$5$0$7$4$6(4/ZWYatmmubmWkXXeZeiwbYs73$~2/\
$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/YWWcejxWu33$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/cWYq\
smXrhZWnwYgqkjxWaqkmXrhZmmwagqkjxy10$5$0$7$4$6(4/aWYqsmwWYqckYXaqc_WWeqczYaghumwy10$5$0$7$4$6(4/a\
WXetmXvbqekmaqlmmwYYqczWWgpkXYrjyezU3$~2/$~3#0(1/$bB#1#0(2/$g2#2#1$nD#2#1#0(3(3/aWYqsmXrjlmmwXWqs\
zuy10$5$0$7$4$6(4/ZWYW~WXvXomkXnZmcWwWdu70$5$0$7$4$6(4/aWacejxYcmkkWXcmWjnYgpkF0$5$0$7$4$6(4/dWYa\
~WXufqmnwuX_m_admlfYybeaczXqbaezuqXifzuqjiXpwz10$5$0$7$4$6(4/cWYeejwXdmkzWXdmcXwrhqczmZeZeWXbetcz\
wXeqknwqv30$5$0$7$4$6(4/XZZckjnWgdqjwYbYmzwqXo70$5$0$7$4$6(4/XXXa~eWrdo_uuXgZiF0$5$0$7$4$6(4/bWYe\
ejyXeatXnbglWnwqpheyWqXm_nncgt70$5$0$7$4$6(4/ZXXatmmvZWWznnbqcnXqfpmeXrjt70$5$0$7$4$6(4/aWYeWzyZY\
cluYvbaWjWqduqnwsdcsnwaawejxqx30$5$0$7$4$6(4/aWYctWrpviuiXrndanyacusnyWZwmzmcitkkYZYpseXrfdWjWqX~\
u~lYtmnncdchejwgdlvnvYgZfF0$5$0$7$4$6(4/XXXadWWrXciWxXZukzU0$5$0$7$4$6(4/aWYctWrpviuiXrndanyceiWz\
yWZwmzmcitkkYZehqmwqZmcWwmny~lippttWXdchejweqkkpZpbqkF0$5$0$7$4$6(4/XWaksmwaXqcF0$g2$3$q3$p3(3/cW\
YeejyagqsWZrhqc_XdiqkzXagZtmuXeZWjZdglWF0$g2$3$q3$p3(3/bWYqcWXrnhWnYrndWWXrZpsmYcgtsWYrv30$g2$3$q\
3$p3(3/aWYqcWXrndWnwXcqc_WnXmsmYrbiejU0$g2$3$q3$p3(3/aWYeejwndqcmXrZlemwYgxcF0$g2$3$q3$p3(3/aWYde\
zWYglezuqXaezuXaq_mwsv30$g2$3$q3$p3(3/ZWWYtmXrXkejyXYZWzXaghWF0$5$0$7$4$6(4/YXf_cmyXagezyYZqseWrf\
dquxqXoymwz10$5$0$7$4$6(4/ZWYakkmYqZaXzYYmcWwZgq70$5$0$7$4$6(4/YXZZemuqrZemuYedqF0$5$0$7$4$6(4/YX\
ZZeWwwXaeiXnfdqF0$5$0$7$4$6(4/bWYeejyagukmyXWmkXZZeqczU0$5$0$7$4$6(4/cWYW~WYbiZ~mZvhie_XYYpkWwWe~\
WYxfw30$5$0$7$4$6(4/XWXedfWrXoimwz10$5$0$7$4$6(4/YWfYezyWbelmmYlZejwWdeyjoYgpsF0$5$0$7$4$6(4/ZWfY\
ezyYa_cvWrfle_WWelmuxaw30$5$0$7$4$6(4/ZWYeyjoYgxskmadqk_WWehuWntx30$5$0$7$4$6(4/XaXq_eWrXmcF0$5$0\
$7$4$6(4/aWa_cvWrfhe_Xaamk_WWehmuxbckejxz10$5$0$7$4$6(4/aWYeyjoYgxskYXcmk_WWetueYrflmuxz10$5$0$7$\
4$6(4/aWYeumwsnZeWXZeqsjU0$5$0$7$4$6(4/dWYWtmXacsejxrnpeeqcg~ejxegtcnYZjqszwvbakmuqXmknmelqcowshd\
fzXz10$5$0$7$4$6(4/bWYeWzyWfadfYrnoejXrjqkkXXgdWmwqjaawYrlqszXrhxWnnbgxkzU0$5$0$7$4$6(4/YWa_kmyYX\
qkWnYgt70$5$0$7$4$6(4/ZaXqkmwaXqseXrhddWoXghejqXglezU0$5$0$7$4$6(4/aWYa~WYvZcsmycYc~WXqZmcWwcgusu\
U0$5$0$7$4$6(4/cWYqsmXrfpenwubcmmwZeqczwbamWzwsZimjXaitcknXgdcWwca_ezXbexkjXaileXxrv30$5$0$7$4$6(\
4/bWYmsWyWeqcmYrfhiWYrbqejwrdmeXwrjdmWxagukjU0$5$0$7$4$6(4/gWYeqmwZemszwubeymwagmszwckucnYshZlYpg\
gddZnvXkfkbhipf_dnpenzykYpfZxvtmnzevnyWjncgpkXYrfdquxZaqkjwXb_kWWrhpkYsngt70$5$0$7$4$6(4/gWYeqmwZ\
emszwnnhmuXrfqWjxrjymjYbitc_acrqkkcYpZyoygsucpyfqu_pykYpfZxvZb_YcspZvnuqbwejwbeqczmYllmmwrfdquxXW\
qkjwfucgzU0$5$0$7$4$6(4/bWucezyXcmejyaiWtmWnfZmnwnf~mnwifqkF0$5$0$7$4$6(4/dWacejXZexsknbgxuXwsZal\
WWqbwezZeexsuXrfqWjx_10$5$0$7$4$6(4/cWYmseXrjdsuXrfqWjxwZqe_XdodquxYgdquxXgpkentXqczYcy30$5$0$7$4\
$6(4/cYXqkWXqjhymwagmsjzZia~WZvZgyjXrZgyzWrfdquxWgp_WZ_10$5$0$7$4$6(4/YWacejyXb_cmwnbaientjZizmYl\
dejwz10$5$0$7$4$6(4/ZWYe~mWuZWWjYZw30$5$0$7$4$6(4/aWYusmXrZwc_WYiZi_WnXmcnYrZs70$5$0$7$4$6(4/jWYe\
mzyaYaiXZrj~ejwbiqcowqphnnwZiyezbiitcjyfyyXzyeoqkuyiWznjdqpZqobrpxeXwaYp_WXrfdWmwqpiozdhglXpwpgxs\
jfgit70$5$0$7$4$6(4/bWYisWXrphuiXZghuiXachezyZchenvYgxuiXubaWjWqdyuiXz10$5$0$7$4$6(4/ZWYismyWcism\
wZchemwZchmmvYgt70$5$0$7$4$6(4/aWYW~mWagZlmXrhqknwnXmezuqZqejYrZpcmXrhqkiwZchenvYgpuiXy10$5$0$7$4\
$6(4/ZWYeejyYcqcuXrndWWwYWo70$5$0$7$4$6(4/cWYemjyYeWdXZujyW_XfgheowqZafzuqXafjwaoqcuarv30$5$0$7$4\
$6(4/ZWYeejyWYhumwXZqkF0$5$0$7$4$6(4/aWchemvYehuiXsdisWxYlhuiXZchWjWpbukmvYihyzuy10$5$0$7$4$6(4/g\
WYeWzvYYisWwYbqkWXqhpsuWYet_WYqhpkXwYZeWzwcgpsuWYet_nwqfdmWwpbauiXsbgezWYetcjnXamkjZdetcjqeomkjwW\
gmsuWpbqcgafetsjwYZeWzwZgpsuWYetcnwqfxcuU0$5$0$7$4$6(4/dWYWtmXXhZlXZujumnwvjWfkbhmlnnycgmcnuqdmsW\
wXYpcWwjqismU0$5$0$7$4$6(4/XXXadWWWgpkmWXgt70$5$0$7$4$6(4/XWchWuvYmZeewXcheuU0$5$0$7$4$6(4/XWcheu\
vYmZemvYYs70$5$0$7$4$6(4/cWYmsWzXamcXzbiWlXaudeWzWqXmcnYqfqWjweomsF0$g2$3$q3$p3(3/ZWYqkuWrnZumWYg\
p_WXqv30$g2$3$q3$p3(3/ZWYqkuuXgZdmXXaqczXYip70$g2$3$q3$p3(3/ZWYackXXndWnwWeqkiwYeqkuuagp70$5$0$7$\
4$6(4/dWYW~WYbeZteYrdW~WafeZ~muYbqkiwXeZWzZee~WYwqpeXjU0$g2$3$q3$p3(3/bWYeezXqnhumwbcqc_WWehmXYrh\
mcF0$5$0$7$4$6(4/cWYeWzyYeatXXunyW_XYedWjWqpuuXwz12$~2/$~3#0(1/$X3#1$c3#1#0(2(2/eWYW~WYudmW_Zemdn\
YyioWlYcujqWjYqdacjXnfdeiwWe~mZU0$U/aWYadmXqZocnWqdmWjXq~70$U/ZYXqkewXehWkWYacezmqflWF0$5$h1$c5$q\
5$r5(4/aWYYtmmuZomzmbiZtmuXeZWjYbilmXxy10$5$h1$c5$q5$r5(4/YWYYtmmuZWeiwXdukeXsv30$5$h1$c5$q5$r5(4\
/YWWYtWmuZWeiwXdukeXsv30$5$h1$c5$q5$r5(4/aWWYtWmuXomjmbiZtmuXeZWjYbilmXxy10$5$h1$c5$q5$r5(4/YWYYt\
mmuZWeiwWduceXsv30$5$h1$c5$q5$r5(4/YWWYtWmuZWeiwWduceXsv30$U/bWeYtmXuhuWkYZo~mXyacacjXnfdWjWqZokY\
oz10$U/XWascmzWYYsWqlkZezmmbWzpxXgpkeuYm_vjwWXw70$U/ambWWaWrXhWoXXam_WwrpdaiXWmycmwmZyaiXWYysmwqX\
dufuYWauzXrfZkmpmbWemxagpkewYZqsmXqfmkF0$U/YWWhWWeXgddfWrZosuWXetcyXWWammwz10$U/ZWYeWjXqphamwXfhi\
mwYbiuWwqht70$U/cYXqsuWYamczwvbgezWaetWzyYfmWzwmdWWmWdgdtmWqXmkewZcm_WZqlmcyXWWaWowqx30$U/bWWmcmW\
qbmcyXWWaumwqpZ_WWWYqWXwrXlWWWXYqk_WWedajXmdWWmWcgpcyXWWammwZepWzU0$5$0$7$4$6(4/bWYeuWwrjhuWwXZus\
mwaexcjYWYcmzXrfxcjmy10$5$h1$c5$q5$r5(4/XXXWeew_10$5$0$7$4$6(4/aWYeejyYcqkeYrrdWWwYgu70$5$0$7$4$6\
(4/ZWYe~mmvXgekXXWqczYZgdanw_10$5$0$7$4$6(4/aWYqsmyaYWlWWZgpknXrfq70$5$0$7$4$6(4/aWYqsmyYeWlWWYgd\
cjXbgpeF0$5$0$7$4$6(4/bWYWtmXagddXZrfqejyYYmcmuqdqunwz10$5$0$7$4$6(4/bWYusWyaYemjyXiqkiWcgdcjZagx\
enwy10$5$0$7$4$6(4/ZWYeduXvfeekXXeZWjmay30$5$0$7$4$6(4/fWYqsmXrfqezwvdqejYcgt_XarphnmXrpheWwWelfY\
"

end ShortFLT.Calc
