import Mathlib.Algebra.Field.IsField
import Mathlib.Algebra.Order.Ring.Int
import Mathlib.Data.Nat.Cast.Order.Ring
import Lean.Elab.Term

/-!
# Proofs by calculation

`Sys.calc` proves an equation or an inequality between polynomials from others of the same kind. A
single natural number holds the statement and the reason. The kernel reads the number twice. Once it
gets the statement, and once it multiplies out all polynomials and compares coefficients.
-/

namespace ShortFLT.Arith

/-! ### Codes

A number is a sequence of symbols. Which one comes first is given by the remainder modulo the number
of places of a code. Frequent symbols have many places, and take few digits therefore. -/

/-- A code with `m` places. The entry of a place has 22 bits in `t`: the symbol, one less than the
number of its places, and how many of them come before. -/
structure Code where
  m : ℕ
  t : ℕ

/-- The code in which the first number of each pair is a symbol, and the second one the number of
its places. -/
def Code.make (l : List (ℕ × ℕ)) : Code := Id.run do
  let mut m := 0
  let mut t := 0
  for (s, f) in l do
    for i in [0:f] do
      t := t + (s + 64 * (f - 1 + 256 * i)) * 2 ^ (22 * m)
      m := m + 1
  return ⟨m, t⟩

open Lean in
/-- A code, from its symbols and the numbers of their places. The kernels get a literal. -/
elab "code%" l:(ppSpace num)* : term => do
  let l := l.map (·.raw.toNat)
  let c := Code.make ((List.range (l.size / 2)).map fun i => (l[2 * i]!, l[2 * i + 1]!))
  return mkApp2 (mkConst ``Code.mk) (mkRawNatLit c.m) (mkRawNatLit c.t)

def Code.entry (c : Code) (n : ℕ) : ℕ :=
  (c.t.div (Nat.pow 2 (Nat.mul 22 (n.mod c.m)))).mod 4194304

/-- The first symbol of `n`. -/
def Code.sym (c : Code) (n : ℕ) : ℕ := (c.entry n).mod 64

/-- What comes after the first symbol. -/
def Code.rest (c : Code) (n : ℕ) : ℕ :=
  ((((c.entry n).div 64).mod 256).succ.mul (n.div c.m)).add ((c.entry n).div 16384)

/- The functions of the calculation use the recursors directly. This is what the kernel
evaluates fastest. -/
noncomputable section

/-- The first number if `b` holds, else the second one. -/
abbrev pick {τ : Sort*} (b : Bool) (x y : τ) : τ := Bool.rec y x b

/-- A monomial: the exponents of the variables. -/
abbrev Mon := List ℕ

def times (m : Mon) : Mon → Mon :=
  List.rec (fun n => n)
    (fun a m ih n => List.rec (a :: m) (fun b n _ => (a + b) :: ih n) n) m

def same (m : Mon) : Mon → Bool :=
  List.rec (fun n => List.rec true (fun _ _ _ => false) n)
    (fun a _ ih n => List.rec false (fun b n _ => pick (Nat.beq a b) (ih n) false) n) m

/-- A polynomial: monomials with their coefficients. -/
abbrev Poly := List (Mon × ℤ)

/-- Add `c` times the monomial `m`. -/
def put (m : Mon) (c : ℤ) (p : Poly) : Poly :=
  List.rec [(m, c)] (fun t l ih => pick (same m t.1) ((t.1, c + t.2) :: l) (t :: ih)) p

/-- Add `c` times the monomial `m` times `p` to `q`. -/
def addMul (m : Mon) (c : ℤ) (q p : Poly) : Poly :=
  List.rec q (fun t _ ih => put (times m t.1) (c * t.2) ih) p

def mul (q p : Poly) : Poly :=
  List.rec [] (fun t _ ih => addMul t.1 t.2 ih q) p

/-- The polynomial `c * p + d * q`. -/
def mix (c : ℤ) (p : Poly) (d : ℤ) (q : Poly) : Poly := addMul [] c (addMul [] d [] q) p

/-- What the calculation knows about a number: `d` times the number is `p`. The value of `p` is at
least zero for `s = 1`, positive for `s = 2`, and zero for `s ≥ 3`. The number is the value of a
term of the statement if `t` holds. -/
structure Val where
  p : Poly
  d : ℤ
  s : ℕ
  t : Bool

/-- The sign of a sum. -/
def addSign : ℕ → ℕ → ℕ
  | _ + 3, t => t
  | s, _ + 3 => s
  | 0, _ => 0
  | _, 0 => 0
  | 1, 1 => 1
  | _, _ => 2

/-- The sign of a product. -/
def mulSign : ℕ → ℕ → ℕ
  | _ + 3, _ => 3
  | _, _ + 3 => 3
  | 0, _ => 0
  | _, 0 => 0
  | 2, 2 => 2
  | _, _ => 1

def numSign : ℕ → ℕ
  | 0 => 3
  | _ => 2

def Val.num (k : ℕ) : Val := ⟨[([], Int.ofNat k)], 1, numSign k, true⟩

def Val.add (x y : Val) : Val :=
  ⟨mix y.d x.p x.d y.p, x.d * y.d, addSign x.s y.s, x.t && y.t⟩

/-- A difference. It is known as the value of a term only if `o` holds. -/
def Val.sub (o : Bool) (x y : Val) : Val :=
  ⟨mix y.d x.p (-x.d) y.p, x.d * y.d, bif Nat.ble 3 y.s then x.s else 0, x.t && y.t && o⟩

def Val.mul (x y : Val) : Val :=
  ⟨Arith.mul x.p y.p, x.d * y.d, mulSign x.s y.s, x.t && y.t⟩

/-- A power, without its sign. -/
def Val.pw (x : Val) (n : ℕ) : Val := Nat.rec (Val.num 1) (fun _ y => y.mul x) n

/-- A power. With an even exponent it is at least zero. -/
def Val.pow (x : Val) (n : ℕ) : Val :=
  ⟨(x.pw n).p, (x.pw n).d, bif Nat.beq (n % 2) 0 then 1 else 0, (x.pw n).t⟩

/-- What is special about a type of numbers. -/
structure Kind where
  /-- Subtraction is the one of the ring. -/
  o : Bool
  /-- Division is the one of the field. -/
  r : Bool
  /-- The numbers by which one can divide. -/
  q : ℕ → Bool
  /-- The sign of a variable. -/
  a : ℕ
  /-- What a relation says about the difference of the two sides, less `e`. -/
  g : ℕ → ℕ
  e : ℕ → ℕ
  /-- What has to be shown for a relation about the difference of the two sides, plus `d`. -/
  h : ℕ → ℕ
  d : ℕ → ℕ

/-- The number that a constant polynomial is. -/
def Val.whole (y : Val) : ℕ := List.rec 0 (fun t _ _ => t.2.toNat) y.p

/-- Whether all coefficients are zero. -/
def zero (p : Poly) : Bool :=
  List.rec true (fun t _ ih =>
    pick (Int.rec (fun n => Nat.beq n 0) (fun _ => false) t.2) ih false) p

/-- Divide by a number. -/
def Val.div (k : Kind) (x y : Val) : Val :=
  bif k.q y.whole && zero (mix 1 y.p (-Int.ofNat y.whole) [([], 1)]) && zero [([], y.d - 1)] then
    ⟨x.p, x.d * Int.ofNat y.whole, x.s, x.t && y.t && k.r⟩ else ⟨[], 1, 0, false⟩

