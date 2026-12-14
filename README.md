# Sales Product Details - Group Research Project

**Module:** 7COM1079 – Team Research and Development Project  
**University of Hertfordshire**  
**Academic Year:** 2025/2026

## Research Question

Is there a statistically significant difference in the mean unit price between Menswear and Womenswear products?

## Hypotheses

- **Null Hypothesis (H₀):** There is no difference in the mean unit price between Menswear and Womenswear products (μ_Menswear = μ_Womenswear).
- **Alternative Hypothesis (H₁):** There is a difference in the mean unit price between Menswear and Womenswear products (μ_Menswear ≠ μ_Womenswear).

## Dataset

- File: `Sales_Product_Details.csv`
- Contains product sales records with unit price, product category, region and other details.
- The analysis uses only the Menswear and Womenswear categories (13 observations in each group).

## Analysis Overview

The analysis was carried out using tidyverse and base R.

**Visualisations**
- Boxplot of unit price for Menswear and Womenswear (with group means shown)
- Faceted histogram of unit price with normal density curves

**Statistical Analysis**
- Shapiro-Wilk normality tests
- Independent samples t-test
- Cohen’s d effect size
- Result: t-test p-value ≈ 0.0795. The null hypothesis is not rejected at the 5% significance level.

## How to Run the Analysis

1. Place `Sales_Product_Details.csv` and `Analysis.R` in the same folder.
2. Open `Analysis.R` in R, RStudio or Google Colab (R runtime).
3. Run the script.
4. The script produces:
   - Summary statistics
   - Boxplot and histogram
   - Normality tests
   - t-test results
   - Cohen’s d
   - Final decision

## Repository Contents

- `Sales_Product_Details.csv` – dataset
- `Analysis.R` – full analysis script
- `boxplot_unit_price.png` – main boxplot
- `histogram_unit_price.png` – supplementary histogram
- `README.md` – project information

## Group Members

- Malindu Pahasara – 25039002
- G Ekanayake – 25036712
- Shanilka Fernando – 25027905
- Emdadul Haque Shaki – 24123997
- G Ekanayake – 25036712
- Shanilka Fernando – 25027905
- Emdadul Haque Shaki – 24123997
