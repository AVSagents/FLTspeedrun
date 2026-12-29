module -- Revised for ShortFLT9, adapted from OpenAI.
public import Mathlib.Algebra.Order.Positive.Ring
public import OAI.NumberTheory.Beal.Mean.Basic
import OAI.NumberTheory.Beal.Mean.Refine
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
# Scale averaging

We need a mean on positive factors with the property that, to prove the
mean of f is ≤ c, we can show that f ≤ c in weighted average on every
dilate of a finite template (multiset). Weight is the factor itself.

An invariant mean would do. For convenience we construct an appropriate
mean directly. Indeed, two templates have a joint refinement (all pairwise
products). We use general results on means rather than introducing another
ultrafilter limit.
-/

noncomputable section
namespace OAI.NumberTheory.Beal.WindowPrice
open Mean
public abbrev Factor := {x : ℝ // 0 < x}
private def targets : Set (Factor → ℝ) :=
  {f | Bdd f ∧ ∃ (J : Type) (_ : Fintype J) (_ : Nonempty J) (w : J → Factor),
    ∀ g : Factor, 0 ≤ ∑ j, (g * w j).val * f (g * w j)}

private lemma plus {f h : Factor → ℝ} : f ∈ targets → h ∈ targets → f + h ∈ targets := by
  rintro ⟨bf, I, _, _, u, hf⟩ ⟨bh, J, _, _, v, hh⟩
  refine ⟨bf.add bh, I × J, inferInstance, inferInstance, fun p => u p.1 * v p.2, fun g => ?_⟩
  simp only [Pi.add_apply, mul_add, Finset.sum_add_distrib]
  apply add_nonneg
  · rw [Fintype.sum_prod_type_right]
    refine Finset.sum_nonneg fun j _ => ?_
    simpa only [mul_comm _ (v j), ← mul_assoc] using hf (g * v j)
  · rw [Fintype.sum_prod_type]
    exact Finset.sum_nonneg fun i _ => by simpa only [mul_assoc] using hh (g * u i)

private lemma exists_targets : ∃ m : Mean Factor, ∀ f ∈ targets, 0 ≤ m f := by
  refine solve _ ⟨Bdd.const 0, Unit, inferInstance, inferInstance, fun _ => 1, by simp⟩
    (fun _ hf _ hh => ⟨_, plus hf hh, fun _ => le_rfl⟩) ?_ (fun _ h => h.1)
  rintro f ⟨-, J, _, _, w, hf⟩ ε hε
  grind [Finset.sum_neg, Finset.univ_nonempty, mul_neg_of_pos_of_neg, lt_add_of_pos_right]

public def factorMean : Mean Factor := exists_targets.choose
public lemma factorMean_le {f : Factor → ℝ} {c : ℝ} (hf : Bdd f)
    {J : Type} [Fintype J] [Nonempty J] (w : J → Factor)
    (h : ∀ g : Factor, ∑ j, (g * w j).val * f (g * w j) ≤
      (∑ j, (g * w j).val) * c) : factorMean f ≤ c := by
  rw [← sub_nonneg, ← factorMean.const c, ← Mean.sub]
  refine exists_targets.choose_spec _ ⟨(Bdd.const c).sub hf,
    J, inferInstance, inferInstance, w, fun g => ?_⟩
  simpa only [mul_sub, Finset.sum_sub_distrib, ← Finset.sum_mul] using sub_nonneg.mpr (h g)
end OAI.NumberTheory.Beal.WindowPrice
