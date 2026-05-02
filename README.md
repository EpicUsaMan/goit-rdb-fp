# goit-rdb-fp

GoIT Relational Databases final project. The work analyses the
"Infectious cases" dataset (`infectious_cases.csv`): historical counts
of cases for several pandemic-grade diseases (rabies, malaria, HIV,
tuberculosis, etc.) by country/region and year. The dataset is
imported into MySQL, normalized to 3NF, and then queried for
aggregate analytics, date arithmetic, and a custom SQL function.

## Files

- `p1_setup.sql` - Task 1. Drops and recreates the `pandemic`
  schema and documents the Workbench Import Wizard step used to load
  `infectious_cases.csv` into the `infectious_cases` table.
- `p2_normalize.sql` - Task 2. Counts rows in the imported table and
  normalizes the data to 3NF by extracting `(Entity, Code)` into a
  reference `entities` table and creating a fact table `cases` with a
  foreign key to it.
- `p3_analytics.sql` - Task 3. Computes AVG / MIN / MAX / SUM of
  `Number_rabies` per entity and returns the top 10 entities ordered
  by average rabies cases descending.
- `p4_year_diff.sql` - Task 4. Builds a date from the `Year` column
  via `MAKEDATE`, computes the difference between that date and
  `CURDATE()` with `TIMESTAMPDIFF`.
- `p5_function.sql` - Task 5. Defines the deterministic SQL function
  `years_since_year(y INT)` that wraps the date arithmetic from
  Task 4 and uses it in a SELECT.