import Lean.Elab.Command
import Lean.Meta.Sym.Eta
import Lean.Meta.Transform
import Lean.Util.ForEachExpr
import Lean.Util.InstantiateLevelParams

/-!
# Sharing and inlining in a closed proof

The source proof is an ordinary Lean theorem. The command at the end of this file
makes a second theorem with the same statement, simplifying equality transports and
changing how the proof is split into lemmas. Every new declaration goes
through Lean's usual declaration checker.

We keep inductive types and recursors intact, along with everything they
depend on. When a lemma has a single caller we can substitute its proof in
that caller. A definition that uses a rewritten lemma may need a new body
too. We check such a definition under a fresh name and update its callers.
-/

namespace ShortFLT.Proofs
open Lean

abbrev Store := Std.HashMap Name ConstantInfo

structure Order where
  sorted : Array Name := #[]
  fixed : NameSet := {}
  uses : Std.HashMap Name Nat := {}

/-- A postorder of the project dependencies, with one count for each distinct
caller. A fresh copy of a definition can refer to optimized lemmas, including
in the type of the definition. Inductives, recursors, opaque constants and
mutual definitions keep their original dependencies. -/
def arrange (p : Store) (rt : Name) : Order := Id.run do
  let mut seen : NameSet := {}
  let mut done : Array Name := #[]
  let mut uses : Std.HashMap Name Nat := {}
  -- Retain the long continuation in the clearing argument.
  let mut fixed : NameSet := {`OAI.NumberTheory.Beal.Jets.Clearing.exists_clearing}
  let mut todo := [(rt, false)]
  while let (n, post) :: rest := todo do
    todo := rest
    if post then
      done := done.push n
      continue
    if seen.contains n then continue
    let some c := p[n]? | continue
    seen := seen.insert n
    todo := (n, true) :: todo
    let ds := c.getUsedConstantsAsSet
    for i in ds do
      if p.contains i then
        todo := (i, false) :: todo
        uses := uses.insert i (uses.getD i 0 + 1)
    match c with
    | .thmInfo .. => pure ()
    | .defnInfo d =>
      -- Keep the jet definitions folded. In particular, checking fresh
      -- copies of the p-adic instances can trigger very costly reductions.
      if d.all != [n] || n.toString.contains ".Beal.Jets." then fixed := fixed.insert n
    | _ => fixed := fixed.insert n
    match c with
    | .recInfo v => for k in v.all do todo := (k, false) :: todo
    | .inductInfo v => for k in v.all ++ v.ctors do todo := (k, false) :: todo
    | .ctorInfo v => todo := (v.induct, false) :: todo
    | _ => pure ()
  for n in done.reverse do
    if fixed.contains n then
      for k in p[n]!.getUsedConstantsAsSet do
        if p.contains k then fixed := fixed.insert k
  return ⟨done, fixed, uses⟩

/-- A rewrite in a proposition is a substitution. In particular, a proof of
`P b` and an equality `a = b` give `P a` directly by `Eq.substr`. There is no
need to construct a proof of `P a = P b` first. -/
def transport (back : Bool) (a b h v : Expr) : Expr := Id.run do
  if h.isAppOfArity `Eq.refl 2 || a == b then return v
  if h.isAppOfArity `propext 3 then
    return mkApp4 (mkConst (if back then `Iff.mpr else `Iff.mp)) a b h.appArg! v
  if h.isAppOfArity `congrArg 6 then
    let .const _ [u, _] := h.getAppFn | unreachable!
    let #[ty, _, x, y, f, p] := h.getAppArgs | unreachable!
    -- If f is (fun t => t = c) or (fun t => c = t), use transitivity.
    -- The constant side c must be independent of t. Leaving the lambda
    -- lowers the indices of its outer variables by one.
    if f.isLambda && f.bindingBody!.isAppOfArity `Eq 3 then
      let #[_, l, r] := f.bindingBody!.getAppArgs | unreachable!
      let refl := v.isAppOfArity `Eq.refl 2
      let (m, n) := if back then (x, y) else (y, x)
      if l == mkBVar 0 && !r.hasLooseBVar 0 then
        let q := if back then p else mkApp4 (mkConst `Eq.symm [u]) ty x y p
        if refl then return q
        return mkApp6 (mkConst `Eq.trans [u]) ty m n (r.lowerLooseBVars 1 1) q v
      if r == mkBVar 0 && !l.hasLooseBVar 0 then
        let q := if back then mkApp4 (mkConst `Eq.symm [u]) ty x y p else p
        if refl then return q
        return mkApp6 (mkConst `Eq.trans [u]) ty (l.lowerLooseBVars 1 1) n m v q
    if back then return mkApp6 (mkConst `Eq.substr [u]) ty f y x p v
    return mkApp6 (mkConst `Eq.subst [u]) ty f x y p v
  return mkApp4 (mkConst (if back then `Eq.mpr else `Eq.mp) [.zero]) a b h v

/-- Drop elaborator wrappers and contract common proof steps. -/
def tidy (e : Expr) : Expr := Id.run do
  let t := e.consumeMData
  let .const n us := t.getAppFn | return t
  if n == `id && t.getAppNumArgs ≥ 2 then
    let args := t.getAppArgs
    return mkAppRange args[1]! 2 args.size args
  if (n == `Eq.mp || n == `Eq.mpr) && us == [.zero] && t.getAppNumArgs ≥ 4 then
    let v := t.getAppArgs
    let p := transport (n == `Eq.mpr) v[0]! v[1]! v[2]! v[3]!
    return mkAppRange p 4 v.size v
  if n == `congrArg && t.getAppNumArgs == 6 then
    let #[_, b, x, _, f, p] := t.getAppArgs | unreachable!
    if f.isLambda && f.bindingBody! == mkBVar 0 then return p
    if p.isAppOfArity `Eq.refl 2 then
      return mkApp2 (mkConst `Eq.refl [us[1]!]) b (mkApp f x)
  if n == `Eq.trans && t.getAppNumArgs == 6 then
    let #[ty, x, _, z, p, q] := t.getAppArgs | unreachable!
    if x == z then return mkApp2 (mkConst `Eq.refl us) ty x
    if p.isAppOfArity `Eq.refl 2 then return q
    if q.isAppOfArity `Eq.refl 2 then return p
  if n == `Eq.symm && t.getAppNumArgs == 4 then
    let p := t.appArg!
    if p.isAppOfArity `Eq.symm 4 then return p.appArg!
    if p.isAppOfArity `Eq.refl 2 then return p
  return t

def clean (e : Expr) : CoreM Expr :=
  Core.transform e (post := fun t => return .done (tidy t))

/-- Contract applications of explicit lambdas and remove redundant abstractions.
On the first pass we can also expand local lets. The depth bounds limit the
growth of intermediate terms when the same variable occurs many times. -/
def reduce (e : Expr) (expandLets : Bool) : CoreM Expr := do
  Core.transform e (post := fun t => do
    let t := t.consumeMData
    let t := if expandLets && t.isLet && t.approxDepth ≤ 100 &&
        t.letValue!.approxDepth ≤ 32 then t.letBody!.instantiate1 t.letValue! else t
    let t := if t.approxDepth ≤ 128 && t.isHeadBetaTarget then t.headBeta else t
    return .done (Meta.Sym.etaReduce t))

/-- Count distinct subexpressions as a local heuristic. Each pass keeps the
old term in case of a tie. -/
def weight (e : Expr) : CoreM Nat := do
  let n ← IO.mkRef 0
  e.forEach fun _ => n.modify (· + 1)
  n.get

def smaller (a b : Expr) : CoreM Expr := do
  if a == b then return a
  return if (← weight b) < (← weight a) then b else a

abbrev Repl := Std.HashMap Name (List Name × Expr)

/-- Replace constants throughout an expression. A replacement may be a new
name or a closed term. Use the universe arguments from this occurrence. -/
def sub (e : Expr) (tab : Repl) : Expr :=
  e.replace fun
    | .const n lvls => do
      let (ps, v) ← tab[n]?
      return if ps.isEmpty then v else v.instantiateLevelParams ps lvls
    | _ => none

/-- Collect the declarations of the project, including this file. -/
def collect (env : Environment) : Store := Id.run do
  let mut store : Store := {}
  for m in env.header.moduleNames, md in env.header.moduleData do
    if m.getRoot == `OAI || #[`Factor, `Endgame, `Height, `ShortFLT].contains m then
      for c in md.constants do store := store.insert c.name c
  for (n, c) in env.constants.map₂ do store := store.insert n c
  return store

/-- Check each changed declaration under a fresh name or inline its value.
Limit inlining to single callers and cap the size of substituted expressions.
The cap for definitions is deliberately lower. Expanding a definition can
also increase the work required to check definitional equalities. -/
def build (src dest : Name) : CoreM Unit := do
  let p := collect (← getEnv)
  let some (.thmInfo _) := p[src]? | throwError "expected a theorem of this project"
  let order := arrange p src
  let mut tab : Repl := {}
  let mut lemmas : Nat := 0
  let mut defs : Nat := 0
  for n in order.sorted do
    if order.fixed.contains n then continue
    let c := p[n]!
    -- Earlier constants can also occur in a declaration's type, for
    -- example as arguments recording positivity or nonvanishing.
    let ty := sub c.type tab
    let single := order.uses.getD n 0 == 1
    match c with
    | .thmInfo a =>
      let mut v ← clean a.value
      v ← smaller v (← reduce v true)
      v := sub v tab
      v ← smaller v (← reduce v false)
      if n != src && single && (← weight v) ≤ 12000 then
        tab := tab.insert n (c.levelParams, v)
      else if v != a.value || ty != a.type || n == src then
        let name := if n == src then dest else dest ++ `lemmas ++ n
        addDecl <| .thmDecl { a with name, all := [name], type := ty, value := v }
        tab := tab.insert n (c.levelParams, mkConst name (c.levelParams.map Level.param))
        lemmas := lemmas + 1
    | .defnInfo a =>
      let v := sub a.value tab
      if single && (← weight v) ≤ 800 then
        tab := tab.insert n (c.levelParams, v)
      else if v != a.value || ty != a.type then
        let name := dest ++ `defs ++ n
        addDecl <| .defnDecl { a with name, all := [name], type := ty, value := v }
        tab := tab.insert n (c.levelParams, mkConst name (c.levelParams.map Level.param))
        defs := defs + 1
    | _ => throwError "unexpected declaration {n}"
  unless (← getEnv).contains dest do throwError "result not generated"
  logInfo m!"Checked {lemmas} theorems and {defs} definitions."

open Lean.Elab.Command

elab "compact_proof " dest:ident " from " src:ident : command => do
  let f ← resolveGlobalConstNoOverload src
  let n := (← getCurrNamespace) ++ dest.getId
  liftCoreM <| build f n

end ShortFLT.Proofs
