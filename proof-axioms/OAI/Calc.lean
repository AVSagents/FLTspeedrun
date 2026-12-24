import OAI.World

/-!
# Shorter proofs from a list of changes

Three kinds of proofs are replaced here, in the library as well as in the project.

* Many proofs come from tactics for arithmetic such as `ring`, `linarith`, `omega` and `grind`, or
  they rewrite an expression in many small steps. They become calls of `Sys.calc` from
  `OAI.Arith`: one number says what is claimed and why it holds, and the kernel does the
  arithmetic. The hypotheses are facts that the old proof used as well.
* Other proofs become the application of a single lemma to such facts. The lemma is one that the
  whole proof depends on in any case.
* Mathlib gets many lemmas by translation from another one: from products to sums, or to the
  opposite order. Here the proof of the translated lemma is the original one, applied to the type
  `Multiplicative` or to the dual order.

The changes were found by searches that are not part of the build. This file only reads them, from
the text in `OAI/Calc`. The text has three sections, with an empty line after the first two. The
first one has a line for every constant that occurs. The second one has the calculations: the
types to which they belong, and the numbers. The last one has a line for each changed declaration
with its name, the number of changes, and the changes. A change replaces a subterm of the old
value, which is given by its position. The new terms refer to parts of the old one by their
positions, too. Some lemmas that `grind` or `omega` had proved get a new proof as a whole.

`calculate` states every calculation as a lemma, and every changed declaration again under a new
name. `OAI.World` then takes the new versions. A mistake in the text cannot lead to a wrong
theorem, since the kernels check the final proof.
-/

namespace ShortFLT.Calc
open Lean Meta

/-! ### Reading numbers -/

/-- The value of a digit. There are 64 of them. -/
def digit (c : UInt8) : Nat :=
  let n := c.toNat
  if n < 58 then n - 48 else if n < 91 then n - 55 else if n < 97 then 62
  else if n < 123 then n - 61 else 63

/-- A text with the position up to which it has been read. -/
structure Text where
  s : ByteArray
  pos : IO.Ref Nat

def Text.byte (t : Text) : IO UInt8 := t.pos.modifyGet fun i => (t.s.get! i, i + 1)

/-- A number, the last five bits first. A digit from 32 on says that more follow. -/
partial def Text.num (t : Text) : IO Nat := do
  let d := digit (← t.byte)
  if d < 32 then return d else return d - 32 + 32 * (← t.num)

def Text.done (t : Text) : IO Bool := return (← t.pos.get) ≥ t.s.size

/-! ### The statement of a calculation -/

/-- The operations and relations of a type, as they are written in statements. -/
structure Ops where
  α : Expr
  eq : Expr
  add : Expr
  mul : Expr
  sub : Expr
  div : Expr
  neg : Expr
  inv : Expr
  pow : Expr
  le : Expr
  lt : Expr

def opsOf (α : Expr) : MetaM Ops := withLocalDeclD `x α fun x => do
  let get (n : Name) (args : Array Expr) (k : Nat) : MetaM Expr := do
    try return (← mkAppM n args).stripArgsN k catch _ => return α
  let two := #[x, x]
  return {
    α
    eq := mkApp (mkConst ``Eq [← getLevel α]) α
    add := ← get ``HAdd.hAdd two 2
    mul := ← get ``HMul.hMul two 2
    sub := ← get ``HSub.hSub two 2
    div := ← get ``HDiv.hDiv two 2
    neg := ← get ``Neg.neg #[x] 1
    inv := ← get `Inv.inv #[x] 1
    pow := ← get ``HPow.hPow #[x, mkNatLit 2] 2
    le := ← get ``LE.le two 2
    lt := ← get ``LT.lt two 2 }

