-- ============================================================
-- Problem: 178. Rank Scores
-- Difficulty: Medium
-- Link: https://leetcode.com/problems/rank-scores/
-- Topic: Window Functions (DENSE_RANK)
-- Related Day: Beyond DAY 14
-- ============================================================

DROP TABLE IF EXISTS Scores;
CREATE TABLE Scores (id INT PRIMARY KEY, score DECIMAL(3,2));
INSERT INTO Scores VALUES (1,3.50),(2,3.65),(3,4.00),(4,3.85),(5,4.00),(6,3.65);

SELECT
    score,
    DENSE_RANK() OVER (ORDER BY score DESC) AS `rank`
FROM Scores
ORDER BY score DESC;
