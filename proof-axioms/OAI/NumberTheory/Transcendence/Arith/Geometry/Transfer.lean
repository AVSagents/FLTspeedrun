module -- Mathematical specialization for ShortFLT, adapted from OpenAI.

public import Mathlib.Analysis.InnerProductSpace.PiL2

/- Adapted from OpenAI. Only the real coordinate estimate enters the crossing argument. -/
@[expose] public section
noncomputable section
namespace OAI.NumberTheory.Transcendence.Arith

class TransferLaws : Prop where
  /-- Coordinate formulation (sup norm). -/
  real {ι : Type} [Fintype ι]
      (Γ : Submodule ℤ (ι → ℝ)) (x : ι → ℝ) (H : ℝ) (hH : 0 < H)
      (hx : ∀ y : ι → ℝ, (∀ i, |y i| ≤ H) →
        (∀ z ∈ Γ, ∃ n : ℤ, y ⬝ᵥ z = n) → ∃ n : ℤ, |y ⬝ᵥ x - n| ≤ 1/8) :
      ∃ z ∈ Γ, ‖z - x‖ ≤ (Fintype.card ι : ℝ)^2 / H

end OAI.NumberTheory.Transcendence.Arith
