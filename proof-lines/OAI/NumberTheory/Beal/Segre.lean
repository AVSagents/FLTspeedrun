-- Revised for ShortFLT9, adapted from OpenAI.
/-
Compare Mathlib.FieldTheory.Finite.Trace.
The Fact instance.

Copyright (c) 2022 Michael Stoll. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Michael Stoll
-/
module
public import OAI.NumberTheory.Beal.Segre.Twin
public import OAI.NumberTheory.Beal.WindowPrice.Recession
public import OAI.NumberTheory.Beal.Profile.Existence
public import OAI.NumberTheory.Beal.Degree.Rear
import OAI.NumberTheory.Beal.Segre.Thermal
import OAI.NumberTheory.Beal.Segre.Twin
import OAI.NumberTheory.Transcendence.Arith.Place.Below
noncomputable section
set_option autoImplicit false
namespace OAI.NumberTheory.Beal.Segre
open NumberField OAI.NumberTheory.Transcendence.Arith Cone ProbeCalculus Degree WindowPrice Filter
open Real
variable (K : Type) [Field K] [NumberField K]
section
variable (F : Type) [Field F] [Finite F]


private lemma mask_test (p : ℕ) [Fact p.Prime] [CharP F p]
    {X : Type} [Finite X] [Nonempty X] {A : Env X}
    (c : Cut) (f : X → F) (hf : A.Typed c.I f) (t : ℝ) :
    ∃ τ : Test K A, τ.Taps ∧
      ∀ (v : FinPlace K) (κ : ℝ) (Z : ScaledModel v κ), τ.read Z =
        (Probe.mask (I := c.I) c.J 0 (up t)).read (fun _ => f) := by
  obtain ⟨n,e,he⟩ : ∃ (n : ℕ) (e : F →+ (Fin n → ModO K p)), Function.Injective e
  have : Nontrivial (ModO K p) := by
    simpa only [← Finite.one_lt_card_iff_nontrivial, ModO.card] using one_lt_pow₀ (Fact.out (p :=
        p.Prime)).one_lt Module.finrank_pos.ne'
  let i : ZMod p →+* ModO K p := ZMod.castHom (ringChar.dvd (ModO.cast_self _)) _
  let := (ZMod.castHom (dvd_refl p) F).toAlgebra
  let b := Module.finBasis (ZMod p) F
  exact ⟨_, AddMonoidHom.pi (fun j => i.toAddMonoidHom.comp (b.coord j).toAddMonoidHom),
    fun _ _ h => b.equivFun.injective (funext fun j => i.injective (congrFun h j))⟩
  choose lift hl using (modO_surjective (K := K) (n := p))
  let g (i : Fin n) (a : F) := lift (e a i)
  let τ (i) : Tap K A := ⟨c, g i ∘ f, hf.post _, p⟩
  refine ⟨∑ i, Test.tap (τ i) t, ?_, ?_⟩
  · exact (Test.all_sum ..).mpr fun _ _ => Test.all_tap _ _ _
  intro v κ Z
  rw [Test.read_sum]
  have hread (i) : (Test.tap (τ i) t).read Z =
      (Probe.mask (I := c.I) c.J 0 (up t)).read (fun _ x => e (f x) i) := by
    rw [Test.read_tap, Tap.read]
    dsimp only [τ]
    simp only [Read.tapMod_ne_zero, Function.comp_apply, g, hl]
  simp_rw [hread]
  refine Read.ext fun W x hx => ?_
  have hg (i) : ∀ᶠ _ : Z.ι in Z.U, A.Typed c.I (fun y => e (f y) i) :=
    .of_forall fun _ => hf.post (fun z => e z i)
  simp only [World.sees_finset_sup, World.sees_read (.of_forall fun _ => hf), World.sees_read
      (hg _), hx, true_and, Finset.mem_univ, forall_true_left]
  exact (World.has_mask_pi c.le (fun j ω => e (f (x j ω)))).symm.trans
      (⟨World.has_mask_of_injective c.le (fun _ => e) (.of_forall fun _ => he),
    fun h => h.mask_map c.le _⟩)


private lemma test p [Fact p.Prime] [CharP F p] g n t :
    ∃ τ : Test K <| env g n F, τ.Taps ∧
      ∀ {v κ} (Z : ScaledModel v κ),
        Asymptotic.const Z.U (Z.testPrice.cost τ) = (taps Z.series g n F t).cost := by
  choose τ ht hr using fun k : Fin _ =>
    mask_test K F p ⟨_,_,g.mid_le⟩ (fun x => coeff x k)
      (typed _) t
  use ∑ k, τ k, (Test.all_sum ..).mpr <| by grind
  intro v κ Z
  simp [ScaledModel.testPrice, hr]
  let P : Probe Z.series g.all (fun _ => F) := Probe.mask g.mid 0 (up t)
  have h : (taps Z.series g n F t).UB
      .. :=
    Read.ub_finset_sup (d := (Finset.univ : Finset (Fin (2*n-1))))
      fun k _ => Probe.read_ub_bot (typed_output k) P
  have hc := h.cost
  unfold P Probe.mask at hc
  rw [Finset.sup_bot, Read.cost_bot, zero_add,
    ← Probe.focus_tap 0 g.mid_le, Probe.defect_focus _ _ _ g.mid_le,
    Probe.defect_tap, Asymptotic.mk_const, ← map_sum] at hc
  exact Asymptotic.const_st_of_nonneg (Read.cost_nonneg _) hc
end

variable {K}
/-- Finite-field Segre saturation for any lab whose bill agrees with
the system's cold bill on pure tap tests. -/
public theorem saturated [Profiles] [Bose] [SegreTheory] (P : WindowPrice.System K)
    {v κ} (Z : ScaledModel v κ) : Z.testPrice.SameTaps P.C → Saturated Z.series :=
        fun h g n F _ _ t ht => by
      have : Fact _ := ⟨CharP.char_is_prime F _⟩
      rcases pPlaces_nonempty K <| ringChar F, test K F .. with ⟨⟨w,hw⟩, ⟨τ,hτ,hr⟩⟩
      have : CharP F w.resPrime.val := (mem_pPlaces.mp hw).symm ▸ inferInstanceAs (CharP ..)
      rw [← hr Z, Asymptotic.const_le, h hτ, ← P.taps w one_pos hτ]
      apply P.W_transfer w one_pos |>.le (.const _) <| .cost τ
      intro L
      rw [← Asymptotic.const_le, hr]
      exact thermal L g n F one_pos ht
end OAI.NumberTheory.Beal.Segre
