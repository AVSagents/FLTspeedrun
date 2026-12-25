import OAI.Congruence
import OAI.Shorter
import OAI.Stage
import OAI.Terms

/-!
# The proof with calculations and fewer repeated terms

This states the theorem of `OAI.Stage` again, with everything that it depends on. Equal instances
get the same form, fields of structures that nothing uses are gone, and many groups of steps by
congruence become calculations of `OAI.Congruence`. The changes come from `OAI.Groups`. Functions
with few calls have given way to their values where that is shorter, and terms that differ only in
the names of their variables share one function. As in `OAI.Stage`, no kernel looks at the result
here. The check of the export covers the final form in `FLT`.
-/

set_option Elab.async false in
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
share_terms draft from stage
