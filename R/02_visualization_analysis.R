# ==========================================
# WEEK 2 - DATA VISUALIZATION AND
# INSIGHT COMMUNICATION USING R
# ==========================================

library(ggplot2)
library(dplyr)

# Import cleaned dataset
titanic_data <- read.csv("data/cleaned_titanic.csv")

# Check dataset
head(titanic_data)
str(titanic_data)
summary(titanic_data)
# ==========================================
# VISUALIZATION 1
# SURVIVAL BY GENDER
# ==========================================

gender_plot <- ggplot(
  titanic_data,
  aes(
    x = Sex,
    fill = factor(Survived)
  )
) +
  geom_bar(position = "dodge") +
  labs(
    title = "Survival Distribution by Gender",
    x = "Gender",
    y = "Number of Passengers",
    fill = "Survived"
  ) +
  theme_minimal()

gender_plot
ggsave(
  "visualizations/01_survival_by_gender.png",
  gender_plot,
  width = 8,
  height = 5
)
# ==========================================
# VISUALIZATION 2
# SURVIVAL BY PASSENGER CLASS
# ==========================================

class_plot <- ggplot(
  titanic_data,
  aes(
    x = factor(Pclass),
    fill = factor(Survived)
  )
) +
  geom_bar(position = "dodge") +
  labs(
    title = "Survival Distribution by Passenger Class",
    x = "Passenger Class",
    y = "Number of Passengers",
    fill = "Survived"
  ) +
  theme_minimal()

class_plot
ggsave(
  "visualizations/02_survival_by_class.png",
  class_plot,
  width = 8,
  height = 5
)
# ==========================================
# VISUALIZATION 3
# AGE DISTRIBUTION
# ==========================================

age_plot <- ggplot(
  titanic_data,
  aes(x = Age)
) +
  geom_histogram(bins = 30) +
  labs(
    title = "Age Distribution of Titanic Passengers",
    x = "Age",
    y = "Number of Passengers"
  ) +
  theme_minimal()

age_plot
ggsave(
  "visualizations/03_age_distribution.png",
  age_plot,
  width = 8,
  height = 5
)
# ==========================================
# VISUALIZATION 4
# FARE DISTRIBUTION
# ==========================================

fare_plot <- ggplot(
  titanic_data,
  aes(x = Fare)
) +
  geom_histogram(bins = 30) +
  labs(
    title = "Distribution of Passenger Fares",
    x = "Fare",
    y = "Number of Passengers"
  ) +
  theme_minimal()

fare_plot
ggsave(
  "visualizations/04_fare_distribution.png",
  fare_plot,
  width = 8,
  height = 5
)
# ==========================================
# VISUALIZATION 5
# AGE VS FARE
# ==========================================

age_fare_plot <- ggplot(
  titanic_data,
  aes(
    x = Age,
    y = Fare
  )
) +
  geom_point(alpha = 0.5) +
  labs(
    title = "Relationship Between Age and Fare",
    x = "Age",
    y = "Fare"
  ) +
  theme_minimal()

age_fare_plot
ggsave(
  "visualizations/05_age_vs_fare.png",
  age_fare_plot,
  width = 8,
  height = 5
)
# ==========================================
# CREATE AGE GROUPS
# ==========================================

titanic_data <- titanic_data %>%
  mutate(
    AgeGroup = cut(
      Age,
      breaks = c(0, 12, 18, 35, 60, Inf),
      labels = c(
        "Child",
        "Teenager",
        "Young Adult",
        "Adult",
        "Senior"
      )
    )
  )
# ==========================================
# VISUALIZATION 6
# SURVIVAL BY AGE GROUP
# ==========================================

age_group_plot <- ggplot(
  titanic_data,
  aes(
    x = AgeGroup,
    fill = factor(Survived)
  )
) +
  geom_bar(position = "dodge") +
  labs(
    title = "Survival Distribution Across Age Groups",
    x = "Age Group",
    y = "Number of Passengers",
    fill = "Survived"
  ) +
  theme_minimal()

age_group_plot
ggsave(
  "visualizations/06_survival_by_age_group.png",
  age_group_plot,
  width = 8,
  height = 5
)
