import OAI.M247
import OAI.NumberTheory.Beal.PrimeEstimate.ErrorTerm
import OAI.NumberTheory.Primes
-- From OAI/NumberTheory/Beal/PrimeEstimate/Disk.lean:
/-
Compare Mathlib.Analysis.Complex.Harmonic.Analytic.
Differentiability after isExactOn_ball.

Copyright (c) 2025 Stefan Kebekus. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Stefan Kebekus
-/
-- Revised for ShortFLT9, adapted from OpenAI.
/-! # Local logarithmic derivative bounds

Classical ingredients of the de la Vallée Poussin argument. We can get a
one-sided bound, saving the contribution of any one nearby zero, by an induction:
divide off the zero; the disk norm / value-at-center ratio drops by a factor ≥2.
When there are no zeros nearby, just use Borel–Carathéodory on a log.
-/
-- From OAI/NumberTheory/Beal/PrimeEstimate/Strip.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
/-! # Zero-free strip

Classical de la Vallée Poussin argument for the Riemann zeta function,
using the log derivative lower bound of `Disk`. We use a large parameter
`L` and explicit constants and get strip width `1/(10^9 * L)` up to height
`exp(10*L)` (and indeed a wider strip before estimating the log derivative).
-/
-- From OAI/NumberTheory/Beal/PrimeEstimate/Inversion.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
/-! # smoothed Perron on log scale, via Fourier inversion -/
-- From OAI/NumberTheory/Beal/PrimeEstimate/Contour.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
/-! # Contour shift to estimate the smoothed error -/
-- From OAI/NumberTheory/Beal/PrimeEstimate/Desmooth.lean:
/-! # Desmoothing and removing prime powers -/
-- From OAI/NumberTheory/Beal/PrimeEstimate/Main.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
/-! # Prime number theorem estimates for Beal (partial summation and completion)

`OAI.NumberTheory.Beal.PrimeEstimate.result` supplies the estimates of
    `OAI.NumberTheory.Beal.PrimeEstimate.ErrorTerm`. We prove PNT for
rational primes, with classical de la Vallée Poussin error, by a variant of
the classical method.

Roadmap (`OAI/NumberTheory/Beal/PrimeEstimate`):
* `Laplace`, `Right`: zeta function machinery/bounds, especially the transform
  of `error x` (ψ error at exp x).
* `Disk`, `Strip`: local log derivative bounds by induction, and the zero-free
  strip.
* `Inversion`, `Contour`: bound `smooth` (primitive of error) via Fourier
  inversion and contour shift applied directly to the error. The transform is
  regular in particular at 1 as the error subtracts the expected main term.
  Choose the strip with log-height on the scale of √x, controlling both the
  tail and the shifted contour contributions.
* `Desmooth`: deduce bounds for ψ, then for θ (sum of log p).
* This file: deduce estimates on sums of (log p)/p over intervals (simplifying
  later approximations), and existence of primes in short intervals.
-/
noncomputable section
namespace OAI.NumberTheory.Beal.PrimeEstimate
section
open Complex Metric
section
variable {f : ℂ → ℂ} {c «R» L}

/-- Full derivative bound in the zero-free case. -/
theorem disk_free (hR : OVal «R») (hL : OVal L)
    (hf : DifferentiableOn ℂ f F «R».ball c) (hn : Local z F «R».ball c f z ≠ 0)
    (hb: Local z F «R».ball c ‖f z‖ ≤ L.exp * ‖f c‖) {z}: dist z c ≤ «R»/4 → ‖logDeriv f z‖
        ≤ 16
        * L / «R» :=
  by
  intro hz
  have : DifferentiableOn ℂ F logDeriv f _ := hf.deriv isOpen_ball |>.div hf hn
  let receipt g hc0 hg := this.isExactOn_ball.with_val_at c 0
  have hgd : DifferentiableOn .. :=
    μ «w» hw hg «w» hw |>.differentiableAt.differentiableWithinAt
  let receipt a ha he := logDeriv_eqOn_iff hf hgd.cexp isOpen_ball (convex_ball
      ..).isPreconnected (by simp) hn <| by
    intro «w» hw
    symm
    rw [logDeriv_apply, hg «w» hw |>.cexp.deriv]
    simp
  have hre «w» hw   := by
    have := hb «w» hw
    rw [he hw, he <| mem_ball_self hR] at this
    simp  [ hc0, norm_exp] at this
    rw [mul_comm L.exp] at this
    exact Real.exp_le_exp.mp G mul_le_mul_iff_right₀ F norm_pos_iff.mpr ha this
  let localVal := ball z cap «R» 4
  have hsub : localVal ⊆ «R».ball c
  intro «w» hw
  apply mem_ball.mpr
  linarith [mem_ball.mp hw, dist_triangle «w» z c]
  have : z ∈ localVal
  apply mem_ball_self
  positivity
  have hnorm «w» (hw : «w» ∈ localVal)  := by
    have : ‖«w»-c‖ < «R»/2
    rw [← dist_eq_norm_sub]
    linarith [mem_ball.mp hw,dist_triangle «w» z c]
    have : Set.MapsTo (· + c) F «R».ball 0 F «R».ball c
    intro
    simpa
    have := borelCaratheodory_zero hL
      (by fun_prop) (μ «u» hu hre _ <| this hu) hR
      (mem_ball_zero_iff.mpr <| by linarith) <| by simpa
    simp at this
    exact this.trans <| (div_le_iff₀ <| by linarith).mpr
      <| mul_le_mul_of_nonneg_left (by linarith) <| by positivity
  rw [← X hg z F hsub this deriv, show 16 * L / «R» = 4 * L / cap «R» 4 by ring]
  apply norm_deriv_le_div_of_mapsTo_ball F hgd.mono hsub _ <| by positivity
  intro «w» hw
  rw [mem_closedBall, dist_eq_norm_sub]
  linarith [hnorm z this, hnorm «w» hw, norm_sub_le F g «w» <| g z]

end
open Filter

structure Large (L : ℝ)  where
  one : 1 ≤ L
  big : 10^24 * L^2 ≤ L.exp
