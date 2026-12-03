# Proyecto 05 — Auditoría de mediciones de campo

**Formato:** reto individual sin resolver · **Nivel:** Intermedio · **Dedicación orientativa:** 3-4 h.

## Contexto y objetivo de negocio

Una estación de investigación quiere publicar un resumen transparente de mediciones de pingüinos y señalar ausencias que afecten a su interpretación.

**Pregunta directora:** ¿Qué atributos se describen con suficiente información y qué advertencias acompañan a las medidas físicas?

**Objetivo competencial:** Calidad de datos reales con ausencias, NOIR, año como escala temporal y medidas continuas.

## Conjunto de datos real

- **Paquete de R:** `palmerpenguins` · **Conjunto:** `penguins`.
- **CSV externo:** [penguins.csv](https://vincentarelbundock.github.io/Rdatasets/csv/palmerpenguins/penguins.csv).
- **Documentación de variables:** [ficha oficial en Rdatasets](https://vincentarelbundock.github.io/Rdatasets/doc/palmerpenguins/penguins.html).
- **Copia incluida para trabajar sin conexión:** [`datos/datos.csv`](datos/datos.csv).
- **Campos especialmente útiles para empezar:** `species, island, sex, year, bill_length_mm, flipper_length_mm, body_mass_g`.

**Atención:** la copia del repositorio procede de plotnine (copia CSV incluida del conjunto palmerpenguins::penguins). La descarga externa puede contener una columna extra de índice o ligeras diferencias de formato. Para la entrega se trabaja con el archivo local y se documenta la versión usada.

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
- [ ] Leer la procedencia de las observaciones y años cubiertos.
- [ ] No sustituir ausencias por cero.
- [ ] Recordar que un estudio ecológico no es un censo global de especies.

## Enunciado por etapas

### Etapa 01. Problema y unidad de observación

**Tu encargo:** Define la pregunta para el equipo científico y la observación del archivo.

**Criterio de finalización:** Pregunta compatible con una campaña de mediciones.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 02. Inspección y calidad

**Tu encargo:** Audita ausencias y coherencia de unidades.

**Criterio de finalización:** Registro razonado de completitud por variables.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 03. Escalas NOIR

**Tu encargo:** Clasifica especies, isla, año y atributos físicos según NOIR.

**Criterio de finalización:** Tabla NOIR con justificación temporal.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 04. Análisis de categorías

**Tu encargo:** Describe especies e islas de forma independiente.

**Criterio de finalización:** Frecuencias y advertencia de interpretación.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 05. Tendencia central

**Tu encargo:** Calcula centros descriptivos para una longitud y una masa.

**Criterio de finalización:** Resumen de centralidad con unidades y denominador documentado.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 06. Dispersión y singularidades

**Tu encargo:** Estudia dispersión, rangos y posibles medidas extraordinarias.

**Criterio de finalización:** Nota sobre heterogeneidad y decisiones de validación.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 07. Gráficos univariantes

**Tu encargo:** Prepara gráficos legibles sobre especies, masa y aleta.

**Criterio de finalización:** Tres visualizaciones con su lectura.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 08. Conclusión de negocio

**Tu encargo:** Escribe un informe de calidad para la estación.

**Criterio de finalización:** Dos hallazgos descriptivos, limitaciones y próxima comprobación.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

## Visualizaciones mínimas solicitadas

Barras de species; histograma de body_mass_g; caja y bigotes de flipper_length_mm.

Cada visualización debe incluir una interpretación escrita. La elección de intervalos, el orden de las categorías y el tratamiento de ausencias deben ser explícitos.

## Restricción de interpretación

La documentación describe individuos observados cerca de Palmer; la composición del archivo no estima la abundancia global de las especies.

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
