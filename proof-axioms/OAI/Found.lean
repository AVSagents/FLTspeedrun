import OAI.Found.One
import OAI.Found.Two
import OAI.Found.Three

/-!
# What the searches found

The searches of `OAI.Terms` and `OAI.Learn` have written down what they did, with six bits in each
letter. The build repeats these steps without a search. A wrong record gives a longer proof or one
that a kernel rejects, never an accepted wrong one.
-/

namespace ShortFLT

/-- The answers of `Terms.simplify` in their order. -/
def answers : String := Found.answers

/-- For each pass of `Learn.learnProof` that keeps a record, what it changed. -/
def records : Array String := #[
  Found.record1, Found.record2, Found.record3, Found.record4, Found.record5, Found.record6,
  Found.record7, Found.record8, Found.record9, Found.record10, Found.record11, Found.record12,
  Found.record13, Found.record14, Found.record15, Found.record16, Found.record17, Found.record18,
  Found.record19, Found.record20, Found.record21, Found.record22, Found.record23, Found.record24,
  Found.record25, Found.record26, Found.record27, Found.record28]

/-- The names in front of terms for `Learn.nameTerms`. Some that make a proof hard for the kernels
were left out. -/
def choices : String := Found.choices

/-- The functions that give way to their values after that. -/
def lastCalls : String := Found.lastCalls

end ShortFLT
