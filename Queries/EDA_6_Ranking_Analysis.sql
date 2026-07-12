/*
===============================================================================
Ranking Analysis
===============================================================================
Purpose:
    - To rank items (e.g., products, customers) based on performance or other metrics.
    - To identify top performers or laggards.

SQL Functions Used:
    - Window Ranking Functions: RANK(), DENSE_RANK(), ROW_NUMBER(), TOP
    - Clauses: GROUP BY, ORDER BY
===============================================================================
*/

-- Which 5 products generate the highest revenue?

SELECT 
    products.product_name,
    SUM(fact.sales_amount) AS total_revenue
FROM 
    gold.fact_sales AS fact
LEFT JOIN gold.dim_products AS products
    ON fact.product_key = products.product_key
GROUP BY products.product_name
ORDER BY total_revenue DESC
LIMIT 5;


SELECT *
FROM (
    SELECT 
        products.product_name,
        SUM(fact.sales_amount) AS total_revenue,
        ROW_NUMBER() OVER (ORDER BY SUM(fact.sales_amount) DESC) AS product_rank
    FROM 
        gold.fact_sales AS fact
    LEFT JOIN gold.dim_products AS products
        ON fact.product_key = products.product_key
    GROUP BY products.product_name
) AS ranked_products
WHERE product_rank <= 5;



-- What are the 5 worst_performing products in terms of sales?

SELECT 
    products.product_name,
    SUM(fact.sales_amount) AS total_revenue
FROM 
    gold.fact_sales AS fact
LEFT JOIN gold.dim_products AS products
    ON fact.product_key = products.product_key
GROUP BY products.product_name
ORDER BY total_revenue ASC
LIMIT 5;

-- Find the top 10 customer who have generated the highest revenue.

SELECT 
    customers.customer_key,
    customers.first_name,
    customers.last_name,
    SUM(fact.sales_amount) AS total_revenue
FROM gold.fact_sales AS fact
LEFT JOIN gold.dim_customers AS customers
    ON fact.customer_key = customers.customer_key
GROUP BY 
    customers.customer_key,
    customers.first_name,
    customers.last_name
ORDER BY total_revenue DESC
LIMIT 10;

-- Top 3 customer with the fewest orders

SELECT 
    customers.customer_key,
    customers.first_name,
    customers.last_name,
    COUNT(DISTINCT fact.order_number) AS total_orders
FROM gold.fact_sales AS fact
LEFT JOIN gold.dim_customers AS customers
    ON fact.customer_key = customers.customer_key
GROUP BY 
    customers.customer_key,
    customers.first_name,
    customers.last_name
ORDER BY total_orders ASC
LIMIT 3;