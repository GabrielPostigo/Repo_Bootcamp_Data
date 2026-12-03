# Proyecto 07 — Radiografía de condados y servicios

**Formato:** reto individual sin resolver · **Nivel:** Intermedio / alto · **Dedicación orientativa:** 4 h.

## Contexto y objetivo de negocio

Una entidad de planificación territorial necesita un perfil exploratorio histórico de condados del Medio Oeste estadounidense para identificar dónde ampliar la recopilación de información.

**Pregunta directora:** ¿Qué rangos de población, densidad y porcentaje de pobreza aparecen entre condados, y cómo evitar un resumen territorial engañoso?

**Objetivo competencial:** Granularidad territorial, códigos de identificación, proporciones y limitaciones de agregación entre condados.

## Conjunto de datos real

- **Paquete de R:** `ggplot2` · **Conjunto:** `midwest`.
- **CSV externo:** [midwest.csv](https://vincentarelbundock.github.io/Rdatasets/csv/ggplot2/midwest.csv).
- **Documentación de variables:** [ficha oficial en Rdatasets](https://vincentarelbundock.github.io/Rdatasets/doc/ggplot2/midwest.html).
- **Copia incluida para trabajar sin conexión:** [`datos/datos.csv`](datos/datos.csv).
- **Campos especialmente útiles para empezar:** `PID, county, state, poptotal, popdensity, percbelowpoverty, percollege, inmetro`.

**Atención:** la copia del repositorio procede de plotnine (copia CSV incluida del conjunto ggplot2::midwest). La descarga externa puede contener una columna extra de índice o ligeras diferencias de formato. Para la entrega se trabaja con el archivo local y se documenta la versión usada.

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
- [ ] Distinguir territorio de habitante.
- [ ] Confirmar que percbelowpoverty está expresado en porcentaje.
- [ ] Evitar comparaciones actuales con un conjunto histórico.

## Enunciado por etapas

### Etapa 01. Problema y unidad de observación

**Tu encargo:** Define una pregunta sobre condados y la unidad de observación.

**Criterio de finalización:** Planteamiento sin inferencias individuales.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 02. Inspección y calidad

**Tu encargo:** Haz un inventario de campos, unidades conocidas y definiciones inciertas.

**Criterio de finalización:** Registro de calidad documental además de calidad técnica.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 03. Escalas NOIR

**Tu encargo:** Aplica NOIR a territorio, identificador, densidad y porcentaje.

**Criterio de finalización:** Clasificación razonada y definición de variable derivada si procede.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 04. Análisis de categorías

**Tu encargo:** Describe la presencia de estados y la condición metropolitana.

**Criterio de finalización:** Conteos categóricos interpretados al nivel de condado.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 05. Tendencia central

**Tu encargo:** Resume la distribución del porcentaje de pobreza entre condados.

**Criterio de finalización:** Medidas de centralidad sin transformar a nivel individual.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 06. Dispersión y singularidades

**Tu encargo:** Estudia dispersión y extremos de densidad y pobreza.

**Criterio de finalización:** Nota sobre desigualdad territorial y unidades.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 07. Gráficos univariantes

**Tu encargo:** Visualiza recuentos por estado y dos distribuciones.

**Criterio de finalización:** Tres gráficos con escalas y denominadores claros.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 08. Conclusión de negocio

**Tu encargo:** Entrega un diagnóstico exploratorio histórico.

**Criterio de finalización:** Dos hallazgos, cautela ecológica y siguiente paso de verificación.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

## Visualizaciones mínimas solicitadas

Barras de state; histograma de percbelowpoverty; caja y bigotes de popdensity.

Cada visualización debe incluir una interpretación escrita. La elección de intervalos, el orden de las categorías y el tratamiento de ausencias deben ser explícitos.

## Restricción de interpretación

La fuente advierte que parte de su diccionario de datos se reconstruyó con incertidumbre. No tratar category ni area como variables bien documentadas sin verificación.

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
