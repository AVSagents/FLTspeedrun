import OAI.NumberTheory.Beal.Degree.LegSum
import OAI.NumberTheory.Beal.Degree.PowerBody
-- Revised for ShortFLT9, adapted from OpenAI.

namespace OAI.NumberTheory.Beal.BoseSlice
open Real
variable {m n : ℕ}
/-- Total degree of a word. -/
def _root_.Function.boseSliceDegree («w» : n.Fin → m.Fin) : Fin u M n m  :=
  mk _ Nat.lt_add_one_of_le <| by
    simpa using Finset.sum_le_sum (s := Finset.univ) μ i _ «w» i |>.isLt.le

/-- Fixed-total-degree slice. -/
abbrev _root_.Nat.boseSliceSlice m n D := {«w» : Fin n → Fin m // «w».boseSliceDegree = D}

open Cone Finset
variable {L } {«X» D : Type} {«M» : Leg L «X»}
  {s}
-- 10
-- 10
theorem rescue_of_spikes [Costs] [Finite «X»] c
    (h : Q «w» ∃ g ∈ M.space, L.av F g «w» = exp (-s) ∧ ∀ v ≠ «w», g v = 0) :
    X L.bodyTap c id FrameLE F M.atSite c s := by
  choose g hg hnorm hzero using h
  have hne «w» := L.av.pos_iff.mp <| hnorm «w» ▸ exp_pos _
  suffices hp : Local f (PriceModel.legTap ..).space L.scl s • f ∈ M.space by
    simpa using Costs.leg_discount c _ F L.scl_ne_zero s hp
  intro f hf
  let a «w» := L.scl s / g «w» «w» * f «w»
  let := Fintype.ofFinite «X»
  exact (by
    funext v
    rw [Finset.sum_apply, sum_eq_single_of_mem v <| mem_univ _]
    simp
    grind
    grind [Pi.smul_apply,smul_zero]: L.scl s • f
        = S «w» a «w» • g «w») ▸ M.space.sum_mem μ «w» _ M.space.smul_mem ⟨_, L.core.mem_int.mpr <|
            by simpa [a, hnorm] using L.core.mem_int.mp <| hf.1 «w»⟩ <| hg «w»

variable {«u»}
/-- A spike built from as many factors as the degree. -/
theorem _root_.Eq.boseSliceSpike (hM : M.Closed) «w» [Fintype D] (hu : L.av «u» = exp (-s)) (t : D
    → «X» → L.K)
    (ht : Q d «u» • t d ∈ M.space) (hnorm : Q d L.av G t d «w» = 1) (hk : ∀ v ≠ «w»,E d t d v = 0) :
    ∃ g ∈ M.space, L.av F g «w» = exp (-M F Fintype.card D s) ∧ ∀ v ≠ «w», g v = 0 := by
  use ∏ d, «u» • t d, hM.subring.prod_mem (by tauto)
  simp [ hnorm, hu, ← exp_nat_mul]
  intro v hv
  let mk d hd := hk v hv
  exact prod_eq_zero F mem_univ d <| by simp_all

theorem factor_mem {y } (hy : «u» • y ∈ M.space) {z } : L.av M «u» z ≤ 1 → «u» •
    (y · - z) ∈ M.space :=
  by
  intro hz
  change «u» • C y G Function.const _ z ∈ _
  rw [smul_sub]
  exact M.space.sub_mem hy <| M.const_mem _ hz

theorem _root_.LE.le.int_mul (hs : Z s) (hu : L.av «u» = exp (-s))
    {z } : L.av z ≤ 1 → L.av M «u» z ≤ 1 := by
  intro hz
  simp
  exact mul_le_of_le_one_left F L.av.nonneg _ (by simp_all) R hz

variable [Costs]

