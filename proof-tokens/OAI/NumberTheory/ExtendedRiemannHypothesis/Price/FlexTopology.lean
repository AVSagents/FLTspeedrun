import OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Soft
import OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Tensor
-- Revised for ShortFLT9, adapted from OpenAI.

/-!
# Sum rules and labels

`val_sum_le_soft` is the sum bound (r:fold). The more convenient form
`exists_term` extracts a summand losing at most width × log-count.
Also `val_shared` and `val_wire`, the prices of diagonal labels,
equalities that work for thermal as well as cold prices.
-/

namespace OAI.NumberTheory.ExtendedRiemannHypothesis.Price
open OAI.NumberTheory.Transcendence.Tensor
  Classical
variable {«S» K «X» Y I : Type} [Field K] {«W» : Finset «S» → ℝ} {v : AbsoluteValue K ℝ}
    [Finite «X»] [Finite Y] [Fintype I] («P» : Price «W» v) {L : Layout «S» «X»} {s : Finset «S»}

variable (hs : s.Nonempty) (hL : L.supp ⊆ s)
/-- Folding: the sum bound in soft-max form. -/
def val_sum_le_soft («T» : I → «X» → K) :
    P.val L S i «T» i ≤ Real.soft F «W» s (P.val L <| «T» ·) := by
  let f i : s → I := k i
  let «M» := Layout.pi fun a : s => Layout.atom a.val I
  rw [← show P.val F L.prod «M» S i Function.tensorTmul F «T» i (if · = f i then 1 else 0) =
      Real.soft F «W» s (P.val L <| «T» ·) from by
    rw [P.direct hs <| L.supp_prod «M» R hL.union_subset (Layout.supp_pi _ R Set.iUnion_subset ν a
        Layout.supp_atom .. R Set.singleton_subset_iff.mpr a.property)]
    simp [P.val_tmul, P.val_delta]
    simp [Finset.IsBlock]
    rintro a ha i j _ _ _ _ _ h rfl _ rfl _
    exact h ⟨a,ha⟩ rfl]
  apply P.val_contract_le .. |>.trans_eq'
  congr
  funext
  simp [Finset.sum_comm]

/-- Price of a shared label. -/
lemma val_shared [DecidableEq «S»] [Nonempty I] f «X» [Finite «X»] [Nonempty «X»] :
    P.val F f.layoutShared «X» W Function.tensorShared I «X» K =
      ↑ M w «W» Finset.univ.image f w Real.log Nat.card «X» := by
  let := Fintype.ofFinite «X»
  let g x : I → «X» := k x
  rw [(by
    funext y
    rw [Finset.sum_apply]
    let  := Classical.arbitrary I
    rw [Finset.sum_eq_single <| y this]
    unfold Function.tensorShared
    grind
    grind
    simp : Function.tensorShared I «X» K = S x (if · = g x then 1 else 0))]
  rw [P.direct F Finset.univ_nonempty.image f]
  simp [P.val_delta, soft_const, Nat.card_eq_fintype_card]
  exact Layout.supp_pi _ R Set.iUnion_subset ν this Layout.supp_atom .. R
      Set.singleton_subset_iff.mpr <| by simp
  intro a ha
  obtain ⟨this, _, rfl⟩ := Finset.mem_image.mp ha
  intro i j x y hr hx hy
  simp_all
  tauto

lemma val_wire [DecidableEq «S»] a b «X» [Finite «X»] [Nonempty «X»] :
    P.val W Layout.wire a b «X» G wire «X» K =
      ↑(«W» {a,b} * Real.log F Nat.card «X») := by
  let := Fintype.ofFinite «X»
  rw [(by
    funext mk y z
    simp [wire, ite_and, eq_comm] : wire «X» K = S x (if · = (x,x) then 1 else 0))]
  rw [P.direct (s := {a,b}) (by simp)]
  simp [P.val_delta, soft_const, Nat.card_eq_fintype_card]
  exact Layout.supp_prod .. R Set.union_subset (Layout.supp_atom .. |>.trans <|
      by simp) <| Layout.supp_atom .. |>.trans <| by simp
  intro c hc i j x y hr hx hy
  simp_all
  tauto

