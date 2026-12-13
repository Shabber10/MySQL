-- ============================================================
-- Problem: 511. Game Play Analysis I
-- Difficulty: Easy
-- Link: https://leetcode.com/problems/game-play-analysis-i/
-- Topic: Aggregations & Grouping (MIN)
-- Related Day: DAY 03
-- ============================================================

DROP TABLE IF EXISTS Activity;
CREATE TABLE Activity (player_id INT, device_id INT, event_date DATE, games_played INT, PRIMARY KEY (player_id, event_date));
INSERT INTO Activity VALUES (1,2,'2016-03-01',5),(1,2,'2016-05-02',6),(2,3,'2017-06-25',1),(3,1,'2016-03-02',0);

SELECT player_id, MIN(event_date) AS first_login
FROM Activity
GROUP BY player_id;
