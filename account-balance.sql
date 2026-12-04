/*
COMPANY: Paypal

You are given a list of users and their opening account balance along with the transactions done by them. Write a SQL to calculate their account balance at the end of all the transactions. Please note that users can do transactions among themselves as well, display the output in ascending order of the final balance.

 


Table: users
+-----------------+-------------+
| COLUMN_NAME     | DATA_TYPE   |
+-----------------+-------------+
| user_id         | int         |
| username        | varchar(10) |
| opening_balance | int         |
+-----------------+-------------+

Table: transactions
+-------------+-----------+
| COLUMN_NAME | DATA_TYPE |
+-------------+-----------+
| id          | int       |
| from_userid | int       |
| to_userid   | int       |
| amount      | int       |
+-------------+-----------+
*/

-- Approach 1

-- list all transactions
WITH allTransactions AS
(
	-- all debit transactions
	SELECT
		from_userid AS user_id,
		-amount AS amount
	FROM transactions

	UNION ALL

	-- all credit transactions
	SELECT
		to_userid AS user_id,
		amount
	FROM transactions
)


-- get final balance
SELECT
	t1.username,
	t1.opening_balance + SUM(COALESCE(t2.amount, 0)) AS final_balance --  we sum all the transactions (credit + debit) and add it to the opening balance
FROM users t1
LEFT JOIN allTransactions t2
ON t1.user_id = t2.user_id
GROUP BY t1.username, t1.opening_balance
ORDER BY final_balance ASC;