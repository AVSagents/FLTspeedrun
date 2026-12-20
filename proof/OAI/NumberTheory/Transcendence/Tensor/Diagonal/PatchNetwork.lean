module -- Direct boundary support for ShortFLT4, adapted from OpenAI.

public import OAI.NumberTheory.Transcendence.Tensor.Diagonal.PatchSpec
import OAI.NumberTheory.Transcendence.Tensor.Diagonal.DiskBasic

/-!
# Grafting open networks

For building the tree-shaped pieces we use basic operations on open
networks, with lists for the ordered boundaries.

Here we give the grafting operation on the underlying maps, and
verify the disk and connectivity properties; we also define open
evaluation and show the evaluation formula for grafting.
-/

@[expose] public section
noncomputable section
namespace OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch

structure Network (V : Type) where
  graph : Map V
  rule : V → LocalRule

abbrev Signal := ℕ × ℕ

namespace Network

variable {V W : Type}

abbrev States (A : Network V) := ∀ v, (A.rule v).state

abbrev msg (A : Network V) : A.States → Dart V → Signal := LocalRule.messages A.rule

def weight (A : Network V) (s : A.States) : ℤ := ∏ᶠ v, (A.rule v).wt (s v)

structure Legal (A : Network V) (l : List (Dart V)) (s : A.States)
    (x : List Signal) : Prop where
  flip (d) (hd : d ∉ l) : A.msg s (A.graph.flip d) = (A.msg s d).swap
  boundary : l.map (A.msg s) = x

open Classical in
def eval (A : Network V) (l : List (Dart V)) (x : List Signal) : ℤ :=
  ∑ᶠ s, if A.Legal l s x then A.weight s else 0

structure Good (A : Network V) (l : List (Dart V)) : Prop where
  nodup : l.Nodup
  stub (d) (hd : d ∈ l) : A.graph.flip d = d
  disk : A.graph.Disk l
  preconn : A.graph.Preconn

/-! ## Grafting -/

abbrev left : Dart V → Dart (V ⊕ W) := onDart Sum.inl
abbrev right : Dart W → Dart (V ⊕ W) := onDart Sum.inr

theorem left_inj : Function.Injective (left (V := V) (W := W)) := by
  rintro ⟨_, _⟩ ⟨_, _⟩
  simp [left, onDart]

theorem right_inj : Function.Injective (right (V := V) (W := W)) := by
  rintro ⟨_, _⟩ ⟨_, _⟩
  simp [right, onDart]

structure Joint (A : Network V) (B : Network W) (l : List (Dart V))
    (p : Dart V) (r : List (Dart V)) (q : Dart W) (t : List (Dart W)) : Prop where
  first : A.Good (l ++ p::r)
  second : B.Good (q::t)

namespace Joint

open Classical

variable {A : Network V} {B : Network W} {l r : List (Dart V)} {p : Dart V}
  {q : Dart W} {t : List (Dart W)} (J : Joint A B l p r q t)

def legs (_ : Joint A B l p r q t) : List (Dart (V ⊕ W)) :=
  l.map left ++ t.map right ++ r.map left

def swap (_ : Joint A B l p r q t) : Dart (V ⊕ W) → Dart (V ⊕ W)
  | (.inl v, i) => if (v,i) = p then right q else left (A.graph.flip (v,i))
  | (.inr w, i) => if (w,i) = q then left p else right (B.graph.flip (w,i))

theorem swap_left (d : Dart V) :
    J.swap (left d) = if d = p then right q else left (A.graph.flip d) := rfl

theorem swap_right (d : Dart W) :
    J.swap (right d) = if d = q then left p else right (B.graph.flip d) := rfl

theorem darts {P : Dart (V ⊕ W) → Prop} :
    (∀ d, P d) ↔ (∀ d, P (left d)) ∧ (∀ d, P (right d)) :=
  ⟨fun h => ⟨fun _ => h _, fun _ => h _⟩, fun h =>
    fun | (.inl v,i) => h.1 (v,i) | (.inr w,i) => h.2 (w,i)⟩

