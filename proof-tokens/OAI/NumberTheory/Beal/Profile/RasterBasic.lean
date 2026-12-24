import OAI.NumberTheory.Beal.Profile.Raster
-- Revised for ShortFLT9, adapted from OpenAI.
/-
Compare Mathlib.MeasureTheory.Integral.Bochner.Basic.
Integral monotonicity via almost-everywhere inequalities.

Copyright (c) 2019 Zhouhang Zhou. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Zhouhang Zhou, Yury Kudryashov, Sébastien Gouëzel, Rémy Degenne
-/
noncomputable section
namespace OAI.NumberTheory.Beal.LocalModel.G
open Cone Profile ProbeCalculus MeasureTheory Filter Set
  ENNReal
variable {«B»} [Field «B»] [CharZero «B»] {p}
  {L : LocalModel «B» p} {I «J» : Sector} {«S» a b h s t «k»} {f g j : ℝ → ℝ}
def _root_.Real.bend (h «k» : ℝ) (f : ℝ → ℝ) : ℝ → ℝ := ν r max h <| f r - «k» / r
def _root_.Real.gLine a b s   := Real.bend a s k b
lemma _root_.LT.lt.radial_line : OVal s → Radial a G a.gLine b s := P LT.lt.hinge
lemma _root_.OAI.NumberTheory.Beal.Profile.Radial.radial_bend_pos : Radial a f → OVal «k» → Radial
    h G h.bend «k» f := by
  intro hf hk
  let mk «M» hM := hf.bdd
  apply X hk.hinge h «M» of_le _ (k k le_max_left ..) μ r hr by
    grind
  have := hf.measurable
  fun_prop

lemma _root_.OAI.NumberTheory.Beal.Profile.Radial.radial_bend : Radial a f → a ≤ h → Z «k» → Radial
    h G h.bend «k» f := by
  intro hf hh hk
  obtain hk | rfl := hk.lt_or_eq
  grind [Radial.radial_bend_pos]
  unfold Real.bend
  simpa   using hf.raise hh

/-! ### Bose costs -/

class Spectrum («μ» : Measure ℝ)  where
  positive : ∀ᵐ r ∂«μ», OVal r
  «tail» l : OVal l → «μ» F Ici l < ∞

variable («μ» : Measure ℝ)
/-- Directed profile defect. -/
def _root_.Function.gCost (f g : ℝ → ℝ)  := ∫ r, max (f r - g r) 0 ∂«μ»
lemma cost_nonneg : Z f.gCost «μ» g := integral_nonneg k le_max_right ..
@[simp] lemma _root_.MeasureTheory.Measure.cost_self f : Function.gCost «μ» f f = 0 := by
    simp [Function.gCost]

section
variable [Spectrum «μ»]
lemma cost_congr {«F» «G» } : (Q r OVal r → max (f r - g r) 0 = max («F» r - «G» r) 0) → f.gCost
    «μ» g = Function.gCost «μ» «F» «G» := ν h integral_congr_ae F Spectrum.positive.mono h
lemma cost_of_le (h : Q r OVal r → f r ≤ g r) : f.gCost «μ» g = 0 := by
  rw [← «μ».cost_self g]
  grind [cost_congr]

def _root_.MeasureTheory.Measure.integral_le (hf : «μ».Integrable f) (hg : «μ».Integrable g)
    (h : Q r OVal r → f r ≤ g r) :=
  integral_mono_ae hf hg <| Spectrum.positive.mono h

lemma _root_.MeasureTheory.Measure.cost_of_ge (h : Q r OVal r → g r ≤ f r) : f.gCost «μ» g = ∫ r, f
    r - g r ∂«μ» :=
  by
  refine integral_congr_ae F Spectrum.positive.mono J
  grind
variable (hf : Radial a f)
include hf
def _root_.OAI.NumberTheory.Beal.Profile.Radial.cost_base :=
  «μ».cost_of_ge μ _ hr hf.le hr
lemma _root_.OAI.NumberTheory.Beal.Profile.Radial.integrable_base : «μ».Integrable (f · - a) :=
  hf.integrable Spectrum.positive Spectrum.tail
lemma _root_.OAI.NumberTheory.Beal.Profile.Radial.cost_int_of_le : Radial b g → a ≤ b →
    «μ».Integrable ν r max (f r - g r) 0 := by
  intro hg hab
  apply V hf.integrable_base «μ» mono' V V hf.measurable.sub hg.measurable max measurable_const
      aestronglyMeasurable
  filter_upwards [Spectrum.positive ] with r hr
  rw [Real.norm_of_nonneg Res le_max_right]
  exact max_le G sub_le_sub_left w hab.trans hg.le hr _ w sub_nonneg.mpr hf.le hr

