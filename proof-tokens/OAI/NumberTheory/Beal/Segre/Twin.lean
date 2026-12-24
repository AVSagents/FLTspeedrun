import OAI.NumberTheory.Beal.Angle
import OAI.NumberTheory.Beal.ProbeCalculus.Tuples
-- Revised for ShortFLT9, adapted from OpenAI.
noncomputable section
namespace OAI.NumberTheory.Beal.Segre
section
variable {n } {«F» : Type*} [NonUnitalNonAssocSemiring «F»]
/-- Coefficients of the product of the two short polynomials. -/
def _root_.Function.segreCoeff (x : Bool × Fin n → «F») («k» : ℕ)  :=
  ∑ i : n.Fin, ∑ j : n.Fin,
    if i + j = «k» then x (false,i) * x (true,j) else 0

end

section
open ProbeCalculus Cone Real
/-- Independent inputs in left/right sectors. -/
abbrev _root_.OAI.NumberTheory.Beal.Angle.segreEnv (g : Angle) n «R» : Env <| Bool × Fin n → «R» :=
  Function.Each.envPi ν i Env.atom F g.side i.1 «R»
lemma typed {g n «R» Y } (f : (Bool × Fin n → «R») → Y) :
    Angle.segreEnv g .. |>.Typed g.all f := names _ _ he congrArg f <| funext ν i he i <| g.side_le
        i.1

variable {ι } {«u» : Ultrafilter ι}
/-- Read probe on each output coordinate. -/
def _root_.OAI.NumberTheory.Beal.Angle.outputs {L : Series «u»} g n {«R» }
    [CommRing.Each «R»] [Finite.Each «R»]
    («P» : Probe L g.all «R») : Read L (Angle.segreEnv g n <| «R» ·) :=
  Finset.univ.sup fun «k» : Fin <| 2*n-1 => P.read μ _ x Function.segreCoeff x «k»

variable (L : Series «u»)
/-- Output taps at height h, masked to the middle sector. -/
def _root_.OAI.NumberTheory.Beal.ProbeCalculus.Series.segreTaps g n «F» [CommRing «F»] [Finite «F»]
    (h : ℝ) :
    Read L k Angle.segreEnv g n «F» := g.outputs n W Transcendence.Tensor.Plane.probeMask g.mid 0
        h.coneUp

/-- Segre bound with square-root and angular losses. -/
def _root_.OAI.NumberTheory.Beal.ProbeCalculus.Series.Saturated :=
  ∀ g (n : ℕ) «F» [Field «F»] [Finite «F»] h, Z h →
    «u».asymptoticConst M M M h g.ω w log Nat.card «F» (2*n * C 1 M 10 g.η - √ M 2 n) ≤
      (L.segreTaps g n «F» h).cost
end

open Cone ProbeCalculus Filter
section
variable {ι } {«u» : Ultrafilter ι} {L : Series «u»} {«W» : World L}
  (g : Angle) (n : ℕ) {«R» : ι → Type} [CommRing.Each «R»] [Finite.Each «R»]
abbrev _root_.OAI.NumberTheory.Beal.Angle.envs g n («R» : ι → Type) := (Angle.segreEnv g n <| «R» ·)
abbrev _root_.OAI.NumberTheory.Beal.ProbeCalculus.Series.Sides (L: Series «u») (g: Angle) («R»: ι →
    Type) [CommRing.Each «R»] [Finite.Each «R»]
  :=
  Q b Probe L F g.side b «R»

/-- Read the appropriate side probe on each input. -/
def _root_.OAI.NumberTheory.Beal.Angle.segreInputs (A : L.Sides g «R») : Read L G g.envs n «R» :=
  Finset.univ.sup ν i A i.1 |>.read μ _ x x i

variable {g n}
section
variable («W» : World L)
abbrev _root_.OAI.NumberTheory.Beal.ProbeCalculus.World.Vector n («R» : ι → Type) := W.Val (Bool ×
    Fin n → «R» ·)
abbrev _root_.OAI.NumberTheory.Beal.ProbeCalculus.World.segreGet : «W».Vector n «R» → Bool × n.Fin
    → W.Val «R» := fun x i z «w» => x z «w» i
abbrev _root_.OAI.NumberTheory.Beal.ProbeCalculus.World.prodCoeff : «W».Vector n «R» → ℕ → W.Val
    «R» := fun x «k» z «w» => Function.segreCoeff G x z «w» «k»
end

def typed_output «k» : tail z «u» X g.segreEnv n F «R» z Typed g.all (Function.segreCoeff · «k»)
    :=
  Eventually.of_forall k typed _

