/*
==========================================================================
Data Segmentation
==========================================================================

Purposes:
        -To group data into meaningful insights for targated insights
		-For customer segmentations product categorizations and regional analysis

SQL Functions Used: 
                  -CASE -Defines custom segmentations logic
				  -GROUP BY -Group Data into segments

*/

--Segment orders into order_status 

SELECT 
COUNT(order_id) AS count_orders,
order_status
FROM dbo.olist_orders_dataset
GROUP BY order_status
ORDER BY count_orders DESC
