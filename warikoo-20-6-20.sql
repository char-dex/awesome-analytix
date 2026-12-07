/*
COMPANY: Accenture

Ankur Warikoo, an influential figure in Indian social media, shares a guideline in one of his videos called the 20-6-20 rule for determining whether one can afford to buy a phone or not. The rule for affordability entails three conditions:

 

1. Having enough savings to cover a 20 percent down payment.
2. Utilizing a maximum 6-month EMI plan (no-cost) for the remaining cost.
3. Monthly EMI should not exceed 20 percent of one's monthly salary.
Given the salary and savings of various users, along with data on phone costs, the task is to write an SQL to generate a list of phones (comma-separated) that each user can afford based on these criteria, display the output in ascending order of the user name.

 

Table: users
+----------------+-------------+
| COLUMN_NAME    | DATA_TYPE   |
+----------------+-------------+
| user_name      | varchar(10) |
| monthly_salary | int         |
| savings        | int         |
+----------------+-------------+
Table: phones
+-------------+-------------+
| COLUMN_NAME | DATA_TYPE   |
+-------------+-------------+
| cost        | int         |
| phone_name  | varchar(15) |
+-------------+-------------+
*/

SELECT
	t1.user_name,
	string_agg(t2.phone_name, ',' ORDER BY t2.phone_name)
FROM users t1
CROSS JOIN phones t2
WHERE
	t1.savings >= 0.2 * t2.cost
	AND (t2.cost - (t2.cost * 0.2)) / 6 <= 0.2 * t1.monthly_salary
GROUP BY t1.user_name
ORDER BY t1.user_name ASC;