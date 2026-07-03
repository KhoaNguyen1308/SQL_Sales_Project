/*
===============================================================================
Customer Report
===============================================================================
Purpose:
    - This report consolidates key customer metrics and behaviors

Highlights:
    1. Gathers essential fields such as names, ages, and transaction details.
	2. Segments customers into categories (VIP, Regular, New) and age groups.
    3. Aggregates customer-level metrics:
	   - total orders
	   - total sales
	   - total quantity purchased
	   - total products
	   - lifespan (in months)
    4. Calculates valuable KPIs:
	    - recency (months since last order)
		- average order value
		- average monthly spend
===============================================================================
*/

-- =============================================================================
-- Create Report: gold.report_customers

CREATE OR REPLACE VIEW gold.report_customers AS
-- =============================================================================


-- 1) Base Query: Retrieves core collumns from tables

WITH base_query AS (
    SELECT
        fact.order_number,
        fact.product_key,
        fact.order_date,
        fact.sales_amount,
        fact.quantity,
        customer.customer_key,
        customer.customer_number,
        CONCAT(customer.first_name, ' ', customer.last_name) AS customer_name,
        EXTRACT(YEAR FROM AGE(CURRENT_DATE, customer.birthdate)) AS age
    FROM
        gold.fact_sales AS fact
    LEFT JOIN gold.dim_customers AS customer ON fact.customer_key = customer.customer_key
    WHERE
        fact.order_date IS NOT NULL
),

-- 2) Customer Aggregation: Summarize key metrics at the customer level

customer_aggregation AS (
    SELECT 
        customer_key,
        customer_number,
        customer_name,
        age,
        COUNT( DISTINCT order_number) AS total_orders,
        SUM(sales_amount) AS total_sales,
        SUM(quantity) AS total_quantity,
        COUNT( DISTINCT product_key) AS total_products,
        MAX(order_date) AS last_order_date,
        EXTRACT(YEAR FROM (AGE(MAX(order_date), MIN(order_date)))) * 12 
        + EXTRACT(MONTH FROM (AGE(MAX(order_date), MIN(order_date)))) AS customer_lifespan
    FROM 
        base_query
    GROUP BY
        
        customer_key,
        customer_number,
        customer_name,
        age
) 

-- 3) Final Selection: Calculate metrics and segment customers

SELECT
    customer_key,
    customer_number,
    customer_name,
    age,
-- Age segmentation 
    CASE WHEN age < 20 THEN 'Under 20'
         WHEN age BETWEEN 20 AND 29 THEN '20-29'
         WHEN age BETWEEN 30 AND 39 THEN '30-39'
         WHEN age BETWEEN 40 AND 49 THEN '40-49'
         ELSE '50 and above' 
    END AS age_group,
-- Customer segmentation 
    CASE WHEN customer_lifespan >= 12 AND total_sales > 5000 THEN 'VIP'
         WHEN customer_lifespan >= 12 AND total_sales <= 5000 THEN 'Regular'
         ELSE 'New' 
    END AS customer_segment,
--- Calculate recency in months since last order
    last_order_date,
    EXTRACT(YEAR FROM (AGE(CURRENT_DATE, last_order_date))) * 12 
    + EXTRACT(MONTH FROM (AGE(CURRENT_DATE, last_order_date))) AS recency,
    total_orders,
    total_sales,
    total_quantity,
    total_products,
    customer_lifespan,
-- AVERAGE ORDER VALUE (AV0)
    CASE WHEN total_orders = 0 THEN 0 
         ELSE total_sales / total_orders 
    END AS average_order_value,
-- AVERAGE MONTHLY SPEND (AMS) 
    CASE WHEN customer_lifespan = 0 THEN total_sales 
         ELSE total_sales / customer_lifespan 
    END AS average_monthly_spend
FROM 
    customer_aggregation