/-- How to carry out the steps of a calculation. -/
structure Steps (τ : Type*) (ρ : Type*) where
  num : ℕ → τ
  add : τ → τ → τ
  mul : τ → τ → τ
  sub : τ → τ → τ
  div : τ → τ → τ
  neg : τ → τ
  inv : τ → τ
  pow : τ → ℕ → τ
  bad : ρ
  /-- A new variable, with its number. -/
  var : ℕ → (τ → ρ) → ρ
  hyp : ℕ → τ → τ → (τ → ρ) → ρ
  goal : ℕ → τ → τ → τ → ρ

variable {τ ρ : Type*}

/-- Go on with an entry of a list, if there is one. -/
def nth (bad : ρ) (k : τ → ρ) (l : List τ) : ℕ → ρ :=
  List.rec (fun _ => bad) (fun x _ ih n => Nat.rec (k x) (fun n _ => ih n) n) l

/-- The code for relations. They are those of a hypothesis for the symbols from 0 to 3, and of the
statement for the others. With 3 and 7, the number of the relation follows. -/
def rels : Code := code% 0 29 1 11 2 4 3 1 4 8 5 8 6 2 7 1

/-- The codes for terms: in the statement, in a divisor, in the sum that gives the reason, in its
parts, and for the last factor of such a part. The symbols are 0 for a variable, 1 for a new one, 2
to 5 for a product, sum, difference and quotient, 6 for a hypothesis, 7 to 10 for a negative, a
square, another power and an inverse, and 11 for a number that follows. The other ones are 12 and a
number. -/
def terms : List Code := [
  code% 0 78 1 59 2 43 3 19 4 10 5 3 7 3 8 3 9 1 10 1 11 1 12 8 13 10 14 5 15 1 16 1 17 1 18 1
    19 1 20 1 21 1 22 1 23 1 24 1 25 1 26 1,
  code% 2 1 8 1 9 1 11 16 13 16 14 16 15 1 16 2 17 1 18 1 19 1 20 1 21 1 22 1 23 1 24 1 25 1
    27 1,
  code% 0 1 2 8 3 71 5 1 6 24 7 8 8 1 11 1 12 3 13 1 14 1 15 1 16 1 17 1 19 1 21 1 22 1 23 1
    24 1,
  code% 0 1 2 26 5 10 6 58 7 13 8 1 11 1 13 4 14 3 15 1 16 1 17 1 18 1 19 1 20 1 21 1 22 1
    23 1 24 1 26 1,
  code% 0 9 2 1 6 5 8 1]

def codes : ℕ → Code := nth ⟨1, 0⟩ (fun c => c) terms

/-- Which code the first part of an operation has, and which one the second part. -/
def left (c y : ℕ) : ℕ := ((pick (Nat.ble 2 c) 1080067264 1073741824).div (Nat.pow 8 y)).mod 8

def right (c y : ℕ) : ℕ := ((pick (Nat.ble 2 c) 34560 32768).div (Nat.pow 8 y)).mod 8

/-- Read a term from the number `n` and go on with `k`. The list `e` has the `m` variables that came
before, and `h` the `j` hypotheses, the last ones first. The depth of the term is at most `f`. -/
def term (M : Steps τ ρ) (j : ℕ) (h : List τ) (f : ℕ) :
    ℕ → ℕ → ℕ → List τ → (τ → ℕ → ℕ → List τ → ρ) → ρ :=
  Nat.rec (fun _ _ _ _ _ => M.bad) (fun _ go c n m e k =>
    let y := (codes c).sym n
    let r := (codes c).rest n
    pick (Nat.ble y 1)
      (pick (Nat.beq y 0) (nth M.bad (fun x => k x (r.div m) m e) e (r.mod m))
        (M.var m fun x => k x r m.succ (x :: e)))
    (pick (Nat.ble 11 y)
      (pick (Nat.beq y 11) 
        (let s := Nat.pow 64 (r.mod 64);
          k (M.num ((r.div 64).mod s)) ((r.div 64).div s) m e)
        (k (M.num (y.sub 12)) r m e))
      (pick (Nat.beq y 6) (nth M.bad (fun x => k x (r.div j) m e) h (r.mod j))
        (go (left c y) r m e fun x n m e =>
          pick (Nat.ble y 5)
            (go (right c y) n m e fun z n m e =>
              k (pick (Nat.beq y 2) (M.mul x z) (pick (Nat.beq y 3) (M.add x z)
                (pick (Nat.beq y 4) (M.sub x z) (M.div x z)))) n m e)
            (pick (Nat.beq y 9) (k (M.pow x (n.mod 64)) (n.div 64) m e)
              (k (pick (Nat.beq y 7) (M.neg x) (pick (Nat.beq y 8) (M.pow x 2) (M.inv x)))
                n m e)))))) f

/-- Read a hypothesis and go on, or the statement with its reason. -/
def next (M : Steps τ ρ) (f : ℕ) (go : ℕ → ℕ → List τ → ℕ → List τ → ρ) (n m : ℕ) (e : List τ)
    (j : ℕ) (h : List τ) : ρ :=
  let y := rels.sym n
  let r := rels.rest n
  let q := pick (Nat.beq (y.mod 4) 3) (Nat.add 3 (r.mod 64)) (y.mod 4)
  term M j h f 0 (pick (Nat.beq (y.mod 4) 3) (r.div 64) r) m e fun x n m e =>
    term M j h f 0 n m e fun z n m e =>
      pick (Nat.ble y 3) (M.hyp q x z fun v => go n m e j.succ (v :: h))
        (term M j h f 2 n m e fun w _ _ _ => M.goal q x z w)

/-- Read at most `f` hypotheses and the statement. The proof is easier for a kernel when the depth
of the terms is not a numeral. -/
def run (M : Steps τ ρ) (f : ℕ) : ℕ → ℕ → List τ → ℕ → List τ → ρ :=
  Nat.rec (fun _ _ _ _ _ => M.bad) (next M) f

/-- The monomial of the variable with number `i`. -/
def unit : ℕ → Mon
  | 0 => [1]
  | i + 1 => 0 :: unit i

/-- Whether a sign is good enough for a relation. -/
def enough : ℕ → ℕ → Bool
  | 1, s => Nat.ble 1 s
  | 2, s => Nat.beq s 2
  | _, s => Nat.ble 3 s

/-- The number that a relation speaks about. -/
def Kind.diff (k : Kind) (r : ℕ) (x y : Val) : Val :=
  Val.sub true (Val.sub true y x) (Val.num (k.e r))

/-- The number that has to be compared with zero to show a relation. -/
def Kind.aim (k : Kind) (r : ℕ) (x y : Val) : Val :=
  Val.add (Val.sub true y x) (Val.num (k.d r))

/-- The steps that compare the coefficients. The result is whether the reason is good. -/
def look (k : Kind) : Steps Val Bool where
  num := Val.num
  add := Val.add
  mul := Val.mul
  sub := Val.sub k.o
  div := Val.div k
  neg x := Val.sub k.o (Val.num 0) x
  inv x := Val.div k (Val.num 1) x
  pow := Val.pow
  bad := false
  var i f := f ⟨[(unit i, 1)], 1, k.a, true⟩
  hyp r x y f := x.t && y.t && f ⟨(k.diff r x y).p, (k.diff r x y).d, k.g r, false⟩
  goal r x y z := x.t && y.t && enough (k.h r) z.s &&
    zero (mix z.d (k.aim r x y).p (-(k.aim r x y).d) z.p)

