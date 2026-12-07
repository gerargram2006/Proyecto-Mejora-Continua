<div align="center">
  <img src="docs/img/logo.png" alt="Instituto Tecnológico Superior TECSUP" width="160">
</div>

# Propuesta de Implementación de un Sistema de Mejora Continua

Documento académico en LaTeX correspondiente al trabajo grupal del curso de **Calidad y Mejora Continua** del Instituto Tecnológico Superior TECSUP, programa de **Diseño y Desarrollo de Software**.

El trabajo analiza la operación de televentas de **VERKOOP Soluciones y Servicios Generales S.R.L.** y formula una propuesta de mejora continua para reducir los factores organizacionales que generan estrés en los asesores telefónicos: desorden en los puestos, documentación dispersa, sobrecarga de llamadas, falta de pausas activas y comunicación informal.

## Estado del proyecto

- Documento fuente: `docs/3C24AB_TRABAJO_GRUPAL__3_GRUPO_N_5.tex`.
- Compilación verificada con pdfLaTeX: **66 páginas**, sin errores.
- Capítulos I a IV desarrollados, además de bibliografía y anexos.
- El PDF final no se versiona; se genera con el script de compilación.

## Contenido del documento

| Capítulo | Contenido |
|---|---|
| I. Generalidades de la empresa | Descripción de la empresa, organigrama, identidad corporativa, problemática y objetivos. |
| II. Diagnóstico situacional | Procesos de la empresa, lluvia de ideas y diagramas de afinidad. |
| III. Medición y análisis | DAP y DOP de televentas, matriz de los 5 Porqués (17 problemas), diagrama de Ishikawa y análisis de Pareto. |
| IV. Propuestas de mejora | Diecisiete árboles de soluciones, eliminación de desperdicios (Lean), metodología 5S, VSM y plan 5W-2H. |
| Cierre | Cronograma, presupuesto, conclusiones, recomendaciones, bibliografía y anexos. |

El documento incluye índices automáticos de contenido, tablas y figuras, generados por LaTeX a partir de las etiquetas del propio texto.

## Estructura del repositorio

```text
.
├── build.sh                  # Compilación reproducible del documento
├── scripts/
│   └── check-assets.sh       # Verifica que existan las imágenes referenciadas
├── docs/
│   ├── 3C24AB_TRABAJO_GRUPAL__3_GRUPO_N_5.tex   # Documento principal
│   ├── .latexmkrc            # Configuración de latexmk (pdfLaTeX, auxiliares)
│   ├── *.tex                 # Módulos y fuentes auxiliares
│   └── img/                  # Figuras, tablas exportadas y recursos gráficos
├── .github/workflows/        # Integración continua (compilación en cada push)
└── AGENTS.md                 # Convenciones técnicas del repositorio
```

## Formato y lineamientos

El documento sigue las normas **APA 7.ª edición** con las adaptaciones de la guía de proyectos de TECSUP:

- Márgenes de 2.5 cm en los cuatro lados.
- Fuente Times New Roman de 12 pt.
- Interlineado doble con 6 pt de espaciado posterior.
- Sangría de primera línea de 1.27 cm y texto justificado.
- Tablas y figuras con título en la parte superior y nota en la parte inferior.

## Compilación

Requisitos: MiKTeX o TeX Live, con `latexmk` disponible en el `PATH`.

```bash
./build.sh          # Verifica recursos y compila el documento completo
./build.sh clean    # Elimina los archivos auxiliares de compilación
```

El script realiza tres tareas:

1. Regenera `docs/img/Arboles/arboles_export.pdf` si no existe.
2. Comprueba que todas las imágenes referenciadas estén presentes.
3. Ejecuta `latexmk` con las pasadas necesarias para índices y referencias cruzadas.

Los archivos auxiliares se almacenan en `docs/.build/`, de modo que `docs/` conserva únicamente las fuentes y el PDF final.

### Compilación manual

Si se prefiere compilar sin el script, debe hacerse desde la carpeta `docs/`, porque las rutas de las imágenes son relativas a ella:

```bash
cd docs
latexmk -pdf 3C24AB_TRABAJO_GRUPAL__3_GRUPO_N_5.tex
```

El proyecto también es compatible con **Overleaf** seleccionando pdfLaTeX como compilador.

## Recursos gráficos

Algunos recursos se generan a partir de fuentes LaTeX incluidas en el repositorio y se versionan para garantizar compilaciones reproducibles:

- `docs/img/Arboles/arboles.tex` genera los 17 árboles de soluciones (`arboles_export.pdf`).
- `docs/img/tablaporques/TABLAPORQUES.tex` genera la Tabla 3 en dos páginas.
- Las tablas y figuras restantes son imágenes PNG ya preparadas; su contenido no se edita desde el documento principal.

Las instrucciones detalladas para regenerar estos recursos están en `AGENTS.md`.

## Integración continua

El flujo de trabajo de GitHub Actions (`.github/workflows/`) compila el documento en cada `push` y en cada solicitud de cambios:

1. Verifica los recursos referenciados.
2. Compila con pdfLaTeX.
3. Comprueba que el PDF se haya generado.
4. Publica el PDF como artefacto descargable.

## Convenciones de contribución

- Mantener la estructura de capítulos, la redacción y la numeración existentes.
- No editar directamente los recursos generados (`arboles_export.pdf`, `TABLAPORQUES.pdf`); modificar su fuente y regenerarlos.
- Compilar con `./build.sh` antes de confirmar cambios.
- Las advertencias de cajas subllenadas (`Underfull \hbox`) son preexistentes y no afectan la salida.

## Integrantes del grupo

| N.º | Apellidos y nombres |
|---|---|
| 1 | Camma Baldeon, Gerar Rodrigo |
| 2 | Choquepuma Zea, Luis Brayan |
| 3 | Florez Merma, Hugo Ernesto |
| 4 | Llallacachi Salhua, Samuel Armando |
| 5 | Valdivia Lovon, Barry Jhon |

## Créditos

Trabajo desarrollado por el **Grupo N.º 5** del curso de **Calidad y Mejora Continua**, bajo la asesoría del docente **Ing. Cayra Sutta, Raúl Alexander**, y presentado al **Instituto Tecnológico Superior TECSUP** (Arequipa, Perú, 2026) como parte del programa de **Diseño y Desarrollo de Software**.

## Seguimiento del proyecto de mejora

El proyecto de mejora continua se desarrolla con el acompañamiento del **Ing. Cayra Sutta, Raúl Alexander**. Cabe precisar que la empresa no contaba con un proceso de auditoría interna sobre sus operaciones; por esa razón la propuesta incorpora auditorías 5S, listas de verificación y un tablero de indicadores que permitan sostener las mejoras en el tiempo y verificar su cumplimiento.
