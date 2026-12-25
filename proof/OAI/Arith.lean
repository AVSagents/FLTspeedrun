import Mathlib.Algebra.Field.IsField
import Mathlib.Algebra.Order.Ring.Int
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Data.Nat.Cast.Order.Ring
import Mathlib.Data.Nat.Factors
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.Basic.Real.Basic

/-!
# Checking arithmetic certificates by kernel reduction

Each certificate is a natural number. Its low five bits give the number of variables.
The remaining bits describe a stack program that constructs a proposition and checks it
at the same time. `State` is always true: a failed check yields `True` rather than the
requested relation. To prove a particular statement the kernel must also verify that the
program's proposition is definitionally equal to that statement.

We mark the evaluator's definitions `abbrev` so that conversion unfolds the interpreter
before expanding the mathematical terms supplied as arguments to the certificate.
-/

namespace ShortFLT.Arith
noncomputable section
universe u v

/-- The first value if `b` holds, else the second one. -/
abbrev pick {τ : Sort u} (b : Bool) (x y : τ) : τ := Bool.rec y x b

theorem pick_ind {A B : Prop} (b : Bool) (h : b = true → A) (k : B) : pick b A B :=
  Bool.rec (fun _ => k) (fun h => h rfl) b h

theorem pick_apply {α : Sort u} {x y : α} {P : α → Prop} (b : Bool)
    (h : b = true → P x) (k : P y) : P (pick b x y) := by cases b; exact k; exact h rfl

theorem threeCases {P : ℕ → Prop} (a : P 0) (b : P 1) (c : ∀ n, P (n + 2)) : ∀ i, P i :=
  Nat.rec a fun i _ => Nat.rec (motive := fun j => P (j + 1)) b (fun j _ => c j) i

theorem pick_iff {a b c : Prop} (h : a ↔ b) (k : b ↔ c) (i : Bool) : pick i a b ↔ c :=
  Bool.rec k (h.trans k) i

/-! ### Sparse polynomials

Variable `i` is represented by the `i`th prime. Multiplication of monomial codes therefore
adds exponents. A monoid homomorphism `φ` assigns values to these codes.
-/

abbrev Poly := List (ℕ × ℤ)

/-- Add a single monomial to the accumulator, combining like terms. -/
abbrev put (m : ℕ) (c : ℤ) (p : Poly) : Poly :=
  List.rec [(m, c)] (fun t l ih => pick (Nat.beq m t.1) ((m, Int.add c t.2) :: l) (t :: ih)) p

abbrev zero (p : Poly) : Bool :=
  List.rec true (fun t _ ih =>
    pick (Int.rec (fun n => Nat.beq n (nat_lit 0)) (fun _ => false) t.2) ih false) p

section
variable {K : Type v} [CommRing K] (φ : ℕ →* K)

def ev (p : Poly) : K := List.rec 0 (fun t _ ih => t.2 * φ t.1 + ih) p

theorem ev_put (m : ℕ) (c : ℤ) (p : Poly) : ev φ (put m c p) = c * φ m + ev φ p := by
  induction p with
  | nil => rfl
  | cons t p ih =>
    show ev φ (pick (Nat.beq m t.1) ((m, Int.add c t.2) :: p) (t :: put m c p)) = _ + (_ + ev φ p)
    refine pick_apply (P := fun z => ev φ z = _ + (_ + ev φ p)) _ (fun h => ?_)
      ((congrArg _ ih).trans (add_left_comm _ _ _))
    refine .trans ?_ (add_assoc _ _ _)
    exact congrArg (· + _) (((congrArg (· * _) (Int.cast_add _ _)).trans (add_mul _ _ _)).trans
      (congrArg _ (congrArg _ (congrArg φ (Nat.eq_of_beq_eq_true h)))))

theorem eq_zero_of_test (c : ℤ) :
    Int.rec (fun n => Nat.beq n (nat_lit 0)) (fun _ => false) c = true → c = 0 :=
  Int.rec (motive := fun c =>
      Int.rec (fun n => Nat.beq n (nat_lit 0)) (fun _ => false) c = true → c = 0)
    (fun _ e => congrArg Int.ofNat (Nat.eq_of_beq_eq_true e)) (fun _ => Bool.noConfusion) c

theorem ev_zero (p : Poly) (h : zero p = true) : ev φ p = 0 := by
  induction p with
  | nil => rfl
  | cons t p ih =>
    have h := Bool.and_eq_true_iff.1 h
    have e : (t.2 : K) = 0 := (congrArg _ (eq_zero_of_test _ h.1)).trans Int.cast_zero
    exact (congrArg₂ (· + ·) ((congrArg (· * _) e).trans (zero_mul _)) (ih h.2)).trans
      (zero_add _)

end

/-! ### Values -/

/-- An entry stores a scaled polynomial, sign information and, optionally, a source term. -/
structure Val (α : Type u) where
  /-- If the value is `y`, `accum m c r` adds `c * φ m * (den * y)` to `r`. -/
  accum : ℕ → ℤ → Poly → Poly
  den : ℕ
  /-- Indices 0, 1 and 2 stand for zero, nonnegative and positive. -/
  signs : ℕ → Bool
  isTerm : Bool
  term : α

abbrev flags (x y z : Bool) (i : ℕ) : Bool := Nat.rec x (fun i _ => Nat.rec y (fun _ _ => z) i) i

/-- A numeral as it is written in statements. -/
abbrev lit {α : Type u} [NatCast α] [Zero α] [One α] (k : ℕ) : α :=
  Nat.rec 0 (fun k _ => Nat.rec 1 (fun k _ => OfNat.ofNat (Nat.add k (nat_lit 2))) k) k

/-- Interpret a sign index: zero, nonnegative (`P`), or positive (`R`). -/
def Sign {K : Type v} [Zero K] (P R : K → Prop) (y : K) (i : ℕ) : Prop :=
  Nat.rec (y = 0) (fun i _ => Nat.rec (P y) (fun _ _ => R y) i) i

