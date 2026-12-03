# ARRABAL · Somos F5 — ST2: Salmonella | NOIR, tendencia central y EDA

**Modalidad:** individual | **Nivel:** principiante | **Tiempo:** 3–4 horas | **Python:** Pandas + NumPy.

## Misión
Trabajas como analista junior en una unidad de control de calidad alimentaria. Dispones de datos reales de una investigación de brote y necesitas describirlos, identificar señales que merezcan revisión y comunicar límites. **No se pide demostrar qué alimento causó la infección.**

## Qué contiene el repositorio

```text
.
├── README.md
├── requirements.txt
├── .gitignore
├── datos/
│   ├── S_typh_original.csv             # Extracción exacta del objeto R Epi::S.typh
│   └── S.typh.rda                      # Archivo de datos original de R
├── notebooks/
│   └── 01_EDA_salmonella_ALUMNADO.ipynb
├── figuras/
│   ├── 01_edad_IC95_planta7.png        # Datos reales, intervalos precalculados
│   └── 02_simpson_ejemplo_FICTICIO.png # SOLO simulación didáctica
├── guias/
│   ├── GUIA_DE_TRABAJO_INDIVIDUAL.md
│   ├── GLOSARIO_NOIR_Y_PANDAS.md
│   ├── DICCIONARIO_DE_DATOS.md
│   └── ORIGEN_Y_LIMITACIONES.md
└── scripts/
    └── comprobar_dataset.py
```

## Inicio rápido: VS Code o Jupyter local

1. Descomprime o clona el repositorio y abre **esa carpeta completa**, no solo el `.ipynb`.
2. En la terminal integrada de VS Code, ejecuta:

   ```bash
   python -m pip install -r requirements.txt
   ```

3. Instala/activa las extensiones oficiales **Python** y **Jupyter** de VS Code si aún no están disponibles.
4. Abre `notebooks/01_EDA_salmonella_ALUMNADO.ipynb`, selecciona el intérprete Python y ejecuta la primera celda.
5. Completa los retos `# TU TURNO` y añade tus respuestas explicativas como celdas **Markdown**.

**Alternativa Colab:** sube la carpeta a Google Drive para mantener rutas, o carga el notebook y sitúa los directorios `datos/` y `figuras/` donde las rutas relativas funcionen. En Colab con archivos sueltos no bastará con subir únicamente el notebook; hay que proporcionar también el CSV y PNG.

**No es necesario instalar R ni Matplotlib.** El CSV está incluido y los dos gráficos finales también.

## Criterios de éxito
- Diferenciar escala NOIR y tipo de dato (`dtype`).
- Elegir media, mediana o moda según la variable y explicar las diferencias.
- Auditar valores ausentes antes de calcular porcentajes; declarar denominadores.
- Presentar un EDA descriptivo desde el dato crudo hasta hallazgos bivariantes.
- Explicar por qué comparar un total sin estratificar puede ser engañoso, y por qué una asociación no prueba causalidad.
- Realizar trabajo individual, mantener un historial de Git y cerrar con un informe.

## Propuesta de trabajo individual con Git

Si tienes un enlace a GitHub, clona el proyecto desde GitHub Desktop o desde terminal:

```bash
git clone URL_DEL_REPOSITORIO
cd NOMBRE_DEL_REPOSITORIO
```

Si partes del ZIP y quieres iniciar un repositorio nuevo:

```bash
git init
git branch -M main
git add .
git commit -m "Inicio de practica ST2 - salmonella"
```

Al finalizar **cada etapa**:

```bash
git status
git add notebooks/01_EDA_salmonella_ALUMNADO.ipynb
git commit -m "ST2: etapa 1 - clasificacion NOIR"
```

Al publicar en tu propio GitHub: crea un repositorio vacío, añade el remoto que GitHub te muestre y haz `git push -u origin main`. **Nunca publiques soluciones docentes.**

Definición de fuente de datos: https://rdrr.io/rforge/Epi/man/S.typh.html

## Procedencia y advertencia metodológica

Datos reales: `S.typh` del paquete R `Epi` (brote *Salmonella Typhimurium*, 1996, Fionia/Dinamarca). Estudio retrospectivo de casos y controles **emparejados** por edad, sexo y residencia. Los controles fueron seleccionados; **47 casos y 89 controles entre 136 participantes no indican incidencia poblacional**. El campo `plant7` es una asociación de trazabilidad con una planta de procesado, no una confirmación microbiológica de origen.

Fuentes y forma de extracción en [`guias/ORIGEN_Y_LIMITACIONES.md`](guias/ORIGEN_Y_LIMITACIONES.md).