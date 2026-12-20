module -- Revised for ShortFLT6, adapted from OpenAI.
public import OAI.NumberTheory.Beal.NeutralSubstitution.LocalBoxes
public import OAI.NumberTheory.Beal.NeutralSubstitution.Periods

public import OAI.NumberTheory.Transcendence.Arith.Place.Budget

@[expose] public section
noncomputable section

namespace OAI.NumberTheory.Beal.NeutralSubstitution

open Real NumberField OAI.NumberTheory.Transcendence.Arith Filter
open scoped Classical

variable {K : Type} [Field K] [NumberField K]

section

open OAI.NumberTheory.Transcendence.Arith.Gauge Spectral
open scoped Topology

/-- The projective row height is the weighted sum of local log sup norms. -/
def rowHeight (x : Row K) : ℝ := mean fun v : Place K => log (v.abvMax x)

private lemma rowMean {x : Row K} (hx : x ≠ 0) :
    HasMean (fun v : Place K => log (v.abvMax x)) (rowHeight x) := by
  refine ⟨light_iff_eventually.mpr ?_, rfl⟩
  filter_upwards [Place.eventually_abvMax (Set.finite_range _) hx] with v hv
  rw [hv, log_one]

private lemma rowHeight_nonneg {x : Row K} (hx : x ≠ 0) : 0 ≤ rowHeight x := by
  obtain ⟨i,hi⟩ := Function.ne_iff.mp hx
  exact (hasMean_log (x i)).le (rowMean hx) fun v =>
    log_le_log (v.abv.pos hi) (v.le_abvMax (Set.finite_range x) i)

private lemma rowHeight_smul {a : K} {x : Row K} (ha : a ≠ 0) (hx : x ≠ 0) :
    rowHeight (a • x) = rowHeight x := by
  rw [← zero_add (rowHeight x), ← ((hasMean_log a).add (rowMean hx)).eq, rowHeight, mean, mean]
  refine finsum_congr fun v => congrArg (v.weight * ·) ?_
  rw [← log_mul (v.abv.pos ha).ne' (v.abvMax_pos (Set.finite_range _) hx).ne']
  simp only [Place.abvMax, Pi.smul_apply, smul_eq_mul, map_mul,
    Real.mul_iSup_of_nonneg (v.abv.nonneg a)]

variable {s : Input K} {φ : FinPlace K → Gal(K/ℚ)} {S : Finset (FinPlace K)}
  {d : ℝ} {D : Band} {x : Row K}

/-- Combining bounds at flagged places with the other row bounds. -/
lemma Admits.height_estimate (hx : Admits s φ S d D x)
    (f : FinPlace K → ℝ) (hf : ∀ v ∈ S, log (v.place.abvMax x) ≤ f v) :
    rowHeight x ≤ -D.hi * d + 2 * denLog s.band D + ∑ v ∈ S, v.place.weight * f v := by
  refine (rowMean hx.ne).le
    (((hasMean_arch _).add (denRate_mean s D)).add (finitePart_mean S f)) ?_
  rintro (v | v)
  · simp only [arch, denRate, primePart, finitePart,
      Place.isInf_inf, ↓reduceIte, add_zero]
    exact (log_le_iff_le_exp (Place.abvMax_pos _ (Set.finite_range _) hx.ne)).mpr
        (Place.abvMax_le _ (exp_pos _).le (hx.small v))
  · rw [arch_eq_zero (by simp), zero_add, finitePart]
    split
    · exact (hf _ ‹_›).trans (le_add_of_nonneg_left (denRate_nonneg s D v))
    · rw [add_zero]
      exact (log_le_iff_le_exp (Place.abvMax_pos _ (Set.finite_range _) hx.ne)).mpr
        (Place.abvMax_le _ (exp_pos _).le ((hx.fin v).bound ‹_›))