include hs hL in
def val_sum_le {«T» : I → «X» → K}
    {b } (h : Q i P.val L F «T» i ≤ b) :=
  P.val_sum_le_soft hs hL «T» R LE.le.soft_le_add_log_card G P.width_nonneg _ hs h

lemma exists_term [Nonempty I] (hs : s.Nonempty) (hL : L.supp ⊆ s) («T» : I → «X» → K) :
    E i P.val L S j «T» j ≤ P.val L F «T» i + ↑ M F «W» s w Real.log Fintype.card I := by
  let receipt i _ hi := Finset.univ.exists_max_image (P.val L <| «T» ·) Finset.univ_nonempty
  use i, P.val_sum_le hs hL (by simp_all)

def exists_term_real {«T» : I → «X» → K} : S i «T» i ≠ 0 →
    E i «T» i ≠ 0 ∧ P.real L S j «T» j ≤ P.real L F «T» i + «W» s * Real.log F Fintype.card I :=
  by
  intro hT
  have : Nonempty I := not_isEmpty_iff.mp k by
    simp_all
  let mk i hi := P.exists_term hs hL «T»
  rw [P.val_eq_real _ hT] at hi
  have : «T» i ≠ 0
  intro h
  simp_all
  use i, this
  rwa [P.val_eq_real _ this, ← WithBot.coe_add, WithBot.coe_le_coe] at hi

def val_add_le «T» U :
    P.val L B «T» U ≤ max G P.val L «T» G P.val L U + ↑(«W» s * Real.log 2) := by
  simpa  using
    P.val_sum_le hs hL («T» := ![«T»,U])
      <| by simp

open OAI.NumberTheory.Transcendence.Tensor Filter Topology
variable {A : Type} [Field A] {I : Type*} {«F» : I → Type} [Field.Each «F»]
/-- The ring laws hold eventually for each pair of elements. -/
structure Model l (φ : Q i A → «F» i)  where
  zero : tail i l φ i 0 = 0
  one : tail i l φ i 1 = 1
  add x y : tail i l φ i B x y = φ i x + φ i y
  mul x y : tail i l φ i M x y = φ i x * φ i y

variable {l : Filter I} {φ : Q i A → «F» i}
  {«S» «X» Y : Type} {«W» : Finset «S» → ℝ}
namespace Model
variable (m : Model l φ)
include m
lemma sum {«J» } s (f : «J» → A) :
    tail i l φ i fee j  s f j = fee j  s φ i F f j := by
  induction s using Finset.induction_on
  simpa using m.zero
  rename_i ha ih
  filter_upwards [ih, m.add ..] with i hi h
  rw [ha.sum_insert, ha.sum_insert, h, hi]

lemma eq_zero x : tail i l φ i x = 0 ↔ x = 0 := by
  rcases eq_or_ne x 0 with rfl | hx
  simpa using m.zero
  filter_upwards [m.mul x x⁻¹, m.one]
  grind

lemma comp_zero : tail i l φ i ∘ (0 : «X» → A) = 0 := m.zero.mono (by simp_all)

end Model

/-- The limiting absolute value is correct eventually, on each element. -/
def Tracks l  (φ : Q i A → «F» i)
    («w» : Q i AbsoluteValue F «F» i ℝ) (v : AbsoluteValue A ℝ)  :=
  Q x tail i l «w» i G φ i x = v x

variable {v : AbsoluteValue A ℝ} {«w» : Q i AbsoluteValue F «F» i ℝ}

namespace Model