universe u v

variable {α : Type u} {K : Type v}

/-- The meaning of the signs, for two properties of numbers. -/
def sign [Zero K] (P Q : K → Prop) : ℕ → K → Prop
  | 0, _ => True
  | 1, x => P x
  | 2, x => Q x
  | _ + 3, x => x = 0

/-- A type with some operations, and a map to a commutative ring that respects them. -/
structure Sys (α : Type u) (K : Type v) [CommRing K] extends Kind where
  num : ℕ → α
  add : α → α → α
  mul : α → α → α
  sub : α → α → α
  div : α → α → α
  neg : α → α
  inv : α → α
  pow : α → ℕ → α
  rel : ℕ → α → α → Prop
  f : α → K
  /-- A property of numbers like being at least zero. -/
  P : K → Prop
  /-- A property of numbers like being positive. -/
  R : K → Prop
  /-- The numbers that can be cancelled. -/
  Q : ℤ → Prop
  f_num k : f (num k) = (Int.ofNat k : ℤ)
  f_add x y : f (add x y) = f x + f y
  f_mul x y : f (mul x y) = f x * f y
  f_sub (h : o = true) x y : f (sub x y) = f x - f y
  f_neg (h : o = true) x : f (neg x) = -f x
  f_pow x n : f (pow x n) = f x ^ n
  f_div (h : r = true) (n : ℤ) (h : Q n) x y (h : f y = n) : n * f (div x y) = f x
  f_inv (h : r = true) (n : ℤ) (h : Q n) x (h : f x = n) : n * f (inv x) = 1
  f_sign x : sign P R a (f x)
  h0 r : h r = 0 → False
  use r x y (h : rel r x y) : sign P R (g r) (f y - f x - (Int.ofNat (e r) : ℤ))
  show_ r x y (k : sign P R (h r) (f y - f x + (Int.ofNat (d r) : ℤ))) : rel r x y
  Q_one : Q 1
  Q_mul m n (h : Q m) (k : Q n) : Q (m * n)
  Q_of n (h : q n = true) : Q (Int.ofNat n)
  one : R 1
  weak x (h : R x) : P x
  zero : P 0
  P_add x y (h : P x) (k : P y) : P (x + y)
  R_add x y (h : R x) (k : P y) : R (x + y)
  P_mul x y (h : P x) (k : P y) : P (x * y)
  R_mul x y (h : R x) (k : R y) : R (x * y)
  P_sq x : P (x * x)
  scale (n : ℤ) (h : Q n) s x (h : sign P R s x) : sign P R s (n * x)
  cancel (n : ℤ) (h : Q n) s x (k : s = 0 → False) (h : sign P R s (n * x)) : sign P R s x

variable [CommRing K] (S : Sys α K)

/-- The steps that give the statement. -/
def Sys.says : Steps α Prop where
  num := S.num
  add := S.add
  mul := S.mul
  sub := S.sub
  div := S.div
  neg := S.neg
  inv := S.inv
  pow := S.pow
  bad := True
  var _ k := ∀ x, k x
  hyp r x y k := S.rel r x y → k x
  goal r x y _ := S.rel r x y

/-- The statement in a number, if the reason is good. -/
def Sys.State (c : ℕ) : Prop :=
  bif run (look S.toKind) 1000 c 0 [] 0 [] then run S.says 1000 c 0 [] 0 [] else True

/-! ### The proof -/

/-- The value of a monomial. -/
def mon : List K → Mon → K
  | x :: l, e :: m => x ^ e * mon l m
  | [], _ => 1
  | _ :: _, [] => 1

/-- The value of a polynomial. -/
def ev (l : List K) : Poly → K
  | [] => 0
  | (m, c) :: p => c * mon l m + ev l p

theorem mon_times (l : List K) (m n : Mon) : mon l (times m n) = mon l m * mon l n := by
  induction l generalizing m n with
  | nil => exact (mul_one 1).symm
  | cons x l ih =>
    cases m with
    | nil => exact (one_mul _).symm
    | cons a m =>
      cases n with
      | nil => exact (mul_one _).symm
      | cons b n =>
        show x ^ (a + b) * mon l (times m n) = x ^ a * mon l m * (x ^ b * mon l n)
        rw [ih, pow_add, mul_mul_mul_comm]

theorem eq_of_same : ∀ m n : Mon, same m n = true → m = n
  | [], [], _ => rfl
  | a :: m, b :: n, h => by
    have h := Bool.and_eq_true_iff.1 h
    rw [Nat.eq_of_beq_eq_true h.1, eq_of_same m n h.2]

theorem ev_put (l : List K) (m : Mon) (c : ℤ) (p : Poly) :
    ev l (put m c p) = c * mon l m + ev l p := by
  induction p with
  | nil => rfl
  | cons t p ih =>
    obtain ⟨n, d⟩ := t
    show ev l (pick (same m n) ((n, c + d) :: p) ((n, d) :: put m c p)) = _ + (d * mon l n + _)
    cases h : same m n
    · show d * mon l n + ev l (put m c p) = _
      rw [ih, add_left_comm]
    · show ((c + d : ℤ) : K) * mon l n + ev l p = _
      rw [eq_of_same m n h, Int.cast_add, add_mul, add_assoc]

theorem ev_addMul (l : List K) (m : Mon) (c : ℤ) (p q : Poly) :
    ev l (addMul m c q p) = c * mon l m * ev l p + ev l q := by
  induction p with
  | nil => exact (zero_add _).symm.trans (congrArg (· + _) (mul_zero _).symm)
  | cons t p ih =>
    obtain ⟨n, d⟩ := t
    show ev l (put (times m n) (c * d) (addMul m c q p)) = c * mon l m * (d * mon l n + ev l p) + _
    rw [ev_put, ih, mon_times, Int.cast_mul, mul_add, add_assoc, mul_mul_mul_comm]

theorem ev_mul (l : List K) (p q : Poly) : ev l (mul q p) = ev l p * ev l q := by
  induction p with
  | nil => exact (zero_mul _).symm
  | cons t p ih =>
    obtain ⟨m, c⟩ := t
    show ev l (addMul m c (mul q p) q) = (c * mon l m + ev l p) * ev l q
    rw [ev_addMul, ih, add_mul]

theorem mon_nil (l : List K) : mon l [] = 1 := by cases l <;> rfl

theorem ev_mix (l : List K) (c d : ℤ) (p q : Poly) :
    ev l (mix c p d q) = c * ev l p + d * ev l q := by
  show ev l (addMul [] c (addMul [] d [] q) p) = _
  rw [ev_addMul, ev_addMul, mon_nil, mul_one, mul_one]
  exact congrArg _ (add_zero _)

theorem ev_num (l : List K) (c : ℤ) : ev l [([], c)] = c := by
  show c * mon l [] + 0 = _
  rw [mon_nil, mul_one, add_zero]

