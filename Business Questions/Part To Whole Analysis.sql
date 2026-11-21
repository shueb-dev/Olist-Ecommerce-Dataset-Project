/*
==========================================================================
Part_to_Whole Analysis
===========================================================================

Purposes: 
        -To find proportions of each part relatively each part 
		-To see categories contrbute the most overall

SQL Functions Used:
                 Aggergate Functions : SUM() - Aggregates value per category
				 Window Functions    : SUM() OVER() for overall total
*/

--which payment method contribute the most overall payment value

WITH payment_method_comparsion AS (
SELECT 
payment_type,
SUM(payment_value) AS total_payment
FROM dbo.olist_order_payments_dataset
WHERE payment_value > 0
GROUP BY payment_type
)

SELECT 
payment_type,
total_payment,
SUM(total_payment) OVER() AS overall_paymemt,
CONCAT(ROUND(total_payment / SUM(total_payment) OVER()  * 100,2),'%') AS payment_method_percentage
FROM payment_method_comparsion
ORDER BY total_payment DESC