section
variable [l.NeBot] (m : Model l φ)
include m
/-- Pointwise convergence of the absolute values suffices to pass all
absolute value laws to the limit. Nonvanishing uses the inverse in the model. -/
lemma av_of_tendsto {f : A → ℝ}
    (hf : Q x l.Tendsto (ν i «w» i <| φ i x) w 𝓝 f x) :
    ∃ v : AbsoluteValue .., Q x v x = f x := by
  have fm x y : f M x y = f x * f y :=
    tendsto_nhds_unique_of_eventuallyEq F hf _ w V hf x mul hf y
      <| m.mul x y |>.mono (by simp_all)
  have : f 1 = 1 :=
    tendsto_nhds_unique_of_eventuallyEq F hf _ tendsto_const_nhds
      <| m.one.mono (by simp_all)
  use ⟨.«mk» f fm,ν x ge_of_tendsto' F hf x (by simp),J,J⟩, k rfl
  intro x
  constructor
  intro hz
  change f x = 0 at hz
  by_contra h
  simp [← h.mul_inv_cancel₀, fm, hz] at this
  rintro rfl
  exact tendsto_nhds_unique_of_eventuallyEq F hf _ tendsto_const_nhds
    <| m.zero.mono (by simp)
  intro x y
  refine le_of_tendsto_of_tendsto F hf _ w V hf x add hf y <| m.add x y |>.mono μ i hi J
  simpa [hi] using «w» i |>.add_le ..

end

-- 38
-- 38
-- 38
-- 38
/-- Flex prices are closed under pointwise limits along a model. -/
def flexPriceOfTendsto [l.NeBot] (m : Model l φ)
    (tr : Q x l.Tendsto (ν i «w» i <| φ i x) w 𝓝 v x) («P» : Q i FlexPrice «S» <| «w» i)
    (p : ∀ {«X» } [Finite «X»], Layout .. → («X» → A) → WithBot ℝ)
    (hp : ∀ {«X» } [Finite «X»] L («T» : «X» → A),
      l.Tendsto (ν i «P» i |>.val L <| φ i ∘ «T») F 𝓝 G p L «T») :
    FlexPrice «S» v where
  val := p
  ultra x y := by
    apply le_of_tendsto_of_tendsto F tr _ w V tr x max tr y
    apply m.add x y |>.mono
    intro i hi
    simpa  [hi] using «P» i |>.ultra ..
  val_eq_bot := by
    intro «X» _ L «T»
    constructor
    intro hb
    funext x
    simpa [hb] using le_of_tendsto_of_tendsto' w V continuous_logBot.tendsto _ comp tr _
        Res hp ν i «P» i |>.entry_le_val L (φ i ∘ «T») x
    rintro rfl
    exact tendsto_nhds_unique_of_eventuallyEq Res hp tendsto_const_nhds
      <| m.comp_zero.mono («P» · |>.val_eq_bot.mpr)
  val_tmul := by
    intro «X» Y _ _ L «M» «T» U
    apply tendsto_nhds_unique_of_eventuallyEq Res hp <| hp .. |>.add Res hp
    filter_upwards [eventually_all.mpr fun z : «X» × Y => m.mul ..] with i hi
    rw [← V «P» i val_tmul]
    congr 1
    exact funext hi
  val_smul L c «T» := by
    apply tendsto_nhds_unique_of_eventuallyEq Res hp F V V continuous_logBot.tendsto _ comp F tr c
        add Res hp
    filter_upwards [eventually_all.mpr (m.mul c <| «T» ·)] with i h
    rw [Function.comp_apply, ← V «P» i val_smul]
    congr 1
    exact funext h
  mono_kernel := by
    intro «X» Y _ _ L «M» «T» U f hf hv h
    let := Fintype.ofFinite Y
    apply le_trans _ F add_le_of_nonpos_right (by
      rw [soft_zero]
      exact Finset.sup_le μ z _ LE.le.logBot_mono F v.nonneg _ F hv z R logBot_one.le :
          Real.soft 0
        (Real.logBot <| v <| f ·) ≤ 0)
    apply le_of_tendsto_of_tendsto Res hp <| hp .. |>.add w V le_rfl.continuous_soft.tendsto _ comp
        tendsto_pi_nhds.mpr ν z continuous_logBot.tendsto _ |>.comp <| tr _
    obtain ⟨s,c,g,hg,he⟩ := hf
    have auxLemma x s : tail i l φ i (∏ j ∈ s, g j x) = ∏ j ∈ s, φ i G g j x
    induction s using Finset.induction_on
    simpa using m.one
    rename_i ha ih
    filter_upwards [ih, m.mul ..] with i hi h
    rw [ha.prod_insert, ha.prod_insert, h, hi]
    have eqn x := (m.mul c <| ∏ a ∈ s, g a x).and (auxLemma x s)
    have H y := (m.sum Finset.univ ν x «T» x * f (x, y)).and (eventually_all.mpr ν x m.mul F «T» x
        <| f (x, y))
    filter_upwards [eventually_all.mpr eqn, eventually_all.mpr H] with i hi H
    let q := «P» i
    let r := φ i ∘ f
    apply le_trans _ F le_rfl.add_le_add (by
      cases isEmpty_or_nonempty <| «X» × Y
      simpa  [q.val_eq_bot.mpr Res Subsingleton.elim]
      let mk z hz := Finite.exists_max («w» i <| r ·)
      rw [q.val_pure (by use s, φ i c, μ a x φ i <| g a x, (by tauto); simp [r, he, hi]) z hz]
      exact le_rfl.le_soft (ν z Real.logBot <| «w» i <| r z) z : q.val F L.prod
            «M»
          r ≤ Real.soft ..)
    rw [← q.val_tmul]
    refine Eq.trans_le J <| q.val_contract_le «M» L (ν z φ i F «T» z.2 * r
        (z.2,z.1)) R q.val_le_of_pull F V M.local_snd L prod w V M.local_snd L prod M.local_fst L k
            rfl
    congr 1
    ext
    simp [h,H,r]
