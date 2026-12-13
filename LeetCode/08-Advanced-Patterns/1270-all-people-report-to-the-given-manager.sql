-- ============================================================
-- Problem: 1270. All People Report to the Given Manager
-- Difficulty: Medium
-- Link: https://leetcode.com/problems/all-people-report-to-the-given-manager/
-- Topic: Advanced Patterns (Recursive CTE)
-- Related Day: DAY 05
-- ============================================================

DROP TABLE IF EXISTS Employees;
CREATE TABLE Employees (employee_id INT PRIMARY KEY, employee_name VARCHAR(30), manager_id INT);
INSERT INTO Employees VALUES (1,'Boss',1),(3,'Alice',3),(2,'Bob',1),(4,'Daniel',2),(7,'Luis',4),(8,'Jhon',3),(9,'Angela',8),(77,'Robert',1);

WITH RECURSIVE hierarchy AS (
    SELECT employee_id, 1 AS lvl
    FROM Employees
    WHERE manager_id = 1 AND employee_id != 1
    UNION ALL
    SELECT e.employee_id, h.lvl + 1
    FROM Employees e
    JOIN hierarchy h ON e.manager_id = h.employee_id
    WHERE h.lvl < 3
)
SELECT DISTINCT employee_id
FROM hierarchy;
