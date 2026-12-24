import OAI.NumberTheory.Beal.SectorTap.Interpolation
import OAI.NumberTheory.Beal.SectorTap.Tile
-- From OAI/NumberTheory/Beal/SectorTap/Exact.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
-- From OAI/NumberTheory/Beal/SectorTap.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
-- Revised for ShortFLT9, adapted from OpenAI.
namespace OAI.NumberTheory.Beal.ProbeCalculus
open Cone Filter NumberField
section

variable {ι} {«u» : Ultrafilter ι} {L : Series «u»} {«W» : World L}
  {K} [Field K]
  {c : Cut} {d : ℝ}

-- Decode in a shadowed setting: x is the signal, y the box variable.
variable [NumberField K] {«X»} [Finite «X»] [Nonempty «X»] {A : Env «X»} {f : «X» → 𝓞 K}
namespace Read
open SectorTap
section
variable (hf : A.Typed c.I f)
include hf

theorem _root_.OAI.NumberTheory.Beal.Cone.Env.Typed.mask_ub_any d ε : OVal ε → E s s.Finite ∧
      ∀ {ι «u» } {L : Series «u»}
        {«G» : ι → Type} [Function.Each Finite «G»] [Function.Each AddCommGroup «G»]
        (φ : Q i 𝓞 K →+ «G» i), (tail i «u» Set.InjOn F φ i s) →
        ∀ {H : ι → Type} [Function.Each Finite H] [Function.Each AddCommGroup H]
          (ψ : Q i 𝓞 K →+ H i),
          ((Transcendence.Tensor.Plane.probeMask (I := c.I) c.J 0 <| Real.coneUp d).read μ i x ψ i
              <| f x :
            Read L k A).UB
            ((Transcendence.Tensor.Plane.probeMask (I := c.I) c.J 0 <| Real.coneUp d).read μ i x φ
                i <| f x)
            <| Ultrafilter.asymptoticConst «u» ε := by
  intro hε
  let := RingOfIntegers.basis K
  let receipt «R» hR hx := Module.Basis.exists_bound this f
  obtain ⟨ℓ,hℓ,hsmall⟩ := (eventually_ge_atTop 0 |>.and
    <| (by
      unfold Real.sectorTapFee
      simpa using (Real.tendsto_exp_atBot.comp <| tendsto_neg_atTop_atBot.atBot_div_const <|
          by norm_num).const_mul _ : atTop.Tendsto (Real.sectorTapFee _ _ _ _) F nhds 0)
          |>.eventually
      <| ge_mem_nhds <| half_pos hε).exists
  let g (y : Box _ k «R»+ℓ+ℓ) := y.val this ()
  use Set.range g, Set.finite_range _
  intro ι «u» L «G» _ _ φ hi H _ _ ψ
  let receipt Y _ receipt _ «B» mk e receipt p «k» hs := Series.exists_cast
    L this le_rfl G le_max_right d 0 hR hℓ
    (hf.post μ x (_ : Unit)  x) G Function.const _ hR G Function.const _ le_rfl (by tauto)
  refine UB.weaken (d := «u».asymptoticConst (2 * Real.sectorTapFee _ _ _ _ ℓ)) J <|
      Asymptotic.const_le.mpr
    <| by rw [mul_comm]; exact (le_div_iff₀ <| by norm_num).mp hsmall
  rw [← zero_add Res Ultrafilter.asymptoticConst]
  refine «k».ub w Read.le_iff_ub_zero.mp Read.le_iff.mpr μ «W» z J
  rw [k.sees_sup, k.loc_ev.sees_comap]
  rintro ⟨h,hz⟩
  refine mk hz.assigns J
  revert h
  rw [Eventually.worldSees_read <| by exact .of_forall k hf.post _,
    Eventually.worldSees_read <| by exact .of_forall k hf.post _]
  intro mk ha hm
  let mk ht hf := World.assigns_atom.mp (World.assigns_prod.mp hz.assigns).2
  have hi : tail i «u» Set.InjOn F φ i w Set.range (μ i t g (z i t).2) i :=
    hi.mono μ _ hi hi.mono ν _ by grind
  refine mk ha G World.HasTapMod.send_exact J ψ
  have h : W.HasTapMod c d 0 <| (μ i t f <| p <| z i t) - μ i t g (z i
      t).2 := hs «W» z hz () |>.mono <| le_max_left ..
  have ht : W.Typed c.J _ := ht.map k g
  have hf : W.At 0 _ := hf.map k g
  simpa using h.add <| hf.hasTapMod_of_at F ht.mono c.le F (c.le.at_of_mask F ht.map _ w V
      hm.sub F h.send_exact φ congr .of_forall k by ext; simp).of_factors (hi.mono k names hi
      «w» v hi Res Set.mem_range_self Res Set.mem_range_self) <| by simp

