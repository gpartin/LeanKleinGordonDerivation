# Lean Klein-Gordon and Schrodinger Derivation

This repository is a twenty-two-stage Lean 4 derivation of two scoped continuum
limits and a general long-wave evolution theorem from the Paper 45 v40.5
Lattice Field Medium (LFM) action. The spectral certificate proves, for finite
sums of modes on one selected linearized transverse branch,

```text
(partial_t^2 - 12 Laplacian + 361) phi = 0
```

and then proves that the positive-frequency, rest-phase-removed low-momentum
envelope converges to finite mode sums satisfying

```text
i partial_t u = -(6/19) Laplacian u.
```

These are the free Klein-Gordon and free Schrodinger equations in the native
coordinate units of the proved readouts.

Stages 11-14 leave the plane-wave sector. For arbitrary smooth standard
Klein-Gordon reference trajectories satisfying C19 isotropy, Lean proves that
the exact native scalar evolution converges sitewise in both position and
staggered velocity on every fixed finite time horizon when the time step,
initial mismatch, and uniform fourth-directional long-wave defect tend to
zero. Joint spatial `C^2` regularity is proved to supply the required C19
isotropy through the ordinary chain rule, Hessian symmetry, and the weighted
C19 second moment. The explicit bound is

```text
exp(458 T) * [E0 + T * (Mt dt^2 / 12 + 2 Ms)].
```

Here `Mt` bounds fourth time derivatives and `Ms` bounds fourth derivatives
along every positive C19 bond. The constants `458`, `1/12`, and `2` are proved
from the derived force bound, Taylor's theorem, and C19 weights.

## Physical reconstruction and initial data

[Stage 15](KleinGordonFormal/Core/KleinGordon015Reconstruction.lean) uses the lower corner of the cell containing the physical observation point, including negative coordinates. With spacing h and spatial Lipschitz cap L, the position and staggered velocity errors are each bounded by the Stage 14 error plus 3Lh. This holds uniformly in location and in the choice of layer up to the finite time horizon. As the earlier errors and h vanish, both errors vanish even at moving observation points. The physical reference must agree with the sampled values at every grid point. The velocity reference represents the staggered velocity. The theorem does not derive a fixed physical mass or convert the velocity to an instantaneous derivative.

[Stage 16](KleinGordonFormal/Core/KleinGordon016Data.lean) allows arbitrary initial tails bounded in both components by E. Their additional error is at most exp(458 T) E. This gives convergence for vanishing tails on fixed finite horizons. Boundedness alone cannot give uniform convergence. A single-site spike, read on grids h and h/2, differs by one at x = h/2 in a fixed physical unit interval at the initial layer. The counterexample concerns uniform reconstruction and does not exclude convergence in an integral norm.

The [Stage 17 spring proof](KleinGordonFormal/Core/KleinGordon017Spring.lean) takes a transverse perturbation of chi with Psi zero. The Hessian of the original action gives a spatial term from the direct chi spring. Its squared frequency symbol is the C19 spatial symbol plus 3 (r^2 - 361)^5 / 19^8. Both the radius-19 vacuum and the zero state are stationary. At radius 19 the local term vanishes. A pair of transverse quadratures solves the centered tangent update under the resolved timestep bound. On an axis the symbol is 24 (1 - cos k), the spatial factor in the existing Maxwell dispersion. At zero the local term is -1083 and the spatial symbol is at most 96, so no real frequency can satisfy this oscillatory dispersion at any nonzero timestep.

This result concerns the linear response to a perturbation. The exact finite Maxwell preparation additionally controls total chi density. Matching its phase symbol alone gives no electric or magnetic readout, energy identification or nonlinear superposition law. The formal mass-zero control in Stage 6 and the zero-background Psi tangent retain their original meanings.

[Stage 18](KleinGordonFormal/Core/KleinGordon018Shadow.lean) compares real orthogonal histories solving both nonlinear equations with the scalar transverse update. Psi is on the second axis and chi on the first. Both may vary by site and time. The original action gives the exact Psi acceleration r F(r p)/361 - p^3, with F the radius-19 scalar force, p the Psi amplitude and r the chi amplitude. This expression includes both endpoints of every area bond.

