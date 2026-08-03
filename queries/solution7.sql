-- Determine the distribution of orders by hour of the day.
-- Business Context: Identifies peak sales hours (e.g., lunch & dinner time) to optimize staff scheduling and kitchen rush.
-- Technical Note: Extracted hour using DATEPART() function.

SELECT DATEPART(hour, order_time) AS Hour,
	   COUNT(order_id) AS number_of_orders
FROM Orders
GROUP BY DATEPART(hour, order_time)
ORDER BY COUNT(order_id) DESC