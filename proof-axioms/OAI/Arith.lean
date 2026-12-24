import Mathlib.Algebra.Field.IsField
import Mathlib.Algebra.Order.Ring.Int
import Mathlib.Data.Nat.Cast.Order.Ring

/-!
# Proofs by calculation

`Sys.calc` proves an equation or an inequality between polynomials from others of the same kind. A
single natural number holds the statement and the reason. The kernel reads the number twice. Once it
gets the statement, and once it multiplies out all polynomials and compares coefficients.
-/

namespace ShortFLT.Arith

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

/-- Divide by a constant. -/
def Val.div (k : Kind) (x y : Val) : Val :=
  match y.p, y.d with
  | [([], .ofNat n)], .ofNat 1 =>
    bif k.q n then ⟨x.p, x.d * .ofNat n, x.s, x.t && y.t && k.r⟩ else ⟨[], 1, 0, false⟩
  | _, _ => ⟨[], 1, 0, false⟩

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
  hyp : ℕ → τ → τ → (τ → ρ) → ρ
  goal : ℕ → τ → τ → τ → ρ

variable {τ ρ : Type*}

/-- Go on with an entry of a list, if there is one. -/
def nth (bad : ρ) (k : τ → ρ) (l : List τ) : ℕ → ρ :=
  List.rec (fun _ => bad) (fun x _ ih n => Nat.rec (k x) (fun n _ => ih n) n) l

/-- The first entry of a list. -/
def top (x : τ) (l : List τ) : τ := List.rec x (fun y _ _ => y) l

/-- The relation of a hypothesis from its digit `d`, or from the next one, and the rest `r`. -/
def useRel (d r : ℕ) : ℕ := bif Nat.beq d 59 then 3 + r % 64 else d - 56

def useRest (d r : ℕ) : ℕ := bif Nat.beq d 59 then r / 64 else r

/-- The relation of the statement. -/
def showRel (d r : ℕ) : ℕ := bif Nat.beq d 63 then 3 + r % 64 else d - 60

/-- One step, given by the last digit of `c`. The steps change the list `s` of numbers. The list
`e` has the variables and the hypotheses. What follows is `go`. -/
def step (M : Steps τ ρ) (go : ℕ → List τ → List τ → ρ) (c : ℕ) (e s : List τ) : ρ :=
  pick (Nat.ble (c % 64) 31) (nth M.bad (fun x => go (c / 64) e (x :: s)) e (c % 64)) <|
  pick (Nat.ble (c % 64) 47) (go (c / 64) e (M.num (c % 64 - 32) :: s)) <|
  pick (Nat.beq (c % 64) 48)
    (go (c / 64 / 64 / 64 ^ (c / 64 % 64)) e (M.num (c / 64 / 64 % 64 ^ (c / 64 % 64)) :: s)) <|
  List.rec M.bad (fun y s _ =>
    pick (Nat.beq (c % 64) 49) (go (c / 64) e (M.neg y :: s)) <|
    pick (Nat.beq (c % 64) 50) (go (c / 64) e (M.inv y :: s)) <|
    pick (Nat.beq (c % 64) 51) (go (c / 64 / 64) e (M.pow y (c / 64 % 64) :: s)) <|
    List.rec M.bad (fun x s _ =>
      pick (Nat.beq (c % 64) 52) (go (c / 64) e (M.add x y :: s)) <|
      pick (Nat.beq (c % 64) 53) (go (c / 64) e (M.mul x y :: s)) <|
      pick (Nat.beq (c % 64) 54) (go (c / 64) e (M.sub x y :: s)) <|
      pick (Nat.beq (c % 64) 55) (go (c / 64) e (M.div x y :: s)) <|
      pick (Nat.ble (c % 64) 59)
        (M.hyp (useRel (c % 64) (c / 64)) x y fun f => go (useRest (c % 64) (c / 64)) (f :: e) s)
        (M.goal (showRel (c % 64) (c / 64)) x y (top (M.num 0) s))) s) s

