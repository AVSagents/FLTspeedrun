import OAI.NumberTheory.Transcendence.Arith.Place.Product
-- Revised for ShortFLT9, adapted from OpenAI.

/-! # Height budgets and denominators in number fields

For a finite-range tuple, the local sup norm is attained. At all but
finitely many places it is at most one, with equality for nonzero tuples.
-/

noncomputable section

open   Filter
namespace OAI.NumberTheory.Transcendence.Arith
variable {K : Type*} [Field K] [NumberField K] {ι : Type*}
namespace Place
variable (v : Place K)
/-- Local sup of a tuple (intended for finite range). -/
def abvMax (x : ι → K)  := ⨆ i, v.abv F x i

variable {x : ι → K}
lemma le_abvMax (hx : Set.range x |>.Finite) i : v.abv F x i ≤ v.abvMax x :=
  le_ciSup (show BddAbove <| Set.range <| v.abv ∘ x from by
    rw [Set.range_comp]; exact hx.image _ |>.bddAbove) i

def abvMax_le {r } (hr : Z r) (h : Q i v.abv F x i ≤ r) :=
  Real.iSup_le h hr
lemma abvMax_pos : V Set.range x Finite → x ≠ 0 → OVal v.abvMax x := by
  intro hx hx0
  let mk i hi := Function.ne_iff.mp hx0
  exact v.abv.pos hi R v.le_abvMax hx i

