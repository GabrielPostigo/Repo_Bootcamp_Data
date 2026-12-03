# Proyecto 03 — Gestión de esperas en un parque natural

**Formato:** reto individual sin resolver · **Nivel:** Inicial · **Dedicación orientativa:** 2-3 h.

## Contexto y objetivo de negocio

Un centro de visitantes quiere elaborar una comunicación orientativa sobre tiempos de espera y duración de las erupciones del géiser Old Faithful.

**Pregunta directora:** ¿Un único tiempo habitual resume bien las esperas observadas o se pierde información relevante?

**Objetivo competencial:** Consolidar centro, cuantiles, asimetrías y lectura de histogramas sin forzar variables nominales inexistentes.

## Conjunto de datos real

- **Paquete de R:** `datasets` · **Conjunto:** `faithful`.
- **CSV externo:** [faithful.csv](https://vincentarelbundock.github.io/Rdatasets/csv/datasets/faithful.csv).
- **Documentación de variables:** [ficha oficial en Rdatasets](https://vincentarelbundock.github.io/Rdatasets/doc/datasets/faithful.html).
- **Copia incluida para trabajar sin conexión:** [`datos/datos.csv`](datos/datos.csv).
- **Campos especialmente útiles para empezar:** `waiting, eruptions`.

**Atención:** la copia del repositorio procede de plotnine (copia CSV incluida del conjunto datasets::faithful). La descarga externa puede contener una columna extra de índice o ligeras diferencias de formato. Para la entrega se trabaja con el archivo local y se documenta la versión usada.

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
- [ ] Aclarar las unidades de ambos campos.
- [ ] Distinguir espera hasta la siguiente erupción y duración de la erupción.
- [ ] Evitar presentar los datos históricos como predicción en tiempo real.

## Enunciado por etapas

### Etapa 01. Problema y unidad de observación

**Tu encargo:** Redacta qué necesita saber un visitante y qué contiene cada registro.

**Criterio de finalización:** Pregunta operativa sin prometer predicción.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 02. Inspección y calidad

**Tu encargo:** Inspecciona nombres, unidades y precisión de los registros.

**Criterio de finalización:** Ficha breve de datos y limitaciones de medición.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 03. Escalas NOIR

**Tu encargo:** Justifica su clasificación NOIR y considera si necesitas crear una categoría ordinal.

**Criterio de finalización:** Clasificación y una reflexión sobre discretización.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 04. Análisis de categorías

**Tu encargo:** Explica qué ausencia de categoría limita el análisis de frecuencias nominales.

**Criterio de finalización:** Anotación de alcance metodológico.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 05. Tendencia central

**Tu encargo:** Resume tiempos típicos de espera y duración por separado.

**Criterio de finalización:** Comparación de medidas centrales en minutos.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 06. Dispersión y singularidades

**Tu encargo:** Analiza cuartiles, dispersión y valores singulares de waiting.

**Criterio de finalización:** Texto sobre amplitud y representatividad del centro.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 07. Gráficos univariantes

**Tu encargo:** Genera representaciones que hagan visibles formas y valores extremos.

**Criterio de finalización:** Dos histogramas y una caja comentados.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 08. Conclusión de negocio

**Tu encargo:** Redacta una nota de información para visitantes.

**Criterio de finalización:** Mensaje prudente con dos evidencias y una advertencia.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

## Visualizaciones mínimas solicitadas

Histograma de waiting; histograma de eruptions; caja y bigotes de waiting.

Cada visualización debe incluir una interpretación escrita. La elección de intervalos, el orden de las categorías y el tratamiento de ausencias deben ser explícitos.

## Restricción de interpretación

La duración de erupciones contiene redondeos históricos indicados en su documentación; la descripción no es una predicción de próxima erupción.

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
