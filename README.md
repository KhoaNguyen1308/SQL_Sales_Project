# SQL Sales Analytics Portfolio (PostgreSQL)

## Overview

This project showcases my SQL skills through the analysis of a retail sales database using PostgreSQL. The objective is not only to answer business questions but also to demonstrate practical SQL techniques commonly used by Data Analysts and Business Intelligence professionals.

The project progresses from exploratory sales analysis to comprehensive customer and product reporting, using industry-standard analytical SQL.

---

## Project Objectives

- Analyze sales trends over time
- Measure cumulative business performance
- Compare product performance across years
- Evaluate category contributions to total sales
- Segment customers and products using business rules
- Build comprehensive customer and product reports

---

## Repository Structure

```text
SQL-Sales-Analytics/
│
├── 01_Change_Over_Time_Analysis.sql
├── 02_Cumulative_Analysis.sql
├── 03_Performance_Analysis.sql
├── 04_Part_To_Whole_Analysis.sql
├── 05_Data_Segmentation.sql
├── 06_Full_Customer_Report.sql
├── 07_Full_Product_Report.sql
│
└── README.md
```

---

## Project Breakdown

### 1. Change Over Time Analysis

Analyzes monthly and yearly business performance by measuring:

- Total Sales
- Number of Customers
- Quantity Sold

**SQL Concepts**

- GROUP BY
- Aggregate Functions (`SUM()`, `COUNT()`)
- `DATE_TRUNC()`
- `EXTRACT()`
- `COUNT(DISTINCT)`

---

### 2. Cumulative Analysis

Calculates cumulative business metrics over time.

Examples include:

- Running Total Sales
- Moving Average Sales

**SQL Concepts**

- Window Functions
- `SUM() OVER()`
- `AVG() OVER()`

---

### 3. Performance Analysis

Evaluates yearly product performance by comparing current sales with previous years and historical averages.

**SQL Concepts**

- Common Table Expressions (CTEs)
- `LAG()`
- `AVG() OVER()`
- Performance Benchmarking

---

### 4. Part-to-Whole Analysis

Measures each product category's contribution to total company revenue.

**SQL Concepts**

- Window Aggregation
- Percentage Calculations
- Business KPI Analysis

---

### 5. Data Segmentation

Groups customers and products into meaningful business segments.

Examples include:

- Customer Segments
- Product Cost Categories

**SQL Concepts**

- `CASE`
- Conditional Logic
- Aggregation
- Business Rules

---

### 6. Full Customer Report

Creates a business-ready customer report by combining transactional and customer information.

The report includes:

- Customer Profile
- Customer Segment
- Total Orders
- Total Sales
- Total Quantity Purchased
- Number of Products Purchased
- Customer Lifespan
- Recency
- Average Order Value
- Average Monthly Spend

**SQL Concepts**

- Multiple CTEs
- Joins
- Date Functions
- Aggregate Functions
- Business Reporting

---

### 7. Full Product Report

Builds a complete product performance report combining product attributes with sales metrics.

The report includes:

- Product Information
- Category & Subcategory
- Revenue
- Quantity Sold
- Orders
- Unique Customers
- Product Lifespan
- Performance Segmentation

**SQL Concepts**

- CTEs
- Joins
- CASE Expressions
- Aggregate Functions
- KPI Calculations

---

## SQL Skills Demonstrated

Throughout this project I applied:

- PostgreSQL
- Joins
- Common Table Expressions (CTEs)
- Window Functions
- Aggregate Functions
- CASE Expressions
- Date Functions
- Customer Analytics
- Product Analytics
- Sales Trend Analysis
- Data Segmentation
- Business KPI Reporting

---

## Tools

- PostgreSQL
- SQL
- Git
- GitHub

---

## Key Takeaways

This project demonstrates my ability to:

- Write clean, readable, and maintainable SQL
- Analyze transactional sales data
- Build reusable analytical reports
- Apply advanced SQL techniques to solve business problems
- Transform raw data into actionable insights

---

## Author

**Đăng Khoa Nguyễn**

Master's Graduate in Economics | Aspiring Data Analyst

Feel free to explore the SQL scripts and provide feedback.
