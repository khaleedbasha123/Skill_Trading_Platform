-- In this SQL file, write (and comment!) the schema of your database, including the CREATE TABLE, CREATE INDEX, CREATE VIEW, etc. statements that compose it

CREATE DATABASE `skill_trading`;
USE `skill_trading`;

CREATE TABLE `users` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `firstName` varchar(20) NOT NULL,
  `lastName` varchar(20) NOT NULL,
  `old_username` VARCHAR(50) DEFAULT NULL,
  `username` varchar(50) NOT NULL,
  `old_password` VARCHAR(50) DEFAULT NULL,
  `password` varchar(50) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`)
);

CREATE TABLE `roles` (
    `id` INT AUTO_INCREMENT PRIMARY KEY,
    `name` ENUM('teach', 'trade', 'learn') UNIQUE NOT NULL
);

CREATE TABLE `user_roles` (
    `user_id` INT UNSIGNED NOT NULL,
    `role_id` INT NOT NULL,
    PRIMARY KEY (`user_id`, `role_id`),
    FOREIGN KEY (`user_id`) REFERENCES `users`(`id`),
    FOREIGN KEY (`role_id`) REFERENCES `roles`(`id`)
);

CREATE TABLE `skills` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `skill` varchar(32) NOT NULL,
  `domain` varchar(32) NOT NULL,
  PRIMARY KEY (`id`)
);

CREATE TABLE `user_skills` (
  `user_id` int unsigned NOT NULL,
  `skill_id` int unsigned NOT NULL,
  PRIMARY KEY (`user_id`,`skill_id`),
  KEY `skill_id` (`skill_id`),
  FOREIGN KEY (`skill_id`) REFERENCES `skills` (`id`) ON DELETE CASCADE,
  FOREIGN KEY (`user_id`) REFERENCES `users`(`id`) ON DELETE CASCADE
);

CREATE TABLE `schools_and_universities` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `type` enum('Primary','Secondary','Higher Education') DEFAULT NULL,
  `location` varchar(32) DEFAULT NULL,
  `year` SMALLINT,
  `institution` enum('Government','Private','Deemed University','Autonomous','Government-Aided') DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
);

CREATE TABLE `companies` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(32) NOT NULL,
  `industry` set('Technology','Software','Banking','Business','Semiconductors','Manufacturing','Automation','Automobile','Healthcare','Pharma') DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
);

CREATE TABLE `connections` (
  `user_id` int unsigned NOT NULL,
  `following_id` int unsigned NOT NULL,
  `connected_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`user_id`,`following_id`),
  KEY `following_id` (`following_id`),
  CONSTRAINT `connections_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  CONSTRAINT `connections_ibfk_2` FOREIGN KEY (`following_id`) REFERENCES `users` (`id`)
);

CREATE TABLE `connections_with_companies` (
  `user_id` int unsigned NOT NULL,
  `company_id` int unsigned NOT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `title` varchar(50) NOT NULL,
  `location` varchar(50) NOT NULL,
  PRIMARY KEY (`user_id`,`company_id`),
  KEY `company_id` (`company_id`),
  CONSTRAINT `connections_with_companies_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  CONSTRAINT `connections_with_companies_ibfk_2` FOREIGN KEY (`company_id`) REFERENCES `companies` (`id`)
);

CREATE TABLE `connections_with_schools` (
  `user_id` int unsigned NOT NULL,
  `school_id` int unsigned NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `branch` varchar(32) DEFAULT NULL,
  PRIMARY KEY (`user_id`,`school_id`),
  KEY `schools_and_universities` (`school_id`),
  CONSTRAINT `connections_with_schools_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`),
  CONSTRAINT `connections_with_schools_ibfk_2` FOREIGN KEY (`school_id`) REFERENCES `schools_and_universities` (`id`)
);

CREATE TABLE `requests` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `from_user_id` int unsigned DEFAULT NULL,
  `to_user_id` int unsigned DEFAULT NULL,
  `trade_req` tinyint(1) NOT NULL DEFAULT '0',
  `learn_req` tinyint(1) NOT NULL DEFAULT '0',
  `accept` enum('accepted','rejected','no response') NOT NULL DEFAULT 'no response',
  `request_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `accept_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `from_user_id` (`from_user_id`),
  KEY `to_user_id` (`to_user_id`),
  CONSTRAINT `requests_ibfk_1` FOREIGN KEY (`from_user_id`) REFERENCES `users` (`id`),
  CONSTRAINT `requests_ibfk_2` FOREIGN KEY (`to_user_id`) REFERENCES `users` (`id`),
  CONSTRAINT `prevent_same_ids` CHECK ((`from_user_id` <> `to_user_id`)),
  CONSTRAINT `requests_chk_1` CHECK ((`trade_req` <> `learn_req`))
);


