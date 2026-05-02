-- Task 4: Build a date from the integer Year column and compute the
-- difference (in whole years) between that date and today's date.

USE pandemic;

SELECT c.case_id,
       c.`Year`,
       MAKEDATE(c.`Year`, 1) AS year_start_date,
       CURDATE()             AS today,
       TIMESTAMPDIFF(YEAR, MAKEDATE(c.`Year`, 1), CURDATE()) AS years_diff
FROM cases c
LIMIT 50;
