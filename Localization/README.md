# C19 matter-wave localization on a finite exterior

The theorem in `C19CombesThomas.lean` applies the discrete Combes–Thomas estimate formalized by Michel Hua to the native centered transverse matter update in the main Klein–Gordon proof. Hua's upstream module is imported, not reimplemented; the underlying estimate is due to Jean-Michel Combes and Lawrence Thomas.


For an unforced nonlinear standing wave, see the separate
[rotating-core existence argument](ROTATING_CORE.md). It is analytic;
the accompanying Lean file checks the trial constants and χ sign lemma,
not the existence or infinite-lattice limit.

## What the proof checks

- The action-derived scalar update at the vacuum radius 19. Two surrounding frames equal to `gain * u` around a central frame `u` give the exact harmonic equation at the central crest, with `gain = cos Ω` for a harmonic history.
- The reciprocal C19 conductances are twice the native stencil weights (4 on faces, 2 on edges). The interior row sum is at most 48; missing neighbors add a nonnegative diagonal and a source fixed by the prescribed boundary amplitudes.
- At the native time step 1/19, the detuning is positive exactly when `gain > 1/2`, i.e. for principal phase advance `|Ω| < π/3`. The concrete corollary uses the Chebyshev distance from any nonempty finite set covering the source sites. The admissible exponent per lattice spacing is `arcosh(1 + detuning/96)`.

The patch is finite and the field obeys the *linearized* transverse update on its exterior sites. The prescribed values off the patch are boundary data, including outer-boundary data if nonzero. The result bounds the tail for an already supplied harmonic profile; it does not establish a self-sustaining nonlinear core, localization of χ or of a Dirac spinor, or an infinite-volume limit.

## Nonlinear extension

[C19RotatingSector.lean](C19RotatingSector.lean) checks both directions of the
exact two-field centered update on orthogonal rotating profiles. In particular,
it uses the full action variation against arbitrary six complex-coordinate
tests, not a scalar force imposed on the core.

[C19NonlinearTail.lean](C19NonlinearTail.lean) proves the matter bound even
when χ varies outside the core. For a rotating profile with multiplier at most
317 and exterior χ² at least 336, (χΨ)'s magnitude contracts its neighboring
upper bound by a factor at most 12/17 per step. If χ is at least 9 and
the weighted amplitude is globally bounded by M, the exact native-step
theorem gives a matter amplitude bound of (M/9)(12/17)^n for every integer n
not exceeding the Chebyshev distance to a finite set covering the unrecovered
sites. It does not prove that such a profile exists or is stable.

## Integrated tail and reviewer backport

The accepted [LeanPool #1447](https://github.com/LeanPool/lean-pool/pull/1447)
adds C19IntegratedTail.lean. For a supplied native rotating profile satisfying
the same exterior hypotheses, the amplitude and its square are summable.
The omitted squared mass outside the radius-n core window is between zero
and 6859 * |S| * (M/9)^2 * (12/17)^(n+1), and the finite-window squared
norm converges to the full norm. This is conditional localization, not a
proof of a nonlinear core's existence or stability.

The exact reviewed proof bodies are retained (native imports, Apache notice,
and a scoped elaboration budget for the product-sum lemma are the only
port adjustments). The upstream graph estimate is Michel Hua's proof,
not a new result of this repository.

## Verify

From the Klein–Gordon repo root, with the usual Lean 4.36.0 / Mathlib cache:

```sh
python Localization/verify.py PATH_TO_LOCAL_LEANPOOL_CHECKOUT
```

The verifier reads the exact Apache-2.0 upstream proof blob from the local LeanPool checkout, converts it to a Lean import under the ignored build directory, builds the extension and rotating-core certificate, and prints their axiom audit. Neither repository's remote is changed. This is optional and does not change the default KG build or its dependencies.

Upstream: [Michel Hua, DiscreteCombesThomas](https://github.com/LeanPool/lean-pool/blob/bb5157f0f70bf326aa913a00310efc2ad77979ad/LeanPool/DiscreteCombesThomas.lean). Blob: `42ce74a3cf73661027c475b841cec822260d1f00`.
