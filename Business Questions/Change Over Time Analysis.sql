/*
======================================
Advanced Analysis / Business questions
======================================
*/

/*
===========================
Change over time analysis
============================

purposes :-To track trends and growth and changes in key metrics overtime
          -For time series analysis and identifying seasonality
		  -To measure decline or growth over specific period

SQL functions Used:
           -Date Functions :DATETRUNC , DATEPART, FORMAT ,YEAR AND MONTH
		   -Aggregate Functions : SUM() , COUNT() AND AVG()  
*/

--Analyze monthly and yearly sales performance 


SELECT 
DATETRUNC(MONTH,o.order_purchase_timestamp ) AS order_date,
ROUND(SUM(price),2) AS revenue,
COUNT(DISTINCT oi.order_id) AS total_orders,
COUNT(DISTINCT c.customer_unique_id) AS total_customers
FROM dbo.olist_order_items_dataset oi
LEFT JOIN dbo.olist_orders_dataset o
ON oi.order_id = o.order_id
LEFT JOIN dbo.olist_customers_dataset AS c
ON o.customer_id = c.customer_id
GROUP BY DATETRUNC(MONTH,o.order_purchase_timestamp) 
ORDER BY DATETRUNC(MONTH,o.order_purchase_timestamp) ASC
--Yearly sales performance

SELECT 
DATETRUNC(YEAR,o.order_purchase_timestamp ) AS order_date,
COUNT(DISTINCT oi.order_id) AS total_orders,
COUNT(DISTINCT c.customer_unique_id) AS total_customers,
SUM(price) AS revenue
FROM dbo.olist_order_items_dataset oi
LEFT JOIN dbo.olist_orders_dataset o
ON oi.order_id = o.order_id
LEFT JOIN dbo.olist_customers_dataset AS c
ON o.customer_id = c.customer_id
GROUP BY DATETRUNC(YEAR,o.order_purchase_timestamp) 
ORDER BY DATETRUNC(YEAR,o.order_purchase_timestamp) DESC

--Using FORMAT method
SELECT 
FORMAT(o.order_purchase_timestamp,'yyyy-MMM') AS order_date,
COUNT(oi.order_id) AS total_orders,
COUNT(c.customer_unique_id) AS total_customers,
SUM(price) AS revenue
FROM dbo.olist_order_items_dataset oi
LEFT JOIN dbo.olist_orders_dataset o
ON oi.order_id = o.order_id
LEFT JOIN dbo.olist_customers_dataset AS c
ON o.customer_id = c.customer_id
GROUP BY FORMAT(o.order_purchase_timestamp,'yyyy-MMM')
ORDER BY FORMAT(o.order_purchase_timestamp,'yyyy-MMM') DESC


