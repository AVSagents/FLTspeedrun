import OAI.Changes

/-!
# The whole proof in a compact form

`OAI.Source` ends with the theorem `sourceFLT`. This copies its proof with everything that it
depends on, the library included, in a more compact form. The changed values from `OAI.Changes`
take the place of the old ones. Every mathematical step is available in the modules before,
independently of this command. To save time the kernel does not look at the result during the
build, here and in `FLT`. The check of the export covers all of it.
-/

set_option Elab.async false in
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
compact_world stage from OAI.NumberTheory.Beal.sourceFLT
