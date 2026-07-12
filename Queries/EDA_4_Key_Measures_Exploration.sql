/*
===============================================================================
Measures Exploration (Key Metrics)
===============================================================================
Purpose:
    - To calculate aggregated metrics (e.g., totals, averages) for quick insights.
    - To identify overall trends or spot anomalies.

SQL Functions Used:
    - COUNT(), SUM(), AVG()
===============================================================================
*/

-- Find Total Sales
SELECT 
    SUM(sales_amount) AS total_sales
FROM gold.fact_sales;

-- Find how many items were sold
SELECT 
    SUM(quantity) AS total_items_sold
FROM gold.fact_sales;

-- Find Average selling price per item
SELECT 
    AVG (price) AS average_price
FROM gold.fact_sales;

-- Find total number of orders
SELECT
    COUNT( DISTINCT order_number) AS total_orders
FROM gold.fact_sales;

-- Find total number of products
SELECT
    COUNT( DISTINCT product_key) AS total_products
FROM gold.dim_products;

-- Find total numbe of customers
SELECT 
    COUNT( DISTINCT customer_key) AS total_customers
FROM gold.dim_customers;

-- Find total of numbers that has placed an order 
SELECT 
    COUNT( DISTINCT customer_key) AS total_customers
FROM gold.fact_sales;

-- Generate a Report of all key metrics 

SELECT 
    'Total Sales' AS measure,
    SUM(sales_amount) AS value
FROM gold.fact_sales
UNION ALL
SELECT 
    'Total Items Sold' AS measure,
    SUM(quantity) AS value
FROM gold.fact_sales
UNION ALL 
SELECT 
    'Average Selling Price' AS measure,
    AVG(price) AS value
FROM gold.fact_sales
UNION ALL
SELECT 
    'Total Orders' AS measure,
    COUNT(DISTINCT order_number) AS value
FROM gold.fact_sales
UNION ALL
SELECT 
    'Total Products' AS measure,
    COUNT(DISTINCT product_key) AS value
FROM gold.dim_products
UNION ALL
SELECT 
    'Total Customers' AS measure,
    COUNT(DISTINCT customer_key) AS value
FROM gold.dim_customers;