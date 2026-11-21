/*
=====================================
Other Bussiness Findings and problems
======================================
*/


--Which top 10 seller generates the largest revenue and which state does it come from
SELECT *
FROM(
	SELECT 
	s.seller_id,
	s.seller_state,
	SUM(o.price) AS revenue,
	RANK() OVER(ORDER BY SUM(o.price) DESC) AS seller_rank
	FROM dbo.olist_order_items_dataset o
	JOIN dbo.olist_sellers_dataset s
	ON o.seller_id = s.seller_id
	GROUP BY s.seller_id,s.Seller_state
)t 
WHERE seller_rank <=10


--Do late orders get low review score? compare late orders and ontime orders


WITH Review_score AS (
SELECT 
order_id, 
AVG(1 * review_score) AS review_score 
FROM dbo.olist_order_reviews_dataset
WHERE review_score IS NOT NULL
GROUP BY order_id
)
SELECT 
CASE WHEN CAST(o.order_delivered_customer_date AS DATE) > CAST(o.order_estimated_delivery_date AS DATE)
    THEN 'Late' ELSE 'On time /early' END AS Delivery_outcome,
AVG(r.review_score) AS avg_review_score,
COUNT(o.order_id) AS orders,
CONCAT(SUM(CASE WHEN r.review_score <=2 THEN 1 ELSE 0 END * 100 )/ COUNT(*),'%') AS pct_low_scores
FROM dbo.olist_orders_dataset o
JOIN dbo.olist_order_reviews_dataset r
ON o.order_id = r.order_id
WHERE order_status = 'Delivered'
AND o.order_delivered_customer_date IS NOT NULL
AND o.order_estimated_delivery_date IS NOT NULL
GROUP BY CASE WHEN CAST(o.order_delivered_customer_date AS DATE) > CAST(o.order_estimated_delivery_date AS DATE)
    THEN 'Late' ELSE 'On time /early' END



SELECT 
order_id,
--how many are days are between purchase date and approved date
DATEDIFF(DAY,order_purchase_timestamp,order_approved_at) AS purchase_gap,
CASE WHEN DATEDIFF(DAY,order_purchase_timestamp,order_approved_at) >=100 THEN 'Extreme late'
     WHEN DATEDIFF(DAY,order_purchase_timestamp,order_approved_at) BETWEEN 30 AND 60 THEN 'Too late '
	 WHEN DATEDIFF(DAY,order_purchase_timestamp,order_approved_at) BETWEEN 20 AND 30 THEN 'Late '
	 WHEN DATEDIFF(DAY,order_purchase_timestamp,order_approved_at) BETWEEN 10 AND 20 THEN 'Normal '
	 WHEN DATEDIFF(DAY,order_purchase_timestamp,order_approved_at) < 10 THEN 'Perfect'
END AS approved_band,
--how many days are between purchase date and delivery date
DATEDIFF(DAY,order_purchase_timestamp,order_delivered_customer_date) AS deliver_days,
CASE WHEN DATEDIFF(DAY,order_purchase_timestamp,order_delivered_customer_date) BETWEEN 1 AND 20 THEN 'Good delivery'
     WHEN DATEDIFF(DAY,order_purchase_timestamp,order_delivered_customer_date) BETWEEN 20 AND 40 THEN 'Normal delivery '
	 WHEN DATEDIFF(DAY,order_purchase_timestamp,order_delivered_customer_date)BETWEEN 40 AND 60 THEN 'Late delivery '
	 WHEN DATEDIFF(DAY,order_purchase_timestamp,order_delivered_customer_date) BETWEEN 60 AND 100 THEN 'Too late delivery '
	 WHEN DATEDIFF(DAY,order_purchase_timestamp,order_delivered_customer_date) > 100 THEN 'Extreme late delivery'
END AS delivery_band
FROM dbo.olist_orders_dataset 
