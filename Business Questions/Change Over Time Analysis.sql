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
          -For time series analysis and identifying seasonalities
		  -To measure decline or growth over specific period

SQL functions Used:
           -Date Functions :DATETRUNC , DATEPART, FORMART ,YEAR AND MONTH
		   -Aggregate Functions : SUM() , COUNT() AND AVG()  
*/

--Analyze monthly and yearly sales performance 

SELECT 
DATETRUNC(MONTH,o.order_purchase_timestamp ) AS order_date,
SUM(price) AS revenue,
COUNT(oi.order_id) AS total_orders,
COUNT(o.customer_id) AS total_customers
FROM dbo.olist_order_items_dataset oi
LEFT JOIN dbo.olist_orders_dataset o
ON oi.order_id = o.order_id
GROUP BY DATETRUNC(MONTH,o.order_purchase_timestamp) 
ORDER BY DATETRUNC(MONTH,o.order_purchase_timestamp) ASC

--Yearly sales performance

SELECT 
DATETRUNC(YEAR,o.order_purchase_timestamp ) AS order_date,
COUNT(oi.order_id) AS total_orders,
COUNT(o.customer_id) AS total_customers,
SUM(price) AS revenue
FROM dbo.olist_order_items_dataset oi
LEFT JOIN dbo.olist_orders_dataset o
ON oi.order_id = o.order_id
GROUP BY DATETRUNC(YEAR,o.order_purchase_timestamp) 
ORDER BY DATETRUNC(YEAR,o.order_purchase_timestamp) DESC

--FORMAT 
SELECT 
FORMAT(o.order_purchase_timestamp,'yyyy-MMM') AS order_date,
COUNT(oi.order_id) AS total_orders,
COUNT(o.customer_id) AS total_customers,
SUM(price) AS revenue
FROM dbo.olist_order_items_dataset oi
LEFT JOIN dbo.olist_orders_dataset o
ON oi.order_id = o.order_id
GROUP BY FORMAT(o.order_purchase_timestamp,'yyyy-MMM')
ORDER BY FORMAT(o.order_purchase_timestamp,'yyyy-MMM') DESC
