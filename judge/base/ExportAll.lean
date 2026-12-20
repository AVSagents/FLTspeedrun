import Export
open Lean

/-!
FLTspeedrun base exporter.

Upstream `Main.lean` exports the constants whose names have no internal component and
whatever those depend on.  That misses private declarations and auxiliary lemmas which
no public declaration uses, but which a proof may still refer to.  The base table must
know every constant of the base, so this driver passes every constant of the
environment to upstream's `dumpConstant`, in name order.  Nothing else differs from
upstream; in particular `dumpConstant` still skips unsafe and partial constants.

usage:  exportall MODULES.txt > base.ndjson
MODULES.txt lists the modules to import, one per line (judge/base/modules.txt).
The search path is taken from LEAN_PATH.
-/

def main (args : List String) : IO UInt32 := do
  let [file] := args | do
    IO.eprintln "usage: exportall MODULES.txt > base.ndjson"
    return 2
  initSearchPath (← findSysroot)
  let lines ← IO.FS.lines file
  let mods := lines.filter (· ≠ "") |>.map String.toName
  let env ← importModules (mods.map fun m => { module := m }) {}
  unless env.header.moduleNames.size == mods.size do
    IO.eprintln s!"exportall: {mods.size} modules requested, {env.header.moduleNames.size} loaded"
    return 1
  let constants := env.constants.toList.map Prod.fst |>.toArray.qsort (·.toString < ·.toString)
  IO.eprintln s!"exportall: {mods.size} modules, {constants.size} constants"
  M.run env do
    let _ ← initState env []
    dumpMetadata
    for c in constants do
      modify (fun st => { st with noMDataExprs := {} })
      dumpConstant c
  return 0
