/*
COMPANY: Flipkart

Flipkart an ecommerce company wants to find out its top most selling product by quantity in each category. In case of a tie when quantities sold are same for more than 1 product, then we need to give preference to the product with higher sales value.

Display category and product in output with category in ascending order.

 

Table: orders
+-------------+-------------+
| COLUMN_NAME | DATA_TYPE   |
+-------------+-------------+
| category    | varchar(50) |
| order_id    | int         |
| product_id  | varchar(20) |
| quantity    | int         |
| unit_price  | int         |
+-------------+-------------+
*/

-- we rank products in each category by quantity and sales value
WITH ordersRanked AS
(
	SELECT
		*,
		RANK() OVER(
			PARTITION BY 
				category
			ORDER BY 
				quantity DESC,
				(unit_price * quantity) DESC
		) AS rnk
	FROM orders
)


-- we select only the top product in each category
SELECT
	category,
	product_id
FROM ordersRanked
WHERE rnk <= 1
ORDER BY category ASC;