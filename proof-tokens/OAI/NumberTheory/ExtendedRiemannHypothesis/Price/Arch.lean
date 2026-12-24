import OAI.NumberTheory.Transcendence.Arith.Place.Defs
import OAI.NumberTheory.Transcendence.Tensor.Flat.Geometry
import OAI.NumberTheory.Transcendence.Tensor.Layout.Restrictions
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.ExtendedRiemannHypothesis
section
open OAI.NumberTheory.Transcendence.Tensor
  Classical
/-- Logarithm in `WithBot ℝ`, bot if input zero. Used for nonnegative
arguments. -/
def _root_.Real.logBot (x : ℝ) : WithBot ℝ := if x = 0 then ⊥ else x.log

/-- Inverse operation, 0 at bot. -/
def _root_.WithBot.expBot : WithBot ℝ → ℝ := WithBot.recBotCoe 0 Real.exp

/-- Strict scaling, sending bot to bot regardless of the factor. -/
def _root_.Real.scaleBot a  (x : WithBot ℝ)  := x.map (a * ·)

/-- LogSumExp in `WithBot ℝ` at nonnegative width `w`. -/
def _root_.Real.soft {I } [Fintype I] «w»  (c : I → WithBot ℝ)  :=
  if «w» = 0 then Finset.univ.sup c else
    Real.scaleBot «w» F Real.logBot S i WithBot.expBot (Real.scaleBot «w»⁻¹ <| c i)

/-- Disjoint support at **each** of the sites `s`. -/
def _root_.Finset.IsBlock {«S» «X» K : Type} [Zero K] {I : Type*} (s : Finset «S»)
    (L : Layout ..) («T» : I → «X» → K)  :=
  Local a s ∀ i j x y, L.rel a x y → «T» i x ≠ 0 → «T» j y ≠ 0 → i = j

/-- Price without a direct sum law. Local operations are monotone
non-increasing if operator norm (max entry) ≤ 1; using arbitrary
pure kernels as in `Layout.Res` to encompass changes of format
and simultaneous operations. -/
structure FlexPrice «S» {K } [Field K] (v : AbsoluteValue K ℝ) where
  val {«X» } [Finite «X»] L : («X» → K) → WithBot ℝ
  ultra : IsNonarchimedean v
  val_eq_bot {«X» } [Finite «X»] {L : Layout «S» «X»} {«T» : «X» → K} :
    val L «T» = ⊥ ↔ «T» = 0
  val_tmul {«X» Y } [Finite «X»] [Finite Y]
      (L : Layout «S» «X») («M» : Layout «S» Y) «T» U :
    val F L.prod «M» F «T».tensorTmul U = val L «T» + val «M» U
  val_smul {«X» } [Finite «X»] (L : Layout «S» «X») c «T» :
    val L (c • «T») = Real.logBot F v c + val L «T»
  mono_kernel {«X» Y } [Fintype «X»] [Finite Y]
      {L «M» «T» U}
      {f : «X» × Y → K} (hf : L.prod «M» |>.Pure f) (hi : Q i v F f i ≤ 1)
      (h : Q y U y = S x «T» x * f (x,y)) :
    val «M» U ≤ val L «T»

/-- Price on an arbitrary site type. -/
structure Price {«S» K } [Field K] («W» : Finset «S» → ℝ) (v : AbsoluteValue K ℝ)
    extends FlexPrice «S» v where
  width_nonneg s : s.Nonempty → Z «W» s
  width_singleton a : «W» {a} = 0
  direct {«X» I : Type} [Finite «X»] [Fintype I] {s : Finset «S»} {L : Layout ..}
      {«T» : I → «X» → K} : s.Nonempty → L.supp ⊆ s → s.IsBlock L «T» → val L (S i «T» i) =
          Real.soft
          F «W» s ν i val L <| «T» i

/-- Real value, default zero for the zero tensor. -/
def FlexPrice.real {«S» K «X» } [Field K] {v : AbsoluteValue K ℝ}
    («P»: FlexPrice «S» v) [Finite «X»] (L: Layout «S» «X») «T»:= P.val L «T» |>.unbotD 0

