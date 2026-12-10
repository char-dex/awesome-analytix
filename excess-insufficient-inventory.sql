/*
COMPANY: Flipkart

Suppose you are a data analyst working for Flipkart. Your task is to identify excess and insufficient inventory at various Flipkart warehouses in terms of no of units and cost.  Excess inventory is when inventory levels are greater than inventory targets else its insufficient inventory.

Write an SQL to derive excess/insufficient Inventory volume and value in cost for each location as well as at overall company level, display the results in ascending order of location id.

 

Table: inventory
+------------------+-----------+
| COLUMN_NAME      | DATA_TYPE |
+------------------+-----------+
| inventory_level  | int       |
| inventory_target | int       |
| location_id      | int       |
| product_id       | int       |
+------------------+-----------+
Table: products
+-------------+--------------+
| COLUMN_NAME | DATA_TYPE    |
+-------------+--------------+
| product_id  | int          |
| unit_cost   | decimal(5,2) |
+-------------+--------------+
*/

-- Concept of ROLLUP.
-- GROUP BY ROLLUP is an extension of the standard GROUP BY clause. 
-- It is used to generate hierarchical subtotals and a grand total within a single
-- query, eliminating the need to write multiple complex queries joined by UNION ALL

SELECT
	COALESCE(t1.location_id::VARCHAR, 'Overall') AS location_id,
	SUM(t1.inventory_level - t1.inventory_target) AS excess_insufficient_qty,
	SUM((t1.inventory_level - t1.inventory_target) * t2.unit_cost) AS excess_insufficient_value
FROM inventory t1
INNER JOIN products t2 ON t1.product_id = t2.product_id
GROUP BY ROLLUP(t1.location_id)
ORDER BY t1.location_id ASC;