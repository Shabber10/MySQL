-- ============================================================
-- Problem: <NUMBER>. <TITLE>
-- Difficulty: <Easy | Medium | Hard>
-- Link: https://leetcode.com/problems/<slug>/
-- Topic: <Topic Name>
-- Related Day: <DAY XX>
-- ============================================================

-- 1. Local Test Setup (Run in MySQL 8.0+)
DROP TABLE IF EXISTS example_table;
CREATE TABLE example_table (
    id INT PRIMARY KEY,
    val VARCHAR(100)
);

INSERT INTO example_table (id, val) VALUES
(1, 'sample');

-- 2. Solution
SELECT *
FROM example_table;
