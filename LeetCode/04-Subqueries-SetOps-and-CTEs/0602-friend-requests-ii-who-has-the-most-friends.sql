-- ============================================================
-- Problem: 602. Friend Requests II: Who Has the Most Friends
-- Difficulty: Medium
-- Link: https://leetcode.com/problems/friend-requests-ii-who-has-the-most-friends/
-- Topic: Subqueries, Set Ops & CTEs (UNION ALL + CTE)
-- Related Day: DAY 05
-- ============================================================

DROP TABLE IF EXISTS RequestAccepted;
CREATE TABLE RequestAccepted (requester_id INT, accepter_id INT, accept_date DATE, PRIMARY KEY (requester_id, accepter_id));
INSERT INTO RequestAccepted VALUES (1,2,'2016-06-03'),(1,3,'2016-06-08'),(2,3,'2016-06-08'),(3,4,'2016-06-09');

WITH all_friends AS (
    SELECT requester_id AS id FROM RequestAccepted
    UNION ALL
    SELECT accepter_id AS id FROM RequestAccepted
)
SELECT id, COUNT(*) AS num
FROM all_friends
GROUP BY id
ORDER BY num DESC
LIMIT 1;
