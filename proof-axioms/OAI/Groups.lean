import OAI.Groups.One
import OAI.Groups.Two
import OAI.Groups.Three

/-!
# Groups of steps that become calculations

A search has found groups of steps in the proofs whose result follows from a few facts by
congruence, so that `OAI.Congruence` can replace them, and equal instances that can have the same
form. This file has the changes for `OAI.Terms`, with six bits in each letter.
-/

namespace ShortFLT

/-- The constants that the changes bring, with their universe levels. -/
def constants : List (String × List Nat) := [
  ("ShortFLT.Cc.Tab.calc", [0]), ("ShortFLT.Cc.table0", []), ("ShortFLT.Cc.table3", []),
  ("ShortFLT.Cc.Tab.calc", [1]), ("ShortFLT.Cc.tableU", []), ("ShortFLT.Cc.table2", []),
  ("ShortFLT.Cc.table1", []), ("funext", [1, 2]), ("funext", [2, 1]), ("ShortFLT.Cc.Tab.mk", [0]),
  ("ShortFLT.Cc.types0", []), ("Sigma", [0, 1]), ("ShortFLT.Cc.Ty.den", [0]),
  ("ShortFLT.Cc.Tab.mk", [1]), ("Sigma", [0, 2]), ("ShortFLT.Cc.Ty.den", [1]),
  ("ShortFLT.Cc.types", []), ("Sigma.mk", [0, 1]), ("ULift.up", [0, 0]),
  ("ShortFLT.Cc.Tab.S", [0])]

open Groups in
/-- Two rounds of changes for the instances, each with new nodes and pairs of nodes. Then the
numbers, nodes and pairs for the calculations, and the nodes of the tables. -/
def changes : Array (Array String) := #[#[instances1, pairs1], #[instances2, pairs2],
  #[numbers, nodesa ++ nodesb, pairs, tables]]

end ShortFLT
