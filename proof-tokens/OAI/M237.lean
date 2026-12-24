import OAI.M236
import OAI.NumberTheory.Transcendence.Schanuel.Cube.Basic
-- From OAI/NumberTheory/Transcendence/Schanuel/TensorHeight/FiniteGeneration.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
-- From OAI/NumberTheory/Transcendence/Schanuel/TensorHeight/Weights.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
/-!
# Grouping words and restricting to nonnegative weights
-/
-- From OAI/NumberTheory/Transcendence/Schanuel/TensorHeight/UniformBounds.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
/-!
# Uniform bounds for powers of a family of tensors
-/
-- From OAI/NumberTheory/Transcendence/Schanuel/TensorHeight/Plane.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
/-!
# From obstructions on finite sets of sites to the planar height bound
-/
-- From OAI/NumberTheory/Transcendence/Schanuel/TensorHeight/Comparison.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
/-!
# Asymptotic order from price comparisons after arbitrary site maps
-/
-- From OAI/NumberTheory/Transcendence/Schanuel/TensorHeight/Boundary.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
/-!
# Boundary coupons

We allow all three resources to be menus.
A penalty is obtained by a difference of pay functions,
zero at a reference price but arbitrarily high away from it
(on a normalized cross section outside a neighborhood).
Contrast also `Tensor/Flat/Compact` on probes.
-/
-- From OAI/NumberTheory/Transcendence/Schanuel/TensorHeight/Amplification.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
/-!
# No tile discount

The square estimates, the boundary coupons, and transaction
finance give a short-selling contradiction if there's a discount.
This proves the height obstruction on all finite sets of sites.
-/
-- From OAI/NumberTheory/Transcendence/Schanuel/TensorHeight/Existence.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
-- Revised for ShortFLT9, adapted from OpenAI.

/-!
# Finite generation and grouping words into blocks
-/
namespace OAI.NumberTheory.Transcendence.Schanuel.TensorHeight
open Multiplicative
section
variable {«M» : Type*} [CommMonoid «M»]

/-- Nonnegative-weight lines of a finitely generated inventory. -/
def _root_.MonoidHom.tensorHeightCut («w» : «M» →* Multiplicative ℤ) («P» : Submonoid «M») :
    Submonoid «M» where
  carrier := {x ∈ «P» | Z toAdd F «w» x}
  one_mem' := mk P.one_mem by simp
  mul_mem' := by
    intro x y ⟨hx, h⟩ mk hy «k»
    use P.mul_mem hx hy
    simpa using h.add_nonneg «k»