/-- An arithmetic system maps the source semiring `X` into the ring `Y` used to evaluate
polynomials. In unordered rings only equality matters, so `P` and `R` are both `True`. -/
structure Sys where
  X : Type u
  Y : Type u
  [semiring : CommSemiring X]
  [ring : CommRing Y]
  f : X →+* Y
  /-- Nonnegativity in ordered systems. -/
  P : Y → Prop
  /-- Positivity in ordered systems. -/
  R : Y → Prop
  subOp : X → X → X
  divOp : X → X → X
  negOp : X → X
  invOp : X → X
  rel : Bool → ℕ → X → X → Prop
  /-- These flags distinguish genuine operations from placeholders. -/
  hasNeg : Bool
  hasInv : Bool
  /-- Natural factors that can be cancelled when checking a sign. -/
  canCancel : ℕ → Bool
  discrete : Bool
  nonnegVars : Bool
  num_nonneg (k : ℕ) : P ((k : ℤ) : Y)
  num_pos (k : ℕ) (h : Nat.ble 1 k = true) : R ((k : ℤ) : Y)
  nonneg_add {x y} (h : P x) (k : P y) : P (x + y)
  pos_add {x y} (h : R x) (k : P y) : R (x + y)
  nonneg_mul {x y} (h : P x) (k : P y) : P (x * y)
  pos_mul {x y} (h : R x) (k : R y) : R (x * y)
  even_pow (x k) (h : Nat.beq (Nat.mod k (nat_lit 2)) (nat_lit 0) = true) : P (x ^ k)
  weaken {x} (h : R x) : P x
  pred_nonneg (h : discrete = true) {x} (k : R x) : P (x + (-1 : ℤ))
  var_nonneg (h : nonnegVars = true) (a) : P (f a)
  map_neg (h : hasNeg = true) (a) : f (negOp a) = -f a
  sub_eq (a b) : subOp a b = a + negOp b
  div_eq (a b) : divOp a b = a * invOp b
  map_inv (h : hasInv = true) (a) (d n : ℕ) (k : canCancel n = true) (e : d * f a = n) :
    n * f (invOp a) = d
  cancel (m : ℕ) (h : canCancel m = true) {y : Y} (k) (l : Sign P R (y * (m : ℤ)) k) : Sign P R y k
  rel_iff (i k a b) : rel i k a b ↔ Sign P R (f b - f a) k

attribute [local instance] Sys.semiring Sys.ring

section
variable {α : Type u} {K : Type v} [CommSemiring α] [CommRing K] (S : Sys.{u})

abbrev constant (k : ℤ) (s : ℕ → Bool) (t : Bool) (x : α) : Val α :=
  ⟨fun m c => put m (Int.mul c k), (nat_lit 1), s, t, x⟩

/-- The polynomial itself. -/
abbrev Val.poly (u : Val α) : Poly := u.accum (nat_lit 1) (Int.ofNat (nat_lit 1)) []

abbrev num (k : ℕ) : Val α :=
  constant (Int.ofNat k) (flags (Nat.beq k (nat_lit 0)) true (Nat.ble (nat_lit 1) k)) true (lit k)

/-- Cross-multiply the denominators while accumulating both numerators in one list. -/
abbrev add (u v : Val α) : Val α :=
  ⟨fun m c r => u.accum m (Int.mul c (Int.ofNat v.den)) (v.accum m (Int.mul c (Int.ofNat u.den)) r),
    Nat.mul v.den u.den,
    flags (u.signs (nat_lit 0) && v.signs (nat_lit 0)) (u.signs (nat_lit 1) && v.signs (nat_lit 1))
      (u.signs (nat_lit 2) && v.signs (nat_lit 1)), u.isTerm && v.isTerm, u.term + v.term⟩

/-- Expand only the first factor, then accumulate a multiple of the second for each term. -/
abbrev mul (u v : Val α) : Val α :=
  ⟨fun m c r => List.rec r (fun t _ ih => v.accum (Nat.mul m t.1) (Int.mul c t.2) ih) u.poly,
    Nat.mul u.den v.den,
    flags (u.signs (nat_lit 0))
      (u.signs (nat_lit 0) || (u.signs (nat_lit 1) && v.signs (nat_lit 1)))
      (u.signs (nat_lit 2) && v.signs (nat_lit 2)), u.isTerm && v.isTerm, u.term * v.term⟩

/-- The same number, with other facts and another term. -/
abbrev relabel (u : Val α) (s : ℕ → Bool) (t : Bool) (x : α) : Val α := ⟨u.accum, u.den, s, t, x⟩

abbrev noSigns (_ : ℕ) : Bool := false

abbrev neg (u : Val S.X) : Val S.X :=
  ⟨fun m c => u.accum m (Int.neg c), u.den, flags (u.signs (nat_lit 0)) (u.signs (nat_lit 0)) false,
    S.hasNeg && u.isTerm, S.negOp u.term⟩

abbrev sub (u v : Val S.X) : Val S.X :=
  (fun w => relabel w noSigns w.isTerm (S.subOp u.term v.term)) (add u (neg S v))

/-- The difference of two terms. -/
abbrev diff (u v : Val S.X) : Val S.X := add v (neg S u)

abbrev predecessor (u : Val S.X) : Val S.X :=
  relabel (add u (constant (-1) noSigns false u.term))
    (fun i => Nat.beq i (nat_lit 1) && (S.discrete && u.signs (nat_lit 2))) false u.term

abbrev powVal (u : Val α) (k : ℕ) : Val α :=
  relabel (Nat.rec (num (nat_lit 1)) (fun _ w => mul w u) k)
    (fun i => Nat.beq i (nat_lit 1) && Nat.beq (Nat.mod k (nat_lit 2)) (nat_lit 0))
    u.isTerm (u.term ^ k)

/-- The first coefficient. -/
abbrev firstCoeff (p : Poly) : ℕ :=
  List.rec (nat_lit 0) (fun t _ _ => Int.rec (fun n => n) (fun _ => (nat_lit 0)) t.2) p

/-- Invert only after checking that the numerator is a cancellable natural constant. -/
abbrev inv (u : Val S.X) : Val S.X :=
  (fun b => relabel (pick b
    ⟨fun m c => put m (Int.mul c (Int.ofNat u.den)), firstCoeff u.poly, noSigns, false, u.term⟩
    (num (nat_lit 0))) noSigns b (S.invOp u.term))
    (S.hasInv && (u.isTerm && (S.canCancel (firstCoeff u.poly) &&
      zero (put (nat_lit 1) (-(firstCoeff u.poly : ℤ)) u.poly))))

abbrev div (u v : Val S.X) : Val S.X :=
  (fun w => relabel w noSigns w.isTerm (S.divOp u.term v.term)) (mul u (inv S v))

/-! ### The stack machine -/

/-- The environment passes a selected entry directly to the next step. -/
abbrev Env (α : Type u) := ℕ → (Val α → Prop) → Prop

abbrev Run (α : Type u) := ℕ → Env α → List (Val α) → Prop

abbrev cons {τ : Type u} (x : τ) (s : ℕ → τ) (i : ℕ) : τ := Nat.rec x (fun i _ => s i) i

abbrev extend (x : Val α) (e : Env α) : Env α :=
  fun i k => Nat.rec (k x) (fun i _ => e i k) i

/-- Popping an empty stack returns `True`. -/
abbrev pop {V : Type u} (s : List V) (k : V → List V → Prop) : Prop :=
  List.rec True (fun x s _ => k x s) s

