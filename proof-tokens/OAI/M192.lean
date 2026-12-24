import OAI.NumberTheory.Beal.Angle
import OAI.NumberTheory.Beal.JetBounds.BoundedProbes
import OAI.NumberTheory.Beal.Jets.Prism
import OAI.NumberTheory.Beal.Profile.Covers
import OAI.NumberTheory.Beal.Residue
-- From OAI/NumberTheory/Beal/JetBounds/Frame.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
-- From OAI/NumberTheory/Beal/JetBounds/Strip.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
/-
Compare Mathlib.Dynamics.Circle.RotationNumber.TranslationNumber.
Boilerplate for sup_apply and inf_apply.

Copyright (c) 2020 Yury Kudryashov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Yury Kudryashov
-/
noncomputable section
namespace OAI.NumberTheory.Beal.Jets
open Cone ProbeCalculus Profile
section

/-- A budget: how much energy (relative frequency × profile height),
how many shifts by p, and what precision (as a power of p). Divisibility
of this last integer simplifies an exact nilpotence argument. -/
structure Budget (p : Nat.Primes) where
  energy : ℝ
  pos : OVal energy
  shifts : ℕ
  n : ℕ
  big : 2 ≤ n
  enough : ∃ d ≤ n, p.val ^ shifts * energy ≤ d * Real.log p.val ∧
    p.val ^ C d 1 * d.factorial ∣ n
variable {p}

/-- Rectangular fundamental band for log-period log p. -/
def Period (p : Nat.Primes) (D : Band)  := D.hi = p.val * D.lo

/-- Window profile (at floor zero, in relative frequency) respecting
the energy budget. Normalized to zero at nonpositive frequencies. -/
@[ext]

structure Strip (b : Budget p) where
  val : ℝ → ℝ
  win : Window 0 val
  low {r } : OVal r → r * val r ≤ b.energy
  off {r } : r ≤ 0 → val r = 0
namespace Strip
variable {b : Budget p}
instance : CoeFun F Strip b k ℝ → ℝ := .«mk» val
variable (g : Strip b)

/-- Normalized mass. -/
def area := ∫ r, g r ∂logHaar

/-- Constant height on a band, zero elsewhere. -/
def Flat (D : Band) t   := Z t ∧ Q r OVal r → g r = D.up 0 t r

/-- Energy bound. -/
def Low «E»   := Q r OVal r → r * g r ≤ «E»

/-- Energy condition, for all radii in the indicated ratio range. -/
def _root_.OAI.NumberTheory.Beal.Angle.Gate (a : Angle) (g₁ g₂ g : Strip b)  :=
  ∀ {r₁ r₂ r }, OVal r → r₁+r₂=r →
    r₁ ∈ Set.Icc M cap C 1 a.η 2  r M cap B 1 a.η 2  r →
    r₂ ∈ Set.Icc M cap C 1 a.η 2  r M cap B 1 a.η 2  r →
    r * g r ≤ r₁ * g₁ r₁ + r₂ * g₂ r₂
def Chord t  (f g h : Strip b)  := t ∈ Set.Icc 0 1 ∧ Q r OVal r → h r = C 1 t*f r + t*g r
end Strip
variable {ι : Type}

/-- A map inducing a ring hom on germs. -/
structure Coeff («u» : Ultrafilter ι) («R» : Type) («X» : ι → Type)
    [CommRing «R»] [CommRing.Each «X»] where
  rep : «R» → Q i «X» i
  one : tail i «u» rep 1 i = 1
  add a b : tail i «u» rep B a b i = rep a i + rep b i
  mul a b : tail i «u» rep M a b i = rep a i * rep b i
variable {«u» : Ultrafilter ι}

/-- Multiplier action. -/
def Coeff.act {«R» «X» } [CommRing «R»] [CommRing.Each «X»]
    («C» : Coeff «u» «R» «X») (a : «R») i : «X» i →+ «X» i := .mulLeft <| C.rep a i

