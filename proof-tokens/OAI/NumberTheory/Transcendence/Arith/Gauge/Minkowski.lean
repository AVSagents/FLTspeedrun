import OAI.NumberTheory.Transcendence.Arith.Place.Approx
import OAI.NumberTheory.Transcendence.Arith.Place.Product
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
/-!
# Weighted means over the places of a number field

Only finitely supported real functions enter the height and counting arguments.
We use the normalization in which every rational place has total weight one.
-/

namespace OAI.NumberTheory.Transcendence.Arith.Gauge
section
open Real Filter
  Classical
variable {K} [Field K] [NumberField K]
/-- A cost paid at infinity only. -/
def _root_.OAI.NumberTheory.Transcendence.Arith.Place.gaugeArch (v : Place K) (c : ℝ)  := if
    v.IsInf then c else 0
variable {v : Place K}
lemma _root_.Real.arch_eq_zero (h : ¬v.IsInf) c : v.gaugeArch c = 0 := h.ite_eq_right
variable (f : Place K → ℝ)
def _root_.Function.gaugeMean := ∑ᶠ v, v.weight * f v
def Light := f.HasFiniteSupport
structure HasMean (f : Place K → ℝ) m  where
  light : Light f
  eq : f.gaugeMean = m

variable {f g : Place K → ℝ} {a b}
section
variable (hf : Light f)
include hf
def Light.hasFiniteSupport : f.HasFiniteSupport := hf

theorem Light.hasMean : HasMean f f.gaugeMean := by tauto
end
variable (hf : HasMean f a) (hg : HasMean g b)
def HasMean.le (h : Q v f v ≤ g v) : a ≤ b := by
  rw [← hf.eq, ← hg.eq]
  exact finsum_le_finsum F hf.light.hasFiniteSupport.mul_right Place.weight
    F hg.light.hasFiniteSupport.mul_right Place.weight
    ν v mul_le_mul_of_nonneg_left F h v v.weight_pos.le

theorem _root_.Real.hasMean_arch c : HasMean (fun v : Place K => v.gaugeArch c) c := by
  use Place.finite_isInf.subset μ v hv of_not_not (hv <| Real.arch_eq_zero · c)
  apply Eq.trans _ <| congrArg (· * c) F none.sum_weight_base K R one_mul _
  rw [finsum_mul]
  apply finsum_congr
  intro v
  by_cases h : v.base = none <;> simp [Place.gaugeArch, Place.IsInf, h]

def HasMean.add :
    HasMean (ν v f v + g v) <| a + b := by
  use hf.light.hasFiniteSupport.add hg.light.hasFiniteSupport
  simp  [← hf.eq, ← hg.eq, Function.gaugeMean, mul_add]
  exact finsum_add_distrib F hf.light.hasFiniteSupport.mul_right _
    <| hg.light.hasFiniteSupport.mul_right _

theorem HasMean.const_mul c (hf : HasMean f a) : HasMean (c * f ·) <| c * a := by
  use hf.light.hasFiniteSupport.mul_right _
  rw [← hf.eq, Function.gaugeMean, Function.gaugeMean, mul_finsum]
  grind
end

/-!
# Minkowski bounds over a number field

We work directly over the field (the target centers in the field itself).
A log-radius will be assumed exact at finite places, not falling strictly
between two values. The homogeneous problem is Minkowski's theorem on a
convex body in a fractional ideal. We use one scalar in each coordinate and a
simultaneous approximation in the integral basis.

-/

open Real
open Module (Basis finrank)
open  Classical
open Filter NumberField
variable {K} [Field K] [NumberField K]
theorem finrank_pos : T 0 ℝ < finrank ℚ K := Nat.cast_pos.mpr Module.finrank_pos

open mixedEmbedding MeasureTheory

section
variable (K)
/-- The prescribed integral basis gives an explicit error term for counting. -/
def spanLoss :=
  log <| ⨆ «w» : InfinitePlace K, S i «w» G integralBasis K i
def fieldLoss :=
  2 + |log <| discr K| / finrank ℚ K + spanLoss K
end

/-- Extend a finite-place budget by zero at infinity. -/
def _root_.Function.away (f : FinPlace K → ℝ) : Place K → ℝ
  | .inf _ => 0
  | .fin «w» => f «w»

lemma _root_.Filter.Eventually.light_away {l : FinPlace K → ℝ} (hl : tail v cofinite l v = 0) :
    Light l.away := Place.eventually_iff_fin.mpr hl