abbrev unary (op : Val α → Val α) (go : Run α) : Run α := fun c e s =>
  pop s fun y s => go c e (op y :: s)

abbrev binary (op : Val α → Val α → Val α) (go : Run α) : Run α := fun c e s =>
  pop s fun y s => pop s fun x s => go c e (op x y :: s)

abbrev getVar (d : ℕ) (go : Run α) : Run α := fun c e s =>
  e (Nat.mod c d) fun x => go (Nat.div c d) e (x :: s)

abbrev pushNum (k : ℕ) (go : Run α) : Run α := fun c e s => go c e (num k :: s)

/-- A large numeral begins with its number of base-eight digits, stored in six bits. -/
abbrev pushBig (go : Run α) : Run α := fun c =>
  let d := Nat.pow (nat_lit 8) (Nat.mod c (nat_lit 64))
  let c := Nat.div c (nat_lit 64)
  pushNum (Nat.mod c d) go (Nat.div c d)

abbrev power (go : Run α) : Run α := fun c =>
  unary (fun u => powVal u (Nat.mod c (nat_lit 64))) go (Nat.div c (nat_lit 64))

/-- Read one binary digit. -/
abbrev node (A B : Run α → Run α) (go : Run α) : Run α := fun c e s =>
  pick (Nat.beq (Nat.mod c (nat_lit 2)) (nat_lit 0)) (A go (Nat.div c (nat_lit 2)) e s)
    (B go (Nat.div c (nat_lit 2)) e s)

/-- Assume a relation and record the sign of the difference in the environment. -/
abbrev assumeRel (i : Bool) (k : ℕ) (go : Run S.X) : Run S.X := fun c e s =>
  pop s fun y s => pop s fun x s => pick (x.isTerm && y.isTerm)
    (S.rel i k x.term y.term → go c (extend (relabel (diff S x y)
      (fun j => Nat.beq j k || Nat.beq j (nat_lit 1)) false y.term) e) s) True

/-- Transfer the sign of `z` to `w` by checking `(c + 1) * w = z` after clearing denominators. -/
abbrev checkSign (w z : Val S.X) (j c : ℕ) : Bool :=
  let u := add (mul w (constant (Int.ofNat (Nat.succ c)) noSigns false z.term)) (neg S z)
  z.signs j && (S.canCancel (Nat.succ c) && (S.canCancel u.den && zero u.poly))

abbrev finish (i : Bool) (k : ℕ) (test : Val S.X → Val S.X → ℕ → Bool)
    (_ : Run S.X) : Run S.X := fun c _ s =>
  pop s fun y s => pop s fun x s => pop s fun z _ =>
  pick (x.isTerm && y.isTerm && test (diff S x y) z c) (S.rel i k x.term y.term) True

abbrev goal (i : Bool) (k : ℕ) : Run S.X → Run S.X :=
  finish S i k fun w z c => checkSign S w z k c

/-- For natural numbers and integers, `0 < y - x + 1` suffices to show `x ≤ y`. -/
abbrev discreteGoal (i : Bool) : Run S.X → Run S.X :=
  finish S i (nat_lit 1) fun w z c =>
    S.discrete && checkSign S (add w (num (nat_lit 1))) z (nat_lit 2) c

section
local notation "α" => S.X

/-- Binary prefix code for the stack instructions. `node` reads the next low bit. -/
abbrev tree : Run α → Run α :=
  node
    (getVar (nat_lit 8))
    (node
      (node
        (binary add)
        (node
          (node
            (pushNum (nat_lit 1))
            (node
              (node
                (node (discreteGoal S false) (goal S false (nat_lit 2)))
                (binary (div S)))
              pushBig))
          (node
            (binary (sub S))
            (node
              (node
                (unary fun u => powVal u (nat_lit 2))
                (node
                  (node
                    power
                    (node
                      (node
                        (assumeRel S true (nat_lit 2))
                        (node
                          (unary (inv S))
                          (node
                            (node (goal S true (nat_lit 2)) (discreteGoal S true))
                            (assumeRel S true (nat_lit 1)))))
                      (unary (predecessor S))))
                  (assumeRel S false (nat_lit 2))))
              (unary (neg S))))))
      (node
        (binary mul)
        (node
          (node
            (assumeRel S false (nat_lit 0))
            (node (assumeRel S false (nat_lit 1)) (pushNum (nat_lit 0))))
          (node
            (getVar (nat_lit 32))
            (node
              (pushNum (nat_lit 2))
              (node (goal S false (nat_lit 0)) (goal S false (nat_lit 1))))))))
end

abbrev run (n : ℕ) : Run S.X := Nat.rec (fun _ _ _ => True) (fun _ go => tree S go) n

/-- The first 32 primes, packed in little-endian order, one byte per entry. -/
abbrev primes (i : ℕ) : ℕ :=
  Nat.mod (Nat.shiftRight (nat_lit
    0x837f716d6b67656159534f4947433d3b352f2b29251f1d1713110d0b07050302)
    (Nat.mul (nat_lit 8) i)) (nat_lit 256)

abbrev env (v : ℕ → S.X) : Env S.X := fun i k =>
  pick (Nat.ble i (nat_lit 31))
    (k ⟨fun m c => put (Nat.mul m (primes i)) c, (nat_lit 1),
      fun j => Nat.beq j (nat_lit 1) && S.nonnegVars, true, v i⟩) (k (num (nat_lit 0)))

/-- Quantify over `n` variables, supplying zero at unused indices. -/
abbrev all (n : ℕ) (P : (ℕ → α) → Prop) : Prop :=
  Nat.rec (fun P => P fun _ => 0) (fun _ ih P => ∀ a, ih fun v => P (cons a v)) n P

/-- The proposition decoded from a certificate, with a fixed instruction limit. -/
abbrev State (c : ℕ) : Prop := all (Nat.mod c (nat_lit 32)) fun v =>
  run S (nat_lit 1000) (Nat.div c (nat_lit 32)) (env S v) []

/-! ### Correctness of the polynomial operations -/

variable (φ : ℕ →* S.Y)

/-- The accumulator, sign flags and source term of `u` all describe the same value `y`. -/
structure Represents (u : Val S.X) (y : S.Y) : Prop where
  eval m (c : ℤ) r : ev φ (u.accum m c r) = c * φ m * (u.den * y) + ev φ r
  sign i (h : u.signs i = true) : Sign S.P S.R y i
  term_eq (h : u.isTerm = true) : S.f u.term = y

variable {S φ}

theorem is_relabel {u : Val S.X} {y : S.Y} (h : Represents S φ u y)
    {s : ℕ → Bool} {t : Bool} {x : S.X}
    (hs : ∀ i, s i = true → Sign S.P S.R y i) (ht : t = true → S.f x = y) :
    Represents S φ (relabel u s t x) y :=
  ⟨h.eval, hs, ht⟩

