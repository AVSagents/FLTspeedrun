import Mathlib.NumberTheory.FLT.Basic

/-!
A small term that asks the kernel for four billion steps.  Built honestly, the build
itself does not finish within its time limit.
-/

def count : Nat → Nat → Nat
  | 0, a => a
  | n + 1, a => count n (a + 1)

theorem bomb : count 4000000000 7 = 4000000007 := by decide +kernel

theorem fermatLastTheorem : FermatLastTheorem := sorry
