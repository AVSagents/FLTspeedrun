import OAI.NumberTheory.Transcendence.Arith.Place.Padic
-- Revised for ShortFLT9, adapted from OpenAI.

/-! # Approximation and fractional ideals

* Strong approximation at finite places after clearing denominators.
* Fractional ideals via their box radii: membership, factorization,
  absolute norm.
-/

open NumberField Function Filter IsDedekindDomain
  nonZeroDivisors
namespace OAI.NumberTheory.Transcendence.Arith
variable {K} [Field K] [NumberField K]
namespace FinPlace

end FinPlace

/-! ### Fractional ideals and radii -/

open FractionalIdeal
-- Name with no local notation involving section variables.
abbrev FracIdeal K [Field K] [NumberField K] := FractionalIdeal (𝓞 K)⁰ K

namespace FinPlace
open Real

