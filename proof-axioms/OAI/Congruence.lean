import OAI.Arith

/-!
# Equations by congruence

`Tab.calc` proves an equation or another proposition from facts of the same kind: terms are equal if
one becomes the other when equal parts are replaced. A single natural number holds the terms of the
facts and of the conclusion. The kernel reads it for the statement and for the check, which makes a
rule of each fact and compares the two sides of the conclusion under these rules. So nothing has to
be known about how the number is read. The most frequent types and functions come from a table.
-/

namespace ShortFLT.Cc
open Arith (pick Code)

noncomputable section

/-- The entry of a list with the given number, or `x`. -/
def at_ {α : Type*} (x : α) (l : List α) : Nat → α :=
  List.rec (fun _ => x) (fun a _ ih i => Nat.rec a (fun j _ => ih j) i) l

theorem no {p : Prop} (h : false = true) : p := Bool.noConfusion h

theorem pick_and {b c : Bool} (h : pick b c false = true) : b = true ∧ c = true :=
  Bool.rec (motive := fun b => pick b c false = true → b = true ∧ c = true) no (fun h => ⟨rfl, h⟩)
    b h

theorem pick_of {α : Sort*} {P : α → Prop} {c : Bool} {a b : α} (h : c = true → P a) (k : P b) :
    P (pick c a b) := Bool.rec (motive := fun c => (c = true → P a) → P (pick c a b))
  (fun _ => k) (fun h => h rfl) c h

/-! ### Types and values -/

/-- A type: propositions, a type of the table or of the statement, or functions. -/
inductive Ty
  | p
  | g (i : Nat)
  | l (i : Nat)
  | f (a b : Ty)

universe u

variable (G L : List (Type u))

/-- Choose by whether a type is that of the propositions. -/
def Ty.byP {α : Sort*} (t : Ty) (x y : α) : α :=
  Ty.rec x (fun _ => y) (fun _ => y) (fun _ _ _ _ => y) t

/-- The values of a type. A proposition is lifted to the universe of the other types, but not where
it is an argument or the value of a function, except for functions from propositions to these. -/
def Ty.den (t : Ty) : Type u :=
  Ty.rec (ULift.{u} Prop) (fun i => at_ PUnit G i) (fun i => at_ PUnit L i) (fun a b x y =>
    a.byP (b.byP (x → y) (Prop → y)) (b.byP (x → Prop) (x → y))) t

def Ty.same (a : Ty) : Ty → Bool :=
  Ty.rec (fun b => Ty.rec true (fun _ => false) (fun _ => false) (fun _ _ _ _ => false) b)
    (fun i b => Ty.rec false (fun j => Nat.beq i j) (fun _ => false) (fun _ _ _ _ => false) b)
    (fun i b => Ty.rec false (fun _ => false) (fun j => Nat.beq i j) (fun _ _ _ _ => false) b)
    (fun _ _ c d b => Ty.rec false (fun _ => false) (fun _ => false)
      (fun x y _ _ => pick (c x) (d y) false) b) a

/-- The number of arguments that a function takes. -/
def Ty.arity (a : Ty) : Nat := Ty.rec 0 (fun _ => 0) (fun _ => 0) (fun _ _ _ n => n + 1) a

theorem Ty.eq_of_same {a : Ty} : ∀ {b : Ty}, a.same b = true → a = b := by
  induction a with
  | p => intro b h; cases b <;> first | rfl | exact no h
  | g i | l i =>
    intro b h
    cases b <;> first | exact congrArg _ (Nat.eq_of_beq_eq_true h) | exact no h
  | f a c ha hc =>
    intro b h
    cases b with
    | f x y => exact ha (pick_and h).1 ▸ hc (pick_and h).2 ▸ rfl
    | _ => exact no h

theorem Ty.same_self (a : Ty) : a.same a = true := by
  induction a with
  | p => rfl
  | g i | l i => exact Nat.beq_refl i
  | f a b ha hb => change pick (a.same a) (b.same b) false = true; rw [ha, hb]

/-- A value with its type. -/
structure V where
  t : Ty
  x : t.den G L

variable {G L}

/-- A proposition as a value. -/
def V.of (p : Prop) : V G L := ⟨.p, ⟨p⟩⟩

/-- Use a value of the type `t`. For a value of another type, the result is `d`. -/
def V.as (v : V G L) (t : Ty) {α : Sort*} (d : α) (k : t.den G L → α) : α :=
  Bool.rec (motive := fun c => v.t.same t = c → α) (fun _ => d)
    (fun h => k (Eq.rec (motive := fun t _ => t.den G L) v.x (Ty.eq_of_same h))) (v.t.same t) rfl

