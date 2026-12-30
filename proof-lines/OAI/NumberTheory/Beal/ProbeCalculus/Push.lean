module -- Revised for ShortFLT9, adapted from OpenAI.
public import OAI.NumberTheory.Beal.ProbeCalculus.ReadingLaws

public noncomputable section

namespace OAI.NumberTheory.Beal.ProbeCalculus
open Cone Filter
variable {ι : Type} {u : Ultrafilter ι} {L : Series u} {W : World L}
variable {X Y Z : ι → Type} [∀ i, Finite (X i)] [∀ i, AddCommGroup (X i)]
variable [∀ i, Finite (Y i)] [∀ i, AddCommGroup (Y i)]
variable [∀ i, Finite (Z i)] [∀ i, AddCommGroup (Z i)] {I : Sector} {a : Plane}
variable {P P' : Probe L I X} {Q : Probe L I Y}
variable {x : W.Val X} {y : W.Val Y} {f : ∀ i, X i →+ Y i}
lemma World.Has.post_tapSeq {s} (hx : W.Has (Probe.tapSeq s : Probe _ I X) x) (g : ∀ i, X i → Y i) :
    W.Has (Probe.tapSeq s : Probe L I Y) (fun i ω => g i (x i ω)) := by
  rw [World.has_tapSeq] at hx ⊢
  exact ⟨hx.1.map _, hx.2.map _⟩

lemma World.Has.post_tap (hx : W.Has (Probe.tap a : Probe L I X) x) (g : ∀ i, X i → Y i) :
    W.Has (Probe.tap a : Probe L I Y) (fun i ω => g i (x i ω)) := hx.post_tapSeq g

/-- Quotient probe; intended for surjective `f`. -/
def Probe.push (P : Probe L I X) (f : ∀ i, X i →+ Y i) :=
  Probe.tapSeq (up <| P.exists_le_tapSeq.choose ·) |>.transfer f P
lemma World.Has.post_push (hx : W.Has P x) (f : ∀ i, X i →+ Y i) :
    W.Has (P.push f) fun i ω => f i <| x i ω := by
  rw [Probe.push, World.has_transfer]
  use x, hx
  simp; exact World.has_zero

lemma World.has_push (hf : ∀ i, Function.Surjective <| f i) :
    W.Has (P.push f) y ↔ ∃ x, W.Has P x ∧ (fun i ω => f i <| x i ω) = y := ⟨(by
        rw [Probe.push, World.has_transfer]
        rintro ⟨x,hx,ht⟩
        exact ⟨_, ht.post_tapSeq (Function.surjInv <| hf ·) |>.mono
          P.exists_le_tapSeq.choose_spec |>.add hx, by simp
              [Function.surjInv_eq]⟩), by rintro ⟨x,hx,rfl⟩; exact hx.post_push f⟩

namespace Probe


lemma pull_le_iff_le_push (hf : ∀ i, Function.Surjective <| f i) (hp : tap a ≤ P) :
    Q.pull a f ≤ P ↔ Q ≤ P.push f := by
  rw [(show Q ≤ P.push f ↔ ∀ (W : World L) x, W.Has P x → W.Has Q fun i ω => f i <| x i ω from by
    grind [le_iff, World.has_push])]
  use fun h W x hx => (World.has_pull.mp <| h W x hx).2, fun h W x hx => World.has_pull.mpr ⟨hx.mono
    hp, by grind⟩

lemma tap_le_push (hf : ∀ i, Function.Surjective (f i)) (hp : tap a ≤ P) : tap a ≤ P.push f := by
  rwa [← pull_le_iff_le_push hf hp, pull_tap]


section
variable (g : ∀ i, Z i →+ X i) (hf : ∀ i, Function.Surjective (f i))
include hf
lemma pull_push_exact (h : ∀ i, Function.Exact (g i) (f i)) (hp : tap a ≤ P) :
    (P.push f).pull a f = P.transfer g (tap a) := by
  apply le_antisymm <;> refine le_iff.mpr ?_ <;> intro W x <;>
    rw [World.has_transfer, World.has_pull, World.has_push hf]
  · rintro ⟨z,hz,hx⟩
    refine ⟨?_, _, hx, ?_⟩
    · exact ((hx.mono hp).add (hz.post_tap _)).congr
        <| Eventually.of_forall fun i => funext fun _ => sub_add_cancel ..
    · exact funext fun i => funext fun ω => by rw [map_sub, (h i _).mpr ⟨_, rfl⟩, sub_zero]
  · rintro ⟨hx,b,hb,hbe⟩
    refine ⟨_, (hx.sub (hb.mono hp)).post_tap (fun i => Function.invFun (g i)), ?_⟩
    apply hb.congr
    refine Eventually.of_forall fun i => funext fun ω => ?_
    have hr : x i ω - b i ω ∈ Set.range (g i) :=
      (h i _).mp (by simpa only [map_sub, sub_eq_zero] using congrFun (congrFun hbe.symm i) ω)
    rw [Pi.sub_apply, Pi.sub_apply, Function.invFun_eq hr, sub_sub_cancel]


lemma push_eq_of_exact (h : ∀ i, Function.Exact (g i) (f i))
    (hp : tap a ≤ P) (hq : Q.pull a f ≤ P) (hc : P.cap a = Q.cap a + (P.pull a g).cap a) :
    P.push f = Q := by
  have : (P.push f).cap a = Q.cap a := by rw [(show (P.push f).cap a = P.cap a -
      (P.pull a g).cap a from by
    rw [← cap_pull_of_surjective _ _ (tap_le_push hf hp) (Eventually.of_forall hf),
      pull_push_exact g hf h hp,
      cap, len_transfer _ _ le_rfl, defect_tap_right (tap_le_pull _ _ _), sub_right_comm]
    rfl), hc, add_sub_cancel_right]
  exact (eq_of_len ((pull_le_iff_le_push hf hp).mp hq) (sub_left_inj.mp this.symm)).symm
end
end Probe
end OAI.NumberTheory.Beal.ProbeCalculus
