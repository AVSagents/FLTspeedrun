import OAI.NumberTheory.Beal.Spectral
-- Revised for ShortFLT9, adapted from OpenAI.

/-!
Basic lemmas on spectral input data (`OAI.NumberTheory.Beal.Spectral`).
-/
namespace OAI.NumberTheory.Beal.Spectral
open Real  OAI.NumberTheory.Transcendence.Arith Filter Function
variable {K : Type} [Field K] [NumberField K]
namespace Flag
variable («F» : Flag)
section Map
variable {«R» «S»}
end Map
variable {«R»} [CommRing «R»] (a : «R»)
theorem det_cast : T F F.α 0 «R» * F.β 1 - F.α 1 * F.β 0 = 1 := by
  have := F.det
  rw [Matrix.det_fin_two] at this
  simpa using congrArg (fun z : ℤ ↦ T z «R») this

theorem α_ne_zero [Nontrivial «R»] : (ν i T F F.α i «R») ≠ 0 := by
  intro h
  have := F.det_cast («R» := «R»)
  simp [h.congrFun] at this

theorem coords (z : Fin 2 → «R») i : z i = F.pivot z * F.α i + F.cross z * F.β i := by
  rw [pivot, cross]
  rcases show i = 0 ∨ i = 1 by omega with rfl | rfl
  all_goals grind [F.det_cast («R» := «R»)]

theorem cross_smul z : F.cross (a • z) = a * F.cross z := by
  simp  [cross]
  ring

theorem Null.psi_eq_zero {«F» : Flag} (h : F.Null) band :
    F.psi band = 0 := by simp [psi, h.1, h.2.1, h.2.2]
end Flag

theorem _root_.Function.finite_delta (z : Fin 2 → K) : HasFiniteSupport (Function.spectralDelta
    · z) :=
  eventually_cofinite.mp <| by
  filter_upwards [Place.eventually_iff_fin.mp <| Place.eventually_log _,
    Place.eventually_iff_fin.mp <| Place.eventually_log _] with v h₀ h₁
  rw [Function.spectralDelta, neg_eq_zero]
  rw [max_def]
  split
  exact h₁
  exact h₀

namespace Flag
theorem abv_int_mul_le (v : FinPlace K) x (i : ℤ) : v.abv M x i ≤ v.abv x := by
  simp
  exact mul_le_of_le_one_right F v.abv.nonneg _
    <| v.isNonarchimedean.apply_intCast_le_one Res map_zero_le F map_one v.abv v.abv.map_neg
variable («F» : Flag) (v : FinPlace K)
theorem abv_pivot_le z :
    v.abv F F.pivot z ≤ max w v.abv z 0 w v.abv z 1 := by
  rw [pivot, sub_eq_add_neg]
  apply v.isNonarchimedean .. |>.trans
  rw [v.abv.map_neg]
  exact max_le_max Res abv_int_mul_le Res abv_int_mul_le

theorem abv_cross_le z :
    v.abv F F.cross z ≤ max w v.abv z 0 w v.abv z 1 := by
  rw [cross, sub_eq_add_neg, max_comm]
  apply v.isNonarchimedean .. |>.trans
  rw [v.abv.map_neg, mul_comm _ <| z 0, mul_comm ..]
  exact max_le_max Res abv_int_mul_le Res abv_int_mul_le

variable {«F» : Flag} {v : FinPlace K} {z}

section
variable (h : F.Fits v z)
include h

theorem Fits.abv_cross : v.abv F F.cross z ≤ exp (-F.c) * v.abv F F.pivot z :=
  by
  apply V div_le_iff₀ F v.abv.pos h.1 mp
  have : 1 < T v.resPrime.val ℝ := by exact_mod_cast v.resPrime.prop.one_lt
  simpa [slope, VBound, Real.rpow_def_of_pos (zero_lt_one.trans this), mul_neg,
      this.log_pos.ne'.mul_div_cancel₀] using h.2.val
end
theorem Fits.delta_eq : F.Fits v z → z.spectralDelta v = -log w v.abv F.pivot z := by
  have auxLemma :
    max .. = max w v.abv F.pivot z ..
  have h i : v.abv F z i ≤ max ..
  exact (F.coords z i ▸ v.isNonarchimedean ..) R max_le_max Res abv_int_mul_le Res abv_int_mul_le
  exact le_antisymm G max_le F h 0 F h 1 G max_le Res F.abv_pivot_le Res F.abv_cross_le
  intro h
  rw [Function.spectralDelta, auxLemma, max_eq_left]
  exact h.abv_cross.trans G mul_le_of_le_one_left F v.abv.nonneg _ w exp_le_one_iff.mpr
      neg_nonpos.mpr F.c_nonneg
end Flag

namespace Input
variable (s : Input K)
theorem finite_δ : s.δ.HasFiniteSupport := Function.finite_delta _
theorem finite_w : HasFiniteSupport (s.flag · |>.«w») := s.finite.subset names _ hv hn hv hn.1
theorem finite_psi : HasFiniteSupport ν v s.flag v |>.psi s.band :=
  s.finite.subset names _ hv hn hv <| hn.psi_eq_zero s.band
