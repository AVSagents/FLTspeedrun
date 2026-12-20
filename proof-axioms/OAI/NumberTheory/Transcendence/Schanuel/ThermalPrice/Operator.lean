module -- Omitted unused declarations for ShortFLT, adapted from OpenAI.

public import OAI.NumberTheory.Transcendence.Schanuel.ThermalPrice.Defs
public import Mathlib.Analysis.CStarAlgebra.Matrix

/-! Euclidean and operator norm basics.
-/

@[expose] public section
noncomputable section

namespace OAI.NumberTheory.Transcendence.Schanuel.ThermalPrice

open Tensor Tensor.Flat
open Filter Topology
open scoped Classical Matrix

open scoped Matrix.Norms.L2Operator ComplexConjugate Kronecker
variable {I X Y Z W : Type} [Fintype X] [Fintype Y] [Fintype Z] [Fintype W]

lemma eu_nonneg (x : X → ℂ) : 0 ≤ eu x := norm_nonneg _

lemma eu_sq (x : X → ℂ) : eu x ^ 2 = ∑ i, ‖x i‖ ^ 2 :=
  EuclideanSpace.norm_sq_eq (WithLp.toLp 2 x)

namespace Op
variable {M : Matrix X Y ℂ} {a b : ℝ}

end Op

end OAI.NumberTheory.Transcendence.Schanuel.ThermalPrice
