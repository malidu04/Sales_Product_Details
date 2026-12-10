library(tidyverse) #install tidyverse to data analysis process

sales <- read_csv("Sales_Product_Details.csv") #read the csv into R

gender_sales <- sales %>% 
  filter(Product_Category %in% c("Menswear", "Womenswear")) %>%
  drop_na(Unit_Price) #store cleaned and filtered dataset

