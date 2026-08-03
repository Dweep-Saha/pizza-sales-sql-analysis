-- Identify the highest-priced pizza
-- Insight: Including 'size' gives a clearer business picture of which specific variant costs the most.

SELECT TOP 1 pt.name, p.size, ROUND(p.price, 2) AS highest_priced_pizza
FROM [dbo].[pizza_types] AS pt
LEFT JOIN [dbo].[pizzas] AS p
ON pt.pizza_type_id = p.pizza_type_id
ORDER BY p.price DESC