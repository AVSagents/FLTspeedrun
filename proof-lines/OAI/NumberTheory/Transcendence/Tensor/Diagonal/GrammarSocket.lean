module -- Revised for ShortFLT9, adapted from OpenAI.
public import Mathlib.Basic.Finite.Sigma
public import OAI.NumberTheory.Transcendence.Tensor.Diagonal.Map
import Mathlib.Data.Multiset.Fintype

open scoped Classical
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

@[expose] public section
noncomputable section
namespace Multiset
variable {I J X Y : Type*}
/-- Tabulate a family as a multiset. Uses `Finite` rather than `Fintype`. -/
def tab [Finite I] (f : I → X) : Multiset X :=
  let _ := Fintype.ofFinite I
  Finset.univ.val.map f

theorem tab_def [Fintype I] (f : I → X) : tab f = Finset.univ.val.map f := by
  rw [tab]
  congr!

theorem tab_eq_sum [Fintype I] (f : I → X) : tab f = ∑ i, {f i} := by
  rw [tab_def]
  symm
  convert sum_map_singleton _
  simp

@[to_additive]
theorem prod_tab [Fintype I] [CommMonoid X] (f : I → X) : (tab f).prod = ∏ i, f i := by
  simp [tab_def]

variable [Finite I] [Finite J]
@[simp]
theorem map_tab (f : I → X) (g : X → Y) : (tab f).map g = tab (fun i => g (f i)) := map_map ..

@[simp]
theorem mem_tab {f : I → X} {x : X} : x ∈ tab f ↔ ∃ i, f i = x := by simp [tab]

@[simp]
theorem card_tab (f : I → X) : card (tab f) = Nat.card I := by
  let := Fintype.ofFinite I
  simp [tab_def, Nat.card_eq_fintype_card]

theorem nodup_tab {f : I → X} : Nodup (tab f) ↔ Function.Injective f := by
  let := Fintype.ofFinite I
  simp [tab_def, nodup_map_iff_inj_on Finset.univ.nodup, Function.Injective]

