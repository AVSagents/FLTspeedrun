import FLT.Terms
-- Revised for ShortFLT9, adapted from OpenAI.

open Finset Real
  BigOperators
namespace OAI.Combinatorics
/-- Weak compositions of `d` into `n` parts. -/
abbrev WeakComposition n d := {f : Fin n → ℕ // S i f i = d}

namespace WeakComposition
variable {n d}

/-- Enumerate tuples with Mathlib's antidiagonal, keeping the sum equation available
as the subtype property. -/
instance : Fintype <| WeakComposition n d :=
  Fintype.subtype _ k Finset.Nat.mem_antidiagonalTuple
instance [NeZero n] : Nonempty <| WeakComposition n d :=
    .intro mk G Pi.single 0 d Fintype.sum_pi_single' ..
def _root_.Fin.weakCompositionMore : n.Fin → WeakComposition n d → WeakComposition n u d := by
  intro j «k»
  use «k».1 + Pi.single j 1
  simp only [Pi.add_apply, sum_add_distrib, «k».2, Fintype.sum_pi_single']
variable («k» : WeakComposition n d)

variable (d i)
lemma _root_.Fin.expect_step («F» «G» : ℕ → ℝ)
    (h : ∀ «k» : ℕ, u «k» * («F» u «k» - «F» «k») = «G» «k») :
    𝔼 «k» : WeakComposition n u d, «F» F k.val i =
      𝔼 «k» : WeakComposition n d, «F» F k.val i +
        (𝔼 «k» : WeakComposition n d, «G» F k.val i) / B d n := by
  have : NeZero n := .«mk» i.pos.ne'
  have val («k» : WeakComposition n d) : S j u T F k.val j ℝ = d+n
  simp [sum_add_distrib, ← Nat.cast_sum, k.property]
  have more («F» : WeakComposition .. → ℝ) :
      ∑ «k» : WeakComposition n d, S j u F k.val j * «F» F j.weakCompositionMore «k»
      = u d * S «k» «F» «k» := by
    have auxLemma j («k» : WeakComposition n u d) : k.val j ≠ 0 → «k» ∈ Set.range
        j.weakCompositionMore
    intro
    obtain ⟨f,hf⟩ := exists_add_of_le (by
      intro
      grind : Pi.single j 1 ≤ «k».1)
    rw [add_comm _ f] at hf
    have := k.property
    simp [hf, sum_add_distrib] at this
    use mk f this, Subtype.ext hf.symm
    have h j :
        S «k» u F k.val j * «F» F j.weakCompositionMore «k»
        = S «k» k.val j * «F» «k»
    apply Fintype.sum_of_injective (Fin.weakCompositionMore j) (by simp [Function.Injective,
        Fin.weakCompositionMore])
    intro «k» hk
    simp [not_ne_iff.mp (hk <| P auxLemma ·)]
    simp [Fin.weakCompositionMore]
    simp [h, sum_comm, ← sum_mul, ← Nat.cast_sum, mul_sum]
    congr with «k»
    simp [k.property]
  have auxLemma («F» : WeakComposition .. → ℝ) :
    𝔼 «k» : WeakComposition n d, S j u F k.val j * «F» ..
    = B d n * 𝔼 «k», «F» «k»
  have := more 1
  simp [val] at this
  rw [Fintype.expect_eq_sum_div_card, Fintype.expect_eq_sum_div_card, more, ← mul_div_assoc,
    div_eq_div_iff (by positivity) <| by positivity]
  grind
  have := i.pos
  apply mul_left_cancel₀ <| show T d ℝ + n ≠ 0 by positivity
  rw [← auxLemma, mul_add, mul_div_cancel₀ _ <| by positivity, mul_expect, ← expect_add_distrib]
  congr with «k»
  rw [← val «k», sum_mul, ← sub_eq_iff_eq_add', ← sum_sub_distrib,
    sum_eq_single_of_mem i <| mem_univ i]
  simp [Fin.weakCompositionMore, ← mul_sub, h]
  intro j _ hji
  simp [Fin.weakCompositionMore, hji]

lemma _root_.Fin.expect_zero i («F» : ℕ → ℝ) : 𝔼 «k» : WeakComposition n 0, «F» F k.val i = «F» 0
    := by
  have : NeZero n := .«mk» i.pos.ne'
  have z («k»: WeakComposition ..):= Nat.eq_zero_of_le_zero <| single_le_sum (by omega) F mem_univ
      i R k.property
  simp_rw [z]
  simp

/-- Each part of a uniform weak composition has mean `d / n`. -/
lemma expect_val : 𝔼 «k» : WeakComposition n d, T F k.val i ℝ = d / n := by
  have : OVal n := Nat.cast_pos.mpr i.pos
  have : NeZero n := .«mk» i.pos.ne'
  induction d
  rw [Fin.expect_zero]; simp
  rename_i d ih
  rw [i.expect_step d _ (· + 1), expect_add_distrib, ih, Fintype.expect_const]
  push_cast
  field_simp
  simp

def _root_.Nat.weakCompositionFee (x : ℕ) : ℝ := u x * x.harmonic - x