variable {x y : «W».Vector n «R»} {«P» «Q» : Probe L g.all «R»}
lemma sees_outputs :
    W.Sees G g.outputs n «P» x ↔ W.Assigns G g.envs n «R» x ∧
      ∀ «k» : Fin <| 2*n-1, W.Has «P» G «W».prodCoeff x «k» := by
  rw [Angle.outputs, World.sees_finset_sup]
  apply and_congr_right
  intro hx
  simp [Eventually.worldSees_read <| typed_output _, hx]

-- 34
lemma sees_inputs {A } :
    W.Sees G g.segreInputs n A x ↔ W.Assigns G g.envs n «R» x ∧
      Q i W.Has F A i.1 G «W».segreGet x i := by
  rw [Angle.segreInputs, World.sees_finset_sup]
  simp only [Finset.mem_univ, forall_true_left]
  apply and_congr_right
  intro hx
  exact forall_congr' k Eventually.worldSees_read (.of_forall (by tauto)) R and_iff_right hx

lemma outputs_sup : g.outputs n («P» ⊔ «Q») = g.outputs n «P» ⊔ g.outputs n «Q» := by
  apply Read.ext
  simp_all [ sees_outputs, forall_and]

lemma _root_.LE.le.outputs_le : «P» ≤ «Q» → g.outputs n «P» ≤ g.outputs n «Q» := by
  intro h
  rw [← sup_eq_right, ← outputs_sup, sup_eq_right.mpr h]

-- 38
lemma inputs_tap_zero g n :
    Angle.segreInputs g n (k Transcendence.Tensor.Plane.probeTap 0 : L.Sides g «R») = ⊥ := by
  apply Read.ext
  intro «W» x _
  simp only [World.sees_bot, sees_inputs, World.assigns_pi, World.assigns_atom, World.has_tap,
      and_self]

lemma inputs_cost (A : L.Sides g «R») :
    X g.segreInputs n A cost = ∑ i : Bool × n.Fin, V A i.1 defect F
        Transcendence.Tensor.Plane.probeTap 0 := by
  let «F» (i : Bool × n.Fin) : Read L ν z Env.atom F g.side i.1 _ :=
    A i.1 |>.read k id
  rw [(by
    apply rfl.sup_congr
    intro i _
    symm
    apply Read.comap_read («B» := g.envs n «R») (.of_forall k by tauto) ..
    simp : Angle.segreInputs .. = Read.pi «F»), Read.pi_cost]
  exact rfl.sum_congr μ i _ Probe.cost_read_id _

/-- Supply changes of the coefficients given supply of changes of all
left-right products. -/
lemma has_coeff_diff (h : Q i Q j W.Has «P» <| «W».segreGet x (false,i) * «W».segreGet x (true,j) -
    «W».segreGet y (false,i) * «W».segreGet y (true,j)) «k» :
    W.Has «P» <| «W».prodCoeff x «k» - «W».prodCoeff y «k» := by
  let p (x : «W».Vector n «R») i j := «W».segreGet x (false,i) * «W».segreGet x (true,j)
  let q x i j := if i.val+j.val=«k» then p x i j else 0
  have he x : «W».prodCoeff x «k» = S i S j q x i j
  funext
  simp
  exact rfl.sum_congr μ i _ rfl.sum_congr μ j _ by
    unfold q; split <;> rfl
  simp only [he, ← Finset.sum_sub_distrib]
  refine World.has_sum μ i _ World.has_sum μ j _ J
  unfold q
  split
  tauto
  simp

end

variable {ι «u» } {L : Series «u»}
  {g : Angle} {«R» «S» : ι → Type} [CommRing.Each «R»] [Finite.Each «R»]
  [CommRing.Each «S»] [Finite.Each «S»]
variable («W» : World L)
abbrev _root_.OAI.NumberTheory.Beal.ProbeCalculus.World.segreBase «J» x := W.Has
    (Transcendence.Tensor.Plane.probeTap 0 : Probe L «J» «R») x
abbrev _root_.OAI.NumberTheory.Beal.ProbeCalculus.World.labelAll {n } : (Q i «S» i → «R» i) →
    «W».Vector n «S» → «W».Vector n «R» :=
  fun label y z «w» i => label z <| y z «w» i
