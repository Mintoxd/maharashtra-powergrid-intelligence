# Phase 3: Exploratory Data Analysis (EDA) Report

## 1. Introduction
This report presents the Exploratory Data Analysis (EDA) conducted on the Maharashtra PowerGrid Intelligence dataset. The analysis examines electricity demand, power allocation, distribution shortages, consumption categories, city-level patterns, and state-level electricity generation.

The primary objective is to identify meaningful patterns, understand variations in electricity demand and shortages, examine relationships between relevant variables, and derive insights that can support data-driven decision-making.

The analysis uses Python, Pandas, NumPy, Matplotlib, and Seaborn. It includes statistical summaries, categorical analysis, time-series exploration, comparative visualisations, outlier investigation, and correlation analysis.

The dataset is synthetic and is intended for analytical and portfolio demonstration purposes. Its findings should not be interpreted as verified historical electricity statistics for Maharashtra.



## 2. Dataset Overview
The dataset contains 450,555 records and 26 columns, covering the period from 1 January 2015 to 30 September 2026.

It represents electricity demand and allocation across 15 cities in Maharashtra and seven consumption categories. Each date contains 105 observations, representing the 15 city and seven category combinations.

The dataset includes the following major groups of variables:

- **Geographical variables:** City.
- **Consumption variables:** Demand, allocated electricity, shortage, and shortage percentage.
- **Priority variables:** Priority tier, tier name, and priority weight.
- **Distribution variables:** Feeder loss index.
- **Climate variables:** Average temperature and Oceanic Niño Index (ONI).
- **ENSO variables:** El Niño, La Niña, and Neutral phases.
- **Generation variables:** Thermal, gas and nuclear, hydro, solar, and wind generation.
- **Supply variables:** Central electricity purchases and total available electricity.
- **State-level shortage variables:** State shortage in MWh and shortage percentage.

The dataset is divided chronologically into training and testing periods:

- Training period: 1 January 2015 to 31 December 2025, containing 421,890 records.
- Testing period: 1 January 2026 to 30 September 2026, containing 28,665 records.

The dataset is synthetic. Although it uses Maharashtra city names and electricity-related variables, it should be treated as a simulated analytical dataset rather than an official record of actual electricity consumption or generation.



## 3. Univariate Analysis
The univariate analysis examined the individual distributions of numerical and categorical variables to understand the dataset's overall characteristics.

**Numerical Variable Findings**

- Electricity demand and allocation distributions were right-skewed, with their means considerably higher than their medians.
- Shortage values were concentrated at zero. Approximately 88.46% of city-category-date observations had no recorded shortage, while 11.54% had a positive shortage.
- Shortage percentage was also heavily concentrated near zero, with a small number of observations showing substantially higher shortage levels.
- Average temperature ranged from 18.2°C to 36.9°C, with a mean of approximately 27.23°C.
- Thermal generation had the highest average output among the listed generation sources.
- Solar and wind generation displayed right-skewed distributions, while hydro generation showed a more irregular distribution.
- State-level shortage was strongly concentrated at zero, with a mean of approximately 1,326.13 MWh and a maximum of 56,892 MWh.

**Categorical Variable Findings**

- The dataset contains 15 cities, with an equal number of observations for each city.
- All seven consumption categories contain 64,365 observations each.
- Critical, Essential, and Economic priority tiers each contain 128,730 observations, while the Deferrable tier contains 64,365.
- The ENSO distribution contains 1,817 Neutral, 1,312 El Niño, and 1,162 La Niña observations.
- Most observations have the shortage driver category recorded as `none`.

**Overall Observation**

The dataset is structurally balanced across cities and consumption categories. However, numerical distributions vary considerably, particularly for demand and shortage variables. The large concentration of zero-shortage observations is an important characteristic that must be considered in subsequent analysis.



## 4. Time-Series Analysis
The time-series analysis examined changes in electricity demand, allocation, shortages, generation, and climate-related variables over the period January 2015 to September 2026.

**Key Findings**

- State-level electricity demand showed variations over time, with noticeable fluctuations in daily and monthly patterns.
- Monthly and annual generation analysis showed differences among generation sources.
- Solar generation displayed an increasing pattern over the observed period.
- Thermal generation remained the largest contributor among the listed generation sources.
- Temperature exhibited seasonal variation throughout the dataset.
- The Pearson correlation between average temperature and state-level electricity demand was approximately +0.295, indicating a weak positive linear relationship.
- Average state-level demand differed across ENSO phases:
  - Neutral: 509,273.61 MWh
  - La Niña: 488,381.56 MWh
  - El Niño: 485,612.53 MWh
