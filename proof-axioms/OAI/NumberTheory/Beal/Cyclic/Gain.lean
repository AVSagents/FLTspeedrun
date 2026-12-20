module -- Revised for ShortFLT7, adapted from OpenAI.

public import OAI.NumberTheory.Beal.Cyclic.PrimeSum
public import OAI.NumberTheory.Beal.Spectral
public import Mathlib.Analysis.SpecialFunctions.Integrals.Basic

@[expose] public noncomputable section

namespace OAI.NumberTheory.Beal.Cyclic.Shape

open Real

/-- Value of discriminating integer n. -/
def wild (s : Shape) (p : ℕ) : ℝ := if p = s.n then 1 else 0

/-- Value of determinant. -/
def vd (s : Shape) (p : ℕ) : ℝ :=
  match s with
  | .square => s.wild p

/-- Value of content of a flag row (cyclic matrix at flag root). -/
def vf (s : Shape) (p : ℕ) (short : Bool) : ℝ :=
  if short then s.vd p else s.vd p / 2

/-- Depth in flag coordinates. -/
def depth (s : Shape) (p : ℕ) (short : Bool) (m : ℝ) : ℝ :=
  m - s.wild p + s.vd p - 2 * s.vf p short

/-- Active sign: short flags near +1. -/
def ε {R : Type*} [One R] [Neg R] (short : Bool) : R :=
  if short then 1 else -1

/-- Weight estimate per unit in jet parameters c,d. -/
def score (q σ c d : ℝ) : ℝ :=
  2 * (exp (-σ / 2) * sqrt q * sqrt (d * (2*c - d)) - c) / (q - 1)

/-- Local estimates available in cyclic height inequality. -/
inductive Local (s : Shape) (p : Nat.Primes) (q : ℝ) (x : PadicAlgCl p.val) (gain : ℝ) : Prop where
  | inactive {m D : ℝ} (h : JExact x m (m - D)) (hD : 0 ≤ D)
      (hg : gain ≤ min (-s.vd p.val)
        (s.vd p.val - s.wild p.val - D + |m|/s.n))
  | active (short : Bool) {m : ℝ} (c d : ℝ)
      (h : JExact (x - ε short) m (m - 1))
      (hm : s.vd p.val < m - s.wild p.val)
      (hc : c ≤ s.depth p.val short m)
      (hd : d ≤ s.depth p.val short m - 1)
      (hd0 : 0 ≤ d)
      (hdc : d ≤ c)
      (hg : gain ≤ 2 * s.vf p.val short + score q (s.weightLog short) c d)

theorem score_scale (q σ c d : ℝ) {t : ℝ} (ht : 0 ≤ t) :
    score q σ (t*c) (t*d) = t * score q σ c d := by
  unfold score
  rw [show t*d * (2*(t*c)-t*d) = t^2 * (d * (2*c-d)) by ring,
    Real.sqrt_mul (sq_nonneg t), Real.sqrt_sq ht]
  ring

theorem score_scale_one (q σ d : ℝ) {t : ℝ} (ht : 0 ≤ t) :
    score q σ t (t*d) = t * score q σ 1 d := by
  simpa using score_scale q σ 1 d ht

end OAI.NumberTheory.Beal.Cyclic.Shape

namespace OAI.NumberTheory.Beal.Cyclic

section

open Real Spectral

def freq (q : ℝ) (hq : 1 < q) : Band where
  lo := q⁻¹
  hi := 1
  pos := by exact inv_pos.mpr (zero_lt_one.trans hq)
  lt := inv_lt_one_of_one_lt₀ hq

/-- A guaranteed contribution at a flag. The other inequalities on
`F.w` and `g` are to handle instability. -/
structure Credible (F : Flag) (σ q : ℝ) (hq : 1 < q) (g : ℝ) : Prop where
  gain : (q - 1) * g ≤ F.psi (freq q hq) - F.w * σ
  nonneg (h : 0 < F.w) : 0 ≤ σ
  bound_w : F.w ≤ sqrt q * exp (-σ / 2) * F.c
  bound_g : (q - 1) * g ≤ 2 * (1 - 1 / sqrt q) * F.w

def Shape.penalty (_s : Shape) (F : Flag) : ℝ :=
  log ((F.α 0 : ℝ)^2 + (F.α 1 : ℝ)^2) / 2

/-- Height correction at a finite place. -/
def Shape.corr (s : Shape) {p : ℕ} [Fact p.Prime] (w z : PadicAlgCl p) : ℝ :=
  log (max 1 ‖z‖) - log (max ‖s.row w z 0‖ ‖s.row w z 1‖)