For 0 < dt ≤ 1, over N steps with N dt ≤ T, suppose every middle layer satisfies |p| ≤ P and |r - 19| ≤ D. With initial phase error E the position and backward-velocity errors are at most

```text
exp(458 T) (E + T R)
R = 457 P D (38 + D) / 361 + P^3
```

This is a sufficient test at a chosen tolerance. Its exponential can make it very conservative. The theorem assumes those bounds only on the finite interval. It does not predict how long they follow from the initial fields alone or prove that unrelated data remain in this real sector.

## Stage 19. A local material comparison

[LocalScale](KleinGordonFormal/Core/KleinGordon019LocalScale.lean) places a cosine profile and a flat reference on separate C19 neighborhoods of the same middle layer. Both centers have the same nonzero real Psi amplitude b. Chi has magnitude 19 and is perpendicular to Psi on that layer. The proof varies both fields against arbitrary test directions and constructs a legal successor for every previous layer. Starting with two identical layers, chi strictly decreases at the reference on the next update.

At each center read three consecutive values of the second real Psi component. Divide twice the middle value minus the earlier and later values by the middle value. The ratio of this reading at the cosine crest to the reading at the reference is exactly

    1 + spaceSymbol(k) / (361 + b^2).

The common nonzero sampling step cancels. With b measured in native amplitude units, these readings recover the spatial symbol without using the wave vector in the estimator. As b tends to zero through nonzero amplitudes, the ratio tends to the free squared mode energy divided by 361. A zero amplitude gives no usable reference.

This comparison measures centered curvature over one update. It does not identify a unique wave vector, construct a sustained clock, time a return signal or calibrate physical distances.

## Stage 20. How long the launch stays close to the scalar wave

[SmallData](KleinGordonFormal/Core/KleinGordon020SmallData.lean) removes the intermediate field bounds in Stage 18 for one family of launches. Write Psi along the real second axis with amplitude p and chi along the real first axis with amplitude r. Both vary freely. The proof tests the action against **every** component, so the constructed history solves the full update. With F the Stage 18 operator, the chi acceleration is

```text
p F(r p)/361 + F(r - 19) + 361 (r - 19) - 3 (r^2 - 361)^5 r / 19^8.
```

The middle two terms together give the direct chi spring. Let h be the time step with 0 < h ≤ 1/19. Bound the second layer and its backward velocity divided by 24, uniformly in space, by a for p and a² for r − 19. These are the only field bounds supplied. Start the scalar recurrence from the identical two p layers.

For n advances from this pair set A = a exp(72 n h). Whenever A ≤ 1, `launch_bound` proves that the same weighted bounds are A for p, A² for r − 19 and A³ for the difference between p and the scalar wave. For a tolerance ε in both unweighted position and velocity, choose a duration T with a exp(72 T) ≤ 1 and 24 (a exp(72 T))³ ≤ ε. Then `launch_shadow` covers every n h ≤ T. For fixed T and positive ε a sufficiently small positive launch always qualifies.

These sufficient bounds are conservative. The constants 24 and 72 come from the error estimate. They do not enter the action. The theorem gives no maximum lifetime, general complex-data result, absolute units, or moving-detector conclusion.

## Stage 21. Repeated readings with one launch

[Window](KleinGordonFormal/Core/KleinGordon021Window.lean) applies Stage 20 to one freely evolving real orthogonal history. Choose a finite last window N. Both launch layers contain a cosine on the left of the cut x = N + 3 and a constant reference on the right. The centers are at 0 and 2N + 7. Chi starts at 19 everywhere and responds to the wave. A directed bond can change the first coordinate by at most one. This keeps the two **linear comparison** records inside their own initial patches for all the required samples. Stage 20 controls the nonlinear error.

