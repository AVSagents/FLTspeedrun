import OAI.M226
import OAI.M235
-- From OAI/NumberTheory/Transcendence/Schanuel/TensorHeight/Expansion.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
-- From OAI/NumberTheory/Transcendence/Schanuel/TensorHeight/Defect.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
/-!
# Price defects from local approximations
-/
noncomputable section
-- Revised for ShortFLT9, adapted from OpenAI.

/-!
# Tile expansion

A bond criterion by splitting per column with two weights.
Products give an expansion indexed by words for each power; we
compress by their histograms, as in `Tensor/Price/Sums` (compare
also `splitPower` usage in `Tensor/Flat/Laws`).
Price width and one bit of column bound per factor pay for the
summation along each fiber; weights are consistent by histogram.
-/
namespace OAI.NumberTheory.Transcendence.Schanuel.TensorHeight
open Tensor TensorPrice
section
variable {K «S» «X» Y : Type} [Field K] [Fintype «X»] [Fintype Y]

/-- Price bound, required only on nonzero tensors. -/
def AtMost (p : Price K «S») x b   := x ≠ 0 → p x ≤ b

variable {p : Price K «S»} {x b b'}
  {I} [Finite I] {L : Layout «S» «X»} {g : I → «S»}
def AtMost.mono (h : AtMost p x b) (le : b ≤ b') := ν hx h hx R le

end
open Classical
variable {K «S» «X» Y} [Field K] [NumberField K] [Places K] [Fintype «X»]

/-- One tile paying a discounted bill. -/
structure PriceDefect (p : Price K «S») where
  tile : Obj K «S»
  live : tile ≠ 0
  tests : Finset _
  slope : ℝ
  nonneg : Z slope
  bond {«T» } {I : Type 1}
      f («P» : WeightedPrices K «T» I) (scale err : I → ℝ) :
    (Q i Z scale i) →
    (Q i P.slope i = scale i * slope) →
    (Q i Local x tests P.price i F f.objMap x ≤ scale i * p x + err i) →
    PowerBound «P» G Function.objMap f tile (-1)
      ν i scale i * C F p tile 20 + 2 * err i
variable [Finite «S»] {p : Price K «S»} {L : Layout «S» «X»} {v : «X» → K}

def cost_other e (h : AtMost p V L.rawOf C v e obj F p V L.rawOf v obj) :
    p V L.rawOf e obj ≤ p V L.rawOf v obj + p.width id := by
  calc
    _ = p V L.rawOf (v + -C v e) obj := by simp
    _ ≤ _ := by
      let localVal := v-e
      let := V L.rawOf localVal obj
      refine (p.add_le L _ _ id <| by simp).trans G add_le_add_left w le_rfl.max_le V p.res (by
    rw [show -localVal = _ from
      funext k mul_neg_one _ |>.symm]
    exact Function.res_pull_mul _ L.local_id <| L.pure_const _ : Obj.Res this _) trans J _
      by_cases n : this = 0
      rw [n, p.zero]; exact p.nonneg _
      tauto
open Filter

/-- Height obstruction on a finite site set. -/
def _root_.OAI.NumberTheory.Transcendence.Schanuel.TensorPrice.Price.FiniteObstruction K «S» [Field
    K] [NumberField K] [Places K] (p : Price K «S»)  :=
  ∀ {«X»} [Fintype «X»] L (v : «X» → K),
    v ≠ 0 → IntegralEntries v →
    Q a Function.tensorHeightTax a < 0 → Q δ OVal δ →
      ¬ ∃ᶠ n : ℕ in atTop, Q t E e LocalBound t e M n F a t ∧
        AtMost p X Layout.rawOf F L.pow n C F n.tpow v e obj M n C F p X Layout.rawOf L v obj δ

/-- If a discount tile is impossible, the height obstruction holds. -/
theorem fence_of_no_discount (ng : PriceDefect p → False) : p.FiniteObstruction K «S» := by
  intro «X» tX L v hn hv a ha δ hd fail
  let mk b hb := hv.fits
  let mk m hm := (Set.finite_range ν t b - a t).bddAbove
  let mk «C» hc := exists_nat_gt <| max m 0
  rw [max_lt_iff] at hc
  have fit t := V hb t mono (by linarith [hm mk t rfl,hc.1] : b ≤ a t + «C»)
  have large {c : ℝ} (hc : OVal c) a : ∀ᶠ n : ℕ in atTop, a ≤ n * c
  exact V tendsto_natCast_atTop_atTop.atTop_mul_const hc eventually <| eventually_ge_atTop a
  have hr  := hd.half_pos.div_pos hc.2
  let mk «M» hM := (large hr <| 20 + 2 * p.width id).exists
  let mk n receipt choose taxroom room := (fail.and_eventually
    <| X large F neg_pos.mpr ha B «M» 3 and
    <| large hd.half_pos <| 20 + p.width id).exists
  have  := V L.rawOf v power_obj n
  choose e he low using choose
  let «w» t (i : Bool) := if i then n.tpow v - e t else e t
  let j (i : Bool) : ℤ := if i then n*«C» else -«M»
  let o t i := X Layout.rawOf F L.pow n G «w» t i obj
  let label : Obj K «S» := (Function.rawLabel K id <| Fin 2).obj
  refine ng ⟨_,w (this.symm ▸ pow_ne_zero n) hn.mt
      Raw.obj_zero.mp,insert label <| Finset.univ.image (Function.uncurry o),_,hr.le,J⟩
  intro «T» I f «P» scale err nn sl test
  let lay := V L.pow n map f
  have tax c («u» : LocalIndex K → ℝ) : Function.tensorHeightTax (c * «u» ·) = c *
      «u».tensorHeightTax
  simp only [Function.tensorHeightTax, mul_left_comm .., ← Finset.mul_sum, mul_div_assoc]
  have hu : Function.tensorHeightTax (ν t n * a t + B «M» 2) ≤ -1
  rw [tax_add, Real.tax_const, tax]
  linarith
  intro _
  use n.Fin → «X», inferInstance, lay, n.tpow v, .refl _, Fintype.card Bool, ν m
    ⟨k IsIntegral.prod _ k k IsIntegral.prod _ k k hv _, _, by rw [tax]; gcongr, ν t J⟩
  have eq : n.tpow v = S i «w» t i
  simp [«w»]
  let q := p X Layout.rawOf F L.pow n F n.tpow v obj
  have h i : LocalBound t G «w» t i (n * a t + B «M» 2 - 1 + j i) ∧ AtMost p G o t i (q - 20 -
      p.width id - δ / 2 / «C» * j i)

  specialize he t
  cases i <;> simp [o,«w»,j,q]
  use he.mono <| by linarith
  intro
  apply X cost_other F e t (by
    apply V low t mono
    rw [this, p.pow]
    nlinarith) trans
  linarith
  refine mk J V low t mono J
  rw [sub_eq_add_neg]
  have := LocalBound.pi (Y := n.Fin) k fit t
  have := he.neg.mono (by gcongr; simp : _ ≤ n * B F a t «C»)
  refine LocalBound.mono J (by grind : n * B F a t «C» + 1 ≤ _)
  simpa using LocalBound.sum («u» := fun i : Bool => if i then n.tpow v else -e
      t) (by simp_all [Nat.tpow,mul_add,nsmul_eq_mul])
  rw [this,p.pow,mul_left_comm _, hc.2.ne'.div_mul_cancel₀ _]
  linarith
  let := Bool → Fin u m
  let wt (r : this)  := ∑ i, F r i * j i
  let word (f : m.Fin → Bool) := tpi («w» t <| f ·)
  refine ⟨this, inferInstance, by rw [two_charge]; simp [this],
    (∑ f : {f // f.wordType = ·}, word f.val), wt, ν x J, ν r J⟩
  simp only [tpi_apply, eq, Finset.sum_apply]
  exact Fintype.prod_sum _ R
    (Fintype.sum_fiberwise ..).symm
  let localVal := {f // Function.wordType f = r}
  have wt_eq (f : localVal) : S i T w j f.val i ℝ = wt r
  simp only [← Int.cast_sum, Int.cast_inj, ← f.property]
  rw [← Fintype.sum_fiberwise f.val]
  congr with i
  simp only [Function.wordType,wt,Nat.card_eq_fintype_card,← Finset.card_univ,← nsmul_eq_mul,←
      Finset.sum_const]
  grind
  have hb : bits localVal ≤ m
  rcases isEmpty_or_nonempty localVal
  simp [bits]
  rw [bits_le_iff]
  simpa  using
    Nat.cast_le (α := ℝ).mpr <| Fintype.card_subtype_le (Function.wordType · = r)
  constructor
  have each (f : localVal)  := by
    simpa  [Finset.sum_add_distrib, wt_eq f,
      nsmul_eq_mul]
      using LocalBound.pi ν i h F f.val i |>.1
  apply V LocalBound.sum each mono
  linarith
  intro hn «k»
  let b i := scale «k» * C q 20 + 2 * err «k» - V P.price «k» width f - P.slope «k» * j i
  have aux i : AtMost F P.price «k» G Function.objMap f G o t i F b i
  unfold b
  intro live
  have : V P.price «k» width f ≤ scale «k» * p.width id + _ := (P.price «k» |>.width_pull
      ..).symm.le.trans <| test «k» label <| Finset.mem_insert_self ..
  apply (test «k» G o t i <| Finset.mem_insert_of_mem <| Finset.mem_image.mpr
    receipt (t,i) F Finset.mem_univ _ rfl).trans
  rw [sl]
  linarith [mul_le_mul_of_nonneg_left ((h i).2 (by grind)) <| nn «k»]

  have each (f : localVal)  := by
    have hp : AtMost F P.price «k» (Raw.pi ν i lay.rawOf G «w» t F f.val i).obj S i b F f.val i
    simp only [Raw.pi_obj]
    intro hn
    exact (P.price
        «k»).prod_le .. R Finset.sum_le_sum μ i hi aux _ <| Finset.prod_ne_zero_iff.mp hn i hi
    simpa [-Raw.pi_obj,b, Finset.sum_sub_distrib, ← Finset.mul_sum, wt_eq f, nsmul_eq_mul] using hp
  simp only [ne_eq, Raw.obj_zero,Layout.rawOf] at hn
  let mk i hi := Finset.exists_ne_zero_of_sum_ne_zero hn
  have := Nonempty.intro i
  let p := P.price «k»
  let mk z hz := p.summation F lay.pow m (ν i word (i : localVal).val) f (V lay.supp_pow m trans
      (by rw [Layout.supp_map]; exact Set.image_subset_range _ _))
  have := hb.mul_le_mul_of_nonneg_left F p.width_nonneg f
  by_cases h : X Layout.rawOf F lay.pow m F word z.val obj = 0
  rw [h, p.zero] at hz
  linarith [p.nonneg _ R each i G mt Raw.obj_zero.mp hi.2]
  linarith [each z h]