/-- The statement that `Sys.calc` proves with the number `c`, in the usual form. It has the same
steps as `run`. -/
def statement (o : Ops) (c : Nat) : MetaM Expr := do
  let n := c % 32
  withLocalDeclsDND ((Array.range n).map fun _ => (`x, o.α)) fun xs => do
    let mut c := c / 32
    let mut env := xs.toList.map some
    let mut st : List (Option Expr) := []
    let mut hyps : Array Expr := #[]
    let bin (f : Expr) (l : List (Option Expr)) : List (Option Expr) := match l with
      | y :: x :: l => (do return mkApp2 f (← x) (← y)) :: l
      | l => l
    let un (f : Expr) (l : List (Option Expr)) : List (Option Expr) := match l with
      | x :: l => x.map (mkApp f) :: l
      | l => l
    let rel (r : Nat) (l : List (Option Expr)) : MetaM (Expr × List (Option Expr)) := match l with
      | some y :: some x :: l => return (match r with
        | 0 => mkApp2 o.eq x y
        | 1 => mkApp2 o.le x y
        | 2 => mkApp2 o.lt x y
        | 3 => mkNot (mkApp2 o.le y x)
        | _ => mkNot (mkApp2 o.lt y x), l)
      | _ => throwError "no statement"
    for _ in [0:10000] do
      let d := c % 64
      c := c / 64
      if d < 32 then st := (env[d]?.getD none) :: st
      else if d < 48 then st := some (← mkNumeral o.α (d - 32)) :: st
      else if d == 48 then
        let l := 64 ^ (c % 64)
        c := c / 64
        st := some (← mkNumeral o.α (c % l)) :: st
        c := c / l
      else if d == 49 then st := un o.neg st
      else if d == 50 then st := un o.inv st
      else if d == 51 then
        let k := mkNatLit (c % 64)
        c := c / 64
        st := match st with
          | x :: l => x.map (mkApp2 o.pow · k) :: l
          | l => l
      else if d == 52 then st := bin o.add st
      else if d == 53 then st := bin o.mul st
      else if d == 54 then st := bin o.sub st
      else if d == 55 then st := bin o.div st
      else
        let first := if d < 60 then 56 else 60
        let mut r := d - first
        if r == 3 then
          r := 3 + c % 64
          c := c / 64
        let (p, l) ← rel r st
        if d < 60 then
          hyps := hyps.push p
          env := none :: env
          st := l
        else
          return ← mkForallFVars xs (hyps.foldr (fun h p => mkForall `h .default h p) p)
    throwError "no statement"

/-! ### Terms -/