/-- Interpolation property, tested on readings in atomic alphabets. -/
def Curved {b : Budget p} {L : Series «u»} {I «X» }
    [Finite.Each «X»] [AddCommGroup.Each «X»] («P» : Strip b → BProbe L I «X»)  :=
  ∀ {t f g h}, f.Chord t g h →
    ∀ {Y : ι → Type} [Finite.Each Y] [Nonempty.Each Y]
      x,
      Read.Interp t («P» f |>.raw.read x : Read L (Env.atom I <| Y ·))
        («P» g |>.raw.read x) <| «P» h |>.raw.read x
variable {K} [Field K] [NumberField K]

/-- A frame: finite ring sequence with a literal map (global integers),
coefficient action (prism), main and ghost profile probes. -/
structure Frame (L : Series «u») («P» : Prism p K) (b : Budget p) where
  «X» : ι → Type
  [ring : CommRing.Each «X»] [finite : Finite.Each «X»]
  literal i : ModO K (p.val ^ b.n) →+* «X» i
  «C» : Coeff «u» P.R «X»
  compatible a : tail i «u» C.rep F P.of a i = literal i G Nat.modO _ a

  /-- Main profile reading. -/
  «F» I : Strip b → BProbe L I «X»
  cap_F I g : X «F» I g «cap» = b.n * M G Module.finrank ℚ K g.area
  ceil_F I g {t} : (Q r OVal r → g r ≤ t) → X «F» I g Ceil t
  sup_F I {f g h} : (Q r OVal r → h r = max F f r F g r) → «F» I h = «F» I f ⊔ «F» I g
  cool_F I {f g t} : Z t →
    (Q r OVal r → g r = max 0 C F f r t) → X «F» I f cool t = «F» I g
  interp_F I : Curved <| «F» I
  /-- Saturation on the literal ring, for a rectangular fundamental period.
  Even a tiny rectangle suffices in applications. -/
  saturate I g {D t} :
    Period p D → g.Flat D t →
    X «F» I g pull (literal · |>.toAddMonoidHom) = t.bProbeTap
  stable I g (x : Q i «X» i) :
    X «F» I g pull (.mulLeft <| x ·) ≤ «F» I g
  teich I {c} s {f g} : P.isTeich c → c ≠ 0 →
    (Q r OVal r → g r = max 0 (f r - P.w s c / r)) →
    X «F» I f pull F C.act c = «F» I g
  gate a {f g h} {«W» : World L} {x y } :
    Angle.Gate a f g h →
    W.Has X «F» a.left f raw x →
    W.Has X «F» a.right g raw y →
    W.Has («F» a.mid h |>.raw.focus a.all 0) M x y

  /-- Ghost, giving the ordinary window on literal arguments
  (identification required separately). Only at shifts ≤ the budget. -/
  ghost s I g : BProbe L I «X»
  ghost_le {s : p.jetsSlot K} (hs : s.1 ≤ b.shifts) I g :
    ghost s I g ≤ «F» I g
  ghost_killed {s } (hs : s.1 ≤ b.shifts) I g :
    (ghost s I g).pull w C.act P.eta s = ⊥
  sup_ghost {s } (hs : s.1 ≤ b.shifts) I {f g h} :
    (Q r OVal r → h r = max F f r F g r) →
      ghost s I h = ghost s I f ⊔ ghost s I g
  interp_ghost {s } (hs : s.1 ≤ b.shifts) I : Curved <| ghost s I
  cap_ghost_le {s } (hs : s.1 ≤ b.shifts) I g :
    (ghost s I g).«cap» ≤ g.area
  le_cap_ghost {s } (hs : s.1 ≤ b.shifts) I g {D t} :
    Period p D → g.Flat D t → g.area ≤ (ghost s I g).«cap»
attribute [instance] Frame.ring Frame.finite
end
open MeasureTheory

