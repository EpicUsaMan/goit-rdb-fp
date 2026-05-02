-- Task 5: Wrap the year-difference logic from Task 4 in a custom
-- deterministic function and use it in a SELECT.

USE pandemic;

DROP FUNCTION IF EXISTS years_since_year;

DELIMITER //
CREATE FUNCTION years_since_year(y INT) RETURNS INT
DETERMINISTIC
BEGIN
    RETURN TIMESTAMPDIFF(YEAR, MAKEDATE(y, 1), CURDATE());
END //
DELIMITER ;

SELECT c.case_id,
       c.`Year`,
       years_since_year(c.`Year`) AS years_diff
FROM cases c
LIMIT 50;
