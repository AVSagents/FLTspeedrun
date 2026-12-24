import OAI.NumberTheory.Transcendence.Shared.Batcher
import OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host
import OAI.NumberTheory.Transcendence.Tensor.Diagonal.PhaseBProfile
-- From OAI/NumberTheory/Transcendence/Tensor/Diagonal/HostNetwork.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
/-!
# Distributed verification of traces

We are constructing the diagonalizing host. The state guessed at each
processor will include blocks of records; the global specifications
include sorting and scanning copies of the distributed records. We need
the host tensors to check these specs from data in their immediate
neighborhoods, at bounded costs, and with unique trace witnesses.

Here we formalize this for **networks**. Each layer is given by
an update rule on each entry which can peek at the partner (index
toggling one bit). Records are distributed in blocks at processors
of the hypercube, so layer correctness is checkable locally.

Our networks:

* distributed Batcher sorting from the VP vs VNP release;
* cyclic shift to access predecessor (so we can verify a recurrence
  in a scan of the array).

Thus the traces and their verification can be very simple: logarithmic
or squared-logarithmic layers and direct checks of each update.
-/
-- From OAI/NumberTheory/Transcendence/Tensor/Diagonal/HostCargo.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
/-!
# Distributed cargo check

Each site fields a block of letters: signed amounts addressed to named
addresses. A global condition ("fit") asks, for each address, that the
total addressed to it is at most its threshold (0 or 1).

Certificate: traces. Sort all letters by address. For each segment of
equal-address letters, take the running sum (the certificate includes
these accumulator values). Shift a copy of this array by one to enable
local checking of

* correspondence with the sorted array;
* accumulator recurrence, including resets;
* bound at each segment end.

We prove this works with unique witnesses, a small enough certificate,
and a cheap local predicate. Later this will check global additive conditions
in the signed count computed by our host.
-/
-- From OAI/NumberTheory/Transcendence/Tensor/Diagonal/HostPacket.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
/-!
# Packets and plans

We define a universal signed count for the diagonalizing host.

* A packet will, in a simulation, stand for a row of the simulated soup,
  or blank, or an exterior contribution (the use of an input bit in the soup).
  Accordingly it can carry a label, a weight and an
  array of contributions to the charges.
* A plan is one site's block of ordinary packets, with one additional exterior
  packet. In the count we sum over assignments of plans to sites. We ask
  that the distributed array of ordinary packets be sorted (thus summing
  effectively over multisets) and that the charge totals satisfy
  the constraints at their addresses.
* Additionally we require that each packet be **permitted**, according
  to the input bits (which will describe the soup). By the pair lifting
  identity this looks like:
   - The packet consists of the data listed above (the payload), and a script.
   - There is a list of requests depending on this packet and (if exterior)
     the actual site's input data. The requests ask that specific input bits
     be true. The packet is permitted if all its requests are honored.
   - For a given soup we will choose input bits such that the permitted
     packets are in bijection with the options in the simulation.
* Here we also show that all these checks on plans except the sorting amount
  to **one cargo check** on blocks of letters computed cheaply by the sites.
  To incorporate requests, use additive scores on input bits.
-/
-- From OAI/NumberTheory/Transcendence/Tensor/Diagonal/HostSimulate.lean:
-- Revised for ShortFLT9, adapted from OpenAI.
/-!
# A host for the score

We give one simple Host whose counts are the universal score (plus an
indicator). Certificate state at each site together with the neighboring
states can be packed onto cables. Thus our distributed local checks give
a local tensor; net signs of global states (sum of products of tensor outputs)
compute the score because of the uniqueness of trace certificates.
-/
noncomputable section
namespace OAI.NumberTheory.Transcendence.Tensor.Diagonal.Host
open Codec Batcher
section
variable {s : Scale} {α : Type} {b h}

/-! ## Layout -/

abbrev _root_.Nat.Pos b := Fin eK b
abbrev _root_.Nat.Block h (α : Type) := Nat.Pos h → α
abbrev _root_.Nat.blockCodec h (c : Codec α) : Codec <| Nat.Block h α := Function.Each.codecPi c

def _root_.Nat.Pos.hostTestBit_hi (i : Nat.Pos b) {j } (hj : b ≤ j) :=
  Nat.testBit_lt_two_pow w i.isLt.trans_le hj.pow_le_pow_right (by decide)

theorem pos_ext {i i' : Nat.Pos b} (e : ∀ j < b , i.val.testBit j = i'.val.testBit j) : i = i' :=
  Fin.ext F Nat.eq_of_testBit_eq ν j lt_or_ge .. |>.elim F e j ν hj by simp [Nat.Pos.hostTestBit_hi
      _ hj]

def _root_.Nat.bitEquiv b : b.Pos ≃ (Fin b → Bool) :=
  Equiv.ofBijective (μ i j i.val.testBit j.val) F V Fintype.bijective_iff_injective_and_card _ mpr
      ⟨names _ _ e pos_ext μ j hj e.congrFun mk j hj, by simp ⟩
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.hostSite (s : Scale) : s.pid ≃
    s.L.Pos := Nat.bitEquiv _ |>.symm

theorem site_testBit p j hj : (s.hostSite p).val.testBit j = p mk j hj :=
  s.hostSite.symm_apply_apply p mk j hj

def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.hostSlot (s : Scale) h : s.pid ×
    h.Pos ≃ Nat.Pos B s.L h :=
  V V s.hostSite.prodCongr F .refl _ trans finProdFinEquiv trans F finCongr (by grind)

theorem slot_val p i :
    G s.hostSlot h (p, i) = V s.hostSite p val * eK h + i.val := by
  rw [mul_comm, add_comm _ i.val]
  rfl

def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.hostFlatten (s : Scale) h : (s.pid
    → h.Block α) ≃ Nat.Block B s.L h α :=
  Equiv.curry .. |>.symm.trans <| Scale.hostSlot .. |>.arrowCongr <| .refl _

theorem flatten_slot (x : s.pid → Nat.Block h α) p i :
    s.hostFlatten h x G s.hostSlot h (p, i) = x p i :=
  G (Scale.hostFlatten ..).symm_apply_apply x p i
variable {σ «w» «k»} {«S» : Signals σ}

abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.Dir (s : Scale) := Option s.L.Fin
section
variable (p : s.pid)

/-- Direction `none` looks at own processor. -/
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.pid.look : s.Dir → s.pid :=
    (Option.elim · p <| s.neighbor p)
theorem look_none : p.look none = p := rfl
end
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.pid.hostStar (x : s.pid → α) p
    := x ∘ Scale.pid.look p

def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.partnerIndex s h (j : Fin <| s.L+h)
    (i : h.Pos) : Scale.Dir s × h.Pos :=
  if hj : j.val < h then (none, Fin.xorBit ⟨_, hj⟩ i)
  else (some mk C j.val h by omega, i)

/-! ## Networks -/

structure Net b α where
  depth : ℕ
  dir : depth.Fin → Fin b
  upd : depth.Fin → b.Pos → α → α → α
  run : Nat.Block .. → Fin u depth → Nat.Block ..
  zero x : run x 0 = x
  succ x t i :
    run x t.succ i = upd t i W run x t.castSucc i W run x t.castSucc G Fin.xorBit F dir t i
namespace Net
def output (N : Net b α) x   := N.run x <| Fin.last _
variable (N : Net B s.L h α)
abbrev Trace := Fin u N.depth → h.Block α
abbrev traceCodec (c : Codec α) : Codec N.Trace := Function.Each.codecPi k h.blockCodec c

/-- The mathematically correct trace. -/
def trace (x : s.pid → h.Block α) (p : s.pid) : N.Trace :=
  μ t i N.run G s.hostFlatten h x t G s.hostSlot h (p, i)

/-- Owner `p` starts with block `x`. `v` is a neighborhood of traces. -/
def Check (p : s.pid) (x : Nat.Block ..) (v : s.Dir → N.Trace)  :=
  (Q i v none 0 i = x i) ∧
    Q t Q i let := s.partnerIndex h F N.dir t i
      v none t.succ i =
        N.upd t G s.hostSlot h (p, i) W v none t.castSucc i W v this.1 t.castSucc this.2

