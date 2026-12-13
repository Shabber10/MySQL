-- ============================================================
-- Problem: 627. Swap Sex of Employees
-- Difficulty: Easy
-- Link: https://leetcode.com/problems/swap-sex-of-employees/
-- Topic: DML (UPDATE with CASE)
-- Related Day: DAY 01 / DAY 07
-- ============================================================

DROP TABLE IF EXISTS Salary;
CREATE TABLE Salary (id INT PRIMARY KEY, name VARCHAR(100), sex ENUM('m','f'), salary INT);
INSERT INTO Salary VALUES (1,'A','m',2500),(2,'B','f',1500),(3,'C','m',5500),(4,'D','f',500);

UPDATE Salary
SET sex = CASE WHEN sex = 'm' THEN 'f' ELSE 'm' END;

SELECT * FROM Salary;
