import OAI.NumberTheory.ExtendedRiemannHypothesis.Price.View.Basic
import OAI.NumberTheory.ExtendedRiemannHypothesis.Price.View.Expansion
-- Revised for ShortFLT9, adapted from OpenAI.

/-!
# Pure factors on views

A product of local factors is called pure. Adapts parts of
`OAI.NumberTheory.Transcendence.Tensor.Layout.Restrictions` to views.

Warning: a pure factor with integral values need not be pure over
the subring; the view may not have all combinations. Use purity over
the intended scalar type.
-/
namespace OAI.NumberTheory.ExtendedRiemannHypothesis.View
variable {«S» «X» Y K} {«V» : View «S» «X»} {«W» : View «S» Y}
/-! ## Extending a local function -/

/-! ## Closure operations -/

section Monoid
variable [CommMonoid K] {«T» : «X» → K}
end Monoid

