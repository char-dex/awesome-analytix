/*
COMPANY: LinkedIn

Write an SQL query to find the course names where the average score (calculated only for students who have scored less than 70 in at least one course) is greater than 70. Sort the result by the average score in descending order.

 

Table: students
+-------------+------------+
| COLUMN_NAME | DATA_TYPE  |
+-------------+------------+
| student_id  | int        |
| course_name | VARCHAR(10)|
| score       | int        |
+-------------+------------+
*/

select * from students;

SELECT
	course_name,
	AVG(score) AS avg_score
FROM students
WHERE student_id IN (
	SELECT 
		student_id
	FROM students
	GROUP BY student_id
	HAVING BOOL_OR(score < 70) -- To check if at least one
)
GROUP BY course_name
HAVING AVG(score) > 70;