<div align="center">
  <img src="docs/img/logo.png" alt="Instituto Tecnológico Superior TECSUP" width="160">
</div>

# Propuesta de Implementación de un Sistema de Mejora Continua

**VERKOOP Soluciones y Servicios Generales S.R.L. — 2026**

[![Compilar documento](https://github.com/gerargram2006/Proyecto-Mejora-Continua/actions/workflows/build.yml/badge.svg)](https://github.com/gerargram2006/Proyecto-Mejora-Continua/actions/workflows/build.yml)
[![Licencia: MIT](https://img.shields.io/badge/licencia-MIT-blue.svg)](LICENSE)

Documento académico en LaTeX del trabajo grupal del curso de **Calidad y Mejora Continua** del Instituto Tecnológico Superior TECSUP, programa de **Diseño y Desarrollo de Software**.

El proyecto diagnostica y propone un sistema de mejora continua para la operación de televentas de **VERKOOP Soluciones y Servicios Generales S.R.L.**, una empresa arequipeña con más de ocho años en campañas de televenta y atención al cliente. La problemática central es el alto nivel de estrés de los asesores telefónicos, originado por factores organizacionales: desorden en los puestos, documentación comercial dispersa, sobrecarga de llamadas, falta de pausas activas y comunicación informal.

## Datos académicos

| Campo | Detalle |
|---|---|
| Institución | Instituto Tecnológico Superior TECSUP |
| Programa | Diseño y Desarrollo de Software |
| Curso | Calidad y Mejora Continua |
| Docente | Ing. Cayra Sutta, Raúl Alexander |
| Grupo | N.º 5 |
| Periodo | 2026-2 |
| Sede | Arequipa, Perú |

## Problema y objetivos

El desorden en los puestos, la dificultad para ubicar los guiones de venta y la sobrecarga de llamadas generan errores, demoras, ausentismo y una caída sostenida de la productividad. La investigación interviene sobre las causas organizacionales del problema y no sobre el desempeño individual de los asesores.

**Objetivo general:** elaborar una propuesta de implementación de un sistema de mejora continua que reduzca los factores organizacionales que contribuyen al estrés de los asesores telefónicos, mediante la identificación de sus causas y el planteamiento de soluciones viables.

**Objetivos específicos:**

- Revisar y plantear una propuesta de visión y misión para la empresa.
- Determinar la problemática mediante lluvia de ideas.
- Elaborar un marco teórico breve sobre la metodología aplicada.
- Analizar las causas con Ishikawa y Pareto para priorizar los problemas.
- Construir el diagrama de árbol de soluciones para cada problema identificado.
- Formular la propuesta de mejora con la metodología 5S.
- Plantear las acciones con la metodología 5W-2H.
- Determinar el presupuesto de implementación.

## Metodología aplicada

El documento combina técnicas cualitativas y cuantitativas de ingeniería de métodos y calidad:

| Herramienta | Aplicación en el proyecto |
|---|---|
| Diagrama de bloques, flujo y mapa de procesos | Caracterización de la operación de televenta. |
| Lluvia de ideas y diagramas de afinidad | Identificación y agrupación de 17 problemáticas operativas. |
| DAP y DOP | Análisis detallado de las actividades, inspecciones y demoras del asesor. |
| Técnica de los 5 Porqués | Determinación de la causa raíz de cada problemática. |
| Diagrama de Ishikawa (6M) | Clasificación sistemática de las causas por eje analítico. |
| Diagrama de Pareto | Priorización de causas según criticidad (frecuencia, gravedad y control). |
| Árbol de soluciones | Traducción de cada causa raíz en medios, estrategias y acciones. |
| Lean | Identificación de los nueve tipos de desperdicio en el proceso. |
| Metodología 5S | Orden, limpieza y estandarización de los puestos de trabajo. |
| VSM | Medición del flujo de valor y del lead time del proceso. |
| 5W-2H | Plan de acción con responsables, plazos y costos. |
| Diagrama de Gantt y presupuesto | Programación de la implementación y estimación de la inversión. |

## Contenido del documento

El documento compila **66 páginas** e incluye **37 figuras** y **9 tablas**, con índices automáticos de contenido, figuras y tablas.

| Capítulo | Contenido desarrollado |
|---|---|
| Resumen e introducción | Problemática, justificación, objetivos y metodología. |
| I. Generalidades de la empresa | Reseña histórica, organigrama, servicios, visión y misión (con propuesta de visión), valores, problemática y objetivos. |
| II. Diagnóstico situacional | Diagrama de bloques, diagrama de flujo, mapa de procesos, lluvia de ideas y diagramas de afinidad. |
| III. Medición y análisis | Datos estadísticos de 20 asesores, DAP, DOP, matriz de los 5 Porqués (17 problemas), Ishikawa y Pareto. |
| IV. Propuestas de mejora | 17 árboles de soluciones, eliminación de desperdicios (Lean), 25 acciones 5S, VSM actual, plan 5W-2H, Gantt y presupuesto. |
| Cierre | Conclusiones, recomendaciones, bibliografía APA 7 y anexos fotográficos. |

## Resultados principales

- **17 problemáticas** identificadas en la lluvia de ideas y agrupadas por afinidad.
- **8 de las 17 causas** concentran el **80.36 %** de la criticidad total, en aplicación de la regla 80/20.
- Prioridad de intervención: desorden en el puesto (P05, 18.60 %), dificultad para ubicar los guiones (P06, 14.88 %) y sobrecarga de llamadas (P02, 11.90 %).
- **17 árboles de soluciones**, uno por cada causa raíz.
- **25 acciones 5S** distribuidas en Seiri, Seiton, Seiso, Seiketsu y Shitsuke.
- VSM actual con un **lead time de 19.0 minutos** y una eficiencia de flujo del **76.3 %**.
- **Plan 5W-2H de 17 acciones** y cronograma de **12 semanas**.
- Presupuesto aproximado de **S/ 3,192.00**, equivalente a **S/ 159.60 por asesor** para una planilla de 20 personas.

## Estructura del repositorio

```text
.
├── build.sh                     # Compilación reproducible del documento
├── scripts/
│   └── check-assets.sh          # Verifica que existan las imágenes referenciadas
├── docs/
│   ├── 3C24AB_TRABAJO_GRUPAL__3_GRUPO_N_5.tex   # Documento principal
│   ├── 3C24AB_TRABAJO_GRUPAL__3_GRUPO_N_5.docx  # Versión Word derivada
│   ├── .latexmkrc               # Configuración de latexmk (pdfLaTeX, auxiliares)
│   ├── Portada.tex              # Portada institucional
│   ├── Capitulos/               # Capítulos independientes de apoyo
│   ├── *.tex                    # Módulos: 5S, 5W-2H, Lean, Gantt, presupuesto, Ishikawa
│   └── img/                     # Figuras, tablas exportadas y recursos gráficos
├── .github/workflows/build.yml  # Integración continua
└── AGENTS.md                    # Convenciones técnicas del repositorio
```

## Formato y lineamientos

El documento sigue las normas **APA 7.ª edición** con las adaptaciones de la guía de proyectos de TECSUP:

- Márgenes de 2.5 cm en los cuatro lados.
- Fuente Times New Roman de 12 pt.
- Interlineado doble con 6 pt de espaciado posterior.
- Sangría de primera línea de 1.27 cm y texto justificado.
- Tablas y figuras con título en la parte superior y nota en la parte inferior.
- Numeración y referencias cruzadas generadas automáticamente por LaTeX.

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

Debe ejecutarse desde la carpeta `docs/`, porque las rutas de las imágenes son relativas a ella:

```bash
cd docs
latexmk -pdf 3C24AB_TRABAJO_GRUPAL__3_GRUPO_N_5.tex
```

El proyecto también es compatible con **Overleaf** seleccionando pdfLaTeX como compilador.

## Recursos gráficos

Algunos recursos se generan a partir de fuentes LaTeX incluidas en el repositorio y se versionan para garantizar compilaciones reproducibles:

- `docs/img/Arboles/arboles.tex` genera los 17 árboles de soluciones (`arboles_export.pdf`).
- `docs/img/tablaporques/TABLAPORQUES.tex` genera la Tabla 3 en dos páginas.
- `docs/img/ishikawa.tex`, `Gantt.tex`, `CincoS.tex`, `CincoW2H.tex`, `Lean.tex` y `Presupuesto.tex` contienen las tablas y diagramas editables.
- Las demás tablas y figuras son imágenes PNG preparadas; su contenido no se edita desde el documento principal.

Las instrucciones detalladas para regenerar estos recursos están en `AGENTS.md`.

## Integración continua

El flujo de trabajo de GitHub Actions (`.github/workflows/build.yml`) se ejecuta en cada `push` y en cada solicitud de cambios:

1. Verifica los recursos referenciados.
2. Compila con pdfLaTeX.
3. Comprueba que el PDF se haya generado.
4. Publica el PDF como artefacto descargable.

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
