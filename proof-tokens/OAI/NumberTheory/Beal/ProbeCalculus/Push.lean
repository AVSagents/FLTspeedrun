import OAI.NumberTheory.Beal.ProbeCalculus.ReadingLaws
-- Revised for ShortFLT9, adapted from OpenAI.

noncomputable section

namespace OAI.NumberTheory.Beal.ProbeCalculus
open Cone Filter
variable {ι «u»} {L : Series «u»} {«W» : World L}
  {«X» Y «Z» : ι → Type} [Finite.Each «X»] [AddCommGroup.Each «X»]
  [Finite.Each Y] [AddCommGroup.Each Y]
  [Finite.Each «Z»] [AddCommGroup.Each «Z»]
  {I a}
  {«P» : Probe L I «X»} {«Q» x y} {f : Q i «X» i →+ Y i}
lemma World.Has.post_tapSeq {s} (hx: W.Has (Probe.tapSeq s: Probe L I «X») x) (g: Q i «X» i → Y i) :
    W.Has (Probe.tapSeq s : Probe L I Y) μ i ω g i <| x i ω := by
  rw [World.has_tapSeq] at hx ⊢
  use hx.1.map _
  exact hx.2.map _

/-- Quotient probe; intended for surjective `f`. -/
def Probe.push («P» : Probe L I «X») (f : Q i «X» i →+ Y i)  :=
  Probe.tapSeq (Real.coneUp <| P.exists_le_tapSeq.choose ·) |>.transfer f «P»

lemma World.has_push (hf : Q i Function.Surjective <| f i) :
    W.Has F P.push f y ↔ E x W.Has «P» x ∧ (μ i ω f i <| x i ω) = y := by
  rw [Probe.push, World.has_transfer]
  constructor
  swap
  rintro ⟨x,hx,rfl⟩
  use x,hx
  simp
  exact World.has_zero
  intro receipt x hx ht
  refine ⟨_, ht.post_tapSeq (Function.surjInv <| hf ·) |>.mono
    P.exists_le_tapSeq.choose_spec |>.add hx, J⟩
  simp [Function.surjInv_eq]

namespace Probe

section
variable (hf : Q i Function.Surjective <| f i) (hp : Transcendence.Tensor.Plane.probeTap a ≤ «P»)
include hf hp
lemma _root_.LE.le.pull_le_iff_le_push :
    Q.pull a f ≤ «P» ↔ «Q» ≤ P.push f := by
  rw [(by
    use fun h «W» x hx => (World.has_push hf).mpr (mk x mk hx rfl) |>.mono h, ν h le_iff.mpr names
        «W» y hy J
    obtain  := World.has_push hf hy
    grind : «Q» ≤ P.push f ↔ ∀ («W» : World L) x, W.Has «P» x → W.Has «Q» μ i ω f i Res x)]
  use fun h «W» x hx => World.has_pull.mp W h «W» x hx, fun h «W» x hx => World.has_pull.mpr mk
      F hx.mono hp by grind

lemma _root_.LE.le.tap_le_push : a.probeTap ≤ P.push f := by
  rwa [← hp.pull_le_iff_le_push hf, Transcendence.Tensor.Plane.pull_tap]
end

variable (g : Q i «Z» i →+ «X» i)

lemma push_eq_of_exact : (Q i Function.Surjective <| f i) →
    (Q i Function.Exact F g i <| f i) → a.probeTap ≤ «P» → Q.pull a f ≤ «P» → P.cap a = Q.cap a +
    X P.pull a g «cap» a → P.push f = «Q» :=
  by
  intro hf h hp hq hc
  have : V P.push f «cap» a = Q.cap a
  rw [← P LE.le.cap_pull_of_surjective F hp.tap_le_push hf F Eventually.of_forall hf,
    (by
      apply le_antisymm <;> intro «W» x <;>
        rw [World.has_transfer, World.has_pull, World.has_push hf]
      intro receipt z hz hx
      refine mk J receipt _ hx J
      apply V V hx.mono hp add F hz.post_tapSeq (g ·) congr
      apply Eventually.of_forall
      intro
      funext
      simp
      funext
      rw [map_sub, h .. |>.mpr mk _ rfl, sub_zero]
      intro mk hx receipt b hb hbe
      refine ⟨_, V hx.sub F hb.mono hp post_tapSeq (Function.invFun <| g ·), J⟩
      apply hb.congr
      refine Eventually.of_forall ν i funext ν ω J
      have : x .. - b .. ∈ Set.range _ :=
        Res h <| by rw [map_sub, sub_eq_zero]; exact hbe.symm.congrFun i ω
      simp_all [ Function.invFun_eq] : V P.push f pull a f
          = P.transfer g F Transcendence.Tensor.Plane.probeTap a),
    «cap», P le_rfl.len_transfer, LE.le.defect_tap_right <| P
        Transcendence.Tensor.Plane.tap_le_pull _, sub_right_comm]
  exact sub_eq_of_eq_add hc
  exact X LE.le.eq_of_len G hp.pull_le_iff_le_push hf hq F sub_left_inj.mp this.symm symm
