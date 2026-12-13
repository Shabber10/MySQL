-- ============================================================
-- Problem: 1341. Movie Rating
-- Difficulty: Medium
-- Link: https://leetcode.com/problems/movie-rating/
-- Topic: Subqueries, Set Ops & CTEs (UNION ALL)
-- Related Day: DAY 05
-- ============================================================

DROP TABLE IF EXISTS MovieRating;
DROP TABLE IF EXISTS Users;
DROP TABLE IF EXISTS Movies;
CREATE TABLE Movies (movie_id INT PRIMARY KEY, title VARCHAR(30));
CREATE TABLE Users (user_id INT PRIMARY KEY, name VARCHAR(30));
CREATE TABLE MovieRating (movie_id INT, user_id INT, rating INT, created_at DATE, PRIMARY KEY (movie_id, user_id));
INSERT INTO Movies VALUES (1,'Avengers'),(2,'Frozen 2'),(3,'Joker');
INSERT INTO Users VALUES (1,'Daniel'),(2,'Monica'),(3,'Maria'),(4,'James');
INSERT INTO MovieRating VALUES (1,1,3,'2020-01-12'),(1,2,4,'2020-02-11'),(1,3,2,'2020-02-12'),(1,4,1,'2020-01-01'),(2,1,5,'2020-02-17'),(2,2,2,'2020-02-01'),(2,3,2,'2020-03-01'),(3,1,3,'2020-02-22'),(3,2,4,'2020-02-25');

(
    SELECT u.name AS results
    FROM Users u
    JOIN MovieRating mr ON u.user_id = mr.user_id
    GROUP BY u.user_id, u.name
    ORDER BY COUNT(*) DESC, u.name ASC
    LIMIT 1
)
UNION ALL
(
    SELECT m.title AS results
    FROM Movies m
    JOIN MovieRating mr ON m.movie_id = mr.movie_id
    WHERE mr.created_at BETWEEN '2020-02-01' AND '2020-02-29'
    GROUP BY m.movie_id, m.title
    ORDER BY AVG(mr.rating) DESC, m.title ASC
    LIMIT 1
);
