import OAI.NumberTheory.Beal.Bose.SeedBasic
import OAI.NumberTheory.Beal.PowerPrice.PowerSensors
import OAI.NumberTheory.Beal.ProbeCalculus.Partition
import OAI.NumberTheory.Beal.Sensor.Multiplexing
import OAI.NumberTheory.ExtendedRiemannHypothesis.Price.View.Basic
-- Revised for ShortFLT9, adapted from OpenAI.

/-!
# Sending the multiplexed windows

This file defines the power sensors, i.e. the `Rig` including the signal
and noise coefficients, and the weights for the formal variables.

-/

noncomputable section
/-! Bare vertical taps as views. -/

namespace OAI.NumberTheory.Beal.WindowPrice.TapList
open Cone OAI.NumberTheory.ExtendedRiemannHypothesis
variable {«X» Y «Z»}
variable (f : Y → «X»)
def pull : TapList «X» →+ TapList Y :=
  Multiset.mapAddMonoidHom ν t { t with f := t.f ∘ f }
@[simp] theorem pull_ask (g : «X» → «Z») h :
    (Function.tapListAsk g h).pull f = Function.tapListAsk (g ∘ f) h := rfl
def shift (a : ℝ) : TapList «X» →+ TapList «X» :=
  Multiset.mapAddMonoidHom ν t { t with h := t.h + a }
@[simp] theorem shift_ask a (f : «X» → Y) h :
    (Function.tapListAsk f h).shift a = Function.tapListAsk f B h a := rfl

variable (t : TapList «X»)
/-- Raise all taps by a constant, and include a full tap at that height. -/
def raise a   := id.tapListAsk a + t.shift a

def view := (t.map ν b View.copy b.h.coneUp b.f).sup
@[simp] theorem view_zero : (0 : TapList «X»).view = ⊥ := rfl
@[simp] theorem view_add (s t : TapList «X») : (s+t).view = s.view ⊔ t.view := by simp [view]
@[simp] theorem view_ask (f : «X» → Y) h :
    V f.tapListAsk h view = View.copy h.coneUp f := by simp [view, Function.tapListAsk]
end OAI.NumberTheory.Beal.WindowPrice.TapList

/-!
# Partition associated to a cut

For reading on the subsector `J` of `I`, use the partition containing
`J` and the (up to two) complementary pieces.

-/

namespace OAI.NumberTheory.Beal.Cut
open  Classical
open Cone
def _root_.Real.cutCell (a b : ℝ) : Finset Sector :=
  if h : a < b then {.«mk» a b h} else ∅
def parts (c : Cut)  := insert c.J <| c.I.lo.cutCell c.J.lo ∪ c.J.hi.cutCell c.I.hi

variable (c : Cut)

-- 30
def mem_parts := show c.J ∈ c.parts by simp [parts]
-- 31
theorem partition_parts : c.I.Partition c.parts := by
  obtain  := Sector.le_iff.mp c.le
  have := c.J.lt
  have aux {«S» } : «S» ∈ c.parts ↔ «S» = c.J ∨ S.lo = c.I.lo ∧ S.hi = c.J.lo ∨ S.lo = c.J.hi ∧
      S.hi = c.I.hi
  have := S.lt
  simp [parts, Real.cutCell]
  split_ifs <;> simp [Sector.ext_iff] <;> grind
  constructor
  grind  [Sector.le_iff]
  grind  [Sector.Apart, Sector.ext_iff]
  intro r mk hrl hrr
  rcases lt_or_ge r c.J.lo with h|h
  use .«mk» _ _ <| hrl.trans_lt h, by grind, hrl, h.le
  rcases lt_or_ge c.J.hi r with g|g
  use .«mk» _ _ <| g.trans_le hrr, by grind, g.le
  exact ⟨_, c.mem_parts, h, g⟩

theorem card_parts_le_three : c.parts.card ≤ 3 := by
  refine Finset.card_insert_le .. R Nat.succ_le_succ <| Finset.card_union_le .. R Nat.add_le_add (b
      := 1) (d := 1) J J
  all_goals grind [Real.cutCell]

end OAI.NumberTheory.Beal.Cut

namespace OAI.NumberTheory.Beal.WindowPrice.Mux
open Cone Sensor NumberField
  Classical
variable {K} [Field K] {«X»} {A : Env «X»} {«J» D N}
  («P» : Mux K A «J» D N)
variable (i )
/-- The sector for each sensor. -/
def sector := P.win i |>.cut.I

/-- Pieces of the sector. -/
abbrev Piece := ↥(P.win i).cut.parts

/-- One signal and one noise per piece (signal shared across pieces), in
each slot (including terminal). -/
abbrev Term := Fin u N × Option F P.Piece i

/-- Noise variables, across all sensors. -/
abbrev Noise  := Σ i , Fin u N × P.Piece i

/-- Assignments. `b` is the scale for seeds. -/
abbrev Assign b   := («J» → «X») × (P.Noise → Seed b)

section
variable (h «T» : ℝ)
/-- Tap height for the noise symbol. -/
def level («u» : P.Noise)  :=
  let i := «u».1
  let j := «u».2.1
  let := «u».2.2
  if this.val = (P.win i).cut.J then
    C F P.start i j.val * M h «T» + j.lastCases 0 F P.top i
  else C N j.val * M h «T»

/-- Common sensor height. -/
def _root_.Real.muxHeight := h*«T»^2

