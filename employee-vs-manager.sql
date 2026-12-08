/*
COMPANY: Accenture

You are given the table of employee details. Write an SQL to find details of employee with salary more than their manager salary but they joined the company after the manager joined.

Display employee name, salary and joining date along with their manager's salary and joining date, sort the output in ascending order of employee name.

Please note that manager id in the employee table referring to emp id of the same table.

 

Table: employee
+--------------+-------------+
| COLUMN_NAME  | DATA_TYPE   |
+--------------+-------------+
| emp_id       | int         |
| emp_name     | varchar(10) |
| joining_date | date        |
| salary       | int         |
| manager_id   | int         |
+--------------+-------------+
*/ 

SELECT
	t1.emp_name,
	t1.salary,
	t1.joining_date,
	t2.salary AS manager_salary,
	t2.joining_date AS manager_joining_date
FROM employee t1
INNER JOIN employee t2
ON 
	t1.manager_id = t2.emp_id
	AND t1.joining_date > t2.joining_date
	AND t1.salary > t2.salary
ORDER BY t1.emp_name ASC;