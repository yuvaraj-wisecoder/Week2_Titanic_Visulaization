# ==========================================
# WEEK 2 - TITANIC DATA CLEANING
# ==========================================

# Load required package
library(dplyr)

# Import Titanic dataset
titanic_data <- read.csv("data/titanic.csv")

# View first few records
head(titanic_data)

# Check structure
str(titanic_data)

# Check dimensions
dim(titanic_data)

# Summary statistics
summary(titanic_data)
# Check missing values in each column
colSums(is.na(titanic_data))
# Replace missing Age values with median Age
titanic_data$Age[is.na(titanic_data$Age)] <-
  median(titanic_data$Age, na.rm = TRUE)
# Replace missing Embarked values with the most frequent category
mode_embarked <- names(sort(table(titanic_data$Embarked),
                            decreasing = TRUE))[1]

titanic_data$Embarked[
  is.na(titanic_data$Embarked)
] <- mode_embarked
# Represent missing Cabin values explicitly
titanic_data$Cabin[is.na(titanic_data$Cabin)] <- "Unknown"
# Check duplicate rows
sum(duplicated(titanic_data))
# Remove duplicate rows
titanic_data <- titanic_data[!duplicated(titanic_data), ]
# Check missing values again
colSums(is.na(titanic_data))

# Check structure after cleaning
str(titanic_data)

# Summary of cleaned data
summary(titanic_data)

# Check dimensions
dim(titanic_data)
# Save cleaned dataset
write.csv(
  titanic_data,
  "data/cleaned_titanic.csv",
  row.names = FALSE
)
