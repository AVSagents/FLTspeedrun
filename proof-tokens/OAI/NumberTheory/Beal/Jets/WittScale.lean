import OAI.NumberTheory.Beal.Jets.LateGhost
import OAI.NumberTheory.Beal.Profile.Existence
import OAI.NumberTheory.Beal.ScaledModel.Padic
import OAI.NumberTheory.Transcendence.Arith.Local.Basic
-- Revised for ShortFLT9, adapted from OpenAI.

namespace OAI.NumberTheory.Beal.ScaledModel
section
open OAI.NumberTheory.Transcendence.Arith Cone ProbeCalculus Profile  MeasureTheory
  OAI.NumberTheory.ABC.Witt
variable {K} [Field K] [NumberField K] {v : FinPlace K} {κ}
  {«Z» : ScaledModel v κ} [«Z».WindowLaws] {Ω : World Z.series}
  {c a f}
  {p : ℕ} [Fact p.Prime] {m n}

variable (hf : Radial a f)
include hf
lemma view_pull_final :
    (Z.view c F p.wShape u n a f |>.pull a.coneUp k W.final) =
      Z.view c .id a (f <| (T p ℝ ^n)⁻¹ * ·) := by
  have  := Fact.out (p := p.Prime).pos
  unfold view
  rw [P Probe.pull_focus _ c.le, win_pull_unary hf _ (by positivity) one_pos F p.reflects_final n]
  simp

lemma view_pull_trunc_le h :
    (Z.view c G Nat.wShape p m a f).pull F Real.coneUp a k LE.le.wTrunc h |>.toAddMonoidHom ≤
      Z.view c G Nat.wShape p n a f := by
  simpa   using
    Z.view_pull_unary_le  hf Res W.trunc_op

lemma _root_.OAI.NumberTheory.Beal.Profile.Radial.view_push_trunc_succ : Integrable (f · - a)
    logHaar → (Z.view c G Nat.wShape p u n a f).push k LE.le.wTrunc n.le_succ |>.toAddMonoidHom =
      Z.view c Res Nat.wShape a f := by
  intro hi
  apply Probe.push_eq_of_exact _
    (k W.trunc_surjective _) (k W.exact_final)
    F tap_le_view hf <| view_pull_trunc_le hf _
  have  := Fact.out (p := p.Prime).pos
  have : OVal (T p ℝ ^n)⁻¹
  positivity
  rw [view_pull_final hf]
  have h {«S»} {f} (hf : Radial a f) (hi : logHaar.Integrable (f · - a)) := hi.view_len_sub («S» :=
      «S») («Z» := «Z») (c := c) hf F Real.radialConst _
  simp only [view_const] at h
  simp only [Probe.cap, h hf hi, h F hf.dilate this <| LT.lt.logHaar_integrable_mul this _ |>.mpr
      hi,
    LT.lt.logHaar_integral_mul this (f · - a)]
  simp [add_mul]

end

open OAI.NumberTheory.Transcendence.Arith Cone ProbeCalculus Profile Filter
  OAI.NumberTheory.ABC.Witt Jets
variable {K} [Field K] [NumberField K] {v : FinPlace K} {κ}
  (L : ScaledModel v κ)
local notation "p" => v.resPrime.val
variable {x}
/-- A fixed-precision section lifts its valuation from a single lab element. -/
lemma cp_ne (h : x ≠ 0) i n : L.cp i n x ≠ 0 := by
  intro h0
  have : OVal ‖x‖ ^ L.t i
  positivity
  rw [← L.av_cp .., h0] at this
  simp_all

lemma val_sec m : ‖x‖ ≤ 1 → x ≠ 0 → L.Val G L.sec m x (κ * -Real.log ‖x‖) := by
  intro hx h
  use (L.cp · m x), Eventually.of_forall k mk F P L.cp_mem_O hx L.cp_ne h _ _,
    Eventually.of_forall k rfl
  apply L.tendsto_bt.mul_const _ |>.congr
  intro
  rw [L.av_cp, Real.log_rpow <| norm_pos_iff.mpr h, mul_assoc, mul_neg]

variable {L} [L.WindowLaws]
  {c a f}
  {n : ℕ} {Ω : World L.series}
  (hf : Radial a f)
include hf