- Average state-level shortage also differed across ENSO phases:
  - El Niño: 3,149.98 MWh
  - Neutral: 679.24 MWh
  - La Niña: 278.37 MWh
- The median state-level shortage was zero across all three ENSO phases.

**Overall Observation**

The analysis revealed temporal variations in electricity demand, generation, and shortages. Neutral ENSO observations had the highest average demand, while El Niño observations had the highest average shortage.

These patterns indicate associations within the dataset and do not establish that temperature or ENSO conditions caused changes in electricity demand or shortages. The dataset is synthetic, and its patterns should not be interpreted as verified historical trends.



## 5. City-Wise Analysis
The city-wise analysis compared average electricity demand and average shortage across the 15 cities represented in the dataset.

**Average Electricity Demand**

- Mumbai recorded the highest average demand at approximately 7,085.89 MWh.
- Pune ranked second at approximately 5,621.30 MWh.
- Thane ranked third at approximately 4,233.76 MWh.
- Latur recorded the lowest average demand at approximately 860.57 MWh.

**Average Electricity Shortage**

- Pune recorded the highest average shortage at approximately 10.47 MWh.
- Thane followed at approximately 9.67 MWh.
- Chhatrapati Sambhajinagar recorded approximately 9.39 MWh.
- Sangli recorded the lowest average shortage at approximately 3.91 MWh.

**Demand and Shortage Comparison**

Mumbai had the highest average demand but ranked fifth in average shortage. Pune, despite having the second-highest average demand, recorded the highest average shortage.

This demonstrates that higher average demand does not necessarily correspond to higher average shortage across cities.

**Overall Observation**

The city-wise analysis revealed differences in demand and shortage patterns across the dataset. Pune and Thane showed relatively high average shortages, while Mumbai had the highest average demand.

All reported values represent averages across city-category-date observations, not total city-level electricity consumption or shortage.



## 6. Category-Wise Analysis
The category-wise analysis compared electricity demand, allocation, shortage, and shortage percentage across seven consumption categories.

**Average Electricity Demand**

- Residential recorded the highest average demand at approximately 6,775.27 MWh.
- Industry followed at approximately 5,576.62 MWh.
- Commercial recorded approximately 3,092.75 MWh.
- Educational institutions recorded the lowest average demand at approximately 176.27 MWh.

**Average Electricity Shortage**

- Agriculture recorded the highest average shortage at approximately 27.26 MWh.
- Industry followed at approximately 16.02 MWh.
- Commercial recorded approximately 2.68 MWh.
- Hospitals recorded the lowest average shortage at approximately 0.01 MWh.

**Average Shortage Percentage**

Agriculture had the highest average shortage percentage at approximately 2.148%, followed by Industry at 0.274% and Commercial at 0.084%.

Residential, Educational Institutions, Public Water Works, and Hospitals recorded substantially lower average shortage percentages.

**Demand, Allocation, and Shortage Comparison**

Agriculture had the fourth-highest average demand but the highest average shortage. Industry ranked second in both average demand and average shortage.

This indicates that the categories with the highest demand are not necessarily the categories experiencing the greatest shortage.

**Overall Observation**

Agriculture and Industry emerged as the categories with the highest average electricity shortages. Agriculture was particularly notable because its average shortage percentage was considerably higher than that of the other categories.

These findings describe patterns within the synthetic dataset and should not be interpreted as actual electricity allocation outcomes.



## 7. Demand and Allocation Analysis
The demand and allocation analysis examined how closely allocated electricity matched requested electricity demand across all city-category-date observations.

**Overall Findings**

- Average electricity demand: approximately 2,529.18 MWh.
- Average electricity allocation: approximately 2,522.43 MWh.
- Average shortage: approximately 6.76 MWh.
- Overall allocation fulfilment: approximately 99.733%.
- Unfulfilled demand: approximately 0.267%.

Allocation fulfilment was calculated using the ratio of total allocated electricity to total demand, rather than the average of individual observation-level percentages.

**Shortage Investigation**

A total of 26 observations recorded a shortage percentage of exactly 90%. All 26 belonged to the Agriculture category.

These observations represented approximately 0.0058% of the complete dataset.

**Shortage Frequency by Category**

Shortage frequency was relatively similar across the seven consumption categories, ranging from approximately 11.21% to 11.68%.

