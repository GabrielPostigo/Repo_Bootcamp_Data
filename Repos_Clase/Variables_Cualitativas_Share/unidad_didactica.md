# ST2-A · Radiografía de una variable cualitativa

**Bootcamp Data Analyst — Arrabal-AID / Somos F5**  
**Área:** Statistical Thinking / EDA · Análisis descriptivo univariante  
**Relación con el itinerario:** continuación de ST1 (variables y escalas NOIR); preparación para ST2-B (cuantitativas) y el laboratorio de EDA.  
**Nivel:** inicial; Python básico, listas y condicionales; se introduce `DataFrame` de forma guiada.  
**Base:** documento facilitado «Variables Cualitativas.md» (caso de 11 clientes, triaje y contraste Alfa/Beta).  
**Materiales:** `main.tex` y librería compatible Arrabal, `main.pdf`, notebook de alumnado, soluciones docentes, dos archivos CSV sintéticos opcionales.  
**Dependencias de Python:** exclusivamente `pandas` y `numpy` (además de Python y un entorno Jupyter); sin `matplotlib`, `seaborn` ni servicios externos.

## 1. Justificación didáctica y problema profesional

Un analista de producto necesita responder preguntas de negocio básicas —«¿cuál es el método de pago más utilizado?», «¿qué nivel de satisfacción predomina?», «¿está la opinión polarizada?»— antes de crear indicadores, segmentaciones o cuadros de mando. La elección del estadístico está condicionada por la escala de medida. Un identificador numérico no se convierte en variable cuantitativa por estar codificado como entero, y una escala ordinal no garantiza distancias equivalentes entre códigos consecutivos.

**Pregunta desencadenante:** cuatro personas puntúan la atención `1, 1, 3, 3`, donde 1=Mala, 2=Regular y 3=Excelente. La media de los códigos es 2, pero nadie eligió la categoría «Regular». ¿Cómo debería describirse el resultado? Esta pregunta se retoma con dos distribuciones de 100 respuestas, Alfa y Beta, al final de la unidad.

## 2. Resultados de aprendizaje y criterios de logro

| Competencia | Resultado observable | Evidencia verificable |
|---|---|---|
| ST / NOIR | Identifica nominal u ordinal y fundamenta la escala. | E01 y E07; distingue ID numérico y magnitud. |
| Exploración inicial | Cuenta categorías y calcula frecuencias, proporciones y moda. | Tablas de `value_counts()`, sumas correctas. |
| Interpretación ordinal | Construye distribución ordenada; localiza mediana y Q1–Q3 por categoría. | E03–E04, sin interpretar códigos como distancias físicas. |
| Calidad del dato | Cuantifica valores ausentes e identifica denominadores válidos. | E05; compara `n=60` con `n=58`. |
| Comunicación de datos | Distingue consenso de polarización; redacta una conclusión con evidencia. | E06 y E08; referencia tamaño muestral y limitaciones. |

**Criterio mínimo de superación:** realiza correctamente el recuento nominal y ordinal, calcula e interpreta una mediana ordinal, justifica los denominadores y entrega dos conclusiones donde no se confunden medias de códigos con opiniones representativas.

## 3. Contenidos, secuenciación y tiempos

El material fuente original plantea **75–90 min** para presentar los conceptos. Para el modelo del bootcamp se descompone en **tres microlecciones teóricas de 25 min** (ninguna supera 30 min) y un **laboratorio posterior de 90 min**. La ampliación práctica forma parte de la adaptación del material fuente, no estaba incluida en su propuesta de trabajo con hoja de cálculo.

| Tramo | Duración | Contenido en las diapositivas | Notebook y actividad |
|---|---:|---|---|
| Microlección A | 25 min | Pregunta disparadora, ST1/NOIR, univariante, caso 11 clientes; nominal, moda, frecuencias, ausentes. | Secciones 00–02; E01–E02. |
| Microlección B | 25 min | Ordinal, orden natural, mediana, cuartiles por categorías, acumuladas. | Secciones 03–05; E03–E04. |
| Microlección C | 25 min | Polarización Alfa/Beta, triaje, criterios de comunicación y diseño del mini EDA. | Secciones 08–10; debate previo a E06–E08. |
| Laboratorio en equipos | 60 min | Aplicación reproducible sobre 60 registros de tienda digital. | Secciones 06–08; E05–E06; trabajo por roles. |
| Consolidación individual | 25 min | Transferencia a otro dominio y comunicación. | Sección 09; E07–E08. |
| Cierre / ticket de salida | 5 min | Verificación, feedback y reflexión. | Checklist final y una mejora del notebook. |

**Nota operativa:** puede distribuirse en dos días sin modificar el orden lógico. Los tiempos son de trabajo efectivo y no incluyen descansos del horario general.

## 4. Secuencia de enseñanza-aprendizaje

### A. Activación y recuperación de ST1

