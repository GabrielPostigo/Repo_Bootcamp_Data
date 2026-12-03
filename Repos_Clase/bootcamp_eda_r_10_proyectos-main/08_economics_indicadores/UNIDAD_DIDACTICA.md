# Proyecto 08 — Panel descriptivo de indicadores macroeconómicos

**Formato:** reto individual sin resolver · **Nivel:** Intermedio · **Dedicación orientativa:** 3-4 h.

## Contexto y objetivo de negocio

Un observatorio económico construye una nota histórica de seguimiento mensual sobre empleo, ahorro y consumo a partir de series de Estados Unidos.

**Pregunta directora:** ¿Cómo evolucionan y se distribuyen los indicadores mensuales y qué limita una conclusión basada solo en estadística descriptiva?

**Objetivo competencial:** Univariante temporal con fechas, unidades heterogéneas y diferencia entre nivel, tasa y duración.

## Conjunto de datos real

- **Paquete de R:** `ggplot2` · **Conjunto:** `economics`.
- **CSV externo:** [economics.csv](https://vincentarelbundock.github.io/Rdatasets/csv/ggplot2/economics.csv).
- **Documentación de variables:** [ficha oficial en Rdatasets](https://vincentarelbundock.github.io/Rdatasets/doc/ggplot2/economics.html).
- **Copia incluida para trabajar sin conexión:** [`datos/datos.csv`](datos/datos.csv).
- **Campos especialmente útiles para empezar:** `date, uempmed, unemploy, psavert, pce, pop`.

**Atención:** la copia del repositorio procede de plotnine (copia CSV incluida del conjunto ggplot2::economics). La descarga externa puede contener una columna extra de índice o ligeras diferencias de formato. Para la entrega se trabaja con el archivo local y se documenta la versión usada.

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
- [ ] Aclarar por qué date es tiempo y no magnitud de razón.
- [ ] Revisar las unidades de pce, pop y unemploy.
- [ ] Evitar presentar una correlación o explicación causal no solicitada.

## Enunciado por etapas

### Etapa 01. Problema y unidad de observación

**Tu encargo:** Determina qué periodo histórico cubre el observatorio.

**Criterio de finalización:** Pregunta y marco temporal delimitados.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 02. Inspección y calidad

**Tu encargo:** Revisa cronología, unidades y continuidad de observaciones.

**Criterio de finalización:** Auditoría de formato de fechas y magnitudes.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 03. Escalas NOIR

**Tu encargo:** Clasifica fecha, porcentaje, número de personas y duración bajo NOIR.

**Criterio de finalización:** Tabla argumentada incluyendo el caso temporal.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 04. Análisis de categorías

**Tu encargo:** Explica la ausencia de etiquetas nominales y su efecto en el EDA.

**Criterio de finalización:** Decisión metodológica justificada.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 05. Tendencia central

**Tu encargo:** Resume tasas de ahorro y duración mediana de desempleo.

**Criterio de finalización:** Medidas centrales interpretadas por mes.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 06. Dispersión y singularidades

**Tu encargo:** Busca variabilidad y periodos extremos de una serie.

**Criterio de finalización:** Rango, cuartiles y advertencias temporales.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 07. Gráficos univariantes

**Tu encargo:** Grafica una trayectoria temporal y dos distribuciones.

**Criterio de finalización:** Una línea, un histograma y una caja interpretados.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 08. Conclusión de negocio

**Tu encargo:** Redacta una nota del observatorio con limitaciones.

**Criterio de finalización:** Tres hechos documentados y una precaución causal.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

## Visualizaciones mínimas solicitadas

Línea temporal de uempmed; histograma de psavert; caja y bigotes de uempmed.

Cada visualización debe incluir una interpretación escrita. La elección de intervalos, el orden de las categorías y el tratamiento de ausencias deben ser explícitos.

## Restricción de interpretación

La serie es histórica, y un promedio de indicadores mensuales no equivale al promedio de una encuesta individual.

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
