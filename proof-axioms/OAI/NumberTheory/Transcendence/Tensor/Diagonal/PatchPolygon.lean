module -- Revised for ShortFLT5, adapted from OpenAI.

public import OAI.NumberTheory.Transcendence.Tensor.Diagonal.PatchCut

/-!
# Polygon webs

A polygon is a partition function model with local state and strands
between sites (chords carry labels). This is where we will uncross
chords to straighten a patch.

We don't explicitly index local state at every site. Instead our
finite state spaces have a mix operation along every cut, analogous
to how at a cut we splice boundary inputs. Locality of endpoint
readouts, and multiplicativity of the kernel weight, are expressed
entirely via mixing.
-/

@[expose] public section
noncomputable section

namespace OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch
open Crossing

abbrev Slice := ℕ → Bool

structure Space where
  el : Type
  [finite : Fintype el]
  mix : Slice → el → el → el
  mix_mix S x y : mix S (mix S x y) (mix S y x) = x

attribute [instance] Space.finite

def Space.prod (X Y : Space) : Space where
  el := X.el × Y.el
  mix S x y := (X.mix S x.1 y.1, Y.mix S x.2 y.2)
  mix_mix _ _ _ := by simp [Space.mix_mix]

def Space.atom (α : Type) [Fintype α] (i : ℕ) : Space where
  el := α
  mix S x y := if S i then x else y
  mix_mix _ _ _ := by split <;> rfl

def Space.family {V : Type} (pos : V → ℕ) (α : V → Type) [Fintype (∀ v, α v)] : Space where
  el := ∀ v, α v
  mix S x y v := if S (pos v) then x v else y v
  mix_mix _ _ _ := by funext; beta_reduce; split <;> rfl

variable {X : Space} {α β : Type}

def Local (i : ℕ) (f : X.el → α) : Prop :=
  ∀ S x y, f (X.mix S x y) = if S i then f x else f y

def SeparableAt (S : Slice) (g : X.el → ℤ) : Prop :=
  ∀ x y, g (X.mix S x y) * g (X.mix S y x) = g x * g y

def Separable (g : X.el → ℤ) : Prop := ∀ S, SeparableAt S g

lemma Local.post {i : ℕ} {f : X.el → α} (hf : Local i f) (p : α → β) :
    Local i (fun x => p (f x)) := fun S x y => by beta_reduce; rw [hf]; split <;> rfl

lemma Local.pair {i : ℕ} {f : X.el → α} {g : X.el → β}
    (hf : Local i f) (hg : Local i g) :
    Local i (fun x => (f x, g x)) := fun S x y => by beta_reduce; rw [hf,hg]; split <;> rfl

lemma Local.separable {i : ℕ} {g : X.el → ℤ} (h : Local i g) : Separable g :=
  fun S x y => by rw [h,h]; split; exact rfl; exact mul_comm ..

lemma Separable.mul {g t : X.el → ℤ} (h : Separable g) (k : Separable t) :
    Separable (fun x => g x * t x) :=
  fun S x y => by rw [mul_mul_mul_comm,h,k,mul_mul_mul_comm]

/-- Sorted edge. -/
@[ext] structure Edge (N : ℕ) where
  src : ℕ
  tgt : ℕ
  le : src ≤ tgt
  lt : tgt < N

variable {N : ℕ}

def Edge.code (e : Edge N) : Fin N × Fin N :=
  (⟨_, e.le.trans_lt e.lt⟩, ⟨_,e.lt⟩)

theorem Edge.inj : Function.Injective (@Edge.code N) := by
  intro e f h
  simpa [Edge.code, Edge.ext_iff] using h

instance : Fintype (Edge N) := Fintype.ofInjective _ Edge.inj

theorem card_edge : Fintype.card (Edge N) ≤ N*N := by
  simpa using Fintype.card_le_of_injective _ (@Edge.inj N)

def Edge.cuts (S : Slice) (e : Edge N) : Bool := S e.src != S e.tgt

