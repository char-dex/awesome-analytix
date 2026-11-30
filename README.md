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
