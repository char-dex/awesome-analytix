/*
COMPANY: TCS
 
Given two tables: income_tax_dates and users, write a query to identify users who either filed their income tax returns late or completely skipped filing for certain financial years.

A return is considered late if the return_file_date is after the file_due_date.
A return is considered missed if there is no entry for the user in the users table for a given financial year (i.e., the user did not file at all).
Your task is to generate a list of users along with the financial year for which they either filed late or missed filing, and also include a comment column specifying whether it is a 'late return' or 'missed'. The result should be sorted by financial year in ascending order.

 

Table: income_tax_dates
+-----------------+------------+
| COLUMN_NAME     | DATA_TYPE  |
+-----------------+------------+
| financial_year  | varchar(4) |
| file_start_date | date       |
| file_due_date   | date       |
+-----------------+------------+
Table: users
+------------------+------------+
| COLUMN_NAME      | DATA_TYPE  |
+------------------+------------+
| user_id          | int        |
| financial_year   | varchar(4) |
| return_file_date | date       |
+------------------+------------+
*/

-- A user did not file at all for a financial year.
-- This is trickier because:
-- Missing rows (financial year user missed) do not exist in the users table.
-- We must generate all possible (user, financial_year) combinations first.
WITH usersFinancialYearMapping AS
(
	SELECT
		t1.user_id,
		t2.financial_year,
		t2.file_due_date
	FROM (
		SELECT DISTINCT
			user_id
		FROM users
	) t1
	CROSS JOIN income_tax_dates t2
),

-- identify missed and late returns
lateMissedReturns AS
(
	SELECT
		t1.user_id,
		t1.financial_year,
		CASE
			WHEN t2.return_file_date > t1.file_due_date THEN 'late return'
			WHEN t2.return_file_date IS NULL THEN 'missed'
		END AS comment
	FROM usersFinancialYearMapping t1
	LEFT JOIN users t2
	ON 
		t1.user_id = t2.user_id
		AND t1.financial_year = t2.financial_year
)

SELECT
	*
FROM lateMissedReturns
WHERE comment IS NOT NULL
ORDER BY financial_year ASC;