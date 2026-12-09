# Red-team audit

## Result

The fourteen-stage package is internally consistent with the Paper 45 v40.5
local action and passes its full Lean verifier. The audit found no inserted
Klein-Gordon or Schrodinger equation in the action-to-tangent chain. The new
evolution theorem applies to arbitrary smooth non-plane-wave reference
families, while its long-wave and linearized scope remains explicit.

## Fixed findings

| Severity | Finding | Resolution |
| --- | --- | --- |
| Critical | The public seven-stage root used the former quartic action, `B = 1197`, and `kappa = 1/63` | Replaced with the v40.5 sixth-power density well, unit kinetic weights, `B = 1`, `kappa = 19`, and direct C19 chi spring; recompiled every downstream theorem |
| High | The interaction used an exterior-coordinate ordering while v40.5 specifies `W = chi cross Psi` | Replaced the root definition with the complex three-component cross product and rebuilt the chain |
| High | Old certificate names and audits still described c40 | Replaced with explicit v40.5 certificates and ten-stage audits |
| High | The old standalone Schrodinger project assumed its mass shell | The new Stage 8 starts from the positive-frequency Klein-Gordon branch proved from this repository's v40.5 tangent |
| Medium | The submission tracker reported Lean Pool's preliminary acceptance but omitted its later reversal | Corrected to the final declined status and recorded the requested general-solution convergence theorem |
| Medium | The Schrodinger slow-coordinate scaling was implicit | Documented `X = h x_native` and `T = h^2 t_native` in source and claim boundaries |
| Critical | Lean Pool issue 848 identified no general non-plane-wave lattice-evolution convergence theorem | Added arbitrary-state stability, Taylor-derived C19 consistency, an exact constructed native evolution, an explicit finite-time error estimate, and sitewise family convergence |
| High | A generic residual estimate could have hidden the target equation as an assumption | Derived the centered time and C19 spatial residual bounds from Mathlib Taylor theory and the exact C19 weights |
| High | C19 isotropy could have been inserted as a continuum premise | Proved the Hessian mixed-term cancellation and coefficient `12`; the remaining compatibility premise is only the ordinary local chain-rule relation |

## Parameter provenance

- `chi0 = 19` is a v40.5 framework input in this repository; it is not
  independently derived here.
- `361` is proved as the squared tangent rest gap `chi0^2`; it is not entered
  as a Klein-Gordon coefficient.
- `12` is computed from the weighted C19 second moment.
- `6/19` is proved as `12/(2*19)` in the positive-frequency rest-envelope
  limit; it is not entered as a Schrodinger coefficient.
- The transverse branch, normalized Klein-Gordon readout, positive-frequency
  choice, and parabolic slow-coordinate scaling are explicit selections.
  Their usefulness is proved within that scope; uniqueness is not claimed.

## Remaining boundaries

1. The evolution theorem covers initial phases uniformly close to sampled
   smooth Klein-Gordon references and a long-wave family with vanishing
   fourth-directional defect. It does not cover every bounded or finite-energy
   lattice datum, fixed-physical-scale interpolation, or nonlinear evolution.
2. The root encodes and differentiates the translation-invariant local
   incident star on `Z^3`. It does not independently repeat the canonical
   finite-periodic global-action equivalence theorem.
3. No nonlinear trajectory convergence, physical-particle identification,
   quantization, SI calibration, or experimental prediction is proved.

The substantive theorem requested in Lean Pool issue 848 is now present in a
scoped long-wave form. Acceptance still requires independent maintainer review
of whether that scope and its explicit Hessian-compatibility premise satisfy
the archive's significance and generality criteria.
