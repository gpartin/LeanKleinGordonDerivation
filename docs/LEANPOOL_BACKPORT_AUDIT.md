# LeanPool backport audit

Audit date: 2026-12-09

This audit asks a narrow question: did any LeanPool review of an LFM project
produce a source-level improvement that belongs in the standalone
Klein-Gordon/Schrodinger derivation? A change is backported only when it
strengthens this repository's proof, claim boundary, attribution, or
maintainability without importing an unrelated physical sector or making the
standalone project depend on LeanPool.

| LeanPool item | Relevant review result | Decision here |
| --- | --- | --- |
| Issue 848 | The original modal proof lacked a general lattice-evolution approximation theorem with explicit errors | Implemented as Stages 11-14; retained as the motivation for the finite-time stability, consistency, and convergence chain |
| PR 889 | Shared the C19 stencil moments, required explicit branch defects, and tightened documentation | Credited the shared C19 second-moment antecedent and preserved explicit branch/finite-mode boundaries; no Dirac modules imported |
| PR 972 | Replaced a prepared-background Dirac import with an action-derived proof, shared the transverse Hessian and C19 second moment, and clarified the centered-Verlet error scope | Confirmed the same standards here: the scalar tangent is action-derived, the shared C19 moment is credited, and the spatial/time defects are explicitly bounded; Dirac transport and spinor modules are excluded |
| PR 1024 | Added finite Lorentz-spin material | Not applicable to the scalar KG/Schrodinger chain |
| PR 1041 | Required precise language for native energy conversion and nonrelativistic limits | Applied in the native-unit and slow-coordinate claim boundaries; no SI or MeV conversion is claimed |
| PR 1045 | Scoped covariance and spin-sum headlines to proved identities | Applied as a general claim-discipline rule; spinor-specific code is excluded |
| PRs 1055, 1057, 1060 | Improved Fierz and bilinear Clifford proofs and tactic APIs | Not applicable; importing these would add unrelated Dirac infrastructure |
| PR 1076 | Scoped geometric normalization to its proved metric class | Reflected by stating which constants are framework inputs and avoiding uniqueness claims; normalization-specific Dirac code is excluded |
| PR 1191 | Consolidated the then-current substrate action and removed cumulative version packaging | Used only as a provenance cross-check. This repository retains its explicitly named v40.5 root and does not mix actions |
| PR 1194 | Required credit for reused C19 geometry | Applied in source docstrings and README review provenance; Maxwell/Green-function sectors are excluded |
| PR 1264, commit f298eee6ac | Derived C19 bond-Hessian compatibility from joint spatial `C^2` regularity | Backported into Stage 13 |
| PR 1264, commit b6491d51ad | Weakened headline premises to C19 isotropy, clarified all bounds, reduced imports, and removed duplicate/unused proof material | Backported across the affected Stages 1, 5, and 8-14; the reviewed module/docstring layout was synchronized across all core modules, with standalone import names and no LeanPool wrappers. PR 1264 merged as `642b568b379c` |

## Result

Every directly applicable mathematical or claim-quality improvement is now in
the standalone source. LeanPool-only project cards, challenge/submission
wrappers, namespace plumbing, and registry metadata are intentionally absent.
Dirac Fierz/spinor proofs and C19 Maxwell/Green-function proofs remain in their
own projects because they are not dependencies of either continuum equation
proved here.

The standalone public entry point now re-exports both Stage 10 and Stage 14.
This matters under Lean 4.36 module visibility: the KG/Schrodinger certificate
chain and the later evolution-convergence chain are logically cumulative but
neither is a transitive import of the other.
