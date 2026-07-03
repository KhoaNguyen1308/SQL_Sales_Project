-- Data Segmentation 
-- Group data based on a specific range. Helps understand the correlation between two measures 

/* Segment products into cost ranges and count how many products fall into each range. */


WITH product_segments AS (
SELECT 
    product_key,
    product_name,
    cost,
    CASE WHEN cost <100 THEN 'Below 100'
         WHEN cost BETWEEN 100 AND 500 THEN '100-500'
         WHEN cost BETWEEN 500 AND 1000 THEN '500-1000'
         ELSE 'Above 1000' 
    END AS cost_range
FROM 
    gold.dim_products
)

SELECT 
    cost_range, 
    COUNT(product_key) AS total_product
FROM
    product_segments
GROUP BY
    cost_range;

/* Group cusotmers into three segements based on their spending behaviour.
    - VIP: Customers with atleast 12 months of history and spending more than 5000euros
    - Regular: Customers with atleast 12 months of history and spending less than 5000 euros
    - New: Customers with less than 12 months of history
    And find the total number of customers in each segment
*/


WITH customer_spending AS (
    SELECT 
        customer.customer_key,
        SUM(fact.sales_amount) AS total_spending,
        MIN(fact.order_date) AS first_order_date,
        MAX(fact.order_date) AS last_order_date,
        EXTRACT(YEAR FROM (AGE(MAX(fact.order_date), MIN(fact.order_date)))) * 12 
        + EXTRACT(MONTH FROM (AGE(MAX(fact.order_date), MIN(fact.order_date)))) AS customer_lifespan
    FROM 
        gold.fact_sales AS fact
    LEFT JOIN gold.dim_customers AS customer on customer.customer_key = fact.customer_key
    WHERE
        fact.order_date IS NOT NULL
    GROUP BY
        customer.customer_key

),
customer_segments AS (
    SELECT 
        customer_key,
        total_spending, 
        customer_lifespan,
        CASE WHEN customer_lifespan >= 12 AND total_spending > 5000 THEN 'VIP'
            WHEN customer_lifespan >= 12 AND total_spending <= 5000 THEN 'Regular'
            ELSE 'New' 
        END AS customer_segment
    FROM customer_spending
)

SELECT 
    customer_segment, 
    COUNT(customer_key) AS total_customers
FROM 
    customer_segments
GROUP BY 
    customer_segment;