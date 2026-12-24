import OAI.NumberTheory.Beal.Cut
import OAI.NumberTheory.Beal.JetBounds.Aligned
-- Revised for ShortFLT9, adapted from OpenAI.

namespace OAI.NumberTheory.Beal
open ProbeCalculus    ProbeCalculus.BProbe
variable {ι } {«u» : Ultrafilter ι} {L : Series «u»}
  {p K} [Field K]
namespace ProbeCalculus.World
variable {c : Cut} {«W» : World L}
section
variable {«X» Y } [Finite.Each «X»] [AddCommGroup.Each «X»]
  [Finite.Each Y] [AddCommGroup.Each Y]
  {«P» «Q»} {«F» : BProbe L c.J Y}
  {x x' : W.Val «X»}
/-- Supplied through a cut (focused with floor zero). -/
def SuppliesAtCut («W» : World L) (c : Cut) («P» : BProbe L c.J «X») x   :=
  W.Has G P.raw.focus c.I 0 x
@[simp] theorem supplies_full {I } {«P» : BProbe L I «X»} :
    W.SuppliesAtCut I.cutFull «P» x ↔ W.Has P.raw x := by
  change W.Has G P.raw.focus I 0 x ↔ _
  simp

section
variable (hx : W.SuppliesAtCut c «P» x)
include hx
theorem SuppliesAtCut.mono (h : «Q» ≤ «P») : W.SuppliesAtCut c «Q» x :=
  Has.mono hx F c.le.focus_mono h
def SuppliesAtCut.add (hx' : W.SuppliesAtCut c «P» x') := Has.add hx hx'
end
theorem supplies_bot : W.SuppliesAtCut c ⊥ x ↔ W.Has (Transcendence.Tensor.Plane.probeTap 0 : Probe
    L c.I «X») x := by
  rw [SuppliesAtCut, raw_bot, c.le.focus_tap _]

theorem supplies_pull {f } :
    W.SuppliesAtCut c F F.pull f x ↔ W.SuppliesAtCut c ⊥ x ∧
      W.SuppliesAtCut c «F» μ i «w» f i <| x i «w» := by
  rw [supplies_bot, SuppliesAtCut, raw_pull, ← P Probe.pull_focus _ c.le, has_pull, SuppliesAtCut]

theorem SuppliesAtCut.image {f } : W.SuppliesAtCut c F F.pull f x → W.SuppliesAtCut c «F» μ i «w» f
    i <| x i «w» := ν hx supplies_pull.mp hx
theorem supplies_sup : W.SuppliesAtCut c («P» ⊔ «Q») x ↔ W.SuppliesAtCut c «P» x ∧
    W.SuppliesAtCut c «Q» x := by
  simp  [SuppliesAtCut,  P Probe.focus_sup _ c.le]

theorem _root_.OAI.NumberTheory.Beal.ProbeCalculus.World.SuppliesAtCut.supplies_finset_sup {α }
    {«S» : Finset α} {p }
    (hx : W.SuppliesAtCut c ⊥ x) :
    W.SuppliesAtCut c F S.sup p x ↔ Local i «S» W.SuppliesAtCut c F p i x := by
  classical
  induction «S» using Finset.induction_on
  all_goals simp_all [supplies_sup]
end

variable {«X» } [Finite.Each «X»] [CommRing.Each «X»]
  {«P»} {x : W.Val «X»}
end ProbeCalculus.World

namespace Jets
/-- Gate output cut. -/
abbrev _root_.OAI.NumberTheory.Beal.Angle.jetsOutput (a : Angle) : Cut := .«mk» a.all a.mid a.mid_le

namespace Frame
variable [NumberField K] {b} {«P» : Prism p K}
  («T» : Frame L «P» b) {s f g «k» I c a}
def etaVal («W» : World L) : p.jetsSlot K → W.Val T.X := names s i _ T.C.rep F P.eta s i

variable {«W» : World L} {x y : W.Val T.X}
def supply_eta {A } (hx : W.SuppliesAtCut c G T.C.star F P.eta s A x) := hx.image
theorem correct : s.1 ≤ b.shifts → W.Has (T.jet I s 1 f).raw x → ∃ x' e, W.Has X T.F I f raw x' ∧
    W.Has (Transcendence.Tensor.Plane.probeTap 0 : Probe L I _) e ∧
      x = x' + T.etaVal «W» s * e := by
  intro hs hx
  rw [T.one_eq_ker I hs] at hx
  let receipt e h hx := World.has_transfer.mp hx
  exact ⟨_, e, hx, h, (sub_add_cancel ..).symm⟩

theorem gate_F : a.Gate f g «k» → W.Has X T.F a.left f raw x → W.Has X T.F a.right g raw y →
    W.SuppliesAtCut F Angle.jetsOutput a G T.F a.mid «k» (x*y) := T.gate a

theorem mul_expand {d x' y' e z } : x = x' + d*e → y = y' + d*z → x*y = x'*y' + d*B M e y M x' z :=
    by
  intro hx hy
  rw [hx, hy]
  ring
theorem gate_one : s.1 ≤ b.shifts → a.Gate f g «k» → W.Has (T.jet a.left s 1 f).raw x → W.Has
    (T.jet a.right s 1 g).raw y → W.SuppliesAtCut F Angle.jetsOutput a (T.jet a.mid s 1 «k») M x y
        :=
  by
  intro hs h hx hy
  let receipt x' e receipt hx' he ex := T.correct hs hx
  let receipt y' z receipt hy' hz ey := T.correct hs hy
  rw [T.mul_expand ex ey]
  refine T.gate_F h hx' hy' |>.mono P P T.jet_le |>.add F T.supply_eta J
  rw [T.kill_one _ hs]
  have hh := hy.mono <| floor _
  have hg := hx'.mono <| floor _
  exact World.SuppliesAtCut.add
    (World.supplies_bot.mpr F World.has_tap.mpr mk w V he.typed.mono a.left_le mul hh.typed.mono
        a.right_le
      World.has_tap.mp he |>.2 |>.mul F World.has_tap.mp hh)
    (World.supplies_bot.mpr F World.has_tap.mpr mk w V hg.typed.mono a.left_le mul hz.typed.mono
        a.right_le
      World.has_tap.mp hg |>.2 |>.mul F World.has_tap.mp hz)

