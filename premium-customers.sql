/*
COMPANY: Amazon

An e-commerce company want to start special reward program for their premium customers.  The customers who have placed a greater number of orders than the average number of orders placed by customers are considered as premium customers.

 

Write an SQL to find the list of premium customers along with the number of orders placed by each of them, display the results in highest to lowest no of orders.

 

Table: orders (primary key : order_id)
+---------------+-------------+
| COLUMN_NAME   | DATA_TYPE   |
+---------------+-------------+
| order_id      | int         |
| order_date    | date        |
| customer_name | varchar(20) |
| sales         | int         |
+---------------+-------------+
*/

-- we calculate no. of orders per customer
WITH ordersPerCustomer AS
(
	SELECT
		customer_name,
		COUNT(*) AS no_orders
	FROM orders
	GROUP BY customer_name
)

-- we get customers no of orders > avg customers order
SELECT
	customer_name,
	no_orders
FROM ordersPerCustomer
WHERE no_orders > (
	SELECT
		AVG(no_orders)
	FROM ordersPerCustomer
)
ORDER BY no_orders DESC;