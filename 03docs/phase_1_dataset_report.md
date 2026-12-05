# Phase 1: Dataset Understanding & Initial Exploration

## 1. Project Overview

### Project Title
**Maharashtra PowerGrid Intelligence: Electricity Demand, Distribution, Shortage & Renewable Energy Analytics**

### Project Objective
The objective of this project is to analyse electricity demand, allocation, consumption patterns, distribution shortages and energy generation trends across selected cities in Maharashtra.

The project aims to identify meaningful patterns and relationships through exploratory data analysis, statistical techniques, SQL-based analysis and interactive Power BI dashboards.

### Analytical Scope
The project focuses on two primary areas:

- **Data Analytics:** Data cleaning, exploratory analysis, SQL querying, business intelligence and dashboard development.
- **Data Science Fundamentals:** Statistical analysis, correlation analysis, trend investigation, outlier detection and hypothesis testing.

### Technology Stack
- Python
- Pandas
- NumPy
- Matplotlib
- Seaborn
- SQL
- Microsoft Power BI
- Jupyter Notebook

### Dataset Nature
The dataset used in this project is synthetically generated. It is intended for analytical practice and demonstration purposes.

Its values and simulated scenarios must not be interpreted as verified electricity statistics or official records published by the Maharashtra government or electricity authorities.



## 2. Dataset Description and Structure

### 2.1 Dataset Overview

| Attribute | Details |
|---|---|
| Dataset Name | maharashtra_electricity_2015_2026.csv |
| Total Records | 450,555 |
| Total Columns | 26 |
| Geographic Coverage | 15 cities in Maharashtra |
| Consumption Categories | 7 |
| Date Range | 01 January 2015 – 30 September 2026 |
| Total Distinct Dates | 4,291 |
| Dataset Type | Synthetic / Simulated |
| Data Granularity | Daily, city-wise and consumption-category-wise |

### 2.2 Dataset Dimensions

The dataset contains 450,555 records and 26 columns.

Each record represents electricity-related information for a particular city, consumption category and date.

The dataset follows a structured daily format:

- 15 cities
- 7 consumption categories per city
- 105 records per date
- 4,291 distinct dates

The total number of records is consistent with this structure:

15 × 7 × 4,291 = 450,555 records.

### 2.3 Geographic Coverage

The dataset covers the following 15 cities:

1. Ahilyanagar
2. Akola
3. Amravati
4. Chh. Sambhajinagar
5. Jalgaon
6. Kolhapur
7. Latur
8. Mumbai
9. Nagpur
10. Nanded
11. Nashik
12. Pune
13. Sangli
14. Solapur
15. Thane

Each city contains 30,037 records.

### 2.4 Consumption Categories

The dataset contains seven electricity consumption categories:

1. Hospitals
2. Public water works
3. Educational institutions
4. Residential
5. Commercial
6. Industry
7. Agriculture

Each category contains 64,365 records.

### 2.5 Date Coverage

The dataset covers the period from 01 January 2015 to 30 September 2026.

It contains 4,291 distinct dates, with exactly 105 records for every date.

This indicates consistent daily coverage across all city-category combinations.



## 3. Data Types and Column Classification

### 3.1 Data Type Distribution

The dataset contains 26 columns distributed across three Python data types.

| Data Type | Number of Columns |
|---|---:|
| String (`str`) | 7 |
| Integer (`int64`) | 3 |
| Float (`float64`) | 16 |
| **Total** | **26** |

### 3.2 Column Classification

The 26 columns can be organised into five analytical groups.

| Group | Columns | Purpose |
|---|---|---|
| Identification and Classification | date, split, city, category, priority_tier, tier_name, priority_weight | Identifies records and classifies consumption |
| Demand and Distribution | demand_mwh, allocated_mwh, shortage_mwh, shortage_pct, feeder_loss_index_pct | Analyses electricity demand, allocation and shortages |
| Climate and Environment | oni, enso_phase, avg_temp_c | Supports climate-related analysis |
| State-Level Electricity Metrics | state_demand_mwh, total_available_mwh, state_shortage_mwh, state_shortage_pct, shortage_driver | Analyses overall state-level electricity conditions |
| Generation and Procurement | thermal_mwh, gas_nuclear_mwh, hydro_mwh, solar_mwh, wind_mwh, central_purchase_mwh | Examines electricity generation and procurement sources |

