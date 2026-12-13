-- ============================================================
-- Problem: 1193. Monthly Transactions I
-- Difficulty: Medium
-- Link: https://leetcode.com/problems/monthly-transactions-i/
-- Topic: Aggregations & Grouping (Conditional Aggregation)
-- Related Day: DAY 03
-- ============================================================

DROP TABLE IF EXISTS Transactions;
CREATE TABLE Transactions (id INT PRIMARY KEY, country VARCHAR(4), state ENUM('approved','declined'), amount INT, trans_date DATE);
INSERT INTO Transactions VALUES (121,'US','approved',1000,'2018-12-18'),(122,'US','declined',2000,'2018-12-19'),(123,'US','approved',2000,'2019-01-01'),(124,'DE','approved',2000,'2019-01-07');

SELECT
    DATE_FORMAT(trans_date, '%Y-%m') AS month,
    country,
    COUNT(*) AS trans_count,
    SUM(state = 'approved') AS approved_count,
    SUM(amount) AS trans_total_amount,
    SUM(CASE WHEN state = 'approved' THEN amount ELSE 0 END) AS approved_total_amount
FROM Transactions
GROUP BY DATE_FORMAT(trans_date, '%Y-%m'), country;
