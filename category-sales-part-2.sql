/*
COMPANY: Flipkart

Question 2: Write an SQL query to retrieve the total sales amount in each category. Include all categories, if no products were sold in a category display as 0. Display the output in ascending order of total_sales.

Tables: sales
+-------------+-----------+
| COLUMN_NAME | DATA_TYPE |
+-------------+-----------+
| amount      | int       |
| category_id | int       |
| sale_date   | date      |
| sale_id     | int       |
+-------------+-----------+
Tables: Categories
+---------------+-------------+
| COLUMN_NAME   | DATA_TYPE   |
+---------------+-------------+
| category_id   | int         |
| category_name | varchar(12) |
+---------------+-------------+
*/

SELECT
	t1.category_name,
	SUM(COALESCE(amount, 0)) AS total_sales
FROM categories t1
LEFT JOIN sales t2
ON
	t1.category_id = t2.category_id
GROUP BY t1.category_name
ORDER BY total_sales ASC;