Agriculture recorded the highest average shortage severity, but its shortage frequency was not substantially higher than that of the other categories.

**Overall Observation**

The dataset showed a high overall allocation fulfilment rate. However, aggregate fulfilment alone does not reveal how shortages are distributed across consumption categories. Agriculture and Industry experienced higher average shortage severity despite the relatively similar shortage frequencies across categories.

This highlights the importance of examining both shortage frequency and shortage severity when evaluating electricity allocation.



## 8. Outlier Analysis
The outlier analysis used the Interquartile Range (IQR) method to identify unusually high values in electricity demand and shortage variables.

**Electricity Demand**

- First quartile (Q1): 272.315 MWh.
- Third quartile (Q3): 3,102.85 MWh.
- IQR: 2,830.535 MWh.
- Upper outlier boundary: approximately 7,348.65 MWh.
- Observations above this boundary: 44,440, representing approximately 9.86% of the dataset.

The global IQR method may classify legitimate high-demand observations as outliers because demand varies considerably across cities and consumption categories.

**City-Category Shortage**

The first and third quartiles of shortage were both zero because most observations had no shortage. Consequently, the IQR was zero, and every positive shortage observation was classified as an outlier.

This makes the global IQR method unsuitable for distinguishing unusually severe shortages from ordinary positive shortages in this zero-heavy distribution.

**State-Level Shortage**

The same limitation applied to state-level shortage. Since both quartiles were zero, every positive-shortage day was classified as an outlier. There were 501 such days, representing approximately 11.68% of the observed dates.

**Extreme State-Level Shortage Observations**

The highest recorded state-level shortage was 56,892 MWh on 22 July 2026, corresponding to a shortage percentage of 9.71%.

Seven of the ten highest state-level shortage observations occurred during El Niño-labelled periods.

**Overall Observation**

The IQR method helped identify unusual observations but also demonstrated the limitations of applying a single global statistical threshold to zero-heavy and heterogeneous data.

Outlier classification does not automatically indicate an error. Observations require further investigation before being considered invalid or removed.



## 9. Correlation Analysis
Correlation analysis was performed using the Pearson correlation coefficient to examine linear relationships between numerical variables.

Two correlation analyses were conducted: one at the city-category observation level and another at the state level.

**City-Category Correlation Findings**

- Demand and allocated electricity showed an almost perfect positive correlation (+1.000 when rounded to three decimal places).
- Shortage and shortage percentage showed a strong positive correlation (+0.799).
- Feeder loss index and demand showed a moderate negative correlation (-0.384).
- Priority weight and shortage showed a weak negative correlation (-0.166).
- Demand and shortage showed a very weak positive correlation (+0.076).

**State-Level Correlation Findings**

State-level variables were analysed using a separate daily dataset containing one observation per date to avoid counting repeated state-level values multiple times.

Key relationships included:

- State demand and total available electricity: +0.986, indicating an extremely strong positive correlation.
- State demand and solar generation: +0.917.
- State demand and gas and nuclear generation: +0.883.
- State demand and central electricity purchases: +0.869.
- State demand and thermal generation: +0.787.
- Oceanic Niño Index (ONI) and state-level shortage: +0.292, indicating a weak positive correlation.
- Average temperature and state demand: +0.295, indicating a weak positive correlation.
- ONI and hydro generation: -0.604, indicating a moderate-to-strong negative correlation.

**Additional Relationship Analysis**

Scatter plots were used to examine:

- Electricity demand against city-category shortage.
- Average temperature against state-level electricity shortage.

These visualisations provided additional context for understanding the relationships between demand, shortage, and temperature.

**Overall Observation**

The analysis revealed strong relationships between certain supply and demand variables, while several climate-related and shortage-related relationships were comparatively weak.

Some high correlations are partly explained by mathematical relationships between variables or shared patterns over time. Correlation does not establish causation, and the results should be interpreted within the limitations of the synthetic dataset.



## 10. Key Business Insights
The exploratory data analysis revealed the following key insights:

1. **High Overall Allocation Fulfilment:** Approximately 99.733% of total electricity demand was fulfilled across the dataset. However, this aggregate figure hides variations among cities and consumption categories.

2. **Agriculture Experiences the Highest Shortage Severity:** Agriculture recorded the highest average shortage (27.26 MWh) and average shortage percentage (2.148%), despite having only the fourth-highest average demand.

3. **Industry Also Shows Significant Shortages:** Industry recorded the second-highest average demand and the second-highest average shortage, making it another important category for shortage analysis.

