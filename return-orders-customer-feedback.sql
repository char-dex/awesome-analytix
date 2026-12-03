/*
COMPANY: Amazon

Namastekart, an e-commerce company, has observed a notable surge in return orders recently. They suspect that a specific group of customers may be responsible for a significant portion of these returns. To address this issue, their initial goal is to identify customers who have returned more than 50% of their orders. This way, they can proactively reach out to these customers to gather feedback.

 

Write an SQL to find list of customers along with their return percent (Round to 2 decimal places), display the output in ascending order of customer name.


Table: orders (primary key : order_id)
+---------------+-------------+
| COLUMN_NAME   | DATA_TYPE   |
+---------------+-------------+
| customer_name | varchar(10) |
| order_date    | date        |
| order_id      | int         |
| sales         | int         |
+---------------+-------------+
Table: returns (primary key : order_id)
+-------------+-----------+
| COLUMN_NAME | DATA_TYPE |
+-------------+-----------+
| order_id    | int       |
| return_date | date      |
+-------------+-----------+
*/


SELECT
	t1.customer_name,
	ROUND(SUM(
		CASE
			WHEN t2.order_id IS NULL THEN 0 ELSE 1
		END
	) * 100.0 / COUNT(DISTINCT t1.order_id), 2) AS return_percent
FROM orders t1
LEFT JOIN returns t2 ON t1.order_id = t2.order_id
GROUP BY t1.customer_name
HAVING 
	ROUND(SUM(
		CASE
			WHEN t2.order_id IS NULL THEN 0 ELSE 1
		END
	) * 100.0 / COUNT(DISTINCT t1.order_id), 2) > 50.0
ORDER BY t1.customer_name ASC;