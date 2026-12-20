module -- Revised for ShortFLT6, adapted from OpenAI.

public import OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.Obstruction
public import OAI.NumberTheory.Transcendence.Schanuel.Cube.Basic
import OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.Plane
import OAI.NumberTheory.Transcendence.Schanuel.TensorHeight.Amplification

/-!
# Existence of a profile with a height obstruction

For each number field in ℂ containing i, we construct a tight conic
profile satisfying the height condition used in the Schanuel proof.
-/

@[expose] public noncomputable section

namespace OAI.NumberTheory.Transcendence.Schanuel.TensorHeight

theorem HeightObstruction.of_estimates : Cube.Amplification → HeightObstruction := by
  intro cube K _ _
  obtain ⟨H, metric, square, v, tight, conic, eq⟩ := cube K K.subtype
  exact ⟨v, tight, conic, H, fence_plane H
    (fun f => fence_square H metric square f), eq⟩

end OAI.NumberTheory.Transcendence.Schanuel.TensorHeight
