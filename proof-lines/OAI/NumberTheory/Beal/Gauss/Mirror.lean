module -- Revised for ShortFLT9, adapted from OpenAI.
public import OAI.NumberTheory.Beal.Gauss.Trial
public import OAI.NumberTheory.Beal.Gauss.Zoom
public import OAI.NumberTheory.Beal.Cone.Costs
@[expose] public noncomputable section
namespace OAI.NumberTheory.Beal.Gauss
open OAI.NumberTheory.Transcendence.Arith Cone OAI.NumberTheory.ExtendedRiemannHypothesis
open scoped BigOperators
variable {K A B : Type} [Field K] [NumberField K]
variable [Field A] [Field B] {i : K →+* A} {ν X : Type} [Finite ν] [Finite X]

namespace Trial
variable (T : Trial A ν X) (a : Arena A B) (p : PriceAt B) (w : ν → ℝ)
def body : Body p.lab X := Body.view p.lab T.tap + ∑ s, (T.leg a p w s).atSite (T.site s)
theorem body_sep : (T.body a p w).Sep :=
  (Body.sep_view (V := T.tap) (fun _ _ => T.sep _ _)).add_right _
def price : ℝ := (T.body a p w).cost T.env
end Trial

namespace System
def coldPrice (S : System i) (T : Trial A ν X) (w : ν → ℝ) := T.price S.arena S.cold w
def loss (S : System i) (T : Trial A ν X) w {v t} (s : S.Ω v t) :=
  S.coldPrice T w - T.price S.arena (S.lab s) w
structure Valid (S : System i) : Prop where
  hom {ν X : Type} [Finite ν] [Finite X] [Nonempty X]
      (T : Trial A ν X) (w : ν → ℝ) {g : ℝ} (hg : 0 < g) :
    S.coldPrice (T.scale g) (g • w) = g * S.coldPrice T w
  nonneg {ν X : Type} [Finite ν] [Finite X] [Nonempty X]
      (T : Trial A ν X) (w) {v t} (ht : 0 < t) (s : S.Ω v t) :
    0 ≤ S.loss T w s
  bdd {ν X : Type} [Finite ν] [Finite X] [Nonempty X]
      (T : Trial A ν X) (w) (v) {t} (ht : 0 < t) :
    Mean.Bdd (S.loss T w : S.Ω v t → ℝ)
  bound {ν X : Type} [Finite ν] [Finite X] [Nonempty X] (T : Trial A ν X) (v) :
    ∃ C : ℝ, ∀ w, ∀ t, 0 < t → S.mean v t (S.loss T w) ≤ t * C
  pf {ν X : Type} [Finite ν] [Fintype X] [Nonempty X]
      (T : Trial A ν X) (w : ν → ℝ) (V : Finset (FinPlace K)) {t} (ht : 0 < t)
      (M : (K →+* ℂ) → ℝ) (w₁ w₂ : (K →+* ℂ) → ν → ℝ) (q : ℝ) (hq : 0 ≤ q)
      {J : Type} [Fintype J] [Nonempty J] (sign : J → ν → Bool)
      (h : T.Arch i
        (fun σ j => (w₁ σ j - w j + q * (w₂ σ j - w j)) / t) M sign) :
    ∑ v ∈ V, v.place.weight * S.mean v t (S.loss T w) ≤
      𝔼 σ, (t * (M σ + T.dim)
        + (S.coldPrice T (w₁ σ) - S.coldPrice T w)
        + q * (S.coldPrice T (w₂ σ) - S.coldPrice T w))
end System

def Existence : Prop :=
  ∀ {K A : Type} [Field K] [NumberField K]
    [Field A] [CharZero A] [IsAlgClosed A] [Algebra.IsAlgebraic ℚ A] (i : K →+* A),
    ∃ S : System i, S.Valid
end OAI.NumberTheory.Beal.Gauss
end

public noncomputable section

/-! Calm comparison consequences for integral trials. -/

