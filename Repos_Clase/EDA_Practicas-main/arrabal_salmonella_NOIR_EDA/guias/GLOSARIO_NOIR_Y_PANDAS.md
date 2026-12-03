# Glosario funcional — NOIR, EDA, Pandas y análisis de negocio

## Estadística y dato

| Concepto | Explicación sencilla | Qué debes recordar |
|---|---|---|
| Unidad de observación | Qué describe cada fila | Aquí una persona entrevistada |
| Granularidad | Nivel de detalle de una tabla | No sumar participantes como si fuesen compras |
| Variable nominal | Categorías no ordenadas | `case`, `sex`, `id`, `plant7` |
| Variable ordinal | Categorías ordenadas | Tramos de edad **creados**, sin asumir distancias equivalentes |
| Variable de intervalo | Las diferencias tienen sentido; cero arbitrario | Celsius o año calendario: **solo ejemplos didácticos**, no columnas reales |
| Variable de razón | Cero significativo; proporciones comparables | `age` en años |
| Tendencia central | Valor que resume el centro de una distribución | Elegir según escala y asimetría |
| Media | Suma de valores dividida por n válido | Sensible a extremos |
| Mediana | Valor central de los datos ordenados | Robusta a extremos |
| Moda | Valor/categoría más frecuente | También sirve para nominales |
| Cuartiles Q1/Q3 | Valores que delimitan el 25 %/75 % | Dependen de datos observados |
| IQR | Rango intercuartílico, Q3−Q1 | Dispersión de la mitad central |
| Desviación típica | Dispersión de valores alrededor de la media | Se mide en la misma unidad |
| Dato nulo (`NaN`) | Dato no disponible | NO equivale a 0 |
| Tabla cruzada | Frecuencia por combinación de dos categorías | Aclara fila, columna y denominador |
| Proporción | Parte de un conjunto / total válido | Debe indicarse cuál es el conjunto |
| Sesgo de selección | Muestra no representativa por cómo se selecciona | En caso/control no inferir incidencia |
| Emparejamiento | Casos y controles se seleccionan comparables en atributos | Aquí por edad, sexo y residencia |
| Asociación | Dos características varían juntas | No equivale a causa |
| Confusora | Tercera variable asociada con exposición y resultado que distorsiona su relación | No demostrar solo con un gráfico |
| Modificación de efecto | Relación exposición-resultado con magnitudes distintas por estrato | No equivale automáticamente a confusión |
| OR (odds ratio) | Cociente de odds entre grupos | OR=1 es referencia; NO es riesgo relativo |
| IC 95 % | Intervalo de valores compatibles con los datos bajo el método de cálculo | Más amplio suele significar mayor incertidumbre |
| Paradoja de Simpson | Tendencia agregada distinta o invertida al separar grupos | Figura 2 es inventada |
| EDA | Análisis exploratorio: estructura, calidad, distribuciones, relaciones, comunicación | No implica inferencia causal |
| KPI | Indicador que ayuda a decidir | Ej.: porcentaje de respuestas válidas, cobertura de trazabilidad |

## Funciones Pandas / NumPy que se practican

| Método | Uso recomendado | Ejemplo ejecutable con `df` cargado |
|---|---|---|
| `pd.read_csv()` | Leer CSV | `df = pd.read_csv(ruta_csv)` |
| `df.head()` | Primeras filas | `df.head(5)` |
| `df.shape` | (n filas, n columnas) | `df.shape` |
| `df.columns.tolist()` | Ver campos disponibles | `df.columns.tolist()` |
| `df.info()` | Esquema y recuento no nulos | `df.info()` |
| `df.describe()` | Resumen numérico | `df[["age"]].describe()` |
| `df["col"]` | Seleccionar columna | `df["age"]` |
| `df[["a","b"]]` | Seleccionar varias | `df[["age","case"]]` |
| `.loc[condicion]` | Filtrar filas | `df.loc[df["case"] == 1]` |
| `.copy()` | Trabajar sin alterar original | `df_casos = df.loc[df["case"] == 1].copy()` |
| `.nunique()` | Cantidad de valores distintos | `df["set"].nunique()` |
| `.value_counts()` | Frecuencias nominales | `df["sex"].value_counts()` |
| `.value_counts(normalize=True)` | Proporciones sobre respuestas válidas | `df["case"].value_counts(normalize=True)` |
| `.isna()` | Identificar ausencias | `df["age"].isna()` |
| `.notna()` | Identificar dato conocido | `df["age"].notna()` |
| `.isna().sum()` | Contar ausencias | `df["age"].isna().sum()` |
| `.isna().mean()` | Proporción de ausencias | `df["age"].isna().mean()` |
| `.dropna()` | Eliminar ausentes **para un cálculo** | `df["age"].dropna()` |
| `.duplicated()` | Filas repetidas | `df["id"].duplicated().sum()` |
| `.mean()` | Media numérica / proporción de indicador 0–1 | `df["age"].mean()` |
| `.median()` | Mediana de numérica | `df["age"].median()` |
| `.mode()` | Moda | `df["age"].mode()` |
| `.std()` | Desviación típica muestral | `df["age"].std()` |
| `.quantile()` | Percentiles | `df["age"].quantile(.75)` |
| `.agg()` | Varias funciones a la vez | `df.groupby("case")["age"].agg(["count","median"])` |
| `.groupby()` | Comparar grupos | `df.groupby("case")["plant7"].mean()` |
| `.sort_values()` | Ordenar filas o series | `df["age"].sort_values()` |
| `.round()` | Redondear resultado | `df[["age"]].describe().round(2)` o `round(df["age"].mean(), 2)` |
| `pd.crosstab()` | Tabla cruzada y porcentajes | `pd.crosstab(df["case"],df["plant7"],normalize="index")` |
| `pd.cut()` | Crear tramos ordenados | `pd.cut(df["age"],[-0.1,17,34,120],labels=["0-17","18-34","35+"])` |
| `Series.map()` | Reetiquetar códigos | `df["sex"].map({1:"Hombre",2:"Mujer"})` |
| `Series.isin()` | Comprobar pertenencia | `df["case"].isin([0,1]).all()` |
| `np.nan` | Valor faltante explícito | `np.nan` |
| `display()` | Mostrar tabla formateada en Jupyter | `display(df.head())` |
| `Image(filename=...)` | Mostrar PNG local sin programar gráficos | `display(Image(filename=str(ruta_figura)))` |

## Guion de interpretación: del número a negocio

- **Hecho:** «Entre respuestas conocidas, 29 de 39 casos (74,4 %) están vinculados a planta 7, frente a 33 de 84 controles (39,3 %)».
- **Posible lectura:** «Merece priorizar una revisión de trazabilidad».
- **Limitación:** «No prueba que la planta sea el origen; hay selección de casos/controles, datos ausentes y emparejamiento».
- **Siguiente paso:** «Verificar cadena de suministro, definición de exposición y coherencia de cuestionarios; estudio epidemiológico específico».

**No confundir:** tasa de infección poblacional ≠ porcentaje de casos dentro de una muestra diseñada para incluir casos.
