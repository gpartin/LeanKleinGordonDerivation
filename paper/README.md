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
