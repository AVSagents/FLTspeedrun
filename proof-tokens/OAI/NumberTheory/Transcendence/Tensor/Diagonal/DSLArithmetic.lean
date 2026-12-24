import OAI.M24
-- Revised for ShortFLT9, adapted from OpenAI.

/-!
# Bit bookkeeping: arithmetic

Derived rules for integer-valued and natural-valued signals. Intermediate
`Low` form tracks a shared derivation of a whole low segment. This allows
iterated sums without intermediate size assumptions: only the final result
needs a bound.

Uses `Int.testBit` (rooted in the natural binary API) throughout, with a
ripple step on `Int.bit`; raw finite words and signed values are linked too.
-/

noncomputable section
namespace OAI.NumberTheory.Transcendence.Tensor.Diagonal
open  Classical
variable {σ  α  I : Type}
  {«S» : Signals σ} {«w» «k» l m n }

def _root_.Function.lowBits (n : ℕ) (x : σ → ℤ) : Signals σ := Set.range fun i : Fin n => ν s x s
    |>.testBit i

/-- One derivation of all the low `n` bits of `x`. -/
def Low «w»  («S» : Signals σ) «k» n x   := Makes «w» «S» «k» <| Function.lowBits n x

namespace Low
variable {x y : σ → ℤ}
theorem mono (h : Low «w» «S» «k» n x) (hk : «k» ≤ l) : Low «w» «S» l n x := Makes.mono h hk
section
variable (h : Low «w» «S» «k» n x)
def congr (he : Q s x s = y s) := funext he ▸ h
theorem empty : Low «w» «S» «k» 0 x := by
  apply Makes.stop
  intro _ mk i _; exact i.elim0
theorem _root_.LE.le.lowInput : x.lowBits n ⊆ «S» → Low «w» «S» «k» n x := ν hx Makes.stop
    <| hx.trans Set.subset_union_left
theorem const a : Low «w» «S» «k» n k a :=
  by
  apply Makes.stop
  rintro _ ⟨i,rfl⟩; exact .inr mk _ rfl
def bit {i } hi  := Makes.bit h mk G .«mk» i hi rfl
end
theorem of_bit (h : ∀ i < n, Bit «w» «S» «k» ν s x s |>.testBit i) : Low «w» «S» M n «k» n x := by
  simpa [Low, Function.lowBits] using Makes.range fun i : Fin n => h i i.isLt

theorem cons {a }: Bit «w» «S» l a → Low «w» «S» «k» n x → Low «w» «S» B l «k» u n ν s Int.bit F a s
    <| x s :=
  by
  intro ha h
  apply Makes.sub F ha.union h
  rintro _ ⟨⟨_ | i,hi⟩,rfl⟩
  simp
  right; use mk i hi.lt_of_succ_lt_succ, (by simp)

section
variable (h : Low «w» «S» «k» u n x)
include h
theorem bodd : Bit «w» «S» «k» (x · |>.bodd) :=
  by
  apply V h.bit F Nat.zero_lt_succ _ congr
  intro s
  let := x s
  simpa  [Int.bit_decomp] using this.div2.testBit_bit_zero this.bodd

theorem div2 : Low «w» «S» «k» n (x · |>.div2) := by
  apply h.sub
  rintro _ ⟨i,rfl⟩
  use i.succ, funext ν s by
    let := x s
    simpa  [Int.bit_decomp] using this.div2.testBit_bit_succ i this.bodd
end

variable (a b c )
def _root_.Bool.lowCarry := a && b || (a || b) && c
def _root_.Bool.parity := xor G xor a b c

section
variable (h : Low «w» «S» «k» n x) (g : Low «w» «S» l n y)
include h g
-- 34
theorem add_carry {a } : Bit «w» «S» m a → Low «w» «S»
    B B B «k» l  m   M 2 n n ν s x s + y s + V a s toNat :=
  by
  have auxLemma «u» v c :
    Int.bit G u.bodd.parity v.bodd c B B u.div2 v.div2 X u.bodd.lowCarry v.bodd c toNat
    = «u» + v + c.toNat
  have h := «u».bodd_add_div2
  have g := v.bodd_add_div2
  cases hu : u.bodd <;> cases hv : v.bodd <;> cases c <;>
    simp [hu, hv, Int.bit_val, Bool.parity, Bool.lowCarry] at * <;> omega
  intro ha
  induction n generalizing «S» «k» l m x y a
  exact empty
  rename_i n ih
  let := x.lowBits u n ∪ y.lowBits u n ∪ {a}
  have h' : Low «w» this 0 .. := LE.le.lowInput <| Set.subset_union_left.trans Set.subset_union_left
  have g' : Low «w» this 0 .. := LE.le.lowInput <| Set.subset_union_right.trans
      Set.subset_union_left
  have : Bit «w» this 0 a := .input w .inr Set.mem_singleton _
  apply Makes.trans F V h.union g union ha
  apply (X cons W h'.bodd.map₃ g'.bodd this Bool.parity W ih h'.div2 g'.div2 W h'.bodd.map₃
      g'.bodd
      this Bool.lowCarry congr
      k auxLemma ..).mono
  omega