structure Strand (X : Space) (e : Edge N) where
  d : ℕ
  a : X.el → Label d
  b : X.el → Label d
  la : Local e.src a
  lb : Local e.tgt b

variable {e : Edge N}

def Strand.Ok (s : Strand X e) (x : X.el) : Prop := s.a x = s.b x

def pack (a b : ℕ) : Label a × Label b ≃ Label (a+b) :=
  Fintype.equivOfCardEq (by simp [Label,pow_add])

lemma Strand.split (s : Strand X e) {k : ℕ} (hk : k ≤ s.d) :
    ∃ (a b : X.el → Label k) (t : Strand X e),
      Local e.src a ∧ Local e.tgt b ∧ s.d = t.d + k ∧
      ∀ x, s.Ok x ↔ t.Ok x ∧ a x = b x := by
  let f : Label s.d ≃ Label (s.d - k) × Label k :=
    Fintype.equivOfCardEq (by simp [Label, ← pow_add, hk])
  refine ⟨_, _, ⟨_, _, _, s.la.post (fun i => (f i).1), s.lb.post (fun i => (f i).1)⟩,
    s.la.post (fun i => (f i).2), s.lb.post (fun i => (f i).2),
    (Nat.sub_add_cancel hk).symm, fun x => ?_⟩
  exact f.injective.eq_iff.symm.trans Prod.ext_iff

/-- Web puts a strand (possibly width zero) on every edge. -/
structure Web (N : ℕ) (X : Space) where
  strand : (e : Edge N) → Strand X e

namespace Web
variable (W : Web N X)

def d (e : Edge N) := (W.strand e).d

def Ok (x : X.el) : Prop := ∀ e, (W.strand e).Ok x

def cost (f : Edge N → ℕ) : ℕ := ∑ e, W.d e * f e

theorem zero : ∃ W : Web N X, (∀ x, W.Ok x) ∧ ∀ f, W.cost f = 0 := by
  let W : Web N X := ⟨fun _ =>
    ⟨0, fun _ => default, fun _ => default, fun _ _ _ => (ite_self ..).symm,
        fun _ _ _ => (ite_self ..).symm⟩⟩
  exact ⟨W, fun _ _ => rfl, fun _ => by simp [W,cost,d]⟩

private theorem change_strand (t : Strand X e) :
    ∃ V : Web N X, V.strand e = t ∧ ∀ p, p ≠ e → V.strand p = W.strand p := by
  classical
  exact ⟨⟨Function.update W.strand e t⟩, Function.update_self e t W.strand,
      fun _ hp => Function.update_of_ne hp ..⟩

private theorem change_effect {V : Web N X}
    (rest : ∀ p, p ≠ e → V.strand p = W.strand p)
    {k : ℕ} (hd : (V.strand e).d = (W.strand e).d + k)
    {P : X.el → Prop}
    (hok : ∀ x, (V.strand e).Ok x ↔ (W.strand e).Ok x ∧ P x) :
    (∀ x, V.Ok x ↔ W.Ok x ∧ P x) ∧ (∀ f, V.cost f = W.cost f + k * f e) := by
  classical
  constructor
  · intro x
    have eq (p) : (V.strand p).Ok x ↔ (W.strand p).Ok x ∧ (p = e → P x) := by
      by_cases hp : p = e
      · subst p; simpa using hok x
      · simp [rest p hp,hp]
    simp only [Ok, eq, forall_and, forall_eq]
  · intro f
    have eq (p) : V.d p = W.d p + if p = e then k else 0 := by
      unfold d
      by_cases hp : p = e
      · subst p; simpa
      · simp [rest p hp,hp]
    simp [cost, eq, add_mul, Finset.sum_add_distrib]