Each station reads four successive signed Psi values y0 through y3. Its dimensionless curvature reading is

```text
[(2 y1 - y0 - y2) y1 + (2 y2 - y1 - y3) y2] / (y1^2 + y2^2).
```

A common nonzero gain cancels. Successive samples of the reference tone cannot both vanish. For every fixed N, wave vector and positive tolerance, `all_windows` proves that all sufficiently small positive launches keep both denominators and the reference reading positive. The probe-to-reference ratio differs from the squared native mode energy divided by 361 by less than the tolerance **at every window from 0 through N**. No per-window retuning is used.

The cut and station positions are preparation coordinates. The ratio uses local samples with synchronized windows. A ruler, clock synchronization by signals, and absolute units remain separate. The proof allows the required amplitude and separation to depend on the horizon.

## Stage 22. Which initial errors disappear over a region?

[Integrated](KleinGordonFormal/Core/KleinGordon022Integrated.lean) returns to the exact **scalar tangent**. For a finite set S, weight each absolute error by the cell volume h³ and sum over S. Use this measure separately for position and staggered velocity. The spatial sampling width h and centered time step dt play different roles.

If each initial difference has total weighted error at most A on every finite set, the error on any set through time T is bounded by exp(458 T) A for 0 ≤ dt ≤ 1. Translation by a C19 bond preserves the total bound, so the proof works even when the reference wave has infinite total magnitude. If the reference approximation already has uniform error B, then on regions of volume at most V the combined error is at most

```text
V B + exp(458 T) A.
```

Thus vanishing integrated perturbations preserve convergence of a uniformly accurate family on bounded volumes. This comparison uses sampled reference values. The original spatial consistency requirements for a continuum reference remain in force.

- **One-site spike.** Its pointwise error can be one. Its weighted cost starts at h³ and goes to zero for fixed T as h decreases, even on growing sets.
- **Alternating planes.** A fixed initial profile equal to one on odd first coordinates and zero on even ones defeats convergence to any one sampled function on the fixed box [0,2) × [0,1) × [0,1). At width 1/n the odd planes have total volume one. At width 1/(2n) those very same physical points all have even indices. The coarse absolute error plus eight times the fine absolute error is at least one. Failure already occurs on the initial layer.

Arbitrary bounded data therefore do not suffice for this form of convergence. The result concerns absolute differences and leaves open other notions of convergence such as weak averaging.

## Independent action comparison

[KGBridge.periodic_variation](Bridge/README.md) derives the local potential variation directly from the finite global C19Core potential on every nontrivial periodic cube. Run `python Bridge/verify.py` in addition to the main verification.

## Exact starting action

The derivation does not reuse the former c40 action. It starts from the Paper
45 v40.5 complex `C3` Psi/chi action with `chi0 = 19`, `B = 1`, `kappa = 19`,
unit kinetic weights, the directed C19 geometry, and

```text
L = T - U

T = sum_i [1/2 |Psi_t|^2 + 1/2 |chi_t|^2]

Ulocal = sum_i [
  (rhoChi - chi0^2)^6 / (4 chi0^8)
  + rhoChi rhoPsi / 2
  + rhoPsi^2 / 4]

Uarea = sum_i sum_n [w_n/(2 chi0^2)] |W(i+n) - W(i)|^2
Uspring = sum_i sum_n [w_n/2] |chi(i+n) - chi(i)|^2

W = chi cross Psi
U = Ulocal + Uarea + Uspring.
```

The source formalization encodes the same local energy terms and varies the
sitewise star containing every outgoing and incoming directed bond over all
real and imaginary field coordinates. It then proves, rather than assumes,
the tangent used by the continuum calculation. The flat chi well and direct
chi spring make zero first-order contribution to the pure transverse Psi
tangent at the uniform vacuum; this is checked in Lean. The repository does
not independently repeat the canonical finite-torus global-sum theorem.

## Stages

- [Stage 1](docs/STAGE_001.md): formalize the exact v40.5 action, its site
  variation, C19 geometry, unit chi inertia, and stationary uniform vacuum.
