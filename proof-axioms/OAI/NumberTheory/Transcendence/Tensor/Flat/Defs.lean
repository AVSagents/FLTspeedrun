module -- Mathematical specialization for ShortFLT, adapted from OpenAI.

public import OAI.NumberTheory.Transcendence.Tensor.Price
public import Mathlib.Probability.Distributions.Gaussian.Multivariate

@[expose] public section
noncomputable section

namespace OAI.NumberTheory.Transcendence.Tensor.Flat

open MeasureTheory ProbabilityTheory
open scoped RealInnerProductSpace Classical

/-- Gaussian mean width in the normalization of EP. -/
def width (S : Finset Plane) : ℝ :=
  if h : S.Nonempty then Real.sqrt (2 * Real.pi) *
    (∫ g, S.sup' h (fun x => ⟪g, x⟫) ∂stdGaussian Plane)
  else 0

end OAI.NumberTheory.Transcendence.Tensor.Flat
