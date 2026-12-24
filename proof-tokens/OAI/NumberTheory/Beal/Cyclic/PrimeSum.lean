import FLT.Terms
import OAI.NumberTheory.Primes
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Beal.Cyclic

namespace Shape
variable {K } [Field K]
/-- Fourth roots used in the square construction. -/
def Root («w» : K)  := «w»^2 = -1
def _root_.Fin.shapeRow («w» z : K) : Fin 2 → K := ![1 - z, «w» + «w»*z]

/-- Log norm of a flag for the two signs of z². -/
def _root_.Bool.weightLog (short : Bool)  := if short then 0 else Real.log 2 / 2
end Shape
open Real
abbrev Qbar := AlgebraicClosure ℚ
def _root_.Function.primeSum (g : Nat.Primes → ℝ)  := ∑ᶠ p , g p * log p.val

/-- Budget, ex δ and frame size. Uses numerical upper bound
−2γ − 2 log (2π) < −4.65. -/
def _root_.Real.cyclicBudget q   := 2 * q.log + 2 * (q / C q 1 * q.log - log C q 1) - 4.65
abbrev LocalPred := (p : Nat.Primes) → ℝ → p.val.PadicAlgCl → ℝ → Prop
/-- A pair of conjugate local tests on the primitive rational ratio X/Y. -/
def _root_.Function.Global («Local» : LocalPred)  :=
  ∀ («X» Y : ℤ) q A g,
    Y ≠ 0 → «X» ≠ Y → 1 < q → q ≤ 2 → g.HasFiniteSupport →
    log (√‖ T «X» ℂ‖ + √‖ T Y ℂ‖) ≤ A →
    (∀ p : Nat.Primes, max ‖ T «X» p.val.PadicAlgCl‖ ‖ T Y p.val.PadicAlgCl‖ = 1 ∧
      ∀ r : p.val.PadicAlgCl, r^2 = «X» / Y →
        ∃ a b, «Local» p q r a ∧ «Local» p q (-r) b ∧ 2 * g p ≤ a + b) →
    9 ≤ A → Function.primeSum g ≤ A + log 2 + max 0 (log 4.001 + q.cyclicBudget)

/-! Convenience lemmas for prime sums and valuations. -/

open Real
structure HasPrimeSum (f : Nat.Primes → ℝ) x  where
  fin : f.HasFiniteSupport
  eq : f.primeSum = x

namespace HasPrimeSum
variable {f g x y}

lemma _root_.Nat.hasPrimeSumFactorization (n : ℕ) : HasPrimeSum (n.factorization ·.val) <| log n :=
    by
  constructor
  exact n.factorization.hasFiniteSupport.comp  (by simp)
    |>.comp_of_injective (g := fun p : Nat.Primes => p.val) Subtype.val_injective
  rw [log_nat_eq_sum_factorization]
  refine finsum_subtype_eq_finsum_cond (f := ν p n.factorization p * log
      p) Nat.Prime R finsum_cond_eq_sum_of_cond_iff _ J
  intro p hp
  have : n.factorization p ≠ 0
  simp_all
  apply iff_of_true _ <| Finsupp.mem_support_iff.mpr this
  by_contra h; simp_all

lemma two : HasPrimeSum (if ·.val = 2 then 1 else 0) <| log 2 := by
  simpa [Nat.prime_two.factorization, Finsupp.single_apply, eq_comm] using
      Nat.hasPrimeSumFactorization 2
