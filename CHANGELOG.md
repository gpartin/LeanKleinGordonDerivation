# Changelog

## Unreleased - v40.5 action upgrade and general evolution convergence

- Replace the former c40 root with the exact Paper 45 v40.5 complex C3
  area-plus-spring action: `chi0 = 19`, `B = 1`, `kappa = 19`, unit kinetic
  weights, sixth-power chi-density well, and direct C19 chi spring.
- Re-derive and re-verify the selected transverse tangent and all existing
  Klein-Gordon stages from that root; no old action certificate is imported.
- Derive the positive-frequency rest-envelope expansion with an explicit
  remainder bound and coefficient `6/19`.
- Prove pointwise finite-mode convergence to complex waves satisfying
  `i partial_t u = -(6/19) Laplacian u`.
- Add a cumulative v40.5 Klein-Gordon/Schrodinger certificate, stage audits,
  and corrected claim boundaries.
- Add arbitrary-state C19 force stability with the derived Lipschitz constant
  `457` and an iterated finite-time perturbation bound.
- Derive fourth-order time and C19 directional consistency from Taylor's
  theorem, including the C19 Hessian-isotropy identity and spatial defect
  constant `2`.
- Construct the exact native phase evolution and prove general smooth
  non-plane-wave long-wave convergence with an explicit error envelope.
- Backport the LeanPool review proof that joint spatial `C^2` regularity
  implies C19 bond-Hessian compatibility and hence C19 isotropy.
- Tighten the public convergence assumptions, derivative-bound exposition,
  imports, and repeated Taylor/phase proofs to the reviewed LeanPool head.
- Record a complete cross-PR LeanPool audit, including shared C19 geometry
  credit and the deliberate exclusion of unrelated Dirac/Fierz/Maxwell code.
- Adopt Lean 4.36 module/public-import boundaries and make the standalone root
  re-export both the cumulative KG/Schrodinger certificate and the evolution
  chain; this keeps Stages 6-10 visible to downstream audits.
- Make the Python release verifier decode Lean output as UTF-8 on Windows and
  expand its kernel audit to cover the new `C^2` bridge declarations.
- Record LeanPool PR 1264 as merged at archive commit `642b568b379c` and add
  the previously missed action-derived Dirac replacement PR 972 to the
  cross-project backport audit.

## 0.7.0-research — 2026-11-16

- Package KLEINGORDON-001 through KLEINGORDON-007 as one reproducible Lean release.
- Derive the selected transverse lattice tangent and exact centered-update dispersion.
- Prove the isotropic C19 coefficient and explicit spatial/time error bounds.
- Prove the free Klein–Gordon operator identity for finite sums built from the
  normalized limiting spectral readout.
- Add continuous integration, kernel-axiom auditing, citation metadata,
  archival metadata, a precise claim boundary, and an external-submission ledger.

The release does not claim arbitrary nonlinear solution convergence, a native
massless carrier, a physical particle, or experimental validation.
