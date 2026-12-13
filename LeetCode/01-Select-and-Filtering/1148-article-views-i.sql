-- ============================================================
-- Problem: 1148. Article Views I
-- Difficulty: Easy
-- Link: https://leetcode.com/problems/article-views-i/
-- Topic: Select & Filtering (DISTINCT, ORDER BY)
-- Related Day: DAY 02
-- ============================================================

DROP TABLE IF EXISTS Views;
CREATE TABLE Views (article_id INT, author_id INT, viewer_id INT, view_date DATE);
INSERT INTO Views VALUES (1,3,5,'2019-08-01'),(1,3,6,'2019-08-02'),(2,7,7,'2019-08-01'),(4,7,1,'2019-07-22');

SELECT DISTINCT author_id AS id
FROM Views
WHERE author_id = viewer_id
ORDER BY id ASC;
