/*
COMPANY: Deloitte

You are provided with a table that lists various product categories, each containing a comma-separated list of products. Your task is to write a SQL query to count the number of products in each category. Sort the result by product count & category in ASC order

 

Tables: categories
+-------------+-------------+
| COLUMN_NAME | DATA_TYPE   |
+-------------+-------------+
| category    | varchar(50) |
| products    | varchar(75) |
+-------------+-------------+
*/

SELECT
	category,
	CASE
		WHEN products IS NULL OR products = '' THEN 0
		ELSE LENGTH(products) - LENGTH(REPLACE(products, ',', '')) + 1
	END AS product_count
FROM categories
ORDER BY 
	product_count ASC,
	category ASC;