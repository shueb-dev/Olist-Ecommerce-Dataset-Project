/*
==========================================================================
Performance Analysis(YEAR OVER YEAR ANALYSIS , MONTH OVER MONTH ANALYSIS )
===========================================================================

Purposes :
          -To measure the performance of products , customers or regions overtime
		  -For benchmarking and identifying high performing entities
		  -To Track yearly trends and growth

SQL Functions Used:
                  -Window functions - LAG()  For accessing previous rows
				                    - AVG()  Computes average values within partitions
									- CASE   Defines Conditional logic for key trends 
*/

/* Analyze the yearly performance of products by comparing their sales
to both the average sales performance of the product and the previous year's sales */


--Business Question:
--How does each product category perform annually
--compared with its historical average and previous year?

WITH product_performance AS (
SELECT 
YEAR(o.order_purchase_timestamp) AS order_year,
p.product_category_name,
SUM(oi.price) AS current_sales
FROM dbo.olist_order_items_dataset oi
LEFT JOIN dbo.olist_products_dataset p
ON oi.product_id = p.product_id
LEFT JOIN dbo.olist_orders_dataset o
ON oi.order_id = o.order_id
WHERE p.product_category_name IS NOT NULL
GROUP BY YEAR(o.order_purchase_timestamp),p.product_category_name
)

SELECT 
order_year,
product_category_name,
current_sales,
AVG(current_sales) OVER(PARTITION BY product_category_name) AS avg_sales,
current_sales - AVG(current_sales) OVER(PARTITION BY product_category_name) AS avg_difference,
CASE WHEN current_sales - AVG(current_sales) OVER(PARTITION BY product_category_name) < 0 THEN 'Below Avg'
     WHEN current_sales - AVG(current_sales) OVER(PARTITION BY product_category_name) > 0 THEN 'Above Avg'
END AS avg_band,
LAG(current_sales) OVER( ORDER BY order_year) AS previous_sales,
current_sales - LAG(current_sales) OVER( ORDER BY order_year) AS py_diff,
CASE WHEN current_sales - LAG(current_sales) OVER(ORDER BY order_year) < 0 THEN 'Decrease'
     WHEN current_sales - LAG(current_sales) OVER( ORDER BY order_year) > 0 THEN 'Increase'
	 ELSE 'No Change'
END AS previous_year_change
FROM product_performance
ORDER BY order_year,product_category_name 


