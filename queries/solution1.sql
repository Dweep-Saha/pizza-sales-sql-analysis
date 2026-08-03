-- Retrieve the total number of orders placed.
-- Business Context: Essential KPI to measure overall business order volume.

SELECT COUNT(order_id) AS total_orders
FROM Orders