# Reproducibility

## Pinned environment

- Lean: `v4.33.1`
- Mathlib: `v4.33.1`, with transitive revisions pinned by `lake-manifest.json`
- Package: `LeanKleinGordonDerivation`
- Public entrypoint: `KleinGordonFormal.lean`
- Publication audit: `KleinGordonFormal/PublicationAudit.lean`
- Root framework: Paper 45 v40.5, recorded in
  `docs/framework_lock_v40_5.json`

## Clean checkout

```text
git clone https://github.com/gpartin/LeanKleinGordonDerivation.git
cd LeanKleinGordonDerivation
python scripts/verify_release.py
```

The verifier builds the complete fourteen-stage library, executes all fourteen stage
audits and the publication audit, asks Lean's kernel to report the axiom
dependencies of the publication theorems, and rejects any dependency outside
Lean's standard `propext`, `Classical.choice`, and `Quot.sound` foundations.

The expected final line is:

```text
V405_KG_SCHRODINGER_GENERAL_EVOLUTION_VERIFICATION_PASS
```

Read [CLAIM_BOUNDARY.md](CLAIM_BOUNDARY.md) before interpreting the cumulative
certificate. In particular, the Klein-Gordon result uses an explicitly
normalized spectral readout, and the Schrodinger result is a low-momentum
positive-frequency rest-envelope limit for finite mode sums. The later
time-domain theorem proves general smooth-reference long-wave convergence for
the constructed linear scalar evolution; it is not nonlinear v40.5
convergence or a fixed-physical-scale interpolation result.
