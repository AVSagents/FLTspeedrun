-- Revised for ShortFLT7.
import Height
import OAI.NumberTheory.Beal.SpectralBound.Inequality
import OAI.NumberTheory.Beal.Cyclic.LocalEstimate
import OAI.NumberTheory.Beal.Cyclic.Bridge

import Factor
import Mathlib.NumberTheory.FLT.Three
import Mathlib.NumberTheory.FLT.Four

set_option autoImplicit false

namespace OAI.NumberTheory.Beal

/-- The sole input from the diagonal argument is the four-terminal obstruction. -/
theorem flt_of_noCrossing (hc : OAI.NumberTheory.Transcendence.Tensor.Diagonal.NoCrossing) :
    FermatLastTheorem := by
  have global := Cyclic.global_of_spectral (Spectral.inequality hc) Cyclic.localBridge
  apply FermatLastTheorem.of_odd_primes
  intro p hp ho
  have alt : p = 3 ∨ 5 ≤ p := by
    have := hp.two_le
    obtain ⟨k,hk⟩ := ho
    omega
  rcases alt with rfl | h
  · exact fermatLastTheoremThree
  apply fermatLastTheoremWith_of_fermatLastTheoremWith_coprime
  intro a b c ha hb _ hg eq
  have ab : (a^p).Coprime (b^p) := by
    apply Nat.coprime_of_dvd
    intro q hq qa qb
    have qc : q ∣ c^p := eq ▸ dvd_add qa qb
    have hd : q ∣ Finset.gcd {a,b,c} id := by
      rw [Finset.dvd_gcd_iff]
      simp [hq.dvd_of_dvd_pow qa, hq.dvd_of_dvd_pow qb, hq.dvd_of_dvd_pow qc]
    exact hq.not_dvd_one (hg ▸ hd)
  replace ha := Nat.pos_of_ne_zero ha
  replace hb := Nat.pos_of_ne_zero hb
  exact no_small_fermat ha hb hp h eq (Cyclic.Fiber.fermat_bound global ha hb ab eq.symm h)

end OAI.NumberTheory.Beal