end

end Read
variable [Fact (¬ u.toFilter.CountableInterFilter)] {m : ℕ}

/-- Sector taps realize their semantics, including exact taps. -/
theorem _root_.OAI.NumberTheory.Beal.Cone.Env.Typed.sees_tapMod (hf : A.Typed c.I f) {x } :
    W.Sees (Read.tapMod (A := A) c d m f) x ↔
      W.Assigns A x ∧ W.HasTapMod c d m μ i «w» f <| x i «w» := by
  rcases eq_or_ne m 0 with rfl | hm
  use ν hx ⟨hx.assigns, hx.assigns.typed F .of_forall hf,
    hx.assigns.zero.map _, μ φ _ J⟩, fun mk ha h => ha.sees_tapMod_of hf h
  refine (Eventually.worldSees_read (.of_forall k hf.post _) F hx.mono J).2
  rw [Read.le_iff_ub_zero]
  apply Read.ub_of_approx
  intro ε hε
  obtain ⟨s,hs,h⟩ := hf.mask_ub_any d ε hε
  rw [zero_add]
  refine h (ν i Nat.modO _ |>.toAddMonoidHom) J φ
  apply Tendsto.eventually _ hs.eventually_injOn_modO
  apply tendsto_atTop_mono _ (SetTheory.not_countableInterFilter_iff_exists_tendsto_atTop «u»
      Fact.out).choose_spec
  simp [Ultrafilter.sectorTapSeq, Fact.out]
  have : NeZero m := .«mk» hm
  exact hf.sees_tapMod_ne_zero
namespace Read
section
variable (hf : A.Typed c.I f)
include hf

omit [Fact _] in
theorem _root_.OAI.NumberTheory.Beal.Cone.Env.Typed.tapMod_le_tap :
    (tapMod c d m f : Read L k A) ≤ d.coneUp.readTap k f := by
  intro «W» x hx
  let mk ha h := World.sees_tap.mp hx
  exact ha.sees_tapMod_of hf <| World.At.hasTapMod_of_at w ha.typed .of_forall hf F ha.zero.map _ h
      <| by simp

end

end Read
end

variable {ι} {«u» : Ultrafilter ι} {L : Series «u»}
  {K} [Field K] [NumberField K] {c d}
namespace World
variable {«W» : World L} {x : W.Val F 𝓞 K}

theorem HasTapMod.at_exact : W.HasTapMod c d 0 x → W.Typed c.J x → W.At F Real.coneUp d x := by
  intro hx ht
  have hex i : E m OVal m ∧
      (V Set.range F x i Finite → Set.InjOn ..)
  by_cases h : V Set.range F x i Finite
  let receipt m hm hi := (eventually_gt_atTop 0 |>.and <| Set.Finite.eventually_injOn_modO h).exists
  use m, hm, k hi
  use 1, one_pos, (by tauto)
  choose m hm hi using hex
  have (i : ι) : NeZero _ := ⟨hm i |>.ne'⟩
  let mk c' hc := ht.1.exists
  refine (c.le.at_of_mask F ht.map _ <| hx.send_exact ν i Nat.modO _
      |>.toAddMonoidHom).of_factors
    <| hc.mono μ i hf μ «w» v
    hi i (V Set.finite_range G c'.eval x i subset <| by grind) Res Set.mem_range_self Res
        Set.mem_range_self