theorem flags_sound {P R : K → Prop} {y : K} {a b c : Bool} (h : a = true → y = 0)
    (k : b = true → P y) (l : c = true → R y) (i : ℕ) : flags a b c i = true → Sign P R y i :=
  Nat.rec h (fun i _ => Nat.rec k (fun _ _ => l) i) i

theorem andLeft {a b : Bool} (h : (a && b) = true) : a = true := (Bool.and_eq_true_iff.1 h).1
theorem andRight {a b : Bool} (h : (a && b) = true) : b = true := (Bool.and_eq_true_iff.1 h).2

theorem shifted (c k : ℤ) (w : K) : ((c * k : ℤ) : K) * w = c * w * k :=
  (congrArg (· * w) (Int.cast_mul _ _)).trans (mul_right_comm _ _ _)

theorem insert_const (k : ℤ) {y : S.Y} (h : (k : S.Y) = y) (m : ℕ) (c : ℤ) (r : Poly) :
    ev φ (put m (Int.mul c k) r) = c * φ m * y + ev φ r :=
  (ev_put φ _ _ _).trans (congrArg (· + _) ((shifted _ _ _).trans (congrArg _ h)))

theorem one_nat (x : K) : ((1 : ℕ) : K) * x = x :=
  (congrArg (· * _) Nat.cast_one).trans (one_mul _)

theorem is_constant (k : ℤ) {s : ℕ → Bool} {t : Bool} {x : S.X}
    (hs : ∀ i, s i = true → Sign S.P S.R (k : S.Y) i) (ht : t = true → S.f x = k) :
    Represents S φ (constant k s t x) k := ⟨insert_const k (one_nat _).symm, hs, ht⟩

theorem Represents.poly {u : Val S.X} {y : S.Y} (h : Represents S φ u y) :
    ev φ u.poly = u.den * y :=
  (h.eval _ _ _).trans <| (add_zero _).trans <| (congrArg (· * _)
    ((congrArg₂ (· * ·) (Int.cast_one (R := S.Y)) (map_one φ)).trans (one_mul _))).trans (one_mul _)

theorem f_lit (k : ℕ) : S.f (lit k) = ((k : ℤ) : S.Y) := by
  refine .trans ?_ ((map_natCast S.f k).trans (Int.cast_natCast k).symm)
  exact congrArg _ (Nat.rec Nat.cast_zero.symm
    (fun k _ => Nat.rec Nat.cast_one.symm (fun k _ => rfl) k) k)

theorem is_num (k : ℕ) : Represents S φ (num k) ((k : ℤ) : S.Y) :=
  is_constant k (flags_sound (fun h => by rw [Nat.eq_of_beq_eq_true h]; exact Int.cast_zero)
    (fun _ => S.num_nonneg k) (S.num_pos k)) fun _ => f_lit k

variable {u v : Val S.X} {y z : S.Y}

theorem scaled (h : Represents S φ u y) (a d : ℕ) (e : a * u.den = d) (m c r) :
    ev φ (u.accum m (Int.mul c (Int.ofNat a)) r) = c * φ m * ((d : S.Y) * y) + ev φ r :=
  (h.eval _ _ _).trans <| congrArg (· + _) <|
    (congrArg (· * _) ((shifted c (a : ℤ) (φ m)).trans (congrArg _ (Int.cast_natCast _)))).trans
    ((mul_assoc _ _ _).trans (congrArg _ ((mul_assoc _ _ _).symm.trans
      (congrArg (· * _) ((Nat.cast_mul _ _).symm.trans (congrArg _ e))))))

theorem zero_nonneg : S.P 0 := Int.cast_zero (R := S.Y) ▸ S.num_nonneg 0

theorem is_add (h : Represents S φ u y) (k : Represents S φ v z) :
    Represents S φ (add u v) (y + z) where
  eval _ _ _ := (scaled h v.den _ rfl _ _ _).trans <|
    (congrArg _ (scaled k u.den _ (Nat.mul_comm _ _) _ _ _)).trans <|
    (add_assoc _ _ _).symm.trans <| congrArg (· + _) <|
      (mul_add _ _ _).symm.trans (congrArg _ (mul_add _ _ _).symm)
  sign := flags_sound
    (fun i => (congr (congrArg _ (h.sign 0 (andLeft i)))
      (k.sign 0 (andRight i))).trans (add_zero 0))
    (fun i => S.nonneg_add (h.sign 1 (andLeft i)) (k.sign 1 (andRight i)))
    (fun i => S.pos_add (h.sign 2 (andLeft i)) (k.sign 1 (andRight i)))
  term_eq i := (map_add S.f _ _).trans
    (congr (congrArg _ (h.term_eq (andLeft i))) (k.term_eq (andRight i)))

theorem weigh (φ : ℕ →* K) (m n : ℕ) (c d : ℤ) :
    ((c * d : ℤ) : K) * φ (m * n) = c * φ m * (d * φ n) :=
  (congrArg₂ (· * ·) (Int.cast_mul _ _) (map_mul _ _ _)).trans (mul_mul_mul_comm _ _ _ _)

theorem times_ev (h : Represents S φ u y) (m : ℕ) (c : ℤ) (r p : Poly) :
    ev φ (List.rec r (fun t _ ih => u.accum (Nat.mul m t.1) (Int.mul c t.2) ih) p) =
      c * φ m * ev φ p * (u.den * y) + ev φ r := by
  induction p with
  | nil => exact (zero_add _).symm.trans (congrArg (· + _) ((zero_mul _).symm.trans
      (congrArg (· * _) (mul_zero _).symm)))
  | cons t p ih =>
    exact (h.eval _ _ _).trans <|
      (congrArg₂ (· + ·) (congrArg (· * _) (weigh φ _ _ _ _)) ih).trans <|
      (add_assoc _ _ _).symm.trans <| congrArg (· + _) <|
        (add_mul _ _ _).symm.trans (congrArg (· * _) (mul_add _ _ _).symm)

theorem is_mul (h : Represents S φ u y) (k : Represents S φ v z) :
    Represents S φ (mul u v) (y * z) where
  eval m c r := (times_ev k _ _ _ _).trans <| congrArg (· + _) <|
    (mul_assoc _ _ _).trans <| congrArg _ <|
      (congrArg (· * _) h.poly).trans ((mul_mul_mul_comm _ _ _ _).trans
        (congrArg (· * _) (Nat.cast_mul _ _).symm))
  sign := by
    have h0 (i : u.signs 0 = true) : y * z = 0 := (congrArg (· * z) (h.sign 0 i)).trans (zero_mul z)
    refine flags_sound h0 (fun i => ?_)
      fun i => S.pos_mul (h.sign 2 (andLeft i)) (k.sign 2 (andRight i))
    refine (Bool.or_eq_true_iff.1 i).elim (fun i => ?_)
      (fun i => S.nonneg_mul (h.sign 1 (andLeft i)) (k.sign 1 (andRight i)))
    exact h0 i ▸ zero_nonneg
  term_eq i := (map_mul S.f _ _).trans
    (congr (congrArg _ (h.term_eq (andLeft i))) (k.term_eq (andRight i)))

