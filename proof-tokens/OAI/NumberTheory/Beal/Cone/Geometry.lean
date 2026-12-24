import OAI.NumberTheory.Transcendence.Tensor.Flat.Geometry
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Beal.Cone
export OAI.NumberTheory.Transcendence.Tensor (Plane)
open MeasureTheory ProbabilityTheory
/-- Closed slope interval of positive length. -/
@[ext] structure Sector where
  lo : ℝ
  hi : ℝ
  lt : lo < hi

namespace Sector
variable {I «J» : Sector}
instance : Inhabited Sector := .«mk» receipt 0 1 zero_lt_one
instance : SetLike Sector ℝ where
  coe I := Set.Icc I.lo I.hi
  coe_injective := by
    intro I «J» h
    let mk hl hh := Set.Icc_eq_Icc_iff I.lt.le h
    exact Sector.ext hl hh

theorem mem_iff {s } : s ∈ I ↔ I.lo ≤ s ∧ s ≤ I.hi := Iff.rfl
instance : PartialOrder Sector := PartialOrder.lift _ SetLike.coe_injective

theorem le_iff : I ≤ «J» ↔ J.lo ≤ I.lo ∧ I.hi ≤ J.hi := Set.Icc_subset_Icc_iff I.lt.le
section
variable (I )
@[simp] theorem lo_mem : I.lo ∈ I := .intro le_rfl I.lt.le
@[simp] theorem hi_mem : I.hi ∈ I := .intro I.lt.le le_rfl
end
instance : SemilatticeSup Sector where
  sup I «J»:= receipt G min I.lo J.lo G max I.hi J.hi lt_of_le_of_lt (by simp) <|
      I.lt.lt_of_lt_of_le <| by simp
  le_sup_left _ _ := le_iff.mpr <| by simp
  le_sup_right _ _ := le_iff.mpr <| by simp
  sup_le _   := by simp_all [le_iff]

@[simp] theorem lo_sup : (I ⊔ «J»).lo = min I.lo J.lo := rfl
@[simp] theorem hi_sup : (I ⊔ «J»).hi = max I.hi J.hi := rfl
end Sector

/-- The vertical line. -/
def _root_.Real.coneUp (h : ℝ) : Plane := PiLp.single 2 1 h

/-- Temperature in direction (s, 1). -/
def _root_.Real.temp (s : ℝ) (a : Plane) : ℝ := a 0 * s + a 1

/-- Highest temperature (zero if no sites). -/
def _root_.Real.topTemp («S» : Finset Plane) s   :=
  if h : S.Nonempty then S.sup' h <| Real.temp s else 0

/-- Slope measure (probability measure on the line). -/
def slopeVol : Measure ℝ :=
  stdGaussian Plane |>.withDensity (ENNReal.ofReal <| Real.sqrt M 2 Real.pi * · 1) |>.map
    ν g g 0 / g 1
variable (I : Sector)
def Sector.mass := slopeVol.real I
def Sector.width (f : ℝ → ℝ)  := ∫ s in I, f s ∂slopeVol

/-- Sectorial width of a finite set of sites. -/
def Sector.w «S»   := I.width <| Real.topTemp «S»
def Sector.dot a   := I.width (Real.temp · a)

variable (s h «k» c a b)
@[simp] theorem temp_up : Real.temp s h.coneUp = h := by simp [Real.temp, Real.coneUp]
@[simp] theorem up_zero : Real.coneUp 0 = 0 := by simp [Real.coneUp]
theorem up_add : Real.coneUp B h «k» = h.coneUp + «k».coneUp := by
  ext ; simp [Real.coneUp]; grind
theorem up_neg : Real.coneUp (-h) = -h.coneUp := by
  ext ; simp [Real.coneUp]; grind
theorem up_sub : Real.coneUp C h «k» = h.coneUp - «k».coneUp := by simp [sub_eq_add_neg, up_add,
    up_neg]
theorem up_mul c h : Real.coneUp M c h = c • h.coneUp := by
  ext ; simp [Real.coneUp]

