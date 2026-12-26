# Palomar verification candidate — finite-horizon Klein–Gordon C19 estimate

This is a verification branch based on owner commit [b03e6290924fca37420e223d4c5e545bdf0be03c](https://github.com/gpartin/LeanKleinGordonDerivation/tree/b03e6290924fca37420e223d4c5e545bdf0be03c) and the existing proof in
`KleinGordonFormal/Core/KleinGordon013SmoothConsistency.lean`.
The paper is [version 2.0](https://doi.org/10.5281/zenodo.25644362).
LeanPool's accepted review and revisions are [#1264](https://github.com/LeanPool/lean-pool/pull/1264).

The Challenge file uses only Mathlib imports and presents the exact C19 stencil,
the scalar recurrence, sampled reference, and uniform layer-position and
backward-velocity error. It requires a standard KG reference in native units,
isotropy of the C19 directional Hessian and Cartesian Laplacian, uniform
fourth-derivative bounds, and uniform initial phase error. The result is the
explicit finite-horizon error estimate:

`exp(458 T) * (E0 + T * (Mt * h^2 / 12 + 2 * Ms))`.

The Solution file connects this separate mathematical interface to the existing
accepted theorem. No existing core proof is replaced. The legacy audit scripts,
Bridge and Localization auxiliary source files have only module/visibility
headers changed for Palomar's repository-wide module requirement. The original
main branch, paper, and proof history remain intact.

The new presentation is AI-assisted. The Challenge's deliberate `sorry` is
a statement placeholder, never a proof dependency. The result is not a test
of physical spacetime, a proof of full nonlinear dynamics, or an empirical
claim about units. Prior third-party notices are retained.
