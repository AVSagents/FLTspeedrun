module -- Revised for ShortFLT6, adapted from OpenAI.

public import OAI.NumberTheory.Transcendence.Arith.Gauge.NFLaws
import OAI.NumberTheory.Transcendence.Arith.Place.Product
import OAI.NumberTheory.Transcendence.Arith.Place.Approx
import Mathlib.NumberTheory.NumberField.Discriminant.Basic

/-!
# Minkowski bounds over a number field

We work directly over the field (the target centers in the field itself).
A log-radius will be assumed exact at finite places, not falling strictly
between two values. The homogeneous problem is Minkowski's theorem on a
convex body in a fractional ideal. Multiplying one such small element by
a bounded basis gives the inhomogeneous and counting versions.

-/

@[expose] public section
noncomputable section

namespace OAI.NumberTheory.Transcendence.Arith.Gauge

open Real
open Module (Basis finrank)
open scoped Classical

open Filter NumberField

variable {K : Type*} [Field K] [NumberField K]

theorem finrank_pos : (0 : ℝ) < finrank ℚ K :=
  Nat.cast_pos.mpr Module.finrank_pos

theorem finrank_mul_mean {R : Place K → ℝ} (hR : Light R) :
    finrank ℚ K * mean R = (∑ w : InfinitePlace K, w.mult * R (.inf w)) +
      ∑ᶠ w : FinPlace K, w.deg * R (.fin w) := by
  have : finrank ℚ K * mean R = ∑ᶠ v : Place K, v.deg * R v := by
    rw [mean_place, mul_finsum]
    refine finsum_congr fun v => ?_
    rw [Place.weight, ← mul_assoc, mul_div_cancel₀ _ finrank_pos.ne']
  exact this.trans (Place.finsum_split (hR.hasFiniteSupport.mul_right _))

open mixedEmbedding MeasureTheory
open scoped NNReal ENNReal

private theorem minkowskiBound_le (I : (FracIdeal K)ˣ) :
    (minkowskiBound K I).toReal ≤
      exp (log (FractionalIdeal.absNorm I.val) +
        |log (discr K)| + finrank ℚ K) := by
  rw [minkowskiBound, volume_fundamentalDomain_fractionalIdealLatticeBasis,
    volume_fundamentalDomain_latticeBasis]
  simp only [ENNReal.toReal_mul, ENNReal.toReal_pow, ENNReal.toReal_inv,
    ENNReal.toReal_ofNat, ENNReal.coe_toReal, Real.coe_sqrt, coe_nnnorm, Int.norm_eq_abs]
  rw [ENNReal.toReal_ofReal (Rat.cast_nonneg.mpr (FractionalIdeal.absNorm_nonneg _)),
    exp_add, exp_add, mixedEmbedding.finrank]
  refine mul_le_mul (mul_le_mul (le_exp_log _) ?_ (by positivity) (by positivity))
    ?_ (by positivity) (by positivity)
  · refine (mul_le_of_le_one_left (sqrt_nonneg _)
      (pow_le_one₀ (by norm_num) (by norm_num))).trans ?_
    refine (le_exp_log _).trans (exp_le_exp.mpr ?_)
    rw [log_sqrt (abs_nonneg _), log_abs]
    linarith [le_abs_self (log (discr K)), abs_nonneg (log (discr K))]
  · rw [← mul_one (finrank ℚ K : ℝ), exp_nat_mul]
    exact pow_le_pow_left₀ zero_le_two (by linarith [add_one_le_exp (1:ℝ)]) _

private theorem exp_le_volume (f : InfinitePlace K → ℝ) :
    exp (∑ w, w.mult * f w) ≤
      (volume (convexBodyLT K fun w => (exp (f w)).toNNReal)).toReal := by
  rw [convexBodyLT_volume, ENNReal.toReal_mul, ENNReal.coe_toReal, ENNReal.coe_toReal,
    NNReal.coe_prod]
  simp_rw [NNReal.coe_pow, Real.coe_toNNReal _ (exp_pos _).le, exp_sum, exp_nat_mul]
  exact le_mul_of_one_le_left (by positivity) (one_le_convexBodyLTFactor _)

theorem exists_small_scalar {R : Place K → ℝ} (hR : Light R)
    (hf : ∀ v : Place K, ¬ v.IsInf → ∃ a : K, v.abv a = exp (R v))
    (hm : |log (discr K)| / finrank ℚ K + 1 < mean R) :
    ∃ a : K, a ≠ 0 ∧ ∀ v, v.abv a ≤ exp (R v) := by
  obtain ⟨I, hI, hlog⟩ := FinPlace.exists_fracIdeal (R := fun v => R (.fin v))
    (Place.eventually_iff_fin.mp hR.eventually)
    (fun v => hf (.fin v) (by simp))
  have h : (minkowskiBound K I).toReal <
      (volume (convexBodyLT K fun w => (exp (R (.inf w))).toNNReal)).toReal := by
    refine lt_of_lt_of_le ?_ (exp_le_volume (fun w => R (.inf w)))
    refine (minkowskiBound_le I).trans_lt (exp_lt_exp.mpr ?_)
    rw [hlog, finsum_neg_distrib]
    have hpos := finrank_pos (K := K)
    linear_combination ↑(finrank ℚ K) * hm + finrank_mul_mean hR -
      mul_div_cancel₀ |log (discr K)| hpos.ne'
  obtain ⟨x, hx, hx0, hx'⟩ := exists_ne_zero_mem_ideal_lt K I
    (lt_of_not_ge (fun he => h.not_ge (ENNReal.toReal_mono (minkowskiBound_lt_top K I).ne he)))
  refine ⟨x, hx0, ?_⟩
  rintro (w | w)
  · exact le_trans (hx' w).le (Real.coe_toNNReal _ (exp_pos _).le).le
  · exact hI x hx w

/-- The prescribed integral basis gives an explicit error term for counting. -/
def spanLoss (K : Type*) [Field K] [NumberField K] : ℝ :=
  log (⨆ w : InfinitePlace K, ∑ i, w (integralBasis K i))

def fieldLoss (K : Type*) [Field K] [NumberField K] : ℝ :=
  2 + |log (discr K)| / finrank ℚ K + spanLoss K

private theorem floor_shift (q : ℚ) {t : ℝ} (ht : 1 ≤ t) (n : Fin (⌊t⌋₊+1)) :
    ‖((⌊q⌋+n : ℤ) : ℚ) - q‖ ≤ t := by
  change |((_ : ℚ) : ℝ)| ≤ _
  push_cast
  have hl : (⌊q⌋ : ℝ) ≤ q := by exact_mod_cast Int.floor_le q
  have hu : (q : ℝ) < ⌊q⌋ + 1 := by exact_mod_cast Int.lt_floor_add_one q
  have hn : (n : ℝ) ≤ t :=
    (Nat.cast_le.mpr (Nat.le_of_lt_succ n.isLt)).trans (Nat.floor_le (by linarith))
  exact abs_le.mpr ⟨by linarith, by linarith⟩

private theorem many_integral_near_inf (y : K) {t : ℝ} (ht : 0 ≤ t) :
    ∃ s : Finset K, exp (finrank ℚ K * t) < s.card ∧
      ∀ x ∈ s, IsIntegral ℤ x ∧ ∀ w : InfinitePlace K, w (x - y) ≤ exp (t + spanLoss K) := by
  let b := integralBasis K
  have hw (w : InfinitePlace K) : (∑ i, w (b i)) ≤ exp (spanLoss K) :=
    (le_ciSup (f := fun v : InfinitePlace K => ∑ i, v (b i)) (Set.finite_range _).bddAbove w).trans
      (le_exp_log _)
  let Grid := Module.Free.ChooseBasisIndex ℤ (𝓞 K) → Fin (⌊exp t⌋₊+1)
  let z (n : Grid) (i) : ℤ := ⌊b.repr y i⌋ + (n i)
  let x (n : Grid) := ∑ i, (z n i : ℚ) • b i
  have repr (n : Grid) (i) : b.repr (x n) i = z n i :=
    congrFun (b.repr_sum_self _) i
  have inj : Function.Injective x := by
    intro n m e
    funext i
    have : (z n i : ℚ) = z m i := by rw [← repr, e, repr]
    apply Fin.ext
    simpa [z] using this
  refine ⟨Finset.univ.image x, ?_, ?_⟩
  · rw [Finset.card_image_of_injective _ inj, Finset.card_univ, Fintype.card_fun,
      Fintype.card_fin, ← Module.finrank_eq_card_basis b, exp_nat_mul]
    push_cast
    exact pow_lt_pow_left₀ (Nat.lt_floor_add_one _) (exp_pos _).le Module.finrank_pos.ne'
  rintro _ hx
  obtain ⟨n, _, rfl⟩ := Finset.mem_image.mp hx
  constructor
  · apply IsIntegral.sum
    intro i _
    rw [Rat.smul_def, Rat.cast_intCast]
    exact (isIntegral_algebraMap).mul (show IsIntegral ℤ (b i) by
      rw [show b i = _ from integralBasis_apply K i]
      exact (RingOfIntegers.basis K i).prop)
  intro w
  rw [exp_add, ← b.sum_repr (x n - y)]
  refine le_trans (b := ∑ i, w _) (w.1.sum_le ..) ?_
  refine le_trans ?_ (mul_le_mul_of_nonneg_left (hw w) (exp_pos _).le)
  rw [Finset.mul_sum]
  refine Finset.sum_le_sum fun i _ => ?_
  rw [Rat.smul_def, map_mul, InfinitePlace.map_ratCast, map_sub, Finsupp.sub_apply, repr]
  exact mul_le_mul_of_nonneg_right
    (floor_shift _ (one_le_exp ht) (n i)) (w.1.nonneg _)

/-- Extend a finite-place budget by zero at infinity. -/
def away (f : FinPlace K → ℝ) : Place K → ℝ
  | .inf _ => 0
  | .fin w => f w

lemma light_away {l : FinPlace K → ℝ} (hl : ∀ᶠ v in cofinite, l v = 0) :
    Light (away l) := Place.eventually_iff_fin.mpr hl

/-- Simultaneous scalar counting with arbitrary finite-place centres. Translate by
a strong approximation, then count in a single scaled copy of the integer ring. -/
theorem scalar_count {l : FinPlace K → ℝ} (hl : ∀ᶠ v in cofinite, l v = 0)
    (he : ∀ v, ∃ a, v.abv a = exp (l v)) {T : ℝ}
    (ht : 0 ≤ mean (away l) + T - fieldLoss K)
    {c : FinPlace K → K} (hc : ∀ᶠ v in cofinite, c v = 0) :
    ∃ X : Finset K, exp (finrank ℚ K * (mean (away l) + T - fieldLoss K)) < X.card ∧
      ∀ x ∈ X, (∀ v : FinPlace K, v.abv (x - c v) ≤ exp (l v)) ∧
        ∀ w : InfinitePlace K, w x ≤ exp T := by
  let t := mean (away l) + T - fieldLoss K
  let C := t + spanLoss K
  have h := (light_away hl).hasMean.add (hasMean_arch (T-C))
  obtain ⟨a, ha0, ha⟩ := exists_small_scalar h.light (fun v hv => by
      rw [arch_eq_zero hv, add_zero]
      cases v with
      | inf _ => exact (hv rfl).elim
      | fin v => exact he v)
    (by rw [h.eq]; unfold C t fieldLoss; linarith)
  obtain ⟨y,hy⟩ := FinPlace.strong_approx c hc
    (fun v => exp_pos (l v)) (hl.mono fun v hv => one_le_exp hv.ge)
  obtain ⟨s, hcard, hs⟩ := many_integral_near_inf (-y / a) ht
  have inj : Function.Injective (fun z => y + a * z) :=
    fun _ _ e => mul_left_cancel₀ ha0 (add_left_cancel e)
  refine ⟨s.image (fun z => y + a * z), by rw [Finset.card_image_of_injective _ inj]; exact hcard,
    fun x hx => ?_⟩
  obtain ⟨z, hz, rfl⟩ := Finset.mem_image.mp hx
  constructor
  · intro v
    have ha' : v.abv a ≤ exp (l v) := by simpa [away, arch] using ha (.fin v)
    rw [add_sub_right_comm]
    refine (v.isNonarchimedean ..).trans (max_le (hy v) ?_)
    rw [map_mul]
    exact (mul_le_of_le_one_right (v.abv.nonneg _)
      ((FinPlace.isIntegral_iff z).mp (hs z hz).1 v)).trans ha'
  · intro w
    have ha' : w a ≤ exp (T-C) := by
      simpa [away, arch, InfinitePlace.coe_apply] using! ha (.inf w)
    rw [show y + a*z = a * (z - -y/a) by rw [mul_sub, mul_div_cancel₀ _ ha0]; abel, map_mul]
    refine (mul_le_mul ha' ((hs z hz).2 w) (w.1.nonneg _) (exp_pos _).le).trans ?_
    rw [← exp_add, sub_add_cancel]

end OAI.NumberTheory.Transcendence.Arith.Gauge
