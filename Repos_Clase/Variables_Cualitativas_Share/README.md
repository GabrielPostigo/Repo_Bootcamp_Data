# ST2-A · Variables cualitativas — Arrabal-AID / Somos F5

Unidad del bootcamp Data Analyst. **Datos exclusivamente sintéticos**, sin dependencias externas.

## Qué contiene el paquete

```text
ST2A_Cualitativas_Arrabal/
├── main.tex                            Presentación Beamer (proyecto Overleaf)
├── main.pdf                            Presentación compilada
├── beamerthemeArrabal.sty              Tema Beamer compatible (recreación)
├── arrabal-brand.sty                   Colores, logo y marca compatibles
├── arrabal.sty                         Estilo compatible para guías article
├── assets/
│   └── README_logo.md                  Instrucción para usar logo oficial
├── unidad_didactica.md                 Objetivos, secuencia, evidencias y rúbrica
├── notebooks/
│   └── ST2A_cualitativas_alumnado.ipynb
├── datos/
│   ├── clientes_60_sinteticos.csv
│   └── polarizacion_sintetica.csv
└── docente/
    ├── guion_y_solucionario.md
    └── ST2A_cualitativas_soluciones_docente.ipynb
```

## Cómo utilizar

1. **Presentación:** importa el ZIP completo en Overleaf y compila `main.tex` con **pdfLaTeX**; o ejecuta `pdflatex main.tex` localmente. El PDF incluido ya está compilado.
2. **Identidad:** reemplaza `assets/logo_arrabal_color.png` por el logo institucional real. Si no está, se muestra un rótulo tipográfico Arrabal-AID y no falla la compilación.
3. **Notebook:** abre `notebooks/ST2A_cualitativas_alumnado.ipynb` en Jupyter o Google Colab. Solo se requiere `pandas` y `numpy` (además del entorno). Ejecuta de arriba abajo. No es necesario subir CSV.
4. **Distribución GitHub:** publica `main.tex`, las librerías, `assets/README_logo.md`, `unidad_didactica.md`, `notebooks/` y `datos/`. **No publiques `docente/`.**

## Procedencia de la librería visual

Este paquete **incluye los tres archivos `.sty` con las interfaces usadas en las unidades anteriores** (`\usetheme{Arrabal}`, `\usepackage{arrabal}` y `arrabal-brand.sty`), reconstruidos a partir de las convenciones conocidas del proyecto: formato 16:9, encabezado/pie Arrabal, Latin Modern, paleta `#3C26F1` y `#FF9500`. Los **archivos originales exactos** de la librería compartida no pudieron recuperarse; estas copias son una **versión funcional compatible**, no una reproducción verificada byte a byte del paquete institucional. Si dispones de los originales, puedes sustituirlos manteniendo el nombre `beamerthemeArrabal.sty`.

## Requisitos / validación

- `pdfLaTeX` con TeX Live o Overleaf; paquetes estándar Beamer/TikZ y fuente Latin Modern.
- Python con `pandas` y `numpy`, Jupyter.
- Se han ejecutado ambos notebooks y compilado `main.tex` en entorno local de prueba.
- Para evitar confusión, los gráficos del notebook usan barras de formato Pandas Styler y no importan Matplotlib.

## Planificación

- **75 min** de teoría en tres microlecciones de 25 min.
- **90 min** de laboratorio: 60 min colaborativo, 25 min individual, 5 min ticket de salida.
- **22 estudiantes, cinco equipos:** 3×4 y 2×5. Distribución aproximada 70/30 grupo/individual adaptada a logro.

## Nota metodológica

En escalas ordinales, los límites Q1 y Q3 pueden expresarse como categorías ordenadas, pero su diferencia de códigos no debe interpretarse como una magnitud de intervalo sin justificarlo. El notebook reproduce el procedimiento de mitades del ejemplo de once clientes del material fuente para evitar discrepancias con cuantiles por interpolación.
