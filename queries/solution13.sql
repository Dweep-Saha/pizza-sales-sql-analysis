-- Determine the top 3 most ordered pizza types based on revenue for each pizza category.
-- Business Context: Pinpoints top performer products within each specific menu category.
-- Technical Note: Used DENSE_RANK() combined with PARTITION BY to rank pizzas independently per category.

; WITH PizzaRevenue 
AS (
    SELECT 
        pt.category,
        pt.name AS pizza_name,
        SUM(od.quantity * p.price) AS total_revenue,
        DENSE_RANK() OVER (PARTITION BY pt.category ORDER BY SUM(od.quantity * p.price) DESC) AS revenue_rank
    FROM order_details AS od
    JOIN pizzas AS p 
        ON od.pizza_id = p.pizza_id
    JOIN pizza_types AS pt 
        ON pt.pizza_type_id = p.pizza_type_id
    GROUP BY pt.category, pt.name
)

SELECT 
    category,
    pizza_name,
    CAST(total_revenue AS DECIMAL(10,2)) AS total_revenue,
    revenue_rank
FROM PizzaRevenue
WHERE revenue_rank <= 3
ORDER BY category, revenue_rank;