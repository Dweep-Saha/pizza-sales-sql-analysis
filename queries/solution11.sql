-- Calculate the percentage contribution of each pizza type to total revenue.
-- Business Context: Helps stakeholders analyze category performance and sales share percentage.
-- Technical Note: Utilized CTE to pre-aggregate category revenue before computing percentage relative to total revenue.

; WITH category_revenue_table
AS (
	SELECT pt.category
		,SUM(p.price * od.quantity) AS revenue
	FROM pizza_types AS pt
	JOIN pizzas AS p
		ON pt.pizza_type_id = p.pizza_type_id
	JOIN Order_Details AS od
		ON od.pizza_id = p.pizza_id
	GROUP BY pt.category
	)

SELECT category,
	   CONCAT (CAST((revenue * 100.00) / (SELECT SUM(revenue)FROM category_revenue_table) AS DECIMAL(10, 2)),'%') AS percentage_contribution
FROM category_revenue_table

ORDER BY ((revenue * 100.00) / (SELECT SUM(revenue)FROM category_revenue_table)) DESC