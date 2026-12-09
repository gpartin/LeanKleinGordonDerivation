# Stage 9 - Free Schrodinger operator

Stage 9 constructs complex finite mode sums using the Stage 8 limiting
frequency `(6/19)|k|^2`. Lean differentiates these functions rather than
postulating a differential equation. It proves

```text
i partial_t u + (6/19) Laplacian u = 0,
```

equivalently,

```text
i partial_t u = -(6/19) Laplacian u.
```

`finite_schrodinger_waves_solve_native_equation` is the explicit operator
theorem. `scaled_envelope_wave_sum_limit` proves pointwise convergence of each
finite v40.5-derived rest-envelope mode sum to its Schrodinger wave sum.
The displayed variables are slow coordinates,
`X = h x_native` and `T = h^2 t_native`, so the spatial phase stays fixed as
the native wave number tends to zero.

The result is finite-mode and pointwise. It is not yet an arbitrary-initial-
data evolution theorem. The [Stage 9 audit](../scripts/AuditStage009.lean)
checks both the operator identity and the finite-sum convergence statement.
