-- SELECT * 
-- FROM users 
-- WHERE (username REGEXP '^s'); Get all users whose username starts with 'a'.

-- SELECT *
-- FROM posts 
-- WHERE DATE(created_at) between '1900-01-01' AND '2024-12-29'; 
-- Get all posts created between two specific dates.

-- SELECT *
-- FROM users AS u 
-- JOIN user_profile AS up ON u.user_id = up.user_id
-- WHERE up.avatar_path = 'NULL'; IS NULL
-- Find all users who have no profile avatar (avatar_path IS NULL).

-- SELECT *
-- FROM posts 
-- ORDER BY DATE(created_at)
-- limit 10
-- ;
-- Show the 10 most recent posts ordered by creation date.

-- SELECT * 
-- FROM user_profile
-- WHERE location != 'Amsterdam';

-- SELECT * FROM posts
-- WHERE CHAR_LENGTH(content) < 30;

-- SELECT * FROM posts
-- WHERE created_at >= NOW() - INTERVAL 7 DAY
-- Get all users created in the last 7 days.

-- SELECT username AS User, email AS 'Email Address' FROM users; 
-- Show the usernames and emails of all users, but alias them as User and Email Address.

-- SELECT u.username, p.content, p.created_at
-- FROM posts p
-- JOIN users u ON u.user_id = p.user_id;
-- Get all posts along with their author’s username.

-- SELECT u.username, c.content, p.content
-- FROM comments c 
-- JOIN users u ON c.user_id = u.user_id
-- JOIN posts p ON c.post_id = p.post_id;

-- SELECT u.user_id, u.username, COUNT(p.user_id) AS 'post count'
-- FROM users u 
-- JOIN posts p ON u.user_id = p.user_id
-- GROUP BY u.user_id
-- Find how many posts each user has written.

-- SELECT u.username, COUNT(*) AS total_posts
-- FROM posts p
-- JOIN users u ON p.user_id = u.user_id
-- GROUP BY p.user_id
-- HAVING COUNT(*) >= 2;
 -- Show users with more than 5 posts.
 
-- SELECT l.post_id, p.content, COUNT(*) AS total_likes
-- FROM likes l
-- JOIN posts p ON l.post_id = p.post_id 
-- GROUP BY l.post_id
-- ORDER BY total_likes DESC;
-- List the number of likes each post received.

-- SELECT p.post_id,p.content
-- FROM posts p
-- LEFT JOIN likes l ON p.post_id = l.post_id
-- WHERE l.post_id IS NULL;
-- Find posts that have no likes (use LEFT JOIN + IS NULL).

-- SELECT u.username, p.content, p.post_id, u.user_id
-- FROM users u
-- LEFT JOIN posts p ON u.user_id = p.user_id
-- WHERE p.post_id IS NULL;
-- Display users who have never posted anything (join users and posts).

-- SELECT pc.name , COUNT(*) AS total_posts
-- FROM post_category pc
-- JOIN post_category_map pcm ON pc.post_category_id = pcm.category_id
-- JOIN posts p ON pcm.post_id = p.post_id
-- GROUP BY pcm.category_id , pc.name;
-- Show each category and how many posts belong to it.

-- SELECT AVG(total_comments) AS avg_total_comments 
-- FROM (
-- 	SELECT COUNT(*) AS total_comments
-- 	FROM comments 
-- 	GROUP BY post_id
-- ) AS avg;
-- Find the average number of comments per post.

-- SELECT u.username, following_id AS `user`, COUNT(follower_id)
-- FROM follow f
-- JOIN users u ON f.following_id = u.user_id
-- GROUP BY following_id
-- For each user, list the number of followers they have.


-- Get all posts that have more likes than the average number of likes across all posts.
-- SELECT p.post_id, p.title, p.content, COUNT(*)
-- FROM posts p
-- JOIN likes l ON p.post_id = l.post_id
-- GROUP BY l.post_id 
-- HAVING COUNT(*) >= (
-- SELECT AVG(total_likes) 
-- FROM (
-- SELECT COUNT(*) AS total_likes
-- FROM likes
-- GROUP BY post_id
-- ) AS sub
-- );

-- Show all users who have liked their own post.
-- SELECT u.user_id, u.username, p.title , p.content
-- FROM users u 
-- JOIN posts p ON u.user_id = p.user_id
-- JOIN likes l ON p.post_id = l.post_id
-- WHERE u.user_id = l.user_id


-- SELECT DISTINCT u.user_id, u.username
-- FROM follow f
-- JOIN posts p ON f.following_id = p.user_id
-- JOIN users u ON p.user_id = u.user_id;

-- SELECT u1.username AS follower, u2.username AS following
-- FROM follow f
-- JOIN users u1 ON f.following_id = u1.user_id
-- JOIN users u2 ON f.follower_id = u2.user_id

-- ORDER BY u1.username;
--  ;
 
 -- Retrieve all users who commented on a post made by a user they follow.
-- SELECT u.user_id, u.username
-- FROM follow f
-- JOIN posts p ON f.following_id = p.user_id
-- JOIN comments c ON c.post_id = p.post_id AND c.user_id = f.follower_id
-- JOIN users u ON c.user_id = u.user_id;


-- Show posts with no category assigned (use post_category_map).
-- SELECT p.title, p.content, pcm.category_id
-- FROM post_category_map pcm
-- RIGHT JOIN posts p ON pcm.post_id = p.post_id
-- WHERE pcm.category_id IS NULL
-- ;

-- SELECT u.username, m.sender_id, m.reciever_id, m.content
-- FROM users u
-- LEFT JOIN messages m ON u.user_id = m.sender_id;

-- List users who sent messages but never received one.
-- SELECT DISTINCT m.sender_id 
-- FROM messages m
-- JOIN users u ON m.sender_id = u.user_id
-- WHERE m.sender_id NOT IN (
-- 	SELECT DISTINCT reciever_id FROM messages
-- );

-- SELECT DISTINCT u.username, m1.sender_id, m1.content
-- FROM users u
-- JOIN messages m1 ON u.user_id = m1.sender_id
-- ;

-- SELECT 
--     m.message_id,
--     m.content AS message,
--     u_sender.username AS sender,
--     u_receiver.username AS receiver
-- FROM messages m
-- JOIN users u_sender ON m.sender_id = u_sender.user_id
-- JOIN users u_receiver ON m.reciever_id = u_receiver.user_id;


-- Find the top 5 most liked posts using ORDER BY and LIMIT.
-- SELECT l.post_id, p.title, p.content, COUNT(*) AS total_likes
-- FROM likes l
-- JOIN posts p ON l.post_id = p.post_id 
-- GROUP BY post_id
-- ORDER BY  COUNT(*) DESC
-- LIMIT 5
-- ;


-- Find users who follow themselves (test of bad data).
-- SELECT *
-- FROM follow 
-- WHERE follower_id = following_id;

-- SELECT user, content, send_at
-- FROM (
-- SELECT u.username AS user, content, send_at, ROW_NUMBER() OVER(PARTITION BY sender_id ORDER BY send_at DESC) AS rt
-- FROM messages m
-- JOIN users u ON m.sender_id = u.user_id) AS sub
-- ; 

-- SELECT m1.sender_id, content 
-- FROM messages m1
-- JOIN (
-- SELECT sender_id, MAX(send_at) AS send_at
-- FROM messages 
-- GROUP BY sender_id) AS latest
-- ON m1.sender_id = latest.sender_id AND m1.send_at = latest.send_at;
-- ;

SELECT user_id
FROM likes
GROUP BY user_id
HAVING COUNT(post_id) >= 3
;









 




