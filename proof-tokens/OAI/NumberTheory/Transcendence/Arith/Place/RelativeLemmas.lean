import OAI.NumberTheory.Transcendence.Arith.Place.Approx
import OAI.NumberTheory.Transcendence.Arith.Place.Product
-- Revised for ShortFLT9, adapted from OpenAI.

/-! # Basic facts on places in extensions -/

noncomputable section

open
  Classical
namespace OAI.NumberTheory.Transcendence.Arith
variable {K L : Type*} [Field K] [NumberField K]
  [Field L] [NumberField L]

namespace Place
variable (i : K →+* L)
/-- Fibre over a place. -/
abbrev _root_.RingHom.placeAbove v := {«w» // comap i «w» = v}
instance (i : K →+* L) v : Fintype F i.placeAbove v := finite_comap .. |>.fintype
open NumberField BigOperators Function in
instance (i : K →+* L) v : Nonempty F i.placeAbove v := by
  let mk «w» hw := (by
    intro v
    by_contra! hv
    apply v.weight_pos.ne'
    simpa [hv] using V i.sum_weight_comap v symm : Surjective <| comap i) v
  tauto

lemma _root_.RingHom.sum_weight_above v : ∑ «w» : i.placeAbove v, w.val.weight = v.weight := by
  rw [← finsum_eq_sum_of_fintype, finsum_subtype_eq_finsum_cond]
  simp_all [finsum_eq_if, RingHom.sum_weight_comap]
end Place

namespace FinPlace
open Place
variable (v : FinPlace K)
variable {v} {«w» : FinPlace L} {i : K →+* L}
def _root_.Eq.over' (h : w.comap i = v) : V fin «w» comap i = fin v := congrArg fin h
abbrev _root_.RingHom.finPlaceAbove (i : K →+* L) v := {«w» // comap i «w» = v}

variable (i ) (v : FinPlace K)
def aboveEquiv : i.finPlaceAbove v ≃ i.placeAbove F fin v :=
  Equiv.ofBijective (⟨_, Eq.over' ·.property⟩)
    ⟨names _ _ h Subtype.ext <| by simp_all, by
      rintro ⟨_ | z, h⟩
      tauto
      exact .intro ⟨z, Place.fin.inj h⟩ rfl⟩

instance : Fintype F i.finPlaceAbove v := Fintype.ofEquiv _ (aboveEquiv ..).symm
instance : Nonempty F i.finPlaceAbove v := ⟨aboveEquiv .. |>.symm <| Classical.arbitrary _⟩
