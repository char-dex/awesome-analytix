/*
COMPANY: Zomato

Zomato is planning to offer a premium membership to customers who have placed multiple orders in a single day.

Your task is to write a SQL to find those customers who have placed multiple orders in a single day at least once , total order value generate by those customers and order value generated only by those orders, display the results in ascending order of total order value.

 

Table: orders (primary key : order_id)
+---------------+-------------+
| COLUMN_NAME   | DATA_TYPE   |
+---------------+-------------+
| customer_name | varchar(20) |
| order_date    | datetime    |
| order_id      | int         |
| order_value   | int         |
+---------------+-------------+
*/

-- get customers who have placed multiple orders at least ones in a single day
WITH dailyOrders AS
(
	SELECT
		customer_name,
		order_date:: DATE order_day,
		SUM(order_value) AS daily_order_value,
		COUNT(order_id) AS daily_order_count
	FROM orders
		GROUP BY 
		customer_name,
		order_date::DATE
)


-- Concept - BOOL_OR, FILTER
-- bool_or(expression) is an aggregate function that returns true if at least one input value in a group is true, and false otherwise. It ignores NULL values during evaluation
SELECT
	customer_name,
	SUM(daily_order_value) AS total_order_value,
	SUM(daily_order_value) FILTER(
		WHERE daily_order_count >= 2
	) AS order_value
FROM dailyOrders t1
GROUP BY customer_name
HAVING BOOL_OR(daily_order_count >= 2)
ORDER BY total_order_value