lemma Admits.flag_sup (hx : Admits s φ S d D x) (v) (hv : v ∈ S) :
    log (v.place.abvMax x) ≤ D.lo * ((s.flag v).w / 2) :=
  (log_le_iff_le_exp (Place.abvMax_pos _ (Set.finite_range _) hx.ne)).mpr
    (Place.abvMax_le _ (exp_pos _).le (flagBox_bound ((hx.fin v).flag hv)))

lemma Admits.rowHeight_upper (hx : Admits s φ S d D x) (hd : 0 ≤ d)
    (hden : denLog s.band D ≤ D.lo * s.band.width) :
    rowHeight x ≤ D.lo * (2 * s.band.width + flagTotal s S) := by
  refine (hx.height_estimate _ hx.flag_sup).trans ?_
  rw [mul_add, flagTotal, Finset.mul_sum]
  apply add_le_add
  · linarith [mul_nonneg D.hi_pos.le hd]
  · exact Finset.sum_le_sum fun _ _ => (mul_left_comm ..).le

/-- The height controls local proximity to any fixed flag not on the row's line. -/
lemma height_controls_cross (F : Flag) (v : FinPlace K) :
    ∃ C ≥ 0, ∀ x : Row K, F.cross x ≠ 0 →
      log (v.place.abvMax x) ≤
        log (v.abv (F.cross x)) + (rowHeight x + C) / v.place.weight := by
  let C := log (‖F.α 0‖ + ‖F.α 1‖)
  refine ⟨max C 0, le_max_right _ _, fun x hx => ?_⟩
  have hne : x ≠ 0 := by rintro rfl; simp [Flag.cross] at hx
  let g (w : Place K) := log (w.abvMax x) + arch w C - log (w.abv (F.cross x))
  have hg : HasMean g (rowHeight x + C - 0) :=
    ((rowMean hne).add (hasMean_arch C)).sub (hasMean_log _)
  have h : v.place.weight * g v.place ≤ rowHeight x + C - 0 := by
    rw [← hg.eq, mean_place]
    refine single_le_finsum _ (hg.light.hasFiniteSupport.mul_right _) fun w =>
      mul_nonneg w.weight_pos.le (sub_nonneg.mpr ?_)
    rw [log_le_iff_le_exp (w.abv.pos hx), exp_add, exp_log (w.abvMax_pos (Set.finite_range _) hne),
      Flag.cross, sub_eq_add_neg]
    have hb (i : Fin 2) := w.le_abvMax (Set.finite_range x) i
    cases w with
    | fin u =>
      rw [arch_eq_zero (by simp), exp_zero, mul_one]
      have hi (i : Fin 2) : u.abv (F.α i : K) ≤ 1 := by simpa using u.abv_le_one (F.α i)
      rw [Place.abv_fin]
      refine (u.isNonarchimedean ..).trans (max_le ?_ ?_)
      · rw [map_mul]
        exact (mul_le_of_le_one_left (u.abv.nonneg _) (hi _)).trans (hb 1)
      · rw [map_neg_eq_map, map_mul]
        exact (mul_le_of_le_one_left (u.abv.nonneg _) (hi _)).trans (hb 0)
    | inf u =>
      rw [arch_eq (by simp), mul_comm _ (exp C)]
      refine ((Place.inf u).abv.add_le ..).trans
        (le_trans ?_ (mul_le_mul_of_nonneg_right (le_exp_log (‖F.α 0‖ + ‖F.α 1‖))
          ((Place.inf u).abvMax_pos (Set.finite_range _) hne).le))
      rw [map_neg_eq_map, map_mul, map_mul, add_mul]
      have hi (i : Fin 2) : (Place.inf u).abv (F.α i : K) = ‖F.α i‖ := u.map_intCast _
      rw [hi, hi]
      exact add_le_add (mul_le_mul_of_nonneg_left (hb 1) (norm_nonneg _))
        (mul_le_mul_of_nonneg_left (hb 0) (norm_nonneg _))
  rw [← sub_le_iff_le_add', le_div_iff₀ v.place.weight_pos]
  simpa [g, arch, mul_comm]
      using h.trans (by rw [sub_zero]; exact add_le_add le_rfl (le_max_left C 0))

private def signed (F : Flag) (x : Row K) : ℝ :=
  if F.cross x = 0 then -F.w/2 else F.w/2

variable (s φ S)

/-- Stability gives coercivity of the height. -/
lemma rowHeight_lower (hS : ∀ v ∉ S, (s.flag v).w = 0) :
    ∃ ρ > s.band.width, ∃ C : ℝ, ∀ {d : ℝ} {D : Band} {x}, Admits s φ S d D x →
      0 ≤ d → denLog s.band D ≤ D.lo * s.band.width →
      D.lo * (ρ + d - 2 * s.band.width) ≤ S.card * rowHeight x + C := by
  obtain ⟨ρ, hr, hr'⟩ := s.stable
  choose C hc hc' using (fun v => height_controls_cross (s.flag v) v)
  refine ⟨ρ, hr, ∑ v ∈ S, C v, ?_⟩
  intro d D x hx hd hden
  have hrx : ρ ≤ ∑ v ∈ S, v.place.weight * signed (s.flag v) x := by
    refine (hr' x hx.ne).trans ?_
    refine (finsum_eq_sum_of_support_subset (fun v => v.place.weight * signed (s.flag v) x)
      ?_).le
    intro v hv
    by_contra h
    exact hv (by simp [signed, hS v h])
  let f (v : FinPlace K) :=
    -D.lo * signed (s.flag v) x + (rowHeight x + C v) / v.place.weight
  have hn := rowHeight_nonneg hx.ne
  have hh := hx.height_estimate f (by
    intro v hv
    dsimp only [f, signed]
    split
    · refine (hx.flag_sup v hv).trans (le_add_of_le_of_nonneg (by linarith) ?_)
      exact div_nonneg (add_nonneg hn (hc v)) v.place.weight_pos.le
    · rename_i hne
      refine (hc' v x hne).trans (add_le_add_left ?_ _)
      refine ((log_le_iff_le_exp (v.abv.pos hne)).mpr
        (flagBox_cross ((hx.fin v).flag hv))).trans ?_
      exact mul_le_mul_of_nonneg_right (neg_le_neg D.lt.le)
        (div_nonneg (s.flag v).w_nonneg zero_le_two))
  have hfv (v : FinPlace K) :
      v.place.weight * f v =
        -D.lo * (v.place.weight * signed (s.flag v) x) + (rowHeight x + C v) := by
    dsimp only [f]
    rw [mul_add, mul_div_cancel₀ _ v.place.weight_pos.ne', mul_left_comm]
  simp only [hfv, Finset.sum_add_distrib, ← Finset.mul_sum,
    Finset.sum_const, nsmul_eq_mul] at hh
  linarith [mul_le_mul_of_nonneg_left hrx D.pos.le, mul_le_mul_of_nonneg_right D.lt.le hd]

/-- A good band: there is a basis of admissible rows. -/
def HasBasis (d : ℝ) (D : Band) : Prop :=
  ∃ b : Module.Basis (Fin 2) K (Row K), ∀ i, Admits s φ S d D (b i)

variable {s φ S} in
lemma hasBasis_of_ne {y : Row K} (hx : Admits s φ S d D x) (hy : Admits s φ S d D y)
    (hne : rowHeight x ≠ rowHeight y) : HasBasis s φ S d D := by
  have h : LinearIndependent K ![x, y] := by
    rw [LinearIndependent.pair_iff' hx.ne]
    rintro a rfl
    have ha : a ≠ 0 := by rintro rfl; exact hy.ne (zero_smul ..)
    exact hne (rowHeight_smul ha hx.ne).symm
  refine ⟨basisOfLinearIndependentOfCardEqFinrank h (by simp [Row]), fun i => ?_⟩
  rw [coe_basisOfLinearIndependentOfCardEqFinrank]
  fin_cases i
  · exact hx
  · exact hy

variable {s φ S} in
private lemma overlap {y : Row K} (hd : 0 ≤ d) {g : ℝ} (hg : 0 < g) {b : ℝ} (hb : 0 < b)
    (hbg : g + g = b) {t : ℝ}
    (hx : Admits s φ S d (logBand hb t) x)
    (hy : Admits s φ S d (logBand hb (t+g)) y)
    (hne : rowHeight x ≠ rowHeight y) :
    HasBasis s φ S d (logBand hg (t+g)) := by
  apply hasBasis_of_ne (hx.restrict hd _) (hy.restrict hd _) hne
  all_goals
    simp only [Band.le_iff, logBand_lo, logBand_hi, ← exp_add, exp_le_exp]
    constructor <;> linarith

lemma hasBasis_often (hpnt : PrimeEstimate.Result) (hS : ∀ v ∉ S, (s.flag v).w = 0) :
    ∀ᶠ d in 𝓝[<] s.band.width,
      ∃ (g : ℝ) (hg : 0 < g), ∃ (N : ℕ) (offset : Fin N → ℝ),
        ∀ᶠ t in atTop, ∃ i, HasBasis s φ S d (logBand hg (t + offset i)) := by
  obtain ⟨ρ, hr, C, hL⟩ := rowHeight_lower s φ S hS
  filter_upwards [self_mem_nhdsWithin,
    mem_nhdsWithin_of_mem_nhds (lt_mem_nhds s.band.width_pos),
    mem_nhdsWithin_of_mem_nhds (lt_mem_nhds
      (show 2 * s.band.width - ρ < s.band.width by linarith))]
    with d hd hd₀ hd'
  change 0 < d at hd₀
  change 2 * s.band.width - ρ < d at hd'
  let a := ρ + d - 2 * s.band.width
  have ha : 0 < a := by unfold a; linarith
  obtain ⟨b, hb, hb', had⟩ : ∃ b : ℝ, ∃ hb : 0 < b, b < s.band.len ∧
      ∀ᶠ t in atTop, ∃ x, Admits s φ S d (logBand hb t) x := by
    obtain ⟨b, hb, hb'⟩ := ((admits_one s φ S hpnt hd).and
      (show ∀ᶠ b in 𝓝[>] (0 : ℝ), b ∈ Set.Ioo 0 s.band.len from
        Ioo_mem_nhdsGT s.band.len_pos)).exists
    exact ⟨b, hb'.1, hb'.2, hb _⟩
  let g := b / 2
  have hg : 0 < g := half_pos hb
  have hden : ∀ᶠ t in atTop,
      denLog s.band (logBand hb t) ≤ (logBand hb t).lo * s.band.width := by
    have hlt : 1 / s.band.lo - exp b / s.band.hi < s.band.width := by
      simp only [Band.width, sub_lt_sub_iff_left, div_lt_div_iff_of_pos_right s.band.hi_pos]
      exact one_lt_exp_iff.mpr hb
    filter_upwards [(denLog_limit hpnt s.band hb hb').eventually_le_const hlt] with t ht
    exact (div_le_iff₀' (exp_pos _)).mp ht
  let U := S.card * (2 * s.band.width + flagTotal s S) + |C|
  obtain ⟨N, hN⟩ : ∃ N : ℕ, U < exp (N * g) * a :=
    ((tendsto_exp_atTop.comp (tendsto_natCast_atTop_atTop.atTop_mul_const hg)).atTop_mul_const ha
      |>.eventually (eventually_gt_atTop U)).exists
  refine ⟨g, hg, N, fun i => i.val * g + g, ?_⟩
  obtain ⟨t₀, ht₀⟩ := eventually_atTop.1 (had.and hden)
  filter_upwards [eventually_ge_atTop t₀, eventually_ge_atTop 0] with t ht ht'
  let t' (n : ℕ) := t + n * g
  have ht₁ n := ht₀ (t' n) (ht.trans (le_add_of_nonneg_right (by positivity)))
  choose x hx using (fun n => (ht₁ n).1)
  by_contra! hbad
  have heq (n : ℕ) (hn : n ≤ N) : rowHeight (x 0) = rowHeight (x n) := by
    induction n with
    | zero => rfl
    | succ n ih =>
      apply (ih (by omega)).trans
      by_contra hne
      have hn' : t' (n+1) = t' n + g := by simp [t', add_mul, add_assoc]
      have hy := hx (n+1)
      rw [hn'] at hy
      apply hbad ⟨n, hn⟩
      simpa only [t', add_assoc] using overlap hd₀.le hg hb (add_halves _) (hx n) hy hne
  have hlo := hL (hx N) hd₀.le (ht₁ N).2
  have hhi := (hx 0).rowHeight_upper hd₀.le (ht₁ 0).2
  apply (mul_lt_mul_of_pos_left hN (exp_pos t)).not_ge
  calc
    _ = (logBand hb (t' N)).lo * a := by rw [← mul_assoc, ← exp_add]; rfl
    _ ≤ S.card * rowHeight (x N) + C := hlo
    _ ≤ S.card * ((logBand hb (t' 0)).lo * (2 * s.band.width + flagTotal s S)) +
        exp t * |C| := by
      rw [← heq N le_rfl]
      exact add_le_add (mul_le_mul_of_nonneg_left hhi (by positivity))
        ((le_abs_self _).trans (le_mul_of_one_le_left (abs_nonneg _) (one_le_exp_iff.mpr ht')))
    _ = exp t * U := by simp [U, t']; ring

end

/-! ### Choosing auxiliary bands -/

open Spectral
open scoped Topology

variable (s : Input K) (φ : FinPlace K → Gal(K/ℚ)) (S : Finset (FinPlace K))

/-- Auxiliary bands and rows for discount `d`, covering a period. -/
structure Aux (d : ℝ) (p : Nat.Primes) (m : ℕ) where
  D : Fin m → Band
  cover : Covers p D
  χ : Fin m → Module.Basis (Fin 2) K (Row K)
  admits : ∀ i j, Admits s φ S d (D i) (χ i j)

theorem auxiliary (hpnt : PrimeEstimate.Result) (hS : ∀ v ∉ S, (s.flag v).w = 0) :
    ∀ᶠ d in 𝓝[<] s.band.width, ∃ z : ℝ, ∃ C > (0 : ℝ),
      ∀ R : ℝ, ∃ p : Nat.Primes, R ≤ log p.val ∧ ∃ m : ℕ, (m : ℝ) ≤ C * log p.val ∧
        ∀ B : ℝ, ∃ a : Aux s φ S d p m,
          (∀ i, B ≤ (a.D i).lo) ∧ (∀ i, (a.D i).lo / (a.D i).hi = z) := by
  filter_upwards [hasBasis_often s φ S hpnt hS] with d hd
  obtain ⟨g, hg, N, f, hf⟩ := hd
  obtain ⟨C, hC, h⟩ := covering hpnt f hg (fun t => HasBasis s φ S d (logBand hg t)) hf
  refine ⟨(exp g)⁻¹, C, hC, fun R => ?_⟩
  obtain ⟨p, hp, m, hm, h'⟩ := h R
  refine ⟨p, hp, m, hm, fun B => ?_⟩
  obtain ⟨t, ht, hc⟩ := h' B
  choose χ hχ using (fun i => (ht i).2)
  refine ⟨⟨_, hc, χ, hχ⟩, fun i => (ht i).1.trans
    ((lt_add_one _).le.trans (add_one_le_exp _)), fun i => ?_⟩
  change exp _ / (exp g * exp (t i)) = _
  field_simp

end OAI.NumberTheory.Beal.NeutralSubstitution
