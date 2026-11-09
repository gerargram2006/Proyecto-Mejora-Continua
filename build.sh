#!/usr/bin/env bash
# Compilación reproducible del documento del curso.
#
#   ./build.sh          -> verifica assets y compila (2+ pasadas automáticas)
#   ./build.sh clean    -> elimina auxiliares y la carpeta .build
#
# No modifica ningún .tex del documento.

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DOCS="$ROOT/docs"
MAIN="3C24AB_TRABAJO_GRUPAL__3_GRUPO_N_5.tex"
TREE_PDF="img/Arboles/arboles_export.pdf"

# --- localizar latexmk (PATH o instalación de MiKTeX en Windows vía WSL) ---
if command -v latexmk >/dev/null 2>&1; then
    LATEXMK=(latexmk)
elif [ -x "/mnt/c/Program Files/MiKTeX/miktex/bin/x64/latexmk.exe" ]; then
    LATEXMK=("/mnt/c/Program Files/MiKTeX/miktex/bin/x64/latexmk.exe")
else
    echo "ERROR: no se encontró latexmk. Instala MiKTeX/TeX Live o agrégalo al PATH." >&2
    exit 1
fi

cd "$DOCS"

if [ "${1:-}" = "clean" ]; then
    "${LATEXMK[@]}" -C "$MAIN" >/dev/null 2>&1 || true
    rm -rf .build
    rm -f img/Arboles/_export.* img/Arboles/_arboles_patched.*
    echo "Limpieza completada (docs/ sin auxiliares)."
    exit 0
fi

# --- regenerar el PDF de los 17 árboles si falta ---
if [ ! -f "$TREE_PDF" ]; then
    echo "==> Falta $TREE_PDF; regenerando desde arboles.tex ..."
    (
        cd img/Arboles
        # PGF no acepta la unidad 'px' del fuente original; se corrige
        # solo en una copia temporal, sin tocar arboles.tex.
        sed 's/3px/3pt/g' arboles.tex > _arboles_patched.tex
        printf '\\def\\ArbolExport{}\n\\input{_arboles_patched.tex}\n' > _export.tex
        "${LATEXMK[@]}" -pdf -interaction=nonstopmode -halt-on-error _export.tex >/dev/null
        cp _export.pdf arboles_export.pdf
        rm -f _export.* _arboles_patched.*
    )
    echo "==> Generado $TREE_PDF"
fi

# --- verificar que todas las imágenes referenciadas existan ---
"bash" "$ROOT/scripts/check-assets.sh"

# --- compilar ---
echo "==> Compilando $MAIN ..."
"${LATEXMK[@]}" -pdf "$MAIN"

echo
echo "PDF: $DOCS/${MAIN%.tex}.pdf"
