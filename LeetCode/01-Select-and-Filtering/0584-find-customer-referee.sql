-- ============================================================
-- Problem: 584. Find Customer Referee
-- Difficulty: Easy
-- Link: https://leetcode.com/problems/find-customer-referee/
-- Topic: Select & Filtering (NULL handling)
-- Related Day: DAY 02
-- ============================================================

DROP TABLE IF EXISTS Customer;
CREATE TABLE Customer (
    id INT PRIMARY KEY,
    name VARCHAR(25),
    referee_id INT
);
INSERT INTO Customer VALUES (1,'Will',NULL),(2,'Jane',NULL),(3,'Alex',2),(4,'Bill',NULL),(5,'Zack',1),(6,'Mark',2);

-- Note: referee_id != 2 alone misses NULL rows!
SELECT name
FROM Customer
WHERE referee_id != 2 OR referee_id IS NULL;
