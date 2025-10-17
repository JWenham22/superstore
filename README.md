# Superstore Dashboard

> A Power BI project analyzing Superstore sales, profit, and discount performance using SQL and PostgreSQL.


## Introduction

This project presents a **Power BI dashboard** built using the *Superstore* dataset to analyze key business metrics including **sales, profit, items sold, and profit margin** across various dimensions such as category, state, and shipping mode.

The Dashboard is designed with two pages:

- **Main Dashboard:** Provides an executive overview of total sales, profitability, and operational performance through clean KPI cards, category comparisons, and trend visuals.

- **Deep Dive Page:** Focuses on detailed product, customer, and discount insights — highlighting top-performing items, repeat customer behavior, and the relationship between discounts and profit.

Developed using SQL queries for data aggregation and Power BI for visualization, this project demonstrates **data cleaning, modeling, and storytelling** through professional visual design and clear business insights.

## Skills/Tools Showcased

- **Power BI** - Building a dashboard with visuals and slicers.

- **SQL / Data Querying** - Extracting and manipulating data for analysis.

- **Postgres** - Used as the main database system for storing and querying the Superstore dataset efficiently.

- **DBeaver** - Served as the SQL client for writing, testing, and managing queries in a user-friendly interface.

- **Excel / CSV Handling** - Data cleaning and transformation as well as preparing raw datasets for Power BI and SQL.

- **Data Visualization** - Designing charts, cards and trend analysis visuals.

- **Dashboard Design** - Structuring information for clarity and usability.

- **Problem Solving** - Interpreting data anomalies and handling missing values.

## Dashboard Overview

*This report is split into two different pages to provide both a high-level summary and a detailed analysis.*

### Page 1: Main Dashboard Page

![Superstore Dashboard Main Page](/images/superstore_dashboard_main_page.PNG)

The Main Dashboard provides a high-level overview of Superstore’s performance, highlighting total sales, profit, items sold, and average profit margin. It includes visual breakdowns by category, state, and shipping mode, along with sales and profit trends over time for a clear picture of overall business health.

### Page 2: Deep Dive Page

![Superstore Dashboard Deep Dive Page](/images/superstore_dashboard_deep_dive.PNG)

The **Deep Dive Page** explores detailed insights behind overall performance, focusing on product, customer, and discount data. It highlights the top 10 products by sales and profit, compares repeat versus one-time customer behavior, and visualizes how discounts impact profitability for deeper business understanding.

## Data Preparation (SQL)

The data preparation process involved cleaning and aggregating the Superstore dataset using **PostgreSQL** to create metrics for visualization in Power BI. Below are a few examples of the SQL queries I wrote to calculate sales, profit, shipping efficiency, and state-level performance.

### General Metrics

```sql
WITH general_metrics AS (
    SELECT
        SUM(sales) AS total_sales,
        SUM(profit) AS total_profit,
        SUM(quantity) AS total_items_sold,
        ROUND(SUM(profit)::NUMERIC / SUM(sales)::NUMERIC * 100, 2) AS overall_profit_margin
    FROM superstore
)
SELECT * FROM general_metrics;
```

### Shipping Summary

```sql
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
```

### State Summary

```sql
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
```

## Conclusion & Business Recommendations

The analysis revealed that several products with **high sales but heavy discounts** are generating **negative profit margins**, meaning Superstore is losing money on these items despite strong sales performance. Excessive discounting has eroded profitability, especially in categories where profit margins are already low. To improve overall performance, these products should be **reviewed for pricing adjustments** or **removed from the catalog**, while discount strategies should be **optimized to protect profit margins** and ensure sustainable growth.