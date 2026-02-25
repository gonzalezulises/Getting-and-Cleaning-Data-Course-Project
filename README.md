# Getting and Cleaning Data - Course Project

## Descripción
Este repositorio contiene el script y la documentación para el proyecto final del curso "Getting and Cleaning Data". El objetivo es crear un dataset limpio y ordenado a partir de los datos del acelerómetro del Samsung Galaxy S.

## Archivos incluidos
- `run_analysis.R`: Script principal que realiza el análisis
- `CodeBook.md`: Descripción de variables y transformaciones
- `README.md`: Este archivo
- `tidy_data.txt`: Dataset final limpio (generado por el script)
- `tidy_data.csv`: Versión CSV del dataset final (opcional)

## Requisitos
- R (>= 3.5)
- Paquetes: dplyr, tidyr

## Cómo ejecutar
1. Clonar este repositorio
2. Abrir R en el directorio del proyecto
3. Ejecutar: `source("run_analysis.R")`

El script automáticamente:
- Descarga los datos si no existen
- Realiza todas las transformaciones necesarias
- Genera los archivos de salida

## Proceso de análisis
El script `run_analysis.R` realiza los siguientes pasos:

1. **Descarga y preparación**: Descarga y descomprime el dataset
2. **Merge**: Combina datos de entrenamiento y prueba
3. **Selección**: Extrae solo mediciones de media y desviación estándar
4. **Actividades**: Asigna nombres descriptivos a las actividades
5. **Nombres**: Limpia y expande los nombres de variables
6. **Resumen**: Calcula promedios por actividad y sujeto

## Resultado
El archivo `tidy_data.txt` contiene 180 filas (30 sujetos × 6 actividades) y 68 columnas, con el promedio de cada medición para cada combinación sujeto-actividad.
