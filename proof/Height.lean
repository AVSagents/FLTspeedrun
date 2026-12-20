/-
Adapted from OpenAI's Cyclic/Rational.lean and Cyclic/FiberNumbers.lean
at d8a83e95f278. Apache-2.0. ShortFLT3 modifies the proof to retain only the square construction
and exploit the stronger order hypotheses available in Fermat's equation.
-/
import OAI.NumberTheory.Beal.PrimitiveSum
import OAI.NumberTheory.Beal.Cyclic.FiberGlobal
import Mathlib.Analysis.Complex.ExponentialBounds

noncomputable section
set_option autoImplicit false

namespace OAI.NumberTheory.Beal.Cyclic.Fiber

open Real Shape

/-- Compare small rational powers to nearby powers of two. -/
private lemma expense_four : expense ≤ 2.021 := by
  have h₁ := log_le_sub_one_of_pos (show (0:ℝ) < (21/8)^5 / 2^7 by norm_num)
  have h₂ := log_le_sub_one_of_pos (show (0:ℝ) < 2^7 / (13/8)^10 by norm_num)
  have h₃ := log_le_sub_one_of_pos (show (0:ℝ) < 4.001 / 2^2 by norm_num)
  rw [log_div (by positivity) (by positivity), log_pow, log_pow] at h₁ h₂
  rw [log_div (by positivity) (by positivity), log_pow] at h₃
  rw [expense, budget, q, delta, e, Nat.cast_zero, zero_pow (by decide), sub_zero,
    log_sqrt (by norm_num), show (4:ℝ) = 2^2 by norm_num, log_pow,
    show (21:ℝ)/8-1 = 13/8 by norm_num]
  push_cast at *
  rw [max_def]
  split <;> linarith only [h₁,h₂,h₃,log_two_lt_d9]

private lemma gain {m j a : ℝ} (hm : 4 ≤ m) (hc : j ≤ 5/6*((m-1)/m))
    (ha : 0 ≤ a) (hs : a^2 ≤ 21/8 * (((m-1)/m)*(2-(m-1)/m)))
    (hj : j ≤ ((1 + 0.84089)*a - 2)/(21/8 - 1)) : Valid m j := by
  have he : 0.84089 ≤ exp (-(log 2 / 2) / 2) := by
    apply (pow_le_pow_iff_left₀ (by norm_num) (exp_pos _).le (by decide : 4 ≠ 0)).mp
    rw [← exp_nat_mul, show ((4:ℕ):ℝ) * (-(log 2/2)/2) = -log 2 by push_cast; ring,
        exp_neg, exp_log (by norm_num)]
    norm_num
  have h := le_sqrt_of_sq_le hs
  rw [Real.sqrt_mul (by norm_num : (0:ℝ) ≤ 21/8)] at h
  have hp := mul_le_mul he h ha (exp_pos _).le
  refine ⟨hm,hc,?_⟩
  simp only [unitGain, score, weightLog, q, neg_zero, zero_div, exp_zero, one_mul, mul_one]
  linear_combination 16/13 * h + 16/13 * hp + 2 * hj

private lemma valid5 : Valid 5 0.5675 := by
  apply gain (a := 1.58745) <;> norm_num

private lemma valid7 : Valid 7 0.5858 := by
  apply gain (a := 1.60356) <;> norm_num

variable {T U V m u : ℕ} {j : ℝ}

private def ν (p : Nat.Primes) (U : ℕ) : ℝ := U.factorization p.val

private lemma ν_nonneg (p : Nat.Primes) (U : ℕ) : 0 ≤ ν p U :=
  Nat.cast_nonneg _

private lemma ν_order (p : Nat.Primes) (full : Full u U) :
    ν p U = 0 ∨ (u : ℝ) ≤ ν p U := by
  by_cases hd : p.val ∣ U
  · exact .inr (Nat.cast_le.mpr (full _ p.property hd))
  · left; simp [ν, Nat.factorization_eq_zero_of_not_dvd hd]

private lemma ν_min (p : Nat.Primes) (h : PrimitiveSum T U V) :
    min (ν p U) (ν p V) = 0 := by
  unfold ν
  rw [← Nat.cast_min]
  change ((((U.factorization ⊓ V.factorization) : ℕ →₀ ℕ) p.val : ℕ) : ℝ) = 0
  rw [← Nat.factorization_gcd h.b_pos.ne' h.c_pos.ne', h.bc.gcd_eq_one]
  simp

