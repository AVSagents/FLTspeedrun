module -- Omitted unused declarations for ShortFLT, adapted from OpenAI.

public import OAI.NumberTheory.ABC.Witt.Vec

/-! # Functoriality of the Teichmüller lift -/

public section
namespace OAI.NumberTheory.ABC.Witt.W

variable {p s : ℕ} {R A : Type*} [CommRing R] [CommRing A] [Fact p.Prime]

@[simp] theorem map_teich {F : Type*} [FunLike F R A] [RingHomClass F R A]
    (f : F) (x : R) :
    map (p := p) (s := s) f (teich x) = teich (f x) := by
  ext j; simp only [slot_map, slot_teich]; split
  · rfl
  · exact map_zero _

end OAI.NumberTheory.ABC.Witt.W