/-- Read the steps from a number, at most `n` of them. -/
def run (M : Steps τ ρ) (n : ℕ) : ℕ → List τ → List τ → ρ :=
  Nat.rec (fun _ _ _ => M.bad) (fun _ go => step M go) n

/-- The monomial of the variable with number `i`. -/
def unit : ℕ → Mon
  | 0 => [1]
  | i + 1 => 0 :: unit i

/-- The variables from number `i` on. -/
def vars (a : ℕ) : ℕ → ℕ → List Val
  | 0, _ => []
  | n + 1, i => ⟨[(unit i, 1)], 1, a, true⟩ :: vars a n (i + 1)

/-- Whether all coefficients are zero. -/
def zero (p : Poly) : Bool :=
  List.rec true (fun t _ ih =>
    pick (Int.rec (fun n => Nat.beq n 0) (fun _ => false) t.2) ih false) p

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
  hyp r x y k := S.rel r x y → k x
  goal r x y _ := S.rel r x y

/-- For all lists of `n` numbers. -/
def all (n : ℕ) : (List α → Prop) → Prop :=
  Nat.rec (fun P => P []) (fun _ ih P => ∀ a, ih fun l => P (a :: l)) n

/-- The statement in a number, if the reason is good. -/
def Sys.State (c : ℕ) : Prop :=
  bif run (look S.toKind) 1000 (c / 32) (vars S.a (c % 32) 0) []
  then all (c % 32) fun l => run S.says 1000 (c / 32) l [] else True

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
  match r, s with
  | 0, _ => exact (hr rfl).elim
  | 1, 1 => exact k
  | 1, 2 => exact S.weak _ k
  | 1, s + 3 => rw [show x = 0 from k]; exact S.zero
  | 2, 2 => exact k
  | r + 3, s + 3 => exact k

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
  split
  · rename_i n hp hd
    cases hq : S.q n
    · exact is_bad _
    · refine ⟨S.Q_mul _ _ h.q (S.Q_of _ hq), h.s, fun e => ?_⟩
      have e := Bool.and_eq_true_iff.1 e
      have f := Bool.and_eq_true_iff.1 e.1
      have t := k.t f.2
      rw [hp, hd, ev_num, show ((Int.ofNat 1 : ℤ) : K) = 1 from Int.cast_one, one_mul] at t
      show ((v.d * Int.ofNat n : ℤ) : K) * _ = _
      rw [Int.cast_mul, mul_assoc, hz e.2 _ (S.Q_of _ hq) t]; exact h.t f.1
  · exact is_bad _

/-- Two lists whose entries belong together. -/
def pairs (R : Val → K → Prop) (f : α → K) : List Val → List α → Prop
  | [], [] => True
  | v :: s, x :: t => R v (f x) ∧ pairs R f s t
  | [], _ :: _ => False
  | _ :: _, [] => False

theorem cons {R : Val → K → Prop} {f : α → K} {v : Val} {x : α} {s : List Val} {t : List α}
    (h : R v (f x)) (k : pairs R f s t) : pairs R f (v :: s) (x :: t) := ⟨h, k⟩

