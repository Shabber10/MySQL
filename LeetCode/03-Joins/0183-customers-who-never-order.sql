-- ============================================================
-- Problem: 183. Customers Who Never Order
-- Difficulty: Easy
-- Link: https://leetcode.com/problems/customers-who-never-order/
-- Topic: Table Joins (LEFT JOIN anti-join)
-- Related Day: DAY 04
-- ============================================================

DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Customers;
CREATE TABLE Customers (id INT PRIMARY KEY, name VARCHAR(255));
CREATE TABLE Orders (id INT PRIMARY KEY, customerId INT);
INSERT INTO Customers VALUES (1,'Joe'),(2,'Henry'),(3,'Sam'),(4,'Max');
INSERT INTO Orders VALUES (1,3),(2,1);

SELECT c.name AS Customers
FROM Customers c
LEFT JOIN Orders o ON c.id = o.customerId
WHERE o.id IS NULL;
