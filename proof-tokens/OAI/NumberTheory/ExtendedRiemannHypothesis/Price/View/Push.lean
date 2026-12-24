import OAI.NumberTheory.ExtendedRiemannHypothesis.Price.View.Basic
import OAI.NumberTheory.ExtendedRiemannHypothesis.Price.View.Expansion
-- Revised for ShortFLT9, adapted from OpenAI.

/-!
# Pushforward and expansion identities
-/
namespace OAI.NumberTheory.ExtendedRiemannHypothesis.View
variable {«S» «X»}
theorem Separates.injective {«V» : View «S» «X»} : V.Separates → V.encode.Injective :=
  fun h x y he => h ν s Res V.rel_layout_encode F he.congrFun s
@[simp] theorem comap_encode [Finite «X»] («V»: View «S» «X»): V.layout.view.comap V.encode
    = «V»:= by
  ext; simp

@[simp] theorem supp_layout («V» : View «S» «X») : V.layout.supp = V.supp := by
  ext s
  constructor
  rintro ⟨x, y, h⟩
  obtain ⟨a,ha⟩ := Quotient.exists_rep _
  obtain ⟨b,hb⟩ := Quotient.exists_rep _
  use a, b, ν e h w ha.symm.trans V Quotient.sound e trans hb
  exact fun receipt x y h => receipt _ _ ν «k» h F Res V.rel_layout_encode «k»
