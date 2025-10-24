Create Database Social_Media_User_Engagement_Analysis;
Use Social_Media_User_Engagement_Analysis;

CREATE TABLE Users (
  UserID INT PRIMARY KEY,
  UserName VARCHAR(50),
  JoinedDate DATE,
  Location VARCHAR(50)
);

CREATE TABLE Posts (
  PostID INT PRIMARY KEY,
  UserID INT,
  PostDate DATE,
  Content TEXT,
  FOREIGN KEY (UserID) REFERENCES Users(UserID)
);

CREATE TABLE Likes (
  LikeID INT PRIMARY KEY,
  PostID INT,
  UserID INT,
  LikeDate DATE,
  FOREIGN KEY (PostID) REFERENCES Posts(PostID),
  FOREIGN KEY (UserID) REFERENCES Users(UserID)
);

CREATE TABLE Comments (
  CommentID INT PRIMARY KEY,
  PostID INT,
  UserID INT,
  CommentDate DATE,
  CommentText TEXT,
  FOREIGN KEY (PostID) REFERENCES Posts(PostID),
  FOREIGN KEY (UserID) REFERENCES Users(UserID)
);

CREATE TABLE Shares (
  ShareID INT PRIMARY KEY,
  PostID INT,
  UserID INT,
  ShareDate DATE,
  FOREIGN KEY (PostID) REFERENCES Posts(PostID),
  FOREIGN KEY (UserID) REFERENCES Users(UserID)
);

CREATE TABLE Followers (
  FollowerID INT PRIMARY KEY,
  UserID INT,
  FollowerUserID INT,
  FollowDate DATE,
  FOREIGN KEY (UserID) REFERENCES Users(UserID),
  FOREIGN KEY (FollowerUserID) REFERENCES Users(UserID)
);




-- Users
INSERT INTO Users (UserID, UserName, JoinedDate, Location) VALUES
(1, 'alice', '2023-01-02', 'New York'),
(2, 'bob', '2023-02-15', 'San Francisco'),
(3, 'carol', '2023-03-10', 'Chicago'),
(4, 'david', '2023-04-20', 'New York'),
(5, 'eve', '2023-04-25', 'Boston'),
(6, 'frank', '2023-05-17', 'Boston'),
(7, 'grace', '2023-06-21', 'Atlanta'),
(8, 'hannah', '2023-07-11', 'Denver'),
(9, 'ian', '2023-08-02', 'Seattle'),
(10, 'jack', '2023-09-15', 'Austin'),
(11, 'kate', '2023-10-20', 'Portland'),
(12, 'leo', '2023-11-25', 'Miami'),
(13, 'mia', '2023-12-10', 'San Diego'),
(14, 'nick', '2024-01-05', 'Houston'),
(15, 'olivia', '2024-02-14', 'Philadelphia'),
(16, 'peter', '2024-03-23', 'New Orleans'),
(17, 'quinn', '2024-04-19', 'San Jose'),
(18, 'rachel', '2024-05-30', 'Nashville'),
(19, 'sam', '2024-06-12', 'Las Vegas'),
(20, 'tina', '2024-07-22', 'Columbus');


-- Posts
INSERT INTO Posts VALUES
(101, 1, '2025-09-01', 'Post by Alice about SQL.'),
(102, 2, '2025-09-02', 'Bob shares big news.'),
(103, 3, '2025-09-02', 'Carol posts her vacation photos.'),
(104, 1, '2025-09-03', 'Alice posts a tutorial.'),
(105, 4, '2025-09-04', 'David shares a motivational quote.');

-- Likes
INSERT INTO Likes VALUES
(1001, 101, 2, '2025-09-01'),
(1002, 101, 3, '2025-09-01'),
(1003, 102, 1, '2025-09-02'),
(1004, 103, 2, '2025-09-02'),
(1005, 104, 2, '2025-09-03');

-- Comments
INSERT INTO Comments VALUES
(2001, 101, 3, '2025-09-01', 'Great post!'),
(2002, 102, 1, '2025-09-02', 'Thanks for sharing.'),
(2003, 103, 4, '2025-09-03', 'Lovely photos!'),
(2004, 104, 5, '2025-09-04', 'Very helpful.'),
(2005, 105, 1, '2025-09-05', 'Nice motivation.');