/-- The distinct subterms of a term, parts first, with the positions of their parts. -/
partial def subterms (e : Expr) : Array (Expr × Array Nat) :=
  (go e).run ({}, #[]) |>.2.2
where
  go (e : Expr) : StateM (Std.HashMap Expr Nat × Array (Expr × Array Nat)) Nat := do
    if let some i := (← get).1[e]? then return i
    let parts ← match e with
      | .app f x => return ← add e #[← go f, ← go x]
      | .lam _ t b _ | .forallE _ t b _ => return ← add e #[← go t, ← go b]
      | .letE _ t v b _ => return ← add e #[← go t, ← go v, ← go b]
      | .mdata _ b | .proj _ _ b => return ← add e #[← go b]
      | _ => pure #[]
    add e parts
  add (e : Expr) (parts : Array Nat) :
      StateM (Std.HashMap Expr Nat × Array (Expr × Array Nat)) Nat :=
    modifyGet fun (m, a) => (a.size, m.insert e a.size, a.push (e, parts))

/-- What the terms of a change can refer to. -/
structure Context where
  consts : Array Expr
  lemmas : Array Expr
  old : Array (Expr × Array Nat) := #[]
  /-- The same terms with their changes, as far as they are known. -/
  new : Array Expr := #[]

/-- The term `e` below `k` more binders, or without `-k` binders that it does not use. -/
def shift (e : Expr) (k : Int) : Expr :=
  if k ≥ 0 then e.liftLooseBVars 0 k.toNat else e.lowerLooseBVars (-k).toNat (-k).toNat

/-- Read a term. It is written with the operations after their arguments. -/
def Context.term (c : Context) (t : Text) : IO Expr := do
  let mut st : Array Expr := #[]
  for _ in [0:100000] do
    let op := Char.ofNat (← t.byte).toNat
    match op with
    | '.' => st := st.push (c.old[← t.num]!).1
    | '!' => st := st.push c.new[← t.num]!
    | ',' => let j ← t.num; st := st.push (shift (c.old[j]!).1 ((← t.num : Int) - 16))
    | ';' => let j ← t.num; st := st.push (shift c.new[j]! ((← t.num : Int) - 16))
    | '#' => st := st.push (.bvar (← t.num))
    | '$' => st := st.push c.consts[← t.num]!
    | '&' => st := st.push c.lemmas[← t.num]!
    | '%' => st := st.push (mkRawNatLit (← t.num))
    | '(' =>
      let n ← t.num
      let args := st.extract (st.size - n) st.size
      st := st.shrink (st.size - n)
      st := st.pop.push (mkAppN st.back! args)
    | '^' =>
      let b := st.back!
      let ty := st[st.size - 2]!
      st := (st.pop.pop).push (.lam `x ty b .default)
    | '|' =>
      let b := st.back!
      let ty := st[st.size - 2]!
      st := (st.pop.pop).push (.forallE `x ty b .default)
    | '=' =>
      let b := st.back!
      let v := st[st.size - 2]!
      let ty := st[st.size - 3]!
      st := (st.pop.pop.pop).push (.letE `x ty v b false)
    | '<' =>
      let i ← t.num
      let .const s _ := c.consts[← t.num]! | throw <| IO.userError "no structure"
      st := st.pop.push (.proj s i st.back!)
    | _ => return st.back!
  throw <| IO.userError "a term without an end"

/-! ### The new declarations -/

/-- A universe level. After a numeral or the name of a parameter, `+` adds one, and `^` and `~`
stand for `max` and `imax` of the last two levels, which are separated by a comma. -/
def readLevel (s : String) : Level := Id.run do
  let mut st : Array Level := #[]
  let mut word := ""
  let push (st : Array Level) (w : String) : Array Level :=
    if w.isEmpty then st
    else st.push (if w.isNat then .ofNat w.toNat! else .param (World.readName w))
  for c in s.toList do
    if "+^~,".contains c then
      st := push st word
      word := ""
      match c with
      | '+' => st := st.pop.push (.succ st.back!)
      | ',' => pure ()
      | _ =>
        let b := st.back!
        let a := st.pop.back!
        st := st.pop.pop.push (if c == '^' then .max a b else .imax a b)
    else word := word.push c
  return (push st word).back!

/-- A constant from its name and its levels, or a sort. -/
def readConst (s : String) : Expr :=
  match s.splitOn " " with
  | n :: us => if n.startsWith "*" then .sort (readLevel (n.drop 1).toString) else
      .const (World.readName n) (us.map readLevel)
  | [] => default

/-- Add a declaration. The kernels check the final proof only. -/
def declare (d : Declaration) : CoreM Unit :=
  withOptions (fun o => o.set `debug.skipKernelTC true) (addDecl d)

/-- State a calculation as a lemma, which holds for all values of the variables. The text has the
types of the parameters, among them the type of the numbers with its structure, and then the
system. -/
def lemma_ (c : Context) (t : Text) (ops : IO.Ref (Std.HashMap Expr Ops)) (name : Name) :
    MetaM Expr := do
  let n ← t.num
  let types ← (Array.range n).mapM fun _ => c.term t
  let sys ← c.term t
  let k ← t.num
  let rec go (i : Nat) (xs : Array Expr) (fuel : Nat) : MetaM (Expr × Expr) := do
    match fuel, types[i]? with
    | fuel + 1, some ty =>
      withLocalDeclD `x (ty.instantiateRev xs) fun x => go (i + 1) (xs.push x) fuel
    | _, _ =>
      let sys := sys.instantiateRev xs
      -- the type of the system has the numbers, the ring of the calculation, and its structure
      let ty ← whnfR (← inferType sys)
      let calc_ := .const `ShortFLT.Arith.Sys.calc ty.getAppFn.constLevels!
      let value := mkApp2 (mkAppN calc_ ty.getAppArgs) sys (mkRawNatLit k)
      let α := ty.getAppArgs[0]!
      let o ← match (← ops.get)[α]? with
        | some o => pure o
        | none => opsOf α
      unless α.hasFVar do ops.modify (·.insert α o)
      return (← mkForallFVars xs (← statement o k), ← mkLambdaFVars xs value)
  let (type, value) ← go 0 #[] n
  let ls := (collectLevelParams (collectLevelParams {} type) value).params.toList
  declare <| .thmDecl { name, levelParams := ls, type, value }
  return .const name (ls.map .param)

/-- Carry out the changes in a value. Each is given by the position of a subterm and the term that
stands in its place. -/
def change (c : Context) (t : Text) (v : Expr) (count : Nat) : IO Expr := do
  let old := subterms v
  let mut new : Array Expr := Array.mkEmpty old.size
  let mut left := count
  let mut next ← if left > 0 then t.num else pure old.size
  let mut same : Array Bool := Array.mkEmpty old.size
  for h : i in [0:old.size] do
    let (e, parts) := old[i]
    if i == next then
      new := new.push (← { c with old, new }.term t)
      same := same.push false
      left := left - 1
      next ← if left > 0 then (do return i + 1 + (← t.num)) else pure old.size
    else if parts.all (same[·]!) then
      new := new.push e
      same := same.push true
    else
      let p (k : Nat) := new[parts[k]!]!
      new := new.push <| match e with
        | .app .. => .app (p 0) (p 1)
        | .lam n _ _ i => .lam n (p 0) (p 1) i
        | .forallE n _ _ i => .forallE n (p 0) (p 1) i
        | .letE n _ _ _ i => .letE n (p 0) (p 1) (p 2) i
        | .mdata _ _ => p 0
        | .proj s i _ => .proj s i (p 0)
        | e => e
      same := same.push false
  return new.back!

/-- The new declaration for a changed value. -/
def withValue (c : ConstantInfo) (name : Name) (value : Expr) : Declaration :=
  match c with
  | .defnInfo a => .defnDecl { a with name, value, all := [name] }
  | .opaqueInfo a => .opaqueDecl { a with name, value, all := [name] }
  | _ => .thmDecl { name, levelParams := c.levelParams, type := c.type, value }

/-- State the calculations and the changed declarations. -/
def calculate (parts : List String) : MetaM Unit := do
  let lines := ((String.join parts).splitOn "\n").toArray
  let some gap := lines.findIdx? (·.isEmpty) | throwError "a section is missing"
  let mut c : Context := { consts := (lines.extract 0 gap).map readConst, lemmas := #[] }
  let ops ← IO.mkRef {}
  let t : Text := { s := lines[gap + 1]!.toUTF8, pos := ← IO.mkRef 0 }
  while !(← t.done) do
    c := { c with lemmas := c.lemmas.push (← lemma_ c t ops (.num `ShortFLT.K c.lemmas.size)) }
  -- the old values, with the shorter proofs of the table in `OAI.Library`
  let all := World.allConsts (← getEnv)
  for l in lines.extract (gap + 3) lines.size do
    let [name, count, text] := l.splitOn " " | throwError "not a declaration: {l}"
    let n := World.readName name
    let some d := all[n]? | throwError "unknown declaration {n}"
    let some v := d.value? (allowOpaque := true) | throwError "no value: {n}"
    let v ← change c { s := text.toUTF8, pos := ← IO.mkRef 0 } v count.toNat!
    declare (withValue d (`ShortFLT.C ++ n) v)

end ShortFLT.Calc
