DROP DATABASE IF EXISTS `social_media_db`;

CREATE DATABASE `social_media_db`
DEFAULT CHARACTER SET utf8mb4
COLLATE utf8mb4_0900_ai_ci;

USE `social_media_db`;

SET NAMES utf8;
SET character_set_client = utf8mb4;

CREATE TABLE `users` (
	user_id INT(11) AUTO_INCREMENT,
    username VARCHAR(55) NOT NULL UNIQUE,
    email VARCHAR(255) CHECK (email REGEXP '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}'),
    password_hash VARCHAR(255) NOT NULL,
    created_at DATETIME DEFAULT (CURRENT_DATE),
    PRIMARY KEY (user_id)
);
INSERT INTO users (username, email, password_hash, created_at)
VALUES
('alice', 'alice@example.com', 'hash1', '2025-01-01'),
('bob', 'bob@example.com', 'hash2', '2025-02-15'),
('charlie', 'charlie@example.com', 'hash3', '2025-03-05'),
('diana', 'diana@example.com', 'hash4', '2025-03-12'),
('edward', 'edward@example.com', 'hash5', '2025-03-28'),
('fatima', 'fatima@example.com', 'hash6', '2025-04-03'),
('george', 'george@example.com', 'hash7', '2025-04-20'),
('hana', 'hana@example.com', 'hash8', '2025-05-10'),
('ivan', 'ivan@example.com', 'hash9', '2025-05-18'),
('julia', 'julia@example.com', 'hash10', '2025-06-01'),
('kevin', 'kevin@example.com', 'hash11', '2025-06-12'),
('lisa', 'lisa@example.com', 'hash12', '2025-06-22'),
('mike', 'mike@example.com', 'hash13', '2025-07-05'),
('nina', 'nina@example.com', 'hash14', '2025-07-15'),
('omar', 'omar@example.com', 'hash15', '2025-07-30'),
('paul', 'paul@example.com', 'hash16', '2025-08-02'),
('quinn', 'quinn@example.com', 'hash17', '2025-08-18'),
('rachel', 'rachel@example.com', 'hash18', '2025-09-02'),
('sam', 'sam@example.com', 'hash19', '2025-09-20'),
('tina', 'tina@example.com', 'hash20', '2025-10-01');

CREATE TABLE `user_profile` (
	user_id INT(11) NOT NULL,
    bio VARCHAR(255),
    avatar_path VARCHAR(255),
    location VARCHAR(100),
    FOREIGN KEY (user_id) REFERENCES users (user_id) ON DELETE CASCADE
);
INSERT INTO user_profile (user_id, bio, avatar_path, location)
VALUES
(1, 'Traveler and foodie', '/img/a1.jpg', 'Paris'),
(2, 'Music lover', '/img/a2.jpg', 'Berlin'),
(3, 'Tech geek', '/img/a3.jpg', 'London'),
(4, 'Artist and dreamer', '/img/a4.jpg', 'Rome'),
(5, 'Fitness coach', '/img/a5.jpg', 'Madrid'),
(6, 'Nature photographer', '/img/a6.jpg', 'Oslo'),
(7, 'Gamer', '/img/a7.jpg', 'Warsaw'),
(8, 'Writer', '/img/a8.jpg', 'Copenhagen'),
(9, 'Chef', '/img/a9.jpg', 'Lisbon'),
(10, 'Architect', '/img/a10.jpg', 'Amsterdam'),
(11, 'Engineer', '/img/a11.jpg', 'Vienna'),
(12, 'Blogger', '/img/a12.jpg', 'Prague'),
(13, 'Designer', '/img/a13.jpg', 'Zurich'),
(14, 'Teacher', '/img/a14.jpg', 'Athens'),
(15, 'Student', '/img/a15.jpg', 'Budapest'),
(16, 'Developer', '/img/a16.jpg', 'Dublin'),
(17, 'Marketer', '/img/a17.jpg', 'Brussels'),
(18, 'Photographer', '/img/a18.jpg', 'Helsinki'),
(19, 'Traveler', '/img/a19.jpg', 'Reykjavik'),
(20, 'Historian', '/img/a20.jpg', 'Stockholm');