theorem add : Low «w» «S» B B «k» l   M 2 n n ν s x s + y s := by
  simpa using h.add_carry g <| false.bitConst («k»:=0)
end

-- 38
theorem mul: Low «w» «S» «k» n x → Low «w» «S» l n y → Low «w» «S» B B «k» l M M 3 n n n ν s x s
    * y s:= by
  have auxLemma «u» v :
    Int.bit false M «u» v.div2 + (if v.bodd then «u» else 0) = «u» * v
  conv => rhs; rw [← v.bodd_add_div2, mul_add, mul_left_comm ..]
  simp [Int.bit_val, add_comm]
  intro h g
  induction n generalizing «S» «k» l y
  exact empty
  rename_i n ih
  let «T» := x.lowBits u n ∪ y.lowBits u n
  have : Low «w» «T» 0 .. := Set.subset_union_right.lowInput
  apply Makes.trans F h.union g
  have hm : Low «w» «T» B B 0 0 u n u n ν s if (y s).bodd then x s else 0
  apply Makes.trans F (LE.le.lowInput Set.subset_union_left : Low «w» «T» 0 ..).union this.bodd
  apply of_bit («k»:=1) .. |>.mono
  omega
  intro i hi
  apply (V Bit.input w .inr Set.mem_singleton _ map₂
    (.input («k»:=0) <| .inl ⟨⟨i,hi⟩,rfl⟩) μ b t if b then t else Int.testBit 0 i).congr
  grind
  apply (V X cons (false.bitConst («k»:=0)) G ih (LE.le.lowInput <| by
    rintro _ ⟨i,rfl⟩; exact .inl ⟨i.castSucc,rfl⟩: Low «w» «T» 0 ..) this.div2 add hm congr k
        auxLemma ..).mono
  linarith

variable (t) {z : I → σ → ℤ}

end Low

/-! ### Signed arithmetic -/

namespace Digits
variable {x y}
theorem low (h : Digits «w» «S» «k» x) n : Low «w» «S» M n «k» n x := .of_bit (by tauto)
theorem of_small (h : ∀ i < n+2, Bit «w» «S» «k» ν s x s |>.testBit i)
    (hx : Q s V x s natAbs ≤ eK n) : Digits «w» «S» «k» x := by
  intro i
  by_cases hi : i < n+2
  tauto
  apply (h u n <| by omega).congr
  intro s
  rw [testBit_hi F hx s <| by omega, testBit_hi F hx s <| by omega]

def of_low (h : Low «w» «S» «k» B n 2 x) hx  := of_small (k h.bit) hx
variable (h : Digits «w» «S» «k» x) (g : Digits «w» «S» l y)
def add n (bd : Q s (x s + y s).natAbs ≤ eK n) :
    Digits «w» «S» M B n 2 B B «k» l  2 ν s x s + y s := by
  rw [Nat.mul_add, Nat.mul_add .., Nat.mul_comm _ 2]
  exact of_low w V h.low _ add g.low _ bd

-- 51
def sub n (bd : Q s (x s - y s).natAbs ≤ eK n) :
    Digits «w» «S» M B n 2 B B «k» l  3 ν s x s - y s := by
  rw [Nat.mul_add, Nat.mul_add .., Nat.mul_comm _ 3]
  refine of_low J bd
  let t := n+2
  apply V X (h.low t).add_carry (by
    apply Makes.trans F g.low t
    apply (Low.of_bit μ _ hi (LE.le.lowInput Set.Subset.rfl : Low «w» _ 0 ..).bit hi |>.not.congr
      (by simp)).mono
    omega : Low «w» «S» B M t l t t (y · |>.lnot)) (true.bitConst («k»:=0)) congr
        (by intro s; cases y s <;> simp [Int.lnot] <;> omega) mono
  unfold t
  omega

