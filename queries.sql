-- In this SQL file, write (and comment!) the typical SQL queries users will run on your database

USE `skill_trading`;

INSERT INTO `users` (`firstname`, `lastName`, `username`, `password`)
VALUES ('khaleed', 'shaik', 'khaleed123', 'khapass');

INSERT INTO `users` (`firstname`, `lastName`, `username`, `password`)
VALUES ('gireesh', 'setty', 'gireesh23', 'girpass'),
('likith', 'kumar', 'likumar123', 'likpass'),
('izaz', 'akhtar', 'izazakh456', 'akhpass'),
('hari', 'munnangi', 'harivar123', 'munnpass'),
('tanveer', 'baig', 'tanveer321', 'baigpass'),
('dweepak', 'venkata', 'dweepak654', 'venkpass'),
('karthik', 'ambti', 'kartii89', 'ambtpass');

SELECT * FROM `users`;

INSERT INTO `roles`(`name`) VALUES('teach'), ('trade'), ('learn');

SELECT * FROM `roles`;

INSERT INTO `user_roles`
VALUES ((SELECT `id` FROM `users` WHERE `username` = 'khaleed123'),
		(SELECT `id` FROM `roles` WHERE `name` = 'learn')),
        ((SELECT `id` FROM `users` WHERE `username` = 'khaleed123'),
		(SELECT `id` FROM `roles` WHERE `name` = 'trade'));

INSERT INTO `user_roles`
VALUES ((SELECT `id` FROM `users` WHERE `username` = 'gireesh23'),
		(SELECT `id` FROM `roles` WHERE `name` = 'learn')),
        ((SELECT `id` FROM `users` WHERE `username` = 'gireesh23'),
		(SELECT `id` FROM `roles` WHERE `name` = 'teach'));

INSERT INTO `user_roles`
VALUES ((SELECT `id` FROM `users` WHERE `username` = 'izazakh456'),
		(SELECT `id` FROM `roles` WHERE `name` = 'trade')),
        ((SELECT `id` FROM `users` WHERE `username` = 'izazakh456'),
		(SELECT `id` FROM `roles` WHERE `name` = 'learn')),
        ((SELECT `id` FROM `users` WHERE `username` = 'izazakh456'),
		(SELECT `id` FROM `roles` WHERE `name` = 'teach'));

INSERT INTO `user_roles`
VALUES ((SELECT `id` FROM `users` WHERE `username` = 'harivar123'),
		(SELECT `id` FROM `roles` WHERE `name` = 'learn')),
        ((SELECT `id` FROM `users` WHERE `username` = 'harivar123'),
		(SELECT `id` FROM `roles` WHERE `name` = 'trade'));

INSERT INTO `user_roles`
VALUES ((SELECT `id` FROM `users` WHERE `username` = 'tanveer321'),
		(SELECT `id` FROM `roles` WHERE `name` = 'learn')),
        ((SELECT `id` FROM `users` WHERE `username` = 'tanveer321'),
		(SELECT `id` FROM `roles` WHERE `name` = 'trade'));

INSERT INTO `user_roles`
VALUES ((SELECT `id` FROM `users` WHERE `username` = 'dweepak654'),
		(SELECT `id` FROM `roles` WHERE `name` = 'learn')),
        ((SELECT `id` FROM `users` WHERE `username` = 'dweepak654'),
		(SELECT `id` FROM `roles` WHERE `name` = 'teach')),
        ((SELECT `id` FROM `users` WHERE `username` = 'dweepak654'),
		(SELECT `id` FROM `roles` WHERE `name` = 'trade'));

SELECT * FROM `user_roles`;

INSERT INTO `skills` (`skill`, `domain`) VALUES
('Java', 'Programming'),
('Python', 'Programming'),
('C++', 'Programming'),
('JavaScript', 'Programming'),
('SQL', 'Database'),
('MySQL', 'Database'),
('MongoDB', 'Database'),
('Spring Boot', 'Backend Development'),
('Node.js', 'Backend Development'),
('React', 'Frontend Development'),
('HTML', 'Frontend Development'),
('CSS', 'Frontend Development'),
('Data Structures', 'Computer Science'),
('Algorithms', 'Computer Science'),
('Machine Learning', 'Data Science'),
('Data Analysis', 'Data Science'),
('Power BI', 'Data Visualization'),
('Excel', 'Data Analysis'),
('Git', 'Version Control'),
('Linux', 'Operating Systems'),
('Cybersecurity Basics', 'Security'),
('Networking', 'IT Infrastructure'),
('Docker', 'DevOps'),
('Kubernetes', 'DevOps'),
('REST API Development', 'Web Development'),
('UI/UX Design', 'Design'),
('Figma', 'Design'),
('Public Speaking', 'Soft Skills'),
('Communication Skills', 'Soft Skills'),
('Problem Solving', 'Soft Skills');

