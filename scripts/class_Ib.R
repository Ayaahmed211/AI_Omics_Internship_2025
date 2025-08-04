# Load necessary library
library(readr)

# Read the CSV file
patient_info <- read_csv("raw_data/patient_info.csv")

# View first rows
head(patient_info)

# Check structure
str(patient_info)

# Check summary
summary(patient_info)
# Convert to factors
patient_info$gender <- as.factor(patient_info$gender)
patient_info$diagnosis <- as.factor(patient_info$diagnosis)
patient_info$smoker <- as.factor(patient_info$smoker)

# Create smoking status binary (1 = Yes, 0 = No)
patient_info$smoking_binary <- ifelse(patient_info$smoker == "Yes", 1, 0)

# Convert to factor
patient_info$smoking_binary <- as.factor(patient_info$smoking_binary)




# Create clean_data folder if not exists
if(!dir.exists("clean_data")) dir.create("clean_data")

# Save cleaned data
write_csv(patient_info, "clean_data/patient_info_clean.csv")







