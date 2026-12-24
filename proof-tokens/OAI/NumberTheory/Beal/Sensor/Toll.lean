import OAI.NumberTheory.Beal.Profile.Existence
import OAI.NumberTheory.Beal.Sensor.Multiplexing
-- Revised for ShortFLT9, adapted from OpenAI.

/-! Capacities used in the cost proof. -/

noncomputable section
namespace OAI.NumberTheory.Beal.Sensor
open Cone OAI.NumberTheory.Transcendence.Arith ProbeCalculus Profile Asymptotic MeasureTheory
/-! Integrability for the stage radial measures. -/

section
variable [Bose] {«B»} [Field «B»] [CharZero «B»] {p} (L : LocalModel «B» p)
  (I b)

def μ_ae_pos := logHaar_ae_pos.filter_mono F ae_mono G L.bose.μ_le_logHaar I b
theorem integral_ready {f } : Radial 0 f → Integrable f G L.μ I b := by
  intro hf
  simpa using hf.integrable Res μ_ae_pos k L.bose.μ_Ici_lt_top I b
end

variable {K} [Field K] [NumberField K] {v : FinPlace K} {κ}
    (L : ScaledModel v κ) {f g}

/-- Space taken up by a scalar profile. -/
def _root_.OAI.NumberTheory.Beal.ScaledModel.sensorToll I  (f : ℝ → ℝ)  :=
  L.U.asymptoticMk ν «k» ∫ r, f r ∂ V L.lab «k».1 «μ» I F L.b «k».1
theorem len_win [L.WindowLaws] I : Radial 0 f → (L.win I .id 0 f).len = L.sensorToll I f := by
  intro hf
  simpa  [ScaledModel.sensorToll] using
    L.win_cap_μ  («S» := .id) hf

section Curve
variable [Bose] {N} {c : Curve N}

end Curve

theorem _root_.OAI.NumberTheory.Beal.ScaledModel.slot_defect [L.WindowLaws] p : Window 0 f → Window
    0 g → (L.view p .id 0 f).defect
    (L.view p .id 0 g) ≤
      L.U.asymptoticConst (p.J.mass * ∫ r, |f r - g r| ∂logHaar) := by
  intro hf hg
  have hi  := by
    simpa   using hf.logIntegrable.sub' hg.logIntegrable
  have : logHaar.Integrable ν r max (f r - g r) 0
  fun_prop
  rw [L.view_defect hf.toRadial hg.toRadial this, Nat.card_unique, Nat.cast_one, one_mul, const_le]
  refine mul_le_mul_of_nonneg_left G this.integral_mono hi.abs J measureReal_nonneg
  intro
  grind
end OAI.NumberTheory.Beal.Sensor

/-!
# Hinge reading on common seed

The bound
`ScaledModel.win_seed` is in fact equality by the general defect bound.
The only error, the seed shortfall, vanishes under zoom.
-/

namespace OAI.NumberTheory.Beal.ScaledModel
open OAI.NumberTheory.Transcendence.Arith Cone ProbeCalculus  Asymptotic
variable {K} [Field K] [NumberField K] {v : FinPlace K} {κ}
    (L : ScaledModel v κ) [Bose]

  {b : L.I → ℝ} (hb : ∃ g > 0, Q i L.b i = g * b i)
include hb
variable [L.WindowLaws]
