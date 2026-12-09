# Stage 11 - General native stability

Stage 11 leaves the plane-wave sector and works with arbitrary real-valued
states on the full integer lattice. It derives the total directed C19 weight
`24`, then proves that the exact scalar tangent force is uniformly Lipschitz
with constant

```text
19^2 + 4 * 24 = 457.
```

The centered recurrence is rewritten as an equivalent position/velocity
phase step. Lean proves a one-step error estimate for arbitrary configurations
and arbitrary distributed residuals. No Fourier, mode, or Klein-Gordon
assumption occurs in this stage.

The [Stage 11 audit](../scripts/AuditStage011.lean) reports the axiom
dependencies of the force and phase-step bounds.
