-- Join the necessary tables to find the total quantity of each pizza category ordered.
-- Business Context: Helps inventory managers understand overall category demand to prioritize ingredient sourcing.

SELECT pt.category, 
	   SUM(od.quantity) AS total_quantity
FROM [dbo].[pizza_types] AS pt
JOIN [dbo].[pizzas] AS p
	ON pt.pizza_type_id = p.pizza_type_id
JOIN [dbo].[Order_Details] AS od
	ON p.pizza_id = od.pizza_id
GROUP BY pt.category
ORDER BY SUM(od.quantity) DESC