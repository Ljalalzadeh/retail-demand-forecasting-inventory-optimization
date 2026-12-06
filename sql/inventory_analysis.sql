-- Retail Inventory Business Analytics
-- Database: SQLite

-- 1. Dataset overview

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT item) AS total_products,
    COUNT(DISTINCT start_day) AS total_periods,
    COUNT(DISTINCT policy) AS total_policies
FROM inventory_results;


-- 2. Inventory performance KPIs

SELECT
    policy,
    COUNT(*) AS evaluations,
    SUM(cost) AS total_cost,
    ROUND(AVG(cost), 2) AS average_cost,
    SUM(shortage) AS total_shortage,
    SUM(overage) AS total_overage,
    ROUND(
        100.0 * (
            1.0 - SUM(shortage) /
            NULLIF(SUM(actual_sales), 0)
        ), 2
    ) AS fill_rate
FROM inventory_results
GROUP BY policy
ORDER BY total_cost;


-- 3. Best policy for each product

WITH product_costs AS (
    SELECT
        item,
        policy,
        SUM(cost) AS total_cost
    FROM inventory_results
    GROUP BY item, policy
),
ranked_policies AS (
    SELECT
        item,
        policy,
        total_cost,
        DENSE_RANK() OVER (
            PARTITION BY item
            ORDER BY total_cost
        ) AS policy_rank
    FROM product_costs
)
SELECT
    item,
    policy,
    total_cost
FROM ranked_policies
WHERE policy_rank = 1
ORDER BY item;


-- 4. Cost savings by product

WITH product_comparison AS (
    SELECT
        item,
        SUM(
            CASE
                WHEN policy = 'Previous 28-Day Sales'
                THEN cost ELSE 0
            END
        ) AS baseline_cost,
        SUM(
            CASE
                WHEN policy = 'Forecast-Based Newsvendor'
                THEN cost ELSE 0
            END
        ) AS optimized_cost
    FROM inventory_results
    GROUP BY item
)
SELECT
    item,
    baseline_cost,
    optimized_cost,
    baseline_cost - optimized_cost AS cost_saving,
    ROUND(
        100.0 * (baseline_cost - optimized_cost) /
        NULLIF(baseline_cost, 0), 2
    ) AS saving_percentage
FROM product_comparison
ORDER BY cost_saving DESC;


-- 5. Sensitivity analysis

SELECT
    Shortage_Cost,
    Overage_Cost,
    Policy,
    Total_Cost,
    Average_Cost
FROM sensitivity_analysis
ORDER BY Shortage_Cost, Total_Cost;
