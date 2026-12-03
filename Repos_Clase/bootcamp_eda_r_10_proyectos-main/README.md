# 10 proyectos de EDA univariante con datasets reales de R

**Bootcamp Data Analyst · Consolidación individual · NOIR, análisis univariante y gráficos**

Repositorios de actividades **sin resolver**. Cada proyecto reproduce la estructura de la *Guía Didáctica de Proyectos Integradores Python* adjunta: objetivo orientado a decisión, reto por etapas, checklist, entregable individual, pistas escalonadas y control de versiones.

## Qué cambia respecto a la guía de Python puro

La guía de referencia estaba dirigida al módulo 0 y restringía el uso de librerías externas. **Estos 10 retos son una adaptación a la etapa posterior de estadística exploratoria**: se permite Python, pandas, NumPy y Matplotlib, pero **no se sugieren métodos de programación ni se facilita código de solución**. No se exige la regla original de crear tres funciones: la prioridad es formular, clasificar, analizar, graficar e interpretar.

## Catálogo de proyectos

| Nº | Proyecto | Dataset de R | Nivel | Filas | Enlaces originales |
|:--:|---|---|---|---:|---|
| 01 | [Control de calidad en un vivero](01_iris_vivero/UNIDAD_DIDACTICA.md) | `datasets::iris` | Inicial | 150 | [CSV](https://vincentarelbundock.github.io/Rdatasets/csv/datasets/iris.csv) · [Ficha](https://vincentarelbundock.github.io/Rdatasets/doc/datasets/iris.html) |
| 02 | [Ficha de consumo de vehículos](02_mtcars_automocion/UNIDAD_DIDACTICA.md) | `datasets::mtcars` | Inicial | 32 | [CSV](https://vincentarelbundock.github.io/Rdatasets/csv/datasets/mtcars.csv) · [Ficha](https://vincentarelbundock.github.io/Rdatasets/doc/datasets/mtcars.html) |
| 03 | [Gestión de esperas en un parque natural](03_faithful_turismo/UNIDAD_DIDACTICA.md) | `datasets::faithful` | Inicial | 272 | [CSV](https://vincentarelbundock.github.io/Rdatasets/csv/datasets/faithful.csv) · [Ficha](https://vincentarelbundock.github.io/Rdatasets/doc/datasets/faithful.html) |
| 04 | [Catálogo de eficiencia de automóviles](04_mpg_flotas/UNIDAD_DIDACTICA.md) | `ggplot2::mpg` | Inicial / intermedio | 234 | [CSV](https://vincentarelbundock.github.io/Rdatasets/csv/ggplot2/mpg.csv) · [Ficha](https://vincentarelbundock.github.io/Rdatasets/doc/ggplot2/mpg.html) |
| 05 | [Auditoría de mediciones de campo](05_penguins_campo/UNIDAD_DIDACTICA.md) | `palmerpenguins::penguins` | Intermedio | 344 | [CSV](https://vincentarelbundock.github.io/Rdatasets/csv/palmerpenguins/penguins.csv) · [Ficha](https://vincentarelbundock.github.io/Rdatasets/doc/palmerpenguins/penguins.html) |
| 06 | [Hábitos de sueño de mamíferos](06_msleep_zoologia/UNIDAD_DIDACTICA.md) | `ggplot2::msleep` | Intermedio | 83 | [CSV](https://vincentarelbundock.github.io/Rdatasets/csv/ggplot2/msleep.csv) · [Ficha](https://vincentarelbundock.github.io/Rdatasets/doc/ggplot2/msleep.html) |
| 07 | [Radiografía de condados y servicios](07_midwest_territorios/UNIDAD_DIDACTICA.md) | `ggplot2::midwest` | Intermedio / alto | 437 | [CSV](https://vincentarelbundock.github.io/Rdatasets/csv/ggplot2/midwest.csv) · [Ficha](https://vincentarelbundock.github.io/Rdatasets/doc/ggplot2/midwest.html) |
| 08 | [Panel descriptivo de indicadores macroeconómicos](08_economics_indicadores/UNIDAD_DIDACTICA.md) | `ggplot2::economics` | Intermedio | 574 | [CSV](https://vincentarelbundock.github.io/Rdatasets/csv/ggplot2/economics.csv) · [Ficha](https://vincentarelbundock.github.io/Rdatasets/doc/ggplot2/economics.html) |
| 09 | [Auditoría de catálogo de diamantes](09_diamonds_catalogo/UNIDAD_DIDACTICA.md) | `ggplot2::diamonds` | Intermedio / alto | 53,940 | [CSV](https://vincentarelbundock.github.io/Rdatasets/csv/ggplot2/diamonds.csv) · [Ficha](https://vincentarelbundock.github.io/Rdatasets/doc/ggplot2/diamonds.html) |
| 10 | [Panel exploratorio del mercado inmobiliario](10_txhousing_inmobiliaria/UNIDAD_DIDACTICA.md) | `ggplot2::txhousing` | Alto | 8,602 | [CSV](https://vincentarelbundock.github.io/Rdatasets/csv/ggplot2/txhousing.csv) · [Ficha](https://vincentarelbundock.github.io/Rdatasets/doc/ggplot2/txhousing.html) |

Cada carpeta incluye un CSV **local** para trabajar sin conexión, un notebook vacío con preguntas y una plantilla de informe.

## Estructura de cada proyecto

```text
NN_nombre/
├── CHECKLIST_INICIAL.md      # Verificación antes de comenzar
├── UNIDAD_DIDACTICA.md       # Objetivo, tareas, gráficos y entregables
├── PISTAS.md                 # 3 pistas por cada una de 8 etapas
├── notebook_eda.ipynb        # Cuaderno sin ejecutar y sin resolver
├── INFORME_ENTREGA.md        # Plantilla que completa el alumnado
└── datos/
    └── datos.csv            # Datos reales, copia local
```

## Cómo utilizarlo

1. Elige un proyecto según el nivel; se pueden asignar distintos proyectos a cada alumno.
2. Lee el checklist y la ficha de procedencia del dataset.
3. Completa las ocho etapas del notebook por tu cuenta; no hay código de arranque resuelto.
4. Consulta **solo la primera pista** de una etapa cuando te bloquees; las otras pistas profundizan sin revelar la solución.
5. Documenta decisiones de limpieza, resultados descriptivos, gráficos y conclusiones.
6. Guarda avances con commits progresivos y comparte la entrega en tu propia rama o repositorio.

## Competencias comunes

- **NOIR:** nominal, ordinal, intervalo y razón; se clasifica por el significado de la variable, no por ser texto o número.
- **EDA univariante:** calidad, ausencias, frecuencias, tendencia central, rango, cuartiles, dispersión, singularidades.
- **Gráficos:** barras, histogramas, caja y bigotes; línea para series de una sola magnitud en el tiempo.
- **Juicio analítico:** interpretación con unidades, denominadores, límites de representatividad y decisión de negocio.
- **Git:** avances frecuentes y README reproducible.

> **Importante:** no todos los datasets contienen las cuatro escalas. No se debe fabricar una variable ordinal o de intervalo para completar NOIR. Si se deriva una categoría ordenada, debe registrarse que no es el atributo original.

## Material adicional

- [Marco competencial y evaluación](00_guia_general/RUBRICA_Y_COMPETENCIAS.md)
- [NOIR: guía sin respuestas](00_guia_general/GUIA_NOIR.md)
- [Itinerario docente y asignación individual](00_guia_general/ITINERARIO_DOCENTE.md)
- [Procedencia, versiones y advertencias](00_guia_general/FUENTES_Y_LICENCIAS.md)
- [Modelo de entregas y Git](00_guia_general/ENTREGA_Y_GIT.md)

**Estado:** repositorio Git local inicializado con commit inicial. No está publicado en GitHub ni vinculado a un remoto; el docente puede subirlo a su cuenta.
