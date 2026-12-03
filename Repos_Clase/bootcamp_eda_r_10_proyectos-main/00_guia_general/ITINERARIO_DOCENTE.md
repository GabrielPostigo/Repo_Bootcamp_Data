# Itinerario docente · 10 proyectos individuales

## Criterio de secuenciación

Los proyectos pueden asignarse simultáneamente o de forma progresiva. Los cinco primeros permiten consolidar; los últimos añaden documentación imperfecta, series, volumen o agregación. Son retos **individuales**: no hay equipos asignados ni soluciones comunes.

| Fase | Proyectos | Enfoque prioritario |
|---|---|---|
| Entrada | 01 Iris; 02 mtcars; 03 faithful | Identificación de variable, escalas, medidas de centro y lectura básica de gráficos |
| Consolidación | 04 mpg; 05 penguins; 06 msleep | Códigos, ausencias, escala temporal, sesgo y dispersión |
| Transferencia | 07 midwest; 08 economics | Unidades agregadas, porcentajes y tendencia temporal descriptiva |
| Retos finales | 09 diamonds; 10 txhousing | Ordinalidad auténtica, grandes archivos, métricas preagregadas y límites de inferencia |

## Propuesta de ejecución por proyecto

1. **Activación de contexto** (10–15 min): pregunta de negocio, lectura de fuente y checklist.
2. **Trabajo autónomo** (60–120 min): estructura, NOIR, categorías, centro y dispersión.
3. **Visualización** (30–60 min): gráficos comentados, revisión de ejes y unidades.
4. **Cierre** (20–40 min): informe ejecutivo, limitaciones y commits.

Las duraciones dependen del grado de autonomía del alumnado. No son tiempos obligatorios.

## Pistas y autonomía

Si el alumno queda bloqueado, pregunta primero cuál de las ocho etapas está intentando completar; después facilita solo la **pista 1**. La pista 2 profundiza en la tarea y la 3 permite validar la dirección. No ofrecer el nombre de una función, un método o el resultado calculado en esta versión de los retos.

## Puntos críticos para revisión

- mtcars: `am` y `vs` son códigos, no medidas físicas.
- faithful: hay redondeo en la duración de las erupciones.
- penguins: medidas incompletas y representatividad limitada.
- msleep: múltiples ausencias y estatus de conservación no plenamente ordinal.
- midwest: porcentaje por condado no es porcentaje para habitantes de toda la región; documentación incierta para algunos campos.
- economics: filas mensuales; una serie histórica no da una respuesta actual.
- diamonds: ordenar las categorías de calidad y revisar dimensiones sin tratar automáticamente valores extremos como erróneos.
- txhousing: cada registro es un área MLS-mes; medianas mensuales no son precios de transacciones individuales.

La tarea es univariante; los contrastes entre grupos pueden introducirse **después** de consolidar el módulo.
