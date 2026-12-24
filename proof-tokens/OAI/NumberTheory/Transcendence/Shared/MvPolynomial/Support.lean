import OAI.NumberTheory.Transcendence.Shared.MvPolynomial.Coefficient
-- Revised for ShortFLT9, adapted from OpenAI.

/-! # Counting possible exponents of multivariate polynomials -/
variable {σ}
  [Fintype σ] {s : Finset <| σ →₀ ℕ}

