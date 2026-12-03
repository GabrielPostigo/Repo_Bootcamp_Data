# Origen verificable, extracción desde R y límites de inferencia

## Fuente principal
- Paquete R: **Epi: Statistical Analysis in Epidemiology** (`S.typh`).
- Evento: *Salmonella Typhimurium*, Fionia, Dinamarca, verano/otoño de **1996**.
- Diseño: estudio de casos y controles con controles emparejados por edad, sexo y residencia.
- Referencia reportada por el paquete: Mølbak K, Hald T (1997), *Salmonella typhimurium outbreak in late summer 1996. A case-control study*, Ugeskrift for Læger, 159(36):5372–5377.
- Página oficial: https://cran.r-project.org/web/packages/Epi/index.html
- Documentación de R: https://cran.r-project.org/web/packages/Epi/refman/Epi.html (buscar `S.typh`).
- Datos binarios originales incluidos: `datos/S.typh.rda` obtenido de: https://github.com/cran/Epi/blob/master/data/S.typh.rda
- Licencia del paquete fuente: GPL-2, según su ficha de CRAN. Conservar atribución a origen.

## Reproducción de la extracción con R (opcional, solo docente)
```r
install.packages("Epi")
library(Epi)
data("S.typh")
stopifnot(nrow(S.typh) == 136, ncol(S.typh) == 15)
write.csv(S.typh, "datos/S_typh_original.csv", row.names = FALSE, na = "")
```

**En este proyecto:** se ha decodificado el objeto `.rda` y exportado a CSV conservando los 136 × 15 valores originales y los `NA`. Los enteros de algunas columnas se serializaron como numéricos (`float`) por R; Pandas infiere códigos 0/1 y nulos en consecuencia.

## Lo que se puede afirmar y lo que NO

1. La unidad de observación es una persona entrevistada; no tenemos una tabla de población en riesgo.
2. El muestreo elige casos y controles deliberadamente: `47/136` **no** es tasa de infección, riesgo, prevalencia ni incidencia poblacional.
3. Se observan 47 conjuntos emparejados (`set`); análisis causal/inferencial adecuado requeriría tener en cuenta el emparejamiento.
4. Las figuras de OR por edad aplican tablas 2×2 con IC del 95 % exactos **sin ajustar por el emparejamiento**. Son solo soporte visual para discusión y exploración, no pruebas causales.
5. Las diferencias entre tramos pueden surgir por azar, diferencias de n, sesgo, modificación de efecto u otros factores; no prueban confusión.
6. La **figura 2 es totalmente FICTICIA**, hecha para explicar la paradoja de Simpson y la idea de variable confusora. No se presenta como parte del estudio.
7. Los datos no tienen fechas individuales de síntomas; NO podemos reconstruir una curva epidémica temporal ni cronología de exposición.
8. La hipótesis de trazabilidad planta 7 requiere otras comprobaciones independientes.

## Integridad
- El archivo `.rda` se copia sin modificaciones del blob de datos del paquete R; el CSV respeta columnas originales y nulos.
- Prueba rápida: `python scripts/comprobar_dataset.py` desde la carpeta raíz.