/-- The value of a function. -/
def app (a b : Ty) (f : (Ty.f a b).den G L) (x : a.den G L) : b.den G L :=
  Ty.rec (motive := fun a => (Ty.f a b).den G L → a.den G L → b.den G L)
    (Ty.rec (motive := fun b => (Ty.f .p b).den G L → Ty.p.den G L → b.den G L) (fun f x => f x)
      (fun _ f x => f x.down) (fun _ f x => f x.down) (fun _ _ _ _ f x => f x.down) b)
    (fun i => Ty.rec (motive := fun b => (Ty.f (.g i) b).den G L → (Ty.g i).den G L → b.den G L)
      (fun f x => ⟨f x⟩) (fun _ f x => f x) (fun _ f x => f x) (fun _ _ _ _ f x => f x) b)
    (fun i => Ty.rec (motive := fun b => (Ty.f (.l i) b).den G L → (Ty.l i).den G L → b.den G L)
      (fun f x => ⟨f x⟩) (fun _ f x => f x) (fun _ f x => f x) (fun _ _ _ _ f x => f x) b)
    (fun c d _ _ => Ty.rec
      (motive := fun b => (Ty.f (.f c d) b).den G L → (Ty.f c d).den G L → b.den G L)
      (fun f x => ⟨f x⟩) (fun _ f x => f x) (fun _ f x => f x) (fun _ _ _ _ f x => f x) b) a f x

def V.ap (u v : V G L) : V G L :=
  Ty.rec (motive := fun t => t.den G L → V G L) (fun _ => .of True) (fun _ _ => .of True)
    (fun _ _ => .of True) (fun a b _ _ f => v.as a (.of True) fun x => ⟨b, app a b f x⟩) u.t u.x

/-- The type of the value of a function of type `t` for an argument of type `x`. -/
def Ty.val (t x : Ty) : Ty :=
  Ty.rec .p (fun _ => .p) (fun _ => .p) (fun a b _ _ => pick (x.same a) b .p) t

/-- A value as a proposition. -/
def V.pr (u : V G L) : Prop :=
  Ty.rec (motive := fun t => t.den G L → Prop) (fun q => q.down) (fun _ _ => True)
    (fun _ _ => True) (fun _ _ _ _ _ => True) u.t u.x

/-- Two values are equal. Propositions are compared without their lift. -/
def V.eq (u v : V G L) : Prop :=
  v.as u.t True fun y => Ty.rec (motive := fun t => t.den G L → t.den G L → Prop)
    (fun x y => x.down = y.down) (fun _ x y => x = y) (fun _ x y => x = y)
    (fun _ _ _ _ x y => x = y) u.t u.x y

/-- Conjunction, disjunction, implication, equivalence and another proposition. -/
def conn (k : Nat) (p q e : Prop) : Prop :=
  Nat.rec (p ∧ q) (fun k _ => Nat.rec (p ∨ q) (fun k _ => Nat.rec (p → q)
    (fun k _ => Nat.rec (p ↔ q) (fun _ _ => e) k) k) k) k

def V.con (k : Nat) (u v : V G L) : V G L := .of (conn k u.pr v.pr (u.eq v))

/-- What a fact or a conclusion says about two values: `v = u`, `v ↔ u`, `u` or `¬u`. -/
def V.claim (k : Nat) (u v : V G L) : Prop :=
  Nat.rec (v.eq u) (fun k _ => Nat.rec (v.pr ↔ u.pr)
    (fun k _ => Nat.rec u.pr (fun _ _ => u.pr → False) k) k) k

/-! ### Terms -/

/-- For `j = 0, 1, 2` and larger `j`, `i j n` is the variable `n`, the function `n` of the table,
true and false. The first number of `c` is 0 for the application of a function, and otherwise one
more than that of `V.con`. -/
inductive Tm
  | i (j n : Nat)
  | c (k : Nat) (x y : Tm)

def Tm.same (a : Tm) : Tm → Bool :=
  Tm.rec (fun j n b => Tm.rec (fun i m => pick (Nat.beq j i) (Nat.beq n m) false)
      (fun _ _ _ _ _ => false) b)
    (fun k _ _ x y b => Tm.rec (fun _ _ => false)
      (fun j z w _ _ => pick (Nat.beq k j) (pick (x z) (y w) false) false) b) a

theorem Tm.eq_of_same {a : Tm} : ∀ {b : Tm}, a.same b = true → a = b := by
  induction a with
  | i j n =>
    intro b h
    cases b with
    | i i m =>
      exact Nat.eq_of_beq_eq_true (pick_and h).1 ▸ Nat.eq_of_beq_eq_true (pick_and h).2 ▸ rfl
    | c => exact no h
  | c k x y hx hy =>
    intro b h
    cases b with
    | i => exact no h
    | c j z w =>
      have e := (pick_and h).2
      exact Nat.eq_of_beq_eq_true (pick_and h).1 ▸ hx (pick_and e).1 ▸ hy (pick_and e).2 ▸ rfl

/-- A table of types and functions. -/
structure Tab where
  G : List (Type u)
  S : List ((t : Ty) × (∀ L : List (Type u), t.den G L))

variable (T : Tab.{u})

def Tab.fn (i : Nat) : (t : Ty) × (∀ L : List (Type u), t.den T.G L) :=
  at_ ⟨.p, fun _ => ⟨True⟩⟩ T.S i

