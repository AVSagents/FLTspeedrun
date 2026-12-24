import OAI.NumberTheory.Beal.ProbeCalculus.ReadingLaws
-- Revised for ShortFLT9, adapted from OpenAI.

namespace OAI.NumberTheory.Beal.ProbeCalculus.Read
open Cone
variable {ι «u»} {L : Series «u»} {«X» : ι → Type}
  [Finite.Each «X»] [Nonempty.Each «X»] {A : Env.Each «X»} {t}
theorem _root_.LE.le.raise_bot : Z t → (⊥ : Read L A).raise t = t.coneUp.readTap k id := by
  intro ht
  apply Read.ext
  intro «W» x ha
  rw [ht.sees_raise, World.sees_bot, ha.assigns_shift_iff,
    neg_neg, World.sees_tap, and_iff_right ha]
  rfl

