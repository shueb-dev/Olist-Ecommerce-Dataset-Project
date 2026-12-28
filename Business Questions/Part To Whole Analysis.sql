/*
==========================================================================
Part_to_Whole Analysis
===========================================================================

Purposes: 
        -To find proportions of each part relatively each part 
		-To see categories contribute the most overall

SQL Functions Used:
                 Aggregate Functions : SUM() - Aggregates value per category
				 Window Functions    : SUM() OVER() for overall total
*/
--Business Question
--which payment method contribute the most overall payment value

WITH payment_method_comparison AS (
SELECT 
payment_type,
ROUND(SUM(payment_value),2) AS total_payment
FROM dbo.olist_order_payments_dataset
WHERE payment_value > 0
GROUP BY payment_type
)

SELECT 
payment_type,
total_payment,
ROUND(SUM(total_payment) OVER(),2) AS overall_payment,
CONCAT(ROUND(total_payment / SUM(total_payment) OVER()  * 100,2),'%') AS payment_method_percentage
FROM payment_method_comparison
ORDER BY total_payment DESC
