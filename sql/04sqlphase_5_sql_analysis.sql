-- Q1: Category-wise Electricity Demand and Shortage

SELECT
    category,
    COUNT(*) AS total_records,
    ROUND(AVG(demand_mwh), 2) AS avg_demand_mwh,
    ROUND(AVG(shortage_mwh), 2) AS avg_shortage_mwh,
    ROUND(MAX(shortage_mwh), 2) AS maximum_shortage_mwh
FROM electricity_data
GROUP BY category
ORDER BY avg_shortage_mwh DESC;



-- Q2: City-wise Electricity Demand and Shortage

SELECT
    city,
    COUNT(*) AS total_records,
    ROUND(AVG(demand_mwh), 2) AS avg_demand_mwh,
    ROUND(AVG(shortage_mwh), 2) AS avg_shortage_mwh,
    ROUND(MAX(shortage_mwh), 2) AS maximum_shortage_mwh
FROM electricity_data
GROUP BY city
ORDER BY avg_shortage_mwh DESC;



-- Q3: Identify City-Category Shortage Hotspots

SELECT
    city,
    category,
    COUNT(*) AS total_records,
    ROUND(AVG(shortage_mwh), 2) AS avg_shortage_mwh,
    ROUND(MAX(shortage_mwh), 2) AS maximum_shortage_mwh
FROM electricity_data
GROUP BY city, category
HAVING AVG(shortage_mwh) > 20
ORDER BY avg_shortage_mwh DESC;



-- Q4: Annual Electricity Demand and Shortage Trends

SELECT
    strftime('%Y', date) AS year,
    ROUND(AVG(state_demand_mwh), 2) AS avg_state_demand_mwh,
    ROUND(AVG(state_shortage_mwh), 2) AS avg_state_shortage_mwh,
    ROUND(MAX(state_shortage_mwh), 2) AS maximum_state_shortage_mwh,
    ROUND(AVG(state_shortage_pct), 2) AS avg_shortage_pct
FROM (
    SELECT DISTINCT
        date,
        state_demand_mwh,
        state_shortage_mwh,
        state_shortage_pct
    FROM electricity_data
)
GROUP BY strftime('%Y', date)
ORDER BY year;



-- Q5: Monthly Electricity Demand and Shortage Patterns

SELECT
    strftime('%m', date) AS month_number,
    CASE strftime('%m', date)
        WHEN '01' THEN 'January'
        WHEN '02' THEN 'February'
        WHEN '03' THEN 'March'
        WHEN '04' THEN 'April'
        WHEN '05' THEN 'May'
        WHEN '06' THEN 'June'
        WHEN '07' THEN 'July'
        WHEN '08' THEN 'August'
        WHEN '09' THEN 'September'
        WHEN '10' THEN 'October'
        WHEN '11' THEN 'November'
        WHEN '12' THEN 'December'
    END AS month,
    COUNT(*) AS total_days,
    ROUND(AVG(state_demand_mwh), 2) AS avg_demand_mwh,
    ROUND(AVG(state_shortage_mwh), 2) AS avg_shortage_mwh,
    ROUND(AVG(state_shortage_pct), 2) AS avg_shortage_pct
FROM (
    SELECT DISTINCT
        date,
        state_demand_mwh,
        state_shortage_mwh,
        state_shortage_pct
    FROM electricity_data
)
GROUP BY month_number
ORDER BY month_number;



-- Q6: Classify State-Level Shortage Severity

SELECT
    CASE
        WHEN state_shortage_pct = 0 THEN 'No Shortage'
        WHEN state_shortage_pct < 1 THEN 'Low Shortage'
        WHEN state_shortage_pct < 3 THEN 'Moderate Shortage'
        WHEN state_shortage_pct < 5 THEN 'High Shortage'
        ELSE 'Critical Shortage'
    END AS shortage_severity,

    COUNT(*) AS number_of_days,

    ROUND(
        AVG(state_shortage_pct), 2
    ) AS avg_shortage_pct,

    ROUND(
        MAX(state_shortage_pct), 2
    ) AS maximum_shortage_pct

FROM (
    SELECT DISTINCT
        date,
        state_shortage_pct
    FROM electricity_data
)

GROUP BY shortage_severity
ORDER BY avg_shortage_pct;



-- Q7: Electricity Demand and Shortage by ENSO Phase

SELECT
    enso_phase,
    COUNT(*) AS total_days,
    ROUND(AVG(state_demand_mwh), 2) AS avg_demand_mwh,
    ROUND(AVG(state_shortage_mwh), 2) AS avg_shortage_mwh,
    ROUND(AVG(state_shortage_pct), 2) AS avg_shortage_pct,
    ROUND(MAX(state_shortage_mwh), 2) AS maximum_shortage_mwh

FROM (
    SELECT DISTINCT
        date,
        enso_phase,
        state_demand_mwh,
        state_shortage_mwh,
        state_shortage_pct
    FROM electricity_data
)