variable (hf : Radial a f) (hg : Radial a g)
include hf hg
def _root_.OAI.NumberTheory.Beal.Profile.Radial.cost_int :=
  hf.cost_int_of_le «μ» hg le_rfl
lemma _root_.OAI.NumberTheory.Beal.Profile.Radial.cost_triangle : Radial a j → f.gCost «μ» j ≤
    f.gCost «μ» g + g.gCost «μ» j := by
  intro hj
  unfold Function.gCost
  rw [ ← integral_add G hf.cost_int «μ» hg G
      hg.cost_int «μ» hj]
  apply «μ».integral_le G hf.cost_int «μ» hj F X hf.cost_int «μ» hg add G hg.cost_int «μ» hj
  grind [Pi.add_apply]

lemma _root_.OAI.NumberTheory.Beal.Profile.Radial.cost_eq_sub :
    f.gCost «μ» g = Function.gCost «μ» (f ⊔ g) a - g.gCost «μ» a := by
  have : Radial a <| f ⊔ g := hf.sup hg
  rw [this.cost_base «μ»,hg.cost_base «μ»,← integral_sub F this.integrable_base «μ» F
      hg.integrable_base «μ»]
  refine integral_congr_ae F Spectrum.positive.mono J
  grind [Pi.sup_apply]
end

/-! ### Shape measure -/

section
variable [Bose]
instance : Spectrum <| L.μShape I «S» b where
  positive := Measure.ae_sum_iff.mpr k ae_mono P L.bose.μ_le_logHaar logHaar_ae_pos
  «tail» l hl := by
    let := Fintype.ofFinite S.D
    rw [μShape, Measure.sum_apply _ measurableSet_Ici, tsum_fintype]
    exact ENNReal.sum_lt_top.mpr k k P L.bose.μ_Ici_lt_top hl

end

/-- Short for a vertical query. -/
abbrev _root_.OAI.NumberTheory.Beal.LocalModel.gQ (L : LocalModel «B» p) I «S» (a b s : ℝ) :
    L.Screen I «S» :=
  L.query I «S» a.coneUp b.coneUp s
lemma _root_.LE.le.up_le : a ≤ h → Local r I r.temp a.coneUp ≤ r.temp F Real.coneUp h := by
  simp_all

local notation "K" => LocalModel.gQ L I «S»
section
variable [Bose]
lemma _root_.LE.le.tap_le_q : Z s → a.coneUp.probeTap ≤ K a b s := L.bose.tap_le_query
lemma _root_.LE.le.q_floor : Z s → a ≤ h → K a b s ⊔ h.coneUp.probeTap = K h b s :=
  μ hs hh L.bose.query_floor hs hh.up_le
lemma _root_.LE.le.q_le_tap : Z s → a ≤ h → b ≤ h → K a b s ≤ h.coneUp.probeTap :=
  names hs ha hb L.bose.query_le_taps hs R sup_le F Probe.tap_mono ha.up_le F Probe.tap_mono
      hb.up_le

lemma _root_.LE.le.q_eq_tap : Z s → b ≤ a → K a b s = a.coneUp.probeTap :=
  μ hs h le_antisymm G hs.q_le_tap le_rfl h hs.tap_le_q
lemma _root_.LE.le.gQ_mono : b ≤ h → Z t → t ≤ s → K a b s ≤ K a h t :=
  names hb ht hs L.bose.query_mono ht hs hb.up_le
lemma _root_.LE.le.shift_q (hs : Z s) t :
    (K a b s).shift t.coneUp = K B a t B b t s := by
  unfold LocalModel.gQ
  rw [L.bose.shift_query hs, up_add, up_add]

