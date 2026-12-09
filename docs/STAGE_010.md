# Stage 10 - Cumulative v40.5 certificate

`v405_yields_klein_gordon_and_schrodinger` proves
`V405KleinGordonSchrodingerCertificate`. The certificate preserves the logical
handoffs:

```text
exact Paper 45 v40.5 action
-> derived transverse lattice tangent
-> exact centered lattice dispersion
-> controlled normalized long-wave limit
-> free Klein-Gordon equation
-> positive-frequency rest-envelope scaling
-> free Schrodinger equation.
```

The two final operator statements are

```text
(partial_t^2 - 12 Laplacian + 361) phi = 0
i partial_t u = -(6/19) Laplacian u.
```

The second is derived from the first branch's positive frequency and the
low-momentum scaling; it is not an unrelated equation added to the
certificate. The [Stage 10 audit](../scripts/AuditStage010.lean) checks the
cumulative certificate and both explicit equations.

Stages 11-14 continue beyond this spectral certificate to arbitrary-state
stability, smooth-reference consistency, and a general long-wave evolution
theorem. Stage 10 itself remains the cumulative spectral checkpoint and does
not rely on those later results.
