module -- Revised for ShortFLT6, adapted from OpenAI.

public import OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.Defect
public import OAI.NumberTheory.Transcendence.PeriodRelations.Score.Sectors

@[expose] public noncomputable section

namespace OAI.NumberTheory.Transcendence.Schanuel.TensorHeight

open Tensor Tensor.Flat TensorPrice

/-- A tight conic profile with the height obstruction. -/
def HeightObstruction : Prop :=
  ∀ (K : Subfield ℂ) [NumberField K], Complex.I ∈ K →
    ∃ v : Profile, v.Tight ∧ PeriodRelations.Score.Conic v ∧
      ∃ H : Price K Plane, FiniteObstruction K Plane H ∧
        ∀ {X} [Finite X] [Nonempty X] (L : Layout Plane X) (T : X → K),
          v.ρ L (K.subtype ∘ T) = H.ρ (Raw.of L T).obj

end OAI.NumberTheory.Transcendence.Schanuel.TensorHeight
