import Endgame
import Height
import OAI.NumberTheory.Beal.SpectralBound.Inequality
import OAI.NumberTheory.Beal.Cyclic.LocalEstimate
import OAI.NumberTheory.Beal.Cyclic.Bridge

namespace OAI.NumberTheory.Beal

/-- Fermat's Last Theorem, bypassing Beal's conjecture and its case analysis. -/
theorem _root_.fermatLastTheorem : FermatLastTheorem :=
  flt_of_bounds (Cyclic.Fiber.fermat_bounds
    (Cyclic.global_of_spectral @Spectral.inequality Cyclic.localBridge))

end OAI.NumberTheory.Beal
