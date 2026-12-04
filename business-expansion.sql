/*
COMPANY: Amazon

Amazon is expanding their pharmacy business to new cities every year. You are given a table of business operations where you have information about cities where Amazon is doing operations along with the business date information.

Write a SQL to find year wise number of new cities added to the business, display the output in increasing order of year.

 

Table: business_operations
+---------------+-----------+
| COLUMN_NAME   | DATA_TYPE |
+---------------+-----------+
| business_date | date      |
| city_id       | int       |
+---------------+-----------+
*/

WITH yearWiseNewCities AS
(
	SELECT
		MIN(EXTRACT(YEAR FROM business_date)) AS first_operation_year,
		city_id
	FROM business_operations
	GROUP BY city_id
	ORDER BY first_operation_year
)

SELECT
	first_operation_year,
	COUNT(*) AS no_of_cities
FROM yearWiseNewCities
GROUP BY first_operation_year
ORDER BY first_operation_year ASC;