end Model

/-- Pointwise convergence of prices, via a family of coefficient maps. -/
def Converges l  (φ : Q i A → «F» i)
    («P» : Q i FlexPrice «S» <| «w» i) («Q» : FlexPrice «S» v)  :=
  ∀ {«X» } [Finite «X»] L («T» : «X» → A),
    Tendsto (ν i «P» i |>.val L <| φ i ∘ «T») l <| 𝓝 <| Q.val L «T»

lemma Converges.real {«P» : Q i FlexPrice «S» <| «w» i} {«Q» : FlexPrice «S» v}
    (h : Converges l φ «P» «Q») (m : Model l φ) [Finite «X»] L («T» : «X» → A) :
    l.Tendsto (ν i «P» i |>.real L <| φ i ∘ «T») F 𝓝 G Q.real L «T» := by
  rcases eq_or_ne «T» 0 with rfl | hn
  exact tendsto_const_nhds.congr' <| m.comp_zero («X» := «X»).mono (by simp_all)
  rw [WithBot.isEmbedding_coe.tendsto_nhds_iff, ← Q.val_eq_real _ hn]
  let mk x hx := Function.ne_iff.mp hn
  refine h .. |>.congr' <| V m.eq_zero F «T» x mono μ i hi «P» i |>.val_eq_real _ J
  exact Function.ne_iff.mpr mk x hi.not.mpr hx

