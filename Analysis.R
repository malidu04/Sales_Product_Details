#Data loading, filtering and descriptive statistics

library(tidyverse)

#-- Load and Inspect Data--
sales <- read_csv("Sales_Product_Details.csv")
glimpse(sales)

cat("Missing values in dataset:", sum(is.na(sales)), "\n") #check any missing values in the dataset

#keep only the two groups being compared
gender_sales <- sales %>%
  filter(Product_Category %in% c("Menswear", "Womenswear"))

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

#boxplot starts here ploting grpah 
p_box <- ggplot(gender_sales, aes(x = Product_Category, y = Unit_Price,
                                  fill = Product_Category)) +
  geom_boxplot(alpha = 0.7, width = 0.5)

#Main plot: boxplot of unit price by category 
p_box <- ggplot(gender_sales, aes(x = Product_Category, y = Unit_Price,
                                  fill = Product_Category)) +
  geom_boxplot(alpha = 0.7, width = 0.5) +
  stat_summary(fun = mean, geom = "point", shape = 23, size = 3, fill = "white") +
  scale_y_continuous(limits = c(0, 65), breaks = seq(0, 60, 10)) +
  labs(
    title = "Unit price of Menswear and Womenswear items",
    subtitle = "Diamond = group mean; n = 13 items per category",
    x = "Product category",
    y = "Unit price (GBP)",
    fill = "Category"
  ) +
  theme_minimal(base_size = 12)

print(p_box)

ggsave("boxplot_unit_price.png", p_box, width = 6.5, height = 4.2, dpi = 300)

#Supplementary plot: histograms with normal curve overlay
curve_data <- gender_sales %>%
  group_by(Product_Category) %>%
  summarise(mu = mean(Unit_Price), s = sd(Unit_Price), .groups = "drop") %>%
  crossing(Unit_Price = seq(0, 70, length.out = 200)) %>%
  mutate(density = dnorm(Unit_Price, mu, s))

p_hist <- ggplot(gender_sales, aes(x = Unit_Price)) +
  geom_histogram(aes(y = after_stat(density), fill = Product_Category),
                 binwidth = 5, boundary = 0, colour = "white", alpha = 0.7) +
  geom_line(data = curve_data, aes(y = density), colour = "black") +
  facet_wrap(~ Product_Category) +
  scale_x_continuous(limits = c(0, 70), breaks = seq(0, 70, 10)) +
  scale_y_continuous(limits = c(0, 0.08)) +
  labs(
    title = "Distribution of unit price by category with normal curve",
    x = "Unit price (GBP)",
    y = "Density",
    fill = "Category"
  ) +
  theme_minimal(base_size = 12)

print(p_hist)
ggsave("histogram_unit_price.png", p_hist, width = 7.5, height = 4.2, dpi = 300)

# ---- 6. Check the test assumptions ------------------------------------------
men   <- gender_sales %>% filter(Product_Category == "Menswear")   %>% pull(Unit_Price)
women <- gender_sales %>% filter(Product_Category == "Womenswear") %>% pull(Unit_Price)

shapiro.test(men)
shapiro.test(women)

# ---- 7. Hypothesis test -----------------------------------------------------
result <- t.test(Unit_Price ~ Product_Category, data = gender_sales,
                 alternative = "two.sided", conf.level = 0.95)
print(result)

# ---- 8. Effect size (Cohen's d) ---------------------------------------------
pooled_sd <- sqrt((var(men) + var(women)) / 2)
cat("Cohen's d =", round((mean(men) - mean(women)) / pooled_sd, 2), "\n")

# ---- 9. Decision ------------------------------------------------------------
alpha <- 0.05
if (result$p.value < alpha) {
  cat("p <", alpha, ": reject H0\n")
} else {
  cat("p >=", alpha, ": fail to reject H0\n")
}
