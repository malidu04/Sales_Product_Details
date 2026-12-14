#Data loading, filtering and descriptive statistics

library(tidyverse)

#-- Load and Inspect Data--
sales <- read_csv("Sales_Product_Details.csv")
glimpse(sales)

cat("Missing values in dataset:", sum(is.na(sales)), "\n") //check any missing values in the dataset

#keep only the two groups being compared
gender_sales <- sales %>%
  filter(Product_Category %n% c("Menswear", "Womenswear"))

#Descriptive statistics for each group
desc <- gender_sales %>%
  group_by(Product_Category) %>%
  summarise(
    n = n(),
    mean = mean(Unit_Price),
    median = median(Unit_Price),
    sd = sd(Unit_Price),
    min = min(Unit_Price),  
    max = max(Unit_Price)
  )
print(desc)