CREATE TABLE posts (
	post_id INT(11) AUTO_INCREMENT,
    user_id INT(11) NOT NULL,
    title VARCHAR(255),
    content TEXT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    image_url VARCHAR(255),
    PRIMARY KEY (post_id),
    FOREIGN KEY (user_id) REFERENCES users (user_id)
);
INSERT INTO posts (user_id, title, content, image_url)
VALUES
(1, 'My trip to Italy', 'I visited Rome and it was magical!', '/img/p1.jpg'),
(2, 'Best songs of 2025', 'Here’s my playlist for this year...', '/img/p2.jpg'),
(3, 'Building my first app', 'Using Python and FastAPI...', '/img/p3.jpg'),
(4, 'New sketch', 'Just drew this portrait today.', '/img/p4.jpg'),
(5, 'Morning workout', 'Cardio and core training routine.', '/img/p5.jpg'),
(6, 'Mountains at dawn', 'Captured this shot in the Alps.', '/img/p6.jpg'),
(7, 'Gaming setup tour', 'My RGB setup is finally done!', '/img/p7.jpg'),
(8, 'How I write daily', 'Tips for staying creative.', '/img/p8.jpg'),
(9, 'My favorite dish', 'Portuguese seafood stew recipe.', '/img/p9.jpg'),
(10, 'Modern architecture', 'Exploring minimal home designs.', '/img/p10.jpg'),
(11, 'AI in 2025', 'How machine learning evolved...', '/img/p11.jpg'),
(12, 'Blogging tips', 'How to stay consistent and grow.', '/img/p12.jpg'),
(13, 'New logo design', 'Minimal and elegant style.', '/img/p13.jpg'),
(14, 'Teaching online', 'Best tools for virtual classes.', '/img/p14.jpg'),
(15, 'Campus life', 'My favorite moments this semester.', '/img/p15.jpg'),
(16, 'API performance', 'Profiling FastAPI under load.', '/img/p16.jpg'),
(17, 'Marketing strategy', '2025 trends and user engagement.', '/img/p17.jpg'),
(18, 'Street photography', 'Capturing candid moments.', '/img/p18.jpg'),
(19, 'Iceland travel vlog', 'Northern lights and hot springs!', '/img/p19.jpg'),
(20, 'History of Europe', 'Discussing post-WWII culture.', '/img/p20.jpg');

CREATE TABLE post_category(
	post_category_id INT(11) AUTO_INCREMENT,
    `name` VARCHAR(55) NOT NULL,
    `description` TEXT,
    PRIMARY KEY (post_category_id)
);
INSERT INTO post_category (name, description)
VALUES
('Travel', 'Posts about travel experiences'),
('Food', 'Cooking and restaurant reviews'),
('Technology', 'Tech news and discussions'),
('Art', 'Drawings, paintings, and design'),
('Fitness', 'Workouts and health tips'),
('Photography', 'Sharing amazing photos'),
('Education', 'Learning and teaching topics'),
('Lifestyle', 'Daily life and motivation');

CREATE TABLE post_category_map (
	post_id INT(11) NOT NULL,
    category_id INT(11) NOT NULL,
    PRIMARY KEY (post_id, category_id),
    FOREIGN KEY (post_id) REFERENCES posts (post_id) ON DELETE CASCADE,
    FOREIGN KEY (category_id) REFERENCES post_category (post_category_id) ON DELETE CASCADE 
);
INSERT INTO post_category_map (post_id, category_id)
VALUES
(1,1),(2,8),(3,3),(4,4),(5,5),(6,6),(7,3),(8,8),
(9,2),(10,4),(11,3),(12,8),(13,4),(14,7),(15,7),
(16,3),(17,8),(18,6),(19,1),(20,7);

