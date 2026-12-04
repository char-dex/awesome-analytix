/*
COMPANY: TCS

TCS wants to award employees based on number of projects completed by each individual each month.  Write an SQL to find best employee for each month along with number of projects completed by him/her in that month, display the output in descending order of number of completed projects & employee name.

Table: projects
+-------------------------+-------------+
| COLUMN_NAME             | DATA_TYPE   |
+-------------------------+-------------+
| project_id              | int         |
| employee_name           | varchar(10) |
| project_completion_date | date        |
+-------------------------+-------------+
*/


-- we get no of projects completed per employee per month
WITH employeeMonthlyProjectStatus AS
(
	SELECT
		employee_name,
		COUNT(DISTINCT project_id) AS no_of_completed_projects,
		TO_CHAR(project_completion_date, 'YYYYMM') AS year_month
	FROM projects
	GROUP BY 
		TO_CHAR(project_completion_date, 'YYYYMM'),
		employee_name
),

-- we rank the employee based on no of projects completed per month
employeesRanked AS
(
	SELECT
		*,
		DENSE_RANK() OVER(
			PARTITION BY year_month
			ORDER BY no_of_completed_projects DESC
		) AS rnk
	FROM employeeMonthlyProjectStatus
)

-- we get employee that will be awarded
SELECT
	employee_name,
	no_of_completed_projects,
	year_month
FROM employeesRanked
WHERE rnk <= 1
ORDER BY 
	no_of_completed_projects DESC,
	employee_name DESC