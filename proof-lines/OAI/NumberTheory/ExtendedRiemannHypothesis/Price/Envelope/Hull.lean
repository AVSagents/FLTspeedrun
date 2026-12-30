module
public import Mathlib.Algebra.Order.Archimedean.Real.Basic
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.Group.Pointwise.Bounds
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.BigOperators.Ring.Finset
@[expose] public noncomputable section
namespace OAI.NumberTheory.ExtendedRiemannHypothesis.Envelope
variable {A B : Type*} [AddCommMonoid A] [AddCommMonoid B]
/-- Prices from all decompositions. -/
def offers (f : A → ℝ) (x : A) : Set ℝ :=
  {r | ∃ (I : Type) (_ : Fintype I) (y : I → A), ∑ i, y i = x ∧
    r = ∑ i, f (y i)}

/-- Greatest subadditive minorant of a nonnegative function,
with value zero at zero. -/
def hull (f : A → ℝ) (x : A) := sInf (offers f x)
lemma single_mem_offers (f : A → ℝ) (x : A) : f x ∈ offers f x :=
  ⟨Unit, inferInstance, fun _ => x, by rw [Fintype.sum_unique], by rw [Fintype.sum_unique]⟩
lemma offers_nonempty (f : A → ℝ) (x : A) : (offers f x).Nonempty := ⟨_, single_mem_offers ..⟩

variable {f : A → ℝ} {g : B → ℝ} (hf : ∀ x, 0 ≤ f x)
include hf
lemma offers_lower (x : A) : 0 ∈ lowerBounds (offers f x) := by
  rintro _ ⟨I, _, y, _, rfl⟩
  exact Finset.sum_nonneg fun _ _ => hf _

lemma hull_glb x : IsGLB (offers f x) <| hull f x :=
  isGLB_csInf (offers_nonempty ..) ⟨_, offers_lower hf _⟩
lemma hull_nonneg (x : A) : 0 ≤ hull f x := (hull_glb hf _).2 (offers_lower hf _)
lemma hull_le (x : A) : hull f x ≤ f x := (hull_glb hf _).1 (single_mem_offers ..)
lemma hull_zero : hull f 0 = 0 := by
  exact le_antisymm ((hull_glb hf _).1 (⟨Empty, inferInstance, 0, by simp, by simp⟩))
      (hull_nonneg hf _)

lemma hull_add_le (x y : A) : hull f (x + y) ≤ hull f x + hull f y := by
  apply ((hull_glb hf _).add (hull_glb hf _)).2
  rintro _ ⟨_, ⟨I, _, z, rfl, rfl⟩, _, ⟨J, _, u, rfl, rfl⟩, rfl⟩
  exact (hull_glb hf _).1 ⟨I ⊕ J, inferInstance, Sum.elim z u, by simp, by simp⟩

lemma hull_sum_le {I} s (x : I → A) :
    hull f (∑ i ∈ s, x i) ≤ ∑ i ∈ s, hull f (x i) :=
  Finset.apply_prod_le_sum_apply (α := Multiplicative A) s
    _ (hull_zero hf).le fun _ _ => hull_add_le hf ..

section
variable (hg : ∀ y, 0 ≤ g y) (e : A →+ B) {r : ℝ}
include hg
lemma hull_map_le_mul
    (hr : 0 ≤ r) (h : ∀ x, g (e x) ≤ r * f x) (x : A) : hull g (e x) ≤ r * hull f x := by
  apply ((hull_glb hf _).mul_left hr).2
  rintro _ ⟨_, ⟨I, _, y, rfl, rfl⟩, rfl⟩
  simpa only [map_sum, Finset.mul_sum] using (hull_sum_le hg ..).trans
      <| Finset.sum_le_sum fun _ _ =>
    (hull_le hg _).trans (h _)

lemma hull_map_le (h : ∀ x, g (e x) ≤ f x) (x : A) :
    hull g (e x) ≤ hull f x := one_mul (hull f x) ▸ hull_map_le_mul hf hg e zero_le_one (by simpa) x
end
end OAI.NumberTheory.ExtendedRiemannHypothesis.Envelope
