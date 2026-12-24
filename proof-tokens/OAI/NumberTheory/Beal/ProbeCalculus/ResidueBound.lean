import OAI.NumberTheory.Beal.SectorTap.Basic
-- Revised for ShortFLT9, adapted from OpenAI.

namespace OAI.NumberTheory.Beal.ProbeCalculus
open Probe Cone Real NumberField
variable {ι} {«u» : Ultrafilter ι} {L : Series «u»}
section
variable {«X» Y : ι → Type}
  [Finite.Each «X»] [AddCommGroup.Each «X»]
  [Finite.Each Y] [AddCommGroup.Each Y] {I «J» «W» a b}
  {«Z» : ι → Type} [Finite.Each «Z»] [Nonempty.Each «Z»] {A} {g : Q i «Z» i → «X» i}
end

variable {K} [Field K] [NumberField K]
  {c «Z»} [Finite «Z»] [Nonempty «Z»] {A} {g : «Z» → 𝓞 K} {a b «M» m}

open Module
lemma _root_.OAI.NumberTheory.Beal.Cone.Sector.cap_modO I «M» [NeZero «M»] a b :
    ((b.coneUp.probeTap : Probe L I k ModO K «M»)).«cap» a.coneUp =
      «u».asymptoticConst M M I.mass C b a (finrank ℚ K * log «M») := by
  simp only [«cap»,len_tap, Asymptotic.mk_const, ← map_sub,ModO.card,
      Nat.cast_pow,Real.log_pow,I.dot_up]
  grind

-- 10
open Read (tapMod) in
/-- Cost to upgrade residue height, given auxiliary quotient precision. -/
lemma _root_.Dvd.dvd.tapMod_upgrade_probe (hg : A.Typed c.I g) (hab : a ≤ b)
    (hM : «M» ≠ 0) (hm : m ∣ «M») [NeZero m] {«Q» : Probe L c.J _} : a.coneUp.probeTap ≤ «Q» → «Q»
        ≤ b.coneUp.probeTap → ((tapMod c b «M» g : Read L k A)).UB (tapMod c a «M» g ⊔ X Q.focus
            c.I 0 read μ _ z m.modO F g z) C F «u».asymptoticConst M M c.J.mass C b a (finrank ℚ K
          * log «M») F Q.cap a.coneUp :=
  by
  intro h₀ h₁
  let : NeZero «M» := .«mk» hM
  have hk (y : ModO K m) : «M» • y = 0
  cases hm
  simp_all
  let f := hk.liftAdd m.modO.toAddMonoidHom
  have hf : Function.Surjective f
  intro y
  obtain ⟨x, rfl⟩ := y.modO_surjective
  use «M».modO x, ModO.liftAdd_modO ..

  have hg : tail i «u».toFilter A.Typed c.I («M».modO <| g ·) := .of_forall k hg.post «M».modO
  simp only [Cut.tapMod_ne_zero]
  rw [← c.J.cap_modO «M»,
      show (μ _ z m.modO F g z : ι → «Z» → ModO K m) = (μ _ z f <| «M».modO F g z) by simp [f]]
  have := hg.probeRead_ub W Transcendence.Tensor.Plane.probeMask c.J 0 b.coneUp G X Q.pull a.coneUp
      (k f) focus c.I 0
  rw [← h₀.cap_pull_of_surjective (k f) «Q» (.of_forall k hf), «cap», «cap»,
      sub_sub_sub_cancel_right]
  rw [Transcendence.Tensor.Plane.probeMask, P defect_focus _ c.le, LE.le.probeDefect_of_ge <|
      h₁.probePull_mono _ R (sup_le_iff.mp <| by
   rw [←
    pull_raise (b := b.coneUp) _ _ (by simp_all), Transcendence.Tensor.Plane.pull_tap]).1] at this
  refine this.mono le_rfl <| Read.le_iff.mpr μ «W» z J
  rw [World.sees_sup, hg.worldSees_read, hg.worldSees_read,
    Filter.Eventually.worldSees_read <| by exact hg.mono μ i hi hi.post _]
  rintro ⟨⟨ha, hx⟩, -, hy⟩
  refine mk ha J
  apply World.has_sup.mpr ⟨hx, World.has_pull (f :=
      k f).mpr mk (World.has_tap.mpr mk hx.typed ha.zero.map k «M».modO ∘ g) hy⟩ |>.mono
  rw [c.le.focus_le_iff w le_sup_of_le_right P Transcendence.Tensor.Plane.tap_le_pull _, P res_sup
      c.le,
      Transcendence.Tensor.Plane.probeMask, P c.le.res_focus, P res_pull _ c.le, P c.le.res_focus]
  intro «W» z hz
  have := World.has_sup.mp hz
  exact World.has_pull.mpr mk this.1 World.has_pull.mp this.2

namespace Read

/-- Cost of raising residue height. -/
lemma _root_.Ne.tapMod_grow : A.Typed c.I g → a ≤ b → «M» ≠ 0 → (tapMod c b «M» g : Read L k A).UB
      (tapMod c a «M» g) G Ultrafilter.asymptoticConst «u» M M c.J.mass C b a (finrank ℚ K * log
          «M») := by
  intro hg hab hM
  let : NeZero «M» := .«mk» hM
  have := dvd_rfl.tapMod_upgrade_probe (L := L) hg hab hM le_rfl <| Probe.tap_mono <| by
   simp_all
  simpa [Sector.cap_modO,Transcendence.Tensor.Plane.probeMask,Cut.tapMod_ne_zero] using this
