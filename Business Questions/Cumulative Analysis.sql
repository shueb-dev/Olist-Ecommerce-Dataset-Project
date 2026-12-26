/*
============================
Step 2 Cumulative Analysis
============================

Purposes:
         -To calculate running total and moving averages for key metrics
		 -To track performance overtime cumulatively
		 -Useful for growth analysis or analyzing long-time trends

SQL Functions  Used:
                   -Window functions SUM() , AVG() OVER()
				   

*/

--calculate the total sales per month 
--and running total that restarts every year
SELECT 
order_month,
revenue,
SUM(revenue) OVER(PARTITION BY YEAR(order_month) ORDER BY order_month) AS running_total
FROM (
	SELECT 
	DATETRUNC(MONTH,o.order_purchase_timestamp) AS order_month,
	SUM(price) AS revenue
	FROM dbo.olist_order_items_dataset oi
	LEFT JOIN dbo.olist_orders_dataset o
	ON oi.order_id = o.order_id
	GROUP BY DATETRUNC(MONTH,o.order_purchase_timestamp)
)t
