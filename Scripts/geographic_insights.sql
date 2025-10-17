WITH region_summary AS (
    SELECT 
        region,
        SUM(sales) AS total_sales,
        SUM(profit) AS total_profit
    FROM superstore
    GROUP BY region
    ORDER BY total_sales DESC
)
SELECT * FROM region_summary;


WITH state_summary AS (
    SELECT 
        state,
        SUM(sales) AS total_sales,
        SUM(profit) AS total_profit,
        ROUND(SUM(profit)::NUMERIC / SUM(sales)::NUMERIC * 100, 2) AS profit_margin_pct
    FROM superstore
    GROUP BY state
    ORDER BY total_sales DESC
)
SELECT * FROM state_summary;


WITH state_margin AS (
    SELECT 
        state,
        ROUND(SUM(profit)::NUMERIC / SUM(sales)::NUMERIC * 100, 2) AS profit_margin_pct
    FROM superstore
    GROUP BY state
    ORDER BY profit_margin_pct DESC
)
SELECT * FROM state_margin;