### 3.3 Initial Data Type Observations

- The `date` column is currently stored as a string rather than a datetime data type.
- Numerical measurements are stored using integer and floating-point data types.
- Categorical columns such as `city`, `category`, `tier_name` and `enso_phase` are stored as strings.
- Date conversion and any required data type optimisation will be considered during the data cleaning and preparation phase.

### 3.4 Data Granularity

The primary analytical granularity is daily, city-wise and consumption-category-wise.

Each date contains 105 records, representing 15 cities across 7 consumption categories.

Some state-level metrics are repeated across all 105 records for the same date. These fields must be handled carefully during aggregation to prevent double-counting.



## 4. Train-Test Split Analysis

### 4.1 Split Distribution

The dataset contains two partitions: `train` and `test`.

| Split | Records | Start Date | End Date |
|---|---:|---|---|
| Train | 421,890 | 01 January 2015 | 31 December 2025 |
| Test | 28,665 | 01 January 2026 | 30 September 2026 |
| **Total** | **450,555** | **01 January 2015** | **30 September 2026** |

### 4.2 Split Characteristics

The dataset follows a chronological partitioning approach.

- The training partition contains records from 2015 through 2025.
- The testing partition contains records from January through September 2026.
- No overlap was observed between the two date ranges.
- The partition preserves the chronological order of the records.

### 4.3 Analytical Considerations

Although the dataset contains a train-test split, this project primarily focuses on descriptive and diagnostic analytics rather than predictive machine learning.

Therefore, the split will not automatically be treated as a model-training requirement.

Its usefulness for time-based comparisons and analytical reporting will be evaluated during subsequent project phases.



## 5. Geographic and Categorical Distribution

### 5.1 City Distribution

The dataset contains 15 cities, with each city contributing exactly 30,037 records.

| Attribute | Value |
|---|---:|
| Total Cities | 15 |
| Records per City | 30,037 |
| Total Records | 450,555 |

The equal record distribution indicates consistent coverage across all cities.

### 5.2 Consumption Category Distribution

The dataset contains seven consumption categories, each contributing exactly 64,365 records.

| Attribute | Value |
|---|---:|
| Total Categories | 7 |
| Records per Category | 64,365 |
| Total Records | 450,555 |

### 5.3 Priority Classification

The dataset contains four priority classifications.

| Priority Tier | Tier Name | Records |
|---|---|---



## 6. Statistical Overview

### 6.1 Descriptive Statistics

An initial statistical examination was performed using Pandas' `describe()` function.

The analysis covered numerical columns, including electricity demand, allocation, shortages, generation sources and environmental indicators.

Selected observations are presented below.

| Variable | Mean | Median | Minimum | Maximum |
|---|---:|---:|---:|---:|
| Demand (MWh) | 2,529.18 | 1,085.60 | 0.35 | 29,920.72 |
| Allocation (MWh) | 2,522.43 | 1,076.74 | 0.35 | 29,906.22 |
| Shortage (MWh) | 6.76 | 0.00 | 0.00 | 2,033.80 |
| Shortage (%) | 0.36 | 0.00 | 0.00 | 90.00 |
| Average Temperature (°C) | 27.23 | 26.90 | 18.20 | 36.90 |
| State Demand (MWh) | 496,381.53 | 490,007.00 | 366,890.00 | 677,247.00 |
| State Shortage (MWh) | 1,326.13 | 0.00 | 0.00 | 56,892.00 |
| State Shortage (%) | 0.26 | 



## 7. Structural Observations

### 7.1 Daily Record Structure

The dataset contains exactly 105 records for every date.

This corresponds to:

15 cities × 7 consumption categories = 105 records per day.

Across 4,291 dates, this produces 450,555 records.

### 7.2 Repeated State-Level Metrics

The following columns were examined for repeated values across daily records:

- `state_demand_mwh`
- `total_available_mwh`
- `state_shortage_mwh`

Each of these columns contains exactly one unique value per date, repeated across all 105 city-category records for that date.

