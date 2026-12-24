import OAI.Combinatorics.WeakComposition
import OAI.NumberTheory.Beal.Gauss.Trial
import OAI.NumberTheory.Beal.PowerPrice.PowerSensors
-- From OAI/NumberTheory/Beal/PowerPrice/Trial.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
-- From OAI/NumberTheory/Beal/PowerPrice/Penalty.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
-- From OAI/NumberTheory/Beal/PowerPrice/Torus.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Beal.PowerPrice
open Cone Gauss
section

variable {«S» : Type} {ι : «S» → Type} {A «X» «B»} [Field A] [Field «B»]
abbrev _root_.Function.Var («X» : Type) (ι : «S» → Type) := Sigma ι ⊕ «S» × Fin F Nat.card «X»
variable {«C» : Type}

/-- Extract signal variables. -/
def sig (z : ι.Var «X» → «C») s i := z <| .inl mk s i

/-- Marker variable, replaced by 1 at index zero. -/
def _root_.Fin.powerPriceMark [One «C»] (z : ι.Var «X» → «C») s  «k»  :=
  if k.val = 0 then 1 else z <| .inr mk s «k»

/-- Combine the two sets of weights. -/
def _root_.Function.Var.powerPriceExtend «X» («w» : Q s ι s → ℝ) (f : «S» → ℕ → ℝ) : ι.Var «X» → ℝ
    :=
  Sum.elim (ν p «w» p.1 p.2) ν p f p.1 p.2.val

variable [Fintype «S»] [Fintype.Each ι]
def _root_.OAI.NumberTheory.Beal.Gauss.Arena.vars «X» (a : Arena A «B») («w» : Q s ι s → ℝ) := sig
    <| a.x <| Function.Var.powerPriceExtend «X» «w» 0

namespace Rig
variable («R» : Rig A «X» ι) [Finite «X»] [Nonempty «X»]

def trial : Trial A F ι.Var «X» «X» where
  env := R.env
  tap := R.tap
  «S»
  idx _ := Fin _
  site s := Real.coneUp <| R.top s
  coeff s «k» x := «k».powerPriceMark MvPolynomial.X s *
    R.signal MvPolynomial.C F sig MvPolynomial.X .. ^ k.val
  sep := R.separates
  unit _ := mk G .«mk» 0 Nat.card_pos by
    simp [Fin.powerPriceMark]
  integral s «k» x := by
    apply mul_mem
    unfold Fin.powerPriceMark
    split
    simp
    exact intPoly_X _
    apply pow_mem
    exact sum_mem μ i _ mul_mem F intPoly_X _ <| intPoly_C <| R.integral s i x

lemma trial_scale g : V R.scale g trial = R.trial.scale g := by
  simp  [ trial, scale, up_mul]
  rfl

end Rig
end
open Real Finset BigOperators OAI.Combinatorics
section
def _root_.Real.pen r b  («k» : ℕ)  := «k» * max 0 (log «k» - log M b r - 1) / M 2 b
@[simp] lemma pen_zero r b : Real.pen r b 0 = 0 := by simp [Real.pen]

lemma tangent {x y } : Z x → OVal y → x * u (y.log - log x) ≤ y := by
  intro hx hy
  rcases hx.eq_or_lt with h | h
  simpa [← h] using hy.le
  rw [← hy.ne'.log_div h.ne', mul_comm, ← h.le_div_iff₀, ← le_sub_iff_add_le]
  apply log_le_sub_one_of_pos
  positivity
variable {r b }

/-- Expectation envelope. -/
def _root_.Real.powerPriceG r  (p : ℝ × ℝ)  :=
  p.2 / 2 * (log B p.2 p.1 - r.log - eulerMascheroniConstant) + r / 2

