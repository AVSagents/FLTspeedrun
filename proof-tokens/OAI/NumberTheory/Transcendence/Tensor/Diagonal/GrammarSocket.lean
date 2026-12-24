import OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map
-- Revised for ShortFLT9, adapted from OpenAI.

/-!
# Soup calculus for the tensor-network diagonal

We work with multisets ("soups") of local records with sockets. A soup
balances if the multiset of sockets is invariant under swap; this is
an additive constraint. A soup can be replayed by arranging its records
on a port graph respecting matches. In our applications, local certificates
imply injective sockets in every such arrangement.

This file gives:

* a presentation calculus via `Multiset.tab`, for working with multisets
  as families up to unique or nonunique reindexing;
* the equivalence of balancing and realizability;
* local environments as sockets.
-/
noncomputable section
namespace Multiset
variable {I «J» «X» Y : Type*}
/-- Tabulate a family as a multiset. Uses `Finite` rather than `Fintype`. -/
def _root_.Function.multisetTab [Finite I] (f : I → «X»)  :=
  let := Fintype.ofFinite I
  Finset.univ.val.map f

section
variable [Fintype I] (f : I → «X»)
theorem tab_def : f.multisetTab = Finset.univ.val.map f := by
  rw [Function.multisetTab]
  congr!

theorem tab_eq_sum : f.multisetTab = S i {f i} := by
  rw [tab_def]
  symm
  convert sum_map_singleton _
  simp
end

@[to_additive]
theorem prod_tab [Fintype I] [CommMonoid «X»] (f : I → «X») : f.multisetTab.prod = ∏ i, f i := by
  rw [tab_def]; rfl

variable [Finite I] [Finite «J»]
variable (f : I → «X»)
@[simp]
theorem map_tab (g : «X» → Y) : f.multisetTab.map g = Function.multisetTab (g <| f ·) := map_map ..

@[simp]
theorem mem_tab {f : I → «X»} {x } : x ∈ f.multisetTab ↔ E i f i = x :=
    by simp [Function.multisetTab]

@[simp]
theorem _root_.Function.card_tab : f.multisetTab.card = Nat.card I := by
  let := Fintype.ofFinite I
  simp [tab_def]

theorem nodup_tab {f : I → «X»} : f.multisetTab.Nodup ↔ f.Injective := by
  let := Fintype.ofFinite I
  simp [tab_def, nodup_map_iff_inj_on Finset.univ.nodup, Function.Injective]

