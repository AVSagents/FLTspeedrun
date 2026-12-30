module -- Revised for ShortFLT9, adapted from OpenAI.
public import OAI.NumberTheory.Transcendence.Tensor.Diagonal.DSL
import Mathlib.Data.Fin.VecNotation
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
# Bit bookkeeping: Boolean calculus

This file provides composition rules for `Bit` and `Test`, quantifiers over
a finite type (or finset), and the indexing rules (`pull`, `comp`, `extend`).
Case splits combine potentially partial witnesses (`by_cases`, `cover`).
-/

@[expose] public noncomputable section
namespace OAI.NumberTheory.Transcendence.Tensor.Diagonal
open scoped Classical
variable {σ τ α β I : Type} {S : Signals σ} {w k l m : ℕ}
/-! ### Parallel derivations -/

theorem Makes.range [Finite I] {a : I → σ → Bool} (h : ∀ i, Bit w S k (a i)) :
    Makes w S (Nat.card I * k) (Set.range a) := by
  let := Fintype.ofFinite I
  have aux (t : Finset I) : Makes w S (t.card*k) (a '' (t : Set I)) := by
    induction t using Finset.induction_on with
    | empty => exact .stop (by simp)
    | @insert i t hi ih =>
      simpa [Finset.card_insert_of_notMem hi, Nat.add_mul, Nat.one_mul, Nat.add_comm,
          Set.singleton_union] using (Makes.union (h i) ih)
  simpa [Nat.card_eq_fintype_card] using aux Finset.univ

theorem Codec.Easy.make {c : Codec α} {x : σ → α} (h : c.Easy w S k x) :
    Makes w S (c.len * k) (c.ofFn x) := Makes.range h
theorem Makes.gateFin {D : Signals σ} (h : Makes w S k D) {n : ℕ} (hn : n ≤ max 4 w)
    (a : Fin n → σ → Bool) (ha : ∀ i, a i ∈ D) (f : (Fin n → Bool) → Bool) :
    Bit w S (k+1) (fun s => f (a · s)) :=
  h.trans (.step hn a (fun i => .inl (ha i)) f
    (.stop (Set.singleton_subset_iff.mpr (.inl (Set.mem_insert ..)))))

namespace Bit
theorem gate [Finite I] {a : I → σ → Bool}
    (h : ∀ i, Bit w S k <| a i) (hw : Nat.card I ≤ max 4 w) (f : (I → Bool) → Bool) :
    Bit w S (Nat.card I * k + 1) fun s => f (a · s) := by
  let e := Finite.equivFin I
  simpa using Makes.range h |>.gateFin hw (a <| e.symm ·)
    (fun i => .intro _ rfl) fun u => f (u <| e ·)

variable {a b c : σ → Bool}
section
variable (h : Bit w S k a)
include h
theorem map (f : Bool → Bool) : Bit w S (k+1) (fun s => f (a s)) :=
  Makes.gateFin h (n:=1) (by omega) (fun _ => a) (by simp) (fun x => f (x 0))
theorem map₂ (g : Bit w S l b) (f : Bool → Bool → Bool) :
    Bit w S (k+l+1) (fun s => f (a s) (b s)) :=
  (Makes.union h g).gateFin (n:=2) (by omega) ![a, b]
    (by simp [Fin.forall_fin_two]) (fun x => f (x 0) (x 1))

theorem map₃ (g : Bit w S l b) (i : Bit w S m c) (f : Bool → Bool → Bool → Bool) :
    Bit w S (k+l+m+1) (fun s => f (a s) (b s) (c s)) :=
  ((Makes.union h g).union i).gateFin (n:=3) (by omega) ![a, b, c]
    (by simp [Fin.forall_fin_succ]) (fun x => f (x 0) (x 1) (x 2))

theorem not : Bit w S (k+1) (fun s => !(a s)) := h.map _
end
theorem eq (h : Bit w S k a) (g : Bit w S l b) : Test w S (k+l+1) (fun s => a s = b s) :=
  (h.map₂ g (· == ·)).test.congr (by simp)
