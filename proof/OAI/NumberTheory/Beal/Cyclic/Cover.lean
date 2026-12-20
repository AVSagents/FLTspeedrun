module -- Square frame for ShortFLT, adapted from OpenAI.

public import Mathlib.Data.Fin.VecNotation
public import Mathlib.Analysis.SpecialFunctions.Pow.Real

@[expose] public section
noncomputable section
set_option autoImplicit false

namespace OAI.NumberTheory.Beal.Cyclic

scoped instance (p : Nat.Primes) : Fact p.val.Prime := ⟨p.property⟩

inductive Shape
  | square
  deriving DecidableEq

namespace Shape

def n : Shape → ℕ
  | .square => 2

def e : Shape → ℕ
  | .square => 0

/-- The cyclotomic identity α² + e α + 1 = 0. -/
def Root (s : Shape) {K : Type*} [Field K] (w : K) : Prop :=
  w^2 + (s.e : K) * w + 1 = 0

def row (s : Shape) {K : Type*} [Field K] (w z : K) : Fin 2 → K :=
  ![1 - z, w - (-w - s.e)*z]

def delta (s : Shape) : ℝ :=
  Real.log (Real.sqrt (4 - (s.e : ℝ)^2))

/-- Log norm of flag. Shorter if z^n=1, longer if z^n=-1. -/
def weightLog : Shape → (short : Bool) → ℝ
  | .square, true => 0
  | .square, false => Real.log 2 / 2

end Shape

end OAI.NumberTheory.Beal.Cyclic