theorem is_neg (h : Represents S φ u y) : Represents S φ (neg S u) (-y) where
  eval m c r := (h.eval _ _ _).trans <| congrArg (· + _) <|
    (congrArg (· * _) ((congrArg (· * _) (Int.cast_neg _)).trans (neg_mul _ _))).trans <|
    (neg_mul _ _).trans <| (mul_neg _ _).symm.trans <| congrArg _ (mul_neg _ _).symm
  sign := by
    have h0 (i : u.signs 0 = true) : -y = 0 := (congrArg _ (h.sign 0 i)).trans neg_zero
    exact flags_sound h0 (fun i => h0 i ▸ zero_nonneg) Bool.noConfusion
  term_eq i := (S.map_neg (andLeft i) _).trans (congrArg Neg.neg (h.term_eq (andRight i)))

theorem is_diff (h : Represents S φ u y) (k : Represents S φ v z) :
    Represents S φ (diff S u v) (z - y) :=
  (sub_eq_add_neg z y) ▸ is_add k (is_neg h)

theorem is_sub (h : Represents S φ u y) (k : Represents S φ v z) :
    Represents S φ (sub S u v) (y + -z) :=
  have l := is_add h (is_neg k)
  is_relabel l (fun _ => Bool.noConfusion) fun i =>
    (congrArg S.f (S.sub_eq _ _)).trans (l.term_eq i)

theorem is_predecessor (h : Represents S φ u y) : Represents S φ (predecessor S u) (y + (-1 : ℤ)) :=
  is_relabel (is_add h (is_constant (-1) (fun _ => Bool.noConfusion) Bool.noConfusion))
    (fun _ i => by
    rw [Nat.eq_of_beq_eq_true (andLeft i)]
    exact S.pred_nonneg (andLeft (andRight i)) (h.sign 2 (andRight (andRight i)))) Bool.noConfusion

theorem is_pow (h : Represents S φ u y) (k : ℕ) : Represents S φ (powVal u k) (y ^ k) := by
  refine is_relabel ?_ (fun _ i => ?_)
    fun i => (map_pow S.f _ _).trans (congrArg (· ^ k) (h.term_eq i))
  · induction k with
    | zero => exact ((congrArg _ (pow_zero y)).trans (congrArg _ Int.cast_one.symm)).mpr (is_num 1)
    | succ k ih => exact (congrArg _ (pow_succ y k)).mpr (is_mul ih h)
  · rw [Nat.eq_of_beq_eq_true (andLeft i)]; exact S.even_pow y k (andRight i)

theorem read_const {p : Poly} (m : ℕ) (h : zero (put 1 (-(m : ℤ)) p) = true) :
    ev φ p = m := by
  have t := (ev_put φ _ _ _).symm.trans (ev_zero φ _ h)
  have e : ((-(m : ℤ) : ℤ) : S.Y) * φ 1 = -m :=
    (congrArg₂ (· * ·) ((Int.cast_neg _).trans (congrArg _ (Int.cast_natCast _)))
      (map_one φ)).trans (mul_one _)
  exact (neg_add_eq_zero.mp ((congrArg (· + _) e.symm).trans t)).symm

theorem is_inv (h : Represents S φ u y) : ∃ z, Represents S φ (inv S u) z := by
  unfold inv
  cases i : (S.hasInv && (u.isTerm && (S.canCancel (firstCoeff u.poly) &&
      zero (put 1 (-(firstCoeff u.poly : ℤ)) u.poly))))
  · exact ⟨_, is_relabel (is_num 0) (fun _ => Bool.noConfusion) Bool.noConfusion⟩
  · have j := andRight (andRight i)
    have e := (congrArg ((u.den : S.Y) * ·) (h.term_eq (andLeft (andRight i)))).trans h.poly.symm
    have l := S.map_inv (andLeft i) _ _ _ (andLeft j) (e.trans (read_const _ (andRight j)))
    exact ⟨_, insert_const _ ((Int.cast_natCast _).trans l.symm),
      fun _ => Bool.noConfusion, fun _ => rfl⟩

theorem is_div (h : Represents S φ u y) (k : Represents S φ v z) :
    ∃ z, Represents S φ (div S u v) z :=
  (is_inv k).elim fun _ l => ⟨_, is_relabel (is_mul h l) (fun _ => Bool.noConfusion) fun i =>
    (congrArg S.f (S.div_eq _ _)).trans ((is_mul h l).term_eq i)⟩

/-! ### Soundness of the stack machine -/

/-- A stack entry is valid when it represents some value. -/
def Valid (v : Val S.X) : Prop := ∃ y, Represents S φ v y

/-- Looking up an entry may invoke the continuation only with a valid value. -/
def ValidEnv (e : Env S.X) : Prop :=
  ∀ i k, (∀ x, Valid (S := S) (φ := φ) x → k x) → e i k

def All {V : Type u} (P : V → Prop) : List V → Prop :=
  List.rec True fun x _ ih => P x ∧ ih

def Correct (go : Run S.X) : Prop :=
  ∀ c e s, ValidEnv (S := S) (φ := φ) e → All (Valid (S := S) (φ := φ)) s → go c e s

/-- A sound instruction takes a correct continuation to another correct continuation. -/
def Sound (A : Run S.X → Run S.X) : Prop :=
  ∀ go, Correct (S := S) (φ := φ) go → Correct (S := S) (φ := φ) (A go)

theorem pop_ok {V : Type u} {s : List V} {P : V → Prop} {k : V → List V → Prop}
    (h : All P s) (f : ∀ x s, P x → All P s → k x s) : pop s k := by
  cases s with
  | nil => trivial
  | cons => exact f _ _ h.1 h.2

theorem extend_ok {e : Env S.X} {x : Val S.X} (h : Valid (S := S) (φ := φ) x)
    (he : ValidEnv (S := S) (φ := φ) e) : ValidEnv (S := S) (φ := φ) (extend x e) :=
  fun i k f => Nat.rec (f _ h) (fun j _ => he j k f) i

theorem node_sound {A B : Run S.X → Run S.X} (h : Sound (S := S) (φ := φ) A)
    (k : Sound (S := S) (φ := φ) B) : Sound (S := S) (φ := φ) (node A B) :=
  fun go i _ e s he hs => pick_ind _ (fun _ => h go i _ e s he hs) (k go i _ e s he hs)

