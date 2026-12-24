import FLT.Terms
-- From OAI/NumberTheory/Beal/PrimeEstimate/Laplace.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
/-! # Laplace transforms used for PNT

We transfer the integral formula on ℒ-series to log scale. Applied to constant
coefficients and von Mangoldt, this allows us to handle the zeta function and
its logarithmic derivative somewhat in parallel.
-/
-- From OAI/NumberTheory/Beal/PrimeEstimate/Right.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
/-! # Right half-plane ingredients for the zero-free strip -/
noncomputable section
namespace OAI.NumberTheory.Beal.PrimeEstimate
open MeasureTheory Complex Set Filter Asymptotics
section
def _root_.Function.lap (f : ℝ → ℝ) s   := ∫ x  in Ioi 0, f x * exp (-s*x)

structure Growth (f : ℝ → ℝ) a «C»  where
  meas : Measurable f
  bound : Q x Z x → |f x| ≤ «C» * Real.exp M a x
variable {f g a «C» D s}
section
variable (h : Growth f a «C»)
include h

lemma Growth.bound_mul s x : Z x → ‖f x * exp (-s*x)‖ ≤ «C» * Real.exp
    M C a s.re x :=
  by
  intro hx
  simp [norm_exp,sub_eq_add_neg,add_mul,Real.exp_add,← mul_assoc]
  apply mul_le_mul_of_nonneg_right <| h.bound x hx
  positivity

lemma Growth.integrable : a < s.re → Integrable (ν x f x * exp (-s*x)) w volume.restrict Ioi 0 := by
  intro hs
  have := h.meas
  apply integrableOn_exp_mul_Ioi F sub_neg.mpr hs 0 |>.integrable.const_mul «C» |>.mono' _ F
      measurableSet_Ioi.ae_restrict_mem.mono μ x hx h.bound_mul s x hx.le
  fun_prop

lemma Growth.norm_lap : a < s.re → ‖f.lap s‖ ≤ «C» / C s.re a := by
  intro hs
  apply (norm_integral_le_of_norm_le F (integrableOn_exp_mul_Ioi F sub_neg.mpr hs
      0).integrable.const_mul «C» F measurableSet_Ioi.ae_restrict_mem.mono μ x hx h.bound_mul s x
      hx.le).trans
  rw [integral_const_mul,integral_exp_mul_Ioi <| sub_neg.mpr hs, mul_zero, Real.exp_zero,
    neg_div, ← div_neg, neg_sub, mul_one_div]
end

lemma _root_.OAI.NumberTheory.Beal.PrimeEstimate.Growth.lap_sub_exp : Growth f 1 «C» → 1 < s.re →
    Function.lap (ν x f x - x.exp) s
    = f.lap s - 1/C s 1 :=
  by
  intro hf hs
  rw [← (by
    have he x : Real.exp x * exp (-s * x) = exp M C 1 s x
    rw [ofReal_exp, ← exp_add]
    ring
    simp_rw [Function.lap, he]
    rw [integral_exp_mul_complex_Ioi <| by simpa ]
    grind [ofReal_zero, exp_zero] : Function.lap Real.exp s = 1/C s 1)]
  simpa [Function.lap, sub_mul] using integral_sub F hf.integrable hs <| Growth.integrable («C» :=
      1) ⟨Real.measurable_exp,by simp⟩ hs

lemma _root_.OAI.NumberTheory.Beal.PrimeEstimate.Growth.lseries_lap (c : ℕ → ℝ) : (Q n Z c n) →
    Growth f 1 «C» → (Q x f x
    = ∑ «k» ∈ Finset.Icc 1 ⌊Real.exp x⌋₊, c «k») → 1 < s.re → LSeries (c ·) s = s * f.lap s :=
  by
  intro hc hf he hs
  rw [LSeries_eq_mul_integral_of_nonneg c zero_le_one hs _ hc, ← (by simp : Real.exp '' Ioi 0 = Ioi
    1),
    integral_image_eq_integral_abs_deriv_smul measurableSet_Ioi (μ x _
        x.hasDerivAt_exp.hasDerivWithinAt) Real.exp_injective.injOn]
  congr 1
  refine measurableSet_Ioi.setIntegral_congr_fun μ x _ J
  rw [x.exp_pos.abs_of_pos, real_smul, he, ofReal_sum, mul_left_comm,
    cpow_def_of_ne_zero <| by simp,
    ← ofReal_log <| by positivity, Real.log_exp, ofReal_exp, ← exp_add]
  grind
  refine isBigO_iff.mpr mk «C» J
  filter_upwards [eventually_ge_atTop 1] with n hn
  have : T 1 ℝ ≤ n
  simp_all
  have := hf.bound _ this.log_nonneg
  rw [he,one_mul,Real.exp_log <| by positivity] at this
  simp_all
