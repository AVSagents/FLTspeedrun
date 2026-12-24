import OAI.M83
-- Revised for ShortFLT9, adapted from OpenAI.

namespace OAI.NumberTheory.Beal.Cone.Leg
variable {L «X» ι}
variable (s) («M» : ι → Leg L «X»)

theorem place_sum a :
    (fee i  s «M» i).atSite a = fee i  s V «M» i atSite a :=
  map_sum (⟨⟨ν m m.atSite a, atSite_zero _⟩,
    k k atSite_add ..⟩ : Leg .. →+ Body ..) ..