namespace OAI.NumberTheory.Beal.Gauss
section
open OAI.NumberTheory.Transcendence.Arith Filter Topology
variable {K A : Type} [Field K] [NumberField K] [Field A] {i : K →+* A}
variable {S : System i}
namespace System.Valid
variable {ν X : Type} [Finite ν] [Finite X] [Nonempty X] (h : S.Valid)
include h
theorem dominated (T : Trial A ν X) w {v t} (ht : 0 < t) (s : S.Ω v t) :
    T.price S.arena (S.lab s) w ≤ S.coldPrice T w := sub_nonneg.mp <| h.nonneg T w ht s
variable {D l} (T : Trial A ν X) (v : FinPlace K) (w : D → ν → ℝ) in
theorem mean_tendsto
    {t} (ht : Tendsto t l (𝓝[>] 0)) :
    Tendsto (fun d => S.mean v (t d) (S.loss T (w d))) l (𝓝 0) := by
  rcases h.bound T v, tendsto_nhdsWithin_iff.mp ht with ⟨⟨c,hc⟩, ⟨ht,hpos⟩⟩
  have hub := ht.mul_const c
  rw [zero_mul] at hub
  apply tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hub
  · exact hpos.mono fun d hd => (S.mean v _).nonneg (h.bdd T _ _ hd) (h.nonneg T _ hd)
  · exact hpos.mono fun d hd => hc _ _ hd
end System.Valid

namespace Zoom
variable (Q : Zoom S)
theorem loss_cold (h : S.Valid) (v : FinPlace K)
    {ν X : ℕ → Type} [∀ n, Finite (ν n)] [∀ n, Finite (X n)] [∀ n, Nonempty (X n)]
    (T : ∀ n, Trial A (ν n) (X n)) (w : ∀ n, ν n → ℝ) :
    Tendsto (fun j => S.loss (T (Q.b j)) (w (Q.b j)) (Q.cold v j)) Q.U (𝓝 0) :=
  Q.calm_cold (v := v) (fun n _ => S.loss (T n) (w n))
    (fun _ _ _ ht => h.bdd _ _ _ ht) (fun _ _ _ ht => h.nonneg _ _ ht)
    (fun n _ => h.mean_tendsto _ _ (fun _ => w n) tendsto_id)
end Zoom
end

/-!
## Scaling trials
-/

section
open OAI.NumberTheory.Transcendence.Tensor Cone OAI.NumberTheory.ExtendedRiemannHypothesis Filter
open Topology
variable {A B ν X : Type} [Field A] [Field B]
/-- Two bodies can use the same generating family before re-placement. -/
def MatchBody {p q : PriceAt B} (b : Body p.lab X) (c : Body q.lab X) : Prop :=
  ∃ t : Fam B X, b.Gen t ∧ c.Gen t

namespace MatchBody
variable {p q : PriceAt B}
theorem add {b b' : Body p.lab X} {c c' : Body q.lab X} :
    MatchBody b c → MatchBody b' c' → MatchBody (b+b') (c+c') := by
  exact fun ⟨t,h,k⟩ ⟨t',h',k'⟩ => ⟨_,h.add h',k.add k'⟩

variable [Finite X]
theorem view (V : View Plane X) : MatchBody (Body.view p.lab V) (Body.view q.lab V) :=
  ⟨_,Body.view_gen _ _,Body.view_gen _ _⟩

variable {g : ℝ} {hg : 0 < g}


