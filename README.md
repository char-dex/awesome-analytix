# Awesome Analytix

A collection of practical SQL problems commonly encountered in analytics and data-engineering interviews.

## Problems

| Company | Problem | Topic | SQL file |
| --- | --- | --- | --- |
| Fractal Analytics | Find the customer with the highest total expenditure | Aggregation, grouping, sorting | [deliveroo-top-customer.sql](deliveroo-top-customer.sql) |
| Infosys | Summarize yearly household electricity consumption and cost | Date extraction, aggregation, averages | [electricity-consumption.sql](electricity-consumption.sql) |
| Adobe | List borrowers and their books alphabetically | Joins, aggregation, ordered strings | [library-borrowing-habits.sql](library-borrowing-habits.sql) |
| Infosys | Find students whose Math grade exceeds the Math average | Subqueries, joins, filtering | [math-champions.sql](math-champions.sql) |
| Walmart | Categorize products by price range | Conditional grouping, counting | [product-category.sql](product-category.sql) |
| Flipkart | Retrieve weekday sales totals for February 2022 by category | Date filtering, weekday filtering, aggregation | [category-sales-part-1.sql](category-sales-part-1.sql) |
| Flipkart | Retrieve total sales for every category, including categories with no sales | Outer joins, aggregation, null handling | [category-sales-part-2.sql](category-sales-part-2.sql) |
| Accenture | Calculate average employee salary for each salary level | Conditional labels, grouping, averages | [employee-salary-levels.sql](employee-salary-levels.sql) |
| Flipkart | Find positive product reviews containing "excellent" or "amazing" | Pattern matching, case-insensitive filtering | [product-reviews.sql](product-reviews.sql) |
| Infosys | Find categories with an average price above 500 and at least 20 items, with a 12-month warranty or longer | Conditional filtering, grouping, aggregates, HAVING | [electronics-items-sales.sql](electronics-items-sales.sql) |
| Airbnb | Find the top 2 hosts by average listing rating, considering hosts with at least 2 listings | Joins, grouping, HAVING, sorting, limits | [airbin-top-hosts.sql](airbin-top-hosts.sql) |
| Deloitte | Extract domain names from customer email addresses | String functions, text extraction | [domain-names.sql](domain-names.sql) |
| Deloitte | Find employees not mentored by employee 3, including employees without a mentor | Filtering, NULL handling | [employee-mentor.sql](employee-mentor.sql) |
| LinkedIn | Find top-voice creators based on follower count, December post count, and impressions | Date filtering, joins, grouping, HAVING | [linkedin-top-voice.sql](linkedin-top-voice.sql) |
| Amazon | Find customers whose order count is above the customer average | CTEs, aggregation, subqueries | [premium-customers.sql](premium-customers.sql) |
| Amazon | Find customers who returned more than 50% of their orders | Joins, conditional aggregation, percentages, HAVING | [return-orders-customer-feedback.sql](return-orders-customer-feedback.sql) |
| LinkedIn | Find courses with an average score above 70 among students who scored below 70 in at least one course | Subqueries, boolean aggregation, averages | [subject-average-score.sql](subject-average-score.sql) |
| PayPal | Calculate each user's final account balance after all debit and credit transactions | CTEs, joins, conditional sums, sorting | [account-balance.sql](account-balance.sql) |
| TCS | Find the best employee in each month based on completed projects | CTEs, window functions, ranking, date formatting | [best-employee-award.sql](best-employee-award.sql) |
| Amazon | Count the number of new cities added to Amazon's operations each year | CTEs, grouping, date extraction | [business-expansion.sql](business-expansion.sql) |
| Flipkart | Find the top-selling product in each category by quantity, with sales value as a tie-breaker | CTEs, window functions, ranking | [hero-products.sql](hero-products.sql) |
| TCS | Identify users who filed income tax returns late or missed filing in a financial year | Cross joins, left joins, conditional labels | [income-tex-returns.sql](income-tex-returns.sql) |
| Boat Lifestyle | Find creators with 100k+ followers on at least two platforms and 50k+ views on their latest YouTube video | CTEs, aggregation, window functions, filtering | [boat-lifestyle-marketing.sql](boat-lifestyle-marketing.sql) |
| Walmart | Calculate total sales using the product price valid on each order date | CTEs, window functions, range joins, aggregation | [dynamic-pricing.sql](dynamic-pricing.sql) |
| Twitter | Group users by the number of tweets they posted in 2022 | Date filtering, aggregation, grouping | [histogram-of-tweets.sql](histogram-of-tweets.sql) |
| LinkedIn | Find candidates with all the required skills for a Data Science job | Filtering, grouping, HAVING | [data-science-skills.sql](data-science-skills.sql) |
| Microsoft | Find employees whose salary exceeds the average salary of employees in other departments | Self-joins, grouping, HAVING, sorting | [highly-paid-employees.sql](highly-paid-employees.sql) |
| Infosys | Count Software Engineers, Data Professionals, and Managers in separate columns | Conditional aggregation, pattern matching | [software-vs-data-analytics-engineer.sql](software-vs-data-analytics-engineer.sql) |
| Accenture | Find phones each user can afford under the 20-6-20 rule | Cross joins, filtering, aggregation, ordered strings | [warikoo-20-6-20.sql](warikoo-20-6-20.sql) |
| Airbnb | Find the best room type for each location by average occupancy in January 2023 | Joins, date filtering, aggregation, ranking | [airbnb-business.sql](airbnb-business.sql) |
| Google | Find the date with the lowest average order value and its difference from the highest daily average | CTEs, aggregation, window functions | [average-order-value.sql](average-order-value.sql) |
| Facebook | Find the number of days between each qualifying user's first and last post in 2021 | Date filtering, aggregation, date arithmetic | [average-post-haitus.sql](average-post-haitus.sql) |
| Accenture | Find employees who earn more than their manager and joined after them | Self-joins, filtering, sorting | [employee-vs-manager.sql](employee-vs-manager.sql) |
| NY Times | Count laptop and mobile-device viewership | Conditional aggregation | [laptop-vs-mobile-viewership.sql](laptop-vs-mobile-viewership.sql) |
| Facebook | Find pages with zero likes | Left joins, NULL handling, sorting | [page-with-no-likes.sql](page-with-no-likes.sql) |
| Spotify | Find the two most popular tracks among playlists played by at least two users | CTEs, joins, aggregation, HAVING, sorting | [spotify-popular-tracks.sql](spotify-popular-tracks.sql) |
| Microsoft | Find the two users who sent the most messages in August 2022 | Date filtering, grouping, sorting, limits | [teams-power-users.sql](teams-power-users.sql) |
| Uber | Divide drivers into top, middle, and bottom rating tiers | Window functions, NTILE | [uber-driver-ratings.sql](uber-driver-ratings.sql) |
| Tesla | Find parts that have started assembly but are not yet finished | NULL filtering | [unfinished-parts.sql](unfinished-parts.sql) |
| Zomato | Find customers who place multiple orders in a day and calculate their total and qualifying order values | CTEs, date conversion, conditional aggregation, HAVING | [zomato-membership.sql](zomato-membership.sql) |
| Flipkart | Derive excess or insufficient inventory quantity and value by location and overall | Joins, ROLLUP, subtotal aggregation | [excess-insufficient-inventory.sql](excess-insufficient-inventory.sql) |

## Usage

Each SQL file contains:

- The problem statement
- The relevant table schema
- A complete SQL solution

Open a file and run its query in a SQL environment that supports the required syntax. The questions use standard relational concepts, but some functions may vary by database engine.

## Repository structure

- `*.sql`: Independent interview problems and solutions
- `LICENSE`: Repository license information

## Contributing

Contributions are welcome. Please keep each problem self-contained and include:

- A concise problem description
- Table names and column schemas
- A clear, readable SQL solution

## License

This project is licensed under the terms in [LICENSE](LICENSE).
