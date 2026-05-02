-- Task 3: Aggregate analytics for rabies cases per entity.
-- For each (entity_name, code) compute AVG / MIN / MAX / SUM of
-- Number_rabies, ordered by the average descending, top 10.
-- Number_rabies is already DECIMAL(15,3) and any '' from the CSV
-- was converted to NULL by p2_normalize.sql, so no CAST or string
-- comparison is needed here.

USE pandemic;

SELECT e.entity_name,
       e.code,
       AVG(c.Number_rabies) AS avg_rabies,
       MIN(c.Number_rabies) AS min_rabies,
       MAX(c.Number_rabies) AS max_rabies,
       SUM(c.Number_rabies) AS sum_rabies
FROM cases c
JOIN entities e ON e.entity_id = c.entity_id
WHERE c.Number_rabies IS NOT NULL
GROUP BY e.entity_name, e.code
ORDER BY avg_rabies DESC
LIMIT 10;
