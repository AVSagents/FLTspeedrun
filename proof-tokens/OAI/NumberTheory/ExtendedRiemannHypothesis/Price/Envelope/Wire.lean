import OAI.M242
import OAI.NumberTheory.ExtendedRiemannHypothesis.Price.Joint.Convex
import OAI.NumberTheory.Transcendence.Schanuel.ThermalPrice.CompactSelection
-- Revised for ShortFLT9, adapted from OpenAI.

/-!
# Wire calibration by concatenation

Given a test tensor, we select a point winning on it (the product
formula inequality) while simultaneously attaining the correct
prices on **all wires**, at all places under consideration.

Use the spending trick of
`OAI.NumberTheory.Transcendence.Schanuel.ThermalPrice.CompactSelection`.
We have a compact point space and a family of winning-somewhere
scores, both equipped with translation actions. To select such a
point, it suffices to check that the (nonpositive) balance of a wire
is spendable: some sum of translates dominates a score, with
error arbitrarily small per term. Indeed take n copies exactly
end-to-end; the sum dominates the balance of one long wire
because of concatenation and additivity of distance. To pay also
for its archimedean contribution to the score is a bounded
additional cost (independent of n).

Our point transition here differs from using a single
translation-invariant local price; we use an entire compact space
of candidates acted on by all translations.
-/

noncomputable section
open OAI.NumberTheory.Transcendence Tensor
namespace OAI.NumberTheory.ExtendedRiemannHypothesis
variable {K} [Field K]

namespace FlexPrice
variable {«S» «R»} {v : AbsoluteValue K ℝ} (p : FlexPrice «S» v)
/-- Pull back a flexible price along a function on sites. -/
def onSites (f : «R» → «S») : FlexPrice «R» v where
  val L «T» := p.val F L.map f «T»
  ultra := p.ultra
  val_eq_bot := p.val_eq_bot
  val_tmul L «M» «T» U := by rw [Layout.map_prod, p.val_tmul]
  val_smul L c «T» := p.val_smul ..
  mono_kernel hk hi he := p.mono_kernel (by simpa [Layout.map_prod] using hk.map f) hi he

end FlexPrice

namespace Envelope
variable {v : AbsoluteValue K ℝ} {H}
variable (H : ColdPrice K)
/-- Wire prices are attained in full. -/
def _root_.OAI.NumberTheory.ExtendedRiemannHypothesis.ColdPrice.WireTight (p : FlexPrice Plane v)
    :=
  ∀ a b «X» [Finite «X»] [Nonempty «X»],
    p.val W Layout.wire a b «X» G wire «X» K = H.val W Layout.wire a b «X» G wire «X» K

namespace Setting
open Schanuel.ThermalPrice
variable [NumberField K] («C» : Setting K) {«X»} [Finite «X»]
def shift : Plane → C.Space → C.Space := names z p v mk ((p v).val.onSites (· + z)) by
  have hp := (p v).property
  apply admissible_of_crude
  intro «X» _ L «T»
  by_cases h : «T» = 0
  simp_all
  simpa [FlexPrice.onSites,C.H.val_eq_real _ h,C.H.translation] using hp.1 (L.map (· + z)) «T»
  intro s hs
  let := s.image (· + z)
  apply FlexPrice.Fold.crude _ <| C.H.width_nonneg this <| hs.image _
  intro «X» I _ _ L hL «T»
  apply hp.2 this <| hs.image _ ..
  rw [Layout.supp_map]
  rintro _ ⟨_,hx,he⟩
  grind
lemma balance_shift L («T» : «X» → K) p z :
    C.balance L «T» G C.shift z p = C.balance F L.map (· + z) «T» p := by
  unfold balance gap
  rw [C.H.translation]
  rfl

def scoreSystem : ScoreSystem Plane C.Space where
  shift := C.shift
  base p := by
    funext
    simp [shift,  FlexPrice.onSites, show (·) = id from rfl]
  compose a b p := by
    funext
    simp [shift,  FlexPrice.onSites, ← Layout.map_comp]
  score := C.scores
  stable hf z := by
    obtain ⟨«X», _, L, «T», hT, ht, rfl⟩ := hf
    use «X», inferInstance, L.map (· + z), «T», hT, ht
    funext
    simp [score, C.balance_shift]
  win := C.win

variable («X») [Nonempty «X»]

abbrev wireBal a b := C.balance W Layout.wire a b «X» <| wire «X» K

