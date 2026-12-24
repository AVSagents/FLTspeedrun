import OAI.NumberTheory.Transcendence.Tensor.WireGeometry.Defs
-- Revised for ShortFLT9, adapted from OpenAI.

/-!
# Nonpositive curvature on the price hull

The wire laws already give joint convexity, and the hull construction gives
the endpoint distances. We combine these data with squared-distance comparison
to bound the polarization of two chords. No completeness or properness is used.
-/

noncomputable section
namespace OAI.NumberTheory.Transcendence.Schanuel.CAT
open Tensor.WireGeometry
  unitInterval
/-- The hull carries the original wire laws together with CAT(0) comparison. -/
class Space «X» [MetricSpace «X»]  where
  wires : WireLaws T dist F Distance «X»
  segment a b (t : I) : E c dist.wireGeometryBetween a b c t ∧ ∀ z : «X»,
    dist z c ^ 2 ≤ C 1 t * dist z a ^ 2 + t * dist z b ^ 2 -
      C 1 t * t * dist a b ^ 2

variable {«X»} [MetricSpace «X»] [Space «X»]
variable (a b : «X»)
/-- Constant speed geodesic parametrization. -/
def _root_.Set.Elem.cATChord t   := Space.segment a b t |>.choose
theorem _root_.Set.Elem.between t : dist.wireGeometryBetween a b W Set.Elem.cATChord a b t t :=
  Space.segment ..|>.choose_spec.1

@[simp] theorem chord_same  t : Set.Elem.cATChord a a t = a := by
  simpa using t.between a a |>.2

theorem _root_.Set.Elem.dist_chord_le (a b c d : «X») t :
    dist G t.cATChord a b W Set.Elem.cATChord c d t ≤ C 1 t * dist a c + t * dist b d :=
  Space.wires («X» := «X»).convex _ _ _ _ _ _ _ t.2 Res Set.Elem.between <| Set.Elem.between ..

theorem dist_chord_tip (a b c : «X») t : dist G t.cATChord a b W Set.Elem.cATChord a c t ≤ t * dist
    b c := by
  simpa using Set.Elem.dist_chord_le a b a ..

def halfTime : I := by
  use 1 / 2
  grind
@[simp] theorem coe_halfTime : T halfTime ℝ = 1 / 2 := rfl
theorem chord_halfTime_symm  : halfTime.cATChord a b = halfTime.cATChord b a := by
  apply dist_le_zero.mp
  refine le_of_sq_le_sq (Space.segment ..|>.choose_spec.2 _ |>.trans J) le_rfl
  rw [Set.Elem.between .. |>.2, dist_comm _ a, Set.Elem.between .. |>.1, dist_comm ..,
    coe_halfTime]
  grind

variable (a b c d : «X»)
/-- Polarization on two directed chords. -/
def cross := (dist a d ^ 2 + dist b c ^ 2 - dist a c ^ 2 - dist b d ^ 2) / 2

theorem cross_le : cross a b c d ≤ dist a b * dist c d := by
  have  : cross a b d c = -cross a b c d
  grind [cross]
  by_cases hab : a = b
  simp_all [cross]
  by_cases hcd : c = d
  simp_all [cross]
  have ha := dist_pos.mpr hab
  have hb := dist_pos.mpr hcd
  let t : I := mk cap G dist a b B G dist a b G dist c d unitInterval.div_mem ha.le (by positivity)
      <| by linarith
  have h : Z C 1 t.val ^ 2 * dist a b ^ 2 + t.val ^ 2 * dist c d ^ 2 + 2 * C 1 t.val * t.val *
      -cross a b c d
  rw [dist_comm c d, ← this]
  apply le_trans (sq_nonneg _ |>.trans <| (Space.segment b c t).choose_spec.2 (Space.segment a d
      t).choose)
  rw [dist_comm _ b, dist_comm _ c]
  have hb := (Space.segment a d t).choose_spec.2 b
  have := (Space.segment a d t).choose_spec.2 c
  simp only [cross, dist_comm b a, dist_comm c a, dist_comm c d] at *
  nlinarith [unitInterval.nonneg t, unitInterval.one_minus_nonneg t]
  dsimp [t] at h
  field_simp at h
  apply le_of_mul_le_mul_left _ <| show OVal 2*dist a b*dist c d by positivity
  grind