1. Presentar los cuatro valores `1,1,3,3`. Antes de mencionar la media, preguntar qué observa cada grupo.
2. Recuperar las cuatro escalas NOIR, centrándose en N y O. Preguntar por qué un `cliente_id` no debe promediarse.
3. Mostrar el caso sintético de 11 clientes e identificar la **granularidad: una respuesta por cliente**.
4. Demostrar `pd.DataFrame`, `.shape` y `.value_counts()`; no introducir carga de CSV ni transformaciones complejas.

### B. Nominal y comunicación de frecuencias

1. Contar Bizum=5, Tarjeta=4 y PayPal=2. Mostrar frecuencias y porcentajes (45,5%; 36,4%; 18,2%).
2. Identificar la moda Bizum sin confundirla con rentabilidad, ventas o preferencia total de mercado.
3. Usar `DataFrame.style.bar()` como visualización de barras horizontales: **no se necesita Matplotlib**.
4. Introducir diferencia entre porcentaje sobre todos los registros y sobre casos válidos, con 60 filas y 2 valores ausentes.

### C. Ordinal y posición central

1. Mostrar la satisfacción ordenada: `1, 2, 3, 4, 4, 4, 4, 4, 4, 5, 5`.
2. Mediana=4 y moda=4; comprobar que tres clientes están en niveles 1–3 y ocho en niveles 4–5.
3. Obtener Q1=3 y Q3=4 **según el procedimiento de medianas de mitades que utiliza el caso fuente** (para 11 casos, se excluye la observación central al formar las mitades).
4. Mostrar que los cuartiles ordinales se interpretan mejor como **categorías delimitadoras**, no como una distancia cuantitativa en una escala 1–5.
5. Construir frecuencias acumuladas para responder «¿qué proporción está en nivel 3 o inferior?».

### D. Decisión y transferencia

1. Contrastar **Alfa** (50 respuestas 1 y 50 respuestas 5) con **Beta** (100 respuestas 3). En ambos la media numérica de códigos es 3, pero las distribuciones difieren radicalmente.
2. Hacer que el alumnado identifique qué visualización o estadístico permite distinguirlas.
3. Transferir el método al triaje simulado: Leve < Moderado < Grave. Moda y mediana = Moderado.
4. Formular un insight: **métrica + denominador + contexto + limitación**.

## 5. Metodología y organización para 22 estudiantes

**Cinco equipos actuales:** tres de cuatro personas y dos de cinco. La proporción aproximada **70% de trabajo grupal y 30% individual** se materializa en roles, explicación entre iguales y una fase final individual; no se presupone que todo el alumnado haya adquirido autonomía por el solo transcurso de tiempo.

- **Equipo 1 — Pagos:** prepara tabla nominal y moda de los 60 registros.
- **Equipo 2 — Satisfacción:** presenta distribución ordinal y categorías centrales.
- **Equipo 3 — Calidad:** compara denominadores `60` y `58` y explica ausentes.
- **Equipo 4 — Alfa:** explica polarización en los extremos.
- **Equipo 5 — Beta:** explica neutralidad y contrasta sus resultados con Alfa.

**Roles sugeridos (rotatorios):** quien ejecuta, quien verifica recuentos, quien interpreta y quien presenta; en los equipos de cinco, una quinta persona revisa supuestos y limitaciones. No se asigna a una sola persona el código permanentemente.

**Descomposición ágil guiada (5 min al inicio del laboratorio):** cada equipo divide la tarea en `clasificar → contar → visualizar → interpretar → comprobar → comunicar`. Estima con puntos de esfuerzo **1, 2, 3 o 5** y acuerda un responsable temporal por subtarea. Al cierre compara estimación y esfuerzo real; se usa como recurso de planificación, no como calificación.

**Andamiaje:** inicialmente se muestran completos los ejemplos, los `TODO` piden repetir **las mismas operaciones**. Al finalizar, E07–E08 se realizan individualmente y con menos pistas. El paquete docente conserva las soluciones en carpeta separada.

## 6. Datos sintéticos y definiciones

### 6.1 Dataset A: caso de 11 clientes (incrustado en notebook)

- `cliente_id`: identificador nominal.
- `metodo_pago`: nominal, tres categorías.
- `satisfaccion`: ordinal, cinco niveles 1–5.
- Frecuencia de pagos: Bizum 5, Tarjeta 4, PayPal 2.
- Frecuencia de satisfacción: 1=1, 2=1, 3=1, 4=6, 5=2.
- Mediana y moda de satisfacción: 4; Q1=3 y Q3=4 en la convención adoptada.

### 6.2 Dataset B: `datos/clientes_60_sinteticos.csv`

- Generado reproduciblemente con `np.random.default_rng(2026)` y barajado; se genera también desde el notebook.
- 60 registros: Bizum=26, Tarjeta=19, PayPal=9, Transferencia=4, sin información de pago=2.
- Satisfacción: 1=5, 2=8, 3=9, 4=27, 5=9, sin información=2.
- El archivo adjunto es **opcional**: el notebook no lo carga y no precisa instalar lectores de CSV.

