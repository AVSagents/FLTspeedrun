import OAI.NumberTheory.Beal.Degree.ExposedDeterminant
-- Revised for ShortFLT9, adapted from OpenAI.
-- Variant/extension of the split calculation in Beal/Packet/API `expect_pi_eval`.
noncomputable section
namespace OAI.NumberTheory.Beal.Degree.Segre
open OAI.Combinatorics
  Finset Real
  BigOperators
variable {I : Type} [Fintype I] [DecidableEq I]
  {«X» : I → Type} [Fintype.Each «X»] [Nonempty.Each «X»]
variable (i) (f : «X» i → ℝ)
def split (g : (∀ j : {j // j ≠ i}, «X» j) → ℝ) :
    𝔼 x : Q j «X» j, f F x i * g (x ·) =
      (𝔼 y, f y) * 𝔼 z, g z := by
  apply (Fintype.expect_equiv Res Equiv.piSplitAt _ (ν p f p.1 * g p.2)
    k rfl).trans
  rw [← univ_product_univ, expect_product]
  simp only [← mul_expect,  expect_mul]

theorem marginal : 𝔼 x : Q j «X» j, f F x i = 𝔼 y, f y := by
  simpa using split i f 1

variable {K}
abbrev _root_.Nat.segreInputs K := Bool × Fin K
def _root_.Nat.segreInputs.segreSign (i : Nat.segreInputs K) : ℝ := if i.1 then -1 else 1

def _root_.Real.segreBound e  (x : ℝ × (Nat.segreInputs K → ℝ))  :=
  e/2 * (S i x.2 i -
    √((S i i.segreSign * x.2 i)^2 + S i x.2 i * B F x.2 i x.1) - 2*K.segreLoss*x.1)

variable {e b}

end OAI.NumberTheory.Beal.Degree.Segre

namespace OAI.NumberTheory.Beal.Degree
open Segre Cone Filter
theorem segreTheory [Costs] : SegreTheory where
  bound {«B»} _ _ {p Ω} «u» L b rate {«J»} _ _ {K} «S» d h s a e «M» hs hes he ha ex bonus := by
    let «T» : Trial .. := .«mk» «u» L b rate «S» d h _ hs _ ex
    rw [Finset.mul_sum]
    apply le_trans _ <| T.gain «M» _ (Real.segreBound ∘ e)
      (k (by
        unfold Real.segreBound
        fun_prop : Continuous <| Real.segreBound  _).continuousAt) bonus J
    apply Asymptotic.const_le.mpr
    apply Finset.sum_le_sum
    intro j _
    simp [«T»,Real.segreBound,Fintype.sum_prod_type,Nat.segreInputs.segreSign]
    rw [Real.sqrt_mul_self F ha j]
    apply le_of_eq
    ring
    filter_upwards [rate.1.eventually <| eventually_gt_atTop 0] with ω hb
    intro j
    have := he j
    constructor
    intro «k» l hkl
    simp only [Function.degreeNet,  Trial.scores, «T», ← Finset.sum_mul]
    open Finset in
    have hl : l.segreCount - «k».segreCount ≤ S i T F l i ℝ - S i T F «k» i ℝ := by
      rw [sub_le_sub_iff]
      suffices l.segreCount + S i «k» i ≤ S i l i + «k».segreCount by exact_mod_cast this
      have b x : S i «k» _ ≤ S i l (x,i) := sum_le_sum k k hkl _
      simp only [Function.segreCount, Fintype.sum_prod_type, Fintype.sum_bool]
      have := b true
      have := b false
      omega
    linear_combination e j / b ω * hl +
      mul_le_mul_of_nonneg_left G div_le_div_of_nonneg_right F hes j hb.le (sub_nonneg.mpr <|
        Finset.sum_le_sum k k Nat.cast_le.mpr F hkl _)
    intro d n _
    let b := b ω
    have hb : OVal b := hb
    open OAI.Combinatorics Finset Real BigOperators in
    exact by
      let «μ» i := d i/n/b
      let y i («w» : WeakComposition n <| d i) := w.val 0/b
      have hy i : 𝔼 «w», y i «w» = «μ» i
      simp [y, «μ», ← expect_div, WeakComposition.expect_val]
      calc
        _ ≤ 𝔼 m : Nat.degreeKeys ..,
          e j/2 * (S i y i F m i - |S i Nat.segreInputs.segreSign i * y i F m i| - 2*K.segreLoss*cap
              1 b) := by
          rw [← mul_expect, expect_sub_distrib, Fintype.expect_const, expect_sub_distrib,
            expect_sum_comm]
          apply mul_le_mul_of_nonneg_left _ (by positivity)
          gcongr
          rename_i i _
          exact (marginal («X» := ν i WeakComposition ..) .. R hy i).ge
          let f i «w» := Nat.segreInputs.segreSign i * y i «w»
          have h i : 𝔼 «w», f i «w» = Nat.segreInputs.segreSign i * «μ» i
          unfold f
          rw [← mul_expect, hy]
          apply le_sqrt_of_sq_le
          have := univ.expect_mul_sq_le_sq_mul_sq (fun x : Nat.degreeKeys n d => |S i f i F x i|) 1
          simp at this
          apply this.trans
          rw [← sub_le_iff_le_add']
          simp  [sq, sum_mul_sum, expect_sum_comm, ← sum_sub_distrib]
          apply sum_le_sum
          intro i _
          rw [sum_eq_single_of_mem i <| mem_univ i]
          rw [marginal («X» := ν i WeakComposition n (d i)) i ν x f i x * f i x]
          simp [← sq,mul_pow, Nat.segreInputs.segreSign, f,y, div_pow, «T», b]
          rw [← expect_div]
          have := NeZero.pos n
          have auxLemma (d : ℕ) (i : Fin n) :
            𝔼 «k» : WeakComposition n d, T F k.val i ℝ ^2 = d / n + 2*d*C d 1/M n u n
          induction d
          simp [i.expect_zero (·^2)]
          rename_i d ih
          rw [i.expect_step d (·^2) ν x 2*x^2 + 3*x + 1, expect_add_distrib,
            expect_add_distrib, ← mul_expect, ← mul_expect,
            WeakComposition.expect_val, Fintype.expect_const, ih]
          push_cast
          field_simp
          ring
          intro
          push_cast
          ring
          rw [auxLemma]
          field_simp
          nlinarith
          intro j _ hj
          apply sub_eq_zero.mpr
          apply split («X» := ν i WeakComposition n (d i)) i (f i) (f j <| · <| mk j hj) |>.trans
          rw [h, marginal .., h]
        _ ≤ _ := by
          apply expect_le_expect
          intro m _
          simp only [y, ← mul_div_assoc, ← sum_div, abs_div, hb.abs_of_pos, mul_one, ←
              mul_div_assoc, ← sub_div]
          rw [mul_div_assoc]
          let «k» := m.degreeParts 0
          apply le_trans (b := e j/2 * (2*«k».segreCount/b))
          gcongr
          have := Nat.cast_le (α := ℝ).mpr (le_tsub_add : _ ≤ «k».segreCount + K.segreLoss)
          simp [Function.segreCount, «k», Nat.degreeKeys.degreeParts, Fintype.sum_prod_type,
              Nat.segreInputs.segreSign] at this ⊢
          grind
          unfold «k»
          apply le_of_eq
          ring
