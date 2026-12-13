-- ============================================================
-- Problem: 176. Second Highest Salary
-- Difficulty: Medium
-- Link: https://leetcode.com/problems/second-highest-salary/
-- Topic: Subqueries, Set Ops & CTEs
-- Related Day: DAY 05
-- ============================================================

DROP TABLE IF EXISTS Employee;
CREATE TABLE Employee (id INT PRIMARY KEY, salary INT);
INSERT INTO Employee VALUES (1, 100), (2, 200), (3, 300);

SELECT MAX(salary) AS SecondHighestSalary
FROM Employee
WHERE salary < (SELECT MAX(salary) FROM Employee);
