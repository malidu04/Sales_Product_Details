#Data loading, filtering and descriptive statistics

library(tidyverse)

#-- Load and Inspect Data
sales <- read_csv("Sales_Product_Details.csv")
glimpse(sales)

cat("Missing values in dataset:", sum(is.na(sales)), "\n")

gender_sales <- sales %>%
  filter(Product_Category %n% c("Menswear", "Womenswear"))