INSERT INTO `user_skills`
VALUES (1, 1), (1, 3), (1, 5), (1, 10), (1, 20);
INSERT INTO `user_skills`
VALUES (11, 2), (11, 4), (11, 5), (11, 17), (11, 25), (11, 15);
INSERT INTO `user_skills`
VALUES (12, 8), (12, 9), (12, 15), (12, 18), (12, 24), (12, 11);
INSERT INTO `user_skills`
VALUES (13, 12), (13, 14), (13, 15), (13, 7), (13, 25), (13, 19);
INSERT INTO `user_skills`
VALUES
-- User 14
(14, 1),(14, 5),(14, 10),(14, 19),
-- User 15
(15, 2),(15, 6),(15, 11),(15, 15),(15, 21),(15, 28),
-- User 16
(16, 3),(16, 14),(16, 24),
-- User 10
(10, 7),(10, 9),(10, 13),(10, 17),(10, 22),(10, 26),(10, 30);

CALL `view_skills`('gireesh23');
CALL `view_skills`('khaleed123');

INSERT INTO `schools_and_universities`
(`name`, `type`, `location`, `year`, `institution`)
VALUES
('Indian Institute of Technology Bombay', 'Higher Education', 'Mumbai, India', 1958, 'Government'),
('Indian Institute of Science', 'Higher Education', 'Bangalore, India', 1909, 'Government'),
('Delhi Public School RK Puram', 'Secondary', 'New Delhi, India', 1972, 'Private'),
('St. Xaviers College Mumbai', 'Higher Education', 'Mumbai, India', 1869, 'Private'),
('Anna University', 'Higher Education', 'Chennai, India', 1978, 'Government'),
('Osmania University', 'Higher Education', 'Hyderabad, India', 1918, 'Government'),
('Loyola College Chennai', 'Higher Education', 'Chennai, India', 1925, 'Private'),
('Kendriya Vidyalaya Sangathan', 'Secondary', 'New Delhi, India', 1963, 'Government'),
('Vellore Institute of Technology', 'Higher Education', 'Vellore, India', 1984, 'Private'),
('BITS Pilani', 'Higher Education', 'Pilani, India', 1964, 'Deemed University'),
('Harvard University', 'Higher Education', 'Cambridge, USA', 1636, 'Private'),
('Stanford University', 'Higher Education', 'Stanford, USA', 1885, 'Private'),
('Massachusetts Institute of Technology', 'Higher Education', 'Cambridge, USA', 1861, 'Private'),
('University of Oxford', 'Higher Education', 'Oxford, UK', 1096, 'Government'),
('University of Cambridge', 'Higher Education', 'Cambridge, UK', 1209, 'Government'),
('National University of Singapore', 'Higher Education', 'Singapore', 1905, 'Government'),
('University of Melbourne', 'Higher Education', 'Melbourne, Australia', 1853, 'Government'),
('ETH Zurich', 'Higher Education', 'Zurich, Switzerland', 1855, 'Government'),
('Tsinghua University', 'Higher Education', 'Beijing, China', 1911, 'Government'),
('University of Toronto', 'Higher Education', 'Toronto, Canada', 1827, 'Government');


INSERT INTO `companies`(`name`, `industry`)
VALUES
('Tata Consultancy Services', 'Technology,Software'),
('Infosys', 'Technology,Software'),
('Wipro', 'Technology,Software'),
('HCL Technologies', 'Technology,Software'),
('Reliance Industries', 'Manufacturing,Business'),
('ICICI Bank', 'Banking'),
('State Bank of India', 'Banking'),
('Mahindra & Mahindra', 'Automobile,Manufacturing'),
('Sun Pharmaceutical Industries', 'Pharma,Healthcare'),
('Larsen & Toubro', 'Manufacturing,Automation'),
('Google', 'Technology,Software'),
('Microsoft', 'Technology,Software'),
('Apple', 'Technology,Manufacturing'),
('Amazon', 'Technology,Business'),
('Meta', 'Technology,Software'),
('Tesla', 'Automobile,Manufacturing'),
('Intel', 'Semiconductors,Technology'),
('Samsung', 'Technology,Manufacturing'),
('JPMorgan Chase', 'Banking,Business'),
('Pfizer', 'Pharma,Healthcare');

CALL add_school_connection('khaleed','shaik','Indian Institute of Technology Bombay','2018-06-01','2022-05-30','Computer Science');
CALL add_school_connection('gireesh','setty','Anna University','2017-06-01','2021-04-30','Mechanical Engineering');
CALL add_school_connection('likith','kumar','Vellore Institute of Technology','2019-06-01','2023-05-30','Information Technology');
CALL add_school_connection('izaz','akhtar','Osmania University','2016-06-01','2020-05-30','Civil Engineering');
CALL add_school_connection('hari','munnangi','BITS Pilani','2015-06-01','2019-05-30','Electronics');
CALL add_school_connection('tanveer','baig','Loyola College Chennai','2018-06-01','2021-05-30','Commerce');
CALL add_school_connection('dweepak','venkata','Indian Institute of Science','2020-06-01','2024-05-30','Data Science');
CALL add_school_connection('karthik','ambti','Delhi Public School RK Puram', '2012-06-01','2016-03-30','Science');

