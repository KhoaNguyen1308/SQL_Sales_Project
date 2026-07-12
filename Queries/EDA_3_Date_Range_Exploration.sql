/*
===============================================================================
Date Range Exploration 
===============================================================================
Purpose:
    - To determine the temporal boundaries of key data points.
    - To understand the range of historical data.

SQL Functions Used:
    - MIN(), MAX(), DATEDIFF()
===============================================================================
*/

-- FInd tge first and last dates of the dataset
SELECT 
    MIN(order_date) AS first_order_date,
    MAX(order_date) AS last_order_date,
    EXTRACT(YEAR FROM AGE(MAX(order_date), MIN(order_date))) AS date_range_years
FROM gold.fact_sales;

-- Find the youngest and the oldest customers 

SELECT 
    MIN(birthdate) AS oldest_customer_birth_date,
    AGE(CURRENT_DATE, MIN(birthdate)) AS oldest_customer_age,
    MAX(birthdate) AS youngest_customer_birth_date,
    AGE(CURRENT_DATE, MAX(birthdate)) AS youngest_customer_age
FROM gold.dim_customers;