theorem add (t : Strand X e) :
    ∃ V : Web N X, (∀ x, V.Ok x ↔ W.Ok x ∧ t.Ok x) ∧
      (∀ f, V.cost f = W.cost f + t.d * f e) := by
  let s := W.strand e
  obtain ⟨V,h,rest⟩ := W.change_strand
    ⟨_, _, _, (s.la.pair t.la).post (pack ..), (s.lb.pair t.lb).post (pack ..)⟩
  exact ⟨V, W.change_effect rest (by rw [h]) (by rw [h]; simp [Strand.Ok, s])⟩

theorem split {k : ℕ} (hd : k ≤ W.d e) :
    ∃ (a b : X.el → Label k) (V : Web N X),
      Local e.src a ∧ Local e.tgt b ∧
      (∀ p, p ≠ e → V.d p = W.d p) ∧
      (∀ x, W.Ok x ↔ V.Ok x ∧ a x = b x) ∧
      (∀ f, W.cost f = V.cost f + k * f e) := by
  obtain ⟨a,b,t,ha,hb,h,hok⟩ := (W.strand e).split hd
  obtain ⟨V,rfl,rest⟩ := W.change_strand t
  exact ⟨a,b,V,ha,hb,fun p hp => congrArg Strand.d (rest p hp),
    V.change_effect (fun p hp => (rest p hp).symm) h hok⟩