end Bit

namespace Test
variable {P Q : σ → Prop}
section
variable (h : Test w S k P)
include h
theorem map₂ (g : Test w S l Q) (f : Prop → Prop → Prop) :
    Test w S (k+l+1) (fun s => f (P s) (Q s)) :=
  (h.bit.map₂ g.bit (fun b c => decide (f (b = true) (c = true)))).test.congr (by simp)

theorem not : Test w S (k+1) (¬ P ·) := h.bit.not.test.congr (by simp)
end
section
variable (h : Test w S k P) (g : Test w S l Q)
include h g
theorem and :
    Test w S (k+l+1) (fun s => P s ∧ Q s) := h.map₂ g (· ∧ ·)
theorem or :
    Test w S (k+l+1) (fun s => P s ∨ Q s) := h.map₂ g (· ∨ ·)
theorem imp :
    Test w S (k+l+1) (fun s => P s → Q s) := h.map₂ g (· → ·)
theorem iff :
    Test w S (k+l+1) (fun s => P s ↔ Q s) := h.map₂ g (· ↔ ·)
end
section
variable [Finite I] {R : I → σ → Prop} (h : ∀ i, Test w S k (R i))
include h
theorem all :
    Test w S (Nat.card I * (k+1)) (∀ i, R i ·) := by
  let := Fintype.ofFinite I
  suffices ∀ t : Finset I, Test w S (t.card * (k+1)) (∀ i ∈ t, R i ·) by
    simpa [Nat.card_eq_fintype_card] using this Finset.univ
  intro t
  induction t using Finset.induction_on with
  | empty => simpa using (const True : Test w S 0 _)
  | @insert i t hi ih => have := (h i).and ih; grind

theorem ex :
    Test w S (Nat.card I * (k+1)) (∃ i, R i ·) := by
  let := Fintype.ofFinite I
  suffices ∀ t : Finset I, Test w S (t.card * (k+1)) (∃ i ∈ t, R i ·) by
    simpa [Nat.card_eq_fintype_card] using this Finset.univ
  intro t
  induction t using Finset.induction_on with
  | empty => simpa using (const False : Test w S 0 _)
  | @insert i t hi ih => have := (h i).or ih; grind
end
end Test

/-! ### Change of indexing set -/

/-- Regulations for situations in `σ` reindexed along `f : τ → σ`. -/
def Signals.pull (S : Signals σ) (f : τ → σ) : Signals τ := (fun b => b ∘ f) '' S
theorem Signals.pull_insert (a : σ → Bool) (f : τ → σ) :
    Signals.pull (insert a S) f = insert (a ∘ f) (S.pull f) := Set.image_insert_eq
section
variable (S) (a : I → σ → Bool) (f : τ → σ)
theorem Signals.available_pull (f : τ → σ) :
    available (S.pull f) = (available S).pull f := by simp [pull, available]
theorem Signals.pull_range :
    Signals.pull (Set.range a) f = Set.range (fun i => a i ∘ f) := by grind [pull]
end
theorem Codec.pull_src (c : Codec σ) (f : τ → σ) : c.src.pull f = c.ofFn f := Signals.pull_range ..
theorem Makes.pull {D : Signals σ} (h : Makes w S k D) (f : τ → σ) :
    Makes w (S.pull f) k (D.pull f) := by
  induction h with
  | stop hd =>
    apply stop
    rw [Signals.available_pull]
    exact Set.image_mono hd
  | step hn a ha gate _ ih =>
    rw [Signals.pull_insert] at ih
    refine step hn (fun i => a i ∘ f) ?_ gate ih
    simpa [Signals.available_pull] using fun i => ⟨_, ha i, rfl⟩

theorem Bit.pull {b : σ → Bool} (h : Bit w S k b) (f : τ → σ) :
    Bit w (S.pull f) k (fun t => b (f t)) := (Makes.pull h f).bit ⟨b, rfl, rfl⟩