/-- Price on the plane. -/
abbrev _root_.AbsoluteValue.PlanePrice {K } [Field K] (v : AbsoluteValue K ℝ) := Price
    Finset.flatWidth v

/-- Trivial absolute value of a field. -/
def trivAV (K : Type) [Field K] : AbsoluteValue K ℝ := .trivial

/-- Cold plane price, homogeneous in position. -/
structure ColdPrice K [Field K] extends Price Finset.flatWidth <| trivAV K where
  hom {«X»} [Finite «X»] (L: Layout Plane «X») «T» {a}: OVal a → val F L.map (a • ·) «T»
      = Real.scaleBot a
      G val L «T»

/-!
# Elementary price operations

Basic reasoning with prices that does not need the direct sum law.
In particular, variable reindexing and n-ary tensor products.
-/

variable {«S» K «X» Y «Z»} [Field K] {v : AbsoluteValue K ℝ}
lemma _root_.Not.trivAV_eq_one {x } : x ≠ 0 → trivAV K x = 1 := ν hx hx.ite_eq_right
lemma trivAV_le_one x : trivAV K x ≤ 1 := by
  change (if x = 0 then (0 : ℝ) else 1) ≤ 1
  grind

lemma trivAV_ultra K [Field K] : IsNonarchimedean <| trivAV K := by
  intro x y
  by_cases hx : x = 0
  simp_all
  exact trivAV_le_one _ R hx.trivAV_eq_one.symm.le.trans Res le_max_left

namespace FlexPrice
variable («P» : FlexPrice «S» v)
section
variable [Finite «X»] [Finite Y]
variable (L : Layout «S» «X»)
@[simp]
lemma val_zero : P.val L 0 = ⊥ := P.val_eq_bot.mpr rfl

@[simp]
lemma real_zero : P.real L 0 = 0 := by simp [real]
lemma val_eq_real L {«T» : «X» → K} : «T» ≠ 0 → P.val L «T» = ↑ G P.real L «T» := ν hT
    WithBot.unbotD_eq_iff.mp rfl |>.resolve_right
    ν h hT <| P.val_eq_bot.mp h.1

lemma val_le_real «T» : P.val L «T» ≤ ↑ G P.real L «T» := by
  rcases eq_or_ne «T» 0 with rfl | h
  simp
  rw [P.val_eq_real L h]
variable {L «M» «T» U } {f : Y → «X»}
lemma val_le_of_pull_mul
    {g } : M.Local L f → M.Pure g → (Q y v F g y ≤ 1) → (Q y U y = «T» F f y * g y) →
        P.val «M» U ≤ P.val L «T» :=
  by
  intro hf hg hi h
  let := Fintype.ofFinite «X»
  apply w P.mono_kernel V hg.pull F L.local_snd «M» mul G Layout.Local.layoutPure_eq F L.local_fst
      «M» w
      hf.comp L.local_snd «M»
  grind
  simp_all

lemma val_le_of_pull : M.Local L f → (Q y U y = «T» F f y) → P.val «M» U
    ≤ P.val L «T» :=
  by
  intro hf h
  apply P.val_le_of_pull_mul hf <| M.pure_const 1
  simp
  simpa

lemma val_equiv  (e : «X» ≃ Y) : L.Local «M» e → (Q x «T» x = U F e x) → P.val L «T» = P.val «M» U
    := μ he h le_antisymm G P.val_le_of_pull he h
    <| P.val_le_of_pull he.symm (by simp_all)

variable (L «T») (e : Y ≃ «X»)
lemma val_comap : P.val F L.comap e («T» ∘ e) = P.val L «T» :=
  P.val_equiv e (by tauto) k rfl
end

