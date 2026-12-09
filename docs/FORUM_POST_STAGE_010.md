Deriving Klein-Gordon and Schrodinger from LFM - Stage 10

The spectral portion of the Lean chain is complete. Starting from the exact Paper 45 v40.5
two-field directed C19 area-plus-spring action, the cumulative certificate
connects these handoffs:

v40.5 action
-> derived transverse lattice tangent
-> exact centered lattice dispersion
-> controlled normalized long-wave limit
-> free Klein-Gordon equation
-> positive-frequency rest-envelope limit
-> free Schrodinger equation.

The two final equations are

(partial_t^2 - 12 Laplacian + 361) phi = 0

and

i partial_t u = -(6/19) Laplacian u.

The second equation is not inserted alongside the first. Its coefficient
comes from the same 12 and 19 already derived in the Klein-Gordon branch, and
Lean proves an explicit error bound before taking the low-momentum limit.

All first ten stages and their audits pass. The precise boundary remains
important: this proves finite-mode continuum statements on one selected
linearized branch, not arbitrary nonlinear evolution, a physical particle,
or SI-calibrated predictions. Stages 11-14 next address arbitrary-state
stability and general smooth-reference long-wave convergence.

The complete source and reproducibility instructions are at
https://github.com/gpartin/LeanKleinGordonDerivation
