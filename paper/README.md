# Paper build

This directory contains the standalone manuscript for the fourteen-stage
Paper 45 v40.5 Klein-Gordon and Schrodinger derivation.

Build from this directory with three PDFLaTeX passes so the table of contents,
references, and links are resolved:

```powershell
pdflatex -interaction=nonstopmode -halt-on-error lean_v405_to_kg_schrodinger.tex
pdflatex -interaction=nonstopmode -halt-on-error lean_v405_to_kg_schrodinger.tex
pdflatex -interaction=nonstopmode -halt-on-error lean_v405_to_kg_schrodinger.tex
```

The manuscript is pinned to repository commit
`40d5a30ae9b36758a24c95083e76e29817f35fd3`.

Before release, run `python scripts/verify_release.py` from the repository
root, render every PDF page to images, and inspect the result for clipping,
missing glyphs, broken equations, tables, and links.

## Published paper and license

G. D. Partin (2026), *A Lean Verified Derivation of Klein-Gordon and Schrödinger Limits from a Two Field C19 Lattice Action*, version V1.0. [Zenodo paper DOI: 10.5281/zenodo.25028151](https://doi.org/10.5281/zenodo.25028151).

The [PDF](lean_v405_to_kg_schrodinger.pdf) is byte-identical to the published Zenodo record (MD5 `cc89a60137396ec4a4d53fc9bbb72787`). The published PDF is licensed [CC BY-NC-ND 4.0](https://creativecommons.org/licenses/by-nc-nd/4.0/), separate from the repository's MIT code license. Attribution: G. D. Partin; no modifications. The manuscript covers the fourteen-stage result at its stated source pin; later LeanPool extensions have separate, newer theorem statements and are not covered by the archived paper.

## Revised edition 2.0

G. D. Partin (2026), *A Lean Verified Derivation of Klein-Gordon and Schrödinger Limits from a Two Field C19 Lattice Action*, edition 2.0.

- [PDF](lean_v405_to_kg_schrodinger_v2.pdf) | [Editable LaTeX source](lean_v405_to_kg_schrodinger_v2.tex). PDF MD5: `ac5383f36b8b96f71a967fb47904babc`; TeX MD5: `1c8f09029ccaa25108be64a6b001c253`.
- [Zenodo concept DOI: 10.5281/zenodo.25028150](https://doi.org/10.5281/zenodo.25028150); [previous edition DOI: 10.5281/zenodo.25028151](https://doi.org/10.5281/zenodo.25028151). The previous article remains unchanged, as documented above.
- Article license: [CC BY-NC-ND 4.0](https://creativecommons.org/licenses/by-nc-nd/4.0/), applicable to the revised PDF and manuscript source, separate from the repository code license.
- Scope: Retains the original fourteen-stage limit derivation; adds reconstruction and integrated convergence, alternating-data obstruction, small-launch nonlinear shadowing, local calibration, and conditional linear/nonlinear exterior decay and integrated squared-tail bounds. Does not establish nonlinear core existence, unrestricted nonlinear convergence, or a physical particle.
- Owner source pin: `657986684051b36c55a484bf159f876ddc015287`; [verified LeanPool card](https://github.com/LeanPool/lean-pool/blob/main/LeanPool/projects/klein-gordon-derivation.yaml) source pin `9b1b2a559751765e9b89bbc8450436ecde3aa734`.

Build the revised manuscript with three passes of PDFLaTeX from the paper directory. [Version-specific Zenodo DOI: 10.5281/zenodo.25644362](https://doi.org/10.5281/zenodo.25644362).