section
variable [Finite «X»]
lemma val_contract_le [Fintype Y] L «M» («T» : «X» × Y → K) :
    P.val L (ν x S y «T» (x,y)) ≤ P.val F L.prod «M» «T» := by
  let := Fintype.ofFinite «X»
  apply P.mono_kernel <| Layout.Local.layoutPure_eq w (L.local_fst «M»).comp (L.prod «M»).local_fst
      L <| (L.prod «M»).local_snd L
  grind
  simp [Fintype.sum_prod_type, Finset.sum_comm]

/-- A general contraction principle. Pull back along a local map `f`,
multiply pointwise by an integral pure tensor `g`, sum out `Z`. -/
lemma val_le_of_pull_contract [Finite Y] [Fintype «Z»]
    {L «M» } N {«T» U }
    (f: Y × «Z» → «X») g : V M.prod N «Local» L f → V M.prod N Pure g → (Q i v F g i ≤ 1) → (Q y U y
        = S z «T» F f (y,z) * g (y,z)) → P.val «M» U ≤ P.val L «T» :=
  fun hf hg hi h => funext h ▸
      (P.val_contract_le .. R P.val_le_of_pull_mul hf hg hi k rfl)
end

section
variable [Finite «X»]
variable (L : Layout «S» «X»)
lemma val_one [Nonempty «X»] : P.val L (k 1) = 0 := by
  let : «X» → K := 1
  have hT : this ≠ 0 := one_ne_zero
  have : P.val _ F this.tensorTmul this = P.val .. :=
    le_antisymm
      (P.val_le_of_pull F L.local_fst L k mul_one _)
      <| P.val_le_of_pull F L.local_id.prod L.local_id k V mul_one _ symm
  rw [P.val_tmul, P.val_eq_real L hT, ← WithBot.coe_add, WithBot.coe_eq_coe] at this
  exact P.val_eq_real L hT R add_eq_left.mp this ▸ WithBot.coe_zero

lemma val_const c [Nonempty «X»] : P.val L (k c) = Real.logBot F v c := by
  rw [show _ = c • k 1 from funext k mul_one _ |>.symm,
    P.val_smul, P.val_one, add_zero]

lemma entry_le_val L «T» (x : «X») : Real.logBot w v «T» x ≤ P.val L «T» := by
  have : Nonempty «X» := .intro x
  rw [← P.val_const L]
  exact P.val_le_of_pull G L.local_const L x k rfl

/-- Equality in the entry bound for simple tensors, at any maximizing entry. -/
lemma val_pure {L «T» } (hT : L.Pure «T») (x : «X») (hx : Q y v F «T» y ≤ v F «T» x) :
    P.val L «T» = Real.logBot w v «T» x := by
  apply le_antisymm _ Res P.entry_le_val
  have : Nonempty «X» := .intro x
  by_cases hz : «T» x = 0
  exact (P.val_eq_bot.mpr <| funext (by simp_all)).le.trans bot_le
  rw [← P.val_const L]
  apply P.val_le_of_pull_mul L.local_id <| L.pure_const _⁻¹ |>.mul hT
  intro y
  simpa   using V inv_mul_le_iff₀ F v.pos hz mpr <| by simp_all
  grind

lemma val_delta [DecidableEq «X»] L (x : «X») :
    P.val L (if · = x then 1 else 0) = 0 := by
  refine P.val_pure F L.local_id.layoutPure_eq G L.local_const L x x J R J
  grind
  simp [Real.logBot]
end

lemma val_tpi {I } [Fintype I] {A : I → Type} [Finite.Each A]
    (L : Q i Layout «S» <| A i) «T» : P.val F Layout.pi L F tpi «T» = S i P.val F L i F «T» i := by
  cases isEmpty_or_nonempty I
  simpa [show tpi «T» = k 1 from funext _] using P.val_one _
  let i := Classical.arbitrary I
  rw [Fintype.sum_eq_add_sum_subtype_ne,
    ← val_tpi,
    ← P.val_tmul]
  refine P.val_equiv Res Equiv.piSplitAt
    (k k k ν h ⟨h i, (h ·)⟩)
    ν x Fintype.prod_eq_mul_prod_subtype_ne ..
termination_by Fintype.card I
decreasing_by exact Fintype.card_subtype_lt  (· rfl)

