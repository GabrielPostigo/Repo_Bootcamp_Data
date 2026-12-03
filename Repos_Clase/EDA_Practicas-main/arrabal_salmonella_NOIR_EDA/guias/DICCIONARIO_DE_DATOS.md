# Diccionario de datos — R `Epi::S.typh`

**Fuente:** estudio caso-control emparejado (1996, Dinamarca), 136 observaciones, 15 columnas. **Todas** las columnas originales se conservan en el CSV. `tramo_edad` es una columna creada durante la práctica, no de la fuente.

| Columna original | Significado | Tipo práctico / NOIR |
|---|---|---|
| `id` | Identificador de la persona | Nominal (aunque numérico) |
| `set` | Código de conjunto emparejado caso/control | Nominal |
| `case` | 1=caso, 0=control | Nominal binaria |
| `age` | Edad en años; puede faltar | Razón |
| `sex` | 1=hombre, 2=mujer, según diccionario original | Nominal binaria |
| `abroad` | Viajó al extranjero en las últimas dos semanas: 1=sí, 0=no | Nominal binaria |
| `beef` | Declaró comer ternera/vacuno en las últimas dos semanas: 1=sí, 0=no | Nominal binaria |
| `pork` | Declaró comer cerdo en las últimas dos semanas | Nominal binaria |
| `veal` | Declaró comer carne de ternera joven en las últimas dos semanas | Nominal binaria |
| `poultry` | Declaró comer aves en las últimas dos semanas | Nominal binaria |
| `liverp` | Declaró comer paté de hígado en las últimas dos semanas | Nominal binaria |
| `veg` | Declaró comer verduras en las últimas dos semanas | Nominal binaria |
| `fruit` | Declaró comer fruta en las últimas dos semanas | Nominal binaria |
| `egg` | Declaró comer huevos en las últimas dos semanas | Nominal binaria |
| `plant7` | Vinculación de compras a carne de planta de procesado n.º 7 | Nominal binaria |

**Ausencias:** los vacíos en CSV corresponden a `NA` en R. Nunca recodificar ausencias a 0 sin respaldo. **Advertencia:** `plant7` identifica conexión de trazabilidad a planta 7 por el establecimiento donde se compró carne, no una exposición microbiológica confirmada.

## Derivadas creadas en notebook
- `tramo_edad`: ordinal creada con cortes 0–17, 18–34, 35+ años (cortes **pedagógicos**, no clínicos). Ausencia de edad → ausencia de tramo.
- `ejemplo_intervalo`: tabla artificial con año y Celsius, **separada** del CSV del brote.