CALL add_company_connection('khaleed','shaik','Tata Consultancy Services','2022-07-01','2024-06-30','Software Engineer','Bangalore');
CALL add_company_connection('gireesh','setty','Infosys','2021-07-01','2023-06-30','System Engineer','Hyderabad');
CALL add_company_connection('likith','kumar','Google','2023-07-01',NULL,'Backend Developer','Bangalore');
CALL add_company_connection('izaz','akhtar','Microsoft','2020-07-01','2022-06-30','Support Engineer','Hyderabad');
CALL add_company_connection('hari','munnangi','Amazon','2019-07-01','2022-06-30','Business Analyst','Chennai');
CALL add_company_connection('tanveer','baig','HCL Technologies','2021-01-01',NULL,'Frontend Developer','Noida');
CALL add_company_connection('dweepak','venkata','Intel','2024-07-01',NULL,'Data Engineer','Bangalore');
CALL add_company_connection('karthik','ambti','Wipro','2016-07-01','2019-06-30','Network Engineer','Pune');

SELECT * FROM `profile`;
SELECT * FROM `profile_companies`;
SELECT * FROM `profile_schools`;

CALL following('khaleed123', 'gireesh23');
CALL following('likumar123', 'khaleed123');
CALL following('izazakh456', 'likumar123');
CALL following('harivar123', 'tanveer321');
CALL following('kartii89', 'dweepak654');

CALL following('gireesh23', 'likumar123');
CALL following('likumar123', 'gireesh23');
CALL following('khaleed123', 'tanveer321');
CALL following('tanveer321', 'khaleed123');
CALL following('harivar123', 'izazakh456');
CALL following('izazakh456', 'harivar123');

CALL following('dweepak654', 'khaleed123');
CALL following('kartii89', 'gireesh23');
CALL following('tanveer321', 'dweepak654');

-- for viewing the Connections(who follows each other)
SELECT * FROM `user_mutual_connections`;

-- Can see whole connections (one-way following or two-way following)
SELECT * FROM `connections`;

-- Searching for random profiles and seeing their followers
SELECT * FROM `common_followers`
WHERE `profile_user` = 'khaleed123';

-- Searching for random profiles and seeing the common followers between them
SELECT `common_follower`
FROM `common_followers`
WHERE `profile_user` = 'gireesh23'
AND `common_follower` IN (
    SELECT u.`username`
    FROM `connections` c
    JOIN `users` u ON u.`id` = c.`user_id`
    WHERE c.`following_id` =
        (SELECT `id` FROM `users` WHERE `username` = 'khaleed123')
);

-- It is used for Viewing the interested Roles of an user
SELECT * FROM `view_user_type` WHERE `username` = 'khaleed123';

-- Used for viewing Ratings of an user or Checking for rating before sending request to a user or before accepting request
SELECT * FROM `overall_rating`;

-- Used for Role(trade) specific ratings if intersted for more searching or filtering
SELECT * FROM `rating`;

-- Used for Role specific ratings if intersted for more searching or filtering
SELECT * FROM `learn_rating`;

-- Used for Role specific ratings, here rating of an user who has courses and learners rated the user/teacher
SELECT * FROM `teach_rating`;

CALL `trading_request`('khaleed123', 'tanveer321');
CALL `trading_request`('khaleed123', 'likumar123');

SELECT * FROM `notifications` WHERE `user_id` = (
	SELECT `id` FROM `users` WHERE `username` = 'tanveer321');
CALL `view_requests`('tanveer321');

CALL `learning_request`('gireesh23', 'likumar123');

CALL `learning_request`('gireesh23', 'harivar123');
SELECT * FROM `notifications` WHERE `user_id` = (
	SELECT `id` FROM `users` WHERE `username` = 'harivar123');
CALL `view_requests`('harivar123');

CALL `accept_request`('harivar123', 2);
CALL `start_session`('harivar123', 2, '2026-03-06 23:00:00');
SELECT * FROM `sessions` WHERE `request_id` = 2;
-- CALL `rate`(toUserName, sessId, rating, reputation)
CALL `rate_session`();

CALL `create_teach_session`('izazakh456', NULL);
SELECT * FROM `teach_sessions` WHERE `teacher_id` = (
	SELECT `id` FROM `users` WHERE `username` = 'izazakh456');
CALL `end_teach_session`(2);

CALL `rate_teacher`('khaleed123', 2, 5, 'high');
CALL `rate_teacher`('gireesh23', 2, 5, 'high');

-- CALL `create_teach_session`('teacherName', 'scheduleTime')
-- If TIME =  NULL, then its live else its just scheduling
CALL `create_teach_session`('likumar123', '2026-03-06 12:00:00');

-- CALL `start_teach_session`('sessionId'), If 'Live' Then the session is already started else the session just started now
CALL `start_teach_session`();
CALL `end_teach_session`();

SELECT * FROM `leaderboard_top_rated`;
SELECT * FROM `platform_dashboard`;
SELECT * FROM `user_levels`;
SELECT * FROM `user_summary`;

UPDATE `users` SET `password` = 'khaleedel23'
WHERE `username` = 'khaleed123';

SELECT * FROM `users` WHERE `username` = 'khaleed123';
