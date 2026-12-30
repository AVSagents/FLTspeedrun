module -- Revised for ShortFLT9, adapted from OpenAI.
public import OAI.NumberTheory.Transcendence.Arith.Place.Approx
public import OAI.NumberTheory.Transcendence.Arith.Place.Product
import Mathlib.RingTheory.DedekindDomain.Different

/-! # Basic facts on places in extensions -/

@[expose] public noncomputable section

open NumberField Function Filter Topology
open scoped Classical
namespace OAI.NumberTheory.Transcendence.Arith
variable {K L : Type*} [Field K] [NumberField K]
  [Field L] [NumberField L]

namespace Place
/-- Fibre over a place. -/
abbrev Above (i : K →+* L) (v : Place K) := {w // comap i w = v}
instance (i : K →+* L) (v : Place K) : Fintype (Above i v) := (finite_comap i v).fintype
instance (i : K →+* L) (v : Place K) : Nonempty (Above i v) :=
    (comap_surjective i v).elim fun w hw => ⟨w, hw⟩

lemma sum_weight_above (i : K →+* L) (v : Place K) : ∑ w : Above i v, w.val.weight = v.weight := by
  rw [← finsum_eq_sum_of_fintype, finsum_subtype_eq_finsum_cond]
  simp_all [finsum_eq_if, sum_weight_comap]
end Place

namespace FinPlace
open Place
variable (v : FinPlace K)
variable {v} {w : FinPlace L} {i : K →+* L}

abbrev Above (i : K →+* L) (v : FinPlace K) := {w // comap i w = v}

variable (i : K →+* L) (v : FinPlace K)
def aboveEquiv : Above i v ≃ Place.Above i (fin v) :=
  Equiv.ofBijective (fun w => ⟨fin w.val, congrArg fin w.property⟩)
    ⟨fun _ _ h => Subtype.ext (Place.fin.inj (congrArg Subtype.val h)), by
      rintro ⟨_ | z, h⟩
      · cases h
      · exact ⟨⟨z, Place.fin.inj h⟩, rfl⟩⟩

instance : Fintype (Above i v) := Fintype.ofEquiv _ (aboveEquiv i v).symm
instance : Nonempty (Above i v) := ⟨(aboveEquiv i v).symm (Classical.arbitrary _)⟩
end FinPlace
end OAI.NumberTheory.Transcendence.Arith