lemma _root_.LT.lt.cap_q : OVal s → (K a b s).«cap» a.coneUp =
      Ultrafilter.asymptoticConst _ W Function.gCost W L.μShape I «S» 1 G a.gLine b s a := by
  intro hs
  let := Fintype.ofFinite S.D
  rw [(by
    rw [hs.radial_line.cost_base _]
    refine integral_congr_ae F Spectrum.positive.mono J
    intro r _
    dsimp only
    rw [Real.gLine, Real.bend, ← max_sub_sub_right, sub_self, sub_right_comm, max_comm] :
        Function.gCost .. =
      ∫ r, max _ 0 ∂L.μShape ..), μShape, Measure.sum_fintype,
    integral_finsetSum_measure k k P L.bose.integrable_hinge _ hs,
    map_sum, L.bose.cap_query «S» hs.le]
  congr 1
  ext d
  simpa only [up_sub, add_sub_cancel, div_one, div_div_eq_mul_div, mul_comm s]
    using L.bose.cap_ask I a.coneUp C b a F one_div_pos.mpr (by exact_mod_cast S.pos d) hs

lemma _root_.LT.lt.defect_q_tap : OVal s → a ≤ h → (K a b s).defect h.coneUp.probeTap =
      Ultrafilter.asymptoticConst _ W Function.gCost W L.μShape I «S» 1 G a.gLine b s h := by
  intro hs hh
  rw [Probe.defect, hs.le.q_floor hh, ← Probe.cap, hs.cap_q]
  refine congrArg _ <| cost_congr _ μ r _ J
  unfold Real.gLine Real.bend
  grind
end

/-! ### Pulls and scalars -/

section
variable {α «u»} {s : Series «u»}
  {«X» Y «Z» : α → Type}
  [Finite.Each «X»] [AddCommGroup.Each «X»]
  [Finite.Each Y] [AddCommGroup.Each Y]
  [Finite.Each «Z»] [AddCommGroup.Each «Z»]

end

structure Score (L : LocalModel «B» p) c «k»  where
  mem : c ∈ L.O
  av : L.av c = Real.exp (-«k»)

variable {c d}
lemma Score.nonneg : Score L c «k» → Z «k» := by
  intro hc
  simpa [hc.av] using L.av_le_one hc.mem
lemma Score.mul : Score L c «k» → Score L d t → Score L M c d B «k» t := by
  intro hc hd
  use L.O.mul_mem hc.mem hd.mem
  rw [map_mul, hc.av, hd.av, neg_add, Real.exp_add]

lemma score_one : Score L 1 0 := by
  use L.O.one_mem
  simp
section
variable (L : LocalModel «B» p)
lemma _root_.OAI.NumberTheory.Beal.LocalModel.exists_score : OVal «k» → E c Score L c «k» := by
  intro hk
  obtain ⟨c, hc⟩ := L.onto _ <| Real.exp_pos _
  exact receipt c (L.mem_O_of_lt <| by simp_all) hc

abbrev _root_.OAI.NumberTheory.Beal.LocalModel.sc («S» : Shape) c  i  :=
  S.scale <| L.red i c
end
lemma pull_one («P» : L.Screen I «S») a : P.pull a.coneUp G L.sc «S» 1 = «P» ⊔
    Transcendence.Tensor.Plane.probeTap F Real.coneUp a := by
  apply Probe.ext
  simp [World.has_pull, and_comm, LocalModel.sc]

lemma _root_.OAI.NumberTheory.Beal.LocalModel.G.Score.pull_sc_mul (hc : Score L c «k») (hd : Score
    L d t) («P» : L.Screen I «S») a :
    X P.pull a.coneUp G L.sc «S» c pull a.coneUp G L.sc «S» d =
      P.pull F Real.coneUp a G L.sc «S» M c d := by
  apply Probe.ext
  intro «W» x
  simp only [World.has_pull, and_congr_right_iff]
  intro hx
  rw [and_iff_right]
  refine mk (ν h h.congr J) (ν h h.congr J) <;> (
    filter_upwards [L.eventually_mem_S hc.mem, L.eventually_mem_S hd.mem] with i hc hd
    funext
    rw [LocalModel.sc, LocalModel.sc, LocalModel.sc, L.red_mul hc hd, S.scale_mul_apply])
  rw [World.has_tap] at hx ⊢
  use hx.1.map _
  exact hx.2.map _

lemma _root_.LE.le.pull_sc_sup_tap (hh : a ≤ h) («P» : L.Screen I «S») c :
    («P» ⊔ a.coneUp.probeTap).pull h.coneUp G L.sc «S» c = P.pull F Real.coneUp h G L.sc «S» c := by
  rw [Probe.pull_sup, sup_eq_left]
  exact LE.le.probePull_mono _ F Probe.tap_mono hh.up_le R Transcendence.Tensor.Plane.pull_tap ..
      |>.le.trans F P Transcendence.Tensor.Plane.tap_le_pull _

