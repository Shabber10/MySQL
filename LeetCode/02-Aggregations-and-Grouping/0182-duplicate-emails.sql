-- ============================================================
-- Problem: 182. Duplicate Emails
-- Difficulty: Easy
-- Link: https://leetcode.com/problems/duplicate-emails/
-- Topic: Aggregations & Grouping (GROUP BY + HAVING)
-- Related Day: DAY 03
-- ============================================================

DROP TABLE IF EXISTS Person;
CREATE TABLE Person (id INT PRIMARY KEY, email VARCHAR(255));
INSERT INTO Person VALUES (1, 'a@b.com'), (2, 'c@d.com'), (3, 'a@b.com');

SELECT email AS Email
FROM Person
GROUP BY email
HAVING COUNT(*) > 1;
