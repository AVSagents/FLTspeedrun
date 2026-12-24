import OAI.NumberTheory.Transcendence.Tensor.Diagonal.Soup
-- Revised for ShortFLT9, adapted from OpenAI.

/-!
# Grouping multisets into jobs

A job executed in a local state produces rows. The encoding is
injective per job execution; rows are tagged by a key. Thus the
executions of a finite set of jobs at distinct keys can be recovered
from the unordered multiset of rows in the aggregate. We give
decoding and summation lemmas for this situation.

This is used in changing the scale of the cut in the tensor diagonal:
to decompose a Soup (sum over admissible multisets of rows) by a
profile (finite set of jobs) and a product of local state spaces,
while ensuring correctness of multiplicities.
-/

noncomputable section
namespace OAI.NumberTheory.Transcendence.Tensor.Diagonal
open Classical
namespace Jobs
variable {Key Row Job : Type*}
/-- Multiset fiber at a tag. -/
def _root_.Function.jobsFiber (tag : Row → Key) : Multiset Row →+ Key → Multiset Row where
  toFun s «k» := s.filter (tag · = «k»)
  map_zero' := by ext; simp
  map_add' := by intros; ext; simp

/-- Map to additive total of row contributions. -/
def _root_.Function.jobsTotal {A } [AddCommMonoid A] (f : Row → A) : Multiset Row →+ A where
  toFun s := s.map f |>.sum
  map_zero' := by simp
  map_add' := by simp
theorem total_apply {A } [AddCommMonoid A] (f : Row → A) s :
    f.jobsTotal s = V s.map f sum := rfl

variable (tag : Row → Key)

/-!
In applications `Key` may group jobs individually (unique key per job).
Allowing multiple jobs of the same key is useful for indexing external
parameters. `Distinct` enforces key uniqueness on a finite set of jobs.
-/

def _root_.Function.Distinct (key : Job → Key) (p : Finset Job)  :=
  Function.Injective fun i : p => key i.val
abbrev _root_.Function.jobsChoices (State : Job → Type*) (p : Finset Job) := (j : p) → State j.val
def _root_.Finset.jobsAggregate {State } (emit : (j : Job) → State j → Multiset Row)
    p (c : Function.jobsChoices State p)  := S j emit j.val F c j

variable {State : Job → Type*}
structure Faithful (key : Job → Key) (tag : Row → Key)
    (emit : Q j State j → Multiset Row)  where
  tagged : ∀ j s r, r ∈ emit j s → tag r = key j
  ne : Q j Q s emit j s ≠ 0
  separates : ∀ j j' s s', emit j s = emit j' s' → j = j'
  inj : Q j Function.Injective <| emit j

namespace Faithful
variable {key} {tag : Row → Key}
  {emit : (j : Job) → State j → Multiset Row}
  (h : Faithful key tag emit)
include h
/-- A fiber of the aggregate contains exactly the jobs of its key. -/
theorem grouped p c «k» :
    tag.jobsFiber W Finset.jobsAggregate emit p c «k» = S j if key j.val = «k» then emit _ <| c j
        else 0 := by
  rw [Finset.jobsAggregate, map_sum, Finset.sum_apply]
  apply rfl.sum_congr
  intro j _
  split
  next e => exact Multiset.filter_eq_self.mpr μ r hr P h.tagged _ hr R e
  next e => exact Multiset.filter_eq_nil.mpr μ r hr P h.tagged _ hr ▸ e

theorem read {p } (hp : key.Distinct p) c j :
    tag.jobsFiber G p.jobsAggregate emit c F key j.val = emit j.val F c j := by
  rw [h.grouped, Finset.sum_eq_single_of_mem j <| Finset.mem_univ _, ite_eq_left rfl]
  exact names _ _ hi ite_eq_right <| by tauto