def graft : Network (V ⊕ W) where
  rule := Sum.elim A.rule B.rule
  graph := ⟨J.swap, by
    rw [Function.Involutive, darts]
    constructor
    · intro d
      by_cases h : d = p <;> simp [h, swap_left, swap_right,
        A.graph.involutive.eq_iff, J.first.stub p (by simp)]
    · intro d
      by_cases h : d = q <;> simp [h, swap_right, swap_left,
        B.graph.involutive.eq_iff, J.second.stub q (by simp)]⟩

theorem flip_left (d : Dart V) :
    J.graft.graph.flip (left d) = if d = p then right q else left (A.graph.flip d) := rfl
theorem flip_right (d : Dart W) :
    J.graft.graph.flip (right d) = if d = q then left p else right (B.graph.flip d) := rfl

theorem left_mem (d : Dart V) :
    left d ∈ J.legs ↔ d ∈ l ++ p::r ∧ d ≠ p := by
  have ne (e : Dart W) : right e ≠ left d := by simp [right,left,onDart]
  obtain ⟨-, hr, hlr⟩ := List.nodup_append.mp J.first.nodup
  have hl : p ∉ l := fun he => hlr p he p List.mem_cons_self rfl
  have hp := (List.nodup_cons.mp hr).1
  simp [legs, left_inj.eq_iff, ne]
  grind

theorem right_mem (d : Dart W) :
    right d ∈ J.legs ↔ d ∈ q::t ∧ d ≠ q := by
  have ne (e : Dart V) : left e ≠ right d := by simp [right,left,onDart]
  have hq := (List.nodup_cons.mp J.second.nodup).1
  simp [legs, right_inj.eq_iff, ne]
  grind

/-- Only the two grafted darts acquire a new matching condition.
The conditions in opposite directions coincide since `op` is involutive. -/
theorem matches_iff {α : Type} (m : Dart (V ⊕ W) → α) {op : α → α}
    (hi : Function.Involutive op) :
    (∀ d, d ∉ J.legs → m (J.graft.graph.flip d) = op (m d)) ↔
      (∀ d, d ∉ l ++ p::r → m (left (A.graph.flip d)) = op (m (left d))) ∧
      (∀ d, d ∉ q::t → m (right (B.graph.flip d)) = op (m (right d))) ∧
      m (left p) = op (m (right q)) := by
  rw [darts]
  simp only [J.left_mem, J.right_mem, J.flip_left, J.flip_right]
  have hp : p ∈ l ++ p::r := by simp
  have hq : q ∈ q::t := by simp
  have hop := hi (m (right q))
  grind

theorem preconn : J.graft.graph.Preconn := by
  have h (x : V ⊕ W) : J.graft.graph.Reach (.inl p.1) x := by
    cases x with
    | inl v =>
      apply (J.first.preconn p.1 v).map
      intro d
      by_cases hd : d = p
      · subst d; rw [J.first.stub p (by simp)]
      simpa only [J.flip_left, ite_eq_right hd] using J.graft.graph.reach_flip (left d)
    | inr w =>
      have hp := J.graft.graph.reach_flip (left p)
      rw [J.flip_left, ite_eq_left rfl] at hp
      refine hp.trans ((J.second.preconn q.1 w).map Sum.inr fun d => ?_)
      by_cases hd : d = q
      · subst d; rw [J.second.stub q (by simp)]
      simpa only [J.flip_right, ite_eq_right hd] using J.graft.graph.reach_flip (right d)
  exact fun x y => (h x).symm.trans (h y)

private theorem area_subst (a b c : List Map.Plane) {x y : Map.Plane} (hx : x = -y)
    (hc : (y::c).sum = 0) :
    Map.area (a ++ x::b) + Map.area (y::c) = Map.area (a ++ c ++ b) := by
  rw [List.sum_cons] at hc
  have e : c.sum = x := hx.symm ▸ eq_neg_of_add_eq_zero_right hc
  rw [Map.area_cons_closed _ _ hc, Map.area_append, Map.area_cons, List.append_assoc,
    Map.area_append, Map.area_append, List.sum_cons, List.sum_append, e]
  ac_rfl

