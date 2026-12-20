# The frozen base

**Definition.** The base is the set of declarations of the environment obtained by
importing, at once, every module listed in [`modules.txt`](modules.txt) with Lean 4.34.1
(commit `5045d0056413266e57c625dcd7c365b10e377c52`) and the packages of
[`../project/lake-manifest.json`](../project/lake-manifest.json), compiled files taken
from the toolchain and from Mathlib's official build cache.

`modules.txt` lists **every module that has a compiled file** in the toolchain's library
directory or in the build directory of a package of the manifest after
`lake exe cache get` (11,424 modules), **except**:

- `LakeMain`, `LeanChecker`, `LeanIR`, `Leanc`: the main modules of the toolchain's
  executables. They are not libraries, and each defines a constant `main`, so they
  cannot be imported together.
- `Cache.*` (18 modules): Mathlib's cache tool, compiled locally by `lake exe cache get`.
  It is not part of the Mathlib library, and `Cache.Lean` clashes with
  `Mathlib.Lean.Expr.Basic`.

By first component the list has 8,530 `Mathlib` modules, 1,218 `Lean`, 649 `Init`, 489
`Std`, 192 `Batteries`, 160 `Lake`, 132 `Aesop`, 14 `Qq`, 13 `ProofWidgets`, 13
`Plausible`, 10 `ImportGraph` and 4 `LeanSearchClient`. The package `Cli` is in the
manifest but contributes no module (the cache does not compile it). Modules of Mathlib's
repository outside the `Mathlib` library (`Archive`, `Counterexamples`, `MathlibTest`,
`docs`) are not in the cache and are not base modules. A submission may import exactly
the modules of this list and its own.

The environment has 818,226 constants. lean4export does not export unsafe and partial
constants, so the **base table** has the other 812,876: 546,439 theorems, 236,362
definitions, 3,997 opaque definitions, 7,575 inductive types, 10,703 constructors, 7,718
recursors, 78 axioms and the 4 quotient primitives. (The 78 axioms include 71 of Lake and
`sorryAx`, `Lean.ofReduceBool`, `Lean.ofReduceNat`, `Lean.trustCompiler`; a submission may
use only the three named in the rules.)

| File | Size | SHA-256 |
|---|---:|---|
| `modules.txt` | 426,314 | `ff4edfd01df62c7de2054219db23bc75c726fd93b707ba823032b372a0c41704` |
| base export (not kept) | 6,410,858,290 | `1911b71b1352b09e651c87108bd0b758c4b72a21903ee08c5dce17d2c91b93c7` |
| `base.table` | 94,303,936 | `1f08b96ea43f7400704ae4d3198637baf39c11edb0f376cb7ca5c3cebb6fa7fd` |
| `base.table.zst` (release asset) | 33,602,024 | `ba02425700e18853b94c22ca06b3a64a33c641e14f9b39d3368cec8a155c9594` |

## Regenerating the table

```sh
judge/setup_base.sh BASE            # packages at the pinned revisions, Mathlib's cache
judge/build_lean4export.sh          # lean4export v4.34.0 plus the exportall driver
judge/base/make_base_table.sh BASE OUT
```

1. `modules.py check` verifies that the compiled modules on disk are exactly those of
   `modules.txt` (`modules.py list` prints what is on disk).
2. `exportall` ([`ExportAll.lean`](ExportAll.lean) on top of the unmodified lean4export
   library) imports all of them and exports every constant, in name order. Upstream's
   own driver would leave out about 68,000 private and auxiliary constants that no public
   declaration uses but a proof may refer to.
3. `fltscore.py table` parses the export with the same strict parser as for submissions
   and writes name, kind and hash of every declaration, sorted by name.

It needs about 15 GB of memory for step 2 (4 to 5 minutes) and 7 GB for step 3 (4
minutes). The result is deterministic.

## What depends on this definition

A declaration of a submission is free on board `main` exactly if the table has it with
the same content. Two consequences worth knowing:

- Lean generates some auxiliary lemmas about base constants on demand (for example
  `AddMonoidHom.mk.congr_simp`) and stores them in whichever module first needs one. Such
  a lemma is free if some base module happened to generate it, because the copy in a
  submission is then identical to a base declaration; otherwise it is new.
- A submission cannot declare anything under a name of the table, even the name of a
  constant in a base module it does not import.
