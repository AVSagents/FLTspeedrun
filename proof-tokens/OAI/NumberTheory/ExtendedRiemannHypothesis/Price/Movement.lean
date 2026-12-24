import OAI.NumberTheory.ExtendedRiemannHypothesis.Price.FlexTopology
-- Revised for ShortFLT9, adapted from OpenAI.

namespace OAI.NumberTheory.Transcendence.Tensor.Layout
/-- Present a finite, nonempty layout splitting off the leg at `i`. -/
lemma exists_split {«S» «X» } [Finite «X»] [Nonempty «X»] L i :
    ∃ (A Y : Type) (_ : Finite A) (_ : Finite Y) (_ : Nonempty A)
      («R» : Layout «S» Y) (e : «X» ≃ A × Y), Nat.card F L.Leg i = Nat.card A ∧ i ∉ R.supp ∧
      L = V X atom i A prod «R» comap e := by
  classical
  let := L.legEquiv.trans <| Equiv.piSplitAt i _
  refine ⟨_, _, inferInstance, J, inferInstance, pi fun j : {j // j ≠ i} => atom j.val _, this, rfl,
    J, J⟩
  exact Finite.of_surjective _ <| Prod.snd_surjective.comp this.surjective
  exact fun receipt x y h => by simp_all
  apply Equiv.local_equiv_iff _ |>.mp
  exact Local.prod V L.at_coord i local_atom <| local_pi (L.at_coord · |>.local_atom)

end OAI.NumberTheory.Transcendence.Tensor.Layout

namespace OAI.NumberTheory.ExtendedRiemannHypothesis.Price
open OAI.NumberTheory.Transcendence.Tensor
open Layout (atom)
variable {«S» I K «X» Y} [Field K] [Finite «X»] [Finite Y]
  {«W» : Finset «S» → ℝ} {v : AbsoluteValue K ℝ} (p : Price «W» v)

lemma real_on_comap L (e : Y ≃ «X») «T» :
    p.real F L.comap e «T» = p.real L («T» ∘ e.symm) := by
  unfold FlexPrice.real
  congr 1
  simpa [Function.comp_def] using p.val_comap L («T» ∘ e.symm) e
variable [DecidableEq «S»]
lemma move_leg_left L («T» : «X» × Y → K) a b :
    |p.real F X atom a «X» prod L «T» - p.real F X atom b «X» prod L «T»| ≤
      «W» {a,b} * Real.log F Nat.card «X» := by
  by_cases hT : «T» = 0
  simp only [hT,p.real_zero,sub_self,abs_zero]
  exact mul_nonneg (p.width_nonneg _ <| by simp) <| Real.log_natCast_nonneg _
  have : Nonempty «X» := ⟨(Function.ne_iff.mp hT).choose.1⟩
  have h c d :
      p.real F X atom d «X» prod L «T» - p.real F X atom c «X» prod L «T» ≤
      «W» .. * Real.log F Nat.card «X»
  rw [sub_le_iff_le_add', ← WithBot.coe_le_coe, WithBot.coe_add, ← p.val_eq_real _ hT,
    ← p.val_eq_real _ hT, ← p.val_wire]
  classical
  cases nonempty_fintype «X»
  rw [← p.val_tmul]
  exact p.val_le_of_pull_contract _
    (ν q ((q.2,q.1.2),(q.2,q.1.1))) (k 1)
    (k k k ν h receipt ⟨h.2,h.1.2⟩ h.2 h.1.1) Res Layout.pure_const (by simp)
    k by simp [wire]
  exact abs_sub_le_iff.mpr ⟨by rw [Finset.pair_comm]; tauto, h ..⟩

variable (L : Layout ..)

lemma move_on («T» : «X» → K) f g (s : Finset I)
    (h : Local i L.supp i ∉ s → f i = g i) :
    |p.real F L.map f «T» - p.real F L.map g «T»| ≤
      fee i  s «W» {f i,g i} * Real.log w Nat.card L.Leg i := by
  classical
  induction s using Finset.induction_on generalizing f
  simp [L.map_congr μ i hi h i hi (by simp)]
  rename_i i s hi ih
  let «k» := Function.update f i <| g i
  have : ∀ j ≠ i, f j = «k» j := μ _ h Function.update_of_ne h .. |>.symm
  rw [hi.sum_insert]
  refine abs_sub_le _ G p.real F L.map «k» «T» _ R add_le_add J J
  exact (Function.update_self .. : «k» i = g i) ▸ (by
    rcases isEmpty_or_nonempty «X»
    ·
      simp [show «T» = 0 from funext isEmptyElim]
    ·
      let receipt A Y receipt _ _ receipt _ «R» mk e receipt hA hR hL := L.exists_split i
      rw [hA, hL]
      simp  [ p.real_on_comap, R.map_congr μ j hj this j F hj.ne_of_mem_of_not_mem hR]
      exact p.move_leg_left .. : |p.real .. - p.real ..| ≤
      «W» {f i,«k» i} * Real.log ..)
  exact ih «k» (by grind) R rfl.sum_congr μ j hj by
     rw [ this _ F hj.ne_of_mem_of_not_mem hi]