theorem disk [Finite V] [Finite W] : J.graft.graph.Disk J.legs := by
  intro u hu
  obtain ⟨hL,hR,h⟩ := (J.matches_iff u neg_neg).mp hu.neg
  have hL' : A.graph.Flow (l ++ p::r) (u ∘ left) := ⟨fun v => hu.sum (.inl v), hL⟩
  have hR' : B.graph.Flow (q::t) (u ∘ right) := ⟨fun w => hu.sum (.inr w), hR⟩
  have eq : Map.totalArea u = Map.totalArea (u ∘ left) + Map.totalArea (u ∘ right) := by
    let := Fintype.ofFinite V
    let := Fintype.ofFinite W
    rw [Map.totalArea_eq, Map.totalArea_eq, Map.totalArea_eq, Fintype.sum_sum_type]
    rfl
  rw [eq, J.first.disk _ hL', J.second.disk _ hR']
  simp only [List.map_append, List.map_cons, List.map_map, legs]
  exact area_subst _ _ _ h <| hR'.boundary_sum J.second.nodup J.second.stub

theorem good [Finite V] [Finite W] : J.graft.Good J.legs where
  stub := by
    rw [darts]
    simp only [J.left_mem, J.right_mem, J.flip_left, J.flip_right]
    have hl := J.first.stub
    have hr := J.second.stub
    grind
  disk := J.disk
  preconn := J.preconn
  nodup := by
    obtain ⟨hl,hr,hd⟩ := List.nodup_append.mp J.first.nodup
    simp only [legs, List.nodup_append, List.mem_append, List.mem_map]
    refine ⟨⟨hl.map left_inj, (List.nodup_cons.mp J.second.nodup).2.map right_inj, ?_⟩,
      (List.nodup_cons.mp hr).2.map left_inj, ?_⟩
    · rintro _ ⟨_,_,rfl⟩ _ ⟨_,_,rfl⟩; simp [left,right,onDart]
    · rintro _ (⟨a,ha,rfl⟩ | ⟨a,ha,rfl⟩) _ ⟨b,hb,rfl⟩
      · exact fun e => hd a ha b (by simp [hb]) (left_inj e)
      · simp [left,right,onDart]

theorem small {w : ℕ} (ha : ∀ v, (A.rule v).Small w) (hb : ∀ v, (B.rule v).Small w) :
    ∀ v, (J.graft.rule v).Small w
  | .inl v => ha v
  | .inr v => hb v

def split : J.graft.States ≃ A.States × B.States :=
  Equiv.sumPiEquivProdPi _

theorem msg_left (s) : J.graft.msg s ∘ left = A.msg (J.split s).1 := rfl

theorem msg_right (s) : J.graft.msg s ∘ right = B.msg (J.split s).2 := rfl

theorem weight_eq [Finite V] [Finite W] (s) :
    J.graft.weight s = A.weight (J.split s).1 * B.weight (J.split s).2 := by
  let := Fintype.ofFinite V
  let := Fintype.ofFinite W
  simp only [weight, finprod_eq_prod_of_fintype, Fintype.prod_sum_type]
  rfl

theorem legal_iff (s) {x y : List Signal} (hx : x.length = l.length)
    (hy : y.length = t.length) (z : List Signal) :
    J.graft.Legal J.legs s (x ++ y ++ z) ↔
      A.Legal (l ++ p::r) (J.split s).1
        (x ++ (B.msg (J.split s).2 q).swap :: z) ∧
      B.Legal (q::t) (J.split s).2 (B.msg (J.split s).2 q :: y) := by
  have m := J.matches_iff (J.graft.msg s) Prod.swap_swap
  constructor
  · rintro ⟨hf,hb⟩
    obtain ⟨hL,hR,h⟩ := m.mp hf
    simp only [legs, List.map_append, List.map_map, msg_left, msg_right] at hb
    obtain ⟨hxy,rfl⟩ := List.append_inj hb (by simp [hx,hy])
    obtain ⟨rfl,rfl⟩ := List.append_inj hxy (by simp [hx])
    refine ⟨⟨hL, ?_⟩, ⟨hR, rfl⟩⟩
    rw [List.map_append, List.map_cons,
      show A.msg (J.split s).1 p = (B.msg (J.split s).2 q).swap from h]
  · rintro ⟨⟨hL,hb⟩,⟨hR,hb'⟩⟩
    rw [List.map_append, List.map_cons] at hb
    obtain ⟨rfl,hpz⟩ := List.append_inj hb (by simp [hx])
    obtain ⟨h,rfl⟩ := List.cons.inj hpz
    obtain ⟨_,rfl⟩ := List.cons.inj hb'
    exact ⟨m.mpr ⟨hL,hR,h⟩, by simp [legs, msg_left, msg_right]⟩