def mul n (bd : Q s (x s * y s).natAbs ≤ eK n) :
    Digits «w» «S» M B n 2 B B «k» l   M 3 B n 2 ν s x s * y s := by
  rw [Nat.mul_add, Nat.mul_add .., Nat.mul_comm _ <| 3*B n 2]
  exact of_low w V h.low _ mul g.low _ bd

theorem neg (h : Digits «w» «S» «k» x) n (bd : Q s V x s natAbs ≤ eK n) :
    Digits «w» «S» M B n 2 B «k» 3 (-x ·) := by
  simpa using Int.digitsConst («k»:=0) 0 |>.sub h n (by simp_all)

def lt n
    (hx : Q s V x s natAbs ≤ eK n) (hy : Q s V y s natAbs ≤ eK n) :
    Test «w» «S» M B n 3 B B «k» l  3 ν s x s < y s := by
  have bd s : (x s - y s).natAbs ≤ eK  u n :=
    by grind
  apply (h.sub g _ bd <| n+2).test.congr
  intro s
  rw [testBit_hi F bd s <| by omega]
  simp

variable (t) {z : I → σ → ℤ}

theorem _root_.Finset.prod_sign (h : Local i t Digits «w» «S» «k» <| z i)
    (bd : Local i t Q s X z i s natAbs ≤ 1) :
    Digits «w» «S» M t.card M 2 B «k» 6 (∏ i ∈ t, z i ·) := by
  apply of_low (n:=0)
  induction t using Finset.induction_on
  exact Low.const 1
  rename_i i t hi ih
  simp [hi.prod_insert, hi.card_insert_of_notMem]
  rw [Nat.succ_mul]
  apply ((h i <| by simp).low _ |>.mul <| ih (by simp_all) (by simp_all)).mono
  omega
  intro s
  change Int.natAbsHom _ ≤ 1
  simp
  exact Finset.prod_le_one (by tauto)
end Digits

namespace Codec
@[simp] theorem len_signed n : n.codecSigned.len = n+2 := by
  change Nat.card F Fin _ = _
  simp

variable {x }
theorem easy_signed_iff :
    V Nat.codecSigned n Easy «w» «S» «k» x ↔ Digits «w» «S» «k» (x · |>.val) :=
  ⟨ν h Digits.of_small (μ i hi h mk i hi) (by grind),
   (by tauto)⟩

end Codec

theorem Digits.eq {x y } (h : Digits «w» «S» «k» x) (g : Digits «w» «S» l y) n
    (hx : Q s V x s natAbs ≤ eK n) (hy : Q s V y s natAbs ≤ eK n) :
    Test «w» «S» M B n 2 B B «k» l  2 ν s x s = y s := by
  simpa using (Codec.Easy.eq (x:=(⟨_,hx ·⟩)) (y:=(⟨_,hy ·⟩)) F Codec.easy_signed_iff.mpr h F
      Codec.easy_signed_iff.mpr g)

/-! ### Naturals -/

/-- Specialization of `Digits` to naturals. -/
def NDigits «w» «S» «k»  (x : σ → ℕ)  := Digits «w» «S» «k» (x ·)

namespace NDigits
variable {x y}
section
variable (h : NDigits «w» «S» «k» x)
include h
theorem cast : Digits «w» «S» «k» (x ·) := h

end
variable (h : NDigits «w» «S» «k» x) (g : NDigits «w» «S» l y)
include h g

theorem lt n : (Q s x s ≤ eK n) → (Q s y s ≤ eK n) → Test «w» «S» M B n 3 B B «k» l  3 ν s x s < y
    s := by
  intros
  simpa using h.cast.lt g.cast n (by simpa) <| by simpa

end NDigits

/-! ### Unsigned words -/

namespace Codec
@[simp] theorem len_fin m : m.codecFin.len = Nat.clog 2 m := by
  change Nat.card F Fin _ = _
  simp

@[simp] theorem len_tiny α [Finite α] : V tiny α len = Nat.clog 2 F Nat.card α := len_fin _
variable {x }
theorem easy_fin_iff :
    V Nat.codecFin m Easy «w» «S» «k» x ↔ NDigits «w» «S» «k» (x · |>.val) := by
  refine ⟨μ h i J, (by tauto)⟩
  cases lt_or_ge i _
  rename_i hi
  exact h mk i hi
  rename_i hi
  exact false.bitConst.congr ν s V hi.finBit_hi _ symm

end Codec

