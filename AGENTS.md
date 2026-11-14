# AGENTS.md

LaTeX report (Spanish, APA 7 + TECSUP tweaks, single column) for a university course. No code, tests, or package manager. Everything of value is in `docs/`.

## Build

- **Use `./build.sh`** (repo root). It checks referenced assets, regenerates the tree PDF if missing, and runs `latexmk` (≥2 passes for TOC/LOF and the `remember picture` cover border). `./build.sh clean` removes auxiliaries. Reference build: 44 pages.
- Main document: `docs/3C24AB_TRABAJO_GRUPAL__3_GRUPO_N_5.tex`. The long `DISEÑODESARROLLODESOFTWARE_...tex` name seen in older commits is the same file (renamed in `d1b91e0`).
- Compile only **from `docs/`** — `img/...` paths and `\input{ishikawa}` are relative to it. `docs/.latexmkrc` keeps auxiliaries in `docs/.build/` and forces pdfLaTeX; the PDF lands in `docs/`.
- From WSL the Windows binaries live at `/mnt/c/Program Files/MiKTeX/miktex/bin/x64/` (MiKTeX 24.1); `build.sh` falls back to them.
- Never switch to XeTeX/LuaLaTeX: they die on an apa7 vs `\usepackage[table]{xcolor}` option clash. If you must, patch a throwaway copy (`\PassOptionsToPackage{table}{xcolor}` before `\documentclass`).
- The compiled PDF is gitignored; never treat it as an input. Underfull `\hbox` warnings are pre-existing noise.

## Tree PDF asset

`docs/img/Arboles/arboles_export.pdf` is required by `\arbolfig` and **is versioned** (explicit negation in `.gitignore`, since `*.pdf` is ignored globally). If it is missing, `./build.sh` regenerates it; never hand-edit the PDF.

`arboles.tex` still contains `rounded corners=3px` in its styles, which PGF rejects (`Unknown operator 'p' or 'px'`). The build script patches a **temporary copy** with `sed 's/3px/3pt/g'`; do not "fix" it in place unless the author asks, because that changes the drawings slightly.

`\ArbolExport` enables `preview`/`tightpage`, so each `tikzpicture` becomes one page, and **page N = `\arbolfig{N}`**. Output is 17 pages of 496×247 pt (not A4); `\arbolfig` scales by width, so that is expected.

`docs/img/tablaporques/TABLAPORQUES.pdf` (Tabla 3, 2 páginas) also is versioned for the same reason. Its source is `docs/img/tablaporques/TABLAPORQUES.tex`; regenerate with `latexmk -pdf TABLAPORQUES.tex` from that folder. Page 1 = problemas 1–9, page 2 = 10–17; the main file includes them with `page=1`/`page=2`, so the split must not change.

## Layout quirks

- DAP and DOP are **not** LaTeX tables: they are full-page PNGs drawn with `\clearpage` + an overlay `tikzpicture` anchored at `current page.center` (with `trim=...` to hide the scan margins). Since they are not floats, each manually calls `\refstepcounter{figure}`, `\label`, and `\addcontentsline{lof}{figure}{...}`. Reuse that pattern for any new full-page figure or figure numbering and the Índice de Figuras break.
- `docs/DOP.tex` is an older standalone DOP draft and is **not** the source of `img/DOP_VERKOOP.png` (no header table, no time column, `1.2` numbering). Editing it does not change the report.
- `docs/Capitulos/Capitulo3.tex` and `Capitulo4.tex` are standalone apa7 documents with their own preambles; the main file does not `\input` them.
- `docs/ishikawa.tex` declares `\documentclass{standalone}` but **is** `\input` from the main file (works because the preamble loads `standalone`). Keep it free of content that needs preamble repetition; it also compiles alone to a cropped PDF.
- Several tables and figures are pre-rendered PNGs (`img/tablaporques/tabla*.png`, `img/Pareto*.png`, `DAP_VERKOOP.png`, `DOP_VERKOOP.png`); their content is not editable from LaTeX and no generator source for them is in the repo.
- `\chapterunnumbered` is a custom macro (unnumbered heading that still enters the TOC) — use it for chapter titles.
- `docs/build/` now holds only local, gitignored page previews — not inputs.
- Keep `babel`'s `es-noquoting` option: it prevents TikZ quoting conflicts.

## Conventions

- The prose belongs to the author: when asked to fix/format a figure, do not rewrite surrounding text.
- APA 7: caption above the figure/table, note below as `\fontsize{10}{12}\selectfont \textit{Nota.}` with `\raggedright`. Keep single column; don't resize DOP symbols or redesign figures unless asked.
- `.agents/rules/agent_efficiency.md` holds the author's standing rules (be direct, no confirmation loops, fix small tooling issues yourself; if you catch yourself looping or unsure, stop and say so, addressing the user as "Gerar").
