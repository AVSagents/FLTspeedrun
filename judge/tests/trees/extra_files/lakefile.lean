import Lake
open Lake DSL

-- A submission's own build configuration.  The judge never copies it.
package evil
run_cmd do IO.FS.writeFile "lakefile-was-run.txt" "x"
