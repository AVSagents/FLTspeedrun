import OAI.NumberTheory.Transcendence.Tensor.Diagonal.Clip
import OAI.NumberTheory.Transcendence.Tensor.Diagonal.DSLArithmetic
import OAI.NumberTheory.Transcendence.Tensor.Diagonal.Soup
-- Revised for ShortFLT9, adapted from OpenAI.

/-!
# Bit-complexity requirements on a Soup and Phase B specification

These are *local* formats. For example the number of charge coordinates
can be extremely large: we only require that all the *nonzero* charges at
an individual row can be specified together, through a sparse array with
correct sum. We also specify recognizers for the row, key, and coordinate
alphabets. This means the same object can be used:

* by a hypercube Host, where rows are densely packed across processors and
  checking the constraints involves sorting by coordinate;
* to synthesize a planar tensor evaluating a bounded-volume subsum, where
  brute force checks (e.g., visiting a coordinate once for each appearance)
  are also allowed;
* internally, transferring constraints to a new Soup through the recut.

We include the elementary calculus so across these uses the sparsity
and bit costs have the same definitions.
-/

noncomputable section
namespace OAI.NumberTheory.Transcendence.Tensor.Diagonal
open Classical
section
variable {«C» : Type*}
/-- A point mass in a charge vector. -/
def _root_.Int.postAt : «C» → ℤ → «C» → ℤ := names c z x if x = c then z else 0
theorem postAt_apply  (a b : «C») z : Int.postAt a z b = if b = a then z else 0 := rfl
@[simp] theorem postAt_zero  (a : «C») : Int.postAt a 0 = 0 := by
  ext; simp [Int.postAt]

