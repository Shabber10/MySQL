-- ============================================================
-- Problem: 1204. Last Person to Fit in the Bus
-- Difficulty: Medium
-- Link: https://leetcode.com/problems/last-person-to-fit-in-the-bus/
-- Topic: Window Functions (Running SUM)
-- Related Day: Beyond DAY 14
-- ============================================================

DROP TABLE IF EXISTS Queue;
CREATE TABLE Queue (person_id INT PRIMARY KEY, person_name VARCHAR(30), weight INT, turn INT);
INSERT INTO Queue VALUES (5,'Alice',250,1),(4,'Bob',175,5),(3,'Alex',350,2),(6,'John Cena',400,3),(1,'Winston',500,6),(2,'Marie',200,4);

WITH boarding AS (
    SELECT
        person_name,
        SUM(weight) OVER (ORDER BY turn) AS total_weight
    FROM Queue
)
SELECT person_name
FROM boarding
WHERE total_weight <= 1000
ORDER BY total_weight DESC
LIMIT 1;
