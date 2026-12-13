# DAY 03 — Aggregations and Grouping

Welcome to **Day 03** of the MySQL Masterclass. This module covers data aggregation using aggregate functions (`COUNT`, `SUM`, `AVG`, `MIN`, `MAX`), grouping data with `GROUP BY` and `WITH ROLLUP`, filtering groups with `HAVING`, and using built-in Math, String, System, and Date functions.

---

## 📚 Table of Contents

1. [1. Introduction to Aggregations.md](1.%20Introduction%20to%20Aggregations.md) — Aggregate functions (`COUNT(*)`, `COUNT(col)`, `COUNT(DISTINCT)`, `SUM()`, `AVG()`, `MIN()`, `MAX()`) and NULL handling rules.
2. [2. Grouping Data with GROUP BY.md](2.%20Grouping%20Data%20with%20GROUP%20BY.md) — Single and multi-column grouping, non-aggregated column rules, and generating subtotals & grand totals with `WITH ROLLUP`.
3. [3. Filtering Groups with HAVING.md](3.%20Filtering%20Groups%20with%20HAVING.md) — `HAVING` vs `WHERE` comparison table and SQL execution order (`FROM` -> `WHERE` -> `GROUP BY` -> `HAVING` -> `SELECT` -> `ORDER BY`).
4. [4. Built-in Math and String Functions.md](4.%20Built-in%20Math%20and%20String%20Functions.md) — Math scalar functions (`ABS`, `ROUND`, `TRUNCATE`, `FLOOR`, `CEIL`, `POW`, `SQRT`), Bitwise operators, String functions (`CONCAT`, `CONCAT_WS`, `SUBSTRING`, `REPLACE`, `TRIM`, `INSERT`, `FORMAT`), System info (`DATABASE()`, `USER()`, `VERSION()`, `CONNECTION_ID()`), Advanced Date functions (`TIMESTAMPDIFF()`, `SEC_TO_TIME()`, `TIME_TO_SEC()`, `LAST_DAY()`, `WEEKOFYEAR()`), and `CASE WHEN` control flow.
5. [5. Day 3 Practice Scenario and Exercises.md](5.%20Day%203%20Practice%20Scenario%20and%20Exercises.md) — 20 Practice Exercises (Q1 to Q20) covering String, Math, System, and Date functions.
6. [day3_practice_script.sql](day3_practice_script.sql) — Interactive SQL practice script containing table setups, aggregation queries, `WITH ROLLUP`, advanced functions, and full Q1 to Q20 solutions.
