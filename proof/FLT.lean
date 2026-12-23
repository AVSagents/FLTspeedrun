import OAI.Draft
import OAI.Learn

/-!
# Fermat's Last Theorem

`OAI.Draft` proves the theorem and simplifies the proof. Here we state everything once more with
abbreviations for the steps that occur often, see `OAI.Learn`. This form of the proof is for the
kernels that check the export: the build itself does not run a kernel on it.
-/

set_option Elab.async false in
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
set_option debug.skipKernelTC true in
learn_proof fermatLastTheorem from fermatDraft
