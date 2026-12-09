# Challenge 01 — Del EDA univariante al bivariante
**Bootcamp Data Analyst · Arrabal / Somos F5 · 60 minutos · Nivel inicial/intermedio**

## Contexto de negocio
Un vivero quiere decidir si una ficha descriptiva general basta para describir su catálogo de flores o si conviene elaborar fichas por especie. El EDA univariante ya realizado es el punto de partida.

## Pregunta directora
¿Podría la especie explicar las agrupaciones que observamos en la relación entre longitud y anchura de los pétalos?

## Cómo trabajar
1. Completa el [checklist](CHECKLIST.md).
2. Abre `challenge.ipynb` en VS Code o Jupyter y selecciona tu entorno Python. Ejecuta desde la raíz del repositorio. En Colab, sube el notebook y el CSV en una carpeta `datos` dentro del directorio de trabajo.
3. Sigue el ejemplo docente (15 min) y desarrolla individualmente las cinco etapas del reto (45 min).
4. Consulta [las pistas](PISTAS.md) solo cuando te bloquees; abre un nivel cada vez.
5. Completa [el informe](INFORME.md) y registra avances mediante commits progresivos.

## Archivos
- `challenge.ipynb`: ejemplo resuelto y reto sin resolver.
- `CHECKLIST.md`: preparación y revisión final.
- `PISTAS.md`: tres niveles por etapa, sin código de solución ni nombres de métodos adicionales.
- `INFORME.md`: plantilla de entrega.
- `datos/datos.csv`: copia local de iris, idéntica a la utilizada en el proyecto anterior.
- `requirements.txt`: pandas y matplotlib.

## Dataset
Fuente de referencia: [datasets::iris (R)](https://vincentarelbundock.github.io/Rdatasets/doc/datasets/iris.html) · [CSV externo](https://vincentarelbundock.github.io/Rdatasets/csv/datasets/iris.csv). La copia local procede de scikit-learn, con nombres de columnas y etiquetas adaptados al formato de R, como en el proyecto anterior. Usa el CSV local para reproducibilidad.

## Evaluación
| Competencia | Peso |
|---|---:|
| Comprensión de negocio | 10% |
| NOIR | 10% |
| Manipulación de datos | 20% |
| Gráfico | 20% |
| Interpretación | 25% |
| Recomendación | 15% |

No se exige correlación, regresión ni inferencia estadística. El gráfico segmentado incorpora una tercera variable: es una introducción al análisis multivariante descriptivo, no una prueba causal.
