# From the global C19 potential to the local variation

[KGBridge.periodic_variation](KGBridge.lean) proves that the derivative of the finite shared potential under a variation of one cell is exactly the Klein–Gordon incident variation of the periodically lifted field. Both native complex triples vary. The proof holds for every test direction and every periodic side length with nontrivial ZMod, including 2. A one-site torus has self-loops and is excluded.

- `norm_eq`, `wedge_eq` and `area_eq` account for the conversion between complex coordinates and pairs of real numbers. The order of the three exterior components differs from a cross product by a signed permutation.
- `neighbors` checks the full weighted list. `star_eq` identifies the two incident potentials.
- `global_delta` applies the [C19Core potential split](https://github.com/gpartin/C19Core/blob/256162ba4119650411258c4776638458ad21a481/C19Core/Stationarity.lean). It counts changes from each directed edge at both endpoints. The proof keeps directions separate even when neighbors coincide.
- `finite_variation` reuses [actual_real_variation](../KleinGordonFormal/Core/KleinGordon001RootAction.lean). The action has the negative of this potential term. This bridge does not prove the kinetic variation of other clock projects.

Run `python Bridge/verify.py` from the repository root. This separate downstream package uses the parent library and the pinned C19Core without changing the dependencies of the original derivation. The audit checks every compiled declaration of the bridge for custom axioms and for dependencies outside propext, Classical.choice and Quot.sound. For shared installations only, the ignored local package overrides must point to sources matching the manifest.