theorem ev_zero (l : List K) : ∀ p : Poly, zero p = true → ev l p = 0
  | [], _ => rfl
  | (m, .ofNat n) :: p, h => by
    have h := Bool.and_eq_true_iff.1 h
    show ((Int.ofNat n : ℤ) : K) * mon l m + ev l p = 0
    rw [Nat.eq_of_beq_eq_true h.1, ev_zero l p h.2, add_zero]
    exact (congrArg (· * _) Int.cast_zero).trans (zero_mul _)

variable {S} {l : List K}

/-- What the calculation knows is true. -/
structure Sys.Is (S : Sys α K) (l : List K) (v : Val) (y : K) : Prop where
  q : S.Q v.d
  s : sign S.P S.R v.s (ev l v.p)
  t : v.t = true → v.d * y = ev l v.p

theorem sign_add {s t : ℕ} {x y : K} (h : sign S.P S.R s x) (k : sign S.P S.R t y) :
    sign S.P S.R (addSign s t) (x + y) := by
  match s, t with
  | s + 3, t => rw [show x = 0 from h, zero_add]; exact k
  | 0, t + 3 | 1, t + 3 | 2, t + 3 => rw [show y = 0 from k, add_zero]; exact h
  | 0, 0 | 0, 1 | 0, 2 | 1, 0 | 2, 0 => trivial
  | 1, 1 => exact S.P_add _ _ h k
  | 1, 2 => rw [add_comm]; exact S.R_add _ _ k h
  | 2, 1 => exact S.R_add _ _ h k
  | 2, 2 => exact S.R_add _ _ h (S.weak _ k)

theorem sign_mul {s t : ℕ} {x y : K} (h : sign S.P S.R s x) (k : sign S.P S.R t y) :
    sign S.P S.R (mulSign s t) (x * y) := by
  match s, t with
  | s + 3, t => rw [show x = 0 from h, zero_mul]; exact (rfl : (0 : K) = 0)
  | 0, t + 3 | 1, t + 3 | 2, t + 3 =>
    rw [show y = 0 from k, mul_zero]; exact (rfl : (0 : K) = 0)
  | 0, 0 | 0, 1 | 0, 2 | 1, 0 | 2, 0 => trivial
  | 1, 1 => exact S.P_mul _ _ h k
  | 1, 2 => exact S.P_mul _ _ h (S.weak _ k)
  | 2, 1 => exact S.P_mul _ _ (S.weak _ h) k
  | 2, 2 => exact S.R_mul _ _ h k

theorem sign_enough {r s : ℕ} {x : K} (h : enough r s = true) (k : sign S.P S.R s x)
    (hr : r = 0 → False) : sign S.P S.R r x := by
  cases r with
  | zero => exact (hr rfl).elim
  | succ r =>
    cases r with
    | zero =>
      cases s with
      | zero => exact nomatch h
      | succ s =>
        cases s with
        | zero => exact k
        | succ s =>
          cases s with
          | zero => exact S.weak _ k
          | succ s => rw [show x = 0 from k]; exact S.zero
    | succ r =>
      cases r with
      | zero => obtain rfl := Nat.eq_of_beq_eq_true h; exact k
      | succ r =>
        obtain ⟨t, rfl⟩ := Nat.exists_eq_add_of_le' (Nat.le_of_ble_eq_true h)
        exact k

theorem sign_num (k : ℕ) : sign S.P S.R (numSign k) ((Int.ofNat k : ℤ) : K) := by
  cases k with
  | zero => exact Int.cast_zero
  | succ k =>
    show S.R _
    induction k with
    | zero => exact (congrArg S.R Int.cast_one).mpr S.one
    | succ k ih =>
      have : ((Int.ofNat (k + 1 + 1) : ℤ) : K) = ((Int.ofNat (k + 1) : ℤ) : K) + 1 :=
        (Int.cast_add (R := K) (Int.ofNat (k + 1)) 1).trans (congrArg (_ + ·) Int.cast_one)
      rw [this]; exact S.R_add _ _ ih (S.weak _ S.one)

theorem is_num (k : ℕ) : S.Is l (Val.num k) ((Int.ofNat k : ℤ) : K) := by
  refine ⟨S.Q_one, ?_, fun _ => ?_⟩
  · show sign _ _ _ (ev l [([], _)])
    rw [ev_num]; exact sign_num k
  · show ((1 : ℤ) : K) * _ = ev l [([], _)]
    rw [ev_num, Int.cast_one, one_mul]

theorem is_bad (y : K) : S.Is l ⟨[], 1, 0, false⟩ y := ⟨S.Q_one, trivial, nofun⟩

theorem is_add {v w : Val} {x y : K} (h : S.Is l v x) (k : S.Is l w y) :
    S.Is l (v.add w) (x + y) := by
  refine ⟨S.Q_mul _ _ h.q k.q, ?_, fun e => ?_⟩
  · show sign _ _ _ (ev l (mix _ _ _ _))
    rw [ev_mix]; exact sign_add (S.scale _ k.q _ _ h.s) (S.scale _ h.q _ _ k.s)
  · have e := Bool.and_eq_true_iff.1 e
    show ((v.d * w.d : ℤ) : K) * _ = ev l (mix _ _ _ _)
    rw [ev_mix, ← h.t e.1, ← k.t e.2, Int.cast_mul, mul_add, mul_assoc, mul_assoc, mul_left_comm]

theorem is_sub {o : Bool} {v w : Val} {x y z : K} (h : S.Is l v x) (k : S.Is l w y)
    (hz : o = true → z = x - y) : S.Is l (v.sub o w) z := by
  have he : ev l (v.sub o w).p = w.d * ev l v.p - v.d * ev l w.p := by
    show ev l (mix _ _ _ _) = _
    rw [ev_mix, Int.cast_neg, neg_mul, sub_eq_add_neg]
  refine ⟨S.Q_mul _ _ h.q k.q, ?_, fun e => ?_⟩
  · rw [he]
    show sign _ _ (bif Nat.ble 3 w.s then v.s else 0) _
    cases e : Nat.ble 3 w.s
    · trivial
    · obtain ⟨r, hr⟩ := Nat.exists_eq_add_of_le' (Nat.le_of_ble_eq_true e)
      have := k.s
      rw [hr] at this
      rw [show ev l w.p = 0 from this, mul_zero, sub_zero]
      exact S.scale _ k.q _ _ h.s
  · have e := Bool.and_eq_true_iff.1 e
    have f := Bool.and_eq_true_iff.1 e.1
    rw [he, hz e.2, ← h.t f.1, ← k.t f.2]
    show ((v.d * w.d : ℤ) : K) * _ = _
    rw [Int.cast_mul, mul_sub, mul_assoc, mul_assoc, mul_left_comm]

theorem is_mul {v w : Val} {x y : K} (h : S.Is l v x) (k : S.Is l w y) :
    S.Is l (v.mul w) (x * y) := by
  refine ⟨S.Q_mul _ _ h.q k.q, ?_, fun e => ?_⟩
  · show sign _ _ _ (ev l (mul _ _))
    rw [ev_mul, mul_comm]; exact sign_mul h.s k.s
  · have e := Bool.and_eq_true_iff.1 e
    show ((v.d * w.d : ℤ) : K) * _ = ev l (mul _ _)
    rw [ev_mul, ← h.t e.1, ← k.t e.2, Int.cast_mul, mul_mul_mul_comm, mul_comm]

