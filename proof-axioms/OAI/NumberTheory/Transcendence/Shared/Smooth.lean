module -- Omitted unused declarations for ShortFLT, adapted from OpenAI.

public import Mathlib.RingTheory.RingHom.Smooth
import Mathlib.RingTheory.Smooth.Field
import Mathlib.RingTheory.KrullDimension.Zero
import Mathlib.RingTheory.LocalProperties.Reduced
public import Mathlib.RingTheory.Spectrum.Prime.Jacobson
import Mathlib.RingTheory.Smooth.IntegralClosure

/-!
# Further lemmas on smoothness

* Generic smoothness in characteristic zero.
* Smoothness of morphisms with transitive symmetry.
* Preservation of reducedness.
-/

public section

namespace OAI.NumberTheory.Transcendence

open Function

variable {R S : Type*} [CommRing R] [CommRing S]

section Generic

-- Also used privately in Shared.FieldDerivation.
theorem formallySmooth_charZero (K L : Type*) [Field K] [Field L] [Algebra K L] [CharZero L] :
    Algebra.FormallySmooth K L := by
  obtain ⟨s, hs⟩ := exists_isTranscendenceBasis K L
  have := hs.isAlgebraic_field
  exact Algebra.FormallySmooth.of_algebraicIndependent_of_isSeparable hs.1


end Generic


section Reduced

open Polynomial TensorProduct

variable (R S) [Algebra R S]

end Reduced

end OAI.NumberTheory.Transcendence
