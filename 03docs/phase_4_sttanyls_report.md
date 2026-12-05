# Phase 4: Statistical Analysis Report

## 1. Introduction

This phase focuses on applying statistical techniques to analyse electricity demand, power availability, electricity shortages, and environmental variables in the Maharashtra PowerGrid Intelligence dataset.

The objective is to move beyond descriptive exploratory analysis and investigate the statistical characteristics, variability, distributions, confidence intervals, and relationships between selected variables.

The analysis uses Python libraries including Pandas, NumPy, SciPy, Matplotlib, and Seaborn.

### 1.1 Objectives

The primary objectives of this phase are:

1. Calculate descriptive statistical measures such as mean, median, standard deviation, variance, minimum, and maximum.
2. Examine the distribution characteristics of important numerical variables using skewness and kurtosis.
3. Estimate 95% confidence intervals for selected state-level variables.
4. Conduct hypothesis tests to investigate differences in electricity demand and shortage across ENSO phases.
5. Examine the relationship between average temperature and electricity demand using Pearson correlation.
6. Interpret statistical findings while acknowledging the limitations and assumptions of the dataset.

### 1.2 Dataset Preparation

The cleaned dataset contains 450,555 observations across 26 columns.

For state-level statistical analysis, the dataset was aggregated to one observation per date using the first available value of each state-level variable.

This produced a separate daily dataset containing 4,291 observations and 8 columns.

This aggregation was necessary because state-level variables are repeated across multiple city-category records for the same date. Using the original dataset directly could result in duplicate counting.

### 1.3 Tools and Libraries

The following Python libraries were used:

- **Pandas:** Data manipulation and aggregation.
- **NumPy:** Numerical calculations.
- **SciPy:** Statistical tests and calculations.
- **Matplotlib:** Data visualisation.
- **Seaborn:** Statistical visualisation.



## 2. Descriptive Statistical Analysis

Descriptive statistical analysis was performed to understand the central tendency and variability of important state-level electricity and environmental variables.

The following measures were calculated:

- Mean
- Median
- Standard deviation
- Variance
- Minimum
- Maximum
- Coefficient of variation

### 2.1 Statistical Summary

| Variable | Mean | Median | Standard Deviation | Minimum | Maximum | CV (%) |
|---|---:|---:|---:|---:|---:|---:|
| State Demand (MWh) | 496,381.53 | 490,007.00 | 60,160.99 | 366,890.00 | 677,247.00 | 12.12 |
| Total Available (MWh) | 508,245.92 | 503,235.00 | 61,884.21 | 361,159.00 | 711,070.00 | 12.18 |
| State Shortage (MWh) | 1,326.13 | 0.00 | 4,399.43 | 0.00 | 56,892.00 | 331.75 |
| State Shortage (%) | 0.26 | 0.00 | 0.87 | 0.00 | 9.71 | 330.60 |
| Average Temperature (°C) | 27.23 | 26.90 | 4.12 | 18.20 | 36.90 | 15.14 |

*Note: Variance was also calculated during the analysis but is omitted from this summary table for readability.*

### 2.2 Key Observations

1. Average daily state demand was approximately 496,381.53 MWh, while average available electricity was approximately 508,245.92 MWh.

2. The standard deviation and coefficient of variation indicate that electricity demand and availability had relatively similar levels of variability.

3. State shortage had a mean of 1,326.13 MWh but a median of zero, indicating that many observations had no shortage while a smaller number of observations had substantially higher shortages.

4. The coefficient of variation for shortage was considerably higher than that of demand and availability, reflecting the highly variable nature of shortage observations.

5. Average temperature had a mean of 27.23°C and a standard deviation of 4.12°C.

### 2.3 Interpretation

Demand and electricity availability exhibited relatively moderate variation compared with their respective means.

In contrast, shortage variables showed very high relative variability. This is influenced by the large proportion of zero-shortage observations and occasional high-shortage values.

The coefficient of variation should therefore be interpreted cautiously for zero-heavy variables because a relatively small mean can produce an unusually high CV.



## 3. Distribution Analysis

Distribution analysis was conducted to understand the shape and characteristics of selected numerical variables.

Skewness and kurtosis were calculated to identify asymmetry and tail behaviour.

### 3.1 Skewness and Kurtosis Results

| Variable | Skewness | Kurtosis |
|---|---:|---:|
| State Demand (MWh) | 0.364 | -0.600 |
| Total Available (MWh) | 0.323 | -0.619 |
| State Shortage (MWh) | 4.407 | 25.333 |
| State Shortage (%) | 4.319 | 23.269 |
| Average Temperature (°C) | 0.098 | -1.270 |

*Note: Kurtosis values represent excess kurtosis, for which a normal distribution has a value of zero.*

