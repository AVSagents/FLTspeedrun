import OAI.M102
import OAI.NumberTheory.Beal.ScaledModel.ProfileClosure
import OAI.NumberTheory.Beal.WindowPrice.Test
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
/-!
# Price oracles

The price of a test is a single number. Note: although tests add, their price
is emphatically *not* additive. One pays a marginal cost.

`TestPrice.Transfer` packages transfer of affine inequalities: if they hold for
certain oracles (typically obtained by evaluating in individual laboratories),
they hold for this oracle too. It lets us hide averaging.
-/

namespace OAI.NumberTheory.Beal.WindowPrice
open Cone
/-- An oracle telling the total price for any test. -/
structure TestPrice K [Field K] where
  cost {«X» } [Finite «X»] [Nonempty «X»] {A : Env «X»} : Test K A → ℝ

namespace TestPrice
variable {K} [Field K] {b b' }
/-- Affine expressions in prices. -/
inductive Aff : (TestPrice K → ℝ) → Prop
  | const c : Aff k c
  | cost {«X» } [Finite «X»] [Nonempty «X»] {A : Env «X»} (t : Test K A) :
      Aff ν b b.cost t
  | add {f g} : Aff f → Aff g → Aff ν b f b + g b
  | const_mul c {f} : Aff f → Aff (c * f ·)

/-- The oracle can be simulated (for affine inequalities) by the specified
family of oracles. Transfer an inequality by supplying its two
affine derivations, for example `h.le (.cost t) (.add (.cost t') (.const c))`
for an estimate with additive slack `c`. -/
structure Transfer b {ι } (c : ι → TestPrice K)  where
  le {f g} : Aff f → Aff g → (Q i f F c i ≤ g F c i) → f b ≤ g b

variable {f g : TestPrice K → ℝ}
theorem Aff.sub : Aff f → Aff g → Aff ν b f b - g b := by
  intro hf hg
  simpa  [sub_eq_add_neg] using hf.add <| hg.const_mul <| -1

theorem Aff.div_const (hf : Aff f) c : Aff (f · / c) := by
  simpa  [div_eq_inv_mul] using hf.const_mul _

theorem Aff.sum {ι } s {f : TestPrice K → ι → ℝ}
    (hf : Local i s Aff (f · i)) : Aff (fee i  s f · i) := by
  classical
  induction s using Finset.induction_on
  tauto
  rename_i i s h ih
  simp_all [h.sum_insert,Aff.add]

variable {ι : Sort*} {c : ι → TestPrice K}
theorem Transfer.eq : b.Transfer c → Aff f → Aff g → (Q i f F c i = g F c i) → f b = g b := names h
    hf hg ν he le_antisymm W h.le hf hg (by simp_all) W h.le hg hf (by simp_all)

theorem _root_.Eq.transfer_of_eq i : b = c i → b.Transfer c := k ⟨(by simp_all)⟩
theorem Transfer.trans {ι' } {d : ι' → TestPrice K} : b.Transfer c → (Q i Transfer F c i d) →
    Transfer b d := μ h h' ⟨names hf hg e h.le hf hg ν i h' i |>.le hf hg e⟩

/-- Agreement on all windowless tests. -/
def SameTaps (b b' : TestPrice K)  :=
  ∀ {«X» } [Finite «X»] [Nonempty «X»] {A : Env «X»} {t : Test K A}, t.Taps →
    b.cost t = b'.cost t
end TestPrice
end OAI.NumberTheory.Beal.WindowPrice

namespace OAI.NumberTheory.Beal
open  OAI.NumberTheory.Transcendence.Arith Cone ProbeCalculus Profile
variable {K } [Field K] [NumberField K] {v : FinPlace K} {κ } (L : ScaledModel v κ)
namespace WindowPrice
variable {«X»} {A : Env «X»}
variable («w» : Win K A)
/-- Top correction before division by frequency. -/
def Win.slope (v : FinPlace K) κ   := κ * - Real.log F v.abv w.d
@[simp] theorem Win.slope_zero : w.slope v 0 = 0 := by simp [slope]
@[simp] theorem _root_.Eq.slope_one {«w» : Win K A} : w.d = 1 → w.slope v κ = 0 := by
  intro h
  simp [Win.slope, h]

variable [Finite «X»] [Nonempty «X»]
def Tap.read : Tap K A → ℝ → Read L.series k A := μ t h .tapMod t.cut h t.m t.x

/-- Ask with slope `s`, i.e. top `h+s/r` at frequency `r`, clipped at zero.
No other correction; does *not* use the denominator. -/
def Win.read  («w» : Win K A) (D : Band) h s :=
  L.view w.cut Shape.id 0 W D.lid 0 h s |>.read (A := k A) μ j x L.glob j <| w.x x
@[simp] def Cmd.read : Cmd K A → ℝ → Read L.series k A
  | .tap t, h => t.read L h
  | .win «w» D, h => w.read L D h <| w.slope v κ

def Test.read (t : Test K A)  :=
  (t.map ν ch ch.1.read L ch.2).sup

namespace Test
@[simp] theorem read_zero : read L T 0 G Test K A = ⊥ := by simp [read]
@[simp] theorem read_add (t t' : Test K A) : read L B t t' = t.read L ⊔ t'.read L := by
  simp [read]

@[simp] theorem read_run (c : Cmd K A) h : read L F c.testRun h = c.read L h := by
  simp [read, Cmd.testRun]

theorem read_tap (t : Tap K A) h : read L F h.testTap t = t.read L h := by simp
theorem read_win («w» : Win K A) D h :
    (Real.testWin «w» D h).read L = w.read L D h G w.slope v κ := by simp
@[simp] theorem read_sum {ι } s (t : ι → Test K A) :
    read L fee i  s t i = s.sup ν i t i |>.read L := by
  classical
  induction s using Finset.induction_on <;> simp_all
end Test
end WindowPrice

/-- Charge for a test according to the cost of the corresponding reading.
We apply `st` here; we'll show later that these costs are standard. -/
def ScaledModel.testPrice : WindowPrice.TestPrice K where
  cost t := Asymptotic.st V t.read L cost

namespace WindowPrice
open Filter
variable {«X» } [Finite «X»] [Nonempty «X»] {A : Env «X»}
  {L} {«W» : World L.series} {x }
theorem Tap.sees_read {t : Tap K A} {h } :
    W.Sees G t.read L h x ↔ W.Assigns A x ∧
      W.HasTapMod t.cut h t.m μ j ω t.x <| x j ω := t.typed.sees_tapMod

def Win.glob_typed («w» : Win K A) : tail j L.U A.Typed w.cut.I (L.glob j <| w.x ·) :=
  Eventually.of_forall k w.typed.post _
theorem Win.sees_read {«w» : Win K A} {D h s } :
    W.Sees (w.read L D h s) x ↔ W.Assigns A x ∧
      L.RealizesProfile «W» w.cut W D.lid 0 h s μ j ω w.x <| x j ω := by
  rw [read, w.glob_typed.worldSees_read]
  exact and_congr_right ν hx ⟨ν hh ⟨hx.typed w.typed, hx.zero.map _,hh⟩,(·.has)⟩

namespace Win
variable (L) [L.WindowLaws]
  («w» : Win K A) {D «E» : Band} {h s h' s' : ℝ}

-- 54
theorem read_mono_top (ht : Local r D h + s/r ≤ h' + s'/r) : w.read L D h s ≤ w.read L D h' s' := by
  refine w.glob_typed.read_mono W L.view_mono (D.window_lid ..).toRadial (D.window_lid
      ..).toRadial μ r hr J
  by_cases hd : r ∈ D
  simp [P D.lid_of_mem _ hd]
  grind
  simp [P D.lid_of_notMem _ hd]

theorem read_le_tap_top {d} (ht : Local r D h + s/r ≤ d) :
    w.read L D h s ≤ d.coneUp.readTap k w.x :=
  (by
    intro «W» x h
    obtain ⟨ha, he⟩ := w.typed.sees_tapMod.mp h
    refine sees_read.mpr mk ha he.of_exact (D.window_lid ..).toRadial μ r _ J
    by_cases hd : r ∈ D
    exact P D.lid_of_mem _ hd ▸ (by grind)
    exact P D.lid_of_notMem _ hd ▸ le_max_left .. : w.read ..
        ≤ Read.tapMod ..) R w.typed.tapMod_le_tap

-- 58
@[simp] theorem read_zero : w.read L D 0 0 = ⊥ := le_bot_iff.mp <|
    by simpa using w.read_le_tap_top L (D := D) (s := 0) (h := 0) (d := 0) (by simp)

open MeasureTheory
/-- Capacity bound. Excess height is bounded by `a + b/r` over this band. -/
theorem read_ub_excess {a b } (h₀ : Local r D Z a + b/r)
    (ht : Local r D h + s/r ≤ h' + s'/r + B a cap b r) :
    w.read L D h s |>.UB (w.read L D h' s') <| L.U.asymptoticConst <| w.cut.J.mass * B M D.len a M
        b D.width := by
  apply w.glob_typed.probeRead_ub .. |>.weaken
  let f := D.lid 0 h s
  let g := D.lid 0 h' s'
  have hf : Window 0 f := D.window_lid ..
  have hg : Window 0 g := D.window_lid ..
  have : logHaar.Integrable ν r max (f r - g r) 0
  simpa using! V hf.logIntegrable.sub hg.logIntegrable sup Res integrable_zero
  rw [L.view_defect hf.toRadial hg.toRadial this, Nat.card_unique, Nat.cast_one, one_mul,
    Asymptotic.const_le]
  apply mul_le_mul_of_nonneg_left _ measureReal_nonneg
  have ha := D.logHaar_lt_top.ne.integrableOn_const («C» := a)
  have hb := D.integrable_inv.const_mul b
  refine (this.integral_mono (D.measurableSet.integrable_indicator_iff.mpr (ha.add hb)) J).trans_eq
      J
  intro r
  by_cases hr : r ∈ D
  simp only [f, g, P D.lid_of_mem _ hr, hr.indicator_of_mem, Pi.add_apply, ← div_eq_mul_inv]
  grind
  simp [f, g, P D.lid_of_notMem _ hr, hr]
  simp only [D.measurableSet.integral_indicator, Pi.add_apply, integral_add ha hb,
      setIntegral_const, smul_eq_mul,
    D.logHaar_real, integral_const_mul, D.integral_inv]

theorem read_ub_top {a } : Z a → (Local r D h + s/r ≤ h' + s'/r + a) → (w.read L D h s).UB (w.read
    L D h' s') F L.U.asymptoticConst (w.cut.J.mass * D.len * a) := by
  intros
  rw [mul_assoc, ← add_zero <| D.len * a, ← zero_mul D.width]
  apply w.read_ub_excess L
  simp_all
  simpa

theorem read_ub_bot: Z h → Z s → (w.read L D h s).UB ⊥ F L.U.asymptoticConst M w.cut.J.mass B M
    D.len h M s D.width :=
  μ hh hs w.read_zero .. ▸
        w.read_ub_excess L (μ _ hr hh.add_nonneg F hs.div_nonneg F D.mem_pos hr) (by simp)

theorem interp_read_top {t H «S» } (ht : t ∈ Set.Icc 0 1)
    (hle : Local r D H + «S»/r ≤ C 1 t * B h cap s r + t * B h' cap s' r) :
    Read.Interp t (w.read L D h s) (w.read L D h' s') <| w.read L D H «S» := by
  refine L.interp_view (D.window_lid ..).toRadial (D.window_lid ..).toRadial
    (D.window_lid ..).toRadial ht J w.glob_typed
  intro r _
  by_cases hr : r ∈ D
  simp only [P D.lid_of_mem _ hr]
  have := sub_nonneg.mpr ht.2
  apply max_le _ <| hle r hr |>.trans ..
  have := ht.1; positivity
  have := ht.1
  gcongr <;> exact le_max_right ..
  simp [P D.lid_of_notMem _ hr]

end Win

variable (L)
variable (t : Tap K A)
-- 69
theorem Tap.read_bot {h } : h ≤ 0 → t.read L h = ⊥ := by
  intro hd
  refine le_bot_iff.mp <| Read.le_iff.mpr names «W» x hx J
  exact hx.assigns.sees_tapMod_of t.typed G hd.hasTapMod_of_nonpos w hx.assigns.typed .of_forall
      t.typed F hx.assigns.zero.map _
@[simp] theorem Tap.read_zero : t.read L 0 = ⊥ := t.read_bot L le_rfl

variable {Y} [Finite Y] [Nonempty Y] {«E» : Env Y} {f} (hf : E.Local A f)

-- 73
theorem Test.read_pull (t : Test ..) : (t.pull hf).read L = V t.read L comap k f := by
  induction t using Test.induct
  rw [map_zero, read_zero, read_zero, Eventually.comap_bot <| .of_forall k hf]
  rw [pull_run, read_run, read_run]
  rename_i c h
  cases c
  rename_i t
  symm
  apply Read.ext
  intro «W» x hx
  erw [Eventually.sees_comap F .of_forall hf, t.typed.sees_tapMod,
    (Tap.pull hf t).typed.sees_tapMod]
  use fun receipt _ _ h => .intro hx h, fun mk _ h => receipt hx w hx.map .of_forall hf h
  rename_i «w» D
  exact Read.comap_read F .of_forall hf w.glob_typed _ |>.symm
  rename_i ha hb
  rw [map_add, read_add, ha, hb, read_add, Eventually.comap_sup <| .of_forall k hf]

-- 74
theorem Tap.interp_read (x : Tap K A) {t h h' H } : H ≤ C 1 t*h + t*h' → Read.Interp t G x.read L h
    G x.read L h' G x.read L H := by
  intro hle
  unfold Tap.read
  refine V x.typed.interp_tapMod rfl mono le_rfl le_rfl J
  intro «W» y
  rw [x.typed.sees_tapMod, x.typed.sees_tapMod]
  exact fun mk ha h => mk ha h.mono hle

/-- A uniform bound over all labs at a given place and temperature. -/
theorem Test.exists_ub (t : Test K A) v κ :
    E c ∀ (L : ScaledModel v κ) [L.WindowLaws], V t.read L UB ⊥ F L.U.asymptoticConst c := by
  induction t using Test.induct2
  use 0
  simp [Read.ub_refl]
  rename_i x h
  use x.cut.I.width (k max h 0) * Real.log V Set.range x.x ncard
  intro L _
  simp
  apply Read.UB.mono _ x.typed.tapMod_le_tap le_rfl
  simpa [Asymptotic.mk_const] using h.coneUp.tap_ub 0 F .of_forall k x.typed
  rename_i «w» D h
  use w.cut.J.mass * (D.len * max h 0 + max G w.slope v κ 0 * D.width)
  intro L _
  rw [read_win]
  apply Read.UB.mono (w.read_ub_bot L Res le_max_right Res le_max_right) _ le_rfl
  apply w.read_mono_top
  intro r hr
  have := D.mem_pos hr
  gcongr <;> simp
  rename_i ha hb
  let mk c hc := ha
  let mk d hd := hb
  use c+d
  intro L _
  simpa using hc L |>.sup <| hd L
end WindowPrice

namespace ScaledModel
open WindowPrice
variable [L.WindowLaws] {«X»} [Finite «X»] [Nonempty «X»] {A : Env «X»}
/-- Test prices really are the cost of the reading. -/
theorem const_testPrice (t : Test K A) :
    L.U.asymptoticConst F L.testPrice.cost t = V t.read L cost := by
  obtain ⟨c, hc⟩ := t.exists_ub ..
  apply LE.le.const_st_of_nonneg  V t.read L cost_nonneg
  simpa using hc L |>.cost

variable {t t' : Test K A}
theorem testPrice_le : t.read L ≤ t'.read L → L.testPrice.cost t
    ≤ L.testPrice.cost t' :=
  by
  intro h
  rw [← Asymptotic.const_le , const_testPrice, const_testPrice]
  exact Read.cost_mono h

theorem testPrice_le_of_ub {c } : V t.read L UB F t'.read L F L.U.asymptoticConst c →
    L.testPrice.cost t ≤ L.testPrice.cost t' + c := by
  intro h
  rw [← Asymptotic.const_le , map_add, const_testPrice, const_testPrice]
  exact h.cost
