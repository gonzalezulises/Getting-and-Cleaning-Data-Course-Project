# run_analysis.R
# Getting and Cleaning Data Course Project
# Este script realiza las siguientes operaciones:
# 1. Merges the training and the test sets to create one data set.
# 2. Extracts only the measurements on the mean and standard deviation for each measurement.
# 3. Uses descriptive activity names to name the activities in the data set.
# 4. Appropriately labels the data set with descriptive variable names.
# 5. Creates a second, independent tidy data set with the average of each variable
#    for each activity and each subject.

# Cargar librerías necesarias
library(dplyr)
library(tidyr)

# Verificar y crear directorio de datos si no existe
if(!file.exists("./data")) {
  dir.create("./data")
}

# Descargar y descomprimir los datos (si no existen)
fileUrl <- "https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip"
zipFile <- "./data/UCI_HAR_Dataset.zip"

if(!file.exists(zipFile)) {
  download.file(fileUrl, destfile = zipFile, method = "curl")
  unzip(zipFile, exdir = "./data")
}

# Establecer ruta de los datos
path_rf <- file.path("./data", "UCI HAR Dataset")

# ----------------------------------------------------------------------------
# PASO 1: Merges the training and the test sets to create one data set.
# ----------------------------------------------------------------------------

# Leer datos de entrenamiento
x_train <- read.table(file.path(path_rf, "train", "X_train.txt"))
y_train <- read.table(file.path(path_rf, "train", "y_train.txt"))
subject_train <- read.table(file.path(path_rf, "train", "subject_train.txt"))

# Leer datos de prueba
x_test <- read.table(file.path(path_rf, "test", "X_test.txt"))
y_test <- read.table(file.path(path_rf, "test", "y_test.txt"))
subject_test <- read.table(file.path(path_rf, "test", "subject_test.txt"))

# Leer nombres de características y actividades
features <- read.table(file.path(path_rf, "features.txt"), as.is = TRUE)
activities <- read.table(file.path(path_rf, "activity_labels.txt"))
colnames(activities) <- c("activityId", "activityName")

# Combinar entrenamiento y prueba
x_data <- rbind(x_train, x_test)
y_data <- rbind(y_train, y_test)
subject_data <- rbind(subject_train, subject_test)

# Asignar nombres a las columnas
colnames(x_data) <- features[, 2]
colnames(y_data) <- "activityId"
colnames(subject_data) <- "subject"

# Crear un dataset completo
full_data <- cbind(subject_data, y_data, x_data)

# ----------------------------------------------------------------------------
# PASO 2: Extracts only the measurements on the mean and standard deviation
#         for each measurement.
# ----------------------------------------------------------------------------

# Encontrar columnas con mean() o std() en el nombre
mean_std_cols <- grepl("subject|activityId|mean\\(\\)|std\\(\\)", colnames(full_data))

# Subset de datos con solo mean y std
data_mean_std <- full_data[, mean_std_cols]

# ----------------------------------------------------------------------------
# PASO 3: Uses descriptive activity names to name the activities in the data set
# ----------------------------------------------------------------------------

# Reemplazar activityId con nombres descriptivos
data_mean_std <- merge(data_mean_std, activities, by = "activityId")
# Mover activityName al frente y eliminar activityId
data_mean_std <- data_mean_std %>%
  select(subject, activityName, everything(), -activityId)

# ----------------------------------------------------------------------------
# PASO 4: Appropriately labels the data set with descriptive variable names.
# ----------------------------------------------------------------------------

# Obtener nombres actuales
names_data <- names(data_mean_std)

# Limpiar y hacer más descriptivos los nombres
names_data <- gsub("^t", "time", names_data)
names_data <- gsub("^f", "frequency", names_data)
names_data <- gsub("Acc", "Accelerometer", names_data)
names_data <- gsub("Gyro", "Gyroscope", names_data)
names_data <- gsub("Mag", "Magnitude", names_data)
names_data <- gsub("BodyBody", "Body", names_data)
names_data <- gsub("-mean\\(\\)", "Mean", names_data)
names_data <- gsub("-std\\(\\)", "StdDev", names_data)
names_data <- gsub("-", "", names_data)
names_data <- gsub("\\(", "", names_data)
names_data <- gsub("\\)", "", names_data)

# Asignar nombres limpios
names(data_mean_std) <- names_data

# ----------------------------------------------------------------------------
# PASO 5: Creates a second, independent tidy data set with the average of
#         each variable for each activity and each subject.
# ----------------------------------------------------------------------------

# Calcular promedios por actividad y sujeto
tidy_data <- data_mean_std %>%
  group_by(subject, activityName) %>%
  summarise(across(everything(), mean, na.rm = TRUE))

# Guardar el tidy dataset
write.table(tidy_data, "tidy_data.txt", row.names = FALSE)

# También guardar en formato CSV para fácil visualización
write.csv(tidy_data, "tidy_data.csv", row.names = FALSE)

# Mensaje de éxito
cat("Análisis completado. Archivos generados:\n")
cat("- tidy_data.txt (formato requerido)\n")
cat("- tidy_data.csv (formato para visualización)\n")
cat("\nDimensiones del tidy dataset:", dim(tidy_data), "\n")

# Mostrar las primeras filas
head(tidy_data)
