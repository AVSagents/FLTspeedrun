/-
Adapted from OpenAI's Cyclic/Rational.lean and Cyclic/FiberNumbers.lean
at d8a83e95f278. Apache-2.0. Modified to retain only the square construction
and exploit the stronger order hypotheses available in Fermat's equation.
-/
import OAI.NumberTheory.Beal.PrimitiveSum
import OAI.NumberTheory.Beal.Cyclic.FiberGlobal
import OAI.NumberTheory.Beal.Numerics
import Mathlib.Analysis.Complex.ExponentialBounds

noncomputable section
set_option autoImplicit false

namespace OAI.NumberTheory.Beal.Cyclic.Fiber

open Real Shape

private lemma d_four : four.d = 4 := by simp [d, k, s, n]; norm_num

private lemma expense_four : four.expense 1 ≤ 2.020 := by
  simp [expense, s, delta, e, d, k, n, budget, q, totalLoss]
  beal_num

private lemma valid5 : four.Valid 5 0.5675 := by
  constructor <;> simp [unitGain, q, minM, s, score, weightLog, same, cap] <;> beal_num

private lemma valid7 : four.Valid 7 0.5858 := by
  constructor <;> simp [unitGain, q, minM, s, score, weightLog, same, cap] <;> beal_num

variable {F : Fiber} {T U V m u v : ℕ} {r j : ℝ}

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
    (full : Full u U) (nn : 0 ≤ r) (rate : 1 ≤ r*u + u / F.d) :
    F.Pays (X : PadicAlgCl p.val) (ν p U) (r * ν p U) := by
  have ne : X ≠ 0 := by omega
  have one : JExact (X : PadicAlgCl p.val) (ν p U) (ν p U - 1) := by
    rw [ν, Nat.factorization_def U p.property, ← absEq]
    exact .intCast ne
  refine ⟨ν_nonneg p U, one, ?_⟩
  rcases ν_order p full with e | large
  · simpa [e] using (JBound.intCast X).exact one.val
  · have := F.d_pos
    exact one.mono (sub_le_sub_left (rate.trans (by gcongr)) _)

private lemma square_estimate (global : Global Shape.Local)
    (h : PrimitiveSum T U V) (fT : Full m T) (fU : Full u U) (fV : Full v V)
    (eq : T = U + V) (good : four.Valid m j) (nn : 0 ≤ r)
    (rateU : 1 ≤ r*u + u / four.d) (rateV : four.d ≤ v)
    {A : ℝ} (big : 9 ≤ A)
    (top : log ((U : ℝ) ^ (2 / four.d) + (V : ℝ) ^ (2 / four.d)) ≤ A) :
    j * log T - r * log U ≤ A + four.expense 1 := by
  let X : ℤ := U
  let Y : ℤ := -(V:ℤ)
  have absX : X.natAbs = U := by simp [X]
  have absY : Y.natAbs = V := by simp [Y]
  have diff : X - Y = T := by simp [X, Y, eq]
  have fam : four.Family (fun _ : Unit => (X : Qbar)) (fun _ => (Y : Qbar)) := by
    have x : (X : Qbar) ≠ 0 := by exact_mod_cast show X ≠ 0 from by have := h.b_pos; omega
    have y : (Y : Qbar) ≠ 0 := by exact_mod_cast show Y ≠ 0 from by have := h.c_pos; omega
    have xy : (X : Qbar) ≠ Y := by exact_mod_cast show X ≠ Y from by have := h.a_pos; omega
    exact ⟨fun _ => x, fun _ => y, fun _ => xy, (fun e => by cases e), by simp⟩
  rw [← Fintype.card_unit]
  refine bound global good fam
    (((HasPrimeSum.factorization T).const_mul j).sub
      ((HasPrimeSum.factorization U).const_mul r)) big ?_ ?_
  · intro σ i
    have norm (z : ℤ) : ‖σ z‖ = z.natAbs := by simp
    rw [arch, norm, norm, absX, absY]
    exact top
  · intro p σ
    rw [map_intCast, map_intCast]
    have inp : four.Input m j (X : PadicAlgCl p.val) Y (j * ν p T - r * ν p U) := by
      have tax := mul_nonneg nn (ν_nonneg p U)
      refine .mk (pays_int p h.b_pos absX fU nn rateU) ?_ (ν_min p h) ?_
        (ν_order p fT) tax le_rfl
      · exact (pays_int p h.c_pos absY fV (le_refl 0)
          (by simpa using (one_le_div four.d_pos).mpr rateV)).mono (by simpa using tax)
      · rw [← Int.cast_sub, diff, Int.cast_natCast, ν, Nat.factorization_def _ p.property]
        exact .natCast h.a_pos.ne'
    exact ⟨fun _ => _, fun _ => inp, by simp [ν]⟩