- [Stage 2](docs/STAGE_002.md): derive the selected transverse linear response
  from that action, including the zero direct-spring contribution on this
  branch.
- [Stage 3](docs/STAGE_003.md): prove the exact finite-lattice,
  finite-timestep dispersion relation.
- [Stage 4](docs/STAGE_004.md): derive the C19 coefficient `12`, explicit
  spatial/time error bounds, and the normalized long-wave spectral limit.
- [Stage 5](docs/STAGE_005.md): prove the Klein-Gordon operator identity for
  finite sums of the limiting modes.
- [Stage 6](docs/STAGE_006.md): record a separate formal mass-zero operator
  control. This stage is not a native massless-sector claim and is not needed
  for the Schrodinger limit.
- [Stage 7](docs/STAGE_007.md): assemble the v40.5 Klein-Gordon certificate.
- [Stage 8](docs/STAGE_008.md): remove the positive-frequency rest phase,
  derive the Schrodinger symbol, and prove an explicit remainder bound.
- [Stage 9](docs/STAGE_009.md): prove the free Schrodinger differential
  equation and pointwise finite-mode envelope convergence.
- [Stage 10](docs/STAGE_010.md): assemble the cumulative v40.5
  Klein-Gordon/Schrodinger certificate.
- [Stage 11](docs/STAGE_011.md): prove an arbitrary-state uniform stability
  bound for the exact v40.5-derived scalar force.
- [Stage 12](docs/STAGE_012.md): iterate the stability estimate for arbitrary
  residual-driven reference trajectories and derive an explicit finite-time
  error bound.
- [Stage 13](docs/STAGE_013.md): derive time and C19 spatial consistency from
  Taylor's theorem, prove the `C^2`-to-C19-isotropy bridge, and combine it with
  Stage 12.
- [Stage 14](docs/STAGE_014.md): construct the exact native phase evolution
  and prove sitewise convergence for smooth non-plane-wave families satisfying
  the stated isotropy and derivative bounds.

## Stage 23. Can spatial and temporal readings be checked independently?

[Calibration](KleinGordonFormal/Core/KleinGordon023Calibration.lean) uses
the same two-patch preparation as Stage 21. The temporal estimate compares
four consecutive probe samples with four rest samples. The starts may differ.
The spatial estimate uses two consecutive samples at the probe and each
positive bond neighbor. It divides their cross product sum by probe power,
so even a zero crossing in one sample is allowed. The spatial estimator
uses the declared bond weights and no temporal frequency.

For any fixed finite horizon and positive tolerance, all sufficiently small
positive launches make both estimates agree with one another and with the
spatial dispersion symbol for every pair of window starts. The same statement
ensures positive denominators. Local simultaneous samples and known neighbor
relations are still required. This does not measure a remote round trip,
set an absolute length, or distinguish aliased wave vectors.

## Scope

The continuum readout in Stages 4-5 is explicitly normalized: it subtracts
the native rest contribution from the squared-frequency symbol, divides the
long-wave shift by the squared lattice scale, and restores the rest
contribution. Stages 8-9 use a second, stated low-momentum scaling after
selecting the positive-frequency Klein-Gordon branch and removing its rest
phase.

The repository does not prove arbitrary-initial-data evolution convergence,
nonlinear trajectory convergence, a physical particle, SI calibration, or
that LFM is a model of nature. More precisely, the new evolution theorem is
for initial phases uniformly close to sampled smooth Klein-Gordon references;
it is not a theorem for every bounded lattice datum, a nonlinear v40.5
trajectory, or fixed-physical-scale interpolation as lattice spacing tends to
zero. See the precise [claim boundary](docs/CLAIM_BOUNDARY.md) and [red-team
audit](docs/RED_TEAM.md).

The action is deliberately identified as the named Paper 45 v40.5 action.
This repository does not use the phrase "current canonical LFM" as a theorem
premise or conclusion; repository-wide framework authority is a separate
versioning decision.

