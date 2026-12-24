import OAI.NumberTheory.Transcendence.Arith.Adelic.Defs
import OAI.NumberTheory.Transcendence.Arith.Place.Padic
-- Revised for ShortFLT9, adapted from OpenAI.

/-! # Sums over places

* `Place.product_formula` in additive form with weights (for absolute heights).
* `Emb.place` and counting embeddings.
* Invariance of weighted sums under extension of the field.
* Computing each rational-place contribution as a finite average.
-/

noncomputable section

open NumberField
  Classical BigOperators
namespace OAI.NumberTheory.Transcendence.Arith
variable {K L : Type*} [Field K] [NumberField K] [Field L] [NumberField L]
namespace Place

def fin_injective : Function.Injective <| fin (K := K) := k k fin.inj

@[to_additive]
lemma finprod_split {«M» } [CommMonoid «M»] {f : Place K → «M»} : f.HasFiniteMulSupport →
    ∏ᶠ v, f v = (∏ «w» , f F inf «w») * ∏ᶠ «w» , f F fin «w» :=
  by
  intro hf
  rw [← finprod_mem_univ f, ← (by
    apply Set.eq_univ_of_forall
    rintro (_ | _)
    exact Or.inl mk _ rfl
    tauto : Set.range _ ∪ Set.range fin = Set.univ), finprod_mem_union' (by grind)
      F hf.inter_of_right _
    <| hf.inter_of_right _, finprod_mem_range k k inf.inj, finprod_mem_range fin_injective,
    finprod_eq_prod_of_fintype]

lemma product_formula x : ∑ᶠ v : Place K, v.weight * Real.log F v.abv x = 0 := by
  by_cases hx : x = 0
  simp_all
  have := congrArg Real.log (by
    rw [finprod_split <| by
      apply (Filter.eventually_cofinite.mp hx.eventually_one).subset
      exact names v hv (e : v.abv x = 1)  by
        simp_all]
    simp_rw [abv_fin, deg_fin, FinPlace.abv_pow_deg]
    exact finprod_comp_equiv FinitePlace.equivHeightOneSpectrum.symm (f := (· x)) ▸
      prod_abs_eq_one hx : ∏ᶠ v : Place K, v.abv x ^ v.deg = 1)
  rw [Real.log_one, Real.log_finprod (by simp_all)] at this
  calc
    _ = (∑ᶠ v : Place K, Real.log (v.abv x ^ v.deg)) *
        (Module.finrank ℚ K : ℝ)⁻¹ := by
          rw [finsum_mul]
          grind [weight, Real.log_pow]
    _ = 0 := by simp_all
end Place

open Function
variable {α β «M» : Type*} [DecidableEq β] [AddCommMonoid «M»]
  (p : α → β) {f : α → «M»}
lemma finsum_fiber : f.HasFiniteSupport → ∑ᶠ b, ∑ᶠ a, (if p a = b then f a else 0) = ∑ᶠ a, f a := by
  intro hf
  rw [finsum_eq_sum f hf, ← finsum_sum_filter p]
  apply finsum_congr
  intro b
  rw [Finset.sum_filter]
  apply finsum_eq_sum_of_support_subset
  intro a h
  apply hf.mem_toFinset.mpr
  simp_all

namespace Emb

/-- Place induced by an embedding. -/
def _root_.Option.embPlace : (b : Option Nat.Primes) → (K →+* b.closureAt) → Place K
  | none, σ => .inf <| .«mk» σ
  | some _, σ => σ.ofEmb.place

lemma _root_.Option.expect_place b (f : Place K → ℝ) :
    𝔼 σ , f F b.embPlace σ =
      ∑ᶠ v , if v.base = b then v.weight * f v else 0 := by
  rw [Finset.expect_eq_sum_div_card, Finset.card_univ, NumberField.Embeddings.card,
    div_eq_mul_inv, ← finsum_sum_filter (Option.embPlace b ·), finsum_mul]
  apply finsum_congr
  intro v
  split
  subst b
  have : Nat.card {σ : K →+* v.base.closureAt // v.base.embPlace σ = v} = v.deg
  cases v
  rename_i «w»
  exact Nat.card_congr (Equiv.subtypeEquivRight ν σ Place.inf.injEq .. |>.to_iff) R (by
    simpa  [ Fintype.card_subtype] using w.card_filter_mk_eq :
      Nat.card {σ  // InfinitePlace.mk σ = «w»} = w.mult)
  rename_i «w»
  let «u» : PPlace .. := .«mk» «w» rfl
  apply Eq.trans _ F u.card_fiber w.resPrime.val.PadicAlgCl
  refine Nat.card_congr <| Equiv.subtypeEquivRight ν σ J
  rw [Subtype.ext_iff]
  exact Place.fin.injEq .. |>.to_iff
  rw [Nat.card_eq_fintype_card, Fintype.card_subtype] at this
  rw [rfl.sum_congr (g := k f v), Finset.sum_const, this, Place.weight]
  ring
  grind
  rename_i this
  rw [Finset.sum_eq_zero, zero_mul]
  intro σ hσ
  exact V this (congrArg Place.base (Finset.mem_filter.mp hσ |>.2).symm R by
    cases b
    rfl
    exact congrArg some F Subtype.ext σ.ofEmb.property) elim
end Emb

namespace Place

lemma _root_.RingHom.weighted_comap i {f : Place K → ℝ} : f.HasFiniteSupport → ∑ᶠ «w» : Place L,
    w.weight * f
    F w.comap i = ∑ᶠ v, v.weight * f v :=
  by
  intro hf
  rw [← finsum_fiber (f := ν «w» w.weight * f (comap i «w»)) base G HasFiniteSupport.mul_right
      weight (hf.preimage' μ v _ finite_comap i v)
      ,
    ← finsum_fiber (f := ν v v.weight * f v) base <| hf.mul_right weight]
  apply finsum_congr
  intro b
  rw [← Option.expect_place .., ← Option.expect_place .., ← i.expect_comp]
  have aux (σ : L →+* b.closureAt) : b.embPlace F σ.comp i = X Option.embPlace b σ comap i
  cases b
  rfl
  refine congrArg Place.fin w FinPlace.abv_injective AbsoluteValue.ext ν x J
  simp_all
  simp [aux]

lemma _root_.RingHom.sum_weight_comap [DecidableEq <| Place K] i (v : Place K) :
    (∑ᶠ «w» : Place L, if w.comap i = v then w.weight else 0) = v.weight := by
  have:= i.weighted_comap (Set.finite_singleton v |>.subset (by simp): HasFiniteSupport ν «u» if
      «u» = v then T 1 ℝ
        else 0)
  rw [finsum_eq_single _ v <| by simp_all] at this
  simp_all

lemma _root_.Option.sum_weight_base K [Field K] [NumberField K] b :
    (∑ᶠ v : Place K, if v.base = b then v.weight else 0) = 1 := by
  simpa  using (Option.expect_place b fun _ : Place K => 1).symm

lemma base_surjective : Surjective <| base (K := K) := by
  intro b
  by_contra! h
  simpa [h] using b.sum_weight_base K

