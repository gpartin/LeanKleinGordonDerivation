Deriving Klein-Gordon and Schrodinger from LFM - Stage 1

We are beginning a fourteen-stage Lean derivation from the Paper 45 v40.5 Lattice
Field Medium action. The two target continuum equations are

(partial_t^2 - 12 Laplacian + 361) phi = 0

and, on the positive-frequency low-momentum envelope,

i partial_t u = -(6/19) Laplacian u.

Stage 1 fixes the starting point. Each cubic-lattice site carries complex
three-component Psi and chi fields. The constants are chi0 = 19, B = 1, and
kappa = 19. Six face neighbors have weight 2 and twelve edge neighbors have
weight 1. Both orientations of all 18 bonds are included.

The kinetic energy gives Psi and chi equal unit weight. The potential contains
the sixth-power chi-density well, the mixed chi/Psi density term, the Psi
self-energy, the directed C19 area term built from W = chi cross Psi,
and a direct full-vector C19 chi spring. This is the v40.5 action, not the
former c40 quartic action.

Lean verifies the C19 bond geometry, derives the real-coordinate site
variation including both endpoints of every directed bond, and proves that
the uniform state Psi = 0 and chi = (19,0,0) remains fixed under the full
synchronous centered update.

Stage 2 will derive the response of a transverse Psi disturbance from this
same action. The code and replay instructions are at
https://github.com/gpartin/LeanKleinGordonDerivation
