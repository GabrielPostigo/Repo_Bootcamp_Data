# Proyecto 01 — Control de calidad en un vivero

**Formato:** reto individual sin resolver · **Nivel:** Inicial · **Dedicación orientativa:** 2-3 h.

## Contexto y objetivo de negocio

Un vivero quiere describir su catálogo botánico antes de establecer fichas de control de medidas. El archivo registra mediciones de flores de tres especies de iris; no representa ventas ni demanda comercial.

**Pregunta directora:** ¿Qué perfiles descriptivos de longitud y anchura pueden documentarse sin confundir especie con medida?

**Objetivo competencial:** Distinguir identificadores, una categoría nominal y magnitudes de escala de razón; consolidar medidas de centralidad y sus gráficos.

## Conjunto de datos real

- **Paquete de R:** `datasets` · **Conjunto:** `iris`.
- **CSV externo:** [iris.csv](https://vincentarelbundock.github.io/Rdatasets/csv/datasets/iris.csv).
- **Documentación de variables:** [ficha oficial en Rdatasets](https://vincentarelbundock.github.io/Rdatasets/doc/datasets/iris.html).
- **Copia incluida para trabajar sin conexión:** [`datos/datos.csv`](datos/datos.csv).
- **Campos especialmente útiles para empezar:** `Species, Sepal.Length, Sepal.Width, Petal.Length, Petal.Width`.

**Atención:** la copia del repositorio procede de scikit-learn (copia local del conjunto iris de R; etiquetas reconstruidas a partir del catálogo de especies). La descarga externa puede contener una columna extra de índice o ligeras diferencias de formato. Para la entrega se trabaja con el archivo local y se documenta la versión usada.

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
- [ ] Explicar por qué la especie no se promedia.
- [ ] Reconocer qué magnitudes tienen unidades físicas.
- [ ] Preparar dos mensajes entendibles para el equipo del vivero.

## Enunciado por etapas

### Etapa 01. Problema y unidad de observación

**Tu encargo:** Formula la decisión del vivero, define qué representa una fila y delimita lo que no se puede inferir.

**Criterio de finalización:** Una pregunta concreta y una unidad de observación escrita.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 02. Inspección y calidad

**Tu encargo:** Inspecciona la estructura, los formatos, las unidades y la existencia de ausencias o incoherencias.

**Criterio de finalización:** Una ficha breve de calidad de los datos.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 03. Escalas NOIR

**Tu encargo:** Clasifica cada campo bajo NOIR y justifica tus elecciones.

**Criterio de finalización:** Tabla NOIR con escala, argumento y resumen adecuado.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 04. Análisis de categorías

**Tu encargo:** Caracteriza por separado las frecuencias de Species.

**Criterio de finalización:** Una descripción de categorías y su frecuencia.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 05. Tendencia central

**Tu encargo:** Describe por separado la tendencia central de dos medidas florales.

**Criterio de finalización:** Interpretación contextualizada de al menos media y mediana.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 06. Dispersión y singularidades

**Tu encargo:** Evalúa rango, variabilidad y posibles valores singulares de las medidas elegidas.

**Criterio de finalización:** Una nota sobre dispersión y valores merecedores de revisión.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 07. Gráficos univariantes

**Tu encargo:** Construye gráficos univariantes con títulos, ejes y unidades.

**Criterio de finalización:** Tres gráficos interpretados en una frase cada uno.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 08. Conclusión de negocio

**Tu encargo:** Redacta el informe de control para el vivero.

**Criterio de finalización:** Dos hallazgos, una limitación y una acción descriptiva.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

## Visualizaciones mínimas solicitadas

Barras para Species; histograma para Sepal.Length; caja y bigotes para Petal.Length.

Cada visualización debe incluir una interpretación escrita. La elección de intervalos, el orden de las categorías y el tratamiento de ausencias deben ser explícitos.

## Restricción de interpretación

Se trata de flores medidas en un conjunto científico clásico: no permite concluir demanda ni productividad comercial.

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