/-- The value of a term, where `l` has the values of the variables. -/
def ev (L : List (Type u)) (l : List (V T.G L)) (m : Tm) : V T.G L :=
  Tm.rec (fun j n => Nat.rec (at_ (.of True) l n) (fun j _ => Nat.rec ⟨(T.fn n).1, (T.fn n).2 L⟩
      (fun j _ => Nat.rec (.of True) (fun _ _ => .of False) j) j) j)
    (fun k _ _ x y => Nat.rec (x.ap y) (fun k _ => V.con k x y) k) m

/-! ### Reading a number

A term is read from its head on, so its type is mostly known in advance. Only the variables and
kept terms with this type are counted then. The first use of a variable introduces it, which also
gives its type. The proof makes no use of any of this. -/

/-- The code for the number of types in the statement. -/
def kindCode : Code :=
  code% 0 23 1 15 2 9 3 4 4 2 5 1 6 1 7 1 8 1 9 1 10 1 11 1 12 1 13 1 14 1 15 1

/-- The code for facts: an equation as a rule from right to left or from left to right, two of them
for equivalences, a proposition and its negation. The symbols from 6 on are for the conclusion. -/
def claimCode : Code :=
  code% 0 27 1 10 2 3 3 2 4 5 5 1 6 8 7 2 8 5 9 1

/-- The code for types: 0 for functions, 1 for propositions, 2 for a type of the statement, 3 for a
type of the table whose number follows, and 4 and more for its first ones. -/
def typeCode : Code :=
  code% 0 12 1 11 2 77 3 2 4 7 5 4 6 1 7 3 8 1 9 1 10 1 11 1 12 1 13 1 14 1 15 1 16 1 17 1 18 1

/-- The codes for the symbols of terms, see `term`. They are for terms without a known type and for
sides of facts, for other parts of terms, for propositions, and for terms that will be kept. -/
def termCodes : List Code := [
  code% 0 55 1 19 2 74 3 50 4 8 5 4 6 1 7 2 8 5 9 2 10 1 11 1 12 1 13 2 14 1 15 1 16 1 17 4
    18 9 19 1 20 1 21 1 22 1 23 3 24 1 25 1 26 1 27 1 28 1 29 1 30 1 31 1,
  code% 0 100 1 45 2 29 3 13 4 16 5 10 6 2 7 3 8 11 9 4 10 1 11 1 12 1 13 1 14 1 15 1 16 1
    17 1 18 2 19 1 20 1 21 1 22 1 23 1 24 1 25 1 26 1 27 1 28 1 29 1 30 1 31 1,
  code% 0 28 1 17 2 17 3 12 4 4 5 2 6 1 7 1 8 2 9 1 10 1 11 8 12 3 13 6 14 1 15 6 16 4 17 1
    18 3 19 1 20 1 21 4 22 2 23 1 24 1,
  code% 0 15 3 1 4 6 5 6 6 1 7 1 8 6 9 3 10 1 11 1 12 1 13 1 14 1 15 3 16 1 17 3 18 10 19 1
    20 1 23 1]

/-- A fact or a conclusion about the values of two terms. -/
structure Fact where
  k : Nat
  x : Tm
  y : Tm

/-- The types of the variables, the facts and the conclusion. The number 0 is for a rule from right
to left. -/
structure Said where
  h : List Ty
  fs : List (Nat × Fact)
  g : Fact

/-- A term that can occur again: how many arguments it takes, its type, and that of the result. -/
structure Seen where
  x : Tm
  a : Nat
  t : Ty
  r : Ty

/-- The entries with a result of type `t`. For `q`, no type is known. -/
def fits (q : Bool) (t : Ty) (l : List Seen) : List Seen :=
  List.rec [] (fun v _ ih => pick (pick q true (v.r.same t)) (v :: ih) ih) l

/-- Read a type, where the statement has `k` types of its own, and go on with `f`. -/
def type {ρ : Type} (k n : Nat) (f : Ty → Nat → ρ) : ρ :=
  Nat.rec (motive := fun _ => Nat → (Ty → Nat → ρ) → ρ) (fun n f => f .p n) (fun _ ih n f =>
    let d := typeCode.sym n
    let n := typeCode.rest n
    pick (Nat.ble d 1) (pick (Nat.beq d 0) (ih n fun a n => ih n fun b n => f (.f a b) n) (f .p n))
      (pick (Nat.beq d 2) (f (.l (n.mod k)) (n.div k))
        (pick (Nat.beq d 3) (f (.g ((n.mod 64).add 15)) (n.div 64)) (f (.g (d.sub 4)) n)))) 20 n f

/-- Give `a` arguments to `x`, of type `t`. They are read by `go`. -/
def spine {ρ : Type}
    (go : Nat → Bool → Ty → Nat → List Seen → List Seen →
      (Tm → Ty → Nat → List Seen → List Seen → ρ) → ρ) (a : Nat) :
    Tm → Ty → Nat → List Seen → List Seen → (Tm → Ty → Nat → List Seen → List Seen → ρ) → ρ :=
  Nat.rec (fun x t n e z f => f x t n e z) (fun _ ih x t n e z f =>
    Ty.rec (f x t n e z) (fun _ => f x t n e z) (fun _ => f x t n e z)
      (fun a b _ _ => go 1 false a n e z fun y _ n e z => ih (.c 0 x y) b n e z f) t) a