GROUP BY enso_phase
ORDER BY avg_shortage_mwh DESC;



-- Q8: Electricity Demand vs Available Supply

SELECT
    CASE
        WHEN state_demand_mwh < 450000 THEN 'Low Demand'
        WHEN state_demand_mwh < 550000 THEN 'Medium Demand'
        ELSE 'High Demand'
    END AS demand_category,

    COUNT(*) AS total_days,

    ROUND(AVG(state_demand_mwh), 2) AS avg_demand_mwh,

    ROUND(AVG(total_available_mwh), 2) AS avg_available_mwh,

    ROUND(AVG(state_shortage_mwh), 2) AS avg_shortage_mwh,

    ROUND(AVG(state_shortage_pct), 2) AS avg_shortage_pct

FROM (
    SELECT DISTINCT
        date,
        state_demand_mwh,
        total_available_mwh,
        state_shortage_mwh,
        state_shortage_pct
    FROM electricity_data
)

GROUP BY demand_category
ORDER BY avg_demand_mwh;



-- Q9: Year-wise and Month-wise Electricity Shortage

SELECT
    strftime('%Y', date) AS year,
    strftime('%m', date) AS month_number,

    ROUND(AVG(state_shortage_mwh), 2) AS avg_shortage_mwh,

    ROUND(AVG(state_shortage_pct), 2) AS avg_shortage_pct,

    ROUND(MAX(state_shortage_mwh), 2) AS maximum_shortage_mwh

FROM (
    SELECT DISTINCT
        date,
        state_shortage_mwh,
        state_shortage_pct
    FROM electricity_data
)

GROUP BY
    strftime('%Y', date),
    strftime('%m', date)

ORDER BY
    year,
    month_number;



-- Q10: Rank Cities by Average Electricity Shortage

WITH city_analysis AS (
    SELECT
        city,
        ROUND(AVG(shortage_mwh), 2) AS avg_shortage_mwh
    FROM electricity_data
    GROUP BY city
)

SELECT
    city,
    avg_shortage_mwh,
    RANK() OVER (
        ORDER BY avg_shortage_mwh DESC
    ) AS shortage_rank
FROM city_analysis
ORDER BY shortage_rank;



-- Q11: Rank Consumption Categories by Average Shortage

WITH category_analysis AS (
    SELECT
        category,
        ROUND(AVG(shortage_mwh), 2) AS avg_shortage_mwh
    FROM electricity_data
    GROUP BY category
)

SELECT
    category,
    avg_shortage_mwh,
    DENSE_RANK() OVER (
        ORDER BY avg_shortage_mwh DESC
    ) AS shortage_rank
FROM category_analysis
ORDER BY shortage_rank;



-- Q12: Year-over-Year Change in State Electricity Shortage

WITH yearly_shortage AS (
    SELECT
        strftime('%Y', date) AS year,
        ROUND(AVG(state_shortage_mwh), 2) AS avg_shortage_mwh
    FROM (
        SELECT DISTINCT
            date,
            state_shortage_mwh
        FROM electricity_data
    )
    GROUP BY strftime('%Y', date)
)

SELECT
    year,
    avg_shortage_mwh,
    LAG(avg_shortage_mwh) OVER (
        ORDER BY year
    ) AS previous_year_shortage,
    ROUND(
        avg_shortage_mwh - LAG(avg_shortage_mwh) OVER (
            ORDER BY year
        ), 2
    ) AS shortage_change_mwh
FROM yearly_shortage
ORDER BY year;



-- Q13: Rank Months by Electricity Shortage Within Each Year

WITH monthly_shortage AS (
    SELECT
        strftime('%Y', date) AS year,
        strftime('%m', date) AS month,
        ROUND(AVG(state_shortage_mwh), 2) AS avg_shortage_mwh
    FROM (
        SELECT DISTINCT
            date,
            state_shortage_mwh
        FROM electricity_data
    )
    GROUP BY
        strftime('%Y', date),
        strftime('%m', date)
)

SELECT
    year,
    month,
    avg_shortage_mwh,
    RANK() OVER (
        PARTITION BY year
        ORDER BY avg_shortage_mwh DESC
    ) AS monthly_rank
FROM monthly_shortage
ORDER BY year, monthly_rank;



-- Q14: Rank City-Category Combinations by Average Shortage

WITH city_category_analysis AS (
    SELECT
        city,
        category,
        ROUND(AVG(shortage_mwh), 2) AS avg_shortage_mwh
    FROM electricity_data
    GROUP BY city, category
)

SELECT
    city,
    category,
    avg_shortage_mwh,
    DENSE_RANK() OVER (
        ORDER BY avg_shortage_mwh DESC
    ) AS shortage_rank
FROM city_category_analysis
ORDER BY shortage_rank
LIMIT 15;