lemma expect_pen_le (hr : OVal r) (hb : OVal b) {n } d i :
    𝔼 «k» : WeakComposition n d, r.pen b F k.val i ≤ Real.powerPriceG r (1/b, d/n/b) := by
  have auxLemma «k» :
    r.pen b «k» ≤ B C M «k» F log «k» M «k» u F log M b r M b r / M 2 b
  unfold Real.pen
  gcongr
  rw [P mul_max_of_nonneg <| by positivity]
  apply max_le
  linear_combination tangent «k».cast_nonneg <| show OVal b*r by positivity
  nlinarith
  have : NeZero n := .«mk» i.pos.ne'
  have hh :
      𝔼 «k» : WeakComposition n d, k.val i * log F k.val i ≤
        d / n * C u F log u cap d n eulerMascheroniConstant := by
    calc
      _ ≤ 𝔼 «k» : WeakComposition .., (k.val i * harmonic F k.val i -
          k.val i * eulerMascheroniConstant) := by
        apply expect_le_expect
        intro «k» _
        by_cases h : k.val i = 0
        simp_all
        rw [← mul_sub]
        apply mul_le_mul_of_nonneg_left _ <| by positivity
        have := eulerMascheroniConstant_lt_eulerMascheroniSeq' <| k.val i
        grind [eulerMascheroniSeq']
      _ ≤ _ := by
        rw [expect_sub_distrib, ← expect_mul .., WeakComposition.expect_val, mul_sub]
        exact sub_le_sub_right (by
          have hn : T 0 ℝ < n := Nat.cast_pos.mpr i.pos
          have auxLemma d :
            𝔼 «k» : WeakComposition n d, Nat.weakCompositionFee F k.val i =
              u cap d n * (harmonic B d n - n.harmonic)
          induction d
          rw [Fin.expect_zero]
          simp [Nat.weakCompositionFee]
          rename_i d ih
          rw [i.expect_step d Nat.weakCompositionFee ν x x.weakCompositionFee + x+1]
          rw [expect_add_distrib, expect_add_distrib, WeakComposition.expect_val,
              Fintype.expect_const,
            ih, Nat.succ_add, harmonic_succ]
          push_cast
          field_simp
          ring
          intro
          unfold Nat.weakCompositionFee
          simp
          field_simp
          ring
          have h x  : x * x.harmonic = x.weakCompositionFee - harmonic x + x
          unfold Nat.weakCompositionFee
          ring
          simp_rw [h]
          rw [expect_add_distrib, expect_sub_distrib, auxLemma, WeakComposition.expect_val]
          linear_combination (by
            induction d with
            | zero => simp [i.expect_zero (harmonic ·)]
            | succ d ih =>
              rw [i.expect_step d (harmonic ·) k 1, Fintype.expect_const,
                  Nat.succ_add,
                harmonic_succ]
              push_cast
              rw [add_sub_right_comm, ← one_div]
              exact ih.add_le_add <| one_div_le_one_div_of_le (by positivity) <| by linarith
              intro
              rw [harmonic_succ]
              push_cast
              grind : harmonic B d n - harmonic n
                  ≤ 𝔼 «k» : WeakComposition n d, T w harmonic k.val i ℝ) + d / n * (by
            have := strictAnti_eulerMascheroniSeq'.antitone <| show n ≤ d+n by omega
            simp [eulerMascheroniSeq', i.pos.ne'] at this
            rw [div_add_one hn.ne', log_div (by positivity) hn.ne']
            linarith : harmonic B d n - harmonic n ≤ log u cap d n)) _
  apply (expect_le_expect μ «k» _ auxLemma _).trans
  rw [← expect_div, expect_add_distrib, expect_sub_distrib, Fintype.expect_const,
    ← expect_mul .., WeakComposition.expect_val,
    Real.powerPriceG, ← add_div, log_div (by positivity) hb.ne', hb.ne'.log_mul hr.ne']
  linear_combination hh / M 2 b + r/2 * hb.ne'.mul_inv_cancel₀
end
open RealInnerProductSpace
variable {K A «X» «S» : Type} {ι : «S» → Type} [Field K] [Field A]

def Rig.RMS [Fintype.Each ι] [NumberField K] [Fintype «X»]
    («R» : Rig A «X» ι) e  (ρ : (K →+* ℂ) → Q s ι s → ℝ)  :=
  ∃ «B» : _ → «S» → ℝ,
    (∀ (σ : A →+* ℂ) s, S i exp M 2 W ρ F σ.comp e s i *
      𝔼 x, ‖σ <| R.coeff s i x‖ ^ 2 ≤ «B» F σ.comp e s) ∧
    Q s 𝔼 σ, «B» σ s ≤ 1

/-- Weights of the marker variables in the initial trial. -/
def _root_.Function.powerPriceCharges (m : «S» → ℝ) α b ε s «k» :=
  ε * Real.pen (m s * exp (-2*α)) b «k»

@[simp] lemma _root_.Function.charges_zero m α b ε (s : «S») :
    Function.powerPriceCharges m α b ε s 0 = 0 := by simp [Function.powerPriceCharges]

def signed (z : Function.Var .. → ℂ) (d : Function.Var .. → Bool) (j : ι.Var «X») :=
  if d j then -z j else z j

def _root_.Real.powerPriceRadius (ρ : Q s ι s → ℝ) m α b   :=
  Function.Var.powerPriceExtend «X» (μ s i α + ρ s i) <| Function.powerPriceCharges m α b <| -b
variable [Fintype.Each ι] («R» : Rig A «X» ι)
section
variable (σ) {ρ m α b}
  {z : ι.Var «X» → ℂ} (hz : Q j ‖z j‖ = exp (Real.powerPriceRadius ρ m α b j))
include hz

variable [Fintype (ι.Var «X» → Bool)]

end
variable («Q» : Q s ι s → ℝ)

/-- Weights in the initial rig. -/
def _root_.Real.powerPriceWt b s i := «Q» s i / b

/-- How the weight numerators shift with the torus radii. -/
def _root_.Real.powerPriceShift κ α (ρ : Q s ι s → ℝ) s i :=
  «Q» s i + κ * B α G ρ s i

