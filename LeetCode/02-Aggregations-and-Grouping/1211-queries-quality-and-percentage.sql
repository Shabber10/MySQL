-- ============================================================
-- Problem: 1211. Queries Quality and Percentage
-- Difficulty: Easy
-- Link: https://leetcode.com/problems/queries-quality-and-percentage/
-- Topic: Aggregations & Grouping
-- Related Day: DAY 03
-- ============================================================

DROP TABLE IF EXISTS Queries;
CREATE TABLE Queries (query_name VARCHAR(30), result VARCHAR(50), position INT, rating INT);
INSERT INTO Queries VALUES ('Dog','Golden Retriever',1,5),('Dog','German Shepherd',2,5),('Dog','Mule',200,1),('Cat','Shirazi',5,2),('Cat','Siamese',3,3),('Cat','Sphynx',7,4);

SELECT
    query_name,
    ROUND(AVG(rating / position), 2) AS quality,
    ROUND(AVG(rating < 3) * 100, 2) AS poor_query_percentage
FROM Queries
WHERE query_name IS NOT NULL
GROUP BY query_name;
