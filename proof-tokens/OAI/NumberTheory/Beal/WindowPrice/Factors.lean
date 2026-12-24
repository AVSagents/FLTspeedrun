import OAI.NumberTheory.Beal.Mean.Refine
-- Revised for ShortFLT9, adapted from OpenAI.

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
abbrev Factor := {x : ℝ // OVal x}
def targets  :=
  {f | Bdd f ∧ ∃ («J» : Type) (_ : Fintype «J») (_ : Nonempty «J») («w» : «J» → Factor),
    Q g Z S j (g * «w» j).val * f M g F «w» j}

lemma exists_targets : ∃ m : Mean Factor, Local f targets Z m f := by
  refine Set.meanSolve _ ⟨Real.bddConst 0, Unit, inferInstance, inferInstance, Function.const _ 1,
      by simp⟩
    (fun _ hf _ hh => receipt _ (by
      let receipt bf I mk _ receipt _ «u» hf := hf
      let receipt bh «J» mk _ receipt _ v hh := hh
      use bf.add bh, I × «J», inferInstance, inferInstance, ν p «u» p.1 * v p.2
      intro g
      simp only [ mul_add, Finset.sum_add_distrib]
      apply add_nonneg
      rw [Fintype.sum_prod_type_right]
      apply Finset.sum_nonneg
      intro j _
      simpa only [mul_comm _ <| v j, ← mul_assoc] using hf _
      rw [Fintype.sum_prod_type]
      apply Finset.sum_nonneg
      intro i _
      simpa only [mul_assoc] using hh <| g * «u» i) k le_rfl) J μ _ h h.1
  rintro f ⟨-, «J», _, _, «w», hf⟩ ε hε
  by_contra! bad
  refine V hf 1 not_gt F Finset.univ_nonempty.sum_neg μ j _ J
  exact mul_neg_of_pos_of_neg (by grind) <| by grind

def factorMean  := exists_targets.choose
