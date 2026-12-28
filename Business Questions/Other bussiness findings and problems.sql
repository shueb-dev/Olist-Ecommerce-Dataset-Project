/*
=====================================
Other Business Findings and problems
======================================
*/


--Which top 10 seller generates the largest revenue and which state does it come from

WITH seller_revenue AS (
	SELECT 
	s.seller_id,
	s.seller_state,
	ROUND(SUM(o.price),2) AS revenue
	FROM dbo.olist_order_items_dataset o
	JOIN dbo.olist_sellers_dataset s
	ON o.seller_id = s.seller_id
	GROUP BY s.seller_id,s.Seller_state
)
,
ranked_sellers AS (
  SELECT
  seller_id,
  seller_state,
  revenue,
  DENSE_RANK() OVER(ORDER BY revenue) AS seller_rank 
  FROM seller_revenue
)

SELECT *
FROM ranked_sellers
WHERE seller_rank <= 10
ORDER BY seller_rank ASC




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
CONCAT(SUM(CASE WHEN r.review_score <=2 THEN 1 ELSE 0 END )* 100  / COUNT(*),'%') AS pct_low_scores
FROM dbo.olist_orders_dataset o
JOIN Review_score r
ON o.order_id = r.order_id
WHERE order_status = 'Delivered'
AND o.order_delivered_customer_date IS NOT NULL
AND o.order_estimated_delivery_date IS NOT NULL
GROUP BY CASE WHEN CAST(o.order_delivered_customer_date AS DATE) > CAST(o.order_estimated_delivery_date AS DATE)
    THEN 'Late' ELSE 'On time /early' END





-- How long does it take for an order to be approved after purchase?
-- How long does it take for an order to reach the customer?

SELECT
    order_id,

    DATEDIFF(
        DAY,
        order_purchase_timestamp,
        order_approved_at
    ) AS purchase_gap,

    CASE
        WHEN order_approved_at IS NULL THEN 'Not available'
        WHEN DATEDIFF(DAY, order_purchase_timestamp, order_approved_at) < 0
            THEN 'Invalid date'
        WHEN DATEDIFF(DAY, order_purchase_timestamp, order_approved_at) < 10
            THEN 'Fast approval'
        WHEN DATEDIFF(DAY, order_purchase_timestamp, order_approved_at) < 20
            THEN 'Normal approval'
        WHEN DATEDIFF(DAY, order_purchase_timestamp, order_approved_at) < 30
            THEN 'Slow approval'
        ELSE 'Very slow approval'
    END AS approved_band,

    DATEDIFF(
        DAY,
        order_purchase_timestamp,
        order_delivered_customer_date
    ) AS deliver_days,

    CASE
        WHEN order_delivered_customer_date IS NULL
            THEN 'Not delivered'
        WHEN DATEDIFF(DAY, order_purchase_timestamp, order_delivered_customer_date) < 0
            THEN 'Invalid date'
        WHEN DATEDIFF(DAY, order_purchase_timestamp, order_delivered_customer_date) < 20
            THEN 'Fast delivery'
        WHEN DATEDIFF(DAY, order_purchase_timestamp, order_delivered_customer_date) < 40
            THEN 'Normal delivery'
        WHEN DATEDIFF(DAY, order_purchase_timestamp, order_delivered_customer_date) < 60
            THEN 'Slow delivery'
        ELSE 'Very slow delivery'
    END AS delivery_band

FROM dbo.olist_orders_dataset;