Deriving Klein-Gordon and Schrodinger from LFM - Stage 7

Stage 7 assembles the v40.5 Klein-Gordon portion of the derivation in one Lean
certificate. Its exact continuum operator statement is

partial_t^2 phi - 12 Laplacian phi + 361 phi = 0.

The squared rest-frequency gap 361 comes from the mixed local response at
chi0 = 19. The spatial coefficient 12 comes from the proved isotropic second
moment of the weighted C19 bonds. Neither number is supplied as a
Klein-Gordon parameter.

The certificate links the exact Paper 45 v40.5 action, its stationary vacuum,
the derived transverse tangent, exact centered lattice modes, explicit
spatial and timestep errors, the normalized long-wave readout, finite-wave-
sum convergence, and the differential operator identity.

This completes the Klein-Gordon handoff but not the fourteen-stage project. Stage 8
will select the derived positive-frequency branch, remove its rest phase, and
test whether the low-momentum envelope yields the Schrodinger symbol.

The source and replay instructions are at
https://github.com/gpartin/LeanKleinGordonDerivation
