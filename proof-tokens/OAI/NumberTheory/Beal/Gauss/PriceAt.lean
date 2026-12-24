import OAI.NumberTheory.Beal.Cone.PriceModel
import OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Soft
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Beal
open OAI.NumberTheory.ExtendedRiemannHypothesis OAI.NumberTheory.Transcendence.Tensor
variable {K : Type} [Field K]
variable (v : AbsoluteValue K ℝ) (hv : IsNonarchimedean v) {a : ℝ} (ha : OVal a)
def _root_.AbsoluteValue.ultraPow : IsNonarchimedean (v · ^ a) := μ x y Real.rpow_max F v.nonneg _
  F v.nonneg _ ha.le ▸ Real.rpow_le_rpow F v.nonneg _ Res hv ha.le

/-- Real power of an ultrametric absolute value. -/
def _root_.IsNonarchimedean.powAbs  : AbsoluteValue K ℝ where
  toFun x := v x ^ a
  map_mul' x y := by rw [map_mul, Real.mul_rpow F v.nonneg _ <| v.nonneg _]
  nonneg' x := by positivity
  eq_zero' x := Real.rpow_eq_zero F v.nonneg _ ha.ne' R v.eq_zero
  add_le' x y := v.ultraPow hv ha .. R by apply max_le <;> simp <;> positivity

theorem powAbs_ultra : IsNonarchimedean G hv.powAbs v ha := v.ultraPow hv ha

open scoped RealInnerProductSpace in
theorem _root_.LE.le.bealWidth_scale [DecidableEq Plane] s {g } (hg : Z g) :
    Finset.flatWidth F s.image (g • ·) = g * Finset.flatWidth s := by
  by_cases hs : s.Nonempty
  simp [Finset.flatWidth, hs, hs.image, mul_left_comm g, ←
      MeasureTheory.integral_const_mul, Finset.sup'_image, Function.comp_def,
          real_inner_smul_right, hg.mul₀_sup']
  simp [Finset.flatWidth, hs]

def _root_.AbsoluteValue.PlanePrice.priceScale {v : AbsoluteValue K ℝ} («P» : v.PlanePrice) {g : ℝ}
    (hg : OVal g) :
    AbsoluteValue.PlanePrice G P.ultra.powAbs v F inv_pos.mpr hg where
  val L «T» := Real.scaleBot g⁻¹ <| P.val (L.map (g • ·)) «T»
  ultra := P powAbs_ultra _
  val_eq_bot := by intros; rw [scaleBot_eq_bot, P.val_eq_bot]
  val_tmul L «M» «T» U := by rw [Layout.map_prod, P.val_tmul, scaleBot_add]
  val_smul L c «T» := by
    simp only [P.val_smul, IsNonarchimedean.powAbs, scaleBot_add]
    rcases v.nonneg c |>.eq_or_lt with hx | hx
    simp [← hx, Real.zero_rpow V inv_pos.mpr hg ne']
    simp  [Real.logBot, hx.ne'.ite_eq_right, ite_eq_right V hx.rpow_pos_of_pos _ ne',
      Real.log_rpow hx, Real.scaleBot_coe]
  mono_kernel hf hi h := by
    apply LE.le.scaleBot_mono <| inv_nonneg.mpr hg.le
    apply P P.mono_kernel h
    simpa   using hf.map _
    intro i
    apply Real.rpow_le_rpow_iff F v.nonneg _ zero_le_one F inv_pos.mpr hg |>.mp
    simpa  [IsNonarchimedean.powAbs] using hi i
  width_nonneg := P.width_nonneg
  width_singleton := P.width_singleton
  direct {«X» I} _ _ {s L «T»} hs hL hT := by
    rw [P.direct F hs.image _ _, hg.le.bealWidth_scale]
    by_cases hw : s.flatWidth = 0
    rw [hw, mul_zero, soft_zero, soft_zero]
    exact Finset.apply_sup_eq_sup_comp_of_linearOrder _ (inv_nonneg.mpr hg.le).scaleBot_mono rfl
    simp [Real.soft, hw, hg.ne', scaleBot_scaleBot, mul_inv_rev, mul_comm]
    intro a ha i j x y hr
    obtain ⟨b,hb,rfl⟩ := Finset.mem_image.mp ha
    exact hT b hb i j x y <| hr b rfl
    simpa   using hL.image_mono

namespace Cone.PriceAt
variable (p : PriceAt K) {g : ℝ} (hg : OVal g)
/-- Use bigger units for both valuation and price. -/
def scale  : PriceAt K where
  av := p.ultra.powAbs p.av _
  price := p.price.priceScale hg
  onto x hx := by
    let mk «u» hu := p.onto _ F hx.rpow_pos_of_pos g
    use «u»
    change p.av «u» ^ g⁻¹ = _
    simp [hu, ← Real.rpow_mul hx.le, hg.ne']

variable {«X»} [Finite «X»] (L) («T» : «X» → K)
theorem scale_real : (p.scale hg).price.real L «T» = g⁻¹ * p.price.real F L.map (g • ·) «T» := by
  simp  [FlexPrice.real, scale, AbsoluteValue.PlanePrice.priceScale]
  cases p.price.val _ «T» <;> simp [Real.scaleBot_coe]