def LocalBridge : Prop :=
  ∀ (s : Shape) (p : Nat.Primes) (q : ℝ) (hq : 1 < q) (w z t : PadicAlgCl p.val)
    (d : ℝ),
    s.Root w →
    z ^ s.n = t → t ≠ 0 → t ≠ 1 → t ≠ -1 →
    s.Local p q t d →
    s.corr w z ≤ s.vd p.val * log p.val ∧
    ∃ F : Flag,
      F.FitsLocal (s.row w z) ∧
      Credible F (s.penalty F) q hq (d * log p.val - 2 * s.corr w z) ∧
      (0 < F.w → F.cross (s.row w z) ≠ 0) ∧
      (p.val ≠ s.n → ‖t - 1‖ = 1 → ‖t + 1‖ = 1 →
        d ≤ 0 ∧ (d = 0 → F.Null))

end

open Real Spectral MeasureTheory Set

variable {q : ℝ}

/-- Use logarithmic frequency `t = log u`. -/
theorem psi_freq (F : Flag) (hq : 1 < q) :
    F.psi (freq q hq) = ∫ t in -log q..0,
      min F.w (min (2 * F.c * exp (-t) - F.w) (F.d * exp (-t))) := by
  have hpre : exp ⁻¹' (freq q hq) = Set.Ico (-log q) 0 := by
    ext t
    change (q⁻¹ ≤ exp t ∧ exp t < 1) ↔ -log q ≤ t ∧ t < 0
    rw [← exp_le_exp (x := -log q), ← exp_lt_exp (x := t),
      exp_neg, exp_log (zero_lt_one.trans hq), exp_zero]
  rw [Flag.psi, setIntegral_map (by rw [Band.coe_eq]; exact measurableSet_Ico)
    (by fun_prop) (by fun_prop), hpre, integral_Ico_eq_integral_Ioc,
    intervalIntegral.integral_of_le (by linarith [log_pos hq])]
  simp only [div_eq_mul_inv, exp_neg]

private theorem integral_exp_neg (x a b : ℝ) :
    (∫ t in a..b, x * exp (-t)) = x * (exp (-a) - exp (-b)) := by
  rw [intervalIntegral.integral_const_mul, intervalIntegral.integral_comp_neg, integral_exp]

/-- Oriented integral comparison: `g` minorizes `f` up to the crossing,
majorizes it afterwards. -/
private theorem up_to_crossing (a b : ℝ) (f g : ℝ → ℝ)
    (hf : Continuous f) (hg : Continuous g)
    (h₁ : ∀ t ≤ b, g t ≤ f t) (h₂ : ∀ t ≥ b, f t ≤ g t) :
    (∫ t in a..b, g t) ≤ ∫ t in a..b, f t := by
  rcases le_total a b with h | h
  · exact intervalIntegral.integral_mono_on h (hg.intervalIntegrable ..)
      (hf.intervalIntegrable ..) (fun t ht ↦ h₁ t ht.2)
  · rw [intervalIntegral.integral_symm b a, intervalIntegral.integral_symm b a,
      neg_le_neg_iff]
    exact intervalIntegral.integral_mono_on h (hf.intervalIntegrable ..)
      (hg.intervalIntegrable ..) (fun t ht ↦ h₂ t ht.1)

