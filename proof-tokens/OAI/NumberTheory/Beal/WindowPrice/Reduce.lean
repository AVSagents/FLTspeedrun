import OAI.NumberTheory.Beal.WindowPrice.Recession
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Beal.WindowPrice
section
open  Cone ProbeCalculus Asymptotic
variable {ι} {«u» : Ultrafilter ι} {L : Series «u»}
  {«X»} [Finite «X»] [Nonempty «X»] {A : Env «X»} {«G»} [AddCommGroup «G»] [Finite «G»]
  {I «J» J' «T»}
  («R» : Read L k A) {f } (hf : A.Typed I f)
include hf
lemma _root_.OAI.NumberTheory.Beal.ProbeCalculus.Read.windowPriceFresh
    (h: «T» ≤ I) {«P» «Q»: Probe L I _}: «P» ≤ «Q» → P.res «T» =
        Transcendence.Tensor.Plane.probeTap 0 → Q.defect «P»
        = V Q.res «T» defect
        F Transcendence.Tensor.Plane.probeTap 0 → (R.left (k Env.atom «T» «G») ⊔ Q.read μ _ z f z.1
            + z.2).cost =
      («R» ⊔ P.read k f).cost + Q.defect «P» := by
  intro hle hfresh hdef
  let «B» := Env.atom «T» «G»
  let g (z : «X» × «G») := f z.1 + z.2
  have hg : tail _ u.toFilter V A.prod «B» Typed I g := .of_forall k k k ν e congrArg₂ _
    F hf e.1 <| e.2 h
  have hfst : tail _ u.toFilter (A.prod «B»).«Local» .. := .of_forall k Env.local_fst
  -- The old probe is invariant under noise.
  have : (P.read ..).left _ =
      P.read k g
  apply Read.ext
  intro «W» z hz
  rw [Filter.Eventually.sees_comap hfst, Filter.Eventually.worldSees_read (.of_forall k hf),
      Filter.Eventually.worldSees_read hg]
  have hy  :=
    (LE.le.has_res h |>.mp <| by
      rw [hfresh, World.has_tap]
      exact World.assigns_atom.mp (World.assigns_prod.mp hz).2).2
  use fun receipt _ _ hx => mk hz hx.add hy,fun mk _ hx => receipt hz
      (World.assigns_prod.mp hz |>.1) hx.sub hy |>.congr <| .of_forall k by ext; simp [g]
  unfold Read.left at this
  apply le_antisymm
  rw [← Read.cost_left (k «B») <| «R» ⊔ _]
  unfold Read.left
  rw [Filter.Eventually.comap_sup hfst, this]
  exact Filter.Eventually.probeRead_ub hg .. |>.sup_left _ |>.cost
  rw [hdef, ← Probe.cost_read_id]
  refine LE.le.cost_decouple' J (Q.read k f) J
  rw [Read.left, Filter.Eventually.comap_sup hfst, this]
  exact sup_le_sup_left G Filter.Eventually.read_mono hg hle _
  -- The new probe, if available also on x, recovers its restriction on y.
  intro «W» z hz
  rw [Filter.Eventually.sees_comap <| .of_forall k Env.local_snd,
    Filter.Eventually.worldSees_read <| .of_forall k Env.typed_atom,
    LE.le.has_res h]
  have hy := World.assigns_prod.mp hz.assigns |>.2
  let := World.sees_sup.mp hz
  use hz.assigns, hy, World.assigns_atom.mp hy |>.1, (Filter.Eventually.worldSees_read hg |>.mp
      (World.sees_sup.mp
    this.1).2).2.sub (Filter.Eventually.worldSees_read (by simp_all) |>.mp
    (Filter.Eventually.sees_comap hfst |>.mp this.2).2).2 |>.congr <| .of_forall k by
      ext; simp [g]

end

/-!
# Reducing the tests needed to construct a system

In order to construct a pricing system (`WindowPrice.System`), given a
candidate (`WindowPrice.Frame`), we only have to check the properties on
tests with **literal** taps: ordinary (finite residue) taps, without
sector masking.

We grow the mask of a residue tap with `WindowPrice.Unmask` and pay an exact
surcharge, and approximate exact taps by residue ones via the shadow
results.
-/

open Cone Filter ProbeCalculus
  Classical
variable {K} [Field K] [NumberField K] {«X»} {A : Env «X»}
def Tap.Literal (a : Tap K A)  := a.m ≠ 0 ∧ a.cut.J = a.cut.I
def Test.Literal (t : Test K A)  := Q a Q h (.tap a, h) ∈ t → a.Literal
variable {J' «T» : Sector} (a : Tap K A) (s : J'.Bisect a.cut.J «T») (hi)
/-- Add a new noise atom to the value. -/
def _root_.OAI.NumberTheory.Beal.WindowPrice.Tap.grow : Tap K <| A.prod <| Env.atom «T» <| ModO K
    a.m :=
  ⟨.«mk» a.cut.I J' hi, ν z V ModO.modO_surjective B w a.m.modO a.x z.1 z.2 choose,
    by
      intro x y e
      dsimp
      rw [a.typed e.1, e.2 <| s.right_le.trans hi],
    a.m⟩

section Pull
variable {Y} {«E» : Env Y} (t : Test K A)
variable {f} (hf : E.Local A f)
def all_pull p :
    V t.pull hf All p ↔ t.All ν «w» p <| w.pull hf := by
  induction t using Test.induct2 <;> simp_all

def discount_pull d :
    (t.pull hf).discount d = (t.discount d).pull hf := by
  induction t using Test.induct2 <;> simp_all

variable [Finite «X»] [Finite Y] [Nonempty Y]

lemma fee_left : (t.pull <| Env.local_fst («B» := «E»)).«fee» = t.fee := by
  have auxLemma («w» : Win K A) : (w.pull <| Env.local_fst («B» := «E»)).rms = w.rms
  let := Fintype.ofFinite «X»
  let := Fintype.ofFinite Y
  simp only [Win.rms, (by grind : @Finset.univ _ F Fintype.ofFinite _ =
      T Finset.univ F Finset «X» ×ˢ T Finset.univ F Finset Y), Finset.expect_product]
  simp
  induction t using Test.induct2 <;> simp_all
end Pull

section Steps
variable [Profiles] [Finite «X»] [Nonempty «X»] («F» : Frame K)
  (t) (a : Tap K A)

end Steps

def _root_.OAI.NumberTheory.Beal.Cone.Sector.gaps (I «J» : Sector)  := (if J.lo = I.lo then 0 else
    1) + if J.hi = I.hi then 0 else 1

def _root_.OAI.NumberTheory.Beal.WindowPrice.Cmd.windowPriceWeight : Cmd K A → ℕ
  | .win .. => 0
  | .tap a => a.cut.I.gaps a.cut.J + if a.m = 0 then 1 else 0

def fuel : Test K A →+ ℕ :=
  Multiset.sumAddMonoidHom.comp F Multiset.mapAddMonoidHom ν ch ch.1.windowPriceWeight

def fuel_run (c : Cmd K A) h : fuel F c.testRun h = c.windowPriceWeight := rfl

def fuel_pull (t : Test K A) {Y } {«E» : Env Y} {f} (hf : E.Local A f) :
    fuel F t.pull hf = fuel t := by
  induction t using Test.induct2 <;> simp_all [fuel_run, Cmd.windowPriceWeight]

