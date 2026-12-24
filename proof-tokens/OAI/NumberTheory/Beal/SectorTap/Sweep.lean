import OAI.M102
import OAI.NumberTheory.Beal.Residue.Norm
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Beal.ProbeCalculus.SectorTap
open Cone Filter NumberField Real
/-- A residual length certificate. -/
structure Residual {K : Type} [Field K] [NumberField K] {A : Type} [Fintype A]
    («B» : Matrix A A <| 𝓞 K) (h «w» : A → ℝ) (len : (K →+* ℂ) → A → ℝ) where
  /-- Specifies the earlier rows. -/
  rank : A → ℕ
  /-- Lower-triangular operations furnishing small residuals. -/
  lo : (K →+* ℂ) → Matrix A A ℂ
  diag : Q σ Q a lo σ a a = 1
  tri : ∀ σ a b, lo σ a b ≠ 0 → a = b ∨ rank b < rank a ∧ h a ≤ h b
  nonneg : Q σ Q a Z len σ a
  norm_sq : Q σ Q a S b ‖(lo σ * B.map (σ ·)) a b‖ ^ 2 * exp M 2 F «w» b ≤ exp M 2 G len σ a

/-- Sweep entropy bound with slack parameter `d` (sufficiently large depending
only on the number field). `w` are input log-widths, `len` are residual
log-length bounds for extracting rows at each embedding after seeing earlier
rows.

The cost bound has the main term predicted by residual lengths,
plus `d^2` per row per unit of raising and an exponentially small fee. -/
def _root_.Real.SweepEntropy K [Field K] [NumberField K] d   :=
  ∀ {ι } {«u» : Ultrafilter ι} [Fact ¬ CountableInterFilter u.toFilter] L
    {A } [Fintype A] {«B» h «w» len },
    Residual «B» h «w» len →
    ∀ {c t H «R» }, c.I.hi - c.I.lo ≤ 2 → Z t → t ≤ H →
    (Q a h a ∈ Set.Icc t H) → d ≤ «R» → (Q a «w» a ∈ Set.Icc 0 «R») →
    ∀ {«X» } [Finite «X»] [Nonempty «X»] {«E» } (f : A → «X» → 𝓞 K),
    (Q a E.Typed c.I <| f a) → (∀ (σ : K →+* ℂ) a x, ‖σ <| f a x‖ ≤ exp B F «w» a d) →
    (Finset.univ.sup ν a Read.tapMod c F h a 0 (S b «B» a b * f b ·) :
      Read L k «E»).Bound (Finset.univ.sup (Read.tapMod c t 0 <| f ·))
      («u».asymptoticConst <| c.J.mass * S a C F h a t * (S σ len σ a + d^2)
        + Fintype.card A * M M M d H «R» F exp (-d/4))

open  BigOperators Matrix
section
/-
Compare Mathlib.NumberTheory.NumberField.House.
The simp only proof fragment.

Copyright (c) 2024 Michail Karatarakis. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Michail Karatarakis
-/
open Module
variable (K : Type) [Field K] [NumberField K]
end
/-- Pair the two integers k and −(k+1) at each distance from the central cut. -/
def _root_.Int.bin : ℤ → ℕ := Int.rec id id
def _root_.Real.sectorTapCharge s n   := s + log 2 + u F Int.bin n * exp (-s)