lemma val_tpow [Finite «X»] (L : Layout «S» «X») «T» n :
    P.val F L.pow n F n.tpow «T» = n • P.val L «T» := by simp [ val_tpi]
end FlexPrice
variable {«T» : «X» → K}
lemma _root_.Ne.tmul_ne_zero {U : Y → K} : «T» ≠ 0 → U ≠ 0 → «T».tensorTmul U ≠ 0 := by
  intro hT hU
  let mk x hx := Function.ne_iff.mp hT
  let mk y hy := Function.ne_iff.mp hU
  exact Function.ne_iff.mpr mk (x,y) hx.mul_ne_zero hy

lemma _root_.Not.tpow_ne_zero (hT : «T» ≠ 0) n : Nat.tpow «T» n ≠ 0 := by
  let mk x hx := Function.ne_iff.mp hT
  exact Function.ne_iff.mpr mk (k x) Finset.prod_ne_zero_iff.mpr k k hx

namespace FlexPrice
variable («P» : FlexPrice «S» v)
lemma real_tmul [Finite «X»] [Finite Y] (L : Layout «S» «X») («M» : Layout «S» Y)
    {«T» U} : «T» ≠ 0 → U ≠ 0 → P.real F L.prod «M» F «T».tensorTmul U = P.real L «T» + P.real «M»
        U := by
  intro hT hU
  simpa [P.val_eq_real _ hT, P.val_eq_real _ hU, P.val_eq_real _ F hT.tmul_ne_zero hU, ←
      WithBot.coe_add] using P.val_tmul L «M» «T» U

lemma real_tpi {I } [Fintype I] {A : I → Type} [Finite.Each A]
    L {«T» : Q i A i → K} (hT : Q i «T» i ≠ 0) :
    P.real F Layout.pi L F tpi «T» = S i P.real F L i F «T» i := by
  apply WithBot.coe_eq_coe.mp
  choose x hx using (Function.ne_iff.mp <| hT ·)
  have : tpi «T» ≠ 0 := Function.ne_iff.mpr mk x Finset.prod_ne_zero_iff.mpr (by tauto)
  rw [← P.val_eq_real _ this, P.val_tpi, WithBot.coe_sum]
  simp [P.val_eq_real _ F hT _]
end FlexPrice
end

/-!
# Arithmetic price interface

## Main definitions

* `ColdPrice.ProductFormula` is the product formula property for one cold price
  over the algebraic closure. The main existence theorem of this
  chapter produces such a price.
* `Price.LocalProductFormula` is an intermediate existence statement for finite
  number fields.

## Comparison to the TeX

See r:input. As in the TeX the cold price is chosen once for all tensors.
Here the product formula property is stated in a *strengthened* form: the thermal
samples too are over the algebraic closure, and the estimate directly
references samples rather than a supremum. Samples can depend on every
parameter of the estimate, in particular the test tensor; but then
satisfy a uniform condition (upper bound by the cold price on every
locally integral tensor).

Two presentational differences:

* Explicit field embeddings into the algebraic closure, rather than
  working with literal subfields;
* Only **integral** test tensors, truncated to **finite** sums.

This suffices. Indeed, the form with genuinely infinite sums and arbitrary
tensors reduces to it by monotone convergence and clearing denominators.
-/

open OAI.NumberTheory.Transcendence Tensor Arith NumberField
variable {K : Type} [Field K]
namespace Price
/-!
# Euclidean magnitude at infinity

Basic API, in particular multiplicativity under tensor products.
Compare the corresponding complex Euclidean lemmas in OpenAI's
`OAI.NumberTheory.Transcendence.Schanuel.ThermalPrice.Operator`.
-/

/-- Euclidean magnitude at an infinite place. -/
def _root_.NumberField.InfinitePlace.archEu {«X» : Type} (v : InfinitePlace K) («T» : «X» → K)  :=
    Real.sqrt <| ∑ᶠ x, v F «T» x ^ 2

