# Proyecto 09 — Auditoría de catálogo de diamantes

**Formato:** reto individual sin resolver · **Nivel:** Intermedio / alto · **Dedicación orientativa:** 4 h.

## Contexto y objetivo de negocio

Una joyería online quiere describir la diversidad de su catálogo de diamantes y la distribución de precios, calidad de corte y dimensiones registradas.

**Pregunta directora:** ¿Qué perfil de precio y calidad puede presentarse sin confundir atributo ordinal, precio ni precisión de las dimensiones?

**Objetivo competencial:** NOIR ordinal genuino, datos voluminosos, asimetrías de precios, plausibilidad física y visualización interpretativa.

## Conjunto de datos real

- **Paquete de R:** `ggplot2` · **Conjunto:** `diamonds`.
- **CSV externo:** [diamonds.csv](https://vincentarelbundock.github.io/Rdatasets/csv/ggplot2/diamonds.csv).
- **Documentación de variables:** [ficha oficial en Rdatasets](https://vincentarelbundock.github.io/Rdatasets/doc/ggplot2/diamonds.html).
- **Copia incluida para trabajar sin conexión:** [`datos/datos.csv`](datos/datos.csv).
- **Campos especialmente útiles para empezar:** `price, carat, cut, color, clarity, x, y, z`.

**Atención:** la copia del repositorio procede de plotnine (copia CSV incluida del conjunto ggplot2::diamonds). La descarga externa puede contener una columna extra de índice o ligeras diferencias de formato. Para la entrega se trabaja con el archivo local y se documenta la versión usada.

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
- [ ] Identificar el orden documentado de cut, color y clarity.
- [ ] Comprobar las unidades de price y carat.
- [ ] No asumir que todos los registros son ventas.

## Enunciado por etapas

### Etapa 01. Problema y unidad de observación

**Tu encargo:** Define un objetivo de catálogo y separa ficha de producto de transacción.

**Criterio de finalización:** Pregunta de inventario y unidad de observación.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 02. Inspección y calidad

**Tu encargo:** Revisa tamaño, completitud y plausibilidad de dimensiones físicas.

**Criterio de finalización:** Informe de calidad con sospechas documentadas.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 03. Escalas NOIR

**Tu encargo:** Clasifica cut, color, clarity, precio y masa según NOIR.

**Criterio de finalización:** Tabla que justifica niveles ordenados y magnitudes.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 04. Análisis de categorías

**Tu encargo:** Resume la composición del catálogo por calidad de corte.

**Criterio de finalización:** Frecuencias y orden justificable de categorías.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 05. Tendencia central

**Tu encargo:** Describe el centro de precios y quilates.

**Criterio de finalización:** Comparación de centro promedio y mediana con unidades.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 06. Dispersión y singularidades

**Tu encargo:** Estudia dispersión, colas y medidas físicas llamativas.

**Criterio de finalización:** Nota de heterogeneidad y revisión técnica.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 07. Gráficos univariantes

**Tu encargo:** Elabora gráficos para calidad, precio y masa.

**Criterio de finalización:** Tres gráficos legibles incluso con muchos registros.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

### Etapa 08. Conclusión de negocio

**Tu encargo:** Entrega un informe de catálogo a producto.

**Criterio de finalización:** Hallazgos, riesgos de calidad y acciones de verificación.

**Pregunta de interpretación:** ¿Qué aporta esta etapa a la decisión de negocio y qué no permite afirmar?

## Visualizaciones mínimas solicitadas

Barras ordenadas de cut; histograma de price; caja y bigotes de carat.

Cada visualización debe incluir una interpretación escrita. La elección de intervalos, el orden de las categorías y el tratamiento de ausencias deben ser explícitos.

## Restricción de interpretación

Hay dimensiones potencialmente no plausibles; no suprimir registros sin justificar criterios y advertir qué cambios producen.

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
