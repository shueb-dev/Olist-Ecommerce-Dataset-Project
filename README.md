# Olist E-Commerce Data Analysis | SQL Server

## Project Overview

This project explores the Brazilian E-Commerce Public Dataset by Olist to investigate business performance, customer purchasing behavior, seller performance, payment methods, and delivery operations.

Using Microsoft SQL Server, I performed exploratory data analysis (EDA) and business-focused SQL analysis to identify patterns, evaluate performance, and answer important e-commerce business questions.

The main objective is to transform raw e-commerce data into meaningful insights that can support better business decisions.

## Project Objectives

- Explore the structure and quality of the e-commerce dataset.
- Understand customer purchasing behavior and order trends.
- Analyze sales performance over time.
- Identify top-performing sellers and product categories.
- Understand payment method contributions.
- Evaluate delivery performance and its relationship with customer satisfaction.
- Identify potential operational issues affecting the customer experience.

## Tools & Technologies

- **Database:** Microsoft SQL Server
- **Query Language:** T-SQL
- **Environment:** SQL Server Management Studio (SSMS)
- **Dataset:** Brazilian E-Commerce Public Dataset by Olist
- **Version Control:** Git and GitHub

## Dataset Description

The Olist dataset contains information about orders placed through a Brazilian e-commerce marketplace.

The project uses several relational tables, including:

| Table | Description |
|---|---|
| `olist_orders_dataset` | Order details, status, and timestamps |
| `olist_order_items_dataset` | Products purchased within each order, prices, and sellers |
| `olist_customers_dataset` | Customer information and location |
| `olist_products_dataset` | Product information and categories |
| `olist_sellers_dataset` | Seller information and location |
| `olist_order_payments_dataset` | Payment methods and payment values |
| `olist_order_reviews_dataset` | Customer reviews and ratings |
| `olist_geolocation_dataset` | Geographic coordinates and location information |

## Project Workflow

### 1. Exploratory Data Analysis (EDA)

The first stage focused on understanding the dataset and exploring its main characteristics.

Key activities:
- Exploring database tables and columns.
- Identifying unique customers, orders, sellers, and product categories.
- Examining order and purchase patterns.
- Investigating sales and payment information.
- Exploring customer and seller geographical distribution.

**SQL techniques:**
- `SELECT`, `DISTINCT`, `COUNT()`
- `MIN()`, `MAX()`, `SUM()`, `AVG()`
- `GROUP BY`, `ORDER BY`
- Table joins and aggregate functions.

### 2. Change Over Time Analysis

This analysis examines how e-commerce performance changes over time.

Key activities:
- Analyzing monthly sales.
- Tracking order trends.
- Examining customer purchasing activity over time.

**SQL techniques:**
- `DATETRUNC()`
- `YEAR()`, `MONTH()`
- `GROUP BY`
- Aggregate functions.

### 3. Cumulative Analysis

This stage focuses on understanding cumulative business performance over time.

Key activities:
- Calculating monthly sales.
- Computing yearly running sales totals.
- Tracking cumulative sales performance.

**SQL techniques:**
- `SUM() OVER()`
- `PARTITION BY`
- `ORDER BY`
- Window functions and CTEs.

### 4. Data Segmentation

This analysis groups business data into meaningful categories.

Key activities:
- Segmenting orders according to order status.
- Comparing the distribution of orders across different statuses.

**SQL techniques:**
- `GROUP BY`
- `COUNT()`
- `ORDER BY`

### 5. Part-to-Whole Analysis

This analysis investigates how individual components contribute to an overall business metric.

Key activities:
- Comparing payment methods.
- Calculating the total payment value associated with each payment method.
- Measuring each payment method's percentage contribution to overall payment value.

**SQL techniques:**
- `SUM()`
- CTEs
- `SUM() OVER()`
- Percentage calculations.

### 6. Performance Analysis

This stage evaluates business performance across different periods.