theorem trace_check x p : N.Check p F x p w p.hostStar N.trace x := by
  have auxLemma i j :
    j.xorBit G s.hostSlot h (p, i) =
      s.hostSlot h (p.look (s.partnerIndex h j i).1, s.partnerIndex h j i |>.2)
  have auxLemma j :
    s.hostSite G s.neighbor p j = j.xorBit F s.hostSite p
  apply pos_ext
  intro t ht
  simp only [Fin.xorBit, Nat.testBit_xor, Nat.testBit_two_pow, P site_testBit ht, P site_testBit ht]
  by_cases  j = .«mk» t ht <;> simp_all [Scale.neighbor, Fin.ext_iff, eq_comm]
  apply Fin.ext
  change Nat.partner .. = _
  rw [slot_val, slot_val]
  unfold Scale.partnerIndex
  split
  rename_i hj
  exact i.isLt.partner_local _ hj
  rename_i hj
  simp  [Scale.pid.look,  auxLemma]
  have ho := i.isLt
  have hj := le_of_not_gt hj
  rw [← Nat.div_add_mod' Res Nat.partner eK h]
  simp [Nat.xor_div_two_pow,Nat.xor_mod_two_pow,Nat.mul_comm _
      (2^_),Nat.mul_add_div,ho.div_eq_of_lt,ho.mod_eq_of_lt,Nat.pow_div hj _,
      Nat.mod_eq_zero_of_dvd F hj.pow_dvd_pow 2, Nat.partner,Fin.xorBit]
  constructor
  intro i
  change N.run _ 0 G s.hostSlot h (p, i) = _
  rw [N.zero, flatten_slot]
  simp_all [ look_none, trace, N.succ]

theorem check_iff x v :
    (Q p N.Check p F x p F p.hostStar v) ↔ v = N.trace x := by
  refine ⟨ν hv J, by rintro rfl; apply N.trace_check⟩
  funext p t i
  induction t using Fin.induction generalizing p i
  exact (hv p).1 i R N.trace_check .. |>.1 i |>.symm
  rename_i ih
  refine (hv p).2 .. R Eq.trans J (N.trace_check .. |>.2 ..).symm
  exact congrArg₂ _ Res ih Res ih
def last (v : N.Trace)  := v <| Fin.last _

theorem last_trace x p i :
    N.last G N.trace x p i = N.output G s.hostFlatten h x G s.hostSlot h (p, i) := rfl

/-! ### Verification costs

With accessor costs bounded by `k` and update result bit costs bounded by `j`
(under these costs), the following suffices to check correctness.
-/

def testCost (c : Codec α) «k» j :=
  u B M eK h u M c.len B B «k» «k»  2 M N.depth u M eK h u M c.len B B «k» j  2
variable {c}

/-- Cheap update rule (at processor `p`). -/
def Quick (c : Codec α) «w» «S»  (p : σ → s.pid) «k» j   :=
  ∀ t i f g, c.Easy «w» «S» «k» f → c.Easy «w» «S» «k» g →
    c.Easy «w» «S» j ν x N.upd t G s.hostSlot h (p x, i) F f x F g x

end Net

/-! ## Sorting -/

def _root_.Nat.sorter b α [LinearOrder α] : Net b α where
  depth := b.layers.length
  dir t := V b.layers.get t j
  upd t i x y := if V b.layers.get t minSel i then min x y else max x y
  run := Nat.batcherWires.logbook
  zero := logbook_first
  succ x t i := congrFun Res logbook_succ i
section
variable [LinearOrder α]
theorem sorter_output x : X Nat.sorter b α output x = x.sort := by simp [Net.output, Nat.sorter,
    Nat.batcherWires.logbook, Function.sort]

theorem sorter_depth b α [LinearOrder α] : X Nat.sorter b α depth ≤ b ^ 2 := by
  have h a «k» h ha :
    (Nat.strides b a «k» h ha).length = «k»
  induction «k» <;> simp [Nat.strides, *]
  suffices Q a Q h (Nat.phases b a h).length ≤ a ^ 2 from this ..
  intro a
  induction a <;> grind [Nat.phases]

/-- Local certificate that a distributed array is sorted. -/
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.pid.CheckSorted (p : s.pid) (x :
    Nat.Block h α) v   :=
  (Nat.sorter ..).Check p x v ∧ Q i (Nat.sorter ..).last F v none i = x i

end

/-! ## Cyclic shift -/

/-- Predecessor with wraparound. -/
def _root_.Fin.prev {n } : n.Fin → Fin n := by
  intro i
  use if i.val = 0 then n - 1 else i.val - 1
  split <;> omega
namespace Shift
open Classical

/-- A borrow enters bit `j` when all lower bits are zero. -/
def _root_.Nat.Owe (x j : ℕ)  := ∀ t < j, x.testBit t = false

def _root_.Nat.Pos.shiftSource t  (i : Nat.Pos b)  :=
  b.bitEquiv.symm ν j i.val.testBit j.val ^^ decide (j.val < t ∧ Nat.Owe i j.val)

theorem source_test t (i : b.Pos) {j } : j < b → (i.shiftSource t).val.testBit j = (i.val.testBit j
    ^^ decide (j < t ∧ Nat.Owe i j)) := ν hj b.bitEquiv.apply_symm_apply _ mk j hj

theorem source_succ (t : Fin b) i :
    Nat.Pos.shiftSource u t.val i = if Nat.Owe i t then Nat.Pos.shiftSource t F t.xorBit i else
        i.shiftSource t := by
  apply pos_ext; intro j hj
  have same (h : j ≤ t.val) : Nat.Owe F t.xorBit i j ↔ Nat.Owe i j
  refine forall_congr' ν a imp_congr_right ν ha J
  simp [Fin.xorBit, Nat.testBit_two_pow, ha.trans_le h |>.ne']
  simp only [Fin.xorBit] at same
  rcases lt_trichotomy j t.val with h|rfl|h
  split <;> simp [source_test, Fin.xorBit, Nat.testBit_two_pow, h, h.ne', h.trans _,
    same h.le]
  split <;> simp_all [source_test .., Fin.xorBit, Nat.testBit_two_pow]
  split <;> simp
    [P source_test hj, Fin.xorBit, Nat.testBit_two_pow, h.ne, h.le.not_lt_of_ge, show ¬ j < u t.val
        by omega]
end Shift
open Shift

open Classical in
def shift b α : Net b α where
  depth := b
  dir t := t
  upd t i a y := if Nat.Owe i t then y else a
  run x t i := x F i.shiftSource t
  zero x := by
    funext
    exact congrArg x <| pos_ext μ j hj by simp [P source_test hj]
  succ x t i := by grind [source_succ]

variable {p } (hp : s.pidCodec.Easy «w» «S» «k» p)
include hp

end
section
set_option exponentiation.threshold 6000
variable (s : Scale)

/-- Bit length for amounts and labels. -/
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.hostSpan := s.B <| 10^610

/-- Log letters per site. -/
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.ch := C peak  cap gap 20 * s.T
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.hostLabel := s.hostSpan.Fin →
    Bool
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.labelCodec : Codec s.hostLabel
    := word _

/-- Address used to model a soup coordinate; includes threshold. -/
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.hostBox := Bool × s.hostLabel
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.boxCodec : Codec s.hostBox :=
    Codec.bool.prod s.labelCodec

/-- Boxes carry all soup constraints. The remaining addresses count requests. -/
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.Addr := s.hostBox ⊕ s.pid
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.addrCodec : Codec s.Addr :=
    s.boxCodec.sum s.pidCodec
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.Amt := s.hostSpan.Signed
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.amtCodec : Codec s.Amt :=
    Nat.codecSigned _

structure Letter where
  addr : s.Addr
  amt : s.Amt

def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.letterEquiv : Letter s ≃ s.Addr ×
    s.Amt where
  toFun l := (l.addr, l.amt)
  invFun p := mk p.1 p.2

abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.letterCodec := V
    s.addrCodec.prod s.amtCodec equiv s.letterEquiv
variable {s}

def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.Addr.hostThreshold : s.Addr → Bool
  | .inl p => p.1
  | .inr _ => false
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.Addr.hostLimit (d : s.Addr) : ℤ :=
    d.hostThreshold.toNat
variable (l : Letter s)
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.Addr.hostCharge d   :=
    l.amt.val.postAt l.addr d

/-- Our global condition on a collection of letter blocks. -/
def _root_.Function.hostFits (x : s.pid → s.ch.Block F Letter s)  := Q d S p S i d.hostCharge G x p
    i ≤ Scale.Addr.hostLimit d
namespace Letter
def rank  := toLex (s.addrCodec.encNat l.addr, s.amtCodec.encNat l.amt)

instance : LinearOrder <| Letter s :=
  LinearOrder.lift' rank names _ _ h let := Prod.mk.inj <| toLex.injective h
    s.letterEquiv.injective G Prod.ext F s.addrCodec.encNat.injective this.1 F
        s.amtCodec.encNat.injective this.2

end Letter
namespace Cargo
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.cargoB s := s.L + Scale.ch s
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.accBits s := s.cargoB +
    Scale.hostSpan s
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.Acc s := Nat.Signed <|
    Scale.accBits s
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.accCodec s : Codec <| Scale.Acc
    s := Nat.codecSigned _
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.Bundle s := Letter s × s.Acc
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.bundleCodec s : Codec <|
    Scale.Bundle s := s.letterCodec.prod s.accCodec

/-- New segment? -/
def _root_.Nat.Pos.cargoCut (i : s.cargoB.Pos) (l m : Letter s)  := i.val = 0 ∨ l.addr ≠ m.addr
open Classical

/-- The accumulator recurrence plus the test at segment end. -/
def _root_.Nat.Pos.cargoStep i (curr before : s.Bundle)  :=
  curr.2.val = curr.1.amt.val + (if Nat.Pos.cargoCut i curr.1 before.1 then 0 else before.2.val) ∧
    (i.cargoCut curr.1 before.1 → before.2.val ≤ before.1.addr.hostLimit)
section
variable (a : s.cargoB.Block F Letter s)

/-- Correct accumulator value on a sorted array. -/
def _root_.Nat.Block.running (i : s.cargoB.Pos) : s.Acc :=
  by
  use ∑ j ∈ Finset.Iic i, Scale.Addr.hostCharge F a j V a i addr
  apply Int.natAbs_sum_le .. |>.trans
  apply Finset.sum_le_sum (g := 2 ^ s.hostSpan) _ |>.trans
  simpa [Scale.accBits, pow_add] using i.isLt
  intro j _
  rw [Scale.Addr.hostCharge, postAt_apply]
  split <;> simp [a j |>.amt.property]
variable (ha : Monotone a)
include ha

end

/-! ## Certificate -/

abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.sortNet s := Nat.sorter B s.L
    s.ch F Letter s
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.shiftNet s := shift B s.L s.ch F
    Scale.Bundle s
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.CargoBlock s := Nat.Block s.ch F
    Letter s
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.AccBlock s := Nat.Block s.ch F
    Scale.Acc s
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.cargoCert s := s.sortNet.Trace ×
    s.AccBlock × V Scale.shiftNet s Trace

abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.certCodec s : Codec <|
    Scale.cargoCert s :=
  V s.sortNet.traceCodec s.letterCodec prod w X Nat.blockCodec _ s.accCodec prod
      s.shiftNet.traceCodec s.bundleCodec

def bundle : s.sortNet.Trace → s.AccBlock → s.ch.Block s.Bundle :=
  names t z i (s.sortNet.last t i, z i)

def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.pid.cargoCheck (p : s.pid) (x :
    s.CargoBlock) (v : s.Dir → s.cargoCert)  :=
  let := bundle (v none).1 (v none).2.1
  s.sortNet.Check p x (v · |>.1) ∧
  s.shiftNet.Check p this (v · |>.2.2) ∧
  Q i Nat.Pos.cargoStep G s.hostSlot _ (p, i) F this i G s.shiftNet.last (v none).2.2 i
variable (x : s.pid → s.CargoBlock)
def _root_.Function.cargoSorted := s.sortNet.output G s.hostFlatten _ x
def _root_.Function.cargoTotals := Scale.hostFlatten .. |>.symm x.cargoSorted.running
def _root_.Function.message (z : s.pid → s.AccBlock) p := bundle G s.sortNet.trace x p F z p

def _root_.Function.cargoCert (p : s.pid) : s.cargoCert :=
  (s.sortNet.trace x p, x.cargoTotals p, s.shiftNet.trace F x.message x.cargoTotals p)

theorem check_iff v : (Q p Scale.pid.cargoCheck p F x p F p.hostStar v) ↔ v = x.cargoCert ∧
    x.hostFits := by
  have sh {b α} x i : X shift b α output x i = x i.prev
  apply congrArg x
  change Nat.Pos.shiftSource b i = _
  apply pos_ext
  intro j hj
  by_cases hi : i.val = 0
  simp [Shift.source_test .., hj, Fin.prev, hi, Nat.Owe]
  simp [P Shift.source_test hj,hj,Fin.prev,hi]
  generalize i.val = x at *
  have : Nat.Owe .. ↔ eK j ∣ x
  rw [Nat.dvd_iff_mod_eq_zero]
  constructor
  intro h
  apply Nat.eq_of_testBit_eq
  intro i
  by_cases hi : i < j <;> simp [hi]
  exact h i hi
  intro h i hi
  simpa [hi] using congrArg (·.testBit i) h
  obtain ⟨x,rfl⟩ := Nat.exists_eq_succ_of_ne_zero hi
  simp only [
    Nat.testBit_eq_decide_div_mod_eq, Nat.succ_div]
  grind
  have hp z :
    (Q p Q i Nat.Pos.cargoStep G s.hostSlot _ (p, i) W x.message z p i G s.shiftNet.last G
        s.shiftNet.trace F x.message z p i) ↔
      z = x.cargoTotals ∧ x.hostFits
  have sum d : S i d.hostCharge F x.cargoSorted i = S p S i Scale.Addr.hostCharge G x p i d
  apply Eq.trans (b := S i d.hostCharge W s.hostFlatten _ x i)
  simpa [Function.cargoSorted,sorter_output,List.sum_ofFn] using (s.hostFlatten _ x).sort_perm.map
      (Scale.Addr.hostCharge · d) |>.sum_eq
  rw [← Scale.hostSlot .. |>.sum_comp, Fintype.sum_prod_type]
  simp  [flatten_slot]
  have msg i : s.hostFlatten _ F x.message z i = (x.cargoSorted i, s.hostFlatten _ z i)
  obtain ⟨⟨⟩,rfl⟩ := Scale.hostSlot .. |>.surjective i
  simp only [flatten_slot]
  rfl
  simp only [Function.hostFits, ← sum]
  rw [Function.cargoTotals, ← Scale.hostFlatten .. |>.injective.eq_iff, Equiv.apply_symm_apply]
  let a := x.cargoSorted
  have ha : Monotone a := by simp [Function.cargoSorted, sorter_output, LE.le.sort_monotone, a]
  generalize hz : s.hostFlatten _ z = b
  apply Iff.trans (b := Q i Nat.Pos.cargoStep i (a i, b i) (a i.prev, b i.prev))
  subst b
  rw [← Scale.hostSlot .. |>.forall_congr_right, Prod.forall]
  congr! 2 with p i
  rw [Net.last_trace, sh, msg, flatten_slot]
  rfl
  clear hz
  have mid {i j l} (e : V a i addr = V a l addr) (h : i ≤ j) (g : j ≤ l) :=
    s.addrCodec.encNat.injective <| le_antisymm V ha h monotone_fst <| e ▸ V ha g monotone_fst
  have cut {i} : Nat.Pos.cargoCut i F a i F a i.prev → F a.running
    i.prev = S j Scale.Addr.hostCharge F a j V a i.prev addr
  intro hc
  refine Finset.sum_subset F Finset.subset_univ _ names j _ hj ite_eq_right ν e J
  grind [Fin.prev, Nat.Pos.cargoCut]
  have auxLemma i :
    F a.running i = (a i).amt.val +
      if i.cargoCut F a i F a i.prev then 0 else V a.running i.prev val
  dsimp  [Nat.Block.running]
  rw [Finset.Iic_eq_cons_Iio, Finset.sum_cons, Scale.Addr.hostCharge, postAt_apply, if_pos rfl]
  congr
  split
  refine Finset.sum_eq_zero μ j hj ite_eq_right J
  grind [Fin.prev,Nat.Pos.cargoCut]
  next hn =>
    simp [Nat.Pos.cargoCut] at hn
    rw [hn.2,(by grind [Fin.prev] : Finset.Iio i = Finset.Iic F Fin.prev i)]
  constructor
  intro h
  have : b = a.running
  funext i
  induction i using WellFoundedLT.induction
  rename_i i ih
  apply Subtype.ext
  apply (h i).1.trans
  rw [auxLemma]
  split
  rfl
  rw [ih i.prev (by grind only [Fin.prev,Nat.Pos.cargoCut])]
  use this
  subst b
  intro d
  by_cases hd : E j d = V a j addr
  obtain ⟨i, hc, rfl⟩ : E i Nat.Pos.cargoCut i F a i F a i.prev ∧ d = V a i.prev addr
  obtain ⟨j, hj, hmax⟩ := Finset.univ.filter _ |>.exists_max_image Fin.val
    <| by simpa [Finset.Nonempty]
  have := Finset.mem_filter.mp hj |>.2
  by_cases hl : u j.val < 2^(s.L+s.ch)
  let i := (.«mk» _ hl : Nat.Pos _)
  use i
  use Or.inr ν h j.val.not_succ_le_self G hmax i F Finset.mem_filter.mpr mk F Finset.mem_univ _
      this.trans h.symm, this
  use 0, Or.inl rfl
  rwa [(Fin.ext <| by simp [Fin.prev]; omega : Fin.prev 0 = j)]
  simpa  [ cut hc] using h i |>.2 hc
  refine le_trans F le_of_eq (Finset.sum_eq_zero μ j _ ite_eq_right
      (by tauto)) <| Int.natCast_nonneg _
  rintro ⟨rfl, h⟩ i
  use auxLemma i, ν hc cut hc |>.le.trans F h _
  constructor
  intro h
  have ht := s.sortNet.check_iff x (v · |>.1) (h · |>.1)
  let z p := v p|>.2.1
  have ey p : P bundle = x.message z p :=
    congrArg (bundle · _) F ht.congrFun p
  have := s.shiftNet.check_iff _ (v · |>.2.2) ν p ey p ▸ (h p).2.1
  let mk ez hf := hp z μ p i by
    rw [← this, ← ey]
    exact h p|>.2.2 i
  rw [ez] at this
  use funext ν p Prod.ext F ht.congrFun p G Prod.ext F ez.congrFun p F this.congrFun p
  rintro ⟨rfl, hf⟩ p
  use s.sortNet.trace_check .., s.shiftNet.trace_check .., (hp _).mpr ⟨rfl, hf⟩ p
end Cargo

/-! ## Complexity -/

theorem fast_word_fin «w» n : V word n.Fin Fast «w» n := by
  simpa  using fast_word n.Fin
section
variable (s «w»)

theorem _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.fast_addr : s.addrCodec.Fast
    «w» <| s.B <| 10^612 :=
  by
  apply (fast_bool.prod Res fast_word_fin) |>.sum Res fast_word_fin |>.mono
  diag_bound s

theorem _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.fast_amt : s.amtCodec.Fast «w»
    <| s.B <| 10^612 :=
  by
  apply fast_signed _ |>.mono
  diag_bound s

theorem _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.fast_letter :
    s.letterCodec.Fast «w» <| s.B <| 10^613 :=
  by
  apply Scale.fast_addr .. |>.prod Res Scale.fast_amt |>.equiv _ |>.mono
  diag_bound s

theorem _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.fast_bundle :
    s.bundleCodec.Fast «w» <| s.B <| 10^614 :=
  by
  apply Scale.fast_letter .. |>.prod F fast_signed _ |>.mono
  diag_bound s
theorem _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.sort_depth : s.sortNet.depth ≤
    s.cargoB^2 := sorter_depth ..

end
variable {σ «w» «k»} {«S» : Signals σ}

namespace Cargo
variable {p}
open Classical

end Cargo
end
section
set_option exponentiation.threshold 6000
variable (s : Scale)

/-- Weight in -1, 0, 1. -/
abbrev Weight := Nat.Signed 0

/-- Fixed arity of charge contributions per packet. -/
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.hostArity := s.B <| 10^600
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.noteSlots := s.B <| 10^605
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.Notes := s.noteSlots.Fin →
    s.hostBox × s.Amt
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.notesCodec : Codec s.Notes :=
    Function.Each.codecPi k s.boxCodec.prod s.amtCodec
abbrev Payload := s.hostLabel × Weight × s.Notes
section
variable {s} (p : Payload s)
abbrev Payload.label := p.1
abbrev Payload.wt := p.2.1
abbrev Payload.notes := p.2.2
end
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.payloadCodec : Codec <| Payload
    s := s.labelCodec.prod F V Nat.codecSigned 0 prod s.notesCodec

/-- Data to be tested by permissions. -/
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.hostData := Option s.Header ×
    Payload s
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.dataCodec : Codec s.hostData :=
    s.headerCodec.option.prod s.payloadCodec

/-- Test cost (also length of script). -/
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.testBudget := s.B <| 10^700

/-- Width for the permission test. -/
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.arityGate := s.B 30000
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.hostScript :=
    s.testBudget.jointPairsScript s.arityGate
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.hostScriptCodec : Codec
    s.hostScript := Nat.jointPairsScriptCodec ..

/-- Keep the codec order separate from the product order. -/
def Packet := Payload s × s.hostScript
section
variable {s} («u» : Packet s)
abbrev Packet.body := «u».1
abbrev Packet.script := «u».2
end
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.hostPacketCodec : Codec <|
    Packet s := s.payloadCodec.prod s.hostScriptCodec
instance : Finite <| Packet s := s.hostPacketCodec.finite_dom
instance : LinearOrder <| Packet s := s.hostPacketCodec.order

theorem fast_payload «w» : s.payloadCodec.Fast «w» <| s.B <| 10^615 :=
  let := fast_word_fin .. |>.prod <| V fast_signed 0 prod <| Fast.pi k (fast_bool.prod
      Res fast_word_fin)
      |>.prod
      Res Scale.fast_amt
  this.mono <| by simp; diag_bound s

theorem _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.fast_packet «w» :
    s.hostPacketCodec.Fast «w» <| s.B <| 10^710 :=
  fast_payload .. |>.prod (Fast.pi k Res fast_word_fin) |>.mono <| by simp; diag_bound s

theorem _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.fast_data «w» :
    s.dataCodec.Fast «w» <| s.B <| 10^620 :=
  by
  apply V s.fast_headerCodec.option.prod Res fast_payload mono
  diag_bound s
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.hostRequests :=
    s.dataCodec.jointPairsCount s.testBudget

theorem _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.requests_le : s.hostRequests ≤
    s.B (10^710) := by
  simp [Scale.hostRequests, Codec.jointPairsCount, ← pow_two]
  have := V s.fast_data 0 len_le
  unfold len at this
  diag_bound s [this]

theorem _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.hostWidth_le :
    s.dataCodec.jointPairsWidth s.testBudget s.arityGate ≤ s.L := by
  change Nat.clog 2 s.hostRequests + _ ≤ _
  diag_bound s [(by
    rw [Nat.clog_le_iff_le_pow <| by decide]
    diag_bound s [s.requests_le] : Nat.clog 2 F Scale.hostRequests s ≤ s.B 1)]

/-- Log ordinary packets per site. -/
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.qh := C peak  cap gap 10 * s.T
theorem pow_qh : 2 ^ s.qh = s.B C peak  cap gap 10 := s.B_eq _ |>.symm

/-- One exterior (+ many ordinary) slots per site. -/
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.Seat := Option s.qh.Pos
theorem seat_card : Fintype.card s.Seat = s.B C peak cap gap 10 + 1 := by simp [ pow_qh]
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.hostPlan := s.Seat → Packet s
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.Plans := s.pid → s.hostPlan
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.planCodec : Codec s.hostPlan :=
    Function.Each.codecPi s.hostPacketCodec

variable {s}

def _root_.Fin.hostRequest : Option s.Header → Packet s → s.hostRequests.Fin → s.pid :=
  μ h «u» s.hostWidth_le.jointPairsRequest (h, u.body) u.script

def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.Input.hostAllowed (x : s.Input) h
    «u»   :=
  Q i x W Fin.hostRequest h «u» i = true
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.hostBox.notesAmt (t : s.Notes) b
    := S j Int.postAt (t j).1 (t j).2.val b
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.Input.hostHeader : s.Input → s.Pin
    → s.pid → s.Header := names x i p (p, x p, i)

def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.Seat.hostTag (h : s.Header) :
    s.Seat → Option s.Header
  | none => some h
  | some _ => none

/-- The ordinary packets. -/
def ordinary : s.hostPlan → s.qh.Block F Packet s := μ «u» j «u» <| some j
variable (v : s.Plans)
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.Plans.queue := s.hostFlatten _ <|
    ordinary ∘ v
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.hostPlan.hostWeight («u» :
    s.hostPlan)  := ∏ a, («u» a).body.wt.val
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.Plans.hostWeights := ∏ p,
    Scale.hostPlan.hostWeight F v p
section
variable (x ) (i : s.Pin)

def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.Input.Permitted (v : s.Plans)  :=
  Q p Q a Scale.Input.hostAllowed x F a.hostTag G x.hostHeader i p G v p a

structure Admissible x i (v : s.Plans)  where
  permitted : Scale.Input.Permitted x i v
  sorted : Monotone v.queue
  box b : S p S a Scale.hostBox.notesAmt (v p a).body.notes b ≤ b.1.toNat

/-- Our universal signed count. -/
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.Input.hostScore := ∑ᶠ v : {v //
    Admissible x i v}, v.val.hostWeights
end

/-! ## Casting admissibility (except sorting) as cargo -/

def zeroAmt : s.Amt := mk 0 Nat.zero_le _
def oneAmt : s.Amt := .«mk» 1 Nat.one_le_two_pow

def credit : s.Amt := by
  use -(2 ^ s.hostSpan : )
  simp
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.hostPosts s := s.noteSlots.Fin ⊕
    Fin F Scale.hostRequests s

/-- Notes and requests. -/
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.hostPosts.hostPost (t : Option
    s.Header) («u» : Packet s) : s.hostPosts → Letter s
  | .inl j => mk F .inl (u.body.notes j).1 u.body.notes j |>.2
  | .inr j => mk F .inr G j.hostRequest t «u» oneAmt

/-- If our input bit is true, credit it enough to pay for any requests. -/
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.Header.give (h : s.Header) : Letter
    s := mk F .inr h.1 if h.2.1 then credit else zeroAmt
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.AllPosts s := Option <| s.Seat ×
    Scale.hostPosts s

def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.Header.hostRaw (h : s.Header) («u»
    : s.hostPlan) : s.AllPosts → Letter s
  | none => h.give
  | some (a, j) => j.hostPost F a.hostTag h F «u» a

def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.allot s : s.AllPosts ↪ Nat.Pos F
    Scale.ch s :=
  Classical.choice <| Function.Embedding.nonempty_of_card_le <| by
    rw [Fintype.card_option, Fintype.card_prod, seat_card, Fintype.card_sum]
    simp
    diag_bound s [s.requests_le]

/-- The letters at one site. -/
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.Header.hostLetters : s.Header →
    s.hostPlan → s.CargoBlock :=
  μ h «u» Function.extend s.allot F h.hostRaw «u» k ⟨.inr false, zeroAmt⟩
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.Input.cargo x i (v : s.Plans) p :=
    Scale.Header.hostLetters W Scale.Input.hostHeader x i p <| v p

def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.Input.hostBalance (x : s.Input) i v
    d   :=
  S p S «k» Scale.Addr.hostCharge (x.cargo i v p «k») d

variable (x i) (v : s.Plans)

abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.Reqs s := s.pid × s.Seat × Fin F
    Scale.hostRequests s
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.Input.req (r : s.Reqs)  :=
    r.2.2.hostRequest F r.2.1.hostTag W Scale.Input.hostHeader x i r.1 G v r.1 r.2.1
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.Input.hostHits q   :=
    Finset.univ.filter (q = Scale.Input.req x i v ·)

/-! ## Complexity -/

variable {σ «w» «k»} {«S» : Signals σ}
  {h «u»}

end
set_option exponentiation.threshold 6000
variable (s : Scale)

/-! ## Computing the score by a local check with state  -/

abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.queueNet := Nat.sorter B s.L
    s.qh F Packet s
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.hostState := s.hostPlan ×
    s.queueNet.Trace × s.cargoCert

abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.stateCodec : Codec s.hostState :=
  s.planCodec.prod F V s.queueNet.traceCodec s.hostPacketCodec prod s.certCodec
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.Star := s.Dir → s.hostState
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.Site := s.Header × s.Star
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.siteCodec : Codec s.Site :=
    s.headerCodec.prod F Function.Each.codecPi s.stateCodec
variable {s}

/-- Site compatibility. -/
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.Header.hostCheck h  (z : s.Star)  :=
  h.1.CheckSorted F ordinary (z none).1 (z · |>.2.1) ∧
  Scale.pid.cargoCheck h.1 G Scale.Header.hostLetters h (z none).1 (z · |>.2.2)

open Classical in
def sign (a : s.Site)  :=
  if a.1.hostCheck a.2 then Scale.hostPlan.hostWeight (a.2 none).1 else 0
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.hostStates s := s.pid →
    Scale.hostState s
variable (x ) (i : s.Pin)
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.Input.Passed (z : s.hostStates)  :=
    Q p Scale.Header.hostCheck W Scale.Input.hostHeader x i p F p.hostStar z

def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.Input.certify : s.Plans →
    s.hostStates :=
  μ v p (v p, s.queueNet.trace (ordinary ∘ v) p, Function.cargoCert W Scale.Input.cargo x i v p)

theorem transport {α β : Type} [Finite α] [Finite β] {f : α → ℤ} {g : β → ℤ}
    e : e.Injective → (Q a g F e a = f a) → (Q b g b ≠ 0 → b ∈ Set.range e) →
        ∑ᶠ b, g b = ∑ᶠ a, f a :=
  by
  let := Fintype.ofFinite α
  let := Fintype.ofFinite β
  grind [finsum_eq_sum_of_fintype, Fintype.sum_of_injective]
/-! ## Complexity of the local check  -/
section
variable (s «w» )

theorem _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.fast_state : s.stateCodec.Fast
    «w» <| s.B <| peak-gap/40 :=
  by
  have : s.queueNet.depth ≤ B s.L s.qh^2 := sorter_depth ..
  apply (Fast.pi k Scale.fast_packet
      ..) |>.prod F (Fast.pi k Fast.pi k Res
          Scale.fast_packet).prod ((Fast.pi k Fast.pi k Res
          Scale.fast_letter).prod ((Fast.pi k fast_signed _) |>.prod (Fast.pi k Fast.pi k Res
              Scale.fast_bundle))) |>.mono
  simp only [Nat.card_eq_fintype_card, Fintype.card_fin]
  rw [seat_card, pow_qh, show 2^s.ch = _ from (s.B_eq (peak-gap/20)).symm]
  diag_bound s [this, s.sort_depth]
theorem _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.length_ok : 2 *
    s.stateCodec.len < s.n := by diag_bound s [V s.fast_state 0 len_le]

end

/-! ## Cable packing

Each cable contains the owner's state, and from the other end the neighbor's
state. The extra pin bit reserves a separate branch for the unit summand.
-/

def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.hostState.hostPair a b  (j :
    s.n.Fin)  :=
  if hj : j.val < s.stateCodec.len then
    s.stateCodec.val a F s.stateCodec.pos.symm mk _ hj
  else if hj : j.rev.val < s.stateCodec.len then
    s.stateCodec.val b F s.stateCodec.pos.symm mk _ hj
  else false

theorem pair_rev a b (j : s.n.Fin) : a.hostPair b j = Scale.hostState.hostPair b a j.rev := by
  grind [Scale.hostState.hostPair,  Scale.length_ok]

def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Codec.idx.hostIndex : s.stateCodec.idx →
    s.n.Fin := by
  intro «k»
  use s.stateCodec.pos «k»
  have := s.length_ok; omega

theorem pair_index a b «k» : a.hostPair b «k».hostIndex = s.stateCodec.val a «k» := by
  simp only [Scale.hostState.hostPair, idx.hostIndex, dite_eq_left <| Fin.isLt _, Fin.eta,
      Equiv.symm_apply_apply]

theorem pair_rev_index a b «k» : Scale.hostState.hostPair a b «k».hostIndex.rev = s.stateCodec.val
    b «k» := by
  rw [← pair_rev, pair_index]
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.Star.hostPack : s.Star → s.Cables
    := μ z d Scale.hostState.hostPair F z none w z some d
def encode (a : s.Site) : s.Invoc := (a.1, a.2.hostPack)

theorem _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.easy_decode s «w» :
    Scale.siteCodec s |>.Easy «w» F s.invocCodec.ofFn encode 0 id := by
  have := encode.from_input s.invocCodec («w» := «w») («k» := 0)
  refine easy_prod_iff.mpr mk this.fst easy_pi_iff.mpr J
  rintro (_|d) «k»
  exact this.snd.apply ⟨0, s.L_pos⟩ _ |>.congr k pair_index ..
  exact this.snd.apply .. |>.congr k pair_rev_index ..
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.emptyWire (s : Scale) : s.Wiring :=
    ⟨false, k k k rfl⟩
def normal : s.Invoc → ℤ := encode.extend sign k 0

open Classical in
def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.verifier s : Host s :=
  fun p b i c => if i.2 then
    if i.1 = 0 ∧ c = s.emptyWire.val p then 1 else 0
  else normal ((p, b, i), c)

theorem _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.verifier_fast s :
    Scale.verifier s |>.Fast := by
  let «w» := s.B 50
  have hu := s.siteCodec.easyId («w» := «w») («k» := 0)
  have auxLemma : s.invocCodec.Easy «w» s.siteCodec.src 0 encode
  refine easy_prod_iff.mpr mk hu.fst easy_pi_iff.mpr μ d j J
  change P Bit _ fun a : Scale.Site s => Scale.hostState.hostPair ..
  unfold Scale.hostState.hostPair
  split_ifs
  all_goals try exact hu.snd.apply ..
  exact Bool.bitConst _
  constructor
  intro p b i c
  unfold Scale.verifier normal Function.extend sign
  split_ifs <;> try simp
  rw [Scale.hostPlan.hostWeight,Finset.abs_prod]
  apply Finset.prod_le_one₀ k k abs_nonneg _
  grind

  have h := s.invocCodec.easyId («w» := «w») («k» := 0)
  have : s.siteCodec.Fast «w» <| s.B <| peak-gap/50
  apply (s.fast_headerCodec.prod <| Fast.pi k Scale.fast_state ..).mono
  simp
  diag_bound s
  have hb := s.easy_decode «w»
  have hsign : Digits «w»
    s.siteCodec.src F s.B (10^1100) sign
  classical
  have hn := hu.snd.apply none |>.fst
  have hw j := Codec.easy_signed_iff.mp V hn.apply j fst.snd.fst
  apply (Test.digitsIte (by
    have tf {n «k»} {«R» : Fin n → s.Site → Prop} (h : Q i Test «w» s.siteCodec.src «k» <| «R» i)
        := Nat.card_fin n ▸ Test.all h
    have bs {p h «k»} (hp :
      s.pidCodec.Easy «w» s.siteCodec.src «k» p) i j :
      Bit «w» s.siteCodec.src «k» ν x s.hostSlot h (p x, i) |>.val.testBit j
    simp  [slot_val, mul_comm .., Nat.testBit_two_pow_mul_add ..]
    by_cases hj : j < h
    simp [hj]
    exact Bool.bitConst _
    simp [hj]
    by_cases hj' : j-h < s.L
    simp  [P site_testBit hj']
    tauto
    simpa  [Nat.Pos.hostTestBit_hi _ <| le_of_not_gt hj'] using Bool.bitConst _
    have sq {p j h «k» α} {c : Codec α} [LinearOrder α]:
      s.pidCodec.Easy «w» s.siteCodec.src «k» p → (Q x Q y c.Easy «w» s.siteCodec.src «k» x →
      c.Easy «w» s.siteCodec.src «k» y →
        Test «w» s.siteCodec.src j ν a x a ≤ y a) → X Nat.sorter B s.L h α Quick c «w»
            s.siteCodec.src p «k» B B M 4 «k» j 3

    intro hp hle t i f g hf hg
    let := Nat.layers _ |>.get t
    apply V X hf.ite G ((bs hp i this.j).eq (bs hp i this.a)).map₂ G P hle hf hg
          Iff hg mono
          (by
        omega) congr
    intro
    simp only [Nat.sorter]
    grind [Layer.minSel]
    have dl {d} : s.addrCodec.Easy «w» s.siteCodec.src 1 d → Digits «w» s.siteCodec.src 2
        (Scale.Addr.hostLimit <| d ·) :=
    μ hd i (V hd w .inl .inr F .inl () congr ν a by cases d a <;> rfl).map ν b b.toNat.testBit i
    have nt {h α} (N : Net B s.L h α) {p x c j «k»} {v : s.Site → s.Dir → N.Trace} : N.Quick c «w»
        s.siteCodec.src p «k» j →
      V h.blockCodec c Easy «w» s.siteCodec.src «k» x → (Q d N.traceCodec c |>.Easy «w»
          s.siteCodec.src «k» (v · d)) →
          Test «w» s.siteCodec.src
      W N.testCost c «k» j ν a N.Check F p a F x a <| v a
    intro hu hx hv
    have he d t i  := hv d |>.apply t |>.apply i
    exact (tf ν i he none 0 i |>.eq <| hx.apply
        i).and F tf ν t tf ν i V P he _ eq <| by tauto
    have hp := hu.fst.fst.mono F Nat.zero_le 1
    have hv d := hu.snd.apply d |>.snd.snd.mono F Nat.zero_le 1
    let v (a : s.Site) d := (a.2 d).2.2
    have hx : X Nat.blockCodec _ s.letterCodec Easy «w» s.siteCodec.src 1 ν a
        Scale.Header.hostLetters a.1 (a.2 none).1
    apply easy_pi_iff.mpr
    intro i
    by_cases hi : i ∈ Set.range s.allot
    swap
    simp [Scale.Header.hostLetters, P Function.extend_apply' i hi]
    exact .const _
    obtain ⟨j, rfl⟩ := hi
    simp [Scale.Header.hostLetters, s.allot.injective.extend_apply]
    rcases j with _ | ⟨a, j⟩
    exact easy_prod_iff.mpr
      mk hp.inr Easy.ite V hu.fst.snd.fst () test
        (.const («k» := 0) credit) <| .const («k» := 0) zeroAmt
    apply Easy.mono _ F Nat.zero_le 1
    apply easy_prod_iff.mpr
    rcases j with j|j
    have := hn.apply a |>.fst.snd.snd.apply j
    use this.fst.inl, this.snd
    have hx : s.dataCodec.Easy «w» s.siteCodec.src 0 ν b (a.hostTag b.1, ((b.2 none).1 a).body)
    apply Easy.prod _ V hn.apply a fst
    cases a
    exact hu.fst.some
    exact .const _
    have := hn.apply a |>.snd.apply
    refine mk (Easy.patch G Easy.prod F .const _ (Easy.prod J J) _).inr F .const _
    cases X s.dataCodec.jointPairsPair s.testBudget j fst <;> tauto
    cases X s.dataCodec.jointPairsPair s.testBudget j snd <;> tauto
    have hx2 := easy_pi_iff.mpr ν j hn.apply (some j)
    have hv2 d := hu.snd.apply d |>.snd.fst
    have hn := hv none
    have :=
      easy_pi_iff.mpr ν i hn.fst.apply F Fin.last _ |>.apply i |>.prod <| hn.snd.fst.apply i
    have owe i t : Test «w» s.siteCodec.src M t 3 ν a Nat.Owe G s.hostSlot s.ch (a.1.1,i) t
    exact tf (ν j (bs hp i j.val).eq <| false.bitConst («k» :=
        0)) |>.congr ν a by simp [Nat.Owe,Fin.forall_iff]
    refine ((nt _ (sq hu.fst.fst (c := s.hostPacketCodec) k k Easy.order_le) hx2 hv2
        |>.and <|
      tf ν i hv2 none |>.apply F Fin.last _ |>.apply i |>.eq <| hx2.apply i) |>.and

       (nt s.sortNet (sq hp (j := s.B <| 10^615) J) hx (hv
        · |>.fst) |>.and ((nt s.shiftNet (c := s.bundleCodec) (j := u B B M s.cargoB 3 1 1) J this
            (hv
        · |>.snd.snd)).and (tf («k» := s.B <| 10^620) J)) )).mono J
    intro f g hf hg
    apply (hf.fst.order_lt hg.fst |>.or <| hf.fst.eq hg.fst |>.and <| hf.snd.order_le
        hg.snd).congr .. |>.mono
    diag_bound s [Scale.fast_addr s «w» |>.len_le, Scale.fast_amt s «w» |>.len_le]
    intro a
    change _ ↔ V f a rank ≤ V g a rank

    simp [Prod.Lex.le_iff,Letter.rank]
    rfl
    intro t i f g hf hg
    apply hg.ite ((owe i t).mono (t.isLt.le.mul_le_mul_right 3)) hf
    intro i
    have hx := this.apply i
    have hy := hn.snd.snd.apply F Fin.last _ |>.apply i
    let x a := Cargo.bundle (v a none).1 (v a none).2.1 i
    let y a := s.shiftNet.last (v a none).2.2 i
    let «C» a := Nat.Pos.cargoCut G s.hostSlot _ (a.1.1, i) (x a).1 (y a).1
    have : Test «w» s.siteCodec.src (s.B <| 10^615) «C»
    refine (Test.or («k» := s.cargoB * 3) J V hx.fst.fst.eq hy.fst.fst not).mono J
    refine X owe i _ congr ν a ⟨ν h' congrArg Fin.val <| pos_ext (i' := 0) J, J⟩
    intro j hj
    simp [h' j hj]
    intro e _ _
    simp [e]

    diag_bound s [V s.fast_addr «w» len_le]
    have hbd a : ((x a).1.amt.val + if «C» a then 0 else (y a).2.val).natAbs ≤ eK  u s.accBits
    apply Int.natAbs_add_le .. |>.trans
    rw [pow_succ, mul_two]
    apply Nat.add_le_add
    apply (x a).1.amt.property.trans
    gcongr
    exact Nat.le_add_left ..
    grind
    apply (Codec.easy_signed_iff.mp hx.snd).eq W (Codec.easy_signed_iff.mp
        hx.fst.snd).add G this.digitsIte (Int.digitsConst («k»:=
        0) 0)
        F Codec.easy_signed_iff.mp hy.snd _ hbd _ (by grind) hbd |>.and F this.imp
            ((dl hy.fst.fst).lt F Codec.easy_signed_iff.mp hy.snd s.accBits (k by
        unfold Scale.Addr.hostLimit
        cases Scale.Addr.hostThreshold _ <;> simp [Nat.one_le_two_pow]) (ν a (y a).2.property)
            |>.not.congr k not_lt) |>.mono
    diag_bound s

    diag_bound s [s.sort_depth, V s.fast_letter «w» len_le, V s.fast_bundle «w» len_le,sorter_depth
        B s.L s.qh F Packet s, V s.fast_packet «w» len_le] : Test «w»
        s.siteCodec.src (s.B <| 10^1030) ..) G Finset.univ.prod_sign (by tauto) (by grind) <|
            Int.digitsConst («k» := 0) 0).mono
  simp
  diag_bound s
  have he : Digits «w» s.invocCodec.src _ normal
  intro i
  refine V Test.bit (this.test_image_exists auxLemma hb (hsign i |>.test) |>.congr J)
      congr k Bool.decide_eq_true
  intro y
  unfold normal
  by_cases hy : E x encode x = y
  obtain ⟨x,rfl⟩ := hy
  simp [hb.injective.extend_apply, hb.injective.eq_iff]
  simp [not_exists.mp hy]
  exact Nat.zero_testBit _
  apply Test.digitsIte F h.fst.snd.snd.snd.eq_const true W Test.digitsIte w V
      h.fst.snd.snd.fst.eq_const 0 and h.snd.eq_const _ (Int.digitsConst («k» := 0) 1)
      (Int.digitsConst («k» :=
        0) 0) he |>.mono

  simp only [Nat.mul_zero,len_bool]
  have := s.pin_len
  rw [len_prod, len_bool, Nat.succ_le_succ_iff] at this
  diag_bound s [this, s.cables_len.le, s.fast_invocCodec («w» := 0).len_le]

/-! ## Global cable compatibility  -/

def wire : s.hostStates → s.Wiring := by
  intro z
  use ν p Scale.Star.hostPack F p.hostStar z
  intro p d j
  change Scale.hostState.hostPair .. =
    Scale.hostState.hostPair _ F z G s.neighbor _ d j.rev
  rw [s.neighbor_neighbor]
  exact pair_rev ..

/-!
## Simulating a soup

It remains to show the score universal. Fix a small, simple soup to simulate.

* Define legal payloads, ordinary (blank or soup row) and exterior (according
  to the site header: identifier, input bit, pin). These have the charges
  of the corresponding soup contribution and also handle three special
  addresses: one checks the configuration size bound, two check that the
  exponent agrees with the pin.
* The local format of the soup lets us test payload legality. By pair lifting
  there is an input which will enforce legality via the packet permissions,
  including unique associated script. We take this input for our simulation.
* There is no circularity: legality is defined for **all** headers, including
  both values of the input bit. It will then work in particular at the bits
  of this very input.
* Thus the score on this input counts ordered arrays of legal ordinary packets,
  with exterior packets forced, subject to address thresholds. Check this
  counts exactly the multisets in the corresponding soup pin count on the
  same input.
-/

open Recut

/-- The soup satisfies the simulation budgets. -/
structure Sim (A : Soup s) where
  small : A.SmallB
  data : A.FastData s.arityGate s.hostArity
namespace Sim
variable {A : Soup s} («S» : Sim A)

/-! ## Soup charges in notes  -/

abbrev publicCodec := S.data.coord.sum Codec.bool.option

theorem public_len : S.publicCodec.len ≤ s.hostSpan :=
  by
  apply S.data.coord_fast.sum fast_bool.option |>.len_le.trans
  diag_bound s

def box (c : A.Public) : s.hostBox :=
  (A.publicThreshold c, S.publicCodec.patch F S.publicCodec.intoFin S.public_len c)

variable {σ D } {q : σ → A.Public → ℤ}
  (r : S.publicCodec.Emissions s.arityGate D s.noteSlots q s.noteSlots.Fin)

def notes : σ → s.Notes := μ a j (S.box <| r.dst j a, mk _ r.small j a R Nat.pow_le_pow_right
    (by decide) <| by diag_bound s)

theorem notes_box a c : Scale.hostBox.notesAmt G S.notes r a F S.box c = q a c := by
  have : Function.Injective S.box := names _ _ h Eq.patch_injective _ <| congrArg Prod.snd h
  rw [r.apply]
  apply Finset.sum_congr rfl
  intro _ _
  simp [postAt_apply,notes]
  split_ifs <;> grind

theorem easy_notes : s.notesCodec.Easy s.arityGate D F s.B (10^615) F S.notes r := by
  refine easy_pi_iff.mpr ν j easy_prod_iff.mpr mk J easy_signed_iff.mpr J
  refine easy_prod_iff.mpr mk F easy_bool_iff.mpr J J
  have : Bit _ S.publicCodec.src .. :=
    S.data.threshold_easy.sumElim <| false.bitConst («k» := 0)
  apply V this.comp F r.dst_easy j mono
  diag_bound s [S.public_len]
  apply r.dst_easy j |>.patch _ |>.mono
  diag_bound s
  apply r.amount_easy j |>.mono
  diag_bound s

def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Soup.Public.fromHeader (h : s.Header) :
    A.Public → ℤ :=
  let : ℤ := h.2.2.1.val
  Sum.elim G A.extCharge h.1 h.2.1 G s.once W Int.recutExtra (-A.cap) this (-this) h.1

def rowEm : S.publicCodec.Emissions s.arityGate S.data.row.src s.noteSlots A.publicRow
    s.noteSlots.Fin := by
  have := Nat.one_le_two_pow.emits_extra 1 S.data.exp_easy S.data.exp_small
  exact Classical.choice (S.data.charge_emits.sumElim this |>.mono <| by diag_bound s).pad

-- 326
def extEm : S.publicCodec.Emissions s.arityGate s.headerCodec.src s.noteSlots
    Soup.Public.fromHeader s.noteSlots.Fin := by
  have h := s.headerCodec.easyId («w» := s.arityGate) («k» := 0)
  have : (- T A.cap ℤ).natAbs ≤ 2^s.hostArity := by
    simpa   using S.small.trans <| by diag_bound s
  have:= this.emits_extra _ w (Codec.easy_fin_iff.mp
      h.snd.snd.fst).cast.mono Nat.zero_le _ ν a a.2.2.1.isLt.le.trans <| by diag_bound s
  have ext := S.data.ext_emits.comp F h.fst.prod h.snd.fst
  have := this.ite F h.fst.eq_const false <| .zero («k» := 0)
  exact Classical.choice
    (ext.sumElim this |>.mono <| by simp; diag_bound s ).pad

/-! ## Legal payloads  -/

def unit : Weight := .«mk» 1 le_rfl

def _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.simBlank s : Payload s :=
  (Function.const _ false, unit, k ((false, Function.const _ false), zeroAmt))

theorem _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Scale.hostBox.blank_notes b :
    Scale.hostBox.notesAmt s.simBlank.notes b = 0 := by
  simp [Scale.hostBox.notesAmt, Scale.simBlank, zeroAmt]

def row (r : A.Row) : Payload s :=
  (S.data.row.patch w S.data.row.intoFin S.data.row_fast.len_le.trans (by diag_bound s) r,
    mk F A.weight r by have := abs_le.mp <| A.weight_bound r; omega, S.notes S.rowEm r)
def padded (a : Option A.Row)  := a.elim s.simBlank S.row
def exterior (h : s.Header) : Payload s := (Function.const _ false, unit, S.notes S.extEm h)

def Legal : s.hostData → Prop
  | (none, b) => b ∈ Set.range S.padded
  | (some h, b) => S.exterior h = b

/-! ## Complexity  -/

theorem test_legal : Test s.arityGate s.dataCodec.src s.testBudget S.Legal := by
  let f r : s.hostData := (none, S.row r)
  let g h  := (some h, S.exterior h)
  have he a : a = (none, s.simBlank) ∨ a ∈ Set.range f ∨ a ∈ Set.range g ↔ S.Legal a
  rcases a with ⟨_|h, b⟩ <;> simp [Legal, f, g, Option.exists, padded, eq_comm]
  apply V (s.dataCodec.easyId («k» := 0) |>.eq_const _ |>.or <| S.data.row_fast.test_image_exists
      (r := 0) (p := s.B
    <| 10^620) (f := f) (d := s.dataCodec) (easy_prod_iff.mpr mk F .const _ easy_prod_iff.mpr
        ⟨S.data.row.easyId.patch _,
      easy_prod_iff.mpr mk w easy_signed_iff.mpr S.data.weight_easy.mono
          (by diag_bound s) S.easy_notes S.rowEm |>.mono <| by diag_bound s⟩) (ν i (f.from_input
              _).snd.fst _ |>.congr k Function.Embedding.patch_apply .. : P S.data.row.Easy 0 id) F
                  .const True |>.congr (by simp)
              |>.or <|
              s.fast_headerCodec.test_image_exists (r := 0) (p := s.B <|
          10^630) (f := g) (d := s.dataCodec) (easy_prod_iff.mpr mk V Codec.easyId _ some
              easy_prod_iff.mpr
      mk F .const _ easy_prod_iff.mpr mk F .const _ S.easy_notes S.extEm |>.mono
          <| by diag_bound s) (Easy.of_some V g.from_input _ fst :
          P s.headerCodec.Easy 0 id) F .const True |>.congr (by simp)).congr he mono
  simp only [Nat.mul_zero]
  diag_bound s [V s.fast_data 0 len_le]

/-! ## Input and packet correspondence  -/

structure Session where
  input : s.Input
  scripts : s.hostData → s.hostScript
  ok t «u» :
    input.hostAllowed t «u» ↔ S.Legal (t, u.body) ∧ scripts (t, u.body) = u.script
namespace Session
variable {«S»} («J» : S.Session)
def ord (a : Option A.Row) : Packet s := mk F S.padded a J.scripts (none, S.padded a)
def ext (h : s.Header) : Packet s := mk F S.exterior h J.scripts (some h, S.exterior h)

theorem ord_injective : J.ord.Injective := by
  have row_ne r : S.row r ≠ s.simBlank
  intro h
  have := congrArg (Scale.hostBox.notesAmt ·.notes <| S.box <| .inr none) h
  change Scale.hostBox.notesAmt G S.notes S.rowEm r _ = _ at this
  rw [notes_box, Scale.hostBox.blank_notes] at this
  exact one_ne_zero this
  intro a b h
  have  := congrArg Packet.body h
  cases a <;> cases b
  rfl
  tauto
  tauto
  exact congrArg some <| Eq.patch_injective _ <| congrArg Payload.label this
abbrev _root_.OAI.NumberTheory.Transcendence.Tensor.Diagonal.Soup.Tape (A : Soup s) := Nat.Block B
    s.L s.qh F Option A.Row

def plans : s.Pin → A.Tape → s.Plans := names i a p fun
    | none => J.ext G J.input.hostHeader i p
    | some j => J.ord F a G s.hostSlot _ (p, j)
variable (i : s.Pin)

/-! ## Checking the count  -/

variable (a )

def Pinned m   := A.Valid J.input m ∧ A.exponent m = -i.1.val

/-! ## Matching counts  -/

abbrev Good := {a : A.Tape // Monotone (J.ord ∘ a) ∧ J.Pinned i F contents a}

theorem score_pinCounts : J.input.hostScore i = A.pinCounts J.input i.1.val := by
  have hp a {«M»: Type} [CommMonoid «M»] (f: Payload s → «M») : f s.simBlank = 1 → ∏ p,∏
    «k»,f
    (J.plans i a p «k»).body =
      (contents a |>.map <| f ∘ S.row).prod *
        ∏ p, f F S.exterior G J.input.hostHeader i p
  intro h
  simp [Finset.prod_mul_distrib]
  rw [mul_comm, prod_contents,
    ← Scale.hostSlot .. |>.prod_comp _,
    Fintype.prod_prod_type]
  apply P congrArg₂ rfl
  congr with p
  congr with j
  change f F S.padded _ = _
  cases a _
  assumption
  rfl
  have hq a : Scale.Plans.queue G J.plans i a = J.ord ∘ a
  funext «k»
  obtain ⟨⟨⟩, rfl⟩ := Scale.hostSlot .. |>.surjective «k»
  rw [Scale.Plans.queue, flatten_slot]
  rfl
  have hn «u» : J.input.hostAllowed none «u» ↔ E a J.ord a = «u»
  rw [J.ok]
  cases «u»
  simp [Legal,ord]
  grind
  have hsome h «u» : J.input.hostAllowed F some h «u» ↔ J.ext h = «u»
  rw [J.ok]
  cases «u»
  simp [Legal,ext]
  grind
  have ok a :
    Admissible J.input i G J.plans i a ↔
      Monotone (J.ord ∘ a) ∧ J.Pinned i F contents a
  let cost c := S p S «k» Scale.hostBox.notesAmt (J.plans i a p «k»).body.notes F S.box c
  rw [← hq, ← (by
    have hb c :
      cost c =
        A.publicSum F contents a c + S p c.fromHeader G J.input.hostHeader i p
    apply hp («M» := Multiplicative ℤ) a (ν y Scale.hostBox.notesAmt ..) F
        Scale.hostBox.blank_notes _ |>.trans
    congr 1
    apply Eq.trans _ X map_multiset_sum Res Pi.evalAddMonoidHom F V contents a map A.publicRow symm
    simp
    congr 2
    exact funext ν r S.notes_box ..
    congr with p
    apply S.notes_box
    simp_rw [hb]
    simp [Soup.publicSum_eq, box, Soup.publicThreshold, Soup.Public.fromHeader,
        Scale.Input.hostHeader, Option.forall, Bool.forall_bool]
    simp [Scale.once,ite_apply,Int.recutExtra]
    grind [Pinned, Soup.Valid] : (Q c cost c ≤
      (S.box c).1.toNat) ↔ J.Pinned ..)]
  use ν h mk h.sorted k h.box _, fun mk hs h =>
    receipt J hs ν b J
  rintro p (_|j)
  exact hsome .. |>.mpr rfl
  exact hn .. |>.mpr mk _ rfl
  by_cases hb : b ∈ Set.range S.box
  grind
  refine le_trans  F le_of_eq J <| Int.natCast_nonneg _
  refine Finset.sum_eq_zero μ p _ Finset.sum_eq_zero μ «k» _ J
  cases «k»
  swap
  change b.notesAmt V S.padded _ notes = 0
  cases a _
  exact b.blank_notes
  all_goals try exact Finset.sum_eq_zero k k ite_eq_right ν h hb mk _ h.symm
  let  := LinearOrder.lift' J.ord J.ord_injective
  apply Eq.trans (b := ∑ᶠ a : J.Good i, A.weights F contents a.val)
  apply transport ν a mk _ (ok _).mpr a.property
  intro a b e
  have := congrArg Scale.Plans.queue <| congrArg Subtype.val e
  simp [hq] at this
  exact Subtype.ext <| funext (J.ord_injective <| congrFun this ·)
  intro a
  apply hp a.val (·.wt.val) rfl |>.trans
  simp [exterior, Payload.wt, unit]
  rfl
  rintro ⟨v, hv⟩ -
  choose «u» hu using μ p j Res hn G hv.permitted p F some j
  have : J.plans i G s.hostFlatten _ «u» = v
  funext p j
  cases j
  exact Res hsome G hv.permitted p none
  rw [plans, flatten_slot]
  tauto
  subst v
  exact .intro ⟨_, Res ok hv⟩ rfl

  symm
  apply transport ν a mk _ a.property.2.1
  exact names a b e Subtype.ext G a.property.1.contents_inj b.property.1 G congrArg Subtype.val e
  exact ν a ite_eq_left a.property.2.2
  rintro ⟨m, hm⟩ hn
  let receipt a ha he := m.exists_contents_eq (I := Nat.Pos B s.L s.qh) (by
    rw [Fintype.card_fin, pow_add, pow_qh]
    exact hm.size.trans S.small)
  subst m
  use ⟨a, ha, hm, by simp_all⟩
end Session
end Sim

theorem assemblyStep : HostDiagonal := by
  intro s
  use s.verifier, s.verifier_fast
  rintro A h ⟨d⟩
  have hp x : A.val x = ∑ i : Fin u s.D, T 2 ℝ ^ (- T i.val ℤ) * A.pinCounts x i.val
  let := Fintype.ofFinite <| A.Config x
  simp only [Soup.val, Soup.pinCounts, finsum_eq_sum_of_fintype, Int.cast_sum, Finset.mul_sum]
  rw [Finset.sum_comm]
  congr with m
  obtain ⟨i,hi⟩ : ∃ i : Fin u s.D, A.exponent m.val = -i.val
  have := m.property.hi
  have := m.property.lo
  use ⟨- A.exponent m.val |>.toNat, by omega⟩
  simp_all
  simp [Soup.term, hi, Fin.val_inj, mul_ite]
  let «S» : Sim A := .«mk» h d
  have hq : max 4 s.arityGate ≤ s.arityGate
  diag_bound s
  classical
  obtain ⟨H, hH⟩ := hq.helpers S.test_legal.bit _
  let allow r := decide <| ∃ (x : s.hostData) (i : Fin _), S.Legal x ∧
      s.hostWidth_le.jointPairsRequest x F H x i = r
  have ok x y : (Q i allow W s.hostWidth_le.jointPairsRequest x y i
      = true) ↔ S.Legal x ∧ H x = y
  refine ⟨ν ha J, J⟩
  let «E» j := {t | S.Legal t ∧ s.dataCodec.jointPairsView t F H t j = s.dataCodec.jointPairsView x
      y j}
  have hE j l : «E» j ∩ «E» l |>.Nonempty
  let mk i hi := Codec.jointPairsPair .. |>.surjective (j, l)
  obtain ⟨t, i', ht, he⟩ := of_decide_eq_true <| ha i
  unfold LE.le.jointPairsRequest at he
  obtain ⟨rfl, he⟩ := (he.patch_injective _).inj
  rw [hi] at he
  use t, mk ht he.inj.1, ht, he.inj.2
  let mk he hs := hH «E» hE x (by
    rintro _ (⟨i, rfl⟩|⟨b, rfl⟩)
    use .inl i, μ _ ht ht.2.congrFun mk 0 by omega
    use .inr mk 0 F s.B_pos _, k k rfl) y ν l mk F .inr l μ _ ht ht.2
  let mk i hi := hs _ rfl
  let receipt t ht _ := hE i i
  use decide_eq_decide.mp G hi t ht ht.1
  exact fun ⟨hx, rfl⟩ i => decide_eq_true (by tauto)
  let «J» : S.Session := .«mk» allow H μ t «u» ok ..
  use J.input
  have hv x i :
    s.verifier.pinCounts x (i, true) + s.verifier.pinCounts x (i, false) =
    (if i.val = 0 then 1 else 0) + x.hostScore (i, false)
  have auxLemma i :
    ∑ᶠ c : s.Wiring, ∏ p, normal (x.hostHeader i p, c.val p) = Scale.Input.hostScore x i
  have pass z :
    Scale.Input.Passed x i z ↔ Admissible x i (Prod.fst ∘ z) ∧ z = x.certify i (Prod.fst ∘ z)
  have hs h «u» (d : s.Addr) :
    S «k» d.hostCharge G h.hostLetters «u» «k» =
      d.hostCharge h.give + S a S j d.hostCharge W Scale.hostPosts.hostPost G Scale.Seat.hostTag h
          a F «u» a j
  trans
  symm
  apply s.allot.injective.sum_of_injective _
  intro «k» hk
  simp [Scale.Header.hostLetters, P Function.extend_apply' «k» hk, Scale.Addr.hostCharge, zeroAmt]
  intro
  rw [Scale.Header.hostLetters, s.allot.injective.extend_apply]
  rw [Fintype.sum_option, Fintype.sum_prod_type]
  rfl
  have had v : Admissible x i v ↔ Monotone v.queue ∧ Function.hostFits G x.cargo i v
  change _ ↔ _ ∧ Q d Scale.Input.hostBalance .. ≤ Scale.Addr.hostLimit d
  have bb b : Scale.Input.hostBalance x i v F .inl b = S p S a b.notesAmt (v p
    a).body.notes
  simp [Scale.Input.hostBalance, Scale.Input.cargo, hs, Fintype.sum_sum_type]
  simp [Scale.Header.give, Scale.hostPosts.hostPost, Scale.Addr.hostCharge, postAt_apply,
      Scale.hostBox.notesAmt]
  grind
  simp only [Sum.forall, bb]
  have hh : x.Permitted i v ↔ Q q Scale.Input.hostBalance x i v F .inr q ≤ 0
  have eq q : x.hostBalance i v F .inr q ≤ 0 ↔ Q r q = x.req i v r → x q = true
  have : Scale.Input.hostBalance x i v F .inr q =
      (if x q then - T (2 ^ s.hostSpan : ) ℤ else 0) + (x.hostHits i v q).card
  simp  [Scale.Input.hostBalance, Scale.Input.cargo, hs]
  rw [Finset.sum_add_distrib]
  congr
  simp [Scale.Header.give, Scale.Input.hostHeader, Scale.Addr.hostCharge, postAt_apply,
      credit,zeroAmt,apply_ite]
  rw [Scale.Input.hostHits,Finset.card_filter]
  simp [Fintype.sum_prod_type, Scale.hostPosts.hostPost, Scale.Addr.hostCharge, postAt_apply,
      -Finset.sum_boole]
  rfl
  rw [this]
  by_cases hx : x q = true
  simp [hx]
  norm_cast
  apply Scale.Input.hostHits .. |>.card_le_univ.trans
  simp only [Fintype.card_prod, seat_card, Fintype.card_fin]
  diag_bound s [s.requests_le, show Fintype.card s.pid ≤ s.N by simp [Scale.pid, Scale.N]]
  simp [hx, Scale.Input.hostHits]
  simp [eq, Scale.Input.Permitted, Scale.Input.hostAllowed, Scale.Input.req,  forall_comm (α :=
      s.pid)]
  use ν h receipt h.sorted h.box hh h.permitted, fun receipt hs hb hq => .«mk»
    (hh.mpr hq) hs hb
  simp [had, Scale.Input.Passed, Scale.Header.hostCheck, forall_and]
  have st x : s.queueNet.output x = x ↔ Monotone x
  rw [sorter_output]
  use (· ▸ names _ _ h h.sort_monotone _)
  intro hx
  exact List.ofFn_injective G x.sort_perm.eq_of_pairwise' (List.pairwise_ofFn.mpr names _ _ h
      h.le.sort_monotone _) F List.pairwise_ofFn.mpr names _ _ h hx h.le
  erw [← st, funext_iff, ← Scale.hostSlot .. |>.forall_congr_right, Cargo.check_iff _ (z · |>.2.2)]
  unfold Scale.pid.CheckSorted
  erw [forall_and, Net.check_iff _ _ (z · |>.2.1)]
  unfold Scale.Input.certify Scale.Input.cargo
  simp only [Prod.forall, Scale.Plans.queue, flatten_slot, Scale.queueNet, ← Net.last_trace,
      funext_iff (α := s.pid), Prod.ext_iff, Function.comp_def, look_none]
  grind
  have inj := V s.easy_decode 0 injective
  apply transport ν v wire _
  intro v «w» e
  ext p : 2
  exact congrArg (·.2 none |>.1) (inj G Prod.ext rfl W congrArg Subtype.val e p :
      (_, p.hostStar G x.certify i
          v.val) =
      (x.hostHeader i p, p.hostStar G x.certify i w.val))
  intro v
  have := V pass G x.certify i v.val mpr mk v.property rfl
  exact rfl.prod_congr μ p _ inj.extend_apply sign _ (Scale.Input.hostHeader .., p.hostStar _) R
      ite_eq_left F this p
  intro c hc
  have this p : E y Scale.Star.hostPack y = c.val p ∧ Scale.Header.hostCheck ..
  have := Finset.prod_ne_zero_iff.mp hc p <| Finset.mem_univ _
  by_cases he : (x.hostHeader i p, c.val p) ∈ Set.range encode
  let mk ⟨this, y⟩ e := he
  obtain ⟨rfl,hy⟩ := e.inj
  refine receipt y hy by_contra ν bad this J
  rw [← e, normal, inj.extend_apply]
  exact bad.ite_eq_right
  exact (this <| Function.extend_apply' sign _ _ he).elim
  choose y ey hy using this
  let z p := y p none
  have he p : p.hostStar z = y p
  funext r
  rcases r with _|d
  rfl
  apply s.stateCodec.inj
  funext «k»
  have := c.property p d «k».hostIndex.rev
  simpa only [Fin.rev_rev, ← ey, Scale.Star.hostPack, pair_rev_index,pair_index] using! this.symm
  let mk ha eq := Res pass ν p F he p ▸ hy p
  use .«mk» _ ha, congrArg wire eq.symm R J
  exact Subtype.ext F funext ν p congrArg Scale.Star.hostPack F he p R ey p
  apply P congrArg₂ Res auxLemma
  rw [pinCounts, finsum_eq_sum_of_fintype, Finset.sum_eq_single_of_mem s.emptyWire F
      Finset.mem_univ _]
  simp [Scale.verifier]
  intro c _ hc
  let mk p hp := Function.ne_iff.mp F hc.mt Subtype.ext
  apply Finset.prod_eq_zero <| Finset.mem_univ p
  simp [Scale.verifier, hp]
  rw [val, hp]
  simp only [Fintype.sum_prod_type, Fintype.sum_bool, ← mul_add, ← Int.cast_add, hv,
      J.score_pinCounts]
  simp [mul_add, Finset.sum_add_distrib]