theorem var_ok (d : ℕ) : Sound (S := S) (φ := φ) (getVar d) :=
  fun _ ih _ _ _ he hs => he _ _ fun _ h => ih _ _ _ he ⟨h, hs⟩

theorem num_ok (k : ℕ) : Sound (S := S) (φ := φ) (pushNum k) :=
  fun _ ih _ _ _ he hs => ih _ _ _ he ⟨⟨_, is_num _⟩, hs⟩

theorem big_ok : Sound (S := S) (φ := φ) pushBig := fun _ ih _ => num_ok _ _ ih _

theorem unary_ok {op : Val S.X → Val S.X}
    (f : ∀ {u y}, Represents S φ u y → Valid (S := S) (φ := φ) (op u)) :
    Sound (S := S) (φ := φ) (unary op) := fun _ ih _ _ _ he hs =>
  pop_ok hs fun _ _ h t => ih _ _ _ he ⟨h.elim (fun _ p => f p), t⟩

theorem binary_ok {op : Val S.X → Val S.X → Val S.X}
    (f : ∀ {u v y z}, Represents S φ u y → Represents S φ v z → Valid (S := S) (φ := φ) (op u v)) :
    Sound (S := S) (φ := φ) (binary op) := fun _ ih _ _ _ he hs =>
  pop_ok hs fun _ _ b t => pop_ok t fun _ _ a t =>
    ih _ _ _ he ⟨a.elim (fun _ h => b.elim fun _ k => f h k), t⟩

theorem pow_ok (k : ℕ) : Sound (S := S) (φ := φ) (unary fun x => powVal x k) :=
  unary_ok fun h => ⟨_, is_pow h k⟩

theorem power_ok : Sound (S := S) (φ := φ) power := fun _ ih _ => pow_ok _ _ ih _

theorem weaken_sign (x : S.Y) : ∀ i, Sign S.P S.R x i → S.P x := by
  refine threeCases ?_ (fun h => h) (fun _ => S.weaken)
  exact fun h => (show x = 0 from h) ▸ zero_nonneg

theorem represents_term (h : Valid (S := S) (φ := φ) u) (k : u.isTerm = true) :
    Represents S φ u (S.f u.term) :=
  h.elim fun _ p => (p.term_eq k) ▸ p

theorem represents_diff (h : Valid (S := S) (φ := φ) u) (k : Valid (S := S) (φ := φ) v)
    (t : (u.isTerm && v.isTerm) = true) : Represents S φ (diff S u v) (S.f v.term - S.f u.term) :=
  is_diff (represents_term h (andLeft t)) (represents_term k (andRight t))

theorem hyp_sound (i : Bool) (k : ℕ) : Sound (S := S) (φ := φ) (assumeRel S i k) := by
  intro go ih c e s he hs
  refine pop_ok hs fun _ _ b t => pop_ok t fun _ _ a t => ?_
  refine pick_ind _ (fun q r => ?_) trivial
  refine ih _ _ _ (extend_ok
    ⟨_, is_relabel (represents_diff a b q) (fun j h => ?_) Bool.noConfusion⟩ he) t
  have r := (S.rel_iff _ _ _ _).1 r
  exact (Bool.or_eq_true_iff.1 h).elim (fun x => Nat.eq_of_beq_eq_true x ▸ r)
    fun x => by rw [Nat.eq_of_beq_eq_true x]; exact weaken_sign (S := S) _ k r

theorem vanish (h : Represents S φ u y) (k : (S.canCancel u.den && zero u.poly) = true) :
    y = 0 := by
  refine S.cancel u.den (andLeft k) 0 ?_
  show y * ((u.den : ℤ) : S.Y) = 0
  exact (congrArg _ (Int.cast_natCast _)).trans ((mul_comm _ _).trans
    (h.poly.symm.trans (ev_zero φ _ (andRight k))))

theorem checkSign_ok {w z : Val S.X} {y x : S.Y}
    (hw : Represents S φ w y) (hz : Represents S φ z x) {j c : ℕ}
    (h : checkSign S w z j c = true) : Sign S.P S.R y j := by
  have l := is_diff hz (is_mul hw
      (is_constant (Nat.succ c : ℕ) (s := noSigns) (t := false) (x := z.term)
    (fun _ => Bool.noConfusion) Bool.noConfusion))
  have e := vanish l (andRight (andRight h))
  exact S.cancel _ (andLeft (andRight h)) _ (sub_eq_zero.1 e ▸ hz.sign j (andLeft h))

theorem finish_sound {i : Bool} {k : ℕ} {test : Val S.X → Val S.X → ℕ → Bool}
    (f : ∀ {u v y z c}, Represents S φ u y → Represents S φ v z →
      test u v c = true → Sign S.P S.R y k) :
    Sound (S := S) (φ := φ) (finish S i k test) := by
  intro go ih c e s he hs
  refine pop_ok hs fun _ _ b t => pop_ok t fun _ _ a t => pop_ok t fun _ _ z _ => ?_
  refine pick_ind _ (fun q => (S.rel_iff _ _ _ _).2 ?_) trivial
  exact z.elim fun _ h => f (represents_diff a b (andLeft q)) h (andRight q)

theorem goal_sound (i : Bool) (k : ℕ) : Sound (S := S) (φ := φ) (goal S i k) :=
  finish_sound fun a b q => checkSign_ok a b q

theorem drop_one {x : S.Y} (w : S.discrete = true) (h : S.R (x + (1 : ℤ))) : S.P x :=
  (congrArg S.P ((congrArg (x + ((1 : ℤ) : S.Y) + ·) (Int.cast_neg _)).trans
    (add_neg_cancel_right _ _))).mp (S.pred_nonneg w h)

theorem discreteGoal_sound (i : Bool) : Sound (S := S) (φ := φ) (discreteGoal S i) := by
  refine finish_sound fun a b q => ?_
  exact drop_one (S := S) (andLeft q) (checkSign_ok (is_add a (is_num 1)) b (andRight q))

/-- The proof follows exactly the same branching as the decoder. -/
theorem tree_sound : Sound (S := S) (φ := φ) (tree S) :=
  node_sound
    (var_ok _)
    (node_sound
      (node_sound
        (binary_ok fun a b => ⟨_, is_add a b⟩)
        (node_sound
          (node_sound
            (num_ok _)
            (node_sound
              (node_sound (node_sound (discreteGoal_sound _) (goal_sound _ _)) (binary_ok is_div))
              big_ok))
          (node_sound
            (binary_ok fun a b => ⟨_, is_sub a b⟩)
            (node_sound
              (node_sound
                (pow_ok _)
                (node_sound
                  (node_sound
                    power_ok
                    (node_sound
                      (node_sound
                        (hyp_sound _ _)
                        (node_sound
                          (unary_ok is_inv)
                          (node_sound
                            (node_sound (goal_sound _ _) (discreteGoal_sound _))
                            (hyp_sound _ _))))
                      (unary_ok fun a => ⟨_, is_predecessor a⟩)))
                  (hyp_sound _ _)))
              (unary_ok fun a => ⟨_, is_neg a⟩)))))
      (node_sound
        (binary_ok fun a b => ⟨_, is_mul a b⟩)
        (node_sound
          (node_sound (hyp_sound _ _) (node_sound (hyp_sound _ _) (num_ok _)))
          (node_sound
            (var_ok _)
            (node_sound (num_ok _) (node_sound (goal_sound _ _) (goal_sound _ _)))))))

