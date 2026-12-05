/*
COMPANY: Walmart

You are given a products table where a new row is inserted every time the price of a product changes. Additionally, there is a transaction table containing details such as order_date and product_id for each order.

Write an SQL query to calculate the total sales value for each product, considering the cost of the product at the time of the order date, display the output in ascending order of the product_id.

 

Table: products
+-------------+-----------+
| COLUMN_NAME | DATA_TYPE |
+-------------+-----------+
| product_id  | int       |
| price       | int       |
| price_date  | date      |
+-------------+-----------+
Table: orders 
+-------------+-----------+
| COLUMN_NAME | DATA_TYPE |
+-------------+-----------+
| order_id    | int       |
| order_date  | date      |
| product_id  | int       |
+-------------+-----------+
*/

-- we calculate price duration window
WITH priceWindow AS
(
	SELECT
		product_id,
		price,
		price_date AS start_date,
		LEAD((price_date + INTERVAL '-1 DAY')::DATE, 1, NOW()::DATE) OVER(
			PARTITION BY
				product_id
			ORDER BY price_date ASC
		) AS end_date
	FROM products t1
)

-- we apply join conditioned on price window 
SELECT
	t1.product_id,
	SUM(t1.price) AS total_sales
FROM priceWindow t1
INNER JOIN orders t2
ON 
	t1.product_id = t2.product_id
	AND t2.order_date >= t1.start_date
	AND t2.order_date <= t1.end_date
GROUP BY t1.product_id
ORDER BY t1.product_id ASC;