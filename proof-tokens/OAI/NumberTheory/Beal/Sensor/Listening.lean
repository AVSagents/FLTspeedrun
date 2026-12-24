import OAI.NumberTheory.Beal.ProbeCalculus.Raise
import OAI.NumberTheory.Beal.Profile.Existence
import OAI.NumberTheory.Beal.Sensor.Multiplexing
-- Revised for ShortFLT9, adapted from OpenAI.

/-!
# Listening lemmas

 Hear a profile on a scaled input by
listening through a different profile on the input (and conversely).
-/

/-! Further rules for raising readings. -/

namespace OAI.NumberTheory.Beal.ProbeCalculus
open Cone
variable {ι «u»} {L : Series «u»}
  {«X» Y : ι → Type} {I} {A : Env.Each «X»}

section
variable [Finite.Each Y] [AddCommGroup.Each Y]

variable [Finite.Each «X»] [Nonempty.Each «X»]
    {f t}

end

variable [Finite.Each «X»] [Nonempty.Each «X»] {t}
theorem _root_.LE.le.cost_tap_drift [Costs] : Z t → (t.coneUp.readTap k id : Read L A).cost =
      «u».asymptoticMk ν i V A i drift <| Real.coneUp t := by
  intro ht
  rw [← zero_add P Ultrafilter.asymptoticMk, ← Read.cost_bot  (A := A), ← (by
    refine le_bot_iff.mp <| Read.le_iff.mpr names «W» x hx J
    exact W.sees_tap.mpr mk hx.assigns hx.assigns.zero.cool <| by simp_all:
        (Transcendence.Tensor.Plane.readTap
        (-Real.coneUp t) k id: Read L A) = ⊥),
    Transcendence.Tensor.Plane.realizes_tap .. |>.cost, Transcendence.Tensor.Plane.realizes_tap ..
        |>.cost, ← Asymptotic.mk_add]
  simp [← Costs.cost_shift _ <| Transcendence.Tensor.Plane.sep_tap _ |>.add_right _, add_comm]
end OAI.NumberTheory.Beal.ProbeCalculus

namespace OAI.NumberTheory.Beal.Sensor
open Cone OAI.NumberTheory.Transcendence.Arith ProbeCalculus Profile
variable {K} [Field K] [NumberField K] {v : FinPlace K} {κ}
  {L : ScaledModel v κ} {«W» : World L.series} {c I f a x}
theorem has_piece_iff (hx : W.Typed c.J x) :
    W.Has (L.view c .id a f) x ↔ W.Has (L.win c.J .id a f) x := by
  simp [← L.view_res, c.le.has_res,hx]

variable [L.WindowLaws] {«u» d}
-- 22
/-- Assuming the floor, listening on the input is equivalent to hearing
on the output. -/
theorem _root_.OAI.NumberTheory.Beal.Profile.Radial.has_mul_iff : Radial 0 f → Z a → L.Val «u» d →
    W.Typed c.I x → W.At a.coneUp x → (W.Has (L.view c .id 0 f) (μ «k» «w» «u» «k» * x «k» «w») ↔
      V W.shift (-a.coneUp) Has (L.view c .id 0 G f.sensorListen a d) x) := by
  intro hf ha hu hx ht
  have : W.At F Real.coneUp 0 x
  apply ht.cool
  simp_all
  have H := L.view_pull_scale (c := c) («S» := .id) hf hu
  unfold ScaledModel.view at H
  rw [← World.has_shift («W» := W.shift (-a.coneUp)) (a := a.coneUp), World.shift_shift,
      neg_add_cancel, World.shift_zero, L.view_shift G hf.radial_listen ha hu.nonneg, zero_add, (by
    grind [Function.sensorListen] : (ν r Function.sensorListen .. + a) =
      ν r max a <| max 0 <| f r - d / r),
    ScaledModel.view, ScaledModel.view, ← ScaledModel.win_raise F hf.tilt hu.nonneg ha, ←
        c.le.focus_raise _ (a := Real.coneUp 0) (by simp_all), ← H,
    World.has_sup, World.has_pull]
  simp_all [World.has_tap]

/-- Automatic listening when no positive depths are requested. -/
theorem _root_.OAI.NumberTheory.Beal.Profile.Radial.has_mul_auto: Radial 0 f → Z a → L.Val «u» d →
    W.Typed c.I x → W.At a.coneUp x →
    (Q r OVal r → f.sensorListen a d r = 0) → W.Has (L.view c .id 0 f) μ «k» «w» «u» «k» * x «k»
        «w» :=
  by
  intro hf ha hu hx ht h
  rw [hf.has_mul_iff ha hu hx ht,
    L.view_congr G hf.radial_listen ha hu.nonneg F Real.radialConst _ h,
    L.view_const, World.has_tap, World.shift_typed, World.shift_at,
    sub_neg_eq_add, up_zero, zero_add]
  grind
