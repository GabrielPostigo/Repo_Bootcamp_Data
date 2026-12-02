# Glosario ST2-B
| Término | Interpretación |
|---|---|
| Intervalo | Distancias métricas; origen convencional, como Celsius |
| Razón | Distancias métricas y cero natural, como duración |
| Discreta | Valores separados, normalmente conteos |
| Continua | Magnitudes sobre un continuo aunque se registren redondeadas |
| Media | Centro de equilibrio; conserva el total y minimiza el error cuadrático |
| Mediana | Centro de los datos por posición ordenada |
| Moda | Valor de máxima frecuencia; puede haber empates |
| Percentil | Umbral de posición, sujeto al método y empates |
| Cuartiles | P25, P50 y P75 |
| Rango | Máximo menos mínimo; amplitud total |
| IQR | Q3 menos Q1; amplitud del intervalo central |
| Varianza descriptiva | Promedio de desviaciones cuadráticas respecto a la media (n) |
| Varianza muestral corregida | Suma de cuadrados dividida entre n−1, para estimación |
| Desviación típica | Raíz de la varianza; escala de dispersión en unidades originales |
| CV | 100 × desviación típica / media; dispersión relativa en razón con media positiva no cercana a cero |
| MSE | Error cuadrático medio de una aproximación |
| RMSE | Raíz del error cuadrático medio; unidades originales |
| Ausente | Valor no observado; no equivale a cero |
| Outlier | Observación inusualmente alejada, que debe investigarse |
| Asimetría | Desequilibrio y dirección de la cola |
| Curtosis | Comportamiento de desviaciones extremas y peso de colas; ampliación |
| Histograma | Distribución de frecuencias por intervalos contiguos |
| Boxplot | Cuartiles, mediana, bigotes y puntos potencialmente atípicos |

**Convenciones:** percentiles lineales de Pandas; `var()` y `std()` muestrales por defecto (`ddof=1`); `ddof=0` para describir exactamente el MSE del centro. No hay un umbral universal de CV alto. Un boxplot no demuestra que sus atípicos sean errores.
