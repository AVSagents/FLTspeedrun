-- Revised for ShortFLT9, adapted from OpenAI.
import OAI.NumberTheory.Transcendence.Arith.Place.Padic

/-!
Fixed embedding at a finite place, abbreviating `PPlace.embedding`.
-/

noncomputable section
namespace OAI.NumberTheory.Transcendence.Arith
scoped instance (p : Nat.Primes) : Fact p.val.Prime := .«mk» p.property

namespace FinPlace
variable {K} [Field K] [NumberField K] (v : FinPlace K)
def embedding  := PPlace.embedding mk v rfl
@[simp] lemma norm_embedding x : ‖v.embedding x‖ = v.abv x :=
  PPlace.norm_embedding ..
