import OAI.M143
import OAI.NumberTheory.Beal.PrimeEstimate.ErrorTerm
import OAI.NumberTheory.Beal.Spectral.Basic
import OAI.NumberTheory.Beal.WeightedSum
import OAI.NumberTheory.Beal.WindowPrice.Recession
import OAI.NumberTheory.Transcendence.Arith.Gauge.Minkowski
import OAI.NumberTheory.Transcendence.Arith.Place.Budget
-- From OAI/NumberTheory/Beal/NeutralSubstitution/Periods.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
-- From OAI/NumberTheory/Beal/NeutralSubstitution/Minkowski.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
-- From OAI/NumberTheory/Beal/NeutralSubstitution/Auxiliary.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
-- From OAI/NumberTheory/Beal/NeutralSubstitution/Balance.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Beal.NeutralSubstitution
open Real Filter Topology
section
variable (I D : Band)

/-- Denominator primes. -/
def _root_.OAI.NumberTheory.Beal.Band.denominators :=
  Real.primeEstimatePrimes F log cap D.lo I.lo \ Real.primeEstimatePrimes F log cap D.hi I.hi

/-- Sum of logs of denominator primes. -/
def _root_.OAI.NumberTheory.Beal.Band.denLog := ∑ p ∈ I.denominators D, log p.val
variable {I D p}

lemma mem_denominators :
    p ∈ I.denominators D ↔
      p.val * I.lo ≤ D.lo ∧ D.hi < p.val * I.hi := by
  simp [Band.denominators, PrimeEstimate.mem_primes, log_le_log_iff F prime_pos _ F D.pos.div_pos
      I.pos,
    log_le_log_iff F prime_pos _ F D.hi_pos.div_pos I.hi_pos,
    I.pos.le_div_iff₀, I.hi_pos.le_div_iff₀]

lemma _root_.LE.le.denominators_anti I : Antitone <| Band.denominators I := fun D D' h p hp =>
    mem_denominators.mpr mk F (mem_denominators.mp hp).1.trans (Band.le_iff.mp h).1 Band.le_iff.mp
    h |>.2 |>.trans_lt F mem_denominators.mp hp

variable (h : PrimeEstimate.Result)
include h