## Review provenance

LeanPool [PR 1264](https://github.com/LeanPool/lean-pool/pull/1264), merged on
2026-12-09, produced two source-level improvements that are backported here:
deriving C19 bond-Hessian compatibility from joint spatial `C^2` regularity,
and tightening the headline evolution assumptions and exposition.
The C19 Hessian contraction overlaps the maintained second-moment geometry in
the LeanPool lattice-Dirac and C19 field-sector projects; those antecedents are
credited rather than presented as a new geometric discovery. The complete
[LeanPool backport audit](docs/LEANPOOL_BACKPORT_AUDIT.md) records which prior
reviews were applicable and which were intentionally excluded.

## Build and verify

Install [Elan](https://github.com/leanprover/elan), then run:

```sh
lake build
python scripts/verify_release.py
```

The verifier builds the complete library, runs the publication audit, and
rejects unexpected axiom dependencies. Individual stage audits are in
`scripts/AuditStage001.lean` through `scripts/AuditStage023.lean`.

## Standalone paper

- Revised edition 2.0: [PDF](paper/lean_v405_to_kg_schrodinger_v2.pdf) | [LaTeX source](paper/lean_v405_to_kg_schrodinger_v2.tex) | [Zenodo concept DOI: 10.5281/zenodo.25028150](https://doi.org/10.5281/zenodo.25028150). [Version-specific Zenodo DOI: 10.5281/zenodo.25644362](https://doi.org/10.5281/zenodo.25644362). See [edition scope and license](paper/README.md). The previous paper below remains an immutable historical citation.

- G. D. Partin, *A Lean Verified Derivation of Klein-Gordon and Schrödinger Limits from a Two Field C19 Lattice Action* (2026), V1.0: [PDF](paper/lean_v405_to_kg_schrodinger.pdf) | [Zenodo DOI: 10.5281/zenodo.25028151](https://doi.org/10.5281/zenodo.25028151).
- See [paper scope and license](paper/README.md); the archived paper covers the original fourteen-stage chain, not the newer extensions. Cite the exact code revision used separately.


The publication-ready manuscript and its build instructions are in
[`paper/`](paper/). The paper is pinned to the reviewed public source commit
identified in its title page and reproduces the action, both continuum-limit
chains, the general smooth-reference evolution theorem, formal audit, and
claim boundary.

Clean-checkout instructions are in the
[reproducibility guide](docs/REPRODUCIBILITY.md). External submission history
is recorded in [the tracker](docs/SUBMISSION_TRACKER.md).

## License

Project-authored content is available under [MIT](LICENSE) or
[CC0-1.0](LICENSE-CC0), at the recipient's option. See
[LICENSING.md](LICENSING.md) for scope and third-party terms.


## Conditional rotating-profile localization

The reviewed [localization extension](Localization/README.md) adds the native harmonic update, exponential matter-tail bound and integrated finite-window error bound from LeanPool #1447. It is independent of the existing default KG proof library and has a dedicated verifier.

[Support independent mathematical research](https://emergentphysicslab.com/sponsor)

### Independent library target

`KleinGordonFormal.Core.IndependentTauCetiTarget` pins TauCeti
`8da081f38942c3b2b4930ac863f772106d6ef9d8` under the same Lean 4.37.0 / Mathlib
toolchain. The accepted native exact sampled-mode recurrence converges to
TauCeti's independent Fourier Laplacian symbol, with the original explicit
spatial error bound. The corresponding real KG mode satisfies the imported
spatial Laplacian equation with squared speed 12 and rest gap 19. The
source-derived rest-phase-subtracted slow envelope converges pointwise to
TauCeti's Schrödinger Fourier phase multiplier at inherited time scale 6/19.
A nonzero Fourier direction has an exact native sample witness.

This is a sequential mode/readout result; it does not claim a general L²
propagator convergence, nonlinear packet convergence, empirical validation,
or a new independent reconstruction of the framework. The existing general
evolution theorem and all previous audits remain unchanged.
