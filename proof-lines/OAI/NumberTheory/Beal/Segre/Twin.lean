module -- Revised for ShortFLT9, adapted from OpenAI.
public import Mathlib.Algebra.BigOperators.Fin
public import OAI.NumberTheory.Beal.Angle
public import OAI.NumberTheory.Beal.ProbeCalculus.Tuples
@[expose] public noncomputable section
namespace OAI.NumberTheory.Beal.Segre
section
variable {n : ℕ} {F : Type*} [NonUnitalNonAssocSemiring F]
/-- Coefficients of the product of the two short polynomials. -/
def coeff (x : Bool × Fin n → F) (k : ℕ) : F :=
  ∑ i : Fin n, ∑ j : Fin n,
    if (i : ℕ) + (j : ℕ) = k then x (false,i) * x (true,j) else 0

variable {F' : Type*} [NonUnitalNonAssocSemiring F'] {G : Type*} [FunLike G F F']
    [AddMonoidHomClass G F F'] in
lemma map_coeff [MulHomClass G F F']
    (f : G) (x : Bool × Fin n → F) (k : ℕ) : f (coeff x k) = coeff (fun i => f (x i)) k := by
  simp only [coeff, map_sum, apply_ite f, map_mul, map_zero]
end

section
open ProbeCalculus Cone Real
/-- Independent inputs in left/right sectors. -/
abbrev env (g : Angle) (n : ℕ) (R : Type) : Env (Bool × Fin n → R) :=
  Env.pi fun i => Env.atom (g.side i.1) R
lemma typed {g : Angle} {n : ℕ} {R Y : Type} (f : (Bool × Fin n → R) → Y) :
    (env g n R).Typed g.all f := fun _ _ he => congrArg f <| funext fun i => he i (g.side_le i.1)

variable {ι : Type} {u : Ultrafilter ι}
variable {L : Series u} (g : Angle) (n : ℕ) {R : ι → Type} in
/-- Read probe on each output coordinate. -/
def outputs
    [∀ i, CommRing (R i)] [∀ i, Finite (R i)]
    (P : Probe L g.all R) : Read L (fun i => env g n (R i)) :=
  Finset.univ.sup fun k : Fin (2*n-1) => P.read fun _ x => coeff x k

/-- Output taps at height h, masked to the middle sector. -/
def taps (L : Series u) g n F [CommRing F] [Finite F] (h : ℝ) :
    Read L fun _ => env g n F := outputs g n <| Probe.mask g.mid 0 <| up h

/-- Segre bound with square-root and angular losses. -/
def Saturated (L : Series u) := ∀ g (n : ℕ) F [Field F] [Finite F] h, 0 ≤ h →
    Asymptotic.const u (h * g.ω * log (Nat.card F) *
        (2*n * (1 - 10*g.η) - √(2*n))) ≤
      (taps L g n F h).cost
end

open Cone ProbeCalculus Filter
section
variable {ι : Type} {u : Ultrafilter ι} {L : Series u} {W : World L} (g : Angle)
variable (n : ℕ) {R : ι → Type} [∀ i, CommRing (R i)] [∀ i, Finite (R i)]

abbrev envs (g : Angle) (n : ℕ) (R : ι → Type) := fun i => env g n (R i)
abbrev Sides (L : Series u) (g : Angle) (R : ι → Type) [∀ i, CommRing (R i)] [∀ i, Finite (R i)] :=
  ∀ b, Probe L (g.side b) R

/-- Read the appropriate side probe on each input. -/
def inputs (A : Sides L g R) : Read L (envs g n R) :=
  Finset.univ.sup fun i : Bool × Fin n => (A i.1).read fun _ x => x i

variable {g n}
abbrev Vector (W : World L) (n : ℕ) (R : ι → Type) := W.Val (Bool × Fin n → R ·)
section
variable (W : World L) (x : Vector W n R)
abbrev get (i : Bool × Fin n) : W.Val R := fun z w => x z w i
abbrev prodCoeff (k : ℕ) : W.Val R := fun z w => coeff (x z w) k
end

omit [∀ i, CommRing (R i)] [∀ i, Finite (R i)] in
lemma typed_input i :
    ∀ᶠ z in u, (env g n <| R z).Typed (g.side i.1) (· i) :=
  Eventually.of_forall fun _ _ _ h => h i le_rfl

omit [∀ i, Finite (R i)] in
lemma typed_output k : ∀ᶠ z in u, (env g n <| R z).Typed g.all (coeff · k) :=
  Eventually.of_forall fun _ => typed _

variable {x y : Vector W n R} {P Q : Probe L g.all R}
lemma sees_outputs :
    W.Sees (outputs g n P) x ↔ W.Assigns (envs g n R) x ∧
      ∀ k : Fin (2*n-1), W.Has P (prodCoeff W x k) := by
  simpa [outputs, World.sees_finset_sup] using and_congr_right fun hx => by simp only
      [World.sees_read
      (typed_output _), hx, true_and, Finset.mem_univ, forall_true_left]

lemma sees_inputs {A : Sides L g R} :
    W.Sees (inputs g n A) x ↔ W.Assigns (envs g n R) x ∧
      ∀ i, W.Has (A i.1) (get W x i) := by
  rw [inputs, World.sees_finset_sup]
  exact and_congr_right fun hx => by simp only [World.sees_read
      (typed_input _), hx, true_and, Finset.mem_univ, forall_true_left]

lemma assigns_iff :
    W.Assigns (envs g n R) x ↔
      ∀ i, W.Has (Probe.tap 0 : Probe L (g.side i.1) R) (get W x i) := by
  simp only [World.assigns_pi, World.assigns_atom, World.has_tap]

lemma outputs_sup : outputs g n (P ⊔ Q) = outputs g n P ⊔ outputs g n Q :=
    Read.ext fun W x hx => by simp only
    [World.sees_sup, sees_outputs, hx, true_and, World.has_sup, forall_and]

lemma outputs_le (h : P ≤ Q) : outputs g n P ≤ outputs g n Q := by
  rw [← sup_eq_right, ← outputs_sup, sup_eq_right.mpr h]

lemma outputs_cost_le (P Q : Probe L g.all R) :
    (outputs g n P).cost ≤ (outputs g n Q).cost + (2*n-1) • P.defect Q := by
  have h : outputs .. |>.UB (outputs ..) <| ∑ _ : Fin <| 2*n-1, P.defect Q :=
    Read.ub_finset_sup fun k _ => Probe.read_ub (typed_output k) ..
  simpa using h.cost

lemma inputs_tap_zero g n :
    inputs g n (fun _ => Probe.tap 0 : Sides L g R) = ⊥ := Read.ext fun W x _ => by rw
        [World.sees_bot, sees_inputs, ← assigns_iff, and_self]

lemma inputs_cost (A : Sides L g R) :
    (inputs g n A).cost = ∑ i : Bool × Fin n, (A i.1).defect (Probe.tap 0) := by
  let F (i : Bool × Fin n) : Read L fun z => Env.atom (g.side i.1) _ :=
    A i.1 |>.read fun _ => id
  rw [(by
    refine Finset.sup_congr rfl fun i _ => ?_
    symm
    apply Read.comap_read (B := envs g n R) (.of_forall fun _ _ _ _ h => h i) ..
    simp : inputs .. = Read.pi F), Read.pi_cost]
  exact Finset.sum_congr rfl fun i _ => Probe.cost_read_id _

/-- Supply changes of the coefficients given supply of changes of all
left-right products. -/
lemma has_coeff_diff (h : ∀ i j, W.Has P
      (get W x (false,i) * get W x (true,j) - get W y (false,i) * get W y (true,j))) (k : ℕ) :
    W.Has P (prodCoeff W x k - prodCoeff W y k) := by
  let p (x : Vector W n R) (i j) := get W x (false,i) * get W x (true,j)
  let q (x : Vector W n R) (i j : Fin n) := if i.val+j.val=k then p x i j else 0
  have he x : prodCoeff W x k = ∑ i, ∑ j, q x i j := by
    funext z w
    simp only [prodCoeff, coeff, Finset.sum_apply]
    exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by
      unfold q; split <;> rfl
  rw [he, he, ← Finset.sum_sub_distrib]
  refine World.has_sum fun i _ => ?_
  rw [← Finset.sum_sub_distrib]
  refine World.has_sum fun j _ => ?_
  unfold q
  split
  · exact h i j
  · simp

lemma has_coeff (h : ∀ i j, W.Has P (get W x (false,i) * get W x (true,j))) k :
    W.Has P (prodCoeff W x k) := by
  rw [← sub_zero <| prodCoeff W x k, ← (by
    funext
    simp [prodCoeff, coeff] : prodCoeff W 0 k = 0)]
  apply has_coeff_diff
  intro i j
  change W.Has P <| _ - 0 * 0
  simp_all

lemma outputs_le_inputs (A : Sides L g R) (h : ∀ (W : World L) (x y : W.Val R),
      W.Has (A false) x → W.Has (A true) y → W.Has P (x*y)) :
    outputs g n P ≤ inputs g n A :=
  Read.le_iff.mpr fun W _ hx =>
    let ha := sees_inputs.mp hx
    sees_outputs.mpr ⟨ha.1, fun k => has_coeff
      (fun i j => h W _ _ (ha.2 (false,i)) (ha.2 (true,j))) k⟩


end

variable {ι : Type} {u : Ultrafilter ι}
variable {L : Series u} {g : Angle} {R S : ι → Type} [∀ i, CommRing (R i)]
variable [∀ i, Finite (R i)] [∀ i, CommRing (S i)] [∀ i, Finite (S i)]


abbrev Base (W : World L) J x := W.Has (Probe.tap 0 : Probe L J R) x
abbrev labelAll (W : World L) {n} : (∀ i, S i → R i) → Vector W n S → Vector W n R :=
  fun label y z w i => label z <| y z w i
structure Twin (n : ℕ) (A : Sides L g R) (B : Sides L g S)
    (P : Probe L g.all R) (Q : Probe L g.all S) (label : ∀ i, S i → R i) : Prop where
  match_cap (b : Bool) : (A b).defect (Probe.tap 0) ≤ (B b).defect (Probe.tap 0)
  recover (W : World L) (b : Bool) (y : W.Val S) :
    Base W (g.side b) y →
    W.Has (A b) (fun z w => label z (y z w)) → W.Has (B b) y
  mul (W : World L) (b : Bool) (x y : W.Val R) :
    W.Has (A b) x → Base W (g.side (!b)) y → W.Has P (x*y)
  descend (W : World L) (y : Vector W n S) (k : Fin (2*n-1)) :
    W.Assigns (envs g n S) y → W.Has Q (prodCoeff W y k) →
    W.Has P (prodCoeff W (labelAll W label y) k)

variable {W : World L} {J : Sector} in
lemma base_map {y : W.Val S} (h : Base W J y) (f : ∀ z, S z → R z) :
    Base W J (fun z w => f z (y z w)) := by
  obtain ⟨ht,ha⟩ := World.has_tap.mp h
  exact World.has_tap.mpr ⟨ht.map f, ha.map f⟩

namespace Twin
variable {n : ℕ} {A : Sides L g R}
variable {B : Sides L g S} {P : Probe L g.all R} {Q : Probe L g.all S}
variable {label : ∀ i, S i → R i} (h : Twin n A B P Q label)
include h


private lemma see_recovery {W} {x : Vector ..} {y : Vector W ..} : W.Assigns (envs g n S) y → W.Sees
    (inputs g n A) x → (W.Sees (inputs g n A) <| x - labelAll W label y) → W.Sees
    (inputs g n B) y := fun hy hx he => by
      refine sees_inputs.mpr ⟨hy, fun i => h.recover W i.1 _ (assigns_iff.mp hy i) ?_⟩
      exact sub_sub_cancel _ (get W (labelAll W label y) i) ▸ ((sees_inputs.mp hx).2 i).sub <|
        (sees_inputs.mp he).2 i

theorem compare : (outputs g n P).cost ≤ (outputs g n Q).cost := by
  let X := envs g n R
  let Y := envs g n S
  let XY := fun z => (X z).prod (Y z)
  let f (z : ι) (p : (Bool × Fin n → R z) × (Bool × Fin n → S z)) :=
    fun i => p.1 i - label z (p.2 i)
  have hf : ∀ᶠ z in u, (XY z).Local (X z) (f z) := .of_forall fun z _ _ _ h i hi =>
    congrArg₂ (· - label z ·) (h.1 i hi) (h.2 i hi)
  let D : Read L XY := (inputs g n A).comap f
  let Q' : Read L XY := (outputs g n Q).right X
  have hd : D.UB ⊥ (inputs g n A).cost := by
    simpa only [Read.comap_bot hf] using ((show (inputs g n A).UB ⊥ (inputs g n A).cost from by
      rw [inputs_cost, ← inputs_tap_zero g n]
      exact Read.ub_finset_sup fun i _ => Probe.read_ub (typed_input i) _ _).comap hf)
  have hp : (outputs g n P).left Y ≤ D ⊔ Q' := by
    refine Read.le_iff.mpr fun W p hp => World.sees_left.mpr ⟨hp.assigns, ?_⟩
    obtain ⟨he,hy⟩ := World.sees_sup.mp hp
    let z := labelAll W label (fun i w => (p i w).2)
    have H (i) : W.Has .. := (sees_inputs.mp
        (((World.sees_comap hf).mp he).2)).2 i
    refine sees_outputs.mpr ⟨((World.assigns_prod.mp hp.assigns).1), fun k => ?_⟩
    rw [← sub_add_cancel (prodCoeff W (fun i w => (p i w).1) k) (prodCoeff W z k)]
    refine World.Has.add ?_ (h.descend W (fun i w => (p i w).2) k
        ((World.sees_right.mp hy).2).assigns ((sees_outputs.mp ((World.sees_right.mp hy).2)).2 k))
    refine has_coeff_diff (fun i j => ?_) k
    have hid (a b c d : W.Val R) : a*b-c*d = (a-c)*b+(b-d)*c := by ring
    rw [hid]
    exact (h.mul W false _ _ (H (false,i)) (assigns_iff.mp ((World.assigns_prod.mp hp.assigns).1)
        (true,j))).add
      (h.mul W true _ _ (H (true,j)) (base_map (assigns_iff.mp
          ((World.sees_right.mp hy).2).assigns (false,i)) label))
  have hb : (inputs g n B).right X ≤ D ⊔ Q' ⊔ (inputs g n A).left Y := by
    refine Read.le_iff.mpr fun W p hp => World.sees_right.mpr ⟨hp.assigns, ?_⟩
    obtain ⟨he,hx⟩ := World.sees_sup.mp hp
    exact h.see_recovery (World.assigns_prod.mp hp.assigns).2 (World.sees_left.mp hx).2
      ((World.sees_comap hf).mp (World.sees_sup.mp he).1).2
  apply le_of_add_le_add_right
  refine (Read.cost_decouple' hp _ hb).trans ((hd.bound Q').trans ?_)
  simpa only [bot_sup_eq, show Q'.cost
      = _ from Read.cost_right .., inputs_cost, inputs_cost] using add_le_add le_rfl
      (Finset.sum_le_sum fun _ _ => h.match_cap _)
end Twin
end OAI.NumberTheory.Beal.Segre