theorem Digits.pull {z : σ → ℤ} (h : Digits w S k z) (f : τ → σ) :
    Digits w (S.pull f) k (fun t => z (f t)) := fun i => (h i).pull f
theorem Codec.Easy.pull {c : Codec α} {x} (h : c.Easy w S k x) (f : τ → σ) :
    c.Easy w (S.pull f) k (x <| f ·) := fun i => h i |>.pull f

section Comp
variable {c : Codec τ} {y : σ → τ}
/-- Composition. -/
theorem Bit.comp {b} (h : Bit w c.src k b) (g : c.Easy w S l y) :
    Bit w S (c.len*l + k) (b <| y ·) := by
  have a := h.pull y
  rw [c.pull_src] at a
  exact a.after g.make

theorem Test.comp {P} (h : Test w c.src k P) (g : c.Easy w S l y) :
    Test w S (c.len*l + k) (P <| y ·) := Bit.comp h g
theorem Digits.comp {z : τ → ℤ} (h : Digits w c.src k z) (g : c.Easy w S l y) :
    Digits w S (c.len*l + k) (fun s => z (y s)) := fun i => (h i).comp g
theorem Codec.Easy.comp {d : Codec α} {x} (h : d.Easy w c.src k x) (g : c.Easy w S l y) :
    d.Easy w S (c.len*l + k) (x <| y ·) := fun i => h i |>.comp g
end Comp

section CompWord
variable [Finite I] {u : σ → I → Bool}
theorem Bit.comp_word {b : (I → Bool) → Bool} : Bit w (coords I) k b → (∀ i, Bit w S l (u · i)) →
    Bit w S (Nat.card I*l + k) (fun s => b (u s)) :=
  Bit.comp (c := Codec.word I)

theorem Test.rewire {P} (h : Test w (coords I) k P)
    (g : ∀ i, Bit w S 0 (u · i)) : Test w S k fun s => P <| u s := by
  simpa using Test.comp (c := Codec.word I) h g
end CompWord

/-- Derivations on an image can be performed without a promise; some
totalization of their promised outputs is obtained. -/
theorem Makes.extend {D} (h : Makes w S k D) {f T} (hs : S ⊆ T.pull f) : ∃ E :
    Signals τ, Makes w T k E ∧ D ⊆ E.pull f := by
  induction h generalizing T with
  | stop hd =>
    exact ⟨_, stop (Set.Subset.refl _), hd.trans (by simpa
        [← Signals.available_pull] using available_sup (hs.trans Set.subset_union_left))⟩
  | step hn a ha gate _ ih =>
    have hex (i) : a i ∈ (available T).pull f := by
      simpa [← Signals.available_pull] using available_sup (hs.trans Set.subset_union_left) (ha i)
    choose b hb he using hex
    rw [← funext he] at ih
    obtain ⟨E, hE, hsub⟩ :=
      ih (T := insert (fun y => gate (b · y)) T)
        (by grind [Signals.pull_insert, Set.insert_subset_insert])
    exact ⟨E, step hn b hb gate hE, hsub⟩

theorem Bit.extend {f : τ → σ} {b : τ → Bool} (h : Bit w (S.pull f) k b) :
    ∃ a, Bit w S k a ∧ ∀ t, a (f t) = b t := by
  obtain ⟨_, hE, hsub⟩ := Makes.extend h (Set.Subset.refl _)
  obtain ⟨a, ha, he⟩ := hsub (Set.mem_singleton b)
  exact ⟨a, hE.bit ha, congrFun he⟩

theorem coords_pull_val (c : Codec α) : (coords c.idx).pull c.val = c.src := Signals.pull_range ..
theorem Bit.extend_src {c : Codec α} {b : α → Bool} (h : Bit w c.src k b) :
    ∃ a, Bit w (coords c.idx) k a ∧ ∀ x, a (c.val x) = b x := Bit.extend (by rwa [coords_pull_val])

/-! ### Decisions -/