### 6.3 Dataset C: `datos/polarizacion_sintetica.csv`

- 200 registros: Alfa, 100 respuestas (`1×50`, `5×50`); Beta, 100 respuestas (`3×100`).
- Estos perfiles se han diseñado **expresamente** para mostrar que un resumen único oculta la forma de la distribución.

## 7. Ejercicios: progresión y seguimiento

| Ejercicio | Tipo | Resultado esperado | Funciones repetidas |
|---|---|---|---|
| E01 | Guiado / clasificación | ID y pago nominales; satisfacción ordinal. | `print` y lectura del DataFrame. |
| E02 | Guiado / nominal | Tarjeta: 4 de 11 (36,4%). | `value_counts`, `.loc`. |
| E03 | Guiado / ordinal | `≤3`: 3; niveles 4–5: 8. | `.loc`, `.cumsum()`. |
| E04 | Reflexión / ordinal | Q1 Neutro, Q3 Satisfecho; sin distancia cuantitativa. | `.iloc`, interpretación. |
| E05 | Colaborativo / calidad | 2 satisfacciones ausentes y 58 válidas. | `.isna()`, `.value_counts()`, `.reindex()`. |
| E06 | Colaborativo / argumento | Alfa polarizado, Beta neutral; misma media de códigos. | `.value_counts()`, `.reindex()`, `.style.bar()`. |
| E07 | Individual / transferencia | Triaje ordinal; moda=mediana=Moderado. | `.value_counts()`, `.reindex()`, `.mode()`. |
| E08 | Individual / comunicación | Dos insights con evidencia, contexto y limitación. | Interpretación, sin funciones nuevas. |

## 8. Evaluación: rúbrica de desempeño (0–4 por criterio)

| Criterio | 0 = No evidenciado | 2 = En proceso | 4 = Logrado |
|---|---|---|---|
| Escala y elección de estadístico | Confunde ID, N y O. | Clasifica, pero argumentación parcial. | Justifica N/O y elige medidas coherentes. |
| Cálculos y denominadores | Recuentos o porcentajes incorrectos. | Recuentos correctos con denominador ambiguo. | Todo cuadra; distingue 60 total de 58 válidos. |
| Distribución y visualización | Orden incorrecto o pierde categorías. | Visualiza pero omite ausentes o niveles. | Barras claras; ordinal ordenada; interpretación correcta. |
| Conclusión y límites | Expresa una media engañosa como verdad. | Conclusión cierta pero sin soporte suficiente. | Dos insights basados en n, distribución y limitación. |

**Interpretación:** 0–16 puntos. Los valores 1 y 3 se emplean para evidencias parciales entre descriptores. Para una consolidación satisfactoria, proponer al menos 12 puntos y no obtener 0 en los criterios de escala o denominador.

### Ticket de salida (5 min)

1. ¿Por qué la variable `metodo_pago` no admite una media útil?
2. ¿Qué pasa con el 43,3% de Bizum si excluimos los dos ausentes?
3. ¿Por qué Alfa y Beta pueden tener el mismo promedio numérico y una distribución distinta?

## 9. Dificultades previstas y respuestas docentes

| Dificultad | Intervención |
|---|---|
| Python devuelve números pero la variable es nominal. | Repetir que representación técnica ≠ escala estadística. |
| `value_counts()` ordena por frecuencia en una ordinal. | Reordenar explícitamente con `.reindex([1,2,3,4,5])`. |
| Los porcentajes no suman 100 por redondeo. | Verificar primero frecuencias enteras; admitir desviación mínima de redondeo. |
| Usan `.mean()` para resumir satisfacciones. | Recuperar el contraejemplo Alfa/Beta y mostrar distribuciones completas. |
| Interpretan `Q3-Q1=1` como una magnitud medida. | Volver a los nombres de las categorías y explicar dependencia de códigos. |
| Tratan un ausente como insatisfecho. | Distinguir falta de información de una respuesta explícita de nivel 1. |

## 10. Criterios de calidad del material y siguiente unidad

- Todos los ejemplos son **datos sintéticos** y no describen pacientes o clientes reales.
- Los ejemplos de triaje son exclusivamente para **escala de medida**, no para orientar decisiones clínicas.
- Se mantienen los conceptos de la fuente (nominal, ordinal, frecuencias, moda, mediana, cuartiles, debate sobre medias y polarización).
- Se acota la ambigüedad de su IQR: el recorrido intercuartílico en **categorías** no debe interpretarse automáticamente como diferencia métrica de códigos.
- Para un ítem Likert aislado, el nivel de medida requiere cautela; en estadística aplicada existen usos justificados de medias y escalas compuestas, que se estudiarán en unidades posteriores.
- **Continuidad:** ST2-B introducirá cuantitativas (intervalo y razón), medidas numéricas de centro/variación y gráficos compatibles, completando el primer EDA.