variable {p}
  {b : Budget p} {D D' t r}

theorem Period.len : Period p D → D.len = Real.log p.val := by
  intro h
  rw [Band.len, h, D.pos.ne'.mul_div_cancel_right₀ _]
namespace Strip
variable {f g «k» : Strip b}

theorem _root_.Function.ext_pos (h : Q r OVal r → f r = g r) : f = g := by
  refine Strip.ext <| funext ν r J
  rcases lt_or_ge 0 r with hr | hr
  tauto
  rw [f.off hr, g.off hr]
section
variable (g )

theorem nonneg r : Z g r := by
  rcases lt_or_ge 0 r with hr | hr
  exact g.win.le hr
  exact g.off hr |>.ge
def measurable := g.win.measurable

/-! ## Support and energy -/

/-- Supported on a band. -/
def On (D : Band)  := ∀ ⦃r⦄, r ∉ D → g r = 0
end

theorem on_of_pos (h : Q r OVal r → r ∉ D → g r = 0) : g.On D :=
  fun {r} hr => lt_or_ge .. |>.elim (by tauto) g.off

theorem exists_on (g : Strip b) : E D g.On D := by
  let receipt l «u» receipt hl hlu hu := g.win.band.compactRange
  use .«mk» l _ hl w hlu.trans lt_add_one _, on_of_pos names r hr hd J
  by_contra h
  have := hu  mk hr h
  exact hd mk this.1 this.2.trans_lt <| lt_add_one _

/-- Height bound. -/
def Ceil (g : Strip b) t   := Q r OVal r → g r ≤ t
def Ceil.nonneg (h : g.Ceil t) := g.nonneg 1 R h _ one_pos
theorem Low.mono {«E» E' }: g.Low «E» → «E» ≤ E' → g.Low E' := fun h hle r hr => h r hr R hle

theorem On.low : g.On D → g.Ceil t → g.Low M D.hi t := by
  intro h hc r hr
  by_cases hd : r ∈ D
  exact hd.2.le.mul_le_mul G hc r hr F g.nonneg _ D.hi_pos.le
  simpa [h hd] using D.hi_pos.le.mul_nonneg hc.nonneg
section
variable (h : g.Flat D t)
include h

def Flat.onBand :=
  on_of_pos names r hr hd h.2 r hr R P D.up_of_notMem hd

theorem Flat.of_mem : r ∈ D → g r = t := by
  intro hr
  rw [h.2 r <| D.mem_pos hr, P D.up_of_mem hr, h.1.max_eq_right]

theorem Flat.ceil : g.Ceil t := by
  intro r hr
  by_cases hd : r ∈ D
  exact h.of_mem hd |>.le
  exact h.onBand hd |>.le.trans h.1
end

/-! ## Lattice -/

instance : PartialOrder <| Strip b := PartialOrder.lift val k k Strip.ext

theorem le_of_pos (h : Q r OVal r → f r ≤ g r) : f ≤ g := by
  intro r
  rcases lt_or_ge 0 r with hr | hr
  tauto
  rw [f.off hr, g.off hr]

theorem On.of_le : g.On D → f ≤ g → f.On D :=
  fun h hle {r} hr => (hle r R h hr).antisymm F f.nonneg r

instance : OrderBot <| Strip b where
  bot := ⟨_, Window.const 0,
          by simpa using b.pos.le, k rfl⟩
  bot_le g := g.nonneg
@[simp] theorem bot_apply r : (⊥ : Strip b) r = 0 := rfl

instance : Max <| Strip b where
  max f g :=
    ⟨_, f.win.sup g.win, by
      intro r hr
      exact P mul_max_of_nonneg hr.le ▸ max_le F f.low hr <| g.low hr,
    ν hr by rw [f.off hr, g.off hr, max_self]⟩

instance : Min <| Strip b where
  min f g :=
    ⟨_, f.win.inf g.win,
      ν hr mul_le_mul_of_nonneg_left Res min_le_left hr.le R f.low hr,
      ν hr by rw [f.off hr, g.off hr, min_self]⟩

instance : Lattice <| Strip b :=
  Function.Injective.lattice val (k k Strip.ext)
    .rfl .rfl (k k rfl) k k rfl
section
variable (f g )
@[simp] theorem sup_apply r : (f ⊔ g) r = max F f r F g r := rfl
@[simp] theorem inf_apply r : (f ⊓ g) r = min F f r F g r := rfl
end

theorem disjoint_iff : Disjoint f g ↔ Q r f r = 0 ∨ g r = 0 := by
  rw [disjoint_iff_inf_le]
  apply forall_congr'
  intro r
  simp [F f.nonneg r |>.ge_iff_eq', F g.nonneg r |>.ge_iff_eq', min_le_iff]

theorem On.disjoint : f.On D → g.On D' → Disjoint T D F Set ℝ D' → Disjoint f g := by
  intro h h' hd
  apply disjoint_iff.mpr
  intro r
  exact or_iff_not_imp_left.mpr ν hr h' <| Set.disjoint_left.mp hd F not_not.mp F h.mt hr

/-! ## Operations -/

/-- Construct from a window profile, enforcing the energy budget. -/
def _root_.OAI.NumberTheory.Beal.Jets.Budget.stripClip (b : Budget p) φ (hφ : Window 0 φ) : Strip b
    where
  val r := if OVal r then min _ <| b.energy / r else 0
  win := hφ.of_le
    W Measurable.ite measurableSet_Ioi w hφ.measurable.min measurable_const.div measurable_id'
        measurable_const
    μ r hr by
      exact ite_eq_left hr ▸ le_min F hφ.le hr G div_nonneg b.pos.le hr.le
    (by simp_all)
  low hr := by rw [ite_eq_left hr, ← hr.le_div_iff₀']; simp
  off hr := hr.not_gt.ite_eq_right
variable {φ hφ }

/-- Rectangle on a band, with clipping. -/
def _root_.OAI.NumberTheory.Beal.Jets.Budget.stripRect (b : Budget p) (D : Band) t   := b.stripClip
    G D.up 0 t Res D.window_up

theorem _root_.LE.le.le_rect (ht : Z t) : g ≤ b.stripRect D t ↔ g.On D ∧ g.Ceil t := by
  constructor
  intro h
  have le r (hr : OVal r) : g r ≤ D.up .. :=
    h r R by simp only [Budget.stripRect, Budget.stripClip, ite_eq_left hr]; exact min_le_left ..
  constructor
  refine on_of_pos names r hr hd (le r hr R P D.up_of_notMem hd).antisymm F g.nonneg r
  intro r hr
  apply le r hr |>.trans
  by_cases hd : r ∈ D
  rw [P D.up_of_mem hd, ht.max_eq_right]
  rwa [P D.up_of_notMem hd]
  intro mk ho hc
  apply le_of_pos
  intro r hr
  simp only [Budget.stripRect, Budget.stripClip, ite_eq_left hr]
  apply le_min _ w hr.le_div_iff₀'.mpr g.low hr
  by_cases hd : r ∈ D
  rw [P D.up_of_mem hd, ht.max_eq_right]
  tauto
  rw [P D.up_of_notMem hd, ho hd]

theorem _root_.LE.le.rect_flat : Z t → D.hi * t ≤ b.energy → X b.stripRect D t Flat D t := by
  intro ht he
  use ht, μ r hr J
  simp only [Budget.stripRect,Budget.stripClip,ite_eq_left hr]
  apply min_eq_left <| hr.le_div_iff₀'.mpr J
  by_cases hd : r ∈ D
  rw [P D.up_of_mem hd, ht.max_eq_right]
  exact hd.2.le.mul_le_mul_of_nonneg_right ht R he
  simpa [P D.up_of_notMem hd] using b.pos.le
section
variable (g )

/-- Lower a strip measurably. -/
def lower φ (hm : Measurable φ) (h : Q r OVal r → Z φ r ∧ φ r ≤ g r)
    (ho : ∀ r ≤ 0 , φ r = 0) : Strip b := ⟨φ,
    g.win.of_le hm (by simp_all) (by simp_all),
    fun {r} hr => mul_le_mul_of_nonneg_left G h r hr hr.le R g.low hr,
    ho _⟩

/-- Decrease height by t (if positive). -/
def cool (t : ℝ)  :=
  by
  apply g.lower (max 0 <| g · - max t
      0) w measurable_const.max g.measurable.sub measurable_const μ r _ mk Res le_max_left max_le F
          g.nonneg r (by simp)
  intro _ hr
  simp [g.off hr]

theorem cool_apply (ht : Z t) r : g.cool t r = max 0 C F g r t := by
  simp [cool, lower, ht.max_eq_left]

/-- Decrease energy by t (if positive). -/
def tilt t   :=
  by
  apply g.lower (ν r max 0 <| g r - max cap t r
      0) F measurable_const.max w g.measurable.sub V measurable_const.div measurable_id' max
          measurable_const μ r _ mk Res le_max_left
      max_le F g.nonneg r (by simp)
  intro _ hr
  simp [g.off hr]

theorem tilt_apply : Z t → OVal r → g.tilt t r = max 0 C F g r cap t r := by
  intro ht hr
  simp [tilt, lower, max_eq_left F ht.div_nonneg hr.le]

theorem tilt_le t : g.tilt t ≤ g :=
  ν r max_le F g.nonneg r (by simp)

@[simp] theorem tilt_zero : g.tilt 0 = g := by
  apply Function.ext_pos
  intro r hr
  rw [g.tilt_apply le_rfl hr, zero_div, sub_zero, max_eq_right <| g.nonneg _]

variable {g} in
theorem _root_.OAI.NumberTheory.Beal.Jets.Strip.Low.tilt_eq_bot : g.Low t → g.tilt t = ⊥ := by
  intro h
  apply Function.ext_pos
  intro r hr
  erw [g.tilt_apply (zero_le_one.mul_nonneg F g.nonneg 1 R h 1 one_pos) hr,
    max_eq_left_iff, sub_nonpos, hr.le_div_iff₀']
  tauto

/-! ## Partitions -/

def cut (D : Band)  :=
  by
  apply g.lower _ F g.measurable.indicator D.measurableSet _ μ r hr Set.indicator_of_notMem
    (hr.not_gt <| D.mem_pos ·) _
  intro r _
  by_cases hd : r ∈ D
  rw [hd.indicator_of_mem]; use g.nonneg _
  rw [hd.indicator_of_notMem]; use le_rfl, g.nonneg _
theorem cut_on D : g.cut D |>.On D := μ _ hd hd.indicator_of_notMem _

/-- Supported on a fundamental period. -/
def Simple := E D Period p D ∧ g.On D
end

def _root_.Nat.Primes.period (p : Nat.Primes) (l : ℝ) (hl : OVal l) : Band :=
  ⟨l, p.val*l, hl, lt_mul_of_one_lt_left hl <| Nat.prime_one_lt _⟩

theorem On.simple : g.On D → D.hi ≤ p.val * D.lo → g.Simple :=
  μ h hD receipt G p.period _ D.pos rfl
      by have : D ≤ p.period _ D.pos := Band.le_iff.mpr mk le_rfl hD; tauto

/-! ## Area -/

theorem integral (g : Strip b) : logHaar.Integrable g := by
  simpa   using g.win.logIntegrable
@[simp] theorem area_bot : area (⊥ : Strip b) = 0 := integral_zero ..

theorem Flat.area : g.Flat D t → g.area = D.len * t := by
  intro h
  have := D.integral_up 0 t
  simp  [ h.1.max_eq_right] at this
  exact integral_congr_ae F logHaar_ae_pos.mono h.2 R this

theorem _root_.Disjoint.area_sup : Disjoint f g → (f ⊔ g).area = f.area + g.area := by
  intro h
  rw [area, area, area, ← f.integral.integral_add g.integral]
  refine congrArg _ <| funext ν r J
  simp
  have := disjoint_iff.mp h r
  have := g.nonneg r
  have := f.nonneg r
  grind

/-! ## Interpolating with a complement -/

