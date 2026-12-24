import OAI.NumberTheory.Beal.Cyclic.Directions
import OAI.NumberTheory.Beal.WeightedSum
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Beal.Cyclic.Bridge
open Spectral Weighted NumberField OAI.NumberTheory.Transcendence.Arith
  Filter  Real Shape
  ComplexConjugate  BigOperators
variable {K : Type} [Field K] [NumberField K]
section
def _root_.RingHom.bridgeSize (σ : K →+* ℂ) (y : Fin 2 → K)  := Function.shapeQ (σ <| y ·)

def size_pos σ {y : Fin 2 → K} : y ≠ 0 → OVal RingHom.bridgeSize σ y := by
  intro hy
  apply Ne.Q_pos
  let mk i hi := Function.ne_iff.mp hy
  exact Function.ne_iff.mpr mk i map_ne_zero σ |>.mpr hi

/-- Double logarithmic height with chosen metric. -/
def _root_.Function.bridgeHt (y : Fin 2 → K)  :=
  𝔼 σ , log G RingHom.bridgeSize σ y - 2 * Function.wsum (Function.spectralDelta · y)

open  nonZeroDivisors
/-- For rational fourth powers, all the possible conjugates have the same norm. -/
structure Framed (y : Fin 2 → K) (L : ℝ)  where
  ne_zero : y ≠ 0
  factor : L = 4.001
  data : ∃ «w» z , Root «w» ∧ y = Fin.shapeRow «w» z ∧
    ∀ τ : Gal(K/ℚ), τ z^4 = z^4

variable {ι : Type} [Fintype ι]
def _root_.Function.bridgeLift (x : Fin 2 → 𝓞 K) : Fin 2 → K := (x ·)
def _root_.Function.bridgeOrbit (v : ι → Fin 2 → 𝓞 K) i   :=
  ∀ τ : Gal(K/ℚ), E j Q «k» v j «k» = τ G v i «k»
variable (σ : K →+* ℂ)
def _root_.RingHom.bridgeOuter (y : Fin 2 → K) r t   := conj w σ y r * σ F y t
def _root_.RingHom.bridgeGram (v : ι → Fin 2 → 𝓞 K)  :=
  1 + Matrix.of μ r t S j σ.bridgeOuter w Function.bridgeLift v j r t
abbrev «J» := Bool × Bool × Bool
def _root_.OAI.NumberTheory.Beal.Cyclic.Bridge.J.bridgeRows («w» z : K) (j : «J») :=
  let := bif j.2.2 then «w»*z else z
  Fin.shapeRow (bif j.1 then -«w» else «w») <| bif j.2.1 then -this else this

def base : «J» := (false, false, false)

def _root_.RingHom.bridgeRebate (y : Fin 2 → K) σ  («M» : Matrix F Fin 2 F Fin 2 ℂ)  :=
  log ‖M.det‖ / 2 - log G RingHom.bridgeSize σ y
def _root_.OAI.NumberTheory.Beal.Band.bridgeCharge band  («F» : Spectral.Flag) c   := F.psi band -
    F.w * c

variable [IsGalois ℚ K] [IsTotallyComplex K] (hsi : SpectralInequality)
include hsi

end

def _root_.OAI.NumberTheory.Beal.Spectral.Flag.bridgeDepth (A : Spectral.Flag) (y : Fin 2 → K) v
    :=
  -log w v.abv A.cross y - y.spectralDelta v

variable {y : Fin 2 → K}

structure Admissible (q : ℝ) hq
    y («F» : FinPlace K → Spectral.Flag) (g : FinPlace K → ℝ)  where
  fits : Q v «F» v |>.Fits v y
  cross : Q v OVal V «F» v «w» → V «F» v cross y ≠ 0
  credible : Q v Credible F «F» v w Flag.shapePenalty «F» v q hq <| g v
  finite : tail v cofinite V «F» v Null

namespace Admissible
variable {q hq «F» g}

open  Classical

end Admissible

def _root_.OAI.NumberTheory.Transcendence.Arith.FinPlace.bridgeLp (v : FinPlace K) := log
    v.resPrime.val

lemma _root_.Function.HasFiniteSupport.total_primes K [Field K] [NumberField K]
    {g } : g.HasFiniteSupport → Weighted.Total (fun v : FinPlace K ↦ g v.resPrime * v.bridgeLp) F
        Function.primeSum g := ν hg total_resPrime K <| hg.mul_left ν p log p.val

variable {«w» z : K} {«X» Y : ℤ} {A q}
def _root_.OAI.NumberTheory.Transcendence.Arith.FinPlace.bridgeCorr «w» z  (v : FinPlace K)  :=
    PadicAlgCl.shapeCorr F v.embedding «w» <| v.embedding z