### 3.2 Key Observations

1. State demand and total available electricity showed slight positive skewness, indicating moderately longer right tails.
2. State shortage and shortage percentage showed strong positive skewness.
3. The high kurtosis values for shortage variables indicate heavy-tailed distributions with occasional extreme observations.
4. Average temperature had skewness close to zero, suggesting an approximately symmetrical distribution.
5. Negative kurtosis values for demand, availability, and temperature indicate lighter tails than a normal distribution.

### 3.3 Interpretation

Electricity demand and availability were relatively closer to symmetrical distributions compared with shortage variables.

Shortage variables displayed substantial asymmetry and heavy tails. This is consistent with the earlier exploratory analysis, which identified many zero-shortage observations alongside occasional large shortages.

These distribution characteristics are important when selecting statistical tests because methods such as conventional ANOVA may be sensitive to strong departures from normality and unequal group variances.



## 4. Confidence Interval Analysis

Confidence interval analysis was performed to estimate the plausible ranges for the population means of selected state-level variables.

A 95% confidence level was used, with the t-distribution applied to calculate the confidence intervals.

### 4.1 Confidence Interval Results

| Variable | Sample Mean | Lower Bound | Upper Bound |
|---|---:|---:|---:|
| State Demand (MWh) | 496,381.53 | 494,580.98 | 498,182.09 |
| Total Available (MWh) | 508,245.92 | 506,393.80 | 510,098.05 |
| State Shortage (MWh) | 1,326.13 | 1,194.46 | 1,457.80 |
| Average Temperature (°C) | 27.23 | 27.11 | 27.36 |

### 4.2 Key Observations

1. The estimated mean state demand was 496,381.53 MWh, with a 95% confidence interval between 494,580.98 and 498,182.09 MWh.
2. Total available electricity had an estimated mean of 508,245.92 MWh, with a confidence interval between 506,393.80 and 510,098.05 MWh.
3. Mean state shortage was estimated at 1,326.13 MWh, with a confidence interval between 1,194.46 and 1,457.80 MWh.
4. Average temperature had an estimated mean of 27.23°C, with a confidence interval between 27.11°C and 27.36°C.

### 4.3 Interpretation

The confidence intervals provide a range of plausible values for the population means under the assumptions of the statistical method.

The shortage confidence interval is relatively wider compared with its mean, reflecting the substantial variability in shortage observations.

### 4.4 Limitations

The confidence intervals were calculated using conventional t-based methods, which assume independent observations and an appropriate sampling framework.

Since the dataset contains consecutive daily observations, temporal autocorrelation may affect the independence assumption and make conventional confidence intervals narrower than appropriate.

Additionally, the dataset is synthetic. These estimates describe the statistical structure of the dataset and should not be interpreted as estimates of actual Maharashtra electricity system performance.



## 5. Hypothesis Testing

Hypothesis testing was conducted to investigate selected relationships and differences within the electricity demand and shortage data.

A significance level of 5% (α = 0.05) was used for all three tests.

### 5.1 Test 1: Electricity Demand During El Niño and La Niña

**Objective:** Determine whether average state-level electricity demand differs between El Niño and La Niña periods.

**Statistical Method:** Welch's Independent Two-Sample t-test.

**Hypotheses:**

- Null Hypothesis (H₀): There is no difference in mean state demand between El Niño and La Niña periods.
- Alternative Hypothesis (H₁): Mean state demand differs between the two phases.

**Results:**

| Metric | El Niño | La Niña |
|---|---:|---:|
| Observations | 1,312 | 1,162 |
| Mean Demand (MWh) | 485,612.53 | 488,381.56 |

- T-statistic: -1.2782
- P-value: 0.2013
- Significance Level: 0.05

**Decision:** Fail to reject the null hypothesis.

**Interpretation:**

The p-value was greater than 0.05, indicating insufficient statistical evidence of a difference in average electricity demand between El Niño and La Niña periods.

Although La Niña had a higher observed average demand, the difference was not statistically significant at the 5% level.

### 5.2 Test 2: Electricity Shortage Across ENSO Phases

**Objective:** Determine whether average state-level electricity shortage differs across El Niño, La Niña, and Neutral phases.

**Statistical Method:** One-Way ANOVA.

**Hypotheses:**

- Null Hypothesis (H₀): Mean state shortage is equal across all three ENSO phases.
- Alternative Hypothesis (H₁): At least one ENSO phase has a different mean state shortage.

**Results:**

| ENSO Phase | Observations | Mean Shortage (MWh) |
|---|---:|---:|
| El Niño | 1,312 | 3,149.98 |
| La Niña | 1,162 | 278.37 |
| Neutral | 1,817 | 679.24 |

