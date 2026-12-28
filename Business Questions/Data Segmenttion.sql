/*
==========================================================================
Data Segmentation
==========================================================================

Purposes:
        -To group data into meaningful insights for targeted insights
		-For customer segmentation product categorizations and regional analysis

SQL Functions Used: 
                   -CASE -Defines custom segmentation logic
				  -GROUP BY -Group Data into segments

*/

--Business question
--How are orders distributed across different order statuses?

WITH orders_distribution AS (
SELECT 
COUNT(order_id) AS total_orders,
order_status
FROM dbo.olist_orders_dataset
GROUP BY order_status

)

SELECT 
total_orders,
order_status,
SUM(total_orders) OVER() AS sum_of_total_orders,
ROUND(total_orders * 100.0 / SUM(total_orders) OVER(),2)  AS pct_distribution
FROM orders_distribution
ORDER BY total_orders DESC


--2. How does order distribution vary across Brazilian states?

SELECT *
FROM dbo.olist_orders_dataset

SELECT *
FROM dbo.olist_order_items_dataset

SELECT *
FROM dbo.olist_geolocation_dataset