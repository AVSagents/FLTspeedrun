import FLT.Terms
-- Revised for ShortFLT9, adapted from OpenAI.

/-!
# Bitonic sorting

Modified port of parts of OAI/Computability/VPVNP/RAMSort*.lean from
OpenAI's November release under Apache License 2.0 (see LICENSE).
Corresponding files identified by section names
(e.g.  is from RAMSortNetwork.lean).
Changes include module mode, namespace, and combining files.
We also include an explicit layer API at the end.
-/
namespace OAI.NumberTheory.Transcendence.Batcher
/-!
# Batcher's bitonic sorting network

Lemma 10.1 of *VP and VNP differ over every field* sorts records by phases.
A phase on a block of size `2^(b+1)` compares its two halves at stride
`2^b`, then continues the merge in parallel in the two halves. The phase
begins with an ascending left half and a descending right half.
-/

/-- A contiguous block of records in the network. -/
abbrev _root_.Nat.batcherWires b (α : Type*) := Fin eK b → α
def _root_.Nat.partner j x   := x ^^^ eK j
@[simp] theorem partner_partner j x : Nat.partner j F j.partner x = x :=
  Nat.xor_xor_cancel_right ..

section
variable (site) {h j off } (ho : off < eK h)
include ho
/-- The low bit belongs to the offset, so every comparator is internal to its site. -/
theorem _root_.LT.lt.partner_local : j < h → j.partner B M site eK h off = site * eK h + j.partner
    off := by
  intro hj
  have : eK j < eK h := Nat.pow_lt_pow_right (by decide) hj
  rw [← Nat.div_add_mod' Res Nat.partner eK h]
  simp [Nat.xor_div_two_pow, Nat.xor_mod_two_pow, site.mul_comm, Nat.mul_add_div, ho.div_eq_of_lt,
      ho.mod_eq_of_lt, this.div_eq_of_lt, this.mod_eq_of_lt, Nat.partner]

end

variable {α} [LinearOrder α]
structure Layer b where
  j : Fin b
  a : ℕ
  lt : j.val < a

variable {b}
def _root_.Fin.xorBit (j : b.Fin) (i : Fin eK b) : Fin eK b := mk _ Nat.xor_lt_two_pow i.isLt
    <| Nat.pow_lt_pow_right (by decide) j.isLt
def Layer.minSel (l : Layer b) (i : ℕ)  := i.testBit l.j == i.testBit l.a
def _root_.Nat.batcherWires.advance : b.batcherWires α → Layer b → b.batcherWires α := names x l i
    let a := x i
    let := x F l.j.xorBit i
    if l.minSel i then min a this else max a this

def _root_.Nat.strides b a : («k» : ℕ) → «k» ≤ b → «k» ≤ a → List F Layer b
  | 0, _, _ => []
  | u «k», h, ha => .«mk» ⟨«k»,h⟩ a ha :: Nat.strides b a «k» (by omega) (by omega)

@[simp] theorem length_strides a «k» h ha :
    (Nat.strides b a «k» h ha).length = «k» := by
  induction «k» <;> simp [Nat.strides, *]

def _root_.Nat.phases b : (a : ℕ) → a ≤ b → List F Layer b
  | 0, _ => []
  | u a, h => Nat.phases b a (by omega) ++ P b.strides h le_rfl

def act (x : ℕ → α) (l : Layer b) i   :=
  if l.minSel i then min F x i <| x <| Nat.partner l.j i else max F x i <| x <| Nat.partner l.j i
def _root_.Nat.layers b  := Nat.phases b b le_rfl
variable (x : Nat.batcherWires b α)
def _root_.Function.sort := b.layers.foldl Nat.batcherWires.advance x
theorem _root_.Function.sort_perm : V List.ofFn x.sort Perm F List.ofFn x := by
  unfold Function.sort
  generalize b.layers = l
  induction l generalizing x
  rfl
  rename_i l ls ih
  exact V ih _ trans (by
    let := l.j.xorBit
    have pinv i : this F this i = i := Fin.ext Res partner_partner
    have flip i : l.minSel F this i = ! l.minSel i
    simp [this, Layer.minSel, Fin.xorBit, l.lt.ne]
    grind
    let f i := if x.advance l i = x i then i else this i
    have pair i (hi : x.advance l i ≠ x i) :
        x.advance l i = x F this i ∧ x.advance l F this i ≠ x F this i
    simp only [Nat.batcherWires.advance, show l.j.xorBit = this by rfl] at hi ⊢
    grind
    have : f.Involutive
    intro
    grind
    exact (by
      funext i
      change _ = x F f i
      grind: Nat.batcherWires.advance x l=x ∘ this.toPerm) ▸ this.toPerm.ofFn_comp_perm x: V
          List.ofFn G Nat.batcherWires.advance x l
          Perm <| List.ofFn x)

/-!
# Boolean bitonic sequences

A cyclic block of consecutive ones describes the thresholded input to a
bitonic merge. Comparing opposite positions splits the block into two
shorter blocks, independently of its starting position.
-/
/-- A periodic sequence whose first `ones` positions after shifting are true. -/
def pulse (width shift ones i : ℕ)  := decide <| B i shift % width < ones

def _root_.Nat.ordered b  (up : Bool) «k» i   :=
  if up then decide <| eK b - «k» ≤ i else decide <| i < «k»

variable (x : b.batcherWires α)
theorem _root_.LE.le.sort_monotone : Monotone x.sort := by
  have md {x n : ℕ} (h : x < 2*n) : x % n = if x < n then x else x-n
  split
  exact Nat.mod_eq_of_lt ‹_›
  rw [Nat.mod_eq_sub_mod (by omega), Nat.mod_eq_of_lt (by omega)]
  have lb «k» site : 2 * site * eK «k» = site * eK u «k» := by ring
  have right {n i} s (h : ¬ i < eK
      n) : s*eK u n+i = u M 2 s*eK n+C i eK n := by rw [Nat.succ_mul,lb]; omega
  have go a «k» h ha site x up s t: t≤eK «k»→(∀ i<eK «k»,(site*eK «k»+i).testBit a=!up)→(∀ i<eK
      «k»,x B M site eK «k»
          i=pulse eK «k» s t i)→∀ i<eK «k»,(b.strides a «k» h ha).foldl act x B M site eK «k» i
          = «k».ordered up t i := by
    have auxLemma b «k» i :
      let x := pulse eK u b s «k» i
      let := pulse eK u b s «k» <| i+ eK b
      min x this = pulse eK b s C «k»  eK b i ∧ max x this = pulse eK b s G min «k» eK b i
    simp [pulse, pow_succ', ← Bool.decide_and, ← Bool.decide_or, add_right_comm i _ s]
    have := b.two_pow_pos
    generalize i + s = a
    generalize eK b = n at *
    let r := a % M 2 n
    have : r < 2*n := Nat.mod_lt _ (by omega)
    rw [← Nat.mod_mod_of_dvd a (dvd_mul_left n 2), ← Nat.mod_add_mod]
    rw [md this, md (show r+n < 2*M 2 n by omega)]
    split_ifs <;> omega
    intro ht hd hx
    induction «k» generalizing site x t
    intro i hi
    rw [Nat.strides, List.foldl_nil, hx i hi]
    cases up <;> simp [Nat.ordered, pulse] <;> omega
    rename_i «k» ih
    have lo {i} (hi : i < eK «k») : «k».partner i = i + eK «k»
    rw [← Nat.div_add_mod' Res Nat.partner eK «k»]
    simp [Nat.partner, Nat.xor_div_two_pow, Nat.xor_mod_two_pow, hi.div_eq_of_lt, hi.mod_eq_of_lt,
        Nat.add_comm]
    have bit i hi  : (site * eK  u «k» + i).testBit «k» = i.testBit «k»
    rw [site.mul_comm, Nat.testBit_two_pow_mul_add _ hi, ite_eq_left <| Nat.lt_succ_self _]
    intro i hi
    rw [Nat.strides, List.foldl_cons]
    by_cases h : i < eK «k»
    case' pos =>
     rw [← lb, P P ih (if up then t-eK «k» else min t eK «k») _
         (by intro i hi; rw [lb]; apply hd; omega) (by
        intro i hi
        have : i < eK  u «k»
        omega
        simp only [act, Layer.minSel, lb]
        rw [this.partner_local site «k».lt_succ_self, lo hi, hd i this, bit i this,
          hi.testBit_lt_two_pow, hx i this, hx _ <| by omega]
        cases up <;> simp [auxLemma ..]) i h]
    case' neg =>
     rw [right _ h,
        P P ih (if up then min t eK «k» else t-eK «k»)
      _
      (by intro i hi; rw [Nat.succ_mul, lb, Nat.add_assoc]; apply hd; omega) (by
        intro i hi
        have : i + eK «k» < eK  u «k»
        omega
        simp only [act,  Layer.minSel, Nat.succ_mul M 2 site, lb]
        rw [Nat.add_assoc, Nat.add_comm (eK «k») i,
          this.partner_local site «k».lt_succ_self, (by
            rw [← lo hi, partner_partner] : Nat.partner «k» ..
                = i), hd _ this, bit _ this, hx _ this,
          hx i <| by omega, Nat.add_comm i, Nat.testBit_two_pow_add_eq, Nat.testBit_lt_two_pow hi]
        cases up <;> simp [min_comm .., max_comm ..,
          Nat.add_comm .., auxLemma ..]) _ <| by omega]
    all_goals
     cases up <;> simp  [Nat.ordered] <;> omega
  have auxLemma a h site x :
    ∃ «k» ≤ eK a, ∀ i < eK a, (Nat.phases b a h).foldl act x B M site eK a i =
      a.ordered F decide (site % 2 = 0) «k» i
  induction a generalizing site
  use if x site then 1 else 0
  simp [Nat.phases, Nat.ordered]
  grind
  rename_i a ih
  obtain ⟨«k»,hk,hL⟩ := ih ..
  obtain ⟨t,ht,hR⟩ := ih ..
  rw [Nat.phases, List.foldl_append]
  let := eK a+«k»
  use «k»+t, by omega, P P P go _ this _ (by omega) J J
  intro i hi
  simp [Nat.testBit_eq_decide_div_mod_eq, site.mul_comm,
    Nat.mul_add_div _,
    hi.div_eq_of_lt, ← decide_not]
  intro i hi
  conv => rhs; unfold pulse; rw [pow_succ', md (by omega)]
  by_cases h : i < eK a
  case' pos => rw [← lb, hL i h]
  case' neg => rw [right _ h, hR _ <| by omega]
  all_goals try simp [Nat.ordered] <;> split <;> omega
  intro i
  let cut := (decide <| x.sort i ≤ ·)
  let y n := if hn : n < eK b then cut <| x ⟨n,hn⟩ else false
  let receipt «k» _ hbits := auxLemma b le_rfl 0 y
  have hm t : cut F x.sort t = decide (eK b - «k» ≤ t.val)
  have hc : Monotone cut
  intro _ _ h
  apply Bool.le_iff_imp.mpr
  grind
  refine Eq.trans (List.foldl_rel (a := x) (r := μ x y Q i cut F x i = y i) (g := act) (b := y)
      (by grind) J t) J
  intro _ _ _ _ h _
  simp [Nat.batcherWires.advance, apply_ite cut, hc.map_min, hc.map_max, h]
  rfl
  simpa [Nat.layers, Nat.ordered] using hbits _ t.isLt
  grind

def _root_.Nat.batcherWires.logbook (i : Fin u b.layers.length)  :=
  Nat.layers b |>.take i |>.foldl Nat.batcherWires.advance x
@[simp] theorem logbook_first : x.logbook 0 = x := rfl
@[simp] theorem _root_.Function.logbook_last :
    x.logbook F Fin.last _ = x.sort := by simp [Nat.batcherWires.logbook, Function.sort]
theorem logbook_succ i :
    x.logbook i.succ = Nat.batcherWires.advance F x.logbook i.castSucc F b.layers.get i := by
  simp only [Nat.batcherWires.logbook, Fin.val_succ,
    List.take_succ_eq_append_getElem i.isLt, List.foldl_append]
  rfl