CREATE TABLE `accepts` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `self` int unsigned NOT NULL,
  `request_id` int unsigned NOT NULL,
  `accept_time` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `self` (`self`),
  KEY `request` (`request_id`),
  CONSTRAINT `accepts_ibfk_1` FOREIGN KEY (`self`) REFERENCES `users` (`id`),
  CONSTRAINT `accepts_ibfk_2` FOREIGN KEY (`request_id`) REFERENCES `requests` (`id`)
);

CREATE TABLE `sessions` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `start_time` datetime NOT NULL,
  `end_time` datetime NOT NULL,
  `request_id` int unsigned NOT NULL,
  `type` enum('trade','learn') NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `request_id` (`request_id`),
  CONSTRAINT `sessions_ibfk_1` FOREIGN KEY (`request_id`) REFERENCES `requests` (`id`)
);

CREATE TABLE `teach_sessions` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `teacher_id` int unsigned NOT NULL,
  `status` enum('scheduled','live','ended','cancelled') NOT NULL DEFAULT 'scheduled',
  `scheduled_start` datetime DEFAULT NULL,
  `actual_start` datetime DEFAULT NULL,
  `actual_end` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `teacher_id` (`teacher_id`),
  CONSTRAINT `teach_sessions_ibfk_1` FOREIGN KEY (`teacher_id`) REFERENCES `users` (`id`)
);

CREATE TABLE `learn_reputation_rating` (
  `session_id` int unsigned NOT NULL,
  `teacher_id` int unsigned NOT NULL,
  `rate_teacher` decimal(2,1) NOT NULL,
  `reputate_teacher` enum('low','low_moderate','moderate','moderate_high','high') NOT NULL,
  PRIMARY KEY (`session_id`),
  KEY `teacher_id` (`teacher_id`),
  CONSTRAINT `learn_reputation_rating_ibfk_1` FOREIGN KEY (`teacher_id`) REFERENCES `users` (`id`),
  CONSTRAINT `learn_reputation_rating_ibfk_2` FOREIGN KEY (`session_id`) REFERENCES `sessions` (`id`)
);

CREATE TABLE `teach_reputation_rating` (
  `session_id` int unsigned NOT NULL,
  `learner_id` int unsigned NOT NULL,
  `teacher_id` int unsigned NOT NULL,
  `rating` decimal(2,1) NOT NULL,
  `recommend` enum('low','low_moderate','moderate','moderate_high','high') NOT NULL,
  PRIMARY KEY (`session_id`,`learner_id`),
  KEY `learner_id` (`learner_id`),
  KEY `teacher_id` (`teacher_id`),
  CONSTRAINT `teach_reputation_rating_ibfk_1` FOREIGN KEY (`session_id`) REFERENCES `teach_sessions` (`id`),
  CONSTRAINT `teach_reputation_rating_ibfk_2` FOREIGN KEY (`learner_id`) REFERENCES `users` (`id`),
  CONSTRAINT `teach_reputation_rating_ibfk_3` FOREIGN KEY (`teacher_id`) REFERENCES `users` (`id`),
  CONSTRAINT `teach_reputation_rating_chk_1` CHECK ((`learner_id` <> `teacher_id`))
);

CREATE TABLE `trade_reputation_rating` (
  `user1_id` int unsigned DEFAULT NULL,
  `user2_id` int unsigned DEFAULT NULL,
  `session_id` int unsigned NOT NULL,
  `reputation1` enum('low','low_moderate','moderate','moderate_high','high') DEFAULT NULL,
  `rating1` decimal(2,1) DEFAULT NULL,
  `reputation2` enum('low','low_moderate','moderate','moderate_high','high') DEFAULT NULL,
  `rating2` decimal(2,1) DEFAULT NULL,
  UNIQUE KEY `session_id` (`session_id`),
  KEY `user1_id` (`user1_id`),
  KEY `user2_id` (`user2_id`),
  CONSTRAINT `trade_reputation_rating_ibfk_1` FOREIGN KEY (`user1_id`) REFERENCES `users` (`id`),
  CONSTRAINT `trade_reputation_rating_ibfk_2` FOREIGN KEY (`user2_id`) REFERENCES `users` (`id`),
  CONSTRAINT `trade_reputation_rating_ibfk_3` FOREIGN KEY (`session_id`) REFERENCES `sessions` (`id`),
  CONSTRAINT `trade_reputation_rating_chk_1` CHECK ((`rating1` <= 5)),
  CONSTRAINT `trade_reputation_rating_chk_2` CHECK ((`rating2` <= 5)),
  CONSTRAINT `trade_reputation_rating_chk_3` CHECK ((`user1_id` <> `user2_id`))
);

