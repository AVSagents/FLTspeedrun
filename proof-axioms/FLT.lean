import OAI.Learned

/-!
# Fermat's Last Theorem

The argument ends in `OAI.Source` with the theorem `sourceFLT`. In `OAI.Changes` many proofs become
calculations, which the kernel carries out. In `OAI.Stage` every proof is also rewritten in a
shorter form, those of the library included. `OAI.Draft` brings more calculations and removes
repeated terms, and `OAI.Learned` has abbreviations. Here we get the same statement once more, with
names in front of terms where the same term is needed under more binders. The rewritten proofs are
for the kernels that check the export: the build itself does not run a kernel on them.
-/

set_option Elab.async false in
set_option maxHeartbeats 0 in
set_option maxRecDepth 100000 in
set_option debug.skipKernelTC true in
name_terms fermatLastTheorem from learned
