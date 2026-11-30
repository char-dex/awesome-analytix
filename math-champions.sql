/*
You are provided with two tables: Students and Grades. Write a SQL query to find students who have higher grade in Math than the average grades of all the students together in Math. Display student name and grade in Math order by grades.

 

Tables: Students
+--------------+-------------+
| COLUMN_NAME  | DATA_TYPE   |
+--------------+-------------+
| class_id     | int         |
| student_id   | int         |
| student_name | varchar(20) |
+--------------+-------------+

Tables: Grades
+-------------+-------------+
| COLUMN_NAME | DATA_TYPE   |
+-------------+-------------+
| student_id  | int         |
| subject     | varchar(20) |
| grade       | int         |
+-------------+-------------+
*/


SELECT
	t1.student_name,
	t2.grade AS math_grade
FROM students t1
INNER JOIN grades t2 
ON 
	t1.student_id = t2.student_id
	AND t2.subject = 'Math'
WHERE t2.grade > (
	SELECT
		ROUND(AVG(grade), 2) AS avg_math_grade
	FROM grades
	WHERE subject = 'Math'
)
ORDER BY math_grade ASC;