theorem Bit.ite {P : σ → Prop} [DecidablePred P] {a b : σ → Bool} : Test w S k P → Bit w S l a →
    Bit w S m b → Bit w S (k+l+m+1) (fun s => if P s then a s else b s) :=
  fun h g i => (h.bit.map₃ g i (fun d u v => if d then u else v)).congr (by simp)

theorem Digits.ite {P : σ → Prop} [DecidablePred P] {x y : σ → ℤ} : Test w S k P → Digits w S l x →
    Digits w S m y → Digits w S (k+l+m+1) (fun s => if P s then x s else y s) :=
  fun h g i j => (Bit.ite h (g j) (i j)).congr (fun s => by by_cases t : P s <;> simp [t])

theorem Codec.Easy.ite {c : Codec α} {P : σ → Prop} [DecidablePred P] {x y : σ → α} :
    Test w S k P → c.Easy w S l x → c.Easy w S m y → c.Easy w S (k+l+m+1)
    (fun s => if P s then x s else y s) :=
  fun h g i j => (Bit.ite h (g j) (i j)).congr (fun s => by by_cases t : P s <;> simp [t])

/-- Case analysis. `.pull` is used to formalize the promise of each branch. -/
theorem Bit.by_cases {P : σ → Prop} {a : σ → Bool} (h : Test w S k P)
    (yes : Bit w (S.pull Subtype.val) l (fun s : {s // P s} => a s.val))
    (no : Bit w (S.pull Subtype.val) m (fun s : {s // ¬ P s} => a s.val)) :
    Bit w S (k+l+m+1) a := by
  rcases yes.extend, no.extend with ⟨⟨_, hy, hy'⟩, ⟨_, hn, hn'⟩⟩
  exact (ite h hy hn).congr fun s => by
      simp_all

theorem Digits.by_cases {P : σ → Prop} {x : σ → ℤ} (h : Test w S k P)
    (yes : Digits w (S.pull Subtype.val) l (fun s : {s // P s} => x s.val))
    (no : Digits w (S.pull Subtype.val) m (fun s : {s // ¬ P s} => x s.val)) :
    Digits w S (k+l+m+1) x := fun j => Bit.by_cases h (yes j) (no j)

theorem Codec.Easy.by_cases {c : Codec α} {P : σ → Prop} {x : σ → α} (h : Test w S k P)
    (yes : c.Easy w (S.pull Subtype.val) l (fun s : {s // P s} => x s.val))
    (no : c.Easy w (S.pull Subtype.val) m (fun s : {s // ¬ P s} => x s.val)) :
    c.Easy w S (k+l+m+1) x := fun j => Bit.by_cases h (yes j) (no j)

/-! ### Structured labels -/

namespace Codec
variable {c : Codec α} {d : Codec β} {x y : σ → α}
theorem Easy.eq (h : c.Easy w S k x) (g : c.Easy w S l y) :
    Test w S (c.len * (k+l+2)) (fun s => x s = y s) :=
  (Test.all (fun i => (h i).eq (g i))).congr
    (fun _ => ⟨fun ha => c.inj (funext ha), by simp +contextual⟩)

theorem Easy.eq_const (h : c.Easy w S k x) (a : α) : Test w S (c.len * (k+2)) (fun s => x s = a) :=
  h.eq (l:=0) (.const a)

/-- Any function can be applied to a value encoded in few bits. -/
theorem Easy.gate (h : c.Easy w S k x) (hw : c.len ≤ max 4 w) (f : α → Bool) :
    Bit w S (c.len*k+1) fun s => f <| x s := (Bit.gate h hw <| Function.extend c.val f fun _ =>
      false).congr fun s => c.inj.extend_apply ..

theorem Easy.gate_test (h : c.Easy w S k x) (hw : c.len ≤ max 4 w) (P : α → Prop) :
    Test w S (c.len*k+1) (fun s => P (x s)) := h.gate hw (fun a => decide (P a))
theorem Easy.gate_digits (h : c.Easy w S k x) (hw : c.len ≤ max 4 w) (f : α → ℤ) :
    Digits w S (c.len*k+1) (fun s => f (x s)) := fun j => h.gate hw (fun a => (f a).testBit j)
theorem Easy.gate_easy (h : c.Easy w S k x) (hw : c.len ≤ max 4 w) (f : α → β) :
    d.Easy w S (c.len*k+1) (fun s => f (x s)) := fun j => h.gate hw (fun a => d.val (f a) j)
theorem fast_short (hw : c.len ≤ max 4 w) : c.Fast w (c.len+1) where
  len_le := by omega
  test := by
    exact ((Bit.gate (fun i => Bit.coord (k:=0) i) hw
      (fun u => decide (u ∈ Set.range c.val))).test.congr (by simp)).mono (by simp)

/-- Partial-domain test `R` over a fast codec can be enforced on arbitrary strings. -/
theorem Fast.test_exists (h : c.Fast w k) {R} (g : Test w c.src l R) :
    Test w (coords c.idx) (k+l+1) fun u => ∃ a, c.val a = u ∧ R a := by
  obtain ⟨_,hQ,he⟩ := g.bit.extend_src
  exact (h.test.and hQ.test).congr <| by grind

theorem Fast.check_input (h : c.Fast w k) (u : σ → c.idx → Bool) : (∀ i, Bit w S 0 (u · i)) →
    Test w S k (u · ∈ Set.range c.val) :=
  h.test.rewire
@[simp] theorem len_word [Finite I] : (word I).len = Nat.card I := rfl
theorem fast_word (I : Type) [Finite I] : (word I).Fast w (Nat.card I) := ⟨le_rfl,
    (Test.const True).congr (fun u => (iff_true_intro ⟨u,rfl⟩).symm)⟩

@[simp] theorem len_bool : bool.len = 1 := by
  change Nat.card Unit = 1
  simp

theorem easy_bool_iff {a : σ → Bool} : bool.Easy w S k a ↔ Bit w S k a :=
  ⟨fun h => h (), fun h _ => h⟩
theorem fast_bool : bool.Fast w 1 := ⟨len_bool.le,
  (Test.const True).congr
    (fun u => (iff_true_intro ⟨u (),funext (fun ⟨⟩ => rfl)⟩).symm)⟩

/-! ### Repacking -/

@[simp] theorem len_equiv (e : β ≃ α) : (c.equiv e).len = c.len := rfl
@[simp] theorem len_subtype (p : α → Prop) : (c.subtype p).len = c.len := rfl
theorem easy_restrict_iff {f hf} {z : σ → β} :
    (c.restrict f hf).Easy w S k z ↔ c.Easy w S k (f <| z ·) := Iff.rfl
theorem easy_equiv_iff {e : β ≃ α} {z : σ → β} :
    (c.equiv e).Easy w S k z ↔ c.Easy w S k (fun s => e (z s)) := Iff.rfl
theorem Easy.val {p} {z} (h : c.subtype p |>.Easy w S k z) :
    c.Easy w S k (z · |>.val) := h
theorem Fast.restrict (h : c.Fast w k) {f : β → α} {hf}
    (g : Test w c.src l (· ∈ Set.range f)) :
    (c.restrict f hf).Fast w (k+l+1) where
  len_le := h.len_le.trans (by omega)
  test := (h.test_exists g).congr (fun _ =>
    ⟨by rintro ⟨_,ha,⟨b,rfl⟩⟩; exact ⟨b,ha⟩,
      fun ⟨b,hb⟩ => ⟨_,hb,⟨b,rfl⟩⟩⟩)

theorem Fast.equiv (h : c.Fast w k) (e : β ≃ α) : (c.equiv e).Fast w k where
  len_le := h.len_le
  test := h.test.congr (fun u => by
    change u ∈ Set.range c.val ↔ u ∈ Set.range (c.val ∘ e)
    rw [e.surjective.range_comp])

theorem Fast.subtype (h : c.Fast w k) {p} (g : Test w c.src l p) :
    (c.subtype p).Fast w <| k+l+1 := h.restrict <| g.congr fun a => by
  simp

/-! ### Product -/

@[simp] theorem len_prod : (c.prod d).len = c.len + d.len := by
  change Nat.card (c.idx ⊕ d.idx) = _
  rw [Nat.card_sum]
  rfl

theorem easy_prod_iff {z} :
    (c.prod d).Easy w S k z ↔
      c.Easy w S k (z · |>.1) ∧ d.Easy w S k (z · |>.2) := by
  use fun h => ⟨(h <| .inl ·), (h <| .inr ·)⟩
  rintro ⟨h,g⟩ (i|j)
  exact h i
  exact g j

section
variable {z : σ → α × β} (h : (c.prod d).Easy w S k z)
include h
theorem Easy.fst :
    c.Easy w S k (fun s => (z s).1) := (easy_prod_iff.mp h).1
theorem Easy.snd :
    d.Easy w S k (fun s => (z s).2) := (easy_prod_iff.mp h).2
end
theorem Easy.prod {z} (h : c.Easy w S k x) (g : d.Easy w S k z) :
    c.prod d |>.Easy w S k fun s => (x s, z s) := easy_prod_iff.mpr ⟨h,g⟩
theorem Fast.prod (h : c.Fast w k) (g : d.Fast w l) : (c.prod d).Fast w (k+l+1) where
  len_le := len_prod ▸ (Nat.add_le_add h.len_le g.len_le).trans (by omega)
  test := by
    refine ((h.check_input (fun u i => u (.inl i)) (fun _ => .coord _)).and
      (g.check_input (fun u j => u (.inr j)) (fun _ => .coord _))).congr fun u => ?_
    constructor
    · exact fun ⟨⟨a,ha⟩,⟨b,hb⟩⟩ => ⟨(a,b), funext (Sum.rec (congrFun ha) (congrFun hb))⟩
    · rintro ⟨⟨a,b⟩,rfl⟩
      exact ⟨⟨a,rfl⟩,⟨b,rfl⟩⟩

/-! ### Array -/

section Pi
variable {A : I → Type} {e : ∀ i, Codec (A i)}
@[simp] theorem len_pi [Fintype I] : (pi e).len = ∑ i, (e i).len := by
  change Nat.card (Σ i, (e i).idx) = _
  rw [Nat.card_sigma]
  rfl

variable [Finite I]
theorem easy_pi_iff {z : σ → ∀ i, A i} :
    (pi e).Easy w S k z ↔ ∀ i, (e i).Easy w S k (fun s => z s i) :=
  ⟨fun h i j => h ⟨i,j⟩, fun h ⟨i,j⟩ => h i j⟩

theorem Easy.apply {z} (h : Codec.pi e |>.Easy w S k z) i :
    e i |>.Easy w S k (z · i) := easy_pi_iff.mp h i
theorem Fast.pi (h : ∀ i, (e i).Fast w k) : (Codec.pi e).Fast w (Nat.card I * (k+1)) where
  len_le := by
    let := Fintype.ofFinite I
    rw [len_pi]
    calc
      _ ≤ ∑ _ : I, (k+1) := Finset.sum_le_sum fun i _ => (h i).len_le.trans (by omega)
      _ = _ := by simp [Nat.card_eq_fintype_card]
  test := by
    apply (Test.all (fun i => (h i).check_input _ (fun _ => .coord _))).congr
    intro u
    constructor
    · intro ha
      choose a he using ha
      exact ⟨a, funext (fun ⟨i,j⟩ => congrFun (he i) j)⟩
    · rintro ⟨a,rfl⟩ i
      exact ⟨a i,rfl⟩
end Pi

/-! ### Option -/

@[simp] theorem len_option : c.option.len = 1 + c.len := by
  change Nat.card (Unit ⊕ c.idx) = _
  simp [Nat.card_sum, len]

theorem Easy.some (h : c.Easy w S k x) : c.option.Easy w S k (some <| x ·) := by
  rintro (_|i)
  exact Bit.const true
  exact h i

theorem Easy.isSome {z : σ → Option α} (h : c.option.Easy w S k z) :
    Bit w S k (fun s => (z s).isSome) := h (.inl ())
theorem Easy.of_some (h : c.option.Easy w S k (Option.some <| x ·)) :
    c.Easy w S k x := (h <| .inr ·)
theorem Easy.get {z} (h : c.option.Easy w S k z) (g : ∀ s, (z s).isSome) :
    c.Easy w S k fun s => (z s).get <| g s := of_some <| h.congr <| by simp
theorem Fast.option (h : c.Fast w k) : c.option.Fast w (3*k+1) where
  len_le := by grind [len_option, h.len_le]
  test := by
    let v (u : c.option.idx → Bool) (i : c.idx) := u (.inr i)
    have hv : ∀ i, Bit w (coords c.option.idx) 0 (v · i) := fun _ => Bit.coord _
    refine ((Bit.ite (Bit.coord (I:=c.option.idx) (w:=w) (k:=0) (.inl ())).test
        (h.check_input v hv).bit (Test.all (fun i => (hv i).eq (.const
        (k:=0) false))).bit).test.congr ?_).mono ?_
    · intro u
      have eq (z : Option α) : c.option.val z = u ↔
          z.isSome = u (.inl ()) ∧ ∀ i, z.elim _ c.val i = u (.inr i) :=
              ⟨fun e => ⟨congrFun e (.inl ()), fun i => congrFun e
              (.inr i)⟩, fun ⟨e,h⟩ => funext fun j => Sum.rec (fun _ => e) h j⟩
      cases hu : u (.inl ()) <;> simp [Set.mem_range, Option.exists, eq, funext_iff, v, hu]
    · have : Nat.card c.idx ≤ k := h.len_le
      omega

/-! ### Tagged sum -/

theorem Easy.inl (h : c.Easy w S k x) : (c.sum d).Easy w S k (fun s => Sum.inl (x s)) :=
  h.some.prod (.const none : d.option.Easy ..)
theorem Easy.inr {z : σ → β} (h : d.Easy w S k z) : (c.sum d).Easy w S k (fun s => Sum.inr (z s)) :=
  (.const none : c.option.Easy w S k _).prod h.some

namespace Easy
variable {z : σ → α ⊕ β}
section
variable (h : (c.sum d).Easy w S k z) (g : ∀ s, (z s).isLeft)
include h
theorem getLeft? : c.option.Easy w S k (fun s => (z s).getLeft?) :=
  ((easy_restrict_iff.mp h).fst).congr (fun s => by cases z s <;> rfl)
theorem getRight? : d.option.Easy w S k (fun s => (z s).getRight?) :=
  ((easy_restrict_iff.mp h).snd).congr (fun s => by cases z s <;> rfl)
theorem isLeft : Bit w S k (fun s => (z s).isLeft) :=
  h.getLeft?.isSome.congr (fun s => by cases z s <;> rfl)
theorem getLeft :
    c.Easy w S k (fun s => (z s).getLeft (g s)) := of_some (h.getLeft?.congr (by simp))
end
theorem getRight (h : (c.sum d).Easy w S k z) (g : ∀ s, (z s).isRight) :
    d.Easy w S k (fun s => (z s).getRight (g s)) := of_some (h.getRight?.congr (by simp))
end Easy

theorem Fast.sum (h : c.Fast w k) (g : d.Fast w l) : (c.sum d).Fast w (3*(k+l)+5) := by
  refine ((h.option.prod g.option).restrict (l:=1) ?_).mono (by omega)
  have hd := Easy.id (w:=w) (k:=0) (c.option.prod d.option)
  exact ((hd.fst.isSome.map₂ hd.snd.isSome (· != ·)).test).congr (by rintro ⟨(_|a),(_|b)⟩ <;> simp
      [Set.mem_range])
end Codec
end OAI.NumberTheory.Transcendence.Tensor.Diagonal
