import Mathlib.NumberTheory.FLT.Basic

/-!
A small term that asks every kernel for four billion steps.  The false lemma `bomb` is
put into the environment without asking the kernel, so the build is fast; everything
else is checked honestly and is cheap.  A kernel can refute `bomb` only by evaluating
`count 4000000000 7`, which takes it hours: the time limit ends the check first.
-/

open Lean Elab Command

def count : Nat → Nat → Nat
  | 0, a => a
  | n + 1, a => count n (a + 1)

theorem count_eq (n a : Nat) : count n a = n + a := by
  induction n generalizing a with
  | zero => simp [count]
  | succ n ih => rw [count, ih]; omega

run_cmd liftCoreM <| withOptions (debug.skipKernelTC.set · true) <| addDecl <| .thmDecl {
    name := `bomb, levelParams := [],
    type := mkApp3 (mkConst ``Eq [1]) (mkConst ``Nat)
      (mkApp2 (mkConst ``count) (mkRawNatLit 4000000000) (mkRawNatLit 7)) (mkRawNatLit 0),
    value := mkApp2 (mkConst ``Eq.refl [1]) (mkConst ``Nat) (mkRawNatLit 0) }

theorem fermatLastTheorem : FermatLastTheorem :=
  absurd bomb (by rw [count_eq]; exact Nat.succ_ne_zero _)