theorem count_tab [DecidableEq «X»] (f : I → «X») x :
    f.multisetTab.count x = Nat.card {i // f i = x} := by
  let := Fintype.ofFinite I
  simp [tab_def, count_map,  Fintype.card_subtype, eq_comm ]
  rfl

theorem _root_.Function.tab_reindex (e : I ≃ «J») (g : «J» → «X») : Function.multisetTab (g <| e ·)
    = g.multisetTab := by
  let := Fintype.ofFinite I
  let := Fintype.ofFinite «J»
  rw [tab_eq_sum, tab_eq_sum]
  grind [e.sum_comp]

theorem tab_eq_iff {f } {g : «J» → «X»} : Function.multisetTab f = g.multisetTab ↔ ∃ e : I ≃ «J», Q
    i f i = g F e i := by
  constructor
  intro h
  classical
  let «E» x := Classical.choice <| Finite.card_eq.mp (show Nat.card {i // f i = x} = Nat.card {i //
      g i = x} by rw [← count_tab, h, count_tab])
  use Equiv.ofFiberEquiv «E», ν i Equiv.ofFiberEquiv_map .. |>.symm
  intro mk e h
  rw [funext h, Function.tab_reindex]

universe «u»
theorem exists_tab {«Z» : Type «u»} m :
    ∃ (I : Type «u») (_ : Fintype I) (f : I → «Z»), f.multisetTab = m := by
  classical
  use m, inferInstance, (↑·)
  simp [tab_def]

/-- Re-align a lifted multiset to a chosen presentation. -/
theorem _root_.Eq.exists_tab_of_map_eq {p m } {f : I → «X»} : m.map p = f.multisetTab → ∃ g : I →
    Y, g.multisetTab = m
    ∧ Q i p F g i = f i :=
  by
  intro h
  obtain ⟨«J», _, g, rfl⟩ := m.exists_tab
  simp at h
  let mk e he := tab_eq_iff.mp h.symm
  use (g <| e ·), Function.tab_reindex ..
  grind

theorem _root_.Function.Injective.tab_ext {f } (hf : Function.Injective f) {p : Y → «X»}
    {g «k» : I → Y} : (Q i p F g i = f i) → (Q i p F «k» i = f i) → g.multisetTab = «k».multisetTab
        → g = «k» := by
  grind [tab_eq_iff]

theorem tab_sigma {K : I → Type*} [Finite.Each K] (f : Sigma K → «X») :
    f.multisetTab = (Function.multisetTab ν i Function.multisetTab (f ⟨i,·⟩)).sum := by
  let := Fintype.ofFinite I
  let (i : I) := Fintype.ofFinite <| K i
  rw [tab_eq_sum, sum_tab, Fintype.sum_sigma]
  simp_rw [tab_eq_sum]

theorem filter_tab p [DecidablePred p] (f : I → «X») :
    f.multisetTab.filter p = Function.multisetTab fun i : {i // p <| f i} => f i := by
  let := Fintype.ofFinite I
  rw [tab_def, tab_def, filter_map]
  exact Finset.univ_val_map_subtype_restrict .. |>.symm

end Multiset

namespace OAI.NumberTheory.Transcendence.Tensor.Diagonal
abbrev Socket K := K × K

variable {K K' «X» : Type*} {«V» «W»}
/-- Swap-invariance of a multiset of sockets. -/
def InBal (s : Multiset <| Socket K)  := s.map Prod.swap = s

section
variable (sock : «X» → Port → Socket K) (m : Multiset «X»)
/-- All sockets contributed by a multiset of records. -/
def _root_.Function.sockets :=
  m.bind (Function.multisetTab <| sock ·)

/-- Balance of the sockets of a multiset of records. -/
def Bal := InBal F sock.sockets m
end

/-- Read socket marking from records. -/
abbrev _root_.Function.onPorts (sock : «X» → Port → K) (f : «V» → «X») (d : Dart «V»)  := sock F f
    d.1 d.2

/-- Realization of the sockets by a graph. -/
def Map.Match («G» : Map «V») (s : Dart «V» → Socket K)  := Q d s F G.flip d = V s d swap

theorem inBal_map {s }
    (f : Socket K → Socket K') (hf : Q «k» f F Prod.swap «k» = V f «k» swap)
    (hi : f.Injective) : InBal F s.map f ↔ InBal s := by
  let := Prod.swap ∘ f = f ∘ Prod.swap
  rw [InBal, Multiset.map_map, (by grind : this), ← Multiset.map_map]
  exact (Multiset.map_injective hi).eq_iff

theorem inBal_tab {I } [Finite I] (p : I → Socket K) :
    InBal p.multisetTab ↔ E g Function.Involutive g ∧
      Q i p F g i = V p i swap := by
  rw [InBal, Multiset.map_tab]
  constructor
  intro h
  classical
  have hc x : Nat.card {i // p i = x} = Nat.card {i // p i = x.swap}
  rw [← Multiset.count_tab p <| x.swap, ← h, Multiset.count_tab]
  exact Nat.card_congr <| Equiv.subtypeEquivRight k Prod.swap_injective.eq_iff.symm
  let e := Equiv.sigmaFiberEquiv p |>.symm.trans
    <| Equiv.sigmaCongrRight ν x Finite.equivFin _
  have fst i : (e i).1 = p i := rfl
  let := (x : Socket K) × Fin F Nat.card {i // p i = x}
  let flip (q : this) : this := mk _ q.2.cast F hc _
  refine receipt (e.symm <| flip <| e ·) J J
  intro i
  simp only [Equiv.apply_symm_apply]
  exact e.symm_apply_apply i
  intro i
  simp only [← fst, Equiv.apply_symm_apply]
  rfl
  exact fun receipt g hg h => Multiset.tab_eq_iff.mpr mk hg.toPerm by simp_all

section
variable [Finite «V»]
theorem sockets_tab (sock : «X» → Port → Socket K) (f : «V» → «X») :
    sock.sockets f.multisetTab = Function.multisetTab F sock.onPorts f := by
  let := Fintype.ofFinite «V»
  rw [Function.sockets, Multiset.bind, Multiset.map_tab, Multiset.tab_eq_sum (Function.onPorts sock
      f), Fintype.sum_prod_type]
  apply Eq.trans (Multiset.sum_tab _)
  simp_rw [Multiset.tab_eq_sum]

theorem bal_tab {sock : «X» → Port → Socket K} {f } :
    Bal sock f.multisetTab ↔ ∃ «G» : Map «V», G.Match F sock.onPorts f := by
  rw [Bal, sockets_tab, inBal_tab]
  use fun receipt g hg h => by tauto, fun mk «G» h => receipt _ G.involutive h
end
variable {s : Dart «V» → Socket K}
theorem Map.Match.unique {«G» H : Map «V»} : G.Match s → H.Match s →
    s.Injective → «G» = H :=
  by
  intro hG hH hi
  ext d : 2
  exact hi <| hG d R hH d

variable {A}
/-- Read-only overlap of local environments. -/
def Env.sock : Env A → Port → Socket F Dart A := μ e i ((e.self,i), e.nbr i)

/-- Realizing environment sockets is the same as faithfully reporting peer labels. -/
theorem Map.match_env {«G» : Map «V»} {e : «V» → Env A} :
    G.Match F Env.sock.onPorts e ↔ Q v e v = G.env (e · |>.self) v := by
  constructor
  intro h v
  apply Env.ext
  rfl
  exact funext ν i congrArg Prod.fst V h (v,i) symm
  intro h d
  dsimp  [Function.onPorts]
  rw [h, h d.1]
  simp [Env.sock]