/-- Introduce a variable with `a` arguments and a result of type `r`. The arguments are read first,
and are in `l` with the last one first. -/
def fresh {ρ : Type}
    (go : Nat → Bool → Ty → Nat → List Seen → List Seen →
      (Tm → Ty → Nat → List Seen → List Seen → ρ) → ρ) (a₀ : Nat) (r : Ty) (n : Nat)
    (e z : List Seen) (f : Tm → Ty → Nat → List Seen → List Seen → ρ) : ρ :=
  Nat.rec (motive := fun _ => List Seen → Nat → List Seen → List Seen → ρ) (fun l n e z =>
      let x := Tm.i 0 e.length
      f (List.rec x (fun a _ ih => .c 0 ih a.x) l) r n
        (⟨x, a₀, List.rec (motive := fun _ => Ty → Ty) (fun t => t)
          (fun a _ ih t => ih (.f a.t t)) l r, r⟩ :: e) z)
    (fun _ ih l n e z => go 0 true .p n e z fun x t n e z => ih (⟨x, 0, t, t⟩ :: l) n e z)
    a₀ [] n e z

/-- Read a term from the number `n` and go on with `f`. The lists are for the variables and for the
kept terms so far, the last ones first. The term has the type `t`, or an unknown one for `q`. Its
code is number `c`, except for propositions. The symbols are 0 for a variable with its arguments, 1
for a kept term, 2 for a new variable, 3 for a term that will be kept, 4 to 10 for a function of the
table, 11 to 15 for a proposition made of two terms, 16 for a negation, 17 to 20 for a new variable
with arguments, 21 and 22 for true and false, 23 for the application of any term, and 24 and more
for a variable and a function without arguments. -/
def term {ρ : Type} (k fuel : Nat) (bad : ρ) : Nat → Bool → Ty → Nat → List Seen → List Seen →
    (Tm → Ty → Nat → List Seen → List Seen → ρ) → ρ :=
  Nat.rec (fun _ _ _ _ _ _ _ => bad) (fun _ go c q t n e z f =>
    let o := at_ ⟨1, 0⟩ termCodes (pick (Nat.beq c 3) 3 (pick q c (t.byP 2 c)))
    let d := o.sym n
    let n := o.rest n
    let look (l : List Seen) :=
      let l := fits q t l
      let v := at_ ⟨.i 2 0, 0, .p, .p⟩ l (n.mod l.length)
      spine go v.a v.x v.t (n.div l.length) e z f
    let s := Nat.mul 8 (Nat.pow 2 ((d.sub 4).mod 21))
    let i := (s.sub 8).add (n.mod s)
    pick (Nat.ble d 3)
      (pick (Nat.beq d 0) (look e) (pick (Nat.beq d 1) (look z)
        (pick (Nat.beq d 2)
          (pick q (type k n fun t n => fresh go 0 t n e z f) (fresh go 0 t n e z f))
          (go 3 q t n e z fun x t n e z => f x t n e (⟨x, 0, t, t⟩ :: z)))))
    (pick (Nat.ble d 10) (spine go (T.fn i).1.arity (.i 1 i) (T.fn i).1 (n.div s) e z f)
    (pick (Nat.ble d 15)
      (go 1 (Nat.beq d 15) .p n e z fun x t n e z => go 1 false t n e z fun y _ n e z =>
        f (.c (d.sub 10) x y) .p n e z)
    (pick (Nat.beq d 16) (go 1 false .p n e z fun x _ n e z => f (.c 3 x (.i 3 0)) .p n e z)
    (pick (Nat.ble d 20)
      (let a := pick (Nat.beq d 20) (Nat.add 4 (n.mod 8)) (d.sub 16)
        let n := pick (Nat.beq d 20) (n.div 8) n
        pick q (type k n fun t n => fresh go a t n e z f) (fresh go a t n e z f))
    (pick (Nat.ble d 22) (f (.i (d.sub 19) 0) .p n e z)
    (pick (Nat.beq d 23)
      (go 0 true .p n e z fun x t n e z => Ty.rec bad (fun _ => bad) (fun _ => bad) (fun a b _ _ =>
        go 0 false a n e z fun y _ n e z => f (.c 0 x y) b n e z) t)
    (pick (Nat.beq d 24) (look (List.rec [] (fun v _ ih => ⟨v.x, 0, v.t, v.t⟩ :: ih) e))
      (f (.i 1 i) (T.fn i).1 (n.div s) e z))))))))) fuel

