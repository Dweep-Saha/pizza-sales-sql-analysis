-- List the top 5 most ordered pizza types along with their quantities.
-- Business Context: Identifies best-selling product lines for marketing and demand forecasting.

SELECT TOP 5 pt.name, SUM(od.quantity) AS quantity
FROM [dbo].[pizza_types] AS pt
JOIN [dbo].[pizzas] AS p
	ON pt.pizza_type_id = p.pizza_type_id
JOIN [dbo].[Order_Details] AS od
	ON p.pizza_id = od.pizza_id
GROUP BY pt.name
ORDER BY SUM(od.quantity) DESC;