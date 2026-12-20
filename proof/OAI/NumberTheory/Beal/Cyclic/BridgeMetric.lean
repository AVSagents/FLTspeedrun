module -- Omitted unused declarations for ShortFLT, adapted from OpenAI.

public import OAI.NumberTheory.Beal.Cyclic.Shape
public import OAI.NumberTheory.Beal.Cyclic.LocalBridge
public import OAI.NumberTheory.Beal.Spectral.Basic

@[expose] public section
noncomputable section
set_option autoImplicit false

namespace OAI.NumberTheory.Beal.Cyclic.Shape

open Real Spectral
open scoped ComplexConjugate Matrix

variable (s : Shape)

/-- Unscaled discriminant length. -/
def D : ℝ := sqrt (4 - (s.e : ℝ)^2)

lemma D_pos : 0 < s.D := by cases s; norm_num [D, e]

lemma D_sq : s.D^2 = 4 - (s.e : ℝ)^2 := sq_sqrt (by cases s; norm_num [e])

lemma delta_eq : s.delta = log s.D := rfl

/-- Squared norm of a complex row. -/
def Q (y : Fin 2 → ℂ) : ℝ :=
  ((s.D * ‖y 0‖)^2 + ‖2 * y 1 + s.e * y 0‖^2) / (2 * s.D)

lemma Q_pos {y : Fin 2 → ℂ} (hy : y ≠ 0) : 0 < s.Q y := by
  have := s.D_pos
  unfold Q
  by_cases h : y 0 = 0
  · have h' : y 1 ≠ 0 := by
      intro h1
      apply hy; funext i; rcases (show i = 0 ∨ i = 1 by omega) with rfl | rfl <;> assumption
    rw [h, mul_zero, add_zero, norm_mul, Complex.norm_ofNat]
    positivity
  positivity

lemma Q_smul (a : ℂ) (y : Fin 2 → ℂ) :
    s.Q (a • y) = ‖a‖^2 * s.Q y := by
  simp only [Q, Pi.smul_apply, smul_eq_mul]
  rw [show 2 * (a * y 1) + s.e * (a * y 0) = a * (2 * y 1 + s.e * y 0) by ring,
    norm_mul, norm_mul a]
  ring

lemma Q_row {w : ℂ} (hw : s.Root w) (z : ℂ) :
    s.Q (s.row w z) = s.D * (1 + ‖z‖^2) := by
  have he : (2 * w + s.e)^2 = -((s.D:ℂ)^2) := by
    rw [← Complex.ofReal_pow, D_sq]
    push_cast
    unfold Root at hw
    linear_combination 4 * hw
  have hn : ‖2 * w + s.e‖^2 = s.D^2 := by
    simpa using congrArg (‖·‖) he
  have hl : 2 * s.row w z 1 + s.e * s.row w z 0 =
      (2 * w + s.e) * (1 + z) := by simp [row]; ring
  rw [Q, hl, norm_mul, mul_pow, mul_pow, hn]
  rw [show s.row w z 0 = 1 - z from rfl]
  apply (div_eq_iff (by have := s.D_pos; positivity)).mpr
  simp only [← Complex.normSq_eq_norm_sq, Complex.normSq_sub, Complex.normSq_add, map_one]
  ring

lemma Q_alpha (F : Flag) :
    s.Q (fun i ↦ F.α i) =
      (2 * ((F.α 0:ℝ)^2 + s.e * (F.α 0:ℝ) * F.α 1 + (F.α 1:ℝ)^2)) / s.D := by
  simp only [Q, mul_pow, s.D_sq, ← Complex.normSq_eq_norm_sq, Complex.normSq_apply]
  simp
  ring

lemma penalty_eq (F : Flag) :
    s.penalty F = log (s.Q (fun i ↦ F.α i)) / 2 := by
  have hp := s.Q_pos (F.α_ne_zero (R := ℂ))
  rw [Q_alpha, lt_div_iff₀ s.D_pos, zero_mul, mul_pos_iff_of_pos_left zero_lt_two] at hp
  rw [Q_alpha, log_div (mul_ne_zero (by norm_num) hp.ne') s.D_pos.ne',
    log_mul (by norm_num) hp.ne', penalty, delta_eq]
  ring

lemma wedge_le (x y : Fin 2 → ℂ) :
    ‖x 0 * y 1 - x 1 * y 0‖^2 ≤ s.Q x * s.Q y := by
  let a := s.D * ‖x 0‖
  let b := ‖2 * x 1 + s.e * x 0‖
  let c := s.D * ‖y 0‖
  let d := ‖2 * y 1 + s.e * y 0‖
  have h : 2 * ‖x 0 * y 1 - x 1 * y 0‖ ≤ ‖x 0‖ * d + b * ‖y 0‖ := by
    have e : 2 * (x 0 * y 1 - x 1 * y 0) =
        x 0 * (2 * y 1 + s.e * y 0) - (2 * x 1 + s.e * x 0) * y 0 := by ring
    rw [← Complex.norm_ofNat 2, ← norm_mul, e]
    simpa only [norm_mul] using norm_sub_le (x 0 * (2 * y 1 + s.e * y 0))
      ((2 * x 1 + s.e * x 0) * y 0)
  have := s.D_pos
  rw [Q, Q, div_mul_div_comm, ← sq, le_div_iff₀ (by positivity), ← mul_pow]
  refine (pow_le_pow_left₀ (by positivity) (show _ ≤ a*d + b*c from ?_) _).trans ?_
  · dsimp only [a,c]
    linear_combination s.D * h
  · change _ ≤ (a^2 + b^2) * (c^2 + d^2)
    linear_combination sq_nonneg (a*c - b*d)


lemma square_D : square.D = 2 := by
  norm_num [D, e]
  rw [show (4:ℝ) = 2^2 by norm_num, sqrt_sq (by norm_num)]

lemma scalar_fee (F : Flag) {r : ℝ} (hr : 0 < r) :
    F.fee ((r:ℂ) • (1 : Matrix (Fin 2) (Fin 2) ℂ)) = square.penalty F := by
  let a : Fin 2 → ℂ := fun i ↦ F.α i
  have hp : 0 < square.Q a := square.Q_pos F.α_ne_zero
  have ha : a ⬝ᵥ a = (square.Q a : ℂ) := by
    rw [Q_alpha, square_D]
    simp [dotProduct, Fin.sum_univ_two, a, e]
    ring
  rw [penalty_eq]
  let := invertibleOfNonzero (show (r:ℂ) ≠ 0 by exact_mod_cast hr.ne')
  change log ‖((r:ℂ) • (1 : Matrix (Fin 2) (Fin 2) ℂ)).det‖ / 4 +
      log ‖(a ᵥ* ((r:ℂ) • (1 : Matrix (Fin 2) (Fin 2) ℂ))⁻¹) ⬝ᵥ a‖ / 2 = _
  rw [Matrix.inv_smul _ _ (by simp), invOf_eq_inv, inv_one, Matrix.vecMul_smul, Matrix.vecMul_one,
    smul_dotProduct, smul_eq_mul, ha, norm_mul, norm_inv, Complex.norm_real,
    Complex.norm_real, Real.norm_eq_abs, Real.norm_eq_abs, abs_of_pos hr, abs_of_pos hp,
    log_mul (by positivity) hp.ne', log_inv, Matrix.det_smul, Matrix.det_one, mul_one,
    norm_pow, Complex.norm_real, Real.norm_eq_abs, abs_of_pos hr, log_pow, Fintype.card_fin]
  change _ = log (square.Q a) / 2
  push_cast
  ring

end OAI.NumberTheory.Beal.Cyclic.Shape
