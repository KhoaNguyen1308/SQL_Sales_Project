/*
===============================================================================
Magnitude Analysis
===============================================================================
Purpose:
    - To quantify data and group results by specific dimensions.
    - For understanding data distribution across categories.

SQL Functions Used:
    - Aggregate Functions: SUM(), COUNT(), AVG()
    - GROUP BY, ORDER BY
===============================================================================
*/

-- Find total customers by countries

SELECT
    country, 
    COUNT(customer_key) AS total_customers
FROM gold.dim_customers
GROUP BY country
ORDER BY total_customers DESC;

-- Find total customers by gender
SELECT 
    gender,
    COUNT(customer_key) AS total_customers
FROM gold.dim_customers
GROUP BY gender

-- Find total products by category 
SELECT 
    category,
    COUNT(product_key) AS total_products
FROM gold.dim_products
GROUP BY category
ORDER BY total_products DESC;

-- What is the average cost of products by category
SELECT 
    category,
    AVG(cost) AS average_cost
FROM gold.dim_products
GROUP BY category
ORDER BY average_cost DESC;

-- What is the total revenue generated for each category?
SELECT 
    dim_products.category,
    SUM(fact_sales.sales_amount) AS total_revenue
FROM gold.fact_sales AS fact_sales
LEFT JOIN gold.dim_products AS dim_products
    ON fact_sales.product_key = dim_products.product_key
GROUP BY dim_products.category
ORDER BY total_revenue DESC;

-- What is the total revenue generated for each customer?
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
ORDER BY total_revenue DESC;

-- What is the distribution of items sold by countries?
SELECT 
    customers.country,
    SUM(fact.quantity) AS total_items_sold
FROM 
    gold.fact_sales AS fact
LEFT JOIN gold.dim_customers AS customers
    ON fact.customer_key = customers.customer_key
GROUP BY customers.country
ORDER BY total_items_sold DESC;

