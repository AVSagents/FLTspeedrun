import OAI.M234
import OAI.M237
import OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Height.Spec
-- Revised for ShortFLT9, adapted from OpenAI.

/-!
# A cold price from a height obstruction

The arithmetic price realizes the plane metric and hence all label widths.
Test the height obstruction directly at all finite places
in the requested set, using the original tensor at the infinite places.
The tensor price uses bits, so divide the natural logarithms by log 2.
-/

namespace OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Height
open OAI.NumberTheory.Transcendence Tensor  Schanuel
  TensorHeight TensorPrice
/-- The arithmetic price is already a price with the trivial absolute value.
The cap argument recovers its label widths over the number field itself. -/
theorem exists_of_heightObstruction (hp : TensorHeight.HeightObstruction)
    K [Field K] [NumberField K] : ∃ H : ColdPrice K, H.height := by
  let mk «P» receipt metric hom fence := hp K
  open Flat Cap in
  have widths (s : Finset Plane) (hs : s.Nonempty) : P.overhead s = s.flatWidth
  let p := P.asPrice
  have hw : Flat.Tight P.overhead
  intro a b
  apply P.overhead_pair .. |>.trans
  tauto
  have hp : p.toFlexPrice.Masks
  tauto
  have : p.toFlexPrice.capWires
  intro a b «J» _ _
  rw [p.val_wire, hw]
  have coeff t (ht : t.Nonempty) : p.toFlexPrice.capPrice Bool t = P.overhead t
  simp [FlexPrice.capPrice, FlexPrice.real, p.val_sh ht, Flat.log_two.ne'.mul_div_cancel_right₀ _]
  have := hs.capLe_shared Bool hp this
  rw [p.val_sh hs, Nat.card_eq_fintype_card, Fintype.card_bool, Nat.cast_ofNat,
    WithBot.coe_le_coe, Flat.log_two.mul_le_mul_iff_left₀] at this
  apply le_antisymm _ this
  clear this
  induction s using Finset.strongInductionOn with
  | _ s ih =>
    obtain ⟨z,hz,hm⟩ := s.exists_max_image norm hs
    rw [← hz.insert_erase]
    rcases s.erase z |>.eq_empty_or_nonempty with he|hne
    rw [he]
    simpa [by simpa using z.width_pair z] using p.width_singleton z |>.le
    have := X this.pays Bool hp insert_le hne μ x hx hm x hx.mem_of_mem_erase
    rw [coeff _ Res Finset.insert_nonempty, coeff _ hne, bits_bool, mul_one, mul_one] at this
    grind

  let H : ColdPrice K := {
    toFlexPrice := P.flex
    width_nonneg s hs := widths s hs ▸ P.asPrice.width_nonneg _ hs
    width_singleton a := by
      simpa  [← widths ..] using P.asPrice.width_singleton _
    direct hs hL h := widths _ hs ▸ P.asPrice.direct hs hL h
    hom := by
      intro «X» _ L «T» a ha
      rcases eq_or_ne «T» 0 with rfl | hT
      simp
      simp only [TensorPrice.Price.flex,TensorPrice.Price.logVal]
      rw [ite_eq_right <| Raw.obj_ne.mpr hT, ite_eq_right <| Raw.obj_ne.mpr hT,
        Real.scaleBot_coe, ← mul_assoc]
      exact congrArg (ν x (↑x * Real.log 2 : WithBot ℝ)) W hom a ha.le V L.rawOf «T» obj
  }
  use H
  intro «X» _ L «T» hT hi s a δ hd hall
  by_contra!
  let : Places K := .«mk» s
  let := Fintype.ofFinite «X»
  have hp := Flat.log_two
  let r  := Sum.elim a (Real.log <| NumberField.InfinitePlace.archEu · «T»)
  let := (r · / Real.log 2)
  apply fence L «T» hT hi this (by
    rw [Function.tax_neg_iff]
    simp only [this, ← mul_div_assoc, ← Finset.sum_div]
    apply div_neg_of_neg_of_pos _ hp
    rwa [Fintype.sum_sum_type]) cap δ F Real.log 2 <| by positivity
  apply hall.mono
  intro n hn t
  have unit i : eK  M n  F this i = Real.exp M n F r i
  rw [Real.rpow_def_of_pos <| by norm_num, mul_left_comm]
  simp  [this, hp.ne'.mul_div_cancel₀ _]
  cases t
  rename_i «w»
  let receipt «Z» hz he := hn «w»
  use n.tpow «T» - «Z»
  constructor
  rwa [LocalBound, unit]
  simp
  intro nz
  simp only [H, TensorPrice.Price.flex, TensorPrice.Price.logVal] at hz
  erw [nz.ite_eq_right, WithBot.coe_le_coe, WithBot.coe_eq_coe.mp <| H.val_eq_real L
    hT |>.symm.trans
  <| ite_eq_right <| Raw.obj_ne.mpr hT] at hz
  apply hp.le_of_mul_le_mul_right _
  rwa [mul_assoc _, sub_mul, hp.ne'.div_mul_cancel₀ _]
  rename_i σ
  use n.tpow «T»
  constructor
  simp [LocalBound, unit, archEu_tpi, Real.exp_nat_mul, r, Real.exp_log F hT.archEu_pos σ]
  simp
  exact ν nz V nz F Raw.obj_zero.mpr rfl elim
