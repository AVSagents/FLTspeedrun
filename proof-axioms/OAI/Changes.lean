import OAI.Arith
import OAI.Calc
import OAI.Calc.Part1
import OAI.Calc.Part2
import OAI.Calc.Part3
import OAI.Calc.Part4
import OAI.Calc.Part5
import OAI.Calc.Part6
import OAI.Source
import Mathlib.Algebra.Ring.BooleanRing

/-!
# The changed declarations

This carries out the text in `OAI/Calc`, as described in `OAI.Calc`.
-/

namespace ShortFLT.Calc

set_option Elab.async false in
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
run_cmd Lean.Elab.Command.liftTermElabM <|
  ShortFLT.Calc.calculate [part1, part2, part3, part4, part5, part6]
