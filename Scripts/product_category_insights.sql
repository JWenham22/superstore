WITH category_summary AS (
    SELECT
        category,
        sub_category,
        SUM(sales) AS total_sales,
        SUM(profit) AS total_profit
    FROM superstore
    GROUP BY category, sub_category
)
SELECT * FROM category_summary;


WITH top_products AS (
    SELECT
        product_name,
        SUM(sales) AS total_sales,
        SUM(profit) AS total_profit
    FROM superstore
    GROUP BY product_name
    ORDER BY total_sales DESC
    LIMIT 10
)
SELECT * FROM top_products;


WITH top_profit_products AS (
    SELECT
        product_name,
        SUM(sales) AS total_sales,
        SUM(profit) AS total_profit
    FROM superstore
    GROUP BY product_name
    ORDER BY total_profit DESC
    LIMIT 10
)
SELECT * FROM top_profit_products;
