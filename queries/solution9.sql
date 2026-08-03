-- Group the orders by date and calculate the average number of pizzas ordered per day.
-- Business Context: Critical daily benchmark. Kept decimal places (138.47) instead of rounding 
-- to whole numbers because precise averages are required for long-term operational and budget planning.
-- Technical Note: Multiplied by 1.0 to convert integer to decimal/float and avoid integer truncation.

; WITH DailyPizzaSales
AS (
	SELECT o.order_date,
		   SUM(od.quantity) AS total_quantity
	FROM Orders AS o
	LEFT JOIN Order_Details AS od
		ON o.order_id = od.order_id
	GROUP BY o.order_date
	)

SELECT CAST(AVG(total_quantity * 1.0) AS DECIMAL(10, 2)) AS pizzas_per_day
FROM DailyPizzaSales;