/-- Read the facts and the conclusion. The last fact comes first. -/
def said (k fuel : Nat) : Nat → List Seen → List Seen → List (Nat × Fact) → Said :=
  Nat.rec (fun _ _ _ _ => ⟨[], [], ⟨0, .i 2 0, .i 3 0⟩⟩) (fun _ go n e z fs =>
    let d := claimCode.sym n
    let j := pick (Nat.ble 4 d) (d.sub (pick (Nat.ble 6 d) 6 2)) (d.div 2)
    let one (c : Nat) (q : Bool) (t : Ty) (n : Nat) (e z : List Seen)
        (f : Tm → Ty → Nat → List Seen → List Seen → Said) : Said :=
      term T k 1000 ⟨[], [], ⟨0, .i 2 0, .i 3 0⟩⟩ c q t n e z f
    one 0 (Nat.beq j 0) .p (claimCode.rest n) e z fun y t n e z =>
      let end_ (x y : Tm) (n : Nat) (e z : List Seen) := pick (Nat.ble 6 d)
        ⟨List.rec (motive := fun _ => List Ty → List Ty) (fun h => h)
          (fun v _ ih h => ih (v.t :: h)) e [], fs, ⟨j, x, y⟩⟩
        (go n e z ((pick (Nat.ble 4 d) 1 (d.mod 2), ⟨j, x, y⟩) :: fs))
      pick (Nat.ble j 1) (one 0 false t n e z fun x _ n e z => end_ x y n e z)
        (end_ y (.i 2 0) n e z)) fuel

/-! ### The check -/

/-- The form of a term under rules, the last of which comes first. -/
def canon (r : List (Tm × Tm)) (x : Tm) : Tm :=
  List.rec x (fun a _ ih => pick (a.1.same ih) a.2 ih) r

/-- The first case that fits: `x` is true or false, or neither. -/
def two (x a b c : Tm) : Tm := pick (x.same (.i 2 0)) a (pick (x.same (.i 3 0)) b c)

/-- Simplify with true and false. -/
def simp (k : Nat) (x y : Tm) : Tm :=
  let e := .c (k + 1) x y
  Nat.rec (two x y x (two y x y e)) (fun k _ => Nat.rec (two x x y (two y y x e))
    (fun k _ => Nat.rec (two x y (.i 2 0) (two y y e e))
      (fun k _ => Nat.rec (two x y (.c 3 y x) (two y x (.c 3 x y) e)) (fun _ _ => e) k) k) k) k

/-- What the check knows about a value. -/
structure Ct where
  m : Tm
  t : Ty

/-- The form of a term under rules, and its type. The variables have the types `h`. -/
def norm (h : List Ty) (r : List (Tm × Tm)) (m : Tm) : Ct :=
  Tm.rec (fun j n => ⟨canon r (.i j n), Nat.rec (at_ .p h n)
      (fun j _ => Nat.rec (T.fn n).1 (fun _ _ => .p) j) j⟩)
    (fun k _ _ x y => Nat.rec
      ⟨canon r (.c 0 x.m y.m), x.t.val y.t⟩
      (fun k _ => ⟨pick (pick (Nat.ble 3 k) (x.m.same y.m) false) (.i 2 0)
        (canon r (pick (pick (x.t.same .p) (y.t.same .p) false) (simp k x.m y.m)
          (.c (k + 1) x.m y.m))), .p⟩) k) m

/-- The term that the first one of a claim is equal to. -/
def other (k : Nat) (y : Tm) : Tm :=
  Nat.rec y (fun k _ => Nat.rec y (fun k _ => Nat.rec (.i 2 0) (fun _ _ => .i 3 0) k) k) k

/-- A fact becomes a rule. -/
def rule (h : List Ty) (r : List (Tm × Tm)) (f : Nat × Fact) : List (Tm × Tm) :=
  let x := norm T h r f.2.x
  let y := norm T h r (other f.2.k f.2.y)
  pick (pick (x.t.same y.t) (pick (Nat.beq f.2.k 0) true (x.t.same .p)) false)
    (pick (x.m.same y.m) r (pick (Nat.beq f.1 0) ((y.m, x.m) :: r) ((x.m, y.m) :: r))) r

/-- Whether the conclusion `g` follows from the facts. If not all rules are seen in the right order,
a further round can help. -/
def check (h : List Ty) (fs : List (Nat × Fact)) (g : Fact) (rounds : Nat) :
    List (Tm × Tm) → Bool :=
  Nat.rec (fun _ => false) (fun _ ih r =>
    let r := List.rec (fun r => r) (fun f _ ih r => ih (rule T h r f)) fs r
    pick ((norm T h r g.x).m.same (norm T h r (other g.k g.y)).m) true (ih r)) rounds

/-! ### The statement -/

/-- `P` holds for all lists of `k` types. -/
def allT (k : Nat) : (List (Type u) → Prop) → Prop :=
  Nat.rec (fun P => P []) (fun _ ih P => ∀ t : Type u, ih fun l => P (t :: l)) k

/-- `P` holds for all values of a type. -/
def allX (G L : List (Type u)) (t : Ty) (P : t.den G L → Prop) : Prop :=
  Ty.rec (motive := fun t => (t.den G L → Prop) → Prop) (fun P => ∀ q : Prop, P ⟨q⟩)
    (fun _ P => ∀ x, P x) (fun _ P => ∀ x, P x) (fun _ _ _ _ P => ∀ x, P x) t P