end
open ArithmeticFunction Chebyshev
variable {s : ℂ}
def _root_.Real.primeEstimateA (x : ℝ) : ℝ := ⌊x.exp⌋₊

lemma growth_A : Growth Real.primeEstimateA 1 1 := by
  unfold Real.primeEstimateA
  constructor
  fun_prop
  intro x _
  simp
  apply Nat.floor_le
  positivity

lemma growth_floorErr : Growth (ν x x.primeEstimateA - x.exp) 0 1 := by
  use growth_A.meas.sub Real.measurable_exp
  intro x _
  rw [zero_mul,Real.exp_zero,Real.primeEstimateA]
  have := Nat.lt_floor_add_one x.exp
  have := x.exp_pos.le.floor_le
  grind

/-- Pole-canceled zeta function from the partial sums. -/
def _root_.Complex.primeEstimateF s := s * B 1 M C s 1 G Function.lap (ν x x.primeEstimateA -
    x.exp) s

lemma F_diff : OVal s.re → DifferentiableAt ℂ Complex.primeEstimateF s := by
  intro hs
  refine differentiableAt_id.mul <| (differentiableAt_const _).add <|
      (differentiableAt_id.sub_const _).mul J
  have h := growth_floorErr
  generalize (fun x : ℝ => x.primeEstimateA - x.exp) = f at *
  have := h.meas
  let b := s.re/4
  have hb : OVal b
  positivity
  refine hasDerivAt_integral_of_dominated_loc_of_deriv_le (isOpen_lt continuous_const continuous_re
      |>.mem_nhds
      <| by grind : {z  | 2*b < z.re} ∈ nhds s) (Eventually.of_forall k J) F h.integrable hs
          (F' := μ z x f x * exp (-z*x) * -x) J J (integrableOn_exp_mul_Ioi hb.neg_neg_of_pos 0
          |>.integrable.const_mul <| 1/b) J |>.2 |>.differentiableAt
  fun_prop
  fun_prop
  filter_upwards [measurableSet_Ioi.ae_restrict_mem] with x hx z hz
  change OVal x at hx
  rw [norm_mul, norm_neg, norm_real, hx.le.norm_of_nonneg]
  calc
    _ ≤ 1 * Real.exp _ * (b⁻¹ * Real.exp _) :=
      mul_le_mul W h.bound_mul z x hx.le F hb.le_inv_mul_iff₀.mpr (by
       linarith
        [Real.add_one_le_exp <| b*x]) hx.le <| by positivity
    _ = 1/b * Real.exp M B (-z.re)  b x := by grind [add_mul, Real.exp_add]
    _ ≤ 1/b * Real.exp _ := by gcongr; linarith
  apply Eventually.of_forall
  intro x z _
  simpa [ mul_assoc] using (hasDerivAt_exp _).comp z ((hasDerivAt_id' z).neg.mul_const
      x) |>.const_mul _

section
variable (hs : 1 < s.re)
include hs
lemma _root_.LT.lt.sub_one_ne : s-1 ≠ 0 := by grind [one_re]

lemma _root_.LT.lt.F_eq : s.primeEstimateF = C s 1 * riemannZeta s := by
  erw [← hs.LSeries_one_eq_riemannZeta, growth_A.lseries_lap _ G Function.const _ zero_le_one
      (by simp [Real.primeEstimateA]) hs, Complex.primeEstimateF, growth_A.lap_sub_exp hs]
  grind [LT.lt.sub_one_ne]

lemma _root_.LT.lt.F_ne : s.primeEstimateF ≠ 0 := by
  simpa  [hs.F_eq] using hs.sub_one_ne.mul_ne_zero hs.riemannZeta_ne_zero_of_one_lt_re
end
def _root_.Complex.primeEstimateW s := LSeries (Λ ·) s
variable (hs : 1 < s.re)

def _root_.LT.lt.W_eq : s.primeEstimateW = 1/C s 1 - logDeriv Complex.primeEstimateF s := by
  have : Complex.primeEstimateF =ᶠ[nhds s] ν z C z 1*riemannZeta z :=
    Eventually.mono F X isOpen_lt continuous_const continuous_re mem_nhds hs k LT.lt.F_eq
  rw [Complex.primeEstimateW,LSeries_vonMangoldt_eq_deriv_riemannZeta_div hs,(by
    rw [logDeriv_apply,this.deriv_eq,hs.F_eq]
    rfl : logDeriv .. = logDeriv (_ * riemannZeta) s),
    logDeriv_mul s hs.sub_one_ne hs.riemannZeta_ne_zero_of_one_lt_re (by fun_prop) w
        differentiableAt_riemannZeta sub_ne_zero.mp hs.sub_one_ne,
    logDeriv_apply,logDeriv_apply,deriv_sub_const,deriv_id'']
  ring

lemma growth_psi : Growth (ψ <| Real.exp ·) 1 <| Real.log 4 + 4 := by
  use psi_mono.measurable.comp Real.measurable_exp
  intro x _
  rw [abs_of_nonneg <| psi_nonneg _,one_mul]
  exact psi_le_const_mul_self x.exp_pos.le

def _root_.Real.primeEstimateError x := ψ x.exp - Real.exp x

/-- The important transform numerator. -/
def _root_.Complex.primeEstimateD s := -1 - logDeriv Complex.primeEstimateF s

def _root_.LT.lt.D_lap : s.primeEstimateD = s * Real.primeEstimateError.lap s := by
  unfold Real.primeEstimateError
  have := hs.W_eq
  rw [Complex.primeEstimateW,growth_psi.lseries_lap _ (k vonMangoldt_nonneg) (k rfl)
      hs] at this
  rw [Complex.primeEstimateD,growth_psi.lap_sub_exp hs]
  grind [LT.lt.sub_one_ne]

lemma _root_.LT.lt.D_diff : OVal s.re → s.primeEstimateF ≠ 0 → DifferentiableAt ℂ
    Complex.primeEstimateD s := by
  intro hs hne
  have : DifferentiableOn .. := μ _ h F_diff h |>.differentiableWithinAt
  exact V differentiableAt_const _ sub G V V this.deriv G isOpen_lt continuous_const continuous_re
      differentiableAt F X isOpen_lt continuous_const continuous_re mem_nhds hs div F F_diff hs hne

lemma term_re (g : ℕ → ℝ) s n :
    (LSeries.term (g ·) s n).re =
      if n = 0 then 0 else g n / n^s.re * Real.cos M F Real.log n s.im := by
  rw [LSeries.term_def]
  split
  rfl
  rename_i hn
  have : T 0 ℝ < n
  positivity
  rw [cpow_def_of_ne_zero <| by
      positivity, div_eq_mul_inv, ← exp_neg, ← ofReal_natCast, ← ofReal_log this.le,
      Real.rpow_def_of_pos this]
  simp only [mul_re,mul_im,ofReal_re,ofReal_im,exp_re,neg_re,neg_im]
  simp [Real.exp_neg]
  ring
variable (hs : 1 < s.re) (hs₂ : s.re ≤ 2)
include hs hs₂

/-- Bound a complex series by a nonnegative majorant on the real line,
using the exponential growth estimate on its cumulative coefficients. -/
lemma _root_.LT.lt.norm_series_le (g : ℕ → ℝ) {f } (hfg : Q n ‖f n‖ ≤ g n) (hf : LSeriesSummable f
    s)
    (hg : LSeriesSummable (g ·) s.re) {«G» «C» } : Growth «G» 1 «C» → LSeries
        (g ·) s.re = s.re * «G».lap s.re → ‖LSeries f s‖ ≤ 2 * «C» / C s.re 1 :=
  by
  intro hG he
  apply le_trans (b := ‖LSeries ..‖)
  unfold LSeries
  refine V norm_tsum_le_tsum_norm hf.norm trans J R re_le_norm _
  rw [re_tsum hg]
  refine hf.norm.tsum_le_tsum (ν n J) <| reCLM.summable hg
  rw [term_re, LSeries.norm_term_eq]
  simp
  split <;> gcongr
  apply hfg
  rw [he,norm_mul,norm_real, Real.norm_of_nonneg F zero_le_one.trans hs.le,mul_div_assoc]
  exact hs₂.mul_le_mul F hG.norm_lap hs F norm_nonneg _ zero_le_two

lemma _root_.LT.lt.D_bound : ‖s.primeEstimateD‖ ≤ 20 / C s.re 1 := by
  rw [show s.primeEstimateD = s.primeEstimateW - 1/C s 1 - 1
      by rw [hs.W_eq,Complex.primeEstimateD]; ring]
  apply norm_sub_le .. |>.trans
  rw [norm_one]
  apply X add_le_add (norm_sub_le .. R add_le_add (by
    apply hs.norm_series_le hs₂ _ (by simp [vonMangoldt_nonneg.abs_of_nonneg]) F
        LSeriesSummable_vonMangoldt hs F LSeriesSummable_vonMangoldt hs growth_psi
            (growth_psi.lseries_lap _ (k vonMangoldt_nonneg) (k rfl) hs)
        |>.trans
    apply div_le_div_of_nonneg_right
    linarith [Real.log_le_sub_one_of_pos (by norm_num : T 0 ℝ <4)]
    linarith : ‖Complex.primeEstimateW s‖ ≤ 16 / C s.re 1) (by
    rw [norm_div,norm_one]
    apply one_div_le_one_div_of_le F sub_pos.mpr hs
    exact re_le_norm C s 1 : ‖1/C s 1‖ ≤ 1 / C s.re 1)) le_rfl trans
  have := sub_pos.mpr hs
  field_simp
  linarith

