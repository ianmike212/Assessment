# Statistical Analysis Report

## 1. Measures of Central Tendency
| Metric | total_amount | units |
| :--- | :--- | :--- |
| **Mean** | 274.58 | 5.50 |
| **Median** | 150.00 | 5.00 |
| **Mode** | 75.00 | 5.00 |

## 2. Measures of Spread (total_amount)
*   **Range:** 2,740.00
*   **Variance:** 168,248.57
*   **Standard Deviation:** 410.18
*   **Quartiles:**
    *   **Q1:** 75.00
    *   **Q2 (Median):** 150.00
    *   **Q3:** 275.00

## 3. Histogram of total_amount
```text
Range (Amount)       | Frequency | Visualization
--------------------------------------------------------------
   10.00 -   284.00  |    156    | ****************************************
  284.00 -   558.00  |     21    | *****
  558.00 -   832.00  |     17    | ****
  832.00 -  1106.00  |      6    | *
 1106.00 -  1380.00  |      0    | 
 1380.00 -  1654.00  |      1    | 
 1654.00 -  1928.00  |      1    | 
 1928.00 -  2202.00  |      0    | 
 2202.00 -  2476.00  |      0    | 
 2476.00 -  2750.00  |      3    | 
```

## 4. Interpretation of Center and Spread
The mean total_amount (274.58) is significantly higher than the median (150.00), indicating a **right-skewed distribution** where a few high-value transactions are pulling the average upward. The **mode of 75.00** further highlights that the most frequent transactions are at the lower end of the price spectrum. With a **standard deviation of 410.18**—which is larger than the mean itself—the data demonstrates high variability and dispersion, suggesting that while most customers spend less than 275.00 (Q3), there are extreme outliers reaching up to 2,750.00.
