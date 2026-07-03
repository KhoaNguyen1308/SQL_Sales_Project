-- Cumulative Analysis --
-- Calculate the total sales per month and the running total of sales over time

SELECT
    order_date,
    total_sales,
    SUM(total_sales) OVER (PARTITION BY order_date ORDER BY order_date) AS running_total_sales,
    AVG(average_price) OVER (PARTITION BY order_date ORDER BY order_date) AS moving_average_price
FROM (
    SELECT  
        DATE_TRUNC('month', order_date)::date AS order_date,
        SUM(sales_amount) AS total_sales,
        AVG(price) AS average_price
    FROM
        gold.fact_sales
    WHERE
        order_date IS NOT NULL
    GROUP BY
        DATE_TRUNC('month', order_date)
    ) AS monthly_sales;