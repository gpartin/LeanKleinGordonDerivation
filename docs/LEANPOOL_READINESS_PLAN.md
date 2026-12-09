# Lean Pool readiness plan

## Requested finish line

Prepare a content package that answers Lean Pool issue 848's stated blocker:
a convergence theorem for lattice solutions with a general class of
non-plane-wave initial data and explicit error estimates. Passing repository
linters without that theorem is not completion.

## Required mathematical gates

1. Prove a uniform bound for the full C19 tangent force on arbitrary lattice
   states, deriving its constant from the 18 bond weights and `chi0`.
2. Recast the centered recurrence as a position/velocity phase step without
   changing the dynamics.
3. Prove a one-step perturbation bound for arbitrary states and arbitrary
   distributed residuals.
4. Iterate the bound over an arbitrary number of steps and give an explicit
   finite-time estimate.
5. Define the centered residual of an arbitrary reference trajectory and
   prove convergence of exact lattice solutions whenever initial mismatch and
   that residual vanish uniformly.
6. Prove the consistency bridge from Taylor's theorem and C19 Hessian geometry,
   then distinguish the resulting native-coordinate long-wave evolution
   theorem from the separately normalized spectral readout.
7. Derive the bond-Hessian compatibility and C19 isotropy premise from joint
   spatial `C^2` regularity rather than leaving it as an independent input.

## Disallowed mechanisms

- No plane-wave restriction in the new stability/convergence theorem.
- No inserted Klein-Gordon or Schrodinger dispersion.
- No structure field that simply assumes the desired final convergence.
- No fitted constants, external evolution rule, or replacement action.
- No claim that a generic residual theorem alone proves physical continuum
  closure.

## Planned live mechanism

Use the exact v40.5-derived scalar tangent already proved in Stage 2. Derive
the C19 force Lipschitz constant from its onsite gap and directed bond-weight
sum. Apply a leapfrog phase-space stability estimate to arbitrary site
functions, then express an arbitrary reference trajectory's defect through
its centered residual. This is a numerical-analysis theorem about the same
recurrence, not a new equation.

## Mechanical gates

- Complete local build and all stage audits.
- No `sorry`, `admit`, `axiom`, `unsafe`, or `partial` declarations.
- Only `propext`, `Classical.choice`, and `Quot.sound` in publication axiom
  reports.
- Warning-free Lean Pool port against its pinned Lean/Mathlib.
- Project card, source citation, imports module, license, and provenance must
  satisfy current Lean Pool contribution rules.

## Claim boundary

All seven mathematical gates are implemented. The supported claim is general
sitewise finite-time convergence of the constructed linear native scalar
evolution to smooth standard Klein-Gordon reference families in a long-wave
regime. It must not be described as nonlinear v40.5 convergence, convergence
from every lattice datum, or a fixed-physical-scale interpolation limit.

## Review outcome

LeanPool PR 1264 added the `C^2` bridge, tightened the public theorem premises,
and passed the hosted project build and review checks at commit `b6491d51ad`.
Those source-level changes are backported to this standalone repository; the
LeanPool registry wrappers remain archive-specific.
