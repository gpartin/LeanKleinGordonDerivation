# Stage 14 - General evolution convergence

Stage 14 constructs the exact native scalar phase evolution by repeatedly
applying the same phase step proved equivalent to the centered recurrence. It
does not assume an externally supplied lattice history.

For families of smooth, non-plane-wave standard Klein-Gordon reference
trajectories satisfying C19 isotropy, Lean proves sitewise convergence of both
position and staggered velocity on every fixed finite time horizon whenever

- the native time step tends to zero;
- the initial phase mismatch tends to zero; and
- the uniform fourth-directional long-wave defect tends to zero.

This is a general smooth-reference long-wave evolution theorem, not a claim
about every bounded lattice initial datum, nonlinear v40.5 evolution, or a
fixed-physical-scale interpolation limit. The theorem contains no Fourier or
plane-wave hypothesis. Stage 13 separately proves that joint spatial `C^2`
regularity supplies the C19 isotropy identity.

The [Stage 14 audit](../scripts/AuditStage014.lean) checks the vanishing error
envelope, pointwise phase convergence, and the constructed-evolution theorem.