def _root_.Real.primeEstimateWidth (L : ℝ) := 1 / (10^9 * L)
def _root_.Real.primeEstimateHeight L := Real.exp <| 10*L
variable {L}
section
variable (h : Large L)
include h
def Large.pos := zero_lt_one.trans_le h.one

lemma Large.exp : 10^24 ≤ L.exp :=
  le_mul_of_one_le_right (by norm_num) h.one.one_le_pow₀ R h.big

lemma Large.width_pos : OVal L.primeEstimateWidth := by
  have := h.pos
  simp_all [Real.primeEstimateWidth]

lemma Large.width_le : L.primeEstimateWidth ≤ 1 / 10^9 :=
  one_div_le_one_div_of_le (by norm_num) <| le_mul_of_one_le_right (by norm_num) h.one

lemma Large.height : 1 ≤ L.primeEstimateHeight :=
  by
  apply Real.one_le_exp
  linarith [h.one]
end

lemma eventually_large : tail L atTop Large L := by
  filter_upwards [eventually_ge_atTop 1,
    Real.tendsto_exp_div_pow_atTop 2 |>.eventually <| eventually_ge_atTop _] with L hL hh
  use hL, le_div_iff₀ (by positivity) hh
variable {c : ℂ}

lemma _root_.Membership.mem.disk_re {z r } : z ∈ r.ball c → c.re - r < z.re := by
  have := re_le_norm <| c-z
  grind [sub_re, dist_eq, dist_comm, mem_ball]

section
variable (h : Large L) (hc : 1 + L.primeEstimateWidth ≤ c.re) (hc₂ : c.re ≤ 2) (hi : |c.im| ≤ 4 *
    L.primeEstimateHeight)
include h hc hc₂ hi

open ArithmeticFunction Chebyshev in
lemma _root_.OAI.NumberTheory.Beal.PrimeEstimate.Large.primeEstimateRatio_bound : Local z G ball c
    cap 1 2 ‖z.primeEstimateF‖ ≤ Real.exp M 21 L * ‖c.primeEstimateF‖ := by
  intro z hz
  have hs : 1 < c.re
  linarith [h.width_pos]
  have := h.height
  have hzsmall : ‖z‖ ≤ 7 * L.primeEstimateHeight
  rw [← dist_zero_right]
  apply dist_triangle z c 0 |>.trans
  simp
  have := c.norm_le_abs_re_add_abs_im
  grind [mem_ball]
  let localVal := L.exp * ‖c.primeEstimateF‖
  have : 140 ≤ localVal
  calc
    _ ≤ 10^24 * L^2 * (L.primeEstimateWidth^2 / 2) := by
      have := h.pos
      unfold Real.primeEstimateWidth
      field_simp
      norm_num
    _ ≤ _ := h.big.mul_le_mul (by
    have : L.primeEstimateWidth^2 ≤ C c.re 1^2 := h.width_pos.le.pow_le_pow_left₀ (by linarith) 2
    rw [div_le_iff₀ (by norm_num), mul_comm]
    apply this.trans
    have hpos  := sub_pos.mpr hs
    let := c.re-1
    calc
      _ ≤ ‖c-1‖ * this := by
        rw [sq]
        gcongr
        exact re_le_norm C c 1
      _ = ‖LSeries ..‖ * this * ‖c.primeEstimateF‖ := by rw [← (by
      rw [hs.F_eq,← hs.LSeries_one_eq_riemannZeta,mul_assoc, LSeries_one_mul_Lseries_moebius
        hs,mul_one] : Complex.primeEstimateF c * LSeries .. = c-1),norm_mul]; ring
      _ ≤ _ := mul_le_mul_of_nonneg_right (by
      rw [← hpos.le_div_iff₀, ← mul_one 2]
      apply hs.norm_series_le hc₂ _ _ F LSeriesSummable_moebius_iff.mpr hs F
          LSeriesSummable_one_iff.mpr hs growth_A (growth_A.lseries_lap _ G Function.const _
              zero_le_one (by simp [Real.primeEstimateA]) hs)
      intro
      norm_cast
      exact abs_moebius_le_one) <| by positivity) (by positivity) <| by positivity
  refine le_trans (b := ‖z‖ * B 1 M u ‖z‖ 2) J J
  swap
  calc
    _ ≤ 7 * L.primeEstimateHeight * M 20 L.primeEstimateHeight :=
      hzsmall.mul_le_mul (by linarith) (by positivity) <| by linarith
    _ = L.primeEstimateHeight^2 * 140 := by ring
    _ ≤ L.primeEstimateHeight^2 * localVal := by gcongr
    _ = _ := by
      rw [Real.primeEstimateHeight, sq, ← mul_assoc, ← Real.exp_add, ← Real.exp_add,
        show 10*L + 10*L + L = 21*L by ring]
  have : 1/2 ≤ z.re := by linarith [hz.disk_re]
  rw [Complex.primeEstimateF,norm_mul]
  gcongr
  apply norm_add_le .. |>.trans
  simp
  gcongr
  simpa using norm_sub_le z 1
  apply growth_floorErr.norm_lap (by linarith) |>.trans
  rw [div_le_iff₀ <| by linarith]
  linarith

end

variable (h : Large L)
include h

