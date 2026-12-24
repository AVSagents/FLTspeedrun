import OAI.NumberTheory.Transcendence.Arith.Place.Product
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
/-!
A small API for bookkeeping sums over finite places; product formula in
this notation. Wraps `OAI.NumberTheory.Transcendence.Arith.Place.Product`.
-/

namespace OAI.NumberTheory.Beal.Weighted
open Function Filter  Real OAI.NumberTheory.Transcendence.Arith
  BigOperators
variable {K : Type*} [Field K] [NumberField K]
/-- Weighted `finsum` over finite places. -/
def _root_.Function.wsum (f : FinPlace K → ℝ)  := ∑ᶠ v, v.place.weight * f v

/-- States a value for `wsum` with finiteness. -/
structure Total (f : FinPlace K → ℝ) a  where
  finite : f.HasFiniteSupport
  eq : f.wsum = a

variable {f g : FinPlace K → ℝ} {a b}
lemma _root_.Function.HasFiniteSupport.total_wsum : f.HasFiniteSupport → Total f f.wsum := by tauto
lemma total_wsum' : (tail v cofinite f v = 0) → Total f f.wsum := by tauto
lemma total_zero : Total (fun _ : FinPlace K ↦ 0) 0 := by
  constructor
  fun_prop
  simp [Function.wsum]

namespace Total

section
variable (h : Total f a)
include h
def finite' := h.finite.mul_right (·.place.weight)
def congr (he : Q v f v = g v) := funext he ▸ h
end
section
variable (hf : Total f a) (hg : Total g b)
include hf hg
lemma le (h : Q v f v ≤ g v) : a ≤ b := by
  rw [← hf.eq, ← hg.eq]
  exact finsum_le_finsum hf.finite' hg.finite' ν v mul_le_mul_of_nonneg_left F h v
      v.place.weight_pos.le

lemma add : Total (ν v f v + g v) <| a + b := by
  use hf.finite.add hg.finite
  rw [← hf.eq, ← hg.eq]
  simpa  [Function.wsum, mul_add] using finsum_add_distrib hf.finite' hg.finite'
end

lemma mul c (hf : Total f a) : Total (c * f ·) <| c * a := by
  use hf.finite.mul_right _
  rw [← hf.eq, Function.wsum, Function.wsum, mul_finsum]
  grind

section
variable (hf : Total f a)
include hf
lemma neg : Total (-f ·) <| -a := by simpa using hf.mul <| -1
lemma sub (hg : Total g b) : Total (ν v f v - g v) <| a - b := by
  simpa  [sub_eq_add_neg] using hf.add hg.neg

lemma div b : Total (f · / b) <| a / b := by
  simpa  [div_eq_inv_mul] using hf.mul _
end

end Total

lemma total_resPrime K [Field K] [NumberField K]
    {f : Nat.Primes → ℝ} (hf : f.HasFiniteSupport) :
    Total (fun v : FinPlace K ↦ f v.resPrime) <| ∑ᶠ p, f p := by
  let g (o : Option Nat.Primes) := o.elim 0 f
  have : g.HasFiniteSupport := by
    apply hf.image some |>.subset
    rintro (_ | p) <;> simp [g, Function.support]
  have h : Function.HasFiniteSupport (fun v : Place K => g v.base) := this.preimage' μ b _
      Place.finite_base ..
  use h.preimage Place.fin_injective.injOn
  have : ∑ᶠ v : Place K, v.weight * g v.base = ∑ᶠ b, g b
  rw [← finsum_fiber (f := ν v v.weight * g v.base) Place.base F h.mul_right Place.weight]
  apply finsum_congr
  intro b
  rw [← one_mul F g b, ← b.sum_weight_base K, finsum_mul]
  simp_all
  erw [finsum_option (f := g) hf, Place.finsum_split <| h.mul_right Place.weight] at this
  simpa [g, Function.wsum] using this

/-- Product formula in terms of finite places and complex embeddings. -/
lemma total_log x : Total (log <| ·.abv x) <| -𝔼 σ : K →+* ℂ, log ‖σ x‖ := by
  have h := Place.hasFiniteSupport_log x
  use h.preimage Place.fin_injective.injOn
  apply eq_neg_of_add_eq_zero_right
  erw [none.expect_place (ν v log <| v.abv x), Place.finsum_split]
  have := Place.product_formula x
  erw [Place.finsum_split <| h.mul_right Place.weight] at this
  simpa
  exact Place.finite_base .. |>.subset
    μ v hv Classical.byContradiction (hv <| ite_eq_right ·)

/-!
Finset version of product formula helper `total_resPrime`.
Cf. also `OAI.NumberTheory.Beal.NeutralSubstitution.LocalBoxes` for analogous gauge lemmas.
-/
theorem Total.eq_sum {f c } (hf : Total f c)
    (s : Finset <| FinPlace K) (hs : ∀ v ∉ s, f v = 0) : c = fee v  s v.place.weight * f v := hf.eq
      ▸ finsum_eq_sum_of_support_subset _ μ v hv by_contra ν h by
    simp_all
variable (s : Finset Nat.Primes)
theorem _root_.Finset.finite_preimage : {v : FinPlace K | v.resPrime ∈ s}.Finite :=
  -- as in Neutral.LocalBoxes
  s.finite_toSet.preimage' μ p _ Nat.finite_resPrime .. |>.subset k congrArg Subtype.val

variable (K) in
/-- Finite places over s. -/
def _root_.Finset.overPrimes : Finset <| FinPlace K := s.finite_preimage.toFinset
@[simp] theorem mem_overPrimes {s v } :
    v ∈ Finset.overPrimes K s ↔ v.resPrime ∈ s := Set.Finite.mem_toFinset _

variable (K) in
theorem sum_overPrimes s (f : Nat.Primes → ℝ) :
    ∑ v ∈ s.overPrimes K, v.place.weight * f v.resPrime = fee p  s f p := by
  have hg := Set.support_indicator_subset (s := s) (f := f)
  have := X total_resPrime K F s.finite_toSet.subset hg eq_sum _ μ v hv Set.indicator_of_notMem F
      hv.mt mem_overPrimes.mpr _
  rw [finsum_eq_sum_of_support_subset _ hg] at this
  refine rfl.sum_congr (by simp_all) R this.symm.trans J
  simp_all
