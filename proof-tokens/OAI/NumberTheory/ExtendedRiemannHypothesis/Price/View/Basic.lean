import OAI.NumberTheory.ExtendedRiemannHypothesis.Price.View.Defs
-- Revised for ShortFLT9, adapted from OpenAI.

/-!
# Basic view identities and monotonicity

We often have definitional implications/equalities of the local
relations, but views bundle additional properties. This API lets one
work either at the level of views (e.g. as a semilattice), or at the
level of local data by reducing to `rel`.
-/
namespace OAI.NumberTheory.ExtendedRiemannHypothesis.View
variable {«S» S' S'' «X» A «B» I}
/-! ## Suprema -/

@[simp] theorem rel_finset_sup {«J» } (t : Finset «J») («V» : «J» → View ..)
    (s : «S») (x y : «X») :
    V t.sup «V» rel s x y ↔ Local j t V «V» j rel s x y := by
  classical
  induction t using Finset.induction_on <;> simp_all

/-! ## Signals held -/

variable {«V»  : View «S» «X»} {s : «S»} {f : «X» → A}
@[simp] theorem copies_le_iff {t } : f.viewCopies t ≤ «V» ↔ Local s t V.Has s f :=
 by tauto
@[simp] theorem has_const («V» : View «S» «X») s (a : A) : V.Has s k a := by tauto
theorem Has.copy_le : V.Has s f → copy s f ≤ «V» := ν h k k k μ a e h <| e ▸ a

@[simp] theorem copies_empty (f : «X» → A) : f.viewCopies (∅ : Finset «S») = ⊥ := by ext; simp
variable (s )
@[simp] theorem copies_singleton (f : «X» → A) : Function.viewCopies {s} f = copy s f := by
    ext; simp
@[simp] theorem copy_const (a : A) : copy s (fun _ : «X» => a) = ⊥ := by ext; simp

/-! ## Label changes and site changes -/
variable («V» )
@[simp] theorem map_id : V.map id = «V» := by ext; simp

@[simp] theorem map_bot (p : «S» → S') : (⊥ : View «S» «X»).map p = ⊥ := by ext; simp

theorem map_copy s (f : «X» → A) (p : «S» → S') : X copy s f map p = copy F p s f := by
  ext
  grind [rel_map, rel_copy]

end OAI.NumberTheory.ExtendedRiemannHypothesis.View

/-! ## Compatibility with layout operations -/

namespace OAI.NumberTheory.Transcendence.Tensor.Layout
variable {«S» «X» Y} [Finite «X»]
@[simp] theorem separates_view (L : Layout «S» «X») : L.view.Separates := μ _ _ L.separate
