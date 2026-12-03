# Procedencia, documentación y limitaciones de los datos

Los diez conjuntos elegidos son datasets **reales y reconocidos de paquetes de R**; no se han generado datos sintéticos ni soluciones. Se incluyen copias CSV utilizables offline procedentes de paquetes Python que redistribuyen esos datasets: `plotnine` (nueve archivos) y `scikit-learn` (iris). El archivo iris se reetiquetó con los nombres de variables empleados por R y las especies documentadas. El resto de CSV se copian sin modificaciones de su distribución local.

Los enlaces externos llevan a la distribución de CSV y a la documentación del archivo *Rdatasets*. Algunas distribuciones externas agregan una columna de índice o pueden mantener otras convenciones de serialización. **Para que todas las actividades sean reproducibles, los proyectos deben usar su CSV local.**

La licencia de estos materiales didácticos no sustituye las condiciones de reutilización de cada conjunto fuente. Consulta la documentación de los paquetes y sus autores antes de redistribuirlos por otro canal. No se presenta ninguno como dato actualizado en 2026.

| Proyecto | Paquete y dataset | Copia CSV externa | Documentación | Copia local | SHA-256 |
|---|---|---|---|---|---|
| 01 | `datasets::iris` | [CSV](https://vincentarelbundock.github.io/Rdatasets/csv/datasets/iris.csv) | [Ficha](https://vincentarelbundock.github.io/Rdatasets/doc/datasets/iris.html) | [`datos.csv`](../01_iris_vivero/datos/datos.csv) | `3d87b33775837455…` |
| 02 | `datasets::mtcars` | [CSV](https://vincentarelbundock.github.io/Rdatasets/csv/datasets/mtcars.csv) | [Ficha](https://vincentarelbundock.github.io/Rdatasets/doc/datasets/mtcars.html) | [`datos.csv`](../02_mtcars_automocion/datos/datos.csv) | `0a7ba467f432f4ac…` |
| 03 | `datasets::faithful` | [CSV](https://vincentarelbundock.github.io/Rdatasets/csv/datasets/faithful.csv) | [Ficha](https://vincentarelbundock.github.io/Rdatasets/doc/datasets/faithful.html) | [`datos.csv`](../03_faithful_turismo/datos/datos.csv) | `5dfcf421dcb47d5e…` |
| 04 | `ggplot2::mpg` | [CSV](https://vincentarelbundock.github.io/Rdatasets/csv/ggplot2/mpg.csv) | [Ficha](https://vincentarelbundock.github.io/Rdatasets/doc/ggplot2/mpg.html) | [`datos.csv`](../04_mpg_flotas/datos/datos.csv) | `1695fb171a4224ec…` |
| 05 | `palmerpenguins::penguins` | [CSV](https://vincentarelbundock.github.io/Rdatasets/csv/palmerpenguins/penguins.csv) | [Ficha](https://vincentarelbundock.github.io/Rdatasets/doc/palmerpenguins/penguins.html) | [`datos.csv`](../05_penguins_campo/datos/datos.csv) | `1867a776a83379df…` |
| 06 | `ggplot2::msleep` | [CSV](https://vincentarelbundock.github.io/Rdatasets/csv/ggplot2/msleep.csv) | [Ficha](https://vincentarelbundock.github.io/Rdatasets/doc/ggplot2/msleep.html) | [`datos.csv`](../06_msleep_zoologia/datos/datos.csv) | `0a6e40ae12e33855…` |
| 07 | `ggplot2::midwest` | [CSV](https://vincentarelbundock.github.io/Rdatasets/csv/ggplot2/midwest.csv) | [Ficha](https://vincentarelbundock.github.io/Rdatasets/doc/ggplot2/midwest.html) | [`datos.csv`](../07_midwest_territorios/datos/datos.csv) | `14e869effc3847e8…` |
| 08 | `ggplot2::economics` | [CSV](https://vincentarelbundock.github.io/Rdatasets/csv/ggplot2/economics.csv) | [Ficha](https://vincentarelbundock.github.io/Rdatasets/doc/ggplot2/economics.html) | [`datos.csv`](../08_economics_indicadores/datos/datos.csv) | `71649bc0557acaa6…` |
| 09 | `ggplot2::diamonds` | [CSV](https://vincentarelbundock.github.io/Rdatasets/csv/ggplot2/diamonds.csv) | [Ficha](https://vincentarelbundock.github.io/Rdatasets/doc/ggplot2/diamonds.html) | [`datos.csv`](../09_diamonds_catalogo/datos/datos.csv) | `9574730b03aba241…` |
| 10 | `ggplot2::txhousing` | [CSV](https://vincentarelbundock.github.io/Rdatasets/csv/ggplot2/txhousing.csv) | [Ficha](https://vincentarelbundock.github.io/Rdatasets/doc/ggplot2/txhousing.html) | [`datos.csv`](../10_txhousing_inmobiliaria/datos/datos.csv) | `45d1e81f95bd6ee7…` |

## Avisos de interpretación por proyecto

- **01 — Control de calidad en un vivero**: Se trata de flores medidas en un conjunto científico clásico: no permite concluir demanda ni productividad comercial.
- **02 — Ficha de consumo de vehículos**: La muestra recoge 32 modelos históricos y las medidas están en unidades estadounidenses; no representa el parque automovilístico actual.
- **03 — Gestión de esperas en un parque natural**: La duración de erupciones contiene redondeos históricos indicados en su documentación; la descripción no es una predicción de próxima erupción.
- **04 — Catálogo de eficiencia de automóviles**: Se trata de un subconjunto histórico de modelos y no de las ventas de todo el mercado.
- **05 — Auditoría de mediciones de campo**: La documentación describe individuos observados cerca de Palmer; la composición del archivo no estima la abundancia global de las especies.
- **06 — Hábitos de sueño de mamíferos**: Las medidas resumen especies de mamíferos; hay categorías de conservación que no forman una escala ordinal completa sin información adicional.
- **07 — Radiografía de condados y servicios**: La fuente advierte que parte de su diccionario de datos se reconstruyó con incertidumbre. No tratar category ni area como variables bien documentadas sin verificación.
- **08 — Panel descriptivo de indicadores macroeconómicos**: La serie es histórica, y un promedio de indicadores mensuales no equivale al promedio de una encuesta individual.
- **09 — Auditoría de catálogo de diamantes**: Hay dimensiones potencialmente no plausibles; no suprimir registros sin justificar criterios y advertir qué cambios producen.
- **10 — Panel exploratorio del mercado inmobiliario**: Las filas contienen agregados mensuales por área MLS, no operaciones de compraventa individuales. Es especialmente fácil cometer errores de granularidad.
