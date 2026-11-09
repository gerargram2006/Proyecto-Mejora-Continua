# AGENTS.md

LaTeX report (Spanish, APA 7 + TECSUP tweaks, single column) for a university course. No code, tests, CI, or package manager. Everything of value is in `docs/`.

## Build

- Main document: `docs/3C24AB_TRABAJO_GRUPAL__3_GRUPO_N_5.tex`. The long `DISEÑODESARROLLODESOFTWARE_...tex` name seen in older commits is the same file (renamed in `d1b91e0`).
- Compile **from `docs/`** — all `img/...` paths and `\input{ishikawa}` are relative to it:

  ```bash
  cd docs && latexmk -pdf 3C24AB_TRABAJO_GRUPAL__3_GRUPO_N_5.tex
  ```

  From WSL the Windows binaries live at `/mnt/c/Program Files/MiKTeX/miktex/bin/x64/` (MiKTeX 24.1, pdfLaTeX). Reference build: 44 pages.
- Needs ≥2 passes (TOC/LOF, `remember picture` cover border); `latexmk` handles it. Underfull `\hbox` warnings are pre-existing noise.
- Use **pdfLaTeX**. XeTeX/Tectonic dies on an apa7 vs `\usepackage[table]{xcolor}` option clash; if you must use it, patch a throwaway copy (`\PassOptionsToPackage{table}{xcolor}` before `\documentclass`) instead of editing the real preamble.
- The compiled PDF is gitignored; never treat it as an input.

## Missing asset that is not in git

`docs/img/Arboles/arboles_export.pdf` is required by `\arbolfig` but matches `.gitignore`'s `*.pdf`, so a fresh clone fails with `File 'img/Arboles/arboles_export.pdf' not found: using draft setting.` repeated 17 times. Regenerate it:

```bash
cd docs/img/Arboles
sed 's/3px/3pt/g' arboles.tex > _arboles_patched.tex      # PGF rejects 'px': Unknown operator 'p' or 'px'
printf '\\def\\ArbolExport{}\n\\input{_arboles_patched.tex}\n' > _export.tex
latexmk -pdf _export.tex && cp _export.pdf arboles_export.pdf
rm -f _export.* _arboles_patched.*
```

`\ArbolExport` enables `preview`/`tightpage`, so each `tikzpicture` becomes one page, and **page N = `\arbolfig{N}`**. Output is 17 pages of 496×247 pt (not A4); `\arbolfig` scales by width, so that is expected.

## Layout quirks

- DAP and DOP are **not** LaTeX tables: they are full-page PNGs drawn with `\clearpage` + `\thispagestyle{empty}` + an overlay `tikzpicture` anchored at `current page.center`. Since they are not floats, each manually calls `\refstepcounter{figure}`, `\label`, and `\addcontentsline{lof}{figure}{...}`. Reuse that pattern for any new full-page figure or figure numbering and the Índice de Figuras break.
- `docs/DOP.tex` is an older standalone DOP draft and is **not** the source of `img/DOP_VERKOOP.png` (no header table, no time column, `1.2` numbering). Editing it does not change the report.
- `docs/Capitulos/Capitulo3.tex` and `Capitulo4.tex` are standalone apa7 documents with their own preambles; the main file does not `\input` them.
- `docs/ishikawa.tex` declares `\documentclass{standalone}` but **is** `\input` from the main file (works because the preamble loads `standalone`). Keep it free of content that needs preamble repetition; it also compiles alone to a cropped PDF.
- Several tables and figures are pre-rendered PNGs (`img/tablaporques/tabla*.png`, `img/Pareto*.png`, `DAP_VERKOOP.png`, `DOP_VERKOOP.png`); their content is not editable from LaTeX and no generator source for them is in the repo.
- `\chapterunnumbered` is a custom macro (unnumbered heading that still enters the TOC) — use it for chapter titles.
- `docs/build/*.png` are tracked page previews, not inputs.
- Keep `babel`'s `es-noquoting` option: it prevents TikZ quoting conflicts.

## Conventions

- The prose belongs to the author: when asked to fix/format a figure, do not rewrite surrounding text.
- APA 7: caption above the figure/table, note below as `\fontsize{10}{12}\selectfont \textit{Nota.}` with `\raggedright`. Keep single column; don't resize DOP symbols or redesign figures unless asked.
- `.agents/rules/agent_efficiency.md` holds the author's standing rules (be direct, no confirmation loops, fix small tooling issues yourself; if you catch yourself looping or unsure, stop and say so, addressing the user as "Gerar").