theorem is_pw {v : Val} {y : K} (h : S.Is l v y) : ∀ n, S.Is l (v.pw n) (y ^ n)
  | 0 => by
    have := is_num (S := S) (l := l) 1
    rw [pow_zero]; rwa [show ((Int.ofNat 1 : ℤ) : K) = 1 from Int.cast_one] at this
  | n + 1 => by rw [pow_succ]; exact is_mul (is_pw h n) h

theorem ev_pw (v : Val) : ∀ n, ev l (v.pw n).p = ev l v.p ^ n
  | 0 => by rw [pow_zero]; exact (ev_num l _).trans Int.cast_one
  | n + 1 => by
    show ev l (mul (v.pw n).p v.p) = _
    rw [ev_mul, ev_pw v n, pow_succ']

theorem is_pow {v : Val} {y : K} (h : S.Is l v y) (n : ℕ) : S.Is l (v.pow n) (y ^ n) := by
  refine ⟨(is_pw h n).q, ?_, (is_pw h n).t⟩
  show sign _ _ (bif Nat.beq (n % 2) 0 then 1 else 0) (ev l (v.pw n).p)
  cases e : Nat.beq (n % 2) 0
  · trivial
  · show S.P _
    have := Nat.div_add_mod n 2
    rw [Nat.eq_of_beq_eq_true e, Nat.add_zero, Nat.two_mul] at this
    rw [ev_pw, ← this, pow_add]; exact S.P_sq _

theorem is_div {v w : Val} {x y z : K} (h : S.Is l v x) (k : S.Is l w y)
    (hz : S.r = true → ∀ n : ℤ, S.Q n → y = n → n * z = x) : S.Is l (v.div S.toKind w) z := by
  unfold Val.div
  generalize w.whole = n
  cases e : S.q n && zero (mix 1 w.p (-Int.ofNat n) [([], 1)]) && zero [([], w.d - 1)]
  · exact is_bad _
  · obtain ⟨e, h2⟩ := Bool.and_eq_true_iff.1 e
    obtain ⟨hq, h1⟩ := Bool.and_eq_true_iff.1 e
    refine ⟨S.Q_mul _ _ h.q (S.Q_of _ hq), h.s, fun e => ?_⟩
    obtain ⟨e, hr⟩ := Bool.and_eq_true_iff.1 e
    obtain ⟨hx, hy⟩ := Bool.and_eq_true_iff.1 e
    have h1 := ev_zero l _ h1
    have h2 := ev_zero l _ h2
    rw [ev_mix, ev_num, Int.cast_neg, Int.cast_one, one_mul, mul_one, ← sub_eq_add_neg,
      sub_eq_zero, ← k.t hy] at h1
    rw [ev_num, Int.cast_sub, sub_eq_zero, Int.cast_one] at h2
    rw [h2, one_mul] at h1
    show ((v.d * Int.ofNat n : ℤ) : K) * _ = _
    rw [Int.cast_mul, mul_assoc, hz hr _ (S.Q_of _ hq) h1]; exact h.t hx

/-- What the calculation knows about a value is true, also when there are more variables. -/
def Sys.Rel (S : Sys α K) (l : List K) (v : Val) (x : α) : Prop := ∀ t, S.Is (l ++ t) v (S.f x)

/-- Two lists whose entries belong together. -/
def pairs (R : Val → α → Prop) : List Val → List α → Prop
  | [], [] => True
  | v :: s, x :: t => R v x ∧ pairs R s t
  | [], _ :: _ => False
  | _ :: _, [] => False

omit [CommRing K] in
theorem pairs_mono {R R' : Val → α → Prop} (g : ∀ v x, R v x → R' v x) :
    ∀ {s : List Val} {t : List α}, pairs R s t → pairs R' s t
  | [], [], _ => trivial
  | _ :: _, _ :: _, h => ⟨g _ _ h.1, pairs_mono g h.2⟩

theorem pairs_cons {R : Val → α → Prop} {v : Val} {x : α} {s : List Val} {t : List α} (h : R v x)
    (k : pairs R s t) : pairs R (v :: s) (x :: t) := ⟨h, k⟩

theorem nth_pair {R : Val → α → Prop} {k : Val → Bool} {k' : α → Prop}
    (h : ∀ v x, R v x → k v = true → k' x) : ∀ {e : List Val} {e' : List α}, pairs R e e' →
    ∀ d, nth false k e d = true → nth True k' e' d
  | [], [], _, _ => fun _ => trivial
  | _ :: _, _ :: _, p, 0 => h _ _ p.1
  | _ :: _, _ :: _, p, d + 1 => nth_pair h p.2 d

theorem mon_unit (x : K) (l : List K) : ∀ k : List K, mon (k ++ x :: l) (unit k.length) = x
  | [] => by
    show x ^ 1 * mon l [] = x
    rw [mon_nil, pow_one, mul_one]
  | y :: k => by
    show y ^ 0 * mon (k ++ x :: l) (unit k.length) = x
    rw [pow_zero, one_mul, mon_unit x l k]

theorem rel_var (l : List K) (x : α) :
    S.Rel (l ++ [S.f x]) ⟨[(unit l.length, 1)], 1, S.a, true⟩ x := fun t => by
  have e : ev ((l ++ [S.f x]) ++ t) [(unit l.length, 1)] = S.f x := by
    rw [List.append_assoc]
    show ((1 : ℤ) : K) * mon (l ++ S.f x :: t) (unit l.length) + 0 = _
    rw [mon_unit, Int.cast_one, one_mul, add_zero]
  refine ⟨S.Q_one, ?_, fun _ => ?_⟩
  · show sign _ _ _ (ev _ [(unit l.length, 1)])
    rw [e]; exact S.f_sign x
  · show ((1 : ℤ) : K) * _ = ev _ [(unit l.length, 1)]
    rw [e, Int.cast_one, one_mul]

theorem rel_num (k : ℕ) : S.Rel l (Val.num k) (S.num k) := fun t => by
  rw [S.f_num]; exact is_num k

theorem pick_imp {c a b : Bool} {a' b' : Prop} (h : a = true → a') (k : b = true → b') :
    pick c a b = true → pick c a' b' := Bool.rec k h c

theorem pick_rel {R : Val → α → Prop} {c : Bool} {v w : Val} {x y : α} (h : R v x) (k : R w y) :
    R (pick c v w) (pick c x y) := Bool.rec k h c

theorem term_sound {j : ℕ} {h : List Val} {h' : List α} (f : ℕ) :
    ∀ {c n m : ℕ} {e : List Val} {e' : List α} {l : List K} {k : Val → ℕ → ℕ → List Val → Bool}
      {k' : α → ℕ → ℕ → List α → Prop}, l.length = m → pairs (S.Rel l) e e' →
      pairs (S.Rel l) h h' → (∀ (l' : List K) v x n m e e', (∀ v x, S.Rel l v x → S.Rel l' v x) →
        l'.length = m → pairs (S.Rel l') e e' → S.Rel l' v x → k v n m e = true → k' x n m e') →
      term (look S.toKind) j h f c n m e k = true → term S.says j h' f c n m e' k' := by
  induction f with
  | zero => intros; trivial
  | succ f ih =>
    intro c n m e e' l k k' hm he hh hk
    have now (v x n) (r : S.Rel l v x) : k v n m e = true → k' x n m e' :=
      hk l v x n m e e' (fun _ _ h => h) hm he r
    exact pick_imp
      (pick_imp (nth_pair (fun v x hx => now v x _ hx) he _) fun H x =>
        have g (v x') (h : S.Rel l v x') : S.Rel (l ++ [S.f x]) v x' := fun t =>
          (List.append_assoc l [S.f x] t).symm ▸ h _
        hk (l ++ [S.f x]) _ x _ _ _ _ g ((List.length_append).trans (congrArg (· + 1) hm))
          (pairs_cons (hm ▸ rel_var l x) (pairs_mono g he)) (hm ▸ rel_var l x) H)
      (pick_imp (pick_imp (now _ _ _ (rel_num _)) (now _ _ _ (rel_num _)))
      (pick_imp (nth_pair (fun v x hx => now v x _ hx) hh _)
        (ih hm he hh fun l1 v x n m e e' g1 hm he hx => pick_imp
          (ih hm he (pairs_mono g1 hh) fun l2 w z n m e e' g2 hm he hz =>
            have hx := g2 _ _ hx
            hk l2 _ _ _ _ _ _ (fun v x h => g2 v x (g1 v x h)) hm he
              (pick_rel (fun t => (S.f_mul x z).symm ▸ is_mul (hx t) (hz t))
              (pick_rel (fun t => (S.f_add x z).symm ▸ is_add (hx t) (hz t))
              (pick_rel (fun t => is_sub (hx t) (hz t) fun h => S.f_sub h _ _)
                fun t => is_div (hx t) (hz t) fun h n hn => S.f_div h n hn _ _))))
          (pick_imp (hk l1 _ _ _ _ _ _ g1 hm he fun t => (S.f_pow x _).symm ▸ is_pow (hx t) _)
            (hk l1 _ _ _ _ _ _ g1 hm he
              (pick_rel (fun t => is_sub (is_num 0) (hx t) fun h =>
                (S.f_neg h _).trans ((congrArg (· - _) Int.cast_zero).trans (zero_sub _)).symm)
              (pick_rel (fun t => (S.f_pow x 2).symm ▸ is_pow (hx t) _)
                fun t => is_div (is_num 1) (hx t) fun h n hn e =>
                  (S.f_inv h n hn _ e).trans Int.cast_one.symm)))))))

theorem goal_sound {q : ℕ} {x y z : Val} {x' y' z' : α} (hx : S.Rel l x x') (hy : S.Rel l y y')
    (hz : S.Rel l z z') (H : (look S.toKind).goal q x y z = true) : S.rel q x' y' := by
  obtain ⟨H, h4⟩ := Bool.and_eq_true_iff.1 H
  obtain ⟨H, h3⟩ := Bool.and_eq_true_iff.1 H
  have d : S.Is (l ++ []) (S.aim q x y) (S.f y' - S.f x' + (Int.ofNat (S.d q) : ℤ)) :=
    is_add (is_sub (hy []) (hx []) fun _ => rfl) (is_num _)
  have e := ev_zero (l ++ []) _ h4
  rw [ev_mix, Int.cast_neg, neg_mul, ← sub_eq_add_neg, sub_eq_zero, ← d.t ?_] at e
  · refine S.show_ _ _ _ (S.cancel _ d.q _ _ (S.h0 _) (S.cancel _ (hz []).q _ _ (S.h0 _) ?_))
    exact e ▸ S.scale _ d.q _ _ (sign_enough h3 (hz []).s (S.h0 _))
  · obtain ⟨h1, h2⟩ := Bool.and_eq_true_iff.1 H
    show (y.t && x.t && true && true) = true
    rw [h1, h2]; rfl

theorem hyp_sound {q : ℕ} {x y : Val} {x' y' : α} (hx : S.Rel l x x') (hy : S.Rel l y y')
    (H : (x.t && y.t) = true) (r : S.rel q x' y') :
    S.Rel l ⟨(S.diff q x y).p, (S.diff q x y).d, S.g q, false⟩ x' := fun t => by
  have d : S.Is (l ++ t) (S.diff q x y) (S.f y' - S.f x' - (Int.ofNat (S.e q) : ℤ)) :=
    is_sub (is_sub (hy t) (hx t) fun _ => rfl) (is_num _) fun _ => rfl
  refine ⟨d.q, ?_, nofun⟩
  show sign _ _ _ (ev _ (S.diff q x y).p)
  refine d.t ?_ ▸ S.scale _ d.q _ _ (S.use _ _ _ r)
  obtain ⟨h1, h2⟩ := Bool.and_eq_true_iff.1 H
  show (y.t && x.t && true && true && true) = true
  rw [h1, h2]; rfl

theorem run_sound (f : ℕ) : ∀ {n m j : ℕ} {e h : List Val} {e' h' : List α} {l : List K},
    l.length = m → pairs (S.Rel l) e e' → pairs (S.Rel l) h h' →
    run (look S.toKind) f n m e j h = true → run S.says f n m e' j h' := by
  induction f with
  | zero => intros; trivial
  | succ f ih =>
    intro n m j e h e' h' l hm he hh
    change next (look S.toKind) f (run (look S.toKind) f) n m e j h = true →
      next S.says f (run S.says f) n m e' j h'
    unfold next
    dsimp only
    refine term_sound f hm he hh fun l1 x x' n m e e' g1 hm he hx => ?_
    refine term_sound f hm he (pairs_mono g1 hh) fun l2 y y' n m e e' g2 hm he hy => ?_
    have hx := g2 _ _ hx
    have hh := pairs_mono g2 (pairs_mono g1 hh)
    refine pick_imp (fun H r => ?_) (term_sound f hm he hh fun l3 z z' n m e e' g3 _ _ hz =>
      goal_sound (g3 _ _ hx) (g3 _ _ hy) hz)
    have H := Bool.and_eq_true_iff.1 H
    exact ih hm he (pairs_cons (hyp_sound hx hy H.1 r) hh) H.2

variable (S)

/-- A number proves its statement. -/
theorem Sys.calc (c : ℕ) : S.State c := by
  unfold Sys.State
  cases h : run (look S.toKind) 1000 c 0 [] 0 []
  · trivial
  · exact run_sound (l := []) (e := []) (e' := []) (h := []) (h' := []) 1000 rfl trivial trivial h

/-! ### The types of numbers -/

/-- A numeral as it is written in statements. -/
def lit {α : Type u} [NatCast α] [Zero α] [One α] : ℕ → α
  | 0 => 0
  | 1 => 1
  | n + 2 => OfNat.ofNat (n + 2)

theorem lit_eq {α : Type u} [CommRing α] (k : ℕ) : (lit k : α) = (Int.ofNat k : ℤ) := by
  refine Eq.trans ?_ (Int.cast_natCast k).symm
  match k with
  | 0 => exact Nat.cast_zero.symm
  | 1 => exact Nat.cast_one.symm
  | n + 2 => rfl

/-- The relations, and those that say that a relation does not hold. -/
def rel (P Q : α → α → Prop) : ℕ → α → α → Prop
  | 0 => Eq
  | 1 => P
  | 2 => Q
  | 3 => fun x y => ¬P y x
  | _ => fun x y => ¬Q y x

def signs : ℕ → ℕ
  | 0 => 3
  | 1 => 1
  | 2 => 2
  | 3 => 2
  | _ => 1

@[elab_as_elim]
theorem four {P : ℕ → Prop} (a : P 0) (b : P 1) (c : P 2) (d : ∀ n, P (n + 3)) (n : ℕ) : P n :=
  Nat.rec a (fun n _ => Nat.rec b (fun n _ => Nat.rec c (fun n _ => d n) n) n) n

@[elab_as_elim]
theorem five {P : ℕ → Prop} (a : P 0) (b : P 1) (c : P 2) (d : P 3) (e : ∀ n, P (n + 4)) :
    ∀ n, P n := four a b c fun n => Nat.rec d (fun n _ => e n) n

theorem signs_ne (r : ℕ) : signs r = 0 → False := five nofun nofun nofun nofun (fun _ => nofun) r

theorem sub_zero' (x : K) : x - ((Int.ofNat 0 : ℤ) : K) = x :=
  (congrArg _ Int.cast_zero).trans (sub_zero _)

theorem add_zero' (x : K) : x + ((Int.ofNat 0 : ℤ) : K) = x :=
  (congrArg _ Int.cast_zero).trans (add_zero _)

theorem eq_use (x y : K) (h : x = y) : y - x - ((Int.ofNat 0 : ℤ) : K) = 0 := by
  rw [sub_zero', h, sub_self]

theorem eq_show (x y : K) (h : y - x + ((Int.ofNat 0 : ℤ) : K) = 0) : x = y := by
  rw [add_zero'] at h; exact (sub_eq_zero.1 h).symm

/-- A commutative ring. -/
def ring (α : Type u) [CommRing α] : Sys α α where
  o := true
  r := false
  q _ := false
  a := 0
  g := signs
  e _ := 0
  h := signs
  d _ := 0
  num := lit
  add x y := x + y
  mul x y := x * y
  sub x y := x - y
  div x _ := x
  neg x := -x
  inv x := x
  pow x n := x ^ n
  rel
    | 0 => Eq
    | _ => fun _ _ => True
  f x := x
  P _ := True
  R _ := True
  Q n := n = 1
  f_num := lit_eq
  f_add _ _ := rfl
  f_mul _ _ := rfl
  f_sub _ _ _ := rfl
  f_neg _ _ := rfl
  f_pow _ _ := rfl
  f_div := nofun
  f_inv := nofun
  f_sign _ := trivial
  h0 := signs_ne
  use r := five eq_use (fun _ _ _ => trivial) (fun _ _ _ => trivial) (fun _ _ _ => trivial)
    (fun _ _ _ _ => trivial) r
  show_ r := Nat.rec eq_show (fun _ _ _ _ _ => trivial) r
  Q_one := rfl
  Q_mul m n h k := by rw [h, k]; rfl
  Q_of _ := nofun
  one := trivial
  weak _ _ := trivial
  zero := trivial
  P_add _ _ _ _ := trivial
  R_add _ _ _ _ := trivial
  P_mul _ _ _ _ := trivial
  R_mul _ _ _ _ := trivial
  P_sq _ := trivial
  scale n h s x k := by rw [h, Int.cast_one, one_mul]; exact k
  cancel n h s x _ k := by rwa [h, Int.cast_one, one_mul] at k

/-- A field of characteristic zero. -/
def cfield (α : Type u) [Field α] [CharZero α] : Sys α α :=
  { ring α with
    r := true
    q := Nat.ble 1
    div := fun x y => x / y
    inv := fun x => x⁻¹
    Q := fun n => (n : α) ≠ 0
    f_div := fun _ n h x y e => by
      show (n : α) * (x / y) = x
      rw [show y = n from e]; exact mul_div_cancel₀ x h
    f_inv := fun _ n h x e => by
      show (n : α) * x⁻¹ = 1
      rw [show x = n from e]; exact mul_inv_cancel₀ h
    Q_one := by rw [Int.cast_one]; exact one_ne_zero
    Q_mul := fun m n h k => by rw [Int.cast_mul]; exact mul_ne_zero h k
    Q_of := fun n h => by
      refine fun e => Nat.not_succ_le_zero 0 ((Nat.le_of_ble_eq_true h).trans (Nat.le_of_eq ?_))
      exact Nat.cast_injective (R := α)
        (((Int.cast_natCast n).symm.trans e).trans Nat.cast_zero.symm)
    scale := fun n h s => four (fun _ _ => trivial) (fun _ _ => trivial) (fun _ _ => trivial)
      (fun _ _ k => (congrArg _ k).trans (mul_zero _)) s
    cancel := fun n h s => four (fun _ _ _ => trivial) (fun _ _ _ => trivial)
      (fun _ _ _ => trivial) (fun _ _ _ k => (mul_eq_zero.1 k).resolve_left h) s }

section
variable [LinearOrder K] [IsStrictOrderedRing K] (x y : K)

theorem le_use (h : x ≤ y) : 0 ≤ y - x - ((Int.ofNat 0 : ℤ) : K) :=
  (sub_zero' (y - x)).ge.trans' (sub_nonneg.2 h)

theorem lt_use (h : x < y) : 0 < y - x - ((Int.ofNat 0 : ℤ) : K) :=
  (sub_zero' (y - x)).ge.trans_lt' (sub_pos.2 h)

theorem le_show (h : 0 ≤ y - x + ((Int.ofNat 0 : ℤ) : K)) : x ≤ y :=
  sub_nonneg.1 (h.trans_eq (add_zero' (y - x)))

theorem lt_show (h : 0 < y - x + ((Int.ofNat 0 : ℤ) : K)) : x < y :=
  sub_pos.1 (h.trans_eq (add_zero' (y - x)))

end

/-- An ordered commutative ring. -/
def oring (α : Type u) [CommRing α] [LinearOrder α] [IsStrictOrderedRing α] : Sys α α :=
  { ring α with
    q := Nat.ble 1
    rel := rel (fun x y => x ≤ y) (fun x y => x < y)
    P := fun x => 0 ≤ x
    R := fun x => 0 < x
    Q := fun n => (0 : α) < n
    f_div := nofun
    f_inv := nofun
    use := fun r => five eq_use le_use lt_use (fun x y h => lt_use x y (lt_of_not_ge h))
      (fun _ x y h => le_use x y (le_of_not_gt h)) r
    show_ := fun r => five eq_show le_show lt_show (fun x y h => not_le_of_gt (lt_show x y h))
      (fun _ x y h => not_lt_of_ge (le_show x y h)) r
    Q_one := by rw [Int.cast_one]; exact one_pos
    Q_mul := fun m n h k => by rw [Int.cast_mul]; exact mul_pos h k
    Q_of := fun n h => by
      show (0 : α) < ((n : ℤ) : α)
      rw [Int.cast_natCast]; exact Nat.cast_pos.2 (Nat.le_of_ble_eq_true h)
    one := one_pos
    weak := fun _ => le_of_lt
    zero := le_rfl
    P_add := fun _ _ => add_nonneg
    R_add := fun _ _ => add_pos_of_pos_of_nonneg
    P_mul := fun _ _ => mul_nonneg
    R_mul := fun _ _ => mul_pos
    P_sq := mul_self_nonneg
    scale := fun n h s => four (fun _ _ => trivial) (fun _ => mul_nonneg h.le)
      (fun _ => mul_pos h) (fun _ _ k => (congrArg _ k).trans (mul_zero _)) s
    cancel := fun n h s => four (fun _ _ _ => trivial)
      (fun _ _ k => le_of_mul_le_mul_left ((mul_zero _).trans_le k) h)
      (fun _ _ k => lt_of_mul_lt_mul_left ((mul_zero _).trans_lt k) h.le)
      (fun _ _ _ k => (mul_eq_zero.1 k).resolve_left h.ne') s }

/-- An ordered field. -/
def field (α : Type u) [Field α] [LinearOrder α] [IsStrictOrderedRing α] : Sys α α :=
  { oring α with
    r := true
    div := fun x y => x / y
    inv := fun x => x⁻¹
    f_div := fun _ n h x y e => by
      show (n : α) * (x / y) = x
      rw [show y = n from e]; exact mul_div_cancel₀ x (ne_of_gt h)
    f_inv := fun _ n h x e => by
      show (n : α) * x⁻¹ = 1
      rw [show x = n from e]; exact mul_inv_cancel₀ (ne_of_gt h) }

/-- For whole numbers, `x < y` says that `y - x - 1` is at least zero. -/
def wholeUse : ℕ → ℕ
  | 0 => 3
  | _ => 1

def wholeLess : ℕ → ℕ
  | 2 => 1
  | 3 => 1
  | _ => 0

/-- To show `x ≤ y`, it is enough that `y - x + 1` is positive. -/
def wholeShow : ℕ → ℕ
  | 0 => 3
  | _ => 2

def wholeMore : ℕ → ℕ
  | 0 => 0
  | 2 => 0
  | 3 => 0
  | _ => 1

theorem wholeShow_ne (r : ℕ) : wholeShow r = 0 → False := Nat.rec nofun (fun _ _ => nofun) r

theorem int_use {x y : ℤ} (h : x < y) : 0 ≤ y - x - 1 := by
  rw [Int.sub_sub, Int.sub_nonneg]; exact h

theorem int_show {x y : ℤ} (h : 0 < y - x + 1) : x ≤ y :=
  Int.sub_nonneg.1 (Int.lt_add_one_iff.1 h)

/-- The integers. -/
def int : Sys ℤ ℤ :=
  { oring ℤ with
    g := wholeUse
    e := wholeLess
    h := wholeShow
    d := wholeMore
    h0 := wholeShow_ne
    use := fun r => five eq_use le_use (fun _ _ => int_use) (fun _ _ h => int_use (Int.not_le.1 h))
      (fun _ x y h => le_use x y (Int.not_lt.1 h)) r
    show_ := fun r => five eq_show (fun _ _ => int_show) lt_show
      (fun x y h => Int.not_le.2 (lt_show x y h)) (fun _ _ _ h => Int.not_lt.2 (int_show h)) r }

/-- The natural numbers. -/
def nat : Sys ℕ ℤ :=
  { int with
    o := false
    a := 1
    num := fun n => n
    add := fun x y => x + y
    mul := fun x y => x * y
    sub := fun x _ => x
    div := fun x _ => x
    neg := fun x => x
    inv := fun x => x
    pow := fun x n => x ^ n
    rel := rel (fun x y => x ≤ y) (fun x y => x < y)
    f := fun x => x
    f_num := fun _ => rfl
    f_add := fun _ _ => rfl
    f_mul := fun _ _ => rfl
    f_sub := nofun
    f_neg := nofun
    f_pow := Int.natCast_pow
    f_div := nofun
    f_inv := nofun
    f_sign := Int.natCast_nonneg
    use := fun r => five (fun x y h => eq_use (x : ℤ) y (Int.ofNat_inj.2 h))
      (fun x y h => le_use (x : ℤ) y (Int.ofNat_le.2 h)) (fun _ _ h => int_use (Int.ofNat_lt.2 h))
      (fun _ _ h => int_use (Int.ofNat_lt.2 (Nat.not_le.1 h)))
      (fun _ x y h => le_use (x : ℤ) y (Int.ofNat_le.2 (Nat.not_lt.1 h))) r
    show_ := fun r => five (fun x y h => Int.ofNat_inj.1 (eq_show (x : ℤ) y h))
      (fun _ _ h => Int.ofNat_le.1 (int_show h)) (fun x y h => Int.ofNat_lt.1 (lt_show (x : ℤ) y h))
      (fun x y h => Nat.not_le.2 (Int.ofNat_lt.1 (lt_show (x : ℤ) y h)))
      (fun _ _ _ h => Nat.not_lt.2 (Int.ofNat_le.1 (int_show h))) r }

theorem le_sub_add (a b : ℕ) : a ≤ a - b + b := Nat.sub_le_iff_le_add.1 (Nat.le_refl _)

theorem mul_inv_mul {α : Type u} [GroupWithZero α] (a : α) : a * a⁻¹ * a = a := by
  by_cases h : a = 0
  · rw [h, mul_zero]
  · rw [mul_inv_cancel₀ h, one_mul]

theorem inv_mul_inv {α : Type u} [GroupWithZero α] (a : α) : a⁻¹ * a * a⁻¹ = a⁻¹ := by
  by_cases h : a = 0
  · rw [h, inv_zero, mul_zero]
  · rw [inv_mul_cancel₀ h, one_mul]

theorem orOf {a b : Prop} (h : ¬a → b) : a ∨ b := (Classical.em a).elim .inl fun k => .inr (h k)

/-! ### Terms with cases -/

theorem sub_cases (a b : ℕ) : a - b + b = a ∨ a - b = 0 :=
  (Nat.le_total b a).imp Nat.sub_add_cancel Nat.sub_eq_zero_of_le

theorem toNat_cases (a : ℤ) : (a.toNat : ℤ) = a ∨ (a.toNat : ℤ) = 0 :=
  (Int.le_total 0 a).imp Int.toNat_of_nonneg fun h => congrArg _ (Int.toNat_of_nonpos h)

theorem ite_cases {α : Type u} (c : Prop) [Decidable c] (a b : α) :
    c ∧ ite c a b = a ∨ ¬c ∧ ite c a b = b :=
  if h : c then .inl ⟨h, if_pos h⟩ else .inr ⟨h, if_neg h⟩

theorem not_and {a b : Prop} (h : ¬(a ∧ b)) : ¬a ∨ ¬b := orOf fun k l => k fun m => h ⟨m, l⟩

theorem not_dvd {k a : ℕ} (h : ¬k ∣ a) : ¬a % k = 0 := fun e => h (Nat.dvd_of_mod_eq_zero e)

theorem not_dvd_int {k a : ℤ} (h : ¬k ∣ a) : ¬a % k = 0 := fun e => h (Int.dvd_of_emod_eq_zero e)

theorem up_eq {a b : ℕ} (h : a = b) : (a : ℤ) = b := congrArg _ h

theorem up_le {a b : ℕ} (h : a ≤ b) : (a : ℤ) ≤ b := Int.ofNat_le.2 h

theorem up_lt {a b : ℕ} (h : a < b) : (a : ℤ) < b := Int.ofNat_lt.2 h

theorem down_eq {a b : ℕ} (h : (a : ℤ) = b) : a = b := Int.ofNat_inj.1 h

theorem down_le {a b : ℕ} (h : (a : ℤ) ≤ b) : a ≤ b := Int.ofNat_le.1 h

theorem down_lt {a b : ℕ} (h : (a : ℤ) < b) : a < b := Int.ofNat_lt.1 h

end

end ShortFLT.Arith
