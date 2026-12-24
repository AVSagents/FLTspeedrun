import OAI.NumberTheory.Beal.Cyclic.FiberGlobal
/-
Adapted from OpenAI's Cyclic/Rational.lean and Cyclic/FiberNumbers.lean
at d8a83e95f278. Apache-2.0. ShortFLT9 modifies the proof to retain only the square construction
and exploit the stronger order hypotheses available in Fermat's equation.
-/

namespace OAI.NumberTheory.Beal.Cyclic.Fiber
open Real Shape

variable {U «V» m}
def _root_.Nat.Primes.fiber_ν : Nat.Primes → ℕ → ℝ := μ p U U.factorization p.val