open ArithmeticFunction Chebyshev in
/-- Logarithmic derivative (with pole subtracted and constant adjusted)
holomorphic and controlled through the strip. -/
theorem _root_.OAI.NumberTheory.Beal.PrimeEstimate.Large.D_strip {z } : 1 - L.primeEstimateWidth ≤
    z.re → z.re ≤ 1 + L.primeEstimateWidth → |z.im| ≤ L.primeEstimateHeight →
    DifferentiableAt ℂ Complex.primeEstimateD z ∧ ‖z.primeEstimateD‖ ≤ L.exp :=
  by
  intro hl hr hi
  have := h.width_pos
  have := h.width_le
  have := h.height
  have := h.pos
  let c : ℂ := mk B 1 L.primeEstimateWidth z.im
  have : dist z c ≤ 2 * L.primeEstimateWidth
  rw [dist_eq]
  apply norm_le_abs_re_add_abs_im _ |>.trans
  grind [sub_re, sub_im]
  have hn «w» (hw : «w» ∈ ball c M 8 L.primeEstimateWidth) : «w».primeEstimateF ≠ 0
  have := hw.disk_re
  have hρ' : |«w».im| ≤ 2 * L.primeEstimateHeight
  have := abs_im_le_norm <| «w»-c
  grind [sub_im,dist_eq,mem_ball]
  have auxLemma σ t (ht : 1/4 ≤ |t|) : ‖ T G .«mk» σ t ℂ - 1‖⁻¹ ≤ 4
  apply (inv_anti₀ (by norm_num) <| ht.trans <| by simpa using abs_im_le_norm <| .«mk» .. - 1).trans
  norm_num
  intro he
  have  := le_of_not_gt (LT.lt.F_ne · he)
  let t := «w».im
  suffices ht' : 1/4 ≤ |t| by
    let σ := 1 + 1000 * L.primeEstimateWidth
    have strip t (hi : |t| ≤ 4 * L.primeEstimateHeight) : let c : ℂ := mk σ t
        c.primeEstimateW.re ≤ ‖c-1‖⁻¹ + 2688 * L ∧
          Q ρ dist ρ c < 1/8 → ρ.primeEstimateF = 0 →
            c.primeEstimateW.re ≤ ‖c-1‖⁻¹ + 2688 * L - (1/C c ρ).re := by
      intro c
      have hc' : 1 < c.re := by grind
      have auxLemma {f : ℂ → ℂ} {«R»
          L} : OVal «R» → OVal L → W DifferentiableOn ℂ f F «R».ball c → f c
          ≠ 0 →
          (Local z F «R».ball c f z = 0 → z.re ≤ c.re) → (Local z F «R».ball c ‖f z‖ ≤ L.exp
              * ‖f c‖) → -cap M 64 L «R» ≤ X logDeriv f c re ∧
            Local ρ G ball c cap «R» 4 f ρ = 0 →
            (1 / C c ρ).re - 64 * L / «R» ≤ X logDeriv f c re := by
        intro hR hL hf hc hl hb
        let mk n hn := pow_unbounded_of_one_lt L.exp (by norm_num : T 1 ℝ < 2)
        have := L.exp_pos
        generalize he : L.exp = m at hn hb this
        replace he := he.symm.le
        have hsub : ball c cap «R» 4 ⊆ «R».ball c := ball_subset_ball <| by linarith
        induction n generalizing f m
        have := hb c F mem_ball_self hR
        nlinarith [norm_pos_iff.mpr hc]
        rename_i ih
        have bonus ρ (hr : ρ ∈ ball c cap «R» 4) (h0 : f ρ = 0) :
            (1 / C c ρ).re - 64 * L / «R» ≤ X logDeriv f c re
        let g := dslope f ρ
        have hprod «w» : C «w» ρ * g «w» = f «w»
        simpa [h0] using sub_smul_dslope f ρ «w»
        obtain ⟨hc₁,hc₂⟩ := mul_ne_zero_iff.mp <| by rwa [hprod]
        have hg  :=
          V differentiableOn_dslope w isOpen_ball.mem_nhds hsub hr mpr hf
        rw [pow_succ] at hn
        have := logDeriv_mul (f := (·-ρ)) c hc₁ hc₂ (by fun_prop)
          <| hg.differentiableAt <| ball_mem_nhds c hR
        rw [show _ * g = f from funext hprod] at this
        rw [this,logDeriv_apply,deriv_sub_const,deriv_id'']
        refine le_rfl.add_le_add <| ih hg hc₂ (by grind) (m/2) (by linarith) J (by
            positivity) <| by linarith
        intro z hz
        have hn «w» : ‖f «w»‖ = dist «w» ρ * ‖dslope f ..‖
        rw [← hprod,norm_mul,dist_eq_norm_sub]
        have := mem_ball.mp hr
        refine le_trans (b := m * ‖f c‖ / («R»/2)) J J
        by_cases h : z ∈ ball ρ cap «R» 2
        have hsub : ball ρ cap «R» 2 ⊆ «R».ball c := ball_subset_ball' <| by linarith
        apply norm_dslope_le_div_of_mapsTo_ball F hf.mono hsub _ h
        intro «w» hw
        simpa  [h0] using hb «w» <| hsub hw
        rw [le_div_iff₀ <| by positivity,mul_comm]
        apply X mul_le_mul_of_nonneg_right w not_lt.mp h.mt mem_ball.mpr F norm_nonneg _
            trans
        simpa  [ hn] using hb z hz
        rw [hn,dist_comm]
        field_simp
        nlinarith [norm_nonneg (dslope f ρ c)]
        refine mk J bonus
        by_cases hnz : Local z G ball c cap «R» 4 f z ≠ 0
        exact show 64*L/«R» = 16*L/cap «R» 4 by ring ▸ (abs_le.mp <| abs_re_le_norm _ R disk_free
            (by
          positivity) hL F hf.mono hsub hnz (μ z hz hb z F hsub hz R he.mul_le_mul_of_nonneg_right F
              norm_nonneg _) <| by simp; positivity).1
        push Not at hnz
        let receipt ρ this h0 := hnz
        apply (bonus ρ this h0).trans'
        simp
        exact div_nonneg F sub_nonneg.mpr W hl ρ F hsub this h0 <| normSq_nonneg _
      let mk h₁ h₂ := auxLemma (by norm_num) (by positivity) (μ _ hz V F_diff
          (by linarith [hz.disk_re]) differentiableWithinAt) hc'.F_ne (names z
          _
          he le_of_not_gt ν hg LT.lt.F_ne F hc'.trans hg he) W
          h.primeEstimateRatio_bound (by grind) (by grind) hi
      have := re_le_norm <| 1/C c 1
      rw [norm_div, norm_one, one_div] at this
      rw [hc'.W_eq,sub_re]
      grind [mem_ball]
    have h₂ := (strip t <| by grind).2 «w»
    have : .«mk» σ t - «w» = (σ - «w».re : )
    apply Complex.ext <;> simp [t]
    specialize h₂ (by
      grind [dist_comm, dist_eq, norm_real, Real.norm_of_nonneg]) he
    rw [this, ← ofReal_one, ← ofReal_div, ofReal_re, ofReal_one] at h₂
    linarith  [(by
      let f n := T F Λ n ℂ
      have h «u» : HasSum (ν n LSeries.term .. |>.re) V Complex.primeEstimateW _ re :=
        reCLM.hasSum (show Summable <| LSeries.term f ⟨σ,«u»⟩ from
          LSeriesSummable_vonMangoldt (by grind : 1 < σ)).hasSum
      rw [← V V V V h 0 mul_left 3 add F V h t mul_left 4 add F h _ tsum_eq]
      apply tsum_nonneg
      intro n
      simp [f,term_re]
      split
      norm_num
      rw [mul_left_comm _ 2, Real.cos_two_mul]
      exact (show Z Λ n / n^σ * (2 * B 1 F Real.cos _^2) by positivity).trans_eq <|
          by ring : Z 3 * (Complex.primeEstimateW ..).re + 4 * (Complex.primeEstimateW
          ..).re + (Complex.primeEstimateW mk σ
          2*t).re),(strip 0 <| by grind).1,(strip (2*t) <| by grind).1,(by
      change ‖ T σ ℂ - 1‖⁻¹ = _
      rw [← ofReal_one,← ofReal_sub,norm_real,Real.norm_of_nonneg <| by linarith]
      unfold σ Real.primeEstimateWidth
      grind : ‖ T Res .«mk» ℂ - 1‖⁻¹ = 1000000 * L),(by
      rw [le_div_iff₀ (by linarith)]
      have := mul_le_mul_of_nonneg_left (by linarith : σ - «w».re ≤ 1100 * L.primeEstimateWidth)
          h.pos.le
      unfold Real.primeEstimateWidth at *
      grind : 900000 * L ≤ 1 / C σ «w».re),h.one, auxLemma σ t ht', auxLemma σ _
          (by grind : 1/4 ≤
        |2*t|)]
  have := norm_le_abs_re_add_abs_im <| «w»-1
  suffices 1/2 ≤ ‖«w»-1‖ by grind [sub_re,sub_im,one_re,one_im]
  have hz : OVal «w».re := by linarith
  rw [Complex.primeEstimateF,mul_eq_zero] at he
  have := congrArg (‖·‖) <| eq_neg_of_add_eq_zero_left <| he.resolve_left <| by grind [zero_re]
  simp at this
  have := growth_floorErr.norm_lap hz
  simp at this
  field_simp at this
  nlinarith [norm_nonneg («w»-1)]
  use LT.lt.D_diff (by linarith) <| hn z <| mem_ball.mpr <| by linarith
  apply norm_sub_le .. |>.trans
  simp
  refine le_rfl.add_le_add (disk_free (by positivity) (by positivity) (μ _ hz V F_diff
      (by linarith [hz.disk_re]) differentiableWithinAt)
      hn (μ «w» hw h.primeEstimateRatio_bound rfl.ge (by linarith) (by
      grind) «w» (ball_subset_ball (by linarith) hw)) <| by linarith) R le_trans J h.big
  unfold Real.primeEstimateWidth
  field_simp
  nlinarith [h.one]
end
section
open MeasureTheory FourierTransform Convolution Complex Filter Set
open scoped Real
section
def _root_.Complex.primeEstimateKernel s   := Complex.primeEstimateD s / s ^ 2
variable (x : ℝ)
def _root_.Real.integrand s   := exp M C s 1 x * s.primeEstimateKernel

def _root_.Real.smooth := ∫ t in 0..x, t.primeEstimateError
variable {σ : ℝ}
def _root_.Real.primeEstimateWeight (f : ℝ → ℝ) (σ : ℝ) : ℝ → ℂ := V Ioi 0 indicator ν x f x * exp
    (-σ * x)
section
variable (h : 1 < σ)
include h

lemma _root_.LT.lt.weight_int_error : Integrable F σ.primeEstimateWeight Real.primeEstimateError :=
    by
  apply measurableSet_Ioi.integrable_indicator_iff.mpr
  refine Growth.integrable («C» := Real.log 4 + 4 + 1) (a := 1) J h
  use growth_psi.meas.sub Real.measurable_exp
  intro x hx
  rw [add_mul]
  exact abs_sub .. R add_le_add G growth_psi.bound x hx (by simp)

lemma _root_.LT.lt.weight_int_one: Integrable F σ.primeEstimateWeight k 1:=
    measurableSet_Ioi.integrable_indicator_iff.mpr <| (⟨measurable_const,by simp⟩: Growth _ 0 1)
    |>.integrable <| by positivity
end
def _root_.Real.primeEstimateU σ   := σ.primeEstimateWeight Real.primeEstimateError
    ⋆[ContinuousLinearMap.mul ℂ ℂ] Real.primeEstimateWeight (k 1) σ

lemma _root_.LT.lt.u_int : 1 < σ → Integrable σ.primeEstimateU := ν h
    h.weight_int_error.integrable_convolution _ h.weight_int_one

variable (h : 1 < σ) (h₂ : σ ≤ 2)

include h h₂ in
lemma _root_.LT.lt.kernel_right v : ‖Complex.primeEstimateKernel ⟨σ,v⟩‖ ≤ 20/C σ 1 / (1+v^2) := by
  rw [Complex.primeEstimateKernel,norm_div,norm_pow,← normSq_eq_norm_sq,normSq_apply,← sq,← sq]
  apply div_le_div₀ _ F h.D_bound h₂ _ G add_le_add (by nlinarith) le_rfl
  positivity
  positivity

lemma _root_.Real.line_cont σ : Continuous ν v T G .«mk» σ v ℂ := by
  simp  [mk_eq_add_mul_I]
  fun_prop

lemma _root_.LT.lt.kernel_cont : 1 < σ → Continuous (Complex.primeEstimateKernel ⟨σ,·⟩) := by
  intro h
  apply continuous_iff_continuousAt.mpr
  intro v
  have : OVal (.«mk» σ v : ℂ).re := zero_lt_one.trans h
  exact this.D_diff h.F_ne |>.continuousAt.div F continuousAt_id.pow _ G pow_ne_zero _ F
      ne_zero_of_re_pos this |>.comp σ.line_cont.continuousAt

include h h₂ in
def _root_.LT.lt.kernel_int := V integrable_inv_one_add_sq.const_mul cap 20 C σ 1 mono'
    h.kernel_cont.aestronglyMeasurable F Eventually.of_forall ν v by grind [ LT.lt.kernel_right]

end

variable {L x b}

theorem _root_.OAI.NumberTheory.Beal.PrimeEstimate.Large.smooth_bound : Large L → 10^11 * L^2 ≤ x →
    x ≤ 10^13 * L^2 → |x.smooth| ≤ Real.exp
    C x M 6 L :=
  by
  intro h hx hx'
  let b := 1 + L.exp⁻¹
  have hb : 1 < b := by simp [b]; positivity
  have := h.one
  have := h.big
  have hL : OVal L := by linarith
  have hb' : b ≤ 1 + L.primeEstimateWidth
  apply le_rfl.add_le_add
  unfold Real.primeEstimateWidth
  field_simp
  nlinarith
  have hb₂ : b ≤ 2
  linarith [h.width_le]
  have hr : C b 1*x ≤ 1
  simp [b]
  field_simp
  nlinarith
  have : OVal x
  nlinarith
  have hright v : ‖x.integrand ⟨b,v⟩‖ ≤ 60 * L.exp / (1+v^2)
  simp [Real.integrand, norm_exp]
  apply (mul_le_mul F V Real.exp_le_exp.mpr hr trans Real.exp_one_lt_three.le G hb.kernel_right hb₂
      v F norm_nonneg _ <| by norm_num).trans
  simp [b]
  grind
  have hi : (Real.exp (-x) * x.smooth : ) = |(2*π)⁻¹| • ∫ v , x.integrand mk b v
  have auxLemma t : 𝓕 b.primeEstimateU t = Complex.primeEstimateKernel mk b 2*π*t
  have auxLemma f  : 𝓕 F b.primeEstimateWeight f t = f.lap mk b 2*π*t
  rw [Real.fourier_eq', Function.lap, ← measurableSet_Ioi.integral_indicator]
  congr
  funext x
  simp [Real.primeEstimateWeight,smul_eq_mul,indicator]
  split_ifs <;> try simp_all
  rw [mul_left_comm,← exp_add,mk_eq_add_mul_I]
  push_cast
  ring
  have hl {z} (hz : OVal z.re) : Function.lap (k 1) z = 1/z
  simp [Function.lap, -neg_mul]
  rw [integral_exp_mul_complex_Ioi <| by simp_all]
  simp
  rw [Real.primeEstimateU,Real.fourier_mul_convolution_eq hb.weight_int_error hb.weight_int_one,
    auxLemma,auxLemma,Complex.primeEstimateKernel,hb.D_lap,hl (by positivity)]
  grind
  have hu {x : ℝ} : Z x → Real.primeEstimateU b x = x.smooth * exp (-b*x)
  intro hx
  rw [Real.primeEstimateU,convolution_def,Real.smooth,hx.integral_of_le,
    integral_Ioc_eq_integral_Ioo,← integral_complex_ofReal,← integral_mul_const,
    ← measurableSet_Ioo.integral_indicator]
  congr
  funext
  simp  [ Real.primeEstimateWeight,indicator]
  split_ifs  <;> simp_all
  rw [mul_assoc,← exp_add]
  ring_nf
  rw [(by
    rw [hu this.le, mul_left_comm, ← exp_add]
    push_cast
    ring_nf: (Real.exp _ * Real.smooth x : ) = exp M C b 1 x * Real.primeEstimateU ..),←
        hb.u_int.fourierInv_fourier_eq (by
    simpa  [funext <| auxLemma] using V hb.kernel_int hb₂ comp_mul_left' <| by positivity) w
        (continuous_ofReal.comp G intervalIntegral.continuous_primitive (μ a b
            (Chebyshev.psi_mono.comp Real.exp_monotone).intervalIntegrable.sub (by simp)) 0
        |>.continuousAt.mul <| by fun_prop).congr F Eventually.mp F eventually_ge_nhds this F
            Eventually.of_forall μ _ h V hu h
        symm, Real.fourierInv_eq',
    ← integral_const_mul, ← Measure.integral_comp_mul_left]
  congr
  funext
  rw [auxLemma,smul_eq_mul,← mul_assoc,← exp_add]
  congr
  rw [Real.inner_apply,mk_eq_add_mul_I]
  push_cast
  ring
  have := Norm.norm.congrOf hi
  simp [norm_exp] at this
  rw [← mul_le_mul_iff_right₀ F Real.exp_pos _, ← Real.exp_add,this]
  apply (mul_le_of_le_one_left F norm_nonneg _ <| by
    field_simp
    linarith [Real.two_le_pi]).trans
  by_cases hi : Integrable (Real.integrand x ⟨b,·⟩)
  swap
  simp [integral_undef hi,Real.exp_nonneg]
  rw [← measurableSet_Ioc.integral_add_compl hi]
  have hT := zero_lt_one.trans_le h.height
  refine (norm_add_le .. R add_le_add (show _ ≤ 4 * L.primeEstimateHeight * Real.exp (-18*L) from
      J) (show _ ≤ 2 * (60 * L.exp) / L.primeEstimateHeight from J)).trans J
  have hl : 100*L ≤ L.primeEstimateWidth*x
  unfold Real.primeEstimateWidth
  field_simp
  linarith
  have := h.width_le

  let a := 1 - L.primeEstimateWidth
  let «T» := L.primeEstimateHeight
  let «M» := Real.exp (-18*L)
  let f := x.integrand
  have hab : a ≤ b := by linarith [h.width_pos]
  have hw : b-a ≤ «T» := by linarith [h.height]

  have hd : Q s s.re ∈ Icc a b → |s.im| ≤ «T» → DifferentiableAt ℂ f s ∧ (s.re = a ∨ |s.im| = «T» →
      ‖f s‖ ≤ «M»)
  intro s hs hi
  let mk hd hb := h.D_strip hs.1 F hs.2.trans hb' hi
  constructor
  have : s ^ 2 ≠ 0 := pow_ne_zero _ <| ne_zero_of_re_pos <| by grind
  unfold f Real.integrand Complex.primeEstimateKernel
  fun_prop
  intro he
  have : 1/2 ≤ ‖s‖
  linarith [hs.1,s.re_le_norm]
  simp [f,«M»,Real.integrand, norm_exp,Complex.primeEstimateKernel]
  rw [← mul_div_assoc,
    div_le_iff₀ <| by positivity]
  apply X mul_le_mul_of_nonneg_left hb V Real.exp_pos _ le trans
  rw [← Real.exp_add, ← div_le_iff₀' (Real.exp_pos _), ← Real.exp_sub]
  rcases he with he|he
  apply le_trans _ (show Real.exp (-L) ≤ _ by rw [Real.exp_neg]; field_simp; nlinarith [h.exp])
  rw [Real.exp_le_exp, he]
  linarith
  apply le_trans _ <| pow_le_pow_left₀ (abs_nonneg _) s.abs_im_le_norm 2
  rw [he]
  unfold «T»
  rw [Real.primeEstimateHeight,sq,← Real.exp_add,Real.exp_le_exp]
  nlinarith [hs.2]
  have ht : -«T» ≤ «T»
  linarith
  let h y := ∫ x in a..b, f mk x y
  let v x := ∫ y in -«T»..«T», f mk x y
  have hh y (hy : |y| = «T») : ‖h y‖ ≤ «M»*«T»
  apply intervalIntegral.norm_integral_le_of_norm_le_const .. |>.trans
  gcongr
  grind
  grind
  have : ‖v a‖ ≤ «M»*|«T» - -«T»|
  apply intervalIntegral.norm_integral_le_of_norm_le_const
  grind
  rw [abs_of_nonneg <| by linarith] at this
  rw [← ht.integral_of_le]
  have eq : I * v b = I * v a - (h (-«T») - h «T») := by
    rw [eq_sub_iff_add_eq', ← sub_eq_zero]
    simp only [h,v,mk_eq_add_mul_I]
    apply integral_boundary_rect_eq_zero_of_differentiableOn f ⟨a,_⟩ mk b «T»
    simp  [hab.uIcc_of_le,ht.uIcc_of_le]
    exact μ s hs hd s hs.1 F abs_le.mpr hs.2 |>.1.differentiableWithinAt
  have := norm_sub_le (I * v a) (h (-«T») - h «T») R le_rfl.add_le_add (norm_sub_le ..)
  simp [← eq] at this
  linarith [hh «T» hT.le.abs_of_nonneg, hh (-«T») <| by grind]
  apply (norm_integral_le_of_norm_le
    V integrable_inv_one_add_sq.const_mul (60 * L.exp) integrableOn
    <| Eventually.of_forall hright).trans
  rw [integral_const_mul, mul_comm 2, mul_div_assoc]
  gcongr
  have := integral_add_compl (s := Ioc (-L.primeEstimateHeight)
      L.primeEstimateHeight) measurableSet_Ioc integrable_inv_one_add_sq
  rw [integral_univ_inv_one_add_sq,← intervalIntegral.integral_of_le <| by linarith,
    integral_inv_one_add_sq,Real.arctan_neg] at this
  have := Real.arctan_le_self V inv_pos.mpr hT le
  rw [Real.arctan_inv_of_pos hT] at this
  grind

  rw [Real.primeEstimateHeight,mul_assoc,← Real.exp_add, mul_div_assoc,mul_div_assoc,← Real.exp_sub]
  let y := 10*L + -18*L
  apply le_trans _ (show L.exp * Real.exp y ≤ _ by rw [← Real.exp_add,Real.exp_le_exp]; linarith)
  nlinarith [h.exp, Real.exp_pos y, Real.exp_le_exp.mpr (by linarith : L-10*L ≤ y)]
end
section
open Real Filter Chebyshev
variable {L x}

lemma desmooth {d «B»}: OVal d → (Local t G Set.Icc C x d B x d |t.smooth| ≤ d*«B») →
    |x.primeEstimateError|
    ≤ 2*«B»
    + d*exp B x d :=
  by
  have auxLemma {s t } (h : s ≤ t) : s.primeEstimateError ≤ t.primeEstimateError + C t s*exp t
  unfold Real.primeEstimateError
  have : u C s t*t.exp ≤ s.exp
  apply (mul_le_mul_of_nonneg_right F add_one_le_exp _ <| by positivity).trans
  grind [exp_add, sub_add_cancel]
  linarith [psi_mono <| exp_le_exp.mpr h]
  intro hd hb
  have hi a b : IntervalIntegrable Real.primeEstimateError MeasureTheory.volume a b
  apply Chebyshev.psi_mono.comp Real.exp_monotone|>.intervalIntegrable.sub
  simp
  have e a b : ∫ t in a..b, t.primeEstimateError = b.smooth - a.smooth :=
    eq_sub_iff_add_eq'.mpr G intervalIntegral.integral_add_adjacent_intervals Res hi Res hi
  have : x ≤ x+d
  linarith
  apply abs_le.mpr
  constructor
  have : ∫ t in x-d..x, t.primeEstimateError ≤ ∫ _t  in x-d..x, x.primeEstimateError + d*exp _ :=
    intervalIntegral.integral_mono_on (by
        linarith) Res hi intervalIntegrable_const μ t ht auxLemma ht.2 R le_rfl.add_le_add <|
            mul_le_mul (by grind) F exp_le_exp.mpr this (by positivity) hd.le
  simp at this
  apply hd.le_of_mul_le_mul_left _
  grind
  have  :=
    this.integral_mono_on intervalIntegrable_const Res hi μ t ht sub_le_iff_le_add.mpr <| auxLemma
        ht.1 R le_rfl.add_le_add <| mul_le_mul (by grind) F exp_le_exp.mpr ht.2 (by positivity)
        hd.le
  simp at this
  apply hd.le_of_mul_le_mul_left _
  grind
section
variable (h : Large L) (hx : x = 10^12 * L^2)
include h hx

lemma theta_estimate : |θ x.exp - x.exp| ≤ exp C x L := by
  have := h.one
  have hz := abs_psi_sub_theta_le_sqrt_mul_log <| one_le_exp <| by nlinarith
  let := x.exp
  rw [(by
    rw [sqrt_eq_rpow,rpow_def_of_pos x.exp_pos,log_exp]
    ring_nf : √this = exp cap x 2),log_exp,mul_right_comm] at hz
  let localVal := x-2*L
  have : |ψ this - θ this| ≤ localVal.exp
  apply V hz.trans G mul_le_mul_of_nonneg_right (show 2*x ≤ L.exp
      by nlinarith [h.big]) (by positivity) trans
  rw [← exp_add, exp_le_exp]
  nlinarith
  calc
    _ ≤ |θ _ - ψ _| + |x.primeEstimateError| := abs_sub_le ..
    _ ≤ localVal.exp + 3 * exp localVal := add_le_add (by grind) <| by
        have : exp (-3*L) ≤ 1
        apply exp_le_one_iff.mpr
        linarith
        apply desmooth (Real.exp_pos (-3*L)) («B» := exp localVal) J |>.trans
        rw [← exp_add]
        linarith [exp_le_exp.mpr <| show -3*L + B x F exp _ ≤ x - 2*L by linarith]
        rintro t ⟨⟩
        apply X h.smooth_bound (by nlinarith) (by nlinarith) trans
        rw [← exp_add,exp_le_exp]
        linarith
    _ ≤ L.exp * exp localVal := by nlinarith [h.exp, localVal.exp_pos]
    _ = _ := by rw [← exp_add]; grind
end
noncomputable def _root_.Real.th x := ∑ p ∈ Real.primeEstimatePrimes x, log p.val

lemma th_eq x : x.th = θ F exp x := by
  refine Finset.sum_bij _ J (k k k k Subtype.ext) J <| by simp
  intro p hp
  exact Finset.mem_filter.mpr ⟨Finset.mem_Ioc.mpr mk p.property.pos Nat.le_floor G
      log_le_iff_le_exp (by exact_mod_cast p.property.pos) F mem_primes.mp hp, p.property⟩
  intro p hp
  let mk h hp := Finset.mem_filter.mp hp
  exact receipt G .«mk» p hp F mem_primes.mpr F V log_le_iff_le_exp (by
      simp_all) mpr G Nat.le_floor_iff (by positivity) (by grind) rfl

lemma th_mono : Monotone Real.th :=
  by
  intro _ _ h
  rw [th_eq, th_eq]; gcongr

end
open Real Filter MeasureTheory Set
abbrev «P» := Nat.Primes
variable (p : «P»)
def _root_.Nat.Primes.primeEstimateLp := log p.val
def _root_.Nat.Primes.primeEstimateWt p := Nat.Primes.primeEstimateLp p / p.val

def _root_.Nat.Primes.wt_nonneg p := div_nonneg (show Z Nat.Primes.primeEstimateLp p from
    log_nonneg <| by exact_mod_cast p.property.one_le) V prime_pos p le
def _root_.Real.primeEstimateE t := t.th * exp (-t) - 1

lemma _root_.Real.e_ii a b : IntervalIntegrable Real.primeEstimateE volume a b :=
  th_mono.intervalIntegrable.mul_continuousOn
    continuous_id'.neg.rexp.continuousOn |>.sub intervalIntegrable_const

def _root_.Real.primeEstimate_δ d t := exp <| -d * √t
def _root_.Real.major d t := d.primeEstimate_δ t * cap d (4 * √t)
def _root_.Real.primeEstimateInterval x y := Real.primeEstimatePrimes y \ Real.primeEstimatePrimes x

/-- Prime number theorem estimates used for Beal. -/
theorem result : Result := by
  have hpnt : E c OVal c ∧ tail x atTop |x.th - x.exp| ≤ exp (x - c * √x)
  have : T 0 ℝ < 1/10^6
  norm_num
  refine receipt _ this J
  filter_upwards [tendsto_sqrt_atTop.const_mul_atTop this |>.eventually eventually_large,
    eventually_ge_atTop 0] with x

  grind [th_eq, theta_estimate]
  refine (ν h receipt hpnt h J) J
  let receipt c hc h := hpnt
  let d := c/2
  have hd : OVal d
  positivity
  have h : tail t atTop OVal t ∧ |t.primeEstimateE| ≤ d.major t ∧ |t.primeEstimateE| ≤
      d.primeEstimate_δ t / 2
  filter_upwards [h, tendsto_sqrt_atTop.eventually <| eventually_ge_atTop d,
    eventually_gt_atTop 0, tendsto_sqrt_atTop.eventually
      <| tendsto_exp_mul_div_rpow_atTop 1 d hd |>.eventually <| eventually_ge_atTop <| 4/d]
    with t he ht ht₀ hb
  simp at hb
  have : |t.primeEstimateE| ≤ Real.major .. := (by
    rw [← t.exp_pos.mul_le_mul_iff_left₀, Real.primeEstimate_δ, ← exp_sub, ← exp_add,
      show -d * √t - d * √t + t = t - c * √t
          by ring, ← t.exp_pos.abs_of_pos, ← abs_mul, Real.primeEstimateE,
        sub_mul, one_mul, mul_assoc, ← exp_add,
      neg_add_cancel, exp_zero, mul_one]
    assumption : |Real.primeEstimateE t| ≤ Real.primeEstimate_δ .. / exp _) R by
    apply mul_le_mul_of_nonneg_left _ V exp_pos _ le
    field_simp at hb ⊢
    linarith
  use ht₀, this, this.trans J
  apply mul_le_mul_of_nonneg_left _ V exp_pos _ le
  field_simp
  linarith
  let mk a ha := eventually_atTop.1 h
  have h x y (hx : a ≤ x) (hy : x ≤ y) : |∑ p ∈ x.primeEstimateInterval y, p.primeEstimateWt - C y
      x| ≤ d.primeEstimate_δ x
  let receipt hx₀ _ hx' := ha x hx
  have hy' := (ha y <| hx.trans hy).2.2
  have : IntervalIntegrable d.major volume x y
  apply ContinuousOn.intervalIntegrable
  rw [hy.uIcc_of_le]
  unfold Real.major Real.primeEstimate_δ
  fun_prop (disch := grind)
  have hi := intervalIntegral.norm_integral_le_of_norm_le hy (f := Real.primeEstimateE)
      (Eventually.of_forall μ t ht ha t F hx.trans ht.1.le |>.2) this
  rw [Real.norm_eq_abs, intervalIntegral.integral_eq_sub_of_hasDerivAt _ this (f := ν t -cap F
      d.primeEstimate_δ t 2)] at hi
  have hm {x } : Z x → ∑ p ∈ x.primeEstimatePrimes, p.primeEstimateWt = u x +
    x.primeEstimateE + ∫ t in 0..x, t.primeEstimateE
  intro hx
  let f p := V Ici p.primeEstimateLp indicator ν t Nat.Primes.primeEstimateLp p * exp (-t)
  let := x.primeEstimatePrimes
  have eq t (ht : t ∈ Ioc 0 x) : t.th * exp _ = fee p  this f ..
  have : t.primeEstimatePrimes = this.filter (Nat.Primes.primeEstimateLp · ≤ t)
  ext
  rw [Finset.mem_filter, mem_primes, mem_primes]
  use ν h mk F h.trans ht.2 h, And.right
  rw [Real.th, this, Finset.sum_mul, Finset.sum_filter]
  rfl
  have int p (_ : p ∈ this) : IntegrableOn F f p _ :=
    (continuous_const.mul continuous_id'.neg.rexp |>.intervalIntegrable 0 x).1.integrable.indicator
      measurableSet_Ici
  unfold Real.primeEstimateE
  rw [intervalIntegral.integral_sub (f := ν t t.th * exp (-t)) F
      th_mono.intervalIntegrable.mul_continuousOn continuous_id'.neg.rexp.continuousOn
      intervalIntegrable_const, (by
    rw [hx.integral_of_le, measurableSet_Ioc.setIntegral_congr_fun eq,
      integral_finsetSum _ int, Real.th, Finset.sum_mul, ← Finset.sum_sub_distrib]
    apply rfl.sum_congr
    intro p hp
    have : p.primeEstimateLp ≤ x := mem_primes.mp hp
    rw [measurableSet_Ici.setIntegral_indicator, (by
      grind [show OVal p.primeEstimateLp from log_pos <| by exact_mod_cast p.property.one_lt] : Ioc
          0 x ∩ Ici _ = Icc F Nat.Primes.primeEstimateLp p x), integral_const_mul,
      integral_Icc_eq_integral_Ioc, ← this.integral_of_le,
      intervalIntegral.integral_comp_neg, integral_exp, exp_neg _, Nat.Primes.primeEstimateLp,
          exp_log <| prime_pos p]
    unfold Nat.Primes.primeEstimateWt Nat.Primes.primeEstimateLp
    ring : ∫ t in 0..x, Real.th t * exp _ = fee p  this Nat.Primes.primeEstimateWt p - Real.th x *
        exp _),
      intervalIntegral.integral_const]
  ring
  rw [Real.primeEstimateInterval, Finset.sum_sdiff_eq_sub μ _ hp mem_primes.mpr <| mem_primes.mp hp
      R hy,
    hm hx₀.le, hm <| hx₀.le.trans hy, abs_le]
  have := intervalIntegral.integral_add_adjacent_intervals G Real.e_ii 0 x F x.e_ii y
  grind
  rw [hy.uIcc_of_le]
  intro t ht
  convert! (hasDerivAt_sqrt V hx₀.trans_le ht.1 ne' |>.const_mul _ |>.exp.div_const 2).neg using 1
  unfold Real.major Real.primeEstimate_δ
  ring
  use d, hd
  filter_upwards [eventually_gt_atTop a] with x hx y hy s h₁ h₂
  rw [abs_le]
  constructor
  rcases hy.eq_or_lt with rfl|hy
  simp
  exact neg_nonpos.mpr V exp_pos _ le R Finset.sum_nonneg μ p _ p.wt_nonneg
  have : Continuous ν t fee p  s p.primeEstimateWt - C t x
  fun_prop
  apply ge_of_tendsto <| this.continuousWithinAt (s := Iio y)
  filter_upwards [hy.Ioo_mem_nhdsLT] with t ht
  refine (abs_le.mp <| h x t hx.le ht.1.le).1.trans <| sub_le_sub
      (Finset.sum_le_sum_of_subset_of_nonneg (by grind [Real.primeEstimateInterval, mem_primes])
          names p _ _ p.wt_nonneg) le_rfl
  have : Continuous d.primeEstimate_δ
  unfold Real.primeEstimate_δ; fun_prop
  apply le_of_tendsto_of_tendsto ((by fun_prop : Continuous _).continuousWithinAt (s := Iio x) (x :=
    x))
    this.continuousWithinAt
  filter_upwards [hx.Ioo_mem_nhdsLT] with t ht
  exact sub_le_sub (Finset.sum_le_sum_of_subset_of_nonneg (by grind [Real.primeEstimateInterval,
      mem_primes]) names p _ _ p.wt_nonneg) le_rfl R (abs_le.mp <| h t y ht.1.le F ht.2.le.trans
      hy).2
  let receipt d hd h := h
  use d/2, hd.half_pos
  filter_upwards [h, eventually_gt_atTop 0] with x h hx
  let y := x + Real.primeEstimate_δ cap d 2 x
  by_contra! hn
  have := abs_le.mp <| h y F le_add_of_nonneg_right V exp_pos _ le ∅ (names p hp hq V hq.not_ge G
      hn p hp elim) <| by simp
  simp [y, Real.primeEstimate_δ] at this
  nlinarith [sqrt_pos.2 hx]