Key activities:
- Comparing yearly product-category sales.
- Calculating average annual sales performance.
- Comparing current sales with previous-year sales.
- Identifying increases and decreases in performance.

**SQL techniques:**
- `LAG()`
- `AVG() OVER()`
- `PARTITION BY`
- `CASE WHEN`
- CTEs and window functions.

### 7. Business Findings and Operational Analysis

This section investigates practical business questions using SQL.

#### Seller Performance
**Business question:** Which top 10 sellers generate the highest revenue, and which states do they operate in?

Analysis:
- Calculate total product-item sales per seller.
- Rank sellers according to revenue.
- Identify the states associated with top-performing sellers.

#### Delivery Performance and Customer Satisfaction
**Business question:** Do late orders receive lower customer review scores?

Analysis:
- Classify delivered orders as late or on-time/early.
- Calculate average review scores for each delivery group.
- Calculate the percentage of low reviews (scores of 2 or below).

#### Order Approval and Delivery Time
**Business questions:**
- How long does it take to approve an order after purchase?
- How long does it take to deliver an order to the customer?

Analysis:
- Calculate the time between purchase and approval.
- Calculate the time between purchase and delivery.
- Classify approval and delivery durations into performance bands.

**SQL techniques used across business analysis:**
- `RANK()`, `DENSE_RANK()`
- `DATEDIFF()`
- `CASE WHEN`
- Conditional aggregation
- CTEs
- Aggregate and window functions.

## SQL Skills Demonstrated

Through this project, I applied the following SQL concepts:

| Category | Skills |
|---|---|
| Data Exploration | DISTINCT, COUNT, MIN, MAX |
| Data Aggregation | SUM, AVG, GROUP BY |
| Data Manipulation | CASE WHEN, CAST |
| Joins | INNER JOIN, LEFT JOIN |
| Window Functions | RANK, LAG, SUM OVER, AVG OVER |
| Time Analysis | YEAR, MONTH, DATETRUNC, DATEDIFF |
| Advanced SQL | CTEs, running totals, cumulative analysis |
| Business Analysis | Segmentation, performance comparison, contribution analysis |

## Key Findings

*This section will be completed using actual query results.*

The final findings will cover:

- Monthly and yearly sales trends.
- Highest-performing sellers and their geographical distribution.
- Payment methods contributing the most payment value.
- Order status distribution.
- Differences in customer review scores between late and on-time deliveries.
- Order approval and delivery duration patterns.
- Product-category performance over time.

## Business Recommendations

Recommendations will be based on the actual results of the analysis.

Potential areas for investigation include:

- Improving delivery operations where delays are associated with lower customer satisfaction.
- Monitoring the performance of high-revenue sellers.
- Investigating payment methods with significant transaction contributions.
- Identifying product categories with declining sales performance.
- Improving order processing efficiency.

## Project Structure

```text
Olist-Ecommerce-Dataset-Project/
│
├── SQL/
│   ├── OList E-comerce dataset (EDA).sql
│   ├── Change Over Time Analysis.sql
│   ├── Cumulative Analysis.sql
│   ├── Data Segmentation.sql
│   ├── Part-to-Whole Analysis.sql
│   ├── Performance Analysis.sql
│   └── Other Business Findings.sql
│
├── README.md
│
└── docs/
    └── Technical Documentation/
```

*Adjust the filenames and folders above to match the actual repository structure.*

## How to Run the Project

1. Download the Brazilian E-Commerce Public Dataset by Olist.
2. Import the CSV files into Microsoft SQL Server.
3. Create the required database tables.
4. Open SQL Server Management Studio.
5. Execute the SQL scripts in the appropriate order.
6. Review the query outputs to understand the business findings.

## Dataset Source

Brazilian E-Commerce Public Dataset by Olist — available on Kaggle.

## Author

**Shueb Abdikadir**

Aspiring Data Analyst | SQL | Excel | Tableau | Data Analytics

GitHub: [shueb-dev](https://github.com/shueb-dev)
