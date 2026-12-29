module -- Revised for ShortFLT9, adapted from OpenAI.
public import OAI.NumberTheory.Beal.ProbeCalculus.ReadingLaws

open scoped Classical
public noncomputable section
namespace OAI.NumberTheory.Beal.Calibration.Taper
open ProbeCalculus Cone
variable {ι : Type} {u : Ultrafilter ι} {L : Series u} {X : ι → Type}
variable [∀ i, Finite (X i)] [∀ i, Nonempty (X i)] {A : ∀ i, Env (X i)}
variable {J : Type*} {R : J → Read L A} {e : J → ℝ} {T : Read L A}

private theorem collect' {s : Finset J} (h : ∀ j ∈ s, (R j).UB T (Asymptotic.const u (e j))) :
    (s.sup R).UB T (Asymptotic.const u (s.sum e)) := by
  simpa only [map_sum] using (Read.ub_finset_sup h).mono le_rfl (Finset.sup_le fun _ _ => le_rfl)

variable [Fintype J]
theorem collect (h : ∀ j, (R j).UB T (Asymptotic.const u (e j))) :
    (Finset.univ.sup R).UB T (Asymptotic.const u (∑ j, e j)) := collect' (fun j _ => h j)
theorem collect_const {c : ℝ} (h : ∀ j, (R j).UB T (Asymptotic.const u c)) :
    (Finset.univ.sup R).UB T (Asymptotic.const u (Fintype.card J * c)) := by
  simpa only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul] using collect h

/-- Buy all requests, putting one of them last to claim a rebate. -/
theorem last_rebate {b} j (h : ∀ i, R i |>.UB T <| Asymptotic.const u <| e i)
    (h' : ∀ S, T ≤ S → (∀ i ≠ j, R i ≤ S) →
      (R j).UB S (Asymptotic.const u <| e j - b)) :
    Finset.univ.sup R |>.UB T <| Asymptotic.const u <| ∑ i, e i - b := by
  let s := Finset.univ.erase j
  rw [show Finset.univ = insert j s by simp [s],
    Finset.sup_insert, Finset.sum_insert <| by simp [s], add_sub_right_comm, map_add]
  apply ((h' _ le_sup_left fun i hi =>
      le_sup_of_le_right <| Finset.le_sup <| by simp [s, hi]).sup_right _ |>.mono le_rfl <| sup_le
        le_rfl le_sup_right).trans
  simpa only [sup_idem] using (collect' fun i _ => h i).sup_left T
end OAI.NumberTheory.Beal.Calibration.Taper
