# Claim boundary

This repository proves a scoped linearized continuum hierarchy from the Paper
45 v40.5 action. It does not import the former c40 action or its certificates
as premises.

## Discrete substrate layer

Each lattice site stores and evolves complex three-component `Psi` and `chi`
fields. The formalized root has `chi0 = 19`, `B = 1`, `kappa = 19`, unit
kinetic weights, the sixth-power chi-density well, mixed and Psi self-energy,
the directed C19 exterior-area energy, the direct full-vector C19 chi spring,
and a synchronous centered update.

Lean derives the sitewise incident-potential variation and linearizes it about the uniform
`Psi = 0`, `chi = (19,0,0)` background. It selects one transverse `Psi`
polarization and proves that its first-order `chi` acceleration vanishes. The
direct chi spring also contributes zero to this pure-Psi tangent. The exact
centered lattice modes and their dispersion are then proved.

## Continuum Klein-Gordon readout

For the selected branch, the C19 second moment is `12`. Spatial and temporal
errors are bounded explicitly. The normalized long-wave squared-frequency
readout converges to

```text
omega_KG^2 = 361 + 12 |k|^2.
```

Finite sums reconstructed from those limiting frequencies are proved to obey

```text
(partial_t^2 - 12 Laplacian + 361) phi = 0.
```

The normalization is part of the theorem. It subtracts the native onsite rest
contribution, divides the remaining long-wave squared-frequency shift by the
squared lattice scale, and restores the rest contribution. The unscaled
native phase frequency is not identified with this continuum readout.

## Nonrelativistic Schrodinger readout

Lean next selects the positive-frequency Klein-Gordon branch derived above,
removes its rest frequency `chi0`, and scales wave number by `h` while scaling
the envelope frequency by `1/h^2`. It proves the exact decomposition into the
Schrodinger symbol plus a remainder and bounds that remainder by

```text
q^2 / (8 chi0^3),
```

where `q = 12 |k|^2` before the low-momentum scaling. The scaled symbol tends
to `q/(2 chi0)`. Therefore the coefficient is derived as

```text
12 / (2 * 19) = 6/19.
```

Finite mode sums converge pointwise to complex waves that Lean proves satisfy

```text
i partial_t u = -(6/19) Laplacian u.
```

No independent mass shell or Schrodinger dispersion is supplied as an input.
The operator variables are the corresponding slow coordinates
`X = h x_native` and `T = h^2 t_native`; the theorem does not identify them
with unscaled lattice coordinates.

## General long-wave evolution theorem

Stages 11-14 establish a separate time-domain result for the exact native
linear scalar recurrence. Stage 11 proves arbitrary-state stability. Stage 12
iterates that bound. Stage 13 derives consistency from Taylor's theorem for
arbitrary smooth time traces and bond-direction traces, and Stage 14
constructs the native phase evolution and proves convergence.

For a smooth standard Klein-Gordon reference family, the headline evolution
theorems require the C19 directional Laplacian to agree with `12` times the
Cartesian Laplacian at sampled sites. Lean proves that joint spatial `C^2`
regularity supplies this identity: the chain rule identifies each bond
directional second derivative with the Cartesian Hessian, symmetry identifies
the mixed entries, and the weighted C19 second moment cancels those mixed
entries while giving the trace coefficient `12`. Thus the chain-rule/Hessian
compatibility is derived from ordinary regularity rather than left as a free
physical premise. If `Mt` uniformly bounds fourth time derivatives and `Ms`
uniformly bounds fourth derivatives along the positive C19 bonds, the
finite-time phase error is bounded by

```text
exp(458 T) * [E0 + T * (Mt dt^2 / 12 + 2 Ms)].
```

Consequently, on each fixed finite time horizon, the constructed native
evolution converges sitewise in position and staggered velocity whenever
`dt`, `E0`, and `Ms` tend to zero. This theorem has no Fourier or plane-wave
hypothesis. It is a long-wave smooth-reference result in native coordinates;
it is not a fixed-physical-scale interpolation theorem and is logically
separate from the normalized spectral readout above.

## Physical reconstruction and initial data

[Stage 15](../KleinGordonFormal/Core/KleinGordon015Reconstruction.lean) uses the lower corner of the cell containing the physical observation point, including negative coordinates. With spacing h and spatial Lipschitz cap L, the position and staggered velocity errors are each bounded by the Stage 14 error plus 3Lh. This holds uniformly in location and in the choice of layer up to the finite time horizon. As the earlier errors and h vanish, both errors vanish even at moving observation points. The physical reference must agree with the sampled values at every grid point. The velocity reference represents the staggered velocity. The theorem does not derive a fixed physical mass or convert the velocity to an instantaneous derivative.

