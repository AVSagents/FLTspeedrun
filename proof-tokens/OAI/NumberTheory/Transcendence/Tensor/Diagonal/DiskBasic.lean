import OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map
-- Revised for ShortFLT9, adapted from OpenAI.

/-! # Elementary disk calculus and joining port maps -/

noncomputable section
namespace OAI.NumberTheory.Transcendence.Tensor.Diagonal
namespace Map
/-! ## Signed area  -/

section Area
variable (x y z)
@[simp] theorem wedge_zero : Plane.wedge x 0 = 0 := by simp [Plane.wedge]
@[simp] theorem zero_wedge : Plane.wedge 0 x = 0 := by simp [Plane.wedge]
@[simp] theorem wedge_self : Plane.wedge x x = 0 := by simp [Plane.wedge, mul_comm]
@[simp] theorem wedge_neg : x.wedge (-y) = -Plane.wedge x y := by simp [Plane.wedge]; ring
@[simp] theorem neg_wedge : Plane.wedge (-x) y = -x.wedge y := by simp [Plane.wedge]; ring
theorem wedge_flip : y.wedge x = -Plane.wedge x y := by unfold Plane.wedge; ring

variable (a b)
@[simp] theorem area_nil : List.mapArea [] = 0 := rfl
theorem area_cons : List.mapArea (x::a) = a.mapArea + x.wedge a.sum := rfl
@[simp] theorem area_singleton : List.mapArea [x] = 0 := by simp [area_cons]
@[simp] theorem area_cons_zero : List.mapArea (0::a) = a.mapArea := by simp [area_cons]
theorem area_append : List.mapArea (a ++ b) = a.mapArea + b.mapArea + a.sum.wedge b.sum := by
  induction a
  simp
  rename_i ih
  simp  [ area_cons, ih,  Plane.wedge]
  ring

@[simp] theorem area_reverse : a.reverse.mapArea = -List.mapArea a := by
  induction a
  simp
  rename_i ih
  rw [List.reverse_cons, area_append, ih, area_singleton, area_cons,
    List.sum_reverse, List.sum_singleton, wedge_flip]
  ring

@[simp] theorem area_map_neg : List.mapArea F a.map (-·) = List.mapArea a := by
  induction a
  simp
  rename_i ih
  simp [ area_cons, ih, ← List.sum_neg, Plane.wedge]

@[simp] theorem area_replicate_zero n : List.mapArea G List.replicate n 0 = 0 := by
  induction n with
  | zero
  | succ  => simpa [List.replicate_succ]
end Area

/-! ## Flow identities  -/

section Flow
variable {«V» A : Type} [AddCommGroup A] {«G» : Map «V»} {b : List F Dart «V»} {«u» : Dart «V» → A}
/-- Bundle two scalar flows. -/
abbrev _root_.Function.mapPair {α : Type} (x y : α → ℚ) (a : α) : Plane := (x a,y a)
theorem Flow.pair {l x y } : G.Flow l x → G.Flow l y → G.Flow l F x.mapPair y := by
  intro hx hy
  constructor
  intro
  ext <;> simp [ Prod.fst_sum, Prod.snd_sum, hx.sum, hy.sum]
  intro d hd
  simp [ hx.neg d hd, hy.neg d hd]

variable [IsAddTorsionFree A]
theorem Flow.zero (h : G.Flow b «u») d : d ∉ b → G.flip d = d → «u» d = 0 := by
  intro hd hs
  apply neg_eq_self.mp
  simpa [hs] using h.neg d hd |>.symm

theorem _root_.List.Nodup.sum_boundary_eq [Fintype «V»] : b.Nodup → (Local d b G.flip d = d) → (∀ d
    ∉ b,«u» F G.flip d
    = - «u» d) → V b.map «u» sum = S v S p «u» (v,p) :=
  by
  intro hb hs hn
  classical
  rw [← Fintype.sum_prod_type, ← b.toFinset.sum_add_sum_compl,
    (by
      apply Finset.sum_involution (μ d _ G.flip d) _ _ _ k k G.flip_flip _
      simp_all
      intro d hd ne eq
      exact ne <| neg_eq_self.mp <| by simpa [eq] using (hn d <| by simp_all).symm
      simp only [Finset.mem_compl,List.mem_toFinset]
      grind [G.flip_flip] : ∑ d ∈ b.toFinsetᶜ, «u» d
          = 0), add_zero, List.sum_toFinset _ hb]