structure Twin n (A : L.Sides g «R») («B» : L.Sides g «S»)
    («P» : Probe L g.all «R») («Q» : Probe L g.all «S») (label : Q i «S» i → «R» i)  where
  match_cap b : V A b defect F Transcendence.Tensor.Plane.probeTap 0 ≤ V «B» b defect F
      Transcendence.Tensor.Plane.probeTap 0
  recover «W» b y :
    World.segreBase «W» F g.side b y →
    W.Has F A b (μ z «w» label z <| y z «w») → W.Has F «B» b y
  mul «W» b x y :
    W.Has F A b x → World.segreBase «W» (g.side !b) y → W.Has «P» M x y
  descend «W» (y : World.Vector «W» ..) («k» : Fin <| 2*n-1) :
    W.Assigns G g.envs n «S» y → W.Has «Q» G «W».prodCoeff y «k» →
    W.Has «P» G «W».prodCoeff G «W».labelAll label y «k»

namespace Twin
variable {n A } {«B» «P»} {«Q»: Probe L g.all «S»} {label: Q i «S» i → «R» i}
      (h: Twin n A «B» «P» «Q» label)
include h

-- 52
-- 52
-- 52
theorem compare : X g.outputs n «P» cost ≤ X g.outputs n «Q» cost := by
  let localVal := g.segreInputs n A
  let := g.outputs n «P»
  let «X» := g.envs n «R»
  let Y := g.envs n «S»
  let f z (p : (Bool × n.Fin → «R» z) × (Bool × n.Fin → «S» z)) :=
    ν i p.1 i - label z F p.2 i
  have hf : tail z «u» V (ν z «X» z |>.prod <|
      Y z) z «Local» F «X» z _ := .of_forall fun z _ _ _ h i hi =>
    congrArg₂ (· - label z ·) G h.1 i hi <| h.2 i hi
  let Q'  := X g.outputs n «Q» right «X»
  have : this.left Y ≤ localVal.comap f ⊔ Q' := by
    refine Read.le_iff.mpr names «W» p hp World.sees_left.mpr mk hp.assigns J
    let mk he hy := World.sees_sup.mp hp
    have hx := (World.assigns_prod.mp hp.assigns).1
    have hy := (World.sees_right.mp hy).2
    have he := (hf.sees_comap.mp he).2
    have H i  := sees_inputs.mp he |>.2 i
    refine sees_outputs.mpr mk hx ν «k» J
    rw [← sub_add_cancel G «W».prodCoeff (μ i j (p i j).1) «k» _]
    apply World.Has.add _ <| h.descend «W» _ «k» hy.assigns <| sees_outputs.mp hy |>.2 «k»
    apply has_coeff_diff ..
    intro i j
    have hid (a b c d : W.Val «R») : a*b-c*d = C a c*b+C b d*c
    ring
    rw [hid]
    exact h.mul «W» false _ _ F H (false,i) (World.has_tap.mpr <| World.assigns_atom.mp <|
        World.assigns_pi.mp hx (true,j)) |>.add <| h.mul «W» true _ _
        F H (true,j) <| by
        let mk ht ha := World.assigns_atom.mp <| World.assigns_pi.mp hy.assigns (false,i)
        exact World.has_tap.mpr mk F ht.map label ha.map label
  apply le_of_add_le_add_right
  refine this.cost_decouple' _ (by
    refine Read.le_iff.mpr names «W» p this World.sees_right.mpr mk this.assigns J
    obtain ⟨he,hx⟩ := World.sees_sup.mp this
    refine sees_inputs.mpr mk F World.assigns_prod.mp this.assigns ν i h.recover «W» i.1 _ F
        World.has_tap.mpr (World.assigns_atom.mp <| World.assigns_pi.mp (World.assigns_prod.mp
            this.assigns).2 i) J
    exact (sub_sub_cancel _ G «W».segreGet G «W».labelAll label _ i ▸ V (sees_inputs.mp
        (World.sees_left.mp hx).2).2 i sub) <| sees_inputs.mp (hf.sees_comap.mp F World.sees_sup.mp
            he).2 |>.2 i :
          (Angle.segreInputs ..).right «X» ≤ localVal.comap f ⊔ Q' ⊔ (Angle.segreInputs
        ..).left Y) R (by
    have : localVal.UB ⊥ localVal.cost
    rw [inputs_cost, ← inputs_tap_zero ..]
    exact Read.ub_finset_sup μ i _ Eventually.probeRead_ub (.of_forall (by tauto)) ..
    simpa  [hf.comap_bot] using this.comap hf : ) |>.bound Q' |>.trans J
  have hq := Read.cost_prod (⊥ : Read _ «X») G g.outputs n «Q»
  rw [Read.left, Eventually.comap_bot <| Eventually.of_forall k Env.local_fst] at hq
  simp at hq
  rw [bot_sup_eq, show Q'.cost = _ from hq, inputs_cost, inputs_cost]
  exact le_rfl.add_le_add F Finset.sum_le_sum k k h.match_cap _
