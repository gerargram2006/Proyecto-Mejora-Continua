<!-- LOGO Y ARTE ASCII CENTRADOS -->
<div align="center">

```text
██╗   ██╗ ███████╗ ██████╗  ██╗  ██╗  ██████╗   ██████╗  ██████╗ 
██║   ██║ ██╔════╝ ██╔══██╗ ██║ ██╔╝ ██╔═══██╗ ██╔═══██╗ ██╔══██╗
██║   ██║ █████╗   ██████╔╝ █████╔╝  ██║   ██║ ██║   ██║ ██████╔╝
╚██╗ ██╔╝ ██╔══╝   ██╔══██╗ ██╔═██╗  ██║   ██║ ██║   ██║ ██╔═══╝ 
 ╚████╔╝  ███████╗ ██║  ██║ ██║  ██╗ ╚██████╔╝ ╚██████╔╝ ██║     
  ╚═══╝   ╚══════╝ ╚═╝  ╚═╝ ╚═╝  ╚═╝  ╚═════╝   ╚═════╝  ╚═╝     

             ███████╗     ██████╗      ██╗         
             ██╔════╝     ██╔══██╗     ██║         
             ███████╗     ██████╔╝     ██║         
             ╚════██║     ██╔══██╗     ██║         
             ███████║ ██╗ ██║  ██║ ██╗ ███████╗ ██╗
             ╚══════╝ ╚═╝ ╚═╝  ╚═╝ ╚═╝ ╚══════╝ ╚═╝
```
</div>

# Propuesta de Implementación de un Sistema de Mejora Continua en VERKOOP S.R.L. 📈

Este repositorio contiene el código fuente en LaTeX y los recursos gráficos del trabajo grupal correspondiente al curso de **Calidad y Mejora Continua** del Instituto Tecnológico Superior TECSUP.

## 📋 Estructura del Documento Actual
Actualmente, el documento LaTeX integra el desarrollo de los capítulos de diagnóstico, medición y propuestas de mejora, abarcando hasta el **Capítulo IV: Propuestas de Mejora** y la sección de **Anexos**, con una estructura formal que incluye:
* **Índices automáticos:** Tabla de contenidos, Índice de Tablas e Índice de Figuras.
* **Capítulo I: Generalidades de la Empresa**
  1. Descripción de la empresa, Organigrama, Identidad Corporativa.
  2. Problemática y Objetivos generales y específicos.
* **Capítulo II: Diagnóstico Situacional de la Empresa**
  1. **Procesos de la Empresa:** Diagramas de bloques, flujo de procesos y mapa de procesos.
  2. **Lluvia de ideas:** Tabla estructurada con los problemas causantes de estrés.
  3. **Diagramas de Afinidad:** Agrupación y clasificación de los problemas identificados.
* **Capítulo III: Medición y Análisis**
  1. Diagramas menores de procesos (DAP y DOP de operaciones de televentas).
  2. **Matriz de los 5 Porqués:** Tabla consolidada de 6 columnas en formato vertical multipágina (`longtable`), detallando la secuencia sistemática de cuestionamientos y causas raíz de las 17 problemáticas operativas bajo los estándares docentes.
  3. Diagrama de Causa y Efecto (Ishikawa) estructurado bajo las 6M.
  4. Diagrama de Pareto (regla 80/20) y tabla de frecuencias de causas operativas.
* **Capítulo IV: Propuestas de Mejora**
  1. Diecisiete árboles de soluciones estructurados (PDF vectorial integrado).
  2. Identificación y eliminación de desperdicios (filosofía Lean aplicada a televentas).
* **Bibliografía:** Referencias formateadas bajo los lineamientos APA 7ma Edición.

*(Nota: Las secciones de Introducción, Conclusiones y Recomendaciones se encuentran estructuradas en el documento base para los entregables finales. La sección de **Anexos** se encuentra habilitada e incluye el registro fotográfico de las instalaciones y puestos de trabajo).*

## 🛠 Aspectos Técnicos del Repositorio (LaTeX)
El documento está siendo redactado utilizando el formato estandarizado **APA 7ma Edición** con adaptaciones específicas a la guía de proyectos de TECSUP:
* **Márgenes:** 2.5 cm en los cuatro lados (`\geometry{margin=2.5cm}`).
* **Fuente:** Times New Roman, 12 pt.
* **Interlineado:** Doble con espaciado posterior de 6 ptos.
* **Sangría:** 1.27 cm al inicio de cada párrafo con texto justificado.

### ¿Cómo compilar el proyecto?

Desde la raíz del repositorio, con MiKTeX o TeX Live instalado y `latexmk` disponible:

```bash
./build.sh          # compila el documento completo (genera docs/*.pdf)
./build.sh clean    # borra los auxiliares de compilación
```

El script verifica que todas las imágenes referenciadas existan y, si falta `docs/img/Arboles/arboles_export.pdf` (el PDF con los 17 árboles), lo regenera automáticamente desde `docs/img/Arboles/arboles.tex`. Los auxiliares se guardan en `docs/.build/`, de modo que `docs/` solo contiene fuentes y el PDF final. También es compatible con editores en la nube como **Overleaf** (usar pdfLaTeX).

### 📺 Guía para instalar LaTeX en VSCode
Para que todos los integrantes del grupo tengan el mismo entorno, sigue esta guía en video: [Instalar LaTeX en Visual Studio Code (VS Code)](https://www.youtube.com/watch?v=9w7eb56bF7Y&t=29s). Te permitirá compilar y visualizar el documento sin salir de VSCode.

*Créditos del tutorial:* Canal de YouTube **Ayudantías**.

## 🏆 Créditos
Este trabajo fue desarrollado por el **Grupo N° 5** del curso de **Calidad y Mejora Continua**, bajo la asesoría del docente **Ing. Cayra Sutta, Raúl Alexander**, y es presentado al **Instituto Tecnológico Superior TECSUP** (Arequipa - Perú, 2026-2) como parte del programa de **Diseño y Desarrollo de Software**.

Agradecemos al Instituto Tecnológico Superior TECSUP por su formación y acompañamiento académico, y a **VERKOOP Soluciones y Servicios Generales S.R.L.** por abrirnos las puertas y permitirnos realizar este estudio en su organización.

<!-- LOGO DEL INSTITUTO -->
<div align="center">
  <img src="docs/img/logo.png" alt="Instituto Tecnológico Superior TECSUP" width="180" height="180" style="border-radius: 50%; border: 3px solid #666; margin-top: 20px;"/>
</div>