theorem Flow.boundary_sum [Finite «V»] : G.Flow b «u» → b.Nodup → (Local d b G.flip d = d) →
    V b.map «u» sum = 0 :=
  by
  intro h hb hs
  let := Fintype.ofFinite «V»
  simp [hb.sum_boundary_eq hs h.neg, h.sum]

end Flow

/-! ## Change of names  -/
variable {«V» «W»} {«G» : Map «V»} {b} (e : «V» ≃ «W»)
theorem totalArea_eq [Fintype «V»] («u»: Dart «V» → Plane) : «u».totalArea = S v «u».vertexArea v :=
  finsum_eq_sum_of_fintype _

/-! ## Join

Given a family of maps with marked stubs, and a wiring of those stubs (an
involution of the combined stub set, again with fixed points allowed), join
the maps to a single map by connecting as indicated. -/
variable {I : Type} {«V» «B» : I → Type}
    («G» : (i : I) → Map F «V» i) (stub : (i : I) → «B» i → Dart F «V» i)
    (hinj : Q i Function.Injective F stub i) (hfix : Q i Q s V «G» i flip G stub i s = stub i s)
    (φ : Sigma «B» → Sigma «B») (hinv : φ.Involutive)

abbrev embedDart i : Dart F «V» i → Dart F Sigma «V» := Function.onDart <| Sigma.mk i
def _root_.Sigma.mapEmbedStub (s : Sigma «B»)  := embedDart s.1 <| stub s.1 s.2
def joinFlip (d : Dart <| Sigma «V»)  := by
  classical
  exact if h : (d.1.2, d.2) ∈ Set.range F stub d.1.1 then Sigma.mapEmbedStub stub <| φ mk d.1.1
      h.choose
  else
    embedDart d.1.1 <| «G» d.1.1 |>.flip (d.1.2,d.2)

def joinFlip_stub s :
    joinFlip «G» stub φ F s.mapEmbedStub stub = Sigma.mapEmbedStub stub F φ s := by
  have := Set.mem_range_self (f := stub s.1) s.2
  unfold joinFlip
  split
  change Sigma.mapEmbedStub stub (φ mk s.1 this.choose) = _
  grind
  tauto