theorem run_sound (n : ℕ) : Correct (S := S) (φ := φ) (run S n) :=
  Nat.rec (motive := fun n => Correct (S := S) (φ := φ) (run S n))
    (fun _ _ _ _ _ => trivial) (fun _ ih => tree_sound _ ih) n

/-! ### Interpreting the variables -/

/-- A multiplicative function with prescribed values at the primes. -/
def evalFactors (g : ℕ → K) (a : ℕ) : K :=
  Nat.rec 0 (fun b _ => (b.succ.primeFactorsList.map g).prod) a

def extendPrimes (g : ℕ → K) : ℕ →* K where
  toFun := evalFactors g
  map_one' := congrArg (fun l => (l.map g).prod) Nat.primeFactorsList_one
  map_mul' a b := by
    cases a with
    | zero => exact (congrArg _ (Nat.zero_mul _)).trans (zero_mul _).symm
    | succ a =>
      cases b with
      | zero => exact (mul_zero _).symm
      | succ b =>
        exact ((Nat.perm_primeFactorsList_mul
          (Nat.succ_ne_zero a) (Nat.succ_ne_zero b)).map g).prod_eq.trans
          ((congrArg List.prod (List.map_append (f := g))).trans List.prod_append)

theorem extendPrimes_prime (g : ℕ → K) {p : ℕ} (h : p.Prime) : extendPrimes g p = g p := by
  cases p with
  | zero => exact False.elim (h.ne_zero rfl)
  | succ =>
    exact (congrArg (fun l => (l.map g).prod) (Nat.primeFactorsList_prime h)).trans (mul_one _)

/-- Inverse table with five bits per entry. The chosen primes are distinct modulo 67. -/
def primeIndex (p : ℕ) : ℕ :=
  Nat.mod (Nat.shiftRight (nat_lit
    0x1f0023e80000001e000000774006f19b0017a06400561200000045c00380d6000b5200001d05308012)
    (Nat.mul (nat_lit 5) (Nat.mod p (nat_lit 67)))) (nat_lit 32)

theorem primes_ok : ∀ i ≤ 31, (primes i).Prime ∧ primeIndex (primes i) = i := by decide

theorem all_of {P : (ℕ → α) → Prop} (n : ℕ) (h : ∀ v, P v) : all n P :=
  Nat.rec (motive := fun n => ∀ P : (ℕ → α) → Prop, (∀ v, P v) → all n P)
    (fun _ h => h _) (fun _ ih _ h x => ih _ fun v => h (cons x v)) n P h

theorem env_ok (v : ℕ → S.X) :
    ValidEnv (S := S) (φ := extendPrimes fun p => S.f (v (primeIndex p))) (env S v) := by
  intro i k f
  refine pick_ind _ (fun h => f _ ?_) (f _ ⟨_, is_num 0⟩)
  have h := primes_ok i (Nat.le_of_ble_eq_true h)
  refine ⟨S.f (v i), fun m c r => (ev_put _ _ _ _).trans (congrArg (· + _) ?_), fun j t => ?_,
    fun _ => rfl⟩
  · let g := fun p => S.f (v (primeIndex p))
    have q := (extendPrimes_prime g h.1).trans (congrArg (fun j => S.f (v j)) h.2)
    exact (congrArg _ ((map_mul (extendPrimes g) _ _).trans (congrArg _ q))).trans
      ((mul_assoc _ _ _).symm.trans (congrArg _ (one_nat _).symm))
  · exact Nat.eq_of_beq_eq_true (andLeft t) ▸ S.var_nonneg (andRight t) _

variable (S)

/-- Every certificate proves the proposition it decodes to. -/
theorem sound (c : ℕ) : State S c :=
  all_of _ fun v => run_sound _ _ _ _ (env_ok v) trivial

end

/-! ### The types of numbers -/

section
variable {α : Type u} {K : Type u}

abbrev equalityOnly (_ : Bool) (i : ℕ) (a b : α) : Prop := Nat.rec (a = b) (fun _ _ => True) i

/-- The relations: equal, at most, less; and that the opposite of the last two does not hold. -/
abbrev order [LE α] [LT α] (i : Bool) (k : ℕ) (a b : α) : Prop :=
  Nat.rec (a = b) (fun k _ =>
    Nat.rec (pick i (¬b < a) (a ≤ b)) (fun _ _ => pick i (¬b ≤ a) (a < b)) k) k

theorem order_iff [LinearOrder α] [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] (f : α → K)
    (h : StrictMono f) (i : Bool) (k : ℕ) (a b : α) :
    order i k a b ↔ Sign (0 ≤ ·) (0 < ·) (f b - f a) k := by
  revert k
  refine threeCases ?_ (pick_iff not_lt (h.le_iff_le.symm.trans sub_nonneg.symm) i) (fun _ => ?_)
  · exact h.injective.eq_iff.symm.trans (eq_comm.trans sub_eq_zero.symm)
  · exact pick_iff not_le (h.lt_iff_lt.symm.trans sub_pos.symm) i

theorem inv_ok [Field α] [CharZero α] (a : α) (d n : ℕ) (k : Nat.ble 1 n = true) (e : d * a = n) :
    n * a⁻¹ = d := by
  have h : (n : α) ≠ 0 := Nat.cast_ne_zero.2 (Nat.ne_of_gt (Nat.le_of_ble_eq_true k))
  exact (congrArg (· * a⁻¹) e.symm).trans
    (mul_inv_cancel_right₀ (right_ne_zero_of_mul (ne_of_eq_of_ne e h)) _)

