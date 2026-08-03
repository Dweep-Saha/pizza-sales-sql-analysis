-- Identify the most common pizza size ordered.
-- Business Context: Helps inventory management stock up on the most popular box/base sizes.

SELECT TOP 1 p.size, SUM(od.quantity) AS most_common_pizza_size_ordered
FROM [dbo].[Order_Details] AS od
LEFT JOIN [dbo].[pizzas] AS p
ON od.pizza_id = p.pizza_id
GROUP BY p.size
ORDER BY SUM(od.quantity) DESC