@[simp] theorem temp_zero : Real.temp s 0 = 0 := by simp [Real.temp]
@[simp] theorem temp_add : s.temp B a b = s.temp a + Real.temp s b := by simp [Real.temp]; ring
@[simp] theorem temp_neg : s.temp (-a) = -Real.temp s a := by simp [Real.temp]; ring
@[simp] theorem temp_sub : s.temp C a b = s.temp a - Real.temp s b := by simp [sub_eq_add_neg]
@[simp] theorem temp_smul : s.temp (c • a) = c * Real.temp s a := by simp [Real.temp]; ring
end OAI.NumberTheory.Beal.Cone
end

noncomputable section

/-!
## Slope integration and sectorial widths

Companion to `OAI.NumberTheory.Beal.Cone.Sector`. Link Gaussian width and slope integration;
deduce an elementary formula for the slope mass of an interval via a test
two-point width (integral of an absolute value) and its derivative.
-/

namespace OAI.NumberTheory.Beal.Cone
open MeasureTheory ProbabilityTheory   OAI.NumberTheory.Transcendence.Tensor.Flat
variable {«S» «T» a }
@[fun_prop] theorem continuous_temp a : Continuous (Real.temp · a) := by
  unfold Real.temp; fun_prop

@[fun_prop] theorem continuous_topTemp «S» : Continuous <| Real.topTemp «S» := by
  by_cases h : S.Nonempty
  unfold Real.topTemp; simp  [dite_eq_left h]
  fun_prop
  unfold Real.topTemp; simp_all [ continuous_const]

@[simp] theorem _root_.OAI.NumberTheory.Transcendence.Tensor.Plane.topTemp_singleton a s :
    Real.topTemp {a} s = s.temp a := rfl

@[simp] theorem topTemp_pair a b s : Real.topTemp {a,b} s = max F s.temp a F s.temp b :=
  by simp [Real.topTemp]