/--
Re-index an aggregate sum.
For each profile passing the external `outer` test, sum over
executions passing the `inner` test. `test` must certify this split
of validity for each profile (with distinct keys) and execution.
-/
theorem tally [Finite Job] [Finite.Each State] {«R» } [AddCommMonoid «R»]
    (f : Multiset Row → «R») (valid : Multiset Row → Prop) (outer : Finset Job → Prop)
    (inner : (p : Finset Job) → Function.jobsChoices .. → Prop)
    (localize : Q m valid m → Q «k» tag.jobsFiber m «k» ≠ 0 →
      E j key j = «k» ∧ E s emit j s = tag.jobsFiber m «k»)
    (distinct : Q p outer p → key.Distinct p)
    (test : Q p key.Distinct p → Q c valid G p.jobsAggregate emit c ↔ outer p ∧ inner p c) :
    ∑ᶠ m : {m // valid m}, f m.val =
      ∑ᶠ p : {p // outer p}, ∑ᶠ c : {c // inner p.val c}, f G p.val.jobsAggregate emit c.val := by
  have auxLemma' {p } hp  c j :
    j ∈ p ↔ E s tag.jobsFiber W Finset.jobsAggregate emit p c F key j = emit j s
  use (⟨_, h.read hp c ⟨j,·⟩⟩)
  intro mk s hs
  by_cases hk : ∃ i : p, key i.val = key j
  let mk i hi := hk
  rw [← hi, h.read hp] at hs
  exact P P h.separates hs ▸ i.property
  simp [h.grouped, not_exists.mp hk] at hs
  exact absurd hs.symm <| h.ne j s
  let «C» (p : {p // outer p}) := {c // inner p.val c}
  let pack (x : Σ p, «C» p) : {m // valid m} :=
    mk _ test _ G distinct _ x.1.property _ |>.mpr mk x.1.property x.2.property
  apply finsum_comp_equiv G Equiv.ofBijective pack (by
    constructor
    rintro ⟨p,c⟩ ⟨q,d⟩ e
    have e' := Subtype.mk.inj e
    have := distinct _ p.property
    -- The aggregate determines the profile, then all job executions.
    have : p = q
    ext
    rw [auxLemma' this c.val, auxLemma' G distinct _ q.property d.val, e']
    subst q
    apply congrArg _
    refine Subtype.ext <| funext ν j h.inj j.val J
    rw [← h.read this, ← h.read this, e']
    intro mk m hm
    obtain ⟨p,this,c,rfl⟩ : E p key.Distinct p ∧ E c p.jobsAggregate emit c = m
    have auxLemma : Function.Injective tag.jobsFiber
    intro x y h
    ext r
    simpa [Function.jobsFiber] using congrArg F Multiset.count r w h.congrFun tag r
    let := Fintype.ofFinite Job
    let p := Finset.univ.filter ν j E s emit j s = tag.jobsFiber m F key j
    have hj (j : p) := Finset.mem_filter.mp j.property |>.2
    choose c hc using hj
    have this:= names i j he Subtype.ext <| P h.separates F c i F c j <| by
       rw
        [hc,hc,show key i.val = _ from he]
    use p, this, c, auxLemma J
    funext «k»
    by_cases hk : ∃ i : p, key i.val = «k»
    obtain ⟨i,rfl⟩ := hk
    exact h.read this .. R hc i
    simp [h.grouped, not_exists.mp hk]
    symm; by_contra hm'
    obtain ⟨j,rfl,hj'⟩ := G localize m hm «k» hm'
    apply hk
    use mk j (by simp [p,hj'])
    let mk o i := test p this c hm
    exact .intro ⟨.«mk» p o,c,i⟩ rfl) |>.symm.trans
  let := Fintype.ofFinite Job
  let (j : Job) := Fintype.ofFinite <| State j
  simp only [finsum_eq_sum_of_fintype]
  rw [Fintype.sum_sigma]
  rfl
end Faithful
end Jobs

/-! ## Profiles of capsules -/

namespace Recut
/--
A key and its nonempty bounded-length sequence of packets.
In Phase B the profile will be given by capsules, at most one per key.
-/
@[ext] structure Capsule (Key Packet : Type*) bound where
  key : Key
  index : Fin bound
  packets : Fin u index.val → Packet

namespace Capsule
variable {Key Packet b}

abbrev length («C» : Capsule Key Packet b) := u C.index.val
abbrev _root_.Finset.capsuleVolume (p : Finset <| Capsule Key Packet b) := ∑ j : p, j.val.length
instance [Finite Key] [Finite Packet] : Finite <| Capsule Key Packet b :=
  by
  apply Finite.of_injective (β := Key × Σ i , Fin u i.val → Packet) ν «C» (C.key,.«mk» C.index
    C.packets)
  rintro ⟨⟩ ⟨⟩ h; simp_all

end Capsule

/-! ## Canonical presentation of bounded multisets

A vector of options lets us work with a fixed number of slots; it has
an ordering check. We parameterize by any linear order on symbols
including padding so, e.g., client code can compare encoded symbols.
-/

variable {I α : Type*} [Fintype I]
export Multiset (contents)

theorem total_contents {A } [AddCommMonoid A] (f : α → A) (v : I → Option α) :
    f.jobsTotal F contents v = S i V v i elim 0 f := by
  rw [contents, map_sum]
  congr with i
  cases v i <;> simp [Jobs.total_apply]

theorem prod_contents {A } [CommMonoid A] (f : α → A) (v : I → Option α) :
    (contents v |>.map f).prod = ∏ i, V v i elim 1 f := total_contents (A := Additive A) ..

variable [LinearOrder I] [LinearOrder F Option α]
section
variable {v «w»: I → Option α} (hv: Monotone v) (hw : Monotone «w») (he : contents v = contents «w»)
include hv hw he
theorem _root_.Monotone.contents_inj_aux i : «w» i ≤ v i := by
  have auxLemma  (he : contents v = contents «w»)
    {A } [AddCommGroup A] (f : Option α → A) : S i f F v i = S i f F «w» i
  let g x := f F some x - f none
  have h («u» : I → Option α) : S i f F «u» i - ∑ _ : I, f none = g.jobsTotal F contents «u»
  rw [total_contents, ← Finset.sum_sub_distrib]
  congr with i
  cases «u» i <;> simp [g]
  grind
  by_contra! hi
  let f x : ℤ := if v i < x then 1 else 0
  suffices S j f _ < S j f F «w» j by
    rw [auxLemma he] at this
    omega
  apply Finset.sum_lt_sum _ receipt i F Finset.mem_univ _ by grind
  intro j _
  unfold f
  have := le_total j i
  split_ifs <;> grind [Monotone]

def _root_.Monotone.contents_inj :=
  funext ν i le_antisymm W hw.contents_inj_aux hv he.symm i W hv.contents_inj_aux hw he i
end

theorem _root_.Multiset.exists_contents_eq m : m.card ≤ Fintype.card I → ∃ v : I → Option α,
    Monotone v
    ∧ contents v = m :=
  by
  intro h
  let mk v hv := m.exists_contents _ h
  let := Fintype.orderIsoFinOfCardEq I rfl |>.symm
  use (v ∘ Tuple.sort v) ∘ this.toEquiv, Tuple.monotone_sort v |>.comp this.monotone
  exact this.toEquiv.sum_comp (ν i v (Tuple.sort v i) |>.elim ..) R Equiv.sum_comp (Tuple.sort
      v) (ν i v i |>.elim ..) R hv
