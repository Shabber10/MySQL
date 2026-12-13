-- ============================================================
-- Problem: 595. Big Countries
-- Difficulty: Easy
-- Link: https://leetcode.com/problems/big-countries/
-- Topic: Select & Filtering
-- Related Day: DAY 02
-- ============================================================

DROP TABLE IF EXISTS World;
CREATE TABLE World (
    name VARCHAR(255) PRIMARY KEY,
    continent VARCHAR(255),
    area INT,
    population INT,
    gdp BIGINT
);
INSERT INTO World VALUES
('Afghanistan', 'Asia', 652230, 25500100, 20343000000),
('Albania', 'Europe', 28748, 2831741, 12960000000),
('Algeria', 'Africa', 2381741, 37100000, 188681000000);

SELECT name, population, area
FROM World
WHERE area >= 3000000 OR population >= 25000000;
