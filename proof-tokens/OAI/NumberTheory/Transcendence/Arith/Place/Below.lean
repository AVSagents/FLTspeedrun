import OAI.NumberTheory.Transcendence.Arith.Place.Padic
-- Revised for ShortFLT9, adapted from OpenAI.

/-!
# Sets of places above finite primes
-/

noncomputable section
namespace OAI.NumberTheory.Transcendence.Arith
variable (K) [Field K] [NumberField K]
  {L } [Field L]
/-- Finite places over `p`. -/
def _root_.Nat.pPlaces p   := Nat.finite_resPrime K p |>.toFinset

variable {K}
@[simp] lemma mem_pPlaces {v p } : v ∈ Nat.pPlaces K p ↔ v.resPrime.val = p :=
  Set.Finite.mem_toFinset _

