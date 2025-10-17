WITH general_metrics AS (
    SELECT
        SUM(sales) AS total_sales,
        SUM(profit) AS total_profit,
        SUM(quantity) AS total_items_sold,
        ROUND(SUM(profit)::NUMERIC / SUM(sales)::NUMERIC * 100, 2) AS overall_profit_margin
    FROM superstore
)
SELECT * FROM general_metrics;


WITH monthly_trends AS (
    SELECT 
        DATE_TRUNC('month', order_date)::DATE AS order_month,
        SUM(sales) AS total_sales,
        SUM(profit) AS total_profit
    FROM superstore
    GROUP BY order_month
    ORDER BY order_month
)
SELECT * FROM monthly_trends;


WITH yearly_trends AS (
    SELECT 
        DATE_TRUNC('year', order_date)::DATE AS order_year,
        SUM(sales) AS total_sales,
        SUM(profit) AS total_profit
    FROM superstore
    GROUP BY order_year
    ORDER BY order_year
)
SELECT * FROM yearly_trends;
