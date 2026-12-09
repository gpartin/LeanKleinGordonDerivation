# Stage 7 - v40.5 Klein-Gordon certificate

`v405_yields_klein_gordon` proves the proposition
`V405KleinGordonCertificate`. It packages:

- the exact v40.5 action variation, unit inertia, C19 geometry, and stationary
  uniform background;
- the derived transverse tangent and exact signed centered lattice modes;
- spatial and temporal error bounds;
- the normalized energy and finite-wave-sum limits; and
- the Klein-Gordon operator identity for those finite sums.

Its `operatorLimit` field gives

```text
partial_t^2 phi - 12 Laplacian phi + 361 phi = 0.
```

The coefficient `361 = 19^2` is the squared rest-frequency gap from the mixed
onsite response. The coefficient `12` is the proved isotropic second moment of
the weighted C19 bonds. Neither is inserted as a Klein-Gordon parameter.

The certificate also retains Stage 6's explicitly labeled formal mass-zero
control, but that control is not needed for the Klein-Gordon result or the
Schrodinger limit beginning at Stage 8.

The [Stage 7 audit](../scripts/AuditStage007.lean) checks the certificate,
specializes the operator to `12` and `361`, and prints its kernel axiom
dependencies.