/-- `P` holds for all lists of values of the given types. -/
def allV (G L : List (Type u)) (h : List Ty) : (List (V G L) → Prop) → Prop :=
  List.rec (fun P => P []) (fun a _ ih P => allX G L a fun x => ih fun l => P (⟨a, x⟩ :: l)) h

def Fact.holds (L : List (Type u)) (l : List (V T.G L)) (f : Fact) : Prop :=
  (ev T L l f.x).claim f.k (ev T L l f.y)

def Tab.Says (k : Nat) (p : Said) : Prop :=
  bif check T p.h p.fs p.g 3 [] then allT k fun L => allV T.G L p.h fun l =>
    List.rec (p.g.holds T L l) (fun f _ ih => f.2.holds T L l → ih) p.fs
  else True

/-- The statement that a number stands for. -/
def Tab.St (c : Nat) : Prop :=
  T.Says (kindCode.sym c) (said T (kindCode.sym c) 500 (kindCode.rest c) [] [] [])

/-! ### The proof -/

theorem V.as_self {t : Ty} {x : t.den G L} {α : Sort*} {d : α} {k : t.den G L → α} :
    V.as ⟨t, x⟩ t d k = k x := by
  have e : ∀ (c : Bool) (e : t.same t = c), c = true →
      Bool.rec (motive := fun c => t.same t = c → α) (fun _ => d)
        (fun h => k (Eq.rec (motive := fun t _ => t.den G L) x (Ty.eq_of_same h))) c e = k x := by
    intro c e hc; subst hc; rfl
  exact e _ rfl (Ty.same_self t)

theorem V.ap_t (u v : V G L) : u.t.val v.t = (u.ap v).t := by
  obtain ⟨t, f⟩ := u
  cases t with
  | f a b =>
    have e : ∀ (c : Bool) (e : v.t.same a = c), pick c b .p =
        (Bool.rec (motive := fun c => v.t.same a = c → V G L) (fun _ => .of True)
          (fun h => ⟨b, app a b f (Eq.rec (motive := fun t _ => t.den G L) v.x (Ty.eq_of_same h))⟩)
          c e).t := by
      intro c e; cases c <;> rfl
    exact e _ rfl
  | _ => rfl

theorem V.eq_iff {t : Ty} {x y : t.den G L} : V.eq ⟨t, x⟩ ⟨t, y⟩ ↔ x = y := by
  refine (iff_of_eq V.as_self).trans ?_
  cases t
  · exact ⟨fun h => congrArg ULift.up h, fun h => congrArg ULift.down h⟩
  all_goals exact Iff.rfl

theorem V.eq_self (u : V G L) : u.eq u := V.eq_iff.2 rfl

theorem V.of_pr : ∀ {v : V G L}, v.t = .p → .of v.pr = v
  | ⟨_, _⟩, rfl => rfl

variable {T} {L : List (Type u)} {l : List (V T.G L)}

/-- If the types fit, a claim is an equation. -/
theorem eq_of_claim {k : Nat} {x y : Tm} (ht : (ev T L l x).t = (ev T L l (other k y)).t)
    (hp : Nat.beq k 0 = true ∨ (ev T L l x).t = .p) (c : (ev T L l x).claim k (ev T L l y)) :
    ev T L l (other k y) = ev T L l x := by
  match k with
  | 0 =>
    revert ht c
    change (ev T L l x).t = (ev T L l y).t → (ev T L l y).eq (ev T L l x) → ev T L l y = ev T L l x
    generalize ev T L l x = u
    generalize ev T L l y = v
    obtain ⟨a, x⟩ := u
    obtain ⟨b, y⟩ := v
    rintro rfl c
    exact congrArg _ (V.eq_iff.1 c)
  | k + 1 =>
    have hx := hp.resolve_left (fun h => nomatch h)
    rw [← V.of_pr hx, ← V.of_pr (ht.symm.trans hx)]
    refine congrArg _ (propext ?_)
    match k with
    | 0 => exact c
    | 1 => exact ⟨fun _ => c, fun _ => trivial⟩
    | _ + 2 => exact ⟨False.elim, c⟩

theorem claim_of_eq {k : Nat} {x y : Tm} (h : ev T L l x = ev T L l (other k y)) :
    (ev T L l x).claim k (ev T L l y) := by
  match k with
  | 0 =>
    change (ev T L l y).eq (ev T L l x)
    rw [show ev T L l x = ev T L l y from h]
    exact V.eq_self _
  | 1 => rw [show ev T L l x = ev T L l y from h]; exact Iff.rfl
  | 2 => rw [show ev T L l x = .of True from h]; exact trivial
  | _ + 3 => rw [show ev T L l x = .of False from h]; exact id

/-- The rules hold. -/
def Good (l : List (V T.G L)) (r : List (Tm × Tm)) : Prop :=
  List.rec True (fun a _ ih => ev T L l a.1 = ev T L l a.2 ∧ ih) r

theorem canon_ev {r : List (Tm × Tm)} (h : Good l r) (x : Tm) :
    ev T L l (canon r x) = ev T L l x := by
  induction r with
  | nil => rfl
  | cons a r ih =>
    exact pick_of (P := (ev T L l · = ev T L l x)) (fun e =>
      h.1.symm.trans ((congrArg _ (Tm.eq_of_same e)).trans (ih h.2))) (ih h.2)

