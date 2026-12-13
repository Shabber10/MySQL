-- ============================================================
-- Problem: 586. Customer Placing the Largest Number of Orders
-- Difficulty: Easy
-- Link: https://leetcode.com/problems/customer-placing-the-largest-number-of-orders/
-- Topic: Aggregations & Grouping
-- Related Day: DAY 03
-- ============================================================

DROP TABLE IF EXISTS Orders;
CREATE TABLE Orders (order_number INT PRIMARY KEY, customer_number INT);
INSERT INTO Orders VALUES (1,1),(2,2),(3,3),(4,3);

SELECT customer_number
FROM Orders
GROUP BY customer_number
ORDER BY COUNT(*) DESC
LIMIT 1;
