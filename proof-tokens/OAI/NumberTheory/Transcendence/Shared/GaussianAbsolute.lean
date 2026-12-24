import FLT.Terms
-- Revised for ShortFLT9, adapted from OpenAI.

/-!
# Absolute first moment of the standard Gaussian

Port of `OAI/LinearAlgebra/SpectralBooks/GaussianAbsolute.lean` (November
release of OpenAI; Apache License 2.0; see LICENSE). Changed for this
library including module mode and namespace.
-/
namespace OAI.NumberTheory.Transcendence
open MeasureTheory ProbabilityTheory Real Set
