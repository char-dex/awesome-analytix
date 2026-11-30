/*
You have access to data from an electricity billing system, detailing the electricity usage and cost for specific households over billing periods in the years 2023 and 2024. Your objective is to present the total electricity consumption, total cost and average monthly consumption for each household per year display the output in ascending order of each household id & year of the bill.

 

Tables: electricity_bill
+-----------------+---------------+
| COLUMN_NAME     | DATA_TYPE     |
+-----------------+---------------+
| bill_id         | int           |
| household_id    | int           |
| billing_period  | varchar(7)    |
| consumption_kwh | decimal(10,2) |
| total_cost      | decimal(10,2) |
+-----------------+---------------+
*/

SELECT
	household_id,
	LEFT(TRIM(billing_period), 4) AS bill_year,
	SUM(consumption_kwh) AS consumption_kwh,
	SUM(total_cost) AS total_cost,
	ROUND(AVG(consumption_kwh), 2) AS avg_consumption_kwh
FROM electricity_bill
GROUP BY 
	household_id, 
	LEFT(TRIM(billing_period), 4)
ORDER BY
	household_id ASC,
	bill_year ASC;