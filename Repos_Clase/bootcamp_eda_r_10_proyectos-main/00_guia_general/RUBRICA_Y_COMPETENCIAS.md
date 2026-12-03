# Competencias, evaluación y criterio de calidad

## Resultado de aprendizaje

Al terminar un proyecto, el alumnado deberá poder construir y defender un EDA **univariante** sobre datos reales, con las decisiones analíticas explícitas y sin confundir datos, gráficos e inferencias causales.

## Rúbrica (100 puntos)

| Dimensión | Puntos | Qué se evalúa |
|---|---:|---|
| Comprensión del problema y granularidad | 15 | Pregunta, destinatario, unidad de observación y limitación del dataset |
| Clasificación NOIR | 20 | Justificación por significado y elección coherente de tratamiento |
| Calidad y análisis univariante | 25 | Ausencias, métricas centrales y de dispersión, interpretación y validaciones |
| Gráficos | 20 | Elección adecuada, unidades, títulos, lectura y correspondencia con los datos |
| Conclusiones de negocio | 15 | Hallazgos apoyados por evidencia, limitaciones y recomendación prudente |
| Reproducibilidad y Git | 5 | Notebook organizado, informe y commits progresivos |
| **Total** | **100** | |

## Checklist de evaluación docente

- [ ] ¿Identifica de manera correcta la unidad observacional?
- [ ] ¿La clasificación NOIR está justificada, incluso en variables numéricas codificadas?
- [ ] ¿Se distinguen faltantes de ceros válidos y de observaciones excepcionales?
- [ ] ¿Se interpreta el centro junto a la dispersión?
- [ ] ¿Hay lectura crítica de histogramas, barras y cajas?
- [ ] ¿Los gráficos y los textos se refieren al mismo denominador?
- [ ] ¿La recomendación está sustentada y se enumeran limitaciones?
- [ ] ¿Se observan varios commits y un informe final coherente?

## Alcance del módulo

No se exige A/B testing, regresión, contraste de hipótesis, modelos multivariantes ni inferencia causal. La línea temporal se emplea solo como representación exploratoria de una variable por periodo, no como pronóstico.

## Concepto disparador para unidades posteriores

Una media global puede cambiar cuando cambia la composición de los registros (por ejemplo, territorios, años o modelos). El alumnado debe **formular la duda**, pero no se exige resolver un análisis bivariante o una variable confusora en este módulo.
