/*
===============================================================
Step 2 CUMULATIVE ANALYSIS: MONTHLY REVENUE , RUNNING TOTAL
===============================================================

Purposes:
         -To calculate running total and moving averages for key metrics
		 -To track performance overtime cumulatively
		 -Useful for growth analysis or analyzing long-time trends

SQL Functions  Used:
                   -SUM() , AVG() OVER(), PARTITION BY ,GROUP BY , ORDER BY , ROWS BETWEEN 
				   

*/

--Business Question:
--How does monthly revenue accumulate throughout
--each year?

--Using subqueries
SELECT 
order_month,
revenue,
ROUND(SUM(revenue) OVER(PARTITION BY YEAR(order_month) ORDER BY order_month ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW),2) AS running_total
FROM (
	SELECT 
	DATETRUNC(MONTH,o.order_purchase_timestamp) AS order_month,
	ROUND(SUM(price),2) AS revenue
	FROM dbo.olist_order_items_dataset oi
	LEFT JOIN dbo.olist_orders_dataset o
	ON oi.order_id = o.order_id
	GROUP BY DATETRUNC(MONTH,o.order_purchase_timestamp)
)t


--Using CTEs

WITH monthly_sales AS(
SELECT 
	DATETRUNC(MONTH,o.order_purchase_timestamp) AS order_month,
	ROUND(SUM(price),2) AS revenue
	FROM dbo.olist_order_items_dataset oi
	LEFT JOIN dbo.olist_orders_dataset o
	ON oi.order_id = o.order_id
	GROUP BY DATETRUNC(MONTH,o.order_purchase_timestamp)
)

SELECT 
order_month,
revenue,
ROUND(SUM(revenue) OVER(PARTITION BY YEAR(order_month) ORDER BY order_month ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW),2) AS running_total
FROM monthly_sales
ORDER BY order_month