private lemma pays_int (p : Nat.Primes) (pos : 0 < U) {X : ℤ} (absEq : X.natAbs = U)
    (full : Full 4 U) : Pays (X : PadicAlgCl p.val) (ν p U) := by
  have ne : X ≠ 0 := by omega
  have one : JExact (X : PadicAlgCl p.val) (ν p U) (ν p U - 1) := by
    rw [ν, Nat.factorization_def U p.property, ← absEq]
    exact .intCast ne
  refine ⟨ν_nonneg p U, one, ?_⟩
  rcases ν_order p full with e | large
  · simpa [e] using (JBound.intCast X).exact one.val
  · norm_num at large
    exact one.mono (by linarith)

private lemma bitlog {n : ℕ} (h : 2^n ≤ T) : n * log 2 ≤ log T := by
  rw [← log_pow]
  exact log_le_log (by positivity) (by exact_mod_cast h)

/-- At a putative large solution the square construction charges at most
half the log height plus a constant, against the stronger local slope. -/
private lemma comparison (global : Global Shape.Local)
    (h : PrimitiveSum T U V) (eq : T = U + V)
    (fT : Full m T) (fU : Full m U) (fV : Full m V)
    (hm : 4 ≤ m) (g : Valid m j) (big : 9 ≤ (log 2 + log T)/2) :
    j * log T ≤ (log 2 + log T)/2 + 2.021 := by
  have tp := h.a_pos
  have up := h.b_pos
  have top : log (√(U:ℝ) + √(V:ℝ)) ≤ (log 2 + log T)/2 := by
    rw [← log_mul (by norm_num) (by positivity),
      ← log_sqrt (by positivity), eq, Nat.cast_add]
    refine log_le_log (by positivity) (le_sqrt_of_sq_le ?_)
    linarith only [sq_nonneg (√(U:ℝ) - √(V:ℝ)),
      sq_sqrt (Nat.cast_nonneg U), sq_sqrt (Nat.cast_nonneg V)]
  let X : ℤ := U
  let Y : ℤ := -(V:ℤ)
  have absX : X.natAbs = U := by simp [X]
  have absY : Y.natAbs = V := by simp [Y]
  have diff : X - Y = T := by simp [X, Y, eq]
  have x : (X : Qbar) ≠ 0 := by exact_mod_cast show X ≠ 0 from by have := h.b_pos; omega
  have y : (Y : Qbar) ≠ 0 := by exact_mod_cast show Y ≠ 0 from by have := h.c_pos; omega
  have xy : (X : Qbar) ≠ Y := by exact_mod_cast show X ≠ Y from by have := h.a_pos; omega
  refine le_trans ?_ (add_le_add le_rfl expense_four)
  refine bound global g x y xy ((HasPrimeSum.factorization T).const_mul j) big ?_ ?_
  · intro σ
    have norm (z : ℤ) : ‖σ z‖ = z.natAbs := by simp
    rw [arch, norm, norm, absX, absY]
    exact top
  · intro p σ
    rw [map_intCast, map_intCast]
    refine .mk (pays_int p h.b_pos absX (fU.mono hm)) (pays_int p h.c_pos absY (fV.mono hm))
      (ν_min p h) ?_ (ν_order p fT) rfl
    rw [← Int.cast_sub, diff, Int.cast_natCast, ν, Nat.factorization_def _ p.property]
    exact .natCast h.a_pos.ne'

theorem fermat_bounds (global : Global Shape.Local)
    (h : PrimitiveSum T U V) (eq : T = U + V)
    (fT : Full m T) (fU : Full m U) (fV : Full m V) (hm : 5 ≤ m) :
    T < 2^51 ∧ (7 ≤ m → T < 2^40) := by
  constructor
  · by_contra! ge
    have low : 51 * log 2 ≤ log T := by exact_mod_cast bitlog ge
    have g : Valid (5 : ℕ) 0.5675 := by exact_mod_cast valid5
    have b := comparison global h eq (fT.mono hm) (fU.mono hm) (fV.mono hm) (by decide) g
      (by linarith only [low, log_two_gt_d9])
    linarith only [b, low, log_two_gt_d9]
  · intro h7
    by_contra! ge
    have low : 40 * log 2 ≤ log T := by exact_mod_cast bitlog ge
    have g : Valid (7 : ℕ) 0.5858 := by exact_mod_cast valid7
    have b := comparison global h eq (fT.mono h7) (fU.mono h7) (fV.mono h7) (by decide) g
      (by linarith only [low, log_two_gt_d9])
    linarith only [b, low, log_two_gt_d9]

end OAI.NumberTheory.Beal.Cyclic.Fiber
