/*
===============================================================================
Product Report
===============================================================================
Purpose:
    - This report consolidates key product metrics and behaviors.

Highlights:
    1. Gathers essential fields such as product name, category, subcategory, and cost.
    2. Segments products by revenue to identify High-Performers, Mid-Range, or Low-Performers.
    3. Aggregates product-level metrics:
       - total orders
       - total sales
       - total quantity sold
       - total customers (unique)
       - lifespan (in months)
    4. Calculates valuable KPIs:
       - recency (months since last sale)
       - average order revenue (AOR)
       - average monthly revenue
===============================================================================
*/
-- =============================================================================
-- Create Report: gold.report_products
CREATE OR REPLACE VIEW gold.report_products AS
-- =============================================================================

-- 1) Base Query: Retrieves core collumns from tables

WITH base_query AS (
    SELECT
        fact.order_number,
        fact.customer_key,
        fact.product_key,
        fact.order_date,
        fact.sales_amount,
        fact.quantity,
        prod.product_number,
        prod.product_name,
        prod.category,
        prod.subcategory,
        prod.cost,
        prod.start_date
    FROM
        gold.fact_sales AS fact
    LEFT JOIN gold.dim_products AS prod ON fact.product_key = prod.product_key

),

-- 2) Product Aggregation: Summarize key metrics at the product level

product_aggregation AS (
    SELECT 
        product_key,
        product_number,
        product_name,
        category,
        subcategory,
        cost,
        EXTRACT(YEAR FROM (AGE(MAX(order_date), MIN(order_date)))) * 12 
        + EXTRACT(MONTH FROM (AGE(MAX(order_date), MIN(order_date)))) AS lifespan,
        MAX(order_date) AS last_order_date,
        COUNT( DISTINCT order_number) AS total_orders,
        SUM(sales_amount) AS total_sales,
        SUM(quantity) AS total_quantity,
        COUNT( DISTINCT customer_key) AS total_customers,
        AVG(CAST(sales_amount AS FLOAT) / NULLIF(quantity, 0)) AS average_selling_price
    FROM    
        base_query
    GROUP BY
        product_key,
        product_number,
        product_name,
        category,
        subcategory,
        cost,
        start_date
)
--- 3) Final Selection: Calculate metrics and segment products

SELECT
    product_key,
    product_number,
    product_name,
    category,
    subcategory,
    cost,
-- Performance segmentation 
    CASE WHEN total_sales > 50000 THEN 'High-Performer'
         WHEN total_sales BETWEEN 10000 AND 50000 THEN 'Mid-Range'
         ELSE 'Low-Performer'
    END AS performance_segment,
    lifespan,
    total_orders,
    total_sales,
    total_quantity,
    total_customers,
    average_selling_price,
--- Calculate recency in months since last order
    last_order_date,
    EXTRACT(YEAR FROM (AGE(CURRENT_DATE, last_order_date))) * 12 
    + EXTRACT(MONTH FROM (AGE(CURRENT_DATE, last_order_date))) AS recency,
-- AVERAGE ORDER VALUE (AV0)
    CASE WHEN total_orders = 0 THEN 0 
         ELSE total_sales / total_orders 
    END AS average_order_revenue,
-- AVERAGE MONTHLY SPEND (AMS) 
    CASE WHEN lifespan = 0 THEN total_sales 
         ELSE total_sales / lifespan 
    END AS average_monthly_revenue
FROM 
    product_aggregation