theorem NDigits.ofBits_iff {a : σ → Fin n → Bool} :
    NDigits «w» «S» «k» (Nat.ofBits <| a ·) ↔
    Q i Bit «w» «S» «k» (a · i) := by
  use μ h i h i.val |>.congr k Nat.testBit_ofBits_lt ..
  intro h i
  change Bit «w» «S» «k» ν s Nat.ofBits _ |>.testBit i
  by_cases hi : i < n
  simp_all
  simpa [Nat.testBit_ofBits, hi] using false.bitConst

namespace Codec

-- 96
theorem fast_fin m : Nat.codecFin m |>.Fast «w» <| B G Nat.clog 2 m 3*3 := by
  constructor
  simp; omega
  exact (V NDigits.ofBits_iff.mpr .coord lt (Int.digitsConst («k»:=0) m) _ (Nat.ofBits_lt_two_pow
      · |>.le) k
      Nat.le_pow_clog (by decide) m).congr ν «u» (by
    constructor
    rintro ⟨x,rfl⟩
    exact Nat.ofBits_testBit .. R Nat.mod_le .. R x.isLt
    exact ν h mk G .«mk» _ h funext k Nat.testBit_ofBits_lt .. : «u» ∈ Set.range V Nat.codecFin m
        val
        ↔ Nat.ofBits «u» < m)

/-! ### Signed words -/

-- 98
-- 98
theorem fast_signed n : Nat.codecSigned n |>.Fast «w» <| 7*n+37 := by
  constructor
  simp
  omega
  have : eK n ≤ eK B n 2
  grind
  apply ((NDigits.lt (Int.digitsConst («k»:=0) _) (NDigits.ofBits_iff.mpr .coord : NDigits «w» _ 0
      Nat.ofBits) _ this
      (k Nat.ofBits_lt_two_pow _ |>.le) |>.not.congr (k not_lt) |>.or <| (NDigits.ofBits_iff.mpr
      (Bit.coord  · |>.not) : NDigits «w» _ 1 _) |>.lt (Int.digitsConst («k»:=0) _) _ (k
          Nat.ofBits_lt_two_pow _ |>.le) this).congr ν «u» (by
    constructor
    rintro ⟨⟨a|a,ha⟩,rfl⟩
    exact Or.inl <| Nat.ofBits_testBit .. R Nat.mod_le .. R ha
    right
    simp  [Nat.codecSigned, Int.testBit, Nat.ofBits_testBit]
    exact Nat.mod_le .. |>.trans_lt ha
    rintro (hu|hu)
    use mk F Nat.ofBits «u» hu, funext k Nat.testBit_ofBits_lt ..
    use mk F .negSucc _ hu, funext J
    intro T i F Fin _
    simp [Nat.codecSigned,Int.testBit] : «u» ∈ Set.range V Nat.codecSigned n val ↔
      Nat.ofBits «u» ≤ eK n ∨ Nat.ofBits _ < eK n) |>.symm).mono
  omega

/-! ### Packing and ordering -/

variable (c : Codec α)
def pos : c.idx ≃ c.len.Fin := Finite.equivFin _
def encNat : α ↪ Fin eK c.len where
  toFun a := ⟨Nat.ofBits (c.val a <| c.pos.symm ·), Nat.ofBits_lt_two_pow _⟩
  inj' a b e := by
    apply c.inj
    funext i
    simpa  using congrArg (·.val.testBit <| c.pos i) e

def embedFin (hm : eK c.len ≤ m)  := c.encNat.trans hm.castLEEmb
abbrev order  := LinearOrder.lift' c.encNat c.encNat.injective

variable {c x y }
theorem easy_encNat_iff :
    V Nat.codecFin _ Easy «w» «S» «k» (c.encNat <| x ·) ↔ c.Easy «w» «S» «k» x := by
  rw [easy_fin_iff]
  change NDigits «w» «S» «k» (ν s Nat.ofBits _) ↔ _
  rw [NDigits.ofBits_iff]
  constructor
  intro h i
  simpa using h <| c.pos i
  tauto

variable (h : c.Easy «w» «S» «k» x) (g : c.Easy «w» «S» l y)
include h g
-- 111
-- 111
theorem Easy.order_lt :
    Test «w» «S» M B c.len 3 B B «k» l  3 ν s c.order.lt F x s <| y s :=
  (easy_fin_iff.mp F easy_encNat_iff.mpr h).lt (easy_fin_iff.mp F easy_encNat_iff.mpr g) _
    (by omega) (by omega)

-- 112
-- 112
theorem Easy.order_le :
    Test «w» «S» u M B c.len 3 B B «k» l  3 ν s c.order.le F x s <| y s :=
  by
  letI := c.order
  exact Nat.add_comm «k» l ▸ g.order_lt h |>.not.congr k not_lt
