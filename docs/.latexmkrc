# Configuración de compilación para el documento del curso.
# Se aplica automáticamente al ejecutar latexmk desde esta carpeta.

# pdfLaTeX obligatorio: XeLaTeX/LuaLaTeX fallan por el choque de opciones
# entre apa7 y \usepackage[table]{xcolor}.
$pdf_mode = 1;

# Auxiliares (.aux, .log, .toc, .fls, .synctex...) en .build/, para que
# docs/ quede limpio. El PDF final sigue generándose en docs/.
$aux_dir = '.build';

# Permite que latexmk resuelva índices y referencias en varias pasadas.
$max_repeat = 5;

# Extensiones extra que debe borrar `latexmk -c`.
$clean_ext = 'synctex.gz synctex(busy)';

# Mensajes más útiles en caso de error.
$pdflatex = 'pdflatex -interaction=nonstopmode -file-line-error %O %S';