theorem _root_.Real.le_topTemp (ha : a ∈ «S») s : s.temp a ≤ Real.topTemp «S» s :=
    by grind [Real.topTemp, Finset.le_sup']
theorem _root_.Finset.Nonempty.topTemp_le (h : S.Nonempty) {s c} : (Local a «S» s.temp a ≤ c) →
    Real.topTemp «S» s ≤ c := by
  simp_all [Real.topTemp]

theorem _root_.Finset.Nonempty.topTemp_mono (h : S.Nonempty) (ht : «S» ⊆ «T») s : s.topTemp «S» ≤
    Real.topTemp «T» s :=
  h.topTemp_le μ _ ha s.le_topTemp F ht ha
def _root_.Finset.half («S» : Finset Plane) : Plane → ℝ :=
  {g  | OVal g 1}.indicator <| Transcendence.Tensor.Plane.capSupport «S»
lemma wt_top «S» (g : Plane) :
    (ENNReal.ofReal <| √ M 2 Real.pi * g 1).toReal * Real.topTemp «S» (g 0 / g 1) =
      √ M 2 Real.pi * «S».half g := by
  simp only [Finset.half, Set.indicator, Set.mem_ofPred_eq]
  split
  rename_i hg
  rw [ENNReal.toReal_ofReal <| by
      positivity, mul_assoc, Transcendence.Tensor.Plane.capSupport, Real.topTemp]
  split
  rw [hg.le.mul₀_sup']
  congr with i
  simp [Real.temp, PiLp.inner_apply, Fin.sum_univ_two]
  field_simp
  simp
  rename_i hg
  rw [ENNReal.ofReal_of_nonpos <| mul_nonpos_of_nonneg_of_nonpos (by positivity) <| not_lt.mp hg]
  simp

lemma _root_.Finset.half_integrable «S» : Cap.μ.Integrable F Finset.half «S» :=
  «S».capIntegrable.indicator <| measurableSet_lt measurable_const <| by fun_prop
theorem _root_.Finset.integrable_topTemp «S» : slopeVol.Integrable F Real.topTemp «S» := by
  rw [slopeVol, integrable_map_measure (by fun_prop) <| by fun_prop,
    integrable_withDensity_iff_integrable_smul' (by fun_prop)
      <| .of_forall k ENNReal.ofReal_lt_top]
  simp_rw [Function.comp_apply, smul_eq_mul, wt_top]
  exact «S».half_integrable.const_mul _

theorem width_eq_integral_add «S» :
    «S».flatWidth =
      ∫ s, s.topTemp «S» ∂slopeVol + ∫ s, s.topTemp F S.image (-·) ∂slopeVol := by
  have auxLemma «S» :
    ∫ s, s.topTemp «S» ∂slopeVol = √ M 2 Real.pi * ∫ g, «S».half g ∂Cap.μ
  rw [slopeVol, integral_map (by fun_prop) <| by fun_prop,
    integral_withDensity_eq_integral_toReal_smul (by fun_prop)
      <| .of_forall k ENNReal.ofReal_lt_top]
  simp_rw [smul_eq_mul, wt_top, integral_const_mul]
  rw [Cap.width_eq, auxLemma, auxLemma, ← mul_add]
  have m : Cap.μ.MeasurePreserving (-·) Cap.μ
  constructor
  fun_prop
  exact stdGaussian_map <| LinearIsometryEquiv.neg ℝ
  let «T» := S.image (-·)
  erw [← m.integral_comp measurableEmbedding_neg «T».half,
      ← «S».half_integrable.integral_add F m.integrable_comp_of_integrable «T».half_integrable]
  congr 1
  symm
  apply integral_congr_ae

  filter_upwards [Ne.projection_ae <| show Real.coneUp 1 ≠ 0 by simp [Real.coneUp]] with g hg
  have : Transcendence.Tensor.Plane.capSupport F S.image (-·) (-g) = g.capSupport «S»
  simp [Transcendence.Tensor.Plane.capSupport]
  simp [Real.coneUp, PiLp.inner_apply] at hg
  rcases hg.lt_or_gt_of_ne with hg|hg <;> simp [Finset.half, Set.indicator, hg, hg.not_gt,
        «T»,this]

lemma _root_.OAI.NumberTheory.Transcendence.Tensor.Plane.integrable_temp a : slopeVol.Integrable
    (Real.temp · a) :=
  V Finset.integrable_topTemp _ congr F .of_forall a.topTemp_singleton
lemma integral_abs_temp a : ∫ s, |s.temp a| ∂slopeVol = ‖a‖ := by
  rw [← dist_zero_right, ← Transcendence.Tensor.Plane.width_pair, width_eq_integral_add,
    ← integral_add F Finset.integrable_topTemp _ <| Finset.integrable_topTemp _]
  simp

instance : IsProbabilityMeasure slopeVol := by
  have := integral_abs_temp <| Real.coneUp 1
  simp at this
  simp [Real.coneUp, Measure.real] at this
  exact ⟨ENNReal.toReal_eq_one_iff _ this⟩

lemma _root_.Real.normDeriv «u» : HasDerivAt (ν x √(1+x^2)) («u» / √(1+«u»^2)) «u» := by
    convert V V V hasDerivAt_id' «u» fun_pow 2 const_add 1 sqrt <| by positivity using 1
    grind

theorem _root_.LE.le.slopeVol_Icc {l h } : l ≤ h → slopeVol.real G Set.Icc l h =
    (h / √(1+h^2) - l / √(1+l^2)) / 2 :=
  by
  intro le
  have hh «u» {«B»}: «B».MeasurableSet → Set.Iio «u» ⊆ «B» → «B» ⊆ Set.Iic «u» →
      slopeVol.real «B» = (1
      + «u» / √(1+«u»^2)) / 2 :=
    by
    have auxLemma' «u» : slopeVol.Integrable («u»-·)
    simpa [Real.temp, sub_eq_add_neg] using Transcendence.Tensor.Plane.integrable_temp !₂[-1,«u»]
    have auxLemma «u» : ∫ s, |«u»-s| ∂slopeVol = √(1+«u»^2)
    have := integral_abs_temp !₂[-1,«u»]
    simp_all [EuclideanSpace.norm_eq, Real.temp, sub_eq_add_neg, add_comm]
    intro m lo hi
    let «k» := 2 * slopeVol.real «B» - 1
    have bound x : √(1+«u»^2) + «k»*C x «u» ≤ √(1+x^2)
    let f := B.indicator k 2*C x «u»
    have : slopeVol.Integrable (f · - C x «u»)
    fun_prop
    rw [(by
      rw [integral_sub (by fun_prop) <| integrable_const _, m.integral_indicator]
      simp ; ring : «k»*C x «u» = ∫ s, f s - C x «u» ∂slopeVol), ← auxLemma, ← auxLemma, ←
        integral_add V auxLemma' «u» abs this]
    apply integral_mono (by fun_prop) V auxLemma' x abs
    intro s
    change |«u»-s| + C F f s C x «u» ≤ |x-s|
    grind [ Set.indicator]
    have : IsLocalMin (ν x √(1+x^2) - «k»*x) «u» :=
      .of_forall ν x by grind
    have := this.hasDerivAt_eq_zero w «u».normDeriv.sub V hasDerivAt_id' «u» const_mul «k»
    grind
  rw [← Set.Iic_sdiff_Iio, measureReal_sdiff F Set.Iio_subset_Iic_iff.mpr le measurableSet_Iio,
    hh h measurableSet_Iic Set.Iio_subset_Iic_self le_rfl,
    hh l measurableSet_Iio le_rfl Set.Iio_subset_Iic_self]
  ring

instance : slopeVol.NullSingletonClass where
  measure_singleton x := by simpa [measureReal_eq_zero_iff] using LE.le.slopeVol_Icc <| le_refl x

namespace Sector
variable (I : Sector)
theorem mass_mvt : ∃ s ∈ I, I.mass = C I.hi I.lo/(2*√(1+s^2)^3) := by
  have d x : HasDerivAt _ (1 / √(1+x^2)^3) x
  convert! V hasDerivAt_id' x fun_div x.normDeriv <| by positivity using 1
  grind
  let receipt s hs he := P exists_hasDerivAt_eq_slope I.lt
    (μ x _ d x |>.continuousAt.continuousWithinAt) μ x _ d x
  use s, Set.Ioo_subset_Icc_self hs
  erw [mass, I.lt.le.slopeVol_Icc, ← eq_div_iff F sub_ne_zero.mpr I.lt.ne' he]
  ring

lemma mass_pos : OVal I.mass := by
  let receipt s _ he := I.mass_mvt
  rw [he]
  have := sub_pos.mpr I.lt
  positivity

lemma mass_le_one : I.mass ≤ 1 := measureReal_le_one
end Sector

/-! ### Working directly with sector widths -/

namespace Sector
variable {I «J» : Sector}
section
variable (I )
lemma measurableSet : MeasurableSet T I F Set ℝ := measurableSet_Icc
end
lemma _root_.Eq.mass_add : I.hi = J.lo → (I ⊔ «J»).mass = I.mass + J.mass := by
  intro h
  have := I.lt
  have := J.lt
  unfold mass
  erw [(I ⊔ «J»).lt.le.slopeVol_Icc, I.lt.le.slopeVol_Icc, J.lt.le.slopeVol_Icc,lo_sup,hi_sup]
  grind

variable {f g }

variable (I)
@[simp] lemma width_const c : I.width (k c) = I.mass * c := by simp [width, mass]

-- 95
lemma dot_add a b : I.dot B a b = I.dot a + I.dot b := by
  simp [dot, width]
  exact integral_add (ContinuousOn.integrableOn_compact isCompact_Icc (by fun_prop))
      (ContinuousOn.integrableOn_compact isCompact_Icc (by fun_prop))

@[simp] lemma dot_zero : I.dot 0 = 0 := by simp [dot]
lemma dot_smul c a : I.dot (c • a) = c * I.dot a := by
  simp [dot, width, integral_const_mul]

@[simp] lemma dot_up c : I.dot c.coneUp = I.mass * c := by simp [dot]
@[simp] lemma w_singleton a : I.w {a} = I.dot a :=
 rfl
-- 102
lemma w_pair_sub a b : I.w {a,b} - I.dot b = I.w {a-b, 0} := by
  simp only [«w»,dot,width,topTemp_pair]
  erw [← integral_sub (ContinuousOn.integrableOn_compact
      isCompact_Icc (by fun_prop)) (ContinuousOn.integrableOn_compact isCompact_Icc (by fun_prop))]
  simp [← max_sub_sub_right]
  rfl
