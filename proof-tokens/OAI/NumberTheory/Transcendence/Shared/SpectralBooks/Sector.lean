import FLT.Terms
-- Revised for ShortFLT9, adapted from OpenAI.

/-! # Busemann convex sectors

For a pair of geodesic segments with equal basepoint, and with distances proportional
at equal times, the interpolating sector has seminorm geometry.
See `sectorMap_triangle_seminorm`.
-/
namespace OAI.NumberTheory.Transcendence.Shared.SpectralBooks -- OAI/Geometry/HyperbolicGroups/Basic
/-- A constant-speed metric segment, parametrized on [0,1]. -/
def _root_.Function.IsSegment {«X» } [MetricSpace «X»] (γ : ℝ → «X») x y   :=
  γ 0 = x ∧ γ 1 = y ∧
  Local s G Set.Icc 0 1 Local t G Set.Icc 0 1 dist F γ s F γ t = |s - t| * dist x y

def IsGeodesic «X» [MetricSpace «X»]  := ∀ x y : «X», E γ Function.IsSegment γ x y

section -- Sector
open Set
variable {«X»} [MetricSpace «X»]
/-- Metric characterization of the point at parameter `t` on a segment. -/
def _root_.Real.SectorFraction (a b z : «X») t   :=
  dist a z = t * dist a b ∧ dist z b = C 1 t * dist a b

/-- Busemann convexity in its metric-fraction form. -/
def SectorBusemann «X» [MetricSpace «X»]  :=
  ∀ a b a' b' z «w» : «X», Local t G Icc 0 1 t.SectorFraction a b z → t.SectorFraction a' b' «w» →
    dist z «w» ≤ C 1 t * dist a a' + t * dist b b'

section
variable (g : IsGeodesic «X»)

/-- Parameter domain of the sector with allowable radii `D`. -/
def _root_.Set.sectorDomain (D : Set ℝ) : Set <| ℝ × ℝ := {p | Z p.1 ∧ Z p.2 ∧ p.1 + p.2 ∈ D}
theorem _root_.LE.le.sectorRatio_mem {«u» v : ℝ} : Z «u» → Z v → v / B «u» v ∈ Icc 0 1 := by
  intro hu hv
  rcases eq_or_lt_of_le F hu.add_nonneg hv with h | h
  simp [← h]
  use hv.div_nonneg h.le, h.div_le_one.mpr <| by linarith

end

variable (g) {a b : ℝ → «X»}

end

section -- SectorChord
/-!
# Comparing affine chords with parallel displacements

Contract one chord toward a center chosen to land its initial point at the
interior base of the other chord. At a sufficiently small scale this center
lies in the parameter domain, so Busemann convexity compares the two speeds.
-/

open Set Filter
  Topology
variable {«X» «E» : Type*} [PseudoMetricSpace «X»] [NormedAddCommGroup «E»] [NormedSpace ℝ «E»]
  {«C» : Set «E»} (H : «E» → «X»)
    (hseg : Local p «C» Local q «C» ∀ t : ℝ, t ∈ Icc 0 1 →
      dist F H p F H (C 1 t • p + t • q) = t * dist F H p F H q)
    (hcon : Local z «C» Local p «C» Local q «C» ∀ t : ℝ, t ∈ Icc 0 1 →
      dist F H (C 1 t • z + t • p) F H (C 1 t • z + t • q) ≤ t * dist F H p F H q)

include hseg hcon

