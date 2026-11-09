#!/usr/bin/env bash
# Verifica que todo archivo referenciado por el documento principal exista.
# Detecta el caso típico de "File ... not found: using draft setting".

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DOCS="$ROOT/docs"
MAIN="$DOCS/3C24AB_TRABAJO_GRUPAL__3_GRUPO_N_5.tex"

missing=0

check() {
    local ref="$1"
    if [ ! -f "$DOCS/$ref" ]; then
        echo "FALTA: $ref" >&2
        missing=1
    fi
}

# \includegraphics[opciones]{ruta}
while IFS= read -r ref; do
    [ -n "$ref" ] && check "$ref"
done < <(
    sed 's/%.*$//' "$MAIN" \
        | grep -oE '\\includegraphics(\[[^]]*\])?\{[^}]+\}' \
        | sed -E 's/.*\{([^}]*)\}/\1/' \
        | sort -u
)

# Archivos insertados con \input (excluye los generados por latexmk)
while IFS= read -r ref; do
    [ -n "$ref" ] || continue
    case "$ref" in
        *.aux|*.toc|*.lof|*.lot|*.out) continue ;;
    esac
    if [ ! -f "$DOCS/$ref" ] && [ ! -f "$DOCS/$ref.tex" ]; then
        echo "FALTA (\\input): $ref" >&2
        missing=1
    fi
done < <(
    sed 's/%.*$//' "$MAIN" \
        | grep -oE '\\input\{[^}]+\}' \
        | sed -E 's/\\input\{([^}]*)\}/\1/' \
        | sort -u
)

if [ "$missing" -ne 0 ]; then
    echo "ERROR: hay archivos referenciados que no existen. La compilación fallaría." >&2
    exit 1
fi

echo "==> Assets OK"
