# Stage 1 - Paper 45 v40.5 action and stationary background

## Starting action

Each site carries complex three-vectors `Psi_i` and `chi_i`. Define
`rhoPsi(i) = |Psi_i|^2`, `rhoChi(i) = |chi_i|^2`, and
`W_i = chi_i cross Psi_i`. The directed C19 bond list contains six face
neighbors of weight 2 and twelve edge neighbors of weight 1, including both
orientations of every bond.

```text
chi0 = 19       kappa = 19       B = chi0/kappa = 1

L = T - U
T = sum_i [1/2 |Psi_t|^2 + 1/2 |chi_t|^2]

Ulocal = sum_i [
  (rhoChi(i) - chi0^2)^6 / (4 chi0^8)
  + rhoChi(i) rhoPsi(i) / 2
  + rhoPsi(i)^2 / 4]

Uarea = sum_i sum_n [w_n/(2 chi0^2)] |W_(i+n) - W_i|^2
Uspring = sum_i sum_n [w_n/2] |chi_(i+n) - chi_i|^2
U = Ulocal + Uarea + Uspring

q_i^(n+1) = 2 q_i^n - q_i^(n-1) + dt^2 a_i(q^n).
```

This is the Paper 45 v40.5 area-plus-spring action. It is not the older c40
quartic action. The source provenance is the Paper 45 v40.5 lock, whose
SHA-256 is
`0b39ee058be61becda3c501fc491cf24be1362a47b904f50e117733e185da917`.

## Lean checks

- `c19_geometry` verifies all 18 directed bonds, no duplicates, and reverse
  closure.
- `chi_inertia_native` proves `B = 1`; `kinetic_pairing_from_action` derives
  the unit `Psi`/`chi` inertial pairing from the kinetic energy.
- `actual_real_variation` proves that the implemented local incident-star
  force is the real derivative of the v40.5 onsite, outgoing, and incoming
  area and chi-spring terms.
- `vacuum_stationary` proves that the uniform state
  `Psi = 0`, `chi = (19,0,0)` remains fixed under the full synchronous
  centered update.

Stage 1 establishes only the root action and background. The selected tangent
is derived in Stage 2. This repository uses the translation-invariant `Z^3`
sitewise star; it does not duplicate the canonical source's separate finite-
periodic global-sum theorem.