/-- Gordan's lemma, here with a single inequality. -/
theorem _root_.MonoidHom.fg_cut «w» {«P» : Submonoid «M»} : P.FG → X MonoidHom.tensorHeightCut «w»
    «P» FG := by
  rintro ⟨s, rfl⟩
  -- Use multiplicity vectors on s plus a slot for leftover weight.
  let «G» := Multiplicative <| Option s → ℕ
  have : WellQuasiOrderedLE «G» := inferInstanceAs (WellQuasiOrderedLE <| Option s → ℕ)
  let eval : «G» →* «M» :=
    {
      toFun := (∏ a : s, a ^ toAdd · F some a)
      map_one' := by simp
      map_mul' := by
        intro x y
        rw [← Finset.prod_mul_distrib]
        exact rfl.prod_congr k k pow_add .. }
  let : «G» →* Multiplicative ℤ :=
    {
      toFun := (ofAdd <| toAdd · none)
      map_one' := rfl
      map_mul' := by tauto }
  suffices «w».tensorHeightCut F Submonoid.closure s =
      Submonoid.map eval F V w.comp eval eqLocusM this by
    simpa  [this] using Submonoid.fg_eqLocusM .. |>.map _
  ext x
  constructor
  intro mk hx hw
  let receipt n _ hn := Submonoid.mem_closure_finset.mp hx
  let mk a ha := Int.eq_ofNat_of_zero_le hw
  let v : «G» := ofAdd ν i i.elim a (n ·)
  have : eval v = x := s.prod_attach _ R hn
  refine receipt v J this
  change «w» _ = ofAdd T a ℤ
  rw [this, ← ha]
  rfl
  rintro ⟨v, hv, rfl⟩
  use Submonoid.prod_mem _ μ a _ a.property.subset_closure.pow_mem _
  exact hv ▸ Int.natCast_nonneg _
variable {A}

/-- A scheme for extending evidence from letters to words, with two
parameters: available tokens (of type A), and a bit overhead.
The same tokens may be reused; the bit overhead adds. -/
structure Batch («P» : «M» → Set A → ℝ → Prop)  where
  mono {x s t b c} : «P» x s b → s ⊆ t → b ≤ c → «P» x t c
  one : «P» 1 ∅ 0
  mul {s x y b c} : «P» x s b → «P» y s c → «P» M x y s B b c
namespace Batch
variable {«P» : «M» → Set A → ℝ → Prop} (h : Batch «P»)
include h

end Batch
end
open Tensor TensorPrice Filter
section
abbrev GradedTensor K «S» [Field K] := (Multiplicative ℕ × Obj K «S») × Multiplicative ℤ
variable {K «S»} [Field K] {I}
abbrev _root_.Nat.issue : ℕ → Obj K «S» → ℤ → GradedTensor K «S» := names n x j ((ofAdd n, x),
    ofAdd j)

/-- Tokens meeting the price cut; only unit object at zero length. -/
def WeightedPrices.bank («P»: WeightedPrices K «S» I) (b: I → ℝ): Submonoid
    <| GradedTensor K «S» where
  carrier := {t | P.within (toAdd t.1.1 * b ·) t.1.2 F toAdd t.2 ∧
    (toAdd t.1.1 = 0 → t.1.2 = 1)}
  one_mem' := by
    refine ⟨ν i J, k rfl⟩
    simp
  mul_mem' := by
    intro ⟨⟨n, x⟩, j⟩ ⟨⟨m, y⟩, «k»⟩ ⟨h, hx⟩ mk g hy
    constructor
    intro i
    simp
    linarith  [h i, g i, P.price i |>.mul_le x y]
    simp_all

/-- Payouts from an inventory, at a given length. -/
def _root_.Nat.issues: F Submonoid G GradedTensor K «S» → ℕ → WeightTest K «S»:= fun «M» n x j =>
    n.issue x j ∈
  «M»
variable [NumberField K] [Places K]
variable («P» : WeightedPrices K «S» I) (b )
def _root_.OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.WeightedPrices.tensorHeightReserve
    (s : Set <| GradedTensor K «S»)  := Submonoid.closure <| s ∩ P.bank b

def _root_.OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.WeightedPrices.Cashable a δ
    (t : Multiplicative ℕ × Obj K «S») s c  :=
  let := toAdd t.1
  HasSpanBound t.2 B M this a B M this δ  c B M this δ  c F this.issues G «P».tensorHeightReserve b
      s

lemma _root_.OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.WeightedPrices.tensorHeightBatch
    b a δ :
    Batch W «P».Cashable b a δ where
  mono h hs le := by
    apply P h.mono names _ _ hx hx.closure_mono F hs.inter_subset_inter_left _
    gcongr
    gcongr
  one := by
    simp  [WeightedPrices.Cashable]
    apply SpanBound.liquid ..
    refine ⟨Unit, inferInstance, by simp, Function.const _ 1, X Raw.one K «S» val, by simp, k J⟩
    rw [bits_subsingleton, add_zero]
    exact LocalExpansion.trivial G Function.const _ isIntegral_one (k LocalBound.unit _) F
        Submonoid.one_mem _
  mul := by
    rintro _ ⟨_,x⟩ ⟨_,y⟩ _ _ hx hy
    simp  [WeightedPrices.Cashable, add_mul]
    rw [add_add_add_comm <| _*δ, add_add_add_comm _]
    by_cases e : x*y = 0
    exact e ▸ HasSpanBound.zero
    obtain ⟨r, rfl⟩ := x.exists_rep
    obtain ⟨s, rfl⟩ := y.exists_rep
    let := Fintype.ofFinite r.X
    let := Fintype.ofFinite s.X
    have : Nonempty r.X := ⟨V Raw.exists_ne e.left_ne_zero_of_mul choose⟩
    have : Nonempty s.X := ⟨V Raw.exists_ne e.right_ne_zero_of_mul choose⟩
    apply SpanBound.liquid ..
    obtain ⟨I,tI,hi,c,«w»,e,g⟩ := hx r.lay r.val rfl
    obtain ⟨«J»,tJ,hj,c',w',e',g'⟩ := hy s.lay s.val rfl
    refine ⟨I × «J», inferInstance, J, ν p c p.1 * c' p.2,
      ν p Function.tensorTmul F «w» p.1 <| w' p.2, ν x J, ν p J⟩
    rw [Fintype.card_prod, Nat.cast_mul, two_add]
    gcongr
    rw [tmul_apply, e, e', Finset.sum_mul, Fintype.sum_prod_type]
    simp [ Finset.mul_sum, mul_mul_mul_comm]
    simpa [bits_prod, add_add_add_comm] using g _ |>.prod F g' _ k k k k μ hr hs k
        Submonoid.mul_mem _ hr hs
variable {«P» : WeightedPrices K «S» I} {b : I → ℝ} {a δ}

variable [Finite «S»] {A : Alpha ..} (hf : A.Finite) (hb : Q n Q x (n,x) ∈ A → PowerBound «P» x
    M n a ν i n * b i)
include hf hb

open NumberField Arith OAI.NumberTheory.ExtendedRiemannHypothesis.Price Classical in
/-- Uniform inventory funding words at the stated liquidity, up to
a per-unit charge δ and a constant charge. -/
theorem _root_.Set.Finite.tensorHeightStock : OVal δ → E «M» M.FG ∧ «M» ≤ P.bank b ∧
      E c Q n Local x F A.Words n HasSpanBound x B M n a B M n δ  c B M n δ  c F n.issues «M» := by
  intros
  have cash {n : ℕ} {x e c} : OVal n → HasSpanBound x B M n a e e F P.within (n * b ·) → e ≤ n*δ +
      c → E s s.Finite ∧
    «P».Cashable b a δ (ofAdd n, x) s c
  intro hn h le
  suffices key : ∀ᶠ s : Finset G GradedTensor K «S» in atTop,
      HasSpanBound x B M n a e e F n.issues G «P».tensorHeightReserve b s by
    let mk s hs := key.exists
    exact receipt s s.finite_toSet hs.mono F le.add_le_add_right _ le k k id
  obtain ⟨r,rfl⟩ := x.exists_rep
  let := Fintype.ofFinite r.X
  let receipt «J» tJ receipt hi c receipt y e g := h r.lay r.val rfl
  refine (eventually_all.mpr ν j J).mono μ i gi SpanBound.liquid ⟨«J»,tJ,hi,c,y,e,gi⟩
  let mk hv receipt «u» hu h := g j
  choose I tI hi «w» m eq g using h
  filter_upwards [eventually_all.mpr ν t eventually_all.mpr ν i
    eventually_finset_mem_atTop W Nat.issue n X Layout.rawOf r.lay G «w» t i obj G m t i] with s hs
  use hv, «u», hu, ν t ⟨_, _, hi t, _, _, eq t, ν i ⟨g .. |>.1, ν hx Submonoid.subset_closure
      receipt G hs t i ((g t i).2 hx) (hn.ne' · |>.elim)⟩⟩
  have «B» := «P».tensorHeightBatch b a δ
  have hf : A.generators.Finite := hf.inter_of_left _ |>.image _
  have g : Local x A.generators E s s.Finite ∧ E c Q n «P».Cashable b a δ (x^n) s c
  rintro _ ⟨⟨n,x⟩, ⟨hx, hn⟩, rfl⟩
  change OVal n at hn
  by_cases hz : x = 0
  use ∅, Set.finite_empty, 0
  rintro (_|m)
  simpa using B.one
  simp [WeightedPrices.Cashable,hz,HasSpanBound.zero]
  let ε := n*δ
  have he : OVal ε := by positivity
  let := Fintype.ofFinite «S»
  let := bits F InfinitePlace K
  obtain ⟨d, g⟩ : E d Q j let := this + Nat.tensorHeightCharge d j
    HasSpanBound (x^j) B M j M n a this this <| P.within (j * (n*b ·) ·)
  obtain ⟨r, rfl⟩ := x.exists_rep
  let := Fintype.ofFinite r.X
  let receipt «X» tX receipt L v receipt rel c g := hb n _ hx hz
  have : Nonempty «X» := ⟨V Raw.exists_ne F rel.ne hz choose⟩
  let receipt m hm hz := Res Layout.res_iff F Obj.res_obj.mp rel
  let dg := Fintype.card («X» × r.X) + Fintype.card «X» * Fintype.card «S»
  use c+dg
  intro n
  let b := Nat.tensorHeightCharge c n
  have hb := c.tensorHeightCharge_nonneg n
  have hd := dg.tensorHeightCharge_nonneg n
  have hn := bits_nonneg F InfinitePlace K
  rw [Nat.tensorHeightCharge,Nat.cast_add,add_mul, ← Nat.tensorHeightCharge, ←
      Nat.tensorHeightCharge, ← Raw.power_obj]
  let mk hv receipt «u» hu h := g n
  choose I tI hi «w» j eq g using h
  let := Σ σ , I <| .inr σ
  let wt (e : this)  := «u» F .inr e.1 + j _ e.2
  let f e x : ℂ := ↑(T 2 ℝ ^(-wt e)) * e.1.embedding W «w» _ e.2 x
  -- One decomposition works at all the archimedean places simultaneously.
  let receipt «B» tB receipt hB rr mk mask receipt hmask hpur hzmask := hm.mask_pow n
  let fg b (z : this × (n.Fin → r.X)) x := f z.1 x * mask b ν j (x j, z.2 j)
  choose c d hc h using (F (by
    rw [pow_mul]
    let L := L.pow n
    let m := u n ^ Fintype.card «X»
    have h : Fintype.card (n.Fin → «X») < eK m
    unfold m
    simp
    refine lt_of_le_of_lt (Nat.pow_le_pow_left Nat.lt_two_pow_self.le _) J
    rw [← pow_mul]
    apply Nat.pow_lt_pow_right <| by decide
    rw [add_comm n]
    have := one_add_mul_le_pow_of_sq_nonneg (a:=n) Res Nat.zero_le Res Nat.zero_le Res Nat.zero_le
        F Fintype.card «X»
    simp at this
    omega
    exact (tint_pi _ ν s by
      intro I _ f
      let mk c receipt d hc hd := m.tintMask f Finset.univ <| lt_of_le_of_lt
          (Fintype.card_le_of_surjective (L.coord s) Quotient.mk_surjective) h
      use c, d
      constructor
      simpa using hc
      exact ν j mk X Layout.at_atom s _ pure hd j).pull L.legEquiv F Layout.local_pi (L.at_coord ·
          |>.local_atom) : SignExpansion F L.pow n <| u
            n ^ (Fintype.card «X» * Fintype.card «S»)) _ <| fg ·)
  let U := «B» × Fin (u n ^ (Fintype.card «X» * Fintype.card «S»))
  let D (a : U) (z : _ × (n.Fin → r.X)) :=
    d a.1 a.2 z.1 * mask a.1 ν j (z.1 j, z.2 j)
  let p (a : U) := rr a.1 * c a.1 a.2
  have em x y : ∏ j, m (x j, y j) = S b p b * D b (x,y)
  rw [Fintype.sum_prod_type]
  refine hmask _ R rfl.sum_congr μ b _ J
  have := congrArg (Int.cast : ℤ → K) G hc b x
  push_cast at this
  rw [← mul_one <| rr b,← this,Finset.mul_sum,Finset.sum_mul]
  grind
  let extra := bits (n.Fin → r.X) + B w bits InfinitePlace K b
  have : Z extra := add_nonneg F bits_nonneg _ <| add_nonneg F bits_nonneg _ hb
  apply SpanBound.liquid
  refine ⟨U, inferInstance, J, p, ν i Function.tensorHeightAct F D i F n.tpow v, ν y J, ν i J⟩
  apply le_trans _ <| LE.le.two_mono <| le_trans hb.le_add_of_nonneg_left hn.le_add_of_nonneg_left
  rw [two_charge]
  norm_cast
  simpa [U,dg,pow_add] using hB
  rw [Nat.tpow, tpi_apply]
  simp_rw [hz, Fintype.prod_sum, Finset.prod_mul_distrib, em, Finset.mul_sum]
  rw [Finset.sum_comm]
  simp_rw [Function.tensorHeightAct, Finset.mul_sum, tpi_apply]
  grind
  refine ⟨ν y IsIntegral.sum _ μ x _ hv x |>.mul <| isIntegral_intCast _,
    ν t extra + «u» t, J, ν t J⟩
  rw [tax_add, Real.tax_const]
  dsimp [b] at *
  linarith
  refine ⟨_, _, hi t R LE.le.two_mono (by linarith),
    ν «k» Function.tensorHeightAct F D i <| «w» t «k», j t, ν y J, ν «k» mk J ν hn J⟩
  simpa only [Function.tensorHeightAct, eq t, Finset.sum_mul] using Finset.sum_comm
  rw [add_assoc]
  cases t
  rename_i l
  intro y
  apply l.val.finite_sum
  intro x
  simp
  exact mul_le_of_le_one_right F l.val.abv.nonneg _ (l.val.abv_le_one mk _ isIntegral_intCast
      _) R (g F .inl l «k»).1 x R LE.le.two_mono this.le_add_of_nonneg_left
  rename_i σ
  rw [fits_scaled]
  simp only [Function.tensorHeightAct, map_sum, map_mul, map_intCast, ← mul_assoc, Finset.mul_sum]
  let qr e := S y ‖ S x f e x * D i (x,y)‖ ^ 2
  change qr ⟨σ,«k»⟩ ≤ _
  refine le_trans (Finset.single_le_sum J (Finset.mem_univ _)) J
  intros
  unfold qr
  positivity
  unfold qr
  simp_rw [D,Int.cast_mul,mul_left_comm (f ..)]
  have hh := h i.1 i.2 |>.2
  simp [Fintype.sum_prod_type] at hh
  apply hh.trans
  refine le_trans (b:= Fintype.card (n.Fin → r.X) * S i S x ‖f i x‖ ^ 2) J J
  rw [← nsmul_eq_mul, ← Finset.card_univ (α:=n.Fin → r.X), ← Finset.sum_const, Finset.sum_comm]
  gcongr with y z x
  rcases hzmask i.1 ν j (x j, y j) with e|e <;> simp [fg, e]
  apply le_trans _ <| le_self_pow₀ G Real.one_le_rpow one_le_two this <| by decide
  rw [two_add]
  apply mul_le_mul_of_nonneg <| card_le_rpow_bits _
  have little e  := by
   have := fits_scaled (σ:=e.1) F wt e 0 (v:=«w» _ e.2)
   rw [zero_add] at this
   exact this.mp (g ..).1
  apply (Finset.sum_le_sum μ e _ little e).trans
  simp
  rw [Fintype.card_sigma, Nat.cast_sum, two_add, rpow_bits,
   ← Finset.card_univ, ← nsmul_eq_mul, ← Finset.sum_const]
  exact Finset.sum_le_sum μ σ _ hi _
  positivity
  positivity
  have hp : V V L.pow n prod F r.lay.pow n Pure F D i := ((h ..).1.pull <| L.pow n |>.local_fst
      _).mul <| hpur i.1 |>.pull fun s _ _ e j => mk F e.1 j e.2 j
  have : Obj.Res (Layout.rawOf ..).obj X Layout.rawOf _ G Function.tensorHeightAct _ G «w» t «k»
      obj :=
    Obj.res_obj.mpr <| Layout.res_iff .. |>.mpr
      receipt _ w hp.hom Int.castRingHom K k rfl
  exact ν i add_le_add_left F V P.price i res this _ R (g ..).2 (this.ne hn) i
  let c := this + Nat.tensorHeightCharge d 1
  have ht := g 1
  simp at ht
  let receipt s fs t := cash hn ht <| le_add_of_nonneg_left he.le
  obtain ⟨m, hm, hr, cn⟩ := (eventually_gt_atTop 0 |>.and
    <| (tendsto_natCast_atTop_atTop («R»:=ℝ).eventually
    <| eventually_ge_atTop <| this / cap ε 2).and <| by
      filter_upwards [Nat.eventually_poly_le d <| he.half_pos] with n hn
      exact (Real.rpow_le_rpow_left_iff <| by norm_num).mp <| two_charge .. |>.le.trans hn).exists
  have := g m
  simp [← mul_assoc _, ← Nat.cast_mul] at this
  let receipt «u» fu «k» := cash G Nat.mul_pos hm hn this (c:=0) <| by
    rw [Nat.cast_mul]
    dsimp [ε] at hr cn
    linarith [he.half_pos.div_le_iff₀.mp hr]
  have aux {x s e} (hx : «P».Cashable b a δ x s e) (n : ℕ) : «P».Cashable b a δ (x ^ n) s <| n*e
  induction n
  simpa using B.mono B.one s.empty_subset le_rfl
  rename_i ih
  simpa [pow_succ, add_mul] using B.mul ih hx
  refine receipt _ F fs.union fu mk (m * c) ν j J
  rw [← j.mod_add_div m, pow_add, pow_mul]
  apply B.mono G B.mul G aux W B.mono t Set.subset_union_left le_rfl _ G aux W B.mono «k»
      Set.subset_union_right le_rfl _ Set.Subset.rfl
  simp
  gcongr
  exact add_nonneg F bits_nonneg _ F d.tensorHeightCharge_nonneg _
  exact_mod_cast (j.mod_lt hm).le
  obtain ⟨s, fs, c, g⟩ : E s s.Finite ∧ E c Local x F Submonoid.closure A.generators «P».Cashable b
      a δ x s c
  generalize A.generators = U at g hf ⊢
  induction U,hf using Set.Finite.induction_on
  simp
  use ∅, Set.finite_empty, 0, B.one
  rename_i x _ _ _ ih
  let mk «u» receipt hu b p := g x Res Set.mem_insert
  let mk v receipt hv c q := ih μ y hy g y (Set.mem_insert_of_mem _ hy)
  use «u» ∪ v, hu.union hv, b+c
  simp only [←
      Set.singleton_union, Submonoid.closure_union, Submonoid.forall_mem_sup,
          Submonoid.mem_closure_singleton]
  rintro _ ⟨n,rfl⟩ z hz
  exact B.mul W B.mono F p _ Set.subset_union_left le_rfl W B.mono G q _ hz Set.subset_union_right
      le_rfl
  refine ⟨WeightedPrices.tensorHeightReserve .., J,
    Submonoid.closure_le.mpr Set.inter_subset_right,
    c, μ n x g _⟩
  use V fs.inter_of_left F P.bank b toFinset
  simp
  rfl

end
section
variable {K «S» «T»} [Field K] [NumberField K] [Places K] {I}
open Pointwise

/-- Bonds uniformly across a menu. -/
def UniformBound («P» : WeightedPrices K «S» I) (U : Set <| Obj K «S») a b   :=
  Local x U PowerBound «P» x a b
namespace UniformBound
variable {«P» : WeightedPrices K «S» I} {U «V» a a'} {b b' : I → ℝ}

section
variable (h : UniformBound «P» U a b)
include h

lemma mul : UniformBound «P» «V» a' b' → UniformBound «P» M U «V» B a a' ν i b i + b' i := by
  rintro «k» _ ⟨x, hx, y, hy, rfl⟩
  exact h _ hx |>.mul <| «k» _ hy

lemma pow (n : ℕ) : UniformBound «P» (U^n) M n a (n * b ·) := by
  induction n
  simp
  rintro _ rfl
  exact PowerBound.one
  rename_i ih
  simpa  [pow_succ, add_mul] using ih.mul h
end

end UniformBound

end

section
variable {K «S»} [Field K] [NumberField K] [Places K]

/-- Finance a lower target via an upper budget at arbitrarily
negative mass, via an extended menu. -/
def PriceComparison (lo hi : Price K «S» → ℝ)  :=
  Q a ∃ («J»: ℕ) (_: OVal «J») («T»: Type) (_: Finite «T») (i: «S» → «T»)
      (_: i.Injective) («P» :
      WeightedPrices ..) (_ : Q p V P.price p pull i = p),
    ∃ U : Menu .., UniformBound «P» U M «J» a («J» * hi ·) ∧
      ∀ q : Price .., «J» * lo F q.pull i ≤ q.pay U
def Finance (D Y : Menu K «S»)  := PriceComparison (·.pay D) ν p p.pay Y
universe «u»

namespace Finance
variable {D Y : Menu K «S»}

open NumberField in
lemma credit s
    (h : PriceComparison (ν p p.pay D - p.pay s) ν p p.pay Y - p.pay s) :
    Finance D Y := by
  have g x :
    E a ∀ {«T» } {«J» : Type 1} («P» : WeightedPrices K «T» «J») (f : «S» → «T»),
      PowerBound «P» F f.objMap x a (P.price · <| f.objMap x)
  obtain ⟨r, rfl⟩ := x.exists_rep
  let := Fintype.ofFinite r.X
  obtain ⟨b,h⟩ := IsLocalization.exist_integer_multiples_of_finite
    w nonZeroDivisors RingOfIntegers K r.val
  let z := algebraMap _ K b.val
  have hz : z ≠ 0 := by simp [z]
  have h : IntegralEntries (z • r.val)
  intro x
  rw [Pi.smul_apply, smul_eq_mul, ← Algebra.smul_def]
  obtain ⟨y,hy⟩ := h x
  exact hy ▸ y.property
  let mk a ha := h.fits
  use a, μ «P» f J
  let := r.lay.map f
  have scale («w» : r.X → K) (a : K) : this.rawOf «w» |>.obj.Res V this.rawOf (a • «w») obj
  apply Obj.res_obj.mpr
  simpa  [Pi.smul_def, mul_comm] using Function.res_pull_mul «w» this.local_id <| this.pure_const a
  exact V V h.of_fits ha res (by simpa  [hz.inv_smul_smul₀] using scale (z • r.val) z⁻¹ : ) mono
      le_rfl ν i V P.price i res Res scale
  choose mass l using fun x : s => g x.val
  let mk y hy := Finite.exists_max mass
  intro a
  let receipt «J» hj receipt «T» ft receipt i hi receipt «P» ext receipt U fund low := h <| a-mass y
  have crude : UniformBound «P» F i.menuMap s F mass y ν p P.price p |>.pull i |>.pay s
  rintro _ ⟨x,hx,rfl⟩
  exact l ⟨x,hx⟩ «P» i |>.mono F hy _ ν p P.price p |>.pull i |>.le_pay hx
  refine ⟨«J», hj, «T», ft, i, hi, «P», ext, i.menuMap s^«J» * U,
    μ x hx crude.pow «J» |>.mul fund x hx |>.mono
        (by linarith ) J, ν q J⟩
  grind
  rw [q.pay_mul, q.pay_pow, ← q.pay_pull]
  linarith  [low q]

lemma tx (h : ∀ {«T»} [Finite «T»] [Nonempty «T»] (f : «S» → «T»),
    Finance F f.menuMap D F f.menuMap Y) :
    AsymptoticOrder T D F Set G Obj K «S» Y := by
  intro «T» ft nt f m x hx s z rel
  rcases m.eq_zero_or_pos with rfl | pos
  exact AsymptoticSpan.res receipt _ G Set.mul_mem_mul F Set.mem_singleton _ hx rel
  by_cases hz : z = 0
  simp [hz, AsymptoticSpan.zero]
  let b := Not.menuSingle s F left_ne_zero_of_mul F rel.ne hz
  let Y := b * f.menuMap Y ^ m
  have h : Finance (b * f.menuMap D ^ m) Y
  apply credit b
  simp [Y]
  intro a
  let receipt «J» hj receipt «T» ft receipt i hi receipt «P» ext receipt U fund low := h f cap a m
  refine ⟨«J», hj, «T», ft, i, hi, «P», ext, U^m, μ x hx fund.pow m x hx |>.mono J J, ν q J⟩
  rw [mul_left_comm, mul_div_cancel₀ _ <| by positivity]
  simp [mul_left_comm]
  simp_all [mul_left_comm]
  obtain ⟨r, rfl⟩ := z.exists_rep
  rw [buy_iff]
  apply one_pos.rate_splice Y.live.complete
  intro c hc ε he
  let a := -B B cap ε 2 c M 2 F bits r.X
  let receipt «J» hj receipt «T» ft receipt i hi receipt «P» ext receipt U fund low := h a
  have := Nonempty.map i inferInstance
  have get : AsymptoticSpan (i.objMap r.obj^«J») U
  apply P buy_of_prices U.finite U.live
  intro q
  let mk y receipt hy _ eq := q.pay_achieve U
  use y, hy, le_trans J <| low q R eq.le
  rw [q.pow]
  gcongr
  exact w V V q.pull i res rel trans V q.pull i le_pay G Set.mul_mem_mul rfl hx
  let mk g hg := hi.hasLeftInverse
  let receipt D fd mk hd tickets := get M c «J» M cap ε 2 «J» <| by positivity
  have hb : Q n Q y (n,y) ∈ «J».tensorPricePad D → PowerBound «P» y M n a (n * (·.pay Y) ·)
  intro n y receipt ⟨m, z⟩ hz e
  let mk rfl rfl := e.inj
  let receipt «w» hw rel := hd hz
  simpa [mul_comm, mul_left_comm, mul_assoc] using fund.pow m «w» hw |>.res rel
  have fa : («J».tensorPricePad D).Finite := fd.image _
  have eps : OVal ε/8
  positivity
  let receipt «M» fg receipt ok d stock := fa.tensorHeightStock hb eps
  let : GradedTensor K «T» →* _ := MonoidHom.snd ..
  let mk s hs := this.fg_cut fg
  let «B» : Alpha .. := (ν t (toAdd t.1.1, t.1.2)) '' T s F Set G GradedTensor K «T»
  have good t ht : t ∈ P.bank (·.pay Y) ∧ Z toAdd t.2
  have : t ∈ MonoidHom.tensorHeightCut ..
  exact hs ▸ Submonoid.subset_closure ht
  use ok this.1, this.2
  have fb : B.Finite := s.finite_toSet.image _
  have all t (ht : t ∈ this.tensorHeightCut «M») : t.1.2 ∈ «B».Words F toAdd t.1.1
  rw [← hs] at ht
  induction ht using Submonoid.closure_induction
  rename_i t ht
  rcases Nat.eq_zero_or_pos _ with hz | hp
  rw [(good t ht).1.2 hz, hz]
  exact word_one
  exact hp.word_single ⟨t, ht, rfl⟩
  exact word_one
  rename_i this «k»
  exact this.word_mul «k»
  have large x : ∀ᶠ n : ℕ in atTop, x < n*cap ε 8 :=
    tendsto_natCast_atTop_atTop.atTop_mul_const eps |>.eventually <| eventually_gt_atTop _
  let r := r.map i
  use «J», hj, B.pre i, fb.finite_pre hg
  constructor
  intro m y hy hm
  refine AsymptoticSpan.padded J hm |>.mono Set.Subset.rfl he.le
  apply P buy_of_prices F Y.finite.finite_pow m <| Y.live.pow m
  intro p
  let mk z receipt hz _ eq := p.pay_achieve Y
  refine receipt (z^m) hz.pow_mem_pow (congrArg (· y) F ext p |>.symm.trans_le J)
  obtain ⟨t,ht,e⟩ := hy
  obtain ⟨⟨this,_⟩,pos⟩ := good t ht
  obtain ⟨rfl,eqn⟩ := e.inj
  change _ = i.objMap y at eqn
  rw [Price.pull_apply,p.pow, ← eq, ← eqn]
  exact le_trans (le_add_of_nonneg_right <| mul_nonneg F P.nonneg _ <| by positivity) <| this p
  have big := tendsto_id.tendsto_atTop_mono (Nat.le_mul_of_pos_left · hj)
  filter_upwards [tickets, big.eventually <| large <| -d, big.eventually <| large <| d + bits F
      LocalIndex K] with n t h1 h2
  apply DualBound.word_unmap hg
  have t := t.mono hj.words_pad le_rfl le_rfl
  simp only [one_mul, map_pow, ← pow_mul, mul_assoc, ← Nat.cast_mul] at t ⊢
  generalize «J» * n = n at *
  let := Fintype.ofFinite r.X
  erw [← r.power_obj] at t ⊢
  apply Tests.ticket
  rw [← add_halves ε,add_mul]
  apply P t _ rfl |>.trans
  intro this hw
  classical
  let receipt I tI receipt hi c' receipt y e g := stock n _ hw _ this rfl
  choose «R» small inA test using ν i g i |>.exit (A:=«B».Words n) (by linarith) F hc.le.mul_nonneg
      n.cast_nonneg (by
        rw [bits_fun, Nat.card_fin]; unfold a; linarith [bits_nonneg <| LocalIndex K]) (fun x j h _
            hj => all W Nat.issue n x j mk h hj)
  refine ⟨Finset.univ.biUnion «R», J, J, J⟩
  refine le_trans J <| (Finset.sum_le_sum (s:=Finset.univ) μ i _ small i).trans J
  exact_mod_cast Finset.card_biUnion_le
  rw [Finset.sum_const,nsmul_eq_mul,Finset.card_univ]
  apply le_trans <| mul_le_mul_of_nonneg_right hi (by positivity)
  rw [← two_add]
  apply LE.le.two_mono
  linarith [bits_nonneg <| LocalIndex K]
  grind
  intro f hf hz
  simp_rw [e, Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_eq_zero
  intro i _
  simp_rw [mul_left_comm .., ← Finset.mul_sum]
  rw [test i f hf _, mul_zero]
  exact μ z h hz z <| Finset.mem_biUnion.mpr (by tauto)
end Finance
end
open Topology
section
variable {K «S»} [Field K]

theorem _root_.OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Price.tensorHeightPenalty p base
    (pos : OVal p.pay base)
    {«R» } (compact : IsCompact «R») (norm : Local q «R» q.pay base = p.pay base)
    (away : p ∉ «R») {f : Price .. → ℝ} : Continuous f → ∃ x y , p.pay x = p.pay y ∧ (∀ q :
        Price K «S», q.pay x ≤ q.pay y) ∧
      Local q «R» f q ≤ q.pay y - q.pay x := by
  intro cont
  apply compact.induction_on ..
  use 1, 1
  simp
  grind
  intro s t ⟨x, y, h, g, «k»⟩ receipt x' y' receipt h' g' k'
  refine ⟨x*x', y*y', by simp_all, ν q J, μ q hq J⟩
  simp_all [ add_le_add]
  grind [q.pay_mul]
  intro q hq
  have auxLemma {p q : Price ..}
    (same : p.pay base = q.pay base) (pos : OVal p.pay base)
    x (lt : p.pay x < q.pay x) :
    ∃ y z : Menu K «S», p.pay y < p.pay z ∧ q.pay z < q.pay y
  obtain ⟨n,hn⟩ := exists_nat_gt <| p.pay base / _
  rw [div_lt_iff₀ F sub_pos.mpr lt] at hn
  let a := n * p.pay x / p.pay base
  have ha : Z a := by have := p.pay_nonneg x; positivity
  use x^n, base^ u ⌊a⌋₊
  simp [←same]
  constructor <;> linarith [pos.div_lt_iff₀.mp F Nat.lt_floor_add_one a,pos.le_div_iff₀.mp
      ha.floor_le]
  have same := (norm q hq).symm
  have ne : p ≠ q := by grind
  obtain ⟨y,x,h,g⟩ : ∃ y z : Menu .., p.pay y < p.pay z ∧ q.pay z < q.pay y
  obtain ⟨x,hx⟩ : E x p.pay x ≠ q.pay x
  by_contra! e
  apply ne
  ext x
  by_cases h : x = 0
  simp [h]
  simpa using e F h.menuSingle x
  rcases hx.lt_or_gt_of_ne with lt|gt
  tauto
  let mk y receipt z h g := auxLemma same.symm F pos.trans_eq same x gt
  use z, y
  obtain ⟨n, hn⟩ := exists_nat_gt <| f q / _
  rw [div_lt_iff₀ <| sub_pos.mpr g, mul_sub] at hn
  let := x^n ⊔ y^n
  refine ⟨_, mem_nhdsWithin_of_mem_nhds F X isOpen_lt cont w this.pay_continuous.sub
      Menu.pay_continuous _ mem_nhds (by
    simpa  [this, q.pay_sup] using (by grind) :
      f q < q.pay this - q.pay _),
    _, this, J, ν q q.pay_mono le_sup_left, μ _ e e.le_of_lt⟩
  simp [this, p.pay_sup]
  gcongr
variable [Finite «S»]
def ruler : Menu K «S» := Not.menuSingle X id.rawLabel K F Fin 2 obj F P Raw.label_ne _

/-- Inner/outer alternative on a boundary price, in terms of
three menu resources (demand, credit, yield). -/
def BoundaryBound (U : Set <| Price K «S») γ «R» D «C» Y  (q : Price K «S»)  :=
  (∃ (t : ℝ) (ht : OVal t), q.scale t ht.le ∈ U ∧
    t * q.pay D ≤ t * q.pay «C» + C γ 1 ∧
    t * q.pay «C» + C γ 10 ≤ t * q.pay Y)
    ∨ q.pay D ≤ q.pay «C» ∧ q.pay «C» + «R» * q.width id ≤ q.pay Y
namespace BoundaryBound
variable {p U γ «R»} {D «C» Y : Menu K «S»}

lemma _root_.LT.lt.boundaryBoundAll {«w» } (hw : OVal «w») (h : Q q q.width id = «w» →
    BoundaryBound U γ «R» D «C» Y q)
    p : BoundaryBound U γ «R» D «C» Y p := by
  rcases p.width_nonneg id |>.eq_or_lt with he | hp
  right
  rw [← he, (by
    ext x
    apply le_antisymm _ <| p.nonneg _
    obtain ⟨r, rfl⟩ := x.exists_rep
    by_cases z : r.obj = 0
    rw [z,p.zero]
    obtain ⟨x,_⟩ := r.exists_ne z
    have : Nonempty r.X := .intro x
    apply (p.res <| r.format id <| by simp).trans
    rw [p.label, ← he, zero_mul] : p = 0)]
  have e m : (0 : Price K «S»).pay m = 0
  let ⟨_,_,_,e⟩ := (0 : Price ..).pay_achieve m
  exact e
  simp [e]
  have ht := hw.div_pos hp
  rcases h (p.scale _ ht.le) F hp.ne'.div_mul_cancel₀ _ with ⟨«u», hu, mem, d, y⟩ | ⟨d,y⟩
  left
  refine ⟨_, hu.mul_pos ht, by
   rwa [(by
    ext
    simp [mul_assoc] : p.scale .. = X p.scale _ ht.le scale «u» hu.le)], J, J⟩
  simpa  [mul_assoc] using d
  simpa  [mul_assoc] using y
  right
  simp at d y
  use ht.mul_le_mul_iff_right₀.mp d, ht.mul_le_mul_iff_right₀.mp J
  linarith
end BoundaryBound

end
open Cube
section

variable {K «S» «B»} [Field K]

section
variable (d : Device K «S» «B»)

def _root_.OAI.NumberTheory.Transcendence.Schanuel.Cube.Device.tensorHeightGrid z   :=
  d.scaffold.obj * ∏ i, d.place i z

end

section
variable {H } {«w» : Outline H} {s}
  {z : Obj K «S»} {L d D «C» Y}
  (h : Good «w» s z L d)

end

variable [NumberField K] [Places K]
  {H : Price K Plane} {«w» : Outline H} {s : «S» → Plane}
  {D «C» Y}

end

/-- A homogeneous arithmetic price realizing the plane metric
and the finite-place height obstruction. -/
def HeightObstruction  :=
  ∀ K [Field K] [NumberField K],
    E H H.d = dist ∧ Cube.Homog H ∧
      ∀ [Places K], H.FiniteObstruction K Plane

/-!
# Existence of a price with a height obstruction

For each number field we use a homogeneous arithmetic price realizing the
plane metric. The cube amplifier gives the obstruction on every finite set of places.
-/

-- 115
open TensorPrice Cube in
theorem HeightObstruction.of_estimates : Cube.Amplification → HeightObstruction := by
  intro cube K _ _
  let mk H receipt metric hom square := cube K
  use H, metric, hom
  intro _
  have h {«S»} [Finite «S»] [Nonempty «S»] s : Price.FiniteObstruction K «S» <| H.pull s := by
    apply fence_of_no_discount
    intro sale
    obtain ⟨«w», supply⟩ := square s sale.tile sale.tests
    let receipt a b unit := w.unit
    let p := H.pull w.b
    have one : p.d a b = 1 := by rw [H.d_pull,metric,unit]
    let H₀ := H.pull s
    let γ := w.β + H₀ sale.tile
    have hg : Z γ := w.nonneg.add_nonneg <| H₀.nonneg _
    obtain ⟨D, «C», Y, gap, off⟩ : ∃ D «C» Y : Menu .., p.pay Y < p.pay D ∧ Q q BoundaryBound w.U γ
        w.C D «C» Y q
    have pos :=
      lt_of_lt_of_eq zero_lt_one one.symm R p.d_width id ..
    obtain ⟨d,c,y, gap, hd, hy⟩ : ∃ d c y : Menu .., p.pay y < p.pay d ∧
      p.pay d < p.pay c + C γ 1 ∧ p.pay c + C γ 10 < p.pay y
    let A := Not.menuSingle (Raw.edge K a b F Fin 2).obj P P Raw.edge_ne
    have : p.pay A = 1 := p.pay_single _ R one
    use A^ u ⌊γ⌋₊, A^4, A^⌊γ⌋₊
    simp [this]
    constructor <;> linarith [hg.floor_le, Nat.lt_floor_add_one γ]
    let mk N receipt sub opn pin := mem_nhds_iff.mp <| inter_mem w.nhds <| inter_mem
      (X isOpen_lt d.pay_continuous F c.pay_continuous.add continuous_const mem_nhds hd)
      (X isOpen_lt F c.pay_continuous.add continuous_const y.pay_continuous mem_nhds hy)
    obtain ⟨x, z, eq, mono, big⟩ := p.tensorHeightPenalty ruler (by
        rw [ruler, Price.pay_single]; exact pos) F X V
        Price.compact _ of_isClosed_subset G isClosed_eq F Obj.continuous_eval _ continuous_const
        (fun p hp a b => Price.d_width .. R hp.le_of_eq) diff opn (by
        intro _ h
        simp [ruler]; exact h.1) (ν h h.2 pin) <| V d.pay_continuous.sub c.pay_continuous max F V
            c.pay_continuous.add (continuous_const (y := (w.C : ℝ)) |>.mul F Obj.continuous_eval X
            id.rawLabel K F Fin 2 obj) sub y.pay_continuous
    refine ⟨d*x*x, c*x*z, y*z*z, J, pos.boundaryBoundAll μ q norm J⟩
    simp_all
    by_cases h : q ∈ N
    let receipt mem low high := sub h
    simp at low high
    left
    refine ⟨1, zero_lt_one, by rwa [(by ext; simp : q.scale .. = q)], J, J⟩
    simp
    grind
    simp
    grind
    have := max_le_iff.mp (big q ⟨norm,h⟩)
    right
    simp [Price.width] at this ⊢
    grind
    refine gap.not_ge <| Price.pay_tx _ <| Finance.tx J
    intro «B» _ _ f
    apply Finance.credit F f.menuMap «C»
    intro a
    obtain ⟨n,hn⟩ := exists_nat_gt <| w.C - a
    obtain ⟨d,nd,h⟩ := supply n
    let «F» := Sum.map f (id : d.X → d.X)
    have upper p :
        ∃ q' : Price K <| «B» ⊕ d.X, E scale ∃ err : d.Tile → ℝ,
          q'.pull Sum.inl = p ∧ Z scale ∧
          let q := q'.pull «F»
          (Q i Local x sale.tests q G d.place i x ≤ scale * H₀ x + err i) ∧
          q d.scaffold.obj +
            S i B M scale C F H₀ sale.tile 20 M 2 F err i ≤
              d.J * (V p.pull f pay Y - V p.pull f pay «C») := by
      rcases off (p.pull f) with ⟨t, ht, mem, _, yield⟩ | ⟨_, yield⟩
      obtain ⟨q',ext,sp,e,_,he,low⟩ := h.upper f G p.scale t ht.le mem
      have hn : T 0 ℝ < d.N := by exact_mod_cast d.Npos
      let := t⁻¹ * (d.N:ℝ)⁻¹
      refine ⟨q'.scale t⁻¹ <| by positivity, this,
        (this * e ·), J, by positivity, J⟩
      change V q'.pull Sum.inl scale _ (by positivity) = p
      ext
      grind [Price.scale_apply]
      constructor
      intro i x hx
      rw [← mul_add, mul_assoc]
      apply mul_le_mul_of_nonneg_left <| (le_inv_mul_iff₀ hn).mpr <| low i
          x hx
      positivity
      change t⁻¹ * F q'.pull «F» d.scaffold.obj + _ ≤ _
      apply ht.mul_le_mul_iff_right₀.mp
      rw [mul_add, ht.ne'.mul_inv_cancel_left₀]
      refine (sp.add_le_add (show _ ≤ d.J * C F H₀ sale.tile 18 from J)).trans J
      rw [Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, d.card, nsmul_eq_mul,
          Nat.cast_mul, ← Finset.mul_sum, ← Finset.mul_sum]
      grw [he]
      exact le_of_eq <| by grind
      nlinarith
      obtain ⟨q',ext,sp,low⟩ := h.rough f p
      use q', 0, k 0, ext, le_rfl
      constructor
      grind
      simp only [zero_mul, mul_zero, add_zero, Finset.sum_const_zero]
      rw [Price.width_pull, Function.comp_id] at yield
      nlinarith
    choose q scale err ext nn track hi using upper
    let : WeightedPrices .. :=
      .«mk» q _ ν p mul_nonneg F nn p sale.nonneg
    have nz i : d.place i sale.tile ≠ 0 := by simp [Device.place,sale.live]
    have live : d.tensorHeightGrid sale.tile ≠ 0 := d.live.mul_ne_zero F
        Finset.prod_ne_zero_iff.mpr μ i _ nz i
    refine ⟨d.J, d.Jpos, _, inferInstance, Sum.inl, Sum.inl_injective, this, ext,
      Not.menuSingle _ (by simpa using live : Function.objMap «F» _ ≠ 0),
        J, ν q' J⟩
    rintro _ rfl
    have tiles i :
        PowerBound this F «F».objMap G d.place i sale.tile ..
    rw [Device.place, Function.objMap_map]
    apply sale.bond _ this scale _ nn k rfl
    intro p x hx
    rw [← Function.objMap_map]
    tauto
    rw [Device.tensorHeightGrid, map_mul, map_prod]
    classical
    have aux (t : Finset d.Tile) : PowerBound this (∏ i ∈ t, «F».objMap G d.place i sale.tile) (fee
        i
        t (-1)) ν p fee i t B M F scale p C F H₀ sale.tile 20 M 2 G err p i
    induction t using Finset.induction_on
    simpa using PowerBound.one
    rename_i j _ hj ih
    simp only [hj.prod_insert,hj.sum_insert]
    exact V tiles j mul ih
    let r := d.scaffold.map «F»
    have pb : PowerBound this r.obj T M w.C d.J ℕ ..
    have ind := d.indicator
    have sp := h.sparse
    let := Fintype.ofFinite d.scaffold.X
    have : IntegralEntries d.scaffold.val
    intro
    grind [isIntegral_zero, isIntegral_one]
    apply this.of_fits
    rintro («w»|σ)
    exact ν x w.val.abv_le_one ⟨_, this x⟩ R Real.one_le_rpow (by norm_num) F Nat.cast_nonneg _
    rw [LocalBound.arch_iff]
    rw [Set.ncard_eq_toFinset_card] at sp
    have e x : ‖σ.embedding (d.scaffold.val x)‖ ^ 2 = if d.scaffold.val x ≠ 0 then 1 else 0
    rcases ind x with h|h <;> simp [h]
    simp_rw [e]
    rw [Finset.sum_boole]
    apply le_trans _ <| le_self_pow₀ (Real.one_le_rpow one_le_two (by positivity)) <| by decide
    norm_cast
    simpa [Function.support] using sp
    refine (pb.mul F aux Finset.univ).mono J ν p J
    simp only [Finset.sum_const, Finset.card_univ, d.card, nsmul_eq_mul, Nat.cast_mul]
    linarith  [mul_le_mul_of_nonneg_left F sub_le_comm.mp w hn.le.trans Nat.cast_le.mpr nd
        d.J.cast_nonneg]
    simp only [← Price.pay_pull]
    tauto
    simp only [← Price.pay_pull]
    let q := q'.pull «F»
    rw [Price.pay_single, show (q'.pull Sum.inl).pull f = q.pull Sum.inl by
        rw [← Price.pull_comp, ← Price.pull_comp]; rfl]
    change _ ≤ q (d.tensorHeightGrid sale.tile)
    rcases off (q.pull Sum.inl) with ⟨t, ht, mem, low, _⟩ | ⟨low, _⟩
    have := h.lower G q.scale t ht.le mem
    simp only [Price.scale_apply, ← Finset.mul_sum, ← mul_add] at this
    unfold Device.tensorHeightGrid
    rw [q.mul d.live live.right_ne_zero_of_mul, P q.prod μ i _
        nz i]
    nlinarith
    exact mul_nonpos_of_nonneg_of_nonpos F Nat.cast_nonneg _ F sub_nonpos.mpr low R q.nonneg _
  intro «X» tX L v hn hv a ha δ hd fail

  let «S» := insert 0 L.supp
  let f : «S» → Plane := Subtype.val
  have : Finite «S» := L.finite_supp.insert _
  obtain ⟨g,hg⟩ := Subtype.val_injective (p := (· ∈ «S»)).hasLeftInverse
  have eg x hx  :=
    congrArg f <| hg mk x Set.mem_insert_of_mem _ hx
  let «M» := L.map g
  have : M.map f = L
  rw [← Layout.map_comp]
  exact L.map_congr (eg ·) R L.map_id
  apply h f «M» v hn hv a ha δ hd
  apply fail.mono
  intro n h t
  obtain ⟨«w»,hw,g⟩ := h t
  use «w», hw
  rw [(by rw [← this]; rfl : H.pull f _ = H X Layout.rawOf L v obj)]
  intro nz
  rw [← (by simp  [ this] : V M.pow n map f = L.pow n)] at g
  exact g (by simpa  : Function.objMap f _ ≠ 0)
