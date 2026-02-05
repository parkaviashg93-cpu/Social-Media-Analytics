-- create Database 
create database if not exists SocialMediaDB;
use SocialMediaDB;
create table if not exists Users(User_ID int,
User_Name varchar(50),
Full_Name varchar(100),
Email varchar(100),
Created_at datetime);

-- DDL (CREATE, ALTER, DROP, RENAME, TRUNCATE)
Alter table Users add column Bio varchar(255);
Alter table Users rename to App_Users;
Alter table App_Users rename to Users;
Drop table if exists temp_table;
select * from Users;

-- DISTINCT, WHERE, IN, BETWEEN, NULL checks
INSERT into Users(User_ID,User_Name,Full_Name,Email,Created_at,Bio)
VALUES
(101, 'suresh_p', 'Suresh Prakash', 'suresh@gmail.com', '2020-05-12', 'Designer'),
(102, 'meena_r', 'Meena Rani', 'meena@yahoo.com', '2019-08-20', 'HR'),
(103, 'ajith_k', 'Ajith Kumar', 'ajith@hotmail.com', '2021-11-02', 'Youtuber'),
(104, 'lakshmi_s', 'Lakshmi Srinivas', 'lakshmi@gmail.com', '2022-02-18', 'Digital Marketer'),
(105, 'rahul_v', 'Rahul Verma', 'rahul@yahoo.com', '2023-07-25', 'Actor');
select * from Users where User_Name like 'a%';
select * from Users where Created_at between '2024-01-01' AND '2024-12-31';
select * from Users where Created_at is NULL;
select * from Users where email like '%@gmail.com' or email like '%@yahoo.com' or email like '%@hotmail.com';

-- ORDER BY, GROUP BY, LIMIT, HAVING
CREATE TABLE Posts (
    Post_ID INT,
    User_ID INT,
    Content VARCHAR(255),
    Posted_At DATETIME
);
INSERT INTO Posts (Post_ID, User_ID, Content, Posted_At) VALUES
(1, 101, 'First post', '2025-01-01 10:00:00'),
(2, 101, 'Second post', '2025-01-01 11:00:00'),
(3, 102, 'Hello world', '2025-01-02 09:30:00'),
(4, 102, 'Another post', '2025-01-02 10:15:00'),
(5, 102, 'More content', '2025-01-02 11:00:00'),
(6, 103, 'My first video', '2025-01-03 14:00:00'),
(7, 103, 'New vlog', '2025-01-03 15:00:00'),
(8, 103, 'Shorts', '2025-01-03 16:00:00'),
(9, 104, 'Marketing tips', '2025-01-04 10:00:00'),
(10, 105, 'Movie update', '2025-01-05 18:00:00');

SELECT 
    u.User_ID,
    u.User_Name,
    COUNT(p.Post_ID) AS Total_Posts
FROM Users u
JOIN Posts p
    ON u.User_ID = p.User_ID
GROUP BY u.User_ID, u.User_Name
ORDER BY Total_Posts DESC
LIMIT 5;
SELECT 
    DATE(Posted_At) AS Post_Date,
    COUNT(Post_ID) AS Total_Posts
FROM Posts
GROUP BY DATE(Posted_At)
HAVING COUNT(Post_ID) > 10
ORDER BY Post_Date;

-- DCL, TCL, Text-to-SQL
-- Grant SELECT & INSERT privilege to user content_manager.
CREATE USER 'content_manager'@'localhost'
IDENTIFIED BY 'password123';

GRANT SELECT, INSERT
ON SocialMediaDB.*
TO 'content_manager'@'localhost';

FLUSH PRIVILEGES;
SHOW GRANTS FOR 'content_manager'@'localhost';
/*TCL Transaction Create a transaction that:
•    Inserts a new post
•    Inserts its hashtags
•    Rolls back if hashtag already exists for that post.*/
CREATE TABLE IF NOT EXISTS Hashtags (
    Hashtag_ID INT,
    Post_ID INT,
    Tag VARCHAR(50)
);
START TRANSACTION;
INSERT INTO Posts (Post_ID, User_ID, Content, Posted_At)
VALUES (20, 101, 'TCL Transaction Post', NOW());

SELECT COUNT(*) INTO @tag_count
FROM Hashtags
WHERE Post_ID = 20
  AND Tag = '#SQL';

INSERT INTO Hashtags (Hashtag_ID, Post_ID, Tag)
SELECT 1, 20, '#SQL'
WHERE @tag_count = 0;
ROLLBACK; 
/* Text-to-SQL
Convert English to SQL:
“Show the top 10 users who received the highest total likes on their posts this year.”*/
CREATE TABLE Likes (
    Like_ID INT,
    Post_ID INT,
    Liked_At DATETIME
);
INSERT INTO Likes (Like_ID, Post_ID, Liked_At) VALUES
(1, 1, '2025-01-10'),
(2, 1, '2025-01-11'),
(3, 2, '2025-02-01'),
(4, 3, '2025-03-05'),
(5, 3, '2025-03-06'),
(6, 4, '2025-04-01'),
(7, 6, '2025-05-10'),
(8, 6, '2025-05-11'),
(9, 7, '2025-06-01'),
(10, 7, '2025-06-02');
INSERT INTO Likes VALUES
(11, 1, '2026-01-05'),
(12, 2, '2026-02-10');
SELECT
    u.User_ID,
    u.User_Name,
    COUNT(l.Like_ID) AS Total_Likes
FROM Users u
JOIN Posts p
    ON u.User_ID = p.User_ID
JOIN Likes l
    ON p.Post_ID = l.Post_ID
WHERE YEAR(l.Liked_At) = YEAR(CURDATE())
GROUP BY u.User_ID, u.User_Name
ORDER BY Total_Likes DESC
LIMIT 10;
