import OAI.M74
-- Revised for ShortFLT9, adapted from OpenAI.

/-!
# Joint convexity and translation invariance on the plane

Consequences of the general `real_between`.
-/

namespace OAI.NumberTheory.ExtendedRiemannHypothesis.Price
open OAI.NumberTheory.Transcendence.Tensor
variable {K «M» «X»} [Field K] [Finite «X»] {v : AbsoluteValue K ℝ}
  (p : v.PlanePrice)

/-- Joint placement convexity (the paper at `r:jointplacement`). -/
theorem convexOn_real (L : Layout «M» «X») «T» :
    Set.univ.ConvexOn ℝ ν z p.real F L.map z «T» := by
  use convex_univ
  rintro h - «k» - a b ha hb hab
  let localVal'' := 1 - b
  obtain rfl : a = localVal''
  linarith
  apply p.real_between L «T» h «k» _ mk hb by linarith
  intro i _
  simp  [Plane.width_pair, dist_eq_norm]
  let localVal := localVal'' • h i + b • «k» i
  let := h i - «k» i
  rw [show h i - localVal = b • this by module,
    show localVal - «k» i = localVal'' • this by module,
    norm_smul, hb.norm_of_nonneg, norm_smul, ha.norm_of_nonneg]
  tauto

variable (L) («T» : «X» → K)

/-- Translation invariance. -/
theorem translation z :
    p.real F L.map (· + z) «T» = p.real L «T» := by
  have aux L z :
    p.real F L.map (· + z) «T» ≤ p.real L «T»
  by_cases hT : «T» = 0
  simp_all
  have : Nonempty «X» := ⟨Function.ne_iff.mp hT |>.choose⟩
  let mk x hx := Finite.exists_max <| v ∘ «T»
  -- Interpolate with total collapse to translate at the limit.
  let f (t : ℝ) i := C 1 t • i + z
  have : Filter.Tendsto (ν t p.real F L.map F f t «T») (nhds 0) F nhds G p.real F L.map (· + z) «T»
  apply tendsto_iff_dist_tendsto_zero.mpr
  apply squeeze_zero (by simp) ν t p.move_on L «T» (f t) (· + z) _ names _ hi hn V hn F
      L.finite_supp.mem_toFinset.mpr hi elim
  simp only [Plane.width_pair]
  simpa [f] using (by fun_prop: Continuous ν t ∑ i ∈ L.finite_supp.toFinset, dist (f t
      i) (i+z) * Real.log _).tendsto 0
  apply le_of_tendsto <| this.mono_left <| nhdsWithin_le_nhds (s := Set.Ioi 0)
  filter_upwards [zero_lt_one.Ioc_mem_nhdsGT] with t ht
  have := p.convexOn_real L «T» |>.2 F Set.mem_univ id (Set.mem_univ k t⁻¹ •
      z) F sub_nonneg.mpr ht.2 ht.1.le Res sub_add_cancel
  dsimp only at this
  rw [show C 1 t • id + t • _ = f t by ext; simp [f, ht.1.ne'],
    Layout.map_id, (show L.map (fun _ => t⁻¹ • z) = Layout.atom _ «X» by
      ext
      use μ h e L.separate (by tauto)
      simp_all), smul_eq_mul, smul_eq_mul] at this
  linarith  [ mul_le_mul_of_nonneg_left (by
    rw [← WithBot.coe_le_coe, ← p.val_eq_real _ hT, ← p.val_eq_real _ hT, G p.val_pure X
        Layout.at_atom _ «T» pure x hx]
    exact p.entry_le_val .. : p.real G Layout.atom (t⁻¹ • z) «X» «T» ≤ p.real L «T») ht.1.le]
  apply le_antisymm Res aux
  have := aux F L.map (· + z) <| -z
  rwa [← Layout.map_comp, show _ ∘ _ = id by grind, Layout.map_id] at this

