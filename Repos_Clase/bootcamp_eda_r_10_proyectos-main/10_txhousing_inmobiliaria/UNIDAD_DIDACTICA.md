# Proyecto 10 — Panel exploratorio del mercado inmobiliario

**Formato:** reto individual sin resolver · **Nivel:** Alto · **Dedicación orientativa:** 4-5 h.

## Contexto y objetivo de negocio

Una empresa de estudios inmobiliarios prepara un informe exploratorio histórico del mercado de Texas, con registros mensuales de áreas MLS, ventas, inventario y precios medianos.

**Pregunta directora:** ¿Qué resume correctamente cada serie mensual y qué errores aparecen al interpretar medianas de áreas como precios de viviendas individuales?

**Objetivo competencial:** Granularidad área-mes, ausencias, medidas agregadas, fechas e interpretación correcta de medianas preagregadas.

## Conjunto de datos real

- **Paquete de R:** `ggplot2` · **Conjunto:** `txhousing`.
- **CSV externo:** [txhousing.csv](https://vincentarelbundock.github.io/Rdatasets/csv/ggplot2/txhousing.csv).
- **Documentación de variables:** [ficha oficial en Rdatasets](https://vincentarelbundock.github.io/Rdatasets/doc/ggplot2/txhousing.html).
- **Copia incluida para trabajar sin conexión:** [`datos/datos.csv`](datos/datos.csv).
- **Campos especialmente útiles para empezar:** `city, year, month, sales, volume, median, listings, inventory, date`.

**Atención:** la copia del repositorio procede de plotnine (copia CSV incluida del conjunto ggplot2::txhousing). La descarga externa puede contener una columna extra de índice o ligeras diferencias de formato. Para la entrega se trabaja con el archivo local y se documenta la versión usada.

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
- [ ] Definir qué significa city como área MLS.
- [ ] No convertir precios medianos mensuales en transacciones individuales.
- [ ] Reconocer que ausencia de un dato no equivale a cero ventas.

## Enunciado por etapas

### Etapa 01. Problema y unidad de observación

**Tu encargo:** Define audiencia, pregunta y nivel al que están agregadas las filas.

**Criterio de finalización:** Pregunta ajustada a una serie histórica de áreas.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 02. Inspección y calidad

**Tu encargo:** Audita ausencias, códigos temporales y coherencia de área-mes.

**Criterio de finalización:** Diagnóstico de cobertura con incidencias separadas.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 03. Escalas NOIR

**Tu encargo:** Clasifica áreas, fechas, conteos, volumen y precios bajo NOIR.

**Criterio de finalización:** Clasificación con una nota de agregación.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 04. Análisis de categorías

**Tu encargo:** Caracteriza la cobertura de áreas MLS, no su cuota de mercado.

**Criterio de finalización:** Frecuencias de registros y explicación del denominador.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 05. Tendencia central

**Tu encargo:** Describe la distribución de medianas mensuales de precio.

**Criterio de finalización:** Centro y unidad interpretados a nivel área-mes.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 06. Dispersión y singularidades

**Tu encargo:** Examina dispersión y datos ausentes de precio, ventas e inventario.

**Criterio de finalización:** Revisión de extremos y alcance de cobertura.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 07. Gráficos univariantes

**Tu encargo:** Construye distribuciones globales y evolución de un área concreta.

**Criterio de finalización:** Barras, histograma y serie temporal con títulos precisos.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 08. Conclusión de negocio

**Tu encargo:** Redacta una propuesta de seguimiento histórico para dirección.

**Criterio de finalización:** Informe con hallazgos, riesgos y datos faltantes para decidir.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

## Visualizaciones mínimas solicitadas

Barras de frecuencia de registros por área MLS (con muestra manejable); histograma de median de áreas-mes; línea de sales para una única área.

Cada visualización debe incluir una interpretación escrita. La elección de intervalos, el orden de las categorías y el tratamiento de ausencias deben ser explícitos.

## Restricción de interpretación

Las filas contienen agregados mensuales por área MLS, no operaciones de compraventa individuales. Es especialmente fácil cometer errores de granularidad.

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