-- 29
-- 29
-- 29
-- 29
-- 29
/-- A constant-speed affine parametrization of a convex domain with nonempty
interior in a Busemann convex space induces a seminorm on its difference space.
Represent each vector by a short chord based at a single interior point. Chord
comparison makes its speed independent of the representative and the triangle
inequality gives subadditivity. Extend to the boundary by moving both endpoints
toward the same interior point. -/
theorem _root_.Function.convex_seminorm_of_affine : Convex ℝ «C» → V interior «C» Nonempty → ∃ N :
    Seminorm ℝ «E», Local p «C» Local q «C» dist F H p F H q = N C p q :=
  by
  have chord {p q r s } hp hq hr hs {c } (hc : OVal c) (he : q - p = c • C s
      r) : dist F H p F H q ≤ c * dist F H r F H s
  have hh z hz := hcon z hz r F interior_subset hr s F interior_subset hs
  have hq := hseg p F interior_subset hp q F interior_subset hq
  let z (t : ℝ) := (1-t)⁻¹ • (p - t • r)
  have  := (by
      fun_prop (disch := norm_num) : ContinuousAt z 0) <| mem_interior_iff_mem_nhds.mp <| by
     simpa
      [z]
  let mk t receipt this ht₀ ht := (eventually_nhdsWithin_of_eventually_nhds this |>.and <|
      Ioo_mem_nhdsGT <| lt_min zero_lt_one hc).exists
  let mk ht₁ htc := lt_min_iff.mp ht
  have h := hh _ this t mk ht₀.le ht₁.le
  simp [z, sub_ne_zero.mpr ht₁.ne'] at h
  have := congrArg (cap t c • ·) he
  simp [smul_smul, hc.ne'] at this
  rw [(by linear_combination (norm :=
      module) -this : p - t • r + t • s = C 1 cap t c • p + cap t c • q),hq _ mk (by positivity)
      div_le_one hc |>.2 htc.le, div_mul_eq_mul_div, div_le_iff₀ hc, mul_assoc, mul_comm _ c] at h
  exact le_of_mul_le_mul_left h ht₀
  intro hC mk o ho
  let l := 𝓝[>] (0:ℝ)
  have hzero : Tendsto id l (𝓝 0) := nhdsWithin_le_nhds
  have shrink v : tail t l o + t • v ∈ interior «C»
  apply hzero.smul_const v |>.const_add o |>.eventually
  simpa using isOpen_interior.eventually_mem ho
  have : tail t l OVal t := self_mem_nhdsWithin
  choose «k» hk hkU using ν v (this.and <| shrink v).exists
  let f v := dist F H o (H <| o + «k» v • v) / «k» v
  have rep {p q } hp hq
      {c } (hc : OVal c) v (he : q-p = c • v) : dist F H p F H q = c * f v
  unfold f
  rw [← mul_div_assoc, ← div_mul_eq_mul_div]
  have eq : q-p = cap c F «k» v • (o + «k» v • v-o)
  simp [he, smul_smul, V hk v ne']
  have ht := div_pos hc <| hk v
  apply le_antisymm <| chord hp hq ho F hkU v ht eq
  rw [← le_inv_mul_iff₀ ht]
  apply chord ho F hkU v hp hq <| inv_pos.mpr ht
  rw [eq, inv_smul_smul₀ ht.ne']
  refine ⟨Seminorm.of f J J, J⟩
  swap
  intro a v
  rw [div_eq_iff V hk _ ne', mul_comm .., ← mul_assoc]
  rcases lt_trichotomy a 0 with ha | rfl | ha
  rw [dist_comm]
  apply rep F hkU _ ho G mul_pos F hk _ F norm_pos_iff.mpr ha.ne v
  rw [Real.norm_eq_abs, abs_of_neg ha]
  module
  simp
  apply rep ho F hkU _ G mul_pos F hk _ F norm_pos_iff.mpr ha.ne' v
  rw [Real.norm_of_nonneg ha.le]
  module
  intro v «w»
  obtain ⟨t, ht, hv, hvw⟩ := (this.and <| shrink v |>.and <| shrink _).exists
  have := dist_triangle F H o (H <| o+t • v) <| H <| o+t • B v «w»
  rw [rep ho hvw ht _ <| add_sub_cancel_left .., rep ho hv ht _ <| add_sub_cancel_left ..,
    rep hv hvw ht «w» <| by module, ← mul_add] at this
  exact le_of_mul_le_mul_left this ht
  intro p hp q hq

  have hlim x hx :  P Tendsto <| 𝓝 <| H x
  apply tendsto_iff_dist_tendsto_zero.mpr
  have := hzero.mul_const <| dist F H x <| H o
  simp at this
  apply this.congr'
  filter_upwards [Ioo_mem_nhdsGT zero_lt_one] with t ht using
    hseg x hx o F interior_subset ho t F Ioo_subset_Icc_self ht |>.symm.trans <| dist_comm ..
  rw [dist_comm]
  apply tendsto_nhds_unique <| hlim q hq |>.dist <| hlim p hp
  have := w V hzero.const_sub 1 mul_const f C p q
  simp at this
  apply this.congr'
  filter_upwards [Ioo_mem_nhdsGT zero_lt_one] with t ht
  have hint {x} (hx : x ∈ «C») :=
    hC.openSegment_self_interior_subset_interior hx ho
      ⟨_, t, sub_pos.mpr ht.2, ht.1, sub_add_cancel .., rfl⟩
  exact (rep F hint hq F hint hp F sub_pos.mpr ht.2 _ <| by module).symm
end -- SectorTriangle
/-! # The seminorm on the parameter triangle of a bounded sector -/

open Set

variable {«X»} [MetricSpace «X»]