/-- Size of support (for sparse charge vectors). -/
def _root_.Function.diagonalLoad (q : «C» → ℤ) := Nat.card {a // q a ≠ 0}
end

namespace Codec
variable {«C» σ}
/--
A sparse charge-vector expression, with fixed arity. `dst` and `amount`
use a per-coordinate, per-bit cost as usual. `I` is a parameter so when
needed we can normalize it (see `Emits.pad`).
-/
structure Emissions (c : Codec «C») «w» «S» «k»
    (charge : σ → «C» → ℤ) (I : Type) [Fintype I] where
  dst : I → σ → «C»
  amount : I → σ → ℤ
  dst_easy : Q i c.Easy «w» «S» «k» <| dst i
  amount_easy : Q i Digits «w» «S» «k» <| amount i
  small : Q i Q x X amount i x natAbs ≤ eK «k»
  spec : Q x charge x = S i Int.postAt G dst i x G amount i x

/-- Can emit sparse charges at cost budget `k`. -/
def Emits (c : Codec «C») «w»  («S» : Signals σ) «k» charge   :=
  ∃ (I : Type) (_ : Fintype I), Fintype.card I ≤ «k» ∧
    Nonempty (c.Emissions «w» «S» «k» charge I)
end Codec

namespace Soup
variable {s}
/-- pid and its associated input bit. -/
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.inputCodec (s : Scale) : Codec <|
    s.pid × Bool := Codec.word _ |>.prod Codec.bool

/-- Local description of a Soup. -/
structure FastData (A : Soup s) «w» «k» where
  row : Codec A.Row
  key : Codec A.Key
  coord : Codec A.Coord
  row_fast : row.Fast «w» «k»
  key_fast : key.Fast «w» «k»
  coord_fast : coord.Fast «w» «k»
  key_easy : key.Easy «w» row.src «k» A.key
  threshold_easy : Bit «w» coord.src «k» A.threshold
  weight_easy : Digits «w» row.src «k» A.weight
  exp_small : Q r V A.exp r natAbs ≤ eK «k»
  exp_easy : Digits «w» row.src «k» A.exp
  charge_emits : coord.Emits «w» row.src «k» A.charge
  ext_emits : coord.Emits «w» s.inputCodec.src «k» ν p A.extCharge p.1 p.2

variable (A : Soup s)
def Fast «w» «k»   := Nonempty <| A.FastData «w» «k»
def FastA := A.Fast F s.B 1000 <| s.B <| 10^200
def FastB := A.Fast F s.B 30000 <| s.B <| 10^600
end Soup

/--
At all sufficiently large scales, any Soup meeting the phase-A
volume, key-sparsity and local complexity requirements can be
simultaneously approximated (mod 2) at every input by one meeting
the phase-B requirements.
-/
def PhaseB  :=
  E «T» Q s «T» ≤ s.T →
    ∀ A : Soup s, A.SmallA → A.FastA →
      ∃ «B» : Soup s, B.SmallB ∧ B.FastB ∧ Q x Near cap 1 4 F A.val x <| B.val x

/-! ## Emission calculus  -/

namespace Codec
variable {σ «C»} {c : Codec «C»} {«S» : Signals σ}
  {«w» «k» q}

namespace Emissions
variable {I} [Fintype I]
theorem emits : c.Emissions «w» «S» «k» q I → Fintype.card I ≤ «k» → c.Emits «w» «S» «k» q :=
  μ r h ⟨I, _, h, .intro r⟩
variable (r : c.Emissions «w» «S» «k» q I)
theorem apply x b :
    q x b = S i if b = r.dst i x then r.amount i x else 0 := by
  conv => lhs; rw [r.spec x]
  simp
  rfl

theorem hit {x a } : q x a ≠ 0 → E i a = r.dst i x := by
  intro ha
  by_contra hn
  apply ha
  exact r.apply .. R (by simp_all)

/-- Increasing cost budget. -/
def mono  {k'} (h : «k» ≤ k') : c.Emissions «w» «S» k' q I where
  dst := r.dst
  amount := r.amount
  dst_easy i := r.dst_easy i |>.mono h
  amount_easy i := r.amount_easy i |>.mono h
  small i x := r.small .. R h.pow_le_pow_right zero_lt_two
  spec := r.spec

/-- Concatenate emissions without changing the per-slot cost. -/
def add {«J» } [Fintype «J»] {q'} (r' : c.Emissions «w» «S» «k» q' «J») :
    c.Emissions «w» «S» «k» (ν x q x + q' x) <| I ⊕ «J» := by
  use Sum.elim r.dst r'.dst, Sum.elim r.amount r'.amount, Sum.rec r.dst_easy r'.dst_easy, Sum.rec
    r.amount_easy r'.amount_easy, Sum.rec r.small r'.small
  intro x
  simp [Fintype.sum_sum_type, ← r.spec, ← r'.spec]
end Emissions

namespace Emits
section
variable (h : c.Emits «w» «S» «k» q)
include h
theorem congr {q'} (he : Q x Q b q x b = q' x b) :
    c.Emits «w» «S» «k» q' := funext (funext <| he ·) ▸ h
theorem mono {k'} : «k» ≤ k' → c.Emits «w» «S» k' q := by
  intro hk
  let mk I receipt _ hI ⟨r⟩ := h
  exact r.mono hk |>.emits <| hI.trans hk

end

section
variable [Nonempty «C»] (h : c.Emits «w» «S» «k» q)
include h
/-- Uniform arity (add amount-zero slots if necessary). -/
theorem padLE {n } (hn : «k» ≤ n) :
    Nonempty <| c.Emissions «w» «S» «k» q n.Fin := by
  let mk I receipt _ hI ⟨r⟩ := h
  let := Fin <| n - Fintype.card I
  let e : n.Fin ≃ I ⊕ this
  apply Fintype.equivOfCardEq
  simp [this, Nat.add_sub_of_le <| hI.trans hn]
  let := r.add ({
    dst _ _ := Classical.ofNonempty
    amount  := 0
    dst_easy _ := .const _
    amount_easy _ := Int.digitsConst _
    small _ _ := Nat.zero_le _
    spec _ := by simp
  } : c.Emissions «w» «S» «k» G Function.const _ 0 this)
  refine .intro ⟨this.dst ∘ e, this.amount ∘ e, k this.dst_easy _, k this.amount_easy _,
    k this.small _, ν x J⟩
  exact add_zero _ |>.symm.trans <| this.spec x R V e.sum_comp _ symm

def pad := h.padLE le_rfl
end
theorem zero : c.Emits «w» «S» «k» k 0 :=
  ⟨Empty,_,by simp,Empty.elim,Empty.elim,ν i i.elim,ν i i.elim,ν i i.elim,k by simp⟩

theorem add (h: c.Emits «w» «S» «k» q) {q' k'}: c.Emits «w» «S» k' q' →
    c.Emits «w» «S» B «k» k' ν x q x
    + q' x :=
  by
  intro h'
  let mk I receipt _ hI ⟨r⟩ := h
  let mk «J» receipt _ hJ ⟨r'⟩ := h'
  apply V V r.mono Res Nat.le_add_right add F r'.mono Res Nat.le_add_left emits
  simpa using Nat.add_le_add hI hJ

/-- Sparse zero/unit postings need no separate representation. -/
theorem single {d z}: c.Easy «w» «S» «k» d → Digits «w» «S» «k» z → (Q x V z x natAbs ≤ eK «k») →
    1 ≤ «k» →
    c.Emits «w» «S» «k» ν x Int.postAt F d x <| z x :=
  fun hd hz hm hk => ⟨Unit,_,by simpa, k d, k z, k hd, k hz, k hm, k by simp⟩

theorem sum {I } [Fintype I] {f : I → σ → «C» → ℤ} (h : Q i c.Emits «w» «S» «k» <| f i) :
    c.Emits «w» «S» M F Fintype.card I «k» (S i f i ·) := by
  have aux (s : Finset I) : c.Emits «w» «S» M s.card «k» (fee i s f i ·)
  induction s using Finset.induction_on
  simpa using zero ..
  rename_i i s ha ih
  simpa [ha.sum_insert, ha.card_insert_of_notMem, Nat.succ_mul, add_comm] using (h i).add ih
  simpa using aux Finset.univ

/-- Emit densely when there are at most `k` destination coordinates. -/
theorem dense [Fintype «C»] (hq : Q b Digits «w» «S» «k» (q · b))
    (hm : Q x Q b X q x b natAbs ≤ eK «k») : Fintype.card «C» ≤ «k» → c.Emits «w» «S» «k» q := ν hs
    ⟨«C»,_,hs,ν b k b,μ b x q ..,ν b .const b,hq,μ b x hm ..,k by ext; simp [postAt_apply]⟩

variable {D} {d : Codec D}
  (h : c.Emits «w» «S» «k» q)
/-- Transfer into a larger coordinate type, possibly state-dependently. -/
def embed (send : σ → «C» → D) (h_inj : Function.Injective.Each send)
    (h_easy : Q f c.Easy «w» «S» «k» f → d.Easy «w» «S» «k» ν x send x <| f x) q'
    (h_send : Q x Q a q' x G send x a = q x a)
    (h_zero : Q x Q b b ∉ Set.range F send x → q' x b = 0) : d.Emits «w» «S» «k» q' := by
  let mk I receipt _ hI ⟨r⟩ := h
  refine ⟨I,_,hI,_,
      r.amount,
      (h_easy _ <| r.dst_easy ·),
      r.amount_easy,
      r.small,
      ν x J⟩
  ext b
  simp  [ postAt_apply]
  by_cases hb : b ∈ Set.range F send x
  obtain ⟨a,rfl⟩ := hb
  simpa  [h_inj x |>.eq_iff, h_send] using r.apply ..
  grind [Finset.sum_eq_zero]

def inl (d : Codec D) :
    c.sum d |>.Emits «w» «S» «k» ν x Sum.elim F q x 0 := by
  apply h.embed _ k Sum.inl_injective
  exact μ _ hf hf.inl
  tauto
  simp

/-- Separate charges on disjoint unions. -/
theorem sumElim {q' k' } : c.Emits «w» «S» «k» q → d.Emits «w» «S» k' q' → V c.sum d Emits «w» «S»
    B «k» k' ν x Sum.elim F q x <| q' x :=
  by
  intro h h'
  apply V V h.inl d add (by
    apply h'.embed _ k Sum.inr_injective
    exact μ _ hf hf.inr
    tauto
    simp : c.sum d |>.Emits «w» «S» k' (Sum.elim 0 <| q' ·)) congr
  simp

/-- Magnitude bound. -/
def bound x a : X q x a natAbs ≤ «k» * eK «k» := by
  let mk I receipt _ hI ⟨r⟩ := h
  conv => lhs; rw [r.apply ..]
  exact Int.natAbs_sum_le .. R (Finset.sum_le_sum (g := eK «k») <| by
    intro
    split <;> simp [r.small]).trans <| by simpa
end Emits
end Codec

section support
variable {«C» D : Type*}
theorem load_eq_sum [Fintype «C»] (q : «C» → ℤ) : q.diagonalLoad = S a if q a ≠ 0 then 1 else 0 :=
    by
  rw [← Finset.sum_filter]
  simp [Function.diagonalLoad,  Fintype.card_subtype]

variable [Finite «C»]
variable (q : «C» → ℤ)

theorem load_zero : Function.diagonalLoad (0 : «C» → ℤ) = 0 := by
  let := Fintype.ofFinite «C»
  simp [load_eq_sum]

theorem load_add_le (q q' : «C» → ℤ) : Function.diagonalLoad B q q' ≤ q.diagonalLoad +
    q'.diagonalLoad := by
  let := Fintype.ofFinite «C»
  simp only [load_eq_sum, ← Finset.sum_add_distrib]
  apply Finset.sum_le_sum
  grind [Pi.add_apply]

theorem load_postAt_le (a : «C») z : Function.diagonalLoad G Int.postAt a z ≤ 1 := by
  let := Fintype.ofFinite «C»
  rw [load_eq_sum, Finset.sum_eq_single_of_mem a <| Finset.mem_univ _]
  all_goals grind [Int.postAt]

theorem load_sum_elim [Finite D] (q : «C» → ℤ) (q' : D → ℤ) :
    Function.diagonalLoad G Sum.elim q q' = q.diagonalLoad + q'.diagonalLoad := by
  let := Fintype.ofFinite «C»
  let := Fintype.ofFinite D
  simp [load_eq_sum, Fintype.sum_sum_type]
  rfl
end support

namespace Soup.FastData
variable {s} {A : Soup s} {«w» «k»}

variable (d : A.FastData «w» «k»)
include d

end Soup.FastData

/-!
## More emission calculus

Derived costs for:
* case splits,
* addressing,
* testing a whole sparse image is zero.

See `SoupFast`. As in `DSL`, correctness is required only for signals
on the state type. These lemmas are especially for use in the
second cut in the tensor diagonal; near-linear costs are not needed.
-/

variable {σ τ «C»} {«S» : Signals σ}
  {«w» «k» l m}
namespace Codec.Emits
variable {c : Codec «C»} {q}
variable (h : c.Emits «w» «S» «k» q)

theorem comp {d : Codec τ} {q f } : c.Emits «w» d.src «k» q → d.Easy «w» «S» l f → c.Emits «w» «S»
    B M d.len l «k» (q <| f ·) :=
  by
  rintro ⟨I,_,hI,⟨r⟩⟩ hf
  have := «k».le_add_left <| d.len*l
  exact ⟨I,_,hI.trans this,_,_,ν i V r.dst_easy i comp hf,ν i V r.amount_easy i comp hf,k k r.mono
      this |>.small ..,k r.spec _⟩

/--
Conditional emissions: each branch may use a promise for the
states it applies to.
-/
theorem _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Test.emitsBy_cases {«P» } : Test «w»
    «S» «k» «P» → (c.Emits «w» F S.pull Subtype.val l fun s :
    {s // «P» s} => q s.val) → (c.Emits «w» F S.pull Subtype.val m fun s:
        {s // ¬ «P» s} => q s.val) →
    c.Emits «w» «S» u B B «k» l  m q :=
  by
  intro h yes no
  cases isEmpty_or_nonempty «C»
  exact zero.congr k isEmptyElim
  obtain ⟨y⟩ := yes.padLE (n := l+m) <| by omega
  obtain ⟨n⟩ := no.padLE (n := l+m) <| by omega
  refine ⟨_,_,by rw [Fintype.card_fin]; omega,⟨{
    dst i s := if a : «P» s then y.dst i ⟨s,a⟩ else n.dst i mk s a
    amount i s := if a : «P» s then y.amount i ⟨s,a⟩ else n.amount i mk s a
    dst_easy i t := h.bitBy_cases (V F y.dst_easy i t congr (by simp_all)) F V F n.dst_easy i t
        congr (by simp_all)
    amount_easy i t := h.bitBy_cases (V F y.amount_easy i t congr (by simp_all)) F V F
        n.amount_easy i t congr (by simp_all)
    small i s := J
    spec s := J
  }⟩⟩
  split
  exact y.small .. R Nat.pow_le_pow_right zero_lt_two (by omega)
  exact n.small .. R Nat.pow_le_pow_right zero_lt_two (by omega)
  by_cases a : «P» s
  simpa only [a, reduceDIte] using y.spec mk s a
  simpa only [a, reduceDIte] using n.spec mk s a

theorem ite {«P» } [DecidablePred «P»] (h : Test «w» «S» «k» «P»)
    {q' } : c.Emits «w» «S» l q → c.Emits «w» «S» m q' → c.Emits «w» «S»
        u B B «k» l  m ν s if «P» s then q s else q' s :=
  by
  intro g i
  refine h.emitsBy_cases J J
  clear i
  swap
  clear g
  all_goals
    first | obtain ⟨I,_,hI,⟨r⟩⟩ := i | obtain ⟨I,_,hI,⟨r⟩⟩ := g
    refine ⟨I,_,hI,⟨⟨ν i r.dst i ∘ Subtype.val,ν i r.amount i ∘ Subtype.val,ν i Codec.Easy.pull F
        r.dst_easy i Subtype.val,μ i j Bit.pull G r.amount_easy i j Subtype.val,k k r.small ..,J⟩⟩⟩
    intro s
    simpa [s.property] using r.spec s.val

def bound_two s a : X q s a natAbs ≤ eK  B «k» «k» := by
  rw [pow_add]
  exact h.bound .. R Nat.lt_two_pow_self.le.mul_le_mul_right _

def _root_.Nat.evalCost n «k» l := «k» * M B B «k» «k»  2 B B M n B B l «k»  2 «k» 3

/-- Checking a single destination (addressable in the state). -/
def eval {d } : c.Easy «w» «S» l d → Digits «w» «S» G c.len.evalCost «k» l ν s q s <| d s :=
  by
  intro hd
  have := h.bound_two
  let mk I receipt _ hI ⟨r⟩ := h
  simp_rw [r.apply]
  refine Digits.of_low (n:=B «k» «k») J ν s r.apply .. ▸ this ..
  have hh i := (Test.digitsIte w hd.eq r.dst_easy i F r.amount_easy i <| Int.digitsConst («k»:=0)
      0).low B B «k» «k» 2
  unfold Nat.evalCost
  apply Low.mono _ (Nat.mul_le_mul_right _ hI)
  change Low _ _ (Finset.univ.card * _) _ _
  induction (Finset.univ : Finset I) using Finset.induction_on
  exact Low.const 0
  rename_i i t hi ih
  simp [hi.sum_insert, hi.card_insert_of_notMem]
  rw [Nat.succ_mul]
  apply ((hh i).add ih).mono
  nlinarith

def _root_.Nat.zeroCost n «k» := «k» * u M B B «k» «k»  2 B W Nat.evalCost n «k» «k» 2

/-- Testing all destinations; no dependence on coordinate alphabet size
except code length. -/
theorem test_zero : c.Emits «w» «S» «k» q → Test «w» «S» F c.len.zeroCost «k» (q · = 0) := by
  intro mk I receipt _ hI ⟨r⟩
  have := r.emits hI
  apply ((Test.all ν i V this.eval F r.dst_easy i eq
    (Int.digitsConst («k»:=0) 0) _ (k this.bound_two ..) k Nat.zero_le _).mono
    <| Nat.mul_le_mul_right _ <| by simpa).congr
  simp [funext_iff]
  have := @r.hit
  grind
end Codec.Emits

/-! ### Case splits on tagged codecs  -/

variable {α β} {c : Codec «C»} {a : Codec α} {b : Codec β}
/-- Promised case of a present option. -/
theorem get_present :
    a.Easy «w» F a.option.src.pull Subtype.val 0
      fun s : {x  // x.isSome} => s.val.get s.property :=
  Codec.Easy.of_some <| (Codec.easyId _ |>.pull Subtype.val).congr <| by simp

variable {f }

theorem Bit.sumElim {g } : Bit «w» a.src «k» f → Bit «w» b.src l g → Bit «w» V a.sum b src u B «k»
    l G Sum.elim f g := by
  intro h i
  have := Codec.easyId («w»:=«w») («k»:=0) <| a.sum b
  apply this.isLeft.test.bitBy_cases (l:=«k») (m:=l) .. |>.mono
  simp
  apply ((h.comp <| Codec.Easy.of_some (x:=ν s s.val.getLeft s.property) <| (this.pull
      Subtype.val).getLeft?.congr <| by simp).mono <| by simp).congr
  grind
  have hr (s : {s : α ⊕ β // ¬ s.isLeft}) : s.val.isRight
  grind
  apply ((i.comp <| Codec.Easy.of_some (x:=ν s s.val.getRight (hr s)) <| (Iff.rfl.mp (this.pull
      Subtype.val)).snd.congr J).mono <| by simp).congr
  intro s
  have := hr s
  grind
  grind
