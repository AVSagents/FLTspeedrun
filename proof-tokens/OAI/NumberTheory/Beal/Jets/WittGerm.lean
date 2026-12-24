import OAI.NumberTheory.Beal.Jets.LateGhost
-- Revised for ShortFLT9, adapted from OpenAI.

/-!
# Witt vectors of germs to germs of truncated Witt vectors

Simple infrastructure for local jet coefficient maps. We use dependent
ring families (the stage ring varies).
-/

noncomputable section
namespace OAI.NumberTheory.Beal.Jets
open OAI.NumberTheory.ABC.Witt Filter
variable {ι : Type}
  («u») («X» : ι → Type) [CommRing.Each «X»]
def _root_.Filter.germIdeal : Ideal Q i «X» i where
  carrier := {x | tail i «u» x i = 0}
  zero_mem' := Eventually.of_forall k rfl
  add_mem' := by
    intro x y hx hy
    apply hx.and hy |>.mono
    simp_all
  smul_mem' := names c x hx hx.mono (by simp_all)

def GermRing  :=
  (Q i «X» i) ⧸ Filter.germIdeal «u» «X»
deriving CommRing

namespace GermRing
variable {«X»}
def _root_.Filter.germRingMk : (Q i «X» i) →+* GermRing «u» «X» := Ideal.Quotient.mk _
lemma _root_.Filter.germRingSurj : Function.Surjective <| Filter.germRingMk «u» («X» := «X») :=
  Ideal.Quotient.mk_surjective

variable {«u»}
lemma eq_zero {x : Q i «X» i} :
    «u».germRingMk x = 0 ↔ tail i «u» x i = 0 :=
  Ideal.Quotient.eq_zero_iff_mem

lemma eq {x y : Q i «X» i} :
    «u».germRingMk x = «u».germRingMk y ↔ tail i «u» x i = y i := by
  rw [← sub_eq_zero, ← map_sub, eq_zero]
  simp [sub_eq_zero]

lemma cast_zero {n : ℕ} : (Q i T n F «X» i = 0) → T n G GermRing «u» «X» = 0 := by
  rw [← map_natCast «u».germRingMk, eq_zero]
  simp_all

variable {Y : ι → Type} [CommRing.Each Y]
variable (f : Q i «X» i →+* Y i)
def map : GermRing «u» «X» →+* GermRing «u» Y :=
  Ideal.Quotient.lift _ F «u».germRingMk.comp (RingHom.pi ν i V f i comp Res Pi.evalRingHom) μ _ hx
      eq_zero.mpr F hx.mono (by simp_all)

@[simp] lemma map_mk x :
    map f F «u».germRingMk x = Filter.germRingMk «u» ν i f i <| x i := rfl

variable {p : ℕ} [Fact p.Prime] {n}
-- Lift the full Witt vector before taking the germ. Only finitely many
-- coordinates are needed to show that the truncated result is independent of the lift.
def witt : p.WittVector G GermRing «u» «X» →+* GermRing «u» ν i «W» p n <| «X» i :=
  RingHom.liftOfSurjective F WittVector.map «u».germRingMk G WittVector.map_surjective _
      «u».germRingSurj ⟨«u».germRingMk.comp F RingHom.pi ν i W.map G Pi.evalRingHom «X» i |>.comp
      W.ofFull, by
      intro x hx
      have h : tail i «u» ∀ j : n.Fin, x.coeff j i = 0 := by
        refine eventually_all.mpr ν j eq_zero.mp J
        rw [← WittVector.map_coeff, hx, WittVector.zero_coeff]
      exact eq_zero.mpr F h.mono μ i hi W.ext (by simp_all)⟩

