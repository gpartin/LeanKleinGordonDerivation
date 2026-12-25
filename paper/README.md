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
