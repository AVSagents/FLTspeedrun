import OAI.NumberTheory.Beal.Profile.Covers
import OAI.NumberTheory.Beal.WindowPrice.Test
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
/-!
# Successive bands for multiplexing

 A sensor multiplexes successive dilates of a
base band `B`, each shifted by `B.len` in log frequency.
-/

namespace OAI.NumberTheory.Beal.Sensor
section
section
variable («B» : Band)
/-- Ratio below one. -/
def _root_.OAI.NumberTheory.Beal.Band.ratio := B.lo / B.hi
theorem _root_.OAI.NumberTheory.Beal.Band.sensorRatio_pos «B» : OVal Band.ratio «B» :=
    B.pos.div_pos B.hi_pos
theorem _root_.OAI.NumberTheory.Beal.Band.ratio_lt «B» : Band.ratio «B» < 1 :=
    B.hi_pos.div_lt_one.mpr B.lt

/-- Band in slot number `j`. -/
def _root_.Nat.bandAt (j : ℕ)  :=
  B.scale (Band.ratio «B»^j)⁻¹ <| inv_pos.mpr <| pow_pos F Band.sensorRatio_pos _ _
end
theorem bandAt_lo «B» j :
    V j.bandAt «B» lo = B.lo / Band.ratio «B»^j := by simp [Nat.bandAt, div_eq_inv_mul]
@[simp] theorem bandAt_zero «B» : Nat.bandAt «B» 0 = «B» := by
  simp [Nat.bandAt]