theorem two_ev {x a b c : Tm} {p : Prop} {P : V T.G L} (hx : ev T L l x = .of p)
    (ha : p = True → ev T L l a = P) (hb : p = False → ev T L l b = P) (hc : ev T L l c = P) :
    ev T L l (two x a b c) = P :=
  have k : ∀ {z}, x.same z = true → p = (ev T L l z).pr := fun e =>
    Tm.eq_of_same e ▸ (congrArg V.pr hx).symm
  pick_of (P := (ev T L l · = P)) (fun e => ha (k e))
    (pick_of (P := (ev T L l · = P)) (fun e => hb (k e)) hc)

theorem con_ev (k : Nat) {x y : Tm} {p q : Prop} (hx : ev T L l x = .of p)
    (hy : ev T L l y = .of q) : ev T L l (.c (k + 1) x y) = V.con k (.of p) (.of q) := by
  change V.con k (ev T L l x) (ev T L l y) = _
  rw [hx, hy]

theorem simp_ev (k : Nat) {x y : Tm} {p q : Prop} (hx : ev T L l x = .of p)
    (hy : ev T L l y = .of q) : ev T L l (simp k x y) = V.con k (.of p) (.of q) := by
  have d := con_ev k hx hy
  have t : ∀ {z : Tm} {a b : Prop}, ev T L l z = .of a → b = a → ev T L l z = .of b :=
    fun h e => h.trans (congrArg _ e.symm)
  refine Arith.five ?_ ?_ ?_ ?_ (fun k d => d) k d
  · intro d
    exact two_ev hx (fun h => t hy (by subst h; exact true_and q))
      (fun h => t hx (by subst h; exact false_and q))
      (two_ev hy (fun h => t hx (by subst h; exact and_true p))
        (fun h => t hy (by subst h; exact and_false p)) d)
  · intro d
    exact two_ev hx (fun h => t hx (by subst h; exact true_or q))
      (fun h => t hy (by subst h; exact false_or q))
      (two_ev hy (fun h => t hy (by subst h; exact or_true p))
        (fun h => t hx (by subst h; exact or_false p)) d)
  · intro d
    exact two_ev hx (fun h => t hy (by subst h; exact propext true_imp_iff))
      (fun h => t (a := True) rfl
        (by subst h; exact propext ⟨fun _ => trivial, fun _ => False.elim⟩))
      (two_ev hy (fun h => t hy (by subst h; exact propext ⟨fun _ => trivial, fun h _ => h⟩))
        (fun _ => d) d)
  · intro d
    exact two_ev hx (fun h => t hy (by subst h; exact true_iff q))
      (fun h => t (con_ev 2 hy hx) (by subst h; exact false_iff q))
      (two_ev hy (fun h => t hx (by subst h; exact iff_true p))
        (fun h => t (con_ev 2 hx hy) (by subst h; exact iff_false p)) d)

/-- The check knows a value. -/
def Is (l : List (V T.G L)) (c : Ct) (v : V T.G L) : Prop := ev T L l c.m = v ∧ c.t = v.t

variable {h : List Ty} {r : List (Tm × Tm)}

theorem is_ap (hr : Good l r) {x y : Ct} {u v : V T.G L} (hx : Is l x u) (hy : Is l y v) :
    Is l ⟨canon r (.c 0 x.m y.m), x.t.val y.t⟩ (u.ap v) :=
  ⟨(canon_ev hr _).trans (congr (congrArg V.ap hx.1) hy.1),
    (congr (congrArg Ty.val hx.2) hy.2).trans (V.ap_t u v)⟩

