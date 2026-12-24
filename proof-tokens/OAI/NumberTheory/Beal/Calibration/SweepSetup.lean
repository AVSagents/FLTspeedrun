import OAI.NumberTheory.Beal.Calibration.SweepDefinitions
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
open  Real
namespace OAI.NumberTheory.Beal.Calibration
variable {K} [Field K] [NumberField K] {q A «J»}
namespace SweepData
variable (s : SweepData K q A «J»)
def labels [DecidableEq A] [Fintype «J»] a   :=
  Finset.univ.filter ν j a ∈ V s.reb j active

section
variable [DecidableEq A] [Fintype «J»]
end
variable (a )
/-- Clipped depths for tested rows. -/
def depth := max s.base <| s.h a

/-- Clipped depths for each rebate, i.e., through which the slot should count as overlap. -/
def level j   := max s.base <| s.reb j |>.f a
def vol := S σ s.len σ a
def band j   := s.reb j |>.slot.band
theorem base_le_depth a : s.base ≤ s.depth a := le_max_left ..
theorem base_le_level a j : s.base ≤ s.level a j := le_max_left ..

variable [Fintype A]
def leafCost  := 2 * s.base * s.P.angle.ω * S a log F Fintype.card V s.P.leaf a α

/-- Upper price entropy bill with `c` the per-depth error, `e` a further per-coordinate error. -/
def entropy c e   :=
  q * (s.P.angle.ω * S a C F s.depth a s.base * B F s.vol a c) +
  q * Fintype.card A * e

variable [DecidableEq A] [Fintype «J»]
def markerCost  :=
  2 * q * s.P.angle.ω * S a ∑ j ∈ s.labels a,
    V s.P.angle.leaf F s.band j len * C s.top s.base
variable (H )
/-- Reward by supplying fresh jets jointly through `H`. -/
def reward := q * s.P.angle.ω * S a ∑ j ∈ s.labels a, 2 * V s.band j len * C H s.base

/-- Cost to raise all fresh jets from rebated to full depth. -/
def padding :=
  q * s.P.angle.ω * S a ∑ j ∈ s.labels a, 2 * V s.band j len * C H G s.level a j

namespace Valid
variable {g} {s : SweepData K q A «J»} (hs : s.Valid g)
include hs
def base_nonneg := hs.base.1
def depth_le a := hs.base.2.max_le F hs.depth a