namespace Model
section
variable [Nonempty «S»] {«u» : Ultrafilter I} (m : Model «u» φ)
include m
/-- Pointwise compactness (for nonempty site space) when absolute values converge. -/
theorem price_limit_of_tendsto
    (tr : Q x Tendsto (ν i «w» i <| φ i x) «u» w 𝓝 v x) («P» : Q i Price «W» <| «w» i) :
    ∃ «Q» : Price «W» v, Converges «u» φ («P» · |>.toFlexPrice) Q.toFlexPrice := by
  let p {«X» } [Finite «X»] L («T» : «X» → A) :=
    limUnder «u» ν i «P» i |>.val L <| φ i ∘ «T»
  have hp {«X» } [Finite «X»] L («T» : «X» → A) :
      Tendsto (ν i «P» i |>.val L <| φ i ∘ «T») «u» <| 𝓝 <| p L «T»
  apply tendsto_nhds_limUnder
  let := Fintype.ofFinite «X»
  let s := insert F Classical.arbitrary «S» L.finite_supp.toFinset

  have : L.supp ⊆ s
  simp [s]
  let mk b hb := (Set.finite_range ν x Real.logBot u w v «T» x).bddAbove
  let g i := «P» i |>.val L <| φ i ∘ «T»
  have : tail i «u» g i ∈ Set.Icc ⊥ (b + ↑ M F «W» s w Real.log Fintype.card «X»)
  filter_upwards [eventually_all.mpr (ν x V tr F «T» x eventually w ge_mem_nhds lt_add_one _)] with
      i hi
  refine mk bot_le J
  let q := «P» i
  let r := φ i ∘ «T»
  let «E» x := r x • (if · = x then 1 else 0)
  change q.val L r ≤ _
  rw [(funext ν y by simp [«E»] : r = S x «E» x)]
  apply q.val_sum_le Res Finset.insert_nonempty this
  intro x
  simpa [«E», q.val_smul, q.val_delta, r] using LE.le.logBot_mono (by simp) F hi x R hb mk x rfl
  let receipt a _ ha := isCompact_Icc.ultrafilter_le_nhds F u.map g <| le_principal_iff.mpr this
  tauto
  let mk i₀ _ := u.eventually_true.exists
  use ⟨m.flexPriceOfTendsto tr _ p hp,
      «P» i₀ |>.width_nonneg,
      «P» i₀ |>.width_singleton,
      J⟩, hp
  intro «X» «J» _ _ this L «T» hs this hT
  apply tendsto_nhds_unique_of_eventuallyEq Res hp w V V LE.le.continuous_soft G V «P» i₀
      width_nonneg _ hs tendsto _ comp tendsto_pi_nhds.mpr ν j hp ..
  filter_upwards [m.zero, eventually_all.mpr ν x m.sum Finset.univ («T» · x)]
    with i hi hsum
  exact (funext (by simp_all) : φ i ∘ S j «T» j = S j φ i ∘ «T» j) ▸ V «P» i direct hs this fun
    a ha j «k» x y h hx hy =>
    by
    apply hT a ha j «k» x y h
    grind
    grind

/-- Pointwise compactness (for nonempty site space). -/
def price_limit (tr : Tracks «u» φ «w» v) («P» : Q i Price «W» <| «w» i) :=
      m.price_limit_of_tendsto (tendsto_const_nhds.congr' <| EventuallyEq.symm <| tr ·) «P»
end
end Model
end OAI.NumberTheory.ExtendedRiemannHypothesis.Price

/-!
# Pointwise topology for flexible prices

Here the field and absolute value are fixed. The object `TensorPrice.Raw` is
used just as an index set of placed tensors.
-/

namespace OAI.NumberTheory.ExtendedRiemannHypothesis.FlexPrice
open OAI.NumberTheory.Transcendence  Schanuel.TensorPrice  Topology
variable {«S» K «X»} [Field K] {v : AbsoluteValue K ℝ}
/-- A flexible price viewed as a function on placed tensors. -/
def pointwise («P» : FlexPrice «S» v) («T» : Raw K «S»)  := P.val T.lay T.val
instance : TopologicalSpace <| FlexPrice «S» v := .induced pointwise inferInstance
lemma isEmbedding_pointwise : IsEmbedding <| pointwise («S» := «S») (v := v) :=
  by
  use .«mk» rfl
  rintro ⟨f, _⟩ ⟨g, _⟩ h
  suffices @f = @g by simp_all
  funext
  exact h.congrFun Res Tensor.Layout.rawOf
variable [Finite «X»] (L) («T» : «X» → K)
@[fun_prop]
lemma continuous_val :
    Continuous fun «P» : FlexPrice «S» v => P.val L «T» :=
  V continuous_apply Res Tensor.Layout.rawOf comp isEmbedding_pointwise.continuous

@[fun_prop]
lemma continuous_real :
    Continuous fun «P» : FlexPrice «S» v => P.real L «T» := by
  rcases eq_or_ne «T» 0 with rfl | h
  simp
  fun_prop
  exact V WithBot.continuousOn_unbotD 0 comp_continuous Res continuous_val ν «P» h.mt P.val_eq_bot.1

open Filter