theorem _root_.Filter.Eventually.gaugeScaled {l } (hl : tail v cofinite l v = 0)
    (he : Q v E a v.abv a = exp F l v) :
    E a a ≠ 0 ∧ (Q v v.abv a ≤ exp F l v) ∧
      ∀ «w» : InfinitePlace K, «w» a ≤ exp (fieldLoss K - spanLoss K - Function.gaugeMean F
          Function.away l) := by
  let c := fieldLoss K - spanLoss K - l.away.gaugeMean
  have hr := hl.light_away.hasMean.add F Real.hasMean_arch c
  let «R» v := l.away v + Place.gaugeArch v c

  have hm : |log <| discr K| / finrank ℚ K + 1 < «R».gaugeMean
  rw [hr.eq]
  unfold c fieldLoss
  linarith
  open Function FractionalIdeal FinPlace IsDedekindDomain in
  exact by
    have choose_power v : ∃ n : ℤ, v.step ^ (-n) = exp F l v
    let mk x hx := he v
    have := v.abv.pos_iff.mp <| exp_pos _ |>.trans_eq hx.symm
    use -WithZero.log G v.valuation K x
    rw [neg_neg, ← hx, abv_eq_val, ← valToReal_exp, WithZero.exp_log <| by simpa]
    choose n hn using choose_power
    have hf : tail v cofinite n v = 0
    filter_upwards [hl] with v hv
    apply (zpow_right_strictMono₀ v.one_lt_step).injective
    simpa [hv] using congrArg Inv.inv F hn v
    let f v := T v.asIdeal F FracIdeal K ^ n v
    let := ∏ᶠ v, f v
    let I := Units.mk0 this <| finprod_ne_zero ν «w» zpow_ne_zero _ <| coeIdeal_ne_zero.mpr w.ne_bot
    have hlog : log F absNorm I.val = ∑ᶠ «w» : FinPlace K, -M w.deg F l «w»
    let : FracIdeal K →*₀ ℝ := Rat.castHom ℝ |>.toMonoidWithZeroHom.comp absNorm
    have hg v : this F f v = (exp <| l v)⁻¹ ^ v.deg
    change T F absNorm _ ℝ = _
    rw [map_zpow₀, coeIdeal_absNorm, Rat.cast_zpow, Rat.cast_natCast, ← v.step_pow_deg,
      ← hn, zpow_neg, inv_inv, ← zpow_natCast, ← zpow_mul, mul_comm ..,
      zpow_mul, zpow_natCast]
    change log (this <| ∏ᶠ v, f v) = _
    rw [map_finprod this <| hf.mono μ v hv by simp [f,hv], finprod_congr hg, log_finprod ν v by
      positivity]
    simp
    let mk x receipt hx hx0 hx' := exists_ne_zero_mem_ideal_lt K I F lt_of_not_ge ν he (by
      refine lt_of_lt_of_le J (b := exp S «w» w.mult * «R» F .inf «w») J
      let localVal := finrank ℚ K
      let := log <| discr K
      have : X minkowskiBound K I toReal ≤
        exp (log .. +
          |this| + localVal)
      rw [minkowskiBound, volume_fundamentalDomain_fractionalIdealLatticeBasis,
        volume_fundamentalDomain_latticeBasis, mixedEmbedding.finrank]
      simp [ENNReal.toReal_mul, Real.coe_sqrt, Int.norm_eq_abs]
      rw [ENNReal.toReal_ofReal w Rat.cast_nonneg.mpr FractionalIdeal.absNorm_nonneg _,
        exp_add, exp_add]
      gcongr
      exact le_exp_log _
      apply (mul_le_of_le_one_left F sqrt_nonneg _
        <| inv_le_one_of_one_le₀ <| one_le_pow₀ <| by norm_num).trans
      refine le_exp_log _ R exp_le_exp.mpr J
      rw [log_sqrt <| abs_nonneg _, log_abs]
      grind
      rw [← mul_one T Res finrank ℝ, exp_nat_mul]
      gcongr
      linarith [add_one_le_exp 1]
      refine this.trans_lt <| exp_lt_exp.mpr J
      rw [hlog, finsum_neg_distrib]
      have he v : «R» (.fin v) = l v
      simp [«R», Function.away,Place.gaugeArch]
      simp_rw [← he]
      have : localVal * «R».gaugeMean = ∑ᶠ v , v.deg * «R» v
      rw [Function.gaugeMean, mul_finsum]
      apply finsum_congr
      intro
      rw [Place.weight, ← mul_assoc, finrank_pos.ne'.mul_div_cancel₀ _]
      have h := this.trans w Place.finsum_split hr.light.hasFiniteSupport.mul_right _
      simp only [Place.deg] at h
      have := finrank_pos (K := K)
      linear_combination ↑localVal * hm + h - this.ne'.mul_div_cancel₀ |log _|
      simp [convexBodyLT_volume, NNReal.coe_prod, Real.coe_toNNReal _ V exp_pos _ le, exp_sum,
          exp_nat_mul]
      exact le_mul_of_one_le_left (by positivity) <| one_le_convexBodyLTFactor _ : (minkowskiBound
          ..).toReal <
        (volume <| convexBodyLT K ν «w» V exp w «R» .inf «w»
            toNNReal).toReal) |>.not_ge G ENNReal.toReal_mono (minkowskiBound_lt_top ..).ne he
    refine receipt x hx0 mk J J
    intro v
    have := count_mono K v («J» := this) F spanSingleton_ne_zero_iff.mpr hx0
      <| spanSingleton_le_iff_mem.mpr hx
    rw [count_finprod K v n hf] at this
    simpa  [(by
      have aux a ha  :
          v.abv _ =
            v.step ^ (-count K v G spanSingleton _ W algebraMap F 𝓞 K K a)
      rw [← coeIdeal_span_singleton, count_coe K v <| by simpa, abv_eq_val,
        HeightOneSpectrum.valuation_of_algebraMap, v.intValuation_if_neg ha, valToReal_exp]
      let receipt a b mk hb e := IsFractionRing.div_surjective F 𝓞 K x
      have : algebraMap _ K b ≠ 0
      grind
      rw [div_eq_iff this] at e
      apply mul_right_cancel₀ V v.abv.pos this ne'
      rw [← map_mul, ← e, aux a <|
          by grind, aux b <| by grind, e, ← spanSingleton_mul_spanSingleton,
        count_mul K v F spanSingleton_ne_zero_iff.mpr hx0 <| spanSingleton_ne_zero_iff.mpr this,
        neg_add, zpow_add₀ v.step_pos.ne'] : v.abv x = v.step ^ (-count K v
   ..)),  hn] using zpow_right_mono₀ v.one_lt_step.le <| neg_le_neg this
    intro «w»
    simpa [Real.coe_toNNReal _ V exp_pos _ le,«R», Function.away,Place.gaugeArch] using! (hx'
        «w»).le

