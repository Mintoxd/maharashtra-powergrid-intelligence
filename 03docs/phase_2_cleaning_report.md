## 1. Missing Value Analysis

### Objective
To identify missing or null values across all columns before performing data cleaning and preparation.

### Methodology
The Pandas functions `isnull().sum()` and `isnull().mean()` were used to calculate missing-value counts and percentages for all 26 columns.

### Findings
- Total records examined: 450,555
- Total columns examined: 26
- Columns containing missing values: 0
- Total missing cells: 0
- Overall missing-value percentage: 0%

### Conclusion
The dataset contains no detectable null values. Therefore, no rows or columns need to be removed, and no missing-value imputation is required at this stage.

Further checks will examine empty strings, invalid categorical values, duplicates, and logical inconsistencies.

**Status: Completed**



## 2. Duplicate Analysis

### Objective
To identify complete duplicate rows and logical duplicate records that could lead to inaccurate analysis and inflated business metrics.

### Methodology
Two duplicate checks were performed using Pandas:

1. Complete duplicate check using `df.duplicated()`.
2. Logical duplicate check using the combination of `date`, `city`, and `category`.

The expected structure of the dataset was also verified by checking the number of records available for each date.

### Findings

| Validation | Result |
|---|---:|
| Complete duplicate rows | 0 |
| Logical duplicate records | 0 |
| Minimum records per date | 105 |
| Maximum records per date | 105 |
| Distinct record-count values | 1 |

### Conclusion
No complete or logical duplicate records were detected.

Every date contains exactly 105 records, corresponding to 15 cities and 7 consumption categories.

No duplicate removal was necessary.

**Status: Completed**



## 3. Data Type Conversion

### Objective
To ensure that dataset columns use appropriate data types for accurate calculations, filtering, sorting, and analysis.

### Initial Observations
The dataset initially contained:
- 7 string columns
- 3 integer columns
- 16 floating-point columns

The `date` column was stored as a string rather than a datetime data type.

### Transformation Performed
The `date` column was converted using Pandas `pd.to_datetime()`.

### Validation Results

| Validation | Result |
|---|---|
| Converted data type | datetime64[us] |
| First date | 2015-01-01 |
| Last date | 2026-09-30 |
| Minimum year | 2015 |
| Maximum year | 2026 |

### Conclusion
The date conversion was successful. The complete date range was preserved, and the column can now support chronological operations and time-based analysis.

No other data types were modified during this task.

**Status: Completed**



## 4. Numerical Validation

Numerical validation was performed to verify the mathematical consistency of important numerical columns and identify discrepancies between recorded and calculated values.

### 4.1 Row-Level Shortage Validation

The relationship between electricity demand, allocated electricity and shortage was checked using:

`shortage_mwh = demand_mwh - allocated_mwh`

Results:
- Total records analysed: 450,555
- Records matching exactly to two decimal places: 437,432
- Records with a difference of 0.01 MWh: 13,123
- Maximum absolute difference: approximately 0.01 MWh
- Records exceeding 0.01 MWh after rounding: 0

The small differences are consistent with rounding of independently calculated values. No records required modification.

### 4.2 Shortage Percentage Validation

The recorded shortage percentage was compared against the calculated value:

`shortage_pct = (shortage_mwh / demand_mwh) × 100`

Results:
- Maximum absolute percentage difference: approximately 0.005 percentage points.
- Records exceeding 0.01 percentage points: 0.

The results indicate that the recorded shortage percentages are consistent with the expected calculation within the accepted tolerance.

### 4.3 State-Level Shortage Validation

The relationship between state electricity demand, total available electricity and state shortage was examined:

`state_shortage_mwh = state_demand_mwh - total_available_mwh`

The calculated state-level shortage was compared with the recorded value using a tolerance of 0.01 MWh.

The validation was used to check mathematical consistency without modifying the original values.

### 4.4 State-Level Consistency Check

The following state-level columns were examined:

- `state_demand_mwh`
- `total_available_mwh`
- `state_shortage_mwh`
- `state_shortage_pct`

The dataset contains 105 records per date, representing 15 cities and 7 consumption categories.

Grouping the dataset by date and checking the number of unique values in each state-level column confirmed that each column had exactly one unique value per date.

This confirms that state-level values are consistently repeated across all records belonging to the same date.

### 4.5 Conclusion

The numerical validation confirmed that the key mathematical relationships in the dataset are consistent within the accepted rounding tolerances.

No numerical values were modified during this process. The original dataset values were retained.



## 5. Categorical Validation

Categorical validation was performed to identify unexpected values, inconsistent labels and irregular category distributions.

### 5.1 Unique Value Inspection

The following categorical columns were examined:

| Column | Unique Values |
|---|---:|
| split | 2 |
| city | 15 |
| category | 7 |
| tier_name | 4 |
| enso_phase | 3 |
| shortage_driver | 6 |