variable [Costs] [Nonempty X] {b : Body (p.scale hg).lab X} {c : Body p.lab X} in
theorem cost_scale
    (h : MatchBody b c) (hb : b.Sep) (hc : c.Sep) (E : Env X) :
    b.cost E = g⁻¹ * (c.map (g • ·)).cost E := by
  obtain ⟨R,rfl⟩ := E.rows_exists
  have ht : Tendsto (fun r => g*r) atTop atTop := tendsto_id.const_mul_atTop hg
  refine tendsto_nhds_unique (Costs.tendsto_cost R hb) ?_
  refine (((Costs.tendsto_cost R (hc.map _)).comp ht).const_mul g⁻¹).congr (fun r => ?_)
  have h' : MatchBody (b.backed R r) (c.backed R r) := h.add (view _)
  have e : (R.backs r).map (g • ·) = R.backs (g*r) := by
    simp [Rows.backs, View.map_map, Function.comp_def, smul_smul]
  dsimp only [Function.comp_apply]
  rw [(show (b.backed R r).ord = g⁻¹ * ((c.backed R r).map (g • ·)).ord from by
    obtain ⟨t,h',k⟩ := h'
    rw [Costs.ord_eq h', Costs.ord_eq (k.map _)]
    exact PriceAt.scale_real _ _ _ _)]
  simp only [Body.backed, Body.add_map, Body.map_view, e, mul_sub, mul_assoc g r,
      inv_mul_cancel_left₀ hg.ne']
end MatchBody

variable [Costs] [Finite X] [Nonempty X]
theorem Trial.price_scale [Finite ν] (T : Trial A ν X) a (p : PriceAt B) w
    {g} (hg : 0 < g) :
    T.price (a.scale g) (p.scale hg) w = g⁻¹ * (T.scale g).price a p (g • w) := by
  rw [Trial.price, (by
    exact MatchBody.view T.tap |>.add
      ⟨_, Body.gen_sum fun s => T.gen_leg .. |>.atSite _,
        Body.gen_sum fun s => T.gen_leg .. |>.atSite _⟩ : MatchBody _ <| T.body a p <| g •
          w).cost_scale (T.body_sep ..) <| T.body_sep .., (by
    simp only [body, Body.add_map, Body.sum_map, Body.map_view, Leg.map_atSite]; rfl : (T.body
      ..).map _ = (T.scale g).body ..)]
  rfl
end

/-!
## A lower bound by reflection

Slide the tap view to its reflection; the midpoint cost is zero.
Used for boundedness in empirical product formula.
-/

open Cone Body OAI.NumberTheory.ExtendedRiemannHypothesis
variable {X : Type} [Finite X]
theorem slide_view L (V : View Plane X) f g t :
    Slide t (view L <| V.map f) (view L <| V.map g)
      <| view L <| V.map fun x => (1-t) • f x + t • g x := by
  let := V.finite_supp.fintype
  rw [(by
    ext a x y
    constructor
    rintro h ⟨b,_⟩ he
    change a = b at he
    subst b
    exact V.rel_layout_encode .. |>.mpr h
    intro h
    by_cases ha : a ∈ V.supp
    exact V.rel_layout_encode .. |>.mp <| h ⟨a,ha⟩ rfl
    exact V.rel_of_notMem ha .. : V = .join fun a : V.supp => .copy a.val (V.encode · a))]
  simp only [View.map_join, view_join, View.map_copy]
  exact slide_sum _ fun _ _ => slide_tap ..

variable {A B ν : Type} [Field A] [Field B] [Finite ν] [Costs] [Nonempty X]
variable (T : Trial A ν X) (a : Arena A B) (p : PriceAt B) (w : ν → ℝ)
theorem Trial.view_le_price : (view p.lab T.tap).cost T.env ≤ T.price a p w :=
  Costs.cost_mono _ (sep_view (fun _ _ => T.sep _ _)) (T.body_sep ..) (Body.le_add ..)
theorem Trial.mirror : - (T.scale <| -1).price a p w ≤ T.price a p w := by
  have sl := slide_view p.lab T.tap id ((-1:ℝ) • ·) <| 1/2
  rw [View.map_id, show (fun z : Plane => ((1:ℝ)-1/2) • id z + (1/2:ℝ) • (-1:ℝ) • z) =
    fun _ => 0 from funext fun _ => by norm_num, (by
    ext z x y
    use fun h hz => T.sep _ _ (h · hz.symm)
    exact fun h c hz => by rw [show x = y from h hz.symm] : T.tap.map (fun _ => (0 : Plane))
        = .copy 0 id)] at sl
  change Slide _ _ (view _ (T.scale _).tap) <| Body.tap .. at sl
  have h := Costs.cost_slide T.env sl (by norm_num)
    (sep_view fun _ _ => T.sep _ _)
    (sep_view fun _ _ => T.scale _ |>.sep _ _) <| sep_tap _
  rw [Costs.cost_tap_zero] at h
  refine (neg_le_neg <| T.scale _ |>.view_le_price ..).trans
    <| le_trans ?_ <| T.view_le_price ..
  rw [show (T.scale _).env = T.env from rfl]
  linarith
end OAI.NumberTheory.Beal.Gauss