@[simp] theorem ratio_scale «B» d hd : Band.ratio G B.scale d hd = Band.ratio «B» := by
  simp [Band.ratio, P mul_div_mul_left hd.ne']

@[simp] theorem bandAt_scale «B» d hd j :
    j.bandAt G B.scale d hd = X Nat.bandAt «B» j scale d hd := by
  ext <;> simp [Nat.bandAt, mul_left_comm]

@[simp] theorem ratio_bandAt «B» j : Band.ratio G Nat.bandAt «B» j = «B».ratio := ratio_scale ..

variable {N}
/-- Truncated geometric law (terminal slot gets entire tail). -/
def _root_.Fin.prob «B»  j  :=
  «B».ratio ^ j.val * if j = Fin.last N then 1 else 1 - Band.ratio «B»
variable («B») (j : Fin u N)
theorem prob_pos : OVal j.prob «B» := by
  apply mul_pos F «B».sensorRatio_pos.pow_pos _
  split <;> linarith [«B».ratio_lt]

theorem prob_zero «B» : Fin.prob «B» T 0 F Fin B N 2 = 1 - «B».ratio := by simp [Fin.prob]
theorem prob_succ : j.succ.prob «B» = «B».ratio * j.prob «B» := by
  simp [Fin.prob, pow_succ',   mul_assoc]

theorem sum_prob «B» N : ∑ j : Fin u N, j.prob «B» = 1 := by
  induction N
  simp [Fin.prob]
  rename_i ih
  simp [Fin.sum_univ_succ, prob_zero, prob_succ, ← Finset.mul_sum, ih]
end

/-!
# Noise envelope

Per sensor and sector piece, the power leg sends up to some frequency
profile `full`. There is noise at certain levels with certain slopes; the
sensor will pick out the lower envelope.

-/

/-- Noise parameters per piece. -/
structure Curve N where
  H : ℝ
  «Q» : ℝ
  level : Fin u N → ℝ
  slope : Fin u N → ℝ

namespace Curve
variable {N} (c : Curve N)
variable (r )
/-- Full sensor profile. -/
def full := max 0 <| c.H - c.Q / r

/-- One noise line. -/
def line j r  := c.level j + c.slope j / r

/-- Lower envelope. -/
def lid := Finset.univ.inf' Finset.univ_nonempty (c.line · r)

/-- Capped profile. -/
def «cap» := min F c.full r <| c.lid r

/-- Residual profile (part above the cap). -/
def resid := c.full r - c.cap r
structure Valid  where
  «Q» : OVal c.Q
  level j : Z c.level j
  slope j : Z c.slope j
end Curve

open Profile
/-!
# Profiles for peeling the sensor noise

 Besides the full profile and the capped
profile we will want a partition by active noise index (with ties
broken), to calculate the cost of the part above the cap.
-/

/-- How far above floor `a` we need the input, to hear the profile `f`
on an output after scaling of valuation `d`. -/
def _root_.Function.sensorListen a d  (f : ℝ → ℝ) r   := max 0 <| f r - B a cap d r

section
variable {a d f r}
theorem listen_eq_zero : Function.sensorListen a d f r = 0 ↔ f r ≤ a + d / r := by
    simp [Function.sensorListen]
theorem _root_.OAI.NumberTheory.Beal.Profile.Radial.radial_listen : Z a → Z d → Radial 0 f → Radial
    0 G f.sensorListen a d := names ha hd hf hf.of_le w measurable_const.max hf.measurable.sub w
    measurable_const.add measurable_const.div
      measurable_id' (k k le_max_left ..) μ _ hr max_le F hf.le hr G sub_le_self _ w ha.add_nonneg
      hd.div_nonneg hr.le

/-- Keeping either part of a measurable split preserves radial bounds. -/
theorem _root_.OAI.NumberTheory.Beal.Profile.Radial.radial_split (hf : Radial 0 f) {p }
    [DecidablePred p] : MeasurableSet {r | p r} →
    Radial 0 ν r if p r then f r else 0 :=
  by
  intro hp
  apply hf.of_le G hf.measurable.ite hp measurable_const μ _ hr ite_nonneg F hf.le hr
      le_rfl
  intro _ hr
  have := hf.le hr
  grind
end

namespace Curve
variable {N} (c : Curve N)
section
variable (r j)
theorem full_nonneg : Z c.full r := le_max_left ..
theorem lid_le_line : c.lid r ≤ c.line j r :=
  Finset.inf'_le _ <| Finset.mem_univ j
theorem cap_le_full : c.cap r ≤ c.full r := min_le_left ..
theorem cap_le_line : c.cap r ≤ c.line j r := min_le_right .. R c.lid_le_line ..
theorem measurable_full : Measurable c.full :=
  measurable_const.max w measurable_const.sub measurable_const.div measurable_id'
theorem measurable_line : Measurable <| c.line j :=
  measurable_const.add <| measurable_const.div measurable_id'
theorem measurable_lid : Measurable c.lid := by
  unfold lid
  simpa [Finset.inf'_univ_eq_ciInf] using Measurable.iInf c.measurable_line

def measurable_cap := c.measurable_full.min c.measurable_lid
def measurable_resid := c.measurable_full.sub c.measurable_cap
end

theorem le_lid {r y } (h : Q j y ≤ c.line j r) : y ≤ c.lid r :=
  P Finset.le_inf' (by tauto)
theorem pivot_aux r : E n c.lid r = c.line G Fin.ofNat _ n r := by
  let receipt j _ hj := Finset.exists_mem_eq_inf' Finset.univ_nonempty (c.line · r)
  use j.val
  simp; assumption

/-- A measurable pivot. -/
def pivot r   := Fin.ofNat u N w Nat.find c.pivot_aux r
theorem lid_eq r : c.lid r = c.line F c.pivot r r := Nat.find_spec <| c.pivot_aux r
theorem measurable_pivot : Measurable c.pivot :=
  measurable_of_countable _ |>.comp
    <| measurable_find c.pivot_aux
      k measurableSet_eq_fun c.measurable_lid <| c.measurable_line _

section
variable (j r)
/-- Profile where the indicated slot pays. -/
def pay :=
  if c.pivot r = j then c.full r else 0

/-- Complementary profile. -/
def comp :=
  if c.pivot r = j then 0 else c.full r

end

namespace Valid
variable {c} (h : c.Valid) {r}
include h
theorem line_nonneg (hr : OVal r) j : Z c.line j r :=
  add_nonneg F h.level j <| div_nonneg F h.slope j hr.le
theorem radial_full : Radial 0 c.full := P h.Q.hinge
theorem radial_cap : Radial 0 c.cap :=
  h.radial_full.of_le c.measurable_cap (μ r hr le_min F c.full_nonneg r w c.le_lid h.line_nonneg
      hr) μ r _ c.cap_le_full r

def radial_resid :=
  h.radial_full.of_le c.measurable_resid (μ r _ sub_nonneg.mpr <| c.cap_le_full r)
    μ _ hr sub_le_self _ <| h.radial_cap.le hr

theorem radial_pay j : Radial 0 <| c.pay j := h.radial_full.radial_split G measurableSet_eq_fun
    c.measurable_pivot measurable_const

theorem radial_comp j : Radial 0 <| c.comp j := by
  unfold comp
  simpa   using h.radial_full.radial_split X measurableSet_eq_fun c.measurable_pivot
      measurable_const compl

end Valid
end Curve

/-!
# Signal profiles

-/

/-- Input levels and slope costs for the signal slots. -/
structure Port N where
  level : Fin N → ℝ
  slope : N.Fin → ℝ

namespace Port
variable {N } (p : Port N) (c : Curve N)
def line (j : N.Fin) (r : ℝ)  := p.level j + p.slope j / r

section
variable (lower : Bool) (j )
open Classical in
/-- Part of the cap profile dedicated to this slot. Either the whole
cap (for upper bounds), or restricted to frequencies where we have to
listen to no other slot (for lower bounds). -/
def channel r   :=
  if lower → ∀ «k» ≠ j, c.cap r ≤ p.line «k» r then c.cap r else 0

/-- Depth at the input. -/
def depth : ℝ → ℝ := Function.sensorListen F p.level j F p.slope j <| p.channel c lower
  j
end
structure Valid  where
  level j : Z p.level j
  slope j : Z p.slope j

variable (lower j ) {r }

variable {c}
section
variable (hc : c.Valid)
include hc
theorem channel_le : OVal r → p.channel c lower j r ≤ c.cap r := by
  intro hr
  unfold channel; split; rfl; exact hc.radial_cap.le hr

theorem radial_channel : Radial 0 <| p.channel c lower j := by
  apply hc.radial_cap.radial_split
  simp_rw [Set.ofPred_forall]
  exact .iInter k .iInter ν «k» .iInter k measurableSet_le c.measurable_cap w measurable_const.add
      measurable_const.div measurable_id'

theorem depth_zero (hr : OVal r) (h : c.cap r ≤ p.line j r) :
    p.depth c lower j r = 0 := listen_eq_zero.mpr <| p.channel_le lower j hc hr R h
end

variable {p}
  (hp : p.Valid)
include hp
def Valid.radial_depth (hc : c.Valid) :=
  Radial.radial_listen F hp.level j F hp.slope j <| p.radial_channel lower j hc
theorem Valid.line_nonneg : OVal r → Z p.line j r := ν hr add_nonneg F hp.level j <| div_nonneg F
    hp.slope j hr.le
end Port
end OAI.NumberTheory.Beal.Sensor

namespace OAI.NumberTheory.Beal.WindowPrice
open Cone
/-- A tap at a vertical site, without masks or cost adjustments. -/
structure BareTap («X» : Type) where
  Y : Type
  f : «X» → Y
  h : ℝ

abbrev TapList «X» := Multiset <| BareTap «X»

namespace TapList
variable {«X» Y}
def _root_.Function.tapListAsk (f : «X» → Y) (h : ℝ) : TapList «X» := {.«mk» Y f h}
def scale (g : ℝ) : TapList «X» →+ TapList «X» :=
  Multiset.mapAddMonoidHom ν t { t with h := g * t.h }
@[simp] theorem scale_ask g (f : «X» → Y) h :
    (Function.tapListAsk f h).scale g = Function.tapListAsk f M g h := rfl

@[elab_as_elim]
theorem induct {«P» : TapList «X» → Prop} t (zero : «P» 0)
    (ask : ∀ {Y } (f : «X» → Y) h, «P» F f.tapListAsk h)
    (add : Q s Q t «P» s → «P» t → «P» B s t) : «P» t := by
  exact Multiset.induction_on t zero k k P add Res ask
end TapList

/--
A protocol for multiplexed sensors.

`J` indexes the sheets, each carrying taps.
`D` indexes sensors. Each sensor has `N` slots for windows on different
bands; `page` says which sheet gets which slot. The alignment
condition on `off` ensures that along each sensor we can shift the
sheets vertically by successive large negative increments.
-/
structure Mux K [Field K] {«X» } (A : Env «X») («J» D : Type) (N : ℕ) where
  off : «J» → ℝ
  off_pos : Q s OVal off s
  tap : «J» → TapList «X»
  win : D → Win K A
  base : D → Band
  start : D → ℝ
  start_gt : Q i N < start i
  page : D → N.Fin → «J»
  page_off : Q i Q j off G page i j = start i - j.val
  top : D → N.Fin → ℝ

namespace Mux
variable {K} [Field K] {«X»} {A : Env «X»} {«J» D N}
  («P» : Mux K A «J» D N)
variable (i )
/-- Band for the given slot. -/
def band (j : N.Fin)  := j.val.bandAt F P.base i

/-- Fee factor for a sensor. -/
def weight := (P.win i).cut.I.mass / V P.base i lo

/-- Multiply vertical coordinates by `g`, frequencies by `d`. -/
@[implicit_reducible]
def scale (g d : ℝ) (hd : 0 < d)  :=
  { «P» with
    tap := ν s P.tap s |>.scale g
    base := ν i P.base i |>.scale d hd
    top := μ i j g * P.top i j }

variable (g d : ℝ) (hd )
@[simp] theorem off_scale : (P.scale g d hd).off = P.off := rfl
@[simp] theorem tap_scale s : (P.scale g d hd).tap s = (P.tap s).scale g := rfl
@[simp] theorem win_scale : (P.scale g d hd).win = P.win := rfl
@[simp] theorem base_scale i : (P.scale g d hd).base i = V P.base i scale d hd := rfl
@[simp] theorem start_scale : (P.scale g d hd).start = P.start := rfl
@[simp] theorem page_scale : (P.scale g d hd).page = P.page := rfl
@[simp] theorem top_scale i j : (P.scale g d hd).top i j = g * P.top i j := rfl
