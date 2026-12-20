module -- Square frame for ShortFLT, adapted from OpenAI.

public import OAI.NumberTheory.Beal.Cyclic.Cover
public import Mathlib.NumberTheory.Padics.Complex
public import Mathlib.Algebra.FiniteSupport.Basic

@[expose] public section
noncomputable section
set_option autoImplicit false

namespace OAI.NumberTheory.Beal.Cyclic

open Real

abbrev Qbar := AlgebraicClosure ℚ

def primeSum (g : Nat.Primes → ℝ) : ℝ :=
  ∑ᶠ p : Nat.Primes, g p * log p.val

/-- Budget, ex δ and frame size. Uses numerical upper bound
−2γ − 2 log (2π) < −4.83. -/
def budget (q : ℝ) : ℝ :=
  2 * log q + 2 * (q / (q-1) * log q - log (q-1)) - 4.83

abbrev LocalPred :=
  Shape → (p : Nat.Primes) → ℝ → PadicAlgCl p.val → ℝ → Prop

def padVal {p : ℕ} [Fact p.Prime] (x : PadicAlgCl p) : ℝ :=
  -log ‖x‖ / log p

def Shape.padMin (s : Shape) {p : ℕ} [Fact p.Prime] (a b : PadicAlgCl p) : ℝ :=
  2 / s.n * min (padVal a) (padVal b)

open Shape

def Global (Local : LocalPred) : Prop :=
  ∀ (w : Qbar)
    {ι : Type} [Fintype ι] [Nonempty ι]
    (a b : ι → Qbar) (q A : ℝ) (g cap : Nat.Primes → ℝ),
    square.Root w →
    (∀ i, a i / b i ≠ 0 ∧ a i / b i ≠ 1 ∧ a i / b i ≠ -1) →
    (∀ i, ∃ X Y : ℤ, (a i / b i)^2 = (X : Qbar) / Y) →
    1 < q →
    g.HasFiniteSupport → cap.HasFiniteSupport →
    (∀ i (σ : Qbar →+* ℂ),
      log (‖σ (a i)‖ ^ ((2:ℝ)/square.n) + ‖σ (b i)‖ ^ ((2:ℝ)/square.n)) ≤ A) →
    (∀ (p : Nat.Primes) (σ : Qbar →+* PadicAlgCl p.val),
      ∃ d : ι → ℝ,
        (∀ i, Local square p q (σ (a i) / σ (b i)) (d i) ∧
          square.padMin (σ (a i)) (σ (b i)) ≤ cap p) ∧
        Fintype.card ι * g p ≤
          ∑ i, (d i + square.padMin (σ (a i)) (σ (b i)))) →

    9 + primeSum cap ≤ A →
    primeSum g ≤
      A + square.delta + max 0 (log 4.001 + budget q)

end OAI.NumberTheory.Beal.Cyclic
