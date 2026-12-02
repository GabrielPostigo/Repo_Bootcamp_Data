# ST2-B · Radiografía de una variable cuantitativa
**Bootcamp Data Analyst · Arrabal-AID / Somos F5**

Continuación de **ST1** (variables y escalas) y **ST2-A** (nominal/ordinal). El objetivo es interpretar centro, posición, dispersión, forma y valores extremos en escalas de intervalo y razón, antes del análisis bivariante y del laboratorio EDA multivariante.

## Ruta de mañana (miércoles 2 de diciembre de 2026)
| Actividad | Duración | Archivo | Modalidad |
|---|---:|---|---|
| Presentación ST2-B | 90 min | Presentación del docente | Aula |
| 01–06: acompañamiento guiado | 45 min | [01_acompanamiento_guiado.ipynb](notebooks/01_acompanamiento_guiado.ipynb) | Clase y parejas |
| 07: ficha univariante | 20 min | [02_laboratorio_equipos.ipynb](notebooks/02_laboratorio_equipos.ipynb) | Cinco equipos |
| 08: consolidación | 25 min | [03_consolidacion_individual.ipynb](notebooks/03_consolidacion_individual.ipynb) | Individual |

Total: 90 min de teoría dialogada + 90 min de laboratorio. El trabajo individual puede terminarse durante el resto de la jornada si un equipo necesita más apoyo.

## Cómo empezar
**Google Colab:** abre https://colab.research.google.com/ y usa Archivo → Subir notebook, o la pestaña GitHub tras publicar el repositorio. Ejecuta cada notebook de arriba abajo. Los datos se generan dentro del notebook; no necesitas subir el CSV ni modificar rutas.

**Jupyter / VS Code:** utiliza un entorno Python que ya tenga Pandas, NumPy y Matplotlib. Si falta alguna dependencia, desde la raíz del proyecto ejecuta:

```bash
python -m pip install -r requirements.txt
python -m jupyter notebook
```

En VS Code también puedes abrir directamente los `.ipynb` y seleccionar el kernel Python de tu entorno. No instaléis un Python diferente si el actual ya funciona.

## Qué entregar
Completa las respuestas conceptuales en el notebook 01. Por equipo: ficha de la variable asignada y una visualización en el notebook 02. Individualmente: notebook 03 ejecutado, con respuestas y conclusiones. No publiquéis datos personales reales: todo el material es sintético.

## Datos y continuidad
La tienda conserva los 11 clientes de ST2-A en método de pago y satisfacción; se incorporan tiempos, importes, incidencias, tipo de envío y temperatura. Los 60 registros del laboratorio son reproducibles (`seed=20261202`). El archivo [data/tienda_ST2B_60.csv](data/tienda_ST2B_60.csv) es una exportación opcional del mismo DataFrame generado en el notebook 02, pensada para el próximo laboratorio multivariante; no es necesario cargarlo ahora.

[Diccionario del dato](docs/diccionario.md) · [Glosario](docs/glosario.md)

## Checklist
- Diferenciar códigos y magnitudes. Declarar escala y unidad.
- Distinguir cero y dato ausente. Conservar n total y n válido.
- Interpretar media, mediana, moda, percentiles, IQR, varianza, desviación típica y CV.
- Inspeccionar gráficos. Investigar extremos, no borrarlos automáticamente.
- Comunicar evidencia y limitación. Proponer una pregunta bivariante.

## Publicación del repositorio (docente)
Este proyecto se entrega como repositorio Git local, con un commit inicial y sin remoto. Descomprime, abre GitHub Desktop → File → Add local repository, selecciona `ST2B_practicas` y pulsa Publish repository. Elige el propietario, nombre y visibilidad según el curso. No se incluyen las soluciones docentes.