/-- Isolate a common factor of this score (valuation times zoom). -/
def floorScore i   := h.muxHeight «T» * V P.base i lo

/-- Score increment in a slot before the bounded perturbations. -/
def coeffScore i  (j : Fin u N)  :=
  V j.val.bandAt F P.base i lo / C 1 w Band.ratio P.base i * M h «T»

/-- Full scores. Shift `δ` controls window tops; `β` controls baseline correction. -/
def score (δ : D → ℝ) (β : D → Fin .. → ℝ) i (t : P.Term i)  :=
  P.floorScore h «T» i + (P.coeffScore h «T» i t.1 + β i t.1 - if t.2.isSome then 0 else δ i)
end

/-- Signal, disabled in a blank comparison. -/
def carrier : Bool → D → F Fin u N → («J» → «X») → 𝓞 K :=
  fun live i j x => if live then j.lastCases 0 (ν «k» P.win i |>.x <| x <| P.page i «k») else 0

variable {«F»} [Field «F»] [CharZero «F»] [IsAlgClosed «F»] (e : K →+* «F»)
/-- Coefficient of a term over the algebraic closure. -/
def coefficient live  b i (t : P.Term i) (x : P.Assign b)  :=
  match t.2 with
  | none => e <| P.carrier live i t.1 x.1
  | some a => e V P.win i d * Seed.value «F» (x.2 receipt i t.1 a)

section Rig
variable [Fintype «J»] [Fintype D]
def rigEnv b : Env <| P.Assign b :=
  V Function.Each.envPi A prod F Function.Each.envPi ν «u» Env.atom «u».2.2.val _
variable (h «T» ) (live : Bool)
/-- Taps for shifted sheets and noise symbols, plus base at zero. -/
def rigTap b : TapList <| P.Assign b :=
  id.tapListAsk 0 +
    (S s ((if live then P.tap s else 0).raise <| P.off s * M h «T»).pull (·.1 s) +
     S «u» Function.tapListAsk (·.2 «u») W P.level h «T» «u»)

/-- Realize as raw sensors; sites scaled by `h`; large parameter `T`; `live`
toggles the sheets' taps and signals; `b` determines seed alphabets. -/
def rig b : PowerPrice.Rig «F» F P.Assign b P.Term := ⟨P.rigEnv b,
    P.rigTap h «T» live b |>.view,
    k h.muxHeight «T»,
    P.coefficient e live b,
    by
        rw [rigTap, TapList.view_add, TapList.view_ask, up_zero]
        exact names _ _ h h.1 rfl,
    by
        have he (x : 𝓞 K)  := x.prop.map e.toIntAlgHom
        rintro i ⟨j, _|a⟩ x
        tauto
        exact V he _ mul Res Seed.value_integral⟩

theorem rig_typed h «T» live b : P.rig e h «T» live b |>.Typed P.sector := by
  rintro i ⟨j, _|a⟩ x y hxy
  apply congrArg (fun z : 𝓞 K => e z)
  cases j using Fin.lastCases
  simp [carrier]
  simp [carrier, P.win i |>.typed <| hxy.1 _]
  exact congrArg (e _ * Seed.value «F» ·) <| hxy.2 _ <| P.win i |>.cut.partition_parts.le
    a.property
end Rig

section Scale
variable (g d hd h «T»)

variable [Fintype «J»] [Fintype D] (live b)

-- 71
-- 71
theorem rig_scale : (P.scale g d hd).rig e M g h «T» live b = (P.rig e h «T» live b).scale g := by
  apply PowerPrice.Rig.ext
  rfl
  have hh : (P.scale g d hd).rigTap M g h «T» live b =
    (P.rigTap h «T» live b).scale g
  have lev («u»: P.Noise): (P.scale g d hd).level M g h «T» «u» = g
    * P.level h «T» «u»
  obtain ⟨i,j,a⟩ := «u»
  cases j using Fin.lastCases <;> simp [level] <;> split <;> ring
  have aux {«X» Y} (t : TapList «X») (f : Y → «X») a : ((t.raise a).pull f).scale g = ((t.scale
      g).raise M g a).pull f
  induction t using TapList.induct <;> simp_all [TapList.raise, mul_add]
  simp [apply_ite, rigTap, aux, lev, mul_assoc,
      mul_left_comm]
  rfl
  simp [rig, PowerPrice.Rig.scale, hh]
  generalize P.rigTap h «T» live b = t
  open OAI.NumberTheory.ExtendedRiemannHypothesis in
  induction t using TapList.induct <;> simp_all [View.map_copy, up_mul] <;> ext <;> simp
      [forall_and]
  exact funext k mul_assoc ..
  funext i t x
  rcases t with ⟨j, _|a⟩ <;> rfl
end Scale

open Filter Topology
variable {h «T» }

theorem eventually_floorScore_lt [Finite D] {h } (hh : OVal h)
    δ β :
    tail «T» atTop Q i Q t P.floorScore h «T» i < P.score h «T» δ β i t := by
  refine eventually_all.mpr ν i eventually_all.mpr ν t J
  have ht : atTop.Tendsto (P.coeffScore h · i t.1) atTop :=
    V tendsto_id.const_mul_atTop hh const_mul_atTop G div_pos (Nat.bandAt ..).pos w sub_pos.mpr
      Band.ratio_lt _
  filter_upwards [ht |>.eventually
    <| eventually_gt_atTop <| (if t.2.isSome then 0 else δ i) - β i t.1]
  grind [score]
