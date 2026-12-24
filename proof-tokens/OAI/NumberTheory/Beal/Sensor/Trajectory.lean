import OAI.NumberTheory.Beal.Sensor.Multiplexing
-- Revised for ShortFLT9, adapted from OpenAI.

/-!
# Limiting regions for noise

 The parameters ensure that the
`lead` (leading coefficient of the noise lines) is minimized in slot
`j` on the corresponding band, with the terminal slot taking the tail.
-/

noncomputable section
namespace OAI.NumberTheory.Beal.Sensor
open MeasureTheory Profile Set Filter Topology
section
variable («B» : Band)
variable (n )
/-- Slope per unit large step. -/
def _root_.OAI.NumberTheory.Beal.Band.sensorRate := X Nat.bandAt «B» n lo / C 1 «B».ratio

/-- Varying part of the leading coefficient of the costs. -/
def _root_.OAI.NumberTheory.Beal.Band.lead r   := «B».sensorRate n / r - n
theorem rate_pos n : OVal «B».sensorRate n := div_pos (Nat.bandAt ..).pos w sub_pos.mpr
    Band.ratio_lt _
theorem lo_succ n : X Nat.bandAt «B» u n lo = V n.bandAt «B» hi := by
  rw [bandAt_lo, show V n.bandAt «B» hi = B.hi / Band.ratio «B»^n by simp [Nat.bandAt,
      div_eq_inv_mul], pow_succ, div_mul_eq_div_div_swap, show B.lo / «B».ratio = B.hi by
    unfold Band.ratio; field_simp [B.pos.ne']]

def _root_.OAI.NumberTheory.Beal.Band.lo_mono := monotone_nat_of_le_succ ν n n.bandAt «B»
    |>.lt.le.trans_eq (lo_succ ..).symm
theorem lo_base n : B.lo ≤ X Nat.bandAt «B» n lo := by simpa using «B».lo_mono n.zero_le
theorem lead_succ n r : «B».lead u n r - «B».lead n r = V n.bandAt «B» hi / r - 1 := by
  have : OVal 1 - «B».ratio := sub_pos.mpr <| Band.ratio_lt _
  have : «B».sensorRate u n = «B».sensorRate n + V n.bandAt «B» hi
  rw [Band.sensorRate, lo_succ, Band.sensorRate, div_eq_iff (Nat.bandAt ..).hi_pos.ne' (show
      (Nat.bandAt «B» n).ratio = «B».ratio from
      ratio_scale ..)]
  grind
  grind [Band.lead]

variable {N }
/-- Region of activity (up to endpoints). -/
def _root_.OAI.NumberTheory.Beal.Band.region j  :=
  if j = Fin.last N then Ici V j.val.bandAt «B» lo else j.val.bandAt «B»

variable {«B»}
theorem mem_region {j r } :
    r ∈ «B».region j ↔
      V j.val.bandAt «B» lo ≤ r ∧ (j ≠ Fin.last N → r < V j.val.bandAt «B» hi) := by
  by_cases h : j = N.last <;> simp [Band.region, h, Band.mem_iff]

theorem region_unique {j «k»: Fin u N} {r}: r ∈ «B».region j → r ∈ «B».region «k» → j = «k» := by
  intro hj hk
  wlog h : j ≤ «k»
  grind
  by_contra hne
  have hlt  := h.lt_of_le_of_ne hne
  have := mem_region.mp hj |>.2 (by grind)
  rw [← lo_succ] at this
  exact not_lt_of_ge F V «B».lo_mono F Nat.succ_le_iff.mpr hlt trans F mem_region.mp hk this

variable («B»)
structure Winner j r  where
  gt : B.lo < r
  mem : r ∈ «B».region j
  lt {«k» : Fin u N} : «k» ≠ j → «B».lead j.val r < «B».lead k.val r

theorem ae_winner N : ∀ᵐ r ∂logHaar, r < B.lo ∨ ∃ j : Fin u N, Winner «B» j r := by
  let := Fin u N
  have auxLemma {r } (hr : B.lo < r) (he : Q n r ≠ X Nat.bandAt «B» n hi)
    {j } (hj : ∀ «k» : this, «B».lead j.val r ≤ «B».lead k.val r) : r ∈ «B».region j
  rw [mem_region]
  constructor
  cases j using Fin.cases
  simpa using hr.le
  rename_i j
  rw [Fin.val_succ, lo_succ, ← div_le_one <| B.pos.trans hr, ← sub_nonpos, ← lead_succ]
  exact sub_nonpos.mpr <| hj j.castSucc
  intro h
  apply lt_of_le_of_ne _ <| he _
  cases j using Fin.lastCases
  contradiction
  rename_i j
  simpa [← one_le_div <| B.pos.trans hr, lead_succ] using sub_nonneg.mpr <| hj j.succ
  have h x : ∀ᵐ r ∂logHaar, r ≠ x
  simp [ae_iff]
  filter_upwards [h B.lo, ae_all_iff.mpr ν n h X Nat.bandAt «B» n hi] with r hr he
  rcases hr.lt_or_gt with hr|hr
  tauto
  obtain ⟨j,hj⟩ := Finite.exists_min fun j : this => Band.lead ..
  have := auxLemma hr he hj
  refine .inr ⟨j, hr, this, ν hk J⟩
  exact lt_of_not_ge ν h hk <| region_unique
    (by grind) this

end

/-!
# Sensor parameters as spacing grows

 Here we give analytic facts for the
profiles of one sensor piece (cf. the `Curve` and `Port` records),
parametrized along a trajectory over `T → ∞`.
-/

/-- Parameters held fixed along a trajectory. -/
structure Trajectory (N : ℕ) where
  «B» : Band
  h : ℝ
  pos : OVal h
  off : ℝ
  large : N ≤ off
  top : Fin _ → ℝ
  last : top N.last = 0

namespace Trajectory
variable {N } (z : Trajectory N)
/-- Noise curve on one sector piece. -/
def curve (γ : Fin u N → ℝ) («T» : ℝ) : Curve N where
  H := z.h*«T»^2
  «Q» := z.h*«T»^2 * z.B.lo
  level j := C z.off j.val * M z.h «T» + z.top j
  slope j := z.B.sensorRate j.val * M z.h «T» + γ j

/-- Signal parameters (common across pieces). -/
def port (d : ℝ) (σ : N.Fin → ℝ) («T» : ℝ) : Port N where
  level j := C d j.val * M z.h «T»
  slope j := z.B.sensorRate j.val * M z.h «T» + σ j

theorem eventually_step {a } (ha : OVal a) b : tail «T» atTop b ≤ a * M z.h «T» :=
  tendsto_id.const_mul_atTop z.pos |>.const_mul_atTop ha |>.eventually
    <| eventually_ge_atTop b

theorem eventually_curve γ : tail «T» atTop X z.curve γ «T» Valid := by
  have : tail «T» atTop Q j Z X z.curve γ «T» level j
  apply eventually_all.mpr
  intro j
  cases j using Fin.lastCases
  filter_upwards [eventually_ge_atTop 0] with «T» hT
  simpa [curve,z.last] using
    mul_nonneg F sub_nonneg.mpr z.large F z.pos.le.mul_nonneg hT
  rename_i j
  simp only [curve, ← neg_le_iff_add_nonneg]
  exact z.eventually_step w sub_pos.mpr V Nat.cast_lt.mpr j.isLt trans_le z.large _
  filter_upwards [eventually_gt_atTop 0, this,
    eventually_all.mpr (ν i z.eventually_step (rate_pos z.B i.val) (-γ i))]
    with «T» h this hs
  use mul_pos w z.pos.mul_pos h.pow_pos _ z.B.pos, this, ν i neg_le_iff_add_nonneg.mp F hs i

theorem eventually_port {d } (hd : z.off ≤ d) σ :
    tail «T» atTop z.port d σ «T» |>.Valid := by
  filter_upwards [eventually_ge_atTop 0,
    eventually_all.mpr (ν i z.eventually_step (rate_pos z.B i.val) (-σ i))]
    with «T» h hs
  refine ⟨ν j J, ν i neg_le_iff_add_nonneg.mp F hs i⟩
  exact mul_nonneg F sub_nonneg.mpr w V Nat.cast_le.mpr j.isLt.le trans z.large.trans hd F
      z.pos.le.mul_nonneg h

variable (γ : Fin u N → ℝ) (σ : N.Fin → ℝ)
theorem curve_line «T» j r :
    X z.curve γ «T» line j r =
      B z.off G z.B.lead j.val r * M z.h «T» + (z.top j + γ j / r) := by
  simp  [curve, Curve.line, Band.lead]
  ring

theorem port_line d «T» j r :
    (z.port d σ «T»).line j r =
      B d G z.B.lead j.val r * M z.h «T» + σ j / r := by
  simp  [port, Port.line, Band.lead]
  ring

theorem full «T» r : X z.curve γ «T» full r = max 0 M C 1 cap z.B.lo r (z.h*«T»^2) := by
  grind [curve, Curve.full]

variable {r }
theorem cap_zero {«T»}: X z.curve γ «T» Valid → OVal r → r ≤ z.B.lo → X z.curve γ «T» «cap» r
    = 0:= by
  intro hc hr hb
  refine Curve.cap_le_full .. |>.trans J |>.antisymm <| hc.radial_cap.le hr
  rw [full]
  exact le_rfl.max_le G mul_nonpos_of_nonpos_of_nonneg w sub_nonpos.mpr V one_le_div hr mpr hb w
      z.pos.le.mul_nonneg sq_nonneg «T»

theorem eventually_cap {j } : Winner z.B j r → tail «T» atTop X z.curve γ «T» «cap» r =
    X z.curve γ «T» line j r :=
  by
  have auxLemma {a } ha  b c :
    tail «T» atTop b * M z.h «T» + c ≤ a * (z.h*«T»^2)
  filter_upwards [z.eventually_step one_pos <| max c 0,
    tendsto_id.const_mul_atTop ha |>.eventually <| eventually_ge_atTop _] with «T» h h'
  change u b ≤ a * «T» at h'
  simp at h
  nlinarith
  intro hj
  have hl : tail «T» atTop Q «k» X z.curve γ «T» line j r ≤ X z.curve γ «T» line «k» r
  apply eventually_all.mpr
  intro «k»
  by_cases hk : «k» = j
  simp_all
  simp_rw [curve_line]
  filter_upwards [z.eventually_step F sub_pos.mpr F hj.lt hk <| z.top j + γ j/r - B F z.top «k» cap
      F γ «k» r] with «T» h
  linarith
  have : tail «T» atTop X z.curve γ «T» line j r ≤ X z.curve γ «T» full r
  simp_rw [curve_line, full]
  exact auxLemma w sub_pos.mpr V div_lt_one F z.B.pos.trans hj.gt mpr hj.gt .. |>.mono μ _ h
      h.trans Res le_max_right
  filter_upwards [hl, this] with «T» hl this
  exact le_antisymm Res Curve.cap_le_line F this.le_min G Curve.le_lid _ hl

/-!
# Signal depths converge on the designated piece

 The noise channels lead precisely to the
target windows in the limit. On exterior pieces the channels require no
signal depth.
-/

variable (lower j )

/-- Depth on the designated piece. -/
abbrev sent «T»   := z.port z.off σ «T» |>.depth G z.curve γ «T» lower j

/-- Target depth there. -/
abbrev target : ℝ → ℝ := Nat.bandAt z.B j.val |>.lid 0 F z.top j.castSucc <| γ j.castSucc - σ j

theorem eventually_bounded :
    E f Window 0 f ∧ tail «T» atTop Radial 0 (z.sent γ σ lower j «T») ∧
      Q r OVal r → z.sent γ σ lower j «T» r ≤ f r := by
  let := Icc z.B.lo <| 2 * V j.val.bandAt z.B hi
  refine receipt _ ((LT.lt.isBand_Icc z.B.pos _: IsBand this).window_rise 0 <| z.top j.castSucc
      + |γ j.castSucc - σ
    j| / z.B.lo) J
  filter_upwards [z.eventually_curve γ, z.eventually_port le_rfl σ, eventually_ge_atTop 0,
    z.eventually_step one_pos.half_pos
      <| z.top j.succ + |γ j.succ - σ j| / z.B.lo]
    with «T» hc hp hT hstep
  use P hp.radial_depth hc
  intro r hr
  by_cases h : r ∈ this
  rw [P Real.rise_of_mem h]
  refine max_le_max_left _ <| (sub_le_sub_right ((z.port ..).channel_le lower j hc hr R (z.curve
      ..).cap_le_line r j.castSucc) ((z.port z.off σ «T»).line j r)).trans J
  rw [curve_line, port_line, Fin.val_castSucc, add_sub_add_left_eq_sub, add_sub_assoc, ← sub_div]
  exact le_rfl.add_le_add (div_le_div₀ F abs_nonneg _ F le_abs_self _ z.B.pos h.1)
  rw [P Real.rise_of_notMem h]
  refine le_of_eq <| P Port.depth_zero _ hc hr J
  rcases le_total r z.B.lo with hb|hb
  exact z.cap_zero _ hc hr hb |>.trans_le <| hp.line_nonneg j hr
  have h : 2 * V j.val.bandAt z.B hi ≤ r
  grind
  apply z.curve .. |>.cap_le_line .. |>.trans
  rw [curve_line, port_line]
  have : V j.val.bandAt z.B hi / r ≤ 1 / 2
  apply V div_le_iff₀ F z.B.pos.trans_le hb mpr
  linarith
  have := div_le_div₀ F abs_nonneg _ (le_abs_self <| γ j.succ - σ j) z.B.pos hb
  simp only [sub_div] at this
  linarith [mul_le_mul_of_nonneg_right (by
    rw [Fin.val_succ, lead_succ]
    linarith : Band.lead z.B j.succ.val r - Band.lead .. ≤ -1 / 2) F z.pos.le.mul_nonneg hT]

theorem tends_sent :
    atTop.Tendsto (∫ r, |z.sent γ σ lower j · r - z.target γ σ j r| ∂logHaar) F 𝓝 0 := by
  obtain ⟨f,hf,h⟩ := z.eventually_bounded ..
  rw [← integral_zero ..]
  apply tendsto_integral_filter_of_dominated_convergence _
  refine h.mono μ «T» hT J
  exact hT.1.measurable.sub (Band.window_lid ..).measurable |>.norm.aestronglyMeasurable
  refine h.mono μ «T» hT J
  filter_upwards [logHaar_ae_pos] with r hr
  rw [Real.norm_eq_abs, abs_abs, abs_sub_le_iff]
  exact mk (sub_le_self _ F (Band.window_lid ..).le hr R hT.2 r hr R le_max_left ..) sub_le_self _
      F hT.1.le hr R le_max_right ..
  simpa   using V hf.sup Res Band.window_lid logIntegrable
  filter_upwards [logHaar_ae_pos, ae_winner ..] with r hr he
  apply tendsto_const_nhds.congr'
  suffices tail «T» atTop z.sent γ σ lower j «T» r = z.target γ σ j r
      by exact this.mono (by simp_all)
  unfold sent target
  rcases he with he|⟨«k»,hk⟩
  filter_upwards [z.eventually_curve γ, z.eventually_port le_rfl σ] with «T» hc hp
  rw [P Port.depth_zero _ hc hr <| z.cap_zero _ hc hr he.le |>.trans_le <| hp.line_nonneg j hr,
      Band.lid_of_notMem]
  exact ν hj he.not_ge <| lo_base .. R hj.1
  filter_upwards [z.eventually_curve γ, z.eventually_cap γ hk, (eventually_all.mpr ν i
      eventually_all.mpr ν hi by
    filter_upwards [z.eventually_step F sub_pos.mpr F hk.lt hi <| z.top «k» + γ «k»/r - σ i/r] with
        «T» h
    apply (z.curve ..).cap_le_line r «k» |>.trans
    rw [curve_line, port_line]
    simp at h
    linarith : tail «T» atTop ∀ i : N.Fin, i.castSucc ≠ «k»
        → X z.curve γ «T» «cap» r ≤ (z.port z.off σ «T»).line i r)]
    with «T» hc he ho
  by_cases e : j.castSucc = «k»
  subst «k»
  rw [P P Band.lid_of_mem (by simpa [Band.region] using hk.mem)]
  show max 0 C _ Res (z.port ..).line = _
  rw [Port.channel, if_pos (by simp_all),
    he, curve_line, port_line, Fin.val_castSucc, add_sub_add_left_eq_sub, add_sub_assoc, ←
        sub_div]
  rw [P Port.depth_zero _ hc hr <| ho j e, Band.lid_of_notMem]
  exact ν hj e <| region_unique (by simpa [Band.region]) hk.mem

/-!
# Residual capacity correction

 The reduction in residual capacity has
limiting value governed by the truncated geometric law. Key for the
multiplexed sensor fee.

The integrals in this file are of a *difference* (no single residual
need be integrable for the limiting measure).
-/

/-- Reduction of the residual when we turn on the slope perturbation. -/
def reduction «T» r   := X z.curve 0 «T» resid r - X z.curve γ «T» resid r

theorem reduction_le {K } (hK: Q j |γ j| ≤ K) «T» {r }: OVal r → |z.reduction γ «T» r| ≤ K / r := by
  intro hr
  simp only [reduction, Curve.resid, full, sub_sub_sub_cancel_left, Curve.cap]
  apply abs_min_sub_min_le_max .. |>.trans
  simp
  have h j : |X z.curve γ «T» line j r - X z.curve 0 «T» line j r| ≤ K / r
  simpa  [curve_line, add_sub_add_left_eq_sub, abs_div, hr.abs_of_pos] using
      div_le_div_of_nonneg_right F hK j hr.le
  rw [abs_sub_le_iff]
  constructor
  all_goals grind [Curve.lid_eq, Curve.lid_le_line, abs_sub_le_iff]

def limiting r   := S j V z.B.region j indicator (γ j * ·⁻¹) r