[Stage 16](../KleinGordonFormal/Core/KleinGordon016Data.lean) allows arbitrary initial tails bounded in both components by E. Their additional error is at most exp(458 T) E. This gives convergence for vanishing tails on fixed finite horizons. Boundedness alone cannot give uniform convergence. A single-site spike, read on grids h and h/2, differs by one at x = h/2 in a fixed physical unit interval at the initial layer. The counterexample concerns uniform reconstruction and does not exclude convergence in an integral norm.

## Direct transverse spring

The [Stage 17 spring proof](../KleinGordonFormal/Core/KleinGordon017Spring.lean) takes a transverse perturbation of chi with Psi zero. The Hessian of the original action gives a spatial term from the direct chi spring. Its squared frequency symbol is the C19 spatial symbol plus 3 (r^2 - 361)^5 / 19^8. Both the radius-19 vacuum and the zero state are stationary. At radius 19 the local term vanishes. A pair of transverse quadratures solves the centered tangent update under the resolved timestep bound. On an axis the symbol is 24 (1 - cos k), the spatial factor in the existing Maxwell dispersion. At zero the local term is -1083 and the spatial symbol is at most 96, so no real frequency can satisfy this oscillatory dispersion at any nonzero timestep.

This result concerns the linear response to a perturbation. The exact finite Maxwell preparation additionally controls total chi density. Matching its phase symbol alone gives no electric or magnetic readout, energy identification or nonlinear superposition law. The formal mass-zero control in Stage 6 and the zero-background Psi tangent retain their original meanings.

## Nonlinear comparison

[Stage 18](../KleinGordonFormal/Core/KleinGordon018Shadow.lean) compares real orthogonal histories solving both nonlinear equations with the scalar transverse update. Psi is on the second axis and chi on the first. Both may vary by site and time. The original action gives the exact Psi acceleration r F(r p)/361 - p^3, with F the radius-19 scalar force, p the Psi amplitude and r the chi amplitude. This expression includes both endpoints of every area bond.

For 0 < dt ≤ 1, over N steps with N dt ≤ T, suppose every middle layer satisfies |p| ≤ P and |r - 19| ≤ D. With initial phase error E the position and backward-velocity errors are at most

```text
exp(458 T) (E + T R)
R = 457 P D (38 + D) / 361 + P^3
```

This is a sufficient test at a chosen tolerance. Its exponential can make it very conservative. The theorem assumes those bounds only on the finite interval. It does not predict how long they follow from the initial fields alone or prove that unrelated data remain in this real sector.

## Stage 19. A local material comparison

[LocalScale](../KleinGordonFormal/Core/KleinGordon019LocalScale.lean) places a cosine profile and a flat reference on separate C19 neighborhoods of the same middle layer. Both centers have the same nonzero real Psi amplitude b. Chi has magnitude 19 and is perpendicular to Psi on that layer. The proof varies both fields against arbitrary test directions and constructs a legal successor for every previous layer. Starting with two identical layers, chi strictly decreases at the reference on the next update.

At each center read three consecutive values of the second real Psi component. Divide twice the middle value minus the earlier and later values by the middle value. The ratio of this reading at the cosine crest to the reading at the reference is exactly

    1 + spaceSymbol(k) / (361 + b^2).

The common nonzero sampling step cancels. With b measured in native amplitude units, these readings recover the spatial symbol without using the wave vector in the estimator. As b tends to zero through nonzero amplitudes, the ratio tends to the free squared mode energy divided by 361. A zero amplitude gives no usable reference.

This comparison measures centered curvature over one update. It does not identify a unique wave vector, construct a sustained clock, time a return signal or calibrate physical distances.

## Finite action comparison

The separate [C19Core bridge](../Bridge/README.md) proves equality of the shared periodic potential derivative and the local incident-star derivative. It uses a matching periodic lift and accounts for all incoming and outgoing directed bonds. The original library does not require the downstream comparison.

## What is not proved

The release does not prove:

- general convergence in a finite-energy norm or fixed-scale convergence without the Stage 15 sampling and regularity assumptions;
- convergence of arbitrary nonlinear v40.5 trajectories;
- equivalence for a single-site periodic lattice with self-loops or a general nonlinear continuum limit;
- that every branch of the v40.5 action obeys either continuum equation;
- a nonlinear massless sector from the Stage 17 tangent alone, or a classification of populated backgrounds;
- a physical particle, quantum measurement rule, Hilbert-space quantization,
  interaction potential, SI calibration, or experimental prediction; or
- that v40.5 is a universal master equation or a model of nature.

The lattice coordinates and time used here are external mathematical
coordinates. No internal wave-clock or wave-ruler identification is claimed.

The root is the explicitly named Paper 45 v40.5 action. This scoped derivation
does not itself promote that action to repository-wide canonical authority.