private lemma bitlog {n : ℕ} (h : 2^n ≤ T) : n * log 2 ≤ log T := by
  rw [← log_pow]
  exact log_le_log (by positivity) (by exact_mod_cast h)

/-- At a putative large solution the square construction charges at most
half the log height plus a constant, against the stronger local slope. -/
private lemma comparison (global : Global Shape.Local)
    (h : PrimitiveSum T U V) (eq : T = U + V)
    (fT : Full m T) (fU : Full m U) (fV : Full m V)
    (hm : 4 ≤ m) (g : four.Valid m j) (big : 9 ≤ (log 2 + log T)/2) :
    j * log T ≤ (log 2 + log T)/2 + 2.020 := by
  have tp := h.a_pos
  have up := h.b_pos
  have top : log ((U : ℝ) ^ (2/four.d) + (V : ℝ) ^ (2/four.d))
      ≤ (log 2 + log T)/2 := by
    rw [show 2/four.d = 1/2 by norm_num [d_four], ← sqrt_eq_rpow,
      ← sqrt_eq_rpow, ← log_mul (by norm_num) (by positivity),
      ← log_sqrt (by positivity), eq, Nat.cast_add]
    refine log_le_log (by positivity) (le_sqrt_of_sq_le ?_)
    linarith only [sq_nonneg (√(U:ℝ) - √(V:ℝ)),
      sq_sqrt (Nat.cast_nonneg U), sq_sqrt (Nat.cast_nonneg V)]
  have b := square_estimate global h fT (fU.mono hm) (fV.mono hm) eq g le_rfl
    (by norm_num [d_four]) (by norm_num [d_four]) big top
  linarith only [b, expense_four]

theorem fermat_bounds (global : Global Shape.Local)
    (h : PrimitiveSum T U V) (eq : T = U + V)
    (fT : Full m T) (fU : Full m U) (fV : Full m V) (hm : 5 ≤ m) :
    T < 2^51 ∧ (7 ≤ m → T < 2^40) := by
  constructor
  · by_contra! ge
    have low : 51 * log 2 ≤ log T := by exact_mod_cast bitlog ge
    have g : four.Valid (5 : ℕ) 0.5675 := by exact_mod_cast valid5
    have b := comparison global h eq (fT.mono hm) (fU.mono hm) (fV.mono hm) (by decide) g
      (by linarith only [low, log_two_gt_d9])
    linarith only [b, low, log_two_gt_d9]
  · intro h7
    by_contra! ge
    have low : 40 * log 2 ≤ log T := by exact_mod_cast bitlog ge
    have g : four.Valid (7 : ℕ) 0.5858 := by exact_mod_cast valid7
    have b := comparison global h eq (fT.mono h7) (fU.mono h7) (fV.mono h7) (by decide) g
      (by linarith only [low, log_two_gt_d9])
    linarith only [b, low, log_two_gt_d9]

end OAI.NumberTheory.Beal.Cyclic.Fiber
