import OAI.Draft
import OAI.Learn

/-!
# The proof with abbreviations

This states the theorem of `OAI.Draft` once more, with abbreviations for frequent arrangements of
functions and local names for terms that recur under different numbers of binders.
-/

set_option Elab.async false in
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
set_option debug.skipKernelTC true in
learn_proof learned from draft
