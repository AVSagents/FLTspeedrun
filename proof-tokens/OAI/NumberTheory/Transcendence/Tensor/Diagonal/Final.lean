import OAI.NumberTheory.Transcendence.Tensor.Diagonal.GrammarSpec
import OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host
-- Revised for ShortFLT9, adapted from OpenAI.

/-!
# Modular tensor diagonal: final step

The contradiction needs no optimization of parameters: both phases work
pointwise at every sufficiently large scale and preserve dependence on the
entire input (compression itself may be nonconstructive). Thus after doing
both phases we can set the input by diagonalization.

-/
namespace OAI.NumberTheory.Transcendence.Tensor.Diagonal
def PhaseA  :=
  E «T» Q s «T» ≤ s.T →
    ∀ «F» : Host s, F.Fast →
      ∃ A : Soup s, A.SmallA ∧ A.FastA ∧ Q x Near cap 1 4 F F.val x <| A.val x

def CompressionImpliesPhaseA  := HasCompression → PhaseA
def CompressionImpliesPhaseB  := HasCompression → PhaseB
