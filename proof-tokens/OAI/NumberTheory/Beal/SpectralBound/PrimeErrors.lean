import OAI.M151
import OAI.NumberTheory.Beal.PrimeEstimate.ErrorTerm
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Beal
open Real MeasureTheory Profile  Filter
  Classical
theorem Angle.mem_leaf_of_double (a : Angle) {D r } : 2*r ∈ D → r ∈ a.leaf D := by
  intro h
  rw [Band.mem_iff, leaf_lo, leaf_hi]
  constructor <;> linarith [h.1, h.2, a.pos.mul_pos D.pos, a.pos.mul_pos D.hi_pos]

namespace Echo
/-- Common marker depth required for resonance. -/
def _root_.OAI.NumberTheory.Beal.Band.echoDepth (D : Band) (p : Nat.Primes)  := 2 / D.lo * cap F
    log p.val p.val

section
variable (D : Band) (κ ) («E» : Band) (p : Nat.Primes)
/-- Profile saved for a matched old marker on band E, from a
current marker on band κ D. -/
def _root_.OAI.NumberTheory.Beal.Band.echoProfile (r : ℝ)  :=
  if 2*r ∈ «E» ∧ 2*r/M κ p.val ∈ D then κ * log p.val / r else 0

/-- Amount saved. -/
def _root_.OAI.NumberTheory.Beal.Band.echoAmount := ∫ r, D.echoProfile κ «E» p r ∂logHaar
end

section
variable (D) {κ : ℝ} (hk : OVal κ) («E» p)
theorem _root_.OAI.NumberTheory.Beal.Band.echoDepth_pos : OVal Band.echoDepth D p :=
  mul_pos F zero_lt_two.div_pos D.pos G div_pos F Nat.prime_log_pos p F prime_pos p
theorem depth_le : Band.echoDepth D p ≤ 2 / D.lo :=
  mul_le_of_le_one_right F zero_lt_two.div_pos D.pos <| V div_le_one F prime_pos p mpr <| V
      log_le_sub_one_of_pos F prime_pos p trans <| by simp

include hk
theorem _root_.OAI.NumberTheory.Beal.Band.profile_nonneg r : Z Band.echoProfile D κ «E» p r := by
  unfold Band.echoProfile
  split <;> [rename_i h; exact le_rfl]
  exact X div_pos w hk.mul_pos Nat.prime_log_pos p w zero_lt_two.le.pos_of_mul_pos_right E.mem_pos
      h.1 le

theorem _root_.OAI.NumberTheory.Beal.Band.le_depth r : D.echoProfile κ «E» p r ≤ Band.echoDepth D p
    := by
  unfold Band.echoProfile
  split <;> [rename_i h; exact Band.echoDepth_pos .. |>.le]
  have := prime_pos p
  rw [Band.echoDepth, div_mul_div_comm, div_le_div_iff₀ w zero_lt_two.le.pos_of_mul_pos_right
      E.mem_pos h.1 F D.pos.mul_pos this]
  linear_combination log p.val * le_div_iff₀ (by positivity) h.2.1
variable (a : Angle)

theorem _root_.LT.lt.echoWindow : Window 0 <| Band.echoProfile D κ «E» p := by
  have : IsBand {r  | 2*r ∈ «E»} := E.isBand.dilate zero_lt_two
  apply P this.window (μ r _ D.profile_nonneg hk ..) _ μ r _ D.le_depth hk ..
  exact Measurable.ite w this.measurable.inter D.measurableSet.preimage (by fun_prop)
    F measurable_const.div measurable_id' measurable_const
  intro _ _ h
  apply ite_eq_right
  grind

end

/-- Primes in a half-open range, logarithmic units. -/
def _root_.Real.echoPrimes «u» «w»   :=
  Real.primeEstimatePrimes «w» |>.filter ν p «u» ≤ log p.val ∧ log p.val < «w»
theorem mem_primes {«u» «w» p } : p ∈ «u».echoPrimes «w» ↔ «u» ≤ log p.val ∧ log p.val < «w» := by
  rw [Real.echoPrimes, Finset.mem_filter, PrimeEstimate.mem_primes]
  grind

