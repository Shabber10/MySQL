-- ============================================================
-- Problem: 1517. Find Users With Valid E-Mails
-- Difficulty: Easy
-- Link: https://leetcode.com/problems/find-users-with-valid-e-mails/
-- Topic: String, Date & Regex (REGEXP)
-- Related Day: DAY 02
-- ============================================================

DROP TABLE IF EXISTS Users;
CREATE TABLE Users (user_id INT PRIMARY KEY, name VARCHAR(30), mail VARCHAR(50));
INSERT INTO Users VALUES
(1,'Winston','winston@leetcode.com'),
(2,'Jonathan','jonathanisgreat'),
(3,'Annabelle','bella-@leetcode.com'),
(4,'Sally','sally.come@leetcode.com'),
(5,'Marwan','quarz#2020@leetcode.com');

SELECT user_id, name, mail
FROM Users
WHERE REGEXP_LIKE(mail, '^[a-zA-Z][a-zA-Z0-9_.-]*@leetcode\\.com$', 'c');
