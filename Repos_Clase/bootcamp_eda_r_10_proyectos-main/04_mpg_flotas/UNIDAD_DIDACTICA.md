# Proyecto 04 — Catálogo de eficiencia de automóviles

**Formato:** reto individual sin resolver · **Nivel:** Inicial / intermedio · **Dedicación orientativa:** 3 h.

## Contexto y objetivo de negocio

Una empresa de movilidad está revisando un catálogo histórico de modelos de automóvil y necesita fichas de eficiencia y segmentos.

**Pregunta directora:** ¿Qué resumen de los consumos urbanos y en carretera se puede comunicar sin inducir a una lectura equivocada de códigos?

**Objetivo competencial:** Practicar NOIR con nombres de fabricante, códigos de tracción, año de modelo, medidas físicas y conteos.

## Conjunto de datos real

- **Paquete de R:** `ggplot2` · **Conjunto:** `mpg`.
- **CSV externo:** [mpg.csv](https://vincentarelbundock.github.io/Rdatasets/csv/ggplot2/mpg.csv).
- **Documentación de variables:** [ficha oficial en Rdatasets](https://vincentarelbundock.github.io/Rdatasets/doc/ggplot2/mpg.html).
- **Copia incluida para trabajar sin conexión:** [`datos/datos.csv`](datos/datos.csv).
- **Campos especialmente útiles para empezar:** `manufacturer, class, drv, year, cty, hwy, displ, cyl`.

**Atención:** la copia del repositorio procede de plotnine (copia CSV incluida del conjunto ggplot2::mpg). La descarga externa puede contener una columna extra de índice o ligeras diferencias de formato. Para la entrega se trabaja con el archivo local y se documenta la versión usada.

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
- [ ] Buscar el significado de cty, hwy y drv en la documentación.
- [ ] Documentar qué significa year en un catálogo de modelos.
- [ ] Diferenciar tipo de automóvil de calidad u orden de preferencia.

## Enunciado por etapas

### Etapa 01. Problema y unidad de observación

**Tu encargo:** Identifica qué representa cada fila en un catálogo y define una pregunta realista.

**Criterio de finalización:** Contexto de catálogo descrito sin inferencias comerciales.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 02. Inspección y calidad

**Tu encargo:** Audita estructura, códigos, unidades y completitud.

**Criterio de finalización:** Resumen de calidad con dos verificaciones concretas.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 03. Escalas NOIR

**Tu encargo:** Clasifica campos NOIR justificando el año y los códigos.

**Criterio de finalización:** Tabla NOIR argumentada.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 04. Análisis de categorías

**Tu encargo:** Resume las categorías de vehículo y tracción por separado.

**Criterio de finalización:** Dos frecuencias cualitativas contextualizadas.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 05. Tendencia central

**Tu encargo:** Describe la centralidad de consumos urbanos y de carretera.

**Criterio de finalización:** Resumen con medidas centrales y unidades correctas.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 06. Dispersión y singularidades

**Tu encargo:** Estudia dispersión y casos extremos de una medida de consumo.

**Criterio de finalización:** Descripción de amplitud, cuartiles y posibles casos singulares.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 07. Gráficos univariantes

**Tu encargo:** Elabora gráficos de categorías y medidas.

**Criterio de finalización:** Barras, histograma y caja interpretados.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 08. Conclusión de negocio

**Tu encargo:** Entrega una nota para revisión de catálogo.

**Criterio de finalización:** Tres afirmaciones sustentadas y una limitación.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

## Visualizaciones mínimas solicitadas

Barras de class; histograma de hwy; caja y bigotes de cty.

Cada visualización debe incluir una interpretación escrita. La elección de intervalos, el orden de las categorías y el tratamiento de ausencias deben ser explícitos.

## Restricción de interpretación

Se trata de un subconjunto histórico de modelos y no de las ventas de todo el mercado.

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
