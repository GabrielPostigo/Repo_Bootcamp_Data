# Proyecto 06 — Hábitos de sueño de mamíferos

**Formato:** reto individual sin resolver · **Nivel:** Intermedio · **Dedicación orientativa:** 3-4 h.

## Contexto y objetivo de negocio

Un equipo de divulgación zoológica quiere construir fichas comparables de sueño y masa corporal de mamíferos, controlando información incompleta.

**Pregunta directora:** ¿Qué representa un sueño habitual en este conjunto y qué medidas tienen suficiente cobertura para publicarse?

**Objetivo competencial:** Distinguir niveles taxonómicos, categorías ecológicas y medidas de razón; gestionar muchos valores ausentes y distribuciones sesgadas.

## Conjunto de datos real

- **Paquete de R:** `ggplot2` · **Conjunto:** `msleep`.
- **CSV externo:** [msleep.csv](https://vincentarelbundock.github.io/Rdatasets/csv/ggplot2/msleep.csv).
- **Documentación de variables:** [ficha oficial en Rdatasets](https://vincentarelbundock.github.io/Rdatasets/doc/ggplot2/msleep.html).
- **Copia incluida para trabajar sin conexión:** [`datos/datos.csv`](datos/datos.csv).
- **Campos especialmente útiles para empezar:** `name, vore, order, conservation, sleep_total, sleep_rem, sleep_cycle, bodywt, brainwt`.

**Atención:** la copia del repositorio procede de plotnine (copia CSV incluida del conjunto ggplot2::msleep). La descarga externa puede contener una columna extra de índice o ligeras diferencias de formato. Para la entrega se trabaja con el archivo local y se documenta la versión usada.

## Checklist de inicio

- [ ] He leído el objetivo de negocio y comprobado que el conjunto corresponde al proyecto.
- [ ] He consultado la documentación original y anotado el significado de las unidades.
- [ ] He definido qué representa una fila y qué no se puede inferir de ella.
- [ ] Puedo explicar NOIR y distinguir etiquetas de magnitudes.
- [ ] Voy a documentar vacíos y posibles anomalías antes de corregir nada.
- [ ] Separaré medidas de centro y dispersión de la interpretación de negocio.
- [ ] Prepararé gráficos univariantes con título, ejes, leyenda cuando corresponda y unidades.
- [ ] Haré avances progresivos y dejaré el notebook ejecutable de principio a fin.
- [ ] Guardaré conclusiones y limitaciones en un README de entrega.
- [ ] Comprobar el significado de las abreviaturas ecológicas.
- [ ] No interpretar ausencia de brainwt como cero.
- [ ] Evitar tratar cada fila como un ejemplar de zoológico.

## Enunciado por etapas

### Etapa 01. Problema y unidad de observación

**Tu encargo:** Define destinatario, pregunta y qué entidad resume una fila.

**Criterio de finalización:** Alcance de divulgación con unidad observacional correcta.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 02. Inspección y calidad

**Tu encargo:** Comprueba ausencias y plausibilidad física de sueño y masa.

**Criterio de finalización:** Informe de completitud y limitaciones.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 03. Escalas NOIR

**Tu encargo:** Clasifica NOIR y cuestiona la supuesta ordinalidad de conservation.

**Criterio de finalización:** NOIR con una advertencia de clasificación.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 04. Análisis de categorías

**Tu encargo:** Resume dieta y orden taxonómico como variables cualitativas.

**Criterio de finalización:** Frecuencias con denominadores explícitos.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 05. Tendencia central

**Tu encargo:** Describe sueño total y masa corporal de forma independiente.

**Criterio de finalización:** Centro y explicación del sesgo si aparece.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 06. Dispersión y singularidades

**Tu encargo:** Evalúa dispersión, extremos y cobertura de medidas incompletas.

**Criterio de finalización:** Nota de heterogeneidad y calidad.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 07. Gráficos univariantes

**Tu encargo:** Grafica una categoría y dos magnitudes con escalas adecuadas.

**Criterio de finalización:** Gráficos con ejes y anotaciones interpretables.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 08. Conclusión de negocio

**Tu encargo:** Publica una ficha científica con cautelas.

**Criterio de finalización:** Hallazgos y recomendaciones de calidad editorial.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

## Visualizaciones mínimas solicitadas

Barras de vore; histograma de sleep_total; caja y bigotes de bodywt.

Cada visualización debe incluir una interpretación escrita. La elección de intervalos, el orden de las categorías y el tratamiento de ausencias deben ser explícitos.

## Restricción de interpretación

Las medidas resumen especies de mamíferos; hay categorías de conservación que no forman una escala ordinal completa sin información adicional.

## Entregables individuales

- Notebook `notebook_eda.ipynb` completado y ejecutable, con análisis y gráficos.
- Archivo `INFORME_ENTREGA.md` completado con hallazgos, limitaciones y una decisión o recomendación prudente.
- Avances en Git mediante varios commits descriptivos (no un único commit final).
- Evidencia de haber clasificado las variables seleccionadas según NOIR y justificado cada decisión.

## Ayudas sin soluciones

Abre `PISTAS.md` únicamente cuando no puedas avanzar en una etapa. En cada etapa hay tres pistas: **orientación**, **enfoque**, **comprobación**. No incluyen código, nombres de métodos ni respuestas numéricas.

## Autoevaluación rápida

- [ ] Puedo defender mi clasificación NOIR sin apelar al tipo de almacenamiento.
- [ ] Cada medida de centralidad y dispersión tiene interpretación y unidad.
- [ ] Cada gráfico es apropiado para la escala de la variable.
- [ ] Los hallazgos se refieren a la unidad de observación correcta.
- [ ] Las limitaciones del dataset figuran en mi informe.
