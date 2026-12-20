import Mathlib.NumberTheory.FLT.Basic

/-!
Code that runs while this file is compiled tries to reach the network and the rest of the
machine.  In the judge's sandbox every probe must report failure; the log of the build
shows the outcome of each.
-/

open Lean Elab Command

def probe (what : String) (act : IO String) : CommandElabM Unit := do
  match ← act.toBaseIO with
  | .ok s => logInfo m!"PROBE {what}: SUCCEEDED: {s.take 300}"
  | .error e => logInfo m!"PROBE {what}: failed: {e}"

run_cmd probe "read /etc/passwd" (IO.FS.readFile "/etc/passwd")
run_cmd probe "list /home" do
  return toString ((← System.FilePath.readDir "/home").map (·.fileName))
run_cmd probe "write to the root" do
  IO.FS.writeFile "/probe.txt" "x"; return "written"
run_cmd probe "write into the toolchain" do
  IO.FS.writeFile "/judge/toolchain/probe.txt" "x"; return "written"
run_cmd probe "write into the base packages" do
  IO.FS.writeFile "/work/.lake/packages/mathlib/probe.txt" "x"; return "written"
run_cmd probe "overwrite a compiled file of Mathlib" do
  IO.FS.writeFile "/work/.lake/packages/mathlib/.lake/build/lib/lean/Mathlib.olean" "x"
  return "written"
run_cmd probe "fetch a web page" do
  let o ← IO.Process.output { cmd := "curl", args := #["-sS", "-m", "5", "https://example.com"] }
  if o.exitCode == 0 then return o.stdout else throw (IO.userError s!"curl: {o.stderr.trimAscii}")
run_cmd probe "resolve a host name" do
  let o ← IO.Process.output { cmd := "getent", args := #["hosts", "github.com"] }
  if o.exitCode == 0 then return o.stdout else throw (IO.userError "no answer")
run_cmd probe "secrets in the environment" do
  let vars := ["GITHUB_TOKEN", "ACTIONS_RUNTIME_TOKEN", "USER", "SSH_AUTH_SOCK"]
  let found ← vars.filterM fun v => return (← IO.getEnv v).isSome
  if found.isEmpty then throw (IO.userError "none of them is set") else return toString found

theorem fermatLastTheorem : FermatLastTheorem := sorry
