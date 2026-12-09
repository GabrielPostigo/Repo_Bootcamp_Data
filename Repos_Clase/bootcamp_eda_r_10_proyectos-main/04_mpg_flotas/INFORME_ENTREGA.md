# Informe individual — Catálogo de eficiencia de automóviles

**Autor/a:** Gabriel  
**Fecha:** Puente del 5 al 8 de Diciembre 2026  
**Versión de los datos:** `datos/datos.csv`

## 1. Problema de negocio

**Pregunta:** ¿Qué resumen de los consumos urbanos y en carretera se puede comunicar del catálogo sin inducir a una lectura equivocada de los códigos?  
**Quién usaría el informe:** responsables del catálogo de eficiencia, equipos de flotas y clientes que consulten el catálogo para comparar consumos típicos entre tipos de vehículo.

## 2. Unidad de observación y alcance

Cada fila representa **una versión probada de un modelo de vehículo**, definida por la combinación de fabricante, modelo, año, cilindrada, transmisión, tracción, combustible, clase y sus consumos urbano y en carretera.  
**Qué conclusiones NO permite:** no permite inferir volumen de ventas, recomendar un coche concreto a un cliente, establecer relaciones causales entre cilindrada y consumo, ni generalizar al mercado completo (el catálogo solo contempla modelos de los años 1999 y 2008).

## 3. Calidad de datos

- Estructura: 234 filas × 11 columnas; sin valores nulos en ninguna columna.
- Códigos verificados contra el catálogo esperado y todos coinciden:
  - `drv`: {f, r, 4}
  - `fl`: {c, d, e, p, r}
  - `class`: {2seater, compact, midsize, minivan, pickup, subcompact, suv}
  - `year`: {1999, 2008}
- Rangos plausibles sin anomalías: `cty` observado entre 9 y 35 mpg (0 valores fuera de rango); `hwy` entre 12 y 44 mpg (0 valores fuera de rango).
- Decisiones tomadas: no fue necesario eliminar ni imputar datos; el catálogo se considera completo y consistente para el análisis descriptivo.

## 4. Clasificación NOIR

| Variable | Escala NOIR | Justificación | Resumen apropiado |
|---|---|---|---|
| `manufacturer` | Nominal | Etiqueta de marca, sin orden. | Frecuencias / moda |
| `model` | Nominal | Etiqueta de modelo. | Frecuencias |
| `displ` | Ratio | Cilindrada en litros; cero absoluto y razones válidas. | Media, mediana, desviación típica |
| `year` | Interval | Año de modelo; el 0 no es ausencia de año y 2008 no es el doble que 1999. | Frecuencia, moda |
| `cyl` | Ratio | Conteo de cilindros; cero absoluto. | Media, mediana |
| `trans` | Nominal | Código de transmisión (texto), sin orden intrínseco. | Frecuencias / moda |
| `drv` | Nominal | Código de tracción; el 4 es solo una etiqueta. | Frecuencias / moda |
| `cty` | Ratio | MPG ciudad; cero absoluto. | Media, mediana, cuartiles |
| `hwy` | Ratio | MPG carretera; cero absoluto. | Media, mediana, cuartiles |
| `fl` | Nominal | Código de combustible. | Frecuencias / moda |
| `class` | Nominal | Tipo de coche; no es orden de preferencia ni calidad. | Frecuencias / moda |

## 5. EDA univariante

### Cualitativas

La clase más frecuente es **suv** con 62 registros (26,50 %), seguida de compact con 47 (20,09 %) y midsize con 41 (17,52 %). En tracción, la delantera (`f`) predomina con 106 registros (45,30 %), seguida muy de cerca por 4x4 (`4`) con 103 (44,02 %) y trasera (`r`) con 25 (10,68 %).

### Cuantitativas

- Consumo urbano (`cty`): media 16,86 mpg, mediana 17 mpg; mínimo 9 mpg, máximo 35 mpg; Q1 14 mpg, Q3 19 mpg, IQR 5 mpg; desviación típica 4,26 mpg.
- Consumo en carretera (`hwy`): media 23,44 mpg, mediana 24 mpg; mínimo 12 mpg, máximo 44 mpg; Q1 18 mpg, Q3 27 mpg, IQR 9 mpg; desviación típica 5,95 mpg.
- Valores extremos: el mínimo urbano (9 mpg) corresponde a pickups y SUV grandes de tracción 4, 8 cilindros y 4,7 L (Dodge Dakota/Durango/Ram 1500 y Jeep Grand Cherokee, año 2008). El máximo en carretera (44 mpg) corresponde al Volkswagen Jetta y al Volkswagen New Beetle, ambos compactos/subcompactos diésel de 1999 con tracción delantera y 1,9 L.

## 6. Gráficos

1. **Barras — registros por clase de vehículo** (`frecuencias_class`): muestra que SUV es la categoría más representada del catálogo (62 registros, 26,50 %), frente a 2seater como la menos frecuente (5 registros, 2,14 %).
2. **Caja — consumo urbano `cty`**: mediana en 17 mpg, con el grueso de los vehículos entre 14 y 19 mpg y valores atípicos hacia los 35 mpg (máximo) y 9 mpg (mínimo).
3. **Histograma — consumo en carretera `hwy`**: distribución centrada alrededor de 24 mpg, con cola hacia valores elevados (máximo 44 mpg).

## 7. Hallazgos principales

**Hallazgo 1:** El consumo típico del catálogo se sitúa en unos 17 mpg en ciudad (mediana) y unos 24 mpg en carretera (mediana), con mayor variabilidad en carretera (desviación típica 5,95 mpg frente a 4,26 mpg en ciudad).

**Hallazgo 2:** La tracción delantera (`f`) es la más frecuente (45,30 %) y la clase SUV concentra el mayor número de registros (26,50 %), por delante de compactos y medianos.

**Hallazgo 3:** Los consumos más bajos en ciudad (9 mpg) se dan en vehículos grandes de 8 cilindros y 4,7 L, mientras que los máximos en carretera (44 mpg) corresponden a modelos Volkswagen diésel compactos de 1999.

## 8. Recomendación y límites

**Recomendación prudente:** comunicar el consumo típico usando las medianas (≈17 mpg ciudad, ≈24 mpg carretera) junto con la variabilidad (rango e rango intercuartílico), sin presentar los promedios como valores absolutos ni afirmar relaciones causales entre cilindrada y consumo sin un análisis adicional. Útil para orientar el catálogo, no para ventas directas.

**Limitaciones y datos que faltan:** el catálogo es un subconjunto histórico solo de modelos de 1999 y 2008; no refleja ventas del mercado real; una fila no equivale a un vehículo vendido; faltan precios, emisiones, versiones actuales y datos de consumo real de usuario.

## 9. Control de versiones

Se registró la lectura del notebook, la extracción de los resúmenes numéricos (medias, medianas, cuartiles, desviaciones), las tablas de frecuencias cualitativas, la clasificación NOIR y los tres gráficos (barras de clase, caja de `cty` e histograma de `hwy`). En la siguiente iteración se añadirían análisis bivariados (cilindrada y tracción frente a consumo) y se actualizarían los datos a años más recientes.
