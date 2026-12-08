/*
COMPANY: Airbnb

You are planning to list a property on Airbnb. To maximize profits, you need to analyze the Airbnb data for the month of January 2023 to determine the best room type for each location. The best room type is based on the maximum average occupancy during the given month.

Write an SQL query to find the best room type for each location based on the average occupancy days. Order the results in descending order of average occupancy days, rounded to 2 decimal places.

 

Table: listings
+----------------+---------------+
| COLUMN_NAME    | DATA_TYPE     |
+----------------+---------------+
| listing_id     | int           |
| host_id        | int           |
| location       | varchar(20)   |
| room_type      | varchar(20)   |
| price          | decimal(10,2) |
| minimum_nights | int           |
+----------------+---------------+
Table: bookings
+---------------+-----------+
| COLUMN_NAME   | DATA_TYPE |
+---------------+-----------+
| booking_id    | int       |
| checkin_date  | date      |
| checkout_date | date      |
| listing_id    | int       |
+---------------+-----------+
*/

-- we calculate no of days room booked. granuality is listing, not host_id
WITH numberOfDaysBooked AS
(
	SELECT
		t1.location,
		t1.room_type,
		t1.listing_id,
		SUM(t2.checkout_date - t2.checkin_date) AS no_days_booked
	FROM listings t1
	LEFT JOIN bookings t2
	ON t1.listing_id = t2.listing_id
	WHERE 
		t2.checkin_date BETWEEN '2023-01-01' AND '2023-01-31'
		AND t2.checkout_date BETWEEN '2023-01-01' AND '2023-01-31'
	GROUP BY t1.location, t1.room_type, t1.listing_id
),

-- we calculate avg days occupied per location, room_type
avgBookingRanked AS
(
	SELECT
		location,
		room_type,
		ROUND(AVG(no_days_booked * 1.0), 2) AS avg_book_days,
		DENSE_RANK() OVER(
			PARTITION BY
				location
			ORDER BY ROUND(AVG(no_days_booked * 1.0), 2) DESC
		) AS rnk
	FROM numberOfDaysBooked
	GROUP BY location, room_type
)

-- final query
SELECT
	location,
	room_type,
	avg_book_days
FROM avgBookingRanked
WHERE rnk <= 1
ORDER BY avg_book_days DESC;