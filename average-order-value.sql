/*
COMPANY: Google

Write an SQL query to determine the transaction date with the lowest average order value (AOV) among all dates recorded in the transaction table. Display the transaction date, its corresponding AOV, and the difference between the AOV for that date and the highest AOV for any day in the dataset. Round the result to 2 decimal places.

 

Table: transactions 
+--------------------+--------------+
| COLUMN_NAME        | DATA_TYPE    |
+--------------------+--------------+
| order_id           | int          |
| transaction_amount | decimal(5,2) |
| transaction_date   | date         |
| user_id            | int          |
+--------------------+--------------+
*/

-- we calculate aov per transaction date
WITH AOVPerTransaction AS
(
	SELECT
		transaction_date,
		ROUND(AVG(transaction_amount), 2) AS aov
	FROM transactions
	GROUP BY transaction_date
),

-- we calculate min and max aov across all transaction dates
minMaxAOV AS
(
	SELECT
		*,
		MIN(aov) OVER(ORDER BY aov ASC) AS min_aov,
		MAX(aov) OVER(ORDER BY aov DESC) AS max_aov
	FROM AOVPerTransaction
)

-- final query
SELECT
	transaction_date,
	aov,
	max_aov - min_aov AS diff_from_highest_aov
FROM minMaxAOV
WHERE aov = min_aov;