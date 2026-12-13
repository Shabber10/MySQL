-- ============================================================
-- Problem: 1667. Fix Names in a Table
-- Difficulty: Easy
-- Link: https://leetcode.com/problems/fix-names-in-a-table/
-- Topic: String, Date & Regex (UPPER / LOWER / SUBSTRING)
-- Related Day: DAY 03
-- ============================================================

DROP TABLE IF EXISTS Users;
CREATE TABLE Users (user_id INT PRIMARY KEY, name VARCHAR(40));
INSERT INTO Users VALUES (1, 'aLice'), (2, 'bOB');

SELECT
    user_id,
    CONCAT(UPPER(LEFT(name, 1)), LOWER(SUBSTRING(name, 2))) AS name
FROM Users
ORDER BY user_id;
