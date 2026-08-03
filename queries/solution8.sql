-- Join relevant tables to find the category-wise distribution of pizzas.
-- Business Context: Shows menu variety across different pizza categories.
-- Technical Note: Used COUNT(DISTINCT) to prevent inflated counts caused by size variations in the pizzas table.

SELECT pt.category,
	   count(DISTINCT pt.pizza_type_id) AS number_of_pizzas
FROM pizza_types AS pt
LEFT JOIN pizzas AS p
	ON p.pizza_type_id = pt.pizza_type_id
GROUP BY pt.category;


