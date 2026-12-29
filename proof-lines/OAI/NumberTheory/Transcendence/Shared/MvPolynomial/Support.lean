module -- Revised for ShortFLT9, adapted from OpenAI.
public import OAI.NumberTheory.Transcendence.Shared.MvPolynomial.Coefficient
public import Mathlib.Algebra.MvPolynomial.Monad
public import Mathlib.Data.Finsupp.Weight

open scoped Classical
/-! # Counting possible exponents of multivariate polynomials -/

public section
variable {σ : Type*}
lemma Finsupp.card_le_of_apply_le [Fintype σ] {s : Finset (σ →₀ ℕ)} {b : σ → ℕ} :
    (∀ d ∈ s, ∀ i, d i ≤ b i) → s.card ≤ ∏ i, (b i + 1) :=
  by
  intro h
  let f (d : s) (i : σ) : Fin _ := ⟨d.val i, Nat.lt_succ_iff.mpr (h d d.property i)⟩
  have hf : Function.Injective f := fun d e hde => by
    ext i
    exact congrArg Fin.val (congrFun hde i)
  simpa [Fintype.card_pi] using Fintype.card_le_of_injective f hf

lemma Finsupp.card_le_of_degree_le [Fintype σ] {s : Finset <| σ →₀ ℕ} {b}
    (h : ∀ d ∈ s, d.degree ≤ b) : s.card ≤ (b + 1) ^ Fintype.card σ := by
  simpa using Finsupp.card_le_of_apply_le
    fun d hd i => (Finsupp.le_degree ..).trans <| h d hd
