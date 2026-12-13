-- ============================================================
-- Problem: 180. Consecutive Numbers
-- Difficulty: Medium
-- Link: https://leetcode.com/problems/consecutive-numbers/
-- Topic: Window Functions (LEAD / LAG)
-- Related Day: Beyond DAY 14
-- ============================================================

DROP TABLE IF EXISTS Logs;
CREATE TABLE Logs (id INT PRIMARY KEY AUTO_INCREMENT, num INT);
INSERT INTO Logs (num) VALUES (1),(1),(1),(2),(1),(2),(2);

WITH windowed AS (
    SELECT
        num,
        LAG(num, 1) OVER (ORDER BY id) AS prev1,
        LAG(num, 2) OVER (ORDER BY id) AS prev2
    FROM Logs
)
SELECT DISTINCT num AS ConsecutiveNums
FROM windowed
WHERE num = prev1 AND num = prev2;
