WITH top_customers AS (
    SELECT
        customer_name,
        SUM(sales) AS total_sales,
        SUM(profit) AS total_profit
    FROM superstore
    GROUP BY customer_name
    ORDER BY total_sales DESC
    LIMIT 10
)
SELECT * FROM top_customers;


WITH customer_orders AS (
    SELECT
        customer_id,
        customer_name,
        COUNT(DISTINCT order_id) AS num_of_orders,
        CASE WHEN COUNT(DISTINCT order_id) = 1 THEN 'One-time' ELSE 'Repeat' END AS customer_type
    FROM superstore
    GROUP BY customer_id, customer_name
)
SELECT * FROM customer_orders;
