/*
COMPANY: Microsoft

You are given the data of employees along with their salary and department. Write an SQL to find list of employees who have salary greater than average employee salary of the company.  However, while calculating the company average salary to compare with an employee salary do not consider salaries of that employee's department, display the output in ascending order of employee ids.

 

Table: employee
+-------------+-------------+
| COLUMN_NAME | DATA_TYPE   |
+-------------+-------------+
| emp_id      | int         |
| salary      | int         |
| department  | varchar(15) |
+-------------+-------------+
*/

SELECT
	t1.emp_id,
	t1.salary,
	t1.department
FROM employee t1
JOIN employee t2
ON t1.department != t2.department
GROUP BY t1.emp_id, t1.department, t1.salary
HAVING t1.salary > AVG(t2.salary)
ORDER BY t1.emp_id ASC;