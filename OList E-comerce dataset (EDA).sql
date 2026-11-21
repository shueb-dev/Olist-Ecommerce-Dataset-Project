/*
 PHASE ONE : Database creation And Loading Data To Our database
*/

CREATE DATABASE Olist_ecomerce_brazilian_dataset

/*
==========================================
--OLIST ECOMERCE BRAZILIAN DATASET PROJECT
==========================================
*/

--PHASE TWO :Expolotray Data Analysis (EDA) 

--STEP 1 : Exploring The Database 

--Expoloring the Tables and columns

SELECT * FROM INFORMATION_SCHEMA.TABLES

SELECT * FROM INFORMATION_SCHEMA.COLUMNS

--Dimension expoloration

SELECT DISTINCT COUNT(customer_unique_id) FROM dbo.olist_customers_dataset AS total_customers

SELECT DISTINCT customer_state FROM dbo.olist_customers_dataset

SELECT DISTINCT customer_city FROM dbo.olist_customers_dataset

--Data Expoloration

--Geting the first purchasedate and lastpurchasedate
SELECT 
MAX(order_purchase_timestamp) AS first_purchase_date,
MIN(order_purchase_timestamp) AS last_purchase_date,
--How many years of purchasedate we have in our data
DATEDIFF(MONTH,MIN(order_purchase_timestamp),MAX(order_purchase_timestamp)) AS month_differenc,
DATEDIFF(YEAR,MIN(order_purchase_timestamp),MAX(order_purchase_timestamp)) AS year_differenc
FROM dbo.olist_orders_dataset


--Measure Expoloration

--Find the Total Revenue(itmes sold)

SELECT SUM(price) AS total_Revenue FROM dbo.olist_order_items_dataset 

--Find Average selling price 

SELECT AVG(price)  AS Avg_selling_price FROM dbo.olist_order_items_dataset

--Find The Total Orders 

SELECT COUNT(order_id) AS Total_orders FROM dbo.olist_orders_dataset

--Unique Orders

SELECT COUNT(DISTINCT order_id) AS Total_unique_orders FROM dbo.olist_orders_dataset

--Find the total products

SELECT COUNT(DISTINCT product_category_name) AS total_products FROM dbo.olist_products_dataset

--Find The Total numbers of customers

SELECT COUNT(customer_unique_id) AS total_Nr_customers FROM dbo.olist_customers_dataset

--Find The Total payment collected

SELECT SUM(payment_value) AS Total_payment FROM dbo.olist_order_payments_dataset

--Find the total freight amount

SELECT SUM(freight_value) AS Total_freight FROM dbo.olist_order_items_dataset


--KPI METRICS COMPINED TOGETHER

SELECT 'Total Sales' AS Measure_name ,SUM(price) AS Total_Revenue FROM dbo.olist_order_items_dataset 
UNION ALL
SELECT 'Avg selling price' AS Measure_name ,AVG(price)  AS Avg_selling_price FROM dbo.olist_order_items_dataset
UNION ALL
SELECT 'Total Orders' AS Measure_name , COUNT(order_id) AS Total_orders FROM dbo.olist_orders_dataset
UNION ALL
SELECT 'Total Products' AS Measure_name , COUNT(DISTINCT product_category_name) AS total_products FROM dbo.olist_products_dataset
UNION ALL
SELECT 'Total Customers' AS Measure_name ,COUNT(customer_unique_id) AS total_Nr_customers FROM dbo.olist_customers_dataset
UNION ALL
SELECT 'Total payments' AS Measure_name ,SUM(payment_value) AS Total_payment FROM dbo.olist_order_payments_dataset
UNION ALL
SELECT 'Total Freight Value' AS Measure_name ,SUM(freight_value) AS Total_freight FROM dbo.olist_order_items_dataset



--Magnitude

--Find the total customers by each customer_state

SELECT 
COUNT(customer_unique_id) AS total_customers,
customer_state
FROM olist_customers_dataset
GROUP BY customer_state
ORDER BY total_customers DESC


--Find the total Revenue Genrated by Each customer

SELECT 
o.customer_id AS total_customers,
SUM(oi.price) AS revenue
FROM dbo.olist_order_items_dataset oi
JOIN dbo.olist_orders_dataset o
ON oi.order_id = o.order_id
GROUP BY o.customer_id

--What is the average price of each product_category


SELECT 
product_category_name,
AVG(price) AS Avg_price_of_each_category
FROM dbo.olist_order_items_dataset o
JOIN olist_products_dataset p
ON o.product_id = p.product_id
GROUP BY product_category_name


--Find the total products by each category

SELECT 
product_category_name,
COUNT(product_id) AS total_products
FROM dbo.olist_products_dataset 
WHERE product_category_name IS NOT NULL
GROUP BY product_category_name
ORDER BY COUNT(product_id) DESC


--Ranking Analysis

--which is the 10 products generated highest revenue

SELECT TOP 10
p.product_category_name,
pn.column2 AS product_english_name,
SUM(price) AS total_revenue
FROM dbo.olist_products_dataset p
JOIN dbo.olist_order_items_dataset o
ON p.product_id = o.product_id
JOIN dbo.product_category_name_translation pn
ON p.product_category_name = pn.column1
GROUP BY p.product_category_name ,pn.column2
ORDER BY total_revenue DESC

--which is the 10 worst products generated lowest revenue

SELECT TOP 10
p.product_category_name,
pn.column2 AS product_english_name,
SUM(price) AS total_revenue
FROM dbo.olist_products_dataset p
JOIN dbo.olist_order_items_dataset o
ON p.product_id = o.product_id
JOIN dbo.product_category_name_translation pn
ON p.product_category_name = pn.column1
GROUP BY p.product_category_name ,pn.column2
ORDER BY total_revenue ASC

--which is the top 10 states has the highest orders

SELECT TOP 10
COUNT(geolocation_zip_code_prefix) AS state_count,
geolocation_state
FROM dbo.olist_geolocation_dataset
GROUP BY geolocation_state
ORDER BY state_count DESC


--Using window functions

--Top 10 best performing products
SELECT *
FROM(
	SELECT
	p.product_category_name,
	pn.column2 AS product_english_name,
	SUM(price) AS total_revenue,
	ROW_NUMBER() OVER(ORDER BY SUM(price) DESC) AS product_rnk
	FROM dbo.olist_products_dataset p
	JOIN dbo.olist_order_items_dataset o
	ON p.product_id = o.product_id
	JOIN dbo.product_category_name_translation pn
	ON p.product_category_name = pn.column1
	GROUP BY p.product_category_name ,pn.column2
)T
WHERE product_rnk <=10

--Top 10 worst performing products

SELECT *
FROM(
	SELECT
	p.product_category_name,
	pn.column2 AS product_english_name,
	SUM(price) AS total_revenue,
	ROW_NUMBER() OVER(ORDER BY SUM(price) ASC) AS product_rnk
	FROM dbo.olist_products_dataset p
	JOIN dbo.olist_order_items_dataset o
	ON p.product_id = o.product_id
	JOIN dbo.product_category_name_translation pn
	ON p.product_category_name = pn.column1
	GROUP BY p.product_category_name ,pn.column2
)T
WHERE product_rnk <=10
