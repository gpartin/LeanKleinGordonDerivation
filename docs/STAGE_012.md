# Stage 12 - Iterated general error bound

Stage 12 iterates Stage 11's one-step estimate over any number of exact native
updates. For initial error `E0`, uniform residual `R`, time step `dt`, and
`n dt <= T`, Lean proves

```text
error_n <= exp(458 T) * (E0 + T R).
```

It also defines the centered residual of any reference layer sequence and
proves that the residual vanishes exactly when that sequence obeys the native
scalar recurrence. This is a general stability-and-convergence-to-consistent-
references theorem; by itself it does not identify a reference with the
Klein-Gordon equation.

The [Stage 12 audit](../scripts/AuditStage012.lean) checks the iteration,
finite-time, and exact-residual theorems.