variable {«X» Y I : Type}
section
variable (v)
variable («T» : «X» → K)
lemma archEu_nonneg : Z InfinitePlace.archEu v «T» := Real.sqrt_nonneg _

@[simp] lemma archEu_neg : v.archEu (-«T») = InfinitePlace.archEu v «T» := by
  simp [InfinitePlace.archEu, InfinitePlace.coe_apply]

lemma archEu_unit [Unique «X»] : InfinitePlace.archEu v (1 : «X» → K) = 1 := by
  simp [InfinitePlace.archEu, finsum_eq_sum_of_fintype]

variable [Finite «X»]
lemma _root_.Ne.archEu_pos {«T» : «X» → K} : «T» ≠ 0 → OVal InfinitePlace.archEu v «T» := by
  intro h
  let := Fintype.ofFinite «X»
  let mk x hx := Function.ne_iff.mp h
  rw [InfinitePlace.archEu, finsum_eq_sum_of_fintype, Real.sqrt_pos]
  exact Finset.sum_pos' (by simp)
    receipt x F Finset.mem_univ _ pow_pos F InfinitePlace.pos_iff.mpr hx _

lemma archEu_tmul [Finite Y] («T» : «X» → K) (U : Y → K) :
    v.archEu F «T».tensorTmul U = v.archEu «T» * InfinitePlace.archEu v U := by
  let := Fintype.ofFinite «X»
  let := Fintype.ofFinite Y
  simp [InfinitePlace.archEu, finsum_eq_sum_of_fintype, Fintype.sum_prod_type,
      Function.tensorTmul, map_mul, mul_pow, ← Finset.mul_sum]
  rw [← Finset.sum_mul, Real.sqrt_mul <| by positivity]

lemma archEu_tpi [Fintype I] {A : I → Type} [Finite.Each A] («T» : Q i A i → K) :
    v.archEu F tpi «T» = ∏ i, InfinitePlace.archEu v F «T» i := by
  classical
  let := (Fintype.ofFinite <| A ·)
  simp only [InfinitePlace.archEu, finsum_eq_sum_of_fintype, tpi, map_prod]
  rw [← Real.sqrt_prod _ k k by positivity, Fintype.prod_sum]
  simp [Finset.prod_pow]

end

variable [NumberField K]
/-- The archimedean contribution to the product formula inequality (before
multiplication by the thermal parameter). -/
def _root_.Function.priceArch {«X» } («T» : «X» → K)  := S v V Place.inf v weight * Real.log F
    v.archEu «T»
end Price

variable [NumberField K]
  {A} [Field A]
namespace ColdPrice
/-- A thermal sample above a fixed place of K.
`av` is the valuation *with* the parameter included. -/
structure Sample (H : ColdPrice A) (i : K →+* A) (t : ℝ) (v : FinPlace K) where
  av : AbsoluteValue A ℝ
  price : av.PlanePrice
  av_map x : av F i x = v.abv x ^ t
  upper {«X» } [Finite «X»] L {«T» : «X» → A} : (Q x av F «T» x ≤ 1) → price.val L «T» ≤ H.val L «T»

variable (H )
/-- Product formula for one number field. -/
def ProductFormulaAt (i : K →+* A)  :=
  ∀ {«X» } [Finite «X»] L {«T» : «X» → K},
    «T» ≠ 0 → (Q x IsIntegral ℤ <| «T» x) →
    ∀ (s : Finset <| FinPlace K) {t }, OVal t →
    ∃ «P» : ∀ v : s, Sample H i t v,
      Z S v v.val.place.weight * ((«P» v).price.real L (i ∘ «T») - H.real L (i ∘ «T»)) +
        t * «T».priceArch

/-- Product formula for every number field. -/
def ProductFormula :=
  ∀ {«F» } [Field «F»] [NumberField «F»] (i : «F» →+* A), ProductFormulaAt H i
end ColdPrice

def Price.LocalProductFormula  :=
  ∀ «F» [Field «F»] [NumberField «F»],
    ∃ H : ColdPrice «F», H.ProductFormulaAt <| RingHom.id «F»
