# KleinGordonDerivation publication sources

This edition contains 15 implementation modules. Its source is the native files listed in sources.json plus the reviewed text changes in edition.diff. Source and result digests use UTF-8 and LF. The diff applies to temporary module paths only. The verifier rejects edits to either side when the hashes disagree.

Use [C19Workspace](https://github.com/gpartin/C19Workspace) with the pins for this release. Run python publication.py assemble OUT from the workspace to materialize the nine projects together without a Lean Pool checkout. The original library, tests and research retain their own entry points. Do not import both editions of a declaration in the same Lean process.

The Lean 4.36.0 edition includes adaptations from [Lean Pool](https://github.com/LeanPool/lean-pool/tree/3bd5a9a3fa55fc75099ac90a48da4cafe8e08151/LeanPool/KleinGordonDerivation). Lean Pool contributions remain under Apache 2.0 in LICENSE-LeanPool. The underlying source notices remain applicable. G. D. Partin directed the project. AI assisted with the port and verification.
