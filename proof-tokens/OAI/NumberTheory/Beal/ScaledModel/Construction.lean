import OAI.NumberTheory.Beal.LocalModel.Construction
import OAI.NumberTheory.Beal.ScaledModel
-- Revised for ShortFLT9, adapted from OpenAI.

/-! Constructor for zoom laboratories. -/

noncomputable section
open NumberField  Filter Topology
  Classical
namespace OAI.NumberTheory.Beal.ScaledModel
open Cone
variable {K : Type} [Field K] [NumberField K]
  (v κ)
  {«B» : Type} [Field «B»] [CharZero «B»]
  (emb : K →+* «B»)
open RingOfIntegers

variable (hq)

/-- Zoom lab from any family of prices, given the heated absolute value
identity and an algebraic closure of the rationals in the arena field. -/
def _root_.OAI.NumberTheory.Transcendence.Arith.FinPlace.ofPrices {I } («u» : Ultrafilter I) («P» :
    I → PriceAt «B») (b t : I → ℝ)
    (b_pos : Q i OVal b i) (t_pos : Q i OVal t i) (tendsto_b : Tendsto b «u» atTop)
    (tendsto_bt : Tendsto (ν i b i * t i) «u» <| 𝓝 κ) (bt_eq : OVal κ → Q i b i * t i = κ)
    (av_emb : Q i Q x V «P» i av F emb x = v.abv x ^ t i) : ScaledModel v κ := by
  have hp z : («P» z).av v.resPrime.val < 1
  rw [← map_natCast emb, av_emb]
  exact Real.rpow_lt_one F v.abv.nonneg _ v.abv_resPrime_lt_one <| t_pos z
  exact {
    «B», emb, I, «u»
    lab i := P Nat.Primes.make F hp i hq _
    b
    t
    b_pos
    t_pos
    tendsto_b
    tendsto_bt
    bt_eq
    av_emb
    emb_mem x z j := by
      let := emb.comp <| algebraMap F 𝓞 K K
      change this x ∈ _
      rw [← basis K |>.sum_repr x, map_sum]
      apply Subring.sum_mem
      intro i hi
      rw [map_zsmul]
      apply Subring.zsmul_mem
      refine (Nat.Primes.exists_of_price _ _ F hp z hq _).choose_spec.2 _ J J j
      exact Finset.mem_image.mpr receipt _ hi rfl
      exact LocalModel.mem_O_of_isIntegral _
        <| IsIntegral.map this.toIntAlgHom <| RingOfIntegers.isIntegral _
  }
