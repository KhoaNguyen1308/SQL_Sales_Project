-- Performace Analysis
-- Comparing the current value to a target value. Helps measure success and comapre performace
/* Analyze the yearly performace of products by comparing each product's sales 
to both it's average sales performance and the previous year's sales */


WITH yearly_product_sales AS (
    SELECT 
        EXTRACT(YEAR FROM fact.order_date) AS order_year,
        prod.product_name,
        SUM(fact.sales_amount) AS current_sales
    FROM gold.fact_sales AS fact
    LEFT JOIN gold.dim_products AS prod ON prod.product_key = fact.product_key
    WHERE
        fact.order_date IS NOT NULL
    GROUP BY 
        EXTRACT(YEAR FROM fact.order_date),
        prod.product_name
    )

SELECT 
    order_year,
    product_name,
    current_sales,
    AVG(current_sales) OVER (PARTITION BY product_name) AS avg_sales,
    current_sales - AVG(current_sales) OVER (PARTITION BY product_name) AS difference_from_avg,
    CASE WHEN current_sales - AVG(current_sales) OVER (PARTITION BY product_name) > 0 THEN 'Above Average'
         WHEN current_sales - AVG(current_sales) OVER (PARTITION BY product_name) < 0 THEN 'Below Average'
         ELSE 'Average' 
    END AS avg_change,
    LAG(current_sales) OVER (PARTITION BY product_name ORDER BY order_year) AS previous_year_sales,
    current_sales - LAG(current_sales) OVER (PARTITION BY product_name ORDER BY order_year) AS difference_from_previous_year,
    CASE WHEN current_sales - LAG(current_sales) OVER (PARTITION BY product_name ORDER BY order_year) > 0 THEN 'Increased'
         WHEN current_sales - LAG(current_sales) OVER (PARTITION BY product_name ORDER BY order_year) < 0 THEN 'Decreased'
         ELSE 'No Change' 
    END AS previous_year_change
FROM yearly_product_sales
ORDER BY 
    product_name,
    order_year