theorem is_con (hr : Good l r) (k : Nat) {x y : Ct} {u v : V T.G L} (hx : Is l x u)
    (hy : Is l y v) : Is l ⟨pick (pick (Nat.ble 3 k) (x.m.same y.m) false) (.i 2 0)
      (canon r (pick (pick (x.t.same .p) (y.t.same .p) false) (simp k x.m y.m)
        (.c (k + 1) x.m y.m))), .p⟩ (V.con k u v) := by
  have e : ev T L l (.c (k + 1) x.m y.m) = V.con k u v := congr (congrArg (V.con k) hx.1) hy.1
  refine ⟨pick_of (P := (ev T L l · = _)) (fun h => ?_) ((canon_ev hr _).trans
    (pick_of (P := (ev T L l · = _)) (fun d => ?_) e)), rfl⟩
  · have h := pick_and h
    have h' : v = u := hy.1.symm.trans ((congrArg _ (Tm.eq_of_same h.2)).symm.trans hx.1)
    rw [h']
    obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le' (Nat.le_of_ble_eq_true h.1)
    refine congrArg V.of (a₁ := True) (propext ⟨fun _ => ?_, fun _ => trivial⟩)
    exact Nat.rec (motive := fun j => conn (j + 3) u.pr u.pr (u.eq u)) Iff.rfl
      (fun _ _ => V.eq_self _) j
  · have hx' := V.of_pr (hx.2.symm.trans (Ty.eq_of_same (pick_and d).1))
    have hy' := V.of_pr (hy.2.symm.trans (Ty.eq_of_same (pick_and d).2))
    exact (simp_ev k (hx.1.trans hx'.symm) (hy.1.trans hy'.symm)).trans
      (congr (congrArg (V.con k) hx') hy')

theorem norm_is (hl : ∀ i, at_ .p h i = (at_ (.of True) l i).t) (hr : Good l r) (m : Tm) :
    Is l (norm T h r m) (ev T L l m) := by
  induction m with
  | i j n =>
    refine ⟨canon_ev hr _, ?_⟩
    match j with
    | 0 => exact hl n
    | 1 | 2 | _ + 3 => rfl
  | c k x y hx hy =>
    match k with
    | 0 => exact is_ap hr hx hy
    | k + 1 => exact is_con hr k hx hy

/-- A fact that holds becomes a rule that holds. -/
theorem rule_good (hl : ∀ i, at_ .p h i = (at_ (.of True) l i).t) (hr : Good l r)
    {f : Nat × Fact} (hf : f.2.holds T L l) : Good l (rule T h r f) :=
  have hx := norm_is hl hr f.2.x
  have hy := norm_is hl hr (other f.2.k f.2.y)
  pick_of (P := Good l) (fun e =>
    have e := pick_and e
    have p : Nat.beq f.2.k 0 = true ∨ (ev T L l f.2.x).t = .p := by
      have := e.2
      cases c : Nat.beq f.2.k 0
      · rw [c] at this; exact .inr (hx.2.symm.trans (Ty.eq_of_same this))
      · exact .inl rfl
    have d := eq_of_claim (hx.2.symm.trans ((Ty.eq_of_same e.1).trans hy.2)) p hf
    pick_of (P := Good l) (fun _ => hr)
      (pick_of (P := Good l) (fun _ => ⟨(hy.1.trans d).trans hx.1.symm, hr⟩)
        ⟨(hx.1.trans d.symm).trans hy.1.symm, hr⟩)) hr

theorem check_sound (hl : ∀ i, at_ .p h i = (at_ (.of True) l i).t)
    {fs : List (Nat × Fact)} {g : Fact}
    (hf : List.rec True (fun f _ ih => f.2.holds T L l ∧ ih) fs) (n : Nat) :
    ∀ {r}, Good l r → check T h fs g n r = true → g.holds T L l := by
  have hs : ∀ (fs : List (Nat × Fact)), List.rec True (fun f _ ih => f.2.holds T L l ∧ ih) fs →
      ∀ {r}, Good l r → Good l (List.rec (motive := fun _ => List (Tm × Tm) → List (Tm × Tm))
        (fun r => r) (fun f _ ih r => ih (rule T h r f)) fs r) := by
    intro fs
    induction fs with
    | nil => exact fun _ _ hr => hr
    | cons f fs ih => exact fun hf _ hr => ih hf.2 (rule_good hl hr hf.1)
  induction n with
  | zero => exact fun _ => no
  | succ n ih =>
    intro r hr
    have hr := hs fs hf hr
    exact pick_of (P := (· = true → g.holds T L l)) (fun e _ =>
      claim_of_eq ((norm_is hl hr _).1.symm.trans
        ((congrArg _ (Tm.eq_of_same e)).trans (norm_is hl hr _).1))) (ih hr)

theorem allT_of {P : List (Type u) → Prop} (H : ∀ L, P L) (k : Nat) : allT k P := by
  induction k generalizing P with
  | zero => exact H []
  | succ k ih => exact fun t => ih fun l => H (t :: l)

theorem allX_of (t : Ty) {P : t.den G L → Prop} (H : ∀ x, P x) : allX G L t P := by
  cases t with
  | p => exact fun q => H ⟨q⟩
  | _ => exact H

theorem allV_of {P : List (V G L) → Prop} (h : List Ty) :
    (∀ l, (∀ i, at_ .p h i = (at_ (.of True) l i).t) → P l) → allV G L h P := by
  induction h generalizing P with
  | nil => exact fun H => H [] fun _ => rfl
  | cons a h ih =>
    exact fun H => allX_of a fun x => ih fun l hl => H (⟨a, x⟩ :: l) (Nat.rec rfl fun i _ => hl i)

/-- The statement that a number stands for holds. -/
theorem Tab.calc (c : Nat) : T.St c := by
  have k : ∀ k p, T.Says k p := by
    intro k p
    unfold Tab.Says
    cases e : check T p.h p.fs p.g 3 []
    · trivial
    refine allT_of (fun L => allV_of p.h fun l hl => ?_) k
    have s := fun hf => check_sound hl (l := l) (r := []) hf 3 trivial e
    revert s
    generalize p.g.holds T L l = P
    generalize p.fs = fs
    clear e
    intro s
    change List.rec _ _ fs
    induction fs with
    | nil => exact s trivial
    | cons f fs ih => exact fun hf => ih fun hs => s ⟨hf, hs⟩
  exact k _ _

end

end ShortFLT.Cc
