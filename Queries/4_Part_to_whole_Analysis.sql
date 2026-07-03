-- Part-to-whole Analysis (Proportional Analysis)
-- Analyze how an individual part is performing compared to the overall. Help understand which category has the greatest impact on the business

/* Which categories contribute the most to total sales? */

WITH category_sales AS (
    SELECT
        category, 
        SUM(sales_amount) AS total_sales
    FROM
        gold.fact_sales AS fact 
    LEFT JOIN gold.dim_products AS prod ON prod.product_key = fact.product_key
    GROUP BY category
)

SELECT
    category,
    total_sales,
    SUM(total_sales) OVER() AS overall_sales,
    CONCAT(ROUND((total_sales / SUM(total_sales) OVER()) * 100, 2), '%') AS percentage_of_total_sales
FROM 
    category_sales
ORDER BY
    total_sales DESC;
    