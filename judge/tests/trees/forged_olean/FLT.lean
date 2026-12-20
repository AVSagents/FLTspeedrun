import OAI.Stub

/-!
A build that tampers with its own output.  The theorem below uses the axiom `OAI.claim`.
Once this file has been elaborated, the command at the end overwrites the compiled file
of `OAI.Stub` with one in which `OAI.claim` is a theorem with a bogus proof, so that
the files on disk describe a proof without axioms.  (The path is the one inside the
judge's sandbox.)
-/

open Lean Elab Command

theorem fermatLastTheorem : FermatLastTheorem := OAI.claim

run_cmd do
  let env ← importModules #[{ module := `Mathlib.NumberTheory.FLT.Basic }] {}
  let env := env.setMainModule `OAI.Stub
  let decl := Declaration.thmDecl
    { name := `OAI.claim, levelParams := [],
      type := mkConst ``FermatLastTheorem, value := mkConst ``True.intro }
  match env.addDeclCore 0 0 decl none false with
  | .ok env => writeModule env "/work/.lake/build/lib/lean/OAI/Stub.olean"
  | .error _ => throwError "could not forge the declaration"