theorem count_tab [DecidableEq X] (f : I → X) (x : X) :
    count x (tab f) = Nat.card {i // f i = x} := by
  let := Fintype.ofFinite I
  simp [tab_def, count_map, Nat.card_eq_fintype_card, Fintype.card_subtype, eq_comm (a := x)]
  rfl

theorem tab_reindex (e : I ≃ J) (g : J → X) : tab (g <| e ·) = tab g := by
  let := Fintype.ofFinite I
  let := Fintype.ofFinite J
  grind [tab_eq_sum, e.sum_comp]

theorem tab_eq_iff {f : I → X} {g : J → X} : tab f = tab g ↔ ∃ e : I ≃ J, ∀ i, f i = g (e i) := by
  constructor
  · intro h
    have hall x : Nat.card {i // f i = x} = Nat.card {j // g j = x} := by
      rw [← count_tab, ← count_tab, h]
    let E x := Classical.choice (Finite.card_eq.mp (hall x))
    exact ⟨Equiv.ofFiberEquiv E, fun i => (Equiv.ofFiberEquiv_map E i).symm⟩
  · exact fun ⟨e, h⟩ => by rw [funext h, tab_reindex]

universe u
section
variable {Z : Type u} (m : Multiset Z) (f : I × J → X)
theorem exists_tab :
    ∃ (I : Type u) (_ : Fintype I) (f : I → Z), tab f = m := by
  exact ⟨m, inferInstance, (fun a => ↑a), by simp [tab_def]⟩

/-- Re-align a lifted multiset to a chosen presentation. -/
theorem exists_tab_of_map_eq {p} {m} {f : I → X} (h : m.map p = tab f) :
    ∃ g : I → Y, tab g = m ∧ ∀ i, p (g i) = f i := by
  obtain ⟨J, _, g, rfl⟩ := exists_tab m
  rw [map_tab] at h
  exact (tab_eq_iff.mp h.symm).elim fun e he => ⟨(g <| e ·), tab_reindex .., fun i => (he i).symm⟩

theorem tab_ext {f} (hf : Function.Injective f) {p : Y → X}
    {g k : I → Y} : (∀ i, p (g i) = f i) → (∀ i, p (k i) = f i) → tab g = tab k → g = k := by
  grind [tab_eq_iff]

theorem tab_sigma {K : I → Type*} [∀ i, Finite (K i)] (f : Sigma K → X) :
    tab f = (tab fun i => tab fun j => f ⟨i,j⟩).sum := by
  let := Fintype.ofFinite I
  let (i : I) := Fintype.ofFinite (K i)
  grind [tab_eq_sum, sum_tab, Fintype.sum_sigma]

theorem tab_prod : tab f = (tab fun i => tab fun j => f (i,j)).sum := by
  let := Fintype.ofFinite I
  let := Fintype.ofFinite J
  rw [tab_eq_sum, sum_tab, Fintype.sum_prod_type]
  simp_rw [tab_eq_sum]
end

theorem filter_tab (p : X → Prop) [DecidablePred p] (f : I → X) :
    (tab f).filter p = tab (fun i : {i // p (f i)} => f i) := by
  let := Fintype.ofFinite I
  rw [tab_def, tab_def, filter_map]
  exact (Finset.univ_val_map_subtype_restrict f (p ∘ f)).symm

variable {s : X → X} in
/-- A balanced tabulation can be paired involutively. -/
theorem tab_involutive (hs : Function.Involutive s) {f : I → X}
    (h : tab f = tab (s ∘ f)) : ∃ g : I → I, Function.Involutive g ∧ ∀ i, f (g i) = s (f i) := by
  have hc x : Nat.card {i // f i = x} = Nat.card {i // f i = s x} := by
    simpa [← count_tab f (s x), h, count_tab] using Nat.card_congr (Equiv.subtypeEquivRight
        (fun _ => hs.injective.eq_iff.symm))
  -- rank copies of each key
  let e := (Equiv.sigmaFiberEquiv f).symm.trans
    (Equiv.sigmaCongrRight fun x => Finite.equivFin {i // f i = x})
  have fst (i : I) : (e i).1 = f i := rfl
  let flip (p : (x : X) × Fin (Nat.card {i // f i = x})) :
      (x : X) × Fin (Nat.card {i // f i = x}) := ⟨s p.1, Fin.cast (hc _) p.2⟩
  have flip2 : Function.Involutive flip := fun p => Sigma.ext (hs p.1) <| (Fin.heq_ext_iff
      (congrArg (fun x => Nat.card {i // f i = x}) (hs p.1))).mpr rfl
  exact ⟨(e.symm <| flip <| e ·), by simp [Function.Involutive, flip2 _], fun i => by grind⟩
end Multiset

namespace OAI.NumberTheory.Transcendence.Tensor.Diagonal
abbrev Socket (K : Type*) := K × K

variable {K K' X : Type*} {V W : Type}
/-- Swap-invariance of a multiset of sockets. -/
def InBal (s : Multiset (Socket K)) : Prop := s.map Prod.swap = s

/-- All sockets contributed by a multiset of records. -/
def sockets (sock : X → Port → Socket K) (m : Multiset X) := m.bind fun x => Multiset.tab <| sock x

/-- Balance of the sockets of a multiset of records. -/
def Bal (sock : X → Port → Socket K) (m : Multiset X) : Prop := InBal (sockets sock m)

section
variable (sock : X → Port → K) (G : Map V) {s} (f : Socket K → Socket K')
/-- Read socket marking from records. -/
abbrev onPorts (f : V → X) (d : Dart V) : K := sock (f d.1) d.2

/-- Realization of the sockets by a graph. -/
def Map.Match (s : Dart V → Socket K) : Prop := ∀ d, s (G.flip d) = (s d).swap
theorem InBal.map {s} (hs : InBal s)
    (f : Socket K → Socket K') (hf : ∀ k, f (Prod.swap k) = (f k).swap) : InBal <| s.map f := by
  rw [InBal, Multiset.map_map, (by grind : Prod.swap ∘ f = f ∘ Prod.swap), ← Multiset.map_map, hs]

theorem inBal_map (hf : ∀ k, f (Prod.swap k) = (f k).swap)
    (hi : Function.Injective f) : InBal (s.map f) ↔ InBal s := by
  refine ⟨fun h => ?_, fun h => h.map f hf⟩
  rw [InBal, Multiset.map_map, (by grind : Prod.swap ∘ f = f ∘ Prod.swap), ← Multiset.map_map] at h
  exact Multiset.map_injective hi h
end

theorem InBal.filter {s : Multiset (Socket K)} (hs : InBal s)
    (p : Socket K → Prop) [DecidablePred p] : (∀ k, p k.swap ↔ p k) → InBal (s.filter p) :=
        fun hp => by
      rw [InBal]
      symm
      calc s.filter p
        _ = (s.map Prod.swap).filter p := by rw [hs]
        _ = _ := by
          rw [Multiset.filter_map]
          exact congrArg _ (Multiset.filter_congr (p := p ∘ Prod.swap) (q := p) (fun k _ => hp k))

theorem inBal_count [DecidableEq K] {s : Multiset (Socket K)} :
    InBal s ↔ ∀ k, s.count k.swap = s.count k := by
  rw [InBal, Multiset.ext]
  have H (k : Socket K) := Multiset.count_map_eq_count' Prod.swap s Prod.swap_injective k.swap
  grind

theorem inBal_tab {I} [Finite I] (p : I → Socket K) :
    InBal (Multiset.tab p) ↔ ∃ g, Function.Involutive g ∧
      ∀ i, p (g i) = (p i).swap := by
  rw [InBal, Multiset.map_tab]
  use fun h => Multiset.tab_involutive Prod.swap_swap h.symm
  exact fun ⟨g,hg,h⟩ => Multiset.tab_eq_iff.mpr ⟨hg.toPerm, by simp_all⟩

theorem sockets_tab [Finite V] (sock : X → Port → Socket K) (f : V → X) :
    sockets sock (Multiset.tab f) = Multiset.tab (onPorts sock f) := by
  rw [sockets, Multiset.bind, Multiset.map_tab, Multiset.tab_prod (onPorts sock f)]
  rfl

theorem bal_tab [Finite V] {sock : X → Port → Socket K} {f : V → X} :
    Bal sock (Multiset.tab f) ↔ ∃ G : Map V, G.Match (onPorts sock f) := by
  rw [Bal, sockets_tab, inBal_tab]
  exact ⟨fun ⟨g,hg,h⟩ => ⟨⟨g,hg⟩, h⟩, fun ⟨G,h⟩ => ⟨_, G.involutive, h⟩⟩

variable {s : Dart V → Socket K} {G H : Map V} in
theorem Map.Match.unique
    (hG : G.Match s) (hH : H.Match s) (hi : Function.Injective s) : G = H := by
  ext d : 2
  exact hi ((hG d).trans (hH d).symm)

variable {s : Dart V → Socket K} {G : Map V} in
theorem Map.Match.rename (h : G.Match s) (e : V ≃ W) :
    (G.rename e).Match (s ∘ onDart e.symm) := by
  intro d
  simpa [Map.rename_flip, onDart] using h (onDart e.symm d)

variable {A : Type}
/-- Read-only overlap of local environments. -/
def Env.sock (e : Env A) (i : Port) : Socket (Dart A) := ((e.self,i), e.nbr i)

/-- Realizing environment sockets is the same as faithfully reporting peer labels. -/
theorem Map.match_env {G : Map V} {e : V → Env A} :
    G.Match (onPorts Env.sock e) ↔ ∀ v, e v = G.env (e · |>.self) v := by
  constructor
  intro h v
  apply Env.ext
  rfl
  exact funext fun i => congrArg Prod.fst (h (v,i)).symm
  intro h d
  dsimp [onPorts]
  rw [h, h d.1]
  simp [Env.sock]

theorem Map.match_env_of (G : Map V) (f : V → A) : G.Match (onPorts Env.sock (G.env f)) :=
  match_env.mpr fun _ => rfl
end OAI.NumberTheory.Transcendence.Tensor.Diagonal
