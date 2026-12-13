-- ============================================================
-- Problem: 596. Classes With at Least 5 Students
-- Difficulty: Easy
-- Link: https://leetcode.com/problems/classes-with-at-least-5-students/
-- Topic: Aggregations & Grouping (HAVING)
-- Related Day: DAY 03
-- ============================================================

DROP TABLE IF EXISTS Courses;
CREATE TABLE Courses (student VARCHAR(255), class VARCHAR(255), PRIMARY KEY (student, class));
INSERT INTO Courses VALUES ('A','Math'),('B','English'),('C','Math'),('D','Biology'),('E','Math'),('F','Computer'),('G','Math'),('H','Math'),('I','Math');

SELECT class
FROM Courses
GROUP BY class
HAVING COUNT(DISTINCT student) >= 5;