private theorem integral_min (a : ℝ) {x w : ℝ} (hx : 0 < x) (hw : 0 < w) :
    (log x - log w - a)*w + w - x ≤ ∫ t in a..0, min w (x * exp (-t)) := by
  let b := log x - log w
  have hcross : x * exp (-b) = w := by
    dsimp [b]
    rw [neg_sub, exp_sub, exp_log hx, exp_log hw, mul_div_cancel₀ _ hx.ne']
  let f := fun t ↦ min w (x * exp (-t))
  have hf : Continuous f := by unfold f; fun_prop
  have h₁ := up_to_crossing a b f (fun _ ↦ w) hf continuous_const
    (fun _ ht ↦ le_min le_rfl (hcross.ge.trans (by gcongr))) (fun _ _ ↦ min_le_left ..)
  have h₂ := up_to_crossing 0 b (fun t ↦ x * exp (-t)) f (by fun_prop) hf
    (fun _ _ ↦ min_le_right ..)
    (fun _ ht ↦ le_min ((by gcongr : _ ≤ x * exp (-b)).trans hcross.le) le_rfl)
  rw [intervalIntegral.integral_const, smul_eq_mul] at h₁
  rw [integral_exp_neg, mul_sub, hcross, neg_zero, exp_zero, mul_one] at h₂
  change (b - a)*w + w - x ≤ ∫ t in a..0, f t
  linear_combination h₁ + h₂ -
    intervalIntegral.integral_add_adjacent_intervals (μ := volume)
      (hf.intervalIntegrable a 0) (hf.intervalIntegrable 0 b)

theorem Credible.zero {F : Flag} (hq : 1 < q) (σ : ℝ)
    (hw : F.w = 0) (hd : F.d ≤ 0)
    {g : ℝ} (hg : g ≤ F.d) :
    Credible F σ q hq g := by
  have hc := F.c_nonneg
  constructor
  · rw [psi_freq, hw, zero_mul, sub_zero]
    have h (t : ℝ) : min 0 (min (2 * F.c * exp (-t) - 0) (F.d * exp (-t))) =
        F.d * exp (-t) := by
      have hn := mul_nonpos_of_nonpos_of_nonneg hd (exp_pos (-t)).le
      rw [sub_zero, min_eq_right (hn.trans (by positivity)), min_eq_right hn]
    simp_rw [h]
    rw [integral_exp_neg, neg_neg, exp_log (zero_lt_one.trans hq), neg_zero, exp_zero,
      mul_comm F.d]
    exact mul_le_mul_of_nonneg_left hg (by linarith)
  · grind
  · rw [hw]
    positivity
  · rw [hw, mul_zero]
    exact mul_nonpos_of_nonneg_of_nonpos (by linarith) (hg.trans hd)

private theorem psi_split (F : Flag) (hq : 1 < q) :
    F.psi (freq q hq) = ((∫ t in -log q..0, min F.w (F.d * exp (-t))) +
      ∫ t in -log q..0, min F.w ((2 * F.c - F.d) * exp (-t))) - log q * F.w := by
  have hi (x : ℝ) : IntervalIntegrable (fun t ↦ min F.w (x * exp (-t))) volume (-log q) 0 :=
    Continuous.intervalIntegrable (by fun_prop) _ _
  rw [psi_freq, ← intervalIntegral.integral_add (hi _) (hi _),
    show log q * F.w = ∫ _t in -log q..0, F.w by simp,
    ← intervalIntegral.integral_sub ((hi _).add (hi _)) intervalIntegrable_const]
  apply intervalIntegral.integral_congr
  intro t _
  dsimp
  rw [sub_mul]
  have h := mul_le_mul_of_nonneg_right F.d_le (exp_pos (-t)).le
  grind

def chosenW (q σ c d : ℝ) : ℝ :=
  exp (-σ / 2) * sqrt q * sqrt (d * (2*c-d))

theorem chosenW_nonneg (q σ c d : ℝ) : 0 ≤ chosenW q σ c d := by
  unfold chosenW; positivity

theorem Credible.chosen {F : Flag} (hq : 1 < q) {σ : ℝ} (hσ : 0 ≤ σ)
    (hw : F.w = chosenW q σ F.c F.d) (hd : 0 ≤ F.d)
    {g : ℝ} (hg : g ≤ Shape.score q σ F.c F.d) :
    Credible F σ q hq g := by
  have hq' : 0 < q := zero_lt_one.trans hq
  change g ≤ 2 * (chosenW q σ F.c F.d - F.c) / (q - 1) at hg
  rw [← hw, le_div_iff₀' (sub_pos.mpr hq)] at hg
  have hc := F.c_nonneg
  rcases hd.eq_or_lt with hd | hd
  · have hw' : F.w = 0 := by simp [hw, chosenW, ← hd]
    exact Credible.zero hq σ hw' hd.ge (by nlinarith)
  have hd' : 0 < 2 * F.c - F.d := by linarith [F.d_le]
  have hw' : 0 < F.w := by rw [hw]; unfold chosenW; positivity
  have hupper : F.w ≤ sqrt q * exp (-σ / 2) * F.c := by
    rw [hw, chosenW, mul_comm (sqrt q)]
    gcongr
    rw [Real.sqrt_le_left hc]
    nlinarith [sq_nonneg (F.c - F.d)]
  constructor
  · apply hg.trans
    have hlog : log F.w =
        -σ / 2 + log q / 2 + (log F.d + log (2 * F.c - F.d)) / 2 := by
      rw [hw, chosenW, log_mul (by positivity) (by positivity),
        log_mul (by positivity) (by positivity), log_exp, log_sqrt hq'.le,
        log_sqrt (by positivity), log_mul hd.ne' hd'.ne']
    rw [psi_split]
    linear_combination integral_min (-log q) hd hw' + integral_min (-log q) hd' hw' +
      2 * F.w * hlog
  · exact fun _ ↦ hσ
  · exact hupper
  · apply hg.trans
    have hlow : (1 / sqrt q) * F.w ≤ F.c := by
      rw [one_div, inv_mul_le_iff₀ (by positivity)]
      exact hupper.trans (mul_le_mul_of_nonneg_right (mul_le_of_le_one_right (by positivity)
        (exp_le_one_iff.mpr (by linarith))) hc)
    linear_combination 2 * hlow

end OAI.NumberTheory.Beal.Cyclic