CREATE TABLE `notifications` (
    `id` INT UNSIGNED AUTO_INCREMENT,
    `user_id` INT UNSIGNED NOT NULL,
    `type` ENUM('request','session','rating') NOT NULL,
    `message` VARCHAR(255),
    `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
    `is_read` BOOLEAN DEFAULT FALSE,
    PRIMARY KEY(`id`),
    FOREIGN KEY (`user_id`) REFERENCES `users`(`id`)
);

DELIMITER //
CREATE TRIGGER `update_password`
BEFORE UPDATE ON `users`
FOR EACH ROW
BEGIN
    IF NEW.`password` <> OLD.`password` THEN
        IF NEW.`password` = OLD.`old_password` THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'YOUR NEW PASSWORD MATCHES OLD PASSWORD';
        END IF;

        SET NEW.`old_password` = OLD.`password`;
    END IF;
END//
DELIMITER ;

CREATE VIEW `profile` AS
SELECT
    `users`.`username`,
    GROUP_CONCAT(DISTINCT `companies`.`name`) AS `companies`,
    GROUP_CONCAT(DISTINCT u.name) AS `schools`
FROM `users`
LEFT JOIN `connections_with_companies` c
    ON c.`user_id` = `users`.`id`
LEFT JOIN `companies`
    ON `companies`.`id` = c.`company_id`
LEFT JOIN `connections_with_schools` s
    ON s.`user_id` = `users`.`id`
LEFT JOIN `schools_and_universities` u
    ON u.`id` = s.`school_id`
GROUP BY `users`.`id`;

CREATE VIEW `profile_companies` AS
SELECT
    `users`.`id` AS `user_id`,
    `users`.`username`,
    `companies`.`id` AS `company_id`,
    `companies`.`name` AS `company_name`,
    c.`start_date`,
    c.`end_date`,
    c.`title`,
    c.`location`
FROM `users`
JOIN `connections_with_companies` c ON `c`.`user_id` = `users`.`id`
JOIN `companies` ON `companies`.`id` = c.`company_id`;

CREATE VIEW `profile_schools` AS
SELECT `users`.`id` AS `user_id`, `users`.`username`, s.`name` AS `school`, c.`branch`, s.`type`,
s.`location`, c.`start_date`, c.`end_date`
FROM `users`
JOIN `connections_with_schools` c ON c.`user_id` = `users`.`id`
JOIN `schools_and_universities` s ON s.`id` = c.`school_id`;

DELIMITER //
CREATE PROCEDURE `add_school_connection`(IN f VARCHAR(20), IN l VARCHAR(20), IN sch VARCHAR(50),
	IN s DATE, IN e DATE, IN d VARCHAR(32))
BEGIN
	DECLARE uId INT UNSIGNED DEFAULT NULL;
    DECLARE sId INT UNSIGNED DEFAULT NULL;

    SELECT `id` INTO uId FROM `users`
    WHERE `firstName` = f AND `lastName` = l;

    SELECT `id` INTO sId FROM `schools_and_universities`
    WHERE `name` = sch LIMIT 1;

    IF uId IS NULL THEN
		SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'User Not Found';
	END IF;

    IF sId IS NULL THEN
		INSERT INTO `schools_and_universities`(`name`) VALUES(sch);
        SET sId = LAST_INSERT_ID();
	END IF;

    IF sId IS NOT NULL THEN
		INSERT INTO `connections_with_schools` (`user_id`, `school_id`, `start_date`, `end_date`, `branch`)
		VALUES (uId, sId, s, e, d);
	END IF;
END //
DELIMITER ;

DELIMITER //
CREATE PROCEDURE `add_company_connection`(IN f VARCHAR(20), IN l VARCHAR(20), IN com VARCHAR(32),
				IN s DATE, IN e DATE, IN tit VARCHAR(50), IN loc VARCHAR(50))
BEGIN
	DECLARE userId INT UNSIGNED DEFAULT NULL;
    DECLARE comId INT UNSIGNED DEFAULT NULL;

    START TRANSACTION;

    SELECT `id` INTO userId FROM `users`
    WHERE `firstName` = f AND `lastName` = l LIMIT 1;

    SELECT `id` INTO comId FROM `companies`
    WHERE `name` = com LIMIT 1;

    IF userId IS NULL THEN
		ROLLBACK;
		SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'USER NOT FOUND';
	END IF;

    IF comId IS NULL THEN
		INSERT INTO `companies`(`name`) VALUES(com);
        SET comId = LAST_INSERT_ID();
	END IF;

    IF comId IS NOT NULL
    THEN
		INSERT INTO `connections_with_companies`
        VALUES(userId, comId, s, e, tit, loc);
	END IF;
    COMMIT;
END//
DELIMITER ;

DELIMITER //
CREATE PROCEDURE `following`(IN user VARCHAR(50), IN foll VARCHAR(50))
BEGIN
	DECLARE uId INT UNSIGNED DEFAULT NULL;
    DECLARE fId INT UNSIGNED DEFAULT NULL;

    SELECT `id` INTO uId FROM `users`
    WHERE `username` = user;

    SELECT `id` INTO fId FROM `users`
    WHERE `username` = foll;

    IF uId IS NULL OR fId IS NULL THEN
		SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'User Not Found';
	END IF;

	INSERT INTO `connections`(`user_id`, `following_id`)
    VALUES (uId, fId);
END//
DELIMITER ;

-- FOR VIEWING CONNECTIONS(IF FOLLOWS EACH OTHER)
CREATE VIEW `user_mutual_connections` AS
SELECT
    c1.`user_id` AS `user_id`,
    u1.`username` AS `username`,
    c1.`following_id` AS `connected_user_id`,
    u2.`username` AS `connected_user`
FROM `connections` c1
JOIN `connections` c2
    ON c1.`user_id` = c2.`following_id`
   AND c1.`following_id` = c2.`user_id`
JOIN `users` u1 ON u1.`id` = c1.`user_id`
JOIN `users` u2 ON u2.`id` = c1.`following_id`;

-- VIEW MUTUALS BETWEEN TWO CONNECTIONS
CREATE VIEW `common_followers` AS
SELECT
    u1.`username` AS `profile_user`,
    u2.`username` AS `common_follower`
FROM `connections` c1
JOIN `connections` c2
    ON c1.`user_id` = c2.`user_id`
   AND c1.`following_id` <> c2.`following_id`
JOIN `users` u1 ON u1.`id` = c1.`following_id`
JOIN `users` u2 ON u2.`id` = c1.`user_id`;

-- check for user ratings and reputations before sending requests (USE VIEWS FOR THIS)

DELIMITER //
CREATE PROCEDURE `view_skills`(IN user VARCHAR(50))
BEGIN
	SELECT `skill` FROM `user_skills`
	JOIN `users` ON `users`.`id` = `user_skills`.`user_id`
	JOIN `skills` ON `skills`.`id` = `user_skills`.`skill_id`
	WHERE `username` = user;
END//
DELIMITER ;

CREATE VIEW `view_user_type` AS
SELECT
    `users`.`username`,
    `roles`.`name` AS `role_name`
FROM `users`
JOIN `user_roles` `u`
    ON `u`.`user_id` = `users`.`id`
JOIN `roles`
    ON `roles`.`id` = `u`.`role_id`;

CREATE VIEW `rating` AS
SELECT
    `user_id`,
    AVG(`rating_received`) AS `average_rating`,
    COUNT(*) AS `total_ratings`,
    MAX(`reputation_received`) AS `last_reputation`
FROM (
    -- user2 → user1
    SELECT
        `user1_id` AS `user_id`,
        `rating1` AS `rating_received`,
        `reputation1` AS `reputation_received`
    FROM `trade_reputation_rating`
    UNION ALL
    -- user1 → user2
    SELECT
        `user2_id` AS `user_id`,
        `rating2` AS `rating_received`,
        `reputation2` AS `reputation_received`
    FROM `trade_reputation_rating`

) AS `normalized`
GROUP BY `user_id`;

CREATE VIEW `learn_rating` AS
SELECT t.`teacher_id` AS `user_id`,
	   `users`.`username`, AVG(t.`rate_teacher`) AS `average_rating`,
       MAX(`reputate_teacher`) AS `reputation`,
       COUNT(*) AS `total_ratings` FROM `users`
JOIN `learn_reputation_rating` t ON t.`teacher_id` = `users`.`id`
GROUP BY `user_id`;

CREATE VIEW `teach_rating` AS
SELECT t.`teacher_id` AS `user_id`, `users`.`username`, AVG(t.`rating`) AS `average_rating`,
	   MAX(t.`recommend`) AS `recommend`, COUNT(*) AS `total_ratings`
FROM `users`
JOIN `teach_reputation_rating` t ON t.`teacher_id` = `users`.`id`
GROUP BY t.`teacher_id`;

CREATE VIEW `overall_rating` AS
SELECT
    `user_id`,
    AVG(`rating`) AS `overall_average`,
    COUNT(*) AS `total_ratings`
FROM (
    -- Trade ratings (both sides normalized)
    SELECT
        `user1_id` AS `user_id`,
        `rating1` AS `rating`
    FROM `trade_reputation_rating`
    UNION ALL
    SELECT
        `user2_id` AS `user_id`,
        `rating2` AS `rating`
    FROM `trade_reputation_rating`
    UNION ALL
    -- Learn ratings (teacher)
    SELECT
        `teacher_id` AS `user_id`,
        `rate_teacher` AS `rating`
    FROM `learn_reputation_rating`
    UNION ALL
    -- Teach ratings
    SELECT
        `teacher_id` AS `user_id`,
        `rating`
    FROM `teach_reputation_rating`
) AS `all_ratings`
GROUP BY `user_id`;

DELIMITER //

CREATE TRIGGER `before_request_insert`
BEFORE INSERT ON `requests`
FOR EACH ROW
BEGIN
    -- TRADE REQUEST CHECK
    IF NEW.`trade_req` = 1 THEN
        IF NOT EXISTS (
            SELECT 1
            FROM `user_roles` ur
            JOIN `roles` r
                ON r.`id` = ur.`role_id`
            WHERE ur.`user_id` = NEW.`to_user_id`
            AND r.`name` = 'trade'
        ) THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'User does not accept trade requests';
        END IF;
    END IF;

    -- LEARN REQUEST CHECK
    IF NEW.`learn_req` = 1 THEN
        IF NOT EXISTS (
            SELECT 1
            FROM `user_roles` ur
            JOIN `roles` r
                ON r.`id` = ur.`role_id`
            WHERE ur.`user_id` = NEW.`to_user_id`
            AND r.`name` = 'learn'
        ) THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'User does not accept learn requests';
        END IF;
    END IF;
END//
DELIMITER ;

DELIMITER //
CREATE PROCEDURE `trading_request`(IN fro VARCHAR(50), IN t VARCHAR(50))
BEGIN
    DECLARE fromId INT UNSIGNED DEFAULT NULL;
    DECLARE toId INT UNSIGNED DEFAULT NULL;

    SELECT `id` INTO fromId FROM `users`
    WHERE `username` = fro;

    SELECT `id` INTO toId FROM `users`
    WHERE `username` = t;

    IF fromId IS NULL OR toId IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'User Not Found';
    END IF;

    INSERT INTO `requests`(`from_user_id`, `to_user_id`, `trade_req`)
    VALUES (fromId, toId, TRUE);
END//
DELIMITER ;

DELIMITER //
CREATE PROCEDURE `learning_request`(IN fro VARCHAR(50), IN t VARCHAR(50))
BEGIN
    DECLARE fromId INT UNSIGNED DEFAULT NULL;
    DECLARE toId INT UNSIGNED DEFAULT NULL;

    SELECT `id` INTO fromId FROM `users`
    WHERE `username` LIKE fro;

    SELECT `id` INTO toId FROM `users`
    WHERE `username` LIKE t;

    IF fromId IS NULL OR toId IS NULL THEN
		SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'User Not Found';
	END IF;

    INSERT INTO `requests`(`from_user_id`, `to_user_id`, `learn_req`)
    VALUES (fromId, toId, TRUE);
END//
DELIMITER ;

-- CAN ONLY SEND ONE REQUEST PER DAY(24-HOUR RULE)
DELIMITER //
CREATE TRIGGER `request_cooldown`
BEFORE INSERT ON `requests`
FOR EACH ROW
BEGIN
    IF EXISTS (
        SELECT 1 FROM `requests`
        WHERE `from_user_id` = NEW.`from_user_id`
        AND `request_time` > NOW() - INTERVAL 1 DAY
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'YOU CAN SEND ONLY ONE REQUEST PER DAY';
    END IF;
END //
DELIMITER ;

-- Receiving a new request notification

DELIMITER //
CREATE TRIGGER `notify_request`
AFTER INSERT ON `requests`
FOR EACH ROW
BEGIN
    INSERT INTO `notifications`(`user_id`, `type`, `message`)
    VALUES (
        NEW.`to_user_id`,
        'request',
        'You received a new request'
    );
END //
DELIMITER ;

-- Trade Rating Notification
DELIMITER //
CREATE TRIGGER `notify_trade_rating`
AFTER UPDATE ON `trade_reputation_rating`
FOR EACH ROW
BEGIN
    -- If user1 receives rating
    IF NEW.`rating1` IS NOT NULL AND OLD.`rating1` IS NULL THEN
        INSERT INTO `notifications`(`user_id`, `type`, `message`)
        VALUES (
            NEW.`user1_id`,
            'rating',
            'You received a trade rating.'
        );
    END IF;

    -- If user2 receives rating
    IF NEW.`rating2` IS NOT NULL AND OLD.`rating2` IS NULL THEN
        INSERT INTO `notifications`(`user_id`, `type`, `message`)
        VALUES (
            NEW.`user2_id`,
            'rating',
            'You received a trade rating.'
        );
    END IF;
END //
DELIMITER ;

-- Learn Rating Notification (Teacher gets rated)

DELIMITER //
CREATE TRIGGER `notify_learn_rating`
AFTER INSERT ON `learn_reputation_rating`
FOR EACH ROW
BEGIN
    INSERT INTO `notifications`(`user_id`, `type`, `message`)
    VALUES (
        NEW.`teacher_id`,
        'rating',
        'You received a learning session rating.'
    );
END //
DELIMITER ;

DELIMITER //
CREATE PROCEDURE `view_requests`(IN user VARCHAR(50))
BEGIN
	SELECT `username`, `trade_req`, `learn_req`, `requests`.`id` FROM `users`
	JOIN `requests` ON `requests`.`from_user_id` = `users`.`id`
    WHERE `to_user_id` = (
		SELECT `id` FROM `users` WHERE `username` LIKE user
	);
END//
DELIMITER ;

DELIMITER //
CREATE PROCEDURE `accept_request`(IN user VARCHAR(50), IN rq INT UNSIGNED)
BEGIN
	DECLARE uid INT UNSIGNED DEFAULT NULL;

    SELECT `from_user_id` INTO uid FROM `requests`
    WHERE `id` = rq AND `to_user_id` = (
		SELECT `id` FROM `users` WHERE `username` LIKE user
	);

    IF uid IS NULL THEN
		SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'ACCEPTING REQUEST THAT DOES NOT EXIST? PLEASE CHECK AGAIN!!';
	END IF;

    UPDATE `requests` SET `accept` = 'accepted',
						  `accept_time` = NOW()
    WHERE `id` = rq;
END //
DELIMITER ;

-- User that accepted the request should start a session at a particular time

DELIMITER //
CREATE PROCEDURE `start_session`(IN uname VARCHAR(50), IN req INT UNSIGNED, IN stime DATETIME)
BEGIN
	DECLARE reqid INT UNSIGNED DEFAULT NULL;
    DECLARE reqstatus VARCHAR(20);
    DECLARE etime DATETIME DEFAULT NULL;
    DECLARE ty VARCHAR(10);

    SELECT `id`, `accept` INTO reqid, reqstatus FROM `requests`
    WHERE `id` = req;

    IF (SELECT `trade_req` FROM `requests` WHERE `id` = req AND `trade_req` IS TRUE) THEN
		SET ty = 'trade';
	ELSE SET ty = 'learn';
    END IF;

    IF reqstatus != 'accepted' THEN
		SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Request Not Accepted';
	END IF;

    IF reqid IS NULL THEN
		SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'REQUEST ID OR USERNAME DOES NOT MATCH';
	END IF;

    IF stime < ((SELECT `accept_time` FROM `requests` WHERE `id` = req) + INTERVAL 1 DAY) THEN
		SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'SESSION MUST START AT INTERVAL OF 1 DAY FROM REQUEST ACCEPTANCE';
	END IF;

    IF ty = 'learn' THEN
		SET etime = stime + INTERVAL 1 HOUR + INTERVAL 30 MINUTE;
    ELSE SET etime = stime + INTERVAL 3 HOUR;
    END IF;

    INSERT INTO `sessions`(`start_time`, `end_time`, `request_id`, `type`)
    VALUES (stime, etime, reqid, ty);
END//
DELIMITER ;

DELIMITER //
CREATE TRIGGER `prevent_multiple_active_teach_sessions`
BEFORE INSERT ON `teach_sessions`
FOR EACH ROW
BEGIN
    IF EXISTS (
        SELECT 1
        FROM `teach_sessions`
        WHERE `teacher_id` = NEW.`teacher_id`
        AND `status` IN ('scheduled', 'live')
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'TEACHER ALREADY HAS AN ACTIVE SESSION';
    END IF;
END //
DELIMITER ;

DELIMITER //
CREATE PROCEDURE `create_teach_session`(
    IN teacher_username VARCHAR(50),
    IN sched DATETIME
)
BEGIN
    DECLARE tid INT UNSIGNED DEFAULT NULL;

    -- Get teacher id
    SELECT `id`
    INTO tid
    FROM `users`
    WHERE `username` = teacher_username;

    -- Validate teacher exists
    IF tid IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'TEACHER DOES NOT EXIST';
    END IF;

    -- Create session
    INSERT INTO `teach_sessions`(
        `teacher_id`,
        `scheduled_start`,
        `status`,
        `actual_start`
    )
    VALUES (
        tid,
        sched,
        IF(sched IS NULL, 'live', 'scheduled'),
        IF(sched IS NULL, NOW(), NULL)
    );
END //
DELIMITER ;

DELIMITER //
CREATE PROCEDURE `start_teach_session`(
    IN sess INT UNSIGNED
)
BEGIN
    UPDATE `teach_sessions`
    SET `status` = 'live',
        `actual_start` = NOW()
    WHERE `id` = sess
      AND `status` = 'scheduled';

    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'SESSION CANNOT BE STARTED';
    END IF;

END //
DELIMITER ;

DELIMITER //
CREATE PROCEDURE `end_teach_session`(
    IN sess INT UNSIGNED
)
BEGIN
    UPDATE `teach_sessions`
    SET `status` = 'ended',
        `actual_end` = NOW()
    WHERE `id` = sess
      AND `status` = 'live';

    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'SESSION CANNOT BE ENDED';
    END IF;
END //
DELIMITER ;

DELIMITER //
CREATE TRIGGER `can_rate_trade`
BEFORE UPDATE ON `trade_reputation_rating`
FOR EACH ROW
BEGIN
    DECLARE sess_end DATETIME;
    -- Get session end time
    SELECT `end_time` INTO sess_end FROM `sessions`
    WHERE `id` = NEW.`session_id`;
    -- If session not ended
    IF sess_end IS NULL OR sess_end > NOW() THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Cannot rate before session is completed';
    END IF;
END //
DELIMITER ;

DELIMITER //
CREATE TRIGGER `can_rate_learn`
BEFORE INSERT ON `learn_reputation_rating`
FOR EACH ROW
BEGIN
    DECLARE sess_end DATETIME;
    -- Get session end time
    SELECT `end_time` INTO sess_end FROM `sessions`
    WHERE `id` = NEW.`session_id`;

    -- If session not ended
    IF sess_end IS NULL OR sess_end > NOW() THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Cannot rate before session is completed';
    END IF;
END //
DELIMITER ;

CREATE VIEW `sessions_with_status` AS
SELECT `id`, `start_time`, `end_time`,
    CASE
        WHEN NOW() < `start_time` THEN 'scheduled'
        WHEN NOW() BETWEEN `start_time` AND `end_time` THEN 'ongoing'
        ELSE 'completed'
    END AS `status`
FROM `sessions`;

DELIMITER //
CREATE TRIGGER `check_session_ended`
BEFORE INSERT ON `teach_reputation_rating`
FOR EACH ROW
BEGIN
    DECLARE s_status ENUM('scheduled','live','ended','cancelled');

    SELECT `status`
    INTO s_status
    FROM `teach_sessions`
    WHERE `id` = NEW.`session_id`;

    IF s_status <> 'ended' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'SESSION NOT ENDED YET';
    END IF;

END //
DELIMITER ;

DELIMITER //
CREATE PROCEDURE `rate`(IN uname VARCHAR(50), IN sess INT UNSIGNED, IN rate DECIMAL(2, 1), IN repu VARCHAR(20))
BEGIN
	DECLARE uid INT UNSIGNED DEFAULT NULL;
	DECLARE uid1 INT UNSIGNED DEFAULT NULL;
    DECLARE uid2 INT UNSIGNED DEFAULT NULL;
    DECLARE rid INT UNSIGNED DEFAULT NULL;
    DECLARE ty ENUM('trade', 'learn') DEFAULT NULL;

    SELECT `type`, `request_id` INTO ty, rid FROM `sessions` WHERE `id` = sess;

    IF rid IS NOT NULL AND ty IS NOT NULL THEN
		SELECT `from_user_id`, `to_user_id` INTO uid1, uid2 FROM `requests`
		WHERE `id` = rid;
	ELSE
		SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'REQUEST/ SESSION DOES NOT EXIST';
    END IF;

	SELECT `id` INTO uid FROM `users` WHERE `username` = uname;

    IF ty = 'learn' THEN
		IF NOT EXISTS (
			SELECT 1 FROM `learn_reputation_rating`
			WHERE `session_id` = sess) THEN
			SELECT `to_user_id` INTO uid1 FROM `requests` WHERE `id` = rid;
			INSERT INTO `learn_reputation_rating` VALUES (sess, uid1, rate, repu);
		ELSE
			SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'ALREADY RATED';
		END IF;
	ELSEIF ty = 'trade' THEN
		IF NOT EXISTS (
			SELECT 1 FROM `trade_reputation_rating`
			WHERE `session_id` = sess
		) THEN
			INSERT INTO `trade_reputation_rating`(`session_id`, `user1_id`, `user2_id`)
			VALUES (sess, uid1, uid2);
		END IF;

		IF uid = uid1 THEN
			UPDATE `trade_reputation_rating`
			SET `rating2` = rate,
				`reputation2` = repu
			WHERE `session_id` = sess;

		ELSEIF uid = uid2 THEN
			UPDATE `trade_reputation_rating`
			SET `rating1` = rate,
				`reputation1` = repu
			WHERE `session_id` = sess;
		ELSE
			SIGNAL SQLSTATE '45000'
			SET MESSAGE_TEXT = 'USER NOT PART OF THIS SESSION';
		END IF;
	END IF;
END//
DELIMITER ;

DELIMITER //
CREATE PROCEDURE `rate_teacher`(IN learner VARCHAR(50), IN sess INT UNSIGNED, IN rat DECIMAL(2, 1),
								IN rec VARCHAR(20))
BEGIN
	DECLARE lid INT UNSIGNED DEFAULT NULL;
    DECLARE tid INT UNSIGNED DEFAULT NULL;

    SELECT `id` INTO lid FROM `users` WHERE `username` = learner;
    SELECT `teacher_id` INTO tid FROM `teach_sessions` WHERE `id` = sess;

    IF lid IS NULL OR tid IS NULL THEN
		SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'USER/TEACHER/SESSION DOES NOT EXIST';
	END IF;

    INSERT INTO `teach_reputation_rating`(`session_id`, `learner_id`, `teacher_id`, `rating`, `recommend`)
    VALUES (sess, lid, tid, rat, rec);
END//
DELIMITER ;

-- TOP RATED USERS
CREATE VIEW `leaderboard_top_rated` AS
SELECT
    u.`id`,
    u.`username`,
    o.`overall_average`,
    o.`total_ratings`
FROM `overall_rating` o
JOIN `users` u ON u.`id` = o.`user_id`
WHERE o.`total_ratings` >= 3
ORDER BY o.`overall_average` DESC;

CREATE VIEW `platform_dashboard` AS
SELECT
    (SELECT COUNT(*) FROM `users`) AS `total_users`,
    (SELECT COUNT(*) FROM `sessions`) AS `total_sessions`,
    (SELECT COUNT(*) FROM `sessions`
        WHERE NOW() BETWEEN `start_time` AND `end_time`) AS `ongoing_sessions`,
    (SELECT COUNT(*) FROM `sessions`
        WHERE NOW() > `end_time`) AS `completed_sessions`,
    (SELECT COUNT(*) FROM `requests`
        WHERE `accept` = 'accepted') AS `accepted_requests`;


CREATE VIEW `user_levels` AS
SELECT
    o.`user_id`,
    u.`username`,
    o.`overall_average`,
    o.`total_ratings`,
    CASE
        WHEN o.`total_ratings` >= 20 AND o.`overall_average` >= 4.5 THEN 'Expert'
        WHEN o.`total_ratings` >= 10 THEN 'Advanced'
        WHEN o.`total_ratings` >= 5 THEN 'Intermediate'
        ELSE 'Beginner'
    END AS `level`
FROM `overall_rating` o
JOIN `users` u ON u.`id` = o.`user_id`;

-- USER SUMMARY VIEW
CREATE OR REPLACE VIEW `user_summary` AS
SELECT
    u.`id`, u.`username`,
    -- Sessions count
    (SELECT COUNT(*) FROM `sessions` s
	 JOIN `requests` r ON r.`id` = s.`request_id`
     WHERE r.`from_user_id` = u.`id` OR r.`to_user_id` = u.`id`
    )
    AS total_sessions,

    -- Connections count
    (SELECT COUNT(*) FROM `connections` c WHERE c.`user_id` = u.`id`)
    AS total_connections,

    -- Skills count
    (SELECT COUNT(*) FROM `user_skills` us WHERE us.`user_id` = u.`id`)
    AS total_skills,
    o.`overall_average`,
    o.`total_ratings`
FROM `users` u
LEFT JOIN `overall_rating` o
    ON o.`user_id` = u.`id`;

CREATE INDEX `idx_users_name` ON `users` (`firstName`, `lastName`);

CREATE INDEX `idx_requests_from_time` ON `requests` (`from_user_id`, `request_time`);

CREATE INDEX `idx_requests_to_accept` ON `requests` (`to_user_id`, `accept`);

CREATE INDEX `idx_user_roles_user_role` ON `user_roles` (`user_id`, `role_id`);

CREATE INDEX `idx_notifications_user_read` ON `notifications` (`user_id`, `is_read`);

CREATE INDEX `idx_trade_user_rating1`
ON `trade_reputation_rating` (`user1_id`, `rating1`);

CREATE INDEX `idx_trade_user_rating2`
ON `trade_reputation_rating` (`user2_id`, `rating2`);

CREATE INDEX `idx_learn_teacher_rating` ON `learn_reputation_rating` (`teacher_id`, `rate_teacher`);

CREATE INDEX `idx_teach_teacher_rating` ON `teach_reputation_rating` (`teacher_id`, `rating`);
