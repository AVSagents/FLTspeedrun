import OAI.NumberTheory.Beal.Packet
import OAI.NumberTheory.Beal.ProbeCalculus.Tuples
-- Revised for ShortFLT9, adapted from OpenAI.

namespace OAI.NumberTheory.Beal.Packet
open  Cone ProbeCalculus
variable {ι} {«u» : Ultrafilter ι} (L)
  {K} [Field K] {q A} [Fintype A]
