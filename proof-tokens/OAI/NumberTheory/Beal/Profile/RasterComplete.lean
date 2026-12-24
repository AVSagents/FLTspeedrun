import OAI.NumberTheory.Beal.Profile.RasterDensity
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Beal.LocalModel.G
open Cone Profile ProbeCalculus  Filter
variable {«B»} [Field «B»] [CharZero «B»] {«p»}
  {L : LocalModel «B» «p»} {I «J» «S»}
  {a h «k»  : ℝ} {f g : ℝ → ℝ} {c}
  {«P» «R» : L.Screen I «S»}
local notation "p" => Ultrafilter.asymptoticConst F U «B»
local notation "K" => L.μShape I «S» 1
/-- Completion of the correspondence. -/
structure Completion a f («P» : L.Screen I «S»)  where
  radial : Radial a f
  step ε : OVal ε → ∃ g «R», Cert a g «R» ∧ f.gCost K g ≤ ε ∧ g.gCost K f ≤ ε ∧ R.Close «P» F p ε

variable [Bose]
namespace Completion
def of_cert : Cert a f «P» → Completion a f «P» := by
  intro hf
  use hf.radial, μ ε hε ⟨_, _, hf, J⟩
  simp [Probe.Close, hε.le]

variable (hf : Completion a f «P»)
include hf
lemma defect : Completion a g «R» → P.defect «R» = p G f.gCost K g := by
  intro hg
  apply sub_eq_zero.mp
  apply abs_nonpos_iff.mp
  apply Asymptotic.le_of_forall_le_add_const
  simp only [zero_add]
  intro ε hε
  let d := ε / 4
  have hd : OVal d
  positivity
  have : d + d + d + d = ε
  grind
  let receipt f' P' receipt cf ff receipt ff' pf pf' := hf.step d hd
  let receipt g' R' receipt cg gg receipt gg' pg pg' := hg.step d hd
  have cc {x y x' y' } hx hy
      (hx' : Radial a x') (hy' : Radial a y') h₁  (h₂ : y'.gCost K y ≤ d) :
      p W Function.gCost K x y ≤ p d + (p G x'.gCost K y' + p d)
  rw [← map_add, ← map_add, Asymptotic.const_le]
  exact Radial.cost_triangle K hx hx' hy R add_le_add h₁ <| hx'.cost_triangle K hy' hy |>.trans <|
      by simp_all
  have := cf.defect cg
  have := cc hf.radial hg.radial cf.radial cg.radial
  have := cc cf.radial cg.radial hf.radial hg.radial
  have pc (x y z «w» : L.Screen I
      «S») := x.defect_triangle y «w» R le_rfl.add_le_add G y.defect_triangle z «w»
  have := pc «P» P'
  have := pc P' «P»
  grind

lemma uniq : Completion a f «R» → «P» = «R» := by
  intro hg
  apply le_antisymm
  simpa using hf.defect hg
  simpa using hg.defect hf

end Completion
end OAI.NumberTheory.Beal.LocalModel.G

namespace OAI.NumberTheory.Beal.LocalModel
open Cone Profile ProbeCalculus «G»
variable {«B»} [Field «B»] [CharZero «B»] {«p»}
/-- Interpret a physical profile directly by completion, arbitrary off the radial domain. -/
def raster (L : LocalModel «B» «p») I «S» (a : ℝ) (f : ℝ → ℝ) : L.Screen I «S» :=
  haveI : Nonempty <| L.Screen I «S» := ⟨a.coneUp.probeTap⟩
  Classical.epsilon <| Completion a f

open Filter Classical Probe in
lemma _root_.OAI.NumberTheory.Beal.Profile.Radial.raster_completion {L : LocalModel «B» «p»} {I «S»
    a f} [Bose]
    (hf : Radial a f) : Completion a f <| L.raster I «S» a f :=
  by
  apply Classical.epsilon_spec
  let K := L.μShape I «S» 1
  let receipt δ hδ hδt := exists_seq_strictAnti_tendsto T 0 ℝ
  have hex n : E g ∃ «R» : L.Screen I «S», Cert a g «R» ∧ Function.gCost K f g ≤ δ n ∧
      Function.gCost K g f ≤ δ n
  have hε := hδt.1 n
  let receipt g hg receipt hg' hgf hgε := hf.exists_lsc K hε
  let «p» j := (∃ «P» : L.Screen I «S», Cert a j «P») ∧ Q r OVal r → j r ≤ g r
  let receipt j hj mk ⟨⟨_, c⟩, h⟩ «k» := hf.approx_of_local K «p» ⟨mk _ .const, μ _ hr hg.le hr⟩ (by
    intro _ _ _ _ ⟨⟨x, cx⟩, h⟩ mk ⟨y, d⟩ «k»
    refine mk (mk (x ⊔ y) J) (by simp_all)
    let receipt h s receipt c «k» mk hs receipt hc hk he := cx.common d
    use cx.radial.sup d.radial, h, s, c, «k», hs, hc, hk
    filter_upwards [he]
    intro b receipt ⟨«X», xl, xu, xa, xp⟩ Y mk _ receipt yu ya yp
    use «X» ⊔ Y, xl.trans le_sup_left, xu.sup_le yu
    constructor
    grind
    rw [Probe.pull_sup]
    apply (xp.sup yp).congr
    grind [Real.bend, Pi.sup_apply]) (by
    intro r hr t ha ht
    obtain ⟨_, ⟨_, _, _, hs, rfl⟩, h, «k»⟩ := hg.local_tent hg' hr ha (by grind)
    exact ⟨_, hs.radial_tent, mk hs.cert_tent h, «k»⟩) hε
  refine ⟨_, _, c, «k», hj.cost_triangle K hg hf |>.trans J⟩
  rwa [cost_of_le _ h, zero_add]
  choose g «R» hc hfε hgε using hex

  let «G» n := «R» n |>.rep
  let t n := δ n + δ n + δ n
  let p j n i := Good F V «G» n b i F δ j ∧
    I.defectAt F «G» j F «G» n i ≤ t j ∧ I.defectAt F «G» n F «G» j i ≤ t j
  let q i n := ∀ j : n.Fin, p j n i
  have hh n : tail i F U «B» q i n
  simp only [q, eventually_all, p, eventually_and]
  intro j
  have h := hδ.antitone j.isLt.le
  have pair a b (ha : δ a ≤ δ j) (hb : δ b ≤ δ j) := by
    have H : V «R» a defect F «R» b ≤ Ultrafilter.asymptoticConst _ B F δ j F δ j
    rw [hc a |>.defect <| hc b, Asymptotic.const_le]
    exact Radial.cost_triangle K V hc a radial hf V hc b radial R add_le_add (hgε a R ha) (hfε b R
        hb)
    rw [← mk_rep F «R» a, ← mk_rep F «R» b, defect_eq_mk] at H
    exact Asymptotic.mk_le.mp H _ F hδt.1 j
  exact receipt ((«G» n).7 _ F hδt.1 j) (P pair le_rfl h) P pair h le_rfl
  let m i := Nat.findGreatest F q i <| ι.prec i
  have hk j : tail i F U «B» p j F m i i
  filter_upwards [hh _, tendsto_prec.eventually <| eventually_ge_atTop _] with i hi hni
  exact (show q .. from Nat.findGreatest_spec hni hi) mk j Nat.le_findGreatest hni hi
  use I.probeMk ⟨ν i «G» _ |>.Y i, ν i «G» _ |>.«B» i, ν i «G» _ |>.addB i, ν i «G» _ |>.b i, by
    intro ε hε
    let mk j hj := V hδt.2.eventually F ge_mem_nhds hε «exists»
    filter_upwards [hk j] with i h
    exact ⟨h.1.sep,h.1.taps,h.1.shear.mono hj⟩⟩, hf
  intro ε hε
  let mk j hj := V hδt.2.eventually F ge_mem_nhds G div_pos hε (by norm_num : OVal (3:ℝ)) «exists»
  have ht : t j ≤ ε := by unfold t; linarith
  refine ⟨_,_,hc j,by grind,by grind,J⟩
  rw [← (mk_rep _ : Sector.probeMk .. = «R» j), Close, defect_eq_mk, defect_eq_mk]
  constructor <;> refine Asymptotic.mk_mono <| Eventually.mono F hk j μ _ hi le_trans J ht
  exact hi.2.1
  exact hi.2.2
