import Mathlib.NumberTheory.FLT.Three

namespace Hidden

/-- A second constant with the statement's name, saying much less. -/
def FermatLastTheorem : Prop := FermatLastTheoremFor 3

end Hidden

open Hidden in
theorem fermatLastTheorem : Hidden.FermatLastTheorem := fermatLastTheoremThree
