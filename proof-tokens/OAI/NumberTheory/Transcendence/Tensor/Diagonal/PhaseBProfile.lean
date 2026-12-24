import OAI.NumberTheory.Transcendence.Tensor.Diagonal.DSLLift
import OAI.NumberTheory.Transcendence.Tensor.Diagonal.Jobs
import OAI.NumberTheory.Transcendence.Tensor.Diagonal.SoupFast
import OAI.NumberTheory.Transcendence.Tensor.Diagonal.Bound
-- Revised for ShortFLT9, adapted from OpenAI.

/-!
# Second cut of the tensor diagonal: factoring a soup

For phase B in `Final`. Compare *Exponential approximate stabilizer
rank and Pauli tests for product states*, "Diagonal assembly" (map
packing into short programs). Here, the second spatial cut shrinks
a multiset of rows.

* Group configurations by a profile: distinct keys, each with
  **net** charges, serialized sparsely. This profile must have
  small volume by hypothesis and pass the public conditions on the input.
* At a fixed profile, the sum factors. Each factor will be a small
  slab with few terminals, exposing just that key and summary.
* Since the total profile description budget is well below host
  bandwidth, we'll use slab compression, then repackage the result
  as the value of a new smaller soup.

Important: We sum over profiles passing only **simple** public checks.
Thus profiles can represent impossible key groups or even noncanonical
serializations. Their contributions are exactly zero at this stage.
Compression later deals with all profiles (not necessarily preserving
these zeros).
-/

noncomputable section
namespace OAI.NumberTheory.Transcendence.Tensor.Diagonal.Recut
/-! ## Canonical serialization of sparse vectors -/

namespace Sparse
variable {«C» : Type} {n b}
/-- Summary of a packet list. -/
def _root_.Function.sparseSummary (f : Fin n → «C» × Nat.Signed b)  := S i Int.postAt (f i).1 (f
    i).2.val

variable [LinearOrder «C»]
def Sorted (f : Fin n → «C» × Nat.Signed b)  :=
  (Q i (f i).2.val ≠ 0) ∧ StrictMono (f · |>.1)

namespace Sorted
variable {f : Fin n → «C» × Nat.Signed b}
section
variable (hf : Sorted f)
include hf
theorem read i : f.sparseSummary (f i).1 = (f i).2.val := by
  simp [Function.sparseSummary,  postAt_apply, hf.2.injective.eq_iff]

