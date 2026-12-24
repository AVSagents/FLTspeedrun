import FLT.Terms
-- Revised for ShortFLT6, adapted from OpenAI.

/-! # Principal-minor form of Cauchy–Binet

Taking the leading coefficient after swapping the factors in det(1+XAB)
gives the required sum over subsets without choosing enumerations. -/

namespace OAI.NumberTheory.Transcendence.CauchyBinet
open  Polynomial
variable {«R» m n : Type*} [CommRing «R»]
  [Fintype m] [Fintype n] [DecidableEq m] [DecidableEq n]

