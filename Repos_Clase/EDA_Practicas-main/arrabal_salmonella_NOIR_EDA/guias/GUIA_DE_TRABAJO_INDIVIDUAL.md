# Guía operativa de la práctica — alumnado

## Objetivo del análisis
Realizar una auditoría y un EDA descriptivo de un caso real, no entrenar un modelo predictivo. Tu cliente simulado es un responsable de calidad alimentaria que necesita **priorizar investigaciones**, no recibir conclusiones causales sin evidencias.

## Secuencia de trabajo y entregables

| Etapa | Qué hacer individualmente | Evidencia para evaluar | Commit recomendado |
|---|---|---|---|
| 0. Inspección | Leer CSV, comprobar granularidad y `set` | Unidad de observación y conjuntos explicados | `etapa-0-carga` |
| 1. NOIR | Clasificar siete campos; incluir ejemplo artificial de intervalo | Tabla NOIR, validación de lo que NO se puede promediar | `etapa-1-noir` |
| 2. Calidad | Duplicados y valores nulos por columna y grupo | Tabla de calidad con interpretación | `etapa-2-calidad` |
| 3. Univariante | Media/mediana/moda/dispersion de edad; frecuencia nominal | Diferencia entre centros, límites de outliers | `etapa-3-univariante` |
| 4. Bivariante | Comparar consumos entre casos y controles | Tablas de conteos y porcentajes **con denominadores** | `etapa-4-bivariante` |
| 5. Confusión | Leer IC 95 % real y paradoja ficticia | Hipótesis de confusión y límites | `etapa-5-confusion` |
| 6. Comunicación | Informe ejecutivo de 250–350 palabras | 2 hallazgos, 2 límites, 1 decisión prudente | `etapa-6-informe` |

## Antes de interpretar un resultado: cuatro preguntas de control
1. ¿La variable es nominal, ordinal, intervalo o razón?
2. ¿El denominador incluye datos desconocidos que no debería incluir?
3. ¿Estoy comparando personas seleccionadas como casos y controles o una población completa?
4. ¿Mi conclusión describe una asociación o está atribuyendo una causa sin evidencia?

## Estructura mínima del informe
**Contexto → Fuente → Calidad → Resultados → Interpretación → Límites → Próximo paso.** No basta copiar salidas de Pandas: redacta con sujetos, unidades y porcentajes.

## Casos especiales
- **No confundir `isna()` y `==0`:** ausencia de respuesta no equivale a «No».
- **No media de categorías codificadas:** `sex` y `set` son nominales, aunque estén en columnas numéricas.
- **El intervalo de confianza no verifica la causalidad:** expresa incertidumbre de una estimación bajo supuestos; la figura real ignora el emparejamiento.
- **Ningún extremo se elimina por defecto:** decidir tras una comprobación de calidad razonable.
- **No llamar riesgo al porcentaje de casos del CSV:** los casos y controles han sido seleccionados por diseño.

## Entrega
`notebooks/01_EDA_salmonella_ALUMNADO.ipynb` ejecutado, con código y comentarios interpretativos; historial de commits de Git y **mini-informe en el mismo notebook**. No hace falta subir archivos adicionales salvo instrucciones del profesorado.
