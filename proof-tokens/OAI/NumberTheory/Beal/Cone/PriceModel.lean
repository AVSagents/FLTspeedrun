import OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Arch
-- Revised for ShortFLT9, adapted from OpenAI.

namespace OAI.NumberTheory.Beal.Cone
open OAI.NumberTheory.ExtendedRiemannHypothesis
structure PriceAt K [Field K] where
  av : AbsoluteValue K ℝ
  price : av.PlanePrice
  onto : Q x OVal x → E a av a = x

structure PriceModel where
  K : Type
  [field : Field K]
  core : PriceAt K
attribute [instance] PriceModel.field
namespace PriceAt
variable {K} [Field K] (p : PriceAt K)
def ultra := p.price.ultra

/-- The subring of integers. -/
def int : Subring K where
  carrier := {a | p.av a ≤ 1}
  one_mem' := map_one p.av |>.le
  mul_mem'  ha hb :=
    map_mul .. |>.le.trans <| mul_le_of_le_one_left F p.av.nonneg _ ha R hb
  zero_mem' := by simp
  add_mem'  ha hb := p.ultra .. |>.trans F ha.max_le hb
  neg_mem' {a} ha := by simp_all

theorem mem_int {a } : a ∈ p.int ↔ p.av a ≤ 1 := Iff.rfl
abbrev lab : PriceModel := .«mk» K p
end PriceAt

namespace PriceModel
variable (L : PriceModel)
abbrev av  := L.core.av
abbrev price : L.av.PlanePrice := L.core.price
abbrev int  := L.core.int
