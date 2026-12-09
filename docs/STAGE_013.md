# Stage 13 - Smooth Klein-Gordon consistency

Stage 13 supplies the consistency bridge missing from Stage 12. Starting from
Mathlib's Taylor theorem, Lean proves the centered second-difference estimate

```text
|centered_difference - h^2 second_derivative| <= M h^4 / 12
```

for an arbitrary four-times continuously differentiable function. Applying
that result to every positive C19 bond and using the exact C19 weights gives
the native spatial-force defect bound `2 Ms`. Applying it in time gives
`Mt dt^2 / 12`.

The stage also proves, for an arbitrary Cartesian Hessian, that the nine
undirected C19 bonds cancel every mixed term and yield exactly `12` times its
trace. It then proves the formerly separate chain-rule premise: joint spatial
`C^2` regularity identifies every positive-bond directional second derivative
with the corresponding symmetric Cartesian-Hessian contraction. A standard
smooth Klein-Gordon solution therefore supplies the C19-isotropic directional
reference used by the consistency theorem without an inserted compatibility
axiom.

Combining consistency with Stage 12 yields the explicit finite-time estimate

```text
exp(458 T) * [E0 + T * (Mt dt^2 / 12 + 2 Ms)].
```

The [Stage 13 audit](../scripts/AuditStage013.lean) checks Taylor consistency,
the `C^2` Hessian bridge, C19 isotropy, the native-force defect, and the
combined estimate.
