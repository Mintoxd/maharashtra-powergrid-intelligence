# Maharashtra PowerGrid Intelligence
### Electricity Demand, Distribution, Shortage & Renewable Energy Analytics

## Project Overview

Maharashtra PowerGrid Intelligence is an end-to-end data analytics project focused on exploring electricity demand, availability, consumption patterns, distribution shortages, and energy-source contributions across Maharashtra.

The project uses data analytics, statistical techniques, SQL, and Power BI to identify patterns, compare consumption categories, analyse geographical variations, and explore relationships between electricity demand and environmental indicators.

**Important:** This project uses a synthetic dataset created for analytical and educational purposes. It does not contain official Maharashtra government electricity records, and its findings should not be interpreted as actual electricity-system statistics.

## Project Objectives

- Analyse electricity demand and availability patterns.
- Identify cities and consumption categories with higher average shortages.
- Examine monthly, yearly, and seasonal shortage trends.
- Apply statistical methods to investigate relationships and differences.
- Use SQL to answer business-oriented analytical questions.
- Explore electricity-source contributions and renewable generation.
- Develop an interactive Power BI dashboard.

## Dataset Overview

| Attribute | Description |
|---|---|
| Total Records | 450,555 |
| Total Columns | 26 |
| Geographic Coverage | 15 cities in Maharashtra |
| Consumption Categories | 7 |
| Date Range | January 2015 – September 2026 |
| Data Frequency | Daily |
| Dataset Type | Synthetic |

The dataset contains city-level and category-level electricity measurements, alongside state-level demand, availability, shortage, energy-source, temperature, and ENSO-related variables.

State-level measurements are repeated across city-category records in the original dataset. These variables were deduplicated into a separate daily table for accurate state-level analysis.

## Tools & Technologies

- **Python:** Data cleaning, exploratory data analysis, and statistical analysis.
- **Pandas & NumPy:** Data manipulation and numerical computation.
- **Matplotlib & Seaborn:** Data visualisation.
- **SciPy:** Statistical testing.
- **SQLite / DB Browser for SQLite:** SQL-based analysis.
- **Microsoft Power BI:** Interactive dashboards, data modelling, and DAX measures.
- **Jupyter Notebook:** Analysis workflow and documentation.

## Project Workflow

### 1. Dataset Understanding
- Dataset structure and dimensionality.
- Column classification and data types.
- Geographic and categorical distribution.
- Initial data quality assessment.

### 2. Data Cleaning & Preparation
- Missing-value and duplicate checks.
- Date and data-type validation.
- Data consistency and formula checks.
- Preparation of the cleaned dataset.

### 3. Exploratory Data Analysis
- Demand and shortage distributions.
- City-wise and category-wise comparisons.
- Time-series and seasonal analysis.
- Demand, availability, and shortage relationships.
- Correlation analysis.

### 4. Statistical Analysis
- Descriptive statistics.
- Skewness and kurtosis.
- Confidence interval estimation.
- Welch's independent t-test.
- One-way ANOVA.
- Pearson correlation analysis.

### 5. SQL Analysis
Fourteen analytical queries using:
- Filtering and aggregation.
- GROUP BY and HAVING.
- CASE expressions.
- Common Table Expressions (CTEs).
- Subqueries.
- Window functions.
- RANK(), DENSE_RANK(), and LAG().

### 6. Power BI Dashboard Development
An interactive dashboard consisting of four pages:

**Page 1: Executive Overview**
- Electricity demand and availability KPIs.
- Average shortage indicators.
- Monthly demand versus availability.
- Daily shortage trends.
- City and category comparisons.

**Page 2: City & Category Analysis**
- City-wise shortage comparisons.
- Consumption-category analysis.
- City-category shortage hotspots.
- Demand versus shortage scatter analysis.
- City-category matrix.

**Page 3: Shortage Trends**
- Year-wise shortage analysis.
- Monthly shortage patterns.
- Year-month shortage heatmap.
- Shortage severity distribution.
- Monthly shortage percentage trend.

**Page 4: Energy & Environmental Analysis**
- Electricity-source contribution.
- Renewable energy generation.
- Solar generation trends.
- Temperature versus electricity demand.
- Electricity shortage across ENSO phases.

## Dashboard Preview

### 1. Executive Overview
![Executive Overview](images/dashboard_overview.png)

### 2. City & Category Analysis
![City and Category Analysis](images/city_category_analysis.png)

### 3. Electricity Shortage Trends
![Electricity Shortage Trends](images/shortage_trends.png)

### 4. Energy & Environmental Analysis
![Energy and Environmental Analysis](images/energy_environmental_analysis.png)

## Key Analytical Findings

The following findings are derived from the synthetic dataset:

- Average daily state electricity demand: approximately **496,382 MWh**.
- Average daily electricity availability: approximately **508,246 MWh**.
- Average daily state shortage: approximately **1,326 MWh**.
- Average state shortage percentage: approximately **0.26%**.
- Recorded shortage on 501 out of 4,291 days.
- Pune recorded the highest average city-level shortage at approximately 10.47 MWh per city-category observation.
- Agriculture recorded the highest average category-level shortage at approximately 27.26 MWh per city-category observation.
- October recorded the highest average state-level monthly shortage.
- Statistical analysis identified differences in average shortage across ENSO phases, but these associations do not establish causation.

## Repository Structure

```text
Maharashtra-PowerGrid-Intelligence/
│
├── 01Dataset/
│   └── maharashtra_electricity_cleaned.zip
│
├── 02notebooks/
│   ├── 03eda.ipynb
│   └── 04statistical_analysis.ipynb
│
├── 03docs/
│   ├── data_dictionary_preliminary.csv
│   ├── phase_1_dataset_report.md
│   ├── phase_2_cleaning_report.md
│   ├── phase_3_eda_report.md
│   ├── phase_4_statistical_analysis_report.md
│   ├── phase_5_sql_analysis_report.md
│   └── confidence_intervals.csv
│
├── sql/
│   └── phase_5_sql_analysis.sql
│
├── powerbi/
│   └── maharashtra_powergrid_dashboard.pbix
│
├── .gitignore
└── README.md
```

### Dataset Setup

The cleaned dataset is provided as a compressed ZIP archive to keep the repository lightweight.

Before running the Python notebooks:

1. Download `maharashtra_electricity_cleaned.zip` from the `01Dataset` folder.
2. Extract the ZIP archive inside the `01Dataset` folder.
3. Ensure the extracted file is named `maharashtra_electricity_cleaned.csv`.

The notebooks use this extracted CSV file as their input dataset.


## Limitations & Assumptions

- The dataset is synthetic and does not represent actual government or utility records.
- Shortage-driver labels are synthetic scenario labels and should not be interpreted as verified historical causes.
- State-level variables are repeated across city-category records and must be analysed at the daily state level to avoid double-counting.
- The year 2026 contains data only through September.
- Statistical associations and correlations do not establish causation.
- Daily observations may exhibit temporal dependence, which can affect conventional statistical test assumptions.
- Shortage severity thresholds are analyst-defined categories.

## Project Purpose

This project demonstrates practical skills in data preparation, exploratory analysis, statistical investigation, SQL querying, data modelling, and interactive dashboard development.

It is intended as a portfolio project demonstrating the application of data analytics techniques to an electricity-sector business problem.