All observed values were consistent with the expected dataset categories. No obvious spelling inconsistencies, unexpected labels or duplicate categories caused by inconsistent naming were identified.

### 5.2 Category Frequency Analysis

Frequency distributions were examined for all categorical columns.

Key observations:
- The dataset contains 421,890 training records and 28,665 testing records.
- Each of the 15 cities contains 30,037 records.
- Each of the 7 consumption categories contains 64,365 records.
- Critical, Essential and Economic priority classifications each contain 128,730 records.
- Deferrable contains 64,365 records.
- All three ENSO phases and all six shortage-driver labels are represented.

The city and consumption category distributions are consistent with the dataset's structure of 105 records per date.

### 5.3 Priority Code Consistency

The numerical `priority_tier` column was compared against the categorical `tier_name` column using a cross-tabulation.

The following mapping was confirmed:

| Priority Code | Priority Name |
|---:|---|
| 1 | Critical |
| 2 | Essential |
| 3 | Economic |
| 4 | Deferrable |

No mismatched priority codes and labels were identified.

### 5.4 Conclusion

Categorical validation confirmed that the observed categories, labels and frequency distributions are consistent with the expected dataset structure.

No categorical values required correction or replacement.



## 6. Range and Logical Validation

Range and logical validation was performed to identify invalid numerical values and inconsistencies between related columns.

### 6.1 Numerical Range Inspection

Minimum and maximum values were examined for important numerical columns.

Key observations:
- Feeder loss index ranged from 8% to 27%.
- Priority tier ranged from 1 to 4.
- Priority weight ranged from 1 to 10.
- Demand and allocation values were positive.
- Shortage values were non-negative.
- Shortage percentages remained within 0–100%.
- Average temperature ranged from 18.2°C to 36.9°C.
- State-level demand and electricity availability were positive.
- State shortage percentage ranged from 0% to 9.71%.

No obviously invalid ranges were identified during the initial screening.

### 6.2 Negative Value Validation

The selected non-negative numerical columns were checked for negative values.

No negative values were found in any of the checked columns.

The ONI climate index was excluded because negative values are valid for this variable.

### 6.3 Allocation and Demand Consistency

The relationship between allocated electricity and electricity demand was examined.

Expected condition:

`allocated_mwh <= demand_mwh`

Results:
- Records where allocation exceeded demand: 0.

All records satisfied the expected relationship.

### 6.4 Shortage Percentage Consistency

Two logical checks were performed:

- Records with zero shortage but non-zero shortage percentage: 0.
- Records with zero state shortage but non-zero state shortage percentage: 0.

Both checks confirmed consistency between shortage quantities and their corresponding percentages.

### 6.5 Conclusion

The range and logical validation checks did not identify any obvious invalid numerical values or inconsistencies.

No records were modified or removed during this stage.



## 7. Final Dataset Validation

A final validation was performed after completing the cleaning and preparation activities to ensure that the dataset retained its expected structure and integrity.

### 7.1 Dataset Structure

- Total records: 450,555
- Total columns: 26
- Dataset dimensions: 450,555 × 26
- All original column names were preserved.

### 7.2 Missing Values and Duplicates

- Total missing values: 0
- Exact duplicate records: 0
- Duplicate date-city-category combinations: 0

### 7.3 Data Types

All columns retained their appropriate data types.

The date column remained in datetime format, numerical columns remained numerical, and categorical columns remained text-based.

### 7.4 Date Range

- Earliest date: 1 January 2015
- Latest date: 30 September 2026
- Total unique dates: 4,291

### 7.5 Final Conclusion

The final validation confirmed that the dataset retained all 450,555 records and 26 original columns.

No missing values, duplicate records or unexpected structural changes were identified.

The dataset is ready to be exported as a cleaned CSV file for subsequent exploratory data analysis, statistical analysis, SQL querying and Power BI development.



## 8. Cleaned Dataset Export

After completing the data cleaning and validation activities, the prepared dataset was exported into a separate CSV file.

### 8.1 Export Details

- Output filename: `maharashtra_electricity_cleaned.csv`
- Output directory: `01Dataset/`
- Export format: CSV
- Total records: 450,555
- Total columns: 26

The original raw dataset was preserved without modification.

### 8.2 Export Verification

The exported CSV file was reloaded into a separate DataFrame to verify its integrity.

| Validation | Result |
|---|---:|
| Exported dataset dimensions | 450,555 × 26 |
| Missing values | 0 |
| Duplicate rows | 0 |
| File existence | Confirmed |

### 8.3 Final Outcome

The cleaned dataset was successfully exported and verified.

It is ready to be used for the next stages of the project, including Exploratory Data Analysis (EDA), statistical analysis, SQL analysis and Power BI dashboard development.