This confirms that these metrics represent daily state-level information rather



## 8. Initial Data Quality Observations

### 8.1 Missing Values

An initial inspection using `df.info()` showed that all 26 columns contain 450,555 non-null records.

No missing values were identified during this initial inspection.

### 8.2 Data Type Considerations

The `date` column is currently stored as a string.

Conversion to a proper datetime format will be required for time-based analysis.

Other data types will be reviewed during the data preparation phase to determine whether optimisation is necessary.

### 8.3 Dataset Consistency

Initial structural checks identified the following:

- Every date contains exactly 105 records.
- All 15 cities have equal record counts.
- All seven consumption categories have equal record counts.
- All 105 city-category combinations are represented for every date.
- The train-test split follows chronological order.
- Selected state-level metrics are consistently repeated across records belonging to the same date.

### 8.4 Potential Areas for Further Investigation

The following areas require additional validation:

1. Verify whether `demand_mwh - allocated_mwh` equals `shortage_mwh`.
2. Verify the calculation of `shortage_pct` and `state_shortage_pct`.
3. Investigate zero-shortage observations.
4. Examine extreme values and potential outliers.
5. Check categorical relationships and classification consistency.
6. Verify the relationship between electricity generation sources and total available electricity.
7. Investigate whether any duplicate records exist.

### 8.5 Important Limitation

The absence of missing values and the presence of a balanced dataset do not automatically establish data accuracy.

Additional validation is required to establish numerical consistency, logical correctness and the reliability of calculated fields.



## 9. Dataset Limitations and Assumptions

### 9.1 Synthetic Dataset

The dataset is synthetically generated and does not represent verified operational records from Maharashtra's electricity authorities.

Consequently, its values, trends and simulated shortage scenarios should be treated as analytical examples rather than factual historical electricity statistics.

### 9.2 Geographic Coverage

The dataset covers 15 selected cities in Maharashtra.

It does not necessarily represent every district, town or geographical region in the state.

### 9.3 Time Coverage

The dataset covers January 2015 through September 2026.

The final year contains only nine months of observations and should not be directly compared with complete calendar years without accounting for the difference in coverage.

### 9.4 Data Granularity

The primary records are organised by date, city and consumption category.

State-level metrics are repeated across city-category records and require separate aggregation logic.

### 9.5 Simulated Shortage Drivers

The `shortage_driver` column contains predefined scenario labels.

These labels must not be treated as independently verified explanations for real-world electricity shortages.

### 9.6 Analytical Assumptions

The following assumptions will guide subsequent analysis:

- Each row represents one daily city-category observation.
- Each date contains 15 cities and seven consumption categories.
- State-level metrics are treated as daily aggregate values.
- The dataset's numerical values and classifications are interpreted within the context of its synthetic nature.
- Any derived metrics will be validated against their underlying calculation logic before being used in dashboards or reports.



## 10. Phase 1 Conclusion

The initial dataset exploration established a comprehensive understanding of the structure, coverage and characteristics of the Maharashtra electricity dataset.

The following activities were completed:

- Examined the dataset dimensions and column structure.
- Identified all 26 columns and their data types.
- Investigated the date range and chronological split.
- Examined city-wise and category-wise record distributions.
- Verified the completeness of city-category combinations.
- Investigated categorical classifications.
- Identified repeated state-level metrics.
- Examined initial descriptive statistics.
- Documented preliminary data-quality observations.
- Identified dataset limitations and analytical assumptions.
- Created a preliminary data dictionary.

### Key Findings

1. The dataset contains 450,555 records and 26 columns.
2. It covers 15 cities and seven electricity consumption categories.
3. It contains 4,291 distinct dates from January 2015 to September 2026.
4. Every date contains exactly 105 city-category records.
5. The city-category structure is complete and balanced.
6. Selected state-level metrics are repeated across daily records.
7. The date column requires conversion to a datetime data type.
8. Further numerical and logical validation is necessary before analysis.

### Phase Outcome

Phase 1, Dataset Understanding and Initial Exploration, has been completed.

The findings and documentation produced during this phase will serve as the foundation for subsequent data cleaning, preparation and exploratory analysis.