CREATE TABLE likes (
	user_id INT(11) NOT NULL,
    post_id INT(11) NOT NULL,
    created_at TIMESTAMP DEFAULT (CURRENT_TIMESTAMP),
    PRIMARY KEY (user_id, post_id),
    FOREIGN KEY (user_id) REFERENCES users (user_id) ON DELETE CASCADE,
    FOREIgn KEY (post_id) REFERENCES posts (post_id) ON DELETE CASCADE
);
INSERT INTO likes (user_id, post_id)
VALUES
(2,1),(3,1),(4,1),(5,1),(6,2),(1,2),(3,2),(7,3),
(1,3),(8,4),(2,4),(9,4),(5,5),(6,5),(10,5),
(1,6),(3,6),(2,7),(8,7),(9,8),(1,9),(4,9),
(10,10),(11,10),(12,11),(13,11),(14,12),
(15,13),(16,14),(17,15),(18,16),(19,17),(20,18);


CREATE TABLE comments (
	comment_id INT(11) AUTO_INCREMENT,
    post_id INT(11) NOT NULL,
    user_id INT(11) NOT NULL,
    content TEXT, 
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (comment_id),
    FOREIGN KEY (post_id) REFERENCES posts (post_id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users (user_id) ON DELETE CASCADE
);
INSERT INTO comments (post_id, user_id, content)
VALUES
(1,2,'Looks awesome!'),
(1,3,'I was there last summer.'),
(3,1,'Nice project!'),
(3,7,'Would love to try it.'),
(5,6,'Motivating post!'),
(9,10,'That dish looks delicious.'),
(11,12,'Great insights!'),
(18,14,'Love your photos!'),
(19,2,'Iceland is on my list!'),
(20,3,'Interesting perspective.');


CREATE TABLE reply (
	reply_id INT(11) AUTO_INCREMENT,
    user_id INT(11) NOT NULL,
    comment_id INT(11) NOT NULL,
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (reply_id),
    FOREIGN KEY (user_id) REFERENCES users (user_id) ON DELETE CASCADE,
    FOREIGN KEY (comment_id) REFERENCES comments (comment_id) ON DELETE CASCADE
);
INSERT INTO reply (user_id, comment_id, content)
VALUES
(1,1,'Thanks!'),
(3,1,'Agreed, Rome is great!'),
(7,4,'You should!'),
(6,5,'Glad you liked it!'),
(10,6,'Thanks, it’s my favorite dish.'),
(12,7,'Thank you!'),
(14,8,'Appreciate it!'),
(2,9,'You’ll love it!'),
(3,10,'Thanks for reading!');


CREATE TABLE follow (
	follower_id INT(11) NOT NULL,
    following_id INT(11) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (follower_id, following_id),
    FOREIGN KEY (follower_id) REFERENCES users (user_id),
    FOREIGN KEY (following_id) REFERENCES users (user_id)
);
INSERT INTO follow (follower_id, following_id)
VALUES
(1,2),(2,3),(3,4),(4,5),(5,6),
(6,1),(7,8),(8,9),(9,10),(10,11),
(11,12),(12,13),(13,14),(14,15),(15,16),
(16,17),(17,18),(18,19),(19,20),(20,1);

CREATE TABLE messages (
	message_id INT(11) AUTO_INCREMENT,
    sender_id INT(11) NOT NULL,
    reciever_id INT NOT NULL,
    content TEXT,
    send_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (message_id),
    FOREIGN KEY (sender_id) REFERENCES users (user_id),
    FOREIGN KEY (reciever_id) REFERENCES users (user_id)
);
INSERT INTO messages (sender_id, reciever_id, content)
VALUES
(1,2,'Hey, how are you?'),
(2,1,'Doing great! You?'),
(3,4,'Can you check my new post?'),
(4,3,'Sure, just did!'),
(5,6,'Let’s collab on a fitness post.'),
(6,5,'Yes, let’s do it.'),
(7,8,'Your writing is inspiring.'),
(8,7,'Thanks, gamer friend!'),
(9,10,'Loved your architecture post!'),
(10,9,'Appreciate it!');




