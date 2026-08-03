-- Calculate the total revenue generated from pizza sales.
-- Business Context: Represents gross sales value across all orders.
-- Technical Note: Kept 2 decimal places to maintain standard currency format.

SELECT ROUND(SUM(p.price * od.quantity), 2) AS total_revenue
FROM [dbo].[Order_Details] AS od
LEFT JOIN [dbo].[pizzas] AS p
ON od.pizza_id = p.pizza_id