- F-statistic: 179.0652
- P-value: 2.0431 × 10⁻⁷⁵
- Significance Level: 0.05

**Decision:** Reject the null hypothesis.

**Interpretation:**

The results indicate a statistically significant difference in mean shortage across the ENSO phases.

El Niño had the highest observed average shortage, followed by Neutral and La Niña.

However, ANOVA does not identify which specific pairs of phases differ significantly. Additional post-hoc testing would be required for pairwise comparisons.

The shortage distribution is highly skewed and contains many zero values. Therefore, the ANOVA assumptions, particularly normality and equal variances, require caution.

### 5.3 Test 3: Relationship Between Temperature and Electricity Demand

**Objective:** Examine whether average temperature is linearly associated with state-level electricity demand.

**Statistical Method:** Pearson Correlation Test.

**Hypotheses:**

- Null Hypothesis (H₀): There is no linear correlation between average temperature and state demand.
- Alternative Hypothesis (H₁): A linear correlation exists between average temperature and state demand.

**Results:**

- Pearson Correlation Coefficient: 0.2955
- P-value: 3.4302 × 10⁻⁸⁷
- Significance Level: 0.05

**Decision:** Reject the null hypothesis.

**Interpretation:**

The results indicate a statistically significant positive relationship between average temperature and state-level electricity demand.

The correlation coefficient of 0.2955 suggests a relatively weak-to-moderate positive linear association. Higher temperatures tended to be associated with higher electricity demand in the dataset.

However, correlation does not establish causation. Seasonal patterns and other variables may also influence electricity demand.



## 6. Key Statistical Findings

The statistical analysis produced the following key findings:

1. **Demand and Availability:** Average daily state demand was approximately 496,381.53 MWh, while average available electricity was approximately 508,245.92 MWh.

2. **Shortage Variability:** State-level shortage showed considerably higher relative variability than demand and availability, with a coefficient of variation of 331.75%.

3. **Distribution Characteristics:** Shortage variables exhibited strong positive skewness and heavy tails, indicating that occasional high-shortage observations influenced their distributions.

4. **Confidence Intervals:** The estimated 95% confidence interval for mean state demand was 494,580.98 to 498,182.09 MWh.

5. **ENSO and Demand:** Welch's t-test did not identify a statistically significant difference in average demand between El Niño and La Niña periods (p = 0.2013).

6. **ENSO and Shortage:** One-way ANOVA identified statistically significant differences in mean shortage across ENSO phases (p < 0.001). El Niño had the highest observed mean shortage.

7. **Temperature and Demand:** Pearson correlation identified a statistically significant positive relationship between average temperature and state demand (r = 0.2955, p < 0.001).

These findings describe statistical patterns and associations within the synthetic dataset. They should not be interpreted as evidence of actual electricity system behaviour or causal relationships.



## 7. Limitations and Assumptions

The statistical analysis has the following limitations:

1. **Synthetic Dataset:** The dataset is synthetic and does not represent verified historical electricity records from Maharashtra's power distribution system.

2. **Temporal Dependence:** Consecutive daily observations may be correlated. Conventional statistical tests and confidence intervals assume independence or rely on other specific sampling assumptions, which may not hold for time-series observations.

3. **Distribution Characteristics:** State shortage variables are highly right-skewed and contain many zero values. This may affect the reliability of statistical methods that assume normally distributed data.

4. **ANOVA Assumptions:** The one-way ANOVA result should be interpreted cautiously because normality and equal variance assumptions have not been fully established.

5. **Correlation Limitations:** Pearson correlation measures linear association and does not establish causation. Other variables and seasonal patterns may influence the observed relationships.

6. **Multiple Comparisons:** The analysis involved multiple statistical tests. No adjustment for multiple hypothesis testing was applied.

7. **Population Interpretation:** The confidence intervals are conventional t-based estimates. Temporal dependence and the synthetic nature of the data limit their interpretation as population estimates.



## 8. Conclusion

The statistical analysis provided additional insight into the variability, distributions, and relationships among electricity demand, power availability, electricity shortages, and environmental variables.

Demand and availability exhibited relatively moderate variability, whereas shortage variables showed substantial variation and strongly right-skewed distributions.

The confidence interval analysis provided estimates of the mean values of selected state-level variables.

Hypothesis testing indicated no statistically significant difference in average demand between El Niño and La Niña periods. However, significant differences in average shortage were observed across ENSO phases. A positive association was also identified between average temperature and electricity demand.

Overall, this phase demonstrated the application of descriptive statistics, distribution analysis, confidence intervals, and hypothesis testing to an electricity analytics dataset.

The findings will serve as a statistical foundation for the subsequent SQL analysis and dashboard development phases.