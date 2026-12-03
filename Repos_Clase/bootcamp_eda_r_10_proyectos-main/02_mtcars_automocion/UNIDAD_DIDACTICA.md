# Proyecto 02 — Ficha de consumo de vehículos

**Formato:** reto individual sin resolver · **Nivel:** Inicial · **Dedicación orientativa:** 2-3 h.

## Contexto y objetivo de negocio

Una consultoría de flotas examina pruebas históricas de vehículos para preparar descripciones de consumo y configuración mecánica. No son automóviles comercializados actualmente.

**Pregunta directora:** ¿Cómo se distribuye el rendimiento de combustible y qué diferencias existen entre medidas y códigos de equipamiento?

**Objetivo competencial:** Detectar códigos nominales almacenados como números, analizar magnitudes cuantitativas y evitar promediar etiquetas binarias.

## Conjunto de datos real

- **Paquete de R:** `datasets` · **Conjunto:** `mtcars`.
- **CSV externo:** [mtcars.csv](https://vincentarelbundock.github.io/Rdatasets/csv/datasets/mtcars.csv).
- **Documentación de variables:** [ficha oficial en Rdatasets](https://vincentarelbundock.github.io/Rdatasets/doc/datasets/mtcars.html).
- **Copia incluida para trabajar sin conexión:** [`datos/datos.csv`](datos/datos.csv).
- **Campos especialmente útiles para empezar:** `name, mpg, wt, hp, cyl, am, vs, gear`.

**Atención:** la copia del repositorio procede de plotnine (copia CSV incluida del conjunto datasets::mtcars). La descarga externa puede contener una columna extra de índice o ligeras diferencias de formato. Para la entrega se trabaja con el archivo local y se documenta la versión usada.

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
- [ ] Consultar el significado de 0 y 1 en am y vs.
- [ ] Distinguir identificador de marca/modelo de una medida.
- [ ] Registrar las unidades originales de mpg y wt.

## Enunciado por etapas

### Etapa 01. Problema y unidad de observación

**Tu encargo:** Define al destinatario de la ficha y la observación elemental.

**Criterio de finalización:** Una pregunta y una población descritas con prudencia.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 02. Inspección y calidad

**Tu encargo:** Revisa identificadores, tipos, rangos, repetición y ausencias.

**Criterio de finalización:** Resumen de calidad y diccionario de unidades.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 03. Escalas NOIR

**Tu encargo:** Clasifica las variables NOIR incluso cuando su almacenamiento sea numérico.

**Criterio de finalización:** Ficha de al menos seis variables con justificación.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 04. Análisis de categorías

**Tu encargo:** Describe separadamente las modalidades de transmisión.

**Criterio de finalización:** Frecuencias e interpretación de la distribución nominal.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 05. Tendencia central

**Tu encargo:** Estudia el centro de mpg y de wt de forma independiente.

**Criterio de finalización:** Promedio y mediana interpretados con unidades originales.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 06. Dispersión y singularidades

**Tu encargo:** Examina la dispersión del consumo y el peso.

**Criterio de finalización:** Comentario sobre heterogeneidad y valores extremos.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 07. Gráficos univariantes

**Tu encargo:** Elabora tres gráficos y cuida leyendas y unidades.

**Criterio de finalización:** Barras, histograma y caja con texto explicativo.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 08. Conclusión de negocio

**Tu encargo:** Entrega una ficha descriptiva para flotas.

**Criterio de finalización:** Conclusión con evidencia, limitación histórica y decisión posible.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

## Visualizaciones mínimas solicitadas

Barras para am; histograma para mpg; caja y bigotes para wt.

Cada visualización debe incluir una interpretación escrita. La elección de intervalos, el orden de las categorías y el tratamiento de ausencias deben ser explícitos.

## Restricción de interpretación

La muestra recoge 32 modelos históricos y las medidas están en unidades estadounidenses; no representa el parque automovilístico actual.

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