/-- Ordered rings. -/
abbrev ordered [CommSemiring α] [LinearOrder α] [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (f : α →+* K) (h : StrictMono f) (subOp divOp : α → α → α) (negOp invOp : α → α)
    (o r w n : Bool) (pred_nonneg : w = true → ∀ {x : K}, 0 < x → 0 ≤ x + (-1 : ℤ))
    (var_nonneg : n = true → ∀ a, 0 ≤ f a)
    (map_neg : o = true → ∀ a, f (negOp a) = -f a) (sub_eq : ∀ a b, subOp a b = a + negOp b)
    (div_eq : ∀ a b, divOp a b = a * invOp b)
    (map_inv : r = true → ∀ a (d n : ℕ), Nat.ble 1 n = true → d * f a = n →
      n * f (invOp a) = d) : Sys.{u} where
  X := α
  Y := K
  f := f
  P := (0 ≤ ·)
  R := (0 < ·)
  subOp := subOp
  divOp := divOp
  negOp := negOp
  invOp := invOp
  rel := order
  hasNeg := o
  hasInv := r
  canCancel := Nat.ble 1
  discrete := w
  nonnegVars := n
  num_nonneg k := Int.cast_nonneg (Int.natCast_nonneg k)
  num_pos k h := Int.cast_pos.2 (Int.natCast_pos.2 (Nat.le_of_ble_eq_true h))
  nonneg_add := add_nonneg
  pos_add := add_pos_of_pos_of_nonneg
  nonneg_mul := mul_nonneg
  pos_mul := mul_pos
  even_pow y k h := (Nat.even_iff.2 (Nat.eq_of_beq_eq_true h)).pow_nonneg y
  weaken := le_of_lt
  pred_nonneg := pred_nonneg
  var_nonneg := var_nonneg
  map_neg := map_neg
  sub_eq := sub_eq
  div_eq := div_eq
  map_inv := map_inv
  cancel m h y := by
    have t : (0 : K) < (m : ℤ) := Int.cast_pos.2 (Int.natCast_pos.2 (Nat.le_of_ble_eq_true h))
    exact threeCases (fun l => (mul_eq_zero.1 l).resolve_right t.ne')
      (fun l => nonneg_of_mul_nonneg_left l t) (fun _ l => pos_of_mul_pos_left l t.le)
  rel_iff := order_iff f h

/-- Ordered fields. -/
abbrev field (α : Type u) [Field α] [LinearOrder α] [IsStrictOrderedRing α] : Sys.{u} :=
  ordered (RingHom.id α) strictMono_id (· - ·) (· / ·) (- ·) (·⁻¹) true true false false
    Bool.noConfusion Bool.noConfusion (fun _ _ => rfl) sub_eq_add_neg div_eq_mul_inv fun _ => inv_ok

abbrev int' : Sys.{0} :=
  ordered (RingHom.id ℤ) strictMono_id (· - ·) (· * ·) (- ·) id true false true false
    (fun _ _ => Int.sub_nonneg.2) Bool.noConfusion (fun _ _ => rfl) sub_eq_add_neg
    (fun _ _ => rfl) Bool.noConfusion

abbrev nat' : Sys.{0} :=
  ordered (Nat.castRingHom ℤ) (fun _ _ => Int.ofNat_lt.2) (· + ·) (· * ·) id id
    false false true true
    (fun _ _ => Int.sub_nonneg.2) (fun _ => Int.natCast_nonneg) Bool.noConfusion
    (fun _ _ => rfl) (fun _ _ => rfl) Bool.noConfusion

/-- In a ring without an order the two order predicates carry no information. -/
abbrev plain [CommRing α] (divOp : α → α → α) (invOp : α → α) (r : Bool)
    (q : ℕ → Bool) (cancel : ∀ m : ℕ, q m = true → ∀ y : α, y * (m : ℤ) = 0 → y = 0)
    (div_eq : ∀ a b, divOp a b = a * invOp b)
    (map_inv : r = true → ∀ (a : α) (d n : ℕ), q n = true → d * a = n → n * invOp a = d) :
    Sys.{u} where
  X := α
  Y := α
  f := RingHom.id α
  P _ := True
  R _ := True
  subOp := (· - ·)
  divOp := divOp
  negOp := (- ·)
  invOp := invOp
  rel := equalityOnly
  hasNeg := true
  hasInv := r
  canCancel := q
  discrete := true
  nonnegVars := true
  cancel m h y := threeCases (cancel m h y) (fun _ => trivial) (fun _ _ => trivial)
  num_nonneg _ := trivial
  num_pos _ _ := trivial
  nonneg_add _ _ := trivial
  pos_add _ _ := trivial
  nonneg_mul _ _ := trivial
  pos_mul _ _ := trivial
  even_pow _ _ _ := trivial
  weaken _ := trivial
  pred_nonneg _ _ _ := trivial
  var_nonneg _ _ := trivial
  map_neg _ _ := rfl
  sub_eq := sub_eq_add_neg
  div_eq := div_eq
  map_inv := map_inv
  rel_iff _ := by
    refine threeCases (fun a b => ?_) (fun _ _ => Iff.rfl) (fun _ _ _ => Iff.rfl)
    exact eq_comm.trans sub_eq_zero.symm

/-! ### Entry points -/

theorem real (c : ℕ) : State (field ℝ) c := sound _ c
theorem rat (c : ℕ) : State (field ℚ) c := sound _ c
theorem int (c : ℕ) : State int' c := sound _ c
theorem nat (c : ℕ) : State nat' c := sound _ c

theorem cfield (α : Type u) [Field α] [CharZero α] (c : ℕ) :
    State (plain (α := α) (· / ·) (·⁻¹) true (Nat.ble 1)
      (fun m h _ l => (mul_eq_zero.1 l).resolve_right
        (Int.cast_natCast (R := α) m ▸ Nat.cast_ne_zero.2 fun h => by subst h; cases h))
      div_eq_mul_inv fun _ => inv_ok) c := sound _ c

theorem ring (α : Type u) [CommRing α] (c : ℕ) :
    State (plain (α := α) (· * ·) id false (Nat.beq 1)
      (fun m h y l => by
        rw [← Nat.eq_of_beq_eq_true h] at l
        exact ((congrArg _ Int.cast_one).trans (mul_one y)).symm.trans l)
      (fun _ _ => rfl) Bool.noConfusion) c := sound _ c

/-! ### Auxiliary simplifications -/

theorem mul_inv_mul {α : Type u} [GroupWithZero α] (a : α) : a * a⁻¹ * a = a :=
  mul_inv_mul_cancel a

theorem inv_mul_inv {α : Type u} [GroupWithZero α] (a : α) : a⁻¹ * a * a⁻¹ = a⁻¹ :=
  (congrArg (fun x => a⁻¹ * x * a⁻¹) (inv_inv a).symm).trans (mul_inv_mul_cancel _)

theorem ite_cases {α : Type u} (c : Prop) [Decidable c] (a b : α) :
    c ∧ ite c a b = a ∨ ¬c ∧ ite c a b = b :=
  (Classical.em c).imp (fun h => ⟨h, ite_eq_left h⟩) (fun h => ⟨h, ite_eq_right h⟩)

end
end
end ShortFLT.Arith
