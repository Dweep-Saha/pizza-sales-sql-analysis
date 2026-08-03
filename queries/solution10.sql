-- Determine the top 3 most ordered pizza types based on revenue.
-- Business Context: Identifies primary revenue drivers among individual pizza types.
-- Technical Note: Ordered by aggregated revenue descending with TOP 3 filter.

SELECT TOP 3 pt.name
	,SUM(p.price * od.quantity) AS revenue
FROM pizza_types AS pt
JOIN pizzas AS p
	ON pt.pizza_type_id = p.pizza_type_id
JOIN Order_Details AS od
	ON od.pizza_id = p.pizza_id
GROUP BY pt.name
ORDER BY revenue DESC