theorem nth_pair {R : Val → K → Prop} {f : α → K} {k : Val → Bool} {k' : α → Prop}
    (h : ∀ v x, R v (f x) → k v = true → k' x) : ∀ {e : List Val} {e' : List α}, pairs R f e e' →
    ∀ d, nth false k e d = true → nth True k' e' d
  | [], [], _, _ => fun _ => trivial
  | _ :: _, _ :: _, p, 0 => h _ _ p.1
  | _ :: _, _ :: _, p, d + 1 => nth_pair h p.2 d

theorem run_sound (n c : ℕ) (e s : List Val) (e' s' : List α) (he : pairs (S.Is l) S.f e e')
    (hs : pairs (S.Is l) S.f s s') (h : run (look S.toKind) n c e s = true) :
    run S.says n c e' s' := by
  induction n generalizing c e s e' s' with
  | zero => trivial
  | succ n ih =>
    have num (k : ℕ) : S.Is l (Val.num k) (S.f (S.num k)) := by rw [S.f_num]; exact is_num k
    change step _ (run _ n) c e s = true at h
    change step _ (run _ n) c e' s'
    unfold step at h ⊢
    revert h
    cases Nat.ble (c % 64) 31
    swap
    · exact nth_pair (fun _ _ hx h => ih _ _ _ _ _ he (cons hx hs) h) he _
    cases Nat.ble (c % 64) 47
    swap
    · exact fun h => ih _ _ _ _ _ he (cons (num _) hs) h
    cases Nat.beq (c % 64) 48
    swap
    · exact fun h => ih _ _ _ _ _ he (cons (num _) hs) h
    match s, s', hs with
    | [], [], _ => exact fun _ => trivial
    | y :: s, y' :: s', hs =>
    obtain ⟨hy, hs⟩ := hs
    cases Nat.beq (c % 64) 49
    swap
    · refine fun h => ih _ _ _ _ _ he (cons (is_sub (is_num 0) hy fun h => ?_) hs) h
      exact (S.f_neg h _).trans ((congrArg (· - _) Int.cast_zero).trans (zero_sub _)).symm
    cases Nat.beq (c % 64) 50
    swap
    · refine fun h => ih _ _ _ _ _ he (cons (is_div (is_num 1) hy fun h n hn e => ?_) hs) h
      exact (S.f_inv h n hn _ e).trans Int.cast_one.symm
    cases Nat.beq (c % 64) 51
    swap
    · refine fun h => ih _ _ _ _ _ he (cons ?_ hs) h
      exact (S.f_pow y' (c / 64 % 64)).symm ▸ is_pow hy _
    match s, s', hs with
    | [], [], _ => exact fun _ => trivial
    | x :: s, x' :: s', hs =>
    obtain ⟨hx, hs⟩ := hs
    cases Nat.beq (c % 64) 52
    swap
    · exact fun h => ih _ _ _ _ _ he (cons ((S.f_add x' y').symm ▸ is_add hx hy) hs) h
    cases Nat.beq (c % 64) 53
    swap
    · exact fun h => ih _ _ _ _ _ he (cons ((S.f_mul x' y').symm ▸ is_mul hx hy) hs) h
    cases Nat.beq (c % 64) 54
    swap
    · exact fun h => ih _ _ _ _ _ he (cons (is_sub hx hy fun h => S.f_sub h _ _) hs) h
    cases Nat.beq (c % 64) 55
    swap
    · exact fun h => ih _ _ _ _ _ he (cons (is_div hx hy fun h n hn => S.f_div h n hn _ _) hs) h
    cases Nat.ble (c % 64) 59
    · -- the goal
      intro h
      generalize showRel (c % 64) (c / 64) = r at h ⊢
      obtain ⟨h, h4⟩ := Bool.and_eq_true_iff.1 h
      obtain ⟨h, h3⟩ := Bool.and_eq_true_iff.1 h
      obtain ⟨h1, h2⟩ := Bool.and_eq_true_iff.1 h
      have hz : S.Is l (top (Val.num 0) s) (S.f (top (S.num 0) s')) := by
        match s, s', hs with
        | [], [], _ => exact num 0
        | _ :: _, _ :: _, hs => exact hs.1
      have d : S.Is l (S.aim r x y) (S.f y' - S.f x' + (Int.ofNat (S.d r) : ℤ)) :=
        is_add (is_sub hy hx fun _ => rfl) (is_num _)
      have e := ev_zero l _ h4
      have t : (S.aim r x y).t = true := by
        show (y.t && x.t && true && true) = true
        rw [h1, h2]; rfl
      rw [ev_mix, Int.cast_neg, neg_mul, ← sub_eq_add_neg, sub_eq_zero, ← d.t t] at e
      refine S.show_ _ _ _ (S.cancel _ d.q _ _ (S.h0 _) (S.cancel _ hz.q _ _ (S.h0 _) ?_))
      exact e ▸ S.scale _ d.q _ _ (sign_enough h3 hz.s (S.h0 _))
    · -- a hypothesis
      generalize useRel (c % 64) (c / 64) = r
      generalize useRest (c % 64) (c / 64) = c'
      intro h r'
      obtain ⟨h, h3⟩ := Bool.and_eq_true_iff.1 h
      obtain ⟨h1, h2⟩ := Bool.and_eq_true_iff.1 h
      have d : S.Is l (S.diff r x y) (S.f y' - S.f x' - (Int.ofNat (S.e r) : ℤ)) :=
        is_sub (is_sub hy hx fun _ => rfl) (is_num _) fun _ => rfl
      have t : (S.diff r x y).t = true := by
        show (y.t && x.t && true && true && true) = true
        rw [h1, h2]; rfl
      refine ih _ (⟨_, _, _, false⟩ :: e) _ _ _ (cons ⟨d.q, ?_, nofun⟩ he) hs h3
      show sign _ _ _ (ev l (S.diff _ x y).p)
      rw [← d.t t]
      exact S.scale _ d.q _ _ (S.use _ _ _ r')

theorem all_of {P : List α → Prop} (n : ℕ) (h : ∀ l : List α, l.length = n → P l) : all n P := by
  induction n generalizing P with
  | zero => exact h [] rfl
  | succ n ih => exact fun a => ih fun l hl => h (a :: l) (congrArg Nat.succ hl)

theorem mon_unit (x : K) (l : List K) : ∀ k : List K, mon (k ++ x :: l) (unit k.length) = x
  | [] => by
    show x ^ 1 * mon l [] = x
    rw [mon_nil, pow_one, mul_one]
  | y :: k => by
    show y ^ 0 * mon (k ++ x :: l) (unit k.length) = x
    rw [pow_zero, one_mul, mon_unit x l k]

theorem pairs_vars : ∀ (l : List α) (k : List K),
    pairs (S.Is (k ++ l.map S.f)) S.f (vars S.a l.length k.length) l
  | [], _ => trivial
  | x :: l, k => by
    have h := pairs_vars l (k ++ [S.f x])
    rw [List.append_assoc, List.length_append] at h
    have e : ev (k ++ (x :: l).map S.f) [(unit k.length, 1)] = S.f x := by
      show ((1 : ℤ) : K) * mon (k ++ S.f x :: l.map S.f) (unit k.length) + 0 = _
      rw [mon_unit, Int.cast_one, one_mul, add_zero]
    refine cons ⟨S.Q_one, ?_, fun _ => ?_⟩ h
    · show sign _ _ _ (ev _ [(unit k.length, 1)])
      rw [e]; exact S.f_sign x
    · show ((1 : ℤ) : K) * _ = ev _ [(unit k.length, 1)]
      rw [e, Int.cast_one, one_mul]

variable (S)

/-- A number proves its statement. -/
theorem Sys.calc (c : ℕ) : S.State c := by
  unfold Sys.State
  cases h : run (look S.toKind) 1000 (c / 32) (vars S.a (c % 32) 0) []
  · trivial
  · refine all_of _ fun l hl => ?_
    rw [← hl] at h
    exact run_sound (l := l.map S.f) _ _ _ [] _ [] (pairs_vars l []) trivial h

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

theorem signs_ne : ∀ r, signs r = 0 → False
  | 0 => nofun
  | 1 => nofun
  | 2 => nofun
  | 3 => nofun
  | _ + 4 => nofun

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
  use
    | 0, x, y, h => eq_use x y h
    | 1, _, _, _ => trivial
    | 2, _, _, _ => trivial
    | 3, _, _, _ => trivial
    | _ + 4, _, _, _ => trivial
  show_
    | 0, x, y, h => eq_show x y h
    | _ + 1, _, _, _ => trivial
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
    scale := fun n h s x k => match s, k with
      | 0, _ => trivial
      | 1, _ => trivial
      | 2, _ => trivial
      | _ + 3, k => (congrArg _ k).trans (mul_zero _)
    cancel := fun n h s x _ k => match s, k with
      | 0, _ => trivial
      | 1, _ => trivial
      | 2, _ => trivial
      | _ + 3, k => (mul_eq_zero.1 k).resolve_left h }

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
    use := fun
      | 0, x, y, h => eq_use x y h
      | 1, x, y, h => (sub_zero' (y - x)).ge.trans' (sub_nonneg.2 h)
      | 2, x, y, h => (sub_zero' (y - x)).ge.trans_lt' (sub_pos.2 h)
      | 3, x, y, h => (sub_zero' (y - x)).ge.trans_lt' (sub_pos.2 (lt_of_not_ge h))
      | _ + 4, x, y, h => (sub_zero' (y - x)).ge.trans' (sub_nonneg.2 (le_of_not_gt h))
    show_ := fun
      | 0, x, y, h => eq_show x y h
      | 1, x, y, h => sub_nonneg.1 (h.trans_eq (add_zero' (y - x)))
      | 2, x, y, h => sub_pos.1 (h.trans_eq (add_zero' (y - x)))
      | 3, x, y, h => not_le_of_gt (sub_pos.1 (h.trans_eq (add_zero' (y - x))))
      | _ + 4, x, y, h => not_lt_of_ge (sub_nonneg.1 (h.trans_eq (add_zero' (y - x))))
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
    scale := fun n h s x k => match s, k with
      | 0, _ => trivial
      | 1, k => mul_nonneg h.le k
      | 2, k => mul_pos h k
      | _ + 3, k => (congrArg _ k).trans (mul_zero _)
    cancel := fun n h s x _ k => match s, k with
      | 0, _ => trivial
      | 1, k => le_of_mul_le_mul_left ((mul_zero _).trans_le k) h
      | 2, k => lt_of_mul_lt_mul_left ((mul_zero _).trans_lt k) h.le
      | _ + 3, k => (mul_eq_zero.1 k).resolve_left h.ne' }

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

theorem wholeShow_ne : ∀ r, wholeShow r = 0 → False
  | 0 => nofun
  | _ + 1 => nofun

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
    use := fun
      | 0, x, y, h => eq_use x y h
      | 1, x, y, h => (oring ℤ).use 1 x y h
      | 2, x, y, h => int_use h
      | 3, x, y, h => int_use (Int.not_le.1 h)
      | _ + 4, x, y, h => (oring ℤ).use 1 x y (Int.not_lt.1 h)
    show_ := fun
      | 0, x, y, h => eq_show x y h
      | 1, x, y, h => int_show h
      | 2, x, y, h => (oring ℤ).show_ 2 x y h
      | 3, x, y, h => Int.not_le.2 ((oring ℤ).show_ 2 x y h)
      | _ + 4, x, y, h => Int.not_lt.2 (int_show h) }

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
    use := fun
      | 0, x, y, h => eq_use (x : ℤ) y (Int.ofNat_inj.2 h)
      | 1, x, y, h => int.use 1 x y (Int.ofNat_le.2 h)
      | 2, x, y, h => int.use 2 x y (Int.ofNat_lt.2 h)
      | 3, x, y, h => int.use 2 x y (Int.ofNat_lt.2 (Nat.not_le.1 h))
      | _ + 4, x, y, h => int.use 1 x y (Int.ofNat_le.2 (Nat.not_lt.1 h))
    show_ := fun
      | 0, x, y, h => Int.ofNat_inj.1 (eq_show (x : ℤ) y h)
      | 1, x, y, h => Int.ofNat_le.1 (int.show_ 1 x y h)
      | 2, x, y, h => Int.ofNat_lt.1 (int.show_ 2 x y h)
      | 3, x, y, h => Nat.not_le.2 (Int.ofNat_lt.1 (int.show_ 2 x y h))
      | _ + 4, x, y, h => Nat.not_lt.2 (Int.ofNat_le.1 (int.show_ 1 x y h)) }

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