4. **Demand and Shortage Do Not Always Move Together:** Mumbai had the highest average demand, while Pune had the highest average shortage. This suggests that demand alone does not explain the differences in shortage across cities.

5. **Shortages Are Concentrated in a Minority of Observations:** Approximately 88.46% of city-category-date observations recorded zero shortage, while 11.54% recorded positive shortages.

6. **Electricity Generation Sources Have Different Relationships with Demand:** State demand showed strong positive correlations with solar generation (+0.917), gas and nuclear generation (+0.883), and central electricity purchases (+0.869).

7. **Climate Variables Show Comparatively Weak Relationships with Demand:** Average temperature had a weak positive correlation with state demand (+0.295). The relationship between temperature and state-level shortage was weaker (+0.111).

8. **ENSO Phases Show Different Shortage Patterns:** El Niño-labelled observations had the highest average state-level shortage among the three ENSO phases. This is an observed association, not evidence of causation.

9. **Outlier Detection Requires Context:** The IQR method identified numerous potential outliers, but its effectiveness was limited by differences in demand scales and the large proportion of zero-shortage observations.

10. **Time-Based Patterns Matter:** Electricity demand, generation, temperature, and shortages varied over the observation period. Analysing these variables over time provided insights that aggregate statistics alone could not reveal.

**Business Implication**

The findings suggest that electricity allocation should be evaluated using multiple dimensions, including consumption category, city, shortage severity, and supply availability. Aggregate allocation fulfilment is useful, but it should be complemented by more detailed analysis to identify where shortages are concentrated.



## 11. Limitations and Assumptions
The analysis was conducted with the following limitations and assumptions:

1. **Synthetic Dataset:** The dataset is simulated and does not represent verified historical electricity records from Maharashtra. Findings are intended for analytical demonstration and portfolio purposes.

2. **Data Granularity:** City-category observations are recorded daily. State-level variables are repeated across the 105 city-category records for each date. A separate daily dataset was therefore created for state-level analysis to avoid double-counting.

3. **Limited External Validation:** The dataset was not independently validated against official electricity utility, weather, or climate records.

4. **Correlation Limitations:** Pearson correlation measures linear relationships and does not establish causation. Relationships may also be influenced by shared trends or mathematical dependencies between variables.

5. **Outlier Detection:** The global IQR method has limitations when applied to variables with different scales or distributions heavily concentrated at zero. Identified outliers should not automatically be treated as errors.

6. **Shortage Distribution:** A large proportion of observations have zero shortage, which limits the usefulness of conventional statistical methods for distinguishing between different levels of positive shortage.

7. **Incomplete Final Year:** The dataset ends on 30 September 2026. Therefore, 2026 represents only the first nine months and should not be directly compared with complete calendar years without accounting for the difference in coverage.

8. **ENSO and Shortage Relationships:** Differences observed across ENSO phases represent associations within the dataset. They should not be interpreted as evidence that ENSO conditions caused electricity shortages.

9. **Shortage Driver Labels:** The shortage driver categories are synthetic scenario labels and should not be interpreted as verified explanations for actual historical electricity shortages.

**Assumptions**

- State-level variables are treated as daily observations rather than being summed across repeated city-category records.
- Average values represent the relevant city-category-date observations unless explicitly identified as state-level daily averages.
- The chronological training and testing split is retained as provided in the dataset.
- No observations were removed solely because they were statistically identified as potential outliers.



## 12. Conclusion
The Exploratory Data Analysis provided a comprehensive overview of electricity demand, allocation, shortages, consumption categories, city-level variations, generation patterns, and climate-related variables within the Maharashtra PowerGrid Intelligence dataset.

The analysis identified important differences in demand and shortage patterns across cities and consumption categories. Agriculture and Industry emerged as the categories with the highest average shortage severity, while Pune and Thane recorded relatively high average city-level shortages.

Time-series analysis revealed variations in electricity demand and generation over the observation period. Correlation analysis highlighted strong relationships between state-level demand and several electricity supply variables, while relationships involving temperature and shortage were comparatively weak.

The analysis also demonstrated the importance of understanding data distributions, repeated state-level observations, zero-heavy variables, and the limitations of statistical outlier detection.

Overall, this phase transformed the cleaned dataset into a collection of analytical findings that can support further investigation through statistical analysis, SQL-based business queries, and interactive Power BI dashboards.

Since the dataset is synthetic, all findings are intended to demonstrate analytical techniques and should not be treated as conclusions about actual Maharashtra electricity operations.