/-- Uniform availability of a PNT estimate above u. -/
def Clear «u» ε   :=
  Q x Q y «u» ≤ x → x ≤ y →
    |∑ p ∈ x.echoPrimes y, log p.val / p.val - C y x| ≤ ε

variable {«u» «w» ε} (D)
  (h : Clear «u» ε)
include h

theorem Clear.sum_amount {κ } (hk : OVal κ) «E» : «u» ≤ log cap E.lo κ - D.hi.log → log
    cap E.lo κ - D.lo.log + E.len ≤ «w» → C E.len ε * M 2 D.width
    ≤ ∑ p ∈ «u».echoPrimes «w», Band.echoAmount D κ «E» p :=
  by
  intro hlo hhi
  let s := «u».echoPrimes «w»
  let f p «u» := D.echoProfile κ «E» p <| κ*p.val/2*«u»
  have hc (p : Nat.Primes)  := div_pos w hk.mul_pos prime_pos p zero_lt_two
  have hi p (_ : p ∈ s)  :=
    X LT.lt.logHaar_integrable_mul F hc p _ mpr <|
        by simpa   using hk.echoWindow D «E» p |>.logIntegrable
  let := T D F Set ℝ
  calc
    _ = ∫ «u», this.indicator .. ∂logHaar := by
      rw [D.measurableSet.integral_indicator, integral_const_mul, integral_const_mul,
        D.integral_inv]
    _ ≤ ∫ «u», ∑ p ∈ s, f .. ∂logHaar := by
      apply integral_mono w D.measurableSet.integrable_indicator_iff.mpr V
          D.integrable_inv.const_mul _ const_mul _
      fun_prop
      intro t
      by_cases ht : t ∈ this
      rw [ht.indicator_of_mem]
      have ht0 := D.mem_pos ht
      have hs : E.len - ε ≤ ∑ p ∈ s.filter ν p p.val*M κ t ∈ «E», log p.val / p.val
      let localVal := κ.log + t.log
      let x := E.lo.log - localVal
      let y := E.hi.log - localVal
      have he : y-x = E.len
      rw [E.len_eq]
      grind
      rw [E.pos.ne'.log_div hk.ne'] at hlo hhi
      have : «u» ≤ x
      linarith [ht.2.le.log_le_log ht0]
      have : y ≤ «w»
      linarith [ht.1.log_le_log D.pos]
      rw [show (s).filter _ = x.echoPrimes y by
        ext p
        rw [Finset.mem_filter, (by
          let localVal' := prime_pos p
          have := localVal'.mul_pos F hk.mul_pos ht0
          rw [Band.mem_iff, ← log_le_log_iff E.pos this, ← log_lt_log_iff this E.hi_pos,
            localVal'.ne'.log_mul <| by positivity, hk.ne'.log_mul ht0.ne',
            sub_le_iff_le_add, lt_sub_iff_add_lt] : p.val * M κ t ∈ «E» ↔
            log E.lo - localVal ≤ log p.val ∧ log p.val < log E.hi - _), mem_primes, mem_primes]
        grind, ← he]
      have  := sub_nonneg.mp <| he.ge.trans' E.len_pos.le
      exact sub_le_comm.mp <| le_of_abs_le <| by rw [abs_sub_comm]; tauto
      apply (mul_le_mul_of_nonneg_right hs <| by positivity).trans_eq
      simp only [Finset.sum_mul, Finset.sum_filter, ite_mul, zero_mul, f]
      congr with p
      rw [Band.echoProfile]
      have : t ∈ D := ht
      have := prime_pos p
      grind
      grind [Set.indicator_of_notMem, Finset.sum_nonneg, Band.profile_nonneg]
    _ = _ := integral_finsetSum s hi ▸ rfl.sum_congr μ p _ LT.lt.logHaar_integral_mul F hc p _
end Echo

namespace Calibration.State
open Spectral
  BigOperators
variable {K} [Field K] [NumberField K] {s : Input K}
  {q A} [Fintype A] («S» : State s q A)

/-- Echo savings target at a prime, system normalization.
Each old slot saves its resonance amount on exactly one chosen packet
letter, on each of its two leaves. -/
def rebate p   := 2 * 𝔼 x , ∑ z : S.old x, s.band.echoAmount S.κ z.1.band p