/-- Read off the labels on all strands crossing the cut. -/
abbrev Tag (S : Slice) :=
  (p : {e : Edge N // e.cuts S}) → Label (W.d p)

variable (S : Slice)

open Classical in
theorem card_tag :
    Fintype.card (W.Tag S) =
    2 ^ ∑ e, (if Edge.cuts S e then W.d e else 0) := by
  rw [Fintype.card_pi]
  simp only [Label, Fintype.card_fin, Finset.prod_pow_eq_pow_sum]
  congr 1
  rw [← Finset.sum_filter]
  exact (Finset.sum_subtype _ (by simp) W.d).symm

def tag (x : X.el) : W.Tag S :=
  fun p => (W.strand p).a x

variable {S}

/-- Restricted to a fixed tag, admissibility is closed under mixing. -/
theorem rect {t : W.Tag S} {x y}
    (hx : W.Ok x ∧ W.tag S x = t) (hy : W.Ok y ∧ W.tag S y = t) :
    W.Ok (X.mix S x y) ∧ W.tag S (X.mix S x y) = t := by
  constructor
  · intro e
    unfold Strand.Ok
    rw [(W.strand e).la, (W.strand e).lb, ← hx.1 e, ← hy.1 e]
    by_cases h : S e.src = S e.tgt
    · rw [h]
    · have ht : e.cuts S := by simpa [Edge.cuts]
      have eq : (W.strand e).a x = (W.strand e).a y :=
        congrFun (hx.2.trans hy.2.symm) ⟨e,ht⟩
      simp [eq]
  · funext p
    rw [tag, (W.strand p).la]
    split
    · exact congrFun hx.2 p
    · exact congrFun hy.2 p

/-- Fat strand at width k. -/
def Fat (k a b : ℕ) : Prop :=
  ∃ e, e.src = a ∧ e.tgt = b ∧ k ≤ W.d e

end Web

/-- Incidence weight for load (loops count twice). -/
def inc (i : ℕ) (e : Edge N) : ℕ :=
  (if i = e.src then 1 else 0) + (if i = e.tgt then 1 else 0)

def band (a b : ℕ) : Slice := fun i => decide (a ≤ i ∧ i < b)

/-- Energy per bit on a strand. -/
def potential (e : Edge N) : ℕ :=
  (e.tgt - e.src) * (N - (e.tgt - e.src))

lemma thin_cut_bound (W : Web N X) {k a b : ℕ} (h : Allowed (W.Fat k) a b) :
    ∑ e, (if Edge.cuts (band a b) e then W.d e else 0)
    ≤ W.cost (inc a) + W.cost (inc b) + (N*N)*k := by
  suffices ∀ e, (if Edge.cuts (band a b) e then W.d e else 0)
      ≤ W.d e * inc a e + W.d e * inc b e + k by
    refine (Finset.sum_le_sum (fun e _ => this e)).trans ?_
    rw [Finset.sum_add_distrib, Finset.sum_add_distrib, Finset.sum_const,
      smul_eq_mul, Finset.card_univ]
    exact Nat.add_le_add_left (Nat.mul_le_mul_right _ card_edge) _
  intro e
  rw [← mul_add]
  split
  · rename_i hcut
    by_cases hd : k ≤ W.d e
    · refine (Nat.le_mul_of_pos_right _ ?_).trans (Nat.le_add_right ..)
      have hall := h _ _ ⟨e,rfl,rfl,hd⟩
      have he := e.le
      have : ¬((a ≤ e.src ∧ e.src < b) ↔ (a ≤ e.tgt ∧ e.tgt < b)) := by
        intro eq
        simp [Edge.cuts, band, eq] at hcut
      unfold inc
      split_ifs <;> omega
    · omega
  · exact Nat.zero_le _

lemma potential_le (e : Edge N) : potential e ≤ N*N :=
  Nat.mul_le_mul ((Nat.sub_le ..).trans e.lt.le) (Nat.sub_le ..)

lemma energy_le (W : Web N X) {d : ℕ} (h : ∀ i, W.cost (inc i) ≤ d) :
    W.cost potential ≤ (N*N)*(d*(N*N)) := by
  suffices ∀ e, W.d e * potential e ≤ d * (N*N) by
    refine (Finset.sum_le_sum (fun e _ => this e)).trans ?_
    rw [Finset.sum_const, smul_eq_mul, Finset.card_univ]
    exact Nat.mul_le_mul_right _ card_edge
  intro e
  refine Nat.mul_le_mul ?_ (potential_le e)
  calc
    W.d e ≤ W.d e * inc e.src e :=
        Nat.le_mul_of_pos_right _ (by unfold inc; rw [ite_eq_left rfl]; omega)
    _ ≤ W.cost (inc e.src) :=
      Finset.single_le_sum (f := fun p => W.d p * inc e.src p) (fun _ _ => Nat.zero_le _)
          (Finset.mem_univ _)
    _ ≤ d := h _

def terminal (w s : ℕ) : Space := Space.family (@Fin.val s) (fun _ => Msg w)

abbrev Joint (w s : ℕ) (X : Space) := (terminal w s).prod X

/-- Polygon with N sites and s terminals. -/
structure Polygon (N w s : ℕ) where
  Ω : Space
  web : Web N (Joint w s Ω)
  g : (Joint w s Ω).el → ℤ
  sep : Separable g

namespace Polygon

variable {w s : ℕ} (P : Polygon N w s)

abbrev All := Joint w s P.Ω

open Classical in
def part (q : P.All.el → Prop) (x : Bdy w s) : ℤ :=
  ∑ y : P.Ω.el, if q (x,y) then P.g (x,y) else 0

def eval := P.part P.web.Ok

/-- Restricting a separable product to a rectangle and summing internal states
still gives a separable product. -/
lemma part_rect {S : Slice} (q : P.All.el → Prop)
    (h : ∀ x y, q x → q y → q (P.All.mix S x y)) :
    SeparableAt (X := terminal w s) S (P.part q) := by
  classical
  let mix := P.All.mix S
  have rect (x y) : q (mix x y) ∧ q (mix y x) ↔ q x ∧ q y :=
    ⟨fun ⟨a,b⟩ => by simpa [mix, Space.mix_mix] using And.intro (h _ _ a b) (h _ _ b a),
      fun ⟨a,b⟩ => ⟨h _ _ a b, h _ _ b a⟩⟩
  intro x x'
  let σ (p : P.Ω.el × P.Ω.el) := (P.Ω.mix S p.1 p.2, P.Ω.mix S p.2 p.1)
  have hs : Function.Involutive σ := fun ⟨_,_⟩ => by simp [σ, Space.mix_mix]
  unfold part
  symm
  rw [Finset.sum_mul_sum, Finset.sum_mul_sum, ← Fintype.sum_prod_type', ← Fintype.sum_prod_type']
  refine Fintype.sum_equiv (hs.toPerm σ) _ _ (fun p => ?_)
  simp only [ite_mul, zero_mul, mul_ite, mul_zero, ← ite_and]
  exact if_congr (rect (x',p.2) (x,p.1)).symm (P.sep S (x,p.1) (x',p.2)).symm rfl

structure Small (C : ℕ) : Prop where
  card : Fintype.card P.Ω.el ≤ 2^(C*w)
  weight : ∀ z, |P.g z| ≤ 2^(C*w)
  load : ∀ i, P.web.cost (inc i) ≤ 32*w

def energy := P.web.cost potential

variable {P} {C : ℕ}

theorem Small.sum_bound (h : P.Small C)
    (q : P.All.el → Prop) (x : Bdy w s) :
    |P.part q x| ≤ 2^((2*C)*w) := by
  refine (Finset.abs_sum_le_sum_abs ..).trans <|
    (Finset.sum_le_sum (g := fun _ => (2:ℤ)^(C*w)) (fun _ _ => ?_)).trans ?_
  · split
    · exact h.weight _
    · rw [abs_zero]; exact pow_nonneg (by decide) _
  · rw [Finset.sum_const, nsmul_eq_mul, Finset.card_univ,
      two_mul, add_mul, pow_add]
    exact mul_le_mul_of_nonneg_right (by exact_mod_cast h.card) (pow_nonneg (by decide) _)

theorem Small.eval_bound (h : P.Small C) (x : Bdy w s) :
    |P.eval x| ≤ 2^((2*C)*w) := h.sum_bound _ x

theorem Small.interval_span (h : P.Small C)
    {a b k : ℕ} (hk : (N*N)*k ≤ w) (hall : Allowed (P.web.Fat k) a b)
    (hsave : (2*C)*w + 100*w + 2 ≤ 2^(35*w)) :
    Spanned P.eval (100*w) (interval s a b) := by
  classical
  let S := band a b
  let good (t : P.web.Tag S) z := P.web.Ok z ∧ P.web.tag S z = t
  have sp (x y : Bdy w s) :
      splice (interval s a b) x y = (terminal w s).mix S x y := by
    funext i
    change (if _ then _ else _) = if S i.val then x i else y i
    simp [mem_interval, S, band]
  refine spanned_of_decomp (fun t => P.part (good t)) ?_ (fun t => h.sum_bound _) ?_ ?_
  · intro x
    unfold eval part
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro y _
    by_cases hy : P.web.Ok (x,y) <;> simp [good,hy]
  · intro t x y
    rw [sp,sp]
    exact P.part_rect (S := S) (good t) (fun _ _ => P.web.rect) x y
  · have ht : Fintype.card (P.web.Tag S) ≤ 2^(65*w) := by
      rw [Web.card_tag]
      refine Nat.pow_le_pow_right (by decide) ((thin_cut_bound _ hall).trans ?_)
      have := h.load a
      have := h.load b
      omega
    refine (Nat.mul_le_mul hsave ht).trans ?_
    rw [← pow_add, ← add_mul]

/-- With no fat crossings a polygon has a narrow decoder. -/
theorem Small.thin (h : P.Small C)
    {k : ℕ} (hk : (N*N)*k ≤ w) (hs : 0 < s) (hsN : s ≤ N)
    (hsave : (2*C)*w + 100*w + 2 ≤ 2^(35*w))
    (hplan : Noncrossing (P.web.Fat k)) :
    Thin P.eval (100*w) (List.ofFn id) := by
  refine thin_noncrossing hplan hs hsN ?_ (fun _ _ ha => h.interval_span hk ha hsave)
  rintro _ _ ⟨e,rfl,rfl,_⟩
  exact e.lt

end Polygon

end OAI.NumberTheory.Transcendence.Tensor.Diagonal.Patch
