dir.create("raw_data")
dir.create("clean_data")
dir.create("scripts")
dir.create("Tasks")
dir.create("Plots")


patient_data <- read.csv(file.choose())
View(patient_data)
str(patient_data)

# Convert 'gender' column to factor

patient_data$gender_fac <- as.factor(patient_data$gender)
str(patient_data)

patient_data$gender_fac <- NULL

# Convert 'gender' column to factor
patient_data$gender_fac <- as.factor(patient_data$gender)
str(patient_data)

# Convert factor to numeric using ifelse statement (Female = 1, Male = 0)
patient_data$gender_num <- ifelse(patient_data$gender_fac == "Male", 0, 1)

class(patient_data$gender_num)

# Convert numeric gender code to factor
patient_data$gender_num <- as.factor(patient_data$gender_num)
class(patient_data$gender_num)

#################################################


# Convert 'diagnosis' column to factor
patient_data$diagnosis_fac <- as.factor(patient_data$diagnosis)
str(patient_data)

# Convert factor to numeric using ifelse statement (Cancer = 1, Normal = 0)
patient_data$diagnosis_num <- ifelse(patient_data$diagnosis_fac == "Normal", 0, 1)

class(patient_data$diagnosis_num)

# Convert numeric diagnosis code to factor
patient_data$diagnosis_num <- as.factor(patient_data$diagnosis_num)
class(patient_data$diagnosis_num)
######################################################

#################################################


# Convert 'smoker' column to factor
patient_data$smoker_fac <- as.factor(patient_data$smoker)
str(patient_data)

# Convert factor to numeric using ifelse statement (Yes = 1, No = 0)
patient_data$smoker_num <- ifelse(patient_data$smoker_fac == "No", 0, 1)

class(patient_data$smoker_num)

# Convert numeric smoker code to factor
patient_data$smoker_num <- as.factor(patient_data$smoker_num)
class(patient_data$smoker_num)
######################################################

# Save file  as CSV in clean_data folder
write.csv(patient_data, file = "clean_data/patient_info_clean.csv")







