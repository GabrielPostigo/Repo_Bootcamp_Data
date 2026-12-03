# Entrega, control de versiones y flujo de trabajo

## Condiciones

Cada proyecto está preparado para trabajo individual en VS Code, Jupyter o Google Colab. No se requiere R ni conexión a Internet para abrir el CSV local.

## Milestones recomendados para commits

1. `inicio: objetivo y checklist`
2. `eda: revisión de estructura y calidad`
3. `eda: clasificación NOIR`
4. `eda: resúmenes univariantes`
5. `eda: visualizaciones y lectura`
6. `entrega: hallazgos y limitaciones`

No se proporciona código para resolver los ejercicios. Cada commit debería reflejar trabajo verificable del alumno.

## Publicar este material desde Windows / Git Bash

Si extraes el ZIP, entra a la carpeta raíz, donde ya existe `.git`. Verifica su estado y publica en un repositorio remoto que hayas creado en GitHub desde la web. Un ejemplo de vinculación es:

```bash
git status
git remote add origin https://github.com/TU_USUARIO/TU_REPOSITORIO.git
git push -u origin main
```

La URL es ilustrativa: reemplázala por la de tu repositorio real. **La carpeta no se ha publicado automáticamente en GitHub.**

## Organización de una entrega de alumno

El alumno puede trabajar en una rama propia o en una copia del repositorio. La entrega mínima es el notebook del proyecto, el informe relleno y el historial de cambios. Evita mezclar soluciones individuales con los enunciados del repositorio general del docente.