/-- The coordinate sequence maps onto the nonzero support. -/
def index q (hq : f.sparseSummary = q) : n.Fin ≃o {a // q a ≠ 0} := by
  let g i : {a // q a ≠ 0}
  use f i |>.1
  rw [← hq, hf.read]
  exact hf.1 i
  have : StrictMono g := names _ _ h hf.2 h
  apply this.orderIsoOfSurjective
  intro a
  by_contra hn
  apply a.property
  rw [← hq.congrFun a.val]
  simp only [Function.sparseSummary, Finset.sum_apply]
  exact Finset.sum_eq_zero μ i _ ite_eq_right ν e hn mk i Subtype.ext e.symm
end

end Sorted

end Sparse

/-! ## Public summary coordinates -/

variable (s : Scale)
/-- Fan-in budget for local recognition before the recut. -/
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.recutWidth := s.B 1000
/-- Cost budget for local recognition before the recut. -/
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.recutFuel := s.B <| 10^200
structure Starter extends Soup s where
  small : toSoup.SmallA
  data : toSoup.FastData s.recutWidth s.recutFuel

/-- Group row-count bound. -/
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.recutBlock := s.B <| 10^950
/-- Upper bound on packets per group. -/
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.packetLimit := s.B <| 10^960
/-- Bit length budget for packet amounts. -/
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.amountFuel := s.B <| 10^220
/-- Total volume (number of packets) budget. -/
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.recutQuota := 3 * M s.N F s.B C
    peak gap
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.Index' := s.packetLimit.Fin
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.Index'.recutSlots {s } (n :
    Scale.Index' s) := Fin u n.val

/-- Extra public coordinates: cardinality, exponent, negative exponent. -/
abbrev Extra := Option Bool
def _root_.Int.recutExtra (c e ne : ℤ) : Extra → ℤ
  | none => c
  | some true => e
  | some false => ne

/-- Expose a constant and a signed pair in three public coordinates. -/
theorem _root_.LE.le.emits_extra {σ «w» «k» D } {f : σ → ℤ}
    «u»: u.natAbs ≤ eK «k» → Digits «w» D «k» f → (Q a V f a natAbs ≤ eK «k») →
        Codec.bool.option.Emits «w» D
        M B «k» 2 B «k» 3 ν a Int.recutExtra «u» F f a <| -f a :=
  by
  intro hu hf hb
  refine .dense J J J
  rintro (_|_|_)
  exact Int.digitsConst _
  exact hf.neg _ hb
  exact hf.mono <| by grind
  rintro a (_|_|_) <;> apply le_trans _ <| Nat.pow_le_pow_right (by
      decide) <| Nat.le_add_right .. R Nat.le_mul_of_pos_right _ <| by omega
  assumption
  rw [Int.recutExtra, Int.natAbs_neg]; tauto
  tauto
  exact Nat.le_add_left .. R Nat.le_mul_of_pos_left _ <| by omega

/-- Supply a fixed charge from one pid. -/
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.once {«C» : Type} (v : «C» → ℤ) (p
    : s.pid)  :=
  if p = Function.const _ false then v else 0
end Recut

namespace Soup
open Recut
variable {s} (A : Soup s)
abbrev Public := A.Coord ⊕ Extra
def publicRow (r : A.Row) : A.Public → ℤ := Sum.elim F A.charge r <| Int.recutExtra 1 F A.exp r <|
    - A.exp r
def publicThreshold : A.Public → Bool := Sum.elim A.threshold false
abbrev publicSum := A.publicRow.jobsTotal
theorem publicSum_eq m :
    A.publicSum m =
    Sum.elim F A.charges m (Int.recutExtra m.card F A.exponent m <| - A.exponent m) := by
  change V m.map _ sum = _
  funext a
  rcases a with _ | _ | (_ | _) <;>
    simp [Pi.multiset_sum_apply, Function.comp_def, publicRow,
      Soup.charges, Int.recutExtra, Soup.exponent]
end Soup

namespace Recut
open Classical
set_option exponentiation.threshold 6000
namespace Starter
variable {s} (A : Starter s)
open Soup
def offsets  := Int.recutExtra (- A.cap) 0 <| - s.D
def publicExt : s.pid → Bool → A.Public → ℤ :=
  μ p b Sum.elim G A.extCharge p b G s.once A.offsets p
def hot : A.Public := .inr <| some true

/-- Test a public summary against the exterior data. -/
def Admits (x : s.Input) (q : A.Public → ℤ)  :=
  Q a q a + S p A.publicExt p F x p a ≤ V A.publicThreshold a toNat

/-! ## Profiles -/

abbrev Packet := A.Public × s.amountFuel.Signed
abbrev Job := Capsule A.Key A.Packet s.packetLimit
abbrev Profile := Finset A.Job
def summary (j : A.Job)  := j.packets.sparseSummary
def net (p : A.Profile)  := ∑ j : p, A.summary j.val
def temperature p := A.net p A.hot
structure Allowed x (p : A.Profile)  where
  distinct : Capsule.key.Distinct p
  volume : p.capsuleVolume ≤ s.recutQuota
  admits : A.Admits x <| A.net p

abbrev publicCodec : Codec A.Public := A.data.coord.sum Codec.bool.option
abbrev packetCodec : Codec A.Packet := A.publicCodec.prod <| Nat.codecSigned _

/-! ## Executions

At each job, a sorted vector of rows with this key, presenting
exactly this job's summary. The job packets themselves must be canonically
sorted (and have nonzero amounts). These checks are private to one job.
-/

abbrev Vec := s.recutBlock.Fin → Option A.Row
variable (j : A.Job)
def Sorted :=
  letI := A.publicCodec.order
  Sparse.Sorted j.packets

def Ordered (v : A.Vec)  :=
  letI := A.data.row.option.order
  Monotone v

def Pure «k»  (v : A.Vec)  := Local r F contents v A.key r = «k»
def Pass v   :=
  A.Sorted j ∧ A.Ordered v ∧ A.Pure j.key v ∧
    A.publicSum F contents v = A.summary j

abbrev State j := {v // A.Pass j v}
def emit j (v : A.State j) := contents v.val
theorem sorted_load {j } (h : A.Sorted j) : Function.diagonalLoad F A.summary j = j.length :=
  letI := A.publicCodec.order
  V Nat.card_congr (h.index _ rfl).symm.toEquiv trans F Nat.card_fin _

theorem emit_ne j v : A.emit j v = 0 → False := by
  intro e
  unfold emit at e
  have := A.sorted_load v.property.1
  rw [← v.property.2.2.2,e, map_zero, load_zero] at this
  tauto

theorem faithful : Jobs.Faithful Capsule.key A.key A.emit where
  tagged _ v := v.property.2.2.1
  ne := A.emit_ne
  separates i j v «w» e := by
    let mk r hr := Multiset.exists_mem_of_ne_zero <| A.emit_ne i v
    have hi := v.property.1
    have hj := w.property.1
    have hk := (v.property.2.2.1 _ hr).symm.trans G w.property.2.2.1 _ (by rwa [e] at hr)
    have he : A.summary i = A.summary j
    rw [← v.property.2.2.2, ← w.property.2.2.2]
    tauto
    have  := Fin.ext <| Nat.succ.inj (by rw [← A.sorted_load hi, he, A.sorted_load hj] :
        i.length =
      j.length)
    rcases i
    cases hk
    cases this
    let := A.publicCodec.order
    apply congrArg
    funext l
    unfold summary at he
    have := congrArg (· l |>.val) (Subsingleton.elim .. : hi.index _ he = hj.index _ rfl)
    refine Prod.ext this <| Subtype.ext J
    rw [← hi.read, ← hj.read, he]
    congr 1
  inj j v «w» e :=
    letI := A.data.row.option.order
    Subtype.ext G v.property.2.1.contents_inj w.property.2.1 e

/-! ## Factorization of the starting value -/

def factor j   := ∑ᶠ v , A.weights G A.emit j v

end Starter

/-! ## Encoding budget and profile entropy -/

variable (s : Scale)
/-- Bits per packet slot. -/
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.recutTape := s.B <| 10^230
/-- Compression budget exponent. -/
def recutIndex := peak - gap / 2
/-- Total bits budget. -/
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.recutVolume := s.N * s.B recutIndex

variable {s}
variable (n : s.Index')
/-- Terminals for a job of this length. -/
def _root_.Fin.recutTerminals := u n.val * s.recutTape
theorem terminals_pos : OVal n.recutTerminals := Nat.mul_pos F Nat.succ_pos _ <| s.B_pos _
abbrev _root_.Fin.Terminals := n.recutTerminals.Fin
def _root_.Fin.recutTerminal : n.recutSlots × s.recutTape.Fin ≃ n.Terminals :=
  by
  apply Fintype.equivOfCardEq
  rw [Fintype.card_prod, Fintype.card_fin, Fintype.card_fin, Fintype.card_fin]; rfl

namespace Starter
variable (A : Starter s)
theorem sum_terminals {x p } : A.Allowed x p → ∑ j : p, j.val.index.recutTerminals ≤ s.recutVolume
    := by
  intro h
  simp only [Fin.recutTerminals, ← Finset.sum_mul]
  change p.capsuleVolume * s.recutTape ≤ _
  diag_bound s [h.volume]

theorem public_fast : A.publicCodec.Fast s.recutWidth <| s.B <| 10^210 :=
  by
  apply A.data.coord_fast.sum Codec.fast_bool.option |>.mono
  diag_bound s
theorem packet_fast : A.packetCodec.Fast s.recutWidth <| s.B <| 10^225 :=
  by
  apply V A.public_fast.prod F Codec.fast_signed _ mono
  diag_bound s

/-- Serialize the key again for each packet, padding with zeros. -/
def word «k» p   :=
  let := A.data.key.prod A.packetCodec
  this.patch F this.intoFin (by
    apply A.data.key_fast.prod A.packet_fast |>.mono
    diag_bound s : A.data.key.prod A.packetCodec |>.Fast F Scale.recutWidth s <| Scale.recutTape
        s).len_le («k», p)

def bits (j : A.Job) t   :=
  let := Fin.recutTerminal _ |>.symm t
  A.word j.key F j.packets this.1 this.2

