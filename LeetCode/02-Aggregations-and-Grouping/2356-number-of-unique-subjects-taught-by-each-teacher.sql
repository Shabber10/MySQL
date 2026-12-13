-- ============================================================
-- Problem: 2356. Number of Unique Subjects Taught by Each Teacher
-- Difficulty: Easy
-- Link: https://leetcode.com/problems/number-of-unique-subjects-taught-by-each-teacher/
-- Topic: Aggregations & Grouping (COUNT DISTINCT)
-- Related Day: DAY 03
-- ============================================================

DROP TABLE IF EXISTS Teacher;
CREATE TABLE Teacher (teacher_id INT, subject_id INT, dept_id INT, PRIMARY KEY (subject_id, dept_id));
INSERT INTO Teacher VALUES (1,2,3),(1,2,4),(1,3,3),(2,1,1),(2,2,1),(2,3,1),(2,4,1);

SELECT teacher_id, COUNT(DISTINCT subject_id) AS cnt
FROM Teacher
GROUP BY teacher_id;
