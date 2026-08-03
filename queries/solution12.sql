-- Analyze the cumulative revenue generated over time.
-- Business Context: Tracks sales growth trajectory over time to measure business scaling and daily accumulation.
-- Technical Note: Applied SUM() Window Function with OVER(ORDER BY) to calculate running/cumulative totals.

; WITH DailySales
AS (
	SELECT o.order_date,
		   CAST(SUM(od.quantity * p.price) AS DECIMAL(10,2)) AS daily_revenue
	FROM order_details AS od
	JOIN pizzas AS p
		ON od.pizza_id = p.pizza_id
	JOIN orders AS o
		ON o.order_id = od.order_id
	GROUP BY o.order_date
	)

SELECT 
    order_date,
    daily_revenue,
    SUM(daily_revenue) OVER (ORDER BY order_date) AS cumulative_revenue
FROM DailySales;