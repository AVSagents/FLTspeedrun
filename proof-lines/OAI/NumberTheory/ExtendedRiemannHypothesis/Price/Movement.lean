module -- Revised for ShortFLT9, adapted from OpenAI.
public import OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Arch
import OAI.NumberTheory.ExtendedRiemannHypothesis.Price.FlexTopology
open scoped Classical
public section
namespace OAI.NumberTheory.Transcendence.Tensor.Layout
/-- Present a finite, nonempty layout splitting off the leg at `i`. -/
lemma exists_split {S X : Type} [Finite X] [Nonempty X] (L : Layout S X) (i : S) :
    ∃ (A Y : Type) (_ : Finite A) (_ : Finite Y) (_ : Nonempty A)
      (R : Layout S Y) (e : X ≃ A × Y), Nat.card (L.Leg i) = Nat.card A ∧ i ∉ R.supp ∧
      L = ((atom i A).prod R).comap e := by
  let R := pi fun j : {j // j ≠ i} => atom j.val (L.Leg j)
  let e := L.legEquiv.trans (Equiv.piSplitAt i _)
  refine ⟨_, _, inferInstance, ?_, inferInstance, R, e, rfl, ?_, ?_⟩
  · exact Finite.of_surjective (Prod.snd ∘ e) (Prod.snd_surjective.comp e.surjective)
  · exact fun ⟨x,y,h⟩ => h fun j hij => (j.property hij.symm).elim
  · exact (local_equiv_iff _).mp <| Local.prod (L.at_coord i).local_atom (local_pi fun j =>
      (L.at_coord j).local_atom)

/-- Collapse all legs. -/
lemma map_const {S I X : Type} (L : Layout S X) (a : I) : L.map (fun _ => a) = atom a X := by
  ext b x y
  exact ⟨fun h e => L.separate fun s => h s e.symm, fun h _ e => by rw [h e.symm]⟩
end OAI.NumberTheory.Transcendence.Tensor.Layout

namespace OAI.NumberTheory.ExtendedRiemannHypothesis.Price
open OAI.NumberTheory.Transcendence.Tensor
open Layout (atom)
variable {S I K X Y : Type} [Field K]
variable [Finite X] [Finite Y] {W : Finset S → ℝ} {v : AbsoluteValue K ℝ} (p : Price W v)


lemma real_on_comap L (e : Y ≃ X) T :
    p.real (L.comap e) T = p.real L (T ∘ e.symm) := by
  simpa [Function.comp_def] using p.real_comap L (T ∘ e.symm) e

private lemma log_card_nonneg (X : Type) : 0 ≤ Real.log (Nat.card X) := by positivity

section general
variable [DecidableEq S]
lemma move_leg_left (L : Layout S Y) (T : X × Y → K) (a b : S) :
    |p.real ((atom a X).prod L) T - p.real ((atom b X).prod L) T| ≤
      W {a,b} * Real.log (Nat.card X) := by
  by_cases hT : T = 0
  · simpa [hT, p.real_zero, p.real_zero, sub_self, abs_zero] using mul_nonneg (p.width_nonneg _
      (by simp)) (log_card_nonneg _)
  have : Nonempty X := ⟨(Function.ne_iff.mp hT).choose.1⟩
  have h (c d : S) :
      p.real ((atom d X).prod L) T - p.real ((atom c X).prod L) T ≤
      W {c,d} * Real.log (Nat.card X) := by
    rw [sub_le_iff_le_add', ← WithBot.coe_le_coe, WithBot.coe_add, ← p.val_eq_real _ hT,
      ← p.val_eq_real _ hT, ← p.val_wire]
    cases nonempty_fintype X
    rw [← p.val_tmul]
    exact p.val_le_of_pull_contract (atom c X)
      (fun q => ((q.2,q.1.2),(q.2,q.1.1))) (fun _ => 1)
      (fun _ _ _ h => ⟨⟨h.2,h.1.2⟩,h.2,h.1.1⟩) (Layout.pure_const ..) (by simp)
      (fun _ => by simp [wire])
  exact abs_sub_le_iff.mpr ⟨by rw [Finset.pair_comm]; exact h .., h ..⟩

lemma move_leg (L : Layout S X) (T : X × Y → K) (a b : S) :
    |p.real (L.prod (atom a Y)) T - p.real (L.prod (atom b Y)) T| ≤
      W {a,b} * Real.log (Nat.card Y) := by
  have h c : L.prod (atom c Y) = ((atom c Y).prod L).comap (Equiv.prodComm ..) := by
    ext; exact and_comm
  simpa only [h, p.real_on_comap, h, p.real_on_comap] using p.move_leg_left ..


lemma move_on (L : Layout I X) (T : X → K) (f g : I → S) (s : Finset I)
    (h : ∀ i ∈ L.supp, i ∉ s → f i = g i) :
    |p.real (L.map f) T - p.real (L.map g) T| ≤
      ∑ i ∈ s, W {f i,g i} * Real.log (Nat.card (L.Leg i)) := by
  induction s using Finset.induction_on generalizing f with
  | empty => rw [L.map_congr (fun i hi => h i hi (by simp)), sub_self, abs_zero, Finset.sum_empty]
  | @insert i s hi ih =>
    let k := Function.update f i (g i)
    have ki : k i = g i := Function.update_self ..
    have ko : ∀ j ≠ i, f j = k j := fun _ h => (Function.update_of_ne h ..).symm
    have h' : ∀ j ∈ L.supp, j ∉ s → k j = g j := by grind
    rw [Finset.sum_insert hi]
    refine (abs_sub_le _ (p.real (L.map k) T) _).trans (add_le_add ?_ ?_)
    · simpa only [← ki] using (show |p.real (L.map f) T - p.real (L.map k) T| ≤
      W {f i,k i} * Real.log (Nat.card <| L.Leg i) from by
      cases isEmpty_or_nonempty X with
      | inl =>
        rw [show T = 0 from funext isEmptyElim, p.real_zero, p.real_zero, sub_self, abs_zero]
        exact mul_nonneg (p.width_nonneg _ <| by simp) <| log_card_nonneg _
      | inr =>
        obtain ⟨A,Y,_,_,_,R,e,hA,hR,hL⟩ := L.exists_split i
        rw [hA, hL]
        simpa [Layout.map_comap, Layout.map_prod, Layout.map_atom, p.real_on_comap, R.map_congr
            fun j hj
          => ko j <| ne_of_mem_of_not_mem hj hR] using p.move_leg_left ..)
    · exact (ih k h').trans_eq (Finset.sum_congr rfl fun j hj =>
        by rw [← ko _ (ne_of_mem_of_not_mem hj hi)])

/-- Movement cost over all legs. -/
lemma move (L : Layout I X) (T : X → K) (f g : I → S) :
    |p.real (L.map f) T - p.real (L.map g) T| ≤
      ∑ i ∈ L.finite_supp.toFinset, W {f i,g i} * Real.log (Nat.card (L.Leg i)) :=
  p.move_on L T f g _ fun _ hi hn =>
    (hn (L.finite_supp.mem_toFinset.mpr hi)).elim
end general

/-- Continuity as placement varies. -/
lemma continuous_real_map (p : PlanePrice v) (L : Layout I X) T :
    Continuous fun f => p.real (L.map f) T := by
  refine continuous_iff_continuousAt.mpr fun g => ?_
  apply tendsto_iff_dist_tendsto_zero.mpr
  apply squeeze_zero (fun _ => abs_nonneg _) fun f => p.move ..
  simp only [Flat.Cap.width_pair]
  simpa using (by fun_prop : Continuous fun f =>
      ∑ i ∈ L.finite_supp.toFinset, dist (f i) (g i) * Real.log _).tendsto g
end OAI.NumberTheory.ExtendedRiemannHypothesis.Price
