# Phase 5: SQL Analysis Report

## 1. Introduction

This phase involved analysing the cleaned Maharashtra electricity dataset using SQLite. SQL was used to investigate electricity demand, shortage patterns, geographical differences, consumption categories and temporal trends.

The analysis focused on answering business questions through aggregation, filtering, conditional logic, Common Table Expressions (CTEs), subqueries and window functions.

## 2. SQL Environment and Dataset

- Database: SQLite
- Interface: DB Browser for SQLite
- Main table: `electricity_data`
- Original records: 450,555
- Columns: 26
- State-level records: 4,291 unique dates

A reusable SQL view named `state_daily` was created to prevent repeated state-level observations from being counted multiple times.

## 3. SQL Concepts Applied

The analysis used:

- SELECT, WHERE, IN, ORDER BY and LIMIT
- COUNT, AVG, SUM, MIN and MAX
- GROUP BY and HAVING
- CASE WHEN and conditional classification
- Subqueries and Common Table Expressions
- RANK() and DENSE_RANK()
- LAG() and PARTITION BY
- CREATE VIEW

## 4. Business Questions Analysed

1. Which consumption categories experience the highest average electricity shortage?
2. Which cities have the highest average shortage?
3. Which city-category combinations represent shortage hotspots?
4. How does electricity demand and shortage vary annually?
5. Which months experience higher average shortages?
6. How can state-level shortage severity be classified?
7. How do electricity shortage patterns differ across ENSO phases?
8. How does electricity shortage vary across different demand levels?
9. How does shortage vary by year and month?
10. How do cities rank according to average shortage?
11. How do consumption categories rank according to average shortage?
12. How does average shortage change year over year?
13. Which months rank highest within each year?
14. Which city-category combinations have the highest average shortage?

## 5. Key SQL Findings

- Agriculture recorded the highest category-level average shortage at 27.26 MWh.
- Pune recorded the highest city-level average shortage at 10.47 MWh.
- Pune Industry recorded the highest city-category average shortage at 41.75 MWh.
- October had the highest overall monthly average shortage at 3,551.05 MWh.
- El Niño-labelled observations recorded the highest average state-level shortage among the three ENSO phases.
- High-demand days recorded a higher average shortage than medium- and low-demand days.
- The year-over-year analysis identified substantial fluctuations in average shortage.
- April, May and October frequently appeared among the highest-shortage months.

## 6. SQL View Creation

A reusable view named `state_daily` was created to retain one record per date for state-level variables.

The view contains 4,291 records, compared with 450,555 records in the original table.

This prevents duplicated state-level observations from distorting aggregate calculations.

## 7. Limitations and Assumptions

- The dataset is synthetic and does not represent verified official Maharashtra electricity records.
- State-level variables were repeated across city-category records and required deduplication.
- The 2026 dataset covers January to September only.
- Shortage severity thresholds were analyst-defined.
- ENSO-related patterns indicate associations, not causal relationships.
- SQL findings describe patterns within the available dataset and should not be interpreted as verified real-world electricity-system outcomes.

## 8. Conclusion

SQL analysis provided a structured way to investigate electricity demand and shortage patterns across cities, consumption categories and time periods.

The analysis combined foundational SQL operations with advanced techniques such as CTEs, subqueries and window functions. The resulting findings provide a foundation for the interactive Power BI dashboard in the next phase.