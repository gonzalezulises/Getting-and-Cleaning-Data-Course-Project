# Code Book - Human Activity Recognition Using Smartphones Dataset

## Descripción del estudio
Los experimentos fueron realizados con 30 voluntarios de 19-48 años. Cada persona realizó seis actividades físicas mientras llevaba un smartphone Samsung Galaxy S II en la cintura. Usando su acelerómetro y giroscopio integrados, se capturaron datos de aceleración lineal y velocidad angular a una tasa constante de 50Hz.

## Dataset original
- Fuente: http://archive.ics.uci.edu/ml/datasets/Human+Activity+Recognition+Using+Smartphones
- Los datos fueron particionados aleatoriamente en dos conjuntos: entrenamiento (70%) y prueba (30%)

## Transformaciones realizadas
1. **Merge de datasets**: Combinación de conjuntos de entrenamiento y prueba
2. **Selección de variables**: Extracción solo de mediciones de media (mean) y desviación estándar (std)
3. **Nombres de actividades**: Reemplazo de IDs (1-6) por nombres descriptivos
4. **Etiquetas descriptivas**: Limpieza y expansión de nombres de variables
5. **Dataset tidy**: Creación de dataset con promedios por actividad y sujeto

## Variables en el dataset final (tidy_data.txt)

### Identificadores
- **subject**: ID del voluntario (1-30)
- **activityName**: Nombre de la actividad realizada
  - WALKING
  - WALKING_UPSTAIRS
  - WALKING_DOWNSTAIRS
  - SITTING
  - STANDING
  - LAYING

### Mediciones (promedio por sujeto/actividad)
Todas las variables son numéricas y representan el promedio de las mediciones originales.

#### Convención de nombres:
- **time**: Señal en dominio del tiempo
- **frequency**: Señal en dominio de la frecuencia (FFT)
- **Body**: Componente corporal
- **Gravity**: Componente gravitacional
- **Accelerometer**: Datos del acelerómetro
- **Gyroscope**: Datos del giroscopio
- **Jerk**: Señal de jerk (derivada temporal)
- **Magnitude**: Magnitud euclidiana
- **Mean**: Media
- **StdDev**: Desviación estándar
- **X/Y/Z**: Eje de la señal tridimensional

#### Lista completa de variables de medición:
[time|frequency]BodyAccelerometer[Mean|StdDev][X|Y|Z]
[time|frequency]BodyAccelerometerJerk[Mean|StdDev][X|Y|Z]
[time|frequency]BodyGyroscope[Mean|StdDev][X|Y|Z]
[time|frequency]BodyGyroscopeJerk[Mean|StdDev][X|Y|Z]
[time|frequency]BodyAccelerometerMagnitude[Mean|StdDev]
[time|frequency]GravityAccelerometerMagnitude[Mean|StdDev]
[time|frequency]BodyAccelerometerJerkMagnitude[Mean|StdDev]
[time|frequency]BodyGyroscopeMagnitude[Mean|StdDev]
[time|frequency]BodyGyroscopeJerkMagnitude[Mean|StdDev]
timeGravityAccelerometer[Mean|StdDev][X|Y|Z]

### Unidades de medida
- Aceleración: gravedad estándar 'g' (9.81 m/s²)
- Velocidad angular: radianes/segundo

## Resumen del dataset final
- **Número de filas**: 180 (30 sujetos × 6 actividades)
- **Número de columnas**: 68 (2 identificadores + 66 mediciones)