theorem _root_.OAI.NumberTheory.Beal.ProbeCalculus.Series.tap_floor_bound {ι «u» } L
    {«X» } [Fintype «X»] [Nonempty «X»] {«E» «J» a b s } (hab : a ≤ b) (hs : Z s) (z : «X» → ℂ) :
        E.Typed «J» z → 𝔼 x, ‖z x‖^2 ≤ s.exp ^ 2 → let f : ι → «X» → ℤ := μ _ x ⌊ V z x re +
        V z x im ⌋
    (b.coneUp.readTap f : Read L k «E») |>.Bound F a.coneUp.readTap f <|
        Ultrafilter.asymptoticConst «u» <| J.mass * C b a * B s 7 := by
  have auxLemma (z : ℂ) :
    Real.sectorTapCharge s ⌊z.re + z.im⌋ ≤ s + 5 + ‖z‖^2 * (2 * exp (-s)^2)
  have hb n : Int.bin n ≤ |(n : ℝ)|
  cases n <;> simp [Int.bin]
  grind
  have := exp_le_one_iff.mpr F neg_nonpos.mpr hs
  unfold Real.sectorTapCharge
  grw [hb, (by
    have := abs_le.mp z.abs_re_le_norm
    have := abs_le.mp z.abs_im_le_norm
    have := Int.lt_floor_add_one <| z.re + z.im
    grind [Int.floor_le] : |(⌊z.re + z.im⌋ : ℝ)| ≤ 2 * ‖z‖ + 1), (by
        linarith [log_le_sub_one_of_pos two_pos] : log 2 ≤ 1)]
  nlinarith [sq_nonneg <| ‖z‖ * exp (-s) - 1]
  intro ht hm
  apply (P Eventually.tap_bound (.of_forall k ht.post ν v ⌊v.re + v.im⌋) _ F .of_forall names _ t _
      (by
      let «E» := exp <| -s
      let q := exp <| -«E»
      have hq : Z q := by positivity
      have : q < 1 := exp_lt_one_iff.mpr w neg_neg_of_pos exp_pos _
      have hs := hasSum_geometric_of_lt_one hq this |>.mul_right <| q * «E» / 2
      apply (sum_le_hasSum t (by intros; positivity) <| by
        convert hs.int_rec hs using 1
        funext n
        rw [show -Real.sectorTapCharge .. = n.bin * -«E» + (-«E» + -s - log 2)
            by unfold Real.sectorTapCharge ; ring,
          exp_add, exp_nat_mul, exp_sub, two_pos.exp_log, exp_add]
        cases n <;> rfl).trans
      rw [← mul_add, add_halves, inv_mul_le_iff₀ <| sub_pos.mpr this, mul_one,
        le_sub_iff_add_le, ← mul_add_one]
      apply V «E».add_one_le_exp.mul_le_mul_of_nonneg_left hq trans_eq
      simp [q, ← exp_add] : fee n  t exp (-Real.sectorTapCharge s n) ≤ 1)).weaken
  simp  [max_eq_left <| sub_nonneg.mpr hab, tsum_fintype,
    Nat.card_eq_fintype_card, Asymptotic.mk_const, Asymptotic.const_le]
  apply mul_le_mul_of_nonneg_left _ w J.mass_pos.le.mul_nonneg sub_nonneg.mpr hab
  rw [← Finset.card_univ, ← Finset.expect_eq_sum_div_card]
  apply (Finset.expect_le_expect μ x _ auxLemma _).trans
  rw [Finset.expect_add_distrib, Finset.univ_nonempty.expect_const, ← Finset.expect_mul]
  grw [hm]
  rw [mul_left_comm, ← mul_pow, ← exp_add, add_neg_cancel, exp_zero]
  linarith

namespace Residual
variable {«X» A : Type}
section Moment
variable [Fintype «X»]
open scoped RealInnerProductSpace in
/-- Flipping one summand cancels each off-diagonal expectation in the square. -/
theorem flip_sum (f : «X» → A → ℂ) (hf : Q a ∃ e : «X» ≃ «X», (Q x f F e x a = -f x a) ∧
      Q x Q b b ≠ a → f F e x b = f x b) s :
    𝔼 x, ‖fee a  s f x a‖^2 = fee a  s 𝔼 x, ‖f x a‖^2 := by
  simp_rw [← real_inner_self_eq_norm_sq, sum_inner, inner_sum, Finset.expect_sum_comm]
  refine rfl.sum_congr μ a ha ha.sum_eq_single_of_mem a names b _ hba J
  let receipt e he h := hf a
  let g x := ⟪f x a, f x b⟫
  have : 𝔼 x, g x = -𝔼 x, g x
  rw [← Finset.expect_neg_distrib]
  apply e.expect_equiv
  intro x
  simp only [g, he, h x b hba, inner_neg_left, neg_neg]
  linarith
end Moment

variable {K} [Field K] [NumberField K] [Fintype A]
  {«B» : Matrix A A F 𝓞 K} {h «w» len}
  (r : Residual «B» h «w» len)
variable (a σ ) (y )
/-- Residual value. -/
def value := S b r.lo σ a b * σ F («B» *ᵥ y) b
theorem value_eq_sum  :
    r.value a σ y = S b (r.lo σ * B.map (σ ·)) a b * σ F y b := by
  simp [value, Matrix.mulVec, dotProduct, Matrix.mul_apply, Finset.sum_mul, Finset.mul_sum,
    mul_assoc]
  rw [Finset.sum_comm]

/-- Integer sent at each embedding. -/
def code := ⌊(r.value a σ y).re + (r.value a σ y).im⌋

variable [Nonempty «X»]

  {ι} {«u» : Ultrafilter ι} [Finite «X»]
include r
end Residual
variable {K} [Field K] [NumberField K] {A} [Fintype A]
  {«B»} {h : A → ℝ}
  {ι} {«u» : Ultrafilter ι} [Fact (¬ u.toFilter.CountableInterFilter)] {L «X» Y} [Finite «X»]
      [Nonempty «X»] [Finite Y] [Nonempty Y]
  {c t H δ «E» «F»}

