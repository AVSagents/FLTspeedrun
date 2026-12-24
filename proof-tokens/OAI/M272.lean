import OAI.NumberTheory.Beal.Calibration.SweepProtocol
import OAI.NumberTheory.Beal.Residue.Norm
import OAI.NumberTheory.Beal.Rate.Tactic
-- From OAI/NumberTheory/Beal/Calibration/SweepPrime.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
-- From OAI/NumberTheory/Beal/Calibration/SweepInstantiate.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Beal.Calibration
open NumberField Real
section
variable {K : Type} [Field K] [NumberField K]
open OAI.NumberTheory.Transcendence.Arith Filter
namespace Sweep
/-- Desired properties of a sweep place. -/
structure PrimeOK (g : Rate) (v : FinPlace K)  where
  large : exp M 2 F g.r 70000 ≤ v.resPrime.val
  small : ∀ (σ : K →+* ℂ) (z : ModO K <| v.resPrime.val ^ 2),
    ‖σ <| Module.Basis.modORep F RingOfIntegers.basis K z‖ ≤ exp F g.r 490000
variable {g} {v : FinPlace K}

end Sweep
end
variable {K} [Field K] [NumberField K] {q A «J»}
namespace SweepData
open Sweep OAI.NumberTheory.Transcendence.Arith Filter
variable {g} {v : FinPlace K}

/-- Tile noise: one residue class mod the square. -/
abbrev _root_.OAI.NumberTheory.Transcendence.Arith.FinPlace.sweepDataTile (v : FinPlace K) : Noise
    K where
  α := ModO K <| v.resPrime.val ^ 2
  play := Module.Basis.modORep <| RingOfIntegers.basis K

/-- Containing band. -/
def _root_.OAI.NumberTheory.Beal.Rate.sweepDataSpan (g : Rate) : Band := ⟨exp <| -g.r _,
    exp <| g.r 70000,
    exp_pos _,
    exp_lt_exp.mpr w neg_lt_self_iff.mpr g.r_pos _⟩

variable [Fintype A] [DecidableEq A] [Fintype «J»]
  {s : SweepData K q A «J»}
  (hs : s.Valid g)
include hs

theorem Valid.slot_le j : (s.reb j).slot.band ≤ g.sweepDataSpan :=
  Band.le_iff.mpr mk F hs.freq_lo j hs.freq_hi j

theorem Valid.slot_injective : Function.Injective (s.reb · |>.slot) := by
  intro j «k» h
  dsimp at h
  by_contra hne
  have := hs.apart j «k» hne
  have := Band.lo_mem (s.reb j).slot.band |>.2
  grind

theorem Valid.base_le_top : s.base ≤ s.top := by
  simpa  [hs.top] using hs.base.2.trans <| g.r_strictMono.monotone <| by decide

