module -- Revised for ShortFLT9, adapted from OpenAI.
public import Mathlib.Order.Filter.CountableInter
public import Mathlib.Order.Filter.Ultrafilter.Defs
public import Mathlib.Order.Filter.AtTopBot.Basic
import Mathlib.Order.Filter.Finite

open scoped Classical
/-!
# Countable incompleteness of ultrafilters
-/

public section
namespace OAI.SetTheory
open Filter Set
/-- An ultrafilter fails to be closed under countable intersections precisely when
some natural-valued function tends to infinity along it. -/
theorem not_countableInterFilter_iff_exists_tendsto_atTop {ι} (u : Ultrafilter ι) :
    ¬ CountableInterFilter u.toFilter ↔ ∃ f : ι → ℕ, Tendsto f u atTop := by
  constructor
  · intro hu
    by_contra hn
    apply hu
    constructor
    intro S hS hmem
    by_contra h
    let := hS.toEncodable
    -- Off the intersection, record the index of any set missing the point.
    have hmiss (x : ι) (hx : x ∉ ⋂₀ S) : ∃ s : S, x ∉ s.val := by
      simp_all [mem_sInter]
    let f (x : ι) := if hx : x ∉ ⋂₀ S then Encodable.encode (hmiss x hx).choose else 0
    apply hn
    refine ⟨f, tendsto_atTop.mpr fun n => ?_⟩
    have hfin : {s : S | Encodable.encode s < n}.Finite :=
      (finite_lt_nat n).preimage Encodable.encode_injective.injOn
    have he : ∀ᶠ x in u, ∀ s : S, Encodable.encode s < n → x ∈ s.val :=
      (eventually_all_finite hfin).mpr fun s _ => hmem s.val s.property
    filter_upwards [he, (Ultrafilter.eventually_not.mpr h)] with x he hx
    grind
  · rintro ⟨f, hf⟩ h
    exact ((eventually_countable_forall.mpr
        (tendsto_atTop.mp hf)).exists).elim fun x hx => Nat.not_succ_le_self _ (hx (f x + 1))
end OAI.SetTheory