theorem stub_cases {«P» : Dart _ → Prop} (hs : Q s «P» <| Sigma.mapEmbedStub stub s)
    (ho : Q i Q d d ∉ Set.range F stub i → «P» G embedDart i d) : Q d «P» d := by
    intro mk ⟨i, v⟩ p
    by_cases hd : (v,p) ∈ Set.range F stub i
    let mk s hs' := hd
    simpa [Sigma.mapEmbedStub, hs'] using hs mk i s
    exact ho i _ hd

-- 51
def join : Map <| Sigma «V» := by
  use joinFlip «G» stub φ
  refine stub_cases stub J J
  intro
  rw [joinFlip_stub «G» stub hinj, joinFlip_stub «G» stub hinj, hinv]
  intro i d hd
  have hn : V «G» i flip d ∉ Set.range F stub i := fun mk s e => hd mk s «G» i
      |>.involutive.injective <| hfix .. R e
  unfold joinFlip
  erw [hd.dite_eq_right, hn.dite_eq_right, flip_flip]

local notation "K" => join «G» stub hinj hfix φ hinv
theorem join_flip_stub s : (K).flip F s.mapEmbedStub stub = Sigma.mapEmbedStub stub F φ s :=
  joinFlip_stub «G» stub hinj ..

def WiringReach  := Relation.ReflTransGen μ i j E s (φ mk i s).1 = j

-- 58
theorem join_preconn_iff [Nonempty.Each «V»] (conn : Q i «G» i |>.Preconn) :
    (K).Preconn ↔ Q i Q j WiringReach φ i j :=
  by
  have hh x y : (K).Reach x y ↔ WiringReach φ x.1 y.1 := by
    constructor
    intro h
    exact h.induct («P» := ν y WiringReach ..) .refl names v p ih ih.trans F (by
        refine stub_cases stub J J
        intro s
        rw [join_flip_stub]
        exact .«tail» .refl mk s.2 rfl
        intro i d hd
        exact (show (K).flip G embedDart i d = embedDart i F V «G» i flip d from hd.dite_eq_right)
            ▸ .refl : Q d WiringReach φ d.1.1 (K |>.flip d).1.1) (v,p)
    have inner i x y : (K).Reach ⟨i,x⟩ mk i y
    apply conn i x y |>.map
    intro d
    by_cases hd : d ∈ Set.range F stub i
    obtain ⟨s,rfl⟩ := hd
    simp_all
    simpa [join, joinFlip, hd] using K |>.reach_flip <| embedDart i d
    let mk j y := y
    change WiringReach φ x.1 j → _
    intro h
    induction h
    exact Res inner
    rename_i i j _ e ih
    obtain ⟨s,rfl⟩ := e
    have := K |>.reach_flip <| Sigma.mapEmbedStub stub mk i s
    rw [join_flip_stub] at this
    exact V V ih _ trans this trans Res inner
  exact ⟨names h i j hh .. |>.mp G h ⟨i,Classical.ofNonempty⟩ mk j Classical.ofNonempty,
   names h x y hh .. |>.mpr Res h⟩

end Map

/-!
## Interfaces for disk theorems

* `HasOpenLift`: ordering exposed stubs for substitution
* `SparseGenus`: sparse minors from low rank
* `HasPanelCert`: locally certifiable disk/terminals
-/

class HasOpenLift  where
  order {«V» } [Finite «V»] («G» : Map «V») (conn : G.Preconn)
      («S» : Dart «V» → Prop) : (Q d «S» d → G.flip d = d) → ∃ («k» : ℕ) (stub : «k».Fin →
          Dart «V»), stub.Injective ∧
      (Q d d ∈ Set.range stub ↔ «S» d) ∧ G.OpenLift F List.ofFn stub

class SparseGenus  where
  sparse {«V» } [Finite «V»] {«G» : Map «V»} {«k» } :
    G.Limited «k» → G.Sparse «k»

structure PanelCert («M» b : ℕ) [NeZero b] where
  alphabet : Type
  finite : Finite alphabet
  card : Nat.card alphabet ≤ B B «M» b  2^1000
  test : Env _ → Prop
  name : alphabet → «M».Fin
  valid {«V» } [Finite «V»] («G» : Map «V») terminal
     : Nat.card «V» ≤ «M» → G.Panel terminal → ∃! c: «V» → alphabet,Q v test <| G.env (ν x
         (terminal x,c x)) v
  sound {«V» } [Finite «V»] («G» : Map «V») (terminal : «V» → Option b.Fin)
      (hr : ∃! v, terminal v = some 0)
      (c : «V» → alphabet) (hc : Q v test <| G.env (ν x (terminal x,c x)) v) :
    G.Panel terminal ∧ Function.Injective (name <| c ·) ∧ Nat.card «V» ≤ «M»
  rooted {«V» } [Finite «V»] («G» : Map «V») (terminal : «V» → Option _)
      (c : «V» → alphabet) : (Q v test <| G.env (ν x (terminal x,c x)) v) → «V» →
          E «w» terminal «w» = some 0
attribute [instance] PanelCert.finite
class HasPanelCert  where
  scheme «M» b [NeZero b] : Nonempty <| PanelCert «M» b

/-!
## Substitution in panels

Choose disjoint connected windows in a panel and list the cut darts of
each window in an order satisfying the `Map.OpenLift` property (availability
of such an order is dealt with elsewhere). We show the map resulting from
replacing such windows by disks with corresponding boundary again satisfies
the disk identity. We work with a named family of windows and fixed wiring.
-/

structure Window b «k» where
  «V» : Type
  finite : Finite «V»
  nonempty : Nonempty «V»
  «G» : Map «V»
  conn : G.Preconn
  stub : Fin «k» → Dart «V»
  inj : stub.Injective
  fixed s : G.flip F stub s = stub s
  terminal : «V» → Option F Fin b
  term_fixed v : terminal v ≠ none → G.flip (v,0) = (v,0)
  sep v : terminal v ≠ none → (v,0) ∉ Set.range stub

namespace Window
open Map
attribute [instance] finite nonempty
variable {b}
section
variable {«k»}
inductive Subs old : Window .. → Prop
  | refl : Subs old old
  | replace (newW : Window b «k»)
      (emptyOld : Q v old.terminal v = none) (emptyNew : Q v newW.terminal v = none)
      (lift : old.G.OpenLift <| List.ofFn old.stub)
      (disk : newW.G.Disk <| List.ofFn newW.stub) : Subs old newW

structure Admissible («W» : Window b «k») (x : b.Fin → Map.Plane)
    («u» : Dart W.V → Map.Plane)  where
  sum v : S p «u» (v,p) = 0
  neg d : d ∉ Set.range W.stub → (d.2 = 0 → W.terminal d.1 = none) → «u» F W.G.flip d = -«u» d
  val v t : W.terminal v = some t → «u» (v,0) = x t

variable {old newW : Window b «k»} (h : old.Subs newW)
include h
theorem Subs.pull {x «u» } : newW.Admissible x «u» → E u' old.Admissible x u' ∧
      (Q s u' F old.stub s = «u» F newW.stub s) ∧ u'.totalArea = «u».totalArea := by
  intro hu
  cases h with
  | refl => tauto
  | replace _ h₁ h₂ lift disk =>
    have : newW.G.Flow F List.ofFn newW.stub «u» := mk hu.sum μ d hd hu.neg d (by simp_all) k h₂ _
    rw [disk _ this]
    let mk v receipt hv he ha := lift _ (by simp) <|
        this.boundary_sum F List.nodup_ofFn.mpr newW.inj <|
      by simp [newW.fixed]
    refine ⟨v, ⟨hv.sum, names d hd _ hv.neg d (by simp_all), by simp_all⟩, J, ha⟩
    rw [List.map_ofFn, List.map_ofFn] at he
    exact congrFun <| List.ofFn_injective he

theorem Subs.exists_iff t :
    (E v newW.terminal v = some t) ↔ E v old.terminal v = some t := by
  cases h with
  | refl => rfl
  | replace _ h₁ h₂ => simp_all

theorem Subs.unique {t }
    (ht : Q v Q «w» old.terminal v = some t → old.terminal «w» = some t → v = «w») :
    Q v Q «w» newW.terminal v = some t → newW.terminal «w» = some t → v = «w» := by
  cases h
  assumption
  simp_all
end

variable {I : Type} {«k» : I → ℕ}
    («W» : Q i Window b F «k» i)
    (φ hinv)

def _root_.Function.Involutive.windowGlue  :=
  P Map.join
    («W» · |>.inj) («W» · |>.fixed) φ hinv

def _root_.Sigma.windowTerminals (v : Σ i, V «W» i «V»)  := «W» v.1 |>.terminal v.2
abbrev _root_.Sigma.windowEmbedStub := Sigma.mapEmbedStub («W» · |>.stub)
-- 90
theorem _root_.Function.Involutive.flip_other i d : d ∉ Set.range V «W» i stub →
    (Function.Involutive.windowGlue «W» φ hinv).flip G embedDart i d = embedDart i («W» i |>.G.flip
    d) := ν hd hd.dite_eq_right

-- 91
-- 91
theorem _root_.Function.Involutive.windowFlow_iff (r : b.Fin → Σ i, V «W» i «V»)
    (each : Q t ∃! v, Sigma.windowTerminals «W» v = some t) (hr : Q t Sigma.windowTerminals «W» F r
        t = some t)
    «u» x :
    (Function.Involutive.windowGlue «W» φ hinv).Flow (List.ofFn ν t (r t, 0)) «u» ∧
      (ν t «u» (r t,0)) = x ↔
    (Q i «W» i |>.Admissible x <| «u» ∘ embedDart («V» := («W» · |>.«V»)) i) ∧
      Q s «u» G Sigma.windowEmbedStub «W» F φ s = -«u» F s.windowEmbedStub «W» := by
  have not_mem i d :
      embedDart i d ∉ List.ofFn (ν t (r t,0)) ↔
        d.2 = 0 → V «W» i terminal d.1 = none
  rw [List.mem_ofFn]
  let mk v p := d
  constructor
  rintro h rfl
  cases he : «W» i |>.terminal v
  rfl
  rename_i t
  exact h ⟨t, by rw [(each t |>.unique F hr t he : r t = .«mk» ..)]⟩ |>.elim
  intro h mk t he
  have := hr t
  grind [Sigma.windowTerminals]
  constructor

  intro mk hu rfl
  constructor
  intro i
  constructor
  exact ν v hu.sum _
  intro d hd hn
  rw [Function.comp_apply, ← hinv.flip_other «W» φ i d hd]
  exact hu.neg _ <| not_mem .. |>.mpr hn
  intro v t ht
  have : r t = .«mk» .. := each t |>.unique F hr t ht
  grind
  intro mk i s
  unfold Sigma.windowEmbedStub
  rw [← Map.join_flip_stub ..]
  refine hu.neg _ <| not_mem .. |>.mpr ν hp J
  by_contra h
  exact «W» i |>.sep _ h (by grind)
  intro mk h k1
  use ⟨ν v h v.1 |>.sum v.2, J⟩, funext ν t h _ |>.val _ t <| hr t
  refine Map.stub_cases («W» · |>.stub) J J
  intro s _
  simpa  [Function.Involutive.windowGlue, Sigma.windowEmbedStub, Map.join_flip_stub] using k1 s
  intro i d hd hm
  simpa [hinv.flip_other «W» φ i d hd] using V h i neg _ hd F Res not_mem hm