lemma _root_.OAI.NumberTheory.Beal.PrimeEstimate.Result.theta_limit :
    atTop.Tendsto (ν x (∑ p ∈ x.log.primeEstimatePrimes, log p.val) / x) F 𝓝 1 := by
  let receipt c hc hc' := h.theta
  have : Tendsto (ν x exp _) .. :=
    tendsto_exp_neg_atTop_nhds_zero.comp <|
      Tendsto.const_mul_atTop hc <| tendsto_sqrt_atTop.comp tendsto_log_atTop
  rw [tendsto_iff_norm_sub_tendsto_zero]
  apply this.squeeze_zero' (by simp) _
  filter_upwards [eventually_gt_atTop 0, tendsto_log_atTop.eventually hc'] with x hx h'
  rw [exp_sub, hx.exp_log] at h'
  rwa [Real.norm_eq_abs, div_sub_one hx.ne', abs_div, hx.abs_of_pos, exp_neg, hx.div_le_iff₀,
    mul_comm]

omit h in
/-- A band of logarithmic length `g`, starting at `exp t`. -/
def _root_.LT.lt.logBand {g : ℝ} : OVal g → ℝ → Band :=
  μ hg t ⟨_, g.exp * t.exp, exp_pos _, lt_mul_of_one_lt_left F exp_pos _
      <| one_lt_exp_iff.mpr hg⟩

omit h in
@[simp] lemma logBand_lo {g } (hg : OVal g) t : V hg.logBand t lo = t.exp := rfl

omit h in
@[simp] lemma logBand_hi {g } (hg : OVal g) t : V hg.logBand t hi = g.exp * t.exp := rfl

end

/-! ### Periods and coverings -/

/-- Two phases agree to within `δ`, modulo `L`. -/
def _root_.Real.neutralSubstitutionClose (δ L x y : ℝ)  := ∃ n : ℤ, |x - y - n * L| ≤ δ

/-- Coverage of positive frequencies by shifts by powers of a prime. -/
def Covers (p : Nat.Primes) {ι : Type} (D : ι → Band)  :=
  Q «u» OVal «u» → ∃ (i : ι) (n : ℤ), T p.val ℝ ^n * «u» ∈ D i

open NumberField OAI.NumberTheory.Transcendence.Arith Classical
section
variable {K} [Field K] [NumberField K]
open OAI.NumberTheory.Transcendence.Arith.Gauge

/-- A (two-entry) row. -/
abbrev Row («R» : Type*) := Fin 2 → «R»

/-- Bounds parallel to a frame. The two rows need not be orthogonal. -/
structure Box (K : Type) where
  b : Fin 2 → Row K
  «w» : Fin 2 → ℝ
namespace Box
omit [NumberField K] in
/-- Standard box. -/
def std : Box K := mk Res Pi.basisFun 0
variable («B» : Box K) (v : FinPlace K)

omit [NumberField K] in
def det  := B.b 0 0 * B.b 1 1 - B.b 0 1 * B.b 1 0

omit [Field K] [NumberField K] in
def vol  := S i B.w i
def UnitDet  := v.abv B.det = 1
def Exact  := Q i E a v.abv a = exp F B.w i

def Contains x   :=
  ∃ c : Fin 2 → K, (Q i v.abv F c i ≤ exp F B.w i) ∧ x = S i c i • B.b i
@[simp] lemma unitDet_std : std.UnitDet v := by simp [UnitDet, det, std]

omit [NumberField K] in
@[simp] lemma vol_std : (std : Box K).vol = 0 := by simp [std, vol]

@[simp] lemma exact_std : std.Exact v := by
  intro
  use 1
  simp [std]

/-!
## Triangularization

Scale the frame rows by elements whose absolute values are the two rounded
radii. Pivot on the larger first entry. In the resulting triangle, fixing
the first coordinate leaves just one scalar condition on the second.
-/

lemma _root_.OAI.NumberTheory.Transcendence.Arith.FinPlace.boxTriangle (hd: B.UnitDet v) {«E»}: «E»
    = v.step.log ∨ «E» = 0 ∧ B.Exact v → ∃ l t z ,(«E» = 0 →
    «B» = std → l = 0 ∧ t = 0 ∧ z = 0) ∧
      B.vol ≤ l + t + 2 * «E» ∧ (E a v.abv a = l.exp) ∧ (E a v.abv a = t.exp) ∧
      Q x v.abv F x 0 ≤ l.exp → v.abv (x 1 - z * x 0) ≤ t.exp → B.Contains v x := by
  intro he
  by_cases hs : «E» = 0 ∧ «B» = std
  obtain ⟨rfl, rfl⟩ := hs
  refine ⟨0, 0, 0, by simp, by simp, mk 1 by simp, mk 1 by simp, names x hx hy receipt x J J⟩
  simp_all [std]
  simpa [std] using Pi.basisFun .. |>.sum_repr x |>.symm
  have round i : E a v.abv a ≤ exp F B.w i ∧ exp C F B.w i «E» ≤ v.abv a
  rcases he with rfl | ⟨rfl, h⟩
  let receipt n h₁ h₂ := exists_mem_Ico_zpow (B.w i).exp_pos v.one_lt_step
  let mk a ha := v.valuation_surjective K F WithZero.exp n
  rw [← v.abv_eq_step_zpow_iff] at ha
  rw [v.step_pos.ne'.zpow_add_one₀] at h₂
  use a, ha.trans_le h₁
  rw [ha, exp_sub, v.step_pos.exp_log, v.step_pos.div_le_iff₀]
  linarith
  let mk a ha := h i
  grind
  choose «u» hu hl using round
  let a i := «u» i • B.b i
  let D := a 0 0 * a 1 1 - a 0 1 * a 1 0
  have hD : exp C B.vol M 2 «E» ≤ v.abv D
  rw [show D = «u» 0 * «u» 1 * B.det
      by simp [D,a,det]; ring,map_mul,map_mul, hd, mul_one, vol, Fin.sum_univ_two]
  convert mul_le_mul F hl 0 F hl 1 V exp_pos _ le <| v.abv.nonneg _
  rw [← exp_add]
  grind
  have lift c d (hc : v.abv c ≤ 1) (hd : v.abv d ≤ 1) : B.Contains v <| c • a 0 + d • a 1
  use ν i ![c,d] i * «u» i
  constructor
  intro i
  simp
  exact mul_le_of_le_one_left F v.abv.nonneg _ (by fin_cases i <;> assumption) R hu i
  simp [ a, mul_smul]
  unfold D at hD
  generalize a 0 = x, a 1 = y at hD lift
  wlog hp : v.abv F y 0 ≤ v.abv F x 0 generalizing x y
  refine this y x J (by grind [add_comm]) F le_of_not_ge hp
  rwa [mul_comm (y 0), mul_comm (y 1), ← neg_sub (_ * y 1), map_neg_eq_map]
  have hd := v.abv.pos_iff.mp <| exp_pos _ R hD
  have h : x 0 ≠ 0
  intro h
  simp_all
  let z := x 1 / x 0
  let t := y 1 - z * y 0
  have : x 0 * t = x 0 * y 1 - x 1 * y 0
  grind
  rw [← this, map_mul] at hD
  have ht := pos_of_mul_pos_right (exp_pos _ R hD) <| v.abv.nonneg _
  have hl := v.abv.pos h
  refine ⟨_, _, z, (by tauto), J,
    mk (x 0) hl.exp_log.symm, mk t ht.exp_log.symm, J⟩
  rwa [← sub_le_iff_le_add, ← exp_le_exp, exp_add, hl.exp_log, ht.exp_log]
  rw [hl.exp_log, ht.exp_log]
  intro r hx hy
  let d := (r 1 - z * r 0) / t
  let c := (r 0 - d * y 0) / x 0
  have hd' : v.abv d ≤ 1
  rwa [map_div₀, div_le_one ht]
  suffices r = c • x + d • y from this.symm ▸ lift c d (by
    rw [map_div₀, div_le_one hl, sub_eq_add_neg]
    refine v.isNonarchimedean .. R hx.max_le J
    simpa  using mul_le_of_le_one_left F v.abv.nonneg _ hd' R hp) hd'
  funext i
  fin_cases i <;> simp  <;> grind

/-!
After triangularization, scale the two coordinates separately. An integral
basis grid trades excess accuracy on the first coordinate for accuracy on the second.
-/

end Box
end
section
variable {K : Type} [Field K] [NumberField K]
section
/-! ### Local conditions on rows -/

open OAI.NumberTheory.Transcendence.Arith.Gauge Spectral

/-- A function supported at finite places in `S`. -/
def _root_.Finset.finitePart («S» : Finset <| FinPlace K) (f : FinPlace K → ℝ) : Place K → ℝ
  | .inf _ => 0
  | .fin v => if v ∈ «S» then f v else 0

lemma finitePart_mean «S» (f : FinPlace K → ℝ) :
    HasMean F «S».finitePart f <| ∑ v ∈ «S», v.place.weight * f v := by
  have : Light F «S».finitePart f := Place.eventually_iff_fin.mpr F
      S.finite_toSet.eventually_cofinite_notMem.mono μ _ h h.ite_eq_right
  use this
  have : Function.HasFiniteSupport ν v v.weight * «S».finitePart f v :=
    this.hasFiniteSupport.mul_right _
  rw [Function.gaugeMean, Place.finsum_split this]
  simp  [Finset.finitePart]
  rw [finsum_eq_sum_of_support_subset ..]
  apply rfl.sum_congr
  simp_all
  simp_all

/-- A function supported over `P`. -/
def _root_.Finset.primePart («P» : Finset Nat.Primes) (f : Nat.Primes → ℝ) : Place K → ℝ
  | .inf _ => 0
  | .fin v => if v.resPrime ∈ «P» then f v.resPrime else 0

variable (K) in
lemma primePart_mean «P» f :
    HasMean («P».primePart (K := K) f) <| ∑ p ∈ «P», f p := by
  rw [← Weighted.sum_overPrimes K ..]
  convert finitePart_mean ..
  ext
  simp [Finset.finitePart, Finset.primePart]

/-- Large denominator places avoid any exceptional set. -/
lemma _root_.OAI.NumberTheory.Beal.Band.denominators_eventually I {«Q» : FinPlace K → Prop} (h :
    tail v cofinite «Q» v) :
    E «B» Q D «B» ≤ D.lo → Q v v.resPrime ∈ Band.denominators I D → «Q» v := by
  let mk a ha := (eventually_cofinite.mp h |>.image ν v T v.resPrime.val ℝ).bddAbove
  use (a+1)*I.hi
  intro D hD v hv
  by_contra hq
  exact I.hi_pos.le_of_mul_le_mul_right F hD.trans V D.lt.trans F mem_denominators.mp hv le
      |>.not_gt <| ha (by tauto) R lt_add_one _
section
variable («F» : Spectral.Flag) (D : Band)

/-- Flag coefficient budgets (in log units). -/
def _root_.OAI.NumberTheory.Beal.Spectral.Flag.flagRate (i : Fin 2)  :=
  if i = 0 then D.lo * cap F.w 2 else -D.hi * cap F.w 2
def _root_.OAI.NumberTheory.Beal.Band.flagBox : Box K := ⟨μ i j F.mat i j, «F».flagRate D⟩
end

section
variable {«F» D } {v } {x : Row K} (hx : X Band.flagBox «F» D Contains v x)
include hx

end
variable (s : Input K) (φ : FinPlace K → Gal(K/ℚ))

/-- Local permitted row at a denominator place. -/
def Loose v  (x : Row K)  :=
  ∃ (a : K) (b : Row K), v.abv a ≤ exp M 2 F log v.resPrime.val ∧
    (Q i v.abv F b i ≤ 1) ∧ Q i x i = a * s.L w s.slot φ v i + b i

variable («S» : Finset F FinPlace K) (D )

/-- The local requirements on an auxiliary row at a finite place. -/
structure «Local» v x  where
  flag : v ∈ «S» → X Band.flagBox F s.flag v D Contains v x
  integral : v ∉ «S» → v.resPrime ∉ s.band.denominators D → Q i v.abv F x i ≤ 1
  loose : v ∉ «S» → Loose s φ v x

/-- The requirements, with discount `d` at infinity. -/
structure Admits d (D : Band) (x : Row K)  where
  ne : x ≠ 0
  small : ∀ (v : InfinitePlace K) i, v F x i ≤ exp (-D.hi * d)
  fin : Q v «Local» s φ «S» D v x

variable {s φ «S» D} in
lemma Admits.restrict {d D' x } (h : Admits s φ «S» d D x)
    (hd : Z d) (hD : D' ≤ D) : Admits s φ «S» d D' x where
  ne := h.ne
  small v i := h.small .. R exp_le_exp.mpr G mul_le_mul_of_nonneg_right F neg_le_neg F
      Band.le_iff.mp hD hd
  fin v := {
    flag hv := by
      obtain ⟨c,hc,hx⟩ := h.fin v |>.flag hv
      use c, ν i hc i R exp_le_exp.mpr J, hx
      have := (s.flag v).w_nonneg.div_nonneg zero_le_two
      obtain ⟨⟩ := Band.le_iff.mp hD
      simp [Band.flagBox, Flag.flagRate]
      split <;> gcongr
    integral hv hp := h.fin v |>.integral hv (hp <| LE.le.denominators_anti _ hD ·)
    loose := h.fin v |>.loose }
def _root_.OAI.NumberTheory.Beal.Spectral.Input.denRate : Place K → ℝ := Finset.primePart F
    s.band.denominators D ν p 2 * log p.val

def _root_.OAI.NumberTheory.Beal.Spectral.Input.flagTotal  := ∑ v ∈ «S», v.place.weight * cap V
    s.flag v «w» 2
def _root_.OAI.NumberTheory.Beal.Spectral.Input.flagPart  := «S».finitePart ν v V s.flag v «w» / 2

end
section
open OAI.NumberTheory.Transcendence.Arith.Gauge Spectral

/-- The projective row height is the weighted sum of local log sup norms. -/
def _root_.OAI.NumberTheory.Beal.NeutralSubstitution.Row.rowHeight (x : Row K)  :=
    Function.gaugeMean ν v log <| v.abvMax x

lemma _root_.Ne.rowMean {x : Row K} : x ≠ 0 → HasMean (log <| ·.abvMax x) x.rowHeight := by
  intro hx
  use J
  rfl
  let mk i hi := Function.ne_iff.mp hx
  filter_upwards [(eventually_all.mpr ν j by
    by_cases h : x j = 0
    simp [h]
    exact h.eventually_one.mono μ _ h h.le : ∀ᶠ v : Place K in cofinite, Q j v.abv F x j ≤ 1),
        hi.eventually_one] with v hv hv'
  have : v.abvMax x = 1 := X v.abvMax_le zero_le_one hv antisymm <| hv'.symm.le.trans <|
      v.le_abvMax F Set.finite_range _ i
  change log _ = 0
  rw [this, log_one]

variable {s φ } {«S» : Finset F FinPlace K}
  {d } {D x }
section
variable (hx : Admits s φ «S» d D x)
include hx

/-- Combining bounds at flagged places with the other row bounds. -/
lemma Admits.height_estimate (f : FinPlace K → ℝ) (hf : Local v «S» log F v.place.abvMax x ≤ f v) :
    x.rowHeight ≤ -D.hi * d + 2 * s.band.denLog D + ∑ v ∈ «S», v.place.weight * f v := by
  rw [Band.denLog, Finset.mul_sum]
  apply hx.ne.rowMean.le F V V Real.hasMean_arch _ add Res primePart_mean add Res finitePart_mean
  rintro (v | v)
  simp only [Place.gaugeArch, Finset.primePart, Finset.finitePart, Place.isInf_inf,
      add_zero]
  exact V log_le_iff_le_exp W Place.abvMax_pos _ F Set.finite_range _ hx.ne mpr
    <| Place.abvMax_le _ V exp_pos _ le <| hx.small v
  rw [Real.arch_eq_zero <| by simp, zero_add, Finset.finitePart]
  split
  exact hf _ ‹_› |>.trans <| le_add_of_nonneg_left <| by
    rw [Finset.primePart]
    positivity
  simp
  exact V log_le_iff_le_exp W Place.abvMax_pos _ F Set.finite_range _ hx.ne mpr W Place.abvMax_le _
      V exp_pos _ le ν i by
      rw [Finset.primePart]
      split
      · obtain ⟨a,b,ha,hb,h⟩ := hx.fin v |>.loose ‹_›
        rw [h i]
        refine v.isNonarchimedean .. R max_le J F V hb i trans J
        simp
        exact mul_le_of_le_one_right F v.abv.nonneg _ F v.abv_le_one _ R ha
        exact one_le_exp_iff.mpr (by positivity)
      simpa  using hx.fin v |>.integral ‹_› ‹_› _

lemma Admits.flag_sup v : v ∈ «S» → log F v.place.abvMax x ≤ D.lo * cap V s.flag v «w» 2 := ν hv V
    log_le_iff_le_exp W Place.abvMax_pos _ F Set.finite_range _ hx.ne mpr W Place.abvMax_le _ V
      exp_pos _ le ν i by
  let «F» := s.flag v
  obtain ⟨c, hc, rfl⟩ := hx.fin v |>.flag hv
  have hb j : v.abv (c j * F.mat j i) ≤ exp ..
  simp
  refine mul_le_of_le_one_right F v.abv.nonneg _ F v.abv_le_one Res F.mat R V hc j trans J
  apply exp_le_exp.mpr
  simp only [Band.flagBox, Flag.flagRate]
  split
  rfl
  exact mul_le_mul_of_nonneg_right F V neg_nonpos.mpr D.hi_pos.le trans D.pos.le F
      F.w_nonneg.div_nonneg zero_le_two
  rw [Fin.sum_univ_two]
  exact v.isNonarchimedean .. R max_le F hb 0 F hb 1

lemma Admits.rowHeight_upper : Z d → s.band.denLog D ≤ D.lo * s.band.width → x.rowHeight ≤ D.lo * B
    M 2 s.band.width F s.flagTotal «S» := by
  intro hd hden
  apply hx.height_estimate _ hx.flag_sup |>.trans
  rw [mul_add, Input.flagTotal, Finset.mul_sum]
  apply add_le_add
  linarith [D.hi_pos.le.mul_nonneg hd]
  grind
end

def _root_.OAI.NumberTheory.Beal.NeutralSubstitution.Row.neutralSubstitutionSigned («F» :
    Spectral.Flag) (x : Row K)  :=
  if F.cross x = 0 then -F.w/2 else F.w/2
variable (s φ «S»)

/-- A good band: there is a basis of admissible rows. -/
def _root_.OAI.NumberTheory.Beal.Spectral.Input.HasBasis d D   :=
  ∃ b : Module.Basis F Fin 2 K _, Q i Admits s φ «S» d D <| b i

end

/-! ### Choosing auxiliary bands -/
variable (s φ ) («S» : Finset F FinPlace K)

/-- Auxiliary bands and rows for discount `d`, covering a period. -/
structure Aux d p m where
  D : Fin m → Band
  cover : Covers p D
  χ : m.Fin → Module.Basis F Fin 2 K F Row K
  admits : Q i Q j Admits s φ «S» d F D i <| χ i j

set_option maxHeartbeats 400000 in
open OAI.NumberTheory.Transcendence.Arith.Gauge Spectral in
theorem _root_.OAI.NumberTheory.Beal.Spectral.Input.neutralSubstitutionAuxiliary :
    PrimeEstimate.Result → (∀ v ∉ «S», V s.flag v «w» = 0) →
    ∀ᶠ d in 𝓝[<] s.band.width, E z ∃ «C» > 0,
      Q «R» E p «R» ≤ log p.val ∧ ∃ m : ℕ, m ≤ «C» * log p.val ∧
        Q «B» ∃ a : Aux s φ «S» d p m,
          (Q i «B» ≤ V a.D i lo) ∧ Q i V a.D i lo / V a.D i hi = z := by
  intro hpnt hS
  have det v D : (Band.flagBox (K := K) (s.flag v) D).det = 1
  simpa [Band.flagBox, Box.det, Matrix.det_fin_two] using congrArg (Int.cast («R» := K)) (s.flag
      v).det
  have loose :     tail v cofinite ∃ «B» : Box K, B.UnitDet v ∧ B.Exact v ∧
      B.vol = 2 * log v.resPrime.val ∧ Q x B.Contains v x → Loose s φ v x
  obtain ⟨i, hi⟩ : E i T F s.x i K ≠ 0
  by_contra! h
  exact s.x_ne_zero <| funext (Subtype.ext <| h ·)
  filter_upwards [(eventually_all.mpr ν τ Place.eventually_iff_fin.mp
      <| Not.eventually_one <| by rw [s.slot_eq]; simp_all : ∀ᶠ v :
          FinPlace K
        in cofinite, Q τ v.abv G s.L F s.slot τ i = 1)] with v hv
  let : Box K :=
    ⟨![(s.L w s.slot φ v ·), Pi.single C 1 i 1],
      ![2 * log v.resPrime.val, 0]⟩
  refine ⟨this, J, J, by simp [this, Box.vol], J⟩
  fin_cases i <;> simpa [Box.UnitDet, Box.det, this] using hv _
  intro j
  fin_cases j
  use (v.resPrime.val : K)⁻¹^2
  simp [v.abv_resPrime, this, two_mul, exp_add, sq, exp_log <| prime_pos _]
  use 1
  simp [this]
  rintro x ⟨c, hc, rfl⟩
  refine ⟨_, _, hc 0, J, ν j rfl⟩
  intro j
  simp [this, Pi.single_apply]
  split <;> simp_all [this]
  have mean x : HasMean (fun v : Place K => log <| v.abv x) 0 :=
    mk F Place.hasFiniteSupport_log _ Place.product_formula _
  obtain ⟨ρ, hr, «C», hL⟩ : ∃ ρ > s.band.width, E «C» ∀ {d D x}, Admits s φ «S» d D x →
    Z d → Band.denLog s.band D ≤ D.lo * s.band.width →
    D.lo * C B ρ d M 2 s.band.width ≤ S.card * Row.rowHeight x + «C»
  have auxLemma («F» : Spectral.Flag) (v : FinPlace K) :
    ∃ «C» ≥ 0, ∀ x : Row K, F.cross x ≠ 0 →
      log F v.place.abvMax x ≤
        log w v.abv F.cross x + B F Row.rowHeight x «C» / v.place.weight
  let «C» := log <| ‖F.α 0‖ + ‖F.α 1‖
  use max «C» 0, le_max_right ..
  intro x hx
  have hne : x ≠ 0
  rintro rfl
  simp [Flag.cross] at hx
  let g «w» := log F w.abvMax x + Place.gaugeArch «w» «C» - log w w.abv F.cross x
  have hg : HasMean g (Row.rowHeight x+«C» - 0)
  apply V V Ne.rowMean hne add F Real.hasMean_arch «C» add
  have h := mean F F.cross x
  exact ⟨h.light.hasFiniteSupport.neg, by
    rw [← h.eq]
    simp [Function.gaugeMean, finsum_neg_distrib]⟩
  rw [← sub_le_iff_le_add', le_div_iff₀ v.place.weight_pos]
  simpa [g, Place.gaugeArch, mul_comm]
    using (by
    rw [← hg.eq]
    refine single_le_finsum _ F hg.light.hasFiniteSupport.mul_right _ ν «w» mul_nonneg
        w.weight_pos.le <| sub_nonneg.mpr J
    rw [log_le_iff_le_exp <| w.abv.pos hx, exp_add, exp_log <| w.abvMax_pos F Set.finite_range _
      hne]
    have hb i := w.le_abvMax F Set.finite_range x i
    cases «w» with
    | fin «u» =>
      rw [Real.arch_eq_zero <| by simp, exp_zero, mul_one]
      exact F.abv_cross_le .. |>.trans <| by simp_all
    | inf «u» =>
      rw [Place.gaugeArch, if_pos <| by simp, mul_comm .., Flag.cross, sub_eq_add_neg]
      refine Place.inf «u» |>.abv.add_le .. |>.trans
        <| le_trans J <| mul_le_mul_of_nonneg_right F le_exp_log _
          (Place.inf «u» |>.abvMax_pos F Set.finite_range _ hne).le
      rw [map_neg_eq_map, map_mul, map_mul, add_mul]
      have hi i : V Place.inf «u» abv _ = ‖F.α i‖ := u.map_intCast _
      rw [hi, hi]
      gcongr <;> apply hb : v.place.weight * g v.place ≤
          Row.rowHeight x+«C» - 0).trans <|
              by simp
  let receipt ρ hr hr' := s.stable
  choose «C» hc hc' using ν v auxLemma F s.flag v v
  use ρ, hr, ∑ v ∈ «S», «C» v
  intro d D x hx hd hden
  let f v := -D.lo * Row.neutralSubstitutionSigned F s.flag v x + (Row.rowHeight x + «C»
      v) / v.place.weight
  have hn : Z x.rowHeight
  let mk i hi := Function.ne_iff.mp hx.ne
  exact mean _ |>.le F Ne.rowMean hx.ne ν v log_le_log F v.abv.pos hi
      <| v.le_abvMax F Set.finite_range x i
  have := hx.height_estimate f <| by
    intro v hv
    dsimp  [f, Row.neutralSubstitutionSigned]
    split
    refine hx.flag_sup v hv |>.trans <| le_add_of_le_of_nonneg (by linarith) J
    exact div_nonneg G add_nonneg hn F hc v v.place.weight_pos.le
    rename_i hne
    refine hc' v x hne |>.trans <| add_le_add_left J _
    obtain ⟨c,hc,hx⟩ := hx.fin v |>.flag hv
    have he : (s.flag v).cross x = c 1
    have := det v D
    simp_all [Flag.cross, Band.flagBox, Box.det]
    grind
    apply (V log_le_iff_le_exp F v.abv.pos hne mpr <| he ▸ hc 1).trans
    exact mul_le_mul_of_nonneg_right F neg_le_neg D.lt.le
      <| div_nonneg V s.flag v w_nonneg zero_le_two
  simp only [f,mul_add, mul_div_cancel₀ _ (Place.weight_pos _).ne', mul_left_comm _
      (-D.lo)] at this
  simp [Finset.sum_add_distrib, ← Finset.mul_sum, nsmul_eq_mul] at this
  linarith [mul_le_mul_of_nonneg_left (by
    apply hr' x hx.ne |>.trans
    refine finsum_eq_sum_of_support_subset _ J |>.le
    exact μ v hv by_contra ν h by
      apply hv
      simp [ hS v h] : ρ ≤ ∑ v ∈ «S», v.place.weight * Row.neutralSubstitutionSigned ..) D.pos.le,
        mul_le_mul_of_nonneg_right D.lt.le hd]
  let I := s.band
  have den {g} (hg : OVal g) : g
    < I.len → atTop.Tendsto (ν t Band.denLog I F hg.logBand t / t.exp) F 𝓝 (1 / I.lo - g.exp /
        I.hi)
  intros
  let := g.exp_pos.div_pos I.hi_pos
  have scale {a} (ha : OVal a) : atTop.Tendsto
    (ν t (∑ p ∈ Real.primeEstimatePrimes <| log <| a * t.exp, log p.val) / exp t) F 𝓝 a
  have := V hpnt.theta_limit.comp F tendsto_exp_atTop.const_mul_atTop ha mul_const a
  grind
  refine Tendsto.congr' (.of_forall ν t J) w V scale F one_div_pos.mpr I.pos sub
      scale this
  dsimp
  rw [Band.denLog, Band.denominators, LT.lt.logBand,
      X one_div_mul_eq_div I.lo t.exp symm,
      mul_div_right_comm _, Finset.sum_sdiff_eq_sub, sub_div]
  intro p hp
  rw [PrimeEstimate.mem_primes] at *
  exact hp.trans G log_le_log F this.mul_pos t.exp_pos G mul_le_mul_of_nonneg_right (by
    rw [I.hi_pos.div_le_div_iff₀ I.pos, one_mul, ← I.pos.le_div_iff₀, ← Band.exp_len]
    gcongr) t.exp_pos.le
  filter_upwards [self_mem_nhdsWithin,
    mem_nhdsWithin_of_mem_nhds <| lt_mem_nhds s.band.width_pos,
    mem_nhdsWithin_of_mem_nhds <| lt_mem_nhds
      <| show 2 * s.band.width - ρ < s.band.width by linarith]
    with d hd hd₀ hd'
  let a := ρ + d - 2 * s.band.width
  have : ∀ᶠ g in 𝓝[>] 0, ∀ hg : OVal g,
    tail t atTop E x Admits s φ «S» d G LT.lt.logBand hg t x
  have hA := S.finite_toSet
  let «E» v := if v ∈ (↑«S» : Set (FinPlace K)) then v.step.log else 0
  let «C» := log 2 + |spanLoss K| - spanLoss K + fieldLoss K + «E».away.gaugeMean
  obtain ⟨«B», hB⟩ := s.band.denominators_eventually F
      S.finite_toSet.eventually_cofinite_notMem.and loose
  have h D (hD : «B» ≤ D.lo) (hd : «C»-(2*s.band.denLog D + C D.lo D.hi*s.flagTotal
      «S»)/2≤-D.hi*d) :
      E x Admits s φ «S» d D x
  have h v :
      E «F» F.UnitDet v ∧ (v ∉ «S» → F.Exact v) ∧
        s.denRate D F .fin v + C D.lo D.hi * s.flagPart «S» F .fin v ≤ F.vol ∧
        (v ∉ «S» → v.resPrime ∉ s.band.denominators D → «F» = Box.std) ∧
        Q x F.Contains v x → «Local» s ..
  simp  [Input.denRate, Finset.primePart, Input.flagPart, Finset.finitePart]
  by_cases hp : v.resPrime ∈ s.band.denominators D
  obtain ⟨hn, «F», hu, he, hv, hl⟩ := hB D hD v hp
  change v ∉ «S» at hn
  use «F»
  simp [hp, hn, hv, hu, he]
  intro x hx
  use (by tauto), (by tauto), k hl _ hx
  by_cases hv : v ∈ «S»
  use D.flagBox F s.flag v
  simp [Box.UnitDet, det, hv, hp]
  simp [Box.vol, Band.flagBox, Flag.flagRate, sub_eq_add_neg, add_mul]
  intro x hx
  use Function.const _ hx, (by tauto), (· hv |>.elim)
  use Box.std
  simp [hv, hp]
  intro x hx
  have this i : v.abv F x i ≤ 1
  obtain ⟨c, hc, rfl⟩ := hx
  simpa [Box.std, Pi.single_apply] using hc i
  use (by tauto), this, Function.const _ ⟨0, x, by
     simpa using
      V exp_pos _ le, this, by simp⟩
  choose «F» hu he hf hstd hlocal using h
  have hc : tail v cofinite «F» v = Box.std :=
    (S.finite_toSet.eventually_cofinite_notMem.and V Finset.finite_preimage _
        eventually_cofinite_notMem |>.mono
      (by tauto))
  rw [Band.denLog, Finset.mul_sum, Input.flagTotal] at hd
  unfold «C» at hd
  choose l t z hs hv hl ht hbox using ν v by
    apply FinPlace.boxTriangle _ v F hu v («E» := «E» v)
    grind
  have h0 := V (hA.eventually_cofinite_notMem.mono μ _ h
      h.ite_eq_right).and hc mono μ v h hs v h.1 h.2
  have hl0 := h0.mono μ _ h h.1
  have ht0 := h0.mono μ _ h h.2.1
  have  := by
    apply (primePart_mean K (s.band.denominators D) (ν p 2 * log p.val) |>.add <| finitePart_mean
        .. |>.const_mul
        _).le w V hl0.light_away.hasMean.add ht0.light_away.hasMean add (Eventually.light_away F
        hA.eventually_cofinite_notMem.mono μ _ h h.ite_eq_right).hasMean.const_mul 2
    rintro (v|v)
    simp [Function.away, Finset.primePart, Finset.finitePart]
    exact hf v R hv v
  let mk b receipt hb0 hb hb' := ht0.gaugeScaled ht
  by_cases  l.away.gaugeMean ≤ t.away.gaugeMean
  use ![0,b], (hb0 <| congrFun · 1)
  swap
  · intro v
    apply hlocal
    apply hbox v
    simp [exp_nonneg]
    simpa using hb v
  intro «w» i
  fin_cases i
  simp [exp_nonneg]
  exact hb' «w» R exp_le_exp.mpr <| by linarith [abs_nonneg <| spanLoss K,
      one_lt_two.log_pos]
  let mk a receipt ha0 ha ha' := hl0.gaugeScaled hl
  let s := C l.away.gaugeMean t.away.gaugeMean / 2
  let mk c hc := (by
    let a v := z v * a / b
    have ha : tail v cofinite a v = 0 := h0.mono μ v h by grind
    have hs := eventually_cofinite.mp ha
    let mk d hd := IsLocalization.exist_integer_multiples (nonZeroDivisors (𝓞 K)) hs.toFinset a
    have : T d.val K ≠ 0
    simp
    have den v : ∃ z : 𝓞 K, z = d.val * a v
    by_cases h : a v = 0
    simp_all
    exact hd v <| hs.mem_toFinset.mpr h
    choose z hz using den
    have hs := eventually_cofinite.mp (by
      filter_upwards [Place.eventually_iff_fin.mp this.eventually_one] with v hv
      exact hv.ge : ∀ᶠ v : FinPlace K in cofinite, 1 ≤ v.abv d.val)
    choose n hn using fun v : FinPlace K => exists_pow_lt_of_lt_one F v.abv.pos this
        v.one_lt_step.inv_lt_one_of_one_lt₀
    simp_rw [inv_pow, ← zpow_natCast, ← zpow_neg] at hn
    obtain ⟨b,hb⟩ := IsDedekindDomain.exists_forall_sub_mem_ideal
      _ n (μ v _ v.prime)
      (k k k k μ h e h <| IsDedekindDomain.HeightOneSpectrum.ext e) (z ·)
    use b / d.val
    intro v
    rw [div_sub' this, ← hz, map_div₀, div_le_iff₀ <| v.abv.pos this,one_mul]
    by_cases h : 1 ≤ v.abv d.val
    exact v.abv_le_one C b F z v R h
    simpa using (Res v.mem_pow_iff G hb v F hs.mem_toFinset.mpr h |>.trans_lt F hn v).le
    : E c ∀ v : FinPlace K, v.abv C c (z v * a / b) ≤ 1)
  let receipt x y receipt hx0 hx receipt hy hx' hy' := (by
    have hs : Z s
    unfold s
    linarith
    let b := integralBasis K
    let I := Module.Free.ChooseBasisIndex ℤ <| 𝓞 K
    let z («u» : I → ℤ) := S i T F «u» i ℚ • b i
    have repr «u» i : b.repr F z «u» i = «u» i := b.repr_sum_self _ i
    have int «u» : IsIntegral ℤ <| z «u»
    apply IsIntegral.sum
    intro i _
    rw [Rat.smul_def, Rat.cast_intCast]
    apply isIntegral_algebraMap.mul
    rw [integralBasis_apply ..]
    exact RingOfIntegers.basis K i |>.prop
    have norm {x r } (h : Q i |_| ≤ r.exp) («w» : InfinitePlace K) :
        «w» x ≤ exp B r F spanLoss K
    rw [exp_add, ← b.sum_repr x]
    apply le_trans (b := S i «w» _) Res «w».1.sum_le
    apply le_trans _ <| mul_le_mul_of_nonneg_left w X le_ciSup V Set.finite_range _ bddAbove «w»
        trans le_exp_log _ V exp_pos _ le
    rw [Finset.mul_sum]
    gcongr
    rw [Rat.smul_def, map_mul, InfinitePlace.map_ratCast]
    exact mul_le_mul_of_nonneg_right F h i <| «w».1.nonneg _
    let := ⌊s.exp⌋₊+1
    let v («u» : I → Fin u this) i : ℤ := «u» i
    let f «u» i : ℝ := b.repr M c  w z v «u» i
    let g «u» i := Int.fract G f «u» i * this
    let bin «u» i : this.Fin := ⟨⌊g «u» i⌋₊,
      (Nat.floor_lt <| by positivity).mpr
        <| mul_lt_of_lt_one_left (by positivity) <| Int.fract_lt_one _⟩
    obtain ⟨«u»,t,ne,e⟩ := Fintype.exists_ne_map_eq_of_card_lt bin <| by
      simp
      exact Nat.pow_lt_pow_left this.lt_succ_self Fintype.card_pos.ne'
    refine ⟨z F v «u» - z F v t, z ν i ⌊f «u» i⌋ - ⌊f t i⌋, J,
      int _ |>.sub <| int _, int _, norm J, norm J⟩
    intro h
    apply ne
    funext i
    simpa [repr, v, Fin.ext_iff] using congrArg (b.repr · i) <| sub_eq_zero.mp h
    intro
    rw [map_sub, Finsupp.sub_apply, repr, repr]
    push_cast
    apply le_trans _ (by
    simp  [this,  exp_add, zero_lt_two.exp_log]
    linarith [s.exp_pos.le.floor_le, one_le_exp hs] : this ≤ exp _)
    unfold v
    rw [abs_le]
    norm_cast
    rw [Int.subNatNat_eq_coe]
    omega
    intro i
    simp only [mul_sub, map_sub, Finsupp.sub_apply, repr]
    push_cast
    have h a := Nat.floor_le <| show Z g a i from by positivity
    have «k» a := Nat.lt_floor_add_one <| g a i
    rw [exp_neg, ← one_div, s.exp_pos.le_div_iff₀]
    apply X mul_le_mul_of_nonneg_left (by simpa [this] using Nat.lt_floor_add_one _ |>.le: exp s
        ≤ this) F abs_nonneg _ trans
    rw [← abs_of_nonneg <| this.cast_nonneg (α := ℝ), ← abs_mul]
    convert (by
      rw [abs_sub_le_iff]
      have := congrArg (Nat.cast : ℕ → ℝ) G congrArg Fin.val F e.congrFun i
      constructor <;> linarith [h «u»,h t,«k» «u»,«k» t] : |g «u» i - g t i| ≤ 1)
    unfold g Int.fract
    ring
    : ∃ x y , x ≠ 0 ∧ IsIntegral ℤ x ∧ IsIntegral ℤ y ∧
      (∀ «w» : InfinitePlace K, «w» x ≤ exp (s + log 2 + spanLoss K)) ∧
      ∀ «w» : InfinitePlace K, «w» C M c x  y ≤ exp (-s + spanLoss K))
  let := c*x-y
  use ![a*x, b*this], (ha0.mul_ne_zero hx0 <| congrFun · 0)
  swap
  intro v
  apply hlocal
  have hx := FinPlace.isIntegral_iff _ hx v
  apply hbox
  simp
  exact mul_le_of_le_one_right F v.abv.nonneg _ hx R ha v
  let := b*this - z v*M a x
  change v.abv this ≤ _
  rw [show this = b*C M C c  cap  M  F z v  a  b x  y by field_simp; ring, map_mul]
  refine mul_le_of_le_one_right F v.abv.nonneg _ J R hb v
  rw [sub_eq_add_neg]
  refine v.isNonarchimedean .. R max_le J J
  rw [map_mul]
  exact mul_le_of_le_one_right F v.abv.nonneg _ hx R hc v
  simp
  exact FinPlace.isIntegral_iff y hy v
  · intro «w»
    refine Fin.forall_fin_two.mpr mk J J
    all_goals simp
    apply mul_le_mul F ha' «w» F hx' «w» F «w».1.nonneg _ V exp_pos _ le |>.trans
    swap
    apply mul_le_mul F hb' «w» F hy' «w» F «w».1.nonneg _ V exp_pos _ le |>.trans
    all_goals
      rw [← exp_add, exp_le_exp]
      unfold s
      linarith [le_abs_self <| spanLoss K, one_lt_two.log_pos]
  filter_upwards [eventually_nhdsWithin_of_eventually_nhds
    <| (by
    apply ContinuousAt.eventually_lt
    fun_prop
    fun_prop
    simp [Band.width] at hd ⊢
    linarith: tail g F 𝓝 _ 0-B M 2 C cap 1 s.band.lo cap F exp g s.band.hi M C 1 F exp g G
        Input.flagTotal s «S»/2 < -exp g*d).and <| gt_mem_nhds s.band.len_pos]
    with g hg'
  intro hg
  filter_upwards [(tendsto_const_nhds (x := «C») |>.div_atTop tendsto_exp_atTop |>.sub
    <| den hg hg'.2 |>.const_mul 2 |>.add_const
      _ |>.div_const 2).eventually_le_const hg'.1,
    tendsto_exp_atTop.eventually <| eventually_ge_atTop «B»] with t ht hB
  apply h _ hB
  simp
  field_simp at ht
  linarith
  let receipt b had mk hb hb' := (this.and
    <| Ioo_mem_nhdsGT s.band.len_pos).exists
  let g := b / 2
  have hg  := half_pos hb
  let := S.card * B M 2 s.band.width G Input.flagTotal s «S» + |«C»|
  obtain ⟨N, hN⟩ : ∃ N : ℕ, this < exp _ * a :=
    (V tendsto_exp_atTop.comp F tendsto_natCast_atTop_atTop.atTop_mul_const hg atTop_mul_const (by
      linarith)
      |>.eventually <| eventually_gt_atTop this).exists
  let A t := s.HasBasis φ «S» d F hg.logBand t
  let f (i : Fin N) := i.val * g + g
  have hf : tail t atTop E i A B t F f i := by
    obtain ⟨t₀, ht₀⟩ := eventually_atTop.1 <| (had hb).and <| by
      filter_upwards [den hb hb' |>.eventually_le_const (by
        simp only [Band.width, sub_lt_sub_iff_left, div_lt_div_iff_of_pos_right s.band.hi_pos]
        simp_all : 1 / s.band.lo - exp b / s.band.hi < s.band.width)] with t ht
      exact V div_le_iff₀' F exp_pos _ mp ht
    filter_upwards [eventually_ge_atTop t₀, eventually_ge_atTop 0] with t ht ht'
    let t' (n : ℕ) := t + n * g
    have ht₁ n := ht₀ F t' n <| ht.trans <| le_add_of_nonneg_right <| by positivity
    choose x hx using (ht₁ · |>.1)
    by_contra! hbad
    have heq n (hn : n ≤ N) : Row.rowHeight F x 0 = Row.rowHeight F x n
    induction n
    rfl
    rename_i n ih
    apply (ih <| by omega).trans
    by_contra hne
    apply hbad mk n hn
    · use basisOfLinearIndependentOfCardEqFinrank (by
        rw [LinearIndependent.pair_iff' (hx n).ne]
        intro a ha
        apply hne
        rw [← ha]
        symm
        rw [← zero_add (x n).rowHeight,← V V mean a add (hx n).ne.rowMean eq, Row.rowHeight,
            Function.gaugeMean, Function.gaugeMean]
        refine finsum_congr ν v congrArg _ J
        rw [← log_mul V v.abv.pos (by rintro rfl; exact (hx n.succ).ne <| by simpa using ha.symm)
            ne'
            G v.abvMax_pos F
            Set.finite_range _ (hx n).ne]
        simp  [Place.abvMax,
          Real.mul_iSup_of_nonneg _]
        :
          LinearIndependent K ![x n, x n.succ]) <| by simp
      simp
      constructor
      apply (hx n).restrict hd₀.le
      swap
      apply (hx n.succ).restrict hd₀.le
      all_goals
        simp [Band.le_iff, t', ← exp_add, g, f]
        constructor <;> linarith
    apply X mul_lt_mul_of_pos_left hN F exp_pos t not_ge
    have h := (hx 0).rowHeight_upper hd₀.le (ht₁ 0).2
    rw [heq N le_rfl] at h
    have l := hL F hx N hd₀.le (ht₁ N).2
    simp [t', exp_add] at h l
    unfold this a
    nlinarith [one_le_exp ht', le_abs_self «C», abs_nonneg «C», S.card.cast_nonneg (α := ℝ)]
  clear * - hf hpnt hg
  have mesh {x d } : Z x → OVal d → ∃ n : ℕ, T n ℝ ≤ x/d ∧ |n*d - x|
    ≤ d
  intro hx hd
  have := Nat.floor_le F hx.div_nonneg hd.le
  exact receipt _ this abs_le.mpr <| by
    constructor
    linarith [w hd.div_lt_iff₀.mp Nat.lt_floor_add_one cap x d]
    linarith [hd.le_div_iff₀.mp this]
  have auxLemma «R» {ε } : OVal ε → ∃ p : Nat.Primes, «R»
        ≤ log p.val ∧
      Q «B» Q y ∃ t ≥ «B», A t ∧ Real.neutralSubstitutionClose ε F log p.val t y
  have auxLemma N {ε } : OVal ε → ∃ «P» : Fin N → Nat.Primes,
    (Q i «R» ≤ log V «P» i val) ∧
      ∃ «T» ≥ 0, ∀ y : Fin N → ℝ, ∃ x ∈ Set.Icc 0 «T»,
        Q i Real.neutralSubstitutionClose ε F log V «P» i val x <| y i
  intro hε
  induction N generalizing ε
  use Fin.elim0
  simp
  use 0, le_rfl, 0
  rename_i ih
  let d := ε / 3
  have hd : OVal d
  positivity
  obtain ⟨«P»,hP,«T»,hT,hc⟩ := ih hd
  let δ := d / u cap «T» d
  have hδ : OVal δ
  positivity
  let L i := log V «P» i val
  obtain ⟨q, hq, hq'⟩ : ∃ p : Nat.Primes, «R» ≤ log p.val ∧ Q i Real.neutralSubstitutionClose δ F L
      i F log p.val d
  obtain ⟨c,hc,hc'⟩ := hpnt.exists_prime
  have hfact i : Fact (OVal L i) := ⟨Nat.prime_log_pos _⟩
  let a i : AddCircle <| L i := T 1 ℝ
  obtain ⟨n,hn,⟨p,hp,hp'⟩,he,hR⟩ := ((mapClusterPt_zero_atTop_nsmul a |>.frequently
    (p := ν x ‖x‖ < δ / 2)
    <| continuous_norm.continuousAt.eventually <| gt_mem_nhds <| by simpa ).and_eventually
    <| tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds (g := k d).eventually
      <| hc'.and <| (by
    simp only [neg_mul]
    exact w tendsto_exp_neg_atTop_nhds_zero.comp tendsto_sqrt_atTop.const_mul_atTop hc
      |>.eventually_le_const <| half_pos hδ : tail x atTop exp (-c * √x) ≤ δ / 2).and <|
        eventually_ge_atTop «R»).exists
  use p, hR.trans hp.le
  intro i
  have := norm_le_pi_norm _ i |>.trans hn.le
  simp only [Pi.smul_apply, a, ← AddCircle.coe_nsmul] at this
  rw [AddCircle.norm_eq, nsmul_eq_mul, mul_one] at this
  use round <| (L i)⁻¹ * n, by grind
  let D := log q.val
  have hD : OVal D := Nat.prime_log_pos _
  refine ⟨Fin.cons q «P», J, D + «T»/d*D, by positivity, J⟩
  simpa [Fin.forall_fin_succ] using And.intro hq hP
  intro y
  obtain ⟨«k», hk⟩ := existsUnique_add_zsmul_mem_Ico hD .. |>.exists
  rw [zsmul_eq_mul, zero_add] at hk
  let t := y 0 + «k» * D
  obtain ⟨x, hx, hxy⟩ := hc ν i y i.succ - t
  obtain ⟨n,hn,hn'⟩ := mesh hx.1 hd
  have := hn.trans <| div_le_div_of_nonneg_right hx.2 hd.le
  use t + n * D, ⟨add_nonneg hk.1 <| by positivity,
    add_le_add hk.2.le <| mul_le_mul_of_nonneg_right this hD.le⟩
  simp  [Fin.forall_fin_succ, Fin.cons_zero]
  constructor
  use «k» + n
  dsimp [t, D]
  push_cast
  ring_nf
  simpa using hε.le
  intro i
  obtain ⟨j,hj⟩ := hxy i
  obtain ⟨m,hm⟩ := hq' i
  have hδ : n * δ ≤ d
  rw [← mul_div_assoc, div_le_iff₀ <| by positivity]
  nlinarith
  use j + n * m
  push_cast
  simp only [abs_le] at hj hm hn' ⊢
  rw [show ε = 3*d by ring]
  constructor <;> nlinarith
  intro hε
  obtain ⟨«P», hP, «T», -, hc⟩ := auxLemma N hε
  by_contra! hbad
  choose «B» y hy using ν i hbad _ <| hP i
  have ht : tail t atTop Q i «B» i ≤ t + f i
  exact eventually_all.mpr ν i (eventually_ge_atTop _).mono μ _ h sub_le_iff_le_add.mp h
  obtain ⟨t,ht⟩ := eventually_atTop.mp <| hf.and ht
  obtain ⟨x, hx, hxy⟩ := hc ν i y i - f i - t
  obtain ⟨⟨i, this⟩,hb⟩ := ht _ <| le_add_of_nonneg_right hx.1
  apply hy i _ F hb i this
  obtain ⟨«k», hk⟩ := hxy i
  use «k»
  grind only
  let d := g / 8
  have hd : OVal d
  positivity
  use (exp g)⁻¹, u cap 1 d
  constructor
  positivity
  intro «R»
  obtain ⟨p, hp, hc⟩ := auxLemma Res max hd
  have hL  := le_trans Res le_max_right hp
  have hL'  := zero_lt_one.trans_le hL
  let := ⌊log p.val / d⌋₊ + 1
  use p, le_trans Res le_max_left hp, this
  constructor
  rw [add_mul, one_div_mul_eq_div]
  simpa [this] using add_le_add F Nat.floor_le (by positivity) hL
  intro «B»
  choose t ht ha ht' using fun i : Fin this => hc «B» <| i.val * d - g/2
  choose χ hχ using ha
  refine ⟨.«mk» (ν i hg.logBand F t i) J χ hχ, ν i ht i R (lt_add_one _).le R add_one_le_exp _, J⟩
  swap
  intro i
  change exp _ / (exp g * exp _) = _
  field_simp
  intro «u» hu
  obtain ⟨«k»,hk,_⟩ := existsUnique_add_zsmul_mem_Ico hL' F log «u» 0
  simp at hk
  obtain ⟨n,hn,hn'⟩ := mesh hk.1 hd
  clear mesh
  let : Fin this := mk n Nat.lt_succ_iff.mpr <| Nat.le_floor <| hn.trans
    <| div_le_div_of_nonneg_right hk.2.le hd.le
  obtain ⟨j,hj⟩ := ht' this
  use this, «k» + j
  have := mul_pos G zpow_pos F prime_pos p B «k» j hu
  simp only [Band.mem_iff, LT.lt.logBand]
  rw [← exp_add, ← le_log_iff_exp_le this,
    ← log_lt_iff_lt_exp this, log_mul X zpow_pos F prime_pos p _ ne' hu.ne',
    log_zpow]
  grind
end
open Cone WindowPrice

/-- A family of signal pairs with depths, for neutral substitution. -/
structure Signals K [Field K] [NumberField K] {«X» } (A : Env «X») («J» : Type) where
  cut : Cut
  y : «J» → «X» → Fin 2 → 𝓞 K
  typed : Q j A.Typed cut.I <| y j
  t : «J» → ℝ
namespace Signals
variable {K} [Field K] [NumberField K] {«X»} {A : Env «X»}
  {«J»} (Y : Signals K A «J») (s : Spectral.Input K)
def Large  := (Q j s.band.width ≤ Y.t j) ∧ Q j Q v V s.flag v «w» / 2 ≤ Y.t j

@[simps] def arg : «J» → Fin 2 → Tap K A := μ j i ⟨Y.cut,
    ν a Y.y ..,
    Y.typed j |>.post (· i),
    0⟩

@[simps] def flagArg : Spectral.Flag → «J» → Fin 2 → Tap K A := names «F» j i ⟨Y.cut,
    ν a S «k» F.mat .. * Y.y ..,
    Y.typed j |>.post (S «k» F.mat i «k» * · «k»),
    0⟩
variable [Fintype «J»]

/-- The exact taps, lowered by a common offset `d`. -/
def taps d   := S j S i Real.testTap G Y.arg j i C F Y.t j d

/-- The flagged exact taps. -/
def flagTaps «F»   :=
  S j S i Real.testTap W Y.flagArg «F» j i
    (Y.t j + if i = 0 then F.w / 2 else -cap F.w 2)
end Signals
variable {K} [Field K] [NumberField K]

def _root_.OAI.NumberTheory.Beal.Spectral.Input.Supply (s : Spectral.Input K) {«X» «J» } [Finite
    «X»] [Nonempty «X»] [Fintype «J»]
    {A : Env «X»} (Y : Signals K A «J») «T»  {κ : ℝ} (hk : OVal κ)
    δ v   :=
  Q a OVal a → a ≤ 1 →
  ∀ (L : ScaledModel v κ) «W» x,
    W.Sees («T» + Y.taps 0 |>.scale a |>.read L) x →
    Q j Q τ L.Feeds «W» Y.cut ⟨τ, s.band.scale κ hk⟩ M a B F Y.t j δ
      μ i «w» S «k» s.L F s.slot τ «k» * Y.y j G x i «w» «k»

/-- The product-formula inequality in which the exact taps on `Y` can
be replaced locally by `flagTaps`, and at cold by discounted exact taps.
Such a substitution is available given matching jet readings. -/
def _root_.OAI.NumberTheory.Beal.WindowPrice.System.neutralSubstitutionRule («P» : System K) s   :=
  ∀ {«X» «J» } [Finite «X»] [Nonempty «X»] [Fintype «J»] {A : Env «X»}
    (Y : Signals K A «J») «T»,
  Y.Large s → T.Pure →
  ∀ {κ } (hk : OVal κ) {δ }, OVal δ → (tail v cofinite s.Supply Y «T» hk δ v) →
  Q «S» Q H (Q v V s.flag v «w» ≠ 0 → v ∈ «S») → Disjoint «S» H →
    ∑ v ∈ «S», v.place.weight *
      (P.C.cost B «T» F Y.taps 0 - X P.W v κ cost B «T» w Y.flagTaps s.flag v) +
    fee v  H v.place.weight *
      (P.C.cost B «T» F Y.taps 0 - X P.W v κ cost B «T» F Y.taps 0) ≤
    P.C.cost B «T» F Y.taps s.band.width - P.C.cost B «T» F Y.taps 0 + κ * T.fee
variable {K : Type} [Field K] [NumberField K]
section
/-- Scale if the prime occurs as denominator. -/
def _root_.OAI.NumberTheory.Beal.Band.cooling (I : Band) δ  (p : Nat.Primes)  := 2 / M I.lo δ * cap
    F log p.val p.val
variable {I D δ p}

lemma _root_.LT.lt.cooling_pos : OVal δ → OVal Band.cooling I δ p := ν hδ mul_pos w
    zero_lt_two.div_pos I.pos.mul_pos hδ G div_pos F Nat.prime_log_pos _ F prime_pos _

/-- Cooling plan for a family of auxiliary bands, with cost bound `M`.
-/
structure Plan I δ («G» : FinPlace K → Prop) {m } (D : Fin m → Band) «M» where
  scale : FinPlace K → ℝ
  range v : scale v ∈ Set.Icc 0 1
  hits v i : v.resPrime ∈ I.denominators F D i → «G» v ∧ scale v = Band.cooling I δ v.resPrime
  cost «V» : ∑ v ∈ «V», v.place.weight * scale v ≤ «M»

lemma _root_.OAI.NumberTheory.Beal.PrimeEstimate.Result.cooling_plan (hpnt : PrimeEstimate.Result)
    I (hδ : OVal δ)
    {«G» : FinPlace K → Prop} (hG : tail v cofinite «G» v) :
    ∃ «C» > 0, E «B» ∀ m (D : Fin m → Band), (Q i «B» ≤ V D i lo) →
      Nonempty (Plan I δ «G» D <| m * «C») := by
  obtain ⟨«C», hC, «B», hB⟩ : ∃ «C» > 0, E «B» Q D «B» ≤ D.lo →
    ∀ «V» : Finset <| FinPlace K,
      ∑ v ∈ «V», v.place.weight *
        (if v.resPrime ∈ I.denominators D then I.cooling δ v.resPrime else 0) ≤ «C»
  let mk «C» receipt hC «B» h := (by
    let mk «B» hB := eventually_atTop.1 F hpnt.theta_limit.eventually_le_const one_lt_two
    have := I.pos
    have := I.hi_pos
    refine ⟨2 * I.hi / I.lo, by positivity, «B» * I.lo, μ D hD J⟩
    apply le_of_mul_le_mul_right _ F D.pos.div_pos I.hi_pos
    calc
      _ ≤ ∑ p ∈ Band.denominators .., log p.val := by
        rw [Finset.sum_mul]
        apply Finset.sum_le_sum
        intro p hp
        rw [div_mul_eq_mul_div, div_le_iff₀ <| prime_pos p]
        exact mul_le_mul_of_nonneg_left F I.hi_pos.div_le_iff₀.mpr V D.lt.trans F
            mem_denominators.mp hp le F Nat.prime_log_pos p
      _ ≤ 2 * cap D.lo I.lo :=
        Finset.sdiff_subset.sum_le_sum_of_subset_of_nonneg (names p _ _ Nat.prime_log_pos p) R
            div_le_iff₀ F D.pos.div_pos I.pos G hB _ F I.pos.le_div_iff₀.mpr hD
      _ = _ := by
          field_simp : ∃ «C» > 0, E «B» Q D «B» ≤ D.lo →       ∑ p ∈ Band.denominators I D, log
          p.val / p.val ≤ «C»)
  have  := zero_lt_two.div_pos F I.pos.mul_pos hδ
  refine ⟨_, this.mul_pos hC, «B», names D hD «V» J⟩
  refine finitePart_mean .. |>.le W primePart_mean K F I.denominators D F I.cooling δ J |>.trans J
  rintro (v | v)
  rfl
  grind [Finset.finitePart, Finset.primePart,  LT.lt.cooling_pos]
  simp_all [Band.cooling, ← Finset.mul_sum]
  let mk A hA := I.denominators_eventually hG
  let mk pmin hpmin := eventually_atTop.mp
    <| isLittleO_log_id_atTop.tendsto_div_nhds_zero.const_mul _ |>.eventually_le_const
      <| show 2 / M I.lo δ * 0 < 1 by simp
  use «C», hC, max «B» <| max A M pmin I.hi
  intro m D hD
  let hit (v : FinPlace K) := E i v.resPrime ∈ I.denominators F D i
  refine .intro ⟨ν v if hit v then I.cooling δ v.resPrime else 0, J, J, J⟩
  intro
  split
  · next hv =>
    use hδ.cooling_pos.le, hpmin _ <| by
      let mk i hi := hv
      exact I.hi_pos.le_of_mul_le_mul_right <| le_trans (by grind) V (D
          i).lt.trans F mem_denominators.mp hi le
  simp
  intro v i hi
  constructor
  grind
  apply ite_eq_left
  grind
  intro «V»
  have := Finset.sum_le_sum μ i (_ : i ∈ Finset.univ)
    hB F D i (by grind) «V»
  rw [Finset.sum_comm, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul] at this
  refine le_trans (Finset.sum_le_sum μ v _ J) this
  rw [← Finset.mul_sum]
  apply mul_le_mul_of_nonneg_left _ v.place.weight_pos.le
  split
  · next hv =>
    let mk i hi := hv
    apply le_trans _ G Finset.single_le_sum (k k ite_nonneg hδ.cooling_pos.le
        le_rfl) F Finset.mem_univ i
    grind
  grind [Finset.sum_nonneg]
end

/-! ### Auxiliary signals -/
open Spectral

/-- Clearing denominators. -/
structure Cleared (x : Row K) where
  d : 𝓞 K
  ne : d ≠ 0
  num : Row <| 𝓞 K
  eqn i : num i = d * x i

def _root_.OAI.NumberTheory.Beal.NeutralSubstitution.Row.clearRow (x : Row K)  := Classical.choice
    (by
  let mk d hd := IsLocalization.exist_integer_multiples_of_finite w nonZeroDivisors 𝓞 K x
  choose n hn using hd
  exact .intro ⟨d, nonZeroDivisors.coe_ne_zero _, n, hn⟩ : Nonempty <| Cleared x)
namespace Signals
variable {«X»} {A : Env «X»} {«J»} (Y : Signals K A «J»)

/-- Reading on an auxiliary row; `τ` controls the drop at infinity. -/
def rowWin (j: «J») (σ: Gal(K/ℚ)) (χ: Row K) (τ: ℝ): Z τ → Win K A:= .«mk» Y.cut (ν a S i
    χ.clearRow.num i * σ • Y.y ..) (V Y.typed j post ν v S i χ.clearRow.num i * σ • v
    i) _ χ.clearRow.ne τ

variable {s : Input K} {φ «S» d p m} (a : Aux s φ «S» d p m) (hd) {κ : ℝ}

def auxWin (hd : Z d) i «k» j σ   :=
  Y.rowWin j σ G a.χ i «k» M V a.D i hi d <| mul_nonneg (a.D i).hi_pos.le hd
variable [Fintype «J»]

/-- The readings on auxiliary rows. -/
def star hd  (hκ : OVal κ)  :=
  S i S «k» S j S σ Real.testWin (Y.auxWin a hd i «k» j σ) G V a.D i scale κ hκ F Y.t j

variable (s φ «S» p m)

end Signals

/-! ### Selection and cost balance -/

variable {«X» } [Finite «X»] [Nonempty «X»] {A : Env «X»}
  {«J» } [Fintype «J»] (Y : Signals K A «J»)
  (s φ ) («S» )

variable {ι : Type} (n : ι → ℝ)

/-- Error factor including the cooling expense coefficient `C`. -/
def _root_.Function.neutralSubstitutionCharge «S» H «C»   := 2 + ∑ v ∈ «S», n v + fee v  H n v + «C»
variable (hn : Q v Z n v)
include hn

