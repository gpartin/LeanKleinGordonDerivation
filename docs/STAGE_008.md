# Stage 8 - Positive-frequency rest-envelope limit

Stage 8 starts from the positive-frequency Klein-Gordon branch already
derived from the v40.5 action. It does not supply an independent mass shell.
For kinetic symbol `q = 12 |k|^2`, Lean proves

```text
sqrt(19^2 + q) - 19
  = q/(2*19) - q^2/[2*19*(sqrt(19^2+q)+19)^2].
```

The second term is the exact remainder. Lean proves its magnitude is bounded
by

```text
q^2/(8*19^3).
```

After replacing `k` by `h k` and dividing the rest-envelope frequency by
`h^2`, the remainder tends to zero and the limiting symbol is

```text
12 |k|^2/(2*19) = (6/19)|k|^2.
```

Key theorems are `v405_rest_envelope_exact`,
`v405_rest_envelope_error`, `scaled_envelope_tends_to_schrodinger`, and
`schrodinger_coefficient_native`. The [Stage 8 audit](../scripts/AuditStage008.lean)
checks all four handoff facts.
