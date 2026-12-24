import OAI.NumberTheory.Beal.Gauss.LocalModel
import OAI.NumberTheory.Beal.PowerPrice.Zoom
import OAI.NumberTheory.Beal.ScaledModel.Rate
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Beal.PowerPrice
open Gauss Cone Degree OAI.NumberTheory.Transcendence.Arith Finset Asymptotic Filter Real
variable {«S»} [Fintype «S»]

  {A «B» } [Field A] [Field «B»] {ι : «S» → Type} [Fintype.Each ι]
namespace Rig
variable {«X»} [Finite «X»] («R» : Rig A «X» ι)
  (p : PriceAt «B») (e z s) (a b : «S» → ℕ → ℝ)

variable [DecidableEq «S»]
def rest  :=
  PriceModel.bodyView _ R.tap + ∑ t ∈ univ.erase s, (R.leg p e z t <| a t).atSite w Real.coneUp
      R.top t

end Rig

variable [PenaltyTheory]
  {K} [Field K] [NumberField K]
  {e : K →+* A} {«P» : System e} («Z» : Zoom «P»)
  {«X» : ℕ → Type} («R» : Q n Rig A F «X» n ι) [Finite.Each «X»] [Nonempty.Each «X»]
  («Q»)

