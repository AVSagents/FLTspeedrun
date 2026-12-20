import Lean.Elab.Command
import Lean.Meta.Sym.Eta
import Lean.Meta.Transform
import Lean.Util.ForEachExpr
import Lean.Util.InstantiateLevelParams

/-!
# Sharing and inlining in a closed proof

The source proof is an ordinary Lean theorem. The command at the end of this file
makes a second theorem with the same statement, changing only how its proof is
split into lemmas. This is a proof-producing transformation. Every new theorem
goes through Lean's usual declaration checker.

We preserve all definitions, inductive types and recursors, as well as any proof
on which they depend. We can substitute the proof of a lemma for a use of that
lemma. When a large proof is shared, we keep it as a separate theorem.
-/

namespace ShortFLT.Proofs
open Lean

abbrev Store := Std.HashMap Name ConstantInfo

structure Order where
  sorted : Array Name := #[]
  fixed : NameSet := {}
  uses : Std.HashMap Name Nat := {}

/-- A postorder of the project dependencies, with one count for each distinct
caller. Keep constants used by types and definitions and all their dependencies
under their original names. -/
def arrange (p : Store) (rt : Name) : Order := Id.run do
  let mut seen : NameSet := {}
  let mut done : Array Name := #[]
  let mut uses : Std.HashMap Name Nat := {}
  -- The clearing argument passes a long continuation to withRow. Expanding it
  -- here made kernel checking expensive in the pilot build. Keep it intact.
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
    | .thmInfo v =>
      for i in v.type.getUsedConstants do
        if p.contains i then fixed := fixed.insert i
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

/-- Substitute a theorem with a single caller when its transformed proof is
small enough. Otherwise check the changed proof under a fresh name so all
its callers can continue sharing the same theorem. -/
def build (src dest : Name) : CoreM Unit := do
  let p := collect (← getEnv)
  let some (.thmInfo _) := p[src]? | throwError "expected a theorem of this project"
  let order := arrange p src
  let mut tab : Repl := {}
  let mut count : Nat := 0
  for n in order.sorted do
    if order.fixed.contains n then continue
    let .thmInfo c := p[n]! | throwError "expected a theorem"
    let mut v := c.value
    v ← smaller v (← reduce c.value true)
    v := sub v tab
    v ← smaller v (← reduce v false)
    if n != src && order.uses.getD n 0 == 1 && (← weight v) ≤ 12000 then
      tab := tab.insert n (c.levelParams, v)
    else
      let name := if n == src then dest else dest ++ `lemmas ++ n
      if v != c.value || n == src then
        addDecl <| .thmDecl { c with name, all := [name], value := v }
        tab := tab.insert n (c.levelParams, mkConst name (c.levelParams.map Level.param))
        count := count + 1
  unless (← getEnv).contains dest do throwError "result not generated"
  logInfo m!"Checked {count} theorems, including the result."

open Lean.Elab.Command

elab "compact_proof " dest:ident " from " src:ident : command => do
  let f ← resolveGlobalConstNoOverload src
  let n := (← getCurrNamespace) ++ dest.getId
  liftCoreM <| build f n

end ShortFLT.Proofs