theorem eval_graft [Finite V] [Finite W] {I : Type} [Fintype I]
    (label : I → Signal) (inj : Function.Injective label)
    (hb : ∀ s, B.msg s q ∈ Set.range label)
    {x y : List Signal} (hx : x.length = l.length) (hy : y.length = t.length)
    (z : List Signal) :
    J.graft.eval J.legs (x ++ y ++ z) =
      ∑ i, A.eval (l ++ p::r) (x ++ (label i).swap :: z) *
        B.eval (q::t) (label i :: y) := by
  let := Fintype.ofFinite V
  let := Fintype.ofFinite W
  let := Fintype.ofFinite A.States
  let := Fintype.ofFinite B.States
  let := Fintype.ofFinite J.graft.States
  simp only [eval, finsum_eq_sum_of_fintype, Fintype.sum_mul_sum]
  simp only [← Fintype.sum_prod_type']
  rw [Fintype.sum_prod_type, Finset.sum_comm]
  apply Fintype.sum_equiv J.split
  intro s
  obtain ⟨i,hi⟩ := hb (J.split s).2
  rw [Finset.sum_eq_single_of_mem i (Finset.mem_univ i)]
  · simp only [hi, J.legal_iff s hx hy z, J.weight_eq]
    rw [ite_mul, zero_mul, mul_ite, mul_zero, ← ite_and]
  · intro j _ hj
    rw [ite_eq_right (show ¬ B.Legal (q::t) (J.split s).2 (label j :: y) from ?_), mul_zero]
    intro h
    exact hj (inj ((List.cons.inj h.boundary).1.symm.trans hi.symm))

end Joint

/-! ## Becoming a piece -/

variable (A : Network V)

theorem eval_ofFn {s : ℕ} (legs : Fin s → Dart V) (x) :
    A.eval (List.ofFn legs) (List.ofFn x) = A.graph.partition A.rule legs x := by
  classical
  apply finsum_congr
  intro u
  apply if_congr _ rfl rfl
  have eq : (List.ofFn legs).map (A.msg u) = List.ofFn x ↔ ∀ i, A.msg u (legs i) = x i := by
    rw [List.map_ofFn, List.ofFn_inj, funext_iff]
    rfl
  exact ⟨fun h => ⟨fun d hd => h.flip d (by simpa using hd), eq.mp h.boundary⟩,
    fun h => ⟨fun d hd => h.flip d (by simpa using hd), eq.mpr h.leg⟩⟩

theorem to_piece [Finite V] {s w : ℕ} {l} (h : A.Good l) (hl : l.length = s)
    (hw : ∀ v, (A.rule v).Small w) (hn : Nat.card V ≤ 3*s) (z : ℤ) :
    ∃ t : Piece s, t.e = z ∧ (∀ v, (t.rule v).Small w) ∧
      ∀ x, t.eval x = A.eval l (List.ofFn x) := by
  cases hl
  rw [← List.ofFn_get l] at h
  refine ⟨⟨V, hn, A.graph, A.rule, _, List.nodup_ofFn.mp h.nodup,
    fun i => h.stub _ (List.mem_ofFn.mpr ⟨i,rfl⟩), h.preconn, h.disk, z⟩,
    rfl, hw, fun x => ?_⟩
  exact (A.eval_ofFn _ _).symm.trans <| by rw [List.ofFn_get]

end Network
end OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch
