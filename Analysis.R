# ============================================================
# 7COM1079 - Team Research and Development Project
# Analysis.R
# Research Question: Is there a significant difference in the
# mean unit price between Menswear and Womenswear products?
# ============================================================

# Load required packages (tidyverse + base R only)
library(tidyverse)

# ------------------------------------------------------------
# 1. Read and prepare the data
# ------------------------------------------------------------
sales <- read_csv("Sales_Product_Details.csv", show_col_types = FALSE)

# Keep only Menswear and Womenswear
mw_data <- sales %>%
  filter(Product_Category %in% c("Menswear", "Womenswear")) %>%
  mutate(Product_Category = factor(Product_Category,
                                   levels = c("Menswear", "Womenswear")))

# Quick check
cat("Number of observations per category:\n")
print(table(mw_data$Product_Category))

cat("\nSummary of Unit_Price by Product_Category:\n")
print(mw_data %>%
        group_by(Product_Category) %>%
        summarise(
          n = n(),
          mean = mean(Unit_Price),
          median = median(Unit_Price),
          sd = sd(Unit_Price),
          min = min(Unit_Price),
          max = max(Unit_Price)
        ))

# ------------------------------------------------------------
# 2. Visualisations
# ------------------------------------------------------------

# --- Main plot: Boxplot ---
boxplot_unit_price <- ggplot(mw_data, aes(x = Product_Category,
                                          y = Unit_Price,
                                          fill = Product_Category)) +
  geom_boxplot(outlier.shape = 16, outlier.size = 2) +
  scale_fill_manual(values = c("Menswear" = "#F08080",
                               "Womenswear" = "#40E0D0")) +
  labs(
    title = "Unit price of Menswear and Womenswear products",
    x = "Product category",
    y = "Unit price (currency units)",
    fill = "Product category"
  ) +
  theme_minimal(base_size = 12) +
  theme(
    plot.title = element_text(hjust = 0.5, face = "bold"),
    legend.position = "right"
  )

print(boxplot_unit_price)

# Save the boxplot
ggsave("boxplot_unit_price.png", plot = boxplot_unit_price,
       width = 8, height = 5, dpi = 300)

# --- Required supplementary plot: Histogram ---
histogram_unit_price <- ggplot(mw_data, aes(x = Unit_Price,
                                            fill = Product_Category)) +
  geom_histogram(bins = 8, alpha = 0.7, position = "identity",
                 colour = "black") +
  scale_fill_manual(values = c("Menswear" = "#F08080",
                               "Womenswear" = "#40E0D0")) +
  labs(
    title = "Distribution of Unit Price by Product Category",
    x = "Unit price (currency units)",
    y = "Frequency",
    fill = "Product category"
  ) +
  theme_minimal(base_size = 12) +
  theme(
    plot.title = element_text(hjust = 0.5, face = "bold"),
    legend.position = "right"
  )

print(histogram_unit_price)

# Save the histogram
ggsave("histogram_unit_price.png", plot = histogram_unit_price,
       width = 8, height = 5, dpi = 300)

# ------------------------------------------------------------
# 3. Assumption checks
# ------------------------------------------------------------

menswear_prices <- mw_data %>%
  filter(Product_Category == "Menswear") %>%
  pull(Unit_Price)

womenswear_prices <- mw_data %>%
  filter(Product_Category == "Womenswear") %>%
  pull(Unit_Price)

# Shapiro-Wilk normality tests
cat("\n--- Shapiro-Wilk Normality Tests ---\n")
cat("Menswear:\n")
print(shapiro.test(menswear_prices))
cat("\nWomenswear:\n")
print(shapiro.test(womenswear_prices))

# Variance equality (F-test)
cat("\n--- Variance Test (F-test) ---\n")
print(var.test(menswear_prices, womenswear_prices))

# ------------------------------------------------------------
# 4. Statistical test
# ------------------------------------------------------------
# Both groups are approximately normal (Shapiro p > 0.05)
# and variances are not significantly different.
# Therefore an independent samples t-test is appropriate.
# (Mann-Whitney U is also reported for robustness)

cat("\n--- Independent Samples t-test ---\n")
t_result <- t.test(Unit_Price ~ Product_Category,
                   data = mw_data,
                   var.equal = TRUE)   # equal variance assumed
print(t_result)

cat("\n--- Mann-Whitney U test (non-parametric alternative) ---\n")
mw_result <- wilcox.test(Unit_Price ~ Product_Category,
                         data = mw_data,
                         exact = FALSE)
print(mw_result)

# ------------------------------------------------------------
# 5. Decision summary (for easy copying into the report)
# ------------------------------------------------------------
cat("\n========== DECISION SUMMARY ==========\n")
cat("t-test p-value:", round(t_result$p.value, 4), "\n")
cat("Mann-Whitney p-value:", round(mw_result$p.value, 4), "\n")
cat("At alpha = 0.05: ")
if (t_result$p.value < 0.05) {
  cat("Reject the null hypothesis\n")
} else {
  cat("Do NOT reject the null hypothesis\n")
}
cat("======================================\n")
