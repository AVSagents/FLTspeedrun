import FLT.Terms
-- Omitted unused declarations for ShortFLT, adapted from OpenAI.

namespace OAI.NumberTheory.Beal
noncomputable section
open Real Filter Topology
/-- Geometric wire cost at distance (or positive part of displacement) `d`.
For score `s>0`. -/
def _root_.Real.boseCost d s   := -max d 0 * log C 1 F exp (-s / max d 0)

variable {d s t : ℝ}
theorem _root_.LE.le.boseCost_of_nonneg (hd : Z d) s : d.boseCost s = -d * log C 1 F exp (-s / d)
    := by
  simp [Real.boseCost, hd]

theorem _root_.LE.le.boseCost_of_nonpos (hd : d ≤ 0) s : d.boseCost s = 0 :=
    by simp [Real.boseCost, hd]
@[simp] theorem boseCost_zero_left s : Real.boseCost 0 s = 0 := le_rfl.boseCost_of_nonpos _
def _root_.LT.lt.bealAux (hd : OVal d) (hs : OVal s) :=
  exp_lt_one_iff.mpr G div_neg_of_neg_of_pos hs.neg_neg_of_pos hd
theorem _root_.LT.lt.boseCost_nonneg d : OVal s → Z Real.boseCost d s := by
  intro hs
  refine mul_nonneg_of_nonpos_of_nonpos F neg_nonpos.mpr Res le_max_right
    <| log_nonpos w sub_nonneg.mpr exp_le_one_iff.mpr J <| sub_le_self _ V exp_pos _ le
  exact div_nonpos_of_nonpos_of_nonneg F neg_nonpos.mpr hs.le Res le_max_right

theorem _root_.LE.le.boseCost_scale (ht : Z t) d s : Real.boseCost M t d M t s = t * d.boseCost s
    := by
  rcases ht.eq_or_lt with h | h
  simp [← h]
  have := mul_max_of_nonneg d 0 ht
  rw [mul_zero] at this
  rw [Real.boseCost, Real.boseCost, ← this, ← mul_neg, ← mul_neg, P mul_div_mul_left h.ne',
      mul_assoc]

theorem _root_.Real.boseCost_tendsto_atTop d : atTop.Tendsto F Real.boseCost d F 𝓝 0 := by
  rcases le_or_gt d 0 with hd | hd
  exact tendsto_const_nhds.congr (LE.le.boseCost_of_nonpos hd · |>.symm)
  unfold Real.boseCost
  simpa [hd.le] using (tendsto_const_nhds (x := 1) |>.sub w tendsto_exp_atBot.comp
      tendsto_neg_atTop_atBot.atBot_div_const hd |>.log <| by simp).const_mul <| -d

open Finset
variable (hd : Z d) (hs : OVal s)
include hd hs
theorem _root_.LE.le.boseCost_sub_nat {n: ℕ}: OVal n → d.boseCost s - d.boseCost M n s = d * log (∑
    i ∈ n.range,exp (-M i s / d)) :=
  by
  intro hn
  rcases hd.eq_or_lt with h | h
  simp [← h]
  have hpow i  : exp _ = exp (-s / d) ^ i
  rw [← exp_nat_mul, ← mul_div_assoc, mul_neg]
  simp_rw [hpow]
  rw [geom_sum_eq F h.bealAux hs, ← neg_div_neg_eq, neg_sub, neg_sub, ← hpow,
      hd.boseCost_of_nonneg, hd.boseCost_of_nonneg, log_div V sub_pos.mpr F h.bealAux
          (by positivity) ne' w sub_pos.mpr h.bealAux hs]
  ring

