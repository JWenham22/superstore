WITH shipping_summary AS (
    SELECT
        ship_mode,
        ROUND(AVG(ship_date::DATE - order_date::DATE), 2) AS avg_shipping_days,
        SUM(sales) AS total_sales,
        SUM(profit) AS total_profit,
        ROUND(SUM(profit)::NUMERIC / SUM(sales)::NUMERIC * 100, 2) AS profit_margin_pct
    FROM superstore
    GROUP BY ship_mode
)
SELECT * FROM shipping_summary;


WITH discount_impact AS (
    SELECT
        category,
        sub_category,
        discount,
        SUM(profit) AS total_profit
    FROM superstore
    GROUP BY category, sub_category, discount
    ORDER BY total_profit DESC
)
SELECT * FROM discount_impact;