-- Shares
INSERT INTO Shares VALUES
(3001, 101, 4, '2025-09-01'),
(3002, 102, 5, '2025-09-03'),
(3003, 104, 3, '2025-09-04');

-- Followers
INSERT INTO Followers VALUES
(4001, 1, 2, '2023-02-20'),  -- Bob follows Alice
(4002, 1, 3, '2023-03-15'),  -- Carol follows Alice
(4003, 2, 1, '2023-02-22'),  -- Alice follows Bob
(4004, 3, 2, '2023-04-01');  -- Bob follows Carol


-- 1. Total number of posts per user

Select U.Username, Count(P.postID) as Total_Posts
From users U
Left Join Posts P on P.userID=U.userID
Group by U.username;

-- 2. Top 5 users by total likes received on their postsSelect U.Username, Count(L.LikeID) as total_likes

SELECT u.UserName, COUNT(l.LikeID) AS TotalLikes
FROM Users u
JOIN Posts p ON u.UserID = p.UserID
JOIN Likes l ON p.PostID = l.PostID
GROUP BY u.UserName
ORDER BY TotalLikes DESC
LIMIT 5;

-- 3. Average number of comments per post for each user

Select U.username, count(C.commentID)/Count(distinct C.postID) as AvgComment
From Users U
Join Posts P on u.UserID = p.UserID
Join Comments C on p.PostID = C.PostID
Group By U.username;

SELECT u.UserName, AVG(CommentCount) AS AvgCommentsPerPost
FROM (
  SELECT p.PostID, p.UserID, COUNT(c.CommentID) AS CommentCount
  FROM Posts p
  LEFT JOIN Comments c ON p.PostID = c.PostID
  GROUP BY p.PostID, p.UserID
) AS PostComments
JOIN Users u ON PostComments.UserID = u.UserID
GROUP BY u.UserName;

-- 4. Users with the highest number of followers

Select U.Username, Count(FollowerID) AS FollowerCount
From Users U
Left Join Followers F on U.userid=F.userID
Group By U.username
ORDER BY FollowerCount DESC
LIMIT 5;


-- 5. Most liked post with user details

Select P.postID, U.Username, Count(L.LikeID) as LikeCount
from Posts P
Join Users U on P.userID=U.userid
Join likes L on P.postID=L.postID
Group By P.postID, U.username
Order By LikeCount Desc
Limit 1;

-- 6. Top 3 posts with the most shares

Select PostID, Count(shareid) AS ShareCount
from Shares
Group By PostID
Order By ShareCount Desc
Limit 3;

-- 7. Engagement (likes+comments+shares) per user

With Likescount AS(
	Select P.userID, Count(L.LikeID) as LikeCount
    From Posts P
    left Join Likes L on P.postID=L.postID
    Group By P.userID
    ),
CommentsCount as(
	Select P.userID, Count(C.CommentID) as CommentCount
    From Posts P
    left Join Comments C on P.postID=C.postID
    Group By P.userID
    ),
SharesCount AS(
Select P.userID, Count(S.ShareID) as ShareCount
    From Posts P
    left Join Shares S on P.postID=S.postID
    Group By P.userID
    )
Select U.username, 
COALESCE(l.LikeCount, 0) + COALESCE(c.CommentCount, 0) + COALESCE(s.ShareCount, 0) AS TotalEngagement
FROM Users U
Left Join Likescount L on L.userID=U.userID
Left Join Commentscount C on C.userID=U.userID
Left Join Sharescount S on S.userID=U.userID
ORDER BY TotalEngagement DESC;

-- 8. Day-wise post count trend for the last 7 days

Select PostDate, Count(*) AS PostCount
From Posts
Where PostDate >= Current_date - interval 7 Day
group by PostDate
order by PostDate;

-- 9. Users who have not posted anything in the last 30 days

Select U.UserID, U.UserName
From Users U
Left Join Posts P on P.userID=U.UserID
where P.postID is null;

-- 10. Users with mutual followers count (friends)


