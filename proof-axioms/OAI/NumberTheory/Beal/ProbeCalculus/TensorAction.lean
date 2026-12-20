module -- Unified probe API for ShortFLT, adapted from OpenAI.
public import OAI.NumberTheory.Beal.ProbeCalculus.Definitions
public import OAI.NumberTheory.Beal.ProbeCalculus.Validity

namespace OAI.NumberTheory.Beal.ProbeCalculus
open Cone Filter
variable {ι : Type} {u : Ultrafilter ι} {L : Series u} {X : ι → Type}

public theorem Valid.shift [∀ i, Finite (X i)] [∀ i, AddCommGroup (X i)]
    {b : ∀ i, Body (L.lab i) (X i)} (h : Valid L b) (s : ι → Plane) :
    Valid L (fun i => (b i).shift (s i)) :=
  valid_shift h s
end OAI.NumberTheory.Beal.ProbeCalculus
