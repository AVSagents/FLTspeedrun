import OAI.M178
import OAI.NumberTheory.Beal.ScaledModel
-- Revised for ShortFLT9, adapted from OpenAI.
namespace OAI.NumberTheory.Beal
open OAI.NumberTheory.Transcendence.Arith   Real
theorem ScaledModel.rate {K } [Field K] [NumberField K]
    {v : FinPlace K} {κ } (L : ScaledModel v κ) : L.u.degreeRate L.lab L.b := by
  obtain ⟨«C»,hC⟩ := exists_gt <| κ * -log _
  use L.tendsto_b, «C»
  filter_upwards [V L.tendsto_bt.mul_const _ eventually hC.ge_mem_nhds] with i hi
  rwa [← map_natCast L.emb, L.av_emb, log_rpow w v.abv.pos Nat.cast_ne_zero.mpr
      v.resPrime.prop.ne_zero, ← mul_neg, ← mul_assoc]
